; BANK_1E: ROM chunks $1E, $1F
.include "symbols.inc"
.include "globals.inc"
.segment "BANK_1E"

; ROM chunk $1E  file offset $3C010-$3E00F  mapped at $C000-$DFFF
; fixed bank
; coverage: 5661 code bytes (3192 seen executing), 104 data bytes read, 0 gfx, 2425 never touched


sub_C000:
	lda #$3C                    ; $C000
	sta $40                     ; $C002
	sta VT_PRG0                 ; $C004
	rts                         ; $C007

sub_C008:
	lda $45                     ; $C008
	sta $40                     ; $C00A
	sta VT_PRG0                 ; $C00C
	rts                         ; $C00F

sub_C010:
	sei                         ; $C010
	lda $0A                     ; $C011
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
	jsr sub_C000                ; $C032
	lda $44                     ; $C035
	tay                         ; $C037
	lda $8000,y                 ; $C038
	sta $45                     ; $C03B
	jsr sub_C099                ; $C03D
	jsr sub_C14F                ; $C040
	jsr sub_C167                ; $C043
	jsr sub_C000                ; $C046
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
	jsr sub_C008                ; $C05D
	jmp ($0010)                 ; $C060
	.byte $EA                                                     ; $C063 unread
	jsr sub_F94E                ; $C064
	jsr sub_C000                ; $C067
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
	jsr sub_C008                ; $C07E
	jmp ($0010)                 ; $C081
	.byte $EA                                                     ; $C084 unread
	jsr sub_F955                ; $C085
	lda $64                     ; $C088
	sta $60                     ; $C08A
	lda $65                     ; $C08C
	sta $62                     ; $C08E
	lda $6C                     ; $C090
	sta $68                     ; $C092
	lda $6D                     ; $C094
	sta $6A                     ; $C096
	rts                         ; $C098

sub_C099:
	lda $44                     ; $C099
	asl a                       ; $C09B
	tay                         ; $C09C
	lda $801B,y                 ; $C09D
	sta $1A                     ; $C0A0
	lda $801C,y                 ; $C0A2
	sta $1B                     ; $C0A5
	jsr sub_C008                ; $C0A7
loc_C0AA:
	lda #$00                    ; $C0AA
	sta $1C                     ; $C0AC
	lda #$03                    ; $C0AE
	sta $1D                     ; $C0B0
	jsr sub_C0BC                ; $C0B2
	jsr sub_C0D3                ; $C0B5
	jsr sub_C0FC                ; $C0B8
	rts                         ; $C0BB

sub_C0BC:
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

sub_C0D3:
	ldx #$01                    ; $C0D3
	lda #$02                    ; $C0D5
	sta $1E                     ; $C0D7
	lda #$01                    ; $C0D9
	sta $1F                     ; $C0DB
	jsr sub_C125                ; $C0DD
	ldx #$00                    ; $C0E0
	lda #$20                    ; $C0E2
	sta $1F                     ; $C0E4
	jsr sub_C125                ; $C0E6
	ldx #$00                    ; $C0E9
	lda #$40                    ; $C0EB
	sta $1F                     ; $C0ED
	jsr sub_C125                ; $C0EF
	ldx #$00                    ; $C0F2
	lda #$60                    ; $C0F4
	sta $1F                     ; $C0F6
	jsr sub_C125                ; $C0F8
	rts                         ; $C0FB

sub_C0FC:
	ldx #$01                    ; $C0FC
	lda #$82                    ; $C0FE
	sta $1E                     ; $C100
	lda #$11                    ; $C102
	sta $1F                     ; $C104
	jsr sub_C125                ; $C106
	ldx #$00                    ; $C109
	lda #$30                    ; $C10B
	sta $1F                     ; $C10D
	jsr sub_C125                ; $C10F
	ldx #$00                    ; $C112
	lda #$50                    ; $C114
	sta $1F                     ; $C116
	jsr sub_C125                ; $C118
	ldx #$00                    ; $C11B
	lda #$70                    ; $C11D
	sta $1F                     ; $C11F
	jsr sub_C125                ; $C121
	rts                         ; $C124

sub_C125:
	jsr sub_C12E                ; $C125
	inx                         ; $C128
	cpx #$10                    ; $C129
	bne sub_C125                ; $C12B
	rts                         ; $C12D

sub_C12E:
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

sub_C14F:
	jsr sub_C000                ; $C14F
	lda $44                     ; $C152
	asl a                       ; $C154
	tay                         ; $C155
	lda $800F,y                 ; $C156
	sta $16                     ; $C159
	lda $8010,y                 ; $C15B
	sta $17                     ; $C15E
	jsr sub_C008                ; $C160
	jsr sub_F9EB                ; $C163
	rts                         ; $C166

sub_C167:
	jsr sub_C000                ; $C167
	lda $44                     ; $C16A
	asl a                       ; $C16C
	tay                         ; $C16D
	lda $8015,y                 ; $C16E
	sta $16                     ; $C171
	lda $8016,y                 ; $C173
	sta $17                     ; $C176
	jsr sub_C008                ; $C178
	jsr sub_FA39                ; $C17B
	rts                         ; $C17E
loc_C17F:
	lda #$1A                    ; $C17F
	sta $6F00                   ; $C181
	lda #$00                    ; $C184
	sta PPUMASK                 ; $C186
	sta PPUCTRL                 ; $C189
	jsr sub_EAB0                ; $C18C
	jsr sub_C748                ; $C18F
loc_C192:
	lda #$03                    ; $C192
	sta $44                     ; $C194
	lda #$00                    ; $C196
	sta PPUMASK                 ; $C198
	sta PPUCTRL                 ; $C19B
	jsr sub_C973                ; $C19E
	jsr sub_C9BB                ; $C1A1
	jsr sub_EAB0                ; $C1A4
	lda #$1A                    ; $C1A7
	sta VT_VIDEOCTRL            ; $C1A9
	sta $6F00                   ; $C1AC
	lda #$A0                    ; $C1AF
	sta $0A                     ; $C1B1
	sta PPUCTRL                 ; $C1B3
	lda #$00                    ; $C1B6
	sta $31                     ; $C1B8
	sta $6816                   ; $C1BA
	lda #$01                    ; $C1BD
	sta $6812                   ; $C1BF
	cli                         ; $C1C2
loc_C1C3:
	jsr sub_C6AF                ; $C1C3
	jsr sub_CA16                ; $C1C6
	jsr sub_F8C7                ; $C1C9
	jsr sub_C685                ; $C1CC
	jsr sub_C3E4                ; $C1CF
	jsr sub_C7E0                ; $C1D2
	jsr sub_C600                ; $C1D5
	jsr sub_E9D5                ; $C1D8
	lda #$00                    ; $C1DB
	sta $55                     ; $C1DD
	jsr AdvanceOAMRotation      ; $C1DF
	jsr sub_C6A1                ; $C1E2
	jsr sub_D3B4                ; $C1E5
	jsr HideRemainingSprites    ; $C1E8
	jsr sub_D7AF                ; $C1EB
	jsr ScriptTick              ; $C1EE
	jsr sub_C6B5                ; $C1F1
	lda #$01                    ; $C1F4
	sta $6816                   ; $C1F6
	lda $31                     ; $C1F9
	bne loc_C200                ; $C1FB
	jmp loc_C1C3                ; $C1FD
loc_C200:
	jsr sub_F955                ; $C200  ; (not seen executing)
	lda $6825                   ; $C203  ; (not seen executing)
	cmp #$01                    ; $C206  ; (not seen executing)
	beq loc_C20D                ; $C208  ; (not seen executing)
	jmp loc_C192                ; $C20A  ; (not seen executing)
loc_C20D:
	lda #$FE                    ; $C20D  ; (not seen executing)
	sta $77CD                   ; $C20F  ; (not seen executing)
	lda #$00                    ; $C212  ; (not seen executing)
	sta $60                     ; $C214  ; (not seen executing)
	sta $62                     ; $C216  ; (not seen executing)
	sei                         ; $C218  ; (not seen executing)
	lda #$00                    ; $C219  ; (not seen executing)
	sta PPUCTRL                 ; $C21B  ; (not seen executing)
	lda $6822                   ; $C21E  ; (not seen executing)
	beq loc_C22A                ; $C221  ; (not seen executing)
	lda #$02                    ; $C223  ; (not seen executing)
	sta $44                     ; $C225  ; (not seen executing)
	jsr sub_C010                ; $C227  ; (not seen executing)
loc_C22A:
	lda #$01                    ; $C22A  ; (not seen executing)
	sta $44                     ; $C22C  ; (not seen executing)
	jsr sub_C010                ; $C22E  ; (not seen executing)
	lda $681B                   ; $C231  ; (not seen executing)
	beq loc_C24D                ; $C234  ; (not seen executing)
	lda $681C                   ; $C236  ; (not seen executing)
	cmp #$00                    ; $C239  ; (not seen executing)
	bne loc_C24D                ; $C23B  ; (not seen executing)
	inc $681C                   ; $C23D  ; (not seen executing)
	lda #$00                    ; $C240  ; (not seen executing)
	sta $30                     ; $C242  ; (not seen executing)
	sta $680C                   ; $C244  ; (not seen executing)
	sta $680D                   ; $C247  ; (not seen executing)
	jmp loc_C192                ; $C24A  ; (not seen executing)
loc_C24D:
	lda #$00                    ; $C24D  ; (not seen executing)
	sta PPUCTRL                 ; $C24F  ; (not seen executing)
	jmp loc_F6E9                ; $C252  ; (not seen executing)
	.byte $60, $40, $74, $C6, $C5, $08, $85, $1A, $C5, $09, $85, $1B, $2C, $AA, $C0; $C255 unread

sub_C264:
	jsr sub_C674                ; $C264
	lda $08                     ; $C267
	sta $1A                     ; $C269
	lda $09                     ; $C26B
	sta $1B                     ; $C26D
	jmp loc_C0AA                ; $C26F

sub_C272:
	lda $06                     ; $C272
	sta $16                     ; $C274
	lda $07                     ; $C276
	sta $17                     ; $C278
	jsr sub_C674                ; $C27A
	jsr sub_FA39                ; $C27D
	rts                         ; $C280

ReadStageMapHeader:
	jsr sub_C674                ; $C281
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

sub_C29D:
	jsr sub_C3C9                ; $C29D
	lda #$0F                    ; $C2A0
	sta $040A                   ; $C2A2
loc_C2A5:
	jsr sub_C607                ; $C2A5
	jsr sub_C5AE                ; $C2A8
	jsr sub_C2DE                ; $C2AB
	jsr sub_C309                ; $C2AE
	jsr sub_C7E0                ; $C2B1
	jsr sub_C49A                ; $C2B4
	jsr sub_C4B6                ; $C2B7
	dec $040A                   ; $C2BA
	beq loc_C2D3                ; $C2BD
	lda $0402                   ; $C2BF
	clc                         ; $C2C2
	adc #$10                    ; $C2C3
	sta $0402                   ; $C2C5
	lda $0403                   ; $C2C8
	adc #$00                    ; $C2CB
	sta $0403                   ; $C2CD
	jmp loc_C2A5                ; $C2D0
loc_C2D3:
	lda $62                     ; $C2D3
	and #$F0                    ; $C2D5
	sta $041A                   ; $C2D7
	sta $041B                   ; $C2DA
	rts                         ; $C2DD

sub_C2DE:
	lda #$00                    ; $C2DE
	sta $71                     ; $C2E0
	sta $75                     ; $C2E2
	lda $0407                   ; $C2E4
	sta $70                     ; $C2E7
	lda $66                     ; $C2E9
	sta $74                     ; $C2EB
	jsr sub_FBF7                ; $C2ED
	lda $78                     ; $C2F0
	clc                         ; $C2F2
	adc $0401                   ; $C2F3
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

sub_C309:
	ldx #$00                    ; $C309
loc_C30B:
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
	sta $0430,x                 ; $C345
	iny                         ; $C348
	lda ($1E),y                 ; $C349
	sta $0440,x                 ; $C34B
	iny                         ; $C34E
	lda ($1E),y                 ; $C34F
	sta $0450,x                 ; $C351
	iny                         ; $C354
	lda ($1E),y                 ; $C355
	sta $0460,x                 ; $C357
	iny                         ; $C35A
	lda ($1E),y                 ; $C35B
	sta $042B                   ; $C35D
	txa                         ; $C360
	lsr a                       ; $C361
	tay                         ; $C362
	lda $042C                   ; $C363
	cmp #$F0                    ; $C366
	beq loc_C36D                ; $C368
	jmp loc_C3A1                ; $C36A
loc_C36D:
	txa                         ; $C36D
	and #$01                    ; $C36E
	beq loc_C375                ; $C370
	jmp loc_C391                ; $C372
loc_C375:
	lda $042B                   ; $C375
	and #$03                    ; $C378
	sta $042B                   ; $C37A
	lda $0470,y                 ; $C37D
	and #$0C                    ; $C380
loc_C382:
	ora $042B                   ; $C382
	sta $0470,y                 ; $C385
	inx                         ; $C388
	cpx #$10                    ; $C389
	beq loc_C390                ; $C38B
	jmp loc_C30B                ; $C38D
loc_C390:
	rts                         ; $C390
loc_C391:
	lda $042B                   ; $C391
	and #$0C                    ; $C394
	sta $042B                   ; $C396
	lda $0470,y                 ; $C399
	and #$03                    ; $C39C
	jmp loc_C382                ; $C39E
loc_C3A1:
	txa                         ; $C3A1
	and #$01                    ; $C3A2
	beq loc_C3A9                ; $C3A4
	jmp loc_C3B9                ; $C3A6
loc_C3A9:
	lda $042B                   ; $C3A9
	and #$30                    ; $C3AC
	sta $042B                   ; $C3AE
	lda $0470,y                 ; $C3B1
	and #$C0                    ; $C3B4
	jmp loc_C382                ; $C3B6
loc_C3B9:
	lda $042B                   ; $C3B9
	and #$C0                    ; $C3BC
	sta $042B                   ; $C3BE
	lda $0470,y                 ; $C3C1
	and #$30                    ; $C3C4
	jmp loc_C382                ; $C3C6

sub_C3C9:
	lda $60                     ; $C3C9
	sta $0400                   ; $C3CB
	lda $61                     ; $C3CE
	sta $0401                   ; $C3D0
	lda $62                     ; $C3D3
	sta $0402                   ; $C3D5
	lda $63                     ; $C3D8
	sta $0403                   ; $C3DA
	rts                         ; $C3DD
loc_C3DE:
	lda #$00                    ; $C3DE  ; (not seen executing)
	sta $0424                   ; $C3E0  ; (not seen executing)
	rts                         ; $C3E3  ; (not seen executing)

sub_C3E4:
	jsr sub_C674                ; $C3E4
	lda $0423                   ; $C3E7
	and #$7F                    ; $C3EA
	ora $0422                   ; $C3EC
	beq loc_C3DE                ; $C3EF
	jsr sub_C416                ; $C3F1
	lda $0422                   ; $C3F4
	sec                         ; $C3F7
	sbc $0424                   ; $C3F8
	sta $0422                   ; $C3FB
	lda $0423                   ; $C3FE
	sbc #$00                    ; $C401
	sta $0423                   ; $C403
	jsr sub_C40A                ; $C406
	rts                         ; $C409

sub_C40A:
	lda $041A                   ; $C40A
	cmp $041B                   ; $C40D
	beq loc_C415                ; $C410
	jsr sub_C44F                ; $C412
loc_C415:
	rts                         ; $C415

sub_C416:
	lda $0423                   ; $C416
	bmi loc_C41F                ; $C419
	jsr sub_C423                ; $C41B  ; (not seen executing)
	rts                         ; $C41E  ; (not seen executing)
loc_C41F:
	jsr sub_C439                ; $C41F
	rts                         ; $C422

sub_C423:
	lda $62                     ; $C423  ; (not seen executing)
	clc                         ; $C425  ; (not seen executing)
	adc $0424                   ; $C426  ; (not seen executing)
	sta $62                     ; $C429  ; (not seen executing)
	lda $63                     ; $C42B  ; (not seen executing)
	adc #$00                    ; $C42D  ; (not seen executing)
	sta $63                     ; $C42F  ; (not seen executing)
	lda $62                     ; $C431  ; (not seen executing)
	and #$F0                    ; $C433  ; (not seen executing)
	sta $041A                   ; $C435  ; (not seen executing)
	rts                         ; $C438  ; (not seen executing)

sub_C439:
	lda $62                     ; $C439
	sec                         ; $C43B
	sbc $0424                   ; $C43C
	sta $62                     ; $C43F
	lda $63                     ; $C441
	sbc #$00                    ; $C443
	sta $63                     ; $C445
	lda $62                     ; $C447
	and #$F0                    ; $C449
	sta $041A                   ; $C44B
	rts                         ; $C44E

sub_C44F:
	lda $041A                   ; $C44F
	sta $041B                   ; $C452
	lda $0423                   ; $C455
	bpl loc_C45E                ; $C458
	jsr sub_C474                ; $C45A
	rts                         ; $C45D
loc_C45E:
	jsr sub_C462                ; $C45E  ; (not seen executing)
	rts                         ; $C461  ; (not seen executing)

sub_C462:
	lda $62                     ; $C462  ; (not seen executing)
	clc                         ; $C464  ; (not seen executing)
	adc #$F0                    ; $C465  ; (not seen executing)
	sta $0402                   ; $C467  ; (not seen executing)
	lda $63                     ; $C46A  ; (not seen executing)
	adc #$00                    ; $C46C  ; (not seen executing)
	sta $0403                   ; $C46E  ; (not seen executing)
	jmp loc_C47E                ; $C471  ; (not seen executing)

sub_C474:
	lda $62                     ; $C474
	sta $0402                   ; $C476
	lda $63                     ; $C479
	sta $0403                   ; $C47B
loc_C47E:
	lda $60                     ; $C47E
	sta $0400                   ; $C480
	lda $61                     ; $C483
	sta $0401                   ; $C485
	jsr sub_C607                ; $C488
	jsr sub_C5AE                ; $C48B
	jsr sub_C2DE                ; $C48E
	jsr sub_C309                ; $C491
	lda #$01                    ; $C494
	sta $0425                   ; $C496
	rts                         ; $C499

sub_C49A:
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

sub_C4B6:
	ldx $042A                   ; $C4B6
	stx PPUADDR                 ; $C4B9
	ldy $0429                   ; $C4BC
	sty PPUADDR                 ; $C4BF
	lda PPUDATA                 ; $C4C2
	lda PPUDATA                 ; $C4C5
	and $042C                   ; $C4C8
	ora $0470                   ; $C4CB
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
loc_C560:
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
loc_C59C:
	rts                         ; $C59C

sub_C59D:
	lda $0425                   ; $C59D
	beq loc_C59C                ; $C5A0
	lda #$00                    ; $C5A2
	sta $0425                   ; $C5A4
	jsr sub_C49A                ; $C5A7
	jsr sub_C4B6                ; $C5AA
	rts                         ; $C5AD

sub_C5AE:
	jsr sub_C5D3                ; $C5AE
	jsr sub_C5E9                ; $C5B1
	rts                         ; $C5B4
dat_C5B5:
	.byte $00                                                     ; $C5B5 read
dat_C5B6:
	.byte $20, $40, $20, $80, $20, $C0, $20, $00, $21, $40, $21, $80, $21, $C0, $21, $00; $C5B6 read
	.byte $22, $40, $22, $80, $22, $C0, $22, $00, $23, $40, $23, $80, $23; $C5C6 read

sub_C5D3:
	lda $0406                   ; $C5D3
	lsr a                       ; $C5D6
	lsr a                       ; $C5D7
	lsr a                       ; $C5D8
	lsr a                       ; $C5D9
	asl a                       ; $C5DA
	tax                         ; $C5DB
	lda dat_C5B5,x              ; $C5DC
	sta $0427                   ; $C5DF
	lda dat_C5B6,x              ; $C5E2
	sta $0428                   ; $C5E5
	rts                         ; $C5E8

sub_C5E9:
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

sub_C600:
	jsr sub_C65F                ; $C600
	jsr sub_C639                ; $C603
	rts                         ; $C606

sub_C607:
	lda $0402                   ; $C607
	sta $70                     ; $C60A
	lda $0403                   ; $C60C
	sta $71                     ; $C60F
	lda #$F0                    ; $C611
	sta $74                     ; $C613
	lda #$00                    ; $C615
	sta $75                     ; $C617
	jsr sub_FBB7                ; $C619
	lda $78                     ; $C61C
	sta $0406                   ; $C61E
	lda $70                     ; $C621
	sta $0407                   ; $C623
	lda $0406                   ; $C626
	and #$10                    ; $C629
	beq loc_C633                ; $C62B
	lda #$0F                    ; $C62D
	sta $042C                   ; $C62F
	rts                         ; $C632
loc_C633:
	lda #$F0                    ; $C633
	sta $042C                   ; $C635
	rts                         ; $C638

sub_C639:
	lda $62                     ; $C639
	sta $70                     ; $C63B
	lda $63                     ; $C63D
	sta $71                     ; $C63F
	lda #$F0                    ; $C641
	sta $74                     ; $C643
	lda #$00                    ; $C645
	sta $75                     ; $C647
	jsr sub_FBB7                ; $C649
	lda $78                     ; $C64C
	sta $0B                     ; $C64E
	lda $62                     ; $C650
	and #$F0                    ; $C652
	sta $041A                   ; $C654
	rts                         ; $C657
loc_C658:
	lda $0A                     ; $C658
	and #$FE                    ; $C65A
	sta $0A                     ; $C65C
	rts                         ; $C65E

sub_C65F:
	lda $61                     ; $C65F
	and #$01                    ; $C661
	beq loc_C658                ; $C663
	lda $0A                     ; $C665  ; (not seen executing)
	ora #$01                    ; $C667  ; (not seen executing)
	sta $0A                     ; $C669  ; (not seen executing)
	rts                         ; $C66B  ; (not seen executing)

sub_C66C:
	lda #$3C                    ; $C66C
	sta $40                     ; $C66E
	sta VT_PRG0                 ; $C670
	rts                         ; $C673

sub_C674:
	lda $33                     ; $C674
	sta $40                     ; $C676
	sta VT_PRG0                 ; $C678
	rts                         ; $C67B
	.byte $40, $83, $C6, $40, $69, $C9, $60, $60                  ; $C67C unread
loc_C684:
	rts                         ; $C684

sub_C685:
	ldx $681C                   ; $C685
	lda $6F12,x                 ; $C688
	and #$10                    ; $C68B
	beq loc_C684                ; $C68D
	lda $32                     ; $C68F  ; (not seen executing)
	eor #$01                    ; $C691  ; (not seen executing)
	sta $32                     ; $C693  ; (not seen executing)
	lda $32                     ; $C695  ; (not seen executing)
	beq loc_C69A                ; $C697  ; (not seen executing)
	rts                         ; $C699  ; (not seen executing)
loc_C69A:
	lda $6823                   ; $C69A  ; (not seen executing)
	sta $0424                   ; $C69D  ; (not seen executing)
	rts                         ; $C6A0  ; (not seen executing)

sub_C6A1:
	lda $32                     ; $C6A1
	beq loc_C6AE                ; $C6A3
	lda #$00                    ; $C6A5  ; (not seen executing)
	sta $0424                   ; $C6A7  ; (not seen executing)
	jsr sub_C759                ; $C6AA  ; (not seen executing)
	rts                         ; $C6AD  ; (not seen executing)
loc_C6AE:
	rts                         ; $C6AE

sub_C6AF:
	lda $6816                   ; $C6AF
	bne sub_C6AF                ; $C6B2
	rts                         ; $C6B4

sub_C6B5:
	lda $681A                   ; $C6B5
	bne loc_C6BB                ; $C6B8
	rts                         ; $C6BA
loc_C6BB:
	lda $681A                   ; $C6BB  ; (not seen executing)
	sec                         ; $C6BE  ; (not seen executing)
	sbc #$01                    ; $C6BF  ; (not seen executing)
	asl a                       ; $C6C1  ; (not seen executing)
	tay                         ; $C6C2  ; (not seen executing)
	lda dat_C6D0,y              ; $C6C3  ; (not seen executing)
	sta $27                     ; $C6C6  ; (not seen executing)
	lda dat_C6D0+1,y            ; $C6C8  ; (not seen executing)
	sta $28                     ; $C6CB  ; (not seen executing)
	jmp ($0027)                 ; $C6CD  ; (not seen executing)
dat_C6D0:
	.word loc_C6D6, loc_C6F2, loc_C706
loc_C6D6:
	lda $7E01                   ; $C6D6  ; (not seen executing)
	sta $0311                   ; $C6D9  ; (not seen executing)
	lda $7E11                   ; $C6DC  ; (not seen executing)
	sta $0391                   ; $C6DF  ; (not seen executing)
	lda $7E02                   ; $C6E2  ; (not seen executing)
	sta $0312                   ; $C6E5  ; (not seen executing)
	lda $7E12                   ; $C6E8  ; (not seen executing)
	sta $0392                   ; $C6EB  ; (not seen executing)
	dec $681A                   ; $C6EE  ; (not seen executing)
	rts                         ; $C6F1  ; (not seen executing)
loc_C6F2:
	lda #$30                    ; $C6F2  ; (not seen executing)
	sta $0311                   ; $C6F4  ; (not seen executing)
	sta $0312                   ; $C6F7  ; (not seen executing)
	lda #$00                    ; $C6FA  ; (not seen executing)
	sta $0391                   ; $C6FC  ; (not seen executing)
	sta $0392                   ; $C6FF  ; (not seen executing)
	dec $681A                   ; $C702  ; (not seen executing)
	rts                         ; $C705  ; (not seen executing)
loc_C706:
	lda #$16                    ; $C706  ; (not seen executing)
	sta $0311                   ; $C708  ; (not seen executing)
	sta $0312                   ; $C70B  ; (not seen executing)
	lda #$00                    ; $C70E  ; (not seen executing)
	sta $0391                   ; $C710  ; (not seen executing)
	sta $0392                   ; $C713  ; (not seen executing)
	dec $681A                   ; $C716  ; (not seen executing)
	rts                         ; $C719  ; (not seen executing)

sub_C71A:
	lda #$04                    ; $C71A
	sta lives                   ; $C71C
	rts                         ; $C71F

sub_C720:
	lda #$04                    ; $C720  ; (not seen executing)
	sta lives                   ; $C722  ; (not seen executing)
	sta lives+1                 ; $C725  ; (not seen executing)
	rts                         ; $C728  ; (not seen executing)

sub_C729:
	lda $681B                   ; $C729
	bne loc_C738                ; $C72C
	jsr sub_C71A                ; $C72E
	jsr sub_EA32                ; $C731
	jsr sub_EA04                ; $C734
	rts                         ; $C737
loc_C738:
	jsr sub_C720                ; $C738  ; (not seen executing)
	jsr sub_EA32                ; $C73B  ; (not seen executing)
	jsr sub_EA6B                ; $C73E  ; (not seen executing)
	jsr sub_EA04                ; $C741  ; (not seen executing)
	jsr sub_EA1B                ; $C744  ; (not seen executing)
	rts                         ; $C747  ; (not seen executing)

sub_C748:
	jsr sub_C729                ; $C748
	lda #$00                    ; $C74B
	sta $680C                   ; $C74D
	sta $680D                   ; $C750
	sta $30                     ; $C753
	sta $0424                   ; $C755
	rts                         ; $C758

sub_C759:
	ldx #$0A                    ; $C759  ; (not seen executing)
	lda #$60                    ; $C75B  ; (not seen executing)
	sta $25                     ; $C75D  ; (not seen executing)
	lda #$6C                    ; $C75F  ; (not seen executing)
	sta $26                     ; $C761  ; (not seen executing)
	lda #$69                    ; $C763  ; (not seen executing)
	jsr sub_C7AA                ; $C765  ; (not seen executing)
	lda #$60                    ; $C768  ; (not seen executing)
	sta $25                     ; $C76A  ; (not seen executing)
	lda #$74                    ; $C76C  ; (not seen executing)
	sta $26                     ; $C76E  ; (not seen executing)
	lda #$6B                    ; $C770  ; (not seen executing)
	jsr sub_C7AA                ; $C772  ; (not seen executing)
	lda #$60                    ; $C775  ; (not seen executing)
	sta $25                     ; $C777  ; (not seen executing)
	lda #$7C                    ; $C779  ; (not seen executing)
	sta $26                     ; $C77B  ; (not seen executing)
	lda #$6D                    ; $C77D  ; (not seen executing)
	jsr sub_C7AA                ; $C77F  ; (not seen executing)
	lda #$60                    ; $C782  ; (not seen executing)
	sta $25                     ; $C784  ; (not seen executing)
	lda #$84                    ; $C786  ; (not seen executing)
	sta $26                     ; $C788  ; (not seen executing)
	lda #$6F                    ; $C78A  ; (not seen executing)
	jsr sub_C7AA                ; $C78C  ; (not seen executing)
	lda #$60                    ; $C78F  ; (not seen executing)
	sta $25                     ; $C791  ; (not seen executing)
	lda #$8C                    ; $C793  ; (not seen executing)
	sta $26                     ; $C795  ; (not seen executing)
	lda #$71                    ; $C797  ; (not seen executing)
	jsr sub_C7AA                ; $C799  ; (not seen executing)
	lda #$60                    ; $C79C  ; (not seen executing)
	sta $25                     ; $C79E  ; (not seen executing)
	lda #$94                    ; $C7A0  ; (not seen executing)
	sta $26                     ; $C7A2  ; (not seen executing)
	lda #$73                    ; $C7A4  ; (not seen executing)
	jsr sub_C7AA                ; $C7A6  ; (not seen executing)
	rts                         ; $C7A9  ; (not seen executing)

sub_C7AA:
	ldy $55                     ; $C7AA  ; (not seen executing)
	cpy #$40                    ; $C7AC  ; (not seen executing)
	bcc loc_C7B1                ; $C7AE  ; (not seen executing)
	rts                         ; $C7B0  ; (not seen executing)
