; BANK_1E: ROM chunks $1E, $1F
.include "symbols.inc"
.include "globals.inc"
.segment "BANK_1E"

; ROM chunk $1E  file offset $3C010-$3E00F  mapped at $C000-$DFFF
; fixed bank
; coverage: 5674 code bytes (5284 seen executing), 1042 data bytes read, 0 gfx, 1474 never touched


SelectBank0:  ; VT_PRG0 = $3C (bank $1C: master tables)
	lda #$3C                    ; $C000
	sta $40                     ; $C002
	sta VT_PRG0                 ; $C004
	rts                         ; $C007

SelectModuleBank:
	lda $45                     ; $C008
	sta $40                     ; $C00A
	sta VT_PRG0                 ; $C00C
	rts                         ; $C00F

RunModule:  ; = UM6578 $C000: load module $44 (palette, VRAM list, CHR bank list), call its init then main through pushed return addresses
	sei                         ; $C010
	lda ppuctrl_shadow          ; $C011
	and #$7F                    ; $C013
	sta PPUCTRL                 ; $C015
	lda #$00                    ; $C018
	sta PPUMASK                 ; $C01A
	lda #$00                    ; $C01D
	lda PPUSTATUS               ; $C01F
	lda $60                     ; $C022
	sta $64                     ; $C024
	lda $62                     ; $C026
	sta $65                     ; $C028
	lda $68                     ; $C02A
	sta $6C                     ; $C02C
	lda $6A                     ; $C02E
	sta $6D                     ; $C030
	jsr SelectBank0             ; $C032
	lda $44                     ; $C035
	tay                         ; $C037
	lda $8000,y                 ; $C038
	sta $45                     ; $C03B
	jsr LoadModulePalette       ; $C03D
	jsr LoadModuleGfxA          ; $C040
	jsr LoadModuleGfxB          ; $C043
	jsr SelectBank0             ; $C046
	lda $44                     ; $C049
	asl a                       ; $C04B
	tay                         ; $C04C
	lda #$C0                    ; $C04D
	pha                         ; $C04F
	lda #$63                    ; $C050
	pha                         ; $C052
	lda $8003,y                 ; $C053
	sta $10                     ; $C056
	lda $8004,y                 ; $C058
	sta $11                     ; $C05B
	jsr SelectModuleBank        ; $C05D
	jmp ($0010)                 ; $C060
	.byte $EA                                                     ; $C063 unread
	jsr FadeIn                  ; $C064
	jsr SelectBank0             ; $C067
	lda $44                     ; $C06A
	asl a                       ; $C06C
	tay                         ; $C06D
	lda #$C0                    ; $C06E
	pha                         ; $C070
	lda #$84                    ; $C071
	pha                         ; $C073
	lda $8009,y                 ; $C074
	sta $10                     ; $C077
	lda $800A,y                 ; $C079
	sta $11                     ; $C07C
	jsr SelectModuleBank        ; $C07E
	jmp ($0010)                 ; $C081
	.byte $EA                                                     ; $C084 unread
	jsr FadeOut                 ; $C085
	lda $64                     ; $C088
	sta $60                     ; $C08A
	lda $65                     ; $C08C
	sta $62                     ; $C08E
	lda $6C                     ; $C090
	sta $68                     ; $C092
	lda $6D                     ; $C094
	sta $6A                     ; $C096
	rts                         ; $C098

LoadModulePalette:
	lda $44                     ; $C099
	asl a                       ; $C09B
	tay                         ; $C09C
	lda $801B,y                 ; $C09D
	sta $1A                     ; $C0A0
	lda $801C,y                 ; $C0A2
	sta $1B                     ; $C0A5
	jsr SelectModuleBank        ; $C0A7

LoadPaletteFromPtr1A:  ; palette data at ($1A) -> $0300 buffer (entry used by LoadStagePalette)
	lda #$00                    ; $C0AA
	sta $1C                     ; $C0AC
	lda #$03                    ; $C0AE
	sta $1D                     ; $C0B0
	jsr WritePaletteEntryQuad   ; $C0B2
	jsr LoadBGPalette           ; $C0B5
	jsr LoadSpritePalette       ; $C0B8
	rts                         ; $C0BB

WritePaletteEntryQuad:  ; one colour into the four places the 4bpp palette needs it
	ldy #$00                    ; $C0BC
	lda ($1A),y                 ; $C0BE
	sta ($1C),y                 ; $C0C0
	ldy #$10                    ; $C0C2
	sta ($1C),y                 ; $C0C4
	ldy #$01                    ; $C0C6
	lda ($1A),y                 ; $C0C8
	ldy #$80                    ; $C0CA
	sta ($1C),y                 ; $C0CC
	ldy #$90                    ; $C0CE
	sta ($1C),y                 ; $C0D0
	rts                         ; $C0D2

LoadBGPalette:
	ldx #$01                    ; $C0D3
	lda #$02                    ; $C0D5
	sta $1E                     ; $C0D7
	lda #$01                    ; $C0D9
	sta $1F                     ; $C0DB
	jsr CopyPaletteRange        ; $C0DD
	ldx #$00                    ; $C0E0
	lda #$20                    ; $C0E2
	sta $1F                     ; $C0E4
	jsr CopyPaletteRange        ; $C0E6
	ldx #$00                    ; $C0E9
	lda #$40                    ; $C0EB
	sta $1F                     ; $C0ED
	jsr CopyPaletteRange        ; $C0EF
	ldx #$00                    ; $C0F2
	lda #$60                    ; $C0F4
	sta $1F                     ; $C0F6
	jsr CopyPaletteRange        ; $C0F8
	rts                         ; $C0FB

LoadSpritePalette:
	ldx #$01                    ; $C0FC
	lda #$82                    ; $C0FE
	sta $1E                     ; $C100
	lda #$11                    ; $C102
	sta $1F                     ; $C104
	jsr CopyPaletteRange        ; $C106
	ldx #$00                    ; $C109
	lda #$30                    ; $C10B
	sta $1F                     ; $C10D
	jsr CopyPaletteRange        ; $C10F
	ldx #$00                    ; $C112
	lda #$50                    ; $C114
	sta $1F                     ; $C116
	jsr CopyPaletteRange        ; $C118
	ldx #$00                    ; $C11B
	lda #$70                    ; $C11D
	sta $1F                     ; $C11F
	jsr CopyPaletteRange        ; $C121
	rts                         ; $C124

CopyPaletteRange:
	jsr CopyPaletteEntry        ; $C125
	inx                         ; $C128
	cpx #$10                    ; $C129
	bne CopyPaletteRange        ; $C12B
	rts                         ; $C12D

CopyPaletteEntry:  ; 2 bytes from ($1A)+$1E -> ($1C)+$1F and ($1C)+$1F+$80
	txa                         ; $C12E
	pha                         ; $C12F
	ldy $1E                     ; $C130
	lda ($1A),y                 ; $C132
	ldy $1F                     ; $C134
	sta ($1C),y                 ; $C136
	inc $1E                     ; $C138
	ldy $1E                     ; $C13A
	lda ($1A),y                 ; $C13C
	tax                         ; $C13E
	lda $1F                     ; $C13F
	clc                         ; $C141
	adc #$80                    ; $C142
	tay                         ; $C144
	txa                         ; $C145
	sta ($1C),y                 ; $C146
	inc $1E                     ; $C148
	inc $1F                     ; $C14A
	pla                         ; $C14C
	tax                         ; $C14D
	rts                         ; $C14E

LoadModuleGfxA:
	jsr SelectBank0             ; $C14F
	lda $44                     ; $C152
	asl a                       ; $C154
	tay                         ; $C155
	lda $800F,y                 ; $C156
	sta $16                     ; $C159
	lda $8010,y                 ; $C15B
	sta $17                     ; $C15E
	jsr SelectModuleBank        ; $C160
	jsr RunVRAMCopyList         ; $C163
	rts                         ; $C166

LoadModuleGfxB:
	jsr SelectBank0             ; $C167
	lda $44                     ; $C16A
	asl a                       ; $C16C
	tay                         ; $C16D
	lda $8015,y                 ; $C16E
	sta $16                     ; $C171
	lda $8016,y                 ; $C173
	sta $17                     ; $C176
	jsr SelectModuleBank        ; $C178
	jsr RunCHRBankList          ; $C17B
	rts                         ; $C17E

GameMain:  ; = UM6578 $C0B4: status bar, InitGame, per-stage setup, game loop, then ending/ranking modules
	lda #$1A                    ; $C17F
	sta videoctrl_shadow        ; $C181
	lda #$00                    ; $C184
	sta PPUMASK                 ; $C186
	sta PPUCTRL                 ; $C189
	jsr InitStatusBar           ; $C18C
	jsr InitGame                ; $C18F
@loc_C192:
	lda #$03                    ; $C192
	sta $44                     ; $C194
	lda #$00                    ; $C196
	sta PPUMASK                 ; $C198
	sta PPUCTRL                 ; $C19B
	jsr LoadStage               ; $C19E
	jsr ChangeStage             ; $C1A1
	jsr InitStatusBar           ; $C1A4
	lda #$1A                    ; $C1A7
	sta VT_VIDEOCTRL            ; $C1A9
	sta videoctrl_shadow        ; $C1AC
	lda #$A0                    ; $C1AF
	sta ppuctrl_shadow          ; $C1B1
	sta PPUCTRL                 ; $C1B3
	lda #$00                    ; $C1B6
	sta $31                     ; $C1B8
	sta frame_ready             ; $C1BA
	lda #$01                    ; $C1BD
	sta split_irq_enabled       ; $C1BF
	cli                         ; $C1C2
@loc_C1C3:
	jsr WaitForNMI              ; $C1C3
	jsr UpdateRandom            ; $C1C6
	jsr ReadJoypads             ; $C1C9
	jsr CheckPause              ; $C1CC
	jsr UpdateScroll            ; $C1CF
	jsr BuildRowDMABuffer       ; $C1D2
	jsr UpdatePPUScroll         ; $C1D5
	jsr BuildStatusBar          ; $C1D8
	lda #$00                    ; $C1DB
	sta $55                     ; $C1DD
	jsr AdvanceOAMRotation      ; $C1DF
	jsr HandlePause             ; $C1E2
	jsr RunObjectPhase          ; $C1E5
	jsr HideRemainingSprites    ; $C1E8
	jsr CheckCollisions         ; $C1EB
	jsr ScriptTick              ; $C1EE
	jsr RunPaletteEffect        ; $C1F1
	lda #$01                    ; $C1F4
	sta frame_ready             ; $C1F6
	lda $31                     ; $C1F9
	bne @loc_C200               ; $C1FB
	jmp @loc_C1C3               ; $C1FD
@loc_C200:
	jsr FadeOut                 ; $C200
	lda $6825                   ; $C203
	cmp #$01                    ; $C206
	beq @loc_C20D               ; $C208
	jmp @loc_C192               ; $C20A
@loc_C20D:
	lda #$FE                    ; $C20D
	sta sound_request           ; $C20F
	lda #$00                    ; $C212
	sta $60                     ; $C214
	sta $62                     ; $C216
	sei                         ; $C218
	lda #$00                    ; $C219
	sta PPUCTRL                 ; $C21B
	lda $6822                   ; $C21E
	beq @loc_C22A               ; $C221
	lda #$02                    ; $C223
	sta $44                     ; $C225
	jsr RunModule               ; $C227
@loc_C22A:
	lda #$01                    ; $C22A
	sta $44                     ; $C22C
	jsr RunModule               ; $C22E
	lda two_players             ; $C231
	beq @loc_C24D               ; $C234
	lda cur_player              ; $C236
	cmp #$00                    ; $C239
	bne @loc_C24D               ; $C23B
	inc cur_player              ; $C23D
	lda #$00                    ; $C240
	sta $30                     ; $C242
	sta $680C                   ; $C244
	sta $680D                   ; $C247
	jmp @loc_C192               ; $C24A
@loc_C24D:
	lda #$00                    ; $C24D
	sta PPUCTRL                 ; $C24F
	jmp ExitToMenu              ; $C252
	.byte $60, $40, $74, $C6, $C5, $08, $85, $1A, $C5, $09, $85, $1B, $2C, $AA, $C0; $C255 unread

LoadStagePalette:
	jsr SelectStageBank         ; $C264
	lda $08                     ; $C267
	sta $1A                     ; $C269
	lda $09                     ; $C26B
	sta $1B                     ; $C26D
	jmp LoadPaletteFromPtr1A    ; $C26F

LoadStageGfx:
	lda $06                     ; $C272
	sta $16                     ; $C274
	lda $07                     ; $C276
	sta $17                     ; $C278
	jsr SelectStageBank         ; $C27A
	jsr RunCHRBankList          ; $C27D
	rts                         ; $C280

ReadStageMapHeader:
	jsr SelectStageBank         ; $C281
	ldy #$00                    ; $C284
	lda ($00),y                 ; $C286
	sta $66                     ; $C288
	iny                         ; $C28A
	lda ($00),y                 ; $C28B
	sta $67                     ; $C28D
	lda $00                     ; $C28F
	clc                         ; $C291
	adc #$02                    ; $C292
	sta $00                     ; $C294
	lda $01                     ; $C296
	adc #$00                    ; $C298
	sta $01                     ; $C29A
	rts                         ; $C29C

FillStageScreen:
	jsr SetFillCursorToScreen   ; $C29D
	lda #$0F                    ; $C2A0
	sta $040A                   ; $C2A2
@loc_C2A5:
	jsr CalcFillRowPosition     ; $C2A5
	jsr CalcRowAddresses        ; $C2A8
	jsr CalcMapRowPtr           ; $C2AB
	jsr BuildMetatileRow        ; $C2AE
	jsr BuildRowDMABuffer       ; $C2B1
	jsr NMI_UploadRow           ; $C2B4
	jsr UpdateAttributeByte     ; $C2B7
	dec $040A                   ; $C2BA
	beq @loc_C2D3               ; $C2BD
	lda fill_y                  ; $C2BF
	clc                         ; $C2C2
	adc #$10                    ; $C2C3
	sta fill_y                  ; $C2C5
	lda fill_y+1                ; $C2C8
	adc #$00                    ; $C2CB
	sta fill_y+1                ; $C2CD
	jmp @loc_C2A5               ; $C2D0
@loc_C2D3:
	lda $62                     ; $C2D3
	and #$F0                    ; $C2D5
	sta $041A                   ; $C2D7
	sta $041B                   ; $C2DA
	rts                         ; $C2DD

CalcMapRowPtr:  ; ($1A) = map row for fill position (map width $66 * screen $0407 + fill_x hi)
	lda #$00                    ; $C2DE
	sta $71                     ; $C2E0
	sta $75                     ; $C2E2
	lda $0407                   ; $C2E4
	sta $70                     ; $C2E7
	lda $66                     ; $C2E9
	sta $74                     ; $C2EB
	jsr Multiply8x8             ; $C2ED
	lda $78                     ; $C2F0
	clc                         ; $C2F2
	adc fill_x+1                ; $C2F3
	tay                         ; $C2F6
	lda $0406                   ; $C2F7
	and #$F0                    ; $C2FA
	clc                         ; $C2FC
	adc $02                     ; $C2FD
	sta $1A                     ; $C2FF
	lda $03                     ; $C301
	clc                         ; $C303
	adc ($00),y                 ; $C304
	sta $1B                     ; $C306
	rts                         ; $C308

BuildMetatileRow:  ; 16 metatiles -> 4 tile rows $0430/$0440/$0450/$0460 + attribute bits in $0470
	ldx #$00                    ; $C309
@loc_C30B:
	txa                         ; $C30B
	tay                         ; $C30C
	lda ($1A),y                 ; $C30D
	sta $0408                   ; $C30F
	lda #$00                    ; $C312
	sta $1D                     ; $C314
	sta $1F                     ; $C316
	lda $0408                   ; $C318
	sta $1C                     ; $C31B
	sta $1E                     ; $C31D
	asl $1E                     ; $C31F
	rol $1F                     ; $C321
	asl $1E                     ; $C323
	rol $1F                     ; $C325
	lda $1E                     ; $C327
	clc                         ; $C329
	adc $1C                     ; $C32A
	sta $1E                     ; $C32C
	lda $1F                     ; $C32E
	adc $1D                     ; $C330
	sta $1F                     ; $C332
	lda $04                     ; $C334
	clc                         ; $C336
	adc $1E                     ; $C337
	sta $1E                     ; $C339
	lda $05                     ; $C33B
	adc $1F                     ; $C33D
	sta $1F                     ; $C33F
	ldy #$00                    ; $C341
	lda ($1E),y                 ; $C343
	sta row_buf_a,x             ; $C345
	iny                         ; $C348
	lda ($1E),y                 ; $C349
	sta row_buf_b,x             ; $C34B
	iny                         ; $C34E
	lda ($1E),y                 ; $C34F
	sta row_buf_c,x             ; $C351
	iny                         ; $C354
	lda ($1E),y                 ; $C355
	sta row_buf_d,x             ; $C357
	iny                         ; $C35A
	lda ($1E),y                 ; $C35B
	sta $042B                   ; $C35D
	txa                         ; $C360
	lsr a                       ; $C361
	tay                         ; $C362
	lda $042C                   ; $C363
	cmp #$F0                    ; $C366
	beq @loc_C36D               ; $C368
	jmp @loc_C3A1               ; $C36A
@loc_C36D:
	txa                         ; $C36D
	and #$01                    ; $C36E
	beq @loc_C375               ; $C370
	jmp @loc_C391               ; $C372
@loc_C375:
	lda $042B                   ; $C375
	and #$03                    ; $C378
	sta $042B                   ; $C37A
	lda attr_row_buf,y          ; $C37D
	and #$0C                    ; $C380
@loc_C382:
	ora $042B                   ; $C382
	sta attr_row_buf,y          ; $C385
	inx                         ; $C388
	cpx #$10                    ; $C389
	beq @loc_C390               ; $C38B
	jmp @loc_C30B               ; $C38D
@loc_C390:
	rts                         ; $C390
@loc_C391:
	lda $042B                   ; $C391
	and #$0C                    ; $C394
	sta $042B                   ; $C396
	lda attr_row_buf,y          ; $C399
	and #$03                    ; $C39C
	jmp @loc_C382               ; $C39E
@loc_C3A1:
	txa                         ; $C3A1
	and #$01                    ; $C3A2
	beq @loc_C3A9               ; $C3A4
	jmp @loc_C3B9               ; $C3A6
@loc_C3A9:
	lda $042B                   ; $C3A9
	and #$30                    ; $C3AC
	sta $042B                   ; $C3AE
	lda attr_row_buf,y          ; $C3B1
	and #$C0                    ; $C3B4
	jmp @loc_C382               ; $C3B6
@loc_C3B9:
	lda $042B                   ; $C3B9
	and #$C0                    ; $C3BC
	sta $042B                   ; $C3BE
	lda attr_row_buf,y          ; $C3C1
	and #$30                    ; $C3C4
	jmp @loc_C382               ; $C3C6

SetFillCursorToScreen:
	lda $60                     ; $C3C9
	sta fill_x                  ; $C3CB
	lda $61                     ; $C3CE
	sta fill_x+1                ; $C3D0
	lda $62                     ; $C3D3
	sta fill_y                  ; $C3D5
	lda $63                     ; $C3D8
	sta fill_y+1                ; $C3DA
	rts                         ; $C3DD

StopScrolling:  ; UpdateScroll exit: remaining scroll distance is 0 -> scroll_speed = 0
	lda #$00                    ; $C3DE
	sta scroll_speed            ; $C3E0
	rts                         ; $C3E3

UpdateScroll:  ; per frame: advance scroll by scroll_speed, build new rows/columns
	jsr SelectStageBank         ; $C3E4
	lda $0423                   ; $C3E7
	and #$7F                    ; $C3EA
	ora $0422                   ; $C3EC
	beq StopScrolling           ; $C3EF
	jsr ScrollVertical          ; $C3F1
	lda $0422                   ; $C3F4
	sec                         ; $C3F7
	sbc scroll_speed            ; $C3F8
	sta $0422                   ; $C3FB
	lda $0423                   ; $C3FE
	sbc #$00                    ; $C401
	sta $0423                   ; $C403
	jsr CheckNewRow             ; $C406
	rts                         ; $C409

CheckNewRow:
	lda $041A                   ; $C40A
	cmp $041B                   ; $C40D
	beq @loc_C415               ; $C410
	jsr BuildNewRow             ; $C412
@loc_C415:
	rts                         ; $C415

ScrollVertical:
	lda $0423                   ; $C416
	bmi @loc_C41F               ; $C419
	jsr ScrollDown              ; $C41B  ; (not seen executing)
	rts                         ; $C41E  ; (not seen executing)
@loc_C41F:
	jsr ScrollUp                ; $C41F
	rts                         ; $C422

ScrollDown:
	lda $62                     ; $C423  ; (not seen executing)
	clc                         ; $C425  ; (not seen executing)
	adc scroll_speed            ; $C426  ; (not seen executing)
	sta $62                     ; $C429  ; (not seen executing)
	lda $63                     ; $C42B  ; (not seen executing)
	adc #$00                    ; $C42D  ; (not seen executing)
	sta $63                     ; $C42F  ; (not seen executing)
	lda $62                     ; $C431  ; (not seen executing)
	and #$F0                    ; $C433  ; (not seen executing)
	sta $041A                   ; $C435  ; (not seen executing)
	rts                         ; $C438  ; (not seen executing)

ScrollUp:
	lda $62                     ; $C439
	sec                         ; $C43B
	sbc scroll_speed            ; $C43C
	sta $62                     ; $C43F
	lda $63                     ; $C441
	sbc #$00                    ; $C443
	sta $63                     ; $C445
	lda $62                     ; $C447
	and #$F0                    ; $C449
	sta $041A                   ; $C44B
	rts                         ; $C44E

BuildNewRow:  ; (never used)
	lda $041A                   ; $C44F
	sta $041B                   ; $C452
	lda $0423                   ; $C455
	bpl @loc_C45E               ; $C458
	jsr BuildRowAbove           ; $C45A
	rts                         ; $C45D
@loc_C45E:
	jsr BuildRowBelow           ; $C45E  ; (not seen executing)
	rts                         ; $C461  ; (not seen executing)

BuildRowBelow:
	lda $62                     ; $C462  ; (not seen executing)
	clc                         ; $C464  ; (not seen executing)
	adc #$F0                    ; $C465  ; (not seen executing)
	sta fill_y                  ; $C467  ; (not seen executing)
	lda $63                     ; $C46A  ; (not seen executing)
	adc #$00                    ; $C46C  ; (not seen executing)
	sta fill_y+1                ; $C46E  ; (not seen executing)
	jmp SetFillCursorXAndBuildRow; $C471  ; (not seen executing)

BuildRowAbove:  ; = UM6578 $C4C9: fill_y = scroll_y
	lda $62                     ; $C474
	sta fill_y                  ; $C476
	lda $63                     ; $C479
	sta fill_y+1                ; $C47B

SetFillCursorXAndBuildRow:  ; = UM6578 $C4D3: fill_x = scroll_x, build the row, queue the upload ($0425)
	lda $60                     ; $C47E
	sta fill_x                  ; $C480
	lda $61                     ; $C483
	sta fill_x+1                ; $C485
	jsr CalcFillRowPosition     ; $C488
	jsr CalcRowAddresses        ; $C48B
	jsr CalcMapRowPtr           ; $C48E
	jsr BuildMetatileRow        ; $C491
	lda #$01                    ; $C494
	sta row_upload_queued       ; $C496
	rts                         ; $C499

NMI_UploadRow:  ; VT03 video DMA: $4034=$0D (64 bytes to $2007), source $0100
	lda #$0D                    ; $C49A
	sta $4034                   ; $C49C
	lda $0428                   ; $C49F
	sta PPUADDR                 ; $C4A2
	lda $0427                   ; $C4A5
	sta PPUADDR                 ; $C4A8
	lda #$01                    ; $C4AB
	sta OAMDMA                  ; $C4AD
	lda #$00                    ; $C4B0
	sta $4034                   ; $C4B2
	rts                         ; $C4B5

UpdateAttributeByte:  ; read-modify-write of one attribute byte through $2007
	ldx $042A                   ; $C4B6
	stx PPUADDR                 ; $C4B9
	ldy $0429                   ; $C4BC
	sty PPUADDR                 ; $C4BF
	lda PPUDATA                 ; $C4C2
	lda PPUDATA                 ; $C4C5
	and $042C                   ; $C4C8
	ora attr_row_buf            ; $C4CB
	stx PPUADDR                 ; $C4CE
	sty PPUADDR                 ; $C4D1
	sta PPUDATA                 ; $C4D4
	iny                         ; $C4D7
	stx PPUADDR                 ; $C4D8
	sty PPUADDR                 ; $C4DB
	lda PPUDATA                 ; $C4DE
	lda PPUDATA                 ; $C4E1
	and $042C                   ; $C4E4
	ora $0471                   ; $C4E7
	stx PPUADDR                 ; $C4EA
	sty PPUADDR                 ; $C4ED
	sta PPUDATA                 ; $C4F0
	iny                         ; $C4F3
	stx PPUADDR                 ; $C4F4
	sty PPUADDR                 ; $C4F7
	lda PPUDATA                 ; $C4FA
	lda PPUDATA                 ; $C4FD
	and $042C                   ; $C500
	ora $0472                   ; $C503
	stx PPUADDR                 ; $C506
	sty PPUADDR                 ; $C509
	sta PPUDATA                 ; $C50C
	iny                         ; $C50F
	stx PPUADDR                 ; $C510
	sty PPUADDR                 ; $C513
	lda PPUDATA                 ; $C516
	lda PPUDATA                 ; $C519
	and $042C                   ; $C51C
	ora $0473                   ; $C51F
	stx PPUADDR                 ; $C522
	sty PPUADDR                 ; $C525
	sta PPUDATA                 ; $C528
	iny                         ; $C52B
	stx PPUADDR                 ; $C52C
	sty PPUADDR                 ; $C52F
	lda PPUDATA                 ; $C532
	lda PPUDATA                 ; $C535
	and $042C                   ; $C538
	ora $0474                   ; $C53B
	stx PPUADDR                 ; $C53E
	sty PPUADDR                 ; $C541
	sta PPUDATA                 ; $C544
	iny                         ; $C547
	stx PPUADDR                 ; $C548
	sty PPUADDR                 ; $C54B
	lda PPUDATA                 ; $C54E
	lda PPUDATA                 ; $C551
	and $042C                   ; $C554
	ora $0475                   ; $C557
	stx PPUADDR                 ; $C55A
	sty PPUADDR                 ; $C55D
	sta PPUDATA                 ; $C560
	iny                         ; $C563
	stx PPUADDR                 ; $C564
	sty PPUADDR                 ; $C567
	lda PPUDATA                 ; $C56A
	lda PPUDATA                 ; $C56D
	and $042C                   ; $C570
	ora $0476                   ; $C573
	stx PPUADDR                 ; $C576
	sty PPUADDR                 ; $C579
	sta PPUDATA                 ; $C57C
	iny                         ; $C57F
	stx PPUADDR                 ; $C580
	sty PPUADDR                 ; $C583
	lda PPUDATA                 ; $C586
	lda PPUDATA                 ; $C589
	and $042C                   ; $C58C
	ora $0477                   ; $C58F
	stx PPUADDR                 ; $C592
	sty PPUADDR                 ; $C595
	sta PPUDATA                 ; $C598
	rts                         ; $C59B

NMI_UploadRowIfQueued_Done:  ; rts
	rts                         ; $C59C

NMI_UploadRowIfQueued:
	lda row_upload_queued       ; $C59D
	beq NMI_UploadRowIfQueued_Done; $C5A0
	lda #$00                    ; $C5A2
	sta row_upload_queued       ; $C5A4
	jsr NMI_UploadRow           ; $C5A7
	jsr UpdateAttributeByte     ; $C5AA
	rts                         ; $C5AD

CalcRowAddresses:
	jsr CalcRowVRAMAddr         ; $C5AE
	jsr CalcRowAttrAddr         ; $C5B1
	rts                         ; $C5B4
RowVRAMAddrTable:  ; words $2000,$2040,...: nametable address of each 16-pixel row
	.byte $00                                                     ; $C5B5 read
RowVRAMAddrTable_Hi:
	.byte $20, $40, $20, $80, $20, $C0, $20, $00, $21, $40, $21, $80, $21, $C0, $21, $00; $C5B6 read
	.byte $22, $40, $22, $80, $22, $C0, $22, $00, $23, $40, $23, $80, $23; $C5C6 read

CalcRowVRAMAddr:  ; $0427/$0428 = RowVRAMAddrTable[$0406 >> 4]
	lda $0406                   ; $C5D3
	lsr a                       ; $C5D6
	lsr a                       ; $C5D7
	lsr a                       ; $C5D8
	lsr a                       ; $C5D9
	asl a                       ; $C5DA
	tax                         ; $C5DB
	lda RowVRAMAddrTable,x      ; $C5DC
	sta $0427                   ; $C5DF
	lda RowVRAMAddrTable_Hi,x   ; $C5E2
	sta $0428                   ; $C5E5
	rts                         ; $C5E8

CalcRowAttrAddr:  ; $0429/$042A = $23C0 + ($0406 >> 5) * 8
	lda $0406                   ; $C5E9
	lsr a                       ; $C5EC
	lsr a                       ; $C5ED
	lsr a                       ; $C5EE
	lsr a                       ; $C5EF
	lsr a                       ; $C5F0
	asl a                       ; $C5F1
	asl a                       ; $C5F2
	asl a                       ; $C5F3
	clc                         ; $C5F4
	adc #$C0                    ; $C5F5
	sta $0429                   ; $C5F7
	lda #$23                    ; $C5FA
	sta $042A                   ; $C5FC
	rts                         ; $C5FF

UpdatePPUScroll:  ; nametable bit of $0A from scroll_x, vertical scroll $0B from scroll_y
	jsr SetNametableFromScrollX ; $C600
	jsr CalcScrollYInScreen     ; $C603
	rts                         ; $C606

CalcFillRowPosition:  ; fill_y / 240 -> $0406 (row within screen), $0407 (screen); $042C = attribute nibble mask
	lda fill_y                  ; $C607
	sta $70                     ; $C60A
	lda fill_y+1                ; $C60C
	sta $71                     ; $C60F
	lda #$F0                    ; $C611
	sta $74                     ; $C613
	lda #$00                    ; $C615
	sta $75                     ; $C617
	jsr Divide32By16            ; $C619
	lda $78                     ; $C61C
	sta $0406                   ; $C61E
	lda $70                     ; $C621
	sta $0407                   ; $C623
	lda $0406                   ; $C626
	and #$10                    ; $C629
	beq @loc_C633               ; $C62B
	lda #$0F                    ; $C62D
	sta $042C                   ; $C62F
	rts                         ; $C632
@loc_C633:
	lda #$F0                    ; $C633
	sta $042C                   ; $C635
	rts                         ; $C638

CalcScrollYInScreen:  ; $0B = scroll_y mod 240 (PPUSCROLL value), $041A = scroll_y & $F0
	lda $62                     ; $C639
	sta $70                     ; $C63B
	lda $63                     ; $C63D
	sta $71                     ; $C63F
	lda #$F0                    ; $C641
	sta $74                     ; $C643
	lda #$00                    ; $C645
	sta $75                     ; $C647
	jsr Divide32By16            ; $C649
	lda $78                     ; $C64C
	sta scroll_y_ppu            ; $C64E
	lda $62                     ; $C650
	and #$F0                    ; $C652
	sta $041A                   ; $C654
	rts                         ; $C657

ClearNametableXBit:  ; $0A &= $FE
	lda ppuctrl_shadow          ; $C658
	and #$FE                    ; $C65A
	sta ppuctrl_shadow          ; $C65C
	rts                         ; $C65E

SetNametableFromScrollX:  ; $0A bit 0 = scroll_x hi bit 0
	lda $61                     ; $C65F
	and #$01                    ; $C661
	beq ClearNametableXBit      ; $C663
	lda ppuctrl_shadow          ; $C665  ; (not seen executing)
	ora #$01                    ; $C667  ; (not seen executing)
	sta ppuctrl_shadow          ; $C669  ; (not seen executing)
	rts                         ; $C66B  ; (not seen executing)

SelectBank0b:
	lda #$3C                    ; $C66C
	sta $40                     ; $C66E
	sta VT_PRG0                 ; $C670
	rts                         ; $C673

SelectStageBank:
	lda $33                     ; $C674
	sta $40                     ; $C676
	sta VT_PRG0                 ; $C678
	rts                         ; $C67B
	.byte $40, $83, $C6, $40, $69, $C9, $60, $60                  ; $C67C unread

CheckPause_Done:  ; rts
	rts                         ; $C684

CheckPause:  ; Start toggles 'paused'; unpausing restores scroll speed
	ldx cur_player              ; $C685
	lda joy_pressed,x           ; $C688
	and #$10                    ; $C68B
	beq CheckPause_Done         ; $C68D
	lda $32                     ; $C68F
	eor #$01                    ; $C691
	sta $32                     ; $C693
	lda $32                     ; $C695
	beq @loc_C69A               ; $C697
	rts                         ; $C699
@loc_C69A:
	lda $6823                   ; $C69A
	sta scroll_speed            ; $C69D
	rts                         ; $C6A0

