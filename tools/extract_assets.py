#!/usr/bin/env python3
"""Asset extractor for Star Ally.

    python3 tools/extract_assets.py um6578 [--out assets/um6578] [--snapshots DIR] [--watch FILE]

Static part (needs only the ROM):
  palettes/            every 64-colour palette (module and stage), PNG swatch + JSON
  modules/mN_*.png     each module screen rebuilt from its DMA lists (nametable + patterns + palette)
  modules/mN_tiles_pageP.png  the pattern pages each module loads
  dma_lists.json       every DMA list found, decoded

Runtime part (needs emulator dumps, see docs/cdl_format.md):
  --snapshots DIR      *.vram/*.txt/*.ppm dumps: renders the BG layer and sprite pattern
                       pages of whatever was on screen (stages streamed by the script)
  --watch FILE         DrawMetasprite call log: every metasprite the game drew, assembled
                       from its pieces with the tiles and palette that were loaded at the time
"""
import argparse, json, os, sys
from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import games


def load_nes_palette():
    pal = {}
    for ln in open(os.path.join(ROOT, 'tools', 'data', 'nes_palette.txt')):
        if ln.startswith('#') or not ln.strip():
            continue
        k, v = ln.split()
        pal[int(k, 16)] = (int(v[0:2], 16), int(v[2:4], 16), int(v[4:6], 16))
    return pal


NESPAL = load_nes_palette()


def rgb(c):
    return NESPAL[c & 0x3F]


def decode_2bpp(mem, addr):
    """NES planar tile at addr -> 8x8 list of 0-3."""
    rows = []
    for y in range(8):
        lo, hi = mem[addr + y], mem[addr + y + 8]
        rows.append([((lo >> (7 - x)) & 1) | (((hi >> (7 - x)) & 1) << 1) for x in range(8)])
    return rows