loc_C7B1:
	pha                         ; $C7B1  ; (not seen executing)
	txa                         ; $C7B2  ; (not seen executing)
	pha                         ; $C7B3  ; (not seen executing)
	ldx $5E                     ; $C7B4  ; (not seen executing)
	pla                         ; $C7B6  ; (not seen executing)
	sta $0202,x                 ; $C7B7  ; (not seen executing)
	pla                         ; $C7BA  ; (not seen executing)
	sta $0201,x                 ; $C7BB  ; (not seen executing)
	lda $25                     ; $C7BE  ; (not seen executing)
	sta $0200,x                 ; $C7C0  ; (not seen executing)
	lda $26                     ; $C7C3  ; (not seen executing)
	sta $0203,x                 ; $C7C5  ; (not seen executing)
	clc                         ; $C7C8  ; (not seen executing)
	adc #$08                    ; $C7C9  ; (not seen executing)
	sta $26                     ; $C7CB  ; (not seen executing)
	lda $0202,x                 ; $C7CD  ; (not seen executing)
	tax                         ; $C7D0  ; (not seen executing)
	lda $5E                     ; $C7D1  ; (not seen executing)
	clc                         ; $C7D3  ; (not seen executing)
	adc #$C4                    ; $C7D4  ; (not seen executing)
	sta $5E                     ; $C7D6  ; (not seen executing)
	lda $55                     ; $C7D8  ; (not seen executing)
	clc                         ; $C7DA  ; (not seen executing)
	adc #$01                    ; $C7DB  ; (not seen executing)
	sta $55                     ; $C7DD  ; (not seen executing)
	rts                         ; $C7DF  ; (not seen executing)

sub_C7E0:
	lda $0430                   ; $C7E0
	sta $0100                   ; $C7E3
	lda $0440                   ; $C7E6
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
	lda $0450                   ; $C8A0
	sta $0120                   ; $C8A3
	lda $0460                   ; $C8A6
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
loc_C930:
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

sub_C963:
	jmp ($0025)                 ; $C963
	.byte $6C, $12, $00, $C5, $0A, $09, $A0, $8D, $00, $20, $85, $0A, $60; $C966 unread

sub_C973:
	jsr sub_C66C                ; $C973
	jsr sub_C97D                ; $C976
	jsr sub_CA2F                ; $C979
	rts                         ; $C97C

sub_C97D:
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

sub_C9BB:
	jsr sub_C674                ; $C9BB
	jsr ReadStageMapHeader      ; $C9BE
	jsr sub_CAAF                ; $C9C1
	jsr sub_C264                ; $C9C4
	jsr sub_C29D                ; $C9C7
	jsr sub_C272                ; $C9CA
	lda #$04                    ; $C9CD
	sta $0C                     ; $C9CF
	rts                         ; $C9D1
	.byte $C9, $01, $8D, $24, $04, $8D, $20, $04, $C9, $00, $8D, $21, $04, $60, $C9, $01; $C9D2 unread
	.byte $8D, $24, $04, $8D, $20, $04, $C9, $80, $8D, $21, $04, $60, $C9, $01, $8D, $24; $C9E2 unread
	.byte $04, $8D, $22, $04, $C9, $80, $8D, $23, $04, $60, $C9, $04, $8D, $24, $04, $8D; $C9F2 unread
	.byte $22, $04, $C9, $00, $8D, $23, $04, $60, $60, $60, $60, $60, $60, $60, $60; $CA02 unread
loc_CA11:
	rts                         ; $CA11
	.byte $40, $90, $CB, $60                                      ; $CA12 unread

sub_CA16:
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

sub_CA2F:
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
	sta $6800                   ; $CA64
	lda #$80                    ; $CA67
	sta $6802                   ; $CA69
	lda #$B0                    ; $CA6C
	sta $6804                   ; $CA6E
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
	.byte $37, $F0                                                ; $CAA7 read
	.byte $CD, $F1, $60, $F3, $04, $F5                            ; $CAA9 unread

sub_CAAF:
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
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CB01 unread
	.byte $00, $00, $00, $00, $00, $00                            ; $CB11 read
	.byte $00, $00                                                ; $CB17 unread
	.byte $00, $00                                                ; $CB19 read
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CB1B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CB2B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CB3B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CB4B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CB5B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CB6B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CB7B unread
	.byte $00, $00                                                ; $CB8B unread
loc_CB8D:
	dec $89                     ; $CB8D  ; (not seen executing)
loc_CB8F:
	rts                         ; $CB8F

ScriptTick:  ; stage script: runs one command when the wait counter expires
	lda $86                     ; $CB90
	beq loc_CB8F                ; $CB92
	lda $32                     ; $CB94
	bne loc_CB8F                ; $CB96
	inc $87                     ; $CB98
	lda $87                     ; $CB9A
	and $680B                   ; $CB9C
	bne loc_CB8F                ; $CB9F
	lda $89                     ; $CBA1
	bne loc_CB8D                ; $CBA3

ScriptStep:  ; fetch opcode at ($84), dispatch through ScriptOpTable
	ldy #$00                    ; $CBA5
	lda ($84),y                 ; $CBA7
	iny                         ; $CBA9
	asl a                       ; $CBAA
	tax                         ; $CBAB
	lda dat_CBB9,x              ; $CBAC
	sta $25                     ; $CBAF
	lda dat_CBB9+1,x            ; $CBB1
	sta $26                     ; $CBB4
	jmp ($0025)                 ; $CBB6
dat_CBB9:
	.word loc_CC2A, loc_CC35, loc_CC40, loc_CC4B, loc_CC56, loc_CC61, loc_CC6C, loc_CC77
	.word loc_CC82, loc_CC8D, loc_CC98, loc_CCA3, loc_CCAE, loc_CCB9, loc_CD1A, loc_CD32
	.word loc_CD4A, loc_CD62, loc_CC35, loc_CC40, loc_CC56, loc_CC61, loc_CC2A, loc_CC2A
	.word loc_CC2A, loc_CC2A, loc_CC2A, loc_CC2A, loc_CC2A, loc_CC2A, loc_CC2A, loc_CC2A
	.word loc_D112, loc_D11D, loc_D127, loc_D130, loc_D152, loc_CDFA, loc_CE69, loc_CE81
	.word loc_CE86, loc_CE92, loc_CE98, loc_CEA6, loc_D153, loc_D179, loc_D195, loc_D147
	.word loc_D13D, dat_CC1D
dat_CC1D:
	.word loc_E618, loc_C930
	.byte $01, $85, $31, $C9, $00, $8D, $25, $68, $60             ; $CC21 unread
loc_CC2A:
	lda #$D2                    ; $CC2A  ; (not seen executing)
	sta $2E                     ; $CC2C  ; (not seen executing)
	lda #$9D                    ; $CC2E  ; (not seen executing)
	sta $2D                     ; $CC30  ; (not seen executing)
	jmp loc_CECB                ; $CC32  ; (not seen executing)
loc_CC35:
	lda #$D2                    ; $CC35  ; (not seen executing)
	sta $2E                     ; $CC37  ; (not seen executing)
	lda #$8E                    ; $CC39  ; (not seen executing)
	sta $2D                     ; $CC3B  ; (not seen executing)
	jmp loc_CECB                ; $CC3D  ; (not seen executing)
loc_CC40:
	lda #$D2                    ; $CC40  ; (not seen executing)
	sta $2E                     ; $CC42  ; (not seen executing)
	lda #$AC                    ; $CC44  ; (not seen executing)
	sta $2D                     ; $CC46  ; (not seen executing)
	jmp loc_CECB                ; $CC48  ; (not seen executing)
loc_CC4B:
	lda #$D2                    ; $CC4B
	sta $2E                     ; $CC4D
	lda #$BB                    ; $CC4F
	sta $2D                     ; $CC51
	jmp loc_CECB                ; $CC53
loc_CC56:
	lda #$D2                    ; $CC56  ; (not seen executing)
	sta $2E                     ; $CC58  ; (not seen executing)
	lda #$CA                    ; $CC5A  ; (not seen executing)
	sta $2D                     ; $CC5C  ; (not seen executing)
	jmp loc_CECB                ; $CC5E  ; (not seen executing)
loc_CC61:
	lda #$D2                    ; $CC61  ; (not seen executing)
	sta $2E                     ; $CC63  ; (not seen executing)
	lda #$D9                    ; $CC65  ; (not seen executing)
	sta $2D                     ; $CC67  ; (not seen executing)
	jmp loc_CECB                ; $CC69  ; (not seen executing)
loc_CC6C:
	lda #$D2                    ; $CC6C  ; (not seen executing)
	sta $2E                     ; $CC6E  ; (not seen executing)
	lda #$E8                    ; $CC70  ; (not seen executing)
	sta $2D                     ; $CC72  ; (not seen executing)
	jmp loc_CECB                ; $CC74  ; (not seen executing)
loc_CC77:
	lda #$D2                    ; $CC77  ; (not seen executing)
	sta $2E                     ; $CC79  ; (not seen executing)
	lda #$F7                    ; $CC7B  ; (not seen executing)
	sta $2D                     ; $CC7D  ; (not seen executing)
	jmp loc_CECB                ; $CC7F  ; (not seen executing)
loc_CC82:
	lda #$D3                    ; $CC82  ; (not seen executing)
	sta $2E                     ; $CC84  ; (not seen executing)
	lda #$06                    ; $CC86  ; (not seen executing)
	sta $2D                     ; $CC88  ; (not seen executing)
	jmp loc_CECB                ; $CC8A  ; (not seen executing)
loc_CC8D:
	lda #$D3                    ; $CC8D  ; (not seen executing)
	sta $2E                     ; $CC8F  ; (not seen executing)
	lda #$15                    ; $CC91  ; (not seen executing)
	sta $2D                     ; $CC93  ; (not seen executing)
	jmp loc_CECB                ; $CC95  ; (not seen executing)
loc_CC98:
	lda #$D3                    ; $CC98  ; (not seen executing)
	sta $2E                     ; $CC9A  ; (not seen executing)
	lda #$24                    ; $CC9C  ; (not seen executing)
	sta $2D                     ; $CC9E  ; (not seen executing)
	jmp loc_CECB                ; $CCA0  ; (not seen executing)
loc_CCA3:
	lda #$D3                    ; $CCA3  ; (not seen executing)
	sta $2E                     ; $CCA5  ; (not seen executing)
	lda #$33                    ; $CCA7  ; (not seen executing)
	sta $2D                     ; $CCA9  ; (not seen executing)
	jmp loc_CECB                ; $CCAB  ; (not seen executing)
loc_CCAE:
	lda #$D3                    ; $CCAE  ; (not seen executing)
	sta $2E                     ; $CCB0  ; (not seen executing)
	lda #$42                    ; $CCB2  ; (not seen executing)
	sta $2D                     ; $CCB4  ; (not seen executing)
	jmp loc_CECB                ; $CCB6  ; (not seen executing)
loc_CCB9:
	lda #$D3                    ; $CCB9  ; (not seen executing)
	sta $2E                     ; $CCBB  ; (not seen executing)
	lda #$51                    ; $CCBD  ; (not seen executing)
	sta $2D                     ; $CCBF  ; (not seen executing)
	jsr sub_CDB9                ; $CCC1  ; (not seen executing)
	lda #$04                    ; $CCC4  ; (not seen executing)
	sta $0570,x                 ; $CCC6  ; (not seen executing)
	lda #$80                    ; $CCC9  ; (not seen executing)
	sta $05B0,x                 ; $CCCB  ; (not seen executing)
	lda #$20                    ; $CCCE  ; (not seen executing)
	sta $0630,x                 ; $CCD0  ; (not seen executing)
	lda #$01                    ; $CCD3  ; (not seen executing)
	sta $2F                     ; $CCD5  ; (not seen executing)
	ldx #$1E                    ; $CCD7  ; (not seen executing)
	jsr sub_CF0C                ; $CCD9  ; (not seen executing)
	lda #$68                    ; $CCDC  ; (not seen executing)
	sta $05B0,x                 ; $CCDE  ; (not seen executing)
	lda #$38                    ; $CCE1  ; (not seen executing)
	sta $0630,x                 ; $CCE3  ; (not seen executing)
	lda #$00                    ; $CCE6  ; (not seen executing)
	sta $0570,x                 ; $CCE8  ; (not seen executing)
	lda #$00                    ; $CCEB  ; (not seen executing)
	sta $06B0,x                 ; $CCED  ; (not seen executing)
	lda #$00                    ; $CCF0  ; (not seen executing)
	sta $06F0,x                 ; $CCF2  ; (not seen executing)
	lda #$01                    ; $CCF5  ; (not seen executing)
	sta $2F                     ; $CCF7  ; (not seen executing)
	ldx #$1D                    ; $CCF9  ; (not seen executing)
	jsr sub_CF0C                ; $CCFB  ; (not seen executing)
	lda #$02                    ; $CCFE  ; (not seen executing)
	sta $0570,x                 ; $CD00  ; (not seen executing)
	lda #$98                    ; $CD03  ; (not seen executing)
	sta $05B0,x                 ; $CD05  ; (not seen executing)
	lda #$38                    ; $CD08  ; (not seen executing)
	sta $0630,x                 ; $CD0A  ; (not seen executing)
	lda #$00                    ; $CD0D  ; (not seen executing)
	sta $06B0,x                 ; $CD0F  ; (not seen executing)
	lda #$00                    ; $CD12  ; (not seen executing)
	sta $06F0,x                 ; $CD14  ; (not seen executing)
	jmp loc_D195                ; $CD17  ; (not seen executing)
loc_CD1A:
	lda #$D3                    ; $CD1A  ; (not seen executing)
	sta $2E                     ; $CD1C  ; (not seen executing)
	lda #$66                    ; $CD1E  ; (not seen executing)
	sta $2D                     ; $CD20  ; (not seen executing)
	jsr sub_CDB9                ; $CD22  ; (not seen executing)
	lda #$80                    ; $CD25  ; (not seen executing)
	sta $05B0,x                 ; $CD27  ; (not seen executing)
	lda #$20                    ; $CD2A  ; (not seen executing)
	sta $0630,x                 ; $CD2C  ; (not seen executing)
	jmp loc_D195                ; $CD2F  ; (not seen executing)
loc_CD32:
	lda #$D3                    ; $CD32  ; (not seen executing)
	sta $2E                     ; $CD34  ; (not seen executing)
	lda #$7B                    ; $CD36  ; (not seen executing)
	sta $2D                     ; $CD38  ; (not seen executing)
	jsr sub_CDB9                ; $CD3A  ; (not seen executing)
	lda #$80                    ; $CD3D  ; (not seen executing)
	sta $05B0,x                 ; $CD3F  ; (not seen executing)
	lda #$20                    ; $CD42  ; (not seen executing)
	sta $0630,x                 ; $CD44  ; (not seen executing)
	jmp loc_D195                ; $CD47  ; (not seen executing)
loc_CD4A:
	lda #$D3                    ; $CD4A  ; (not seen executing)
	sta $2E                     ; $CD4C  ; (not seen executing)
	lda #$90                    ; $CD4E  ; (not seen executing)
	sta $2D                     ; $CD50  ; (not seen executing)
	jsr sub_CDB9                ; $CD52  ; (not seen executing)
	lda #$80                    ; $CD55  ; (not seen executing)
	sta $05B0,x                 ; $CD57  ; (not seen executing)
	lda #$20                    ; $CD5A  ; (not seen executing)
	sta $0630,x                 ; $CD5C  ; (not seen executing)
	jmp loc_D195                ; $CD5F  ; (not seen executing)
loc_CD62:
	lda #$A5                    ; $CD62
	sta $2D                     ; $CD64
	lda #$D3                    ; $CD66
	sta $2E                     ; $CD68
	jsr sub_CFDF                ; $CD6A
	bcc loc_CD72                ; $CD6D
	jmp loc_CD9A                ; $CD6F  ; (not seen executing)
loc_CD72:
	ldy #$01                    ; $CD72
	lda ($84),y                 ; $CD74
	sta $25                     ; $CD76
	pha                         ; $CD78
	jsr sub_D104                ; $CD79
	bpl loc_CD82                ; $CD7C
	pla                         ; $CD7E  ; (not seen executing)
	jmp loc_CD9A                ; $CD7F  ; (not seen executing)
loc_CD82:
	ldy #$07                    ; $CD82
	jsr sub_CF12                ; $CD84
	pla                         ; $CD87
	bpl loc_CD8D                ; $CD88
	jmp loc_CD9F                ; $CD8A
loc_CD8D:
	sta $0570,x                 ; $CD8D
	lda #$80                    ; $CD90
	sta $05B0,x                 ; $CD92
	lda #$80                    ; $CD95
	sta $0630,x                 ; $CD97
loc_CD9A:
	lda #$02                    ; $CD9A
	jmp loc_D18B                ; $CD9C
loc_CD9F:
	lda $681B                   ; $CD9F
	bne loc_CDB0                ; $CDA2
	lsr $B0,x                   ; $CDA4
	lda #$00                    ; $CDA6
	sta $6814                   ; $CDA8
	lda #$02                    ; $CDAB
	jmp loc_D18B                ; $CDAD
loc_CDB0:
	lda $681C                   ; $CDB0  ; (not seen executing)
	clc                         ; $CDB3  ; (not seen executing)
	adc #$04                    ; $CDB4  ; (not seen executing)
	jmp loc_CD8D                ; $CDB6  ; (not seen executing)

sub_CDB9:
	lda #$01                    ; $CDB9  ; (not seen executing)
	sta $6819                   ; $CDBB  ; (not seen executing)
	jsr sub_CDCB                ; $CDBE  ; (not seen executing)
	lda #$00                    ; $CDC1  ; (not seen executing)
	sta $2F                     ; $CDC3  ; (not seen executing)
	ldx #$1F                    ; $CDC5  ; (not seen executing)
	jsr sub_CF0C                ; $CDC7  ; (not seen executing)
	rts                         ; $CDCA  ; (not seen executing)

sub_CDCB:
	ldx #$01                    ; $CDCB  ; (not seen executing)
	ldy #$00                    ; $CDCD  ; (not seen executing)
loc_CDCF:
	lda ($2D),y                 ; $CDCF  ; (not seen executing)
	sta $0310,x                 ; $CDD1  ; (not seen executing)
	sta $7E00,x                 ; $CDD4  ; (not seen executing)
	iny                         ; $CDD7  ; (not seen executing)
	lda ($2D),y                 ; $CDD8  ; (not seen executing)
	sta $0390,x                 ; $CDDA  ; (not seen executing)
	sta $7E10,x                 ; $CDDD  ; (not seen executing)
	inx                         ; $CDE0  ; (not seen executing)
	iny                         ; $CDE1  ; (not seen executing)
	cpy #$06                    ; $CDE2  ; (not seen executing)
	bne loc_CDCF                ; $CDE4  ; (not seen executing)
	ldx #$05                    ; $CDE6  ; (not seen executing)
loc_CDE8:
	lda ($2D),y                 ; $CDE8  ; (not seen executing)
	sta $0310,x                 ; $CDEA  ; (not seen executing)
	iny                         ; $CDED  ; (not seen executing)
	lda ($2D),y                 ; $CDEE  ; (not seen executing)
	sta $0390,x                 ; $CDF0  ; (not seen executing)
	inx                         ; $CDF3  ; (not seen executing)
	iny                         ; $CDF4  ; (not seen executing)
	cpy #$0C                    ; $CDF5  ; (not seen executing)
	bne loc_CDE8                ; $CDF7  ; (not seen executing)
	rts                         ; $CDF9  ; (not seen executing)
loc_CDFA:
	ldx #$00                    ; $CDFA  ; (not seen executing)
	lda #$0F                    ; $CDFC  ; (not seen executing)
	sta $0300,x                 ; $CDFE  ; (not seen executing)
	sta $0301,x                 ; $CE01  ; (not seen executing)
	sta $0302,x                 ; $CE04  ; (not seen executing)
	sta $0303,x                 ; $CE07  ; (not seen executing)
	sta $0320,x                 ; $CE0A  ; (not seen executing)
	sta $0321,x                 ; $CE0D  ; (not seen executing)
	sta $0322,x                 ; $CE10  ; (not seen executing)
	sta $0323,x                 ; $CE13  ; (not seen executing)
	sta $0340,x                 ; $CE16  ; (not seen executing)
	sta $0341,x                 ; $CE19  ; (not seen executing)
	sta $0342,x                 ; $CE1C  ; (not seen executing)
	sta $0343,x                 ; $CE1F  ; (not seen executing)
	sta $0360,x                 ; $CE22  ; (not seen executing)
	sta $0361,x                 ; $CE25  ; (not seen executing)
	sta $0362,x                 ; $CE28  ; (not seen executing)
	sta $0363,x                 ; $CE2B  ; (not seen executing)
	lda #$00                    ; $CE2E  ; (not seen executing)
	sta $0380,x                 ; $CE30  ; (not seen executing)
	sta $0381,x                 ; $CE33  ; (not seen executing)
	sta $0382,x                 ; $CE36  ; (not seen executing)
	sta $0383,x                 ; $CE39  ; (not seen executing)
	sta $03A0,x                 ; $CE3C  ; (not seen executing)
	sta $03A1,x                 ; $CE3F  ; (not seen executing)
	sta $03A2,x                 ; $CE42  ; (not seen executing)
	sta $03A3,x                 ; $CE45  ; (not seen executing)
	sta $03C0,x                 ; $CE48  ; (not seen executing)
	sta $03C1,x                 ; $CE4B  ; (not seen executing)
	sta $03C2,x                 ; $CE4E  ; (not seen executing)
	sta $03C3,x                 ; $CE51  ; (not seen executing)
	sta $03E0,x                 ; $CE54  ; (not seen executing)
	sta $03E1,x                 ; $CE57  ; (not seen executing)
	sta $03E2,x                 ; $CE5A  ; (not seen executing)
	sta $03E3,x                 ; $CE5D  ; (not seen executing)
	lda $98                     ; $CE60  ; (not seen executing)
	ora #$60                    ; $CE62  ; (not seen executing)
	sta $98                     ; $CE64  ; (not seen executing)
	jmp loc_D195                ; $CE66  ; (not seen executing)
loc_CE69:
	lda ($84),y                 ; $CE69  ; (not seen executing)
	sta $30                     ; $CE6B  ; (not seen executing)
	jsr sub_C66C                ; $CE6D  ; (not seen executing)
	jsr sub_C97D                ; $CE70  ; (not seen executing)
	jsr ReadStageMapHeader      ; $CE73  ; (not seen executing)
	jsr sub_CAAF                ; $CE76  ; (not seen executing)
	jsr sub_C272                ; $CE79  ; (not seen executing)
	lda #$02                    ; $CE7C  ; (not seen executing)
	jmp loc_D18B                ; $CE7E  ; (not seen executing)
loc_CE81:
	lda #$02                    ; $CE81  ; (not seen executing)
	jmp loc_D18B                ; $CE83  ; (not seen executing)
loc_CE86:
	lda #$8A                    ; $CE86  ; (not seen executing)
	sta $98                     ; $CE88  ; (not seen executing)
	ldx #$40                    ; $CE8A  ; (not seen executing)
loc_CE8C:
	dex                         ; $CE8C  ; (not seen executing)
	bpl loc_CE8C                ; $CE8D  ; (not seen executing)
	jmp loc_D195                ; $CE8F  ; (not seen executing)
loc_CE92:
	jsr sub_D853                ; $CE92  ; (not seen executing)
	jmp loc_D195                ; $CE95  ; (not seen executing)
loc_CE98:
	lda $6818                   ; $CE98  ; (not seen executing)
	beq loc_CEA5                ; $CE9B  ; (not seen executing)
	lda #$00                    ; $CE9D  ; (not seen executing)
	sta $6818                   ; $CE9F  ; (not seen executing)
	jmp loc_D195                ; $CEA2  ; (not seen executing)
loc_CEA5:
	rts                         ; $CEA5  ; (not seen executing)
loc_CEA6:
	jmp loc_D195                ; $CEA6  ; (not seen executing)

sub_CEA9:
	ldy #$01                    ; $CEA9
	lda ($84),y                 ; $CEAB
	sta $25                     ; $CEAD
	iny                         ; $CEAF
	lda ($84),y                 ; $CEB0
	sta $26                     ; $CEB2
	lda #$0F                    ; $CEB4
	sta $D0                     ; $CEB6
loc_CEB8:
	lsr $26                     ; $CEB8
	ror $25                     ; $CEBA
	bcc loc_CEC6                ; $CEBC
	jsr sub_D104                ; $CEBE
	bmi loc_CECA                ; $CEC1
	jsr sub_CF54                ; $CEC3
loc_CEC6:
	dec $D0                     ; $CEC6
	bpl loc_CEB8                ; $CEC8
loc_CECA:
	rts                         ; $CECA
loc_CECB:
	jsr sub_CFDF                ; $CECB
	bcs loc_CED3                ; $CECE
	jsr sub_CEA9                ; $CED0
loc_CED3:
	lda #$03                    ; $CED3
	jmp loc_D18B                ; $CED5
	.byte $C0, $01, $D1, $84, $85, $27, $A8, $D1, $84, $85, $25, $A8, $D1, $84, $85, $26; $CED8 unread
	.byte $C9, $0F, $85, $D0, $26, $26, $66, $25, $90, $08, $40, $04, $D1, $50, $07, $40; $CEE8 unread
	.byte $54, $CF, $A6, $D0, $10, $EE, $60, $40, $DF, $CF, $90, $03, $40, $D8, $CE, $C9; $CEF8 unread
	.byte $04, $2C, $8B, $D1                                      ; $CF08 unread

sub_CF0C:
	ldy #$0D                    ; $CF0C  ; (not seen executing)
	jsr sub_CF12                ; $CF0E  ; (not seen executing)
	rts                         ; $CF11  ; (not seen executing)

sub_CF12:
	lda ($2D),y                 ; $CF12
	ora $2F                     ; $CF14
	sta $B0,x                   ; $CF16
	iny                         ; $CF18
	lda ($2D),y                 ; $CF19
	sta $0550,x                 ; $CF1B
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
	sta $0730,x                 ; $CF50
	rts                         ; $CF53

sub_CF54:
	ldy #$07                    ; $CF54
	jsr sub_CF12                ; $CF56
	ldy #$06                    ; $CF59
	lda ($2D),y                 ; $CF5B
	cmp #$FF                    ; $CF5D
	bne loc_CF62                ; $CF5F
	rts                         ; $CF61  ; (not seen executing)
loc_CF62:
	asl a                       ; $CF62
	tay                         ; $CF63
	lda dat_CF71,y              ; $CF64
	sta $2B                     ; $CF67
	lda dat_CF71+1,y            ; $CF69
	sta $2C                     ; $CF6C
	jmp ($002B)                 ; $CF6E
dat_CF71:
	.word loc_CF7E, loc_CF9A, loc_CFAB, loc_CFBC, loc_CFCD
	.byte $7D, $CF, $60                                           ; $CF7B unread
loc_CF7E:
	lda $D0                     ; $CF7E
	asl a                       ; $CF80
	asl a                       ; $CF81
	asl a                       ; $CF82
	asl a                       ; $CF83
	adc #$08                    ; $CF84
	sta $05B0,x                 ; $CF86
	lda $B0,x                   ; $CF89
	and #$40                    ; $CF8B
	beq loc_CF96                ; $CF8D
	lda $60                     ; $CF8F  ; (not seen executing)
	clc                         ; $CF91  ; (not seen executing)
	adc #$08                    ; $CF92  ; (not seen executing)
	and #$0F                    ; $CF94  ; (not seen executing)
loc_CF96:
	sta $0630,x                 ; $CF96
	rts                         ; $CF99
loc_CF9A:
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
loc_CFAB:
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
loc_CFBC:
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
loc_CFCD:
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
loc_CFDE:
	rts                         ; $CFDE  ; (not seen executing)

sub_CFDF:
	lda #$00                    ; $CFDF
	sta $2F                     ; $CFE1
	jsr sub_D039                ; $CFE3
	bcs loc_CFDE                ; $CFE6
	lda $2F                     ; $CFE8
	ora $34                     ; $CFEA
	sta $2F                     ; $CFEC
	clc                         ; $CFEE
	rts                         ; $CFEF
	.byte $DD, $00, $7C, $10, $02, $49, $0C, $AA, $C0, $01, $8C, $13, $68, $C0, $00, $8C; $CFF0 unread
	.byte $15, $68, $C0, $00, $D1, $2D, $85, $3D, $C9, $00, $85, $2F, $18, $60; $D000 unread
loc_D00E:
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

sub_D039:
	txa                         ; $D039
	pha                         ; $D03A
	ldx #$0C                    ; $D03B
	jsr sub_D0D1                ; $D03D
	pla                         ; $D040
	tax                         ; $D041
	bcc loc_D04A                ; $D042
	lda #$03                    ; $D044  ; (not seen executing)
	sta $34                     ; $D046  ; (not seen executing)
	clc                         ; $D048  ; (not seen executing)
	rts                         ; $D049  ; (not seen executing)
loc_D04A:
	txa                         ; $D04A
	pha                         ; $D04B
	ldx #$08                    ; $D04C
	jsr sub_D0D1                ; $D04E
	pla                         ; $D051
	tax                         ; $D052
	bcc loc_D05B                ; $D053
	lda #$02                    ; $D055  ; (not seen executing)
	sta $34                     ; $D057  ; (not seen executing)
	clc                         ; $D059  ; (not seen executing)
	rts                         ; $D05A  ; (not seen executing)
loc_D05B:
	txa                         ; $D05B
	pha                         ; $D05C
	ldx #$04                    ; $D05D
	jsr sub_D0D1                ; $D05F
	pla                         ; $D062
	tax                         ; $D063
	bcc loc_D069                ; $D064
	jmp loc_D00E                ; $D066
loc_D069:
	txa                         ; $D069
	pha                         ; $D06A
	ldx #$00                    ; $D06B
	jsr sub_D0D1                ; $D06D
	pla                         ; $D070
	tax                         ; $D071
	bcc loc_D077                ; $D072
	jmp loc_D084                ; $D074  ; (not seen executing)
loc_D077:
	jsr sub_D0AF                ; $D077
	lda $26                     ; $D07A
	beq loc_D00E                ; $D07C
	lda $25                     ; $D07E  ; (not seen executing)
	beq loc_D084                ; $D080  ; (not seen executing)
	sec                         ; $D082  ; (not seen executing)
	rts                         ; $D083  ; (not seen executing)
loc_D084:
	ldy #$00                    ; $D084  ; (not seen executing)
	lda ($2D),y                 ; $D086  ; (not seen executing)
	sta $0311                   ; $D088  ; (not seen executing)
	iny                         ; $D08B  ; (not seen executing)
	lda ($2D),y                 ; $D08C  ; (not seen executing)
	sta $0391                   ; $D08E  ; (not seen executing)
	iny                         ; $D091  ; (not seen executing)
	lda ($2D),y                 ; $D092  ; (not seen executing)
	sta $0312                   ; $D094  ; (not seen executing)
	iny                         ; $D097  ; (not seen executing)
	lda ($2D),y                 ; $D098  ; (not seen executing)
	sta $0392                   ; $D09A  ; (not seen executing)
	iny                         ; $D09D  ; (not seen executing)
	lda ($2D),y                 ; $D09E  ; (not seen executing)
	sta $0313                   ; $D0A0  ; (not seen executing)
	iny                         ; $D0A3  ; (not seen executing)
	lda ($2D),y                 ; $D0A4  ; (not seen executing)
	sta $0393                   ; $D0A6  ; (not seen executing)
	lda #$00                    ; $D0A9  ; (not seen executing)
	sta $34                     ; $D0AB  ; (not seen executing)
	clc                         ; $D0AD  ; (not seen executing)
	rts                         ; $D0AE  ; (not seen executing)

