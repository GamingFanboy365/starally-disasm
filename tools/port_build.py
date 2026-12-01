#!/usr/bin/env python3
"""Generate the sources of the NES (MMC3) port from the UM6578 disassembly.

    python3 tools/port_build.py [--out build/port/src]

The port runs the original game code. This tool copies um6578/src/*.s and applies
port/patches.txt to the copies:

  relocate LO HI NEW        RAM symbols in [LO, HI) move to NEW + (addr - LO)
  symbol NAME ADDR          give one symbol a new address
  virtual LO HI NEW         register symbols in [LO, HI) become RAM at NEW + (addr - LO)
  replace TEXT => NEW       replace an instruction everywhere it occurs (same size!)
  at FILE ADDR TEXT         replace the instruction / data line at CPU address ADDR in FILE
  block FILE START END      replace the bytes [START, END) with the following lines up to
  ...                       'end'; padded with NOPs to exactly the same size (asserted)
  end
  label FILE ADDR NAME      put an exported label NAME at ADDR
  import NAME...            symbols the patched code uses from the platform layer

Every original byte keeps its address unless a patch changes it, so the data tables, jump
tables and pushed return addresses of the original code stay valid.

It also writes symbols.inc (relocated), globals.inc (+ port symbols) and port.cfg.
"""
import argparse, os, re, shutil, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC = os.path.join(ROOT, 'um6578', 'src')

ADDR_RE = re.compile(r';\s*\$([0-9A-F]{4})\b')


def parse_patches(path):
    P = {'relocate': [], 'symbol': {}, 'virtual': [], 'replace': [], 'at': {}, 'block': {}, 'label': {},
         'import': []}
    lines = open(path).read().split('\n')
    i = 0
    while i < len(lines):
        raw = lines[i]
        i += 1
        if raw.lstrip().startswith('#') or not raw.strip():
            continue
        l = raw.rstrip()
        w = l.split()
        k = w[0]
        if k == 'relocate':
            P['relocate'].append(tuple(int(x, 16) for x in w[1:4]))
        elif k == 'virtual':
            P['virtual'].append(tuple(int(x, 16) for x in w[1:4]))
        elif k == 'symbol':
            P['symbol'][w[1]] = int(w[2], 16)
        elif k == 'replace':
            a, b = l[len('replace'):].split('=>')
            P['replace'].append((' '.join(a.split()), b.strip()))
        elif k == 'at':
            P['at'][(w[1], int(w[2], 16))] = l.split(None, 3)[3]
        elif k == 'label':
            P['label'].setdefault((w[1], int(w[2], 16)), []).append(w[3])
        elif k == 'import':
            P['import'] += w[1:]
        elif k == 'block':
            body = []
            while lines[i].strip() != 'end':
                body.append(lines[i])
                i += 1
            i += 1
            P['block'][(w[1], int(w[2], 16))] = (int(w[3], 16), body)
        else:
            raise SystemExit('patches: bad line: %s' % raw)
    return P


def insn_text(line):
    """'\tsta UM_DMACTRL              ; $C49E' -> 'sta UM_DMACTRL'"""
    return ' '.join(line.split(';', 1)[0].split())


