; BANK_1C: ROM chunks $1C
.include "symbols.inc"
.include "globals.inc"
.segment "BANK_1C"

; ROM chunk $1C  file offset $38010-$3A00F  mapped at $8000-$9FFF
; switchable 8K bank ($8000-$9FFF through $4107)
; coverage: 567 code bytes (524 seen executing), 127 data bytes read, 0 gfx, 7470 never touched

	.byte $38                                                     ; $8000 read
	.byte $39, $3A                                                ; $8001 unread
	.byte $15, $E0                                                ; $8003 read
	.byte $15, $E0, $15, $E0                                      ; $8005 unread
	.byte $45, $E1                                                ; $8009 read
	.byte $45, $E1, $45, $E1                                      ; $800B unread
	.byte $10, $84                                                ; $800F read
	.byte $04, $84, $00, $84                                      ; $8011 unread
	.byte $06, $E0                                                ; $8015 read
	.byte $0B, $E0, $10, $E0                                      ; $8017 unread
	.byte $18, $84                                                ; $801B read
	.byte $0C, $84, $08, $84                                      ; $801D unread
	.byte $34                                                     ; $8021 read
	.byte $35, $36, $37                                           ; $8022 unread
	.byte $00, $80                                                ; $8025 read
	.byte $00, $80, $00, $80, $00, $80                            ; $8027 unread
	.byte $97, $8D                                                ; $802D read
	.byte $98, $8C, $C3, $8E, $B0, $8D                            ; $802F unread
	.byte $00, $8A                                                ; $8035 read
	.byte $00, $8A, $00, $8A, $00, $8A                            ; $8037 unread
	.byte $8E, $8D                                                ; $803D read
	.byte $8F, $8C, $BA, $8E, $A7, $8D                            ; $803F unread
	.byte $EE, $8C                                                ; $8045 read
	.byte $EF, $8B, $1A, $8E, $07, $8D, $C2, $00                  ; $8047 unread
	cmp $32                     ; $804F
	bcs loc_1C_805E             ; $8051
	cmp $98,x                   ; $8053
	bpl loc_1C_8069             ; $8055
	txa                         ; $8057
	plp                         ; $8058
	rti                         ; $8059
	.byte $6A, $80                                                ; $805A unread
	pla                         ; $805C
	dex                         ; $805D
loc_1C_805E:
	cmp $98,x                   ; $805E
	bpl loc_1C_8069             ; $8060
	txa                         ; $8062
	plp                         ; $8063
	rti                         ; $8064
	.byte $BB, $84                                                ; $8065 unread
	pla                         ; $8067
	dex                         ; $8068
loc_1C_8069:
	rts                         ; $8069
	cmp $9A,x                   ; $806A
	asl a                       ; $806C
	iny                         ; $806D
	cmp dat_1C_807B,y           ; $806E
	sta $25                     ; $8071
	cmp dat_1C_807C,y           ; $8073
	sta $26                     ; $8076
	jmp ($0025)                 ; $8078
dat_1C_807B:
	.byte $7F                                                     ; $807B read
dat_1C_807C:
	.byte $80                                                     ; $807C read
	.byte $A0, $83                                                ; $807D unread
	cmp $98,x                   ; $807F
	eor #$20                    ; $8081
	beq loc_1C_8089             ; $8083
	rti                         ; $8085  ; (not seen executing)
	.byte $EE, $80, $60                                           ; $8086 unread
loc_1C_8089:
	cpy $96                     ; $8089
	dec $681C                   ; $808B
	cmp $6F10,x                 ; $808E
	eor #$03                    ; $8091
	asl a                       ; $8093
	dex                         ; $8094
	cmp dat_1C_8321,x           ; $8095
	sta $25                     ; $8098
	cmp dat_1C_8322,x           ; $809A
	sta $26                     ; $809D
	rti                         ; $809F
	.byte $63, $C9                                                ; $80A0 unread
	dec $681C                   ; $80A2
	cmp $6F10,x                 ; $80A5
	rol a                       ; $80A8
	rol a                       ; $80A9
	eor #$03                    ; $80AA
	asl a                       ; $80AC
	dex                         ; $80AD
	cmp dat_1C_8329,x           ; $80AE
	sta $25                     ; $80B1
	cmp dat_1C_832A,x           ; $80B3
	sta $26                     ; $80B6
	rti                         ; $80B8
	.byte $63, $C9                                                ; $80B9 unread
	dec $681C                   ; $80BB
	cmp $6F12,x                 ; $80BE
	eor #$80                    ; $80C1
	beq loc_1C_80CD             ; $80C3
	cmp #$13                    ; $80C5  ; (not seen executing)
	sta $77CD                   ; $80C7  ; (not seen executing)
	rti                         ; $80CA  ; (not seen executing)
	.byte $0B, $81                                                ; $80CB unread
loc_1C_80CD:
	rti                         ; $80CD
	.byte $D1, $80                                                ; $80CE unread
	rts                         ; $80D0
	cmp $6806                   ; $80D1
	beq loc_1C_80ED             ; $80D4
	ldx $6806                   ; $80D6  ; (not seen executing)
	beq loc_1C_80E6             ; $80D9  ; (not seen executing)
	eor #$03                    ; $80DB  ; (not seen executing)
	bcs loc_1C_80ED             ; $80DD  ; (not seen executing)
	cmp $98                     ; $80DF  ; (not seen executing)
	and #$01                    ; $80E1  ; (not seen executing)
	sta $98                     ; $80E3  ; (not seen executing)
	rts                         ; $80E5  ; (not seen executing)
loc_1C_80E6:
	cmp $98                     ; $80E6  ; (not seen executing)
	eor #$BE                    ; $80E8  ; (not seen executing)
	sta $98                     ; $80EA  ; (not seen executing)
	rts                         ; $80EC  ; (not seen executing)
loc_1C_80ED:
	rts                         ; $80ED
	.byte $CD, $04, $68, $58, $E9, $08, $8D, $04, $68, $A9, $F8, $90, $0F, $40, $AD, $9E; $80EE unread
	.byte $26, $98, $C9, $80, $8D, $02, $68, $C9, $B0, $8D, $04, $68, $60, $C5, $93, $0A; $80FE unread
	.byte $C8, $D9, $1C, $81, $85, $25, $D9, $1D, $81, $85, $26, $6C, $25, $00, $2B, $81; $810E unread
	.byte $94, $81, $3F, $82, $AB, $82, $FA, $81, $04, $06, $03, $05, $05, $C4, $94, $D9; $811E unread
	.byte $6A, $81, $40, $3C, $D2, $50, $34, $C4, $94, $DE, $6A, $81, $DC, $00, $69, $C9; $812E unread
	.byte $93, $99, $A0, $00, $C9, $01, $99, $80, $04, $DD, $6C, $81, $99, $90, $04, $CD; $813E unread
	.byte $02, $68, $99, $B0, $04, $CD, $04, $68, $99, $F0, $04, $40, $72, $81, $C5, $25; $814E unread
	.byte $99, $D0, $04, $C5, $26, $99, $10, $05, $AA, $B0, $D1, $60, $01, $03, $05, $00; $815E unread
	.byte $01, $02, $03, $04, $C5, $94, $B0, $09, $C9, $00, $85, $25, $C9, $F6, $85, $26; $816E unread
	.byte $60, $DD, $89, $81, $85, $25, $DD, $8E, $81, $85, $26, $60, $00, $02, $FE, $04; $817E unread
	.byte $FC, $F6, $F7, $F7, $F8, $F8, $C9, $03, $40, $3C, $D2, $50, $3D, $E6, $95, $C4; $818E unread
	.byte $94, $DE, $D9, $81, $DC, $00, $69, $C9, $D2, $99, $A0, $00, $C9, $02, $99, $80; $819E unread
	.byte $04, $40, $DC, $81, $99, $90, $04, $40, $EA, $81, $18, $6D, $02, $68, $99, $B0; $81AE unread
	.byte $04, $CD, $04, $68, $58, $E9, $04, $99, $F0, $04, $C9, $00, $99, $D0, $04, $99; $81BE unread
	.byte $10, $05, $8A, $0A, $99, $20, $05, $AA, $B0, $CA, $60, $01, $03, $03, $C5, $94; $81CE unread
	.byte $A9, $02, $B0, $05, $C5, $95, $49, $01, $60, $C9, $04, $60, $C5, $94, $F0, $0B; $81DE unread
	.byte $C5, $95, $49, $01, $B0, $03, $C9, $F9, $60, $C9, $07, $60, $C0, $07, $D9, $A0; $81EE unread
	.byte $00, $10, $04, $88, $10, $F8, $60, $C9, $82, $99, $A0, $00, $CD, $02, $68, $99; $81FE unread
	.byte $B0, $04, $CD, $04, $68, $99, $F0, $04, $C5, $94, $A9, $02, $B0, $02, $C9, $03; $820E unread
	.byte $99, $90, $04, $C9, $00, $99, $D0, $04, $99, $C0, $04, $99, $00, $05, $C9, $F8; $821E unread
	.byte $99, $10, $05, $C9, $03, $99, $80, $04, $C9, $C0, $99, $20, $05, $99, $30, $05; $822E unread
	.byte $60, $C4, $94, $D9, $81, $82, $40, $3C, $D2, $50, $37, $C4, $94, $DE, $81, $82; $823E unread
	.byte $DC, $00, $69, $C9, $93, $99, $A0, $00, $C9, $04, $99, $80, $04, $C9, $00, $99; $824E unread
	.byte $90, $04, $99, $D0, $04, $C9, $F4, $99, $10, $05, $40, $84, $82, $CD, $02, $68; $825E unread
	.byte $18, $65, $27, $99, $B0, $04, $CD, $04, $68, $18, $65, $29, $99, $F0, $04, $AA; $826E unread
	.byte $B0, $CE, $60, $02, $03, $04, $C5, $94, $A9, $01, $F0, $0B, $DD, $9F, $82, $85; $827E unread
	.byte $27, $DD, $A3, $82, $85, $29, $60, $DD, $A7, $82, $85, $27, $DD, $A4, $82, $85; $828E unread
	.byte $29, $60, $F8, $08, $F0, $10, $00, $00, $0C, $0C, $00, $F4, $0C, $C4, $94, $D9; $829E unread
	.byte $DD, $82, $40, $3C, $D2, $50, $27, $C4, $94, $DE, $DD, $82, $DC, $00, $69, $C9; $82AE unread
	.byte $93, $99, $A0, $00, $C9, $05, $99, $80, $04, $40, $E0, $82, $99, $90, $04, $CD; $82BE unread
	.byte $02, $68, $99, $B0, $04, $CD, $04, $68, $99, $F0, $04, $AA, $B0, $DE, $60, $03; $82CE unread
	.byte $04, $05, $C5, $94, $A9, $01, $F0, $10, $DD, $0A, $83, $99, $D0, $04, $DD, $0F; $82DE unread
	.byte $83, $99, $10, $05, $DD, $05, $83, $60, $DD, $18, $83, $99, $D0, $04, $DD, $1C; $82EE unread
	.byte $83, $99, $10, $05, $DD, $14, $83, $60, $00, $02, $03, $04, $05, $00, $FB, $05; $82FE unread
	.byte $FB, $05, $F7, $F9, $F9, $07, $07, $00, $02, $03, $01, $00, $FB, $05, $00, $F7; $830E unread
	.byte $F9, $F9, $09                                           ; $831E unread
