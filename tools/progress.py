#!/usr/bin/env python3
"""Measure how complete each disassembly is and update the table in README.md.

    python3 tools/progress.py            # print and rewrite README.md between the PROGRESS markers

Metrics (padding -- untouched runs of 256+ identical bytes -- is excluded from every denominator):
  identified   ROM bytes with evidence of their role: executed, read as data, or used as graphics
               (plus code found statically from executed code / tables)
  code seen    code bytes that were actually seen executing in the coverage runs
  labels named global labels (routines, entry points, jump-table targets, data) with a real name
               rather than an automatic sub_/loc_/dat_/ptr_/ms_ one; branch targets private to one
               routine are cheap-local @labels and are not counted
  subs named   the same, for subroutines only (JSR targets)
  ram named    RAM addresses used by the code that have a name (high bytes of ram16 count)
  overall      mean of the five
"""
import os, re, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import disasm, games

ROOT = disasm.ROOT
AUTO = re.compile(r'^(sub|loc|dat|ptr|ms)_')


def measure(game):
    g = games.GAMES[game]
    rom = open(os.path.join(ROOT, 'baserom', g.ROM), 'rb').read()
    d = disasm.Disasm(g, rom, disasm.load_cdl(os.path.join(ROOT, 'cdl', g.DIR + '.cdl'), len(rom) - 16))
    d.analyse()
    d.collect_labels()
    # padding: untouched runs of 256+ identical bytes
    pad = bytearray(d.n)
    o = 0
    while o < d.n:
        e = o
        while e < d.n and d.prg[e] == d.prg[o] and not d.flags[e] and not d.is_code[e]:
            e += 1
        if e - o >= 256:
            pad[o:e] = b'\x01' * (e - o)
        o = max(e, o + 1)
    total = ident = code = seen = 0
    for c in range(d.nchunks):
        if d.kind[c] == 'fill':
            continue
        for o in range(c * d.cs, (c + 1) * d.cs):
            if pad[o]:
                continue
            total += 1
            f = d.flags[o]
            if d.is_code[o] or f & (disasm.F_DATA | disasm.F_PPU | disasm.F_DMA | disasm.F_2007):
                ident += 1
            if d.is_code[o]:
                code += 1
                if f & (disasm.F_OP | disasm.F_OPND):
                    seen += 1
    # cheap-local labels (@...) are branch targets private to one routine: no global name needed
    labels = [n for n in d.labels.values() if '+' not in n and not n.startswith('@')]
    named = [n for n in labels if not AUTO.match(n)]
    # a subroutine = JSR target
    jsr_targets = set()
    for o in range(d.n):
        if d.is_code[o] == 1 and d.op(o) == 0x20:
            r = d.resolve(d.prg[o + 1] | d.prg[o + 2] << 8, o)
            if r is not None:
                jsr_targets.add(r)
    subs_named = sum(1 for o in jsr_targets if o in d.labels and not AUTO.match(d.labels[o]))
    # RAM: every RAM address the code touches should have a name (or be the high byte of a ram16)
    from opcodes import OPS
    ram_used, ram_named = set(), 0
    for o in range(d.n):
        if d.is_code[o] != 1:
            continue
        mn, mode = OPS[d.op(o)]
        if mode in ('zp', 'zpx', 'zpy', 'izx', 'izy'):
            a = d.prg[o + 1]
        elif mode in ('abs', 'abx', 'aby'):
            a = d.prg[o + 1] | d.prg[o + 2] << 8
        else:
            continue
        if a < (0x2000 if game == 'um6578' else 0x0800) or (game == 'vt03' and 0x6000 <= a < 0x8000):
            ram_used.add(a)
    for a in ram_used:
        if a in d.sym.ram or (a - 1 in d.sym.ram and d.sym.ram[a - 1] in d.sym.words16):
            ram_named += 1
    m = {
        'identified': 100.0 * ident / total,
        'code seen': 100.0 * seen / max(code, 1),
        'labels named': 100.0 * len(named) / max(len(labels), 1),
        'subs named': 100.0 * subs_named / max(len(jsr_targets), 1),
        'ram named': 100.0 * ram_named / max(len(ram_used), 1),
    }
    m['overall'] = sum(m.values()) / 5
    m['_counts'] = '%d/%d bytes, %d/%d labels, %d/%d subroutines, %d/%d RAM addresses' % (
        ident, total, len(named), len(labels), subs_named, len(jsr_targets), ram_named, len(ram_used))
    return m


def bar(p, w=20):
    n = int(round(p / 100 * w))
    return '`' + '█' * n + '░' * (w - n) + '`'


def main():
    rows = []
    for game in ('um6578', 'vt03'):
        m = measure(game)
        rows.append((game, m))
    lines = ['| Version | Bytes identified | Code verified running | Labels named | Routines named | RAM named | **Overall** |',
             '|---------|-----------------|-----------------------|--------------|----------------|-----------|-------------|']
    for game, m in rows:
        lines.append('| %s | %.1f%% | %.1f%% | %.1f%% | %.1f%% | %.1f%% | **%.1f%%** %s |' % (
            game, m['identified'], m['code seen'], m['labels named'], m['subs named'], m['ram named'],
            m['overall'], bar(m['overall'])))
    lines.append('')
    for game, m in rows:
        lines.append('<sub>%s: %s</sub>  ' % (game, m['_counts']))
    table = '\n'.join(lines)
    print(table)
    p = os.path.join(ROOT, 'README.md')
    s = open(p).read()
    a, b = '<!-- PROGRESS:BEGIN -->', '<!-- PROGRESS:END -->'
    if a in s:
        s = s[:s.index(a) + len(a)] + '\n' + table + '\n' + s[s.index(b):]
        open(p, 'w').write(s)


if __name__ == '__main__':
    main()
