#!/usr/bin/env python3
"""Carry routine names from one version to the other by matching instruction sequences.

    python3 tools/match.py um6578 vt03            # print suggested 'lab' lines for vt03
    python3 tools/match.py um6578 vt03 --apply    # append the unique matches to vt03/symbols.txt

Both builds come from the same source, but RAM was relocated (e.g. lives $0992 -> $6810,x)
and the VT03 opcodes are encrypted, so the comparison uses decoded mnemonics only, over the
first instructions of each routine (to the first rts/rti/jmp, at least 5, at most 24).
"""
import argparse, os, sys
from collections import defaultdict

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import disasm, games
from opcodes import OPS, SIZE

ROOT = disasm.ROOT


def load(name):
    g = games.GAMES[name]
    rom = open(os.path.join(ROOT, 'baserom', g.ROM), 'rb').read()
    d = disasm.Disasm(g, rom, disasm.load_cdl(os.path.join(ROOT, 'cdl', g.DIR + '.cdl'), len(rom) - 16))
    d.analyse()
    d.collect_labels()
    return d


def signature(d, o, mnem_only=True):
    sig = []
    while len(sig) < 24 and o < d.n and d.is_code[o] == 1:
        mn, mode = OPS[d.op(o)]
        tok = mn if mnem_only else mn + '.' + mode
        if mode == 'imm':
            tok += '#%02X' % d.prg[o + 1]
        sig.append(tok)
        o += SIZE[mode]
        if mn in ('rts', 'rti', 'jmp'):
            break
    return tuple(sig) if len(sig) >= 5 else None


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('src')
    ap.add_argument('dst')
    ap.add_argument('--apply', action='store_true')
    a = ap.parse_args()
    s, t = load(a.src), load(a.dst)
    idx = defaultdict(list)
    for o in range(t.n):
        if t.is_code[o] == 1 and (o in t.labels):
            sg = signature(t, o)
            if sg:
                idx[sg].append(o)
    have = set(t.sym.rom.values())
    # fallback index: 10-instruction prefixes, accepted only when unique in both versions
    pidx = defaultdict(list)
    for sg, offs in idx.items():
        pidx[sg[:10]] += offs
    sidx = defaultdict(int)
    for o in range(s.n):
        if s.is_code[o] == 1 and o in s.labels:
            sg = signature(s, o)
            if sg:
                sidx[sg[:10]] += 1
    out = []
    for spec, name, comment in s.sym.labs:
        if name in have:
            continue
        o = s.addr_to_off(spec)
        sg = signature(s, o)
        if not sg:
            continue
        if len(idx.get(sg, [])) == 1:
            to = idx[sg][0]
        elif len(sg) >= 10 and len(pidx.get(sg[:10], [])) == 1 and sidx[sg[:10]] == 1:
            to = pidx[sg[:10]][0]
        else:
            continue
        if to in t.sym.rom:
            continue
        c = t.chunk_of(to)
        addr = t.cpu_of(to)
        tspec = '%04X' % addr if c in t.g.FIXED else '%02X:%04X' % (c, addr)
        out.append('lab %-8s %-22s%s' % (tspec, name, ('; ' + comment) if comment else ''))
    print('\n'.join(out))
    print('# %d of %d names matched' % (len(out), len(s.sym.labs)), file=sys.stderr)
    if a.apply and out:
        with open(os.path.join(ROOT, t.g.DIR, 'symbols.txt'), 'a') as f:
            f.write('\n# carried over from %s by tools/match.py\n' % a.src + '\n'.join(out) + '\n')


if __name__ == '__main__':
    main()
