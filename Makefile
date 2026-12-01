# Star Ally disassembly -- builds both versions and verifies them against the original dumps.
#   make            build + verify both
#   make um6578     / make vt03
#   make regen      regenerate sources from baserom + cdl + symbols.txt
CA65 ?= ca65
LD65 ?= ld65
PY   ?= python3

GAMES := um6578 vt03
SHA1_um6578 := f92ba1fb15f819e8676d2e1a02bc19234da85716
SHA1_vt03   := d7254b0614f790a9a4799c12bed2fb0ef443d774

all: $(GAMES)

-include um6578/objects.mk
-include vt03/objects.mk

define GAME_rules
$(1): build/$(1)/starally_$(1).nes
	@echo "$$(SHA1_$(1))  build/$(1)/starally_$(1).nes" | sha1sum -c -

build/$(1)/%.o: $(1)/src/%.s $(wildcard $(1)/src/*.inc) | build/$(1)
	$$(CA65) -g -I $(1)/src --bin-include-dir $(1) -o $$@ $$<

build/$(1)/starally_$(1).nes: $$(addprefix build/$(1)/,$$(addsuffix .o,$$(OBJS_$(1)))) $(1)/$(1).cfg
	$$(LD65) -C $(1)/$(1).cfg -o $$@ --dbgfile build/$(1)/starally_$(1).dbg -m build/$(1)/starally_$(1).map $$(filter %.o,$$^)
	$$(if $$(filter vt03,$(1)),$$(PY) tools/scramble.py $$@ build/$(1)/starally_$(1).dbg)

build/$(1):
	mkdir -p $$@
endef
$(foreach g,$(GAMES),$(eval $(call GAME_rules,$(g))))

# ---- NES (MMC3) port ----
# build/port/src: the UM6578 sources with port/patches.txt applied (tools/port_build.py)
# build/port/gfx: background graphics sets converted from the UM6578 ROM (tools/port_gfx.py)
PORT_ROM := build/port/starally_mmc3.nes

build/port/gfx/title.bin: tools/port_gfx.py tools/extract_assets.py baserom/starally_um6578.nes
	$(PY) tools/port_gfx.py

build/port/src/objects.mk: tools/port_build.py port/patches.txt $(wildcard um6578/src/*.s) um6578/src/symbols.inc
	$(PY) tools/port_build.py

$(PORT_ROM): build/port/src/objects.mk build/port/gfx/title.bin port/platform/platform.s build/um6578/starally_um6578.nes
	mkdir -p build/port/obj
	set -e; for f in build/port/src/bank_*.s build/port/src/gfxsets.s; do \
		$(CA65) -g -I build/port/src --bin-include-dir um6578 --bin-include-dir build/port -o build/port/obj/$$(basename $$f .s).o $$f; done
	$(CA65) -g -I build/port/src -o build/port/obj/platform.o port/platform/platform.s
	$(LD65) -C build/port/src/port.cfg -o $@ --dbgfile build/port/starally_mmc3.dbg -m build/port/starally_mmc3.map build/port/obj/*.o

port: $(PORT_ROM)

# patches against the original UM6578 dump (so the port can be shared without the ROM)
build/port/starally_mmc3.bps: $(PORT_ROM) tools/mkpatch.py
	$(PY) tools/mkpatch.py baserom/starally_um6578.nes $(PORT_ROM) build/port/starally_mmc3

patches: build/port/starally_mmc3.bps

regen:
	$(PY) tools/disasm.py um6578
	$(PY) tools/disasm.py vt03

progress:
	$(PY) tools/progress.py

clean:
	$(RM) -r build

.PHONY: all clean regen progress port patches $(GAMES)