HandlePause:
	lda $32                     ; $C6A1
	beq @loc_C6AE               ; $C6A3
	lda #$00                    ; $C6A5
	sta scroll_speed            ; $C6A7
	jsr DrawPauseText           ; $C6AA
	rts                         ; $C6AD
@loc_C6AE:
	rts                         ; $C6AE

WaitForNMI:
	lda frame_ready             ; $C6AF
	bne WaitForNMI              ; $C6B2
	rts                         ; $C6B4

RunPaletteEffect:
	lda $681A                   ; $C6B5
	bne @loc_C6BB               ; $C6B8
	rts                         ; $C6BA
@loc_C6BB:
	lda $681A                   ; $C6BB
	sec                         ; $C6BE
	sbc #$01                    ; $C6BF
	asl a                       ; $C6C1
	tay                         ; $C6C2
	lda PaletteEffectTable,y    ; $C6C3
	sta $27                     ; $C6C6
	lda PaletteEffectTable+1,y  ; $C6C8
	sta $28                     ; $C6CB
	jmp ($0027)                 ; $C6CD
PaletteEffectTable:
	.word PaletteEffect0, PaletteEffect1, PaletteEffect2

PaletteEffect0:
	lda $7E01                   ; $C6D6
	sta $0311                   ; $C6D9
	lda $7E11                   ; $C6DC
	sta $0391                   ; $C6DF
	lda $7E02                   ; $C6E2
	sta $0312                   ; $C6E5
	lda $7E12                   ; $C6E8
	sta $0392                   ; $C6EB
	dec $681A                   ; $C6EE
	rts                         ; $C6F1

PaletteEffect1:
	lda #$30                    ; $C6F2
	sta $0311                   ; $C6F4
	sta $0312                   ; $C6F7
	lda #$00                    ; $C6FA
	sta $0391                   ; $C6FC
	sta $0392                   ; $C6FF
	dec $681A                   ; $C702
	rts                         ; $C705

PaletteEffect2:
	lda #$16                    ; $C706
	sta $0311                   ; $C708
	sta $0312                   ; $C70B
	lda #$00                    ; $C70E
	sta $0391                   ; $C710
	sta $0392                   ; $C713
	dec $681A                   ; $C716
	rts                         ; $C719

InitLives1P:
	lda #$04                    ; $C71A
	sta lives                   ; $C71C
	rts                         ; $C71F

InitLives2P:
	lda #$04                    ; $C720
	sta lives                   ; $C722
	sta $6811                   ; $C725
	rts                         ; $C728

InitLivesAndStatusBar:  ; lives for 1P/2P, then build score/lives buffers for the status bar
	lda two_players             ; $C729
	bne @loc_C738               ; $C72C
	jsr InitLives1P             ; $C72E
	jsr BuildLivesP1            ; $C731
	jsr BuildScoreP1            ; $C734
	rts                         ; $C737
@loc_C738:
	jsr InitLives2P             ; $C738
	jsr BuildLivesP1            ; $C73B
	jsr BuildLivesP2            ; $C73E
	jsr BuildScoreP1            ; $C741
	jsr BuildScoreP2            ; $C744
	rts                         ; $C747

InitGame:
	jsr InitLivesAndStatusBar   ; $C748
	lda #$00                    ; $C74B
	sta $680C                   ; $C74D
	sta $680D                   ; $C750
	sta $30                     ; $C753
	sta scroll_speed            ; $C755
	rts                         ; $C758

DrawPauseText:
	ldx #$0A                    ; $C759
	lda #$60                    ; $C75B
	sta $25                     ; $C75D
	lda #$6C                    ; $C75F
	sta $26                     ; $C761
	lda #$69                    ; $C763
	jsr PutSprite               ; $C765
	lda #$60                    ; $C768
	sta $25                     ; $C76A
	lda #$74                    ; $C76C
	sta $26                     ; $C76E
	lda #$6B                    ; $C770
	jsr PutSprite               ; $C772
	lda #$60                    ; $C775
	sta $25                     ; $C777
	lda #$7C                    ; $C779
	sta $26                     ; $C77B
	lda #$6D                    ; $C77D
	jsr PutSprite               ; $C77F
	lda #$60                    ; $C782
	sta $25                     ; $C784
	lda #$84                    ; $C786
	sta $26                     ; $C788
	lda #$6F                    ; $C78A
	jsr PutSprite               ; $C78C
	lda #$60                    ; $C78F
	sta $25                     ; $C791
	lda #$8C                    ; $C793
	sta $26                     ; $C795
	lda #$71                    ; $C797
	jsr PutSprite               ; $C799
	lda #$60                    ; $C79C
	sta $25                     ; $C79E
	lda #$94                    ; $C7A0
	sta $26                     ; $C7A2
	lda #$73                    ; $C7A4
	jsr PutSprite               ; $C7A6
	rts                         ; $C7A9

PutSprite:
	ldy $55                     ; $C7AA
	cpy #$40                    ; $C7AC
	bcc @loc_C7B1               ; $C7AE
	rts                         ; $C7B0  ; (not seen executing)
@loc_C7B1:
	pha                         ; $C7B1
	txa                         ; $C7B2
	pha                         ; $C7B3
	ldx $5E                     ; $C7B4
	pla                         ; $C7B6
	sta $0202,x                 ; $C7B7
	pla                         ; $C7BA
	sta $0201,x                 ; $C7BB
	lda $25                     ; $C7BE
	sta $0200,x                 ; $C7C0
	lda $26                     ; $C7C3
	sta $0203,x                 ; $C7C5
	clc                         ; $C7C8
	adc #$08                    ; $C7C9
	sta $26                     ; $C7CB
	lda $0202,x                 ; $C7CD
	tax                         ; $C7D0
	lda $5E                     ; $C7D1
	clc                         ; $C7D3
	adc #$C4                    ; $C7D4
	sta $5E                     ; $C7D6
	lda $55                     ; $C7D8
	clc                         ; $C7DA
	adc #$01                    ; $C7DB
	sta $55                     ; $C7DD
	rts                         ; $C7DF

BuildRowDMABuffer:  ; interleave the two 32-tile rows at $0430/$0440 into $0100
	lda row_buf_a               ; $C7E0
	sta row_dma_buf             ; $C7E3
	lda row_buf_b               ; $C7E6
	sta $0101                   ; $C7E9
	lda $0431                   ; $C7EC
	sta $0102                   ; $C7EF
	lda $0441                   ; $C7F2
	sta $0103                   ; $C7F5
	lda $0432                   ; $C7F8
	sta $0104                   ; $C7FB
	lda $0442                   ; $C7FE
	sta $0105                   ; $C801
	lda $0433                   ; $C804
	sta $0106                   ; $C807
	lda $0443                   ; $C80A
	sta $0107                   ; $C80D
	lda $0434                   ; $C810
	sta $0108                   ; $C813
	lda $0444                   ; $C816
	sta $0109                   ; $C819
	lda $0435                   ; $C81C
	sta $010A                   ; $C81F
	lda $0445                   ; $C822
	sta $010B                   ; $C825
	lda $0436                   ; $C828
	sta $010C                   ; $C82B
	lda $0446                   ; $C82E
	sta $010D                   ; $C831
	lda $0437                   ; $C834
	sta $010E                   ; $C837
	lda $0447                   ; $C83A
	sta $010F                   ; $C83D
	lda $0438                   ; $C840
	sta $0110                   ; $C843
	lda $0448                   ; $C846
	sta $0111                   ; $C849
	lda $0439                   ; $C84C
	sta $0112                   ; $C84F
	lda $0449                   ; $C852
	sta $0113                   ; $C855
	lda $043A                   ; $C858
	sta $0114                   ; $C85B
	lda $044A                   ; $C85E
	sta $0115                   ; $C861
	lda $043B                   ; $C864
	sta $0116                   ; $C867
	lda $044B                   ; $C86A
	sta $0117                   ; $C86D
	lda $043C                   ; $C870
	sta $0118                   ; $C873
	lda $044C                   ; $C876
	sta $0119                   ; $C879
	lda $043D                   ; $C87C
	sta $011A                   ; $C87F
	lda $044D                   ; $C882
	sta $011B                   ; $C885
	lda $043E                   ; $C888
	sta $011C                   ; $C88B
	lda $044E                   ; $C88E
	sta $011D                   ; $C891
	lda $043F                   ; $C894
	sta $011E                   ; $C897
	lda $044F                   ; $C89A
	sta $011F                   ; $C89D
	lda row_buf_c               ; $C8A0
	sta $0120                   ; $C8A3
	lda row_buf_d               ; $C8A6
	sta $0121                   ; $C8A9
	lda $0451                   ; $C8AC
	sta $0122                   ; $C8AF
	lda $0461                   ; $C8B2
	sta $0123                   ; $C8B5
	lda $0452                   ; $C8B8
	sta $0124                   ; $C8BB
	lda $0462                   ; $C8BE
	sta $0125                   ; $C8C1
	lda $0453                   ; $C8C4
	sta $0126                   ; $C8C7
	lda $0463                   ; $C8CA
	sta $0127                   ; $C8CD
	lda $0454                   ; $C8D0
	sta $0128                   ; $C8D3
	lda $0464                   ; $C8D6
	sta $0129                   ; $C8D9
	lda $0455                   ; $C8DC
	sta $012A                   ; $C8DF
	lda $0465                   ; $C8E2
	sta $012B                   ; $C8E5
	lda $0456                   ; $C8E8
	sta $012C                   ; $C8EB
	lda $0466                   ; $C8EE
	sta $012D                   ; $C8F1
	lda $0457                   ; $C8F4
	sta $012E                   ; $C8F7
	lda $0467                   ; $C8FA
	sta $012F                   ; $C8FD
	lda $0458                   ; $C900
	sta $0130                   ; $C903
	lda $0468                   ; $C906
	sta $0131                   ; $C909
	lda $0459                   ; $C90C
	sta $0132                   ; $C90F
	lda $0469                   ; $C912
	sta $0133                   ; $C915
	lda $045A                   ; $C918
	sta $0134                   ; $C91B
	lda $046A                   ; $C91E
	sta $0135                   ; $C921
	lda $045B                   ; $C924
	sta $0136                   ; $C927
	lda $046B                   ; $C92A
	sta $0137                   ; $C92D
	lda $045C                   ; $C930
	sta $0138                   ; $C933
	lda $046C                   ; $C936
	sta $0139                   ; $C939
	lda $045D                   ; $C93C
	sta $013A                   ; $C93F
	lda $046D                   ; $C942
	sta $013B                   ; $C945
	lda $045E                   ; $C948
	sta $013C                   ; $C94B
	lda $046E                   ; $C94E
	sta $013D                   ; $C951
	lda $045F                   ; $C954
	sta $013E                   ; $C957
	lda $046F                   ; $C95A
	sta $013F                   ; $C95D
	rts                         ; $C960
	.byte $60, $60                                                ; $C961 unread

JumpVia25:
	jmp ($0025)                 ; $C963
	.byte $6C, $12, $00, $C5, $0A, $09, $A0, $8D, $00, $20, $85, $0A, $60; $C966 unread

LoadStage:
	jsr SelectBank0b            ; $C973
	jsr ReadStageHeader         ; $C976
	jsr InitStageScript         ; $C979
	rts                         ; $C97C

ReadStageHeader:
	ldx $30                     ; $C97D
	lda $8021,x                 ; $C97F
	sta $33                     ; $C982
	lda $30                     ; $C984
	asl a                       ; $C986
	tay                         ; $C987
	lda $802D,y                 ; $C988
	sta $00                     ; $C98B
	lda $802E,y                 ; $C98D
	sta $01                     ; $C990
	lda $8025,y                 ; $C992
	sta $02                     ; $C995
	lda $8026,y                 ; $C997
	sta $03                     ; $C99A
	lda $8035,y                 ; $C99C
	sta $04                     ; $C99F
	lda $8036,y                 ; $C9A1
	sta $05                     ; $C9A4
	lda $803D,y                 ; $C9A6
	sta $06                     ; $C9A9
	lda $803E,y                 ; $C9AB
	sta $07                     ; $C9AE
	lda $8045,y                 ; $C9B0
	sta $08                     ; $C9B3
	lda $8046,y                 ; $C9B5
	sta $09                     ; $C9B8
	rts                         ; $C9BA

ChangeStage:  ; script op: switch to another stage
	jsr SelectStageBank         ; $C9BB
	jsr ReadStageMapHeader      ; $C9BE
	jsr InitStageScroll         ; $C9C1
	jsr LoadStagePalette        ; $C9C4
	jsr FillStageScreen         ; $C9C7
	jsr LoadStageGfx            ; $C9CA
	lda #$04                    ; $C9CD
	sta $0C                     ; $C9CF
	rts                         ; $C9D1
	.byte $C9, $01, $8D, $24, $04, $8D, $20, $04, $C9, $00, $8D, $21, $04, $60, $C9, $01; $C9D2 unread
	.byte $8D, $24, $04, $8D, $20, $04, $C9, $80, $8D, $21, $04, $60, $C9, $01, $8D, $24; $C9E2 unread
	.byte $04, $8D, $22, $04, $C9, $80, $8D, $23, $04, $60, $C9, $04, $8D, $24, $04, $8D; $C9F2 unread
	.byte $22, $04, $C9, $00, $8D, $23, $04, $60, $60, $60, $60, $60, $60, $60, $60; $CA02 unread

ObjType22_Update:
	rts                         ; $CA11
	.byte $40, $90, $CB, $60                                      ; $CA12 unread

UpdateRandom:  ; rng_a/rng_b, also counts frame_tick
	lda $37                     ; $CA16
	clc                         ; $CA18
	adc #$13                    ; $CA19
	eor $38                     ; $CA1B
	sta $37                     ; $CA1D
	clc                         ; $CA1F
	adc $38                     ; $CA20
	adc #$61                    ; $CA22
	sta $38                     ; $CA24
	lda #$1F                    ; $CA26
	sta $8A                     ; $CA28
	sta $8C                     ; $CA2A
	inc $39                     ; $CA2C
	rts                         ; $CA2E

InitStageScript:
	lda $30                     ; $CA2F
	asl a                       ; $CA31
	tay                         ; $CA32
	lda #$A7                    ; $CA33
	sta $10                     ; $CA35
	lda #$CA                    ; $CA37
	sta $11                     ; $CA39
	lda ($10),y                 ; $CA3B
	sta $84                     ; $CA3D
	iny                         ; $CA3F
	lda ($10),y                 ; $CA40
	sta $85                     ; $CA42
	ldx #$00                    ; $CA44
	stx $87                     ; $CA46
	stx $88                     ; $CA48
	stx $89                     ; $CA4A
	stx $3A                     ; $CA4C
	inx                         ; $CA4E
	stx $86                     ; $CA4F
	lda #$00                    ; $CA51
	sta $6818                   ; $CA53
	lda #$02                    ; $CA56
	sta $96                     ; $CA58
	lda #$82                    ; $CA5A
	sta $98                     ; $CA5C
	lda #$00                    ; $CA5E
	sta $9A                     ; $CA60
	lda #$05                    ; $CA62
	sta player_bank_frame       ; $CA64
	lda #$80                    ; $CA67
	sta player_x                ; $CA69
	lda #$B0                    ; $CA6C
	sta player_y                ; $CA6E
	lda #$00                    ; $CA71
	sta $6806                   ; $CA73
	lda #$00                    ; $CA76
	sta $93                     ; $CA78
	sta $94                     ; $CA7A
	lda #$01                    ; $CA7C
	sta $680E                   ; $CA7E
	rts                         ; $CA81
	.byte $C2, $00, $DD, $97, $CA, $9D, $0A, $03, $E8, $DD, $97, $CA, $9D, $5A, $03, $E8; $CA82 unread
	.byte $E0, $10, $B0, $EE, $60, $0F, $00, $0F, $00, $0F, $00, $0F, $00, $0F, $00, $0F; $CA92 unread
	.byte $00, $0F, $00, $0F, $00                                 ; $CAA2 unread
StageScriptTable:  ; one entry per stage
	.byte $37, $F0, $CD, $F1, $60, $F3, $04, $F5                  ; $CAA7 read

InitStageScroll:
	lda #$00                    ; $CAAF
	sta $0420                   ; $CAB1
	sta $0421                   ; $CAB4
	sta $60                     ; $CAB7
	sta $61                     ; $CAB9
	ldy #$00                    ; $CABB
	lda ($00),y                 ; $CABD
	sta $62                     ; $CABF
	iny                         ; $CAC1
	lda ($00),y                 ; $CAC2
	sta $63                     ; $CAC4
	iny                         ; $CAC6
	lda ($00),y                 ; $CAC7
	sta $0422                   ; $CAC9
	iny                         ; $CACC
	lda ($00),y                 ; $CACD
	sta $0423                   ; $CACF
	lda $00                     ; $CAD2
	clc                         ; $CAD4
	adc #$04                    ; $CAD5
	sta $00                     ; $CAD7
	lda $01                     ; $CAD9
	adc #$00                    ; $CADB
	sta $01                     ; $CADD
	rts                         ; $CADF
	.byte $60, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CAE0 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CAF0 unread
	.byte $00                                                     ; $CB00 read
	.byte $00, $00                                                ; $CB01 unread
	.byte $00, $00                                                ; $CB03 read
	.byte $00, $00, $00, $00, $00, $00                            ; $CB05 unread
	.byte $00, $00, $00, $00                                      ; $CB0B read
	.byte $00, $00                                                ; $CB0F unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CB11 read
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CB1D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CB2D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CB3D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CB4D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CB5D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CB6D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CB7D unread

ScriptTick_Waiting:  ; dec script_wait
	dec $89                     ; $CB8D  ; (not seen executing)

ScriptTick_Done:  ; rts
	rts                         ; $CB8F

ScriptTick:  ; stage script: runs one command when the wait counter expires
	lda $86                     ; $CB90
	beq ScriptTick_Done         ; $CB92
	lda $32                     ; $CB94
	bne ScriptTick_Done         ; $CB96
	inc $87                     ; $CB98
	lda $87                     ; $CB9A
	and $680B                   ; $CB9C
	bne ScriptTick_Done         ; $CB9F
	lda $89                     ; $CBA1
	bne ScriptTick_Waiting      ; $CBA3

ScriptStep:  ; fetch opcode at ($84), dispatch through ScriptOpTable
	ldy #$00                    ; $CBA5
	lda ($84),y                 ; $CBA7
	iny                         ; $CBA9
	asl a                       ; $CBAA
	tax                         ; $CBAB
	lda ScriptOpTable,x         ; $CBAC
	sta $25                     ; $CBAF
	lda ScriptOpTable+1,x       ; $CBB1
	sta $26                     ; $CBB4
	jmp ($0025)                 ; $CBB6
ScriptOpTable:  ; 50 handlers ($00-$31)
	.word SpawnFormationOp00, ScriptOp01_Handler, ScriptOp02_Handler, ScriptOp03_Handler, ScriptOp04_Handler, ScriptOp05_Handler, ScriptOp06_Handler, ScriptOp07_Handler
	.word ScriptOp08_Handler, ScriptOp09_Handler, ScriptOp0A_Handler, ScriptOp0B_Handler, ScriptOp0C_Handler, SpawnBoss1, SpawnBoss2, SpawnBoss3
	.word SpawnBoss4, ScriptOpSpawnArg, ScriptOp01_Handler, ScriptOp02_Handler, ScriptOp04_Handler, ScriptOp05_Handler, SpawnFormationOp00, SpawnFormationOp00
	.word SpawnFormationOp00, SpawnFormationOp00, SpawnFormationOp00, SpawnFormationOp00, SpawnFormationOp00, SpawnFormationOp00, SpawnFormationOp00, SpawnFormationOp00
	.word ScriptOp20_ToggleScript, ScriptOp21_Handler, ScriptOp22_Handler, ScriptOp23_ScrollSpeed, ScriptOp24_Handler, ScriptOp25_Handler, ScriptOpChangeStage, ScriptOpQueueGfx
	.word ScriptOp28_Handler, ScriptOp29_Handler, ScriptOp2A_WaitBossDefeated, ScriptOp2B_Handler, ScriptOp2C_Repeat, ScriptOp2D_EndRepeat, ScriptOp2E_Handler, ScriptOp2F_Handler
	.word ScriptOp30_Handler, ScriptOpNextStage

ScriptOpNextStage:  ; opcode $31 (VT03 only): stage++, leave the stage loop
	clc                         ; $CC1D
	inc $30                     ; $CC1E
	lda #$01                    ; $CC20
	sta $31                     ; $CC22
	lda #$00                    ; $CC24
	sta $6825                   ; $CC26
	rts                         ; $CC29

SpawnFormationOp00:
	lda #$D2                    ; $CC2A
	sta $2E                     ; $CC2C
	lda #$9D                    ; $CC2E
	sta $2D                     ; $CC30
	jmp SpawnFormation          ; $CC32

ScriptOp01_Handler:
	lda #$D2                    ; $CC35
	sta $2E                     ; $CC37
	lda #$8E                    ; $CC39
	sta $2D                     ; $CC3B
	jmp SpawnFormation          ; $CC3D

ScriptOp02_Handler:
	lda #$D2                    ; $CC40
	sta $2E                     ; $CC42
	lda #$AC                    ; $CC44
	sta $2D                     ; $CC46
	jmp SpawnFormation          ; $CC48

ScriptOp03_Handler:
	lda #$D2                    ; $CC4B
	sta $2E                     ; $CC4D
	lda #$BB                    ; $CC4F
	sta $2D                     ; $CC51
	jmp SpawnFormation          ; $CC53

ScriptOp04_Handler:
	lda #$D2                    ; $CC56
	sta $2E                     ; $CC58
	lda #$CA                    ; $CC5A
	sta $2D                     ; $CC5C
	jmp SpawnFormation          ; $CC5E

ScriptOp05_Handler:
	lda #$D2                    ; $CC61  ; (not seen executing)
	sta $2E                     ; $CC63  ; (not seen executing)
	lda #$D9                    ; $CC65  ; (not seen executing)
	sta $2D                     ; $CC67  ; (not seen executing)
	jmp SpawnFormation          ; $CC69  ; (not seen executing)

ScriptOp06_Handler:
	lda #$D2                    ; $CC6C
	sta $2E                     ; $CC6E
	lda #$E8                    ; $CC70
	sta $2D                     ; $CC72
	jmp SpawnFormation          ; $CC74

ScriptOp07_Handler:
	lda #$D2                    ; $CC77
	sta $2E                     ; $CC79
	lda #$F7                    ; $CC7B
	sta $2D                     ; $CC7D
	jmp SpawnFormation          ; $CC7F

ScriptOp08_Handler:
	lda #$D3                    ; $CC82
	sta $2E                     ; $CC84
	lda #$06                    ; $CC86
	sta $2D                     ; $CC88
	jmp SpawnFormation          ; $CC8A

ScriptOp09_Handler:
	lda #$D3                    ; $CC8D
	sta $2E                     ; $CC8F
	lda #$15                    ; $CC91
	sta $2D                     ; $CC93
	jmp SpawnFormation          ; $CC95

ScriptOp0A_Handler:
	lda #$D3                    ; $CC98  ; (not seen executing)
	sta $2E                     ; $CC9A  ; (not seen executing)
	lda #$24                    ; $CC9C  ; (not seen executing)
	sta $2D                     ; $CC9E  ; (not seen executing)
	jmp SpawnFormation          ; $CCA0  ; (not seen executing)

ScriptOp0B_Handler:
	lda #$D3                    ; $CCA3
	sta $2E                     ; $CCA5
	lda #$33                    ; $CCA7
	sta $2D                     ; $CCA9
	jmp SpawnFormation          ; $CCAB

ScriptOp0C_Handler:
	lda #$D3                    ; $CCAE
	sta $2E                     ; $CCB0
	lda #$42                    ; $CCB2
	sta $2D                     ; $CCB4
	jmp SpawnFormation          ; $CCB6

SpawnBoss1:  ; opcode $0D
	lda #$D3                    ; $CCB9
	sta $2E                     ; $CCBB
	lda #$51                    ; $CCBD
	sta $2D                     ; $CCBF
	jsr SpawnSingleObject       ; $CCC1
	lda #$04                    ; $CCC4
	sta $0570,x                 ; $CCC6
	lda #$80                    ; $CCC9
	sta $05B0,x                 ; $CCCB
	lda #$20                    ; $CCCE
	sta $0630,x                 ; $CCD0
	lda #$01                    ; $CCD3
	sta $2F                     ; $CCD5
	ldx #$1E                    ; $CCD7
	jsr InitObjectFromBlock     ; $CCD9
	lda #$68                    ; $CCDC
	sta $05B0,x                 ; $CCDE
	lda #$38                    ; $CCE1
	sta $0630,x                 ; $CCE3
	lda #$00                    ; $CCE6
	sta $0570,x                 ; $CCE8
	lda #$00                    ; $CCEB
	sta $06B0,x                 ; $CCED
	lda #$00                    ; $CCF0
	sta $06F0,x                 ; $CCF2
	lda #$01                    ; $CCF5
	sta $2F                     ; $CCF7
	ldx #$1D                    ; $CCF9
	jsr InitObjectFromBlock     ; $CCFB
	lda #$02                    ; $CCFE
	sta $0570,x                 ; $CD00
	lda #$98                    ; $CD03
	sta $05B0,x                 ; $CD05
	lda #$38                    ; $CD08
	sta $0630,x                 ; $CD0A
	lda #$00                    ; $CD0D
	sta $06B0,x                 ; $CD0F
	lda #$00                    ; $CD12
	sta $06F0,x                 ; $CD14
	jmp ScriptOp2E_Handler      ; $CD17

SpawnBoss2:  ; opcode $0E
	lda #$D3                    ; $CD1A
	sta $2E                     ; $CD1C
	lda #$66                    ; $CD1E
	sta $2D                     ; $CD20
	jsr SpawnSingleObject       ; $CD22
	lda #$80                    ; $CD25
	sta $05B0,x                 ; $CD27
	lda #$20                    ; $CD2A
	sta $0630,x                 ; $CD2C
	jmp ScriptOp2E_Handler      ; $CD2F

SpawnBoss3:  ; opcode $0F
	lda #$D3                    ; $CD32
	sta $2E                     ; $CD34
	lda #$7B                    ; $CD36
	sta $2D                     ; $CD38
	jsr SpawnSingleObject       ; $CD3A
	lda #$80                    ; $CD3D
	sta $05B0,x                 ; $CD3F
	lda #$20                    ; $CD42
	sta $0630,x                 ; $CD44
	jmp ScriptOp2E_Handler      ; $CD47

SpawnBoss4:  ; opcode $10
	lda #$D3                    ; $CD4A
	sta $2E                     ; $CD4C
	lda #$90                    ; $CD4E
	sta $2D                     ; $CD50
	jsr SpawnSingleObject       ; $CD52
	lda #$80                    ; $CD55
	sta $05B0,x                 ; $CD57
	lda #$20                    ; $CD5A
	sta $0630,x                 ; $CD5C
	jmp ScriptOp2E_Handler      ; $CD5F

ScriptOpSpawnArg:  ; opcode $11
	lda #$A5                    ; $CD62
	sta $2D                     ; $CD64
	lda #$D3                    ; $CD66
	sta $2E                     ; $CD68
	jsr AllocateObjects         ; $CD6A
	bcc @loc_CD72               ; $CD6D
	jmp @loc_CD9A               ; $CD6F  ; (not seen executing)
@loc_CD72:
	ldy #$01                    ; $CD72
	lda ($84),y                 ; $CD74
	sta $25                     ; $CD76
	pha                         ; $CD78
	jsr FindFreeEnemySlot       ; $CD79
	bpl @loc_CD82               ; $CD7C
	pla                         ; $CD7E  ; (not seen executing)
	jmp @loc_CD9A               ; $CD7F  ; (not seen executing)
@loc_CD82:
	ldy #$07                    ; $CD82
	jsr CopyObjectTemplate      ; $CD84
	pla                         ; $CD87
	bpl @loc_CD8D               ; $CD88
	jmp @loc_CD9F               ; $CD8A
@loc_CD8D:
	sta $0570,x                 ; $CD8D
	lda #$80                    ; $CD90
	sta $05B0,x                 ; $CD92
	lda #$80                    ; $CD95
	sta $0630,x                 ; $CD97
@loc_CD9A:
	lda #$02                    ; $CD9A
	jmp ScriptSkipA             ; $CD9C
@loc_CD9F:
	lda two_players             ; $CD9F
	bne @loc_CDB0               ; $CDA2
	lsr $B0,x                   ; $CDA4
	lda #$00                    ; $CDA6
	sta $6814                   ; $CDA8
	lda #$02                    ; $CDAB
	jmp ScriptSkipA             ; $CDAD
@loc_CDB0:
	lda cur_player              ; $CDB0
	clc                         ; $CDB3
	adc #$04                    ; $CDB4
	jmp @loc_CD8D               ; $CDB6

SpawnSingleObject:  ; = UM6578 $CC8A: boss flag $6819, palette from block, one object in slot $1F
	lda #$01                    ; $CDB9
	sta $6819                   ; $CDBB
	jsr LoadObjectPalette       ; $CDBE
	lda #$00                    ; $CDC1
	sta $2F                     ; $CDC3
	ldx #$1F                    ; $CDC5
	jsr InitObjectFromBlock     ; $CDC7
	rts                         ; $CDCA

LoadObjectPalette:  ; = UM6578 $CCB0: colour pairs from the block into $0311-$0316/$0391-$0396 (+ copy at $7E01/$7E11)
	ldx #$01                    ; $CDCB
	ldy #$00                    ; $CDCD
@loc_CDCF:
	lda ($2D),y                 ; $CDCF
	sta $0310,x                 ; $CDD1
	sta $7E00,x                 ; $CDD4
	iny                         ; $CDD7
	lda ($2D),y                 ; $CDD8
	sta $0390,x                 ; $CDDA
	sta $7E10,x                 ; $CDDD
	inx                         ; $CDE0
	iny                         ; $CDE1
	cpy #$06                    ; $CDE2
	bne @loc_CDCF               ; $CDE4
	ldx #$05                    ; $CDE6
@loc_CDE8:
	lda ($2D),y                 ; $CDE8
	sta $0310,x                 ; $CDEA
	iny                         ; $CDED
	lda ($2D),y                 ; $CDEE
	sta $0390,x                 ; $CDF0
	inx                         ; $CDF3
	iny                         ; $CDF4
	cpy #$0C                    ; $CDF5
	bne @loc_CDE8               ; $CDF7
	rts                         ; $CDF9

ScriptOp25_Handler:
	ldx #$00                    ; $CDFA
	lda #$0F                    ; $CDFC
	sta $0300,x                 ; $CDFE
	sta $0301,x                 ; $CE01
	sta $0302,x                 ; $CE04
	sta $0303,x                 ; $CE07
	sta $0320,x                 ; $CE0A
	sta $0321,x                 ; $CE0D
	sta $0322,x                 ; $CE10
	sta $0323,x                 ; $CE13
	sta $0340,x                 ; $CE16
	sta $0341,x                 ; $CE19
	sta $0342,x                 ; $CE1C
	sta $0343,x                 ; $CE1F
	sta $0360,x                 ; $CE22
	sta $0361,x                 ; $CE25
	sta $0362,x                 ; $CE28
	sta $0363,x                 ; $CE2B
	lda #$00                    ; $CE2E
	sta $0380,x                 ; $CE30
	sta $0381,x                 ; $CE33
	sta $0382,x                 ; $CE36
	sta $0383,x                 ; $CE39
	sta $03A0,x                 ; $CE3C
	sta $03A1,x                 ; $CE3F
	sta $03A2,x                 ; $CE42
	sta $03A3,x                 ; $CE45
	sta $03C0,x                 ; $CE48
	sta $03C1,x                 ; $CE4B
	sta $03C2,x                 ; $CE4E
	sta $03C3,x                 ; $CE51
	sta $03E0,x                 ; $CE54
	sta $03E1,x                 ; $CE57
	sta $03E2,x                 ; $CE5A
	sta $03E3,x                 ; $CE5D
	lda $98                     ; $CE60
	ora #$60                    ; $CE62
	sta $98                     ; $CE64
	jmp ScriptOp2E_Handler      ; $CE66

ScriptOpChangeStage:  ; opcode $26 -- never used by the VT03 scripts
	lda ($84),y                 ; $CE69  ; (not seen executing)
	sta $30                     ; $CE6B  ; (not seen executing)
	jsr SelectBank0b            ; $CE6D  ; (not seen executing)
	jsr ReadStageHeader         ; $CE70  ; (not seen executing)
	jsr ReadStageMapHeader      ; $CE73  ; (not seen executing)
	jsr InitStageScroll         ; $CE76  ; (not seen executing)
	jsr LoadStageGfx            ; $CE79  ; (not seen executing)
	lda #$02                    ; $CE7C  ; (not seen executing)
	jmp ScriptSkipA             ; $CE7E  ; (not seen executing)

ScriptOpQueueGfx:  ; opcode $27 -- a stub on VT03
	lda #$02                    ; $CE81  ; (not seen executing)
	jmp ScriptSkipA             ; $CE83  ; (not seen executing)

ScriptOp28_Handler:
	lda #$8A                    ; $CE86  ; (not seen executing)
	sta $98                     ; $CE88  ; (not seen executing)
	ldx #$40                    ; $CE8A  ; (not seen executing)
