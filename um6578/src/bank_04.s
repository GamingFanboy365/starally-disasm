; BANK_04: ROM chunks $04, $05, $06, $07
.include "symbols.inc"
.include "globals.inc"
.segment "BANK_04"

; ROM chunk $04  file offset $04010-$0500F  mapped at $C000-$CFFF
; fixed engine bank (4K slot $C000 is never switched)
; coverage: 3149 code bytes (2688 seen executing), 309 data bytes read, 0 gfx, 635 never touched


RunModule:  ; load module $44 (gfx lists, palette), then call its init and main
	sei                         ; $C000
	jsr ClearOAM                ; $C001
	jsr SelectBank0             ; $C004
	ldy module                  ; $C007
	lda $8000,y                 ; $C009
	sta module_bank             ; $C00C
	sta dma_bank                ; $C00E
	jsr LoadModulePalette       ; $C010
	jsr LoadModuleGfxA          ; $C013
	jsr LoadModuleGfxB          ; $C016
	jsr SelectBank0             ; $C019
	lda module                  ; $C01C
	asl a                       ; $C01E
	tay                         ; $C01F
	lda #$C0                    ; $C020
	pha                         ; $C022
	lda #$36                    ; $C023
	pha                         ; $C025
	lda $8003,y                 ; $C026
	sta ptr16                   ; $C029
	lda $8004,y                 ; $C02B
	sta ptr16+1                 ; $C02E
	jsr SelectModuleBank        ; $C030
	jmp (ptr16)                 ; $C033
	.byte $EA                                                     ; $C036 unread
	jsr FadeIn                  ; $C037
	jsr SelectBank0             ; $C03A
	lda module                  ; $C03D
	asl a                       ; $C03F
	tay                         ; $C040
	lda #$C0                    ; $C041
	pha                         ; $C043
	lda #$57                    ; $C044
	pha                         ; $C046
	lda $8009,y                 ; $C047
	sta ptr16                   ; $C04A
	lda $800A,y                 ; $C04C
	sta ptr16+1                 ; $C04F
	jsr SelectModuleBank        ; $C051
	jmp (ptr16)                 ; $C054
	.byte $EA                                                     ; $C057 unread
	jsr FadeOut                 ; $C058
	rts                         ; $C05B

LoadModulePalette:  ; 64 bytes from the module header's palette pointer -> $0300
	lda module                  ; $C05C
	asl a                       ; $C05E
	tay                         ; $C05F
	lda $801C,y                 ; $C060
	pha                         ; $C063
	lda $801B,y                 ; $C064
	pha                         ; $C067
	jsr SelectModuleBank        ; $C068

CopyPaletteFromStack:  ; pops a palette pointer pushed by the caller, copies 64 bytes to palette_src
	pla                         ; $C06B
	sta copy_src_ptr            ; $C06C
	pla                         ; $C06E
	sta copy_src_ptr+1          ; $C06F
	lda #$00                    ; $C071
	sta copy_dest_ptr           ; $C073
	lda #$03                    ; $C075
	sta copy_dest_ptr+1         ; $C077
	lda #$3F                    ; $C079
	sta copy_count              ; $C07B
	lda #$00                    ; $C07D
	sta copy_count+1            ; $C07F
	jmp CopyBytesAddBrightness  ; $C081

LoadModuleGfxA:  ; DMA list A (nametable)
	jsr SelectBank0             ; $C084
	lda module                  ; $C087
	asl a                       ; $C089
	tay                         ; $C08A
	lda $800F,y                 ; $C08B
	sta ptr16                   ; $C08E
	lda $8010,y                 ; $C090
	sta ptr16+1                 ; $C093
	jsr SelectModuleBank        ; $C095
	jsr RunDMAList              ; $C098
	rts                         ; $C09B

LoadModuleGfxB:  ; DMA list B (CHR)
	jsr SelectBank0             ; $C09C
	lda module                  ; $C09F
	asl a                       ; $C0A1
	tay                         ; $C0A2
	lda $8015,y                 ; $C0A3
	sta ptr16                   ; $C0A6
	lda $8016,y                 ; $C0A8
	sta ptr16+1                 ; $C0AB
	jsr SelectModuleBank        ; $C0AD
	jsr RunDMAList              ; $C0B0
	rts                         ; $C0B3

GameMain:
	jsr LoadHUDGfx              ; $C0B4

StartGame:  ; (re)entry for each player's game: gfx, InitGame, stage 1, fade in
	jsr LoadGameGfx             ; $C0B7
	jsr InitGame                ; $C0BA
	jsr LoadStage               ; $C0BD
	jsr InitStage               ; $C0C0
	lda #$04                    ; $C0C3
	sta fade_delay              ; $C0C5
	jsr FadeIn                  ; $C0C8
	jsr ApplyPaletteAndPPUCtrl  ; $C0CB
	lda #$00                    ; $C0CE
	sta game_loop_exit          ; $C0D0
	lda nmi_flags               ; $C0D2
	and #$7F                    ; $C0D5
	sta nmi_flags               ; $C0D7

GameLoop:
	jsr WaitForNMI              ; $C0DA
	jsr UpdateRandom            ; $C0DD
	lda play_active             ; $C0E0
	beq @loc_C0E8               ; $C0E3
	jsr ReadJoypads             ; $C0E5
@loc_C0E8:
	jsr CheckPause              ; $C0E8
	jsr UpdateScroll            ; $C0EB
	lda #$00                    ; $C0EE
	sta spr_count               ; $C0F0
	sta unused_01c0             ; $C0F2
	jsr AdvanceOAMRotation      ; $C0F5
	jsr HandlePause             ; $C0F8
	jsr RunObjectPhase          ; $C0FB
	jsr HideRemainingSprites    ; $C0FE
	jsr StubRts1                ; $C101
	jsr UpdateCollisions        ; $C104
	jsr RunStageScript          ; $C107
	jsr StubRts2                ; $C10A
	jsr BuildStatusBar          ; $C10D
	jsr StartObjectGfxDMA       ; $C110
	jsr RunPaletteEffect        ; $C113
	jsr RunStageTimer           ; $C116
	lda nmi_flags               ; $C119
	ora #$80                    ; $C11C
	sta nmi_flags               ; $C11E
	lda game_loop_exit          ; $C121
	bne @loc_C128               ; $C123
	jmp GameLoop                ; $C125
@loc_C128:
	lda #$00                    ; $C128
	sta timer_latch_shadow      ; $C12A
	sta timer_ctrl_shadow       ; $C12D
	sta game_loop_exit          ; $C130
	jsr KillAllObjects          ; $C132
	lda #$FE                    ; $C135
	sta sound_request           ; $C137
	jsr CallSoundDriver         ; $C13A
	jsr FadeOut                 ; $C13D
	lda #$00                    ; $C140
	sta scroll_x                ; $C142
	sta scroll_y                ; $C144
	lda game_cleared            ; $C146
	beq @loc_C152               ; $C149
	lda #$02                    ; $C14B
	sta module                  ; $C14D
	jsr RunModule               ; $C14F
@loc_C152:
	lda #$01                    ; $C152
	sta module                  ; $C154
	jsr RunModule               ; $C156
	jsr ClearObjectFlagBits     ; $C159
	lda two_player              ; $C15C
	beq @loc_C16E               ; $C15F
	lda cur_player              ; $C161
	cmp #$00                    ; $C164
	bne @loc_C16E               ; $C166
	inc cur_player              ; $C168
	jmp StartGame               ; $C16B
@loc_C16E:
	jsr ClearScores             ; $C16E
	lda #$00                    ; $C171
	sta PPUCTRL                 ; $C173
	ldx #$FF                    ; $C176
	txs                         ; $C178
	jmp TitleLoop               ; $C179

SelectStageBank:
	lda stage_data_bank         ; $C17C
	jmp SetPrgBank              ; $C17E

LoadStagePalette:
	jsr SelectStageBank         ; $C181
	lda stage_palette_ptr+1     ; $C184
	pha                         ; $C186
	lda stage_palette_ptr       ; $C187
	pha                         ; $C189
	jmp CopyPaletteFromStack    ; $C18A

LoadStageGfx:
	jsr SelectStageBank         ; $C18D
	lda stage_gfx_ptr           ; $C190
	sta ptr16                   ; $C192
	lda stage_gfx_ptr+1         ; $C194
	sta ptr16+1                 ; $C196
	jsr RunDMAList              ; $C198
	rts                         ; $C19B

ReadStageMapHeader:
	jsr SelectStageBank         ; $C19C
	ldy #$00                    ; $C19F
	lda (stage_map_ptr),y       ; $C1A1
	sta map_width               ; $C1A3
	iny                         ; $C1A5
	lda (stage_map_ptr),y       ; $C1A6
	sta map_height              ; $C1A8
	lda stage_map_ptr           ; $C1AA
	clc                         ; $C1AC
	adc #$02                    ; $C1AD
	sta stage_map_ptr           ; $C1AF
	lda stage_map_ptr+1         ; $C1B1
	adc #$00                    ; $C1B3
	sta stage_map_ptr+1         ; $C1B5
	rts                         ; $C1B7

FillStageScreen:  ; draws the whole first screen of a stage, row by row
	jsr SetFillCursorToScreen   ; $C1B8
	lda #$20                    ; $C1BB
	sta fill_rows_left          ; $C1BD
	lda fill_x                  ; $C1C0
	sta fill_row_start_x        ; $C1C3
	lda fill_x+1                ; $C1C6
	sta fill_row_start_x+1      ; $C1C9
@loc_C1CC:
	lda #$20                    ; $C1CC
	sta fill_cols_left          ; $C1CE
	lda fill_row_start_x        ; $C1D1
	sta fill_x                  ; $C1D4
	lda fill_row_start_x+1      ; $C1D7
	sta fill_x+1                ; $C1DA
	jsr SetRowDMATarget         ; $C1DD
@loc_C1E0:
	jsr ReadMapCell             ; $C1E0
	jsr LookupMetatile          ; $C1E3
	jsr PickMetatileQuarter     ; $C1E6
	jsr StoreRowEntry           ; $C1E9
	dec fill_cols_left          ; $C1EC
	beq @loc_C205               ; $C1EF
	lda fill_x                  ; $C1F1
	clc                         ; $C1F4
	adc #$08                    ; $C1F5
	sta fill_x                  ; $C1F7
	lda fill_x+1                ; $C1FA
	adc #$00                    ; $C1FD
	sta fill_x+1                ; $C1FF
	jmp @loc_C1E0               ; $C202
@loc_C205:
	lda #$01                    ; $C205
	sta row_upload_pending      ; $C207
	jsr NMI_UploadRow           ; $C20A
	jsr WaitVBlank              ; $C20D
	dec fill_rows_left          ; $C210
	beq @loc_C229               ; $C213
	lda fill_y                  ; $C215
	clc                         ; $C218
	adc #$08                    ; $C219
	sta fill_y                  ; $C21B
	lda fill_y+1                ; $C21E
	adc #$00                    ; $C221
	sta fill_y+1                ; $C223
	jmp @loc_C1CC               ; $C226
@loc_C229:
	rts                         ; $C229

LookupMetatile:  ; metatile number -> its 4 entries ($04 table, 8 bytes per metatile)
	lda #$00                    ; $C22A
	sta copy_src_ptr+1          ; $C22C
	lda metatile_id             ; $C22E
	sta copy_src_ptr            ; $C231
	asl copy_src_ptr            ; $C233
	rol copy_src_ptr+1          ; $C235
	asl copy_src_ptr            ; $C237
	rol copy_src_ptr+1          ; $C239
	asl copy_src_ptr            ; $C23B
	rol copy_src_ptr+1          ; $C23D
	lda metatile_table_ptr      ; $C23F
	clc                         ; $C241
	adc copy_src_ptr            ; $C242
	sta copy_src_ptr            ; $C244
	lda metatile_table_ptr+1    ; $C246
	adc copy_src_ptr+1          ; $C248
	sta copy_src_ptr+1          ; $C24A
	lda #$10                    ; $C24C
	sta copy_dest_ptr           ; $C24E
	lda #$04                    ; $C250
	sta copy_dest_ptr+1         ; $C252
	lda #$07                    ; $C254
	sta copy_count              ; $C256
	lda #$00                    ; $C258
	sta copy_count+1            ; $C25A
	sta brightness              ; $C25C
	jsr CopyBytesAddBrightness  ; $C25F
	rts                         ; $C262

CalcColumnVRAMAddr:  ; (horizontal scrolling only -- never used)
	lda #$40                    ; $C263  ; (not seen executing)
	sta mul_a                   ; $C265  ; (not seen executing)
	lda fill_y                  ; $C267  ; (not seen executing)
	lsr a                       ; $C26A  ; (not seen executing)
	lsr a                       ; $C26B  ; (not seen executing)
	lsr a                       ; $C26C  ; (not seen executing)
	sta mul_b                   ; $C26D  ; (not seen executing)
	jsr Multiply8x8             ; $C26F  ; (not seen executing)
	lda mul_result              ; $C272  ; (not seen executing)
	sta copy_src_ptr            ; $C274  ; (not seen executing)
	lda mul_result+1            ; $C276  ; (not seen executing)
	ora #$20                    ; $C278  ; (not seen executing)
	sta copy_src_ptr+1          ; $C27A  ; (not seen executing)
	lda fill_x                  ; $C27C  ; (not seen executing)
	lsr a                       ; $C27F  ; (not seen executing)
	lsr a                       ; $C280  ; (not seen executing)
	lsr a                       ; $C281  ; (not seen executing)
	asl a                       ; $C282  ; (not seen executing)
	clc                         ; $C283  ; (not seen executing)
	adc copy_src_ptr            ; $C284  ; (not seen executing)
	sta copy_src_ptr            ; $C286  ; (not seen executing)
	lda copy_src_ptr+1          ; $C288  ; (not seen executing)
	adc #$00                    ; $C28A  ; (not seen executing)
	sta copy_src_ptr+1          ; $C28C  ; (not seen executing)
	rts                         ; $C28E  ; (not seen executing)

ReadMapCell:  ; map position ($0400-$0403) -> metatile number
	lda map_width               ; $C28F
	sta mul_a                   ; $C291
	lda fill_y+1                ; $C293
	sta mul_b                   ; $C296
	jsr Multiply8x8             ; $C298
	lda mul_result              ; $C29B
	clc                         ; $C29D
	adc fill_x+1                ; $C29E
	tay                         ; $C2A1
	lda stage_screens_ptr       ; $C2A2
	sta copy_src_ptr            ; $C2A4
	lda stage_screens_ptr+1     ; $C2A6
	clc                         ; $C2A8
	adc (stage_map_ptr),y       ; $C2A9
	sta copy_src_ptr+1          ; $C2AB
	lda #$10                    ; $C2AD
	sta mul_a                   ; $C2AF
	lda fill_y                  ; $C2B1
	lsr a                       ; $C2B4
	lsr a                       ; $C2B5
	lsr a                       ; $C2B6
	lsr a                       ; $C2B7
	sta mul_b                   ; $C2B8
	jsr Multiply8x8             ; $C2BA
	lda fill_x                  ; $C2BD
	lsr a                       ; $C2C0
	lsr a                       ; $C2C1
	lsr a                       ; $C2C2
	lsr a                       ; $C2C3
	clc                         ; $C2C4
	adc mul_result              ; $C2C5
	tay                         ; $C2C7
	lda (copy_src_ptr),y        ; $C2C8
	sta metatile_id             ; $C2CA
	rts                         ; $C2CD

SetFillCursorToScreen:
	lda scroll_x                ; $C2CE
	sta fill_x                  ; $C2D0
	lda scroll_x+1              ; $C2D3
	sta fill_x+1                ; $C2D5
	lda scroll_y                ; $C2D8
	sec                         ; $C2DA
	sbc #$08                    ; $C2DB
	sta fill_y                  ; $C2DD
	lda scroll_y+1              ; $C2E0
	sbc #$00                    ; $C2E2
	sta fill_y+1                ; $C2E4
	rts                         ; $C2E7

UpdateScroll:  ; per frame: advance scroll by scroll_speed, build new rows/columns
	jsr SelectMapBank           ; $C2E8
	lda scroll_dist_x+1         ; $C2EB
	and #$7F                    ; $C2EE
	ora scroll_dist_x           ; $C2F0
	beq @loc_C30A               ; $C2F3
	jsr ScrollHorizontal        ; $C2F5  ; (not seen executing)
	lda scroll_dist_x           ; $C2F8  ; (not seen executing)
	sec                         ; $C2FB  ; (not seen executing)
	sbc scroll_speed            ; $C2FC  ; (not seen executing)
	sta scroll_dist_x           ; $C2FF  ; (not seen executing)
	lda scroll_dist_x+1         ; $C302  ; (not seen executing)
	sbc #$00                    ; $C305  ; (not seen executing)
	sta scroll_dist_x+1         ; $C307  ; (not seen executing)
@loc_C30A:
	lda scroll_dist_y+1         ; $C30A
	and #$7F                    ; $C30D
	ora scroll_dist_y           ; $C30F
	beq @loc_C329               ; $C312
	jsr ScrollVertical          ; $C314
	lda scroll_dist_y           ; $C317
	sec                         ; $C31A
	sbc scroll_speed            ; $C31B
	sta scroll_dist_y           ; $C31E
	lda scroll_dist_y+1         ; $C321
	sbc #$00                    ; $C324
	sta scroll_dist_y+1         ; $C326
@loc_C329:
	jsr CheckNewRowColumn       ; $C329
	rts                         ; $C32C

CheckNewRowColumn:
	jsr CheckNewColumn          ; $C32D
	jsr CheckNewRow             ; $C330
	rts                         ; $C333

CheckNewColumn:
	lda scroll_x_cell           ; $C334
	cmp built_col_x             ; $C337
	beq @loc_C33F               ; $C33A
	jsr BuildNewColumn          ; $C33C  ; (not seen executing)
@loc_C33F:
	rts                         ; $C33F

CheckNewRow:
	lda scroll_y_cell           ; $C340
	cmp built_row_y             ; $C343
	beq @loc_C34B               ; $C346
	jsr BuildNewRow             ; $C348
@loc_C34B:
	rts                         ; $C34B

ScrollHorizontal:  ; sign of $0421 picks right/left (never used: the game only scrolls vertically)
	lda scroll_dist_x+1         ; $C34C  ; (not seen executing)
	bmi @loc_C355               ; $C34F  ; (not seen executing)
	jsr ScrollRight             ; $C351  ; (not seen executing)
	rts                         ; $C354  ; (not seen executing)
@loc_C355:
	jsr ScrollLeft              ; $C355  ; (not seen executing)
	rts                         ; $C358  ; (not seen executing)

ScrollVertical:
	lda scroll_dist_y+1         ; $C359
	bmi @loc_C362               ; $C35C
	jsr ScrollDown              ; $C35E  ; (not seen executing)
	rts                         ; $C361  ; (not seen executing)
@loc_C362:
	jsr ScrollUp                ; $C362
	rts                         ; $C365

ScrollRight:
	lda scroll_x                ; $C366  ; (not seen executing)
	clc                         ; $C368  ; (not seen executing)
	adc scroll_speed            ; $C369  ; (not seen executing)
	sta scroll_x                ; $C36C  ; (not seen executing)
	lda scroll_x+1              ; $C36E  ; (not seen executing)
	adc #$00                    ; $C370  ; (not seen executing)
	sta scroll_x+1              ; $C372  ; (not seen executing)
	lda scroll_x                ; $C374  ; (not seen executing)
	and #$F8                    ; $C376  ; (not seen executing)
	sta scroll_x_cell           ; $C378  ; (not seen executing)
	rts                         ; $C37B  ; (not seen executing)

ScrollLeft:
	lda scroll_x                ; $C37C  ; (not seen executing)
	sec                         ; $C37E  ; (not seen executing)
	sbc scroll_speed            ; $C37F  ; (not seen executing)
	sta scroll_x                ; $C382  ; (not seen executing)
	lda scroll_x+1              ; $C384  ; (not seen executing)
	sbc #$00                    ; $C386  ; (not seen executing)
	sta scroll_x+1              ; $C388  ; (not seen executing)
	lda scroll_x                ; $C38A  ; (not seen executing)
	and #$F8                    ; $C38C  ; (not seen executing)
	sta scroll_x_cell           ; $C38E  ; (not seen executing)
	rts                         ; $C391  ; (not seen executing)

ScrollDown:
	lda scroll_y                ; $C392  ; (not seen executing)
	clc                         ; $C394  ; (not seen executing)
	adc scroll_speed            ; $C395  ; (not seen executing)
	sta scroll_y                ; $C398  ; (not seen executing)
	lda scroll_y+1              ; $C39A  ; (not seen executing)
	adc #$00                    ; $C39C  ; (not seen executing)
	sta scroll_y+1              ; $C39E  ; (not seen executing)
	lda scroll_y                ; $C3A0  ; (not seen executing)
	and #$F8                    ; $C3A2  ; (not seen executing)
	sta scroll_y_cell           ; $C3A4  ; (not seen executing)
	rts                         ; $C3A7  ; (not seen executing)

ScrollUp:
	lda scroll_y                ; $C3A8
	sec                         ; $C3AA
	sbc scroll_speed            ; $C3AB
	sta scroll_y                ; $C3AE
	lda scroll_y+1              ; $C3B0
	sbc #$00                    ; $C3B2
	sta scroll_y+1              ; $C3B4
	lda scroll_y                ; $C3B6
	and #$F8                    ; $C3B8
	sta scroll_y_cell           ; $C3BA
	rts                         ; $C3BD

BuildNewColumn:  ; (never used)
	lda scroll_x_cell           ; $C3BE  ; (not seen executing)
	sta built_col_x             ; $C3C1  ; (not seen executing)
	lda scroll_dist_x+1         ; $C3C4  ; (not seen executing)
	bpl @loc_C3CD               ; $C3C7  ; (not seen executing)
	jsr BuildColumnLeft         ; $C3C9  ; (not seen executing)
	rts                         ; $C3CC  ; (not seen executing)
@loc_C3CD:
	jsr BuildColumnRight        ; $C3CD  ; (not seen executing)
	rts                         ; $C3D0  ; (not seen executing)

BuildColumnRight:
	lda scroll_x                ; $C3D1  ; (not seen executing)
	clc                         ; $C3D3  ; (not seen executing)
	adc #$F8                    ; $C3D4  ; (not seen executing)
	sta fill_x                  ; $C3D6  ; (not seen executing)
	lda scroll_x+1              ; $C3D9  ; (not seen executing)
	adc #$00                    ; $C3DB  ; (not seen executing)
	sta fill_x+1                ; $C3DD  ; (not seen executing)
	jmp SetFillCursorY          ; $C3E0  ; (not seen executing)

BuildColumnLeft:
	lda scroll_x                ; $C3E3  ; (not seen executing)
	sta fill_x                  ; $C3E5  ; (not seen executing)
	lda scroll_x+1              ; $C3E8  ; (not seen executing)
	sta fill_x+1                ; $C3EA  ; (not seen executing)

SetFillCursorY:
	lda scroll_y                ; $C3ED  ; (not seen executing)
	sta fill_y                  ; $C3EF  ; (not seen executing)
	lda scroll_y+1              ; $C3F2  ; (not seen executing)
	sta fill_y+1                ; $C3F4  ; (not seen executing)
	jmp @loc_C400               ; $C3F7  ; (not seen executing)
@loc_C3FA:
	lda #$01                    ; $C3FA  ; (not seen executing)
	sta col_upload_pending      ; $C3FC  ; (not seen executing)
	rts                         ; $C3FF  ; (not seen executing)
@loc_C400:
	lda #$20                    ; $C400  ; (not seen executing)
	sta fill_rows_left          ; $C402  ; (not seen executing)
@loc_C405:
	jsr ReadMapCell             ; $C405  ; (not seen executing)
	jsr LookupMetatile          ; $C408  ; (not seen executing)
	jsr PickMetatileQuarter     ; $C40B  ; (not seen executing)
	jsr CalcColumnVRAMAddr      ; $C40E  ; (not seen executing)
	jsr StoreColumnEntry        ; $C411  ; (not seen executing)
	dec fill_rows_left          ; $C414  ; (not seen executing)
	beq @loc_C3FA               ; $C417  ; (not seen executing)
	lda fill_y                  ; $C419  ; (not seen executing)
	clc                         ; $C41C  ; (not seen executing)
	adc #$08                    ; $C41D  ; (not seen executing)
	sta fill_y                  ; $C41F  ; (not seen executing)
	lda fill_y+1                ; $C422  ; (not seen executing)
	adc #$00                    ; $C425  ; (not seen executing)
	sta fill_y+1                ; $C427  ; (not seen executing)
	jmp @loc_C405               ; $C42A  ; (not seen executing)

PickMetatileQuarter:  ; bits 3 of x/y select one of the metatile's four 8x8 entries
	lda fill_x                  ; $C42D
	and #$08                    ; $C430
	lsr a                       ; $C432
	lsr a                       ; $C433
	sta tile_entry              ; $C434
	lda fill_y                  ; $C437
	and #$08                    ; $C43A
	lsr a                       ; $C43C
	clc                         ; $C43D
	adc tile_entry              ; $C43E
	tax                         ; $C441
	lda metatile_entries,x      ; $C442
	sta tile_entry              ; $C445
	lda metatile_entries+1,x    ; $C448
	ora #$08                    ; $C44B
	sta tile_entry+1            ; $C44D
	rts                         ; $C450

StoreColumnEntry:  ; (never used)
	lda fill_rows_left          ; $C451  ; (not seen executing)
	sec                         ; $C454  ; (not seen executing)
	sbc #$01                    ; $C455  ; (not seen executing)
	asl a                       ; $C457  ; (not seen executing)
	asl a                       ; $C458  ; (not seen executing)
	tax                         ; $C459  ; (not seen executing)
	lda copy_src_ptr+1          ; $C45A  ; (not seen executing)
	sta column_list_vram_hi,x   ; $C45C  ; (not seen executing)
	lda copy_src_ptr            ; $C45F  ; (not seen executing)
	sta column_list_vram_lo,x   ; $C461  ; (not seen executing)
	lda tile_entry              ; $C464  ; (not seen executing)
	sta column_list_tile,x      ; $C467  ; (not seen executing)
	lda tile_entry+1            ; $C46A  ; (not seen executing)
	sta column_list_attr,x      ; $C46D  ; (not seen executing)
	rts                         ; $C470  ; (not seen executing)

NMI_UploadRow_Done:
	rts                         ; $C471

NMI_UploadRow:  ; DMA the 64-byte row buffer $0440 to the nametable
	lda row_upload_pending      ; $C472
	beq NMI_UploadRow_Done      ; $C475
	lda #$00                    ; $C477
	sta row_upload_pending      ; $C479
	lda #$40                    ; $C47C
	sta UM_DMASRC_LO            ; $C47E
	lda #$04                    ; $C481
	sta UM_DMASRC_HI            ; $C483
	lda row_vram_addr           ; $C486
	sta UM_DMADST_LO            ; $C489
	lda row_vram_addr+1         ; $C48C
	sta UM_DMADST_HI            ; $C48F
	lda #$3F                    ; $C492
	sta UM_DMALEN_LO            ; $C494
	lda #$00                    ; $C497
	sta UM_DMALEN_HI            ; $C499
	lda #$C0                    ; $C49C
	sta UM_DMACTRL              ; $C49E
	rts                         ; $C4A1
	.byte $60, $60                                                ; $C4A2 unread

BuildNewRow:
	lda scroll_y_cell           ; $C4A4
	sta built_row_y             ; $C4A7
	lda scroll_dist_y+1         ; $C4AA
	bpl @loc_C4B3               ; $C4AD
	jsr BuildRowAbove           ; $C4AF
	rts                         ; $C4B2
@loc_C4B3:
	jsr BuildRowBelow           ; $C4B3  ; (not seen executing)
	rts                         ; $C4B6  ; (not seen executing)

BuildRowBelow:
	lda scroll_y                ; $C4B7  ; (not seen executing)
	clc                         ; $C4B9  ; (not seen executing)
	adc #$F0                    ; $C4BA  ; (not seen executing)
	sta fill_y                  ; $C4BC  ; (not seen executing)
	lda scroll_y+1              ; $C4BF  ; (not seen executing)
	adc #$00                    ; $C4C1  ; (not seen executing)
	sta fill_y+1                ; $C4C3  ; (not seen executing)
	jmp SetFillCursorXAndBuildRow; $C4C6  ; (not seen executing)

BuildRowAbove:
	lda scroll_y                ; $C4C9
	sta fill_y                  ; $C4CB
	lda scroll_y+1              ; $C4CE
	sta fill_y+1                ; $C4D0

SetFillCursorXAndBuildRow:
	lda scroll_x                ; $C4D3
	sta fill_x                  ; $C4D5
	lda scroll_x+1              ; $C4D8
	sta fill_x+1                ; $C4DA
	jsr BuildRowBuffer          ; $C4DD
	rts                         ; $C4E0

QueueRowUpload:
	lda #$01                    ; $C4E1
	sta row_upload_pending      ; $C4E3
	rts                         ; $C4E6

BuildRowBuffer:  ; 32 entries -> $0440
	jsr SetRowDMATarget         ; $C4E7
	lda #$20                    ; $C4EA
	sta fill_cols_left          ; $C4EC
@loc_C4EF:
	jsr ReadMapCell             ; $C4EF
	jsr LookupMetatile          ; $C4F2
	jsr PickMetatileQuarter     ; $C4F5
	jsr StoreRowEntry           ; $C4F8
	dec fill_cols_left          ; $C4FB
	beq QueueRowUpload          ; $C4FE
	lda fill_x                  ; $C500
	clc                         ; $C503
	adc #$08                    ; $C504
	sta fill_x                  ; $C506
	lda fill_x+1                ; $C509
	adc #$00                    ; $C50C
	sta fill_x+1                ; $C50E
	jmp @loc_C4EF               ; $C511

SetRowDMATarget:
	lda #$40                    ; $C514
	sta mul_a                   ; $C516
	lda fill_y                  ; $C518
	lsr a                       ; $C51B
	lsr a                       ; $C51C
	lsr a                       ; $C51D
	sta mul_b                   ; $C51E
	jsr Multiply8x8             ; $C520
	lda mul_result              ; $C523
	sta row_vram_addr           ; $C525
	lda mul_result+1            ; $C528
	ora #$20                    ; $C52A
	sta row_vram_addr+1         ; $C52C
	rts                         ; $C52F

StoreRowEntry:
	lda fill_x                  ; $C530
	and #$F8                    ; $C533
	lsr a                       ; $C535
	lsr a                       ; $C536
	tax                         ; $C537
	lda tile_entry              ; $C538
	sta row_buffer,x            ; $C53B
	lda tile_entry+1            ; $C53E
	sta row_buffer+1,x          ; $C541
	rts                         ; $C544

SelectMapBank:
	lda stage_bank              ; $C545
	jmp SetPrgBank              ; $C547

ApplyPaletteAndPPUCtrl:
	jsr CopyPaletteToBuffer     ; $C54A
	jsr EnablePPUNMI            ; $C54D
	rts                         ; $C550

CopyPaletteToBuffer:  ; palette_src -> palette_buf
	ldy #$40                    ; $C551
@loc_C553:
	lda palette_src,y           ; $C553
	sta palette_buf,y           ; $C556
	dey                         ; $C559
	bne @loc_C553               ; $C55A

CheckPause_Done:
	rts                         ; $C55C

CheckPause:  ; Start toggles 'paused'; unpausing restores scroll speed
	ldx cur_player              ; $C55D
	lda joy_pressed,x           ; $C560
	and #$10                    ; $C562
	beq CheckPause_Done         ; $C564
	lda paused                  ; $C566
	eor #$01                    ; $C568
	sta paused                  ; $C56A
	lda paused                  ; $C56C
	beq @loc_C571               ; $C56E
	rts                         ; $C570
@loc_C571:
	lda saved_scroll_speed      ; $C571
	sta scroll_speed            ; $C574
	rts                         ; $C577

HandlePause:
	lda paused                  ; $C578
	beq @loc_C585               ; $C57A
	lda #$00                    ; $C57C
	sta scroll_speed            ; $C57E
	jsr DrawPauseText           ; $C581
	rts                         ; $C584
@loc_C585:
	rts                         ; $C585

WaitForNMI:  ; spin until the NMI has consumed the frame
	lda nmi_flags               ; $C586
	bmi WaitForNMI              ; $C589
	rts                         ; $C58B

RunPaletteEffect:
	lda palette_effect          ; $C58C
	bne @loc_C592               ; $C58F
	rts                         ; $C591
