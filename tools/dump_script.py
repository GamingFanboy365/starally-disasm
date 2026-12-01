#!/usr/bin/env python3
"""Decompile the stage script (UM6578) into a readable listing.

    python3 tools/dump_script.py [--md docs/game/script.md]

The whole game is one script starting at $EFE8 (all four StageScriptTable entries point there);
it changes stage itself with opcode $26. The interpreter (ScriptStep, $C855) runs one command
per script tick: ScriptTick advances only every ($098B + 1) frames, and an extra wait counter
($89) can delay it further.
"""
import argparse, os, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

# opcode -> (mnemonic, total length, description)
OPS = {}
SPAWN_BLOCK = {}
for op in range(0x20):
    OPS[op] = ('spawn', 3, 'spawn formation $%02X at the positions in the 16-bit mask' % op)
# lengths checked against the code/data log (which bytes the opcode fetch at $C857 read)
for op in (0x0D, 0x0E, 0x0F, 0x10):
    OPS[op] = ('spawn_single', 1, 'spawn one large object (16-byte parameter block in the handler)')
OPS[0x11] = ('spawn_arg', 2, 'spawn with one argument byte (handler $CAE4)')
OPS.update({
    0x20: ('toggle_script', 1, 'toggle the script-enable flag ($86)'),
    0x21: ('tick_rate', 2, 'script tick mask ($098B): one command every (arg+1) frames'),
    0x22: ('wait', 2, 'extra wait counter ($89)'),
    0x23: ('scroll_speed', 2, 'background scroll speed (also used repeatedly as a one-tick wait)'),
    0x24: ('halt', 1, 'stop: the handler returns without advancing'),
    0x25: ('blackout', 1, 'all palettes to black, flag the player'),
    0x26: ('change_stage', 2, 'switch to stage arg: header, map, palette, scroll'),
    0x27: ('load_gfx', 2, 'queue DMA list arg of the stage\'s list table (done in the next NMI)'),
    0x28: ('apply_palette', 1, 'copy palette_src to palette_buf'),
    0x29: ('clear_objects', 1, 'remove all objects'),
    0x2A: ('wait_flag', 1, 'wait until $099A is set (e.g. a boss destroyed), then clear it'),
    0x2B: ('toggle_split', 1, 'toggle the mid-screen timer IRQ ($099F, timer $09A0/$09A1)'),
    0x2C: ('repeat', 2, 'start a loop of arg iterations'),
    0x2D: ('end_repeat', 1, 'loop back while iterations remain'),
    0x2E: ('nop', 1, 'skip'),
    0x2F: ('game_clear', 1, 'end of the game: set the cleared flag and leave the game loop'),
    0x30: ('sound', 2, 'request sound arg'),
})
# spawn opcodes that are aliases (same handler as another opcode)
ALIAS = {0x12: 0x01, 0x13: 0x02, 0x14: 0x04, 0x15: 0x05}
ALIAS.update({k: 0x00 for k in range(0x16, 0x20)})


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--md')
    ap.add_argument('--game', default='um6578', choices=('um6578', 'vt03'))
    a = ap.parse_args()
    rom = open(os.path.join(ROOT, 'baserom', 'starally_%s.nes' % a.game), 'rb').read()[16:]
    # fixed bank location and script start (VT03: StageScriptTable at $CAA7 has one entry per
    # stage, $F037/$F1CD/$F360/$F504, but the script also chains them with change_stage)
    base_cpu, base_off, start = {'um6578': (0xC000, 0x4000, 0xEFE8), 'vt03': (0xC000, 0x3C000, 0xF037)}[a.game]
    o = start - base_cpu + base_off
    if a.game == 'vt03':
        # VT03 only: $31 ends a stage (stage++ and leave the stage loop; the next stage starts at
        # its own StageScriptTable entry, which follows directly). $26 exists but is unused, and
        # $27 is a stub (graphics are fetched from ROM, nothing to stream).
        OPS[0x31] = ('next_stage', 1, 'VT03: stage++, leave the stage loop (next stage starts at its table entry)')
        OPS[0x27] = ('load_gfx', 2, 'VT03: does nothing (no graphics streaming needed)')
    out = []
    stage = 1
    out.append('### Stage 1')
    out.append('')
    out.append('| Addr | Bytes | Command | |')
    out.append('|------|-------|---------|-|')
    run = None
    used = set()

    def flush():
        nonlocal run
        if run:
            addr, n, arg = run
            out.append('| `$%04X` | `23 %02X` ×%d | scroll_speed %d | %s |' % (addr, arg, n, arg,
                       'acts as a %d-tick wait' % n if n > 1 else ''))
            run = None
    while True:
        op = rom[o]
        cpu = o - base_off + base_cpu
        if op not in OPS:
            flush()
            out.append('| `$%04X` | `%02X` | ?? | unknown opcode, listing stops |' % (cpu, op))
            break
        mn, ln, desc = OPS[op]
        used.add(op)
        bs = rom[o:o + ln]
        if op == 0x23 and ln == 2:
            if run and run[2] == bs[1]:
                run = (run[0], run[1] + 1, run[2])
            else:
                flush()
                run = (cpu, 1, bs[1])
            o += ln
            continue
        flush()
        hexb = ' '.join('%02X' % b for b in bs)
        if mn == 'spawn_single':
            text = 'spawn_single $%02X' % op
            note = ''
        elif mn == 'spawn_arg':
            text = 'spawn_arg $%02X %d' % (op, bs[1])
            note = ''
        elif mn == 'spawn':
            mask = bs[1] | bs[2] << 8
            text = 'spawn $%02X%s mask %s' % (op, ' (=%02X)' % ALIAS[op] if op in ALIAS else '',
                                              format(mask, '016b'))
            note = ''
        elif ln == 2:
            text = '%s %d' % (mn, bs[1])
            note = desc if mn not in ('scroll_speed',) else ''
        else:
            text = mn
            note = desc
        out.append('| `$%04X` | `%s` | %s | %s |' % (cpu, hexb, text, note))
        o += ln
        if op == 0x26 or op == 0x31:
            stage = bs[1] + 1 if op == 0x26 else stage + 1
            if stage > 4:
                break
            out.append('')
            out.append('### Stage %d' % stage)
            out.append('')
            out.append('| Addr | Bytes | Command | |')
            out.append('|------|-------|---------|-|')
        if op in (0x2F, 0x24):
            break
    end = o - base_off + base_cpu
    text = '\n'.join(out)
    if a.md:
        hdr = ['# The stage script (%s)' % a.game.upper(), '',
               'Generated by `tools/dump_script.py --game %s`. The game is one script at `$%04X-$%04X`'
               ' in the fixed bank; stages change through `change_stage`. One command runs per script tick.'
               % (a.game, start, end - 1), '',
               'Spawn masks: one bit per slot/position of the formation (bit 0 rightmost).'
               ' Opcodes never used by the script: ' +
               ', '.join('`$%02X`' % k for k in sorted(set(OPS) - used)) + '.', '',
               '## Opcodes', '', '| Op | Name | Length | Meaning |', '|----|------|--------|---------|']
        for k in sorted(OPS):
            if k < 0x20 and k not in (0x00, 0x01, 0x0D, 0x11):
                continue
            mn, ln, desc = OPS[k]
            rng = {0x01: '-`$0C`, `$12-$1F`', 0x0D: '-`$10`'}.get(k, '')
            hdr.append('| `$%02X`%s | %s | %d | %s |' % (k, rng, mn, ln,
                       'spawn a formation; handler per opcode ($12-$1F alias earlier ones)' if mn == 'spawn' else desc))
        hdr += ['', '## Listing', '']
        open(a.md, 'w').write('\n'.join(hdr) + '\n' + text + '\n')
    print(text)
    print('\nscript ends at $%04X; opcodes used: %s' % (end, ' '.join('%02X' % k for k in sorted(used))), file=sys.stderr)


if __name__ == '__main__':
    main()
