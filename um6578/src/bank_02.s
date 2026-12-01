; BANK_02: ROM chunks $02, $03, $04, $05, $06, $07
.include "symbols.inc"
.include "globals.inc"
.segment "BANK_02"

; ROM chunk $02  file offset $02010-$0300F  mapped at $A000-$AFFF
; fixed bank (4K slot $A000 is never switched)
; coverage: 2055 code bytes (1419 seen executing), 44 data bytes read, 0 gfx, 1997 never touched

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
	sta $4015                   ; $A014
	lda #$00                    ; $A017
	sta $4008                   ; $A019
	lda #$0F                    ; $A01C
	sta $4015                   ; $A01E
	lda #$30                    ; $A021
	sta $4000                   ; $A023
	jsr $8CAA                   ; $A026
	sta $4004                   ; $A029
	jsr $8CAA                   ; $A02C
	sta $400C                   ; $A02F
	jsr $8CAA                   ; $A032
	lda #$7F                    ; $A035
	jsr $8CAA                   ; $A037
	sta $4001                   ; $A03A
	jsr $8CAA                   ; $A03D
	sta $4005                   ; $A040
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
	iny                         ; $A07E  ; (not seen executing)
	iny                         ; $A07F  ; (not seen executing)
	jmp $80E9                   ; $A080  ; (not seen executing)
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
	.byte $07, $18, $F0, $07, $A2, $00, $A0, $00, $20, $1B, $81, $60, $A9, $30, $9D, $00; $A105 unread
	.byte $40, $20, $AA, $8C, $D0, $12, $BD, $13, $18, $29, $41, $0D, $69, $18, $D0, $EC; $A115 unread
	.byte $BD, $5B, $18, $20, $85, $82, $A2, $00, $BD, $A9, $18, $99, $02, $40, $20, $AA; $A125 unread
	.byte $8C, $BD, $55, $18, $09, $08, $99, $03, $40, $4C, $AA, $8C, $AD, $6A, $18, $F0; $A135 unread
	.byte $11, $EE, $70, $18, $AD, $70, $18, $CD, $6A, $18, $D0, $06, $A9, $00, $8D, $70; $A145 unread
	.byte $18, $60, $AD, $00, $18, $CD, $69, $18, $F0, $03, $20, $F5, $80; $A155 unread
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
	sta $4008                   ; $A241  ; (not seen executing)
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
	sta $4000,x                 ; $A2A5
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
	jmp $8597                   ; $A4A8  ; (not seen executing)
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
	sta $4015                   ; $A574  ; (not seen executing)
	lda $8F6B,x                 ; $A577  ; (not seen executing)
	sta $4010                   ; $A57A  ; (not seen executing)
	lda $8F6C,x                 ; $A57D  ; (not seen executing)
	sta $4011                   ; $A580  ; (not seen executing)
	lda $8F6D,x                 ; $A583  ; (not seen executing)
	sta $4012                   ; $A586  ; (not seen executing)
	lda $8F6E,x                 ; $A589  ; (not seen executing)
	sta $4013                   ; $A58C  ; (not seen executing)
	lda #$1F                    ; $A58F  ; (not seen executing)
	sta $4015                   ; $A591  ; (not seen executing)
	ldx #$03                    ; $A594  ; (not seen executing)
	rts                         ; $A596  ; (not seen executing)
	.byte $B1, $E0, $C9, $E6, $B0, $03, $4C, $B5, $85, $C9, $F0, $90, $0D, $29, $0F, $C9; $A597 unread
	.byte $0B, $90, $03, $4C, $93, $8B, $B1, $E0, $D0, $04, $E0, $05, $F0, $00, $29, $F0; $A5A7 unread
	.byte $C9, $00, $D0, $73, $B1, $E0, $29, $0F, $D0, $03, $4C, $2E, $86, $9D, $0D, $18; $A5B7 unread
	.byte $BD, $13, $18, $29, $F9, $9D, $13, $18, $C8, $B1, $E0, $E0, $02, $F0, $46, $E0; $A5C7 unread
	.byte $05, $D0, $08, $A9, $30, $9D, $67, $18, $4C, $26, $86, $9D, $67, $18, $C8, $B1; $A5D7 unread
	.byte $E0, $C9, $88, $F0, $23, $BD, $13, $18, $09, $80, $9D, $13, $18, $B1, $E0, $E0; $A5E7 unread
	.byte $04, $D0, $03, $8D, $7A, $18, $20, $1F, $89, $B0, $06, $9D, $01, $40, $20, $AA; $A5F7 unread
	.byte $8C, $AE, $58, $18, $C8, $4C, $97, $85, $BD, $13, $18, $29, $7F, $9D, $13, $18; $A607 unread
	.byte $A9, $7F, $4C, $F6, $85, $8D, $08, $40, $20, $AA, $8C, $C8, $4C, $97, $85, $C9; $A617 unread
	.byte $00, $D0, $E2, $C8, $4C, $97, $85, $E0, $05, $D0, $07, $B1, $E0, $C9, $10, $D0; $A627 unread
	.byte $01, $C8, $BD, $0D, $18, $9D, $01, $18, $B1, $E0, $E0, $02, $F0, $23, $4A, $4A; $A637 unread
	.byte $4A, $4A, $9D, $61, $18, $E0, $05, $F0, $0A, $BD, $67, $18, $29, $10, $F0, $2D; $A647 unread
	.byte $BD, $61, $18, $1D, $67, $18, $20, $1F, $89, $B0, $06, $9D, $00, $40, $20, $AA; $A657 unread
	.byte $8C, $AE, $58, $18, $B1, $E0, $29, $0F, $E0, $05, $F0, $09, $85, $ED, $B1, $E0; $A667 unread
	.byte $F0, $03, $C8, $B1, $E0, $85, $EC, $20, $D3, $87, $4C, $8D, $8C, $BD, $67, $18; $A677 unread
	.byte $4C, $5D, $86                                           ; $A687 unread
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
	sta $4008                   ; $A6B5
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
	sta $4003,x                 ; $A810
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
	sta $4002,x                 ; $A827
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
	lda $1801,x                 ; $A903
	adc $E4                     ; $A906
	sta $E4                     ; $A908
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
	sec                         ; $A930  ; (not seen executing)
	bne loc_A925                ; $A931  ; (not seen executing)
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
	sta $4000,x                 ; $A949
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
	.byte $8D, $6A, $18, $A9, $00, $8D, $70, $18, $C8, $4C, $AB, $84, $BD, $31, $18, $9D; $AB08 unread
	.byte $25, $18, $BD, $37, $18, $9D, $2B, $18, $4C, $56, $8B, $C8, $B1, $E0, $C9, $FF; $AB18 unread
	.byte $D0, $22, $C8, $B1, $E0, $9D, $25, $18, $85, $E2, $C8, $B1, $E0, $9D, $2B, $18; $AB28 unread
	.byte $85, $E1, $A5, $E2, $85, $E0, $A0, $00, $BD, $13, $18, $4A, $B0, $03, $4C, $AB; $AB38 unread
	.byte $84, $4C, $97, $85, $FE, $19, $18, $DD, $19, $18, $F0, $10, $B0, $BE, $A0, $00; $AB48 unread
	.byte $BD, $25, $18, $85, $E0, $BD, $2B, $18, $85, $E1, $D0, $DC, $A9, $00, $9D, $19; $AB58 unread
	.byte $18, $BD, $13, $18, $29, $F7, $9D, $13, $18, $C8, $98, $18, $65, $E0, $85, $E0; $AB68 unread
	.byte $A9, $00, $A8, $65, $E1, $85, $E1, $BD, $13, $18, $4A, $B0, $03, $4C, $AB, $84; $AB78 unread
	.byte $BD, $13, $18, $29, $FB, $9D, $13, $18, $4C, $97, $85, $C9, $0E, $F0, $8C, $90; $AB88 unread
	.byte $03, $4C, $18, $8C, $C9, $0D, $F0, $39, $C9, $0C, $F0, $29, $C9, $0B, $F0, $0B; $AB98 unread
	.byte $B1, $E0, $29, $0F, $9D, $6D, $18, $C8, $4C, $AB, $84, $C8, $98, $18, $65, $E0; $ABA8 unread
	.byte $9D, $31, $18, $A9, $00, $65, $E1, $9D, $37, $18, $BD, $13, $18, $09, $08, $9D; $ABB8 unread
	.byte $13, $18, $4C, $A5, $84, $C8, $BD, $13, $18, $29, $DF, $9D, $13, $18, $4C, $A5; $ABC8 unread
	.byte $84, $BD, $13, $18, $29, $20, $F0, $03, $4C, $01, $8C, $20, $9D, $8C, $C8, $98; $ABD8 unread
	.byte $18, $65, $E0, $9D, $49, $18, $A9, $00, $A8, $65, $E1, $9D, $4F, $18, $BD, $13; $ABE8 unread
	.byte $18, $09, $20, $9D, $13, $18, $4C, $56, $8B, $BD, $49, $18, $85, $E0, $BD, $4F; $ABF8 unread
	.byte $18, $85, $E1, $BD, $13, $18, $29, $DF, $9D, $13, $18, $A0, $00, $4C, $A5, $84; $AC08 unread
	.byte $BD, $07, $18, $85, $E4, $A9, $00, $9D, $07, $18, $8A, $0A, $AA, $BD, $31, $8D; $AC18 unread
	.byte $85, $E2, $E8, $BD, $31, $8D, $85, $E3, $AE, $58, $18, $6C, $E2, $00, $A9, $30; $AC28 unread
	.byte $20, $1F, $89, $B0, $06, $9D, $00, $40, $20, $AA, $8C, $AE, $58, $18, $60; $AC38 unread
	lda #$0B                    ; $AC47
	sta $4015                   ; $AC49
	lda #$00                    ; $AC4C
	sta $4008                   ; $AC4E
	lda #$0F                    ; $AC51
	sta $4015                   ; $AC53
	rts                         ; $AC56
	.byte $AE, $5D, $18, $A9, $30, $9D, $00, $40, $20, $AA, $8C, $A9, $7F, $9D, $01, $40; $AC57 unread
	.byte $20, $AA, $8C, $AD, $17, $18, $29, $F9, $8D, $17, $18, $8E, $8A, $18, $BD, $07; $AC67 unread
	.byte $18, $F0, $06, $AC, $5D, $18, $20, $1B, $81, $AE, $58, $18, $60, $A9, $30, $8D; $AC77 unread
	.byte $0C, $40, $20, $AA, $8C, $60                            ; $AC87 unread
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
	.byte $36, $8C, $36, $8C, $47, $8C, $84, $8C, $57, $8C, $36, $8C; $AD31 unread
	.byte $33, $89, $5D, $89, $C3, $89                            ; $AD3D read
	.byte $93, $8B, $5C, $0D, $9C, $0C, $E8, $0B, $3C, $0B, $9C, $0A, $02, $0A, $72, $09; $AD43 unread
	.byte $EC, $08, $6C, $08, $F2, $07, $80, $07, $14, $07, $AE, $06; $AD53 unread
	.byte $4E, $06                                                ; $AD5F read
	.byte $F4, $05                                                ; $AD61 unread
	.byte $9E, $05                                                ; $AD63 read
	.byte $4E, $05                                                ; $AD65 unread
	.byte $01, $05, $B9, $04, $76, $04                            ; $AD67 read
	.byte $36, $04, $F9, $03                                      ; $AD6D unread
	.byte $C0, $03                                                ; $AD71 read
	.byte $8A, $03, $57, $03, $27, $03, $FA, $02, $CF, $02, $A7, $02, $81, $02, $5D, $02; $AD73 unread
	.byte $3B, $02, $1B, $02, $FD, $01, $E0, $01, $C5, $01, $00, $05, $DB, $8F, $00, $05; $AD83 unread
	.byte $DB, $8F, $00, $05, $E1, $8F, $00, $05, $EE, $8F, $00, $05, $EE, $8F, $03, $8E; $AD93 unread
	.byte $09, $8E                                                ; $ADA3 unread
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
	.byte $35, $44, $53, $42, $FF, $FB, $11, $12, $13, $12, $11, $10, $1F, $1E, $1D, $1E; $AF05 unread
	.byte $1F, $10, $FE, $FF, $FB, $11, $12, $23, $12, $11, $20, $1F, $1E, $2D, $1E, $1F; $AF15 unread
	.byte $10, $FE, $FF, $FB, $11, $12, $13, $12, $11, $10, $1F, $1E, $2D, $1E, $1F, $10; $AF25 unread
	.byte $FE, $FF, $FB, $11, $12, $13, $12, $11, $20, $1F, $1E, $1D, $1E, $1F, $20, $FE; $AF35 unread
	.byte $FF, $FB, $10, $17, $FE, $FF, $FF, $50, $FB, $11, $12, $13, $12, $11, $10, $1F; $AF45 unread
	.byte $1E, $1D, $1E, $1F, $10, $FE, $FF, $FB, $11, $12, $14, $12, $11, $10, $1F, $1E; $AF55 unread
	.byte $2D, $1E, $1F, $10, $FE, $FF, $0F, $00, $05, $20, $0C, $00, $00, $14, $0D, $00; $AF65 unread
	.byte $00, $14, $0E, $00, $00, $14, $0F, $00, $00, $14, $0F, $00, $05, $20, $09, $00; $AF75 unread
	.byte $0D, $01, $0D, $00, $0E, $2C, $0D, $00, $0E, $2C, $0D, $00, $0E, $2C, $0D, $00; $AF85 unread
	.byte $0E, $2C, $0D, $00, $0E, $2C, $0D, $00, $0E, $2C, $0D, $00, $0E, $2C, $0D, $00; $AF95 unread
	.byte $0E, $2C, $0D, $00, $0E, $2C, $0D, $00, $0E, $2C, $0D, $00, $0E, $2C, $0D, $00; $AFA5 unread
	.byte $19, $2C, $0D, $00, $24, $2C, $0D, $00, $2F, $2C, $0D, $00, $3A, $2C, $0D, $00; $AFB5 unread
	.byte $3A, $2C, $0D, $00, $45, $2C, $0D, $00, $50, $2C, $0D, $00, $5B, $2C, $0D, $00; $AFC5 unread
	.byte $66, $2C, $0D, $00, $71, $2C, $01, $45, $24, $21, $11, $FF, $01, $A2, $A1, $71; $AFD5 unread
	.byte $61, $51, $50, $51, $50, $51, $50, $41, $FF, $01, $EE, $86, $34, $33, $24, $13; $AFE5 unread
	.byte $12, $12, $FF                                           ; $AFF5 unread
	.byte $28, $29                                                ; $AFF8 read
	.byte $2A, $2B, $2C, $2D, $2E, $2F                            ; $AFFA unread

