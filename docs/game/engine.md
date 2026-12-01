# Star Ally engine overview

Addresses are the UM6578 build unless noted; the VT03 build has the same structure with
RAM relocated (much of the state moved to PRG-RAM at `$6000-$7FFF`) and its own video code.
Names refer to `um6578/symbols.txt`.

## Boot

`Reset` (`$E4B4`) silences the PPU, waits two vblanks, performs the UM6578 handshake
(`$4031` ← `$65`,`$76`; `$4020` ← `$80`), fills the palette with `$0F`, clears all 8 KiB of
work RAM and records the PRG base bank (`$4040` at power-on → `prg_base`, `$09A6`). Then:

```
E575: lda #0 / sta module        ; module 0 = boot screens
      jsr RunModule
      jsr sub_ED2A               ; title menu; carry set = go round again
      bcs E575
      jmp GameMain               ; $C0B4
```

## Modules (screens)

A *module* is a self-contained screen with its own nametable, CHR and palette. The master
tables live at the start of 8 KiB bank 0 (paged in with `SelectBank0`):

| Table | Entry | Meaning |
|-------|-------|---------|
| `$8000+m` | byte | 8 KiB bank holding the module's data and code |
| `$8003+2m` | word | init routine (called with the module bank paged in) |
| `$8009+2m` | word | main routine |
| `$800F+2m` | word | DMA list A (nametable) |
| `$8015+2m` | word | DMA list B (patterns) |
| `$801B+2m` | word | 64-byte palette |

`RunModule` clears OAM, pages in the module bank, copies the palette to `palette_src`
(`$0300`), runs both DMA lists, then calls init and main through `jmp (ptr16)` with a return
address pushed by hand. There are three modules, all in bank 9:

| m | Screen | Nametable (ROM) | Patterns (ROM) |
|---|--------|-----------------|----------------|
| 0 | title menu | `$12000` | `$10000` (4 KiB) + `$06B60` (128 B) + sprites `$137A1` |
| 1 | best ranking | `$127DE` | `$11000-$11E80` + sprites `$137A1` |
| 2 | ending (pilot portrait) | `$12FBC` | `$0F000-$0FFFF` + `$138E1` + sprites `$137A1` |

Confirmed by `tools/extract_assets.py`, which rebuilds the three screens from these tables
alone. The ranking template in ROM has six "ZXH 80000" lines; the names and scores shown in
the game are written over it from RAM. There is no logo or story screen: power-on goes
straight to the title, which idles indefinitely (no attract demo).

## DMA lists

Graphics never go through `$2007`: everything is moved by the UM6578 DMA unit from lists of
7-byte entries terminated by `$FF`:

```
.byte bank           ; 8 KiB ROM bank of the source (DMA page = bank/4 + prg_base/8)
.word src            ; $8000-$9FFF; DMASourceInPage adds (bank & 3) * $2000
.word dst            ; PPU address
.word length - 1
```

`RunDMAList` runs a whole list during forced blank. `PrepareDMAEntry` only loads the
registers of the first entry and sets `dma_queued`; the NMI (`NMI_StartQueuedDMA`) starts
it in the next vblank — the stage script uses this to stream new graphics mid-stage.

## The frame

`GameLoop` (`$C0DA`) runs the game logic once, then sets bit 7 of `nmi_flags`. The NMI
handler re-arms the scanline timer, and **only if bit 7 is set** does the expensive work:
queued DMA, palette upload (`UploadPalette`: `$0340` → `$2040`), status bar
(`sub_E000`), OAM DMA. Scroll and `PPUMASK` are written every NMI regardless, so a slow
frame drops a logic update but never corrupts the display.

## Stages

`stage` (`$30`) is 0-3. `ReadStageHeader` reads bank 0:

| Table | Per stage | Copied to |
|-------|-----------|-----------|
| `$8021+s` | 8 KiB bank of the stage data (`04 04 05 05`) | `$33` |
| `$8025+2s` | map stream header | `$00/$01` |
| `$802D+2s` | (map data) | `$02/$03` |
| `$8035+2s` | (map data) | `$04/$05` |
| `$803D+2s` | DMA list (stage 0) / table of DMA lists (stages 1-3, used by script op `$27`) | `$06/$07` |
| `$8045+2s` | palette | `$08/$09` |

Only stage 0 is entered through `LoadStage`; the later stages are switched to *by the stage
script itself* (opcode `$26`), which is why their graphics tables are indexed instead of
loaded whole.

