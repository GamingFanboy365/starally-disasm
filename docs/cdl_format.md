# Code/Data Log format and the logging emulator

The files in `cdl/` were produced by an emulator extended with a code/data logger. The
emulator itself (Furbtendulator / furb_cli) is **GPL-2.0** and is *not* part of this
repository, nor is the patch that adds the logger to it; this project is CC0 and only
depends on the emulator as an external tool. The coverage tooling (`tools/coverage.py`)
runs whatever binary `FURB_CLI` points at.

Any emulator that writes the format below can be used instead.

## Command-line interface expected by `tools/coverage.py`

```
furb_cli ROM --frames N --input SCRIPT --cdl FILE [--every K --out PREFIX] --quiet --no-save
```

`--cdl FILE` loads `FILE` if it exists, keeps logging into it during the run and writes it
back at exit (so runs accumulate). For the asset extractor the dumps written with
`--every/--dump` also include a `PREFIX_fNNNN.vram` file (the PPU's 64 KiB address space as
seen through its 1 KiB bank pointers, followed by the 256 bytes of OAM), and
`--watch PC[,PC...] --watch-out FILE` writes one line each time an opcode is fetched from one
of the given addresses:

```
frame PC A X Y SP  off8000 off9000 offA000 offB000 offC000 offD000 offE000 offF000  zeropage(512 hex digits)
```

where `offXXXX` is the PRG-ROM offset currently mapped at that 4 KiB CPU window (`FFFFF` if
none).

## File layout

For a PRG-ROM of *n* bytes the file is `7n` bytes (older logs: `5n`, without the last array):

| Offset | Size | Array |
|--------|------|-------|
| 0 | n × u8 | flags |
| n | n × u16 LE | CPU address the byte was **executed** at (opcode or operand) |
| 3n | n × u16 LE | CPU address the byte was last **read as data** through |
| 5n | n × u16 LE | address of the **instruction** that last read the byte as data |

Flags:

| Bit | Meaning |
|-----|---------|
| `$01` | opcode fetch |
| `$02` | operand fetch |
| `$04` | data read by the CPU |
| `$08` | dummy read at PC (6502 implied-mode double read) — ignore |
| `$10` | fetched by the PPU while rendering (VT03 tiles come straight from PRG-ROM; 4bpp fetches are mapped back to their ROM offsets) |
| `$20` | read by the UM6578 DMA unit |
| `$40` | read by the PPU through `$2007` |

Merging logs: OR the flag bytes; for the address arrays any non-zero value may replace a
zero (`tools/coverage.py: merge`).

## What the logger has to hook

Described here so the extension can be reimplemented in any emulator:

* every CPU read at `$6000-$FFFF` that lands in PRG-ROM: opcode fetch, operand fetch (the
  read address equals PC-1 after the increment), or data read; remember the current
  instruction address for the data reads;
* PPU pattern fetches that land in PRG-ROM (OneBus). In 4bpp mode emulators commonly keep
  de-interleaved copies of the ROM; translate offsets back (`rom = (o & $F) | (o & ~$F) << 1`,
  plus `$10` for the planes-2/3 copy);
* the UM6578 DMA source reads (source = `page × $8000 + (src & $7FFF)` for `src ≥ $8000`).