@loc_CE8C:
	dex                         ; $CE8C  ; (not seen executing)
	bpl @loc_CE8C               ; $CE8D  ; (not seen executing)
	jmp ScriptOp2E_Handler      ; $CE8F  ; (not seen executing)

ScriptOp29_Handler:
	jsr KillAllObjects          ; $CE92
	jmp ScriptOp2E_Handler      ; $CE95

ScriptOp2A_WaitBossDefeated:
	lda $6818                   ; $CE98
	beq @loc_CEA5               ; $CE9B
	lda #$00                    ; $CE9D
	sta $6818                   ; $CE9F
	jmp ScriptOp2E_Handler      ; $CEA2
@loc_CEA5:
	rts                         ; $CEA5

ScriptOp2B_Handler:
	jmp ScriptOp2E_Handler      ; $CEA6  ; (not seen executing)

SpawnByMask:  ; script: 16-bit mask of slots/positions, one object per set bit
	ldy #$01                    ; $CEA9
	lda ($84),y                 ; $CEAB
	sta $25                     ; $CEAD
	iny                         ; $CEAF
	lda ($84),y                 ; $CEB0
	sta $26                     ; $CEB2
	lda #$0F                    ; $CEB4
	sta $D0                     ; $CEB6
@loc_CEB8:
	lsr $26                     ; $CEB8
	ror $25                     ; $CEBA
	bcc @loc_CEC6               ; $CEBC
	jsr FindFreeEnemySlot       ; $CEBE
	bmi @loc_CECA               ; $CEC1
	jsr SpawnObjectFromBlock    ; $CEC3
@loc_CEC6:
	dec $D0                     ; $CEC6
	bpl @loc_CEB8               ; $CEC8
@loc_CECA:
	rts                         ; $CECA

SpawnFormation:  ; common tail of the spawn opcodes ($2D/$2E = parameter block)
	jsr AllocateObjects         ; $CECB
	bcs @loc_CED3               ; $CECE
	jsr SpawnByMask             ; $CED0
@loc_CED3:
	lda #$03                    ; $CED3
	jmp ScriptSkipA             ; $CED5
	.byte $C0, $01, $D1, $84, $85, $27, $A8, $D1, $84, $85, $25, $A8, $D1, $84, $85, $26; $CED8 unread
	.byte $C9, $0F, $85, $D0, $26, $26, $66, $25, $90, $08, $40, $04, $D1, $50, $07, $40; $CEE8 unread
	.byte $54, $CF, $A6, $D0, $10, $EE, $60, $40, $DF, $CF, $90, $03, $40, $D8, $CE, $C9; $CEF8 unread
	.byte $04, $2C, $8B, $D1                                      ; $CF08 unread

InitObjectFromBlock:
	ldy #$0D                    ; $CF0C
	jsr CopyObjectTemplate      ; $CF0E
	rts                         ; $CF11

CopyObjectTemplate:
	lda ($2D),y                 ; $CF12
	ora $2F                     ; $CF14
	sta $B0,x                   ; $CF16
	iny                         ; $CF18
	lda ($2D),y                 ; $CF19
	sta obj_type,x              ; $CF1B
	iny                         ; $CF1E
	lda ($2D),y                 ; $CF1F
	sta $05F0,x                 ; $CF21
	iny                         ; $CF24
	lda ($2D),y                 ; $CF25
	sta $0670,x                 ; $CF27
	iny                         ; $CF2A
	lda ($2D),y                 ; $CF2B
	sta $06F0,x                 ; $CF2D
	iny                         ; $CF30
	lda ($2D),y                 ; $CF31
	sta $0710,x                 ; $CF33
	iny                         ; $CF36
	lda ($2D),y                 ; $CF37
	sta $06B0,x                 ; $CF39
	iny                         ; $CF3C
	lda ($2D),y                 ; $CF3D
	sta $06D0,x                 ; $CF3F
	lda #$00                    ; $CF42
	sta $0570,x                 ; $CF44
	sta $0690,x                 ; $CF47
	sta $05D0,x                 ; $CF4A
	sta $0650,x                 ; $CF4D
	sta obj_phase,x             ; $CF50
	rts                         ; $CF53

SpawnObjectFromBlock:
	ldy #$07                    ; $CF54
	jsr CopyObjectTemplate      ; $CF56
	ldy #$06                    ; $CF59
	lda ($2D),y                 ; $CF5B
	cmp #$FF                    ; $CF5D
	bne @loc_CF62               ; $CF5F
	rts                         ; $CF61  ; (not seen executing)
@loc_CF62:
	asl a                       ; $CF62
	tay                         ; $CF63
	lda SpawnPatternTable,y     ; $CF64
	sta $2B                     ; $CF67
	lda SpawnPatternTable+1,y   ; $CF69
	sta $2C                     ; $CF6C
	jmp ($002B)                 ; $CF6E
SpawnPatternTable:
	.word SpawnPattern0, SpawnPattern1, SpawnPattern2, SpawnPattern3, SpawnPattern4
	.byte $7D, $CF, $60                                           ; $CF7B unread

SpawnPattern0:
	lda $D0                     ; $CF7E
	asl a                       ; $CF80
	asl a                       ; $CF81
	asl a                       ; $CF82
	asl a                       ; $CF83
	adc #$08                    ; $CF84
	sta $05B0,x                 ; $CF86
	lda $B0,x                   ; $CF89
	and #$40                    ; $CF8B
	beq @loc_CF96               ; $CF8D
	lda $60                     ; $CF8F  ; (not seen executing)
	clc                         ; $CF91  ; (not seen executing)
	adc #$08                    ; $CF92  ; (not seen executing)
	and #$0F                    ; $CF94  ; (not seen executing)
@loc_CF96:
	sta $0630,x                 ; $CF96
	rts                         ; $CF99

SpawnPattern1:
	lda $D0                     ; $CF9A  ; (not seen executing)
	asl a                       ; $CF9C  ; (not seen executing)
	asl a                       ; $CF9D  ; (not seen executing)
	asl a                       ; $CF9E  ; (not seen executing)
	asl a                       ; $CF9F  ; (not seen executing)
	adc #$08                    ; $CFA0  ; (not seen executing)
	sta $05B0,x                 ; $CFA2  ; (not seen executing)
	lda #$D4                    ; $CFA5  ; (not seen executing)
	sta $0630,x                 ; $CFA7  ; (not seen executing)
	rts                         ; $CFAA  ; (not seen executing)

SpawnPattern2:
	lda #$08                    ; $CFAB  ; (not seen executing)
	sta $05B0,x                 ; $CFAD  ; (not seen executing)
	lda $D0                     ; $CFB0  ; (not seen executing)
	asl a                       ; $CFB2  ; (not seen executing)
	asl a                       ; $CFB3  ; (not seen executing)
	asl a                       ; $CFB4  ; (not seen executing)
	asl a                       ; $CFB5  ; (not seen executing)
	adc #$08                    ; $CFB6  ; (not seen executing)
	sta $0630,x                 ; $CFB8  ; (not seen executing)
	rts                         ; $CFBB  ; (not seen executing)

SpawnPattern3:
	lda #$F8                    ; $CFBC  ; (not seen executing)
	sta $05B0,x                 ; $CFBE  ; (not seen executing)
	lda $D0                     ; $CFC1  ; (not seen executing)
	asl a                       ; $CFC3  ; (not seen executing)
	asl a                       ; $CFC4  ; (not seen executing)
	asl a                       ; $CFC5  ; (not seen executing)
	asl a                       ; $CFC6  ; (not seen executing)
	adc #$08                    ; $CFC7  ; (not seen executing)
	sta $0630,x                 ; $CFC9  ; (not seen executing)
	rts                         ; $CFCC  ; (not seen executing)

SpawnPattern4:
	lda $D0                     ; $CFCD  ; (not seen executing)
	asl a                       ; $CFCF  ; (not seen executing)
	asl a                       ; $CFD0  ; (not seen executing)
	asl a                       ; $CFD1  ; (not seen executing)
	asl a                       ; $CFD2  ; (not seen executing)
	adc #$08                    ; $CFD3  ; (not seen executing)
	sta $05B0,x                 ; $CFD5  ; (not seen executing)
	lda $27                     ; $CFD8  ; (not seen executing)
	sta $0630,x                 ; $CFDA  ; (not seen executing)
	rts                         ; $CFDD  ; (not seen executing)

AllocateObjects_Fail:  ; rts with carry set
	rts                         ; $CFDE

AllocateObjects:
	lda #$00                    ; $CFDF
	sta $2F                     ; $CFE1
	jsr FindFreeSlots           ; $CFE3
	bcs AllocateObjects_Fail    ; $CFE6
	lda $2F                     ; $CFE8
	ora $34                     ; $CFEA
	sta $2F                     ; $CFEC
	clc                         ; $CFEE
	rts                         ; $CFEF
	.byte $DD, $00, $7C, $10, $02, $49, $0C, $AA, $C0, $01, $8C, $13, $68, $C0, $00, $8C; $CFF0 unread
	.byte $15, $68, $C0, $00, $D1, $2D, $85, $3D, $C9, $00, $85, $2F, $18, $60; $D000 unread

UsePalette1:  ; = UM6578 $CFB8: block colours into sprite palette 1 ($0315-$0317/$0395-$0397), $34 = 1
	ldy #$00                    ; $D00E
	lda ($2D),y                 ; $D010
	sta $0315                   ; $D012
	iny                         ; $D015
	lda ($2D),y                 ; $D016
	sta $0395                   ; $D018
	iny                         ; $D01B
	lda ($2D),y                 ; $D01C
	sta $0316                   ; $D01E
	iny                         ; $D021
	lda ($2D),y                 ; $D022
	sta $0396                   ; $D024
	iny                         ; $D027
	lda ($2D),y                 ; $D028
	sta $0317                   ; $D02A
	iny                         ; $D02D
	lda ($2D),y                 ; $D02E
	sta $0397                   ; $D030
	lda #$01                    ; $D033
	sta $34                     ; $D035
	clc                         ; $D037
	rts                         ; $D038

FindFreeSlots:
	txa                         ; $D039
	pha                         ; $D03A
	ldx #$0C                    ; $D03B
	jsr PaletteMatches          ; $D03D
	pla                         ; $D040
	tax                         ; $D041
	bcc @loc_D04A               ; $D042
	lda #$03                    ; $D044  ; (not seen executing)
	sta $34                     ; $D046  ; (not seen executing)
	clc                         ; $D048  ; (not seen executing)
	rts                         ; $D049  ; (not seen executing)
@loc_D04A:
	txa                         ; $D04A
	pha                         ; $D04B
	ldx #$08                    ; $D04C
	jsr PaletteMatches          ; $D04E
	pla                         ; $D051
	tax                         ; $D052
	bcc @loc_D05B               ; $D053
	lda #$02                    ; $D055  ; (not seen executing)
	sta $34                     ; $D057  ; (not seen executing)
	clc                         ; $D059  ; (not seen executing)
	rts                         ; $D05A  ; (not seen executing)
@loc_D05B:
	txa                         ; $D05B
	pha                         ; $D05C
	ldx #$04                    ; $D05D
	jsr PaletteMatches          ; $D05F
	pla                         ; $D062
	tax                         ; $D063
	bcc @loc_D069               ; $D064
	jmp UsePalette1             ; $D066
@loc_D069:
	txa                         ; $D069
	pha                         ; $D06A
	ldx #$00                    ; $D06B
	jsr PaletteMatches          ; $D06D
	pla                         ; $D070
	tax                         ; $D071
	bcc @loc_D077               ; $D072
	jmp @loc_D084               ; $D074
@loc_D077:
	jsr CountObjectsByGroup     ; $D077
	lda $26                     ; $D07A
	beq UsePalette1             ; $D07C
	lda $25                     ; $D07E
	beq @loc_D084               ; $D080
	sec                         ; $D082
	rts                         ; $D083
@loc_D084:
	ldy #$00                    ; $D084
	lda ($2D),y                 ; $D086
	sta $0311                   ; $D088
	iny                         ; $D08B
	lda ($2D),y                 ; $D08C
	sta $0391                   ; $D08E
	iny                         ; $D091
	lda ($2D),y                 ; $D092
	sta $0312                   ; $D094
	iny                         ; $D097
	lda ($2D),y                 ; $D098
	sta $0392                   ; $D09A
	iny                         ; $D09D
	lda ($2D),y                 ; $D09E
	sta $0313                   ; $D0A0
	iny                         ; $D0A3
	lda ($2D),y                 ; $D0A4
	sta $0393                   ; $D0A6
	lda #$00                    ; $D0A9
	sta $34                     ; $D0AB
	clc                         ; $D0AD
	rts                         ; $D0AE

CountObjectsByGroup:
	lda #$00                    ; $D0AF
	sta $25                     ; $D0B1
	sta $26                     ; $D0B3
	ldy #$1F                    ; $D0B5
@loc_D0B7:
	lda a:$00B0,y               ; $D0B7
	bpl @loc_D0C1               ; $D0BA
	and #$03                    ; $D0BC
	tax                         ; $D0BE
	inc $25,x                   ; $D0BF
@loc_D0C1:
	lda $7C00,y                 ; $D0C1
	bpl @loc_D0CB               ; $D0C4
	and #$03                    ; $D0C6
	tax                         ; $D0C8
	inc $25,x                   ; $D0C9
@loc_D0CB:
	dey                         ; $D0CB
	bpl @loc_D0B7               ; $D0CC
	rts                         ; $D0CE

PaletteMatches_No:  ; clc / rts
	clc                         ; $D0CF
	rts                         ; $D0D0

PaletteMatches:
	ldy #$00                    ; $D0D1
	lda ($2D),y                 ; $D0D3
	cmp $0311,x                 ; $D0D5
	bne PaletteMatches_No       ; $D0D8
	iny                         ; $D0DA
	lda ($2D),y                 ; $D0DB
	cmp $0391,x                 ; $D0DD
	bne PaletteMatches_No       ; $D0E0
	iny                         ; $D0E2
	lda ($2D),y                 ; $D0E3
	cmp $0312,x                 ; $D0E5
	bne PaletteMatches_No       ; $D0E8
	iny                         ; $D0EA
	lda ($2D),y                 ; $D0EB
	cmp $0392,x                 ; $D0ED
	bne PaletteMatches_No       ; $D0F0
	iny                         ; $D0F2
	lda ($2D),y                 ; $D0F3
	cmp $0313,x                 ; $D0F5
	bne PaletteMatches_No       ; $D0F8
	iny                         ; $D0FA
	lda ($2D),y                 ; $D0FB
	cmp $0393,x                 ; $D0FD
	bne PaletteMatches_No       ; $D100
	sec                         ; $D102

FindFreeEnemySlot_None:  ; rts
	rts                         ; $D103

FindFreeEnemySlot:
	ldx $8A                     ; $D104
	bmi FindFreeEnemySlot_None  ; $D106
@loc_D108:
	lda $B0,x                   ; $D108
	bpl @loc_D10F               ; $D10A
	dex                         ; $D10C
	bpl @loc_D108               ; $D10D
@loc_D10F:
	stx $8A                     ; $D10F
	rts                         ; $D111

ScriptOp20_ToggleScript:  ; unused
	lda $86                     ; $D112  ; (not seen executing)
	eor #$01                    ; $D114  ; (not seen executing)
	sta $86                     ; $D116  ; (not seen executing)
	lda #$01                    ; $D118  ; (not seen executing)
	jmp ScriptSkipA             ; $D11A  ; (not seen executing)

ScriptOp21_Handler:
	lda ($84),y                 ; $D11D
	sta $680B                   ; $D11F
	lda #$02                    ; $D122
	jmp ScriptSkipA             ; $D124

ScriptOp22_Handler:
	lda ($84),y                 ; $D127  ; (not seen executing)
	sta $89                     ; $D129  ; (not seen executing)
	lda #$02                    ; $D12B  ; (not seen executing)
	jmp ScriptSkipA             ; $D12D  ; (not seen executing)

ScriptOp23_ScrollSpeed:
	lda ($84),y                 ; $D130
	sta scroll_speed            ; $D132
	sta $6823                   ; $D135
	lda #$02                    ; $D138
	jmp ScriptSkipA             ; $D13A

ScriptOp30_Handler:
	lda ($84),y                 ; $D13D
	sta sound_request           ; $D13F
	lda #$02                    ; $D142
	jmp ScriptSkipA             ; $D144

ScriptOp2F_Handler:
	lda #$01                    ; $D147
	sta $6822                   ; $D149
	sta $31                     ; $D14C
	sta $6825                   ; $D14E
	rts                         ; $D151

ScriptOp24_Handler:
	rts                         ; $D152  ; (not seen executing)

ScriptOp2C_Repeat:
	ldx $88                     ; $D153
	inc $88                     ; $D155
	lda ($84),y                 ; $D157
	sta $D2,x                   ; $D159
	lda $84                     ; $D15B
	clc                         ; $D15D
	adc #$02                    ; $D15E
	sta $84                     ; $D160
	sta $D6,x                   ; $D162
	lda $85                     ; $D164
	adc #$00                    ; $D166
	sta $85                     ; $D168
	sta $DA,x                   ; $D16A
	jmp ScriptStep              ; $D16C

ScriptRepeat_Finished:  ; repeat count exhausted: pop level, skip the end opcode
	dec $88                     ; $D16F
	lda #$01                    ; $D171
	jsr ScriptSkipA             ; $D173
	jmp ScriptStep              ; $D176

ScriptOp2D_EndRepeat:
	ldx $88                     ; $D179
	dex                         ; $D17B
	dec $D2,x                   ; $D17C
	beq ScriptRepeat_Finished   ; $D17E
	lda $D6,x                   ; $D180
	sta $84                     ; $D182
	lda $DA,x                   ; $D184
	sta $85                     ; $D186
	jmp ScriptStep              ; $D188

ScriptSkipA:  ; = UM6578 $D13D: script_ptr += A
	clc                         ; $D18B
	adc $84                     ; $D18C
	sta $84                     ; $D18E
	bcc @loc_D194               ; $D190
	inc $85                     ; $D192
@loc_D194:
	rts                         ; $D194

ScriptOp2E_Handler:
	inc $84                     ; $D195
	bne @loc_D19B               ; $D197
	inc $85                     ; $D199  ; (not seen executing)
@loc_D19B:
	rts                         ; $D19B
	.byte $08, $08, $C9, $D2, $85, $2E, $C9, $05, $85, $2D, $40, $DF, $CF, $90, $03, $2C; $D19C unread
	.byte $F0, $D1, $C0, $01, $D1, $84, $85, $25, $A8, $D1, $84, $85, $26, $C9, $0F, $85; $D1AC unread
	.byte $D0, $26, $26, $66, $25, $D0, $03, $2C, $EC, $D1, $C9, $08, $40, $12, $D2, $50; $D1BC unread
	.byte $03, $2C, $F0, $D1, $C0, $00, $98, $28, $40, $54, $CF, $68, $C8, $D5, $B0, $19; $D1CC unread
	.byte $F5, $D1, $D5, $B0, $D9, $FD, $D1, $9D, $70, $05, $E8, $A8, $A0, $08, $B0, $E6; $D1DC unread
	.byte $A6, $D0, $10, $CD, $C9, $03, $2C, $8B, $D1, $00, $20, $20, $20, $20, $20, $20; $D1EC unread
	.byte $20, $00, $10, $10                                      ; $D1FC unread
	.byte $10, $10, $10, $10, $10, $0B                            ; $D200 read
	.byte $30, $00, $02, $00, $80, $15, $00, $00, $02, $00, $05, $32, $85, $29, $C9, $00; $D206 unread
	.byte $85, $2B, $C9, $21, $58, $E5, $29, $85, $2C, $C6, $2B, $C4, $29, $C9, $00, $15; $D216 unread
	.byte $B0, $E8, $88, $B0, $FA, $0A, $D0, $03, $C6, $2B, $60, $E6, $2B, $C5, $2B, $A5; $D226 unread
	.byte $2C, $B0, $E6, $C9, $FF, $60                            ; $D236 unread

ListFreePlayerShotSlots:  ; -> $0970 list
	sta $D0                     ; $D23C
	ldy #$0B                    ; $D23E
@loc_D240:
	lda a:$00A0,y               ; $D240
	bmi @loc_D250               ; $D243
	tya                         ; $D245
	ldy $D0                     ; $D246
	sta $6900,y                 ; $D248
	tay                         ; $D24B
	dec $D0                     ; $D24C
	beq @loc_D253               ; $D24E
@loc_D250:
	dey                         ; $D250
	bpl @loc_D240               ; $D251
@loc_D253:
	rts                         ; $D253

StartGameOverDelay:  ; last life lost: enemy-shot slot 0 becomes type 8, a 128-frame timer that ends the game
	lsr $98                     ; $D254
	lda #$82                    ; $D256
	sta $7C00                   ; $D258
	lda #$08                    ; $D25B
	sta eshot_type              ; $D25D
	lda #$80                    ; $D260
	sta $7D00                   ; $D262
	sta $7C80                   ; $D265
	lda #$00                    ; $D268
	sta $7CE0                   ; $D26A
	sta $7C60                   ; $D26D
	sta $7D40                   ; $D270
	sta $7CC0                   ; $D273
	sta $7D20                   ; $D276
	sta $7CA0                   ; $D279
	lda #$80                    ; $D27C
	sta $7D60                   ; $D27E
	rts                         ; $D281
	.byte $8A, $28, $C2, $0F, $36, $A0, $AA, $B0, $FB, $68, $CA, $60; $D282 unread
	.byte $36, $00, $16, $00, $06, $00, $00, $80, $01, $00, $03, $00, $00, $01, $12, $00; $D28E read
	.byte $00, $17, $00, $30, $00, $00, $80, $00, $00, $04, $00, $00, $01, $12, $36, $00; $D29E read
	.byte $16, $00, $06, $00, $00, $80, $02, $00, $03, $00, $00, $01, $12, $3C, $00, $21; $D2AE read
	.byte $00, $02, $00, $00, $80, $02, $00, $03, $00, $00, $01, $12, $16, $00, $06, $00; $D2BE read
	.byte $36, $00, $00, $80, $03, $00, $02, $00, $00, $01, $12   ; $D2CE read
	.byte $13, $00, $02, $00, $33, $00, $00, $80, $03, $00, $02, $00, $00, $01, $12; $D2D9 unread
	.byte $21, $00, $02, $00, $3C, $00, $00, $80, $04, $00, $02, $00, $00, $01, $12, $16; $D2E8 read
	.byte $00, $06, $00, $36, $00, $00, $80, $05, $00, $02, $00, $00, $01, $12, $10, $00; $D2F8 read
	.byte $2D, $00, $30, $00, $00, $80, $05, $00, $02, $00, $00, $01, $12, $17, $00, $21; $D308 read
	.byte $00, $30, $00, $00, $80, $06, $00, $04, $00, $08, $01, $12; $D318 read
	.byte $17, $00, $00, $00, $30, $00, $00, $80, $06, $00, $04, $00, $08, $01, $12; $D324 unread
	.byte $38, $00, $27, $00, $08, $00, $00, $80, $0B, $00, $02, $00, $00, $05, $12, $30; $D333 read
	.byte $00, $10, $00, $15, $00, $00, $80, $0C, $00, $02, $00, $00, $01, $12, $17, $00; $D343 read
	.byte $27, $00, $38, $00, $11, $00, $22, $00, $3C, $00        ; $D353 read
	.byte $00                                                     ; $D35D unread
	.byte $80, $0D, $00, $00, $00, $00, $7F, $43, $14, $00, $24, $00, $30, $00, $16, $00; $D35E read
	.byte $27, $00, $38, $00                                      ; $D36E read
	.byte $00                                                     ; $D372 unread
	.byte $80, $0E, $00, $00, $00, $00, $7F, $43, $2D, $00, $10, $00, $30, $00, $1C, $00; $D373 read
	.byte $21, $00, $3C, $00                                      ; $D383 read
	.byte $00                                                     ; $D387 unread
	.byte $80, $0F, $00, $00, $00, $00, $7F, $43, $1C, $00, $2B, $00, $3B, $00, $06, $00; $D388 read
	.byte $27, $00, $38, $00                                      ; $D398 read
	.byte $00                                                     ; $D39C unread
	.byte $80, $10, $00, $00, $00, $00, $7F, $43, $3B, $06, $37, $33, $1C, $26; $D39D read
	.byte $00                                                     ; $D3AB unread
	.byte $A2, $07, $00, $00, $20, $00, $FF, $12                  ; $D3AC read

RunObjectPhase:
	lda #$3C                    ; $D3B4
	jsr SetPrgBank              ; $D3B6
	jsr RunObjectPhaseJob       ; $D3B9
	rts                         ; $D3BC

RunObjectPhaseJob:
	lda $39                     ; $D3BD
	and #$03                    ; $D3BF
	asl a                       ; $D3C1
	tay                         ; $D3C2
	lda ObjectPhaseJobTable,y   ; $D3C3
	sta $25                     ; $D3C6
	lda ObjectPhaseJobTable+1,y ; $D3C8
	sta $26                     ; $D3CB
	jmp ($0025)                 ; $D3CD
ObjectPhaseJobTable:
	.word ObjectPhaseJob0, ObjectPhaseJob1, ObjectPhaseJob2, ObjectPhaseJob3

ObjectPhaseJob0:
	jsr $804D                   ; $D3D8
	jsr $891F                   ; $D3DB
	jsr $84E8                   ; $D3DE
	jmp $8853                   ; $D3E1

ObjectPhaseJob1:
	jsr $891F                   ; $D3E4
	jsr $804D                   ; $D3E7
	jsr $84E8                   ; $D3EA
	jmp $8853                   ; $D3ED

ObjectPhaseJob2:
	jsr $804D                   ; $D3F0
	jsr $8853                   ; $D3F3
	jsr $891F                   ; $D3F6
	jmp $84E8                   ; $D3F9

ObjectPhaseJob3:
	jsr $804D                   ; $D3FC
	jsr $8853                   ; $D3FF
	jsr $891F                   ; $D402
	jmp $84E8                   ; $D405

AngleToVelocity:  ; A = direction -> 16-bit dx/dy from the tables at $D526/$D566
	asl a                       ; $D408
	tax                         ; $D409
	lda AngleTableX_Lo,x        ; $D40A
	sta $25                     ; $D40D
	lda AngleTableX_Hi,x        ; $D40F
	sta $26                     ; $D412
	lda AngleTableY_Lo,x        ; $D414
	sta $27                     ; $D417
	lda AngleTableY_Hi,x        ; $D419
	sta $28                     ; $D41C
	rts                         ; $D41E

ComputeVelocity:  ; = UM6578 $D2D6
	cpy #$04                    ; $D41F
	bne @loc_D426               ; $D421
	jmp ComputeVelocity_Speed4  ; $D423  ; (not seen executing)
@loc_D426:
	cpy #$08                    ; $D426
	bne @loc_D42D               ; $D428
	jmp ComputeVelocity_Speed8  ; $D42A  ; (not seen executing)
@loc_D42D:
	stx $D1                     ; $D42D
	sty $D0                     ; $D42F
	asl a                       ; $D431
	tax                         ; $D432
	tya                         ; $D433
	pha                         ; $D434
	lda #$00                    ; $D435
	sta $25                     ; $D437
	sta $26                     ; $D439
	sta $27                     ; $D43B
	sta $28                     ; $D43D
	lda VelocityTableX_Lo,x     ; $D43F
	sta $29                     ; $D442
	lda VelocityTableX_Hi,x     ; $D444
	sta $2A                     ; $D447
	lda VelocityTableY_Lo,x     ; $D449
	sta $2B                     ; $D44C
	lda VelocityTableY_Hi,x     ; $D44E
	sta $2C                     ; $D451
	ldy #$07                    ; $D453
@loc_D455:
	lsr $D0                     ; $D455
	bcc @loc_D45C               ; $D457
	jsr AddVelocityPair         ; $D459
@loc_D45C:
	asl $29                     ; $D45C
	rol $2A                     ; $D45E
	asl $2B                     ; $D460
	rol $2C                     ; $D462
	dey                         ; $D464
	bpl @loc_D455               ; $D465
	pla                         ; $D467
	tay                         ; $D468
	ldx $D1                     ; $D469
	rts                         ; $D46B

AddVelocityPair:
	lda $25                     ; $D46C
	clc                         ; $D46E
	adc $29                     ; $D46F
	sta $25                     ; $D471
	lda $26                     ; $D473
	adc $2A                     ; $D475
	sta $26                     ; $D477
	lda $27                     ; $D479
	clc                         ; $D47B
	adc $2B                     ; $D47C
	sta $27                     ; $D47E
	lda $28                     ; $D480
	adc $2C                     ; $D482
	sta $28                     ; $D484
	rts                         ; $D486

ComputeVelocity_Speed4:  ; (never used) VelocityTable entry * 4
	sty $D1                     ; $D487  ; (not seen executing)
	asl a                       ; $D489  ; (not seen executing)
	tay                         ; $D48A  ; (not seen executing)
	lda VelocityTableX_Hi,y     ; $D48B  ; (not seen executing)
	sta $26                     ; $D48E  ; (not seen executing)
	lda VelocityTableX_Lo,y     ; $D490  ; (not seen executing)
	asl a                       ; $D493  ; (not seen executing)
	rol $26                     ; $D494  ; (not seen executing)
	asl a                       ; $D496  ; (not seen executing)
	rol $26                     ; $D497  ; (not seen executing)
	sta $25                     ; $D499  ; (not seen executing)
	lda VelocityTableY_Hi,y     ; $D49B  ; (not seen executing)
	sta $28                     ; $D49E  ; (not seen executing)
	lda VelocityTableY_Lo,y     ; $D4A0  ; (not seen executing)
	asl a                       ; $D4A3  ; (not seen executing)
	rol $28                     ; $D4A4  ; (not seen executing)
	asl a                       ; $D4A6  ; (not seen executing)
	rol $28                     ; $D4A7  ; (not seen executing)
	sta $27                     ; $D4A9  ; (not seen executing)
	ldy $D0                     ; $D4AB  ; (not seen executing)
	rts                         ; $D4AD  ; (not seen executing)

ComputeVelocity_Speed8:  ; (never used) VelocityTable entry * 8
	sty $D0                     ; $D4AE  ; (not seen executing)
	asl a                       ; $D4B0  ; (not seen executing)
	tay                         ; $D4B1  ; (not seen executing)
	lda VelocityTableX_Hi,y     ; $D4B2  ; (not seen executing)
	sta $26                     ; $D4B5  ; (not seen executing)
	lda VelocityTableX_Lo,y     ; $D4B7  ; (not seen executing)
	asl a                       ; $D4BA  ; (not seen executing)
	rol $26                     ; $D4BB  ; (not seen executing)
	asl a                       ; $D4BD  ; (not seen executing)
	rol $26                     ; $D4BE  ; (not seen executing)
	asl a                       ; $D4C0  ; (not seen executing)
	rol $26                     ; $D4C1  ; (not seen executing)
	sta $25                     ; $D4C3  ; (not seen executing)
	lda VelocityTableY_Hi,y     ; $D4C5  ; (not seen executing)
	sta $28                     ; $D4C8  ; (not seen executing)
	lda VelocityTableY_Lo,y     ; $D4CA  ; (not seen executing)
	asl a                       ; $D4CD  ; (not seen executing)
	rol $28                     ; $D4CE  ; (not seen executing)
	asl a                       ; $D4D0  ; (not seen executing)
	rol $28                     ; $D4D1  ; (not seen executing)
	asl a                       ; $D4D3  ; (not seen executing)
	rol $28                     ; $D4D4  ; (not seen executing)
	sta $27                     ; $D4D6  ; (not seen executing)
	ldy $D1                     ; $D4D8  ; (not seen executing)
	rts                         ; $D4DA  ; (not seen executing)

SetObjectVelocityFromAngle:
	lda $0710,x                 ; $D4DB

SetObjectVelocity:  ; = UM6578 $D395
	jsr ComputeVelocity         ; $D4DE
	lda $25                     ; $D4E1
	sta $05D0,x                 ; $D4E3
	lda $26                     ; $D4E6
	sta $05F0,x                 ; $D4E8
	lda $27                     ; $D4EB
	sta $0650,x                 ; $D4ED
	lda $28                     ; $D4F0
	sta $0670,x                 ; $D4F2
	rts                         ; $D4F5

ComputeVelocity_Table:
	stx $D0                     ; $D4F6
	asl a                       ; $D4F8
	tax                         ; $D4F9
	lda VelocityTableX_Lo,x     ; $D4FA
	sta $25                     ; $D4FD
	lda VelocityTableX_Hi,x     ; $D4FF
	asl $25                     ; $D502
	rol a                       ; $D504
	asl $25                     ; $D505
	rol a                       ; $D507
	asl $25                     ; $D508
	rol a                       ; $D50A
	sta $04D0,y                 ; $D50B
	lda $25                     ; $D50E
	sta $04C0,y                 ; $D510
	lda VelocityTableY_Lo,x     ; $D513
	sta $27                     ; $D516
	lda VelocityTableY_Hi,x     ; $D518
	asl $27                     ; $D51B
	rol a                       ; $D51D
	asl $27                     ; $D51E
	rol a                       ; $D520
	asl $27                     ; $D521
	rol a                       ; $D523
	sta $0510,y                 ; $D524
	lda $27                     ; $D527
	sta $0500,y                 ; $D529
	ldx $D0                     ; $D52C
	rts                         ; $D52E
