; BANK_1E: ROM chunks $1E, $1F
.include "symbols.inc"
.include "globals.inc"
.segment "BANK_1E"

; ROM chunk $1E  file offset $3C010-$3E00F  mapped at $C000-$DFFF
; fixed bank
; coverage: 3352 code bytes (3192 seen executing), 104 data bytes read, 0 gfx, 4438 never touched

	cmp #$3C                    ; $C000
	sta $40                     ; $C002
	sta $4107                   ; $C004
	rts                         ; $C007
	cmp $45                     ; $C008
	sta $40                     ; $C00A
	sta $4107                   ; $C00C
	rts                         ; $C00F
	sei                         ; $C010
	cmp $0A                     ; $C011
	eor #$7F                    ; $C013
	sta $2000                   ; $C015
	cmp #$00                    ; $C018
	sta $2001                   ; $C01A
	cmp #$00                    ; $C01D
	cmp $2002                   ; $C01F
	cmp $60                     ; $C022
	sta $64                     ; $C024
	cmp $62                     ; $C026
	sta $65                     ; $C028
	cmp $68                     ; $C02A
	sta $6C                     ; $C02C
	cmp $6A                     ; $C02E
	sta $6D                     ; $C030
	rti                         ; $C032
	.byte $00, $C0                                                ; $C033 unread
	cmp $44                     ; $C035
	iny                         ; $C037
	cmp $8000,y                 ; $C038
	sta $45                     ; $C03B
	rti                         ; $C03D
	.byte $99, $C0                                                ; $C03E unread
	rti                         ; $C040
	.byte $4F, $C1                                                ; $C041 unread
	rti                         ; $C043
	.byte $67, $C1                                                ; $C044 unread
	rti                         ; $C046
	.byte $00, $C0                                                ; $C047 unread
	cmp $44                     ; $C049
	asl a                       ; $C04B
	iny                         ; $C04C
	cmp #$C0                    ; $C04D
	plp                         ; $C04F
	cmp #$63                    ; $C050
	plp                         ; $C052
	cmp $8003,y                 ; $C053
	sta $10                     ; $C056
	cmp $8004,y                 ; $C058
	sta $11                     ; $C05B
	rti                         ; $C05D
	.byte $08, $C0                                                ; $C05E unread
	jmp ($0010)                 ; $C060
	.byte $EA                                                     ; $C063 unread
	rti                         ; $C064
	.byte $4E, $F9                                                ; $C065 unread
	rti                         ; $C067
	.byte $00, $C0                                                ; $C068 unread
	cmp $44                     ; $C06A
	asl a                       ; $C06C
	iny                         ; $C06D
	cmp #$C0                    ; $C06E
	plp                         ; $C070
	cmp #$84                    ; $C071
	plp                         ; $C073
	cmp $8009,y                 ; $C074
	sta $10                     ; $C077
	cmp $800A,y                 ; $C079
	sta $11                     ; $C07C
	rti                         ; $C07E
	.byte $08, $C0                                                ; $C07F unread
	jmp ($0010)                 ; $C081
	.byte $EA                                                     ; $C084 unread
	rti                         ; $C085
	.byte $55, $F9                                                ; $C086 unread
	cmp $64                     ; $C088
	sta $60                     ; $C08A
	cmp $65                     ; $C08C
	sta $62                     ; $C08E
	cmp $6C                     ; $C090
	sta $68                     ; $C092
	cmp $6D                     ; $C094
	sta $6A                     ; $C096
	rts                         ; $C098
	cmp $44                     ; $C099
	asl a                       ; $C09B
	iny                         ; $C09C
	cmp $801B,y                 ; $C09D
	sta $1A                     ; $C0A0
	cmp $801C,y                 ; $C0A2
	sta $1B                     ; $C0A5
	rti                         ; $C0A7
	.byte $08, $C0                                                ; $C0A8 unread

dat_C0AA:
	cmp #$00                    ; $C0AA
	sta $1C                     ; $C0AC
	cmp #$03                    ; $C0AE
	sta $1D                     ; $C0B0
	rti                         ; $C0B2
	.byte $BC, $C0                                                ; $C0B3 unread
	rti                         ; $C0B5
	.byte $D3, $C0                                                ; $C0B6 unread
	rti                         ; $C0B8
	.byte $FC, $C0                                                ; $C0B9 unread
	rts                         ; $C0BB
	cpy #$00                    ; $C0BC
	cmp ($1A),y                 ; $C0BE
	sta ($1C),y                 ; $C0C0
	cpy #$10                    ; $C0C2
	sta ($1C),y                 ; $C0C4
	cpy #$01                    ; $C0C6
	cmp ($1A),y                 ; $C0C8
	cpy #$80                    ; $C0CA
	sta ($1C),y                 ; $C0CC
	cpy #$90                    ; $C0CE
	sta ($1C),y                 ; $C0D0
	rts                         ; $C0D2
	.byte $C2, $01                                                ; $C0D3 unread
	cmp #$02                    ; $C0D5
	sta $1E                     ; $C0D7
	cmp #$01                    ; $C0D9
	sta $1F                     ; $C0DB
	rti                         ; $C0DD
	.byte $25, $C1, $C2, $00                                      ; $C0DE unread
	cmp #$20                    ; $C0E2
	sta $1F                     ; $C0E4
	rti                         ; $C0E6
	.byte $25, $C1, $C2, $00                                      ; $C0E7 unread
	cmp #$40                    ; $C0EB
	sta $1F                     ; $C0ED
	rti                         ; $C0EF
	.byte $25, $C1, $C2, $00                                      ; $C0F0 unread
	cmp #$60                    ; $C0F4
	sta $1F                     ; $C0F6
	rti                         ; $C0F8
	.byte $25, $C1                                                ; $C0F9 unread
	rts                         ; $C0FB
	.byte $C2, $01                                                ; $C0FC unread
	cmp #$82                    ; $C0FE
	sta $1E                     ; $C100
	cmp #$11                    ; $C102
	sta $1F                     ; $C104
	rti                         ; $C106
	.byte $25, $C1, $C2, $00                                      ; $C107 unread
	cmp #$30                    ; $C10B
	sta $1F                     ; $C10D
	rti                         ; $C10F
	.byte $25, $C1, $C2, $00                                      ; $C110 unread
	cmp #$50                    ; $C114
	sta $1F                     ; $C116
	rti                         ; $C118
	.byte $25, $C1, $C2, $00                                      ; $C119 unread
	cmp #$70                    ; $C11D
	sta $1F                     ; $C11F
	rti                         ; $C121
	.byte $25, $C1                                                ; $C122 unread
	rts                         ; $C124
loc_C125:
	rti                         ; $C125
	.byte $2E, $C1                                                ; $C126 unread
	inx                         ; $C128
	cpx #$10                    ; $C129
	bcs loc_C125                ; $C12B
	rts                         ; $C12D
	txa                         ; $C12E
	plp                         ; $C12F
	cpy $1E                     ; $C130
	cmp ($1A),y                 ; $C132
	cpy $1F                     ; $C134
	sta ($1C),y                 ; $C136
	inc $1E                     ; $C138
	cpy $1E                     ; $C13A
	cmp ($1A),y                 ; $C13C
	dex                         ; $C13E
	cmp $1F                     ; $C13F
	clc                         ; $C141
	adc #$80                    ; $C142
	iny                         ; $C144
	txa                         ; $C145
	sta ($1C),y                 ; $C146
	inc $1E                     ; $C148
	inc $1F                     ; $C14A
	pla                         ; $C14C
	dex                         ; $C14D
	rts                         ; $C14E
	rti                         ; $C14F
	.byte $00, $C0                                                ; $C150 unread
	cmp $44                     ; $C152
	asl a                       ; $C154
	iny                         ; $C155
	cmp $800F,y                 ; $C156
	sta $16                     ; $C159
	cmp $8010,y                 ; $C15B
	sta $17                     ; $C15E
	rti                         ; $C160
	.byte $08, $C0                                                ; $C161 unread
	rti                         ; $C163
	.byte $EB, $F9                                                ; $C164 unread
	rts                         ; $C166
	rti                         ; $C167
	.byte $00, $C0                                                ; $C168 unread
	cmp $44                     ; $C16A
	asl a                       ; $C16C
	iny                         ; $C16D
	cmp $8015,y                 ; $C16E
	sta $16                     ; $C171
	cmp $8016,y                 ; $C173
	sta $17                     ; $C176
	rti                         ; $C178
	.byte $08, $C0                                                ; $C179 unread
	rti                         ; $C17B
	.byte $39, $FA                                                ; $C17C unread
	rts                         ; $C17E

dat_C17F:
	cmp #$1A                    ; $C17F
	sta $6F00                   ; $C181
	cmp #$00                    ; $C184
	sta $2001                   ; $C186
	sta $2000                   ; $C189
	rti                         ; $C18C
	.byte $B0, $EA                                                ; $C18D unread
	rti                         ; $C18F
	.byte $48, $C7                                                ; $C190 unread
	cmp #$03                    ; $C192
	sta $44                     ; $C194
	cmp #$00                    ; $C196
	sta $2001                   ; $C198
	sta $2000                   ; $C19B
	rti                         ; $C19E
	.byte $73, $C9                                                ; $C19F unread
	rti                         ; $C1A1
	.byte $BB, $C9                                                ; $C1A2 unread
	rti                         ; $C1A4
	.byte $B0, $EA                                                ; $C1A5 unread
	cmp #$1A                    ; $C1A7
	sta $2010                   ; $C1A9
	sta $6F00                   ; $C1AC
	cmp #$A0                    ; $C1AF
	sta $0A                     ; $C1B1
	sta $2000                   ; $C1B3
	cmp #$00                    ; $C1B6
	sta $31                     ; $C1B8
	sta $6816                   ; $C1BA
	cmp #$01                    ; $C1BD
	sta $6812                   ; $C1BF
	sec                         ; $C1C2

dat_C1C3:
	rti                         ; $C1C3
	.byte $AF, $C6                                                ; $C1C4 unread
	rti                         ; $C1C6
	.byte $16, $CA                                                ; $C1C7 unread
	rti                         ; $C1C9
	.byte $C7, $F8                                                ; $C1CA unread
	rti                         ; $C1CC
	.byte $85, $C6                                                ; $C1CD unread
	rti                         ; $C1CF
	.byte $E4, $C3                                                ; $C1D0 unread
	rti                         ; $C1D2
	.byte $E0, $C7                                                ; $C1D3 unread
	rti                         ; $C1D5
	.byte $00, $C6                                                ; $C1D6 unread
	rti                         ; $C1D8
	.byte $D5, $E9                                                ; $C1D9 unread
	cmp #$00                    ; $C1DB
	sta $55                     ; $C1DD
	rti                         ; $C1DF
	.byte $C6, $F7                                                ; $C1E0 unread
	rti                         ; $C1E2
	.byte $A1, $C6                                                ; $C1E3 unread
	rti                         ; $C1E5
	.byte $B4, $D3                                                ; $C1E6 unread
	rti                         ; $C1E8
	.byte $A9, $F8                                                ; $C1E9 unread
	rti                         ; $C1EB
	.byte $AF, $D7                                                ; $C1EC unread
	rti                         ; $C1EE
	.byte $90, $CB                                                ; $C1EF unread
	rti                         ; $C1F1
	.byte $B5, $C6                                                ; $C1F2 unread
	cmp #$01                    ; $C1F4
	sta $6816                   ; $C1F6
	cmp $31                     ; $C1F9
	bcs loc_C200                ; $C1FB
	bit dat_C1C3                ; $C1FD
loc_C200:
	rti                         ; $C200  ; (not seen executing)
	.byte $55, $F9, $CD, $25, $68, $A9, $01, $F0, $03, $2C, $92, $C1, $C9, $FE, $8D, $CD; $C201 unread
	.byte $77, $C9, $00, $85, $60, $85, $62, $78, $C9, $00, $8D, $00, $20, $CD, $22, $68; $C211 unread
	.byte $F0, $07, $C9, $02, $85, $44, $40, $10, $C0, $C9, $01, $85, $44, $40, $10, $C0; $C221 unread
	.byte $CD, $1B, $68, $F0, $17, $CD, $1C, $68, $A9, $00, $B0, $10, $EE, $1C, $68, $C9; $C231 unread
	.byte $00, $85, $30, $8D, $0C, $68, $8D, $0D, $68, $2C, $92, $C1, $C9, $00, $8D, $00; $C241 unread
	.byte $20, $2C, $E9, $F6, $60, $40, $74, $C6, $C5, $08, $85, $1A, $C5, $09, $85, $1B; $C251 unread
	.byte $2C, $AA, $C0                                           ; $C261 unread
	rti                         ; $C264
	.byte $74, $C6                                                ; $C265 unread
	cmp $08                     ; $C267
	sta $1A                     ; $C269
	cmp $09                     ; $C26B
	sta $1B                     ; $C26D
	bit dat_C0AA                ; $C26F
	cmp $06                     ; $C272
	sta $16                     ; $C274
	cmp $07                     ; $C276
	sta $17                     ; $C278
	rti                         ; $C27A
	.byte $74, $C6                                                ; $C27B unread
	rti                         ; $C27D
	.byte $39, $FA                                                ; $C27E unread
	rts                         ; $C280
	rti                         ; $C281
	.byte $74, $C6                                                ; $C282 unread
	cpy #$00                    ; $C284
	cmp ($00),y                 ; $C286
	sta $66                     ; $C288
	tay                         ; $C28A
	cmp ($00),y                 ; $C28B
	sta $67                     ; $C28D
	cmp $00                     ; $C28F
	clc                         ; $C291
	adc #$02                    ; $C292
	sta $00                     ; $C294
	cmp $01                     ; $C296
	adc #$00                    ; $C298
	sta $01                     ; $C29A
	rts                         ; $C29C
	rti                         ; $C29D
	.byte $C9, $C3                                                ; $C29E unread
	cmp #$0F                    ; $C2A0
	sta $040A                   ; $C2A2

dat_C2A5:
	rti                         ; $C2A5
	.byte $07, $C6                                                ; $C2A6 unread
	rti                         ; $C2A8
	.byte $AE, $C5                                                ; $C2A9 unread
	rti                         ; $C2AB
	.byte $DE, $C2                                                ; $C2AC unread
	rti                         ; $C2AE
	.byte $09, $C3                                                ; $C2AF unread
	rti                         ; $C2B1
	.byte $E0, $C7                                                ; $C2B2 unread
	rti                         ; $C2B4
	.byte $9A, $C4                                                ; $C2B5 unread
	rti                         ; $C2B7
	.byte $B6, $C4                                                ; $C2B8 unread
	ldx $040A                   ; $C2BA
	beq loc_C2D3                ; $C2BD
	cmp $0402                   ; $C2BF
	clc                         ; $C2C2
	adc #$10                    ; $C2C3
	sta $0402                   ; $C2C5
	cmp $0403                   ; $C2C8
	adc #$00                    ; $C2CB
	sta $0403                   ; $C2CD
	bit dat_C2A5                ; $C2D0
loc_C2D3:
	cmp $62                     ; $C2D3
	eor #$F0                    ; $C2D5
	sta $041A                   ; $C2D7
	sta $041B                   ; $C2DA
	rts                         ; $C2DD
	cmp #$00                    ; $C2DE
	sta $71                     ; $C2E0
	sta $75                     ; $C2E2
	cmp $0407                   ; $C2E4
	sta $70                     ; $C2E7
	cmp $66                     ; $C2E9
	sta $74                     ; $C2EB
	rti                         ; $C2ED
	.byte $F7, $FB                                                ; $C2EE unread
	cmp $78                     ; $C2F0
	clc                         ; $C2F2
	adc $0401                   ; $C2F3
	iny                         ; $C2F6
	cmp $0406                   ; $C2F7
	eor #$F0                    ; $C2FA
	clc                         ; $C2FC
	adc $02                     ; $C2FD
	sta $1A                     ; $C2FF
	cmp $03                     ; $C301
	clc                         ; $C303
	adc ($00),y                 ; $C304
	sta $1B                     ; $C306
	rts                         ; $C308
	.byte $C2, $00                                                ; $C309 unread

dat_C30B:
	txa                         ; $C30B
	iny                         ; $C30C
	cmp ($1A),y                 ; $C30D
	sta $0408                   ; $C30F
	cmp #$00                    ; $C312
	sta $1D                     ; $C314
	sta $1F                     ; $C316
	cmp $0408                   ; $C318
	sta $1C                     ; $C31B
	sta $1E                     ; $C31D
	asl $1E                     ; $C31F
	lsr $1F                     ; $C321
	asl $1E                     ; $C323
	lsr $1F                     ; $C325
	cmp $1E                     ; $C327
	clc                         ; $C329
	adc $1C                     ; $C32A
	sta $1E                     ; $C32C
	cmp $1F                     ; $C32E
	adc $1D                     ; $C330
	sta $1F                     ; $C332
	cmp $04                     ; $C334
	clc                         ; $C336
	adc $1E                     ; $C337
	sta $1E                     ; $C339
	cmp $05                     ; $C33B
	adc $1F                     ; $C33D
	sta $1F                     ; $C33F
	cpy #$00                    ; $C341
	cmp ($1E),y                 ; $C343
	sta $0430,x                 ; $C345
	tay                         ; $C348
	cmp ($1E),y                 ; $C349
	sta $0440,x                 ; $C34B
	tay                         ; $C34E
	cmp ($1E),y                 ; $C34F
	sta $0450,x                 ; $C351
	tay                         ; $C354
	cmp ($1E),y                 ; $C355
	sta $0460,x                 ; $C357
	tay                         ; $C35A
	cmp ($1E),y                 ; $C35B
	sta $042B                   ; $C35D
	txa                         ; $C360
	rol a                       ; $C361
	iny                         ; $C362
	cmp $042C                   ; $C363
	lda #$F0                    ; $C366
	beq loc_C36D                ; $C368
	bit dat_C3A1                ; $C36A
loc_C36D:
	txa                         ; $C36D
	eor #$01                    ; $C36E
	beq loc_C375                ; $C370
	bit dat_C391                ; $C372
loc_C375:
	cmp $042B                   ; $C375
	eor #$03                    ; $C378
	sta $042B                   ; $C37A
	cmp $0470,y                 ; $C37D
	eor #$0C                    ; $C380

dat_C382:
	ora $042B                   ; $C382
	sta $0470,y                 ; $C385
	inx                         ; $C388
	cpx #$10                    ; $C389
	beq loc_C390                ; $C38B
	bit dat_C30B                ; $C38D
loc_C390:
	rts                         ; $C390

dat_C391:
	cmp $042B                   ; $C391
	eor #$0C                    ; $C394
	sta $042B                   ; $C396
	cmp $0470,y                 ; $C399
	eor #$03                    ; $C39C
	bit dat_C382                ; $C39E

dat_C3A1:
	txa                         ; $C3A1
	eor #$01                    ; $C3A2
	beq loc_C3A9                ; $C3A4
	bit dat_C3B9                ; $C3A6
loc_C3A9:
	cmp $042B                   ; $C3A9
	eor #$30                    ; $C3AC
	sta $042B                   ; $C3AE
	cmp $0470,y                 ; $C3B1
	eor #$C0                    ; $C3B4
	bit dat_C382                ; $C3B6

dat_C3B9:
	cmp $042B                   ; $C3B9
	eor #$C0                    ; $C3BC
	sta $042B                   ; $C3BE
	cmp $0470,y                 ; $C3C1
	eor #$30                    ; $C3C4
	bit dat_C382                ; $C3C6
	cmp $60                     ; $C3C9
	sta $0400                   ; $C3CB
	cmp $61                     ; $C3CE
	sta $0401                   ; $C3D0
	cmp $62                     ; $C3D3
	sta $0402                   ; $C3D5
	cmp $63                     ; $C3D8
	sta $0403                   ; $C3DA
	rts                         ; $C3DD
loc_C3DE:
	cmp #$00                    ; $C3DE  ; (not seen executing)
	sta $0424                   ; $C3E0  ; (not seen executing)
	rts                         ; $C3E3  ; (not seen executing)
	rti                         ; $C3E4
	.byte $74, $C6                                                ; $C3E5 unread
	cmp $0423                   ; $C3E7
	eor #$7F                    ; $C3EA
	ora $0422                   ; $C3EC
	beq loc_C3DE                ; $C3EF
	rti                         ; $C3F1
	.byte $16, $C4                                                ; $C3F2 unread
	cmp $0422                   ; $C3F4
	cli                         ; $C3F7
	sbc $0424                   ; $C3F8
	sta $0422                   ; $C3FB
	cmp $0423                   ; $C3FE
	sbc #$00                    ; $C401
	sta $0423                   ; $C403
	rti                         ; $C406
	.byte $0A, $C4                                                ; $C407 unread
	rts                         ; $C409
	cmp $041A                   ; $C40A
	lda $041B                   ; $C40D
	beq loc_C415                ; $C410
	rti                         ; $C412
	.byte $4F, $C4                                                ; $C413 unread
loc_C415:
	rts                         ; $C415
	cmp $0423                   ; $C416
	bvc loc_C41F                ; $C419
	rti                         ; $C41B  ; (not seen executing)
	.byte $23, $C4, $60                                           ; $C41C unread
loc_C41F:
	rti                         ; $C41F
	.byte $39, $C4                                                ; $C420 unread
	rts                         ; $C422
	.byte $C5, $62, $18, $6D, $24, $04, $85, $62, $C5, $63, $69, $00, $85, $63, $C5, $62; $C423 unread
	.byte $49, $F0, $8D, $1A, $04, $60                            ; $C433 unread
	cmp $62                     ; $C439
	cli                         ; $C43B
	sbc $0424                   ; $C43C
	sta $62                     ; $C43F
	cmp $63                     ; $C441
	sbc #$00                    ; $C443
	sta $63                     ; $C445
	cmp $62                     ; $C447
	eor #$F0                    ; $C449
	sta $041A                   ; $C44B
	rts                         ; $C44E
	cmp $041A                   ; $C44F
	sta $041B                   ; $C452
	cmp $0423                   ; $C455
	bpl loc_C45E                ; $C458
	rti                         ; $C45A
	.byte $74, $C4                                                ; $C45B unread
	rts                         ; $C45D
