# Star Ally — disassembly

A buildable, byte-identical disassembly of **Star Ally** (© JungleTac 2003, per the
title screen), a vertical shoot-'em-up released for two NES-on-a-chip consoles:

| Version | Hardware | Image | SHA-1 |
|---------|----------|-------|-------|
| `um6578` | UMC UM6578 (NES 2.0 mapper 405) | 128 KiB PRG, 32 KiB CHR-RAM | `f92ba1fb15f819e8676d2e1a02bc19234da85716` |
| `vt03`   | V.R. Technology VT03 OneBus (mapper 256.15, Jungletac opcode encryption) | 256 KiB | `d7254b0614f790a9a4799c12bed2fb0ef443d774` |

Both are the same game built from the same source for two very different chips; see
[docs/versions.md](docs/versions.md) for how they differ.

## Building

Requirements: `cc65` (ca65/ld65), Python 3, `make`.

1. Put the original dumps in `baserom/` as `starally_um6578.nes` and `starally_vt03.nes`
   (only needed to regenerate sources; the build itself only needs the files in this repo).
2. `make` — builds `build/um6578/starally_um6578.nes` and `build/vt03/starally_vt03.nes` and
   checks both against the SHA-1s above.

The VT03 build runs `tools/scramble.py` after linking to re-apply the Jungletac opcode
encryption (sources are plain 6502; see [docs/hardware/vt03.md](docs/hardware/vt03.md)).

## Layout

```
um6578/, vt03/        per-version sources
  src/bank_XX.s         one file per bank (fixed engine bank = bank_04 on UM6578, bank_1E on VT03)
  src/symbols.inc       generated register/RAM names
  gfx/                  binary graphics pieces .incbin'ed by the sources
  symbols.txt           THE place for names and comments (feeds the generator)
  <ver>.cfg             ld65 memory map
cdl/                  code/data logs from the patched emulator (coverage data)
tools/
  disasm.py             CDL-guided disassembler -> ca65 sources (make regen)
  games.py              per-version memory-map knowledge
  coverage.py           scripted play sessions that grow the CDL
  match.py              carries routine names from one version to the other
  scramble.py           VT03 opcode encryption (post-link)
  extract_assets.py     graphics/palettes/metasprites/maps -> PNG + JSON
  port_build.py         UM6578 sources + port/patches.txt -> NES port sources
  port_gfx.py           UM6578 screens/stages -> NES graphics sets
  mkpatch.py            BPS/IPS patches
port/
  patches.txt           what the NES port changes in the game code
  platform/platform.s   the MMC3 platform layer
docs/
  hardware/             UM6578 and VT03 notes
  game/                 engine internals (modules, stage scripts, objects, sprites)
  wiki/                 MediaWiki-style articles about the game
  unused.md             unused content found so far
  port.md               the NES (MMC3) port: how it works
```

## How the disassembly is produced

1. An emulator with a **code/data logger** (Furbtendulator/furb_cli plus a logging extension —
   GPL-2.0, kept outside this CC0 repository; see [docs/cdl_format.md](docs/cdl_format.md)): every
   ROM byte is marked as executed (and at which CPU address), read as data (and by which
   instruction), fetched by the PPU as graphics, or copied by DMA.
2. `tools/coverage.py` plays both versions with scripted input — attract mode, every menu
   option, one- and two-player games, and complete runs with an infinite-lives patch — and
   merges the logs into `cdl/*.cdl`.
3. `tools/disasm.py` turns ROM + log + `symbols.txt` into ca65 sources. Executed bytes are
   code; code is also followed statically from them, from the vectors and through
   jump tables it recognises; everything else is data, annotated with whether the game was
   seen reading it. Each line carries its CPU address, and code that never ran in the logs is
   marked `(not seen executing)` — a good place to look for unused content.

Because every hand-written name and comment lives in `symbols.txt`, the sources can be
regenerated (`make regen`) whenever coverage improves, without losing work. See
[docs/CONTRIBUTING.md](docs/CONTRIBUTING.md).

## Status

Completion is measured by `tools/progress.py` (`make progress` refreshes this table):

<!-- PROGRESS:BEGIN -->
| Version | Bytes identified | Code verified running | Labels named | Routines named | RAM named | **Overall** |
|---------|-----------------|-----------------------|--------------|----------------|-----------|-------------|
| um6578 | 95.4% | 86.6% | 100.0% | 100.0% | 100.0% | **96.4%** `███████████████████░` |
| vt03 | 80.3% | 88.1% | 100.0% | 100.0% | 100.0% | **93.7%** `███████████████████░` |

<sub>um6578: 87180/91427 bytes, 757/757 labels, 276/276 subroutines, 404/404 RAM addresses</sub>  
<sub>vt03: 113304/141023 bytes, 656/656 labels, 268/268 subroutines, 599/599 RAM addresses</sub>  
<!-- PROGRESS:END -->

* **Bytes identified** — share of the ROM (padding — untouched runs of 256+ identical bytes — excluded) whose role is backed by
  evidence: executed, read as data, used as graphics, or code reached from executed code.
* **Code verified running** — share of the code that was actually seen executing.
* **Labels named / Routines named** — share of global labels (routines, entry points reached
  from outside their routine or from tables, data tables, metasprites) / subroutines with a real
  name instead of an automatic `sub_XXXX` / `loc_XXXX` / `dat_XXXX` / `ms_XXXX`. Branch targets that
  are only used inside their own routine are emitted as ca65 cheap-local labels (`@loc_XXXX`),
  the usual convention for loop and skip targets, and are not counted.
* **RAM named** — share of the RAM addresses the code touches that have a name (the high byte
  of a 16-bit variable counts as named).
* **Overall** — the mean of the five. "100%" means every byte explained and every label named;
  comments and documentation come on top of that.

Both versions rebuild byte-identically.

## NES port

`make port` builds `build/port/starally_mmc3.nes`: the UM6578 game running on a standard NES
cartridge (MMC3, mapper 4, CHR-RAM) — title, menus, music, all four stages, status bar,
ranking. `make patches` makes `.bps`/`.ips` patches against the UM6578 dump. It is the original
game code plus a platform layer; see [docs/port.md](docs/port.md).

ROM images and the (GPL) emulator are not included. This repository is CC0.