sub_D0AF:
	lda #$00                    ; $D0AF
	sta $25                     ; $D0B1
	sta $26                     ; $D0B3
	ldy #$1F                    ; $D0B5
loc_D0B7:
	lda a:$00B0,y               ; $D0B7
	bpl loc_D0C1                ; $D0BA
	and #$03                    ; $D0BC  ; (not seen executing)
	tax                         ; $D0BE  ; (not seen executing)
	inc $25,x                   ; $D0BF  ; (not seen executing)
loc_D0C1:
	lda $7C00,y                 ; $D0C1
	bpl loc_D0CB                ; $D0C4
	and #$03                    ; $D0C6  ; (not seen executing)
	tax                         ; $D0C8  ; (not seen executing)
	inc $25,x                   ; $D0C9  ; (not seen executing)
loc_D0CB:
	dey                         ; $D0CB
	bpl loc_D0B7                ; $D0CC
	rts                         ; $D0CE
loc_D0CF:
	clc                         ; $D0CF
	rts                         ; $D0D0

sub_D0D1:
	ldy #$00                    ; $D0D1
	lda ($2D),y                 ; $D0D3
	cmp $0311,x                 ; $D0D5
	bne loc_D0CF                ; $D0D8
	iny                         ; $D0DA
	lda ($2D),y                 ; $D0DB
	cmp $0391,x                 ; $D0DD
	bne loc_D0CF                ; $D0E0
	iny                         ; $D0E2
	lda ($2D),y                 ; $D0E3
	cmp $0312,x                 ; $D0E5
	bne loc_D0CF                ; $D0E8
	iny                         ; $D0EA
	lda ($2D),y                 ; $D0EB
	cmp $0392,x                 ; $D0ED
	bne loc_D0CF                ; $D0F0
	iny                         ; $D0F2
	lda ($2D),y                 ; $D0F3
	cmp $0313,x                 ; $D0F5
	bne loc_D0CF                ; $D0F8
	iny                         ; $D0FA
	lda ($2D),y                 ; $D0FB
	cmp $0393,x                 ; $D0FD
	bne loc_D0CF                ; $D100
	sec                         ; $D102
loc_D103:
	rts                         ; $D103

sub_D104:
	ldx $8A                     ; $D104
	bmi loc_D103                ; $D106
loc_D108:
	lda $B0,x                   ; $D108
	bpl loc_D10F                ; $D10A
	dex                         ; $D10C
	bpl loc_D108                ; $D10D
loc_D10F:
	stx $8A                     ; $D10F
	rts                         ; $D111
loc_D112:
	lda $86                     ; $D112  ; (not seen executing)
	eor #$01                    ; $D114  ; (not seen executing)
	sta $86                     ; $D116  ; (not seen executing)
	lda #$01                    ; $D118  ; (not seen executing)
	jmp loc_D18B                ; $D11A  ; (not seen executing)
loc_D11D:
	lda ($84),y                 ; $D11D
	sta $680B                   ; $D11F
	lda #$02                    ; $D122
	jmp loc_D18B                ; $D124
loc_D127:
	lda ($84),y                 ; $D127  ; (not seen executing)
	sta $89                     ; $D129  ; (not seen executing)
	lda #$02                    ; $D12B  ; (not seen executing)
	jmp loc_D18B                ; $D12D  ; (not seen executing)
loc_D130:
	lda ($84),y                 ; $D130
	sta $0424                   ; $D132
	sta $6823                   ; $D135
	lda #$02                    ; $D138
	jmp loc_D18B                ; $D13A
loc_D13D:
	lda ($84),y                 ; $D13D
	sta $77CD                   ; $D13F
	lda #$02                    ; $D142
	jmp loc_D18B                ; $D144
loc_D147:
	lda #$01                    ; $D147  ; (not seen executing)
	sta $6822                   ; $D149  ; (not seen executing)
	sta $31                     ; $D14C  ; (not seen executing)
	sta $6825                   ; $D14E  ; (not seen executing)
	rts                         ; $D151  ; (not seen executing)
loc_D152:
	rts                         ; $D152  ; (not seen executing)
loc_D153:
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
loc_D16F:
	dec $88                     ; $D16F
	lda #$01                    ; $D171
	jsr loc_D18B                ; $D173
	jmp ScriptStep              ; $D176
loc_D179:
	ldx $88                     ; $D179
	dex                         ; $D17B
	dec $D2,x                   ; $D17C
	beq loc_D16F                ; $D17E
	lda $D6,x                   ; $D180
	sta $84                     ; $D182
	lda $DA,x                   ; $D184
	sta $85                     ; $D186
	jmp ScriptStep              ; $D188
loc_D18B:
	clc                         ; $D18B
	adc $84                     ; $D18C
	sta $84                     ; $D18E
	bcc loc_D194                ; $D190
	inc $85                     ; $D192  ; (not seen executing)
loc_D194:
	rts                         ; $D194
loc_D195:
	inc $84                     ; $D195
	bne loc_D19B                ; $D197
	inc $85                     ; $D199  ; (not seen executing)
loc_D19B:
	rts                         ; $D19B
	.byte $08, $08, $C9, $D2, $85, $2E, $C9, $05, $85, $2D, $40, $DF, $CF, $90, $03, $2C; $D19C unread
	.byte $F0, $D1, $C0, $01, $D1, $84, $85, $25, $A8, $D1, $84, $85, $26, $C9, $0F, $85; $D1AC unread
	.byte $D0, $26, $26, $66, $25, $D0, $03, $2C, $EC, $D1, $C9, $08, $40, $12, $D2, $50; $D1BC unread
	.byte $03, $2C, $F0, $D1, $C0, $00, $98, $28, $40, $54, $CF, $68, $C8, $D5, $B0, $19; $D1CC unread
	.byte $F5, $D1, $D5, $B0, $D9, $FD, $D1, $9D, $70, $05, $E8, $A8, $A0, $08, $B0, $E6; $D1DC unread
	.byte $A6, $D0, $10, $CD, $C9, $03, $2C, $8B, $D1, $00, $20, $20, $20, $20, $20, $20; $D1EC unread
	.byte $20, $00, $10, $10, $10, $10, $10, $10, $10, $0B, $30, $00, $02, $00, $80, $15; $D1FC unread
	.byte $00, $00, $02, $00, $05, $32, $85, $29, $C9, $00, $85, $2B, $C9, $21, $58, $E5; $D20C unread
	.byte $29, $85, $2C, $C6, $2B, $C4, $29, $C9, $00, $15, $B0, $E8, $88, $B0, $FA, $0A; $D21C unread
	.byte $D0, $03, $C6, $2B, $60, $E6, $2B, $C5, $2B, $A5, $2C, $B0, $E6, $C9, $FF, $60; $D22C unread

sub_D23C:
	sta $D0                     ; $D23C  ; (not seen executing)
	ldy #$0B                    ; $D23E  ; (not seen executing)
loc_D240:
	lda a:$00A0,y               ; $D240  ; (not seen executing)
	bmi loc_D250                ; $D243  ; (not seen executing)
	tya                         ; $D245  ; (not seen executing)
	ldy $D0                     ; $D246  ; (not seen executing)
	sta $6900,y                 ; $D248  ; (not seen executing)
	tay                         ; $D24B  ; (not seen executing)
	dec $D0                     ; $D24C  ; (not seen executing)
	beq loc_D253                ; $D24E  ; (not seen executing)
loc_D250:
	dey                         ; $D250  ; (not seen executing)
	bpl loc_D240                ; $D251  ; (not seen executing)
loc_D253:
	rts                         ; $D253  ; (not seen executing)

sub_D254:
	lsr $98                     ; $D254  ; (not seen executing)
	lda #$82                    ; $D256  ; (not seen executing)
	sta $7C00                   ; $D258  ; (not seen executing)
	lda #$08                    ; $D25B  ; (not seen executing)
	sta $7C20                   ; $D25D  ; (not seen executing)
	lda #$80                    ; $D260  ; (not seen executing)
	sta $7D00                   ; $D262  ; (not seen executing)
	sta $7C80                   ; $D265  ; (not seen executing)
	lda #$00                    ; $D268  ; (not seen executing)
	sta $7CE0                   ; $D26A  ; (not seen executing)
	sta $7C60                   ; $D26D  ; (not seen executing)
	sta $7D40                   ; $D270  ; (not seen executing)
	sta $7CC0                   ; $D273  ; (not seen executing)
	sta $7D20                   ; $D276  ; (not seen executing)
	sta $7CA0                   ; $D279  ; (not seen executing)
	lda #$80                    ; $D27C  ; (not seen executing)
	sta $7D60                   ; $D27E  ; (not seen executing)
	rts                         ; $D281  ; (not seen executing)
	.byte $8A, $28, $C2, $0F, $36, $A0, $AA, $B0, $FB, $68, $CA, $60, $36, $00, $16, $00; $D282 unread
	.byte $06, $00, $00, $80, $01, $00, $03, $00, $00, $01, $12, $00, $00, $17, $00, $30; $D292 unread
	.byte $00, $00, $80, $00, $00, $04, $00, $00, $01, $12, $36, $00, $16, $00, $06, $00; $D2A2 unread
	.byte $00, $80, $02, $00, $03, $00, $00, $01, $12             ; $D2B2 unread
	.byte $3C, $00, $21, $00, $02, $00, $00, $80, $02, $00, $03, $00, $00, $01, $12; $D2BB read
	.byte $16, $00, $06, $00, $36, $00, $00, $80, $03, $00, $02, $00, $00, $01, $12, $13; $D2CA unread
	.byte $00, $02, $00, $33, $00, $00, $80, $03, $00, $02, $00, $00, $01, $12, $21, $00; $D2DA unread
	.byte $02, $00, $3C, $00, $00, $80, $04, $00, $02, $00, $00, $01, $12, $16, $00, $06; $D2EA unread
	.byte $00, $36, $00, $00, $80, $05, $00, $02, $00, $00, $01, $12, $10, $00, $2D, $00; $D2FA unread
	.byte $30, $00, $00, $80, $05, $00, $02, $00, $00, $01, $12, $17, $00, $21, $00, $30; $D30A unread
	.byte $00, $00, $80, $06, $00, $04, $00, $08, $01, $12, $17, $00, $00, $00, $30, $00; $D31A unread
	.byte $00, $80, $06, $00, $04, $00, $08, $01, $12, $38, $00, $27, $00, $08, $00, $00; $D32A unread
	.byte $80, $0B, $00, $02, $00, $00, $05, $12, $30, $00, $10, $00, $15, $00, $00, $80; $D33A unread
	.byte $0C, $00, $02, $00, $00, $01, $12, $17, $00, $27, $00, $38, $00, $11, $00, $22; $D34A unread
	.byte $00, $3C, $00, $00, $80, $0D, $00, $00, $00, $00, $7F, $43, $14, $00, $24, $00; $D35A unread
	.byte $30, $00, $16, $00, $27, $00, $38, $00, $00, $80, $0E, $00, $00, $00, $00, $7F; $D36A unread
	.byte $43, $2D, $00, $10, $00, $30, $00, $1C, $00, $21, $00, $3C, $00, $00, $80, $0F; $D37A unread
	.byte $00, $00, $00, $00, $7F, $43, $1C, $00, $2B, $00, $3B, $00, $06, $00, $27, $00; $D38A unread
	.byte $38, $00, $00, $80, $10, $00, $00, $00, $00, $7F, $43   ; $D39A unread
	.byte $3B, $06, $37, $33, $1C, $26                            ; $D3A5 read
	.byte $00                                                     ; $D3AB unread
	.byte $A2, $07, $00, $00, $20, $00, $FF, $12                  ; $D3AC read

sub_D3B4:
	lda #$3C                    ; $D3B4
	jsr sub_E000                ; $D3B6
	jsr sub_D3BD                ; $D3B9
	rts                         ; $D3BC

sub_D3BD:
	lda $39                     ; $D3BD
	and #$03                    ; $D3BF
	asl a                       ; $D3C1
	tay                         ; $D3C2
	lda dat_D3D0,y              ; $D3C3
	sta $25                     ; $D3C6
	lda dat_D3D0+1,y            ; $D3C8
	sta $26                     ; $D3CB
	jmp ($0025)                 ; $D3CD
dat_D3D0:
	.word loc_D3D8, loc_D3E4, loc_D3F0, loc_D3FC
loc_D3D8:
	jsr $804D                   ; $D3D8
	jsr $891F                   ; $D3DB
	jsr $84E8                   ; $D3DE
	jmp $8853                   ; $D3E1
loc_D3E4:
	jsr $891F                   ; $D3E4
	jsr $804D                   ; $D3E7
	jsr $84E8                   ; $D3EA
	jmp $8853                   ; $D3ED
loc_D3F0:
	jsr $804D                   ; $D3F0
	jsr $8853                   ; $D3F3
	jsr $891F                   ; $D3F6
	jmp $84E8                   ; $D3F9
loc_D3FC:
	jsr $804D                   ; $D3FC
	jsr $8853                   ; $D3FF
	jsr $891F                   ; $D402
	jmp $84E8                   ; $D405

sub_D408:
	asl a                       ; $D408  ; (not seen executing)
	tax                         ; $D409  ; (not seen executing)
	lda dat_D66F,x              ; $D40A  ; (not seen executing)
	sta $25                     ; $D40D  ; (not seen executing)
	lda dat_D670,x              ; $D40F  ; (not seen executing)
	sta $26                     ; $D412  ; (not seen executing)
	lda dat_D6AF,x              ; $D414  ; (not seen executing)
	sta $27                     ; $D417  ; (not seen executing)
	lda dat_D6B0,x              ; $D419  ; (not seen executing)
	sta $28                     ; $D41C  ; (not seen executing)
	rts                         ; $D41E  ; (not seen executing)

sub_D41F:
	cpy #$04                    ; $D41F  ; (not seen executing)
	bne loc_D426                ; $D421  ; (not seen executing)
	jmp loc_D487                ; $D423  ; (not seen executing)
loc_D426:
	cpy #$08                    ; $D426  ; (not seen executing)
	bne loc_D42D                ; $D428  ; (not seen executing)
	jmp loc_D4AE                ; $D42A  ; (not seen executing)
loc_D42D:
	stx $D1                     ; $D42D  ; (not seen executing)
	sty $D0                     ; $D42F  ; (not seen executing)
	asl a                       ; $D431  ; (not seen executing)
	tax                         ; $D432  ; (not seen executing)
	tya                         ; $D433  ; (not seen executing)
	pha                         ; $D434  ; (not seen executing)
	lda #$00                    ; $D435  ; (not seen executing)
	sta $25                     ; $D437  ; (not seen executing)
	sta $26                     ; $D439  ; (not seen executing)
	sta $27                     ; $D43B  ; (not seen executing)
	sta $28                     ; $D43D  ; (not seen executing)
	lda dat_D52F,x              ; $D43F  ; (not seen executing)
	sta $29                     ; $D442  ; (not seen executing)
	lda dat_D530,x              ; $D444  ; (not seen executing)
	sta $2A                     ; $D447  ; (not seen executing)
	lda dat_D56F,x              ; $D449  ; (not seen executing)
	sta $2B                     ; $D44C  ; (not seen executing)
	lda dat_D570,x              ; $D44E  ; (not seen executing)
	sta $2C                     ; $D451  ; (not seen executing)
	ldy #$07                    ; $D453  ; (not seen executing)
loc_D455:
	lsr $D0                     ; $D455  ; (not seen executing)
	bcc loc_D45C                ; $D457  ; (not seen executing)
	jsr sub_D46C                ; $D459  ; (not seen executing)
loc_D45C:
	asl $29                     ; $D45C  ; (not seen executing)
	rol $2A                     ; $D45E  ; (not seen executing)
	asl $2B                     ; $D460  ; (not seen executing)
	rol $2C                     ; $D462  ; (not seen executing)
	dey                         ; $D464  ; (not seen executing)
	bpl loc_D455                ; $D465  ; (not seen executing)
	pla                         ; $D467  ; (not seen executing)
	tay                         ; $D468  ; (not seen executing)
	ldx $D1                     ; $D469  ; (not seen executing)
	rts                         ; $D46B  ; (not seen executing)

sub_D46C:
	lda $25                     ; $D46C  ; (not seen executing)
	clc                         ; $D46E  ; (not seen executing)
	adc $29                     ; $D46F  ; (not seen executing)
	sta $25                     ; $D471  ; (not seen executing)
	lda $26                     ; $D473  ; (not seen executing)
	adc $2A                     ; $D475  ; (not seen executing)
	sta $26                     ; $D477  ; (not seen executing)
	lda $27                     ; $D479  ; (not seen executing)
	clc                         ; $D47B  ; (not seen executing)
	adc $2B                     ; $D47C  ; (not seen executing)
	sta $27                     ; $D47E  ; (not seen executing)
	lda $28                     ; $D480  ; (not seen executing)
	adc $2C                     ; $D482  ; (not seen executing)
	sta $28                     ; $D484  ; (not seen executing)
	rts                         ; $D486  ; (not seen executing)
loc_D487:
	sty $D1                     ; $D487  ; (not seen executing)
	asl a                       ; $D489  ; (not seen executing)
	tay                         ; $D48A  ; (not seen executing)
	lda dat_D530,y              ; $D48B  ; (not seen executing)
	sta $26                     ; $D48E  ; (not seen executing)
	lda dat_D52F,y              ; $D490  ; (not seen executing)
	asl a                       ; $D493  ; (not seen executing)
	rol $26                     ; $D494  ; (not seen executing)
	asl a                       ; $D496  ; (not seen executing)
	rol $26                     ; $D497  ; (not seen executing)
	sta $25                     ; $D499  ; (not seen executing)
	lda dat_D570,y              ; $D49B  ; (not seen executing)
	sta $28                     ; $D49E  ; (not seen executing)
	lda dat_D56F,y              ; $D4A0  ; (not seen executing)
	asl a                       ; $D4A3  ; (not seen executing)
	rol $28                     ; $D4A4  ; (not seen executing)
	asl a                       ; $D4A6  ; (not seen executing)
	rol $28                     ; $D4A7  ; (not seen executing)
	sta $27                     ; $D4A9  ; (not seen executing)
	ldy $D0                     ; $D4AB  ; (not seen executing)
	rts                         ; $D4AD  ; (not seen executing)
loc_D4AE:
	sty $D0                     ; $D4AE  ; (not seen executing)
	asl a                       ; $D4B0  ; (not seen executing)
	tay                         ; $D4B1  ; (not seen executing)
	lda dat_D530,y              ; $D4B2  ; (not seen executing)
	sta $26                     ; $D4B5  ; (not seen executing)
	lda dat_D52F,y              ; $D4B7  ; (not seen executing)
	asl a                       ; $D4BA  ; (not seen executing)
	rol $26                     ; $D4BB  ; (not seen executing)
	asl a                       ; $D4BD  ; (not seen executing)
	rol $26                     ; $D4BE  ; (not seen executing)
	asl a                       ; $D4C0  ; (not seen executing)
	rol $26                     ; $D4C1  ; (not seen executing)
	sta $25                     ; $D4C3  ; (not seen executing)
	lda dat_D570,y              ; $D4C5  ; (not seen executing)
	sta $28                     ; $D4C8  ; (not seen executing)
	lda dat_D56F,y              ; $D4CA  ; (not seen executing)
	asl a                       ; $D4CD  ; (not seen executing)
	rol $28                     ; $D4CE  ; (not seen executing)
	asl a                       ; $D4D0  ; (not seen executing)
	rol $28                     ; $D4D1  ; (not seen executing)
	asl a                       ; $D4D3  ; (not seen executing)
	rol $28                     ; $D4D4  ; (not seen executing)
	sta $27                     ; $D4D6  ; (not seen executing)
	ldy $D1                     ; $D4D8  ; (not seen executing)
	rts                         ; $D4DA  ; (not seen executing)

sub_D4DB:
	lda $0710,x                 ; $D4DB  ; (not seen executing)

sub_D4DE:
	jsr sub_D41F                ; $D4DE  ; (not seen executing)
	lda $25                     ; $D4E1  ; (not seen executing)
	sta $05D0,x                 ; $D4E3  ; (not seen executing)
	lda $26                     ; $D4E6  ; (not seen executing)
	sta $05F0,x                 ; $D4E8  ; (not seen executing)
	lda $27                     ; $D4EB  ; (not seen executing)
	sta $0650,x                 ; $D4ED  ; (not seen executing)
	lda $28                     ; $D4F0  ; (not seen executing)
	sta $0670,x                 ; $D4F2  ; (not seen executing)
	rts                         ; $D4F5  ; (not seen executing)
loc_D4F6:
	stx $D0                     ; $D4F6  ; (not seen executing)
	asl a                       ; $D4F8  ; (not seen executing)
	tax                         ; $D4F9  ; (not seen executing)
	lda dat_D52F,x              ; $D4FA  ; (not seen executing)
	sta $25                     ; $D4FD  ; (not seen executing)
	lda dat_D530,x              ; $D4FF  ; (not seen executing)
	asl $25                     ; $D502  ; (not seen executing)
	rol a                       ; $D504  ; (not seen executing)
	asl $25                     ; $D505  ; (not seen executing)
	rol a                       ; $D507  ; (not seen executing)
	asl $25                     ; $D508  ; (not seen executing)
	rol a                       ; $D50A  ; (not seen executing)
	sta $04D0,y                 ; $D50B  ; (not seen executing)
	lda $25                     ; $D50E  ; (not seen executing)
	sta $04C0,y                 ; $D510  ; (not seen executing)
	lda dat_D56F,x              ; $D513  ; (not seen executing)
	sta $27                     ; $D516  ; (not seen executing)
	lda dat_D570,x              ; $D518  ; (not seen executing)
	asl $27                     ; $D51B  ; (not seen executing)
	rol a                       ; $D51D  ; (not seen executing)
	asl $27                     ; $D51E  ; (not seen executing)
	rol a                       ; $D520  ; (not seen executing)
	asl $27                     ; $D521  ; (not seen executing)
	rol a                       ; $D523  ; (not seen executing)
	sta $0510,y                 ; $D524  ; (not seen executing)
	lda $27                     ; $D527  ; (not seen executing)
	sta $0500,y                 ; $D529  ; (not seen executing)
	ldx $D0                     ; $D52C  ; (not seen executing)
	rts                         ; $D52E  ; (not seen executing)
dat_D52F:
	.byte $00                                                     ; $D52F unread
dat_D530:
	.byte $00, $0C, $00, $18, $00, $24, $00, $30, $00, $3E, $00, $4A, $00, $56, $00, $60; $D530 unread
	.byte $00, $6C, $00, $78, $00, $82, $00, $8E, $00, $98, $00, $A2, $00, $AA, $00, $B4; $D540 unread
	.byte $00, $BC, $00, $C4, $00, $CC, $00, $D4, $00, $DA, $00, $E0, $00, $E6, $00, $EC; $D550 unread
	.byte $00, $F0, $00, $F4, $00, $F8, $00, $FA, $00, $FC, $00, $FE, $00, $FE, $00; $D560 unread
dat_D56F:
	.byte $00                                                     ; $D56F unread
dat_D570:
	.byte $01, $FE, $00, $FE, $00, $FC, $00, $FA, $00, $F8, $00, $F4, $00, $F0, $00, $EC; $D570 unread
	.byte $00, $E6, $00, $E0, $00, $DA, $00, $D4, $00, $CC, $00, $C4, $00, $BC, $00, $B4; $D580 unread
	.byte $00, $AA, $00, $A2, $00, $98, $00, $8E, $00, $82, $00, $78, $00, $6C, $00, $60; $D590 unread
	.byte $00, $56, $00, $4A, $00, $3E, $00, $30, $00, $24, $00, $18, $00, $0C, $00, $00; $D5A0 unread
	.byte $00, $F4, $FF, $E8, $FF, $DC, $FF, $D0, $FF, $C2, $FF, $B6, $FF, $AA, $FF, $A0; $D5B0 unread
	.byte $FF, $94, $FF, $88, $FF, $7E, $FF, $72, $FF, $68, $FF, $5E, $FF, $56, $FF, $4C; $D5C0 unread
	.byte $FF, $44, $FF, $3C, $FF, $34, $FF, $2C, $FF, $26, $FF, $20, $FF, $1A, $FF, $14; $D5D0 unread
	.byte $FF, $10, $FF, $0C, $FF, $08, $FF, $06, $FF, $04, $FF, $02, $FF, $02, $FF, $00; $D5E0 unread
	.byte $FF, $02, $FF, $02, $FF, $04, $FF, $06, $FF, $08, $FF, $0C, $FF, $10, $FF, $14; $D5F0 unread
	.byte $FF, $1A, $FF, $20, $FF, $26, $FF, $2C, $FF, $34, $FF, $3C, $FF, $44, $FF, $4C; $D600 unread
	.byte $FF, $56, $FF, $5E, $FF, $68, $FF, $72, $FF, $7E, $FF, $88, $FF, $94, $FF, $A0; $D610 unread
	.byte $FF, $AA, $FF, $B6, $FF, $C2, $FF, $D0, $FF, $DC, $FF, $E8, $FF, $F4, $FF, $00; $D620 unread
	.byte $00, $0C, $00, $18, $00, $24, $00, $30, $00, $3E, $00, $4A, $00, $56, $00, $60; $D630 unread
	.byte $00, $6C, $00, $78, $00, $82, $00, $8E, $00, $98, $00, $A2, $00, $AA, $00, $B4; $D640 unread
	.byte $00, $BC, $00, $C4, $00, $CC, $00, $D4, $00, $DA, $00, $E0, $00, $E6, $00, $EC; $D650 unread
	.byte $00, $F0, $00, $F4, $00, $F8, $00, $FA, $00, $FC, $00, $FE, $00, $FE, $00; $D660 unread
dat_D66F:
	.byte $00                                                     ; $D66F unread
dat_D670:
	.byte $00, $80, $01, $00, $03, $80, $04, $00, $06, $C0, $07, $40, $09, $C0, $0A, $00; $D670 unread
	.byte $0C, $80, $0D, $00, $0F, $40, $10, $C0, $11, $00, $13, $40, $14, $40, $15, $80; $D680 unread
	.byte $16, $80, $17, $80, $18, $80, $19, $80, $1A, $40, $1B, $00, $1C, $C0, $1C, $80; $D690 unread
	.byte $1D, $00, $1E, $80, $1E, $00, $1F, $40, $1F, $80, $1F, $C0, $1F, $C0, $1F; $D6A0 unread
dat_D6AF:
	.byte $00                                                     ; $D6AF unread
dat_D6B0:
	.byte $20, $C0, $1F, $C0, $1F, $80, $1F, $40, $1F, $00, $1F, $80, $1E, $00, $1E, $80; $D6B0 unread
	.byte $1D, $C0, $1C, $00, $1C, $40, $1B, $80, $1A, $80, $19, $80, $18, $80, $17, $80; $D6C0 unread
	.byte $16, $40, $15, $40, $14, $00, $13, $C0, $11, $40, $10, $00, $0F, $80, $0D, $00; $D6D0 unread
	.byte $0C, $C0, $0A, $40, $09, $C0, $07, $00, $06, $80, $04, $00, $03, $80, $01, $00; $D6E0 unread
	.byte $00, $80, $FE, $00, $FD, $80, $FB, $00, $FA, $40, $F8, $C0, $F6, $40, $F5, $00; $D6F0 unread
	.byte $F4, $80, $F2, $00, $F1, $C0, $EF, $40, $EE, $00, $ED, $C0, $EB, $C0, $EA, $80; $D700 unread
	.byte $E9, $80, $E8, $80, $E7, $80, $E6, $80, $E5, $C0, $E4, $00, $E4, $40, $E3, $80; $D710 unread
	.byte $E2, $00, $E2, $80, $E1, $00, $E1, $C0, $E0, $80, $E0, $40, $E0, $40, $E0, $00; $D720 unread
	.byte $E0, $40, $E0, $40, $E0, $80, $E0, $C0, $E0, $00, $E1, $80, $E1, $00, $E2, $80; $D730 unread
	.byte $E2, $40, $E3, $00, $E4, $C0, $E4, $80, $E5, $80, $E6, $80, $E7, $80, $E8, $80; $D740 unread
	.byte $E9, $C0, $EA, $C0, $EB, $00, $ED, $40, $EE, $C0, $EF, $00, $F1, $80, $F2, $00; $D750 unread
	.byte $F4, $40, $F5, $C0, $F6, $40, $F8, $00, $FA, $80, $FB, $00, $FD, $80, $FE, $00; $D760 unread
	.byte $00, $80, $01, $00, $03, $80, $04, $00, $06, $C0, $07, $40, $09, $C0, $0A, $00; $D770 unread
	.byte $0C, $80, $0D, $00, $0F, $40, $10, $C0, $11, $00, $13, $40, $14, $40, $15, $80; $D780 unread
	.byte $16, $80, $17, $80, $18, $80, $19, $80, $1A, $40, $1B, $00, $1C, $C0, $1C, $80; $D790 unread
	.byte $1D, $00, $1E, $80, $1E, $00, $1F, $40, $1F, $80, $1F, $C0, $1F, $C0, $1F; $D7A0 unread

sub_D7AF:
	lda $32                     ; $D7AF
	bne loc_D7C7                ; $D7B1
	lda $9A                     ; $D7B3
	cmp #$04                    ; $D7B5
	beq loc_D7C7                ; $D7B7
	lda $39                     ; $D7B9
	lsr a                       ; $D7BB
	bcc loc_D7C1                ; $D7BC
	jmp loc_D7C8                ; $D7BE
loc_D7C1:
	jsr sub_D8E8                ; $D7C1
	jsr sub_DBEC                ; $D7C4
loc_D7C7:
	rts                         ; $D7C7
loc_D7C8:
	ldx #$00                    ; $D7C8
loc_D7CA:
	txa                         ; $D7CA
	pha                         ; $D7CB
	lda $B0,x                   ; $D7CC
	bpl loc_D7E4                ; $D7CE
	and #$40                    ; $D7D0
	bne loc_D7E4                ; $D7D2
	lda $06B0,x                 ; $D7D4
	beq loc_D7E4                ; $D7D7
	jsr sub_D831                ; $D7D9
	ldy #$0F                    ; $D7DC
loc_D7DE:
	jsr sub_D7EC                ; $D7DE
	dey                         ; $D7E1
	bpl loc_D7DE                ; $D7E2