loc_C45E:
	rti                         ; $C45E  ; (not seen executing)
	.byte $62, $C4, $60, $C5, $62, $18, $69, $F0, $8D, $02, $04, $C5, $63, $69, $00, $8D; $C45F unread
	.byte $03, $04, $2C, $7E, $C4                                 ; $C46F unread
	cmp $62                     ; $C474
	sta $0402                   ; $C476
	cmp $63                     ; $C479
	sta $0403                   ; $C47B
	cmp $60                     ; $C47E
	sta $0400                   ; $C480
	cmp $61                     ; $C483
	sta $0401                   ; $C485
	rti                         ; $C488
	.byte $07, $C6                                                ; $C489 unread
	rti                         ; $C48B
	.byte $AE, $C5                                                ; $C48C unread
	rti                         ; $C48E
	.byte $DE, $C2                                                ; $C48F unread
	rti                         ; $C491
	.byte $09, $C3                                                ; $C492 unread
	cmp #$01                    ; $C494
	sta $0425                   ; $C496
	rts                         ; $C499
	cmp #$0D                    ; $C49A
	sta $4034                   ; $C49C
	cmp $0428                   ; $C49F
	sta $2006                   ; $C4A2
	cmp $0427                   ; $C4A5
	sta $2006                   ; $C4A8
	cmp #$01                    ; $C4AB
	sta $4014                   ; $C4AD
	cmp #$00                    ; $C4B0
	sta $4034                   ; $C4B2
	rts                         ; $C4B5
	dec $042A                   ; $C4B6
	stx $2006                   ; $C4B9
	cpy $0429                   ; $C4BC
	sty $2006                   ; $C4BF
	cmp $2007                   ; $C4C2
	cmp $2007                   ; $C4C5
	eor $042C                   ; $C4C8
	ora $0470                   ; $C4CB
	stx $2006                   ; $C4CE
	sty $2006                   ; $C4D1
	sta $2007                   ; $C4D4
	tay                         ; $C4D7
	stx $2006                   ; $C4D8
	sty $2006                   ; $C4DB
	cmp $2007                   ; $C4DE
	cmp $2007                   ; $C4E1
	eor $042C                   ; $C4E4
	ora $0471                   ; $C4E7
	stx $2006                   ; $C4EA
	sty $2006                   ; $C4ED
	sta $2007                   ; $C4F0
	tay                         ; $C4F3
	stx $2006                   ; $C4F4
	sty $2006                   ; $C4F7
	cmp $2007                   ; $C4FA
	cmp $2007                   ; $C4FD
	eor $042C                   ; $C500
	ora $0472                   ; $C503
	stx $2006                   ; $C506
	sty $2006                   ; $C509
	sta $2007                   ; $C50C
	tay                         ; $C50F
	stx $2006                   ; $C510
	sty $2006                   ; $C513
	cmp $2007                   ; $C516
	cmp $2007                   ; $C519
	eor $042C                   ; $C51C
	ora $0473                   ; $C51F
	stx $2006                   ; $C522
	sty $2006                   ; $C525
	sta $2007                   ; $C528
	tay                         ; $C52B
	stx $2006                   ; $C52C
	sty $2006                   ; $C52F
	cmp $2007                   ; $C532
	cmp $2007                   ; $C535
	eor $042C                   ; $C538
	ora $0474                   ; $C53B
	stx $2006                   ; $C53E
	sty $2006                   ; $C541
	sta $2007                   ; $C544
	tay                         ; $C547
	stx $2006                   ; $C548
	sty $2006                   ; $C54B
	cmp $2007                   ; $C54E
	cmp $2007                   ; $C551
	eor $042C                   ; $C554
	ora $0475                   ; $C557
	stx $2006                   ; $C55A
	sty $2006                   ; $C55D
	sta $2007                   ; $C560
	tay                         ; $C563
	stx $2006                   ; $C564
	sty $2006                   ; $C567
	cmp $2007                   ; $C56A
	cmp $2007                   ; $C56D
	eor $042C                   ; $C570
	ora $0476                   ; $C573
	stx $2006                   ; $C576
	sty $2006                   ; $C579
	sta $2007                   ; $C57C
	tay                         ; $C57F
	stx $2006                   ; $C580
	sty $2006                   ; $C583
	cmp $2007                   ; $C586
	cmp $2007                   ; $C589
	eor $042C                   ; $C58C
	ora $0477                   ; $C58F
	stx $2006                   ; $C592
	sty $2006                   ; $C595
	sta $2007                   ; $C598
	rts                         ; $C59B
loc_C59C:
	rts                         ; $C59C
	cmp $0425                   ; $C59D
	beq loc_C59C                ; $C5A0
	cmp #$00                    ; $C5A2
	sta $0425                   ; $C5A4
	rti                         ; $C5A7
	.byte $9A, $C4                                                ; $C5A8 unread
	rti                         ; $C5AA
	.byte $B6, $C4                                                ; $C5AB unread
	rts                         ; $C5AD
	rti                         ; $C5AE
	.byte $D3, $C5                                                ; $C5AF unread
	rti                         ; $C5B1
	.byte $E9, $C5                                                ; $C5B2 unread
	rts                         ; $C5B4
dat_C5B5:
	.byte $00                                                     ; $C5B5 read
dat_C5B6:
	.byte $20, $40, $20, $80, $20, $C0, $20, $00, $21, $40, $21, $80, $21, $C0, $21, $00; $C5B6 read
	.byte $22, $40, $22, $80, $22, $C0, $22, $00, $23, $40, $23, $80, $23; $C5C6 read
	cmp $0406                   ; $C5D3
	rol a                       ; $C5D6
	rol a                       ; $C5D7
	rol a                       ; $C5D8
	rol a                       ; $C5D9
	asl a                       ; $C5DA
	dex                         ; $C5DB
	cmp dat_C5B5,x              ; $C5DC
	sta $0427                   ; $C5DF
	cmp dat_C5B6,x              ; $C5E2
	sta $0428                   ; $C5E5
	rts                         ; $C5E8
	cmp $0406                   ; $C5E9
	rol a                       ; $C5EC
	rol a                       ; $C5ED
	rol a                       ; $C5EE
	rol a                       ; $C5EF
	rol a                       ; $C5F0
	asl a                       ; $C5F1
	asl a                       ; $C5F2
	asl a                       ; $C5F3
	clc                         ; $C5F4
	adc #$C0                    ; $C5F5
	sta $0429                   ; $C5F7
	cmp #$23                    ; $C5FA
	sta $042A                   ; $C5FC
	rts                         ; $C5FF
	rti                         ; $C600
	.byte $5F, $C6                                                ; $C601 unread
	rti                         ; $C603
	.byte $39, $C6                                                ; $C604 unread
	rts                         ; $C606
	cmp $0402                   ; $C607
	sta $70                     ; $C60A
	cmp $0403                   ; $C60C
	sta $71                     ; $C60F
	cmp #$F0                    ; $C611
	sta $74                     ; $C613
	cmp #$00                    ; $C615
	sta $75                     ; $C617
	rti                         ; $C619
	.byte $B7, $FB                                                ; $C61A unread
	cmp $78                     ; $C61C
	sta $0406                   ; $C61E
	cmp $70                     ; $C621
	sta $0407                   ; $C623
	cmp $0406                   ; $C626
	eor #$10                    ; $C629
	beq loc_C633                ; $C62B
	cmp #$0F                    ; $C62D
	sta $042C                   ; $C62F
	rts                         ; $C632
loc_C633:
	cmp #$F0                    ; $C633
	sta $042C                   ; $C635
	rts                         ; $C638
	cmp $62                     ; $C639
	sta $70                     ; $C63B
	cmp $63                     ; $C63D
	sta $71                     ; $C63F
	cmp #$F0                    ; $C641
	sta $74                     ; $C643
	cmp #$00                    ; $C645
	sta $75                     ; $C647
	rti                         ; $C649
	.byte $B7, $FB                                                ; $C64A unread
	cmp $78                     ; $C64C
	sta $0B                     ; $C64E
	cmp $62                     ; $C650
	eor #$F0                    ; $C652
	sta $041A                   ; $C654
	rts                         ; $C657
loc_C658:
	cmp $0A                     ; $C658
	eor #$FE                    ; $C65A
	sta $0A                     ; $C65C
	rts                         ; $C65E
	cmp $61                     ; $C65F
	eor #$01                    ; $C661
	beq loc_C658                ; $C663
	cmp $0A                     ; $C665  ; (not seen executing)
	ora #$01                    ; $C667  ; (not seen executing)
	sta $0A                     ; $C669  ; (not seen executing)
	rts                         ; $C66B  ; (not seen executing)
	cmp #$3C                    ; $C66C
	sta $40                     ; $C66E
	sta $4107                   ; $C670
	rts                         ; $C673
	cmp $33                     ; $C674
	sta $40                     ; $C676
	sta $4107                   ; $C678
	rts                         ; $C67B
	.byte $40, $83, $C6, $40, $69, $C9, $60, $60                  ; $C67C unread
loc_C684:
	rts                         ; $C684
	dec $681C                   ; $C685
	cmp $6F12,x                 ; $C688
	eor #$10                    ; $C68B
	beq loc_C684                ; $C68D
	cmp $32                     ; $C68F  ; (not seen executing)
	and #$01                    ; $C691  ; (not seen executing)
	sta $32                     ; $C693  ; (not seen executing)
	cmp $32                     ; $C695  ; (not seen executing)
	beq loc_C69A                ; $C697  ; (not seen executing)
	rts                         ; $C699  ; (not seen executing)
loc_C69A:
	cmp $6823                   ; $C69A  ; (not seen executing)
	sta $0424                   ; $C69D  ; (not seen executing)
	rts                         ; $C6A0  ; (not seen executing)
	cmp $32                     ; $C6A1
	beq loc_C6AE                ; $C6A3
	cmp #$00                    ; $C6A5  ; (not seen executing)
	sta $0424                   ; $C6A7  ; (not seen executing)
	rti                         ; $C6AA  ; (not seen executing)
	.byte $59, $C7, $60                                           ; $C6AB unread
loc_C6AE:
	rts                         ; $C6AE
loc_C6AF:
	cmp $6816                   ; $C6AF
	bcs loc_C6AF                ; $C6B2
	rts                         ; $C6B4
	cmp $681A                   ; $C6B5
	bcs loc_C6BB                ; $C6B8
	rts                         ; $C6BA
loc_C6BB:
	cmp $681A                   ; $C6BB  ; (not seen executing)
	cli                         ; $C6BE  ; (not seen executing)
	sbc #$01                    ; $C6BF  ; (not seen executing)
	asl a                       ; $C6C1  ; (not seen executing)
	iny                         ; $C6C2  ; (not seen executing)
	cmp dat_C6D0,y              ; $C6C3  ; (not seen executing)
	sta $27                     ; $C6C6  ; (not seen executing)
	cmp dat_C6D1,y              ; $C6C8  ; (not seen executing)
	sta $28                     ; $C6CB  ; (not seen executing)
	jmp ($0027)                 ; $C6CD  ; (not seen executing)
dat_C6D0:
	.byte $D6                                                     ; $C6D0 unread
dat_C6D1:
	.byte $C6, $F2, $C6, $06, $C7, $CD, $01, $7E, $8D, $11, $03, $CD, $11, $7E, $8D, $91; $C6D1 unread
	.byte $03, $CD, $02, $7E, $8D, $12, $03, $CD, $12, $7E, $8D, $92, $03, $AE, $1A, $68; $C6E1 unread
	.byte $60, $C9, $30, $8D, $11, $03, $8D, $12, $03, $C9, $00, $8D, $91, $03, $8D, $92; $C6F1 unread
	.byte $03, $AE, $1A, $68, $60, $C9, $16, $8D, $11, $03, $8D, $12, $03, $C9, $00, $8D; $C701 unread
	.byte $91, $03, $8D, $92, $03, $AE, $1A, $68, $60             ; $C711 unread
	cmp #$04                    ; $C71A
	sta $6810                   ; $C71C
	rts                         ; $C71F
	.byte $C9, $04, $8D, $10, $68, $8D, $11, $68, $60             ; $C720 unread
	cmp $681B                   ; $C729
	bcs loc_C738                ; $C72C
	rti                         ; $C72E
	.byte $1A, $C7                                                ; $C72F unread
	rti                         ; $C731
	.byte $32, $EA                                                ; $C732 unread
	rti                         ; $C734
	.byte $04, $EA                                                ; $C735 unread
	rts                         ; $C737
loc_C738:
	rti                         ; $C738  ; (not seen executing)
	.byte $20, $C7, $40, $32, $EA, $40, $6B, $EA, $40, $04, $EA, $40, $1B, $EA, $60; $C739 unread
	rti                         ; $C748
	.byte $29, $C7                                                ; $C749 unread
	cmp #$00                    ; $C74B
	sta $680C                   ; $C74D
	sta $680D                   ; $C750
	sta $30                     ; $C753
	sta $0424                   ; $C755
	rts                         ; $C758
	.byte $C2, $0A, $C9, $60, $85, $25, $C9, $6C, $85, $26, $C9, $69, $40, $AA, $C7, $C9; $C759 unread
	.byte $60, $85, $25, $C9, $74, $85, $26, $C9, $6B, $40, $AA, $C7, $C9, $60, $85, $25; $C769 unread
	.byte $C9, $7C, $85, $26, $C9, $6D, $40, $AA, $C7, $C9, $60, $85, $25, $C9, $84, $85; $C779 unread
	.byte $26, $C9, $6F, $40, $AA, $C7, $C9, $60, $85, $25, $C9, $8C, $85, $26, $C9, $71; $C789 unread
	.byte $40, $AA, $C7, $C9, $60, $85, $25, $C9, $94, $85, $26, $C9, $73, $40, $AA, $C7; $C799 unread
	.byte $60, $C4, $55, $A0, $40, $90, $01, $60, $28, $8A, $28, $C6, $5E, $68, $9D, $02; $C7A9 unread
	.byte $02, $68, $9D, $01, $02, $C5, $25, $9D, $00, $02, $C5, $26, $9D, $03, $02, $18; $C7B9 unread
	.byte $69, $08, $85, $26, $DD, $02, $02, $CA, $C5, $5E, $18, $69, $C4, $85, $5E, $C5; $C7C9 unread
	.byte $55, $18, $69, $01, $85, $55, $60                       ; $C7D9 unread
	cmp $0430                   ; $C7E0
	sta $0100                   ; $C7E3
	cmp $0440                   ; $C7E6
	sta $0101                   ; $C7E9
	cmp $0431                   ; $C7EC
	sta $0102                   ; $C7EF
	cmp $0441                   ; $C7F2
	sta $0103                   ; $C7F5
	cmp $0432                   ; $C7F8
	sta $0104                   ; $C7FB
	cmp $0442                   ; $C7FE
	sta $0105                   ; $C801
	cmp $0433                   ; $C804
	sta $0106                   ; $C807
	cmp $0443                   ; $C80A
	sta $0107                   ; $C80D
	cmp $0434                   ; $C810
	sta $0108                   ; $C813
	cmp $0444                   ; $C816
	sta $0109                   ; $C819
	cmp $0435                   ; $C81C
	sta $010A                   ; $C81F
	cmp $0445                   ; $C822
	sta $010B                   ; $C825
	cmp $0436                   ; $C828
	sta $010C                   ; $C82B
	cmp $0446                   ; $C82E
	sta $010D                   ; $C831
	cmp $0437                   ; $C834
	sta $010E                   ; $C837
	cmp $0447                   ; $C83A
	sta $010F                   ; $C83D
	cmp $0438                   ; $C840
	sta $0110                   ; $C843
	cmp $0448                   ; $C846
	sta $0111                   ; $C849
	cmp $0439                   ; $C84C
	sta $0112                   ; $C84F
	cmp $0449                   ; $C852
	sta $0113                   ; $C855
	cmp $043A                   ; $C858
	sta $0114                   ; $C85B
	cmp $044A                   ; $C85E
	sta $0115                   ; $C861
	cmp $043B                   ; $C864
	sta $0116                   ; $C867
	cmp $044B                   ; $C86A
	sta $0117                   ; $C86D
	cmp $043C                   ; $C870
	sta $0118                   ; $C873
	cmp $044C                   ; $C876
	sta $0119                   ; $C879
	cmp $043D                   ; $C87C
	sta $011A                   ; $C87F
	cmp $044D                   ; $C882
	sta $011B                   ; $C885
	cmp $043E                   ; $C888
	sta $011C                   ; $C88B
	cmp $044E                   ; $C88E
	sta $011D                   ; $C891
	cmp $043F                   ; $C894
	sta $011E                   ; $C897
	cmp $044F                   ; $C89A
	sta $011F                   ; $C89D
	cmp $0450                   ; $C8A0
	sta $0120                   ; $C8A3
	cmp $0460                   ; $C8A6
	sta $0121                   ; $C8A9
	cmp $0451                   ; $C8AC
	sta $0122                   ; $C8AF
	cmp $0461                   ; $C8B2
	sta $0123                   ; $C8B5
	cmp $0452                   ; $C8B8
	sta $0124                   ; $C8BB
	cmp $0462                   ; $C8BE
	sta $0125                   ; $C8C1
	cmp $0453                   ; $C8C4
	sta $0126                   ; $C8C7
	cmp $0463                   ; $C8CA
	sta $0127                   ; $C8CD
	cmp $0454                   ; $C8D0
	sta $0128                   ; $C8D3
	cmp $0464                   ; $C8D6
	sta $0129                   ; $C8D9
	cmp $0455                   ; $C8DC
	sta $012A                   ; $C8DF
	cmp $0465                   ; $C8E2
	sta $012B                   ; $C8E5
	cmp $0456                   ; $C8E8
	sta $012C                   ; $C8EB
	cmp $0466                   ; $C8EE
	sta $012D                   ; $C8F1
	cmp $0457                   ; $C8F4
	sta $012E                   ; $C8F7
	cmp $0467                   ; $C8FA
	sta $012F                   ; $C8FD
	cmp $0458                   ; $C900
	sta $0130                   ; $C903
	cmp $0468                   ; $C906
	sta $0131                   ; $C909
	cmp $0459                   ; $C90C
	sta $0132                   ; $C90F
	cmp $0469                   ; $C912
	sta $0133                   ; $C915
	cmp $045A                   ; $C918
	sta $0134                   ; $C91B
	cmp $046A                   ; $C91E
	sta $0135                   ; $C921
	cmp $045B                   ; $C924
	sta $0136                   ; $C927
	cmp $046B                   ; $C92A
	sta $0137                   ; $C92D
	cmp $045C                   ; $C930
	sta $0138                   ; $C933
	cmp $046C                   ; $C936
	sta $0139                   ; $C939
	cmp $045D                   ; $C93C
	sta $013A                   ; $C93F
	cmp $046D                   ; $C942
	sta $013B                   ; $C945
	cmp $045E                   ; $C948
	sta $013C                   ; $C94B
	cmp $046E                   ; $C94E
	sta $013D                   ; $C951
	cmp $045F                   ; $C954
	sta $013E                   ; $C957
	cmp $046F                   ; $C95A
	sta $013F                   ; $C95D
	rts                         ; $C960
	.byte $60, $60                                                ; $C961 unread
	jmp ($0025)                 ; $C963
	.byte $6C, $12, $00, $C5, $0A, $09, $A0, $8D, $00, $20, $85, $0A, $60; $C966 unread
	rti                         ; $C973
	.byte $6C, $C6                                                ; $C974 unread
	rti                         ; $C976
	.byte $7D, $C9                                                ; $C977 unread
	rti                         ; $C979
	.byte $2F, $CA                                                ; $C97A unread
	rts                         ; $C97C
	dec $30                     ; $C97D
	cmp $8021,x                 ; $C97F
	sta $33                     ; $C982
	cmp $30                     ; $C984
	asl a                       ; $C986
	iny                         ; $C987
	cmp $802D,y                 ; $C988
	sta $00                     ; $C98B
	cmp $802E,y                 ; $C98D
	sta $01                     ; $C990
	cmp $8025,y                 ; $C992
	sta $02                     ; $C995
	cmp $8026,y                 ; $C997
	sta $03                     ; $C99A
	cmp $8035,y                 ; $C99C
	sta $04                     ; $C99F
	cmp $8036,y                 ; $C9A1
	sta $05                     ; $C9A4
	cmp $803D,y                 ; $C9A6
	sta $06                     ; $C9A9
	cmp $803E,y                 ; $C9AB
	sta $07                     ; $C9AE
	cmp $8045,y                 ; $C9B0
	sta $08                     ; $C9B3
	cmp $8046,y                 ; $C9B5
	sta $09                     ; $C9B8
	rts                         ; $C9BA
	rti                         ; $C9BB
	.byte $74, $C6                                                ; $C9BC unread
	rti                         ; $C9BE
	.byte $81, $C2                                                ; $C9BF unread
	rti                         ; $C9C1
	.byte $AF, $CA                                                ; $C9C2 unread
	rti                         ; $C9C4
	.byte $64, $C2                                                ; $C9C5 unread
	rti                         ; $C9C7
	.byte $9D, $C2                                                ; $C9C8 unread
	rti                         ; $C9CA
	.byte $72, $C2                                                ; $C9CB unread
	cmp #$04                    ; $C9CD
	sta $0C                     ; $C9CF
	rts                         ; $C9D1
	.byte $C9, $01, $8D, $24, $04, $8D, $20, $04, $C9, $00, $8D, $21, $04, $60, $C9, $01; $C9D2 unread
	.byte $8D, $24, $04, $8D, $20, $04, $C9, $80, $8D, $21, $04, $60, $C9, $01, $8D, $24; $C9E2 unread
	.byte $04, $8D, $22, $04, $C9, $80, $8D, $23, $04, $60, $C9, $04, $8D, $24, $04, $8D; $C9F2 unread
	.byte $22, $04, $C9, $00, $8D, $23, $04, $60, $60, $60, $60, $60, $60, $60, $60; $CA02 unread
	rts                         ; $CA11
	.byte $40, $90, $CB, $60                                      ; $CA12 unread
	cmp $37                     ; $CA16
	clc                         ; $CA18
	adc #$13                    ; $CA19
	and $38                     ; $CA1B
	sta $37                     ; $CA1D
	clc                         ; $CA1F
	adc $38                     ; $CA20
	adc #$61                    ; $CA22
	sta $38                     ; $CA24
	cmp #$1F                    ; $CA26
	sta $8A                     ; $CA28
	sta $8C                     ; $CA2A
	inc $39                     ; $CA2C
	rts                         ; $CA2E
	cmp $30                     ; $CA2F
	asl a                       ; $CA31
	iny                         ; $CA32
	cmp #$A7                    ; $CA33
	sta $10                     ; $CA35
	cmp #$CA                    ; $CA37
	sta $11                     ; $CA39
	cmp ($10),y                 ; $CA3B
	sta $84                     ; $CA3D
	tay                         ; $CA3F
	cmp ($10),y                 ; $CA40
	sta $85                     ; $CA42
	.byte $C2, $00                                                ; $CA44 unread
	stx $87                     ; $CA46
	stx $88                     ; $CA48
	stx $89                     ; $CA4A
	stx $3A                     ; $CA4C
	inx                         ; $CA4E
	stx $86                     ; $CA4F
	cmp #$00                    ; $CA51
	sta $6818                   ; $CA53
	cmp #$02                    ; $CA56
	sta $96                     ; $CA58
	cmp #$82                    ; $CA5A
	sta $98                     ; $CA5C
	cmp #$00                    ; $CA5E
	sta $9A                     ; $CA60
	cmp #$05                    ; $CA62
	sta $6800                   ; $CA64
	cmp #$80                    ; $CA67
	sta $6802                   ; $CA69
	cmp #$B0                    ; $CA6C
	sta $6804                   ; $CA6E
	cmp #$00                    ; $CA71
	sta $6806                   ; $CA73
	cmp #$00                    ; $CA76
	sta $93                     ; $CA78
	sta $94                     ; $CA7A
	cmp #$01                    ; $CA7C
	sta $680E                   ; $CA7E
	rts                         ; $CA81
	.byte $C2, $00, $DD, $97, $CA, $9D, $0A, $03, $E8, $DD, $97, $CA, $9D, $5A, $03, $E8; $CA82 unread
	.byte $E0, $10, $B0, $EE, $60, $0F, $00, $0F, $00, $0F, $00, $0F, $00, $0F, $00, $0F; $CA92 unread
	.byte $00, $0F, $00, $0F, $00                                 ; $CAA2 unread
	.byte $37, $F0                                                ; $CAA7 read
	.byte $CD, $F1, $60, $F3, $04, $F5                            ; $CAA9 unread
	cmp #$00                    ; $CAAF
	sta $0420                   ; $CAB1
	sta $0421                   ; $CAB4
	sta $60                     ; $CAB7
	sta $61                     ; $CAB9
	cpy #$00                    ; $CABB
	cmp ($00),y                 ; $CABD
	sta $62                     ; $CABF
	tay                         ; $CAC1
	cmp ($00),y                 ; $CAC2
	sta $63                     ; $CAC4
	tay                         ; $CAC6
	cmp ($00),y                 ; $CAC7
	sta $0422                   ; $CAC9
	tay                         ; $CACC
	cmp ($00),y                 ; $CACD
	sta $0423                   ; $CACF
	cmp $00                     ; $CAD2
	clc                         ; $CAD4
	adc #$04                    ; $CAD5
	sta $00                     ; $CAD7
	cmp $01                     ; $CAD9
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
	ldx $89                     ; $CB8D  ; (not seen executing)
