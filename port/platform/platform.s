; Star Ally NES (MMC3) port -- platform layer.
;
; The original UM6578 game code runs unchanged except for the patches in port/patches.txt.
; This file supplies what those patches call: reset, NMI/IRQ, PRG banking, and an emulation
; of the UM6578 DMA unit that turns the game's transfers into NES PPU writes:
;
;   UM6578 transfer                      NES port
;   ---------------------------------    -----------------------------------------------------
;   palette RAM -> $2040 (CPU)           64-entry UM palette shadow; the NES palette (32) is
;                                        built from it through the active set's pal_map
;   two-byte nametable entries -> $2000  one byte per tile through the set's tile tables, plus
;                                        the attribute table (16x16 palette cells)
;   ROM -> PPU $0000-$1FFF (sprites)     remembered (source records); each sprite tile pair is
;                                        copied to NES CHR-RAM $0000 the first time it is drawn
;   ROM -> PPU $8000+ (BG patterns)      ignored: the set's converted 4 KiB goes to $1000
;
; Memory: the game's RAM above $07FF lives at $6800-$7FFF (PRG-RAM), the virtual UM6578
; registers at $6000-$61FF, this layer's variables at $6200-$67FF, scratch zero page $F0-$FF.

.include "symbols.inc"
.include "globals.inc"
.include "gfxsets.inc"

NES_PPUCTRL   = $2000
NES_PPUMASK   = $2001
NES_PPUSTATUS = $2002
NES_OAMADDR   = $2003
NES_PPUSCROLL = $2005
NES_PPUADDR   = $2006
NES_PPUDATA   = $2007
NES_OAMDMA    = $4014
APU_FRAME     = $4017
DMC_CTRL      = $4010

MMC3_SELECT   = $8000
MMC3_DATA     = $8001
MMC3_MIRROR   = $A000
MMC3_RAMPROT  = $A001
MMC3_LATCH    = $C000
MMC3_RELOAD   = $C001
MMC3_IRQOFF   = $E000
MMC3_IRQON    = $E001
IRQ_LINE      = 209             ; the status bar starts on line 210 (as on the UM6578)

HUD_PALETTE   = 10              ; UM6578 palette of the status bar font
PPUCTRL_BASE  = $A0             ; NMI on, 8x16 sprites, BG patterns at $0000 (sprites: $1000,
                                ; odd tile numbers -- so PPU A12 rises once a line for the MMC3 IRQ)

; virtual UM6578 registers (see port/patches.txt)
vPPUCTRL      = PPUCTRL         ; $6000
vPPUMASK      = PPUMASK         ; $6001
vPALETTE      = UM_PALETTE      ; $6040-$607F
vDMAPAGE      = UM_DMAPAGE
vDMASRC       = UM_DMASRC_LO
vDMADST       = UM_DMADST_LO
vDMALEN       = UM_DMALEN_LO

; ---- zero page scratch (unused by the game) -------------------------------------------------
zp_src        = $F0             ; 2  main: source pointer
zp_tbl        = $F2             ; 2  main: tile table pointer
zp_t0         = $F4
zp_t1         = $F5
zp_t2         = $F6
zp_t3         = $F7
zn_ptr        = $F8             ; 2  NMI: pointer
zn_t0         = $FA
zp_tsh        = $FC             ; 2  main: tile shadow pointer
zp_ash        = $FE             ; 2  main: attr shadow pointer

; shadows of the UM6578 nametable entries on screen (rows 0-29), in RAM pages the game never
; uses ($0A00-$0DBF and $1900-$1CBF in UM6578 terms)
TSHADOW       = $6A00
ASHADOW       = $7900
vq            = $6E00           ; VRAM write queue: [hi lo n data...]..., 0
VQ_MAX        = 100             ; bytes of queue one vblank can take (module screens)
spr_map       = $6F00           ; UM sprite tile -> NES tile (even), $FF = not cached
HTSHADOW      = $7D00           ; status bar shadows (4 rows)
HASHADOW      = $7E00           ; (shadows must start on a page)

.segment "PORTRAM"
attr_tab:     .res 256          ; UM attr -> hi byte of its tile table (0 = blank)
attr_shadow:  .res 128          ; NES attribute tables (playfield, then status bar)
attr_lock:    .res 64           ; bits the conversion must not change
pal_map:      .res 32           ; NES palette entry -> UM palette index
slot_tab:     .res 16           ; UM palette -> NES slot
nes_pal:      .res 32           ; the NES palette to upload
SPR_RECS = 16
rec_dst_lo:   .res SPR_RECS     ; sprite pattern source records (newest at index rec_next-1)
rec_dst_hi:   .res SPR_RECS
rec_end_lo:   .res SPR_RECS
rec_end_hi:   .res SPR_RECS
rec_bank:     .res SPR_RECS     ; MMC3 bank of the source, $FF = RAM
rec_src_lo:   .res SPR_RECS
rec_src_hi:   .res SPR_RECS
rec_next:     .res 1
STAGE_MAX = 4
stage_slot:   .res STAGE_MAX    ; staged sprite patterns waiting for vblank
stage_data:   .res STAGE_MAX * 32
stage_count:  .res 1
stage_lock:   .res 1
next_slot:    .res 1            ; next free sprite pair slot (1..127; 0 = blank)
vq_len:       .res 1
vq_lock:      .res 1
pal_dirty:    .res 1
in_nmi:       .res 1
in_work:      .res 1            ; main code is inside a conversion (the NMI must save its state)
port_busy:    .res 1            ; main code is writing the PPU itself (forced blank)
oam_pending:  .res 1
vblank_flag:  .res 1
r6_shadow:    .res 1            ; MMC3 R6 as main code last set it
vscroll_x:    .res 1
vscroll_y:    .res 1
set_bank:     .res 1            ; bank A of the active graphics set
stage_limit:  .res 1
hud_flag:     .res 1            ; a status bar DMA list is running
redraw_pf:    .res 1
row_nes:      .res 1            ; NES row of the row being built
row_skip:     .res 1            ; ... or 1: below the visible window
spr_flush:    .res 1            ; sprite patterns replaced: flush the cache (main loop)
scroll_ram:   .res 1            ; 1: vertical scroll = scroll_y mod 240 (playfield)
hud_pend_dst: .res 2            ; status bar lines changed in the NMI (dst low byte, 0 = none)
hud_pend_src: .res 2
hud_pend_len: .res 2
dma_save:     .res 8
; --- conversion state: saved by the NMI when it interrupts a conversion (with $F0-$F7)
work_start:
dma_ctrl:     .res 1
nt_kind:      .res 1            ; 0 playfield (NT0), 1 status bar (NT1)
dma_n:        .res 1            ; entries in this chunk
nt_addr:      .res 2            ; NES nametable address of the next entry
attr_lo:      .res 1            ; dirty attribute range
attr_hi:      .res 1
out_n:        .res 1
src_bank:     .res 1            ; MMC3 bank of the transfer source, $FF = RAM
save_y:       .res 1
save_a:       .res 1
cnt_lo:       .res 1
cnt_hi:       .res 1
dmabuf:       .res 64           ; source bytes of the transfer being converted
outbuf:       .res 32           ; converted tiles
chg:          .res 32           ; entry changed (1) or already on screen (0)
n_changed:    .res 1
n_valid:      .res 1
run_end:      .res 1
work_end:
WORK_LEN = work_end - work_start
nmi_save:     .res WORK_LEN + 16