@loc_C592:
	lda palette_effect          ; $C592
	sec                         ; $C595
	sbc #$01                    ; $C596
	asl a                       ; $C598
	tay                         ; $C599
	lda PaletteEffectTable,y    ; $C59A
	sta tmp_ptr27               ; $C59D
	lda PaletteEffectTable+1,y  ; $C59F
	sta tmp_ptr27+1             ; $C5A2
	jmp (tmp_ptr27)             ; $C5A4
PaletteEffectTable:
	.word PaletteEffect0, PaletteEffect1, PaletteEffect2

PaletteEffect0:
	lda palette_src_spr0_c2     ; $C5AD
	sta palette_buf_spr0_c2     ; $C5B0
	lda palette_src_spr1_c2     ; $C5B3
	sta palette_buf_spr1_c2     ; $C5B6
	dec palette_effect          ; $C5B9
	rts                         ; $C5BC

PaletteEffect1:
	lda #$30                    ; $C5BD
	sta palette_buf_spr0_c2     ; $C5BF
	sta palette_buf_spr1_c2     ; $C5C2
	dec palette_effect          ; $C5C5
	rts                         ; $C5C8

PaletteEffect2:
	lda #$16                    ; $C5C9
	sta palette_buf_spr0_c2     ; $C5CB
	sta palette_buf_spr1_c2     ; $C5CE
	dec palette_effect          ; $C5D1
	rts                         ; $C5D4

InitGame:  ; lives = 4, clears score state, enables IRQs
	lda #$04                    ; $C5D5
	sta lives                   ; $C5D7
	lda #$00                    ; $C5DA
	sta stage                   ; $C5DC
	sta scroll_speed            ; $C5DE
	sta split_enabled           ; $C5E1
	lda #$7F                    ; $C5E4
	sta UM_IRQMASK              ; $C5E6
	cli                         ; $C5E9
	rts                         ; $C5EA

DrawPauseText:
	ldx #$03                    ; $C5EB
	lda #$60                    ; $C5ED
	sta tmp_ptr25               ; $C5EF
	lda #$6C                    ; $C5F1
	sta tmp_ptr25+1             ; $C5F3
	lda #$96                    ; $C5F5
	jsr PutSprite               ; $C5F7
	lda #$60                    ; $C5FA
	sta tmp_ptr25               ; $C5FC
	lda #$74                    ; $C5FE
	sta tmp_ptr25+1             ; $C600
	lda #$98                    ; $C602
	jsr PutSprite               ; $C604
	lda #$60                    ; $C607
	sta tmp_ptr25               ; $C609
	lda #$7C                    ; $C60B
	sta tmp_ptr25+1             ; $C60D
	lda #$9A                    ; $C60F
	jsr PutSprite               ; $C611
	lda #$60                    ; $C614
	sta tmp_ptr25               ; $C616
	lda #$84                    ; $C618
	sta tmp_ptr25+1             ; $C61A
	lda #$9C                    ; $C61C
	jsr PutSprite               ; $C61E
	lda #$60                    ; $C621
	sta tmp_ptr25               ; $C623
	lda #$8C                    ; $C625
	sta tmp_ptr25+1             ; $C627
	lda #$9E                    ; $C629
	jsr PutSprite               ; $C62B
	lda #$60                    ; $C62E
	sta tmp_ptr25               ; $C630
	lda #$94                    ; $C632
	sta tmp_ptr25+1             ; $C634
	lda #$A0                    ; $C636
	jsr PutSprite               ; $C638
	rts                         ; $C63B
	.byte $00                                                     ; $C63C unread

PutSprite:  ; one OAM entry: A=tile, X=attr, $25=y, $26=x
	ldy spr_count               ; $C63D
	cpy #$40                    ; $C63F
	bcc @loc_C644               ; $C641
	rts                         ; $C643  ; (not seen executing)
@loc_C644:
	pha                         ; $C644
	txa                         ; $C645
	pha                         ; $C646
	ldx oam_index               ; $C647
	pla                         ; $C649
	sta oam_buf_attr,x          ; $C64A
	pla                         ; $C64D
	sta oam_buf_tile,x          ; $C64E
	lda tmp_ptr25               ; $C651
	sta oam_buf,x               ; $C653
	lda tmp_ptr25+1             ; $C656
	sta oam_buf_x,x             ; $C658
	clc                         ; $C65B
	adc #$08                    ; $C65C
	sta tmp_ptr25+1             ; $C65E
	lda oam_buf_attr,x          ; $C660
	tax                         ; $C663
	lda oam_index               ; $C664
	clc                         ; $C666
	adc #$C4                    ; $C667
	sta oam_index               ; $C669
	lda spr_count               ; $C66B
	clc                         ; $C66D
	adc #$01                    ; $C66E
	sta spr_count               ; $C670
	rts                         ; $C672

StartObjectGfxDMA:
	lda obj_gfx_dma_pending     ; $C673
	cmp #$01                    ; $C676
	beq @loc_C67B               ; $C678
	rts                         ; $C67A
@loc_C67B:
	lda #$00                    ; $C67B
	sta obj_gfx_dma_pending     ; $C67D
	lda obj_gfx_dma_slot        ; $C680
	cmp #$01                    ; $C683
	bne @loc_C694               ; $C685
	lda obj_gfx_slot1           ; $C687
	asl a                       ; $C689
	asl a                       ; $C68A
	ora #$C0                    ; $C68B
	sta UM_DMASRC_HI            ; $C68D
	jsr StartTileStreamDMA      ; $C690
	rts                         ; $C693
@loc_C694:
	lda obj_gfx_slot0           ; $C694
	asl a                       ; $C696
	asl a                       ; $C697
	ora #$C0                    ; $C698
	sta UM_DMASRC_HI            ; $C69A

StartTileStreamDMA:  ; 1 KiB DMA into PPU page $0997*4 from the queued bank
	lda #$00                    ; $C69D
	sta UM_DMASRC_LO            ; $C69F
	lda #$00                    ; $C6A2
	sta UM_DMADST_LO            ; $C6A4
	lda obj_gfx_dma_slot        ; $C6A7
	asl a                       ; $C6AA
	asl a                       ; $C6AB
	sta UM_DMADST_HI            ; $C6AC
	lda #$FF                    ; $C6AF
	sta UM_DMALEN_LO            ; $C6B1
	lda #$03                    ; $C6B4
	sta UM_DMALEN_HI            ; $C6B6
	lda #$06                    ; $C6B9
	sta dma_bank                ; $C6BB
	lda #$01                    ; $C6BD
	sta dma_queued              ; $C6BF
	rts                         ; $C6C2

JumpVia25:  ; jmp ($0025) trampoline
	jmp (tmp_ptr25)             ; $C6C3

JumpVia12:  ; jmp ($0012) trampoline
	jmp (tmp_ptr12)             ; $C6C6

EnablePPUNMI:  ; PPUCTRL |= NMI | 8x16 sprites
	lda ppuctrl_shadow          ; $C6C9
	ora #$A0                    ; $C6CB
	sta PPUCTRL                 ; $C6CD
	sta ppuctrl_shadow          ; $C6D0
	rts                         ; $C6D2

LoadStage:
	jsr SelectBank0             ; $C6D3
	jsr ReadStageHeader         ; $C6D6
	jsr InitStageScript         ; $C6D9

ReturnNoOp:  ; a bare rts used as the empty entry of several jump tables
	rts                         ; $C6DC

ReadStageHeader:  ; bank 0 tables $8021 (bank) and $8025-$8045 (pointers) for stage $30
	ldx stage                   ; $C6DD
	lda $8021,x                 ; $C6DF
	sta stage_data_bank         ; $C6E2
	sta stage_bank              ; $C6E4
	sta dma_bank                ; $C6E6
	sta cur_bank                ; $C6E8
	lda stage                   ; $C6EA
	asl a                       ; $C6EC
	tay                         ; $C6ED
	lda $8025,y                 ; $C6EE
	sta stage_map_ptr           ; $C6F1
	lda $8026,y                 ; $C6F3
	sta stage_map_ptr+1         ; $C6F6
	lda $802D,y                 ; $C6F8
	sta stage_screens_ptr       ; $C6FB
	lda $802E,y                 ; $C6FD
	sta stage_screens_ptr+1     ; $C700
	lda $8035,y                 ; $C702
	sta metatile_table_ptr      ; $C705
	lda $8036,y                 ; $C707
	sta metatile_table_ptr+1    ; $C70A
	lda $803D,y                 ; $C70C
	sta stage_gfx_ptr           ; $C70F
	lda $803E,y                 ; $C711
	sta stage_gfx_ptr+1         ; $C714
	lda $8045,y                 ; $C716
	sta stage_palette_ptr       ; $C719
	lda $8046,y                 ; $C71B
	sta stage_palette_ptr+1     ; $C71E
	rts                         ; $C720

InitStage:
	lda #$01                    ; $C721
	sta UM_PPUMODE              ; $C723
	jsr SelectStageBank         ; $C726
	jsr ReadStageMapHeader      ; $C729
	jsr InitStageScroll         ; $C72C
	jsr LoadStagePalette        ; $C72F
	jsr InitStatusPalette       ; $C732
	jsr FillStageScreen         ; $C735
	jsr LoadStageGfx            ; $C738
	jsr LoadCommonSpriteGfx     ; $C73B
	rts                         ; $C73E
	.byte $60, $60, $60, $60, $60, $60, $60, $60                  ; $C73F unread

StubRts1:
	rts                         ; $C747

StubRts2:
	rts                         ; $C748

RunStageScript:
	jsr ScriptTick              ; $C749
	rts                         ; $C74C

UpdateRandom:  ; rng_a/rng_b, also counts frame_tick
	lda rng_a                   ; $C74D
	clc                         ; $C74F
	adc #$13                    ; $C750
	eor rng_b                   ; $C752
	sta rng_a                   ; $C754
	clc                         ; $C756
	adc rng_b                   ; $C757
	adc #$61                    ; $C759
	sta rng_b                   ; $C75B
	lda #$1F                    ; $C75D
	sta free_obj_search         ; $C75F
	sta free_eshot_search       ; $C761
	inc frame_tick              ; $C763
	rts                         ; $C765

InitStageScript:  ; script_ptr = StageScriptTable[stage]
	lda stage                   ; $C766
	asl a                       ; $C768
	tay                         ; $C769
	lda #$D7                    ; $C76A
	sta tmp_ptr10               ; $C76C
	lda #$C7                    ; $C76E
	sta tmp_ptr10+1             ; $C770
	lda (tmp_ptr10),y           ; $C772
	sta script_ptr              ; $C774
	iny                         ; $C776
	lda (tmp_ptr10),y           ; $C777
	sta script_ptr+1            ; $C779
	ldx #$00                    ; $C77B
	stx script_frame_count      ; $C77D
	stx repeat_depth            ; $C77F
	stx script_wait             ; $C781
	stx shot_tile_check         ; $C783
	inx                         ; $C785
	stx script_enabled          ; $C786
	lda #$00                    ; $C788
	sta boss_defeated           ; $C78A
	lda #$00                    ; $C78D
	sta obj_gfx_slot0           ; $C78F
	lda #$01                    ; $C791
	sta obj_gfx_slot1           ; $C793
	lda #$02                    ; $C795
	sta player_speed            ; $C797
	lda #$8A                    ; $C799
	sta player_flags            ; $C79B
	lda #$00                    ; $C79D
	sta player_state            ; $C79F
	lda #$05                    ; $C7A1
	sta player_bank_frame       ; $C7A3
	lda #$80                    ; $C7A6
	sta player_x                ; $C7A8
	lda #$B0                    ; $C7AB
	sta player_y                ; $C7AD
	lda #$00                    ; $C7B0
	sta invincible_timer        ; $C7B2
	lda #$00                    ; $C7B5
	sta weapon                  ; $C7B7
	sta weapon_level            ; $C7B9
	lda #$01                    ; $C7BB
	sta play_active             ; $C7BD
	rts                         ; $C7C0

InitStatusPalette:
	ldx #$00                    ; $C7C1
@loc_C7C3:
	lda StatusBarPalette,x      ; $C7C3
	sta palette_src_status,x    ; $C7C6
	inx                         ; $C7C9
	cpx #$08                    ; $C7CA
	bne @loc_C7C3               ; $C7CC
	rts                         ; $C7CE
StatusBarPalette:  ; 8 colours copied to palette_src+$18
	.byte $0F, $30, $21, $02, $0F, $30, $16, $06                  ; $C7CF read
StageScriptTable:
	.byte $E8, $EF                                                ; $C7D7 read
	.byte $E8, $EF, $E8, $EF, $E8, $EF                            ; $C7D9 unread

InitStageScroll:
	lda #$00                    ; $C7DF
	sta scroll_dist_x           ; $C7E1
	sta scroll_dist_x+1         ; $C7E4
	sta scroll_x                ; $C7E7
	sta PPUSCROLL               ; $C7E9
	sta scroll_x+1              ; $C7EC
	ldy #$00                    ; $C7EE
	lda (stage_map_ptr),y       ; $C7F0
	sta scroll_y                ; $C7F2
	sta PPUSCROLL               ; $C7F4
	iny                         ; $C7F7
	lda (stage_map_ptr),y       ; $C7F8
	sta scroll_y+1              ; $C7FA
	iny                         ; $C7FC
	lda (stage_map_ptr),y       ; $C7FD
	sta scroll_dist_y           ; $C7FF
	iny                         ; $C802
	lda (stage_map_ptr),y       ; $C803
	sta scroll_dist_y+1         ; $C805
	lda stage_map_ptr           ; $C808
	clc                         ; $C80A
	adc #$04                    ; $C80B
	sta stage_map_ptr           ; $C80D
	lda stage_map_ptr+1         ; $C80F
	adc #$00                    ; $C811
	sta stage_map_ptr+1         ; $C813
	rts                         ; $C815

LoadCommonSpriteGfx:
	lda #$2D                    ; $C816
	sta ptr16                   ; $C818
	lda #$C8                    ; $C81A
	sta ptr16+1                 ; $C81C
	jsr RunDMAListPtr16         ; $C81E
	lda #$35                    ; $C821
	sta ptr16                   ; $C823
	lda #$C8                    ; $C825
	sta ptr16+1                 ; $C827

RunDMAListPtr16:
	jsr RunDMAList              ; $C829
	rts                         ; $C82C
	.byte $06, $00, $80, $00, $00, $FF, $07, $FF, $07, $00, $80, $00, $08, $FF, $07, $FF; $C82D read dmalist

ScriptTick_Waiting:
	dec script_wait             ; $C83D  ; (not seen executing)

ScriptTick_Done:
	rts                         ; $C83F

ScriptTick:  ; stage script: runs one command when the wait counter expires
	lda script_enabled          ; $C840
	beq ScriptTick_Done         ; $C842
	lda paused                  ; $C844
	bne ScriptTick_Done         ; $C846
	inc script_frame_count      ; $C848
	lda script_frame_count      ; $C84A
	and script_tick_mask        ; $C84C
	bne ScriptTick_Done         ; $C84F
	lda script_wait             ; $C851
	bne ScriptTick_Waiting      ; $C853

ScriptStep:  ; fetch opcode at ($84), dispatch through ScriptOpTable
	ldy #$00                    ; $C855
	lda (script_ptr),y          ; $C857
	iny                         ; $C859
	asl a                       ; $C85A
	tax                         ; $C85B
	lda ScriptOpTable,x         ; $C85C
	sta tmp_ptr25               ; $C85F
	lda ScriptOpTable+1,x       ; $C861
	sta tmp_ptr25+1             ; $C864
	jmp (tmp_ptr25)             ; $C866
ScriptOpTable:  ; 49 handlers: $00-$1F spawn enemy types, $20-$30 control
	.word ScriptOp00_Spawn, ScriptOp01_Spawn, ScriptOp02_Spawn, ScriptOp03_Spawn, ScriptOp04_Spawn, ScriptOp05_Spawn, ScriptOp06_Spawn, ScriptOp07_Spawn
	.word ScriptOp08_Spawn, ScriptOp09_Spawn, ScriptOp0A_Spawn, ScriptOp0B_Spawn, ScriptOp0C_Spawn, SpawnBoss1, SpawnBoss2, SpawnBoss3
	.word SpawnBoss4, ScriptOpSpawnArg, ScriptOp01_Spawn, ScriptOp02_Spawn, ScriptOp04_Spawn, ScriptOp05_Spawn, ScriptOp00_Spawn, ScriptOp00_Spawn
	.word ScriptOp00_Spawn, ScriptOp00_Spawn, ScriptOp00_Spawn, ScriptOp00_Spawn, ScriptOp00_Spawn, ScriptOp00_Spawn, ScriptOp00_Spawn, ScriptOp00_Spawn
	.word ScriptOp20_ToggleScript, ScriptOp21_TickRate, ScriptOp22_Wait, ScriptOp23_ScrollSpeed, ScriptOp24_Halt, ScriptOp25_Blackout, ScriptOpChangeStage, ScriptOpQueueGfx
	.word ScriptOpApplyPalette, ScriptOp29_ClearObjects, ScriptOp2A_WaitBossDefeated, ScriptOp2B_ToggleSplit, ScriptOp2C_Repeat, ScriptOp2D_EndRepeat, ScriptSkip1, ScriptOp2F_GameClear
	.word ScriptOp30_Sound

ScriptOp00_Spawn:  ; formation spawners: each points $2D/$2E at the 13-byte block after it
	lda #$C8                    ; $C8CB
	sta spawn_block_ptr+1       ; $C8CD
	lda #$D6                    ; $C8CF
	sta spawn_block_ptr         ; $C8D1
	jmp SpawnFormation          ; $C8D3
	.byte $00, $00, $17, $30, $00, $80, $00, $00, $04, $00, $00, $01, $12; $C8D6 read script

ScriptOp01_Spawn:
	lda #$C8                    ; $C8E3
	sta spawn_block_ptr+1       ; $C8E5
	lda #$EE                    ; $C8E7
	sta spawn_block_ptr         ; $C8E9
	jmp SpawnFormation          ; $C8EB
	.byte $00, $36, $16, $06, $00, $80, $01, $00, $03, $00, $00, $01, $12; $C8EE read script

ScriptOp02_Spawn:
	lda #$C9                    ; $C8FB
	sta spawn_block_ptr+1       ; $C8FD
	lda #$06                    ; $C8FF
	sta spawn_block_ptr         ; $C901
	jmp SpawnFormation          ; $C903
	.byte $00, $36, $16, $06, $00, $80, $02, $00, $03, $00, $00, $01, $12; $C906 read script

ScriptOp03_Spawn:
	lda #$C9                    ; $C913
	sta spawn_block_ptr+1       ; $C915
	lda #$1E                    ; $C917
	sta spawn_block_ptr         ; $C919
	jmp SpawnFormation          ; $C91B
	.byte $00, $3C, $21, $02, $00, $80, $02, $00, $03, $00, $00, $01, $12; $C91E read script

ScriptOp04_Spawn:
	lda #$C9                    ; $C92B
	sta spawn_block_ptr+1       ; $C92D
	lda #$36                    ; $C92F
	sta spawn_block_ptr         ; $C931
	jmp SpawnFormation          ; $C933
	.byte $01, $16, $06, $36, $00, $80, $03, $00, $02, $00, $00, $01, $12; $C936 read script

ScriptOp05_Spawn:  ; unused: purple variant of op $04
	lda #$C9                    ; $C943  ; (not seen executing)
	sta spawn_block_ptr+1       ; $C945  ; (not seen executing)
	lda #$4E                    ; $C947  ; (not seen executing)
	sta spawn_block_ptr         ; $C949  ; (not seen executing)
	jmp SpawnFormation          ; $C94B  ; (not seen executing)
	.byte $01, $13, $02, $33, $00, $80, $03, $00, $02, $00, $00, $01, $12; $C94E unread

ScriptOp06_Spawn:
	lda #$C9                    ; $C95B
	sta spawn_block_ptr+1       ; $C95D
	lda #$66                    ; $C95F
	sta spawn_block_ptr         ; $C961
	jmp SpawnFormation          ; $C963
	.byte $01, $21, $02, $3C, $00, $80, $04, $00, $02, $00, $00, $01, $12; $C966 read script

ScriptOp07_Spawn:
	lda #$C9                    ; $C973
	sta spawn_block_ptr+1       ; $C975
	lda #$7E                    ; $C977
	sta spawn_block_ptr         ; $C979
	jmp SpawnFormation          ; $C97B
	.byte $01, $16, $06, $36, $00, $80, $05, $00, $02, $00, $00, $01, $12; $C97E read script

ScriptOp08_Spawn:
	lda #$C9                    ; $C98B
	sta spawn_block_ptr+1       ; $C98D
	lda #$96                    ; $C98F
	sta spawn_block_ptr         ; $C991
	jmp SpawnFormation          ; $C993
	.byte $01, $10, $2D, $30, $00, $80, $05, $00, $02, $00, $00, $01, $12; $C996 read script

ScriptOp09_Spawn:
	lda #$C9                    ; $C9A3
	sta spawn_block_ptr+1       ; $C9A5
	lda #$AE                    ; $C9A7
	sta spawn_block_ptr         ; $C9A9
	jmp SpawnFormation          ; $C9AB
	.byte $01, $17, $21, $30, $00, $80, $06, $00, $04, $00, $08, $01, $12; $C9AE read script

ScriptOp0A_Spawn:  ; unused: grey variant of op $09
	lda #$C9                    ; $C9BB  ; (not seen executing)
	sta spawn_block_ptr+1       ; $C9BD  ; (not seen executing)
	lda #$C6                    ; $C9BF  ; (not seen executing)
	sta spawn_block_ptr         ; $C9C1  ; (not seen executing)
	jmp SpawnFormation          ; $C9C3  ; (not seen executing)
	.byte $01, $17, $00, $30, $00, $80, $06, $00, $04, $00, $08, $01, $12; $C9C6 unread

ScriptOp0B_Spawn:
	lda #$C9                    ; $C9D3
	sta spawn_block_ptr+1       ; $C9D5
	lda #$DE                    ; $C9D7
	sta spawn_block_ptr         ; $C9D9
	jmp SpawnFormation          ; $C9DB
	.byte $03, $38, $27, $08, $00, $80, $0B, $00, $02, $00, $00, $05, $12; $C9DE read script

ScriptOp0C_Spawn:
	lda #$C9                    ; $C9EB
	sta spawn_block_ptr+1       ; $C9ED
	lda #$F6                    ; $C9EF
	sta spawn_block_ptr         ; $C9F1
	jmp SpawnFormation          ; $C9F3
	.byte $03, $30, $10, $15, $80, $80, $0C, $00, $02, $00, $00, $01, $12; $C9F6 read script

SpawnBoss1:  ; script opcode $0D
	lda #$CA                    ; $CA03
	sta spawn_block_ptr+1       ; $CA05
	lda #$5C                    ; $CA07
	sta spawn_block_ptr         ; $CA09
	jsr SpawnSingleObject       ; $CA0B
	lda #$04                    ; $CA0E
	sta obj_frame,x             ; $CA10
	lda #$80                    ; $CA13
	sta obj_x,x                 ; $CA15
	lda #$20                    ; $CA18
	sta obj_y,x                 ; $CA1A
	ldx #$1E                    ; $CA1D
	jsr InitObjectFromBlock     ; $CA1F
	lda #$68                    ; $CA22
	sta obj_x,x                 ; $CA24
	lda #$38                    ; $CA27
	sta obj_y,x                 ; $CA29
	lda #$00                    ; $CA2C
	sta obj_frame,x             ; $CA2E
	lda #$00                    ; $CA31
	sta obj_hp,x                ; $CA33
	lda #$00                    ; $CA36
	sta obj_work,x              ; $CA38
	ldx #$1D                    ; $CA3B
	jsr InitObjectFromBlock     ; $CA3D
	lda #$02                    ; $CA40
	sta obj_frame,x             ; $CA42
	lda #$98                    ; $CA45
	sta obj_x,x                 ; $CA47
	lda #$38                    ; $CA4A
	sta obj_y,x                 ; $CA4C
	lda #$00                    ; $CA4F
	sta obj_hp,x                ; $CA51
	lda #$00                    ; $CA54
	sta obj_work,x              ; $CA56
	jmp ScriptSkip1             ; $CA59
	.byte $04, $17, $27, $38, $11, $22, $3C                       ; $CA5C read script
	.byte $00                                                     ; $CA63 unread
	.byte $80, $0D, $00, $00, $00, $00, $7F, $43                  ; $CA64 read script

SpawnBoss2:  ; script opcode $0E
	lda #$CA                    ; $CA6C
	sta spawn_block_ptr+1       ; $CA6E
	lda #$84                    ; $CA70
	sta spawn_block_ptr         ; $CA72
	jsr SpawnSingleObject       ; $CA74
	lda #$80                    ; $CA77
	sta obj_x,x                 ; $CA79
	lda #$20                    ; $CA7C
	sta obj_y,x                 ; $CA7E
	jmp ScriptSkip1             ; $CA81
	.byte $05, $14, $24, $30, $16, $27, $38                       ; $CA84 read script
	.byte $00                                                     ; $CA8B unread
	.byte $80, $0E, $00, $00, $00, $00, $7F, $43                  ; $CA8C read script

SpawnBoss3:  ; script opcode $0F
	lda #$CA                    ; $CA94
	sta spawn_block_ptr+1       ; $CA96
	lda #$AC                    ; $CA98
	sta spawn_block_ptr         ; $CA9A
	jsr SpawnSingleObject       ; $CA9C
	lda #$80                    ; $CA9F
	sta obj_x,x                 ; $CAA1
	lda #$20                    ; $CAA4
	sta obj_y,x                 ; $CAA6
	jmp ScriptSkip1             ; $CAA9
	.byte $06, $2D, $10, $30, $1C, $21, $3C                       ; $CAAC read script
	.byte $00                                                     ; $CAB3 unread
	.byte $80, $0F, $00, $00, $00, $00, $7F, $43                  ; $CAB4 read script

SpawnBoss4:  ; script opcode $10
	lda #$CA                    ; $CABC
	sta spawn_block_ptr+1       ; $CABE
	lda #$D4                    ; $CAC0
	sta spawn_block_ptr         ; $CAC2
	jsr SpawnSingleObject       ; $CAC4
	lda #$80                    ; $CAC7
	sta obj_x,x                 ; $CAC9
	lda #$20                    ; $CACC
	sta obj_y,x                 ; $CACE
	jmp ScriptSkip1             ; $CAD1
	.byte $07, $1C, $2B, $3B, $06, $27, $38                       ; $CAD4 read script
	.byte $00                                                     ; $CADB unread
	.byte $80, $10, $00, $00, $00, $00, $7F, $43                  ; $CADC read script

ScriptOpSpawnArg:  ; opcode $11 (one argument byte)
	lda #$6B                    ; $CAE4
	sta spawn_block_ptr         ; $CAE6
	lda #$CC                    ; $CAE8
	sta spawn_block_ptr+1       ; $CAEA
	jsr AllocateObjects         ; $CAEC
	bcc @loc_CAF4               ; $CAEF
	jmp @loc_CB1F               ; $CAF1  ; (not seen executing)
@loc_CAF4:
	sta spawn_arg_attr          ; $CAF4
	ldy #$01                    ; $CAF7
	lda (script_ptr),y          ; $CAF9
	sta tmp_ptr25               ; $CAFB
	pha                         ; $CAFD
	jsr FindFreeEnemySlot       ; $CAFE
	bpl @loc_CB07               ; $CB01
	pla                         ; $CB03  ; (not seen executing)
	jmp @loc_CB1F               ; $CB04  ; (not seen executing)
@loc_CB07:
	ldy #$05                    ; $CB07
	jsr CopyObjectTemplate      ; $CB09
	pla                         ; $CB0C
	bpl @loc_CB12               ; $CB0D
	jmp @loc_CC51               ; $CB0F
@loc_CB12:
	sta obj_frame,x             ; $CB12
	lda #$80                    ; $CB15
	sta obj_x,x                 ; $CB17
	lda #$80                    ; $CB1A
	sta obj_y,x                 ; $CB1C
@loc_CB1F:
	lda #$02                    ; $CB1F
	jmp ScriptSkipA             ; $CB21
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CB24 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CB34 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CB44 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CB54 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CB64 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CB74 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CB84 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CB94 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CBA4 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CBB4 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CBC4 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CBD4 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CBE4 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CBF4 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CC04 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CC14 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CC24 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CC34 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CC44 unread
@loc_CC51:
	lda two_player              ; $CC51
	bne @loc_CC62               ; $CC54
	lsr obj_active,x            ; $CC56
	lda #$00                    ; $CC58
	sta dma_queued              ; $CC5A
	lda #$02                    ; $CC5D
	jmp ScriptSkipA             ; $CC5F
@loc_CC62:
	lda cur_player              ; $CC62
	clc                         ; $CC65
	adc #$04                    ; $CC66
	jmp @loc_CB12               ; $CC68
	.byte $02, $30, $21, $02                                      ; $CC6B read script
	.byte $00                                                     ; $CC6F unread
	.byte $A2, $07, $00, $00, $20, $00, $FF, $12                  ; $CC70 read script
	.byte $02, $30, $21, $02, $20, $08, $02, $30, $21, $02, $20, $08, $02, $30, $21, $02; $CC78 unread
	.byte $04, $08                                                ; $CC88 unread

SpawnSingleObject:  ; boss/large-object spawn: palette from block, one object in slot $1F
	lda #$01                    ; $CC8A
	sta boss_active             ; $CC8C
	jsr QueueObjectGfx          ; $CC8F
	jsr LoadObjectPalette       ; $CC92
	ldx #$1F                    ; $CC95
	jsr InitObjectFromBlock     ; $CC97
	rts                         ; $CC9A

QueueObjectGfx:  ; sets the tile-stream request from the parameter block
	ldy #$01                    ; $CC9B
	sty obj_gfx_dma_pending     ; $CC9D
	ldy #$00                    ; $CCA0
	sty obj_gfx_dma_slot        ; $CCA2
	ldy #$00                    ; $CCA5
	lda (spawn_block_ptr),y     ; $CCA7
	sta obj_gfx_slot0           ; $CCA9
	lda #$00                    ; $CCAB
	sta tmp2f                   ; $CCAD
	rts                         ; $CCAF

LoadObjectPalette:  ; 3 colours from the block into palette slots $0351-$0356
	ldy #$01                    ; $CCB0
@loc_CCB2:
	lda (spawn_block_ptr),y     ; $CCB2
	sta palette_buf_spr0,y      ; $CCB4
	sta palette_src_spr0,y      ; $CCB7
	iny                         ; $CCBA
	cpy #$04                    ; $CCBB
	bne @loc_CCB2               ; $CCBD
	lda (spawn_block_ptr),y     ; $CCBF
	sta palette_buf_spr1_c1     ; $CCC1
	sta palette_src_spr1_c1     ; $CCC4
	iny                         ; $CCC7
	lda (spawn_block_ptr),y     ; $CCC8
	sta palette_buf_spr1_c2     ; $CCCA
	sta palette_src_spr1_c2     ; $CCCD
	iny                         ; $CCD0
	lda (spawn_block_ptr),y     ; $CCD1
	sta palette_buf_spr1_c3     ; $CCD3
	sta palette_src_spr1_c3     ; $CCD6
	rts                         ; $CCD9

ScriptOp25_Blackout:
	lda #$0F                    ; $CCDA
	ldx #$0F                    ; $CCDC
@loc_CCDE:
	sta palette_buf,x           ; $CCDE
	dex                         ; $CCE1
	bpl @loc_CCDE               ; $CCE2
	ldx #$20                    ; $CCE4
@loc_CCE6:
	sta palette_buf_20,x        ; $CCE6
	dex                         ; $CCE9
	bpl @loc_CCE6               ; $CCEA
	lda player_flags            ; $CCEC
	ora #$20                    ; $CCEE
	sta player_flags            ; $CCF0
	jmp ScriptSkip1             ; $CCF2

ScriptOpChangeStage:  ; opcode $26: stage = arg, reload header/map/palette/scroll
	lda (script_ptr),y          ; $CCF5
	sta stage                   ; $CCF7
	jsr SelectBank0             ; $CCF9
	jsr ReadStageHeader         ; $CCFC
	jsr ReadStageMapHeader      ; $CCFF
	jsr InitStageScroll         ; $CD02
	jsr LoadStagePalette        ; $CD05
	jsr InitStatusPalette       ; $CD08
	lda #$02                    ; $CD0B
	jmp ScriptSkipA             ; $CD0D