; ROM chunk $03  file offset $03010-$0400F  mapped at $B000-$BFFF
; fixed bank (4K slot $B000 is never switched)
; coverage: 0 code bytes (0 seen executing), 143 data bytes read, 0 gfx, 3953 never touched

	.byte $30, $31, $32, $33, $34, $35, $36, $37, $06, $07, $08, $09, $0A, $0B, $0C, $0D; $B000 unread
	.byte $0E, $0F, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $1A, $1B, $1C, $1D; $B010 unread
	.byte $1E, $1F, $20, $21, $22, $23, $24, $25, $00, $00, $8D, $8D, $91, $8D, $95, $8D; $B020 unread
	.byte $99, $8D, $9D, $8D, $EF, $9B, $0E, $9C, $33, $9C, $A9, $9C, $BE, $9C, $00, $00; $B030 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $B040 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $B050 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $B060 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00                  ; $B070 unread
	.byte $86, $90, $92, $91                                      ; $B078 read
	.byte $88, $93, $21, $95, $C0, $97, $4B, $9A, $00, $00        ; $B07C unread
	.byte $02, $00, $90, $90, $01, $E9, $90, $02, $48, $91, $E9, $30, $EA, $03, $D6, $70; $B086 read
	.byte $02, $12, $E2, $41, $C1, $C1, $C1, $41, $C1, $C1, $C1, $C1, $41, $C1, $31, $C1; $B096 read
	.byte $21                                                     ; $B0A6 read
	.byte $C1, $11, $C1, $01, $C1, $E3, $B1, $C1, $A1, $C1, $91, $40, $50, $40, $30, $43; $B0A7 unread
	.byte $43, $E4, $93, $E3, $B2, $B0, $B1, $41, $41, $31, $43, $92, $90, $91, $41, $21; $B0B7 unread
	.byte $11, $23, $00, $20, $00, $20, $40, $50, $40, $50, $40, $80, $40, $80, $40, $B0; $B0C7 unread
	.byte $40, $B0, $E2, $90, $40, $00, $E3, $90, $E2, $41, $01, $E3, $97, $FE, $FF, $90; $B0D7 unread
	.byte $90, $FD                                                ; $B0E7 unread
	.byte $EA, $03, $D6, $70, $02, $12, $E3, $40, $E2, $01, $E3, $40, $E2, $01, $E3, $41; $B0E9 read
	.byte $C1, $41, $71, $41, $41, $E4, $70, $E3, $40, $E4, $71, $C1, $71, $C1; $B0F9 read
	.byte $71, $C1, $E3, $41, $C1, $41, $C1, $41, $C1, $41, $C1, $E4, $71, $C1, $71, $C1; $B107 unread
	.byte $91, $C1, $E3, $01, $E4, $91, $41, $71, $B1, $E3, $41, $73, $E4, $B1, $71, $91; $B117 unread
	.byte $B0, $E3, $00, $41, $21, $E4, $71, $C1, $71, $C1, $41, $71, $01, $41, $41, $B1; $B127 unread
	.byte $41, $B1, $91, $41, $E3, $01, $E4, $41, $91, $91, $C1, $91, $FE, $FF, $E9, $90; $B137 unread
	.byte $FD                                                     ; $B147 unread
	.byte $EA, $03, $D6, $02, $E3, $41, $41, $41, $41, $71, $71, $71, $71, $41, $C1, $31; $B148 read
	.byte $C1, $21, $C1                                           ; $B158 read
	.byte $11, $C1, $41, $C1, $41, $C1, $41, $C1, $41, $C1, $41, $41, $01, $01, $41, $41; $B15B unread
	.byte $91, $C1, $41, $C1, $41, $C1, $71, $C1, $71, $C1, $41, $C1, $41, $C1, $71, $71; $B16B unread
	.byte $71, $71, $01, $C1, $01, $01, $41, $C1, $41, $41, $41, $C1, $41, $C1, $91, $C1; $B17B unread
	.byte $91, $91, $FE, $FF, $48, $91, $FD                       ; $B18B unread
	.byte $02, $00, $9C, $91, $01, $53, $92, $02, $EE, $92, $E9, $30, $EA, $01, $D5, $70; $B192 read
	.byte $02, $12, $E4, $91, $E3, $41, $01, $41, $E4, $91, $E3, $41, $01, $41; $B1A2 read
	.byte $21, $91, $51, $91, $41, $91, $01, $41, $01, $41, $91, $41, $E4, $91, $E3, $41; $B1B0 unread
	.byte $01, $11, $21, $53, $91, $51, $93, $E2, $21, $E3, $41, $E4, $81, $B1, $E3, $41; $B1C0 unread
	.byte $E4, $81, $B1, $E3, $41, $E4, $81, $41, $91, $E3, $01, $41, $E4, $91, $E3, $01; $B1D0 unread
	.byte $E4, $91, $41, $51, $91, $E3, $21, $E4, $51, $91, $E3, $21, $E4, $51, $91, $B1; $B1E0 unread
	.byte $81, $41, $B1, $81, $41, $B1, $81, $91, $C1, $E3, $01, $C1, $41, $C1, $41, $C1; $B1F0 unread
	.byte $01, $E4, $91, $E3, $01, $E4, $91, $E3, $41, $C1, $41, $41, $E4, $93, $E3, $11; $B200 unread
	.byte $41, $E4, $83, $E3, $11, $41, $E4, $61, $91, $E3, $13, $E4, $91, $E3, $11, $63; $B210 unread
	.byte $41, $E4, $81, $B1, $E3, $41, $21, $E4, $81, $B1, $E3, $21, $13, $E4, $B1, $97; $B220 unread
	.byte $91, $E3, $61, $21, $63, $93, $81, $61, $43, $E4, $81, $B3, $E3, $41, $21, $11; $B230 unread
	.byte $E4, $B1, $E3, $11, $23, $E4, $41, $81, $E3, $13, $E4, $B1, $9B, $91, $FE, $FF; $B240 unread
	.byte $9C, $91, $FD                                           ; $B250 unread
	.byte $EA, $01, $D5, $70, $02, $12, $E3, $91, $E2, $03, $E3, $93, $41, $93; $B253 read
	.byte $21, $41, $51, $E2, $21, $03, $E3, $91, $E2, $01, $C0, $E3, $40, $B0, $40, $90; $B261 unread
	.byte $40, $80, $40, $90, $40, $80, $40, $70, $40, $50, $40, $21, $21, $21, $21, $E2; $B271 unread
	.byte $21, $21, $21, $21, $E3, $B1, $83, $41, $B1, $81, $43, $91, $E2, $03, $93, $43; $B281 unread
	.byte $E3, $91, $E2, $21, $53, $93, $53, $21, $E3, $41, $83, $B3, $E2, $41, $23, $01; $B291 unread
	.byte $E3, $91, $E2, $01, $E3, $91, $B1, $81, $B1, $81, $9F, $91, $11, $41, $91, $81; $B2A1 unread
	.byte $11, $41, $81, $63, $11, $61, $67, $41, $83, $B3, $E2, $41, $23, $01, $E3, $91; $B2B1 unread
	.byte $E2, $01, $E3, $91, $B1, $81, $B1, $81, $91, $C1, $C1, $91, $91, $C1, $C1, $91; $B2C1 unread
	.byte $91, $11, $41, $91, $81, $11, $41, $81, $63, $11, $61, $67, $41, $E4, $81, $B1; $B2D1 unread
	.byte $E3, $41, $21, $E4, $81, $B1, $E3, $21, $FE, $FF, $53, $92, $FD; $B2E1 unread
	.byte $EA, $01, $D5, $02, $E3, $41, $C1, $C1, $41, $41, $C1, $41, $41; $B2EE read
	.byte $21, $C1, $21, $21, $41, $C1, $41, $41, $41, $C1, $41, $C1, $41, $C1, $C1, $41; $B2FB unread
	.byte $21, $C1, $21, $21, $21, $C1, $C1, $21, $41, $C1, $41, $C1, $41, $C1, $C1, $41; $B30B unread
	.byte $41, $C1, $91, $C1, $91, $C1, $91, $C1, $21, $C1, $51, $C1, $21, $C1, $51, $C1; $B31B unread
	.byte $41, $C1, $71, $C1, $41, $C1, $71, $C1, $41, $C1, $C1, $91, $41, $C1, $C1, $91; $B32B unread
	.byte $41, $C1, $41, $C1, $91, $C1, $91, $C1, $91, $C1, $91, $C1, $41, $C1, $41, $41; $B33B unread
	.byte $11, $C1, $11, $C1, $11, $C1, $11, $C1, $41, $C1, $41, $C1, $21, $C1, $21, $C1; $B34B unread
	.byte $01, $C1, $41, $C1, $41, $C1, $41, $C1, $21, $C1, $51, $C1, $41, $C1, $21, $C1; $B35B unread
	.byte $41, $C1, $41, $C1, $41, $C1, $71, $C1, $41, $C1, $21, $C1, $41, $C1, $11, $C1; $B36B unread
	.byte $41, $C1, $91, $C1, $91, $C1, $91, $91, $FE, $FF, $EE, $92, $FD, $02, $00, $92; $B37B unread
	.byte $93, $01, $43, $94, $02, $B0, $94, $E9, $30, $EA, $03, $D6, $70, $02, $12, $E4; $B38B unread
	.byte $01, $71, $E3, $01, $41, $71, $E2, $01, $E3, $71, $41, $01, $51, $91, $E2, $01; $B39B unread
	.byte $51, $01, $E3, $91, $51, $71, $51, $41, $21, $41, $51, $41, $21, $01, $21, $43; $B3AB unread
	.byte $21, $51, $21, $51, $41, $01, $E4, $71, $E3, $01, $41, $71, $E2, $01, $E3, $71; $B3BB unread
	.byte $00, $20, $41, $50, $70, $91, $E2, $01, $E3, $91, $71, $51, $B1, $71, $51, $21; $B3CB unread
	.byte $00, $40, $70, $40, $00, $40, $70, $40, $E4, $B0, $E3, $20, $70, $20, $E4, $B0; $B3DB unread
	.byte $E3, $20, $70, $20, $E4, $70, $B0, $E3, $20, $50, $70, $50, $20, $E4, $B0, $40; $B3EB unread
	.byte $70, $40, $70, $40, $70, $40, $E3, $00, $00, $40, $00, $40, $20, $40, $70, $40; $B3FB unread
	.byte $E4, $90, $E3, $00, $E4, $90, $E3, $00, $E4, $90, $E3, $00, $50, $00, $90, $70; $B40B unread
	.byte $70, $50, $70, $40, $50, $20, $E4, $70, $B0, $E3, $20, $70, $B0, $70, $20, $E4; $B41B unread
	.byte $B0, $70, $B0, $E3, $20, $70, $B0, $70, $20, $E4, $B0, $E3, $01, $01, $03, $C3; $B42B unread
	.byte $C3, $C3, $C3, $FE, $FF, $92, $93, $FD, $EA, $03, $D6, $70, $02, $12, $E3, $01; $B43B unread
	.byte $21, $43, $E2, $03, $E3, $B3, $91, $55, $21, $41, $53, $B3, $93, $81, $95, $41; $B44B unread
	.byte $51, $73, $51, $25, $03, $E4, $B1, $E3, $01, $07, $41, $E2, $01, $E3, $91, $51; $B45B unread
	.byte $91, $53, $91, $E2, $21, $E3, $B1, $51, $21, $41, $03, $41, $E4, $71, $B1, $E3; $B46B unread
	.byte $21, $51, $71, $B1, $E2, $21, $51, $E4, $41, $71, $B1, $E3, $01, $41, $71, $B1; $B47B unread
	.byte $E2, $01, $E4, $91, $E3, $01, $41, $51, $91, $E2, $01, $41, $51, $21, $E3, $71; $B48B unread
	.byte $E2, $71, $E3, $71, $E2, $51, $21, $E3, $B1, $71, $E2, $07, $C3, $C3, $C3, $C3; $B49B unread
	.byte $FE, $FF, $43, $94, $FD, $EA, $03, $D6, $02, $E3, $01, $00, $00, $41, $01, $41; $B4AB unread
	.byte $01, $41, $71, $51, $50, $50, $51, $51, $51, $C1, $51, $C1, $21, $41, $51, $71; $B4BB unread
	.byte $41, $C1, $41, $C1, $01, $C1, $01, $C1, $21, $C1, $21, $21, $41, $C1, $01, $C1; $B4CB unread
	.byte $41, $C1, $01, $C1, $01, $41, $21, $51, $41, $C1, $21, $C1, $71, $C1, $21, $C1; $B4DB unread
	.byte $01, $C1, $01, $C1, $21, $C1, $71, $C1, $21, $21, $21, $21, $41, $C1, $41, $C1; $B4EB unread
	.byte $01, $C1, $41, $C1, $51, $C1, $51, $C1, $51, $C1, $21, $C1, $21, $21, $71, $C1; $B4FB unread
	.byte $21, $21, $71, $71, $01, $01, $01, $01, $51, $01, $51, $91, $71, $20, $20, $71; $B50B unread
	.byte $21, $FE, $FF, $B0, $94, $FD, $02, $00, $2B, $95, $01, $07, $96, $02, $F6, $96; $B51B unread
	.byte $E9, $30, $EA, $04, $D5, $70, $02, $12, $E3, $01, $E4, $71, $91, $71, $B1, $71; $B52B unread
	.byte $E3, $01, $E4, $71, $E3, $21, $E4, $91, $A1, $91, $B1, $91, $E3, $01, $E4, $91; $B53B unread
	.byte $E3, $51, $E4, $91, $E3, $01, $E4, $91, $E3, $21, $E4, $91, $E3, $41, $E4, $91; $B54B unread
	.byte $E3, $51, $41, $21, $01, $E4, $B1, $E3, $21, $01, $E4, $B1, $91, $B1, $E3, $01; $B55B unread
	.byte $41, $E4, $91, $B1, $E3, $01, $41, $E4, $B1, $E3, $01, $41, $71, $E4, $B1, $E3; $B56B unread
	.byte $01, $41, $71, $01, $01, $E2, $03, $E3, $01, $01, $B3, $01, $91, $01, $71, $01; $B57B unread
	.byte $51, $01, $41, $21, $E4, $71, $B1, $E3, $01, $21, $41, $53, $41, $51, $51, $71; $B58B unread
	.byte $71, $91, $91, $B1, $21, $41, $41, $51, $51, $71, $71, $91, $01, $11, $21, $31; $B59B unread
	.byte $41, $51, $61, $71, $91, $71, $41, $01, $91, $71, $41, $01, $51, $73, $91, $21; $B5AB unread
	.byte $43, $51, $E4, $71, $91, $B1, $E3, $01, $21, $41, $51, $71, $0F, $21, $E4, $71; $B5BB unread
	.byte $B1, $E3, $01, $21, $41, $53, $41, $51, $51, $71, $71, $91, $91, $B1, $21, $41; $B5CB unread
	.byte $41, $51, $51, $71, $71, $91, $01, $11, $21, $31, $41, $51, $61, $71, $91, $71; $B5DB unread
	.byte $41, $01, $91, $71, $41, $01, $51, $73, $91, $21, $43, $51, $E4, $71, $91, $B1; $B5EB unread
	.byte $E3, $01, $21, $41, $51, $71, $0F, $FE, $FF, $2B, $95, $FD, $EA, $04, $D5, $70; $B5FB unread
	.byte $02, $12, $E3, $01, $E4, $41, $E3, $21, $E4, $41, $E3, $41, $E4, $41, $E3, $51; $B60B unread
	.byte $E4, $41, $51, $C1, $41, $71, $41, $C1, $41, $C1, $E3, $21, $E4, $B1, $71, $41; $B61B unread
	.byte $91, $41, $B1, $41, $E3, $01, $C1, $E4, $71, $C1, $71, $C1, $71, $C1, $E3, $45; $B62B unread
	.byte $91, $E2, $05, $E3, $91, $41, $C1, $71, $C1, $B1, $C1, $71, $C1, $E4, $41, $41; $B63B unread
	.byte $E3, $41, $E4, $41, $41, $41, $E3, $41, $E4, $41, $E3, $01, $C1, $41, $C1, $51; $B64B unread
	.byte $C1, $71, $C1, $E4, $71, $C1, $71, $C1, $71, $C1, $E3, $21, $41, $21, $21, $41; $B65B unread
	.byte $41, $51, $51, $71, $21, $41, $01, $21, $21, $41, $41, $51, $01, $C1, $21, $C1; $B66B unread
	.byte $41, $C1, $C1, $C1, $E4, $91, $E3, $41, $01, $41, $E4, $91, $E3, $41, $01, $41; $B67B unread
	.byte $21, $41, $51, $71, $E4, $B1, $E3, $01, $21, $41, $21, $C1, $E4, $71, $C1, $E3; $B68B unread
	.byte $21, $C1, $21, $41, $E4, $01, $41, $71, $E3, $01, $41, $71, $E2, $01, $E3, $71; $B69B unread
	.byte $21, $E4, $71, $B1, $E3, $01, $21, $41, $53, $41, $51, $51, $71, $71, $91, $91; $B6AB unread
	.byte $B1, $21, $41, $41, $51, $51, $71, $71, $91, $01, $11, $21, $31, $41, $51, $61; $B6BB unread
	.byte $71, $91, $41, $03, $E4, $91, $E3, $01, $41, $71, $51, $41, $21, $41, $E4, $71; $B6CB unread
	.byte $91, $E3, $41, $21, $E4, $71, $51, $41, $21, $71, $51, $41, $21, $E3, $03, $E4; $B6DB unread
	.byte $41, $71, $E3, $05, $E4, $71, $FE, $FF, $07, $96, $FD, $EA, $04, $D5, $02, $E3; $B6EB unread
	.byte $01, $C1, $41, $C1, $41, $C1, $21, $C1, $21, $C1, $41, $C1, $41, $C1, $41, $C1; $B6FB unread
	.byte $21, $C1, $41, $C1, $41, $C1, $41, $C1, $01, $C1, $01, $01, $01, $C1, $01, $01; $B70B unread
	.byte $41, $C1, $91, $C1, $41, $C1, $91, $C1, $41, $C1, $71, $71, $41, $C1, $C1, $41; $B71B unread
	.byte $41, $C1, $41, $C1, $41, $C1, $41, $C1, $01, $C1, $41, $C1, $51, $C1, $71, $C1; $B72B unread
	.byte $71, $C1, $71, $C1, $71, $C1, $71, $C1, $41, $C1, $41, $C1, $41, $C1, $C1, $41; $B73B unread
	.byte $21, $C1, $21, $C1, $41, $C1, $41, $C1, $01, $C1, $21, $C1, $41, $C1, $01, $01; $B74B unread
	.byte $41, $C1, $41, $C1, $41, $C1, $41, $C1, $21, $C1, $21, $C1, $41, $C1, $71, $C1; $B75B unread
	.byte $21, $C1, $71, $C1, $21, $C1, $21, $C1, $01, $C1, $41, $C1, $71, $C1, $41, $C1; $B76B unread
	.byte $21, $C1, $21, $C1, $21, $C1, $21, $C1, $41, $C1, $21, $C1, $41, $C1, $51, $C1; $B77B unread
	.byte $21, $C1, $41, $C1, $21, $C1, $41, $C1, $01, $C1, $21, $C1, $41, $C1, $21, $C1; $B78B unread
	.byte $41, $C1, $41, $C1, $41, $C1, $41, $41, $51, $41, $21, $41, $71, $C1, $41, $C1; $B79B unread
	.byte $71, $51, $41, $21, $71, $51, $41, $21, $01, $C1, $01, $C1, $01, $01, $C1, $01; $B7AB unread
	.byte $FE, $FF, $F6, $96, $FD, $02, $00, $CA, $97, $01, $BF, $98, $02, $A9, $99, $E9; $B7BB unread
	.byte $30, $EA, $04, $D5, $70, $02, $12, $E4, $41, $71, $21, $51, $41, $C1, $41, $C1; $B7CB unread
	.byte $E3, $21, $C1, $01, $C1, $E4, $71, $71, $E3, $21, $21, $21, $20, $40, $51, $40; $B7DB unread
	.byte $20, $E4, $B1, $B0, $E3, $00, $21, $C1, $E4, $70, $70, $70, $70, $E3, $40, $40; $B7EB unread
	.byte $40, $40, $20, $20, $20, $20, $01, $C1, $E2, $01, $E3, $B1, $91, $C1, $71, $51; $B7FB unread
	.byte $41, $C1, $91, $71, $51, $C1, $41, $C1, $41, $C1, $51, $20, $50, $41, $C1, $41; $B80B unread
	.byte $00, $40, $21, $C1, $E4, $71, $91, $B1, $71, $E3, $07, $20, $40, $20, $40, $51; $B81B unread
	.byte $51, $E4, $B0, $E3, $00, $E4, $B0, $E3, $00, $21, $21, $E4, $70, $E3, $70, $E4; $B82B unread
	.byte $70, $E3, $70, $40, $E2, $40, $E3, $40, $E2, $00, $E3, $20, $20, $20, $10, $01; $B83B unread
	.byte $C1, $E2, $01, $E3, $B1, $90, $70, $91, $71, $51, $40, $50, $71, $90, $50, $40; $B84B unread
	.byte $20, $51, $C1, $40, $00, $E4, $B0, $E3, $00, $41, $C1, $51, $C0, $50, $41, $C0; $B85B unread
	.byte $40, $21, $C0, $20, $E4, $B1, $C1, $71, $91, $B1, $71, $E3, $07, $E4, $70, $E3; $B86B unread
	.byte $70, $E4, $70, $E3, $70, $40, $E2, $40, $E3, $40, $E2, $00, $E3, $20, $20, $20; $B87B unread
	.byte $10, $01, $C1, $E2, $01, $E3, $B1, $90, $70, $91, $71, $51, $40, $50, $71, $90; $B88B unread
	.byte $50, $40, $20, $51, $C1, $40, $00, $E4, $B0, $E3, $00, $41, $C1, $51, $C0, $50; $B89B unread
	.byte $41, $C0, $40, $21, $C0, $20, $E4, $B1, $C1, $71, $91, $B1, $71, $E3, $07, $FE; $B8AB unread
	.byte $FF, $CA, $97, $FD, $EA, $04, $D5, $70, $02, $12, $E3, $70, $00, $20, $40, $51; $B8BB unread
	.byte $C1, $90, $C0, $80, $C0, $70, $C0, $60, $C0, $50, $E4, $B0, $E3, $00, $20, $41; $B8CB unread
	.byte $C1, $20, $40, $00, $20, $50, $70, $40, $50, $50, $80, $50, $80, $50, $90, $50; $B8DB unread
	.byte $90, $20, $40, $20, $40, $50, $70, $50, $70, $0B, $E4, $01, $21, $E3, $40, $40; $B8EB unread
	.byte $40, $00, $51, $40, $50, $20, $20, $20, $E4, $B0, $E3, $41, $20, $40, $00, $E4; $B8FB unread
	.byte $91, $E3, $00, $50, $21, $50, $80, $41, $80, $90, $C0, $90, $C0, $50, $50, $50; $B90B unread
	.byte $C0, $71, $50, $70, $40, $40, $40, $00, $51, $40, $50, $20, $20, $20, $E4, $B0; $B91B unread
	.byte $E3, $41, $20, $00, $07, $E4, $71, $71, $E3, $21, $51, $E4, $71, $71, $E3, $51; $B92B unread
	.byte $21, $0B, $00, $20, $40, $50, $70, $70, $70, $40, $91, $70, $90, $20, $20, $20; $B93B unread
	.byte $E4, $B0, $E3, $71, $50, $70, $E4, $91, $E3, $01, $51, $91, $41, $C1, $C1, $41; $B94B unread
	.byte $20, $50, $91, $41, $C1, $20, $50, $71, $21, $E4, $71, $E3, $20, $20, $20, $E4; $B95B unread
	.byte $B0, $E3, $41, $21, $07, $0B, $00, $20, $40, $50, $70, $70, $70, $40, $91, $70; $B96B unread
	.byte $90, $20, $20, $20, $E4, $B0, $E3, $71, $50, $70, $E4, $91, $E3, $01, $51, $91; $B97B unread
	.byte $41, $C1, $C1, $41, $20, $50, $91, $41, $C1, $20, $50, $71, $21, $E4, $71, $E3; $B98B unread
	.byte $20, $20, $20, $E4, $B0, $E3, $41, $21, $07, $FE, $FF, $BF, $98, $FD, $EA, $04; $B99B unread
	.byte $D5, $02, $E3, $71, $C1, $41, $C1, $51, $C1, $51, $C1, $21, $C1, $41, $C1, $41; $B9AB unread
	.byte $C1, $21, $C1, $51, $C1, $51, $51, $51, $C1, $51, $51, $01, $C1, $01, $C1, $01; $B9BB unread
	.byte $C1, $C1, $01, $41, $C1, $21, $C1, $21, $C1, $41, $C1, $51, $51, $21, $21, $41; $B9CB unread
	.byte $41, $41, $41, $21, $21, $21, $21, $41, $C1, $21, $C1, $21, $C1, $41, $C1, $01; $B9DB unread
	.byte $C1, $01, $01, $71, $71, $21, $C1, $71, $71, $21, $C1, $01, $C1, $41, $C1, $01; $B9EB unread
	.byte $C1, $01, $C1, $41, $C1, $41, $C1, $21, $C1, $21, $C1, $51, $C1, $51, $C1, $41; $B9FB unread
	.byte $C1, $41, $C1, $21, $C1, $41, $C1, $21, $C1, $21, $21, $71, $C1, $71, $C1, $01; $BA0B unread
	.byte $C1, $01, $C1, $01, $C1, $41, $C1, $01, $C1, $01, $C1, $41, $C1, $41, $C1, $21; $BA1B unread
	.byte $C1, $21, $C1, $51, $C1, $51, $C1, $41, $C1, $41, $C1, $21, $C1, $41, $C1, $21; $BA2B unread
	.byte $C1, $21, $21, $71, $C1, $71, $C1, $01, $C1, $01, $C1, $FE, $FF, $A9, $99, $FD; $BA3B unread
	.byte $02, $00, $55, $9A, $01, $0C, $9B, $02, $95, $9B, $E9, $30, $EA, $04, $D6, $70; $BA4B unread
	.byte $02, $12, $E4, $70, $50, $40, $20, $70, $50, $40, $20, $70, $50, $40, $20, $70; $BA5B unread
	.byte $50, $40, $20, $50, $40, $20, $00, $50, $40, $20, $00, $50, $40, $20, $00, $50; $BA6B unread
	.byte $40, $20, $00, $20, $30, $40, $50, $60, $70, $80, $90, $A0, $B0, $E3, $00, $20; $BA7B unread
	.byte $40, $50, $40, $30, $E4, $71, $90, $70, $71, $90, $70, $51, $70, $50, $51, $70; $BA8B unread
	.byte $50, $40, $40, $E5, $70, $70, $E4, $40, $40, $E5, $70, $70, $E4, $40, $40, $E5; $BA9B unread
	.byte $70, $70, $E4, $40, $40, $70, $70, $90, $E3, $00, $20, $30, $40, $50, $70, $80; $BAAB unread
	.byte $E4, $90, $E3, $00, $20, $30, $40, $50, $70, $80, $90, $40, $00, $E4, $B0, $90; $BABB unread
	.byte $40, $00, $E5, $B0, $E4, $92, $90, $E3, $01, $E4, $91, $E3, $20, $40, $51, $50; $BACB unread
	.byte $70, $91, $90, $E2, $20, $51, $E4, $90, $E3, $20, $51, $E4, $40, $70, $B0, $70; $BADB unread
	.byte $B0, $E3, $40, $E4, $B0, $E3, $40, $70, $40, $70, $B0, $70, $B0, $E2, $41, $E3; $BAEB unread
	.byte $91, $90, $90, $91, $90, $90, $41, $40, $40, $41, $40, $40, $FE, $FF, $55, $9A; $BAFB unread
	.byte $FD, $EA, $04, $D6, $70, $02, $12, $E2, $02, $E3, $70, $41, $C1, $71, $C1, $71; $BB0B unread
	.byte $C1, $52, $40, $21, $C1, $91, $C1, $91, $91, $E4, $20, $30, $40, $50, $60, $70; $BB1B unread
	.byte $80, $90, $A0, $B0, $E3, $00, $20, $40, $50, $40, $30, $E4, $71, $90, $70, $71; $BB2B unread
	.byte $90, $70, $51, $70, $50, $51, $70, $50, $E3, $01, $71, $41, $E2, $01, $E3, $71; $BB3B unread
	.byte $41, $E2, $01, $E3, $41, $E4, $90, $E3, $00, $20, $30, $40, $50, $70, $80, $E4; $BB4B unread
	.byte $90, $E3, $00, $20, $30, $40, $50, $70, $80, $92, $40, $02, $E4, $B0, $92, $90; $BB5B unread
	.byte $E3, $01, $E4, $91, $91, $E3, $21, $51, $91, $E2, $21, $21, $21, $21, $42, $40; $BB6B unread
	.byte $71, $41, $E3, $B1, $71, $41, $C1, $01, $00, $00, $41, $40, $40, $E4, $91, $90; $BB7B unread
	.byte $90, $E3, $01, $00, $00, $FE, $FF, $0C, $9B, $FD, $EA, $04, $D6, $02, $E3, $72; $BB8B unread
	.byte $70, $71, $71, $72, $70, $71, $C1, $51, $C1, $21, $C1, $51, $C1, $71, $21, $71; $BB9B unread
	.byte $C1, $21, $C1, $41, $C1, $51, $C1, $41, $C1, $41, $C1, $21, $C1, $21, $C1, $01; $BBAB unread
	.byte $C1, $41, $C1, $01, $C1, $41, $C1, $42, $40, $21, $C1, $41, $C1, $41, $C1, $41; $BBBB unread
	.byte $C1, $41, $C1, $41, $41, $C1, $41, $21, $C1, $21, $21, $21, $C1, $21, $C1, $41; $BBCB unread
	.byte $C1, $C1, $41, $41, $C1, $C1, $41, $91, $C1, $C1, $91, $91, $C1, $C1, $91, $FE; $BBDB unread
	.byte $FF, $95, $9B, $FD, $00, $04, $F3, $9B, $01, $70, $88, $B0, $64, $B0, $15, $B0; $BBEB unread
	.byte $59, $B0, $11, $FB, $B0, $50, $FE, $04, $FB, $B0, $15, $FE, $03, $FB, $B0, $64; $BBFB unread
	.byte $FE, $04, $FF, $00, $05, $12, $9C, $01, $FB, $EE, $EF, $FE, $02, $01, $EF, $F8; $BC0B unread
	.byte $EF, $EC, $EB, $00, $00, $EB, $EB, $EB, $02, $DB, $CD, $BC, $AB, $9B, $BB, $7B; $BC1B unread
	.byte $6B, $03, $5B, $4B, $3C, $2C, $1B, $FF, $01, $04, $3A, $9C, $05, $6A, $9C, $01; $BC2B unread
	.byte $70, $A2, $FB, $F3, $BA, $83, $97, $53, $37, $23, $17, $FE, $18, $FB, $B3, $8A; $BC3B unread
	.byte $33, $37, $23, $27, $13, $27, $FE, $03, $FB, $73, $8A, $33, $37, $23, $27, $13; $BC4B unread
	.byte $27, $FE, $03, $FB, $43, $8A, $33, $37, $23, $27, $13, $27, $FE, $03, $FF, $02; $BC5B unread
	.byte $FB, $6E, $5E, $FE, $03, $02, $FB, $EA, $EF, $FE, $02, $0A, $EE, $01, $EF, $02; $BC6B unread
	.byte $FB, $EA, $EF, $FE, $04, $0A, $ED, $01, $EF, $0A, $ED, $ED, $03, $FB, $E9, $EF; $BC7B unread
	.byte $FE, $04, $0A, $ED, $01, $EF, $03, $EA, $EF, $0A, $ED, $01, $EF, $07, $EC, $EB; $BC8B unread
	.byte $DB, $CB, $BB, $AB, $9B, $8B, $7B, $6B, $5C, $4B, $3B, $2C, $1C, $FF, $00, $04; $BC9B unread
	.byte $AD, $9C, $03, $33, $83, $64, $33, $B1, $7D, $70, $7F, $50, $5F, $40, $5F, $30; $BCAB unread
	.byte $5F, $00, $FF, $00, $04, $C2, $9C, $0F, $10, $AA, $F0, $EF, $FF, $00, $00, $00; $BCBB unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BCCB unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BCDB unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BCEB unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BCFB unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BD0B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BD1B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BD2B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BD3B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BD4B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BD5B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BD6B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BD7B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BD8B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BD9B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BDAB unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BDBB unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BDCB unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BDDB unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BDEB unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BDFB unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BE0B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BE1B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BE2B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BE3B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BE4B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BE5B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BE6B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BE7B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BE8B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BE9B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BEAB unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BEBB unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BECB unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BEDB unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BEEB unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BEFB unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BF0B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BF1B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BF2B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BF3B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BF4B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BF5B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BF6B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BF7B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BF8B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BF9B unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BFAB unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BFBB unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BFCB unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BFDB unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $BFEB unread
	.byte $00, $00, $00, $00, $00                                 ; $BFFB unread

; ROM chunk $04  file offset $04010-$0500F  mapped at $C000-$CFFF
; fixed bank (4K slot $C000 is never switched)
; coverage: 2350 code bytes (1654 seen executing), 52 data bytes read, 0 gfx, 1692 never touched


sub_C000:
	sei                         ; $C000
	jsr sub_F7AA                ; $C001
	jsr sub_FD03                ; $C004
	ldy $44                     ; $C007
	lda $8000,y                 ; $C009
	sta $45                     ; $C00C
	sta $41                     ; $C00E
	jsr sub_C05C                ; $C010
	jsr sub_C084                ; $C013
	jsr sub_C09C                ; $C016
	jsr sub_FD03                ; $C019
	lda $44                     ; $C01C
	asl a                       ; $C01E
	tay                         ; $C01F
	lda #$C0                    ; $C020
	pha                         ; $C022
	lda #$36                    ; $C023
	pha                         ; $C025
	lda $8003,y                 ; $C026
	sta $16                     ; $C029
	lda $8004,y                 ; $C02B
	sta $17                     ; $C02E
	jsr sub_FD08                ; $C030
	jmp ($0016)                 ; $C033
	.byte $EA                                                     ; $C036 unread
	jsr sub_F91F                ; $C037
	jsr sub_FD03                ; $C03A
	lda $44                     ; $C03D
	asl a                       ; $C03F
	tay                         ; $C040
	lda #$C0                    ; $C041
	pha                         ; $C043
	lda #$57                    ; $C044
	pha                         ; $C046
	lda $8009,y                 ; $C047
	sta $16                     ; $C04A
	lda $800A,y                 ; $C04C
	sta $17                     ; $C04F
	jsr sub_FD08                ; $C051
	jmp ($0016)                 ; $C054
	.byte $EA                                                     ; $C057 unread
	jsr sub_F982                ; $C058
	rts                         ; $C05B

sub_C05C:
	lda $44                     ; $C05C
	asl a                       ; $C05E
	tay                         ; $C05F
	lda $801C,y                 ; $C060
	pha                         ; $C063
	lda $801B,y                 ; $C064
	pha                         ; $C067
	jsr sub_FD08                ; $C068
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
	jmp loc_F9F1                ; $C081

sub_C084:
	jsr sub_FD03                ; $C084
	lda $44                     ; $C087
	asl a                       ; $C089
	tay                         ; $C08A
	lda $800F,y                 ; $C08B
	sta $16                     ; $C08E
	lda $8010,y                 ; $C090
	sta $17                     ; $C093
	jsr sub_FD08                ; $C095
	jsr sub_FA38                ; $C098
	rts                         ; $C09B

sub_C09C:
	jsr sub_FD03                ; $C09C
	lda $44                     ; $C09F
	asl a                       ; $C0A1
	tay                         ; $C0A2
	lda $8015,y                 ; $C0A3
	sta $16                     ; $C0A6
	lda $8016,y                 ; $C0A8
	sta $17                     ; $C0AB
	jsr sub_FD08                ; $C0AD
	jsr sub_FA38                ; $C0B0
	rts                         ; $C0B3
loc_C0B4:
	jsr sub_E1EF                ; $C0B4