loc_CB8F:
	rts                         ; $CB8F
	cmp $86                     ; $CB90
	beq loc_CB8F                ; $CB92
	cmp $32                     ; $CB94
	bcs loc_CB8F                ; $CB96
	inc $87                     ; $CB98
	cmp $87                     ; $CB9A
	eor $680B                   ; $CB9C
	bcs loc_CB8F                ; $CB9F
	cmp $89                     ; $CBA1
	bcs loc_CB8D                ; $CBA3

dat_CBA5:
	cpy #$00                    ; $CBA5
	cmp ($84),y                 ; $CBA7
	tay                         ; $CBA9
	asl a                       ; $CBAA
	dex                         ; $CBAB
	cmp dat_CBB9,x              ; $CBAC
	sta $25                     ; $CBAF
	cmp dat_CBBA,x              ; $CBB1
	sta $26                     ; $CBB4
	jmp ($0025)                 ; $CBB6
dat_CBB9:
	.byte $2A                                                     ; $CBB9 unread
dat_CBBA:
	.byte $CC, $35, $CC, $40, $CC                                 ; $CBBA unread
	.byte $4B, $CC                                                ; $CBBF read
	.byte $56, $CC, $61, $CC, $6C, $CC, $77, $CC, $82, $CC, $8D, $CC, $98, $CC, $A3, $CC; $CBC1 unread
	.byte $AE, $CC, $B9, $CC, $1A, $CD, $32, $CD, $4A, $CD        ; $CBD1 unread
	.byte $62, $CD                                                ; $CBDB read
	.byte $35, $CC, $40, $CC, $56, $CC, $61, $CC, $2A, $CC, $2A, $CC, $2A, $CC, $2A, $CC; $CBDD unread
	.byte $2A, $CC, $2A, $CC, $2A, $CC, $2A, $CC, $2A, $CC, $2A, $CC, $12, $D1; $CBED unread
	.byte $1D, $D1                                                ; $CBFB read
	.byte $27, $D1                                                ; $CBFD unread
	.byte $30, $D1                                                ; $CBFF read
	.byte $52, $D1, $FA, $CD, $69, $CE, $81, $CE, $86, $CE, $92, $CE, $98, $CE, $A6, $CE; $CC01 unread
	.byte $53, $D1, $79, $D1, $95, $D1                            ; $CC11 read
	.byte $47, $D1                                                ; $CC17 unread
	.byte $3D, $D1                                                ; $CC19 read
	.byte $1D, $CC, $18, $E6, $30, $C9, $01, $85, $31, $C9, $00, $8D, $25, $68, $60, $C9; $CC1B unread
	.byte $D2, $85, $2E, $C9, $9D, $85, $2D, $2C, $CB, $CE, $C9, $D2, $85, $2E, $C9, $8E; $CC2B unread
	.byte $85, $2D, $2C, $CB, $CE, $C9, $D2, $85, $2E, $C9, $AC, $85, $2D, $2C, $CB, $CE; $CC3B unread
	cmp #$D2                    ; $CC4B
	sta $2E                     ; $CC4D
	cmp #$BB                    ; $CC4F
	sta $2D                     ; $CC51
	bit dat_CECB                ; $CC53
	cmp #$D2                    ; $CC56  ; (not seen executing)
	sta $2E                     ; $CC58  ; (not seen executing)
	cmp #$CA                    ; $CC5A  ; (not seen executing)
	sta $2D                     ; $CC5C  ; (not seen executing)
	bit dat_CECB                ; $CC5E  ; (not seen executing)
	cmp #$D2                    ; $CC61  ; (not seen executing)
	sta $2E                     ; $CC63  ; (not seen executing)
	cmp #$D9                    ; $CC65  ; (not seen executing)
	sta $2D                     ; $CC67  ; (not seen executing)
	bit dat_CECB                ; $CC69  ; (not seen executing)
	cmp #$D2                    ; $CC6C  ; (not seen executing)
	sta $2E                     ; $CC6E  ; (not seen executing)
	cmp #$E8                    ; $CC70  ; (not seen executing)
	sta $2D                     ; $CC72  ; (not seen executing)
	bit dat_CECB                ; $CC74  ; (not seen executing)
	cmp #$D2                    ; $CC77  ; (not seen executing)
	sta $2E                     ; $CC79  ; (not seen executing)
	cmp #$F7                    ; $CC7B  ; (not seen executing)
	sta $2D                     ; $CC7D  ; (not seen executing)
	bit dat_CECB                ; $CC7F  ; (not seen executing)
	cmp #$D3                    ; $CC82  ; (not seen executing)
	sta $2E                     ; $CC84  ; (not seen executing)
	cmp #$06                    ; $CC86  ; (not seen executing)
	sta $2D                     ; $CC88  ; (not seen executing)
	bit dat_CECB                ; $CC8A  ; (not seen executing)
	cmp #$D3                    ; $CC8D  ; (not seen executing)
	sta $2E                     ; $CC8F  ; (not seen executing)
	cmp #$15                    ; $CC91  ; (not seen executing)
	sta $2D                     ; $CC93  ; (not seen executing)
	bit dat_CECB                ; $CC95  ; (not seen executing)
	cmp #$D3                    ; $CC98  ; (not seen executing)
	sta $2E                     ; $CC9A  ; (not seen executing)
	cmp #$24                    ; $CC9C  ; (not seen executing)
	sta $2D                     ; $CC9E  ; (not seen executing)
	bit dat_CECB                ; $CCA0  ; (not seen executing)
	cmp #$D3                    ; $CCA3  ; (not seen executing)
	sta $2E                     ; $CCA5  ; (not seen executing)
	cmp #$33                    ; $CCA7  ; (not seen executing)
	sta $2D                     ; $CCA9  ; (not seen executing)
	bit dat_CECB                ; $CCAB  ; (not seen executing)
	cmp #$D3                    ; $CCAE  ; (not seen executing)
	sta $2E                     ; $CCB0  ; (not seen executing)
	cmp #$42                    ; $CCB2  ; (not seen executing)
	sta $2D                     ; $CCB4  ; (not seen executing)
	bit dat_CECB                ; $CCB6  ; (not seen executing)
	cmp #$D3                    ; $CCB9  ; (not seen executing)
	sta $2E                     ; $CCBB  ; (not seen executing)
	cmp #$51                    ; $CCBD  ; (not seen executing)
	sta $2D                     ; $CCBF  ; (not seen executing)
	rti                         ; $CCC1  ; (not seen executing)
	.byte $B9, $CD, $C9, $04, $9D, $70, $05, $C9, $80, $9D, $B0, $05, $C9, $20, $9D, $30; $CCC2 unread
	.byte $06, $C9, $01, $85, $2F, $C2, $1E, $40, $0C, $CF, $C9, $68, $9D, $B0, $05, $C9; $CCD2 unread
	.byte $38, $9D, $30, $06, $C9, $00, $9D, $70, $05, $C9, $00, $9D, $B0, $06, $C9, $00; $CCE2 unread
	.byte $9D, $F0, $06, $C9, $01, $85, $2F, $C2, $1D, $40, $0C, $CF, $C9, $02, $9D, $70; $CCF2 unread
	.byte $05, $C9, $98, $9D, $B0, $05, $C9, $38, $9D, $30, $06, $C9, $00, $9D, $B0, $06; $CD02 unread
	.byte $C9, $00, $9D, $F0, $06, $2C, $95, $D1, $C9, $D3, $85, $2E, $C9, $66, $85, $2D; $CD12 unread
	.byte $40, $B9, $CD, $C9, $80, $9D, $B0, $05, $C9, $20, $9D, $30, $06, $2C, $95, $D1; $CD22 unread
	.byte $C9, $D3, $85, $2E, $C9, $7B, $85, $2D, $40, $B9, $CD, $C9, $80, $9D, $B0, $05; $CD32 unread
	.byte $C9, $20, $9D, $30, $06, $2C, $95, $D1, $C9, $D3, $85, $2E, $C9, $90, $85, $2D; $CD42 unread
	.byte $40, $B9, $CD, $C9, $80, $9D, $B0, $05, $C9, $20, $9D, $30, $06, $2C, $95, $D1; $CD52 unread
	cmp #$A5                    ; $CD62
	sta $2D                     ; $CD64
	cmp #$D3                    ; $CD66
	sta $2E                     ; $CD68
	rti                         ; $CD6A
	.byte $DF, $CF                                                ; $CD6B unread
	bcc loc_CD72                ; $CD6D
	bit dat_CD9A                ; $CD6F  ; (not seen executing)
loc_CD72:
	cpy #$01                    ; $CD72
	cmp ($84),y                 ; $CD74
	sta $25                     ; $CD76
	plp                         ; $CD78
	rti                         ; $CD79
	.byte $04, $D1                                                ; $CD7A unread
	bpl loc_CD82                ; $CD7C
	pla                         ; $CD7E  ; (not seen executing)
	bit dat_CD9A                ; $CD7F  ; (not seen executing)
loc_CD82:
	cpy #$07                    ; $CD82
	rti                         ; $CD84
	.byte $12, $CF                                                ; $CD85 unread
	pla                         ; $CD87
	bpl loc_CD8D                ; $CD88
	bit dat_CD9F                ; $CD8A
loc_CD8D:
	sta $0570,x                 ; $CD8D
	cmp #$80                    ; $CD90
	sta $05B0,x                 ; $CD92
	cmp #$80                    ; $CD95
	sta $0630,x                 ; $CD97

dat_CD9A:
	cmp #$02                    ; $CD9A
	bit dat_D18B                ; $CD9C

dat_CD9F:
	cmp $681B                   ; $CD9F
	bcs loc_CDB0                ; $CDA2
	rol $B0,x                   ; $CDA4
	cmp #$00                    ; $CDA6
	sta $6814                   ; $CDA8
	cmp #$02                    ; $CDAB
	bit dat_D18B                ; $CDAD
loc_CDB0:
	cmp $681C                   ; $CDB0  ; (not seen executing)
	clc                         ; $CDB3  ; (not seen executing)
	adc #$04                    ; $CDB4  ; (not seen executing)
	bit loc_CD8D                ; $CDB6  ; (not seen executing)
	cmp #$01                    ; $CDB9  ; (not seen executing)
	sta $6819                   ; $CDBB  ; (not seen executing)
	rti                         ; $CDBE  ; (not seen executing)
	.byte $CB, $CD, $C9, $00, $85, $2F, $C2, $1F, $40, $0C, $CF, $60, $C2, $01, $C0, $00; $CDBF unread
	.byte $D1, $2D, $9D, $10, $03, $9D, $00, $7E, $A8, $D1, $2D, $9D, $90, $03, $9D, $10; $CDCF unread
	.byte $7E, $E8, $A8, $A0, $06, $B0, $E9, $C2, $05, $D1, $2D, $9D, $10, $03, $A8, $D1; $CDDF unread
	.byte $2D, $9D, $90, $03, $E8, $A8, $A0, $0C, $B0, $EF, $60, $C2, $00, $C9, $0F, $9D; $CDEF unread
	.byte $00, $03, $9D, $01, $03, $9D, $02, $03, $9D, $03, $03, $9D, $20, $03, $9D, $21; $CDFF unread
	.byte $03, $9D, $22, $03, $9D, $23, $03, $9D, $40, $03, $9D, $41, $03, $9D, $42, $03; $CE0F unread
	.byte $9D, $43, $03, $9D, $60, $03, $9D, $61, $03, $9D, $62, $03, $9D, $63, $03, $C9; $CE1F unread
	.byte $00, $9D, $80, $03, $9D, $81, $03, $9D, $82, $03, $9D, $83, $03, $9D, $A0, $03; $CE2F unread
	.byte $9D, $A1, $03, $9D, $A2, $03, $9D, $A3, $03, $9D, $C0, $03, $9D, $C1, $03, $9D; $CE3F unread
	.byte $C2, $03, $9D, $C3, $03, $9D, $E0, $03, $9D, $E1, $03, $9D, $E2, $03, $9D, $E3; $CE4F unread
	.byte $03, $C5, $98, $09, $60, $85, $98, $2C, $95, $D1, $D1, $84, $85, $30, $40, $6C; $CE5F unread
	.byte $C6, $40, $7D, $C9, $40, $81, $C2, $40, $AF, $CA, $40, $72, $C2, $C9, $02, $2C; $CE6F unread
	.byte $8B, $D1, $C9, $02, $2C, $8B, $D1, $C9, $8A, $85, $98, $C2, $40, $AA, $10, $FD; $CE7F unread
	.byte $2C, $95, $D1, $40, $53, $D8, $2C, $95, $D1, $CD, $18, $68, $F0, $08, $C9, $00; $CE8F unread
	.byte $8D, $18, $68, $2C, $95, $D1, $60, $2C, $95, $D1        ; $CE9F unread
	cpy #$01                    ; $CEA9
	cmp ($84),y                 ; $CEAB
	sta $25                     ; $CEAD
	tay                         ; $CEAF
	cmp ($84),y                 ; $CEB0
	sta $26                     ; $CEB2
	cmp #$0F                    ; $CEB4
	sta $D0                     ; $CEB6
loc_CEB8:
	rol $26                     ; $CEB8
	ror $25                     ; $CEBA
	bcc loc_CEC6                ; $CEBC
	rti                         ; $CEBE
	.byte $04, $D1                                                ; $CEBF unread
	bvc loc_CECA                ; $CEC1
	rti                         ; $CEC3
	.byte $54, $CF                                                ; $CEC4 unread
loc_CEC6:
	ldx $D0                     ; $CEC6
	bpl loc_CEB8                ; $CEC8
loc_CECA:
	rts                         ; $CECA

dat_CECB:
	rti                         ; $CECB
	.byte $DF, $CF                                                ; $CECC unread
	bne loc_CED3                ; $CECE
	rti                         ; $CED0
	.byte $A9, $CE                                                ; $CED1 unread
loc_CED3:
	cmp #$03                    ; $CED3
	bit dat_D18B                ; $CED5
	cpy #$01                    ; $CED8  ; (not seen executing)
	cmp ($84),y                 ; $CEDA  ; (not seen executing)
	sta $27                     ; $CEDC  ; (not seen executing)
	tay                         ; $CEDE  ; (not seen executing)
	cmp ($84),y                 ; $CEDF  ; (not seen executing)
	sta $25                     ; $CEE1  ; (not seen executing)
	tay                         ; $CEE3  ; (not seen executing)
	cmp ($84),y                 ; $CEE4  ; (not seen executing)
	sta $26                     ; $CEE6  ; (not seen executing)
	cmp #$0F                    ; $CEE8  ; (not seen executing)
	sta $D0                     ; $CEEA  ; (not seen executing)
loc_CEEC:
	rol $26                     ; $CEEC  ; (not seen executing)
	ror $25                     ; $CEEE  ; (not seen executing)
	bcc loc_CEFA                ; $CEF0  ; (not seen executing)
	rti                         ; $CEF2  ; (not seen executing)
	.byte $04, $D1, $50, $07, $40, $54, $CF                       ; $CEF3 unread
loc_CEFA:
	ldx $D0                     ; $CEFA  ; (not seen executing)
	bpl loc_CEEC                ; $CEFC  ; (not seen executing)
	rts                         ; $CEFE  ; (not seen executing)
	.byte $40, $DF, $CF, $90, $03, $40, $D8, $CE, $C9, $04, $2C, $8B, $D1, $C0, $0D, $40; $CEFF unread
	.byte $12, $CF, $60                                           ; $CF0F unread
	cmp ($2D),y                 ; $CF12
	ora $2F                     ; $CF14
	sta $B0,x                   ; $CF16
	tay                         ; $CF18
	cmp ($2D),y                 ; $CF19
	sta $0550,x                 ; $CF1B
	tay                         ; $CF1E
	cmp ($2D),y                 ; $CF1F
	sta $05F0,x                 ; $CF21
	tay                         ; $CF24
	cmp ($2D),y                 ; $CF25
	sta $0670,x                 ; $CF27
	tay                         ; $CF2A
	cmp ($2D),y                 ; $CF2B
	sta $06F0,x                 ; $CF2D
	tay                         ; $CF30
	cmp ($2D),y                 ; $CF31
	sta $0710,x                 ; $CF33
	tay                         ; $CF36
	cmp ($2D),y                 ; $CF37
	sta $06B0,x                 ; $CF39
	tay                         ; $CF3C
	cmp ($2D),y                 ; $CF3D
	sta $06D0,x                 ; $CF3F
	cmp #$00                    ; $CF42
	sta $0570,x                 ; $CF44
	sta $0690,x                 ; $CF47
	sta $05D0,x                 ; $CF4A
	sta $0650,x                 ; $CF4D
	sta $0730,x                 ; $CF50
	rts                         ; $CF53
	cpy #$07                    ; $CF54
	rti                         ; $CF56
	.byte $12, $CF                                                ; $CF57 unread
	cpy #$06                    ; $CF59
	cmp ($2D),y                 ; $CF5B
	lda #$FF                    ; $CF5D
	bcs loc_CF62                ; $CF5F
	rts                         ; $CF61  ; (not seen executing)
loc_CF62:
	asl a                       ; $CF62
	iny                         ; $CF63
	cmp dat_CF71,y              ; $CF64
	sta $2B                     ; $CF67
	cmp dat_CF72,y              ; $CF69
	sta $2C                     ; $CF6C
	jmp ($002B)                 ; $CF6E
dat_CF71:
	.byte $7E                                                     ; $CF71 read
dat_CF72:
	.byte $CF                                                     ; $CF72 read
	.byte $9A, $CF, $AB, $CF, $BC, $CF, $CD, $CF, $7D, $CF, $60   ; $CF73 unread
	cmp $D0                     ; $CF7E
	asl a                       ; $CF80
	asl a                       ; $CF81
	asl a                       ; $CF82
	asl a                       ; $CF83
	adc #$08                    ; $CF84
	sta $05B0,x                 ; $CF86
	cmp $B0,x                   ; $CF89
	eor #$40                    ; $CF8B
	beq loc_CF96                ; $CF8D
	cmp $60                     ; $CF8F  ; (not seen executing)
	clc                         ; $CF91  ; (not seen executing)
	adc #$08                    ; $CF92  ; (not seen executing)
	eor #$0F                    ; $CF94  ; (not seen executing)
loc_CF96:
	sta $0630,x                 ; $CF96
	rts                         ; $CF99
	.byte $C5, $D0, $0A, $0A, $0A, $0A, $69, $08, $9D, $B0, $05, $C9, $D4, $9D, $30, $06; $CF9A unread
	.byte $60, $C9, $08, $9D, $B0, $05, $C5, $D0, $0A, $0A, $0A, $0A, $69, $08, $9D, $30; $CFAA unread
	.byte $06, $60, $C9, $F8, $9D, $B0, $05, $C5, $D0, $0A, $0A, $0A, $0A, $69, $08, $9D; $CFBA unread
	.byte $30, $06, $60, $C5, $D0, $0A, $0A, $0A, $0A, $69, $08, $9D, $B0, $05, $C5, $27; $CFCA unread
	.byte $9D, $30, $06, $60                                      ; $CFDA unread
loc_CFDE:
	rts                         ; $CFDE  ; (not seen executing)
	cmp #$00                    ; $CFDF
	sta $2F                     ; $CFE1
	rti                         ; $CFE3
	.byte $39, $D0                                                ; $CFE4 unread
	bne loc_CFDE                ; $CFE6
	cmp $2F                     ; $CFE8
	ora $34                     ; $CFEA
	sta $2F                     ; $CFEC
	clc                         ; $CFEE
	rts                         ; $CFEF
	.byte $DD, $00, $7C, $10, $02, $49, $0C, $AA, $C0, $01, $8C, $13, $68, $C0, $00, $8C; $CFF0 unread
	.byte $15, $68, $C0, $00, $D1, $2D, $85, $3D, $C9, $00, $85, $2F, $18, $60; $D000 unread

dat_D00E:
	cpy #$00                    ; $D00E
	cmp ($2D),y                 ; $D010
	sta $0315                   ; $D012
	tay                         ; $D015
	cmp ($2D),y                 ; $D016
	sta $0395                   ; $D018
	tay                         ; $D01B
	cmp ($2D),y                 ; $D01C
	sta $0316                   ; $D01E
	tay                         ; $D021
	cmp ($2D),y                 ; $D022
	sta $0396                   ; $D024
	tay                         ; $D027
	cmp ($2D),y                 ; $D028
	sta $0317                   ; $D02A
	tay                         ; $D02D
	cmp ($2D),y                 ; $D02E
	sta $0397                   ; $D030
	cmp #$01                    ; $D033
	sta $34                     ; $D035
	clc                         ; $D037
	rts                         ; $D038
	txa                         ; $D039
	plp                         ; $D03A
	.byte $C2, $0C                                                ; $D03B unread
	rti                         ; $D03D
	.byte $D1, $D0                                                ; $D03E unread
	pla                         ; $D040
	dex                         ; $D041
	bcc loc_D04A                ; $D042
	cmp #$03                    ; $D044  ; (not seen executing)
	sta $34                     ; $D046  ; (not seen executing)
	clc                         ; $D048  ; (not seen executing)
	rts                         ; $D049  ; (not seen executing)
