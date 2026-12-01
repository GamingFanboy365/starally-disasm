#!/usr/bin/env python3
"""Measure how far the UM6578 graphics exceed what a standard NES (MMC3) can show.

    python3 tools/port_analyze.py DUMP_PREFIX [--md docs/port_analysis.md]

DUMP_PREFIX: emulator dumps taken during play (`--every N --out PREFIX`, see
docs/cdl_format.md): PREFIX_fNNNN.vram (64 KiB PPU space + OAM) and PREFIX_fNNNN.ram.

For every dump during gameplay it looks at the playfield -- the 32-row two-byte nametable
at PPU $2000 that the scroller fills (30 rows visible, 2 being built) -- and counts:
  * distinct background tiles (CHR page + tile number) on screen; the NES can address 256
    per pattern table (MMC3 can re-bank 1/2 KiB pieces of it, but not per tile);
  * distinct background palettes on screen (UM6578: 16, any per tile; NES: 4);
  * 16x16 attribute cells that mix palettes (NES: one palette per 16x16 cell);
  * sprite tiles and sprite palettes in OAM (8x16 sprites: tile pairs).
"""
import argparse, glob, os, re, sys
from collections import defaultdict

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def analyse(vram, ram):
    # the playfield is one 32x32 two-byte nametable at PPU $2000 (rows written at $2000 + row*$40,
    # see SetRowDMATarget) that wraps as it scrolls; all 32 rows are counted (30 visible + 2 being built)
    tiles, pals = set(), set()
    mixed = 0
    cells = {}
    for rr in range(32):
        for c in range(32):
            e = 0x2000 + rr * 64 + c * 2
            tile, attr = vram[e], vram[e + 1]
            page = attr & 0x0F
            pal = attr >> 4
            pat = (page << 12) | (tile << 4)
            blank = not any(vram[pat:pat + 16])
            if not blank:
                tiles.add((page, tile))
                pals.add(pal)
                cells.setdefault((rr >> 1, c >> 1), set()).add(pal)
    mixed = sum(1 for s in cells.values() if len(s) > 1)
    oam = vram[0x10000:0x10100]
    stiles, spals = set(), set()
    for i in range(64):
        y, t, a, x = oam[i * 4:i * 4 + 4]
        if y >= 0xEF:
            continue
        stiles.add(t & 0xFE)
        spals.add(a & 3)
    return tiles, pals, mixed, len(cells), stiles, spals


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('prefix')
    ap.add_argument('--md')
    a = ap.parse_args()
    files = sorted(glob.glob(a.prefix + '_f*.vram'), key=lambda f: int(re.search(r'_f(\d+)', f).group(1)))
    per_stage = defaultdict(lambda: {'tiles': set(), 'pals': set(), 'max_tiles': 0, 'max_pals': 0,
                                     'mixed': 0, 'cells': 0, 'screens': 0, 'max_spr': 0, 'spr_tiles': set()})
    for f in files:
        vram = open(f, 'rb').read()
        ram = open(f[:-5] + '.ram', 'rb').read()
        if ram[0x44] != 0 or not (ram[0x98] & 0x80 or ram[0x9A] == 0):     # not in a game
            continue
        stage = ram[0x30] + 1
        t, p, mixed, ncells, st, sp = analyse(vram, ram)
        if not t:
            continue
        s = per_stage[stage]
        s['tiles'] |= t
        s['pals'] |= p
        s['max_tiles'] = max(s['max_tiles'], len(t))
        s['max_pals'] = max(s['max_pals'], len(p))
        s['mixed'] += mixed
        s['cells'] += ncells
        s['screens'] += 1
        s['max_spr'] = max(s['max_spr'], len(st))
        s['spr_tiles'] |= st
    lines = ['| Stage | Screens sampled | BG tiles on one screen (max) | BG tiles in the whole stage | '
             'BG palettes on one screen (max) | 16x16 cells mixing palettes | Sprite tile pairs on one frame (max) | in the whole stage |',
             '|---|---|---|---|---|---|---|---|']
    for st in sorted(per_stage):
        s = per_stage[st]
        lines.append('| %d | %d | %d | %d | %d | %.1f%% | %d | %d |' % (
            st, s['screens'], s['max_tiles'], len(s['tiles']), s['max_pals'],
            100.0 * s['mixed'] / max(s['cells'], 1), s['max_spr'], len(s['spr_tiles'])))
    text = '\n'.join(lines)
    print(text)
    if a.md:
        open(a.md, 'w').write(text + '\n')


if __name__ == '__main__':
    main()