VelocityTableX_Lo:  ; 16-bit components, interleaved lo/hi, indexed by direction*2
	.byte $00                                                     ; $D52F read
VelocityTableX_Hi:
	.byte $00, $0C, $00, $18, $00, $24, $00, $30, $00, $3E, $00, $4A, $00, $56, $00, $60; $D530 read
	.byte $00, $6C, $00, $78, $00, $82, $00, $8E, $00, $98, $00, $A2, $00, $AA, $00, $B4; $D540 read
	.byte $00, $BC, $00, $C4, $00, $CC, $00, $D4, $00, $DA, $00, $E0, $00, $E6, $00, $EC; $D550 read
	.byte $00, $F0, $00, $F4, $00, $F8, $00, $FA, $00, $FC, $00, $FE, $00, $FE, $00; $D560 read
VelocityTableY_Lo:
	.byte $00                                                     ; $D56F read
VelocityTableY_Hi:
	.byte $01, $FE, $00, $FE, $00, $FC, $00, $FA, $00, $F8, $00, $F4, $00, $F0, $00, $EC; $D570 read
	.byte $00, $E6, $00, $E0, $00, $DA, $00, $D4, $00, $CC, $00, $C4, $00, $BC, $00, $B4; $D580 read
	.byte $00, $AA, $00, $A2, $00, $98, $00, $8E, $00, $82, $00, $78, $00, $6C, $00, $60; $D590 read
	.byte $00, $56, $00, $4A, $00, $3E, $00, $30, $00, $24, $00, $18, $00, $0C, $00, $00; $D5A0 read
	.byte $00, $F4, $FF, $E8, $FF, $DC, $FF, $D0, $FF, $C2, $FF, $B6, $FF, $AA, $FF, $A0; $D5B0 read
	.byte $FF, $94, $FF, $88, $FF, $7E, $FF, $72, $FF, $68, $FF, $5E, $FF, $56, $FF, $4C; $D5C0 read
	.byte $FF, $44, $FF, $3C, $FF, $34, $FF, $2C, $FF, $26, $FF, $20, $FF, $1A, $FF, $14; $D5D0 read
	.byte $FF, $10, $FF, $0C, $FF, $08, $FF, $06, $FF, $04, $FF, $02, $FF, $02, $FF, $00; $D5E0 read
	.byte $FF, $02, $FF, $02, $FF, $04, $FF, $06, $FF, $08, $FF, $0C, $FF, $10, $FF, $14; $D5F0 read
	.byte $FF, $1A, $FF, $20, $FF, $26, $FF, $2C, $FF, $34, $FF, $3C, $FF, $44, $FF, $4C; $D600 read
	.byte $FF, $56, $FF, $5E, $FF, $68, $FF, $72, $FF, $7E, $FF, $88, $FF, $94, $FF, $A0; $D610 read
	.byte $FF, $AA, $FF, $B6, $FF, $C2, $FF, $D0, $FF, $DC, $FF, $E8, $FF, $F4, $FF, $00; $D620 read
	.byte $00, $0C, $00, $18, $00, $24, $00, $30, $00, $3E, $00, $4A, $00, $56, $00, $60; $D630 read
	.byte $00, $6C, $00, $78, $00, $82, $00, $8E, $00, $98, $00, $A2, $00, $AA, $00, $B4; $D640 read
	.byte $00, $BC, $00, $C4, $00, $CC, $00, $D4, $00, $DA, $00, $E0, $00, $E6, $00, $EC; $D650 read
	.byte $00, $F0, $00, $F4, $00, $F8, $00, $FA, $00, $FC, $00, $FE, $00, $FE, $00; $D660 read
AngleTableX_Lo:  ; AngleToVelocity tables
	.byte $00                                                     ; $D66F read
AngleTableX_Hi:
	.byte $00                                                     ; $D670 read
	.byte $80, $01, $00, $03, $80, $04, $00, $06, $C0, $07, $40, $09, $C0, $0A; $D671 unread
	.byte $00, $0C                                                ; $D67F read
	.byte $80, $0D, $00, $0F, $40, $10, $C0, $11, $00, $13, $40, $14, $40, $15; $D681 unread
	.byte $80, $16                                                ; $D68F read
	.byte $80, $17, $80, $18, $80, $19, $80, $1A                  ; $D691 unread
	.byte $40, $1B, $00, $1C, $C0, $1C, $80, $1D, $00, $1E, $80, $1E, $00, $1F, $40, $1F; $D699 read
	.byte $80, $1F, $C0, $1F, $C0, $1F                            ; $D6A9 read
AngleTableY_Lo:
	.byte $00                                                     ; $D6AF read
AngleTableY_Hi:
	.byte $20, $C0, $1F, $C0, $1F, $80, $1F, $40, $1F, $00, $1F, $80, $1E, $00, $1E, $80; $D6B0 read
	.byte $1D, $C0, $1C, $00, $1C, $40, $1B, $80, $1A, $80, $19, $80, $18, $80, $17, $80; $D6C0 read
	.byte $16, $40, $15, $40, $14, $00, $13, $C0, $11, $40, $10, $00, $0F, $80, $0D, $00; $D6D0 read
	.byte $0C, $C0, $0A, $40, $09, $C0, $07, $00, $06, $80, $04, $00, $03, $80, $01, $00; $D6E0 read
	.byte $00, $80, $FE, $00, $FD, $80, $FB, $00, $FA, $40, $F8, $C0, $F6, $40, $F5, $00; $D6F0 read
	.byte $F4, $80, $F2, $00, $F1, $C0, $EF, $40, $EE, $00, $ED, $C0, $EB, $C0, $EA, $80; $D700 read
	.byte $E9, $80, $E8, $80, $E7, $80, $E6, $80, $E5, $C0, $E4, $00, $E4, $40, $E3, $80; $D710 read
	.byte $E2, $00, $E2, $80, $E1, $00, $E1, $C0, $E0, $80, $E0, $40, $E0, $40, $E0, $00; $D720 read
	.byte $E0, $40, $E0, $40, $E0, $80, $E0, $C0, $E0, $00, $E1, $80, $E1, $00, $E2, $80; $D730 read
	.byte $E2, $40, $E3, $00, $E4, $C0, $E4, $80, $E5, $80, $E6, $80, $E7, $80, $E8, $80; $D740 read
	.byte $E9, $C0, $EA, $C0, $EB, $00, $ED, $40, $EE, $C0, $EF, $00, $F1, $80, $F2, $00; $D750 read
	.byte $F4, $40, $F5, $C0, $F6, $40, $F8, $00, $FA             ; $D760 read
	.byte $80, $FB, $00, $FD, $80, $FE                            ; $D769 unread
	.byte $00, $00                                                ; $D76F read
	.byte $80, $01, $00, $03, $80, $04, $00, $06, $C0, $07, $40, $09, $C0, $0A; $D771 unread
	.byte $00, $0C                                                ; $D77F read
	.byte $80, $0D, $00, $0F, $40, $10, $C0, $11, $00, $13, $40, $14, $40, $15; $D781 unread
	.byte $80, $16                                                ; $D78F read
	.byte $80, $17, $80, $18, $80, $19, $80, $1A, $40, $1B, $00, $1C, $C0, $1C; $D791 unread
	.byte $80, $1D                                                ; $D79F read
	.byte $00, $1E, $80, $1E, $00, $1F, $40, $1F, $80, $1F, $C0, $1F, $C0, $1F; $D7A1 unread

CheckCollisions:
	lda $32                     ; $D7AF
	bne @loc_D7C7               ; $D7B1
	lda $9A                     ; $D7B3
	cmp #$04                    ; $D7B5
	beq @loc_D7C7               ; $D7B7
	lda $39                     ; $D7B9
	lsr a                       ; $D7BB
	bcc @loc_D7C1               ; $D7BC
	jmp @loc_D7C8               ; $D7BE
@loc_D7C1:
	jsr CollidePlayerWithObjects; $D7C1
	jsr CollidePlayerWithShots  ; $D7C4
@loc_D7C7:
	rts                         ; $D7C7
@loc_D7C8:
	ldx #$00                    ; $D7C8

CollideShotsWithObjects:
	txa                         ; $D7CA
	pha                         ; $D7CB
	lda $B0,x                   ; $D7CC
	bpl CollideShotsWithObjects_Next; $D7CE
	and #$40                    ; $D7D0
	bne CollideShotsWithObjects_Next; $D7D2
	lda $06B0,x                 ; $D7D4
	beq CollideShotsWithObjects_Next; $D7D7
	jsr GetObjectHitbox         ; $D7D9
	ldy #$0F                    ; $D7DC
@loc_D7DE:
	jsr CheckObjectAgainstList  ; $D7DE
	dey                         ; $D7E1
	bpl @loc_D7DE               ; $D7E2

CollideShotsWithObjects_Next:
	pla                         ; $D7E4
	tax                         ; $D7E5
	inx                         ; $D7E6
	cpx #$20                    ; $D7E7
	bne CollideShotsWithObjects ; $D7E9
	rts                         ; $D7EB

CheckObjectAgainstList:
	tya                         ; $D7EC
	pha                         ; $D7ED
	lda a:$00A0,y               ; $D7EE
	bpl @loc_D803               ; $D7F1
	lda $0480,y                 ; $D7F3
	beq @loc_D803               ; $D7F6
	jsr TestOverlap             ; $D7F8
	bcs @loc_D803               ; $D7FB
	pla                         ; $D7FD
	pla                         ; $D7FE
	pla                         ; $D7FF
	jmp CollideShotsWithObjects_Next; $D800
@loc_D803:
	pla                         ; $D803
	tay                         ; $D804
	rts                         ; $D805

TestOverlap:  ; |dx| < w and |dy| < h on half-resolution coordinates
	lda $04B0,y                 ; $D806
	lsr a                       ; $D809
	sec                         ; $D80A
	sbc $2D                     ; $D80B
	bpl @loc_D814               ; $D80D
	eor #$FF                    ; $D80F
	clc                         ; $D811
	adc #$01                    ; $D812
@loc_D814:
	cmp $2F                     ; $D814
	bcs @loc_D82F               ; $D816
	lda $04F0,y                 ; $D818
	lsr a                       ; $D81B
	sec                         ; $D81C
	sbc $2E                     ; $D81D
	bpl @loc_D826               ; $D81F
	eor #$FF                    ; $D821
	clc                         ; $D823
	adc #$01                    ; $D824
@loc_D826:
	cmp $34                     ; $D826
	bcs @loc_D82F               ; $D828
	jsr DamageObject            ; $D82A
	clc                         ; $D82D
	rts                         ; $D82E
@loc_D82F:
	sec                         ; $D82F
	rts                         ; $D830

GetObjectHitbox:  ; size from the per-type table at $DD09
	lda $05B0,x                 ; $D831
	lsr a                       ; $D834
	sta $2D                     ; $D835
	lda $0630,x                 ; $D837
	lsr a                       ; $D83A
	sta $2E                     ; $D83B
	lda obj_type,x              ; $D83D
	asl a                       ; $D840
	tay                         ; $D841
	lda ObjectHitboxW,y         ; $D842
	clc                         ; $D845
	adc #$04                    ; $D846
	sta $2F                     ; $D848
	lda ObjectHitboxH,y         ; $D84A
	clc                         ; $D84D
	adc #$04                    ; $D84E
	sta $34                     ; $D850
	rts                         ; $D852

KillAllObjects:
	ldx #$1F                    ; $D853
@loc_D855:
	lda $B0,x                   ; $D855
	bpl @loc_D85C               ; $D857
	jsr RunObjectHitHandler     ; $D859
@loc_D85C:
	dex                         ; $D85C
	bpl @loc_D855               ; $D85D
	rts                         ; $D85F
	.byte $2C, $53, $D8, $C2, $1F, $D5, $B0, $10, $06, $40, $AB, $D8, $AA, $10, $F6, $60; $D860 unread

RemovePlayerShot:  ; = UM6578 $D724: clears $0480,y/$0490,y
	lda #$00                    ; $D870
	sta $0480,y                 ; $D872
	sta $0490,y                 ; $D875
	rts                         ; $D878

DamageObject_Done:  ; rts
	rts                         ; $D879

DamageObject:  ; subtract a hit point ($0730,x); at zero award points and run the hit handler
	jsr FlagBossHit             ; $D87A
	lda $06B0,x                 ; $D87D
	bmi DamageObject_Done       ; $D880
	cmp #$01                    ; $D882
	bne @loc_D88D               ; $D884
	lda a:$00A0,y               ; $D886
	and #$40                    ; $D889
	bne @loc_D890               ; $D88B
@loc_D88D:
	jsr RemovePlayerShot        ; $D88D
@loc_D890:
	dec $06B0,x                 ; $D890
	bne DamageObject_Done       ; $D893
	jsr AwardPoints             ; $D895
	lda obj_type,x              ; $D898
	asl a                       ; $D89B
	tay                         ; $D89C
	lda ObjectHitTable,y        ; $D89D
	sta $25                     ; $D8A0
	lda ObjectHitTable+1,y      ; $D8A2
	sta $26                     ; $D8A5
	jmp ($0025)                 ; $D8A7

RunObjectHitHandler_Done:  ; rts
	rts                         ; $D8AA  ; (not seen executing)

RunObjectHitHandler:  ; jmp through the per-type table at $D923
	lda $06B0,x                 ; $D8AB
	bmi RunObjectHitHandler_Done; $D8AE
	lda obj_type,x              ; $D8B0
	asl a                       ; $D8B3
	tay                         ; $D8B4
	lda ObjectHitTable,y        ; $D8B5
	sta $25                     ; $D8B8
	lda ObjectHitTable+1,y      ; $D8BA
	sta $26                     ; $D8BD
	jmp ($0025)                 ; $D8BF
	.byte $60, $60, $C2, $1F, $DD, $71, $06, $10, $19, $DD, $71, $07, $2A, $E5, $2B, $69; $D8C2 unread
	.byte $1C, $A9, $38, $D0, $0D, $DD, $F1, $06, $2A, $E5, $2C, $A9, $38, $D0, $03, $9D; $D8D2 unread
	.byte $71, $06, $AA, $10, $DF, $60                            ; $D8E2 unread

CollidePlayerWithObjects:
	lda $9A                     ; $D8E8
	bne @loc_D945               ; $D8EA
	lda player_x                ; $D8EC
	lsr a                       ; $D8EF
	sta $2D                     ; $D8F0
	lda player_y                ; $D8F2
	lsr a                       ; $D8F5
	sta $2E                     ; $D8F6
	lda #$1F                    ; $D8F8
	sta $D0                     ; $D8FA
@loc_D8FC:
	ldx $D0                     ; $D8FC
	lda $B0,x                   ; $D8FE
	bpl @loc_D941               ; $D900
	lda $B0,x                   ; $D902
	and #$20                    ; $D904
	bne @loc_D941               ; $D906
	lda obj_type,x              ; $D908
	asl a                       ; $D90B
	tay                         ; $D90C
	lda ObjectHitboxW,y         ; $D90D
	clc                         ; $D910
	adc #$02                    ; $D911
	sta $2F                     ; $D913
	lda $05B0,x                 ; $D915
	lsr a                       ; $D918
	sec                         ; $D919
	sbc $2D                     ; $D91A
	bpl @loc_D923               ; $D91C
	eor #$FF                    ; $D91E
	clc                         ; $D920
	adc #$01                    ; $D921
@loc_D923:
	cmp $2F                     ; $D923
	bcs @loc_D941               ; $D925
	lda ObjectHitboxH,y         ; $D927
	clc                         ; $D92A
	adc #$02                    ; $D92B
	sta $34                     ; $D92D
	lda $0630,x                 ; $D92F
	lsr a                       ; $D932
	sec                         ; $D933
	sbc $2E                     ; $D934
	bpl @loc_D93D               ; $D936
	eor #$FF                    ; $D938
	clc                         ; $D93A
	adc #$01                    ; $D93B
@loc_D93D:
	cmp $34                     ; $D93D
	bcc @loc_D946               ; $D93F
@loc_D941:
	dec $D0                     ; $D941
	bpl @loc_D8FC               ; $D943
@loc_D945:
	rts                         ; $D945
@loc_D946:
	lda obj_type,x              ; $D946
	sec                         ; $D949
	sbc #$25                    ; $D94A
	bcs PlayerHit_Dispatch      ; $D94C
	bit $98                     ; $D94E
	bvs @loc_D941               ; $D950
	lda $06B0,x                 ; $D952
	beq @loc_D941               ; $D955
	jmp PlayerHit               ; $D957

PlayerHit:  ; unless invincible: sound $12, flag the player as hit
	bit $98                     ; $D95A
	bvs @loc_D980               ; $D95C
	lda #$12                    ; $D95E
	sta sound_request           ; $D960
	ldy #$00                    ; $D963
@loc_D965:
	lda $98                     ; $D965
	ora #$04                    ; $D967
	sta $98                     ; $D969
	lda #$01                    ; $D96B
	sta $9A                     ; $D96D
	lda #$00                    ; $D96F
	sta player_bank_frame       ; $D971
	sta $6806                   ; $D974
	dey                         ; $D977
	bpl @loc_D965               ; $D978
	lda $98                     ; $D97A
	ora #$44                    ; $D97C
	sta $98                     ; $D97E
@loc_D980:
	rts                         ; $D980

PlayerHit_Dispatch:
	pha                         ; $D981
	lda #$10                    ; $D982
	sta sound_request           ; $D984
	pla                         ; $D987
	asl a                       ; $D988
	tay                         ; $D989
	lda PlayerHitTable,y        ; $D98A
	sta $25                     ; $D98D
	lda PlayerHitTable+1,y      ; $D98F
	sta $26                     ; $D992
	jmp ($0025)                 ; $D994
PlayerHitTable:
	.word PlayerHit_Case0, PlayerHit_Case1, PlayerHit_Case2

PlayerHit_Case1:
	lsr $B0,x                   ; $D99D
	stx $25                     ; $D99F
	ldx cur_player              ; $D9A1
	lda lives,x                 ; $D9A4
	cmp #$06                    ; $D9A7
	bcs @loc_D9B1               ; $D9A9
	inc lives,x                 ; $D9AB
	ldx $25                     ; $D9AE
	rts                         ; $D9B0
@loc_D9B1:
	jmp AwardPoints             ; $D9B1  ; (not seen executing)
	.byte $07, $07, $07, $07, $07, $07, $63, $63                  ; $D9B4 unread

PlayerHit_Case0:
	lsr $B0,x                   ; $D9BC
	lda #$51                    ; $D9BE
	sta $06D0,x                 ; $D9C0
	jsr AwardPoints             ; $D9C3
	lda $6809                   ; $D9C6
	cmp #$0F                    ; $D9C9
	beq @loc_D9D0               ; $D9CB
	inc $6809                   ; $D9CD
@loc_D9D0:
	rts                         ; $D9D0

PlayerHit_Case2:
	lsr $B0,x                   ; $D9D1
	lda #$00                    ; $D9D3
	sta $6808                   ; $D9D5
	lda $0570,x                 ; $D9D8
	cmp $93                     ; $D9DB
	bne @loc_D9EB               ; $D9DD
	lda $94                     ; $D9DF
	cmp #$02                    ; $D9E1
	bne @loc_D9E8               ; $D9E3
	jmp AwardPoints             ; $D9E5  ; (not seen executing)
@loc_D9E8:
	inc $94                     ; $D9E8
	rts                         ; $D9EA
@loc_D9EB:
	sta $93                     ; $D9EB
	rts                         ; $D9ED
ObjectHitTable:
	.word ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode
	.word ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjType0D_Hit, ObjType0D_Hit, ObjType0D_Hit
	.word ObjType0D_Hit, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode
	.word ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode
	.word ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode
	.word ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode, ObjHit_Explode

ObjType0D_Hit:
	lda #$00                    ; $DA4A
	sta $6819                   ; $DA4C
	lda #$01                    ; $DA4F
	sta $6818                   ; $DA51
	lsr $CD                     ; $DA54
	lsr $CE                     ; $DA56
	jsr ObjHit_Explode          ; $DA58
	rts                         ; $DA5B

ObjHit_Explode:  ; most object types: sound $11, turn into an explosion (type $21)
	lda #$11                    ; $DA5C
	sta sound_request           ; $DA5E
	lda #$20                    ; $DA61
	sta obj_phase,x             ; $DA63
	lda $39                     ; $DA66
	lsr a                       ; $DA68
	lsr a                       ; $DA69
	and #$01                    ; $DA6A
	ora #$8E                    ; $DA6C
	sta $B0,x                   ; $DA6E
	lda #$21                    ; $DA70
	sta obj_type,x              ; $DA72
	lda #$00                    ; $DA75
	sta $0570,x                 ; $DA77
	sta $06B0,x                 ; $DA7A
	lda #$06                    ; $DA7D
	sta $0690,x                 ; $DA7F
	txa                         ; $DA82
	eor $39                     ; $DA83
	asl a                       ; $DA85
	asl a                       ; $DA86
	asl a                       ; $DA87
	sta $06F0,x                 ; $DA88
	txa                         ; $DA8B
	eor $37                     ; $DA8C
	sta $0710,x                 ; $DA8E
	inc $680C                   ; $DA91
	bne @loc_DAA3               ; $DA94
	inc $680D                   ; $DA96
	lda $680D                   ; $DA99
	ldy $30                     ; $DA9C
	and ExplosionDrop,y         ; $DA9E
	beq @loc_DAC3               ; $DAA1
@loc_DAA3:
	lda $680C                   ; $DAA3
	and #$0F                    ; $DAA6
	bne @loc_DAC2               ; $DAA8
	lda $680C                   ; $DAAA
	lsr a                       ; $DAAD
	lsr a                       ; $DAAE
	lsr a                       ; $DAAF
	lsr a                       ; $DAB0
	and #$07                    ; $DAB1
	asl a                       ; $DAB3
	tay                         ; $DAB4
	lda ExplosionTable,y        ; $DAB5
	sta $25                     ; $DAB8
	lda ExplosionTable+1,y      ; $DABA
	sta $26                     ; $DABD
	jmp ($0025)                 ; $DABF
@loc_DAC2:
	rts                         ; $DAC2
@loc_DAC3:
	jmp DropItem                ; $DAC3
ExplosionTable:
	.word Explosion_Case0, Explosion_Case1, Explosion_Case0, Explosion_Case1, Explosion_Case0, Explosion_Case1, Explosion_Case0, Explosion_Case1
ExplosionDrop:  ; = UM6578 $DA0B: per-stage mask ANDed with the kill-count high byte; 0 -> DropItem
	.byte $01                                                     ; $DAD6 unread
	.byte $00                                                     ; $DAD7 read
	.byte $01                                                     ; $DAD8 unread
	.byte $01                                                     ; $DAD9 read
	.byte $00, $00, $00, $00                                      ; $DADA unread

Explosion_Case1:
	jsr FindFreeEnemySlotY      ; $DADE
	bmi @loc_DAF1               ; $DAE1
	lda #$25                    ; $DAE3
	sta obj_type,y              ; $DAE5
	lda #$00                    ; $DAE8
	sta $0570,y                 ; $DAEA
	lda #$02                    ; $DAED
	bpl InitItemCapsule         ; $DAEF
@loc_DAF1:
	dec $680C                   ; $DAF1  ; (not seen executing)
	rts                         ; $DAF4  ; (not seen executing)

DropItem:  ; spawns an item capsule (type $26) where the enemy died
	jsr FindFreeEnemySlotY      ; $DAF5
	bmi @loc_DB0D               ; $DAF8
	lda #$26                    ; $DAFA
	sta obj_type,y              ; $DAFC
	lda #$00                    ; $DAFF
	sta $0570,y                 ; $DB01
	lda #$23                    ; $DB04
	sta $06D0,y                 ; $DB06
	lda #$02                    ; $DB09
	bpl InitItemCapsule         ; $DB0B
@loc_DB0D:
	rts                         ; $DB0D  ; (not seen executing)

InitItemCapsule:
	sta $D0                     ; $DB0E
	lda $680E                   ; $DB10
	beq @loc_DB4B               ; $DB13
	lda #$88                    ; $DB15
	ora $D0                     ; $DB17
	sta a:$00B0,y               ; $DB19
	lda #$60                    ; $DB1C
	sta $0650,y                 ; $DB1E
	lda #$00                    ; $DB21
	sta $05D0,y                 ; $DB23
	sta $05F0,y                 ; $DB26
	sta $0670,y                 ; $DB29
	sta $0690,y                 ; $DB2C
	sta $06B0,y                 ; $DB2F
	lda $0630,x                 ; $DB32
	sta $0630,y                 ; $DB35
	lda $05B0,x                 ; $DB38
	sta $05B0,y                 ; $DB3B
	bmi @loc_DB45               ; $DB3E
	clc                         ; $DB40
	adc #$18                    ; $DB41
	bne @loc_DB48               ; $DB43
@loc_DB45:
	sec                         ; $DB45
	sbc #$18                    ; $DB46
@loc_DB48:
	sta $06F0,y                 ; $DB48
@loc_DB4B:
	rts                         ; $DB4B

Explosion_Case0:
	jsr FindFreeEnemySlotY      ; $DB4C
	bmi @loc_DB64               ; $DB4F
	lda #$27                    ; $DB51
	sta obj_type,y              ; $DB53
	lda $93                     ; $DB56
	sta $0570,y                 ; $DB58
	lda #$14                    ; $DB5B
	sta $06D0,y                 ; $DB5D
	lda #$02                    ; $DB60
	bpl InitItemCapsule         ; $DB62
@loc_DB64:
	rts                         ; $DB64  ; (not seen executing)

FindFreeEnemySlotY:  ; = UM6578 $DA9A
	ldy $8A                     ; $DB65
	bmi @loc_DB73               ; $DB67
@loc_DB69:
	lda a:$00B0,y               ; $DB69
	bpl @loc_DB71               ; $DB6C
	dey                         ; $DB6E
	bpl @loc_DB69               ; $DB6F
@loc_DB71:
	sty $8A                     ; $DB71
@loc_DB73:
	rts                         ; $DB73

FlagBossHit:  ; when a boss is up, start palette flash effect 3
	lda $6819                   ; $DB74
	beq @loc_DB7E               ; $DB77
	lda #$03                    ; $DB79
	sta $681A                   ; $DB7B
@loc_DB7E:
	rts                         ; $DB7E

AwardPoints:
	lda $06D0,x                 ; $DB7F
	and #$0F                    ; $DB82
	sta $25                     ; $DB84
	lda $06D0,x                 ; $DB86
	lsr a                       ; $DB89
	lsr a                       ; $DB8A
	lsr a                       ; $DB8B
	lsr a                       ; $DB8C
	sta $26                     ; $DB8D
	lda #$01                    ; $DB8F
	sta $26                     ; $DB91
	txa                         ; $DB93
	pha                         ; $DB94
	lda cur_player              ; $DB95
	cmp #$01                    ; $DB98
	beq @loc_DBA2               ; $DB9A
	jsr AddScoreDigits          ; $DB9C
	pla                         ; $DB9F
	tax                         ; $DBA0
	rts                         ; $DBA1
@loc_DBA2:
	ldx $25                     ; $DBA2  ; (not seen executing)
	lda $26                     ; $DBA4  ; (not seen executing)
@loc_DBA6:
	clc                         ; $DBA6  ; (not seen executing)
	adc $682F,x                 ; $DBA7  ; (not seen executing)
	sta $682F,x                 ; $DBAA  ; (not seen executing)
	cmp #$0A                    ; $DBAD  ; (not seen executing)
	bcc @loc_DBC5               ; $DBAF  ; (not seen executing)
	sbc #$0A                    ; $DBB1  ; (not seen executing)
	sta $682F,x                 ; $DBB3  ; (not seen executing)
	lda #$01                    ; $DBB6  ; (not seen executing)
	inx                         ; $DBB8  ; (not seen executing)
	cpx #$07                    ; $DBB9  ; (not seen executing)
	bne @loc_DBA6               ; $DBBB  ; (not seen executing)
	lda #$09                    ; $DBBD  ; (not seen executing)
@loc_DBBF:
	sta score_p2,x              ; $DBBF  ; (not seen executing)
	dex                         ; $DBC2  ; (not seen executing)
	bne @loc_DBBF               ; $DBC3  ; (not seen executing)
@loc_DBC5:
	pla                         ; $DBC5  ; (not seen executing)
	tax                         ; $DBC6  ; (not seen executing)
	rts                         ; $DBC7  ; (not seen executing)

AddScoreDigits:  ; BCD-style add into the 7 score digits, with carry
	ldx $25                     ; $DBC8
	lda $26                     ; $DBCA
@loc_DBCC:
	clc                         ; $DBCC
	adc $6827,x                 ; $DBCD
	sta $6827,x                 ; $DBD0
	cmp #$0A                    ; $DBD3
	bcc @loc_DBEB               ; $DBD5
	sbc #$0A                    ; $DBD7
	sta $6827,x                 ; $DBD9
	lda #$01                    ; $DBDC
	inx                         ; $DBDE
	cpx #$07                    ; $DBDF
	bne @loc_DBCC               ; $DBE1
	lda #$09                    ; $DBE3  ; (not seen executing)
@loc_DBE5:
	sta score_p1,x              ; $DBE5  ; (not seen executing)
	dex                         ; $DBE8  ; (not seen executing)
	bne @loc_DBE5               ; $DBE9  ; (not seen executing)
@loc_DBEB:
	rts                         ; $DBEB

CollidePlayerWithShots:  ; = UM6578 $DB1D: enemy shots ($7C00 slots) vs player
	lda $98                     ; $DBEC
	bmi @loc_DBF1               ; $DBEE
	rts                         ; $DBF0
@loc_DBF1:
	lda player_x                ; $DBF1
	sta $2D                     ; $DBF4
	lda player_y                ; $DBF6
	sta $2E                     ; $DBF9
	lda #$08                    ; $DBFB
	sta $2F                     ; $DBFD
	lda #$08                    ; $DBFF
	sta $34                     ; $DC01
	ldy #$1F                    ; $DC03
@loc_DC05:
	lda $7C00,y                 ; $DC05
	bpl @loc_DC4F               ; $DC08
	txa                         ; $DC0A
	pha                         ; $DC0B
	ldx eshot_type,y            ; $DC0C
	lda EnemyShotHitboxW,x      ; $DC0F
	clc                         ; $DC12
	adc $2F                     ; $DC13
	sta $25                     ; $DC15
	lda EnemyShotHitboxH,x      ; $DC17
	clc                         ; $DC1A
	adc $34                     ; $DC1B
	sta $26                     ; $DC1D
	pla                         ; $DC1F
	tax                         ; $DC20
	lda $7D00,y                 ; $DC21
	sec                         ; $DC24
	sbc $2D                     ; $DC25
	bpl @loc_DC2E               ; $DC27
	eor #$FF                    ; $DC29
	clc                         ; $DC2B
	adc #$01                    ; $DC2C
@loc_DC2E:
	cmp $25                     ; $DC2E
	bcs @loc_DC4F               ; $DC30
	lda $7C80,y                 ; $DC32
	sec                         ; $DC35
	sbc $2E                     ; $DC36
	bpl @loc_DC3F               ; $DC38
	eor #$FF                    ; $DC3A
	clc                         ; $DC3C
	adc #$01                    ; $DC3D
@loc_DC3F:
	cmp $26                     ; $DC3F
	bcs @loc_DC4F               ; $DC41
	lda $7C00,y                 ; $DC43
	asl a                       ; $DC46
	bmi @loc_DC4F               ; $DC47
	sta $7C00,y                 ; $DC49
	jmp PlayerHit               ; $DC4C
@loc_DC4F:
	dey                         ; $DC4F
	bpl @loc_DC05               ; $DC50
	rts                         ; $DC52
	.byte $2C, $5A, $D9                                           ; $DC53 unread
EnemyShotHitboxW:  ; indexed by eshot_type, + 8 for the player
	.byte $04                                                     ; $DC56 read
	.byte $04, $04                                                ; $DC57 unread
	.byte $04                                                     ; $DC59 read
	.byte $08, $08, $04, $04, $04                                 ; $DC5A unread
EnemyShotHitboxH:
	.byte $04                                                     ; $DC5F read
	.byte $04, $08                                                ; $DC60 unread
	.byte $08                                                     ; $DC62 read
	.byte $08, $08, $04, $04, $04                                 ; $DC63 unread

ArmStatusBarIRQ:  ; from NMI: if $6812, timer latch $C7 + reload, then $4103/$4104 disable/enable
	ldx split_irq_enabled       ; $DC68
	beq @loc_DC75               ; $DC6B
	lda #$C7                    ; $DC6D
	sta VT_IRQLATCH             ; $DC6F
	stx VT_IRQRELOAD            ; $DC72
@loc_DC75:
	lda #$00                    ; $DC75
	sta VT_IRQDISABLE,x         ; $DC77
	rts                         ; $DC7A