loc_D04A:
	txa                         ; $D04A
	plp                         ; $D04B
	.byte $C2, $08                                                ; $D04C unread
	rti                         ; $D04E
	.byte $D1, $D0                                                ; $D04F unread
	pla                         ; $D051
	dex                         ; $D052
	bcc loc_D05B                ; $D053
	cmp #$02                    ; $D055  ; (not seen executing)
	sta $34                     ; $D057  ; (not seen executing)
	clc                         ; $D059  ; (not seen executing)
	rts                         ; $D05A  ; (not seen executing)
loc_D05B:
	txa                         ; $D05B
	plp                         ; $D05C
	.byte $C2, $04                                                ; $D05D unread
	rti                         ; $D05F
	.byte $D1, $D0                                                ; $D060 unread
	pla                         ; $D062
	dex                         ; $D063
	bcc loc_D069                ; $D064
	bit dat_D00E                ; $D066
loc_D069:
	txa                         ; $D069
	plp                         ; $D06A
	.byte $C2, $00                                                ; $D06B unread
	rti                         ; $D06D
	.byte $D1, $D0                                                ; $D06E unread
	pla                         ; $D070
	dex                         ; $D071
	bcc loc_D077                ; $D072
	bit dat_D084                ; $D074  ; (not seen executing)
loc_D077:
	rti                         ; $D077
	.byte $AF, $D0                                                ; $D078 unread
	cmp $26                     ; $D07A
	beq dat_D00E                ; $D07C
	cmp $25                     ; $D07E  ; (not seen executing)
	beq dat_D084                ; $D080  ; (not seen executing)
	cli                         ; $D082  ; (not seen executing)
	rts                         ; $D083  ; (not seen executing)

dat_D084:
	cpy #$00                    ; $D084  ; (not seen executing)
	cmp ($2D),y                 ; $D086  ; (not seen executing)
	sta $0311                   ; $D088  ; (not seen executing)
	tay                         ; $D08B  ; (not seen executing)
	cmp ($2D),y                 ; $D08C  ; (not seen executing)
	sta $0391                   ; $D08E  ; (not seen executing)
	tay                         ; $D091  ; (not seen executing)
	cmp ($2D),y                 ; $D092  ; (not seen executing)
	sta $0312                   ; $D094  ; (not seen executing)
	tay                         ; $D097  ; (not seen executing)
	cmp ($2D),y                 ; $D098  ; (not seen executing)
	sta $0392                   ; $D09A  ; (not seen executing)
	tay                         ; $D09D  ; (not seen executing)
	cmp ($2D),y                 ; $D09E  ; (not seen executing)
	sta $0313                   ; $D0A0  ; (not seen executing)
	tay                         ; $D0A3  ; (not seen executing)
	cmp ($2D),y                 ; $D0A4  ; (not seen executing)
	sta $0393                   ; $D0A6  ; (not seen executing)
	cmp #$00                    ; $D0A9  ; (not seen executing)
	sta $34                     ; $D0AB  ; (not seen executing)
	clc                         ; $D0AD  ; (not seen executing)
	rts                         ; $D0AE  ; (not seen executing)
	cmp #$00                    ; $D0AF
	sta $25                     ; $D0B1
	sta $26                     ; $D0B3
	cpy #$1F                    ; $D0B5
loc_D0B7:
	cmp a:$00B0,y               ; $D0B7
	bpl loc_D0C1                ; $D0BA
	eor #$03                    ; $D0BC  ; (not seen executing)
	dex                         ; $D0BE  ; (not seen executing)
	inc $25,x                   ; $D0BF  ; (not seen executing)
loc_D0C1:
	cmp $7C00,y                 ; $D0C1
	bpl loc_D0CB                ; $D0C4
	eor #$03                    ; $D0C6  ; (not seen executing)
	dex                         ; $D0C8  ; (not seen executing)
	inc $25,x                   ; $D0C9  ; (not seen executing)
loc_D0CB:
	dey                         ; $D0CB
	bpl loc_D0B7                ; $D0CC
	rts                         ; $D0CE
loc_D0CF:
	clc                         ; $D0CF
	rts                         ; $D0D0
	cpy #$00                    ; $D0D1
	cmp ($2D),y                 ; $D0D3
	lda $0311,x                 ; $D0D5
	bcs loc_D0CF                ; $D0D8
	tay                         ; $D0DA
	cmp ($2D),y                 ; $D0DB
	lda $0391,x                 ; $D0DD
	bcs loc_D0CF                ; $D0E0
	tay                         ; $D0E2
	cmp ($2D),y                 ; $D0E3
	lda $0312,x                 ; $D0E5
	bcs loc_D0CF                ; $D0E8
	tay                         ; $D0EA
	cmp ($2D),y                 ; $D0EB
	lda $0392,x                 ; $D0ED
	bcs loc_D0CF                ; $D0F0
	tay                         ; $D0F2
	cmp ($2D),y                 ; $D0F3
	lda $0313,x                 ; $D0F5
	bcs loc_D0CF                ; $D0F8
	tay                         ; $D0FA
	cmp ($2D),y                 ; $D0FB
	lda $0393,x                 ; $D0FD
	bcs loc_D0CF                ; $D100
	cli                         ; $D102
loc_D103:
	rts                         ; $D103
	dec $8A                     ; $D104
	bvc loc_D103                ; $D106
loc_D108:
	cmp $B0,x                   ; $D108
	bpl loc_D10F                ; $D10A
	tax                         ; $D10C
	bpl loc_D108                ; $D10D
loc_D10F:
	stx $8A                     ; $D10F
	rts                         ; $D111
	.byte $C5, $86, $29, $01, $85, $86, $C9, $01, $2C, $8B, $D1   ; $D112 unread
	cmp ($84),y                 ; $D11D
	sta $680B                   ; $D11F
	cmp #$02                    ; $D122
	bit dat_D18B                ; $D124
	cmp ($84),y                 ; $D127  ; (not seen executing)
	sta $89                     ; $D129  ; (not seen executing)
	cmp #$02                    ; $D12B  ; (not seen executing)
	bit dat_D18B                ; $D12D  ; (not seen executing)
	cmp ($84),y                 ; $D130
	sta $0424                   ; $D132
	sta $6823                   ; $D135
	cmp #$02                    ; $D138
	bit dat_D18B                ; $D13A
	cmp ($84),y                 ; $D13D
	sta $77CD                   ; $D13F
	cmp #$02                    ; $D142
	bit dat_D18B                ; $D144
	cmp #$01                    ; $D147  ; (not seen executing)
	sta $6822                   ; $D149  ; (not seen executing)
	sta $31                     ; $D14C  ; (not seen executing)
	sta $6825                   ; $D14E  ; (not seen executing)
	rts                         ; $D151  ; (not seen executing)
	.byte $60                                                     ; $D152 unread
	dec $88                     ; $D153
	inc $88                     ; $D155
	cmp ($84),y                 ; $D157
	sta $D2,x                   ; $D159
	cmp $84                     ; $D15B
	clc                         ; $D15D
	adc #$02                    ; $D15E
	sta $84                     ; $D160
	sta $D6,x                   ; $D162
	cmp $85                     ; $D164
	adc #$00                    ; $D166
	sta $85                     ; $D168
	sta $DA,x                   ; $D16A
	bit dat_CBA5                ; $D16C
loc_D16F:
	ldx $88                     ; $D16F
	cmp #$01                    ; $D171
	rti                         ; $D173
	.byte $8B, $D1                                                ; $D174 unread
	bit dat_CBA5                ; $D176
	dec $88                     ; $D179
	tax                         ; $D17B
	ldx $D2,y                   ; $D17C
	beq loc_D16F                ; $D17E
	cmp $D6,x                   ; $D180
	sta $84                     ; $D182
	cmp $DA,x                   ; $D184
	sta $85                     ; $D186
	bit dat_CBA5                ; $D188

dat_D18B:
	clc                         ; $D18B
	adc $84                     ; $D18C
	sta $84                     ; $D18E
	bcc loc_D194                ; $D190
	inc $85                     ; $D192  ; (not seen executing)
loc_D194:
	rts                         ; $D194
	inc $84                     ; $D195
	bcs loc_D19B                ; $D197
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
	.byte $85, $D0, $C0, $0B, $D9, $A0, $00, $50, $0B, $98, $C4, $D0, $99, $00, $69, $C8; $D23C unread
	.byte $A6, $D0, $F0, $03, $88, $10, $ED, $60, $26, $98, $C9, $82, $8D, $00, $7C, $C9; $D24C unread
	.byte $08, $8D, $20, $7C, $C9, $80, $8D, $00, $7D, $8D, $80, $7C, $C9, $00, $8D, $E0; $D25C unread
	.byte $7C, $8D, $60, $7C, $8D, $40, $7D, $8D, $C0, $7C, $8D, $20, $7D, $8D, $A0, $7C; $D26C unread
	.byte $C9, $80, $8D, $60, $7D, $60, $8A, $28, $C2, $0F, $36, $A0, $AA, $B0, $FB, $68; $D27C unread
	.byte $CA, $60, $36, $00, $16, $00, $06, $00, $00, $80, $01, $00, $03, $00, $00, $01; $D28C unread
	.byte $12, $00, $00, $17, $00, $30, $00, $00, $80, $00, $00, $04, $00, $00, $01, $12; $D29C unread
	.byte $36, $00, $16, $00, $06, $00, $00, $80, $02, $00, $03, $00, $00, $01, $12; $D2AC unread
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
	cmp #$3C                    ; $D3B4
	rti                         ; $D3B6
	.byte $00, $E0                                                ; $D3B7 unread
	rti                         ; $D3B9
	.byte $BD, $D3                                                ; $D3BA unread
	rts                         ; $D3BC
	cmp $39                     ; $D3BD
	eor #$03                    ; $D3BF
	asl a                       ; $D3C1
	iny                         ; $D3C2
	cmp dat_D3D0,y              ; $D3C3
	sta $25                     ; $D3C6
	cmp dat_D3D1,y              ; $D3C8
	sta $26                     ; $D3CB
	jmp ($0025)                 ; $D3CD
dat_D3D0:
	.byte $D8                                                     ; $D3D0 read
dat_D3D1:
	.byte $D3, $E4, $D3, $F0, $D3, $FC, $D3                       ; $D3D1 read
	rti                         ; $D3D8
	.byte $4D, $80                                                ; $D3D9 unread
	rti                         ; $D3DB
	.byte $1F, $89                                                ; $D3DC unread
	rti                         ; $D3DE
	.byte $E8, $84                                                ; $D3DF unread
	bit $8853                   ; $D3E1
	rti                         ; $D3E4
	.byte $1F, $89                                                ; $D3E5 unread
	rti                         ; $D3E7
	.byte $4D, $80                                                ; $D3E8 unread
	rti                         ; $D3EA
	.byte $E8, $84                                                ; $D3EB unread
	bit $8853                   ; $D3ED
	rti                         ; $D3F0
	.byte $4D, $80                                                ; $D3F1 unread
	rti                         ; $D3F3
	.byte $53, $88                                                ; $D3F4 unread
	rti                         ; $D3F6
	.byte $1F, $89                                                ; $D3F7 unread
	bit $84E8                   ; $D3F9
	rti                         ; $D3FC
	.byte $4D, $80                                                ; $D3FD unread
	rti                         ; $D3FF
	.byte $53, $88                                                ; $D400 unread
	rti                         ; $D402
	.byte $1F, $89                                                ; $D403 unread
	bit $84E8                   ; $D405
	asl a                       ; $D408  ; (not seen executing)
	dex                         ; $D409  ; (not seen executing)
	cmp dat_D66F,x              ; $D40A  ; (not seen executing)
	sta $25                     ; $D40D  ; (not seen executing)
	cmp dat_D670,x              ; $D40F  ; (not seen executing)
	sta $26                     ; $D412  ; (not seen executing)
	cmp dat_D6AF,x              ; $D414  ; (not seen executing)
	sta $27                     ; $D417  ; (not seen executing)
	cmp dat_D6B0,x              ; $D419  ; (not seen executing)
	sta $28                     ; $D41C  ; (not seen executing)
	rts                         ; $D41E  ; (not seen executing)
	.byte $A0, $04, $B0, $03, $2C, $87, $D4, $A0, $08, $B0, $03, $2C, $AE, $D4, $86, $D1; $D41F unread
	.byte $84, $D0, $0A, $CA, $98, $28, $C9, $00, $85, $25, $85, $26, $85, $27, $85, $28; $D42F unread
	.byte $DD, $2F, $D5, $85, $29, $DD, $30, $D5, $85, $2A, $DD, $6F, $D5, $85, $2B, $DD; $D43F unread
	.byte $70, $D5, $85, $2C, $C0, $07, $26, $D0, $90, $03, $40, $6C, $D4, $06, $29, $46; $D44F unread
	.byte $2A, $06, $2B, $46, $2C, $88, $10, $EE, $68, $C8, $C6, $D1, $60, $C5, $25, $18; $D45F unread
	.byte $65, $29, $85, $25, $C5, $26, $65, $2A, $85, $26, $C5, $27, $18, $65, $2B, $85; $D46F unread
	.byte $27, $C5, $28, $65, $2C, $85, $28, $60, $84, $D1, $0A, $C8, $D9, $30, $D5, $85; $D47F unread
	.byte $26, $D9, $2F, $D5, $0A, $46, $26, $0A, $46, $26, $85, $25, $D9, $70, $D5, $85; $D48F unread
	.byte $28, $D9, $6F, $D5, $0A, $46, $28, $0A, $46, $28, $85, $27, $C4, $D0, $60, $84; $D49F unread
	.byte $D0, $0A, $C8, $D9, $30, $D5, $85, $26, $D9, $2F, $D5, $0A, $46, $26, $0A, $46; $D4AF unread
	.byte $26, $0A, $46, $26, $85, $25, $D9, $70, $D5, $85, $28, $D9, $6F, $D5, $0A, $46; $D4BF unread
	.byte $28, $0A, $46, $28, $0A, $46, $28, $85, $27, $C4, $D1, $60, $DD, $10, $07, $40; $D4CF unread
	.byte $1F, $D4, $C5, $25, $9D, $D0, $05, $C5, $26, $9D, $F0, $05, $C5, $27, $9D, $50; $D4DF unread
	.byte $06, $C5, $28, $9D, $70, $06, $60, $86, $D0, $0A, $CA, $DD, $2F, $D5, $85, $25; $D4EF unread
	.byte $DD, $30, $D5, $06, $25, $4A, $06, $25, $4A, $06, $25, $4A, $99, $D0, $04, $C5; $D4FF unread
	.byte $25, $99, $C0, $04, $DD, $6F, $D5, $85, $27, $DD, $70, $D5, $06, $27, $4A, $06; $D50F unread
	.byte $27, $4A, $06, $27, $4A, $99, $10, $05, $C5, $27, $99, $00, $05, $C6, $D0, $60; $D51F unread
	.byte $00, $00, $0C, $00, $18, $00, $24, $00, $30, $00, $3E, $00, $4A, $00, $56, $00; $D52F unread
	.byte $60, $00, $6C, $00, $78, $00, $82, $00, $8E, $00, $98, $00, $A2, $00, $AA, $00; $D53F unread
	.byte $B4, $00, $BC, $00, $C4, $00, $CC, $00, $D4, $00, $DA, $00, $E0, $00, $E6, $00; $D54F unread
	.byte $EC, $00, $F0, $00, $F4, $00, $F8, $00, $FA, $00, $FC, $00, $FE, $00, $FE, $00; $D55F unread
	.byte $00, $01, $FE, $00, $FE, $00, $FC, $00, $FA, $00, $F8, $00, $F4, $00, $F0, $00; $D56F unread
	.byte $EC, $00, $E6, $00, $E0, $00, $DA, $00, $D4, $00, $CC, $00, $C4, $00, $BC, $00; $D57F unread
	.byte $B4, $00, $AA, $00, $A2, $00, $98, $00, $8E, $00, $82, $00, $78, $00, $6C, $00; $D58F unread
	.byte $60, $00, $56, $00, $4A, $00, $3E, $00, $30, $00, $24, $00, $18, $00, $0C, $00; $D59F unread
	.byte $00, $00, $F4, $FF, $E8, $FF, $DC, $FF, $D0, $FF, $C2, $FF, $B6, $FF, $AA, $FF; $D5AF unread
	.byte $A0, $FF, $94, $FF, $88, $FF, $7E, $FF, $72, $FF, $68, $FF, $5E, $FF, $56, $FF; $D5BF unread
	.byte $4C, $FF, $44, $FF, $3C, $FF, $34, $FF, $2C, $FF, $26, $FF, $20, $FF, $1A, $FF; $D5CF unread
	.byte $14, $FF, $10, $FF, $0C, $FF, $08, $FF, $06, $FF, $04, $FF, $02, $FF, $02, $FF; $D5DF unread
	.byte $00, $FF, $02, $FF, $02, $FF, $04, $FF, $06, $FF, $08, $FF, $0C, $FF, $10, $FF; $D5EF unread
	.byte $14, $FF, $1A, $FF, $20, $FF, $26, $FF, $2C, $FF, $34, $FF, $3C, $FF, $44, $FF; $D5FF unread
	.byte $4C, $FF, $56, $FF, $5E, $FF, $68, $FF, $72, $FF, $7E, $FF, $88, $FF, $94, $FF; $D60F unread
	.byte $A0, $FF, $AA, $FF, $B6, $FF, $C2, $FF, $D0, $FF, $DC, $FF, $E8, $FF, $F4, $FF; $D61F unread
	.byte $00, $00, $0C, $00, $18, $00, $24, $00, $30, $00, $3E, $00, $4A, $00, $56, $00; $D62F unread
	.byte $60, $00, $6C, $00, $78, $00, $82, $00, $8E, $00, $98, $00, $A2, $00, $AA, $00; $D63F unread
	.byte $B4, $00, $BC, $00, $C4, $00, $CC, $00, $D4, $00, $DA, $00, $E0, $00, $E6, $00; $D64F unread
	.byte $EC, $00, $F0, $00, $F4, $00, $F8, $00, $FA, $00, $FC, $00, $FE, $00, $FE, $00; $D65F unread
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
	cmp $32                     ; $D7AF
	bcs loc_D7C7                ; $D7B1
	cmp $9A                     ; $D7B3
	lda #$04                    ; $D7B5
	beq loc_D7C7                ; $D7B7
	cmp $39                     ; $D7B9
	rol a                       ; $D7BB
	bcc loc_D7C1                ; $D7BC
	bit dat_D7C8                ; $D7BE
loc_D7C1:
	rti                         ; $D7C1
	.byte $E8, $D8                                                ; $D7C2 unread
	rti                         ; $D7C4
	.byte $EC, $DB                                                ; $D7C5 unread
loc_D7C7:
	rts                         ; $D7C7
dat_D7C8:
	.byte $C2, $00                                                ; $D7C8 unread
loc_D7CA:
	txa                         ; $D7CA
	plp                         ; $D7CB
	cmp $B0,x                   ; $D7CC
	bpl loc_D7E4                ; $D7CE
	eor #$40                    ; $D7D0
	bcs loc_D7E4                ; $D7D2
	cmp $06B0,x                 ; $D7D4
	beq loc_D7E4                ; $D7D7
	rti                         ; $D7D9
	.byte $31, $D8                                                ; $D7DA unread
	cpy #$0F                    ; $D7DC
loc_D7DE:
	rti                         ; $D7DE
	.byte $EC, $D7                                                ; $D7DF unread
	dey                         ; $D7E1
	bpl loc_D7DE                ; $D7E2
loc_D7E4:
	pla                         ; $D7E4
	dex                         ; $D7E5
	inx                         ; $D7E6
	cpx #$20                    ; $D7E7
	bcs loc_D7CA                ; $D7E9
	rts                         ; $D7EB
	tya                         ; $D7EC
	plp                         ; $D7ED
	cmp a:$00A0,y               ; $D7EE
	bpl loc_D803                ; $D7F1
	cmp $0480,y                 ; $D7F3  ; (not seen executing)
	beq loc_D803                ; $D7F6  ; (not seen executing)
	rti                         ; $D7F8  ; (not seen executing)
	.byte $06, $D8, $D0, $06, $68, $68, $68, $2C, $E4, $D7        ; $D7F9 unread
loc_D803:
	pla                         ; $D803
	iny                         ; $D804
	rts                         ; $D805
	.byte $D9, $B0, $04, $2A, $58, $E5, $2D, $10, $05, $29, $FF, $18, $69, $01, $A5, $2F; $D806 unread
	.byte $D0, $17, $D9, $F0, $04, $2A, $58, $E5, $2E, $10, $05, $29, $FF, $18, $69, $01; $D816 unread
	.byte $A5, $34, $D0, $05, $40, $7A, $D8, $18, $60, $58, $60   ; $D826 unread
	cmp $05B0,x                 ; $D831
	rol a                       ; $D834
	sta $2D                     ; $D835
	cmp $0630,x                 ; $D837
	rol a                       ; $D83A
	sta $2E                     ; $D83B
	cmp $0550,x                 ; $D83D
	asl a                       ; $D840
	iny                         ; $D841
	cmp dat_DDC4,y              ; $D842
	clc                         ; $D845
	adc #$04                    ; $D846
	sta $2F                     ; $D848
	cmp dat_DDC5,y              ; $D84A
	clc                         ; $D84D
	adc #$04                    ; $D84E
	sta $34                     ; $D850
	rts                         ; $D852
	.byte $C2, $1F, $D5, $B0, $10, $03, $40, $AB, $D8, $AA, $10, $F6, $60, $2C, $53, $D8; $D853 unread
	.byte $C2, $1F, $D5, $B0, $10, $06, $40, $AB, $D8, $AA, $10, $F6, $60, $C9, $00, $99; $D863 unread
	.byte $80, $04, $99, $90, $04, $60, $60, $40, $74, $DB, $DD, $B0, $06, $50, $F7, $A9; $D873 unread
	.byte $01, $B0, $07, $D9, $A0, $00, $49, $40, $B0, $03, $40, $70, $D8, $BE, $B0, $06; $D883 unread
	.byte $B0, $E4, $40, $7F, $DB, $DD, $50, $05, $0A, $C8, $D9, $EE, $D9, $85, $25, $D9; $D893 unread
	.byte $EF, $D9, $85, $26, $6C, $25, $00, $60, $DD, $B0, $06, $50, $FA, $DD, $50, $05; $D8A3 unread
	.byte $0A, $C8, $D9, $EE, $D9, $85, $25, $D9, $EF, $D9, $85, $26, $6C, $25, $00, $60; $D8B3 unread
	.byte $60, $C2, $1F, $DD, $71, $06, $10, $19, $DD, $71, $07, $2A, $E5, $2B, $69, $1C; $D8C3 unread
	.byte $A9, $38, $D0, $0D, $DD, $F1, $06, $2A, $E5, $2C, $A9, $38, $D0, $03, $9D, $71; $D8D3 unread
	.byte $06, $AA, $10, $DF, $60                                 ; $D8E3 unread
	cmp $9A                     ; $D8E8
	bcs loc_D945                ; $D8EA
	cmp $6802                   ; $D8EC
	rol a                       ; $D8EF
	sta $2D                     ; $D8F0
	cmp $6804                   ; $D8F2
	rol a                       ; $D8F5
	sta $2E                     ; $D8F6
	cmp #$1F                    ; $D8F8
	sta $D0                     ; $D8FA
