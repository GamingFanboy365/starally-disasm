# Asset extractor

`tools/extract_assets.py` pulls the game's graphics out of a dump into PNG + JSON. Output
goes to `assets/<version>/` (git-ignored: regenerate it from your own ROM).

```
python3 tools/extract_assets.py um6578                      # static part only (ROM tables)
FURB_CLI=/path/to/furb_cli python3 tools/extract_assets.py vt03 --only p1_inf_0,p2
```

## Static (ROM only)

UM6578, from the module and stage tables in bank 0:

| Output | What |
|--------|------|
| `modules/m0_screen.png` … `m2_screen.png` | the title, ranking and ending screens, rebuilt from each module's DMA lists (nametable + patterns + palette) — byte-for-byte what the game puts on screen |
| `modules/mN_tiles_pageP.png` | every 4 KiB pattern page each module loads |
| `palettes/module*.png`, `palettes/stage*.png` | all 64-entry palettes as swatches |
| `tables.json` | decoded DMA lists, palettes and stage pointer tables |

## Runtime (needs a logging emulator, see `docs/cdl_format.md`)

**Metasprites.** Every object the game draws goes through `DrawMetasprite`
(UM6578 `$F7D0`, VT03 `$F7EB`). The extractor:

1. plays the coverage scenarios with `--watch` on that routine and records, for each distinct
   metasprite (ROM offset + tile/attribute offsets), the first frame it is drawn;
2. replays the same deterministic sessions and dumps VRAM, palette and video registers at
   exactly those frames;
3. assembles each metasprite from its pieces (`dy, tile, attr, dx` … `$80`) using the tiles,
   palette, sprite size and — on VT03 — the extended CHR addressing that were live at that moment.

| Output | What |
|--------|------|
| `metasprites/ms_XXXXX.png` | one PNG per metasprite (ROM offset in the name; `_tNN_aNN` = tile/attribute offsets) |
| `metasprites/index.json` | pieces, offsets, sprite size and where it was first seen |
| `metasprites_sheet.png` | all of them on one sheet |

VT03 sprite tiles are fetched straight from ROM: `vt03_sprite_bases()` / `vt03_sprite_row()`
implement the OneBus CHR mapping (bank registers `$2012-$2017`, outer bits `$201A`/`$4100`,
8 KiB units in extended mode, attribute bits 2-4 as address bits 10-12, 2bpp vs. 4bpp by
`$2010` bit 2) and were checked pixel-for-pixel against emulator frames.

## Unused graphics

`tools/find_unused.py` renders every graphics bank with tiles that were never displayed tinted
red (`build/unused/<version>/gfxmap_*.png`); see `docs/unused.md`.

## Results

UM6578, 187 metasprites captured from play (all four bosses, every enemy animation frame,
shots, explosions, item capsules, stage banners):

![UM6578 metasprites](images/um6578_metasprites.png)

VT03, 129 metasprites (including the GAME OVER banner and the name-entry letters):

![VT03 metasprites](images/vt03_metasprites.png)

Module screens rebuilt from ROM tables alone (title, ranking template, ending):

![UM6578 modules](images/um6578_modules.png)
