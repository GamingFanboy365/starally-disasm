#!/usr/bin/env python3
"""List candidates for unused content from the code/data log.

    python3 tools/find_unused.py um6578|vt03 [--out build/unused/<game>]

Reports (to stdout as Markdown, plus PNGs of graphics candidates):
  * routines that never executed, split into
      - unreferenced: nothing in the program jumps or calls there (dead code)
      - referenced only from code that itself never ran
  * never-read data runs of 32 bytes or more inside banks that hold code or read data
  * tile-like regions never loaded / fetched as graphics, rendered as tile sheets
Everything here is a *candidate*: the coverage runs do not exercise every input (for
example two-player game over or every high-score position), so check before calling
something unused.
"""
import argparse, os, sys
from collections import defaultdict
from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import disasm, games
from opcodes import OPS, SIZE

ROOT = disasm.ROOT


def load(game):
    g = games.GAMES[game]
    rom = open(os.path.join(ROOT, 'baserom', g.ROM), 'rb').read()
    d = disasm.Disasm(g, rom, disasm.load_cdl(os.path.join(ROOT, 'cdl', g.DIR + '.cdl'), len(rom) - 16))
    d.analyse()
    d.collect_labels()
    return d


def references(d):
    """target offset -> list of referencing instruction offsets (branches, jsr, jmp, tables)."""
    refs = defaultdict(list)
    for o in range(d.n):
        if d.is_code[o] != 1:
            continue
        mn, mode = OPS[d.op(o)]
        if mode == 'rel':
            b = d.prg[o + 1]
            t = (d.cpu_of(o) + 2 + (b - 256 if b > 127 else b)) & 0xFFFF
        elif mode in ('abs', 'ind') and mn in ('jsr', 'jmp'):
            t = d.prg[o + 1] | d.prg[o + 2] << 8
        else:
            continue
        r = d.resolve(t, o)
        if r is not None:
            refs[r].append(o)
    # fall-through from the previous instruction counts as a reference
    prev = None
    for o in range(d.n):
        if d.is_code[o] != 1:
            continue
        if prev is not None and prev + SIZE[OPS[d.op(prev)][1]] == o and d.chunk_of(prev) == d.chunk_of(o):
            mn = OPS[d.op(prev)][0]
            if mn not in ('jmp', 'rts', 'rti', 'brk'):
                refs[o].append(prev)
        prev = o
    for s, cnt in d.word_tables.items():
        for i in range(cnt):
            a = d.prg[s + 2 * i] | d.prg[s + 2 * i + 1] << 8
            r = d.resolve(a, s)
            if r is not None:
                refs[r].append(s + 2 * i)
    return refs


def unexecuted_blocks(d):
    """Maximal runs of code that never executed: (start, end)."""
    out = []
    o = 0
    while o < d.n:
        if d.is_code[o] == 1 and not d.flags[o] & 1:
            s = o
            while o < d.n and d.is_code[o] and not d.flags[o] & 3:
                o += 1
            out.append((s, o))
        else:
            o += 1
    return out


def name(d, o):
    c = d.chunk_of(o)
    return d.labels.get(o) or ('$%04X' % d.cpu_of(o) if c in d.g.FIXED else '%02X:%04X' % (c, d.cpu_of(o)))


def code_like(d, s, e):
    """Number of plausible instructions decoded from s before an illegal opcode, the end, or a
    terminator (rts/rti/jmp); 0 if an illegal opcode comes first."""
    o, n = s, 0
    plaus = {'lda', 'sta', 'ldx', 'stx', 'ldy', 'sty', 'jsr', 'jmp', 'rts', 'beq', 'bne', 'bcc', 'bcs', 'bpl', 'bmi',
             'inc', 'dec', 'inx', 'iny', 'dex', 'dey', 'cmp', 'cpx', 'cpy', 'and', 'ora', 'clc', 'sec', 'adc', 'sbc',
             'asl', 'lsr', 'tax', 'tay', 'txa', 'tya', 'pha', 'pla', 'rti'}
    while o < e:
        op = d.op(o)
        if op not in OPS or OPS[op][0] not in plaus:
            return n if n >= 6 and OPS.get(op, ('',))[0] in ('rts', 'jmp', 'rti') else (n if n >= 12 else 0)
        mn, mode = OPS[op]
        n += 1
        o += SIZE[mode]
        if mn in ('rts', 'rti', 'jmp'):
            return n
    return n if n >= 12 else 0


def looks_like_tiles(blk):
    """Cheap heuristic: 2bpp tile data has lots of repeated row bytes and few 'opcode-ish' runs."""
    if blk.count(0) > len(blk) * 0.9 or blk.count(0xFF) > len(blk) * 0.9:
        return False
    same = sum(1 for i in range(0, len(blk) - 8, 16) if blk[i:i + 8] == blk[i + 8:i + 16])
    return same > len(blk) / 16 * 0.15


