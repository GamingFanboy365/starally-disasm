; BANK_1D: ROM chunks $1D
.include "symbols.inc"
.include "globals.inc"
.segment "BANK_1D"

; ROM chunk $1D  file offset $3A010-$3C00F  mapped at $8000-$9FFF
; switchable 8K bank ($8000-$9FFF through $4107)
; coverage: 2238 code bytes (1419 seen executing), 241 data bytes read, 0 gfx, 5649 never touched

	cmp #$00                    ; $8000
	stx $E2                     ; $8002
	dex                         ; $8004
loc_1D_8005:
	sta $7707,x                 ; $8005
	inx                         ; $8008
	cpx #$06                    ; $8009
	bcc loc_1D_8005             ; $800B
	sta $776A                   ; $800D
	dec $E2                     ; $8010
	cmp #$0B                    ; $8012
	sta $4015                   ; $8014
	cmp #$00                    ; $8017
	sta $4008                   ; $8019
	cmp #$0F                    ; $801C
	sta $4015                   ; $801E
	cmp #$30                    ; $8021
	sta $4000                   ; $8023
	rti                         ; $8026
	.byte $AA, $8C                                                ; $8027 unread
	sta $4004                   ; $8029
	rti                         ; $802C
	.byte $AA, $8C                                                ; $802D unread
	sta $400C                   ; $802F
	rti                         ; $8032
	.byte $AA, $8C                                                ; $8033 unread
	cmp #$7F                    ; $8035
	rti                         ; $8037
	.byte $AA, $8C                                                ; $8038 unread
	sta $4001                   ; $803A
	rti                         ; $803D
	.byte $AA, $8C                                                ; $803E unread
	sta $4005                   ; $8040
	rts                         ; $8043
	sta $775E                   ; $8044
	lda #$37                    ; $8047
	bcc loc_1D_804E             ; $8049
	bit dat_1D_8566             ; $804B  ; (not seen executing)
loc_1D_804E:
	lda #$28                    ; $804E
	bcc loc_1D_8055             ; $8050
	rti                         ; $8052
	.byte $00, $80                                                ; $8053 unread
loc_1D_8055:
	bit dat_1D_8058             ; $8055

dat_1D_8058:
	stx $E4                     ; $8058
	sty $E5                     ; $805A
	cmp $775E                   ; $805C
	asl a                       ; $805F
	iny                         ; $8060
	cmp dat_1D_9028,y           ; $8061
	sta $E8                     ; $8064
	tay                         ; $8066
	cmp dat_1D_9028,y           ; $8067
	sta $E9                     ; $806A
	cpy #$00                    ; $806C
	cmp ($E8),y                 ; $806E
	sta $EA                     ; $8070

dat_1D_8072:
	tay                         ; $8072
	cmp ($E8),y                 ; $8073
	dex                         ; $8075
	cmp $775E                   ; $8076
	lda $7707,x                 ; $8079
	bne loc_1D_8083             ; $807C
	tay                         ; $807E  ; (not seen executing)
	tay                         ; $807F  ; (not seen executing)
	bit dat_1D_80E9             ; $8080  ; (not seen executing)
loc_1D_8083:
	tay                         ; $8083
	cmp ($E8),y                 ; $8084
	sta $7725,x                 ; $8086
	sta $E6                     ; $8089
	tay                         ; $808B
	cmp ($E8),y                 ; $808C
	sta $772B,x                 ; $808E
	sta $E7                     ; $8091
	cmp #$00                    ; $8093
	sta $7719,x                 ; $8095
	cmp #$01                    ; $8098
	sta $7701,x                 ; $809A
	cpx #$03                    ; $809D
	beq loc_1D_80CD             ; $809F
	cmp #$F8                    ; $80A1
	sta $7755,x                 ; $80A3
	cpx #$05                    ; $80A6
	beq loc_1D_80CD             ; $80A8
	cmp #$00                    ; $80AA
	sta $7772,x                 ; $80AC
	sta $776D,x                 ; $80AF
	sta $7786,x                 ; $80B2
	cpx #$04                    ; $80B5
	beq loc_1D_80CD             ; $80B7
	sta $778E,x                 ; $80B9
	cpx #$02                    ; $80BC
	beq loc_1D_80CD             ; $80BE
	sta $77B9,x                 ; $80C0
	cmp #$01                    ; $80C3
	sta $77AD,x                 ; $80C5
	cmp #$80                    ; $80C8
	sta $77BB,x                 ; $80CA
loc_1D_80CD:
	sty $E2                     ; $80CD
	cpy #$00                    ; $80CF
	cmp ($E6),y                 ; $80D1
	tay                         ; $80D3
	lda #$10                    ; $80D4
	bcc loc_1D_80DD             ; $80D6
	cpx #$04                    ; $80D8
	beq loc_1D_80DD             ; $80DA
	dey                         ; $80DC
loc_1D_80DD:
	tya                         ; $80DD
	sta $7713,x                 ; $80DE
	cpy $E2                     ; $80E1
	cmp $775E                   ; $80E3
	sta $7707,x                 ; $80E6

dat_1D_80E9:
	ldx $EA                     ; $80E9
	bvc loc_1D_80F0             ; $80EB
	bit dat_1D_8072             ; $80ED
loc_1D_80F0:
	dec $E4                     ; $80F0
	cpy $E5                     ; $80F2
	rts                         ; $80F4
	.byte $8D, $5D, $77, $A9, $00, $F0, $03, $2C, $12, $80, $CD, $0B, $77, $B0, $0C, $CD; $80F5 unread
	.byte $07, $77, $F0, $07, $C2, $00, $C0, $00, $40, $1B, $81, $60, $C9, $30, $9D, $00; $8105 unread
	.byte $40, $40, $AA, $8C, $B0, $12, $DD, $13, $77, $49, $41, $0D, $69, $77, $B0, $EC; $8115 unread
	.byte $DD, $5B, $77, $40, $85, $82, $C2, $00, $DD, $A9, $77, $99, $02, $40, $40, $AA; $8125 unread
	.byte $8C, $DD, $55, $77, $09, $08, $99, $03, $40, $2C, $AA, $8C, $CD, $6A, $77, $F0; $8135 unread
	.byte $11, $EE, $70, $77, $CD, $70, $77, $AD, $6A, $77, $B0, $06, $C9, $00, $8D, $70; $8145 unread
	.byte $77, $60, $CD, $00, $77, $AD, $69, $77, $F0, $03, $40, $F5, $80, $C2, $00; $8155 unread
	cpy #$00                    ; $8164

dat_1D_8166:
	stx $7758                   ; $8166
	sty $775D                   ; $8169
	cmp $7707,x                 ; $816C
	beq loc_1D_8174             ; $816F
	rti                         ; $8171
	.byte $81, $81                                                ; $8172 unread
loc_1D_8174:
	inx                         ; $8174
	cpx #$06                    ; $8175
	beq loc_1D_8180             ; $8177
	cmp dat_1D_8D23,x           ; $8179
	iny                         ; $817C
	bit dat_1D_8166             ; $817D
loc_1D_8180:
	rts                         ; $8180
	rti                         ; $8181
	.byte $08, $8D                                                ; $8182 unread
	cmp $7769                   ; $8184
	beq loc_1D_8190             ; $8187
	cmp $7707,x                 ; $8189  ; (not seen executing)
	lda #$27                    ; $818C  ; (not seen executing)
	bcs loc_1D_8180             ; $818E  ; (not seen executing)
loc_1D_8190:
	ldx $7701,y                 ; $8190
	bcs loc_1D_81A7             ; $8193
	cpy #$00                    ; $8195
	cmp $7725,x                 ; $8197
	sta $E0                     ; $819A
	cmp $772B,x                 ; $819C
	sta $E1                     ; $819F
	cmp $7713,x                 ; $81A1
	bit dat_1D_84A5             ; $81A4
loc_1D_81A7:
	cpx #$02                    ; $81A7
	beq loc_1D_821C             ; $81A9
	bne loc_1D_8180             ; $81AB
	cmp $7713,x                 ; $81AD
	eor #$41                    ; $81B0
	bcs loc_1D_8180             ; $81B2
	cmp $77BB,x                 ; $81B4
	bvc loc_1D_81DD             ; $81B7
	cmp $770D,x                 ; $81B9  ; (not seen executing)
	sta $E2                     ; $81BC  ; (not seen executing)
	cmp $77BB,x                 ; $81BE  ; (not seen executing)
	eor #$10                    ; $81C1  ; (not seen executing)
	beq loc_1D_81CA             ; $81C3  ; (not seen executing)
	cmp $E2                     ; $81C5  ; (not seen executing)
	asl a                       ; $81C7  ; (not seen executing)
	sta $E2                     ; $81C8  ; (not seen executing)
loc_1D_81CA:
	cmp $7701,x                 ; $81CA  ; (not seen executing)
loc_1D_81CD:
	cli                         ; $81CD  ; (not seen executing)
	sbc $E2                     ; $81CE  ; (not seen executing)
	beq loc_1D_820C             ; $81D0  ; (not seen executing)
	bne loc_1D_81CD             ; $81D2  ; (not seen executing)
	cmp $7713,x                 ; $81D4  ; (not seen executing)
	eor #$06                    ; $81D7  ; (not seen executing)
	lda #$06                    ; $81D9  ; (not seen executing)
	beq loc_1D_81EC             ; $81DB  ; (not seen executing)
loc_1D_81DD:
	cmp $7772,x                 ; $81DD
	eor #$10                    ; $81E0
	beq loc_1D_81EC             ; $81E2
	ldx $77AD,y                 ; $81E4  ; (not seen executing)
	bcs loc_1D_81EC             ; $81E7  ; (not seen executing)
	inc $77AD,x                 ; $81E9  ; (not seen executing)
loc_1D_81EC:
	ldx $7799,y                 ; $81EC
	bcs loc_1D_820B             ; $81EF
	inc $7799,x                 ; $81F1
	rti                         ; $81F4
	.byte $0F, $83                                                ; $81F5 unread
	cmp $7713,x                 ; $81F7
	eor #$06                    ; $81FA
	iny                         ; $81FC
	cmp dat_1D_8D29,y           ; $81FD
	sta $E2                     ; $8200
	tay                         ; $8202
	cmp dat_1D_8D29,y           ; $8203
	sta $E3                     ; $8206
	jmp ($00E2)                 ; $8208
loc_1D_820B:
	rts                         ; $820B  ; (not seen executing)
loc_1D_820C:
	cmp $7791,x                 ; $820C  ; (not seen executing)
	sta $EC                     ; $820F  ; (not seen executing)
	cmp $7794,x                 ; $8211  ; (not seen executing)
	sta $ED                     ; $8214  ; (not seen executing)
	rti                         ; $8216  ; (not seen executing)
	.byte $31, $88, $2C, $D4, $81                                 ; $8217 unread
loc_1D_821C:
	inc $7764                   ; $821C
	cmp $7764                   ; $821F
	eor #$40                    ; $8222
	bcs loc_1D_8247             ; $8224
	cmp $7764                   ; $8226
	eor #$0F                    ; $8229
	bcs loc_1D_8247             ; $822B
	cmp $7761,x                 ; $822D
	beq loc_1D_8247             ; $8230
	lda #$80                    ; $8232
	bne loc_1D_8247             ; $8234
	cmp $7789                   ; $8236
	cli                         ; $8239
	sbc #$40                    ; $823A
	bcc loc_1D_8247             ; $823C
	sta $7789                   ; $823E  ; (not seen executing)
	sta $4008                   ; $8241  ; (not seen executing)
	rti                         ; $8244  ; (not seen executing)
	.byte $AA, $8C                                                ; $8245 unread
loc_1D_8247:
	rts                         ; $8247

dat_1D_8248:
	cmp $7797,x                 ; $8248
	asl a                       ; $824B
	iny                         ; $824C
	cmp dat_1D_8DA1,y           ; $824D
	sta $E2                     ; $8250
	tay                         ; $8252
	cmp dat_1D_8DA1,y           ; $8253
	sta $E3                     ; $8256

dat_1D_8258:
	cmp $779B,x                 ; $8258
	iny                         ; $825B
	cmp ($E2),y                 ; $825C
	lda #$FB                    ; $825E
	bne loc_1D_82BD             ; $8260
	lda #$10                    ; $8262
	bcc loc_1D_826D             ; $8264
	rol a                       ; $8266
	rol a                       ; $8267
	rol a                       ; $8268
	rol a                       ; $8269
	sta $7799,x                 ; $826A
loc_1D_826D:
	inc $779B,x                 ; $826D
	cmp ($E2),y                 ; $8270
	eor #$0F                    ; $8272
	beq loc_1D_8282             ; $8274
	cli                         ; $8276
	sbc $77BF,x                 ; $8277
	bcc loc_1D_8280             ; $827A
	beq loc_1D_8280             ; $827C
	bcs loc_1D_8282             ; $827E
loc_1D_8280:
	cmp #$01                    ; $8280  ; (not seen executing)
loc_1D_8282:
	sta $775B,x                 ; $8282

dat_1D_8285:
	ora $775B,x                 ; $8285
	beq loc_1D_8292             ; $8288
	cli                         ; $828A
	sbc $776D,x                 ; $828B
	bcc loc_1D_82AF             ; $828E
	beq loc_1D_82AF             ; $8290
loc_1D_8292:
	sta $E2                     ; $8292
	cmp $7772,x                 ; $8294
	eor #$20                    ; $8297
	bcs loc_1D_82B3             ; $8299
	cmp $E2                     ; $829B
	ora $7767,x                 ; $829D

dat_1D_82A0:
	rti                         ; $82A0
	.byte $1F, $89                                                ; $82A1 unread
	bne loc_1D_82AB             ; $82A3
	sta $4000,x                 ; $82A5
	rti                         ; $82A8
	.byte $AA, $8C                                                ; $82A9 unread
loc_1D_82AB:
	dec $7758                   ; $82AB
	rts                         ; $82AE
