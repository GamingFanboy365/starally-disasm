#!/usr/bin/env python3
"""Convert UM6578 screens to standard NES format for the MMC3 port.

    python3 tools/port_convert.py [--out port/gfx] [--preview build/port_preview]

UM6578 screens use two-byte nametable entries: tile number, plus a byte holding the CHR page
(4 KiB of the 64 KiB PPU space) and one of 16 background palettes -- per 8x8 tile. The NES has
one byte per tile into a single 256-tile pattern table and picks one of 4 palettes per 16x16
area. For each module screen (title, ranking, ending) this tool:

  1. rebuilds the screen's PPU memory from the module's DMA lists (as tools/extract_assets.py);
  2. collects the distinct non-blank tiles and renumbers them 1..N (tile 0 = blank);
  3. chooses 4 NES palettes: the background colour is shared; each 16x16 cell's tiles are
     re-coloured with the candidate palette that reproduces their pixels with the least error,
     and the 4 palettes are picked greedily to minimise the total error;
  4. re-colours every tile *for the palette of its cell* (a tile used under two palettes becomes
     two tiles), so the only loss is colour substitution, which is reported;
  5. writes <name>.chr (4 KiB), <name>.nam (1 KiB: 960 tiles + 64 attribute bytes) and
     <name>.pal (16 bytes), plus a preview PNG next to a render of the original.
"""
import argparse, json, os, sys
from collections import Counter, defaultdict
from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import extract_assets as ea

NES = ea.NESPAL


def cdist(a, b):
    ra, ga, ba = NES[a & 0x3F]
    rb, gb, bb = NES[b & 0x3F]
    return (ra - rb) ** 2 + (ga - gb) ** 2 + (ba - bb) ** 2


def screen_cells(mem, pal, rows=30):
    """-> grid[r][c] = (pixels 8x8 of NES colour numbers) for the screen at PPU $2000."""
    grid = []
    for r in range(rows):
        row = []
        for c in range(32):
            e = 0x2000 + (r * 32 + c) * 2
            tile, attr = mem[e], mem[e + 1]
            px = ea.decode_2bpp(mem, ((attr & 0x0F) << 12) | tile << 4)
            p = attr >> 4
            row.append(tuple(tuple((pal[p * 4 + v] if v else pal[0]) & 0x3F for v in line) for line in px))
        grid.append(row)
    return grid


def best_fit(pixels, palette):
    """Map each pixel colour to the nearest of the 4 palette colours. -> (2bpp rows, error)."""
    err = 0
    out = []
    for line in pixels:
        o = []
        for col in line:
            k = min(range(4), key=lambda i: cdist(col, palette[i]))
            err += cdist(col, palette[k])
            o.append(k)
        out.append(tuple(o))
    return tuple(out), err