loc_D7E4:
	pla                         ; $D7E4
	tax                         ; $D7E5
	inx                         ; $D7E6
	cpx #$20                    ; $D7E7
	bne loc_D7CA                ; $D7E9
	rts                         ; $D7EB

sub_D7EC:
	tya                         ; $D7EC
	pha                         ; $D7ED
	lda a:$00A0,y               ; $D7EE
	bpl loc_D803                ; $D7F1
	lda $0480,y                 ; $D7F3  ; (not seen executing)
	beq loc_D803                ; $D7F6  ; (not seen executing)
	jsr sub_D806                ; $D7F8  ; (not seen executing)
	bcs loc_D803                ; $D7FB  ; (not seen executing)
	pla                         ; $D7FD  ; (not seen executing)
	pla                         ; $D7FE  ; (not seen executing)
	pla                         ; $D7FF  ; (not seen executing)
	jmp loc_D7E4                ; $D800  ; (not seen executing)
loc_D803:
	pla                         ; $D803
	tay                         ; $D804
	rts                         ; $D805

sub_D806:
	lda $04B0,y                 ; $D806  ; (not seen executing)
	lsr a                       ; $D809  ; (not seen executing)
	sec                         ; $D80A  ; (not seen executing)
	sbc $2D                     ; $D80B  ; (not seen executing)
	bpl loc_D814                ; $D80D  ; (not seen executing)
	eor #$FF                    ; $D80F  ; (not seen executing)
	clc                         ; $D811  ; (not seen executing)
	adc #$01                    ; $D812  ; (not seen executing)
loc_D814:
	cmp $2F                     ; $D814  ; (not seen executing)
	bcs loc_D82F                ; $D816  ; (not seen executing)
	lda $04F0,y                 ; $D818  ; (not seen executing)
	lsr a                       ; $D81B  ; (not seen executing)
	sec                         ; $D81C  ; (not seen executing)
	sbc $2E                     ; $D81D  ; (not seen executing)
	bpl loc_D826                ; $D81F  ; (not seen executing)
	eor #$FF                    ; $D821  ; (not seen executing)
	clc                         ; $D823  ; (not seen executing)
	adc #$01                    ; $D824  ; (not seen executing)
loc_D826:
	cmp $34                     ; $D826  ; (not seen executing)
	bcs loc_D82F                ; $D828  ; (not seen executing)
	jsr sub_D87A                ; $D82A  ; (not seen executing)
	clc                         ; $D82D  ; (not seen executing)
	rts                         ; $D82E  ; (not seen executing)
loc_D82F:
	sec                         ; $D82F  ; (not seen executing)
	rts                         ; $D830  ; (not seen executing)

sub_D831:
	lda $05B0,x                 ; $D831
	lsr a                       ; $D834
	sta $2D                     ; $D835
	lda $0630,x                 ; $D837
	lsr a                       ; $D83A
	sta $2E                     ; $D83B
	lda $0550,x                 ; $D83D
	asl a                       ; $D840
	tay                         ; $D841
	lda dat_DDC4,y              ; $D842
	clc                         ; $D845
	adc #$04                    ; $D846
	sta $2F                     ; $D848
	lda dat_DDC5,y              ; $D84A
	clc                         ; $D84D
	adc #$04                    ; $D84E
	sta $34                     ; $D850
	rts                         ; $D852

sub_D853:
	ldx #$1F                    ; $D853  ; (not seen executing)
loc_D855:
	lda $B0,x                   ; $D855  ; (not seen executing)
	bpl loc_D85C                ; $D857  ; (not seen executing)
	jsr sub_D8AB                ; $D859  ; (not seen executing)
loc_D85C:
	dex                         ; $D85C  ; (not seen executing)
	bpl loc_D855                ; $D85D  ; (not seen executing)
	rts                         ; $D85F  ; (not seen executing)
	.byte $2C, $53, $D8, $C2, $1F, $D5, $B0, $10, $06, $40, $AB, $D8, $AA, $10, $F6, $60; $D860 unread

sub_D870:
	lda #$00                    ; $D870  ; (not seen executing)
	sta $0480,y                 ; $D872  ; (not seen executing)
	sta $0490,y                 ; $D875  ; (not seen executing)
	rts                         ; $D878  ; (not seen executing)
loc_D879:
	rts                         ; $D879  ; (not seen executing)

sub_D87A:
	jsr sub_DB74                ; $D87A  ; (not seen executing)
	lda $06B0,x                 ; $D87D  ; (not seen executing)
	bmi loc_D879                ; $D880  ; (not seen executing)
	cmp #$01                    ; $D882  ; (not seen executing)
	bne loc_D88D                ; $D884  ; (not seen executing)
	lda a:$00A0,y               ; $D886  ; (not seen executing)
	and #$40                    ; $D889  ; (not seen executing)
	bne loc_D890                ; $D88B  ; (not seen executing)
loc_D88D:
	jsr sub_D870                ; $D88D  ; (not seen executing)
loc_D890:
	dec $06B0,x                 ; $D890  ; (not seen executing)
	bne loc_D879                ; $D893  ; (not seen executing)
	jsr sub_DB7F                ; $D895  ; (not seen executing)
	lda $0550,x                 ; $D898  ; (not seen executing)
	asl a                       ; $D89B  ; (not seen executing)
	tay                         ; $D89C  ; (not seen executing)
	lda dat_D9EE,y              ; $D89D  ; (not seen executing)
	sta $25                     ; $D8A0  ; (not seen executing)
	lda dat_D9EE+1,y            ; $D8A2  ; (not seen executing)
	sta $26                     ; $D8A5  ; (not seen executing)
	jmp ($0025)                 ; $D8A7  ; (not seen executing)
loc_D8AA:
	rts                         ; $D8AA  ; (not seen executing)

sub_D8AB:
	lda $06B0,x                 ; $D8AB  ; (not seen executing)
	bmi loc_D8AA                ; $D8AE  ; (not seen executing)
	lda $0550,x                 ; $D8B0  ; (not seen executing)
	asl a                       ; $D8B3  ; (not seen executing)
	tay                         ; $D8B4  ; (not seen executing)
	lda dat_D9EE,y              ; $D8B5  ; (not seen executing)
	sta $25                     ; $D8B8  ; (not seen executing)
	lda dat_D9EE+1,y            ; $D8BA  ; (not seen executing)
	sta $26                     ; $D8BD  ; (not seen executing)
	jmp ($0025)                 ; $D8BF  ; (not seen executing)
	.byte $60, $60, $C2, $1F, $DD, $71, $06, $10, $19, $DD, $71, $07, $2A, $E5, $2B, $69; $D8C2 unread
	.byte $1C, $A9, $38, $D0, $0D, $DD, $F1, $06, $2A, $E5, $2C, $A9, $38, $D0, $03, $9D; $D8D2 unread
	.byte $71, $06, $AA, $10, $DF, $60                            ; $D8E2 unread

sub_D8E8:
	lda $9A                     ; $D8E8
	bne loc_D945                ; $D8EA
	lda $6802                   ; $D8EC
	lsr a                       ; $D8EF
	sta $2D                     ; $D8F0
	lda $6804                   ; $D8F2
	lsr a                       ; $D8F5
	sta $2E                     ; $D8F6
	lda #$1F                    ; $D8F8
	sta $D0                     ; $D8FA
loc_D8FC:
	ldx $D0                     ; $D8FC
	lda $B0,x                   ; $D8FE
	bpl loc_D941                ; $D900
	lda $B0,x                   ; $D902
	and #$20                    ; $D904
	bne loc_D941                ; $D906
	lda $0550,x                 ; $D908
	asl a                       ; $D90B
	tay                         ; $D90C
	lda dat_DDC4,y              ; $D90D
	clc                         ; $D910
	adc #$02                    ; $D911
	sta $2F                     ; $D913
	lda $05B0,x                 ; $D915
	lsr a                       ; $D918
	sec                         ; $D919
	sbc $2D                     ; $D91A
	bpl loc_D923                ; $D91C
	eor #$FF                    ; $D91E
	clc                         ; $D920
	adc #$01                    ; $D921
loc_D923:
	cmp $2F                     ; $D923
	bcs loc_D941                ; $D925
	lda dat_DDC5,y              ; $D927  ; (not seen executing)
	clc                         ; $D92A  ; (not seen executing)
	adc #$02                    ; $D92B  ; (not seen executing)
	sta $34                     ; $D92D  ; (not seen executing)
	lda $0630,x                 ; $D92F  ; (not seen executing)
	lsr a                       ; $D932  ; (not seen executing)
	sec                         ; $D933  ; (not seen executing)
	sbc $2E                     ; $D934  ; (not seen executing)
	bpl loc_D93D                ; $D936  ; (not seen executing)
	eor #$FF                    ; $D938  ; (not seen executing)
	clc                         ; $D93A  ; (not seen executing)
	adc #$01                    ; $D93B  ; (not seen executing)
loc_D93D:
	cmp $34                     ; $D93D  ; (not seen executing)
	bcc loc_D946                ; $D93F  ; (not seen executing)
loc_D941:
	dec $D0                     ; $D941
	bpl loc_D8FC                ; $D943
loc_D945:
	rts                         ; $D945
loc_D946:
	lda $0550,x                 ; $D946  ; (not seen executing)
	sec                         ; $D949  ; (not seen executing)
	sbc #$25                    ; $D94A  ; (not seen executing)
	bcs loc_D981                ; $D94C  ; (not seen executing)
	bit $98                     ; $D94E  ; (not seen executing)
	bvs loc_D941                ; $D950  ; (not seen executing)
	lda $06B0,x                 ; $D952  ; (not seen executing)
	beq loc_D941                ; $D955  ; (not seen executing)
	jmp loc_D95A                ; $D957  ; (not seen executing)
loc_D95A:
	bit $98                     ; $D95A  ; (not seen executing)
	bvs loc_D980                ; $D95C  ; (not seen executing)
	lda #$12                    ; $D95E  ; (not seen executing)
	sta $77CD                   ; $D960  ; (not seen executing)
	ldy #$00                    ; $D963  ; (not seen executing)
loc_D965:
	lda $98                     ; $D965  ; (not seen executing)
	ora #$04                    ; $D967  ; (not seen executing)
	sta $98                     ; $D969  ; (not seen executing)
	lda #$01                    ; $D96B  ; (not seen executing)
	sta $9A                     ; $D96D  ; (not seen executing)
	lda #$00                    ; $D96F  ; (not seen executing)
	sta $6800                   ; $D971  ; (not seen executing)
	sta $6806                   ; $D974  ; (not seen executing)
	dey                         ; $D977  ; (not seen executing)
	bpl loc_D965                ; $D978  ; (not seen executing)
	lda $98                     ; $D97A  ; (not seen executing)
	ora #$44                    ; $D97C  ; (not seen executing)
	sta $98                     ; $D97E  ; (not seen executing)
loc_D980:
	rts                         ; $D980  ; (not seen executing)
loc_D981:
	pha                         ; $D981  ; (not seen executing)
	lda #$10                    ; $D982  ; (not seen executing)
	sta $77CD                   ; $D984  ; (not seen executing)
	pla                         ; $D987  ; (not seen executing)
	asl a                       ; $D988  ; (not seen executing)
	tay                         ; $D989  ; (not seen executing)
	lda dat_D997,y              ; $D98A  ; (not seen executing)
	sta $25                     ; $D98D  ; (not seen executing)
	lda dat_D997+1,y            ; $D98F  ; (not seen executing)
	sta $26                     ; $D992  ; (not seen executing)
	jmp ($0025)                 ; $D994  ; (not seen executing)
dat_D997:
	.word loc_D9BC, loc_D99D, loc_D9D1
loc_D99D:
	lsr $B0,x                   ; $D99D  ; (not seen executing)
	stx $25                     ; $D99F  ; (not seen executing)
	ldx $681C                   ; $D9A1  ; (not seen executing)
	lda lives,x                 ; $D9A4  ; (not seen executing)
	cmp #$06                    ; $D9A7  ; (not seen executing)
	bcs loc_D9B1                ; $D9A9  ; (not seen executing)
	inc lives,x                 ; $D9AB  ; (not seen executing)
	ldx $25                     ; $D9AE  ; (not seen executing)
	rts                         ; $D9B0  ; (not seen executing)
loc_D9B1:
	jmp sub_DB7F                ; $D9B1  ; (not seen executing)
	.byte $07, $07, $07, $07, $07, $07, $63, $63                  ; $D9B4 unread
loc_D9BC:
	lsr $B0,x                   ; $D9BC  ; (not seen executing)
	lda #$51                    ; $D9BE  ; (not seen executing)
	sta $06D0,x                 ; $D9C0  ; (not seen executing)
	jsr sub_DB7F                ; $D9C3  ; (not seen executing)
	lda $6809                   ; $D9C6  ; (not seen executing)
	cmp #$0F                    ; $D9C9  ; (not seen executing)
	beq loc_D9D0                ; $D9CB  ; (not seen executing)
	inc $6809                   ; $D9CD  ; (not seen executing)
loc_D9D0:
	rts                         ; $D9D0  ; (not seen executing)
loc_D9D1:
	lsr $B0,x                   ; $D9D1  ; (not seen executing)
	lda #$00                    ; $D9D3  ; (not seen executing)
	sta $6808                   ; $D9D5  ; (not seen executing)
	lda $0570,x                 ; $D9D8  ; (not seen executing)
	cmp $93                     ; $D9DB  ; (not seen executing)
	bne loc_D9EB                ; $D9DD  ; (not seen executing)
	lda $94                     ; $D9DF  ; (not seen executing)
	cmp #$02                    ; $D9E1  ; (not seen executing)
	bne loc_D9E8                ; $D9E3  ; (not seen executing)
	jmp sub_DB7F                ; $D9E5  ; (not seen executing)
loc_D9E8:
	inc $94                     ; $D9E8  ; (not seen executing)
	rts                         ; $D9EA  ; (not seen executing)
loc_D9EB:
	sta $93                     ; $D9EB  ; (not seen executing)
	rts                         ; $D9ED  ; (not seen executing)
dat_D9EE:
	.word sub_DA5C, sub_DA5C, sub_DA5C, sub_DA5C, sub_DA5C, sub_DA5C, sub_DA5C, sub_DA5C
	.word sub_DA5C, sub_DA5C, sub_DA5C, sub_DA5C, sub_DA5C, loc_DA4A, loc_DA4A, loc_DA4A
	.word loc_DA4A, sub_DA5C, sub_DA5C, sub_DA5C, sub_DA5C, sub_DA5C, sub_DA5C, sub_DA5C
	.word sub_DA5C, sub_DA5C, sub_DA5C, sub_DA5C, sub_DA5C, sub_DA5C, sub_DA5C, sub_DA5C
	.word sub_DA5C, sub_DA5C, sub_DA5C, sub_DA5C, sub_DA5C, sub_DA5C, sub_DA5C, sub_DA5C
	.word sub_DA5C, sub_DA5C, sub_DA5C, sub_DA5C, sub_DA5C, sub_DA5C
loc_DA4A:
	lda #$00                    ; $DA4A  ; (not seen executing)
	sta $6819                   ; $DA4C  ; (not seen executing)
	lda #$01                    ; $DA4F  ; (not seen executing)
	sta $6818                   ; $DA51  ; (not seen executing)
	lsr $CD                     ; $DA54  ; (not seen executing)
	lsr $CE                     ; $DA56  ; (not seen executing)
	jsr sub_DA5C                ; $DA58  ; (not seen executing)
	rts                         ; $DA5B  ; (not seen executing)

sub_DA5C:
	lda #$11                    ; $DA5C  ; (not seen executing)
	sta $77CD                   ; $DA5E  ; (not seen executing)
	lda #$20                    ; $DA61  ; (not seen executing)
	sta $0730,x                 ; $DA63  ; (not seen executing)
	lda $39                     ; $DA66  ; (not seen executing)
	lsr a                       ; $DA68  ; (not seen executing)
	lsr a                       ; $DA69  ; (not seen executing)
	and #$01                    ; $DA6A  ; (not seen executing)
	ora #$8E                    ; $DA6C  ; (not seen executing)
	sta $B0,x                   ; $DA6E  ; (not seen executing)
	lda #$21                    ; $DA70  ; (not seen executing)
	sta $0550,x                 ; $DA72  ; (not seen executing)
	lda #$00                    ; $DA75  ; (not seen executing)
	sta $0570,x                 ; $DA77  ; (not seen executing)
	sta $06B0,x                 ; $DA7A  ; (not seen executing)
	lda #$06                    ; $DA7D  ; (not seen executing)
	sta $0690,x                 ; $DA7F  ; (not seen executing)
	txa                         ; $DA82  ; (not seen executing)
	eor $39                     ; $DA83  ; (not seen executing)
	asl a                       ; $DA85  ; (not seen executing)
	asl a                       ; $DA86  ; (not seen executing)
	asl a                       ; $DA87  ; (not seen executing)
	sta $06F0,x                 ; $DA88  ; (not seen executing)
	txa                         ; $DA8B  ; (not seen executing)
	eor $37                     ; $DA8C  ; (not seen executing)
	sta $0710,x                 ; $DA8E  ; (not seen executing)
	inc $680C                   ; $DA91  ; (not seen executing)
	bne loc_DAA3                ; $DA94  ; (not seen executing)
	inc $680D                   ; $DA96  ; (not seen executing)
	lda $680D                   ; $DA99  ; (not seen executing)
	ldy $30                     ; $DA9C  ; (not seen executing)
	and dat_DAD6,y              ; $DA9E  ; (not seen executing)
	beq loc_DAC3                ; $DAA1  ; (not seen executing)
loc_DAA3:
	lda $680C                   ; $DAA3  ; (not seen executing)
	and #$0F                    ; $DAA6  ; (not seen executing)
	bne loc_DAC2                ; $DAA8  ; (not seen executing)
	lda $680C                   ; $DAAA  ; (not seen executing)
	lsr a                       ; $DAAD  ; (not seen executing)
	lsr a                       ; $DAAE  ; (not seen executing)
	lsr a                       ; $DAAF  ; (not seen executing)
	lsr a                       ; $DAB0  ; (not seen executing)
	and #$07                    ; $DAB1  ; (not seen executing)
	asl a                       ; $DAB3  ; (not seen executing)
	tay                         ; $DAB4  ; (not seen executing)
	lda dat_DAC6,y              ; $DAB5  ; (not seen executing)
	sta $25                     ; $DAB8  ; (not seen executing)
	lda dat_DAC6+1,y            ; $DABA  ; (not seen executing)
	sta $26                     ; $DABD  ; (not seen executing)
	jmp ($0025)                 ; $DABF  ; (not seen executing)
loc_DAC2:
	rts                         ; $DAC2  ; (not seen executing)
loc_DAC3:
	jmp loc_DAF5                ; $DAC3  ; (not seen executing)
dat_DAC6:
	.word loc_DB4C, loc_DADE, loc_DB4C, loc_DADE, loc_DB4C, loc_DADE, loc_DB4C, loc_DADE
dat_DAD6:
	.byte $01, $00, $01, $01, $00, $00, $00, $00                  ; $DAD6 unread
loc_DADE:
	jsr sub_DB65                ; $DADE  ; (not seen executing)
	bmi loc_DAF1                ; $DAE1  ; (not seen executing)
	lda #$25                    ; $DAE3  ; (not seen executing)
	sta $0550,y                 ; $DAE5  ; (not seen executing)
	lda #$00                    ; $DAE8  ; (not seen executing)
	sta $0570,y                 ; $DAEA  ; (not seen executing)
	lda #$02                    ; $DAED  ; (not seen executing)
	bpl loc_DB0E                ; $DAEF  ; (not seen executing)
loc_DAF1:
	dec $680C                   ; $DAF1  ; (not seen executing)
	rts                         ; $DAF4  ; (not seen executing)
loc_DAF5:
	jsr sub_DB65                ; $DAF5  ; (not seen executing)
	bmi loc_DB0D                ; $DAF8  ; (not seen executing)
	lda #$26                    ; $DAFA  ; (not seen executing)
	sta $0550,y                 ; $DAFC  ; (not seen executing)
	lda #$00                    ; $DAFF  ; (not seen executing)
	sta $0570,y                 ; $DB01  ; (not seen executing)
	lda #$23                    ; $DB04  ; (not seen executing)
	sta $06D0,y                 ; $DB06  ; (not seen executing)
	lda #$02                    ; $DB09  ; (not seen executing)
	bpl loc_DB0E                ; $DB0B  ; (not seen executing)
loc_DB0D:
	rts                         ; $DB0D  ; (not seen executing)
loc_DB0E:
	sta $D0                     ; $DB0E  ; (not seen executing)
	lda $680E                   ; $DB10  ; (not seen executing)
	beq loc_DB4B                ; $DB13  ; (not seen executing)
	lda #$88                    ; $DB15  ; (not seen executing)
	ora $D0                     ; $DB17  ; (not seen executing)
	sta a:$00B0,y               ; $DB19  ; (not seen executing)
	lda #$60                    ; $DB1C  ; (not seen executing)
	sta $0650,y                 ; $DB1E  ; (not seen executing)
	lda #$00                    ; $DB21  ; (not seen executing)
	sta $05D0,y                 ; $DB23  ; (not seen executing)
	sta $05F0,y                 ; $DB26  ; (not seen executing)
	sta $0670,y                 ; $DB29  ; (not seen executing)
	sta $0690,y                 ; $DB2C  ; (not seen executing)
	sta $06B0,y                 ; $DB2F  ; (not seen executing)
	lda $0630,x                 ; $DB32  ; (not seen executing)
	sta $0630,y                 ; $DB35  ; (not seen executing)
	lda $05B0,x                 ; $DB38  ; (not seen executing)
	sta $05B0,y                 ; $DB3B  ; (not seen executing)
	bmi loc_DB45                ; $DB3E  ; (not seen executing)
	clc                         ; $DB40  ; (not seen executing)
	adc #$18                    ; $DB41  ; (not seen executing)
	bne loc_DB48                ; $DB43  ; (not seen executing)
loc_DB45:
	sec                         ; $DB45  ; (not seen executing)
	sbc #$18                    ; $DB46  ; (not seen executing)
loc_DB48:
	sta $06F0,y                 ; $DB48  ; (not seen executing)
loc_DB4B:
	rts                         ; $DB4B  ; (not seen executing)
loc_DB4C:
	jsr sub_DB65                ; $DB4C  ; (not seen executing)
	bmi loc_DB64                ; $DB4F  ; (not seen executing)
	lda #$27                    ; $DB51  ; (not seen executing)
	sta $0550,y                 ; $DB53  ; (not seen executing)
	lda $93                     ; $DB56  ; (not seen executing)
	sta $0570,y                 ; $DB58  ; (not seen executing)
	lda #$14                    ; $DB5B  ; (not seen executing)
	sta $06D0,y                 ; $DB5D  ; (not seen executing)
	lda #$02                    ; $DB60  ; (not seen executing)
	bpl loc_DB0E                ; $DB62  ; (not seen executing)
loc_DB64:
	rts                         ; $DB64  ; (not seen executing)

sub_DB65:
	ldy $8A                     ; $DB65  ; (not seen executing)
	bmi loc_DB73                ; $DB67  ; (not seen executing)
loc_DB69:
	lda a:$00B0,y               ; $DB69  ; (not seen executing)
	bpl loc_DB71                ; $DB6C  ; (not seen executing)
	dey                         ; $DB6E  ; (not seen executing)
	bpl loc_DB69                ; $DB6F  ; (not seen executing)
loc_DB71:
	sty $8A                     ; $DB71  ; (not seen executing)
loc_DB73:
	rts                         ; $DB73  ; (not seen executing)

sub_DB74:
	lda $6819                   ; $DB74  ; (not seen executing)
	beq loc_DB7E                ; $DB77  ; (not seen executing)
	lda #$03                    ; $DB79  ; (not seen executing)
	sta $681A                   ; $DB7B  ; (not seen executing)
loc_DB7E:
	rts                         ; $DB7E  ; (not seen executing)

sub_DB7F:
	lda $06D0,x                 ; $DB7F  ; (not seen executing)
	and #$0F                    ; $DB82  ; (not seen executing)
	sta $25                     ; $DB84  ; (not seen executing)
	lda $06D0,x                 ; $DB86  ; (not seen executing)
	lsr a                       ; $DB89  ; (not seen executing)
	lsr a                       ; $DB8A  ; (not seen executing)
	lsr a                       ; $DB8B  ; (not seen executing)
	lsr a                       ; $DB8C  ; (not seen executing)
	sta $26                     ; $DB8D  ; (not seen executing)
	lda #$01                    ; $DB8F  ; (not seen executing)
	sta $26                     ; $DB91  ; (not seen executing)
	txa                         ; $DB93  ; (not seen executing)
	pha                         ; $DB94  ; (not seen executing)
	lda $681C                   ; $DB95  ; (not seen executing)
	cmp #$01                    ; $DB98  ; (not seen executing)
	beq loc_DBA2                ; $DB9A  ; (not seen executing)
	jsr sub_DBC8                ; $DB9C  ; (not seen executing)
	pla                         ; $DB9F  ; (not seen executing)
	tax                         ; $DBA0  ; (not seen executing)
	rts                         ; $DBA1  ; (not seen executing)
loc_DBA2:
	ldx $25                     ; $DBA2  ; (not seen executing)
	lda $26                     ; $DBA4  ; (not seen executing)
loc_DBA6:
	clc                         ; $DBA6  ; (not seen executing)
	adc $682F,x                 ; $DBA7  ; (not seen executing)
	sta $682F,x                 ; $DBAA  ; (not seen executing)
	cmp #$0A                    ; $DBAD  ; (not seen executing)
	bcc loc_DBC5                ; $DBAF  ; (not seen executing)
	sbc #$0A                    ; $DBB1  ; (not seen executing)
	sta $682F,x                 ; $DBB3  ; (not seen executing)
	lda #$01                    ; $DBB6  ; (not seen executing)
	inx                         ; $DBB8  ; (not seen executing)
	cpx #$07                    ; $DBB9  ; (not seen executing)
	bne loc_DBA6                ; $DBBB  ; (not seen executing)
	lda #$09                    ; $DBBD  ; (not seen executing)
loc_DBBF:
	sta $682E,x                 ; $DBBF  ; (not seen executing)
	dex                         ; $DBC2  ; (not seen executing)
	bne loc_DBBF                ; $DBC3  ; (not seen executing)
loc_DBC5:
	pla                         ; $DBC5  ; (not seen executing)
	tax                         ; $DBC6  ; (not seen executing)
	rts                         ; $DBC7  ; (not seen executing)

sub_DBC8:
	ldx $25                     ; $DBC8  ; (not seen executing)
	lda $26                     ; $DBCA  ; (not seen executing)
loc_DBCC:
	clc                         ; $DBCC  ; (not seen executing)
	adc $6827,x                 ; $DBCD  ; (not seen executing)
	sta $6827,x                 ; $DBD0  ; (not seen executing)
	cmp #$0A                    ; $DBD3  ; (not seen executing)
	bcc loc_DBEB                ; $DBD5  ; (not seen executing)
	sbc #$0A                    ; $DBD7  ; (not seen executing)
	sta $6827,x                 ; $DBD9  ; (not seen executing)
	lda #$01                    ; $DBDC  ; (not seen executing)
	inx                         ; $DBDE  ; (not seen executing)
	cpx #$07                    ; $DBDF  ; (not seen executing)
	bne loc_DBCC                ; $DBE1  ; (not seen executing)
	lda #$09                    ; $DBE3  ; (not seen executing)
loc_DBE5:
	sta $6826,x                 ; $DBE5  ; (not seen executing)
	dex                         ; $DBE8  ; (not seen executing)
	bne loc_DBE5                ; $DBE9  ; (not seen executing)
loc_DBEB:
	rts                         ; $DBEB  ; (not seen executing)

sub_DBEC:
	lda $98                     ; $DBEC
	bmi loc_DBF1                ; $DBEE
	rts                         ; $DBF0  ; (not seen executing)
loc_DBF1:
	lda $6802                   ; $DBF1
	sta $2D                     ; $DBF4
	lda $6804                   ; $DBF6
	sta $2E                     ; $DBF9
	lda #$08                    ; $DBFB
	sta $2F                     ; $DBFD
	lda #$08                    ; $DBFF
	sta $34                     ; $DC01
	ldy #$1F                    ; $DC03
loc_DC05:
	lda $7C00,y                 ; $DC05
	bpl loc_DC4F                ; $DC08
	txa                         ; $DC0A  ; (not seen executing)
	pha                         ; $DC0B  ; (not seen executing)
	ldx $7C20,y                 ; $DC0C  ; (not seen executing)
	lda dat_DC56,x              ; $DC0F  ; (not seen executing)
	clc                         ; $DC12  ; (not seen executing)
	adc $2F                     ; $DC13  ; (not seen executing)
	sta $25                     ; $DC15  ; (not seen executing)
	lda dat_DC5F,x              ; $DC17  ; (not seen executing)
	clc                         ; $DC1A  ; (not seen executing)
	adc $34                     ; $DC1B  ; (not seen executing)
	sta $26                     ; $DC1D  ; (not seen executing)
	pla                         ; $DC1F  ; (not seen executing)
	tax                         ; $DC20  ; (not seen executing)
	lda $7D00,y                 ; $DC21  ; (not seen executing)
	sec                         ; $DC24  ; (not seen executing)
	sbc $2D                     ; $DC25  ; (not seen executing)
	bpl loc_DC2E                ; $DC27  ; (not seen executing)
	eor #$FF                    ; $DC29  ; (not seen executing)
	clc                         ; $DC2B  ; (not seen executing)
	adc #$01                    ; $DC2C  ; (not seen executing)
loc_DC2E:
	cmp $25                     ; $DC2E  ; (not seen executing)
	bcs loc_DC4F                ; $DC30  ; (not seen executing)
	lda $7C80,y                 ; $DC32  ; (not seen executing)
	sec                         ; $DC35  ; (not seen executing)
	sbc $2E                     ; $DC36  ; (not seen executing)
	bpl loc_DC3F                ; $DC38  ; (not seen executing)
	eor #$FF                    ; $DC3A  ; (not seen executing)
	clc                         ; $DC3C  ; (not seen executing)
	adc #$01                    ; $DC3D  ; (not seen executing)
loc_DC3F:
	cmp $26                     ; $DC3F  ; (not seen executing)
	bcs loc_DC4F                ; $DC41  ; (not seen executing)
	lda $7C00,y                 ; $DC43  ; (not seen executing)
	asl a                       ; $DC46  ; (not seen executing)
	bmi loc_DC4F                ; $DC47  ; (not seen executing)
	sta $7C00,y                 ; $DC49  ; (not seen executing)
	jmp loc_D95A                ; $DC4C  ; (not seen executing)