## Stage script

Enemy waves, scroll speed, palette changes, graphics streaming and stage changes are all
driven by a bytecode script at `script_ptr` (`$84`). `ScriptTick` (`$C840`) counts down a wait
timer and then calls `ScriptStep`, which dispatches through `ScriptOpTable` (49 entries):

The whole game is **one script** at `$EFE8-$F6B6` (`GameScript`): all four `StageScriptTable`
entries point at it and the script switches stages itself. Each stage ends the same way —
spawn the boss, `wait_flag` until `boss_defeated` is set, clear objects, black out, stop the
music, `change_stage`. A full decoded listing is in [script.md](script.md)
(`tools/dump_script.py`); the opcodes are:

| Opcode | Length | Meaning |
|--------|--------|---------|
| `$00-$0C` | 3 | spawn a formation; 16-bit mask of positions (`$05`, `$0A` unused) |
| `$0D-$10` | 1 | spawn the boss of stage 1-4 (`SpawnBoss1-4`) |
| `$11` | 2 | spawn with one argument |
| `$12-$1F` | 3 | aliases of `$01/$02/$04/$05` and `$00` (unused) |
| `$21` | 2 | tick rate: one command every arg+1 frames |
| `$23` | 2 | scroll speed (runs of identical `$23` are used as waits) |
| `$25` | 1 | black out |
| `$26` | 2 | change stage |
| `$27` | 2 | stream graphics (DMA list from the stage's table, next NMI) |
| `$28` | 1 | apply palette |
| `$29` | 1 | clear all objects |
| `$2A` | 1 | wait for `boss_defeated` |
| `$2B` | 1 | toggle the mid-screen timer IRQ |
| `$2C` / `$2D` | 2 / 1 | repeat N … end |
| `$2E` | 1 | nop |
| `$2F` | 1 | game cleared (ends the game loop) |
| `$30` | 2 | sound request |
| `$20`, `$22`, `$24` | 1 / 2 / 1 | toggle script / extra wait / halt — never used |

Opcode lengths were checked against the code/data log (which bytes the interpreter fetched as
opcodes during the play-throughs).

Script data is stored in the fixed area as well as in the stage banks — for instance the
first kilobyte at `$F000` is script bytes, not code (see `bank_04.s`).

## Sprites

`DrawMetasprite` (`$F7D0`) draws one metasprite from `ptr16`:

```
.byte dy, tile, attr, dx     ; repeated; dy/dx signed, relative to spr_x/spr_y (16-bit)
.byte $80                    ; end
```

Pieces that fall off-screen are skipped individually. `spr_tile_base` (`$35`) and
`spr_attr_add` (`$36`) are added to every piece (used for palette flashes and shared
animations). Hardware sprite slots are handed out starting at `oam_index`, stepping by
`$C4` (49 slots) each piece — combined with `AdvanceOAMRotation` changing the start
every frame this spreads flicker evenly when more than 8 sprites share a line.
`HideRemainingSprites` parks the unused slots at Y=`$F8`.

## Weapons and items

`FirePlayerWeapon` dispatches on `weapon` (0-4) and `weapon_level`:

| Weapon | Capsule | Player-shot type | Behaviour |
|--------|---------|------------------|-----------|
| 0 | L | 1 | straight shot, three-way spread when powered up |
| 1 | V | 2 | shots launch after a delay; at level 2 they veer towards enemies |
| 2 | F | 4 | shots in a fixed formation around the ship |
| 3 | H | 5 | angled shots, backward shots at levels 1-2 |
| 4 | B | 3 | homing |

Player-shot type 0 is the hit spark and type 7 the puffs around the ship while it explodes.
Items are object types `$25` (points), `$26` (extra life) and `$27` (weapon capsule; its
animation frame is the weapon number). Object types `$0D-$10` are the four bosses, `$20/$21`
explosions, `$28` the title cursor and `$29` the name-entry cursor. Bit 6 of `obj_active` makes
an object immune to player shots; bit 6 of a player shot makes it pierce.

## Lives and status bar

`lives` (`$0992`) starts at 4 (`InitGame`). The player-death code in bank 0
(`$83BC`, `dec lives`) is the only `dec` of it in the ROM. `UpdateLivesDisplay` builds the
status bar icons in `$1100`, and `sub_E000` DMAs `$1101` (13 bytes) and `$1300` (16 bytes) into
the status rows.
