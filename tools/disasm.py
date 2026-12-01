#!/usr/bin/env python3
"""CDL-guided disassembler that emits ca65 sources which rebuild the ROM byte-for-byte.

    python3 tools/disasm.py um6578|vt03 [--rom ROM] [--cdl CDL]

Inputs
  baserom/<game>.nes            the original dump (not in git)
  cdl/<game>.cdl                code/data log (format: docs/cdl_format.md)
  <game>/symbols.txt            hand-maintained names and comments (see docs/CONTRIBUTING.md)
Outputs
  <game>/src/bank_XX.s          one file per ROM chunk
  <game>/src/header.s           iNES header
  <game>/<game>.cfg             ld65 linker configuration

The generator is re-runnable: every hand annotation lives in symbols.txt, so the
sources can be regenerated after more coverage is collected without losing work.
"""
import argparse, os, re, sys
from collections import Counter, defaultdict

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from opcodes import OPS, SIZE
import games

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

F_OP, F_OPND, F_DATA, F_DUMMY, F_PPU, F_DMA, F_2007 = 1, 2, 4, 8, 0x10, 0x20, 0x40


def load_cdl(path, size):
    """CDL file: flags[n] u8, exec addr[n] u16, data addr[n] u16, reader pc[n] u16 (older logs lack the last)."""
    if not path or not os.path.exists(path):
        return bytearray(size), [0] * size, [0] * size, [0] * size
    raw = open(path, 'rb').read()
    assert len(raw) in (size * 5, size * 7), 'CDL size mismatch'
    flags = bytearray(raw[:size])
    a = memoryview(raw[size:size * 3]).cast('H').tolist()
    d = memoryview(raw[size * 3:size * 5]).cast('H').tolist()
    r = memoryview(raw[size * 5:size * 7]).cast('H').tolist() if len(raw) == size * 7 else [0] * size
    return flags, a, d, r


class Symbols:
    """symbols.txt format (one per line, '#' comments):
         rom  <romoffset-hex>  <name>  [; comment]     a label at a ROM offset
         ram  <addr-hex>       <name>  [; comment]     a RAM / register constant
         cmt  <romoffset-hex>  <comment>               a line comment above that offset
         code <romoffset-hex>                          force code at offset (static entry)
         data <romoffset-hex> [<end-hex>]              force data
         word <romoffset-hex> <count>                  table of .word pointers
    """
    def __init__(self, path):
        self.rom, self.romc, self.ram, self.ramc, self.cmt = {}, {}, {}, {}, defaultdict(list)
        self.code, self.data, self.words = set(), [], []
        self.labs = []
        self.tnames = []
        self.words16 = set()
        if not os.path.exists(path):
            return
        self.load(path)

    def load(self, path):
        for ln in open(path, encoding='utf-8'):
            if ln.startswith('.include'):
                self.load(os.path.join(ROOT, ln.split()[1]))
                continue
            ln = ln.rstrip('\n')
            if not ln.strip() or ln.lstrip().startswith('#'):
                continue
            body, _, comment = ln.partition(';')
            p = body.split()
            k = p[0]
            if k == 'names':
                # names <table spec> <pattern with {i}> [sub=<pattern with {i} and {j}>]
                sub = None
                for extra in p[3:]:
                    if extra.startswith('sub='):
                        sub = extra[4:]
                self.tnames.append((p[1], p[2], sub))
                continue
            if k == 'lab':
                self.labs.append((p[1], p[2], comment.strip()))
                continue
            if k == 'rom':
                o = int(p[1], 16); self.rom[o] = p[2]
                if comment.strip(): self.romc[o] = comment.strip()
            elif k in ('ram', 'ram16'):
                a = int(p[1], 16); self.ram[a] = p[2]
                if k == 'ram16' or '16-bit' in comment:
                    self.words16.add(p[2])
                if comment.strip(): self.ramc[a] = comment.strip()
            elif k == 'cmt':
                self.cmt[int(p[1], 16)].append(ln.split(None, 2)[2] if len(ln.split(None, 2)) > 2 else '')
            elif k == 'code':
                self.code.add(int(p[1], 16))
            elif k == 'data':
                s = int(p[1], 16); e = int(p[2], 16) if len(p) > 2 else s + 1
                self.data.append((s, e))
            elif k == 'word':
                self.words.append((int(p[1], 16), int(p[2])))