loc_DC4F:
	dey                         ; $DC4F
	bpl loc_DC05                ; $DC50
	rts                         ; $DC52
	.byte $2C, $5A, $D9                                           ; $DC53 unread
dat_DC56:
	.byte $04, $04, $04, $04, $08, $08, $04, $04, $04             ; $DC56 unread
dat_DC5F:
	.byte $04, $04, $08, $08, $08, $08, $04, $04, $04             ; $DC5F unread

sub_DC68:
	ldx $6812                   ; $DC68
	beq loc_DC75                ; $DC6B
	lda #$C7                    ; $DC6D
	sta VT_IRQLATCH             ; $DC6F
	stx VT_IRQRELOAD            ; $DC72
loc_DC75:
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
	lda $0A                     ; $DC97
	and #$7F                    ; $DC99
	sta PPUCTRL                 ; $DC9B
	lda $6816                   ; $DC9E
	beq loc_DCAB                ; $DCA1
	jsr sub_DCDB                ; $DCA3
	lda #$00                    ; $DCA6
	sta $6816                   ; $DCA8
loc_DCAB:
	jsr sub_DC68                ; $DCAB
	lda $0A                     ; $DCAE
	sta PPUCTRL                 ; $DCB0
	lda $60                     ; $DCB3
	sta PPUSCROLL               ; $DCB5
	lda $0B                     ; $DCB8
	sta PPUSCROLL               ; $DCBA
	lda #$1E                    ; $DCBD
	sta PPUMASK                 ; $DCBF
	jsr sub_ED82                ; $DCC2
	inc $6817                   ; $DCC5
	pla                         ; $DCC8
	sta $26                     ; $DCC9
	pla                         ; $DCCB
	sta $25                     ; $DCCC
	pla                         ; $DCCE
	sta $40                     ; $DCCF
	jsr sub_E000                ; $DCD1
	pla                         ; $DCD4
	tay                         ; $DCD5
	pla                         ; $DCD6
	tax                         ; $DCD7
	pla                         ; $DCD8
	plp                         ; $DCD9
	rti                         ; $DCDA

sub_DCDB:
	lda $44                     ; $DCDB
	asl a                       ; $DCDD
	tay                         ; $DCDE
	lda dat_DCEC,y              ; $DCDF
	sta $25                     ; $DCE2
	lda dat_DCEC+1,y            ; $DCE4
	sta $26                     ; $DCE7
	jmp ($0025)                 ; $DCE9
dat_DCEC:
	.word loc_DCF4, loc_DCF5, loc_DCF9, loc_DCFA
loc_DCF4:
	rts                         ; $DCF4
loc_DCF5:
	jsr sub_E17C                ; $DCF5  ; (not seen executing)
	rts                         ; $DCF8  ; (not seen executing)
loc_DCF9:
	rts                         ; $DCF9  ; (not seen executing)
loc_DCFA:
	jsr sub_C59D                ; $DCFA
	jsr sub_FA8B                ; $DCFD
	jsr sub_E8DE                ; $DD00
	rts                         ; $DD03
	.byte $C5, $30, $0A, $C8, $D9, $16, $DD, $85, $12, $D9, $17, $DD, $85, $13, $40, $66; $DD04 unread
	.byte $C9, $60, $1E, $DD, $1E, $DD, $1E, $DD, $1E, $DD, $C5, $39, $49, $0F, $F0, $01; $DD14 unread
	.byte $60, $60, $8D, $4B, $40, $C9, $40, $8D, $4C, $40, $C9, $20, $8D, $4D, $40, $C9; $DD24 unread
	.byte $3F, $8D, $4E, $40, $C9, $00, $8D, $4F, $40, $C9, $E0, $8D, $48, $40, $60; $DD34 unread
loc_DD43:
	rts                         ; $DD43  ; (not seen executing)
loc_DD44:
	ldy #$03                    ; $DD44  ; (not seen executing)
	lda $0710,x                 ; $DD46  ; (not seen executing)
	jsr sub_D41F                ; $DD49  ; (not seen executing)
	tya                         ; $DD4C  ; (not seen executing)
	pha                         ; $DD4D  ; (not seen executing)
	lda $0630,x                 ; $DD4E  ; (not seen executing)
	cmp #$CE                    ; $DD51  ; (not seen executing)
	bcs loc_DD60                ; $DD53  ; (not seen executing)
	jsr sub_DD63                ; $DD55  ; (not seen executing)
	bmi loc_DD60                ; $DD58  ; (not seen executing)
	jsr sub_DD8C                ; $DD5A  ; (not seen executing)
	jsr sub_DDA1                ; $DD5D  ; (not seen executing)
loc_DD60:
	pla                         ; $DD60  ; (not seen executing)
	tay                         ; $DD61  ; (not seen executing)
	rts                         ; $DD62  ; (not seen executing)

sub_DD63:
	ldy $8C                     ; $DD63  ; (not seen executing)
	bmi loc_DD71                ; $DD65  ; (not seen executing)
loc_DD67:
	lda $7C00,y                 ; $DD67  ; (not seen executing)
	bpl loc_DD6F                ; $DD6A  ; (not seen executing)
	dey                         ; $DD6C  ; (not seen executing)
	bpl loc_DD67                ; $DD6D  ; (not seen executing)
loc_DD6F:
	sty $8C                     ; $DD6F  ; (not seen executing)
loc_DD71:
	rts                         ; $DD71  ; (not seen executing)

sub_DD72:
	ldy $8C                     ; $DD72  ; (not seen executing)
	bmi loc_DD8B                ; $DD74  ; (not seen executing)
	sta $D0                     ; $DD76  ; (not seen executing)
loc_DD78:
	lda $7C00,y                 ; $DD78  ; (not seen executing)
	bmi loc_DD88                ; $DD7B  ; (not seen executing)
	tya                         ; $DD7D  ; (not seen executing)
	ldy $D0                     ; $DD7E  ; (not seen executing)
	sta $6900,y                 ; $DD80  ; (not seen executing)
	tay                         ; $DD83  ; (not seen executing)
	dec $D0                     ; $DD84  ; (not seen executing)
	beq loc_DD8B                ; $DD86  ; (not seen executing)
loc_DD88:
	dey                         ; $DD88  ; (not seen executing)
	bpl loc_DD78                ; $DD89  ; (not seen executing)
loc_DD8B:
	rts                         ; $DD8B  ; (not seen executing)

sub_DD8C:
	lda $25                     ; $DD8C  ; (not seen executing)
	sta $7D20,y                 ; $DD8E  ; (not seen executing)
	lda $26                     ; $DD91  ; (not seen executing)
	sta $7D40,y                 ; $DD93  ; (not seen executing)
	lda $27                     ; $DD96  ; (not seen executing)
	sta $7CA0,y                 ; $DD98  ; (not seen executing)
	lda $28                     ; $DD9B  ; (not seen executing)
	sta $7CC0,y                 ; $DD9D  ; (not seen executing)
	rts                         ; $DDA0  ; (not seen executing)

sub_DDA1:
	lda $05B0,x                 ; $DDA1  ; (not seen executing)
	sta $7D00,y                 ; $DDA4  ; (not seen executing)
	lda $0630,x                 ; $DDA7  ; (not seen executing)
	sta $7C80,y                 ; $DDAA  ; (not seen executing)

sub_DDAD:
	lda #$8E                    ; $DDAD  ; (not seen executing)
	sta $7C00,y                 ; $DDAF  ; (not seen executing)
	lda #$00                    ; $DDB2  ; (not seen executing)
	sta $7C20,y                 ; $DDB4  ; (not seen executing)
	sta $7C40,y                 ; $DDB7  ; (not seen executing)
	sta $7CE0,y                 ; $DDBA  ; (not seen executing)
	sta $7C60,y                 ; $DDBD  ; (not seen executing)
	sta $7D60,y                 ; $DDC0  ; (not seen executing)
	rts                         ; $DDC3  ; (not seen executing)
dat_DDC4:
	.byte $08                                                     ; $DDC4 unread
dat_DDC5:
	.byte $08, $08, $08                                           ; $DDC5 unread
	.byte $08, $08                                                ; $DDC8 read
	.byte $08, $08, $08, $08, $08, $10, $08, $08                  ; $DDCA unread
	.byte $08, $08                                                ; $DDD2 read
	.byte $08, $08, $08, $08, $08, $08, $0C, $0C, $0C, $08, $08, $08, $08, $08, $08, $08; $DDD4 unread
	.byte $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08; $DDE4 unread
	.byte $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08; $DDF4 unread
	.byte $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08; $DE04 unread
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
; coverage: 3691 code bytes (2027 seen executing), 342 data bytes read, 0 gfx, 4159 never touched


sub_E000:
	sta $40                     ; $E000
	sta VT_PRG0                 ; $E002
	rts                         ; $E005
	.byte $00, $02, $02, $00, $FE                                 ; $E006 read
	.byte $00, $02, $02, $01, $FF, $00, $04, $02, $00, $FE        ; $E00B unread
	lda #$02                    ; $E015
	sta $0C                     ; $E017
	lda #$00                    ; $E019
	sta PPUSCROLL               ; $E01B
	sta PPUSCROLL               ; $E01E
	sta $0B                     ; $E021
	sta $68                     ; $E023
	sta $6A                     ; $E025
	lda #$00                    ; $E027
	sta $39                     ; $E029
	lda #$80                    ; $E02B
	sta $6821                   ; $E02D
	lda #$FE                    ; $E030
	sta $77CD                   ; $E032
	jsr sub_ED82                ; $E035
	lda #$00                    ; $E038
	sta $77CD                   ; $E03A
	jsr sub_E056                ; $E03D
	lda #$00                    ; $E040
	sta $60                     ; $E042
	sta $0B                     ; $E044
	lda #$A0                    ; $E046
	sta $0A                     ; $E048
	lda #$00                    ; $E04A
	sta $6816                   ; $E04C
	sta $6F10                   ; $E04F
	sta $6F12                   ; $E052
	rts                         ; $E055

sub_E056:
	lda $44                     ; $E056
	asl a                       ; $E058
	tay                         ; $E059
	lda dat_E067,y              ; $E05A
	sta $16                     ; $E05D
	lda dat_E067+1,y            ; $E05F
	sta $17                     ; $E062
	jmp ($0016)                 ; $E064
dat_E067:
	.word loc_E06D, loc_E0C3
	.byte $44, $E1                                                ; $E06B unread
loc_E06D:
	lda #$1F                    ; $E06D
	sta VT_VIDEOCTRL            ; $E06F
	sta $6F00                   ; $E072
	lda #$00                    ; $E075
	sta $6820                   ; $E077
	lda #$80                    ; $E07A
	sta $B0                     ; $E07C
	sta $B1                     ; $E07E
	sta $B2                     ; $E080
	sta $B3                     ; $E082
	sta $B4                     ; $E084
	ldx #$00                    ; $E086
loc_E088:
	jsr sub_E091                ; $E088
	inx                         ; $E08B
	cpx #$05                    ; $E08C
	bne loc_E088                ; $E08E
	rts                         ; $E090

sub_E091:
	txa                         ; $E091
	sta $0550,x                 ; $E092
	lda #$00                    ; $E095
	sta $0570,x                 ; $E097
	sta $0730,x                 ; $E09A
	sta $06F0,x                 ; $E09D
	lda #$00                    ; $E0A0
	sta $0590,x                 ; $E0A2
	sta $0610,x                 ; $E0A5
	txa                         ; $E0A8
	asl a                       ; $E0A9
	tay                         ; $E0AA
	lda dat_E0B9,y              ; $E0AB
	sta $05B0,x                 ; $E0AE
	iny                         ; $E0B1
	lda dat_E0B9,y              ; $E0B2
	sta $0630,x                 ; $E0B5
	rts                         ; $E0B8
dat_E0B9:
	.byte $4A, $54, $60, $58, $60, $68, $60, $78, $60, $88        ; $E0B9 read
loc_E0C3:
	lda #$1A                    ; $E0C3  ; (not seen executing)
	sta VT_VIDEOCTRL            ; $E0C5  ; (not seen executing)
	sta $6F00                   ; $E0C8  ; (not seen executing)
	lda #$00                    ; $E0CB  ; (not seen executing)
	sta $6820                   ; $E0CD  ; (not seen executing)
	jsr sub_E5F1                ; $E0D0  ; (not seen executing)
	jsr sub_E5B9                ; $E0D3  ; (not seen executing)
	jsr sub_E594                ; $E0D6  ; (not seen executing)
	jsr sub_E692                ; $E0D9  ; (not seen executing)
	jsr sub_E109                ; $E0DC  ; (not seen executing)
	jsr sub_E723                ; $E0DF  ; (not seen executing)
	jsr sub_E0ED                ; $E0E2  ; (not seen executing)
	rts                         ; $E0E5  ; (not seen executing)
	.byte $00, $00, $01, $01, $04, $00, $00                       ; $E0E6 unread

sub_E0ED:
	lda #$21                    ; $E0ED  ; (not seen executing)
	sta $1D                     ; $E0EF  ; (not seen executing)
	lda #$00                    ; $E0F1  ; (not seen executing)
	sta $1C                     ; $E0F3  ; (not seen executing)
	lda #$60                    ; $E0F5  ; (not seen executing)
	sta $1B                     ; $E0F7  ; (not seen executing)
	lda #$00                    ; $E0F9  ; (not seen executing)
	sta $1A                     ; $E0FB  ; (not seen executing)
	lda #$80                    ; $E0FD  ; (not seen executing)
	sta $1E                     ; $E0FF  ; (not seen executing)
	lda #$01                    ; $E101  ; (not seen executing)
	sta $1F                     ; $E103  ; (not seen executing)
	jsr sub_F973                ; $E105  ; (not seen executing)
	rts                         ; $E108  ; (not seen executing)

sub_E109:
	lda $7F04                   ; $E109  ; (not seen executing)
	cmp #$01                    ; $E10C  ; (not seen executing)
	beq loc_E111                ; $E10E  ; (not seen executing)
	rts                         ; $E110  ; (not seen executing)
loc_E111:
	lda #$80                    ; $E111  ; (not seen executing)
	sta $B0                     ; $E113  ; (not seen executing)
	lda #$05                    ; $E115  ; (not seen executing)
	sta $0550                   ; $E117  ; (not seen executing)
	lda #$00                    ; $E11A  ; (not seen executing)
	sta $0570                   ; $E11C  ; (not seen executing)
	lda #$00                    ; $E11F  ; (not seen executing)
	sta $05D0                   ; $E121  ; (not seen executing)
	sta $05F0                   ; $E124  ; (not seen executing)
	sta $0650                   ; $E127  ; (not seen executing)
	sta $0670                   ; $E12A  ; (not seen executing)
	sta $0590                   ; $E12D  ; (not seen executing)
	sta $0610                   ; $E130  ; (not seen executing)
	lda #$40                    ; $E133  ; (not seen executing)
	sta $05B0                   ; $E135  ; (not seen executing)
	lda #$00                    ; $E138  ; (not seen executing)
	sta $06F0                   ; $E13A  ; (not seen executing)
	sta $0710                   ; $E13D  ; (not seen executing)
	sta $0730                   ; $E140  ; (not seen executing)
	rts                         ; $E143  ; (not seen executing)
	.byte $60                                                     ; $E144 unread
	lda $0A                     ; $E145
	sta PPUCTRL                 ; $E147
loc_E14A:
	jsr sub_C6AF                ; $E14A
	inc $39                     ; $E14D
	dec $6821                   ; $E14F
	lda $6821                   ; $E152
	cmp #$00                    ; $E155
	beq loc_E15C                ; $E157
	jsr sub_F8C7                ; $E159
loc_E15C:
	jsr sub_E44C                ; $E15C
	jsr AdvanceOAMRotation      ; $E15F
	lda #$00                    ; $E162
	sta $55                     ; $E164
	jsr sub_E318                ; $E166
	jsr HideRemainingSprites    ; $E169
	lda #$01                    ; $E16C
	sta $6816                   ; $E16E
	lda $6820                   ; $E171
	beq loc_E14A                ; $E174
	lda #$00                    ; $E176
	sta $6820                   ; $E178
	rts                         ; $E17B

sub_E17C:
	lda $44                     ; $E17C  ; (not seen executing)
	asl a                       ; $E17E  ; (not seen executing)
	tay                         ; $E17F  ; (not seen executing)
	lda dat_E18D,y              ; $E180  ; (not seen executing)
	sta $25                     ; $E183  ; (not seen executing)
	lda dat_E18D+1,y            ; $E185  ; (not seen executing)
	sta $26                     ; $E188  ; (not seen executing)
	jmp ($0025)                 ; $E18A  ; (not seen executing)
dat_E18D:
	.word dat_E193, dat_E193+1, loc_E314
dat_E193:
	.word loc_C560
	.byte $B0, $A9, $80, $F0, $01, $60, $CD, $30, $06, $58, $E9, $40, $2A, $2A, $2A, $C8; $E195 unread
	.byte $D9, $B2, $E1, $85, $25, $D9, $B3, $E1, $85, $26, $6C, $25, $00, $BE, $E1, $F7; $E1A5 unread
	.byte $E1, $30, $E2, $69, $E2, $A2, $E2, $DB, $E2, $C9, $21, $8D, $06, $20, $C9, $08; $E1B5 unread
	.byte $8D, $06, $20, $CD, $08, $60, $8D, $07, $20, $CD, $09, $60, $8D, $07, $20, $CD; $E1C5 unread
	.byte $0A, $60, $8D, $07, $20, $C9, $21, $8D, $06, $20, $C9, $28, $8D, $06, $20, $CD; $E1D5 unread
	.byte $28, $60, $8D, $07, $20, $CD, $29, $60, $8D, $07, $20, $CD, $2A, $60, $8D, $07; $E1E5 unread
	.byte $20, $60, $C9, $21, $8D, $06, $20, $C9, $48, $8D, $06, $20, $CD, $48, $60, $8D; $E1F5 unread
	.byte $07, $20, $CD, $49, $60, $8D, $07, $20, $CD, $4A, $60, $8D, $07, $20, $C9, $21; $E205 unread
	.byte $8D, $06, $20, $C9, $68, $8D, $06, $20, $CD, $68, $60, $8D, $07, $20, $CD, $69; $E215 unread
	.byte $60, $8D, $07, $20, $CD, $6A, $60, $8D, $07, $20, $60, $C9, $21, $8D, $06, $20; $E225 unread
	.byte $C9, $88, $8D, $06, $20, $CD, $88, $60, $8D, $07, $20, $CD, $89, $60, $8D, $07; $E235 unread
	.byte $20, $CD, $8A, $60, $8D, $07, $20, $C9, $21, $8D, $06, $20, $C9, $A8, $8D, $06; $E245 unread
	.byte $20, $CD, $A8, $60, $8D, $07, $20, $CD, $A9, $60, $8D, $07, $20, $CD, $AA, $60; $E255 unread
	.byte $8D, $07, $20, $60, $C9, $21, $8D, $06, $20, $C9, $C8, $8D, $06, $20, $CD, $C8; $E265 unread
	.byte $60, $8D, $07, $20, $CD, $C9, $60, $8D, $07, $20, $CD, $CA, $60, $8D, $07, $20; $E275 unread
	.byte $C9, $21, $8D, $06, $20, $C9, $E8, $8D, $06, $20, $CD, $E8, $60, $8D, $07, $20; $E285 unread
	.byte $CD, $E9, $60, $8D, $07, $20, $CD, $EA, $60, $8D, $07, $20, $60, $C9, $22, $8D; $E295 unread
	.byte $06, $20, $C9, $08, $8D, $06, $20, $CD, $08, $61, $8D, $07, $20, $CD, $09, $61; $E2A5 unread
	.byte $8D, $07, $20, $CD, $0A, $61, $8D, $07, $20, $C9, $22, $8D, $06, $20, $C9, $28; $E2B5 unread
	.byte $8D, $06, $20, $CD, $28, $61, $8D, $07, $20, $CD, $29, $61, $8D, $07, $20, $CD; $E2C5 unread
	.byte $2A, $61, $8D, $07, $20, $60, $C9, $22, $8D, $06, $20, $C9, $48, $8D, $06, $20; $E2D5 unread
	.byte $CD, $48, $61, $8D, $07, $20, $CD, $49, $61, $8D, $07, $20, $CD, $4A, $61, $8D; $E2E5 unread
	.byte $07, $20, $C9, $22, $8D, $06, $20, $C9, $68, $8D, $06, $20, $CD, $68, $61, $8D; $E2F5 unread
	.byte $07, $20, $CD, $69, $61, $8D, $07, $20, $CD, $6A, $61, $8D, $07, $20, $60; $E305 unread
loc_E314:
	rts                         ; $E314  ; (not seen executing)
	.byte $2C, $45, $E1                                           ; $E315 unread

sub_E318:
	lda $44                     ; $E318
	asl a                       ; $E31A
	tay                         ; $E31B
	lda dat_E329,y              ; $E31C
	sta $25                     ; $E31F
	lda dat_E329+1,y            ; $E321
	sta $26                     ; $E324
	jmp ($0025)                 ; $E326
dat_E329:
	.word loc_E32F, loc_E4E2
	.byte $93, $E5                                                ; $E32D unread
loc_E32F:
	ldx #$00                    ; $E32F
loc_E331:
	lda $B0,x                   ; $E331
	bpl loc_E347                ; $E333
	txa                         ; $E335
	pha                         ; $E336
	jsr sub_E34D                ; $E337
	pla                         ; $E33A
	tax                         ; $E33B
	lda $B0,x                   ; $E33C
	bpl loc_E347                ; $E33E
	txa                         ; $E340
	pha                         ; $E341
	jsr sub_E406                ; $E342
	pla                         ; $E345
	tax                         ; $E346
loc_E347:
	inx                         ; $E347
	cpx #$05                    ; $E348
	bne loc_E331                ; $E34A
	rts                         ; $E34C

sub_E34D:
	cpx #$00                    ; $E34D
	beq loc_E352                ; $E34F
	rts                         ; $E351
loc_E352:
	lda #$3C                    ; $E352
	jsr sub_E000                ; $E354
	lda #$37                    ; $E357
	jsr $8B39                   ; $E359
	ldx $681C                   ; $E35C
	lda $6F12,x                 ; $E35F
	and #$10                    ; $E362
	beq loc_E368                ; $E364
	lsr $B0                     ; $E366
loc_E368:
	ldx $681C                   ; $E368
	lda $6F12,x                 ; $E36B
	lsr a                       ; $E36E
	lsr a                       ; $E36F
	and #$03                    ; $E370
	asl a                       ; $E372
	tax                         ; $E373
	lda dat_E3AE,x              ; $E374
	sta $25                     ; $E377
	lda dat_E3AE+1,x            ; $E379
	sta $26                     ; $E37C
	jsr sub_C963                ; $E37E
	jsr sub_E392                ; $E381
	ldx $681C                   ; $E384
	lda $6F12,x                 ; $E387
	and #$20                    ; $E38A
	beq loc_E391                ; $E38C
	jsr sub_E3B7                ; $E38E  ; (not seen executing)
loc_E391:
	rts                         ; $E391

sub_E392:
	ldy #$00                    ; $E392
loc_E394:
	jsr sub_E39D                ; $E394
	iny                         ; $E397
	cpy #$04                    ; $E398
	bne loc_E394                ; $E39A
	rts                         ; $E39C

sub_E39D:
	cpy $0730                   ; $E39D
	bne loc_E3A8                ; $E3A0
	lda #$80                    ; $E3A2
	sta a:$00B1,y               ; $E3A4
	rts                         ; $E3A7
loc_E3A8:
	lda #$00                    ; $E3A8
	sta a:$00B1,y               ; $E3AA
	rts                         ; $E3AD
dat_E3AE:
	.word loc_E3B6, sub_E3B7, loc_E3E4, loc_E3B6
loc_E3B6:
	rts                         ; $E3B6

sub_E3B7:
	jsr sub_E4DC                ; $E3B7  ; (not seen executing)
	clc                         ; $E3BA  ; (not seen executing)
	inc $0730                   ; $E3BB  ; (not seen executing)
	lda $0730                   ; $E3BE  ; (not seen executing)
	cmp #$04                    ; $E3C1  ; (not seen executing)
	bne loc_E3D0                ; $E3C3  ; (not seen executing)
	lda #$54                    ; $E3C5  ; (not seen executing)
	sta $0630                   ; $E3C7  ; (not seen executing)
	lda #$00                    ; $E3CA  ; (not seen executing)
	sta $0730                   ; $E3CC  ; (not seen executing)
	rts                         ; $E3CF  ; (not seen executing)
loc_E3D0:
	lda $0630                   ; $E3D0  ; (not seen executing)
	clc                         ; $E3D3  ; (not seen executing)
	adc #$10                    ; $E3D4  ; (not seen executing)
	sta $0630                   ; $E3D6  ; (not seen executing)
	lda #$00                    ; $E3D9  ; (not seen executing)
	sta $681B                   ; $E3DB  ; (not seen executing)
	lda #$00                    ; $E3DE  ; (not seen executing)
	sta $681C                   ; $E3E0  ; (not seen executing)
	rts                         ; $E3E3  ; (not seen executing)
loc_E3E4:
	jsr sub_E4DC                ; $E3E4  ; (not seen executing)
	dec $0730                   ; $E3E7  ; (not seen executing)
	lda $0730                   ; $E3EA  ; (not seen executing)
	cmp #$FF                    ; $E3ED  ; (not seen executing)
	bne loc_E3FC                ; $E3EF  ; (not seen executing)
	lda #$84                    ; $E3F1  ; (not seen executing)
	sta $0630                   ; $E3F3  ; (not seen executing)
	lda #$03                    ; $E3F6  ; (not seen executing)
	sta $0730                   ; $E3F8  ; (not seen executing)
	rts                         ; $E3FB  ; (not seen executing)
loc_E3FC:
	lda $0630                   ; $E3FC  ; (not seen executing)
	sec                         ; $E3FF  ; (not seen executing)
	sbc #$10                    ; $E400  ; (not seen executing)
	sta $0630                   ; $E402  ; (not seen executing)
	rts                         ; $E405  ; (not seen executing)

sub_E406:
	lda #$38                    ; $E406
	jsr sub_E000                ; $E408
loc_E40B:
	lda $0550,x                 ; $E40B
	asl a                       ; $E40E
	tay                         ; $E40F
	lda dat_E436,y              ; $E410
	sta $25                     ; $E413
	lda dat_E436+1,y            ; $E415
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
	jsr sub_F7D5                ; $E432
	rts                         ; $E435
dat_E436:
	.word dat_E442
	.byte $46, $E4                                                ; $E438 read
	.byte $47, $E4, $48, $E4, $49, $E4, $4A, $E4                  ; $E43A unread
dat_E442:
	.byte $00, $01, $02, $03, $04                                 ; $E442 read
	.byte $05, $06, $07, $01, $00                                 ; $E447 unread

sub_E44C:
	ldx $681C                   ; $E44C
	lda $6F10,x                 ; $E44F
	and #$01                    ; $E452
	beq loc_E459                ; $E454
	jsr sub_E4DB                ; $E456  ; (not seen executing)
loc_E459:
	ldx $681C                   ; $E459
	lda $6F10,x                 ; $E45C
	and #$02                    ; $E45F
	beq loc_E466                ; $E461
	jsr sub_E4DB                ; $E463  ; (not seen executing)
loc_E466:
	ldx $681C                   ; $E466
	lda $6F10,x                 ; $E469
	and #$04                    ; $E46C
	beq loc_E473                ; $E46E
	jsr sub_E4DB                ; $E470  ; (not seen executing)
loc_E473:
	ldx $681C                   ; $E473
	lda $6F10,x                 ; $E476
	and #$08                    ; $E479
	beq loc_E480                ; $E47B
	jsr sub_E4DB                ; $E47D  ; (not seen executing)
loc_E480:
	ldx $681C                   ; $E480
	lda $6F12,x                 ; $E483
	and #$10                    ; $E486
	beq loc_E48D                ; $E488
	jsr sub_E4A9                ; $E48A
loc_E48D:
	ldx $681C                   ; $E48D
	lda $6F12,x                 ; $E490
	and #$20                    ; $E493
	beq loc_E49A                ; $E495
	jsr sub_E4DB                ; $E497  ; (not seen executing)
loc_E49A:
	ldx $681C                   ; $E49A
	lda $6F12,x                 ; $E49D
	and #$80                    ; $E4A0
	beq loc_E4A7                ; $E4A2
	jsr sub_E4A8                ; $E4A4  ; (not seen executing)
loc_E4A7:
	rts                         ; $E4A7

sub_E4A8:
	rts                         ; $E4A8  ; (not seen executing)

sub_E4A9:
	lda $44                     ; $E4A9
	asl a                       ; $E4AB
	tay                         ; $E4AC
	lda dat_E4BA,y              ; $E4AD
	sta $16                     ; $E4B0
	lda dat_E4BA+1,y            ; $E4B2
	sta $17                     ; $E4B5
	jmp ($0016)                 ; $E4B7
dat_E4BA:
	.word loc_E4C0, loc_E4C6, loc_E4C0
loc_E4C0:
	lda #$01                    ; $E4C0
	sta $6820                   ; $E4C2
	rts                         ; $E4C5
loc_E4C6:
	lda $7F04                   ; $E4C6  ; (not seen executing)
	cmp #$01                    ; $E4C9  ; (not seen executing)
	bne loc_E4D5                ; $E4CB  ; (not seen executing)
	lda $0730                   ; $E4CD  ; (not seen executing)
	cmp #$03                    ; $E4D0  ; (not seen executing)
	beq loc_E4D5                ; $E4D2  ; (not seen executing)
	rts                         ; $E4D4  ; (not seen executing)
loc_E4D5:
	lda #$01                    ; $E4D5  ; (not seen executing)
	sta $6820                   ; $E4D7  ; (not seen executing)
	rts                         ; $E4DA  ; (not seen executing)

sub_E4DB:
	rts                         ; $E4DB  ; (not seen executing)

sub_E4DC:
	lda #$14                    ; $E4DC  ; (not seen executing)
	sta $77CD                   ; $E4DE  ; (not seen executing)
	rts                         ; $E4E1  ; (not seen executing)
loc_E4E2:
	ldx #$00                    ; $E4E2  ; (not seen executing)
	lda $B0                     ; $E4E4  ; (not seen executing)
	bpl loc_E4F6                ; $E4E6  ; (not seen executing)
	txa                         ; $E4E8  ; (not seen executing)
	pha                         ; $E4E9  ; (not seen executing)
	jsr sub_E4F7                ; $E4EA  ; (not seen executing)
	pla                         ; $E4ED  ; (not seen executing)
	tax                         ; $E4EE  ; (not seen executing)
	lda $B0,x                   ; $E4EF  ; (not seen executing)
	bpl loc_E4F6                ; $E4F1  ; (not seen executing)
	jsr sub_E58B                ; $E4F3  ; (not seen executing)
