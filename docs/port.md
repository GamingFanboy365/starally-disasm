# Star Ally on a standard NES cartridge (MMC3)

**Status: playable.** `make port` builds `build/port/starally_mmc3.nes`, an iNES mapper-4
(MMC3) ROM, from the UM6578 version: title screen with its menu and music, top score
screen, and the whole game — all four stages, bosses, status bar, game over, ranking and
name entry. `make patches` turns it into a BPS and an IPS patch against the original dump.

It runs the **original game code**. Nothing was rewritten by hand: `tools/port_build.py`
copies the UM6578 disassembly and applies the small list of patches in
[`port/patches.txt`](../port/patches.txt); everything the UM6578 hardware did that an NES
cannot is done by a platform layer, [`port/platform/platform.s`](../port/platform/platform.s).

Tested in furb_cli (the cycle-accurate Furbtendulator core) and in cynes, with scripted
input: title menu in all directions, top score, one-player games until game over and name
entry, and complete runs through stages 1-4 with an infinite-lives patch.

## Building and patching

```
make port       # build/port/starally_mmc3.nes
make patches    # build/port/starally_mmc3.bps / .ips  (against baserom/starally_um6578.nes)
```

The patches apply to the UM6578 dump (`f92ba1fb15f819e8676d2e1a02bc19234da85716`, with its
16-byte header). The BPS patch checks that it is given the right file; IPS cannot check, so
prefer BPS. Any patcher works (Floating IPS, beat, Rom Patcher JS).

## Cartridge

| | |
|-|-|
| Mapper | 4 (MMC3), PRG mode 0, CHR mode 0 |
| PRG-ROM | 256 KiB (32 x 8 KiB) |
| CHR | 8 KiB CHR-RAM |
| PRG-RAM | 8 KiB at `$6000-$7FFF` |
| Mirroring | vertical (playfield in nametable 0, status bar in nametable 1) |

PRG banks:

| Banks | Contents |
|-------|----------|
| 0-11 | UM6578 banks 0-11, same numbers (so `SetPrgBank` just writes MMC3 R6) |
| 12 | platform layer at `$A000` (R7, set once at reset) |
| 16-29 | background graphics sets, two banks each (tables, CHR) |
| 30-31 | the UM6578 engine at `$C000-$FFFF`, the MMC3's fixed banks |

## What the port changes

### Memory

UM6578 has 8 KiB of work RAM at `$0000-$1FFF`, the NES 2 KiB. Everything above `$07FF` moves
to PRG-RAM (`+$6000`): because every RAM access in the disassembly goes through a name, this is a
change of `symbols.inc` only (`relocate` in patches.txt). Two things needed care:

* one array (`eshot_type`, `$07F0-$080F`) straddles `$0800` and is moved whole;
* seven places build pointers into that RAM from immediates (`lda #$13 / sta ptr+1`) — patched.

The UM6578's registers (`$2008`, the palette at `$2040`, `$4020-$404F`) and `PPUCTRL`/`PPUMASK`
become RAM ("virtual registers") that the platform layer reads. The platform layer itself lives in
`$6000-$67FF` and in RAM pages the game never uses (checked with emulator dumps of whole games).

### The DMA unit

Every `sta UM_DMACTRL` becomes `jsr PortDMAStart`, which performs the transfer the way the
NES can:

| UM6578 transfer | NES port |
|-----------------|----------|
| palette RAM → `$2040` | a 64-entry shadow; the 32-entry NES palette is built from it through the set's `pal_map`, so fades and palette cycling work unchanged |
| ROM/RAM → work RAM | a copy (the ranking table template) |
| two-byte nametable entries → `$2000` | converted to one byte per tile + attribute cells through the active graphics set; written to the PPU in vblank (queue) or, for whole screens, in forced blank |
| status bar → nametable page 0 (`$1000`) | NES nametable 1 |
| ROM → sprite patterns (`$0000-$1FFF`) | only remembered: a sprite tile pair is copied to CHR-RAM the first time it is drawn |
| ROM → background patterns (`$8000+`) | ignored: the set brings its converted patterns |

