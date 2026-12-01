#!/usr/bin/env python3
"""Make BPS and IPS patches that turn the original UM6578 dump into the NES (MMC3) port.

    python3 tools/mkpatch.py SOURCE TARGET OUT_BASENAME     -> OUT.bps, OUT.ips

Distributing patches instead of ROMs: whoever has the original dump applies the patch with any
BPS tool (Floating IPS, beat, Rom Patcher JS, ...). Both patches are verified by applying them
here before they are written.

BPS (byuu's format) checks the source and target CRC32s and copies runs from the source
(SourceCopy) wherever the port reuses the original's bytes -- most of the 128 KiB of game data
is unchanged -- so it stays small. IPS has no checksums and can only overwrite bytes, so it is
larger; it is made because some patchers only take IPS.
"""
import sys, zlib


# ---------------------------------------------------------------------------------- BPS
def _num(n):
    out = bytearray()
    while True:
        x = n & 0x7F
        n >>= 7
        if n == 0:
            out.append(0x80 | x)
            return bytes(out)
        out.append(x)
        n -= 1


def bps_encode(src, dst, min_copy=8):
    """Greedy encoder: SourceRead (same offset), SourceCopy (anywhere in the source),
    TargetRead (new bytes)."""
    index = {}
    K = 8
    for i in range(0, len(src) - K + 1):
        index.setdefault(src[i:i + K], []).append(i)
    out = bytearray(b'BPS1')
    out += _num(len(src)) + _num(len(dst)) + _num(0)
    lit = bytearray()
    src_rel = 0                      # SourceCopy offsets are relative to the last one
    o = 0

    def flush_lit():
        nonlocal lit
        if lit:
            out.extend(_num(((len(lit) - 1) << 2) | 1))   # TargetRead
            out.extend(lit)
            lit = bytearray()
    while o < len(dst):
        # same offset in the source?
        n = 0
        while o + n < len(dst) and o + n < len(src) and src[o + n] == dst[o + n]:
            n += 1
        if n >= min_copy:
            flush_lit()
            out.extend(_num(((n - 1) << 2) | 0))           # SourceRead
            o += n
            continue
        # anywhere in the source?
        best, best_at = 0, 0
        for at in index.get(bytes(dst[o:o + K]), [])[:64]:
            m = 0
            while o + m < len(dst) and at + m < len(src) and src[at + m] == dst[o + m]:
                m += 1
            if m > best:
                best, best_at = m, at
        if best >= min_copy:
            flush_lit()
            out.extend(_num(((best - 1) << 2) | 2))        # SourceCopy
            d = best_at - src_rel
            out.extend(_num((abs(d) << 1) | (1 if d < 0 else 0)))
            src_rel = best_at + best
            o += best
            continue
        lit.append(dst[o])
        o += 1
    flush_lit()
    out += zlib.crc32(src).to_bytes(4, 'little') + zlib.crc32(dst).to_bytes(4, 'little')
    out += zlib.crc32(bytes(out)).to_bytes(4, 'little')
    return bytes(out)


def bps_apply(src, patch):
    assert patch[:4] == b'BPS1'
    p = 4

    def num():
        nonlocal p
        data, shift = 0, 1
        while True:
            x = patch[p]
            p += 1
            data += (x & 0x7F) * shift
            if x & 0x80:
                return data
            shift <<= 7
            data += shift
    ssize, tsize, msize = num(), num(), num()
    p += msize
    assert ssize == len(src) and zlib.crc32(src) == int.from_bytes(patch[-12:-8], 'little')
    out = bytearray()
    srel = trel = 0
    while p < len(patch) - 12:
        d = num()
        cmd, n = d & 3, (d >> 2) + 1
        if cmd == 0:
            out += src[len(out):len(out) + n]
        elif cmd == 1:
            out += patch[p:p + n]
            p += n
        elif cmd == 2:
            d = num()
            srel += -(d >> 1) if d & 1 else (d >> 1)
            out += src[srel:srel + n]
            srel += n
        else:
            d = num()
            trel += -(d >> 1) if d & 1 else (d >> 1)
            for _ in range(n):
                out.append(out[trel])
                trel += 1
    assert len(out) == tsize and zlib.crc32(bytes(out)) == int.from_bytes(patch[-8:-4], 'little')
    assert zlib.crc32(patch[:-4]) == int.from_bytes(patch[-4:], 'little')
    return bytes(out)


# ---------------------------------------------------------------------------------- IPS
def ips_encode(src, dst):
    out = bytearray(b'PATCH')
    o = 0
    while o < len(dst):
        if o < len(src) and src[o] == dst[o]:
            o += 1
            continue
        if o == 0x454F46:            # "EOF" as an offset would end the patch early
            o -= 1
        e = o
        while e < len(dst) and e - o < 0xFFFF and not (e < len(src) and src[e] == dst[e] and
                                                     e + 1 < len(dst) and e + 1 < len(src) and src[e + 1] == dst[e + 1]):
            e += 1
        chunk = dst[o:e]
        if len(chunk) >= 8 and len(set(chunk)) == 1:
            out += o.to_bytes(3, 'big') + b'\x00\x00' + len(chunk).to_bytes(2, 'big') + chunk[:1]   # RLE
        else:
            out += o.to_bytes(3, 'big') + len(chunk).to_bytes(2, 'big') + chunk
        o = e
    out += b'EOF'
    if len(dst) < len(src):
        out += len(dst).to_bytes(3, 'big')      # truncation extension
    return bytes(out)


def ips_apply(src, patch):
    assert patch[:5] == b'PATCH'
    out = bytearray(src)
    p = 5
    while patch[p:p + 3] != b'EOF':
        o = int.from_bytes(patch[p:p + 3], 'big')
        n = int.from_bytes(patch[p + 3:p + 5], 'big')
        p += 5
        if n == 0:
            n = int.from_bytes(patch[p:p + 2], 'big')
            data = patch[p + 2:p + 3] * n
            p += 3
        else:
            data = patch[p:p + n]
            p += n
        if len(out) < o + n:
            out += bytes(o + n - len(out))
        out[o:o + n] = data
    p += 3
    if p + 3 <= len(patch):
        del out[int.from_bytes(patch[p:p + 3], 'big'):]
    return bytes(out)


def main():
    if len(sys.argv) != 4:
        sys.exit(__doc__)
    src = open(sys.argv[1], 'rb').read()
    dst = open(sys.argv[2], 'rb').read()
    bps = bps_encode(src, dst)
    assert bps_apply(src, bps) == dst
    ips = ips_encode(src, dst)
    assert ips_apply(src, ips) == dst
    open(sys.argv[3] + '.bps', 'wb').write(bps)
    open(sys.argv[3] + '.ips', 'wb').write(ips)
    print('%s.bps: %d bytes, %s.ips: %d bytes (verified)' % (sys.argv[3], len(bps), sys.argv[3], len(ips)))


if __name__ == '__main__':
    main()