ScriptOpQueueGfx:  ; opcode $27: queue DMA list arg from the stage's table
	jsr SelectStageBank         ; $CD10
	lda (script_ptr),y          ; $CD13
	asl a                       ; $CD15
	tay                         ; $CD16
	lda (stage_gfx_ptr),y       ; $CD17
	sta ptr16                   ; $CD19
	iny                         ; $CD1B
	lda (stage_gfx_ptr),y       ; $CD1C
	sta ptr16+1                 ; $CD1E
	jsr PrepareDMAEntry         ; $CD20
	lda #$01                    ; $CD23
	sta dma_queued              ; $CD25
	lda #$02                    ; $CD28
	jmp ScriptSkipA             ; $CD2A

ScriptOpApplyPalette:  ; opcode $28: palette_src -> palette_buf
	lda #$8A                    ; $CD2D
	sta player_flags            ; $CD2F
	ldx #$40                    ; $CD31
@loc_CD33:
	lda palette_src,x           ; $CD33
	sta palette_buf,x           ; $CD36
	dex                         ; $CD39
	bpl @loc_CD33               ; $CD3A
	jmp ScriptSkip1             ; $CD3C

ScriptOp29_ClearObjects:
	jsr KillAllObjects          ; $CD3F
	jmp ScriptSkip1             ; $CD42

ScriptOp2A_WaitBossDefeated:
	lda boss_defeated           ; $CD45
	beq @loc_CD52               ; $CD48
	lda #$00                    ; $CD4A
	sta boss_defeated           ; $CD4C
	jmp ScriptSkip1             ; $CD4F
@loc_CD52:
	rts                         ; $CD52
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CD53 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CD63 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CD73 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CD83 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CD93 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CDA3 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CDB3 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CDC3 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CDD3 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CDE3 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CDF3 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CE03 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CE13 unread

ScriptOp2B_ToggleSplit:
	lda split_enabled           ; $CE20
	eor #$01                    ; $CE23
	sta split_enabled           ; $CE25
	lda split_enabled           ; $CE28
	beq @loc_CE3A               ; $CE2B
	lda #$E6                    ; $CE2D
	sta timer_latch_shadow      ; $CE2F
	lda #$A0                    ; $CE32
	sta timer_ctrl_shadow       ; $CE34
	jmp ScriptSkip1             ; $CE37
@loc_CE3A:
	lda #$00                    ; $CE3A
	sta timer_latch_shadow      ; $CE3C
	sta timer_ctrl_shadow       ; $CE3F
	jmp ScriptSkip1             ; $CE42
	.byte $60                                                     ; $CE45 unread

SpawnByMask:  ; script: 16-bit mask of slots/positions, one object per set bit
	ldy #$01                    ; $CE46
	lda (script_ptr),y          ; $CE48
	sta tmp_ptr25               ; $CE4A
	iny                         ; $CE4C
	lda (script_ptr),y          ; $CE4D
	sta tmp_ptr25+1             ; $CE4F
	lda #$0F                    ; $CE51
	sta tmpd0                   ; $CE53
@loc_CE55:
	lsr tmp_ptr25+1             ; $CE55
	ror tmp_ptr25               ; $CE57
	bcc @loc_CE63               ; $CE59
	jsr FindFreeEnemySlot       ; $CE5B
	bmi @loc_CE67               ; $CE5E
	jsr SpawnObjectFromBlock    ; $CE60
@loc_CE63:
	dec tmpd0                   ; $CE63
	bpl @loc_CE55               ; $CE65
@loc_CE67:
	rts                         ; $CE67

SpawnFormation:  ; common tail of the spawn opcodes ($2D/$2E = parameter block)
	jsr AllocateObjects         ; $CE68
	bcs @loc_CE70               ; $CE6B
	jsr SpawnByMask             ; $CE6D
@loc_CE70:
	lda #$03                    ; $CE70
	jmp ScriptSkipA             ; $CE72

Unref_CE75:
	ldy #$01                    ; $CE75  ; (not seen executing)
	lda (script_ptr),y          ; $CE77  ; (not seen executing)
	sta tmp_ptr27               ; $CE79  ; (not seen executing)
	iny                         ; $CE7B  ; (not seen executing)
	lda (script_ptr),y          ; $CE7C  ; (not seen executing)
	sta tmp_ptr25               ; $CE7E  ; (not seen executing)
	iny                         ; $CE80  ; (not seen executing)
	lda (script_ptr),y          ; $CE81  ; (not seen executing)
	sta tmp_ptr25+1             ; $CE83  ; (not seen executing)
	lda #$0F                    ; $CE85  ; (not seen executing)
	sta tmpd0                   ; $CE87  ; (not seen executing)
@loc_CE89:
	lsr tmp_ptr25+1             ; $CE89  ; (not seen executing)
	ror tmp_ptr25               ; $CE8B  ; (not seen executing)
	bcc @loc_CE97               ; $CE8D  ; (not seen executing)
	jsr FindFreeEnemySlot       ; $CE8F  ; (not seen executing)
	bmi @loc_CE9B               ; $CE92  ; (not seen executing)
	jsr SpawnObjectFromBlock    ; $CE94  ; (not seen executing)
@loc_CE97:
	dec tmpd0                   ; $CE97  ; (not seen executing)
	bpl @loc_CE89               ; $CE99  ; (not seen executing)
@loc_CE9B:
	rts                         ; $CE9B  ; (not seen executing)
	.byte $20, $7C, $CF, $90, $03, $20, $75, $CE, $A9, $04, $4C, $3D, $D1; $CE9C unread

InitObjectFromBlock:
	ldy #$08                    ; $CEA9
	jsr CopyObjectTemplate      ; $CEAB
	rts                         ; $CEAE

CopyObjectTemplate:
	lda (spawn_block_ptr),y     ; $CEAF
	ora tmp2f                   ; $CEB1
	sta obj_active,x            ; $CEB3
	iny                         ; $CEB5
	lda (spawn_block_ptr),y     ; $CEB6
	sta obj_type,x              ; $CEB8
	iny                         ; $CEBB
	lda (spawn_block_ptr),y     ; $CEBC
	sta obj_dx,x                ; $CEBE
	iny                         ; $CEC1
	lda (spawn_block_ptr),y     ; $CEC2
	sta obj_dy,x                ; $CEC4
	iny                         ; $CEC7
	lda (spawn_block_ptr),y     ; $CEC8
	sta obj_work,x              ; $CECA
	iny                         ; $CECD
	lda (spawn_block_ptr),y     ; $CECE
	sta obj_angle,x             ; $CED0
	iny                         ; $CED3
	lda (spawn_block_ptr),y     ; $CED4
	sta obj_hp,x                ; $CED6
	iny                         ; $CED9
	lda (spawn_block_ptr),y     ; $CEDA
	sta obj_points,x            ; $CEDC
	lda #$00                    ; $CEDF
	sta obj_frame,x             ; $CEE1
	sta obj_anim_timer,x        ; $CEE4
	sta obj_dx_lo,x             ; $CEE7
	sta obj_dy_lo,x             ; $CEEA
	sta obj_phase,x             ; $CEED
	rts                         ; $CEF0

SpawnObjectFromBlock:
	ldy #$05                    ; $CEF1
	jsr CopyObjectTemplate      ; $CEF3
	ldy #$04                    ; $CEF6
	lda (spawn_block_ptr),y     ; $CEF8
	cmp #$FF                    ; $CEFA
	bne @loc_CEFF               ; $CEFC
	rts                         ; $CEFE  ; (not seen executing)
@loc_CEFF:
	asl a                       ; $CEFF
	tay                         ; $CF00
	lda SpawnPatternTable,y     ; $CF01
	sta tmp_ptr2b               ; $CF04
	lda SpawnPatternTable+1,y   ; $CF06
	sta tmp_ptr2b+1             ; $CF09
	jmp (tmp_ptr2b)             ; $CF0B
SpawnPatternTable:
	.word SpawnPattern0, SpawnPattern1, SpawnPattern2, SpawnPattern3, SpawnPattern4
	.byte $1A, $CF, $60                                           ; $CF18 unread

SpawnPattern0:
	lda tmpd0                   ; $CF1B
	asl a                       ; $CF1D
	asl a                       ; $CF1E
	asl a                       ; $CF1F
	asl a                       ; $CF20
	adc #$08                    ; $CF21
	sta obj_x,x                 ; $CF23
	lda obj_active,x            ; $CF26
	and #$40                    ; $CF28
	beq @loc_CF33               ; $CF2A
	lda scroll_x                ; $CF2C  ; (not seen executing)
	clc                         ; $CF2E  ; (not seen executing)
	adc #$08                    ; $CF2F  ; (not seen executing)
	and #$0F                    ; $CF31  ; (not seen executing)
@loc_CF33:
	sta obj_y,x                 ; $CF33
	rts                         ; $CF36

SpawnPattern1:
	lda tmpd0                   ; $CF37  ; (not seen executing)
	asl a                       ; $CF39  ; (not seen executing)
	asl a                       ; $CF3A  ; (not seen executing)
	asl a                       ; $CF3B  ; (not seen executing)
	asl a                       ; $CF3C  ; (not seen executing)
	adc #$08                    ; $CF3D  ; (not seen executing)
	sta obj_x,x                 ; $CF3F  ; (not seen executing)
	lda #$D4                    ; $CF42  ; (not seen executing)
	sta obj_y,x                 ; $CF44  ; (not seen executing)
	rts                         ; $CF47  ; (not seen executing)

SpawnPattern2:
	lda #$08                    ; $CF48  ; (not seen executing)
	sta obj_x,x                 ; $CF4A  ; (not seen executing)
	lda tmpd0                   ; $CF4D  ; (not seen executing)
	asl a                       ; $CF4F  ; (not seen executing)
	asl a                       ; $CF50  ; (not seen executing)
	asl a                       ; $CF51  ; (not seen executing)
	asl a                       ; $CF52  ; (not seen executing)
	adc #$08                    ; $CF53  ; (not seen executing)
	sta obj_y,x                 ; $CF55  ; (not seen executing)
	rts                         ; $CF58  ; (not seen executing)

SpawnPattern3:
	lda #$F8                    ; $CF59  ; (not seen executing)
	sta obj_x,x                 ; $CF5B  ; (not seen executing)
	lda tmpd0                   ; $CF5E  ; (not seen executing)
	asl a                       ; $CF60  ; (not seen executing)
	asl a                       ; $CF61  ; (not seen executing)
	asl a                       ; $CF62  ; (not seen executing)
	asl a                       ; $CF63  ; (not seen executing)
	adc #$08                    ; $CF64  ; (not seen executing)
	sta obj_y,x                 ; $CF66  ; (not seen executing)
	rts                         ; $CF69  ; (not seen executing)

SpawnPattern4:
	lda tmpd0                   ; $CF6A  ; (not seen executing)
	asl a                       ; $CF6C  ; (not seen executing)
	asl a                       ; $CF6D  ; (not seen executing)
	asl a                       ; $CF6E  ; (not seen executing)
	asl a                       ; $CF6F  ; (not seen executing)
	adc #$08                    ; $CF70  ; (not seen executing)
	sta obj_x,x                 ; $CF72  ; (not seen executing)
	lda tmp_ptr27               ; $CF75  ; (not seen executing)
	sta obj_y,x                 ; $CF77  ; (not seen executing)
	rts                         ; $CF7A  ; (not seen executing)

AllocateObjects_Fail:
	rts                         ; $CF7B

AllocateObjects:
	jsr ChooseSpritePalette     ; $CF7C
	bcs AllocateObjects_Fail    ; $CF7F
	jsr FindFreeSlots           ; $CF81
	bcs AllocateObjects_Fail    ; $CF84
	lda tmp2f                   ; $CF86
	ora tmp34                   ; $CF88
	sta tmp2f                   ; $CF8A
	clc                         ; $CF8C
	rts                         ; $CF8D

ObjectSlotSearch_Found:
	sec                         ; $CF8E
	rts                         ; $CF8F

FindSlotWithAttr4:  ; first object or shot using sprite palette 1
	ldx #$1F                    ; $CF90
@loc_CF92:
	lda obj_active,x            ; $CF92
	bpl @loc_CF9C               ; $CF94
	and #$0C                    ; $CF96
	cmp #$04                    ; $CF98
	beq ObjectSlotSearch_Found  ; $CF9A
@loc_CF9C:
	lda eshot_active,x          ; $CF9C
	bpl @loc_CFA7               ; $CF9F
	and #$0C                    ; $CFA1
	cmp #$04                    ; $CFA3
	beq ObjectSlotSearch_Found  ; $CFA5
@loc_CFA7:
	dex                         ; $CFA7
	bpl @loc_CF92               ; $CFA8
	ldy #$01                    ; $CFAA
	sty obj_gfx_dma_pending     ; $CFAC
	sty obj_gfx_dma_slot        ; $CFAF
	ldy #$00                    ; $CFB2
	lda (spawn_block_ptr),y     ; $CFB4
	sta obj_gfx_slot1           ; $CFB6

UsePalette1:
	lda #$04                    ; $CFB8
	sta tmp2f                   ; $CFBA
	clc                         ; $CFBC
	rts                         ; $CFBD

ChooseSpritePalette:  ; reuse a sprite palette whose colours match the block, else claim one
	ldy #$00                    ; $CFBE
	lda (spawn_block_ptr),y     ; $CFC0
	cmp obj_gfx_slot0           ; $CFC2
	bne @loc_CFC9               ; $CFC4
	jmp @loc_CFF9               ; $CFC6
@loc_CFC9:
	cmp obj_gfx_slot1           ; $CFC9
	bne @loc_CFD0               ; $CFCB
	jmp UsePalette1             ; $CFCD
@loc_CFD0:
	ldx #$1F                    ; $CFD0
@loc_CFD2:
	lda obj_active,x            ; $CFD2
	bpl @loc_CFDD               ; $CFD4
	and #$0C                    ; $CFD6
	bne @loc_CFDD               ; $CFD8
	jmp FindSlotWithAttr4       ; $CFDA
@loc_CFDD:
	lda eshot_active,x          ; $CFDD
	bpl @loc_CFE6               ; $CFE0
	and #$0C                    ; $CFE2
	beq FindSlotWithAttr4       ; $CFE4
@loc_CFE6:
	dex                         ; $CFE6
	bpl @loc_CFD2               ; $CFE7
	ldy #$01                    ; $CFE9
	sty obj_gfx_dma_pending     ; $CFEB
	ldy #$00                    ; $CFEE
	sty obj_gfx_dma_slot        ; $CFF0
	ldy #$00                    ; $CFF3
	lda (spawn_block_ptr),y     ; $CFF5
	sta obj_gfx_slot0           ; $CFF7
@loc_CFF9:
	lda #$00                    ; $CFF9
	sta tmp2f                   ; $CFFB
	clc                         ; $CFFD
	rts                         ; $CFFE
SetupPaletteSlot2:
	.byte $A0                                                     ; $CFFF unread

; ROM chunk $05  file offset $05010-$0600F  mapped at $D000-$DFFF
; fixed engine bank (4K slot $D000 is never switched)
; coverage: 2223 code bytes (1990 seen executing), 656 data bytes read, 0 gfx, 1216 never touched

	.byte $01                                                     ; $D000 unread
	lda (spawn_block_ptr),y     ; $D001
	sta palette_buf_spr1_c1     ; $D003
	iny                         ; $D006
	lda (spawn_block_ptr),y     ; $D007
	sta palette_buf_spr1_c2     ; $D009
	iny                         ; $D00C
	lda (spawn_block_ptr),y     ; $D00D
	sta palette_buf_spr1_c3     ; $D00F
	lda #$01                    ; $D012
	sta tmp34                   ; $D014
	clc                         ; $D016
	rts                         ; $D017

FindFreeSlots:
	txa                         ; $D018
	pha                         ; $D019
	ldx #$23                    ; $D01A
	jsr PaletteMatches          ; $D01C
	pla                         ; $D01F
	tax                         ; $D020
	bcc @loc_D029               ; $D021
	lda #$03                    ; $D023  ; (not seen executing)
	sta tmp34                   ; $D025  ; (not seen executing)
	clc                         ; $D027  ; (not seen executing)
	rts                         ; $D028  ; (not seen executing)
@loc_D029:
	txa                         ; $D029
	pha                         ; $D02A
	ldx #$19                    ; $D02B
	jsr PaletteMatches          ; $D02D
	pla                         ; $D030
	tax                         ; $D031
	bcc @loc_D03A               ; $D032
	lda #$02                    ; $D034
	sta tmp34                   ; $D036
	clc                         ; $D038
	rts                         ; $D039
@loc_D03A:
	txa                         ; $D03A
	pha                         ; $D03B
	ldx #$15                    ; $D03C
	jsr PaletteMatches          ; $D03E
	pla                         ; $D041
	tax                         ; $D042
	bcc @loc_D048               ; $D043
	jmp SetupPaletteSlot2       ; $D045
@loc_D048:
	txa                         ; $D048
	pha                         ; $D049
	ldx #$11                    ; $D04A
	jsr PaletteMatches          ; $D04C
	pla                         ; $D04F
	tax                         ; $D050
	bcc @loc_D056               ; $D051
	jmp @loc_D063               ; $D053
@loc_D056:
	jsr CountObjectsByGroup     ; $D056
	lda tmp_ptr25+1             ; $D059
	beq SetupPaletteSlot2       ; $D05B
	lda tmp_ptr25               ; $D05D
	beq @loc_D063               ; $D05F
	sec                         ; $D061
	rts                         ; $D062
@loc_D063:
	ldy #$01                    ; $D063
	lda (spawn_block_ptr),y     ; $D065
	sta palette_buf_spr0_c1     ; $D067
	iny                         ; $D06A
	lda (spawn_block_ptr),y     ; $D06B
	sta palette_buf_spr0_c2     ; $D06D
	iny                         ; $D070
	lda (spawn_block_ptr),y     ; $D071
	sta palette_buf_spr0_c3     ; $D073
	lda #$00                    ; $D076
	sta tmp34                   ; $D078
	clc                         ; $D07A
	rts                         ; $D07B

CountObjectsByGroup:
	lda #$00                    ; $D07C
	sta tmp_ptr25               ; $D07E
	sta tmp_ptr25+1             ; $D080
	ldy #$1F                    ; $D082
@loc_D084:
	lda a:obj_active,y          ; $D084
	bpl @loc_D08E               ; $D087
	and #$03                    ; $D089
	tax                         ; $D08B
	inc tmp_ptr25,x             ; $D08C
@loc_D08E:
	lda eshot_active,y          ; $D08E
	bpl @loc_D098               ; $D091
	and #$03                    ; $D093
	tax                         ; $D095
	inc tmp_ptr25,x             ; $D096
@loc_D098:
	dey                         ; $D098
	bpl @loc_D084               ; $D099
	rts                         ; $D09B

PaletteMatches_No:
	clc                         ; $D09C
	rts                         ; $D09D

PaletteMatches:  ; compare 3 palette bytes of a parameter block with palette_buf
	ldy #$01                    ; $D09E
	lda (spawn_block_ptr),y     ; $D0A0
	cmp palette_buf,x           ; $D0A2
	bne PaletteMatches_No       ; $D0A5
	iny                         ; $D0A7
	lda (spawn_block_ptr),y     ; $D0A8
	cmp palette_buf_01,x        ; $D0AA
	bne PaletteMatches_No       ; $D0AD
	iny                         ; $D0AF
	lda (spawn_block_ptr),y     ; $D0B0
	cmp palette_buf_02,x        ; $D0B2
	bne PaletteMatches_No       ; $D0B5
	sec                         ; $D0B7

FindFreeEnemySlot_None:
	rts                         ; $D0B8

FindFreeEnemySlot:
	ldx free_obj_search         ; $D0B9
	bmi FindFreeEnemySlot_None  ; $D0BB
@loc_D0BD:
	lda obj_active,x            ; $D0BD
	bpl @loc_D0C4               ; $D0BF
	dex                         ; $D0C1
	bpl @loc_D0BD               ; $D0C2
@loc_D0C4:
	stx free_obj_search         ; $D0C4
	rts                         ; $D0C6

ScriptOp20_ToggleScript:  ; unused
	lda script_enabled          ; $D0C7  ; (not seen executing)
	eor #$01                    ; $D0C9  ; (not seen executing)
	sta script_enabled          ; $D0CB  ; (not seen executing)
	lda #$01                    ; $D0CD  ; (not seen executing)
	jmp ScriptSkipA             ; $D0CF  ; (not seen executing)

ScriptOp21_TickRate:
	lda (script_ptr),y          ; $D0D2
	sta script_tick_mask        ; $D0D4
	lda #$02                    ; $D0D7
	jmp ScriptSkipA             ; $D0D9

ScriptOp22_Wait:  ; unused
	lda (script_ptr),y          ; $D0DC  ; (not seen executing)
	sta script_wait             ; $D0DE  ; (not seen executing)
	lda #$02                    ; $D0E0  ; (not seen executing)
	jmp ScriptSkipA             ; $D0E2  ; (not seen executing)

ScriptOp23_ScrollSpeed:
	lda (script_ptr),y          ; $D0E5
	sta scroll_speed            ; $D0E7
	sta saved_scroll_speed      ; $D0EA
	lda #$02                    ; $D0ED
	jmp ScriptSkipA             ; $D0EF

ScriptOp30_Sound:
	lda (script_ptr),y          ; $D0F2
	sta sound_request           ; $D0F4
	lda #$02                    ; $D0F7
	jmp ScriptSkipA             ; $D0F9

ScriptOp2F_GameClear:
	lda #$01                    ; $D0FC
	sta game_cleared            ; $D0FE
	sta game_loop_exit          ; $D101
	rts                         ; $D103

ScriptOp24_Halt:  ; unused
	rts                         ; $D104  ; (not seen executing)

ScriptOp2C_Repeat:
	ldx repeat_depth            ; $D105
	inc repeat_depth            ; $D107
	lda (script_ptr),y          ; $D109
	sta repeat_count,x          ; $D10B
	lda script_ptr              ; $D10D
	clc                         ; $D10F
	adc #$02                    ; $D110
	sta script_ptr              ; $D112
	sta repeat_ptr_lo,x         ; $D114
	lda script_ptr+1            ; $D116
	adc #$00                    ; $D118
	sta script_ptr+1            ; $D11A
	sta repeat_ptr_hi,x         ; $D11C
	jmp ScriptStep              ; $D11E

ScriptRepeat_Finished:
	dec repeat_depth            ; $D121
	lda #$01                    ; $D123
	jsr ScriptSkipA             ; $D125
	jmp ScriptStep              ; $D128

ScriptOp2D_EndRepeat:
	ldx repeat_depth            ; $D12B
	dex                         ; $D12D
	dec repeat_count,x          ; $D12E
	beq ScriptRepeat_Finished   ; $D130
	lda repeat_ptr_lo,x         ; $D132
	sta script_ptr              ; $D134
	lda repeat_ptr_hi,x         ; $D136
	sta script_ptr+1            ; $D138
	jmp ScriptStep              ; $D13A

ScriptSkipA:  ; ($84) += A
	clc                         ; $D13D
	adc script_ptr              ; $D13E
	sta script_ptr              ; $D140
	bcc @loc_D146               ; $D142
	inc script_ptr+1            ; $D144
@loc_D146:
	rts                         ; $D146

ScriptSkip1:  ; ($84) += 1
	inc script_ptr              ; $D147
	bne @loc_D14D               ; $D149
	inc script_ptr+1            ; $D14B
@loc_D14D:
	rts                         ; $D14D
	.byte $08, $08                                                ; $D14E unread

Unref_D150:
	lda #$D1                    ; $D150  ; (not seen executing)
	sta spawn_block_ptr+1       ; $D152  ; (not seen executing)
	lda #$B7                    ; $D154  ; (not seen executing)
	sta spawn_block_ptr         ; $D156  ; (not seen executing)
	jsr AllocateObjects         ; $D158  ; (not seen executing)
	bcc @loc_D160               ; $D15B  ; (not seen executing)
	jmp @loc_D1A2               ; $D15D  ; (not seen executing)
@loc_D160:
	ldy #$01                    ; $D160  ; (not seen executing)
	lda (script_ptr),y          ; $D162  ; (not seen executing)
	sta tmp_ptr25               ; $D164  ; (not seen executing)
	iny                         ; $D166  ; (not seen executing)
	lda (script_ptr),y          ; $D167  ; (not seen executing)
	sta tmp_ptr25+1             ; $D169  ; (not seen executing)
	lda #$0F                    ; $D16B  ; (not seen executing)
	sta tmpd0                   ; $D16D  ; (not seen executing)
@loc_D16F:
	lsr tmp_ptr25+1             ; $D16F  ; (not seen executing)
	ror tmp_ptr25               ; $D171  ; (not seen executing)
	bcs @loc_D178               ; $D173  ; (not seen executing)
	jmp @loc_D19E               ; $D175  ; (not seen executing)
@loc_D178:
	lda #$08                    ; $D178  ; (not seen executing)
	jsr CountFreeObjectRun      ; $D17A  ; (not seen executing)
	bmi @loc_D182               ; $D17D  ; (not seen executing)
	jmp @loc_D1A2               ; $D17F  ; (not seen executing)
@loc_D182:
	ldy #$00                    ; $D182  ; (not seen executing)
@loc_D184:
	tya                         ; $D184  ; (not seen executing)
	pha                         ; $D185  ; (not seen executing)
	jsr SpawnObjectFromBlock    ; $D186  ; (not seen executing)
	pla                         ; $D189  ; (not seen executing)
	tay                         ; $D18A  ; (not seen executing)
	lda obj_active,x            ; $D18B  ; (not seen executing)
	ora UnusedSpawnMaskOffsetsX,y; $D18D  ; (not seen executing)
	lda obj_active,x            ; $D190  ; (not seen executing)
	lda UnusedSpawnMaskOffsetsY,y; $D192  ; (not seen executing)
	sta obj_frame,x             ; $D195  ; (not seen executing)
	inx                         ; $D198  ; (not seen executing)
	iny                         ; $D199  ; (not seen executing)
	cpy #$08                    ; $D19A  ; (not seen executing)
	bne @loc_D184               ; $D19C  ; (not seen executing)
@loc_D19E:
	dec tmpd0                   ; $D19E  ; (not seen executing)
	bpl @loc_D16F               ; $D1A0  ; (not seen executing)
@loc_D1A2:
	lda #$03                    ; $D1A2  ; (not seen executing)
	jmp ScriptSkipA             ; $D1A4  ; (not seen executing)
UnusedSpawnMaskOffsetsX:  ; parameter data of the unreferenced Unref_D150
	.byte $00, $20, $20, $20, $20, $20, $20, $20                  ; $D1A7 unread
UnusedSpawnMaskOffsetsY:
	.byte $00, $10, $10, $10, $10, $10, $10, $10, $0B, $30, $00, $02, $00, $80, $15, $00; $D1AF unread
	.byte $00, $02, $00, $05, $32                                 ; $D1BF unread

CountFreeObjectRun:  ; looks for A consecutive free object slots
	sta tmp29                   ; $D1C4  ; (not seen executing)
	lda #$00                    ; $D1C6  ; (not seen executing)
	sta tmp_ptr2b               ; $D1C8  ; (not seen executing)
	lda #$21                    ; $D1CA  ; (not seen executing)
	sec                         ; $D1CC  ; (not seen executing)
	sbc tmp29                   ; $D1CD  ; (not seen executing)
	sta tmp_ptr2b+1             ; $D1CF  ; (not seen executing)
@loc_D1D1:
	ldx tmp_ptr2b               ; $D1D1  ; (not seen executing)
	ldy tmp29                   ; $D1D3  ; (not seen executing)
	lda #$00                    ; $D1D5  ; (not seen executing)
@loc_D1D7:
	ora obj_active,x            ; $D1D7  ; (not seen executing)
	inx                         ; $D1D9  ; (not seen executing)
	dey                         ; $D1DA  ; (not seen executing)
	bne @loc_D1D7               ; $D1DB  ; (not seen executing)
	asl a                       ; $D1DD  ; (not seen executing)
	bcs @loc_D1E3               ; $D1DE  ; (not seen executing)
	ldx tmp_ptr2b               ; $D1E0  ; (not seen executing)
	rts                         ; $D1E2  ; (not seen executing)
@loc_D1E3:
	inc tmp_ptr2b               ; $D1E3  ; (not seen executing)
	lda tmp_ptr2b               ; $D1E5  ; (not seen executing)
	cmp tmp_ptr2b+1             ; $D1E7  ; (not seen executing)
	bne @loc_D1D1               ; $D1E9  ; (not seen executing)
	lda #$FF                    ; $D1EB  ; (not seen executing)
	rts                         ; $D1ED  ; (not seen executing)

ListFreePlayerShotSlots:  ; free player-shot slots ($A0, 12) -> $0970 list
	sta tmpd0                   ; $D1EE
	ldy #$0B                    ; $D1F0
@loc_D1F2:
	lda a:pshot_active,y        ; $D1F2
	bmi @loc_D202               ; $D1F5
	tya                         ; $D1F7
	ldy tmpd0                   ; $D1F8
	sta free_slot_list,y        ; $D1FA
	tay                         ; $D1FD
	dec tmpd0                   ; $D1FE
	beq @loc_D205               ; $D200
@loc_D202:
	dey                         ; $D202
	bpl @loc_D1F2               ; $D203
@loc_D205:
	rts                         ; $D205

StartBossGfxDMA:  ; DMA from bank 6 into PPU $0800 (sprite patterns)
	lda #$06                    ; $D206
	sta dma_bank                ; $D208
	lsr player_flags            ; $D20A
	lda #$00                    ; $D20C
	sta UM_DMASRC_LO            ; $D20E
	lda #$02                    ; $D211
	asl a                       ; $D213
	asl a                       ; $D214
	ora #$C0                    ; $D215
	sta UM_DMASRC_HI            ; $D217
	lda #$00                    ; $D21A
	sta UM_DMADST_LO            ; $D21C
	lda #$08                    ; $D21F
	sta UM_DMADST_HI            ; $D221
	lda #$FF                    ; $D224
	sta UM_DMALEN_LO            ; $D226
	lda #$03                    ; $D229
	sta UM_DMALEN_HI            ; $D22B
	lda #$01                    ; $D22E
	sta dma_queued              ; $D230
	lda #$8A                    ; $D233
	sta eshot_active            ; $D235
	lda #$08                    ; $D238
	sta eshot_type              ; $D23A
	lda #$80                    ; $D23D
	sta eshot_x                 ; $D23F
	sta eshot_y                 ; $D242
	lda #$00                    ; $D245
	sta eshot_x_frac            ; $D247
	sta eshot_y_frac            ; $D24A
	sta eshot_dx                ; $D24D
	sta eshot_dy                ; $D250
	sta eshot_dx_lo             ; $D253
	sta eshot_dy_lo             ; $D256
	lda #$80                    ; $D259
	sta eshot_timer             ; $D25B
	rts                         ; $D25E

ClearObjectFlagBits:  ; shifts the 15 flag bytes $A1-$AF right (clears bit 0)
	txa                         ; $D25F
	pha                         ; $D260
	ldx #$0F                    ; $D261
@loc_D263:
	lsr pshot_active,x          ; $D263
	dex                         ; $D265
	bne @loc_D263               ; $D266
	pla                         ; $D268
	tax                         ; $D269
	rts                         ; $D26A

RunObjectPhase:  ; bank 0 in, then one of 4 jobs depending on frame_tick & 3
	lda #$00                    ; $D26B
	jsr SetPrgBank              ; $D26D
	jsr RunObjectPhaseJob       ; $D270
	rts                         ; $D273

RunObjectPhaseJob:
	lda frame_tick              ; $D274
	and #$03                    ; $D276
	asl a                       ; $D278
	tay                         ; $D279
	lda ObjectPhaseJobTable,y   ; $D27A
	sta tmp_ptr25               ; $D27D
	lda ObjectPhaseJobTable+1,y ; $D27F
	sta tmp_ptr25+1             ; $D282
	jmp (tmp_ptr25)             ; $D284
ObjectPhaseJobTable:
	.word ObjectPhaseJob0, ObjectPhaseJob1, ObjectPhaseJob2, ObjectPhaseJob3

ObjectPhaseJob0:
	jsr $804D                   ; $D28F
	jsr $891F                   ; $D292
	jsr $84EC                   ; $D295
	jmp $8853                   ; $D298

ObjectPhaseJob1:
	jsr $891F                   ; $D29B
	jsr $804D                   ; $D29E
	jsr $84EC                   ; $D2A1
	jmp $8853                   ; $D2A4

ObjectPhaseJob2:
	jsr $804D                   ; $D2A7
	jsr $8853                   ; $D2AA
	jsr $891F                   ; $D2AD
	jmp $84EC                   ; $D2B0

ObjectPhaseJob3:
	jsr $804D                   ; $D2B3
	jsr $8853                   ; $D2B6
	jsr $891F                   ; $D2B9
	jmp $84EC                   ; $D2BC

