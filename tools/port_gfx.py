#!/usr/bin/env python3
"""Build the background "graphics sets" the NES (MMC3) port converts UM6578 screens with.

    python3 tools/port_gfx.py [--out build/port/gfx] [--preview build/port_preview]

The port runs the original game code. Whenever that code DMAs two-byte UM6578 nametable
entries (tile, attr = palette<<4 | CHR page) to the screen, the port's platform layer
(port/platform/dma.s) converts each entry on the fly with the tables of the active set:

    nes_tile = table[attr_tab[attr]][tile]       one byte per tile, as the NES wants
    slot     = slot_tab[attr >> 4]               NES palette (0-3) for the 16x16 attribute cell

A set holds every (attr, tile) pair one scene can put on screen: the static nametable that
the module's DMA list loads, plus text written later (title menu items, ranking digits and
letters). For each set this tool

  1. picks 4 NES background palettes out of the UM6578 palettes the scene uses (the ones that
     reproduce all used pixels with the least colour error) -- the NES palette is still built at
     run time from the UM6578 palette RAM, so fades keep working;
  2. maps every other UM6578 palette onto the closest of those 4, re-colouring its tiles;
  3. renumbers the distinct resulting 8x8 patterns 1..N (0 = blank); a scene needing more
     than 255 merges its most similar patterns (reported);
  4. writes <set>.bin: two 8 KiB banks --
        bank A  $8000 attr_tab[256]  hi byte of the tile table for each attr value, 0 = none
                $8100 slot_tab[16]   UM palette -> NES palette slot
                $8110 pal_map[32]    NES palette entry -> index into the UM6578 palette (64 entries)
                $8130 attr_init[64]  NES attribute table the scene starts with
                $8170 lock[64]       attribute bits the run-time conversion must not change
                $8200 tile tables, 256 bytes each
        bank B  $8000 4 KiB of CHR (loaded to NES pattern table $1000)
"""
import argparse, json, os, sys
from collections import Counter, defaultdict
from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import extract_assets as ea

NES = ea.NESPAL

# sets: name -> (module, extra entries)
#   extra entries: ('rom', cpu_addr, length) = UM nametable entries stored in the fixed bank,
#                  ('attr', attr, first_tile, last_tile) = a range of tiles under one attr
#   ('rows', first, last, col0, col1) = screen area rewritten at run time: its 16x16 cells take
#                  the palette of the last non-blank tile written there; elsewhere the palette
#                  chosen here (least colour error for the cell) is kept
SETS = {
    'title':   (0, [('rom', 0xEC7A, 0xED2A - 0xEC7A),            # TitleMenuText sources
                    ('rows', 11, 17, 12, 22)]),                    # ... written to rows 11-17, columns 12-22
    # the ranking table is built in RAM ($1400) from these (seen in emulator runs of the
    # original, plus the whole letter/digit ranges of the font for name entry)
    'ranking': (1, [('attr', 0x08, 0x00, 0x3F), ('attr', 0x08, 0xA0, 0xFF),
                    ('list', 0x28, [0x5E, 0x72, 0x99, 0x9A, 0x9B] + list(range(0xA0, 0xAE))),
                    ('list', 0x38, [0x3B, 0x3C, 0x3D, 0x3E, 0x40, 0x91]),
                    ('list', 0x88, [0x3F, 0x41, 0x57, 0xAE, 0xAF, 0xB1, 0xB2]),
                    ('list', 0xB8, [0x13, 0x18, 0x24, 0x26, 0x27, 0x39, 0x3A]),
                    ('rows', 8, 19, 0, 31)]),
    'ending':  (2, []),
}


def cdist(a, b):
    ra, ga, ba = NES[a & 0x3F]
    rb, gb, bb = NES[b & 0x3F]
    return (ra - rb) ** 2 + (ga - gb) ** 2 + (ba - bb) ** 2


def tile_pixels(mem, attr, tile):
    return ea.decode_2bpp(mem, ((attr & 0x0F) << 12) | tile << 4)


