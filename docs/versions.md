# UM6578 vs VT03: how the two versions differ

Both builds are the same game — same four stages, same stage scripts, same enemies and
ending — compiled from one source for two very different NES-on-a-chip SoCs. Nearly every
difference is in the platform layer.

![same moments in both versions (left UM6578, right VT03)](images/versions_side_by_side.png)

*Left UM6578, right VT03, same session frame numbers of two independent random runs (so the
positions differ). Bottom: the ending in both.*

| | UM6578 | VT03 |
|-|--------|------|
| Image | 128 KiB (last 32 KiB empty) | 256 KiB (about 124 KiB filler) |
| Mapper | NES 2.0 405 | NES 2.0 256.15 (OneBus, Jungletac) |
| Opcode encryption | none | bits 5/6 of every opcode swapped |
| PRG banking | `$4040/$4041` (two 4 KiB regs used as one 8 KiB window) | `$4107` (8 KiB window) |
| Fixed engine | `$C000-$FFFF` (ROM `$04000`) | `$C000-$FFFF` (ROM `$3C000`) |
| Sound driver bank | ROM `$02000`, paged to `$8000` | ROM `$3A000` (bank `$1D`), paged to `$8000` |
| Master tables | bank 0 (ROM `$00000`) | bank `$1C` (ROM `$38000`) |
| Work RAM | 8 KiB internal at `$0000-$1FFF` | 2 KiB + 8 KiB PRG-RAM at `$6000` |
| Example: lives | `$0992` | `$6810,x` (per player) |
| Graphics storage | in PRG-ROM, DMAed into 32 KiB CHR-RAM | in ROM, fetched directly by the PPU |
| Backgrounds | 2bpp, per-tile palette (2-byte nametable entries) | **4bpp**, NES-style attribute bytes |
| Sprites | 2bpp, 8x16 | 2bpp 8x16 in play (`$2010=$1A`); 16-colour / 16-pixel-wide modes on other screens |
| Palette | 64 entries at CPU `$2040`, DMAed every frame | 128 entries of NES colour numbers (12-bit colour mode unused) |
| Nametable row upload | UM6578 DMA unit (`$4048-$404F`) | VT03 video DMA (`$4034` + `$4014`) |
| Mid-frame IRQ | UM6578 timer (`$4034-$4036`) | VT03 timer (`$4101-$4104`) |

The disassembly keeps the versions separate (`um6578/`, `vt03/`), and `tools/match.py`
carries routine names across: about 60 routines matched their UM6578 counterparts
instruction-for-instruction; the rest differ by relocated RAM or by the video code and are
named by hand.

## Stage scripts

The scripts are ~93% identical (`docs/game/script.md`, `docs/game/script_vt03.md`). Structural
differences:

* **UM6578** runs the whole game as one chained script: each stage ends with `change_stage`
  (opcode `$26`), which reloads map, palette and scroll in place, and graphics for later parts
  of a stage are streamed with `load_gfx` (`$27`) because everything must be DMAed into CHR-RAM.
* **VT03** has one script per stage (`StageScriptTable` entries `$F037/$F1CD/$F360/$F504`) and
  ends each with its own opcode **`$31`** (stage++, leave the stage loop; the main loop then starts
  the next stage normally). Its `$26` handler is never used, `$27` is a stub — the PPU reads tiles
  straight from ROM, so there is nothing to stream — and it never toggles the mid-screen IRQ
  (`$2B`) or applies a palette (`$28`) from the script.
* The VT03 launch accelerates: its opening replaces UM6578's steady scroll speed with a ramp
  `scroll_speed 1, 2, … 8` and back down.

## Same code, different addresses

Shared routines usually sit at the same or nearby addresses. Examples:

| Routine | UM6578 | VT03 |
|---------|--------|------|
| player death (`dec lives`) | `$83BC` (bank 0) | `$83BC` (bank `$1C`) |
| `DrawMetasprite` | `$F7D0` | `$F7EB` |
| `ScriptStep` | `$C855` | `$CBA5` |
| `IRQ_Handler` | `$E58C` | `$ED92` |
| unused spawn variant (`Unref_CE75`) | `$CE75` | `$CED8` |

## Why the VT03 code looks unrelated at first

With the Jungletac scramble, `LDA #` (`$A9`) is stored as `$C9`, `STA zp` (`$85`) as `$C5`, and
so on, while operands are unchanged. A byte comparison of the two ROMs therefore finds almost
no shared code even where the source is identical; decoding the opcodes (as
`tools/disasm.py` does) makes the correspondence obvious.