def swatch(palette, path, cols=16):
    im = Image.new('RGB', (cols * 16, (len(palette) + cols - 1) // cols * 16))
    for i, c in enumerate(palette):
        im.paste(rgb(c), ((i % cols) * 16, (i // cols) * 16, (i % cols) * 16 + 16, (i // cols) * 16 + 16))
    im.save(path)


def tile_page(mem, base, colors, path, count=256):
    """Render 256 tiles from PPU address base as a 16x16 grid using 4 RGB colours."""
    im = Image.new('RGB', (128, 128))
    px = im.load()
    for t in range(count):
        rows = decode_2bpp(mem, base + t * 16)
        ox, oy = (t % 16) * 8, (t // 16) * 8
        for y in range(8):
            for x in range(8):
                px[ox + x, oy + y] = colors[rows[y][x]]
    im.save(path)


class UM:
    """UM6578 specifics: DMA lists, two-byte nametable entries, 64-entry palette."""

    def __init__(self, rom):
        self.rom = rom

    def w(self, o):
        return self.rom[o] | self.rom[o + 1] << 8

    @staticmethod
    def bank_off(bank, addr):
        return bank * 0x2000 + (addr - 0x8000)

    @staticmethod
    def dma_rom_offset(bank, src):
        # DMA page = bank/4 (32K units); srchi gets (bank & 3) * $20 added by DMASourceInPage
        return (bank >> 2) * 0x8000 + ((src + (bank & 3) * 0x2000) & 0x7FFF)

    def dma_list(self, bank, ptr):
        o = self.bank_off(bank, ptr)
        out = []
        while self.rom[o] != 0xFF and len(out) < 64:
            b, sl, sh, dl, dh, ll, lh = self.rom[o:o + 7]
            if b > 0x0F:
                return None         # not a list (tables of lists look different)
            out.append({'bank': b, 'src': sh << 8 | sl, 'dst': dh << 8 | dl, 'len': (lh << 8 | ll) + 1,
                        'rom': self.dma_rom_offset(b, sh << 8 | sl)})
            o += 7
        return out

    def apply(self, mem, lst):
        for e in lst:
            mem[e['dst']:e['dst'] + e['len']] = self.rom[e['rom']:e['rom'] + e['len']]

    def palette(self, bank, ptr):
        o = self.bank_off(bank, ptr)
        return list(self.rom[o:o + 64])

    def render_nametable(self, mem, nt, pal, path, rows=30):
        """Two-byte entries: tile, then attr (b0-3 = CHR page = PPU A12-A15, b4-7 = palette)."""
        im = Image.new('RGB', (256, rows * 8))
        px = im.load()
        for r in range(rows):
            for c in range(32):
                e = nt + (r * 32 + c) * 2
                tile, attr = mem[e], mem[e + 1]
                rows8 = decode_2bpp(mem, ((attr & 0x0F) << 12) | tile << 4)
                p = attr >> 4
                for y in range(8):
                    for x in range(8):
                        v = rows8[y][x]
                        px[c * 8 + x, r * 8 + y] = rgb(pal[p * 4 + v] if v else pal[0])
        im.save(path)

    def modules(self, out):
        rom = self.rom
        info = []
        os.makedirs(os.path.join(out, 'modules'), exist_ok=True)
        os.makedirs(os.path.join(out, 'palettes'), exist_ok=True)
        for m in range(3):
            b = rom[m]
            la = self.dma_list(b, self.w(0x0F + 2 * m))
            lb = self.dma_list(b, self.w(0x15 + 2 * m))
            pal = self.palette(b, self.w(0x1B + 2 * m))
            mem = bytearray(0x10000)
            self.apply(mem, la + lb)
            name = 'm%d' % m
            self.render_nametable(mem, 0x2000, pal, os.path.join(out, 'modules', name + '_screen.png'))
            swatch(pal, os.path.join(out, 'palettes', 'module%d.png' % m))
            pages = sorted({(e['dst'] >> 12) for e in la + lb if e['dst'] >= 0x8000 or e['dst'] < 0x2000})
            for pg in pages:
                tile_page(mem, pg << 12, [rgb(pal[i]) for i in (0, 1, 2, 3)],
                          os.path.join(out, 'modules', '%s_tiles_page%X.png' % (name, pg)))
            info.append({'module': m, 'bank': b, 'list_a': la, 'list_b': lb, 'palette': pal})
        return info

    def stages(self, out):
        rom = self.rom
        info = []
        for s in range(4):
            b = rom[0x21 + s]
            ptrs = [self.w(0x25 + t * 8 + 2 * s) for t in range(5)]
            pal = self.palette(b, ptrs[4])
            swatch(pal, os.path.join(out, 'palettes', 'stage%d.png' % (s + 1)))
            lst = self.dma_list(b, ptrs[3])
            info.append({'stage': s + 1, 'bank': b, 'pointers': ['$%04X' % p for p in ptrs], 'palette': pal,
                         'initial_dma': lst})
        return info


# ---------------------------------------------------------------- runtime capture (emulator)

def run_emu(emu, rom_bytes, frames, script, extra, workdir, name):
    import subprocess
    rp = os.path.join(workdir, name + '.nes')
    open(rp, 'wb').write(rom_bytes)
    cmd = [emu, rp, '--frames', str(frames), '--quiet', '--no-save'] + (['--input', script] if script else []) + extra
    return subprocess.Popen(cmd)


def capture_metasprites(game, emu, workdir, watch_pc, scenarios, rom_full, patches):
    """Pass 1: stream DrawMetasprite calls; remember the first frame each distinct one appears.
    Returns {scenario: {frame: [hit, ...]}} with hit = (rom_off, tile_add, attr_add, x, y, zp)."""
    import subprocess, tempfile
    firsts = {}
    for name, pnames, frames, script in scenarios:
        r = bytearray(rom_full)
        for p in pnames:
            for off, exp, new in patches[p]:
                r[16 + off:16 + off + len(new)] = new
        fifo = os.path.join(workdir, name + '.fifo')
        if os.path.exists(fifo):
            os.remove(fifo)
        os.mkfifo(fifo)
        proc = run_emu(emu, bytes(r), frames, script, ['--watch', '%04X' % watch_pc, '--watch-out', fifo], workdir, name)
        seen = set()
        with open(fifo) as f:
            for ln in f:
                parts = ln.split()
                frame = int(parts[0])
                wins = [int(x, 16) for x in parts[6:14]]
                zp = bytes.fromhex(parts[14])
                ptr = zp[0x16] | zp[0x17] << 8
                if ptr < 0x8000:
                    continue
                off = wins[(ptr - 0x8000) >> 12]
                if off == 0xFFFFF:
                    continue
                rom_off = off + (ptr & 0xFFF)
                key = (rom_off, zp[0x35], zp[0x36])
                if key in seen:
                    continue
                seen.add(key)
                firsts.setdefault(name, {}).setdefault(frame, []).append(
                    (rom_off, zp[0x35], zp[0x36], zp[0x51], zp[0x53], zp))
        proc.wait()
        os.remove(fifo)
        print('  %s: %d distinct metasprite draws' % (name, len(seen)), flush=True)
    return firsts


def capture_dumps(emu, workdir, scenario, frames_wanted, rom_full, patches):
    """Pass 2: rerun the same (deterministic) session and dump VRAM/palette at the wanted frames."""
    name, pnames, frames, script = scenario
    r = bytearray(rom_full)
    for p in pnames:
        for off, exp, new in patches[p]:
            r[16 + off:16 + off + len(new)] = new
    last = max(frames_wanted) + 1
    dumps = os.path.join(workdir, name + '_dump')
    proc = run_emu(emu, bytes(r), last, script, ['--dump', ','.join(str(f) for f in sorted(frames_wanted)),
                                                 '--out', dumps], workdir, name)
    proc.wait()
    return dumps


def read_palette_txt(path):
    lines = open(path).read().split('\n')
    i = next(k for k, l in enumerate(lines) if l.startswith('palette RAM'))
    vals = []
    for l in lines[i + 1:]:
        vals += [int(x, 16) for x in l.split()]
    return vals


def parse_metasprite(rom, off):
    pieces = []
    while rom[off] != 0x80 and len(pieces) < 64:
        dy, tile, attr, dx = rom[off:off + 4]
        pieces.append((dy - 256 if dy > 127 else dy, tile, attr, dx - 256 if dx > 127 else dx))
        off += 4
    return pieces


def render_metasprite_um(pieces, tile_add, attr_add, vram, pal, tall, scale=1):
    """UM6578: 2bpp sprites; 8x16 when PPUCTRL bit 5; colour = palette[$10 + (attr&3)*4 + c]."""
    if not pieces:
        return None
    h = 16 if tall else 8
    xs = [dx for dy, t, a, dx in pieces]
    ys = [dy for dy, t, a, dx in pieces]
    x0, y0 = min(xs), min(ys)
    W, H = max(xs) - x0 + 8, max(ys) - y0 + h
    im = Image.new('RGBA', (W, H), (0, 0, 0, 0))
    px = im.load()
    for dy, tile, attr, dx in reversed(pieces):     # earlier pieces have priority
        t = (tile + tile_add) & 0xFF
        a = ((attr + attr_add) & 0xDF)
        if tall:
            addrs = [((t & 0xFE) << 4) | ((t & 1) << 12), (((t & 0xFE) | 1) << 4) | ((t & 1) << 12)]
        else:
            addrs = [t << 4]
        rows = []
        for ad in addrs:
            rows += decode_2bpp(vram, ad)
        if a & 0x80:
            rows = rows[::-1]
        for yy in range(h):
            for xx in range(8):
                c = rows[yy][7 - xx if a & 0x40 else xx]
                if c:
                    px[dx - x0 + xx, dy - y0 + yy] = rgb(pal[0x10 + (a & 3) * 4 + c]) + (255,)
    return im


def read_regs_txt(path):
    """reg2000[0..255] and reg4100[0..255] from an emulator .txt dump."""
    lines = open(path).read().split('\n')
    def block(title):
        i = next(k for k, l in enumerate(lines) if l.startswith(title))
        vals = []
        for l in lines[i + 1:i + 17]:
            vals += [int(x, 16) for x in l.split()]
        return vals
    return block('reg2000'), block('reg4100')


def vt03_sprite_bases(r2000, r4100):
    """1 KiB sprite slot -> base offset, mirroring the OneBus CHR mapping: slots 0/1 from $2016,
    2/3 from $2017, 4-7 from $2012-$2015; in extended mode (SPEXTEN) each register counts 8 KiB.
    2bpp sprites (SP16EN clear) address the ROM directly; 4bpp ones address the de-interleaved
    "low" half (planes 0/1), the "high" half holding planes 2/3.  Returns (bases, is_4bpp)."""
    spr4 = bool(r2000[0x10] & 0x04)
    ext = bool(r2000[0x10] & 0x08)
    vb0s = r2000[0x1A] & 7
    chr_and = 0xFF >> [0, 1, 2, 0, 3, 4, 5, 0][vb0s]
    chr_or = (r2000[0x1A] & 0xF8) & ~chr_and
    va21 = r4100[0x00] & 0x0F
    regs = [r2000[0x16] & ~1, r2000[0x16] | 1, r2000[0x17] & ~1, r2000[0x17] | 1,
            r2000[0x12], r2000[0x13], r2000[0x14], r2000[0x15]]
    flip = 4 if r4100[0x05] & 0x80 else 0
    AND, mask = (0x3FFF, 0x1FFFF) if spr4 else (0x7FFF, 0x3FFFF)
    bases = [0] * 8
    for k, rv in enumerate(regs):
        v = ((rv & chr_and) | chr_or)
        v = (v << 3 | va21 << 11) if ext else (v | va21 << 8)
        bases[k ^ flip] = ((v & AND) << 10) & mask
    return bases, spr4, ext


def vt03_sprite_row(rom, tile, attr, row, bm):
    """One 8-pixel row of an 8x16 sprite (values 0-3 for 2bpp, 0-15 for 4bpp).
    Extended mode adds the attribute's bits 2-4 as address bits 10-12 inside the slot's 8 KiB."""
    bases, spr4, ext = bm
    A = (((tile & 0xFE) | (row >> 3)) << 4) | ((tile & 1) << 12) | (row & 7)
    o = bases[A >> 10] + ((A & 0x3FF) | ((((attr >> 2) & 7) << 10) if ext else 0))
    if spr4:
        def at(x):
            return (x & 0xF) | (x & ~0xF) << 1
        p0, p1 = rom[at(o)], rom[at(o + 8)]
        p2, p3 = rom[at(o) | 0x10], rom[at(o + 8) | 0x10]
    else:
        p0, p1, p2, p3 = rom[o], rom[o + 8], 0, 0
    return [((p0 >> (7 - x)) & 1) | ((p1 >> (7 - x)) & 1) << 1 | ((p2 >> (7 - x)) & 1) << 2 | ((p3 >> (7 - x)) & 1) << 3
            for x in range(8)]


def render_metasprite_vt(pieces, attr_add, rom, pal, bm):
    if not pieces:
        return None
    xs = [dx for dy, t, a, dx in pieces]
    ys = [dy for dy, t, a, dx in pieces]
    x0, y0 = min(xs), min(ys)
    im = Image.new('RGBA', (max(xs) - x0 + 8, max(ys) - y0 + 16), (0, 0, 0, 0))
    px = im.load()
    for dy, tile, attr, dx in reversed(pieces):
        a = (attr + attr_add) & 0xFF
        for yy in range(16):
            r = 15 - yy if a & 0x80 else yy
            row = vt03_sprite_row(rom, tile, a, r, bm)
            for xx in range(8):
                c = row[7 - xx if a & 0x40 else xx]
                if c:
                    idx = (c & 3) | (a & 3) << 2 | 0x10 | (c >> 2) << 5
                    px[dx - x0 + xx, dy - y0 + yy] = rgb(pal[idx]) + (255,)
    return im


def metasprites(game, rom_full, emu, out, scenarios, patches, watch_pc):
    import tempfile
    rom = rom_full[16:]
    work = tempfile.mkdtemp(prefix='ms_')
    firsts = capture_metasprites(game, emu, work, watch_pc, scenarios, rom_full, patches)
    os.makedirs(os.path.join(out, 'metasprites'), exist_ok=True)
    index = {}
    for sc in scenarios:
        fr = firsts.get(sc[0])
        if not fr:
            continue
        dumps = capture_dumps(emu, work, sc, list(fr), rom_full, patches)
        for frame, hits in fr.items():
            vram = open('%s_f%04d.vram' % (dumps, frame), 'rb').read()
            pal = read_palette_txt('%s_f%04d.txt' % (dumps, frame))
            for rom_off, ta, aa, x, y, zp in hits:
                key = '%05X' % rom_off + ('' if (ta, aa) == (0, 0) else '_t%02X_a%02X' % (ta, aa))
                if key in index:
                    continue
                pieces = parse_metasprite(rom, rom_off)
                if game == 'vt03':
                    tall = True
                    r2000, r4100 = read_regs_txt('%s_f%04d.txt' % (dumps, frame))
                    bm = vt03_sprite_bases(r2000, r4100)
                    im = render_metasprite_vt(pieces, aa, rom, pal, bm)
                else:
                    tall = bool(zp[0xDF] & 0x20)
                    im = render_metasprite_um(pieces, ta, aa, vram, pal, tall)
                if im is None:
                    continue
                fn = 'ms_%s.png' % key
                im.save(os.path.join(out, 'metasprites', fn))
                index[key] = {'rom': '$%05X' % rom_off, 'tile_add': ta, 'attr_add': aa, 'pieces': pieces,
                              'sprite_size': '8x16' if tall else '8x8', 'first_seen': '%s frame %d' % (sc[0], frame),
                              'png': fn}
    json.dump(index, open(os.path.join(out, 'metasprites', 'index.json'), 'w'), indent=1)
    sheet(os.path.join(out, 'metasprites'), index, os.path.join(out, 'metasprites_sheet.png'))
    print('  %d metasprites' % len(index))


def sheet(d, index, path, cell=64, cols=16):
    keys = sorted(index)
    im = Image.new('RGB', (cols * cell, ((len(keys) + cols - 1) // cols) * cell), (24, 24, 40))
    for i, k in enumerate(keys):
        s = Image.open(os.path.join(d, index[k]['png']))
        s.thumbnail((cell - 4, cell - 4))
        x, y = (i % cols) * cell + (cell - s.width) // 2, (i // cols) * cell + (cell - s.height) // 2
        im.paste(s, (x, y), s)
    im.save(path)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('game', choices=list(games.GAMES))
    ap.add_argument('--out')
    ap.add_argument('--snapshots')
    ap.add_argument('--emu', default=os.environ.get('FURB_CLI'), help='logging emulator (docs/cdl_format.md) for runtime captures')
    ap.add_argument('--only', help='only these coverage scenarios (comma list) for runtime captures')
    a = ap.parse_args()
    g = games.GAMES[a.game]
    rom = open(os.path.join(ROOT, 'baserom', g.ROM), 'rb').read()[16:]
    out = a.out or os.path.join(ROOT, 'assets', g.DIR)
    os.makedirs(out, exist_ok=True)
    if a.game == 'um6578':
        u = UM(rom)
        data = {'modules': u.modules(out), 'stages': u.stages(out)}
        json.dump(data, open(os.path.join(out, 'tables.json'), 'w'), indent=1)
    if a.emu:
        import coverage
        sc = [x for x in coverage.scenarios(a.game) if not a.only or x[0] in a.only.split(',')]
        full = open(os.path.join(ROOT, 'baserom', g.ROM), 'rb').read()
        metasprites(a.game, full, a.emu, out, sc, coverage.PATCHES[a.game], 0xF7D0 if a.game == 'um6578' else 0xF7EB)
    print('wrote', out)


if __name__ == '__main__':
    main()