def patch_file(name, text, P, used):
    out = []
    lines = text.split('\n')
    i = 0
    nblk = 0
    while i < len(lines):
        line = lines[i]
        m = ADDR_RE.search(line)
        addr = int(m.group(1), 16) if (m and line.startswith('\t')) else None
        if addr is not None and (name, addr) in P['label']:
            for nm in P['label'][(name, addr)]:
                out.append('%s = *' % nm)      # (an assignment keeps the @local label scope)
            used.add(('label', name, addr))
        if addr is not None and (name, addr) in P['block']:
            end, body = P['block'][(name, addr)]
            used.add(('block', name, addr))
            nblk += 1
            lab = '@port_patch_%04X' % addr
            out.append('%s:  ; ---- port patch: $%04X-$%04X replaced ----' % (lab, addr, end - 1))
            out += body
            out.append('\t.res $%04X - (* - %s), $EA' % (end - addr, lab))
            out.append('\t.assert * - %s = $%04X, error, "port patch at $%04X grew"' % (lab, end - addr, addr))
            # skip the original lines of [addr, end)
            i += 1
            while i < len(lines):
                l2 = lines[i]
                m2 = ADDR_RE.search(l2)
                a2 = int(m2.group(1), 16) if (m2 and l2.startswith('\t')) else None
                if a2 is not None and a2 >= end:
                    break
                if a2 is None:
                    # labels / comments belong to the next instruction: stop if that is past the block
                    j = i + 1
                    while j < len(lines):
                        m3 = ADDR_RE.search(lines[j])
                        if m3 and lines[j].startswith('\t'):
                            break
                        j += 1
                    if j < len(lines) and int(ADDR_RE.search(lines[j]).group(1), 16) >= end:
                        break
                if a2 is None and l2.strip() and not l2.startswith(';'):
                    lab2 = l2.split(':')[0].strip()
                    if not lab2.startswith('@'):
                        # a global label inside the replaced range: keep it, pointing at the patch
                        out.append('%s := %s  ; (inside a port patch)' % (lab2, lab))
                i += 1
            continue
        if addr is not None and (name, addr) in P['at']:
            new = P['at'][(name, addr)]
            used.add(('at', name, addr))
            out.append('\t%-28s; $%04X  ; port: was %s' % (new, addr, insn_text(line)))
            i += 1
            continue
        if line.startswith('\t') and addr is not None:
            t = insn_text(line)
            for a, b in P['replace']:
                if t == a:
                    line = '\t%-28s; $%04X  ; port: was %s' % (b, addr, t)
                    used.add(('replace', a))
                    break
        out.append(line)
        i += 1
    return '\n'.join(out)


# ---- cartridge layout: MMC3, 256 KiB PRG (32 x 8 KiB), 8 KiB CHR-RAM, 8 KiB PRG-RAM -------------
#   banks 0-11   UM6578 8 KiB banks 0-11 at $8000 (same numbers, so SetPrgBank needs no table)
#                (2 and 3 -- the UM6578 engine -- are empty here: the engine is banks 30-31)
#   bank 12      platform layer at $A000 (MMC3 R7, set once at reset)
#   banks 16-29  background graphics sets (2 banks each: tables, CHR)
#   banks 30-31  UM6578 engine at $C000-$FFFF (the MMC3's fixed banks)
GFX_SETS = ['title', 'ranking', 'ending', 'stage1', 'stage2', 'stage3', 'stage4']
GFX_FIRST_BANK = 16
PLATFORM_BANK = 12