def tilesheet(data, path, bpp=2):
    size = 16 if bpp == 2 else 32
    n = len(data) // size
    cols = 16
    im = Image.new('P', (cols * 8, ((n + cols - 1) // cols) * 8))
    im.putpalette([0, 0, 0, 85, 85, 85, 170, 170, 170, 255, 255, 255] * 4 + [0] * (768 - 48))
    px = im.load()
    for t in range(n):
        b = data[t * size:(t + 1) * size]
        for y in range(8):
            for x in range(8):
                v = ((b[y] >> (7 - x)) & 1) | ((b[y + 8] >> (7 - x)) & 1) << 1
                if bpp == 4:
                    v |= ((b[y + 16] >> (7 - x)) & 1) << 2 | ((b[y + 24] >> (7 - x)) & 1) << 3
                    v >>= 2
                px[(t % cols) * 8 + x, (t // cols) * 8 + y] = v
    im.save(path)


def gfx_maps(d, out):
    """One sheet per 8 KiB of ROM that holds graphics: tiles drawn in 2bpp greyscale, tiles never
    fetched/copied as graphics tinted red. Returns [(chunk8k, used_tiles, unused_tiles)]."""
    res = []
    for b in range(d.n // 0x2000):
        lo = b * 0x2000
        fl = d.flags[lo:lo + 0x2000]
        if not any(f & 0x30 for f in fl):
            continue
        im = Image.new('RGB', (256, 256))
        px = im.load()
        used = unused = 0
        for t in range(512):
            o = lo + t * 16
            tile = d.prg[o:o + 16]
            u = any(fl[t * 16 + k] & 0x30 for k in range(16))
            code = any(d.is_code[o + k] or fl[t * 16 + k] & 4 for k in range(16))
            blank = not any(tile)
            if u:
                used += 1
            elif not blank and not code:
                unused += 1
            for y in range(8):
                for x in range(8):
                    v = ((tile[y] >> (7 - x)) & 1) | ((tile[y + 8] >> (7 - x)) & 1) << 1
                    g = v * 85
                    col = (g, g, g) if u else ((0, 0, 0) if blank else (90 + g // 2, 20 + g // 4, 20 + g // 4) if not code else (0, 0, 60 + g // 3))
                    px[(t % 32) * 8 + x, (t // 32) * 8 + y] = col
        im.resize((512, 512), Image.NEAREST).save(os.path.join(out, 'gfxmap_%05X.png' % lo))
        res.append((lo, used, unused))
    return res


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('game', choices=list(games.GAMES))
    ap.add_argument('--out')
    a = ap.parse_args()
    d = load(a.game)
    out = a.out or os.path.join(ROOT, 'build', 'unused', a.game)
    os.makedirs(out, exist_ok=True)
    refs = references(d)
    P = print
    P('# Unused-content candidates: %s\n' % a.game)
    P('## Code that never executed\n')
    P('| Where | Bytes | Referenced from |')
    P('|-------|-------|-----------------|')
    for s, e in unexecuted_blocks(d):
        if e - s < 4:
            continue
        rs = refs.get(s, [])
        live = [r for r in rs if d.flags[r] & 3 or (r in d.word_tables or any(ts <= r < ts + 2 * c for ts, c in d.word_tables.items()))]
        if not rs:
            how = '**nothing** (dead code)'
        elif live:
            how = 'live code/table: ' + ', '.join(name(d, r) for r in live[:3])
        else:
            how = 'only never-run code: ' + ', '.join(name(d, r) for r in rs[:3])
        P('| %s | %d | %s |' % (name(d, s), e - s, how))
    P('\n## Graphics usage maps\n')
    P('`build/unused/%s/gfxmap_XXXXX.png`: one sheet per 8 KiB, grey = fetched/copied as graphics during'
      ' the coverage runs, red = never, blue = code or data.\n' % a.game)
    P('| ROM | tiles used | non-blank tiles never used |')
    P('|-----|-----------|-----------------------------|')
    for lo, u, n in gfx_maps(d, out):
        P('| $%05X | %d | %d |' % (lo, u, n))
    P('\n## Data never read (runs of 32+ bytes)\n')
    P('| Where | Bytes | First bytes |')
    P('|-------|-------|-------------|')
    o = 0
    while o < d.n:
        if d.kind[d.chunk_of(o)] == 'prg' and not d.is_code[o] and not d.flags[o] & ~disasm.F_DUMMY:
            s = o
            while o < d.n and not d.is_code[o] and not d.flags[o] & ~disasm.F_DUMMY and d.chunk_of(o) == d.chunk_of(s):
                o += 1
            blk = d.prg[s:o]
            if o - s >= 32 and blk.count(0) < len(blk) * 0.95 and blk.count(0xFF) < len(blk) * 0.95:
                tiles = looks_like_tiles(blk)
                ninsn = code_like(d, s, o)
                note = ' — **looks like tile data**' if tiles else (' — **decodes as %d instructions (unreferenced code?)**' % ninsn if ninsn >= 6 else '')
                P('| %s (ROM $%05X) | %d | %s%s |' % (name(d, s), s, o - s, ' '.join('%02X' % b for b in blk[:8]), note))
                if tiles and o - s >= 64:
                    tilesheet(blk, os.path.join(out, 'unread_%05X.png' % s), 4 if a.game == 'vt03' else 2)
        else:
            o += 1


if __name__ == '__main__':
    main()