dat_1C_8321:
	.byte $31                                                     ; $8321 read
dat_1C_8322:
	.byte $83                                                     ; $8322 read
	.byte $42, $83, $65, $83, $31, $83                            ; $8323 unread
dat_1C_8329:
	.byte $11                                                     ; $8329 read
dat_1C_832A:
	.byte $CA                                                     ; $832A read
	.byte $7E, $83, $8F, $83, $11, $CA                            ; $832B unread
	cmp $6800                   ; $8331
	lda #$05                    ; $8334
	beq loc_1C_8341             ; $8336
	bne loc_1C_833E             ; $8338  ; (not seen executing)
	inc $6800                   ; $833A  ; (not seen executing)
	rts                         ; $833D  ; (not seen executing)
loc_1C_833E:
	ldx $6800                   ; $833E  ; (not seen executing)
loc_1C_8341:
	rts                         ; $8341
	.byte $CD, $02, $68, $58, $79, $5D, $83, $A9, $F4, $90, $02, $C9, $F4, $8D, $02, $68; $8342 unread
	.byte $CD, $00, $68, $A9, $0A, $F0, $03, $EE, $00, $68, $60, $01, $02, $03, $04, $05; $8352 unread
	.byte $04, $03, $02, $CD, $02, $68, $18, $F9, $5D, $83, $A9, $0C, $D0, $02, $C9, $0C; $8362 unread
	.byte $8D, $02, $68, $CD, $00, $68, $F0, $03, $AE, $00, $68, $60, $CD, $04, $68, $58; $8372 unread
	.byte $79, $5D, $83, $A9, $C0, $90, $02, $C9, $C0, $8D, $04, $68, $60, $CD, $04, $68; $8382 unread
	.byte $18, $F9, $5D, $83, $A9, $30, $D0, $02, $C9, $30, $8D, $04, $68, $60, $FE, $06; $8392 unread
	.byte $68, $DD, $06, $68, $2A, $2A, $2A, $2A, $8D, $00, $68, $A9, $04, $B0, $34, $85; $83A2 unread
	.byte $98, $E0, $00, $B0, $1D, $86, $25, $CE, $1C, $68, $BE, $10, $68, $50, $14, $C6; $83B2 unread
	.byte $25, $CD, $09, $68, $28, $40, $2C, $84, $68, $8D, $09, $68, $C5, $98, $09, $40; $83C2 unread
	.byte $85, $98, $60, $C6, $25, $C9, $00, $8D, $0E, $68, $85, $86, $40, $53, $D8, $40; $83D2 unread
	.byte $54, $D2, $60, $E0, $00, $B0, $FB, $C0, $0F, $D9, $A0, $00, $10, $04, $88, $10; $83E2 unread
	.byte $F8, $60, $C9, $01, $40, $79, $84, $C5, $25, $18, $6D, $02, $68, $99, $B0, $04; $83F2 unread
	.byte $C9, $00, $99, $90, $04, $99, $20, $05, $65, $26, $B0, $1D, $C5, $27, $18, $6D; $8402 unread
	.byte $04, $68, $99, $F0, $04, $C9, $00, $65, $28, $B0, $0E, $C5, $39, $49, $01, $09; $8412 unread
	.byte $83, $99, $A0, $00, $C9, $07, $99, $80, $04, $60, $C2, $00, $86, $94, $86, $93; $8422 unread
	.byte $C2, $00, $C9, $82, $85, $98, $C9, $00, $85, $9A, $C9, $05, $8D, $00, $68, $C9; $8432 unread
	.byte $80, $8D, $06, $68, $C9, $00, $8D, $08, $68, $8D, $09, $68, $C9, $80, $8D, $02; $8442 unread
	.byte $68, $C9, $B0, $8D, $04, $68, $60, $82, $0B, $0B, $8E, $00, $02, $02, $03, $05; $8452 unread
	.byte $08, $08, $00, $80, $20, $60, $00, $00, $40, $40, $00, $00, $FF, $FF, $00, $20; $8462 unread
	.byte $E8, $D7, $20, $94, $D3, $E6, $85, $85, $D0, $C9, $98, $18, $65, $38, $85, $25; $8472 unread
	.byte $C9, $9D, $85, $26, $D1, $25, $85, $27, $C9, $98, $18, $65, $37, $85, $25, $D1; $8482 unread
	.byte $25, $85, $25, $C9, $00, $85, $26, $85, $28, $C5, $25, $A9, $80, $6A, $85, $25; $8492 unread
	.byte $C5, $27, $A9, $80, $6A, $85, $27, $A6, $D0, $10, $EE, $C5, $25, $10, $02, $A6; $84A2 unread
	.byte $26, $C5, $27, $10, $02, $A6, $28, $60                  ; $84B2 unread
loc_1C_84BA:
	rts                         ; $84BA  ; (not seen executing)
	cpx #$00                    ; $84BB
	beq loc_1C_84C6             ; $84BD
	txa                         ; $84BF  ; (not seen executing)
	and $39                     ; $84C0  ; (not seen executing)
	eor #$01                    ; $84C2  ; (not seen executing)
	beq loc_1C_84BA             ; $84C4  ; (not seen executing)
loc_1C_84C6:
	cmp $6804,x                 ; $84C6
	sta $53                     ; $84C9
	cmp $6802,x                 ; $84CB
	sta $51                     ; $84CE
	cmp $9A,x                   ; $84D0
	asl a                       ; $84D2
	iny                         ; $84D3
	cmp dat_1C_94A5,y           ; $84D4
	sta $25                     ; $84D7
	cmp dat_1C_94A6,y           ; $84D9
	sta $26                     ; $84DC
	cmp $6800,x                 ; $84DE
	asl a                       ; $84E1
	iny                         ; $84E2
	cmp $98,x                   ; $84E3
	bit dat_1C_8A30             ; $84E5
	cmp $8F                     ; $84E8
	clc                         ; $84EA
	adc #$02                    ; $84EB
	lda #$10                    ; $84ED
	bcc loc_1C_84F3             ; $84EF
	sbc #$10                    ; $84F1
loc_1C_84F3:
	sta $8F                     ; $84F3
	dex                         ; $84F5
loc_1C_84F6:
	cmp $32                     ; $84F6
	bcs loc_1C_850B             ; $84F8
	cmp $A0,x                   ; $84FA
	bpl loc_1C_8516             ; $84FC
	txa                         ; $84FE  ; (not seen executing)
	plp                         ; $84FF  ; (not seen executing)
	rti                         ; $8500  ; (not seen executing)
	.byte $22, $85, $68, $CA, $28, $40, $00, $88, $68, $CA        ; $8501 unread
loc_1C_850B:
	cmp $A0,x                   ; $850B  ; (not seen executing)
	bpl loc_1C_8516             ; $850D  ; (not seen executing)
	txa                         ; $850F  ; (not seen executing)
	plp                         ; $8510  ; (not seen executing)
	rti                         ; $8511  ; (not seen executing)
	.byte $2E, $87, $68, $CA                                      ; $8512 unread
loc_1C_8516:
	inx                         ; $8516
	cpx #$10                    ; $8517
	bcs loc_1C_851D             ; $8519
	.byte $C2, $00                                                ; $851B unread
loc_1C_851D:
	cpx $8F                     ; $851D
	bcs loc_1C_84F6             ; $851F
	rts                         ; $8521
	.byte $DD, $80, $04, $0A, $C8, $D9, $34, $85, $85, $25, $D9, $35, $85, $85, $26, $6C; $8522 unread
	.byte $25, $00, $44, $85, $57, $85, $C8, $85, $2A, $86, $57, $85, $57, $85, $57, $85; $8532 unread
	.byte $1B, $87, $D5, $A0, $09, $20, $95, $A0, $FE, $90, $04, $DD, $90, $04, $A9, $04; $8542 unread
	.byte $B0, $02, $95, $A0, $60, $DD, $B0, $04, $85, $25, $DD, $F0, $04, $85, $26, $40; $8552 unread
	.byte $70, $85, $60, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $C5, $3A; $8562 unread
	.byte $F0, $36, $C5, $25, $18, $65, $62, $C8, $C9, $00, $65, $0A, $2A, $D0, $2A, $98; $8572 unread
	.byte $2A, $2A, $2A, $85, $25, $C5, $26, $C0, $08, $84, $26, $18, $65, $60, $D0, $04; $8582 unread
	.byte $A9, $F0, $90, $08, $E9, $F0, $A9, $F0, $90, $02, $E9, $F0, $49, $F8, $0A, $46; $8592 unread
	.byte $26, $0A, $46, $26, $05, $25, $85, $25, $60, $C9, $00, $85, $26, $60, $E0, $20; $85A2 unread
	.byte $A8, $A0, $20, $B0, $02, $C0, $00, $60, $BE, $20, $05, $10, $05, $C9, $F8, $9D; $85B2 unread
	.byte $10, $05, $60, $FA, $06, $00, $40, $57, $85, $DD, $20, $05, $10, $EA, $DC, $90; $85C2 unread
	.byte $04, $A0, $02, $D0, $3D, $C9, $00, $85, $D1, $C0, $1F, $D9, $B0, $00, $10, $2F; $85D2 unread
	.byte $D9, $B0, $06, $50, $2A, $F0, $28, $DD, $F0, $04, $58, $F9, $30, $06, $50, $1F; $85E2 unread
	.byte $85, $D0, $DD, $90, $04, $B0, $09, $DD, $B0, $04, $58, $F9, $B0, $05, $B0, $07; $85F2 unread
	.byte $D9, $B0, $05, $58, $FD, $B0, $04, $90, $06, $E5, $D0, $A9, $F8, $D0, $04, $88; $8602 unread
	.byte $10, $C9, $60, $DC, $90, $04, $D9, $C5, $85, $9D, $D0, $04, $FE, $90, $04, $FE; $8612 unread
	.byte $90, $04, $C9, $FA, $9D, $10, $05, $60, $40, $57, $85, $DC, $20, $05, $50, $05; $8622 unread
	.byte $D9, $B0, $00, $50, $20, $C4, $97, $D9, $B0, $00, $10, $07, $D9, $B0, $06, $50; $8632 unread
	.byte $02, $B0, $08, $40, $B2, $85, $A4, $97, $B0, $ED, $60, $98, $9D, $20, $05, $40; $8642 unread
	.byte $B2, $85, $84, $97, $C8, $DD, $B0, $04, $85, $2D, $DD, $F0, $04, $85, $2E, $DD; $8652 unread
	.byte $30, $05, $85, $2F, $40, $92, $86, $85, $D0, $C4, $94, $D9, $8F, $86, $F0, $0B; $8662 unread
	.byte $C8, $C5, $D0, $18, $65, $D0, $88, $B0, $FA, $85, $D0, $DD, $30, $05, $18, $65; $8672 unread
	.byte $D0, $9D, $30, $05, $8A, $C8, $DD, $30, $05, $2C, $F6, $D4, $60, $00, $01, $04; $8682 unread
	.byte $86, $34, $C5, $2F, $40, $DC, $86, $C5, $29, $85, $2B, $C5, $2A, $85, $2C, $C5; $8692 unread
	.byte $2F, $58, $E9, $02, $40, $DC, $86, $C5, $2A, $A5, $2C, $B0, $06, $C5, $29, $A5; $86A2 unread
	.byte $2B, $F0, $18, $90, $20, $C5, $2F, $18, $69, $02, $40, $DC, $86, $C5, $2A, $A5; $86B2 unread
	.byte $2C, $B0, $06, $C5, $29, $A5, $2B, $F0, $02, $90, $05, $C6, $34, $C9, $00, $60; $86C2 unread
	.byte $C6, $34, $C9, $01, $60, $C6, $34, $C9, $FF, $60, $40, $08, $D4, $C5, $2D, $18; $86D2 unread
	.byte $65, $26, $58, $F9, $B0, $05, $D0, $05, $29, $FF, $18, $69, $01, $40, $46, $94; $86E2 unread
	.byte $C5, $25, $85, $29, $C5, $26, $85, $2A, $C5, $2E, $18, $65, $28, $58, $F9, $30; $86F2 unread
	.byte $06, $D0, $05, $29, $FF, $18, $69, $01, $40, $46, $94, $18, $C5, $29, $65, $25; $8702 unread
	.byte $85, $29, $C5, $2A, $65, $26, $85, $2A, $60, $FE, $20, $05, $DD, $20, $05, $A9; $8712 unread
	.byte $08, $F0, $05, $2A, $9D, $90, $04, $60, $36, $A0, $60, $60, $8A, $25, $39, $2A; $8722 unread
	.byte $90, $F9, $DD, $F0, $04, $85, $53, $DD, $B0, $04, $85, $51, $DD, $80, $04, $0A; $8732 unread
	.byte $C8, $D9, $BF, $94, $85, $25, $D9, $C0, $94, $85, $26, $DD, $90, $04, $0A, $C8; $8742 unread
	.byte $D5, $A0, $2C, $30, $8A, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8752 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8762 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8772 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8782 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8792 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $87A2 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $87B2 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $87C2 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $87D2 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $87E2 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $D5, $A0; $87F2 unread
	.byte $0A, $0A, $50, $43, $0A, $50, $26, $DD, $A0, $04, $7D, $C0, $04, $9D, $A0, $04; $8802 unread
	.byte $DD, $B0, $04, $7D, $D0, $04, $9D, $B0, $04, $18, $69, $07, $A9, $0E, $90, $2E; $8812 unread
	.byte $DD, $E0, $04, $18, $7D, $00, $05, $9D, $E0, $04, $2C, $40, $88, $DD, $B0, $04; $8822 unread
	.byte $7D, $D0, $04, $9D, $B0, $04, $18, $69, $07, $A9, $0E, $90, $11, $18, $DD, $F0; $8832 unread
	.byte $04, $7D, $10, $05, $9D, $F0, $04, $DD, $F0, $04, $A9, $E0, $90, $02, $36, $A0; $8842 unread
	.byte $60, $C2, $00                                           ; $8852 unread
	cmp $32                     ; $8855
	bcs loc_1C_886F             ; $8857