AngleToVelocity:  ; A = direction -> 16-bit dx/dy from the tables at $D526/$D566
	asl a                       ; $D2BF
	tax                         ; $D2C0
	lda AngleTableX_Lo,x        ; $D2C1
	sta tmp_ptr25               ; $D2C4
	lda AngleTableX_Hi,x        ; $D2C6
	sta tmp_ptr25+1             ; $D2C9
	lda AngleTableY_Lo,x        ; $D2CB
	sta tmp_ptr27               ; $D2CE
	lda AngleTableY_Hi,x        ; $D2D0
	sta tmp_ptr27+1             ; $D2D3
	rts                         ; $D2D5

ComputeVelocity:
	cpy #$04                    ; $D2D6
	bne @loc_D2DD               ; $D2D8
	jmp ComputeVelocity_Speed4  ; $D2DA  ; (not seen executing)
@loc_D2DD:
	cpy #$08                    ; $D2DD
	bne @loc_D2E4               ; $D2DF
	jmp ComputeVelocity_Speed8  ; $D2E1  ; (not seen executing)
@loc_D2E4:
	stx tmpd1                   ; $D2E4
	sty tmpd0                   ; $D2E6
	asl a                       ; $D2E8
	tax                         ; $D2E9
	tya                         ; $D2EA
	pha                         ; $D2EB
	lda #$00                    ; $D2EC
	sta tmp_ptr25               ; $D2EE
	sta tmp_ptr25+1             ; $D2F0
	sta tmp_ptr27               ; $D2F2
	sta tmp_ptr27+1             ; $D2F4
	lda VelocityTableX_Lo,x     ; $D2F6
	sta tmp29                   ; $D2F9
	lda VelocityTableX_Hi,x     ; $D2FB
	sta tmp29+1                 ; $D2FE
	lda VelocityTableY_Lo,x     ; $D300
	sta tmp_ptr2b               ; $D303
	lda VelocityTableY_Hi,x     ; $D305
	sta tmp_ptr2b+1             ; $D308
	ldy #$07                    ; $D30A
@loc_D30C:
	lsr tmpd0                   ; $D30C
	bcc @loc_D313               ; $D30E
	jsr AddVelocityPair         ; $D310
@loc_D313:
	asl tmp29                   ; $D313
	rol tmp29+1                 ; $D315
	asl tmp_ptr2b               ; $D317
	rol tmp_ptr2b+1             ; $D319
	dey                         ; $D31B
	bpl @loc_D30C               ; $D31C
	pla                         ; $D31E
	tay                         ; $D31F
	ldx tmpd1                   ; $D320
	rts                         ; $D322

AddVelocityPair:
	lda tmp_ptr25               ; $D323
	clc                         ; $D325
	adc tmp29                   ; $D326
	sta tmp_ptr25               ; $D328
	lda tmp_ptr25+1             ; $D32A
	adc tmp29+1                 ; $D32C
	sta tmp_ptr25+1             ; $D32E
	lda tmp_ptr27               ; $D330
	clc                         ; $D332
	adc tmp_ptr2b               ; $D333
	sta tmp_ptr27               ; $D335
	lda tmp_ptr27+1             ; $D337
	adc tmp_ptr2b+1             ; $D339
	sta tmp_ptr27+1             ; $D33B
	rts                         ; $D33D
ComputeVelocity_Speed4:
	.byte $84, $D1, $0A, $A8, $B9, $E7, $D3, $85, $26, $B9, $E6, $D3, $0A, $26, $26, $0A; $D33E read
	.byte $26, $26, $85, $25, $B9, $27, $D4, $85, $28, $B9, $26, $D4, $0A, $26, $28, $0A; $D34E read
	.byte $26, $28, $85, $27, $A4, $D0, $60                       ; $D35E read
ComputeVelocity_Speed8:
	.byte $84, $D0, $0A, $A8, $B9, $E7, $D3, $85, $26, $B9, $E6, $D3, $0A, $26, $26, $0A; $D365 read
	.byte $26, $26, $0A, $26, $26, $85, $25, $B9, $27, $D4, $85, $28, $B9, $26, $D4, $0A; $D375 read
	.byte $26, $28, $0A, $26, $28, $0A, $26, $28, $85, $27, $A4, $D1, $60; $D385 read

SetObjectVelocityFromAngle:
	lda obj_angle,x             ; $D392

SetObjectVelocity:
	jsr ComputeVelocity         ; $D395
	lda tmp_ptr25               ; $D398
	sta obj_dx_lo,x             ; $D39A
	lda tmp_ptr25+1             ; $D39D
	sta obj_dx,x                ; $D39F
	lda tmp_ptr27               ; $D3A2
	sta obj_dy_lo,x             ; $D3A4
	lda tmp_ptr27+1             ; $D3A7
	sta obj_dy,x                ; $D3A9
	rts                         ; $D3AC

ComputeVelocity_Table:
	stx tmpd0                   ; $D3AD
	asl a                       ; $D3AF
	tax                         ; $D3B0
	lda VelocityTableX_Lo,x     ; $D3B1
	sta tmp_ptr25               ; $D3B4
	lda VelocityTableX_Hi,x     ; $D3B6
	asl tmp_ptr25               ; $D3B9
	rol a                       ; $D3BB
	asl tmp_ptr25               ; $D3BC
	rol a                       ; $D3BE
	asl tmp_ptr25               ; $D3BF
	rol a                       ; $D3C1
	sta pshot_dx,y              ; $D3C2
	lda tmp_ptr25               ; $D3C5
	sta pshot_dx_lo,y           ; $D3C7
	lda VelocityTableY_Lo,x     ; $D3CA
	sta tmp_ptr27               ; $D3CD
	lda VelocityTableY_Hi,x     ; $D3CF
	asl tmp_ptr27               ; $D3D2
	rol a                       ; $D3D4
	asl tmp_ptr27               ; $D3D5
	rol a                       ; $D3D7
	asl tmp_ptr27               ; $D3D8
	rol a                       ; $D3DA
	sta pshot_dy,y              ; $D3DB
	lda tmp_ptr27               ; $D3DE
	sta pshot_dy_lo,y           ; $D3E0
	ldx tmpd0                   ; $D3E3
	rts                         ; $D3E5
VelocityTableX_Lo:  ; 16-bit components, interleaved lo/hi, indexed by direction*2
	.byte $00                                                     ; $D3E6 read
VelocityTableX_Hi:
	.byte $00, $0C, $00, $18, $00, $24, $00, $30, $00, $3E, $00, $4A, $00, $56, $00, $60; $D3E7 read
	.byte $00, $6C, $00, $78, $00, $82, $00, $8E, $00, $98, $00, $A2, $00, $AA, $00, $B4; $D3F7 read
	.byte $00, $BC, $00, $C4, $00, $CC, $00, $D4, $00, $DA, $00, $E0, $00, $E6, $00, $EC; $D407 read
	.byte $00, $F0, $00, $F4, $00, $F8, $00, $FA, $00, $FC, $00, $FE, $00, $FE, $00; $D417 read
VelocityTableY_Lo:
	.byte $00                                                     ; $D426 read
VelocityTableY_Hi:
	.byte $01, $FE, $00, $FE, $00, $FC, $00, $FA, $00, $F8, $00, $F4, $00, $F0, $00, $EC; $D427 read
	.byte $00, $E6, $00, $E0, $00, $DA, $00, $D4, $00, $CC, $00, $C4, $00, $BC, $00, $B4; $D437 read
	.byte $00, $AA, $00, $A2, $00, $98, $00, $8E, $00, $82, $00, $78, $00, $6C, $00, $60; $D447 read
	.byte $00, $56, $00, $4A, $00, $3E, $00, $30, $00, $24, $00, $18, $00, $0C, $00, $00; $D457 read
	.byte $00, $F4, $FF, $E8, $FF, $DC, $FF, $D0, $FF, $C2, $FF, $B6, $FF, $AA, $FF, $A0; $D467 read
	.byte $FF, $94, $FF, $88, $FF, $7E, $FF, $72, $FF, $68, $FF, $5E, $FF, $56, $FF, $4C; $D477 read
	.byte $FF, $44, $FF, $3C, $FF, $34, $FF, $2C, $FF, $26, $FF, $20, $FF, $1A, $FF, $14; $D487 read
	.byte $FF, $10, $FF, $0C, $FF, $08, $FF, $06, $FF, $04, $FF, $02, $FF, $02, $FF, $00; $D497 read
	.byte $FF, $02, $FF, $02, $FF, $04, $FF, $06, $FF, $08, $FF, $0C, $FF, $10, $FF, $14; $D4A7 read
	.byte $FF, $1A, $FF, $20, $FF, $26, $FF, $2C, $FF, $34, $FF, $3C, $FF, $44, $FF, $4C; $D4B7 read
	.byte $FF, $56, $FF, $5E, $FF, $68, $FF, $72, $FF, $7E, $FF, $88, $FF, $94, $FF, $A0; $D4C7 read
	.byte $FF, $AA, $FF, $B6, $FF, $C2, $FF, $D0, $FF, $DC, $FF, $E8, $FF, $F4, $FF, $00; $D4D7 read
	.byte $00, $0C, $00, $18, $00, $24, $00, $30, $00, $3E, $00, $4A, $00, $56, $00, $60; $D4E7 read
	.byte $00, $6C, $00, $78, $00, $82, $00, $8E, $00, $98, $00, $A2, $00, $AA, $00, $B4; $D4F7 read
	.byte $00, $BC, $00, $C4, $00, $CC, $00, $D4, $00, $DA, $00, $E0, $00, $E6, $00, $EC; $D507 read
	.byte $00, $F0, $00, $F4, $00, $F8, $00, $FA, $00, $FC, $00, $FE, $00, $FE, $00; $D517 read
AngleTableX_Lo:
	.byte $00                                                     ; $D526 read
AngleTableX_Hi:
	.byte $00                                                     ; $D527 read
	.byte $80, $01, $00, $03, $80, $04, $00, $06, $C0, $07, $40, $09, $C0, $0A; $D528 unread
	.byte $00, $0C                                                ; $D536 read
	.byte $80, $0D, $00, $0F, $40, $10, $C0, $11, $00, $13, $40, $14, $40, $15; $D538 unread
	.byte $80, $16                                                ; $D546 read
	.byte $80, $17, $80, $18, $80, $19, $80, $1A, $40, $1B, $00, $1C, $C0, $1C; $D548 unread
	.byte $80, $1D                                                ; $D556 read
	.byte $00, $1E, $80, $1E, $00, $1F, $40, $1F, $80, $1F, $C0, $1F, $C0, $1F; $D558 unread
AngleTableY_Lo:
	.byte $00                                                     ; $D566 read
AngleTableY_Hi:
	.byte $20                                                     ; $D567 read
	.byte $C0, $1F, $C0, $1F, $80, $1F, $40, $1F, $00, $1F, $80, $1E, $00, $1E; $D568 unread
	.byte $80, $1D                                                ; $D576 read
	.byte $C0, $1C, $00, $1C, $40, $1B, $80, $1A, $80, $19, $80, $18; $D578 unread
	.byte $80, $17, $80, $16, $40, $15, $40, $14, $00, $13, $C0, $11, $40, $10, $00, $0F; $D584 read
	.byte $80, $0D, $00, $0C, $C0, $0A, $40, $09, $C0, $07, $00, $06, $80, $04, $00, $03; $D594 read
	.byte $80, $01, $00, $00, $80, $FE, $00, $FD, $80, $FB, $00, $FA, $40, $F8, $C0, $F6; $D5A4 read
	.byte $40, $F5, $00, $F4, $80, $F2, $00, $F1, $C0, $EF, $40, $EE; $D5B4 read
	.byte $00, $ED, $C0, $EB                                      ; $D5C0 unread
	.byte $C0, $EA, $80, $E9, $80, $E8, $80, $E7, $80, $E6, $80, $E5, $C0, $E4, $00, $E4; $D5C4 read
	.byte $40, $E3, $80, $E2, $00, $E2, $80, $E1, $00, $E1, $C0, $E0, $80, $E0, $40, $E0; $D5D4 read
	.byte $40, $E0, $00, $E0, $40, $E0, $40, $E0, $80, $E0, $C0, $E0, $00, $E1, $80, $E1; $D5E4 read
	.byte $00, $E2, $80, $E2, $40, $E3, $00, $E4, $C0, $E4, $80, $E5; $D5F4 read
	.byte $80, $E6, $80, $E7, $80, $E8                            ; $D600 unread
	.byte $80, $E9                                                ; $D606 read
	.byte $C0, $EA, $C0, $EB, $00, $ED, $40, $EE, $C0, $EF, $00, $F1, $80, $F2; $D608 unread
	.byte $00, $F4                                                ; $D616 read
	.byte $40, $F5, $C0, $F6, $40, $F8, $00, $FA, $80, $FB, $00, $FD, $80, $FE; $D618 unread
	.byte $00, $00                                                ; $D626 read
	.byte $80, $01, $00, $03, $80, $04, $00, $06, $C0, $07, $40, $09, $C0, $0A; $D628 unread
	.byte $00, $0C                                                ; $D636 read
	.byte $80, $0D, $00, $0F, $40, $10, $C0, $11, $00, $13, $40, $14, $40, $15; $D638 unread
	.byte $80, $16                                                ; $D646 read
	.byte $80, $17, $80, $18, $80, $19, $80, $1A, $40, $1B, $00, $1C, $C0, $1C; $D648 unread
	.byte $80, $1D                                                ; $D656 read
	.byte $00, $1E, $80, $1E, $00, $1F, $40, $1F, $80, $1F, $C0, $1F, $C0, $1F, $00; $D658 unread

UpdateCollisions:  ; alternates player-vs-objects and shots-vs-objects by frame
	lda player_state            ; $D667
	cmp #$04                    ; $D669
	beq @loc_D67B               ; $D66B
	lda frame_tick              ; $D66D
	lsr a                       ; $D66F
	bcc @loc_D675               ; $D670
	jmp @loc_D67C               ; $D672
@loc_D675:
	jsr CollidePlayerWithObjects; $D675
	jsr CollidePlayerWithShots  ; $D678
@loc_D67B:
	rts                         ; $D67B
@loc_D67C:
	ldx #$00                    ; $D67C

CollideShotsWithObjects:
	txa                         ; $D67E
	pha                         ; $D67F
	lda obj_active,x            ; $D680
	bpl CollideShotsWithObjects_Next; $D682
	and #$40                    ; $D684
	bne CollideShotsWithObjects_Next; $D686
	lda obj_hp,x                ; $D688
	beq CollideShotsWithObjects_Next; $D68B
	jsr GetObjectHitbox         ; $D68D
	ldy #$0F                    ; $D690
@loc_D692:
	jsr CheckObjectAgainstList  ; $D692
	dey                         ; $D695
	bpl @loc_D692               ; $D696

CollideShotsWithObjects_Next:
	pla                         ; $D698
	tax                         ; $D699
	inx                         ; $D69A
	cpx #$20                    ; $D69B
	bne CollideShotsWithObjects ; $D69D
	rts                         ; $D69F

CheckObjectAgainstList:
	tya                         ; $D6A0
	pha                         ; $D6A1
	lda a:pshot_active,y        ; $D6A2
	bpl @loc_D6B7               ; $D6A5
	lda pshot_type,y            ; $D6A7
	beq @loc_D6B7               ; $D6AA
	jsr TestOverlap             ; $D6AC
	bcs @loc_D6B7               ; $D6AF
	pla                         ; $D6B1
	pla                         ; $D6B2
	pla                         ; $D6B3
	jmp CollideShotsWithObjects_Next; $D6B4
@loc_D6B7:
	pla                         ; $D6B7
	tay                         ; $D6B8
	rts                         ; $D6B9

TestOverlap:  ; |dx| < w and |dy| < h on half-resolution coordinates
	lda pshot_x,y               ; $D6BA
	lsr a                       ; $D6BD
	sec                         ; $D6BE
	sbc spawn_block_ptr         ; $D6BF
	bpl @loc_D6C8               ; $D6C1
	eor #$FF                    ; $D6C3
	clc                         ; $D6C5
	adc #$01                    ; $D6C6
@loc_D6C8:
	cmp tmp2f                   ; $D6C8
	bcs @loc_D6E3               ; $D6CA
	lda pshot_y,y               ; $D6CC
	lsr a                       ; $D6CF
	sec                         ; $D6D0
	sbc spawn_block_ptr+1       ; $D6D1
	bpl @loc_D6DA               ; $D6D3
	eor #$FF                    ; $D6D5
	clc                         ; $D6D7
	adc #$01                    ; $D6D8
@loc_D6DA:
	cmp tmp34                   ; $D6DA
	bcs @loc_D6E3               ; $D6DC
	jsr DamageObject            ; $D6DE
	clc                         ; $D6E1
	rts                         ; $D6E2
@loc_D6E3:
	sec                         ; $D6E3
	rts                         ; $D6E4

GetObjectHitbox:  ; size from the per-type table at $DD09
	lda obj_x,x                 ; $D6E5
	lsr a                       ; $D6E8
	sta spawn_block_ptr         ; $D6E9
	lda obj_y,x                 ; $D6EB
	lsr a                       ; $D6EE
	sta spawn_block_ptr+1       ; $D6EF
	lda obj_type,x              ; $D6F1
	asl a                       ; $D6F4
	tay                         ; $D6F5
	lda ObjectHitboxW,y         ; $D6F6
	clc                         ; $D6F9
	adc #$04                    ; $D6FA
	sta tmp2f                   ; $D6FC
	lda ObjectHitboxH,y         ; $D6FE
	clc                         ; $D701
	adc #$04                    ; $D702
	sta tmp34                   ; $D704
	rts                         ; $D706

KillAllObjects:
	ldx #$1F                    ; $D707
@loc_D709:
	lda obj_active,x            ; $D709
	bpl @loc_D710               ; $D70B
	jsr RunObjectHitHandler     ; $D70D
@loc_D710:
	dex                         ; $D710
	bpl @loc_D709               ; $D711
	rts                         ; $D713
	.byte $4C, $07, $D7, $A2, $1F, $B5, $B0, $10, $06, $20, $5F, $D7, $CA, $10, $F6, $60; $D714 unread

RemovePlayerShot:
	lda #$00                    ; $D724
	sta pshot_type,y            ; $D726
	sta pshot_frame,y           ; $D729
	rts                         ; $D72C

DamageObject_Done:
	rts                         ; $D72D

DamageObject:  ; subtract a hit point ($0730,x); at zero award points and run the hit handler
	jsr FlagBossHit             ; $D72E
	lda obj_hp,x                ; $D731
	bmi RemovePlayerShot        ; $D734
	cmp #$01                    ; $D736
	bne @loc_D741               ; $D738
	lda a:pshot_active,y        ; $D73A
	and #$40                    ; $D73D
	bne @loc_D744               ; $D73F
@loc_D741:
	jsr RemovePlayerShot        ; $D741
@loc_D744:
	dec obj_hp,x                ; $D744
	bne DamageObject_Done       ; $D747
	jsr AwardPoints             ; $D749
	lda obj_type,x              ; $D74C
	asl a                       ; $D74F
	tay                         ; $D750
	lda ObjectHitTable,y        ; $D751
	sta tmp_ptr25               ; $D754
	lda ObjectHitTable+1,y      ; $D756
	sta tmp_ptr25+1             ; $D759
	jmp (tmp_ptr25)             ; $D75B

RunObjectHitHandler_Done:
	rts                         ; $D75E  ; (not seen executing)

RunObjectHitHandler:  ; jmp through the per-type table at $D923
	lda obj_hp,x                ; $D75F
	bmi RunObjectHitHandler_Done; $D762
	lda obj_type,x              ; $D764
	asl a                       ; $D767
	tay                         ; $D768
	lda ObjectHitTable,y        ; $D769
	sta tmp_ptr25               ; $D76C
	lda ObjectHitTable+1,y      ; $D76E
	sta tmp_ptr25+1             ; $D771
	jmp (tmp_ptr25)             ; $D773
	.byte $60, $60, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $D776 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $D786 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $D796 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $D7A6 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $D7B6 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $D7C6 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $D7D6 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $D7E6 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $A2, $1F, $BD, $71, $06, $10; $D7F6 unread
	.byte $19, $BD, $71, $07, $4A, $E5, $2B, $69, $1C, $C9, $38, $B0, $0D, $BD, $F1, $06; $D806 unread
	.byte $4A, $E5, $2C, $C9, $38, $B0, $03, $9D, $71, $06, $CA, $10, $DF, $60; $D816 unread

CollidePlayerWithObjects:
	lda player_state            ; $D824
	bne @loc_D881               ; $D826
	lda player_x                ; $D828
	lsr a                       ; $D82B
	sta spawn_block_ptr         ; $D82C
	lda player_y                ; $D82E
	lsr a                       ; $D831
	sta spawn_block_ptr+1       ; $D832
	lda #$1F                    ; $D834
	sta tmpd0                   ; $D836
@loc_D838:
	ldx tmpd0                   ; $D838
	lda obj_active,x            ; $D83A
	bpl @loc_D87D               ; $D83C
	lda obj_active,x            ; $D83E
	and #$20                    ; $D840
	bne @loc_D87D               ; $D842
	lda obj_type,x              ; $D844
	asl a                       ; $D847
	tay                         ; $D848
	lda ObjectHitboxW,y         ; $D849
	clc                         ; $D84C
	adc #$02                    ; $D84D
	sta tmp2f                   ; $D84F
	lda obj_x,x                 ; $D851
	lsr a                       ; $D854
	sec                         ; $D855
	sbc spawn_block_ptr         ; $D856
	bpl @loc_D85F               ; $D858
	eor #$FF                    ; $D85A
	clc                         ; $D85C
	adc #$01                    ; $D85D
@loc_D85F:
	cmp tmp2f                   ; $D85F
	bcs @loc_D87D               ; $D861
	lda ObjectHitboxH,y         ; $D863
	clc                         ; $D866
	adc #$02                    ; $D867
	sta tmp34                   ; $D869
	lda obj_y,x                 ; $D86B
	lsr a                       ; $D86E
	sec                         ; $D86F
	sbc spawn_block_ptr+1       ; $D870
	bpl @loc_D879               ; $D872
	eor #$FF                    ; $D874
	clc                         ; $D876
	adc #$01                    ; $D877
@loc_D879:
	cmp tmp34                   ; $D879
	bcc @loc_D882               ; $D87B
@loc_D87D:
	dec tmpd0                   ; $D87D
	bpl @loc_D838               ; $D87F
@loc_D881:
	rts                         ; $D881
@loc_D882:
	lda obj_type,x              ; $D882
	sec                         ; $D885
	sbc #$25                    ; $D886
	bcs PlayerHit_Dispatch      ; $D888
	bit player_flags            ; $D88A
	bvs @loc_D87D               ; $D88C
	lda obj_hp,x                ; $D88E
	beq @loc_D87D               ; $D891
	jmp PlayerHit               ; $D893

PlayerHit:  ; unless invincible: sound $12, flag the player as hit
	bit player_flags            ; $D896
	bvs @loc_D8BC               ; $D898
	lda #$12                    ; $D89A
	sta sound_request           ; $D89C
	ldy #$00                    ; $D89F
@loc_D8A1:
	lda player_flags            ; $D8A1
	ora #$04                    ; $D8A3
	sta player_flags            ; $D8A5
	lda #$01                    ; $D8A7
	sta player_state            ; $D8A9
	lda #$00                    ; $D8AB
	sta player_bank_frame       ; $D8AD
	sta invincible_timer        ; $D8B0
	dey                         ; $D8B3
	bpl @loc_D8A1               ; $D8B4
	lda player_flags            ; $D8B6
	ora #$44                    ; $D8B8
	sta player_flags            ; $D8BA
@loc_D8BC:
	rts                         ; $D8BC

PlayerHit_Dispatch:
	pha                         ; $D8BD
	lda #$10                    ; $D8BE
	sta sound_request           ; $D8C0
	pla                         ; $D8C3
	asl a                       ; $D8C4
	tay                         ; $D8C5
	lda PlayerHitTable,y        ; $D8C6
	sta tmp_ptr25               ; $D8C9
	lda PlayerHitTable+1,y      ; $D8CB
	sta tmp_ptr25+1             ; $D8CE
	jmp (tmp_ptr25)             ; $D8D0
PlayerHitTable:
	.word PlayerHit_Case0, PlayerHit_Case1, PlayerHit_Case2

PlayerHit_Case1:
	lsr obj_active,x            ; $D8D9
	lda lives                   ; $D8DB
	cmp #$06                    ; $D8DE
	bcs @loc_D8E6               ; $D8E0
	inc lives                   ; $D8E2
	rts                         ; $D8E5
@loc_D8E6:
	jmp AwardPoints             ; $D8E6  ; (not seen executing)
	.byte $07, $07, $07, $07, $07, $07, $63, $63                  ; $D8E9 unread

PlayerHit_Case0:
	lsr obj_active,x            ; $D8F1
	lda #$51                    ; $D8F3
	sta obj_points,x            ; $D8F5
	jsr AwardPoints             ; $D8F8
	lda point_items             ; $D8FB
	cmp #$0F                    ; $D8FE
	beq @loc_D905               ; $D900
	inc point_items             ; $D902
@loc_D905:
	rts                         ; $D905

PlayerHit_Case2:
	lsr obj_active,x            ; $D906
	lda #$00                    ; $D908
	sta player_item_flag        ; $D90A
	lda obj_frame,x             ; $D90D
	cmp weapon                  ; $D910
	bne @loc_D920               ; $D912
	lda weapon_level            ; $D914
	cmp #$02                    ; $D916
	bne @loc_D91D               ; $D918
	jmp AwardPoints             ; $D91A  ; (not seen executing)
@loc_D91D:
	inc weapon_level            ; $D91D
	rts                         ; $D91F
@loc_D920:
	sta weapon                  ; $D920
	rts                         ; $D922
ObjectHitTable:  ; 46 entries, by obj_type
	.word ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode
	.word ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjType0D_Hit, ObjType0D_Hit, ObjType0D_Hit
	.word ObjType0D_Hit, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode
	.word ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode
	.word ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode
	.word ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode

ObjType0D_Hit:
	lda #$00                    ; $D97F
	sta boss_active             ; $D981
	lda #$01                    ; $D984
	sta boss_defeated           ; $D986
	lsr obj_active_1d           ; $D989
	lsr obj_active_1e           ; $D98B
	jsr ObjHit_Explode          ; $D98D
	rts                         ; $D990

ObjHit_Explode:  ; most object types: sound $11, turn into an explosion (type $21)
	lda #$11                    ; $D991
	sta sound_request           ; $D993
	lda #$20                    ; $D996
	sta obj_phase,x             ; $D998
	lda frame_tick              ; $D99B
	lsr a                       ; $D99D
	lsr a                       ; $D99E
	and #$01                    ; $D99F
	ora #$8E                    ; $D9A1
	sta obj_active,x            ; $D9A3
	lda #$21                    ; $D9A5
	sta obj_type,x              ; $D9A7
	lda #$00                    ; $D9AA
	sta obj_frame,x             ; $D9AC
	sta obj_hp,x                ; $D9AF
	lda #$06                    ; $D9B2
	sta obj_anim_timer,x        ; $D9B4
	txa                         ; $D9B7
	eor frame_tick              ; $D9B8
	asl a                       ; $D9BA
	asl a                       ; $D9BB
	asl a                       ; $D9BC
	sta obj_work,x              ; $D9BD
	txa                         ; $D9C0
	eor rng_a                   ; $D9C1
	sta obj_angle,x             ; $D9C3
	inc kill_count              ; $D9C6
	bne @loc_D9D8               ; $D9C9
	inc kill_count+1            ; $D9CB
	lda kill_count+1            ; $D9CE
	ldy stage                   ; $D9D1
	and ExplosionDrop,y         ; $D9D3
	beq @loc_D9F8               ; $D9D6
@loc_D9D8:
	lda kill_count              ; $D9D8
	and #$0F                    ; $D9DB
	bne @loc_D9F7               ; $D9DD
	lda kill_count              ; $D9DF
	lsr a                       ; $D9E2
	lsr a                       ; $D9E3
	lsr a                       ; $D9E4
	lsr a                       ; $D9E5
	and #$07                    ; $D9E6
	asl a                       ; $D9E8
	tay                         ; $D9E9
	lda ExplosionTable,y        ; $D9EA
	sta tmp_ptr25               ; $D9ED
	lda ExplosionTable+1,y      ; $D9EF
	sta tmp_ptr25+1             ; $D9F2
	jmp (tmp_ptr25)             ; $D9F4
@loc_D9F7:
	rts                         ; $D9F7
@loc_D9F8:
	jmp DropItem                ; $D9F8
ExplosionTable:
	.word Explosion_Case0, Explosion_Case1, Explosion_Case0, Explosion_Case1, Explosion_Case0, Explosion_Case1, Explosion_Case0, Explosion_Case1
ExplosionDrop:  ; per explosion variant: 1 = may drop an item
	.byte $01                                                     ; $DA0B unread
	.byte $00                                                     ; $DA0C read
	.byte $01                                                     ; $DA0D unread
	.byte $01                                                     ; $DA0E read
	.byte $00, $00, $00, $00                                      ; $DA0F unread

Explosion_Case1:
	jsr FindFreeEnemySlotY      ; $DA13
	bmi @loc_DA26               ; $DA16
	lda #$25                    ; $DA18
	sta obj_type,y              ; $DA1A
	lda #$00                    ; $DA1D
	sta obj_frame,y             ; $DA1F
	lda #$02                    ; $DA22
	bpl InitItemCapsule         ; $DA24
@loc_DA26:
	dec kill_count              ; $DA26
	rts                         ; $DA29

DropItem:  ; spawns an item capsule (type $26) where the enemy died
	jsr FindFreeEnemySlotY      ; $DA2A
	bmi @loc_DA42               ; $DA2D
	lda #$26                    ; $DA2F
	sta obj_type,y              ; $DA31
	lda #$00                    ; $DA34
	sta obj_frame,y             ; $DA36
	lda #$23                    ; $DA39
	sta obj_points,y            ; $DA3B
	lda #$02                    ; $DA3E
	bpl InitItemCapsule         ; $DA40
@loc_DA42:
	rts                         ; $DA42  ; (not seen executing)

InitItemCapsule:
	sta tmpd0                   ; $DA43
	lda play_active             ; $DA45
	beq @loc_DA80               ; $DA48
	lda #$88                    ; $DA4A
	ora tmpd0                   ; $DA4C
	sta a:obj_active,y          ; $DA4E
	lda #$60                    ; $DA51
	sta obj_dy_lo,y             ; $DA53
	lda #$00                    ; $DA56
	sta obj_dx_lo,y             ; $DA58
	sta obj_dx,y                ; $DA5B
	sta obj_dy,y                ; $DA5E
	sta obj_anim_timer,y        ; $DA61
	sta obj_hp,y                ; $DA64
	lda obj_y,x                 ; $DA67
	sta obj_y,y                 ; $DA6A
	lda obj_x,x                 ; $DA6D
	sta obj_x,y                 ; $DA70
	bmi @loc_DA7A               ; $DA73
	clc                         ; $DA75
	adc #$18                    ; $DA76
	bne @loc_DA7D               ; $DA78
@loc_DA7A:
	sec                         ; $DA7A
	sbc #$18                    ; $DA7B
@loc_DA7D:
	sta obj_work,y              ; $DA7D
@loc_DA80:
	rts                         ; $DA80

Explosion_Case0:
	jsr FindFreeEnemySlotY      ; $DA81
	bmi @loc_DA99               ; $DA84
	lda #$27                    ; $DA86
	sta obj_type,y              ; $DA88
	lda weapon                  ; $DA8B
	sta obj_frame,y             ; $DA8D
	lda #$14                    ; $DA90
	sta obj_points,y            ; $DA92
	lda #$02                    ; $DA95
	bpl InitItemCapsule         ; $DA97
@loc_DA99:
	rts                         ; $DA99  ; (not seen executing)

FindFreeEnemySlotY:
	ldy free_obj_search         ; $DA9A
	bmi @loc_DAA8               ; $DA9C
@loc_DA9E:
	lda a:obj_active,y          ; $DA9E
	bpl @loc_DAA6               ; $DAA1
	dey                         ; $DAA3
	bpl @loc_DA9E               ; $DAA4
@loc_DAA6:
	sty free_obj_search         ; $DAA6
@loc_DAA8:
	rts                         ; $DAA8

FlagBossHit:  ; when a boss is up, start palette flash effect 3
	lda boss_active             ; $DAA9
	beq @loc_DAB3               ; $DAAC
	lda #$03                    ; $DAAE
	sta palette_effect          ; $DAB0
