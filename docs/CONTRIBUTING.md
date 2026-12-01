# Working on the disassembly

## The loop

```
edit um6578/symbols.txt or vt03/symbols.txt
make regen        # regenerate sources from baserom + cdl + symbols
make              # rebuild and verify SHA-1
```

Do **not** hand-edit `*/src/bank_XX.s` while the generator is still in use — the next
`make regen` overwrites them. Everything goes through `symbols.txt` until the disassembly is
declared final, at which point the sources become the master copy.

## symbols.txt

One directive per line; `#` starts a comment line, `;` starts a trailing comment that is
copied into the source next to the label.

| Directive | Meaning |
|-----------|---------|
| `.include FILE` | include another symbol file (e.g. `common/nes_regs.txt`) |
| `lab C000 Name ; comment` | label at a CPU address in a fixed bank |
| `lab 1C:8123 Name` | label in a switchable bank: ROM chunk `$1C` (4 KiB chunks on UM6578, 8 KiB on VT03) |
| `rom 05C34 Name` | label at a raw PRG offset |
| `ram 0992 lives ; comment` | name for a RAM address or I/O register (emitted to `symbols.inc`) |
| `cmt 05C34 text` | comment line placed above that PRG offset |
| `code 05C34` | force code at an offset (for code only reachable through computed jumps) |
| `data 05C34 05C40` | force a range to be data |
| `word 05C34 12` | a table of 12 `.word` pointers |

Conventions: routines `CamelCase`, RAM `snake_case`, hardware registers `UPPER_CASE`
(`UM_`/`VT_` prefixes for the chip extensions). Unnamed labels are `sub_XXXX` (JSR targets),
`loc_XXXX` (branch/jump targets), `dat_XXXX` (data) — in banked code prefixed with the chunk
number (`loc_1C_8123`).

## Growing coverage

Coverage needs an emulator that writes the log format in [cdl_format.md](cdl_format.md).
The one used so far is furb_cli with a logging extension; it is GPL-2.0 and must stay out of
this CC0 repository (`emu/` is git-ignored for a local copy). `FURB_CLI=/path/to/furb_cli
python3 tools/coverage.py um6578` runs the scripted sessions and merges the
result into `cdl/um6578.cdl`. To add a scenario, add an entry to `scenarios()`; cheat
patches used to reach late content live in `PATCHES` and only change opcode bytes in place,
so the log stays valid for the original ROM.

## Names across versions

`python3 tools/match.py um6578 vt03 --apply` appends names for routines whose decoded
instruction sequence matches uniquely. Check the result: RAM was relocated between the
versions, so comments that mention addresses may need adjusting.