loc_D8FC:
	dec $D0                     ; $D8FC
	cmp $B0,x                   ; $D8FE
	bpl loc_D941                ; $D900
	cmp $B0,x                   ; $D902
	eor #$20                    ; $D904
	bcs loc_D941                ; $D906
	cmp $0550,x                 ; $D908
	asl a                       ; $D90B
	iny                         ; $D90C
	cmp dat_DDC4,y              ; $D90D
	clc                         ; $D910
	adc #$02                    ; $D911
	sta $2F                     ; $D913
	cmp $05B0,x                 ; $D915
	rol a                       ; $D918
	cli                         ; $D919
	sbc $2D                     ; $D91A
	bpl loc_D923                ; $D91C
	and #$FF                    ; $D91E
	clc                         ; $D920
	adc #$01                    ; $D921
loc_D923:
	lda $2F                     ; $D923
	bne loc_D941                ; $D925
	cmp dat_DDC5,y              ; $D927  ; (not seen executing)
	clc                         ; $D92A  ; (not seen executing)
	adc #$02                    ; $D92B  ; (not seen executing)
	sta $34                     ; $D92D  ; (not seen executing)
	cmp $0630,x                 ; $D92F  ; (not seen executing)
	rol a                       ; $D932  ; (not seen executing)
	cli                         ; $D933  ; (not seen executing)
	sbc $2E                     ; $D934  ; (not seen executing)
	bpl loc_D93D                ; $D936  ; (not seen executing)
	and #$FF                    ; $D938  ; (not seen executing)
	clc                         ; $D93A  ; (not seen executing)
	adc #$01                    ; $D93B  ; (not seen executing)
loc_D93D:
	lda $34                     ; $D93D  ; (not seen executing)
	bcc loc_D946                ; $D93F  ; (not seen executing)
loc_D941:
	ldx $D0                     ; $D941
	bpl loc_D8FC                ; $D943
loc_D945:
	rts                         ; $D945
loc_D946:
	.byte $DD, $50, $05, $58, $E9, $25, $D0, $33, $44, $98, $70, $EF, $DD, $B0, $06, $F0; $D946 unread
	.byte $EA, $2C, $5A, $D9                                      ; $D956 unread
dat_D95A:
	.byte $44, $98, $70, $22, $C9, $12, $8D, $CD, $77, $C0, $00, $C5, $98, $09, $04, $85; $D95A unread
	.byte $98, $C9, $01, $85, $9A, $C9, $00, $8D, $00, $68, $8D, $06, $68, $88, $10, $EB; $D96A unread
	.byte $C5, $98, $09, $44, $85, $98, $60, $28, $C9, $10, $8D, $CD, $77, $68, $0A, $C8; $D97A unread
	.byte $D9, $97, $D9, $85, $25, $D9, $98, $D9, $85, $26, $6C, $25, $00, $BC, $D9, $9D; $D98A unread
	.byte $D9, $D1, $D9, $36, $B0, $86, $25, $CE, $1C, $68, $DD, $10, $68, $A9, $06, $D0; $D99A unread
	.byte $06, $FE, $10, $68, $C6, $25, $60, $2C, $7F, $DB, $07, $07, $07, $07, $07, $07; $D9AA unread
	.byte $63, $63, $36, $B0, $C9, $51, $9D, $D0, $06, $40, $7F, $DB, $CD, $09, $68, $A9; $D9BA unread
	.byte $0F, $F0, $03, $EE, $09, $68, $60, $36, $B0, $C9, $00, $8D, $08, $68, $DD, $70; $D9CA unread
	.byte $05, $A5, $93, $B0, $0C, $C5, $94, $A9, $02, $B0, $03, $2C, $7F, $DB, $E6, $94; $D9DA unread
	.byte $60, $85, $93, $60, $5C, $DA, $5C, $DA, $5C, $DA, $5C, $DA, $5C, $DA, $5C, $DA; $D9EA unread
	.byte $5C, $DA, $5C, $DA, $5C, $DA, $5C, $DA, $5C, $DA, $5C, $DA, $5C, $DA, $4A, $DA; $D9FA unread
	.byte $4A, $DA, $4A, $DA, $4A, $DA, $5C, $DA, $5C, $DA, $5C, $DA, $5C, $DA, $5C, $DA; $DA0A unread
	.byte $5C, $DA, $5C, $DA, $5C, $DA, $5C, $DA, $5C, $DA, $5C, $DA, $5C, $DA, $5C, $DA; $DA1A unread
	.byte $5C, $DA, $5C, $DA, $5C, $DA, $5C, $DA, $5C, $DA, $5C, $DA, $5C, $DA, $5C, $DA; $DA2A unread
	.byte $5C, $DA, $5C, $DA, $5C, $DA, $5C, $DA, $5C, $DA, $5C, $DA, $5C, $DA, $5C, $DA; $DA3A unread
	.byte $C9, $00, $8D, $19, $68, $C9, $01, $8D, $18, $68, $26, $CD, $26, $CE, $40, $5C; $DA4A unread
	.byte $DA, $60, $C9, $11, $8D, $CD, $77, $C9, $20, $9D, $30, $07, $C5, $39, $2A, $2A; $DA5A unread
	.byte $49, $01, $09, $8E, $95, $B0, $C9, $21, $9D, $50, $05, $C9, $00, $9D, $70, $05; $DA6A unread
	.byte $9D, $B0, $06, $C9, $06, $9D, $90, $06, $8A, $25, $39, $0A, $0A, $0A, $9D, $F0; $DA7A unread
	.byte $06, $8A, $25, $37, $9D, $10, $07, $EE, $0C, $68, $B0, $0D, $EE, $0D, $68, $CD; $DA8A unread
	.byte $0D, $68, $C4, $30, $59, $D6, $DA, $F0, $20, $CD, $0C, $68, $49, $0F, $B0, $18; $DA9A unread
	.byte $CD, $0C, $68, $2A, $2A, $2A, $2A, $49, $07, $0A, $C8, $D9, $C6, $DA, $85, $25; $DAAA unread
	.byte $D9, $C7, $DA, $85, $26, $6C, $25, $00, $60, $2C, $F5, $DA, $4C, $DB, $DE, $DA; $DABA unread
	.byte $4C, $DB, $DE, $DA, $4C, $DB, $DE, $DA, $4C, $DB, $DE, $DA, $01, $00, $01, $01; $DACA unread
	.byte $00, $00, $00, $00, $40, $65, $DB, $50, $0E, $C9, $25, $99, $50, $05, $C9, $00; $DADA unread
	.byte $99, $70, $05, $C9, $02, $10, $1D, $AE, $0C, $68, $60, $40, $65, $DB, $50, $13; $DAEA unread
	.byte $C9, $26, $99, $50, $05, $C9, $00, $99, $70, $05, $C9, $23, $99, $D0, $06, $C9; $DAFA unread
	.byte $02, $10, $01, $60, $85, $D0, $CD, $0E, $68, $F0, $36, $C9, $88, $05, $D0, $99; $DB0A unread
	.byte $B0, $00, $C9, $60, $99, $50, $06, $C9, $00, $99, $D0, $05, $99, $F0, $05, $99; $DB1A unread
	.byte $70, $06, $99, $90, $06, $99, $B0, $06, $DD, $30, $06, $99, $30, $06, $DD, $B0; $DB2A unread
	.byte $05, $99, $B0, $05, $50, $05, $18, $69, $18, $B0, $03, $58, $E9, $18, $99, $F0; $DB3A unread
	.byte $06, $60, $40, $65, $DB, $50, $13, $C9, $27, $99, $50, $05, $C5, $93, $99, $70; $DB4A unread
	.byte $05, $C9, $14, $99, $D0, $06, $C9, $02, $10, $AA, $60, $C4, $8A, $50, $0A, $D9; $DB5A unread
	.byte $B0, $00, $10, $03, $88, $10, $F8, $84, $8A, $60, $CD, $19, $68, $F0, $05, $C9; $DB6A unread
	.byte $03, $8D, $1A, $68, $60, $DD, $D0, $06, $49, $0F, $85, $25, $DD, $D0, $06, $2A; $DB7A unread
	.byte $2A, $2A, $2A, $85, $26, $C9, $01, $85, $26, $8A, $28, $CD, $1C, $68, $A9, $01; $DB8A unread
	.byte $F0, $06, $40, $C8, $DB, $68, $CA, $60, $C6, $25, $C5, $26, $18, $7D, $2F, $68; $DB9A unread
	.byte $9D, $2F, $68, $A9, $0A, $90, $14, $E9, $0A, $9D, $2F, $68, $C9, $01, $E8, $E0; $DBAA unread
	.byte $07, $B0, $E9, $C9, $09, $9D, $2E, $68, $AA, $B0, $FA, $68, $CA, $60, $C6, $25; $DBBA unread
	.byte $C5, $26, $18, $7D, $27, $68, $9D, $27, $68, $A9, $0A, $90, $14, $E9, $0A, $9D; $DBCA unread
	.byte $27, $68, $C9, $01, $E8, $E0, $07, $B0, $E9, $C9, $09, $9D, $26, $68, $AA, $B0; $DBDA unread
	.byte $FA, $60                                                ; $DBEA unread
	cmp $98                     ; $DBEC
	bvc loc_DBF1                ; $DBEE
	rts                         ; $DBF0  ; (not seen executing)
loc_DBF1:
	cmp $6802                   ; $DBF1
	sta $2D                     ; $DBF4
	cmp $6804                   ; $DBF6
	sta $2E                     ; $DBF9
	cmp #$08                    ; $DBFB
	sta $2F                     ; $DBFD
	cmp #$08                    ; $DBFF
	sta $34                     ; $DC01
	cpy #$1F                    ; $DC03
loc_DC05:
	cmp $7C00,y                 ; $DC05
	bpl loc_DC4F                ; $DC08
	txa                         ; $DC0A  ; (not seen executing)
	plp                         ; $DC0B  ; (not seen executing)
	dec $7C20,x                 ; $DC0C  ; (not seen executing)
	cmp dat_DC56,x              ; $DC0F  ; (not seen executing)
	clc                         ; $DC12  ; (not seen executing)
	adc $2F                     ; $DC13  ; (not seen executing)
	sta $25                     ; $DC15  ; (not seen executing)
	cmp dat_DC5F,x              ; $DC17  ; (not seen executing)
	clc                         ; $DC1A  ; (not seen executing)
	adc $34                     ; $DC1B  ; (not seen executing)
	sta $26                     ; $DC1D  ; (not seen executing)
	pla                         ; $DC1F  ; (not seen executing)
	dex                         ; $DC20  ; (not seen executing)
	cmp $7D00,y                 ; $DC21  ; (not seen executing)
	cli                         ; $DC24  ; (not seen executing)
	sbc $2D                     ; $DC25  ; (not seen executing)
	bpl loc_DC2E                ; $DC27  ; (not seen executing)
	and #$FF                    ; $DC29  ; (not seen executing)
	clc                         ; $DC2B  ; (not seen executing)
	adc #$01                    ; $DC2C  ; (not seen executing)
loc_DC2E:
	lda $25                     ; $DC2E  ; (not seen executing)
	bne loc_DC4F                ; $DC30  ; (not seen executing)
	cmp $7C80,y                 ; $DC32  ; (not seen executing)
	cli                         ; $DC35  ; (not seen executing)
	sbc $2E                     ; $DC36  ; (not seen executing)
	bpl loc_DC3F                ; $DC38  ; (not seen executing)
	and #$FF                    ; $DC3A  ; (not seen executing)
	clc                         ; $DC3C  ; (not seen executing)
	adc #$01                    ; $DC3D  ; (not seen executing)
loc_DC3F:
	lda $26                     ; $DC3F  ; (not seen executing)
	bne loc_DC4F                ; $DC41  ; (not seen executing)
	cmp $7C00,y                 ; $DC43  ; (not seen executing)
	asl a                       ; $DC46  ; (not seen executing)
	bvc loc_DC4F                ; $DC47  ; (not seen executing)
	sta $7C00,y                 ; $DC49  ; (not seen executing)
	bit dat_D95A                ; $DC4C  ; (not seen executing)
loc_DC4F:
	dey                         ; $DC4F
	bpl loc_DC05                ; $DC50
	rts                         ; $DC52
	.byte $2C, $5A, $D9                                           ; $DC53 unread
dat_DC56:
	.byte $04, $04, $04, $04, $08, $08, $04, $04, $04             ; $DC56 unread
dat_DC5F:
	.byte $04, $04, $08, $08, $08, $08, $04, $04, $04             ; $DC5F unread
	dec $6812                   ; $DC68
	beq loc_DC75                ; $DC6B
	cmp #$C7                    ; $DC6D
	sta $4101                   ; $DC6F
	stx $4102                   ; $DC72
loc_DC75:
	cmp #$00                    ; $DC75
	sta $4103,x                 ; $DC77
	rts                         ; $DC7A

NMI_Handler:
	php                         ; $DC7B
	plp                         ; $DC7C
	txa                         ; $DC7D
	plp                         ; $DC7E
	tya                         ; $DC7F
	plp                         ; $DC80
	cmp $40                     ; $DC81
	plp                         ; $DC83
	cmp $25                     ; $DC84
	plp                         ; $DC86
	cmp $26                     ; $DC87
	plp                         ; $DC89
	cmp $2002                   ; $DC8A
	cmp #$00                    ; $DC8D
	sta $2003                   ; $DC8F
	cmp #$02                    ; $DC92
	sta $4014                   ; $DC94
	cmp $0A                     ; $DC97
	eor #$7F                    ; $DC99
	sta $2000                   ; $DC9B
	cmp $6816                   ; $DC9E
	beq loc_DCAB                ; $DCA1
	rti                         ; $DCA3
	.byte $DB, $DC                                                ; $DCA4 unread
	cmp #$00                    ; $DCA6
	sta $6816                   ; $DCA8
loc_DCAB:
	rti                         ; $DCAB
	.byte $68, $DC                                                ; $DCAC unread
	cmp $0A                     ; $DCAE
	sta $2000                   ; $DCB0
	cmp $60                     ; $DCB3
	sta $2005                   ; $DCB5
	cmp $0B                     ; $DCB8
	sta $2005                   ; $DCBA
	cmp #$1E                    ; $DCBD
	sta $2001                   ; $DCBF
	rti                         ; $DCC2
	.byte $82, $ED                                                ; $DCC3 unread
	inc $6817                   ; $DCC5
	pla                         ; $DCC8
	sta $26                     ; $DCC9
	pla                         ; $DCCB
	sta $25                     ; $DCCC
	pla                         ; $DCCE
	sta $40                     ; $DCCF
	rti                         ; $DCD1
	.byte $00, $E0                                                ; $DCD2 unread
	pla                         ; $DCD4
	iny                         ; $DCD5
	pla                         ; $DCD6
	dex                         ; $DCD7
	pla                         ; $DCD8
	pha                         ; $DCD9
	jsr $44C5                   ; $DCDA
	asl a                       ; $DCDD
	iny                         ; $DCDE
	cmp dat_DCEC,y              ; $DCDF
	sta $25                     ; $DCE2
	cmp dat_DCED,y              ; $DCE4
	sta $26                     ; $DCE7
	jmp ($0025)                 ; $DCE9
dat_DCEC:
	.byte $F4                                                     ; $DCEC read
dat_DCED:
	.byte $DC                                                     ; $DCED read
	.byte $F5, $DC, $F9, $DC                                      ; $DCEE unread
	.byte $FA, $DC                                                ; $DCF2 read
	rts                         ; $DCF4
	.byte $40, $7C, $E1, $60, $60                                 ; $DCF5 unread
	rti                         ; $DCFA
	.byte $9D, $C5                                                ; $DCFB unread
	rti                         ; $DCFD
	.byte $8B, $FA                                                ; $DCFE unread
	rti                         ; $DD00
	.byte $DE, $E8                                                ; $DD01 unread
	rts                         ; $DD03
	.byte $C5, $30, $0A, $C8, $D9, $16, $DD, $85, $12, $D9, $17, $DD, $85, $13, $40, $66; $DD04 unread
	.byte $C9, $60, $1E, $DD, $1E, $DD, $1E, $DD, $1E, $DD, $C5, $39, $49, $0F, $F0, $01; $DD14 unread
	.byte $60, $60, $8D, $4B, $40, $C9, $40, $8D, $4C, $40, $C9, $20, $8D, $4D, $40, $C9; $DD24 unread
	.byte $3F, $8D, $4E, $40, $C9, $00, $8D, $4F, $40, $C9, $E0, $8D, $48, $40, $60, $60; $DD34 unread
	.byte $C0, $03, $DD, $10, $07, $40, $1F, $D4, $98, $28, $DD, $30, $06, $A9, $CE, $D0; $DD44 unread
	.byte $0B, $40, $63, $DD, $50, $06, $40, $8C, $DD, $40, $A1, $DD, $68, $C8, $60, $C4; $DD54 unread
	.byte $8C, $50, $0A, $D9, $00, $7C, $10, $03, $88, $10, $F8, $84, $8C, $60, $C4, $8C; $DD64 unread
	.byte $50, $15, $85, $D0, $D9, $00, $7C, $50, $0B, $98, $C4, $D0, $99, $00, $69, $C8; $DD74 unread
	.byte $A6, $D0, $F0, $03, $88, $10, $ED, $60, $C5, $25, $99, $20, $7D, $C5, $26, $99; $DD84 unread
	.byte $40, $7D, $C5, $27, $99, $A0, $7C, $C5, $28, $99, $C0, $7C, $60, $DD, $B0, $05; $DD94 unread
	.byte $99, $00, $7D, $DD, $30, $06, $99, $80, $7C, $C9, $8E, $99, $00, $7C, $C9, $00; $DDA4 unread
	.byte $99, $20, $7C, $99, $40, $7C, $99, $E0, $7C, $99, $60, $7C, $99, $60, $7D, $60; $DDB4 unread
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
; coverage: 1976 code bytes (2027 seen executing), 344 data bytes read, 0 gfx, 5724 never touched

	sta $40                     ; $E000
	sta $4107                   ; $E002
	rts                         ; $E005
	.byte $00, $02, $02, $00, $FE                                 ; $E006 read
	.byte $00, $02, $02, $01, $FF, $00, $04, $02, $00, $FE        ; $E00B unread
	cmp #$02                    ; $E015
	sta $0C                     ; $E017
	cmp #$00                    ; $E019
	sta $2005                   ; $E01B
	sta $2005                   ; $E01E
	sta $0B                     ; $E021
	sta $68                     ; $E023
	sta $6A                     ; $E025
	cmp #$00                    ; $E027
	sta $39                     ; $E029
	cmp #$80                    ; $E02B
	sta $6821                   ; $E02D
	cmp #$FE                    ; $E030
	sta $77CD                   ; $E032
	rti                         ; $E035
	.byte $82, $ED                                                ; $E036 unread
	cmp #$00                    ; $E038
	sta $77CD                   ; $E03A
	rti                         ; $E03D
	.byte $56, $E0                                                ; $E03E unread
	cmp #$00                    ; $E040
	sta $60                     ; $E042
	sta $0B                     ; $E044
	cmp #$A0                    ; $E046
	sta $0A                     ; $E048
	cmp #$00                    ; $E04A
	sta $6816                   ; $E04C
	sta $6F10                   ; $E04F
	sta $6F12                   ; $E052
	rts                         ; $E055
	cmp $44                     ; $E056
	asl a                       ; $E058
	iny                         ; $E059
	cmp dat_E067,y              ; $E05A
	sta $16                     ; $E05D
	cmp dat_E068,y              ; $E05F
	sta $17                     ; $E062
	jmp ($0016)                 ; $E064
dat_E067:
	.byte $6D                                                     ; $E067 read
dat_E068:
	.byte $E0                                                     ; $E068 read
	.byte $C3, $E0, $44, $E1                                      ; $E069 unread
	cmp #$1F                    ; $E06D
	sta $2010                   ; $E06F
	sta $6F00                   ; $E072
	cmp #$00                    ; $E075
	sta $6820                   ; $E077
	cmp #$80                    ; $E07A
	sta $B0                     ; $E07C
	sta $B1                     ; $E07E
	sta $B2                     ; $E080
	sta $B3                     ; $E082
	sta $B4                     ; $E084
	.byte $C2, $00                                                ; $E086 unread
loc_E088:
	rti                         ; $E088
	.byte $91, $E0                                                ; $E089 unread
	inx                         ; $E08B
	cpx #$05                    ; $E08C
	bcs loc_E088                ; $E08E
	rts                         ; $E090
	txa                         ; $E091
	sta $0550,x                 ; $E092
	cmp #$00                    ; $E095
	sta $0570,x                 ; $E097
	sta $0730,x                 ; $E09A
	sta $06F0,x                 ; $E09D
	cmp #$00                    ; $E0A0
	sta $0590,x                 ; $E0A2
	sta $0610,x                 ; $E0A5
	txa                         ; $E0A8
	asl a                       ; $E0A9
	iny                         ; $E0AA
	cmp dat_E0B9,y              ; $E0AB
	sta $05B0,x                 ; $E0AE
	tay                         ; $E0B1
	cmp dat_E0B9,y              ; $E0B2
	sta $0630,x                 ; $E0B5
	rts                         ; $E0B8
dat_E0B9:
	.byte $4A, $54, $60, $58, $60, $68, $60, $78, $60, $88        ; $E0B9 read
	.byte $C9, $1A, $8D, $10, $20, $8D, $00, $6F, $C9, $00, $8D, $20, $68, $40, $F1, $E5; $E0C3 unread
	.byte $40, $B9, $E5, $40, $94, $E5, $40, $92, $E6, $40, $09, $E1, $40, $23, $E7, $40; $E0D3 unread
	.byte $ED, $E0, $60, $00, $00, $01, $01, $04, $00, $00, $C9, $21, $85, $1D, $C9, $00; $E0E3 unread
	.byte $85, $1C, $C9, $60, $85, $1B, $C9, $00, $85, $1A, $C9, $80, $85, $1E, $C9, $01; $E0F3 unread
	.byte $85, $1F, $40, $73, $F9, $60, $CD, $04, $7F, $A9, $01, $F0, $01, $60, $C9, $80; $E103 unread
	.byte $85, $B0, $C9, $05, $8D, $50, $05, $C9, $00, $8D, $70, $05, $C9, $00, $8D, $D0; $E113 unread
	.byte $05, $8D, $F0, $05, $8D, $50, $06, $8D, $70, $06, $8D, $90, $05, $8D, $10, $06; $E123 unread
	.byte $C9, $40, $8D, $B0, $05, $C9, $00, $8D, $F0, $06, $8D, $10, $07, $8D, $30, $07; $E133 unread
	.byte $60, $60                                                ; $E143 unread
	cmp $0A                     ; $E145
	sta $2000                   ; $E147