loc_C0B7:
	jsr sub_E1F3                ; $C0B7
	jsr sub_C5D5                ; $C0BA
	jsr sub_C6D3                ; $C0BD
	jsr sub_C721                ; $C0C0
	lda #$04                    ; $C0C3
	sta $0380                   ; $C0C5
	jsr sub_F91F                ; $C0C8
	jsr sub_C54A                ; $C0CB
	lda #$00                    ; $C0CE
	sta $31                     ; $C0D0
	lda $0998                   ; $C0D2
	and #$7F                    ; $C0D5
	sta $0998                   ; $C0D7
loc_C0DA:
	jsr sub_C586                ; $C0DA
	jsr sub_C74D                ; $C0DD
	lda $098E                   ; $C0E0
	beq loc_C0E8                ; $C0E3
	jsr sub_F8B5                ; $C0E5
loc_C0E8:
	jsr sub_C55D                ; $C0E8
	jsr sub_C2E8                ; $C0EB
	lda #$00                    ; $C0EE
	sta $55                     ; $C0F0
	sta $01C0                   ; $C0F2
	jsr sub_F7C0                ; $C0F5
	jsr sub_C578                ; $C0F8
	jsr sub_D26B                ; $C0FB
	jsr sub_F897                ; $C0FE
	jsr sub_C747                ; $C101
	jsr sub_D667                ; $C104
	jsr sub_C749                ; $C107
	jsr sub_C748                ; $C10A
	jsr sub_E04D                ; $C10D
	jsr sub_C673                ; $C110
	jsr sub_C58C                ; $C113
	jsr sub_DC22                ; $C116
	lda $0998                   ; $C119
	ora #$80                    ; $C11C
	sta $0998                   ; $C11E
	lda $31                     ; $C121
	bne loc_C128                ; $C123
	jmp loc_C0DA                ; $C125
loc_C128:
	lda #$00                    ; $C128  ; (not seen executing)
	sta $09A1                   ; $C12A  ; (not seen executing)
	sta $09A0                   ; $C12D  ; (not seen executing)
	sta $31                     ; $C130  ; (not seen executing)
	jsr sub_D707                ; $C132  ; (not seen executing)
	lda #$FE                    ; $C135  ; (not seen executing)
	sta $18CD                   ; $C137  ; (not seen executing)
	jsr sub_E5D6                ; $C13A  ; (not seen executing)
	jsr sub_F982                ; $C13D  ; (not seen executing)
	lda #$00                    ; $C140  ; (not seen executing)
	sta $60                     ; $C142  ; (not seen executing)
	sta $62                     ; $C144  ; (not seen executing)
	lda $09A4                   ; $C146  ; (not seen executing)
	beq loc_C152                ; $C149  ; (not seen executing)
	lda #$02                    ; $C14B  ; (not seen executing)
	sta $44                     ; $C14D  ; (not seen executing)
	jsr sub_C000                ; $C14F  ; (not seen executing)
loc_C152:
	lda #$01                    ; $C152  ; (not seen executing)
	sta $44                     ; $C154  ; (not seen executing)
	jsr sub_C000                ; $C156  ; (not seen executing)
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
	sta $2000                   ; $C173  ; (not seen executing)
	ldx #$FF                    ; $C176  ; (not seen executing)
	txs                         ; $C178  ; (not seen executing)
	jmp loc_E575                ; $C179  ; (not seen executing)

sub_C17C:
	lda $33                     ; $C17C
	jmp loc_FD0D                ; $C17E

sub_C181:
	jsr sub_C17C                ; $C181
	lda $09                     ; $C184
	pha                         ; $C186
	lda $08                     ; $C187
	pha                         ; $C189
	jmp loc_C06B                ; $C18A

sub_C18D:
	jsr sub_C17C                ; $C18D
	lda $06                     ; $C190
	sta $16                     ; $C192
	lda $07                     ; $C194
	sta $17                     ; $C196
	jsr sub_FA38                ; $C198
	rts                         ; $C19B

sub_C19C:
	jsr sub_C17C                ; $C19C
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
	sta $0991                   ; $C25C
	jsr loc_F9F1                ; $C25F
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
	lda $60                     ; $C2CE
	sta $0400                   ; $C2D0
	lda $61                     ; $C2D3
	sta $0401                   ; $C2D5
	lda $62                     ; $C2D8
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
	lda $60                     ; $C366  ; (not seen executing)
	clc                         ; $C368  ; (not seen executing)
	adc $0424                   ; $C369  ; (not seen executing)
	sta $60                     ; $C36C  ; (not seen executing)
	lda $61                     ; $C36E  ; (not seen executing)
	adc #$00                    ; $C370  ; (not seen executing)
	sta $61                     ; $C372  ; (not seen executing)
	lda $60                     ; $C374  ; (not seen executing)
	and #$F8                    ; $C376  ; (not seen executing)
	sta $041A                   ; $C378  ; (not seen executing)
	rts                         ; $C37B  ; (not seen executing)

sub_C37C:
	lda $60                     ; $C37C  ; (not seen executing)
	sec                         ; $C37E  ; (not seen executing)
	sbc $0424                   ; $C37F  ; (not seen executing)
	sta $60                     ; $C382  ; (not seen executing)
	lda $61                     ; $C384  ; (not seen executing)
	sbc #$00                    ; $C386  ; (not seen executing)
	sta $61                     ; $C388  ; (not seen executing)
	lda $60                     ; $C38A  ; (not seen executing)
	and #$F8                    ; $C38C  ; (not seen executing)
	sta $041A                   ; $C38E  ; (not seen executing)
	rts                         ; $C391  ; (not seen executing)

sub_C392:
	lda $62                     ; $C392  ; (not seen executing)
	clc                         ; $C394  ; (not seen executing)
	adc $0424                   ; $C395  ; (not seen executing)
	sta $62                     ; $C398  ; (not seen executing)
	lda $63                     ; $C39A  ; (not seen executing)
	adc #$00                    ; $C39C  ; (not seen executing)
	sta $63                     ; $C39E  ; (not seen executing)
	lda $62                     ; $C3A0  ; (not seen executing)
	and #$F8                    ; $C3A2  ; (not seen executing)
	sta $041B                   ; $C3A4  ; (not seen executing)
	rts                         ; $C3A7  ; (not seen executing)

sub_C3A8:
	lda $62                     ; $C3A8
	sec                         ; $C3AA
	sbc $0424                   ; $C3AB
	sta $62                     ; $C3AE
	lda $63                     ; $C3B0
	sbc #$00                    ; $C3B2
	sta $63                     ; $C3B4
	lda $62                     ; $C3B6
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
	lda $60                     ; $C3D1  ; (not seen executing)
	clc                         ; $C3D3  ; (not seen executing)
	adc #$F8                    ; $C3D4  ; (not seen executing)
	sta $0400                   ; $C3D6  ; (not seen executing)
	lda $61                     ; $C3D9  ; (not seen executing)
	adc #$00                    ; $C3DB  ; (not seen executing)
	sta $0401                   ; $C3DD  ; (not seen executing)
	jmp loc_C3ED                ; $C3E0  ; (not seen executing)

sub_C3E3:
	lda $60                     ; $C3E3  ; (not seen executing)
	sta $0400                   ; $C3E5  ; (not seen executing)
	lda $61                     ; $C3E8  ; (not seen executing)
	sta $0401                   ; $C3EA  ; (not seen executing)
loc_C3ED:
	lda $62                     ; $C3ED  ; (not seen executing)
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
	sta $404A                   ; $C47E
	lda #$04                    ; $C481
	sta $404B                   ; $C483
	lda $0427                   ; $C486
	sta $404C                   ; $C489
	lda $0428                   ; $C48C
	sta $404D                   ; $C48F
	lda #$3F                    ; $C492
	sta $404E                   ; $C494
	lda #$00                    ; $C497
	sta $404F                   ; $C499
	lda #$C0                    ; $C49C
	sta $4048                   ; $C49E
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
	lda $62                     ; $C4B7  ; (not seen executing)
	clc                         ; $C4B9  ; (not seen executing)
	adc #$F0                    ; $C4BA  ; (not seen executing)
	sta $0402                   ; $C4BC  ; (not seen executing)
	lda $63                     ; $C4BF  ; (not seen executing)
	adc #$00                    ; $C4C1  ; (not seen executing)
	sta $0403                   ; $C4C3  ; (not seen executing)
	jmp loc_C4D3                ; $C4C6  ; (not seen executing)

sub_C4C9:
	lda $62                     ; $C4C9
	sta $0402                   ; $C4CB
	lda $63                     ; $C4CE
	sta $0403                   ; $C4D0
loc_C4D3:
	lda $60                     ; $C4D3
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
	jmp loc_FD0D                ; $C547

sub_C54A:
	jsr sub_C551                ; $C54A
	jsr sub_C6C9                ; $C54D
	rts                         ; $C550

sub_C551:
	ldy #$40                    ; $C551
loc_C553:
	lda $0300,y                 ; $C553
	sta $0340,y                 ; $C556
	dey                         ; $C559
	bne loc_C553                ; $C55A
loc_C55C:
	rts                         ; $C55C

sub_C55D:
	ldx $099E                   ; $C55D
	lda $49,x                   ; $C560
	and #$10                    ; $C562
	beq loc_C55C                ; $C564
	lda $32                     ; $C566  ; (not seen executing)
	eor #$01                    ; $C568  ; (not seen executing)
	sta $32                     ; $C56A  ; (not seen executing)
	lda $32                     ; $C56C  ; (not seen executing)
	beq loc_C571                ; $C56E  ; (not seen executing)
	rts                         ; $C570  ; (not seen executing)
loc_C571:
	lda $09A5                   ; $C571  ; (not seen executing)
	sta $0424                   ; $C574  ; (not seen executing)
	rts                         ; $C577  ; (not seen executing)

sub_C578:
	lda $32                     ; $C578
	beq loc_C585                ; $C57A
	lda #$00                    ; $C57C  ; (not seen executing)
	sta $0424                   ; $C57E  ; (not seen executing)
	jsr sub_C5EB                ; $C581  ; (not seen executing)
	rts                         ; $C584  ; (not seen executing)
loc_C585:
	rts                         ; $C585

sub_C586:
	lda $0998                   ; $C586
	bmi sub_C586                ; $C589
	rts                         ; $C58B

sub_C58C:
	lda $099C                   ; $C58C
	bne loc_C592                ; $C58F
	rts                         ; $C591
loc_C592:
	lda $099C                   ; $C592  ; (not seen executing)
	sec                         ; $C595  ; (not seen executing)
	sbc #$01                    ; $C596  ; (not seen executing)
	asl a                       ; $C598  ; (not seen executing)
	tay                         ; $C599  ; (not seen executing)
	lda dat_C5A7,y              ; $C59A  ; (not seen executing)
	sta $27                     ; $C59D  ; (not seen executing)
	lda dat_C5A8,y              ; $C59F  ; (not seen executing)
	sta $28                     ; $C5A2  ; (not seen executing)
	jmp ($0027)                 ; $C5A4  ; (not seen executing)
dat_C5A7:
	.byte $AD                                                     ; $C5A7 unread
dat_C5A8:
	.byte $C5, $BD, $C5, $C9, $C5, $AD, $12, $03, $8D, $52, $03, $AD, $16, $03, $8D, $56; $C5A8 unread
	.byte $03, $CE, $9C, $09, $60, $A9, $30, $8D, $52, $03, $8D, $56, $03, $CE, $9C, $09; $C5B8 unread
	.byte $60, $A9, $16, $8D, $52, $03, $8D, $56, $03, $CE, $9C, $09, $60; $C5C8 unread

sub_C5D5:
	lda #$04                    ; $C5D5
	sta $0992                   ; $C5D7
	lda #$00                    ; $C5DA
	sta $30                     ; $C5DC
	sta $0424                   ; $C5DE
	sta $099F                   ; $C5E1
	lda #$7F                    ; $C5E4
	sta $4032                   ; $C5E6
	cli                         ; $C5E9
	rts                         ; $C5EA

sub_C5EB:
	ldx #$03                    ; $C5EB  ; (not seen executing)
	lda #$60                    ; $C5ED  ; (not seen executing)
	sta $25                     ; $C5EF  ; (not seen executing)
	lda #$6C                    ; $C5F1  ; (not seen executing)
	sta $26                     ; $C5F3  ; (not seen executing)
	lda #$96                    ; $C5F5  ; (not seen executing)
	jsr sub_C63D                ; $C5F7  ; (not seen executing)
	lda #$60                    ; $C5FA  ; (not seen executing)
	sta $25                     ; $C5FC  ; (not seen executing)
	lda #$74                    ; $C5FE  ; (not seen executing)
	sta $26                     ; $C600  ; (not seen executing)
	lda #$98                    ; $C602  ; (not seen executing)
	jsr sub_C63D                ; $C604  ; (not seen executing)
	lda #$60                    ; $C607  ; (not seen executing)
	sta $25                     ; $C609  ; (not seen executing)
	lda #$7C                    ; $C60B  ; (not seen executing)
	sta $26                     ; $C60D  ; (not seen executing)
	lda #$9A                    ; $C60F  ; (not seen executing)
	jsr sub_C63D                ; $C611  ; (not seen executing)
	lda #$60                    ; $C614  ; (not seen executing)
	sta $25                     ; $C616  ; (not seen executing)
	lda #$84                    ; $C618  ; (not seen executing)
	sta $26                     ; $C61A  ; (not seen executing)
	lda #$9C                    ; $C61C  ; (not seen executing)
	jsr sub_C63D                ; $C61E  ; (not seen executing)
	lda #$60                    ; $C621  ; (not seen executing)
	sta $25                     ; $C623  ; (not seen executing)
	lda #$8C                    ; $C625  ; (not seen executing)
	sta $26                     ; $C627  ; (not seen executing)
	lda #$9E                    ; $C629  ; (not seen executing)
	jsr sub_C63D                ; $C62B  ; (not seen executing)
	lda #$60                    ; $C62E  ; (not seen executing)
	sta $25                     ; $C630  ; (not seen executing)
	lda #$94                    ; $C632  ; (not seen executing)
	sta $26                     ; $C634  ; (not seen executing)
	lda #$A0                    ; $C636  ; (not seen executing)
	jsr sub_C63D                ; $C638  ; (not seen executing)
	rts                         ; $C63B  ; (not seen executing)
	.byte $00                                                     ; $C63C unread

sub_C63D:
	ldy $55                     ; $C63D  ; (not seen executing)
	cpy #$40                    ; $C63F  ; (not seen executing)
	bcc loc_C644                ; $C641  ; (not seen executing)
	rts                         ; $C643  ; (not seen executing)
loc_C644:
	pha                         ; $C644  ; (not seen executing)
	txa                         ; $C645  ; (not seen executing)
	pha                         ; $C646  ; (not seen executing)
	ldx $5E                     ; $C647  ; (not seen executing)
	pla                         ; $C649  ; (not seen executing)
	sta $0202,x                 ; $C64A  ; (not seen executing)
	pla                         ; $C64D  ; (not seen executing)
	sta $0201,x                 ; $C64E  ; (not seen executing)
	lda $25                     ; $C651  ; (not seen executing)
	sta $0200,x                 ; $C653  ; (not seen executing)
	lda $26                     ; $C656  ; (not seen executing)
	sta $0203,x                 ; $C658  ; (not seen executing)
	clc                         ; $C65B  ; (not seen executing)
	adc #$08                    ; $C65C  ; (not seen executing)
	sta $26                     ; $C65E  ; (not seen executing)
	lda $0202,x                 ; $C660  ; (not seen executing)
	tax                         ; $C663  ; (not seen executing)
	lda $5E                     ; $C664  ; (not seen executing)
	clc                         ; $C666  ; (not seen executing)
	adc #$C4                    ; $C667  ; (not seen executing)
	sta $5E                     ; $C669  ; (not seen executing)
	lda $55                     ; $C66B  ; (not seen executing)
	clc                         ; $C66D  ; (not seen executing)
	adc #$01                    ; $C66E  ; (not seen executing)
	sta $55                     ; $C670  ; (not seen executing)
	rts                         ; $C672  ; (not seen executing)

sub_C673:
	lda $0995                   ; $C673
	cmp #$01                    ; $C676
	beq loc_C67B                ; $C678
	rts                         ; $C67A
loc_C67B:
	lda #$00                    ; $C67B
	sta $0995                   ; $C67D
	lda $0997                   ; $C680
	cmp #$01                    ; $C683
	bne loc_C694                ; $C685
	lda $3E                     ; $C687  ; (not seen executing)
	asl a                       ; $C689  ; (not seen executing)
	asl a                       ; $C68A  ; (not seen executing)
	ora #$C0                    ; $C68B  ; (not seen executing)
	sta $404B                   ; $C68D  ; (not seen executing)
	jsr sub_C69D                ; $C690  ; (not seen executing)
	rts                         ; $C693  ; (not seen executing)
loc_C694:
	lda $3D                     ; $C694
	asl a                       ; $C696
	asl a                       ; $C697
	ora #$C0                    ; $C698
	sta $404B                   ; $C69A

sub_C69D:
	lda #$00                    ; $C69D
	sta $404A                   ; $C69F
	lda #$00                    ; $C6A2
	sta $404C                   ; $C6A4
	lda $0997                   ; $C6A7
	asl a                       ; $C6AA
	asl a                       ; $C6AB
	sta $404D                   ; $C6AC
	lda #$FF                    ; $C6AF
	sta $404E                   ; $C6B1
	lda #$03                    ; $C6B4
	sta $404F                   ; $C6B6
	lda #$06                    ; $C6B9
	sta $41                     ; $C6BB
	lda #$01                    ; $C6BD
	sta $0996                   ; $C6BF
	rts                         ; $C6C2

sub_C6C3:
	jmp ($0025)                 ; $C6C3

sub_C6C6:
	jmp ($0012)                 ; $C6C6

sub_C6C9:
	lda $DF                     ; $C6C9
	ora #$A0                    ; $C6CB
	sta $2000                   ; $C6CD
	sta $DF                     ; $C6D0
	rts                         ; $C6D2

sub_C6D3:
	jsr sub_FD03                ; $C6D3
	jsr sub_C6DD                ; $C6D6
	jsr sub_C766                ; $C6D9
	rts                         ; $C6DC

sub_C6DD:
	ldx $30                     ; $C6DD
	lda $8021,x                 ; $C6DF
	sta $33                     ; $C6E2
	sta $8D                     ; $C6E4
	sta $41                     ; $C6E6
	sta $40                     ; $C6E8
	lda $30                     ; $C6EA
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
	sta $2008                   ; $C723
	jsr sub_C17C                ; $C726
	jsr sub_C19C                ; $C729
	jsr sub_C7DF                ; $C72C
	jsr sub_C181                ; $C72F
	jsr sub_C7C1                ; $C732
	jsr sub_C1B8                ; $C735
	jsr sub_C18D                ; $C738
	jsr sub_C816                ; $C73B
	rts                         ; $C73E
	.byte $60, $60, $60, $60, $60, $60, $60, $60                  ; $C73F unread

sub_C747:
	rts                         ; $C747

sub_C748:
	rts                         ; $C748

sub_C749:
	jsr sub_C840                ; $C749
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
	lda $30                     ; $C766
	asl a                       ; $C768
	tay                         ; $C769
	lda #$D7                    ; $C76A
	sta $10                     ; $C76C
	lda #$C7                    ; $C76E
	sta $11                     ; $C770
	lda ($10),y                 ; $C772
	sta $84                     ; $C774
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
	sta $099A                   ; $C78A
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

sub_C7DF:
	lda #$00                    ; $C7DF
	sta $0420                   ; $C7E1
	sta $0421                   ; $C7E4
	sta $60                     ; $C7E7
	sta $2005                   ; $C7E9
	sta $61                     ; $C7EC
	ldy #$00                    ; $C7EE
	lda ($00),y                 ; $C7F0
	sta $62                     ; $C7F2
	sta $2005                   ; $C7F4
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
	sta $16                     ; $C818
	lda #$C8                    ; $C81A
	sta $17                     ; $C81C
	jsr sub_C829                ; $C81E
	lda #$35                    ; $C821
	sta $16                     ; $C823
	lda #$C8                    ; $C825
	sta $17                     ; $C827

sub_C829:
	jsr sub_FA38                ; $C829
	rts                         ; $C82C
	.byte $06, $00, $80, $00, $00, $FF, $07, $FF, $07, $00, $80, $00, $08, $FF, $07, $FF; $C82D read
loc_C83D:
	dec $89                     ; $C83D  ; (not seen executing)
loc_C83F:
	rts                         ; $C83F

sub_C840:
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
loc_C855:
	ldy #$00                    ; $C855
	lda ($84),y                 ; $C857
	iny                         ; $C859
	asl a                       ; $C85A
	tax                         ; $C85B
	lda dat_C869,x              ; $C85C
	sta $25                     ; $C85F
	lda dat_C86A,x              ; $C861
	sta $26                     ; $C864
	jmp ($0025)                 ; $C866
dat_C869:
	.byte $CB                                                     ; $C869 unread
dat_C86A:
	.byte $C8, $E3, $C8, $FB, $C8, $13, $C9, $2B, $C9, $43, $C9, $5B, $C9, $73, $C9, $8B; $C86A unread
	.byte $C9, $A3, $C9, $BB, $C9, $D3, $C9, $EB, $C9, $03, $CA, $6C, $CA, $94, $CA, $BC; $C87A unread
	.byte $CA                                                     ; $C88A unread
	.byte $E4, $CA                                                ; $C88B read
	.byte $E3, $C8, $FB, $C8, $2B, $C9, $43, $C9, $CB, $C8, $CB, $C8, $CB, $C8, $CB, $C8; $C88D unread
	.byte $CB, $C8, $CB, $C8, $CB, $C8, $CB, $C8, $CB, $C8, $CB, $C8, $C7, $D0; $C89D unread
	.byte $D2, $D0                                                ; $C8AB read
	.byte $DC, $D0                                                ; $C8AD unread
	.byte $E5, $D0                                                ; $C8AF read
	.byte $04, $D1, $DA, $CC, $F5, $CC, $10, $CD, $2D, $CD, $3F, $CD, $45, $CD, $20, $CE; $C8B1 unread
	.byte $05, $D1, $2B, $D1, $47, $D1                            ; $C8C1 read
	.byte $FC, $D0                                                ; $C8C7 unread
	.byte $F2, $D0                                                ; $C8C9 read
	.byte $A9, $C8, $85, $2E, $A9, $D6, $85, $2D, $4C, $68, $CE, $00, $00, $17, $30, $00; $C8CB unread
	.byte $80, $00, $00, $04, $00, $00, $01, $12, $A9, $C8, $85, $2E, $A9, $EE, $85, $2D; $C8DB unread
	.byte $4C, $68, $CE, $00, $36, $16, $06, $00, $80, $01, $00, $03, $00, $00, $01, $12; $C8EB unread
	.byte $A9, $C9, $85, $2E, $A9, $06, $85, $2D, $4C, $68, $CE, $00, $36, $16, $06, $00; $C8FB unread
	.byte $80, $02, $00, $03, $00, $00, $01, $12, $A9, $C9, $85, $2E, $A9, $1E, $85, $2D; $C90B unread
	.byte $4C, $68, $CE, $00, $3C, $21, $02, $00, $80, $02, $00, $03, $00, $00, $01, $12; $C91B unread
	.byte $A9, $C9, $85, $2E, $A9, $36, $85, $2D, $4C, $68, $CE, $01, $16, $06, $36, $00; $C92B unread
	.byte $80, $03, $00, $02, $00, $00, $01, $12, $A9, $C9, $85, $2E, $A9, $4E, $85, $2D; $C93B unread
	.byte $4C, $68, $CE, $01, $13, $02, $33, $00, $80, $03, $00, $02, $00, $00, $01, $12; $C94B unread
	.byte $A9, $C9, $85, $2E, $A9, $66, $85, $2D, $4C, $68, $CE, $01, $21, $02, $3C, $00; $C95B unread
	.byte $80, $04, $00, $02, $00, $00, $01, $12, $A9, $C9, $85, $2E, $A9, $7E, $85, $2D; $C96B unread
	.byte $4C, $68, $CE, $01, $16, $06, $36, $00, $80, $05, $00, $02, $00, $00, $01, $12; $C97B unread
	.byte $A9, $C9, $85, $2E, $A9, $96, $85, $2D, $4C, $68, $CE, $01, $10, $2D, $30, $00; $C98B unread
	.byte $80, $05, $00, $02, $00, $00, $01, $12, $A9, $C9, $85, $2E, $A9, $AE, $85, $2D; $C99B unread
	.byte $4C, $68, $CE, $01, $17, $21, $30, $00, $80, $06, $00, $04, $00, $08, $01, $12; $C9AB unread
	.byte $A9, $C9, $85, $2E, $A9, $C6, $85, $2D, $4C, $68, $CE, $01, $17, $00, $30, $00; $C9BB unread
	.byte $80, $06, $00, $04, $00, $08, $01, $12, $A9, $C9, $85, $2E, $A9, $DE, $85, $2D; $C9CB unread
	.byte $4C, $68, $CE, $03, $38, $27, $08, $00, $80, $0B, $00, $02, $00, $00, $05, $12; $C9DB unread
	.byte $A9, $C9, $85, $2E, $A9, $F6, $85, $2D, $4C, $68, $CE, $03, $30, $10, $15, $80; $C9EB unread
	.byte $80, $0C, $00, $02, $00, $00, $01, $12, $A9, $CA, $85, $2E, $A9, $5C, $85, $2D; $C9FB unread
	.byte $20, $8A, $CC, $A9, $04, $9D, $F0, $05, $A9, $80, $9D, $30, $06, $A9, $20, $9D; $CA0B unread
	.byte $B0, $06, $A2, $1E, $20, $A9, $CE, $A9, $68, $9D, $30, $06, $A9, $38, $9D, $B0; $CA1B unread
	.byte $06, $A9, $00, $9D, $F0, $05, $A9, $00, $9D, $30, $07, $A9, $00, $9D, $70, $07; $CA2B unread
	.byte $A2, $1D, $20, $A9, $CE, $A9, $02, $9D, $F0, $05, $A9, $98, $9D, $30, $06, $A9; $CA3B unread
	.byte $38, $9D, $B0, $06, $A9, $00, $9D, $30, $07, $A9, $00, $9D, $70, $07, $4C, $47; $CA4B unread
	.byte $D1, $04, $17, $27, $38, $11, $22, $3C, $00, $80, $0D, $00, $00, $00, $00, $7F; $CA5B unread
	.byte $43, $A9, $CA, $85, $2E, $A9, $84, $85, $2D, $20, $8A, $CC, $A9, $80, $9D, $30; $CA6B unread
	.byte $06, $A9, $20, $9D, $B0, $06, $4C, $47, $D1, $05, $14, $24, $30, $16, $27, $38; $CA7B unread
	.byte $00, $80, $0E, $00, $00, $00, $00, $7F, $43, $A9, $CA, $85, $2E, $A9, $AC, $85; $CA8B unread
	.byte $2D, $20, $8A, $CC, $A9, $80, $9D, $30, $06, $A9, $20, $9D, $B0, $06, $4C, $47; $CA9B unread
	.byte $D1, $06, $2D, $10, $30, $1C, $21, $3C, $00, $80, $0F, $00, $00, $00, $00, $7F; $CAAB unread
	.byte $43, $A9, $CA, $85, $2E, $A9, $D4, $85, $2D, $20, $8A, $CC, $A9, $80, $9D, $30; $CABB unread
	.byte $06, $A9, $20, $9D, $B0, $06, $4C, $47, $D1, $07, $1C, $2B, $3B, $06, $27, $38; $CACB unread
	.byte $00, $80, $10, $00, $00, $00, $00, $7F, $43             ; $CADB unread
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
	lda ($84),y                 ; $CAF9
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
	sta $05F0,x                 ; $CB12  ; (not seen executing)
	lda #$80                    ; $CB15  ; (not seen executing)
	sta $0630,x                 ; $CB17  ; (not seen executing)
	lda #$80                    ; $CB1A  ; (not seen executing)
	sta $06B0,x                 ; $CB1C  ; (not seen executing)