NMI_Handler:
	php                         ; $DC7B
	pha                         ; $DC7C
	txa                         ; $DC7D
	pha                         ; $DC7E
	tya                         ; $DC7F
	pha                         ; $DC80
	lda $40                     ; $DC81
	pha                         ; $DC83
	lda $25                     ; $DC84
	pha                         ; $DC86
	lda $26                     ; $DC87
	pha                         ; $DC89
	lda PPUSTATUS               ; $DC8A
	lda #$00                    ; $DC8D
	sta OAMADDR                 ; $DC8F
	lda #$02                    ; $DC92
	sta OAMDMA                  ; $DC94
	lda ppuctrl_shadow          ; $DC97
	and #$7F                    ; $DC99
	sta PPUCTRL                 ; $DC9B
	lda frame_ready             ; $DC9E
	beq @loc_DCAB               ; $DCA1
	jsr ModuleDispatchA         ; $DCA3
	lda #$00                    ; $DCA6
	sta frame_ready             ; $DCA8
@loc_DCAB:
	jsr ArmStatusBarIRQ         ; $DCAB
	lda ppuctrl_shadow          ; $DCAE
	sta PPUCTRL                 ; $DCB0
	lda $60                     ; $DCB3
	sta PPUSCROLL               ; $DCB5
	lda scroll_y_ppu            ; $DCB8
	sta PPUSCROLL               ; $DCBA
	lda #$1E                    ; $DCBD
	sta PPUMASK                 ; $DCBF
	jsr CallSoundDriver         ; $DCC2
	inc $6817                   ; $DCC5
	pla                         ; $DCC8
	sta $26                     ; $DCC9
	pla                         ; $DCCB
	sta $25                     ; $DCCC
	pla                         ; $DCCE
	sta $40                     ; $DCCF
	jsr SetPrgBank              ; $DCD1
	pla                         ; $DCD4
	tay                         ; $DCD5
	pla                         ; $DCD6
	tax                         ; $DCD7
	pla                         ; $DCD8
	plp                         ; $DCD9
	rti                         ; $DCDA

ModuleDispatchA:
	lda $44                     ; $DCDB
	asl a                       ; $DCDD
	tay                         ; $DCDE
	lda ModuleTableA,y          ; $DCDF
	sta $25                     ; $DCE2
	lda ModuleTableA+1,y        ; $DCE4
	sta $26                     ; $DCE7
	jmp ($0025)                 ; $DCE9
ModuleTableA:
	.word ModuleA0, ModuleA1, ModuleA2, ModuleA3

ModuleA0:
	rts                         ; $DCF4

ModuleA1:
	jsr ModuleObjDispatch       ; $DCF5
	rts                         ; $DCF8

ModuleA2:
	rts                         ; $DCF9

ModuleA3:
	jsr NMI_UploadRowIfQueued   ; $DCFA
	jsr UploadPalette           ; $DCFD
	jsr UpdateStatusBar         ; $DD00
	rts                         ; $DD03
	.byte $C5, $30                                                ; $DD04 unread
	.byte $0A, $C8                                                ; $DD06 read
	.byte $D9, $16, $DD, $85, $12, $D9                            ; $DD08 unread
	.byte $17, $DD, $85, $13, $40, $66                            ; $DD0E read
	.byte $C9, $60, $1E, $DD, $1E, $DD, $1E, $DD, $1E, $DD, $C5, $39, $49, $0F, $F0, $01; $DD14 unread
	.byte $60, $60, $8D, $4B, $40, $C9, $40, $8D, $4C, $40, $C9, $20, $8D, $4D, $40, $C9; $DD24 unread
	.byte $3F, $8D, $4E, $40, $C9, $00, $8D, $4F, $40, $C9, $E0, $8D, $48, $40, $60; $DD34 unread

StageTimer0_Done:  ; rts after leftover UM6578 stage-timer bytes (unreferenced); ObjType20 jumps here
	rts                         ; $DD43

FireAimedShot:  ; enemy fires at the player using ComputeVelocity
	ldy #$03                    ; $DD44
	lda $0710,x                 ; $DD46
	jsr ComputeVelocity         ; $DD49
	tya                         ; $DD4C
	pha                         ; $DD4D
	lda $0630,x                 ; $DD4E
	cmp #$CE                    ; $DD51
	bcs @loc_DD60               ; $DD53
	jsr FindFreeShotSlot        ; $DD55
	bmi @loc_DD60               ; $DD58
	jsr SetShotVelocity         ; $DD5A
	jsr SetShotPositionFromObject; $DD5D
@loc_DD60:
	pla                         ; $DD60
	tay                         ; $DD61
	rts                         ; $DD62

FindFreeShotSlot:  ; = UM6578 $DCA8: free enemy-shot slot from $8C down -> Y
	ldy $8C                     ; $DD63
	bmi @loc_DD71               ; $DD65
@loc_DD67:
	lda $7C00,y                 ; $DD67
	bpl @loc_DD6F               ; $DD6A
	dey                         ; $DD6C
	bpl @loc_DD67               ; $DD6D
@loc_DD6F:
	sty $8C                     ; $DD6F
@loc_DD71:
	rts                         ; $DD71

ListFreeShotSlots:
	ldy $8C                     ; $DD72
	bmi @loc_DD8B               ; $DD74
	sta $D0                     ; $DD76
@loc_DD78:
	lda $7C00,y                 ; $DD78
	bmi @loc_DD88               ; $DD7B
	tya                         ; $DD7D
	ldy $D0                     ; $DD7E
	sta $6900,y                 ; $DD80
	tay                         ; $DD83
	dec $D0                     ; $DD84
	beq @loc_DD8B               ; $DD86
@loc_DD88:
	dey                         ; $DD88
	bpl @loc_DD78               ; $DD89
@loc_DD8B:
	rts                         ; $DD8B

SetShotVelocity:  ; = UM6578 $DCD1: $25-$28 -> shot velocity $7D20/$7D40/$7CA0/$7CC0,y
	lda $25                     ; $DD8C
	sta $7D20,y                 ; $DD8E
	lda $26                     ; $DD91
	sta $7D40,y                 ; $DD93
	lda $27                     ; $DD96
	sta $7CA0,y                 ; $DD98
	lda $28                     ; $DD9B
	sta $7CC0,y                 ; $DD9D
	rts                         ; $DDA0

SetShotPositionFromObject:
	lda $05B0,x                 ; $DDA1
	sta $7D00,y                 ; $DDA4
	lda $0630,x                 ; $DDA7
	sta $7C80,y                 ; $DDAA

InitShot:
	lda #$8E                    ; $DDAD
	sta $7C00,y                 ; $DDAF
	lda #$00                    ; $DDB2
	sta eshot_type,y            ; $DDB4
	sta $7C40,y                 ; $DDB7
	sta $7CE0,y                 ; $DDBA
	sta $7C60,y                 ; $DDBD
	sta $7D60,y                 ; $DDC0
	rts                         ; $DDC3
ObjectHitboxW:  ; by obj_type
	.byte $08                                                     ; $DDC4 read
ObjectHitboxH:
	.byte $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $10, $08, $08, $08, $08; $DDC5 read
	.byte $08, $08, $08, $08, $08, $08                            ; $DDD4 unread
	.byte $0C, $0C, $0C, $08, $08, $08, $08, $08, $08, $08, $08, $08; $DDDA read
	.byte $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08; $DDE6 unread
	.byte $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08; $DDF6 unread
	.byte $08, $08                                                ; $DE06 read
	.byte $08, $08, $08, $08, $08, $08                            ; $DE08 unread
	.byte $08, $08, $08, $08, $08, $08                            ; $DE0E read
	.byte $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08; $DE14 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DE24 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DE34 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DE44 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DE54 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DE64 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DE74 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DE84 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DE94 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DEA4 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DEB4 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DEC4 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DED4 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DEE4 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DEF4 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DF04 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DF14 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DF24 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DF34 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DF44 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DF54 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DF64 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DF74 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DF84 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DF94 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DFA4 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DFB4 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DFC4 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DFD4 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DFE4 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DFF4 unread

; ROM chunk $1F  file offset $3E010-$4000F  mapped at $E000-$FFFF
; fixed bank
; coverage: 4437 code bytes (4035 seen executing), 2331 data bytes read, 0 gfx, 1424 never touched


SetPrgBank:  ; A = bank -> $40 and VT_PRG0
	sta $40                     ; $E000
	sta VT_PRG0                 ; $E002
	rts                         ; $E005
	.byte $00, $02, $02, $00, $FE, $00, $02, $02, $01, $FF, $00, $04, $02, $00, $FE; $E006 read
	lda #$02                    ; $E015
	sta $0C                     ; $E017
	lda #$00                    ; $E019
	sta PPUSCROLL               ; $E01B
	sta PPUSCROLL               ; $E01E
	sta scroll_y_ppu            ; $E021
	sta $68                     ; $E023
	sta $6A                     ; $E025
	lda #$00                    ; $E027
	sta $39                     ; $E029
	lda #$80                    ; $E02B
	sta $6821                   ; $E02D
	lda #$FE                    ; $E030
	sta sound_request           ; $E032
	jsr CallSoundDriver         ; $E035
	lda #$00                    ; $E038
	sta sound_request           ; $E03A
	jsr ModuleDispatchB         ; $E03D
	lda #$00                    ; $E040
	sta $60                     ; $E042
	sta scroll_y_ppu            ; $E044
	lda #$A0                    ; $E046
	sta ppuctrl_shadow          ; $E048
	lda #$00                    ; $E04A
	sta frame_ready             ; $E04C
	sta joy_held                ; $E04F
	sta joy_pressed             ; $E052
	rts                         ; $E055

ModuleDispatchB:
	lda $44                     ; $E056
	asl a                       ; $E058
	tay                         ; $E059
	lda ModuleTableB,y          ; $E05A
	sta $16                     ; $E05D
	lda ModuleTableB+1,y        ; $E05F
	sta $17                     ; $E062
	jmp ($0016)                 ; $E064
ModuleTableB:
	.word ModuleB0, ModuleB1, ModuleB2

ModuleB0:
	lda #$1F                    ; $E06D
	sta VT_VIDEOCTRL            ; $E06F
	sta videoctrl_shadow        ; $E072
	lda #$00                    ; $E075
	sta $6820                   ; $E077
	lda #$80                    ; $E07A
	sta $B0                     ; $E07C
	sta $B1                     ; $E07E
	sta $B2                     ; $E080
	sta $B3                     ; $E082
	sta $B4                     ; $E084
	ldx #$00                    ; $E086
@loc_E088:
	jsr InitTitleObject         ; $E088
	inx                         ; $E08B
	cpx #$05                    ; $E08C
	bne @loc_E088               ; $E08E
	rts                         ; $E090

InitTitleObject:  ; title object X: type X, position from TitleObjectPositions
	txa                         ; $E091
	sta obj_type,x              ; $E092
	lda #$00                    ; $E095
	sta $0570,x                 ; $E097
	sta obj_phase,x             ; $E09A
	sta $06F0,x                 ; $E09D
	lda #$00                    ; $E0A0
	sta $0590,x                 ; $E0A2
	sta $0610,x                 ; $E0A5
	txa                         ; $E0A8
	asl a                       ; $E0A9
	tay                         ; $E0AA
	lda TitleObjectPositions,y  ; $E0AB
	sta $05B0,x                 ; $E0AE
	iny                         ; $E0B1
	lda TitleObjectPositions,y  ; $E0B2
	sta $0630,x                 ; $E0B5
	rts                         ; $E0B8
TitleObjectPositions:  ; y/x pairs for the five title objects
	.byte $4A, $54, $60, $58, $60, $68, $60, $78, $60, $88        ; $E0B9 read

ModuleB1:
	lda #$1A                    ; $E0C3
	sta VT_VIDEOCTRL            ; $E0C5
	sta videoctrl_shadow        ; $E0C8
	lda #$00                    ; $E0CB
	sta $6820                   ; $E0CD
	jsr InitRankingTable        ; $E0D0
	jsr CopyScoreToEntry        ; $E0D3
	jsr InitNameEntry           ; $E0D6
	jsr InitNameEntryB          ; $E0D9
	jsr SpawnRankingCursor      ; $E0DC
	jsr DrawRanking             ; $E0DF
	jsr UploadRankingTable      ; $E0E2
	rts                         ; $E0E5
	.byte $00, $00, $01, $01, $04, $00, $00                       ; $E0E6 unread

UploadRankingTable:  ; = UM6578 $E8DC: RAM $6000 (+$181 bytes) -> PPU $2100
	lda #$21                    ; $E0ED
	sta $1D                     ; $E0EF
	lda #$00                    ; $E0F1
	sta $1C                     ; $E0F3
	lda #$60                    ; $E0F5
	sta $1B                     ; $E0F7
	lda #$00                    ; $E0F9
	sta $1A                     ; $E0FB
	lda #$80                    ; $E0FD
	sta $1E                     ; $E0FF
	lda #$01                    ; $E101
	sta $1F                     ; $E103
	jsr CopyBytesToVRAM         ; $E105
	rts                         ; $E108

SpawnRankingCursor:  ; = UM6578 $E697: name entry active -> object type 5 in slot 0 as the cursor
	lda name_entry_active       ; $E109
	cmp #$01                    ; $E10C
	beq @loc_E111               ; $E10E
	rts                         ; $E110
@loc_E111:
	lda #$80                    ; $E111
	sta $B0                     ; $E113
	lda #$05                    ; $E115
	sta obj_type                ; $E117
	lda #$00                    ; $E11A
	sta $0570                   ; $E11C
	lda #$00                    ; $E11F
	sta $05D0                   ; $E121
	sta $05F0                   ; $E124
	sta $0650                   ; $E127
	sta $0670                   ; $E12A
	sta $0590                   ; $E12D
	sta $0610                   ; $E130
	lda #$40                    ; $E133
	sta $05B0                   ; $E135
	lda #$00                    ; $E138
	sta $06F0                   ; $E13A
	sta $0710                   ; $E13D
	sta obj_phase               ; $E140
	rts                         ; $E143

ModuleB2:
	rts                         ; $E144
	lda ppuctrl_shadow          ; $E145
	sta PPUCTRL                 ; $E147
@loc_E14A:
	jsr WaitForNMI              ; $E14A
	inc $39                     ; $E14D
	dec $6821                   ; $E14F
	lda $6821                   ; $E152
	cmp #$00                    ; $E155
	beq @loc_E15C               ; $E157
	jsr ReadJoypads             ; $E159
@loc_E15C:
	jsr NameEntryInput          ; $E15C
	jsr AdvanceOAMRotation      ; $E15F
	lda #$00                    ; $E162
	sta $55                     ; $E164
	jsr ModuleDispatchC         ; $E166
	jsr HideRemainingSprites    ; $E169
	lda #$01                    ; $E16C
	sta frame_ready             ; $E16E
	lda $6820                   ; $E171
	beq @loc_E14A               ; $E174
	lda #$00                    ; $E176
	sta $6820                   ; $E178
	rts                         ; $E17B

ModuleObjDispatch:  ; NMI of module 1: jump through ModuleObjCaseTable[module]
	lda $44                     ; $E17C
	asl a                       ; $E17E
	tay                         ; $E17F
	lda ModuleObjCaseTable,y    ; $E180
	sta $25                     ; $E183
	lda ModuleObjCaseTable+1,y  ; $E185
	sta $26                     ; $E188
	jmp ($0025)                 ; $E18A
ModuleObjCaseTable:
	.word ModuleObjCase0, ModuleObjCase1
	.byte $14, $E3                                                ; $E191 unread

ModuleObjCase0:
	rts                         ; $E193  ; (not seen executing)

ModuleObjCase1:
	lda $B0                     ; $E194
	cmp #$80                    ; $E196
	beq @loc_E19B               ; $E198
	rts                         ; $E19A
@loc_E19B:
	lda $0630                   ; $E19B
	sec                         ; $E19E
	sbc #$40                    ; $E19F
	lsr a                       ; $E1A1
	lsr a                       ; $E1A2
	lsr a                       ; $E1A3
	tay                         ; $E1A4
	lda ModuleObjAnimTable,y    ; $E1A5
	sta $25                     ; $E1A8
	lda ModuleObjAnimTable+1,y  ; $E1AA
	sta $26                     ; $E1AD
	jmp ($0025)                 ; $E1AF
ModuleObjAnimTable:  ; by cursor row: upload that ranking row's name letters
	.word ModuleObjAnim0, ModuleObjAnim1, ModuleObjAnim2, ModuleObjAnim3, ModuleObjAnim4, ModuleObjAnim5

ModuleObjAnim0:
	lda #$21                    ; $E1BE
	sta PPUADDR                 ; $E1C0
	lda #$08                    ; $E1C3
	sta PPUADDR                 ; $E1C5
	lda $6008                   ; $E1C8
	sta PPUDATA                 ; $E1CB
	lda $6009                   ; $E1CE
	sta PPUDATA                 ; $E1D1
	lda $600A                   ; $E1D4
	sta PPUDATA                 ; $E1D7
	lda #$21                    ; $E1DA
	sta PPUADDR                 ; $E1DC
	lda #$28                    ; $E1DF
	sta PPUADDR                 ; $E1E1
	lda $6028                   ; $E1E4
	sta PPUDATA                 ; $E1E7
	lda $6029                   ; $E1EA
	sta PPUDATA                 ; $E1ED
	lda $602A                   ; $E1F0
	sta PPUDATA                 ; $E1F3
	rts                         ; $E1F6

ModuleObjAnim1:
	lda #$21                    ; $E1F7  ; (not seen executing)
	sta PPUADDR                 ; $E1F9  ; (not seen executing)
	lda #$48                    ; $E1FC  ; (not seen executing)
	sta PPUADDR                 ; $E1FE  ; (not seen executing)
	lda $6048                   ; $E201  ; (not seen executing)
	sta PPUDATA                 ; $E204  ; (not seen executing)
	lda $6049                   ; $E207  ; (not seen executing)
	sta PPUDATA                 ; $E20A  ; (not seen executing)
	lda $604A                   ; $E20D  ; (not seen executing)
	sta PPUDATA                 ; $E210  ; (not seen executing)
	lda #$21                    ; $E213  ; (not seen executing)
	sta PPUADDR                 ; $E215  ; (not seen executing)
	lda #$68                    ; $E218  ; (not seen executing)
	sta PPUADDR                 ; $E21A  ; (not seen executing)
	lda $6068                   ; $E21D  ; (not seen executing)
	sta PPUDATA                 ; $E220  ; (not seen executing)
	lda $6069                   ; $E223  ; (not seen executing)
	sta PPUDATA                 ; $E226  ; (not seen executing)
	lda $606A                   ; $E229  ; (not seen executing)
	sta PPUDATA                 ; $E22C  ; (not seen executing)
	rts                         ; $E22F  ; (not seen executing)

ModuleObjAnim2:
	lda #$21                    ; $E230  ; (not seen executing)
	sta PPUADDR                 ; $E232  ; (not seen executing)
	lda #$88                    ; $E235  ; (not seen executing)
	sta PPUADDR                 ; $E237  ; (not seen executing)
	lda $6088                   ; $E23A  ; (not seen executing)
	sta PPUDATA                 ; $E23D  ; (not seen executing)
	lda $6089                   ; $E240  ; (not seen executing)
	sta PPUDATA                 ; $E243  ; (not seen executing)
	lda $608A                   ; $E246  ; (not seen executing)
	sta PPUDATA                 ; $E249  ; (not seen executing)
	lda #$21                    ; $E24C  ; (not seen executing)
	sta PPUADDR                 ; $E24E  ; (not seen executing)
	lda #$A8                    ; $E251  ; (not seen executing)
	sta PPUADDR                 ; $E253  ; (not seen executing)
	lda $60A8                   ; $E256  ; (not seen executing)
	sta PPUDATA                 ; $E259  ; (not seen executing)
	lda $60A9                   ; $E25C  ; (not seen executing)
	sta PPUDATA                 ; $E25F  ; (not seen executing)
	lda $60AA                   ; $E262  ; (not seen executing)
	sta PPUDATA                 ; $E265  ; (not seen executing)
	rts                         ; $E268  ; (not seen executing)

ModuleObjAnim3:
	lda #$21                    ; $E269  ; (not seen executing)
	sta PPUADDR                 ; $E26B  ; (not seen executing)
	lda #$C8                    ; $E26E  ; (not seen executing)
	sta PPUADDR                 ; $E270  ; (not seen executing)
	lda $60C8                   ; $E273  ; (not seen executing)
	sta PPUDATA                 ; $E276  ; (not seen executing)
	lda $60C9                   ; $E279  ; (not seen executing)
	sta PPUDATA                 ; $E27C  ; (not seen executing)
	lda $60CA                   ; $E27F  ; (not seen executing)
	sta PPUDATA                 ; $E282  ; (not seen executing)
	lda #$21                    ; $E285  ; (not seen executing)
	sta PPUADDR                 ; $E287  ; (not seen executing)
	lda #$E8                    ; $E28A  ; (not seen executing)
	sta PPUADDR                 ; $E28C  ; (not seen executing)
	lda $60E8                   ; $E28F  ; (not seen executing)
	sta PPUDATA                 ; $E292  ; (not seen executing)
	lda $60E9                   ; $E295  ; (not seen executing)
	sta PPUDATA                 ; $E298  ; (not seen executing)
	lda $60EA                   ; $E29B  ; (not seen executing)
	sta PPUDATA                 ; $E29E  ; (not seen executing)
	rts                         ; $E2A1  ; (not seen executing)

ModuleObjAnim4:
	lda #$22                    ; $E2A2  ; (not seen executing)
	sta PPUADDR                 ; $E2A4  ; (not seen executing)
	lda #$08                    ; $E2A7  ; (not seen executing)
	sta PPUADDR                 ; $E2A9  ; (not seen executing)
	lda $6108                   ; $E2AC  ; (not seen executing)
	sta PPUDATA                 ; $E2AF  ; (not seen executing)
	lda $6109                   ; $E2B2  ; (not seen executing)
	sta PPUDATA                 ; $E2B5  ; (not seen executing)
	lda $610A                   ; $E2B8  ; (not seen executing)
	sta PPUDATA                 ; $E2BB  ; (not seen executing)
	lda #$22                    ; $E2BE  ; (not seen executing)
	sta PPUADDR                 ; $E2C0  ; (not seen executing)
	lda #$28                    ; $E2C3  ; (not seen executing)
	sta PPUADDR                 ; $E2C5  ; (not seen executing)
	lda $6128                   ; $E2C8  ; (not seen executing)
	sta PPUDATA                 ; $E2CB  ; (not seen executing)
	lda $6129                   ; $E2CE  ; (not seen executing)
	sta PPUDATA                 ; $E2D1  ; (not seen executing)
	lda $612A                   ; $E2D4  ; (not seen executing)
	sta PPUDATA                 ; $E2D7  ; (not seen executing)
	rts                         ; $E2DA  ; (not seen executing)

ModuleObjAnim5:
	lda #$22                    ; $E2DB  ; (not seen executing)
	sta PPUADDR                 ; $E2DD  ; (not seen executing)
	lda #$48                    ; $E2E0  ; (not seen executing)
	sta PPUADDR                 ; $E2E2  ; (not seen executing)
	lda $6148                   ; $E2E5  ; (not seen executing)
	sta PPUDATA                 ; $E2E8  ; (not seen executing)
	lda $6149                   ; $E2EB  ; (not seen executing)
	sta PPUDATA                 ; $E2EE  ; (not seen executing)
	lda $614A                   ; $E2F1  ; (not seen executing)
	sta PPUDATA                 ; $E2F4  ; (not seen executing)
	lda #$22                    ; $E2F7  ; (not seen executing)
	sta PPUADDR                 ; $E2F9  ; (not seen executing)
	lda #$68                    ; $E2FC  ; (not seen executing)
	sta PPUADDR                 ; $E2FE  ; (not seen executing)
	lda $6168                   ; $E301  ; (not seen executing)
	sta PPUDATA                 ; $E304  ; (not seen executing)
	lda $6169                   ; $E307  ; (not seen executing)
	sta PPUDATA                 ; $E30A  ; (not seen executing)
	lda $616A                   ; $E30D  ; (not seen executing)
	sta PPUDATA                 ; $E310  ; (not seen executing)
	rts                         ; $E313  ; (not seen executing)
	.byte $60, $2C, $45, $E1                                      ; $E314 unread

ModuleDispatchC:
	lda $44                     ; $E318
	asl a                       ; $E31A
	tay                         ; $E31B
	lda ModuleTableC,y          ; $E31C
	sta $25                     ; $E31F
	lda ModuleTableC+1,y        ; $E321
	sta $26                     ; $E324
	jmp ($0025)                 ; $E326
ModuleTableC:
	.word ModuleC0, ModuleC1, ModuleC2

ModuleC0:
	ldx #$00                    ; $E32F
@loc_E331:
	lda $B0,x                   ; $E331
	bpl @loc_E347               ; $E333
	txa                         ; $E335
	pha                         ; $E336
	jsr UpdateTitleCursor       ; $E337
	pla                         ; $E33A
	tax                         ; $E33B
	lda $B0,x                   ; $E33C
	bpl @loc_E347               ; $E33E
	txa                         ; $E340
	pha                         ; $E341
	jsr DrawTitleObject         ; $E342
	pla                         ; $E345
	tax                         ; $E346
@loc_E347:
	inx                         ; $E347
	cpx #$05                    ; $E348
	bne @loc_E331               ; $E34A
	rts                         ; $E34C

UpdateTitleCursor:  ; slot 0: Start ends the title, d-pad/Select move the cursor
	cpx #$00                    ; $E34D
	beq @loc_E352               ; $E34F
	rts                         ; $E351
@loc_E352:
	lda #$3C                    ; $E352
	jsr SetPrgBank              ; $E354
	lda #$37                    ; $E357
	jsr $8B39                   ; $E359
	ldx cur_player              ; $E35C
	lda joy_pressed,x           ; $E35F
	and #$10                    ; $E362
	beq @loc_E368               ; $E364
	lsr $B0                     ; $E366
@loc_E368:
	ldx cur_player              ; $E368
	lda joy_pressed,x           ; $E36B
	lsr a                       ; $E36E
	lsr a                       ; $E36F
	and #$03                    ; $E370
	asl a                       ; $E372
	tax                         ; $E373
	lda TitleCursorMoveTable,x  ; $E374
	sta $25                     ; $E377
	lda TitleCursorMoveTable+1,x; $E379
	sta $26                     ; $E37C
	jsr JumpVia25               ; $E37E
	jsr ShowSelectedTitleItem   ; $E381
	ldx cur_player              ; $E384
	lda joy_pressed,x           ; $E387
	and #$20                    ; $E38A
	beq @loc_E391               ; $E38C
	jsr TitleObjCase1           ; $E38E
@loc_E391:
	rts                         ; $E391

ShowSelectedTitleItem:  ; objects 1-4: only the one at the cursor (obj_phase) stays active
	ldy #$00                    ; $E392
@loc_E394:
	jsr SetTitleItemActive      ; $E394
	iny                         ; $E397
	cpy #$04                    ; $E398
	bne @loc_E394               ; $E39A
	rts                         ; $E39C

SetTitleItemActive:  ; Y = item: $B1,y = $80 if Y = obj_phase, else 0
	cpy obj_phase               ; $E39D
	bne @loc_E3A8               ; $E3A0
	lda #$80                    ; $E3A2
	sta a:$00B1,y               ; $E3A4
	rts                         ; $E3A7
@loc_E3A8:
	lda #$00                    ; $E3A8
	sta a:$00B1,y               ; $E3AA
	rts                         ; $E3AD
TitleCursorMoveTable:  ; by (joy_pressed >> 2) & 3
	.word TitleObjCase0, TitleObjCase1, TitleObjCase2, TitleObjCase0

TitleObjCase0:
	rts                         ; $E3B6

TitleObjCase1:
	jsr PlayCursorSound         ; $E3B7
	clc                         ; $E3BA
	inc obj_phase               ; $E3BB
	lda obj_phase               ; $E3BE
	cmp #$04                    ; $E3C1
	bne @loc_E3D0               ; $E3C3
	lda #$54                    ; $E3C5
	sta $0630                   ; $E3C7
	lda #$00                    ; $E3CA
	sta obj_phase               ; $E3CC
	rts                         ; $E3CF
@loc_E3D0:
	lda $0630                   ; $E3D0
	clc                         ; $E3D3
	adc #$10                    ; $E3D4
	sta $0630                   ; $E3D6
	lda #$00                    ; $E3D9
	sta two_players             ; $E3DB
	lda #$00                    ; $E3DE
	sta cur_player              ; $E3E0
	rts                         ; $E3E3

TitleObjCase2:
	jsr PlayCursorSound         ; $E3E4
	dec obj_phase               ; $E3E7
	lda obj_phase               ; $E3EA
	cmp #$FF                    ; $E3ED
	bne @loc_E3FC               ; $E3EF
	lda #$84                    ; $E3F1
	sta $0630                   ; $E3F3
	lda #$03                    ; $E3F6
	sta obj_phase               ; $E3F8
	rts                         ; $E3FB
@loc_E3FC:
	lda $0630                   ; $E3FC
	sec                         ; $E3FF
	sbc #$10                    ; $E400
	sta $0630                   ; $E402
	rts                         ; $E405

DrawTitleObject:  ; bank $38, then DrawModuleObject
	lda #$38                    ; $E406
	jsr SetPrgBank              ; $E408

DrawModuleObject:  ; obj_type/frame -> ModuleObjSpriteTable -> DrawMetaspriteFromTable
	lda obj_type,x              ; $E40B
	asl a                       ; $E40E
	tay                         ; $E40F
	lda ModuleObjSpriteTable,y  ; $E410
	sta $25                     ; $E413
	lda ModuleObjSpriteTable+1,y; $E415
	sta $26                     ; $E418
	lda $0570,x                 ; $E41A
	tay                         ; $E41D
	lda ($25),y                 ; $E41E
	sta $50                     ; $E420
	lda $05B0,x                 ; $E422
	sta $51                     ; $E425
	lda $0630,x                 ; $E427
	sta $53                     ; $E42A
	lda #$00                    ; $E42C
	sta $52                     ; $E42E
	sta $54                     ; $E430
	jsr DrawMetaspriteFromTable ; $E432
	rts                         ; $E435
ModuleObjSpriteTable:  ; per object type: list of metasprite numbers
	.word ModuleObjSprites0
	.byte $46, $E4, $47, $E4, $48, $E4, $49, $E4, $4A, $E4        ; $E438 read
ModuleObjSprites0:
	.byte $00, $01, $02, $03, $04, $05, $06, $07, $01, $00        ; $E442 read

NameEntryInput:  ; d-pad and buttons during name entry
	ldx cur_player              ; $E44C
	lda joy_held,x              ; $E44F
	and #$01                    ; $E452
	beq @loc_E459               ; $E454
	jsr NameEntryNoAction       ; $E456
@loc_E459:
	ldx cur_player              ; $E459
	lda joy_held,x              ; $E45C
	and #$02                    ; $E45F
	beq @loc_E466               ; $E461
	jsr NameEntryNoAction       ; $E463
@loc_E466:
	ldx cur_player              ; $E466
	lda joy_held,x              ; $E469
	and #$04                    ; $E46C
	beq @loc_E473               ; $E46E
	jsr NameEntryNoAction       ; $E470
@loc_E473:
	ldx cur_player              ; $E473
	lda joy_held,x              ; $E476
	and #$08                    ; $E479
	beq @loc_E480               ; $E47B
	jsr NameEntryNoAction       ; $E47D
@loc_E480:
	ldx cur_player              ; $E480
	lda joy_pressed,x           ; $E483
	and #$10                    ; $E486
	beq @loc_E48D               ; $E488
	jsr ModuleDispatchD         ; $E48A
@loc_E48D:
	ldx cur_player              ; $E48D
	lda joy_pressed,x           ; $E490
	and #$20                    ; $E493
	beq @loc_E49A               ; $E495
	jsr NameEntryNoAction       ; $E497
@loc_E49A:
	ldx cur_player              ; $E49A
	lda joy_pressed,x           ; $E49D
	and #$80                    ; $E4A0
	beq @loc_E4A7               ; $E4A2
	jsr NameEntryPressA         ; $E4A4
@loc_E4A7:
	rts                         ; $E4A7

NameEntryPressA:  ; (empty)
	rts                         ; $E4A8

ModuleDispatchD:
	lda $44                     ; $E4A9
	asl a                       ; $E4AB
	tay                         ; $E4AC
	lda ModuleTableD,y          ; $E4AD
	sta $16                     ; $E4B0
	lda ModuleTableD+1,y        ; $E4B2
	sta $17                     ; $E4B5
	jmp ($0016)                 ; $E4B7
ModuleTableD:
	.word ModuleD0, ModuleD1, ModuleD0

ModuleD0:
	lda #$01                    ; $E4C0
	sta $6820                   ; $E4C2
	rts                         ; $E4C5

ModuleD1:
	lda name_entry_active       ; $E4C6
	cmp #$01                    ; $E4C9
	bne @loc_E4D5               ; $E4CB
	lda obj_phase               ; $E4CD  ; (not seen executing)
	cmp #$03                    ; $E4D0  ; (not seen executing)
	beq @loc_E4D5               ; $E4D2  ; (not seen executing)
	rts                         ; $E4D4  ; (not seen executing)
@loc_E4D5:
	lda #$01                    ; $E4D5
	sta $6820                   ; $E4D7
	rts                         ; $E4DA

NameEntryNoAction:  ; (empty) d-pad and Select during name entry
	rts                         ; $E4DB

PlayCursorSound:  ; sound $14
	lda #$14                    ; $E4DC
	sta sound_request           ; $E4DE
	rts                         ; $E4E1