class Disasm:
    def __init__(self, g, rom, cdl):
        self.g = g
        self.hdr, self.prg = rom[:16], rom[16:]
        self.n = len(self.prg)
        self.flags, self.caddr, self.daddr, self.rpc = cdl
        self.sym = Symbols(os.path.join(ROOT, g.DIR, 'symbols.txt'))
        self.cs = g.CHUNK
        self.nchunks = self.n // self.cs
        self.base = [None] * self.nchunks
        self.kind = ['data'] * self.nchunks
        self.find_bases()
        seen_names = {}
        for addr, name, comment in self.sym.labs:
            o = self.addr_to_off(addr)
            if name in seen_names and seen_names[name][0] != o:
                raise SystemExit('symbols.txt: %s used for two addresses (%s and %s)' % (name, seen_names[name][1], addr))
            seen_names[name] = (o, addr)
            self.sym.rom[o] = name
            if comment:
                self.sym.romc[o] = comment

    # ---------------------------------------------------------------- mapping
    def find_bases(self):
        g, cs = self.g, self.cs
        for c in range(self.nchunks):
            votes = Counter()
            for o in range(c * cs, (c + 1) * cs):
                f = self.flags[o]
                if f & (F_OP | F_OPND):
                    votes[self.caddr[o] & ~(cs - 1) & 0xFFFF] += 4
                elif f & F_DATA and self.daddr[o] >= 0x6000:
                    votes[self.daddr[o] & ~(cs - 1) & 0xFFFF] += 1
            if c in g.FORCE_BASE:
                self.base[c] = g.FORCE_BASE[c]
            elif votes:
                self.base[c] = votes.most_common(1)[0][0]
            else:
                self.base[c] = g.default_base(c)
            blk = self.prg[c * cs:(c + 1) * cs]
            if c in g.CHR_CHUNKS:
                self.kind[c] = 'chr'
            elif blk.count(0) == len(blk) or blk.count(0xFF) == len(blk):
                self.kind[c] = 'fill'
            else:
                self.kind[c] = 'prg'

    def addr_to_off(self, spec):
        """'C000' (fixed area) or '1C:8123' (ROM chunk $1C) -> ROM offset."""
        if ':' in spec:
            c, a = spec.split(':')
            c, a = int(c, 16), int(a, 16)
            assert self.base[c] <= a < self.base[c] + self.cs, spec
            return c * self.cs + a - self.base[c]
        a = int(spec, 16)
        for c in self.g.FIXED:
            if self.base[c] <= a < self.base[c] + self.cs:
                return c * self.cs + a - self.base[c]
        raise ValueError('%s is not in a fixed bank; use chunk:addr' % spec)

    def op(self, o):
        """Opcode byte at o as the CPU sees it (VT03 Jungletac carts scramble opcode bits)."""
        return self.g.decode_op(self.prg[o])

    def chunk_of(self, o):
        return o // self.cs

    def cpu_of(self, o):
        c = self.chunk_of(o)
        return self.base[c] + (o - c * self.cs)

    def resolve(self, addr, from_off):
        """CPU address -> ROM offset, choosing the chunk visible from from_off. None if outside ROM."""
        if addr < 0x6000:
            return None
        fc = self.chunk_of(from_off)
        # same chunk first
        if self.base[fc] <= addr < self.base[fc] + self.cs:
            return fc * self.cs + addr - self.base[fc]
        # a fixed chunk mapped there
        for c in self.g.FIXED:
            if self.base[c] <= addr < self.base[c] + self.cs:
                return c * self.cs + addr - self.base[c]
        # the companion chunks (e.g. the other half of an 8K bank pair)
        for c in self.g.companions(fc):
            if self.base[c] <= addr < self.base[c] + self.cs:
                return c * self.cs + addr - self.base[c]
        return None

    # ---------------------------------------------------------------- analysis
    def analyse(self):
        n = self.n
        self.is_code = bytearray(n)      # 1 = opcode start, 2 = operand
        self.labels = {}                 # rom offset -> name
        self.label_kind = {}
        self.forced_data = bytearray(n)
        for s, e in self.sym.data:
            for o in range(s, e):
                self.forced_data[o] = 1
        word_tables = {}
        for s, cnt in self.sym.words:
            word_tables[s] = cnt
            for o in range(s, s + cnt * 2):
                self.forced_data[o] = 1
        self.word_tables = word_tables

        entries = [o for o in range(n) if self.flags[o] & F_OP] + sorted(self.sym.code)
        for c in range(self.nchunks):
            if self.kind[c] != 'prg':
                continue
        # vectors of the reset chunk
        self.vec_off = self.g.vector_offset(self)
        vectors = []
        if self.vec_off is not None:
            for i, nm in enumerate(('NMI', 'RESET', 'IRQ')):
                a = self.prg[self.vec_off + 2 * i] | self.prg[self.vec_off + 2 * i + 1] << 8
                t = self.resolve(a, self.vec_off)
                if t is not None:
                    entries.append(t)
                    vectors.append((t, nm))
        self.static_only = set()
        self.seen = set()
        self.verified = set(o for o in range(n) if self.flags[o] & F_OP)
        self.auto_tables = {}
        self.flood(entries)
        for _ in range(20):
            new = self.find_tables()
            if not new:
                break
            self.flood(new)
        for t, nm in vectors:
            self.add_label(t, nm + '_Handler' if nm != 'RESET' else 'Reset', 'sub')

    def flood(self, work):
        work = list(work)
        while work:
            o = work.pop()
            if o in self.seen:
                continue
            path = self.trace_path(o, self.verified)
            self.seen.add(o)
            if path is None:
                continue
            for p, targets in path:
                if self.is_code[p] == 1:
                    continue
                op = self.op(p)
                ln = SIZE[OPS[op][1]]
                self.is_code[p] = 1
                for k in range(1, ln):
                    self.is_code[p + k] = 2
                if not (self.flags[p] & F_OP):
                    self.static_only.add(p)
                for t in targets:
                    if t not in self.seen:
                        work.append(t)

    def insns_after(self, o, count):
        out = []
        while len(out) < count and o < self.n and self.is_code[o] == 1:
            out.append(o)
            o += SIZE[OPS[self.op(o)][1]]
        return out

    @property
    def ind_vectors(self):
        if not hasattr(self, '_iv'):
            self._iv = set()
        iv = set()
        for o in range(self.n):
            if self.is_code[o] == 1 and self.op(o) == 0x6C:
                iv.add(self.prg[o + 1] | self.prg[o + 2] << 8)
        self._iv = iv
        return iv

    def find_tables(self):
        """Find interleaved pointer tables: lda T,r / ... / lda T+1,r, used for jmp (zp) or data.
        Returns new code entry points."""
        new = []
        iv = self.ind_vectors
        for o in range(self.n):
            if self.is_code[o] != 1 or self.op(o) not in (0xB9, 0xBD):
                continue
            t = self.prg[o + 1] | self.prg[o + 2] << 8
            if t < 0x8000:
                continue
            nxt = self.insns_after(o, 8)
            hit = None
            for k, p in enumerate(nxt[1:5], 1):
                if self.op(p) == self.op(o) and (self.prg[p + 1] | self.prg[p + 2] << 8) == t + 1:
                    hit = k
                    break
            if hit is None:
                continue
            # a jump table if the pointer is then used by jmp (zp) -- here or anywhere else
            stores = [self.prg[p + 1] | (self.prg[p + 2] << 8 if self.op(p) == 0x8D else 0)
                      for p in nxt[1:hit + 3] if self.op(p) in (0x85, 0x8D)]
            is_jump = any(self.op(p) == 0x6C for p in nxt[hit:hit + 4]) or \
                any(z in iv for z in stores)
            T = self.resolve(t, o)
            if T is None or T in self.auto_tables or T in self.word_tables:
                continue
            ce = (self.chunk_of(T) + 1) * self.cs
            cand = []                       # (target offset, entry read?, target executed?)
            while T + 2 * len(cand) + 1 < ce and len(cand) < 128:
                e = T + 2 * len(cand)
                if self.is_code[e] or self.is_code[e + 1] or self.forced_data[e]:
                    break
                if cand and (e in self.labels or e in self.sym.rom):
                    break
                a = self.prg[e] | self.prg[e + 1] << 8
                r = self.resolve(a, e)
                if r is None or (is_jump and self.op(r) not in OPS):
                    break
                cand.append((r, bool(self.flags[e] & F_DATA or self.flags[e + 1] & F_DATA), bool(self.flags[r] & F_OP)))
            # length: up to the last entry the game was seen using, then any plausible continuation
            used = [k for k, (r, rd, ex) in enumerate(cand) if rd or (is_jump and ex)]
            cnt = used[-1] + 1 if used else 0
            while is_jump and cnt < len(cand) and (cand[cnt][2] or self.static_plausible(cand[cnt][0])):
                cnt += 1
            ents = [r for r, _, _ in cand[:cnt]]
            if not cnt:
                continue
            self.auto_tables[T] = (cnt, is_jump)
            self.word_tables[T] = cnt
            for k in range(cnt * 2):
                self.forced_data[T + k] = 1
            if is_jump:
                new += ents
                self.jump_targets = getattr(self, 'jump_targets', set()) | set(ents)
        return new

    def static_plausible(self, r):
        p = self.trace_path(r, self.verified)
        return p is not None and len(p) >= 2

    def trace_path(self, start, verified):
        """Follow straight-line code from start; returns [(off, [branch targets])] or None if it
        runs into data/illegal opcodes (then the path is discarded unless CDL-verified)."""
        out = []
        o = start
        cend = (self.chunk_of(start) + 1) * self.cs
        while True:
            if o >= cend or self.forced_data[o]:
                return out if out else None
            if self.is_code[o] == 1:
                return out
            if self.is_code[o] == 2:
                return None if o not in verified else out
            op = self.op(o)
            if op not in OPS:
                return None if start not in verified and not out else (out if all(p in verified for p, _ in out) else None)
            mn, mode = OPS[op]
            ln = SIZE[mode]
            if o + ln > cend:
                return None
            # do not statically run into bytes the CDL saw read as data
            if o not in verified:
                for k in range(ln):
                    f = self.flags[o + k]
                    if f & (F_DATA | F_PPU | F_DMA) and not f & (F_OP | F_OPND):
                        return None if not out else out if all(p in verified for p, _ in out) else None
            targets = []
            if mode == 'rel':
                d = self.prg[o + 1]
                t = (self.cpu_of(o) + 2 + (d - 256 if d > 127 else d)) & 0xFFFF
                r = self.resolve(t, o)
                if r is not None:
                    targets.append(r)
            elif mn in ('jsr', 'jmp') and mode == 'abs':
                t = self.prg[o + 1] | self.prg[o + 2] << 8
                r = self.resolve(t, o)
                if r is not None and self.g.static_target_ok(self, o, t):
                    targets.append(r)
            out.append((o, targets))
            if mn in ('rts', 'rti', 'brk') or (mn == 'jmp'):
                return out
            if mn == 'jsr' and self.g.jsr_no_return(self, o):
                return out
            o += ln

    def add_label(self, off, name=None, kind='loc'):
        for ts, cnt in self.word_tables.items():
            if ts < off < ts + 2 * cnt and (off - ts) % 2 == 1 and off not in self.sym.rom:
                return
        if off in self.sym.rom:
            self.labels[off] = self.sym.rom[off]
            return
        if off in self.labels and name is None:
            return
        if name is None:
            a = self.cpu_of(off)
            c = self.chunk_of(off)
            pre = {'sub': 'sub', 'loc': 'loc', 'dat': 'dat', 'ptr': 'ptr'}[kind]
            name = '%s_%04X' % (pre, a) if c in self.g.FIXED else '%s_%02X_%04X' % (pre, c, a)
        if off in self.labels and self.labels[off].startswith(('sub_', 'NMI', 'IRQ', 'Reset')) and kind != 'sub':
            return
        self.labels[off] = name

    def collect_labels(self):
        for o, nm in self.sym.rom.items():
            self.labels[o] = nm
        for o in range(self.n):
            if self.is_code[o] != 1:
                continue
            mn, mode = OPS[self.op(o)]
            if mode == 'rel':
                d = self.prg[o + 1]
                t = (self.cpu_of(o) + 2 + (d - 256 if d > 127 else d)) & 0xFFFF
                r = self.resolve(t, o)
                if r is not None:
                    self.add_label(r, None, 'loc')
            elif mode in ('abs', 'abx', 'aby', 'ind'):
                t = self.prg[o + 1] | self.prg[o + 2] << 8
                if t < 0x6000:
                    continue
                r = self.resolve(t, o)
                if r is None:
                    continue
                if mn == 'jsr':
                    self.add_label(r, None, 'sub')
                elif mn == 'jmp' and mode == 'abs':
                    self.add_label(r, None, 'loc')
                elif mn in ('sta', 'stx', 'sty', 'inc', 'dec') and r < self.n and self.g.is_rom_write_register(t):
                    continue
                else:
                    self.add_label(r, None, 'ptr' if mode == 'ind' else 'dat')
        for s, cnt in self.word_tables.items():
            for i in range(cnt):
                a = self.prg[s + 2 * i] | self.prg[s + 2 * i + 1] << 8
                r = self.resolve(a, s)
                if r is not None:
                    self.add_label(r, None, 'loc' if self.is_code[r] == 1 else 'dat')
        # pointer lists read by known readers -> word tables whose targets get typed labels
        for kind, tgt in self.g.POINTER_LISTS.items():
            o = 0
            while o < self.n - 1:
                if self.dtype(o) == kind and not self.is_code[o]:
                    start = o
                    while o < self.n - 1 and self.dtype(o) == kind and not self.is_code[o] and \
                            (o == start or o not in self.labels):
                        o += 2
                    cnt = (o - start) // 2
                    if start not in self.word_tables:
                        self.word_tables[start] = cnt
                    self.add_label(start, None, 'dat')
                    for i in range(cnt):
                        a = self.prg[start + 2 * i] | self.prg[start + 2 * i + 1] << 8
                        r = self.resolve(a, start)
                        if r is not None and r not in self.sym.rom:
                            c = self.chunk_of(r)
                            self.labels[r] = '%s_%04X' % (tgt, self.cpu_of(r)) if c in self.g.FIXED else \
                                '%s_%02X_%04X' % (tgt, c, self.cpu_of(r))
                else:
                    o += 1
        # vectors
        if self.vec_off is not None:
            self.labels.setdefault(self.vec_off, 'Vectors')
        self.apply_table_names()
        self.make_locals()

    def apply_table_names(self):
        """'names' directives: give every entry of a pointer table a name from a pattern; with
        sub=, the entries of the tables it points to are named too. Never overrides a 'lab' name,
        and an entry shared by several slots keeps the name of the first."""
        import re as _re
        auto = _re.compile(r'^(sub|loc|dat|ptr|ms)_')
        def entries(start):
            if start not in self.word_tables:
                return []
            out = []
            for i in range(self.word_tables[start]):
                a = self.prg[start + 2 * i] | self.prg[start + 2 * i + 1] << 8
                out.append(self.resolve(a, start))
            return out
        def setname(o, nm):
            if o is None or o in self.sym.rom:
                return
            if o in self.labels and not auto.match(self.labels[o]):
                return
            self.labels[o] = nm
        for spec, pat, sub in self.sym.tnames:
            t = self.addr_to_off(spec)
            for i, r in enumerate(entries(t)):
                setname(r, pat.format(i=i))
                if sub and r is not None:
                    for j, r2 in enumerate(entries(r)):
                        setname(r2, sub.format(i=i, j=j))

    def make_locals(self):
        """Turn branch targets that are only reached from inside their own routine into ca65
        cheap-local labels (@name). A routine's scope runs from one global label to the next, so
        this is iterated until no local is referenced from outside its scope."""
        refs = {}
        def ref(t, src):
            refs.setdefault(t, []).append(src)
        for o in range(self.n):
            if self.is_code[o] != 1:
                continue
            mn, mode = OPS[self.op(o)]
            if mode == 'rel':
                b = self.prg[o + 1]
                t = (self.cpu_of(o) + 2 + (b - 256 if b > 127 else b)) & 0xFFFF
            elif mode in ('abs', 'abx', 'aby', 'ind'):
                t = self.prg[o + 1] | self.prg[o + 2] << 8
                if t < 0x6000:
                    continue
            else:
                continue
            r = self.resolve(t, o)
            if r is None:
                continue
            if r in self.labels:
                ref(r, o)
            else:
                for k in range(1, 4):
                    if r - k in self.labels:
                        ref(r - k, -1)          # 'label+k' expressions: keep global
                        break
        for s_, cnt in self.word_tables.items():
            for i in range(cnt):
                a = self.prg[s_ + 2 * i] | self.prg[s_ + 2 * i + 1] << 8
                r = self.resolve(a, s_)
                if r is not None:
                    ref(r, -1)                  # referenced from a table: keep global
        group = {}
        for gi, grp in enumerate(self.groups()):
            for c in grp:
                group[c] = gi
        cand = set(o for o, nm in self.labels.items()
                   if nm.startswith('loc_') and o not in self.sym.rom and self.is_code[o] == 1)
        while True:
            glob = sorted(o for o in self.labels if o not in cand)
            import bisect
            drop = set()
            for o in cand:
                i = bisect.bisect_right(glob, o)
                lo = glob[i - 1] if i else None
                hi = glob[i] if i < len(glob) else self.n
                if lo is None or group[self.chunk_of(lo)] != group[self.chunk_of(o)] or self.is_code[lo] == 2:
                    drop.add(o)
                    continue
                for src in refs.get(o, []):
                    if src < 0 or not (lo <= src < hi) or group[self.chunk_of(src)] != group[self.chunk_of(o)]:
                        drop.add(o)
                        break
            if not drop:
                break
            cand -= drop
        for o in cand:
            self.labels[o] = '@' + self.labels[o]

    # ---------------------------------------------------------------- output
    def lab_for_addr(self, t, from_off, size=1):
        """Expression for CPU address t as seen from from_off."""
        if t < 0x6000 or (0x6000 <= t < 0x8000 and not self.g.PRG_AT_6000):
            if t in self.sym.ram:
                return self.sym.ram[t]
            if t - 1 in self.sym.ram and self.g.word_ram(t - 1) and self.sym.ram[t - 1] in self.sym.words16:
                return self.sym.ram[t - 1] + '+1'
            return None
        r = self.resolve(t, from_off)
        if r is None:
            return None
        if r in self.labels:
            return self.labels[r]
        # mid-instruction or mid-data: use nearest label before within 16 bytes
        for k in range(1, 4):
            if r - k in self.labels and self.chunk_of(r - k) == self.chunk_of(r):
                return '%s+%d' % (self.labels[r - k], k)
        return None

    def fmt_operand(self, o):
        op = self.op(o)
        mn, mode = OPS[op]
        ln = SIZE[mode]
        if ln == 1:
            return mn + (' a' if mode == 'acc' else '')
        b1 = self.prg[o + 1]
        if mode == 'imm':
            return '%s #$%02X' % (mn, b1)
        if mode == 'rel':
            d = b1 - 256 if b1 > 127 else b1
            t = (self.cpu_of(o) + 2 + d) & 0xFFFF
            l = self.lab_for_addr(t, o)
            return '%s %s' % (mn, l if l else '$%04X' % t)
        if ln == 2:
            l = self.sym.ram.get(b1)
            if not l and b1 - 1 in self.sym.ram and self.g.word_ram(b1 - 1) and self.sym.ram[b1 - 1] in self.sym.words16:
                l = self.sym.ram[b1 - 1] + '+1'
            v = l if l else '$%02X' % b1
            return {'zp': '%s %s', 'zpx': '%s %s,x', 'zpy': '%s %s,y',
                    'izx': '%s (%s,x)', 'izy': '%s (%s),y'}[mode] % (mn, v)
        t = b1 | self.prg[o + 2] << 8
        l = self.lab_for_addr(t, o)
        if l is None:
            v = '$%04X' % t
        else:
            v = l
        pre = 'a:' if t < 0x100 and mode != 'ind' else ''
        return {'abs': '%s %s%s', 'abx': '%s %s%s,x', 'aby': '%s %s%s,y', 'ind': '%s (%s%s)'}[mode] % (mn, pre, v)

    def write(self):
        g = self.g
        out = os.path.join(ROOT, g.DIR, 'src')
        os.makedirs(out, exist_ok=True)
        # drop previously generated bank sources / gfx pieces (they are regenerated below)
        for d_, pat in ((out, re.compile(r'bank_[0-9A-F]{2}\.s$')),
                        (os.path.join(ROOT, g.DIR, 'gfx'), re.compile(r'bank_[0-9A-F]{2}\.bin$'))):
            if os.path.isdir(d_):
                for fn in os.listdir(d_):
                    if pat.match(fn):
                        os.remove(os.path.join(d_, fn))
        files = []
        # header
        with open(os.path.join(out, 'header.s'), 'w') as f:
            f.write('; iNES / NES 2.0 header\n.segment "HEADER"\n')
            f.write('\t.byte "NES", $1A\n')
            f.write('\t.byte ' + ', '.join('$%02X' % b for b in self.hdr[4:]) + '\n')
            f.write('; %s\n' % g.HEADER_NOTE)
        files.append('header')
        # symbol include
        with open(os.path.join(out, 'symbols.inc'), 'w') as f:
            f.write('; generated from symbols.txt (RAM, registers)\n.ifndef SYMBOLS_INC\nSYMBOLS_INC = 1\n')
            for a in sorted(self.sym.ram):
                c = self.sym.ramc.get(a)
                f.write('%-24s = $%04X%s\n' % (self.sym.ram[a], a, ('  ; ' + c) if c else ''))
            f.write('.endif\n')
        # globals: every label is exported so cross-chunk references resolve at link time
        cfg_mem, cfg_seg = [], []
        for grp in self.groups():
            for k, c in enumerate(grp):
                assert self.base[c] == self.base[grp[0]] + k * self.cs, 'group %r not contiguous' % (grp,)
            name = 'bank_%02X' % grp[0]
            self.write_group(grp, os.path.join(out, name + '.s'))
            files.append(name)
            cfg_mem.append('    %s: start = $%04X, size = $%04X, type = ro, file = %%O, fill = yes, fillval = $00;'
                           % (name.upper(), self.base[grp[0]], self.cs * len(grp)))
            cfg_seg.append('    %s: load = %s, type = ro;' % (name.upper(), name.upper()))
        with open(os.path.join(ROOT, g.DIR, g.DIR + '.cfg'), 'w') as f:
            f.write('# ld65 configuration: one memory area per %dK ROM chunk, in file order\nMEMORY {\n' % (self.cs // 1024))
            f.write('    HDR: start = $0000, size = $0010, type = ro, file = %O, fill = yes;\n')
            f.write('\n'.join(cfg_mem) + '\n}\nSEGMENTS {\n    HEADER: load = HDR, type = ro;\n')
            f.write('\n'.join(cfg_seg) + '\n}\n')
        with open(os.path.join(ROOT, g.DIR, 'objects.mk'), 'w') as f:
            f.write('OBJS_%s := %s\n' % (g.DIR, ' '.join(files)))

    def groups(self):
        gs, done = [], set()
        for grp in self.g.GROUPS(self):
            gs.append(list(grp)); done.update(grp)
        for c in range(self.nchunks):
            if c not in done:
                gs.append([c])
        return sorted(gs)

    def chunk_export_list(self, c):
        lo, hi = c * self.cs, (c + 1) * self.cs
        return [self.labels[o] for o in sorted(self.labels) if lo <= o < hi and '+' not in self.labels[o]]

    def chunk_lines(self, c, path):
        cs = self.cs
        lo, hi = c * cs, (c + 1) * cs
        base = self.base[c]
        L = []
        L.append('; ROM chunk $%02X  file offset $%05X-$%05X  mapped at $%04X-$%04X' % (c, lo + 16, hi + 15, base, base + cs - 1))
        L.append('; ' + self.g.chunk_note(self, c))
        cov = self.coverage(lo, hi)
        L.append('; coverage: %d code bytes (%d seen executing), %d data bytes read, %d gfx, %d never touched' % cov)
        L.append('')
        gdir = os.path.join(os.path.dirname(path), '..', 'gfx')
        binname = 'bank_%02X.bin' % c
        wrote_bin = [False]

        def incbin(a, b):
            if not wrote_bin[0]:
                os.makedirs(gdir, exist_ok=True)
                open(os.path.join(gdir, binname), 'wb').write(self.prg[lo:hi])
                wrote_bin[0] = True
            L.append('\t.incbin "gfx/%s", $%04X, $%04X%s; $%04X-$%04X %s' % (
                binname, a - lo, b - a, ' ' * 10, self.cpu_of(a), self.cpu_of(b - 1), self.status(a)))
        if self.kind[c] == 'chr':
            L.append('; graphics data (tile patterns fetched directly by the PPU)')
        if self.kind[c] == 'fill':
            L.append('; empty (fill byte $%02X)' % self.prg[lo])
        o = lo
        pending = []
        prev_kind = None
        while o < hi:
            if o in self.sym.cmt:
                for t in self.sym.cmt[o]:
                    L.append('; ' + t)
            if o in self.labels:
                if self.is_code[o] == 1:
                    if not self.labels[o].startswith(('loc', '@')):
                        L.append('')
                c_ = self.sym.romc.get(o)
                L.append('%s:%s' % (self.labels[o], ('  ; ' + c_) if c_ else ''))
            if self.is_code[o] == 1:
                op = self.op(o)
                ln = SIZE[OPS[op][1]]
                # labels pointing inside this instruction
                for k in range(1, ln):
                    if o + k in self.labels:
                        L.append('%s := * + %d' % (self.labels[o + k], k))
                txt = self.fmt_operand(o)
                note = ''
                if o in self.static_only:
                    note = '  ; (not seen executing)'
                L.append('\t%-28s; $%04X%s' % (txt, self.cpu_of(o), note))
                o += ln
                continue
            # data run up to next label / code
            e = o + 1
            while e < hi and self.is_code[e] != 1 and e not in self.labels and e not in self.sym.cmt and e - o < 16:
                if self.status(e) != self.status(o):
                    break
                e += 1
            if o in self.word_tables or self.in_word_table(o):
                # .word entries
                wl = []
                p = o
                while p < hi and self.in_word_table(p) and (p == o or (p not in self.labels)):
                    a = self.prg[p] | self.prg[p + 1] << 8
                    l = self.lab_for_addr(a, p)
                    wl.append(l if l else '$%04X' % a)
                    p += 2
                    if len(wl) == 8:
                        break
                L.append('\t.word %s' % ', '.join(wl))
                o = p
                continue
            st = self.status(o)
            if st == 'read metasprite' or (self.labels.get(o, '').startswith('ms_') and not self.is_code[o]):
                p = o
                while p + 3 < hi and self.prg[p] != 0x80 and self.is_code[p] != 1 and (p == o or p not in self.labels):
                    L.append('\t.byte %-56s; $%04X dy tile attr dx' % (', '.join('$%02X' % b for b in self.prg[p:p + 4]), self.cpu_of(p)))
                    p += 4
                if p < hi and self.prg[p] == 0x80 and (p == o or p not in self.labels):
                    L.append('\t.byte $80%54s; end' % '')
                    p += 1
                if p > o:
                    o = p
                    continue
            if self.kind[c] in ('chr', 'fill') or st == 'gfx':
                e = o + 1
                while e < hi and self.is_code[e] != 1 and e not in self.labels and e not in self.sym.cmt and \
                        (self.kind[c] != 'prg' or self.status(e) == st):
                    e += 1
                if self.kind[c] == 'fill' and len(set(self.prg[o:e])) == 1:
                    L.append('\t.res $%04X, $%02X%s; $%04X' % (e - o, self.prg[o], ' ' * 30, self.cpu_of(o)))
                    o = e
                    continue
                if e - o >= 64:
                    incbin(o, e)
                    o = e
                    continue
            L.append('\t.byte %-56s; $%04X %s' % (', '.join('$%02X' % b for b in self.prg[o:e]), self.cpu_of(o), st))
            o = e
        return L

    def write_group(self, grp, path):
        name = 'BANK_%02X' % grp[0]
        L = ['; %s: ROM chunks %s' % (name, ', '.join('$%02X' % c for c in grp)),
             '.include "symbols.inc"', '.include "globals.inc"', '.segment "%s"' % name, '']
        for c in grp:
            L += self.chunk_lines(c, path)
            L.append('')
        open(path, 'w').write('\n'.join(L) + '\n')

    def in_word_table(self, o):
        for s, cnt in self.word_tables.items():
            if s <= o < s + cnt * 2 and (o - s) % 2 == 0:
                return True
        return False

    def dtype(self, o):
        """Kind of data at o, from the instruction that read it (games.READERS)."""
        pc = self.rpc[o]
        if not pc:
            return None
        for kind, test in self.g.READERS.items():
            if test(pc):
                return kind
        return None

    def status(self, o):
        f = self.flags[o]
        if f & F_DATA:
            t = self.dtype(o)
            return 'read' + (' ' + t if t else '')
        if f & (F_PPU | F_DMA):
            return 'gfx'
        if f & F_2007:
            return 'read'
        if f & F_DUMMY:
            return 'unread'
        return 'unread'

    def coverage(self, lo, hi):
        code = sum(1 for o in range(lo, hi) if self.is_code[o])
        seen = sum(1 for o in range(lo, hi) if self.flags[o] & (F_OP | F_OPND))
        data = sum(1 for o in range(lo, hi) if not self.is_code[o] and self.flags[o] & F_DATA)
        gfx = sum(1 for o in range(lo, hi) if self.flags[o] & (F_PPU | F_DMA))
        none = sum(1 for o in range(lo, hi) if not self.is_code[o] and not self.flags[o] & ~F_DUMMY)
        return code, seen, data, gfx, none

    def write_globals(self):
        """globals.inc: every label exported/imported so any chunk can reference any other."""
        out = os.path.join(ROOT, self.g.DIR, 'src', 'globals.inc')
        names = sorted(set(v for v in self.labels.values() if '+' not in v and not v.startswith('@')))
        with open(out, 'w') as f:
            f.write('; generated: all ROM labels are global\n')
            for i in range(0, len(names), 8):
                f.write('.global %s\n' % ', '.join(names[i:i + 8]))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('game', choices=list(games.GAMES))
    ap.add_argument('--rom')
    ap.add_argument('--cdl')
    a = ap.parse_args()
    g = games.GAMES[a.game]
    rom = open(a.rom or os.path.join(ROOT, 'baserom', g.ROM), 'rb').read()
    n = len(rom) - 16
    cdl = load_cdl(a.cdl or os.path.join(ROOT, 'cdl', g.DIR + '.cdl'), n)
    d = Disasm(g, rom, cdl)
    d.analyse()
    d.collect_labels()
    d.write()
    d.write_globals()
    tot = [0] * 5
    for c in range(d.nchunks):
        cv = d.coverage(c * d.cs, (c + 1) * d.cs)
        tot = [x + y for x, y in zip(tot, cv)]
    print('%s: code %d (seen %d), data read %d, gfx %d, untouched %d, labels %d' % (a.game, *tot, len(d.labels)))


if __name__ == '__main__':
    main()