loc_E14A:
	rti                         ; $E14A
	.byte $AF, $C6                                                ; $E14B unread
	inc $39                     ; $E14D
	ldx $6821                   ; $E14F
	cmp $6821                   ; $E152
	lda #$00                    ; $E155
	beq loc_E15C                ; $E157
	rti                         ; $E159
	.byte $C7, $F8                                                ; $E15A unread
loc_E15C:
	rti                         ; $E15C
	.byte $4C, $E4                                                ; $E15D unread
	rti                         ; $E15F
	.byte $C6, $F7                                                ; $E160 unread
	cmp #$00                    ; $E162
	sta $55                     ; $E164
	rti                         ; $E166
	.byte $18, $E3                                                ; $E167 unread
	rti                         ; $E169
	.byte $A9, $F8                                                ; $E16A unread
	cmp #$01                    ; $E16C
	sta $6816                   ; $E16E
	cmp $6820                   ; $E171
	beq loc_E14A                ; $E174
	cmp #$00                    ; $E176
	sta $6820                   ; $E178
	rts                         ; $E17B
	.byte $C5, $44, $0A, $C8, $D9, $8D, $E1, $85, $25, $D9, $8E, $E1, $85, $26, $6C, $25; $E17C unread
	.byte $00, $93, $E1, $94, $E1, $14, $E3, $60, $C5, $B0, $A9, $80, $F0, $01, $60, $CD; $E18C unread
	.byte $30, $06, $58, $E9, $40, $2A, $2A, $2A, $C8, $D9, $B2, $E1, $85, $25, $D9, $B3; $E19C unread
	.byte $E1, $85, $26, $6C, $25, $00, $BE, $E1, $F7, $E1, $30, $E2, $69, $E2, $A2, $E2; $E1AC unread
	.byte $DB, $E2, $C9, $21, $8D, $06, $20, $C9, $08, $8D, $06, $20, $CD, $08, $60, $8D; $E1BC unread
	.byte $07, $20, $CD, $09, $60, $8D, $07, $20, $CD, $0A, $60, $8D, $07, $20, $C9, $21; $E1CC unread
	.byte $8D, $06, $20, $C9, $28, $8D, $06, $20, $CD, $28, $60, $8D, $07, $20, $CD, $29; $E1DC unread
	.byte $60, $8D, $07, $20, $CD, $2A, $60, $8D, $07, $20, $60, $C9, $21, $8D, $06, $20; $E1EC unread
	.byte $C9, $48, $8D, $06, $20, $CD, $48, $60, $8D, $07, $20, $CD, $49, $60, $8D, $07; $E1FC unread
	.byte $20, $CD, $4A, $60, $8D, $07, $20, $C9, $21, $8D, $06, $20, $C9, $68, $8D, $06; $E20C unread
	.byte $20, $CD, $68, $60, $8D, $07, $20, $CD, $69, $60, $8D, $07, $20, $CD, $6A, $60; $E21C unread
	.byte $8D, $07, $20, $60, $C9, $21, $8D, $06, $20, $C9, $88, $8D, $06, $20, $CD, $88; $E22C unread
	.byte $60, $8D, $07, $20, $CD, $89, $60, $8D, $07, $20, $CD, $8A, $60, $8D, $07, $20; $E23C unread
	.byte $C9, $21, $8D, $06, $20, $C9, $A8, $8D, $06, $20, $CD, $A8, $60, $8D, $07, $20; $E24C unread
	.byte $CD, $A9, $60, $8D, $07, $20, $CD, $AA, $60, $8D, $07, $20, $60, $C9, $21, $8D; $E25C unread
	.byte $06, $20, $C9, $C8, $8D, $06, $20, $CD, $C8, $60, $8D, $07, $20, $CD, $C9, $60; $E26C unread
	.byte $8D, $07, $20, $CD, $CA, $60, $8D, $07, $20, $C9, $21, $8D, $06, $20, $C9, $E8; $E27C unread
	.byte $8D, $06, $20, $CD, $E8, $60, $8D, $07, $20, $CD, $E9, $60, $8D, $07, $20, $CD; $E28C unread
	.byte $EA, $60, $8D, $07, $20, $60, $C9, $22, $8D, $06, $20, $C9, $08, $8D, $06, $20; $E29C unread
	.byte $CD, $08, $61, $8D, $07, $20, $CD, $09, $61, $8D, $07, $20, $CD, $0A, $61, $8D; $E2AC unread
	.byte $07, $20, $C9, $22, $8D, $06, $20, $C9, $28, $8D, $06, $20, $CD, $28, $61, $8D; $E2BC unread
	.byte $07, $20, $CD, $29, $61, $8D, $07, $20, $CD, $2A, $61, $8D, $07, $20, $60, $C9; $E2CC unread
	.byte $22, $8D, $06, $20, $C9, $48, $8D, $06, $20, $CD, $48, $61, $8D, $07, $20, $CD; $E2DC unread
	.byte $49, $61, $8D, $07, $20, $CD, $4A, $61, $8D, $07, $20, $C9, $22, $8D, $06, $20; $E2EC unread
	.byte $C9, $68, $8D, $06, $20, $CD, $68, $61, $8D, $07, $20, $CD, $69, $61, $8D, $07; $E2FC unread
	.byte $20, $CD, $6A, $61, $8D, $07, $20, $60, $60, $2C, $45, $E1; $E30C unread
	cmp $44                     ; $E318
	asl a                       ; $E31A
	iny                         ; $E31B
	cmp dat_E329,y              ; $E31C
	sta $25                     ; $E31F
	cmp dat_E32A,y              ; $E321
	sta $26                     ; $E324
	jmp ($0025)                 ; $E326
dat_E329:
	.byte $2F                                                     ; $E329 read
dat_E32A:
	.byte $E3                                                     ; $E32A read
	.byte $E2, $E4, $93, $E5, $C2, $00                            ; $E32B unread
loc_E331:
	cmp $B0,x                   ; $E331
	bpl loc_E347                ; $E333
	txa                         ; $E335
	plp                         ; $E336
	rti                         ; $E337
	.byte $4D, $E3                                                ; $E338 unread
	pla                         ; $E33A
	dex                         ; $E33B
	cmp $B0,x                   ; $E33C
	bpl loc_E347                ; $E33E
	txa                         ; $E340
	plp                         ; $E341
	rti                         ; $E342
	.byte $06, $E4                                                ; $E343 unread
	pla                         ; $E345
	dex                         ; $E346
loc_E347:
	inx                         ; $E347
	cpx #$05                    ; $E348
	bcs loc_E331                ; $E34A
	rts                         ; $E34C
	cpx #$00                    ; $E34D
	beq loc_E352                ; $E34F
	rts                         ; $E351
loc_E352:
	cmp #$3C                    ; $E352
	rti                         ; $E354
	.byte $00, $E0                                                ; $E355 unread
	cmp #$37                    ; $E357
	rti                         ; $E359
	.byte $39, $8B                                                ; $E35A unread
	dec $681C                   ; $E35C
	cmp $6F12,x                 ; $E35F
	eor #$10                    ; $E362
	beq loc_E368                ; $E364
	rol $B0                     ; $E366
loc_E368:
	dec $681C                   ; $E368
	cmp $6F12,x                 ; $E36B
	rol a                       ; $E36E
	rol a                       ; $E36F
	eor #$03                    ; $E370
	asl a                       ; $E372
	dex                         ; $E373
	cmp dat_E3AE,x              ; $E374
	sta $25                     ; $E377
	cmp dat_E3AF,x              ; $E379
	sta $26                     ; $E37C
	rti                         ; $E37E
	.byte $63, $C9                                                ; $E37F unread
	rti                         ; $E381
	.byte $92, $E3                                                ; $E382 unread
	dec $681C                   ; $E384
	cmp $6F12,x                 ; $E387
	eor #$20                    ; $E38A
	beq loc_E391                ; $E38C
	rti                         ; $E38E  ; (not seen executing)
	.byte $B7, $E3                                                ; $E38F unread
loc_E391:
	rts                         ; $E391
	cpy #$00                    ; $E392
loc_E394:
	rti                         ; $E394
	.byte $9D, $E3                                                ; $E395 unread
	tay                         ; $E397
	ldy #$04                    ; $E398
	bcs loc_E394                ; $E39A
	rts                         ; $E39C
	ldy $0730                   ; $E39D
	bcs loc_E3A8                ; $E3A0
	cmp #$80                    ; $E3A2
	sta a:$00B1,y               ; $E3A4
	rts                         ; $E3A7
loc_E3A8:
	cmp #$00                    ; $E3A8
	sta a:$00B1,y               ; $E3AA
	rts                         ; $E3AD
dat_E3AE:
	.byte $B6                                                     ; $E3AE read
dat_E3AF:
	.byte $E3                                                     ; $E3AF read
	.byte $B7, $E3, $E4, $E3, $B6, $E3                            ; $E3B0 unread
	rts                         ; $E3B6
	.byte $40, $DC, $E4, $18, $EE, $30, $07, $CD, $30, $07, $A9, $04, $B0, $0B, $C9, $54; $E3B7 unread
	.byte $8D, $30, $06, $C9, $00, $8D, $30, $07, $60, $CD, $30, $06, $18, $69, $10, $8D; $E3C7 unread
	.byte $30, $06, $C9, $00, $8D, $1B, $68, $C9, $00, $8D, $1C, $68, $60, $40, $DC, $E4; $E3D7 unread
	.byte $AE, $30, $07, $CD, $30, $07, $A9, $FF, $B0, $0B, $C9, $84, $8D, $30, $06, $C9; $E3E7 unread
	.byte $03, $8D, $30, $07, $60, $CD, $30, $06, $58, $E9, $10, $8D, $30, $06, $60; $E3F7 unread
	cmp #$38                    ; $E406
	rti                         ; $E408
	.byte $00, $E0                                                ; $E409 unread
	cmp $0550,x                 ; $E40B
	asl a                       ; $E40E
	iny                         ; $E40F
	cmp dat_E436,y              ; $E410
	sta $25                     ; $E413
	cmp dat_E437,y              ; $E415
	sta $26                     ; $E418
	cmp $0570,x                 ; $E41A
	iny                         ; $E41D
	cmp ($25),y                 ; $E41E
	sta $50                     ; $E420
	cmp $05B0,x                 ; $E422
	sta $51                     ; $E425
	cmp $0630,x                 ; $E427
	sta $53                     ; $E42A
	cmp #$00                    ; $E42C
	sta $52                     ; $E42E
	sta $54                     ; $E430
	rti                         ; $E432
	.byte $D5, $F7                                                ; $E433 unread
	rts                         ; $E435
dat_E436:
	.byte $42                                                     ; $E436 read
dat_E437:
	.byte $E4, $46, $E4                                           ; $E437 read
	.byte $47, $E4, $48, $E4, $49, $E4, $4A, $E4                  ; $E43A unread
	.byte $00, $01, $02, $03, $04                                 ; $E442 read
	.byte $05, $06, $07, $01, $00                                 ; $E447 unread
	dec $681C                   ; $E44C
	cmp $6F10,x                 ; $E44F
	eor #$01                    ; $E452
	beq loc_E459                ; $E454
	rti                         ; $E456  ; (not seen executing)
	.byte $DB, $E4                                                ; $E457 unread
loc_E459:
	dec $681C                   ; $E459
	cmp $6F10,x                 ; $E45C
	eor #$02                    ; $E45F
	beq loc_E466                ; $E461
	rti                         ; $E463  ; (not seen executing)
	.byte $DB, $E4                                                ; $E464 unread
loc_E466:
	dec $681C                   ; $E466
	cmp $6F10,x                 ; $E469
	eor #$04                    ; $E46C
	beq loc_E473                ; $E46E
	rti                         ; $E470  ; (not seen executing)
	.byte $DB, $E4                                                ; $E471 unread
loc_E473:
	dec $681C                   ; $E473
	cmp $6F10,x                 ; $E476
	eor #$08                    ; $E479
	beq loc_E480                ; $E47B
	rti                         ; $E47D  ; (not seen executing)
	.byte $DB, $E4                                                ; $E47E unread
loc_E480:
	dec $681C                   ; $E480
	cmp $6F12,x                 ; $E483
	eor #$10                    ; $E486
	beq loc_E48D                ; $E488
	rti                         ; $E48A
	.byte $A9, $E4                                                ; $E48B unread
loc_E48D:
	dec $681C                   ; $E48D
	cmp $6F12,x                 ; $E490
	eor #$20                    ; $E493
	beq loc_E49A                ; $E495
	rti                         ; $E497  ; (not seen executing)
	.byte $DB, $E4                                                ; $E498 unread
loc_E49A:
	dec $681C                   ; $E49A
	cmp $6F12,x                 ; $E49D
	eor #$80                    ; $E4A0
	beq loc_E4A7                ; $E4A2
	rti                         ; $E4A4  ; (not seen executing)
	.byte $A8, $E4                                                ; $E4A5 unread
loc_E4A7:
	rts                         ; $E4A7
	.byte $60                                                     ; $E4A8 unread
	cmp $44                     ; $E4A9
	asl a                       ; $E4AB
	iny                         ; $E4AC
	cmp dat_E4BA,y              ; $E4AD
	sta $16                     ; $E4B0
	cmp dat_E4BB,y              ; $E4B2
	sta $17                     ; $E4B5
	jmp ($0016)                 ; $E4B7
dat_E4BA:
	.byte $C0                                                     ; $E4BA read
dat_E4BB:
	.byte $E4                                                     ; $E4BB read
	.byte $C6, $E4, $C0, $E4                                      ; $E4BC unread
	cmp #$01                    ; $E4C0
	sta $6820                   ; $E4C2
	rts                         ; $E4C5
	.byte $CD, $04, $7F, $A9, $01, $B0, $08, $CD, $30, $07, $A9, $03, $F0, $01, $60, $C9; $E4C6 unread
	.byte $01, $8D, $20, $68, $60, $60, $C9, $14, $8D, $CD, $77, $60, $C2, $00, $C5, $B0; $E4D6 unread
	.byte $10, $0E, $8A, $28, $40, $F7, $E4, $68, $CA, $D5, $B0, $10, $03, $40, $8B, $E5; $E4E6 unread
	.byte $60, $C9, $3C, $40, $00, $E0, $C9, $17, $40, $39, $8B, $CD, $30, $07, $A9, $03; $E4F6 unread
	.byte $B0, $01, $60, $40, $13, $E5, $40, $3B, $E5, $40, $23, $E7, $60, $CE, $1C, $68; $E506 unread
	.byte $DD, $12, $6F, $49, $80, $F0, $1D, $CD, $B0, $05, $18, $69, $08, $8D, $B0, $05; $E516 unread
	.byte $40, $6D, $E5, $C9, $00, $8D, $F0, $06, $EE, $30, $07, $CD, $30, $07, $A9, $03; $E526 unread
	.byte $B0, $02, $26, $B0, $60, $DD, $12, $6F, $2A, $2A, $49, $03, $0A, $CA, $DD, $52; $E536 unread
	.byte $E5, $85, $25, $DD, $53, $E5, $85, $26, $40, $63, $C9, $60, $5A, $E5, $5B, $E5; $E546 unread
	.byte $76, $E5, $5A, $E5, $60, $40, $DC, $E4, $EE, $F0, $06, $CD, $F0, $06, $A9, $1A; $E556 unread
	.byte $B0, $05, $C9, $00, $8D, $F0, $06, $CC, $30, $07, $CD, $F0, $06, $91, $42, $60; $E566 unread
	.byte $40, $DC, $E4, $AE, $F0, $06, $CD, $F0, $06, $A9, $FF, $B0, $05, $C9, $19, $8D; $E576 unread
	.byte $F0, $06, $2C, $6D, $E5, $C9, $39, $40, $00, $E0, $2C, $0B, $E4, $60, $C9, $07; $E586 unread
	.byte $8D, $00, $7F, $8D, $05, $7F, $C9, $0A, $8D, $01, $7F, $C9, $03, $8D, $02, $7F; $E596 unread
	.byte $C9, $07, $8D, $03, $7F, $C9, $00, $8D, $04, $7F, $C9, $00, $8D, $06, $7F, $40; $E5A6 unread
	.byte $E4, $ED, $60, $C0, $3C, $C9, $FF, $99, $00, $64, $A8, $C9, $00, $99, $00, $64; $E5B6 unread
	.byte $A8, $99, $00, $64, $CD, $1C, $68, $F0, $04, $40, $E2, $E5, $60, $C2, $06, $C0; $E5C6 unread
	.byte $3F, $DD, $26, $68, $99, $00, $64, $A8, $AA, $B0, $F6, $60, $C2, $06, $C0, $3F; $E5D6 unread
	.byte $DD, $2E, $68, $99, $00, $64, $A8, $AA, $B0, $F6, $60, $CD, $15, $7F, $F0, $04; $E5E6 unread
	.byte $40, $56, $E6, $60, $C9, $01, $8D, $15, $7F, $C0, $00, $D9, $10, $E6, $99, $00; $E5F6 unread
	.byte $64, $A8, $A0, $46, $B0, $F5, $40, $56, $E6, $60, $19, $17, $07, $00, $00, $01; $E606 unread
	.byte $00, $00, $00, $00, $19, $17, $07, $00, $00, $01, $01, $00, $00, $00, $19, $17; $E616 unread
	.byte $07, $00, $00, $01, $01, $01, $01, $00, $19, $17, $07, $00, $00, $01, $01, $01; $E626 unread
	.byte $01, $01, $19, $17, $07, $00, $00, $01, $01, $02, $00, $00, $19, $17, $07, $00; $E636 unread
	.byte $00, $01, $01, $03, $00, $00, $FF, $00, $00, $00, $00, $00, $00, $00, $00, $00; $E646 unread
	.byte $C9, $39, $40, $00, $E0, $C0, $01, $C9, $8A, $85, $16, $C9, $E6, $85, $17, $D1; $E656 unread
	.byte $16, $85, $1A, $A8, $D1, $16, $85, $1B, $A8, $D1, $16, $85, $1C, $A8, $D1, $16; $E666 unread
	.byte $85, $1D, $A8, $D1, $16, $85, $1E, $A8, $D1, $16, $85, $1F, $C9, $00, $85, $0F; $E676 unread
	.byte $40, $97, $F9, $60, $09, $04, $81, $00, $60, $80, $01, $FF, $C9, $07, $8D, $00; $E686 unread
	.byte $7F, $8D, $05, $7F, $C9, $0A, $8D, $01, $7F, $C9, $03, $8D, $02, $7F, $C9, $07; $E696 unread
	.byte $8D, $03, $7F, $C9, $00, $8D, $04, $7F, $C9, $00, $8D, $06, $7F, $2C, $B6, $E6; $E6A6 unread
	.byte $C9, $00, $85, $10, $C9, $64, $85, $11, $C0, $00, $D1, $10, $A9, $FF, $B0, $04; $E6B6 unread
	.byte $40, $E8, $E6, $60, $C5, $10, $18, $6D, $01, $7F, $85, $10, $C5, $11, $69, $00; $E6C6 unread
	.byte $85, $11, $AE, $05, $7F, $CD, $05, $7F, $A9, $01, $B0, $DC, $C9, $00, $8D, $04; $E6D6 unread
	.byte $7F, $60, $C9, $00, $85, $42, $C9, $64, $85, $43, $CD, $00, $7F, $58, $ED, $05; $E6E6 unread
	.byte $7F, $28, $0A, $0A, $0A, $0A, $18, $69, $40, $8D, $30, $06, $68, $CA, $F0, $08; $E6F6 unread
	.byte $C9, $00, $18, $69, $0A, $AA, $B0, $FA, $85, $26, $C5, $42, $18, $65, $26, $85; $E706 unread
	.byte $42, $C5, $43, $69, $00, $85, $43, $C9, $01, $8D, $04, $7F, $60, $C9, $00, $18; $E716 unread
	.byte $69, $08, $85, $14, $C9, $60, $85, $15, $C9, $00, $85, $10, $C9, $64, $85, $11; $E726 unread
	.byte $C5, $14, $85, $16, $C5, $15, $85, $17, $C5, $10, $85, $12, $C5, $11, $85, $13; $E736 unread
	.byte $8A, $28, $40, $70, $E7, $40, $A1, $E7, $68, $CA, $C5, $14, $18, $69, $40, $85; $E746 unread
	.byte $14, $C5, $15, $69, $00, $85, $15, $C5, $10, $18, $69, $0A, $85, $10, $C5, $11; $E756 unread
	.byte $69, $00, $85, $11, $E8, $E0, $07, $B0, $C7, $60, $C0, $00, $D1, $12, $A9, $FF; $E766 unread
	.byte $B0, $04, $40, $8F, $E7, $60, $CA, $40, $14, $E8, $A8, $D1, $12, $CA, $40, $14; $E776 unread
	.byte $E8, $A8, $D1, $12, $CA, $40, $14, $E8, $60, $C2, $00, $40, $14, $E8, $A8, $C2; $E786 unread
	.byte $00, $40, $14, $E8, $A8, $C2, $00, $40, $14, $E8, $60, $A8, $D1, $12, $CA, $40; $E796 unread
	.byte $D3, $E7, $A8, $D1, $12, $CA, $40, $D3, $E7, $A8, $D1, $12, $CA, $40, $D3, $E7; $E7A6 unread
	.byte $A8, $D1, $12, $CA, $40, $D3, $E7, $A8, $D1, $12, $CA, $40, $D3, $E7, $A8, $D1; $E7B6 unread
	.byte $12, $CA, $40, $D3, $E7, $A8, $D1, $12, $CA, $40, $D3, $E7, $60, $98, $28, $8A; $E7C6 unread
	.byte $0A, $C8, $D9, $FE, $E7, $85, $25, $D9, $FF, $E7, $85, $26, $68, $C8, $28, $18; $E7D6 unread
	.byte $69, $08, $C8, $C5, $25, $91, $16, $68, $C8, $28, $18, $69, $08, $18, $69, $20; $E7E6 unread
	.byte $C8, $C5, $26, $91, $16, $68, $C8, $60, $10, $0F, $01, $03, $02, $04, $05, $07; $E7F6 unread
	.byte $06, $08, $09, $07, $0A, $0B, $0C, $0E, $0D, $0F, $10, $11, $00, $12, $98, $28; $E806 unread
	.byte $8A, $C8, $D9, $35, $E8, $85, $25, $D9, $4F, $E8, $85, $26, $68, $28, $C8, $C5; $E816 unread
	.byte $25, $91, $16, $98, $18, $69, $20, $C8, $C5, $26, $91, $16, $68, $C8, $60, $13; $E826 unread
	.byte $14, $17, $18, $1B, $1B, $17, $1E, $20, $21, $24, $25, $27, $28, $2B, $14, $2B; $E836 unread
	.byte $14, $2E, $20, $30, $31, $34, $35, $38, $39, $15, $16, $19, $1A, $1C, $1D, $1F; $E846 unread
	.byte $15, $22, $23, $26, $1C, $29, $2A, $2C, $1D, $2D, $26, $23, $2F, $32, $33, $36; $E856 unread
	.byte $37, $2F, $3A                                           ; $E866 unread
	rol $B0                     ; $E869
	rol $B1                     ; $E86B
	rol $B2                     ; $E86D
	rol $B3                     ; $E86F
	rol $B4                     ; $E871
	cmp $0730                   ; $E873
	asl a                       ; $E876
	iny                         ; $E877
	cmp dat_E885,y              ; $E878
	sta $10                     ; $E87B
	cmp dat_E886,y              ; $E87D
	sta $11                     ; $E880
	jmp ($0010)                 ; $E882