loc_CB1F:
	lda #$02                    ; $CB1F  ; (not seen executing)
	jmp loc_D13D                ; $CB21  ; (not seen executing)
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
	sta $0996                   ; $CC5A
	lda #$02                    ; $CC5D
	jmp loc_D13D                ; $CC5F
loc_CC62:
	lda $099E                   ; $CC62  ; (not seen executing)
	clc                         ; $CC65  ; (not seen executing)
	adc #$04                    ; $CC66  ; (not seen executing)
	jmp loc_CB12                ; $CC68  ; (not seen executing)
	.byte $02, $30, $21, $02                                      ; $CC6B read
	.byte $00                                                     ; $CC6F unread
	.byte $A2, $07, $00, $00, $20, $00, $FF, $12                  ; $CC70 read
	.byte $02, $30, $21, $02, $20, $08, $02, $30, $21, $02, $20, $08, $02, $30, $21, $02; $CC78 unread
	.byte $04, $08, $A9, $01, $8D, $9B, $09, $20, $9B, $CC, $20, $B0, $CC, $A2, $1F, $20; $CC88 unread
	.byte $A9, $CE, $60, $A0, $01, $8C, $95, $09, $A0, $00, $8C, $97, $09, $A0, $00, $B1; $CC98 unread
	.byte $2D, $85, $3D, $A9, $00, $85, $2F, $60, $A0, $01, $B1, $2D, $99, $50, $03, $99; $CCA8 unread
	.byte $10, $03, $C8, $C0, $04, $D0, $F3, $B1, $2D, $8D, $55, $03, $8D, $15, $03, $C8; $CCB8 unread
	.byte $B1, $2D, $8D, $56, $03, $8D, $16, $03, $C8, $B1, $2D, $8D, $57, $03, $8D, $17; $CCC8 unread
	.byte $03, $60, $A9, $0F, $A2, $0F, $9D, $40, $03, $CA, $10, $FA, $A2, $20, $9D, $60; $CCD8 unread
	.byte $03, $CA, $10, $FA, $A5, $98, $09, $20, $85, $98, $4C, $47, $D1, $B1, $84, $85; $CCE8 unread
	.byte $30, $20, $03, $FD, $20, $DD, $C6, $20, $9C, $C1, $20, $DF, $C7, $20, $81, $C1; $CCF8 unread
	.byte $20, $C1, $C7, $A9, $02, $4C, $3D, $D1, $20, $7C, $C1, $B1, $84, $0A, $A8, $B1; $CD08 unread
	.byte $06, $85, $16, $C8, $B1, $06, $85, $17, $20, $89, $FA, $A9, $01, $8D, $96, $09; $CD18 unread
	.byte $A9, $02, $4C, $3D, $D1, $A9, $8A, $85, $98, $A2, $40, $BD, $00, $03, $9D, $40; $CD28 unread
	.byte $03, $CA, $10, $F7, $4C, $47, $D1, $20, $07, $D7, $4C, $47, $D1, $AD, $9A, $09; $CD38 unread
	.byte $F0, $08, $A9, $00, $8D, $9A, $09, $4C, $47, $D1, $60, $00, $00, $00, $00, $00; $CD48 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CD58 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CD68 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CD78 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CD88 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CD98 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CDA8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CDB8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CDC8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CDD8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CDE8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CDF8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $CE08 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $AD, $9F, $09, $49, $01, $8D, $9F, $09; $CE18 unread
	.byte $AD, $9F, $09, $F0, $0D, $A9, $E6, $8D, $A1, $09, $A9, $A0, $8D, $A0, $09, $4C; $CE28 unread
	.byte $47, $D1, $A9, $00, $8D, $A1, $09, $8D, $A0, $09, $4C, $47, $D1, $60, $A0, $01; $CE38 unread
	.byte $B1, $84, $85, $25, $C8, $B1, $84, $85, $26, $A9, $0F, $85, $D0, $46, $26, $66; $CE48 unread
	.byte $25, $90, $08, $20, $B9, $D0, $30, $07, $20, $F1, $CE, $C6, $D0, $10, $EE, $60; $CE58 unread
	.byte $20, $7C, $CF, $B0, $03, $20, $46, $CE, $A9, $03, $4C, $3D, $D1, $A0, $01, $B1; $CE68 unread
	.byte $84, $85, $27, $C8, $B1, $84, $85, $25, $C8, $B1, $84, $85, $26, $A9, $0F, $85; $CE78 unread
	.byte $D0, $46, $26, $66, $25, $90, $08, $20, $B9, $D0, $30, $07, $20, $F1, $CE, $C6; $CE88 unread
	.byte $D0, $10, $EE, $60, $20, $7C, $CF, $90, $03, $20, $75, $CE, $A9, $04, $4C, $3D; $CE98 unread
	.byte $D1, $A0, $08, $20, $AF, $CE, $60                       ; $CEA8 unread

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
	.byte $A0, $05, $20, $AF, $CE, $A0, $04, $B1, $2D, $C9, $FF, $D0, $01, $60, $0A, $A8; $CEF1 unread
	.byte $B9, $0E, $CF, $85, $2B, $B9, $0F, $CF, $85, $2C, $6C, $2B, $00, $1B, $CF, $37; $CF01 unread
	.byte $CF, $48, $CF, $59, $CF, $6A, $CF, $1A, $CF, $60, $A5, $D0, $0A, $0A, $0A, $0A; $CF11 unread
	.byte $69, $08, $9D, $30, $06, $B5, $B0, $29, $40, $F0, $07, $A5, $60, $18, $69, $08; $CF21 unread
	.byte $29, $0F, $9D, $B0, $06, $60, $A5, $D0, $0A, $0A, $0A, $0A, $69, $08, $9D, $30; $CF31 unread
	.byte $06, $A9, $D4, $9D, $B0, $06, $60, $A9, $08, $9D, $30, $06, $A5, $D0, $0A, $0A; $CF41 unread
	.byte $0A, $0A, $69, $08, $9D, $B0, $06, $60, $A9, $F8, $9D, $30, $06, $A5, $D0, $0A; $CF51 unread
	.byte $0A, $0A, $0A, $69, $08, $9D, $B0, $06, $60, $A5, $D0, $0A, $0A, $0A, $0A, $69; $CF61 unread
	.byte $08, $9D, $30, $06, $A5, $27, $9D, $B0, $06, $60        ; $CF71 unread
loc_CF7B:
	rts                         ; $CF7B  ; (not seen executing)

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
	sec                         ; $CF8E  ; (not seen executing)
	rts                         ; $CF8F  ; (not seen executing)
loc_CF90:
	ldx #$1F                    ; $CF90  ; (not seen executing)
loc_CF92:
	lda $B0,x                   ; $CF92  ; (not seen executing)
	bpl loc_CF9C                ; $CF94  ; (not seen executing)
	and #$0C                    ; $CF96  ; (not seen executing)
	cmp #$04                    ; $CF98  ; (not seen executing)
	beq loc_CF8E                ; $CF9A  ; (not seen executing)
loc_CF9C:
	lda $07D0,x                 ; $CF9C  ; (not seen executing)
	bpl loc_CFA7                ; $CF9F  ; (not seen executing)
	and #$0C                    ; $CFA1  ; (not seen executing)
	cmp #$04                    ; $CFA3  ; (not seen executing)
	beq loc_CF8E                ; $CFA5  ; (not seen executing)
loc_CFA7:
	dex                         ; $CFA7  ; (not seen executing)
	bpl loc_CF92                ; $CFA8  ; (not seen executing)
	ldy #$01                    ; $CFAA  ; (not seen executing)
	sty $0995                   ; $CFAC  ; (not seen executing)
	sty $0997                   ; $CFAF  ; (not seen executing)
	ldy #$00                    ; $CFB2  ; (not seen executing)
	lda ($2D),y                 ; $CFB4  ; (not seen executing)
	sta $3E                     ; $CFB6  ; (not seen executing)
loc_CFB8:
	lda #$04                    ; $CFB8  ; (not seen executing)
	sta $2F                     ; $CFBA  ; (not seen executing)
	clc                         ; $CFBC  ; (not seen executing)
	rts                         ; $CFBD  ; (not seen executing)

sub_CFBE:
	ldy #$00                    ; $CFBE
	lda ($2D),y                 ; $CFC0
	cmp $3D                     ; $CFC2
	bne loc_CFC9                ; $CFC4
	jmp loc_CFF9                ; $CFC6  ; (not seen executing)
loc_CFC9:
	cmp $3E                     ; $CFC9
	bne loc_CFD0                ; $CFCB
	jmp loc_CFB8                ; $CFCD  ; (not seen executing)
loc_CFD0:
	ldx #$1F                    ; $CFD0
loc_CFD2:
	lda $B0,x                   ; $CFD2
	bpl loc_CFDD                ; $CFD4
	and #$0C                    ; $CFD6  ; (not seen executing)
	bne loc_CFDD                ; $CFD8  ; (not seen executing)
	jmp loc_CF90                ; $CFDA  ; (not seen executing)
loc_CFDD:
	lda $07D0,x                 ; $CFDD
	bpl loc_CFE6                ; $CFE0
	and #$0C                    ; $CFE2  ; (not seen executing)
	beq loc_CF90                ; $CFE4  ; (not seen executing)
loc_CFE6:
	dex                         ; $CFE6
	bpl loc_CFD2                ; $CFE7
	ldy #$01                    ; $CFE9
	sty $0995                   ; $CFEB
	ldy #$00                    ; $CFEE
	sty $0997                   ; $CFF0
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
; coverage: 1232 code bytes (551 seen executing), 10 data bytes read, 0 gfx, 2854 never touched

	.byte $01, $B1, $2D, $8D, $55, $03, $C8, $B1, $2D, $8D, $56, $03, $C8, $B1, $2D, $8D; $D000 unread
	.byte $57, $03, $A9, $01, $85, $34, $18, $60                  ; $D010 unread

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
	txa                         ; $D03A  ; (not seen executing)
	pha                         ; $D03B  ; (not seen executing)
	ldx #$15                    ; $D03C  ; (not seen executing)
	jsr sub_D09E                ; $D03E  ; (not seen executing)
	pla                         ; $D041  ; (not seen executing)
	tax                         ; $D042  ; (not seen executing)
	bcc loc_D048                ; $D043  ; (not seen executing)
	jmp loc_CFFF                ; $D045  ; (not seen executing)
loc_D048:
	txa                         ; $D048  ; (not seen executing)
	pha                         ; $D049  ; (not seen executing)
	ldx #$11                    ; $D04A  ; (not seen executing)
	jsr sub_D09E                ; $D04C  ; (not seen executing)
	pla                         ; $D04F  ; (not seen executing)
	tax                         ; $D050  ; (not seen executing)
	bcc loc_D056                ; $D051  ; (not seen executing)
	jmp loc_D063                ; $D053  ; (not seen executing)
loc_D056:
	jsr sub_D07C                ; $D056  ; (not seen executing)
	lda $26                     ; $D059  ; (not seen executing)
	beq loc_CFFF                ; $D05B  ; (not seen executing)
	lda $25                     ; $D05D  ; (not seen executing)
	beq loc_D063                ; $D05F  ; (not seen executing)
	sec                         ; $D061  ; (not seen executing)
	rts                         ; $D062  ; (not seen executing)
loc_D063:
	ldy #$01                    ; $D063  ; (not seen executing)
	lda ($2D),y                 ; $D065  ; (not seen executing)
	sta $0351                   ; $D067  ; (not seen executing)
	iny                         ; $D06A  ; (not seen executing)
	lda ($2D),y                 ; $D06B  ; (not seen executing)
	sta $0352                   ; $D06D  ; (not seen executing)
	iny                         ; $D070  ; (not seen executing)
	lda ($2D),y                 ; $D071  ; (not seen executing)
	sta $0353                   ; $D073  ; (not seen executing)
	lda #$00                    ; $D076  ; (not seen executing)
	sta $34                     ; $D078  ; (not seen executing)
	clc                         ; $D07A  ; (not seen executing)
	rts                         ; $D07B  ; (not seen executing)

sub_D07C:
	lda #$00                    ; $D07C  ; (not seen executing)
	sta $25                     ; $D07E  ; (not seen executing)
	sta $26                     ; $D080  ; (not seen executing)
	ldy #$1F                    ; $D082  ; (not seen executing)
loc_D084:
	lda a:$00B0,y               ; $D084  ; (not seen executing)
	bpl loc_D08E                ; $D087  ; (not seen executing)
	and #$03                    ; $D089  ; (not seen executing)
	tax                         ; $D08B  ; (not seen executing)
	inc $25,x                   ; $D08C  ; (not seen executing)
loc_D08E:
	lda $07D0,y                 ; $D08E  ; (not seen executing)
	bpl loc_D098                ; $D091  ; (not seen executing)
	and #$03                    ; $D093  ; (not seen executing)
	tax                         ; $D095  ; (not seen executing)
	inc $25,x                   ; $D096  ; (not seen executing)
loc_D098:
	dey                         ; $D098  ; (not seen executing)
	bpl loc_D084                ; $D099  ; (not seen executing)
	rts                         ; $D09B  ; (not seen executing)
loc_D09C:
	clc                         ; $D09C
	rts                         ; $D09D

sub_D09E:
	ldy #$01                    ; $D09E
	lda ($2D),y                 ; $D0A0
	cmp $0340,x                 ; $D0A2
	bne loc_D09C                ; $D0A5
	iny                         ; $D0A7
	lda ($2D),y                 ; $D0A8
	cmp $0341,x                 ; $D0AA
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
	dex                         ; $D0C1  ; (not seen executing)
	bpl loc_D0BD                ; $D0C2  ; (not seen executing)
loc_D0C4:
	stx $8A                     ; $D0C4
	rts                         ; $D0C6
	.byte $A5, $86, $49, $01, $85, $86, $A9, $01, $4C, $3D, $D1   ; $D0C7 unread
	lda ($84),y                 ; $D0D2
	sta $098B                   ; $D0D4
	lda #$02                    ; $D0D7
	jmp loc_D13D                ; $D0D9
	.byte $B1, $84, $85, $89, $A9, $02, $4C, $3D, $D1             ; $D0DC unread
	lda ($84),y                 ; $D0E5
	sta $0424                   ; $D0E7
	sta $09A5                   ; $D0EA
	lda #$02                    ; $D0ED
	jmp loc_D13D                ; $D0EF
	lda ($84),y                 ; $D0F2
	sta $18CD                   ; $D0F4
	lda #$02                    ; $D0F7
	jmp loc_D13D                ; $D0F9
	.byte $A9, $01, $8D, $A4, $09, $85, $31, $60, $60             ; $D0FC unread
	ldx $88                     ; $D105
	inc $88                     ; $D107
	lda ($84),y                 ; $D109
	sta $D2,x                   ; $D10B
	lda $84                     ; $D10D
	clc                         ; $D10F
	adc #$02                    ; $D110
	sta $84                     ; $D112
	sta $D6,x                   ; $D114
	lda $85                     ; $D116
	adc #$00                    ; $D118
	sta $85                     ; $D11A
	sta $DA,x                   ; $D11C
	jmp loc_C855                ; $D11E
loc_D121:
	dec $88                     ; $D121  ; (not seen executing)
	lda #$01                    ; $D123  ; (not seen executing)
	jsr loc_D13D                ; $D125  ; (not seen executing)
	jmp loc_C855                ; $D128  ; (not seen executing)
	ldx $88                     ; $D12B
	dex                         ; $D12D
	dec $D2,x                   ; $D12E
	beq loc_D121                ; $D130
	lda $D6,x                   ; $D132
	sta $84                     ; $D134
	lda $DA,x                   ; $D136
	sta $85                     ; $D138
	jmp loc_C855                ; $D13A
loc_D13D:
	clc                         ; $D13D
	adc $84                     ; $D13E
	sta $84                     ; $D140
	bcc loc_D146                ; $D142
	inc $85                     ; $D144  ; (not seen executing)
loc_D146:
	rts                         ; $D146
	inc $84                     ; $D147
	bne loc_D14D                ; $D149
	inc $85                     ; $D14B  ; (not seen executing)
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
	.byte $85, $D0, $A0, $0B, $B9, $A0, $00, $30, $0B, $98, $A4, $D0, $99, $70, $09, $A8; $D1EE unread
	.byte $C6, $D0, $F0, $03, $88, $10, $ED, $60, $A9, $06, $85, $41, $46, $98, $A9, $00; $D1FE unread
	.byte $8D, $4A, $40, $A9, $02, $0A, $0A, $09, $C0, $8D, $4B, $40, $A9, $00, $8D, $4C; $D20E unread
	.byte $40, $A9, $08, $8D, $4D, $40, $A9, $FF, $8D, $4E, $40, $A9, $03, $8D, $4F, $40; $D21E unread
	.byte $A9, $01, $8D, $96, $09, $A9, $8A, $8D, $D0, $07, $A9, $08, $8D, $F0, $07, $A9; $D22E unread
	.byte $80, $8D, $D0, $08, $8D, $50, $08, $A9, $00, $8D, $B0, $08, $8D, $30, $08, $8D; $D23E unread
	.byte $10, $09, $8D, $90, $08, $8D, $F0, $08, $8D, $70, $08, $A9, $80, $8D, $30, $09; $D24E unread
	.byte $60                                                     ; $D25E unread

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
	jsr loc_FD0D                ; $D26D
	jsr sub_D274                ; $D270
	rts                         ; $D273

sub_D274:
	lda $39                     ; $D274
	and #$03                    ; $D276
	asl a                       ; $D278
	tay                         ; $D279
	lda dat_D287,y              ; $D27A
	sta $25                     ; $D27D
	lda dat_D288,y              ; $D27F
	sta $26                     ; $D282
	jmp ($0025)                 ; $D284
dat_D287:
	.byte $8F                                                     ; $D287 read