loc_E4F6:
	rts                         ; $E4F6  ; (not seen executing)

sub_E4F7:
	lda #$3C                    ; $E4F7  ; (not seen executing)
	jsr sub_E000                ; $E4F9  ; (not seen executing)
	lda #$17                    ; $E4FC  ; (not seen executing)
	jsr $8B39                   ; $E4FE  ; (not seen executing)
	lda $0730                   ; $E501  ; (not seen executing)
	cmp #$03                    ; $E504  ; (not seen executing)
	bne loc_E509                ; $E506  ; (not seen executing)
	rts                         ; $E508  ; (not seen executing)
loc_E509:
	jsr sub_E513                ; $E509  ; (not seen executing)
	jsr sub_E53B                ; $E50C  ; (not seen executing)
	jsr sub_E723                ; $E50F  ; (not seen executing)
	rts                         ; $E512  ; (not seen executing)

sub_E513:
	ldx $681C                   ; $E513  ; (not seen executing)
	lda $6F12,x                 ; $E516  ; (not seen executing)
	and #$80                    ; $E519  ; (not seen executing)
	beq loc_E53A                ; $E51B  ; (not seen executing)
	lda $05B0                   ; $E51D  ; (not seen executing)
	clc                         ; $E520  ; (not seen executing)
	adc #$08                    ; $E521  ; (not seen executing)
	sta $05B0                   ; $E523  ; (not seen executing)
	jsr sub_E56D                ; $E526  ; (not seen executing)
	lda #$00                    ; $E529  ; (not seen executing)
	sta $06F0                   ; $E52B  ; (not seen executing)
	inc $0730                   ; $E52E  ; (not seen executing)
	lda $0730                   ; $E531  ; (not seen executing)
	cmp #$03                    ; $E534  ; (not seen executing)
	bne loc_E53A                ; $E536  ; (not seen executing)
	lsr $B0                     ; $E538  ; (not seen executing)
loc_E53A:
	rts                         ; $E53A  ; (not seen executing)

sub_E53B:
	lda $6F12,x                 ; $E53B  ; (not seen executing)
	lsr a                       ; $E53E  ; (not seen executing)
	lsr a                       ; $E53F  ; (not seen executing)
	and #$03                    ; $E540  ; (not seen executing)
	asl a                       ; $E542  ; (not seen executing)
	tax                         ; $E543  ; (not seen executing)
	lda dat_E552,x              ; $E544  ; (not seen executing)
	sta $25                     ; $E547  ; (not seen executing)
	lda dat_E553,x              ; $E549  ; (not seen executing)
	sta $26                     ; $E54C  ; (not seen executing)
	jsr sub_C963                ; $E54E  ; (not seen executing)
	rts                         ; $E551  ; (not seen executing)
dat_E552:
	.byte $5A                                                     ; $E552 unread
dat_E553:
	.byte $E5, $5B, $E5, $76, $E5, $5A, $E5, $60, $40, $DC, $E4, $EE, $F0, $06, $CD, $F0; $E553 unread
	.byte $06, $A9, $1A, $B0, $05, $C9, $00, $8D, $F0, $06        ; $E563 unread

sub_E56D:
	ldy $0730                   ; $E56D  ; (not seen executing)
	lda $06F0                   ; $E570  ; (not seen executing)
	sta ($42),y                 ; $E573  ; (not seen executing)
	rts                         ; $E575  ; (not seen executing)
	.byte $40, $DC, $E4, $AE, $F0, $06, $CD, $F0, $06, $A9, $FF, $B0, $05, $C9, $19, $8D; $E576 unread
	.byte $F0, $06, $2C, $6D, $E5                                 ; $E586 unread

sub_E58B:
	lda #$39                    ; $E58B  ; (not seen executing)
	jsr sub_E000                ; $E58D  ; (not seen executing)
	jmp loc_E40B                ; $E590  ; (not seen executing)
	.byte $60                                                     ; $E593 unread

sub_E594:
	lda #$07                    ; $E594  ; (not seen executing)
	sta $7F00                   ; $E596  ; (not seen executing)
	sta $7F05                   ; $E599  ; (not seen executing)
	lda #$0A                    ; $E59C  ; (not seen executing)
	sta $7F01                   ; $E59E  ; (not seen executing)
	lda #$03                    ; $E5A1  ; (not seen executing)
	sta $7F02                   ; $E5A3  ; (not seen executing)
	lda #$07                    ; $E5A6  ; (not seen executing)
	sta $7F03                   ; $E5A8  ; (not seen executing)
	lda #$00                    ; $E5AB  ; (not seen executing)
	sta $7F04                   ; $E5AD  ; (not seen executing)
	lda #$00                    ; $E5B0  ; (not seen executing)
	sta $7F06                   ; $E5B2  ; (not seen executing)
	jsr sub_EDE4                ; $E5B5  ; (not seen executing)
	rts                         ; $E5B8  ; (not seen executing)

sub_E5B9:
	ldy #$3C                    ; $E5B9  ; (not seen executing)
	lda #$FF                    ; $E5BB  ; (not seen executing)
	sta $6400,y                 ; $E5BD  ; (not seen executing)
	iny                         ; $E5C0  ; (not seen executing)
	lda #$00                    ; $E5C1  ; (not seen executing)
	sta $6400,y                 ; $E5C3  ; (not seen executing)
	iny                         ; $E5C6  ; (not seen executing)
	sta $6400,y                 ; $E5C7  ; (not seen executing)
	lda $681C                   ; $E5CA  ; (not seen executing)
	beq loc_E5D3                ; $E5CD  ; (not seen executing)
	jsr sub_E5E2                ; $E5CF  ; (not seen executing)
	rts                         ; $E5D2  ; (not seen executing)
loc_E5D3:
	ldx #$06                    ; $E5D3  ; (not seen executing)
	ldy #$3F                    ; $E5D5  ; (not seen executing)
loc_E5D7:
	lda $6826,x                 ; $E5D7  ; (not seen executing)
	sta $6400,y                 ; $E5DA  ; (not seen executing)
	iny                         ; $E5DD  ; (not seen executing)
	dex                         ; $E5DE  ; (not seen executing)
	bne loc_E5D7                ; $E5DF  ; (not seen executing)
	rts                         ; $E5E1  ; (not seen executing)

sub_E5E2:
	ldx #$06                    ; $E5E2  ; (not seen executing)
	ldy #$3F                    ; $E5E4  ; (not seen executing)
loc_E5E6:
	lda $682E,x                 ; $E5E6  ; (not seen executing)
	sta $6400,y                 ; $E5E9  ; (not seen executing)
	iny                         ; $E5EC  ; (not seen executing)
	dex                         ; $E5ED  ; (not seen executing)
	bne loc_E5E6                ; $E5EE  ; (not seen executing)
	rts                         ; $E5F0  ; (not seen executing)

sub_E5F1:
	lda $7F15                   ; $E5F1  ; (not seen executing)
	beq loc_E5FA                ; $E5F4  ; (not seen executing)
	jsr sub_E656                ; $E5F6  ; (not seen executing)
	rts                         ; $E5F9  ; (not seen executing)
loc_E5FA:
	lda #$01                    ; $E5FA  ; (not seen executing)
	sta $7F15                   ; $E5FC  ; (not seen executing)
	ldy #$00                    ; $E5FF  ; (not seen executing)
loc_E601:
	lda dat_E610,y              ; $E601  ; (not seen executing)
	sta $6400,y                 ; $E604  ; (not seen executing)
	iny                         ; $E607  ; (not seen executing)
	cpy #$46                    ; $E608  ; (not seen executing)
	bne loc_E601                ; $E60A  ; (not seen executing)
	jsr sub_E656                ; $E60C  ; (not seen executing)
	rts                         ; $E60F  ; (not seen executing)
dat_E610:
	.byte $19, $17, $07, $00, $00, $01, $00, $00                  ; $E610 unread
loc_E618:
	brk                         ; $E618  ; (not seen executing)
	.byte $00, $19, $17, $07, $00, $00, $01, $01, $00, $00, $00, $19, $17, $07, $00, $00; $E619 unread
	.byte $01, $01, $01, $01, $00, $19, $17, $07, $00, $00, $01, $01, $01, $01, $01, $19; $E629 unread
	.byte $17, $07, $00, $00, $01, $01, $02, $00, $00, $19, $17, $07, $00, $00, $01, $01; $E639 unread
	.byte $03, $00, $00, $FF, $00, $00, $00, $00, $00, $00, $00, $00, $00; $E649 unread

sub_E656:
	lda #$39                    ; $E656  ; (not seen executing)
	jsr sub_E000                ; $E658  ; (not seen executing)
	ldy #$01                    ; $E65B  ; (not seen executing)
	lda #$8A                    ; $E65D  ; (not seen executing)
	sta $16                     ; $E65F  ; (not seen executing)
	lda #$E6                    ; $E661  ; (not seen executing)
	sta $17                     ; $E663  ; (not seen executing)
	lda ($16),y                 ; $E665  ; (not seen executing)
	sta $1A                     ; $E667  ; (not seen executing)
	iny                         ; $E669  ; (not seen executing)
	lda ($16),y                 ; $E66A  ; (not seen executing)
	sta $1B                     ; $E66C  ; (not seen executing)
	iny                         ; $E66E  ; (not seen executing)
	lda ($16),y                 ; $E66F  ; (not seen executing)
	sta $1C                     ; $E671  ; (not seen executing)
	iny                         ; $E673  ; (not seen executing)
	lda ($16),y                 ; $E674  ; (not seen executing)
	sta $1D                     ; $E676  ; (not seen executing)
	iny                         ; $E678  ; (not seen executing)
	lda ($16),y                 ; $E679  ; (not seen executing)
	sta $1E                     ; $E67B  ; (not seen executing)
	iny                         ; $E67D  ; (not seen executing)
	lda ($16),y                 ; $E67E  ; (not seen executing)
	sta $1F                     ; $E680  ; (not seen executing)
	lda #$00                    ; $E682  ; (not seen executing)
	sta $0F                     ; $E684  ; (not seen executing)
	jsr CopyBytesAddBrightness  ; $E686  ; (not seen executing)
	rts                         ; $E689  ; (not seen executing)
	.byte $09, $04, $81, $00, $60, $80, $01, $FF                  ; $E68A unread

sub_E692:
	lda #$07                    ; $E692  ; (not seen executing)
	sta $7F00                   ; $E694  ; (not seen executing)
	sta $7F05                   ; $E697  ; (not seen executing)
	lda #$0A                    ; $E69A  ; (not seen executing)
	sta $7F01                   ; $E69C  ; (not seen executing)
	lda #$03                    ; $E69F  ; (not seen executing)
	sta $7F02                   ; $E6A1  ; (not seen executing)
	lda #$07                    ; $E6A4  ; (not seen executing)
	sta $7F03                   ; $E6A6  ; (not seen executing)
	lda #$00                    ; $E6A9  ; (not seen executing)
	sta $7F04                   ; $E6AB  ; (not seen executing)
	lda #$00                    ; $E6AE  ; (not seen executing)
	sta $7F06                   ; $E6B0  ; (not seen executing)
	jmp loc_E6B6                ; $E6B3  ; (not seen executing)
loc_E6B6:
	lda #$00                    ; $E6B6  ; (not seen executing)
	sta $10                     ; $E6B8  ; (not seen executing)
	lda #$64                    ; $E6BA  ; (not seen executing)
	sta $11                     ; $E6BC  ; (not seen executing)
loc_E6BE:
	ldy #$00                    ; $E6BE  ; (not seen executing)
	lda ($10),y                 ; $E6C0  ; (not seen executing)
	cmp #$FF                    ; $E6C2  ; (not seen executing)
	bne loc_E6CA                ; $E6C4  ; (not seen executing)
	jsr sub_E6E8                ; $E6C6  ; (not seen executing)
	rts                         ; $E6C9  ; (not seen executing)
loc_E6CA:
	lda $10                     ; $E6CA  ; (not seen executing)
	clc                         ; $E6CC  ; (not seen executing)
	adc $7F01                   ; $E6CD  ; (not seen executing)
	sta $10                     ; $E6D0  ; (not seen executing)
	lda $11                     ; $E6D2  ; (not seen executing)
	adc #$00                    ; $E6D4  ; (not seen executing)
	sta $11                     ; $E6D6  ; (not seen executing)
	dec $7F05                   ; $E6D8  ; (not seen executing)
	lda $7F05                   ; $E6DB  ; (not seen executing)
	cmp #$01                    ; $E6DE  ; (not seen executing)
	bne loc_E6BE                ; $E6E0  ; (not seen executing)
	lda #$00                    ; $E6E2  ; (not seen executing)
	sta $7F04                   ; $E6E4  ; (not seen executing)
	rts                         ; $E6E7  ; (not seen executing)

sub_E6E8:
	lda #$00                    ; $E6E8  ; (not seen executing)
	sta $42                     ; $E6EA  ; (not seen executing)
	lda #$64                    ; $E6EC  ; (not seen executing)
	sta $43                     ; $E6EE  ; (not seen executing)
	lda $7F00                   ; $E6F0  ; (not seen executing)
	sec                         ; $E6F3  ; (not seen executing)
	sbc $7F05                   ; $E6F4  ; (not seen executing)
	pha                         ; $E6F7  ; (not seen executing)
	asl a                       ; $E6F8  ; (not seen executing)
	asl a                       ; $E6F9  ; (not seen executing)
	asl a                       ; $E6FA  ; (not seen executing)
	asl a                       ; $E6FB  ; (not seen executing)
	clc                         ; $E6FC  ; (not seen executing)
	adc #$40                    ; $E6FD  ; (not seen executing)
	sta $0630                   ; $E6FF  ; (not seen executing)
	pla                         ; $E702  ; (not seen executing)
	tax                         ; $E703  ; (not seen executing)
	beq loc_E70E                ; $E704  ; (not seen executing)
	lda #$00                    ; $E706  ; (not seen executing)
loc_E708:
	clc                         ; $E708  ; (not seen executing)
	adc #$0A                    ; $E709  ; (not seen executing)
	dex                         ; $E70B  ; (not seen executing)
	bne loc_E708                ; $E70C  ; (not seen executing)
loc_E70E:
	sta $26                     ; $E70E  ; (not seen executing)
	lda $42                     ; $E710  ; (not seen executing)
	clc                         ; $E712  ; (not seen executing)
	adc $26                     ; $E713  ; (not seen executing)
	sta $42                     ; $E715  ; (not seen executing)
	lda $43                     ; $E717  ; (not seen executing)
	adc #$00                    ; $E719  ; (not seen executing)
	sta $43                     ; $E71B  ; (not seen executing)
	lda #$01                    ; $E71D  ; (not seen executing)
	sta $7F04                   ; $E71F  ; (not seen executing)
	rts                         ; $E722  ; (not seen executing)

sub_E723:
	lda #$00                    ; $E723  ; (not seen executing)
	clc                         ; $E725  ; (not seen executing)
	adc #$08                    ; $E726  ; (not seen executing)
	sta $14                     ; $E728  ; (not seen executing)
	lda #$60                    ; $E72A  ; (not seen executing)
	sta $15                     ; $E72C  ; (not seen executing)
	lda #$00                    ; $E72E  ; (not seen executing)
	sta $10                     ; $E730  ; (not seen executing)
	lda #$64                    ; $E732  ; (not seen executing)
	sta $11                     ; $E734  ; (not seen executing)
loc_E736:
	lda $14                     ; $E736  ; (not seen executing)
	sta $16                     ; $E738  ; (not seen executing)
	lda $15                     ; $E73A  ; (not seen executing)
	sta $17                     ; $E73C  ; (not seen executing)
	lda $10                     ; $E73E  ; (not seen executing)
	sta $12                     ; $E740  ; (not seen executing)
	lda $11                     ; $E742  ; (not seen executing)
	sta $13                     ; $E744  ; (not seen executing)
	txa                         ; $E746  ; (not seen executing)
	pha                         ; $E747  ; (not seen executing)
	jsr sub_E770                ; $E748  ; (not seen executing)
	jsr sub_E7A1                ; $E74B  ; (not seen executing)
	pla                         ; $E74E  ; (not seen executing)
	tax                         ; $E74F  ; (not seen executing)
	lda $14                     ; $E750  ; (not seen executing)
	clc                         ; $E752  ; (not seen executing)
	adc #$40                    ; $E753  ; (not seen executing)
	sta $14                     ; $E755  ; (not seen executing)
	lda $15                     ; $E757  ; (not seen executing)
	adc #$00                    ; $E759  ; (not seen executing)
	sta $15                     ; $E75B  ; (not seen executing)
	lda $10                     ; $E75D  ; (not seen executing)
	clc                         ; $E75F  ; (not seen executing)
	adc #$0A                    ; $E760  ; (not seen executing)
	sta $10                     ; $E762  ; (not seen executing)
	lda $11                     ; $E764  ; (not seen executing)
	adc #$00                    ; $E766  ; (not seen executing)
	sta $11                     ; $E768  ; (not seen executing)
	inx                         ; $E76A  ; (not seen executing)
	cpx #$07                    ; $E76B  ; (not seen executing)
	bne loc_E736                ; $E76D  ; (not seen executing)
	rts                         ; $E76F  ; (not seen executing)

sub_E770:
	ldy #$00                    ; $E770  ; (not seen executing)
	lda ($12),y                 ; $E772  ; (not seen executing)
	cmp #$FF                    ; $E774  ; (not seen executing)
	bne loc_E77C                ; $E776  ; (not seen executing)
	jsr sub_E78F                ; $E778  ; (not seen executing)
	rts                         ; $E77B  ; (not seen executing)
loc_E77C:
	tax                         ; $E77C  ; (not seen executing)
	jsr sub_E814                ; $E77D  ; (not seen executing)
	iny                         ; $E780  ; (not seen executing)
	lda ($12),y                 ; $E781  ; (not seen executing)
	tax                         ; $E783  ; (not seen executing)
	jsr sub_E814                ; $E784  ; (not seen executing)
	iny                         ; $E787  ; (not seen executing)
	lda ($12),y                 ; $E788  ; (not seen executing)
	tax                         ; $E78A  ; (not seen executing)
	jsr sub_E814                ; $E78B  ; (not seen executing)
	rts                         ; $E78E  ; (not seen executing)

sub_E78F:
	ldx #$00                    ; $E78F  ; (not seen executing)
	jsr sub_E814                ; $E791  ; (not seen executing)
	iny                         ; $E794  ; (not seen executing)
	ldx #$00                    ; $E795  ; (not seen executing)
	jsr sub_E814                ; $E797  ; (not seen executing)
	iny                         ; $E79A  ; (not seen executing)
	ldx #$00                    ; $E79B  ; (not seen executing)
	jsr sub_E814                ; $E79D  ; (not seen executing)
	rts                         ; $E7A0  ; (not seen executing)

sub_E7A1:
	iny                         ; $E7A1  ; (not seen executing)
	lda ($12),y                 ; $E7A2  ; (not seen executing)
	tax                         ; $E7A4  ; (not seen executing)
	jsr sub_E7D3                ; $E7A5  ; (not seen executing)
	iny                         ; $E7A8  ; (not seen executing)
	lda ($12),y                 ; $E7A9  ; (not seen executing)
	tax                         ; $E7AB  ; (not seen executing)
	jsr sub_E7D3                ; $E7AC  ; (not seen executing)
	iny                         ; $E7AF  ; (not seen executing)
	lda ($12),y                 ; $E7B0  ; (not seen executing)
	tax                         ; $E7B2  ; (not seen executing)
	jsr sub_E7D3                ; $E7B3  ; (not seen executing)
	iny                         ; $E7B6  ; (not seen executing)
	lda ($12),y                 ; $E7B7  ; (not seen executing)
	tax                         ; $E7B9  ; (not seen executing)
	jsr sub_E7D3                ; $E7BA  ; (not seen executing)
	iny                         ; $E7BD  ; (not seen executing)
	lda ($12),y                 ; $E7BE  ; (not seen executing)
	tax                         ; $E7C0  ; (not seen executing)
	jsr sub_E7D3                ; $E7C1  ; (not seen executing)
	iny                         ; $E7C4  ; (not seen executing)
	lda ($12),y                 ; $E7C5  ; (not seen executing)
	tax                         ; $E7C7  ; (not seen executing)
	jsr sub_E7D3                ; $E7C8  ; (not seen executing)
	iny                         ; $E7CB  ; (not seen executing)
	lda ($12),y                 ; $E7CC  ; (not seen executing)
	tax                         ; $E7CE  ; (not seen executing)
	jsr sub_E7D3                ; $E7CF  ; (not seen executing)
	rts                         ; $E7D2  ; (not seen executing)

sub_E7D3:
	tya                         ; $E7D3  ; (not seen executing)
	pha                         ; $E7D4  ; (not seen executing)
	txa                         ; $E7D5  ; (not seen executing)
	asl a                       ; $E7D6  ; (not seen executing)
	tay                         ; $E7D7  ; (not seen executing)
	lda dat_E7FE,y              ; $E7D8  ; (not seen executing)
	sta $25                     ; $E7DB  ; (not seen executing)
	lda dat_E7FF,y              ; $E7DD  ; (not seen executing)
	sta $26                     ; $E7E0  ; (not seen executing)
	pla                         ; $E7E2  ; (not seen executing)
	tay                         ; $E7E3  ; (not seen executing)
	pha                         ; $E7E4  ; (not seen executing)
	clc                         ; $E7E5  ; (not seen executing)
	adc #$08                    ; $E7E6  ; (not seen executing)
	tay                         ; $E7E8  ; (not seen executing)
	lda $25                     ; $E7E9  ; (not seen executing)
	sta ($16),y                 ; $E7EB  ; (not seen executing)
	pla                         ; $E7ED  ; (not seen executing)
	tay                         ; $E7EE  ; (not seen executing)
	pha                         ; $E7EF  ; (not seen executing)
	clc                         ; $E7F0  ; (not seen executing)
	adc #$08                    ; $E7F1  ; (not seen executing)
	clc                         ; $E7F3  ; (not seen executing)
	adc #$20                    ; $E7F4  ; (not seen executing)
	tay                         ; $E7F6  ; (not seen executing)
	lda $26                     ; $E7F7  ; (not seen executing)
	sta ($16),y                 ; $E7F9  ; (not seen executing)
	pla                         ; $E7FB  ; (not seen executing)
	tay                         ; $E7FC  ; (not seen executing)
	rts                         ; $E7FD  ; (not seen executing)
dat_E7FE:
	.byte $10                                                     ; $E7FE unread
dat_E7FF:
	.byte $0F, $01, $03, $02, $04, $05, $07, $06, $08, $09, $07, $0A, $0B, $0C, $0E, $0D; $E7FF unread
	.byte $0F, $10, $11, $00, $12                                 ; $E80F unread

sub_E814:
	tya                         ; $E814  ; (not seen executing)
	pha                         ; $E815  ; (not seen executing)
	txa                         ; $E816  ; (not seen executing)
	tay                         ; $E817  ; (not seen executing)
	lda dat_E835,y              ; $E818  ; (not seen executing)
	sta $25                     ; $E81B  ; (not seen executing)
	lda dat_E84F,y              ; $E81D  ; (not seen executing)
	sta $26                     ; $E820  ; (not seen executing)
	pla                         ; $E822  ; (not seen executing)
	pha                         ; $E823  ; (not seen executing)
	tay                         ; $E824  ; (not seen executing)
	lda $25                     ; $E825  ; (not seen executing)
	sta ($16),y                 ; $E827  ; (not seen executing)
	tya                         ; $E829  ; (not seen executing)
	clc                         ; $E82A  ; (not seen executing)
	adc #$20                    ; $E82B  ; (not seen executing)
	tay                         ; $E82D  ; (not seen executing)
	lda $26                     ; $E82E  ; (not seen executing)
	sta ($16),y                 ; $E830  ; (not seen executing)
	pla                         ; $E832  ; (not seen executing)
	tay                         ; $E833  ; (not seen executing)
	rts                         ; $E834  ; (not seen executing)
dat_E835:
	.byte $13, $14, $17, $18, $1B, $1B, $17, $1E, $20, $21, $24, $25, $27, $28, $2B, $14; $E835 unread
	.byte $2B, $14, $2E, $20, $30, $31, $34, $35, $38, $39        ; $E845 unread
dat_E84F:
	.byte $15, $16, $19, $1A, $1C, $1D, $1F, $15, $22, $23, $26, $1C, $29, $2A, $2C, $1D; $E84F unread
	.byte $2D, $26, $23, $2F, $32, $33, $36, $37, $2F, $3A        ; $E85F unread

sub_E869:
	lsr $B0                     ; $E869
	lsr $B1                     ; $E86B
	lsr $B2                     ; $E86D
	lsr $B3                     ; $E86F
	lsr $B4                     ; $E871
	lda $0730                   ; $E873
	asl a                       ; $E876
	tay                         ; $E877
	lda dat_E885,y              ; $E878
	sta $10                     ; $E87B
	lda dat_E885+1,y            ; $E87D
	sta $11                     ; $E880
	jmp ($0010)                 ; $E882
dat_E885:
	.word loc_E88D, loc_E899, loc_E8A5
	.byte $AE, $E8                                                ; $E88B unread
loc_E88D:
	lda #$00                    ; $E88D
	sta $681B                   ; $E88F
	lda #$00                    ; $E892
	sta $681C                   ; $E894
	clc                         ; $E897
	rts                         ; $E898
loc_E899:
	lda #$01                    ; $E899  ; (not seen executing)
	sta $681B                   ; $E89B  ; (not seen executing)
	lda #$00                    ; $E89E  ; (not seen executing)
	sta $681C                   ; $E8A0  ; (not seen executing)
	clc                         ; $E8A3  ; (not seen executing)
	rts                         ; $E8A4  ; (not seen executing)
loc_E8A5:
	lda #$01                    ; $E8A5  ; (not seen executing)
	sta $44                     ; $E8A7  ; (not seen executing)
	jsr sub_C010                ; $E8A9  ; (not seen executing)
	sec                         ; $E8AC  ; (not seen executing)
	rts                         ; $E8AD  ; (not seen executing)
	.byte $2C, $E9, $F6, $C2, $00, $C9, $00, $9D, $26, $68, $E8, $E0, $10, $B0, $F8, $C9; $E8AE unread
	.byte $F0, $8D, $3C, $64, $C9, $00, $C0, $3D, $99, $00, $64, $A8, $A0, $46, $B0, $F8; $E8BE unread
	.byte $60, $28, $18, $CD, $24, $68, $2A, $2A, $2A, $85, $2E, $68, $18, $65, $2E, $60; $E8CE unread

sub_E8DE:
	jsr sub_E8E5                ; $E8DE
	jsr sub_E8F5                ; $E8E1
	rts                         ; $E8E4

sub_E8E5:
	lda $681B                   ; $E8E5
	bne loc_E8EE                ; $E8E8
	jsr sub_E939                ; $E8EA
	rts                         ; $E8ED
loc_E8EE:
	jsr sub_E905                ; $E8EE  ; (not seen executing)
	jsr sub_E939                ; $E8F1  ; (not seen executing)
	rts                         ; $E8F4  ; (not seen executing)

sub_E8F5:
	lda $681B                   ; $E8F5
	bne loc_E8FE                ; $E8F8
	jsr sub_E9A1                ; $E8FA
	rts                         ; $E8FD
loc_E8FE:
	jsr sub_E96D                ; $E8FE  ; (not seen executing)
	jsr sub_E9A1                ; $E901  ; (not seen executing)
	rts                         ; $E904  ; (not seen executing)

sub_E905:
	lda #$2C                    ; $E905  ; (not seen executing)
	sta PPUADDR                 ; $E907  ; (not seen executing)
	lda #$54                    ; $E90A  ; (not seen executing)
	sta PPUADDR                 ; $E90C  ; (not seen executing)
	tsx                         ; $E90F  ; (not seen executing)
	stx $EF                     ; $E910  ; (not seen executing)
	ldx #$57                    ; $E912  ; (not seen executing)
	txs                         ; $E914  ; (not seen executing)
	pla                         ; $E915  ; (not seen executing)
	sta PPUDATA                 ; $E916  ; (not seen executing)
	pla                         ; $E919  ; (not seen executing)
	sta PPUDATA                 ; $E91A  ; (not seen executing)
	pla                         ; $E91D  ; (not seen executing)
	sta PPUDATA                 ; $E91E  ; (not seen executing)
	pla                         ; $E921  ; (not seen executing)
	sta PPUDATA                 ; $E922  ; (not seen executing)
	pla                         ; $E925  ; (not seen executing)
	sta PPUDATA                 ; $E926  ; (not seen executing)
	pla                         ; $E929  ; (not seen executing)
	sta PPUDATA                 ; $E92A  ; (not seen executing)
	pla                         ; $E92D  ; (not seen executing)
	sta PPUDATA                 ; $E92E  ; (not seen executing)
	pla                         ; $E931  ; (not seen executing)
	sta PPUDATA                 ; $E932  ; (not seen executing)
	ldx $EF                     ; $E935  ; (not seen executing)
	txs                         ; $E937  ; (not seen executing)
	rts                         ; $E938  ; (not seen executing)

sub_E939:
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

sub_E96D:
	lda #$2C                    ; $E96D  ; (not seen executing)
	sta PPUADDR                 ; $E96F  ; (not seen executing)
	lda #$37                    ; $E972  ; (not seen executing)
	sta PPUADDR                 ; $E974  ; (not seen executing)
	tsx                         ; $E977  ; (not seen executing)
	stx $EF                     ; $E978  ; (not seen executing)
	ldx #$47                    ; $E97A  ; (not seen executing)
	txs                         ; $E97C  ; (not seen executing)
	pla                         ; $E97D  ; (not seen executing)
	sta PPUDATA                 ; $E97E  ; (not seen executing)
	pla                         ; $E981  ; (not seen executing)
	sta PPUDATA                 ; $E982  ; (not seen executing)
	pla                         ; $E985  ; (not seen executing)
	sta PPUDATA                 ; $E986  ; (not seen executing)
	pla                         ; $E989  ; (not seen executing)
	sta PPUDATA                 ; $E98A  ; (not seen executing)
	pla                         ; $E98D  ; (not seen executing)
	sta PPUDATA                 ; $E98E  ; (not seen executing)
	pla                         ; $E991  ; (not seen executing)
	sta PPUDATA                 ; $E992  ; (not seen executing)
	pla                         ; $E995  ; (not seen executing)
	sta PPUDATA                 ; $E996  ; (not seen executing)
	pla                         ; $E999  ; (not seen executing)
	sta PPUDATA                 ; $E99A  ; (not seen executing)
	ldx $EF                     ; $E99D  ; (not seen executing)
	txs                         ; $E99F  ; (not seen executing)
	rts                         ; $E9A0  ; (not seen executing)