loc_1D_82AF:
	cmp #$01                    ; $82AF  ; (not seen executing)
	bcs loc_1D_8292             ; $82B1  ; (not seen executing)
loc_1D_82B3:
	cmp $77B9,x                 ; $82B3  ; (not seen executing)
	eor #$F0                    ; $82B6  ; (not seen executing)
	ora $E2                     ; $82B8  ; (not seen executing)
	bit dat_1D_82A0             ; $82BA  ; (not seen executing)
loc_1D_82BD:
	lda #$FE                    ; $82BD
	beq loc_1D_82CF             ; $82BF
	bne loc_1D_8342             ; $82C1
	inc $779B,x                 ; $82C3  ; (not seen executing)
	cmp $779B,x                 ; $82C6  ; (not seen executing)
	sta $779F,x                 ; $82C9  ; (not seen executing)
	bit dat_1D_8258             ; $82CC  ; (not seen executing)
loc_1D_82CF:
	tay                         ; $82CF  ; (not seen executing)
	inc $779D,x                 ; $82D0  ; (not seen executing)
	cmp ($E2),y                 ; $82D3  ; (not seen executing)
	lda $779D,x                 ; $82D5  ; (not seen executing)
	bcs loc_1D_82EB             ; $82D8  ; (not seen executing)
	cmp #$00                    ; $82DA  ; (not seen executing)
	sta $779D,x                 ; $82DC  ; (not seen executing)
	sta $779F,x                 ; $82DF  ; (not seen executing)
	inc $779B,x                 ; $82E2  ; (not seen executing)
	inc $779B,x                 ; $82E5  ; (not seen executing)
	bit dat_1D_8258             ; $82E8  ; (not seen executing)
loc_1D_82EB:
	cmp $779F,x                 ; $82EB  ; (not seen executing)
	sta $779B,x                 ; $82EE  ; (not seen executing)
	bit dat_1D_8258             ; $82F1  ; (not seen executing)
	ldx $779B,y                 ; $82F4  ; (not seen executing)
	bvc loc_1D_8342             ; $82F7  ; (not seen executing)
	ldx $775B,y                 ; $82F9  ; (not seen executing)
	bvc loc_1D_8304             ; $82FC  ; (not seen executing)
	cmp $775B,x                 ; $82FE  ; (not seen executing)
	bit loc_1D_8282             ; $8301  ; (not seen executing)
loc_1D_8304:
	inc $775B,x                 ; $8304  ; (not seen executing)
	rts                         ; $8307  ; (not seen executing)
	cmp $7713,x                 ; $8308
	eor #$02                    ; $830B
	bcs loc_1D_8359             ; $830D
	cmp $7713,x                 ; $830F
	eor #$06                    ; $8312
	lda #$06                    ; $8314
	beq loc_1D_834C             ; $8316
	cmp $7701,x                 ; $8318
	lda $77A1,x                 ; $831B
	bne loc_1D_834C             ; $831E
	cmp $7713,x                 ; $8320
	ora #$06                    ; $8323
	sta $7713,x                 ; $8325
	cmp $77B9,x                 ; $8328
	eor #$0C                    ; $832B
	bcs loc_1D_834D             ; $832D
	bit dat_1D_8332             ; $832F

dat_1D_8332:
	cmp $77B9,x                 ; $8332
	eor #$02                    ; $8335
	beq loc_1D_8341             ; $8337
	cmp $7772,x                 ; $8339  ; (not seen executing)
	ora #$20                    ; $833C  ; (not seen executing)
	sta $7772,x                 ; $833E  ; (not seen executing)
loc_1D_8341:
	rts                         ; $8341
loc_1D_8342:
	cmp $7713,x                 ; $8342
	ora #$04                    ; $8345
	eor #$FD                    ; $8347
	sta $7713,x                 ; $8349
loc_1D_834C:
	rts                         ; $834C
loc_1D_834D:
	rol a                       ; $834D  ; (not seen executing)
	rol a                       ; $834E  ; (not seen executing)
	sta $E2                     ; $834F  ; (not seen executing)
	rti                         ; $8351  ; (not seen executing)
	.byte $32, $83, $C5, $E2, $2C, $82, $82                       ; $8352 unread
loc_1D_8359:
	cmp $77BB,x                 ; $8359
	bvc loc_1D_8388             ; $835C
	sty $E2                     ; $835E  ; (not seen executing)
	cmp $77BB,x                 ; $8360  ; (not seen executing)
	eor #$0F                    ; $8363  ; (not seen executing)
	sta $E4                     ; $8365  ; (not seen executing)
	cmp $77BD,x                 ; $8367  ; (not seen executing)
	cli                         ; $836A  ; (not seen executing)
	sbc #$01                    ; $836B  ; (not seen executing)
	eor #$03                    ; $836D  ; (not seen executing)
	cli                         ; $836F  ; (not seen executing)
	sbc $E4                     ; $8370  ; (not seen executing)
	eor #$03                    ; $8372  ; (not seen executing)
	cpx #$01                    ; $8374  ; (not seen executing)
	bcs loc_1D_837A             ; $8376  ; (not seen executing)
	ora #$04                    ; $8378  ; (not seen executing)
loc_1D_837A:
	iny                         ; $837A  ; (not seen executing)
	cmp $77C1,y                 ; $837B  ; (not seen executing)
	sta $EC                     ; $837E  ; (not seen executing)
	cmp $77C9,y                 ; $8380  ; (not seen executing)
	sta $ED                     ; $8383  ; (not seen executing)
	rti                         ; $8385  ; (not seen executing)
	.byte $04, $88                                                ; $8386 unread
loc_1D_8388:
	cmp $77B9,x                 ; $8388
	eor #$0C                    ; $838B
	bcs loc_1D_834C             ; $838D
	cmp $7797,x                 ; $838F
	bvc loc_1D_83B9             ; $8392
	cmp $779B,x                 ; $8394
	bvc loc_1D_83B9             ; $8397
	ldx $77A7,y                 ; $8399
	beq loc_1D_83A1             ; $839C
	bit dat_1D_8248             ; $839E  ; (not seen executing)
loc_1D_83A1:
	inc $77BF,x                 ; $83A1
	cmp $77BF,x                 ; $83A4
	lda #$10                    ; $83A7
	bcc loc_1D_83B0             ; $83A9
	cmp #$0F                    ; $83AB  ; (not seen executing)
	sta $77BF,x                 ; $83AD  ; (not seen executing)
loc_1D_83B0:
	cmp $77A5,x                 ; $83B0
	sta $77A7,x                 ; $83B3
	bit dat_1D_8248             ; $83B6
loc_1D_83B9:
	ldx $77A7,y                 ; $83B9  ; (not seen executing)
	bcs loc_1D_834C             ; $83BC  ; (not seen executing)
	cmp $77A5,x                 ; $83BE  ; (not seen executing)
	sta $77A7,x                 ; $83C1  ; (not seen executing)
	ldx $775B,y                 ; $83C4  ; (not seen executing)
	bvc loc_1D_83D2             ; $83C7  ; (not seen executing)
	cmp #$01                    ; $83C9  ; (not seen executing)
	lda $775B,x                 ; $83CB  ; (not seen executing)
	beq loc_1D_83D2             ; $83CE  ; (not seen executing)
	bne loc_1D_83D8             ; $83D0  ; (not seen executing)
loc_1D_83D2:
	cmp $775B,x                 ; $83D2  ; (not seen executing)
	bit dat_1D_8285             ; $83D5  ; (not seen executing)
loc_1D_83D8:
	inc $775B,x                 ; $83D8  ; (not seen executing)
	rts                         ; $83DB  ; (not seen executing)
	.byte $DD, $B1, $77, $0A, $C8, $D9, $A1, $8D, $85, $E2, $A8, $D9, $A1, $8D, $85, $E3; $83DC unread
	.byte $DD, $B3, $77, $C8, $D1, $E2, $A9, $FB, $D0, $72, $A9, $10, $90, $07, $2A, $2A; $83EC unread
	.byte $2A, $2A, $9D, $AD, $77, $FE, $B3, $77, $D1, $E2, $49, $0F, $85, $E2, $A9, $08; $83FC unread
	.byte $D0, $07, $40, $23, $84, $40, $38, $84, $60, $C9, $10, $58, $E5, $E2, $85, $E2; $840C unread
	.byte $40, $23, $84, $40, $4E, $84, $60, $DD, $AF, $77, $CA, $C5, $E2, $AA, $F0, $06; $841C unread
	.byte $18, $65, $E2, $2C, $29, $84, $CE, $58, $77, $85, $E2, $60, $18, $7D, $91, $77; $842C unread
	.byte $85, $EC, $90, $08, $DD, $94, $77, $85, $ED, $E6, $ED, $60, $DD, $94, $77, $85; $843C unread
	.byte $ED, $60, $DD, $91, $77, $58, $E5, $E2, $D0, $0A, $85, $EC, $DD, $94, $77, $85; $844C unread
	.byte $ED, $A6, $ED, $60, $85, $EC, $DD, $94, $77, $85, $ED, $60, $A9, $FE, $F0, $0E; $845C unread
	.byte $D0, $31, $FE, $B3, $77, $DD, $B3, $77, $9D, $B5, $77, $2C, $DC, $83, $A8, $FE; $846C unread
	.byte $B7, $77, $D1, $E2, $BD, $B7, $77, $B0, $11, $C9, $00, $9D, $B7, $77, $9D, $B5; $847C unread
	.byte $77, $FE, $B3, $77, $FE, $B3, $77, $2C, $DC, $83, $DD, $B5, $77, $9D, $B3, $77; $848C unread
	.byte $2C, $DC, $83, $C9, $FF, $9D, $AD, $77, $60             ; $849C unread

dat_1D_84A5:
	rol a                       ; $84A5
	bcc loc_1D_84AB             ; $84A6
	bit dat_1D_8597             ; $84A8  ; (not seen executing)
loc_1D_84AB:
	cmp $7758                   ; $84AB
	lda #$03                    ; $84AE
	beq loc_1D_84D8             ; $84B0
	cmp ($E0),y                 ; $84B2
	eor #$F0                    ; $84B4
	lda #$C0                    ; $84B6
	bne loc_1D_84BD             ; $84B8
	bit dat_1D_872B             ; $84BA
loc_1D_84BD:
	eor #$30                    ; $84BD
	rol a                       ; $84BF
	rol a                       ; $84C0
	rol a                       ; $84C1
	dex                         ; $84C2
	cmp dat_1D_8D3D,x           ; $84C3
	sta $E2                     ; $84C6
	inx                         ; $84C8
	cmp dat_1D_8D3D,x           ; $84C9
	sta $E3                     ; $84CC
	dec $7758                   ; $84CE
	cmp ($E0),y                 ; $84D1
	eor #$0F                    ; $84D3
	jmp ($00E2)                 ; $84D5
loc_1D_84D8:
	cmp ($E0),y                 ; $84D8  ; (not seen executing)
	eor #$F0                    ; $84DA  ; (not seen executing)
	lda #$F0                    ; $84DC  ; (not seen executing)
	bcs loc_1D_84EE             ; $84DE  ; (not seen executing)
	cmp ($E0),y                 ; $84E0  ; (not seen executing)
	eor #$0F                    ; $84E2  ; (not seen executing)
	lda #$0B                    ; $84E4  ; (not seen executing)
	bne loc_1D_84EB             ; $84E6  ; (not seen executing)
	bit dat_1D_88A3             ; $84E8  ; (not seen executing)
loc_1D_84EB:
	bit dat_1D_8B93             ; $84EB  ; (not seen executing)
loc_1D_84EE:
	lda #$E0                    ; $84EE  ; (not seen executing)
	beq loc_1D_8534             ; $84F0  ; (not seen executing)
	lda #$D0                    ; $84F2  ; (not seen executing)
	beq loc_1D_84F9             ; $84F4  ; (not seen executing)
	bit dat_1D_88A3             ; $84F6  ; (not seen executing)
loc_1D_84F9:
	cmp ($E0),y                 ; $84F9  ; (not seen executing)
	eor #$0F                    ; $84FB  ; (not seen executing)
	sta $770D,x                 ; $84FD  ; (not seen executing)
	cmp $7713,x                 ; $8500  ; (not seen executing)
	eor #$7F                    ; $8503  ; (not seen executing)
	sta $7713,x                 ; $8505  ; (not seen executing)
	tay                         ; $8508  ; (not seen executing)
	bit loc_1D_84D8             ; $8509  ; (not seen executing)
	cmp ($E0),y                 ; $850C  ; (not seen executing)
	rol a                       ; $850E  ; (not seen executing)
	rol a                       ; $850F  ; (not seen executing)
	rol a                       ; $8510  ; (not seen executing)
	rol a                       ; $8511  ; (not seen executing)
	lda #$0F                    ; $8512  ; (not seen executing)
	bcs loc_1D_851C             ; $8514  ; (not seen executing)
	cmp #$0F                    ; $8516  ; (not seen executing)
	sta $4015                   ; $8518  ; (not seen executing)
	rts                         ; $851B  ; (not seen executing)
loc_1D_851C:
	lda #$0C                    ; $851C  ; (not seen executing)
	bcs loc_1D_8521             ; $851E  ; (not seen executing)
	rts                         ; $8520  ; (not seen executing)
loc_1D_8521:
	.byte $CA, $CD, $16, $77, $50, $38, $DD, $17, $8D, $CE, $58, $77, $A9, $37, $D0, $35; $8521 unread
	.byte $2C, $F6, $8C                                           ; $8531 unread
loc_1D_8534:
	.byte $DD, $13, $77, $09, $80, $9D, $13, $77, $D1, $E0, $49, $0F, $A9, $04, $B0, $09; $8534 unread
	.byte $C9, $03, $8D, $84, $77, $A8, $2C, $D8, $84, $A9, $03, $B0, $05, $C9, $0F, $8D; $8544 unread
	.byte $84, $77, $B0, $F1, $C9, $1B, $8D, $84, $77, $B0, $EA, $8A, $18, $6D, $84, $77; $8554 unread
	.byte $B0, $09                                                ; $8564 unread