@loc_DAB3:
	rts                         ; $DAB3

AwardPoints:  ; score value from the object's $0750 nibbles
	lda obj_points,x            ; $DAB4
	and #$0F                    ; $DAB7
	sta tmp_ptr25               ; $DAB9
	lda obj_points,x            ; $DABB
	lsr a                       ; $DABE
	lsr a                       ; $DABF
	lsr a                       ; $DAC0
	lsr a                       ; $DAC1
	sta tmp_ptr25+1             ; $DAC2
	txa                         ; $DAC4
	pha                         ; $DAC5
	lda cur_player              ; $DAC6
	cmp #$01                    ; $DAC9
	beq @loc_DAD3               ; $DACB
	jsr AddScoreDigits          ; $DACD
	pla                         ; $DAD0
	tax                         ; $DAD1
	rts                         ; $DAD2
@loc_DAD3:
	ldx tmp_ptr25               ; $DAD3  ; (not seen executing)
	lda tmp_ptr25+1             ; $DAD5  ; (not seen executing)
@loc_DAD7:
	clc                         ; $DAD7  ; (not seen executing)
	adc score_p2_tens,x         ; $DAD8  ; (not seen executing)
	sta score_p2_tens,x         ; $DADB  ; (not seen executing)
	cmp #$0A                    ; $DADE  ; (not seen executing)
	bcc @loc_DAF6               ; $DAE0  ; (not seen executing)
	sbc #$0A                    ; $DAE2  ; (not seen executing)
	sta score_p2_tens,x         ; $DAE4  ; (not seen executing)
	lda #$01                    ; $DAE7  ; (not seen executing)
	inx                         ; $DAE9  ; (not seen executing)
	cpx #$07                    ; $DAEA  ; (not seen executing)
	bne @loc_DAD7               ; $DAEC  ; (not seen executing)
	lda #$09                    ; $DAEE  ; (not seen executing)
@loc_DAF0:
	sta score_p2,x              ; $DAF0  ; (not seen executing)
	dex                         ; $DAF3  ; (not seen executing)
	bne @loc_DAF0               ; $DAF4  ; (not seen executing)
@loc_DAF6:
	pla                         ; $DAF6  ; (not seen executing)
	tax                         ; $DAF7  ; (not seen executing)
	rts                         ; $DAF8  ; (not seen executing)

AddScoreDigits:  ; BCD-style add into the 7 score digits, with carry
	ldx tmp_ptr25               ; $DAF9
	lda tmp_ptr25+1             ; $DAFB
@loc_DAFD:
	clc                         ; $DAFD
	adc score_p1_tens,x         ; $DAFE
	sta score_p1_tens,x         ; $DB01
	cmp #$0A                    ; $DB04
	bcc @loc_DB1C               ; $DB06
	sbc #$0A                    ; $DB08
	sta score_p1_tens,x         ; $DB0A
	lda #$01                    ; $DB0D
	inx                         ; $DB0F
	cpx #$07                    ; $DB10
	bne @loc_DAFD               ; $DB12
	lda #$09                    ; $DB14  ; (not seen executing)
@loc_DB16:
	sta score_p1,x              ; $DB16  ; (not seen executing)
	dex                         ; $DB19  ; (not seen executing)
	bne @loc_DB16               ; $DB1A  ; (not seen executing)
@loc_DB1C:
	rts                         ; $DB1C

CollidePlayerWithShots:
	lda player_flags            ; $DB1D
	bmi @loc_DB22               ; $DB1F
	rts                         ; $DB21
@loc_DB22:
	lda player_x,x              ; $DB22
	sta spawn_block_ptr         ; $DB25
	lda player_y,x              ; $DB27
	sta spawn_block_ptr+1       ; $DB2A
	lda #$08                    ; $DB2C
	sta tmp2f                   ; $DB2E
	lda #$08                    ; $DB30
	sta tmp34                   ; $DB32
	ldy #$1F                    ; $DB34
@loc_DB36:
	lda eshot_active,y          ; $DB36
	bpl @loc_DB80               ; $DB39
	txa                         ; $DB3B
	pha                         ; $DB3C
	ldx eshot_type,y            ; $DB3D
	lda EnemyShotHitboxW,x      ; $DB40
	clc                         ; $DB43
	adc tmp2f                   ; $DB44
	sta tmp_ptr25               ; $DB46
	lda EnemyShotHitboxH,x      ; $DB48
	clc                         ; $DB4B
	adc tmp34                   ; $DB4C
	sta tmp_ptr25+1             ; $DB4E
	pla                         ; $DB50
	tax                         ; $DB51
	lda eshot_x,y               ; $DB52
	sec                         ; $DB55
	sbc spawn_block_ptr         ; $DB56
	bpl @loc_DB5F               ; $DB58
	eor #$FF                    ; $DB5A
	clc                         ; $DB5C
	adc #$01                    ; $DB5D
@loc_DB5F:
	cmp tmp_ptr25               ; $DB5F
	bcs @loc_DB80               ; $DB61
	lda eshot_y,y               ; $DB63
	sec                         ; $DB66
	sbc spawn_block_ptr+1       ; $DB67
	bpl @loc_DB70               ; $DB69
	eor #$FF                    ; $DB6B
	clc                         ; $DB6D
	adc #$01                    ; $DB6E
@loc_DB70:
	cmp tmp_ptr25+1             ; $DB70
	bcs @loc_DB80               ; $DB72
	lda eshot_active,y          ; $DB74
	asl a                       ; $DB77
	bmi @loc_DB80               ; $DB78
	sta eshot_active,y          ; $DB7A
	jsr PlayerHit               ; $DB7D
@loc_DB80:
	dey                         ; $DB80
	bpl @loc_DB36               ; $DB81
	rts                         ; $DB83
	.byte $4C, $96, $D8                                           ; $DB84 unread
EnemyShotHitboxW:  ; by eshot_type
	.byte $04                                                     ; $DB87 read
	.byte $04, $04                                                ; $DB88 unread
	.byte $04                                                     ; $DB8A read
	.byte $08, $08, $04, $04, $04                                 ; $DB8B unread
EnemyShotHitboxH:
	.byte $04                                                     ; $DB90 read
	.byte $04, $08                                                ; $DB91 unread
	.byte $08                                                     ; $DB93 read
	.byte $08, $08, $04, $04, $04                                 ; $DB94 unread

NMI_Handler:
	php                         ; $DB99
	pha                         ; $DB9A
	txa                         ; $DB9B
	pha                         ; $DB9C
	tya                         ; $DB9D
	pha                         ; $DB9E
	lda timer_latch_shadow      ; $DB9F
	sta UM_TIMERLATCH           ; $DBA2
	lda timer_ctrl_shadow       ; $DBA5
	sta UM_TIMERCTRL            ; $DBA8
	lda PPUSTATUS               ; $DBAB
	lda #$01                    ; $DBAE
	sta UM_PPUMODE              ; $DBB0
	lda ppuctrl_shadow          ; $DBB3
	and #$7F                    ; $DBB5
	sta PPUCTRL                 ; $DBB7
	lda nmi_flags               ; $DBBA
	bpl @loc_DBD8               ; $DBBD
	jsr NMI_StartQueuedDMA      ; $DBBF
	jsr NMI_UploadRow           ; $DBC2
	jsr UploadPalette           ; $DBC5
	jsr UpdateStatusBar         ; $DBC8
	lda #$02                    ; $DBCB
	sta OAMDMA                  ; $DBCD
	lda nmi_flags               ; $DBD0
	and #$7F                    ; $DBD3
	sta nmi_flags               ; $DBD5
@loc_DBD8:
	lda ppuctrl_shadow          ; $DBD8
	and #$A0                    ; $DBDA
	sta PPUCTRL                 ; $DBDC
	lda scroll_x                ; $DBDF
	sta PPUSCROLL               ; $DBE1
	lda scroll_y                ; $DBE4
	sta PPUSCROLL               ; $DBE6
	lda #$1E                    ; $DBE9
	sta PPUMASK                 ; $DBEB
	jsr CallSoundDriver         ; $DBEE
	inc frame_counter           ; $DBF1
	pla                         ; $DBF4
	tay                         ; $DBF5
	pla                         ; $DBF6
	tax                         ; $DBF7
	pla                         ; $DBF8
	plp                         ; $DBF9
	rti                         ; $DBFA

NMI_StartQueuedDMA:
	lda dma_queued              ; $DBFB
	cmp #$01                    ; $DBFE
	beq @loc_DC03               ; $DC00
	rts                         ; $DC02
@loc_DC03:
	lda #$00                    ; $DC03
	sta dma_queued              ; $DC05
	lda dma_bank                ; $DC08
	lsr a                       ; $DC0A
	lsr a                       ; $DC0B
	pha                         ; $DC0C
	lda prg_base                ; $DC0D
	lsr a                       ; $DC10
	lsr a                       ; $DC11
	lsr a                       ; $DC12
	sta dma_page_tmp            ; $DC13
	pla                         ; $DC15
	clc                         ; $DC16
	adc dma_page_tmp            ; $DC17
	sta UM_DMAPAGE              ; $DC19
	lda #$C0                    ; $DC1C
	sta UM_DMACTRL              ; $DC1E
	rts                         ; $DC21

RunStageTimer:
	lda stage                   ; $DC22
	asl a                       ; $DC24
	tay                         ; $DC25
	lda StageTimerTable,y       ; $DC26
	sta tmp_ptr12               ; $DC29
	lda StageTimerTable+1,y     ; $DC2B
	sta tmp_ptr12+1             ; $DC2E
	jsr JumpVia12               ; $DC30
	rts                         ; $DC33
StageTimerTable:
	.word StageTimer0, StageTimer0, StageTimer0, StageTimer0

StageTimer0:
	lda frame_tick              ; $DC3C
	and #$0F                    ; $DC3E
	beq @loc_DC43               ; $DC40
	rts                         ; $DC42
@loc_DC43:
	ldy #$00                    ; $DC43
	ldx palette_buf_03,y        ; $DC45
	lda palette_buf_02,y        ; $DC48
	sta palette_buf_03,y        ; $DC4B
	txa                         ; $DC4E
	sta palette_buf_02,y        ; $DC4F
	rts                         ; $DC52

UploadPalette:  ; DMA $0340-$037F -> UM_PALETTE
	lda #$40                    ; $DC53
	sta UM_DMASRC_LO            ; $DC55
	lda #$03                    ; $DC58
	sta UM_DMASRC_HI            ; $DC5A
	lda #$40                    ; $DC5D
	sta UM_DMADST_LO            ; $DC5F
	lda #$20                    ; $DC62
	sta UM_DMADST_HI            ; $DC64
	lda #$3F                    ; $DC67
	sta UM_DMALEN_LO            ; $DC69
	lda #$00                    ; $DC6C
	sta UM_DMALEN_HI            ; $DC6E
	lda #$E0                    ; $DC71
	sta UM_DMACTRL              ; $DC73
	rts                         ; $DC76

StageTimer0_Done:
	rts                         ; $DC77

Unref_DC78:  ; never referenced: compares stage with 6, mixes rng_a into an index
	lda stage                   ; $DC78  ; (not seen executing)
	cmp #$06                    ; $DC7A  ; (not seen executing)
	bne @loc_DC88               ; $DC7C  ; (not seen executing)
	txa                         ; $DC7E  ; (not seen executing)
	asl a                       ; $DC7F  ; (not seen executing)
	asl a                       ; $DC80  ; (not seen executing)
	asl a                       ; $DC81  ; (not seen executing)
	eor rng_a                   ; $DC82  ; (not seen executing)
	ldy #$04                    ; $DC84  ; (not seen executing)
	bne Unref_DC78_Tail         ; $DC86  ; (not seen executing)
@loc_DC88:
	rts                         ; $DC88  ; (not seen executing)

FireAimedShot:  ; enemy fires at the player using ComputeVelocity
	ldy #$03                    ; $DC89
	lda obj_angle,x             ; $DC8B

Unref_DC78_Tail:
	jsr ComputeVelocity         ; $DC8E
	tya                         ; $DC91
	pha                         ; $DC92
	lda obj_y,x                 ; $DC93
	cmp #$CE                    ; $DC96
	bcs @loc_DCA5               ; $DC98
	jsr FindFreeShotSlot        ; $DC9A
	bmi @loc_DCA5               ; $DC9D
	jsr SetShotVelocity         ; $DC9F
	jsr SetShotPositionFromObject; $DCA2
@loc_DCA5:
	pla                         ; $DCA5
	tay                         ; $DCA6
	rts                         ; $DCA7

FindFreeShotSlot:
	ldy free_eshot_search       ; $DCA8
	bmi @loc_DCB6               ; $DCAA
@loc_DCAC:
	lda eshot_active,y          ; $DCAC
	bpl @loc_DCB4               ; $DCAF
	dey                         ; $DCB1
	bpl @loc_DCAC               ; $DCB2
@loc_DCB4:
	sty free_eshot_search       ; $DCB4
@loc_DCB6:
	rts                         ; $DCB6

ListFreeShotSlots:
	ldy free_eshot_search       ; $DCB7
	bmi @loc_DCD0               ; $DCB9
	sta tmpd0                   ; $DCBB
@loc_DCBD:
	lda eshot_active,y          ; $DCBD
	bmi @loc_DCCD               ; $DCC0
	tya                         ; $DCC2
	ldy tmpd0                   ; $DCC3
	sta free_slot_list,y        ; $DCC5
	tay                         ; $DCC8
	dec tmpd0                   ; $DCC9
	beq @loc_DCD0               ; $DCCB
@loc_DCCD:
	dey                         ; $DCCD
	bpl @loc_DCBD               ; $DCCE
@loc_DCD0:
	rts                         ; $DCD0

SetShotVelocity:
	lda tmp_ptr25               ; $DCD1
	sta eshot_dx_lo,y           ; $DCD3
	lda tmp_ptr25+1             ; $DCD6
	sta eshot_dx,y              ; $DCD8
	lda tmp_ptr27               ; $DCDB
	sta eshot_dy_lo,y           ; $DCDD
	lda tmp_ptr27+1             ; $DCE0
	sta eshot_dy,y              ; $DCE2
	rts                         ; $DCE5

SetShotPositionFromObject:
	lda obj_x,x                 ; $DCE6
	sta eshot_x,y               ; $DCE9
	lda obj_y,x                 ; $DCEC
	sta eshot_y,y               ; $DCEF

InitShot:
	lda #$8E                    ; $DCF2
	sta eshot_active,y          ; $DCF4
	lda #$00                    ; $DCF7
	sta eshot_type,y            ; $DCF9
	sta eshot_frame,y           ; $DCFC
	sta eshot_x_frac,y          ; $DCFF
	sta eshot_y_frac,y          ; $DD02
	sta eshot_timer,y           ; $DD05
	rts                         ; $DD08
ObjectHitboxW:  ; by obj_type
	.byte $08                                                     ; $DD09 read
ObjectHitboxH:
	.byte $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $10, $08, $08, $08, $08; $DD0A read
	.byte $08, $08, $08, $08, $08, $08                            ; $DD19 unread
	.byte $0C, $0C, $0C, $08, $08, $08, $08, $08, $08, $08, $08, $08; $DD1F read
	.byte $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08; $DD2B unread
	.byte $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08; $DD3B unread
	.byte $08, $08                                                ; $DD4B read
	.byte $08, $08, $08, $08, $08, $08                            ; $DD4D unread
	.byte $08, $08, $08, $08, $08, $08                            ; $DD53 read
	.byte $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08; $DD59 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DD69 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DD79 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DD89 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DD99 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DDA9 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DDB9 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DDC9 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DDD9 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DDE9 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DDF9 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DE09 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DE19 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DE29 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DE39 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DE49 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DE59 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DE69 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DE79 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DE89 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DE99 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DEA9 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DEB9 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DEC9 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DED9 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DEE9 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DEF9 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DF09 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DF19 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DF29 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DF39 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DF49 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DF59 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DF69 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DF79 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DF89 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DF99 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DFA9 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DFB9 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DFC9 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DFD9 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DFE9 unread
	.byte $00, $00, $00, $00, $00, $00, $00                       ; $DFF9 unread

; ROM chunk $06  file offset $06010-$0700F  mapped at $E000-$EFFF
; fixed engine bank (4K slot $E000 is never switched)
; coverage: 2642 code bytes (2588 seen executing), 319 data bytes read, 947 gfx, 191 never touched


UpdateStatusBar:  ; alternates the score line and the lives line each frame
	lda frame_tick              ; $E000
	and #$01                    ; $E002
	beq @loc_E00A               ; $E004
	jsr UploadScoreLine         ; $E006
	rts                         ; $E009
@loc_E00A:
	jsr UploadLivesLine         ; $E00A
	rts                         ; $E00D

RunDMADescriptor:
	ldy #$00                    ; $E00E
	lda (ptr16),y               ; $E010
	lsr a                       ; $E012
	lsr a                       ; $E013
	nop                         ; $E014
	nop                         ; $E015
	nop                         ; $E016
	iny                         ; $E017
	lda (ptr16),y               ; $E018
	sta UM_DMASRC_LO            ; $E01A
	iny                         ; $E01D
	lda (ptr16),y               ; $E01E
	sta UM_DMASRC_HI            ; $E020
	iny                         ; $E023
	lda (ptr16),y               ; $E024
	sta UM_DMADST_LO            ; $E026
	iny                         ; $E029
	lda (ptr16),y               ; $E02A
	sta UM_DMADST_HI            ; $E02C
	iny                         ; $E02F
	lda (ptr16),y               ; $E030
	sta UM_DMALEN_LO            ; $E032
	iny                         ; $E035
	lda (ptr16),y               ; $E036
	sta UM_DMALEN_HI            ; $E038
	lda #$C0                    ; $E03B
	sta UM_DMACTRL              ; $E03D
	rts                         ; $E040

UploadScoreLine:
	lda #$10                    ; $E041
	sta ptr16                   ; $E043
	lda #$13                    ; $E045
	sta ptr16+1                 ; $E047
	jsr RunDMADescriptor        ; $E049
	rts                         ; $E04C

BuildStatusBar:
	jsr BuildScore              ; $E04D
	jsr BuildPlayerLabel        ; $E050
	rts                         ; $E053

BuildScore:
	lda cur_player              ; $E054
	cmp #$01                    ; $E057
	beq @loc_E05F               ; $E059
	jsr BuildScoreP1            ; $E05B
	rts                         ; $E05E
@loc_E05F:
	jsr BuildScoreP2            ; $E05F
	rts                         ; $E062

BuildScoreP1:
	ldx #$00                    ; $E063
@loc_E065:
	txa                         ; $E065
	pha                         ; $E066
	lda score_p1,x              ; $E067
	asl a                       ; $E06A
	tay                         ; $E06B
	jsr DigitToTiles            ; $E06C
	pla                         ; $E06F
	tax                         ; $E070
	inx                         ; $E071
	cpx #$08                    ; $E072
	bne @loc_E065               ; $E074
	jsr RenderScoreDigits       ; $E076
	lda #$44                    ; $E079
	sta score_dma_dst_lo        ; $E07B
	lda #$10                    ; $E07E
	sta score_dma_dst_hi        ; $E080
	jsr InitScoreDMADescriptor  ; $E083
	rts                         ; $E086

BuildScoreP2:  ; (two-player only)
	ldx #$00                    ; $E087
@loc_E089:
	txa                         ; $E089
	pha                         ; $E08A
	lda score_p2,x              ; $E08B
	asl a                       ; $E08E
	tay                         ; $E08F
	jsr DigitToTiles            ; $E090
	pla                         ; $E093
	tax                         ; $E094
	inx                         ; $E095
	cpx #$08                    ; $E096
	bne @loc_E089               ; $E098
	jsr RenderScoreDigits       ; $E09A
	lda #$68                    ; $E09D
	sta score_dma_dst_lo        ; $E09F
	lda #$10                    ; $E0A2
	sta score_dma_dst_hi        ; $E0A4

InitScoreDMADescriptor:
	lda #$00                    ; $E0A7
	sta score_dma_mode          ; $E0A9
	lda #$00                    ; $E0AC
	sta score_dma_src_lo        ; $E0AE
	lda #$13                    ; $E0B1
	sta score_dma_src_hi        ; $E0B3
	lda #$0F                    ; $E0B6
	sta score_dma_len_lo        ; $E0B8
	lda #$00                    ; $E0BB
	sta score_dma_len_hi        ; $E0BD
	lda #$FF                    ; $E0C0
	sta score_dma_end           ; $E0C2
	rts                         ; $E0C5

RenderScoreDigits:
	ldx #$00                    ; $E0C6
	ldy #$07                    ; $E0C8
@loc_E0CA:
	txa                         ; $E0CA
	pha                         ; $E0CB
	tya                         ; $E0CC
	pha                         ; $E0CD
	txa                         ; $E0CE
	asl a                       ; $E0CF
	tax                         ; $E0D0
	lda score_tiles,x           ; $E0D1
	sta tmp_ptr25               ; $E0D4
	lda score_tiles+1,x         ; $E0D6
	sta tmp_ptr25+1             ; $E0D9
	tya                         ; $E0DB
	asl a                       ; $E0DC
	tay                         ; $E0DD
	lda score_tiles,y           ; $E0DE
	sta score_tiles,x           ; $E0E1
	lda score_tiles+1,y         ; $E0E4
	sta score_tiles+1,x         ; $E0E7
	lda tmp_ptr25               ; $E0EA
	sta score_tiles,y           ; $E0EC
	lda tmp_ptr25+1             ; $E0EF
	sta score_tiles+1,y         ; $E0F1
	pla                         ; $E0F4
	tay                         ; $E0F5
	dey                         ; $E0F6
	pla                         ; $E0F7
	tax                         ; $E0F8
	inx                         ; $E0F9
	cpx #$04                    ; $E0FA
	bne @loc_E0CA               ; $E0FC
	rts                         ; $E0FE

DigitToTiles:
	lda DigitTiles,y            ; $E0FF
	sta tmp_ptr25               ; $E102
	lda DigitTiles_Attr,y       ; $E104
	sta tmp_ptr25+1             ; $E107
	txa                         ; $E109
	asl a                       ; $E10A
	tax                         ; $E10B
	lda tmp_ptr25               ; $E10C
	sta score_tiles,x           ; $E10E
	lda tmp_ptr25+1             ; $E111
	sta score_tiles+1,x         ; $E113
	rts                         ; $E116
DigitTiles:  ; per digit: tile / attribute pair
	.byte $05                                                     ; $E117 read
DigitTiles_Attr:
	.byte $A9, $06, $A9, $07, $A9, $08, $A9, $09, $A9, $0A, $A9, $0B, $A9, $0C, $A9, $0D; $E118 read
	.byte $A9, $0E, $A9                                           ; $E128 read

UpdateLivesDisplay:  ; builds the lives icons in $1100 for the status bar DMA
	lda lives                   ; $E12B
	bpl @loc_E134               ; $E12E
	jsr ClearLivesDisplay       ; $E130
	rts                         ; $E133
@loc_E134:
	lda lives                   ; $E134
	bne @loc_E13D               ; $E137
	jsr ClearLivesDisplay       ; $E139
	rts                         ; $E13C
@loc_E13D:
	ldx #$00                    ; $E13D
	sta lives_line,x            ; $E13F
	ldy #$00                    ; $E142
@loc_E144:
	inx                         ; $E144
	lda #$03                    ; $E145
	sta lives_line,x            ; $E147
	inx                         ; $E14A
	lda #$A9                    ; $E14B
	sta lives_line,x            ; $E14D
	iny                         ; $E150
	cpy lives                   ; $E151
	bne @loc_E144               ; $E154
@loc_E156:
	cpy #$06                    ; $E156
	beq @loc_E16A               ; $E158
	inx                         ; $E15A
	lda #$00                    ; $E15B
	sta lives_line,x            ; $E15D
	inx                         ; $E160
	lda #$09                    ; $E161
	sta lives_line,x            ; $E163
	iny                         ; $E166
	jmp @loc_E156               ; $E167
@loc_E16A:
	rts                         ; $E16A

ClearLivesDisplay:
	ldy #$00                    ; $E16B
	ldx #$00                    ; $E16D
@loc_E16F:
	inx                         ; $E16F
	lda #$00                    ; $E170
	sta lives_line,x            ; $E172
	inx                         ; $E175
	lda #$09                    ; $E176
	sta lives_line,x            ; $E178
	iny                         ; $E17B
	cpy #$06                    ; $E17C
	bne @loc_E16F               ; $E17E
	rts                         ; $E180
	.byte $03, $A9                                                ; $E181 unread

UploadLivesLine:
	lda #$20                    ; $E183
	sta ptr16                   ; $E185
	lda #$11                    ; $E187
	sta ptr16+1                 ; $E189
	jsr RunDMADescriptor        ; $E18B
	rts                         ; $E18E

BuildPlayerLabel:  ; "1P" / "2P"
	jsr UpdateLivesDisplay      ; $E18F
	lda cur_player              ; $E192
	cmp #$01                    ; $E195
	bne @loc_E19D               ; $E197
	jsr BuildPlayer2Label       ; $E199
	rts                         ; $E19C
@loc_E19D:
	lda #$00                    ; $E19D
	sta lives_dma_mode          ; $E19F
	lda #$01                    ; $E1A2
	sta lives_dma_src_lo        ; $E1A4
	lda #$11                    ; $E1A7
	sta lives_dma_src_hi        ; $E1A9
	lda #$0A                    ; $E1AC
	sta lives_dma_dst_lo        ; $E1AE
	lda #$10                    ; $E1B1
	sta lives_dma_dst_hi        ; $E1B3
	lda #$0C                    ; $E1B6
	sta lives_dma_len_lo        ; $E1B8
	lda #$00                    ; $E1BB
	sta lives_dma_len_hi        ; $E1BD
	lda #$FF                    ; $E1C0
	sta lives_dma_end           ; $E1C2
	rts                         ; $E1C5

BuildPlayer2Label:
	lda #$00                    ; $E1C6
	sta lives_dma_mode          ; $E1C8
	lda #$01                    ; $E1CB
	sta lives_dma_src_lo        ; $E1CD
	lda #$11                    ; $E1D0
	sta lives_dma_src_hi        ; $E1D2
	lda #$2E                    ; $E1D5
	sta lives_dma_dst_lo        ; $E1D7
	lda #$10                    ; $E1DA
	sta lives_dma_dst_hi        ; $E1DC
	lda #$0C                    ; $E1DF
	sta lives_dma_len_lo        ; $E1E1
	lda #$00                    ; $E1E4
	sta lives_dma_len_hi        ; $E1E6
	lda #$FF                    ; $E1E9
	sta lives_dma_end           ; $E1EB
	rts                         ; $E1EE

LoadHUDGfx:
	jsr LoadHUDGfxFor1Or2P      ; $E1EF
	rts                         ; $E1F2

LoadGameGfx:
	lda #$AC                    ; $E1F3
	sta ptr16                   ; $E1F5
	lda #$E4                    ; $E1F7
	sta ptr16+1                 ; $E1F9
	jsr RunDMAList              ; $E1FB
	rts                         ; $E1FE

LoadHUDGfxFor1Or2P:
	lda two_player              ; $E1FF
	bne @loc_E210               ; $E202
	lda #$5C                    ; $E204
	sta ptr16                   ; $E206
	lda #$E3                    ; $E208
	sta ptr16+1                 ; $E20A
	jsr RunDMAList              ; $E20C
	rts                         ; $E20F
@loc_E210:
	lda #$A4                    ; $E210
	sta ptr16                   ; $E212
	lda #$E4                    ; $E214
	sta ptr16+1                 ; $E216
	jsr RunDMAList              ; $E218
	rts                         ; $E21B
	.incbin "gfx/bank_06.bin", $021C, $0140          ; $E21C-$E35B gfx
	.byte $00, $1C, $E2, $00, $10, $40, $01, $FF                  ; $E35C read dmalist
	.incbin "gfx/bank_06.bin", $0364, $0140          ; $E364-$E4A3 gfx
	.byte $00, $64, $E3, $00, $10, $40, $01, $FF, $09, $71, $9A, $00, $90, $F0, $00, $FF; $E4A4 read dmalist

Reset:
	cld                         ; $E4B4
	sei                         ; $E4B5
	ldx #$FF                    ; $E4B6
	txs                         ; $E4B8
	lda #$00                    ; $E4B9
	sta PPUCTRL                 ; $E4BB
	sta PPUMASK                 ; $E4BE
	sta PPUSCROLL               ; $E4C1
	sta PPUSCROLL               ; $E4C4
	sta UM_PPUMODE              ; $E4C7
	sta JOY1                    ; $E4CA
	sta UM_TIMERCTRL            ; $E4CD
	ldx #$02                    ; $E4D0
@loc_E4D2:
	lda PPUSTATUS               ; $E4D2
	bpl @loc_E4D2               ; $E4D5
@loc_E4D7:
	lda PPUSTATUS               ; $E4D7
	bmi @loc_E4D7               ; $E4DA
	dex                         ; $E4DC
	bne @loc_E4D2               ; $E4DD
	lda #$65                    ; $E4DF
	sta UM_UNLOCK               ; $E4E1
	lda #$76                    ; $E4E4
	sta UM_UNLOCK               ; $E4E6
	lda #$80                    ; $E4E9
	sta UM_KBD                  ; $E4EB
	lda #$01                    ; $E4EE
	sta UM_PPUMODE              ; $E4F0
	ldx #$00                    ; $E4F3
@loc_E4F5:
	lda #$0F                    ; $E4F5
	sta UM_PALETTE,x            ; $E4F7
	inx                         ; $E4FA
	cpx #$40                    ; $E4FB
	bne @loc_E4F5               ; $E4FD
	lda #$1E                    ; $E4FF
	sta PPUMASK                 ; $E501
	ldx #$00                    ; $E504
	lda #$00                    ; $E506
@loc_E508:
	sta stage_map_ptr,x         ; $E508
	sta ram_page_01,x           ; $E50A
	sta oam_buf,x               ; $E50D
	sta palette_src,x           ; $E510
	sta fill_x,x                ; $E513
	sta pshot_type,x            ; $E516
	sta ram_page_06,x           ; $E519
	sta ram_page_07,x           ; $E51C
	sta ram_page_08,x           ; $E51F
	sta ram_page_09,x           ; $E522
	sta ram_page_0A,x           ; $E525
	sta ram_page_0B,x           ; $E528
	sta ram_page_0C,x           ; $E52B
	sta ram_page_0D,x           ; $E52E
	sta ram_page_0E,x           ; $E531
	sta ram_page_0F,x           ; $E534
	sta ram_page_10,x           ; $E537
	sta lives_line,x            ; $E53A
	sta score_p1,x              ; $E53D
	sta score_tiles,x           ; $E540
	sta ram_page_14,x           ; $E543
	sta ram_page_15,x           ; $E546
	sta ram_page_16,x           ; $E549
	sta ram_page_17,x           ; $E54C
	sta snd_pause_request,x     ; $E54F
	sta ram_page_19,x           ; $E552
	sta ram_page_1A,x           ; $E555
	sta ram_page_1B,x           ; $E558
	sta ram_page_1C,x           ; $E55B
	sta ram_page_1D,x           ; $E55E
	sta ram_page_1E,x           ; $E561
	sta ram_page_1F,x           ; $E564
	inx                         ; $E567
	cpx #$00                    ; $E568
	bne @loc_E508               ; $E56A
	lda UM_PRG0                 ; $E56C
	sta prg_base                ; $E56F
	jsr ClearOAM                ; $E572

TitleLoop:  ; power-on and after each game: title module, then the chosen action
	lda #$00                    ; $E575
	sta PPUCTRL                 ; $E577
	sta cur_player              ; $E57A
	lda #$00                    ; $E57D
	sta module                  ; $E57F
	jsr RunModule               ; $E581
	jsr HandleTitleChoice       ; $E584
	bcs TitleLoop               ; $E587
	jmp GameMain                ; $E589