Nametable shadows (the UM6578 entries last written to every position) make repeated
transfers cheap — the title menu and the ranking table are re-sent every frame by the
original code, but only changes are converted.

### Graphics sets

`tools/port_gfx.py` converts, for every screen and stage, everything that can appear on it
into one 256-tile NES pattern table:

* the title, ranking and ending screens from their DMA lists, plus the text written later
  (menu items, ranking letters and digits);
* each stage from its map: every metatile on the screens the stage scrolls through (stage 1's
  launch base sits past the map's nominal height), plus the status bar font.

UM6578 tiles carry their own palette (16 background palettes, any per 8x8 tile); the NES has 4
per screen, chosen per 16x16 cell. The converter picks 4 NES palettes, each made of three
references into the UM6578 palette, that reproduce the used pixels with the least error, maps
every UM6578 palette onto one of them and re-colours tiles where needed. At run time a
16x16 cell takes the palette of the last non-blank tile written into it (module screens:
a per-cell choice made offline, except where text changes).

Sizes: title 255 tiles (3 near-duplicates merged), ranking 240, ending 255 (23 merged),
stages 221 / 201 / 236 / 218.

### Sprites

UM6578 8x16 sprites use the NES pattern-table rule (tile bit 0 picks the table) over 8 KiB of
sprite patterns; the NES has 4 KiB for them. `DrawMetasprite` and `PutSprite` store tile
numbers through `PortSprTile`, a cache: each UM6578 tile pair gets a slot in pattern table
`$1000` the first time it is drawn, its 32 bytes are fetched from the ROM range the game last
DMA'd there and uploaded in the next vblank. A whole stage uses ~85 pairs; there are 111 slots.

### Screen layout

The UM6578 playfield is one 32-row (256-line) nametable; the NES has 30 rows. New rows go to
row `(fill_y mod 240) / 8` and the vertical scroll is `scroll_y mod 240` (both 16-bit world
coordinates), so the playfield scrolls seamlessly; the game only ever scrolls up.

The status bar (UM6578: a timer IRQ switching to nametable page 0 at line 210) is an MMC3
scanline IRQ at line 209 that switches to nametable 1 and to the sprite pattern table, where
the status bar font is kept in tiles `$E0-$FF`. For the MMC3 counter to see one PPU A12
rise per line, backgrounds are at `$0000` and sprites at `$1000` (odd 8x16 tile numbers).

### Timing

The UM6578 does its uploads by DMA in no time; the NES has ~2270 CPU cycles of vblank. So:

* rows of the scrolling playfield are converted in the main loop when the game builds them
  (`PortQueueRow`) — the NMI only copies 32 bytes;
* the NES palette is rebuilt at the end of each game frame, uploaded only when it changed;
* status bar changes seen by the NMI are converted by the main loop a frame later;
* sprite patterns: at most one pair per vblank during play (two on menus);
* the game's NMI handler runs inside the port's (`rti` patched to `rts`), after the port has
  flushed its queue.

## Known differences

* Colours: four background palettes per screen instead of up to 16 — some stars, the small
  green planet and the copyright line lose colours (the converter's choices are in
  `build/port_preview/set_*.png`: original left, NES right).
* The ending screen needs more than 256 tiles; 23 near-duplicate tiles are merged.
* A newly seen sprite can be invisible for a frame while its patterns are uploaded.
* The EXIT menu item (on the original: back to the multicart menu) is not handled yet.
* DMC samples: the sound driver's (unused) DMC sample path is untouched.

## Reference: Gun Nac

*Gun Nac* (`baserom/gunnac_usa.nes`, mapper 4, TLROM) was the model for using an MMC3 for a
busy vertical shooter: fixed code bank, paged data, CHR changes instead of VRAM uploads during
play, scanline IRQs for screen regions. Star Ally needs CHR-RAM instead (its sprite patterns
are chosen at run time), but the IRQ split for the status area is the same idea.