def convert(name, mem, um_pal, outdir, prevdir):
    grid = screen_cells(mem, um_pal)
    bg = um_pal[0] & 0x3F
    # candidate palettes: the UM6578 BG palettes actually used on this screen
    used = Counter()
    for r in range(30):
        for c in range(32):
            e = 0x2000 + (r * 32 + c) * 2
            used[mem[e + 1] >> 4] += 1
    cands = []
    for p, _ in used.most_common():
        pp = (bg, um_pal[p * 4 + 1] & 0x3F, um_pal[p * 4 + 2] & 0x3F, um_pal[p * 4 + 3] & 0x3F)
        if pp not in cands:
            cands.append(pp)
    cells = [(r, c) for r in range(15) for c in range(16)]

    def cell_err(cell, palette):
        r, c = cell
        e = 0
        for dr in (0, 1):
            for dc in (0, 1):
                rr, cc = r * 2 + dr, c * 2 + dc
                if rr < 30:
                    e += best_fit(grid[rr][cc], palette)[1]
        return e
    cache = {}

    def ce(cell, i):
        k = (cell, i)
        if k not in cache:
            cache[k] = cell_err(cell, cands[i])
        return cache[k]
    chosen = []
    for _ in range(min(4, len(cands))):
        best = None
        for i in range(len(cands)):
            if i in chosen:
                continue
            tot = sum(min(ce(cell, j) for j in chosen + [i]) for cell in cells)
            if best is None or tot < best[0]:
                best = (tot, i)
        chosen.append(best[1])
    palettes = [cands[i] for i in chosen]
    while len(palettes) < 4:
        palettes.append((bg, 0x0F, 0x0F, 0x0F))
    # assign each cell its best palette, re-colour its tiles, build the tile set(s).
    # A screen needing more than 256 tiles is split at row 16: the bottom part gets its own
    # pattern table, switched in mid-frame by the MMC3 scanline IRQ (as Gun Nac does).
    blank = ((0,) * 8,) * 8
    split = None
    for attempt in (None, 16):
        split = attempt
        regions = [{blank: 0}, {blank: 0}]
        lists = [[blank], [blank]]
        ok = True
        for rr in range(30):
            for cc in range(32):
                k = min(range(len(chosen)), key=lambda i: ce((rr // 2, cc // 2), chosen[i]))
                t2, _ = best_fit(grid[rr][cc], palettes[k])
                reg = 1 if (split is not None and rr >= split) else 0
                if t2 not in regions[reg]:
                    regions[reg][t2] = len(lists[reg])
                    lists[reg].append(t2)
        if max(len(l) for l in lists) <= 256:
            break
    attr_of = {}
    nam = bytearray(1024)
    total_err = 0
    lossy_cells = 0
    for cell in cells:
        k = min(range(len(chosen)), key=lambda i: ce(cell, chosen[i]))
        attr_of[cell] = k
        if ce(cell, chosen[k]) > 0:
            lossy_cells += 1
        total_err += ce(cell, chosen[k])
        r, c = cell
        for dr in (0, 1):
            for dc in (0, 1):
                rr, cc = r * 2 + dr, c * 2 + dc
                if rr >= 30:
                    continue
                t2, _ = best_fit(grid[rr][cc], palettes[k])
                reg = 1 if (split is not None and rr >= split) else 0
                nam[rr * 32 + cc] = regions[reg][t2]
    for r in range(8):
        for c in range(8):
            b = 0
            for q, (dr, dc) in enumerate(((0, 0), (0, 1), (1, 0), (1, 1))):
                cell = (r * 2 + dr, c * 2 + dc)
                b |= attr_of.get(cell, 0) << (q * 2)
            nam[960 + r * 8 + c] = b
    if max(len(l) for l in lists) > 256:
        print('  %s: still over 256 tiles per region' % name)
    chr_ = bytearray(4096 * (2 if split is not None else 1))
    for reg, lst in enumerate(lists if split is not None else lists[:1]):
        for i, t in enumerate(lst[:256]):
            for y in range(8):
                lo = hi = 0
                for x in range(8):
                    lo |= (t[y][x] & 1) << (7 - x)
                    hi |= (t[y][x] >> 1) << (7 - x)
                chr_[reg * 4096 + i * 16 + y] = lo
                chr_[reg * 4096 + i * 16 + 8 + y] = hi
    pal_bytes = bytes(sum((list(p) for p in palettes), []))
    os.makedirs(outdir, exist_ok=True)
    open(os.path.join(outdir, name + '.chr'), 'wb').write(chr_)
    open(os.path.join(outdir, name + '.nam'), 'wb').write(nam)
    open(os.path.join(outdir, name + '.pal'), 'wb').write(pal_bytes)
    # preview: original | converted
    im = Image.new('RGB', (512, 240))
    px = im.load()
    for rr in range(30):
        for cc in range(32):
            k = attr_of[(rr // 2, cc // 2)]
            lst = lists[1 if (split is not None and rr >= split) else 0]
            t = lst[nam[rr * 32 + cc]]
            for y in range(8):
                for x in range(8):
                    px[cc * 8 + x, rr * 8 + y] = NES[grid[rr][cc][y][x]]
                    px[256 + cc * 8 + x, rr * 8 + y] = NES[palettes[k][t[y][x]]]
    if prevdir:
        os.makedirs(prevdir, exist_ok=True)
        im.save(os.path.join(prevdir, name + '.png'))
    info = {'tiles': [len(l) for l in (lists if split is not None else lists[:1])], 'split_row': split,
            'palettes_on_um6578': len(used), 'cells_recoloured': lossy_cells, 'cells': len(cells),
            'colour_error': total_err}
    print('  %-8s tiles %-10s split %-4s UM palettes %2d -> 4  cells needing colour substitution %d/%d' % (
        name, '/'.join(str(x) for x in info['tiles']), split, len(used), lossy_cells, len(cells)))
    return info


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--out', default=os.path.join(ROOT, 'port', 'gfx'))
    ap.add_argument('--preview', default=os.path.join(ROOT, 'build', 'port_preview'))
    a = ap.parse_args()
    rom = open(os.path.join(ROOT, 'baserom', 'starally_um6578.nes'), 'rb').read()[16:]
    u = ea.UM(rom)
    report = {}
    for m, name in ((0, 'title'), (1, 'ranking'), (2, 'ending')):
        b = rom[m]
        la = u.dma_list(b, u.w(0x0F + 2 * m))
        lb = u.dma_list(b, u.w(0x15 + 2 * m))
        pal = u.palette(b, u.w(0x1B + 2 * m))
        mem = bytearray(0x10000)
        u.apply(mem, la + lb)
        report[name] = convert(name, mem, pal, a.out, a.preview)
    json.dump(report, open(os.path.join(a.out, 'report.json'), 'w'), indent=1)


if __name__ == '__main__':
    main()