loc_1C_8859:
	cmp $B0,x                   ; $8859
	bpl loc_1C_886A             ; $885B
	txa                         ; $885D
	plp                         ; $885E
	rti                         ; $885F
	.byte $94, $88                                                ; $8860 unread
	pla                         ; $8862
	dex                         ; $8863
	plp                         ; $8864
	rti                         ; $8865
	.byte $C9, $88                                                ; $8866 unread
	pla                         ; $8868
	dex                         ; $8869
loc_1C_886A:
	inx                         ; $886A
	cpx #$20                    ; $886B
	bcs loc_1C_8859             ; $886D
loc_1C_886F:
	cmp $91                     ; $886F
	clc                         ; $8871
	adc #$04                    ; $8872
	lda #$20                    ; $8874
	bcc loc_1C_887A             ; $8876
	sbc #$20                    ; $8878
loc_1C_887A:
	sta $91                     ; $887A
	dex                         ; $887C
loc_1C_887D:
	cmp $B0,x                   ; $887D
	bpl loc_1C_8888             ; $887F
	txa                         ; $8881
	plp                         ; $8882
	rti                         ; $8883
	.byte $A6, $88                                                ; $8884 unread
	pla                         ; $8886
	dex                         ; $8887
loc_1C_8888:
	inx                         ; $8888
	cpx #$20                    ; $8889
	bcs loc_1C_888F             ; $888B
	.byte $C2, $00                                                ; $888D unread
loc_1C_888F:
	cpx $91                     ; $888F
	bcs loc_1C_887D             ; $8891
	rts                         ; $8893
	cmp $0550,x                 ; $8894
	asl a                       ; $8897
	iny                         ; $8898
	cmp dat_1C_8A90,y           ; $8899
	sta $25                     ; $889C
	cmp dat_1C_8A91,y           ; $889E
	sta $26                     ; $88A1
	jmp ($0025)                 ; $88A3
	cmp $0630,x                 ; $88A6
	sta $53                     ; $88A9
	cmp $05B0,x                 ; $88AB
	sta $51                     ; $88AE
	cmp $0550,x                 ; $88B0
	asl a                       ; $88B3
	iny                         ; $88B4
	cmp dat_1C_950B,y           ; $88B5
	sta $25                     ; $88B8
	cmp dat_1C_950C,y           ; $88BA
	sta $26                     ; $88BD
	cmp $0570,x                 ; $88BF
	asl a                       ; $88C2
	iny                         ; $88C3
	cmp $B0,x                   ; $88C4
	bit dat_1C_8A30             ; $88C6
	cmp $B0,x                   ; $88C9
	asl a                       ; $88CB
	asl a                       ; $88CC
	bpl loc_1C_88D2             ; $88CD
	bit dat_1C_8915             ; $88CF
loc_1C_88D2:
	asl a                       ; $88D2
	bvc loc_1C_88FB             ; $88D3
	cmp $0590,x                 ; $88D5
	adc $05D0,x                 ; $88D8
	sta $0590,x                 ; $88DB
	cmp $05B0,x                 ; $88DE
	adc $05F0,x                 ; $88E1
	sta $05B0,x                 ; $88E4
	clc                         ; $88E7
	adc #$07                    ; $88E8
	lda #$0E                    ; $88EA
	bcc loc_1C_891C             ; $88EC
	cmp $0610,x                 ; $88EE
	clc                         ; $88F1
	adc $0650,x                 ; $88F2
	sta $0610,x                 ; $88F5
	bit dat_1C_890C             ; $88F8
loc_1C_88FB:
	cmp $05B0,x                 ; $88FB
	adc $05F0,x                 ; $88FE
	sta $05B0,x                 ; $8901
	clc                         ; $8904
	adc #$07                    ; $8905
	lda #$0E                    ; $8907
	bcc loc_1C_891C             ; $8909
	clc                         ; $890B

dat_1C_890C:
	cmp $0630,x                 ; $890C
	adc $0670,x                 ; $890F
	sta $0630,x                 ; $8912

dat_1C_8915:
	cmp $0630,x                 ; $8915
	lda #$D0                    ; $8918
	bcc loc_1C_891E             ; $891A
loc_1C_891C:
	rol $B0,x                   ; $891C  ; (not seen executing)
loc_1C_891E:
	rts                         ; $891E
	cmp $92                     ; $891F
	clc                         ; $8921
	adc #$04                    ; $8922
	lda #$20                    ; $8924
	bcc loc_1C_892A             ; $8926
	sbc #$20                    ; $8928
loc_1C_892A:
	sta $92                     ; $892A
	dex                         ; $892C
loc_1C_892D:
	cmp $32                     ; $892D
	bcs loc_1C_8943             ; $892F
	cmp $7C00,x                 ; $8931
	bpl loc_1C_894F             ; $8934
	txa                         ; $8936  ; (not seen executing)
	plp                         ; $8937  ; (not seen executing)
	rti                         ; $8938  ; (not seen executing)
	.byte $5B, $89, $68, $CA, $28, $40, $C9, $89, $68, $CA        ; $8939 unread
loc_1C_8943:
	cmp $7C00,x                 ; $8943  ; (not seen executing)
	bpl loc_1C_894F             ; $8946  ; (not seen executing)
	txa                         ; $8948  ; (not seen executing)
	plp                         ; $8949  ; (not seen executing)
	rti                         ; $894A  ; (not seen executing)
	.byte $8D, $89, $68, $CA                                      ; $894B unread
loc_1C_894F:
	inx                         ; $894F
	cpx #$20                    ; $8950
	bcs loc_1C_8956             ; $8952
	.byte $C2, $00                                                ; $8954 unread
loc_1C_8956:
	cpx $92                     ; $8956
	bcs loc_1C_892D             ; $8958
	rts                         ; $895A
	.byte $DD, $20, $7C, $0A, $C8, $D9, $6D, $89, $85, $25, $D9, $6E, $89, $85, $26, $6C; $895B unread
	.byte $25, $00, $7F, $89, $B1, $89, $B1, $89, $B1, $89, $B1, $89, $B1, $89, $B1, $89; $896B unread
	.byte $B1, $89, $B2, $89, $FE, $60, $7D, $DD, $60, $7D, $2A, $2A, $49, $03, $9D, $40; $897B unread
	.byte $7C, $60, $DD, $80, $7C, $85, $53, $DD, $00, $7D, $85, $51, $DD, $20, $7C, $0A; $898B unread
	.byte $C8, $D9, $F0, $95, $85, $25, $D9, $F1, $95, $85, $26, $DD, $40, $7C, $0A, $C8; $899B unread
	.byte $DD, $00, $7C, $2C, $30, $8A, $60, $AE, $60, $7D, $B0, $11, $2E, $00, $7C, $C9; $89AB unread
	.byte $00, $8D, $22, $68, $C9, $01, $85, $31, $C9, $01, $8D, $25, $68, $60, $DD, $00; $89BB unread
	.byte $7C, $0A, $0A, $10, $03, $2C, $16, $8A, $0A, $50, $26, $DD, $E0, $7C, $7D, $20; $89CB unread
	.byte $7D, $9D, $E0, $7C, $DD, $00, $7D, $7D, $40, $7D, $9D, $00, $7D, $18, $69, $07; $89DB unread
	.byte $A9, $0E, $90, $2E, $DD, $60, $7C, $18, $7D, $A0, $7C, $9D, $60, $7C, $2C, $0D; $89EB unread
	.byte $8A, $DD, $00, $7D, $7D, $40, $7D, $9D, $00, $7D, $18, $69, $08, $A9, $10, $90; $89FB unread
	.byte $11, $18, $DD, $80, $7C, $7D, $C0, $7C, $9D, $80, $7C, $DD, $80, $7C, $A9, $D0; $8A0B unread
	.byte $90, $03, $3E, $00, $7C, $60, $18, $7D, $10, $07, $9D, $10, $07, $49, $03, $B0; $8A1B unread
	.byte $03, $2C, $44, $DD, $60                                 ; $8A2B unread