IRQ_Handler:
	php                         ; $E58C
	pha                         ; $E58D
	txa                         ; $E58E
	pha                         ; $E58F
	tya                         ; $E590
	pha                         ; $E591
	nop                         ; $E592
	nop                         ; $E593
	nop                         ; $E594
	nop                         ; $E595
	nop                         ; $E596
	nop                         ; $E597
	nop                         ; $E598
	nop                         ; $E599
	nop                         ; $E59A
	nop                         ; $E59B
	nop                         ; $E59C
	nop                         ; $E59D
	nop                         ; $E59E
	nop                         ; $E59F
	nop                         ; $E5A0
	nop                         ; $E5A1
	nop                         ; $E5A2
	nop                         ; $E5A3
	lda #$FF                    ; $E5A4
	sta UM_IRQMASK              ; $E5A6
	lda #$0E                    ; $E5A9
	sta PPUMASK                 ; $E5AB
	lda #$00                    ; $E5AE
	sta PPUSCROLL               ; $E5B0
	sta PPUSCROLL               ; $E5B3
	lda #$08                    ; $E5B6
	sta PPUADDR                 ; $E5B8
	lda #$00                    ; $E5BB
	sta PPUADDR                 ; $E5BD
	lda #$00                    ; $E5C0
	sta UM_PPUMODE              ; $E5C2
	lda #$A2                    ; $E5C5
	lda PPUCTRL                 ; $E5C7
	lda #$7F                    ; $E5CA
	sta UM_IRQMASK              ; $E5CC
	pla                         ; $E5CF
	tay                         ; $E5D0
	pla                         ; $E5D1
	tax                         ; $E5D2
	pla                         ; $E5D3
	plp                         ; $E5D4
	rti                         ; $E5D5

CallSoundDriver:  ; page in bank 1 (sound), jsr $8CB5, restore bank
	lda cur_bank                ; $E5D6
	pha                         ; $E5D8
	lda #$01                    ; $E5D9
	jsr SetPrgBank              ; $E5DB
	jsr $8CB5                   ; $E5DE
	pla                         ; $E5E1
	sta cur_bank                ; $E5E2
	jsr SetPrgBank              ; $E5E4
	rts                         ; $E5E7
	.byte $A9, $00, $8D, $06, $20, $A9, $00, $8D, $06, $20, $A2, $00, $A0, $00, $A9, $00; $E5E8 unread
	.byte $8D, $07, $20, $C8, $D0, $F8, $E8, $D0, $F5, $60        ; $E5F8 unread
	lda dummy_read_1002         ; $E602
	lda #$02                    ; $E605
	sta fade_delay              ; $E607
	lda #$00                    ; $E60A
	sta PPUSCROLL               ; $E60C
	sta PPUSCROLL               ; $E60F
	lda #$20                    ; $E612
	sta PPUCTRL                 ; $E614
	lda #$01                    ; $E617
	sta UM_PPUMODE              ; $E619
	lda #$00                    ; $E61C
	sta frame_tick              ; $E61E
	lda #$80                    ; $E620
	sta module_input_timer      ; $E622
	lda #$FE                    ; $E625
	sta sound_request           ; $E627
	jsr CallSoundDriver         ; $E62A
	lda #$00                    ; $E62D
	sta sound_request           ; $E62F
	jsr ModuleInitDispatch      ; $E632
	jsr WaitVBlank              ; $E635
	rts                         ; $E638

ModuleInitDispatch:
	lda module                  ; $E639
	asl a                       ; $E63B
	tay                         ; $E63C
	lda ModuleInitTable,y       ; $E63D
	sta ptr16                   ; $E640
	lda ModuleInitTable+1,y     ; $E642
	sta ptr16+1                 ; $E645
	jmp (ptr16)                 ; $E647
ModuleInitTable:
	.word ModuleInit0, ModuleInit1, ModuleInit2

ModuleInit0:
	lda #$00                    ; $E650
	sta module_done             ; $E652
	lda #$80                    ; $E655
	sta obj_active              ; $E657
	lda #$28                    ; $E659
	sta obj_type                ; $E65B
	lda #$00                    ; $E65E
	sta obj_frame               ; $E660
	sta obj_phase               ; $E663
	sta obj_work                ; $E666
	lda #$00                    ; $E669
	sta obj_x_frac              ; $E66B
	sta obj_y_frac              ; $E66E
	lda #$40                    ; $E671
	sta obj_x                   ; $E673
	lda #$5C                    ; $E676
	sta obj_y                   ; $E678
	rts                         ; $E67B

ModuleInit1:
	lda #$00                    ; $E67C
	sta module_done             ; $E67E
	jsr InitRankingTable        ; $E681
	jsr CopyScoreToEntry        ; $E684
	jsr InitNameEntry           ; $E687
	jsr InitNameEntryB          ; $E68A
	jsr SpawnRankingCursor      ; $E68D
	jsr DrawRanking             ; $E690
	jsr ModuleExtra1            ; $E693
	rts                         ; $E696

SpawnRankingCursor:  ; ranking/name entry: object type $29 as the cursor
	lda name_entry_active       ; $E697
	cmp #$01                    ; $E69A
	beq @loc_E69F               ; $E69C
	rts                         ; $E69E
@loc_E69F:
	lda #$80                    ; $E69F
	sta obj_active              ; $E6A1
	lda #$29                    ; $E6A3
	sta obj_type                ; $E6A5
	lda #$00                    ; $E6A8
	sta obj_frame               ; $E6AA
	lda #$00                    ; $E6AD
	sta obj_dx_lo               ; $E6AF
	sta obj_dx                  ; $E6B2
	sta obj_dy_lo               ; $E6B5
	sta obj_dy                  ; $E6B8
	sta obj_x_frac              ; $E6BB
	sta obj_y_frac              ; $E6BE
	lda #$44                    ; $E6C1
	sta obj_x                   ; $E6C3
	lda #$00                    ; $E6C6
	sta obj_work                ; $E6C8
	sta obj_angle               ; $E6CB
	sta obj_phase               ; $E6CE
	rts                         ; $E6D1

ModuleInit2:
	rts                         ; $E6D2
@loc_E6D3:
	jsr WaitVBlank              ; $E6D3
	jsr ModuleExtraDispatch     ; $E6D6
	lda #$02                    ; $E6D9
	sta OAMDMA                  ; $E6DB
	lda #$01                    ; $E6DE
	sta UM_PPUMODE              ; $E6E0
	lda #$00                    ; $E6E3
	sta PPUSCROLL               ; $E6E5
	sta PPUSCROLL               ; $E6E8
	jsr CallSoundDriver         ; $E6EB
	inc frame_tick              ; $E6EE
	dec module_input_timer      ; $E6F0
	lda module_input_timer      ; $E6F3
	cmp #$00                    ; $E6F6
	beq @loc_E6FD               ; $E6F8
	jsr ReadJoypads             ; $E6FA
@loc_E6FD:
	jsr NameEntryInput          ; $E6FD
	lda #$00                    ; $E700
	sta spr_count               ; $E702
	jsr AdvanceOAMRotation      ; $E704
	jsr DrawModuleObjects       ; $E707
	jsr HideRemainingSprites    ; $E70A
	lda module_done             ; $E70D
	beq @loc_E6D3               ; $E710
	lda #$00                    ; $E712
	sta module_done             ; $E714
	lda #$02                    ; $E717
	sta OAMDMA                  ; $E719
	lda #$FE                    ; $E71C
	sta sound_request           ; $E71E
	jsr CallSoundDriver         ; $E721
	rts                         ; $E724

NameEntryInput:  ; d-pad and buttons during name entry
	ldx cur_player              ; $E725
	lda joy_held,x              ; $E728
	and #$01                    ; $E72A
	beq @loc_E731               ; $E72C
	jsr NameEntryRight          ; $E72E
@loc_E731:
	ldx cur_player              ; $E731
	lda joy_held,x              ; $E734
	and #$02                    ; $E736
	beq @loc_E73D               ; $E738
	jsr NameEntryLeft           ; $E73A
@loc_E73D:
	ldx cur_player              ; $E73D
	lda joy_held,x              ; $E740
	and #$04                    ; $E742
	beq @loc_E749               ; $E744
	jsr NameEntryDown           ; $E746
@loc_E749:
	ldx cur_player              ; $E749
	lda joy_held,x              ; $E74C
	and #$08                    ; $E74E
	beq @loc_E755               ; $E750
	jsr NameEntryUp             ; $E752
@loc_E755:
	ldx cur_player              ; $E755
	lda joy_pressed,x           ; $E758
	and #$10                    ; $E75A
	beq @loc_E761               ; $E75C
	jsr ModuleMainDispatch      ; $E75E
@loc_E761:
	ldx cur_player              ; $E761
	lda joy_pressed,x           ; $E764
	and #$20                    ; $E766
	beq @loc_E76D               ; $E768
	jsr NameEntryUp             ; $E76A
@loc_E76D:
	ldx cur_player              ; $E76D
	lda joy_pressed,x           ; $E770
	and #$80                    ; $E772
	beq @loc_E779               ; $E774
	jsr StubRts3                ; $E776
@loc_E779:
	rts                         ; $E779

DrawModuleObjects:  ; bank 0 object drawing for the title/ranking screens
	lda #$00                    ; $E77A
	sta spr_count               ; $E77C
	lda #$00                    ; $E77E
	jsr SetPrgBank              ; $E780
	ldx #$00                    ; $E783
	jsr $8859                   ; $E785
	rts                         ; $E788

StubRts3:
	rts                         ; $E789

ModuleMainDispatch:
	lda module                  ; $E78A
	asl a                       ; $E78C
	tay                         ; $E78D
	lda ModuleMainTable,y       ; $E78E
	sta ptr16                   ; $E791
	lda ModuleMainTable+1,y     ; $E793
	sta ptr16+1                 ; $E796
	jmp (ptr16)                 ; $E798
ModuleMainTable:
	.word ModuleMain0, ModuleMain1, ModuleMain0

ModuleMain0:
	lda #$01                    ; $E7A1
	sta module_done             ; $E7A3
	rts                         ; $E7A6

ModuleMain1:
	lda name_entry_active       ; $E7A7
	cmp #$01                    ; $E7AA
	bne @loc_E7B6               ; $E7AC
	lda obj_phase               ; $E7AE  ; (not seen executing)
	cmp #$03                    ; $E7B1  ; (not seen executing)
	beq @loc_E7B6               ; $E7B3  ; (not seen executing)
	rts                         ; $E7B5  ; (not seen executing)
@loc_E7B6:
	lda #$01                    ; $E7B6
	sta module_done             ; $E7B8

ModuleExtra2:
	rts                         ; $E7BB

ModuleExtraDispatch:
	lda module                  ; $E7BC
	asl a                       ; $E7BE
	tay                         ; $E7BF
	lda ModuleExtraTable,y      ; $E7C0
	sta tmp_ptr25               ; $E7C3
	lda ModuleExtraTable+1,y    ; $E7C5
	sta tmp_ptr25+1             ; $E7C8
	jmp (tmp_ptr25)             ; $E7CA
ModuleExtraTable:
	.word ModuleExtra0, ModuleExtra1, ModuleExtra2

ModuleExtra0:
	jmp DrawTitleMenu           ; $E7D3

ModuleExtra1:
	lda #$00                    ; $E7D6
	pha                         ; $E7D8
	lda prg_base                ; $E7D9
	lsr a                       ; $E7DC
	lsr a                       ; $E7DD
	lsr a                       ; $E7DE
	sta dma_page_tmp            ; $E7DF
	pla                         ; $E7E1
	clc                         ; $E7E2
	adc dma_page_tmp            ; $E7E3
	sta UM_DMAPAGE              ; $E7E5
	lda #$00                    ; $E7E8
	sta UM_DMASRC_LO            ; $E7EA
	lda #$14                    ; $E7ED
	sta UM_DMASRC_HI            ; $E7EF
	lda #$00                    ; $E7F2
	sta UM_DMADST_LO            ; $E7F4
	lda #$22                    ; $E7F7
	sta UM_DMADST_HI            ; $E7F9
	lda #$FF                    ; $E7FC
	sta UM_DMALEN_LO            ; $E7FE
	lda #$02                    ; $E801
	sta UM_DMALEN_HI            ; $E803
	lda #$C0                    ; $E806
	sta UM_DMACTRL              ; $E808
	rts                         ; $E80B

NameEntryRight:  ; (empty)
	rts                         ; $E80C

NameEntryLeft:  ; (empty)
	rts                         ; $E80D

NameEntryUp:  ; sound $14
	lda #$14                    ; $E80E
	sta sound_request           ; $E810
	rts                         ; $E813

NameEntryDown:  ; sound $14
	lda #$14                    ; $E814
	sta sound_request           ; $E816
	rts                         ; $E819

InitNameEntry:
	lda #$07                    ; $E81A
	sta ranking_rows            ; $E81C
	sta ranking_row_counter     ; $E81F
	lda #$0A                    ; $E822
	sta ranking_entry_size      ; $E824
	lda #$03                    ; $E827
	sta ranking_score_offset    ; $E829
	lda #$07                    ; $E82C
	sta ranking_digits          ; $E82E
	lda #$00                    ; $E831
	sta name_entry_active       ; $E833
	lda #$00                    ; $E836
	sta ranking_inner_counter   ; $E838
	jsr InsertRankingEntry      ; $E83B
	rts                         ; $E83E

CopyScoreToEntry:
	ldy #$3C                    ; $E83F
	lda #$FF                    ; $E841
	sta ranking_table,y         ; $E843
	iny                         ; $E846
	lda #$00                    ; $E847
	sta ranking_table,y         ; $E849
	iny                         ; $E84C
	sta ranking_table,y         ; $E84D
	lda cur_player              ; $E850
	beq @loc_E859               ; $E853
	jsr CopyP2ScoreToEntry      ; $E855
	rts                         ; $E858
@loc_E859:
	ldx #$06                    ; $E859
	ldy #$3F                    ; $E85B
@loc_E85D:
	lda score_p1,x              ; $E85D
	sta ranking_table,y         ; $E860
	iny                         ; $E863
	dex                         ; $E864
	bne @loc_E85D               ; $E865
	rts                         ; $E867

CopyP2ScoreToEntry:
	ldx #$06                    ; $E868
	ldy #$3F                    ; $E86A
@loc_E86C:
	lda score_p2,x              ; $E86C
	sta ranking_table,y         ; $E86F
	iny                         ; $E872
	dex                         ; $E873
	bne @loc_E86C               ; $E874
	rts                         ; $E876

InitRankingTable:
	lda ranking_initialized     ; $E877
	beq @loc_E880               ; $E87A
	jsr UploadRankingTable      ; $E87C
	rts                         ; $E87F
@loc_E880:
	lda #$01                    ; $E880
	sta ranking_initialized     ; $E882
	ldy #$00                    ; $E885
@loc_E887:
	lda DefaultRanking,y        ; $E887
	sta ranking_table,y         ; $E88A
	iny                         ; $E88D
	cpy #$46                    ; $E88E
	bne @loc_E887               ; $E890
	jsr UploadRankingTable      ; $E892
	rts                         ; $E895
DefaultRanking:  ; six default entries (letters, score digits)
	.byte $19, $17, $07, $00, $00, $01, $00, $00, $00, $00, $19, $17, $07, $00, $00, $01; $E896 read
	.byte $01, $00, $00, $00, $19, $17, $07, $00, $00, $01, $01, $01, $01, $00, $19, $17; $E8A6 read
	.byte $07, $00, $00, $01, $01, $01, $01, $01, $19, $17, $07, $00, $00, $01, $01, $02; $E8B6 read
	.byte $00, $00, $19, $17, $07, $00, $00, $01, $01, $03, $00, $00, $FF, $00, $00, $00; $E8C6 read
	.byte $00, $00, $00, $00, $00, $00                            ; $E8D6 read

UploadRankingTable:
	lda #$04                    ; $E8DC
	sta ptr16                   ; $E8DE
	lda #$E9                    ; $E8E0
	sta ptr16+1                 ; $E8E2
	jsr PrepareDMAEntry         ; $E8E4
	lda dma_bank                ; $E8E7
	lsr a                       ; $E8E9
	lsr a                       ; $E8EA
	pha                         ; $E8EB
	lda prg_base                ; $E8EC
	lsr a                       ; $E8EF
	lsr a                       ; $E8F0
	lsr a                       ; $E8F1
	sta dma_page_tmp            ; $E8F2
	pla                         ; $E8F4
	clc                         ; $E8F5
	adc dma_page_tmp            ; $E8F6
	sta UM_DMAPAGE              ; $E8F8
	lda #$E0                    ; $E8FB
	sta UM_DMACTRL              ; $E8FD
	jsr WaitVBlank              ; $E900
	rts                         ; $E903
	.byte $09, $DE, $89, $00, $14, $00, $03                       ; $E904 read dmalist
	.byte $FF                                                     ; $E90B unread

InitNameEntryB:
	lda #$07                    ; $E90C
	sta ranking_rows            ; $E90E
	sta ranking_row_counter     ; $E911
	lda #$0A                    ; $E914
	sta ranking_entry_size      ; $E916
	lda #$03                    ; $E919
	sta ranking_score_offset    ; $E91B
	lda #$07                    ; $E91E
	sta ranking_digits          ; $E920
	lda #$00                    ; $E923
	sta name_entry_active       ; $E925
	lda #$00                    ; $E928
	sta ranking_inner_counter   ; $E92A
	jmp @loc_E930               ; $E92D
@loc_E930:
	lda #$50                    ; $E930
	sta tmp_ptr10               ; $E932
	lda #$13                    ; $E934
	sta tmp_ptr10+1             ; $E936
@loc_E938:
	ldy #$00                    ; $E938
	lda (tmp_ptr10),y           ; $E93A
	cmp #$FF                    ; $E93C
	bne @loc_E944               ; $E93E
	jsr DrawRankingRow          ; $E940
	rts                         ; $E943
@loc_E944:
	lda tmp_ptr10               ; $E944
	clc                         ; $E946
	adc ranking_entry_size      ; $E947
	sta tmp_ptr10               ; $E94A
	lda tmp_ptr10+1             ; $E94C
	adc #$00                    ; $E94E
	sta tmp_ptr10+1             ; $E950
	dec ranking_row_counter     ; $E952
	lda ranking_row_counter     ; $E955
	cmp #$01                    ; $E958
	bne @loc_E938               ; $E95A
	lda #$00                    ; $E95C
	sta name_entry_active       ; $E95E
	rts                         ; $E961

DrawRankingRow:
	lda #$50                    ; $E962
	sta name_entry_ptr          ; $E964
	lda #$13                    ; $E966
	sta name_entry_ptr+1        ; $E968
	lda ranking_rows            ; $E96A
	sec                         ; $E96D
	sbc ranking_row_counter     ; $E96E
	pha                         ; $E971
	asl a                       ; $E972
	asl a                       ; $E973
	asl a                       ; $E974
	asl a                       ; $E975
	clc                         ; $E976
	adc #$48                    ; $E977
	sta obj_y                   ; $E979
	pla                         ; $E97C
	tax                         ; $E97D
	beq @loc_E988               ; $E97E
	lda #$00                    ; $E980  ; (not seen executing)
@loc_E982:
	clc                         ; $E982  ; (not seen executing)
	adc #$0A                    ; $E983  ; (not seen executing)
	dex                         ; $E985  ; (not seen executing)
	bne @loc_E982               ; $E986  ; (not seen executing)
@loc_E988:
	sta tmp_ptr25+1             ; $E988
	lda name_entry_ptr          ; $E98A
	clc                         ; $E98C
	adc tmp_ptr25+1             ; $E98D
	sta name_entry_ptr          ; $E98F
	lda name_entry_ptr+1        ; $E991
	adc #$00                    ; $E993
	sta name_entry_ptr+1        ; $E995
	lda #$01                    ; $E997
	sta name_entry_active       ; $E999
	rts                         ; $E99C

DrawRanking:
	lda #$10                    ; $E99D
	sta ranking_row_dest        ; $E99F
	lda #$14                    ; $E9A1
	sta ranking_row_dest+1      ; $E9A3
	lda #$50                    ; $E9A5
	sta tmp_ptr10               ; $E9A7
	lda #$13                    ; $E9A9
	sta tmp_ptr10+1             ; $E9AB
@loc_E9AD:
	lda ranking_row_dest        ; $E9AD
	sta ptr16                   ; $E9AF
	lda ranking_row_dest+1      ; $E9B1
	sta ptr16+1                 ; $E9B3
	lda tmp_ptr10               ; $E9B5
	sta tmp_ptr12               ; $E9B7
	lda tmp_ptr10+1             ; $E9B9
	sta tmp_ptr12+1             ; $E9BB
	txa                         ; $E9BD
	pha                         ; $E9BE
	jsr DrawRankingName         ; $E9BF
	jsr DrawRankingScore        ; $E9C2
	pla                         ; $E9C5
	tax                         ; $E9C6
	lda ranking_row_dest        ; $E9C7
	clc                         ; $E9C9
	adc #$80                    ; $E9CA
	sta ranking_row_dest        ; $E9CC
	lda ranking_row_dest+1      ; $E9CE
	adc #$00                    ; $E9D0
	sta ranking_row_dest+1      ; $E9D2
	lda tmp_ptr10               ; $E9D4
	clc                         ; $E9D6
	adc #$0A                    ; $E9D7
	sta tmp_ptr10               ; $E9D9
	lda tmp_ptr10+1             ; $E9DB
	adc #$00                    ; $E9DD
	sta tmp_ptr10+1             ; $E9DF
	inx                         ; $E9E1
	cpx #$07                    ; $E9E2
	bne @loc_E9AD               ; $E9E4
	rts                         ; $E9E6

DrawRankingName:
	ldy #$00                    ; $E9E7
	lda (tmp_ptr12),y           ; $E9E9
	cmp #$FF                    ; $E9EB
	bne @loc_E9F3               ; $E9ED
	jsr DrawBlankName           ; $E9EF
	rts                         ; $E9F2
@loc_E9F3:
	tax                         ; $E9F3
	jsr DrawLetter              ; $E9F4
	iny                         ; $E9F7
	lda (tmp_ptr12),y           ; $E9F8
	tax                         ; $E9FA
	jsr DrawLetter              ; $E9FB
	iny                         ; $E9FE
	lda (tmp_ptr12),y           ; $E9FF
	tax                         ; $EA01
	jsr DrawLetter              ; $EA02
	rts                         ; $EA05

DrawBlankName:
	ldx #$00                    ; $EA06
	jsr DrawLetter              ; $EA08
	iny                         ; $EA0B
	ldx #$00                    ; $EA0C
	jsr DrawLetter              ; $EA0E
	iny                         ; $EA11
	ldx #$00                    ; $EA12
	jsr DrawLetter              ; $EA14
	rts                         ; $EA17

DrawRankingScore:
	iny                         ; $EA18
	lda (tmp_ptr12),y           ; $EA19
	tax                         ; $EA1B
	jsr DrawBigDigit            ; $EA1C
	iny                         ; $EA1F
	lda (tmp_ptr12),y           ; $EA20
	tax                         ; $EA22
	jsr DrawBigDigit            ; $EA23
	iny                         ; $EA26
	lda (tmp_ptr12),y           ; $EA27
	tax                         ; $EA29
	jsr DrawBigDigit            ; $EA2A
	iny                         ; $EA2D
	lda (tmp_ptr12),y           ; $EA2E
	tax                         ; $EA30
	jsr DrawBigDigit            ; $EA31
	iny                         ; $EA34
	lda (tmp_ptr12),y           ; $EA35
	tax                         ; $EA37
	jsr DrawBigDigit            ; $EA38
	iny                         ; $EA3B
	lda (tmp_ptr12),y           ; $EA3C
	tax                         ; $EA3E
	jsr DrawBigDigit            ; $EA3F
	iny                         ; $EA42
	lda (tmp_ptr12),y           ; $EA43
	tax                         ; $EA45
	jsr DrawBigDigit            ; $EA46
	rts                         ; $EA49

DrawBigDigit:  ; 2x2-tile digits from DigitTiles2x2
	tya                         ; $EA4A
	pha                         ; $EA4B
	txa                         ; $EA4C
	asl a                       ; $EA4D
	asl a                       ; $EA4E
	tay                         ; $EA4F
	lda DigitTiles2x2,y         ; $EA50
	sta tmp_ptr25               ; $EA53
	lda DigitTiles2x2_1,y       ; $EA55
	sta tmp_ptr25+1             ; $EA58
	lda DigitTiles2x2_2,y       ; $EA5A
	sta tmp_ptr27               ; $EA5D
	lda DigitTiles2x2_3,y       ; $EA5F
	sta tmp_ptr27+1             ; $EA62
	pla                         ; $EA64
	tay                         ; $EA65
	pha                         ; $EA66
	asl a                       ; $EA67
	clc                         ; $EA68
	adc #$10                    ; $EA69
	tay                         ; $EA6B
	lda tmp_ptr25               ; $EA6C
	sta (ptr16),y               ; $EA6E
	iny                         ; $EA70
	lda tmp_ptr25+1             ; $EA71
	sta (ptr16),y               ; $EA73
	pla                         ; $EA75
	tay                         ; $EA76
	pha                         ; $EA77
	asl a                       ; $EA78
	adc #$10                    ; $EA79
	clc                         ; $EA7B
	adc #$40                    ; $EA7C
	tay                         ; $EA7E
	lda tmp_ptr27               ; $EA7F
	sta (ptr16),y               ; $EA81
	iny                         ; $EA83
	lda tmp_ptr27+1             ; $EA84
	sta (ptr16),y               ; $EA86
	pla                         ; $EA88
	tay                         ; $EA89
	rts                         ; $EA8A
DigitTiles2x2:
	.byte $09                                                     ; $EA8B read
DigitTiles2x2_1:
	.byte $08                                                     ; $EA8C read
DigitTiles2x2_2:
	.byte $10                                                     ; $EA8D read
DigitTiles2x2_3:
	.byte $08, $01, $08, $0A, $08, $02, $08, $0B, $08, $03, $08, $0C, $08, $04, $08, $0D; $EA8E read
	.byte $08, $05, $08, $0C, $08, $06, $08, $0E, $08             ; $EA9E read
	.byte $07, $08, $0F, $08, $08, $08, $10, $08                  ; $EAA7 unread
	.byte $09, $08, $11, $08                                      ; $EAAF read

DrawLetter:  ; letter -> two tiles from LetterTilesTop/Bottom
	tya                         ; $EAB3
	pha                         ; $EAB4
	txa                         ; $EAB5
	asl a                       ; $EAB6
	tay                         ; $EAB7
	lda LetterTilesTop,y        ; $EAB8
	sta tmp_ptr25               ; $EABB
	lda LetterTilesTop_Attr,y   ; $EABD
	sta tmp_ptr25+1             ; $EAC0
	pla                         ; $EAC2
	tay                         ; $EAC3
	pha                         ; $EAC4
	txa                         ; $EAC5
	asl a                       ; $EAC6
	tay                         ; $EAC7
	lda LetterTilesBottom,y     ; $EAC8
	sta tmp_ptr27               ; $EACB
	lda LetterTilesBottom_Attr,y; $EACD
	sta tmp_ptr27+1             ; $EAD0
	pla                         ; $EAD2
	tay                         ; $EAD3
	pha                         ; $EAD4
	asl a                       ; $EAD5
	tay                         ; $EAD6
	lda tmp_ptr25               ; $EAD7
	sta (ptr16),y               ; $EAD9
	iny                         ; $EADB
	lda tmp_ptr25+1             ; $EADC
	sta (ptr16),y               ; $EADE
	pla                         ; $EAE0
	tay                         ; $EAE1
	pha                         ; $EAE2
	asl a                       ; $EAE3
	clc                         ; $EAE4
	adc #$40                    ; $EAE5
	tay                         ; $EAE7
	lda tmp_ptr27               ; $EAE8
	sta (ptr16),y               ; $EAEA
	iny                         ; $EAEC
	lda tmp_ptr27+1             ; $EAED
	sta (ptr16),y               ; $EAEF
	pla                         ; $EAF1
	tay                         ; $EAF2
	rts                         ; $EAF3
LetterTilesTop:
	.byte $13                                                     ; $EAF4 read
LetterTilesTop_Attr:
	.byte $B8                                                     ; $EAF5 read
	.byte $14, $B8, $15, $B8, $16, $B8, $17, $B8, $17, $B8, $15, $B8; $EAF6 unread
	.byte $18, $B8                                                ; $EB02 read
	.byte $19, $B8, $1A, $B8, $1B, $B8, $1C, $B8, $1D, $B8, $1E, $B8, $1F, $B8, $14, $B8; $EB04 unread
	.byte $1F, $B8, $14, $B8, $20, $B8, $19, $B8, $21, $B8, $22, $B8, $23, $B8; $EB14 unread
	.byte $24, $B8                                                ; $EB22 read
	.byte $25, $B8                                                ; $EB24 unread
	.byte $26, $B8                                                ; $EB26 read
	.byte $00, $08                                                ; $EB28 unread
LetterTilesBottom:
	.byte $27                                                     ; $EB2A read
LetterTilesBottom_Attr:
	.byte $B8                                                     ; $EB2B read
	.byte $28, $B8, $29, $B8, $2A, $B8, $2B, $B8, $2C, $B8, $2D, $B8; $EB2C unread
	.byte $27, $B8                                                ; $EB38 read
	.byte $2E, $B8, $2F, $B8, $30, $B8, $2B, $B8, $31, $B8, $32, $B8, $33, $B8, $2C, $B8; $EB3A unread
	.byte $34, $B8, $30, $B8, $2F, $B8, $35, $B8, $36, $B8, $37, $B8, $38, $B8; $EB4A unread
	.byte $39, $B8                                                ; $EB58 read
	.byte $35, $B8                                                ; $EB5A unread
	.byte $3A, $B8                                                ; $EB5C read
	.byte $00, $08                                                ; $EB5E unread
	.incbin "gfx/bank_06.bin", $0B60, $0080          ; $EB60-$EBDF gfx

RunDMAListAtPtr16:
	ldy #$00                    ; $EBE0
@loc_EBE2:
	lda (ptr16),y               ; $EBE2
	cmp #$FF                    ; $EBE4
	bne @loc_EBE9               ; $EBE6
	rts                         ; $EBE8
@loc_EBE9:
	jsr LoadDMAEntry            ; $EBE9
	lda dma_bank                ; $EBEC
	lsr a                       ; $EBEE
	lsr a                       ; $EBEF
	pha                         ; $EBF0
	lda prg_base                ; $EBF1
	lsr a                       ; $EBF4
	lsr a                       ; $EBF5
	lsr a                       ; $EBF6
	sta dma_page_tmp            ; $EBF7
	pla                         ; $EBF9
	clc                         ; $EBFA
	adc dma_page_tmp            ; $EBFB
	sta UM_DMAPAGE              ; $EBFD
	lda #$C0                    ; $EC00
	sta UM_DMACTRL              ; $EC02
	jmp @loc_EBE2               ; $EC05

DrawTitleMenu:  ; title text for the selected item (obj_phase = cursor)
	lda obj_phase               ; $EC08
	asl a                       ; $EC0B
	tay                         ; $EC0C
	lda TitleMenuTextTable,y    ; $EC0D
	sta ptr16                   ; $EC10
	lda TitleMenuTextTable+1,y  ; $EC12
	sta ptr16+1                 ; $EC15
	jmp RunDMAListAtPtr16       ; $EC17
TitleMenuTextTable:
	.word TitleMenuText0, TitleMenuText1, TitleMenuText2, TitleMenuText3
TitleMenuText0:
	.byte $00                                                     ; $EC22 read
	.byte $A6, $EC, $58, $23, $15, $00                            ; $EC23 read dmalist
	.byte $00                                                     ; $EC29 read
	.byte $90, $EC, $D8, $22, $15, $00                            ; $EC2A read dmalist
	.byte $00                                                     ; $EC30 read
	.byte $FE, $EC, $58, $24, $15, $00                            ; $EC31 read dmalist
	.byte $FF                                                     ; $EC37 read
TitleMenuText1:
	.byte $00                                                     ; $EC38 read
	.byte $7A, $EC, $D8, $22, $15, $00                            ; $EC39 read dmalist
	.byte $00                                                     ; $EC3F read
	.byte $BC, $EC, $58, $23, $15, $00                            ; $EC40 read dmalist
	.byte $00                                                     ; $EC46 read
	.byte $D2, $EC, $D8, $23, $15, $00                            ; $EC47 read dmalist
	.byte $FF                                                     ; $EC4D read
TitleMenuText2:
	.byte $00                                                     ; $EC4E read
	.byte $A6, $EC, $58, $23, $15, $00                            ; $EC4F read dmalist
	.byte $00                                                     ; $EC55 read
	.byte $E8, $EC, $D8, $23, $15, $00                            ; $EC56 read dmalist
	.byte $00                                                     ; $EC5C read
	.byte $FE, $EC, $58, $24, $15, $00                            ; $EC5D read dmalist
	.byte $FF                                                     ; $EC63 read
TitleMenuText3:
	.byte $00                                                     ; $EC64 read
	.byte $7A, $EC, $D8, $22, $15, $00                            ; $EC65 read dmalist
	.byte $00                                                     ; $EC6B read
	.byte $14, $ED, $58, $24, $15, $00                            ; $EC6C read dmalist
	.byte $00                                                     ; $EC72 read
	.byte $D2, $EC, $D8, $23, $15, $00                            ; $EC73 read dmalist
	.byte $FF                                                     ; $EC79 read
	.incbin "gfx/bank_06.bin", $0C7A, $00B0          ; $EC7A-$ED29 gfx

