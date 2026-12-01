# Unused content

Found by combining the code/data logs of complete play-throughs (both versions, one and two
players, every menu option, all four stages and the ending) with static analysis
(`tools/find_unused.py`). "Unused" means *never executed / read / displayed in any coverage
run*; where something is also unreachable in the code, that is stated. Addresses are UM6578
unless noted; most items exist in both versions because both were built from one source.

Re-run `python3 tools/find_unused.py um6578` (or `vt03`) for the raw candidate lists and the
per-bank graphics usage maps (`build/unused/<version>/gfxmap_*.png`).

## Enemy formations no stage uses

The stage script spawns enemies with opcodes `$00-$1F`; each opcode's handler points the
spawner at a 13-byte block that starts with the three colours for the enemy's sprite palette
and the object type. Two handlers are complete and distinct but never appear in any of the
four stage scripts:

| Opcode | Handler | Spawns | Colours | Used twin |
|--------|---------|--------|---------|-----------|
| `$05` | `$C943` | object type `$03` | `$13 $02 $33` (purple / dark blue / pale violet) | `$04` uses the same enemy in `$16 $06 $36` (red) |
| `$0A` | `$C9BB` | object type `$06` | `$17 $00 $30` (orange / **grey** / white) | `$09` uses `$17 $21 $30` (orange / light blue / white) |

So the game has two palette variants of existing enemies that were cut (or never scripted).
Opcodes `$12-$15` are aliases of `$01/$02/$04/$05` and `$16-$1F` all point at `$00`'s
handler — placeholder slots in the table.

## Unused stage-script commands

* Control opcodes **`$20`** (`$D0C7`), **`$22`** (`$D0DC`) and **`$24`** (`$D104`) are in the opcode
  table but no stage script uses them.
* Two more command handlers exist but are **not even in the opcode table**:
  * `Unref_CE75` — a variant of `SpawnByMask` (`$CE46`) that takes an extra argument byte
    before the 16-bit spawn mask;
  * `Unref_D150` — another mask-driven spawner with its own parameter block at `$D1B7`.
  Both are present in the VT03 build as well (VT03 `$CED8`, …): left over in the shared source.

In the VT03 build, `change_stage` (`$26`, `$CE69`) also never runs — VT03 changes stages with
its own opcode `$31` instead (see `docs/versions.md`).

## Unused object types

`ObjectHandlerTable` (bank 0, `$8AA0`) has 42 entries; **21 are never spawned**: types
`$08-$0A` and `$11-$1F` all point at the generic handler `$8AF4`, and `$22-$24` point at a
bare `rts` (`$C6DC`). They are reserved slots rather than lost enemies — no unique code
belongs to them.

## Horizontal scrolling

The background engine supports scrolling in all four directions: `ScrollLeft`/`ScrollRight`,
`BuildNewColumn`, `BuildColumnLeft/Right`, `CalcColumnVRAMAddr` and `StoreColumnEntry` are
complete, but every stage only scrolls vertically, so none of it ever runs. The engine was
evidently written for (or shared with) a game that also scrolls sideways.

## Unreferenced routines

Code that nothing in the program calls, jumps to or points at (disassembled and labelled
`Unref_*` in the sources):

| Routine | What it does |
|---------|--------------|
| `Unref_01_9425` (bank 0) | object helper: copies an object's coordinates to `$2D/$2E/$2F`, calls `sub_01_9394` and adds the result to `$0930,x` |
| `Unref_01_9467` (bank 0) | `($0790,x + 8) & $7F >> 4` → `$05F0,x`: turns a direction value into an 8-way index |
| `Unref_02_8141` (sound bank) | counter logic on `$186A/$1870`, then compares `$1800` with `$1869` (driver state) |
| `Unref_02_83DC` (sound bank) | reads a channel's data through the pointer table at `$8DA1`, treating bytes ≥ `$FB` as commands |
| `Unref_02_850C` (sound bank) | decodes the high nibble of a data byte; `$F` writes `$0F` to `SND_CHN` |
| `Unref_02_8831` (sound bank) | per-channel state update writing `$18C1/$18C9` |
| `Unref_02_8A78` (sound bank) | parses two data bytes into `$18B1,x` and `$1872,x` flags |
| `Unref_FAD6` | adds the velocity bytes of a 5-byte struct at `($1A)` to its position |

(Descriptions say what the code does; what the sound routines were *for* needs the sound
driver to be documented first.)

The VT03 build contains the same routines (e.g. VT03 `1C:9425`, `1C:9467`, `1D:8141`,
`1D:8A78`, `$FAD6`).

## Code paths that never ran

Besides the above, about 80 blocks of live routines never executed. Notable ones:

* `$C159-$C17B`, the end of `GameMain` after the ranking screen returns: in a two-player game
  it hands over to player 2 (who then plays a whole game of their own), otherwise it clears the
  scores and restarts from the title. The coverage runs never left the ranking screen (they only
  pressed fire), so this did not run;
* `BuildScoreP2` / `BuildPlayer2Label` — only used once player 2 actually plays.

These are coverage gaps rather than unused content; they are listed by
`tools/find_unused.py` ("Code that never executed").

## Graphics

### UM6578
* ROM `$06000-$07FFF` (fixed bank tail): 33 non-blank tiles never copied to VRAM.
* The **ranking screen template** (module 1 nametable) contains six "ZXH ··· 80000" lines;
  the game overwrites names and scores from RAM, so the template text — and the initials
  **ZXH**, probably a developer's — is never seen as such.
* The last 32 KiB of the 128 KiB ROM (`$18000-$1FFFF`) is empty padding.

### VT03
The VT03 ROM keeps far more graphics than it shows: ~230 non-blank tiles are never fetched by
the PPU in any coverage run, concentrated in ROM `$04000-$07FFF` (about 95 tiles), `$0A000`
(50: unused glyphs of the large and small fonts, among others), `$0C000` (32), `$24000` (16)
and `$1E000` (14). See `build/unused/vt03/gfxmap_*.png` (red = never displayed). Large parts
of the ROM are filler: about 124 KiB of the 256 KiB image is untouched runs of a single byte value.

## Text

The title menu's **EXIT** item (`TitleChoice3`) clears all RAM, copies `ExitToMenuStub` to `$0002`
and runs it: the stub sets the bank registers (`$4026`, `$4040-$4047` on UM6578; `$4100`,
`$410A/$410B`, `$4107-$4109`, `$201A`, `$2018` on VT03) for the host multicart menu and jumps through
the reset vector. On a single-game dump it simply reboots. (The scripted "exit" coverage run never
had the cursor on EXIT, so this path is known from the code only.)