sub_E9A1:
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

sub_E9D5:
	lda $681B                   ; $E9D5
	bne loc_E9E1                ; $E9D8
	jsr sub_EA04                ; $E9DA
	jsr sub_EA32                ; $E9DD
	rts                         ; $E9E0
loc_E9E1:
	jsr sub_EA04                ; $E9E1  ; (not seen executing)
	jsr sub_EA32                ; $E9E4  ; (not seen executing)
	jsr sub_EA1B                ; $E9E7  ; (not seen executing)
	jsr sub_EA6B                ; $E9EA  ; (not seen executing)
	rts                         ; $E9ED  ; (not seen executing)
	.byte $C9, $46, $8D, $50, $01, $C9, $47, $8D, $51, $01, $60, $C9, $46, $8D, $58, $01; $E9EE unread
	.byte $C9, $48                                                ; $E9FE unread
	.byte $8D, $59, $01, $60                                      ; $EA00 read

sub_EA04:
	ldx #$00                    ; $EA04
	ldy #$07                    ; $EA06
loc_EA08:
	tya                         ; $EA08
	pha                         ; $EA09
	lda $6826,y                 ; $EA0A
	tay                         ; $EA0D
	lda dat_EAA6,y              ; $EA0E
	sta $0150,x                 ; $EA11
	pla                         ; $EA14
	tay                         ; $EA15
	inx                         ; $EA16
	dey                         ; $EA17
	bpl loc_EA08                ; $EA18
	rts                         ; $EA1A
sub_EA1B:
	.byte $C2, $00, $C0, $07, $98, $28, $D9, $2E, $68, $C8, $D9, $A6, $EA, $9D, $58, $01; $EA1B read
	.byte $68, $C8, $E8, $88, $10, $EE, $60                       ; $EA2B read

sub_EA32:
	lda lives                   ; $EA32
	and #$80                    ; $EA35
	beq loc_EA46                ; $EA37
	.byte $C0, $00, $C9, $40, $99, $40, $01, $A8, $A0, $08, $B0, $F6, $60; $EA39 read
loc_EA46:
	lda lives                   ; $EA46
	cmp #$00                    ; $EA49
	bne loc_EA50                ; $EA4B
	.byte $2C, $39, $EA                                           ; $EA4D read
loc_EA50:
	ldy #$00                    ; $EA50
loc_EA52:
	lda #$43                    ; $EA52
	sta $0140,y                 ; $EA54
	iny                         ; $EA57
	cpy lives                   ; $EA58
	bne loc_EA52                ; $EA5B
loc_EA5D:
	cpy #$08                    ; $EA5D
	bcc loc_EA62                ; $EA5F
	rts                         ; $EA61
loc_EA62:
	lda #$40                    ; $EA62
	sta $0140,y                 ; $EA64
	iny                         ; $EA67
	jmp loc_EA5D                ; $EA68

sub_EA6B:
	lda lives+1                 ; $EA6B  ; (not seen executing)
	and #$80                    ; $EA6E  ; (not seen executing)
	beq loc_EA7F                ; $EA70  ; (not seen executing)
loc_EA72:
	ldy #$00                    ; $EA72  ; (not seen executing)
loc_EA74:
	lda #$40                    ; $EA74  ; (not seen executing)
	sta $0148,y                 ; $EA76  ; (not seen executing)
	iny                         ; $EA79  ; (not seen executing)
	cpy #$08                    ; $EA7A  ; (not seen executing)
	bne loc_EA74                ; $EA7C  ; (not seen executing)
	rts                         ; $EA7E  ; (not seen executing)
loc_EA7F:
	lda lives+1                 ; $EA7F  ; (not seen executing)
	cmp #$00                    ; $EA82  ; (not seen executing)
	bne loc_EA89                ; $EA84  ; (not seen executing)
	jmp loc_EA72                ; $EA86  ; (not seen executing)
loc_EA89:
	ldy #$00                    ; $EA89  ; (not seen executing)
loc_EA8B:
	lda #$43                    ; $EA8B  ; (not seen executing)
	sta $0148,y                 ; $EA8D  ; (not seen executing)
	iny                         ; $EA90  ; (not seen executing)
	cpy lives+1                 ; $EA91  ; (not seen executing)
	bne loc_EA8B                ; $EA94  ; (not seen executing)
loc_EA96:
	cpy #$08                    ; $EA96  ; (not seen executing)
	bcc loc_EA9B                ; $EA98  ; (not seen executing)
	rts                         ; $EA9A  ; (not seen executing)
loc_EA9B:
	lda #$40                    ; $EA9B  ; (not seen executing)
	sta $0148,y                 ; $EA9D  ; (not seen executing)
	iny                         ; $EAA0  ; (not seen executing)
	jmp loc_EA96                ; $EAA1  ; (not seen executing)
	.byte $43, $60                                                ; $EAA4 unread
dat_EAA6:
	.byte $45                                                     ; $EAA6 read
	.byte $46, $47, $48, $49, $4A, $4B, $4C, $4D, $4E             ; $EAA7 unread

sub_EAB0:
	jsr sub_EC61                ; $EAB0
	lda $681B                   ; $EAB3
	bne loc_EABC                ; $EAB6
	jsr sub_EC18                ; $EAB8
	rts                         ; $EABB
loc_EABC:
	jsr sub_EC47                ; $EABC  ; (not seen executing)
	rts                         ; $EABF  ; (not seen executing)
dat_EAC0:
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
dat_EB60:
	.byte $AA, $AA, $AA, $AA, $AA, $AA, $AA, $AA, $AA, $AA, $AA, $AA, $AA, $AA, $AA, $AA; $EB60 read
	.byte $AA, $AA, $AA, $AA, $AA, $AA, $AA, $AA                  ; $EB70 read
dat_EB78:
	.byte $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40; $EB78 unread
	.byte $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40; $EB88 unread
	.byte $40, $40, $41, $42, $40, $43, $43, $43, $43, $40, $40, $40, $40, $40, $40, $40; $EB98 unread
	.byte $40, $40, $40, $40, $44, $42, $40, $43, $43, $43, $43, $40, $40, $40, $40, $40; $EBA8 unread
	.byte $40, $40, $45, $45, $45, $45, $45, $45, $45, $45, $40, $40, $40, $40, $40, $40; $EBB8 unread
	.byte $40, $40, $40, $40, $45, $45, $45, $45, $45, $45, $45, $45, $40, $40, $40, $40; $EBC8 unread
	.byte $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40; $EBD8 unread
	.byte $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40; $EBE8 unread
	.byte $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40; $EBF8 unread
	.byte $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40, $40; $EC08 unread

sub_EC18:
	lda #$2C                    ; $EC18
	sta PPUADDR                 ; $EC1A
	lda #$00                    ; $EC1D
	sta PPUADDR                 ; $EC1F
	ldx #$00                    ; $EC22
loc_EC24:
	lda dat_EAC0,x              ; $EC24
	sta PPUDATA                 ; $EC27
	inx                         ; $EC2A
	cpx #$A0                    ; $EC2B
	bne loc_EC24                ; $EC2D
loc_EC2F:
	lda #$2F                    ; $EC2F
	sta PPUADDR                 ; $EC31
	lda #$C0                    ; $EC34
	sta PPUADDR                 ; $EC36
	ldx #$00                    ; $EC39
loc_EC3B:
	lda dat_EB60,x              ; $EC3B
	sta PPUDATA                 ; $EC3E
	inx                         ; $EC41
	cpx #$18                    ; $EC42
	bne loc_EC3B                ; $EC44
	rts                         ; $EC46

sub_EC47:
	lda #$2C                    ; $EC47  ; (not seen executing)
	sta PPUADDR                 ; $EC49  ; (not seen executing)
	lda #$00                    ; $EC4C  ; (not seen executing)
	sta PPUADDR                 ; $EC4E  ; (not seen executing)
	ldx #$00                    ; $EC51  ; (not seen executing)
loc_EC53:
	lda dat_EB78,x              ; $EC53  ; (not seen executing)
	sta PPUDATA                 ; $EC56  ; (not seen executing)
	inx                         ; $EC59  ; (not seen executing)
	cpx #$A0                    ; $EC5A  ; (not seen executing)
	bne loc_EC53                ; $EC5C  ; (not seen executing)
	jmp loc_EC2F                ; $EC5E  ; (not seen executing)

sub_EC61:
	lda $681B                   ; $EC61
	cmp #$01                    ; $EC64
	bne loc_EC6C                ; $EC66
	jsr sub_EC7F                ; $EC68  ; (not seen executing)
	rts                         ; $EC6B  ; (not seen executing)
loc_EC6C:
	ldx #$00                    ; $EC6C
loc_EC6E:
	lda dat_EC98,x              ; $EC6E
	sta $0140,x                 ; $EC71
	lda #$00                    ; $EC74
	sta $0150,x                 ; $EC76
	inx                         ; $EC79
	cpx #$08                    ; $EC7A
	bne loc_EC6E                ; $EC7C
	rts                         ; $EC7E

sub_EC7F:
	ldx #$00                    ; $EC7F  ; (not seen executing)
loc_EC81:
	lda dat_EC98,x              ; $EC81  ; (not seen executing)
	sta $0140,x                 ; $EC84  ; (not seen executing)
	sta $0148,x                 ; $EC87  ; (not seen executing)
	lda #$00                    ; $EC8A  ; (not seen executing)
	sta $0150,x                 ; $EC8C  ; (not seen executing)
	sta $0158,x                 ; $EC8F  ; (not seen executing)
	inx                         ; $EC92  ; (not seen executing)
	cpx #$08                    ; $EC93  ; (not seen executing)
	bne loc_EC81                ; $EC95  ; (not seen executing)
	rts                         ; $EC97  ; (not seen executing)
dat_EC98:
	.byte $45, $45, $45, $45, $40, $40, $40, $40                  ; $EC98 read
loc_ECA0:
	cld                         ; $ECA0
	sei                         ; $ECA1
	ldx #$FF                    ; $ECA2
	txs                         ; $ECA4
	lda #$00                    ; $ECA5
	sta PPUCTRL                 ; $ECA7
	sta PPUMASK                 ; $ECAA
	ldx #$02                    ; $ECAD
loc_ECAF:
	lda PPUSTATUS               ; $ECAF
	bpl loc_ECAF                ; $ECB2
loc_ECB4:
	lda PPUSTATUS               ; $ECB4
	bmi loc_ECB4                ; $ECB7
	dex                         ; $ECB9
	bne loc_ECAF                ; $ECBA
	lda #$C0                    ; $ECBC
	sta JOY2                    ; $ECBE
	lda PPUSTATUS               ; $ECC1
	lda #$00                    ; $ECC4
	sta PPUSCROLL               ; $ECC6
	sta PPUSCROLL               ; $ECC9
	ldx #$00                    ; $ECCC
	lda #$00                    ; $ECCE
loc_ECD0:
	sta $00,x                   ; $ECD0
	sta $0200,x                 ; $ECD2
	sta $0300,x                 ; $ECD5
	sta $0400,x                 ; $ECD8
	sta $0500,x                 ; $ECDB
	sta $0600,x                 ; $ECDE
	sta $0700,x                 ; $ECE1
	sta $6000,x                 ; $ECE4
	sta $6100,x                 ; $ECE7
	sta $6200,x                 ; $ECEA
	sta $6300,x                 ; $ECED
	sta $6400,x                 ; $ECF0
	sta $6500,x                 ; $ECF3
	sta $6600,x                 ; $ECF6
	sta $6700,x                 ; $ECF9
	sta $6800,x                 ; $ECFC
	sta $6900,x                 ; $ECFF
	sta $6A00,x                 ; $ED02
	sta $6B00,x                 ; $ED05
	sta $6C00,x                 ; $ED08
	sta $6D00,x                 ; $ED0B
	sta $6E00,x                 ; $ED0E
	sta $6F00,x                 ; $ED11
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
	bne loc_ECD0                ; $ED44
	lda $01FD                   ; $ED46
	sta $6F01                   ; $ED49
	lda $01FE                   ; $ED4C
	sta $6F02                   ; $ED4F
	lda $01FF                   ; $ED52
	sta $6F03                   ; $ED55
	lda #$1E                    ; $ED58
	sta VT_VIDEOCTRL            ; $ED5A
	sta $6F00                   ; $ED5D
	jsr sub_F783                ; $ED60
loc_ED63:
	lda #$00                    ; $ED63
	sta PPUCTRL                 ; $ED65
	sta $681C                   ; $ED68
	lda #$00                    ; $ED6B
	sta $44                     ; $ED6D
	lda #$1F                    ; $ED6F
	sta $6F00                   ; $ED71
	jsr sub_F8C7                ; $ED74
	jsr sub_C010                ; $ED77
	jsr sub_E869                ; $ED7A
	bcs loc_ED63                ; $ED7D
	jmp loc_C17F                ; $ED7F

sub_ED82:
	lda $40                     ; $ED82
	pha                         ; $ED84
	lda #$3D                    ; $ED85
	jsr sub_E000                ; $ED87
	jsr $8CB5                   ; $ED8A
	pla                         ; $ED8D
	jsr sub_E000                ; $ED8E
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
	jsr sub_EDB4                ; $EDAA
	pla                         ; $EDAD
	tay                         ; $EDAE
	pla                         ; $EDAF
	tax                         ; $EDB0
	pla                         ; $EDB1
	plp                         ; $EDB2
	rti                         ; $EDB3

sub_EDB4:
	lda #$00                    ; $EDB4
	sta VT_IRQDISABLE           ; $EDB6
	sta VT_IRQENABLE            ; $EDB9
	lda $6812                   ; $EDBC
	bne loc_EDC2                ; $EDBF
	rts                         ; $EDC1  ; (not seen executing)
loc_EDC2:
	lda #$25                    ; $EDC2
	sta VT_IRQLATCH             ; $EDC4
	lda $0A                     ; $EDC7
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

sub_EDE4:
	lda #$00                    ; $EDE4  ; (not seen executing)
	sta $10                     ; $EDE6  ; (not seen executing)
	lda #$64                    ; $EDE8  ; (not seen executing)
	sta $11                     ; $EDEA  ; (not seen executing)
loc_EDEC:
	lda $10                     ; $EDEC  ; (not seen executing)
	clc                         ; $EDEE  ; (not seen executing)
	adc $7F01                   ; $EDEF  ; (not seen executing)
	sta $12                     ; $EDF2  ; (not seen executing)
	lda $11                     ; $EDF4  ; (not seen executing)
	adc #$00                    ; $EDF6  ; (not seen executing)
	sta $13                     ; $EDF8  ; (not seen executing)
	lda $7F05                   ; $EDFA  ; (not seen executing)
	sec                         ; $EDFD  ; (not seen executing)
	sbc #$01                    ; $EDFE  ; (not seen executing)
	sta $7F06                   ; $EE00  ; (not seen executing)
loc_EE03:
	jsr sub_EF2B                ; $EE03  ; (not seen executing)
	jsr sub_EF8D                ; $EE06  ; (not seen executing)
	jsr sub_EFE3                ; $EE09  ; (not seen executing)
	bcs loc_EE11                ; $EE0C  ; (not seen executing)
	jsr sub_EE46                ; $EE0E  ; (not seen executing)
loc_EE11:
	lda $12                     ; $EE11  ; (not seen executing)
	clc                         ; $EE13  ; (not seen executing)
	adc $7F01                   ; $EE14  ; (not seen executing)
	sta $12                     ; $EE17  ; (not seen executing)
	lda $13                     ; $EE19  ; (not seen executing)
	adc #$00                    ; $EE1B  ; (not seen executing)
	sta $13                     ; $EE1D  ; (not seen executing)
	lda $7F06                   ; $EE1F  ; (not seen executing)
	sec                         ; $EE22  ; (not seen executing)
	sbc #$01                    ; $EE23  ; (not seen executing)
	sta $7F06                   ; $EE25  ; (not seen executing)
	bne loc_EE03                ; $EE28  ; (not seen executing)
	lda $10                     ; $EE2A  ; (not seen executing)
	clc                         ; $EE2C  ; (not seen executing)
	adc $7F01                   ; $EE2D  ; (not seen executing)
	sta $10                     ; $EE30  ; (not seen executing)
	lda $11                     ; $EE32  ; (not seen executing)
	adc #$00                    ; $EE34  ; (not seen executing)
	sta $11                     ; $EE36  ; (not seen executing)
	lda $7F05                   ; $EE38  ; (not seen executing)
	sec                         ; $EE3B  ; (not seen executing)
	sbc #$01                    ; $EE3C  ; (not seen executing)
	sta $7F05                   ; $EE3E  ; (not seen executing)
	cmp #$01                    ; $EE41  ; (not seen executing)
	bne loc_EDEC                ; $EE43  ; (not seen executing)
	rts                         ; $EE45  ; (not seen executing)

sub_EE46:
	lda $7F01                   ; $EE46  ; (not seen executing)
	sec                         ; $EE49  ; (not seen executing)
	sbc #$01                    ; $EE4A  ; (not seen executing)
	asl a                       ; $EE4C  ; (not seen executing)
	tay                         ; $EE4D  ; (not seen executing)
	lda dat_EE5B,y              ; $EE4E  ; (not seen executing)
	sta $25                     ; $EE51  ; (not seen executing)
	lda dat_EE5C,y              ; $EE53  ; (not seen executing)
	sta $26                     ; $EE56  ; (not seen executing)
	jmp ($0025)                 ; $EE58  ; (not seen executing)
dat_EE5B:
	.byte $71                                                     ; $EE5B unread
dat_EE5C:
	.byte $EE, $72, $EE, $72, $EE, $73, $EE, $74, $EE, $75, $EE, $76, $EE, $77, $EE, $78; $EE5C unread
	.byte $EE, $79, $EE, $2A, $EF, $60, $60, $60, $60, $60, $60, $60, $60, $C0, $00, $98; $EE6C unread
	.byte $28, $D1, $12, $8D, $07, $7F, $A8, $D1, $12, $8D, $08, $7F, $A8, $D1, $12, $8D; $EE7C unread
	.byte $09, $7F, $A8, $D1, $12, $8D, $0A, $7F, $A8, $D1, $12, $8D, $0B, $7F, $A8, $D1; $EE8C unread
	.byte $12, $8D, $0C, $7F, $A8, $D1, $12, $8D, $0D, $7F, $A8, $D1, $12, $8D, $0E, $7F; $EE9C unread
	.byte $A8, $D1, $12, $8D, $0F, $7F, $A8, $D1, $12, $8D, $10, $7F, $68, $C8, $28, $D1; $EEAC unread
	.byte $10, $91, $12, $A8, $D1, $10, $91, $12, $A8, $D1, $10, $91, $12, $A8, $D1, $10; $EEBC unread
	.byte $91, $12, $A8, $D1, $10, $91, $12, $A8, $D1, $10, $91, $12, $A8, $D1, $10, $91; $EECC unread
	.byte $12, $A8, $D1, $10, $91, $12, $A8, $D1, $10, $91, $12, $A8, $D1, $10, $91, $12; $EEDC unread
	.byte $68, $C8, $CD, $07, $7F, $91, $10, $A8, $CD, $08, $7F, $91, $10, $A8, $CD, $09; $EEEC unread
	.byte $7F, $91, $10, $A8, $CD, $0A, $7F, $91, $10, $A8, $CD, $0B, $7F, $91, $10, $A8; $EEFC unread
	.byte $CD, $0C, $7F, $91, $10, $A8, $CD, $0D, $7F, $91, $10, $A8, $CD, $0E, $7F, $91; $EF0C unread
	.byte $10, $A8, $CD, $0F, $7F, $91, $10, $A8, $CD, $10, $7F, $91, $10, $60, $60; $EF1C unread

sub_EF2B:
	lda $7F03                   ; $EF2B  ; (not seen executing)
	sec                         ; $EF2E  ; (not seen executing)
	sbc #$01                    ; $EF2F  ; (not seen executing)
	asl a                       ; $EF31  ; (not seen executing)
	tay                         ; $EF32  ; (not seen executing)
	lda dat_EF40,y              ; $EF33  ; (not seen executing)
	sta $25                     ; $EF36  ; (not seen executing)
	lda dat_EF41,y              ; $EF38  ; (not seen executing)
	sta $26                     ; $EF3B  ; (not seen executing)
	jmp ($0025)                 ; $EF3D  ; (not seen executing)
dat_EF40:
	.byte $4E                                                     ; $EF40 unread
dat_EF41:
	.byte $EF, $4F, $EF, $56, $EF, $5D, $EF, $5E, $EF, $5F, $EF, $60, $EF, $60, $8D, $0C; $EF41 unread
	.byte $7F, $8D, $0D, $7F, $60, $8D, $0A, $7F, $8D, $0B, $7F, $60, $60, $60, $60, $CC; $EF51 unread
	.byte $02, $7F, $D1, $10, $8D, $07, $7F, $A8, $D1, $10, $8D, $08, $7F, $A8, $D1, $10; $EF61 unread
	.byte $8D, $09, $7F, $A8, $D1, $10, $8D, $0A, $7F, $A8, $D1, $10, $8D, $0B, $7F, $A8; $EF71 unread
	.byte $D1, $10, $8D, $0C, $7F, $A8, $D1, $10, $8D, $0D, $7F, $60; $EF81 unread

sub_EF8D:
	lda $7F03                   ; $EF8D  ; (not seen executing)
	sec                         ; $EF90  ; (not seen executing)
	sbc #$01                    ; $EF91  ; (not seen executing)
	asl a                       ; $EF93  ; (not seen executing)
	tay                         ; $EF94  ; (not seen executing)
	lda dat_EFA2,y              ; $EF95  ; (not seen executing)
	sta $25                     ; $EF98  ; (not seen executing)
	lda dat_EFA3,y              ; $EF9A  ; (not seen executing)
	sta $26                     ; $EF9D  ; (not seen executing)
	jmp ($0025)                 ; $EF9F  ; (not seen executing)
dat_EFA2:
	.byte $B0                                                     ; $EFA2 unread
dat_EFA3:
	.byte $EF, $B1, $EF, $B2, $EF, $B3, $EF, $B4, $EF, $B5, $EF, $B6, $EF, $60, $60, $60; $EFA3 unread
	.byte $60, $60, $60, $CC, $02, $7F, $D1, $12, $8D, $0E, $7F, $A8, $D1, $12, $8D, $0F; $EFB3 unread
	.byte $7F, $A8, $D1, $12, $8D, $10, $7F, $A8, $D1, $12, $8D, $11, $7F, $A8, $D1, $12; $EFC3 unread
	.byte $8D, $12, $7F, $A8, $D1, $12, $8D, $13, $7F, $A8, $D1, $12, $8D, $14, $7F, $60; $EFD3 unread

sub_EFE3:
	lda $7F07                   ; $EFE3  ; (not seen executing)
	cmp $7F0E                   ; $EFE6  ; (not seen executing)
	bcc loc_F035                ; $EFE9  ; (not seen executing)
	beq loc_EFEF                ; $EFEB  ; (not seen executing)
	sec                         ; $EFED  ; (not seen executing)
	rts                         ; $EFEE  ; (not seen executing)
loc_EFEF:
	lda $7F08                   ; $EFEF  ; (not seen executing)
	cmp $7F0F                   ; $EFF2  ; (not seen executing)
	bcc loc_F035                ; $EFF5  ; (not seen executing)
	beq loc_EFFB                ; $EFF7  ; (not seen executing)
	sec                         ; $EFF9  ; (not seen executing)
	rts                         ; $EFFA  ; (not seen executing)
loc_EFFB:
	lda $7F09                   ; $EFFB  ; (not seen executing)
	cmp $7F10                   ; $EFFE  ; (not seen executing)
	bcc loc_F035                ; $F001  ; (not seen executing)
	beq loc_F007                ; $F003  ; (not seen executing)
	sec                         ; $F005  ; (not seen executing)
	rts                         ; $F006  ; (not seen executing)
loc_F007:
	lda $7F0A                   ; $F007  ; (not seen executing)
	cmp $7F11                   ; $F00A  ; (not seen executing)
	bcc loc_F035                ; $F00D  ; (not seen executing)
	beq loc_F013                ; $F00F  ; (not seen executing)
	sec                         ; $F011  ; (not seen executing)
	rts                         ; $F012  ; (not seen executing)
loc_F013:
	lda $7F0B                   ; $F013  ; (not seen executing)
	cmp $7F12                   ; $F016  ; (not seen executing)
	bcc loc_F035                ; $F019  ; (not seen executing)
	beq loc_F01F                ; $F01B  ; (not seen executing)
	sec                         ; $F01D  ; (not seen executing)
	rts                         ; $F01E  ; (not seen executing)
loc_F01F:
	lda $7F0C                   ; $F01F  ; (not seen executing)
	cmp $7F13                   ; $F022  ; (not seen executing)
	bcc loc_F035                ; $F025  ; (not seen executing)
	beq loc_F02B                ; $F027  ; (not seen executing)
	sec                         ; $F029  ; (not seen executing)
	rts                         ; $F02A  ; (not seen executing)
loc_F02B:
	lda $7F0D                   ; $F02B  ; (not seen executing)
	cmp $7F14                   ; $F02E  ; (not seen executing)
	bcc loc_F035                ; $F031  ; (not seen executing)
	sec                         ; $F033  ; (not seen executing)
	rts                         ; $F034  ; (not seen executing)
