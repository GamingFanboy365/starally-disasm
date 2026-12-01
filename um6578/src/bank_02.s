; BANK_02: ROM chunks $02, $03, $04, $05, $06, $07
.include "symbols.inc"
.include "globals.inc"
.segment "BANK_02"

; ROM chunk $02  file offset $02010-$0300F  mapped at $A000-$AFFF
; fixed bank (4K slot $A000 is never switched)
; coverage: 2675 code bytes (1963 seen executing), 77 data bytes read, 0 gfx, 1344 never touched

	lda #$00                    ; $A000
	stx $E2                     ; $A002
	tax                         ; $A004
loc_A005:
	sta $1807,x                 ; $A005
	inx                         ; $A008
	cpx #$06                    ; $A009
	bcc loc_A005                ; $A00B
	sta $186A                   ; $A00D
	ldx $E2                     ; $A010
	lda #$0B                    ; $A012
	sta SND_CHN                 ; $A014
	lda #$00                    ; $A017
	sta TRI_LINEAR              ; $A019
	lda #$0F                    ; $A01C
	sta SND_CHN                 ; $A01E
	lda #$30                    ; $A021
	sta SQ1_VOL                 ; $A023
	jsr $8CAA                   ; $A026
	sta SQ2_VOL                 ; $A029
	jsr $8CAA                   ; $A02C
	sta NOISE_VOL               ; $A02F
	jsr $8CAA                   ; $A032
	lda #$7F                    ; $A035
	jsr $8CAA                   ; $A037
	sta SQ1_SWEEP               ; $A03A
	jsr $8CAA                   ; $A03D
	sta SQ2_SWEEP               ; $A040
	rts                         ; $A043
	sta $185E                   ; $A044
	cmp #$37                    ; $A047
	bcc loc_A04E                ; $A049
	jmp $8566                   ; $A04B  ; (not seen executing)
loc_A04E:
	cmp #$28                    ; $A04E
	bcc loc_A055                ; $A050
	jsr $8000                   ; $A052
loc_A055:
	jmp $8058                   ; $A055
	stx $E4                     ; $A058
	sty $E5                     ; $A05A
	lda $185E                   ; $A05C
	asl a                       ; $A05F
	tay                         ; $A060
	lda $9028,y                 ; $A061
	sta $E8                     ; $A064
	iny                         ; $A066
	lda $9028,y                 ; $A067
	sta $E9                     ; $A06A
	ldy #$00                    ; $A06C
	lda ($E8),y                 ; $A06E
	sta $EA                     ; $A070
	iny                         ; $A072
	lda ($E8),y                 ; $A073
	tax                         ; $A075
	lda $185E                   ; $A076
	cmp $1807,x                 ; $A079
	bcs loc_A083                ; $A07C
	iny                         ; $A07E
	iny                         ; $A07F
	jmp $80E9                   ; $A080
loc_A083:
	iny                         ; $A083
	lda ($E8),y                 ; $A084
	sta $1825,x                 ; $A086
	sta $E6                     ; $A089
	iny                         ; $A08B
	lda ($E8),y                 ; $A08C
	sta $182B,x                 ; $A08E
	sta $E7                     ; $A091
	lda #$00                    ; $A093
	sta $1819,x                 ; $A095
	lda #$01                    ; $A098
	sta $1801,x                 ; $A09A
	cpx #$03                    ; $A09D
	beq loc_A0CD                ; $A09F
	lda #$F8                    ; $A0A1
	sta $1855,x                 ; $A0A3
	cpx #$05                    ; $A0A6
	beq loc_A0CD                ; $A0A8
	lda #$00                    ; $A0AA
	sta $1872,x                 ; $A0AC
	sta $186D,x                 ; $A0AF
	sta $1886,x                 ; $A0B2
	cpx #$04                    ; $A0B5
	beq loc_A0CD                ; $A0B7
	sta $188E,x                 ; $A0B9
	cpx #$02                    ; $A0BC
	beq loc_A0CD                ; $A0BE
	sta $18B9,x                 ; $A0C0
	lda #$01                    ; $A0C3
	sta $18AD,x                 ; $A0C5
	lda #$80                    ; $A0C8
	sta $18BB,x                 ; $A0CA
loc_A0CD:
	sty $E2                     ; $A0CD
	ldy #$00                    ; $A0CF
	lda ($E6),y                 ; $A0D1
	iny                         ; $A0D3
	cmp #$10                    ; $A0D4
	bcc loc_A0DD                ; $A0D6
	cpx #$04                    ; $A0D8
	beq loc_A0DD                ; $A0DA
	dey                         ; $A0DC
loc_A0DD:
	tya                         ; $A0DD
	sta $1813,x                 ; $A0DE
	ldy $E2                     ; $A0E1
	lda $185E                   ; $A0E3
	sta $1807,x                 ; $A0E6
	dec $EA                     ; $A0E9
	bmi loc_A0F0                ; $A0EB
	jmp $8072                   ; $A0ED
loc_A0F0:
	ldx $E4                     ; $A0F0
	ldy $E5                     ; $A0F2
	rts                         ; $A0F4
	.byte $8D, $5D, $18, $C9, $00, $F0, $03, $4C, $12, $80, $AD, $0B, $18, $D0, $0C, $AD; $A0F5 unread
	.byte $07, $18, $F0, $07, $A2, $00, $A0, $00, $20, $1B, $81, $60; $A105 unread
loc_A111:
	lda #$30                    ; $A111
	sta SQ1_VOL,x               ; $A113
	jsr $8CAA                   ; $A116
	bne loc_A12D                ; $A119
	lda $1813,x                 ; $A11B
	and #$41                    ; $A11E
	ora $1869                   ; $A120
	bne loc_A111                ; $A123
	lda $185B,x                 ; $A125
	jsr $8285                   ; $A128
	ldx #$00                    ; $A12B
loc_A12D:
	lda $18A9,x                 ; $A12D
	sta SQ1_LO,y                ; $A130
	jsr $8CAA                   ; $A133
	lda $1855,x                 ; $A136
	ora #$08                    ; $A139
	sta SQ1_HI,y                ; $A13B
	jmp $8CAA                   ; $A13E
	.byte $AD, $6A, $18, $F0, $11, $EE, $70, $18, $AD, $70, $18, $CD, $6A, $18, $D0, $06; $A141 unread
	.byte $A9, $00, $8D, $70, $18, $60, $AD, $00, $18, $CD, $69, $18, $F0, $03, $20, $F5; $A151 unread
	.byte $80                                                     ; $A161 unread
	ldx #$00                    ; $A162
	ldy #$00                    ; $A164
	stx $1858                   ; $A166
	sty $185D                   ; $A169
	lda $1807,x                 ; $A16C
	beq loc_A174                ; $A16F
	jsr $8181                   ; $A171
loc_A174:
	inx                         ; $A174
	cpx #$06                    ; $A175
	beq loc_A180                ; $A177
	lda $8D23,x                 ; $A179
	tay                         ; $A17C
	jmp $8166                   ; $A17D
loc_A180:
	rts                         ; $A180
	jsr $8D08                   ; $A181
	lda $1869                   ; $A184
	beq loc_A190                ; $A187
	lda $1807,x                 ; $A189  ; (not seen executing)
	cmp #$27                    ; $A18C  ; (not seen executing)
	bne loc_A180                ; $A18E  ; (not seen executing)
loc_A190:
	dec $1801,x                 ; $A190
	bne loc_A1A7                ; $A193
	ldy #$00                    ; $A195
	lda $1825,x                 ; $A197
	sta $E0                     ; $A19A
	lda $182B,x                 ; $A19C
	sta $E1                     ; $A19F
	lda $1813,x                 ; $A1A1
	jmp $84A5                   ; $A1A4
loc_A1A7:
	cpx #$02                    ; $A1A7
	beq loc_A21C                ; $A1A9
	bcs loc_A180                ; $A1AB
	lda $1813,x                 ; $A1AD
	and #$41                    ; $A1B0
	bne loc_A180                ; $A1B2
	lda $18BB,x                 ; $A1B4
	bmi loc_A1DD                ; $A1B7
	lda $180D,x                 ; $A1B9  ; (not seen executing)
	sta $E2                     ; $A1BC  ; (not seen executing)
	lda $18BB,x                 ; $A1BE  ; (not seen executing)
	and #$10                    ; $A1C1  ; (not seen executing)
	beq loc_A1CA                ; $A1C3  ; (not seen executing)
	lda $E2                     ; $A1C5  ; (not seen executing)
	asl a                       ; $A1C7  ; (not seen executing)
	sta $E2                     ; $A1C8  ; (not seen executing)
loc_A1CA:
	lda $1801,x                 ; $A1CA  ; (not seen executing)
loc_A1CD:
	sec                         ; $A1CD  ; (not seen executing)
	sbc $E2                     ; $A1CE  ; (not seen executing)
	beq loc_A20C                ; $A1D0  ; (not seen executing)
	bcs loc_A1CD                ; $A1D2  ; (not seen executing)
	lda $1813,x                 ; $A1D4  ; (not seen executing)
	and #$06                    ; $A1D7  ; (not seen executing)
	cmp #$06                    ; $A1D9  ; (not seen executing)
	beq loc_A1EC                ; $A1DB  ; (not seen executing)
loc_A1DD:
	lda $1872,x                 ; $A1DD
	and #$10                    ; $A1E0
	beq loc_A1EC                ; $A1E2
	dec $18AD,x                 ; $A1E4  ; (not seen executing)
	bne loc_A1EC                ; $A1E7  ; (not seen executing)
	inc $18AD,x                 ; $A1E9  ; (not seen executing)
loc_A1EC:
	dec $1899,x                 ; $A1EC
	bne loc_A20B                ; $A1EF
	inc $1899,x                 ; $A1F1
	jsr $830F                   ; $A1F4
	lda $1813,x                 ; $A1F7
	and #$06                    ; $A1FA
	tay                         ; $A1FC
	lda $8D29,y                 ; $A1FD
	sta $E2                     ; $A200
	iny                         ; $A202
	lda $8D29,y                 ; $A203
	sta $E3                     ; $A206
	jmp ($00E2)                 ; $A208
loc_A20B:
	rts                         ; $A20B  ; (not seen executing)
loc_A20C:
	lda $1891,x                 ; $A20C  ; (not seen executing)
	sta $EC                     ; $A20F  ; (not seen executing)
	lda $1894,x                 ; $A211  ; (not seen executing)
	sta $ED                     ; $A214  ; (not seen executing)
	jsr $8831                   ; $A216  ; (not seen executing)
	jmp $81D4                   ; $A219  ; (not seen executing)
loc_A21C:
	inc $1864                   ; $A21C
	lda $1864                   ; $A21F
	and #$40                    ; $A222
	bne loc_A247                ; $A224
	lda $1864                   ; $A226
	and #$0F                    ; $A229
	bne loc_A247                ; $A22B
	lda $1861,x                 ; $A22D
	beq loc_A247                ; $A230
	cmp #$80                    ; $A232
	bcs loc_A247                ; $A234
	lda $1889                   ; $A236
	sec                         ; $A239
	sbc #$40                    ; $A23A
	bcc loc_A247                ; $A23C
	sta $1889                   ; $A23E  ; (not seen executing)
	sta TRI_LINEAR              ; $A241  ; (not seen executing)
	jsr $8CAA                   ; $A244  ; (not seen executing)
loc_A247:
	rts                         ; $A247
	lda $1897,x                 ; $A248
	asl a                       ; $A24B
	tay                         ; $A24C
	lda $8DA1,y                 ; $A24D
	sta $E2                     ; $A250
	iny                         ; $A252
	lda $8DA1,y                 ; $A253
	sta $E3                     ; $A256
	lda $189B,x                 ; $A258
	tay                         ; $A25B
	lda ($E2),y                 ; $A25C
	cmp #$FB                    ; $A25E
	bcs loc_A2BD                ; $A260
	cmp #$10                    ; $A262
	bcc loc_A26D                ; $A264
	lsr a                       ; $A266
	lsr a                       ; $A267
	lsr a                       ; $A268
	lsr a                       ; $A269
	sta $1899,x                 ; $A26A
loc_A26D:
	inc $189B,x                 ; $A26D
	lda ($E2),y                 ; $A270
	and #$0F                    ; $A272
	beq loc_A282                ; $A274
	sec                         ; $A276
	sbc $18BF,x                 ; $A277
	bcc loc_A280                ; $A27A
	beq loc_A280                ; $A27C
	bne loc_A282                ; $A27E
loc_A280:
	lda #$01                    ; $A280  ; (not seen executing)
loc_A282:
	sta $185B,x                 ; $A282
	ora $185B,x                 ; $A285
	beq loc_A292                ; $A288
	sec                         ; $A28A
	sbc $186D,x                 ; $A28B
	bcc loc_A2AF                ; $A28E
	beq loc_A2AF                ; $A290
loc_A292:
	sta $E2                     ; $A292
	lda $1872,x                 ; $A294
	and #$20                    ; $A297
	bne loc_A2B3                ; $A299
	lda $E2                     ; $A29B
	ora $1867,x                 ; $A29D
	jsr $891F                   ; $A2A0
	bcs loc_A2AB                ; $A2A3
	sta SQ1_VOL,x               ; $A2A5
	jsr $8CAA                   ; $A2A8
loc_A2AB:
	ldx $1858                   ; $A2AB
	rts                         ; $A2AE
loc_A2AF:
	lda #$01                    ; $A2AF  ; (not seen executing)
	bne loc_A292                ; $A2B1  ; (not seen executing)
loc_A2B3:
	lda $18B9,x                 ; $A2B3  ; (not seen executing)
	and #$F0                    ; $A2B6  ; (not seen executing)
	ora $E2                     ; $A2B8  ; (not seen executing)
	jmp $82A0                   ; $A2BA  ; (not seen executing)
loc_A2BD:
	cmp #$FE                    ; $A2BD
	beq loc_A2CF                ; $A2BF
	bcs loc_A342                ; $A2C1
	inc $189B,x                 ; $A2C3  ; (not seen executing)
	lda $189B,x                 ; $A2C6  ; (not seen executing)
	sta $189F,x                 ; $A2C9  ; (not seen executing)
	jmp $8258                   ; $A2CC  ; (not seen executing)
loc_A2CF:
	iny                         ; $A2CF  ; (not seen executing)
	inc $189D,x                 ; $A2D0  ; (not seen executing)
	lda ($E2),y                 ; $A2D3  ; (not seen executing)
	cmp $189D,x                 ; $A2D5  ; (not seen executing)
	bne loc_A2EB                ; $A2D8  ; (not seen executing)
	lda #$00                    ; $A2DA  ; (not seen executing)
	sta $189D,x                 ; $A2DC  ; (not seen executing)
	sta $189F,x                 ; $A2DF  ; (not seen executing)
	inc $189B,x                 ; $A2E2  ; (not seen executing)
	inc $189B,x                 ; $A2E5  ; (not seen executing)
	jmp $8258                   ; $A2E8  ; (not seen executing)
loc_A2EB:
	lda $189F,x                 ; $A2EB  ; (not seen executing)
	sta $189B,x                 ; $A2EE  ; (not seen executing)
	jmp $8258                   ; $A2F1  ; (not seen executing)
	.byte $DE, $9B, $18, $30, $49, $DE, $5B, $18, $30, $06, $BD, $5B, $18, $4C, $82, $82; $A2F4 unread
	.byte $FE, $5B, $18, $60                                      ; $A304 unread
	lda $1813,x                 ; $A308
	and #$02                    ; $A30B
	bne loc_A359                ; $A30D
	lda $1813,x                 ; $A30F
	and #$06                    ; $A312
	cmp #$06                    ; $A314
	beq loc_A34C                ; $A316
	lda $1801,x                 ; $A318
	cmp $18A1,x                 ; $A31B
	bcs loc_A34C                ; $A31E
	lda $1813,x                 ; $A320
	ora #$06                    ; $A323
	sta $1813,x                 ; $A325
	lda $18B9,x                 ; $A328
	and #$0C                    ; $A32B
	bne loc_A34D                ; $A32D
	jmp $8332                   ; $A32F
	lda $18B9,x                 ; $A332
	and #$02                    ; $A335
	beq loc_A341                ; $A337
	lda $1872,x                 ; $A339  ; (not seen executing)
	ora #$20                    ; $A33C  ; (not seen executing)
	sta $1872,x                 ; $A33E  ; (not seen executing)
loc_A341:
	rts                         ; $A341
loc_A342:
	lda $1813,x                 ; $A342
	ora #$04                    ; $A345
	and #$FD                    ; $A347
	sta $1813,x                 ; $A349
loc_A34C:
	rts                         ; $A34C
loc_A34D:
	lsr a                       ; $A34D  ; (not seen executing)
	lsr a                       ; $A34E  ; (not seen executing)
	sta $E2                     ; $A34F  ; (not seen executing)
	jsr $8332                   ; $A351  ; (not seen executing)
	lda $E2                     ; $A354  ; (not seen executing)
	jmp $8282                   ; $A356  ; (not seen executing)
loc_A359:
	lda $18BB,x                 ; $A359
	bmi loc_A388                ; $A35C
	sty $E2                     ; $A35E  ; (not seen executing)
	lda $18BB,x                 ; $A360  ; (not seen executing)
	and #$0F                    ; $A363  ; (not seen executing)
	sta $E4                     ; $A365  ; (not seen executing)
	lda $18BD,x                 ; $A367  ; (not seen executing)
	sec                         ; $A36A  ; (not seen executing)
	sbc #$01                    ; $A36B  ; (not seen executing)
	and #$03                    ; $A36D  ; (not seen executing)
	sec                         ; $A36F  ; (not seen executing)
	sbc $E4                     ; $A370  ; (not seen executing)
	and #$03                    ; $A372  ; (not seen executing)
	cpx #$01                    ; $A374  ; (not seen executing)
	bne loc_A37A                ; $A376  ; (not seen executing)
	ora #$04                    ; $A378  ; (not seen executing)
loc_A37A:
	tay                         ; $A37A  ; (not seen executing)
	lda $18C1,y                 ; $A37B  ; (not seen executing)
	sta $EC                     ; $A37E  ; (not seen executing)
	lda $18C9,y                 ; $A380  ; (not seen executing)
	sta $ED                     ; $A383  ; (not seen executing)
	jsr $8804                   ; $A385  ; (not seen executing)
loc_A388:
	lda $18B9,x                 ; $A388
	and #$0C                    ; $A38B
	bne loc_A34C                ; $A38D
	lda $1897,x                 ; $A38F
	bmi loc_A3B9                ; $A392
	lda $189B,x                 ; $A394
	bmi loc_A3B9                ; $A397
	dec $18A7,x                 ; $A399
	beq loc_A3A1                ; $A39C
	jmp $8248                   ; $A39E  ; (not seen executing)
loc_A3A1:
	inc $18BF,x                 ; $A3A1
	lda $18BF,x                 ; $A3A4
	cmp #$10                    ; $A3A7
	bcc loc_A3B0                ; $A3A9
	lda #$0F                    ; $A3AB  ; (not seen executing)
	sta $18BF,x                 ; $A3AD  ; (not seen executing)
loc_A3B0:
	lda $18A5,x                 ; $A3B0
	sta $18A7,x                 ; $A3B3
	jmp $8248                   ; $A3B6
loc_A3B9:
	dec $18A7,x                 ; $A3B9  ; (not seen executing)
	bne loc_A34C                ; $A3BC  ; (not seen executing)
	lda $18A5,x                 ; $A3BE  ; (not seen executing)
	sta $18A7,x                 ; $A3C1  ; (not seen executing)
	dec $185B,x                 ; $A3C4  ; (not seen executing)
	bmi loc_A3D2                ; $A3C7  ; (not seen executing)
	lda #$01                    ; $A3C9  ; (not seen executing)
	cmp $185B,x                 ; $A3CB  ; (not seen executing)
	beq loc_A3D2                ; $A3CE  ; (not seen executing)
	bcs loc_A3D8                ; $A3D0  ; (not seen executing)
loc_A3D2:
	lda $185B,x                 ; $A3D2  ; (not seen executing)
	jmp $8285                   ; $A3D5  ; (not seen executing)
loc_A3D8:
	inc $185B,x                 ; $A3D8  ; (not seen executing)
	rts                         ; $A3DB  ; (not seen executing)
	.byte $BD, $B1, $18, $0A, $A8, $B9, $A1, $8D, $85, $E2, $C8, $B9, $A1, $8D, $85, $E3; $A3DC unread
	.byte $BD, $B3, $18, $A8, $B1, $E2, $C9, $FB, $B0, $72, $C9, $10, $90, $07, $4A, $4A; $A3EC unread
	.byte $4A, $4A, $9D, $AD, $18, $FE, $B3, $18, $B1, $E2, $29, $0F, $85, $E2, $C9, $08; $A3FC unread
	.byte $B0, $07, $20, $23, $84, $20, $38, $84, $60, $A9, $10, $38, $E5, $E2, $85, $E2; $A40C unread
	.byte $20, $23, $84, $20, $4E, $84, $60, $BD, $AF, $18, $AA, $A5, $E2, $CA, $F0, $06; $A41C unread
	.byte $18, $65, $E2, $4C, $29, $84, $AE, $58, $18, $85, $E2, $60, $18, $7D, $91, $18; $A42C unread
	.byte $85, $EC, $90, $08, $BD, $94, $18, $85, $ED, $E6, $ED, $60, $BD, $94, $18, $85; $A43C unread
	.byte $ED, $60, $BD, $91, $18, $38, $E5, $E2, $B0, $0A, $85, $EC, $BD, $94, $18, $85; $A44C unread
	.byte $ED, $C6, $ED, $60, $85, $EC, $BD, $94, $18, $85, $ED, $60, $C9, $FE, $F0, $0E; $A45C unread
	.byte $B0, $31, $FE, $B3, $18, $BD, $B3, $18, $9D, $B5, $18, $4C, $DC, $83, $C8, $FE; $A46C unread
	.byte $B7, $18, $B1, $E2, $DD, $B7, $18, $D0, $11, $A9, $00, $9D, $B7, $18, $9D, $B5; $A47C unread
	.byte $18, $FE, $B3, $18, $FE, $B3, $18, $4C, $DC, $83, $BD, $B5, $18, $9D, $B3, $18; $A48C unread
	.byte $4C, $DC, $83, $A9, $FF, $9D, $AD, $18, $60             ; $A49C unread
	lsr a                       ; $A4A5
	bcc loc_A4AB                ; $A4A6
	jmp $8597                   ; $A4A8
loc_A4AB:
	lda $1858                   ; $A4AB
	cmp #$03                    ; $A4AE
	beq loc_A4D8                ; $A4B0
	lda ($E0),y                 ; $A4B2
	and #$F0                    ; $A4B4
	cmp #$C0                    ; $A4B6
	bcs loc_A4BD                ; $A4B8
	jmp $872B                   ; $A4BA
loc_A4BD:
	and #$30                    ; $A4BD
	lsr a                       ; $A4BF
	lsr a                       ; $A4C0
	lsr a                       ; $A4C1
	tax                         ; $A4C2
	lda $8D3D,x                 ; $A4C3
	sta $E2                     ; $A4C6
	inx                         ; $A4C8
	lda $8D3D,x                 ; $A4C9
	sta $E3                     ; $A4CC
	ldx $1858                   ; $A4CE
	lda ($E0),y                 ; $A4D1
	and #$0F                    ; $A4D3
	jmp ($00E2)                 ; $A4D5
loc_A4D8:
	lda ($E0),y                 ; $A4D8  ; (not seen executing)
	and #$F0                    ; $A4DA  ; (not seen executing)
	cmp #$F0                    ; $A4DC  ; (not seen executing)
	bne loc_A4EE                ; $A4DE  ; (not seen executing)
	lda ($E0),y                 ; $A4E0  ; (not seen executing)
	and #$0F                    ; $A4E2  ; (not seen executing)
	cmp #$0B                    ; $A4E4  ; (not seen executing)
	bcs loc_A4EB                ; $A4E6  ; (not seen executing)
	jmp $88A3                   ; $A4E8  ; (not seen executing)
loc_A4EB:
	jmp $8B93                   ; $A4EB  ; (not seen executing)
loc_A4EE:
	cmp #$E0                    ; $A4EE  ; (not seen executing)
	beq loc_A534                ; $A4F0  ; (not seen executing)
	cmp #$D0                    ; $A4F2  ; (not seen executing)
	beq loc_A4F9                ; $A4F4  ; (not seen executing)
	jmp $88A3                   ; $A4F6  ; (not seen executing)
loc_A4F9:
	lda ($E0),y                 ; $A4F9  ; (not seen executing)
	and #$0F                    ; $A4FB  ; (not seen executing)
	sta $180D,x                 ; $A4FD  ; (not seen executing)
	lda $1813,x                 ; $A500  ; (not seen executing)
	and #$7F                    ; $A503  ; (not seen executing)
	sta $1813,x                 ; $A505  ; (not seen executing)
	iny                         ; $A508  ; (not seen executing)
	jmp $84D8                   ; $A509  ; (not seen executing)
	.byte $B1, $E0, $4A, $4A, $4A, $4A, $C9, $0F, $D0, $06, $A9, $0F, $8D, $15, $40, $60; $A50C unread
	.byte $C9, $0C, $D0, $01, $60, $AA, $AD, $16, $18, $30, $38, $BD, $17, $8D, $AE, $58; $A51C unread
	.byte $18, $C9, $37, $B0, $35, $4C, $F6, $8C                  ; $A52C unread
loc_A534:
	lda $1813,x                 ; $A534  ; (not seen executing)
	ora #$80                    ; $A537  ; (not seen executing)
	sta $1813,x                 ; $A539  ; (not seen executing)
	lda ($E0),y                 ; $A53C  ; (not seen executing)
	and #$0F                    ; $A53E  ; (not seen executing)
	cmp #$04                    ; $A540  ; (not seen executing)
	bne loc_A54D                ; $A542  ; (not seen executing)
	lda #$03                    ; $A544  ; (not seen executing)
	sta $1884                   ; $A546  ; (not seen executing)
loc_A549:
	iny                         ; $A549  ; (not seen executing)
	jmp $84D8                   ; $A54A  ; (not seen executing)
loc_A54D:
	cmp #$03                    ; $A54D  ; (not seen executing)
	bne loc_A556                ; $A54F  ; (not seen executing)
	lda #$0F                    ; $A551  ; (not seen executing)
	sta $1884                   ; $A553  ; (not seen executing)
loc_A556:
	bne loc_A549                ; $A556  ; (not seen executing)
	lda #$1B                    ; $A558  ; (not seen executing)
	sta $1884                   ; $A55A  ; (not seen executing)
	bne loc_A549                ; $A55D  ; (not seen executing)
	txa                         ; $A55F  ; (not seen executing)
	clc                         ; $A560  ; (not seen executing)
	adc $1884                   ; $A561  ; (not seen executing)
	bne loc_A56F                ; $A564  ; (not seen executing)
	sec                         ; $A566  ; (not seen executing)
	sbc #$35                    ; $A567  ; (not seen executing)
	sta $185E                   ; $A569  ; (not seen executing)
	lda $185E                   ; $A56C  ; (not seen executing)
loc_A56F:
	asl a                       ; $A56F  ; (not seen executing)
	asl a                       ; $A570  ; (not seen executing)
	tax                         ; $A571  ; (not seen executing)
	lda #$0F                    ; $A572  ; (not seen executing)
	sta SND_CHN                 ; $A574  ; (not seen executing)
	lda $8F6B,x                 ; $A577  ; (not seen executing)
	sta DMC_FREQ                ; $A57A  ; (not seen executing)
	lda $8F6C,x                 ; $A57D  ; (not seen executing)
	sta DMC_RAW                 ; $A580  ; (not seen executing)
	lda $8F6D,x                 ; $A583  ; (not seen executing)
	sta DMC_START               ; $A586  ; (not seen executing)
	lda $8F6E,x                 ; $A589  ; (not seen executing)
	sta DMC_LEN                 ; $A58C  ; (not seen executing)
	lda #$1F                    ; $A58F  ; (not seen executing)
	sta SND_CHN                 ; $A591  ; (not seen executing)
	ldx #$03                    ; $A594  ; (not seen executing)
	rts                         ; $A596  ; (not seen executing)
	lda ($E0),y                 ; $A597
	cmp #$E6                    ; $A599
	bcs loc_A5A0                ; $A59B
	jmp $85B5                   ; $A59D
loc_A5A0:
	cmp #$F0                    ; $A5A0
	bcc loc_A5B1                ; $A5A2
	and #$0F                    ; $A5A4
	cmp #$0B                    ; $A5A6
	bcc loc_A5AD                ; $A5A8
	jmp $8B93                   ; $A5AA
loc_A5AD:
	lda ($E0),y                 ; $A5AD
	bne loc_A5B5                ; $A5AF
loc_A5B1:
	cpx #$05                    ; $A5B1
	beq loc_A5B5                ; $A5B3
loc_A5B5:
	and #$F0                    ; $A5B5
	cmp #$00                    ; $A5B7
	bne loc_A62E                ; $A5B9
	lda ($E0),y                 ; $A5BB
	and #$0F                    ; $A5BD
	bne loc_A5C4                ; $A5BF
	jmp $862E                   ; $A5C1
loc_A5C4:
	sta $180D,x                 ; $A5C4
	lda $1813,x                 ; $A5C7
	and #$F9                    ; $A5CA
	sta $1813,x                 ; $A5CC
	iny                         ; $A5CF
	lda ($E0),y                 ; $A5D0
	cpx #$02                    ; $A5D2
	beq loc_A61C                ; $A5D4
	cpx #$05                    ; $A5D6
	bne loc_A5E2                ; $A5D8
	lda #$30                    ; $A5DA
	sta $1867,x                 ; $A5DC
	jmp $8626                   ; $A5DF
loc_A5E2:
	sta $1867,x                 ; $A5E2
	iny                         ; $A5E5
	lda ($E0),y                 ; $A5E6
	cmp #$88                    ; $A5E8
	beq loc_A60F                ; $A5EA
	lda $1813,x                 ; $A5EC
	ora #$80                    ; $A5EF
	sta $1813,x                 ; $A5F1
	lda ($E0),y                 ; $A5F4
	cpx #$04                    ; $A5F6
	bne loc_A5FD                ; $A5F8
	sta $187A                   ; $A5FA
loc_A5FD:
	jsr $891F                   ; $A5FD
loc_A600:
	bcs loc_A608                ; $A600
	sta SQ1_SWEEP,x             ; $A602
	jsr $8CAA                   ; $A605
loc_A608:
	ldx $1858                   ; $A608
	iny                         ; $A60B
loc_A60C:
	jmp $8597                   ; $A60C
loc_A60F:
	lda $1813,x                 ; $A60F
	and #$7F                    ; $A612
	sta $1813,x                 ; $A614
	lda #$7F                    ; $A617
	jmp $85F6                   ; $A619
loc_A61C:
	sta TRI_LINEAR              ; $A61C  ; (not seen executing)
	jsr $8CAA                   ; $A61F  ; (not seen executing)
	iny                         ; $A622  ; (not seen executing)
	jmp $8597                   ; $A623  ; (not seen executing)
	cmp #$00                    ; $A626
	bne loc_A60C                ; $A628
	iny                         ; $A62A  ; (not seen executing)
	jmp $8597                   ; $A62B  ; (not seen executing)
loc_A62E:
	cpx #$05                    ; $A62E
	bne loc_A639                ; $A630
	lda ($E0),y                 ; $A632
	cmp #$10                    ; $A634
	bne loc_A639                ; $A636
	iny                         ; $A638  ; (not seen executing)
loc_A639:
	lda $180D,x                 ; $A639
	sta $1801,x                 ; $A63C
	lda ($E0),y                 ; $A63F
	cpx #$02                    ; $A641
	beq loc_A668                ; $A643
	lsr a                       ; $A645
	lsr a                       ; $A646
	lsr a                       ; $A647
	lsr a                       ; $A648
	sta $1861,x                 ; $A649
	cpx #$05                    ; $A64C
	beq loc_A65A                ; $A64E
	lda $1867,x                 ; $A650
	and #$10                    ; $A653
	beq loc_A684                ; $A655
	lda $1861,x                 ; $A657
loc_A65A:
	ora $1867,x                 ; $A65A
	jsr $891F                   ; $A65D
	bcs loc_A668                ; $A660
	sta SQ1_VOL,x               ; $A662
	jsr $8CAA                   ; $A665
loc_A668:
	ldx $1858                   ; $A668
	lda ($E0),y                 ; $A66B
	and #$0F                    ; $A66D
	cpx #$05                    ; $A66F
	beq loc_A67C                ; $A671
	sta $ED                     ; $A673
	lda ($E0),y                 ; $A675
	beq loc_A67C                ; $A677
	iny                         ; $A679
	lda ($E0),y                 ; $A67A
loc_A67C:
	sta $EC                     ; $A67C
	jsr $87D3                   ; $A67E
	jmp $8C8D                   ; $A681
loc_A684:
	lda $1867,x                 ; $A684  ; (not seen executing)
	jmp $865D                   ; $A687  ; (not seen executing)
	lda ($E0),y                 ; $A68A
	and #$0F                    ; $A68C
	tax                         ; $A68E
	inx                         ; $A68F
	lda #$00                    ; $A690
	sta $1864                   ; $A692
	lda $1863                   ; $A695
	sta $E2                     ; $A698
	beq loc_A6B3                ; $A69A
	cmp #$80                    ; $A69C
	bcs loc_A6CA                ; $A69E
	inc $E2                     ; $A6A0
	lda $E2                     ; $A6A2
	dex                         ; $A6A4
	beq loc_A6AF                ; $A6A5
	clc                         ; $A6A7
	adc $E2                     ; $A6A8
	bcs loc_A6B3                ; $A6AA
	jmp $86A4                   ; $A6AC
loc_A6AF:
	cmp #$80                    ; $A6AF
	bcc loc_A6B5                ; $A6B1
loc_A6B3:
	lda #$90                    ; $A6B3  ; (not seen executing)
loc_A6B5:
	sta TRI_LINEAR              ; $A6B5
	jsr $8CAA                   ; $A6B8
	sta $1889                   ; $A6BB
	ldx $1858                   ; $A6BE
	lda $1872,x                 ; $A6C1
	bpl loc_A6C7                ; $A6C4
	rts                         ; $A6C6  ; (not seen executing)
loc_A6C7:
	jmp $8768                   ; $A6C7
loc_A6CA:
	sec                         ; $A6CA  ; (not seen executing)
	sbc #$80                    ; $A6CB  ; (not seen executing)
	jmp $86B5                   ; $A6CD  ; (not seen executing)
loc_A6D0:
	lda #$01                    ; $A6D0  ; (not seen executing)
	sta $1899,x                 ; $A6D2  ; (not seen executing)
	lda $1861,x                 ; $A6D5  ; (not seen executing)
	jsr $8282                   ; $A6D8  ; (not seen executing)
	lda $1897,x                 ; $A6DB  ; (not seen executing)
	and #$0F                    ; $A6DE  ; (not seen executing)
	sta $189B,x                 ; $A6E0  ; (not seen executing)
	lda $1813,x                 ; $A6E3  ; (not seen executing)
	and #$BB                    ; $A6E6  ; (not seen executing)
	ora #$02                    ; $A6E8  ; (not seen executing)
	sta $1813,x                 ; $A6EA  ; (not seen executing)
	lda $1872,x                 ; $A6ED  ; (not seen executing)
	and #$DF                    ; $A6F0  ; (not seen executing)
	sta $1872,x                 ; $A6F2  ; (not seen executing)
	jmp $8768                   ; $A6F5  ; (not seen executing)
	lda $1872,x                 ; $A6F8
	and #$DF                    ; $A6FB
	sta $1872,x                 ; $A6FD
	lda $18B9,x                 ; $A700
	lsr a                       ; $A703
	bcc loc_A70E                ; $A704
	lda $1872,x                 ; $A706  ; (not seen executing)
	ora #$20                    ; $A709  ; (not seen executing)
	sta $1872,x                 ; $A70B  ; (not seen executing)
loc_A70E:
	rts                         ; $A70E
loc_A70F:
	and #$7F                    ; $A70F  ; (not seen executing)
	sta $E4                     ; $A711  ; (not seen executing)
	txa                         ; $A713  ; (not seen executing)
	sec                         ; $A714  ; (not seen executing)
	sbc $E4                     ; $A715  ; (not seen executing)
	bcs loc_A781                ; $A717  ; (not seen executing)
	sec                         ; $A719  ; (not seen executing)
	sbc #$E8                    ; $A71A  ; (not seen executing)
	tax                         ; $A71C  ; (not seen executing)
	lda $8D45,x                 ; $A71D  ; (not seen executing)
	sta $EC                     ; $A720  ; (not seen executing)
	inx                         ; $A722  ; (not seen executing)
	lda $8D45,x                 ; $A723  ; (not seen executing)
	sta $ED                     ; $A726  ; (not seen executing)
	jmp $878D                   ; $A728  ; (not seen executing)
	jsr $88A3                   ; $A72B
	cpx #$02                    ; $A72E
	bne loc_A735                ; $A730
	jmp $868A                   ; $A732
loc_A735:
	jsr $86F8                   ; $A735
	lda $1897,x                 ; $A738
	bmi loc_A6D0                ; $A73B
	lda #$00                    ; $A73D
	sta $18BF,x                 ; $A73F
	sta $189B,x                 ; $A742
	sta $189F,x                 ; $A745
	sta $189D,x                 ; $A748
	sta $1899,x                 ; $A74B
	inc $1899,x                 ; $A74E
	sty $E4                     ; $A751
	jsr $8248                   ; $A753
	ldy $E4                     ; $A756
	lda $1813,x                 ; $A758
	and #$B9                    ; $A75B
	sta $1813,x                 ; $A75D
	lda $1872,x                 ; $A760
	and #$DF                    ; $A763
	sta $1872,x                 ; $A765
	lda ($E0),y                 ; $A768
	and #$F0                    ; $A76A
	lsr a                       ; $A76C
	lsr a                       ; $A76D
	lsr a                       ; $A76E
	tax                         ; $A76F
	tya                         ; $A770
	pha                         ; $A771
	ldy $1858                   ; $A772
	lda $188E,y                 ; $A775
	beq loc_A782                ; $A778
	bmi loc_A70F                ; $A77A
	txa                         ; $A77C
	clc                         ; $A77D
	adc $188E,y                 ; $A77E
loc_A781:
	tax                         ; $A781
loc_A782:
	lda $8D5D,x                 ; $A782
	sta $EC                     ; $A785
	inx                         ; $A787
	lda $8D5D,x                 ; $A788
	sta $ED                     ; $A78B
	pla                         ; $A78D
	tay                         ; $A78E
	ldx $1858                   ; $A78F
	lda $188B,x                 ; $A792
	tax                         ; $A795
loc_A796:
	cpx #$05                    ; $A796
	beq loc_A7A1                ; $A798
	lsr $ED                     ; $A79A
	ror $EC                     ; $A79C
	inx                         ; $A79E
	bne loc_A796                ; $A79F
loc_A7A1:
	ldx $1858                   ; $A7A1
	lda $EC                     ; $A7A4
	sta $1891,x                 ; $A7A6
	lda $ED                     ; $A7A9
	sta $1894,x                 ; $A7AB
	cpx #$02                    ; $A7AE
	beq loc_A7CD                ; $A7B0
	lda $18BB,x                 ; $A7B2
	bmi loc_A7BA                ; $A7B5
	jsr $8831                   ; $A7B7  ; (not seen executing)
loc_A7BA:
	lda $1872,x                 ; $A7BA
	and #$10                    ; $A7BD
	beq loc_A7CD                ; $A7BF
	lda $18AB,x                 ; $A7C1  ; (not seen executing)
	bne loc_A7CD                ; $A7C4  ; (not seen executing)
	tya                         ; $A7C6  ; (not seen executing)
	pha                         ; $A7C7  ; (not seen executing)
	jsr $83DC                   ; $A7C8  ; (not seen executing)
	pla                         ; $A7CB  ; (not seen executing)
	tay                         ; $A7CC  ; (not seen executing)
loc_A7CD:
	jsr $87D3                   ; $A7CD
	jmp $8C8D                   ; $A7D0
	cpx #$05                    ; $A7D3
	beq loc_A804                ; $A7D5
	jsr $8877                   ; $A7D7
	cpx #$02                    ; $A7DA
	beq loc_A804                ; $A7DC
	lda $1872,x                 ; $A7DE
	and #$10                    ; $A7E1
	beq loc_A7ED                ; $A7E3
	lda $18AD,x                 ; $A7E5  ; (not seen executing)
	cmp #$FF                    ; $A7E8  ; (not seen executing)
	bne loc_A7ED                ; $A7EA  ; (not seen executing)
	rts                         ; $A7EC  ; (not seen executing)
loc_A7ED:
	lda $ED                     ; $A7ED
	cmp $1855,x                 ; $A7EF
	bne loc_A806                ; $A7F2
	lda $1813,x                 ; $A7F4
	and #$81                    ; $A7F7
	cmp #$81                    ; $A7F9
	beq loc_A804                ; $A7FB
	lda $1867,x                 ; $A7FD
	and #$10                    ; $A800
	bne loc_A816                ; $A802
loc_A804:
	lda $ED                     ; $A804
loc_A806:
	sta $1855,x                 ; $A806
	ora #$08                    ; $A809
	jsr $891F                   ; $A80B
	bcs loc_A816                ; $A80E
	sta SQ1_HI,x                ; $A810
	jsr $8CAA                   ; $A813
loc_A816:
	lda $EC                     ; $A816
	ldx $1858                   ; $A818
	cpx #$02                    ; $A81B
	bcs loc_A822                ; $A81D
	sta $18A9,x                 ; $A81F
loc_A822:
	jsr $891F                   ; $A822
	bcs loc_A82D                ; $A825
	sta SQ1_LO,x                ; $A827
	jsr $8CAA                   ; $A82A
loc_A82D:
	ldx $1858                   ; $A82D
	rts                         ; $A830
	.byte $84, $E2, $BD, $BD, $18, $E0, $01, $D0, $02, $09, $04, $A8, $A5, $ED, $99, $C9; $A831 unread
	.byte $18, $A5, $EC, $99, $C1, $18, $BD, $BB, $18, $29, $40, $F0, $1B, $BD, $BB, $18; $A841 unread
	.byte $29, $BF, $9D, $BB, $18, $A9, $03, $85, $E4, $C8, $A5, $ED, $99, $C9, $18, $A5; $A851 unread
	.byte $EC, $99, $C1, $18, $C6, $E4, $D0, $F1, $A4, $E2, $FE, $BD, $18, $BD, $BD, $18; $A861 unread
	.byte $29, $03, $9D, $BD, $18, $60                            ; $A871 unread
	lda $1886,x                 ; $A877
	sta $E2                     ; $A87A
	beq loc_A88F                ; $A87C
	bpl loc_A890                ; $A87E  ; (not seen executing)
	and #$7F                    ; $A880  ; (not seen executing)
	sta $E2                     ; $A882  ; (not seen executing)
	lda $EC                     ; $A884  ; (not seen executing)
	clc                         ; $A886  ; (not seen executing)
	adc $E2                     ; $A887  ; (not seen executing)
	sta $EC                     ; $A889  ; (not seen executing)
	bcc loc_A88F                ; $A88B  ; (not seen executing)
	inc $ED                     ; $A88D  ; (not seen executing)
loc_A88F:
	rts                         ; $A88F
loc_A890:
	lda $EC                     ; $A890  ; (not seen executing)
	sec                         ; $A892  ; (not seen executing)
	sbc $E2                     ; $A893  ; (not seen executing)
	sta $EC                     ; $A895  ; (not seen executing)
	bcs loc_A89B                ; $A897  ; (not seen executing)
	dec $ED                     ; $A899  ; (not seen executing)
loc_A89B:
	rts                         ; $A89B  ; (not seen executing)
loc_A89C:
	jsr $8C8D                   ; $A89C  ; (not seen executing)
	dey                         ; $A89F  ; (not seen executing)
	jmp $850C                   ; $A8A0  ; (not seen executing)
	lda ($E0),y                 ; $A8A3
	and #$0F                    ; $A8A5
	sta $E2                     ; $A8A7
	beq loc_A8B8                ; $A8A9
	lda $180D,x                 ; $A8AB
loc_A8AE:
	clc                         ; $A8AE
	adc $180D,x                 ; $A8AF
	dec $E2                     ; $A8B2
	bne loc_A8AE                ; $A8B4
	beq loc_A8BB                ; $A8B6
loc_A8B8:
	lda $180D,x                 ; $A8B8
loc_A8BB:
	sta $1801,x                 ; $A8BB
	cpx #$02                    ; $A8BE
	bcs loc_A8DD                ; $A8C0
	lda $1872,x                 ; $A8C2
	and #$10                    ; $A8C5
	beq loc_A8DD                ; $A8C7
	lda $18AB,x                 ; $A8C9  ; (not seen executing)
	sta $18AD,x                 ; $A8CC  ; (not seen executing)
	inc $18AD,x                 ; $A8CF  ; (not seen executing)
	lda #$00                    ; $A8D2  ; (not seen executing)
	sta $18B3,x                 ; $A8D4  ; (not seen executing)
	sta $18B7,x                 ; $A8D7  ; (not seen executing)
	sta $18B5,x                 ; $A8DA  ; (not seen executing)
loc_A8DD:
	cpx #$02                    ; $A8DD
	beq loc_A8F3                ; $A8DF
	cpx #$03                    ; $A8E1
	beq loc_A89C                ; $A8E3
	lda $18A3,x                 ; $A8E5
	jsr $88F4                   ; $A8E8
	sta $18A1,x                 ; $A8EB
	lda #$01                    ; $A8EE
	sta $18A7,x                 ; $A8F0
loc_A8F3:
	rts                         ; $A8F3
	and #$0F                    ; $A8F4
	sta $E2                     ; $A8F6
	lda #$00                    ; $A8F8
	sta $E4                     ; $A8FA
	sta $E5                     ; $A8FC
loc_A8FE:
	dec $E2                     ; $A8FE
	bmi loc_A910                ; $A900
	clc                         ; $A902
dat_A905 := * + 2
	lda $1801,x                 ; $A903
loc_A906:
dat_A907 := * + 1
	adc $E4                     ; $A906
loc_A908:
dat_A909 := * + 1
	sta $E4                     ; $A908
loc_A90A:
	bcc loc_A8FE                ; $A90A
	inc $E5                     ; $A90C  ; (not seen executing)
	bne loc_A8FE                ; $A90E  ; (not seen executing)
loc_A910:
	asl a                       ; $A910
	rol $E5                     ; $A911
	asl a                       ; $A913
	rol $E5                     ; $A914
	asl a                       ; $A916
	rol $E5                     ; $A917
	asl a                       ; $A919
	rol $E5                     ; $A91A
	lda $E5                     ; $A91C
	rts                         ; $A91E
	pha                         ; $A91F
	cpx #$00                    ; $A920
	beq loc_A92B                ; $A922
loc_A924:
	clc                         ; $A924
loc_A925:
	lda $8D23,x                 ; $A925
	tax                         ; $A928
	pla                         ; $A929
	rts                         ; $A92A
loc_A92B:
	lda $180B                   ; $A92B
	beq loc_A924                ; $A92E
	sec                         ; $A930
	bne loc_A925                ; $A931
	jsr $88A7                   ; $A933
	lda #$00                    ; $A936
	cpx #$02                    ; $A938
	bne loc_A942                ; $A93A
	jsr $8C47                   ; $A93C
	jmp $894F                   ; $A93F
loc_A942:
	lda #$30                    ; $A942
	jsr $891F                   ; $A944
	bcs loc_A94F                ; $A947
	sta SQ1_VOL,x               ; $A949
	jsr $8CAA                   ; $A94C
loc_A94F:
	ldx $1858                   ; $A94F
	lda $1813,x                 ; $A952
	ora #$40                    ; $A955
	sta $1813,x                 ; $A957
	jmp $8C8D                   ; $A95A
	sta $180D,x                 ; $A95D
	iny                         ; $A960
	lda ($E0),y                 ; $A961
	cpx #$02                    ; $A963
	beq loc_A9BC                ; $A965
	and #$F0                    ; $A967
	sta $1867,x                 ; $A969
	lda ($E0),y                 ; $A96C
	and #$0F                    ; $A96E
	sta $1861,x                 ; $A970
	iny                         ; $A973
	lda ($E0),y                 ; $A974
	and #$40                    ; $A976
	bne loc_A97F                ; $A978
	lda ($E0),y                 ; $A97A
	jmp $898B                   ; $A97C
loc_A97F:
	lda $1872,x                 ; $A97F  ; (not seen executing)
	ora #$80                    ; $A982  ; (not seen executing)
	sta $1872,x                 ; $A984  ; (not seen executing)
	lda ($E0),y                 ; $A987  ; (not seen executing)
	and #$BF                    ; $A989  ; (not seen executing)
	sta $1897,x                 ; $A98B
	bpl loc_A994                ; $A98E
	lda #$00                    ; $A990  ; (not seen executing)
	beq loc_A997                ; $A992  ; (not seen executing)
loc_A994:
	lda $1861,x                 ; $A994
loc_A997:
	sta $186D,x                 ; $A997
	iny                         ; $A99A
	lda ($E0),y                 ; $A99B
	and #$0F                    ; $A99D
	sta $18A3,x                 ; $A99F
	lda ($E0),y                 ; $A9A2
	lsr a                       ; $A9A4
	lsr a                       ; $A9A5
	lsr a                       ; $A9A6
	lsr a                       ; $A9A7
	sta $18A5,x                 ; $A9A8
	lda $18A5,x                 ; $A9AB
	bne loc_A9B5                ; $A9AE
	lda #$01                    ; $A9B0  ; (not seen executing)
	sta $18A5,x                 ; $A9B2  ; (not seen executing)
loc_A9B5:
	sta $18A7,x                 ; $A9B5
	iny                         ; $A9B8
	jmp $84AB                   ; $A9B9
loc_A9BC:
	sta $1863                   ; $A9BC
	iny                         ; $A9BF
	jmp $84AB                   ; $A9C0
	sta $E2                     ; $A9C3
	lda $1872,x                 ; $A9C5
	and #$7F                    ; $A9C8
	sta $1872,x                 ; $A9CA
	lda $E2                     ; $A9CD
	cmp #$06                    ; $A9CF
	bcs loc_A9DA                ; $A9D1
	sta $188B,x                 ; $A9D3
	iny                         ; $A9D6
	jmp $84AB                   ; $A9D7
loc_A9DA:
	and #$0F                    ; $A9DA
	sec                         ; $A9DC
	sbc #$06                    ; $A9DD
	asl a                       ; $A9DF
	tax                         ; $A9E0
	lda $89F2,x                 ; $A9E1
	sta $E2                     ; $A9E4
	inx                         ; $A9E6
	lda $89F2,x                 ; $A9E7
	sta $E3                     ; $A9EA
	ldx $1858                   ; $A9EC
	jmp ($00E2)                 ; $A9EF
	.byte $06, $8A, $1D, $8A, $2F, $8A                            ; $A9F2 unread
	.byte $33, $8A, $65, $8A                                      ; $A9F8 read
	.byte $78, $8A, $C8, $8A, $F8, $8A, $05, $8B, $F8, $8A, $C8, $B1, $E0, $9D, $0D, $18; $A9FC unread
	.byte $BD, $72, $18, $10, $08, $BD, $0D, $18, $29, $0F, $9D, $0D, $18, $C8, $4C, $AB; $AA0C unread
	.byte $84, $C8, $B1, $E0, $9D, $97, $18, $BD, $72, $18, $29, $7F, $9D, $72, $18, $C8; $AA1C unread
	.byte $4C, $AB, $84, $C8, $4C, $9B, $89                       ; $AA2C unread
	iny                         ; $AA33
	lda ($E0),y                 ; $AA34
	beq loc_AA4D                ; $AA36
	and #$0F                    ; $AA38
	beq loc_AA5D                ; $AA3A
	lda ($E0),y                 ; $AA3C  ; (not seen executing)
	sta $18B9,x                 ; $AA3E  ; (not seen executing)
	lda $1872,x                 ; $AA41  ; (not seen executing)
	ora #$20                    ; $AA44  ; (not seen executing)
	sta $1872,x                 ; $AA46  ; (not seen executing)
	iny                         ; $AA49
	jmp $84AB                   ; $AA4A
loc_AA4D:
	lda $1872,x                 ; $AA4D  ; (not seen executing)
	and #$DF                    ; $AA50  ; (not seen executing)
	sta $1872,x                 ; $AA52  ; (not seen executing)
	lda #$00                    ; $AA55  ; (not seen executing)
	sta $18B9,x                 ; $AA57  ; (not seen executing)
	jmp $8A49                   ; $AA5A  ; (not seen executing)
loc_AA5D:
	lda ($E0),y                 ; $AA5D
	sta $1867,x                 ; $AA5F
	jmp $8A49                   ; $AA62
	iny                         ; $AA65
	lda ($E0),y                 ; $AA66
	bmi loc_AA72                ; $AA68
	asl a                       ; $AA6A
	sta $188E,x                 ; $AA6B
	iny                         ; $AA6E
	jmp $84AB                   ; $AA6F
loc_AA72:
	asl a                       ; $AA72  ; (not seen executing)
	ora #$80                    ; $AA73  ; (not seen executing)
	jmp $8A6B                   ; $AA75  ; (not seen executing)
	.byte $C8, $B1, $E0, $F0, $3F, $38, $E9, $50, $9D, $B1, $18, $BD, $72, $18, $09, $10; $AA78 unread
	.byte $9D, $72, $18, $C8, $B1, $E0, $29, $F0, $4A, $4A, $4A, $4A, $C9, $00, $F0, $16; $AA88 unread
	.byte $85, $E2, $C6, $E2, $F0, $0D, $BD, $0D, $18, $18, $7D, $0D, $18, $C6, $E2, $D0; $AA98 unread
	.byte $F9, $F0, $03, $BD, $0D, $18, $9D, $AB, $18, $B1, $E0, $29, $0F, $9D, $AF, $18; $AAA8 unread
	.byte $C8, $4C, $AB, $84, $BD, $72, $18, $29, $EF, $9D, $72, $18, $C8, $4C, $AB, $84; $AAB8 unread
	.byte $C8, $BD, $72, $18, $10, $08, $B1, $E0, $29, $0F, $F0, $1D, $D0, $04, $B1, $E0; $AAC8 unread
	.byte $F0, $17, $C9, $04, $90, $05, $38, $E9, $03, $09, $10, $09, $40, $9D, $BB, $18; $AAD8 unread
	.byte $A9, $00, $9D, $BD, $18, $C8, $4C, $AB, $84, $A9, $80, $9D, $BB, $18, $D0, $F5; $AAE8 unread
	.byte $C8, $B1, $E0, $9D, $86, $18, $BD, $13, $18, $C8, $4C, $AB, $84, $C8, $B1, $E0; $AAF8 unread
	.byte $8D, $6A, $18, $A9, $00, $8D, $70, $18, $C8, $4C, $AB, $84; $AB08 unread
loc_AB14:
	lda $1831,x                 ; $AB14
	sta $1825,x                 ; $AB17
	lda $1837,x                 ; $AB1A
	sta $182B,x                 ; $AB1D
	jmp $8B56                   ; $AB20
loc_AB23:
	iny                         ; $AB23
	lda ($E0),y                 ; $AB24
	cmp #$FF                    ; $AB26
	bne loc_AB4C                ; $AB28
	iny                         ; $AB2A
	lda ($E0),y                 ; $AB2B
	sta $1825,x                 ; $AB2D
	sta $E2                     ; $AB30
	iny                         ; $AB32
	lda ($E0),y                 ; $AB33
	sta $182B,x                 ; $AB35
	sta $E1                     ; $AB38
	lda $E2                     ; $AB3A
	sta $E0                     ; $AB3C
	ldy #$00                    ; $AB3E
loc_AB40:
	lda $1813,x                 ; $AB40
	lsr a                       ; $AB43
	bcs loc_AB49                ; $AB44
	jmp $84AB                   ; $AB46
loc_AB49:
	jmp $8597                   ; $AB49
loc_AB4C:
	inc $1819,x                 ; $AB4C
	cmp $1819,x                 ; $AB4F
	beq loc_AB64                ; $AB52
	bcs loc_AB14                ; $AB54
	ldy #$00                    ; $AB56
	lda $1825,x                 ; $AB58
	sta $E0                     ; $AB5B
	lda $182B,x                 ; $AB5D
	sta $E1                     ; $AB60
	bne loc_AB40                ; $AB62
loc_AB64:
	lda #$00                    ; $AB64
	sta $1819,x                 ; $AB66
	lda $1813,x                 ; $AB69
	and #$F7                    ; $AB6C
	sta $1813,x                 ; $AB6E
	iny                         ; $AB71
	tya                         ; $AB72
	clc                         ; $AB73
	adc $E0                     ; $AB74
	sta $E0                     ; $AB76
	lda #$00                    ; $AB78
	tay                         ; $AB7A
	adc $E1                     ; $AB7B
	sta $E1                     ; $AB7D
	lda $1813,x                 ; $AB7F
	lsr a                       ; $AB82
	bcs loc_AB88                ; $AB83
	jmp $84AB                   ; $AB85  ; (not seen executing)
loc_AB88:
	lda $1813,x                 ; $AB88
	and #$FB                    ; $AB8B
	sta $1813,x                 ; $AB8D
	jmp $8597                   ; $AB90
	cmp #$0E                    ; $AB93
	beq loc_AB23                ; $AB95
	bcc loc_AB9C                ; $AB97
	jmp $8C18                   ; $AB99
loc_AB9C:
	cmp #$0D                    ; $AB9C
	beq loc_ABD9                ; $AB9E
	cmp #$0C                    ; $ABA0
	beq loc_ABCD                ; $ABA2
	cmp #$0B                    ; $ABA4
	beq loc_ABB3                ; $ABA6
	lda ($E0),y                 ; $ABA8  ; (not seen executing)
	and #$0F                    ; $ABAA  ; (not seen executing)
	sta $186D,x                 ; $ABAC  ; (not seen executing)
	iny                         ; $ABAF  ; (not seen executing)
	jmp $84AB                   ; $ABB0  ; (not seen executing)
loc_ABB3:
	iny                         ; $ABB3
	tya                         ; $ABB4
	clc                         ; $ABB5
	adc $E0                     ; $ABB6
	sta $1831,x                 ; $ABB8
	lda #$00                    ; $ABBB
	adc $E1                     ; $ABBD
	sta $1837,x                 ; $ABBF
	lda $1813,x                 ; $ABC2
	ora #$08                    ; $ABC5
	sta $1813,x                 ; $ABC7
	jmp $84A5                   ; $ABCA
loc_ABCD:
	iny                         ; $ABCD  ; (not seen executing)
	lda $1813,x                 ; $ABCE  ; (not seen executing)
	and #$DF                    ; $ABD1  ; (not seen executing)
	sta $1813,x                 ; $ABD3  ; (not seen executing)
	jmp $84A5                   ; $ABD6  ; (not seen executing)
loc_ABD9:
	lda $1813,x                 ; $ABD9  ; (not seen executing)
	and #$20                    ; $ABDC  ; (not seen executing)
	beq loc_ABE3                ; $ABDE  ; (not seen executing)
	jmp $8C01                   ; $ABE0  ; (not seen executing)
loc_ABE3:
	jsr $8C9D                   ; $ABE3  ; (not seen executing)
	iny                         ; $ABE6  ; (not seen executing)
	tya                         ; $ABE7  ; (not seen executing)
	clc                         ; $ABE8  ; (not seen executing)
	adc $E0                     ; $ABE9  ; (not seen executing)
	sta $1849,x                 ; $ABEB  ; (not seen executing)
	lda #$00                    ; $ABEE  ; (not seen executing)
	tay                         ; $ABF0  ; (not seen executing)
	adc $E1                     ; $ABF1  ; (not seen executing)
	sta $184F,x                 ; $ABF3  ; (not seen executing)
	lda $1813,x                 ; $ABF6  ; (not seen executing)
	ora #$20                    ; $ABF9  ; (not seen executing)
	sta $1813,x                 ; $ABFB  ; (not seen executing)
	jmp $8B56                   ; $ABFE  ; (not seen executing)
	.byte $BD, $49, $18, $85, $E0, $BD, $4F, $18, $85, $E1, $BD, $13, $18, $29, $DF, $9D; $AC01 unread
	.byte $13, $18, $A0, $00, $4C, $A5, $84                       ; $AC11 unread
	lda $1807,x                 ; $AC18
	sta $E4                     ; $AC1B
	lda #$00                    ; $AC1D
	sta $1807,x                 ; $AC1F
	txa                         ; $AC22
	asl a                       ; $AC23
	tax                         ; $AC24
	lda $8D31,x                 ; $AC25
	sta $E2                     ; $AC28
	inx                         ; $AC2A
	lda $8D31,x                 ; $AC2B
	sta $E3                     ; $AC2E
	ldx $1858                   ; $AC30
	jmp ($00E2)                 ; $AC33
	lda #$30                    ; $AC36
	jsr $891F                   ; $AC38
	bcs loc_AC43                ; $AC3B
	sta SQ1_VOL,x               ; $AC3D
	jsr $8CAA                   ; $AC40
loc_AC43:
	ldx $1858                   ; $AC43
	rts                         ; $AC46
	lda #$0B                    ; $AC47
	sta SND_CHN                 ; $AC49
	lda #$00                    ; $AC4C
	sta TRI_LINEAR              ; $AC4E
	lda #$0F                    ; $AC51
	sta SND_CHN                 ; $AC53
	rts                         ; $AC56
	ldx $185D                   ; $AC57
	lda #$30                    ; $AC5A
	sta SQ1_VOL,x               ; $AC5C
	jsr $8CAA                   ; $AC5F
	lda #$7F                    ; $AC62
	sta SQ1_SWEEP,x             ; $AC64
	jsr $8CAA                   ; $AC67
	lda $1817                   ; $AC6A
	and #$F9                    ; $AC6D
	sta $1817                   ; $AC6F
	stx $188A                   ; $AC72
	lda $1807,x                 ; $AC75
	beq loc_AC80                ; $AC78
	ldy $185D                   ; $AC7A
	jsr $811B                   ; $AC7D
loc_AC80:
	ldx $1858                   ; $AC80
	rts                         ; $AC83
	.byte $A9, $30, $8D, $0C, $40, $20, $AA, $8C, $60             ; $AC84 unread
	iny                         ; $AC8D
	tya                         ; $AC8E
	clc                         ; $AC8F
	adc $E0                     ; $AC90
	sta $1825,x                 ; $AC92
	lda #$00                    ; $AC95
	adc $E1                     ; $AC97
	sta $182B,x                 ; $AC99
	rts                         ; $AC9C
	.byte $C8, $B1, $E0, $9D, $25, $18, $C8, $B1, $E0, $9D, $2B, $18, $60; $AC9D unread
	nop                         ; $ACAA
	nop                         ; $ACAB
	nop                         ; $ACAC
	nop                         ; $ACAD
	nop                         ; $ACAE
	nop                         ; $ACAF
	nop                         ; $ACB0
	nop                         ; $ACB1
	nop                         ; $ACB2
	nop                         ; $ACB3
	rts                         ; $ACB4
	lda $18CD                   ; $ACB5
	cmp #$FF                    ; $ACB8
	beq loc_ACC8                ; $ACBA
	cmp #$FE                    ; $ACBC
	beq loc_ACCC                ; $ACBE
	jsr $8CEC                   ; $ACC0
	lda #$FF                    ; $ACC3
	sta $18CD                   ; $ACC5
loc_ACC8:
	jsr $8162                   ; $ACC8
	rts                         ; $ACCB
loc_ACCC:
	lda #$00                    ; $ACCC
	sta $1807                   ; $ACCE
	sta $1808                   ; $ACD1
	sta $1809                   ; $ACD4
	sta $180A                   ; $ACD7
	sta $180B                   ; $ACDA
	sta $180C                   ; $ACDD
	jsr $8012                   ; $ACE0
	jsr $8162                   ; $ACE3
	lda #$FF                    ; $ACE6
	sta $18CD                   ; $ACE8
	rts                         ; $ACEB
	ldy $18CD                   ; $ACEC
	lda $8FF8,y                 ; $ACEF
	jsr $8044                   ; $ACF2
	rts                         ; $ACF5
	.byte $8D, $CB, $18, $A9, $3D, $20, $08, $8D, $AD, $CB, $18, $20, $44, $80, $A8, $A9; $ACF6 unread
	.byte $07, $60                                                ; $AD06 unread
	ldy #$31                    ; $AD08
	cmp #$32                    ; $AD0A
	beq loc_AD14                ; $AD0C
	cmp #$36                    ; $AD0E
	beq loc_AD14                ; $AD10
	ldy #$3D                    ; $AD12
loc_AD14:
	lda #$07                    ; $AD14
	rts                         ; $AD16
	.byte $01, $02, $03, $04, $05, $3A, $3A, $37, $38, $39, $3A, $3B; $AD17 unread
	.byte $00, $04, $08, $0C, $00, $0C, $48, $82                  ; $AD23 read
	.byte $F4, $82                                                ; $AD2B unread
	.byte $08, $83, $59, $83                                      ; $AD2D read
	.byte $36, $8C, $36, $8C, $47, $8C, $84, $8C                  ; $AD31 unread
	.byte $57, $8C, $36, $8C, $33, $89, $5D, $89, $C3, $89, $93, $8B; $AD39 read
	.byte $5C, $0D, $9C, $0C, $E8, $0B, $3C, $0B, $9C, $0A, $02, $0A, $72, $09, $EC, $08; $AD45 unread
	.byte $6C, $08, $F2, $07, $80, $07, $14, $07, $AE, $06        ; $AD55 unread
	.byte $4E, $06, $F4, $05, $9E, $05, $4E, $05, $01, $05, $B9, $04, $76, $04, $36, $04; $AD5F read
	.byte $F9, $03, $C0, $03, $8A, $03, $57, $03, $27, $03, $FA, $02, $CF, $02; $AD6F read
	.byte $A7, $02, $81, $02, $5D, $02, $3B, $02, $1B, $02, $FD, $01, $E0, $01, $C5, $01; $AD7D unread
	.byte $00, $05, $DB, $8F, $00, $05, $DB, $8F, $00, $05, $E1, $8F, $00, $05, $EE, $8F; $AD8D unread
	.byte $00, $05, $EE, $8F, $03, $8E, $09, $8E                  ; $AD9D unread
	.byte $0F, $8E                                                ; $ADA5 read
	.byte $15, $8E, $1B, $8E, $22, $8E, $28, $8E, $2E, $8E, $34, $8E, $3B, $8E, $3F, $8E; $ADA7 unread
	.byte $45, $8E, $4B, $8E, $55, $8E, $5B, $8E, $61, $8E, $66, $8E, $6D, $8E, $74, $8E; $ADB7 unread
	.byte $7A, $8E, $7F, $8E, $85, $8E, $8C, $8E, $92, $8E, $99, $8E, $9F, $8E, $A8, $8E; $ADC7 unread
	.byte $AD, $8E, $B4, $8E, $BA, $8E, $C1, $8E, $C7, $8E, $CD, $8E, $D6, $8E, $DE, $8E; $ADD7 unread
	.byte $E4, $8E, $E9, $8E, $EF, $8E, $F6, $8E, $FD, $8E, $03, $8F, $0A, $8F, $19, $8F; $ADE7 unread
	.byte $28, $8F, $37, $8F, $46, $8F, $4B, $8F, $4C, $8F, $5C, $8F, $14, $25, $34, $30; $ADF7 unread
	.byte $11, $FF, $16, $25, $34, $30, $11, $FF                  ; $AE07 unread
	.byte $15, $16, $15, $14, $13, $FF                            ; $AE0F read
	.byte $14, $25, $34, $43, $52, $FF, $18, $17, $16, $15, $14, $13, $FF, $14, $25, $36; $AE15 unread
	.byte $35, $34, $FF, $17, $28, $37, $30, $12, $FF, $17, $16, $15, $14, $13, $FF, $14; $AE25 unread
	.byte $15, $16, $15, $14, $13, $FF, $16, $25, $34, $FF, $16, $15, $34, $43, $52, $FF; $AE35 unread
	.byte $14, $14, $34, $43, $52, $FF, $17, $16, $25, $44, $63, $FB, $53, $52, $FE, $FF; $AE45 unread
	.byte $16, $15, $34, $43, $52, $FF, $1A, $24, $23, $12, $11, $FF, $19, $25, $34, $43; $AE55 unread
	.byte $FF, $1A, $16, $15, $44, $30, $11, $FF, $1F, $17, $26, $35, $44, $53, $FF, $16; $AE65 unread
	.byte $15, $24, $33, $43, $FF, $17, $15, $14, $43, $FF, $1B, $16, $25, $34, $43, $FF; $AE75 unread
	.byte $1F, $18, $27, $36, $45, $54, $FF, $19, $16, $25, $34, $43, $FF, $1B, $17, $26; $AE85 unread
	.byte $35, $44, $53, $FF, $16, $16, $15, $14, $13, $FF, $1F, $19, $28, $37, $46, $55; $AE95 unread
	.byte $64, $73, $FF, $18, $35, $24, $13, $FF, $17, $16, $35, $34, $33, $12, $FF, $15; $AEA5 unread
	.byte $16, $15, $14, $13, $FF, $1B, $17, $26, $35, $44, $53, $FF, $1A, $18, $17, $16; $AEB5 unread
	.byte $15, $FF, $18, $16, $25, $34, $43, $FF, $1F, $17, $26, $35, $44, $33, $20, $12; $AEC5 unread
	.byte $FF, $1B, $18, $26, $35, $44, $53, $62, $FF, $16, $15, $24, $33, $42, $FF, $14; $AED5 unread
	.byte $25, $34, $43, $FF, $15, $27, $16, $15, $14, $FF, $1D, $29, $28, $37, $46, $55; $AEE5 unread
	.byte $FF, $1C, $18, $17, $16, $15, $14, $FF, $14, $16, $15, $14, $13, $FF, $14, $14; $AEF5 unread
	.byte $35, $44, $53                                           ; $AF05 unread
	.byte $42, $FF, $FB, $11, $12                                 ; $AF08 read
	.byte $13, $12, $11, $10, $1F, $1E, $1D, $1E, $1F, $10, $FE, $FF, $FB, $11, $12, $23; $AF0D unread
	.byte $12, $11, $20, $1F, $1E, $2D, $1E, $1F, $10, $FE, $FF, $FB, $11, $12, $13, $12; $AF1D unread
	.byte $11, $10, $1F, $1E, $2D, $1E, $1F, $10, $FE, $FF, $FB, $11, $12, $13, $12, $11; $AF2D unread
	.byte $20, $1F, $1E, $1D, $1E, $1F, $20, $FE, $FF, $FB, $10, $17, $FE, $FF, $FF, $50; $AF3D unread
	.byte $FB, $11, $12, $13, $12, $11, $10, $1F, $1E, $1D, $1E, $1F, $10, $FE, $FF, $FB; $AF4D unread
	.byte $11, $12, $14, $12, $11, $10, $1F, $1E, $2D, $1E, $1F, $10, $FE, $FF, $0F, $00; $AF5D unread
	.byte $05, $20, $0C, $00, $00, $14, $0D, $00, $00, $14, $0E, $00, $00, $14, $0F, $00; $AF6D unread
	.byte $00, $14, $0F, $00, $05, $20, $09, $00, $0D, $01, $0D, $00, $0E, $2C, $0D, $00; $AF7D unread
	.byte $0E, $2C, $0D, $00, $0E, $2C, $0D, $00, $0E, $2C, $0D, $00, $0E, $2C, $0D, $00; $AF8D unread
	.byte $0E, $2C, $0D, $00, $0E, $2C, $0D, $00, $0E, $2C, $0D, $00, $0E, $2C, $0D, $00; $AF9D unread
	.byte $0E, $2C, $0D, $00, $0E, $2C, $0D, $00, $19, $2C, $0D, $00, $24, $2C, $0D, $00; $AFAD unread
	.byte $2F, $2C, $0D, $00, $3A, $2C, $0D, $00, $3A, $2C, $0D, $00, $45, $2C, $0D, $00; $AFBD unread
	.byte $50, $2C, $0D, $00, $5B, $2C, $0D, $00, $66, $2C, $0D, $00, $71, $2C, $01, $45; $AFCD unread
	.byte $24, $21, $11, $FF, $01, $A2, $A1, $71, $61, $51, $50, $51, $50, $51, $50, $41; $AFDD unread
	.byte $FF, $01, $EE, $86, $34, $33, $24, $13, $12, $12, $FF   ; $AFED unread
	.byte $28, $29, $2A, $2B, $2C, $2D                            ; $AFF8 read
	.byte $2E, $2F                                                ; $AFFE unread

; ROM chunk $03  file offset $03010-$0400F  mapped at $B000-$BFFF
; fixed bank (4K slot $B000 is never switched)
; coverage: 0 code bytes (0 seen executing), 3079 data bytes read, 0 gfx, 1017 never touched

	.byte $30, $31, $32, $33, $34, $35, $36, $37                  ; $B000 unread
	.byte $06, $07, $08, $09, $0A                                 ; $B008 read
	.byte $0B, $0C, $0D, $0E, $0F, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $1A; $B00D unread
	.byte $1B, $1C, $1D, $1E, $1F, $20, $21, $22, $23, $24, $25, $00, $00, $8D, $8D, $91; $B01D unread
	.byte $8D, $95, $8D, $99, $8D, $9D, $8D                       ; $B02D unread
	.byte $EF, $9B, $0E, $9C, $33, $9C, $A9, $9C, $BE, $9C        ; $B034 read
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $B03E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $B04E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $B05E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00        ; $B06E unread
	.byte $86, $90, $92, $91, $88, $93, $21, $95, $C0, $97, $4B, $9A; $B078 read
	.byte $00, $00                                                ; $B084 unread
	.byte $02, $00, $90, $90, $01, $E9, $90, $02, $48, $91, $E9, $30, $EA, $03, $D6, $70; $B086 read
	.byte $02, $12, $E2, $41, $C1, $C1, $C1, $41, $C1, $C1, $C1, $C1, $41, $C1, $31, $C1; $B096 read
	.byte $21, $C1, $11, $C1, $01, $C1, $E3, $B1, $C1, $A1, $C1, $91, $40, $50, $40, $30; $B0A6 read
	.byte $43, $43, $E4, $93, $E3, $B2, $B0, $B1, $41, $41, $31, $43, $92, $90, $91, $41; $B0B6 read
	.byte $21, $11, $23, $00, $20, $00, $20, $40, $50, $40, $50, $40, $80, $40, $80, $40; $B0C6 read
	.byte $B0, $40, $B0, $E2, $90, $40, $00, $E3, $90, $E2, $41, $01, $E3, $97, $FE, $FF; $B0D6 read
	.byte $90, $90                                                ; $B0E6 read
	.byte $FD                                                     ; $B0E8 unread
	.byte $EA, $03, $D6, $70, $02, $12, $E3, $40, $E2, $01, $E3, $40, $E2, $01, $E3, $41; $B0E9 read
	.byte $C1, $41, $71, $41, $41, $E4, $70, $E3, $40, $E4, $71, $C1, $71, $C1, $71, $C1; $B0F9 read
	.byte $E3, $41, $C1, $41, $C1, $41, $C1, $41, $C1, $E4, $71, $C1, $71, $C1, $91, $C1; $B109 read
	.byte $E3, $01, $E4, $91, $41, $71, $B1, $E3, $41, $73, $E4, $B1, $71, $91, $B0, $E3; $B119 read
	.byte $00, $41, $21, $E4, $71, $C1, $71, $C1, $41, $71, $01, $41, $41, $B1, $41, $B1; $B129 read
	.byte $91, $41, $E3, $01, $E4, $41, $91, $91, $C1, $91, $FE, $FF, $E9, $90; $B139 read
	.byte $FD                                                     ; $B147 unread
	.byte $EA, $03, $D6, $02, $E3, $41, $41, $41, $41, $71, $71, $71, $71, $41, $C1, $31; $B148 read
	.byte $C1, $21, $C1, $11, $C1, $41, $C1, $41, $C1, $41, $C1, $41, $C1, $41, $41, $01; $B158 read
	.byte $01, $41, $41, $91, $C1, $41, $C1, $41, $C1, $71, $C1, $71, $C1, $41, $C1, $41; $B168 read
	.byte $C1, $71, $71, $71, $71, $01, $C1, $01, $01, $41, $C1, $41, $41, $41, $C1, $41; $B178 read
	.byte $C1, $91, $C1, $91, $91, $FE, $FF, $48, $91             ; $B188 read
	.byte $FD                                                     ; $B191 unread
	.byte $02, $00, $9C, $91, $01, $53, $92, $02, $EE, $92, $E9, $30, $EA, $01, $D5, $70; $B192 read
	.byte $02, $12, $E4, $91, $E3, $41, $01, $41, $E4, $91, $E3, $41, $01, $41, $21, $91; $B1A2 read
	.byte $51, $91, $41, $91, $01, $41, $01, $41, $91, $41, $E4, $91, $E3, $41, $01, $11; $B1B2 read
	.byte $21, $53, $91, $51, $93, $E2, $21, $E3, $41, $E4, $81, $B1, $E3, $41, $E4, $81; $B1C2 read
	.byte $B1, $E3, $41, $E4, $81, $41, $91, $E3, $01, $41, $E4, $91, $E3, $01, $E4, $91; $B1D2 read
	.byte $41, $51, $91, $E3, $21, $E4, $51, $91, $E3, $21, $E4, $51, $91, $B1, $81, $41; $B1E2 read
	.byte $B1, $81, $41, $B1, $81, $91, $C1, $E3, $01, $C1, $41, $C1, $41, $C1, $01, $E4; $B1F2 read
	.byte $91, $E3, $01, $E4, $91, $E3, $41, $C1, $41, $41, $E4, $93, $E3, $11, $41, $E4; $B202 read
	.byte $83, $E3, $11, $41, $E4, $61, $91, $E3, $13, $E4, $91, $E3, $11, $63, $41, $E4; $B212 read
	.byte $81, $B1, $E3, $41, $21, $E4, $81, $B1, $E3, $21, $13, $E4, $B1, $97, $91, $E3; $B222 read
	.byte $61, $21, $63, $93, $81, $61, $43, $E4, $81, $B3, $E3, $41, $21, $11, $E4, $B1; $B232 read
	.byte $E3, $11, $23, $E4, $41, $81, $E3, $13, $E4, $B1, $9B, $91, $FE, $FF, $9C, $91; $B242 read
	.byte $FD                                                     ; $B252 unread
	.byte $EA, $01, $D5, $70, $02, $12, $E3, $91, $E2, $03, $E3, $93, $41, $93, $21, $41; $B253 read
	.byte $51, $E2, $21, $03, $E3, $91, $E2, $01, $C0, $E3, $40, $B0, $40, $90, $40, $80; $B263 read
	.byte $40, $90, $40, $80, $40, $70, $40, $50, $40, $21, $21, $21, $21, $E2, $21, $21; $B273 read
	.byte $21, $21, $E3, $B1, $83, $41, $B1, $81, $43, $91, $E2, $03, $93, $43, $E3, $91; $B283 read
	.byte $E2, $21, $53, $93, $53, $21, $E3, $41, $83, $B3, $E2, $41, $23, $01, $E3, $91; $B293 read
	.byte $E2, $01, $E3, $91, $B1, $81, $B1, $81, $9F, $91, $11, $41, $91, $81, $11, $41; $B2A3 read
	.byte $81, $63, $11, $61, $67, $41, $83, $B3, $E2, $41, $23, $01, $E3, $91, $E2, $01; $B2B3 read
	.byte $E3, $91, $B1, $81, $B1, $81, $91, $C1, $C1, $91, $91, $C1, $C1, $91, $91, $11; $B2C3 read
	.byte $41, $91, $81, $11, $41, $81, $63, $11, $61, $67, $41, $E4, $81, $B1, $E3, $41; $B2D3 read
	.byte $21, $E4, $81, $B1, $E3, $21, $FE, $FF, $53, $92        ; $B2E3 read
	.byte $FD                                                     ; $B2ED unread
	.byte $EA, $01, $D5, $02, $E3, $41, $C1, $C1, $41, $41, $C1, $41, $41, $21, $C1, $21; $B2EE read
	.byte $21, $41, $C1, $41, $41, $41, $C1, $41, $C1, $41, $C1, $C1, $41, $21, $C1, $21; $B2FE read
	.byte $21, $21, $C1, $C1, $21, $41, $C1, $41, $C1, $41, $C1, $C1, $41, $41, $C1, $91; $B30E read
	.byte $C1, $91, $C1, $91, $C1, $21, $C1, $51, $C1, $21, $C1, $51, $C1, $41, $C1, $71; $B31E read
	.byte $C1, $41, $C1, $71, $C1, $41, $C1, $C1, $91, $41, $C1, $C1, $91, $41, $C1, $41; $B32E read
	.byte $C1, $91, $C1, $91, $C1, $91, $C1, $91, $C1, $41, $C1, $41, $41, $11, $C1, $11; $B33E read
	.byte $C1, $11, $C1, $11, $C1, $41, $C1, $41, $C1, $21, $C1, $21, $C1, $01, $C1, $41; $B34E read
	.byte $C1, $41, $C1, $41, $C1, $21, $C1, $51, $C1, $41, $C1, $21, $C1, $41, $C1, $41; $B35E read
	.byte $C1, $41, $C1, $71, $C1, $41, $C1, $21, $C1, $41, $C1, $11, $C1, $41, $C1, $91; $B36E read
	.byte $C1, $91, $C1, $91, $91, $FE, $FF, $EE, $92             ; $B37E read
	.byte $FD                                                     ; $B387 unread
	.byte $02, $00, $92, $93, $01, $43, $94, $02, $B0, $94, $E9, $30, $EA, $03, $D6, $70; $B388 read
	.byte $02, $12, $E4, $01, $71, $E3, $01, $41, $71, $E2, $01, $E3, $71, $41, $01, $51; $B398 read
	.byte $91, $E2, $01, $51, $01, $E3, $91, $51, $71, $51, $41, $21, $41, $51, $41, $21; $B3A8 read
	.byte $01, $21, $43, $21, $51, $21, $51, $41, $01, $E4, $71, $E3, $01, $41, $71, $E2; $B3B8 read
	.byte $01, $E3, $71, $00, $20, $41, $50, $70, $91, $E2, $01, $E3, $91, $71, $51, $B1; $B3C8 read
	.byte $71, $51, $21, $00, $40, $70, $40, $00, $40, $70, $40, $E4, $B0, $E3, $20, $70; $B3D8 read
	.byte $20, $E4, $B0, $E3, $20, $70, $20, $E4, $70, $B0, $E3, $20, $50, $70, $50, $20; $B3E8 read
	.byte $E4, $B0, $40, $70, $40, $70, $40, $70, $40, $E3, $00, $00, $40, $00, $40, $20; $B3F8 read
	.byte $40, $70, $40, $E4, $90, $E3, $00, $E4, $90, $E3, $00, $E4, $90, $E3, $00, $50; $B408 read
	.byte $00, $90, $70, $70, $50, $70, $40, $50, $20, $E4, $70, $B0, $E3, $20, $70, $B0; $B418 read
	.byte $70, $20, $E4, $B0, $70, $B0, $E3, $20, $70, $B0, $70, $20, $E4, $B0, $E3, $01; $B428 read
	.byte $01, $03, $C3, $C3, $C3, $C3, $FE, $FF, $92, $93        ; $B438 read
	.byte $FD                                                     ; $B442 unread
	.byte $EA, $03, $D6, $70, $02, $12, $E3, $01, $21, $43, $E2, $03, $E3, $B3, $91, $55; $B443 read
	.byte $21, $41, $53, $B3, $93, $81, $95, $41, $51, $73, $51, $25, $03, $E4, $B1, $E3; $B453 read
	.byte $01, $07, $41, $E2, $01, $E3, $91, $51, $91, $53, $91, $E2, $21, $E3, $B1, $51; $B463 read
	.byte $21, $41, $03, $41, $E4, $71, $B1, $E3, $21, $51, $71, $B1, $E2, $21, $51, $E4; $B473 read
	.byte $41, $71, $B1, $E3, $01, $41, $71, $B1, $E2, $01, $E4, $91, $E3, $01, $41, $51; $B483 read
	.byte $91, $E2, $01, $41, $51, $21, $E3, $71, $E2, $71, $E3, $71, $E2, $51, $21, $E3; $B493 read
	.byte $B1, $71, $E2, $07, $C3, $C3, $C3, $C3, $FE, $FF, $43, $94; $B4A3 read
	.byte $FD                                                     ; $B4AF unread
	.byte $EA, $03, $D6, $02, $E3, $01, $00, $00, $41, $01, $41, $01, $41, $71, $51, $50; $B4B0 read
	.byte $50, $51, $51, $51, $C1, $51, $C1, $21, $41, $51, $71, $41, $C1, $41, $C1, $01; $B4C0 read
	.byte $C1, $01, $C1, $21, $C1, $21, $21, $41, $C1, $01, $C1, $41, $C1, $01, $C1, $01; $B4D0 read
	.byte $41, $21, $51, $41, $C1, $21, $C1, $71, $C1, $21, $C1, $01, $C1, $01, $C1, $21; $B4E0 read
	.byte $C1, $71, $C1, $21, $21, $21, $21, $41, $C1, $41, $C1, $01, $C1, $41, $C1, $51; $B4F0 read
	.byte $C1, $51, $C1, $51, $C1, $21, $C1, $21, $21, $71, $C1, $21, $21, $71, $71, $01; $B500 read
	.byte $01, $01, $01, $51, $01, $51, $91, $71, $20, $20, $71, $21, $FE, $FF, $B0, $94; $B510 read
	.byte $FD                                                     ; $B520 unread
	.byte $02, $00, $2B, $95, $01, $07, $96, $02, $F6, $96, $E9, $30, $EA, $04, $D5, $70; $B521 read
	.byte $02, $12, $E3, $01, $E4, $71, $91, $71, $B1, $71, $E3, $01, $E4, $71, $E3, $21; $B531 read
	.byte $E4, $91, $A1, $91, $B1, $91, $E3, $01, $E4, $91, $E3, $51, $E4, $91, $E3, $01; $B541 read
	.byte $E4, $91, $E3, $21, $E4, $91, $E3, $41, $E4, $91, $E3, $51, $41, $21, $01, $E4; $B551 read
	.byte $B1, $E3, $21, $01, $E4, $B1, $91, $B1, $E3, $01, $41, $E4, $91, $B1, $E3, $01; $B561 read
	.byte $41, $E4, $B1, $E3, $01, $41, $71, $E4, $B1, $E3, $01, $41, $71, $01, $01, $E2; $B571 read
	.byte $03, $E3, $01, $01, $B3, $01, $91, $01, $71, $01, $51, $01, $41, $21, $E4, $71; $B581 read
	.byte $B1, $E3, $01, $21, $41, $53, $41, $51, $51, $71, $71, $91, $91, $B1, $21, $41; $B591 read
	.byte $41, $51, $51, $71, $71, $91, $01, $11, $21, $31, $41, $51, $61, $71, $91, $71; $B5A1 read
	.byte $41, $01, $91, $71, $41, $01, $51, $73, $91, $21, $43, $51, $E4, $71, $91, $B1; $B5B1 read
	.byte $E3, $01, $21, $41, $51, $71, $0F, $21, $E4, $71, $B1, $E3, $01, $21, $41, $53; $B5C1 read
	.byte $41, $51, $51, $71, $71, $91, $91, $B1, $21, $41, $41, $51, $51, $71, $71, $91; $B5D1 read
	.byte $01, $11, $21, $31, $41, $51, $61, $71, $91, $71, $41, $01, $91, $71, $41, $01; $B5E1 read
	.byte $51, $73, $91, $21, $43, $51, $E4, $71, $91, $B1, $E3, $01, $21, $41, $51, $71; $B5F1 read
	.byte $0F, $FE, $FF, $2B, $95                                 ; $B601 read
	.byte $FD                                                     ; $B606 unread
	.byte $EA, $04, $D5, $70, $02, $12, $E3, $01, $E4, $41, $E3, $21, $E4, $41, $E3, $41; $B607 read
	.byte $E4, $41, $E3, $51, $E4, $41, $51, $C1, $41, $71, $41, $C1, $41, $C1, $E3, $21; $B617 read
	.byte $E4, $B1, $71, $41, $91, $41, $B1, $41, $E3, $01, $C1, $E4, $71, $C1, $71, $C1; $B627 read
	.byte $71, $C1, $E3, $45, $91, $E2, $05, $E3, $91, $41, $C1, $71, $C1, $B1, $C1, $71; $B637 read
	.byte $C1, $E4, $41, $41, $E3, $41, $E4, $41, $41, $41, $E3, $41, $E4, $41, $E3, $01; $B647 read
	.byte $C1, $41, $C1, $51, $C1, $71, $C1, $E4, $71, $C1, $71, $C1, $71, $C1, $E3, $21; $B657 read
	.byte $41, $21, $21, $41, $41, $51, $51, $71, $21, $41, $01, $21, $21, $41, $41, $51; $B667 read
	.byte $01, $C1, $21, $C1, $41, $C1, $C1, $C1, $E4, $91, $E3, $41, $01, $41, $E4, $91; $B677 read
	.byte $E3, $41, $01, $41, $21, $41, $51, $71, $E4, $B1, $E3, $01, $21, $41, $21, $C1; $B687 read
	.byte $E4, $71, $C1, $E3, $21, $C1, $21, $41, $E4, $01, $41, $71, $E3, $01, $41, $71; $B697 read
	.byte $E2, $01, $E3, $71, $21, $E4, $71, $B1, $E3, $01, $21, $41, $53, $41, $51, $51; $B6A7 read
	.byte $71, $71, $91, $91, $B1, $21, $41, $41, $51, $51, $71, $71, $91, $01, $11, $21; $B6B7 read
	.byte $31, $41, $51, $61, $71, $91, $41, $03, $E4, $91, $E3, $01, $41, $71, $51, $41; $B6C7 read
	.byte $21, $41, $E4, $71, $91, $E3, $41, $21, $E4, $71, $51, $41, $21, $71, $51, $41; $B6D7 read
	.byte $21, $E3, $03, $E4, $41, $71, $E3, $05, $E4, $71, $FE, $FF, $07, $96; $B6E7 read
	.byte $FD                                                     ; $B6F5 unread
	.byte $EA, $04, $D5, $02, $E3, $01, $C1, $41, $C1, $41, $C1, $21, $C1, $21, $C1, $41; $B6F6 read
	.byte $C1, $41, $C1, $41, $C1, $21, $C1, $41, $C1, $41, $C1, $41, $C1, $01, $C1, $01; $B706 read
	.byte $01, $01, $C1, $01, $01, $41, $C1, $91, $C1, $41, $C1, $91, $C1, $41, $C1, $71; $B716 read
	.byte $71, $41, $C1, $C1, $41, $41, $C1, $41, $C1, $41, $C1, $41, $C1, $01, $C1, $41; $B726 read
	.byte $C1, $51, $C1, $71, $C1, $71, $C1, $71, $C1, $71, $C1, $71, $C1, $41, $C1, $41; $B736 read
	.byte $C1, $41, $C1, $C1, $41, $21, $C1, $21, $C1, $41, $C1, $41, $C1, $01, $C1, $21; $B746 read
	.byte $C1, $41, $C1, $01, $01, $41, $C1, $41, $C1, $41, $C1, $41, $C1, $21, $C1, $21; $B756 read
	.byte $C1, $41, $C1, $71, $C1, $21, $C1, $71, $C1, $21, $C1, $21, $C1, $01, $C1, $41; $B766 read
	.byte $C1, $71, $C1, $41, $C1, $21, $C1, $21, $C1, $21, $C1, $21, $C1, $41, $C1, $21; $B776 read
	.byte $C1, $41, $C1, $51, $C1, $21, $C1, $41, $C1, $21, $C1, $41, $C1, $01, $C1, $21; $B786 read
	.byte $C1, $41, $C1, $21, $C1, $41, $C1, $41, $C1, $41, $C1, $41, $41, $51, $41, $21; $B796 read
	.byte $41, $71, $C1, $41, $C1, $71, $51, $41, $21, $71, $51, $41, $21, $01, $C1, $01; $B7A6 read
	.byte $C1, $01, $01, $C1, $01, $FE, $FF, $F6, $96             ; $B7B6 read
	.byte $FD                                                     ; $B7BF unread
	.byte $02, $00, $CA, $97, $01, $BF, $98, $02, $A9, $99, $E9, $30, $EA, $04, $D5, $70; $B7C0 read
	.byte $02, $12, $E4, $41, $71, $21, $51, $41, $C1, $41, $C1, $E3, $21, $C1, $01, $C1; $B7D0 read
	.byte $E4, $71, $71, $E3, $21, $21, $21, $20, $40, $51, $40, $20, $E4, $B1, $B0, $E3; $B7E0 read
	.byte $00, $21, $C1, $E4, $70, $70, $70, $70, $E3, $40, $40, $40, $40, $20, $20, $20; $B7F0 read
	.byte $20, $01, $C1, $E2, $01, $E3, $B1, $91, $C1, $71, $51, $41, $C1, $91, $71, $51; $B800 read
	.byte $C1, $41, $C1                                           ; $B810 read
dat_B813:
	.byte $41                                                     ; $B813 read
dat_B814:
	.byte $C1                                                     ; $B814 read
dat_B815:
	.byte $51                                                     ; $B815 read
dat_B816:
	.byte $20                                                     ; $B816 read
dat_B817:
	.byte $50                                                     ; $B817 read
dat_B818:
	.byte $41, $C1, $41, $00, $40, $21, $C1, $E4, $71, $91, $B1, $71, $E3, $07, $20; $B818 read
dat_B827:
	.byte $40                                                     ; $B827 read
dat_B828:
	.byte $20                                                     ; $B828 read
dat_B829:
	.byte $40                                                     ; $B829 read
dat_B82A:
	.byte $51                                                     ; $B82A read
dat_B82B:
	.byte $51                                                     ; $B82B read
dat_B82C:
	.byte $E4                                                     ; $B82C read
dat_B82D:
	.byte $B0, $E3, $00, $E4, $B0, $E3, $00, $21, $21, $E4, $70, $E3, $70, $E4, $70, $E3; $B82D read
	.byte $70, $40, $E2, $40, $E3, $40, $E2, $00, $E3, $20, $20, $20, $10, $01, $C1, $E2; $B83D read
	.byte $01, $E3, $B1, $90, $70, $91, $71, $51, $40, $50, $71, $90, $50, $40, $20, $51; $B84D read
	.byte $C1, $40, $00, $E4, $B0, $E3, $00, $41, $C1, $51, $C0, $50, $41, $C0, $40, $21; $B85D read
	.byte $C0, $20, $E4, $B1, $C1, $71, $91, $B1, $71, $E3, $07, $E4, $70, $E3, $70, $E4; $B86D read
	.byte $70, $E3, $70, $40, $E2, $40, $E3, $40, $E2, $00, $E3, $20, $20, $20, $10, $01; $B87D read
	.byte $C1, $E2, $01, $E3, $B1, $90, $70, $91, $71, $51, $40, $50, $71, $90, $50, $40; $B88D read
	.byte $20, $51, $C1, $40, $00, $E4, $B0, $E3, $00, $41, $C1, $51, $C0, $50, $41, $C0; $B89D read
	.byte $40, $21, $C0, $20, $E4, $B1, $C1, $71, $91, $B1, $71, $E3, $07, $FE, $FF, $CA; $B8AD read
	.byte $97                                                     ; $B8BD read
	.byte $FD                                                     ; $B8BE unread
	.byte $EA, $04, $D5, $70, $02, $12, $E3, $70, $00, $20, $40, $51, $C1, $90, $C0, $80; $B8BF read
	.byte $C0, $70, $C0, $60, $C0, $50, $E4, $B0, $E3, $00, $20, $41, $C1, $20, $40, $00; $B8CF read
	.byte $20, $50, $70, $40, $50, $50, $80, $50, $80, $50, $90, $50, $90, $20, $40, $20; $B8DF read
	.byte $40, $50, $70, $50, $70, $0B, $E4, $01, $21, $E3, $40, $40, $40, $00, $51, $40; $B8EF read
	.byte $50, $20, $20, $20, $E4, $B0, $E3, $41, $20, $40, $00, $E4, $91, $E3, $00, $50; $B8FF read
	.byte $21, $50, $80, $41, $80, $90, $C0, $90, $C0, $50, $50, $50, $C0, $71, $50, $70; $B90F read
	.byte $40, $40, $40, $00, $51, $40, $50, $20, $20, $20, $E4, $B0, $E3, $41, $20, $00; $B91F read
	.byte $07, $E4, $71, $71, $E3, $21, $51, $E4, $71, $71, $E3, $51, $21, $0B, $00, $20; $B92F read
	.byte $40, $50, $70, $70, $70, $40, $91, $70, $90, $20, $20, $20, $E4, $B0, $E3, $71; $B93F read
	.byte $50, $70, $E4, $91, $E3, $01, $51, $91, $41, $C1, $C1, $41, $20, $50, $91, $41; $B94F read
	.byte $C1, $20, $50, $71, $21, $E4, $71, $E3, $20, $20, $20, $E4, $B0, $E3, $41, $21; $B95F read
	.byte $07, $0B, $00, $20, $40, $50, $70, $70, $70, $40, $91, $70, $90, $20, $20, $20; $B96F read
	.byte $E4, $B0, $E3, $71, $50, $70, $E4, $91, $E3, $01, $51, $91, $41, $C1, $C1, $41; $B97F read
	.byte $20, $50, $91, $41, $C1, $20, $50, $71, $21, $E4, $71, $E3, $20, $20, $20, $E4; $B98F read
	.byte $B0, $E3, $41, $21, $07, $FE, $FF, $BF, $98             ; $B99F read
	.byte $FD                                                     ; $B9A8 unread
	.byte $EA, $04, $D5, $02, $E3, $71, $C1, $41, $C1, $51, $C1, $51, $C1, $21, $C1, $41; $B9A9 read
	.byte $C1, $41, $C1, $21, $C1, $51, $C1, $51, $51, $51, $C1, $51, $51, $01, $C1, $01; $B9B9 read
	.byte $C1, $01, $C1, $C1, $01, $41, $C1, $21, $C1, $21, $C1, $41, $C1, $51, $51, $21; $B9C9 read
	.byte $21, $41, $41, $41, $41, $21, $21, $21, $21, $41, $C1, $21, $C1, $21, $C1, $41; $B9D9 read
	.byte $C1, $01, $C1, $01, $01, $71, $71, $21, $C1, $71, $71, $21, $C1, $01, $C1, $41; $B9E9 read
	.byte $C1, $01, $C1, $01, $C1, $41, $C1, $41, $C1, $21, $C1, $21, $C1, $51, $C1, $51; $B9F9 read
	.byte $C1, $41, $C1, $41, $C1, $21, $C1, $41, $C1, $21, $C1, $21, $21, $71, $C1, $71; $BA09 read
	.byte $C1, $01, $C1, $01, $C1, $01, $C1, $41, $C1, $01, $C1, $01, $C1, $41, $C1, $41; $BA19 read
	.byte $C1, $21, $C1, $21, $C1, $51, $C1, $51, $C1, $41, $C1, $41, $C1, $21, $C1, $41; $BA29 read
	.byte $C1, $21, $C1, $21, $21, $71, $C1, $71, $C1, $01, $C1, $01, $C1, $FE, $FF, $A9; $BA39 read
	.byte $99                                                     ; $BA49 read
	.byte $FD                                                     ; $BA4A unread
	.byte $02, $00, $55, $9A, $01, $0C, $9B, $02, $95, $9B, $E9, $30, $EA, $04, $D6, $70; $BA4B read
	.byte $02, $12, $E4, $70, $50, $40, $20, $70, $50, $40, $20, $70, $50, $40, $20, $70; $BA5B read
	.byte $50, $40, $20, $50, $40, $20, $00, $50, $40, $20, $00, $50, $40, $20, $00, $50; $BA6B read
	.byte $40, $20, $00, $20, $30, $40, $50, $60, $70, $80, $90, $A0, $B0, $E3, $00, $20; $BA7B read
	.byte $40, $50, $40, $30, $E4, $71, $90, $70, $71, $90, $70, $51, $70, $50, $51, $70; $BA8B read
	.byte $50, $40, $40, $E5, $70, $70, $E4, $40, $40, $E5, $70, $70, $E4, $40, $40, $E5; $BA9B read
	.byte $70, $70, $E4, $40, $40, $70, $70, $90, $E3, $00, $20, $30, $40, $50, $70, $80; $BAAB read
	.byte $E4, $90, $E3, $00, $20, $30, $40, $50, $70, $80, $90, $40, $00, $E4, $B0, $90; $BABB read
	.byte $40, $00, $E5, $B0, $E4, $92, $90, $E3, $01, $E4, $91, $E3, $20, $40, $51, $50; $BACB read
	.byte $70, $91, $90, $E2, $20, $51, $E4, $90, $E3, $20, $51, $E4, $40, $70, $B0, $70; $BADB read
	.byte $B0, $E3, $40, $E4, $B0, $E3, $40, $70, $40, $70, $B0, $70, $B0, $E2, $41, $E3; $BAEB read
	.byte $91, $90, $90, $91, $90, $90, $41, $40, $40, $41, $40, $40, $FE, $FF, $55, $9A; $BAFB read
	.byte $FD                                                     ; $BB0B unread
	.byte $EA, $04, $D6, $70, $02, $12, $E2, $02, $E3, $70, $41, $C1, $71, $C1, $71, $C1; $BB0C read
	.byte $52, $40, $21, $C1, $91, $C1, $91, $91, $E4, $20, $30, $40, $50, $60, $70, $80; $BB1C read
	.byte $90, $A0, $B0, $E3, $00, $20, $40, $50, $40, $30, $E4, $71, $90, $70, $71, $90; $BB2C read
	.byte $70, $51, $70, $50, $51, $70, $50, $E3, $01, $71, $41, $E2, $01, $E3, $71, $41; $BB3C read
	.byte $E2, $01, $E3, $41, $E4, $90, $E3, $00, $20, $30, $40, $50, $70, $80, $E4, $90; $BB4C read
	.byte $E3, $00, $20, $30, $40, $50, $70, $80, $92, $40, $02, $E4, $B0, $92, $90, $E3; $BB5C read
	.byte $01, $E4, $91, $91, $E3, $21, $51, $91, $E2, $21, $21, $21, $21, $42, $40, $71; $BB6C read
	.byte $41, $E3, $B1, $71, $41, $C1, $01, $00, $00, $41, $40, $40, $E4, $91, $90, $90; $BB7C read
	.byte $E3, $01, $00, $00, $FE, $FF, $0C, $9B                  ; $BB8C read
	.byte $FD                                                     ; $BB94 unread
	.byte $EA, $04, $D6, $02, $E3, $72, $70, $71, $71, $72, $70, $71, $C1, $51, $C1, $21; $BB95 read
	.byte $C1, $51, $C1, $71, $21, $71, $C1, $21, $C1, $41, $C1, $51, $C1, $41, $C1, $41; $BBA5 read
	.byte $C1, $21, $C1, $21, $C1, $01, $C1, $41, $C1, $01, $C1, $41, $C1, $42, $40, $21; $BBB5 read
	.byte $C1, $41, $C1, $41, $C1, $41, $C1, $41, $C1, $41, $41, $C1, $41, $21, $C1, $21; $BBC5 read
	.byte $21, $21, $C1, $21, $C1, $41, $C1, $C1, $41, $41, $C1, $C1, $41, $91, $C1, $C1; $BBD5 read
	.byte $91, $91, $C1, $C1, $91, $FE, $FF, $95, $9B             ; $BBE5 read
	.byte $FD                                                     ; $BBEE unread
	.byte $00, $04, $F3, $9B, $01, $70, $88, $B0, $64, $B0, $15, $B0, $59; $BBEF read
	.byte $B0, $11, $FB, $B0, $50, $FE, $04, $FB, $B0, $15, $FE, $03, $FB, $B0, $64, $FE; $BBFC unread
	.byte $04, $FF                                                ; $BC0C unread
	.byte $00, $05, $12, $9C, $01, $FB, $EE, $EF, $FE, $02, $01, $EF, $F8, $EF, $EC, $EB; $BC0E read
	.byte $00, $00, $EB, $EB, $EB, $02, $DB, $CD, $BC, $AB, $9B, $BB, $7B, $6B, $03, $5B; $BC1E read
	.byte $4B, $3C, $2C, $1B, $FF, $01, $04                       ; $BC2E read
	.byte $3A, $9C                                                ; $BC35 unread
	.byte $05, $6A, $9C                                           ; $BC37 read
	.byte $01, $70, $A2, $FB, $F3, $BA, $83, $97, $53, $37, $23, $17, $FE, $18, $FB, $B3; $BC3A unread
	.byte $8A, $33, $37, $23, $27, $13, $27, $FE, $03, $FB, $73, $8A, $33, $37, $23, $27; $BC4A unread
	.byte $13, $27, $FE, $03, $FB, $43, $8A, $33, $37, $23, $27, $13, $27, $FE, $03, $FF; $BC5A unread
	.byte $02, $FB, $6E, $5E, $FE, $03, $02, $FB, $EA, $EF, $FE, $02, $0A, $EE, $01, $EF; $BC6A read
	.byte $02, $FB, $EA, $EF, $FE, $04, $0A, $ED, $01, $EF, $0A, $ED, $ED, $03, $FB, $E9; $BC7A read
	.byte $EF, $FE, $04, $0A, $ED, $01, $EF, $03, $EA, $EF, $0A, $ED, $01, $EF, $07, $EC; $BC8A read
	.byte $EB, $DB, $CB, $BB, $AB, $9B, $8B, $7B, $6B, $5C, $4B, $3B, $2C, $1C, $FF, $00; $BC9A read
	.byte $04, $AD, $9C, $03, $33, $83, $64, $33, $B1, $7D, $70, $7F, $50, $5F, $40, $5F; $BCAA read
	.byte $30, $5F, $00, $FF, $00, $04, $C2, $9C, $0F, $10, $AA, $F0, $EF, $FF; $BCBA read
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BCC8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BCD8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BCE8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BCF8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BD08 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BD18 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BD28 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BD38 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BD48 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BD58 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BD68 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BD78 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BD88 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BD98 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BDA8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BDB8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BDC8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BDD8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BDE8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BDF8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BE08 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BE18 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BE28 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BE38 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BE48 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BE58 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BE68 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BE78 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BE88 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BE98 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BEA8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BEB8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BEC8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BED8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BEE8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BEF8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BF08 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BF18 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BF28 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BF38 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BF48 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BF58 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BF68 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BF78 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BF88 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BF98 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BFA8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BFB8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BFC8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BFD8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BFE8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00                  ; $BFF8 unread

; ROM chunk $04  file offset $04010-$0500F  mapped at $C000-$CFFF
; fixed bank (4K slot $C000 is never switched)
; coverage: 3110 code bytes (2643 seen executing), 309 data bytes read, 0 gfx, 674 never touched


RunModule:  ; load module $44 (gfx lists, palette), then call its init and main
	sei                         ; $C000
	jsr ClearOAM                ; $C001
	jsr SelectBank0             ; $C004
	ldy module                  ; $C007
	lda $8000,y                 ; $C009
	sta module_bank             ; $C00C
	sta $41                     ; $C00E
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
	sta $17                     ; $C02E
	jsr SelectModuleBank        ; $C030
	jmp (ptr16)                 ; $C033
	.byte $EA                                                     ; $C036 unread
	jsr sub_F91F                ; $C037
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
	sta $17                     ; $C04F
	jsr SelectModuleBank        ; $C051
	jmp (ptr16)                 ; $C054
	.byte $EA                                                     ; $C057 unread
	jsr sub_F982                ; $C058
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
loc_C06B:
	pla                         ; $C06B
	sta $1A                     ; $C06C
	pla                         ; $C06E
	sta $1B                     ; $C06F
	lda #$00                    ; $C071
	sta $1C                     ; $C073
	lda #$03                    ; $C075
	sta $1D                     ; $C077
	lda #$3F                    ; $C079
	sta $1E                     ; $C07B
	lda #$00                    ; $C07D
	sta $1F                     ; $C07F
	jmp CopyBytesAddBrightness  ; $C081

LoadModuleGfxA:  ; DMA list A (nametable)
	jsr SelectBank0             ; $C084
	lda module                  ; $C087
	asl a                       ; $C089
	tay                         ; $C08A
	lda $800F,y                 ; $C08B
	sta ptr16                   ; $C08E
	lda $8010,y                 ; $C090
	sta $17                     ; $C093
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
	sta $17                     ; $C0AB
	jsr SelectModuleBank        ; $C0AD
	jsr RunDMAList              ; $C0B0
	rts                         ; $C0B3

GameMain:
	jsr sub_E1EF                ; $C0B4
loc_C0B7:
	jsr sub_E1F3                ; $C0B7
	jsr InitGame                ; $C0BA
	jsr LoadStage               ; $C0BD
	jsr sub_C721                ; $C0C0
	lda #$04                    ; $C0C3
	sta $0380                   ; $C0C5
	jsr sub_F91F                ; $C0C8
	jsr sub_C54A                ; $C0CB
	lda #$00                    ; $C0CE
	sta $31                     ; $C0D0
	lda nmi_flags               ; $C0D2
	and #$7F                    ; $C0D5
	sta nmi_flags               ; $C0D7

GameLoop:
	jsr sub_C586                ; $C0DA
	jsr sub_C74D                ; $C0DD
	lda $098E                   ; $C0E0
	beq loc_C0E8                ; $C0E3
	jsr sub_F8B5                ; $C0E5
loc_C0E8:
	jsr sub_C55D                ; $C0E8
	jsr sub_C2E8                ; $C0EB
	lda #$00                    ; $C0EE
	sta spr_count               ; $C0F0
	sta $01C0                   ; $C0F2
	jsr AdvanceOAMRotation      ; $C0F5
	jsr sub_C578                ; $C0F8
	jsr sub_D26B                ; $C0FB
	jsr HideRemainingSprites    ; $C0FE
	jsr sub_C747                ; $C101
	jsr sub_D667                ; $C104
	jsr sub_C749                ; $C107
	jsr sub_C748                ; $C10A
	jsr sub_E04D                ; $C10D
	jsr sub_C673                ; $C110
	jsr sub_C58C                ; $C113
	jsr sub_DC22                ; $C116
	lda nmi_flags               ; $C119
	ora #$80                    ; $C11C
	sta nmi_flags               ; $C11E
	lda $31                     ; $C121
	bne loc_C128                ; $C123
	jmp GameLoop                ; $C125
loc_C128:
	lda #$00                    ; $C128
	sta $09A1                   ; $C12A
	sta $09A0                   ; $C12D
	sta $31                     ; $C130
	jsr sub_D707                ; $C132
	lda #$FE                    ; $C135
	sta $18CD                   ; $C137
	jsr sub_E5D6                ; $C13A
	jsr sub_F982                ; $C13D
	lda #$00                    ; $C140
	sta scroll_x                ; $C142
	sta scroll_y                ; $C144
	lda $09A4                   ; $C146
	beq loc_C152                ; $C149
	lda #$02                    ; $C14B
	sta module                  ; $C14D
	jsr RunModule               ; $C14F
loc_C152:
	lda #$01                    ; $C152
	sta module                  ; $C154
	jsr RunModule               ; $C156
	jsr sub_D25F                ; $C159  ; (not seen executing)
	lda $099D                   ; $C15C  ; (not seen executing)
	beq loc_C16E                ; $C15F  ; (not seen executing)
	lda $099E                   ; $C161  ; (not seen executing)
	cmp #$00                    ; $C164  ; (not seen executing)
	bne loc_C16E                ; $C166  ; (not seen executing)
	inc $099E                   ; $C168  ; (not seen executing)
	jmp loc_C0B7                ; $C16B  ; (not seen executing)
loc_C16E:
	jsr sub_ED68                ; $C16E  ; (not seen executing)
	lda #$00                    ; $C171  ; (not seen executing)
	sta PPUCTRL                 ; $C173  ; (not seen executing)
	ldx #$FF                    ; $C176  ; (not seen executing)
	txs                         ; $C178  ; (not seen executing)
	jmp loc_E575                ; $C179  ; (not seen executing)

SelectStageBank:
	lda $33                     ; $C17C
	jmp SetPrgBank              ; $C17E

LoadStagePalette:
	jsr SelectStageBank         ; $C181
	lda $09                     ; $C184
	pha                         ; $C186
	lda $08                     ; $C187
	pha                         ; $C189
	jmp loc_C06B                ; $C18A

LoadStageGfx:
	jsr SelectStageBank         ; $C18D
	lda $06                     ; $C190
	sta ptr16                   ; $C192
	lda $07                     ; $C194
	sta $17                     ; $C196
	jsr RunDMAList              ; $C198
	rts                         ; $C19B

ReadStageMapHeader:
	jsr SelectStageBank         ; $C19C
	ldy #$00                    ; $C19F
	lda ($00),y                 ; $C1A1
	sta $64                     ; $C1A3
	iny                         ; $C1A5
	lda ($00),y                 ; $C1A6
	sta $65                     ; $C1A8
	lda $00                     ; $C1AA
	clc                         ; $C1AC
	adc #$02                    ; $C1AD
	sta $00                     ; $C1AF
	lda $01                     ; $C1B1
	adc #$00                    ; $C1B3
	sta $01                     ; $C1B5
	rts                         ; $C1B7

sub_C1B8:
	jsr sub_C2CE                ; $C1B8
	lda #$20                    ; $C1BB
	sta $0408                   ; $C1BD
	lda $0400                   ; $C1C0
	sta $0404                   ; $C1C3
	lda $0401                   ; $C1C6
	sta $0405                   ; $C1C9
loc_C1CC:
	lda #$20                    ; $C1CC
	sta $0407                   ; $C1CE
	lda $0404                   ; $C1D1
	sta $0400                   ; $C1D4
	lda $0405                   ; $C1D7
	sta $0401                   ; $C1DA
	jsr sub_C514                ; $C1DD
loc_C1E0:
	jsr sub_C28F                ; $C1E0
	jsr sub_C22A                ; $C1E3
	jsr sub_C42D                ; $C1E6
	jsr sub_C530                ; $C1E9
	dec $0407                   ; $C1EC
	beq loc_C205                ; $C1EF
	lda $0400                   ; $C1F1
	clc                         ; $C1F4
	adc #$08                    ; $C1F5
	sta $0400                   ; $C1F7
	lda $0401                   ; $C1FA
	adc #$00                    ; $C1FD
	sta $0401                   ; $C1FF
	jmp loc_C1E0                ; $C202
loc_C205:
	lda #$01                    ; $C205
	sta $0425                   ; $C207
	jsr sub_C472                ; $C20A
	jsr sub_F914                ; $C20D
	dec $0408                   ; $C210
	beq loc_C229                ; $C213
	lda $0402                   ; $C215
	clc                         ; $C218
	adc #$08                    ; $C219
	sta $0402                   ; $C21B
	lda $0403                   ; $C21E
	adc #$00                    ; $C221
	sta $0403                   ; $C223
	jmp loc_C1CC                ; $C226
loc_C229:
	rts                         ; $C229

sub_C22A:
	lda #$00                    ; $C22A
	sta $1B                     ; $C22C
	lda $0406                   ; $C22E
	sta $1A                     ; $C231
	asl $1A                     ; $C233
	rol $1B                     ; $C235
	asl $1A                     ; $C237
	rol $1B                     ; $C239
	asl $1A                     ; $C23B
	rol $1B                     ; $C23D
	lda $04                     ; $C23F
	clc                         ; $C241
	adc $1A                     ; $C242
	sta $1A                     ; $C244
	lda $05                     ; $C246
	adc $1B                     ; $C248
	sta $1B                     ; $C24A
	lda #$10                    ; $C24C
	sta $1C                     ; $C24E
	lda #$04                    ; $C250
	sta $1D                     ; $C252
	lda #$07                    ; $C254
	sta $1E                     ; $C256
	lda #$00                    ; $C258
	sta $1F                     ; $C25A
	sta brightness              ; $C25C
	jsr CopyBytesAddBrightness  ; $C25F
	rts                         ; $C262

sub_C263:
	lda #$40                    ; $C263  ; (not seen executing)
	sta $70                     ; $C265  ; (not seen executing)
	lda $0402                   ; $C267  ; (not seen executing)
	lsr a                       ; $C26A  ; (not seen executing)
	lsr a                       ; $C26B  ; (not seen executing)
	lsr a                       ; $C26C  ; (not seen executing)
	sta $74                     ; $C26D  ; (not seen executing)
	jsr sub_FCDC                ; $C26F  ; (not seen executing)
	lda $78                     ; $C272  ; (not seen executing)
	sta $1A                     ; $C274  ; (not seen executing)
	lda $79                     ; $C276  ; (not seen executing)
	ora #$20                    ; $C278  ; (not seen executing)
	sta $1B                     ; $C27A  ; (not seen executing)
	lda $0400                   ; $C27C  ; (not seen executing)
	lsr a                       ; $C27F  ; (not seen executing)
	lsr a                       ; $C280  ; (not seen executing)
	lsr a                       ; $C281  ; (not seen executing)
	asl a                       ; $C282  ; (not seen executing)
	clc                         ; $C283  ; (not seen executing)
	adc $1A                     ; $C284  ; (not seen executing)
	sta $1A                     ; $C286  ; (not seen executing)
	lda $1B                     ; $C288  ; (not seen executing)
	adc #$00                    ; $C28A  ; (not seen executing)
	sta $1B                     ; $C28C  ; (not seen executing)
	rts                         ; $C28E  ; (not seen executing)

sub_C28F:
	lda $64                     ; $C28F
	sta $70                     ; $C291
	lda $0403                   ; $C293
	sta $74                     ; $C296
	jsr sub_FCDC                ; $C298
	lda $78                     ; $C29B
	clc                         ; $C29D
	adc $0401                   ; $C29E
	tay                         ; $C2A1
	lda $02                     ; $C2A2
	sta $1A                     ; $C2A4
	lda $03                     ; $C2A6
	clc                         ; $C2A8
	adc ($00),y                 ; $C2A9
	sta $1B                     ; $C2AB
	lda #$10                    ; $C2AD
	sta $70                     ; $C2AF
	lda $0402                   ; $C2B1
	lsr a                       ; $C2B4
	lsr a                       ; $C2B5
	lsr a                       ; $C2B6
	lsr a                       ; $C2B7
	sta $74                     ; $C2B8
	jsr sub_FCDC                ; $C2BA
	lda $0400                   ; $C2BD
	lsr a                       ; $C2C0
	lsr a                       ; $C2C1
	lsr a                       ; $C2C2
	lsr a                       ; $C2C3
	clc                         ; $C2C4
	adc $78                     ; $C2C5
	tay                         ; $C2C7
	lda ($1A),y                 ; $C2C8
	sta $0406                   ; $C2CA
	rts                         ; $C2CD

sub_C2CE:
	lda scroll_x                ; $C2CE
	sta $0400                   ; $C2D0
	lda $61                     ; $C2D3
	sta $0401                   ; $C2D5
	lda scroll_y                ; $C2D8
	sec                         ; $C2DA
	sbc #$08                    ; $C2DB
	sta $0402                   ; $C2DD
	lda $63                     ; $C2E0
	sbc #$00                    ; $C2E2
	sta $0403                   ; $C2E4
	rts                         ; $C2E7

sub_C2E8:
	jsr sub_C545                ; $C2E8
	lda $0421                   ; $C2EB
	and #$7F                    ; $C2EE
	ora $0420                   ; $C2F0
	beq loc_C30A                ; $C2F3
	jsr sub_C34C                ; $C2F5  ; (not seen executing)
	lda $0420                   ; $C2F8  ; (not seen executing)
	sec                         ; $C2FB  ; (not seen executing)
	sbc $0424                   ; $C2FC  ; (not seen executing)
	sta $0420                   ; $C2FF  ; (not seen executing)
	lda $0421                   ; $C302  ; (not seen executing)
	sbc #$00                    ; $C305  ; (not seen executing)
	sta $0421                   ; $C307  ; (not seen executing)
loc_C30A:
	lda $0423                   ; $C30A
	and #$7F                    ; $C30D
	ora $0422                   ; $C30F
	beq loc_C329                ; $C312
	jsr sub_C359                ; $C314
	lda $0422                   ; $C317
	sec                         ; $C31A
	sbc $0424                   ; $C31B
	sta $0422                   ; $C31E
	lda $0423                   ; $C321
	sbc #$00                    ; $C324
	sta $0423                   ; $C326
loc_C329:
	jsr sub_C32D                ; $C329
	rts                         ; $C32C

sub_C32D:
	jsr sub_C334                ; $C32D
	jsr sub_C340                ; $C330
	rts                         ; $C333

sub_C334:
	lda $041A                   ; $C334
	cmp $041C                   ; $C337
	beq loc_C33F                ; $C33A
	jsr sub_C3BE                ; $C33C  ; (not seen executing)
loc_C33F:
	rts                         ; $C33F

sub_C340:
	lda $041B                   ; $C340
	cmp $041D                   ; $C343
	beq loc_C34B                ; $C346
	jsr sub_C4A4                ; $C348
loc_C34B:
	rts                         ; $C34B

sub_C34C:
	lda $0421                   ; $C34C  ; (not seen executing)
	bmi loc_C355                ; $C34F  ; (not seen executing)
	jsr sub_C366                ; $C351  ; (not seen executing)
	rts                         ; $C354  ; (not seen executing)
loc_C355:
	jsr sub_C37C                ; $C355  ; (not seen executing)
	rts                         ; $C358  ; (not seen executing)

sub_C359:
	lda $0423                   ; $C359
	bmi loc_C362                ; $C35C
	jsr sub_C392                ; $C35E  ; (not seen executing)
	rts                         ; $C361  ; (not seen executing)
loc_C362:
	jsr sub_C3A8                ; $C362
	rts                         ; $C365

sub_C366:
	lda scroll_x                ; $C366  ; (not seen executing)
	clc                         ; $C368  ; (not seen executing)
	adc $0424                   ; $C369  ; (not seen executing)
	sta scroll_x                ; $C36C  ; (not seen executing)
	lda $61                     ; $C36E  ; (not seen executing)
	adc #$00                    ; $C370  ; (not seen executing)
	sta $61                     ; $C372  ; (not seen executing)
	lda scroll_x                ; $C374  ; (not seen executing)
	and #$F8                    ; $C376  ; (not seen executing)
	sta $041A                   ; $C378  ; (not seen executing)
	rts                         ; $C37B  ; (not seen executing)

sub_C37C:
	lda scroll_x                ; $C37C  ; (not seen executing)
	sec                         ; $C37E  ; (not seen executing)
	sbc $0424                   ; $C37F  ; (not seen executing)
	sta scroll_x                ; $C382  ; (not seen executing)
	lda $61                     ; $C384  ; (not seen executing)
	sbc #$00                    ; $C386  ; (not seen executing)
	sta $61                     ; $C388  ; (not seen executing)
	lda scroll_x                ; $C38A  ; (not seen executing)
	and #$F8                    ; $C38C  ; (not seen executing)
	sta $041A                   ; $C38E  ; (not seen executing)
	rts                         ; $C391  ; (not seen executing)

sub_C392:
	lda scroll_y                ; $C392  ; (not seen executing)
	clc                         ; $C394  ; (not seen executing)
	adc $0424                   ; $C395  ; (not seen executing)
	sta scroll_y                ; $C398  ; (not seen executing)
	lda $63                     ; $C39A  ; (not seen executing)
	adc #$00                    ; $C39C  ; (not seen executing)
	sta $63                     ; $C39E  ; (not seen executing)
	lda scroll_y                ; $C3A0  ; (not seen executing)
	and #$F8                    ; $C3A2  ; (not seen executing)
	sta $041B                   ; $C3A4  ; (not seen executing)
	rts                         ; $C3A7  ; (not seen executing)

sub_C3A8:
	lda scroll_y                ; $C3A8
	sec                         ; $C3AA
	sbc $0424                   ; $C3AB
	sta scroll_y                ; $C3AE
	lda $63                     ; $C3B0
	sbc #$00                    ; $C3B2
	sta $63                     ; $C3B4
	lda scroll_y                ; $C3B6
	and #$F8                    ; $C3B8
	sta $041B                   ; $C3BA
	rts                         ; $C3BD

sub_C3BE:
	lda $041A                   ; $C3BE  ; (not seen executing)
	sta $041C                   ; $C3C1  ; (not seen executing)
	lda $0421                   ; $C3C4  ; (not seen executing)
	bpl loc_C3CD                ; $C3C7  ; (not seen executing)
	jsr sub_C3E3                ; $C3C9  ; (not seen executing)
	rts                         ; $C3CC  ; (not seen executing)
loc_C3CD:
	jsr sub_C3D1                ; $C3CD  ; (not seen executing)
	rts                         ; $C3D0  ; (not seen executing)

sub_C3D1:
	lda scroll_x                ; $C3D1  ; (not seen executing)
	clc                         ; $C3D3  ; (not seen executing)
	adc #$F8                    ; $C3D4  ; (not seen executing)
	sta $0400                   ; $C3D6  ; (not seen executing)
	lda $61                     ; $C3D9  ; (not seen executing)
	adc #$00                    ; $C3DB  ; (not seen executing)
	sta $0401                   ; $C3DD  ; (not seen executing)
	jmp loc_C3ED                ; $C3E0  ; (not seen executing)

sub_C3E3:
	lda scroll_x                ; $C3E3  ; (not seen executing)
	sta $0400                   ; $C3E5  ; (not seen executing)
	lda $61                     ; $C3E8  ; (not seen executing)
	sta $0401                   ; $C3EA  ; (not seen executing)
loc_C3ED:
	lda scroll_y                ; $C3ED  ; (not seen executing)
	sta $0402                   ; $C3EF  ; (not seen executing)
	lda $63                     ; $C3F2  ; (not seen executing)
	sta $0403                   ; $C3F4  ; (not seen executing)
	jmp loc_C400                ; $C3F7  ; (not seen executing)
loc_C3FA:
	lda #$01                    ; $C3FA  ; (not seen executing)
	sta $0426                   ; $C3FC  ; (not seen executing)
	rts                         ; $C3FF  ; (not seen executing)
loc_C400:
	lda #$20                    ; $C400  ; (not seen executing)
	sta $0408                   ; $C402  ; (not seen executing)
loc_C405:
	jsr sub_C28F                ; $C405  ; (not seen executing)
	jsr sub_C22A                ; $C408  ; (not seen executing)
	jsr sub_C42D                ; $C40B  ; (not seen executing)
	jsr sub_C263                ; $C40E  ; (not seen executing)
	jsr sub_C451                ; $C411  ; (not seen executing)
	dec $0408                   ; $C414  ; (not seen executing)
	beq loc_C3FA                ; $C417  ; (not seen executing)
	lda $0402                   ; $C419  ; (not seen executing)
	clc                         ; $C41C  ; (not seen executing)
	adc #$08                    ; $C41D  ; (not seen executing)
	sta $0402                   ; $C41F  ; (not seen executing)
	lda $0403                   ; $C422  ; (not seen executing)
	adc #$00                    ; $C425  ; (not seen executing)
	sta $0403                   ; $C427  ; (not seen executing)
	jmp loc_C405                ; $C42A  ; (not seen executing)

sub_C42D:
	lda $0400                   ; $C42D
	and #$08                    ; $C430
	lsr a                       ; $C432
	lsr a                       ; $C433
	sta $0418                   ; $C434
	lda $0402                   ; $C437
	and #$08                    ; $C43A
	lsr a                       ; $C43C
	clc                         ; $C43D
	adc $0418                   ; $C43E
	tax                         ; $C441
	lda $0410,x                 ; $C442
	sta $0418                   ; $C445
	lda $0411,x                 ; $C448
	ora #$08                    ; $C44B
	sta $0419                   ; $C44D
	rts                         ; $C450

sub_C451:
	lda $0408                   ; $C451  ; (not seen executing)
	sec                         ; $C454  ; (not seen executing)
	sbc #$01                    ; $C455  ; (not seen executing)
	asl a                       ; $C457  ; (not seen executing)
	asl a                       ; $C458  ; (not seen executing)
	tax                         ; $C459  ; (not seen executing)
	lda $1B                     ; $C45A  ; (not seen executing)
	sta $0140,x                 ; $C45C  ; (not seen executing)
	lda $1A                     ; $C45F  ; (not seen executing)
	sta $0141,x                 ; $C461  ; (not seen executing)
	lda $0418                   ; $C464  ; (not seen executing)
	sta $0142,x                 ; $C467  ; (not seen executing)
	lda $0419                   ; $C46A  ; (not seen executing)
	sta $0143,x                 ; $C46D  ; (not seen executing)
	rts                         ; $C470  ; (not seen executing)
loc_C471:
	rts                         ; $C471

sub_C472:
	lda $0425                   ; $C472
	beq loc_C471                ; $C475
	lda #$00                    ; $C477
	sta $0425                   ; $C479
	lda #$40                    ; $C47C
	sta UM_DMASRC_LO            ; $C47E
	lda #$04                    ; $C481
	sta UM_DMASRC_HI            ; $C483
	lda $0427                   ; $C486
	sta UM_DMADST_LO            ; $C489
	lda $0428                   ; $C48C
	sta UM_DMADST_HI            ; $C48F
	lda #$3F                    ; $C492
	sta UM_DMALEN_LO            ; $C494
	lda #$00                    ; $C497
	sta UM_DMALEN_HI            ; $C499
	lda #$C0                    ; $C49C
	sta UM_DMACTRL              ; $C49E
	rts                         ; $C4A1
	.byte $60, $60                                                ; $C4A2 unread

sub_C4A4:
	lda $041B                   ; $C4A4
	sta $041D                   ; $C4A7
	lda $0423                   ; $C4AA
	bpl loc_C4B3                ; $C4AD
	jsr sub_C4C9                ; $C4AF
	rts                         ; $C4B2
loc_C4B3:
	jsr sub_C4B7                ; $C4B3  ; (not seen executing)
	rts                         ; $C4B6  ; (not seen executing)

sub_C4B7:
	lda scroll_y                ; $C4B7  ; (not seen executing)
	clc                         ; $C4B9  ; (not seen executing)
	adc #$F0                    ; $C4BA  ; (not seen executing)
	sta $0402                   ; $C4BC  ; (not seen executing)
	lda $63                     ; $C4BF  ; (not seen executing)
	adc #$00                    ; $C4C1  ; (not seen executing)
	sta $0403                   ; $C4C3  ; (not seen executing)
	jmp loc_C4D3                ; $C4C6  ; (not seen executing)

sub_C4C9:
	lda scroll_y                ; $C4C9
	sta $0402                   ; $C4CB
	lda $63                     ; $C4CE
	sta $0403                   ; $C4D0
loc_C4D3:
	lda scroll_x                ; $C4D3
	sta $0400                   ; $C4D5
	lda $61                     ; $C4D8
	sta $0401                   ; $C4DA
	jsr sub_C4E7                ; $C4DD
	rts                         ; $C4E0
loc_C4E1:
	lda #$01                    ; $C4E1
	sta $0425                   ; $C4E3
	rts                         ; $C4E6

sub_C4E7:
	jsr sub_C514                ; $C4E7
	lda #$20                    ; $C4EA
	sta $0407                   ; $C4EC
loc_C4EF:
	jsr sub_C28F                ; $C4EF
	jsr sub_C22A                ; $C4F2
	jsr sub_C42D                ; $C4F5
	jsr sub_C530                ; $C4F8
	dec $0407                   ; $C4FB
	beq loc_C4E1                ; $C4FE
	lda $0400                   ; $C500
	clc                         ; $C503
	adc #$08                    ; $C504
	sta $0400                   ; $C506
	lda $0401                   ; $C509
	adc #$00                    ; $C50C
	sta $0401                   ; $C50E
	jmp loc_C4EF                ; $C511

sub_C514:
	lda #$40                    ; $C514
	sta $70                     ; $C516
	lda $0402                   ; $C518
	lsr a                       ; $C51B
	lsr a                       ; $C51C
	lsr a                       ; $C51D
	sta $74                     ; $C51E
	jsr sub_FCDC                ; $C520
	lda $78                     ; $C523
	sta $0427                   ; $C525
	lda $79                     ; $C528
	ora #$20                    ; $C52A
	sta $0428                   ; $C52C
	rts                         ; $C52F

sub_C530:
	lda $0400                   ; $C530
	and #$F8                    ; $C533
	lsr a                       ; $C535
	lsr a                       ; $C536
	tax                         ; $C537
	lda $0418                   ; $C538
	sta $0440,x                 ; $C53B
	lda $0419                   ; $C53E
	sta $0441,x                 ; $C541
	rts                         ; $C544

sub_C545:
	lda $8D                     ; $C545
	jmp SetPrgBank              ; $C547

sub_C54A:
	jsr sub_C551                ; $C54A
	jsr sub_C6C9                ; $C54D
	rts                         ; $C550

sub_C551:
	ldy #$40                    ; $C551
loc_C553:
	lda palette_src,y           ; $C553
	sta palette_buf,y           ; $C556
	dey                         ; $C559
	bne loc_C553                ; $C55A
loc_C55C:
	rts                         ; $C55C

sub_C55D:
	ldx $099E                   ; $C55D
	lda $49,x                   ; $C560
	and #$10                    ; $C562
	beq loc_C55C                ; $C564
	lda $32                     ; $C566
	eor #$01                    ; $C568
	sta $32                     ; $C56A
	lda $32                     ; $C56C
	beq loc_C571                ; $C56E
	rts                         ; $C570
loc_C571:
	lda $09A5                   ; $C571
	sta $0424                   ; $C574
	rts                         ; $C577

sub_C578:
	lda $32                     ; $C578
	beq loc_C585                ; $C57A
	lda #$00                    ; $C57C
	sta $0424                   ; $C57E
	jsr sub_C5EB                ; $C581
	rts                         ; $C584
loc_C585:
	rts                         ; $C585

sub_C586:
	lda nmi_flags               ; $C586
	bmi sub_C586                ; $C589
	rts                         ; $C58B

sub_C58C:
	lda $099C                   ; $C58C
	bne loc_C592                ; $C58F
	rts                         ; $C591
loc_C592:
	lda $099C                   ; $C592
	sec                         ; $C595
	sbc #$01                    ; $C596
	asl a                       ; $C598
	tay                         ; $C599
	lda dat_C5A7,y              ; $C59A
	sta $27                     ; $C59D
	lda dat_C5A7+1,y            ; $C59F
	sta $28                     ; $C5A2
	jmp ($0027)                 ; $C5A4
dat_C5A7:
	.word loc_C5AD, loc_C5BD, loc_C5C9
loc_C5AD:
	lda $0312                   ; $C5AD
	sta $0352                   ; $C5B0
	lda $0316                   ; $C5B3
	sta $0356                   ; $C5B6
	dec $099C                   ; $C5B9
	rts                         ; $C5BC
loc_C5BD:
	lda #$30                    ; $C5BD
	sta $0352                   ; $C5BF
	sta $0356                   ; $C5C2
	dec $099C                   ; $C5C5
	rts                         ; $C5C8
loc_C5C9:
	lda #$16                    ; $C5C9
	sta $0352                   ; $C5CB
	sta $0356                   ; $C5CE
	dec $099C                   ; $C5D1
	rts                         ; $C5D4

InitGame:  ; lives = 4, clears score state, enables IRQs
	lda #$04                    ; $C5D5
	sta lives                   ; $C5D7
	lda #$00                    ; $C5DA
	sta stage                   ; $C5DC
	sta $0424                   ; $C5DE
	sta $099F                   ; $C5E1
	lda #$7F                    ; $C5E4
	sta UM_IRQMASK              ; $C5E6
	cli                         ; $C5E9
	rts                         ; $C5EA

sub_C5EB:
	ldx #$03                    ; $C5EB
	lda #$60                    ; $C5ED
	sta $25                     ; $C5EF
	lda #$6C                    ; $C5F1
	sta $26                     ; $C5F3
	lda #$96                    ; $C5F5
	jsr sub_C63D                ; $C5F7
	lda #$60                    ; $C5FA
	sta $25                     ; $C5FC
	lda #$74                    ; $C5FE
	sta $26                     ; $C600
	lda #$98                    ; $C602
	jsr sub_C63D                ; $C604
	lda #$60                    ; $C607
	sta $25                     ; $C609
	lda #$7C                    ; $C60B
	sta $26                     ; $C60D
	lda #$9A                    ; $C60F
	jsr sub_C63D                ; $C611
	lda #$60                    ; $C614
	sta $25                     ; $C616
	lda #$84                    ; $C618
	sta $26                     ; $C61A
	lda #$9C                    ; $C61C
	jsr sub_C63D                ; $C61E
	lda #$60                    ; $C621
	sta $25                     ; $C623
	lda #$8C                    ; $C625
	sta $26                     ; $C627
	lda #$9E                    ; $C629
	jsr sub_C63D                ; $C62B
	lda #$60                    ; $C62E
	sta $25                     ; $C630
	lda #$94                    ; $C632
	sta $26                     ; $C634
	lda #$A0                    ; $C636
	jsr sub_C63D                ; $C638
	rts                         ; $C63B
	.byte $00                                                     ; $C63C unread

sub_C63D:
	ldy spr_count               ; $C63D
	cpy #$40                    ; $C63F
	bcc loc_C644                ; $C641
	rts                         ; $C643  ; (not seen executing)
loc_C644:
	pha                         ; $C644
	txa                         ; $C645
	pha                         ; $C646
	ldx oam_index               ; $C647
	pla                         ; $C649
	sta $0202,x                 ; $C64A
	pla                         ; $C64D
	sta $0201,x                 ; $C64E
	lda $25                     ; $C651
	sta $0200,x                 ; $C653
	lda $26                     ; $C656
	sta $0203,x                 ; $C658
	clc                         ; $C65B
	adc #$08                    ; $C65C
	sta $26                     ; $C65E
	lda $0202,x                 ; $C660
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

sub_C673:
	lda $0995                   ; $C673
	cmp #$01                    ; $C676
	beq loc_C67B                ; $C678
	rts                         ; $C67A
loc_C67B:
	lda #$00                    ; $C67B
	sta $0995                   ; $C67D
	lda dma_queued+1            ; $C680
	cmp #$01                    ; $C683
	bne loc_C694                ; $C685
	lda $3E                     ; $C687
	asl a                       ; $C689
	asl a                       ; $C68A
	ora #$C0                    ; $C68B
	sta UM_DMASRC_HI            ; $C68D
	jsr sub_C69D                ; $C690
	rts                         ; $C693
loc_C694:
	lda $3D                     ; $C694
	asl a                       ; $C696
	asl a                       ; $C697
	ora #$C0                    ; $C698
	sta UM_DMASRC_HI            ; $C69A

sub_C69D:
	lda #$00                    ; $C69D
	sta UM_DMASRC_LO            ; $C69F
	lda #$00                    ; $C6A2
	sta UM_DMADST_LO            ; $C6A4
	lda dma_queued+1            ; $C6A7
	asl a                       ; $C6AA
	asl a                       ; $C6AB
	sta UM_DMADST_HI            ; $C6AC
	lda #$FF                    ; $C6AF
	sta UM_DMALEN_LO            ; $C6B1
	lda #$03                    ; $C6B4
	sta UM_DMALEN_HI            ; $C6B6
	lda #$06                    ; $C6B9
	sta $41                     ; $C6BB
	lda #$01                    ; $C6BD
	sta dma_queued              ; $C6BF
	rts                         ; $C6C2

sub_C6C3:
	jmp ($0025)                 ; $C6C3

sub_C6C6:
	jmp ($0012)                 ; $C6C6

sub_C6C9:
	lda ppuctrl_shadow          ; $C6C9
	ora #$A0                    ; $C6CB
	sta PPUCTRL                 ; $C6CD
	sta ppuctrl_shadow          ; $C6D0
	rts                         ; $C6D2

LoadStage:
	jsr SelectBank0             ; $C6D3
	jsr ReadStageHeader         ; $C6D6
	jsr sub_C766                ; $C6D9
loc_C6DC:
	rts                         ; $C6DC

ReadStageHeader:  ; bank 0 tables $8021 (bank) and $8025-$8045 (pointers) for stage $30
	ldx stage                   ; $C6DD
	lda $8021,x                 ; $C6DF
	sta $33                     ; $C6E2
	sta $8D                     ; $C6E4
	sta $41                     ; $C6E6
	sta cur_bank                ; $C6E8
	lda stage                   ; $C6EA
	asl a                       ; $C6EC
	tay                         ; $C6ED
	lda $8025,y                 ; $C6EE
	sta $00                     ; $C6F1
	lda $8026,y                 ; $C6F3
	sta $01                     ; $C6F6
	lda $802D,y                 ; $C6F8
	sta $02                     ; $C6FB
	lda $802E,y                 ; $C6FD
	sta $03                     ; $C700
	lda $8035,y                 ; $C702
	sta $04                     ; $C705
	lda $8036,y                 ; $C707
	sta $05                     ; $C70A
	lda $803D,y                 ; $C70C
	sta $06                     ; $C70F
	lda $803E,y                 ; $C711
	sta $07                     ; $C714
	lda $8045,y                 ; $C716
	sta $08                     ; $C719
	lda $8046,y                 ; $C71B
	sta $09                     ; $C71E
	rts                         ; $C720

sub_C721:
	lda #$01                    ; $C721
	sta UM_PPUMODE              ; $C723
	jsr SelectStageBank         ; $C726
	jsr ReadStageMapHeader      ; $C729
	jsr InitStageScroll         ; $C72C
	jsr LoadStagePalette        ; $C72F
	jsr sub_C7C1                ; $C732
	jsr sub_C1B8                ; $C735
	jsr LoadStageGfx            ; $C738
	jsr sub_C816                ; $C73B
	rts                         ; $C73E
	.byte $60, $60, $60, $60, $60, $60, $60, $60                  ; $C73F unread

sub_C747:
	rts                         ; $C747

sub_C748:
	rts                         ; $C748

sub_C749:
	jsr ScriptTick              ; $C749
	rts                         ; $C74C

sub_C74D:
	lda $37                     ; $C74D
	clc                         ; $C74F
	adc #$13                    ; $C750
	eor $38                     ; $C752
	sta $37                     ; $C754
	clc                         ; $C756
	adc $38                     ; $C757
	adc #$61                    ; $C759
	sta $38                     ; $C75B
	lda #$1F                    ; $C75D
	sta $8A                     ; $C75F
	sta $8C                     ; $C761
	inc $39                     ; $C763
	rts                         ; $C765

sub_C766:
	lda stage                   ; $C766
	asl a                       ; $C768
	tay                         ; $C769
	lda #$D7                    ; $C76A
	sta $10                     ; $C76C
	lda #$C7                    ; $C76E
	sta $11                     ; $C770
	lda ($10),y                 ; $C772
	sta script_ptr              ; $C774
	iny                         ; $C776
	lda ($10),y                 ; $C777
	sta $85                     ; $C779
	ldx #$00                    ; $C77B
	stx $87                     ; $C77D
	stx $88                     ; $C77F
	stx $89                     ; $C781
	stx $3A                     ; $C783
	inx                         ; $C785
	stx $86                     ; $C786
	lda #$00                    ; $C788
	sta frame_counter+1         ; $C78A
	lda #$00                    ; $C78D
	sta $3D                     ; $C78F
	lda #$01                    ; $C791
	sta $3E                     ; $C793
	lda #$02                    ; $C795
	sta $96                     ; $C797
	lda #$8A                    ; $C799
	sta $98                     ; $C79B
	lda #$00                    ; $C79D
	sta $9A                     ; $C79F
	lda #$05                    ; $C7A1
	sta $0980                   ; $C7A3
	lda #$80                    ; $C7A6
	sta $0982                   ; $C7A8
	lda #$B0                    ; $C7AB
	sta $0984                   ; $C7AD
	lda #$00                    ; $C7B0
	sta $0986                   ; $C7B2
	lda #$00                    ; $C7B5
	sta $93                     ; $C7B7
	sta $94                     ; $C7B9
	lda #$01                    ; $C7BB
	sta $098E                   ; $C7BD
	rts                         ; $C7C0

sub_C7C1:
	ldx #$00                    ; $C7C1
loc_C7C3:
	lda dat_C7CF,x              ; $C7C3
	sta $0318,x                 ; $C7C6
	inx                         ; $C7C9
	cpx #$08                    ; $C7CA
	bne loc_C7C3                ; $C7CC
	rts                         ; $C7CE
dat_C7CF:
	.byte $0F, $30, $21, $02, $0F, $30, $16, $06, $E8, $EF        ; $C7CF read
	.byte $E8, $EF, $E8, $EF, $E8, $EF                            ; $C7D9 unread

InitStageScroll:
	lda #$00                    ; $C7DF
	sta $0420                   ; $C7E1
	sta $0421                   ; $C7E4
	sta scroll_x                ; $C7E7
	sta PPUSCROLL               ; $C7E9
	sta $61                     ; $C7EC
	ldy #$00                    ; $C7EE
	lda ($00),y                 ; $C7F0
	sta scroll_y                ; $C7F2
	sta PPUSCROLL               ; $C7F4
	iny                         ; $C7F7
	lda ($00),y                 ; $C7F8
	sta $63                     ; $C7FA
	iny                         ; $C7FC
	lda ($00),y                 ; $C7FD
	sta $0422                   ; $C7FF
	iny                         ; $C802
	lda ($00),y                 ; $C803
	sta $0423                   ; $C805
	lda $00                     ; $C808
	clc                         ; $C80A
	adc #$04                    ; $C80B
	sta $00                     ; $C80D
	lda $01                     ; $C80F
	adc #$00                    ; $C811
	sta $01                     ; $C813
	rts                         ; $C815

sub_C816:
	lda #$2D                    ; $C816
	sta ptr16                   ; $C818
	lda #$C8                    ; $C81A
	sta $17                     ; $C81C
	jsr sub_C829                ; $C81E
	lda #$35                    ; $C821
	sta ptr16                   ; $C823
	lda #$C8                    ; $C825
	sta $17                     ; $C827

sub_C829:
	jsr RunDMAList              ; $C829
	rts                         ; $C82C
	.byte $06, $00, $80, $00, $00, $FF, $07, $FF, $07, $00, $80, $00, $08, $FF, $07, $FF; $C82D read
loc_C83D:
	dec $89                     ; $C83D  ; (not seen executing)
loc_C83F:
	rts                         ; $C83F

ScriptTick:  ; stage script: runs one command when the wait counter expires
	lda $86                     ; $C840
	beq loc_C83F                ; $C842
	lda $32                     ; $C844
	bne loc_C83F                ; $C846
	inc $87                     ; $C848
	lda $87                     ; $C84A
	and $098B                   ; $C84C
	bne loc_C83F                ; $C84F
	lda $89                     ; $C851
	bne loc_C83D                ; $C853

ScriptStep:  ; fetch opcode at ($84), dispatch through ScriptOpTable
	ldy #$00                    ; $C855
	lda (script_ptr),y          ; $C857
	iny                         ; $C859
	asl a                       ; $C85A
	tax                         ; $C85B
	lda ScriptOpTable,x         ; $C85C
	sta $25                     ; $C85F
	lda ScriptOpTable+1,x       ; $C861
	sta $26                     ; $C864
	jmp ($0025)                 ; $C866
ScriptOpTable:  ; 49 handlers: $00-$1F spawn enemy types, $20-$30 control
	.word loc_C8CB, loc_C8E3, loc_C8FB, loc_C913, loc_C92B, loc_C943, loc_C95B, loc_C973
	.word loc_C98B, loc_C9A3, loc_C9BB, loc_C9D3, loc_C9EB, loc_CA03, loc_CA6C, loc_CA94
	.word loc_CABC, loc_CAE4, loc_C8E3, loc_C8FB, loc_C92B, loc_C943, loc_C8CB, loc_C8CB
	.word loc_C8CB, loc_C8CB, loc_C8CB, loc_C8CB, loc_C8CB, loc_C8CB, loc_C8CB, loc_C8CB
	.word loc_D0C7, loc_D0D2, loc_D0DC, loc_D0E5, loc_D104, loc_CCDA, loc_CCF5, loc_CD10
	.word loc_CD2D, loc_CD3F, loc_CD45, loc_CE20, loc_D105, loc_D12B, ScriptSkip1, loc_D0FC
	.word loc_D0F2
loc_C8CB:
	lda #$C8                    ; $C8CB
	sta $2E                     ; $C8CD
	lda #$D6                    ; $C8CF
	sta $2D                     ; $C8D1
	jmp loc_CE68                ; $C8D3
	.byte $00, $00, $17, $30, $00, $80, $00, $00, $04, $00, $00, $01, $12; $C8D6 read
loc_C8E3:
	lda #$C8                    ; $C8E3
	sta $2E                     ; $C8E5
	lda #$EE                    ; $C8E7
	sta $2D                     ; $C8E9
	jmp loc_CE68                ; $C8EB
	.byte $00, $36, $16, $06, $00, $80, $01, $00, $03, $00, $00, $01, $12; $C8EE read
loc_C8FB:
	lda #$C9                    ; $C8FB
	sta $2E                     ; $C8FD
	lda #$06                    ; $C8FF
	sta $2D                     ; $C901
	jmp loc_CE68                ; $C903
	.byte $00, $36, $16, $06, $00, $80, $02, $00, $03, $00, $00, $01, $12; $C906 read
loc_C913:
	lda #$C9                    ; $C913
	sta $2E                     ; $C915
	lda #$1E                    ; $C917
	sta $2D                     ; $C919
	jmp loc_CE68                ; $C91B
	.byte $00, $3C, $21, $02, $00, $80, $02, $00, $03, $00, $00, $01, $12; $C91E read
loc_C92B:
	lda #$C9                    ; $C92B
	sta $2E                     ; $C92D
	lda #$36                    ; $C92F
	sta $2D                     ; $C931
	jmp loc_CE68                ; $C933
	.byte $01, $16, $06, $36, $00, $80, $03, $00, $02, $00, $00, $01, $12; $C936 read
loc_C943:
	lda #$C9                    ; $C943  ; (not seen executing)
	sta $2E                     ; $C945  ; (not seen executing)
	lda #$4E                    ; $C947  ; (not seen executing)
	sta $2D                     ; $C949  ; (not seen executing)
	jmp loc_CE68                ; $C94B  ; (not seen executing)
	.byte $01, $13, $02, $33, $00, $80, $03, $00, $02, $00, $00, $01, $12; $C94E unread
loc_C95B:
	lda #$C9                    ; $C95B
	sta $2E                     ; $C95D
	lda #$66                    ; $C95F
	sta $2D                     ; $C961
	jmp loc_CE68                ; $C963
	.byte $01, $21, $02, $3C, $00, $80, $04, $00, $02, $00, $00, $01, $12; $C966 read
loc_C973:
	lda #$C9                    ; $C973
	sta $2E                     ; $C975
	lda #$7E                    ; $C977
	sta $2D                     ; $C979
	jmp loc_CE68                ; $C97B
	.byte $01, $16, $06, $36, $00, $80, $05, $00, $02, $00, $00, $01, $12; $C97E read
loc_C98B:
	lda #$C9                    ; $C98B
	sta $2E                     ; $C98D
	lda #$96                    ; $C98F
	sta $2D                     ; $C991
	jmp loc_CE68                ; $C993
	.byte $01, $10, $2D, $30, $00, $80, $05, $00, $02, $00, $00, $01, $12; $C996 read
loc_C9A3:
	lda #$C9                    ; $C9A3
	sta $2E                     ; $C9A5
	lda #$AE                    ; $C9A7
	sta $2D                     ; $C9A9
	jmp loc_CE68                ; $C9AB
	.byte $01, $17, $21, $30, $00, $80, $06, $00, $04, $00, $08, $01, $12; $C9AE read
loc_C9BB:
	lda #$C9                    ; $C9BB  ; (not seen executing)
	sta $2E                     ; $C9BD  ; (not seen executing)
	lda #$C6                    ; $C9BF  ; (not seen executing)
	sta $2D                     ; $C9C1  ; (not seen executing)
	jmp loc_CE68                ; $C9C3  ; (not seen executing)
	.byte $01, $17, $00, $30, $00, $80, $06, $00, $04, $00, $08, $01, $12; $C9C6 unread
loc_C9D3:
	lda #$C9                    ; $C9D3
	sta $2E                     ; $C9D5
	lda #$DE                    ; $C9D7
	sta $2D                     ; $C9D9
	jmp loc_CE68                ; $C9DB
	.byte $03, $38, $27, $08, $00, $80, $0B, $00, $02, $00, $00, $05, $12; $C9DE read
loc_C9EB:
	lda #$C9                    ; $C9EB
	sta $2E                     ; $C9ED
	lda #$F6                    ; $C9EF
	sta $2D                     ; $C9F1
	jmp loc_CE68                ; $C9F3
	.byte $03, $30, $10, $15, $80, $80, $0C, $00, $02, $00, $00, $01, $12; $C9F6 read
loc_CA03:
	lda #$CA                    ; $CA03
	sta $2E                     ; $CA05
	lda #$5C                    ; $CA07
	sta $2D                     ; $CA09
	jsr sub_CC8A                ; $CA0B
	lda #$04                    ; $CA0E
	sta $05F0,x                 ; $CA10
	lda #$80                    ; $CA13
	sta $0630,x                 ; $CA15
	lda #$20                    ; $CA18
	sta $06B0,x                 ; $CA1A
	ldx #$1E                    ; $CA1D
	jsr sub_CEA9                ; $CA1F
	lda #$68                    ; $CA22
	sta $0630,x                 ; $CA24
	lda #$38                    ; $CA27
	sta $06B0,x                 ; $CA29
	lda #$00                    ; $CA2C
	sta $05F0,x                 ; $CA2E
	lda #$00                    ; $CA31
	sta $0730,x                 ; $CA33
	lda #$00                    ; $CA36
	sta $0770,x                 ; $CA38
	ldx #$1D                    ; $CA3B
	jsr sub_CEA9                ; $CA3D
	lda #$02                    ; $CA40
	sta $05F0,x                 ; $CA42
	lda #$98                    ; $CA45
	sta $0630,x                 ; $CA47
	lda #$38                    ; $CA4A
	sta $06B0,x                 ; $CA4C
	lda #$00                    ; $CA4F
	sta $0730,x                 ; $CA51
	lda #$00                    ; $CA54
	sta $0770,x                 ; $CA56
	jmp ScriptSkip1             ; $CA59
	.byte $04, $17, $27, $38, $11, $22, $3C                       ; $CA5C read
	.byte $00                                                     ; $CA63 unread
	.byte $80, $0D, $00, $00, $00, $00, $7F, $43                  ; $CA64 read
loc_CA6C:
	lda #$CA                    ; $CA6C
	sta $2E                     ; $CA6E
	lda #$84                    ; $CA70
	sta $2D                     ; $CA72
	jsr sub_CC8A                ; $CA74
	lda #$80                    ; $CA77
	sta $0630,x                 ; $CA79
	lda #$20                    ; $CA7C
	sta $06B0,x                 ; $CA7E
	jmp ScriptSkip1             ; $CA81
	.byte $05, $14, $24, $30, $16, $27, $38                       ; $CA84 read
	.byte $00                                                     ; $CA8B unread
	.byte $80, $0E, $00, $00, $00, $00, $7F, $43                  ; $CA8C read
loc_CA94:
	lda #$CA                    ; $CA94
	sta $2E                     ; $CA96
	lda #$AC                    ; $CA98
	sta $2D                     ; $CA9A
	jsr sub_CC8A                ; $CA9C
	lda #$80                    ; $CA9F
	sta $0630,x                 ; $CAA1
	lda #$20                    ; $CAA4
	sta $06B0,x                 ; $CAA6
	jmp ScriptSkip1             ; $CAA9
	.byte $06, $2D, $10, $30, $1C, $21, $3C                       ; $CAAC read
	.byte $00                                                     ; $CAB3 unread
	.byte $80, $0F, $00, $00, $00, $00, $7F, $43                  ; $CAB4 read
loc_CABC:
	lda #$CA                    ; $CABC
	sta $2E                     ; $CABE
	lda #$D4                    ; $CAC0
	sta $2D                     ; $CAC2
	jsr sub_CC8A                ; $CAC4
	lda #$80                    ; $CAC7
	sta $0630,x                 ; $CAC9
	lda #$20                    ; $CACC
	sta $06B0,x                 ; $CACE
	jmp ScriptSkip1             ; $CAD1
	.byte $07, $1C, $2B, $3B, $06, $27, $38                       ; $CAD4 read
	.byte $00                                                     ; $CADB unread
	.byte $80, $10, $00, $00, $00, $00, $7F, $43                  ; $CADC read
loc_CAE4:
	lda #$6B                    ; $CAE4
	sta $2D                     ; $CAE6
	lda #$CC                    ; $CAE8
	sta $2E                     ; $CAEA
	jsr sub_CF7C                ; $CAEC
	bcc loc_CAF4                ; $CAEF
	jmp loc_CB1F                ; $CAF1  ; (not seen executing)
loc_CAF4:
	sta $1001                   ; $CAF4
	ldy #$01                    ; $CAF7
	lda (script_ptr),y          ; $CAF9
	sta $25                     ; $CAFB
	pha                         ; $CAFD
	jsr sub_D0B9                ; $CAFE
	bpl loc_CB07                ; $CB01
	pla                         ; $CB03  ; (not seen executing)
	jmp loc_CB1F                ; $CB04  ; (not seen executing)
loc_CB07:
	ldy #$05                    ; $CB07
	jsr sub_CEAF                ; $CB09
	pla                         ; $CB0C
	bpl loc_CB12                ; $CB0D
	jmp loc_CC51                ; $CB0F
loc_CB12:
	sta $05F0,x                 ; $CB12
	lda #$80                    ; $CB15
	sta $0630,x                 ; $CB17
	lda #$80                    ; $CB1A
	sta $06B0,x                 ; $CB1C
loc_CB1F:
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
loc_CC51:
	lda $099D                   ; $CC51
	bne loc_CC62                ; $CC54
	lsr $B0,x                   ; $CC56
	lda #$00                    ; $CC58
	sta dma_queued              ; $CC5A
	lda #$02                    ; $CC5D
	jmp ScriptSkipA             ; $CC5F
loc_CC62:
	lda $099E                   ; $CC62  ; (not seen executing)
	clc                         ; $CC65  ; (not seen executing)
	adc #$04                    ; $CC66  ; (not seen executing)
	jmp loc_CB12                ; $CC68  ; (not seen executing)
	.byte $02, $30, $21, $02                                      ; $CC6B read
	.byte $00                                                     ; $CC6F unread
	.byte $A2, $07, $00, $00, $20, $00, $FF, $12                  ; $CC70 read
	.byte $02, $30, $21, $02, $20, $08, $02, $30, $21, $02, $20, $08, $02, $30, $21, $02; $CC78 unread
	.byte $04, $08                                                ; $CC88 unread

sub_CC8A:
	lda #$01                    ; $CC8A
	sta $099B                   ; $CC8C
	jsr sub_CC9B                ; $CC8F
	jsr sub_CCB0                ; $CC92
	ldx #$1F                    ; $CC95
	jsr sub_CEA9                ; $CC97
	rts                         ; $CC9A

sub_CC9B:
	ldy #$01                    ; $CC9B
	sty $0995                   ; $CC9D
	ldy #$00                    ; $CCA0
	sty dma_queued+1            ; $CCA2
	ldy #$00                    ; $CCA5
	lda ($2D),y                 ; $CCA7
	sta $3D                     ; $CCA9
	lda #$00                    ; $CCAB
	sta $2F                     ; $CCAD
	rts                         ; $CCAF

sub_CCB0:
	ldy #$01                    ; $CCB0
loc_CCB2:
	lda ($2D),y                 ; $CCB2
	sta $0350,y                 ; $CCB4
	sta $0310,y                 ; $CCB7
	iny                         ; $CCBA
	cpy #$04                    ; $CCBB
	bne loc_CCB2                ; $CCBD
	lda ($2D),y                 ; $CCBF
	sta $0355                   ; $CCC1
	sta $0315                   ; $CCC4
	iny                         ; $CCC7
	lda ($2D),y                 ; $CCC8
	sta $0356                   ; $CCCA
	sta $0316                   ; $CCCD
	iny                         ; $CCD0
	lda ($2D),y                 ; $CCD1
	sta $0357                   ; $CCD3
	sta $0317                   ; $CCD6
	rts                         ; $CCD9
loc_CCDA:
	lda #$0F                    ; $CCDA
	ldx #$0F                    ; $CCDC
loc_CCDE:
	sta palette_buf,x           ; $CCDE
	dex                         ; $CCE1
	bpl loc_CCDE                ; $CCE2
	ldx #$20                    ; $CCE4
loc_CCE6:
	sta $0360,x                 ; $CCE6
	dex                         ; $CCE9
	bpl loc_CCE6                ; $CCEA
	lda $98                     ; $CCEC
	ora #$20                    ; $CCEE
	sta $98                     ; $CCF0
	jmp ScriptSkip1             ; $CCF2
loc_CCF5:
	lda (script_ptr),y          ; $CCF5
	sta stage                   ; $CCF7
	jsr SelectBank0             ; $CCF9
	jsr ReadStageHeader         ; $CCFC
	jsr ReadStageMapHeader      ; $CCFF
	jsr InitStageScroll         ; $CD02
	jsr LoadStagePalette        ; $CD05
	jsr sub_C7C1                ; $CD08
	lda #$02                    ; $CD0B
	jmp ScriptSkipA             ; $CD0D
loc_CD10:
	jsr SelectStageBank         ; $CD10
	lda (script_ptr),y          ; $CD13
	asl a                       ; $CD15
	tay                         ; $CD16
	lda ($06),y                 ; $CD17
	sta ptr16                   ; $CD19
	iny                         ; $CD1B
	lda ($06),y                 ; $CD1C
	sta $17                     ; $CD1E
	jsr PrepareDMAEntry         ; $CD20
	lda #$01                    ; $CD23
	sta dma_queued              ; $CD25
	lda #$02                    ; $CD28
	jmp ScriptSkipA             ; $CD2A
loc_CD2D:
	lda #$8A                    ; $CD2D
	sta $98                     ; $CD2F
	ldx #$40                    ; $CD31
loc_CD33:
	lda palette_src,x           ; $CD33
	sta palette_buf,x           ; $CD36
	dex                         ; $CD39
	bpl loc_CD33                ; $CD3A
	jmp ScriptSkip1             ; $CD3C
loc_CD3F:
	jsr sub_D707                ; $CD3F
	jmp ScriptSkip1             ; $CD42
loc_CD45:
	lda frame_counter+1         ; $CD45
	beq loc_CD52                ; $CD48
	lda #$00                    ; $CD4A
	sta frame_counter+1         ; $CD4C
	jmp ScriptSkip1             ; $CD4F
loc_CD52:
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
loc_CE20:
	lda $099F                   ; $CE20
	eor #$01                    ; $CE23
	sta $099F                   ; $CE25
	lda $099F                   ; $CE28
	beq loc_CE3A                ; $CE2B
	lda #$E6                    ; $CE2D
	sta $09A1                   ; $CE2F
	lda #$A0                    ; $CE32
	sta $09A0                   ; $CE34
	jmp ScriptSkip1             ; $CE37
loc_CE3A:
	lda #$00                    ; $CE3A
	sta $09A1                   ; $CE3C
	sta $09A0                   ; $CE3F
	jmp ScriptSkip1             ; $CE42
	.byte $60                                                     ; $CE45 unread

sub_CE46:
	ldy #$01                    ; $CE46
	lda (script_ptr),y          ; $CE48
	sta $25                     ; $CE4A
	iny                         ; $CE4C
	lda (script_ptr),y          ; $CE4D
	sta $26                     ; $CE4F
	lda #$0F                    ; $CE51
	sta $D0                     ; $CE53
loc_CE55:
	lsr $26                     ; $CE55
	ror $25                     ; $CE57
	bcc loc_CE63                ; $CE59
	jsr sub_D0B9                ; $CE5B
	bmi loc_CE67                ; $CE5E
	jsr sub_CEF1                ; $CE60
loc_CE63:
	dec $D0                     ; $CE63
	bpl loc_CE55                ; $CE65
loc_CE67:
	rts                         ; $CE67
loc_CE68:
	jsr sub_CF7C                ; $CE68
	bcs loc_CE70                ; $CE6B
	jsr sub_CE46                ; $CE6D
loc_CE70:
	lda #$03                    ; $CE70
	jmp ScriptSkipA             ; $CE72
	.byte $A0, $01, $B1, $84, $85, $27, $C8, $B1, $84, $85, $25, $C8, $B1, $84, $85, $26; $CE75 unread
	.byte $A9, $0F, $85, $D0, $46, $26, $66, $25, $90, $08, $20, $B9, $D0, $30, $07, $20; $CE85 unread
	.byte $F1, $CE, $C6, $D0, $10, $EE, $60, $20, $7C, $CF, $90, $03, $20, $75, $CE, $A9; $CE95 unread
	.byte $04, $4C, $3D, $D1                                      ; $CEA5 unread

sub_CEA9:
	ldy #$08                    ; $CEA9
	jsr sub_CEAF                ; $CEAB
	rts                         ; $CEAE

sub_CEAF:
	lda ($2D),y                 ; $CEAF
	ora $2F                     ; $CEB1
	sta $B0,x                   ; $CEB3
	iny                         ; $CEB5
	lda ($2D),y                 ; $CEB6
	sta $05D0,x                 ; $CEB8
	iny                         ; $CEBB
	lda ($2D),y                 ; $CEBC
	sta $0670,x                 ; $CEBE
	iny                         ; $CEC1
	lda ($2D),y                 ; $CEC2
	sta $06F0,x                 ; $CEC4
	iny                         ; $CEC7
	lda ($2D),y                 ; $CEC8
	sta $0770,x                 ; $CECA
	iny                         ; $CECD
	lda ($2D),y                 ; $CECE
	sta $0790,x                 ; $CED0
	iny                         ; $CED3
	lda ($2D),y                 ; $CED4
	sta $0730,x                 ; $CED6
	iny                         ; $CED9
	lda ($2D),y                 ; $CEDA
	sta $0750,x                 ; $CEDC
	lda #$00                    ; $CEDF
	sta $05F0,x                 ; $CEE1
	sta $0710,x                 ; $CEE4
	sta $0650,x                 ; $CEE7
	sta $06D0,x                 ; $CEEA
	sta $07B0,x                 ; $CEED
	rts                         ; $CEF0

sub_CEF1:
	ldy #$05                    ; $CEF1
	jsr sub_CEAF                ; $CEF3
	ldy #$04                    ; $CEF6
	lda ($2D),y                 ; $CEF8
	cmp #$FF                    ; $CEFA
	bne loc_CEFF                ; $CEFC
	rts                         ; $CEFE  ; (not seen executing)
loc_CEFF:
	asl a                       ; $CEFF
	tay                         ; $CF00
	lda dat_CF0E,y              ; $CF01
	sta $2B                     ; $CF04
	lda dat_CF0E+1,y            ; $CF06
	sta $2C                     ; $CF09
	jmp ($002B)                 ; $CF0B
dat_CF0E:
	.word loc_CF1B, loc_CF37, loc_CF48, loc_CF59, loc_CF6A
	.byte $1A, $CF, $60                                           ; $CF18 unread
loc_CF1B:
	lda $D0                     ; $CF1B
	asl a                       ; $CF1D
	asl a                       ; $CF1E
	asl a                       ; $CF1F
	asl a                       ; $CF20
	adc #$08                    ; $CF21
	sta $0630,x                 ; $CF23
	lda $B0,x                   ; $CF26
	and #$40                    ; $CF28
	beq loc_CF33                ; $CF2A
	lda scroll_x                ; $CF2C  ; (not seen executing)
	clc                         ; $CF2E  ; (not seen executing)
	adc #$08                    ; $CF2F  ; (not seen executing)
	and #$0F                    ; $CF31  ; (not seen executing)
loc_CF33:
	sta $06B0,x                 ; $CF33
	rts                         ; $CF36
loc_CF37:
	lda $D0                     ; $CF37  ; (not seen executing)
	asl a                       ; $CF39  ; (not seen executing)
	asl a                       ; $CF3A  ; (not seen executing)
	asl a                       ; $CF3B  ; (not seen executing)
	asl a                       ; $CF3C  ; (not seen executing)
	adc #$08                    ; $CF3D  ; (not seen executing)
	sta $0630,x                 ; $CF3F  ; (not seen executing)
	lda #$D4                    ; $CF42  ; (not seen executing)
	sta $06B0,x                 ; $CF44  ; (not seen executing)
	rts                         ; $CF47  ; (not seen executing)
loc_CF48:
	lda #$08                    ; $CF48  ; (not seen executing)
	sta $0630,x                 ; $CF4A  ; (not seen executing)
	lda $D0                     ; $CF4D  ; (not seen executing)
	asl a                       ; $CF4F  ; (not seen executing)
	asl a                       ; $CF50  ; (not seen executing)
	asl a                       ; $CF51  ; (not seen executing)
	asl a                       ; $CF52  ; (not seen executing)
	adc #$08                    ; $CF53  ; (not seen executing)
	sta $06B0,x                 ; $CF55  ; (not seen executing)
	rts                         ; $CF58  ; (not seen executing)
loc_CF59:
	lda #$F8                    ; $CF59  ; (not seen executing)
	sta $0630,x                 ; $CF5B  ; (not seen executing)
	lda $D0                     ; $CF5E  ; (not seen executing)
	asl a                       ; $CF60  ; (not seen executing)
	asl a                       ; $CF61  ; (not seen executing)
	asl a                       ; $CF62  ; (not seen executing)
	asl a                       ; $CF63  ; (not seen executing)
	adc #$08                    ; $CF64  ; (not seen executing)
	sta $06B0,x                 ; $CF66  ; (not seen executing)
	rts                         ; $CF69  ; (not seen executing)
loc_CF6A:
	lda $D0                     ; $CF6A  ; (not seen executing)
	asl a                       ; $CF6C  ; (not seen executing)
	asl a                       ; $CF6D  ; (not seen executing)
	asl a                       ; $CF6E  ; (not seen executing)
	asl a                       ; $CF6F  ; (not seen executing)
	adc #$08                    ; $CF70  ; (not seen executing)
	sta $0630,x                 ; $CF72  ; (not seen executing)
	lda $27                     ; $CF75  ; (not seen executing)
	sta $06B0,x                 ; $CF77  ; (not seen executing)
	rts                         ; $CF7A  ; (not seen executing)
loc_CF7B:
	rts                         ; $CF7B

sub_CF7C:
	jsr sub_CFBE                ; $CF7C
	bcs loc_CF7B                ; $CF7F
	jsr sub_D018                ; $CF81
	bcs loc_CF7B                ; $CF84
	lda $2F                     ; $CF86
	ora $34                     ; $CF88
	sta $2F                     ; $CF8A
	clc                         ; $CF8C
	rts                         ; $CF8D
loc_CF8E:
	sec                         ; $CF8E
	rts                         ; $CF8F
loc_CF90:
	ldx #$1F                    ; $CF90
loc_CF92:
	lda $B0,x                   ; $CF92
	bpl loc_CF9C                ; $CF94
	and #$0C                    ; $CF96
	cmp #$04                    ; $CF98
	beq loc_CF8E                ; $CF9A
loc_CF9C:
	lda $07D0,x                 ; $CF9C
	bpl loc_CFA7                ; $CF9F
	and #$0C                    ; $CFA1
	cmp #$04                    ; $CFA3
	beq loc_CF8E                ; $CFA5
loc_CFA7:
	dex                         ; $CFA7
	bpl loc_CF92                ; $CFA8
	ldy #$01                    ; $CFAA
	sty $0995                   ; $CFAC
	sty dma_queued+1            ; $CFAF
	ldy #$00                    ; $CFB2
	lda ($2D),y                 ; $CFB4
	sta $3E                     ; $CFB6
loc_CFB8:
	lda #$04                    ; $CFB8
	sta $2F                     ; $CFBA
	clc                         ; $CFBC
	rts                         ; $CFBD

sub_CFBE:
	ldy #$00                    ; $CFBE
	lda ($2D),y                 ; $CFC0
	cmp $3D                     ; $CFC2
	bne loc_CFC9                ; $CFC4
	jmp loc_CFF9                ; $CFC6
loc_CFC9:
	cmp $3E                     ; $CFC9
	bne loc_CFD0                ; $CFCB
	jmp loc_CFB8                ; $CFCD
loc_CFD0:
	ldx #$1F                    ; $CFD0
loc_CFD2:
	lda $B0,x                   ; $CFD2
	bpl loc_CFDD                ; $CFD4
	and #$0C                    ; $CFD6
	bne loc_CFDD                ; $CFD8
	jmp loc_CF90                ; $CFDA
loc_CFDD:
	lda $07D0,x                 ; $CFDD
	bpl loc_CFE6                ; $CFE0
	and #$0C                    ; $CFE2
	beq loc_CF90                ; $CFE4
loc_CFE6:
	dex                         ; $CFE6
	bpl loc_CFD2                ; $CFE7
	ldy #$01                    ; $CFE9
	sty $0995                   ; $CFEB
	ldy #$00                    ; $CFEE
	sty dma_queued+1            ; $CFF0
	ldy #$00                    ; $CFF3
	lda ($2D),y                 ; $CFF5
	sta $3D                     ; $CFF7
loc_CFF9:
	lda #$00                    ; $CFF9
	sta $2F                     ; $CFFB
	clc                         ; $CFFD
	rts                         ; $CFFE
loc_CFFF:
	.byte $A0                                                     ; $CFFF unread

; ROM chunk $05  file offset $05010-$0600F  mapped at $D000-$DFFF
; fixed bank (4K slot $D000 is never switched)
; coverage: 2077 code bytes (1978 seen executing), 656 data bytes read, 0 gfx, 1362 never touched

	.byte $01                                                     ; $D000 unread
	lda ($2D),y                 ; $D001
	sta $0355                   ; $D003
	iny                         ; $D006
	lda ($2D),y                 ; $D007
	sta $0356                   ; $D009
	iny                         ; $D00C
	lda ($2D),y                 ; $D00D
	sta $0357                   ; $D00F
	lda #$01                    ; $D012
	sta $34                     ; $D014
	clc                         ; $D016
	rts                         ; $D017

sub_D018:
	txa                         ; $D018
	pha                         ; $D019
	ldx #$23                    ; $D01A
	jsr sub_D09E                ; $D01C
	pla                         ; $D01F
	tax                         ; $D020
	bcc loc_D029                ; $D021
	lda #$03                    ; $D023  ; (not seen executing)
	sta $34                     ; $D025  ; (not seen executing)
	clc                         ; $D027  ; (not seen executing)
	rts                         ; $D028  ; (not seen executing)
loc_D029:
	txa                         ; $D029
	pha                         ; $D02A
	ldx #$19                    ; $D02B
	jsr sub_D09E                ; $D02D
	pla                         ; $D030
	tax                         ; $D031
	bcc loc_D03A                ; $D032
	lda #$02                    ; $D034
	sta $34                     ; $D036
	clc                         ; $D038
	rts                         ; $D039
loc_D03A:
	txa                         ; $D03A
	pha                         ; $D03B
	ldx #$15                    ; $D03C
	jsr sub_D09E                ; $D03E
	pla                         ; $D041
	tax                         ; $D042
	bcc loc_D048                ; $D043
	jmp loc_CFFF                ; $D045
loc_D048:
	txa                         ; $D048
	pha                         ; $D049
	ldx #$11                    ; $D04A
	jsr sub_D09E                ; $D04C
	pla                         ; $D04F
	tax                         ; $D050
	bcc loc_D056                ; $D051
	jmp loc_D063                ; $D053
loc_D056:
	jsr sub_D07C                ; $D056
	lda $26                     ; $D059
	beq loc_CFFF                ; $D05B
	lda $25                     ; $D05D
	beq loc_D063                ; $D05F
	sec                         ; $D061
	rts                         ; $D062
loc_D063:
	ldy #$01                    ; $D063
	lda ($2D),y                 ; $D065
	sta $0351                   ; $D067
	iny                         ; $D06A
	lda ($2D),y                 ; $D06B
	sta $0352                   ; $D06D
	iny                         ; $D070
	lda ($2D),y                 ; $D071
	sta $0353                   ; $D073
	lda #$00                    ; $D076
	sta $34                     ; $D078
	clc                         ; $D07A
	rts                         ; $D07B

sub_D07C:
	lda #$00                    ; $D07C
	sta $25                     ; $D07E
	sta $26                     ; $D080
	ldy #$1F                    ; $D082
loc_D084:
	lda a:$00B0,y               ; $D084
	bpl loc_D08E                ; $D087
	and #$03                    ; $D089
	tax                         ; $D08B
	inc $25,x                   ; $D08C
loc_D08E:
	lda $07D0,y                 ; $D08E
	bpl loc_D098                ; $D091
	and #$03                    ; $D093
	tax                         ; $D095
	inc $25,x                   ; $D096
loc_D098:
	dey                         ; $D098
	bpl loc_D084                ; $D099
	rts                         ; $D09B
loc_D09C:
	clc                         ; $D09C
	rts                         ; $D09D

sub_D09E:
	ldy #$01                    ; $D09E
	lda ($2D),y                 ; $D0A0
	cmp palette_buf,x           ; $D0A2
	bne loc_D09C                ; $D0A5
	iny                         ; $D0A7
	lda ($2D),y                 ; $D0A8
	cmp palette_buf+1,x         ; $D0AA
	bne loc_D09C                ; $D0AD
	iny                         ; $D0AF
	lda ($2D),y                 ; $D0B0
	cmp $0342,x                 ; $D0B2
	bne loc_D09C                ; $D0B5
	sec                         ; $D0B7
loc_D0B8:
	rts                         ; $D0B8

sub_D0B9:
	ldx $8A                     ; $D0B9
	bmi loc_D0B8                ; $D0BB
loc_D0BD:
	lda $B0,x                   ; $D0BD
	bpl loc_D0C4                ; $D0BF
	dex                         ; $D0C1
	bpl loc_D0BD                ; $D0C2
loc_D0C4:
	stx $8A                     ; $D0C4
	rts                         ; $D0C6
loc_D0C7:
	lda $86                     ; $D0C7  ; (not seen executing)
	eor #$01                    ; $D0C9  ; (not seen executing)
	sta $86                     ; $D0CB  ; (not seen executing)
	lda #$01                    ; $D0CD  ; (not seen executing)
	jmp ScriptSkipA             ; $D0CF  ; (not seen executing)
loc_D0D2:
	lda (script_ptr),y          ; $D0D2
	sta $098B                   ; $D0D4
	lda #$02                    ; $D0D7
	jmp ScriptSkipA             ; $D0D9
loc_D0DC:
	lda (script_ptr),y          ; $D0DC  ; (not seen executing)
	sta $89                     ; $D0DE  ; (not seen executing)
	lda #$02                    ; $D0E0  ; (not seen executing)
	jmp ScriptSkipA             ; $D0E2  ; (not seen executing)
loc_D0E5:
	lda (script_ptr),y          ; $D0E5
	sta $0424                   ; $D0E7
	sta $09A5                   ; $D0EA
	lda #$02                    ; $D0ED
	jmp ScriptSkipA             ; $D0EF
loc_D0F2:
	lda (script_ptr),y          ; $D0F2
	sta $18CD                   ; $D0F4
	lda #$02                    ; $D0F7
	jmp ScriptSkipA             ; $D0F9
loc_D0FC:
	lda #$01                    ; $D0FC
	sta $09A4                   ; $D0FE
	sta $31                     ; $D101
	rts                         ; $D103
loc_D104:
	rts                         ; $D104  ; (not seen executing)
loc_D105:
	ldx $88                     ; $D105
	inc $88                     ; $D107
	lda (script_ptr),y          ; $D109
	sta $D2,x                   ; $D10B
	lda script_ptr              ; $D10D
	clc                         ; $D10F
	adc #$02                    ; $D110
	sta script_ptr              ; $D112
	sta $D6,x                   ; $D114
	lda $85                     ; $D116
	adc #$00                    ; $D118
	sta $85                     ; $D11A
	sta $DA,x                   ; $D11C
	jmp ScriptStep              ; $D11E
loc_D121:
	dec $88                     ; $D121
	lda #$01                    ; $D123
	jsr ScriptSkipA             ; $D125
	jmp ScriptStep              ; $D128
loc_D12B:
	ldx $88                     ; $D12B
	dex                         ; $D12D
	dec $D2,x                   ; $D12E
	beq loc_D121                ; $D130
	lda $D6,x                   ; $D132
	sta script_ptr              ; $D134
	lda $DA,x                   ; $D136
	sta $85                     ; $D138
	jmp ScriptStep              ; $D13A

ScriptSkipA:  ; ($84) += A
	clc                         ; $D13D
	adc script_ptr              ; $D13E
	sta script_ptr              ; $D140
	bcc loc_D146                ; $D142
	inc $85                     ; $D144
loc_D146:
	rts                         ; $D146

ScriptSkip1:  ; ($84) += 1
	inc script_ptr              ; $D147
	bne loc_D14D                ; $D149
	inc $85                     ; $D14B
loc_D14D:
	rts                         ; $D14D
	.byte $08, $08, $A9, $D1, $85, $2E, $A9, $B7, $85, $2D, $20, $7C, $CF, $90, $03, $4C; $D14E unread
	.byte $A2, $D1, $A0, $01, $B1, $84, $85, $25, $C8, $B1, $84, $85, $26, $A9, $0F, $85; $D15E unread
	.byte $D0, $46, $26, $66, $25, $B0, $03, $4C, $9E, $D1, $A9, $08, $20, $C4, $D1, $30; $D16E unread
	.byte $03, $4C, $A2, $D1, $A0, $00, $98, $48, $20, $F1, $CE, $68, $A8, $B5, $B0, $19; $D17E unread
	.byte $A7, $D1, $B5, $B0, $B9, $AF, $D1, $9D, $F0, $05, $E8, $C8, $C0, $08, $D0, $E6; $D18E unread
	.byte $C6, $D0, $10, $CD, $A9, $03, $4C, $3D, $D1, $00, $20, $20, $20, $20, $20, $20; $D19E unread
	.byte $20, $00, $10, $10, $10, $10, $10, $10, $10, $0B, $30, $00, $02, $00, $80, $15; $D1AE unread
	.byte $00, $00, $02, $00, $05, $32, $85, $29, $A9, $00, $85, $2B, $A9, $21, $38, $E5; $D1BE unread
	.byte $29, $85, $2C, $A6, $2B, $A4, $29, $A9, $00, $15, $B0, $E8, $88, $D0, $FA, $0A; $D1CE unread
	.byte $B0, $03, $A6, $2B, $60, $E6, $2B, $A5, $2B, $C5, $2C, $D0, $E6, $A9, $FF, $60; $D1DE unread

sub_D1EE:
	sta $D0                     ; $D1EE
	ldy #$0B                    ; $D1F0
loc_D1F2:
	lda a:$00A0,y               ; $D1F2
	bmi loc_D202                ; $D1F5
	tya                         ; $D1F7
	ldy $D0                     ; $D1F8
	sta $0970,y                 ; $D1FA
	tay                         ; $D1FD
	dec $D0                     ; $D1FE
	beq loc_D205                ; $D200
loc_D202:
	dey                         ; $D202
	bpl loc_D1F2                ; $D203
loc_D205:
	rts                         ; $D205

sub_D206:
	lda #$06                    ; $D206
	sta $41                     ; $D208
	lsr $98                     ; $D20A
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
	sta $07D0                   ; $D235
	lda #$08                    ; $D238
	sta $07F0                   ; $D23A
	lda #$80                    ; $D23D
	sta $08D0                   ; $D23F
	sta $0850                   ; $D242
	lda #$00                    ; $D245
	sta $08B0                   ; $D247
	sta $0830                   ; $D24A
	sta $0910                   ; $D24D
	sta $0890                   ; $D250
	sta $08F0                   ; $D253
	sta $0870                   ; $D256
	lda #$80                    ; $D259
	sta $0930                   ; $D25B
	rts                         ; $D25E

sub_D25F:
	txa                         ; $D25F  ; (not seen executing)
	pha                         ; $D260  ; (not seen executing)
	ldx #$0F                    ; $D261  ; (not seen executing)
loc_D263:
	lsr $A0,x                   ; $D263  ; (not seen executing)
	dex                         ; $D265  ; (not seen executing)
	bne loc_D263                ; $D266  ; (not seen executing)
	pla                         ; $D268  ; (not seen executing)
	tax                         ; $D269  ; (not seen executing)
	rts                         ; $D26A  ; (not seen executing)

sub_D26B:
	lda #$00                    ; $D26B
	jsr SetPrgBank              ; $D26D
	jsr sub_D274                ; $D270
	rts                         ; $D273

sub_D274:
	lda $39                     ; $D274
	and #$03                    ; $D276
	asl a                       ; $D278
	tay                         ; $D279
	lda dat_D287,y              ; $D27A
	sta $25                     ; $D27D
	lda dat_D287+1,y            ; $D27F
	sta $26                     ; $D282
	jmp ($0025)                 ; $D284
dat_D287:
	.word loc_D28F, loc_D29B, loc_D2A7, loc_D2B3
loc_D28F:
	jsr $804D                   ; $D28F
	jsr $891F                   ; $D292
	jsr $84EC                   ; $D295
	jmp $8853                   ; $D298
loc_D29B:
	jsr $891F                   ; $D29B
	jsr $804D                   ; $D29E
	jsr $84EC                   ; $D2A1
	jmp $8853                   ; $D2A4
loc_D2A7:
	jsr $804D                   ; $D2A7
	jsr $8853                   ; $D2AA
	jsr $891F                   ; $D2AD
	jmp $84EC                   ; $D2B0
loc_D2B3:
	jsr $804D                   ; $D2B3
	jsr $8853                   ; $D2B6
	jsr $891F                   ; $D2B9
	jmp $84EC                   ; $D2BC

sub_D2BF:
	asl a                       ; $D2BF
	tax                         ; $D2C0
	lda dat_D526,x              ; $D2C1
	sta $25                     ; $D2C4
	lda dat_D527,x              ; $D2C6
	sta $26                     ; $D2C9
	lda dat_D566,x              ; $D2CB
	sta $27                     ; $D2CE
	lda dat_D567,x              ; $D2D0
	sta $28                     ; $D2D3
	rts                         ; $D2D5

sub_D2D6:
	cpy #$04                    ; $D2D6
	bne loc_D2DD                ; $D2D8
	jmp loc_D33E                ; $D2DA  ; (not seen executing)
loc_D2DD:
	cpy #$08                    ; $D2DD
	bne loc_D2E4                ; $D2DF
	jmp loc_D365                ; $D2E1  ; (not seen executing)
loc_D2E4:
	stx $D1                     ; $D2E4
	sty $D0                     ; $D2E6
	asl a                       ; $D2E8
	tax                         ; $D2E9
	tya                         ; $D2EA
	pha                         ; $D2EB
	lda #$00                    ; $D2EC
	sta $25                     ; $D2EE
	sta $26                     ; $D2F0
	sta $27                     ; $D2F2
	sta $28                     ; $D2F4
	lda dat_D3E6,x              ; $D2F6
	sta $29                     ; $D2F9
	lda dat_D3E7,x              ; $D2FB
	sta $2A                     ; $D2FE
	lda dat_D426,x              ; $D300
	sta $2B                     ; $D303
	lda dat_D427,x              ; $D305
	sta $2C                     ; $D308
	ldy #$07                    ; $D30A
loc_D30C:
	lsr $D0                     ; $D30C
	bcc loc_D313                ; $D30E
	jsr sub_D323                ; $D310
loc_D313:
	asl $29                     ; $D313
	rol $2A                     ; $D315
	asl $2B                     ; $D317
	rol $2C                     ; $D319
	dey                         ; $D31B
	bpl loc_D30C                ; $D31C
	pla                         ; $D31E
	tay                         ; $D31F
	ldx $D1                     ; $D320
	rts                         ; $D322

sub_D323:
	lda $25                     ; $D323
	clc                         ; $D325
	adc $29                     ; $D326
	sta $25                     ; $D328
	lda $26                     ; $D32A
	adc $2A                     ; $D32C
	sta $26                     ; $D32E
	lda $27                     ; $D330
	clc                         ; $D332
	adc $2B                     ; $D333
	sta $27                     ; $D335
	lda $28                     ; $D337
	adc $2C                     ; $D339
	sta $28                     ; $D33B
	rts                         ; $D33D
loc_D33E:
	.byte $84, $D1, $0A, $A8, $B9, $E7, $D3, $85, $26, $B9, $E6, $D3, $0A, $26, $26, $0A; $D33E read
	.byte $26, $26, $85, $25, $B9, $27, $D4, $85, $28, $B9, $26, $D4, $0A, $26, $28, $0A; $D34E read
	.byte $26, $28, $85, $27, $A4, $D0, $60                       ; $D35E read
loc_D365:
	.byte $84, $D0, $0A, $A8, $B9, $E7, $D3, $85, $26, $B9, $E6, $D3, $0A, $26, $26, $0A; $D365 read
	.byte $26, $26, $0A, $26, $26, $85, $25, $B9, $27, $D4, $85, $28, $B9, $26, $D4, $0A; $D375 read
	.byte $26, $28, $0A, $26, $28, $0A, $26, $28, $85, $27, $A4, $D1, $60; $D385 read

sub_D392:
	lda $0790,x                 ; $D392

sub_D395:
	jsr sub_D2D6                ; $D395
	lda $25                     ; $D398
	sta $0650,x                 ; $D39A
	lda $26                     ; $D39D
	sta $0670,x                 ; $D39F
	lda $27                     ; $D3A2
	sta $06D0,x                 ; $D3A4
	lda $28                     ; $D3A7
	sta $06F0,x                 ; $D3A9
	rts                         ; $D3AC
loc_D3AD:
	stx $D0                     ; $D3AD
	asl a                       ; $D3AF
	tax                         ; $D3B0
	lda dat_D3E6,x              ; $D3B1
	sta $25                     ; $D3B4
	lda dat_D3E7,x              ; $D3B6
	asl $25                     ; $D3B9
	rol a                       ; $D3BB
	asl $25                     ; $D3BC
	rol a                       ; $D3BE
	asl $25                     ; $D3BF
	rol a                       ; $D3C1
	sta $0550,y                 ; $D3C2
	lda $25                     ; $D3C5
	sta $0540,y                 ; $D3C7
	lda dat_D426,x              ; $D3CA
	sta $27                     ; $D3CD
	lda dat_D427,x              ; $D3CF
	asl $27                     ; $D3D2
	rol a                       ; $D3D4
	asl $27                     ; $D3D5
	rol a                       ; $D3D7
	asl $27                     ; $D3D8
	rol a                       ; $D3DA
	sta $0590,y                 ; $D3DB
	lda $27                     ; $D3DE
	sta $0580,y                 ; $D3E0
	ldx $D0                     ; $D3E3
	rts                         ; $D3E5
dat_D3E6:
	.byte $00                                                     ; $D3E6 read
dat_D3E7:
	.byte $00, $0C, $00, $18, $00, $24, $00, $30, $00, $3E, $00, $4A, $00, $56, $00, $60; $D3E7 read
	.byte $00, $6C, $00, $78, $00, $82, $00, $8E, $00, $98, $00, $A2, $00, $AA, $00, $B4; $D3F7 read
	.byte $00, $BC, $00, $C4, $00, $CC, $00, $D4, $00, $DA, $00, $E0, $00, $E6, $00, $EC; $D407 read
	.byte $00, $F0, $00, $F4, $00, $F8, $00, $FA, $00, $FC, $00, $FE, $00, $FE, $00; $D417 read
dat_D426:
	.byte $00                                                     ; $D426 read
dat_D427:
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
dat_D526:
	.byte $00                                                     ; $D526 read
dat_D527:
	.byte $00                                                     ; $D527 read
	.byte $80, $01, $00, $03, $80, $04, $00, $06, $C0, $07, $40, $09, $C0, $0A; $D528 unread
	.byte $00, $0C                                                ; $D536 read
	.byte $80, $0D, $00, $0F, $40, $10, $C0, $11, $00, $13, $40, $14, $40, $15; $D538 unread
	.byte $80, $16                                                ; $D546 read
	.byte $80, $17, $80, $18, $80, $19, $80, $1A, $40, $1B, $00, $1C, $C0, $1C; $D548 unread
	.byte $80, $1D                                                ; $D556 read
	.byte $00, $1E, $80, $1E, $00, $1F, $40, $1F, $80, $1F, $C0, $1F, $C0, $1F; $D558 unread
dat_D566:
	.byte $00                                                     ; $D566 read
dat_D567:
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

sub_D667:
	lda $9A                     ; $D667
	cmp #$04                    ; $D669
	beq loc_D67B                ; $D66B
	lda $39                     ; $D66D
	lsr a                       ; $D66F
	bcc loc_D675                ; $D670
	jmp loc_D67C                ; $D672
loc_D675:
	jsr sub_D824                ; $D675
	jsr sub_DB1D                ; $D678
loc_D67B:
	rts                         ; $D67B
loc_D67C:
	ldx #$00                    ; $D67C
loc_D67E:
	txa                         ; $D67E
	pha                         ; $D67F
	lda $B0,x                   ; $D680
	bpl loc_D698                ; $D682
	and #$40                    ; $D684
	bne loc_D698                ; $D686
	lda $0730,x                 ; $D688
	beq loc_D698                ; $D68B
	jsr sub_D6E5                ; $D68D
	ldy #$0F                    ; $D690
loc_D692:
	jsr sub_D6A0                ; $D692
	dey                         ; $D695
	bpl loc_D692                ; $D696
loc_D698:
	pla                         ; $D698
	tax                         ; $D699
	inx                         ; $D69A
	cpx #$20                    ; $D69B
	bne loc_D67E                ; $D69D
	rts                         ; $D69F

sub_D6A0:
	tya                         ; $D6A0
	pha                         ; $D6A1
	lda a:$00A0,y               ; $D6A2
	bpl loc_D6B7                ; $D6A5
	lda $0500,y                 ; $D6A7
	beq loc_D6B7                ; $D6AA
	jsr sub_D6BA                ; $D6AC
	bcs loc_D6B7                ; $D6AF
	pla                         ; $D6B1
	pla                         ; $D6B2
	pla                         ; $D6B3
	jmp loc_D698                ; $D6B4
loc_D6B7:
	pla                         ; $D6B7
	tay                         ; $D6B8
	rts                         ; $D6B9

sub_D6BA:
	lda $0530,y                 ; $D6BA
	lsr a                       ; $D6BD
	sec                         ; $D6BE
	sbc $2D                     ; $D6BF
	bpl loc_D6C8                ; $D6C1
	eor #$FF                    ; $D6C3
	clc                         ; $D6C5
	adc #$01                    ; $D6C6
loc_D6C8:
	cmp $2F                     ; $D6C8
	bcs loc_D6E3                ; $D6CA
	lda $0570,y                 ; $D6CC
	lsr a                       ; $D6CF
	sec                         ; $D6D0
	sbc $2E                     ; $D6D1
	bpl loc_D6DA                ; $D6D3
	eor #$FF                    ; $D6D5
	clc                         ; $D6D7
	adc #$01                    ; $D6D8
loc_D6DA:
	cmp $34                     ; $D6DA
	bcs loc_D6E3                ; $D6DC
	jsr sub_D72E                ; $D6DE
	clc                         ; $D6E1
	rts                         ; $D6E2
loc_D6E3:
	sec                         ; $D6E3
	rts                         ; $D6E4

sub_D6E5:
	lda $0630,x                 ; $D6E5
	lsr a                       ; $D6E8
	sta $2D                     ; $D6E9
	lda $06B0,x                 ; $D6EB
	lsr a                       ; $D6EE
	sta $2E                     ; $D6EF
	lda $05D0,x                 ; $D6F1
	asl a                       ; $D6F4
	tay                         ; $D6F5
	lda dat_DD09,y              ; $D6F6
	clc                         ; $D6F9
	adc #$04                    ; $D6FA
	sta $2F                     ; $D6FC
	lda dat_DD0A,y              ; $D6FE
	clc                         ; $D701
	adc #$04                    ; $D702
	sta $34                     ; $D704
	rts                         ; $D706

sub_D707:
	ldx #$1F                    ; $D707
loc_D709:
	lda $B0,x                   ; $D709
	bpl loc_D710                ; $D70B
	jsr sub_D75F                ; $D70D
loc_D710:
	dex                         ; $D710
	bpl loc_D709                ; $D711
	rts                         ; $D713
	.byte $4C, $07, $D7, $A2, $1F, $B5, $B0, $10, $06, $20, $5F, $D7, $CA, $10, $F6, $60; $D714 unread
loc_D724:
	lda #$00                    ; $D724
	sta $0500,y                 ; $D726
	sta $0510,y                 ; $D729
	rts                         ; $D72C
loc_D72D:
	rts                         ; $D72D

sub_D72E:
	jsr sub_DAA9                ; $D72E
	lda $0730,x                 ; $D731
	bmi loc_D724                ; $D734
	cmp #$01                    ; $D736
	bne loc_D741                ; $D738
	lda a:$00A0,y               ; $D73A
	and #$40                    ; $D73D
	bne loc_D744                ; $D73F
loc_D741:
	jsr loc_D724                ; $D741
loc_D744:
	dec $0730,x                 ; $D744
	bne loc_D72D                ; $D747
	jsr sub_DAB4                ; $D749
	lda $05D0,x                 ; $D74C
	asl a                       ; $D74F
	tay                         ; $D750
	lda dat_D923,y              ; $D751
	sta $25                     ; $D754
	lda dat_D923+1,y            ; $D756
	sta $26                     ; $D759
	jmp ($0025)                 ; $D75B
loc_D75E:
	rts                         ; $D75E  ; (not seen executing)

sub_D75F:
	lda $0730,x                 ; $D75F
	bmi loc_D75E                ; $D762
	lda $05D0,x                 ; $D764
	asl a                       ; $D767
	tay                         ; $D768
	lda dat_D923,y              ; $D769
	sta $25                     ; $D76C
	lda dat_D923+1,y            ; $D76E
	sta $26                     ; $D771
	jmp ($0025)                 ; $D773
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

sub_D824:
	lda $9A                     ; $D824
	bne loc_D881                ; $D826
	lda $0982                   ; $D828
	lsr a                       ; $D82B
	sta $2D                     ; $D82C
	lda $0984                   ; $D82E
	lsr a                       ; $D831
	sta $2E                     ; $D832
	lda #$1F                    ; $D834
	sta $D0                     ; $D836
loc_D838:
	ldx $D0                     ; $D838
	lda $B0,x                   ; $D83A
	bpl loc_D87D                ; $D83C
	lda $B0,x                   ; $D83E
	and #$20                    ; $D840
	bne loc_D87D                ; $D842
	lda $05D0,x                 ; $D844
	asl a                       ; $D847
	tay                         ; $D848
	lda dat_DD09,y              ; $D849
	clc                         ; $D84C
	adc #$02                    ; $D84D
	sta $2F                     ; $D84F
	lda $0630,x                 ; $D851
	lsr a                       ; $D854
	sec                         ; $D855
	sbc $2D                     ; $D856
	bpl loc_D85F                ; $D858
	eor #$FF                    ; $D85A
	clc                         ; $D85C
	adc #$01                    ; $D85D
loc_D85F:
	cmp $2F                     ; $D85F
	bcs loc_D87D                ; $D861
	lda dat_DD0A,y              ; $D863
	clc                         ; $D866
	adc #$02                    ; $D867
	sta $34                     ; $D869
	lda $06B0,x                 ; $D86B
	lsr a                       ; $D86E
	sec                         ; $D86F
	sbc $2E                     ; $D870
	bpl loc_D879                ; $D872
	eor #$FF                    ; $D874
	clc                         ; $D876
	adc #$01                    ; $D877
loc_D879:
	cmp $34                     ; $D879
	bcc loc_D882                ; $D87B
loc_D87D:
	dec $D0                     ; $D87D
	bpl loc_D838                ; $D87F
loc_D881:
	rts                         ; $D881
loc_D882:
	lda $05D0,x                 ; $D882
	sec                         ; $D885
	sbc #$25                    ; $D886
	bcs loc_D8BD                ; $D888
	bit $98                     ; $D88A
	bvs loc_D87D                ; $D88C
	lda $0730,x                 ; $D88E
	beq loc_D87D                ; $D891
	jmp loc_D896                ; $D893
loc_D896:
	bit $98                     ; $D896
	bvs loc_D8BC                ; $D898
	lda #$12                    ; $D89A
	sta $18CD                   ; $D89C
	ldy #$00                    ; $D89F
loc_D8A1:
	lda $98                     ; $D8A1
	ora #$04                    ; $D8A3
	sta $98                     ; $D8A5
	lda #$01                    ; $D8A7
	sta $9A                     ; $D8A9
	lda #$00                    ; $D8AB
	sta $0980                   ; $D8AD
	sta $0986                   ; $D8B0
	dey                         ; $D8B3
	bpl loc_D8A1                ; $D8B4
	lda $98                     ; $D8B6
	ora #$44                    ; $D8B8
	sta $98                     ; $D8BA
loc_D8BC:
	rts                         ; $D8BC
loc_D8BD:
	pha                         ; $D8BD
	lda #$10                    ; $D8BE
	sta $18CD                   ; $D8C0
	pla                         ; $D8C3
	asl a                       ; $D8C4
	tay                         ; $D8C5
	lda dat_D8D3,y              ; $D8C6
	sta $25                     ; $D8C9
	lda dat_D8D3+1,y            ; $D8CB
	sta $26                     ; $D8CE
	jmp ($0025)                 ; $D8D0
dat_D8D3:
	.word loc_D8F1, loc_D8D9, loc_D906
loc_D8D9:
	lsr $B0,x                   ; $D8D9
	lda lives                   ; $D8DB
	cmp #$06                    ; $D8DE
	bcs loc_D8E6                ; $D8E0
	inc lives                   ; $D8E2
	rts                         ; $D8E5
loc_D8E6:
	jmp sub_DAB4                ; $D8E6  ; (not seen executing)
	.byte $07, $07, $07, $07, $07, $07, $63, $63                  ; $D8E9 unread
loc_D8F1:
	lsr $B0,x                   ; $D8F1
	lda #$51                    ; $D8F3
	sta $0750,x                 ; $D8F5
	jsr sub_DAB4                ; $D8F8
	lda $0989                   ; $D8FB
	cmp #$0F                    ; $D8FE
	beq loc_D905                ; $D900
	inc $0989                   ; $D902
loc_D905:
	rts                         ; $D905
loc_D906:
	lsr $B0,x                   ; $D906
	lda #$00                    ; $D908
	sta $0988                   ; $D90A
	lda $05F0,x                 ; $D90D
	cmp $93                     ; $D910
	bne loc_D920                ; $D912
	lda $94                     ; $D914
	cmp #$02                    ; $D916
	bne loc_D91D                ; $D918
	jmp sub_DAB4                ; $D91A  ; (not seen executing)
loc_D91D:
	inc $94                     ; $D91D
	rts                         ; $D91F
loc_D920:
	sta $93                     ; $D920
	rts                         ; $D922
dat_D923:
	.word sub_D991, sub_D991, sub_D991, sub_D991, sub_D991, sub_D991, sub_D991, sub_D991
	.word sub_D991, sub_D991, sub_D991, sub_D991, sub_D991, loc_D97F, loc_D97F, loc_D97F
	.word loc_D97F, sub_D991, sub_D991, sub_D991, sub_D991, sub_D991, sub_D991, sub_D991
	.word sub_D991, sub_D991, sub_D991, sub_D991, sub_D991, sub_D991, sub_D991, sub_D991
	.word sub_D991, sub_D991, sub_D991, sub_D991, sub_D991, sub_D991, sub_D991, sub_D991
	.word sub_D991, sub_D991, sub_D991, sub_D991, sub_D991, sub_D991
loc_D97F:
	lda #$00                    ; $D97F
	sta $099B                   ; $D981
	lda #$01                    ; $D984
	sta frame_counter+1         ; $D986
	lsr $CD                     ; $D989
	lsr $CE                     ; $D98B
	jsr sub_D991                ; $D98D
	rts                         ; $D990

sub_D991:
	lda #$11                    ; $D991
	sta $18CD                   ; $D993
	lda #$20                    ; $D996
	sta $07B0,x                 ; $D998
	lda $39                     ; $D99B
	lsr a                       ; $D99D
	lsr a                       ; $D99E
	and #$01                    ; $D99F
	ora #$8E                    ; $D9A1
	sta $B0,x                   ; $D9A3
	lda #$21                    ; $D9A5
	sta $05D0,x                 ; $D9A7
	lda #$00                    ; $D9AA
	sta $05F0,x                 ; $D9AC
	sta $0730,x                 ; $D9AF
	lda #$06                    ; $D9B2
	sta $0710,x                 ; $D9B4
	txa                         ; $D9B7
	eor $39                     ; $D9B8
	asl a                       ; $D9BA
	asl a                       ; $D9BB
	asl a                       ; $D9BC
	sta $0770,x                 ; $D9BD
	txa                         ; $D9C0
	eor $37                     ; $D9C1
	sta $0790,x                 ; $D9C3
	inc $098C                   ; $D9C6
	bne loc_D9D8                ; $D9C9
	inc $098D                   ; $D9CB
	lda $098D                   ; $D9CE
	ldy stage                   ; $D9D1
	and dat_DA0B,y              ; $D9D3
	beq loc_D9F8                ; $D9D6
loc_D9D8:
	lda $098C                   ; $D9D8
	and #$0F                    ; $D9DB
	bne loc_D9F7                ; $D9DD
	lda $098C                   ; $D9DF
	lsr a                       ; $D9E2
	lsr a                       ; $D9E3
	lsr a                       ; $D9E4
	lsr a                       ; $D9E5
	and #$07                    ; $D9E6
	asl a                       ; $D9E8
	tay                         ; $D9E9
	lda dat_D9FB,y              ; $D9EA
	sta $25                     ; $D9ED
	lda dat_D9FB+1,y            ; $D9EF
	sta $26                     ; $D9F2
	jmp ($0025)                 ; $D9F4
loc_D9F7:
	rts                         ; $D9F7
loc_D9F8:
	jmp loc_DA2A                ; $D9F8
dat_D9FB:
	.word loc_DA81, loc_DA13, loc_DA81, loc_DA13, loc_DA81, loc_DA13, loc_DA81, loc_DA13
dat_DA0B:
	.byte $01                                                     ; $DA0B unread
	.byte $00                                                     ; $DA0C read
	.byte $01                                                     ; $DA0D unread
	.byte $01                                                     ; $DA0E read
	.byte $00, $00, $00, $00                                      ; $DA0F unread
loc_DA13:
	jsr sub_DA9A                ; $DA13
	bmi loc_DA26                ; $DA16
	lda #$25                    ; $DA18
	sta $05D0,y                 ; $DA1A
	lda #$00                    ; $DA1D
	sta $05F0,y                 ; $DA1F
	lda #$02                    ; $DA22
	bpl loc_DA43                ; $DA24
loc_DA26:
	dec $098C                   ; $DA26
	rts                         ; $DA29
loc_DA2A:
	jsr sub_DA9A                ; $DA2A
	bmi loc_DA42                ; $DA2D
	lda #$26                    ; $DA2F
	sta $05D0,y                 ; $DA31
	lda #$00                    ; $DA34
	sta $05F0,y                 ; $DA36
	lda #$23                    ; $DA39
	sta $0750,y                 ; $DA3B
	lda #$02                    ; $DA3E
	bpl loc_DA43                ; $DA40
loc_DA42:
	rts                         ; $DA42  ; (not seen executing)
loc_DA43:
	sta $D0                     ; $DA43
	lda $098E                   ; $DA45
	beq loc_DA80                ; $DA48
	lda #$88                    ; $DA4A
	ora $D0                     ; $DA4C
	sta a:$00B0,y               ; $DA4E
	lda #$60                    ; $DA51
	sta $06D0,y                 ; $DA53
	lda #$00                    ; $DA56
	sta $0650,y                 ; $DA58
	sta $0670,y                 ; $DA5B
	sta $06F0,y                 ; $DA5E
	sta $0710,y                 ; $DA61
	sta $0730,y                 ; $DA64
	lda $06B0,x                 ; $DA67
	sta $06B0,y                 ; $DA6A
	lda $0630,x                 ; $DA6D
	sta $0630,y                 ; $DA70
	bmi loc_DA7A                ; $DA73
	clc                         ; $DA75
	adc #$18                    ; $DA76
	bne loc_DA7D                ; $DA78
loc_DA7A:
	sec                         ; $DA7A
	sbc #$18                    ; $DA7B
loc_DA7D:
	sta $0770,y                 ; $DA7D
loc_DA80:
	rts                         ; $DA80
loc_DA81:
	jsr sub_DA9A                ; $DA81
	bmi loc_DA99                ; $DA84
	lda #$27                    ; $DA86
	sta $05D0,y                 ; $DA88
	lda $93                     ; $DA8B
	sta $05F0,y                 ; $DA8D
	lda #$14                    ; $DA90
	sta $0750,y                 ; $DA92
	lda #$02                    ; $DA95
	bpl loc_DA43                ; $DA97
loc_DA99:
	rts                         ; $DA99  ; (not seen executing)

sub_DA9A:
	ldy $8A                     ; $DA9A
	bmi loc_DAA8                ; $DA9C
loc_DA9E:
	lda a:$00B0,y               ; $DA9E
	bpl loc_DAA6                ; $DAA1
	dey                         ; $DAA3
	bpl loc_DA9E                ; $DAA4
loc_DAA6:
	sty $8A                     ; $DAA6
loc_DAA8:
	rts                         ; $DAA8

sub_DAA9:
	lda $099B                   ; $DAA9
	beq loc_DAB3                ; $DAAC
	lda #$03                    ; $DAAE
	sta $099C                   ; $DAB0
loc_DAB3:
	rts                         ; $DAB3

sub_DAB4:
	lda $0750,x                 ; $DAB4
	and #$0F                    ; $DAB7
	sta $25                     ; $DAB9
	lda $0750,x                 ; $DABB
	lsr a                       ; $DABE
	lsr a                       ; $DABF
	lsr a                       ; $DAC0
	lsr a                       ; $DAC1
	sta $26                     ; $DAC2
	txa                         ; $DAC4
	pha                         ; $DAC5
	lda $099E                   ; $DAC6
	cmp #$01                    ; $DAC9
	beq loc_DAD3                ; $DACB
	jsr sub_DAF9                ; $DACD
	pla                         ; $DAD0
	tax                         ; $DAD1
	rts                         ; $DAD2
loc_DAD3:
	ldx $25                     ; $DAD3  ; (not seen executing)
	lda $26                     ; $DAD5  ; (not seen executing)
loc_DAD7:
	clc                         ; $DAD7  ; (not seen executing)
	adc $1209,x                 ; $DAD8  ; (not seen executing)
	sta $1209,x                 ; $DADB  ; (not seen executing)
	cmp #$0A                    ; $DADE  ; (not seen executing)
	bcc loc_DAF6                ; $DAE0  ; (not seen executing)
	sbc #$0A                    ; $DAE2  ; (not seen executing)
	sta $1209,x                 ; $DAE4  ; (not seen executing)
	lda #$01                    ; $DAE7  ; (not seen executing)
	inx                         ; $DAE9  ; (not seen executing)
	cpx #$07                    ; $DAEA  ; (not seen executing)
	bne loc_DAD7                ; $DAEC  ; (not seen executing)
	lda #$09                    ; $DAEE  ; (not seen executing)
loc_DAF0:
	sta $1208,x                 ; $DAF0  ; (not seen executing)
	dex                         ; $DAF3  ; (not seen executing)
	bne loc_DAF0                ; $DAF4  ; (not seen executing)
loc_DAF6:
	pla                         ; $DAF6  ; (not seen executing)
	tax                         ; $DAF7  ; (not seen executing)
	rts                         ; $DAF8  ; (not seen executing)

sub_DAF9:
	ldx $25                     ; $DAF9
	lda $26                     ; $DAFB
loc_DAFD:
	clc                         ; $DAFD
	adc $1201,x                 ; $DAFE
	sta $1201,x                 ; $DB01
	cmp #$0A                    ; $DB04
	bcc loc_DB1C                ; $DB06
	sbc #$0A                    ; $DB08
	sta $1201,x                 ; $DB0A
	lda #$01                    ; $DB0D
	inx                         ; $DB0F
	cpx #$07                    ; $DB10
	bne loc_DAFD                ; $DB12
	lda #$09                    ; $DB14  ; (not seen executing)
loc_DB16:
	sta $1200,x                 ; $DB16  ; (not seen executing)
	dex                         ; $DB19  ; (not seen executing)
	bne loc_DB16                ; $DB1A  ; (not seen executing)
loc_DB1C:
	rts                         ; $DB1C

sub_DB1D:
	lda $98                     ; $DB1D
	bmi loc_DB22                ; $DB1F
	rts                         ; $DB21
loc_DB22:
	lda $0982,x                 ; $DB22
	sta $2D                     ; $DB25
	lda $0984,x                 ; $DB27
	sta $2E                     ; $DB2A
	lda #$08                    ; $DB2C
	sta $2F                     ; $DB2E
	lda #$08                    ; $DB30
	sta $34                     ; $DB32
	ldy #$1F                    ; $DB34
loc_DB36:
	lda $07D0,y                 ; $DB36
	bpl loc_DB80                ; $DB39
	txa                         ; $DB3B
	pha                         ; $DB3C
	ldx $07F0,y                 ; $DB3D
	lda dat_DB87,x              ; $DB40
	clc                         ; $DB43
	adc $2F                     ; $DB44
	sta $25                     ; $DB46
	lda dat_DB90,x              ; $DB48
	clc                         ; $DB4B
	adc $34                     ; $DB4C
	sta $26                     ; $DB4E
	pla                         ; $DB50
	tax                         ; $DB51
	lda $08D0,y                 ; $DB52
	sec                         ; $DB55
	sbc $2D                     ; $DB56
	bpl loc_DB5F                ; $DB58
	eor #$FF                    ; $DB5A
	clc                         ; $DB5C
	adc #$01                    ; $DB5D
loc_DB5F:
	cmp $25                     ; $DB5F
	bcs loc_DB80                ; $DB61
	lda $0850,y                 ; $DB63
	sec                         ; $DB66
	sbc $2E                     ; $DB67
	bpl loc_DB70                ; $DB69
	eor #$FF                    ; $DB6B
	clc                         ; $DB6D
	adc #$01                    ; $DB6E
loc_DB70:
	cmp $26                     ; $DB70
	bcs loc_DB80                ; $DB72
	lda $07D0,y                 ; $DB74
	asl a                       ; $DB77
	bmi loc_DB80                ; $DB78
	sta $07D0,y                 ; $DB7A
	jsr loc_D896                ; $DB7D
loc_DB80:
	dey                         ; $DB80
	bpl loc_DB36                ; $DB81
	rts                         ; $DB83
	.byte $4C, $96, $D8                                           ; $DB84 unread
dat_DB87:
	.byte $04                                                     ; $DB87 read
	.byte $04, $04                                                ; $DB88 unread
	.byte $04                                                     ; $DB8A read
	.byte $08, $08, $04, $04, $04                                 ; $DB8B unread
dat_DB90:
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
	lda $09A1                   ; $DB9F
	sta UM_TIMERLATCH           ; $DBA2
	lda $09A0                   ; $DBA5
	sta UM_TIMERCTRL            ; $DBA8
	lda PPUSTATUS               ; $DBAB
	lda #$01                    ; $DBAE
	sta UM_PPUMODE              ; $DBB0
	lda ppuctrl_shadow          ; $DBB3
	and #$7F                    ; $DBB5
	sta PPUCTRL                 ; $DBB7
	lda nmi_flags               ; $DBBA
	bpl loc_DBD8                ; $DBBD
	jsr NMI_StartQueuedDMA      ; $DBBF
	jsr sub_C472                ; $DBC2
	jsr UploadPalette           ; $DBC5
	jsr sub_E000                ; $DBC8
	lda #$02                    ; $DBCB
	sta OAMDMA                  ; $DBCD
	lda nmi_flags               ; $DBD0
	and #$7F                    ; $DBD3
	sta nmi_flags               ; $DBD5
loc_DBD8:
	lda ppuctrl_shadow          ; $DBD8
	and #$A0                    ; $DBDA
	sta PPUCTRL                 ; $DBDC
	lda scroll_x                ; $DBDF
	sta PPUSCROLL               ; $DBE1
	lda scroll_y                ; $DBE4
	sta PPUSCROLL               ; $DBE6
	lda #$1E                    ; $DBE9
	sta PPUMASK                 ; $DBEB
	jsr sub_E5D6                ; $DBEE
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
	beq loc_DC03                ; $DC00
	rts                         ; $DC02
loc_DC03:
	lda #$00                    ; $DC03
	sta dma_queued              ; $DC05
	lda $41                     ; $DC08
	lsr a                       ; $DC0A
	lsr a                       ; $DC0B
	pha                         ; $DC0C
	lda prg_base                ; $DC0D
	lsr a                       ; $DC10
	lsr a                       ; $DC11
	lsr a                       ; $DC12
	sta $46                     ; $DC13
	pla                         ; $DC15
	clc                         ; $DC16
	adc $46                     ; $DC17
	sta UM_DMAPAGE              ; $DC19
	lda #$C0                    ; $DC1C
	sta UM_DMACTRL              ; $DC1E
	rts                         ; $DC21

sub_DC22:
	lda stage                   ; $DC22
	asl a                       ; $DC24
	tay                         ; $DC25
	lda dat_DC34,y              ; $DC26
	sta $12                     ; $DC29
	lda dat_DC34+1,y            ; $DC2B
	sta $13                     ; $DC2E
	jsr sub_C6C6                ; $DC30
	rts                         ; $DC33
dat_DC34:
	.word loc_DC3C, loc_DC3C, loc_DC3C, loc_DC3C
loc_DC3C:
	lda $39                     ; $DC3C
	and #$0F                    ; $DC3E
	beq loc_DC43                ; $DC40
	rts                         ; $DC42
loc_DC43:
	ldy #$00                    ; $DC43
	ldx $0343,y                 ; $DC45
	lda $0342,y                 ; $DC48
	sta $0343,y                 ; $DC4B
	txa                         ; $DC4E
	sta $0342,y                 ; $DC4F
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
loc_DC77:
	rts                         ; $DC77
	.byte $A5, $30, $C9, $06, $D0, $0A, $8A, $0A, $0A, $0A, $45, $37, $A0, $04, $D0, $06; $DC78 unread
	.byte $60                                                     ; $DC88 unread
loc_DC89:
	ldy #$03                    ; $DC89
	lda $0790,x                 ; $DC8B
	jsr sub_D2D6                ; $DC8E
	tya                         ; $DC91
	pha                         ; $DC92
	lda $06B0,x                 ; $DC93
	cmp #$CE                    ; $DC96
	bcs loc_DCA5                ; $DC98
	jsr sub_DCA8                ; $DC9A
	bmi loc_DCA5                ; $DC9D
	jsr sub_DCD1                ; $DC9F
	jsr sub_DCE6                ; $DCA2
loc_DCA5:
	pla                         ; $DCA5
	tay                         ; $DCA6
	rts                         ; $DCA7

sub_DCA8:
	ldy $8C                     ; $DCA8
	bmi loc_DCB6                ; $DCAA
loc_DCAC:
	lda $07D0,y                 ; $DCAC
	bpl loc_DCB4                ; $DCAF
	dey                         ; $DCB1
	bpl loc_DCAC                ; $DCB2
loc_DCB4:
	sty $8C                     ; $DCB4
loc_DCB6:
	rts                         ; $DCB6

sub_DCB7:
	ldy $8C                     ; $DCB7
	bmi loc_DCD0                ; $DCB9
	sta $D0                     ; $DCBB
loc_DCBD:
	lda $07D0,y                 ; $DCBD
	bmi loc_DCCD                ; $DCC0
	tya                         ; $DCC2
	ldy $D0                     ; $DCC3
	sta $0970,y                 ; $DCC5
	tay                         ; $DCC8
	dec $D0                     ; $DCC9
	beq loc_DCD0                ; $DCCB
loc_DCCD:
	dey                         ; $DCCD
	bpl loc_DCBD                ; $DCCE
loc_DCD0:
	rts                         ; $DCD0

sub_DCD1:
	lda $25                     ; $DCD1
	sta $08F0,y                 ; $DCD3
	lda $26                     ; $DCD6
	sta $0910,y                 ; $DCD8
	lda $27                     ; $DCDB
	sta $0870,y                 ; $DCDD
	lda $28                     ; $DCE0
	sta $0890,y                 ; $DCE2
	rts                         ; $DCE5

sub_DCE6:
	lda $0630,x                 ; $DCE6
	sta $08D0,y                 ; $DCE9
	lda $06B0,x                 ; $DCEC
	sta $0850,y                 ; $DCEF

sub_DCF2:
	lda #$8E                    ; $DCF2
	sta $07D0,y                 ; $DCF4
	lda #$00                    ; $DCF7
	sta $07F0,y                 ; $DCF9
	sta $0810,y                 ; $DCFC
	sta $08B0,y                 ; $DCFF
	sta $0830,y                 ; $DD02
	sta $0930,y                 ; $DD05
	rts                         ; $DD08
dat_DD09:
	.byte $08                                                     ; $DD09 read
dat_DD0A:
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
; fixed bank (4K slot $E000 is never switched)
; coverage: 2642 code bytes (2421 seen executing), 309 data bytes read, 626 gfx, 521 never touched


sub_E000:
	lda $39                     ; $E000
	and #$01                    ; $E002
	beq loc_E00A                ; $E004
	jsr sub_E041                ; $E006
	rts                         ; $E009
loc_E00A:
	jsr sub_E183                ; $E00A
	rts                         ; $E00D

sub_E00E:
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

sub_E041:
	lda #$10                    ; $E041
	sta ptr16                   ; $E043
	lda #$13                    ; $E045
	sta $17                     ; $E047
	jsr sub_E00E                ; $E049
	rts                         ; $E04C

sub_E04D:
	jsr sub_E054                ; $E04D
	jsr sub_E18F                ; $E050
	rts                         ; $E053

sub_E054:
	lda $099E                   ; $E054
	cmp #$01                    ; $E057
	beq loc_E05F                ; $E059
	jsr sub_E063                ; $E05B
	rts                         ; $E05E
loc_E05F:
	jsr sub_E087                ; $E05F  ; (not seen executing)
	rts                         ; $E062  ; (not seen executing)

sub_E063:
	ldx #$00                    ; $E063
loc_E065:
	txa                         ; $E065
	pha                         ; $E066
	lda $1200,x                 ; $E067
	asl a                       ; $E06A
	tay                         ; $E06B
	jsr sub_E0FF                ; $E06C
	pla                         ; $E06F
	tax                         ; $E070
	inx                         ; $E071
	cpx #$08                    ; $E072
	bne loc_E065                ; $E074
	jsr sub_E0C6                ; $E076
	lda #$44                    ; $E079
	sta $1313                   ; $E07B
	lda #$10                    ; $E07E
	sta $1314                   ; $E080
	jsr sub_E0A7                ; $E083
	rts                         ; $E086

sub_E087:
	ldx #$00                    ; $E087  ; (not seen executing)
loc_E089:
	txa                         ; $E089  ; (not seen executing)
	pha                         ; $E08A  ; (not seen executing)
	lda $1208,x                 ; $E08B  ; (not seen executing)
	asl a                       ; $E08E  ; (not seen executing)
	tay                         ; $E08F  ; (not seen executing)
	jsr sub_E0FF                ; $E090  ; (not seen executing)
	pla                         ; $E093  ; (not seen executing)
	tax                         ; $E094  ; (not seen executing)
	inx                         ; $E095  ; (not seen executing)
	cpx #$08                    ; $E096  ; (not seen executing)
	bne loc_E089                ; $E098  ; (not seen executing)
	jsr sub_E0C6                ; $E09A  ; (not seen executing)
	lda #$68                    ; $E09D  ; (not seen executing)
	sta $1313                   ; $E09F  ; (not seen executing)
	lda #$10                    ; $E0A2  ; (not seen executing)
	sta $1314                   ; $E0A4  ; (not seen executing)

sub_E0A7:
	lda #$00                    ; $E0A7
	sta $1310                   ; $E0A9
	lda #$00                    ; $E0AC
	sta $1311                   ; $E0AE
	lda #$13                    ; $E0B1
	sta $1312                   ; $E0B3
	lda #$0F                    ; $E0B6
	sta $1315                   ; $E0B8
	lda #$00                    ; $E0BB
	sta $1316                   ; $E0BD
	lda #$FF                    ; $E0C0
	sta $1317                   ; $E0C2
	rts                         ; $E0C5

sub_E0C6:
	ldx #$00                    ; $E0C6
	ldy #$07                    ; $E0C8
loc_E0CA:
	txa                         ; $E0CA
	pha                         ; $E0CB
	tya                         ; $E0CC
	pha                         ; $E0CD
	txa                         ; $E0CE
	asl a                       ; $E0CF
	tax                         ; $E0D0
	lda $1300,x                 ; $E0D1
	sta $25                     ; $E0D4
	lda $1301,x                 ; $E0D6
	sta $26                     ; $E0D9
	tya                         ; $E0DB
	asl a                       ; $E0DC
	tay                         ; $E0DD
	lda $1300,y                 ; $E0DE
	sta $1300,x                 ; $E0E1
	lda $1301,y                 ; $E0E4
	sta $1301,x                 ; $E0E7
	lda $25                     ; $E0EA
	sta $1300,y                 ; $E0EC
	lda $26                     ; $E0EF
	sta $1301,y                 ; $E0F1
	pla                         ; $E0F4
	tay                         ; $E0F5
	dey                         ; $E0F6
	pla                         ; $E0F7
	tax                         ; $E0F8
	inx                         ; $E0F9
	cpx #$04                    ; $E0FA
	bne loc_E0CA                ; $E0FC
	rts                         ; $E0FE

sub_E0FF:
	lda dat_E117,y              ; $E0FF
	sta $25                     ; $E102
	lda dat_E117+1,y            ; $E104
	sta $26                     ; $E107
	txa                         ; $E109
	asl a                       ; $E10A
	tax                         ; $E10B
	lda $25                     ; $E10C
	sta $1300,x                 ; $E10E
	lda $26                     ; $E111
	sta $1301,x                 ; $E113
	rts                         ; $E116
dat_E117:
	.word dat_A905, loc_A906, dat_A907, loc_A908, dat_A909, loc_A90A
	.byte $0B, $A9, $0C, $A9, $0D, $A9, $0E, $A9                  ; $E123 read

UpdateLivesDisplay:  ; builds the lives icons in $1100 for the status bar DMA
	lda lives                   ; $E12B
	bpl loc_E134                ; $E12E
	jsr sub_E16B                ; $E130
	rts                         ; $E133
loc_E134:
	lda lives                   ; $E134
	bne loc_E13D                ; $E137
	jsr sub_E16B                ; $E139
	rts                         ; $E13C
loc_E13D:
	ldx #$00                    ; $E13D
	sta $1100,x                 ; $E13F
	ldy #$00                    ; $E142
loc_E144:
	inx                         ; $E144
	lda #$03                    ; $E145
	sta $1100,x                 ; $E147
	inx                         ; $E14A
	lda #$A9                    ; $E14B
	sta $1100,x                 ; $E14D
	iny                         ; $E150
	cpy lives                   ; $E151
	bne loc_E144                ; $E154
loc_E156:
	cpy #$06                    ; $E156
	beq loc_E16A                ; $E158
	inx                         ; $E15A
	lda #$00                    ; $E15B
	sta $1100,x                 ; $E15D
	inx                         ; $E160
	lda #$09                    ; $E161
	sta $1100,x                 ; $E163
	iny                         ; $E166
	jmp loc_E156                ; $E167
loc_E16A:
	rts                         ; $E16A

sub_E16B:
	ldy #$00                    ; $E16B
	ldx #$00                    ; $E16D
loc_E16F:
	inx                         ; $E16F
	lda #$00                    ; $E170
	sta $1100,x                 ; $E172
	inx                         ; $E175
	lda #$09                    ; $E176
	sta $1100,x                 ; $E178
	iny                         ; $E17B
	cpy #$06                    ; $E17C
	bne loc_E16F                ; $E17E
	rts                         ; $E180
	.byte $03, $A9                                                ; $E181 unread

sub_E183:
	lda #$20                    ; $E183
	sta ptr16                   ; $E185
	lda #$11                    ; $E187
	sta $17                     ; $E189
	jsr sub_E00E                ; $E18B
	rts                         ; $E18E

sub_E18F:
	jsr UpdateLivesDisplay      ; $E18F
	lda $099E                   ; $E192
	cmp #$01                    ; $E195
	bne loc_E19D                ; $E197
	jsr sub_E1C6                ; $E199  ; (not seen executing)
	rts                         ; $E19C  ; (not seen executing)
loc_E19D:
	lda #$00                    ; $E19D
	sta $1120                   ; $E19F
	lda #$01                    ; $E1A2
	sta $1121                   ; $E1A4
	lda #$11                    ; $E1A7
	sta $1122                   ; $E1A9
	lda #$0A                    ; $E1AC
	sta $1123                   ; $E1AE
	lda #$10                    ; $E1B1
	sta $1124                   ; $E1B3
	lda #$0C                    ; $E1B6
	sta $1125                   ; $E1B8
	lda #$00                    ; $E1BB
	sta $1126                   ; $E1BD
	lda #$FF                    ; $E1C0
	sta $1127                   ; $E1C2
	rts                         ; $E1C5

sub_E1C6:
	lda #$00                    ; $E1C6  ; (not seen executing)
	sta $1120                   ; $E1C8  ; (not seen executing)
	lda #$01                    ; $E1CB  ; (not seen executing)
	sta $1121                   ; $E1CD  ; (not seen executing)
	lda #$11                    ; $E1D0  ; (not seen executing)
	sta $1122                   ; $E1D2  ; (not seen executing)
	lda #$2E                    ; $E1D5  ; (not seen executing)
	sta $1123                   ; $E1D7  ; (not seen executing)
	lda #$10                    ; $E1DA  ; (not seen executing)
	sta $1124                   ; $E1DC  ; (not seen executing)
	lda #$0C                    ; $E1DF  ; (not seen executing)
	sta $1125                   ; $E1E1  ; (not seen executing)
	lda #$00                    ; $E1E4  ; (not seen executing)
	sta $1126                   ; $E1E6  ; (not seen executing)
	lda #$FF                    ; $E1E9  ; (not seen executing)
	sta $1127                   ; $E1EB  ; (not seen executing)
	rts                         ; $E1EE  ; (not seen executing)

sub_E1EF:
	jsr sub_E1FF                ; $E1EF
	rts                         ; $E1F2

sub_E1F3:
	lda #$AC                    ; $E1F3
	sta ptr16                   ; $E1F5
	lda #$E4                    ; $E1F7
	sta $17                     ; $E1F9
	jsr RunDMAList              ; $E1FB
	rts                         ; $E1FE

sub_E1FF:
	lda $099D                   ; $E1FF
	bne loc_E210                ; $E202
	lda #$5C                    ; $E204
	sta ptr16                   ; $E206
	lda #$E3                    ; $E208
	sta $17                     ; $E20A
	jsr RunDMAList              ; $E20C
	rts                         ; $E20F
loc_E210:
	lda #$A4                    ; $E210  ; (not seen executing)
	sta ptr16                   ; $E212  ; (not seen executing)
	lda #$E4                    ; $E214  ; (not seen executing)
	sta $17                     ; $E216  ; (not seen executing)
	jsr RunDMAList              ; $E218  ; (not seen executing)
	rts                         ; $E21B  ; (not seen executing)
	.incbin "gfx/bank_06.bin", $021C, $0140          ; $E21C-$E35B gfx
	.byte $00, $1C, $E2, $00, $10, $40, $01, $FF                  ; $E35C read
	.byte $00, $09, $00, $09, $01, $A9, $02, $A9, $00, $09, $03, $A9, $03, $A9, $03, $A9; $E364 unread
	.byte $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09; $E374 unread
	.byte $00, $09, $00, $09, $00, $09, $00, $09, $04, $A9, $02, $A9, $00, $09, $03, $A9; $E384 unread
	.byte $03, $A9, $03, $A9, $03, $A9, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09; $E394 unread
	.byte $00, $09, $00, $09, $05, $A9, $05, $A9, $05, $A9, $05, $A9, $05, $A9, $05, $A9; $E3A4 unread
	.byte $05, $A9, $05, $A9, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09; $E3B4 unread
	.byte $00, $09, $00, $09, $00, $09, $00, $09, $05, $A9, $05, $A9, $05, $A9, $05, $A9; $E3C4 unread
	.byte $05, $A9, $05, $A9, $05, $A9, $05, $A9, $00, $09, $00, $09, $00, $09, $00, $09; $E3D4 unread
	.byte $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09; $E3E4 unread
	.byte $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09; $E3F4 unread
	.byte $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09; $E404 unread
	.byte $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09; $E414 unread
	.byte $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09; $E424 unread
	.byte $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09; $E434 unread
	.byte $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09; $E444 unread
	.byte $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09; $E454 unread
	.byte $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09; $E464 unread
	.byte $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09; $E474 unread
	.byte $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09; $E484 unread
	.byte $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09, $00, $09; $E494 unread
	.byte $00, $64, $E3, $00, $10, $40, $01, $FF                  ; $E4A4 unread
	.byte $09, $71, $9A, $00, $90, $F0, $00, $FF                  ; $E4AC read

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
loc_E4D2:
	lda PPUSTATUS               ; $E4D2
	bpl loc_E4D2                ; $E4D5
loc_E4D7:
	lda PPUSTATUS               ; $E4D7
	bmi loc_E4D7                ; $E4DA
	dex                         ; $E4DC
	bne loc_E4D2                ; $E4DD
	lda #$65                    ; $E4DF
	sta UM_UNLOCK               ; $E4E1
	lda #$76                    ; $E4E4
	sta UM_UNLOCK               ; $E4E6
	lda #$80                    ; $E4E9
	sta UM_KBD                  ; $E4EB
	lda #$01                    ; $E4EE
	sta UM_PPUMODE              ; $E4F0
	ldx #$00                    ; $E4F3
loc_E4F5:
	lda #$0F                    ; $E4F5
	sta UM_PALETTE,x            ; $E4F7
	inx                         ; $E4FA
	cpx #$40                    ; $E4FB
	bne loc_E4F5                ; $E4FD
	lda #$1E                    ; $E4FF
	sta PPUMASK                 ; $E501
	ldx #$00                    ; $E504
	lda #$00                    ; $E506
loc_E508:
	sta $00,x                   ; $E508
	sta $0100,x                 ; $E50A
	sta $0200,x                 ; $E50D
	sta palette_src,x           ; $E510
	sta $0400,x                 ; $E513
	sta $0500,x                 ; $E516
	sta $0600,x                 ; $E519
	sta $0700,x                 ; $E51C
	sta $0800,x                 ; $E51F
	sta $0900,x                 ; $E522
	sta $0A00,x                 ; $E525
	sta $0B00,x                 ; $E528
	sta $0C00,x                 ; $E52B
	sta $0D00,x                 ; $E52E
	sta $0E00,x                 ; $E531
	sta $0F00,x                 ; $E534
	sta $1000,x                 ; $E537
	sta $1100,x                 ; $E53A
	sta $1200,x                 ; $E53D
	sta $1300,x                 ; $E540
	sta $1400,x                 ; $E543
	sta $1500,x                 ; $E546
	sta $1600,x                 ; $E549
	sta $1700,x                 ; $E54C
	sta $1800,x                 ; $E54F
	sta $1900,x                 ; $E552
	sta $1A00,x                 ; $E555
	sta $1B00,x                 ; $E558
	sta $1C00,x                 ; $E55B
	sta $1D00,x                 ; $E55E
	sta $1E00,x                 ; $E561
	sta $1F00,x                 ; $E564
	inx                         ; $E567
	cpx #$00                    ; $E568
	bne loc_E508                ; $E56A
	lda UM_PRG0                 ; $E56C
	sta prg_base                ; $E56F
	jsr ClearOAM                ; $E572
loc_E575:
	lda #$00                    ; $E575
	sta PPUCTRL                 ; $E577
	sta $099E                   ; $E57A
	lda #$00                    ; $E57D
	sta module                  ; $E57F
	jsr RunModule               ; $E581
	jsr sub_ED2A                ; $E584
	bcs loc_E575                ; $E587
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

sub_E5D6:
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
	lda $1002                   ; $E602
	lda #$02                    ; $E605
	sta $0380                   ; $E607
	lda #$00                    ; $E60A
	sta PPUSCROLL               ; $E60C
	sta PPUSCROLL               ; $E60F
	lda #$20                    ; $E612
	sta PPUCTRL                 ; $E614
	lda #$01                    ; $E617
	sta UM_PPUMODE              ; $E619
	lda #$00                    ; $E61C
	sta $39                     ; $E61E
	lda #$80                    ; $E620
	sta $09A3                   ; $E622
	lda #$FE                    ; $E625
	sta $18CD                   ; $E627
	jsr sub_E5D6                ; $E62A
	lda #$00                    ; $E62D
	sta $18CD                   ; $E62F
	jsr sub_E639                ; $E632
	jsr sub_F914                ; $E635
	rts                         ; $E638

sub_E639:
	lda module                  ; $E639
	asl a                       ; $E63B
	tay                         ; $E63C
	lda dat_E64A,y              ; $E63D
	sta ptr16                   ; $E640
	lda dat_E64A+1,y            ; $E642
	sta $17                     ; $E645
	jmp (ptr16)                 ; $E647
dat_E64A:
	.word loc_E650, loc_E67C, loc_E6D2
loc_E650:
	lda #$00                    ; $E650
	sta $09A2                   ; $E652
	lda #$80                    ; $E655
	sta $B0                     ; $E657
	lda #$28                    ; $E659
	sta $05D0                   ; $E65B
	lda #$00                    ; $E65E
	sta $05F0                   ; $E660
	sta $07B0                   ; $E663
	sta $0770                   ; $E666
	lda #$00                    ; $E669
	sta $0610                   ; $E66B
	sta $0690                   ; $E66E
	lda #$40                    ; $E671
	sta $0630                   ; $E673
	lda #$5C                    ; $E676
	sta $06B0                   ; $E678
	rts                         ; $E67B
loc_E67C:
	lda #$00                    ; $E67C
	sta $09A2                   ; $E67E
	jsr sub_E877                ; $E681
	jsr sub_E83F                ; $E684
	jsr sub_E81A                ; $E687
	jsr sub_E90C                ; $E68A
	jsr sub_E697                ; $E68D
	jsr sub_E99D                ; $E690
	jsr sub_E7D6                ; $E693
	rts                         ; $E696

sub_E697:
	lda $1334                   ; $E697
	cmp #$01                    ; $E69A
	beq loc_E69F                ; $E69C
	rts                         ; $E69E
loc_E69F:
	lda #$80                    ; $E69F
	sta $B0                     ; $E6A1
	lda #$29                    ; $E6A3
	sta $05D0                   ; $E6A5
	lda #$00                    ; $E6A8
	sta $05F0                   ; $E6AA
	lda #$00                    ; $E6AD
	sta $0650                   ; $E6AF
	sta $0670                   ; $E6B2
	sta $06D0                   ; $E6B5
	sta $06F0                   ; $E6B8
	sta $0610                   ; $E6BB
	sta $0690                   ; $E6BE
	lda #$44                    ; $E6C1
	sta $0630                   ; $E6C3
	lda #$00                    ; $E6C6
	sta $0770                   ; $E6C8
	sta $0790                   ; $E6CB
	sta $07B0                   ; $E6CE
	rts                         ; $E6D1
loc_E6D2:
	rts                         ; $E6D2
loc_E6D3:
	jsr sub_F914                ; $E6D3
	jsr sub_E7BC                ; $E6D6
	lda #$02                    ; $E6D9
	sta OAMDMA                  ; $E6DB
	lda #$01                    ; $E6DE
	sta UM_PPUMODE              ; $E6E0
	lda #$00                    ; $E6E3
	sta PPUSCROLL               ; $E6E5
	sta PPUSCROLL               ; $E6E8
	jsr sub_E5D6                ; $E6EB
	inc $39                     ; $E6EE
	dec $09A3                   ; $E6F0
	lda $09A3                   ; $E6F3
	cmp #$00                    ; $E6F6
	beq loc_E6FD                ; $E6F8
	jsr sub_F8B5                ; $E6FA
loc_E6FD:
	jsr sub_E725                ; $E6FD
	lda #$00                    ; $E700
	sta spr_count               ; $E702
	jsr AdvanceOAMRotation      ; $E704
	jsr sub_E77A                ; $E707
	jsr HideRemainingSprites    ; $E70A
	lda $09A2                   ; $E70D
	beq loc_E6D3                ; $E710
	lda #$00                    ; $E712
	sta $09A2                   ; $E714
	lda #$02                    ; $E717
	sta OAMDMA                  ; $E719
	lda #$FE                    ; $E71C
	sta $18CD                   ; $E71E
	jsr sub_E5D6                ; $E721
	rts                         ; $E724

sub_E725:
	ldx $099E                   ; $E725
	lda $47,x                   ; $E728
	and #$01                    ; $E72A
	beq loc_E731                ; $E72C
	jsr sub_E80C                ; $E72E
loc_E731:
	ldx $099E                   ; $E731
	lda $47,x                   ; $E734
	and #$02                    ; $E736
	beq loc_E73D                ; $E738
	jsr sub_E80D                ; $E73A
loc_E73D:
	ldx $099E                   ; $E73D
	lda $47,x                   ; $E740
	and #$04                    ; $E742
	beq loc_E749                ; $E744
	jsr sub_E814                ; $E746
loc_E749:
	ldx $099E                   ; $E749
	lda $47,x                   ; $E74C
	and #$08                    ; $E74E
	beq loc_E755                ; $E750
	jsr sub_E80E                ; $E752
loc_E755:
	ldx $099E                   ; $E755
	lda $49,x                   ; $E758
	and #$10                    ; $E75A
	beq loc_E761                ; $E75C
	jsr sub_E78A                ; $E75E
loc_E761:
	ldx $099E                   ; $E761
	lda $49,x                   ; $E764
	and #$20                    ; $E766
	beq loc_E76D                ; $E768
	jsr sub_E80E                ; $E76A  ; (not seen executing)
loc_E76D:
	ldx $099E                   ; $E76D
	lda $49,x                   ; $E770
	and #$80                    ; $E772
	beq loc_E779                ; $E774
	jsr sub_E789                ; $E776
loc_E779:
	rts                         ; $E779

sub_E77A:
	lda #$00                    ; $E77A
	sta spr_count               ; $E77C
	lda #$00                    ; $E77E
	jsr SetPrgBank              ; $E780
	ldx #$00                    ; $E783
	jsr $8859                   ; $E785
	rts                         ; $E788

sub_E789:
	rts                         ; $E789

sub_E78A:
	lda module                  ; $E78A
	asl a                       ; $E78C
	tay                         ; $E78D
	lda dat_E79B,y              ; $E78E
	sta ptr16                   ; $E791
	lda dat_E79B+1,y            ; $E793
	sta $17                     ; $E796
	jmp (ptr16)                 ; $E798
dat_E79B:
	.word loc_E7A1, loc_E7A7, loc_E7A1
loc_E7A1:
	lda #$01                    ; $E7A1
	sta $09A2                   ; $E7A3
	rts                         ; $E7A6
loc_E7A7:
	lda $1334                   ; $E7A7
	cmp #$01                    ; $E7AA
	bne loc_E7B6                ; $E7AC
	lda $07B0                   ; $E7AE  ; (not seen executing)
	cmp #$03                    ; $E7B1  ; (not seen executing)
	beq loc_E7B6                ; $E7B3  ; (not seen executing)
	rts                         ; $E7B5  ; (not seen executing)
loc_E7B6:
	lda #$01                    ; $E7B6
	sta $09A2                   ; $E7B8
loc_E7BB:
	rts                         ; $E7BB

sub_E7BC:
	lda module                  ; $E7BC
	asl a                       ; $E7BE
	tay                         ; $E7BF
	lda dat_E7CD,y              ; $E7C0
	sta $25                     ; $E7C3
	lda dat_E7CD+1,y            ; $E7C5
	sta $26                     ; $E7C8
	jmp ($0025)                 ; $E7CA
dat_E7CD:
	.word loc_E7D3, sub_E7D6, loc_E7BB
loc_E7D3:
	jmp loc_EC08                ; $E7D3

sub_E7D6:
	lda #$00                    ; $E7D6
	pha                         ; $E7D8
	lda prg_base                ; $E7D9
	lsr a                       ; $E7DC
	lsr a                       ; $E7DD
	lsr a                       ; $E7DE
	sta $46                     ; $E7DF
	pla                         ; $E7E1
	clc                         ; $E7E2
	adc $46                     ; $E7E3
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

sub_E80C:
	rts                         ; $E80C

sub_E80D:
	rts                         ; $E80D

sub_E80E:
	lda #$14                    ; $E80E
	sta $18CD                   ; $E810
	rts                         ; $E813

sub_E814:
	lda #$14                    ; $E814
	sta $18CD                   ; $E816
	rts                         ; $E819

sub_E81A:
	lda #$07                    ; $E81A
	sta $1330                   ; $E81C
	sta $1335                   ; $E81F
	lda #$0A                    ; $E822
	sta $1331                   ; $E824
	lda #$03                    ; $E827
	sta $1332                   ; $E829
	lda #$07                    ; $E82C
	sta $1333                   ; $E82E
	lda #$00                    ; $E831
	sta $1334                   ; $E833
	lda #$00                    ; $E836
	sta $1336                   ; $E838
	jsr sub_ED95                ; $E83B
	rts                         ; $E83E

sub_E83F:
	ldy #$3C                    ; $E83F
	lda #$FF                    ; $E841
	sta $1350,y                 ; $E843
	iny                         ; $E846
	lda #$00                    ; $E847
	sta $1350,y                 ; $E849
	iny                         ; $E84C
	sta $1350,y                 ; $E84D
	lda $099E                   ; $E850
	beq loc_E859                ; $E853
	jsr sub_E868                ; $E855  ; (not seen executing)
	rts                         ; $E858  ; (not seen executing)
loc_E859:
	ldx #$06                    ; $E859
	ldy #$3F                    ; $E85B
loc_E85D:
	lda $1200,x                 ; $E85D
	sta $1350,y                 ; $E860
	iny                         ; $E863
	dex                         ; $E864
	bne loc_E85D                ; $E865
	rts                         ; $E867

sub_E868:
	ldx #$06                    ; $E868  ; (not seen executing)
	ldy #$3F                    ; $E86A  ; (not seen executing)
loc_E86C:
	lda $1208,x                 ; $E86C  ; (not seen executing)
	sta $1350,y                 ; $E86F  ; (not seen executing)
	iny                         ; $E872  ; (not seen executing)
	dex                         ; $E873  ; (not seen executing)
	bne loc_E86C                ; $E874  ; (not seen executing)
	rts                         ; $E876  ; (not seen executing)

sub_E877:
	lda $1345                   ; $E877
	beq loc_E880                ; $E87A
	jsr sub_E8DC                ; $E87C  ; (not seen executing)
	rts                         ; $E87F  ; (not seen executing)
loc_E880:
	lda #$01                    ; $E880
	sta $1345                   ; $E882
	ldy #$00                    ; $E885
loc_E887:
	lda dat_E896,y              ; $E887
	sta $1350,y                 ; $E88A
	iny                         ; $E88D
	cpy #$46                    ; $E88E
	bne loc_E887                ; $E890
	jsr sub_E8DC                ; $E892
	rts                         ; $E895
dat_E896:
	.byte $19, $17, $07, $00, $00, $01, $00, $00, $00, $00, $19, $17, $07, $00, $00, $01; $E896 read
	.byte $01, $00, $00, $00, $19, $17, $07, $00, $00, $01, $01, $01, $01, $00, $19, $17; $E8A6 read
	.byte $07, $00, $00, $01, $01, $01, $01, $01, $19, $17, $07, $00, $00, $01, $01, $02; $E8B6 read
	.byte $00, $00, $19, $17, $07, $00, $00, $01, $01, $03, $00, $00, $FF, $00, $00, $00; $E8C6 read
	.byte $00, $00, $00, $00, $00, $00                            ; $E8D6 read

sub_E8DC:
	lda #$04                    ; $E8DC
	sta ptr16                   ; $E8DE
	lda #$E9                    ; $E8E0
	sta $17                     ; $E8E2
	jsr PrepareDMAEntry         ; $E8E4
	lda $41                     ; $E8E7
	lsr a                       ; $E8E9
	lsr a                       ; $E8EA
	pha                         ; $E8EB
	lda prg_base                ; $E8EC
	lsr a                       ; $E8EF
	lsr a                       ; $E8F0
	lsr a                       ; $E8F1
	sta $46                     ; $E8F2
	pla                         ; $E8F4
	clc                         ; $E8F5
	adc $46                     ; $E8F6
	sta UM_DMAPAGE              ; $E8F8
	lda #$E0                    ; $E8FB
	sta UM_DMACTRL              ; $E8FD
	jsr sub_F914                ; $E900
	rts                         ; $E903
	.byte $09, $DE, $89, $00, $14, $00, $03                       ; $E904 read
	.byte $FF                                                     ; $E90B unread

sub_E90C:
	lda #$07                    ; $E90C
	sta $1330                   ; $E90E
	sta $1335                   ; $E911
	lda #$0A                    ; $E914
	sta $1331                   ; $E916
	lda #$03                    ; $E919
	sta $1332                   ; $E91B
	lda #$07                    ; $E91E
	sta $1333                   ; $E920
	lda #$00                    ; $E923
	sta $1334                   ; $E925
	lda #$00                    ; $E928
	sta $1336                   ; $E92A
	jmp loc_E930                ; $E92D
loc_E930:
	lda #$50                    ; $E930
	sta $10                     ; $E932
	lda #$13                    ; $E934
	sta $11                     ; $E936
loc_E938:
	ldy #$00                    ; $E938
	lda ($10),y                 ; $E93A
	cmp #$FF                    ; $E93C
	bne loc_E944                ; $E93E
	jsr sub_E962                ; $E940
	rts                         ; $E943
loc_E944:
	lda $10                     ; $E944
	clc                         ; $E946
	adc $1331                   ; $E947
	sta $10                     ; $E94A
	lda $11                     ; $E94C
	adc #$00                    ; $E94E
	sta $11                     ; $E950
	dec $1335                   ; $E952
	lda $1335                   ; $E955
	cmp #$01                    ; $E958
	bne loc_E938                ; $E95A
	lda #$00                    ; $E95C
	sta $1334                   ; $E95E
	rts                         ; $E961

sub_E962:
	lda #$50                    ; $E962
	sta $42                     ; $E964
	lda #$13                    ; $E966
	sta $43                     ; $E968
	lda $1330                   ; $E96A
	sec                         ; $E96D
	sbc $1335                   ; $E96E
	pha                         ; $E971
	asl a                       ; $E972
	asl a                       ; $E973
	asl a                       ; $E974
	asl a                       ; $E975
	clc                         ; $E976
	adc #$48                    ; $E977
	sta $06B0                   ; $E979
	pla                         ; $E97C
	tax                         ; $E97D
	beq loc_E988                ; $E97E
	lda #$00                    ; $E980  ; (not seen executing)
loc_E982:
	clc                         ; $E982  ; (not seen executing)
	adc #$0A                    ; $E983  ; (not seen executing)
	dex                         ; $E985  ; (not seen executing)
	bne loc_E982                ; $E986  ; (not seen executing)
loc_E988:
	sta $26                     ; $E988
	lda $42                     ; $E98A
	clc                         ; $E98C
	adc $26                     ; $E98D
	sta $42                     ; $E98F
	lda $43                     ; $E991
	adc #$00                    ; $E993
	sta $43                     ; $E995
	lda #$01                    ; $E997
	sta $1334                   ; $E999
	rts                         ; $E99C

sub_E99D:
	lda #$10                    ; $E99D
	sta $14                     ; $E99F
	lda #$14                    ; $E9A1
	sta $15                     ; $E9A3
	lda #$50                    ; $E9A5
	sta $10                     ; $E9A7
	lda #$13                    ; $E9A9
	sta $11                     ; $E9AB
loc_E9AD:
	lda $14                     ; $E9AD
	sta ptr16                   ; $E9AF
	lda $15                     ; $E9B1
	sta $17                     ; $E9B3
	lda $10                     ; $E9B5
	sta $12                     ; $E9B7
	lda $11                     ; $E9B9
	sta $13                     ; $E9BB
	txa                         ; $E9BD
	pha                         ; $E9BE
	jsr sub_E9E7                ; $E9BF
	jsr sub_EA18                ; $E9C2
	pla                         ; $E9C5
	tax                         ; $E9C6
	lda $14                     ; $E9C7
	clc                         ; $E9C9
	adc #$80                    ; $E9CA
	sta $14                     ; $E9CC
	lda $15                     ; $E9CE
	adc #$00                    ; $E9D0
	sta $15                     ; $E9D2
	lda $10                     ; $E9D4
	clc                         ; $E9D6
	adc #$0A                    ; $E9D7
	sta $10                     ; $E9D9
	lda $11                     ; $E9DB
	adc #$00                    ; $E9DD
	sta $11                     ; $E9DF
	inx                         ; $E9E1
	cpx #$07                    ; $E9E2
	bne loc_E9AD                ; $E9E4
	rts                         ; $E9E6

sub_E9E7:
	ldy #$00                    ; $E9E7
	lda ($12),y                 ; $E9E9
	cmp #$FF                    ; $E9EB
	bne loc_E9F3                ; $E9ED
	jsr sub_EA06                ; $E9EF
	rts                         ; $E9F2
loc_E9F3:
	tax                         ; $E9F3
	jsr sub_EAB3                ; $E9F4
	iny                         ; $E9F7
	lda ($12),y                 ; $E9F8
	tax                         ; $E9FA
	jsr sub_EAB3                ; $E9FB
	iny                         ; $E9FE
	lda ($12),y                 ; $E9FF
	tax                         ; $EA01
	jsr sub_EAB3                ; $EA02
	rts                         ; $EA05

sub_EA06:
	ldx #$00                    ; $EA06
	jsr sub_EAB3                ; $EA08
	iny                         ; $EA0B
	ldx #$00                    ; $EA0C
	jsr sub_EAB3                ; $EA0E
	iny                         ; $EA11
	ldx #$00                    ; $EA12
	jsr sub_EAB3                ; $EA14
	rts                         ; $EA17

sub_EA18:
	iny                         ; $EA18
	lda ($12),y                 ; $EA19
	tax                         ; $EA1B
	jsr sub_EA4A                ; $EA1C
	iny                         ; $EA1F
	lda ($12),y                 ; $EA20
	tax                         ; $EA22
	jsr sub_EA4A                ; $EA23
	iny                         ; $EA26
	lda ($12),y                 ; $EA27
	tax                         ; $EA29
	jsr sub_EA4A                ; $EA2A
	iny                         ; $EA2D
	lda ($12),y                 ; $EA2E
	tax                         ; $EA30
	jsr sub_EA4A                ; $EA31
	iny                         ; $EA34
	lda ($12),y                 ; $EA35
	tax                         ; $EA37
	jsr sub_EA4A                ; $EA38
	iny                         ; $EA3B
	lda ($12),y                 ; $EA3C
	tax                         ; $EA3E
	jsr sub_EA4A                ; $EA3F
	iny                         ; $EA42
	lda ($12),y                 ; $EA43
	tax                         ; $EA45
	jsr sub_EA4A                ; $EA46
	rts                         ; $EA49

sub_EA4A:
	tya                         ; $EA4A
	pha                         ; $EA4B
	txa                         ; $EA4C
	asl a                       ; $EA4D
	asl a                       ; $EA4E
	tay                         ; $EA4F
	lda dat_EA8B,y              ; $EA50
	sta $25                     ; $EA53
	lda dat_EA8C,y              ; $EA55
	sta $26                     ; $EA58
	lda dat_EA8D,y              ; $EA5A
	sta $27                     ; $EA5D
	lda dat_EA8E,y              ; $EA5F
	sta $28                     ; $EA62
	pla                         ; $EA64
	tay                         ; $EA65
	pha                         ; $EA66
	asl a                       ; $EA67
	clc                         ; $EA68
	adc #$10                    ; $EA69
	tay                         ; $EA6B
	lda $25                     ; $EA6C
	sta (ptr16),y               ; $EA6E
	iny                         ; $EA70
	lda $26                     ; $EA71
	sta (ptr16),y               ; $EA73
	pla                         ; $EA75
	tay                         ; $EA76
	pha                         ; $EA77
	asl a                       ; $EA78
	adc #$10                    ; $EA79
	clc                         ; $EA7B
	adc #$40                    ; $EA7C
	tay                         ; $EA7E
	lda $27                     ; $EA7F
	sta (ptr16),y               ; $EA81
	iny                         ; $EA83
	lda $28                     ; $EA84
	sta (ptr16),y               ; $EA86
	pla                         ; $EA88
	tay                         ; $EA89
	rts                         ; $EA8A
dat_EA8B:
	.byte $09                                                     ; $EA8B read
dat_EA8C:
	.byte $08                                                     ; $EA8C read
dat_EA8D:
	.byte $10                                                     ; $EA8D read
dat_EA8E:
	.byte $08, $01, $08, $0A, $08, $02, $08, $0B, $08, $03, $08, $0C, $08, $04, $08, $0D; $EA8E read
	.byte $08, $05, $08, $0C, $08, $06, $08, $0E, $08             ; $EA9E read
	.byte $07, $08, $0F, $08, $08, $08, $10, $08                  ; $EAA7 unread
	.byte $09, $08, $11, $08                                      ; $EAAF read

sub_EAB3:
	tya                         ; $EAB3
	pha                         ; $EAB4
	txa                         ; $EAB5
	asl a                       ; $EAB6
	tay                         ; $EAB7
	lda dat_EAF4,y              ; $EAB8
	sta $25                     ; $EABB
	lda dat_EAF4+1,y            ; $EABD
	sta $26                     ; $EAC0
	pla                         ; $EAC2
	tay                         ; $EAC3
	pha                         ; $EAC4
	txa                         ; $EAC5
	asl a                       ; $EAC6
	tay                         ; $EAC7
	lda dat_EB2A,y              ; $EAC8
	sta $27                     ; $EACB
	lda dat_EB2A+1,y            ; $EACD
	sta $28                     ; $EAD0
	pla                         ; $EAD2
	tay                         ; $EAD3
	pha                         ; $EAD4
	asl a                       ; $EAD5
	tay                         ; $EAD6
	lda $25                     ; $EAD7
	sta (ptr16),y               ; $EAD9
	iny                         ; $EADB
	lda $26                     ; $EADC
	sta (ptr16),y               ; $EADE
	pla                         ; $EAE0
	tay                         ; $EAE1
	pha                         ; $EAE2
	asl a                       ; $EAE3
	clc                         ; $EAE4
	adc #$40                    ; $EAE5
	tay                         ; $EAE7
	lda $27                     ; $EAE8
	sta (ptr16),y               ; $EAEA
	iny                         ; $EAEC
	lda $28                     ; $EAED
	sta (ptr16),y               ; $EAEF
	pla                         ; $EAF1
	tay                         ; $EAF2
	rts                         ; $EAF3
dat_EAF4:
	.word dat_B813, dat_B814, dat_B815, dat_B816, dat_B817, dat_B817, dat_B815, dat_B818
	.byte $19, $B8, $1A, $B8, $1B, $B8, $1C, $B8, $1D, $B8, $1E, $B8, $1F, $B8, $14, $B8; $EB04 unread
	.byte $1F, $B8, $14, $B8, $20, $B8, $19, $B8, $21, $B8, $22, $B8, $23, $B8; $EB14 unread
	.byte $24, $B8                                                ; $EB22 read
	.byte $25, $B8                                                ; $EB24 unread
	.byte $26, $B8                                                ; $EB26 read
	.byte $00, $08                                                ; $EB28 unread
dat_EB2A:
	.word dat_B827, dat_B828, dat_B829, dat_B82A, dat_B82B, dat_B82C, dat_B82D, dat_B827
	.byte $2E, $B8, $2F, $B8, $30, $B8, $2B, $B8, $31, $B8, $32, $B8, $33, $B8, $2C, $B8; $EB3A unread
	.byte $34, $B8, $30, $B8, $2F, $B8, $35, $B8, $36, $B8, $37, $B8, $38, $B8; $EB4A unread
	.byte $39, $B8                                                ; $EB58 read
	.byte $35, $B8                                                ; $EB5A unread
	.byte $3A, $B8                                                ; $EB5C read
	.byte $00, $08                                                ; $EB5E unread
	.incbin "gfx/bank_06.bin", $0B60, $0080          ; $EB60-$EBDF gfx
loc_EBE0:
	ldy #$00                    ; $EBE0
loc_EBE2:
	lda (ptr16),y               ; $EBE2
	cmp #$FF                    ; $EBE4
	bne loc_EBE9                ; $EBE6
	rts                         ; $EBE8
loc_EBE9:
	jsr sub_FA92                ; $EBE9
	lda $41                     ; $EBEC
	lsr a                       ; $EBEE
	lsr a                       ; $EBEF
	pha                         ; $EBF0
	lda prg_base                ; $EBF1
	lsr a                       ; $EBF4
	lsr a                       ; $EBF5
	lsr a                       ; $EBF6
	sta $46                     ; $EBF7
	pla                         ; $EBF9
	clc                         ; $EBFA
	adc $46                     ; $EBFB
	sta UM_DMAPAGE              ; $EBFD
	lda #$C0                    ; $EC00
	sta UM_DMACTRL              ; $EC02
	jmp loc_EBE2                ; $EC05
loc_EC08:
	lda $07B0                   ; $EC08
	asl a                       ; $EC0B
	tay                         ; $EC0C
	lda dat_EC1A,y              ; $EC0D
	sta ptr16                   ; $EC10
	lda dat_EC1A+1,y            ; $EC12
	sta $17                     ; $EC15
	jmp loc_EBE0                ; $EC17
dat_EC1A:
	.word dat_EC22, dat_EC38, dat_EC4E, dat_EC64
dat_EC22:
	.word loc_A600
	.byte $EC, $58, $23, $15, $00, $00, $90, $EC, $D8, $22, $15, $00, $00, $FE, $EC, $58; $EC24 read
	.byte $24, $15, $00, $FF                                      ; $EC34 read
dat_EC38:
	.byte $00, $7A, $EC, $D8, $22, $15, $00, $00, $BC, $EC, $58, $23, $15, $00, $00, $D2; $EC38 read
	.byte $EC, $D8, $23, $15, $00, $FF                            ; $EC48 read
dat_EC4E:
	.byte $00, $A6, $EC, $58, $23, $15, $00, $00, $E8, $EC, $D8, $23, $15, $00, $00, $FE; $EC4E read
	.byte $EC, $58, $24, $15, $00, $FF                            ; $EC5E read
dat_EC64:
	.byte $00, $7A, $EC, $D8, $22, $15, $00, $00, $14, $ED, $58, $24, $15, $00, $00, $D2; $EC64 read
	.byte $EC, $D8, $23, $15, $00, $FF                            ; $EC74 read
	.incbin "gfx/bank_06.bin", $0C7A, $00B0          ; $EC7A-$ED29 gfx

sub_ED2A:
	lda $07B0                   ; $ED2A
	asl a                       ; $ED2D
	tay                         ; $ED2E
	lda dat_ED3C,y              ; $ED2F
	sta $10                     ; $ED32
	lda dat_ED3C+1,y            ; $ED34
	sta $11                     ; $ED37
	jmp ($0010)                 ; $ED39
dat_ED3C:
	.word loc_ED44, loc_ED50, loc_ED5C, loc_ED65
loc_ED44:
	lda #$00                    ; $ED44
	sta $099D                   ; $ED46
	lda #$00                    ; $ED49
	sta $099E                   ; $ED4B
	clc                         ; $ED4E
	rts                         ; $ED4F
loc_ED50:
	lda #$01                    ; $ED50  ; (not seen executing)
	sta $099D                   ; $ED52  ; (not seen executing)
	lda #$00                    ; $ED55  ; (not seen executing)
	sta $099E                   ; $ED57  ; (not seen executing)
	clc                         ; $ED5A  ; (not seen executing)
	rts                         ; $ED5B  ; (not seen executing)
loc_ED5C:
	lda #$01                    ; $ED5C
	sta module                  ; $ED5E
	jsr RunModule               ; $ED60
	sec                         ; $ED63
	rts                         ; $ED64
loc_ED65:
	jmp loc_F6B7                ; $ED65

sub_ED68:
	ldx #$00                    ; $ED68  ; (not seen executing)
	lda #$00                    ; $ED6A  ; (not seen executing)
loc_ED6C:
	sta $1200,x                 ; $ED6C  ; (not seen executing)
	inx                         ; $ED6F  ; (not seen executing)
	cpx #$10                    ; $ED70  ; (not seen executing)
	bne loc_ED6C                ; $ED72  ; (not seen executing)
	lda #$F0                    ; $ED74  ; (not seen executing)
	sta $138C                   ; $ED76  ; (not seen executing)
	lda #$00                    ; $ED79  ; (not seen executing)
	ldy #$3D                    ; $ED7B  ; (not seen executing)
loc_ED7D:
	sta $1350,y                 ; $ED7D  ; (not seen executing)
	iny                         ; $ED80  ; (not seen executing)
	cpy #$46                    ; $ED81  ; (not seen executing)
	bne loc_ED7D                ; $ED83  ; (not seen executing)
	rts                         ; $ED85  ; (not seen executing)
	.byte $48, $18, $AD, $A6, $09, $4A, $4A, $4A, $85, $2E, $68, $18, $65, $2E, $60; $ED86 unread

sub_ED95:
	lda #$50                    ; $ED95
	sta $10                     ; $ED97
	lda #$13                    ; $ED99
	sta $11                     ; $ED9B
loc_ED9D:
	lda $10                     ; $ED9D
	clc                         ; $ED9F
	adc $1331                   ; $EDA0
	sta $12                     ; $EDA3
	lda $11                     ; $EDA5
	adc #$00                    ; $EDA7
	sta $13                     ; $EDA9
	lda $1335                   ; $EDAB
	sec                         ; $EDAE
	sbc #$01                    ; $EDAF
	sta $1336                   ; $EDB1
loc_EDB4:
	jsr sub_EEDC                ; $EDB4
	jsr sub_EF3E                ; $EDB7
	jsr sub_EF94                ; $EDBA
	bcs loc_EDC2                ; $EDBD
	jsr sub_EDF7                ; $EDBF
loc_EDC2:
	lda $12                     ; $EDC2
	clc                         ; $EDC4
	adc $1331                   ; $EDC5
	sta $12                     ; $EDC8
	lda $13                     ; $EDCA
	adc #$00                    ; $EDCC
	sta $13                     ; $EDCE
	lda $1336                   ; $EDD0
	sec                         ; $EDD3
	sbc #$01                    ; $EDD4
	sta $1336                   ; $EDD6
	bne loc_EDB4                ; $EDD9
	lda $10                     ; $EDDB
	clc                         ; $EDDD
	adc $1331                   ; $EDDE
	sta $10                     ; $EDE1
	lda $11                     ; $EDE3
	adc #$00                    ; $EDE5
	sta $11                     ; $EDE7
	lda $1335                   ; $EDE9
	sec                         ; $EDEC
	sbc #$01                    ; $EDED
	sta $1335                   ; $EDEF
	cmp #$01                    ; $EDF2
	bne loc_ED9D                ; $EDF4
	rts                         ; $EDF6

sub_EDF7:
	lda $1331                   ; $EDF7
	sec                         ; $EDFA
	sbc #$01                    ; $EDFB
	asl a                       ; $EDFD
	tay                         ; $EDFE
	lda dat_EE0C,y              ; $EDFF
	sta $25                     ; $EE02
	lda dat_EE0C+1,y            ; $EE04
	sta $26                     ; $EE07
	jmp ($0025)                 ; $EE09
dat_EE0C:
	.word loc_EE22, loc_EE23, loc_EE23, loc_EE24, loc_EE25, loc_EE26, loc_EE27, loc_EE28
	.word loc_EE29, loc_EE2A
	.byte $DB, $EE                                                ; $EE20 unread
loc_EE22:
	rts                         ; $EE22  ; (not seen executing)
loc_EE23:
	rts                         ; $EE23  ; (not seen executing)
loc_EE24:
	rts                         ; $EE24  ; (not seen executing)
loc_EE25:
	rts                         ; $EE25  ; (not seen executing)
loc_EE26:
	rts                         ; $EE26  ; (not seen executing)
loc_EE27:
	rts                         ; $EE27  ; (not seen executing)
loc_EE28:
	rts                         ; $EE28  ; (not seen executing)
loc_EE29:
	rts                         ; $EE29  ; (not seen executing)
loc_EE2A:
	ldy #$00                    ; $EE2A
	tya                         ; $EE2C
	pha                         ; $EE2D
	lda ($12),y                 ; $EE2E
	sta $1337                   ; $EE30
	iny                         ; $EE33
	lda ($12),y                 ; $EE34
	sta $1338                   ; $EE36
	iny                         ; $EE39
	lda ($12),y                 ; $EE3A
	sta $1339                   ; $EE3C
	iny                         ; $EE3F
	lda ($12),y                 ; $EE40
	sta $133A                   ; $EE42
	iny                         ; $EE45
	lda ($12),y                 ; $EE46
	sta $133B                   ; $EE48
	iny                         ; $EE4B
	lda ($12),y                 ; $EE4C
	sta $133C                   ; $EE4E
	iny                         ; $EE51
	lda ($12),y                 ; $EE52
	sta $133D                   ; $EE54
	iny                         ; $EE57
	lda ($12),y                 ; $EE58
	sta $133E                   ; $EE5A
	iny                         ; $EE5D
	lda ($12),y                 ; $EE5E
	sta $133F                   ; $EE60
	iny                         ; $EE63
	lda ($12),y                 ; $EE64
	sta $1340                   ; $EE66
	pla                         ; $EE69
	tay                         ; $EE6A
	pha                         ; $EE6B
	lda ($10),y                 ; $EE6C
	sta ($12),y                 ; $EE6E
	iny                         ; $EE70
	lda ($10),y                 ; $EE71
	sta ($12),y                 ; $EE73
	iny                         ; $EE75
	lda ($10),y                 ; $EE76
	sta ($12),y                 ; $EE78
	iny                         ; $EE7A
	lda ($10),y                 ; $EE7B
	sta ($12),y                 ; $EE7D
	iny                         ; $EE7F
	lda ($10),y                 ; $EE80
	sta ($12),y                 ; $EE82
	iny                         ; $EE84
	lda ($10),y                 ; $EE85
	sta ($12),y                 ; $EE87
	iny                         ; $EE89
	lda ($10),y                 ; $EE8A
	sta ($12),y                 ; $EE8C
	iny                         ; $EE8E
	lda ($10),y                 ; $EE8F
	sta ($12),y                 ; $EE91
	iny                         ; $EE93
	lda ($10),y                 ; $EE94
	sta ($12),y                 ; $EE96
	iny                         ; $EE98
	lda ($10),y                 ; $EE99
	sta ($12),y                 ; $EE9B
	pla                         ; $EE9D
	tay                         ; $EE9E
	lda $1337                   ; $EE9F
	sta ($10),y                 ; $EEA2
	iny                         ; $EEA4
	lda $1338                   ; $EEA5
	sta ($10),y                 ; $EEA8
	iny                         ; $EEAA
	lda $1339                   ; $EEAB
	sta ($10),y                 ; $EEAE
	iny                         ; $EEB0
	lda $133A                   ; $EEB1
	sta ($10),y                 ; $EEB4
	iny                         ; $EEB6
	lda $133B                   ; $EEB7
	sta ($10),y                 ; $EEBA
	iny                         ; $EEBC
	lda $133C                   ; $EEBD
	sta ($10),y                 ; $EEC0
	iny                         ; $EEC2
	lda $133D                   ; $EEC3
	sta ($10),y                 ; $EEC6
	iny                         ; $EEC8
	lda $133E                   ; $EEC9
	sta ($10),y                 ; $EECC
	iny                         ; $EECE
	lda $133F                   ; $EECF
	sta ($10),y                 ; $EED2
	iny                         ; $EED4
	lda $1340                   ; $EED5
	sta ($10),y                 ; $EED8
	rts                         ; $EEDA
	.byte $60                                                     ; $EEDB unread

sub_EEDC:
	lda $1333                   ; $EEDC
	sec                         ; $EEDF
	sbc #$01                    ; $EEE0
	asl a                       ; $EEE2
	tay                         ; $EEE3
	lda dat_EEF1,y              ; $EEE4
	sta $25                     ; $EEE7
	lda dat_EEF1+1,y            ; $EEE9
	sta $26                     ; $EEEC
	jmp ($0025)                 ; $EEEE
dat_EEF1:
	.word loc_EEFF, loc_EF00, loc_EF07, loc_EF0E, loc_EF0F, loc_EF10, loc_EF11
loc_EEFF:
	rts                         ; $EEFF  ; (not seen executing)
loc_EF00:
	sta $133C                   ; $EF00  ; (not seen executing)
	sta $133D                   ; $EF03  ; (not seen executing)
	rts                         ; $EF06  ; (not seen executing)
loc_EF07:
	sta $133A                   ; $EF07  ; (not seen executing)
	sta $133B                   ; $EF0A  ; (not seen executing)
	rts                         ; $EF0D  ; (not seen executing)
loc_EF0E:
	rts                         ; $EF0E  ; (not seen executing)
loc_EF0F:
	rts                         ; $EF0F  ; (not seen executing)
loc_EF10:
	rts                         ; $EF10  ; (not seen executing)
loc_EF11:
	ldy $1332                   ; $EF11
	lda ($10),y                 ; $EF14
	sta $1337                   ; $EF16
	iny                         ; $EF19
	lda ($10),y                 ; $EF1A
	sta $1338                   ; $EF1C
	iny                         ; $EF1F
	lda ($10),y                 ; $EF20
	sta $1339                   ; $EF22
	iny                         ; $EF25
	lda ($10),y                 ; $EF26
	sta $133A                   ; $EF28
	iny                         ; $EF2B
	lda ($10),y                 ; $EF2C
	sta $133B                   ; $EF2E
	iny                         ; $EF31
	lda ($10),y                 ; $EF32
	sta $133C                   ; $EF34
	iny                         ; $EF37
	lda ($10),y                 ; $EF38
	sta $133D                   ; $EF3A
	rts                         ; $EF3D

sub_EF3E:
	lda $1333                   ; $EF3E
	sec                         ; $EF41
	sbc #$01                    ; $EF42
	asl a                       ; $EF44
	tay                         ; $EF45
	lda dat_EF53,y              ; $EF46
	sta $25                     ; $EF49
	lda dat_EF53+1,y            ; $EF4B
	sta $26                     ; $EF4E
	jmp ($0025)                 ; $EF50
dat_EF53:
	.word loc_EF61, loc_EF62, loc_EF63, loc_EF64, loc_EF65, loc_EF66, loc_EF67
loc_EF61:
	rts                         ; $EF61  ; (not seen executing)
loc_EF62:
	rts                         ; $EF62  ; (not seen executing)
loc_EF63:
	rts                         ; $EF63  ; (not seen executing)
loc_EF64:
	rts                         ; $EF64  ; (not seen executing)
loc_EF65:
	rts                         ; $EF65  ; (not seen executing)
loc_EF66:
	rts                         ; $EF66  ; (not seen executing)
loc_EF67:
	ldy $1332                   ; $EF67
	lda ($12),y                 ; $EF6A
	sta $133E                   ; $EF6C
	iny                         ; $EF6F
	lda ($12),y                 ; $EF70
	sta $133F                   ; $EF72
	iny                         ; $EF75
	lda ($12),y                 ; $EF76
	sta $1340                   ; $EF78
	iny                         ; $EF7B
	lda ($12),y                 ; $EF7C
	sta $1341                   ; $EF7E
	iny                         ; $EF81
	lda ($12),y                 ; $EF82
	sta $1342                   ; $EF84
	iny                         ; $EF87
	lda ($12),y                 ; $EF88
	sta $1343                   ; $EF8A
	iny                         ; $EF8D
	lda ($12),y                 ; $EF8E
	sta $1344                   ; $EF90
	rts                         ; $EF93

sub_EF94:
	lda $1337                   ; $EF94
	cmp $133E                   ; $EF97
	bcc loc_EFE6                ; $EF9A
	beq loc_EFA0                ; $EF9C
	sec                         ; $EF9E  ; (not seen executing)
	rts                         ; $EF9F  ; (not seen executing)
loc_EFA0:
	lda $1338                   ; $EFA0
	cmp $133F                   ; $EFA3
	bcc loc_EFE6                ; $EFA6
	beq loc_EFAC                ; $EFA8
	sec                         ; $EFAA  ; (not seen executing)
	rts                         ; $EFAB  ; (not seen executing)
loc_EFAC:
	lda $1339                   ; $EFAC
	cmp $1340                   ; $EFAF
	bcc loc_EFE6                ; $EFB2
	beq loc_EFB8                ; $EFB4
	sec                         ; $EFB6
	rts                         ; $EFB7
loc_EFB8:
	lda $133A                   ; $EFB8
	cmp $1341                   ; $EFBB
	bcc loc_EFE6                ; $EFBE
	beq loc_EFC4                ; $EFC0
	sec                         ; $EFC2  ; (not seen executing)
	rts                         ; $EFC3  ; (not seen executing)
loc_EFC4:
	lda $133B                   ; $EFC4
	cmp $1342                   ; $EFC7
	bcc loc_EFE6                ; $EFCA
	beq loc_EFD0                ; $EFCC
	sec                         ; $EFCE  ; (not seen executing)
	rts                         ; $EFCF  ; (not seen executing)
loc_EFD0:
	lda $133C                   ; $EFD0
	cmp $1343                   ; $EFD3
	bcc loc_EFE6                ; $EFD6
	beq loc_EFDC                ; $EFD8
	sec                         ; $EFDA  ; (not seen executing)
	rts                         ; $EFDB  ; (not seen executing)
loc_EFDC:
	lda $133D                   ; $EFDC
	cmp $1344                   ; $EFDF
	bcc loc_EFE6                ; $EFE2
	sec                         ; $EFE4  ; (not seen executing)
	rts                         ; $EFE5  ; (not seen executing)
loc_EFE6:
	clc                         ; $EFE6
	rts                         ; $EFE7
	.byte $30, $FE, $30, $01, $21, $03, $11, $80, $23, $01, $2C, $20, $2E, $2D, $2C, $04; $EFE8 read
	.byte $2E, $2D, $11, $00, $23, $01, $23, $01                  ; $EFF8 read

; ROM chunk $07  file offset $07010-$0800F  mapped at $F000-$FFFF
; fixed bank (4K slot $F000 is never switched)
; coverage: 1002 code bytes (996 seen executing), 1796 data bytes read, 0 gfx, 1298 never touched

	.byte $23, $01, $23, $01, $23, $01, $23, $01, $23, $01, $23, $01, $2C, $04, $2E, $2D; $F000 read
	.byte $23, $01, $23, $01, $23, $01, $2B, $2C, $10, $2E, $2D, $21, $0F, $2C, $08, $03; $F010 read
	.byte $20, $08, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $01, $0C, $20, $08, $2D, $2C; $F020 read
	.byte $02, $2E, $2D, $21, $0F, $2C, $08, $06, $02, $20, $2D, $2C, $02, $2E, $2D, $21; $F030 read
	.byte $0F, $2C, $08, $00, $02, $20, $2D, $2C, $02, $2E, $2D, $2C, $01, $0C, $40, $02; $F040 read
	.byte $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $02, $2E, $2D, $2C, $01, $0C, $02, $20; $F050 read
	.byte $2D, $2C, $04, $2E, $2D, $21, $0F, $2C, $02, $04, $01, $80, $2D, $2C, $02, $2E; $F060 read
	.byte $2D, $2C, $01, $0B, $04, $20, $2D, $2C, $08, $2E, $2D, $2C, $01, $0B, $02, $40; $F070 read
	.byte $2D, $2C, $08, $2E, $2D, $2C, $01, $0B, $08, $10, $2D, $2C, $04, $2E, $2D, $21; $F080 read
	.byte $0F, $2C, $08, $00, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $01, $0C, $20, $08; $F090 read
	.byte $2D, $2C, $04, $2E, $2D, $2C, $01, $0B, $08, $10, $2D, $2C, $04, $2E, $2D, $2C; $F0A0 read
	.byte $01, $0B, $02, $40, $2D, $2C, $04, $2E, $2D, $2C, $08, $02, $01, $80, $2D, $2C; $F0B0 read
	.byte $04, $2E, $2D, $2C, $01, $0C, $02, $20, $2D, $2C, $04, $2E, $2D, $21, $0F, $2C; $F0C0 read
	.byte $01, $0B, $04, $20, $2D, $2C, $04, $2E, $2D, $21, $0F, $2C, $04, $09, $22, $22; $F0D0 read
	.byte $2D, $21, $0F, $2C, $02, $08, $41, $41, $2D, $2C, $08, $01, $02, $20, $2D, $2C; $F0E0 read
	.byte $04, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $01, $0B; $F0F0 read
	.byte $08, $10, $2D, $2C, $04, $2E, $2D, $2C, $01, $0B, $02, $40, $2D, $2C, $04, $2E; $F100 read
	.byte $2D, $2C, $01, $0C, $20, $08, $2D, $2C, $04, $2E, $2D, $2C, $08, $02, $01, $80; $F110 read
	.byte $2D, $2C, $04, $2E, $2D, $21, $0F, $2C, $01, $0B, $04, $20, $2D, $2C, $04, $2E; $F120 read
	.byte $2D, $2C, $08, $00, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $08, $00, $02, $20; $F130 read
	.byte $2D, $21, $0F, $2C, $04, $09, $22, $22, $2D, $2C, $04, $2E, $2D, $2C, $08, $00; $F140 read
	.byte $02, $20, $2D, $21, $0F, $2C, $02, $08, $41, $41, $2D, $2C, $20, $2E, $2D, $30; $F150 read
	.byte $FE, $30, $05, $29, $2C, $04, $2E, $2D, $0D, $2A, $2C, $08, $2E, $2D, $21, $03; $F160 read
	.byte $2B, $29, $25, $30, $FE, $26, $01, $27, $00, $27, $01, $27, $02, $27, $03, $23; $F170 read
	.byte $08, $2C, $08, $2E, $2D, $23, $01, $28, $30, $02, $2C, $04, $2E, $2D, $11, $01; $F180 read
	.byte $23, $01, $23, $01, $23, $01, $23, $01, $23, $01, $23, $01, $23, $01, $23, $01; $F190 read
	.byte $2C, $04, $2E, $2D, $23, $01, $23, $01, $23, $01, $2B, $21, $0F, $21, $0F, $2C; $F1A0 read
	.byte $08, $01, $02, $20, $2D, $21, $0F, $2C, $08, $06, $02, $20, $2D, $2C, $02, $2E; $F1B0 read
	.byte $2D, $21, $0F, $2C, $01, $0C, $20, $08, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C; $F1C0 read
	.byte $08, $00, $02, $20, $2D, $2C, $02, $2E, $2D, $2C, $02, $2E, $2D, $2C, $04, $04; $F1D0 read
	.byte $01, $80, $2D, $2C, $02, $2E, $2D, $2C, $01, $0C, $40, $02, $2D, $2C, $02, $2E; $F1E0 read
	.byte $2D, $21, $0F, $2C, $01, $0C, $02, $20, $2D, $2C, $04, $2E, $2D, $21, $0F, $2C; $F1F0 read
	.byte $01, $0B, $04, $20, $2D, $2C, $08, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $2C; $F200 read
	.byte $04, $2E, $2D, $2C, $01, $0C, $20, $08, $2D, $2C, $04, $2E, $2D, $2C, $08, $02; $F210 read
	.byte $01, $80, $2D, $2C, $04, $2E, $2D, $2C, $01, $0B, $02, $40, $2D, $2C, $04, $2E; $F220 read
	.byte $2D, $2C, $01, $0C, $02, $20, $2D, $2C, $04, $2E, $2D, $21, $0F, $21, $0F, $2C; $F230 read
	.byte $02, $08, $41, $41, $2D, $2C, $01, $0B, $04, $20, $2D, $2C, $04, $2E, $2D, $21; $F240 read
	.byte $0F, $2C, $04, $09, $22, $22, $2D, $2C, $08, $01, $02, $20, $2D, $2C, $04, $2E; $F250 read
	.byte $2D, $2C, $08, $00, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $01, $0B, $02, $40; $F260 read
	.byte $2D, $2C, $04, $2E, $2D, $2C, $08, $02, $01, $80, $2D, $2C, $04, $2E, $2D, $21; $F270 read
	.byte $0F, $2C, $01, $0B, $04, $20, $2D, $2C, $04, $2E, $2D, $2C, $08, $00, $02, $20; $F280 read
	.byte $2D, $2C, $04, $2E, $2D, $2C, $01, $0C, $20, $08, $2D, $2C, $04, $2E, $2D, $2C; $F290 read
	.byte $08, $00, $02, $20, $2D, $21, $0F, $2C, $04, $09, $22, $22, $2D, $2C, $04, $2E; $F2A0 read
	.byte $2D, $2C, $08, $00, $02, $20, $2D, $21, $0F, $2C, $02, $08, $41, $41, $2D, $08; $F2B0 read
	.byte $00, $80, $21, $0F, $08, $00, $20, $21, $0F, $08, $00, $08, $21, $0F, $08, $00; $F2C0 read
	.byte $02, $21, $0F, $08, $80, $00, $21, $0F, $08, $20, $00, $21, $0F, $08, $08, $00; $F2D0 read
	.byte $21, $0F, $08, $02, $00, $21, $0F, $08, $21, $00, $21, $0F, $08, $00, $82, $21; $F2E0 read
	.byte $0F, $08, $11, $82, $2C, $08, $00, $02, $20, $2D, $21, $0F, $2C, $20, $2E, $2D; $F2F0 read
	.byte $30, $FE, $30, $05, $29, $2C, $04, $2E, $2D, $0E, $2A, $23, $01, $23, $00, $21; $F300 read
	.byte $03, $2B, $29, $25, $30, $FE, $26, $02, $27, $00, $27, $01, $27, $02, $27, $03; $F310 read
	.byte $23, $08, $2C, $08, $2E, $2D, $23, $01, $28, $30, $03, $2C, $04, $2E, $2D, $11; $F320 read
	.byte $02, $23, $01, $23, $01, $23, $01, $23, $01, $23, $01, $23, $01, $23, $01, $23; $F330 read
	.byte $01, $2C, $04, $2E, $2D, $23, $01, $23, $01, $23, $01, $2B, $21, $0F, $2C, $08; $F340 read
	.byte $02, $01, $80, $2D, $21, $0F, $2C, $04, $2E, $2D, $2C, $01, $0B, $02, $40, $2D; $F350 read
	.byte $2C, $04, $2E, $2D, $2C, $01, $0C, $02, $20, $2D, $2C, $08, $00, $02, $20, $2D; $F360 read
	.byte $2C, $04, $2E, $2D, $2C, $01, $0C, $20, $08, $2D, $2C, $04, $2E, $2D, $2C, $04; $F370 read
	.byte $2E, $2D, $21, $0F, $2C, $02, $08, $41, $41, $2D, $2C, $01, $0B, $04, $20, $2D; $F380 read
	.byte $2C, $04, $2E, $2D, $21, $0F, $2C, $04, $09, $22, $22, $2D, $2C, $08, $01, $02; $F390 read
	.byte $20, $2D, $21, $0F, $2C, $08, $06, $02, $20, $2D, $2C, $02, $2E, $2D, $21, $0F; $F3A0 read
	.byte $2C, $01, $0C, $20, $08, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $08, $00, $02; $F3B0 read
	.byte $20, $2D, $2C, $02, $2E, $2D, $2C, $02, $2E, $2D, $2C, $01, $0C, $02, $20, $2D; $F3C0 read
	.byte $2C, $04, $2E, $2D, $21, $0F, $2C, $01, $0B, $04, $20, $2D, $2C, $08, $2E, $2D; $F3D0 read
	.byte $2C, $08, $01, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $08, $00, $02, $20, $2D; $F3E0 read
	.byte $2C, $04, $2E, $2D, $2C, $01, $0B, $02, $40, $2D, $2C, $04, $2E, $2D, $2C, $04; $F3F0 read
	.byte $04, $01, $80, $2D, $2C, $02, $2E, $2D, $2C, $01, $0C, $40, $02, $2D, $2C, $02; $F400 read
	.byte $2E, $2D, $21, $0F, $2C, $04, $2E, $2D, $2C, $08, $02, $01, $80, $2D, $2C, $04; $F410 read
	.byte $2E, $2D, $21, $0F, $2C, $01, $0B, $04, $20, $2D, $2C, $04, $2E, $2D, $2C, $08; $F420 read
	.byte $00, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $01, $0C, $20, $08, $2D, $2C, $04; $F430 read
	.byte $2E, $2D, $2C, $08, $00, $02, $20, $2D, $21, $0F, $2C, $04, $09, $22, $22, $2D; $F440 read
	.byte $2C, $04, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $21, $0F, $2C, $02, $08, $41; $F450 read
	.byte $41, $2D, $08, $00, $80, $21, $0F, $08, $00, $20, $21, $0F, $08, $00, $08, $21; $F460 read
	.byte $0F, $08, $00, $02, $21, $0F, $08, $80, $00, $21, $0F, $08, $20, $00, $21, $0F; $F470 read
	.byte $08, $08, $00, $21, $0F, $08, $02, $00, $21, $0F, $08, $21, $00, $21, $0F, $08; $F480 read
	.byte $00, $82, $21, $0F, $08, $11, $82, $2C, $08, $2E, $2D, $2C, $08, $00, $02, $20; $F490 read
	.byte $2D, $2C, $08, $2E, $2D, $2C, $06, $09, $22, $22, $2D, $2C, $08, $2E, $2D, $07; $F4A0 read
	.byte $11, $82, $2C, $20, $2E, $2D, $30, $FE, $30, $05, $29, $2C, $04, $2E, $2D, $0F; $F4B0 read
	.byte $2A, $21, $03, $23, $01, $23, $00, $2B, $29, $25, $30, $FE, $26, $03, $27, $00; $F4C0 read
	.byte $27, $01, $27, $02, $27, $03, $23, $08, $2C, $08, $2E, $2D, $23, $01, $28, $30; $F4D0 read
	.byte $04, $2C, $04, $2E, $2D, $11, $03, $23, $01, $23, $01, $23, $01, $23, $01, $23; $F4E0 read
	.byte $01, $23, $01, $23, $01, $23, $01, $2C, $08, $2E, $2D, $23, $01, $23, $01, $23; $F4F0 read
	.byte $01, $2B, $08, $00, $80, $21, $0F, $08, $00, $20, $21, $0F, $08, $00, $08, $21; $F500 read
	.byte $0F, $08, $00, $02, $21, $0F, $08, $80, $00, $21, $0F, $08, $20, $00, $21, $0F; $F510 read
	.byte $08, $08, $00, $21, $0F, $08, $02, $00, $21, $0F, $08, $21, $00, $21, $0F, $08; $F520 read
	.byte $00, $82, $21, $0F, $08, $11, $82, $23, $02, $21, $0F, $2C, $04, $04, $01, $80; $F530 read
	.byte $2D, $2C, $02, $2E, $2D, $2C, $08, $01, $02, $20, $2D, $2C, $04, $2E, $2D, $2C; $F540 read
	.byte $01, $0B, $04, $20, $2D, $2C, $08, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $2C; $F550 read
	.byte $04, $2E, $2D, $2C, $01, $0B, $02, $40, $2D, $2C, $04, $2E, $2D, $2C, $01, $0C; $F560 read
	.byte $40, $02, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $08, $02, $01, $80, $2D, $2C; $F570 read
	.byte $04, $2E, $2D, $2C, $01, $0B, $02, $40, $2D, $2C, $04, $2E, $2D, $2C, $01, $0C; $F580 read
	.byte $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $2C, $04, $2E; $F590 read
	.byte $2D, $2C, $01, $0C, $20, $08, $2D, $2C, $04, $2E, $2D, $2C, $04, $2E, $2D, $21; $F5A0 read
	.byte $0F, $2C, $02, $08, $41, $41, $2D, $2C, $01, $0B, $04, $20, $2D, $2C, $04, $2E; $F5B0 read
	.byte $2D, $21, $0F, $2C, $04, $09, $22, $22, $2D, $2C, $08, $01, $02, $20, $2D, $21; $F5C0 read
	.byte $0F, $2C, $08, $06, $02, $20, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $01, $0C; $F5D0 read
	.byte $20, $08, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $08, $00, $02, $20, $2D, $2C; $F5E0 read
	.byte $02, $2E, $2D, $2C, $02, $2E, $2D, $2C, $01, $0C, $02, $20, $2D, $2C, $04, $2E; $F5F0 read
	.byte $2D, $21, $0F, $2C, $04, $2E, $2D, $2C, $08, $02, $01, $80, $2D, $2C, $04, $2E; $F600 read
	.byte $2D, $21, $0F, $2C, $01, $0B, $04, $20, $2D, $2C, $04, $2E, $2D, $2C, $08, $00; $F610 read
	.byte $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $01, $0C, $20, $08, $2D, $2C, $04, $2E; $F620 read
	.byte $2D, $2C, $08, $00, $02, $20, $2D, $21, $0F, $2C, $04, $09, $22, $22, $2D, $2C; $F630 read
	.byte $04, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $21, $0F, $2C, $02, $08, $41, $41; $F640 read
	.byte $2D, $08, $00, $80, $21, $0F, $08, $00, $20, $21, $0F, $08, $00, $08, $21, $0F; $F650 read
	.byte $08, $00, $02, $21, $0F, $08, $80, $00, $21, $0F, $08, $20, $00, $21, $0F, $08; $F660 read
	.byte $08, $00, $21, $0F, $08, $02, $00, $21, $0F, $08, $21, $00, $21, $0F, $08, $00; $F670 read
	.byte $82, $21, $0F, $08, $11, $82, $2C, $08, $2E, $2D, $2C, $08, $00, $02, $20, $2D; $F680 read
	.byte $2C, $08, $2E, $2D, $2C, $06, $09, $22, $22, $2D, $2C, $08, $2E, $2D, $07, $11; $F690 read
	.byte $82, $2C, $20, $2E, $2D, $30, $FE, $30, $05, $29, $2C, $04, $2E, $2D, $10, $2A; $F6A0 read
	.byte $23, $01, $2C, $20, $2E, $2D, $2F                       ; $F6B0 read
loc_F6B7:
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
loc_F6CD:
	lda PPUSTATUS               ; $F6CD
	bmi loc_F6CD                ; $F6D0
loc_F6D2:
	lda PPUSTATUS               ; $F6D2
	bpl loc_F6D2                ; $F6D5
	ldy #$3F                    ; $F6D7
loc_F6D9:
	lda #$0E                    ; $F6D9
	sta UM_PALETTE,y            ; $F6DB
	dey                         ; $F6DE
	bpl loc_F6D9                ; $F6DF
	lda #$00                    ; $F6E1
	ldy #$00                    ; $F6E3
loc_F6E5:
	sta a:$0000,y               ; $F6E5
	sta $0100,y                 ; $F6E8
	sta $0200,y                 ; $F6EB
	sta palette_src,y           ; $F6EE
	sta $0400,y                 ; $F6F1
	sta $0500,y                 ; $F6F4
	sta $0600,y                 ; $F6F7
	sta $0700,y                 ; $F6FA
	sta $0800,y                 ; $F6FD
	sta $0900,y                 ; $F700
	sta $0A00,y                 ; $F703
	sta $0B00,y                 ; $F706
	sta $0C00,y                 ; $F709
	sta $0D00,y                 ; $F70C
	sta $0E00,y                 ; $F70F
	sta $0F00,y                 ; $F712
	sta $1000,y                 ; $F715
	sta $1100,y                 ; $F718
	sta $1200,y                 ; $F71B
	sta $1300,y                 ; $F71E
	sta $1400,y                 ; $F721
	sta $1500,y                 ; $F724
	sta $1600,y                 ; $F727
	sta $1700,y                 ; $F72A
	sta $1800,y                 ; $F72D
	sta $1900,y                 ; $F730
	sta $1A00,y                 ; $F733
	sta $1B00,y                 ; $F736
	sta $1C00,y                 ; $F739
	sta $1D00,y                 ; $F73C
	sta $1E00,y                 ; $F73F
	sta $1F00,y                 ; $F742
	iny                         ; $F745
	bne loc_F6E5                ; $F746
	lda #$63                    ; $F748
	sta $00                     ; $F74A
	lda #$F7                    ; $F74C
	sta $01                     ; $F74E
	ldy #$00                    ; $F750
loc_F752:
	lda ($00),y                 ; $F752
	sta a:$0002,y               ; $F754
	iny                         ; $F757
	tya                         ; $F758
	clc                         ; $F759
	adc #$63                    ; $F75A
	cmp #$AA                    ; $F75C
	bne loc_F752                ; $F75E
	jmp a:$0002                 ; $F760
	.byte $8A, $29, $E0, $8D, $26, $40, $8A, $0A, $0A, $0A, $18, $69, $00, $8D, $40, $40; $F763 read
	.byte $18, $69, $01, $8D, $41, $40, $18, $69, $01, $8D, $42, $40, $18, $69, $01, $8D; $F773 read
	.byte $43, $40, $18, $69, $01, $8D, $44, $40, $18, $69, $01, $8D, $45, $40, $18, $69; $F783 read
	.byte $01, $8D, $46, $40, $18, $69, $01, $8D, $47, $40, $AD, $FC, $FF, $85, $00, $AD; $F793 read
	.byte $FD, $FF, $85, $01, $6C, $00, $00                       ; $F7A3 read

ClearOAM:  ; all sprites to Y=$F8, then OAM DMA
	ldx #$00                    ; $F7AA
loc_F7AC:
	lda #$F8                    ; $F7AC
	sta $0200,x                 ; $F7AE
	inx                         ; $F7B1
	inx                         ; $F7B2
	inx                         ; $F7B3
	inx                         ; $F7B4
	cpx #$00                    ; $F7B5
	bne loc_F7AC                ; $F7B7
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
loc_F7CF:
	rts                         ; $F7CF

DrawMetasprite:  ; ($16) = metasprite: [dy tile attr dx]... $80; pos $56/$58, tile+$35, attr+$36
	lda spr_count               ; $F7D0
	cmp #$40                    ; $F7D2
	bcs loc_F7CF                ; $F7D4
	lda #$00                    ; $F7D6
	sta $57                     ; $F7D8
	sta $59                     ; $F7DA
	lda $51                     ; $F7DC
	sta spr_x                   ; $F7DE
	lda $53                     ; $F7E0
	sta spr_y                   ; $F7E2
	ldy #$00                    ; $F7E4
loc_F7E6:
	ldx oam_index               ; $F7E6
	lda (ptr16),y               ; $F7E8
	cmp #$80                    ; $F7EA
	beq loc_F7CF                ; $F7EC
	bcs loc_F809                ; $F7EE
	lda spr_y                   ; $F7F0
	clc                         ; $F7F2
	adc (ptr16),y               ; $F7F3
	sta $5C                     ; $F7F5
	lda $59                     ; $F7F7
	adc #$00                    ; $F7F9
	bne loc_F81C                ; $F7FB
	lda $5C                     ; $F7FD
	cmp #$F0                    ; $F7FF
	bcc loc_F806                ; $F801
	jmp loc_F81C                ; $F803  ; (not seen executing)
loc_F806:
	jmp loc_F856                ; $F806
loc_F809:
	lda spr_y                   ; $F809
	clc                         ; $F80B
	adc (ptr16),y               ; $F80C
	sta $5C                     ; $F80E
	lda $59                     ; $F810
	adc #$FF                    ; $F812
	bne loc_F81C                ; $F814
	lda $5C                     ; $F816
	cmp #$F0                    ; $F818
	bcc loc_F806                ; $F81A
loc_F81C:
	iny                         ; $F81C
	iny                         ; $F81D
	iny                         ; $F81E
	iny                         ; $F81F
	jmp loc_F7E6                ; $F820
loc_F823:
	sta $0200,x                 ; $F823
	dex                         ; $F826
	dey                         ; $F827
	lda (ptr16),y               ; $F828
	clc                         ; $F82A
	adc spr_attr_add            ; $F82B
	and #$DF                    ; $F82D
	sta $0200,x                 ; $F82F
	cmp #$FE                    ; $F832
	bne loc_F836                ; $F834
loc_F836:
	dey                         ; $F836
	dex                         ; $F837
	lda (ptr16),y               ; $F838
	clc                         ; $F83A
	adc spr_tile_base           ; $F83B
	sta $0200,x                 ; $F83D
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
	bne loc_F7E6                ; $F853
	rts                         ; $F855
loc_F856:
	lda $5C                     ; $F856
	sta $0200,x                 ; $F858
	inx                         ; $F85B
	inx                         ; $F85C
	inx                         ; $F85D
	iny                         ; $F85E
	iny                         ; $F85F
	iny                         ; $F860
	lda (ptr16),y               ; $F861
	sta $5A                     ; $F863
	cmp #$80                    ; $F865
	bcs loc_F87F                ; $F867
	lda spr_x                   ; $F869
	clc                         ; $F86B
	adc (ptr16),y               ; $F86C
	sta $5A                     ; $F86E
	lda $57                     ; $F870
	adc #$00                    ; $F872
	bne loc_F892                ; $F874
	lda $5A                     ; $F876
	cmp #$F9                    ; $F878
	bcc loc_F823                ; $F87A
	jmp loc_F892                ; $F87C
loc_F87F:
	lda spr_x                   ; $F87F
	clc                         ; $F881
	adc (ptr16),y               ; $F882
	sta $5A                     ; $F884
	lda $57                     ; $F886
	adc #$FF                    ; $F888
	bne loc_F892                ; $F88A
	lda $5A                     ; $F88C
	cmp #$F9                    ; $F88E
	bcc loc_F823                ; $F890
loc_F892:
	iny                         ; $F892
	jmp loc_F7E6                ; $F893
loc_F896:
	rts                         ; $F896

HideRemainingSprites:
	lda spr_count               ; $F897
	cmp #$40                    ; $F899
	bcs loc_F896                ; $F89B
	ldx oam_index               ; $F89D
	lda #$F8                    ; $F89F
	sta $0200,x                 ; $F8A1
	lda oam_index               ; $F8A4
	clc                         ; $F8A6
	adc #$C4                    ; $F8A7
	sta oam_index               ; $F8A9
	lda spr_count               ; $F8AB
	clc                         ; $F8AD
	adc #$01                    ; $F8AE
	sta spr_count               ; $F8B0
	jmp HideRemainingSprites    ; $F8B2

sub_F8B5:
	ldx #$00                    ; $F8B5
	lda #$00                    ; $F8B7
	sta $47,x                   ; $F8B9
	jsr sub_F8F8                ; $F8BB
	lda $4B,x                   ; $F8BE
	eor $47,x                   ; $F8C0
	and $47,x                   ; $F8C2
	sta $49,x                   ; $F8C4
	lda $47,x                   ; $F8C6
	sta $4B,x                   ; $F8C8
	ldx #$01                    ; $F8CA
	lda #$00                    ; $F8CC
	sta $47,x                   ; $F8CE
	jsr sub_F8F8                ; $F8D0
	lda $4B,x                   ; $F8D3
	eor $47,x                   ; $F8D5
	and $47,x                   ; $F8D7
	sta $49,x                   ; $F8D9
	lda $47,x                   ; $F8DB
	sta $4B,x                   ; $F8DD
	lda $47                     ; $F8DF
	ora $48                     ; $F8E1
	sta $47                     ; $F8E3
	sta $48                     ; $F8E5
	lda $4B                     ; $F8E7
	ora $4C                     ; $F8E9
	sta $4B                     ; $F8EB
	sta $4C                     ; $F8ED
	lda $49                     ; $F8EF
	ora $4A                     ; $F8F1
	sta $49                     ; $F8F3
	sta $4A                     ; $F8F5
	rts                         ; $F8F7

sub_F8F8:
	lda #$01                    ; $F8F8
	sta JOY1                    ; $F8FA
	lda #$00                    ; $F8FD
	sta JOY1                    ; $F8FF
	ldy #$08                    ; $F902
loc_F904:
	lda JOY1,x                  ; $F904
	lsr a                       ; $F907
	rol $47,x                   ; $F908
	and #$01                    ; $F90A
	ora $47,x                   ; $F90C
	sta $47,x                   ; $F90E
	dey                         ; $F910
	bne loc_F904                ; $F911
	rts                         ; $F913

sub_F914:
	lda PPUSTATUS               ; $F914
	bmi sub_F914                ; $F917
loc_F919:
	lda PPUSTATUS               ; $F919
	bpl loc_F919                ; $F91C
	rts                         ; $F91E

sub_F91F:
	lda #$00                    ; $F91F
	sta $0382                   ; $F921
loc_F924:
	lda $0380                   ; $F924
	sta $0381                   ; $F927
loc_F92A:
	jsr sub_F914                ; $F92A
	lda #$02                    ; $F92D
	sta OAMDMA                  ; $F92F
	jsr sub_F9DA                ; $F932
	dec $0381                   ; $F935
	bne loc_F92A                ; $F938
	ldx #$00                    ; $F93A
	ldy #$00                    ; $F93C
loc_F93E:
	lda palette_src,y           ; $F93E
	cmp palette_buf,y           ; $F941
	bne loc_F949                ; $F944
	jmp loc_F96B                ; $F946
loc_F949:
	lda palette_buf,y           ; $F949
	sec                         ; $F94C
	sbc palette_src,y           ; $F94D
	and #$0F                    ; $F950
	beq loc_F95F                ; $F952
	lda palette_src,y           ; $F954
	and #$0F                    ; $F957
	sta palette_buf,y           ; $F959
	jmp loc_F968                ; $F95C
loc_F95F:
	lda palette_buf,y           ; $F95F
	clc                         ; $F962
	adc #$10                    ; $F963
	sta palette_buf,y           ; $F965
loc_F968:
	inc $0382                   ; $F968
loc_F96B:
	inx                         ; $F96B
	iny                         ; $F96C
	cpy #$40                    ; $F96D
	bcs loc_F974                ; $F96F
	jmp loc_F93E                ; $F971
loc_F974:
	lda $0382                   ; $F974
	beq loc_F981                ; $F977
	lda #$01                    ; $F979
	sta $0382                   ; $F97B
	jmp loc_F924                ; $F97E
loc_F981:
	rts                         ; $F981

sub_F982:
	lda #$00                    ; $F982
	sta $0382                   ; $F984
loc_F987:
	lda $0380                   ; $F987
	sta $0381                   ; $F98A
loc_F98D:
	jsr sub_F914                ; $F98D
	lda #$02                    ; $F990
	sta OAMDMA                  ; $F992
	jsr sub_F9DA                ; $F995
	dec $0381                   ; $F998
	bne loc_F98D                ; $F99B
	ldy #$00                    ; $F99D
	ldx #$00                    ; $F99F
loc_F9A1:
	lda palette_buf,y           ; $F9A1
	cmp #$0D                    ; $F9A4
	beq loc_F9C3                ; $F9A6
	lda palette_buf,y           ; $F9A8
	cmp #$10                    ; $F9AB
	bcc loc_F9BB                ; $F9AD
	lda palette_buf,y           ; $F9AF
	sec                         ; $F9B2
	sbc #$10                    ; $F9B3
	sta palette_buf,y           ; $F9B5
	jmp loc_F9C0                ; $F9B8
loc_F9BB:
	lda #$0D                    ; $F9BB
	sta palette_buf,y           ; $F9BD
loc_F9C0:
	inc $0382                   ; $F9C0
loc_F9C3:
	inx                         ; $F9C3
	iny                         ; $F9C4
	cpy #$40                    ; $F9C5
	bcs loc_F9CC                ; $F9C7
	jmp loc_F9A1                ; $F9C9
loc_F9CC:
	lda $0382                   ; $F9CC
	beq loc_F9D9                ; $F9CF
	lda #$01                    ; $F9D1
	sta $0382                   ; $F9D3
	jmp loc_F987                ; $F9D6
loc_F9D9:
	rts                         ; $F9D9

sub_F9DA:
	lsr $0382                   ; $F9DA
	bcc loc_F9E2                ; $F9DD
	jsr sub_F9E3                ; $F9DF
loc_F9E2:
	rts                         ; $F9E2

sub_F9E3:
	ldx #$00                    ; $F9E3
loc_F9E5:
	lda palette_buf,x           ; $F9E5
	sta UM_PALETTE,x            ; $F9E8
	inx                         ; $F9EB
	cpx #$40                    ; $F9EC
	bne loc_F9E5                ; $F9EE
	rts                         ; $F9F0

CopyBytesAddBrightness:  ; ($1A) -> ($1C), $1E/$1F+1 bytes, + $0991 each
	ldy #$00                    ; $F9F1
loc_F9F3:
	lda ($1A),y                 ; $F9F3
	clc                         ; $F9F5
	adc brightness              ; $F9F6
	sta ($1C),y                 ; $F9F9
	jsr sub_FA11                ; $F9FB
	jsr sub_FA18                ; $F9FE
	lda $1E                     ; $FA01
	sec                         ; $FA03
	sbc #$01                    ; $FA04
	sta $1E                     ; $FA06
	lda $1F                     ; $FA08
	sbc #$00                    ; $FA0A
	sta $1F                     ; $FA0C
	bcs loc_F9F3                ; $FA0E
	rts                         ; $FA10

sub_FA11:
	inc $1A                     ; $FA11
	bne loc_FA17                ; $FA13
	inc $1B                     ; $FA15
loc_FA17:
	rts                         ; $FA17

sub_FA18:
	inc $1C                     ; $FA18
	bne loc_FA1E                ; $FA1A
	inc $1D                     ; $FA1C  ; (not seen executing)
loc_FA1E:
	rts                         ; $FA1E
	.byte $A0, $00, $8A, $91, $1C, $20, $18, $FA, $A5, $1E, $38, $E9, $01, $85, $1E, $A5; $FA1F unread
	.byte $1F, $E9, $00, $85, $1F, $B0, $EB, $60                  ; $FA2F unread
loc_FA37:
	rts                         ; $FA37

RunDMAList:  ; ($16) = list of 7-byte entries [bank srclo srchi dstlo dsthi lenlo lenhi], $FF ends
	ldy #$00                    ; $FA38
loc_FA3A:
	lda (ptr16),y               ; $FA3A
	cmp #$FF                    ; $FA3C
	beq loc_FA37                ; $FA3E
	sta $41                     ; $FA40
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
	lda $41                     ; $FA6A
	lsr a                       ; $FA6C
	lsr a                       ; $FA6D
	pha                         ; $FA6E
	lda prg_base                ; $FA6F
	lsr a                       ; $FA72
	lsr a                       ; $FA73
	lsr a                       ; $FA74
	sta $46                     ; $FA75
	pla                         ; $FA77
	clc                         ; $FA78
	adc $46                     ; $FA79
	sta UM_DMAPAGE              ; $FA7B
	lda #$C0                    ; $FA7E
	sta UM_DMACTRL              ; $FA80
	jsr sub_F914                ; $FA83
	jmp loc_FA3A                ; $FA86

PrepareDMAEntry:  ; first entry of ($16), not started
	ldy #$00                    ; $FA89
	lda (ptr16),y               ; $FA8B
	cmp #$FF                    ; $FA8D
	bne sub_FA92                ; $FA8F
	rts                         ; $FA91  ; (not seen executing)

sub_FA92:
	sta $41                     ; $FA92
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
	lda $41                     ; $FAC4
	and #$03                    ; $FAC6
	tax                         ; $FAC8
	pla                         ; $FAC9
loc_FACA:
	dex                         ; $FACA
	cpx #$FF                    ; $FACB
	beq loc_FAD5                ; $FACD
	clc                         ; $FACF
	adc #$20                    ; $FAD0
	jmp loc_FACA                ; $FAD2
loc_FAD5:
	rts                         ; $FAD5
	.byte $98, $48, $A0, $00, $B1, $1A, $A0, $03, $18, $71, $1A, $A0, $00, $91, $1A, $A0; $FAD6 unread
	.byte $04, $B1, $1A, $A0, $01, $71, $1A, $91, $1A, $A0, $04, $B1, $1A, $10, $05, $A9; $FAE6 unread
	.byte $FF, $4C, $FC, $FA, $A9, $00, $A0, $02, $71, $1A, $91, $1A, $68, $A8, $60, $A9; $FAF6 unread
	.byte $80, $38, $E5, $80, $85, $1A, $A9, $00, $85, $1B, $85, $1D, $A9, $78, $85, $1C; $FB06 unread
	.byte $A9, $07, $85, $1E, $A9, $00, $85, $1F, $A9, $00, $8D, $91, $09, $20, $F1, $F9; $FB16 unread
	.byte $A5, $81, $C9, $02, $F0, $01, $60, $A2, $00, $B5, $78, $D0, $0A, $E8, $E4, $80; $FB26 unread
	.byte $D0, $F7, $A9, $30, $85, $78, $60, $8A, $48, $85, $1E, $18, $69, $78, $85, $1A; $FB36 unread
	.byte $A9, $00, $85, $1B, $A9, $78, $85, $1C, $A9, $00, $85, $1D, $A5, $80, $18, $E5; $FB46 unread
	.byte $1E, $85, $1E, $A9, $00, $85, $1F, $A9, $30, $8D, $91, $09, $20, $F1, $F9, $68; $FB56 unread
	.byte $85, $1E, $F0, $09, $C6, $1E, $A2, $00, $86, $1F, $20, $1F, $FA, $60, $A5, $81; $FB66 unread
	.byte $F0, $05, $C9, $01, $F0, $10, $60, $A2, $00, $B5, $78, $18, $69, $30, $95, $78; $FB76 unread
	.byte $E8, $E4, $80, $D0, $F4, $60, $A0, $00, $A2, $00, $B5, $78, $D0, $0E, $C0, $01; $FB86 unread
	.byte $F0, $0A, $E4, $80, $F0, $06, $E8, $E4, $80, $D0, $EF, $60, $18, $69, $30, $95; $FB96 unread
	.byte $78, $A0, $01, $4C, $9C, $FB, $AE, $C0, $01, $A0, $00, $A5, $82, $9D, $00, $01; $FBA6 unread
	.byte $E8, $98, $18, $65, $83, $9D, $00, $01, $E8, $B9, $78, $00, $D0, $02, $A9, $20; $FBB6 unread
	.byte $9D, $00, $01, $E8, $C8, $EE, $C0, $01, $EE, $C0, $01, $EE, $C0, $01, $C4, $80; $FBC6 unread
	.byte $D0, $D9, $60, $A9, $FF, $8D, $00, $01, $60, $A0, $00, $B9, $00, $01, $C9, $FF; $FBD6 unread
	.byte $F0, $F1, $8D, $06, $20, $C8, $B9, $00, $01, $8D, $06, $20, $C8, $B9, $00, $01; $FBE6 unread
	.byte $8D, $07, $20, $C8, $4C, $E1, $FB, $A9, $10, $85, $74, $A9, $27, $85, $75, $20; $FBF6 unread
	.byte $9C, $FC, $A5, $76, $85, $7C, $A5, $77, $85, $7D, $A9, $E8, $85, $74, $A9, $03; $FC06 unread
	.byte $85, $75, $20, $9C, $FC, $A5, $70, $85, $78, $20, $8D, $FC, $A9, $64, $85, $74; $FC16 unread
	.byte $A9, $00, $85, $75, $20, $9C, $FC, $A5, $70, $85, $79, $20, $8D, $FC, $A9, $0A; $FC26 unread
	.byte $85, $74, $A9, $00, $85, $75, $20, $9C, $FC, $A5, $70, $85, $7A, $A5, $76, $85; $FC36 unread
	.byte $7B, $A9, $00, $85, $72, $85, $73, $A5, $7C, $85, $70, $A5, $7D, $85, $71, $A9; $FC46 unread
	.byte $E8, $85, $74, $A9, $03, $85, $75, $20, $9C, $FC, $A5, $70, $85, $7C, $20, $8D; $FC56 unread
	.byte $FC, $A9, $64, $85, $74, $A9, $00, $85, $75, $20, $9C, $FC, $A5, $70, $85, $7D; $FC66 unread
	.byte $20, $8D, $FC, $A9, $0A, $85, $74, $A9, $00, $85, $75, $20, $9C, $FC, $A5, $70; $FC76 unread
	.byte $85, $7E, $A5, $76, $85, $7F, $60, $A9, $00, $85, $72, $85, $73, $A5, $76, $85; $FC86 unread
	.byte $70, $A5, $77, $85, $71, $60, $A9, $00, $85, $78, $85, $79, $A2, $20, $18, $26; $FC96 unread
	.byte $70, $26, $71, $26, $72, $26, $73, $26, $78, $26, $79, $B0, $10, $A5, $79, $C5; $FCA6 unread
	.byte $75, $F0, $04, $90, $15, $B0, $06, $A5, $78, $C5, $74, $90, $0D, $A5, $78, $E5; $FCB6 unread
	.byte $74, $85, $78, $A5, $79, $E5, $75, $85, $79, $38, $26, $70, $26, $71, $26, $72; $FCC6 unread
	.byte $26, $73, $CA, $D0, $D2, $60                            ; $FCD6 unread

sub_FCDC:
	lda #$00                    ; $FCDC
	sta $78                     ; $FCDE
	ldx #$08                    ; $FCE0
loc_FCE2:
	lsr $70                     ; $FCE2
	bcc loc_FCE9                ; $FCE4
	clc                         ; $FCE6
	adc $74                     ; $FCE7
loc_FCE9:
	ror a                       ; $FCE9
	ror $78                     ; $FCEA
	dex                         ; $FCEC
	bne loc_FCE2                ; $FCED
	sta $79                     ; $FCEF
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

