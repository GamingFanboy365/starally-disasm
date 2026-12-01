#!/usr/bin/env python3
"""Post-link opcode scrambler for the VT03 (Jungletac, NES 2.0 submapper 15) build.

    python3 tools/scramble.py ROM.nes ROM.dbg

Jungletac's VT03 carts store every opcode byte with data bits 5 and 6 swapped; the CPU
swaps them back on each opcode fetch (operand bytes and data are stored plainly).  The
sources are written as ordinary 6502, so after linking this tool walks ld65's debug file,
finds the first byte of every source line that is an instruction and swaps its bits 5/6.
"""
import os, re, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from opcodes import OPS

MNEMONICS = {mn for mn, _ in OPS.values()}
LABEL = re.compile(r'^\s*(?:[A-Za-z_@][\w@]*:)?\s*')


def scramble(b):
    return b & 0x9F | (b & 0x20) << 1 | (b & 0x40) >> 1


def parse_kv(s):
    out = {}
    for m in re.finditer(r'(\w+)=("(?:[^"]*)"|[^,]*)', s):
        out[m.group(1)] = m.group(2).strip('"')
    return out


def main(rom_path, dbg_path):
    files, lines, segs, spans = {}, [], {}, {}
    for ln in open(dbg_path, encoding='utf-8'):
        kind, _, rest = ln.rstrip('\n').partition('\t')
        if kind not in ('file', 'line', 'seg', 'span'):
            continue
        kv = parse_kv(rest)
        if kind == 'file':
            files[kv['id']] = kv['name']
        elif kind == 'line':
            if 'span' in kv and kv.get('type', '0') == '0':
                lines.append(kv)
        elif kind == 'seg':
            segs[kv['id']] = kv
        elif kind == 'span':
            spans[kv['id']] = kv
    src_cache = {}

    def text(fid, n):
        name = files[fid]
        if name not in src_cache:
            src_cache[name] = open(name, encoding='utf-8').read().split('\n')
        return src_cache[name][int(n) - 1]

    rom = bytearray(open(rom_path, 'rb').read())
    done = set()
    count = 0
    for kv in lines:
        t = text(kv['file'], kv['line'])
        code = t.split(';', 1)[0]
        code = LABEL.sub('', code, count=1).strip()
        if not code:
            continue
        mn = code.split()[0].lower()
        if mn not in MNEMONICS:
            continue
        first = None
        for sid in kv['span'].split('+'):
            sp = spans[sid]
            seg = segs[sp['seg']]
            if 'ooffs' not in seg:
                continue
            off = int(seg['ooffs'], 0) + int(sp['start'], 0)
            first = off if first is None else min(first, off)
        if first is None or first in done:
            continue
        done.add(first)
        rom[first] = scramble(rom[first])
        count += 1
    open(rom_path, 'wb').write(rom)
    print('scrambled %d opcodes in %s' % (count, rom_path))


if __name__ == '__main__':
    main(*sys.argv[1:3])
