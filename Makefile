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
PORT_GFX := port/gfx/title.chr port/gfx/ranking.chr port/gfx/ending.chr

$(PORT_GFX): tools/port_convert.py baserom/starally_um6578.nes
	$(PY) tools/port_convert.py

build/port/starally_mmc3_viewer.nes: port/src/viewer.s port/viewer.cfg $(PORT_GFX)
	mkdir -p build/port
	$(CA65) -g --bin-include-dir port -o build/port/viewer.o port/src/viewer.s
	$(LD65) -C port/viewer.cfg -o $@ build/port/viewer.o

port: build/port/starally_mmc3_viewer.nes

regen:
	$(PY) tools/disasm.py um6578
	$(PY) tools/disasm.py vt03

progress:
	$(PY) tools/progress.py

clean:
	$(RM) -r build

.PHONY: all clean regen progress port $(GAMES)