def module_scene(rom, u, module, extra):
    """-> (mem, palette, use, screen) for a module screen"""
    b = rom[module]
    la = u.dma_list(b, u.w(0x0F + 2 * module))
    lb = u.dma_list(b, u.w(0x15 + 2 * module))
    um_pal = u.palette(b, u.w(0x1B + 2 * module))
    mem = bytearray(0x10000)
    u.apply(mem, la + lb)
    use = Counter()
    screen = {}
    for r in range(30):
        for c in range(32):
            e = 0x2000 + r * 64 + c * 2
            screen[(r, c)] = (mem[e + 1], mem[e])
            use[(mem[e + 1], mem[e])] += 4
    for x in extra:
        if x[0] == 'rom':
            o = 0x4000 + (x[1] - 0xC000)
            for i in range(0, x[2], 2):
                use[(rom[o + i + 1], rom[o + i])] += 40     # text the player reads: weigh it up
        elif x[0] == 'attr':
            for t in range(x[2], x[3] + 1):
                use[(x[1], t)] += 40
        elif x[0] == 'list':
            for t in x[2]:
                use[(x[1], t)] += 40
    return mem, um_pal, use, screen


def engine_ptr(a):
    """CPU address in the fixed engine ($C000-$FFFF) -> (UM bank, $8000-based pointer)"""
    return 2 + (a - 0xC000) // 0x2000, 0x8000 + (a & 0x1FFF)


# status bar (UM6578 nametable page 0, rows 0-1): its font is page 9 under attr $A9 (seen in
# emulator runs of the original: "1P", the life icons and the score digits)
HUD_ENTRIES = [(0xA9, t) for t in range(0x00, 0x20)]


