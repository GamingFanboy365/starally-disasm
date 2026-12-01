# Porting Star Ally to a standard NES cartridge

Status: **ready to start** — every routine, label and RAM address in both versions is named
(see the README's progress table), so every touch point of UM6578/VT03-only hardware is
identifiable by name. This document records the
target, the reference we are borrowing techniques from, and every hardware difference that
has to be bridged.

## Target: MMC3 (TxROM), like Gun Nac

*Gun Nac* (Compile/Tonkin House, 1991; `baserom/gunnac_usa.nes`, mapper 4, TLROM,
128 KiB PRG + 128 KiB CHR-ROM) is the reference: a fast vertical shooter on a stock NES
that keeps a busy screen smooth with three techniques, all of which Star Ally needs.

What a trace of Gun Nac in play shows, per frame:

* **CHR banking instead of VRAM uploads.** Graphics never travel through `$2007` during
  play; MMC3 bank registers (`$8000/$8001`) are rewritten from three places each frame
  (main loop at `$EFD7-$F01F`, and both IRQ handlers), switching 1 KiB/2 KiB CHR banks.
  Animation, palette-cycling-like effects and per-stage tiles are all bank swaps.
* **Two scanline IRQs per frame** (`$C000/$E001` armed twice; handlers at `$8FB1` and
  `$F20B`). Each one swaps CHR banks mid-screen, giving different tile sets to different
  screen regions (playfield vs. status area) — effectively more than 256 BG tiles on screen.
* **Fixed code bank + paged data.** `$E000-$FFFF` fixed, the other windows paged as needed.

Star Ally's own engine already looks like this at the CPU level — a fixed engine bank,
data paged into one 8 KiB window (`SetPrgBank`), all graphics moved in bulk at scene start
and streamed by list during stages — so MMC3 is a natural fit.

Proposed cartridge: **TKROM/TLROM-class MMC3, 256 KiB PRG, 256 KiB CHR-ROM, 8 KiB PRG-RAM**
(the VT03 build already keeps its game state in `$6000-$7FFF`, and UM6578 needs 8 KiB of
work RAM — see below).

## Which version to port from

| | UM6578 | VT03 |
|-|--------|------|
| Colour depth | 2bpp (NES-compatible tiles) | 4bpp (16-colour tiles) |
| Opcodes | plain | encrypted (trivial to undo — the build already does) |
| Graphics path | DMA from ROM to CHR-RAM | fetched from ROM by the PPU |
| Per-tile palette | yes (2-byte nametable entries) | no (attribute-based, like NES) |
| Work RAM | 8 KiB at `$0000-$1FFF` | 2 KiB + 8 KiB PRG-RAM |

**Graphics come from UM6578** (already 2bpp NES-format tiles; VT03's 4bpp art would have to
be re-drawn). **Memory layout ideas come from VT03**, which already relocated the game state
from UM6578's extended RAM into `$6000-$7FFF` — the same move the port needs.

## Milestones

1. **Screen viewer — done.** `make port` builds `build/port/starally_mmc3_viewer.nes`, a standard
   iNES mapper-4 (MMC3) ROM, 32 KiB PRG + 32 KiB CHR-ROM, that shows the title, ranking and
   ending screens converted automatically from the UM6578 data by `tools/port_convert.py`
   (Start/A/Select cycles). It proves the graphics pipeline:
   * two-byte UM6578 nametables -> one-byte NES nametables + attribute tables;
   * up to 12 UM6578 palettes -> 4 NES palettes (chosen to minimise colour error per 16x16 cell;
     tiles are re-coloured for their cell's palette);
   * tiles gathered from many 4 KiB CHR pages into one 256-tile pattern table;
   * the ending (290 tiles) is split at scanline 128 with the MMC3 IRQ switching the background
     CHR banks, Gun Nac style.
   Known compromises: the greyed-out menu items come out purple and the small green planet yellow
   (the palette chooser picks the 4 palettes covering the most screen area); tuning the chooser
   or hand-editing those cells will fix them.
2. Title screen running the real title code (cursor sprite, menu input) on an MMC3 platform layer.
3. Stage 1 playable: map streaming and metatiles converted, sprites, player and enemies.
4. All stages, sound driver on the 2A03, ranking and name entry.

## Measurements

`tools/port_analyze.py` read emulator dumps taken once a second through a complete UM6578
play-through and counted what is on screen during play (playfield = the 32-row two-byte
nametable at PPU `$2000`):

| Stage | Screens sampled | BG tiles on one screen (max) | BG tiles in the whole stage | BG palettes on one screen (max) | 16x16 cells mixing palettes | Sprite tile pairs on one frame (max) | in the whole stage |
|---|---|---|---|---|---|---|---|
| 1 | 181 | 266 | 269 | 11 | 13.6% | 24 | 83 |
| 2 | 167 | 132 | 207 | 9 | 4.9% | 22 | 85 |
| 3 | 201 | 146 | 250 | 10 | 27.5% | 21 | 82 |
| 4 | 219 | 116 | 228 | 9 | 1.6% | 23 | 79 |

What this means for the port:

* **Tiles are not the problem.** Every stage needs at most ~270 distinct background tiles in
  total, so one 4 KiB pattern table per stage plus a few MMC3 1 KiB bank swaps (or a mid-screen
  CHR switch like Gun Nac's) covers it; stage 1 is the only one that brushes the 256 limit, and
  only by counting the two off-screen rows being built.
* **Sprites fit easily:** at most 24 sprite tile pairs on screen and ~85 per stage — well inside
  one 4 KiB sprite pattern table.
* **Palettes are the real work.** Stages show up to 9-11 background palettes at once (the NES has 4)
  and stage 3 mixes palettes inside 27.5% of 16x16 cells. The conversion has to (a) merge
  palettes that differ only in colours that never appear together, (b) re-colour tiles so a 16x16
  cell uses one palette, and (c) for what remains, redraw — stage 3 (the nebula / flesh corridor)
  needs the most hand work, stage 4 almost none.

## Differences to bridge (UM6578 → MMC3)

1. **8 KiB work RAM → 2 KiB + 8 KiB PRG-RAM.** Everything at `$0800-$1FFF` moves to
   `$6000-$77FF`. Because the disassembly is relocatable, this is a matter of changing
   `ram` symbols — once every access goes through a symbol. (`tools/disasm.py` reports
   unnamed absolute RAM accesses; the port can't start until there are none in that range.)
2. **DMA (`$4048-$404F`).** Three uses:
   * palette upload `$0340` → `$2040` every NMI → a normal 32-byte `$3F00` upload;
   * bulk CHR/nametable loads at scene start → CHR becomes bank switching (no copy at all);
     nametable loads become a decompress/copy loop during forced blank;
   * the per-frame nametable row (`$C49E`, 64 bytes) and status bar (`$E03D`) → a
   `$2007` loop in vblank (32 + ~29 bytes fits comfortably; Gun Nac moves more).
3. **Two-byte nametable entries with per-tile palette and per-tile CHR page.** The biggest
   change. NES nametables have one byte per tile, the CHR page is global (per MMC3 bank) and
   palettes are chosen per 16×16 area by the attribute table. Plan:
   * the extractor (`tools/extract_assets.py`) already produces each stage's tile set and
     map; a converter re-indexes each screen's tiles into ≤ 256 tiles per bank set,
     grouping by the CHR page nibble into MMC3 banks;
   * per-tile palettes are reduced to per-16×16 attributes; the stage art (space, lattice,
     tendrils, flesh walls, veins) is largely made of 16×16 metatiles already, and where a
     metatile mixes palettes the converter reports it for hand-fixing;
   * the map streamer writes one byte per tile plus an attribute byte every 4 tiles.
4. **64-entry palette (16 BG palettes).** The NES has 4 BG + 4 sprite palettes. Each stage
   uses a subset; the converter picks the 4 most-used per stage and remaps the rest.
   Rewriting palettes mid-frame is impractical on the NES, so the HUD must share the
   playfield's palettes.
5. **Sprite pattern page via `$2008` bits 2-3.** Becomes MMC3 sprite CHR banks (`R2-R5`).
6. **Timer IRQ (`$4034`)** → MMC3 scanline IRQ (`$C000/$C001/$E000/$E001`), used the
   same way Gun Nac uses it.
7. **Boot handshake (`$4031`, `$4020`) and PCM (`$4027`)** — removed. Sound effects that use
   the PCM DAC become DPCM samples or square/noise effects.
8. **Multicart base (`prg_base`)** — becomes 0.

## Work plan

1. Finish naming every access to `$2008`, `$2040-$207F`, `$4020-$404F` (UM6578) — the
   complete list of hardware touch points is generated by
   `grep -n "UM_" um6578/src/*.s`.
2. Name all RAM above `$07FF`; add a relocation layer in `symbols.txt` (a second symbol set
   for the port).
3. Asset pipeline: extractor → MMC3 CHR banks + 1-byte nametables + attribute tables.
4. Replace the platform layer (`SetPrgBank`, `RunDMAList`, `UploadPalette`, NMI status bar,
   IRQ) with MMC3 versions in a new `port/` tree that includes the shared game code.
5. Test in a standard emulator (Mesen/FCEUX) and against Gun Nac's timing as a sanity
   reference for sprite counts and IRQ placement.