.segment "PLATFORM"

; =============================================================================================
; reset
; =============================================================================================
PortReset:
    ldx #$40
    stx APU_FRAME
    ldx #0
    stx NES_PPUCTRL
    stx NES_PPUMASK
    stx DMC_CTRL
    stx MMC3_IRQOFF
    ; CHR: 8 KiB CHR-RAM, banks R0-R5 identity
    ldx #0
@chr:
    stx MMC3_SELECT
    lda ChrInit,x
    sta MMC3_DATA
    inx
    cpx #6
    bne @chr
    lda #6
    sta MMC3_SELECT
    lda #0
    sta MMC3_DATA
    sta r6_shadow
    lda #0                      ; vertical mirroring: $2000 / $2400 side by side
    sta MMC3_MIRROR
    lda #$80                    ; PRG-RAM enabled, writable
    sta MMC3_RAMPROT
    bit NES_PPUSTATUS
@v1:
    bit NES_PPUSTATUS
    bpl @v1
    ; clear $6000-$67FF (virtual registers + this layer's RAM)
    lda #$60
    sta zp_src+1
    lda #0
    sta zp_src
    tay
@clr:
    sta (zp_src),y
    iny
    bne @clr
    inc zp_src+1
    ldx zp_src+1
    cpx #$68
    bne @clr
@v2:
    bit NES_PPUSTATUS
    bpl @v2
    ; clear CHR-RAM and both nametables ($0000-$27FF)
    bit NES_PPUSTATUS
    lda #0
    sta NES_PPUADDR
    sta NES_PPUADDR
    ldx #$28
    ldy #0
@vclr:
    sta NES_PPUDATA
    iny
    bne @vclr
    dex
    bne @vclr
    jsr SprCacheFlush
    lda #$1E
    sta vPPUMASK
    lda #$0F
    ldx #63
@pal:
    sta vPALETTE,x
    dex
    bpl @pal
    jsr BuildNesPalette
    lda #PPUCTRL_BASE
    sta NES_PPUCTRL
    jmp PortResetResume

ChrInit: .byte 0, 2, 4, 5, 6, 7

; =============================================================================================
; banking
; =============================================================================================
; A = 8 KiB bank (UM6578 numbering = MMC3 numbering for 0-11) -> $8000
PortSetPRG:
SetR6:
    sta r6_shadow
    pha
    lda #6
    sta MMC3_SELECT
    pla
    sta MMC3_DATA
    rts

; UM6578 8 KiB bank -> MMC3 bank (the engine, UM banks 2/3, is MMC3 30/31)
UmBankToMmc3:
    cmp #2
    bcc @ok
    cmp #4
    bcs @ok
    adc #28
@ok:
    rts

; =============================================================================================
; NMI / IRQ
; =============================================================================================
PortNMI:
    pha
    txa
    pha
    tya
    pha
    lda r6_shadow
    pha
    lda port_busy
    bne @skip
    inc in_nmi
    lda oam_pending
    beq @nooam
    lda #0
    sta oam_pending
    sta NES_OAMADDR
    lda #>oam_buf
    sta NES_OAMDMA
@nooam:
    bit vPPUCTRL
    bmi @game
    ldx #2
    lda vq_len
    cmp #48
    bcs @busy
    lda pal_dirty
    beq @lim
@busy:
    dex
@lim:
    stx stage_limit
    jsr PortFlushPPU
    sta MMC3_IRQOFF
    jmp @done
@game:
    lda #1
    sta stage_limit
    lda in_work                 ; main code was converting: keep its state
    beq @nosave
    ldx #WORK_LEN - 1
@sv:
    lda work_start,x
    sta nmi_save,x
    dex
    bpl @sv
    ldx #15
@sz:
    lda zp_src,x
    sta nmi_save + WORK_LEN,x
    dex
    bpl @sz
@nosave:
    jsr PortFlushData           ; the main loop's PPU data first, while the vblank is young
    jsr NMI_Handler             ; (its rti is patched to rts; it calls PortNMIPPU)
    lda in_work
    beq @done
    ldx #WORK_LEN - 1
@rs:
    lda nmi_save,x
    sta work_start,x
    dex
    bpl @rs
    ldx #15
@rz:
    lda nmi_save + WORK_LEN,x
    sta zp_src,x
    dex
    bpl @rz
@done:
    dec in_nmi
@skip:
    lda #1
    sta vblank_flag
    pla
    jsr SetR6
    pla
    tay
    pla
    tax
    pla
    rti

PortIRQ:
    ; MMC3 scanline IRQ at the status bar: background from the sprite pattern table (where the
    ; status bar font is), nametable 1 rows 0-, sprites off -- as the UM6578 timer IRQ did
    pha
    sta MMC3_IRQOFF
    lda #$B0                    ; NMI on, 8x16 sprites, BG at $1000
    sta NES_PPUCTRL
    lda #$04                    ; nametable 1, y = 0, x = 0
    sta NES_PPUADDR
    lda #$00
    sta NES_PPUSCROLL
    sta NES_PPUSCROLL
    lda #$0A
    sta NES_PPUMASK
    lda #$00
    sta NES_PPUADDR
    pla
    rti

; called by the game's NMI handler in place of CallSoundDriver
PortNMIPPU:
    jsr PortSetRegs
    ; status bar split (UM6578 timer IRQ on)
    lda timer_ctrl_shadow
    bpl @off
    lda #IRQ_LINE
    sta MMC3_LATCH
    sta MMC3_RELOAD
    sta MMC3_IRQON
    jmp CallSoundDriver
@off:
    sta MMC3_IRQOFF
    jmp CallSoundDriver

; A = lo, X = hi -> A = (X * 256 + A) mod 240 (uses Y and the stack only: NMI-safe)
Mod240:
@l:
    cpx #0
    beq @fin
    pha                         ; v = X * 256 + A = X * 16 + A (mod 240)
    txa
    lsr a
    lsr a
    lsr a
    lsr a
    tay
    txa
    asl a
    asl a
    asl a
    asl a
    tsx
    clc
    adc $0101,x
    sta $0101,x
    bcc @nc
    iny
@nc:
    tya
    tax
    pla
    jmp @l
@fin:
    cmp #240
    bcc @r
    sbc #240
@r:
    rts

; replaces "jsr SetRowDMATarget" in the row builders: also find the NES row for fill_y
PortRowTarget:
    jsr SetRowDMATarget
    ; rows below the visible window are not drawn (the playfield only scrolls up)
    lda fill_y
    sec
    sbc scroll_y
    tax
    lda fill_y+1
    sbc scroll_y+1
    bne @skip
    cpx #240
    bcs @skip
    lda fill_y
    ldx fill_y+1
    jsr Mod240
    lsr a
    lsr a
    lsr a
    sta row_nes
    lda #0
    sta row_skip
    rts
@skip:
    lda #1
    sta row_skip
    rts

; replaces QueueRowUpload: convert the row now (main loop); the NMI only uploads the queue
PortQueueRow:
    lda row_skip
    bne @q
    inc in_work
    lda #<row_buffer
    sta zp_src
    lda #>row_buffer
    sta zp_src+1
    lda #$FF
    sta src_bank
    lda #0
    sta nt_kind
    jsr RowAddress
    jsr NtConvert
    dec in_work
@q:
    lda #1
    sta row_upload_pending
    rts

; replaces "sta nmi_flags" at the end of a game frame: rebuild the NES palette here, in the
; main loop, instead of in the NMI
PortFrameReady:
    pha
    txa
    pha
    tya
    pha
    jsr PortPalDirect
    ; status bar lines the NMI saw change: convert them now
    ldx #1
@h:
    lda hud_pend_dst,x
    beq @next
    txa
    pha
    ; (the game's DMA registers may hold a queued transfer: keep them)
    ldy #7
@sv:
    lda vDMAPAGE,y
    sta dma_save,y
    dey
    bpl @sv
    lda hud_pend_dst,x
    sta vDMADST
    lda #$10
    sta vDMADST+1
    lda hud_pend_src,x
    sta vDMASRC
    lda hud_pend_dst,x          ; the lives line ($100A) comes from $1101, the score ($1044) from $1300
    cmp #$11
    lda #$11
    bcc @s
    lda #$13
@s:
    sta vDMASRC+1
    lda hud_pend_len,x
    sta vDMALEN
    lda #0
    sta vDMALEN+1
    sta hud_pend_dst,x
    lda #$C0
    jsr PortDMAStart
    ldy #7
@rs:
    lda dma_save,y
    sta vDMAPAGE,y
    dey
    bpl @rs
    pla
    tax
@next:
    dex
    bpl @h
    pla
    tay
    pla
    tax
    pla
    sta nmi_flags
    rts

; the status bar's DMA lists (ROM -> $1000) are nametable data, not sprite patterns
PortHudList:
    lda #1
    sta hud_flag
    jsr RunDMAList
    lda #0
    sta hud_flag
    rts

; replaces "jsr InitStatusPalette" in InitStage (new game) and the change-stage script op
PortStageGfxNew:
    lda #0
    beq PortStageGfx
PortStageGfxChange:
    lda #1
PortStageGfx:
    sta redraw_pf
    ldx stage
    lda StageSetBank,x
    jsr LoadSetKeep
    jmp InitStatusPalette

; all vblank PPU work; ends with the scroll and control registers
PortFlushPPU:
    jsr PortFlushData
    jmp PortSetRegs

; queued nametable writes, sprite patterns, palette
PortFlushData:
    lda #0
    sta zn_t0
    lda vq_lock
    bne @noq
    lda vq_len
    sta zn_t0
    jsr FlushQueue
@noq:
    ; a big queue used up the vblank: palette and sprite patterns wait a frame
    lda zn_t0
    cmp #40
    bcs @regs
    jsr FlushSprStage
    lda pal_dirty
    beq @regs
    lda #0
    sta pal_dirty
    bit NES_PPUSTATUS
    lda #$3F
    sta NES_PPUADDR
    lda #$00
    sta NES_PPUADDR
    ldx #0
@pal:
    lda nes_pal,x
    sta NES_PPUDATA
    inx
    cpx #32
    bne @pal
@regs:
    rts

; the PPU registers, last thing in the vblank
PortSetRegs:
    ; the playfield is 256 lines tall on the UM6578 and 240 on the NES: scroll = scroll_y mod 240
    lda scroll_ram
    beq @raw
    lda scroll_y
    ldx scroll_y+1
    jsr Mod240
    sta vscroll_y
@raw:
    lda vPPUCTRL
    and #$20                    ; keep the game's sprite size
    ora #PPUCTRL_BASE & $DF
    sta NES_PPUCTRL
    bit NES_PPUSTATUS
    lda vscroll_x
    sta NES_PPUSCROLL
    lda vscroll_y
    sta NES_PPUSCROLL
    lda vPPUMASK
    sta NES_PPUMASK
    rts

FlushQueue:
    bit NES_PPUSTATUS
    ldx #0
@next:
    lda vq,x
    beq @end
    sta NES_PPUADDR
    lda vq+1,x
    sta NES_PPUADDR
    ldy vq+2,x
    inx
    inx
    inx
@b:
    lda vq,x
    sta NES_PPUDATA
    inx
    dey
    bne @b
    jmp @next
@end:
    lda #0
    sta vq
    sta vq_len
    rts

FlushSprStage:
    lda stage_lock
    bne @none
    lda stage_limit
    beq @none
    sta zn_t0 + 1
    bit NES_PPUSTATUS
@one:
    ldx stage_count
    bne @go
@none:
    rts
@go:
    dex
    stx stage_count
    lda stage_slot,x            ; $1000 + slot * 32 -> PPU address
    lsr a
    lsr a
    lsr a
    ora #$10
    sta NES_PPUADDR
    lda stage_slot,x
    asl a
    asl a
    asl a
    asl a
    asl a
    sta NES_PPUADDR
    txa
    asl a
    asl a
    asl a
    asl a
    asl a
    tay
    .repeat 32, I
    lda stage_data + I,y
    sta NES_PPUDATA
    .endrepeat
    dec zn_t0 + 1
    beq @end
    jmp @one
@end:
    rts

PortWaitVBlank:
    lda #0
    sta vblank_flag
@w:
    lda vblank_flag
    beq @w
    rts

PortOAMDMA:
    pha
    lda in_nmi
    beq @later
    lda #0
    sta NES_OAMADDR
    pla
    sta NES_OAMDMA
    rts
@later:
    lda #1
    sta oam_pending
    pla
    rts

PortScrollX:
    sta vscroll_x
    rts

PortScrollY:                    ; module screens: the value as written
    sta vscroll_y
    pha
    lda #0
    sta scroll_ram
    pla
    rts

PortScrollYGame:                ; the playfield: from scroll_y (16-bit), mod 240, in the vblank
    pha
    lda #1
    sta scroll_ram
    pla
    rts

; =============================================================================================
; palette
; =============================================================================================
; replaces UploadPaletteDirect: palette_buf -> UM palette, then rebuild the NES palette
PortPalDirect:
    ldx #63
@c:
    lda palette_buf,x
    sta vPALETTE,x
    dex
    bpl @c
BuildNesPalette:
    ldx #31
    ldy #0
    sty save_a                  ; anything changed?
@b:
    ldy pal_map,x
    lda vPALETTE,y
    and #$3F
    cmp #$0D                    ; "blacker than black" -> black
    bne @ok
    lda #$0F
@ok:
    cmp nes_pal,x
    beq @same
    sta nes_pal,x
    inc save_a
@same:
    dex
    bpl @b
    lda save_a
    beq @r
    lda #1
    sta pal_dirty
@r:
    rts

; =============================================================================================
; graphics sets
; =============================================================================================
; hook before LoadModuleGfxA: load the module's set, then draw as the original does
PortModuleGfx:
    ldx module
    lda ModuleSetBank,x
    jsr LoadSet
    jmp LoadModuleGfxA

; A = bank A of a set. Forced blank: CHR to $1000, tables to RAM, attribute table.
LoadSet:
    ; module screens: a new screen follows, nothing to keep
    pha
    lda #0
    sta redraw_pf
    pla
LoadSetKeep:
    ; redraw_pf: 1 = re-convert the playfield on screen with the new set, 0 = clear it
    sta set_bank
    lda r6_shadow
    pha
    lda #1
    sta port_busy
    lda #0
    sta NES_PPUMASK
    ; CHR from bank B: background patterns -> $1000, status bar patterns -> $0E00
    ldx set_bank
    inx
    txa
    jsr SetR6
    bit NES_PPUSTATUS
    lda #$00                    ; background patterns -> $0000
    sta NES_PPUADDR
    sta NES_PPUADDR
    sta zp_src
    lda #$80
    sta zp_src+1
    ldx #16
    ldy #0
@chr:
    lda (zp_src),y
    sta NES_PPUDATA
    iny
    bne @chr
    inc zp_src+1
    dex
    bne @chr
    lda #$1E                    ; status bar patterns -> $1E00 (tiles $E0-$FF of the sprite table)
    sta NES_PPUADDR
    lda #$00
    sta NES_PPUADDR
    ldx #2
@hc:
    lda (zp_src),y
    sta NES_PPUDATA
    iny
    bne @hc
    inc zp_src+1
    dex
    bne @hc
    ; tables from bank A
    lda set_bank
    jsr SetR6
    ldx #0
@at:
    lda $8000,x
    sta attr_tab,x
    inx
    bne @at
    ldx #15
@st:
    lda $8100,x
    sta slot_tab,x
    dex
    bpl @st
    ldx #31
@pm:
    lda $8110,x
    sta pal_map,x
    dex
    bpl @pm
    ldx #63
@ai:
    lda $8130,x
    sta attr_shadow,x
    lda $8170,x
    sta attr_lock,x
    dex
    bpl @ai
    lda #0
    sta vq
    sta vq_len
    lda redraw_pf
    bne @keep
    ; nametable 0: blank tiles, then the attribute table
    bit NES_PPUSTATUS
    lda #$20
    sta NES_PPUADDR
    lda #$00
    sta NES_PPUADDR
    ldx #$C0
    ldy #4
@nt:
    sta NES_PPUDATA
    dex
    bne @nt
    dey
    bne @nt
    ldx #0
@wa:
    lda attr_shadow,x
    sta NES_PPUDATA
    inx
    cpx #64
    bne @wa
    jsr ClearShadows
    jmp @pf
@keep:
    lda #0
    jsr RedrawShadows
@pf:
    ; status bar: one palette for all of it (the one of UM6578 palette 10, its font's)
    bit NES_PPUSTATUS
    lda #$27
    sta NES_PPUADDR
    lda #$C0
    sta NES_PPUADDR
    ldx slot_tab+HUD_PALETTE
    lda SlotFill,x
    ldx #64
@ha:
    sta NES_PPUDATA
    dex
    bne @ha
    lda #1
    jsr RedrawShadows           ; the status bar always follows the set
    jsr SprCacheFlush           ; (the sprite pattern records stay: they do not depend on the set)
    jsr BuildNesPalette
    lda #1
    sta pal_dirty
    lda #0
    sta port_busy
    pla
    jsr SetR6
    rts

; A = 0: playfield, 1: status bar -- convert what the shadows say is on screen again (forced
; blank; the PPU is written directly)
RedrawShadows:
    sta nt_kind
    inc in_work
    lda port_busy
    pha
    lda #1
    sta port_busy
    lda #$FF
    sta attr_lo
    lda #0
    sta attr_hi
    sta nt_addr
    sta zp_t3                   ; row
    lda nt_kind
    beq @pf
    lda #$24
    ldx #4
    bne @go
@pf:
    lda #$20
    ldx #30
@go:
    sta nt_addr+1
    stx save_y                  ; rows to do
@row:
    ; 32 entries of this row from the shadows -> dmabuf, invalidating the shadows
    lda nt_addr
    sta zp_tsh
    sta zp_ash
    lda nt_addr+1
    and #$03
    pha
    clc
    ldx nt_kind
    adc ShadowT,x
    sta zp_tsh+1
    pla
    clc
    adc ShadowA,x
    sta zp_ash+1
    ldx #0
    ldy #0
@cp:
    lda (zp_tsh),y
    sta dmabuf,x
    lda (zp_ash),y
    sta dmabuf+1,x
    lda #$FF
    sta (zp_tsh),y
    sta (zp_ash),y
    inx
    inx
    iny
    cpy #32
    bne @cp
    lda #32
    sta dma_n
    lda #0
    sta n_changed
    jsr ConvertChunk
    jsr EmitChunk               ; (advances nt_addr by 32)
    dec save_y
    bne @row
    jsr EmitAttributes
    pla
    sta port_busy
    dec in_work
    rts

; the nametable on screen is unknown: every entry counts as changed next time
ClearShadows:
    lda #$FF
    ldx #0
@c:
    sta TSHADOW,x
    sta TSHADOW+$100,x
    sta TSHADOW+$200,x
    sta TSHADOW+$2C0,x
    sta ASHADOW,x
    sta ASHADOW+$100,x
    sta ASHADOW+$200,x
    sta ASHADOW+$2C0,x
    inx
    bne @c
    rts

; =============================================================================================
; sprite pattern cache
; =============================================================================================
SprCacheFlush:
    lda #$FF
    ldx #0
@m:
    sta spr_map,x
    inx
    bne @m
    lda #1
    sta next_slot
    lda #0
    sta stage_count
    sta spr_flush
    rts

; replaces "sta oam_buf,x" (DrawMetasprite) / "sta oam_buf_tile,x" (PutSprite)
PortSprTile0:
    jsr XlatSprTile
    sta oam_buf,x
    rts
PortSprTile1:
    jsr XlatSprTile
    sta oam_buf_tile,x
    rts

; A = UM6578 sprite tile -> NES tile; keeps X and Y
XlatSprTile:
    sty save_y
    ldy spr_flush               ; sprite patterns were replaced (DMA in the NMI): start over
    bne @flush
@go:
    tay
    lda spr_map,y
    cmp #$FF
    beq @miss
    ldy save_y
    rts
@flush:
    pha
    txa
    pha
    jsr SprCacheFlush
    pla
    tax
    pla
    jmp @go
@miss:
    inc in_work
    sty zp_t0                   ; UM tile
    stx zp_t1
    jsr SprAlloc
    ldx zp_t1
    ldy save_y
    dec in_work
    rts

; zp_t0 = UM tile: find its 32 pattern bytes, stage them, -> A = NES tile (0 if not possible now)
SprAlloc:
    lda stage_count
    cmp #STAGE_MAX
    bcc @room
@fail0:
    lda #1                      ; the blank pair (slot 0)
    rts
@room:
    lda next_slot
    cmp #112                    ; tiles $E0-$FF hold the status bar font
    bcc @have
    jsr SprCacheFlush           ; out of slots: start over
@have:
    ; UM pattern address = (T & 1) << 12 | (T & $FE) << 4  -> zp_t2/zp_t3 (lo/hi)
    lda zp_t0
    and #$FE
    asl a
    asl a
    asl a
    asl a
    sta zp_t2
    lda zp_t0
    and #$FE
    lsr a
    lsr a
    lsr a
    lsr a
    sta zp_t3
    lda zp_t0
    and #1
    beq @t0
    lda zp_t3
    ora #$10
    sta zp_t3
@t0:
    ; newest record containing the address
    ldx rec_next
@rec:
    dex
    bmi @fail0
    lda zp_t2                   ; addr >= dst ?
    cmp rec_dst_lo,x
    lda zp_t3
    sbc rec_dst_hi,x
    bcc @rec
    lda zp_t2                   ; addr < end ?
    cmp rec_end_lo,x
    lda zp_t3
    sbc rec_end_hi,x
    bcs @rec
    ; source = src + (addr - dst)
    lda zp_t2
    sec
    sbc rec_dst_lo,x
    sta zp_src
    lda zp_t3
    sbc rec_dst_hi,x
    sta zp_src+1
    lda zp_src
    clc
    adc rec_src_lo,x
    sta zp_src
    lda zp_src+1
    adc rec_src_hi,x
    sta zp_src+1
    lda rec_bank,x
    sta src_bank
    jsr SrcFixBank
    ; copy the 32 bytes into the staging area; the NMI leaves it alone meanwhile
    lda #1
    sta stage_lock
    lda r6_shadow
    pha
    lda src_bank
    bmi @ram
    jsr SetR6
@ram:
    lda stage_count
    asl a
    asl a
    asl a
    asl a
    asl a
    tax
    ldy #0
@cp:
    lda (zp_src),y
    sta stage_data,x
    inx
    iny
    cpy #32
    bne @cp
    pla
    jsr SetR6
    ldx stage_count
    lda next_slot
    sta stage_slot,x
    inc next_slot
    sec                         ; NES tile = slot * 2 + 1 (8x16: odd = pattern table $1000)
    rol a
    ldy zp_t0
    sta spr_map,y
    inc stage_count
    ldy #0
    sty stage_lock
    rts

; ROM source pointers live in $8000-$9FFF of their bank: if zp_src went past $9FFF, move on
; to the following bank (src_bank $FF = RAM: nothing to do)
SrcFixBank:
    lda src_bank
    bmi @done
@again:
    lda zp_src+1
    cmp #$A0
    bcc @done
    sbc #$20
    sta zp_src+1
    inc src_bank                ; next bank (UM 1 -> engine copy 30, 31 -> UM 4)
    lda src_bank
    cmp #2
    bne @n2
    lda #30
@n2:
    cmp #32
    bne @n3
    lda #4
@n3:
    sta src_bank
    jmp @again
@done:
    rts

; =============================================================================================
; the UM6578 DMA unit
; =============================================================================================
; replaces "sta UM_DMACTRL": A = control ($C0 to VRAM, $E0 to CPU space)
PortDMAStart:
    php
    sta dma_ctrl
    pha
    txa
    pha
    tya
    pha
    inc in_work
    jsr DmaSource               ; -> zp_src, src_bank
    lda dma_ctrl
    and #$20
    bne @cpu
    lda vDMADST+1
    cmp #$20
    bcc @low
    cmp #$40
    bcs @done                   ; background patterns: the set provides them
    jsr DmaNametable
    jmp @done
@low:
    ; below $2000: the status bar nametable (RAM source, or the status bar lists) or sprite patterns
    ldx src_bank
    bmi @hud
    ldx hud_flag
    bne @hud
    jsr DmaSpriteRecord
    jmp @done
@hud:
    cmp #$10
    bcc @done
    cmp #$18
    bcs @done
    jsr DmaHud
    jmp @done
@cpu:
    jsr DmaToCpu
@done:
    dec in_work
    pla
    tay
    pla
    tax
    pla
    plp
    rts

; virtual source registers -> zp_src (CPU address in the right bank) and src_bank
DmaSource:
    lda vDMASRC+1
    bmi @rom
    ; RAM: $0800-$1FFF moved to $6800-$7FFF
    sta zp_src+1
    lda vDMASRC
    sta zp_src
    lda zp_src+1
    cmp #$08
    bcc @r
    cmp #$20
    bcs @r
    adc #$60
    sta zp_src+1
@r:
    lda #$FF
    sta src_bank
    rts
@rom:
    ; 8K bank = page*4 + (src >> 13 & 3), address = $8000 | (src & $1FFF)
    lda vDMASRC
    sta zp_src
    lda vDMASRC+1
    and #$1F
    ora #$80
    sta zp_src+1
    lda vDMASRC+1
    lsr a
    lsr a
    lsr a
    lsr a
    lsr a
    and #$03
    sta zp_t0
    lda vDMAPAGE
    asl a
    asl a
    ora zp_t0
    jsr UmBankToMmc3
    sta src_bank
    rts

; CPU-space target: the palette ($2040-$207F)
DmaToCpu:
    lda vDMADST+1
    cmp #$20
    bcc DmaToRam
    bne @out
    lda vDMADST
    sec
    sbc #$40
    cmp #$40
    bcs @out
    tax                         ; palette index
    lda vDMALEN
    sta dma_n
    lda r6_shadow
    pha
    lda src_bank
    bmi @ram
    jsr SetR6
@ram:
    ldy #0
@c:
    lda (zp_src),y
    sta vPALETTE,x
    inx
    iny
    cpx #64
    bcs @e
    dec dma_n
    bpl @c
@e:
    pla
    jsr SetR6
    jsr BuildNesPalette
@out:
    rts

; ROM/RAM -> work RAM (e.g. the ranking table template): a plain copy, RAM above $07FF relocated
DmaToRam:
    sta zp_tbl+1
    lda vDMADST
    sta zp_tbl
    lda zp_tbl+1
    cmp #$08
    bcc @lo
    adc #$5F                    ; carry is set: + $60
    sta zp_tbl+1
@lo:
    lda vDMALEN
    sta cnt_lo
    lda vDMALEN+1
    sta cnt_hi
    lda r6_shadow
    pha
    lda src_bank
    bmi @ram
    jsr SetR6
@ram:
    ldy #0
@c:
    lda (zp_src),y
    sta (zp_tbl),y
    iny
    bne @nw
    inc zp_src+1
    inc zp_tbl+1
    jsr SrcFixBankR6
@nw:
    lda cnt_lo
    bne @dl
    lda cnt_hi
    beq @done
    dec cnt_hi
@dl:
    dec cnt_lo
    jmp @c
@done:
    pla
    jsr SetR6
    lda #0
    sta zp_tbl
    rts

; SrcFixBank for a copy in progress: remap R6 if the source moved to the next bank
SrcFixBankR6:
    lda src_bank
    bmi @r
    lda zp_src+1
    cmp #$A0
    bcc @r
    jsr SrcFixBank
    lda src_bank
    jsr SetR6
@r:
    rts

; ROM -> sprite patterns: record where they came from, drop cached tiles of that range
DmaSpriteRecord:
    ldx rec_next
    cpx #SPR_RECS
    bcc @room
    ; full: drop the oldest
    ldx #0
@sh:
    lda rec_dst_lo+1,x
    sta rec_dst_lo,x
    lda rec_dst_hi+1,x
    sta rec_dst_hi,x
    lda rec_end_lo+1,x
    sta rec_end_lo,x
    lda rec_end_hi+1,x
    sta rec_end_hi,x
    lda rec_bank+1,x
    sta rec_bank,x
    lda rec_src_lo+1,x
    sta rec_src_lo,x
    lda rec_src_hi+1,x
    sta rec_src_hi,x
    inx
    cpx #SPR_RECS - 1
    bne @sh
@room:
    lda vDMADST
    sta rec_dst_lo,x
    clc
    adc vDMALEN
    sta rec_end_lo,x
    lda vDMADST+1
    sta rec_dst_hi,x
    adc vDMALEN+1
    sta rec_end_hi,x
    inc rec_end_lo,x            ; end = dst + len - 1 + 1
    bne @e
    inc rec_end_hi,x
@e:
    lda src_bank
    sta rec_bank,x
    lda zp_src
    sta rec_src_lo,x
    lda zp_src+1
    sta rec_src_hi,x
    inx
    stx rec_next
    ; new patterns for this range: forget cached tiles (all of them -- simple and rare); the
    ; main loop does it (this may be the NMI)
    lda #1
    sta spr_flush
    rts

; two-byte entries -> nametable 0
DmaNametable:
    lda #0
    sta nt_kind
    ; the scroller's row buffer: PortQueueRow converts it in the main loop
    lda vDMASRC
    cmp #<row_buffer
    bne @plain
    lda vDMASRC+1
    cmp #>row_buffer
    bne @plain
    lda in_nmi
    bne @skip
    lda row_skip
    bne @skip
    jsr RowAddress
    jmp NtConvert
@skip:
    rts
@plain:
    ; entry index e = (dst - $2000) / 2; NES address = $2000 + e (rows 0-29)
    lda vDMADST+1
    sec
    sbc #$20
    lsr a
    sta nt_addr+1
    lda vDMADST
    ror a
    sta nt_addr
    lda nt_addr+1
    ora #$20
    sta nt_addr+1
    jsr DmaCount
    jmp NtConvert

; copy dma_n * 2 source bytes to dmabuf, advance zp_src
ReadChunk:
    lda r6_shadow
    pha
    lda src_bank
    bmi @ram
    jsr SetR6
@ram:
    lda dma_n
    asl a
    sta zp_t0
    ldy #0
@c:
    lda (zp_src),y
    sta dmabuf,y
    iny
    cpy zp_t0
    bne @c
    tya
    clc
    adc zp_src
    sta zp_src
    bcc @nc
    inc zp_src+1
@nc:
    jsr SrcFixBank
    pla
    jsr SetR6
    rts

; dmabuf entries (tile, attr) -> outbuf NES tiles; attribute cells of non-blank tiles
ConvertChunk:
    lda r6_shadow
    pha
    lda set_bank
    jsr SetR6
    ; shadow pointers: entry offset p = nt_addr & $3FF
    lda nt_addr
    sta zp_tsh
    sta zp_ash
    lda nt_addr+1
    and #$03
    pha
    clc
    ldx nt_kind
    adc ShadowT,x
    sta zp_tsh+1
    pla
    clc
    adc ShadowA,x
    sta zp_ash+1
    ; entries of this chunk on screen: n_valid = min(dma_n, max - p) (0 if p >= max)
    lda nt_addr
    sec
    sbc NtMaxLo,x
    sta zp_t0
    lda nt_addr+1
    and #$03
    sbc NtMaxHi,x
    bcs @none                   ; p >= max
    cmp #$FF
    bne @all                    ; more than 256 left
    lda zp_t0
    beq @all                    ; exactly 256 left
    lda #0
    sec
    sbc zp_t0
    cmp dma_n
    bcc @set
@all:
    lda dma_n
    jmp @set
@none:
    lda #0
@set:
    sta n_valid
    lda #0
    sta zp_tbl
    sta out_n
    ldx #0                      ; dmabuf index
@e:
    ldy out_n
    lda #0
    sta chg,y
    cpy n_valid
    bcc @in
    jmp @next
@in:
    ; unchanged since the last time?
    lda dmabuf,x
    cmp (zp_tsh),y
    bne @new
    lda dmabuf+1,x
    cmp (zp_ash),y
    bne @new
    jmp @next
@new:
    lda dmabuf,x
    sta (zp_tsh),y
    lda dmabuf+1,x
    sta (zp_ash),y
    lda #1
    sta chg,y
    inc n_changed
    ldy dmabuf+1,x              ; attr
    lda attr_tab,y
    beq @blank
    sta zp_tbl+1
    ldy dmabuf,x                ; tile
    lda (zp_tbl),y
    beq @blank
    ldy out_n
    sta outbuf,y
    lda nt_kind                 ; the status bar has one fixed palette (set at load)
    bne @next
    lda dmabuf+1,x
    lsr a
    lsr a
    lsr a
    lsr a
    tay
    lda slot_tab,y
    jsr SetCellSlot
    jmp @next
@blank:
    ldy out_n
    lda #0
    sta outbuf,y
@next:
    inc out_n
    inx
    inx
    lda out_n
    cmp dma_n
    beq @done
    jmp @e
@done:
    pla
    jsr SetR6
    rts

ShadowT: .byte >TSHADOW, >HTSHADOW
ShadowA: .byte >ASHADOW, >HASHADOW
NtMaxLo: .byte <960, <128
NtMaxHi: .byte >960, >128

; A = slot for the entry at nt_addr + out_n: update the attribute shadow (unless locked)
SetCellSlot:
    sta zp_t0                   ; slot
    stx zp_t1
    ; offset of the entry in its nametable: (nt_addr + out_n) & $3FF -> zp_t3:zp_t2
    lda nt_addr
    clc
    adc out_n
    sta zp_t2
    lda nt_addr+1
    adc #0
    and #$03
    sta zp_t3
    ; row = offset >> 5
    lda zp_t2
    lsr a
    lsr a
    lsr a
    lsr a
    lsr a
    sta save_a
    lda zp_t3
    asl a
    asl a
    asl a
    ora save_a
    cmp #30
    bcs @out
    tay                         ; row
    ; attribute byte = (row >> 2) * 8 + (col >> 2) (+64 for the status bar's table)
    and #$1C
    asl a
    sta save_a
    lda zp_t2
    and #$1F
    lsr a
    lsr a
    ora save_a
    ldx nt_kind
    beq @nt0
    ora #64
@nt0:
    tax
    ; quadrant = (row & 2) | (col >> 1 & 1)
    tya
    and #2
    sta save_a
    lda zp_t2
    lsr a
    and #1
    ora save_a
    tay
    cpx #64
    bcs @free
    lda attr_lock,x
    and QuadMask,y
    bne @out
@free:
    sty zp_t3                   ; quadrant
    lda zp_t0
    asl a
    asl a
    ora zp_t3
    tay
    lda SlotShift,y
    sta save_a
    ldy zp_t3
    lda attr_shadow,x
    and QuadClear,y
    ora save_a
    cmp attr_shadow,x
    beq @out
    sta attr_shadow,x
    cpx attr_lo
    bcs @nl
    stx attr_lo
@nl:
    cpx attr_hi
    bcc @out
    stx attr_hi
@out:
    ldx zp_t1
    rts

SlotFill:  .byte $00, $55, $AA, $FF
SlotShift: .byte $00, $00, $00, $00,  $01, $04, $10, $40,  $02, $08, $20, $80,  $03, $0C, $30, $C0

QuadMask:  .byte $03, $0C, $30, $C0
QuadClear: .byte $FC, $F3, $CF, $3F

; outbuf (out_n tiles) -> nametable at nt_addr (rows >= 30 are dropped); advance nt_addr
EmitChunk:
    ; runs of changed entries -> PPU (or queue); rows >= 30 never count as changed
    ldx #0
@scan:
    cpx dma_n
    bcs @adv
    lda chg,x
    bne @run
    inx
    jmp @scan
@run:
    ; run from x while chg
    stx zp_t3                   ; (temporarily) run start
    txa
    tay
@len:
    iny
    cpy dma_n
    bcs @lend
    lda chg,y
    bne @len
@lend:
    tya
    sec
    sbc zp_t3
    sta out_n                   ; run length
    sty run_end
    ; PPU address = nt_addr + start
    lda zp_t3
    clc
    adc nt_addr
    sta zp_t2
    lda nt_addr+1
    adc #0
    sta zp_t3
    jsr EmitBeginAt
    ldx zp_t2                   ; start index again = zp_t2 - nt_addr (low byte)
    txa
    sec
    sbc nt_addr
    tax
@b:
    lda outbuf,x
    jsr EmitByte
    inx
    cpx run_end
    bne @b
    jsr EmitEnd
    ldx run_end
    jmp @scan
@adv:
    lda nt_addr
    clc
    adc dma_n
    sta nt_addr
    bcc @nc
    inc nt_addr+1
@nc:
    rts

EmitAttributes:
    lda attr_lo
    cmp #128
    bcs @none
    ; PPU address: $23C0 + i (playfield), $2780 + i (status bar: i = 64..127)
    ldx #$23
    lda attr_lo
    clc
    adc #$C0
    bcc @a
    inx
@a:
    ldy nt_kind
    beq @b0
    ldx #$27
    lda attr_lo
    clc
    adc #$80
@b0:
    sta zp_t2
    stx zp_t3
    lda attr_hi
    sec
    sbc attr_lo
    clc
    adc #1
    sta out_n
    jsr EmitBeginAt
    ldx attr_lo
@b:
    lda attr_shadow,x
    jsr EmitByte
    inx
    cpx attr_hi
    beq @b
    bcc @b
    jsr EmitEnd
@none:
    rts

; ---- output: straight to the PPU (vblank or forced blank) or into the queue ----
EmitBeginAt:                    ; zp_t3/zp_t2 = PPU address, out_n = byte count
    lda in_nmi
    ora port_busy
    beq @queue
@direct:
    bit NES_PPUSTATUS
    lda zp_t3
    sta NES_PPUADDR
    lda zp_t2
    sta NES_PPUADDR
    lda #0
    sta zp_t1                   ; direct mode
    rts
@queue:
    ; room for header + data + terminator?
    lda vq_len
    clc
    adc out_n
    bcs @full
    adc #4
    bcs @full
    cmp #VQ_MAX                 ; what one vblank can upload
    bcs @full
    ; lock the queue while we append
    lda #1
    sta vq_lock
    sta zp_t1                   ; queue mode
    ldy vq_len
    lda zp_t2
    sta vq+1,y
    lda out_n
    sta vq+2,y
    lda zp_t3
    sta save_a                  ; header hi byte goes in last
    tya
    clc
    adc #3
    sta zp_t0                   ; data write position
    rts
@full:
    ; a big redraw (a new screen): finish it with the screen off; else wait for the NMI
    lda n_changed
    cmp #40
    bcc @wait
    lda #1
    sta port_busy
    lda #0
    sta NES_PPUMASK
    jsr FlushQueue              ; older queued writes first
    jmp @direct
@wait:
    jsr PortWaitVBlank
    jmp EmitBeginAt

EmitByte:
    ldy zp_t1
    bne @q
    sta NES_PPUDATA
    rts
@q:
    ldy zp_t0
    sta vq,y
    inc zp_t0
    rts

EmitEnd:
    lda zp_t1
    beq @d
    ldy zp_t0
    lda #0
    sta vq,y                    ; new terminator
    ldy vq_len
    lda save_a
    sta vq,y                    ; publish the entry
    lda zp_t0
    sta vq_len
    lda #0
    sta vq_lock
@d:
    rts

DmaHud:
    ; UM6578 nametable page 0 at $1000 (status bar rows) -> NT1 ($2400) rows 0-3
    lda #1
    sta nt_kind
    lda vDMADST+1
    sec
    sbc #$10
    lsr a
    sta nt_addr+1
    lda vDMADST
    ror a
    sta nt_addr
    lda nt_addr+1
    bne @far                    ; past the 4 rows the NES keeps
    lda nt_addr
    bmi @far
    jsr DmaCount
    lda in_nmi                  ; in the NMI: just note it, the main loop converts it
    bne @defer
    ; RAM sources (the per-frame score / lives lines): quick check against the shadows
    lda src_bank
    bpl @conv
    ldx nt_addr
    ldy #0
@cmp:
    lda (zp_src),y
    cmp HTSHADOW,x
    bne @diff
    iny
    lda (zp_src),y
    cmp HASHADOW,x
    bne @diff
    iny
    inx
    bmi @far
    tya
    lsr a
    cmp cnt_lo
    bcc @cmp
@far:
    rts
@diff:
    lda in_nmi
    beq @conv
@defer:
    ; in the NMI: too slow to convert here -- the main loop does it (PortFrameReady)
    ldx #0
    lda hud_pend_dst
    beq @slot                   ; slot 0 free
    cmp vDMADST
    beq @slot                   ; same line again
    ldx #1
@slot:
    lda vDMADST
    sta hud_pend_dst,x
    lda vDMASRC
    sta hud_pend_src,x
    lda vDMALEN
    sta hud_pend_len,x
    rts
@conv:
    lda nt_addr+1
    ora #$24
    sta nt_addr+1
    jmp NtConvert

; entries = (len register >> 1) + 1 -> cnt
DmaCount:
    lda vDMALEN+1
    lsr a
    sta cnt_hi
    lda vDMALEN
    ror a
    sta cnt_lo
    inc cnt_lo
    bne @n
    inc cnt_hi
@n:
    rts

; nt_addr = $2000 + row_nes * 32, cnt = 32
RowAddress:
    lda #0
    sta nt_addr+1
    lda row_nes
    asl a
    asl a
    asl a
    asl a
    rol nt_addr+1
    asl a
    rol nt_addr+1
    sta nt_addr
    lda nt_addr+1
    ora #$20
    sta nt_addr+1
    lda #32
    sta cnt_lo
    lda #0
    sta cnt_hi
    rts

; convert cnt entries from zp_src/src_bank to nt_addr (nt_kind: 0 playfield, 1 status bar)
NtConvert:
    lda #$FF
    sta attr_lo
    lda #0
    sta attr_hi
    sta n_changed
@chunk:
    ; up to 32 entries per chunk
    lda cnt_hi
    bne @full
    lda cnt_lo
    beq @fin
    cmp #32
    bcc @part
@full:
    lda #32
@part:
    sta dma_n
    lda cnt_lo
    sec
    sbc dma_n
    sta cnt_lo
    bcs @nb
    dec cnt_hi
@nb:
    jsr ReadChunk               ; dma_n*2 bytes -> dmabuf
    jsr ConvertChunk            ; -> outbuf / chg for entries that changed, attributes
    jsr EmitChunk
    jmp @chunk
@fin:
    jsr EmitAttributes
    lda #0
    sta port_busy
    rts

.segment "PLATFORM"
ModuleSetBank: .byte SET_title, SET_ranking, SET_ending
StageSetBank:  .byte SET_stage1, SET_stage2, SET_stage3, SET_stage4