dat_1D_8566:
	.byte $58, $E9, $35, $8D, $5E, $77, $CD, $5E, $77, $0A, $0A, $CA, $C9, $0F, $8D, $15; $8566 unread
	.byte $40, $DD, $6B, $8F, $8D, $10, $40, $DD, $6C, $8F, $8D, $11, $40, $DD, $6D, $8F; $8576 unread
	.byte $8D, $12, $40, $DD, $6E, $8F, $8D, $13, $40, $C9, $1F, $8D, $15, $40, $C2, $03; $8586 unread
	.byte $60                                                     ; $8596 unread
dat_1D_8597:
	.byte $D1, $E0, $A9, $E6, $D0, $03, $2C, $B5, $85, $A9, $F0, $90, $0D, $49, $0F, $A9; $8597 unread
	.byte $0B, $90, $03, $2C, $93, $8B, $D1, $E0, $B0, $04, $E0, $05, $F0, $00, $49, $F0; $85A7 unread
	.byte $A9, $00, $B0, $73, $D1, $E0, $49, $0F, $B0, $03, $2C, $2E, $86, $9D, $0D, $77; $85B7 unread
	.byte $DD, $13, $77, $49, $F9, $9D, $13, $77, $A8, $D1, $E0, $E0, $02, $F0, $46, $E0; $85C7 unread
	.byte $05, $B0, $08, $C9, $30, $9D, $67, $77, $2C, $26, $86, $9D, $67, $77, $A8, $D1; $85D7 unread
	.byte $E0, $A9, $88, $F0, $23, $DD, $13, $77, $09, $80, $9D, $13, $77, $D1, $E0, $E0; $85E7 unread
	.byte $04, $B0, $03, $8D, $7A, $77, $40, $1F, $89, $D0, $06, $9D, $01, $40, $40, $AA; $85F7 unread
	.byte $8C, $CE, $58, $77, $A8, $2C, $97, $85, $DD, $13, $77, $49, $7F, $9D, $13, $77; $8607 unread
	.byte $C9, $7F, $2C, $F6, $85, $8D, $08, $40, $40, $AA, $8C, $A8, $2C, $97, $85, $A9; $8617 unread
	.byte $00, $B0, $E2, $A8, $2C, $97, $85, $E0, $05, $B0, $07, $D1, $E0, $A9, $10, $B0; $8627 unread
	.byte $01, $A8, $DD, $0D, $77, $9D, $01, $77, $D1, $E0, $E0, $02, $F0, $23, $2A, $2A; $8637 unread
	.byte $2A, $2A, $9D, $61, $77, $E0, $05, $F0, $0A, $DD, $67, $77, $49, $10, $F0, $2D; $8647 unread
	.byte $DD, $61, $77, $1D, $67, $77, $40, $1F, $89, $D0, $06, $9D, $00, $40, $40, $AA; $8657 unread
	.byte $8C, $CE, $58, $77, $D1, $E0, $49, $0F, $E0, $05, $F0, $09, $85, $ED, $D1, $E0; $8667 unread
	.byte $F0, $03, $A8, $D1, $E0, $85, $EC, $40, $D3, $87, $2C, $8D, $8C, $DD, $67, $77; $8677 unread
	.byte $2C, $5D, $86                                           ; $8687 unread

dat_1D_868A:
	cmp ($E0),y                 ; $868A
	eor #$0F                    ; $868C
	dex                         ; $868E
	inx                         ; $868F
	cmp #$00                    ; $8690
	sta $7764                   ; $8692
	cmp $7763                   ; $8695
	sta $E2                     ; $8698
	beq loc_1D_86B3             ; $869A
	lda #$80                    ; $869C
	bne loc_1D_86CA             ; $869E
	inc $E2                     ; $86A0
	cmp $E2                     ; $86A2

dat_1D_86A4:
	tax                         ; $86A4
	beq loc_1D_86AF             ; $86A5
	clc                         ; $86A7
	adc $E2                     ; $86A8
	bne loc_1D_86B3             ; $86AA
	bit dat_1D_86A4             ; $86AC
loc_1D_86AF:
	lda #$80                    ; $86AF
	bcc loc_1D_86B5             ; $86B1
loc_1D_86B3:
	cmp #$90                    ; $86B3  ; (not seen executing)
loc_1D_86B5:
	sta $4008                   ; $86B5
	rti                         ; $86B8
	.byte $AA, $8C                                                ; $86B9 unread
	sta $7789                   ; $86BB
	dec $7758                   ; $86BE
	cmp $7772,x                 ; $86C1
	bpl loc_1D_86C7             ; $86C4
	rts                         ; $86C6  ; (not seen executing)
loc_1D_86C7:
	bit dat_1D_8768             ; $86C7
loc_1D_86CA:
	cli                         ; $86CA  ; (not seen executing)
	sbc #$80                    ; $86CB  ; (not seen executing)
	bit loc_1D_86B5             ; $86CD  ; (not seen executing)
loc_1D_86D0:
	cmp #$01                    ; $86D0  ; (not seen executing)
	sta $7799,x                 ; $86D2  ; (not seen executing)
	cmp $7761,x                 ; $86D5  ; (not seen executing)
	rti                         ; $86D8  ; (not seen executing)
	.byte $82, $82, $DD, $97, $77, $49, $0F, $9D, $9B, $77, $DD, $13, $77, $49, $BB, $09; $86D9 unread
	.byte $02, $9D, $13, $77, $DD, $72, $77, $49, $DF, $9D, $72, $77, $2C, $68, $87; $86E9 unread
	cmp $7772,x                 ; $86F8
	eor #$DF                    ; $86FB
	sta $7772,x                 ; $86FD
	cmp $77B9,x                 ; $8700
	rol a                       ; $8703
	bcc loc_1D_870E             ; $8704
	cmp $7772,x                 ; $8706  ; (not seen executing)
	ora #$20                    ; $8709  ; (not seen executing)
	sta $7772,x                 ; $870B  ; (not seen executing)
loc_1D_870E:
	rts                         ; $870E
loc_1D_870F:
	eor #$7F                    ; $870F  ; (not seen executing)
	sta $E4                     ; $8711  ; (not seen executing)
	txa                         ; $8713  ; (not seen executing)
	cli                         ; $8714  ; (not seen executing)
	sbc $E4                     ; $8715  ; (not seen executing)
	bne loc_1D_8781             ; $8717  ; (not seen executing)
	cli                         ; $8719  ; (not seen executing)
	sbc #$E8                    ; $871A  ; (not seen executing)
	dex                         ; $871C  ; (not seen executing)
	cmp dat_1D_8D45,x           ; $871D  ; (not seen executing)
	sta $EC                     ; $8720  ; (not seen executing)
	inx                         ; $8722  ; (not seen executing)
	cmp dat_1D_8D45,x           ; $8723  ; (not seen executing)
	sta $ED                     ; $8726  ; (not seen executing)
	bit dat_1D_878D             ; $8728  ; (not seen executing)

dat_1D_872B:
	rti                         ; $872B
	.byte $A3, $88                                                ; $872C unread
	cpx #$02                    ; $872E
	bcs loc_1D_8735             ; $8730
	bit dat_1D_868A             ; $8732
loc_1D_8735:
	rti                         ; $8735
	.byte $F8, $86                                                ; $8736 unread
	cmp $7797,x                 ; $8738
	bvc loc_1D_86D0             ; $873B
	cmp #$00                    ; $873D
	sta $77BF,x                 ; $873F
	sta $779B,x                 ; $8742
	sta $779F,x                 ; $8745
	sta $779D,x                 ; $8748
	sta $7799,x                 ; $874B
	inc $7799,x                 ; $874E
	sty $E4                     ; $8751
	rti                         ; $8753
	.byte $48, $82                                                ; $8754 unread
	cpy $E4                     ; $8756
	cmp $7713,x                 ; $8758
	eor #$B9                    ; $875B
	sta $7713,x                 ; $875D
	cmp $7772,x                 ; $8760
	eor #$DF                    ; $8763
	sta $7772,x                 ; $8765

dat_1D_8768:
	cmp ($E0),y                 ; $8768
	eor #$F0                    ; $876A
	rol a                       ; $876C
	rol a                       ; $876D
	rol a                       ; $876E
	dex                         ; $876F
	tya                         ; $8770
	plp                         ; $8771
	cpy $7758                   ; $8772
	cmp $778E,y                 ; $8775
	beq loc_1D_8782             ; $8778
	bvc loc_1D_870F             ; $877A
	txa                         ; $877C
	clc                         ; $877D
	adc $778E,y                 ; $877E
loc_1D_8781:
	dex                         ; $8781
loc_1D_8782:
	cmp dat_1D_8D5D,x           ; $8782
	sta $EC                     ; $8785
	inx                         ; $8787
	cmp dat_1D_8D5D,x           ; $8788
	sta $ED                     ; $878B

dat_1D_878D:
	pla                         ; $878D
	iny                         ; $878E
	dec $7758                   ; $878F
	cmp $778B,x                 ; $8792
	dex                         ; $8795
loc_1D_8796:
	cpx #$05                    ; $8796
	beq loc_1D_87A1             ; $8798
	rol $ED                     ; $879A
	ror $EC                     ; $879C
	inx                         ; $879E
	bcs loc_1D_8796             ; $879F
loc_1D_87A1:
	dec $7758                   ; $87A1
	cmp $EC                     ; $87A4
	sta $7791,x                 ; $87A6
	cmp $ED                     ; $87A9
	sta $7794,x                 ; $87AB
	cpx #$02                    ; $87AE
	beq loc_1D_87CD             ; $87B0
	cmp $77BB,x                 ; $87B2
	bvc loc_1D_87BA             ; $87B5
	rti                         ; $87B7  ; (not seen executing)
	.byte $31, $88                                                ; $87B8 unread
loc_1D_87BA:
	cmp $7772,x                 ; $87BA
	eor #$10                    ; $87BD
	beq loc_1D_87CD             ; $87BF
	cmp $77AB,x                 ; $87C1  ; (not seen executing)
	bcs loc_1D_87CD             ; $87C4  ; (not seen executing)
	tya                         ; $87C6  ; (not seen executing)
	plp                         ; $87C7  ; (not seen executing)
	rti                         ; $87C8  ; (not seen executing)
	.byte $DC, $83, $68, $C8                                      ; $87C9 unread
loc_1D_87CD:
	rti                         ; $87CD
	.byte $D3, $87                                                ; $87CE unread
	bit dat_1D_8C8D             ; $87D0
	cpx #$05                    ; $87D3
	beq loc_1D_8804             ; $87D5
	rti                         ; $87D7
	.byte $77, $88                                                ; $87D8 unread
	cpx #$02                    ; $87DA
	beq loc_1D_8804             ; $87DC
	cmp $7772,x                 ; $87DE
	eor #$10                    ; $87E1
	beq loc_1D_87ED             ; $87E3
	cmp $77AD,x                 ; $87E5  ; (not seen executing)
	lda #$FF                    ; $87E8  ; (not seen executing)
	bcs loc_1D_87ED             ; $87EA  ; (not seen executing)
	rts                         ; $87EC  ; (not seen executing)
loc_1D_87ED:
	cmp $ED                     ; $87ED
	lda $7755,x                 ; $87EF
	bcs loc_1D_8806             ; $87F2
	cmp $7713,x                 ; $87F4
	eor #$81                    ; $87F7
	lda #$81                    ; $87F9
	beq loc_1D_8804             ; $87FB
	cmp $7767,x                 ; $87FD
	eor #$10                    ; $8800
	bcs loc_1D_8816             ; $8802
loc_1D_8804:
	cmp $ED                     ; $8804
loc_1D_8806:
	sta $7755,x                 ; $8806
	ora #$08                    ; $8809
	rti                         ; $880B
	.byte $1F, $89                                                ; $880C unread
	bne loc_1D_8816             ; $880E
	sta $4003,x                 ; $8810
	rti                         ; $8813
	.byte $AA, $8C                                                ; $8814 unread
loc_1D_8816:
	cmp $EC                     ; $8816
	dec $7758                   ; $8818
	cpx #$02                    ; $881B
	bne loc_1D_8822             ; $881D
	sta $77A9,x                 ; $881F
loc_1D_8822:
	rti                         ; $8822
	.byte $1F, $89                                                ; $8823 unread
	bne loc_1D_882D             ; $8825
	sta $4002,x                 ; $8827
	rti                         ; $882A
	.byte $AA, $8C                                                ; $882B unread
loc_1D_882D:
	dec $7758                   ; $882D
	rts                         ; $8830
	.byte $84, $E2, $DD, $BD, $77, $E0, $01, $B0, $02, $09, $04, $C8, $C5, $ED, $99, $C9; $8831 unread
	.byte $77, $C5, $EC, $99, $C1, $77, $DD, $BB, $77, $49, $40, $F0, $1B, $DD, $BB, $77; $8841 unread
	.byte $49, $BF, $9D, $BB, $77, $C9, $03, $85, $E4, $A8, $C5, $ED, $99, $C9, $77, $C5; $8851 unread
	.byte $EC, $99, $C1, $77, $A6, $E4, $B0, $F1, $C4, $E2, $FE, $BD, $77, $DD, $BD, $77; $8861 unread
	.byte $49, $03, $9D, $BD, $77, $60                            ; $8871 unread
	cmp $7786,x                 ; $8877
	sta $E2                     ; $887A
	beq loc_1D_888F             ; $887C
	bpl loc_1D_8890             ; $887E  ; (not seen executing)
	eor #$7F                    ; $8880  ; (not seen executing)
	sta $E2                     ; $8882  ; (not seen executing)
	cmp $EC                     ; $8884  ; (not seen executing)
	clc                         ; $8886  ; (not seen executing)
	adc $E2                     ; $8887  ; (not seen executing)
	sta $EC                     ; $8889  ; (not seen executing)
	bcc loc_1D_888F             ; $888B  ; (not seen executing)
	inc $ED                     ; $888D  ; (not seen executing)