dat_D288:
	.byte $D2, $9B, $D2, $A7, $D2, $B3, $D2                       ; $D288 read
	jsr $804D                   ; $D28F
	jsr $891F                   ; $D292
	jsr $84EC                   ; $D295
	jmp $8853                   ; $D298
	jsr $891F                   ; $D29B
	jsr $804D                   ; $D29E
	jsr $84EC                   ; $D2A1
	jmp $8853                   ; $D2A4
	jsr $804D                   ; $D2A7
	jsr $8853                   ; $D2AA
	jsr $891F                   ; $D2AD
	jmp $84EC                   ; $D2B0
	jsr $804D                   ; $D2B3
	jsr $8853                   ; $D2B6
	jsr $891F                   ; $D2B9
	jmp $84EC                   ; $D2BC
	.byte $0A, $AA, $BD, $26, $D5, $85, $25, $BD, $27, $D5, $85, $26, $BD, $66, $D5, $85; $D2BF unread
	.byte $27, $BD, $67, $D5, $85, $28, $60, $C0, $04, $D0, $03, $4C, $3E, $D3, $C0, $08; $D2CF unread
	.byte $D0, $03, $4C, $65, $D3, $86, $D1, $84, $D0, $0A, $AA, $98, $48, $A9, $00, $85; $D2DF unread
	.byte $25, $85, $26, $85, $27, $85, $28, $BD, $E6, $D3, $85, $29, $BD, $E7, $D3, $85; $D2EF unread
	.byte $2A, $BD, $26, $D4, $85, $2B, $BD, $27, $D4, $85, $2C, $A0, $07, $46, $D0, $90; $D2FF unread
	.byte $03, $20, $23, $D3, $06, $29, $26, $2A, $06, $2B, $26, $2C, $88, $10, $EE, $68; $D30F unread
	.byte $A8, $A6, $D1, $60, $A5, $25, $18, $65, $29, $85, $25, $A5, $26, $65, $2A, $85; $D31F unread
	.byte $26, $A5, $27, $18, $65, $2B, $85, $27, $A5, $28, $65, $2C, $85, $28, $60, $84; $D32F unread
	.byte $D1, $0A, $A8, $B9, $E7, $D3, $85, $26, $B9, $E6, $D3, $0A, $26, $26, $0A, $26; $D33F unread
	.byte $26, $85, $25, $B9, $27, $D4, $85, $28, $B9, $26, $D4, $0A, $26, $28, $0A, $26; $D34F unread
	.byte $28, $85, $27, $A4, $D0, $60, $84, $D0, $0A, $A8, $B9, $E7, $D3, $85, $26, $B9; $D35F unread
	.byte $E6, $D3, $0A, $26, $26, $0A, $26, $26, $0A, $26, $26, $85, $25, $B9, $27, $D4; $D36F unread
	.byte $85, $28, $B9, $26, $D4, $0A, $26, $28, $0A, $26, $28, $0A, $26, $28, $85, $27; $D37F unread
	.byte $A4, $D1, $60, $BD, $90, $07, $20, $D6, $D2, $A5, $25, $9D, $50, $06, $A5, $26; $D38F unread
	.byte $9D, $70, $06, $A5, $27, $9D, $D0, $06, $A5, $28, $9D, $F0, $06, $60, $86, $D0; $D39F unread
	.byte $0A, $AA, $BD, $E6, $D3, $85, $25, $BD, $E7, $D3, $06, $25, $2A, $06, $25, $2A; $D3AF unread
	.byte $06, $25, $2A, $99, $50, $05, $A5, $25, $99, $40, $05, $BD, $26, $D4, $85, $27; $D3BF unread
	.byte $BD, $27, $D4, $06, $27, $2A, $06, $27, $2A, $06, $27, $2A, $99, $90, $05, $A5; $D3CF unread
	.byte $27, $99, $80, $05, $A6, $D0, $60, $00, $00, $0C, $00, $18, $00, $24, $00, $30; $D3DF unread
	.byte $00, $3E, $00, $4A, $00, $56, $00, $60, $00, $6C, $00, $78, $00, $82, $00, $8E; $D3EF unread
	.byte $00, $98, $00, $A2, $00, $AA, $00, $B4, $00, $BC, $00, $C4, $00, $CC, $00, $D4; $D3FF unread
	.byte $00, $DA, $00, $E0, $00, $E6, $00, $EC, $00, $F0, $00, $F4, $00, $F8, $00, $FA; $D40F unread
	.byte $00, $FC, $00, $FE, $00, $FE, $00, $00, $01, $FE, $00, $FE, $00, $FC, $00, $FA; $D41F unread
	.byte $00, $F8, $00, $F4, $00, $F0, $00, $EC, $00, $E6, $00, $E0, $00, $DA, $00, $D4; $D42F unread
	.byte $00, $CC, $00, $C4, $00, $BC, $00, $B4, $00, $AA, $00, $A2, $00, $98, $00, $8E; $D43F unread
	.byte $00, $82, $00, $78, $00, $6C, $00, $60, $00, $56, $00, $4A, $00, $3E, $00, $30; $D44F unread
	.byte $00, $24, $00, $18, $00, $0C, $00, $00, $00, $F4, $FF, $E8, $FF, $DC, $FF, $D0; $D45F unread
	.byte $FF, $C2, $FF, $B6, $FF, $AA, $FF, $A0, $FF, $94, $FF, $88, $FF, $7E, $FF, $72; $D46F unread
	.byte $FF, $68, $FF, $5E, $FF, $56, $FF, $4C, $FF, $44, $FF, $3C, $FF, $34, $FF, $2C; $D47F unread
	.byte $FF, $26, $FF, $20, $FF, $1A, $FF, $14, $FF, $10, $FF, $0C, $FF, $08, $FF, $06; $D48F unread
	.byte $FF, $04, $FF, $02, $FF, $02, $FF, $00, $FF, $02, $FF, $02, $FF, $04, $FF, $06; $D49F unread
	.byte $FF, $08, $FF, $0C, $FF, $10, $FF, $14, $FF, $1A, $FF, $20, $FF, $26, $FF, $2C; $D4AF unread
	.byte $FF, $34, $FF, $3C, $FF, $44, $FF, $4C, $FF, $56, $FF, $5E, $FF, $68, $FF, $72; $D4BF unread
	.byte $FF, $7E, $FF, $88, $FF, $94, $FF, $A0, $FF, $AA, $FF, $B6, $FF, $C2, $FF, $D0; $D4CF unread
	.byte $FF, $DC, $FF, $E8, $FF, $F4, $FF, $00, $00, $0C, $00, $18, $00, $24, $00, $30; $D4DF unread
	.byte $00, $3E, $00, $4A, $00, $56, $00, $60, $00, $6C, $00, $78, $00, $82, $00, $8E; $D4EF unread
	.byte $00, $98, $00, $A2, $00, $AA, $00, $B4, $00, $BC, $00, $C4, $00, $CC, $00, $D4; $D4FF unread
	.byte $00, $DA, $00, $E0, $00, $E6, $00, $EC, $00, $F0, $00, $F4, $00, $F8, $00, $FA; $D50F unread
	.byte $00, $FC, $00, $FE, $00, $FE, $00, $00, $00, $80, $01, $00, $03, $80, $04, $00; $D51F unread
	.byte $06, $C0, $07, $40, $09, $C0, $0A, $00, $0C, $80, $0D, $00, $0F, $40, $10, $C0; $D52F unread
	.byte $11, $00, $13, $40, $14, $40, $15, $80, $16, $80, $17, $80, $18, $80, $19, $80; $D53F unread
	.byte $1A, $40, $1B, $00, $1C, $C0, $1C, $80, $1D, $00, $1E, $80, $1E, $00, $1F, $40; $D54F unread
	.byte $1F, $80, $1F, $C0, $1F, $C0, $1F, $00, $20, $C0, $1F, $C0, $1F, $80, $1F, $40; $D55F unread
	.byte $1F, $00, $1F, $80, $1E, $00, $1E, $80, $1D, $C0, $1C, $00, $1C, $40, $1B, $80; $D56F unread
	.byte $1A, $80, $19, $80, $18, $80, $17, $80, $16, $40, $15, $40, $14, $00, $13, $C0; $D57F unread
	.byte $11, $40, $10, $00, $0F, $80, $0D, $00, $0C, $C0, $0A, $40, $09, $C0, $07, $00; $D58F unread
	.byte $06, $80, $04, $00, $03, $80, $01, $00, $00, $80, $FE, $00, $FD, $80, $FB, $00; $D59F unread
	.byte $FA, $40, $F8, $C0, $F6, $40, $F5, $00, $F4, $80, $F2, $00, $F1, $C0, $EF, $40; $D5AF unread
	.byte $EE, $00, $ED, $C0, $EB, $C0, $EA, $80, $E9, $80, $E8, $80, $E7, $80, $E6, $80; $D5BF unread
	.byte $E5, $C0, $E4, $00, $E4, $40, $E3, $80, $E2, $00, $E2, $80, $E1, $00, $E1, $C0; $D5CF unread
	.byte $E0, $80, $E0, $40, $E0, $40, $E0, $00, $E0, $40, $E0, $40, $E0, $80, $E0, $C0; $D5DF unread
	.byte $E0, $00, $E1, $80, $E1, $00, $E2, $80, $E2, $40, $E3, $00, $E4, $C0, $E4, $80; $D5EF unread
	.byte $E5, $80, $E6, $80, $E7, $80, $E8, $80, $E9, $C0, $EA, $C0, $EB, $00, $ED, $40; $D5FF unread
	.byte $EE, $C0, $EF, $00, $F1, $80, $F2, $00, $F4, $40, $F5, $C0, $F6, $40, $F8, $00; $D60F unread
	.byte $FA, $80, $FB, $00, $FD, $80, $FE, $00, $00, $80, $01, $00, $03, $80, $04, $00; $D61F unread
	.byte $06, $C0, $07, $40, $09, $C0, $0A, $00, $0C, $80, $0D, $00, $0F, $40, $10, $C0; $D62F unread
	.byte $11, $00, $13, $40, $14, $40, $15, $80, $16, $80, $17, $80, $18, $80, $19, $80; $D63F unread
	.byte $1A, $40, $1B, $00, $1C, $C0, $1C, $80, $1D, $00, $1E, $80, $1E, $00, $1F, $40; $D64F unread
	.byte $1F, $80, $1F, $C0, $1F, $C0, $1F, $00                  ; $D65F unread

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
	and #$40                    ; $D684  ; (not seen executing)
	bne loc_D698                ; $D686  ; (not seen executing)
	lda $0730,x                 ; $D688  ; (not seen executing)
	beq loc_D698                ; $D68B  ; (not seen executing)
	jsr sub_D6E5                ; $D68D  ; (not seen executing)
	ldy #$0F                    ; $D690  ; (not seen executing)
loc_D692:
	jsr sub_D6A0                ; $D692  ; (not seen executing)
	dey                         ; $D695  ; (not seen executing)
	bpl loc_D692                ; $D696  ; (not seen executing)
loc_D698:
	pla                         ; $D698
	tax                         ; $D699
	inx                         ; $D69A
	cpx #$20                    ; $D69B
	bne loc_D67E                ; $D69D
	rts                         ; $D69F

sub_D6A0:
	tya                         ; $D6A0  ; (not seen executing)
	pha                         ; $D6A1  ; (not seen executing)
	lda a:$00A0,y               ; $D6A2  ; (not seen executing)
	bpl loc_D6B7                ; $D6A5  ; (not seen executing)
	lda $0500,y                 ; $D6A7  ; (not seen executing)
	beq loc_D6B7                ; $D6AA  ; (not seen executing)
	jsr sub_D6BA                ; $D6AC  ; (not seen executing)
	bcs loc_D6B7                ; $D6AF  ; (not seen executing)
	pla                         ; $D6B1  ; (not seen executing)
	pla                         ; $D6B2  ; (not seen executing)
	pla                         ; $D6B3  ; (not seen executing)
	jmp loc_D698                ; $D6B4  ; (not seen executing)
loc_D6B7:
	pla                         ; $D6B7  ; (not seen executing)
	tay                         ; $D6B8  ; (not seen executing)
	rts                         ; $D6B9  ; (not seen executing)

sub_D6BA:
	lda $0530,y                 ; $D6BA  ; (not seen executing)
	lsr a                       ; $D6BD  ; (not seen executing)
	sec                         ; $D6BE  ; (not seen executing)
	sbc $2D                     ; $D6BF  ; (not seen executing)
	bpl loc_D6C8                ; $D6C1  ; (not seen executing)
	eor #$FF                    ; $D6C3  ; (not seen executing)
	clc                         ; $D6C5  ; (not seen executing)
	adc #$01                    ; $D6C6  ; (not seen executing)
loc_D6C8:
	cmp $2F                     ; $D6C8  ; (not seen executing)
	bcs loc_D6E3                ; $D6CA  ; (not seen executing)
	lda $0570,y                 ; $D6CC  ; (not seen executing)
	lsr a                       ; $D6CF  ; (not seen executing)
	sec                         ; $D6D0  ; (not seen executing)
	sbc $2E                     ; $D6D1  ; (not seen executing)
	bpl loc_D6DA                ; $D6D3  ; (not seen executing)
	eor #$FF                    ; $D6D5  ; (not seen executing)
	clc                         ; $D6D7  ; (not seen executing)
	adc #$01                    ; $D6D8  ; (not seen executing)
loc_D6DA:
	cmp $34                     ; $D6DA  ; (not seen executing)
	bcs loc_D6E3                ; $D6DC  ; (not seen executing)
	jsr sub_D72E                ; $D6DE  ; (not seen executing)
	clc                         ; $D6E1  ; (not seen executing)
	rts                         ; $D6E2  ; (not seen executing)
loc_D6E3:
	sec                         ; $D6E3  ; (not seen executing)
	rts                         ; $D6E4  ; (not seen executing)

sub_D6E5:
	lda $0630,x                 ; $D6E5  ; (not seen executing)
	lsr a                       ; $D6E8  ; (not seen executing)
	sta $2D                     ; $D6E9  ; (not seen executing)
	lda $06B0,x                 ; $D6EB  ; (not seen executing)
	lsr a                       ; $D6EE  ; (not seen executing)
	sta $2E                     ; $D6EF  ; (not seen executing)
	lda $05D0,x                 ; $D6F1  ; (not seen executing)
	asl a                       ; $D6F4  ; (not seen executing)
	tay                         ; $D6F5  ; (not seen executing)
	lda dat_DD09,y              ; $D6F6  ; (not seen executing)
	clc                         ; $D6F9  ; (not seen executing)
	adc #$04                    ; $D6FA  ; (not seen executing)
	sta $2F                     ; $D6FC  ; (not seen executing)
	lda dat_DD0A,y              ; $D6FE  ; (not seen executing)
	clc                         ; $D701  ; (not seen executing)
	adc #$04                    ; $D702  ; (not seen executing)
	sta $34                     ; $D704  ; (not seen executing)
	rts                         ; $D706  ; (not seen executing)

sub_D707:
	ldx #$1F                    ; $D707  ; (not seen executing)
loc_D709:
	lda $B0,x                   ; $D709  ; (not seen executing)
	bpl loc_D710                ; $D70B  ; (not seen executing)
	jsr sub_D75F                ; $D70D  ; (not seen executing)
loc_D710:
	dex                         ; $D710  ; (not seen executing)
	bpl loc_D709                ; $D711  ; (not seen executing)
	rts                         ; $D713  ; (not seen executing)
	.byte $4C, $07, $D7, $A2, $1F, $B5, $B0, $10, $06, $20, $5F, $D7, $CA, $10, $F6, $60; $D714 unread
loc_D724:
	lda #$00                    ; $D724  ; (not seen executing)
	sta $0500,y                 ; $D726  ; (not seen executing)
	sta $0510,y                 ; $D729  ; (not seen executing)
	rts                         ; $D72C  ; (not seen executing)
loc_D72D:
	rts                         ; $D72D  ; (not seen executing)

sub_D72E:
	jsr sub_DAA9                ; $D72E  ; (not seen executing)
	lda $0730,x                 ; $D731  ; (not seen executing)
	bmi loc_D724                ; $D734  ; (not seen executing)
	cmp #$01                    ; $D736  ; (not seen executing)
	bne loc_D741                ; $D738  ; (not seen executing)
	lda a:$00A0,y               ; $D73A  ; (not seen executing)
	and #$40                    ; $D73D  ; (not seen executing)
	bne loc_D744                ; $D73F  ; (not seen executing)
loc_D741:
	jsr loc_D724                ; $D741  ; (not seen executing)
loc_D744:
	dec $0730,x                 ; $D744  ; (not seen executing)
	bne loc_D72D                ; $D747  ; (not seen executing)
	jsr sub_DAB4                ; $D749  ; (not seen executing)
	lda $05D0,x                 ; $D74C  ; (not seen executing)
	asl a                       ; $D74F  ; (not seen executing)
	tay                         ; $D750  ; (not seen executing)
	lda dat_D923,y              ; $D751  ; (not seen executing)
	sta $25                     ; $D754  ; (not seen executing)
	lda dat_D924,y              ; $D756  ; (not seen executing)
	sta $26                     ; $D759  ; (not seen executing)
	jmp ($0025)                 ; $D75B  ; (not seen executing)
loc_D75E:
	rts                         ; $D75E  ; (not seen executing)

sub_D75F:
	lda $0730,x                 ; $D75F  ; (not seen executing)
	bmi loc_D75E                ; $D762  ; (not seen executing)
	lda $05D0,x                 ; $D764  ; (not seen executing)
	asl a                       ; $D767  ; (not seen executing)
	tay                         ; $D768  ; (not seen executing)
	lda dat_D923,y              ; $D769  ; (not seen executing)
	sta $25                     ; $D76C  ; (not seen executing)
	lda dat_D924,y              ; $D76E  ; (not seen executing)
	sta $26                     ; $D771  ; (not seen executing)
	jmp ($0025)                 ; $D773  ; (not seen executing)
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
	lda $B0,x                   ; $D83E  ; (not seen executing)
	and #$20                    ; $D840  ; (not seen executing)
	bne loc_D87D                ; $D842  ; (not seen executing)
	lda $05D0,x                 ; $D844  ; (not seen executing)
	asl a                       ; $D847  ; (not seen executing)
	tay                         ; $D848  ; (not seen executing)
	lda dat_DD09,y              ; $D849  ; (not seen executing)
	clc                         ; $D84C  ; (not seen executing)
	adc #$02                    ; $D84D  ; (not seen executing)
	sta $2F                     ; $D84F  ; (not seen executing)
	lda $0630,x                 ; $D851  ; (not seen executing)
	lsr a                       ; $D854  ; (not seen executing)
	sec                         ; $D855  ; (not seen executing)
	sbc $2D                     ; $D856  ; (not seen executing)
	bpl loc_D85F                ; $D858  ; (not seen executing)
	eor #$FF                    ; $D85A  ; (not seen executing)
	clc                         ; $D85C  ; (not seen executing)
	adc #$01                    ; $D85D  ; (not seen executing)
loc_D85F:
	cmp $2F                     ; $D85F  ; (not seen executing)
	bcs loc_D87D                ; $D861  ; (not seen executing)
	lda dat_DD0A,y              ; $D863  ; (not seen executing)
	clc                         ; $D866  ; (not seen executing)
	adc #$02                    ; $D867  ; (not seen executing)
	sta $34                     ; $D869  ; (not seen executing)
	lda $06B0,x                 ; $D86B  ; (not seen executing)
	lsr a                       ; $D86E  ; (not seen executing)
	sec                         ; $D86F  ; (not seen executing)
	sbc $2E                     ; $D870  ; (not seen executing)
	bpl loc_D879                ; $D872  ; (not seen executing)
	eor #$FF                    ; $D874  ; (not seen executing)
	clc                         ; $D876  ; (not seen executing)
	adc #$01                    ; $D877  ; (not seen executing)
loc_D879:
	cmp $34                     ; $D879  ; (not seen executing)
	bcc loc_D882                ; $D87B  ; (not seen executing)
loc_D87D:
	dec $D0                     ; $D87D
	bpl loc_D838                ; $D87F
loc_D881:
	rts                         ; $D881
loc_D882:
	lda $05D0,x                 ; $D882  ; (not seen executing)
	sec                         ; $D885  ; (not seen executing)
	sbc #$25                    ; $D886  ; (not seen executing)
	bcs loc_D8BD                ; $D888  ; (not seen executing)
	bit $98                     ; $D88A  ; (not seen executing)
	bvs loc_D87D                ; $D88C  ; (not seen executing)
	lda $0730,x                 ; $D88E  ; (not seen executing)
	beq loc_D87D                ; $D891  ; (not seen executing)
	jmp loc_D896                ; $D893  ; (not seen executing)
loc_D896:
	bit $98                     ; $D896  ; (not seen executing)
	bvs loc_D8BC                ; $D898  ; (not seen executing)
	lda #$12                    ; $D89A  ; (not seen executing)
	sta $18CD                   ; $D89C  ; (not seen executing)
	ldy #$00                    ; $D89F  ; (not seen executing)
loc_D8A1:
	lda $98                     ; $D8A1  ; (not seen executing)
	ora #$04                    ; $D8A3  ; (not seen executing)
	sta $98                     ; $D8A5  ; (not seen executing)
	lda #$01                    ; $D8A7  ; (not seen executing)
	sta $9A                     ; $D8A9  ; (not seen executing)
	lda #$00                    ; $D8AB  ; (not seen executing)
	sta $0980                   ; $D8AD  ; (not seen executing)
	sta $0986                   ; $D8B0  ; (not seen executing)
	dey                         ; $D8B3  ; (not seen executing)
	bpl loc_D8A1                ; $D8B4  ; (not seen executing)
	lda $98                     ; $D8B6  ; (not seen executing)
	ora #$44                    ; $D8B8  ; (not seen executing)
	sta $98                     ; $D8BA  ; (not seen executing)
loc_D8BC:
	rts                         ; $D8BC  ; (not seen executing)
loc_D8BD:
	pha                         ; $D8BD  ; (not seen executing)
	lda #$10                    ; $D8BE  ; (not seen executing)
	sta $18CD                   ; $D8C0  ; (not seen executing)
	pla                         ; $D8C3  ; (not seen executing)
	asl a                       ; $D8C4  ; (not seen executing)
	tay                         ; $D8C5  ; (not seen executing)
	lda dat_D8D3,y              ; $D8C6  ; (not seen executing)
	sta $25                     ; $D8C9  ; (not seen executing)
	lda dat_D8D4,y              ; $D8CB  ; (not seen executing)
	sta $26                     ; $D8CE  ; (not seen executing)
	jmp ($0025)                 ; $D8D0  ; (not seen executing)
dat_D8D3:
	.byte $F1                                                     ; $D8D3 unread
dat_D8D4:
	.byte $D8, $D9, $D8, $06, $D9, $56, $B0, $AD, $92, $09, $C9, $06, $B0, $04, $EE, $92; $D8D4 unread
	.byte $09, $60, $4C, $B4, $DA, $07, $07, $07, $07, $07, $07, $63, $63, $56, $B0, $A9; $D8E4 unread
	.byte $51, $9D, $50, $07, $20, $B4, $DA, $AD, $89, $09, $C9, $0F, $F0, $03, $EE, $89; $D8F4 unread
	.byte $09, $60, $56, $B0, $A9, $00, $8D, $88, $09, $BD, $F0, $05, $C5, $93, $D0, $0C; $D904 unread
	.byte $A5, $94, $C9, $02, $D0, $03, $4C, $B4, $DA, $E6, $94, $60, $85, $93, $60; $D914 unread
dat_D923:
	.byte $91                                                     ; $D923 unread
dat_D924:
	.byte $D9, $91, $D9, $91, $D9, $91, $D9, $91, $D9, $91, $D9, $91, $D9, $91, $D9, $91; $D924 unread
	.byte $D9, $91, $D9, $91, $D9, $91, $D9, $91, $D9, $7F, $D9, $7F, $D9, $7F, $D9, $7F; $D934 unread
	.byte $D9, $91, $D9, $91, $D9, $91, $D9, $91, $D9, $91, $D9, $91, $D9, $91, $D9, $91; $D944 unread
	.byte $D9, $91, $D9, $91, $D9, $91, $D9, $91, $D9, $91, $D9, $91, $D9, $91, $D9, $91; $D954 unread
	.byte $D9, $91, $D9, $91, $D9, $91, $D9, $91, $D9, $91, $D9, $91, $D9, $91, $D9, $91; $D964 unread
	.byte $D9, $91, $D9, $91, $D9, $91, $D9, $91, $D9, $91, $D9, $A9, $00, $8D, $9B, $09; $D974 unread
	.byte $A9, $01, $8D, $9A, $09, $46, $CD, $46, $CE, $20, $91, $D9, $60, $A9, $11, $8D; $D984 unread
	.byte $CD, $18, $A9, $20, $9D, $B0, $07, $A5, $39, $4A, $4A, $29, $01, $09, $8E, $95; $D994 unread
	.byte $B0, $A9, $21, $9D, $D0, $05, $A9, $00, $9D, $F0, $05, $9D, $30, $07, $A9, $06; $D9A4 unread
	.byte $9D, $10, $07, $8A, $45, $39, $0A, $0A, $0A, $9D, $70, $07, $8A, $45, $37, $9D; $D9B4 unread
	.byte $90, $07, $EE, $8C, $09, $D0, $0D, $EE, $8D, $09, $AD, $8D, $09, $A4, $30, $39; $D9C4 unread
	.byte $0B, $DA, $F0, $20, $AD, $8C, $09, $29, $0F, $D0, $18, $AD, $8C, $09, $4A, $4A; $D9D4 unread
	.byte $4A, $4A, $29, $07, $0A, $A8, $B9, $FB, $D9, $85, $25, $B9, $FC, $D9, $85, $26; $D9E4 unread
	.byte $6C, $25, $00, $60, $4C, $2A, $DA, $81, $DA, $13, $DA, $81, $DA, $13, $DA, $81; $D9F4 unread
	.byte $DA, $13, $DA, $81, $DA, $13, $DA, $01, $00, $01, $01, $00, $00, $00, $00, $20; $DA04 unread
	.byte $9A, $DA, $30, $0E, $A9, $25, $99, $D0, $05, $A9, $00, $99, $F0, $05, $A9, $02; $DA14 unread
	.byte $10, $1D, $CE, $8C, $09, $60, $20, $9A, $DA, $30, $13, $A9, $26, $99, $D0, $05; $DA24 unread
	.byte $A9, $00, $99, $F0, $05, $A9, $23, $99, $50, $07, $A9, $02, $10, $01, $60, $85; $DA34 unread
	.byte $D0, $AD, $8E, $09, $F0, $36, $A9, $88, $05, $D0, $99, $B0, $00, $A9, $60, $99; $DA44 unread
	.byte $D0, $06, $A9, $00, $99, $50, $06, $99, $70, $06, $99, $F0, $06, $99, $10, $07; $DA54 unread
	.byte $99, $30, $07, $BD, $B0, $06, $99, $B0, $06, $BD, $30, $06, $99, $30, $06, $30; $DA64 unread
	.byte $05, $18, $69, $18, $D0, $03, $38, $E9, $18, $99, $70, $07, $60, $20, $9A, $DA; $DA74 unread
	.byte $30, $13, $A9, $27, $99, $D0, $05, $A5, $93, $99, $F0, $05, $A9, $14, $99, $50; $DA84 unread
	.byte $07, $A9, $02, $10, $AA, $60, $A4, $8A, $30, $0A, $B9, $B0, $00, $10, $03, $88; $DA94 unread
	.byte $10, $F8, $84, $8A, $60                                 ; $DAA4 unread

sub_DAA9:
	lda $099B                   ; $DAA9  ; (not seen executing)
	beq loc_DAB3                ; $DAAC  ; (not seen executing)
	lda #$03                    ; $DAAE  ; (not seen executing)
	sta $099C                   ; $DAB0  ; (not seen executing)
loc_DAB3:
	rts                         ; $DAB3  ; (not seen executing)

sub_DAB4:
	lda $0750,x                 ; $DAB4  ; (not seen executing)
	and #$0F                    ; $DAB7  ; (not seen executing)
	sta $25                     ; $DAB9  ; (not seen executing)
	lda $0750,x                 ; $DABB  ; (not seen executing)
	lsr a                       ; $DABE  ; (not seen executing)
	lsr a                       ; $DABF  ; (not seen executing)
	lsr a                       ; $DAC0  ; (not seen executing)
	lsr a                       ; $DAC1  ; (not seen executing)
	sta $26                     ; $DAC2  ; (not seen executing)
	txa                         ; $DAC4  ; (not seen executing)
	pha                         ; $DAC5  ; (not seen executing)
	lda $099E                   ; $DAC6  ; (not seen executing)
	cmp #$01                    ; $DAC9  ; (not seen executing)
	beq loc_DAD3                ; $DACB  ; (not seen executing)
	jsr sub_DAF9                ; $DACD  ; (not seen executing)
	pla                         ; $DAD0  ; (not seen executing)
	tax                         ; $DAD1  ; (not seen executing)
	rts                         ; $DAD2  ; (not seen executing)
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
	ldx $25                     ; $DAF9  ; (not seen executing)
	lda $26                     ; $DAFB  ; (not seen executing)
loc_DAFD:
	clc                         ; $DAFD  ; (not seen executing)
	adc $1201,x                 ; $DAFE  ; (not seen executing)
	sta $1201,x                 ; $DB01  ; (not seen executing)
	cmp #$0A                    ; $DB04  ; (not seen executing)
	bcc loc_DB1C                ; $DB06  ; (not seen executing)
	sbc #$0A                    ; $DB08  ; (not seen executing)
	sta $1201,x                 ; $DB0A  ; (not seen executing)
	lda #$01                    ; $DB0D  ; (not seen executing)
	inx                         ; $DB0F  ; (not seen executing)
	cpx #$07                    ; $DB10  ; (not seen executing)
	bne loc_DAFD                ; $DB12  ; (not seen executing)
	lda #$09                    ; $DB14  ; (not seen executing)
loc_DB16:
	sta $1200,x                 ; $DB16  ; (not seen executing)
	dex                         ; $DB19  ; (not seen executing)
	bne loc_DB16                ; $DB1A  ; (not seen executing)
loc_DB1C:
	rts                         ; $DB1C  ; (not seen executing)

