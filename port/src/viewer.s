; Star Ally -> NES (MMC3) port, milestone 1: screen viewer.
;
; Shows the title, ranking and ending screens converted from the UM6578 data by
; tools/port_convert.py. Start / A / Select cycles through them. The ending screen needs 290
; distinct tiles, more than one pattern table holds, so -- like Gun Nac -- the MMC3 scanline
; IRQ switches the background CHR banks at scanline 128.
;
; CHR-ROM layout (1 KiB banks):  0-3 title, 4-7 ranking, 8-11 ending top, 12-15 ending bottom,
;                                16-19 sprites (empty for now)

PPUCTRL   = $2000
PPUMASK   = $2001
PPUSTATUS = $2002
OAMADDR   = $2003
PPUSCROLL = $2005
PPUADDR   = $2006
PPUDATA   = $2007
OAMDMA    = $4014
JOY1      = $4016
APU_FRAME = $4017
DMC_FREQ  = $4010

MMC3_SELECT  = $8000
MMC3_DATA    = $8001
MMC3_MIRROR  = $A000
MMC3_RAMPROT = $A001
MMC3_LATCH   = $C000
MMC3_RELOAD  = $C001
MMC3_IRQOFF  = $E000
MMC3_IRQON   = $E001

.segment "ZEROPAGE"
screen:     .res 1      ; 0 title, 1 ranking, 2 ending
joy:        .res 1
joy_prev:   .res 1
ptr:        .res 2
split:      .res 1      ; 0 = none, else bottom CHR bank pair (R0 value)

.segment "OAM"
oam:        .res 256

.segment "HEADER"
    .byte "NES", $1A
    .byte 2             ; 2 x 16 KiB PRG
    .byte 4             ; 4 x 8 KiB CHR
    .byte $40           ; mapper 4 (low nibble), horizontal mirroring
    .byte $00
    .res 8, 0

.segment "CODE"

; screen tables: CHR R0 value for the top (and the bottom, 0 = no split), data pointers
chr_top:    .byte 0, 4, 8
chr_bottom: .byte 0, 0, 12
nam_lo:     .byte <title_nam, <ranking_nam, <ending_nam
nam_hi:     .byte >title_nam, >ranking_nam, >ending_nam
pal_lo:     .byte <title_pal, <ranking_pal, <ending_pal
pal_hi:     .byte >title_pal, >ranking_pal, >ending_pal

Reset:
    sei
    cld
    ldx #$40
    stx APU_FRAME
    ldx #$FF
    txs
    inx
    stx PPUCTRL
    stx PPUMASK
    stx DMC_FREQ
    stx MMC3_IRQOFF
    bit PPUSTATUS
@vbl1:
    bit PPUSTATUS
    bpl @vbl1
    ; clear RAM
    lda #0
@clr:
    sta $0000,x
    sta $0100,x
    sta $0300,x
    sta $0400,x
    sta $0500,x
    sta $0600,x
    sta $0700,x
    inx
    bne @clr
    lda #$FF            ; all sprites off-screen
@oam:
    sta oam,x
    inx
    bne @oam
@vbl2:
    bit PPUSTATUS
    bpl @vbl2
    ; MMC3: PRG banks 0/1 at $8000/$A000 (the 32 KiB image is linear), horizontal mirroring
    lda #6
    sta MMC3_SELECT
    lda #0
    sta MMC3_DATA
    lda #7
    sta MMC3_SELECT
    lda #1
    sta MMC3_DATA
    lda #1
    sta MMC3_MIRROR
    lda #$80
    sta MMC3_RAMPROT
    ; sprite CHR (R2-R5, 1 KiB each at $1000-$1FFF)
    ldx #2
    ldy #16
@spr:
    stx MMC3_SELECT
    sty MMC3_DATA
    inx
    iny
    cpx #6
    bne @spr
    cli
    lda #0
    sta screen
    jsr LoadScreen
