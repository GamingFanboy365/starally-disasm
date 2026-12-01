#!/usr/bin/env python3
"""Map RAM addresses between the two versions and carry RAM names across.

    python3 tools/ram_map.py um6578 vt03            # print proposed 'ram' lines for vt03
    python3 tools/ram_map.py um6578 vt03 --apply    # append the confident ones to vt03/symbols.txt

Both builds share the game code but the VT03 build relocated most RAM (e.g. lives $0992 ->
$6810,x). For every routine that has the same name in both versions, the two instruction
streams are aligned by mnemonic (difflib); wherever aligned instructions both address RAM,
that is a vote "src address <-> dst address". A source RAM name is carried over when its
votes agree (>= 2 votes and >= 80% agreement; single votes are not trusted) and
the destination address is not already named.
"""
import argparse, bisect, difflib, os, re, sys
from collections import Counter, defaultdict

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


def is_ram(game, a):
    return a < 0x2000 if game == 'um6578' else (a < 0x0800 or 0x6000 <= a < 0x8000)


def routines(d):
    """name -> list of (mnemonic, operand address or None) for the code from that label to the next global label."""
    glob = sorted(o for o, n in d.labels.items() if not n.startswith('@'))
    out = {}
    for i, o in enumerate(glob):
        if d.is_code[o] != 1:
            continue
        end = glob[i + 1] if i + 1 < len(glob) else d.n
        seq, p = [], o
        while p < end and d.is_code[p] == 1:
            mn, mode = OPS[d.op(p)]
            a = None
            if mode in ('zp', 'zpx', 'zpy', 'izx', 'izy'):
                a = d.prg[p + 1]
            elif mode in ('abs', 'abx', 'aby'):
                a = d.prg[p + 1] | d.prg[p + 2] << 8
            seq.append((mn, a))
            p += SIZE[mode]
        out[d.labels[o]] = seq
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('src')
    ap.add_argument('dst')
    ap.add_argument('--apply', action='store_true')
    a = ap.parse_args()
    s, t = load(a.src), load(a.dst)
    rs, rt = routines(s), routines(t)
    votes = defaultdict(Counter)            # src addr -> Counter(dst addr)
    for name in set(rs) & set(rt):
        A, B = rs[name], rt[name]
        sm = difflib.SequenceMatcher(None, [x[0] for x in A], [x[0] for x in B], autojunk=False)
        for blk in sm.get_matching_blocks():
            for k in range(blk.size):
                ua, va = A[blk.a + k][1], B[blk.b + k][1]
                if ua is not None and va is not None and is_ram(a.src, ua) and is_ram(a.dst, va):
                    votes[ua][va] += 1
    rev = defaultdict(Counter)
    for ua, c in votes.items():
        for va, n in c.items():
            rev[va][ua] += n
    have_addr = set(t.sym.ram)
    have_name = set(t.sym.ram.values()) | set(v.lstrip('@') for v in t.labels.values())
    out, skipped = [], 0
    for ua in sorted(s.sym.ram):
        if not is_ram(a.src, ua) or ua not in votes:
            continue
        c = votes[ua]
        va, n = c.most_common(1)[0]
        total = sum(c.values())
        if not (n >= 2 and n >= 0.8 * total):            # a single vote proved unreliable
            skipped += 1
            continue
        # the destination must map back to this source as well
        if rev[va].most_common(1)[0][0] != ua:
            skipped += 1
            continue
        name = s.sym.ram[ua]
        if va in have_addr or name in have_name:
            continue
        kind = 'ram16' if name in s.sym.words16 else 'ram'
        cmt = s.sym.ramc.get(ua, '')
        out.append('%s %04X %-24s; = %s $%04X%s (%d/%d votes)' % (kind, va, name, a.src.upper(), ua,
                                                                   (': ' + cmt) if cmt else '', n, total))
        have_addr.add(va)
        have_name.add(name)
    print('\n'.join(out))
    print('# %d names carried, %d ambiguous skipped' % (len(out), skipped), file=sys.stderr)
    if a.apply and out:
        with open(os.path.join(ROOT, t.g.DIR, 'symbols.txt'), 'a') as f:
            f.write('\n# RAM names carried over from %s by tools/ram_map.py\n' % a.src + '\n'.join(out) + '\n')


if __name__ == '__main__':
    main()