loc_1D_888F:
	rts                         ; $888F
loc_1D_8890:
	cmp $EC                     ; $8890  ; (not seen executing)
	cli                         ; $8892  ; (not seen executing)
	sbc $E2                     ; $8893  ; (not seen executing)
	sta $EC                     ; $8895  ; (not seen executing)
	bne loc_1D_889B             ; $8897  ; (not seen executing)
	ldx $ED                     ; $8899  ; (not seen executing)
loc_1D_889B:
	rts                         ; $889B  ; (not seen executing)
loc_1D_889C:
	rti                         ; $889C  ; (not seen executing)
	.byte $8D, $8C, $88, $2C, $0C, $85                            ; $889D unread

dat_1D_88A3:
	cmp ($E0),y                 ; $88A3
	eor #$0F                    ; $88A5
	sta $E2                     ; $88A7
	beq loc_1D_88B8             ; $88A9
	cmp $770D,x                 ; $88AB
loc_1D_88AE:
	clc                         ; $88AE
	adc $770D,x                 ; $88AF
	ldx $E2                     ; $88B2
	bcs loc_1D_88AE             ; $88B4
	beq loc_1D_88BB             ; $88B6
loc_1D_88B8:
	cmp $770D,x                 ; $88B8
loc_1D_88BB:
	sta $7701,x                 ; $88BB
	cpx #$02                    ; $88BE
	bne loc_1D_88DD             ; $88C0
	cmp $7772,x                 ; $88C2
	eor #$10                    ; $88C5
	beq loc_1D_88DD             ; $88C7
	cmp $77AB,x                 ; $88C9  ; (not seen executing)
	sta $77AD,x                 ; $88CC  ; (not seen executing)
	inc $77AD,x                 ; $88CF  ; (not seen executing)
	cmp #$00                    ; $88D2  ; (not seen executing)
	sta $77B3,x                 ; $88D4  ; (not seen executing)
	sta $77B7,x                 ; $88D7  ; (not seen executing)
	sta $77B5,x                 ; $88DA  ; (not seen executing)
loc_1D_88DD:
	cpx #$02                    ; $88DD
	beq loc_1D_88F3             ; $88DF
	cpx #$03                    ; $88E1
	beq loc_1D_889C             ; $88E3
	cmp $77A3,x                 ; $88E5
	rti                         ; $88E8
	.byte $F4, $88                                                ; $88E9 unread
	sta $77A1,x                 ; $88EB
	cmp #$01                    ; $88EE
	sta $77A7,x                 ; $88F0
loc_1D_88F3:
	rts                         ; $88F3
	eor #$0F                    ; $88F4
	sta $E2                     ; $88F6
	cmp #$00                    ; $88F8
	sta $E4                     ; $88FA
	sta $E5                     ; $88FC
loc_1D_88FE:
	ldx $E2                     ; $88FE
	bvc loc_1D_8910             ; $8900
	clc                         ; $8902
	cmp $7701,x                 ; $8903
	adc $E4                     ; $8906
	sta $E4                     ; $8908
	bcc loc_1D_88FE             ; $890A
	inc $E5                     ; $890C  ; (not seen executing)
	bcs loc_1D_88FE             ; $890E  ; (not seen executing)
loc_1D_8910:
	asl a                       ; $8910
	lsr $E5                     ; $8911
	asl a                       ; $8913
	lsr $E5                     ; $8914
	asl a                       ; $8916
	lsr $E5                     ; $8917
	asl a                       ; $8919
	lsr $E5                     ; $891A
	cmp $E5                     ; $891C
	rts                         ; $891E
	plp                         ; $891F
	cpx #$00                    ; $8920
	beq loc_1D_892B             ; $8922
loc_1D_8924:
	clc                         ; $8924
loc_1D_8925:
	cmp dat_1D_8D23,x           ; $8925
	dex                         ; $8928
	pla                         ; $8929
	rts                         ; $892A
loc_1D_892B:
	cmp $770B                   ; $892B
	beq loc_1D_8924             ; $892E
	cli                         ; $8930  ; (not seen executing)
	bcs loc_1D_8925             ; $8931  ; (not seen executing)
	rti                         ; $8933
	.byte $A7, $88                                                ; $8934 unread
	cmp #$00                    ; $8936
	cpx #$02                    ; $8938
	bcs loc_1D_8942             ; $893A
	rti                         ; $893C
	.byte $47, $8C                                                ; $893D unread
	bit dat_1D_894F             ; $893F
loc_1D_8942:
	cmp #$30                    ; $8942
	rti                         ; $8944
	.byte $1F, $89                                                ; $8945 unread
	bne dat_1D_894F             ; $8947
	sta $4000,x                 ; $8949
	rti                         ; $894C
	.byte $AA, $8C                                                ; $894D unread

dat_1D_894F:
	dec $7758                   ; $894F
	cmp $7713,x                 ; $8952
	ora #$40                    ; $8955
	sta $7713,x                 ; $8957
	bit dat_1D_8C8D             ; $895A
	sta $770D,x                 ; $895D
	tay                         ; $8960
	cmp ($E0),y                 ; $8961
	cpx #$02                    ; $8963
	beq loc_1D_89BC             ; $8965
	eor #$F0                    ; $8967
	sta $7767,x                 ; $8969
	cmp ($E0),y                 ; $896C
	eor #$0F                    ; $896E
	sta $7761,x                 ; $8970
	tay                         ; $8973
	cmp ($E0),y                 ; $8974
	eor #$40                    ; $8976
	bcs loc_1D_897F             ; $8978
	cmp ($E0),y                 ; $897A
	bit dat_1D_898B             ; $897C
loc_1D_897F:
	cmp $7772,x                 ; $897F  ; (not seen executing)
	ora #$80                    ; $8982  ; (not seen executing)
	sta $7772,x                 ; $8984  ; (not seen executing)
	cmp ($E0),y                 ; $8987  ; (not seen executing)
	eor #$BF                    ; $8989  ; (not seen executing)

dat_1D_898B:
	sta $7797,x                 ; $898B
	bpl loc_1D_8994             ; $898E
	cmp #$00                    ; $8990  ; (not seen executing)
	beq loc_1D_8997             ; $8992  ; (not seen executing)
loc_1D_8994:
	cmp $7761,x                 ; $8994
loc_1D_8997:
	sta $776D,x                 ; $8997
	tay                         ; $899A
	cmp ($E0),y                 ; $899B
	eor #$0F                    ; $899D
	sta $77A3,x                 ; $899F
	cmp ($E0),y                 ; $89A2
	rol a                       ; $89A4
	rol a                       ; $89A5
	rol a                       ; $89A6
	rol a                       ; $89A7
	sta $77A5,x                 ; $89A8
	cmp $77A5,x                 ; $89AB
	bcs loc_1D_89B5             ; $89AE
	cmp #$01                    ; $89B0  ; (not seen executing)
	sta $77A5,x                 ; $89B2  ; (not seen executing)
loc_1D_89B5:
	sta $77A7,x                 ; $89B5
	tay                         ; $89B8
	bit loc_1D_84AB             ; $89B9
loc_1D_89BC:
	sta $7763                   ; $89BC
	tay                         ; $89BF
	bit loc_1D_84AB             ; $89C0
	sta $E2                     ; $89C3
	cmp $7772,x                 ; $89C5
	eor #$7F                    ; $89C8
	sta $7772,x                 ; $89CA
	cmp $E2                     ; $89CD
	lda #$06                    ; $89CF
	bne loc_1D_89DA             ; $89D1
	sta $778B,x                 ; $89D3
	tay                         ; $89D6
	bit loc_1D_84AB             ; $89D7
loc_1D_89DA:
	eor #$0F                    ; $89DA
	cli                         ; $89DC
	sbc #$06                    ; $89DD
	asl a                       ; $89DF
	dex                         ; $89E0
	cmp dat_1D_89F2,x           ; $89E1
	sta $E2                     ; $89E4
	inx                         ; $89E6
	cmp dat_1D_89F2,x           ; $89E7
	sta $E3                     ; $89EA
	dec $7758                   ; $89EC
	jmp ($00E2)                 ; $89EF
dat_1D_89F2:
	.byte $06, $8A, $1D, $8A, $2F, $8A                            ; $89F2 unread
	.byte $33, $8A, $65, $8A                                      ; $89F8 read
	.byte $78, $8A, $C8, $8A, $F8, $8A, $05, $8B, $F8, $8A, $A8, $D1, $E0, $9D, $0D, $77; $89FC unread
	.byte $DD, $72, $77, $10, $08, $DD, $0D, $77, $49, $0F, $9D, $0D, $77, $A8, $2C, $AB; $8A0C unread
	.byte $84, $A8, $D1, $E0, $9D, $97, $77, $DD, $72, $77, $49, $7F, $9D, $72, $77, $A8; $8A1C unread
	.byte $2C, $AB, $84, $A8, $2C, $9B, $89                       ; $8A2C unread
	tay                         ; $8A33
	cmp ($E0),y                 ; $8A34
	beq loc_1D_8A4D             ; $8A36
	eor #$0F                    ; $8A38
	beq loc_1D_8A5D             ; $8A3A
	cmp ($E0),y                 ; $8A3C  ; (not seen executing)
	sta $77B9,x                 ; $8A3E  ; (not seen executing)
	cmp $7772,x                 ; $8A41  ; (not seen executing)
	ora #$20                    ; $8A44  ; (not seen executing)
	sta $7772,x                 ; $8A46  ; (not seen executing)

dat_1D_8A49:
	tay                         ; $8A49
	bit loc_1D_84AB             ; $8A4A
loc_1D_8A4D:
	cmp $7772,x                 ; $8A4D  ; (not seen executing)
	eor #$DF                    ; $8A50  ; (not seen executing)
	sta $7772,x                 ; $8A52  ; (not seen executing)
	cmp #$00                    ; $8A55  ; (not seen executing)
	sta $77B9,x                 ; $8A57  ; (not seen executing)
	bit dat_1D_8A49             ; $8A5A  ; (not seen executing)
loc_1D_8A5D:
	cmp ($E0),y                 ; $8A5D
	sta $7767,x                 ; $8A5F
	bit dat_1D_8A49             ; $8A62
	tay                         ; $8A65
	cmp ($E0),y                 ; $8A66
	bvc loc_1D_8A72             ; $8A68
	asl a                       ; $8A6A

dat_1D_8A6B:
	sta $778E,x                 ; $8A6B
	tay                         ; $8A6E
	bit loc_1D_84AB             ; $8A6F
loc_1D_8A72:
	asl a                       ; $8A72  ; (not seen executing)
	ora #$80                    ; $8A73  ; (not seen executing)
	bit dat_1D_8A6B             ; $8A75  ; (not seen executing)
	tay                         ; $8A78  ; (not seen executing)
	cmp ($E0),y                 ; $8A79  ; (not seen executing)
	beq loc_1D_8ABC             ; $8A7B  ; (not seen executing)
	cli                         ; $8A7D  ; (not seen executing)
	sbc #$50                    ; $8A7E  ; (not seen executing)
	sta $77B1,x                 ; $8A80  ; (not seen executing)
	cmp $7772,x                 ; $8A83  ; (not seen executing)
	ora #$10                    ; $8A86  ; (not seen executing)
	sta $7772,x                 ; $8A88  ; (not seen executing)
	tay                         ; $8A8B  ; (not seen executing)
	cmp ($E0),y                 ; $8A8C  ; (not seen executing)
	eor #$F0                    ; $8A8E  ; (not seen executing)
	rol a                       ; $8A90  ; (not seen executing)
	rol a                       ; $8A91  ; (not seen executing)
	rol a                       ; $8A92  ; (not seen executing)
	rol a                       ; $8A93  ; (not seen executing)
	lda #$00                    ; $8A94  ; (not seen executing)
	beq loc_1D_8AAE             ; $8A96  ; (not seen executing)
	sta $E2                     ; $8A98  ; (not seen executing)
	ldx $E2                     ; $8A9A  ; (not seen executing)
	beq loc_1D_8AAB             ; $8A9C  ; (not seen executing)
	cmp $770D,x                 ; $8A9E  ; (not seen executing)
	clc                         ; $8AA1  ; (not seen executing)
loc_1D_8AA2:
	adc $770D,x                 ; $8AA2  ; (not seen executing)
	ldx $E2                     ; $8AA5  ; (not seen executing)
	bcs loc_1D_8AA2             ; $8AA7  ; (not seen executing)
	beq loc_1D_8AAE             ; $8AA9  ; (not seen executing)
loc_1D_8AAB:
	cmp $770D,x                 ; $8AAB  ; (not seen executing)
loc_1D_8AAE:
	sta $77AB,x                 ; $8AAE  ; (not seen executing)
	cmp ($E0),y                 ; $8AB1  ; (not seen executing)
	eor #$0F                    ; $8AB3  ; (not seen executing)
	sta $77AF,x                 ; $8AB5  ; (not seen executing)
	tay                         ; $8AB8  ; (not seen executing)
	bit loc_1D_84AB             ; $8AB9  ; (not seen executing)
loc_1D_8ABC:
	cmp $7772,x                 ; $8ABC  ; (not seen executing)
	eor #$EF                    ; $8ABF  ; (not seen executing)
	sta $7772,x                 ; $8AC1  ; (not seen executing)
	tay                         ; $8AC4  ; (not seen executing)
	bit loc_1D_84AB             ; $8AC5  ; (not seen executing)
	tay                         ; $8AC8  ; (not seen executing)
	cmp $7772,x                 ; $8AC9  ; (not seen executing)
	bpl loc_1D_8AD6             ; $8ACC  ; (not seen executing)
	cmp ($E0),y                 ; $8ACE  ; (not seen executing)
	eor #$0F                    ; $8AD0  ; (not seen executing)
	beq loc_1D_8AF1             ; $8AD2  ; (not seen executing)
	bcs loc_1D_8ADA             ; $8AD4  ; (not seen executing)