HandleTitleChoice:  ; $07B0 = menu item: one player / two players / top score / exit
	lda obj_phase               ; $ED2A
	asl a                       ; $ED2D
	tay                         ; $ED2E
	lda TitleChoiceTable,y      ; $ED2F
	sta tmp_ptr10               ; $ED32
	lda TitleChoiceTable+1,y    ; $ED34
	sta tmp_ptr10+1             ; $ED37
	jmp (tmp_ptr10)             ; $ED39
TitleChoiceTable:
	.word TitleChoice0, TitleChoice1, TitleChoice2, TitleChoice3

TitleChoice0:
	lda #$00                    ; $ED44
	sta two_player              ; $ED46
	lda #$00                    ; $ED49
	sta cur_player              ; $ED4B
	clc                         ; $ED4E
	rts                         ; $ED4F

TitleChoice1:
	lda #$01                    ; $ED50
	sta two_player              ; $ED52
	lda #$00                    ; $ED55
	sta cur_player              ; $ED57
	clc                         ; $ED5A
	rts                         ; $ED5B

TitleChoice2:
	lda #$01                    ; $ED5C
	sta module                  ; $ED5E
	jsr RunModule               ; $ED60
	sec                         ; $ED63
	rts                         ; $ED64

TitleChoice3:
	jmp GameScriptEnd           ; $ED65

ClearScores:
	ldx #$00                    ; $ED68
	lda #$00                    ; $ED6A
@loc_ED6C:
	sta score_p1,x              ; $ED6C
	inx                         ; $ED6F
	cpx #$10                    ; $ED70
	bne @loc_ED6C               ; $ED72
	lda #$F0                    ; $ED74
	sta ranking_new_entry       ; $ED76
	lda #$00                    ; $ED79
	ldy #$3D                    ; $ED7B
@loc_ED7D:
	sta ranking_table,y         ; $ED7D
	iny                         ; $ED80
	cpy #$46                    ; $ED81
	bne @loc_ED7D               ; $ED83
	rts                         ; $ED85
	.byte $48, $18, $AD, $A6, $09, $4A, $4A, $4A, $85, $2E, $68, $18, $65, $2E, $60; $ED86 unread

InsertRankingEntry:
	lda #$50                    ; $ED95
	sta tmp_ptr10               ; $ED97
	lda #$13                    ; $ED99
	sta tmp_ptr10+1             ; $ED9B
@loc_ED9D:
	lda tmp_ptr10               ; $ED9D
	clc                         ; $ED9F
	adc ranking_entry_size      ; $EDA0
	sta tmp_ptr12               ; $EDA3
	lda tmp_ptr10+1             ; $EDA5
	adc #$00                    ; $EDA7
	sta tmp_ptr12+1             ; $EDA9
	lda ranking_row_counter     ; $EDAB
	sec                         ; $EDAE
	sbc #$01                    ; $EDAF
	sta ranking_inner_counter   ; $EDB1
@loc_EDB4:
	jsr RankingDispatch         ; $EDB4
	jsr RankingDispatchB        ; $EDB7
	jsr CompareScoreWithRanking ; $EDBA
	bcs @loc_EDC2               ; $EDBD
	jsr NameEntryLetterDispatch ; $EDBF
@loc_EDC2:
	lda tmp_ptr12               ; $EDC2
	clc                         ; $EDC4
	adc ranking_entry_size      ; $EDC5
	sta tmp_ptr12               ; $EDC8
	lda tmp_ptr12+1             ; $EDCA
	adc #$00                    ; $EDCC
	sta tmp_ptr12+1             ; $EDCE
	lda ranking_inner_counter   ; $EDD0
	sec                         ; $EDD3
	sbc #$01                    ; $EDD4
	sta ranking_inner_counter   ; $EDD6
	bne @loc_EDB4               ; $EDD9
	lda tmp_ptr10               ; $EDDB
	clc                         ; $EDDD
	adc ranking_entry_size      ; $EDDE
	sta tmp_ptr10               ; $EDE1
	lda tmp_ptr10+1             ; $EDE3
	adc #$00                    ; $EDE5
	sta tmp_ptr10+1             ; $EDE7
	lda ranking_row_counter     ; $EDE9
	sec                         ; $EDEC
	sbc #$01                    ; $EDED
	sta ranking_row_counter     ; $EDEF
	cmp #$01                    ; $EDF2
	bne @loc_ED9D               ; $EDF4
	rts                         ; $EDF6

NameEntryLetterDispatch:
	lda ranking_entry_size      ; $EDF7
	sec                         ; $EDFA
	sbc #$01                    ; $EDFB
	asl a                       ; $EDFD
	tay                         ; $EDFE
	lda NameEntryLetterTable,y  ; $EDFF
	sta tmp_ptr25               ; $EE02
	lda NameEntryLetterTable+1,y; $EE04
	sta tmp_ptr25+1             ; $EE07
	jmp (tmp_ptr25)             ; $EE09
NameEntryLetterTable:
	.word NameEntryLetterCase0, NameEntryLetterCase1, NameEntryLetterCase1, NameEntryLetterCase3, NameEntryLetterCase4, NameEntryLetterCase5, NameEntryLetterCase6, NameEntryLetterCase7
	.word NameEntryLetterCase8, NameEntryLetterCase9
	.byte $DB, $EE                                                ; $EE20 unread

NameEntryLetterCase0:
	rts                         ; $EE22  ; (not seen executing)

NameEntryLetterCase1:
	rts                         ; $EE23  ; (not seen executing)

NameEntryLetterCase3:
	rts                         ; $EE24  ; (not seen executing)

NameEntryLetterCase4:
	rts                         ; $EE25  ; (not seen executing)

NameEntryLetterCase5:
	rts                         ; $EE26  ; (not seen executing)

NameEntryLetterCase6:
	rts                         ; $EE27  ; (not seen executing)

NameEntryLetterCase7:
	rts                         ; $EE28  ; (not seen executing)

NameEntryLetterCase8:
	rts                         ; $EE29  ; (not seen executing)

NameEntryLetterCase9:
	ldy #$00                    ; $EE2A
	tya                         ; $EE2C
	pha                         ; $EE2D
	lda (tmp_ptr12),y           ; $EE2E
	sta rank_a_digit0           ; $EE30
	iny                         ; $EE33
	lda (tmp_ptr12),y           ; $EE34
	sta rank_a_digit1           ; $EE36
	iny                         ; $EE39
	lda (tmp_ptr12),y           ; $EE3A
	sta rank_a_digit2           ; $EE3C
	iny                         ; $EE3F
	lda (tmp_ptr12),y           ; $EE40
	sta rank_a_digit3           ; $EE42
	iny                         ; $EE45
	lda (tmp_ptr12),y           ; $EE46
	sta rank_a_digit4           ; $EE48
	iny                         ; $EE4B
	lda (tmp_ptr12),y           ; $EE4C
	sta rank_a_digit5           ; $EE4E
	iny                         ; $EE51
	lda (tmp_ptr12),y           ; $EE52
	sta rank_a_digit6           ; $EE54
	iny                         ; $EE57
	lda (tmp_ptr12),y           ; $EE58
	sta rank_b_digit0           ; $EE5A
	iny                         ; $EE5D
	lda (tmp_ptr12),y           ; $EE5E
	sta rank_b_digit1           ; $EE60
	iny                         ; $EE63
	lda (tmp_ptr12),y           ; $EE64
	sta rank_b_digit2           ; $EE66
	pla                         ; $EE69
	tay                         ; $EE6A
	pha                         ; $EE6B
	lda (tmp_ptr10),y           ; $EE6C
	sta (tmp_ptr12),y           ; $EE6E
	iny                         ; $EE70
	lda (tmp_ptr10),y           ; $EE71
	sta (tmp_ptr12),y           ; $EE73
	iny                         ; $EE75
	lda (tmp_ptr10),y           ; $EE76
	sta (tmp_ptr12),y           ; $EE78
	iny                         ; $EE7A
	lda (tmp_ptr10),y           ; $EE7B
	sta (tmp_ptr12),y           ; $EE7D
	iny                         ; $EE7F
	lda (tmp_ptr10),y           ; $EE80
	sta (tmp_ptr12),y           ; $EE82
	iny                         ; $EE84
	lda (tmp_ptr10),y           ; $EE85
	sta (tmp_ptr12),y           ; $EE87
	iny                         ; $EE89
	lda (tmp_ptr10),y           ; $EE8A
	sta (tmp_ptr12),y           ; $EE8C
	iny                         ; $EE8E
	lda (tmp_ptr10),y           ; $EE8F
	sta (tmp_ptr12),y           ; $EE91
	iny                         ; $EE93
	lda (tmp_ptr10),y           ; $EE94
	sta (tmp_ptr12),y           ; $EE96
	iny                         ; $EE98
	lda (tmp_ptr10),y           ; $EE99
	sta (tmp_ptr12),y           ; $EE9B
	pla                         ; $EE9D
	tay                         ; $EE9E
	lda rank_a_digit0           ; $EE9F
	sta (tmp_ptr10),y           ; $EEA2
	iny                         ; $EEA4
	lda rank_a_digit1           ; $EEA5
	sta (tmp_ptr10),y           ; $EEA8
	iny                         ; $EEAA
	lda rank_a_digit2           ; $EEAB
	sta (tmp_ptr10),y           ; $EEAE
	iny                         ; $EEB0
	lda rank_a_digit3           ; $EEB1
	sta (tmp_ptr10),y           ; $EEB4
	iny                         ; $EEB6
	lda rank_a_digit4           ; $EEB7
	sta (tmp_ptr10),y           ; $EEBA
	iny                         ; $EEBC
	lda rank_a_digit5           ; $EEBD
	sta (tmp_ptr10),y           ; $EEC0
	iny                         ; $EEC2
	lda rank_a_digit6           ; $EEC3
	sta (tmp_ptr10),y           ; $EEC6
	iny                         ; $EEC8
	lda rank_b_digit0           ; $EEC9
	sta (tmp_ptr10),y           ; $EECC
	iny                         ; $EECE
	lda rank_b_digit1           ; $EECF
	sta (tmp_ptr10),y           ; $EED2
	iny                         ; $EED4
	lda rank_b_digit2           ; $EED5
	sta (tmp_ptr10),y           ; $EED8
	rts                         ; $EEDA
	.byte $60                                                     ; $EEDB unread

RankingDispatch:
	lda ranking_digits          ; $EEDC
	sec                         ; $EEDF
	sbc #$01                    ; $EEE0
	asl a                       ; $EEE2
	tay                         ; $EEE3
	lda RankingTable,y          ; $EEE4
	sta tmp_ptr25               ; $EEE7
	lda RankingTable+1,y        ; $EEE9
	sta tmp_ptr25+1             ; $EEEC
	jmp (tmp_ptr25)             ; $EEEE
RankingTable:
	.word RankingCase0, RankingCase1, RankingCase2, RankingCase3, RankingCase4, RankingCase5, RankingCase6

RankingCase0:
	rts                         ; $EEFF  ; (not seen executing)

RankingCase1:
	sta rank_a_digit5           ; $EF00  ; (not seen executing)
	sta rank_a_digit6           ; $EF03  ; (not seen executing)
	rts                         ; $EF06  ; (not seen executing)

RankingCase2:
	sta rank_a_digit3           ; $EF07  ; (not seen executing)
	sta rank_a_digit4           ; $EF0A  ; (not seen executing)
	rts                         ; $EF0D  ; (not seen executing)

RankingCase3:
	rts                         ; $EF0E  ; (not seen executing)

RankingCase4:
	rts                         ; $EF0F  ; (not seen executing)

RankingCase5:
	rts                         ; $EF10  ; (not seen executing)

RankingCase6:
	ldy ranking_score_offset    ; $EF11
	lda (tmp_ptr10),y           ; $EF14
	sta rank_a_digit0           ; $EF16
	iny                         ; $EF19
	lda (tmp_ptr10),y           ; $EF1A
	sta rank_a_digit1           ; $EF1C
	iny                         ; $EF1F
	lda (tmp_ptr10),y           ; $EF20
	sta rank_a_digit2           ; $EF22
	iny                         ; $EF25
	lda (tmp_ptr10),y           ; $EF26
	sta rank_a_digit3           ; $EF28
	iny                         ; $EF2B
	lda (tmp_ptr10),y           ; $EF2C
	sta rank_a_digit4           ; $EF2E
	iny                         ; $EF31
	lda (tmp_ptr10),y           ; $EF32
	sta rank_a_digit5           ; $EF34
	iny                         ; $EF37
	lda (tmp_ptr10),y           ; $EF38
	sta rank_a_digit6           ; $EF3A
	rts                         ; $EF3D

RankingDispatchB:
	lda ranking_digits          ; $EF3E
	sec                         ; $EF41
	sbc #$01                    ; $EF42
	asl a                       ; $EF44
	tay                         ; $EF45
	lda RankingTableB,y         ; $EF46
	sta tmp_ptr25               ; $EF49
	lda RankingTableB+1,y       ; $EF4B
	sta tmp_ptr25+1             ; $EF4E
	jmp (tmp_ptr25)             ; $EF50
RankingTableB:
	.word RankingCaseB0, RankingCaseB1, RankingCaseB2, RankingCaseB3, RankingCaseB4, RankingCaseB5, RankingCaseB6

RankingCaseB0:
	rts                         ; $EF61  ; (not seen executing)

RankingCaseB1:
	rts                         ; $EF62  ; (not seen executing)

RankingCaseB2:
	rts                         ; $EF63  ; (not seen executing)

RankingCaseB3:
	rts                         ; $EF64  ; (not seen executing)

RankingCaseB4:
	rts                         ; $EF65  ; (not seen executing)

RankingCaseB5:
	rts                         ; $EF66  ; (not seen executing)

RankingCaseB6:
	ldy ranking_score_offset    ; $EF67
	lda (tmp_ptr12),y           ; $EF6A
	sta rank_b_digit0           ; $EF6C
	iny                         ; $EF6F
	lda (tmp_ptr12),y           ; $EF70
	sta rank_b_digit1           ; $EF72
	iny                         ; $EF75
	lda (tmp_ptr12),y           ; $EF76
	sta rank_b_digit2           ; $EF78
	iny                         ; $EF7B
	lda (tmp_ptr12),y           ; $EF7C
	sta rank_b_digit3           ; $EF7E
	iny                         ; $EF81
	lda (tmp_ptr12),y           ; $EF82
	sta rank_b_digit4           ; $EF84
	iny                         ; $EF87
	lda (tmp_ptr12),y           ; $EF88
	sta rank_b_digit5           ; $EF8A
	iny                         ; $EF8D
	lda (tmp_ptr12),y           ; $EF8E
	sta rank_b_digit6           ; $EF90
	rts                         ; $EF93

CompareScoreWithRanking:
	lda rank_a_digit0           ; $EF94
	cmp rank_b_digit0           ; $EF97
	bcc @loc_EFE6               ; $EF9A
	beq @loc_EFA0               ; $EF9C
	sec                         ; $EF9E  ; (not seen executing)
	rts                         ; $EF9F  ; (not seen executing)
@loc_EFA0:
	lda rank_a_digit1           ; $EFA0
	cmp rank_b_digit1           ; $EFA3
	bcc @loc_EFE6               ; $EFA6
	beq @loc_EFAC               ; $EFA8
	sec                         ; $EFAA  ; (not seen executing)
	rts                         ; $EFAB  ; (not seen executing)
@loc_EFAC:
	lda rank_a_digit2           ; $EFAC
	cmp rank_b_digit2           ; $EFAF
	bcc @loc_EFE6               ; $EFB2
	beq @loc_EFB8               ; $EFB4
	sec                         ; $EFB6
	rts                         ; $EFB7
@loc_EFB8:
	lda rank_a_digit3           ; $EFB8
	cmp rank_b_digit3           ; $EFBB
	bcc @loc_EFE6               ; $EFBE
	beq @loc_EFC4               ; $EFC0
	sec                         ; $EFC2
	rts                         ; $EFC3
@loc_EFC4:
	lda rank_a_digit4           ; $EFC4
	cmp rank_b_digit4           ; $EFC7
	bcc @loc_EFE6               ; $EFCA
	beq @loc_EFD0               ; $EFCC
	sec                         ; $EFCE
	rts                         ; $EFCF
@loc_EFD0:
	lda rank_a_digit5           ; $EFD0
	cmp rank_b_digit5           ; $EFD3
	bcc @loc_EFE6               ; $EFD6
	beq @loc_EFDC               ; $EFD8
	sec                         ; $EFDA  ; (not seen executing)
	rts                         ; $EFDB  ; (not seen executing)
@loc_EFDC:
	lda rank_a_digit6           ; $EFDC
	cmp rank_b_digit6           ; $EFDF
	bcc @loc_EFE6               ; $EFE2
	sec                         ; $EFE4
	rts                         ; $EFE5
@loc_EFE6:
	clc                         ; $EFE6
	rts                         ; $EFE7
GameScript:  ; the whole game's stage script (tools/dump_script.py)
	.byte $30, $FE, $30, $01, $21, $03, $11, $80, $23, $01, $2C, $20, $2E, $2D, $2C, $04; $EFE8 read script
	.byte $2E, $2D, $11, $00, $23, $01, $23, $01                  ; $EFF8 read script

; ROM chunk $07  file offset $07010-$0800F  mapped at $F000-$FFFF
; fixed engine bank (4K slot $F000 is never switched)
; coverage: 1049 code bytes (996 seen executing), 1796 data bytes read, 0 gfx, 1251 never touched

	.byte $23, $01, $23, $01, $23, $01, $23, $01, $23, $01, $23, $01, $2C, $04, $2E, $2D; $F000 read script
	.byte $23, $01, $23, $01, $23, $01, $2B, $2C, $10, $2E, $2D, $21, $0F, $2C, $08, $03; $F010 read script
	.byte $20, $08, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $01, $0C, $20, $08, $2D, $2C; $F020 read script
	.byte $02, $2E, $2D, $21, $0F, $2C, $08, $06, $02, $20, $2D, $2C, $02, $2E, $2D, $21; $F030 read script
	.byte $0F, $2C, $08, $00, $02, $20, $2D, $2C, $02, $2E, $2D, $2C, $01, $0C, $40, $02; $F040 read script
	.byte $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $02, $2E, $2D, $2C, $01, $0C, $02, $20; $F050 read script
	.byte $2D, $2C, $04, $2E, $2D, $21, $0F, $2C, $02, $04, $01, $80, $2D, $2C, $02, $2E; $F060 read script
	.byte $2D, $2C, $01, $0B, $04, $20, $2D, $2C, $08, $2E, $2D, $2C, $01, $0B, $02, $40; $F070 read script
	.byte $2D, $2C, $08, $2E, $2D, $2C, $01, $0B, $08, $10, $2D, $2C, $04, $2E, $2D, $21; $F080 read script
	.byte $0F, $2C, $08, $00, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $01, $0C, $20, $08; $F090 read script
	.byte $2D, $2C, $04, $2E, $2D, $2C, $01, $0B, $08, $10, $2D, $2C, $04, $2E, $2D, $2C; $F0A0 read script
	.byte $01, $0B, $02, $40, $2D, $2C, $04, $2E, $2D, $2C, $08, $02, $01, $80, $2D, $2C; $F0B0 read script
	.byte $04, $2E, $2D, $2C, $01, $0C, $02, $20, $2D, $2C, $04, $2E, $2D, $21, $0F, $2C; $F0C0 read script
	.byte $01, $0B, $04, $20, $2D, $2C, $04, $2E, $2D, $21, $0F, $2C, $04, $09, $22, $22; $F0D0 read script
	.byte $2D, $21, $0F, $2C, $02, $08, $41, $41, $2D, $2C, $08, $01, $02, $20, $2D, $2C; $F0E0 read script
	.byte $04, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $01, $0B; $F0F0 read script
	.byte $08, $10, $2D, $2C, $04, $2E, $2D, $2C, $01, $0B, $02, $40, $2D, $2C, $04, $2E; $F100 read script
	.byte $2D, $2C, $01, $0C, $20, $08, $2D, $2C, $04, $2E, $2D, $2C, $08, $02, $01, $80; $F110 read script
	.byte $2D, $2C, $04, $2E, $2D, $21, $0F, $2C, $01, $0B, $04, $20, $2D, $2C, $04, $2E; $F120 read script
	.byte $2D, $2C, $08, $00, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $08, $00, $02, $20; $F130 read script
	.byte $2D, $21, $0F, $2C, $04, $09, $22, $22, $2D, $2C, $04, $2E, $2D, $2C, $08, $00; $F140 read script
	.byte $02, $20, $2D, $21, $0F, $2C, $02, $08, $41, $41, $2D, $2C, $20, $2E, $2D, $30; $F150 read script
	.byte $FE, $30, $05, $29, $2C, $04, $2E, $2D, $0D, $2A, $2C, $08, $2E, $2D, $21, $03; $F160 read script
	.byte $2B, $29, $25, $30, $FE, $26, $01, $27, $00, $27, $01, $27, $02, $27, $03, $23; $F170 read script
	.byte $08, $2C, $08, $2E, $2D, $23, $01, $28, $30, $02, $2C, $04, $2E, $2D, $11, $01; $F180 read script
	.byte $23, $01, $23, $01, $23, $01, $23, $01, $23, $01, $23, $01, $23, $01, $23, $01; $F190 read script
	.byte $2C, $04, $2E, $2D, $23, $01, $23, $01, $23, $01, $2B, $21, $0F, $21, $0F, $2C; $F1A0 read script
	.byte $08, $01, $02, $20, $2D, $21, $0F, $2C, $08, $06, $02, $20, $2D, $2C, $02, $2E; $F1B0 read script
	.byte $2D, $21, $0F, $2C, $01, $0C, $20, $08, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C; $F1C0 read script
	.byte $08, $00, $02, $20, $2D, $2C, $02, $2E, $2D, $2C, $02, $2E, $2D, $2C, $04, $04; $F1D0 read script
	.byte $01, $80, $2D, $2C, $02, $2E, $2D, $2C, $01, $0C, $40, $02, $2D, $2C, $02, $2E; $F1E0 read script
	.byte $2D, $21, $0F, $2C, $01, $0C, $02, $20, $2D, $2C, $04, $2E, $2D, $21, $0F, $2C; $F1F0 read script
	.byte $01, $0B, $04, $20, $2D, $2C, $08, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $2C; $F200 read script
	.byte $04, $2E, $2D, $2C, $01, $0C, $20, $08, $2D, $2C, $04, $2E, $2D, $2C, $08, $02; $F210 read script
	.byte $01, $80, $2D, $2C, $04, $2E, $2D, $2C, $01, $0B, $02, $40, $2D, $2C, $04, $2E; $F220 read script
	.byte $2D, $2C, $01, $0C, $02, $20, $2D, $2C, $04, $2E, $2D, $21, $0F, $21, $0F, $2C; $F230 read script
	.byte $02, $08, $41, $41, $2D, $2C, $01, $0B, $04, $20, $2D, $2C, $04, $2E, $2D, $21; $F240 read script
	.byte $0F, $2C, $04, $09, $22, $22, $2D, $2C, $08, $01, $02, $20, $2D, $2C, $04, $2E; $F250 read script
	.byte $2D, $2C, $08, $00, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $01, $0B, $02, $40; $F260 read script
	.byte $2D, $2C, $04, $2E, $2D, $2C, $08, $02, $01, $80, $2D, $2C, $04, $2E, $2D, $21; $F270 read script
	.byte $0F, $2C, $01, $0B, $04, $20, $2D, $2C, $04, $2E, $2D, $2C, $08, $00, $02, $20; $F280 read script
	.byte $2D, $2C, $04, $2E, $2D, $2C, $01, $0C, $20, $08, $2D, $2C, $04, $2E, $2D, $2C; $F290 read script
	.byte $08, $00, $02, $20, $2D, $21, $0F, $2C, $04, $09, $22, $22, $2D, $2C, $04, $2E; $F2A0 read script
	.byte $2D, $2C, $08, $00, $02, $20, $2D, $21, $0F, $2C, $02, $08, $41, $41, $2D, $08; $F2B0 read script
	.byte $00, $80, $21, $0F, $08, $00, $20, $21, $0F, $08, $00, $08, $21, $0F, $08, $00; $F2C0 read script
	.byte $02, $21, $0F, $08, $80, $00, $21, $0F, $08, $20, $00, $21, $0F, $08, $08, $00; $F2D0 read script
	.byte $21, $0F, $08, $02, $00, $21, $0F, $08, $21, $00, $21, $0F, $08, $00, $82, $21; $F2E0 read script
	.byte $0F, $08, $11, $82, $2C, $08, $00, $02, $20, $2D, $21, $0F, $2C, $20, $2E, $2D; $F2F0 read script
	.byte $30, $FE, $30, $05, $29, $2C, $04, $2E, $2D, $0E, $2A, $23, $01, $23, $00, $21; $F300 read script
	.byte $03, $2B, $29, $25, $30, $FE, $26, $02, $27, $00, $27, $01, $27, $02, $27, $03; $F310 read script
	.byte $23, $08, $2C, $08, $2E, $2D, $23, $01, $28, $30, $03, $2C, $04, $2E, $2D, $11; $F320 read script
	.byte $02, $23, $01, $23, $01, $23, $01, $23, $01, $23, $01, $23, $01, $23, $01, $23; $F330 read script
	.byte $01, $2C, $04, $2E, $2D, $23, $01, $23, $01, $23, $01, $2B, $21, $0F, $2C, $08; $F340 read script
	.byte $02, $01, $80, $2D, $21, $0F, $2C, $04, $2E, $2D, $2C, $01, $0B, $02, $40, $2D; $F350 read script
	.byte $2C, $04, $2E, $2D, $2C, $01, $0C, $02, $20, $2D, $2C, $08, $00, $02, $20, $2D; $F360 read script
	.byte $2C, $04, $2E, $2D, $2C, $01, $0C, $20, $08, $2D, $2C, $04, $2E, $2D, $2C, $04; $F370 read script
	.byte $2E, $2D, $21, $0F, $2C, $02, $08, $41, $41, $2D, $2C, $01, $0B, $04, $20, $2D; $F380 read script
	.byte $2C, $04, $2E, $2D, $21, $0F, $2C, $04, $09, $22, $22, $2D, $2C, $08, $01, $02; $F390 read script
	.byte $20, $2D, $21, $0F, $2C, $08, $06, $02, $20, $2D, $2C, $02, $2E, $2D, $21, $0F; $F3A0 read script
	.byte $2C, $01, $0C, $20, $08, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $08, $00, $02; $F3B0 read script
	.byte $20, $2D, $2C, $02, $2E, $2D, $2C, $02, $2E, $2D, $2C, $01, $0C, $02, $20, $2D; $F3C0 read script
	.byte $2C, $04, $2E, $2D, $21, $0F, $2C, $01, $0B, $04, $20, $2D, $2C, $08, $2E, $2D; $F3D0 read script
	.byte $2C, $08, $01, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $08, $00, $02, $20, $2D; $F3E0 read script
	.byte $2C, $04, $2E, $2D, $2C, $01, $0B, $02, $40, $2D, $2C, $04, $2E, $2D, $2C, $04; $F3F0 read script
	.byte $04, $01, $80, $2D, $2C, $02, $2E, $2D, $2C, $01, $0C, $40, $02, $2D, $2C, $02; $F400 read script
	.byte $2E, $2D, $21, $0F, $2C, $04, $2E, $2D, $2C, $08, $02, $01, $80, $2D, $2C, $04; $F410 read script
	.byte $2E, $2D, $21, $0F, $2C, $01, $0B, $04, $20, $2D, $2C, $04, $2E, $2D, $2C, $08; $F420 read script
	.byte $00, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $01, $0C, $20, $08, $2D, $2C, $04; $F430 read script
	.byte $2E, $2D, $2C, $08, $00, $02, $20, $2D, $21, $0F, $2C, $04, $09, $22, $22, $2D; $F440 read script
	.byte $2C, $04, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $21, $0F, $2C, $02, $08, $41; $F450 read script
	.byte $41, $2D, $08, $00, $80, $21, $0F, $08, $00, $20, $21, $0F, $08, $00, $08, $21; $F460 read script
	.byte $0F, $08, $00, $02, $21, $0F, $08, $80, $00, $21, $0F, $08, $20, $00, $21, $0F; $F470 read script
	.byte $08, $08, $00, $21, $0F, $08, $02, $00, $21, $0F, $08, $21, $00, $21, $0F, $08; $F480 read script
	.byte $00, $82, $21, $0F, $08, $11, $82, $2C, $08, $2E, $2D, $2C, $08, $00, $02, $20; $F490 read script
	.byte $2D, $2C, $08, $2E, $2D, $2C, $06, $09, $22, $22, $2D, $2C, $08, $2E, $2D, $07; $F4A0 read script
	.byte $11, $82, $2C, $20, $2E, $2D, $30, $FE, $30, $05, $29, $2C, $04, $2E, $2D, $0F; $F4B0 read script
	.byte $2A, $21, $03, $23, $01, $23, $00, $2B, $29, $25, $30, $FE, $26, $03, $27, $00; $F4C0 read script
	.byte $27, $01, $27, $02, $27, $03, $23, $08, $2C, $08, $2E, $2D, $23, $01, $28, $30; $F4D0 read script
	.byte $04, $2C, $04, $2E, $2D, $11, $03, $23, $01, $23, $01, $23, $01, $23, $01, $23; $F4E0 read script
	.byte $01, $23, $01, $23, $01, $23, $01, $2C, $08, $2E, $2D, $23, $01, $23, $01, $23; $F4F0 read script
	.byte $01, $2B, $08, $00, $80, $21, $0F, $08, $00, $20, $21, $0F, $08, $00, $08, $21; $F500 read script
	.byte $0F, $08, $00, $02, $21, $0F, $08, $80, $00, $21, $0F, $08, $20, $00, $21, $0F; $F510 read script
	.byte $08, $08, $00, $21, $0F, $08, $02, $00, $21, $0F, $08, $21, $00, $21, $0F, $08; $F520 read script
	.byte $00, $82, $21, $0F, $08, $11, $82, $23, $02, $21, $0F, $2C, $04, $04, $01, $80; $F530 read script
	.byte $2D, $2C, $02, $2E, $2D, $2C, $08, $01, $02, $20, $2D, $2C, $04, $2E, $2D, $2C; $F540 read script
	.byte $01, $0B, $04, $20, $2D, $2C, $08, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $2C; $F550 read script
	.byte $04, $2E, $2D, $2C, $01, $0B, $02, $40, $2D, $2C, $04, $2E, $2D, $2C, $01, $0C; $F560 read script
	.byte $40, $02, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $08, $02, $01, $80, $2D, $2C; $F570 read script
	.byte $04, $2E, $2D, $2C, $01, $0B, $02, $40, $2D, $2C, $04, $2E, $2D, $2C, $01, $0C; $F580 read script
	.byte $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $2C, $04, $2E; $F590 read script
	.byte $2D, $2C, $01, $0C, $20, $08, $2D, $2C, $04, $2E, $2D, $2C, $04, $2E, $2D, $21; $F5A0 read script
	.byte $0F, $2C, $02, $08, $41, $41, $2D, $2C, $01, $0B, $04, $20, $2D, $2C, $04, $2E; $F5B0 read script
	.byte $2D, $21, $0F, $2C, $04, $09, $22, $22, $2D, $2C, $08, $01, $02, $20, $2D, $21; $F5C0 read script
	.byte $0F, $2C, $08, $06, $02, $20, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $01, $0C; $F5D0 read script
	.byte $20, $08, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $08, $00, $02, $20, $2D, $2C; $F5E0 read script
	.byte $02, $2E, $2D, $2C, $02, $2E, $2D, $2C, $01, $0C, $02, $20, $2D, $2C, $04, $2E; $F5F0 read script
	.byte $2D, $21, $0F, $2C, $04, $2E, $2D, $2C, $08, $02, $01, $80, $2D, $2C, $04, $2E; $F600 read script
	.byte $2D, $21, $0F, $2C, $01, $0B, $04, $20, $2D, $2C, $04, $2E, $2D, $2C, $08, $00; $F610 read script
	.byte $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $01, $0C, $20, $08, $2D, $2C, $04, $2E; $F620 read script
	.byte $2D, $2C, $08, $00, $02, $20, $2D, $21, $0F, $2C, $04, $09, $22, $22, $2D, $2C; $F630 read script
	.byte $04, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $21, $0F, $2C, $02, $08, $41, $41; $F640 read script
	.byte $2D, $08, $00, $80, $21, $0F, $08, $00, $20, $21, $0F, $08, $00, $08, $21, $0F; $F650 read script
	.byte $08, $00, $02, $21, $0F, $08, $80, $00, $21, $0F, $08, $20, $00, $21, $0F, $08; $F660 read script
	.byte $08, $00, $21, $0F, $08, $02, $00, $21, $0F, $08, $21, $00, $21, $0F, $08, $00; $F670 read script
	.byte $82, $21, $0F, $08, $11, $82, $2C, $08, $2E, $2D, $2C, $08, $00, $02, $20, $2D; $F680 read script
	.byte $2C, $08, $2E, $2D, $2C, $06, $09, $22, $22, $2D, $2C, $08, $2E, $2D, $07, $11; $F690 read script
	.byte $82, $2C, $20, $2E, $2D, $30, $FE, $30, $05, $29, $2C, $04, $2E, $2D, $10, $2A; $F6A0 read script
	.byte $23, $01, $2C, $20, $2E, $2D, $2F                       ; $F6B0 read script