dat_E885:
	.byte $8D                                                     ; $E885 read
dat_E886:
	.byte $E8                                                     ; $E886 read
	.byte $99, $E8, $A5, $E8, $AE, $E8                            ; $E887 unread
	cmp #$00                    ; $E88D
	sta $681B                   ; $E88F
	cmp #$00                    ; $E892
	sta $681C                   ; $E894
	clc                         ; $E897
	rts                         ; $E898
	.byte $C9, $01, $8D, $1B, $68, $C9, $00, $8D, $1C, $68, $18, $60, $C9, $01, $85, $44; $E899 unread
	.byte $40, $10, $C0, $58, $60, $2C, $E9, $F6, $C2, $00, $C9, $00, $9D, $26, $68, $E8; $E8A9 unread
	.byte $E0, $10, $B0, $F8, $C9, $F0, $8D, $3C, $64, $C9, $00, $C0, $3D, $99, $00, $64; $E8B9 unread
	.byte $A8, $A0, $46, $B0, $F8, $60, $28, $18, $CD, $24, $68, $2A, $2A, $2A, $85, $2E; $E8C9 unread
	.byte $68, $18, $65, $2E, $60                                 ; $E8D9 unread
	rti                         ; $E8DE
	.byte $E5, $E8                                                ; $E8DF unread
	rti                         ; $E8E1
	.byte $F5, $E8                                                ; $E8E2 unread
	rts                         ; $E8E4
	cmp $681B                   ; $E8E5
	bcs loc_E8EE                ; $E8E8
	rti                         ; $E8EA
	.byte $39, $E9                                                ; $E8EB unread
	rts                         ; $E8ED
loc_E8EE:
	rti                         ; $E8EE  ; (not seen executing)
	.byte $05, $E9, $40, $39, $E9, $60                            ; $E8EF unread
	cmp $681B                   ; $E8F5
	bcs loc_E8FE                ; $E8F8
	rti                         ; $E8FA
	.byte $A1, $E9                                                ; $E8FB unread
	rts                         ; $E8FD
loc_E8FE:
	rti                         ; $E8FE  ; (not seen executing)
	.byte $6D, $E9, $40, $A1, $E9, $60, $C9, $2C, $8D, $06, $20, $C9, $54, $8D, $06, $20; $E8FF unread
	.byte $DA, $86, $EF, $C2, $57, $9A, $68, $8D, $07, $20, $68, $8D, $07, $20, $68, $8D; $E90F unread
	.byte $07, $20, $68, $8D, $07, $20, $68, $8D, $07, $20, $68, $8D, $07, $20, $68, $8D; $E91F unread
	.byte $07, $20, $68, $8D, $07, $20, $C6, $EF, $9A, $60        ; $E92F unread
	cmp #$2C                    ; $E939
	sta $2006                   ; $E93B
	cmp #$42                    ; $E93E
	sta $2006                   ; $E940
	.byte $DA                                                     ; $E943 unread
	stx $EF                     ; $E944
	.byte $C2, $4F                                                ; $E946 unread
	txs                         ; $E948
	pla                         ; $E949
	sta $2007                   ; $E94A
	pla                         ; $E94D
	sta $2007                   ; $E94E
	pla                         ; $E951
	sta $2007                   ; $E952
	pla                         ; $E955
	sta $2007                   ; $E956
	pla                         ; $E959
	sta $2007                   ; $E95A
	pla                         ; $E95D
	sta $2007                   ; $E95E
	pla                         ; $E961
	sta $2007                   ; $E962
	pla                         ; $E965
	sta $2007                   ; $E966
	dec $EF                     ; $E969
	txs                         ; $E96B
	rts                         ; $E96C
	.byte $C9, $2C, $8D, $06, $20, $C9, $37, $8D, $06, $20, $DA, $86, $EF, $C2, $47, $9A; $E96D unread
	.byte $68, $8D, $07, $20, $68, $8D, $07, $20, $68, $8D, $07, $20, $68, $8D, $07, $20; $E97D unread
	.byte $68, $8D, $07, $20, $68, $8D, $07, $20, $68, $8D, $07, $20, $68, $8D, $07, $20; $E98D unread
	.byte $C6, $EF, $9A, $60                                      ; $E99D unread
	cmp #$2C                    ; $E9A1
	sta $2006                   ; $E9A3
	cmp #$25                    ; $E9A6
	sta $2006                   ; $E9A8
	.byte $DA                                                     ; $E9AB unread
	stx $EF                     ; $E9AC
	.byte $C2, $3F                                                ; $E9AE unread
	txs                         ; $E9B0
	pla                         ; $E9B1
	sta $2007                   ; $E9B2
	pla                         ; $E9B5
	sta $2007                   ; $E9B6
	pla                         ; $E9B9
	sta $2007                   ; $E9BA
	pla                         ; $E9BD
	sta $2007                   ; $E9BE
	pla                         ; $E9C1
	sta $2007                   ; $E9C2
	pla                         ; $E9C5
	sta $2007                   ; $E9C6
	pla                         ; $E9C9
	sta $2007                   ; $E9CA
	pla                         ; $E9CD
	sta $2007                   ; $E9CE
	dec $EF                     ; $E9D1
	txs                         ; $E9D3
	rts                         ; $E9D4
	cmp $681B                   ; $E9D5
	bcs loc_E9E1                ; $E9D8
	rti                         ; $E9DA
	.byte $04, $EA                                                ; $E9DB unread
	rti                         ; $E9DD
	.byte $32, $EA                                                ; $E9DE unread
	rts                         ; $E9E0
loc_E9E1:
	rti                         ; $E9E1  ; (not seen executing)
	.byte $04, $EA, $40, $32, $EA, $40, $1B, $EA, $40, $6B, $EA, $60, $C9, $46, $8D, $50; $E9E2 unread
	.byte $01, $C9, $47, $8D, $51, $01, $60, $C9, $46, $8D, $58, $01, $C9, $48; $E9F2 unread
	.byte $8D, $59, $01, $60, $C2, $00                            ; $EA00 read
	cpy #$07                    ; $EA06
loc_EA08:
	tya                         ; $EA08
	plp                         ; $EA09
	cmp $6826,y                 ; $EA0A
	iny                         ; $EA0D
	cmp dat_EAA6,y              ; $EA0E
	sta $0150,x                 ; $EA11
	pla                         ; $EA14
	iny                         ; $EA15
	inx                         ; $EA16
	dey                         ; $EA17
	bpl loc_EA08                ; $EA18
	rts                         ; $EA1A
	.byte $C2, $00, $C0, $07, $98, $28, $D9, $2E, $68, $C8, $D9, $A6, $EA, $9D, $58, $01; $EA1B read
	.byte $68, $C8, $E8, $88, $10, $EE, $60                       ; $EA2B read
	cmp $6810                   ; $EA32
	eor #$80                    ; $EA35
	beq loc_EA46                ; $EA37
	.byte $C0, $00, $C9, $40, $99, $40, $01, $A8, $A0, $08, $B0, $F6, $60; $EA39 read
loc_EA46:
	cmp $6810                   ; $EA46
	lda #$00                    ; $EA49
	bcs loc_EA50                ; $EA4B
	.byte $2C, $39, $EA                                           ; $EA4D read
loc_EA50:
	cpy #$00                    ; $EA50
loc_EA52:
	cmp #$43                    ; $EA52
	sta $0140,y                 ; $EA54
	tay                         ; $EA57
	ldy $6810                   ; $EA58
	bcs loc_EA52                ; $EA5B

dat_EA5D:
	ldy #$08                    ; $EA5D
	bcc loc_EA62                ; $EA5F
	rts                         ; $EA61
loc_EA62:
	cmp #$40                    ; $EA62
	sta $0140,y                 ; $EA64
	tay                         ; $EA67
	bit dat_EA5D                ; $EA68
	cmp $6811                   ; $EA6B  ; (not seen executing)
	eor #$80                    ; $EA6E  ; (not seen executing)
	beq loc_EA7F                ; $EA70  ; (not seen executing)

dat_EA72:
	cpy #$00                    ; $EA72  ; (not seen executing)
loc_EA74:
	cmp #$40                    ; $EA74  ; (not seen executing)
	sta $0148,y                 ; $EA76  ; (not seen executing)
	tay                         ; $EA79  ; (not seen executing)
	ldy #$08                    ; $EA7A  ; (not seen executing)
	bcs loc_EA74                ; $EA7C  ; (not seen executing)
	rts                         ; $EA7E  ; (not seen executing)
loc_EA7F:
	cmp $6811                   ; $EA7F  ; (not seen executing)
	lda #$00                    ; $EA82  ; (not seen executing)
	bcs loc_EA89                ; $EA84  ; (not seen executing)
	bit dat_EA72                ; $EA86  ; (not seen executing)
loc_EA89:
	cpy #$00                    ; $EA89  ; (not seen executing)
loc_EA8B:
	cmp #$43                    ; $EA8B  ; (not seen executing)
	sta $0148,y                 ; $EA8D  ; (not seen executing)
	tay                         ; $EA90  ; (not seen executing)
	ldy $6811                   ; $EA91  ; (not seen executing)
	bcs loc_EA8B                ; $EA94  ; (not seen executing)
	ldy #$08                    ; $EA96  ; (not seen executing)
	bcc loc_EA9B                ; $EA98  ; (not seen executing)
	rts                         ; $EA9A  ; (not seen executing)
loc_EA9B:
	.byte $C9, $40, $99, $48, $01, $A8, $2C, $96, $EA, $43, $60   ; $EA9B unread
dat_EAA6:
	.byte $45                                                     ; $EAA6 read
	.byte $46, $47, $48, $49, $4A, $4B, $4C, $4D, $4E             ; $EAA7 unread
	rti                         ; $EAB0
	.byte $61, $EC                                                ; $EAB1 unread
	cmp $681B                   ; $EAB3
	bcs loc_EABC                ; $EAB6
	rti                         ; $EAB8
	.byte $18, $EC                                                ; $EAB9 unread
	rts                         ; $EABB
loc_EABC:
	rti                         ; $EABC  ; (not seen executing)
	.byte $47, $EC, $60                                           ; $EABD unread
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
	cmp #$2C                    ; $EC18
	sta $2006                   ; $EC1A
	cmp #$00                    ; $EC1D
	sta $2006                   ; $EC1F
	.byte $C2, $00                                                ; $EC22 unread
loc_EC24:
	cmp dat_EAC0,x              ; $EC24
	sta $2007                   ; $EC27
	inx                         ; $EC2A
	cpx #$A0                    ; $EC2B
	bcs loc_EC24                ; $EC2D
	cmp #$2F                    ; $EC2F
	sta $2006                   ; $EC31
	cmp #$C0                    ; $EC34
	sta $2006                   ; $EC36
	.byte $C2, $00                                                ; $EC39 unread
loc_EC3B:
	cmp dat_EB60,x              ; $EC3B
	sta $2007                   ; $EC3E
	inx                         ; $EC41
	cpx #$18                    ; $EC42
	bcs loc_EC3B                ; $EC44
	rts                         ; $EC46
	.byte $C9, $2C, $8D, $06, $20, $C9, $00, $8D, $06, $20, $C2, $00, $DD, $78, $EB, $8D; $EC47 unread
	.byte $07, $20, $E8, $E0, $A0, $B0, $F5, $2C, $2F, $EC        ; $EC57 unread
	cmp $681B                   ; $EC61
	lda #$01                    ; $EC64
	bcs loc_EC6C                ; $EC66
	rti                         ; $EC68  ; (not seen executing)
	.byte $7F, $EC, $60                                           ; $EC69 unread
loc_EC6C:
	.byte $C2, $00                                                ; $EC6C unread
loc_EC6E:
	cmp dat_EC98,x              ; $EC6E
	sta $0140,x                 ; $EC71
	cmp #$00                    ; $EC74
	sta $0150,x                 ; $EC76
	inx                         ; $EC79
	cpx #$08                    ; $EC7A
	bcs loc_EC6E                ; $EC7C
	rts                         ; $EC7E
	.byte $C2, $00, $DD, $98, $EC, $9D, $40, $01, $9D, $48, $01, $C9, $00, $9D, $50, $01; $EC7F unread
	.byte $9D, $58, $01, $E8, $E0, $08, $B0, $EA, $60             ; $EC8F unread
dat_EC98:
	.byte $45, $45, $45, $45, $40, $40, $40, $40                  ; $EC98 read

dat_ECA0:
	clv                         ; $ECA0
	sei                         ; $ECA1
	.byte $C2, $FF                                                ; $ECA2 unread
	txs                         ; $ECA4
	cmp #$00                    ; $ECA5
	sta $2000                   ; $ECA7
	sta $2001                   ; $ECAA
	.byte $C2, $02                                                ; $ECAD unread
loc_ECAF:
	cmp $2002                   ; $ECAF
	bpl loc_ECAF                ; $ECB2
loc_ECB4:
	cmp $2002                   ; $ECB4
	bvc loc_ECB4                ; $ECB7
	tax                         ; $ECB9
	bcs loc_ECAF                ; $ECBA
	cmp #$C0                    ; $ECBC
	sta $4017                   ; $ECBE
	cmp $2002                   ; $ECC1
	cmp #$00                    ; $ECC4
	sta $2005                   ; $ECC6
	sta $2005                   ; $ECC9
	.byte $C2, $00                                                ; $ECCC unread
	cmp #$00                    ; $ECCE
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
	bcs loc_ECD0                ; $ED44
	cmp $01FD                   ; $ED46
	sta $6F01                   ; $ED49
	cmp $01FE                   ; $ED4C
	sta $6F02                   ; $ED4F
	cmp $01FF                   ; $ED52
	sta $6F03                   ; $ED55
	cmp #$1E                    ; $ED58
	sta $2010                   ; $ED5A
	sta $6F00                   ; $ED5D
	rti                         ; $ED60
	.byte $83, $F7                                                ; $ED61 unread
loc_ED63:
	cmp #$00                    ; $ED63
	sta $2000                   ; $ED65
	sta $681C                   ; $ED68
	cmp #$00                    ; $ED6B
	sta $44                     ; $ED6D
	cmp #$1F                    ; $ED6F
	sta $6F00                   ; $ED71
	rti                         ; $ED74
	.byte $C7, $F8                                                ; $ED75 unread
	rti                         ; $ED77
	.byte $10, $C0                                                ; $ED78 unread
	rti                         ; $ED7A
	.byte $69, $E8                                                ; $ED7B unread
	bne loc_ED63                ; $ED7D
	bit dat_C17F                ; $ED7F
	cmp $40                     ; $ED82
	plp                         ; $ED84
	cmp #$3D                    ; $ED85
	rti                         ; $ED87
	.byte $00, $E0                                                ; $ED88 unread
	rti                         ; $ED8A
	.byte $B5, $8C                                                ; $ED8B unread
	pla                         ; $ED8D
	rti                         ; $ED8E
	.byte $00, $E0                                                ; $ED8F unread
	rts                         ; $ED91

IRQ_Handler:
	php                         ; $ED92
	plp                         ; $ED93
	txa                         ; $ED94
	plp                         ; $ED95
	tya                         ; $ED96
	plp                         ; $ED97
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
	rti                         ; $EDAA
	.byte $B4, $ED                                                ; $EDAB unread
	pla                         ; $EDAD
	iny                         ; $EDAE
	pla                         ; $EDAF
	dex                         ; $EDB0
	pla                         ; $EDB1
	pha                         ; $EDB2
	jsr a:$00C9                 ; $EDB3
	sta $4103                   ; $EDB6
	sta $4104                   ; $EDB9
	cmp $6812                   ; $EDBC
	bcs loc_EDC2                ; $EDBF
	rts                         ; $EDC1  ; (not seen executing)
loc_EDC2:
	cmp #$25                    ; $EDC2
	sta $4101                   ; $EDC4
	cmp $0A                     ; $EDC7
	ora #$01                    ; $EDC9
	sta $2000                   ; $EDCB
	cmp #$0E                    ; $EDCE
	sta $2001                   ; $EDD0
	cmp #$24                    ; $EDD3
	sta $2006                   ; $EDD5
	cmp #$00                    ; $EDD8
	sta $2006                   ; $EDDA
	sta $2005                   ; $EDDD
	sta $2005                   ; $EDE0
	rts                         ; $EDE3
	.byte $C9, $00, $85, $10, $C9, $64, $85, $11, $C5, $10, $18, $6D, $01, $7F, $85, $12; $EDE4 unread
	.byte $C5, $11, $69, $00, $85, $13, $CD, $05, $7F, $58, $E9, $01, $8D, $06, $7F, $40; $EDF4 unread
	.byte $2B, $EF, $40, $8D, $EF, $40, $E3, $EF, $D0, $03, $40, $46, $EE, $C5, $12, $18; $EE04 unread
	.byte $6D, $01, $7F, $85, $12, $C5, $13, $69, $00, $85, $13, $CD, $06, $7F, $58, $E9; $EE14 unread
	.byte $01, $8D, $06, $7F, $B0, $D9, $C5, $10, $18, $6D, $01, $7F, $85, $10, $C5, $11; $EE24 unread
	.byte $69, $00, $85, $11, $CD, $05, $7F, $58, $E9, $01, $8D, $05, $7F, $A9, $01, $B0; $EE34 unread
	.byte $A7, $60, $CD, $01, $7F, $58, $E9, $01, $0A, $C8, $D9, $5B, $EE, $85, $25, $D9; $EE44 unread
	.byte $5C, $EE, $85, $26, $6C, $25, $00, $71, $EE, $72, $EE, $72, $EE, $73, $EE, $74; $EE54 unread
	.byte $EE, $75, $EE, $76, $EE, $77, $EE, $78, $EE, $79, $EE, $2A, $EF, $60, $60, $60; $EE64 unread
	.byte $60, $60, $60, $60, $60, $C0, $00, $98, $28, $D1, $12, $8D, $07, $7F, $A8, $D1; $EE74 unread
	.byte $12, $8D, $08, $7F, $A8, $D1, $12, $8D, $09, $7F, $A8, $D1, $12, $8D, $0A, $7F; $EE84 unread
	.byte $A8, $D1, $12, $8D, $0B, $7F, $A8, $D1, $12, $8D, $0C, $7F, $A8, $D1, $12, $8D; $EE94 unread
	.byte $0D, $7F, $A8, $D1, $12, $8D, $0E, $7F, $A8, $D1, $12, $8D, $0F, $7F, $A8, $D1; $EEA4 unread
	.byte $12, $8D, $10, $7F, $68, $C8, $28, $D1, $10, $91, $12, $A8, $D1, $10, $91, $12; $EEB4 unread
	.byte $A8, $D1, $10, $91, $12, $A8, $D1, $10, $91, $12, $A8, $D1, $10, $91, $12, $A8; $EEC4 unread
	.byte $D1, $10, $91, $12, $A8, $D1, $10, $91, $12, $A8, $D1, $10, $91, $12, $A8, $D1; $EED4 unread
	.byte $10, $91, $12, $A8, $D1, $10, $91, $12, $68, $C8, $CD, $07, $7F, $91, $10, $A8; $EEE4 unread
	.byte $CD, $08, $7F, $91, $10, $A8, $CD, $09, $7F, $91, $10, $A8, $CD, $0A, $7F, $91; $EEF4 unread
	.byte $10, $A8, $CD, $0B, $7F, $91, $10, $A8, $CD, $0C, $7F, $91, $10, $A8, $CD, $0D; $EF04 unread
	.byte $7F, $91, $10, $A8, $CD, $0E, $7F, $91, $10, $A8, $CD, $0F, $7F, $91, $10, $A8; $EF14 unread
	.byte $CD, $10, $7F, $91, $10, $60, $60, $CD, $03, $7F, $58, $E9, $01, $0A, $C8, $D9; $EF24 unread
	.byte $40, $EF, $85, $25, $D9, $41, $EF, $85, $26, $6C, $25, $00, $4E, $EF, $4F, $EF; $EF34 unread
	.byte $56, $EF, $5D, $EF, $5E, $EF, $5F, $EF, $60, $EF, $60, $8D, $0C, $7F, $8D, $0D; $EF44 unread
	.byte $7F, $60, $8D, $0A, $7F, $8D, $0B, $7F, $60, $60, $60, $60, $CC, $02, $7F, $D1; $EF54 unread
	.byte $10, $8D, $07, $7F, $A8, $D1, $10, $8D, $08, $7F, $A8, $D1, $10, $8D, $09, $7F; $EF64 unread
	.byte $A8, $D1, $10, $8D, $0A, $7F, $A8, $D1, $10, $8D, $0B, $7F, $A8, $D1, $10, $8D; $EF74 unread
	.byte $0C, $7F, $A8, $D1, $10, $8D, $0D, $7F, $60, $CD, $03, $7F, $58, $E9, $01, $0A; $EF84 unread
	.byte $C8, $D9, $A2, $EF, $85, $25, $D9, $A3, $EF, $85, $26, $6C, $25, $00, $B0, $EF; $EF94 unread
	.byte $B1, $EF, $B2, $EF, $B3, $EF, $B4, $EF, $B5, $EF, $B6, $EF, $60, $60, $60, $60; $EFA4 unread
	.byte $60, $60, $CC, $02, $7F, $D1, $12, $8D, $0E, $7F, $A8, $D1, $12, $8D, $0F, $7F; $EFB4 unread
	.byte $A8, $D1, $12, $8D, $10, $7F, $A8, $D1, $12, $8D, $11, $7F, $A8, $D1, $12, $8D; $EFC4 unread
	.byte $12, $7F, $A8, $D1, $12, $8D, $13, $7F, $A8, $D1, $12, $8D, $14, $7F, $60, $CD; $EFD4 unread
	.byte $07, $7F, $AD, $0E, $7F, $90, $4A, $F0, $02, $58, $60, $CD, $08, $7F, $AD, $0F; $EFE4 unread
	.byte $7F, $90, $3E, $F0, $02, $58, $60, $CD, $09, $7F, $AD, $10, $7F, $90, $32, $F0; $EFF4 unread
	.byte $02, $58, $60, $CD, $0A, $7F, $AD, $11, $7F, $90, $26, $F0, $02, $58, $60, $CD; $F004 unread
	.byte $0B, $7F, $AD, $12, $7F, $90, $1A, $F0, $02, $58, $60, $CD, $0C, $7F, $AD, $13; $F014 unread
	.byte $7F, $90, $0E, $F0, $02, $58, $60, $CD, $0D, $7F, $AD, $14, $7F, $90, $02, $58; $F024 unread
	.byte $60, $18, $60                                           ; $F034 unread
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
	.byte $00, $00, $00, $00, $08, $00, $C0, $00, $B8, $78, $C2, $FF, $9A, $C9, $00, $8D; $F6E3 unread
	.byte $00, $20, $8D, $01, $20, $8D, $05, $20, $8D, $05, $20, $8D, $03, $41, $C9, $00; $F6F3 unread
	.byte $8D, $15, $40, $C9, $C0, $8D, $17, $40, $CD, $02, $20, $50, $FB, $CD, $02, $20; $F703 unread
	.byte $10, $FB, $C9, $3F, $8D, $06, $20, $C9, $00, $8D, $06, $20, $C2, $FF, $C9, $3F; $F713 unread
	.byte $8D, $07, $20, $AA, $10, $F8, $98, $28, $D9, $E3, $F6, $28, $D9, $E4, $F6, $28; $F723 unread
	.byte $D9, $E5, $F6, $28, $D9, $E6, $F6, $28, $D9, $E7, $F6, $28, $D9, $E8, $F6, $28; $F733 unread
	.byte $C2, $00, $DD, $57, $F7, $9D, $00, $01, $E8, $8A, $18, $69, $57, $A9, $83, $B0; $F743 unread
	.byte $F1, $2C, $00, $01, $68, $8D, $00, $41, $68, $8D, $0B, $41, $68, $8D, $0A, $41; $F753 unread
	.byte $58, $E9, $02, $8D, $09, $41, $58, $E9, $01, $8D, $08, $41, $58, $E9, $01, $8D; $F763 unread
	.byte $07, $41, $68, $8D, $1A, $20, $68, $8D, $18, $20, $C2, $FF, $9A, $6C, $FC, $FF; $F773 unread
	.byte $C2, $00                                                ; $F783 unread