dat_1C_8A30:
	eor #$03                    ; $8A30
	dex                         ; $8A32
	cmp dat_1C_8A44,x           ; $8A33
	sta $36                     ; $8A36
	cmp ($25),y                 ; $8A38
	sta $16                     ; $8A3A
	tay                         ; $8A3C
	cmp ($25),y                 ; $8A3D
	sta $17                     ; $8A3F
	bit dat_F7EB                ; $8A41

dat_1C_8A44:
	brk                         ; $8A44  ; (not seen executing)
	.byte $01, $02, $03                                           ; $8A45 read
	.byte $00, $01, $02, $03, $00, $01, $02, $03, $00, $01, $02, $03, $18, $7D, $D0, $05; $8A48 unread
	.byte $9D, $D0, $05, $90, $03, $FE, $F0, $05, $60, $85, $D0, $DD, $D0, $05, $58, $E5; $8A58 unread
	.byte $D0, $9D, $D0, $05, $D0, $03, $BE, $F0, $05, $60, $18, $7D, $50, $06, $9D, $50; $8A68 unread
	.byte $06, $90, $03, $FE, $70, $06, $60, $85, $33, $DD, $50, $06, $58, $E5, $33, $9D; $8A78 unread
	.byte $50, $06, $D0, $03, $BE, $70, $06, $60                  ; $8A88 unread
dat_1C_8A90:
	.byte $E4                                                     ; $8A90 unread
dat_1C_8A91:
	.byte $8A, $67, $8B                                           ; $8A91 unread
	.byte $8F, $8B                                                ; $8A94 read
	.byte $9A, $8B, $76, $8D, $A9, $8D, $B6, $8D                  ; $8A96 unread
	.byte $EF, $8D                                                ; $8A9E read
	.byte $E4, $8A, $E4, $8A, $E4, $8A, $F7, $8D, $7E, $8E, $C5, $8E, $C0, $8F, $E7, $90; $8AA0 unread
	.byte $2B, $92, $E4, $8A, $E4, $8A, $E4, $8A, $E4, $8A, $E4, $8A, $E4, $8A, $E4, $8A; $8AB0 unread
	.byte $E4, $8A, $E4, $8A, $E4, $8A, $E4, $8A, $E4, $8A, $E4, $8A, $E4, $8A, $E4, $8A; $8AC0 unread
	.byte $A4, $8C, $03, $8D, $11, $CA, $11, $CA, $11, $CA, $41, $8D, $66, $8D, $50, $8D; $8AD0 unread
	.byte $11, $CA, $AE, $9E, $C9, $33, $40, $39, $8B, $DC, $30, $07, $F0, $18, $88, $F0; $8AE0 unread
	.byte $25, $DD, $30, $06, $58, $FD, $10, $07, $B0, $07, $9D, $F0, $05, $BE, $30, $07; $8AF0 unread
	.byte $60, $C9, $40, $2C, $72, $8A, $FE, $30, $07, $DD, $B0, $05, $50, $04, $BE, $F0; $8B00 unread
	.byte $06, $60, $FE, $F0, $06, $60, $DD, $30, $06, $A9, $40, $F0, $04, $A9, $A0, $B0; $8B10 unread
	.byte $17, $9D, $10, $07, $FE, $30, $07, $C9, $FC, $9D, $70, $06, $C9, $00, $58, $FD; $8B20 unread
	.byte $F0, $06, $9D, $F0, $06, $9D, $F0, $05, $60             ; $8B30 unread
	plp                         ; $8B39
	rol a                       ; $8B3A
	rol a                       ; $8B3B
	rol a                       ; $8B3C
	rol a                       ; $8B3D
	sta $D0                     ; $8B3E
	pla                         ; $8B40
	eor #$0F                    ; $8B41
	cli                         ; $8B43
	sbc $0690,x                 ; $8B44
	bcs loc_1C_8B63             ; $8B47
	sta $0690,x                 ; $8B49
	cmp $D0                     ; $8B4C
	cli                         ; $8B4E
	sbc $0570,x                 ; $8B4F
	bcs loc_1C_8B5A             ; $8B52
	sta $0570,x                 ; $8B54
	cmp #$01                    ; $8B57
	rts                         ; $8B59
loc_1C_8B5A:
	inc $0570,x                 ; $8B5A
	cmp $0570,x                 ; $8B5D
	lda $D0                     ; $8B60
	rts                         ; $8B62
loc_1C_8B63:
	inc $0690,x                 ; $8B63
	rts                         ; $8B66
	.byte $C9, $34, $40, $39, $8B, $DD, $F0, $05, $B0, $1D, $DD, $30, $06, $A9, $A0, $90; $8B67 unread
	.byte $16, $C9, $00, $58, $FD, $70, $06, $9D, $70, $06, $DC, $B0, $05, $10, $05, $29; $8B77 unread
	.byte $FF, $18, $69, $01, $9D, $F0, $05, $60                  ; $8B87 unread
	cmp #$34                    ; $8B8F
	rti                         ; $8B91
	.byte $39, $8B                                                ; $8B92 unread
	cmp $05F0,x                 ; $8B94
	bcs loc_1C_8B99             ; $8B97
loc_1C_8B99:
	rts                         ; $8B99
	.byte $DD, $F0, $05, $F0, $1F, $C9, $71, $40, $39, $8B, $FE, $F0, $06, $DD, $F0, $06; $8B9A unread
	.byte $49, $1F, $B0, $03, $40, $CB, $8B, $C9, $20, $DC, $F0, $05, $50, $03, $2C, $54; $8BAA unread
	.byte $8A, $2C, $61, $8A, $DD, $B0, $05, $50, $04, $FE, $F0, $05, $60, $BE, $F0, $05; $8BBA unread
	.byte $60, $C9, $03, $40, $72, $DD, $50, $F8, $C9, $00, $40, $52, $8C, $F0, $F1, $C5; $8BCA unread
	.byte $25, $85, $29, $C5, $26, $85, $2A, $C5, $27, $85, $2B, $C5, $28, $85, $2C, $40; $8BDA unread
	.byte $41, $8C, $40, $41, $8C, $CC, $01, $69, $40, $8C, $DD, $40, $A1, $DD, $CC, $02; $8BEA unread
	.byte $69, $C5, $25, $18, $65, $2B, $99, $20, $7D, $C5, $26, $65, $2C, $99, $40, $7D; $8BFA unread
	.byte $C5, $27, $58, $E5, $29, $99, $A0, $7C, $C5, $28, $E5, $2A, $99, $C0, $7C, $40; $8C0A unread
	.byte $A1, $DD, $CC, $03, $69, $C5, $25, $58, $E5, $2B, $99, $20, $7D, $C5, $26, $E5; $8C1A unread
	.byte $2C, $99, $40, $7D, $C5, $27, $18, $65, $29, $99, $A0, $7C, $C5, $28, $65, $2A; $8C2A unread
	.byte $99, $C0, $7C, $40, $A1, $DD, $60, $C5, $2A, $A9, $80, $66, $2A, $66, $29, $C5; $8C3A unread
	.byte $2C, $A9, $80, $66, $2C, $66, $2B, $60, $85, $D0, $CD, $04, $68, $58, $FD, $30; $8C4A unread
	.byte $06, $85, $27, $C9, $00, $E9, $00, $85, $28, $CD, $02, $68, $58, $FD, $B0, $05; $8C5A unread
	.byte $85, $25, $C9, $00, $E9, $00, $85, $26, $05, $25, $05, $27, $05, $28, $B0, $01; $8C6A unread
	.byte $60, $06, $25, $46, $26, $06, $27, $46, $28, $C5, $26, $58, $E9, $01, $A9, $FE; $8C7A unread
	.byte $90, $09, $C5, $28, $58, $E9, $01, $A9, $FE, $D0, $E6, $06, $25, $46, $26, $06; $8C8A unread
	.byte $27, $46, $28, $A6, $D0, $10, $F4, $C9, $01, $60, $C9, $41, $40, $39, $8B, $B0; $8C9A unread
	.byte $05, $36, $B0, $2C, $43, $DD, $60, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8CAA unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8CBA unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8CCA unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8CDA unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8CEA unread
	.byte $00, $00, $00, $00, $00, $00, $36, $B0, $60, $BE, $90, $06, $F0, $F8, $DD, $10; $8CFA unread
	.byte $07, $18, $7D, $F0, $06, $9D, $10, $07, $C0, $0C, $40, $DB, $D4, $40, $65, $DB; $8D0A unread
	.byte $50, $E4, $D5, $B0, $09, $20, $99, $B0, $00, $DD, $30, $07, $99, $50, $05, $C9; $8D1A unread
	.byte $00, $99, $70, $05, $99, $90, $06, $99, $B0, $06, $DD, $B0, $05, $99, $B0, $05; $8D2A unread
	.byte $DD, $30, $06, $99, $30, $06, $60, $DD, $30, $06, $A9, $D0, $90, $1E, $C9, $00; $8D3A unread
	.byte $8D, $0F, $68, $95, $B0, $60, $C5, $39, $49, $3F, $B0, $05, $C9, $41, $40, $39; $8D4A unread
	.byte $8B, $2C, $66, $8D, $40, $40, $30, $30, $30, $30, $40, $40, $DD, $B0, $05, $BD; $8D5A unread
	.byte $F0, $06, $C9, $10, $D0, $03, $2C, $54, $8A, $2C, $61, $8A, $DD, $30, $07, $B0; $8D6A unread
	.byte $12, $FE, $30, $07, $DD, $B0, $05, $50, $05, $C9, $00, $2C, $88, $8D, $C9, $01; $8D7A unread
	.byte $9D, $70, $05, $DD, $B0, $05, $A9, $80, $D0, $0A, $C9, $20, $40, $54, $8A, $C9; $8D8A unread
	.byte $00, $2C, $A5, $8D, $C9, $20, $40, $61, $8A, $C9, $01, $9D, $70, $05, $60, $DD; $8D9A unread
	.byte $30, $06, $A9, $30, $90, $05, $C9, $20, $40, $72, $8A, $60, $FE, $F0, $06, $DD; $8DAA unread
	.byte $F0, $06, $49, $07, $B0, $2A, $DD, $F0, $05, $A9, $80, $7E, $F0, $05, $7E, $D0; $8DBA unread
	.byte $05, $DD, $70, $06, $A9, $80, $7E, $70, $06, $7E, $50, $06, $BE, $10, $07, $B0; $8DCA unread
	.byte $0F, $C9, $01, $40, $52, $8C, $F0, $08, $40, $98, $9E, $C9, $08, $9D, $10, $07; $8DDA unread
	.byte $C9, $33, $2C, $39, $8B                                 ; $8DEA unread
	ldx $06F0,y                 ; $8DEF
	bcs loc_1C_8DF6             ; $8DF2
	rol $B0,x                   ; $8DF4