GameScriptEnd:  ; first code after the script: shutdown used on EXIT
	lda #$80                    ; $F6B7
	tax                         ; $F6B9
	sei                         ; $F6BA
	lda #$00                    ; $F6BB
	sta PPUCTRL                 ; $F6BD
	sta PPUMASK                 ; $F6C0
	lda #$FF                    ; $F6C3
	sta UM_IRQMASK              ; $F6C5
	lda #$00                    ; $F6C8
	sta SND_CHN                 ; $F6CA
@loc_F6CD:
	lda PPUSTATUS               ; $F6CD
	bmi @loc_F6CD               ; $F6D0
@loc_F6D2:
	lda PPUSTATUS               ; $F6D2
	bpl @loc_F6D2               ; $F6D5
	ldy #$3F                    ; $F6D7
@loc_F6D9:
	lda #$0E                    ; $F6D9
	sta UM_PALETTE,y            ; $F6DB
	dey                         ; $F6DE
	bpl @loc_F6D9               ; $F6DF
	lda #$00                    ; $F6E1
	ldy #$00                    ; $F6E3
@loc_F6E5:
	sta a:stage_map_ptr,y       ; $F6E5
	sta ram_page_01,y           ; $F6E8
	sta oam_buf,y               ; $F6EB
	sta palette_src,y           ; $F6EE
	sta fill_x,y                ; $F6F1
	sta pshot_type,y            ; $F6F4
	sta ram_page_06,y           ; $F6F7
	sta ram_page_07,y           ; $F6FA
	sta ram_page_08,y           ; $F6FD
	sta ram_page_09,y           ; $F700
	sta ram_page_0A,y           ; $F703
	sta ram_page_0B,y           ; $F706
	sta ram_page_0C,y           ; $F709
	sta ram_page_0D,y           ; $F70C
	sta ram_page_0E,y           ; $F70F
	sta ram_page_0F,y           ; $F712
	sta ram_page_10,y           ; $F715
	sta lives_line,y            ; $F718
	sta score_p1,y              ; $F71B
	sta score_tiles,y           ; $F71E
	sta ram_page_14,y           ; $F721
	sta ram_page_15,y           ; $F724
	sta ram_page_16,y           ; $F727
	sta ram_page_17,y           ; $F72A
	sta snd_pause_request,y     ; $F72D
	sta ram_page_19,y           ; $F730
	sta ram_page_1A,y           ; $F733
	sta ram_page_1B,y           ; $F736
	sta ram_page_1C,y           ; $F739
	sta ram_page_1D,y           ; $F73C
	sta ram_page_1E,y           ; $F73F
	sta ram_page_1F,y           ; $F742
	iny                         ; $F745
	bne @loc_F6E5               ; $F746
	lda #$63                    ; $F748
	sta stage_map_ptr           ; $F74A
	lda #$F7                    ; $F74C
	sta stage_map_ptr+1         ; $F74E
	ldy #$00                    ; $F750
@loc_F752:
	lda (stage_map_ptr),y       ; $F752
	sta a:stage_screens_ptr,y   ; $F754
	iny                         ; $F757
	tya                         ; $F758
	clc                         ; $F759
	adc #$63                    ; $F75A
	cmp #$AA                    ; $F75C
	bne @loc_F752               ; $F75E
	jmp a:stage_screens_ptr     ; $F760
ExitToMenuStub:  ; copied to RAM $0002 and run: sets $4026/$4040-$4047 for the host menu, then jmp ($FFFC)
	.byte $8A, $29, $E0, $8D, $26, $40, $8A, $0A, $0A, $0A, $18, $69, $00, $8D, $40, $40; $F763 read
	.byte $18, $69, $01, $8D, $41, $40, $18, $69, $01, $8D, $42, $40, $18, $69, $01, $8D; $F773 read
	.byte $43, $40, $18, $69, $01, $8D, $44, $40, $18, $69, $01, $8D, $45, $40, $18, $69; $F783 read
	.byte $01, $8D, $46, $40, $18, $69, $01, $8D, $47, $40, $AD, $FC, $FF, $85, $00, $AD; $F793 read
	.byte $FD, $FF, $85, $01, $6C, $00, $00                       ; $F7A3 read

ClearOAM:  ; all sprites to Y=$F8, then OAM DMA
	ldx #$00                    ; $F7AA
@loc_F7AC:
	lda #$F8                    ; $F7AC
	sta oam_buf,x               ; $F7AE
	inx                         ; $F7B1
	inx                         ; $F7B2
	inx                         ; $F7B3
	inx                         ; $F7B4
	cpx #$00                    ; $F7B5
	bne @loc_F7AC               ; $F7B7
	lda #$02                    ; $F7B9
	sta OAMDMA                  ; $F7BB
	rts                         ; $F7BE
	.byte $60                                                     ; $F7BF unread

AdvanceOAMRotation:  ; sprite-slot rotation for flicker ($5E/$5F, step $C4)
	lda oam_rotation            ; $F7C0
	clc                         ; $F7C2
	adc #$4C                    ; $F7C3
	and #$FC                    ; $F7C5
	sta oam_rotation            ; $F7C7
	sec                         ; $F7C9
	sbc #$C4                    ; $F7CA
	sta oam_index               ; $F7CC
	rts                         ; $F7CE

DrawMetasprite_Full:
	rts                         ; $F7CF

DrawMetasprite:  ; ($16) = metasprite: [dy tile attr dx]... $80; pos $56/$58, tile+$35, attr+$36
	lda spr_count               ; $F7D0
	cmp #$40                    ; $F7D2
	bcs DrawMetasprite_Full     ; $F7D4
	lda #$00                    ; $F7D6
	sta spr_x+1                 ; $F7D8
	sta spr_y+1                 ; $F7DA
	lda draw_x                  ; $F7DC
	sta spr_x                   ; $F7DE
	lda draw_y                  ; $F7E0
	sta spr_y                   ; $F7E2
	ldy #$00                    ; $F7E4
@loc_F7E6:
	ldx oam_index               ; $F7E6
	lda (ptr16),y               ; $F7E8
	cmp #$80                    ; $F7EA
	beq DrawMetasprite_Full     ; $F7EC
	bcs @loc_F809               ; $F7EE
	lda spr_y                   ; $F7F0
	clc                         ; $F7F2
	adc (ptr16),y               ; $F7F3
	sta spr_piece_y             ; $F7F5
	lda spr_y+1                 ; $F7F7
	adc #$00                    ; $F7F9
	bne @loc_F81C               ; $F7FB
	lda spr_piece_y             ; $F7FD
	cmp #$F0                    ; $F7FF
	bcc @loc_F806               ; $F801
	jmp @loc_F81C               ; $F803  ; (not seen executing)
@loc_F806:
	jmp @loc_F856               ; $F806
@loc_F809:
	lda spr_y                   ; $F809
	clc                         ; $F80B
	adc (ptr16),y               ; $F80C
	sta spr_piece_y             ; $F80E
	lda spr_y+1                 ; $F810
	adc #$FF                    ; $F812
	bne @loc_F81C               ; $F814
	lda spr_piece_y             ; $F816
	cmp #$F0                    ; $F818
	bcc @loc_F806               ; $F81A
@loc_F81C:
	iny                         ; $F81C
	iny                         ; $F81D
	iny                         ; $F81E
	iny                         ; $F81F
	jmp @loc_F7E6               ; $F820
@loc_F823:
	sta oam_buf,x               ; $F823
	dex                         ; $F826
	dey                         ; $F827
	lda (ptr16),y               ; $F828
	clc                         ; $F82A
	adc spr_attr_add            ; $F82B
	and #$DF                    ; $F82D
	sta oam_buf,x               ; $F82F
	cmp #$FE                    ; $F832
	bne @loc_F836               ; $F834
@loc_F836:
	dey                         ; $F836
	dex                         ; $F837
	lda (ptr16),y               ; $F838
	clc                         ; $F83A
	adc spr_tile_base           ; $F83B
	sta oam_buf,x               ; $F83D
	iny                         ; $F840
	iny                         ; $F841
	iny                         ; $F842
	lda oam_index               ; $F843
	clc                         ; $F845
	adc #$C4                    ; $F846
	sta oam_index               ; $F848
	lda spr_count               ; $F84A
	clc                         ; $F84C
	adc #$01                    ; $F84D
	sta spr_count               ; $F84F
	cmp #$40                    ; $F851
	bne @loc_F7E6               ; $F853
	rts                         ; $F855
@loc_F856:
	lda spr_piece_y             ; $F856
	sta oam_buf,x               ; $F858
	inx                         ; $F85B
	inx                         ; $F85C
	inx                         ; $F85D
	iny                         ; $F85E
	iny                         ; $F85F
	iny                         ; $F860
	lda (ptr16),y               ; $F861
	sta spr_piece_x             ; $F863
	cmp #$80                    ; $F865
	bcs @loc_F87F               ; $F867
	lda spr_x                   ; $F869
	clc                         ; $F86B
	adc (ptr16),y               ; $F86C
	sta spr_piece_x             ; $F86E
	lda spr_x+1                 ; $F870
	adc #$00                    ; $F872
	bne @loc_F892               ; $F874
	lda spr_piece_x             ; $F876
	cmp #$F9                    ; $F878
	bcc @loc_F823               ; $F87A
	jmp @loc_F892               ; $F87C
@loc_F87F:
	lda spr_x                   ; $F87F
	clc                         ; $F881
	adc (ptr16),y               ; $F882
	sta spr_piece_x             ; $F884
	lda spr_x+1                 ; $F886
	adc #$FF                    ; $F888
	bne @loc_F892               ; $F88A
	lda spr_piece_x             ; $F88C
	cmp #$F9                    ; $F88E
	bcc @loc_F823               ; $F890
@loc_F892:
	iny                         ; $F892
	jmp @loc_F7E6               ; $F893

HideRemainingSprites_Done:
	rts                         ; $F896

HideRemainingSprites:
	lda spr_count               ; $F897
	cmp #$40                    ; $F899
	bcs HideRemainingSprites_Done; $F89B
	ldx oam_index               ; $F89D
	lda #$F8                    ; $F89F
	sta oam_buf,x               ; $F8A1
	lda oam_index               ; $F8A4
	clc                         ; $F8A6
	adc #$C4                    ; $F8A7
	sta oam_index               ; $F8A9
	lda spr_count               ; $F8AB
	clc                         ; $F8AD
	adc #$01                    ; $F8AE
	sta spr_count               ; $F8B0
	jmp HideRemainingSprites    ; $F8B2

ReadJoypads:  ; joy_held, joy_pressed, joy_prev for both pads
	ldx #$00                    ; $F8B5
	lda #$00                    ; $F8B7
	sta joy_held,x              ; $F8B9
	jsr ReadJoypad              ; $F8BB
	lda joy_prev,x              ; $F8BE
	eor joy_held,x              ; $F8C0
	and joy_held,x              ; $F8C2
	sta joy_pressed,x           ; $F8C4
	lda joy_held,x              ; $F8C6
	sta joy_prev,x              ; $F8C8
	ldx #$01                    ; $F8CA
	lda #$00                    ; $F8CC
	sta joy_held,x              ; $F8CE
	jsr ReadJoypad              ; $F8D0
	lda joy_prev,x              ; $F8D3
	eor joy_held,x              ; $F8D5
	and joy_held,x              ; $F8D7
	sta joy_pressed,x           ; $F8D9
	lda joy_held,x              ; $F8DB
	sta joy_prev,x              ; $F8DD
	lda joy_held                ; $F8DF
	ora joy_held_p2             ; $F8E1
	sta joy_held                ; $F8E3
	sta joy_held_p2             ; $F8E5
	lda joy_prev                ; $F8E7
	ora joy_prev_p2             ; $F8E9
	sta joy_prev                ; $F8EB
	sta joy_prev_p2             ; $F8ED
	lda joy_pressed             ; $F8EF
	ora joy_pressed_p2          ; $F8F1
	sta joy_pressed             ; $F8F3
	sta joy_pressed_p2          ; $F8F5
	rts                         ; $F8F7

ReadJoypad:
	lda #$01                    ; $F8F8
	sta JOY1                    ; $F8FA
	lda #$00                    ; $F8FD
	sta JOY1                    ; $F8FF
	ldy #$08                    ; $F902
@loc_F904:
	lda JOY1,x                  ; $F904
	lsr a                       ; $F907
	rol joy_held,x              ; $F908
	and #$01                    ; $F90A
	ora joy_held,x              ; $F90C
	sta joy_held,x              ; $F90E
	dey                         ; $F910
	bne @loc_F904               ; $F911
	rts                         ; $F913

WaitVBlank:  ; polls PPUSTATUS (used while the NMI is off)
	lda PPUSTATUS               ; $F914
	bmi WaitVBlank              ; $F917
@loc_F919:
	lda PPUSTATUS               ; $F919
	bpl @loc_F919               ; $F91C
	rts                         ; $F91E

FadeIn:  ; steps palette_buf towards palette_src, $0380 frames per step
	lda #$00                    ; $F91F
	sta fade_changed            ; $F921
@loc_F924:
	lda fade_delay              ; $F924
	sta fade_timer              ; $F927
@loc_F92A:
	jsr WaitVBlank              ; $F92A
	lda #$02                    ; $F92D
	sta OAMDMA                  ; $F92F
	jsr MaybeUploadPalette      ; $F932
	dec fade_timer              ; $F935
	bne @loc_F92A               ; $F938
	ldx #$00                    ; $F93A
	ldy #$00                    ; $F93C
@loc_F93E:
	lda palette_src,y           ; $F93E
	cmp palette_buf,y           ; $F941
	bne @loc_F949               ; $F944
	jmp @loc_F96B               ; $F946
@loc_F949:
	lda palette_buf,y           ; $F949
	sec                         ; $F94C
	sbc palette_src,y           ; $F94D
	and #$0F                    ; $F950
	beq @loc_F95F               ; $F952
	lda palette_src,y           ; $F954
	and #$0F                    ; $F957
	sta palette_buf,y           ; $F959
	jmp @loc_F968               ; $F95C
@loc_F95F:
	lda palette_buf,y           ; $F95F
	clc                         ; $F962
	adc #$10                    ; $F963
	sta palette_buf,y           ; $F965
@loc_F968:
	inc fade_changed            ; $F968
@loc_F96B:
	inx                         ; $F96B
	iny                         ; $F96C
	cpy #$40                    ; $F96D
	bcs @loc_F974               ; $F96F
	jmp @loc_F93E               ; $F971
@loc_F974:
	lda fade_changed            ; $F974
	beq @loc_F981               ; $F977
	lda #$01                    ; $F979
	sta fade_changed            ; $F97B
	jmp @loc_F924               ; $F97E
@loc_F981:
	rts                         ; $F981

FadeOut:  ; steps palette_buf towards black
	lda #$00                    ; $F982
	sta fade_changed            ; $F984
@loc_F987:
	lda fade_delay              ; $F987
	sta fade_timer              ; $F98A
@loc_F98D:
	jsr WaitVBlank              ; $F98D
	lda #$02                    ; $F990
	sta OAMDMA                  ; $F992
	jsr MaybeUploadPalette      ; $F995
	dec fade_timer              ; $F998
	bne @loc_F98D               ; $F99B
	ldy #$00                    ; $F99D
	ldx #$00                    ; $F99F
@loc_F9A1:
	lda palette_buf,y           ; $F9A1
	cmp #$0D                    ; $F9A4
	beq @loc_F9C3               ; $F9A6
	lda palette_buf,y           ; $F9A8
	cmp #$10                    ; $F9AB
	bcc @loc_F9BB               ; $F9AD
	lda palette_buf,y           ; $F9AF
	sec                         ; $F9B2
	sbc #$10                    ; $F9B3
	sta palette_buf,y           ; $F9B5
	jmp @loc_F9C0               ; $F9B8
@loc_F9BB:
	lda #$0D                    ; $F9BB
	sta palette_buf,y           ; $F9BD
@loc_F9C0:
	inc fade_changed            ; $F9C0
@loc_F9C3:
	inx                         ; $F9C3
	iny                         ; $F9C4
	cpy #$40                    ; $F9C5
	bcs @loc_F9CC               ; $F9C7
	jmp @loc_F9A1               ; $F9C9
@loc_F9CC:
	lda fade_changed            ; $F9CC
	beq @loc_F9D9               ; $F9CF
	lda #$01                    ; $F9D1
	sta fade_changed            ; $F9D3
	jmp @loc_F987               ; $F9D6
@loc_F9D9:
	rts                         ; $F9D9

MaybeUploadPalette:
	lsr fade_changed            ; $F9DA
	bcc @loc_F9E2               ; $F9DD
	jsr UploadPaletteDirect     ; $F9DF
@loc_F9E2:
	rts                         ; $F9E2

UploadPaletteDirect:
	ldx #$00                    ; $F9E3
@loc_F9E5:
	lda palette_buf,x           ; $F9E5
	sta UM_PALETTE,x            ; $F9E8
	inx                         ; $F9EB
	cpx #$40                    ; $F9EC
	bne @loc_F9E5               ; $F9EE
	rts                         ; $F9F0

CopyBytesAddBrightness:  ; ($1A) -> ($1C), $1E/$1F+1 bytes, + $0991 each
	ldy #$00                    ; $F9F1
@loc_F9F3:
	lda (copy_src_ptr),y        ; $F9F3
	clc                         ; $F9F5
	adc brightness              ; $F9F6
	sta (copy_dest_ptr),y       ; $F9F9
	jsr IncPtr1A                ; $F9FB
	jsr IncPtr1C                ; $F9FE
	lda copy_count              ; $FA01
	sec                         ; $FA03
	sbc #$01                    ; $FA04
	sta copy_count              ; $FA06
	lda copy_count+1            ; $FA08
	sbc #$00                    ; $FA0A
	sta copy_count+1            ; $FA0C
	bcs @loc_F9F3               ; $FA0E
	rts                         ; $FA10

IncPtr1A:
	inc copy_src_ptr            ; $FA11
	bne @loc_FA17               ; $FA13
	inc copy_src_ptr+1          ; $FA15
@loc_FA17:
	rts                         ; $FA17

IncPtr1C:
	inc copy_dest_ptr           ; $FA18
	bne @loc_FA1E               ; $FA1A
	inc copy_dest_ptr+1         ; $FA1C  ; (not seen executing)
@loc_FA1E:
	rts                         ; $FA1E
	.byte $A0, $00, $8A, $91, $1C, $20, $18, $FA, $A5, $1E, $38, $E9, $01, $85, $1E, $A5; $FA1F unread
	.byte $1F, $E9, $00, $85, $1F, $B0, $EB, $60                  ; $FA2F unread

RunDMAList_Done:
	rts                         ; $FA37

RunDMAList:  ; ($16) = list of 7-byte entries [bank srclo srchi dstlo dsthi lenlo lenhi], $FF ends
	ldy #$00                    ; $FA38
@loc_FA3A:
	lda (ptr16),y               ; $FA3A
	cmp #$FF                    ; $FA3C
	beq RunDMAList_Done         ; $FA3E
	sta dma_bank                ; $FA40
	iny                         ; $FA42
	lda (ptr16),y               ; $FA43
	sta UM_DMASRC_LO            ; $FA45
	iny                         ; $FA48
	lda (ptr16),y               ; $FA49
	jsr DMASourceInPage         ; $FA4B
	sta UM_DMASRC_HI            ; $FA4E
	iny                         ; $FA51
	lda (ptr16),y               ; $FA52
	sta UM_DMADST_LO            ; $FA54
	iny                         ; $FA57
	lda (ptr16),y               ; $FA58
	sta UM_DMADST_HI            ; $FA5A
	iny                         ; $FA5D
	lda (ptr16),y               ; $FA5E
	sta UM_DMALEN_LO            ; $FA60
	iny                         ; $FA63
	lda (ptr16),y               ; $FA64
	sta UM_DMALEN_HI            ; $FA66
	iny                         ; $FA69
	lda dma_bank                ; $FA6A
	lsr a                       ; $FA6C
	lsr a                       ; $FA6D
	pha                         ; $FA6E
	lda prg_base                ; $FA6F
	lsr a                       ; $FA72
	lsr a                       ; $FA73
	lsr a                       ; $FA74
	sta dma_page_tmp            ; $FA75
	pla                         ; $FA77
	clc                         ; $FA78
	adc dma_page_tmp            ; $FA79
	sta UM_DMAPAGE              ; $FA7B
	lda #$C0                    ; $FA7E
	sta UM_DMACTRL              ; $FA80
	jsr WaitVBlank              ; $FA83
	jmp @loc_FA3A               ; $FA86

PrepareDMAEntry:  ; first entry of ($16), not started
	ldy #$00                    ; $FA89
	lda (ptr16),y               ; $FA8B
	cmp #$FF                    ; $FA8D
	bne LoadDMAEntry            ; $FA8F
	rts                         ; $FA91  ; (not seen executing)

LoadDMAEntry:
	sta dma_bank                ; $FA92
	iny                         ; $FA94
	lda (ptr16),y               ; $FA95
	sta UM_DMASRC_LO            ; $FA97
	iny                         ; $FA9A
	lda (ptr16),y               ; $FA9B
	jsr DMASourceInPage         ; $FA9D
	sta UM_DMASRC_HI            ; $FAA0
	iny                         ; $FAA3
	lda (ptr16),y               ; $FAA4
	sta UM_DMADST_LO            ; $FAA6
	iny                         ; $FAA9
	lda (ptr16),y               ; $FAAA
	sta UM_DMADST_HI            ; $FAAC
	iny                         ; $FAAF
	lda (ptr16),y               ; $FAB0
	sta UM_DMALEN_LO            ; $FAB2
	iny                         ; $FAB5
	lda (ptr16),y               ; $FAB6
	sta UM_DMALEN_HI            ; $FAB8
	iny                         ; $FABB
	rts                         ; $FABC
	.byte $AD, $48, $40, $30, $FB, $60                            ; $FABD unread

DMASourceInPage:  ; srchi += (bank & 3) * $20
	pha                         ; $FAC3
	lda dma_bank                ; $FAC4
	and #$03                    ; $FAC6
	tax                         ; $FAC8
	pla                         ; $FAC9
@loc_FACA:
	dex                         ; $FACA
	cpx #$FF                    ; $FACB
	beq @loc_FAD5               ; $FACD
	clc                         ; $FACF
	adc #$20                    ; $FAD0
	jmp @loc_FACA               ; $FAD2
@loc_FAD5:
	rts                         ; $FAD5

Unref_FAD6:
	tya                         ; $FAD6  ; (not seen executing)
	pha                         ; $FAD7  ; (not seen executing)
	ldy #$00                    ; $FAD8  ; (not seen executing)
	lda (copy_src_ptr),y        ; $FADA  ; (not seen executing)
	ldy #$03                    ; $FADC  ; (not seen executing)
	clc                         ; $FADE  ; (not seen executing)
	adc (copy_src_ptr),y        ; $FADF  ; (not seen executing)
	ldy #$00                    ; $FAE1  ; (not seen executing)
	sta (copy_src_ptr),y        ; $FAE3  ; (not seen executing)
	ldy #$04                    ; $FAE5  ; (not seen executing)
	lda (copy_src_ptr),y        ; $FAE7  ; (not seen executing)
	ldy #$01                    ; $FAE9  ; (not seen executing)
	adc (copy_src_ptr),y        ; $FAEB  ; (not seen executing)
	sta (copy_src_ptr),y        ; $FAED  ; (not seen executing)
	ldy #$04                    ; $FAEF  ; (not seen executing)
	lda (copy_src_ptr),y        ; $FAF1  ; (not seen executing)
	bpl @loc_FAFA               ; $FAF3  ; (not seen executing)
	lda #$FF                    ; $FAF5  ; (not seen executing)
	jmp @loc_FAFC               ; $FAF7  ; (not seen executing)
@loc_FAFA:
	lda #$00                    ; $FAFA  ; (not seen executing)
@loc_FAFC:
	ldy #$02                    ; $FAFC  ; (not seen executing)
	adc (copy_src_ptr),y        ; $FAFE  ; (not seen executing)
	sta (copy_src_ptr),y        ; $FB00  ; (not seen executing)
	pla                         ; $FB02  ; (not seen executing)
	tay                         ; $FB03  ; (not seen executing)
	rts                         ; $FB04  ; (not seen executing)
	.byte $A9, $80, $38, $E5, $80, $85, $1A, $A9, $00, $85, $1B, $85, $1D, $A9, $78, $85; $FB05 unread
	.byte $1C, $A9, $07, $85, $1E, $A9, $00, $85, $1F, $A9, $00, $8D, $91, $09, $20, $F1; $FB15 unread
	.byte $F9, $A5, $81, $C9, $02, $F0, $01, $60, $A2, $00, $B5, $78, $D0, $0A, $E8, $E4; $FB25 unread
	.byte $80, $D0, $F7, $A9, $30, $85, $78, $60, $8A, $48, $85, $1E, $18, $69, $78, $85; $FB35 unread
	.byte $1A, $A9, $00, $85, $1B, $A9, $78, $85, $1C, $A9, $00, $85, $1D, $A5, $80, $18; $FB45 unread
	.byte $E5, $1E, $85, $1E, $A9, $00, $85, $1F, $A9, $30, $8D, $91, $09, $20, $F1, $F9; $FB55 unread
	.byte $68, $85, $1E, $F0, $09, $C6, $1E, $A2, $00, $86, $1F, $20, $1F, $FA, $60, $A5; $FB65 unread
	.byte $81, $F0, $05, $C9, $01, $F0, $10, $60, $A2, $00, $B5, $78, $18, $69, $30, $95; $FB75 unread
	.byte $78, $E8, $E4, $80, $D0, $F4, $60, $A0, $00, $A2, $00, $B5, $78, $D0, $0E, $C0; $FB85 unread
	.byte $01, $F0, $0A, $E4, $80, $F0, $06, $E8, $E4, $80, $D0, $EF, $60, $18, $69, $30; $FB95 unread
	.byte $95, $78, $A0, $01, $4C, $9C, $FB, $AE, $C0, $01, $A0, $00, $A5, $82, $9D, $00; $FBA5 unread
	.byte $01, $E8, $98, $18, $65, $83, $9D, $00, $01, $E8, $B9, $78, $00, $D0, $02, $A9; $FBB5 unread
	.byte $20, $9D, $00, $01, $E8, $C8, $EE, $C0, $01, $EE, $C0, $01, $EE, $C0, $01, $C4; $FBC5 unread
	.byte $80, $D0, $D9, $60, $A9, $FF, $8D, $00, $01, $60, $A0, $00, $B9, $00, $01, $C9; $FBD5 unread
	.byte $FF, $F0, $F1, $8D, $06, $20, $C8, $B9, $00, $01, $8D, $06, $20, $C8, $B9, $00; $FBE5 unread
	.byte $01, $8D, $07, $20, $C8, $4C, $E1, $FB, $A9, $10, $85, $74, $A9, $27, $85, $75; $FBF5 unread
	.byte $20, $9C, $FC, $A5, $76, $85, $7C, $A5, $77, $85, $7D, $A9, $E8, $85, $74, $A9; $FC05 unread
	.byte $03, $85, $75, $20, $9C, $FC, $A5, $70, $85, $78, $20, $8D, $FC, $A9, $64, $85; $FC15 unread
	.byte $74, $A9, $00, $85, $75, $20, $9C, $FC, $A5, $70, $85, $79, $20, $8D, $FC, $A9; $FC25 unread
	.byte $0A, $85, $74, $A9, $00, $85, $75, $20, $9C, $FC, $A5, $70, $85, $7A, $A5, $76; $FC35 unread
	.byte $85, $7B, $A9, $00, $85, $72, $85, $73, $A5, $7C, $85, $70, $A5, $7D, $85, $71; $FC45 unread
	.byte $A9, $E8, $85, $74, $A9, $03, $85, $75, $20, $9C, $FC, $A5, $70, $85, $7C, $20; $FC55 unread
	.byte $8D, $FC, $A9, $64, $85, $74, $A9, $00, $85, $75, $20, $9C, $FC, $A5, $70, $85; $FC65 unread
	.byte $7D, $20, $8D, $FC, $A9, $0A, $85, $74, $A9, $00, $85, $75, $20, $9C, $FC, $A5; $FC75 unread
	.byte $70, $85, $7E, $A5, $76, $85, $7F, $60, $A9, $00, $85, $72, $85, $73, $A5, $76; $FC85 unread
	.byte $85, $70, $A5, $77, $85, $71, $60, $A9, $00, $85, $78, $85, $79, $A2, $20, $18; $FC95 unread
	.byte $26, $70, $26, $71, $26, $72, $26, $73, $26, $78, $26, $79, $B0, $10, $A5, $79; $FCA5 unread
	.byte $C5, $75, $F0, $04, $90, $15, $B0, $06, $A5, $78, $C5, $74, $90, $0D, $A5, $78; $FCB5 unread
	.byte $E5, $74, $85, $78, $A5, $79, $E5, $75, $85, $79, $38, $26, $70, $26, $71, $26; $FCC5 unread
	.byte $72, $26, $73, $CA, $D0, $D2, $60                       ; $FCD5 unread

Multiply8x8:  ; $70 * $74 -> $78/$79
	lda #$00                    ; $FCDC
	sta mul_result              ; $FCDE
	ldx #$08                    ; $FCE0
@loc_FCE2:
	lsr mul_a                   ; $FCE2
	bcc @loc_FCE9               ; $FCE4
	clc                         ; $FCE6
	adc mul_b                   ; $FCE7
@loc_FCE9:
	ror a                       ; $FCE9
	ror mul_result              ; $FCEA
	dex                         ; $FCEC
	bne @loc_FCE2               ; $FCED
	sta mul_result+1            ; $FCEF
	rts                         ; $FCF1
	.byte $A5, $20, $0A, $0A, $85, $21, $0A, $0A, $18, $65, $21, $38, $65, $20, $85, $20; $FCF2 unread
	.byte $60                                                     ; $FD02 unread

SelectBank0:  ; page 8K bank 0 (master tables) into $8000
	lda #$00                    ; $FD03
	jmp SetPrgBank              ; $FD05

SelectModuleBank:  ; page the current module's bank ($45) into $8000
	lda module_bank             ; $FD08
	jmp SetPrgBank              ; $FD0A

SetPrgBank:  ; A = 8K bank number; writes UM_PRG0/UM_PRG1 (+ base $09A6)
	sta cur_bank                ; $FD0D
	asl a                       ; $FD0F
	clc                         ; $FD10
	adc prg_base                ; $FD11
	sta UM_PRG0                 ; $FD14
	clc                         ; $FD17
	adc #$01                    ; $FD18
	sta UM_PRG1                 ; $FD1A
	rts                         ; $FD1D
	.byte $00, $01, $02, $03, $8A, $9D, $1E, $FD, $60, $00, $00, $00, $00, $00, $00, $00; $FD1E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FD2E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FD3E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FD4E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FD5E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FD6E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FD7E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FD8E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FD9E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FDAE unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FDBE unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FDCE unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FDDE unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FDEE unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FDFE unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FE0E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FE1E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FE2E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FE3E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FE4E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FE5E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FE6E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FE7E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FE8E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FE9E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FEAE unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FEBE unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FECE unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FEDE unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FEEE unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FEFE unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FF0E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FF1E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FF2E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FF3E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FF4E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FF5E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FF6E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FF7E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FF8E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FF9E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FFAE unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FFBE unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FFCE unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FFDE unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FFEE unread
Vectors:
	.byte $99, $DB, $B4, $E4, $8C, $E5                            ; $FFFA read