ModuleC1:
	ldx #$00                    ; $E4E2
	lda $B0                     ; $E4E4
	bpl @loc_E4F6               ; $E4E6
	txa                         ; $E4E8
	pha                         ; $E4E9
	jsr UpdateNameEntryCursor   ; $E4EA
	pla                         ; $E4ED
	tax                         ; $E4EE
	lda $B0,x                   ; $E4EF
	bpl @loc_E4F6               ; $E4F1
	jsr DrawNameEntryCursor     ; $E4F3
@loc_E4F6:
	rts                         ; $E4F6

UpdateNameEntryCursor:  ; module 1, slot 0: confirm/change letters, redraw the ranking
	lda #$3C                    ; $E4F7
	jsr SetPrgBank              ; $E4F9
	lda #$17                    ; $E4FC
	jsr $8B39                   ; $E4FE
	lda obj_phase               ; $E501
	cmp #$03                    ; $E504
	bne @loc_E509               ; $E506
	rts                         ; $E508  ; (not seen executing)
@loc_E509:
	jsr NameEntryConfirmLetter  ; $E509
	jsr NameEntryChangeLetter   ; $E50C
	jsr DrawRanking             ; $E50F
	rts                         ; $E512

NameEntryConfirmLetter:  ; A: store letter, cursor right; after 3 letters the cursor is removed
	ldx cur_player              ; $E513
	lda joy_pressed,x           ; $E516
	and #$80                    ; $E519
	beq @loc_E53A               ; $E51B
	lda $05B0                   ; $E51D
	clc                         ; $E520
	adc #$08                    ; $E521
	sta $05B0                   ; $E523
	jsr StoreNameLetter         ; $E526
	lda #$00                    ; $E529
	sta $06F0                   ; $E52B
	inc obj_phase               ; $E52E
	lda obj_phase               ; $E531
	cmp #$03                    ; $E534
	bne @loc_E53A               ; $E536
	lsr $B0                     ; $E538
@loc_E53A:
	rts                         ; $E53A

NameEntryChangeLetter:  ; dispatch on (joy_pressed >> 2) & 3
	lda joy_pressed,x           ; $E53B
	lsr a                       ; $E53E
	lsr a                       ; $E53F
	and #$03                    ; $E540
	asl a                       ; $E542
	tax                         ; $E543
	lda NameLetterChangeTable,x ; $E544
	sta $25                     ; $E547
	lda NameLetterChangeTable+1,x; $E549
	sta $26                     ; $E54C
	jsr JumpVia25               ; $E54E
	rts                         ; $E551
NameLetterChangeTable:
	.word TitleObjCaseB0, TitleObjCaseB1, TitleObjCaseB2, TitleObjCaseB0

TitleObjCaseB0:
	rts                         ; $E55A

TitleObjCaseB1:
	jsr PlayCursorSound         ; $E55B  ; (not seen executing)
	inc $06F0                   ; $E55E  ; (not seen executing)
	lda $06F0                   ; $E561  ; (not seen executing)
	cmp #$1A                    ; $E564  ; (not seen executing)
	bne StoreNameLetter         ; $E566  ; (not seen executing)
	lda #$00                    ; $E568  ; (not seen executing)
	sta $06F0                   ; $E56A  ; (not seen executing)

StoreNameLetter:  ; ($42)[obj_phase] = letter $06F0
	ldy obj_phase               ; $E56D
	lda $06F0                   ; $E570
	sta ($42),y                 ; $E573
	rts                         ; $E575

TitleObjCaseB2:
	jsr PlayCursorSound         ; $E576  ; (not seen executing)
	dec $06F0                   ; $E579  ; (not seen executing)
	lda $06F0                   ; $E57C  ; (not seen executing)
	cmp #$FF                    ; $E57F  ; (not seen executing)
	bne @loc_E588               ; $E581  ; (not seen executing)
	lda #$19                    ; $E583  ; (not seen executing)
	sta $06F0                   ; $E585  ; (not seen executing)
@loc_E588:
	jmp StoreNameLetter         ; $E588  ; (not seen executing)

DrawNameEntryCursor:  ; bank $39, then DrawModuleObject
	lda #$39                    ; $E58B
	jsr SetPrgBank              ; $E58D
	jmp DrawModuleObject        ; $E590

ModuleC2:
	rts                         ; $E593

InitNameEntry:
	lda #$07                    ; $E594
	sta $7F00                   ; $E596
	sta $7F05                   ; $E599
	lda #$0A                    ; $E59C
	sta $7F01                   ; $E59E
	lda #$03                    ; $E5A1
	sta $7F02                   ; $E5A3
	lda #$07                    ; $E5A6
	sta $7F03                   ; $E5A8
	lda #$00                    ; $E5AB
	sta name_entry_active       ; $E5AD
	lda #$00                    ; $E5B0
	sta $7F06                   ; $E5B2
	jsr SortRankingTable        ; $E5B5
	rts                         ; $E5B8

CopyScoreToEntry:
	ldy #$3C                    ; $E5B9
	lda #$FF                    ; $E5BB
	sta ranking_table,y         ; $E5BD
	iny                         ; $E5C0
	lda #$00                    ; $E5C1
	sta ranking_table,y         ; $E5C3
	iny                         ; $E5C6
	sta ranking_table,y         ; $E5C7
	lda cur_player              ; $E5CA
	beq @loc_E5D3               ; $E5CD
	jsr CopyP2ScoreToEntry      ; $E5CF
	rts                         ; $E5D2
@loc_E5D3:
	ldx #$06                    ; $E5D3
	ldy #$3F                    ; $E5D5
@loc_E5D7:
	lda score_p1,x              ; $E5D7
	sta ranking_table,y         ; $E5DA
	iny                         ; $E5DD
	dex                         ; $E5DE
	bne @loc_E5D7               ; $E5DF
	rts                         ; $E5E1

CopyP2ScoreToEntry:  ; = UM6578 $E868
	ldx #$06                    ; $E5E2
	ldy #$3F                    ; $E5E4
@loc_E5E6:
	lda score_p2,x              ; $E5E6
	sta ranking_table,y         ; $E5E9
	iny                         ; $E5EC
	dex                         ; $E5ED
	bne @loc_E5E6               ; $E5EE
	rts                         ; $E5F0

InitRankingTable:  ; = UM6578 $E877: first time only, DefaultRanking -> $6400; then LoadRankingTemplate
	lda ranking_initialized     ; $E5F1
	beq @loc_E5FA               ; $E5F4
	jsr LoadRankingTemplate     ; $E5F6
	rts                         ; $E5F9
@loc_E5FA:
	lda #$01                    ; $E5FA
	sta ranking_initialized     ; $E5FC
	ldy #$00                    ; $E5FF
@loc_E601:
	lda DefaultRanking,y        ; $E601
	sta ranking_table,y         ; $E604
	iny                         ; $E607
	cpy #$46                    ; $E608
	bne @loc_E601               ; $E60A
	jsr LoadRankingTemplate     ; $E60C
	rts                         ; $E60F
DefaultRanking:  ; seven default entries: 3 letters, 7 score digits ("ZXH")
	.byte $19, $17, $07, $00, $00, $01, $00, $00, $00, $00, $19, $17, $07, $00, $00, $01; $E610 read
	.byte $01, $00, $00, $00, $19, $17, $07, $00, $00, $01, $01, $01, $01, $00, $19, $17; $E620 read
	.byte $07, $00, $00, $01, $01, $01, $01, $01, $19, $17, $07, $00, $00, $01, $01, $02; $E630 read
	.byte $00, $00, $19, $17, $07, $00, $00, $01, $01, $03, $00, $00, $FF, $00, $00, $00; $E640 read
	.byte $00, $00, $00, $00, $00, $00                            ; $E650 read

LoadRankingTemplate:  ; bank $39 $8104 -> RAM $6000 ($182 bytes) via CopyBytesAddBrightness
	lda #$39                    ; $E656
	jsr SetPrgBank              ; $E658
	ldy #$01                    ; $E65B
	lda #$8A                    ; $E65D
	sta $16                     ; $E65F
	lda #$E6                    ; $E661
	sta $17                     ; $E663
	lda ($16),y                 ; $E665
	sta $1A                     ; $E667
	iny                         ; $E669
	lda ($16),y                 ; $E66A
	sta $1B                     ; $E66C
	iny                         ; $E66E
	lda ($16),y                 ; $E66F
	sta $1C                     ; $E671
	iny                         ; $E673
	lda ($16),y                 ; $E674
	sta $1D                     ; $E676
	iny                         ; $E678
	lda ($16),y                 ; $E679
	sta $1E                     ; $E67B
	iny                         ; $E67D
	lda ($16),y                 ; $E67E
	sta $1F                     ; $E680
	lda #$00                    ; $E682
	sta $0F                     ; $E684
	jsr CopyBytesAddBrightness  ; $E686
	rts                         ; $E689
	.byte $09                                                     ; $E68A unread
	.byte $04, $81, $00, $60, $80, $01                            ; $E68B read
	.byte $FF                                                     ; $E691 unread

InitNameEntryB:
	lda #$07                    ; $E692
	sta $7F00                   ; $E694
	sta $7F05                   ; $E697
	lda #$0A                    ; $E69A
	sta $7F01                   ; $E69C
	lda #$03                    ; $E69F
	sta $7F02                   ; $E6A1
	lda #$07                    ; $E6A4
	sta $7F03                   ; $E6A6
	lda #$00                    ; $E6A9
	sta name_entry_active       ; $E6AB
	lda #$00                    ; $E6AE
	sta $7F06                   ; $E6B0
	jmp @loc_E6B6               ; $E6B3
@loc_E6B6:
	lda #$00                    ; $E6B6
	sta $10                     ; $E6B8
	lda #$64                    ; $E6BA
	sta $11                     ; $E6BC
@loc_E6BE:
	ldy #$00                    ; $E6BE
	lda ($10),y                 ; $E6C0
	cmp #$FF                    ; $E6C2
	bne @loc_E6CA               ; $E6C4
	jsr BeginNameEntry          ; $E6C6
	rts                         ; $E6C9
@loc_E6CA:
	lda $10                     ; $E6CA
	clc                         ; $E6CC
	adc $7F01                   ; $E6CD
	sta $10                     ; $E6D0
	lda $11                     ; $E6D2
	adc #$00                    ; $E6D4
	sta $11                     ; $E6D6
	dec $7F05                   ; $E6D8
	lda $7F05                   ; $E6DB
	cmp #$01                    ; $E6DE
	bne @loc_E6BE               ; $E6E0
	lda #$00                    ; $E6E2
	sta name_entry_active       ; $E6E4
	rts                         ; $E6E7

BeginNameEntry:  ; ($42) = the new entry, cursor y, $7F04 = 1
	lda #$00                    ; $E6E8
	sta $42                     ; $E6EA
	lda #$64                    ; $E6EC
	sta $43                     ; $E6EE
	lda $7F00                   ; $E6F0
	sec                         ; $E6F3
	sbc $7F05                   ; $E6F4
	pha                         ; $E6F7
	asl a                       ; $E6F8
	asl a                       ; $E6F9
	asl a                       ; $E6FA
	asl a                       ; $E6FB
	clc                         ; $E6FC
	adc #$40                    ; $E6FD
	sta $0630                   ; $E6FF
	pla                         ; $E702
	tax                         ; $E703
	beq @loc_E70E               ; $E704
	.byte $C9, $00                                                ; $E706 read
	.byte $18, $69                                                ; $E708 unread
	.byte $0A, $AA, $B0, $FA                                      ; $E70A read
@loc_E70E:
	sta $26                     ; $E70E
	lda $42                     ; $E710
	clc                         ; $E712
	adc $26                     ; $E713
	sta $42                     ; $E715
	lda $43                     ; $E717
	adc #$00                    ; $E719
	sta $43                     ; $E71B
	lda #$01                    ; $E71D
	sta name_entry_active       ; $E71F
	rts                         ; $E722

DrawRanking:  ; = UM6578 $E99D: 7 rows from $6400 into the $6008 screen buffer
	lda #$00                    ; $E723
	clc                         ; $E725
	adc #$08                    ; $E726
	sta $14                     ; $E728
	lda #$60                    ; $E72A
	sta $15                     ; $E72C
	lda #$00                    ; $E72E
	sta $10                     ; $E730
	lda #$64                    ; $E732
	sta $11                     ; $E734
@loc_E736:
	lda $14                     ; $E736
	sta $16                     ; $E738
	lda $15                     ; $E73A
	sta $17                     ; $E73C
	lda $10                     ; $E73E
	sta $12                     ; $E740
	lda $11                     ; $E742
	sta $13                     ; $E744
	txa                         ; $E746
	pha                         ; $E747
	jsr DrawRankingName         ; $E748
	jsr DrawRankingScore        ; $E74B
	pla                         ; $E74E
	tax                         ; $E74F
	lda $14                     ; $E750
	clc                         ; $E752
	adc #$40                    ; $E753
	sta $14                     ; $E755
	lda $15                     ; $E757
	adc #$00                    ; $E759
	sta $15                     ; $E75B
	lda $10                     ; $E75D
	clc                         ; $E75F
	adc #$0A                    ; $E760
	sta $10                     ; $E762
	lda $11                     ; $E764
	adc #$00                    ; $E766
	sta $11                     ; $E768
	inx                         ; $E76A
	cpx #$07                    ; $E76B
	bne @loc_E736               ; $E76D
	rts                         ; $E76F

DrawRankingName:  ; = UM6578 $E9E7
	ldy #$00                    ; $E770
	lda ($12),y                 ; $E772
	cmp #$FF                    ; $E774
	bne @loc_E77C               ; $E776
	jsr DrawBlankName           ; $E778
	rts                         ; $E77B
@loc_E77C:
	tax                         ; $E77C
	jsr DrawNameLetter          ; $E77D
	iny                         ; $E780
	lda ($12),y                 ; $E781
	tax                         ; $E783
	jsr DrawNameLetter          ; $E784
	iny                         ; $E787
	lda ($12),y                 ; $E788
	tax                         ; $E78A
	jsr DrawNameLetter          ; $E78B
	rts                         ; $E78E

DrawBlankName:
	ldx #$00                    ; $E78F
	jsr DrawNameLetter          ; $E791
	iny                         ; $E794
	ldx #$00                    ; $E795
	jsr DrawNameLetter          ; $E797
	iny                         ; $E79A
	ldx #$00                    ; $E79B
	jsr DrawNameLetter          ; $E79D
	rts                         ; $E7A0

DrawRankingScore:
	iny                         ; $E7A1
	lda ($12),y                 ; $E7A2
	tax                         ; $E7A4
	jsr DrawLetter              ; $E7A5
	iny                         ; $E7A8
	lda ($12),y                 ; $E7A9
	tax                         ; $E7AB
	jsr DrawLetter              ; $E7AC
	iny                         ; $E7AF
	lda ($12),y                 ; $E7B0
	tax                         ; $E7B2
	jsr DrawLetter              ; $E7B3
	iny                         ; $E7B6
	lda ($12),y                 ; $E7B7
	tax                         ; $E7B9
	jsr DrawLetter              ; $E7BA
	iny                         ; $E7BD
	lda ($12),y                 ; $E7BE
	tax                         ; $E7C0
	jsr DrawLetter              ; $E7C1
	iny                         ; $E7C4
	lda ($12),y                 ; $E7C5
	tax                         ; $E7C7
	jsr DrawLetter              ; $E7C8
	iny                         ; $E7CB
	lda ($12),y                 ; $E7CC
	tax                         ; $E7CE
	jsr DrawLetter              ; $E7CF
	rts                         ; $E7D2

DrawLetter:  ; letter -> two tiles from LetterTilesTop/Bottom
	tya                         ; $E7D3
	pha                         ; $E7D4
	txa                         ; $E7D5
	asl a                       ; $E7D6
	tay                         ; $E7D7
	lda RankingDigitTilesTop,y  ; $E7D8
	sta $25                     ; $E7DB
	lda RankingDigitTilesBottom,y; $E7DD
	sta $26                     ; $E7E0
	pla                         ; $E7E2
	tay                         ; $E7E3
	pha                         ; $E7E4
	clc                         ; $E7E5
	adc #$08                    ; $E7E6
	tay                         ; $E7E8
	lda $25                     ; $E7E9
	sta ($16),y                 ; $E7EB
	pla                         ; $E7ED
	tay                         ; $E7EE
	pha                         ; $E7EF
	clc                         ; $E7F0
	adc #$08                    ; $E7F1
	clc                         ; $E7F3
	adc #$20                    ; $E7F4
	tay                         ; $E7F6
	lda $26                     ; $E7F7
	sta ($16),y                 ; $E7F9
	pla                         ; $E7FB
	tay                         ; $E7FC
	rts                         ; $E7FD
RankingDigitTilesTop:  ; per digit: top tile / bottom tile pair (read by DrawLetter)
	.byte $10                                                     ; $E7FE read
RankingDigitTilesBottom:
	.byte $0F, $01, $03, $02, $04, $05, $07, $06, $08             ; $E7FF read
	.byte $09, $07                                                ; $E808 unread
	.byte $0A, $0B, $0C, $0E                                      ; $E80A read
	.byte $0D, $0F, $10, $11, $00, $12                            ; $E80E unread

DrawNameLetter:  ; letter X -> LetterTilesTop/Bottom into ($16)+Y and +$20
	tya                         ; $E814
	pha                         ; $E815
	txa                         ; $E816
	tay                         ; $E817
	lda LetterTilesTop,y        ; $E818
	sta $25                     ; $E81B
	lda LetterTilesBottom,y     ; $E81D
	sta $26                     ; $E820
	pla                         ; $E822
	pha                         ; $E823
	tay                         ; $E824
	lda $25                     ; $E825
	sta ($16),y                 ; $E827
	tya                         ; $E829
	clc                         ; $E82A
	adc #$20                    ; $E82B
	tay                         ; $E82D
	lda $26                     ; $E82E
	sta ($16),y                 ; $E830
	pla                         ; $E832
	tay                         ; $E833
	rts                         ; $E834
LetterTilesTop:  ; per letter A-Z
	.byte $13                                                     ; $E835 read
	.byte $14, $17, $18, $1B, $1B, $17                            ; $E836 unread
	.byte $1E                                                     ; $E83C read
	.byte $20, $21, $24, $25, $27, $28, $2B, $14, $2B, $14, $2E, $20, $30, $31, $34; $E83D unread
	.byte $35                                                     ; $E84C read
	.byte $38                                                     ; $E84D unread
	.byte $39                                                     ; $E84E read
LetterTilesBottom:
	.byte $15                                                     ; $E84F read
	.byte $16, $19, $1A, $1C, $1D, $1F                            ; $E850 unread
	.byte $15                                                     ; $E856 read
	.byte $22, $23, $26, $1C, $29, $2A, $2C, $1D, $2D, $26, $23, $2F, $32, $33, $36; $E857 unread
	.byte $37                                                     ; $E866 read
	.byte $2F                                                     ; $E867 unread
	.byte $3A                                                     ; $E868 read

HandleTitleChoice:  ; = UM6578 $ED2A: deactivate title objects, dispatch TitleChoiceTable[obj_phase]
	lsr $B0                     ; $E869
	lsr $B1                     ; $E86B
	lsr $B2                     ; $E86D
	lsr $B3                     ; $E86F
	lsr $B4                     ; $E871
	lda obj_phase               ; $E873
	asl a                       ; $E876
	tay                         ; $E877
	lda TitleChoiceTable,y      ; $E878
	sta $10                     ; $E87B
	lda TitleChoiceTable+1,y    ; $E87D
	sta $11                     ; $E880
	jmp ($0010)                 ; $E882
TitleChoiceTable:
	.word TitleChoice0, TitleChoice1, TitleChoice2, TitleChoice3

TitleChoice0:
	lda #$00                    ; $E88D
	sta two_players             ; $E88F
	lda #$00                    ; $E892
	sta cur_player              ; $E894
	clc                         ; $E897
	rts                         ; $E898

TitleChoice1:
	lda #$01                    ; $E899
	sta two_players             ; $E89B
	lda #$00                    ; $E89E
	sta cur_player              ; $E8A0
	clc                         ; $E8A3
	rts                         ; $E8A4

TitleChoice2:
	lda #$01                    ; $E8A5
	sta $44                     ; $E8A7
	jsr RunModule               ; $E8A9
	sec                         ; $E8AC
	rts                         ; $E8AD

TitleChoice3:
	jmp ExitToMenu              ; $E8AE
	.byte $C2, $00, $C9, $00, $9D, $26, $68, $E8, $E0, $10, $B0, $F8, $C9, $F0, $8D, $3C; $E8B1 unread
	.byte $64, $C9, $00, $C0, $3D, $99, $00, $64, $A8, $A0, $46, $B0, $F8, $60, $28, $18; $E8C1 unread
	.byte $CD, $24, $68, $2A, $2A, $2A, $85, $2E, $68, $18, $65, $2E, $60; $E8D1 unread

UpdateStatusBar:  ; NMI of the game module: upload score and lives lines
	jsr UploadScores            ; $E8DE
	jsr UploadLives             ; $E8E1
	rts                         ; $E8E4

UploadScores:
	lda two_players             ; $E8E5
	bne @loc_E8EE               ; $E8E8
	jsr UploadScoreP1           ; $E8EA
	rts                         ; $E8ED
@loc_E8EE:
	jsr UploadScoreP2           ; $E8EE
	jsr UploadScoreP1           ; $E8F1
	rts                         ; $E8F4

UploadLives:
	lda two_players             ; $E8F5
	bne @loc_E8FE               ; $E8F8
	jsr UploadLivesP1           ; $E8FA
	rts                         ; $E8FD
@loc_E8FE:
	jsr UploadLivesP2           ; $E8FE
	jsr UploadLivesP1           ; $E901
	rts                         ; $E904

UploadScoreP2:  ; $0158-$015F -> PPU $2C54 (stack-pointer copy)
	lda #$2C                    ; $E905
	sta PPUADDR                 ; $E907
	lda #$54                    ; $E90A
	sta PPUADDR                 ; $E90C
	tsx                         ; $E90F
	stx $EF                     ; $E910
	ldx #$57                    ; $E912
	txs                         ; $E914
	pla                         ; $E915
	sta PPUDATA                 ; $E916
	pla                         ; $E919
	sta PPUDATA                 ; $E91A
	pla                         ; $E91D
	sta PPUDATA                 ; $E91E
	pla                         ; $E921
	sta PPUDATA                 ; $E922
	pla                         ; $E925
	sta PPUDATA                 ; $E926
	pla                         ; $E929
	sta PPUDATA                 ; $E92A
	pla                         ; $E92D
	sta PPUDATA                 ; $E92E
	pla                         ; $E931
	sta PPUDATA                 ; $E932
	ldx $EF                     ; $E935
	txs                         ; $E937
	rts                         ; $E938

UploadScoreP1:  ; $0150-$0157 -> PPU $2C42
	lda #$2C                    ; $E939
	sta PPUADDR                 ; $E93B
	lda #$42                    ; $E93E
	sta PPUADDR                 ; $E940
	tsx                         ; $E943
	stx $EF                     ; $E944
	ldx #$4F                    ; $E946
	txs                         ; $E948
	pla                         ; $E949
	sta PPUDATA                 ; $E94A
	pla                         ; $E94D
	sta PPUDATA                 ; $E94E
	pla                         ; $E951
	sta PPUDATA                 ; $E952
	pla                         ; $E955
	sta PPUDATA                 ; $E956
	pla                         ; $E959
	sta PPUDATA                 ; $E95A
	pla                         ; $E95D
	sta PPUDATA                 ; $E95E
	pla                         ; $E961
	sta PPUDATA                 ; $E962
	pla                         ; $E965
	sta PPUDATA                 ; $E966
	ldx $EF                     ; $E969
	txs                         ; $E96B
	rts                         ; $E96C

UploadLivesP2:  ; $0148-$014F -> PPU $2C37
	lda #$2C                    ; $E96D
	sta PPUADDR                 ; $E96F
	lda #$37                    ; $E972
	sta PPUADDR                 ; $E974
	tsx                         ; $E977
	stx $EF                     ; $E978
	ldx #$47                    ; $E97A
	txs                         ; $E97C
	pla                         ; $E97D
	sta PPUDATA                 ; $E97E
	pla                         ; $E981
	sta PPUDATA                 ; $E982
	pla                         ; $E985
	sta PPUDATA                 ; $E986
	pla                         ; $E989
	sta PPUDATA                 ; $E98A
	pla                         ; $E98D
	sta PPUDATA                 ; $E98E
	pla                         ; $E991
	sta PPUDATA                 ; $E992
	pla                         ; $E995
	sta PPUDATA                 ; $E996
	pla                         ; $E999
	sta PPUDATA                 ; $E99A
	ldx $EF                     ; $E99D
	txs                         ; $E99F
	rts                         ; $E9A0

UploadLivesP1:  ; $0140-$0147 -> PPU $2C25
	lda #$2C                    ; $E9A1
	sta PPUADDR                 ; $E9A3
	lda #$25                    ; $E9A6
	sta PPUADDR                 ; $E9A8
	tsx                         ; $E9AB
	stx $EF                     ; $E9AC
	ldx #$3F                    ; $E9AE
	txs                         ; $E9B0
	pla                         ; $E9B1
	sta PPUDATA                 ; $E9B2
	pla                         ; $E9B5
	sta PPUDATA                 ; $E9B6
	pla                         ; $E9B9
	sta PPUDATA                 ; $E9BA
	pla                         ; $E9BD
	sta PPUDATA                 ; $E9BE
	pla                         ; $E9C1
	sta PPUDATA                 ; $E9C2
	pla                         ; $E9C5
	sta PPUDATA                 ; $E9C6
	pla                         ; $E9C9
	sta PPUDATA                 ; $E9CA
	pla                         ; $E9CD
	sta PPUDATA                 ; $E9CE
	ldx $EF                     ; $E9D1
	txs                         ; $E9D3
	rts                         ; $E9D4

BuildStatusBar:  ; = UM6578 $E04D: score/lives tile buffers at $0140-$015F
	lda two_players             ; $E9D5
	bne @loc_E9E1               ; $E9D8
	jsr BuildScoreP1            ; $E9DA
	jsr BuildLivesP1            ; $E9DD
	rts                         ; $E9E0
@loc_E9E1:
	jsr BuildScoreP1            ; $E9E1
	jsr BuildLivesP1            ; $E9E4
	jsr BuildScoreP2            ; $E9E7
	jsr BuildLivesP2            ; $E9EA
	rts                         ; $E9ED
	.byte $C9, $46, $8D, $50, $01, $C9, $47, $8D, $51, $01, $60, $C9, $46, $8D, $58, $01; $E9EE unread
	.byte $C9, $48                                                ; $E9FE unread
	.byte $8D, $59, $01, $60                                      ; $EA00 read

BuildScoreP1:  ; score_p1 digits -> $0150
	ldx #$00                    ; $EA04
	ldy #$07                    ; $EA06
@loc_EA08:
	tya                         ; $EA08
	pha                         ; $EA09
	lda score_p1,y              ; $EA0A
	tay                         ; $EA0D
	lda DigitTiles,y            ; $EA0E
	sta $0150,x                 ; $EA11
	pla                         ; $EA14
	tay                         ; $EA15
	inx                         ; $EA16
	dey                         ; $EA17
	bpl @loc_EA08               ; $EA18
	rts                         ; $EA1A

BuildScoreP2:  ; score_p2 digits -> $0158
	ldx #$00                    ; $EA1B
	ldy #$07                    ; $EA1D
@loc_EA1F:
	tya                         ; $EA1F
	pha                         ; $EA20
	lda score_p2,y              ; $EA21
	tay                         ; $EA24
	lda DigitTiles,y            ; $EA25
	sta $0158,x                 ; $EA28
	pla                         ; $EA2B
	tay                         ; $EA2C
	inx                         ; $EA2D
	dey                         ; $EA2E
	bpl @loc_EA1F               ; $EA2F
	rts                         ; $EA31

BuildLivesP1:  ; one ship tile ($43) per life -> $0140
	lda lives                   ; $EA32
	and #$80                    ; $EA35
	beq @loc_EA46               ; $EA37
@loc_EA39:
	ldy #$00                    ; $EA39
@loc_EA3B:
	lda #$40                    ; $EA3B
	sta $0140,y                 ; $EA3D
	iny                         ; $EA40
	cpy #$08                    ; $EA41
	bne @loc_EA3B               ; $EA43
	rts                         ; $EA45
@loc_EA46:
	lda lives                   ; $EA46
	cmp #$00                    ; $EA49
	bne @loc_EA50               ; $EA4B
	jmp @loc_EA39               ; $EA4D
@loc_EA50:
	ldy #$00                    ; $EA50
@loc_EA52:
	lda #$43                    ; $EA52
	sta $0140,y                 ; $EA54
	iny                         ; $EA57
	cpy lives                   ; $EA58
	bne @loc_EA52               ; $EA5B
@loc_EA5D:
	cpy #$08                    ; $EA5D
	bcc @loc_EA62               ; $EA5F
	rts                         ; $EA61
@loc_EA62:
	lda #$40                    ; $EA62
	sta $0140,y                 ; $EA64
	iny                         ; $EA67
	jmp @loc_EA5D               ; $EA68

BuildLivesP2:  ; -> $0148
	lda $6811                   ; $EA6B
	and #$80                    ; $EA6E
	beq @loc_EA7F               ; $EA70
@loc_EA72:
	ldy #$00                    ; $EA72
@loc_EA74:
	lda #$40                    ; $EA74
	sta $0148,y                 ; $EA76
	iny                         ; $EA79
	cpy #$08                    ; $EA7A
	bne @loc_EA74               ; $EA7C
	rts                         ; $EA7E
@loc_EA7F:
	lda $6811                   ; $EA7F
	cmp #$00                    ; $EA82
	bne @loc_EA89               ; $EA84
	jmp @loc_EA72               ; $EA86
@loc_EA89:
	ldy #$00                    ; $EA89
@loc_EA8B:
	lda #$43                    ; $EA8B
	sta $0148,y                 ; $EA8D
	iny                         ; $EA90
	cpy $6811                   ; $EA91
	bne @loc_EA8B               ; $EA94
@loc_EA96:
	cpy #$08                    ; $EA96
	bcc @loc_EA9B               ; $EA98
	rts                         ; $EA9A
@loc_EA9B:
	lda #$40                    ; $EA9B
	sta $0148,y                 ; $EA9D
	iny                         ; $EAA0
	jmp @loc_EA96               ; $EAA1
	.byte $43, $60                                                ; $EAA4 unread
DigitTiles:  ; digit -> status bar tile
	.byte $45, $46, $47, $48, $49, $4A, $4B, $4C, $4D, $4E        ; $EAA6 read

InitStatusBar:  ; clear the buffers, draw the 1P or 2P status bar into nametable $2C00
	jsr InitStatusBarBuffers    ; $EAB0
	lda two_players             ; $EAB3
	bne @loc_EABC               ; $EAB6
	jsr DrawStatusBar1P         ; $EAB8
	rts                         ; $EABB
@loc_EABC:
	jsr DrawStatusBar2P         ; $EABC
	rts                         ; $EABF
StatusBarTiles1P:  ; 160 tiles (5 rows)
	.byte $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40; $EAC0 read
	.byte $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40; $EAD0 read
	.byte $40, $40, $41, $42, $40, $43, $43, $43, $43, $40, $40, $40, $40, $40, $40, $40; $EAE0 read
	.byte $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40; $EAF0 read
	.byte $40, $40, $45, $45, $45, $45, $45, $45, $45, $45, $40, $40, $40, $40, $40, $40; $EB00 read
	.byte $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40; $EB10 read
	.byte $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40; $EB20 read
	.byte $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40; $EB30 read
	.byte $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40; $EB40 read
	.byte $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40; $EB50 read
StatusBarAttributes:  ; 24 bytes at $2FC0
	.byte $AA, $AA, $AA, $AA, $AA, $AA, $AA, $AA, $AA, $AA, $AA, $AA, $AA, $AA, $AA, $AA; $EB60 read
	.byte $AA, $AA, $AA, $AA, $AA, $AA, $AA, $AA                  ; $EB70 read
StatusBarTiles2P:  ; 160 tiles (5 rows)
	.byte $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40; $EB78 read
	.byte $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40; $EB88 read
	.byte $40, $40, $41, $42, $40, $43, $43, $43, $43, $40, $40, $40, $40, $40, $40, $40; $EB98 read
	.byte $40, $40, $40, $40, $44, $42, $40, $43, $43, $43, $43, $40, $40, $40, $40, $40; $EBA8 read
	.byte $40, $40, $45, $45, $45, $45, $45, $45, $45, $45, $40, $40, $40, $40, $40, $40; $EBB8 read
	.byte $40, $40, $40, $40, $45, $45, $45, $45, $45, $45, $45, $45, $40, $40, $40, $40; $EBC8 read
	.byte $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40; $EBD8 read
	.byte $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40; $EBE8 read
	.byte $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40; $EBF8 read
	.byte $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40; $EC08 read

DrawStatusBar1P:
	lda #$2C                    ; $EC18
	sta PPUADDR                 ; $EC1A
	lda #$00                    ; $EC1D
	sta PPUADDR                 ; $EC1F
	ldx #$00                    ; $EC22