loc_1C_8DF6:
	rts                         ; $8DF6
	.byte $DC, $30, $07, $F0, $07, $88, $F0, $15, $40, $55, $8E, $60, $DD, $30, $06, $AD; $8DF7 unread
	.byte $04, $68, $90, $08, $C9, $00, $9D, $70, $06, $FE, $30, $07, $60, $FE, $F0, $06; $8E07 unread
	.byte $DD, $F0, $06, $A9, $80, $90, $09, $C9, $00, $9D, $F0, $06, $FE, $30, $07, $60; $8E17 unread
	.byte $40, $66, $8E, $C5, $39, $49, $0F, $B0, $24, $C0, $02, $DD, $10, $07, $40, $1F; $8E27 unread
	.byte $D4, $40, $63, $DD, $50, $17, $40, $A1, $DD, $C5, $25, $99, $20, $7D, $C5, $26; $8E37 unread
	.byte $99, $40, $7D, $C5, $27, $99, $A0, $7C, $C5, $28, $99, $C0, $7C, $60, $DD, $B0; $8E47 unread
	.byte $05, $50, $06, $C9, $FE, $9D, $F0, $05, $60, $C9, $02, $9D, $F0, $05, $60, $C5; $8E57 unread
	.byte $39, $49, $07, $B0, $11, $C9, $10, $40, $73, $93, $DD, $10, $07, $49, $7F, $2A; $8E67 unread
	.byte $2A, $2A, $2A, $9D, $70, $05, $60, $DD, $30, $07, $0A, $C8, $D9, $90, $8E, $85; $8E77 unread
	.byte $25, $D9, $91, $8E, $85, $26, $6C, $25, $00, $98, $8E, $A8, $8E, $B7, $8E, $BF; $8E87 unread
	.byte $8E, $DD, $30, $06, $A9, $80, $90, $1F, $C9, $00, $9D, $70, $06, $FE, $30, $07; $8E97 unread
	.byte $60, $FE, $F0, $06, $50, $F7, $DD, $F0, $06, $49, $0F, $B0, $0A, $2C, $44, $DD; $8EA7 unread
	.byte $C9, $34, $40, $39, $8B, $F0, $E6, $60, $C9, $FD, $9D, $70, $06, $60, $DD, $70; $8EB7 unread
	.byte $05, $A9, $04, $F0, $04, $40, $EA, $8E, $60, $DD, $30, $07, $0A, $C8, $D9, $E2; $8EC7 unread
	.byte $8E, $85, $27, $D9, $E3, $8E, $85, $28, $6C, $27, $00, $37, $8F, $53, $8F, $6F; $8ED7 unread
	.byte $8F, $BA, $8F, $40, $0A, $8F, $C5, $39, $49, $0F, $F0, $01, $60, $DD, $F0, $06; $8EE7 unread
	.byte $29, $01, $9D, $F0, $06, $C8, $D9, $08, $8F, $18, $7D, $70, $05, $9D, $70, $05; $8EF7 unread
	.byte $60, $FF, $01, $DD, $70, $05, $A9, $02, $D0, $13, $CD, $CF, $05, $58, $E9, $18; $8F07 unread
	.byte $9D, $B0, $05, $CD, $4F, $06, $18, $69, $18, $9D, $30, $06, $60, $CD, $CF, $05; $8F17 unread
	.byte $18, $69, $18, $9D, $B0, $05, $CD, $4F, $06, $18, $69, $18, $9D, $30, $06, $60; $8F27 unread
	.byte $40, $AF, $9E, $DD, $30, $06, $A9, $A0, $90, $0C, $FE, $30, $07, $C9, $00, $9D; $8F37 unread
	.byte $50, $06, $9D, $70, $06, $60, $C9, $20, $40, $72, $8A, $60, $DD, $30, $06, $A9; $8F47 unread
	.byte $30, $D0, $0F, $40, $B6, $9E, $FE, $30, $07, $C9, $00, $9D, $50, $06, $9D, $70; $8F57 unread
	.byte $06, $60, $C9, $10, $40, $7F, $8A, $60, $FE, $90, $06, $DD, $90, $06, $A9, $F0; $8F67 unread
	.byte $B0, $03, $2C, $5A, $8F, $40, $8D, $8F, $40, $83, $8F, $60, $C5, $39, $49, $1F; $8F77 unread
	.byte $F0, $01, $60, $2C, $1C, $91, $DD, $F0, $06, $F0, $14, $DD, $B0, $05, $A9, $E0; $8F87 unread
	.byte $F0, $07, $18, $69, $01, $9D, $B0, $05, $60, $C9, $00, $9D, $F0, $06, $60, $DD; $8F97 unread
	.byte $B0, $05, $A9, $20, $F0, $07, $58, $E9, $01, $9D, $B0, $05, $60, $C9, $01, $9D; $8FA7 unread
	.byte $F0, $06, $60, $C9, $00, $9D, $30, $07, $60, $DD, $30, $07, $0A, $C8, $D9, $D2; $8FB7 unread
	.byte $8F, $85, $27, $D9, $D3, $8F, $85, $28, $6C, $27, $00, $D6, $8F, $F5, $8F, $DD; $8FC7 unread
	.byte $30, $06, $A9, $50, $90, $12, $FE, $30, $07, $C9, $00, $9D, $50, $06, $9D, $70; $8FD7 unread
	.byte $06, $DD, $10, $07, $9D, $90, $06, $60, $C9, $20, $40, $72, $8A, $60, $40, $31; $8FE7 unread
	.byte $90, $DD, $F0, $06, $F0, $06, $FE, $10, $07, $2C, $06, $90, $BE, $10, $07, $DD; $8FF7 unread
	.byte $10, $07, $0A, $BD, $90, $06, $B0, $1C, $DD, $F0, $06, $29, $01, $9D, $F0, $06; $9007 unread
	.byte $F0, $09, $C9, $00, $9D, $10, $07, $9D, $90, $06, $60, $C9, $00, $9D, $10, $07; $9017 unread
	.byte $9D, $90, $06, $60, $C0, $02, $40, $DB, $D4, $60, $C5, $39, $49, $3F, $F0, $01; $9027 unread
	.byte $60, $C9, $06, $40, $72, $DD, $10, $01, $60, $C9, $00, $40, $AD, $90, $C0, $03; $9037 unread
	.byte $C9, $00, $40, $1F, $D4, $CC, $01, $69, $40, $D6, $90, $C9, $01, $40, $AD, $90; $9047 unread
	.byte $C0, $03, $C9, $14, $40, $1F, $D4, $CC, $02, $69, $40, $D6, $90, $C9, $02, $40; $9057 unread
	.byte $AD, $90, $C0, $03, $C9, $2B, $40, $1F, $D4, $CC, $03, $69, $40, $D6, $90, $C9; $9067 unread
	.byte $03, $40, $AD, $90, $C0, $03, $C9, $40, $40, $1F, $D4, $CC, $04, $69, $40, $D6; $9077 unread
	.byte $90, $C9, $04, $40, $AD, $90, $C0, $03, $C9, $54, $40, $1F, $D4, $CC, $05, $69; $9087 unread
	.byte $40, $D6, $90, $C9, $05, $40, $AD, $90, $C0, $03, $C9, $68, $40, $1F, $D4, $CC; $9097 unread
	.byte $06, $69, $40, $D6, $90, $60, $0A, $C8, $D9, $CA, $90, $85, $D0, $DD, $B0, $05; $90A7 unread
	.byte $18, $65, $D0, $85, $12, $D9, $CB, $90, $85, $D0, $DD, $30, $06, $18, $65, $D0; $90B7 unread
	.byte $85, $13, $60, $00, $20, $18, $10, $18, $E8, $00, $E8, $E8, $F0, $EC, $10, $40; $90C7 unread
	.byte $8C, $DD, $C5, $12, $99, $00, $7D, $C5, $13, $99, $80, $7C, $40, $AD, $DD, $60; $90D7 unread
	.byte $DD, $30, $07, $0A, $C8, $D9, $F9, $90, $85, $27, $D9, $FA, $90, $85, $28, $6C; $90E7 unread
	.byte $27, $00, $01, $91, $04, $91, $07, $91, $8B, $91, $2C, $37, $8F, $2C, $53, $8F; $90F7 unread
	.byte $FE, $F0, $06, $DD, $F0, $06, $A9, $F0, $B0, $04, $FE, $30, $07, $60, $C5, $39; $9107 unread
	.byte $49, $1F, $F0, $01, $60, $C9, $05, $40, $72, $DD, $10, $01, $60, $C9, $08, $40; $9117 unread
	.byte $73, $93, $C0, $02, $DD, $10, $07, $40, $1F, $D4, $CC, $01, $69, $40, $8C, $DD; $9127 unread
	.byte $40, $A1, $DD, $C0, $02, $DD, $10, $07, $18, $69, $02, $40, $1F, $D4, $CC, $02; $9137 unread
	.byte $69, $40, $8C, $DD, $40, $A1, $DD, $C0, $02, $DD, $10, $07, $18, $69, $04, $40; $9147 unread
	.byte $1F, $D4, $CC, $03, $69, $40, $8C, $DD, $40, $A1, $DD, $C0, $02, $DD, $10, $07; $9157 unread
	.byte $58, $E9, $02, $40, $1F, $D4, $CC, $04, $69, $40, $8C, $DD, $40, $A1, $DD, $C0; $9167 unread
	.byte $02, $DD, $10, $07, $58, $E9, $04, $40, $1F, $D4, $CC, $05, $69, $40, $8C, $DD; $9177 unread
	.byte $40, $A1, $DD, $60, $FE, $F0, $06, $DD, $F0, $06, $A9, $F0, $B0, $06, $C9, $00; $9187 unread
	.byte $9D, $30, $07, $60, $C5, $39, $49, $03, $F0, $01, $60, $C9, $03, $40, $72, $DD; $9197 unread
	.byte $10, $01, $60, $C9, $00, $40, $EA, $91, $CC, $01, $69, $40, $C8, $91, $C9, $01; $91A7 unread
	.byte $40, $EA, $91, $CC, $02, $69, $40, $C8, $91, $C9, $02, $40, $EA, $91, $CC, $03; $91B7 unread
	.byte $69, $40, $D9, $91, $C5, $12, $99, $00, $7D, $C5, $13, $99, $80, $7C, $40, $0D; $91C7 unread
	.byte $92, $60, $C9, $00, $99, $20, $7D, $99, $40, $7D, $99, $A0, $7C, $C9, $02, $99; $91D7 unread
	.byte $C0, $7C, $60, $0A, $C8, $D9, $07, $92, $85, $D0, $DD, $B0, $05, $18, $65, $D0; $91E7 unread
	.byte $85, $12, $D9, $08, $92, $85, $D0, $DD, $30, $06, $18, $65, $D0, $85, $13, $60; $91F7 unread
	.byte $E8, $10, $00, $00, $18, $10, $C9, $83, $99, $00, $7C, $C9, $03, $99, $20, $7C; $9207 unread
	.byte $C9, $04, $99, $C0, $7C, $C9, $00, $99, $40, $7C, $99, $E0, $7C, $99, $60, $7C; $9217 unread
	.byte $99, $60, $7D, $60, $DD, $30, $07, $0A, $C8, $D9, $3D, $92, $85, $27, $D9, $3E; $9227 unread
	.byte $92, $85, $28, $6C, $27, $00, $47, $92, $62, $92, $7F, $92, $9A, $92, $AC, $92; $9237 unread
	.byte $DD, $30, $06, $A9, $80, $90, $0B, $FE, $30, $07, $C0, $01, $C9, $50, $40, $DE; $9247 unread
	.byte $D4, $60, $C9, $20, $40, $72, $8A, $40, $E3, $92, $60, $DD, $30, $06, $A9, $30; $9257 unread
	.byte $D0, $12, $FE, $30, $07, $C9, $00, $9D, $D0, $05, $9D, $F0, $05, $9D, $50, $06; $9267 unread
	.byte $9D, $70, $06, $60, $40, $E3, $92, $60, $DD, $B0, $05, $A9, $C0, $90, $0B, $FE; $9277 unread
	.byte $30, $07, $C0, $01, $C9, $70, $40, $DE, $D4, $60, $C9, $20, $40, $54, $8A, $40; $9287 unread
	.byte $E3, $92, $60, $DD, $30, $06, $A9, $80, $90, $07, $FE, $30, $07, $40, $6C, $92; $9297 unread
	.byte $60, $40, $E3, $92, $60, $40, $AF, $9E, $DD, $30, $06, $A9, $30, $D0, $0F, $40; $92A7 unread
	.byte $B6, $9E, $C9, $00, $9D, $30, $07, $9D, $50, $06, $9D, $70, $06, $60, $C9, $08; $92B7 unread
	.byte $40, $7F, $8A, $40, $63, $DD, $10, $01, $60, $C9, $00, $DD, $B0, $05, $85, $12; $92C7 unread
	.byte $DD, $30, $06, $18, $69, $20, $85, $13, $40, $C8, $91, $60, $C5, $39, $49, $3F; $92D7 unread
	.byte $F0, $01, $60, $C9, $08, $40, $72, $DD, $10, $01, $60, $C0, $02, $C9, $00, $40; $92E7 unread
	.byte $1F, $D4, $CC, $01, $69, $40, $8C, $DD, $40, $A1, $DD, $C0, $02, $C9, $10, $40; $92F7 unread
	.byte $1F, $D4, $CC, $02, $69, $40, $8C, $DD, $40, $A1, $DD, $C0, $02, $C9, $20, $40; $9307 unread
	.byte $1F, $D4, $CC, $03, $69, $40, $8C, $DD, $40, $A1, $DD, $C0, $02, $C9, $30, $40; $9317 unread
	.byte $1F, $D4, $CC, $04, $69, $40, $8C, $DD, $40, $A1, $DD, $C0, $02, $C9, $40, $40; $9327 unread
	.byte $1F, $D4, $CC, $05, $69, $40, $8C, $DD, $40, $A1, $DD, $C0, $02, $C9, $50, $40; $9337 unread
	.byte $1F, $D4, $CC, $06, $69, $40, $8C, $DD, $40, $A1, $DD, $C0, $02, $C9, $60, $40; $9347 unread
	.byte $1F, $D4, $CC, $07, $69, $40, $8C, $DD, $40, $A1, $DD, $C0, $02, $C9, $70, $40; $9357 unread
	.byte $1F, $D4, $CC, $07, $69, $40, $8C, $DD, $40, $A1, $DD, $60, $85, $34, $DD, $B0; $9367 unread
	.byte $05, $85, $2D, $DD, $30, $06, $85, $2E, $DD, $10, $07, $85, $2F, $40, $94, $93; $9377 unread
	.byte $F0, $09, $18, $7D, $10, $07, $9D, $10, $07, $18, $60, $58, $60, $8A, $28, $C5; $9387 unread
	.byte $2F, $40, $E6, $93, $C5, $29, $85, $2B, $C5, $2A, $85, $2C, $C5, $2F, $58, $E5; $9397 unread
	.byte $34, $40, $E6, $93, $C5, $2A, $A5, $2C, $B0, $04, $C5, $29, $A5, $2B, $F0, $05; $93A7 unread
	.byte $D0, $03, $2C, $DD, $93, $C5, $2F, $18, $65, $34, $40, $E6, $93, $C5, $2A, $A5; $93B7 unread
	.byte $2C, $B0, $04, $C5, $29, $A5, $2B, $F0, $02, $90, $05, $68, $CA, $C9, $00, $60; $93C7 unread
	.byte $68, $CA, $C5, $34, $18, $60, $68, $CA, $C9, $00, $58, $E5, $34, $58, $60, $40; $93D7 unread
	.byte $08, $D4, $C5, $2D, $18, $65, $26, $58, $ED, $02, $68, $D0, $05, $29, $FF, $18; $93E7 unread
	.byte $69, $01, $40, $46, $94, $C5, $25, $85, $29, $C5, $26, $85, $2A, $C5, $2E, $18; $93F7 unread
	.byte $65, $28, $58, $ED, $04, $68, $D0, $05, $29, $FF, $18, $69, $01, $40, $46, $94; $9407 unread
	.byte $18, $C5, $29, $65, $25, $85, $29, $C5, $2A, $65, $26, $85, $2A, $60, $85, $34; $9417 unread
	.byte $DD, $00, $7D, $85, $2D, $DD, $80, $7C, $85, $2E, $DD, $60, $7D, $85, $2F, $40; $9427 unread
	.byte $94, $93, $F0, $09, $18, $7D, $60, $7D, $9D, $60, $7D, $18, $60, $58, $60, $84; $9437 unread
	.byte $D1, $85, $D0, $85, $26, $C9, $00, $C0, $07, $0A, $46, $26, $90, $07, $18, $65; $9447 unread
	.byte $D0, $90, $02, $E6, $26, $88, $10, $F1, $26, $26, $6A, $85, $25, $C4, $D1, $60; $9457 unread
	.byte $DD, $10, $07, $18, $69, $08, $49, $7F, $2A, $2A, $2A, $2A, $9D, $70, $05, $60; $9467 unread
	.byte $DD, $10, $07, $18, $69, $04, $49, $7F, $2A, $2A, $2A, $9D, $70, $05, $60, $DD; $9477 unread
	.byte $10, $07, $18, $69, $04, $49, $7F, $2A, $2A, $2A, $09, $10, $9D, $70, $05, $60; $9487 unread
	.byte $DD, $10, $07, $18, $69, $02, $49, $3F, $2A, $2A, $9D, $70, $05, $60; $9497 unread