def stage_scene(rom, u, s):
    """-> (mem, palette, use, screen, hud) for stage s (0-3): every entry of every metatile on
    the stage map, with the CHR the stage loads"""
    bank = rom[0x21 + s]
    mp, scr, mt, gfx, palp = [u.w(0x25 + 2 * s + 8 * k) for k in range(5)]
    mem = bytearray(0x10000)
    for a in (0xE4AC, 0xE35C):                    # LoadGameGfx (status font), status bar nametable
        u.apply(mem, u.dma_list(*engine_ptr(a)))
    if s == 0:
        lists = [u.dma_list(bank, gfx)]
    else:                                          # stages 2-4 stream their CHR in 4 pieces
        lists = [u.dma_list(bank, u.w(u.bank_off(bank, gfx) + 2 * k)) for k in range(4)]
    for l in lists:
        u.apply(mem, l)
    um_pal = u.palette(bank, palp)
    o = 0x4000 + (0xC7CF - 0xC000)                 # StatusBarPalette -> palette_src+$18
    um_pal[0x18:0x20] = list(rom[o:o + 8])
    o = u.bank_off(bank, mp)
    w, h = rom[o], rom[o + 1]
    # the rows the stage really scrolls through: scroll_y goes from the header's start value up
    # (decreasing) by scroll_dist_y; the screen below the start is visible too. (Stage 1 starts
    # past the map's nominal height: its launch base is in the bytes after the 16 screens.)
    y0 = rom[o + 2] | rom[o + 3] << 8
    dist = (rom[o + 4] | rom[o + 5] << 8) & 0x7FFF
    lo_row, hi_row = max(0, (y0 - dist) >> 8), (y0 + 255) >> 8
    screens = rom[o + 6 + lo_row * w:o + 6 + (hi_row + 1) * w]
    use = Counter()
    first = None
    for n in screens:
        so = u.bank_off(bank, scr + n * 256)
        for i in range(256):
            m = rom[so + i]
            mo = u.bank_off(bank, mt + m * 8)
            for q in range(4):
                use[(rom[mo + q * 2 + 1] | 0x08, rom[mo + q * 2])] += 1
        if first is None:
            first = n
    # preview screen: where the stage starts
    n = rom[o + 6 + (y0 >> 8) * w]
    screen = {}
    so = u.bank_off(bank, scr + n * 256)
    for r in range(30):
        for c in range(32):
            m = rom[so + (r // 2) * 16 + c // 2]
            mo = u.bank_off(bank, mt + m * 8)
            q = (c & 1) + (r & 1) * 2
            screen[(r, c)] = (rom[mo + q * 2 + 1] | 0x08, rom[mo + q * 2])
    hud = Counter({e: 1 for e in HUD_ENTRIES})
    return mem, um_pal, use, screen, hud


def build(name, mem, um_pal, use, screen, extra, outdir, prevdir, hud=None, lock_all=True):
    hud = hud or Counter()
    # drop blank tiles (all pixels 0)
    ents = {k: n for k, n in use.items() if any(any(l) for l in tile_pixels(mem, *k))}
    hents = {k: 50 for k in hud if any(any(l) for l in tile_pixels(mem, *k))}
    # --- pixel counts per UM palette and colour
    pix = defaultdict(Counter)
    for (a, t), n in list(ents.items()) + list(hents.items()):
        for line in tile_pixels(mem, a, t):
            for v in line:
                pix[a >> 4][v] += n
    pals = sorted(pix)

    def colours(p):
        return [um_pal[0] & 0x3F] + [um_pal[p * 4 + v] & 0x3F for v in (1, 2, 3)]

    def scol(slot):
        """a NES palette slot = 3 references into the UM6578 palette (+ the shared background)"""
        return [um_pal[0] & 0x3F] + [um_pal[e] & 0x3F for e in slot]

    def fit(q, slot):
        """map UM palette q onto a slot: (error, colour map v -> c)."""
        cq, cs = colours(q), scol(slot)
        cmap, err = [0], 0
        for v in (1, 2, 3):
            k = min(range(4), key=lambda i: (cdist(cq[v], cs[i]), i != v))
            cmap.append(k)
            err += cdist(cq[v], cs[k]) * pix[q][v]
        return err, tuple(cmap)

    def total(slots):
        return sum(min(fit(q, x)[0] for x in slots) for q in pals)
    # start: greedily pick whole UM palettes ...
    chosen = []
    for _ in range(min(4, len(pals))):
        best = None
        for p in pals:
            cand = (p * 4 + 1, p * 4 + 2, p * 4 + 3)
            if cand in chosen:
                continue
            tot = total(chosen + [cand])
            if best is None or tot < best[0]:
                best = (tot, cand)
        chosen.append(best[1])
    # ... then refine: give each slot the 3 colours (from the palettes mapped to it) that serve
    # those palettes best, reassign, repeat
    from itertools import combinations
    for _ in range(6):
        groups = defaultdict(list)
        for q in pals:
            groups[min(range(len(chosen)), key=lambda i: fit(q, chosen[i])[0])].append(q)
        changed = False
        for i in range(len(chosen)):
            qs = groups.get(i, [])
            if not qs:
                continue
            refs = {}
            for q in qs:
                for v in (1, 2, 3):
                    if pix[q][v]:
                        refs.setdefault(um_pal[q * 4 + v] & 0x3F, q * 4 + v)
            cands = sorted(refs.values())
            if len(cands) < 3:
                continue
            best = min(combinations(cands, 3), key=lambda c: sum(fit(q, c)[0] for q in qs))
            if sum(fit(q, best)[0] for q in qs) < sum(fit(q, chosen[i])[0] for q in qs):
                chosen[i] = best
                changed = True
        if not changed:
            break
    slot_of, cmap_of, err_total = {}, {}, 0
    for q in pals:
        k = min(range(len(chosen)), key=lambda i: fit(q, chosen[i])[0])
        slot_of[q] = k
        e, cm = fit(q, chosen[k])
        cmap_of[q] = cm
        err_total += e
    # --- NES patterns
    def nes_pattern(a, t):
        cm = cmap_of[a >> 4]
        return tuple(tuple(cm[v] for v in line) for line in tile_pixels(mem, a, t))
    pat_of = {k: nes_pattern(*k) for k in ents}
    weight = Counter()
    for k, n in ents.items():
        weight[pat_of[k]] += n
    pats = sorted(weight, key=lambda p: -weight[p])
    blank = ((0,) * 8,) * 8
    merged = {}
    while len([p for p in pats if p != blank]) > 255:
        # merge the least-used pattern into its most similar one
        p = min((x for x in pats if x != blank), key=lambda x: weight[x])
        pats.remove(p)

        def diff(x):
            return sum(1 for y in range(8) for z in range(8) if x[y][z] != p[y][z])
        q = min(pats, key=diff)
        merged[p] = q
        weight[q] += weight[p]

    def final(p):
        while p in merged:
            p = merged[p]
        return p
    order = [blank] + [p for p in pats if p != blank]
    index = {p: i for i, p in enumerate(order)}
    # status bar patterns: tiles $E0-$FF of the sprite pattern table (the IRQ split switches the
    # background to that table for the status rows)
    hpat = {k: nes_pattern(*k) for k in hents}
    horder = []
    for k in sorted(hents):
        if hpat[k] not in horder and hpat[k] != blank:
            horder.append(hpat[k])
    if len(horder) > 32:
        raise SystemExit('%s: %d status bar patterns (32 fit)' % (name, len(horder)))
    # --- tile tables: one per (CHR page, colour map)
    tables = {}
    attr_tab = bytearray(256)
    for (a, t) in ents:
        key = (a & 0x0F, cmap_of[a >> 4])
        if key not in tables:
            tables[key] = bytearray(256)
        tables[key][t] = index[final(pat_of[(a, t)])]
    for (a, t) in hents:
        key = (a & 0x0F, cmap_of[a >> 4])
        if key not in tables:
            tables[key] = bytearray(256)
        tables[key][t] = 0xE0 + horder.index(hpat[(a, t)]) if hpat[(a, t)] != blank else 0
    keys = sorted(tables)
    if len(keys) > 30:
        raise SystemExit('%s: %d tile tables do not fit one bank' % (name, len(keys)))
    for a in range(256):
        if (a >> 4) in cmap_of:
            key = (a & 0x0F, cmap_of[a >> 4])
            if key in tables:
                attr_tab[a] = 0x82 + keys.index(key)
    slot_tab = bytearray(slot_of.get(p, 0) for p in range(16))
    pal_map = bytearray(32)
    for s, p in enumerate(chosen):
        for c in (1, 2, 3):
            pal_map[s * 4 + c] = p[c - 1]
    for k in range(4):
        for c in (1, 2, 3):
            pal_map[16 + k * 4 + c] = 0x10 + k * 4 + c
    # --- attribute table: per 16x16 cell the slot showing its tiles with the least error;
    # cells in a 'rows' area are left to the run-time rule (last non-blank tile written wins)
    slot_cols = [scol(p) for p in chosen]

    def cell_err(cr, cc, s):
        e = 0
        for r in (cr * 2, cr * 2 + 1):
            for c in (cc * 2, cc * 2 + 1):
                if r >= 30 or screen[(r, c)] not in ents:
                    continue
                a, t = screen[(r, c)]
                p = final(pat_of[(a, t)])
                for y, line in enumerate(tile_pixels(mem, a, t)):
                    for x, v in enumerate(line):
                        want = (um_pal[(a >> 4) * 4 + v] if v else um_pal[0]) & 0x3F
                        e += cdist(want, slot_cols[s][p[y][x]])
        return e
    dyn = set()
    for x in extra:
        if x[0] == 'rows':
            for r in range(x[1], x[2] + 1):
                for c in range(x[3], x[4] + 1):
                    dyn.add((r // 2, c // 2))
    if not lock_all:                     # scrolling screens: every cell follows the run-time rule
        dyn = set((cr, cc) for cr in range(15) for cc in range(16))
    cell_slot = {}
    for cr in range(15):
        for cc in range(16):
            cell_slot[(cr, cc)] = min(range(len(chosen)), key=lambda s: cell_err(cr, cc, s))
    # what the run-time rule gives in the dynamic cells after the static screen is drawn
    for r in range(30):
        for c in range(32):
            if (r // 2, c // 2) in dyn and screen[(r, c)] in ents:
                cell_slot[(r // 2, c // 2)] = slot_of[screen[(r, c)][0] >> 4]
    attr_init, lock = bytearray(64), bytearray(64)
    for cr in range(15):
        for cc in range(16):
            q = (cr & 1) * 2 + (cc & 1)
            i = (cr >> 1) * 8 + (cc >> 1)
            attr_init[i] |= cell_slot[(cr, cc)] << (q * 2)
            if (cr, cc) not in dyn:
                lock[i] |= 3 << (q * 2)
    bank_a = bytearray(0x2000)
    bank_a[0x130:0x170] = attr_init
    bank_a[0x170:0x1B0] = lock
    bank_a[0:256] = attr_tab
    bank_a[0x100:0x110] = slot_tab
    bank_a[0x110:0x130] = pal_map
    for i, k in enumerate(keys):
        bank_a[0x200 + i * 256:0x300 + i * 256] = tables[k]
    bank_b = bytearray(0x2000)
    for i, p in enumerate(order):
        for y in range(8):
            lo = hi = 0
            for x in range(8):
                lo |= (p[y][x] & 1) << (7 - x)
                hi |= (p[y][x] >> 1) << (7 - x)
            bank_b[i * 16 + y] = lo
            bank_b[i * 16 + 8 + y] = hi
    for i, p in enumerate(horder):
        for y in range(8):
            lo = hi = 0
            for x in range(8):
                lo |= (p[y][x] & 1) << (7 - x)
                hi |= (p[y][x] >> 1) << (7 - x)
            bank_b[0x1000 + i * 16 + y] = lo
            bank_b[0x1000 + i * 16 + 8 + y] = hi
    os.makedirs(outdir, exist_ok=True)
    open(os.path.join(outdir, name + '.bin'), 'wb').write(bank_a + bank_b)
    # --- preview: original | as the port draws it (last non-blank tile of a 16x16 cell picks its palette)
    if prevdir:
        nes_cols = [scol(p) for p in chosen]
        cell = cell_slot
        im = Image.new('RGB', (512, 240))
        px = im.load()
        for r in range(30):
            for c in range(32):
                a, t = screen[(r, c)]
                orig = tile_pixels(mem, a, t)
                p = final(pat_of[(a, t)]) if (a, t) in ents else blank
                s = cell.get((r // 2, c // 2), 0)
                for y in range(8):
                    for x in range(8):
                        v = orig[y][x]
                        px[c * 8 + x, r * 8 + y] = NES[(um_pal[(a >> 4) * 4 + v] if v else um_pal[0]) & 0x3F]
                        px[256 + c * 8 + x, r * 8 + y] = NES[nes_cols[s][p[y][x]] if s < len(nes_cols) else 0x0F]
        os.makedirs(prevdir, exist_ok=True)
        im.save(os.path.join(prevdir, 'set_' + name + '.png'))
    info = {'entries': len(ents), 'patterns': len(order) - 1, 'merged': len(merged), 'tables': len(keys),
            'um_palettes': len(pals), 'slots': chosen, 'colour_error': err_total}
    print('  %-8s %3d entries -> %3d tiles (%d merged), %2d tables, %2d UM palettes -> slots %s' % (
        name, info['entries'], info['patterns'], info['merged'], info['tables'], len(pals), chosen))
    if hents:
        print('           status bar: %d entries -> %d tiles at $E0 (sprite table)' % (len(hents), len(horder)))
    return info


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--out', default=os.path.join(ROOT, 'build', 'port', 'gfx'))
    ap.add_argument('--preview', default=os.path.join(ROOT, 'build', 'port_preview'))
    a = ap.parse_args()
    rom = open(os.path.join(ROOT, 'baserom', 'starally_um6578.nes'), 'rb').read()[16:]
    u = ea.UM(rom)
    report = {}
    for name, (m, extra) in SETS.items():
        mem, pal, use, screen = module_scene(rom, u, m, extra)
        report[name] = build(name, mem, pal, use, screen, extra, a.out, a.preview)
    for st in range(4):
        mem, pal, use, screen, hud = stage_scene(rom, u, st)
        name = 'stage%d' % (st + 1)
        report[name] = build(name, mem, pal, use, screen, [], a.out, a.preview, hud=hud, lock_all=False)
    json.dump(report, open(os.path.join(a.out, 'report.json'), 'w'), indent=1)


if __name__ == '__main__':
    main()