sub_DB1D:
	lda $98                     ; $DB1D
	bmi loc_DB22                ; $DB1F
	rts                         ; $DB21  ; (not seen executing)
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
	txa                         ; $DB3B  ; (not seen executing)
	pha                         ; $DB3C  ; (not seen executing)
	ldx $07F0,y                 ; $DB3D  ; (not seen executing)
	lda dat_DB87,x              ; $DB40  ; (not seen executing)
	clc                         ; $DB43  ; (not seen executing)
	adc $2F                     ; $DB44  ; (not seen executing)
	sta $25                     ; $DB46  ; (not seen executing)
	lda dat_DB90,x              ; $DB48  ; (not seen executing)
	clc                         ; $DB4B  ; (not seen executing)
	adc $34                     ; $DB4C  ; (not seen executing)
	sta $26                     ; $DB4E  ; (not seen executing)
	pla                         ; $DB50  ; (not seen executing)
	tax                         ; $DB51  ; (not seen executing)
	lda $08D0,y                 ; $DB52  ; (not seen executing)
	sec                         ; $DB55  ; (not seen executing)
	sbc $2D                     ; $DB56  ; (not seen executing)
	bpl loc_DB5F                ; $DB58  ; (not seen executing)
	eor #$FF                    ; $DB5A  ; (not seen executing)
	clc                         ; $DB5C  ; (not seen executing)
	adc #$01                    ; $DB5D  ; (not seen executing)
loc_DB5F:
	cmp $25                     ; $DB5F  ; (not seen executing)
	bcs loc_DB80                ; $DB61  ; (not seen executing)
	lda $0850,y                 ; $DB63  ; (not seen executing)
	sec                         ; $DB66  ; (not seen executing)
	sbc $2E                     ; $DB67  ; (not seen executing)
	bpl loc_DB70                ; $DB69  ; (not seen executing)
	eor #$FF                    ; $DB6B  ; (not seen executing)
	clc                         ; $DB6D  ; (not seen executing)
	adc #$01                    ; $DB6E  ; (not seen executing)
loc_DB70:
	cmp $26                     ; $DB70  ; (not seen executing)
	bcs loc_DB80                ; $DB72  ; (not seen executing)
	lda $07D0,y                 ; $DB74  ; (not seen executing)
	asl a                       ; $DB77  ; (not seen executing)
	bmi loc_DB80                ; $DB78  ; (not seen executing)
	sta $07D0,y                 ; $DB7A  ; (not seen executing)
	jsr loc_D896                ; $DB7D  ; (not seen executing)
loc_DB80:
	dey                         ; $DB80
	bpl loc_DB36                ; $DB81
	rts                         ; $DB83
	.byte $4C, $96, $D8                                           ; $DB84 unread
dat_DB87:
	.byte $04, $04, $04, $04, $08, $08, $04, $04, $04             ; $DB87 unread
dat_DB90:
	.byte $04, $04, $08, $08, $08, $08, $04, $04, $04             ; $DB90 unread

NMI_Handler:
	php                         ; $DB99
	pha                         ; $DB9A
	txa                         ; $DB9B
	pha                         ; $DB9C
	tya                         ; $DB9D
	pha                         ; $DB9E
	lda $09A1                   ; $DB9F
	sta $4035                   ; $DBA2
	lda $09A0                   ; $DBA5
	sta $4034                   ; $DBA8
	lda $2002                   ; $DBAB
	lda #$01                    ; $DBAE
	sta $2008                   ; $DBB0
	lda $DF                     ; $DBB3
	and #$7F                    ; $DBB5
	sta $2000                   ; $DBB7
	lda $0998                   ; $DBBA
	bpl loc_DBD8                ; $DBBD
	jsr sub_DBFB                ; $DBBF
	jsr sub_C472                ; $DBC2
	jsr sub_DC53                ; $DBC5
	jsr sub_E000                ; $DBC8
	lda #$02                    ; $DBCB
	sta $4014                   ; $DBCD
	lda $0998                   ; $DBD0
	and #$7F                    ; $DBD3
	sta $0998                   ; $DBD5
loc_DBD8:
	lda $DF                     ; $DBD8
	and #$A0                    ; $DBDA
	sta $2000                   ; $DBDC
	lda $60                     ; $DBDF
	sta $2005                   ; $DBE1
	lda $62                     ; $DBE4
	sta $2005                   ; $DBE6
	lda #$1E                    ; $DBE9
	sta $2001                   ; $DBEB
	jsr sub_E5D6                ; $DBEE
	inc $0999                   ; $DBF1
	pla                         ; $DBF4
	tay                         ; $DBF5
	pla                         ; $DBF6
	tax                         ; $DBF7
	pla                         ; $DBF8
	plp                         ; $DBF9
	rti                         ; $DBFA

sub_DBFB:
	lda $0996                   ; $DBFB
	cmp #$01                    ; $DBFE
	beq loc_DC03                ; $DC00
	rts                         ; $DC02
loc_DC03:
	lda #$00                    ; $DC03
	sta $0996                   ; $DC05
	lda $41                     ; $DC08
	lsr a                       ; $DC0A
	lsr a                       ; $DC0B
	pha                         ; $DC0C
	lda $09A6                   ; $DC0D
	lsr a                       ; $DC10
	lsr a                       ; $DC11
	lsr a                       ; $DC12
	sta $46                     ; $DC13
	pla                         ; $DC15
	clc                         ; $DC16
	adc $46                     ; $DC17
	sta $4049                   ; $DC19
	lda #$C0                    ; $DC1C
	sta $4048                   ; $DC1E
	rts                         ; $DC21

sub_DC22:
	lda $30                     ; $DC22
	asl a                       ; $DC24
	tay                         ; $DC25
	lda dat_DC34,y              ; $DC26
	sta $12                     ; $DC29
	lda dat_DC35,y              ; $DC2B
	sta $13                     ; $DC2E
	jsr sub_C6C6                ; $DC30
	rts                         ; $DC33
dat_DC34:
	.byte $3C                                                     ; $DC34 read
dat_DC35:
	.byte $DC                                                     ; $DC35 read
	.byte $3C, $DC, $3C, $DC, $3C, $DC                            ; $DC36 unread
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

sub_DC53:
	lda #$40                    ; $DC53
	sta $404A                   ; $DC55
	lda #$03                    ; $DC58
	sta $404B                   ; $DC5A
	lda #$40                    ; $DC5D
	sta $404C                   ; $DC5F
	lda #$20                    ; $DC62
	sta $404D                   ; $DC64
	lda #$3F                    ; $DC67
	sta $404E                   ; $DC69
	lda #$00                    ; $DC6C
	sta $404F                   ; $DC6E
	lda #$E0                    ; $DC71
	sta $4048                   ; $DC73
	rts                         ; $DC76
	.byte $60, $A5, $30, $C9, $06, $D0, $0A, $8A, $0A, $0A, $0A, $45, $37, $A0, $04, $D0; $DC77 unread
	.byte $06, $60, $A0, $03, $BD, $90, $07, $20, $D6, $D2, $98, $48, $BD, $B0, $06, $C9; $DC87 unread
	.byte $CE, $B0, $0B, $20, $A8, $DC, $30, $06, $20, $D1, $DC, $20, $E6, $DC, $68, $A8; $DC97 unread
	.byte $60, $A4, $8C, $30, $0A, $B9, $D0, $07, $10, $03, $88, $10, $F8, $84, $8C, $60; $DCA7 unread
	.byte $A4, $8C, $30, $15, $85, $D0, $B9, $D0, $07, $30, $0B, $98, $A4, $D0, $99, $70; $DCB7 unread
	.byte $09, $A8, $C6, $D0, $F0, $03, $88, $10, $ED, $60, $A5, $25, $99, $F0, $08, $A5; $DCC7 unread
	.byte $26, $99, $10, $09, $A5, $27, $99, $70, $08, $A5, $28, $99, $90, $08, $60, $BD; $DCD7 unread
	.byte $30, $06, $99, $D0, $08, $BD, $B0, $06, $99, $50, $08, $A9, $8E, $99, $D0, $07; $DCE7 unread
	.byte $A9, $00, $99, $F0, $07, $99, $10, $08, $99, $B0, $08, $99, $30, $08, $99, $30; $DCF7 unread
	.byte $09, $60                                                ; $DD07 unread
dat_DD09:
	.byte $08                                                     ; $DD09 unread
dat_DD0A:
	.byte $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $10, $08, $08, $08, $08, $08; $DD0A unread
	.byte $08, $08, $08, $08, $08, $0C, $0C, $0C, $08, $08, $08, $08, $08, $08, $08, $08; $DD1A unread
	.byte $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08; $DD2A unread
	.byte $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08; $DD3A unread
	.byte $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08; $DD4A unread
	.byte $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $08, $00; $DD5A unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DD6A unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DD7A unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DD8A unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DD9A unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DDAA unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DDBA unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DDCA unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DDDA unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DDEA unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DDFA unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DE0A unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DE1A unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DE2A unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DE3A unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DE4A unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DE5A unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DE6A unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DE7A unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DE8A unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DE9A unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DEAA unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DEBA unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DECA unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DEDA unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DEEA unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DEFA unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DF0A unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DF1A unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DF2A unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DF3A unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DF4A unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DF5A unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DF6A unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DF7A unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DF8A unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DF9A unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DFAA unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DFBA unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DFCA unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DFDA unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $DFEA unread
	.byte $00, $00, $00, $00, $00, $00                            ; $DFFA unread

; ROM chunk $06  file offset $06010-$0700F  mapped at $E000-$EFFF
; fixed bank (4K slot $E000 is never switched)
; coverage: 1300 code bytes (1040 seen executing), 64 data bytes read, 516 gfx, 2218 never touched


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
	lda ($16),y                 ; $E010
	lsr a                       ; $E012
	lsr a                       ; $E013
	nop                         ; $E014
	nop                         ; $E015
	nop                         ; $E016
	iny                         ; $E017
	lda ($16),y                 ; $E018
	sta $404A                   ; $E01A
	iny                         ; $E01D
	lda ($16),y                 ; $E01E
	sta $404B                   ; $E020
	iny                         ; $E023
	lda ($16),y                 ; $E024
	sta $404C                   ; $E026
	iny                         ; $E029
	lda ($16),y                 ; $E02A
	sta $404D                   ; $E02C
	iny                         ; $E02F
	lda ($16),y                 ; $E030
	sta $404E                   ; $E032
	iny                         ; $E035
	lda ($16),y                 ; $E036
	sta $404F                   ; $E038
	lda #$C0                    ; $E03B
	sta $4048                   ; $E03D
	rts                         ; $E040

sub_E041:
	lda #$10                    ; $E041
	sta $16                     ; $E043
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
	lda dat_E118,y              ; $E104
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
	.byte $05                                                     ; $E117 read
dat_E118:
	.byte $A9                                                     ; $E118 read
	.byte $06, $A9, $07, $A9, $08, $A9, $09, $A9, $0A, $A9, $0B, $A9, $0C, $A9, $0D, $A9; $E119 unread
	.byte $0E, $A9                                                ; $E129 unread

sub_E12B:
	lda $0992                   ; $E12B
	bpl loc_E134                ; $E12E
	jsr sub_E16B                ; $E130  ; (not seen executing)
	rts                         ; $E133  ; (not seen executing)
loc_E134:
	lda $0992                   ; $E134
	bne loc_E13D                ; $E137
	jsr sub_E16B                ; $E139  ; (not seen executing)
	rts                         ; $E13C  ; (not seen executing)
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
	cpy $0992                   ; $E151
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
	ldy #$00                    ; $E16B  ; (not seen executing)
	ldx #$00                    ; $E16D  ; (not seen executing)
loc_E16F:
	inx                         ; $E16F  ; (not seen executing)
	lda #$00                    ; $E170  ; (not seen executing)
	sta $1100,x                 ; $E172  ; (not seen executing)
	inx                         ; $E175  ; (not seen executing)
	lda #$09                    ; $E176  ; (not seen executing)
	sta $1100,x                 ; $E178  ; (not seen executing)
	iny                         ; $E17B  ; (not seen executing)
	cpy #$06                    ; $E17C  ; (not seen executing)
	bne loc_E16F                ; $E17E  ; (not seen executing)
	rts                         ; $E180  ; (not seen executing)
	.byte $03, $A9                                                ; $E181 unread

sub_E183:
	lda #$20                    ; $E183
	sta $16                     ; $E185
	lda #$11                    ; $E187
	sta $17                     ; $E189
	jsr sub_E00E                ; $E18B
	rts                         ; $E18E

sub_E18F:
	jsr sub_E12B                ; $E18F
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
	sta $16                     ; $E1F5
	lda #$E4                    ; $E1F7
	sta $17                     ; $E1F9
	jsr sub_FA38                ; $E1FB
	rts                         ; $E1FE

sub_E1FF:
	lda $099D                   ; $E1FF
	bne loc_E210                ; $E202
	lda #$5C                    ; $E204
	sta $16                     ; $E206
	lda #$E3                    ; $E208
	sta $17                     ; $E20A
	jsr sub_FA38                ; $E20C
	rts                         ; $E20F
loc_E210:
	lda #$A4                    ; $E210  ; (not seen executing)
	sta $16                     ; $E212  ; (not seen executing)
	lda #$E4                    ; $E214  ; (not seen executing)
	sta $17                     ; $E216  ; (not seen executing)
	jsr sub_FA38                ; $E218  ; (not seen executing)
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
	sta $2000                   ; $E4BB
	sta $2001                   ; $E4BE
	sta $2005                   ; $E4C1
	sta $2005                   ; $E4C4
	sta $2008                   ; $E4C7
	sta $4016                   ; $E4CA
	sta $4034                   ; $E4CD
	ldx #$02                    ; $E4D0
loc_E4D2:
	lda $2002                   ; $E4D2
	bpl loc_E4D2                ; $E4D5
loc_E4D7:
	lda $2002                   ; $E4D7
	bmi loc_E4D7                ; $E4DA
	dex                         ; $E4DC
	bne loc_E4D2                ; $E4DD
	lda #$65                    ; $E4DF
	sta $4031                   ; $E4E1
	lda #$76                    ; $E4E4
	sta $4031                   ; $E4E6
	lda #$80                    ; $E4E9
	sta $4020                   ; $E4EB
	lda #$01                    ; $E4EE
	sta $2008                   ; $E4F0
	ldx #$00                    ; $E4F3
loc_E4F5:
	lda #$0F                    ; $E4F5
	sta $2040,x                 ; $E4F7
	inx                         ; $E4FA
	cpx #$40                    ; $E4FB
	bne loc_E4F5                ; $E4FD
	lda #$1E                    ; $E4FF
	sta $2001                   ; $E501
	ldx #$00                    ; $E504
	lda #$00                    ; $E506
loc_E508:
	sta $00,x                   ; $E508
	sta $0100,x                 ; $E50A
	sta $0200,x                 ; $E50D
	sta $0300,x                 ; $E510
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
	lda $4040                   ; $E56C
	sta $09A6                   ; $E56F
	jsr sub_F7AA                ; $E572
loc_E575:
	lda #$00                    ; $E575
	sta $2000                   ; $E577
	sta $099E                   ; $E57A
	lda #$00                    ; $E57D
	sta $44                     ; $E57F
	jsr sub_C000                ; $E581
	jsr sub_ED2A                ; $E584
	bcs loc_E575                ; $E587
	jmp loc_C0B4                ; $E589

IRQ_Handler:
	php                         ; $E58C  ; (not seen executing)
	pha                         ; $E58D  ; (not seen executing)
	txa                         ; $E58E  ; (not seen executing)
	pha                         ; $E58F  ; (not seen executing)
	tya                         ; $E590  ; (not seen executing)
	pha                         ; $E591  ; (not seen executing)
	nop                         ; $E592  ; (not seen executing)
	nop                         ; $E593  ; (not seen executing)
	nop                         ; $E594  ; (not seen executing)
	nop                         ; $E595  ; (not seen executing)
	nop                         ; $E596  ; (not seen executing)
	nop                         ; $E597  ; (not seen executing)
	nop                         ; $E598  ; (not seen executing)
	nop                         ; $E599  ; (not seen executing)
	nop                         ; $E59A  ; (not seen executing)
	nop                         ; $E59B  ; (not seen executing)
	nop                         ; $E59C  ; (not seen executing)
	nop                         ; $E59D  ; (not seen executing)
	nop                         ; $E59E  ; (not seen executing)
	nop                         ; $E59F  ; (not seen executing)
	nop                         ; $E5A0  ; (not seen executing)
	nop                         ; $E5A1  ; (not seen executing)
	nop                         ; $E5A2  ; (not seen executing)
	nop                         ; $E5A3  ; (not seen executing)
	lda #$FF                    ; $E5A4  ; (not seen executing)
	sta $4032                   ; $E5A6  ; (not seen executing)
	lda #$0E                    ; $E5A9  ; (not seen executing)
	sta $2001                   ; $E5AB  ; (not seen executing)
	lda #$00                    ; $E5AE  ; (not seen executing)
	sta $2005                   ; $E5B0  ; (not seen executing)
	sta $2005                   ; $E5B3  ; (not seen executing)
	lda #$08                    ; $E5B6  ; (not seen executing)
	sta $2006                   ; $E5B8  ; (not seen executing)
	lda #$00                    ; $E5BB  ; (not seen executing)
	sta $2006                   ; $E5BD  ; (not seen executing)
	lda #$00                    ; $E5C0  ; (not seen executing)
	sta $2008                   ; $E5C2  ; (not seen executing)
	lda #$A2                    ; $E5C5  ; (not seen executing)
	lda $2000                   ; $E5C7  ; (not seen executing)
	lda #$7F                    ; $E5CA  ; (not seen executing)
	sta $4032                   ; $E5CC  ; (not seen executing)
	pla                         ; $E5CF  ; (not seen executing)
	tay                         ; $E5D0  ; (not seen executing)
	pla                         ; $E5D1  ; (not seen executing)
	tax                         ; $E5D2  ; (not seen executing)
	pla                         ; $E5D3  ; (not seen executing)
	plp                         ; $E5D4  ; (not seen executing)
	rti                         ; $E5D5  ; (not seen executing)

sub_E5D6:
	lda $40                     ; $E5D6
	pha                         ; $E5D8
	lda #$01                    ; $E5D9
	jsr loc_FD0D                ; $E5DB
	jsr $8CB5                   ; $E5DE
	pla                         ; $E5E1
	sta $40                     ; $E5E2
	jsr loc_FD0D                ; $E5E4
	rts                         ; $E5E7
	.byte $A9, $00, $8D, $06, $20, $A9, $00, $8D, $06, $20, $A2, $00, $A0, $00, $A9, $00; $E5E8 unread
	.byte $8D, $07, $20, $C8, $D0, $F8, $E8, $D0, $F5, $60        ; $E5F8 unread
	lda $1002                   ; $E602
	lda #$02                    ; $E605
	sta $0380                   ; $E607
	lda #$00                    ; $E60A
	sta $2005                   ; $E60C
	sta $2005                   ; $E60F
	lda #$20                    ; $E612
	sta $2000                   ; $E614
	lda #$01                    ; $E617
	sta $2008                   ; $E619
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
	lda $44                     ; $E639
	asl a                       ; $E63B
	tay                         ; $E63C
	lda dat_E64A,y              ; $E63D
	sta $16                     ; $E640
	lda dat_E64B,y              ; $E642
	sta $17                     ; $E645
	jmp ($0016)                 ; $E647
dat_E64A:
	.byte $50                                                     ; $E64A read
dat_E64B:
	.byte $E6                                                     ; $E64B read
	.byte $7C, $E6, $D2, $E6                                      ; $E64C unread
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
	.byte $A9, $00, $8D, $A2, $09, $20, $77, $E8, $20, $3F, $E8, $20, $1A, $E8, $20, $0C; $E67C unread
	.byte $E9, $20, $97, $E6, $20, $9D, $E9, $20, $D6, $E7, $60, $AD, $34, $13, $C9, $01; $E68C unread
	.byte $F0, $01, $60, $A9, $80, $85, $B0, $A9, $29, $8D, $D0, $05, $A9, $00, $8D, $F0; $E69C unread
	.byte $05, $A9, $00, $8D, $50, $06, $8D, $70, $06, $8D, $D0, $06, $8D, $F0, $06, $8D; $E6AC unread
	.byte $10, $06, $8D, $90, $06, $A9, $44, $8D, $30, $06, $A9, $00, $8D, $70, $07, $8D; $E6BC unread
	.byte $90, $07, $8D, $B0, $07, $60, $60                       ; $E6CC unread
loc_E6D3:
	jsr sub_F914                ; $E6D3
	jsr sub_E7BC                ; $E6D6
	lda #$02                    ; $E6D9
	sta $4014                   ; $E6DB
	lda #$01                    ; $E6DE
	sta $2008                   ; $E6E0
	lda #$00                    ; $E6E3
	sta $2005                   ; $E6E5
	sta $2005                   ; $E6E8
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
	sta $55                     ; $E702
	jsr sub_F7C0                ; $E704
	jsr sub_E77A                ; $E707
	jsr sub_F897                ; $E70A
	lda $09A2                   ; $E70D
	beq loc_E6D3                ; $E710
	lda #$00                    ; $E712
	sta $09A2                   ; $E714
	lda #$02                    ; $E717
	sta $4014                   ; $E719
	lda #$FE                    ; $E71C
	sta $18CD                   ; $E71E
	jsr sub_E5D6                ; $E721
	rts                         ; $E724

sub_E725:
	ldx $099E                   ; $E725
	lda $47,x                   ; $E728
	and #$01                    ; $E72A
	beq loc_E731                ; $E72C
	jsr sub_E80C                ; $E72E  ; (not seen executing)
loc_E731:
	ldx $099E                   ; $E731
	lda $47,x                   ; $E734
	and #$02                    ; $E736
	beq loc_E73D                ; $E738
	jsr sub_E80D                ; $E73A  ; (not seen executing)
loc_E73D:
	ldx $099E                   ; $E73D
	lda $47,x                   ; $E740
	and #$04                    ; $E742
	beq loc_E749                ; $E744
	jsr sub_E814                ; $E746  ; (not seen executing)
loc_E749:
	ldx $099E                   ; $E749
	lda $47,x                   ; $E74C
	and #$08                    ; $E74E
	beq loc_E755                ; $E750
	jsr sub_E80E                ; $E752  ; (not seen executing)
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
	jsr sub_E789                ; $E776  ; (not seen executing)
loc_E779:
	rts                         ; $E779

sub_E77A:
	lda #$00                    ; $E77A
	sta $55                     ; $E77C
	lda #$00                    ; $E77E
	jsr loc_FD0D                ; $E780
	ldx #$00                    ; $E783
	jsr $8859                   ; $E785
	rts                         ; $E788

sub_E789:
	rts                         ; $E789  ; (not seen executing)

sub_E78A:
	lda $44                     ; $E78A
	asl a                       ; $E78C
	tay                         ; $E78D
	lda dat_E79B,y              ; $E78E
	sta $16                     ; $E791
	lda dat_E79C,y              ; $E793
	sta $17                     ; $E796
	jmp ($0016)                 ; $E798
dat_E79B:
	.byte $A1                                                     ; $E79B read
dat_E79C:
	.byte $E7                                                     ; $E79C read
	.byte $A7, $E7, $A1, $E7                                      ; $E79D unread
	lda #$01                    ; $E7A1
	sta $09A2                   ; $E7A3
	rts                         ; $E7A6
	.byte $AD, $34, $13, $C9, $01, $D0, $08, $AD, $B0, $07, $C9, $03, $F0, $01, $60, $A9; $E7A7 unread
	.byte $01, $8D, $A2, $09, $60                                 ; $E7B7 unread

sub_E7BC:
	lda $44                     ; $E7BC
	asl a                       ; $E7BE
	tay                         ; $E7BF
	lda dat_E7CD,y              ; $E7C0
	sta $25                     ; $E7C3
	lda dat_E7CE,y              ; $E7C5
	sta $26                     ; $E7C8
	jmp ($0025)                 ; $E7CA
dat_E7CD:
	.byte $D3                                                     ; $E7CD read
dat_E7CE:
	.byte $E7                                                     ; $E7CE read
	.byte $D6, $E7, $BB, $E7                                      ; $E7CF unread
	jmp loc_EC08                ; $E7D3
	.byte $A9, $00, $48, $AD, $A6, $09, $4A, $4A, $4A, $85, $46, $68, $18, $65, $46, $8D; $E7D6 unread
	.byte $49, $40, $A9, $00, $8D, $4A, $40, $A9, $14, $8D, $4B, $40, $A9, $00, $8D, $4C; $E7E6 unread
	.byte $40, $A9, $22, $8D, $4D, $40, $A9, $FF, $8D, $4E, $40, $A9, $02, $8D, $4F, $40; $E7F6 unread
	.byte $A9, $C0, $8D, $48, $40, $60                            ; $E806 unread

sub_E80C:
	rts                         ; $E80C  ; (not seen executing)

sub_E80D:
	rts                         ; $E80D  ; (not seen executing)

sub_E80E:
	lda #$14                    ; $E80E  ; (not seen executing)
	sta $18CD                   ; $E810  ; (not seen executing)
	rts                         ; $E813  ; (not seen executing)