loc_1D_8AD6:
	cmp ($E0),y                 ; $8AD6  ; (not seen executing)
	beq loc_1D_8AF1             ; $8AD8  ; (not seen executing)
loc_1D_8ADA:
	lda #$04                    ; $8ADA  ; (not seen executing)
	bcc loc_1D_8AE3             ; $8ADC  ; (not seen executing)
	cli                         ; $8ADE  ; (not seen executing)
	sbc #$03                    ; $8ADF  ; (not seen executing)
	ora #$10                    ; $8AE1  ; (not seen executing)
loc_1D_8AE3:
	ora #$40                    ; $8AE3  ; (not seen executing)
	sta $77BB,x                 ; $8AE5  ; (not seen executing)
	cmp #$00                    ; $8AE8  ; (not seen executing)
	sta $77BD,x                 ; $8AEA  ; (not seen executing)
loc_1D_8AED:
	tay                         ; $8AED  ; (not seen executing)
	bit loc_1D_84AB             ; $8AEE  ; (not seen executing)
loc_1D_8AF1:
	cmp #$80                    ; $8AF1  ; (not seen executing)
	sta $77BB,x                 ; $8AF3  ; (not seen executing)
	bcs loc_1D_8AED             ; $8AF6  ; (not seen executing)
	tay                         ; $8AF8  ; (not seen executing)
	cmp ($E0),y                 ; $8AF9  ; (not seen executing)
	sta $7786,x                 ; $8AFB  ; (not seen executing)
	cmp $7713,x                 ; $8AFE  ; (not seen executing)
	tay                         ; $8B01  ; (not seen executing)
	bit loc_1D_84AB             ; $8B02  ; (not seen executing)
	tay                         ; $8B05  ; (not seen executing)
	cmp ($E0),y                 ; $8B06  ; (not seen executing)
	sta $776A                   ; $8B08  ; (not seen executing)
	cmp #$00                    ; $8B0B  ; (not seen executing)
	sta $7770                   ; $8B0D  ; (not seen executing)
	tay                         ; $8B10  ; (not seen executing)
	bit loc_1D_84AB             ; $8B11  ; (not seen executing)
loc_1D_8B14:
	cmp $7731,x                 ; $8B14  ; (not seen executing)
	sta $7725,x                 ; $8B17  ; (not seen executing)
	cmp $7737,x                 ; $8B1A  ; (not seen executing)
	sta $772B,x                 ; $8B1D  ; (not seen executing)
	bit dat_1D_8B56             ; $8B20  ; (not seen executing)
loc_1D_8B23:
	tay                         ; $8B23  ; (not seen executing)
	cmp ($E0),y                 ; $8B24  ; (not seen executing)
	lda #$FF                    ; $8B26  ; (not seen executing)
	bcs loc_1D_8B4C             ; $8B28  ; (not seen executing)
	tay                         ; $8B2A  ; (not seen executing)
	cmp ($E0),y                 ; $8B2B  ; (not seen executing)
	sta $7725,x                 ; $8B2D  ; (not seen executing)
	sta $E2                     ; $8B30  ; (not seen executing)
	tay                         ; $8B32  ; (not seen executing)
	cmp ($E0),y                 ; $8B33  ; (not seen executing)
	sta $772B,x                 ; $8B35  ; (not seen executing)
	sta $E1                     ; $8B38  ; (not seen executing)
	cmp $E2                     ; $8B3A  ; (not seen executing)
	sta $E0                     ; $8B3C  ; (not seen executing)
	cpy #$00                    ; $8B3E  ; (not seen executing)
loc_1D_8B40:
	cmp $7713,x                 ; $8B40  ; (not seen executing)
	rol a                       ; $8B43  ; (not seen executing)
	bne loc_1D_8B49             ; $8B44  ; (not seen executing)
	bit loc_1D_84AB             ; $8B46  ; (not seen executing)
loc_1D_8B49:
	bit dat_1D_8597             ; $8B49  ; (not seen executing)
loc_1D_8B4C:
	inc $7719,x                 ; $8B4C  ; (not seen executing)
	lda $7719,x                 ; $8B4F  ; (not seen executing)
	beq loc_1D_8B64             ; $8B52  ; (not seen executing)
	bne loc_1D_8B14             ; $8B54  ; (not seen executing)

dat_1D_8B56:
	cpy #$00                    ; $8B56  ; (not seen executing)
	cmp $7725,x                 ; $8B58  ; (not seen executing)
	sta $E0                     ; $8B5B  ; (not seen executing)
	cmp $772B,x                 ; $8B5D  ; (not seen executing)
	sta $E1                     ; $8B60  ; (not seen executing)
	bcs loc_1D_8B40             ; $8B62  ; (not seen executing)
loc_1D_8B64:
	cmp #$00                    ; $8B64  ; (not seen executing)
	sta $7719,x                 ; $8B66  ; (not seen executing)
	cmp $7713,x                 ; $8B69  ; (not seen executing)
	eor #$F7                    ; $8B6C  ; (not seen executing)
	sta $7713,x                 ; $8B6E  ; (not seen executing)
	tay                         ; $8B71  ; (not seen executing)
	tya                         ; $8B72  ; (not seen executing)
	clc                         ; $8B73  ; (not seen executing)
	adc $E0                     ; $8B74  ; (not seen executing)
	sta $E0                     ; $8B76  ; (not seen executing)
	cmp #$00                    ; $8B78  ; (not seen executing)
	iny                         ; $8B7A  ; (not seen executing)
	adc $E1                     ; $8B7B  ; (not seen executing)
	sta $E1                     ; $8B7D  ; (not seen executing)
	cmp $7713,x                 ; $8B7F  ; (not seen executing)
	rol a                       ; $8B82  ; (not seen executing)
	bne loc_1D_8B88             ; $8B83  ; (not seen executing)
	bit loc_1D_84AB             ; $8B85  ; (not seen executing)
loc_1D_8B88:
	cmp $7713,x                 ; $8B88  ; (not seen executing)
	eor #$FB                    ; $8B8B  ; (not seen executing)
	sta $7713,x                 ; $8B8D  ; (not seen executing)
	bit dat_1D_8597             ; $8B90  ; (not seen executing)

dat_1D_8B93:
	lda #$0E                    ; $8B93  ; (not seen executing)
	beq loc_1D_8B23             ; $8B95  ; (not seen executing)
	bcc loc_1D_8B9C             ; $8B97  ; (not seen executing)
	bit dat_1D_8C18             ; $8B99  ; (not seen executing)
loc_1D_8B9C:
	lda #$0D                    ; $8B9C  ; (not seen executing)
	beq loc_1D_8BD9             ; $8B9E  ; (not seen executing)
	lda #$0C                    ; $8BA0  ; (not seen executing)
	beq loc_1D_8BCD             ; $8BA2  ; (not seen executing)
	lda #$0B                    ; $8BA4  ; (not seen executing)
	beq loc_1D_8BB3             ; $8BA6  ; (not seen executing)
	cmp ($E0),y                 ; $8BA8  ; (not seen executing)
	eor #$0F                    ; $8BAA  ; (not seen executing)
	sta $776D,x                 ; $8BAC  ; (not seen executing)
	tay                         ; $8BAF  ; (not seen executing)
	bit loc_1D_84AB             ; $8BB0  ; (not seen executing)
loc_1D_8BB3:
	tay                         ; $8BB3  ; (not seen executing)
	tya                         ; $8BB4  ; (not seen executing)
	clc                         ; $8BB5  ; (not seen executing)
	adc $E0                     ; $8BB6  ; (not seen executing)
	sta $7731,x                 ; $8BB8  ; (not seen executing)
	cmp #$00                    ; $8BBB  ; (not seen executing)
	adc $E1                     ; $8BBD  ; (not seen executing)
	sta $7737,x                 ; $8BBF  ; (not seen executing)
	cmp $7713,x                 ; $8BC2  ; (not seen executing)
	ora #$08                    ; $8BC5  ; (not seen executing)
	sta $7713,x                 ; $8BC7  ; (not seen executing)
	bit dat_1D_84A5             ; $8BCA  ; (not seen executing)
loc_1D_8BCD:
	tay                         ; $8BCD  ; (not seen executing)
	cmp $7713,x                 ; $8BCE  ; (not seen executing)
	eor #$DF                    ; $8BD1  ; (not seen executing)
	sta $7713,x                 ; $8BD3  ; (not seen executing)
	bit dat_1D_84A5             ; $8BD6  ; (not seen executing)
loc_1D_8BD9:
	cmp $7713,x                 ; $8BD9  ; (not seen executing)
	eor #$20                    ; $8BDC  ; (not seen executing)
	beq loc_1D_8BE3             ; $8BDE  ; (not seen executing)
	bit dat_1D_8C01             ; $8BE0  ; (not seen executing)
loc_1D_8BE3:
	rti                         ; $8BE3  ; (not seen executing)
	.byte $9D, $8C, $A8, $98, $18, $65, $E0, $9D, $49, $77, $C9, $00, $C8, $65, $E1, $9D; $8BE4 unread
	.byte $4F, $77, $DD, $13, $77, $09, $20, $9D, $13, $77, $2C, $56, $8B; $8BF4 unread
dat_1D_8C01:
	.byte $DD, $49, $77, $85, $E0, $DD, $4F, $77, $85, $E1, $DD, $13, $77, $49, $DF, $9D; $8C01 unread
	.byte $13, $77, $C0, $00, $2C, $A5, $84                       ; $8C11 unread
dat_1D_8C18:
	.byte $DD, $07, $77, $85, $E4, $C9, $00, $9D, $07, $77, $8A, $0A, $CA, $DD, $31, $8D; $8C18 unread
	.byte $85, $E2, $E8, $DD, $31, $8D, $85, $E3, $CE, $58, $77, $6C, $E2, $00, $C9, $30; $8C28 unread
	.byte $40, $1F, $89, $D0, $06, $9D, $00, $40, $40, $AA, $8C, $CE, $58, $77, $60; $8C38 unread
	cmp #$0B                    ; $8C47
	sta $4015                   ; $8C49
	cmp #$00                    ; $8C4C
	sta $4008                   ; $8C4E
	cmp #$0F                    ; $8C51
	sta $4015                   ; $8C53
	rts                         ; $8C56
	.byte $CE, $5D, $77, $C9, $30, $9D, $00, $40, $40, $AA, $8C, $C9, $7F, $9D, $01, $40; $8C57 unread
	.byte $40, $AA, $8C, $CD, $17, $77, $49, $F9, $8D, $17, $77, $8E, $8A, $77, $DD, $07; $8C67 unread
	.byte $77, $F0, $06, $CC, $5D, $77, $40, $1B, $81, $CE, $58, $77, $60, $C9, $30, $8D; $8C77 unread
	.byte $0C, $40, $40, $AA, $8C, $60                            ; $8C87 unread

dat_1D_8C8D:
	tay                         ; $8C8D
	tya                         ; $8C8E
	clc                         ; $8C8F
	adc $E0                     ; $8C90
	sta $7725,x                 ; $8C92
	cmp #$00                    ; $8C95
	adc $E1                     ; $8C97
	sta $772B,x                 ; $8C99
	rts                         ; $8C9C
	.byte $A8, $D1, $E0, $9D, $25, $77, $A8, $D1, $E0, $9D, $2B, $77, $60; $8C9D unread
	nop                         ; $8CAA
	nop                         ; $8CAB
	nop                         ; $8CAC
	nop                         ; $8CAD
	nop                         ; $8CAE
	nop                         ; $8CAF
	nop                         ; $8CB0
	nop                         ; $8CB1
	nop                         ; $8CB2
	nop                         ; $8CB3
	rts                         ; $8CB4
	cmp $77CD                   ; $8CB5
	lda #$FF                    ; $8CB8
	beq loc_1D_8CC8             ; $8CBA
	lda #$FE                    ; $8CBC
	beq loc_1D_8CCC             ; $8CBE
	rti                         ; $8CC0
	.byte $EC, $8C                                                ; $8CC1 unread
	cmp #$FF                    ; $8CC3
	sta $77CD                   ; $8CC5
loc_1D_8CC8:
	rti                         ; $8CC8
	.byte $62, $81                                                ; $8CC9 unread
	rts                         ; $8CCB
loc_1D_8CCC:
	cmp #$00                    ; $8CCC
	sta $7707                   ; $8CCE
	sta $7708                   ; $8CD1
	sta $7709                   ; $8CD4
	sta $770A                   ; $8CD7
	sta $770B                   ; $8CDA
	sta $770C                   ; $8CDD
	rti                         ; $8CE0
	.byte $12, $80                                                ; $8CE1 unread
	rti                         ; $8CE3
	.byte $62, $81                                                ; $8CE4 unread
	cmp #$FF                    ; $8CE6
	sta $77CD                   ; $8CE8
	rts                         ; $8CEB
	cpy $77CD                   ; $8CEC
	cmp dat_1D_8FF8,y           ; $8CEF
	rti                         ; $8CF2
	.byte $44, $80                                                ; $8CF3 unread
	rts                         ; $8CF5
	.byte $8D, $CB, $77, $C9, $3D, $40, $08, $8D, $CD, $CB, $77, $40, $44, $80, $C8, $C9; $8CF6 unread
	.byte $07, $60                                                ; $8D06 unread
	cpy #$31                    ; $8D08
	lda #$32                    ; $8D0A
	beq loc_1D_8D14             ; $8D0C
	lda #$36                    ; $8D0E
	beq loc_1D_8D14             ; $8D10
	cpy #$3D                    ; $8D12
loc_1D_8D14:
	cmp #$07                    ; $8D14
	rts                         ; $8D16
	.byte $01, $02, $03, $04, $05, $3A, $3A, $37, $38, $39, $3A, $3B; $8D17 unread