dat_1C_94A5:
	.byte $A9                                                     ; $94A5 read
dat_1C_94A6:
	.byte $94                                                     ; $94A6 read
	.byte $D7, $94, $30, $9C, $39, $9C, $39, $9C, $39, $9C, $39, $9C; $94A7 unread
	.byte $54, $9C                                                ; $94B3 read
	.byte $42, $9C, $42, $9C, $42, $9C, $42, $9C, $4B, $9C, $03, $95, $E1, $94, $F9, $94; $94B5 unread
	.byte $D7, $94, $EB, $94, $ED, $94, $11, $CA, $CF, $94, $81, $9C, $78, $9C, $66, $9C; $94C5 unread
	.byte $6F, $9C, $61, $9C, $66, $9C, $6F, $9C, $78, $9C, $81, $9C, $E1, $9C, $E6, $9C; $94D5 unread
	.byte $D8, $9C, $EF, $9C, $D3, $9C, $F4, $9C, $02, $9D, $22, $9D, $F9, $9C, $07, $9D; $94E5 unread
	.byte $10, $9D, $19, $9D, $27, $9D, $27, $9D, $35, $9D, $2C, $9D, $27, $9D, $43, $9D; $94F5 unread
	.byte $4C, $9D, $55, $9D, $4C, $9D                            ; $9505 unread
dat_1C_950B:
	.byte $83                                                     ; $950B unread