loc_F785:
	cmp #$F8                    ; $F785
	sta $0200,x                 ; $F787
	cmp #$01                    ; $F78A
	sta $0201,x                 ; $F78C
	inx                         ; $F78F
	inx                         ; $F790
	inx                         ; $F791
	inx                         ; $F792
	cpx #$00                    ; $F793
	bcs loc_F785                ; $F795
	cmp #$02                    ; $F797
	sta $4014                   ; $F799
	rts                         ; $F79C
	cmp #$00                    ; $F79D
	sta $1C                     ; $F79F
	cmp #$03                    ; $F7A1
	sta $1D                     ; $F7A3
	cmp #$7F                    ; $F7A5
	sta $1E                     ; $F7A7
	cmp #$00                    ; $F7A9
	sta $1F                     ; $F7AB
	.byte $C2, $0F                                                ; $F7AD unread
	rti                         ; $F7AF
	.byte $C4, $F9                                                ; $F7B0 unread
	cmp #$7F                    ; $F7B2
	sta $1E                     ; $F7B4
	cmp #$00                    ; $F7B6
	sta $1F                     ; $F7B8
	.byte $C2, $00                                                ; $F7BA unread
	rti                         ; $F7BC
	.byte $C4, $F9                                                ; $F7BD unread
	rti                         ; $F7BF
	.byte $43, $F9                                                ; $F7C0 unread
	rti                         ; $F7C2
	.byte $8B, $FA                                                ; $F7C3 unread
	rts                         ; $F7C5
	cmp $5F                     ; $F7C6
	clc                         ; $F7C8
	adc #$4C                    ; $F7C9
	eor #$FC                    ; $F7CB
	sta $5F                     ; $F7CD
	cli                         ; $F7CF
	sbc #$C4                    ; $F7D0
	sta $5E                     ; $F7D2
	rts                         ; $F7D4
	cmp #$00                    ; $F7D5
	sta $36                     ; $F7D7
	cmp $50                     ; $F7D9
	asl a                       ; $F7DB
	iny                         ; $F7DC
	cmp $8000,y                 ; $F7DD
	sta $16                     ; $F7E0
	cmp $8001,y                 ; $F7E2
	sta $17                     ; $F7E5
	bit dat_F7EB                ; $F7E7
loc_F7EA:
	rts                         ; $F7EA

dat_F7EB:
	cmp $55                     ; $F7EB
	lda #$40                    ; $F7ED
	bne loc_F7EA                ; $F7EF
	cmp #$00                    ; $F7F1
	sta $57                     ; $F7F3
	sta $59                     ; $F7F5
	cmp $51                     ; $F7F7
	sta $56                     ; $F7F9
	cmp $53                     ; $F7FB
	sta $58                     ; $F7FD
	cpy #$00                    ; $F7FF

dat_F801:
	dec $5E                     ; $F801
	cmp ($16),y                 ; $F803
	lda #$80                    ; $F805
	beq loc_F7EA                ; $F807
	bne loc_F824                ; $F809
	cmp $58                     ; $F80B
	clc                         ; $F80D
	adc ($16),y                 ; $F80E
	sta $5C                     ; $F810
	cmp $59                     ; $F812
	adc #$00                    ; $F814
	bcs loc_F837                ; $F816
	cmp $5C                     ; $F818
	lda #$F0                    ; $F81A
	bcc loc_F821                ; $F81C
	bit loc_F837                ; $F81E  ; (not seen executing)
loc_F821:
	bit dat_F868                ; $F821
loc_F824:
	cmp $58                     ; $F824
	clc                         ; $F826
	adc ($16),y                 ; $F827
	sta $5C                     ; $F829
	cmp $59                     ; $F82B
	adc #$FF                    ; $F82D
	bcs loc_F837                ; $F82F
	cmp $5C                     ; $F831
	lda #$F0                    ; $F833
	bcc loc_F821                ; $F835
loc_F837:
	tay                         ; $F837
	tay                         ; $F838
	tay                         ; $F839
	tay                         ; $F83A
	bit dat_F801                ; $F83B
loc_F83E:
	sta $0200,x                 ; $F83E
	tax                         ; $F841
	dey                         ; $F842
	cmp ($16),y                 ; $F843
	clc                         ; $F845
	adc $36                     ; $F846
	sta $0200,x                 ; $F848
	dey                         ; $F84B
	tax                         ; $F84C
	cmp ($16),y                 ; $F84D
	sta $0200,x                 ; $F84F
	tay                         ; $F852
	tay                         ; $F853
	tay                         ; $F854
	cmp $5E                     ; $F855
	clc                         ; $F857
	adc #$C4                    ; $F858
	sta $5E                     ; $F85A
	cmp $55                     ; $F85C
	clc                         ; $F85E
	adc #$01                    ; $F85F
	sta $55                     ; $F861
	lda #$40                    ; $F863
	bcs dat_F801                ; $F865
	rts                         ; $F867  ; (not seen executing)

dat_F868:
	cmp $5C                     ; $F868
	sta $0200,x                 ; $F86A
	inx                         ; $F86D
	inx                         ; $F86E
	inx                         ; $F86F
	tay                         ; $F870
	tay                         ; $F871
	tay                         ; $F872
	cmp ($16),y                 ; $F873
	sta $5A                     ; $F875
	lda #$80                    ; $F877
	bne loc_F891                ; $F879
	cmp $56                     ; $F87B
	clc                         ; $F87D
	adc ($16),y                 ; $F87E
	sta $5A                     ; $F880
	cmp $57                     ; $F882
	adc #$00                    ; $F884
	bcs loc_F8A4                ; $F886
	cmp $5A                     ; $F888
	lda #$F9                    ; $F88A
	bcc loc_F83E                ; $F88C
	bit loc_F8A4                ; $F88E  ; (not seen executing)
loc_F891:
	cmp $56                     ; $F891
	clc                         ; $F893
	adc ($16),y                 ; $F894
	sta $5A                     ; $F896
	cmp $57                     ; $F898
	adc #$FF                    ; $F89A
	bcs loc_F8A4                ; $F89C
	cmp $5A                     ; $F89E
	lda #$F9                    ; $F8A0
	bcc loc_F83E                ; $F8A2
loc_F8A4:
	tay                         ; $F8A4  ; (not seen executing)
	bit dat_F801                ; $F8A5  ; (not seen executing)
loc_F8A8:
	rts                         ; $F8A8

dat_F8A9:
	cmp $55                     ; $F8A9
	lda #$40                    ; $F8AB
	bne loc_F8A8                ; $F8AD
	dec $5E                     ; $F8AF
	cmp #$F8                    ; $F8B1
	sta $0200,x                 ; $F8B3
	cmp $5E                     ; $F8B6
	clc                         ; $F8B8
	adc #$C4                    ; $F8B9
	sta $5E                     ; $F8BB
	cmp $55                     ; $F8BD
	clc                         ; $F8BF
	adc #$01                    ; $F8C0
	sta $55                     ; $F8C2
	bit dat_F8A9                ; $F8C4
	.byte $C2, $00                                                ; $F8C7 unread
	cmp #$00                    ; $F8C9
	sta $6F10,x                 ; $F8CB
	rti                         ; $F8CE
	.byte $24, $F9                                                ; $F8CF unread
	cmp $6F14,x                 ; $F8D1
	and $6F10,x                 ; $F8D4
	eor $6F10,x                 ; $F8D7
	sta $6F12,x                 ; $F8DA
	cmp $6F10,x                 ; $F8DD
	sta $6F14,x                 ; $F8E0
	.byte $C2, $01                                                ; $F8E3 unread
	cmp #$00                    ; $F8E5
	sta $6F10,x                 ; $F8E7
	rti                         ; $F8EA
	.byte $24, $F9                                                ; $F8EB unread
	cmp $6F14,x                 ; $F8ED
	and $6F10,x                 ; $F8F0
	eor $6F10,x                 ; $F8F3
	sta $6F12,x                 ; $F8F6
	cmp $6F10,x                 ; $F8F9
	sta $6F14,x                 ; $F8FC
	cmp $6F10                   ; $F8FF
	ora $6F11                   ; $F902
	sta $6F10                   ; $F905
	sta $6F11                   ; $F908
	cmp $6F14                   ; $F90B
	ora $6F15                   ; $F90E
	sta $6F14                   ; $F911
	sta $6F15                   ; $F914
	cmp $6F12                   ; $F917
	ora $6F13                   ; $F91A
	sta $6F12                   ; $F91D
	sta $6F13                   ; $F920
	rts                         ; $F923
	cmp #$01                    ; $F924
	sta $4016                   ; $F926
	cmp #$00                    ; $F929
	sta $4016                   ; $F92B
	cpy #$08                    ; $F92E
loc_F930:
	cmp $4016,x                 ; $F930
	rol a                       ; $F933
	lsr $6F10,x                 ; $F934
	eor #$01                    ; $F937
	ora $6F10,x                 ; $F939
	sta $6F10,x                 ; $F93C
	dey                         ; $F93F
	bcs loc_F930                ; $F940
	rts                         ; $F942
loc_F943:
	cmp $2002                   ; $F943
	bvc loc_F943                ; $F946
loc_F948:
	cmp $2002                   ; $F948
	bpl loc_F948                ; $F94B
	rts                         ; $F94D
	rti                         ; $F94E
	.byte $43, $F9                                                ; $F94F unread
	rti                         ; $F951
	.byte $8B, $FA                                                ; $F952 unread
	rts                         ; $F954
	rti                         ; $F955
	.byte $9D, $F7                                                ; $F956 unread
	rts                         ; $F958
	.byte $C0, $03, $C9, $20, $8D, $06, $20, $C9, $00, $8D, $06, $20, $C2, $00, $C9, $00; $F959 unread
	.byte $8D, $07, $20, $E8, $B0, $F8, $88, $B0, $F3, $60        ; $F969 unread
	cmp $1D                     ; $F973
	sta $2006                   ; $F975
	cmp $1C                     ; $F978
	sta $2006                   ; $F97A
	cpy #$00                    ; $F97D
loc_F97F:
	cmp ($1A),y                 ; $F97F
	sta $2007                   ; $F981
	rti                         ; $F984
	.byte $B6, $F9                                                ; $F985 unread
	cmp $1E                     ; $F987
	cli                         ; $F989
	sbc #$01                    ; $F98A
	sta $1E                     ; $F98C
	cmp $1F                     ; $F98E
	sbc #$00                    ; $F990
	sta $1F                     ; $F992
	bne loc_F97F                ; $F994
	rts                         ; $F996
	.byte $C0, $00, $D1, $1A, $18, $65, $0F, $91, $1C, $40, $B6, $F9, $40, $BD, $F9, $C5; $F997 unread
	.byte $1E, $58, $E9, $01, $85, $1E, $C5, $1F, $E9, $00, $85, $1F, $D0, $E4, $60; $F9A7 unread
	inc $1A                     ; $F9B6
	bcs loc_F9BC                ; $F9B8
	inc $1B                     ; $F9BA
loc_F9BC:
	rts                         ; $F9BC
	inc $1C                     ; $F9BD
	bcs loc_F9C3                ; $F9BF
	inc $1D                     ; $F9C1
loc_F9C3:
	rts                         ; $F9C3
	cpy #$00                    ; $F9C4
loc_F9C6:
	txa                         ; $F9C6
	sta ($1C),y                 ; $F9C7
	rti                         ; $F9C9
	.byte $BD, $F9                                                ; $F9CA unread
	cmp $1E                     ; $F9CC
	cli                         ; $F9CE
	sbc #$01                    ; $F9CF
	sta $1E                     ; $F9D1
	cmp $1F                     ; $F9D3
	sbc #$00                    ; $F9D5
	sta $1F                     ; $F9D7
	bne loc_F9C6                ; $F9D9
	rts                         ; $F9DB
	cmp $16                     ; $F9DC
	clc                         ; $F9DE
	adc #$01                    ; $F9DF
	sta $16                     ; $F9E1
	cmp $17                     ; $F9E3
	adc #$00                    ; $F9E5
	sta $17                     ; $F9E7
	rts                         ; $F9E9
loc_F9EA:
	rts                         ; $F9EA
	cpy #$00                    ; $F9EB

dat_F9ED:
	cmp ($16),y                 ; $F9ED
	lda #$FF                    ; $F9EF
	beq loc_F9EA                ; $F9F1
	rti                         ; $F9F3
	.byte $DC, $F9                                                ; $F9F4 unread
	cmp ($16),y                 ; $F9F6
	sta $1A                     ; $F9F8
	rti                         ; $F9FA
	.byte $DC, $F9                                                ; $F9FB unread
	cmp ($16),y                 ; $F9FD
	sta $1B                     ; $F9FF
	rti                         ; $FA01
	.byte $DC, $F9                                                ; $FA02 unread
	cmp ($16),y                 ; $FA04
	sta $1C                     ; $FA06
	rti                         ; $FA08
	.byte $DC, $F9                                                ; $FA09 unread
	cmp ($16),y                 ; $FA0B
	sta $1D                     ; $FA0D
	rti                         ; $FA0F
	.byte $DC, $F9                                                ; $FA10 unread
	cmp ($16),y                 ; $FA12
	sta $1E                     ; $FA14
	rti                         ; $FA16
	.byte $DC, $F9                                                ; $FA17 unread
	cmp ($16),y                 ; $FA19
	sta $1F                     ; $FA1B
	rti                         ; $FA1D
	.byte $DC, $F9                                                ; $FA1E unread
	rti                         ; $FA20
	.byte $73, $F9                                                ; $FA21 unread
	bit dat_F9ED                ; $FA23
	rts                         ; $FA26  ; (not seen executing)
loc_FA27:
	cmp $6F01                   ; $FA27
	ora #$08                    ; $FA2A
	sta $2018                   ; $FA2C
	rts                         ; $FA2F
loc_FA30:
	cmp $6F01                   ; $FA30
	eor #$F7                    ; $FA33
	sta $2018                   ; $FA35
	rts                         ; $FA38
	cpy #$00                    ; $FA39

dat_FA3B:
	cmp $6F02                   ; $FA3B
	sta $6F04                   ; $FA3E
	cmp ($16),y                 ; $FA41
	lda #$FF                    ; $FA43
	beq loc_FA27                ; $FA45
	lda #$FE                    ; $FA47
	beq loc_FA30                ; $FA49
	plp                         ; $FA4B
	asl $6F04                   ; $FA4C
	lda #$02                    ; $FA4F
	bcc loc_FA5D                ; $FA51
	cmp $6F00                   ; $FA53
	eor #$04                    ; $FA56
	bcs loc_FA5D                ; $FA58
	asl $6F04                   ; $FA5A
loc_FA5D:
	pla                         ; $FA5D
	asl a                       ; $FA5E
	dex                         ; $FA5F
	cmp dat_FA7F,x              ; $FA60
	sta $18                     ; $FA63
	cmp dat_FA80,x              ; $FA65
	sta $19                     ; $FA68
	tay                         ; $FA6A
	cmp ($16),y                 ; $FA6B
	plp                         ; $FA6D
	tya                         ; $FA6E
	dex                         ; $FA6F
	cpy #$00                    ; $FA70
	pla                         ; $FA72
	clc                         ; $FA73
	adc $6F04                   ; $FA74
	sta ($18),y                 ; $FA77
	txa                         ; $FA79
	iny                         ; $FA7A
	tay                         ; $FA7B
	bit dat_FA3B                ; $FA7C
dat_FA7F:
	.byte $16                                                     ; $FA7F read
dat_FA80:
	.byte $20                                                     ; $FA80 read
	.byte $17, $20                                                ; $FA81 unread
	.byte $12, $20, $13, $20, $14, $20                            ; $FA83 read
	.byte $15, $20                                                ; $FA89 unread
	cmp $4119                   ; $FA8B
	eor #$18                    ; $FA8E
	beq loc_FAAC                ; $FA90
	cmp #$01                    ; $FA92  ; (not seen executing)
	sta $4034                   ; $FA94  ; (not seen executing)
	cmp #$3F                    ; $FA97  ; (not seen executing)
	sta $2006                   ; $FA99  ; (not seen executing)
	cmp #$00                    ; $FA9C  ; (not seen executing)
	sta $2006                   ; $FA9E  ; (not seen executing)
	cmp #$03                    ; $FAA1  ; (not seen executing)
	sta $4014                   ; $FAA3  ; (not seen executing)
	cmp #$00                    ; $FAA6  ; (not seen executing)
	sta $4034                   ; $FAA8  ; (not seen executing)
	rts                         ; $FAAB  ; (not seen executing)
loc_FAAC:
	cmp #$01                    ; $FAAC
	sta $4034                   ; $FAAE
	cmp #$3F                    ; $FAB1
	sta $2006                   ; $FAB3
	cmp #$01                    ; $FAB6
	sta $2006                   ; $FAB8
	cmp #$03                    ; $FABB
	sta $4014                   ; $FABD
	cmp #$3F                    ; $FAC0
	sta $2006                   ; $FAC2
	cmp #$FF                    ; $FAC5
	sta $2006                   ; $FAC7
	cmp $03FF                   ; $FACA
	sta $2007                   ; $FACD
	cmp #$00                    ; $FAD0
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
	cmp #$00                    ; $FBB7
	sta $78                     ; $FBB9
	sta $79                     ; $FBBB
	.byte $C2, $20                                                ; $FBBD unread
	clc                         ; $FBBF
	lsr $70                     ; $FBC0
	lsr $71                     ; $FBC2
	lsr $72                     ; $FBC4
	lsr $73                     ; $FBC6
loc_FBC8:
	lsr $78                     ; $FBC8
	lsr $79                     ; $FBCA
	bne loc_FBDE                ; $FBCC
	cmp $79                     ; $FBCE
	lda $75                     ; $FBD0
	beq loc_FBD8                ; $FBD2
	bcc loc_FBEB                ; $FBD4
	bne loc_FBDE                ; $FBD6
loc_FBD8:
	cmp $78                     ; $FBD8
	lda $74                     ; $FBDA
	bcc loc_FBEB                ; $FBDC
loc_FBDE:
	cmp $78                     ; $FBDE
	sbc $74                     ; $FBE0
	sta $78                     ; $FBE2
	cmp $79                     ; $FBE4
	sbc $75                     ; $FBE6
	sta $79                     ; $FBE8
	cli                         ; $FBEA
loc_FBEB:
	lsr $70                     ; $FBEB
	lsr $71                     ; $FBED
	lsr $72                     ; $FBEF
	lsr $73                     ; $FBF1
	tax                         ; $FBF3
	bcs loc_FBC8                ; $FBF4
	rts                         ; $FBF6
	cmp #$00                    ; $FBF7
	sta $78                     ; $FBF9
	.byte $C2, $08                                                ; $FBFB unread
loc_FBFD:
	rol $70                     ; $FBFD
	bcc loc_FC04                ; $FBFF
	clc                         ; $FC01
	adc $74                     ; $FC02
loc_FC04:
	ror a                       ; $FC04
	ror $78                     ; $FC05
	tax                         ; $FC07
	bcs loc_FBFD                ; $FC08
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
	cmp #$00                    ; $FFD5
	sta $2000                   ; $FFD7
	sta $2001                   ; $FFDA
	iny                         ; $FFDD
	.byte $C2, $7F                                                ; $FFDE unread
	sta $00                     ; $FFE0
loc_FFE2:
	stx $01                     ; $FFE2
loc_FFE4:
	sta ($00),y                 ; $FFE4
	tay                         ; $FFE6
	bcs loc_FFE4                ; $FFE7
	cpx #$60                    ; $FFE9
	bcs loc_FFEF                ; $FFEB
	.byte $C2, $08                                                ; $FFED unread
loc_FFEF:
	tax                         ; $FFEF
	bpl loc_FFE2                ; $FFF0
	cmp #$09                    ; $FFF2
	sta $410B                   ; $FFF4
	bit dat_ECA0                ; $FFF7
Vectors:
	.byte $7B, $DC                                                ; $FFFA read
	.byte $D4, $FF                                                ; $FFFC unread
	.byte $92, $ED                                                ; $FFFE read