dat_1D_8D23:
	.byte $00, $04, $08, $0C, $00, $0C                            ; $8D23 read
dat_1D_8D29:
	.byte $48, $82                                                ; $8D29 read
	.byte $F4, $82                                                ; $8D2B unread
	.byte $08, $83, $59, $83                                      ; $8D2D read
	.byte $36, $8C, $36, $8C, $47, $8C, $84, $8C, $57, $8C, $36, $8C; $8D31 unread
dat_1D_8D3D:
	.byte $33, $89, $5D, $89, $C3, $89                            ; $8D3D read
	.byte $93, $8B                                                ; $8D43 unread
dat_1D_8D45:
	.byte $5C, $0D, $9C, $0C, $E8, $0B, $3C, $0B, $9C, $0A, $02, $0A, $72, $09, $EC, $08; $8D45 unread
	.byte $6C, $08, $F2, $07, $80, $07, $14, $07                  ; $8D55 unread
dat_1D_8D5D:
	.byte $AE, $06                                                ; $8D5D unread
	.byte $4E, $06                                                ; $8D5F read
	.byte $F4, $05                                                ; $8D61 unread
	.byte $9E, $05, $4E, $05, $01, $05, $B9, $04, $76, $04        ; $8D63 read
	.byte $36, $04                                                ; $8D6D unread
	.byte $F9, $03, $C0, $03                                      ; $8D6F read
	.byte $8A, $03                                                ; $8D73 unread
	.byte $57, $03                                                ; $8D75 read
	.byte $27, $03, $FA, $02, $CF, $02, $A7, $02, $81, $02, $5D, $02, $3B, $02, $1B, $02; $8D77 unread
	.byte $FD, $01, $E0, $01, $C5, $01, $00, $05, $DB, $8F, $00, $05, $DB, $8F, $00, $05; $8D87 unread
	.byte $E1, $8F, $00, $05, $EE, $8F, $00, $05, $EE, $8F        ; $8D97 unread
dat_1D_8DA1:
	.byte $03, $8E, $09, $8E                                      ; $8DA1 unread
	.byte $0F, $8E                                                ; $8DA5 read
	.byte $15, $8E, $1B, $8E, $22, $8E, $28, $8E, $2E, $8E, $34, $8E, $3B, $8E, $3F, $8E; $8DA7 unread
	.byte $45, $8E, $4B, $8E, $55, $8E, $5B, $8E, $61, $8E, $66, $8E, $6D, $8E, $74, $8E; $8DB7 unread
	.byte $7A, $8E, $7F, $8E, $85, $8E, $8C, $8E, $92, $8E, $99, $8E, $9F, $8E, $A8, $8E; $8DC7 unread
	.byte $AD, $8E, $B4, $8E, $BA, $8E, $C1, $8E, $C7, $8E, $CD, $8E, $D6, $8E, $DE, $8E; $8DD7 unread
	.byte $E4, $8E, $E9, $8E, $EF, $8E, $F6, $8E, $FD, $8E, $03, $8F, $0A, $8F, $19, $8F; $8DE7 unread
	.byte $28, $8F, $37, $8F, $46, $8F, $4B, $8F, $4C, $8F, $5C, $8F, $14, $25, $34, $30; $8DF7 unread
	.byte $11, $FF, $16, $25, $34, $30, $11, $FF                  ; $8E07 unread
	.byte $15, $16, $15, $14, $13, $FF                            ; $8E0F read
	.byte $14, $25, $34, $43, $52, $FF, $18, $17, $16, $15, $14, $13, $FF, $14, $25, $36; $8E15 unread
	.byte $35, $34, $FF, $17, $28, $37, $30, $12, $FF, $17, $16, $15, $14, $13, $FF, $14; $8E25 unread
	.byte $15, $16, $15, $14, $13, $FF, $16, $25, $34, $FF, $16, $15, $34, $43, $52, $FF; $8E35 unread
	.byte $14, $14, $34, $43, $52, $FF, $17, $16, $25, $44, $63, $FB, $53, $52, $FE, $FF; $8E45 unread
	.byte $16, $15, $34, $43, $52, $FF, $1A, $24, $23, $12, $11, $FF, $19, $25, $34, $43; $8E55 unread
	.byte $FF, $1A, $16, $15, $44, $30, $11, $FF, $1F, $17, $26, $35, $44, $53, $FF, $16; $8E65 unread
	.byte $15, $24, $33, $43, $FF, $17, $15, $14, $43, $FF, $1B, $16, $25, $34, $43, $FF; $8E75 unread
	.byte $1F, $18, $27, $36, $45, $54, $FF, $19, $16, $25, $34, $43, $FF, $1B, $17, $26; $8E85 unread
	.byte $35, $44, $53, $FF, $16, $16, $15, $14, $13, $FF, $1F, $19, $28, $37, $46, $55; $8E95 unread
	.byte $64, $73, $FF, $18, $35, $24, $13, $FF, $17, $16, $35, $34, $33, $12, $FF, $15; $8EA5 unread
	.byte $16, $15, $14, $13, $FF, $1B, $17, $26, $35, $44, $53, $FF, $1A, $18, $17, $16; $8EB5 unread
	.byte $15, $FF, $18, $16, $25, $34, $43, $FF, $1F, $17, $26, $35, $44, $33, $20, $12; $8EC5 unread
	.byte $FF, $1B, $18, $26, $35, $44, $53, $62, $FF, $16, $15, $24, $33, $42, $FF, $14; $8ED5 unread
	.byte $25, $34, $43, $FF, $15, $27, $16, $15, $14, $FF, $1D, $29, $28, $37, $46, $55; $8EE5 unread
	.byte $FF, $1C, $18, $17, $16, $15, $14, $FF, $14, $16, $15, $14, $13, $FF, $14, $14; $8EF5 unread
	.byte $35, $44, $53, $42, $FF, $FB, $11, $12, $13, $12, $11, $10, $1F, $1E, $1D, $1E; $8F05 unread
	.byte $1F, $10, $FE, $FF, $FB, $11, $12, $23, $12, $11, $20, $1F, $1E, $2D, $1E, $1F; $8F15 unread
	.byte $10, $FE, $FF, $FB, $11, $12, $13, $12, $11, $10, $1F, $1E, $2D, $1E, $1F, $10; $8F25 unread
	.byte $FE, $FF, $FB, $11, $12, $13, $12, $11, $20, $1F, $1E, $1D, $1E, $1F, $20, $FE; $8F35 unread
	.byte $FF, $FB, $10, $17, $FE, $FF, $FF, $50, $FB, $11, $12, $13, $12, $11, $10, $1F; $8F45 unread
	.byte $1E, $1D, $1E, $1F, $10, $FE, $FF, $FB, $11, $12, $14, $12, $11, $10, $1F, $1E; $8F55 unread
	.byte $2D, $1E, $1F, $10, $FE, $FF, $0F, $00, $05, $20, $0C, $00, $00, $14, $0D, $00; $8F65 unread
	.byte $00, $14, $0E, $00, $00, $14, $0F, $00, $00, $14, $0F, $00, $05, $20, $09, $00; $8F75 unread
	.byte $0D, $01, $0D, $00, $0E, $2C, $0D, $00, $0E, $2C, $0D, $00, $0E, $2C, $0D, $00; $8F85 unread
	.byte $0E, $2C, $0D, $00, $0E, $2C, $0D, $00, $0E, $2C, $0D, $00, $0E, $2C, $0D, $00; $8F95 unread
	.byte $0E, $2C, $0D, $00, $0E, $2C, $0D, $00, $0E, $2C, $0D, $00, $0E, $2C, $0D, $00; $8FA5 unread
	.byte $19, $2C, $0D, $00, $24, $2C, $0D, $00, $2F, $2C, $0D, $00, $3A, $2C, $0D, $00; $8FB5 unread
	.byte $3A, $2C, $0D, $00, $45, $2C, $0D, $00, $50, $2C, $0D, $00, $5B, $2C, $0D, $00; $8FC5 unread
	.byte $66, $2C, $0D, $00, $71, $2C, $01, $45, $24, $21, $11, $FF, $01, $A2, $A1, $71; $8FD5 unread
	.byte $61, $51, $50, $51, $50, $51, $50, $41, $FF, $01, $EE, $86, $34, $33, $24, $13; $8FE5 unread
	.byte $12, $12, $FF                                           ; $8FF5 unread
dat_1D_8FF8:
	.byte $28, $29                                                ; $8FF8 read
	.byte $2A, $2B, $2C, $2D, $2E, $2F, $30, $31, $32, $33, $34, $35, $36, $37, $06, $07; $8FFA unread
	.byte $08, $09, $0A, $0B, $0C, $0D, $0E, $0F, $10, $11, $12, $13, $14, $15, $16, $17; $900A unread
	.byte $18, $19, $1A, $1B, $1C, $1D, $1E, $1F, $20, $21, $22, $23, $24, $25; $901A unread