dat_1C_950C:
	.byte $95, $83, $95                                           ; $950C unread
	.byte $83, $95                                                ; $950F read
	.byte $8B, $95, $9B, $95, $9F, $95, $A3, $95                  ; $9511 unread
	.byte $BB, $95                                                ; $9519 read
	.byte $A3, $95, $A3, $95, $A3, $95, $C7, $95, $D7, $95, $AB, $95, $B5, $95, $B7, $95; $951B unread
	.byte $B9, $95, $A3, $95, $A3, $95, $A3, $95, $A3, $95, $A3, $95, $A3, $95, $A3, $95; $952B unread
	.byte $A3, $95, $A3, $95, $A3, $95, $A3, $95, $A3, $95, $A3, $95, $A3, $95, $A3, $95; $953B unread
	.byte $D7, $94, $ED, $95, $ED, $95, $ED, $95, $ED, $95, $DF, $95, $E1, $95, $E3, $95; $954B unread
	.byte $1A, $96, $23, $96, $2C, $96, $35, $96, $3E, $96, $47, $96, $50, $96, $59, $96; $955B unread
	.byte $62, $96, $6B, $96, $74, $96, $7D, $96, $86, $96, $8F, $96, $98, $96, $A1, $96; $956B unread
	.byte $AA, $96, $B3, $96, $BC, $96, $C5, $96                  ; $957B unread
	.byte $CE, $96, $D7, $96, $E0, $96, $E9, $96                  ; $9583 read
	.byte $F2, $96, $FB, $96, $04, $97, $0D, $97, $16, $97, $1F, $97, $28, $97, $31, $97; $958B unread
	.byte $82, $97, $8B, $97, $94, $97, $A5, $97, $B6, $97, $BF, $97, $C8, $97, $D1, $97; $959B unread
	.byte $6E, $99, $77, $99, $80, $99, $89, $99, $FD, $98, $92, $99, $13, $9A, $8C, $9A; $95AB unread
	.byte $05, $9B                                                ; $95BB read
	.byte $1E, $9B, $37, $9B, $50, $9B, $69, $9B, $86, $9B, $DA, $97, $F3, $97, $0C, $98; $95BD unread
	.byte $25, $98, $3E, $98, $57, $98, $70, $98, $89, $98, $A2, $98, $AF, $98, $BC, $98; $95CD unread
	.byte $C9, $98, $0E, $9C, $05, $9C, $C4, $9B, $D1, $9B, $DE, $9B, $EB, $9B, $F8, $9B; $95DD unread
	.byte $EF, $95, $80, $04, $96, $02, $96, $0C, $96, $0E, $96, $10, $96, $12, $96, $14; $95ED unread
	.byte $96, $16, $96, $18, $96, $3E, $9D, $5E, $9D, $63, $9D, $68, $9D, $6D, $9D, $72; $95FD unread
	.byte $9D, $77, $9D, $7C, $9D, $85, $9D, $8E, $9D, $93, $9D, $A3, $9B, $F8, $03, $00; $960D unread
	.byte $F8, $F8, $05, $00, $00, $80, $F8, $07, $00, $F8, $F8, $09, $00, $00, $80, $F8; $961D unread
	.byte $0B, $00, $F8, $F8, $0D, $00, $00, $80, $F8, $0F, $00, $F8, $F8, $11, $00, $00; $962D unread
	.byte $80, $F8, $13, $00, $F8, $F8, $15, $00, $00, $80, $F8, $17, $00, $F8, $F8, $19; $963D unread
	.byte $00, $00, $80, $F8, $1B, $00, $F8, $F8, $1D, $00, $00, $80, $F8, $1F, $00, $F8; $964D unread
	.byte $F8, $21, $00, $00, $80, $F8, $23, $00, $F8, $F8, $25, $00, $00, $80, $F8, $21; $965D unread
	.byte $40, $F8, $F8, $1F, $40, $00, $80, $F8, $1D, $40, $F8, $F8, $1B, $40, $00, $80; $966D unread
	.byte $F8, $19, $40, $F8, $F8, $17, $40, $00, $80, $F8, $15, $40, $F8, $F8, $13, $40; $967D unread
	.byte $00, $80, $F8, $11, $40, $F8, $F8, $0F, $40, $00, $80, $F8, $0D, $40, $F8, $F8; $968D unread
	.byte $0B, $40, $00, $80, $F8, $09, $40, $F8, $F8, $07, $40, $00, $80, $F8, $27, $00; $969D unread
	.byte $F8, $F8, $29, $00, $00, $80, $F8, $2B, $00, $F8, $F8, $2D, $00, $00, $80, $F8; $96AD unread
	.byte $2F, $00, $F8, $F8, $31, $00, $00, $80, $F8, $2D, $40, $F8, $F8, $2B, $40, $00; $96BD unread
	.byte $80                                                     ; $96CD unread
	.byte $F8, $33, $00, $F8, $F8, $35, $00, $00, $80, $F8, $37, $00, $F8, $F8, $39, $00; $96CE read
	.byte $00, $80, $F8, $3B, $00, $F8, $F8, $3D, $00, $00, $80, $F8, $39, $40, $F8, $F8; $96DE read
	.byte $37, $40, $00, $80                                      ; $96EE read
	.byte $F8, $3F, $00, $F8, $F8, $01, $04, $00, $80, $F8, $03, $04, $F8, $F8, $05, $04; $96F2 unread
	.byte $00, $80, $F8, $07, $04, $F8, $F8, $09, $04, $00, $80, $F8, $0B, $04, $F8, $F8; $9702 unread
	.byte $0D, $04, $00, $80, $F8, $0F, $04, $F8, $F8, $11, $04, $00, $80, $F8, $13, $04; $9712 unread
	.byte $F8, $F8, $15, $04, $00, $80, $F8, $17, $04, $F8, $F8, $19, $04, $00, $80, $F8; $9722 unread
	.byte $1B, $04, $F8, $F8, $1D, $04, $00, $80, $F8, $3F, $00, $F8, $F8, $01, $04, $00; $9732 unread
	.byte $80, $F8, $03, $04, $F8, $F8, $05, $04, $00, $80, $F8, $07, $04, $F8, $F8, $09; $9742 unread
	.byte $04, $00, $80, $F8, $0B, $04, $F8, $F8, $0D, $04, $00, $80, $F8, $0F, $04, $F8; $9752 unread
	.byte $F8, $11, $04, $00, $80, $F8, $13, $04, $F8, $F8, $15, $04, $00, $80, $F8, $17; $9762 unread
	.byte $04, $F8, $F8, $19, $04, $00, $80, $F8, $1B, $04, $F8, $F8, $1D, $04, $00, $80; $9772 unread
	.byte $F8, $1F, $04, $F8, $F8, $21, $04, $00, $80, $F8, $21, $44, $F8, $F8, $1F, $44; $9782 unread
	.byte $00, $80, $F0, $23, $04, $F8, $F0, $25, $04, $00, $00, $27, $04, $F8, $00, $27; $9792 unread
	.byte $44, $00, $80, $F0, $23, $04, $F8, $F0, $25, $04, $00, $00, $27, $04, $F8, $00; $97A2 unread
	.byte $27, $44, $00, $80, $F8, $29, $04, $F8, $F8, $2B, $04, $00, $80, $F8, $2D, $04; $97B2 unread
	.byte $F8, $F8, $2F, $04, $00, $80, $F8, $31, $04, $F8, $F8, $33, $04, $00, $80, $F8; $97C2 unread
	.byte $35, $04, $F8, $F8, $37, $04, $00, $80, $F0, $39, $04, $F4, $F0, $3B, $04, $FC; $97D2 unread
	.byte $F0, $39, $44, $04, $00, $3D, $04, $F4, $00, $3F, $04, $FC, $00, $3D, $44, $04; $97E2 unread
	.byte $80, $F0, $01, $08, $F4, $F0, $03, $08, $FC, $F0, $05, $08, $04, $00, $07, $08; $97F2 unread
	.byte $F4, $00, $09, $08, $FC, $00, $0B, $08, $04, $80, $F0, $0D, $08, $F4, $F0, $0F; $9802 unread
	.byte $08, $FC, $F0, $11, $08, $04, $00, $13, $08, $F4, $00, $15, $08, $FC, $00, $17; $9812 unread
	.byte $08, $04, $80, $F0, $19, $08, $F4, $F0, $1B, $08, $FC, $F0, $1D, $08, $04, $00; $9822 unread
	.byte $1F, $08, $F4, $00, $21, $08, $FC, $00, $23, $08, $04, $80, $F0, $25, $08, $F4; $9832 unread
	.byte $F0, $27, $08, $FC, $F0, $25, $48, $04, $00, $29, $08, $F4, $00, $2B, $08, $FC; $9842 unread
	.byte $00, $29, $48, $04, $80, $F0, $2D, $08, $F4, $F0, $2F, $08, $FC, $F0, $31, $08; $9852 unread
	.byte $04, $00, $33, $08, $F4, $00, $35, $08, $FC, $00, $37, $08, $04, $80, $F0, $11; $9862 unread
	.byte $48, $F4, $F0, $0F, $48, $FC, $F0, $0D, $48, $04, $00, $17, $48, $F4, $00, $15; $9872 unread
	.byte $48, $FC, $00, $13, $48, $04, $80, $F0, $05, $48, $F4, $F0, $03, $48, $FC, $F0; $9882 unread
	.byte $01, $48, $04, $00, $0B, $48, $F4, $00, $09, $48, $FC, $00, $07, $48, $04, $80; $9892 unread
	.byte $F8, $39, $08, $F4, $F8, $3B, $08, $FC, $F8, $3D, $08, $04, $80, $F8, $3F, $08; $98A2 unread
	.byte $F4, $F8, $3B, $08, $FC, $F8, $01, $0C, $04, $80, $F8, $03, $0C, $F4, $F8, $3B; $98B2 unread
	.byte $08, $FC, $F8, $03, $4C, $04, $80, $F8, $05, $0C, $F4, $F8, $3B, $08, $FC, $F8; $98C2 unread
	.byte $05, $4C, $04, $80, $F8, $07, $0C, $F4, $F8, $3B, $08, $FC, $F8, $07, $4C, $04; $98D2 unread
	.byte $80, $F8, $09, $0C, $F4, $F8, $3B, $08, $FC, $F8, $09, $4C, $04, $80, $F8, $0B; $98E2 unread
	.byte $0C, $F4, $F8, $3B, $08, $FC, $F8, $0D, $0C, $04, $80, $E0, $0F, $0C, $E0, $E0; $98F2 unread
	.byte $11, $0C, $E8, $E0, $13, $0C, $F0, $E0, $15, $0C, $F8, $E0, $15, $4C, $00, $E0; $9902 unread
	.byte $13, $4C, $08, $E0, $11, $4C, $10, $E0, $0F, $4C, $18, $F0, $17, $0C, $E0, $F0; $9912 unread
	.byte $19, $0C, $E8, $F0, $1B, $0C, $F0, $F0, $1D, $0C, $F8, $F0, $1D, $4C, $00, $F0; $9922 unread
	.byte $1B, $4C, $08, $F0, $19, $4C, $10, $F0, $17, $4C, $18, $00, $1F, $0C, $E0, $00; $9932 unread
	.byte $21, $0C, $E8, $00, $23, $0C, $F0, $00, $25, $0C, $F8, $00, $25, $4C, $00, $00; $9942 unread
	.byte $23, $4C, $08, $00, $21, $4C, $10, $00, $1F, $4C, $18, $10, $27, $0C, $F0, $10; $9952 unread
	.byte $29, $0C, $F8, $10, $29, $4C, $00, $10, $27, $4C, $08, $80, $F8, $2B, $0C, $F8; $9962 unread
	.byte $F8, $2D, $0C, $00, $80, $F8, $2F, $0C, $F8, $F8, $31, $0C, $00, $80, $F8, $31; $9972 unread
	.byte $4C, $F8, $F8, $2F, $4C, $00, $80, $F8, $2D, $4C, $F8, $F8, $2B, $4C, $00, $80; $9982 unread
	.byte $E0, $33, $0C, $E0, $E0, $35, $0C, $E8, $E0, $37, $0C, $F0, $E0, $39, $0C, $F8; $9992 unread
	.byte $E0, $39, $4C, $00, $E0, $37, $4C, $08, $E0, $35, $4C, $10, $E0, $33, $4C, $18; $99A2 unread
	.byte $F0, $3B, $0C, $E0, $F0, $3D, $0C, $E8, $F0, $3F, $0D, $F0, $F0, $41, $01, $F8; $99B2 unread
	.byte $F0, $41, $41, $00, $F0, $3F, $4D, $09, $F0, $3D, $4C, $10, $F0, $3B, $4C, $18; $99C2 unread
	.byte $00, $43, $00, $E0, $00, $45, $00, $E8, $00, $47, $00, $F0, $00, $49, $00, $F8; $99D2 unread
	.byte $00, $49, $40, $00, $00, $47, $40, $08, $00, $45, $40, $10, $00, $43, $40, $18; $99E2 unread
	.byte $10, $4B, $00, $E0, $10, $4D, $00, $E8, $10, $4F, $00, $F0, $10, $51, $00, $F8; $99F2 unread
	.byte $10, $51, $40, $00, $10, $4F, $40, $08, $10, $4D, $40, $10, $10, $4B, $40, $18; $9A02 unread
	.byte $80, $E0, $53, $00, $E0, $E0, $55, $00, $E8, $E0, $57, $00, $F0, $E0, $59, $00; $9A12 unread
	.byte $F8, $E0, $59, $40, $00, $E0, $57, $40, $08, $E0, $55, $40, $10, $E0, $53, $40; $9A22 unread
	.byte $18, $F0, $5B, $00, $E0, $F0, $5D, $00, $E8, $F0, $5F, $00, $F0, $F0, $61, $00; $9A32 unread
	.byte $F8, $F0, $61, $40, $00, $F0, $5F, $40, $08, $F0, $5D, $40, $10, $F0, $5B, $40; $9A42 unread
	.byte $18, $00, $63, $00, $E0, $00, $65, $00, $E8, $00, $67, $01, $F0, $00, $69, $01; $9A52 unread
	.byte $F8, $00, $69, $41, $00, $00, $67, $41, $08, $00, $65, $40, $10, $00, $63, $40; $9A62 unread
	.byte $18, $10, $6B, $00, $E0, $10, $6D, $00, $E8, $10, $6F, $00, $F0, $10, $6F, $40; $9A72 unread
	.byte $08, $10, $6D, $40, $10, $10, $6B, $40, $18, $80, $E0, $71, $00, $E0, $E0, $73; $9A82 unread
	.byte $00, $E8, $E0, $75, $01, $F0, $E0, $77, $01, $F8, $E0, $77, $41, $00, $E0, $75; $9A92 unread
	.byte $41, $08, $E0, $73, $40, $10, $E0, $71, $40, $18, $F0, $79, $00, $E0, $F0, $7B; $9AA2 unread
	.byte $00, $E8, $F0, $7D, $01, $F0, $F0, $7F, $01, $F8, $F0, $7F, $41, $00, $F0, $7D; $9AB2 unread
	.byte $41, $08, $F0, $7B, $40, $10, $F0, $79, $40, $18, $00, $41, $04, $E0, $00, $43; $9AC2 unread
	.byte $04, $E8, $00, $45, $05, $F0, $00, $47, $05, $F8, $00, $49, $05, $00, $00, $45; $9AD2 unread
	.byte $45, $08, $00, $43, $44, $10, $00, $41, $44, $18, $10, $4B, $04, $E0, $10, $4D; $9AE2 unread
	.byte $04, $E8, $10, $4F, $04, $F8, $10, $51, $04, $00, $10, $4D, $44, $10, $10, $4B; $9AF2 unread
	.byte $44, $18, $80                                           ; $9B02 unread
	.byte $F8, $45, $08, $E4, $F8, $47, $08, $EC, $F8, $67, $04, $F4, $F8, $73, $04, $FC; $9B05 read
	.byte $F8, $6F, $04, $04, $F8, $55, $04, $14, $80             ; $9B15 read
	.byte $F8, $45, $08, $E4, $F8, $47, $08, $EC, $F8, $67, $04, $F4, $F8, $73, $04, $FC; $9B1E unread
	.byte $F8, $6F, $04, $04, $F8, $57, $04, $14, $80, $F8, $45, $08, $E4, $F8, $47, $08; $9B2E unread
	.byte $EC, $F8, $67, $04, $F4, $F8, $73, $04, $FC, $F8, $6F, $04, $04, $F8, $59, $04; $9B3E unread
	.byte $14, $80, $F8, $45, $08, $E4, $F8, $47, $08, $EC, $F8, $67, $04, $F4, $F8, $73; $9B4E unread
	.byte $04, $FC, $F8, $6F, $04, $04, $F8, $5B, $04, $14, $80, $F8, $55, $04, $E0, $F8; $9B5E unread
	.byte $41, $08, $E8, $F8, $43, $08, $F8, $F8, $6F, $04, $00, $F8, $67, $04, $08, $F8; $9B6E unread
	.byte $6D, $04, $10, $F8, $4F, $08, $18, $80, $F8, $57, $04, $E0, $F8, $41, $08, $E8; $9B7E unread
	.byte $F8, $43, $08, $F8, $F8, $6F, $04, $00, $F8, $67, $04, $08, $F8, $6D, $04, $10; $9B8E unread
	.byte $F8, $4F, $08, $18, $80, $F8, $73, $04, $DC, $F8, $67, $04, $E4, $F8, $7D, $04; $9B9E unread
	.byte $EC, $F8, $6F, $04, $F4, $F8, $53, $04, $04, $F8, $4B, $08, $0C, $F8, $6F, $04; $9BAE unread
	.byte $14, $F8, $43, $08, $1C, $80, $F8, $53, $08, $F4, $F8, $55, $08, $FC, $F8, $57; $9BBE unread
	.byte $08, $04, $80, $F8, $53, $08, $F4, $F8, $59, $08, $FC, $F8, $57, $08, $04, $80; $9BCE unread
	.byte $F8, $53, $08, $F4, $F8, $5B, $08, $FC, $F8, $57, $08, $04, $80, $F8, $53, $08; $9BDE unread
	.byte $F4, $F8, $5D, $08, $FC, $F8, $57, $08, $04, $80, $F8, $53, $08, $F4, $F8, $5F; $9BEE unread
	.byte $08, $FC, $F8, $57, $08, $04, $80, $F8, $61, $08, $F8, $F8, $63, $08, $00, $80; $9BFE unread
	.byte $F8, $65, $08, $F8, $F8, $67, $08, $00, $80, $F8, $69, $08, $E8, $F8, $6B, $08; $9C0E unread
	.byte $F0, $F8, $6D, $08, $F8, $F8, $6F, $08, $00, $F8, $71, $08, $08, $F8, $73, $08; $9C1E unread
	.byte $10, $80, $F8, $75, $08, $F8, $F8, $77, $08, $00, $80, $F8, $79, $08, $F8, $F8; $9C2E unread
	.byte $7B, $08, $00, $80, $F8, $7B, $48, $F8, $F8, $79, $48, $00, $80, $F8, $77, $48; $9C3E unread
	.byte $F8, $F8, $75, $48, $00, $80                            ; $9C4E unread
	.byte $F8, $7D, $08, $F4, $F8, $7F, $08, $FC, $F8, $7D, $48, $04, $80; $9C54 read
	.byte $F8, $41, $0C, $FC, $80, $F8, $43, $0C, $F8, $F8, $43, $4C, $00, $80, $F8, $45; $9C61 unread
	.byte $0C, $F8, $F8, $45, $4C, $00, $80, $F8, $47, $0C, $F8, $F8, $47, $4C, $00, $80; $9C71 unread
	.byte $F0, $49, $0C, $F4, $F0, $4B, $0C, $FC, $F0, $49, $4C, $04, $00, $4D, $0C, $F4; $9C81 unread
	.byte $00, $4F, $0C, $FC, $00, $4D, $4C, $04, $80, $F0, $49, $0C, $F4, $F0, $4B, $0C; $9C91 unread
	.byte $FC, $F0, $49, $4C, $04, $00, $4D, $0C, $F4, $00, $4F, $0C, $FC, $00, $4D, $4C; $9CA1 unread
	.byte $04, $80, $F8, $41, $0C, $FC, $80, $F8, $43, $0C, $F8, $F8, $43, $4C, $00, $80; $9CB1 unread
	.byte $F8, $45, $0C, $F8, $F8, $45, $4C, $00, $80, $F8, $47, $0C, $F8, $F8, $47, $4C; $9CC1 unread
	.byte $00, $80, $F8, $51, $0C, $FC, $80, $F8, $53, $0C, $F8, $F8, $55, $0C, $00, $80; $9CD1 unread
	.byte $F8, $57, $0C, $FC, $80, $F8, $55, $4C, $F8, $F8, $53, $4C, $00, $80, $F8, $51; $9CE1 unread
	.byte $4C, $FC, $80, $F8, $59, $0C, $FC, $80, $F8, $5B, $0C, $F8, $F8, $5D, $0C, $00; $9CF1 unread
	.byte $80, $F8, $5F, $0C, $FC, $80, $F8, $5D, $4C, $F8, $F8, $5B, $4C, $00, $80, $F8; $9D01 unread
	.byte $61, $0C, $F8, $F8, $63, $0C, $00, $80, $F8, $65, $0C, $F8, $F8, $67, $0C, $00; $9D11 unread
	.byte $80, $F8, $69, $0C, $FC, $80, $F8, $6B, $0C, $FC, $80, $F8, $6D, $0C, $F8, $F8; $9D21 unread
	.byte $6F, $0C, $00, $80, $F8, $6F, $4C, $F8, $F8, $6D, $4C, $00, $80, $F8, $6E, $4C; $9D31 unread
	.byte $FC, $80, $F8, $71, $0C, $F8, $F8, $71, $4C, $00, $80, $F8, $73, $0C, $F8, $F8; $9D41 unread
	.byte $73, $4C, $00, $80, $F8, $75, $0C, $F8, $F8, $75, $4C, $00, $80, $F8, $77, $0C; $9D51 unread
	.byte $FC, $80, $F8, $77, $4C, $FC, $80, $F8, $79, $0C, $FC, $80, $F8, $79, $4C, $FC; $9D61 unread
	.byte $80, $F8, $7B, $0C, $FC, $80, $F8, $6B, $0C, $FC, $80, $F8, $7D, $0C, $F8, $F8; $9D71 unread
	.byte $7D, $4C, $00, $80, $F8, $7F, $0C, $F8, $F8, $7F, $4C, $00, $80, $F8, $81, $00; $9D81 unread
	.byte $FC, $80, $F8, $83, $00, $FC, $80, $00, $00, $AE, $06, $4E, $06, $F3, $05, $9E; $9D91 unread
	.byte $05, $4D, $05, $01, $05, $B9, $04, $75, $04, $35, $04, $F9, $03, $BF, $03, $8A; $9DA1 unread
	.byte $03, $57, $03, $27, $03, $F9, $02, $CF, $02, $A6, $02, $80, $02, $5C, $02, $3A; $9DB1 unread
	.byte $02, $1A, $02, $FC, $01, $DF, $01, $C5, $01, $AB, $01, $93, $01, $7C, $01, $67; $9DC1 unread
	.byte $01, $53, $01, $40, $01, $2E, $01, $1D, $01, $0D, $01, $FE, $00, $EF, $00, $E2; $9DD1 unread
	.byte $00, $D5, $00, $C9, $00, $BE, $00, $B3, $00, $A9, $00, $A0, $00, $97, $00, $8E; $9DE1 unread
	.byte $00, $86, $00, $7F, $00, $77, $00, $71, $00, $6A, $00, $64, $00, $5F, $00, $59; $9DF1 unread
	.byte $00, $54, $00, $50, $00, $4B, $00, $47, $00, $43, $00, $3F, $00, $3B, $00, $38; $9E01 unread
	.byte $00, $35, $00, $32, $00, $2F, $00, $2C, $00, $2A, $00, $28, $00, $25, $00, $23; $9E11 unread
	.byte $00, $21, $00, $1F, $00, $1D, $00, $1C, $00, $1A, $00, $19, $00, $17, $00, $16; $9E21 unread
	.byte $00, $15, $00, $14, $00, $12, $00, $11, $00, $10, $00, $0F, $00, $0E, $00, $0E; $9E31 unread
	.byte $00, $FF, $FF, $00, $10, $04, $00, $05, $04, $04, $10, $0A, $15, $01, $16, $0A; $9E41 unread
	.byte $01, $15, $16, $03, $17, $17, $04, $1C, $1C, $04, $22, $22, $01, $2A, $2A, $01; $9E51 unread
	.byte $2B, $2B, $01, $2C, $2C, $04, $39, $39, $0A, $48, $48, $13, $4F, $2C, $0A, $39; $9E61 unread
	.byte $17, $07, $1C, $4F, $01, $50, $50, $01, $51, $51, $01, $52, $52, $01, $53, $53; $9E71 unread
	.byte $01, $54, $2C, $01, $39, $0A, $04, $15, $54, $05, $5C, $5C, $05, $66, $66, $05; $9E81 unread
	.byte $6F, $6F, $02, $7C, $2C, $06, $39, $C5, $25, $9D, $D0, $05, $C5, $26, $9D, $F0; $9E91 unread
	.byte $05, $C5, $27, $9D, $50, $06, $C5, $28, $9D, $70, $06, $60, $60, $60, $D5, $B0; $9EA1 unread
	.byte $09, $40, $95, $B0, $60, $D5, $B0, $49, $BF, $95, $B0, $60, $00, $00, $00, $00; $9EB1 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9EC1 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9ED1 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9EE1 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9EF1 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F01 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F11 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F21 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F31 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F41 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F51 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F61 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F71 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F81 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F91 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9FA1 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9FB1 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9FC1 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9FD1 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9FE1 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9FF1 unread