@loc_EC24:
	lda StatusBarTiles1P,x      ; $EC24
	sta PPUDATA                 ; $EC27
	inx                         ; $EC2A
	cpx #$A0                    ; $EC2B
	bne @loc_EC24               ; $EC2D

DrawStatusBarAttributes:
	lda #$2F                    ; $EC2F
	sta PPUADDR                 ; $EC31
	lda #$C0                    ; $EC34
	sta PPUADDR                 ; $EC36
	ldx #$00                    ; $EC39
@loc_EC3B:
	lda StatusBarAttributes,x   ; $EC3B
	sta PPUDATA                 ; $EC3E
	inx                         ; $EC41
	cpx #$18                    ; $EC42
	bne @loc_EC3B               ; $EC44
	rts                         ; $EC46

DrawStatusBar2P:
	lda #$2C                    ; $EC47
	sta PPUADDR                 ; $EC49
	lda #$00                    ; $EC4C
	sta PPUADDR                 ; $EC4E
	ldx #$00                    ; $EC51
@loc_EC53:
	lda StatusBarTiles2P,x      ; $EC53
	sta PPUDATA                 ; $EC56
	inx                         ; $EC59
	cpx #$A0                    ; $EC5A
	bne @loc_EC53               ; $EC5C
	jmp DrawStatusBarAttributes ; $EC5E

InitStatusBarBuffers:
	lda two_players             ; $EC61
	cmp #$01                    ; $EC64
	bne @loc_EC6C               ; $EC66
	jsr InitStatusBarBuffers2P  ; $EC68
	rts                         ; $EC6B
@loc_EC6C:
	ldx #$00                    ; $EC6C
@loc_EC6E:
	lda StatusBarInitTiles,x    ; $EC6E
	sta $0140,x                 ; $EC71
	lda #$00                    ; $EC74
	sta $0150,x                 ; $EC76
	inx                         ; $EC79
	cpx #$08                    ; $EC7A
	bne @loc_EC6E               ; $EC7C
	rts                         ; $EC7E

InitStatusBarBuffers2P:
	ldx #$00                    ; $EC7F
@loc_EC81:
	lda StatusBarInitTiles,x    ; $EC81
	sta $0140,x                 ; $EC84
	sta $0148,x                 ; $EC87
	lda #$00                    ; $EC8A
	sta $0150,x                 ; $EC8C
	sta $0158,x                 ; $EC8F
	inx                         ; $EC92
	cpx #$08                    ; $EC93
	bne @loc_EC81               ; $EC95
	rts                         ; $EC97
StatusBarInitTiles:  ; 8 tiles copied into the lives buffers
	.byte $45, $45, $45, $45, $40, $40, $40, $40                  ; $EC98 read

ResetMain:  ; after Reset: hardware init, clear RAM, keep multicart values $01FD-$01FF, then the title loop
	cld                         ; $ECA0
	sei                         ; $ECA1
	ldx #$FF                    ; $ECA2
	txs                         ; $ECA4
	lda #$00                    ; $ECA5
	sta PPUCTRL                 ; $ECA7
	sta PPUMASK                 ; $ECAA
	ldx #$02                    ; $ECAD
@loc_ECAF:
	lda PPUSTATUS               ; $ECAF
	bpl @loc_ECAF               ; $ECB2
@loc_ECB4:
	lda PPUSTATUS               ; $ECB4
	bmi @loc_ECB4               ; $ECB7
	dex                         ; $ECB9
	bne @loc_ECAF               ; $ECBA
	lda #$C0                    ; $ECBC
	sta JOY2                    ; $ECBE
	lda PPUSTATUS               ; $ECC1
	lda #$00                    ; $ECC4
	sta PPUSCROLL               ; $ECC6
	sta PPUSCROLL               ; $ECC9
	ldx #$00                    ; $ECCC
	lda #$00                    ; $ECCE
@loc_ECD0:
	sta $00,x                   ; $ECD0
	sta $0200,x                 ; $ECD2
	sta $0300,x                 ; $ECD5
	sta fill_x,x                ; $ECD8
	sta $0500,x                 ; $ECDB
	sta $0600,x                 ; $ECDE
	sta $0700,x                 ; $ECE1
	sta $6000,x                 ; $ECE4
	sta $6100,x                 ; $ECE7
	sta $6200,x                 ; $ECEA
	sta $6300,x                 ; $ECED
	sta ranking_table,x         ; $ECF0
	sta $6500,x                 ; $ECF3
	sta $6600,x                 ; $ECF6
	sta $6700,x                 ; $ECF9
	sta player_bank_frame,x     ; $ECFC
	sta $6900,x                 ; $ECFF
	sta $6A00,x                 ; $ED02
	sta $6B00,x                 ; $ED05
	sta $6C00,x                 ; $ED08
	sta $6D00,x                 ; $ED0B
	sta $6E00,x                 ; $ED0E
	sta videoctrl_shadow,x      ; $ED11
	sta $7000,x                 ; $ED14
	sta $7100,x                 ; $ED17
	sta $7200,x                 ; $ED1A
	sta $7300,x                 ; $ED1D
	sta $7400,x                 ; $ED20
	sta $7500,x                 ; $ED23
	sta $7600,x                 ; $ED26
	sta $7700,x                 ; $ED29
	sta $7800,x                 ; $ED2C
	sta $7900,x                 ; $ED2F
	sta $7A00,x                 ; $ED32
	sta $7B00,x                 ; $ED35
	sta $7C00,x                 ; $ED38
	sta $7D00,x                 ; $ED3B
	sta $7E00,x                 ; $ED3E
	inx                         ; $ED41
	cpx #$00                    ; $ED42
	bne @loc_ECD0               ; $ED44
	lda $01FD                   ; $ED46
	sta chr_high_shadow         ; $ED49
	lda $01FE                   ; $ED4C
	sta chr_bank_base           ; $ED4F
	lda $01FF                   ; $ED52
	sta $6F03                   ; $ED55
	lda #$1E                    ; $ED58
	sta VT_VIDEOCTRL            ; $ED5A
	sta videoctrl_shadow        ; $ED5D
	jsr ClearOAM                ; $ED60
@loc_ED63:
	lda #$00                    ; $ED63
	sta PPUCTRL                 ; $ED65
	sta cur_player              ; $ED68
	lda #$00                    ; $ED6B
	sta $44                     ; $ED6D
	lda #$1F                    ; $ED6F
	sta videoctrl_shadow        ; $ED71
	jsr ReadJoypads             ; $ED74
	jsr RunModule               ; $ED77
	jsr HandleTitleChoice       ; $ED7A
	bcs @loc_ED63               ; $ED7D
	jmp GameMain                ; $ED7F

CallSoundDriver:  ; = UM6578 $E5D6: bank $1D, jsr $8CB5, restore bank
	lda $40                     ; $ED82
	pha                         ; $ED84
	lda #$3D                    ; $ED85
	jsr SetPrgBank              ; $ED87
	jsr $8CB5                   ; $ED8A
	pla                         ; $ED8D
	jsr SetPrgBank              ; $ED8E
	rts                         ; $ED91

IRQ_Handler:
	php                         ; $ED92
	pha                         ; $ED93
	txa                         ; $ED94
	pha                         ; $ED95
	tya                         ; $ED96
	pha                         ; $ED97
	nop                         ; $ED98
	nop                         ; $ED99
	nop                         ; $ED9A
	nop                         ; $ED9B
	nop                         ; $ED9C
	nop                         ; $ED9D
	nop                         ; $ED9E
	nop                         ; $ED9F
	nop                         ; $EDA0
	nop                         ; $EDA1
	nop                         ; $EDA2
	nop                         ; $EDA3
	nop                         ; $EDA4
	nop                         ; $EDA5
	nop                         ; $EDA6
	nop                         ; $EDA7
	nop                         ; $EDA8
	nop                         ; $EDA9
	jsr IRQ_StatusBarSplit      ; $EDAA
	pla                         ; $EDAD
	tay                         ; $EDAE
	pla                         ; $EDAF
	tax                         ; $EDB0
	pla                         ; $EDB1
	plp                         ; $EDB2
	rti                         ; $EDB3

IRQ_StatusBarSplit:  ; timer IRQ: show nametable $2400 with scroll 0 for the status bar
	lda #$00                    ; $EDB4
	sta VT_IRQDISABLE           ; $EDB6
	sta VT_IRQENABLE            ; $EDB9
	lda split_irq_enabled       ; $EDBC
	bne @loc_EDC2               ; $EDBF
	rts                         ; $EDC1  ; (not seen executing)
@loc_EDC2:
	lda #$25                    ; $EDC2
	sta VT_IRQLATCH             ; $EDC4
	lda ppuctrl_shadow          ; $EDC7
	ora #$01                    ; $EDC9
	sta PPUCTRL                 ; $EDCB
	lda #$0E                    ; $EDCE
	sta PPUMASK                 ; $EDD0
	lda #$24                    ; $EDD3
	sta PPUADDR                 ; $EDD5
	lda #$00                    ; $EDD8
	sta PPUADDR                 ; $EDDA
	sta PPUSCROLL               ; $EDDD
	sta PPUSCROLL               ; $EDE0
	rts                         ; $EDE3

SortRankingTable:  ; bubble sort of the $6400 entries by score
	lda #$00                    ; $EDE4
	sta $10                     ; $EDE6
	lda #$64                    ; $EDE8
	sta $11                     ; $EDEA
@loc_EDEC:
	lda $10                     ; $EDEC
	clc                         ; $EDEE
	adc $7F01                   ; $EDEF
	sta $12                     ; $EDF2
	lda $11                     ; $EDF4
	adc #$00                    ; $EDF6
	sta $13                     ; $EDF8
	lda $7F05                   ; $EDFA
	sec                         ; $EDFD
	sbc #$01                    ; $EDFE
	sta $7F06                   ; $EE00
@loc_EE03:
	jsr RankingDispatch         ; $EE03
	jsr RankingDispatchB        ; $EE06
	jsr CompareScoreWithRanking ; $EE09
	bcs @loc_EE11               ; $EE0C
	jsr NameEntryLetterDispatch ; $EE0E
@loc_EE11:
	lda $12                     ; $EE11
	clc                         ; $EE13
	adc $7F01                   ; $EE14
	sta $12                     ; $EE17
	lda $13                     ; $EE19
	adc #$00                    ; $EE1B
	sta $13                     ; $EE1D
	lda $7F06                   ; $EE1F
	sec                         ; $EE22
	sbc #$01                    ; $EE23
	sta $7F06                   ; $EE25
	bne @loc_EE03               ; $EE28
	lda $10                     ; $EE2A
	clc                         ; $EE2C
	adc $7F01                   ; $EE2D
	sta $10                     ; $EE30
	lda $11                     ; $EE32
	adc #$00                    ; $EE34
	sta $11                     ; $EE36
	lda $7F05                   ; $EE38
	sec                         ; $EE3B
	sbc #$01                    ; $EE3C
	sta $7F05                   ; $EE3E
	cmp #$01                    ; $EE41
	bne @loc_EDEC               ; $EE43
	rts                         ; $EE45

NameEntryLetterDispatch:  ; = UM6578 $EDF7: swap two ranking entries (case by entry size)
	lda $7F01                   ; $EE46
	sec                         ; $EE49
	sbc #$01                    ; $EE4A
	asl a                       ; $EE4C
	tay                         ; $EE4D
	lda NameEntryLetterTable,y  ; $EE4E
	sta $25                     ; $EE51
	lda NameEntryLetterTable+1,y; $EE53
	sta $26                     ; $EE56
	jmp ($0025)                 ; $EE58
NameEntryLetterTable:
	.word NameEntryLetterCase0, NameEntryLetterCase1, NameEntryLetterCase1, NameEntryLetterCase3, NameEntryLetterCase4, NameEntryLetterCase5, NameEntryLetterCase6, NameEntryLetterCase7
	.word NameEntryLetterCase8, NameEntryLetterCase9
	.byte $2A, $EF                                                ; $EE6F unread

NameEntryLetterCase0:
	rts                         ; $EE71  ; (not seen executing)

NameEntryLetterCase1:
	rts                         ; $EE72  ; (not seen executing)

NameEntryLetterCase3:
	rts                         ; $EE73  ; (not seen executing)

NameEntryLetterCase4:
	rts                         ; $EE74  ; (not seen executing)

NameEntryLetterCase5:
	rts                         ; $EE75  ; (not seen executing)

NameEntryLetterCase6:
	rts                         ; $EE76  ; (not seen executing)

NameEntryLetterCase7:
	rts                         ; $EE77  ; (not seen executing)

NameEntryLetterCase8:
	rts                         ; $EE78  ; (not seen executing)

NameEntryLetterCase9:
	ldy #$00                    ; $EE79
	tya                         ; $EE7B
	pha                         ; $EE7C
	lda ($12),y                 ; $EE7D
	sta $7F07                   ; $EE7F
	iny                         ; $EE82
	lda ($12),y                 ; $EE83
	sta $7F08                   ; $EE85
	iny                         ; $EE88
	lda ($12),y                 ; $EE89
	sta $7F09                   ; $EE8B
	iny                         ; $EE8E
	lda ($12),y                 ; $EE8F
	sta $7F0A                   ; $EE91
	iny                         ; $EE94
	lda ($12),y                 ; $EE95
	sta $7F0B                   ; $EE97
	iny                         ; $EE9A
	lda ($12),y                 ; $EE9B
	sta $7F0C                   ; $EE9D
	iny                         ; $EEA0
	lda ($12),y                 ; $EEA1
	sta $7F0D                   ; $EEA3
	iny                         ; $EEA6
	lda ($12),y                 ; $EEA7
	sta $7F0E                   ; $EEA9
	iny                         ; $EEAC
	lda ($12),y                 ; $EEAD
	sta $7F0F                   ; $EEAF
	iny                         ; $EEB2
	lda ($12),y                 ; $EEB3
	sta $7F10                   ; $EEB5
	pla                         ; $EEB8
	tay                         ; $EEB9
	pha                         ; $EEBA
	lda ($10),y                 ; $EEBB
	sta ($12),y                 ; $EEBD
	iny                         ; $EEBF
	lda ($10),y                 ; $EEC0
	sta ($12),y                 ; $EEC2
	iny                         ; $EEC4
	lda ($10),y                 ; $EEC5
	sta ($12),y                 ; $EEC7
	iny                         ; $EEC9
	lda ($10),y                 ; $EECA
	sta ($12),y                 ; $EECC
	iny                         ; $EECE
	lda ($10),y                 ; $EECF
	sta ($12),y                 ; $EED1
	iny                         ; $EED3
	lda ($10),y                 ; $EED4
	sta ($12),y                 ; $EED6
	iny                         ; $EED8
	lda ($10),y                 ; $EED9
	sta ($12),y                 ; $EEDB
	iny                         ; $EEDD
	lda ($10),y                 ; $EEDE
	sta ($12),y                 ; $EEE0
	iny                         ; $EEE2
	lda ($10),y                 ; $EEE3
	sta ($12),y                 ; $EEE5
	iny                         ; $EEE7
	lda ($10),y                 ; $EEE8
	sta ($12),y                 ; $EEEA
	pla                         ; $EEEC
	tay                         ; $EEED
	lda $7F07                   ; $EEEE
	sta ($10),y                 ; $EEF1
	iny                         ; $EEF3
	lda $7F08                   ; $EEF4
	sta ($10),y                 ; $EEF7
	iny                         ; $EEF9
	lda $7F09                   ; $EEFA
	sta ($10),y                 ; $EEFD
	iny                         ; $EEFF
	lda $7F0A                   ; $EF00
	sta ($10),y                 ; $EF03
	iny                         ; $EF05
	lda $7F0B                   ; $EF06
	sta ($10),y                 ; $EF09
	iny                         ; $EF0B
	lda $7F0C                   ; $EF0C
	sta ($10),y                 ; $EF0F
	iny                         ; $EF11
	lda $7F0D                   ; $EF12
	sta ($10),y                 ; $EF15
	iny                         ; $EF17
	lda $7F0E                   ; $EF18
	sta ($10),y                 ; $EF1B
	iny                         ; $EF1D
	lda $7F0F                   ; $EF1E
	sta ($10),y                 ; $EF21
	iny                         ; $EF23
	lda $7F10                   ; $EF24
	sta ($10),y                 ; $EF27
	rts                         ; $EF29
	.byte $60                                                     ; $EF2A unread

RankingDispatch:  ; = UM6578 $EEDC: score of entry ($10) -> $7F07
	lda $7F03                   ; $EF2B
	sec                         ; $EF2E
	sbc #$01                    ; $EF2F
	asl a                       ; $EF31
	tay                         ; $EF32
	lda RankingTable,y          ; $EF33
	sta $25                     ; $EF36
	lda RankingTable+1,y        ; $EF38
	sta $26                     ; $EF3B
	jmp ($0025)                 ; $EF3D
RankingTable:
	.word RankingCase0, RankingCase1, RankingCase2, RankingCase3, RankingCase4, RankingCase5, RankingCase6

RankingCase0:
	rts                         ; $EF4E  ; (not seen executing)

RankingCase1:
	sta $7F0C                   ; $EF4F  ; (not seen executing)
	sta $7F0D                   ; $EF52  ; (not seen executing)
	rts                         ; $EF55  ; (not seen executing)

RankingCase2:
	sta $7F0A                   ; $EF56  ; (not seen executing)
	sta $7F0B                   ; $EF59  ; (not seen executing)
	rts                         ; $EF5C  ; (not seen executing)

RankingCase3:
	rts                         ; $EF5D  ; (not seen executing)

RankingCase4:
	rts                         ; $EF5E  ; (not seen executing)

RankingCase5:
	rts                         ; $EF5F  ; (not seen executing)

RankingCase6:
	ldy $7F02                   ; $EF60
	lda ($10),y                 ; $EF63
	sta $7F07                   ; $EF65
	iny                         ; $EF68
	lda ($10),y                 ; $EF69
	sta $7F08                   ; $EF6B
	iny                         ; $EF6E
	lda ($10),y                 ; $EF6F
	sta $7F09                   ; $EF71
	iny                         ; $EF74
	lda ($10),y                 ; $EF75
	sta $7F0A                   ; $EF77
	iny                         ; $EF7A
	lda ($10),y                 ; $EF7B
	sta $7F0B                   ; $EF7D
	iny                         ; $EF80
	lda ($10),y                 ; $EF81
	sta $7F0C                   ; $EF83
	iny                         ; $EF86
	lda ($10),y                 ; $EF87
	sta $7F0D                   ; $EF89
	rts                         ; $EF8C

RankingDispatchB:  ; = UM6578 $EF3E: score of entry ($12) -> $7F0E
	lda $7F03                   ; $EF8D
	sec                         ; $EF90
	sbc #$01                    ; $EF91
	asl a                       ; $EF93
	tay                         ; $EF94
	lda RankingTableB,y         ; $EF95
	sta $25                     ; $EF98
	lda RankingTableB+1,y       ; $EF9A
	sta $26                     ; $EF9D
	jmp ($0025)                 ; $EF9F
RankingTableB:
	.word RankingCaseB0, RankingCaseB1, RankingCaseB2, RankingCaseB3, RankingCaseB4, RankingCaseB5, RankingCaseB6

RankingCaseB0:
	rts                         ; $EFB0  ; (not seen executing)

RankingCaseB1:
	rts                         ; $EFB1  ; (not seen executing)

RankingCaseB2:
	rts                         ; $EFB2  ; (not seen executing)

RankingCaseB3:
	rts                         ; $EFB3  ; (not seen executing)

RankingCaseB4:
	rts                         ; $EFB4  ; (not seen executing)

RankingCaseB5:
	rts                         ; $EFB5  ; (not seen executing)

RankingCaseB6:
	ldy $7F02                   ; $EFB6
	lda ($12),y                 ; $EFB9
	sta $7F0E                   ; $EFBB
	iny                         ; $EFBE
	lda ($12),y                 ; $EFBF
	sta $7F0F                   ; $EFC1
	iny                         ; $EFC4
	lda ($12),y                 ; $EFC5
	sta $7F10                   ; $EFC7
	iny                         ; $EFCA
	lda ($12),y                 ; $EFCB
	sta $7F11                   ; $EFCD
	iny                         ; $EFD0
	lda ($12),y                 ; $EFD1
	sta $7F12                   ; $EFD3
	iny                         ; $EFD6
	lda ($12),y                 ; $EFD7
	sta $7F13                   ; $EFD9
	iny                         ; $EFDC
	lda ($12),y                 ; $EFDD
	sta $7F14                   ; $EFDF
	rts                         ; $EFE2

CompareScoreWithRanking:  ; = UM6578 $EF94: carry set if $7F07.. > $7F0E..
	lda $7F07                   ; $EFE3
	cmp $7F0E                   ; $EFE6
	bcc @loc_F035               ; $EFE9
	beq @loc_EFEF               ; $EFEB
	sec                         ; $EFED  ; (not seen executing)
	rts                         ; $EFEE  ; (not seen executing)
@loc_EFEF:
	lda $7F08                   ; $EFEF
	cmp $7F0F                   ; $EFF2
	bcc @loc_F035               ; $EFF5
	beq @loc_EFFB               ; $EFF7
	sec                         ; $EFF9  ; (not seen executing)
	rts                         ; $EFFA  ; (not seen executing)
@loc_EFFB:
	lda $7F09                   ; $EFFB
	cmp $7F10                   ; $EFFE
	bcc @loc_F035               ; $F001
	beq @loc_F007               ; $F003
	sec                         ; $F005
	rts                         ; $F006
@loc_F007:
	lda $7F0A                   ; $F007
	cmp $7F11                   ; $F00A
	bcc @loc_F035               ; $F00D
	beq @loc_F013               ; $F00F
	sec                         ; $F011
	rts                         ; $F012
@loc_F013:
	lda $7F0B                   ; $F013
	cmp $7F12                   ; $F016
	bcc @loc_F035               ; $F019
	beq @loc_F01F               ; $F01B
	sec                         ; $F01D
	rts                         ; $F01E
@loc_F01F:
	lda $7F0C                   ; $F01F
	cmp $7F13                   ; $F022
	bcc @loc_F035               ; $F025
	beq @loc_F02B               ; $F027
	sec                         ; $F029  ; (not seen executing)
	rts                         ; $F02A  ; (not seen executing)
@loc_F02B:
	lda $7F0D                   ; $F02B
	cmp $7F14                   ; $F02E
	bcc @loc_F035               ; $F031
	sec                         ; $F033
	rts                         ; $F034
@loc_F035:
	clc                         ; $F035
	rts                         ; $F036
Stage1Script:
	.byte $30, $FE, $30, $01, $21, $03, $11, $80, $23, $01, $23, $02, $23, $03, $23, $04; $F037 read
	.byte $23, $05, $23, $06, $23, $07, $23, $08, $2C, $02, $2E, $2D, $23, $07, $23, $05; $F047 read
	.byte $23, $04, $23, $03, $23, $02, $23, $01, $11, $00, $23, $01, $23, $01, $23, $01; $F057 read
	.byte $2C, $10, $2E, $2D, $21, $0F, $2C, $08, $03, $20, $08, $2D, $2C, $02, $2E, $2D; $F067 read
	.byte $21, $0F, $2C, $01, $0C, $20, $08, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $08; $F077 read
	.byte $06, $02, $20, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $08, $00, $02, $20, $2D; $F087 read
	.byte $2C, $02, $2E, $2D, $2C, $01, $0C, $40, $02, $2D, $2C, $02, $2E, $2D, $21, $0F; $F097 read
	.byte $2C, $02, $2E, $2D, $2C, $01, $0C, $02, $20, $2D, $2C, $04, $2E, $2D, $21, $0F; $F0A7 read
	.byte $2C, $02, $04, $01, $80, $2D, $2C, $02, $2E, $2D, $2C, $01, $0B, $04, $20, $2D; $F0B7 read
	.byte $2C, $08, $2E, $2D, $2C, $01, $0B, $02, $40, $2D, $2C, $08, $2E, $2D, $2C, $01; $F0C7 read
	.byte $0B, $08, $10, $2D, $2C, $04, $2E, $2D, $21, $0F, $2C, $08, $00, $02, $20, $2D; $F0D7 read
	.byte $2C, $04, $2E, $2D, $2C, $01, $0C, $20, $08, $2D, $2C, $04, $2E, $2D, $2C, $01; $F0E7 read
	.byte $0B, $08, $10, $2D, $2C, $04, $2E, $2D, $2C, $01, $0B, $02, $40, $2D, $2C, $04; $F0F7 read
	.byte $2E, $2D, $2C, $08, $02, $01, $80, $2D, $2C, $04, $2E, $2D, $2C, $01, $0C, $02; $F107 read
	.byte $20, $2D, $2C, $04, $2E, $2D, $21, $0F, $2C, $01, $0B, $04, $20, $2D, $2C, $04; $F117 read
	.byte $2E, $2D, $21, $0F, $2C, $04, $09, $22, $22, $2D, $21, $0F, $2C, $02, $08, $41; $F127 read
	.byte $41, $2D, $2C, $04, $2E, $2D, $2C, $08, $01, $02, $20, $2D, $2C, $04, $2E, $2D; $F137 read
	.byte $2C, $08, $00, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $01, $0B, $08, $10, $2D; $F147 read
	.byte $2C, $04, $2E, $2D, $2C, $01, $0B, $02, $40, $2D, $2C, $04, $2E, $2D, $2C, $01; $F157 read
	.byte $0C, $20, $08, $2D, $2C, $04, $2E, $2D, $2C, $08, $02, $01, $80, $2D, $2C, $04; $F167 read
	.byte $2E, $2D, $21, $0F, $2C, $01, $0B, $04, $20, $2D, $2C, $04, $2E, $2D, $2C, $08; $F177 read
	.byte $00, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $21, $0F; $F187 read
	.byte $2C, $04, $09, $22, $22, $2D, $2C, $04, $2E, $2D, $2C, $08, $00, $02, $20, $2D; $F197 read
	.byte $21, $0F, $2C, $02, $08, $41, $41, $2D, $2C, $20, $2E, $2D, $30, $FE, $30, $05; $F1A7 read
	.byte $29, $2C, $04, $2E, $2D, $0D, $2A, $2C, $08, $2E, $2D, $23, $00, $21, $03, $25; $F1B7 read
	.byte $29, $2C, $10, $2E, $2D, $31                            ; $F1C7 read
Stage2Script:
	.byte $30, $FE, $30, $02, $23, $01, $2C, $04, $2E, $2D, $11, $01, $23, $01, $23, $02; $F1CD read
	.byte $23, $03, $23, $04, $23, $05, $23, $06, $23, $07, $23, $08, $2C, $04, $2E, $2D; $F1DD read
	.byte $23, $01, $23, $01, $23, $01, $21, $0F, $21, $0F, $2C, $08, $01, $02, $20, $2D; $F1ED read
	.byte $21, $0F, $2C, $08, $06, $02, $20, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $01; $F1FD read
	.byte $0C, $20, $08, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $08, $00, $02, $20, $2D; $F20D read
	.byte $2C, $02, $2E, $2D, $2C, $02, $2E, $2D, $2C, $04, $04, $01, $80, $2D, $2C, $02; $F21D read
	.byte $2E, $2D, $2C, $01, $0C, $40, $02, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $01; $F22D read
	.byte $0C, $02, $20, $2D, $2C, $04, $2E, $2D, $21, $0F, $2C, $01, $0B, $04, $20, $2D; $F23D read
	.byte $2C, $08, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $01; $F24D read
	.byte $0C, $20, $08, $2D, $2C, $04, $2E, $2D, $2C, $08, $02, $01, $80, $2D, $2C, $04; $F25D read
	.byte $2E, $2D, $2C, $01, $0B, $02, $40, $2D, $2C, $04, $2E, $2D, $2C, $01, $0C, $02; $F26D read
	.byte $20, $2D, $2C, $04, $2E, $2D, $21, $0F, $21, $0F, $2C, $02, $08, $41, $41, $2D; $F27D read
	.byte $2C, $01, $0B, $04, $20, $2D, $2C, $04, $2E, $2D, $21, $0F, $2C, $04, $09, $22; $F28D read
	.byte $22, $2D, $2C, $08, $01, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $08, $00, $02; $F29D read
	.byte $20, $2D, $2C, $04, $2E, $2D, $2C, $01, $0B, $02, $40, $2D, $2C, $04, $2E, $2D; $F2AD read
	.byte $2C, $08, $02, $01, $80, $2D, $2C, $04, $2E, $2D, $21, $0F, $2C, $01, $0B, $04; $F2BD read
	.byte $20, $2D, $2C, $04, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $2C, $04, $2E, $2D; $F2CD read
	.byte $2C, $01, $0C, $20, $08, $2D, $2C, $04, $2E, $2D, $2C, $08, $00, $02, $20, $2D; $F2DD read
	.byte $21, $0F, $2C, $04, $09, $22, $22, $2D, $2C, $04, $2E, $2D, $2C, $08, $00, $02; $F2ED read
	.byte $20, $2D, $21, $0F, $2C, $02, $08, $41, $41, $2D, $08, $00, $80, $21, $0F, $08; $F2FD read
	.byte $00, $20, $21, $0F, $08, $00, $08, $21, $0F, $08, $00, $02, $21, $0F, $08, $80; $F30D read
	.byte $00, $21, $0F, $08, $20, $00, $21, $0F, $08, $08, $00, $21, $0F, $08, $02, $00; $F31D read
	.byte $21, $0F, $08, $21, $00, $21, $0F, $08, $00, $82, $21, $0F, $08, $11, $82, $2C; $F32D read
	.byte $08, $00, $02, $20, $2D, $21, $0F, $2C, $20, $2E, $2D, $30, $FE, $30, $05, $29; $F33D read
	.byte $2C, $04, $2E, $2D, $0E, $2A, $23, $01, $23, $00, $21, $03, $25, $29, $2C, $10; $F34D read
	.byte $2E, $2D, $31                                           ; $F35D read
Stage3Script:
	.byte $30, $03, $2C, $04, $2E, $2D, $11, $02, $23, $01, $23, $01, $23, $01, $23, $01; $F360 read
	.byte $23, $01, $23, $01, $23, $01, $23, $01, $2C, $04, $2E, $2D, $23, $01, $23, $01; $F370 read
	.byte $23, $01, $21, $0F, $2C, $08, $02, $01, $80, $2D, $21, $0F, $2C, $04, $2E, $2D; $F380 read
	.byte $2C, $01, $0B, $02, $40, $2D, $2C, $04, $2E, $2D, $2C, $01, $0C, $02, $20, $2D; $F390 read
	.byte $2C, $08, $00, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $01, $0C, $20, $08, $2D; $F3A0 read
	.byte $2C, $04, $2E, $2D, $2C, $04, $2E, $2D, $21, $0F, $2C, $02, $08, $41, $41, $2D; $F3B0 read
	.byte $2C, $01, $0B, $04, $20, $2D, $2C, $04, $2E, $2D, $21, $0F, $2C, $04, $09, $22; $F3C0 read
	.byte $22, $2D, $2C, $08, $01, $02, $20, $2D, $21, $0F, $2C, $08, $06, $02, $20, $2D; $F3D0 read
	.byte $2C, $02, $2E, $2D, $21, $0F, $2C, $01, $0C, $20, $08, $2D, $2C, $02, $2E, $2D; $F3E0 read
	.byte $21, $0F, $2C, $08, $00, $02, $20, $2D, $2C, $02, $2E, $2D, $2C, $02, $2E, $2D; $F3F0 read
	.byte $2C, $01, $0C, $02, $20, $2D, $2C, $04, $2E, $2D, $21, $0F, $2C, $01, $0B, $04; $F400 read
	.byte $20, $2D, $2C, $08, $2E, $2D, $2C, $08, $01, $02, $20, $2D, $2C, $04, $2E, $2D; $F410 read
	.byte $2C, $08, $00, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $01, $0B, $02, $40, $2D; $F420 read
	.byte $2C, $04, $2E, $2D, $2C, $04, $04, $01, $80, $2D, $2C, $02, $2E, $2D, $2C, $01; $F430 read
	.byte $0C, $40, $02, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $04, $2E, $2D, $2C, $08; $F440 read
	.byte $02, $01, $80, $2D, $2C, $04, $2E, $2D, $21, $0F, $2C, $01, $0B, $04, $20, $2D; $F450 read
	.byte $2C, $04, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $01; $F460 read
	.byte $0C, $20, $08, $2D, $2C, $04, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $21, $0F; $F470 read
	.byte $2C, $04, $09, $22, $22, $2D, $2C, $04, $2E, $2D, $2C, $08, $00, $02, $20, $2D; $F480 read
	.byte $21, $0F, $2C, $02, $08, $41, $41, $2D, $08, $00, $80, $21, $0F, $08, $00, $20; $F490 read
	.byte $21, $0F, $08, $00, $08, $21, $0F, $08, $00, $02, $21, $0F, $08, $80, $00, $21; $F4A0 read
	.byte $0F, $08, $20, $00, $21, $0F, $08, $08, $00, $21, $0F, $08, $02, $00, $21, $0F; $F4B0 read
	.byte $08, $21, $00, $21, $0F, $08, $00, $82, $21, $0F, $08, $11, $82, $2C, $08, $2E; $F4C0 read
	.byte $2D, $2C, $08, $00, $02, $20, $2D, $2C, $08, $2E, $2D, $2C, $06, $09, $22, $22; $F4D0 read
	.byte $2D, $2C, $08, $2E, $2D, $07, $11, $82, $2C, $20, $2E, $2D, $30, $FE, $30, $05; $F4E0 read
	.byte $29, $2C, $04, $2E, $2D, $0F, $2A, $21, $03, $23, $01, $23, $00, $25, $29, $2C; $F4F0 read
	.byte $10, $2E, $2D, $31                                      ; $F500 read