sub_E814:
	lda #$14                    ; $E814  ; (not seen executing)
	sta $18CD                   ; $E816  ; (not seen executing)
	rts                         ; $E819  ; (not seen executing)
	.byte $A9, $07, $8D, $30, $13, $8D, $35, $13, $A9, $0A, $8D, $31, $13, $A9, $03, $8D; $E81A unread
	.byte $32, $13, $A9, $07, $8D, $33, $13, $A9, $00, $8D, $34, $13, $A9, $00, $8D, $36; $E82A unread
	.byte $13, $20, $95, $ED, $60, $A0, $3C, $A9, $FF, $99, $50, $13, $C8, $A9, $00, $99; $E83A unread
	.byte $50, $13, $C8, $99, $50, $13, $AD, $9E, $09, $F0, $04, $20, $68, $E8, $60, $A2; $E84A unread
	.byte $06, $A0, $3F, $BD, $00, $12, $99, $50, $13, $C8, $CA, $D0, $F6, $60, $A2, $06; $E85A unread
	.byte $A0, $3F, $BD, $08, $12, $99, $50, $13, $C8, $CA, $D0, $F6, $60, $AD, $45, $13; $E86A unread
	.byte $F0, $04, $20, $DC, $E8, $60, $A9, $01, $8D, $45, $13, $A0, $00, $B9, $96, $E8; $E87A unread
	.byte $99, $50, $13, $C8, $C0, $46, $D0, $F5, $20, $DC, $E8, $60, $19, $17, $07, $00; $E88A unread
	.byte $00, $01, $00, $00, $00, $00, $19, $17, $07, $00, $00, $01, $01, $00, $00, $00; $E89A unread
	.byte $19, $17, $07, $00, $00, $01, $01, $01, $01, $00, $19, $17, $07, $00, $00, $01; $E8AA unread
	.byte $01, $01, $01, $01, $19, $17, $07, $00, $00, $01, $01, $02, $00, $00, $19, $17; $E8BA unread
	.byte $07, $00, $00, $01, $01, $03, $00, $00, $FF, $00, $00, $00, $00, $00, $00, $00; $E8CA unread
	.byte $00, $00, $A9, $04, $85, $16, $A9, $E9, $85, $17, $20, $89, $FA, $A5, $41, $4A; $E8DA unread
	.byte $4A, $48, $AD, $A6, $09, $4A, $4A, $4A, $85, $46, $68, $18, $65, $46, $8D, $49; $E8EA unread
	.byte $40, $A9, $E0, $8D, $48, $40, $20, $14, $F9, $60, $09, $DE, $89, $00, $14, $00; $E8FA unread
	.byte $03, $FF, $A9, $07, $8D, $30, $13, $8D, $35, $13, $A9, $0A, $8D, $31, $13, $A9; $E90A unread
	.byte $03, $8D, $32, $13, $A9, $07, $8D, $33, $13, $A9, $00, $8D, $34, $13, $A9, $00; $E91A unread
	.byte $8D, $36, $13, $4C, $30, $E9, $A9, $50, $85, $10, $A9, $13, $85, $11, $A0, $00; $E92A unread
	.byte $B1, $10, $C9, $FF, $D0, $04, $20, $62, $E9, $60, $A5, $10, $18, $6D, $31, $13; $E93A unread
	.byte $85, $10, $A5, $11, $69, $00, $85, $11, $CE, $35, $13, $AD, $35, $13, $C9, $01; $E94A unread
	.byte $D0, $DC, $A9, $00, $8D, $34, $13, $60, $A9, $50, $85, $42, $A9, $13, $85, $43; $E95A unread
	.byte $AD, $30, $13, $38, $ED, $35, $13, $48, $0A, $0A, $0A, $0A, $18, $69, $48, $8D; $E96A unread
	.byte $B0, $06, $68, $AA, $F0, $08, $A9, $00, $18, $69, $0A, $CA, $D0, $FA, $85, $26; $E97A unread
	.byte $A5, $42, $18, $65, $26, $85, $42, $A5, $43, $69, $00, $85, $43, $A9, $01, $8D; $E98A unread
	.byte $34, $13, $60, $A9, $10, $85, $14, $A9, $14, $85, $15, $A9, $50, $85, $10, $A9; $E99A unread
	.byte $13, $85, $11, $A5, $14, $85, $16, $A5, $15, $85, $17, $A5, $10, $85, $12, $A5; $E9AA unread
	.byte $11, $85, $13, $8A, $48, $20, $E7, $E9, $20, $18, $EA, $68, $AA, $A5, $14, $18; $E9BA unread
	.byte $69, $80, $85, $14, $A5, $15, $69, $00, $85, $15, $A5, $10, $18, $69, $0A, $85; $E9CA unread
	.byte $10, $A5, $11, $69, $00, $85, $11, $E8, $E0, $07, $D0, $C7, $60, $A0, $00, $B1; $E9DA unread
	.byte $12, $C9, $FF, $D0, $04, $20, $06, $EA, $60, $AA, $20, $B3, $EA, $C8, $B1, $12; $E9EA unread
	.byte $AA, $20, $B3, $EA, $C8, $B1, $12, $AA, $20, $B3, $EA, $60, $A2, $00, $20, $B3; $E9FA unread
	.byte $EA, $C8, $A2, $00, $20, $B3, $EA, $C8, $A2, $00, $20, $B3, $EA, $60, $C8, $B1; $EA0A unread
	.byte $12, $AA, $20, $4A, $EA, $C8, $B1, $12, $AA, $20, $4A, $EA, $C8, $B1, $12, $AA; $EA1A unread
	.byte $20, $4A, $EA, $C8, $B1, $12, $AA, $20, $4A, $EA, $C8, $B1, $12, $AA, $20, $4A; $EA2A unread
	.byte $EA, $C8, $B1, $12, $AA, $20, $4A, $EA, $C8, $B1, $12, $AA, $20, $4A, $EA, $60; $EA3A unread
	.byte $98, $48, $8A, $0A, $0A, $A8, $B9, $8B, $EA, $85, $25, $B9, $8C, $EA, $85, $26; $EA4A unread
	.byte $B9, $8D, $EA, $85, $27, $B9, $8E, $EA, $85, $28, $68, $A8, $48, $0A, $18, $69; $EA5A unread
	.byte $10, $A8, $A5, $25, $91, $16, $C8, $A5, $26, $91, $16, $68, $A8, $48, $0A, $69; $EA6A unread
	.byte $10, $18, $69, $40, $A8, $A5, $27, $91, $16, $C8, $A5, $28, $91, $16, $68, $A8; $EA7A unread
	.byte $60, $09, $08, $10, $08, $01, $08, $0A, $08, $02, $08, $0B, $08, $03, $08, $0C; $EA8A unread
	.byte $08, $04, $08, $0D, $08, $05, $08, $0C, $08, $06, $08, $0E, $08, $07, $08, $0F; $EA9A unread
	.byte $08, $08, $08, $10, $08, $09, $08, $11, $08, $98, $48, $8A, $0A, $A8, $B9, $F4; $EAAA unread
	.byte $EA, $85, $25, $B9, $F5, $EA, $85, $26, $68, $A8, $48, $8A, $0A, $A8, $B9, $2A; $EABA unread
	.byte $EB, $85, $27, $B9, $2B, $EB, $85, $28, $68, $A8, $48, $0A, $A8, $A5, $25, $91; $EACA unread
	.byte $16, $C8, $A5, $26, $91, $16, $68, $A8, $48, $0A, $18, $69, $40, $A8, $A5, $27; $EADA unread
	.byte $91, $16, $C8, $A5, $28, $91, $16, $68, $A8, $60, $13, $B8, $14, $B8, $15, $B8; $EAEA unread
	.byte $16, $B8, $17, $B8, $17, $B8, $15, $B8, $18, $B8, $19, $B8, $1A, $B8, $1B, $B8; $EAFA unread
	.byte $1C, $B8, $1D, $B8, $1E, $B8, $1F, $B8, $14, $B8, $1F, $B8, $14, $B8, $20, $B8; $EB0A unread
	.byte $19, $B8, $21, $B8, $22, $B8, $23, $B8, $24, $B8, $25, $B8, $26, $B8, $00, $08; $EB1A unread
	.byte $27, $B8, $28, $B8, $29, $B8, $2A, $B8, $2B, $B8, $2C, $B8, $2D, $B8, $27, $B8; $EB2A unread
	.byte $2E, $B8, $2F, $B8, $30, $B8, $2B, $B8, $31, $B8, $32, $B8, $33, $B8, $2C, $B8; $EB3A unread
	.byte $34, $B8, $30, $B8, $2F, $B8, $35, $B8, $36, $B8, $37, $B8, $38, $B8, $39, $B8; $EB4A unread
	.byte $35, $B8, $3A, $B8, $00, $08                            ; $EB5A unread
	.incbin "gfx/bank_06.bin", $0B60, $0080          ; $EB60-$EBDF gfx
loc_EBE0:
	ldy #$00                    ; $EBE0
loc_EBE2:
	lda ($16),y                 ; $EBE2
	cmp #$FF                    ; $EBE4
	bne loc_EBE9                ; $EBE6
	rts                         ; $EBE8
loc_EBE9:
	jsr sub_FA92                ; $EBE9
	lda $41                     ; $EBEC
	lsr a                       ; $EBEE
	lsr a                       ; $EBEF
	pha                         ; $EBF0
	lda $09A6                   ; $EBF1
	lsr a                       ; $EBF4
	lsr a                       ; $EBF5
	lsr a                       ; $EBF6
	sta $46                     ; $EBF7
	pla                         ; $EBF9
	clc                         ; $EBFA
	adc $46                     ; $EBFB
	sta $4049                   ; $EBFD
	lda #$C0                    ; $EC00
	sta $4048                   ; $EC02
	jmp loc_EBE2                ; $EC05
loc_EC08:
	lda $07B0                   ; $EC08
	asl a                       ; $EC0B
	tay                         ; $EC0C
	lda dat_EC1A,y              ; $EC0D
	sta $16                     ; $EC10
	lda dat_EC1B,y              ; $EC12
	sta $17                     ; $EC15
	jmp loc_EBE0                ; $EC17
dat_EC1A:
	.byte $22                                                     ; $EC1A read
dat_EC1B:
	.byte $EC                                                     ; $EC1B read
	.byte $38, $EC, $4E, $EC, $64, $EC                            ; $EC1C unread
	.byte $00, $A6, $EC, $58, $23, $15, $00, $00, $90, $EC, $D8, $22, $15, $00, $00, $FE; $EC22 read
	.byte $EC, $58, $24, $15, $00, $FF                            ; $EC32 read
	.byte $00, $7A, $EC, $D8, $22, $15, $00, $00, $BC, $EC, $58, $23, $15, $00, $00, $D2; $EC38 unread
	.byte $EC, $D8, $23, $15, $00, $FF, $00, $A6, $EC, $58, $23, $15, $00, $00, $E8, $EC; $EC48 unread
	.byte $D8, $23, $15, $00, $00, $FE, $EC, $58, $24, $15, $00, $FF, $00, $7A, $EC, $D8; $EC58 unread
	.byte $22, $15, $00, $00, $14, $ED, $58, $24, $15, $00, $00, $D2, $EC, $D8, $23, $15; $EC68 unread
	.byte $00, $FF, $56, $B8, $01, $B9, $5B, $B8, $00, $08, $57, $B8, $58, $B8, $59, $B8; $EC78 unread
	.byte $5A, $B8, $5B, $B8, $5C, $B8, $00, $08                  ; $EC88 unread
	.byte $4C, $28, $4D, $28, $4E, $28, $00, $08, $4F, $28, $50, $28, $51, $28, $52, $28, $4E, $28, $53, $28, $00, $08, $54, $B8, $55, $B8, $56, $B8, $00, $08, $57, $B8, $58, $B8, $59, $B8, $5A, $B8, $5B, $B8, $5C, $B8, $5D, $B8; $EC90 gfx
	.byte $02, $29, $03, $29, $4C, $28, $00, $08, $4F, $28, $50, $28, $51, $28, $52, $28; $ECBC unread
	.byte $4E, $28, $53, $28, $04, $29, $54, $B8, $56, $B8, $57, $B8, $05, $28, $5D, $B8; $ECCC unread
	.byte $5E, $B8, $56, $B8, $5C, $B8, $5B, $B8, $06, $28, $00, $08, $02, $29, $4C, $28; $ECDC unread
	.byte $4F, $28, $05, $28, $04, $29, $05, $29, $4C, $28, $53, $28, $4E, $28, $06, $28; $ECEC unread
	.byte $00, $08                                                ; $ECFC unread
	.byte $5B, $B8, $63, $B8, $64, $B8, $54, $B8, $65, $08, $66, $08, $67, $08, $68, $08, $69, $08, $00, $08, $00, $08; $ECFE gfx
	.byte $4E, $28, $06, $29, $07, $29, $02, $29, $65, $08, $66, $08, $67, $08, $68, $08; $ED14 unread
	.byte $69, $08, $00, $08, $00, $08                            ; $ED24 unread

sub_ED2A:
	lda $07B0                   ; $ED2A
	asl a                       ; $ED2D
	tay                         ; $ED2E
	lda dat_ED3C,y              ; $ED2F
	sta $10                     ; $ED32
	lda dat_ED3D,y              ; $ED34
	sta $11                     ; $ED37
	jmp ($0010)                 ; $ED39
dat_ED3C:
	.byte $44                                                     ; $ED3C read
dat_ED3D:
	.byte $ED                                                     ; $ED3D read
	.byte $50, $ED, $5C, $ED, $65, $ED                            ; $ED3E unread
	lda #$00                    ; $ED44
	sta $099D                   ; $ED46
	lda #$00                    ; $ED49
	sta $099E                   ; $ED4B
	clc                         ; $ED4E
	rts                         ; $ED4F
	.byte $A9, $01, $8D, $9D, $09, $A9, $00, $8D, $9E, $09, $18, $60, $A9, $01, $85, $44; $ED50 unread
	.byte $20, $00, $C0, $38, $60, $4C, $B7, $F6                  ; $ED60 unread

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
	.byte $48, $18, $AD, $A6, $09, $4A, $4A, $4A, $85, $2E, $68, $18, $65, $2E, $60, $A9; $ED86 unread
	.byte $50, $85, $10, $A9, $13, $85, $11, $A5, $10, $18, $6D, $31, $13, $85, $12, $A5; $ED96 unread
	.byte $11, $69, $00, $85, $13, $AD, $35, $13, $38, $E9, $01, $8D, $36, $13, $20, $DC; $EDA6 unread
	.byte $EE, $20, $3E, $EF, $20, $94, $EF, $B0, $03, $20, $F7, $ED, $A5, $12, $18, $6D; $EDB6 unread
	.byte $31, $13, $85, $12, $A5, $13, $69, $00, $85, $13, $AD, $36, $13, $38, $E9, $01; $EDC6 unread
	.byte $8D, $36, $13, $D0, $D9, $A5, $10, $18, $6D, $31, $13, $85, $10, $A5, $11, $69; $EDD6 unread
	.byte $00, $85, $11, $AD, $35, $13, $38, $E9, $01, $8D, $35, $13, $C9, $01, $D0, $A7; $EDE6 unread
	.byte $60, $AD, $31, $13, $38, $E9, $01, $0A, $A8, $B9, $0C, $EE, $85, $25, $B9, $0D; $EDF6 unread
	.byte $EE, $85, $26, $6C, $25, $00, $22, $EE, $23, $EE, $23, $EE, $24, $EE, $25, $EE; $EE06 unread
	.byte $26, $EE, $27, $EE, $28, $EE, $29, $EE, $2A, $EE, $DB, $EE, $60, $60, $60, $60; $EE16 unread
	.byte $60, $60, $60, $60, $A0, $00, $98, $48, $B1, $12, $8D, $37, $13, $C8, $B1, $12; $EE26 unread
	.byte $8D, $38, $13, $C8, $B1, $12, $8D, $39, $13, $C8, $B1, $12, $8D, $3A, $13, $C8; $EE36 unread
	.byte $B1, $12, $8D, $3B, $13, $C8, $B1, $12, $8D, $3C, $13, $C8, $B1, $12, $8D, $3D; $EE46 unread
	.byte $13, $C8, $B1, $12, $8D, $3E, $13, $C8, $B1, $12, $8D, $3F, $13, $C8, $B1, $12; $EE56 unread
	.byte $8D, $40, $13, $68, $A8, $48, $B1, $10, $91, $12, $C8, $B1, $10, $91, $12, $C8; $EE66 unread
	.byte $B1, $10, $91, $12, $C8, $B1, $10, $91, $12, $C8, $B1, $10, $91, $12, $C8, $B1; $EE76 unread
	.byte $10, $91, $12, $C8, $B1, $10, $91, $12, $C8, $B1, $10, $91, $12, $C8, $B1, $10; $EE86 unread
	.byte $91, $12, $C8, $B1, $10, $91, $12, $68, $A8, $AD, $37, $13, $91, $10, $C8, $AD; $EE96 unread
	.byte $38, $13, $91, $10, $C8, $AD, $39, $13, $91, $10, $C8, $AD, $3A, $13, $91, $10; $EEA6 unread
	.byte $C8, $AD, $3B, $13, $91, $10, $C8, $AD, $3C, $13, $91, $10, $C8, $AD, $3D, $13; $EEB6 unread
	.byte $91, $10, $C8, $AD, $3E, $13, $91, $10, $C8, $AD, $3F, $13, $91, $10, $C8, $AD; $EEC6 unread
	.byte $40, $13, $91, $10, $60, $60, $AD, $33, $13, $38, $E9, $01, $0A, $A8, $B9, $F1; $EED6 unread
	.byte $EE, $85, $25, $B9, $F2, $EE, $85, $26, $6C, $25, $00, $FF, $EE, $00, $EF, $07; $EEE6 unread
	.byte $EF, $0E, $EF, $0F, $EF, $10, $EF, $11, $EF, $60, $8D, $3C, $13, $8D, $3D, $13; $EEF6 unread
	.byte $60, $8D, $3A, $13, $8D, $3B, $13, $60, $60, $60, $60, $AC, $32, $13, $B1, $10; $EF06 unread
	.byte $8D, $37, $13, $C8, $B1, $10, $8D, $38, $13, $C8, $B1, $10, $8D, $39, $13, $C8; $EF16 unread
	.byte $B1, $10, $8D, $3A, $13, $C8, $B1, $10, $8D, $3B, $13, $C8, $B1, $10, $8D, $3C; $EF26 unread
	.byte $13, $C8, $B1, $10, $8D, $3D, $13, $60, $AD, $33, $13, $38, $E9, $01, $0A, $A8; $EF36 unread
	.byte $B9, $53, $EF, $85, $25, $B9, $54, $EF, $85, $26, $6C, $25, $00, $61, $EF, $62; $EF46 unread
	.byte $EF, $63, $EF, $64, $EF, $65, $EF, $66, $EF, $67, $EF, $60, $60, $60, $60, $60; $EF56 unread
	.byte $60, $AC, $32, $13, $B1, $12, $8D, $3E, $13, $C8, $B1, $12, $8D, $3F, $13, $C8; $EF66 unread
	.byte $B1, $12, $8D, $40, $13, $C8, $B1, $12, $8D, $41, $13, $C8, $B1, $12, $8D, $42; $EF76 unread
	.byte $13, $C8, $B1, $12, $8D, $43, $13, $C8, $B1, $12, $8D, $44, $13, $60, $AD, $37; $EF86 unread
	.byte $13, $CD, $3E, $13, $90, $4A, $F0, $02, $38, $60, $AD, $38, $13, $CD, $3F, $13; $EF96 unread
	.byte $90, $3E, $F0, $02, $38, $60, $AD, $39, $13, $CD, $40, $13, $90, $32, $F0, $02; $EFA6 unread
	.byte $38, $60, $AD, $3A, $13, $CD, $41, $13, $90, $26, $F0, $02, $38, $60, $AD, $3B; $EFB6 unread
	.byte $13, $CD, $42, $13, $90, $1A, $F0, $02, $38, $60, $AD, $3C, $13, $CD, $43, $13; $EFC6 unread
	.byte $90, $0E, $F0, $02, $38, $60, $AD, $3D, $13, $CD, $44, $13, $90, $02, $38, $60; $EFD6 unread
	.byte $18, $60                                                ; $EFE6 unread
	.byte $30, $FE, $30, $01, $21, $03, $11, $80, $23, $01, $2C, $20, $2E, $2D; $EFE8 read
	.byte $2C, $04, $2E, $2D, $11, $00, $23, $01, $23, $01        ; $EFF6 unread