loc_F035:
	clc                         ; $F035  ; (not seen executing)
	rts                         ; $F036  ; (not seen executing)
	.byte $30, $FE, $30, $01, $21, $03, $11, $80, $23, $01, $23, $02, $23, $03, $23, $04; $F037 read
	.byte $23, $05, $23, $06, $23, $07, $23, $08, $2C, $02, $2E, $2D, $23, $07, $23, $05; $F047 read
	.byte $23, $04, $23, $03, $23, $02, $23, $01, $11, $00, $23, $01, $23, $01, $23, $01; $F057 read
	.byte $2C, $10, $2E, $2D, $21, $0F, $2C, $08, $03, $20, $08, $2D; $F067 read
	.byte $2C, $02, $2E, $2D, $21, $0F, $2C, $01, $0C, $20, $08, $2D, $2C, $02, $2E, $2D; $F073 unread
	.byte $21, $0F, $2C, $08, $06, $02, $20, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $08; $F083 unread
	.byte $00, $02, $20, $2D, $2C, $02, $2E, $2D, $2C, $01, $0C, $40, $02, $2D, $2C, $02; $F093 unread
	.byte $2E, $2D, $21, $0F, $2C, $02, $2E, $2D, $2C, $01, $0C, $02, $20, $2D, $2C, $04; $F0A3 unread
	.byte $2E, $2D, $21, $0F, $2C, $02, $04, $01, $80, $2D, $2C, $02, $2E, $2D, $2C, $01; $F0B3 unread
	.byte $0B, $04, $20, $2D, $2C, $08, $2E, $2D, $2C, $01, $0B, $02, $40, $2D, $2C, $08; $F0C3 unread
	.byte $2E, $2D, $2C, $01, $0B, $08, $10, $2D, $2C, $04, $2E, $2D, $21, $0F, $2C, $08; $F0D3 unread
	.byte $00, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $01, $0C, $20, $08, $2D, $2C, $04; $F0E3 unread
	.byte $2E, $2D, $2C, $01, $0B, $08, $10, $2D, $2C, $04, $2E, $2D, $2C, $01, $0B, $02; $F0F3 unread
	.byte $40, $2D, $2C, $04, $2E, $2D, $2C, $08, $02, $01, $80, $2D, $2C, $04, $2E, $2D; $F103 unread
	.byte $2C, $01, $0C, $02, $20, $2D, $2C, $04, $2E, $2D, $21, $0F, $2C, $01, $0B, $04; $F113 unread
	.byte $20, $2D, $2C, $04, $2E, $2D, $21, $0F, $2C, $04, $09, $22, $22, $2D, $21, $0F; $F123 unread
	.byte $2C, $02, $08, $41, $41, $2D, $2C, $04, $2E, $2D, $2C, $08, $01, $02, $20, $2D; $F133 unread
	.byte $2C, $04, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $01; $F143 unread
	.byte $0B, $08, $10, $2D, $2C, $04, $2E, $2D, $2C, $01, $0B, $02, $40, $2D, $2C, $04; $F153 unread
	.byte $2E, $2D, $2C, $01, $0C, $20, $08, $2D, $2C, $04, $2E, $2D, $2C, $08, $02, $01; $F163 unread
	.byte $80, $2D, $2C, $04, $2E, $2D, $21, $0F, $2C, $01, $0B, $04, $20, $2D, $2C, $04; $F173 unread
	.byte $2E, $2D, $2C, $08, $00, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $08, $00, $02; $F183 unread
	.byte $20, $2D, $21, $0F, $2C, $04, $09, $22, $22, $2D, $2C, $04, $2E, $2D, $2C, $08; $F193 unread
	.byte $00, $02, $20, $2D, $21, $0F, $2C, $02, $08, $41, $41, $2D, $2C, $20, $2E, $2D; $F1A3 unread
	.byte $30, $FE, $30, $05, $29, $2C, $04, $2E, $2D, $0D, $2A, $2C, $08, $2E, $2D, $23; $F1B3 unread
	.byte $00, $21, $03, $25, $29, $2C, $10, $2E, $2D, $31, $30, $FE, $30, $02, $23, $01; $F1C3 unread
	.byte $2C, $04, $2E, $2D, $11, $01, $23, $01, $23, $02, $23, $03, $23, $04, $23, $05; $F1D3 unread
	.byte $23, $06, $23, $07, $23, $08, $2C, $04, $2E, $2D, $23, $01, $23, $01, $23, $01; $F1E3 unread
	.byte $21, $0F, $21, $0F, $2C, $08, $01, $02, $20, $2D, $21, $0F, $2C, $08, $06, $02; $F1F3 unread
	.byte $20, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $01, $0C, $20, $08, $2D, $2C, $02; $F203 unread
	.byte $2E, $2D, $21, $0F, $2C, $08, $00, $02, $20, $2D, $2C, $02, $2E, $2D, $2C, $02; $F213 unread
	.byte $2E, $2D, $2C, $04, $04, $01, $80, $2D, $2C, $02, $2E, $2D, $2C, $01, $0C, $40; $F223 unread
	.byte $02, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $01, $0C, $02, $20, $2D, $2C, $04; $F233 unread
	.byte $2E, $2D, $21, $0F, $2C, $01, $0B, $04, $20, $2D, $2C, $08, $2E, $2D, $2C, $08; $F243 unread
	.byte $00, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $01, $0C, $20, $08, $2D, $2C, $04; $F253 unread
	.byte $2E, $2D, $2C, $08, $02, $01, $80, $2D, $2C, $04, $2E, $2D, $2C, $01, $0B, $02; $F263 unread
	.byte $40, $2D, $2C, $04, $2E, $2D, $2C, $01, $0C, $02, $20, $2D, $2C, $04, $2E, $2D; $F273 unread
	.byte $21, $0F, $21, $0F, $2C, $02, $08, $41, $41, $2D, $2C, $01, $0B, $04, $20, $2D; $F283 unread
	.byte $2C, $04, $2E, $2D, $21, $0F, $2C, $04, $09, $22, $22, $2D, $2C, $08, $01, $02; $F293 unread
	.byte $20, $2D, $2C, $04, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $2C, $04, $2E, $2D; $F2A3 unread
	.byte $2C, $01, $0B, $02, $40, $2D, $2C, $04, $2E, $2D, $2C, $08, $02, $01, $80, $2D; $F2B3 unread
	.byte $2C, $04, $2E, $2D, $21, $0F, $2C, $01, $0B, $04, $20, $2D, $2C, $04, $2E, $2D; $F2C3 unread
	.byte $2C, $08, $00, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $01, $0C, $20, $08, $2D; $F2D3 unread
	.byte $2C, $04, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $21, $0F, $2C, $04, $09, $22; $F2E3 unread
	.byte $22, $2D, $2C, $04, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $21, $0F, $2C, $02; $F2F3 unread
	.byte $08, $41, $41, $2D, $08, $00, $80, $21, $0F, $08, $00, $20, $21, $0F, $08, $00; $F303 unread
	.byte $08, $21, $0F, $08, $00, $02, $21, $0F, $08, $80, $00, $21, $0F, $08, $20, $00; $F313 unread
	.byte $21, $0F, $08, $08, $00, $21, $0F, $08, $02, $00, $21, $0F, $08, $21, $00, $21; $F323 unread
	.byte $0F, $08, $00, $82, $21, $0F, $08, $11, $82, $2C, $08, $00, $02, $20, $2D, $21; $F333 unread
	.byte $0F, $2C, $20, $2E, $2D, $30, $FE, $30, $05, $29, $2C, $04, $2E, $2D, $0E, $2A; $F343 unread
	.byte $23, $01, $23, $00, $21, $03, $25, $29, $2C, $10, $2E, $2D, $31, $30, $03, $2C; $F353 unread
	.byte $04, $2E, $2D, $11, $02, $23, $01, $23, $01, $23, $01, $23, $01, $23, $01, $23; $F363 unread
	.byte $01, $23, $01, $23, $01, $2C, $04, $2E, $2D, $23, $01, $23, $01, $23, $01, $21; $F373 unread
	.byte $0F, $2C, $08, $02, $01, $80, $2D, $21, $0F, $2C, $04, $2E, $2D, $2C, $01, $0B; $F383 unread
	.byte $02, $40, $2D, $2C, $04, $2E, $2D, $2C, $01, $0C, $02, $20, $2D, $2C, $08, $00; $F393 unread
	.byte $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $01, $0C, $20, $08, $2D, $2C, $04, $2E; $F3A3 unread
	.byte $2D, $2C, $04, $2E, $2D, $21, $0F, $2C, $02, $08, $41, $41, $2D, $2C, $01, $0B; $F3B3 unread
	.byte $04, $20, $2D, $2C, $04, $2E, $2D, $21, $0F, $2C, $04, $09, $22, $22, $2D, $2C; $F3C3 unread
	.byte $08, $01, $02, $20, $2D, $21, $0F, $2C, $08, $06, $02, $20, $2D, $2C, $02, $2E; $F3D3 unread
	.byte $2D, $21, $0F, $2C, $01, $0C, $20, $08, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C; $F3E3 unread
	.byte $08, $00, $02, $20, $2D, $2C, $02, $2E, $2D, $2C, $02, $2E, $2D, $2C, $01, $0C; $F3F3 unread
	.byte $02, $20, $2D, $2C, $04, $2E, $2D, $21, $0F, $2C, $01, $0B, $04, $20, $2D, $2C; $F403 unread
	.byte $08, $2E, $2D, $2C, $08, $01, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $08, $00; $F413 unread
	.byte $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $01, $0B, $02, $40, $2D, $2C, $04, $2E; $F423 unread
	.byte $2D, $2C, $04, $04, $01, $80, $2D, $2C, $02, $2E, $2D, $2C, $01, $0C, $40, $02; $F433 unread
	.byte $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $04, $2E, $2D, $2C, $08, $02, $01, $80; $F443 unread
	.byte $2D, $2C, $04, $2E, $2D, $21, $0F, $2C, $01, $0B, $04, $20, $2D, $2C, $04, $2E; $F453 unread
	.byte $2D, $2C, $08, $00, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $01, $0C, $20, $08; $F463 unread
	.byte $2D, $2C, $04, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $21, $0F, $2C, $04, $09; $F473 unread
	.byte $22, $22, $2D, $2C, $04, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $21, $0F, $2C; $F483 unread
	.byte $02, $08, $41, $41, $2D, $08, $00, $80, $21, $0F, $08, $00, $20, $21, $0F, $08; $F493 unread
	.byte $00, $08, $21, $0F, $08, $00, $02, $21, $0F, $08, $80, $00, $21, $0F, $08, $20; $F4A3 unread
	.byte $00, $21, $0F, $08, $08, $00, $21, $0F, $08, $02, $00, $21, $0F, $08, $21, $00; $F4B3 unread
	.byte $21, $0F, $08, $00, $82, $21, $0F, $08, $11, $82, $2C, $08, $2E, $2D, $2C, $08; $F4C3 unread
	.byte $00, $02, $20, $2D, $2C, $08, $2E, $2D, $2C, $06, $09, $22, $22, $2D, $2C, $08; $F4D3 unread
	.byte $2E, $2D, $07, $11, $82, $2C, $20, $2E, $2D, $30, $FE, $30, $05, $29, $2C, $04; $F4E3 unread
	.byte $2E, $2D, $0F, $2A, $21, $03, $23, $01, $23, $00, $25, $29, $2C, $10, $2E, $2D; $F4F3 unread
	.byte $31, $30, $04, $2C, $04, $2E, $2D, $11, $03, $23, $01, $23, $01, $23, $01, $23; $F503 unread
	.byte $01, $23, $01, $23, $01, $23, $01, $23, $01, $2C, $08, $2E, $2D, $23, $01, $23; $F513 unread
	.byte $01, $23, $01, $08, $00, $80, $21, $0F, $08, $00, $20, $21, $0F, $08, $00, $08; $F523 unread
	.byte $21, $0F, $08, $00, $02, $21, $0F, $08, $80, $00, $21, $0F, $08, $20, $00, $21; $F533 unread
	.byte $0F, $08, $08, $00, $21, $0F, $08, $02, $00, $21, $0F, $08, $21, $00, $21, $0F; $F543 unread
	.byte $08, $00, $82, $21, $0F, $08, $11, $82, $23, $01, $21, $0F, $2C, $04, $04, $01; $F553 unread
	.byte $80, $2D, $2C, $02, $2E, $2D, $2C, $08, $01, $02, $20, $2D, $2C, $04, $2E, $2D; $F563 unread
	.byte $2C, $01, $0B, $04, $20, $2D, $2C, $08, $2E, $2D, $2C, $08, $00, $02, $20, $2D; $F573 unread
	.byte $2C, $04, $2E, $2D, $2C, $01, $0B, $02, $40, $2D, $2C, $04, $2E, $2D, $2C, $01; $F583 unread
	.byte $0C, $40, $02, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $08, $02, $01, $80, $2D; $F593 unread
	.byte $2C, $04, $2E, $2D, $2C, $01, $0B, $02, $40, $2D, $2C, $04, $2E, $2D, $2C, $01; $F5A3 unread
	.byte $0C, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $2C, $04; $F5B3 unread
	.byte $2E, $2D, $2C, $01, $0C, $20, $08, $2D, $2C, $04, $2E, $2D, $2C, $04, $2E, $2D; $F5C3 unread
	.byte $21, $0F, $2C, $02, $08, $41, $41, $2D, $2C, $01, $0B, $04, $20, $2D, $2C, $04; $F5D3 unread
	.byte $2E, $2D, $21, $0F, $2C, $04, $09, $22, $22, $2D, $2C, $08, $01, $02, $20, $2D; $F5E3 unread
	.byte $21, $0F, $2C, $08, $06, $02, $20, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $01; $F5F3 unread
	.byte $0C, $20, $08, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $08, $00, $02, $20, $2D; $F603 unread
	.byte $2C, $02, $2E, $2D, $2C, $02, $2E, $2D, $2C, $01, $0C, $02, $20, $2D, $2C, $04; $F613 unread
	.byte $2E, $2D, $21, $0F, $2C, $04, $2E, $2D, $2C, $08, $02, $01, $80, $2D, $2C, $04; $F623 unread
	.byte $2E, $2D, $21, $0F, $2C, $01, $0B, $04, $20, $2D, $2C, $04, $2E, $2D, $2C, $08; $F633 unread
	.byte $00, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $01, $0C, $20, $08, $2D, $2C, $04; $F643 unread
	.byte $2E, $2D, $2C, $08, $00, $02, $20, $2D, $21, $0F, $2C, $04, $09, $22, $22, $2D; $F653 unread
	.byte $2C, $04, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $21, $0F, $2C, $02, $08, $41; $F663 unread
	.byte $41, $2D, $08, $00, $80, $21, $0F, $08, $00, $20, $21, $0F, $08, $00, $08, $21; $F673 unread
	.byte $0F, $08, $00, $02, $21, $0F, $08, $80, $00, $21, $0F, $08, $20, $00, $21, $0F; $F683 unread
	.byte $08, $08, $00, $21, $0F, $08, $02, $00, $21, $0F, $08, $21, $00, $21, $0F, $08; $F693 unread
	.byte $00, $82, $21, $0F, $08, $11, $82, $2C, $08, $2E, $2D, $2C, $08, $00, $02, $20; $F6A3 unread
	.byte $2D, $2C, $08, $2E, $2D, $2C, $06, $09, $22, $22, $2D, $2C, $08, $2E, $2D, $07; $F6B3 unread
	.byte $11, $82, $2C, $20, $2E, $2D, $30, $FE, $30, $05, $29, $2C, $04, $2E, $2D, $10; $F6C3 unread
	.byte $2A, $23, $01, $23, $00, $2C, $20, $2E, $2D, $25, $29, $2C, $10, $2E, $2D, $2F; $F6D3 unread
dat_F6E3:
	.byte $00                                                     ; $F6E3 unread
dat_F6E4:
	.byte $00                                                     ; $F6E4 unread
dat_F6E5:
	.byte $00                                                     ; $F6E5 unread
dat_F6E6:
	.byte $00                                                     ; $F6E6 unread
dat_F6E7:
	.byte $08                                                     ; $F6E7 unread
dat_F6E8:
	.byte $00                                                     ; $F6E8 unread
loc_F6E9:
	ldy #$00                    ; $F6E9  ; (not seen executing)
	cld                         ; $F6EB  ; (not seen executing)
	sei                         ; $F6EC  ; (not seen executing)
	ldx #$FF                    ; $F6ED  ; (not seen executing)
	txs                         ; $F6EF  ; (not seen executing)
	lda #$00                    ; $F6F0  ; (not seen executing)
	sta PPUCTRL                 ; $F6F2  ; (not seen executing)
	sta PPUMASK                 ; $F6F5  ; (not seen executing)
	sta PPUSCROLL               ; $F6F8  ; (not seen executing)
	sta PPUSCROLL               ; $F6FB  ; (not seen executing)
	sta VT_IRQDISABLE           ; $F6FE  ; (not seen executing)
	lda #$00                    ; $F701  ; (not seen executing)
	sta SND_CHN                 ; $F703  ; (not seen executing)
	lda #$C0                    ; $F706  ; (not seen executing)
	sta JOY2                    ; $F708  ; (not seen executing)
loc_F70B:
	lda PPUSTATUS               ; $F70B  ; (not seen executing)
	bmi loc_F70B                ; $F70E  ; (not seen executing)
loc_F710:
	lda PPUSTATUS               ; $F710  ; (not seen executing)
	bpl loc_F710                ; $F713  ; (not seen executing)
	lda #$3F                    ; $F715  ; (not seen executing)
	sta PPUADDR                 ; $F717  ; (not seen executing)
	lda #$00                    ; $F71A  ; (not seen executing)
	sta PPUADDR                 ; $F71C  ; (not seen executing)
	ldx #$FF                    ; $F71F  ; (not seen executing)
loc_F721:
	lda #$3F                    ; $F721  ; (not seen executing)
	sta PPUDATA                 ; $F723  ; (not seen executing)
	dex                         ; $F726  ; (not seen executing)
	bpl loc_F721                ; $F727  ; (not seen executing)
	tya                         ; $F729  ; (not seen executing)
	pha                         ; $F72A  ; (not seen executing)
	lda dat_F6E3,y              ; $F72B  ; (not seen executing)
	pha                         ; $F72E  ; (not seen executing)
	lda dat_F6E4,y              ; $F72F  ; (not seen executing)
	pha                         ; $F732  ; (not seen executing)
	lda dat_F6E5,y              ; $F733  ; (not seen executing)
	pha                         ; $F736  ; (not seen executing)
	lda dat_F6E6,y              ; $F737  ; (not seen executing)
	pha                         ; $F73A  ; (not seen executing)
	lda dat_F6E7,y              ; $F73B  ; (not seen executing)
	pha                         ; $F73E  ; (not seen executing)
	lda dat_F6E8,y              ; $F73F  ; (not seen executing)
	pha                         ; $F742  ; (not seen executing)
	ldx #$00                    ; $F743  ; (not seen executing)
loc_F745:
	lda dat_F757,x              ; $F745  ; (not seen executing)
	sta $0100,x                 ; $F748  ; (not seen executing)
	inx                         ; $F74B  ; (not seen executing)
	txa                         ; $F74C  ; (not seen executing)
	clc                         ; $F74D  ; (not seen executing)
	adc #$57                    ; $F74E  ; (not seen executing)
	cmp #$83                    ; $F750  ; (not seen executing)
	bne loc_F745                ; $F752  ; (not seen executing)
	jmp $0100                   ; $F754  ; (not seen executing)
dat_F757:
	.byte $68, $8D, $00, $41, $68, $8D, $0B, $41, $68, $8D, $0A, $41, $58, $E9, $02, $8D; $F757 unread
	.byte $09, $41, $58, $E9, $01, $8D, $08, $41, $58, $E9, $01, $8D, $07, $41, $68, $8D; $F767 unread
	.byte $1A, $20, $68, $8D, $18, $20, $C2, $FF, $9A, $6C, $FC, $FF; $F777 unread

sub_F783:
	ldx #$00                    ; $F783
loc_F785:
	lda #$F8                    ; $F785
	sta $0200,x                 ; $F787
	lda #$01                    ; $F78A
	sta $0201,x                 ; $F78C
	inx                         ; $F78F
	inx                         ; $F790
	inx                         ; $F791
	inx                         ; $F792
	cpx #$00                    ; $F793
	bne loc_F785                ; $F795
	lda #$02                    ; $F797
	sta OAMDMA                  ; $F799
	rts                         ; $F79C

sub_F79D:
	lda #$00                    ; $F79D
	sta $1C                     ; $F79F
	lda #$03                    ; $F7A1
	sta $1D                     ; $F7A3
	lda #$7F                    ; $F7A5
	sta $1E                     ; $F7A7
	lda #$00                    ; $F7A9
	sta $1F                     ; $F7AB
	ldx #$0F                    ; $F7AD
	jsr sub_F9C4                ; $F7AF
	lda #$7F                    ; $F7B2
	sta $1E                     ; $F7B4
	lda #$00                    ; $F7B6
	sta $1F                     ; $F7B8
	ldx #$00                    ; $F7BA
	jsr sub_F9C4                ; $F7BC
	jsr sub_F943                ; $F7BF
	jsr sub_FA8B                ; $F7C2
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

sub_F7D5:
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
loc_F7EA:
	rts                         ; $F7EA

DrawMetasprite:  ; ($16) = metasprite: [dy tile attr dx]... $80; pos $56/$58, tile+$35, attr+$36
	lda $55                     ; $F7EB
	cmp #$40                    ; $F7ED
	bcs loc_F7EA                ; $F7EF
	lda #$00                    ; $F7F1
	sta $57                     ; $F7F3
	sta $59                     ; $F7F5
	lda $51                     ; $F7F7
	sta $56                     ; $F7F9
	lda $53                     ; $F7FB
	sta $58                     ; $F7FD
	ldy #$00                    ; $F7FF
loc_F801:
	ldx $5E                     ; $F801
	lda ($16),y                 ; $F803
	cmp #$80                    ; $F805
	beq loc_F7EA                ; $F807
	bcs loc_F824                ; $F809
	lda $58                     ; $F80B
	clc                         ; $F80D
	adc ($16),y                 ; $F80E
	sta $5C                     ; $F810
	lda $59                     ; $F812
	adc #$00                    ; $F814
	bne loc_F837                ; $F816
	lda $5C                     ; $F818
	cmp #$F0                    ; $F81A
	bcc loc_F821                ; $F81C
	jmp loc_F837                ; $F81E  ; (not seen executing)
loc_F821:
	jmp loc_F868                ; $F821
loc_F824:
	lda $58                     ; $F824
	clc                         ; $F826
	adc ($16),y                 ; $F827
	sta $5C                     ; $F829
	lda $59                     ; $F82B
	adc #$FF                    ; $F82D
	bne loc_F837                ; $F82F
	lda $5C                     ; $F831
	cmp #$F0                    ; $F833
	bcc loc_F821                ; $F835
loc_F837:
	iny                         ; $F837
	iny                         ; $F838
	iny                         ; $F839
	iny                         ; $F83A
	jmp loc_F801                ; $F83B
loc_F83E:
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
	bne loc_F801                ; $F865
	rts                         ; $F867  ; (not seen executing)
loc_F868:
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
	bcs loc_F891                ; $F879
	lda $56                     ; $F87B
	clc                         ; $F87D
	adc ($16),y                 ; $F87E
	sta $5A                     ; $F880
	lda $57                     ; $F882
	adc #$00                    ; $F884
	bne loc_F8A4                ; $F886
	lda $5A                     ; $F888
	cmp #$F9                    ; $F88A
	bcc loc_F83E                ; $F88C
	jmp loc_F8A4                ; $F88E  ; (not seen executing)
loc_F891:
	lda $56                     ; $F891
	clc                         ; $F893
	adc ($16),y                 ; $F894
	sta $5A                     ; $F896
	lda $57                     ; $F898
	adc #$FF                    ; $F89A
	bne loc_F8A4                ; $F89C
	lda $5A                     ; $F89E
	cmp #$F9                    ; $F8A0
	bcc loc_F83E                ; $F8A2
loc_F8A4:
	iny                         ; $F8A4  ; (not seen executing)
	jmp loc_F801                ; $F8A5  ; (not seen executing)
loc_F8A8:
	rts                         ; $F8A8

HideRemainingSprites:
	lda $55                     ; $F8A9
	cmp #$40                    ; $F8AB
	bcs loc_F8A8                ; $F8AD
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

sub_F8C7:
	ldx #$00                    ; $F8C7
	lda #$00                    ; $F8C9
	sta $6F10,x                 ; $F8CB
	jsr sub_F924                ; $F8CE
	lda $6F14,x                 ; $F8D1
	eor $6F10,x                 ; $F8D4
	and $6F10,x                 ; $F8D7
	sta $6F12,x                 ; $F8DA
	lda $6F10,x                 ; $F8DD
	sta $6F14,x                 ; $F8E0
	ldx #$01                    ; $F8E3
	lda #$00                    ; $F8E5
	sta $6F10,x                 ; $F8E7
	jsr sub_F924                ; $F8EA
	lda $6F14,x                 ; $F8ED
	eor $6F10,x                 ; $F8F0
	and $6F10,x                 ; $F8F3
	sta $6F12,x                 ; $F8F6
	lda $6F10,x                 ; $F8F9
	sta $6F14,x                 ; $F8FC
	lda $6F10                   ; $F8FF
	ora $6F11                   ; $F902
	sta $6F10                   ; $F905
	sta $6F11                   ; $F908
	lda $6F14                   ; $F90B
	ora $6F15                   ; $F90E
	sta $6F14                   ; $F911
	sta $6F15                   ; $F914
	lda $6F12                   ; $F917
	ora $6F13                   ; $F91A
	sta $6F12                   ; $F91D
	sta $6F13                   ; $F920
	rts                         ; $F923

sub_F924:
	lda #$01                    ; $F924
	sta JOY1                    ; $F926
	lda #$00                    ; $F929
	sta JOY1                    ; $F92B
	ldy #$08                    ; $F92E
loc_F930:
	lda JOY1,x                  ; $F930
	lsr a                       ; $F933
	rol $6F10,x                 ; $F934
	and #$01                    ; $F937
	ora $6F10,x                 ; $F939
	sta $6F10,x                 ; $F93C
	dey                         ; $F93F
	bne loc_F930                ; $F940
	rts                         ; $F942

sub_F943:
	lda PPUSTATUS               ; $F943
	bmi sub_F943                ; $F946
loc_F948:
	lda PPUSTATUS               ; $F948
	bpl loc_F948                ; $F94B
	rts                         ; $F94D

sub_F94E:
	jsr sub_F943                ; $F94E
	jsr sub_FA8B                ; $F951
	rts                         ; $F954

sub_F955:
	jsr sub_F79D                ; $F955
	rts                         ; $F958
	.byte $C0, $03, $C9, $20, $8D, $06, $20, $C9, $00, $8D, $06, $20, $C2, $00, $C9, $00; $F959 unread
	.byte $8D, $07, $20, $E8, $B0, $F8, $88, $B0, $F3, $60        ; $F969 unread

sub_F973:
	lda $1D                     ; $F973
	sta PPUADDR                 ; $F975
	lda $1C                     ; $F978
	sta PPUADDR                 ; $F97A
	ldy #$00                    ; $F97D
loc_F97F:
	lda ($1A),y                 ; $F97F
	sta PPUDATA                 ; $F981
	jsr sub_F9B6                ; $F984
	lda $1E                     ; $F987
	sec                         ; $F989
	sbc #$01                    ; $F98A
	sta $1E                     ; $F98C
	lda $1F                     ; $F98E
	sbc #$00                    ; $F990
	sta $1F                     ; $F992
	bcs loc_F97F                ; $F994
	rts                         ; $F996

CopyBytesAddBrightness:  ; ($1A) -> ($1C), $1E/$1F+1 bytes, + $0991 each
	ldy #$00                    ; $F997  ; (not seen executing)
loc_F999:
	lda ($1A),y                 ; $F999  ; (not seen executing)
	clc                         ; $F99B  ; (not seen executing)
	adc $0F                     ; $F99C  ; (not seen executing)
	sta ($1C),y                 ; $F99E  ; (not seen executing)
	jsr sub_F9B6                ; $F9A0  ; (not seen executing)
	jsr sub_F9BD                ; $F9A3  ; (not seen executing)
	lda $1E                     ; $F9A6  ; (not seen executing)
	sec                         ; $F9A8  ; (not seen executing)
	sbc #$01                    ; $F9A9  ; (not seen executing)
	sta $1E                     ; $F9AB  ; (not seen executing)
	lda $1F                     ; $F9AD  ; (not seen executing)
	sbc #$00                    ; $F9AF  ; (not seen executing)
	sta $1F                     ; $F9B1  ; (not seen executing)
	bcs loc_F999                ; $F9B3  ; (not seen executing)
	rts                         ; $F9B5  ; (not seen executing)

sub_F9B6:
	inc $1A                     ; $F9B6
	bne loc_F9BC                ; $F9B8
	inc $1B                     ; $F9BA
loc_F9BC:
	rts                         ; $F9BC

sub_F9BD:
	inc $1C                     ; $F9BD
	bne loc_F9C3                ; $F9BF
	inc $1D                     ; $F9C1
loc_F9C3:
	rts                         ; $F9C3

sub_F9C4:
	ldy #$00                    ; $F9C4
loc_F9C6:
	txa                         ; $F9C6
	sta ($1C),y                 ; $F9C7
	jsr sub_F9BD                ; $F9C9
	lda $1E                     ; $F9CC
	sec                         ; $F9CE
	sbc #$01                    ; $F9CF
	sta $1E                     ; $F9D1
	lda $1F                     ; $F9D3
	sbc #$00                    ; $F9D5
	sta $1F                     ; $F9D7
	bcs loc_F9C6                ; $F9D9
	rts                         ; $F9DB

sub_F9DC:
	lda $16                     ; $F9DC
	clc                         ; $F9DE
	adc #$01                    ; $F9DF
	sta $16                     ; $F9E1
	lda $17                     ; $F9E3
	adc #$00                    ; $F9E5
	sta $17                     ; $F9E7
	rts                         ; $F9E9
loc_F9EA:
	rts                         ; $F9EA

sub_F9EB:
	ldy #$00                    ; $F9EB
loc_F9ED:
	lda ($16),y                 ; $F9ED
	cmp #$FF                    ; $F9EF
	beq loc_F9EA                ; $F9F1
	jsr sub_F9DC                ; $F9F3
	lda ($16),y                 ; $F9F6
	sta $1A                     ; $F9F8
	jsr sub_F9DC                ; $F9FA
	lda ($16),y                 ; $F9FD
	sta $1B                     ; $F9FF
	jsr sub_F9DC                ; $FA01
	lda ($16),y                 ; $FA04
	sta $1C                     ; $FA06
	jsr sub_F9DC                ; $FA08
	lda ($16),y                 ; $FA0B
	sta $1D                     ; $FA0D
	jsr sub_F9DC                ; $FA0F
	lda ($16),y                 ; $FA12
	sta $1E                     ; $FA14
	jsr sub_F9DC                ; $FA16
	lda ($16),y                 ; $FA19
	sta $1F                     ; $FA1B
	jsr sub_F9DC                ; $FA1D
	jsr sub_F973                ; $FA20
	jmp loc_F9ED                ; $FA23
	.byte $60                                                     ; $FA26 unread
loc_FA27:
	lda $6F01                   ; $FA27
	ora #$08                    ; $FA2A
	sta VT_CHR_HIGH             ; $FA2C
	rts                         ; $FA2F
loc_FA30:
	lda $6F01                   ; $FA30
	and #$F7                    ; $FA33
	sta VT_CHR_HIGH             ; $FA35
	rts                         ; $FA38

sub_FA39:
	ldy #$00                    ; $FA39
loc_FA3B:
	lda $6F02                   ; $FA3B
	sta $6F04                   ; $FA3E
	lda ($16),y                 ; $FA41
	cmp #$FF                    ; $FA43
	beq loc_FA27                ; $FA45
	cmp #$FE                    ; $FA47
	beq loc_FA30                ; $FA49
	pha                         ; $FA4B
	asl $6F04                   ; $FA4C
	cmp #$02                    ; $FA4F
	bcc loc_FA5D                ; $FA51
	lda $6F00                   ; $FA53
	and #$04                    ; $FA56
	bne loc_FA5D                ; $FA58
	asl $6F04                   ; $FA5A
loc_FA5D:
	pla                         ; $FA5D
	asl a                       ; $FA5E
	tax                         ; $FA5F
	lda dat_FA7F,x              ; $FA60
	sta $18                     ; $FA63
	lda dat_FA80,x              ; $FA65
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
	jmp loc_FA3B                ; $FA7C
dat_FA7F:
	.byte $16                                                     ; $FA7F read
dat_FA80:
	.byte $20                                                     ; $FA80 read
	.byte $17, $20                                                ; $FA81 unread
	.byte $12, $20, $13, $20, $14, $20                            ; $FA83 read
	.byte $15, $20                                                ; $FA89 unread

sub_FA8B:
	lda $4119                   ; $FA8B
	and #$18                    ; $FA8E
	beq loc_FAAC                ; $FA90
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
loc_FAAC:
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

sub_FBB7:
	lda #$00                    ; $FBB7
	sta $78                     ; $FBB9
	sta $79                     ; $FBBB
	ldx #$20                    ; $FBBD
	clc                         ; $FBBF
	rol $70                     ; $FBC0
	rol $71                     ; $FBC2
	rol $72                     ; $FBC4
	rol $73                     ; $FBC6
loc_FBC8:
	rol $78                     ; $FBC8
	rol $79                     ; $FBCA
	bcs loc_FBDE                ; $FBCC
	lda $79                     ; $FBCE
	cmp $75                     ; $FBD0
	beq loc_FBD8                ; $FBD2
	bcc loc_FBEB                ; $FBD4
	bcs loc_FBDE                ; $FBD6
loc_FBD8:
	lda $78                     ; $FBD8
	cmp $74                     ; $FBDA
	bcc loc_FBEB                ; $FBDC
loc_FBDE:
	lda $78                     ; $FBDE
	sbc $74                     ; $FBE0
	sta $78                     ; $FBE2
	lda $79                     ; $FBE4
	sbc $75                     ; $FBE6
	sta $79                     ; $FBE8
	sec                         ; $FBEA
loc_FBEB:
	rol $70                     ; $FBEB
	rol $71                     ; $FBED
	rol $72                     ; $FBEF
	rol $73                     ; $FBF1
	dex                         ; $FBF3
	bne loc_FBC8                ; $FBF4
	rts                         ; $FBF6

sub_FBF7:
	lda #$00                    ; $FBF7
	sta $78                     ; $FBF9
	ldx #$08                    ; $FBFB
loc_FBFD:
	lsr $70                     ; $FBFD
	bcc loc_FC04                ; $FBFF
	clc                         ; $FC01
	adc $74                     ; $FC02
loc_FC04:
	ror a                       ; $FC04
	ror $78                     ; $FC05
	dex                         ; $FC07
	bne loc_FBFD                ; $FC08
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
loc_FFE2:
	stx $01                     ; $FFE2
loc_FFE4:
	sta ($00),y                 ; $FFE4
	iny                         ; $FFE6
	bne loc_FFE4                ; $FFE7
	cpx #$60                    ; $FFE9
	bne loc_FFEF                ; $FFEB
	ldx #$08                    ; $FFED
loc_FFEF:
	dex                         ; $FFEF
	bpl loc_FFE2                ; $FFF0
	lda #$09                    ; $FFF2
	sta VT_PRGSIZE              ; $FFF4
	jmp loc_ECA0                ; $FFF7
Vectors:
	.byte $7B, $DC                                                ; $FFFA read
	.byte $D4, $FF                                                ; $FFFC unread
	.byte $92, $ED                                                ; $FFFE read