def write_layout(out, objs):
    um = {int(o[5:], 16) // 2: o.upper() for o in objs if o != 'bank_04'}
    gfx = {}
    for i, n in enumerate(GFX_SETS):
        gfx[GFX_FIRST_BANK + 2 * i] = 'GFX_%s_A' % n.upper()
        gfx[GFX_FIRST_BANK + 2 * i + 1] = 'GFX_%s_B' % n.upper()
    mem, seg = [], []
    for b in range(30):
        if b in um:
            mem.append('    B%02d: start = $8000, size = $2000, type = ro, file = %%O, fill = yes, fillval = $FF;' % b)
            seg.append('    %s: load = B%02d, type = ro;' % (um[b], b))
        elif b == PLATFORM_BANK:
            mem.append('    B%02d: start = $A000, size = $2000, type = ro, file = %%O, fill = yes, fillval = $FF;' % b)
            seg.append('    PLATFORM: load = B%02d, type = ro;' % b)
        elif b in gfx:
            mem.append('    B%02d: start = $8000, size = $2000, type = ro, file = %%O, fill = yes, fillval = $FF;' % b)
            seg.append('    %s: load = B%02d, type = ro;' % (gfx[b], b))
        else:
            mem.append('    B%02d: start = $8000, size = $2000, type = ro, file = %%O, fill = yes, fillval = $FF;' % b)
    mem.append('    B30: start = $C000, size = $4000, type = ro, file = %O, fill = yes, fillval = $FF;')
    seg.append('    BANK_04: load = B30, type = ro;')
    with open(os.path.join(out, 'port.cfg'), 'w') as f:
        f.write('# generated by tools/port_build.py\nMEMORY {\n')
        f.write('    HDR: start = $0000, size = $0010, type = ro, file = %O, fill = yes;\n')
        f.write('    PRAM: start = $6200, size = $0600, type = rw, file = "";\n')
        f.write('\n'.join(mem) + '\n}\nSEGMENTS {\n    HEADER: load = HDR, type = ro;\n')
        f.write('    PORTRAM: load = PRAM, type = bss;\n')
        f.write('\n'.join(seg) + '\n}\n')
    with open(os.path.join(out, 'gfxsets.inc'), 'w') as f:
        f.write('; generated by tools/port_build.py: first bank of each graphics set\n')
        for i, n in enumerate(GFX_SETS):
            f.write('SET_%s = %d\n' % (n, GFX_FIRST_BANK + 2 * i))
    with open(os.path.join(out, 'gfxsets.s'), 'w') as f:
        f.write('; generated by tools/port_build.py: iNES header and the graphics sets\n')
        f.write('.segment "HEADER"\n\t.byte "NES", $1A, 16, 0, $40, $00, 0, 0, 0, 0, 0, 0, 0, 0\n')
        f.write('; 256 KiB PRG, CHR-RAM, mapper 4 (MMC3)\n')
        for n in GFX_SETS:
            f.write('.segment "GFX_%s_A"\n\t.incbin "gfx/%s.bin", 0, $2000\n' % (n.upper(), n))
            f.write('.segment "GFX_%s_B"\n\t.incbin "gfx/%s.bin", $2000, $2000\n' % (n.upper(), n))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--out', default=os.path.join(ROOT, 'build', 'port', 'src'))
    ap.add_argument('--patches', default=os.path.join(ROOT, 'port', 'patches.txt'))
    a = ap.parse_args()
    P = parse_patches(a.patches)
    os.makedirs(a.out, exist_ok=True)
    used = set()
    # --- symbols.inc
    syms = []
    for l in open(os.path.join(SRC, 'symbols.inc')):
        m = re.match(r'(\w+)\s*=\s*\$([0-9A-F]+)(.*)', l)
        if not m:
            continue
        nm, v, rest = m.group(1), int(m.group(2), 16), m.group(3)
        nv = v
        for lo, hi, new in P['relocate']:
            if lo <= v < hi:
                nv = new + v - lo
        for lo, hi, new in P['virtual']:
            if lo <= v < hi:
                nv = new + v - lo
        if nm in P['symbol']:
            nv = P['symbol'][nm]
        syms.append((nm, nv, v, rest.strip()))
    with open(os.path.join(a.out, 'symbols.inc'), 'w') as f:
        f.write('; generated by tools/port_build.py: um6578 symbols, relocated for the NES port\n')
        f.write('.ifndef SYMBOLS_INC\nSYMBOLS_INC = 1\n')
        for nm, nv, v, rest in syms:
            note = '' if nv == v else '  ; UM6578 $%04X' % v
            f.write('%-24s = $%04X%s\n' % (nm, nv, note))
        f.write('.endif\n')
    # --- globals.inc
    g = open(os.path.join(SRC, 'globals.inc')).read()
    extra = sorted(set(P['import']) | set(n for v in P['label'].values() for n in v))
    g += '; port platform layer\n' + ''.join('.global %s\n' % ', '.join(extra[k:k + 8]) for k in range(0, len(extra), 8))
    open(os.path.join(a.out, 'globals.inc'), 'w').write(g)
    # --- bank sources
    objs = []
    for fn in sorted(os.listdir(SRC)):
        m = re.match(r'(bank_[0-9A-F]{2})\.s$', fn)
        if not m:
            continue
        name = m.group(1)
        if int(name[5:], 16) >= 0x18:          # UM 8K banks 12-15 are empty: not in the port
            continue
        txt = open(os.path.join(SRC, fn)).read()
        open(os.path.join(a.out, fn), 'w').write(patch_file(name, txt, P, used))
        objs.append(name)
    # every patch must have matched something
    for key in P['at']:
        if ('at',) + key not in used:
            raise SystemExit('patch "at %s %04X" did not match' % key)
    for key in P['block']:
        if ('block',) + key not in used:
            raise SystemExit('patch "block %s %04X" did not match' % key)
    for key in P['label']:
        if ('label',) + key not in used:
            raise SystemExit('patch "label %s %04X" did not match' % key)
    for a_, b_ in P['replace']:
        if ('replace', a_) not in used:
            raise SystemExit('patch "replace %s" did not match' % a_)
    write_layout(a.out, objs)
    open(os.path.join(a.out, 'objects.mk'), 'w').write('PORT_GAME_OBJS := %s\n' % ' '.join(objs))
    print('port sources: %d files, %d patches applied' % (len(objs), len(used)))


if __name__ == '__main__':
    main()