; ROM chunk $07  file offset $07010-$0800F  mapped at $F000-$FFFF
; fixed bank (4K slot $F000 is never switched)
; coverage: 821 code bytes (782 seen executing), 2 data bytes read, 0 gfx, 3273 never touched

	.byte $23, $01, $23, $01, $23, $01, $23, $01, $23, $01, $23, $01, $2C, $04, $2E, $2D; $F000 unread
	.byte $23, $01, $23, $01, $23, $01, $2B, $2C, $10, $2E, $2D, $21, $0F, $2C, $08, $03; $F010 unread
	.byte $20, $08, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $01, $0C, $20, $08, $2D, $2C; $F020 unread
	.byte $02, $2E, $2D, $21, $0F, $2C, $08, $06, $02, $20, $2D, $2C, $02, $2E, $2D, $21; $F030 unread
	.byte $0F, $2C, $08, $00, $02, $20, $2D, $2C, $02, $2E, $2D, $2C, $01, $0C, $40, $02; $F040 unread
	.byte $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $02, $2E, $2D, $2C, $01, $0C, $02, $20; $F050 unread
	.byte $2D, $2C, $04, $2E, $2D, $21, $0F, $2C, $02, $04, $01, $80, $2D, $2C, $02, $2E; $F060 unread
	.byte $2D, $2C, $01, $0B, $04, $20, $2D, $2C, $08, $2E, $2D, $2C, $01, $0B, $02, $40; $F070 unread
	.byte $2D, $2C, $08, $2E, $2D, $2C, $01, $0B, $08, $10, $2D, $2C, $04, $2E, $2D, $21; $F080 unread
	.byte $0F, $2C, $08, $00, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $01, $0C, $20, $08; $F090 unread
	.byte $2D, $2C, $04, $2E, $2D, $2C, $01, $0B, $08, $10, $2D, $2C, $04, $2E, $2D, $2C; $F0A0 unread
	.byte $01, $0B, $02, $40, $2D, $2C, $04, $2E, $2D, $2C, $08, $02, $01, $80, $2D, $2C; $F0B0 unread
	.byte $04, $2E, $2D, $2C, $01, $0C, $02, $20, $2D, $2C, $04, $2E, $2D, $21, $0F, $2C; $F0C0 unread
	.byte $01, $0B, $04, $20, $2D, $2C, $04, $2E, $2D, $21, $0F, $2C, $04, $09, $22, $22; $F0D0 unread
	.byte $2D, $21, $0F, $2C, $02, $08, $41, $41, $2D, $2C, $08, $01, $02, $20, $2D, $2C; $F0E0 unread
	.byte $04, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $01, $0B; $F0F0 unread
	.byte $08, $10, $2D, $2C, $04, $2E, $2D, $2C, $01, $0B, $02, $40, $2D, $2C, $04, $2E; $F100 unread
	.byte $2D, $2C, $01, $0C, $20, $08, $2D, $2C, $04, $2E, $2D, $2C, $08, $02, $01, $80; $F110 unread
	.byte $2D, $2C, $04, $2E, $2D, $21, $0F, $2C, $01, $0B, $04, $20, $2D, $2C, $04, $2E; $F120 unread
	.byte $2D, $2C, $08, $00, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $08, $00, $02, $20; $F130 unread
	.byte $2D, $21, $0F, $2C, $04, $09, $22, $22, $2D, $2C, $04, $2E, $2D, $2C, $08, $00; $F140 unread
	.byte $02, $20, $2D, $21, $0F, $2C, $02, $08, $41, $41, $2D, $2C, $20, $2E, $2D, $30; $F150 unread
	.byte $FE, $30, $05, $29, $2C, $04, $2E, $2D, $0D, $2A, $2C, $08, $2E, $2D, $21, $03; $F160 unread
	.byte $2B, $29, $25, $30, $FE, $26, $01, $27, $00, $27, $01, $27, $02, $27, $03, $23; $F170 unread
	.byte $08, $2C, $08, $2E, $2D, $23, $01, $28, $30, $02, $2C, $04, $2E, $2D, $11, $01; $F180 unread
	.byte $23, $01, $23, $01, $23, $01, $23, $01, $23, $01, $23, $01, $23, $01, $23, $01; $F190 unread
	.byte $2C, $04, $2E, $2D, $23, $01, $23, $01, $23, $01, $2B, $21, $0F, $21, $0F, $2C; $F1A0 unread
	.byte $08, $01, $02, $20, $2D, $21, $0F, $2C, $08, $06, $02, $20, $2D, $2C, $02, $2E; $F1B0 unread
	.byte $2D, $21, $0F, $2C, $01, $0C, $20, $08, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C; $F1C0 unread
	.byte $08, $00, $02, $20, $2D, $2C, $02, $2E, $2D, $2C, $02, $2E, $2D, $2C, $04, $04; $F1D0 unread
	.byte $01, $80, $2D, $2C, $02, $2E, $2D, $2C, $01, $0C, $40, $02, $2D, $2C, $02, $2E; $F1E0 unread
	.byte $2D, $21, $0F, $2C, $01, $0C, $02, $20, $2D, $2C, $04, $2E, $2D, $21, $0F, $2C; $F1F0 unread
	.byte $01, $0B, $04, $20, $2D, $2C, $08, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $2C; $F200 unread
	.byte $04, $2E, $2D, $2C, $01, $0C, $20, $08, $2D, $2C, $04, $2E, $2D, $2C, $08, $02; $F210 unread
	.byte $01, $80, $2D, $2C, $04, $2E, $2D, $2C, $01, $0B, $02, $40, $2D, $2C, $04, $2E; $F220 unread
	.byte $2D, $2C, $01, $0C, $02, $20, $2D, $2C, $04, $2E, $2D, $21, $0F, $21, $0F, $2C; $F230 unread
	.byte $02, $08, $41, $41, $2D, $2C, $01, $0B, $04, $20, $2D, $2C, $04, $2E, $2D, $21; $F240 unread
	.byte $0F, $2C, $04, $09, $22, $22, $2D, $2C, $08, $01, $02, $20, $2D, $2C, $04, $2E; $F250 unread
	.byte $2D, $2C, $08, $00, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $01, $0B, $02, $40; $F260 unread
	.byte $2D, $2C, $04, $2E, $2D, $2C, $08, $02, $01, $80, $2D, $2C, $04, $2E, $2D, $21; $F270 unread
	.byte $0F, $2C, $01, $0B, $04, $20, $2D, $2C, $04, $2E, $2D, $2C, $08, $00, $02, $20; $F280 unread
	.byte $2D, $2C, $04, $2E, $2D, $2C, $01, $0C, $20, $08, $2D, $2C, $04, $2E, $2D, $2C; $F290 unread
	.byte $08, $00, $02, $20, $2D, $21, $0F, $2C, $04, $09, $22, $22, $2D, $2C, $04, $2E; $F2A0 unread
	.byte $2D, $2C, $08, $00, $02, $20, $2D, $21, $0F, $2C, $02, $08, $41, $41, $2D, $08; $F2B0 unread
	.byte $00, $80, $21, $0F, $08, $00, $20, $21, $0F, $08, $00, $08, $21, $0F, $08, $00; $F2C0 unread
	.byte $02, $21, $0F, $08, $80, $00, $21, $0F, $08, $20, $00, $21, $0F, $08, $08, $00; $F2D0 unread
	.byte $21, $0F, $08, $02, $00, $21, $0F, $08, $21, $00, $21, $0F, $08, $00, $82, $21; $F2E0 unread
	.byte $0F, $08, $11, $82, $2C, $08, $00, $02, $20, $2D, $21, $0F, $2C, $20, $2E, $2D; $F2F0 unread
	.byte $30, $FE, $30, $05, $29, $2C, $04, $2E, $2D, $0E, $2A, $23, $01, $23, $00, $21; $F300 unread
	.byte $03, $2B, $29, $25, $30, $FE, $26, $02, $27, $00, $27, $01, $27, $02, $27, $03; $F310 unread
	.byte $23, $08, $2C, $08, $2E, $2D, $23, $01, $28, $30, $03, $2C, $04, $2E, $2D, $11; $F320 unread
	.byte $02, $23, $01, $23, $01, $23, $01, $23, $01, $23, $01, $23, $01, $23, $01, $23; $F330 unread
	.byte $01, $2C, $04, $2E, $2D, $23, $01, $23, $01, $23, $01, $2B, $21, $0F, $2C, $08; $F340 unread
	.byte $02, $01, $80, $2D, $21, $0F, $2C, $04, $2E, $2D, $2C, $01, $0B, $02, $40, $2D; $F350 unread
	.byte $2C, $04, $2E, $2D, $2C, $01, $0C, $02, $20, $2D, $2C, $08, $00, $02, $20, $2D; $F360 unread
	.byte $2C, $04, $2E, $2D, $2C, $01, $0C, $20, $08, $2D, $2C, $04, $2E, $2D, $2C, $04; $F370 unread
	.byte $2E, $2D, $21, $0F, $2C, $02, $08, $41, $41, $2D, $2C, $01, $0B, $04, $20, $2D; $F380 unread
	.byte $2C, $04, $2E, $2D, $21, $0F, $2C, $04, $09, $22, $22, $2D, $2C, $08, $01, $02; $F390 unread
	.byte $20, $2D, $21, $0F, $2C, $08, $06, $02, $20, $2D, $2C, $02, $2E, $2D, $21, $0F; $F3A0 unread
	.byte $2C, $01, $0C, $20, $08, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $08, $00, $02; $F3B0 unread
	.byte $20, $2D, $2C, $02, $2E, $2D, $2C, $02, $2E, $2D, $2C, $01, $0C, $02, $20, $2D; $F3C0 unread
	.byte $2C, $04, $2E, $2D, $21, $0F, $2C, $01, $0B, $04, $20, $2D, $2C, $08, $2E, $2D; $F3D0 unread
	.byte $2C, $08, $01, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $08, $00, $02, $20, $2D; $F3E0 unread
	.byte $2C, $04, $2E, $2D, $2C, $01, $0B, $02, $40, $2D, $2C, $04, $2E, $2D, $2C, $04; $F3F0 unread
	.byte $04, $01, $80, $2D, $2C, $02, $2E, $2D, $2C, $01, $0C, $40, $02, $2D, $2C, $02; $F400 unread
	.byte $2E, $2D, $21, $0F, $2C, $04, $2E, $2D, $2C, $08, $02, $01, $80, $2D, $2C, $04; $F410 unread
	.byte $2E, $2D, $21, $0F, $2C, $01, $0B, $04, $20, $2D, $2C, $04, $2E, $2D, $2C, $08; $F420 unread
	.byte $00, $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $01, $0C, $20, $08, $2D, $2C, $04; $F430 unread
	.byte $2E, $2D, $2C, $08, $00, $02, $20, $2D, $21, $0F, $2C, $04, $09, $22, $22, $2D; $F440 unread
	.byte $2C, $04, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $21, $0F, $2C, $02, $08, $41; $F450 unread
	.byte $41, $2D, $08, $00, $80, $21, $0F, $08, $00, $20, $21, $0F, $08, $00, $08, $21; $F460 unread
	.byte $0F, $08, $00, $02, $21, $0F, $08, $80, $00, $21, $0F, $08, $20, $00, $21, $0F; $F470 unread
	.byte $08, $08, $00, $21, $0F, $08, $02, $00, $21, $0F, $08, $21, $00, $21, $0F, $08; $F480 unread
	.byte $00, $82, $21, $0F, $08, $11, $82, $2C, $08, $2E, $2D, $2C, $08, $00, $02, $20; $F490 unread
	.byte $2D, $2C, $08, $2E, $2D, $2C, $06, $09, $22, $22, $2D, $2C, $08, $2E, $2D, $07; $F4A0 unread
	.byte $11, $82, $2C, $20, $2E, $2D, $30, $FE, $30, $05, $29, $2C, $04, $2E, $2D, $0F; $F4B0 unread
	.byte $2A, $21, $03, $23, $01, $23, $00, $2B, $29, $25, $30, $FE, $26, $03, $27, $00; $F4C0 unread
	.byte $27, $01, $27, $02, $27, $03, $23, $08, $2C, $08, $2E, $2D, $23, $01, $28, $30; $F4D0 unread
	.byte $04, $2C, $04, $2E, $2D, $11, $03, $23, $01, $23, $01, $23, $01, $23, $01, $23; $F4E0 unread
	.byte $01, $23, $01, $23, $01, $23, $01, $2C, $08, $2E, $2D, $23, $01, $23, $01, $23; $F4F0 unread
	.byte $01, $2B, $08, $00, $80, $21, $0F, $08, $00, $20, $21, $0F, $08, $00, $08, $21; $F500 unread
	.byte $0F, $08, $00, $02, $21, $0F, $08, $80, $00, $21, $0F, $08, $20, $00, $21, $0F; $F510 unread
	.byte $08, $08, $00, $21, $0F, $08, $02, $00, $21, $0F, $08, $21, $00, $21, $0F, $08; $F520 unread
	.byte $00, $82, $21, $0F, $08, $11, $82, $23, $02, $21, $0F, $2C, $04, $04, $01, $80; $F530 unread
	.byte $2D, $2C, $02, $2E, $2D, $2C, $08, $01, $02, $20, $2D, $2C, $04, $2E, $2D, $2C; $F540 unread
	.byte $01, $0B, $04, $20, $2D, $2C, $08, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $2C; $F550 unread
	.byte $04, $2E, $2D, $2C, $01, $0B, $02, $40, $2D, $2C, $04, $2E, $2D, $2C, $01, $0C; $F560 unread
	.byte $40, $02, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $08, $02, $01, $80, $2D, $2C; $F570 unread
	.byte $04, $2E, $2D, $2C, $01, $0B, $02, $40, $2D, $2C, $04, $2E, $2D, $2C, $01, $0C; $F580 unread
	.byte $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $2C, $04, $2E; $F590 unread
	.byte $2D, $2C, $01, $0C, $20, $08, $2D, $2C, $04, $2E, $2D, $2C, $04, $2E, $2D, $21; $F5A0 unread
	.byte $0F, $2C, $02, $08, $41, $41, $2D, $2C, $01, $0B, $04, $20, $2D, $2C, $04, $2E; $F5B0 unread
	.byte $2D, $21, $0F, $2C, $04, $09, $22, $22, $2D, $2C, $08, $01, $02, $20, $2D, $21; $F5C0 unread
	.byte $0F, $2C, $08, $06, $02, $20, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $01, $0C; $F5D0 unread
	.byte $20, $08, $2D, $2C, $02, $2E, $2D, $21, $0F, $2C, $08, $00, $02, $20, $2D, $2C; $F5E0 unread
	.byte $02, $2E, $2D, $2C, $02, $2E, $2D, $2C, $01, $0C, $02, $20, $2D, $2C, $04, $2E; $F5F0 unread
	.byte $2D, $21, $0F, $2C, $04, $2E, $2D, $2C, $08, $02, $01, $80, $2D, $2C, $04, $2E; $F600 unread
	.byte $2D, $21, $0F, $2C, $01, $0B, $04, $20, $2D, $2C, $04, $2E, $2D, $2C, $08, $00; $F610 unread
	.byte $02, $20, $2D, $2C, $04, $2E, $2D, $2C, $01, $0C, $20, $08, $2D, $2C, $04, $2E; $F620 unread
	.byte $2D, $2C, $08, $00, $02, $20, $2D, $21, $0F, $2C, $04, $09, $22, $22, $2D, $2C; $F630 unread
	.byte $04, $2E, $2D, $2C, $08, $00, $02, $20, $2D, $21, $0F, $2C, $02, $08, $41, $41; $F640 unread
	.byte $2D, $08, $00, $80, $21, $0F, $08, $00, $20, $21, $0F, $08, $00, $08, $21, $0F; $F650 unread
	.byte $08, $00, $02, $21, $0F, $08, $80, $00, $21, $0F, $08, $20, $00, $21, $0F, $08; $F660 unread
	.byte $08, $00, $21, $0F, $08, $02, $00, $21, $0F, $08, $21, $00, $21, $0F, $08, $00; $F670 unread
	.byte $82, $21, $0F, $08, $11, $82, $2C, $08, $2E, $2D, $2C, $08, $00, $02, $20, $2D; $F680 unread
	.byte $2C, $08, $2E, $2D, $2C, $06, $09, $22, $22, $2D, $2C, $08, $2E, $2D, $07, $11; $F690 unread
	.byte $82, $2C, $20, $2E, $2D, $30, $FE, $30, $05, $29, $2C, $04, $2E, $2D, $10, $2A; $F6A0 unread
	.byte $23, $01, $2C, $20, $2E, $2D, $2F, $A9, $80, $AA, $78, $A9, $00, $8D, $00, $20; $F6B0 unread
	.byte $8D, $01, $20, $A9, $FF, $8D, $32, $40, $A9, $00, $8D, $15, $40, $AD, $02, $20; $F6C0 unread
	.byte $30, $FB, $AD, $02, $20, $10, $FB, $A0, $3F, $A9, $0E, $99, $40, $20, $88, $10; $F6D0 unread
	.byte $F8, $A9, $00, $A0, $00, $99, $00, $00, $99, $00, $01, $99, $00, $02, $99, $00; $F6E0 unread
	.byte $03, $99, $00, $04, $99, $00, $05, $99, $00, $06, $99, $00, $07, $99, $00, $08; $F6F0 unread
	.byte $99, $00, $09, $99, $00, $0A, $99, $00, $0B, $99, $00, $0C, $99, $00, $0D, $99; $F700 unread
	.byte $00, $0E, $99, $00, $0F, $99, $00, $10, $99, $00, $11, $99, $00, $12, $99, $00; $F710 unread
	.byte $13, $99, $00, $14, $99, $00, $15, $99, $00, $16, $99, $00, $17, $99, $00, $18; $F720 unread
	.byte $99, $00, $19, $99, $00, $1A, $99, $00, $1B, $99, $00, $1C, $99, $00, $1D, $99; $F730 unread
	.byte $00, $1E, $99, $00, $1F, $C8, $D0, $9D, $A9, $63, $85, $00, $A9, $F7, $85, $01; $F740 unread
	.byte $A0, $00, $B1, $00, $99, $02, $00, $C8, $98, $18, $69, $63, $C9, $AA, $D0, $F2; $F750 unread
	.byte $4C, $02, $00, $8A, $29, $E0, $8D, $26, $40, $8A, $0A, $0A, $0A, $18, $69, $00; $F760 unread
	.byte $8D, $40, $40, $18, $69, $01, $8D, $41, $40, $18, $69, $01, $8D, $42, $40, $18; $F770 unread
	.byte $69, $01, $8D, $43, $40, $18, $69, $01, $8D, $44, $40, $18, $69, $01, $8D, $45; $F780 unread
	.byte $40, $18, $69, $01, $8D, $46, $40, $18, $69, $01, $8D, $47, $40, $AD, $FC, $FF; $F790 unread
	.byte $85, $00, $AD, $FD, $FF, $85, $01, $6C, $00, $00        ; $F7A0 unread

sub_F7AA:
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
	sta $4014                   ; $F7BB
	rts                         ; $F7BE
	.byte $60                                                     ; $F7BF unread

sub_F7C0:
	lda $5F                     ; $F7C0
	clc                         ; $F7C2
	adc #$4C                    ; $F7C3
	and #$FC                    ; $F7C5
	sta $5F                     ; $F7C7
	sec                         ; $F7C9
	sbc #$C4                    ; $F7CA
	sta $5E                     ; $F7CC
	rts                         ; $F7CE
loc_F7CF:
	rts                         ; $F7CF
loc_F7D0:
	lda $55                     ; $F7D0
	cmp #$40                    ; $F7D2
	bcs loc_F7CF                ; $F7D4
	lda #$00                    ; $F7D6
	sta $57                     ; $F7D8
	sta $59                     ; $F7DA
	lda $51                     ; $F7DC
	sta $56                     ; $F7DE
	lda $53                     ; $F7E0
	sta $58                     ; $F7E2
	ldy #$00                    ; $F7E4
loc_F7E6:
	ldx $5E                     ; $F7E6
	lda ($16),y                 ; $F7E8
	cmp #$80                    ; $F7EA
	beq loc_F7CF                ; $F7EC
	bcs loc_F809                ; $F7EE
	lda $58                     ; $F7F0  ; (not seen executing)
	clc                         ; $F7F2  ; (not seen executing)
	adc ($16),y                 ; $F7F3  ; (not seen executing)
	sta $5C                     ; $F7F5  ; (not seen executing)
	lda $59                     ; $F7F7  ; (not seen executing)
	adc #$00                    ; $F7F9  ; (not seen executing)
	bne loc_F81C                ; $F7FB  ; (not seen executing)
	lda $5C                     ; $F7FD  ; (not seen executing)
	cmp #$F0                    ; $F7FF  ; (not seen executing)
	bcc loc_F806                ; $F801  ; (not seen executing)
	jmp loc_F81C                ; $F803  ; (not seen executing)
loc_F806:
	jmp loc_F856                ; $F806
loc_F809:
	lda $58                     ; $F809
	clc                         ; $F80B
	adc ($16),y                 ; $F80C
	sta $5C                     ; $F80E
	lda $59                     ; $F810
	adc #$FF                    ; $F812
	bne loc_F81C                ; $F814
	lda $5C                     ; $F816
	cmp #$F0                    ; $F818
	bcc loc_F806                ; $F81A
loc_F81C:
	iny                         ; $F81C  ; (not seen executing)
	iny                         ; $F81D  ; (not seen executing)
	iny                         ; $F81E  ; (not seen executing)
	iny                         ; $F81F  ; (not seen executing)
	jmp loc_F7E6                ; $F820  ; (not seen executing)
loc_F823:
	sta $0200,x                 ; $F823
	dex                         ; $F826
	dey                         ; $F827
	lda ($16),y                 ; $F828
	clc                         ; $F82A
	adc $36                     ; $F82B
	and #$DF                    ; $F82D
	sta $0200,x                 ; $F82F
	cmp #$FE                    ; $F832
	bne loc_F836                ; $F834
loc_F836:
	dey                         ; $F836
	dex                         ; $F837
	lda ($16),y                 ; $F838
	clc                         ; $F83A
	adc $35                     ; $F83B
	sta $0200,x                 ; $F83D
	iny                         ; $F840
	iny                         ; $F841
	iny                         ; $F842
	lda $5E                     ; $F843
	clc                         ; $F845
	adc #$C4                    ; $F846
	sta $5E                     ; $F848
	lda $55                     ; $F84A
	clc                         ; $F84C
	adc #$01                    ; $F84D
	sta $55                     ; $F84F
	cmp #$40                    ; $F851
	bne loc_F7E6                ; $F853
	rts                         ; $F855  ; (not seen executing)
loc_F856:
	lda $5C                     ; $F856
	sta $0200,x                 ; $F858
	inx                         ; $F85B
	inx                         ; $F85C
	inx                         ; $F85D
	iny                         ; $F85E
	iny                         ; $F85F
	iny                         ; $F860
	lda ($16),y                 ; $F861
	sta $5A                     ; $F863
	cmp #$80                    ; $F865
	bcs loc_F87F                ; $F867
	lda $56                     ; $F869
	clc                         ; $F86B
	adc ($16),y                 ; $F86C
	sta $5A                     ; $F86E
	lda $57                     ; $F870
	adc #$00                    ; $F872
	bne loc_F892                ; $F874
	lda $5A                     ; $F876
	cmp #$F9                    ; $F878
	bcc loc_F823                ; $F87A
	jmp loc_F892                ; $F87C  ; (not seen executing)
loc_F87F:
	lda $56                     ; $F87F
	clc                         ; $F881
	adc ($16),y                 ; $F882
	sta $5A                     ; $F884
	lda $57                     ; $F886
	adc #$FF                    ; $F888
	bne loc_F892                ; $F88A
	lda $5A                     ; $F88C
	cmp #$F9                    ; $F88E
	bcc loc_F823                ; $F890
loc_F892:
	iny                         ; $F892  ; (not seen executing)
	jmp loc_F7E6                ; $F893  ; (not seen executing)
loc_F896:
	rts                         ; $F896

sub_F897:
	lda $55                     ; $F897
	cmp #$40                    ; $F899
	bcs loc_F896                ; $F89B
	ldx $5E                     ; $F89D
	lda #$F8                    ; $F89F
	sta $0200,x                 ; $F8A1
	lda $5E                     ; $F8A4
	clc                         ; $F8A6
	adc #$C4                    ; $F8A7
	sta $5E                     ; $F8A9
	lda $55                     ; $F8AB
	clc                         ; $F8AD
	adc #$01                    ; $F8AE
	sta $55                     ; $F8B0
	jmp sub_F897                ; $F8B2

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
	sta $4016                   ; $F8FA
	lda #$00                    ; $F8FD
	sta $4016                   ; $F8FF
	ldy #$08                    ; $F902
loc_F904:
	lda $4016,x                 ; $F904
	lsr a                       ; $F907
	rol $47,x                   ; $F908
	and #$01                    ; $F90A
	ora $47,x                   ; $F90C
	sta $47,x                   ; $F90E
	dey                         ; $F910
	bne loc_F904                ; $F911
	rts                         ; $F913

sub_F914:
	lda $2002                   ; $F914
	bmi sub_F914                ; $F917
loc_F919:
	lda $2002                   ; $F919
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
	sta $4014                   ; $F92F
	jsr sub_F9DA                ; $F932
	dec $0381                   ; $F935
	bne loc_F92A                ; $F938
	ldx #$00                    ; $F93A
	ldy #$00                    ; $F93C
loc_F93E:
	lda $0300,y                 ; $F93E
	cmp $0340,y                 ; $F941
	bne loc_F949                ; $F944
	jmp loc_F96B                ; $F946
loc_F949:
	lda $0340,y                 ; $F949
	sec                         ; $F94C
	sbc $0300,y                 ; $F94D
	and #$0F                    ; $F950
	beq loc_F95F                ; $F952
	lda $0300,y                 ; $F954
	and #$0F                    ; $F957
	sta $0340,y                 ; $F959
	jmp loc_F968                ; $F95C
loc_F95F:
	lda $0340,y                 ; $F95F
	clc                         ; $F962
	adc #$10                    ; $F963
	sta $0340,y                 ; $F965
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
	sta $4014                   ; $F992
	jsr sub_F9DA                ; $F995
	dec $0381                   ; $F998
	bne loc_F98D                ; $F99B
	ldy #$00                    ; $F99D
	ldx #$00                    ; $F99F
loc_F9A1:
	lda $0340,y                 ; $F9A1
	cmp #$0D                    ; $F9A4
	beq loc_F9C3                ; $F9A6
	lda $0340,y                 ; $F9A8
	cmp #$10                    ; $F9AB
	bcc loc_F9BB                ; $F9AD
	lda $0340,y                 ; $F9AF
	sec                         ; $F9B2
	sbc #$10                    ; $F9B3
	sta $0340,y                 ; $F9B5
	jmp loc_F9C0                ; $F9B8
loc_F9BB:
	lda #$0D                    ; $F9BB
	sta $0340,y                 ; $F9BD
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
	lda $0340,x                 ; $F9E5
	sta $2040,x                 ; $F9E8
	inx                         ; $F9EB
	cpx #$40                    ; $F9EC
	bne loc_F9E5                ; $F9EE
	rts                         ; $F9F0
loc_F9F1:
	ldy #$00                    ; $F9F1
loc_F9F3:
	lda ($1A),y                 ; $F9F3
	clc                         ; $F9F5
	adc $0991                   ; $F9F6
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

sub_FA38:
	ldy #$00                    ; $FA38
loc_FA3A:
	lda ($16),y                 ; $FA3A
	cmp #$FF                    ; $FA3C
	beq loc_FA37                ; $FA3E
	sta $41                     ; $FA40
	iny                         ; $FA42
	lda ($16),y                 ; $FA43
	sta $404A                   ; $FA45
	iny                         ; $FA48
	lda ($16),y                 ; $FA49
	jsr sub_FAC3                ; $FA4B
	sta $404B                   ; $FA4E
	iny                         ; $FA51
	lda ($16),y                 ; $FA52
	sta $404C                   ; $FA54
	iny                         ; $FA57
	lda ($16),y                 ; $FA58
	sta $404D                   ; $FA5A
	iny                         ; $FA5D
	lda ($16),y                 ; $FA5E
	sta $404E                   ; $FA60
	iny                         ; $FA63
	lda ($16),y                 ; $FA64
	sta $404F                   ; $FA66
	iny                         ; $FA69
	lda $41                     ; $FA6A
	lsr a                       ; $FA6C
	lsr a                       ; $FA6D
	pha                         ; $FA6E
	lda $09A6                   ; $FA6F
	lsr a                       ; $FA72
	lsr a                       ; $FA73
	lsr a                       ; $FA74
	sta $46                     ; $FA75
	pla                         ; $FA77
	clc                         ; $FA78
	adc $46                     ; $FA79
	sta $4049                   ; $FA7B
	lda #$C0                    ; $FA7E
	sta $4048                   ; $FA80
	jsr sub_F914                ; $FA83
	jmp loc_FA3A                ; $FA86
	.byte $A0, $00, $B1, $16, $C9, $FF, $D0, $01, $60             ; $FA89 unread

sub_FA92:
	sta $41                     ; $FA92
	iny                         ; $FA94
	lda ($16),y                 ; $FA95
	sta $404A                   ; $FA97
	iny                         ; $FA9A
	lda ($16),y                 ; $FA9B
	jsr sub_FAC3                ; $FA9D
	sta $404B                   ; $FAA0
	iny                         ; $FAA3
	lda ($16),y                 ; $FAA4
	sta $404C                   ; $FAA6
	iny                         ; $FAA9
	lda ($16),y                 ; $FAAA
	sta $404D                   ; $FAAC
	iny                         ; $FAAF
	lda ($16),y                 ; $FAB0
	sta $404E                   ; $FAB2
	iny                         ; $FAB5
	lda ($16),y                 ; $FAB6
	sta $404F                   ; $FAB8
	iny                         ; $FABB
	rts                         ; $FABC
	.byte $AD, $48, $40, $30, $FB, $60                            ; $FABD unread

sub_FAC3:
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

sub_FD03:
	lda #$00                    ; $FD03
	jmp loc_FD0D                ; $FD05

sub_FD08:
	lda $45                     ; $FD08
	jmp loc_FD0D                ; $FD0A
loc_FD0D:
	sta $40                     ; $FD0D
	asl a                       ; $FD0F
	clc                         ; $FD10
	adc $09A6                   ; $FD11
	sta $4040                   ; $FD14
	clc                         ; $FD17
	adc #$01                    ; $FD18
	sta $4041                   ; $FD1A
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
	.byte $99, $DB                                                ; $FFFA read
	.byte $B4, $E4, $8C, $E5                                      ; $FFFC unread