Main:
    jsr ReadJoy
    lda joy
    eor joy_prev
    and joy
    and #%11010000      ; A, Start, Select newly pressed
    beq Main
    inc screen
    lda screen
    cmp #3
    bcc @ok
    lda #0
    sta screen
@ok:
    jsr LoadScreen
    jmp Main

; --- load the current screen with rendering off -------------------------------------------
LoadScreen:
    lda #0
    sta PPUCTRL
    sta PPUMASK
    ldx screen
    lda chr_bottom,x
    sta split
    lda chr_top,x
    jsr SetBGBanks
    ; palette: 16 BG bytes from the screen, 16 sprite bytes (black for now)
    lda pal_lo,x
    sta ptr
    lda pal_hi,x
    sta ptr+1
    bit PPUSTATUS
    lda #$3F
    sta PPUADDR
    lda #$00
    sta PPUADDR
    ldy #0
@pal:
    lda (ptr),y
    sta PPUDATA
    iny
    cpy #16
    bne @pal
    lda #$0F
@spal:
    sta PPUDATA
    dey
    bne @spal
    ; nametable 0: 960 tiles + 64 attribute bytes
    lda nam_lo,x
    sta ptr
    lda nam_hi,x
    sta ptr+1
    lda #$20
    sta PPUADDR
    lda #$00
    sta PPUADDR
    ldx #4
    ldy #0
@nam:
    lda (ptr),y
    sta PPUDATA
    iny
    bne @nam
    inc ptr+1
    dex
    bne @nam
@wait:
    bit PPUSTATUS
    bpl @wait
    lda #0
    sta PPUSCROLL
    sta PPUSCROLL
    lda #%10001000      ; NMI on, BG at $0000, sprites at $1000
    sta PPUCTRL
    lda #%00011110      ; BG + sprites, no clipping
    sta PPUMASK
    rts

; A = 1 KiB bank of the 4 KiB BG table -> R0 (2 KiB at $0000) and R1 (2 KiB at $0800)
SetBGBanks:
    pha
    lda #0
    sta MMC3_SELECT
    pla
    sta MMC3_DATA
    clc
    adc #2
    pha
    lda #1
    sta MMC3_SELECT
    pla
    sta MMC3_DATA
    rts

ReadJoy:
    lda joy
    sta joy_prev
    lda #1
    sta JOY1
    lsr a
    sta JOY1
    ldx #8
@b:
    lda JOY1
    lsr a
    rol joy
    dex
    bne @b
    rts

; --- NMI: sprites, scroll, and arm the split IRQ for screens that need it -------------------
NMI:
    pha
    txa
    pha
    lda #0
    sta OAMADDR
    lda #>oam
    sta OAMDMA
    ldx screen
    lda chr_top,x
    jsr SetBGBanks
    lda #0
    sta PPUSCROLL
    sta PPUSCROLL
    sta MMC3_IRQOFF
    lda split
    beq @nosplit
    lda #127            ; IRQ at the end of scanline 127 -> rows 16-29 use the bottom table
    sta MMC3_LATCH
    sta MMC3_RELOAD
    sta MMC3_IRQON
@nosplit:
    pla
    tax
    pla
    rti

IRQ:
    pha
    sta MMC3_IRQOFF     ; acknowledge and disable
    lda split
    jsr SetBGBanks
    pla
    rti

.segment "RODATA"
title_nam:   .incbin "gfx/title.nam"
ranking_nam: .incbin "gfx/ranking.nam"
ending_nam:  .incbin "gfx/ending.nam"
title_pal:   .incbin "gfx/title.pal"
ranking_pal: .incbin "gfx/ranking.pal"
ending_pal:  .incbin "gfx/ending.pal"

.segment "VECTORS"
    .word NMI, Reset, IRQ

.segment "CHR"
    .incbin "gfx/title.chr"
    .incbin "gfx/ranking.chr"
    .incbin "gfx/ending.chr"
    .res 4096, 0        ; sprites (none yet)
    .res 8192, 0        ; padding to 32 KiB