Stage4Script:
	.byte $30, $04, $2C, $04, $2E, $2D, $11, $03, $23, $01, $23, $01, $23, $01, $23, $01; $F504 read
	.byte $23, $01, $23, $01, $23, $01, $23, $01, $2C, $08, $2E, $2D, $23, $01, $23, $01; $F514 read
	.byte $23, $01, $08, $00, $80, $21, $0F, $08, $00, $20, $21, $0F, $08, $00, $08, $21; $F524 read
	.byte $0F, $08, $00, $02, $21, $0F, $08, $80, $00, $21, $0F, $08, $20, $00, $21, $0F; $F534 read
	.byte $08, $08, $00, $21, $0F, $08, $02, $00, $21, $0F, $08, $21, $00, $21, $0F, $08; $F544 read
	.byte $00, $82, $21, $0F, $08, $11, $82, $23, $01, $21, $0F, $2C, $04, $04, $01, $80; $F554 read
	.byte $2D, $2C, $02, $2E, $2D, $2C, $08, $01, $02, $20, $2D, $2C, $04, $2E, $2D, $2C; $F564 read
	.byte $01, $0B, $04, $20, $2D, $2C, $08, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $2C; $F574 read
	.byte $04, $2E, $2D, $2C, $01, $0B, $02, $40, $2D, $2C, $04, $2E, $2D, $2C, $01, $0C; $F584 read
	.byte $40, $02, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $08, $02, $01, $80, $2D, $2C; $F594 read
	.byte $04, $2E, $2D, $2C, $01, $0B, $02, $40, $2D, $2C, $04, $2E, $2D, $2C, $01, $0C; $F5A4 read
	.byte $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $2C, $04, $2E; $F5B4 read
	.byte $2D, $2C, $01, $0C, $20, $08, $2D, $2C, $04, $2E, $2D, $2C, $04, $2E, $2D, $21; $F5C4 read
	.byte $0F, $2C, $02, $08, $41, $41, $2D, $2C, $01, $0B, $04, $20, $2D, $2C, $04, $2E; $F5D4 read
	.byte $2D, $21, $0F, $2C, $04, $09, $22, $22, $2D, $2C, $08, $01, $02, $20, $2D, $21; $F5E4 read
	.byte $0F, $2C, $08, $06, $02, $20, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $01, $0C; $F5F4 read
	.byte $20, $08, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $08, $00, $02, $20, $2D, $2C; $F604 read
	.byte $02, $2E, $2D, $2C, $02, $2E, $2D, $2C, $01, $0C, $02, $20, $2D, $2C, $04, $2E; $F614 read
	.byte $2D, $21, $0F, $2C, $04, $2E, $2D, $2C, $08, $02, $01, $80, $2D, $2C, $04, $2E; $F624 read
	.byte $2D, $21, $0F, $2C, $01, $0B, $04, $20, $2D, $2C, $04, $2E, $2D, $2C, $08, $00; $F634 read
	.byte $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $01, $0C, $20, $08, $2D, $2C, $04, $2E; $F644 read
	.byte $2D, $2C, $08, $00, $02, $20, $2D, $21, $0F, $2C, $04, $09, $22, $22, $2D, $2C; $F654 read
	.byte $04, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $21, $0F, $2C, $02, $08, $41, $41; $F664 read
	.byte $2D, $08, $00, $80, $21, $0F, $08, $00, $20, $21, $0F, $08, $00, $08, $21, $0F; $F674 read
	.byte $08, $00, $02, $21, $0F, $08, $80, $00, $21, $0F, $08, $20, $00, $21, $0F, $08; $F684 read
	.byte $08, $00, $21, $0F, $08, $02, $00, $21, $0F, $08, $21, $00, $21, $0F, $08, $00; $F694 read
	.byte $82, $21, $0F, $08, $11, $82, $2C, $08, $2E, $2D, $2C, $08, $00, $02, $20, $2D; $F6A4 read
	.byte $2C, $08, $2E, $2D, $2C, $06, $09, $22, $22, $2D, $2C, $08, $2E, $2D, $07, $11; $F6B4 read
	.byte $82, $2C, $20, $2E, $2D, $30, $FE, $30, $05, $29, $2C, $04, $2E, $2D, $10, $2A; $F6C4 read
	.byte $23, $01, $23, $00, $2C, $20, $2E, $2D, $25, $29, $2C, $10, $2E, $2D, $2F; $F6D4 read
ExitValue_Spare:  ; table read by ExitToMenu (pushed, left on the stack)
	.byte $00                                                     ; $F6E3 read
ExitValue_2018:  ; -> VT_CHR_HIGH
	.byte $00                                                     ; $F6E4 read
ExitValue_201A:  ; -> VT_CHR_OUTER
	.byte $00                                                     ; $F6E5 read
ExitValue_PRG:  ; -> $410A, -2/-3/-4 -> $4109/$4108/$4107
	.byte $00                                                     ; $F6E6 read
ExitValue_410B:  ; -> VT_PRGSIZE
	.byte $08                                                     ; $F6E7 read
ExitValue_4100:  ; -> VT_OUTERBANK
	.byte $00                                                     ; $F6E8 read

ExitToMenu:  ; EXIT / game over: reset hardware, run ExitTrampoline from $0100, jmp ($FFFC) in the new bank
	ldy #$00                    ; $F6E9
	cld                         ; $F6EB
	sei                         ; $F6EC
	ldx #$FF                    ; $F6ED
	txs                         ; $F6EF
	lda #$00                    ; $F6F0
	sta PPUCTRL                 ; $F6F2
	sta PPUMASK                 ; $F6F5
	sta PPUSCROLL               ; $F6F8
	sta PPUSCROLL               ; $F6FB
	sta VT_IRQDISABLE           ; $F6FE
	lda #$00                    ; $F701
	sta SND_CHN                 ; $F703
	lda #$C0                    ; $F706
	sta JOY2                    ; $F708
@loc_F70B:
	lda PPUSTATUS               ; $F70B
	bmi @loc_F70B               ; $F70E
@loc_F710:
	lda PPUSTATUS               ; $F710
	bpl @loc_F710               ; $F713
	lda #$3F                    ; $F715
	sta PPUADDR                 ; $F717
	lda #$00                    ; $F71A
	sta PPUADDR                 ; $F71C
	ldx #$FF                    ; $F71F
@loc_F721:
	lda #$3F                    ; $F721
	sta PPUDATA                 ; $F723
	dex                         ; $F726
	bpl @loc_F721               ; $F727
	tya                         ; $F729
	pha                         ; $F72A
	lda ExitValue_Spare,y       ; $F72B
	pha                         ; $F72E
	lda ExitValue_2018,y        ; $F72F
	pha                         ; $F732
	lda ExitValue_201A,y        ; $F733
	pha                         ; $F736
	lda ExitValue_PRG,y         ; $F737
	pha                         ; $F73A
	lda ExitValue_410B,y        ; $F73B
	pha                         ; $F73E
	lda ExitValue_4100,y        ; $F73F
	pha                         ; $F742
	ldx #$00                    ; $F743
@loc_F745:
	lda ExitTrampoline,x        ; $F745
	sta row_dma_buf,x           ; $F748
	inx                         ; $F74B
	txa                         ; $F74C
	clc                         ; $F74D
	adc #$57                    ; $F74E
	cmp #$83                    ; $F750
	bne @loc_F745               ; $F752
	jmp row_dma_buf             ; $F754
ExitTrampoline:  ; scrambled code copied to $0100: bank/CHR registers from the stack, then jmp ($FFFC)
	.byte $68, $8D, $00, $41, $68, $8D, $0B, $41, $68, $8D, $0A, $41, $58, $E9, $02, $8D; $F757 read
	.byte $09, $41, $58, $E9, $01, $8D, $08, $41, $58, $E9, $01, $8D, $07, $41, $68, $8D; $F767 read
	.byte $1A, $20, $68, $8D, $18, $20, $C2, $FF, $9A, $6C, $FC, $FF; $F777 read

ClearOAM:  ; = UM6578 $F7AA: all sprites Y=$F8, then OAM DMA
	ldx #$00                    ; $F783
@loc_F785:
	lda #$F8                    ; $F785
	sta $0200,x                 ; $F787
	lda #$01                    ; $F78A
	sta $0201,x                 ; $F78C
	inx                         ; $F78F
	inx                         ; $F790
	inx                         ; $F791
	inx                         ; $F792
	cpx #$00                    ; $F793
	bne @loc_F785               ; $F795
	lda #$02                    ; $F797
	sta OAMDMA                  ; $F799
	rts                         ; $F79C

BlackOutPalette:  ; $0300-$037F = $0F, $0380-$03FF = 0, upload
	lda #$00                    ; $F79D
	sta $1C                     ; $F79F
	lda #$03                    ; $F7A1
	sta $1D                     ; $F7A3
	lda #$7F                    ; $F7A5
	sta $1E                     ; $F7A7
	lda #$00                    ; $F7A9
	sta $1F                     ; $F7AB
	ldx #$0F                    ; $F7AD
	jsr FillBytesAtPtr1C        ; $F7AF
	lda #$7F                    ; $F7B2
	sta $1E                     ; $F7B4
	lda #$00                    ; $F7B6
	sta $1F                     ; $F7B8
	ldx #$00                    ; $F7BA
	jsr FillBytesAtPtr1C        ; $F7BC
	jsr WaitVBlank              ; $F7BF
	jsr UploadPalette           ; $F7C2
	rts                         ; $F7C5

AdvanceOAMRotation:  ; sprite-slot rotation for flicker ($5E/$5F, step $C4)
	lda $5F                     ; $F7C6
	clc                         ; $F7C8
	adc #$4C                    ; $F7C9
	and #$FC                    ; $F7CB
	sta $5F                     ; $F7CD
	sec                         ; $F7CF
	sbc #$C4                    ; $F7D0
	sta $5E                     ; $F7D2
	rts                         ; $F7D4

DrawMetaspriteFromTable:  ; $50 = metasprite number in the bank's $8000 pointer table
	lda #$00                    ; $F7D5
	sta $36                     ; $F7D7
	lda $50                     ; $F7D9
	asl a                       ; $F7DB
	tay                         ; $F7DC
	lda $8000,y                 ; $F7DD
	sta $16                     ; $F7E0
	lda $8001,y                 ; $F7E2
	sta $17                     ; $F7E5
	jmp DrawMetasprite          ; $F7E7

DrawMetasprite_Done:  ; rts
	rts                         ; $F7EA

DrawMetasprite:  ; ($16) = metasprite: [dy tile attr dx]... $80; pos $56/$58, tile+$35, attr+$36
	lda $55                     ; $F7EB
	cmp #$40                    ; $F7ED
	bcs DrawMetasprite_Done     ; $F7EF
	lda #$00                    ; $F7F1
	sta $57                     ; $F7F3
	sta $59                     ; $F7F5
	lda $51                     ; $F7F7
	sta $56                     ; $F7F9
	lda $53                     ; $F7FB
	sta $58                     ; $F7FD
	ldy #$00                    ; $F7FF
@loc_F801:
	ldx $5E                     ; $F801
	lda ($16),y                 ; $F803
	cmp #$80                    ; $F805
	beq DrawMetasprite_Done     ; $F807
	bcs @loc_F824               ; $F809
	lda $58                     ; $F80B
	clc                         ; $F80D
	adc ($16),y                 ; $F80E
	sta $5C                     ; $F810
	lda $59                     ; $F812
	adc #$00                    ; $F814
	bne @loc_F837               ; $F816
	lda $5C                     ; $F818
	cmp #$F0                    ; $F81A
	bcc @loc_F821               ; $F81C
	jmp @loc_F837               ; $F81E  ; (not seen executing)
@loc_F821:
	jmp @loc_F868               ; $F821
@loc_F824:
	lda $58                     ; $F824
	clc                         ; $F826
	adc ($16),y                 ; $F827
	sta $5C                     ; $F829
	lda $59                     ; $F82B
	adc #$FF                    ; $F82D
	bne @loc_F837               ; $F82F
	lda $5C                     ; $F831
	cmp #$F0                    ; $F833
	bcc @loc_F821               ; $F835
@loc_F837:
	iny                         ; $F837
	iny                         ; $F838
	iny                         ; $F839
	iny                         ; $F83A
	jmp @loc_F801               ; $F83B
@loc_F83E:
	sta $0200,x                 ; $F83E
	dex                         ; $F841
	dey                         ; $F842
	lda ($16),y                 ; $F843
	clc                         ; $F845
	adc $36                     ; $F846
	sta $0200,x                 ; $F848
	dey                         ; $F84B
	dex                         ; $F84C
	lda ($16),y                 ; $F84D
	sta $0200,x                 ; $F84F
	iny                         ; $F852
	iny                         ; $F853
	iny                         ; $F854
	lda $5E                     ; $F855
	clc                         ; $F857
	adc #$C4                    ; $F858
	sta $5E                     ; $F85A
	lda $55                     ; $F85C
	clc                         ; $F85E
	adc #$01                    ; $F85F
	sta $55                     ; $F861
	cmp #$40                    ; $F863
	bne @loc_F801               ; $F865
	rts                         ; $F867
@loc_F868:
	lda $5C                     ; $F868
	sta $0200,x                 ; $F86A
	inx                         ; $F86D
	inx                         ; $F86E
	inx                         ; $F86F
	iny                         ; $F870
	iny                         ; $F871
	iny                         ; $F872
	lda ($16),y                 ; $F873
	sta $5A                     ; $F875
	cmp #$80                    ; $F877
	bcs @loc_F891               ; $F879
	lda $56                     ; $F87B
	clc                         ; $F87D
	adc ($16),y                 ; $F87E
	sta $5A                     ; $F880
	lda $57                     ; $F882
	adc #$00                    ; $F884
	bne @loc_F8A4               ; $F886
	lda $5A                     ; $F888
	cmp #$F9                    ; $F88A
	bcc @loc_F83E               ; $F88C
	jmp @loc_F8A4               ; $F88E
@loc_F891:
	lda $56                     ; $F891
	clc                         ; $F893
	adc ($16),y                 ; $F894
	sta $5A                     ; $F896
	lda $57                     ; $F898
	adc #$FF                    ; $F89A
	bne @loc_F8A4               ; $F89C
	lda $5A                     ; $F89E
	cmp #$F9                    ; $F8A0
	bcc @loc_F83E               ; $F8A2
@loc_F8A4:
	iny                         ; $F8A4
	jmp @loc_F801               ; $F8A5

HideRemainingSprites_Done:  ; rts
	rts                         ; $F8A8

HideRemainingSprites:
	lda $55                     ; $F8A9
	cmp #$40                    ; $F8AB
	bcs HideRemainingSprites_Done; $F8AD
	ldx $5E                     ; $F8AF
	lda #$F8                    ; $F8B1
	sta $0200,x                 ; $F8B3
	lda $5E                     ; $F8B6
	clc                         ; $F8B8
	adc #$C4                    ; $F8B9
	sta $5E                     ; $F8BB
	lda $55                     ; $F8BD
	clc                         ; $F8BF
	adc #$01                    ; $F8C0
	sta $55                     ; $F8C2
	jmp HideRemainingSprites    ; $F8C4

ReadJoypads:  ; joy_held, joy_pressed, joy_prev for both pads
	ldx #$00                    ; $F8C7
	lda #$00                    ; $F8C9
	sta joy_held,x              ; $F8CB
	jsr ReadJoypad              ; $F8CE
	lda joy_prev,x              ; $F8D1
	eor joy_held,x              ; $F8D4
	and joy_held,x              ; $F8D7
	sta joy_pressed,x           ; $F8DA
	lda joy_held,x              ; $F8DD
	sta joy_prev,x              ; $F8E0
	ldx #$01                    ; $F8E3
	lda #$00                    ; $F8E5
	sta joy_held,x              ; $F8E7
	jsr ReadJoypad              ; $F8EA
	lda joy_prev,x              ; $F8ED
	eor joy_held,x              ; $F8F0
	and joy_held,x              ; $F8F3
	sta joy_pressed,x           ; $F8F6
	lda joy_held,x              ; $F8F9
	sta joy_prev,x              ; $F8FC
	lda joy_held                ; $F8FF
	ora $6F11                   ; $F902
	sta joy_held                ; $F905
	sta $6F11                   ; $F908
	lda joy_prev                ; $F90B
	ora $6F15                   ; $F90E
	sta joy_prev                ; $F911
	sta $6F15                   ; $F914
	lda joy_pressed             ; $F917
	ora $6F13                   ; $F91A
	sta joy_pressed             ; $F91D
	sta $6F13                   ; $F920
	rts                         ; $F923

ReadJoypad:
	lda #$01                    ; $F924
	sta JOY1                    ; $F926
	lda #$00                    ; $F929
	sta JOY1                    ; $F92B
	ldy #$08                    ; $F92E
@loc_F930:
	lda JOY1,x                  ; $F930
	lsr a                       ; $F933
	rol joy_held,x              ; $F934
	and #$01                    ; $F937
	ora joy_held,x              ; $F939
	sta joy_held,x              ; $F93C
	dey                         ; $F93F
	bne @loc_F930               ; $F940
	rts                         ; $F942

WaitVBlank:  ; polls PPUSTATUS (used while the NMI is off)
	lda PPUSTATUS               ; $F943
	bmi WaitVBlank              ; $F946
@loc_F948:
	lda PPUSTATUS               ; $F948
	bpl @loc_F948               ; $F94B
	rts                         ; $F94D

FadeIn:  ; = UM6578 $F91F position; instant on VT03: WaitVBlank + UploadPalette
	jsr WaitVBlank              ; $F94E
	jsr UploadPalette           ; $F951
	rts                         ; $F954

FadeOut:  ; = UM6578 $F982 position; instant on VT03: BlackOutPalette
	jsr BlackOutPalette         ; $F955
	rts                         ; $F958
	.byte $C0, $03, $C9, $20, $8D, $06, $20, $C9, $00, $8D, $06, $20, $C2, $00, $C9, $00; $F959 unread
	.byte $8D, $07, $20, $E8, $B0, $F8, $88, $B0, $F3, $60        ; $F969 unread

CopyBytesToVRAM:  ; ($1A) -> PPU ($1C/$1D), $1E/$1F+1 bytes
	lda $1D                     ; $F973
	sta PPUADDR                 ; $F975
	lda $1C                     ; $F978
	sta PPUADDR                 ; $F97A
	ldy #$00                    ; $F97D
@loc_F97F:
	lda ($1A),y                 ; $F97F
	sta PPUDATA                 ; $F981
	jsr IncPtr1A                ; $F984
	lda $1E                     ; $F987
	sec                         ; $F989
	sbc #$01                    ; $F98A
	sta $1E                     ; $F98C
	lda $1F                     ; $F98E
	sbc #$00                    ; $F990
	sta $1F                     ; $F992
	bcs @loc_F97F               ; $F994
	rts                         ; $F996

CopyBytesAddBrightness:  ; ($1A) -> ($1C), $1E/$1F+1 bytes, + $0991 each
	ldy #$00                    ; $F997
@loc_F999:
	lda ($1A),y                 ; $F999
	clc                         ; $F99B
	adc $0F                     ; $F99C
	sta ($1C),y                 ; $F99E
	jsr IncPtr1A                ; $F9A0
	jsr IncPtr1C                ; $F9A3
	lda $1E                     ; $F9A6
	sec                         ; $F9A8
	sbc #$01                    ; $F9A9
	sta $1E                     ; $F9AB
	lda $1F                     ; $F9AD
	sbc #$00                    ; $F9AF
	sta $1F                     ; $F9B1
	bcs @loc_F999               ; $F9B3
	rts                         ; $F9B5

IncPtr1A:  ; = UM6578 $FA11
	inc $1A                     ; $F9B6
	bne @loc_F9BC               ; $F9B8
	inc $1B                     ; $F9BA
@loc_F9BC:
	rts                         ; $F9BC

IncPtr1C:  ; = UM6578 $FA18
	inc $1C                     ; $F9BD
	bne @loc_F9C3               ; $F9BF
	inc $1D                     ; $F9C1
@loc_F9C3:
	rts                         ; $F9C3

FillBytesAtPtr1C:  ; X -> ($1C), $1E/$1F+1 bytes
	ldy #$00                    ; $F9C4
@loc_F9C6:
	txa                         ; $F9C6
	sta ($1C),y                 ; $F9C7
	jsr IncPtr1C                ; $F9C9
	lda $1E                     ; $F9CC
	sec                         ; $F9CE
	sbc #$01                    ; $F9CF
	sta $1E                     ; $F9D1
	lda $1F                     ; $F9D3
	sbc #$00                    ; $F9D5
	sta $1F                     ; $F9D7
	bcs @loc_F9C6               ; $F9D9
	rts                         ; $F9DB

IncPtr16:
	lda $16                     ; $F9DC
	clc                         ; $F9DE
	adc #$01                    ; $F9DF
	sta $16                     ; $F9E1
	lda $17                     ; $F9E3
	adc #$00                    ; $F9E5
	sta $17                     ; $F9E7
	rts                         ; $F9E9

RunVRAMCopyList_Done:  ; rts
	rts                         ; $F9EA

RunVRAMCopyList:  ; ($16) = [src.w dst.w len-1.w]... $FF; each -> CopyBytesToVRAM
	ldy #$00                    ; $F9EB
@loc_F9ED:
	lda ($16),y                 ; $F9ED
	cmp #$FF                    ; $F9EF
	beq RunVRAMCopyList_Done    ; $F9F1
	jsr IncPtr16                ; $F9F3
	lda ($16),y                 ; $F9F6
	sta $1A                     ; $F9F8
	jsr IncPtr16                ; $F9FA
	lda ($16),y                 ; $F9FD
	sta $1B                     ; $F9FF
	jsr IncPtr16                ; $FA01
	lda ($16),y                 ; $FA04
	sta $1C                     ; $FA06
	jsr IncPtr16                ; $FA08
	lda ($16),y                 ; $FA0B
	sta $1D                     ; $FA0D
	jsr IncPtr16                ; $FA0F
	lda ($16),y                 ; $FA12
	sta $1E                     ; $FA14
	jsr IncPtr16                ; $FA16
	lda ($16),y                 ; $FA19
	sta $1F                     ; $FA1B
	jsr IncPtr16                ; $FA1D
	jsr CopyBytesToVRAM         ; $FA20
	jmp @loc_F9ED               ; $FA23
	.byte $60                                                     ; $FA26 unread

RunCHRBankList_SetBKPage:  ; $FF ends the list: VT_CHR_HIGH = $6F01 | $08
	lda chr_high_shadow         ; $FA27
	ora #$08                    ; $FA2A
	sta VT_CHR_HIGH             ; $FA2C
	rts                         ; $FA2F

RunCHRBankList_ClearBKPage:  ; $FE ends the list: VT_CHR_HIGH = $6F01 & $F7
	lda chr_high_shadow         ; $FA30
	and #$F7                    ; $FA33
	sta VT_CHR_HIGH             ; $FA35
	rts                         ; $FA38

RunCHRBankList:  ; ($16) = [reg value]... -> $2016/$2017/$2012-$2015 + base ($6F02 shifted)
	ldy #$00                    ; $FA39
@loc_FA3B:
	lda chr_bank_base           ; $FA3B
	sta $6F04                   ; $FA3E
	lda ($16),y                 ; $FA41
	cmp #$FF                    ; $FA43
	beq RunCHRBankList_SetBKPage; $FA45
	cmp #$FE                    ; $FA47
	beq RunCHRBankList_ClearBKPage; $FA49
	pha                         ; $FA4B
	asl $6F04                   ; $FA4C
	cmp #$02                    ; $FA4F
	bcc @loc_FA5D               ; $FA51
	lda videoctrl_shadow        ; $FA53
	and #$04                    ; $FA56
	bne @loc_FA5D               ; $FA58
	asl $6F04                   ; $FA5A
@loc_FA5D:
	pla                         ; $FA5D
	asl a                       ; $FA5E
	tax                         ; $FA5F
	lda CHRBankRegTable,x       ; $FA60
	sta $18                     ; $FA63
	lda CHRBankRegTable_Hi,x    ; $FA65
	sta $19                     ; $FA68
	iny                         ; $FA6A
	lda ($16),y                 ; $FA6B
	pha                         ; $FA6D
	tya                         ; $FA6E
	tax                         ; $FA6F
	ldy #$00                    ; $FA70
	pla                         ; $FA72
	clc                         ; $FA73
	adc $6F04                   ; $FA74
	sta ($18),y                 ; $FA77
	txa                         ; $FA79
	tay                         ; $FA7A
	iny                         ; $FA7B
	jmp @loc_FA3B               ; $FA7C
CHRBankRegTable:  ; addresses $2016,$2017,$2012-$2015
	.byte $16                                                     ; $FA7F read
CHRBankRegTable_Hi:
	.byte $20                                                     ; $FA80 read
	.byte $17, $20                                                ; $FA81 unread
	.byte $12, $20, $13, $20, $14, $20                            ; $FA83 read
	.byte $15, $20                                                ; $FA89 unread

UploadPalette:  ; video DMA page $03 -> $3F00 palette; NTSC ($4119) shifted by one byte + $3FFF written by hand
	lda $4119                   ; $FA8B
	and #$18                    ; $FA8E
	beq @loc_FAAC               ; $FA90
	lda #$01                    ; $FA92  ; (not seen executing)
	sta $4034                   ; $FA94  ; (not seen executing)
	lda #$3F                    ; $FA97  ; (not seen executing)
	sta PPUADDR                 ; $FA99  ; (not seen executing)
	lda #$00                    ; $FA9C  ; (not seen executing)
	sta PPUADDR                 ; $FA9E  ; (not seen executing)
	lda #$03                    ; $FAA1  ; (not seen executing)
	sta OAMDMA                  ; $FAA3  ; (not seen executing)
	lda #$00                    ; $FAA6  ; (not seen executing)
	sta $4034                   ; $FAA8  ; (not seen executing)
	rts                         ; $FAAB  ; (not seen executing)
@loc_FAAC:
	lda #$01                    ; $FAAC
	sta $4034                   ; $FAAE
	lda #$3F                    ; $FAB1
	sta PPUADDR                 ; $FAB3
	lda #$01                    ; $FAB6
	sta PPUADDR                 ; $FAB8
	lda #$03                    ; $FABB
	sta OAMDMA                  ; $FABD
	lda #$3F                    ; $FAC0
	sta PPUADDR                 ; $FAC2
	lda #$FF                    ; $FAC5
	sta PPUADDR                 ; $FAC7
	lda $03FF                   ; $FACA
	sta PPUDATA                 ; $FACD
	lda #$00                    ; $FAD0
	sta $4034                   ; $FAD2
	rts                         ; $FAD5
	.byte $28, $C5, $41, $49, $03, $CA, $68, $AA, $E0, $FF, $F0, $06, $18, $69, $20, $2C; $FAD6 unread
	.byte $DD, $FA, $60, $98, $28, $C0, $00, $D1, $1A, $C0, $03, $18, $71, $1A, $C0, $00; $FAE6 unread
	.byte $91, $1A, $C0, $04, $D1, $1A, $C0, $01, $71, $1A, $91, $1A, $C0, $04, $D1, $1A; $FAF6 unread
	.byte $10, $05, $C9, $FF, $2C, $0F, $FB, $C9, $00, $C0, $02, $71, $1A, $91, $1A, $68; $FB06 unread
	.byte $C8, $60, $C9, $10, $85, $74, $C9, $27, $85, $75, $40, $B7, $FB, $C5, $76, $85; $FB16 unread
	.byte $7C, $C5, $77, $85, $7D, $C9, $E8, $85, $74, $C9, $03, $85, $75, $40, $B7, $FB; $FB26 unread
	.byte $C5, $70, $85, $78, $40, $A8, $FB, $C9, $64, $85, $74, $C9, $00, $85, $75, $40; $FB36 unread
	.byte $B7, $FB, $C5, $70, $85, $79, $40, $A8, $FB, $C9, $0A, $85, $74, $C9, $00, $85; $FB46 unread
	.byte $75, $40, $B7, $FB, $C5, $70, $85, $7A, $C5, $76, $85, $7B, $C9, $00, $85, $72; $FB56 unread
	.byte $85, $73, $C5, $7C, $85, $70, $C5, $7D, $85, $71, $C9, $E8, $85, $74, $C9, $03; $FB66 unread
	.byte $85, $75, $40, $B7, $FB, $C5, $70, $85, $7C, $40, $A8, $FB, $C9, $64, $85, $74; $FB76 unread
	.byte $C9, $00, $85, $75, $40, $B7, $FB, $C5, $70, $85, $7D, $40, $A8, $FB, $C9, $0A; $FB86 unread
	.byte $85, $74, $C9, $00, $85, $75, $40, $B7, $FB, $C5, $70, $85, $7E, $C5, $76, $85; $FB96 unread
	.byte $7F, $60, $C9, $00, $85, $72, $85, $73, $C5, $76, $85, $70, $C5, $77, $85, $71; $FBA6 unread
	.byte $60                                                     ; $FBB6 unread

Divide32By16:  ; $70-$73 / $74/$75 -> quotient $70-$73, remainder $78/$79
	lda #$00                    ; $FBB7
	sta $78                     ; $FBB9
	sta $79                     ; $FBBB
	ldx #$20                    ; $FBBD
	clc                         ; $FBBF
	rol $70                     ; $FBC0
	rol $71                     ; $FBC2
	rol $72                     ; $FBC4
	rol $73                     ; $FBC6
@loc_FBC8:
	rol $78                     ; $FBC8
	rol $79                     ; $FBCA
	bcs @loc_FBDE               ; $FBCC
	lda $79                     ; $FBCE
	cmp $75                     ; $FBD0
	beq @loc_FBD8               ; $FBD2
	bcc @loc_FBEB               ; $FBD4
	bcs @loc_FBDE               ; $FBD6
@loc_FBD8:
	lda $78                     ; $FBD8
	cmp $74                     ; $FBDA
	bcc @loc_FBEB               ; $FBDC
@loc_FBDE:
	lda $78                     ; $FBDE
	sbc $74                     ; $FBE0
	sta $78                     ; $FBE2
	lda $79                     ; $FBE4
	sbc $75                     ; $FBE6
	sta $79                     ; $FBE8
	sec                         ; $FBEA
@loc_FBEB:
	rol $70                     ; $FBEB
	rol $71                     ; $FBED
	rol $72                     ; $FBEF
	rol $73                     ; $FBF1
	dex                         ; $FBF3
	bne @loc_FBC8               ; $FBF4
	rts                         ; $FBF6

Multiply8x8:  ; $70 * $74 -> $78/$79
	lda #$00                    ; $FBF7
	sta $78                     ; $FBF9
	ldx #$08                    ; $FBFB
@loc_FBFD:
	lsr $70                     ; $FBFD
	bcc @loc_FC04               ; $FBFF
	clc                         ; $FC01
	adc $74                     ; $FC02
@loc_FC04:
	ror a                       ; $FC04
	ror $78                     ; $FC05
	dex                         ; $FC07
	bne @loc_FBFD               ; $FC08
	sta $79                     ; $FC0A
	rts                         ; $FC0C
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FC0D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FC1D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FC2D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FC3D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FC4D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FC5D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FC6D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FC7D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FC8D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FC9D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FCAD unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FCBD unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FCCD unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FCDD unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FCED unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FCFD unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FD0D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FD1D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FD2D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FD3D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FD4D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FD5D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FD6D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FD7D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FD8D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FD9D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FDAD unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FDBD unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FDCD unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FDDD unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FDED unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FDFD unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FE0D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FE1D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FE2D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FE3D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FE4D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FE5D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FE6D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FE7D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FE8D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FE9D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FEAD unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FEBD unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FECD unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FEDD unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FEED unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FEFD unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FF0D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FF1D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FF2D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FF3D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FF4D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FF5D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FF6D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FF7D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FF8D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FF9D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FFAD unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $FFBD unread
	.byte $00, $00, $00, $00, $00, $00, $00                       ; $FFCD unread

Reset:
	sei                         ; $FFD4
	lda #$00                    ; $FFD5
	sta PPUCTRL                 ; $FFD7
	sta PPUMASK                 ; $FFDA
	tay                         ; $FFDD
	ldx #$7F                    ; $FFDE
	sta $00                     ; $FFE0
@loc_FFE2:
	stx $01                     ; $FFE2
@loc_FFE4:
	sta ($00),y                 ; $FFE4
	iny                         ; $FFE6
	bne @loc_FFE4               ; $FFE7
	cpx #$60                    ; $FFE9
	bne @loc_FFEF               ; $FFEB
	ldx #$08                    ; $FFED
@loc_FFEF:
	dex                         ; $FFEF
	bpl @loc_FFE2               ; $FFF0
	lda #$09                    ; $FFF2
	sta VT_PRGSIZE              ; $FFF4
	jmp ResetMain               ; $FFF7
Vectors:
	.byte $7B, $DC, $D4, $FF, $92, $ED                            ; $FFFA read