dat_1D_9028:
	.byte $00, $00, $8D, $8D, $91, $8D, $95, $8D, $99, $8D, $9D, $8D, $EF, $9B, $0E, $9C; $9028 unread
	.byte $33, $9C, $A9, $9C, $BE, $9C, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9038 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9048 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9058 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9068 unread
	.byte $86, $90, $92, $91                                      ; $9078 read
	.byte $88, $93, $21, $95, $C0, $97, $4B, $9A, $00, $00        ; $907C unread
	.byte $02, $00, $90, $90, $01, $E9, $90, $02, $48, $91, $E9, $30, $EA, $03, $D6, $70; $9086 read
	.byte $02, $12, $E2, $41, $C1, $C1, $C1, $41, $C1, $C1, $C1, $C1, $41, $C1, $31, $C1; $9096 read
	.byte $21, $C1, $11                                           ; $90A6 read
	.byte $C1, $01, $C1, $E3, $B1, $C1, $A1, $C1, $91, $40, $50, $40, $30, $43, $43, $E4; $90A9 unread
	.byte $93, $E3, $B2, $B0, $B1, $41, $41, $31, $43, $92, $90, $91, $41, $21, $11, $23; $90B9 unread
	.byte $00, $20, $00, $20, $40, $50, $40, $50, $40, $80, $40, $80, $40, $B0, $40, $B0; $90C9 unread
	.byte $E2, $90, $40, $00, $E3, $90, $E2, $41, $01, $E3, $97, $FE, $FF, $90, $90, $FD; $90D9 unread
	.byte $EA, $03, $D6, $70, $02, $12, $E3, $40, $E2, $01, $E3, $40, $E2, $01, $E3, $41; $90E9 read
	.byte $C1, $41, $71, $41, $41, $E4, $70, $E3, $40, $E4, $71, $C1, $71, $C1, $71, $C1; $90F9 read
	.byte $E3, $41, $C1, $41, $C1, $41, $C1, $41, $C1, $E4, $71, $C1, $71, $C1, $91, $C1; $9109 unread
	.byte $E3, $01, $E4, $91, $41, $71, $B1, $E3, $41, $73, $E4, $B1, $71, $91, $B0, $E3; $9119 unread
	.byte $00, $41, $21, $E4, $71, $C1, $71, $C1, $41, $71, $01, $41, $41, $B1, $41, $B1; $9129 unread
	.byte $91, $41, $E3, $01, $E4, $41, $91, $91, $C1, $91, $FE, $FF, $E9, $90, $FD; $9139 unread
	.byte $EA, $03, $D6, $02, $E3, $41, $41, $41, $41, $71, $71, $71, $71, $41, $C1, $31; $9148 read
	.byte $C1, $21, $C1, $11, $C1                                 ; $9158 read
	.byte $41, $C1, $41, $C1, $41, $C1, $41, $C1, $41, $41, $01, $01, $41, $41, $91, $C1; $915D unread
	.byte $41, $C1, $41, $C1, $71, $C1, $71, $C1, $41, $C1, $41, $C1, $71, $71, $71, $71; $916D unread
	.byte $01, $C1, $01, $01, $41, $C1, $41, $41, $41, $C1, $41, $C1, $91, $C1, $91, $91; $917D unread
	.byte $FE, $FF, $48, $91, $FD                                 ; $918D unread
	.byte $02, $00, $9C, $91, $01, $53, $92, $02, $EE, $92, $E9, $30, $EA, $01, $D5, $70; $9192 read
	.byte $02, $12, $E4, $91, $E3, $41, $01, $41, $E4, $91, $E3, $41, $01, $41, $21, $91; $91A2 read
	.byte $51, $91, $41, $91, $01, $41, $01, $41, $91, $41        ; $91B2 read
	.byte $E4, $91, $E3, $41, $01, $11, $21, $53, $91, $51, $93, $E2, $21, $E3, $41, $E4; $91BC unread
	.byte $81, $B1, $E3, $41, $E4, $81, $B1, $E3, $41, $E4, $81, $41, $91, $E3, $01, $41; $91CC unread
	.byte $E4, $91, $E3, $01, $E4, $91, $41, $51, $91, $E3, $21, $E4, $51, $91, $E3, $21; $91DC unread
	.byte $E4, $51, $91, $B1, $81, $41, $B1, $81, $41, $B1, $81, $91, $C1, $E3, $01, $C1; $91EC unread
	.byte $41, $C1, $41, $C1, $01, $E4, $91, $E3, $01, $E4, $91, $E3, $41, $C1, $41, $41; $91FC unread
	.byte $E4, $93, $E3, $11, $41, $E4, $83, $E3, $11, $41, $E4, $61, $91, $E3, $13, $E4; $920C unread
	.byte $91, $E3, $11, $63, $41, $E4, $81, $B1, $E3, $41, $21, $E4, $81, $B1, $E3, $21; $921C unread
	.byte $13, $E4, $B1, $97, $91, $E3, $61, $21, $63, $93, $81, $61, $43, $E4, $81, $B3; $922C unread
	.byte $E3, $41, $21, $11, $E4, $B1, $E3, $11, $23, $E4, $41, $81, $E3, $13, $E4, $B1; $923C unread
	.byte $9B, $91, $FE, $FF, $9C, $91, $FD                       ; $924C unread
	.byte $EA, $01, $D5, $70, $02, $12, $E3, $91, $E2, $03, $E3, $93, $41, $93, $21, $41; $9253 read
	.byte $51, $E2, $21, $03, $E3, $91, $E2, $01, $C0, $E3, $40, $B0, $40, $90, $40, $80; $9263 read
	.byte $40, $90, $40, $80, $40, $70, $40, $50, $40, $21, $21, $21, $21, $E2, $21, $21; $9273 unread
	.byte $21, $21, $E3, $B1, $83, $41, $B1, $81, $43, $91, $E2, $03, $93, $43, $E3, $91; $9283 unread
	.byte $E2, $21, $53, $93, $53, $21, $E3, $41, $83, $B3, $E2, $41, $23, $01, $E3, $91; $9293 unread
	.byte $E2, $01, $E3, $91, $B1, $81, $B1, $81, $9F, $91, $11, $41, $91, $81, $11, $41; $92A3 unread
	.byte $81, $63, $11, $61, $67, $41, $83, $B3, $E2, $41, $23, $01, $E3, $91, $E2, $01; $92B3 unread
	.byte $E3, $91, $B1, $81, $B1, $81, $91, $C1, $C1, $91, $91, $C1, $C1, $91, $91, $11; $92C3 unread
	.byte $41, $91, $81, $11, $41, $81, $63, $11, $61, $67, $41, $E4, $81, $B1, $E3, $41; $92D3 unread
	.byte $21, $E4, $81, $B1, $E3, $21, $FE, $FF, $53, $92, $FD   ; $92E3 unread
	.byte $EA, $01, $D5, $02, $E3, $41, $C1, $C1, $41, $41, $C1, $41, $41, $21, $C1, $21; $92EE read
	.byte $21, $41, $C1, $41, $41, $41, $C1, $41, $C1             ; $92FE read
	.byte $41, $C1, $C1, $41, $21, $C1, $21, $21, $21, $C1, $C1, $21, $41, $C1, $41, $C1; $9307 unread
	.byte $41, $C1, $C1, $41, $41, $C1, $91, $C1, $91, $C1, $91, $C1, $21, $C1, $51, $C1; $9317 unread
	.byte $21, $C1, $51, $C1, $41, $C1, $71, $C1, $41, $C1, $71, $C1, $41, $C1, $C1, $91; $9327 unread
	.byte $41, $C1, $C1, $91, $41, $C1, $41, $C1, $91, $C1, $91, $C1, $91, $C1, $91, $C1; $9337 unread
	.byte $41, $C1, $41, $41, $11, $C1, $11, $C1, $11, $C1, $11, $C1, $41, $C1, $41, $C1; $9347 unread
	.byte $21, $C1, $21, $C1, $01, $C1, $41, $C1, $41, $C1, $41, $C1, $21, $C1, $51, $C1; $9357 unread
	.byte $41, $C1, $21, $C1, $41, $C1, $41, $C1, $41, $C1, $71, $C1, $41, $C1, $21, $C1; $9367 unread
	.byte $41, $C1, $11, $C1, $41, $C1, $91, $C1, $91, $C1, $91, $91, $FE, $FF, $EE, $92; $9377 unread
	.byte $FD, $02, $00, $92, $93, $01, $43, $94, $02, $B0, $94, $E9, $30, $EA, $03, $D6; $9387 unread
	.byte $70, $02, $12, $E4, $01, $71, $E3, $01, $41, $71, $E2, $01, $E3, $71, $41, $01; $9397 unread
	.byte $51, $91, $E2, $01, $51, $01, $E3, $91, $51, $71, $51, $41, $21, $41, $51, $41; $93A7 unread
	.byte $21, $01, $21, $43, $21, $51, $21, $51, $41, $01, $E4, $71, $E3, $01, $41, $71; $93B7 unread
	.byte $E2, $01, $E3, $71, $00, $20, $41, $50, $70, $91, $E2, $01, $E3, $91, $71, $51; $93C7 unread
	.byte $B1, $71, $51, $21, $00, $40, $70, $40, $00, $40, $70, $40, $E4, $B0, $E3, $20; $93D7 unread
	.byte $70, $20, $E4, $B0, $E3, $20, $70, $20, $E4, $70, $B0, $E3, $20, $50, $70, $50; $93E7 unread
	.byte $20, $E4, $B0, $40, $70, $40, $70, $40, $70, $40, $E3, $00, $00, $40, $00, $40; $93F7 unread
	.byte $20, $40, $70, $40, $E4, $90, $E3, $00, $E4, $90, $E3, $00, $E4, $90, $E3, $00; $9407 unread
	.byte $50, $00, $90, $70, $70, $50, $70, $40, $50, $20, $E4, $70, $B0, $E3, $20, $70; $9417 unread
	.byte $B0, $70, $20, $E4, $B0, $70, $B0, $E3, $20, $70, $B0, $70, $20, $E4, $B0, $E3; $9427 unread
	.byte $01, $01, $03, $C3, $C3, $C3, $C3, $FE, $FF, $92, $93, $FD, $EA, $03, $D6, $70; $9437 unread
	.byte $02, $12, $E3, $01, $21, $43, $E2, $03, $E3, $B3, $91, $55, $21, $41, $53, $B3; $9447 unread
	.byte $93, $81, $95, $41, $51, $73, $51, $25, $03, $E4, $B1, $E3, $01, $07, $41, $E2; $9457 unread
	.byte $01, $E3, $91, $51, $91, $53, $91, $E2, $21, $E3, $B1, $51, $21, $41, $03, $41; $9467 unread
	.byte $E4, $71, $B1, $E3, $21, $51, $71, $B1, $E2, $21, $51, $E4, $41, $71, $B1, $E3; $9477 unread
	.byte $01, $41, $71, $B1, $E2, $01, $E4, $91, $E3, $01, $41, $51, $91, $E2, $01, $41; $9487 unread
	.byte $51, $21, $E3, $71, $E2, $71, $E3, $71, $E2, $51, $21, $E3, $B1, $71, $E2, $07; $9497 unread
	.byte $C3, $C3, $C3, $C3, $FE, $FF, $43, $94, $FD, $EA, $03, $D6, $02, $E3, $01, $00; $94A7 unread
	.byte $00, $41, $01, $41, $01, $41, $71, $51, $50, $50, $51, $51, $51, $C1, $51, $C1; $94B7 unread
	.byte $21, $41, $51, $71, $41, $C1, $41, $C1, $01, $C1, $01, $C1, $21, $C1, $21, $21; $94C7 unread
	.byte $41, $C1, $01, $C1, $41, $C1, $01, $C1, $01, $41, $21, $51, $41, $C1, $21, $C1; $94D7 unread
	.byte $71, $C1, $21, $C1, $01, $C1, $01, $C1, $21, $C1, $71, $C1, $21, $21, $21, $21; $94E7 unread
	.byte $41, $C1, $41, $C1, $01, $C1, $41, $C1, $51, $C1, $51, $C1, $51, $C1, $21, $C1; $94F7 unread
	.byte $21, $21, $71, $C1, $21, $21, $71, $71, $01, $01, $01, $01, $51, $01, $51, $91; $9507 unread
	.byte $71, $20, $20, $71, $21, $FE, $FF, $B0, $94, $FD, $02, $00, $2B, $95, $01, $07; $9517 unread
	.byte $96, $02, $F6, $96, $E9, $30, $EA, $04, $D5, $70, $02, $12, $E3, $01, $E4, $71; $9527 unread
	.byte $91, $71, $B1, $71, $E3, $01, $E4, $71, $E3, $21, $E4, $91, $A1, $91, $B1, $91; $9537 unread
	.byte $E3, $01, $E4, $91, $E3, $51, $E4, $91, $E3, $01, $E4, $91, $E3, $21, $E4, $91; $9547 unread
	.byte $E3, $41, $E4, $91, $E3, $51, $41, $21, $01, $E4, $B1, $E3, $21, $01, $E4, $B1; $9557 unread
	.byte $91, $B1, $E3, $01, $41, $E4, $91, $B1, $E3, $01, $41, $E4, $B1, $E3, $01, $41; $9567 unread
	.byte $71, $E4, $B1, $E3, $01, $41, $71, $01, $01, $E2, $03, $E3, $01, $01, $B3, $01; $9577 unread
	.byte $91, $01, $71, $01, $51, $01, $41, $21, $E4, $71, $B1, $E3, $01, $21, $41, $53; $9587 unread
	.byte $41, $51, $51, $71, $71, $91, $91, $B1, $21, $41, $41, $51, $51, $71, $71, $91; $9597 unread
	.byte $01, $11, $21, $31, $41, $51, $61, $71, $91, $71, $41, $01, $91, $71, $41, $01; $95A7 unread
	.byte $51, $73, $91, $21, $43, $51, $E4, $71, $91, $B1, $E3, $01, $21, $41, $51, $71; $95B7 unread
	.byte $0F, $21, $E4, $71, $B1, $E3, $01, $21, $41, $53, $41, $51, $51, $71, $71, $91; $95C7 unread
	.byte $91, $B1, $21, $41, $41, $51, $51, $71, $71, $91, $01, $11, $21, $31, $41, $51; $95D7 unread
	.byte $61, $71, $91, $71, $41, $01, $91, $71, $41, $01, $51, $73, $91, $21, $43, $51; $95E7 unread
	.byte $E4, $71, $91, $B1, $E3, $01, $21, $41, $51, $71, $0F, $FE, $FF, $2B, $95, $FD; $95F7 unread
	.byte $EA, $04, $D5, $70, $02, $12, $E3, $01, $E4, $41, $E3, $21, $E4, $41, $E3, $41; $9607 unread
	.byte $E4, $41, $E3, $51, $E4, $41, $51, $C1, $41, $71, $41, $C1, $41, $C1, $E3, $21; $9617 unread
	.byte $E4, $B1, $71, $41, $91, $41, $B1, $41, $E3, $01, $C1, $E4, $71, $C1, $71, $C1; $9627 unread
	.byte $71, $C1, $E3, $45, $91, $E2, $05, $E3, $91, $41, $C1, $71, $C1, $B1, $C1, $71; $9637 unread
	.byte $C1, $E4, $41, $41, $E3, $41, $E4, $41, $41, $41, $E3, $41, $E4, $41, $E3, $01; $9647 unread
	.byte $C1, $41, $C1, $51, $C1, $71, $C1, $E4, $71, $C1, $71, $C1, $71, $C1, $E3, $21; $9657 unread
	.byte $41, $21, $21, $41, $41, $51, $51, $71, $21, $41, $01, $21, $21, $41, $41, $51; $9667 unread
	.byte $01, $C1, $21, $C1, $41, $C1, $C1, $C1, $E4, $91, $E3, $41, $01, $41, $E4, $91; $9677 unread
	.byte $E3, $41, $01, $41, $21, $41, $51, $71, $E4, $B1, $E3, $01, $21, $41, $21, $C1; $9687 unread
	.byte $E4, $71, $C1, $E3, $21, $C1, $21, $41, $E4, $01, $41, $71, $E3, $01, $41, $71; $9697 unread
	.byte $E2, $01, $E3, $71, $21, $E4, $71, $B1, $E3, $01, $21, $41, $53, $41, $51, $51; $96A7 unread
	.byte $71, $71, $91, $91, $B1, $21, $41, $41, $51, $51, $71, $71, $91, $01, $11, $21; $96B7 unread
	.byte $31, $41, $51, $61, $71, $91, $41, $03, $E4, $91, $E3, $01, $41, $71, $51, $41; $96C7 unread
	.byte $21, $41, $E4, $71, $91, $E3, $41, $21, $E4, $71, $51, $41, $21, $71, $51, $41; $96D7 unread
	.byte $21, $E3, $03, $E4, $41, $71, $E3, $05, $E4, $71, $FE, $FF, $07, $96, $FD, $EA; $96E7 unread
	.byte $04, $D5, $02, $E3, $01, $C1, $41, $C1, $41, $C1, $21, $C1, $21, $C1, $41, $C1; $96F7 unread
	.byte $41, $C1, $41, $C1, $21, $C1, $41, $C1, $41, $C1, $41, $C1, $01, $C1, $01, $01; $9707 unread
	.byte $01, $C1, $01, $01, $41, $C1, $91, $C1, $41, $C1, $91, $C1, $41, $C1, $71, $71; $9717 unread
	.byte $41, $C1, $C1, $41, $41, $C1, $41, $C1, $41, $C1, $41, $C1, $01, $C1, $41, $C1; $9727 unread
	.byte $51, $C1, $71, $C1, $71, $C1, $71, $C1, $71, $C1, $71, $C1, $41, $C1, $41, $C1; $9737 unread
	.byte $41, $C1, $C1, $41, $21, $C1, $21, $C1, $41, $C1, $41, $C1, $01, $C1, $21, $C1; $9747 unread
	.byte $41, $C1, $01, $01, $41, $C1, $41, $C1, $41, $C1, $41, $C1, $21, $C1, $21, $C1; $9757 unread
	.byte $41, $C1, $71, $C1, $21, $C1, $71, $C1, $21, $C1, $21, $C1, $01, $C1, $41, $C1; $9767 unread
	.byte $71, $C1, $41, $C1, $21, $C1, $21, $C1, $21, $C1, $21, $C1, $41, $C1, $21, $C1; $9777 unread
	.byte $41, $C1, $51, $C1, $21, $C1, $41, $C1, $21, $C1, $41, $C1, $01, $C1, $21, $C1; $9787 unread
	.byte $41, $C1, $21, $C1, $41, $C1, $41, $C1, $41, $C1, $41, $41, $51, $41, $21, $41; $9797 unread
	.byte $71, $C1, $41, $C1, $71, $51, $41, $21, $71, $51, $41, $21, $01, $C1, $01, $C1; $97A7 unread
	.byte $01, $01, $C1, $01, $FE, $FF, $F6, $96, $FD, $02, $00, $CA, $97, $01, $BF, $98; $97B7 unread
	.byte $02, $A9, $99, $E9, $30, $EA, $04, $D5, $70, $02, $12, $E4, $41, $71, $21, $51; $97C7 unread
	.byte $41, $C1, $41, $C1, $E3, $21, $C1, $01, $C1, $E4, $71, $71, $E3, $21, $21, $21; $97D7 unread
	.byte $20, $40, $51, $40, $20, $E4, $B1, $B0, $E3, $00, $21, $C1, $E4, $70, $70, $70; $97E7 unread
	.byte $70, $E3, $40, $40, $40, $40, $20, $20, $20, $20, $01, $C1, $E2, $01, $E3, $B1; $97F7 unread
	.byte $91, $C1, $71, $51, $41, $C1, $91, $71, $51, $C1, $41, $C1, $41, $C1, $51, $20; $9807 unread
	.byte $50, $41, $C1, $41, $00, $40, $21, $C1, $E4, $71, $91, $B1, $71, $E3, $07, $20; $9817 unread
	.byte $40, $20, $40, $51, $51, $E4, $B0, $E3, $00, $E4, $B0, $E3, $00, $21, $21, $E4; $9827 unread
	.byte $70, $E3, $70, $E4, $70, $E3, $70, $40, $E2, $40, $E3, $40, $E2, $00, $E3, $20; $9837 unread
	.byte $20, $20, $10, $01, $C1, $E2, $01, $E3, $B1, $90, $70, $91, $71, $51, $40, $50; $9847 unread
	.byte $71, $90, $50, $40, $20, $51, $C1, $40, $00, $E4, $B0, $E3, $00, $41, $C1, $51; $9857 unread
	.byte $C0, $50, $41, $C0, $40, $21, $C0, $20, $E4, $B1, $C1, $71, $91, $B1, $71, $E3; $9867 unread
	.byte $07, $E4, $70, $E3, $70, $E4, $70, $E3, $70, $40, $E2, $40, $E3, $40, $E2, $00; $9877 unread
	.byte $E3, $20, $20, $20, $10, $01, $C1, $E2, $01, $E3, $B1, $90, $70, $91, $71, $51; $9887 unread
	.byte $40, $50, $71, $90, $50, $40, $20, $51, $C1, $40, $00, $E4, $B0, $E3, $00, $41; $9897 unread
	.byte $C1, $51, $C0, $50, $41, $C0, $40, $21, $C0, $20, $E4, $B1, $C1, $71, $91, $B1; $98A7 unread
	.byte $71, $E3, $07, $FE, $FF, $CA, $97, $FD, $EA, $04, $D5, $70, $02, $12, $E3, $70; $98B7 unread
	.byte $00, $20, $40, $51, $C1, $90, $C0, $80, $C0, $70, $C0, $60, $C0, $50, $E4, $B0; $98C7 unread
	.byte $E3, $00, $20, $41, $C1, $20, $40, $00, $20, $50, $70, $40, $50, $50, $80, $50; $98D7 unread
	.byte $80, $50, $90, $50, $90, $20, $40, $20, $40, $50, $70, $50, $70, $0B, $E4, $01; $98E7 unread
	.byte $21, $E3, $40, $40, $40, $00, $51, $40, $50, $20, $20, $20, $E4, $B0, $E3, $41; $98F7 unread
	.byte $20, $40, $00, $E4, $91, $E3, $00, $50, $21, $50, $80, $41, $80, $90, $C0, $90; $9907 unread
	.byte $C0, $50, $50, $50, $C0, $71, $50, $70, $40, $40, $40, $00, $51, $40, $50, $20; $9917 unread
	.byte $20, $20, $E4, $B0, $E3, $41, $20, $00, $07, $E4, $71, $71, $E3, $21, $51, $E4; $9927 unread
	.byte $71, $71, $E3, $51, $21, $0B, $00, $20, $40, $50, $70, $70, $70, $40, $91, $70; $9937 unread
	.byte $90, $20, $20, $20, $E4, $B0, $E3, $71, $50, $70, $E4, $91, $E3, $01, $51, $91; $9947 unread
	.byte $41, $C1, $C1, $41, $20, $50, $91, $41, $C1, $20, $50, $71, $21, $E4, $71, $E3; $9957 unread
	.byte $20, $20, $20, $E4, $B0, $E3, $41, $21, $07, $0B, $00, $20, $40, $50, $70, $70; $9967 unread
	.byte $70, $40, $91, $70, $90, $20, $20, $20, $E4, $B0, $E3, $71, $50, $70, $E4, $91; $9977 unread
	.byte $E3, $01, $51, $91, $41, $C1, $C1, $41, $20, $50, $91, $41, $C1, $20, $50, $71; $9987 unread
	.byte $21, $E4, $71, $E3, $20, $20, $20, $E4, $B0, $E3, $41, $21, $07, $FE, $FF, $BF; $9997 unread
	.byte $98, $FD, $EA, $04, $D5, $02, $E3, $71, $C1, $41, $C1, $51, $C1, $51, $C1, $21; $99A7 unread
	.byte $C1, $41, $C1, $41, $C1, $21, $C1, $51, $C1, $51, $51, $51, $C1, $51, $51, $01; $99B7 unread
	.byte $C1, $01, $C1, $01, $C1, $C1, $01, $41, $C1, $21, $C1, $21, $C1, $41, $C1, $51; $99C7 unread
	.byte $51, $21, $21, $41, $41, $41, $41, $21, $21, $21, $21, $41, $C1, $21, $C1, $21; $99D7 unread
	.byte $C1, $41, $C1, $01, $C1, $01, $01, $71, $71, $21, $C1, $71, $71, $21, $C1, $01; $99E7 unread
	.byte $C1, $41, $C1, $01, $C1, $01, $C1, $41, $C1, $41, $C1, $21, $C1, $21, $C1, $51; $99F7 unread
	.byte $C1, $51, $C1, $41, $C1, $41, $C1, $21, $C1, $41, $C1, $21, $C1, $21, $21, $71; $9A07 unread
	.byte $C1, $71, $C1, $01, $C1, $01, $C1, $01, $C1, $41, $C1, $01, $C1, $01, $C1, $41; $9A17 unread
	.byte $C1, $41, $C1, $21, $C1, $21, $C1, $51, $C1, $51, $C1, $41, $C1, $41, $C1, $21; $9A27 unread
	.byte $C1, $41, $C1, $21, $C1, $21, $21, $71, $C1, $71, $C1, $01, $C1, $01, $C1, $FE; $9A37 unread
	.byte $FF, $A9, $99, $FD, $02, $00, $55, $9A, $01, $0C, $9B, $02, $95, $9B, $E9, $30; $9A47 unread
	.byte $EA, $04, $D6, $70, $02, $12, $E4, $70, $50, $40, $20, $70, $50, $40, $20, $70; $9A57 unread
	.byte $50, $40, $20, $70, $50, $40, $20, $50, $40, $20, $00, $50, $40, $20, $00, $50; $9A67 unread
	.byte $40, $20, $00, $50, $40, $20, $00, $20, $30, $40, $50, $60, $70, $80, $90, $A0; $9A77 unread
	.byte $B0, $E3, $00, $20, $40, $50, $40, $30, $E4, $71, $90, $70, $71, $90, $70, $51; $9A87 unread
	.byte $70, $50, $51, $70, $50, $40, $40, $E5, $70, $70, $E4, $40, $40, $E5, $70, $70; $9A97 unread
	.byte $E4, $40, $40, $E5, $70, $70, $E4, $40, $40, $70, $70, $90, $E3, $00, $20, $30; $9AA7 unread
	.byte $40, $50, $70, $80, $E4, $90, $E3, $00, $20, $30, $40, $50, $70, $80, $90, $40; $9AB7 unread
	.byte $00, $E4, $B0, $90, $40, $00, $E5, $B0, $E4, $92, $90, $E3, $01, $E4, $91, $E3; $9AC7 unread
	.byte $20, $40, $51, $50, $70, $91, $90, $E2, $20, $51, $E4, $90, $E3, $20, $51, $E4; $9AD7 unread
	.byte $40, $70, $B0, $70, $B0, $E3, $40, $E4, $B0, $E3, $40, $70, $40, $70, $B0, $70; $9AE7 unread
	.byte $B0, $E2, $41, $E3, $91, $90, $90, $91, $90, $90, $41, $40, $40, $41, $40, $40; $9AF7 unread
	.byte $FE, $FF, $55, $9A, $FD, $EA, $04, $D6, $70, $02, $12, $E2, $02, $E3, $70, $41; $9B07 unread
	.byte $C1, $71, $C1, $71, $C1, $52, $40, $21, $C1, $91, $C1, $91, $91, $E4, $20, $30; $9B17 unread
	.byte $40, $50, $60, $70, $80, $90, $A0, $B0, $E3, $00, $20, $40, $50, $40, $30, $E4; $9B27 unread
	.byte $71, $90, $70, $71, $90, $70, $51, $70, $50, $51, $70, $50, $E3, $01, $71, $41; $9B37 unread
	.byte $E2, $01, $E3, $71, $41, $E2, $01, $E3, $41, $E4, $90, $E3, $00, $20, $30, $40; $9B47 unread
	.byte $50, $70, $80, $E4, $90, $E3, $00, $20, $30, $40, $50, $70, $80, $92, $40, $02; $9B57 unread
	.byte $E4, $B0, $92, $90, $E3, $01, $E4, $91, $91, $E3, $21, $51, $91, $E2, $21, $21; $9B67 unread
	.byte $21, $21, $42, $40, $71, $41, $E3, $B1, $71, $41, $C1, $01, $00, $00, $41, $40; $9B77 unread
	.byte $40, $E4, $91, $90, $90, $E3, $01, $00, $00, $FE, $FF, $0C, $9B, $FD, $EA, $04; $9B87 unread
	.byte $D6, $02, $E3, $72, $70, $71, $71, $72, $70, $71, $C1, $51, $C1, $21, $C1, $51; $9B97 unread
	.byte $C1, $71, $21, $71, $C1, $21, $C1, $41, $C1, $51, $C1, $41, $C1, $41, $C1, $21; $9BA7 unread
	.byte $C1, $21, $C1, $01, $C1, $41, $C1, $01, $C1, $41, $C1, $42, $40, $21, $C1, $41; $9BB7 unread
	.byte $C1, $41, $C1, $41, $C1, $41, $C1, $41, $41, $C1, $41, $21, $C1, $21, $21, $21; $9BC7 unread
	.byte $C1, $21, $C1, $41, $C1, $C1, $41, $41, $C1, $C1, $41, $91, $C1, $C1, $91, $91; $9BD7 unread
	.byte $C1, $C1, $91, $FE, $FF, $95, $9B, $FD, $00, $04, $F3, $9B, $01, $70, $88, $B0; $9BE7 unread
	.byte $64, $B0, $15, $B0, $59, $B0, $11, $FB, $B0, $50, $FE, $04, $FB, $B0, $15, $FE; $9BF7 unread
	.byte $03, $FB, $B0, $64, $FE, $04, $FF, $00, $05, $12, $9C, $01, $FB, $EE, $EF, $FE; $9C07 unread
	.byte $02, $01, $EF, $F8, $EF, $EC, $EB, $00, $00, $EB, $EB, $EB, $02, $DB, $CD, $BC; $9C17 unread
	.byte $AB, $9B, $BB, $7B, $6B, $03, $5B, $4B, $3C, $2C, $1B, $FF, $01, $04, $3A, $9C; $9C27 unread
	.byte $05, $6A, $9C, $01, $70, $A2, $FB, $F3, $BA, $83, $97, $53, $37, $23, $17, $FE; $9C37 unread
	.byte $18, $FB, $B3, $8A, $33, $37, $23, $27, $13, $27, $FE, $03, $FB, $73, $8A, $33; $9C47 unread
	.byte $37, $23, $27, $13, $27, $FE, $03, $FB, $43, $8A, $33, $37, $23, $27, $13, $27; $9C57 unread
	.byte $FE, $03, $FF, $02, $FB, $6E, $5E, $FE, $03, $02, $FB, $EA, $EF, $FE, $02, $0A; $9C67 unread
	.byte $EE, $01, $EF, $02, $FB, $EA, $EF, $FE, $04, $0A, $ED, $01, $EF, $0A, $ED, $ED; $9C77 unread
	.byte $03, $FB, $E9, $EF, $FE, $04, $0A, $ED, $01, $EF, $03, $EA, $EF, $0A, $ED, $01; $9C87 unread
	.byte $EF, $07, $EC, $EB, $DB, $CB, $BB, $AB, $9B, $8B, $7B, $6B, $5C, $4B, $3B, $2C; $9C97 unread
	.byte $1C, $FF, $00, $04, $AD, $9C, $03, $33, $83, $64, $33, $B1, $7D, $70, $7F, $50; $9CA7 unread
	.byte $5F, $40, $5F, $30, $5F, $00, $FF, $00, $04, $C2, $9C, $0F, $10, $AA, $F0, $EF; $9CB7 unread
	.byte $FF, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9CC7 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9CD7 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9CE7 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9CF7 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9D07 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9D17 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9D27 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9D37 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9D47 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9D57 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9D67 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9D77 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9D87 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9D97 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9DA7 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9DB7 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9DC7 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9DD7 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9DE7 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9DF7 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9E07 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9E17 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9E27 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9E37 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9E47 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9E57 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9E67 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9E77 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9E87 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9E97 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9EA7 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9EB7 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9EC7 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9ED7 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9EE7 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9EF7 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F07 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F17 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F27 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F37 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F47 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F57 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F67 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F77 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F87 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F97 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9FA7 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9FB7 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9FC7 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9FD7 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9FE7 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00             ; $9FF7 unread

