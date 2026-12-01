#!/usr/bin/env python3
"""Run scripted play sessions in the CDL-patched emulator and merge the logs into cdl/<game>.cdl.

    python3 tools/coverage.py um6578|vt03 [--emu PATH] [--only NAME] [-j 4] [--shots]

Each scenario is (name, rom patch set, frames, input script).  Patches only change opcode bytes
in place (e.g. DEC lives -> LDA lives), so the logged offsets stay valid for the original ROM;
the patched bytes themselves are flagged exactly as the original would be.
"""
import argparse, os, random, subprocess, sys, tempfile
from concurrent.futures import ThreadPoolExecutor

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import games

# in-place cheat patches used only for coverage runs: {name: [(prg offset, expected bytes, new bytes)]}
PATCHES = {
    'um6578': {
        'inflives': [(0x3BC, b'\xCE\x92\x09', b'\xAD\x92\x09')],   # DEC lives -> LDA lives
    },
    'vt03': {
        'inflives': [(0x383BC, b'\xBE\x10\x68', b'\xDD\x10\x68')],   # DEC lives,x -> LDA lives,x (opcodes stored scrambled)
    },
}


def weave(start, end, seed, fire='TurboA', extra=''):
    """A random weaving movement pattern with constant fire."""
    rnd = random.Random(seed)
    items = []
    f = start
    dirs = ['Left', 'Right', 'Up', 'Down', 'Left+Up', 'Right+Up', 'Left+Down', 'Right+Down', '']
    while f < end:
        n = rnd.randint(8, 50)
        d = rnd.choice(dirs)
        act = '+'.join(x for x in (fire, d, extra) if x)
        if act:
            items.append('%d-%d:%s' % (f, min(end, f + n - 1), act))
        f += n
    return ';'.join(items)


def scenarios(game):
    S = []
    go = '200-205:Start;'          # both versions show the title menu by frame ~150
    # attract mode / story / demo play: no input at all
    S.append(('attract', [], 12000, ''))
    # menu: cursor through every option (both versions reach the title menu by frame ~260)
    t = ''
    S.append(('menu_topscore', [], 3000, t + '300-303:Down;340-343:Down;380-385:Start;1200-1205:Start;1300-1305:B'))
    S.append(('menu_exit', [], 3000, t + '300-303:Down;340-343:Down;380-383:Down;420-425:Start;1000-1005:Start;1100-1105:A'))
    S.append(('menu_wrap', [], 3000, t + '300-303:Up;340-343:Up;380-383:Select;420-423:Select;460-463:Down;500-503:Down;540-543:Down;580-583:Down;620-623:Down;700-705:Start'))
    # 1P runs: unpatched (game over, name entry), patched infinite lives (stage progress)
    for i in range(3):
        S.append(('p1_normal_%d' % i, [], 20000, go + weave(320, 20000, 100 + i)))
    for i in range(4):
        S.append(('p1_inf_%d' % i, ['inflives'], 90000, go + weave(320, 90000, 200 + i)))
    # 2P game: second pad weaves too
    p2 = ';'.join('%s:p2:%s' % tuple(x.split(':', 1)) for x in weave(320, 20000, 301).split(';') if x)
    S.append(('p2', [], 20000, t + '300-303:Down;340-345:Start;' + weave(420, 20000, 300) + ';' + p2))
    # game over -> ranking -> leave it with Start: covers the 2P hand-over and the return to the title
    starts = ';'.join('%d-%d:Start' % (f, f + 4) for f in range(6000, 40000, 400))
    S.append(('p2_handover', [], 40000, t + '300-303:Down;340-345:Start;' + starts))
    S.append(('p1_gameover_title', [], 30000, go + starts))
    # pause / unpause during play, reset
    S.append(('pause', [], 4000, go + weave(320, 4000, 400) + ';1000-1004:Start;1300-1304:Start;1400-1404:Select;2000-2004:Start;2005-2200:Select;2300-2304:Start;3000:cmd:reset'))
    return [s for s in S if all(p in PATCHES[game] for p in s[1])]


def merge(dst, srcs, n):
    """OR the flag bytes together; for the address arrays keep any non-zero entry (later files win)."""
    import array
    flags = bytearray(n)
    arrs = [array.array('H', bytes(2 * n)) for _ in range(3)]
    for p in ([dst] if os.path.exists(dst) else []) + srcs:
        raw = open(p, 'rb').read()
        if len(raw) not in (5 * n, 7 * n):
            continue
        for i, b in enumerate(raw[:n]):
            if b:
                flags[i] |= b
        for k in range(3 if len(raw) == 7 * n else 2):
            src = array.array('H', raw[n + 2 * n * k:n + 2 * n * (k + 1)])
            dst_a = arrs[k]
            for i, v in enumerate(src):
                if v:
                    dst_a[i] = v
    open(dst, 'wb').write(bytes(flags) + b''.join(a.tobytes() for a in arrs))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('game', choices=list(games.GAMES))
    ap.add_argument('--emu', default=os.environ.get('FURB_CLI', os.path.join(ROOT, 'emu', 'furb_cli-main', 'build', 'furb_cli')))
    ap.add_argument('--only')
    ap.add_argument('-j', type=int, default=4)
    ap.add_argument('--shots', action='store_true', help='also dump a frame every 600 frames to build/shots')
    a = ap.parse_args()
    g = games.GAMES[a.game]
    rom = open(os.path.join(ROOT, 'baserom', g.ROM), 'rb').read()
    n = len(rom) - 16
    tmp = tempfile.mkdtemp(prefix='cov_')
    jobs = [s for s in scenarios(a.game) if not a.only or a.only in s[0]]

    def run(s):
        name, patches, frames, script = s
        r = bytearray(rom)
        for p in patches:
            for off, exp, new in PATCHES[a.game][p]:
                assert r[16 + off:16 + off + len(exp)] == exp
                r[16 + off:16 + off + len(new)] = new
        rp = os.path.join(tmp, name + '.nes')
        open(rp, 'wb').write(r)
        cdl = os.path.join(tmp, name + '.cdl')
        cmd = [a.emu, rp, '--frames', str(frames), '--cdl', cdl, '--quiet', '--no-save']
        if script:
            cmd += ['--input', script]
        if a.shots:
            sd = os.path.join(ROOT, 'build', 'shots', a.game)
            os.makedirs(sd, exist_ok=True)
            cmd += ['--every', '600', '--out', os.path.join(sd, name)]
        r = subprocess.run(cmd)
        print('done' if r.returncode == 0 else 'FAILED', name, flush=True)
        return cdl if r.returncode == 0 and os.path.exists(cdl) else None

    with ThreadPoolExecutor(a.j) as ex:
        outs = list(ex.map(run, jobs))
    dst = os.path.join(ROOT, 'cdl', g.DIR + '.cdl')
    merge(dst, [o for o in outs if o], n)
    fl = open(dst, 'rb').read()[:n]
    print('%s: %d bytes executed, %d read as data, %d gfx' % (
        a.game, sum(1 for b in fl if b & 3), sum(1 for b in fl if b & 4 and not b & 3), sum(1 for b in fl if b & 0x30)))


if __name__ == '__main__':
    main()
