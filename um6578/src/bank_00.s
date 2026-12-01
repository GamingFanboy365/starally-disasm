; BANK_00: ROM chunks $00, $01
.include "symbols.inc"
.include "globals.inc"
.segment "BANK_00"

; ROM chunk $00  file offset $00010-$0100F  mapped at $8000-$8FFF
; switchable 4K bank (paged into $8000-$9FFF through $4040/$4041)
; coverage: 941 code bytes (487 seen executing), 34 data bytes read, 0 gfx, 3121 never touched

	.byte $09                                                     ; $8000 read
	.byte $09, $09                                                ; $8001 unread
	.byte $02, $E6                                                ; $8003 read
	.byte $02, $E6, $02, $E6                                      ; $8005 unread
	.byte $D3, $E6                                                ; $8009 read
	.byte $D3, $E6, $D3, $E6                                      ; $800B unread
	.byte $80, $87                                                ; $800F read
	.byte $5E, $8F, $3C, $97                                      ; $8011 unread
	.byte $88, $87                                                ; $8015 read
	.byte $66, $8F, $44, $97                                      ; $8017 unread
	.byte $9E, $87                                                ; $801B read
	.byte $7C, $8F, $61, $97                                      ; $801D unread
	.byte $04                                                     ; $8021 read
	.byte $04, $05, $05                                           ; $8022 unread
	.byte $97, $8E                                                ; $8025 read
	.byte $09, $9C, $B8, $8F, $A4, $9E                            ; $8027 unread
	.byte $00, $80                                                ; $802D read
	.byte $B1, $8E, $00, $80, $D4, $8F                            ; $802F unread
	.byte $00, $8A                                                ; $8035 read
	.byte $B1, $98, $00, $8A, $D4, $99                            ; $8037 unread
	.byte $48, $8E                                                ; $803D read
	.byte $A1, $9B, $50, $8F, $3C, $9E                            ; $803F unread
	.byte $57, $8E                                                ; $8045 read
	.byte $C9, $9B, $78, $8F, $64, $9E                            ; $8047 unread
	ldx #$00                    ; $804D
	lda $32                     ; $804F
	bne loc_00_805E             ; $8051
	lda $98,x                   ; $8053
	bpl loc_00_8069             ; $8055
	txa                         ; $8057
	pha                         ; $8058
	jsr sub_00_806A             ; $8059
	pla                         ; $805C
	tax                         ; $805D
loc_00_805E:
	lda $98,x                   ; $805E
	bpl loc_00_8069             ; $8060
	txa                         ; $8062
	pha                         ; $8063
	jsr sub_00_84BF             ; $8064
	pla                         ; $8067
	tax                         ; $8068
loc_00_8069:
	rts                         ; $8069

sub_00_806A:
	lda $9A,x                   ; $806A
	asl a                       ; $806C
	tay                         ; $806D
	lda dat_00_807B,y           ; $806E
	sta $25                     ; $8071
	lda dat_00_807C,y           ; $8073
	sta $26                     ; $8076
	jmp ($0025)                 ; $8078
dat_00_807B:
	.byte $7F                                                     ; $807B read
dat_00_807C:
	.byte $80                                                     ; $807C read
	.byte $A5, $83                                                ; $807D unread
	lda $98,x                   ; $807F
	and #$20                    ; $8081
	beq loc_00_8089             ; $8083
	jsr sub_00_80EB             ; $8085  ; (not seen executing)
	rts                         ; $8088  ; (not seen executing)
loc_00_8089:
	ldy $96                     ; $8089
	ldx $099E                   ; $808B
	lda $47,x                   ; $808E
	and #$03                    ; $8090
	asl a                       ; $8092
	tax                         ; $8093
	lda dat_00_8326,x           ; $8094
	sta $25                     ; $8097
	lda dat_00_8327,x           ; $8099
	sta $26                     ; $809C
	jsr sub_C6C3                ; $809E
	ldx $099E                   ; $80A1
	lda $47,x                   ; $80A4
	lsr a                       ; $80A6
	lsr a                       ; $80A7
	and #$03                    ; $80A8
	asl a                       ; $80AA
	tax                         ; $80AB
	lda dat_00_832E,x           ; $80AC
	sta $25                     ; $80AF
	lda dat_00_832F,x           ; $80B1
	sta $26                     ; $80B4
	jsr sub_C6C3                ; $80B6
	ldx $099E                   ; $80B9
	lda $49,x                   ; $80BC
	and #$80                    ; $80BE
	beq loc_00_80CA             ; $80C0
	lda #$13                    ; $80C2  ; (not seen executing)
	sta $18CD                   ; $80C4  ; (not seen executing)
	jsr sub_00_8110             ; $80C7  ; (not seen executing)
loc_00_80CA:
	jsr sub_00_80CE             ; $80CA
	rts                         ; $80CD

sub_00_80CE:
	lda $0986                   ; $80CE
	beq loc_00_80EA             ; $80D1
	dec $0986                   ; $80D3  ; (not seen executing)
	beq loc_00_80E3             ; $80D6  ; (not seen executing)
	and #$03                    ; $80D8  ; (not seen executing)
	bne loc_00_80EA             ; $80DA  ; (not seen executing)
	lda $98                     ; $80DC  ; (not seen executing)
	eor #$01                    ; $80DE  ; (not seen executing)
	sta $98                     ; $80E0  ; (not seen executing)
	rts                         ; $80E2  ; (not seen executing)
loc_00_80E3:
	lda $98                     ; $80E3  ; (not seen executing)
	and #$BE                    ; $80E5  ; (not seen executing)
	sta $98                     ; $80E7  ; (not seen executing)
	rts                         ; $80E9  ; (not seen executing)
loc_00_80EA:
	rts                         ; $80EA

sub_00_80EB:
	lda $0984                   ; $80EB  ; (not seen executing)
	sec                         ; $80EE  ; (not seen executing)
	sbc #$08                    ; $80EF  ; (not seen executing)
	sta $0984                   ; $80F1  ; (not seen executing)
	cmp #$F8                    ; $80F4  ; (not seen executing)
	bcc loc_00_8107             ; $80F6  ; (not seen executing)
	jsr sub_01_9E64             ; $80F8  ; (not seen executing)
	lsr $98                     ; $80FB  ; (not seen executing)
	lda #$80                    ; $80FD  ; (not seen executing)
	sta $0982                   ; $80FF  ; (not seen executing)
	lda #$B0                    ; $8102  ; (not seen executing)
	sta $0984                   ; $8104  ; (not seen executing)
loc_00_8107:
	rts                         ; $8107  ; (not seen executing)
	.byte $00, $00, $00, $00, $00, $00, $00, $00                  ; $8108 unread

sub_00_8110:
	lda $93                     ; $8110  ; (not seen executing)
	asl a                       ; $8112  ; (not seen executing)
	tay                         ; $8113  ; (not seen executing)
	lda dat_00_8121,y           ; $8114  ; (not seen executing)
	sta $25                     ; $8117  ; (not seen executing)
	lda dat_00_8122,y           ; $8119  ; (not seen executing)
	sta $26                     ; $811C  ; (not seen executing)
	jmp ($0025)                 ; $811E  ; (not seen executing)
dat_00_8121:
	.byte $30                                                     ; $8121 unread
dat_00_8122:
	.byte $81, $99, $81, $44, $82, $B0, $82, $FF, $81, $04, $06, $03, $05, $05, $A4, $94; $8122 unread
	.byte $B9, $6F, $81, $20, $EE, $D1, $30, $34, $A4, $94, $BE, $6F, $81, $BC, $70, $09; $8132 unread
	.byte $A9, $9F, $99, $A0, $00, $A9, $01, $99, $00, $05, $BD, $71, $81, $99, $10, $05; $8142 unread
	.byte $AD, $82, $09, $99, $30, $05, $AD, $84, $09, $99, $70, $05, $20, $77, $81, $A5; $8152 unread
	.byte $25, $99, $50, $05, $A5, $26, $99, $90, $05, $CA, $D0, $D1, $60, $01, $03, $05; $8162 unread
	.byte $00, $01, $02, $03, $04, $A5, $94, $D0, $09, $A9, $00, $85, $25, $A9, $F6, $85; $8172 unread
	.byte $26, $60, $BD, $8E, $81, $85, $25, $BD, $93, $81, $85, $26, $60, $00, $02, $FE; $8182 unread
	.byte $04, $FC, $F6, $F7, $F7, $F8, $F8, $A9, $03, $20, $EE, $D1, $30, $3D, $E6, $95; $8192 unread
	.byte $A4, $94, $BE, $DE, $81, $BC, $70, $09, $A9, $DE, $99, $A0, $00, $A9, $02, $99; $81A2 unread
	.byte $00, $05, $20, $E1, $81, $99, $10, $05, $20, $EF, $81, $18, $6D, $82, $09, $99; $81B2 unread
	.byte $30, $05, $AD, $84, $09, $38, $E9, $04, $99, $70, $05, $A9, $00, $99, $50, $05; $81C2 unread
	.byte $99, $90, $05, $8A, $0A, $99, $A0, $05, $CA, $D0, $CA, $60, $01, $03, $03, $A5; $81D2 unread
	.byte $94, $C9, $02, $D0, $05, $A5, $95, $29, $01, $60, $A9, $04, $60, $A5, $94, $F0; $81E2 unread
	.byte $0B, $A5, $95, $29, $01, $D0, $03, $A9, $F9, $60, $A9, $07, $60, $A0, $07, $B9; $81F2 unread
	.byte $A0, $00, $10, $04, $88, $10, $F8, $60, $A9, $8E, $99, $A0, $00, $AD, $82, $09; $8202 unread
	.byte $99, $30, $05, $AD, $84, $09, $99, $70, $05, $A5, $94, $C9, $02, $D0, $02, $A9; $8212 unread
	.byte $03, $99, $10, $05, $A9, $00, $99, $50, $05, $99, $40, $05, $99, $80, $05, $A9; $8222 unread
	.byte $F8, $99, $90, $05, $A9, $03, $99, $00, $05, $A9, $C0, $99, $A0, $05, $99, $B0; $8232 unread
	.byte $05, $60, $A4, $94, $B9, $86, $82, $20, $EE, $D1, $30, $37, $A4, $94, $BE, $86; $8242 unread
	.byte $82, $BC, $70, $09, $A9, $9F, $99, $A0, $00, $A9, $04, $99, $00, $05, $A9, $00; $8252 unread
	.byte $99, $10, $05, $99, $50, $05, $A9, $F4, $99, $90, $05, $20, $89, $82, $AD, $82; $8262 unread
	.byte $09, $18, $65, $27, $99, $30, $05, $AD, $84, $09, $18, $65, $29, $99, $70, $05; $8272 unread
	.byte $CA, $D0, $CE, $60, $02, $03, $04, $A5, $94, $C9, $01, $F0, $0B, $BD, $A4, $82; $8282 unread
	.byte $85, $27, $BD, $A8, $82, $85, $29, $60, $BD, $AC, $82, $85, $27, $BD, $A9, $82; $8292 unread
	.byte $85, $29, $60, $F8, $08, $F0, $10, $00, $00, $0C, $0C, $00, $F4, $0C, $A4, $94; $82A2 unread
	.byte $B9, $E2, $82, $20, $EE, $D1, $30, $27, $A4, $94, $BE, $E2, $82, $BC, $70, $09; $82B2 unread
	.byte $A9, $9F, $99, $A0, $00, $A9, $05, $99, $00, $05, $20, $E5, $82, $99, $10, $05; $82C2 unread
	.byte $AD, $82, $09, $99, $30, $05, $AD, $84, $09, $99, $70, $05, $CA, $D0, $DE, $60; $82D2 unread
	.byte $03, $04, $05, $A5, $94, $C9, $01, $F0, $10, $BD, $0F, $83, $99, $50, $05, $BD; $82E2 unread
	.byte $14, $83, $99, $90, $05, $BD, $0A, $83, $60, $BD, $1D, $83, $99, $50, $05, $BD; $82F2 unread
	.byte $21, $83, $99, $90, $05, $BD, $19, $83, $60, $00, $02, $03, $04, $05, $00, $FB; $8302 unread
	.byte $05, $FB, $05, $F7, $F9, $F9, $07, $07, $00, $02, $03, $01, $00, $FB, $05, $00; $8312 unread
	.byte $F7, $F9, $F9, $09                                      ; $8322 unread
dat_00_8326:
	.byte $36                                                     ; $8326 read
dat_00_8327:
	.byte $83                                                     ; $8327 read
	.byte $47, $83, $6A, $83, $36, $83                            ; $8328 unread
dat_00_832E:
	.byte $DC                                                     ; $832E read
dat_00_832F:
	.byte $C6                                                     ; $832F read
	.byte $83, $83, $94, $83, $DC, $C6                            ; $8330 unread
	lda $0980                   ; $8336
	cmp #$05                    ; $8339
	beq loc_00_8346             ; $833B
	bcs loc_00_8343             ; $833D  ; (not seen executing)
	inc $0980                   ; $833F  ; (not seen executing)
	rts                         ; $8342  ; (not seen executing)
loc_00_8343:
	dec $0980                   ; $8343  ; (not seen executing)
loc_00_8346:
	rts                         ; $8346
	.byte $AD, $82, $09, $38, $79, $62, $83, $C9, $F4, $90, $02, $A9, $F4, $8D, $82, $09; $8347 unread
	.byte $AD, $80, $09, $C9, $0A, $F0, $03, $EE, $80, $09, $60, $01, $02, $03, $04, $05; $8357 unread
	.byte $04, $03, $02, $AD, $82, $09, $18, $F9, $62, $83, $C9, $0C, $B0, $02, $A9, $0C; $8367 unread
	.byte $8D, $82, $09, $AD, $80, $09, $F0, $03, $CE, $80, $09, $60, $AD, $84, $09, $38; $8377 unread
	.byte $79, $62, $83, $C9, $C7, $90, $02, $A9, $C7, $8D, $84, $09, $60, $AD, $84, $09; $8387 unread
	.byte $18, $F9, $62, $83, $C9, $30, $B0, $02, $A9, $30, $8D, $84, $09, $60, $FE, $86; $8397 unread
	.byte $09, $BD, $86, $09, $4A, $4A, $4A, $4A, $9D, $80, $09, $C9, $04, $D0, $2B, $95; $83A7 unread
	.byte $98, $E0, $00, $D0, $16, $CE, $92, $09, $30, $12, $AD, $89, $09, $48, $20, $28; $83B7 unread
	.byte $84, $68, $8D, $89, $09, $A5, $98, $09, $40, $85, $98, $60, $A9, $00, $8D, $8E; $83C7 unread
	.byte $09, $85, $86, $20, $07, $D7, $20, $06, $D2, $60, $E0, $00, $D0, $FB, $A0, $0F; $83D7 unread
	.byte $B9, $A0, $00, $10, $04, $88, $10, $F8, $60, $A9, $01, $20, $7D, $84, $A5, $25; $83E7 unread
	.byte $18, $6D, $82, $09, $99, $30, $05, $A9, $00, $99, $10, $05, $99, $A0, $05, $65; $83F7 unread
	.byte $26, $D0, $1D, $A5, $27, $18, $6D, $84, $09, $99, $70, $05, $A9, $00, $65, $28; $8407 unread
	.byte $D0, $0E, $A5, $39, $29, $01, $09, $AE, $99, $A0, $00, $A9, $07, $99, $00, $05; $8417 unread
	.byte $60, $A2, $00, $86, $94, $86, $93, $A2, $00, $BD, $5D, $84, $95, $98, $BD, $61; $8427 unread
	.byte $84, $95, $9A, $BD, $65, $84, $9D, $80, $09, $BD, $69, $84, $9D, $86, $09, $BD; $8437 unread
	.byte $6D, $84, $9D, $88, $09, $BD, $71, $84, $9D, $89, $09, $A9, $80, $8D, $82, $09; $8447 unread
	.byte $A9, $B0, $8D, $84, $09, $60, $8A, $0B, $0B, $8E, $00, $02, $02, $03, $05, $08; $8457 unread
	.byte $08, $00, $80, $20, $60, $00, $00, $40, $40, $00, $00, $FF, $FF, $00, $20, $E8; $8467 unread
	.byte $D7, $20, $94, $D3, $E6, $85, $85, $D0, $A9, $4F, $18, $65, $38, $85, $25, $A9; $8477 unread
	.byte $9D, $85, $26, $B1, $25, $85, $27, $A9, $4F, $18, $65, $37, $85, $25, $B1, $25; $8487 unread
	.byte $85, $25, $A9, $00, $85, $26, $85, $28, $A5, $25, $C9, $80, $6A, $85, $25, $A5; $8497 unread
	.byte $27, $C9, $80, $6A, $85, $27, $C6, $D0, $10, $EE, $A5, $25, $10, $02, $C6, $26; $84A7 unread
	.byte $A5, $27, $10, $02, $C6, $28, $60                       ; $84B7 unread
loc_00_84BE:
	rts                         ; $84BE  ; (not seen executing)

sub_00_84BF:
	cpx #$00                    ; $84BF
	beq loc_00_84CA             ; $84C1
	txa                         ; $84C3  ; (not seen executing)
	eor $39                     ; $84C4  ; (not seen executing)
	and #$01                    ; $84C6  ; (not seen executing)
	beq loc_00_84BE             ; $84C8  ; (not seen executing)
loc_00_84CA:
	lda $0984,x                 ; $84CA
	sta $53                     ; $84CD
	lda $0982,x                 ; $84CF
	sta $51                     ; $84D2
	lda $9A,x                   ; $84D4
	asl a                       ; $84D6
	tay                         ; $84D7
	lda dat_01_94A5,y           ; $84D8
	sta $25                     ; $84DB
	lda dat_01_94A6,y           ; $84DD
	sta $26                     ; $84E0
	lda $0980,x                 ; $84E2
	asl a                       ; $84E5
	tay                         ; $84E6
	lda $98,x                   ; $84E7
	jmp loc_00_8A2B             ; $84E9
	lda $8F                     ; $84EC
	clc                         ; $84EE
	adc #$02                    ; $84EF
	cmp #$10                    ; $84F1
	bcc loc_00_84F7             ; $84F3
	sbc #$10                    ; $84F5
loc_00_84F7:
	sta $8F                     ; $84F7
	tax                         ; $84F9
loc_00_84FA:
	lda $32                     ; $84FA
	bne loc_00_850F             ; $84FC
	lda $A0,x                   ; $84FE
	bpl loc_00_851A             ; $8500
	txa                         ; $8502  ; (not seen executing)
	pha                         ; $8503  ; (not seen executing)
	jsr sub_00_8526             ; $8504  ; (not seen executing)
	pla                         ; $8507  ; (not seen executing)
	tax                         ; $8508  ; (not seen executing)
	pha                         ; $8509  ; (not seen executing)
	jsr sub_00_8800             ; $850A  ; (not seen executing)
	pla                         ; $850D  ; (not seen executing)
	tax                         ; $850E  ; (not seen executing)
loc_00_850F:
	lda $A0,x                   ; $850F  ; (not seen executing)
	bpl loc_00_851A             ; $8511  ; (not seen executing)
	txa                         ; $8513  ; (not seen executing)
	pha                         ; $8514  ; (not seen executing)
	jsr sub_00_872E             ; $8515  ; (not seen executing)
	pla                         ; $8518  ; (not seen executing)
	tax                         ; $8519  ; (not seen executing)
loc_00_851A:
	inx                         ; $851A
	cpx #$10                    ; $851B
	bne loc_00_8521             ; $851D
	ldx #$00                    ; $851F
loc_00_8521:
	cpx $8F                     ; $8521
	bne loc_00_84FA             ; $8523
	rts                         ; $8525

sub_00_8526:
	lda $0500,x                 ; $8526  ; (not seen executing)
	asl a                       ; $8529  ; (not seen executing)
	tay                         ; $852A  ; (not seen executing)
	lda dat_00_8538,y           ; $852B  ; (not seen executing)
	sta $25                     ; $852E  ; (not seen executing)
	lda dat_00_8539,y           ; $8530  ; (not seen executing)
	sta $26                     ; $8533  ; (not seen executing)
	jmp ($0025)                 ; $8535  ; (not seen executing)
dat_00_8538:
	.byte $48                                                     ; $8538 unread
dat_00_8539:
	.byte $85, $5B, $85, $C8, $85, $2A, $86, $5B, $85, $5B, $85, $5B, $85, $1B, $87, $B5; $8539 unread
	.byte $A0, $09, $2C, $95, $A0, $FE, $10, $05, $BD, $10, $05, $C9, $04, $D0, $02, $95; $8549 unread
	.byte $A0, $60, $BD, $30, $05, $85, $25, $BD, $70, $05, $85, $26, $20, $70, $85, $60; $8559 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $A5, $3A, $F0, $36, $A5, $25, $18, $65, $62; $8569 unread
	.byte $A8, $A9, $00, $65, $DF, $4A, $B0, $2A, $98, $4A, $4A, $4A, $85, $25, $A5, $26; $8579 unread
	.byte $A0, $08, $84, $26, $18, $65, $60, $B0, $04, $C9, $F0, $90, $08, $E9, $F0, $C9; $8589 unread
	.byte $F0, $90, $02, $E9, $F0, $29, $F8, $0A, $26, $26, $0A, $26, $26, $05, $25, $85; $8599 unread
	.byte $25, $60, $A9, $00, $85, $26, $60, $E0, $20, $C8, $C0, $20, $D0, $02, $A0, $00; $85A9 unread
	.byte $60, $DE, $A0, $05, $10, $05, $A9, $F8, $9D, $90, $05, $60, $FA, $06, $00, $20; $85B9 unread
	.byte $5B, $85, $BD, $A0, $05, $10, $EA, $BC, $10, $05, $C0, $02, $B0, $3D, $A9, $00; $85C9 unread
	.byte $85, $D1, $A0, $1F, $B9, $B0, $00, $10, $2F, $B9, $30, $07, $30, $2A, $F0, $28; $85D9 unread
	.byte $BD, $70, $05, $38, $F9, $B0, $06, $30, $1F, $85, $D0, $BD, $10, $05, $D0, $09; $85E9 unread
	.byte $BD, $30, $05, $38, $F9, $30, $06, $D0, $07, $B9, $30, $06, $38, $FD, $30, $05; $85F9 unread
	.byte $90, $06, $E5, $D0, $C9, $F8, $B0, $04, $88, $10, $C9, $60, $BC, $10, $05, $B9; $8609 unread
	.byte $C5, $85, $9D, $50, $05, $FE, $10, $05, $FE, $10, $05, $A9, $FA, $9D, $90, $05; $8619 unread
	.byte $60, $20, $5B, $85, $BC, $A0, $05, $30, $05, $B9, $B0, $00, $30, $20, $A4, $97; $8629 unread
	.byte $B9, $B0, $00, $10, $07, $B9, $30, $07, $30, $02, $D0, $08, $20, $B2, $85, $C4; $8639 unread
	.byte $97, $D0, $ED, $60, $98, $9D, $A0, $05, $20, $B2, $85, $84, $97, $A8, $BD, $30; $8649 unread
	.byte $05, $85, $2D, $BD, $70, $05, $85, $2E, $BD, $B0, $05, $85, $2F, $20, $92, $86; $8659 unread
	.byte $85, $D0, $A4, $94, $B9, $8F, $86, $F0, $0B, $A8, $A5, $D0, $18, $65, $D0, $88; $8669 unread
	.byte $D0, $FA, $85, $D0, $BD, $B0, $05, $18, $65, $D0, $9D, $B0, $05, $8A, $A8, $BD; $8679 unread
	.byte $B0, $05, $4C, $AD, $D3, $60, $00, $01, $04, $86, $34, $A5, $2F, $20, $DC, $86; $8689 unread
	.byte $A5, $29, $85, $2B, $A5, $2A, $85, $2C, $A5, $2F, $38, $E9, $02, $20, $DC, $86; $8699 unread
	.byte $A5, $2A, $C5, $2C, $D0, $06, $A5, $29, $C5, $2B, $F0, $18, $90, $20, $A5, $2F; $86A9 unread
	.byte $18, $69, $02, $20, $DC, $86, $A5, $2A, $C5, $2C, $D0, $06, $A5, $29, $C5, $2B; $86B9 unread
	.byte $F0, $02, $90, $05, $A6, $34, $A9, $00, $60, $A6, $34, $A9, $01, $60, $A6, $34; $86C9 unread
	.byte $A9, $FF, $60, $20, $BF, $D2, $A5, $2D, $18, $65, $26, $38, $F9, $30, $06, $B0; $86D9 unread
	.byte $05, $49, $FF, $18, $69, $01, $20, $46, $94, $A5, $25, $85, $29, $A5, $26, $85; $86E9 unread
	.byte $2A, $A5, $2E, $18, $65, $28, $38, $F9, $B0, $06, $B0, $05, $49, $FF, $18, $69; $86F9 unread
	.byte $01, $20, $46, $94, $18, $A5, $29, $65, $25, $85, $29, $A5, $2A, $65, $26, $85; $8709 unread
	.byte $2A, $60, $FE, $A0, $05, $BD, $A0, $05, $C9, $08, $F0, $05, $4A, $9D, $10, $05; $8719 unread
	.byte $60, $56, $A0, $60                                      ; $8729 unread
loc_00_872D:
	rts                         ; $872D  ; (not seen executing)

sub_00_872E:
	txa                         ; $872E  ; (not seen executing)
	eor $39                     ; $872F  ; (not seen executing)
	lsr a                       ; $8731  ; (not seen executing)
	bcc loc_00_872D             ; $8732  ; (not seen executing)
	lda $0570,x                 ; $8734  ; (not seen executing)
	sta $53                     ; $8737  ; (not seen executing)
	lda $0530,x                 ; $8739  ; (not seen executing)
	sta $51                     ; $873C  ; (not seen executing)
	lda $0500,x                 ; $873E  ; (not seen executing)
	asl a                       ; $8741  ; (not seen executing)
	tay                         ; $8742  ; (not seen executing)
	lda dat_01_94BF,y           ; $8743  ; (not seen executing)
	sta $25                     ; $8746  ; (not seen executing)
	lda dat_01_94C0,y           ; $8748  ; (not seen executing)
	sta $26                     ; $874B  ; (not seen executing)
	lda $0510,x                 ; $874D  ; (not seen executing)
	asl a                       ; $8750  ; (not seen executing)
	tay                         ; $8751  ; (not seen executing)
	lda $A0,x                   ; $8752  ; (not seen executing)
	jmp loc_00_8A2B             ; $8754  ; (not seen executing)
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8757 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8767 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8777 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8787 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8797 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $87A7 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $87B7 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $87C7 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $87D7 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $87E7 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00             ; $87F7 unread

sub_00_8800:
	lda $A0,x                   ; $8800  ; (not seen executing)
	asl a                       ; $8802  ; (not seen executing)
	asl a                       ; $8803  ; (not seen executing)
	bmi loc_00_8849             ; $8804  ; (not seen executing)
	asl a                       ; $8806  ; (not seen executing)
	bmi loc_00_882F             ; $8807  ; (not seen executing)
	lda $0520,x                 ; $8809  ; (not seen executing)
	adc $0540,x                 ; $880C  ; (not seen executing)
	sta $0520,x                 ; $880F  ; (not seen executing)
	lda $0530,x                 ; $8812  ; (not seen executing)
	adc $0550,x                 ; $8815  ; (not seen executing)
	sta $0530,x                 ; $8818  ; (not seen executing)
	clc                         ; $881B  ; (not seen executing)
	adc #$07                    ; $881C  ; (not seen executing)
	cmp #$0E                    ; $881E  ; (not seen executing)
	bcc loc_00_8850             ; $8820  ; (not seen executing)
	lda $0560,x                 ; $8822  ; (not seen executing)
	clc                         ; $8825  ; (not seen executing)
	adc $0580,x                 ; $8826  ; (not seen executing)
	sta $0560,x                 ; $8829  ; (not seen executing)
	jmp loc_00_8840             ; $882C  ; (not seen executing)
loc_00_882F:
	lda $0530,x                 ; $882F  ; (not seen executing)
	adc $0550,x                 ; $8832  ; (not seen executing)
	sta $0530,x                 ; $8835  ; (not seen executing)
	clc                         ; $8838  ; (not seen executing)
	adc #$07                    ; $8839  ; (not seen executing)
	cmp #$0E                    ; $883B  ; (not seen executing)
	bcc loc_00_8850             ; $883D  ; (not seen executing)
	clc                         ; $883F  ; (not seen executing)
loc_00_8840:
	lda $0570,x                 ; $8840  ; (not seen executing)
	adc $0590,x                 ; $8843  ; (not seen executing)
	sta $0570,x                 ; $8846  ; (not seen executing)
loc_00_8849:
	lda $0570,x                 ; $8849  ; (not seen executing)
	cmp #$E0                    ; $884C  ; (not seen executing)
	bcc loc_00_8852             ; $884E  ; (not seen executing)
loc_00_8850:
	lsr $A0,x                   ; $8850  ; (not seen executing)
loc_00_8852:
	rts                         ; $8852  ; (not seen executing)
	ldx #$00                    ; $8853
	lda $32                     ; $8855
	bne loc_00_886F             ; $8857
loc_00_8859:
	lda $B0,x                   ; $8859
	bpl loc_00_886A             ; $885B
	txa                         ; $885D
	pha                         ; $885E
	jsr sub_00_8894             ; $885F
	pla                         ; $8862
	tax                         ; $8863
	pha                         ; $8864
	jsr sub_00_88C9             ; $8865
	pla                         ; $8868
	tax                         ; $8869
loc_00_886A:
	inx                         ; $886A
	cpx #$20                    ; $886B
	bne loc_00_8859             ; $886D
loc_00_886F:
	lda $91                     ; $886F
	clc                         ; $8871
	adc #$04                    ; $8872
	cmp #$20                    ; $8874
	bcc loc_00_887A             ; $8876
	sbc #$20                    ; $8878
loc_00_887A:
	sta $91                     ; $887A
	tax                         ; $887C
loc_00_887D:
	lda $B0,x                   ; $887D
	bpl loc_00_8888             ; $887F
	txa                         ; $8881
	pha                         ; $8882
	jsr sub_00_88A6             ; $8883
	pla                         ; $8886
	tax                         ; $8887
loc_00_8888:
	inx                         ; $8888
	cpx #$20                    ; $8889
	bne loc_00_888F             ; $888B
	ldx #$00                    ; $888D
loc_00_888F:
	cpx $91                     ; $888F
	bne loc_00_887D             ; $8891
	rts                         ; $8893

sub_00_8894:
	lda $05D0,x                 ; $8894
	asl a                       ; $8897
	tay                         ; $8898
	lda dat_00_8AA0,y           ; $8899
	sta $25                     ; $889C
	lda dat_00_8AA1,y           ; $889E
	sta $26                     ; $88A1
	jmp ($0025)                 ; $88A3

sub_00_88A6:
	lda $06B0,x                 ; $88A6
	sta $53                     ; $88A9
	lda $0630,x                 ; $88AB
	sta $51                     ; $88AE
	lda $05D0,x                 ; $88B0
	asl a                       ; $88B3
	tay                         ; $88B4
	lda dat_01_95EB,y           ; $88B5
	sta $25                     ; $88B8
	lda dat_01_95EC,y           ; $88BA
	sta $26                     ; $88BD
	lda $05F0,x                 ; $88BF
	asl a                       ; $88C2
	tay                         ; $88C3
	lda $B0,x                   ; $88C4
	jmp loc_00_8A2B             ; $88C6

sub_00_88C9:
	lda $B0,x                   ; $88C9
	asl a                       ; $88CB
	asl a                       ; $88CC
	bpl loc_00_88D2             ; $88CD
	jmp loc_00_8915             ; $88CF  ; (not seen executing)
loc_00_88D2:
	asl a                       ; $88D2
	bmi loc_00_88FB             ; $88D3
	lda $0610,x                 ; $88D5
	adc $0650,x                 ; $88D8
	sta $0610,x                 ; $88DB
	lda $0630,x                 ; $88DE
	adc $0670,x                 ; $88E1
	sta $0630,x                 ; $88E4
	clc                         ; $88E7
	adc #$07                    ; $88E8
	cmp #$0E                    ; $88EA
	bcc loc_00_891C             ; $88EC
	lda $0690,x                 ; $88EE
	clc                         ; $88F1
	adc $06D0,x                 ; $88F2
	sta $0690,x                 ; $88F5
	jmp loc_00_890C             ; $88F8
loc_00_88FB:
	lda $0630,x                 ; $88FB  ; (not seen executing)
	adc $0670,x                 ; $88FE  ; (not seen executing)
	sta $0630,x                 ; $8901  ; (not seen executing)
	clc                         ; $8904  ; (not seen executing)
	adc #$07                    ; $8905  ; (not seen executing)
	cmp #$0E                    ; $8907  ; (not seen executing)
	bcc loc_00_891C             ; $8909  ; (not seen executing)
	clc                         ; $890B  ; (not seen executing)
loc_00_890C:
	lda $06B0,x                 ; $890C
	adc $06F0,x                 ; $890F
	sta $06B0,x                 ; $8912
loc_00_8915:
	lda $06B0,x                 ; $8915
	cmp #$D8                    ; $8918
	bcc loc_00_891E             ; $891A
loc_00_891C:
	lsr $B0,x                   ; $891C  ; (not seen executing)
loc_00_891E:
	rts                         ; $891E
	lda $92                     ; $891F
	clc                         ; $8921
	adc #$04                    ; $8922
	cmp #$20                    ; $8924
	bcc loc_00_892A             ; $8926
	sbc #$20                    ; $8928
loc_00_892A:
	sta $92                     ; $892A
	tax                         ; $892C
loc_00_892D:
	lda $32                     ; $892D
	bne loc_00_8943             ; $892F
	lda $07D0,x                 ; $8931
	bpl loc_00_894F             ; $8934
	txa                         ; $8936  ; (not seen executing)
	pha                         ; $8937  ; (not seen executing)
	jsr sub_00_895B             ; $8938  ; (not seen executing)
	pla                         ; $893B  ; (not seen executing)
	tax                         ; $893C  ; (not seen executing)
	pha                         ; $893D  ; (not seen executing)
	jsr sub_00_89C4             ; $893E  ; (not seen executing)
	pla                         ; $8941  ; (not seen executing)
	tax                         ; $8942  ; (not seen executing)
loc_00_8943:
	lda $07D0,x                 ; $8943  ; (not seen executing)
	bpl loc_00_894F             ; $8946  ; (not seen executing)
	txa                         ; $8948  ; (not seen executing)
	pha                         ; $8949  ; (not seen executing)
	jsr sub_00_898D             ; $894A  ; (not seen executing)
	pla                         ; $894D  ; (not seen executing)
	tax                         ; $894E  ; (not seen executing)
loc_00_894F:
	inx                         ; $894F
	cpx #$20                    ; $8950
	bne loc_00_8956             ; $8952
	ldx #$00                    ; $8954
loc_00_8956:
	cpx $92                     ; $8956
	bne loc_00_892D             ; $8958
	rts                         ; $895A

sub_00_895B:
	lda $07F0,x                 ; $895B  ; (not seen executing)
	asl a                       ; $895E  ; (not seen executing)
	tay                         ; $895F  ; (not seen executing)
	lda dat_00_896D,y           ; $8960  ; (not seen executing)
	sta $25                     ; $8963  ; (not seen executing)
	lda dat_00_896E,y           ; $8965  ; (not seen executing)
	sta $26                     ; $8968  ; (not seen executing)
	jmp ($0025)                 ; $896A  ; (not seen executing)
dat_00_896D:
	.byte $7F                                                     ; $896D unread
dat_00_896E:
	.byte $89, $B1, $89, $B1, $89, $B1, $89, $B1, $89, $B1, $89, $B1, $89, $B1, $89, $B2; $896E unread
	.byte $89, $FE, $30, $09, $BD, $30, $09, $4A, $4A, $29, $03, $9D, $10, $08, $60; $897E unread

sub_00_898D:
	lda $0850,x                 ; $898D  ; (not seen executing)
	sta $53                     ; $8990  ; (not seen executing)
	lda $08D0,x                 ; $8992  ; (not seen executing)
	sta $51                     ; $8995  ; (not seen executing)
	lda $07F0,x                 ; $8997  ; (not seen executing)
	asl a                       ; $899A  ; (not seen executing)
	tay                         ; $899B  ; (not seen executing)
	lda dat_01_9CE6,y           ; $899C  ; (not seen executing)
	sta $25                     ; $899F  ; (not seen executing)
	lda dat_01_9CE7,y           ; $89A1  ; (not seen executing)
	sta $26                     ; $89A4  ; (not seen executing)
	lda $0810,x                 ; $89A6  ; (not seen executing)
	asl a                       ; $89A9  ; (not seen executing)
	tay                         ; $89AA  ; (not seen executing)
	lda $07D0,x                 ; $89AB  ; (not seen executing)
	jmp loc_00_8A2B             ; $89AE  ; (not seen executing)
	.byte $60, $CE, $30, $09, $D0, $0C, $4E, $D0, $07, $A9, $00, $8D, $A4, $09, $A9, $01; $89B1 unread
	.byte $85, $31, $60                                           ; $89C1 unread

sub_00_89C4:
	lda $07D0,x                 ; $89C4  ; (not seen executing)
	asl a                       ; $89C7  ; (not seen executing)
	asl a                       ; $89C8  ; (not seen executing)
	bpl loc_00_89CE             ; $89C9  ; (not seen executing)
	jmp loc_00_8A11             ; $89CB  ; (not seen executing)
loc_00_89CE:
	asl a                       ; $89CE  ; (not seen executing)
	bmi loc_00_89F7             ; $89CF  ; (not seen executing)
	lda $08B0,x                 ; $89D1  ; (not seen executing)
	adc $08F0,x                 ; $89D4  ; (not seen executing)
	sta $08B0,x                 ; $89D7  ; (not seen executing)
	lda $08D0,x                 ; $89DA  ; (not seen executing)
	adc $0910,x                 ; $89DD  ; (not seen executing)
	sta $08D0,x                 ; $89E0  ; (not seen executing)
	clc                         ; $89E3  ; (not seen executing)
	adc #$07                    ; $89E4  ; (not seen executing)
	cmp #$0E                    ; $89E6  ; (not seen executing)
	bcc loc_00_8A18             ; $89E8  ; (not seen executing)
	lda $0830,x                 ; $89EA  ; (not seen executing)
	clc                         ; $89ED  ; (not seen executing)
	adc $0870,x                 ; $89EE  ; (not seen executing)
	sta $0830,x                 ; $89F1  ; (not seen executing)
	jmp loc_00_8A08             ; $89F4  ; (not seen executing)
loc_00_89F7:
	lda $08D0,x                 ; $89F7  ; (not seen executing)
	adc $0910,x                 ; $89FA  ; (not seen executing)
	sta $08D0,x                 ; $89FD  ; (not seen executing)
	clc                         ; $8A00  ; (not seen executing)
	adc #$08                    ; $8A01  ; (not seen executing)
	cmp #$10                    ; $8A03  ; (not seen executing)
	bcc loc_00_8A18             ; $8A05  ; (not seen executing)
	clc                         ; $8A07  ; (not seen executing)
loc_00_8A08:
	lda $0850,x                 ; $8A08  ; (not seen executing)
	adc $0890,x                 ; $8A0B  ; (not seen executing)
	sta $0850,x                 ; $8A0E  ; (not seen executing)
loc_00_8A11:
	lda $0850,x                 ; $8A11  ; (not seen executing)
	cmp #$D0                    ; $8A14  ; (not seen executing)
	bcc loc_00_8A1B             ; $8A16  ; (not seen executing)
loc_00_8A18:
	lsr $07D0,x                 ; $8A18  ; (not seen executing)
loc_00_8A1B:
	rts                         ; $8A1B  ; (not seen executing)
	.byte $18, $7D, $90, $07, $9D, $90, $07, $29, $03, $D0, $03, $4C, $89, $DC, $60; $8A1C unread
loc_00_8A2B:
	and #$0F                    ; $8A2B
	tax                         ; $8A2D
	lda dat_00_8A44,x           ; $8A2E
	sta $35                     ; $8A31
	lda dat_00_8A54,x           ; $8A33
	sta $36                     ; $8A36
	lda ($25),y                 ; $8A38
	sta $16                     ; $8A3A
	iny                         ; $8A3C
	lda ($25),y                 ; $8A3D
	sta $17                     ; $8A3F
	jmp loc_F7D0                ; $8A41
dat_00_8A44:
	.byte $00                                                     ; $8A44 read
	.byte $00, $00, $00, $40, $40, $40, $40, $80, $80             ; $8A45 unread
	.byte $80                                                     ; $8A4E read
	.byte $80, $C0, $C0, $C0, $C0                                 ; $8A4F unread
dat_00_8A54:
	.byte $00                                                     ; $8A54 read
	.byte $01, $02, $03, $00, $01, $02, $03, $00, $01             ; $8A55 unread
	.byte $02                                                     ; $8A5E read
	.byte $03, $00, $01, $02, $03, $18, $7D, $50, $06, $9D, $50, $06, $90, $03, $FE, $70; $8A5F unread
	.byte $06, $60, $85, $D0, $BD, $50, $06, $38, $E5, $D0, $9D, $50, $06, $B0, $03, $DE; $8A6F unread
	.byte $70, $06, $60, $18, $7D, $D0, $06, $9D, $D0, $06, $90, $03, $FE, $F0, $06, $60; $8A7F unread
	.byte $85, $33, $BD, $D0, $06, $38, $E5, $33, $9D, $D0, $06, $B0, $03, $DE, $F0, $06; $8A8F unread
	.byte $60                                                     ; $8A9F unread
dat_00_8AA0:
	.byte $F4                                                     ; $8AA0 unread
dat_00_8AA1:
	.byte $8A, $77, $8B, $9F, $8B, $AA, $8B, $76, $8D, $A9, $8D, $B6, $8D, $EF, $8D, $F4; $8AA1 unread
	.byte $8A, $F4, $8A, $F4, $8A, $F7, $8D, $7E, $8E, $C5, $8E, $C0, $8F, $E7, $90, $2B; $8AB1 unread
	.byte $92, $F4, $8A, $F4, $8A, $F4, $8A, $F4, $8A, $F4, $8A, $F4, $8A, $F4, $8A, $F4; $8AC1 unread
	.byte $8A, $F4, $8A, $F4, $8A, $F4, $8A, $F4, $8A, $F4, $8A, $F4, $8A, $F4, $8A, $B4; $8AD1 unread
	.byte $8C, $03, $8D, $DC, $C6, $DC, $C6, $DC, $C6, $41, $8D, $66, $8D, $50, $8D; $8AE1 unread
	.byte $6F, $9E                                                ; $8AF0 read
	.byte $EB, $9E, $A9, $33, $20, $49, $8B, $BC, $B0, $07, $F0, $18, $88, $F0, $25, $BD; $8AF2 unread
	.byte $B0, $06, $38, $FD, $90, $07, $D0, $07, $9D, $70, $06, $DE, $B0, $07, $60, $A9; $8B02 unread
	.byte $40, $4C, $82, $8A, $FE, $B0, $07, $BD, $30, $06, $30, $04, $DE, $70, $07, $60; $8B12 unread
	.byte $FE, $70, $07, $60, $BD, $B0, $06, $C9, $40, $F0, $04, $C9, $A0, $D0, $17, $9D; $8B22 unread
	.byte $90, $07, $FE, $B0, $07, $A9, $FC, $9D, $F0, $06, $A9, $00, $38, $FD, $70, $07; $8B32 unread
	.byte $9D, $70, $07, $9D, $70, $06, $60                       ; $8B42 unread

sub_00_8B49:
	pha                         ; $8B49
	lsr a                       ; $8B4A
	lsr a                       ; $8B4B
	lsr a                       ; $8B4C
	lsr a                       ; $8B4D
	sta $D0                     ; $8B4E
	pla                         ; $8B50
	and #$0F                    ; $8B51
	sec                         ; $8B53
	sbc $0710,x                 ; $8B54
	bne loc_00_8B73             ; $8B57
	sta $0710,x                 ; $8B59
	lda $D0                     ; $8B5C
	sec                         ; $8B5E
	sbc $05F0,x                 ; $8B5F
	bne loc_00_8B6A             ; $8B62
	sta $05F0,x                 ; $8B64
	lda #$01                    ; $8B67
	rts                         ; $8B69
loc_00_8B6A:
	inc $05F0,x                 ; $8B6A
	lda $05F0,x                 ; $8B6D
	cmp $D0                     ; $8B70
	rts                         ; $8B72
loc_00_8B73:
	inc $0710,x                 ; $8B73
	rts                         ; $8B76
	.byte $A9, $34, $20, $49, $8B, $BD, $70, $06, $D0, $1D, $BD, $B0, $06, $C9, $A0, $90; $8B77 unread
	.byte $16, $A9, $00, $38, $FD, $F0, $06, $9D, $F0, $06, $BC, $30, $06, $10, $05, $49; $8B87 unread
	.byte $FF, $18, $69, $01, $9D, $70, $06, $60, $A9, $34, $20, $49, $8B, $BD, $70, $06; $8B97 unread
	.byte $D0, $00, $60, $BD, $70, $06, $F0, $1F, $A9, $71, $20, $49, $8B, $FE, $70, $07; $8BA7 unread
	.byte $BD, $70, $07, $29, $1F, $D0, $03, $20, $DB, $8B, $A9, $20, $BC, $70, $06, $30; $8BB7 unread
	.byte $03, $4C, $64, $8A, $4C, $71, $8A, $BD, $30, $06, $30, $04, $FE, $70, $06, $60; $8BC7 unread
	.byte $DE, $70, $06, $60, $A9, $03, $20, $B7, $DC, $30, $F8, $A9, $00, $20, $62, $8C; $8BD7 unread
	.byte $F0, $F1, $A5, $25, $85, $29, $A5, $26, $85, $2A, $A5, $27, $85, $2B, $A5, $28; $8BE7 unread
	.byte $85, $2C, $20, $51, $8C, $20, $51, $8C, $AC, $71, $09, $20, $D1, $DC, $20, $E6; $8BF7 unread
	.byte $DC, $AC, $72, $09, $A5, $25, $18, $65, $2B, $99, $F0, $08, $A5, $26, $65, $2C; $8C07 unread
	.byte $99, $10, $09, $A5, $27, $38, $E5, $29, $99, $70, $08, $A5, $28, $E5, $2A, $99; $8C17 unread
	.byte $90, $08, $20, $E6, $DC, $AC, $73, $09, $A5, $25, $38, $E5, $2B, $99, $F0, $08; $8C27 unread
	.byte $A5, $26, $E5, $2C, $99, $10, $09, $A5, $27, $18, $65, $29, $99, $70, $08, $A5; $8C37 unread
	.byte $28, $65, $2A, $99, $90, $08, $20, $E6, $DC, $60, $A5, $2A, $C9, $80, $66, $2A; $8C47 unread
	.byte $66, $29, $A5, $2C, $C9, $80, $66, $2C, $66, $2B, $60, $85, $D0, $AD, $84, $09; $8C57 unread
	.byte $38, $FD, $B0, $06, $85, $27, $A9, $00, $E9, $00, $85, $28, $AD, $82, $09, $38; $8C67 unread
	.byte $FD, $30, $06, $85, $25, $A9, $00, $E9, $00, $85, $26, $05, $25, $05, $27, $05; $8C77 unread
	.byte $28, $D0, $01, $60, $06, $25, $26, $26, $06, $27, $26, $28, $A5, $26, $38, $E9; $8C87 unread
	.byte $01, $C9, $FE, $90, $09, $A5, $28, $38, $E9, $01, $C9, $FE, $B0, $E6, $06, $25; $8C97 unread
	.byte $26, $26, $06, $27, $26, $28, $C6, $D0, $10, $F4, $A9, $01, $60, $A9, $41, $20; $8CA7 unread
	.byte $49, $8B, $D0, $05, $56, $B0, $4C, $77, $DC, $60, $00, $00, $00, $00, $00, $00; $8CB7 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8CC7 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8CD7 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8CE7 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $56, $B0, $60, $DE, $10, $07, $F0; $8CF7 unread
	.byte $F8, $BD, $90, $07, $18, $7D, $70, $07, $9D, $90, $07, $A0, $0C, $20, $92, $D3; $8D07 unread
	.byte $20, $9A, $DA, $30, $E4, $B5, $B0, $09, $20, $99, $B0, $00, $BD, $B0, $07, $99; $8D17 unread
	.byte $D0, $05, $A9, $00, $99, $F0, $05, $99, $10, $07, $99, $30, $07, $BD, $30, $06; $8D27 unread
	.byte $99, $30, $06, $BD, $B0, $06, $99, $B0, $06, $60, $BD, $B0, $06, $C9, $D0, $90; $8D37 unread
	.byte $1E, $A9, $00, $8D, $90, $09, $95, $B0, $60, $A5, $39, $29, $3F, $D0, $05, $A9; $8D47 unread
	.byte $41, $20, $49, $8B, $4C, $66, $8D, $40, $40, $30, $30, $30, $30, $40, $40, $BD; $8D57 unread
	.byte $30, $06, $DD, $70, $07, $A9, $10, $B0, $03, $4C, $64, $8A, $4C, $71, $8A, $BD; $8D67 unread
	.byte $B0, $07, $D0, $12, $FE, $B0, $07, $BD, $30, $06, $30, $05, $A9, $00, $4C, $88; $8D77 unread
	.byte $8D, $A9, $01, $9D, $F0, $05, $BD, $30, $06, $C9, $80, $B0, $0A, $A9, $20, $20; $8D87 unread
	.byte $64, $8A, $A9, $00, $4C, $A5, $8D, $A9, $20, $20, $71, $8A, $A9, $01, $9D, $F0; $8D97 unread
	.byte $05, $60, $BD, $B0, $06, $C9, $30, $90, $05, $A9, $20, $20, $82, $8A, $60, $FE; $8DA7 unread
	.byte $70, $07, $BD, $70, $07, $29, $07, $D0, $2A, $BD, $70, $06, $C9, $80, $7E, $70; $8DB7 unread
	.byte $06, $7E, $50, $06, $BD, $F0, $06, $C9, $80, $7E, $F0, $06, $7E, $D0, $06, $DE; $8DC7 unread
	.byte $90, $07, $D0, $0F, $A9, $01, $20, $62, $8C, $F0, $08, $20, $4F, $9E, $A9, $08; $8DD7 unread
	.byte $9D, $90, $07, $A9, $33, $4C, $49, $8B, $DE, $70, $07, $D0, $02, $56, $B0, $60; $8DE7 unread
	.byte $BC, $B0, $07, $F0, $07, $88, $F0, $15, $20, $55, $8E, $60, $BD, $B0, $06, $CD; $8DF7 unread
	.byte $84, $09, $90, $08, $A9, $00, $9D, $F0, $06, $FE, $B0, $07, $60, $FE, $70, $07; $8E07 unread
	.byte $BD, $70, $07, $C9, $80, $90, $09, $A9, $00, $9D, $70, $07, $FE, $B0, $07, $60; $8E17 unread
	.byte $20, $66, $8E, $A5, $39, $29, $0F, $D0, $24, $A0, $02, $BD, $90, $07, $20, $D6; $8E27 unread
	.byte $D2, $20, $A8, $DC, $30, $17, $20, $E6, $DC, $A5, $25, $99, $F0, $08, $A5, $26; $8E37 unread
	.byte $99, $10, $09, $A5, $27, $99, $70, $08, $A5, $28, $99, $90, $08, $60, $BD, $30; $8E47 unread
	.byte $06, $30, $06, $A9, $FE, $9D, $70, $06, $60, $A9, $02, $9D, $70, $06, $60, $A5; $8E57 unread
	.byte $39, $29, $07, $D0, $11, $A9, $10, $20, $73, $93, $BD, $90, $07, $29, $7F, $4A; $8E67 unread
	.byte $4A, $4A, $4A, $9D, $F0, $05, $60, $BD, $B0, $07, $0A, $A8, $B9, $90, $8E, $85; $8E77 unread
	.byte $25, $B9, $91, $8E, $85, $26, $6C, $25, $00, $98, $8E, $A8, $8E, $B7, $8E, $BF; $8E87 unread
	.byte $8E, $BD, $B0, $06, $C9, $80, $90, $1F, $A9, $00, $9D, $F0, $06, $FE, $B0, $07; $8E97 unread
	.byte $60, $FE, $70, $07, $30, $F7, $BD, $70, $07, $29, $0F, $D0, $0A, $4C, $89, $DC; $8EA7 unread
	.byte $A9, $34, $20, $49, $8B, $F0, $E6, $60, $A9, $FD, $9D, $F0, $06, $60, $BD, $F0; $8EB7 unread
	.byte $05, $C9, $04, $F0, $04, $20, $EA, $8E, $60, $BD, $B0, $07, $0A, $A8, $B9, $E2; $8EC7 unread
	.byte $8E, $85, $27, $B9, $E3, $8E, $85, $28, $6C, $27, $00, $37, $8F, $53, $8F, $6F; $8ED7 unread
	.byte $8F, $BA, $8F, $20, $0A, $8F, $A5, $39, $29, $0F, $F0, $01, $60, $BD, $70, $07; $8EE7 unread
	.byte $49, $01, $9D, $70, $07, $A8, $B9, $08, $8F, $18, $7D, $F0, $05, $9D, $F0, $05; $8EF7 unread
	.byte $60, $FF, $01, $BD, $F0, $05, $C9, $02, $B0, $13, $AD, $4F, $06, $38, $E9, $18; $8F07 unread
	.byte $9D, $30, $06, $AD, $CF, $06, $18, $69, $18, $9D, $B0, $06, $60, $AD, $4F, $06; $8F17 unread
	.byte $18, $69, $18, $9D, $30, $06, $AD, $CF, $06, $18, $69, $18, $9D, $B0, $06, $60; $8F27 unread
	.byte $20, $E5, $9F, $BD, $B0, $06, $C9, $A0, $90, $0C, $FE, $B0, $07, $A9, $00, $9D; $8F37 unread
	.byte $D0, $06, $9D, $F0, $06, $60, $A9, $20, $20, $82, $8A, $60, $BD, $B0, $06, $C9; $8F47 unread
	.byte $30, $B0, $0F, $20, $EC, $9F, $FE, $B0, $07, $A9, $00, $9D, $D0, $06, $9D, $F0; $8F57 unread
	.byte $06, $60, $A9, $10, $20, $8F, $8A, $60, $FE, $10, $07, $BD, $10, $07, $C9, $F0; $8F67 unread
	.byte $D0, $03, $4C, $5A, $8F, $20, $8D, $8F, $20, $83, $8F, $60, $A5, $39, $29, $1F; $8F77 unread
	.byte $F0, $01, $60, $4C, $1C, $91, $BD, $70, $07, $F0, $14, $BD, $30, $06, $C9, $E0; $8F87 unread
	.byte $F0, $07, $18, $69, $01, $9D, $30, $06, $60, $A9, $00, $9D, $70, $07, $60, $BD; $8F97 unread
	.byte $30, $06, $C9, $20, $F0, $07, $38, $E9, $01, $9D, $30, $06, $60, $A9, $01, $9D; $8FA7 unread
	.byte $70, $07, $60, $A9, $00, $9D, $B0, $07, $60, $BD, $B0, $07, $0A, $A8, $B9, $D2; $8FB7 unread
	.byte $8F, $85, $27, $B9, $D3, $8F, $85, $28, $6C, $27, $00, $D6, $8F, $F5, $8F, $BD; $8FC7 unread
	.byte $B0, $06, $C9, $50, $90, $12, $FE, $B0, $07, $A9, $00, $9D, $D0, $06, $9D, $F0; $8FD7 unread
	.byte $06, $BD, $90, $07, $9D, $10, $07, $60, $A9, $20, $20, $82, $8A, $60, $20, $31; $8FE7 unread
	.byte $90, $BD, $70, $07, $F0, $06, $FE, $90, $07             ; $8FF7 unread

; ROM chunk $01  file offset $01010-$0200F  mapped at $9000-$9FFF
; switchable 4K bank (paged into $8000-$9FFF through $4040/$4041)
; coverage: 96 code bytes (51 seen executing), 67 data bytes read, 0 gfx, 3933 never touched

	.byte $4C, $06, $90, $DE, $90, $07, $BD, $90, $07, $0A, $DD, $10, $07, $D0, $1C, $BD; $9000 unread
	.byte $70, $07, $49, $01, $9D, $70, $07, $F0, $09, $A9, $00, $9D, $90, $07, $9D, $10; $9010 unread
	.byte $07, $60, $A9, $00, $9D, $90, $07, $9D, $10, $07, $60, $A0, $02, $20, $92, $D3; $9020 unread
	.byte $60, $A5, $39, $29, $3F, $F0, $01, $60, $A9, $06, $20, $B7, $DC, $10, $01, $60; $9030 unread
	.byte $A9, $00, $20, $AD, $90, $A0, $03, $A9, $00, $20, $D6, $D2, $AC, $71, $09, $20; $9040 unread
	.byte $D6, $90, $A9, $01, $20, $AD, $90, $A0, $03, $A9, $14, $20, $D6, $D2, $AC, $72; $9050 unread
	.byte $09, $20, $D6, $90, $A9, $02, $20, $AD, $90, $A0, $03, $A9, $2B, $20, $D6, $D2; $9060 unread
	.byte $AC, $73, $09, $20, $D6, $90, $A9, $03, $20, $AD, $90, $A0, $03, $A9, $40, $20; $9070 unread
	.byte $D6, $D2, $AC, $74, $09, $20, $D6, $90, $A9, $04, $20, $AD, $90, $A0, $03, $A9; $9080 unread
	.byte $54, $20, $D6, $D2, $AC, $75, $09, $20, $D6, $90, $A9, $05, $20, $AD, $90, $A0; $9090 unread
	.byte $03, $A9, $68, $20, $D6, $D2, $AC, $76, $09, $20, $D6, $90, $60, $0A, $A8, $B9; $90A0 unread
	.byte $CA, $90, $85, $D0, $BD, $30, $06, $18, $65, $D0, $85, $12, $B9, $CB, $90, $85; $90B0 unread
	.byte $D0, $BD, $B0, $06, $18, $65, $D0, $85, $13, $60, $00, $20, $18, $10, $18, $E8; $90C0 unread
	.byte $00, $E8, $E8, $F0, $EC, $10, $20, $D1, $DC, $A5, $12, $99, $D0, $08, $A5, $13; $90D0 unread
	.byte $99, $50, $08, $20, $F2, $DC, $60, $BD, $B0, $07, $0A, $A8, $B9, $F9, $90, $85; $90E0 unread
	.byte $27, $B9, $FA, $90, $85, $28, $6C, $27, $00, $01, $91, $04, $91, $07, $91, $8B; $90F0 unread
	.byte $91, $4C, $37, $8F, $4C, $53, $8F, $FE, $70, $07, $BD, $70, $07, $C9, $F0, $D0; $9100 unread
	.byte $04, $FE, $B0, $07, $60, $A5, $39, $29, $1F, $F0, $01, $60, $A9, $05, $20, $B7; $9110 unread
	.byte $DC, $10, $01, $60, $A9, $08, $20, $73, $93, $A0, $02, $BD, $90, $07, $20, $D6; $9120 unread
	.byte $D2, $AC, $71, $09, $20, $D1, $DC, $20, $E6, $DC, $A0, $02, $BD, $90, $07, $18; $9130 unread
	.byte $69, $02, $20, $D6, $D2, $AC, $72, $09, $20, $D1, $DC, $20, $E6, $DC, $A0, $02; $9140 unread
	.byte $BD, $90, $07, $18, $69, $04, $20, $D6, $D2, $AC, $73, $09, $20, $D1, $DC, $20; $9150 unread
	.byte $E6, $DC, $A0, $02, $BD, $90, $07, $38, $E9, $02, $20, $D6, $D2, $AC, $74, $09; $9160 unread
	.byte $20, $D1, $DC, $20, $E6, $DC, $A0, $02, $BD, $90, $07, $38, $E9, $04, $20, $D6; $9170 unread
	.byte $D2, $AC, $75, $09, $20, $D1, $DC, $20, $E6, $DC, $60, $FE, $70, $07, $BD, $70; $9180 unread
	.byte $07, $C9, $F0, $D0, $06, $A9, $00, $9D, $B0, $07, $60, $A5, $39, $29, $03, $F0; $9190 unread
	.byte $01, $60, $A9, $03, $20, $B7, $DC, $10, $01, $60, $A9, $00, $20, $EA, $91, $AC; $91A0 unread
	.byte $71, $09, $20, $C8, $91, $A9, $01, $20, $EA, $91, $AC, $72, $09, $20, $C8, $91; $91B0 unread
	.byte $A9, $02, $20, $EA, $91, $AC, $73, $09, $20, $D9, $91, $A5, $12, $99, $D0, $08; $91C0 unread
	.byte $A5, $13, $99, $50, $08, $20, $0D, $92, $60, $A9, $00, $99, $F0, $08, $99, $10; $91D0 unread
	.byte $09, $99, $70, $08, $A9, $02, $99, $90, $08, $60, $0A, $A8, $B9, $07, $92, $85; $91E0 unread
	.byte $D0, $BD, $30, $06, $18, $65, $D0, $85, $12, $B9, $08, $92, $85, $D0, $BD, $B0; $91F0 unread
	.byte $06, $18, $65, $D0, $85, $13, $60, $E8, $10, $00, $00, $18, $10, $A9, $8F, $99; $9200 unread
	.byte $D0, $07, $A9, $03, $99, $F0, $07, $A9, $04, $99, $90, $08, $A9, $00, $99, $10; $9210 unread
	.byte $08, $99, $B0, $08, $99, $30, $08, $99, $30, $09, $60, $BD, $B0, $07, $0A, $A8; $9220 unread
	.byte $B9, $3D, $92, $85, $27, $B9, $3E, $92, $85, $28, $6C, $27, $00, $47, $92, $62; $9230 unread
	.byte $92, $7F, $92, $9A, $92, $AC, $92, $BD, $B0, $06, $C9, $80, $90, $0B, $FE, $B0; $9240 unread
	.byte $07, $A0, $01, $A9, $50, $20, $95, $D3, $60, $A9, $20, $20, $82, $8A, $20, $E3; $9250 unread
	.byte $92, $60, $BD, $B0, $06, $C9, $30, $B0, $12, $FE, $B0, $07, $A9, $00, $9D, $50; $9260 unread
	.byte $06, $9D, $70, $06, $9D, $D0, $06, $9D, $F0, $06, $60, $20, $E3, $92, $60, $BD; $9270 unread
	.byte $30, $06, $C9, $C0, $90, $0B, $FE, $B0, $07, $A0, $01, $A9, $70, $20, $95, $D3; $9280 unread
	.byte $60, $A9, $20, $20, $64, $8A, $20, $E3, $92, $60, $BD, $B0, $06, $C9, $80, $90; $9290 unread
	.byte $07, $FE, $B0, $07, $20, $6C, $92, $60, $20, $E3, $92, $60, $20, $E5, $9F, $BD; $92A0 unread
	.byte $B0, $06, $C9, $30, $B0, $0F, $20, $EC, $9F, $A9, $00, $9D, $B0, $07, $9D, $D0; $92B0 unread
	.byte $06, $9D, $F0, $06, $60, $A9, $08, $20, $8F, $8A, $20, $A8, $DC, $10, $01, $60; $92C0 unread
	.byte $A9, $00, $BD, $30, $06, $85, $12, $BD, $B0, $06, $18, $69, $20, $85, $13, $20; $92D0 unread
	.byte $C8, $91, $60, $A5, $39, $29, $3F, $F0, $01, $60, $A9, $08, $20, $B7, $DC, $10; $92E0 unread
	.byte $01, $60, $A0, $02, $A9, $00, $20, $D6, $D2, $AC, $71, $09, $20, $D1, $DC, $20; $92F0 unread
	.byte $E6, $DC, $A0, $02, $A9, $10, $20, $D6, $D2, $AC, $72, $09, $20, $D1, $DC, $20; $9300 unread
	.byte $E6, $DC, $A0, $02, $A9, $20, $20, $D6, $D2, $AC, $73, $09, $20, $D1, $DC, $20; $9310 unread
	.byte $E6, $DC, $A0, $02, $A9, $30, $20, $D6, $D2, $AC, $74, $09, $20, $D1, $DC, $20; $9320 unread
	.byte $E6, $DC, $A0, $02, $A9, $40, $20, $D6, $D2, $AC, $75, $09, $20, $D1, $DC, $20; $9330 unread
	.byte $E6, $DC, $A0, $02, $A9, $50, $20, $D6, $D2, $AC, $76, $09, $20, $D1, $DC, $20; $9340 unread
	.byte $E6, $DC, $A0, $02, $A9, $60, $20, $D6, $D2, $AC, $77, $09, $20, $D1, $DC, $20; $9350 unread
	.byte $E6, $DC, $A0, $02, $A9, $70, $20, $D6, $D2, $AC, $77, $09, $20, $D1, $DC, $20; $9360 unread
	.byte $E6, $DC, $60, $85, $34, $BD, $30, $06, $85, $2D, $BD, $B0, $06, $85, $2E, $BD; $9370 unread
	.byte $90, $07, $85, $2F, $20, $94, $93, $F0, $09, $18, $7D, $90, $07, $9D, $90, $07; $9380 unread
	.byte $18, $60, $38, $60, $8A, $48, $A5, $2F, $20, $E6, $93, $A5, $29, $85, $2B, $A5; $9390 unread
	.byte $2A, $85, $2C, $A5, $2F, $38, $E5, $34, $20, $E6, $93, $A5, $2A, $C5, $2C, $D0; $93A0 unread
	.byte $04, $A5, $29, $C5, $2B, $F0, $05, $B0, $03, $4C, $DD, $93, $A5, $2F, $18, $65; $93B0 unread
	.byte $34, $20, $E6, $93, $A5, $2A, $C5, $2C, $D0, $04, $A5, $29, $C5, $2B, $F0, $02; $93C0 unread
	.byte $90, $05, $68, $AA, $A9, $00, $60, $68, $AA, $A5, $34, $18, $60, $68, $AA, $A9; $93D0 unread
	.byte $00, $38, $E5, $34, $38, $60, $20, $BF, $D2, $A5, $2D, $18, $65, $26, $38, $ED; $93E0 unread
	.byte $82, $09, $B0, $05, $49, $FF, $18, $69, $01, $20, $46, $94, $A5, $25, $85, $29; $93F0 unread
	.byte $A5, $26, $85, $2A, $A5, $2E, $18, $65, $28, $38, $ED, $84, $09, $B0, $05, $49; $9400 unread
	.byte $FF, $18, $69, $01, $20, $46, $94, $18, $A5, $29, $65, $25, $85, $29, $A5, $2A; $9410 unread
	.byte $65, $26, $85, $2A, $60, $85, $34, $BD, $D0, $08, $85, $2D, $BD, $50, $08, $85; $9420 unread
	.byte $2E, $BD, $30, $09, $85, $2F, $20, $94, $93, $F0, $09, $18, $7D, $30, $09, $9D; $9430 unread
	.byte $30, $09, $18, $60, $38, $60, $84, $D1, $85, $D0, $85, $26, $A9, $00, $A0, $07; $9440 unread
	.byte $0A, $26, $26, $90, $07, $18, $65, $D0, $90, $02, $E6, $26, $88, $10, $F1, $46; $9450 unread
	.byte $26, $6A, $85, $25, $A4, $D1, $60, $BD, $90, $07, $18, $69, $08, $29, $7F, $4A; $9460 unread
	.byte $4A, $4A, $4A, $9D, $F0, $05, $60, $BD, $90, $07, $18, $69, $04, $29, $7F, $4A; $9470 unread
	.byte $4A, $4A, $9D, $F0, $05, $60, $BD, $90, $07, $18, $69, $04, $29, $7F, $4A, $4A; $9480 unread
	.byte $4A, $09, $10, $9D, $F0, $05, $60, $BD, $90, $07, $18, $69, $02, $29, $3F, $4A; $9490 unread
	.byte $4A, $9D, $F0, $05, $60                                 ; $94A0 unread
dat_01_94A5:
	.byte $A9                                                     ; $94A5 read
dat_01_94A6:
	.byte $94                                                     ; $94A6 read
	.byte $D7, $94, $B9, $9B, $C2, $9B, $C2, $9B, $C2, $9B, $C2, $9B; $94A7 unread
	.byte $DD, $9B                                                ; $94B3 read
	.byte $CB, $9B, $CB, $9B, $CB, $9B, $CB, $9B, $D4, $9B        ; $94B5 unread
dat_01_94BF:
	.byte $03                                                     ; $94BF unread
dat_01_94C0:
	.byte $95, $E1, $94, $F9, $94, $D7, $94, $EB, $94, $ED, $94, $DC, $C6, $CF, $94, $2B; $94C0 unread
	.byte $95, $22, $95, $10, $95, $19, $95, $0B, $95, $10, $95, $19, $95, $22, $95, $2B; $94D0 unread
	.byte $95, $73, $95, $78, $95, $6A, $95, $81, $95, $65, $95, $86, $95, $94, $95, $99; $94E0 unread
	.byte $95, $8B, $95, $9E, $95, $A7, $95, $B0, $95, $B9, $95, $B9, $95, $C7, $95, $BE; $94F0 unread
	.byte $95, $B9, $95, $D0, $95, $D9, $95, $E2, $95, $D9, $95, $F8, $00, $00, $FC, $80; $9500 unread
	.byte $F8, $02, $00, $F8, $F8, $02, $40, $00, $80, $F8, $04, $00, $F8, $F8, $04, $40; $9510 unread
	.byte $00, $80, $F8, $06, $00, $F8, $F8, $06, $40, $00, $80, $F4, $08, $00, $F4, $F4; $9520 unread
	.byte $0A, $00, $FC, $F4, $08, $40, $04, $80, $F8, $00, $00   ; $9530 unread
	.byte $FC, $80                                                ; $953B read
	.byte $F8, $02, $00, $F8, $F8, $02, $40, $00, $80, $F8, $04, $00, $F8, $F8, $04, $40; $953D unread
	.byte $00, $80, $F8, $06, $00, $F8, $F8, $06, $40, $00, $80, $F4, $08, $00, $F4, $F4; $954D unread
	.byte $0A, $00, $FC, $F4, $08, $40, $04, $80, $F8, $0C, $00, $FC, $80, $F8, $0E, $00; $955D unread
	.byte $F8, $F8, $10, $00, $00, $80, $F8, $12, $00, $FC, $80, $F8, $10, $40, $F8, $F8; $956D unread
	.byte $0E, $40, $00, $80, $F8, $0C, $40, $FC, $80, $F8, $14, $00, $FC, $80, $F8, $16; $957D unread
	.byte $00, $F8, $F8, $18, $00, $00, $80, $F8, $1A, $00, $FC, $80, $F8, $1A, $80, $FC; $958D unread
	.byte $80, $F8, $18, $40, $F8, $F8, $16, $40, $00, $80, $F8, $1C, $00, $F8, $F8, $1E; $959D unread
	.byte $00, $00, $80, $F8, $18, $C0, $F8, $F8, $16, $C0, $00, $80, $F8, $24, $00, $FC; $95AD unread
	.byte $80, $F8, $26, $00, $F8, $F8, $26, $C0, $00, $80, $F8, $28, $40, $F8, $F8, $26; $95BD unread
	.byte $40, $00, $80, $F8, $2C, $00, $F8, $F8, $2C, $40, $00, $80, $F8, $2E, $00, $F8; $95CD unread
	.byte $F8, $2E, $40, $00, $80, $F8, $30, $00, $F8, $F8, $30, $40, $00, $80; $95DD unread
dat_01_95EB:
	.byte $A1                                                     ; $95EB unread
dat_01_95EC:
	.byte $96, $A1, $96, $A1, $96, $A9, $96, $B9, $96, $BD, $96, $C1, $96, $D9, $96, $C1; $95EC unread
	.byte $96, $C1, $96, $C1, $96, $E5, $96, $F5, $96, $C9, $96, $D3, $96, $D5, $96, $D7; $95FC unread
	.byte $96, $C1, $96, $C1, $96, $C1, $96, $C1, $96, $C1, $96, $C1, $96, $C1, $96, $C1; $960C unread
	.byte $96, $C1, $96, $C1, $96, $C1, $96, $C1, $96, $C1, $96, $C1, $96, $C1, $96, $D7; $961C unread
	.byte $94, $EB, $99, $EB, $99, $EB, $99, $EB, $99, $DD, $99, $DF, $99, $E1, $99; $962C unread
	.byte $3F, $96                                                ; $963B read
	.byte $47, $96                                                ; $963D unread
	.byte $4B, $96, $54, $96, $5D, $96, $66, $96                  ; $963F read
	.byte $6F, $96, $74, $96                                      ; $9647 unread
	.byte $F8, $00, $00, $F8, $F8, $02, $00, $00, $80, $F8, $04, $00, $F8, $F8, $06, $00; $964B read
	.byte $00, $80, $F8, $08, $00, $F8, $F8, $0A, $00, $00, $80, $F8, $0C, $00, $F8, $F8; $965B read
	.byte $0E, $00, $00, $80                                      ; $966B read
	.byte $F8, $12, $00, $FC, $80, $F8, $10, $00, $FC, $80, $FD, $96, $06, $97, $0F, $97; $966F unread
	.byte $18, $97, $21, $97, $2A, $97, $33, $97, $3C, $97, $45, $97, $4E, $97, $57, $97; $967F unread
	.byte $60, $97, $69, $97, $72, $97, $7B, $97, $84, $97, $8D, $97, $96, $97, $9F, $97; $968F unread
	.byte $A8, $97, $B1, $97, $BA, $97, $C3, $97, $CC, $97, $EE, $99, $F7, $99, $00, $9A; $969F unread
	.byte $09, $9A, $12, $9A, $1B, $9A, $24, $9A, $2D, $9A, $36, $9A, $3F, $9A, $48, $9A; $96AF unread
	.byte $59, $9A, $6A, $9A, $73, $9A, $7C, $9A, $85, $9A, $D5, $97, $DE, $97, $E7, $97; $96BF unread
	.byte $F0, $97, $F9, $97, $6A, $98, $EB, $98, $64, $99, $8E, $9A, $A7, $9A, $C0, $9A; $96CF unread
	.byte $D9, $9A, $F2, $9A, $0F, $9B, $EA, $9B, $03, $9C, $1C, $9C, $35, $9C, $4E, $9C; $96DF unread
	.byte $67, $9C, $80, $9C, $99, $9C, $B2, $9C, $BF, $9C, $CC, $9C, $D9, $9C, $F8, $00; $96EF unread
	.byte $00, $F8, $F8, $02, $00, $00, $80, $F8, $04, $00, $F8, $F8, $06, $00, $00, $80; $96FF unread
	.byte $F8, $08, $00, $F8, $F8, $0A, $00, $00, $80, $F8, $0C, $00, $F8, $F8, $0E, $00; $970F unread
	.byte $00, $80, $F8, $10, $00, $F8, $F8, $12, $00, $00, $80, $F8, $0C, $80, $F8, $F8; $971F unread
	.byte $0E, $80, $00, $80, $F8, $08, $80, $F8, $F8, $0A, $80, $00, $80, $F8, $04, $80; $972F unread
	.byte $F8, $F8, $06, $80, $00, $80, $F8, $02, $C0, $F8, $F8, $00, $C0, $00, $80, $F8; $973F unread
	.byte $06, $C0, $F8, $F8, $04, $C0, $00, $80, $F8, $0A, $C0, $F8, $F8, $08, $C0, $00; $974F unread
	.byte $80, $F8, $0E, $C0, $F8, $F8, $0C, $C0, $00, $80, $F8, $12, $40, $F8, $F8, $10; $975F unread
	.byte $40, $00, $80, $F8, $0E, $40, $F8, $F8, $0C, $40, $00, $80, $F8, $0A, $40, $F8; $976F unread
	.byte $F8, $08, $40, $00, $80, $F8, $06, $40, $F8, $F8, $04, $40, $00, $80, $F8, $24; $977F unread
	.byte $00, $F8, $F8, $26, $00, $00, $80, $F8, $28, $00, $F8, $F8, $2A, $00, $00, $80; $978F unread
	.byte $F8, $2C, $00, $F8, $F8, $2E, $00, $00, $80, $F8, $2A, $40, $F8, $F8, $28, $40; $979F unread
	.byte $00, $80, $F8, $30, $00, $F8, $F8, $32, $00, $00, $80, $F8, $34, $00, $F8, $F8; $97AF unread
	.byte $36, $00, $00, $80, $F8, $38, $00, $F8, $F8, $3A, $00, $00, $80, $F8, $36, $40; $97BF unread
	.byte $F9, $F8, $34, $40, $01, $80, $F8, $02, $01, $F8, $F8, $04, $01, $00, $80, $F8; $97CF unread
	.byte $06, $01, $F8, $F8, $08, $01, $00, $80, $F8, $08, $41, $F8, $F8, $06, $41, $00; $97DF unread
	.byte $80, $F8, $04, $41, $F8, $F8, $02, $41, $00, $80, $E0, $0A, $00, $E0, $E0, $0C; $97EF unread
	.byte $00, $E8, $E0, $0E, $00, $F0, $E0, $10, $00, $F8, $E0, $10, $40, $00, $E0, $0E; $97FF unread
	.byte $20, $08, $E0, $0C, $40, $10, $E0, $0A, $40, $18, $F0, $12, $00, $E0, $F0, $14; $980F unread
	.byte $00, $E8, $F0, $16, $00, $F0, $F0, $18, $00, $F8, $F0, $18, $40, $00, $F0, $16; $981F unread
	.byte $20, $08, $F0, $14, $40, $10, $F0, $12, $40, $18, $00, $1A, $00, $E0, $00, $1C; $982F unread
	.byte $00, $E8, $00, $1E, $00, $F0, $00, $20, $00, $F8, $00, $20, $40, $00, $00, $1E; $983F unread
	.byte $20, $08, $00, $1C, $40, $10, $00, $1A, $40, $18, $10, $22, $00, $F0, $10, $24; $984F unread
	.byte $00, $F8, $10, $24, $40, $00, $10, $22, $40, $08, $80, $E0, $02, $00, $E0, $E0; $985F unread
	.byte $04, $00, $E8, $E0, $06, $00, $F0, $E0, $08, $00, $F8, $E0, $08, $40, $00, $E0; $986F unread
	.byte $06, $40, $08, $E0, $04, $40, $10, $E0, $02, $40, $18, $F0, $0A, $00, $E0, $F0; $987F unread
	.byte $0C, $00, $E8, $F0, $0E, $01, $F0, $F0, $10, $01, $F8, $F0, $10, $41, $00, $F0; $988F unread
	.byte $0E, $41, $08, $F0, $0C, $40, $10, $F0, $0A, $40, $18, $00, $12, $00, $E0, $00; $989F unread
	.byte $14, $00, $E8, $00, $16, $00, $F0, $00, $18, $00, $F8, $00, $18, $40, $00, $00; $98AF unread
	.byte $16, $40, $08, $00, $14, $40, $10, $00, $12, $40, $18, $10, $1A, $00, $E0, $10; $98BF unread
	.byte $1C, $00, $E8, $10, $1E, $00, $F0, $10, $20, $00, $F8, $10, $20, $40, $00, $10; $98CF unread
	.byte $1E, $40, $08, $10, $1C, $40, $10, $10, $1A, $40, $18, $80, $E0, $02, $00, $E0; $98DF unread
	.byte $E0, $04, $00, $E8, $E0, $06, $00, $F0, $E0, $08, $00, $F8, $E0, $08, $40, $00; $98EF unread
	.byte $E0, $06, $40, $08, $E0, $04, $40, $10, $E0, $02, $40, $18, $F0, $0A, $00, $E0; $98FF unread
	.byte $F0, $0C, $00, $E8, $F0, $0E, $00, $F0, $F0, $10, $00, $F8, $F0, $10, $40, $00; $990F unread
	.byte $F0, $0E, $40, $08, $F0, $0C, $40, $10, $F0, $0A, $40, $18, $00, $12, $00, $E0; $991F unread
	.byte $00, $14, $00, $E8, $00, $16, $01, $F0, $00, $18, $01, $F8, $00, $18, $41, $00; $992F unread
	.byte $00, $16, $41, $08, $00, $14, $40, $10, $00, $12, $40, $18, $10, $1A, $00, $E0; $993F unread
	.byte $10, $1C, $00, $E8, $10, $1E, $00, $F0, $10, $1E, $40, $08, $10, $1C, $40, $10; $994F unread
	.byte $10, $1A, $40, $18, $80, $E0, $02, $00, $E0, $E0, $04, $00, $E8, $E0, $06, $01; $995F unread
	.byte $F0, $E0, $08, $01, $F8, $E0, $08, $41, $00, $E0, $06, $41, $08, $E0, $04, $40; $996F unread
	.byte $10, $E0, $02, $40, $18, $F0, $0A, $00, $E0, $F0, $0C, $00, $E8, $F0, $0E, $01; $997F unread
	.byte $F0, $F0, $10, $01, $F8, $F0, $10, $41, $00, $F0, $0E, $41, $08, $F0, $0C, $40; $998F unread
	.byte $10, $F0, $0A, $40, $18, $00, $12, $00, $E0, $00, $14, $00, $E8, $00, $16, $01; $999F unread
	.byte $F0, $00, $18, $01, $F8, $00, $1A, $01, $00, $00, $16, $41, $08, $00, $14, $40; $99AF unread
	.byte $10, $00, $12, $40, $18, $10, $1C, $00, $E0, $10, $1E, $00, $E8, $10, $20, $00; $99BF unread
	.byte $F8, $10, $22, $00, $00, $10, $1E, $40, $10, $10, $1C, $40, $18, $80, $97, $9B; $99CF unread
	.byte $8E, $9B, $4D, $9B, $5A, $9B, $67, $9B, $74, $9B, $81, $9B, $ED, $99, $80, $F8; $99DF unread
	.byte $00, $00, $F8, $F8, $02, $00, $00, $80, $F8, $04, $00, $F8, $F8, $06, $00, $00; $99EF unread
	.byte $80, $F8, $08, $00, $F8, $F8, $0A, $00, $00, $80, $F8, $0C, $00, $F8, $F8, $0E; $99FF unread
	.byte $00, $00, $80, $F8, $10, $00, $F8, $F8, $12, $00, $00, $80, $F8, $14, $00, $F8; $9A0F unread
	.byte $F8, $16, $00, $00, $80, $F8, $18, $00, $F8, $F8, $1A, $00, $00, $80, $F8, $1C; $9A1F unread
	.byte $00, $F8, $F8, $1E, $00, $00, $80, $F8, $20, $00, $F8, $F8, $22, $00, $00, $80; $9A2F unread
	.byte $F8, $22, $40, $F8, $F8, $20, $40, $00, $80, $F0, $24, $00, $F8, $F0, $26, $00; $9A3F unread
	.byte $00, $00, $28, $00, $F8, $00, $28, $40, $00, $80, $F0, $24, $00, $F8, $F0, $26; $9A4F unread
	.byte $00, $00, $00, $28, $00, $F8, $00, $28, $40, $00, $80, $F8, $2A, $00, $F8, $F8; $9A5F unread
	.byte $2C, $00, $00, $80, $F8, $2E, $00, $F8, $F8, $30, $00, $00, $80, $F8, $32, $00; $9A6F unread
	.byte $F8, $F8, $34, $00, $00, $80, $F8, $36, $00, $F8, $F8, $38, $00, $00, $80, $F8; $9A7F unread
	.byte $32, $00, $E4, $F8, $34, $00, $EC, $F8, $14, $00, $F4, $F8, $20, $00, $FC, $F8; $9A8F unread
	.byte $1C, $00, $04, $F8, $02, $00, $14, $80, $F8, $32, $00, $E4, $F8, $34, $00, $EC; $9A9F unread
	.byte $F8, $14, $00, $F4, $F8, $20, $00, $FC, $F8, $1C, $00, $04, $F8, $04, $00, $14; $9AAF unread
	.byte $80, $F8, $32, $00, $E4, $F8, $34, $00, $EC, $F8, $14, $00, $F4, $F8, $20, $00; $9ABF unread
	.byte $FC, $F8, $1C, $00, $04, $F8, $06, $00, $14, $80, $F8, $32, $00, $E4, $F8, $34; $9ACF unread
	.byte $00, $EC, $F8, $14, $00, $F4, $F8, $20, $00, $FC, $F8, $1C, $00, $04, $F8, $08; $9ADF unread
	.byte $00, $14, $80, $F8, $02, $00, $E0, $F8, $2E, $00, $E8, $F8, $30, $00, $F8, $F8; $9AEF unread
	.byte $1C, $00, $00, $F8, $14, $00, $08, $F8, $1A, $00, $10, $F8, $3C, $00, $18, $80; $9AFF unread
	.byte $F8, $04, $00, $E0, $F8, $2E, $00, $E8, $F8, $30, $00, $F8, $F8, $1C, $00, $00; $9B0F unread
	.byte $F8, $14, $00, $08, $F8, $1A, $00, $10, $F8, $3C, $00, $18, $80, $F8, $20, $00; $9B1F unread
	.byte $E0, $F8, $14, $00, $E8, $F8, $2A, $00, $F0, $F8, $1C, $00, $F8, $F8, $00, $00; $9B2F unread
	.byte $10, $F8, $38, $00, $18, $F8, $1C, $00, $20, $F8, $30, $00, $28, $80, $F8, $00; $9B3F unread
	.byte $00, $F4, $F8, $02, $00, $FC, $F8, $04, $00, $04, $80, $F8, $00, $00, $F4, $F8; $9B4F unread
	.byte $06, $00, $FC, $F8, $04, $00, $04, $80, $F8, $00, $00, $F4, $F8, $08, $00, $FC; $9B5F unread
	.byte $F8, $04, $00, $04, $80, $F8, $00, $00, $F4, $F8, $0A, $00, $FC, $F8, $04, $00; $9B6F unread
	.byte $04, $80, $F8, $00, $00, $F4, $F8, $0C, $00, $FC, $F8, $04, $00, $04, $80, $F8; $9B7F unread
	.byte $0E, $00, $F8, $F8, $10, $00, $00, $80, $F8, $12, $00, $F8, $F8, $14, $00, $00; $9B8F unread
	.byte $80, $F8, $16, $00, $E8, $F8, $18, $00, $F0, $F8, $1A, $00, $F8, $F8, $1C, $00; $9B9F unread
	.byte $00, $F8, $1E, $00, $08, $F8, $20, $00, $10, $80, $F8, $22, $00, $F8, $F8, $24; $9BAF unread
	.byte $00, $00, $80, $F8, $26, $00, $F8, $F8, $28, $00, $00, $80, $F8, $28, $40, $F8; $9BBF unread
	.byte $F8, $26, $40, $00, $80, $F8, $24, $40, $F8, $F8, $22, $40, $00, $80; $9BCF unread
	.byte $F8, $2A, $00, $F4, $F8, $2C, $00, $FC, $F8, $2A, $40, $04, $80; $9BDD read
	.byte $F0, $00, $00, $F4, $F0, $02, $00, $FC, $F0, $00, $40, $04, $00, $04, $00, $F4; $9BEA unread
	.byte $00, $06, $00, $FC, $00, $04, $40, $04, $80, $F0, $08, $00, $F4, $F0, $0A, $00; $9BFA unread
	.byte $FC, $F0, $0C, $00, $04, $00, $0E, $00, $F4, $00, $10, $00, $FC, $00, $12, $00; $9C0A unread
	.byte $04, $80, $F0, $14, $00, $F4, $F0, $16, $00, $FC, $F0, $18, $00, $04, $00, $1A; $9C1A unread
	.byte $00, $F4, $00, $1C, $00, $FC, $00, $1E, $00, $04, $80, $F0, $0E, $80, $F4, $F0; $9C2A unread
	.byte $10, $80, $FC, $F0, $12, $80, $04, $00, $08, $80, $F4, $00, $0A, $80, $FC, $00; $9C3A unread
	.byte $0C, $80, $04, $80, $F0, $04, $80, $F4, $F0, $06, $C0, $FC, $F0, $04, $C0, $04; $9C4A unread
	.byte $00, $00, $80, $F4, $00, $02, $C0, $FC, $00, $00, $C0, $04, $80, $F0, $28, $00; $9C5A unread
	.byte $F4, $F0, $2A, $00, $FC, $F0, $2C, $00, $04, $00, $2E, $00, $F4, $00, $30, $00; $9C6A unread
	.byte $FC, $00, $32, $00, $04, $80, $F0, $18, $40, $F4, $F0, $16, $40, $FC, $F0, $14; $9C7A unread
	.byte $40, $04, $00, $1E, $40, $F4, $00, $1C, $40, $FC, $00, $1A, $40, $04, $80, $F0; $9C8A unread
	.byte $0C, $40, $F4, $F0, $0A, $40, $FC, $F0, $08, $40, $04, $00, $12, $40, $F4, $00; $9C9A unread
	.byte $10, $40, $FC, $00, $0E, $40, $04, $80, $F8, $34, $00, $F4, $F8, $36, $00, $FC; $9CAA unread
	.byte $F8, $38, $00, $04, $80, $F8, $3A, $00, $F4, $F8, $36, $00, $FC, $F8, $3C, $00; $9CBA unread
	.byte $04, $80, $F8, $3E, $00, $F4, $F8, $36, $00, $FC, $F8, $3E, $40, $04, $80, $F8; $9CCA unread
	.byte $40, $00, $F4, $F8, $36, $00, $FC, $F8, $40, $40, $04, $80; $9CDA unread
dat_01_9CE6:
	.byte $FA                                                     ; $9CE6 unread
dat_01_9CE7:
	.byte $9C, $F8, $9C, $02, $9D, $04, $9D, $06, $9D, $08, $9D, $0A, $9D, $0C, $9D, $0E; $9CE7 unread
	.byte $9D, $10, $9D, $15, $9D, $1A, $9D, $1F, $9D, $24, $9D, $29, $9D, $2E, $9D, $33; $9CF7 unread
	.byte $9D, $3C, $9D, $45, $9D, $4A, $9D, $2C, $9B, $F8, $2A, $00, $FC, $80, $F8, $32; $9D07 unread
	.byte $00, $FC, $80, $F8, $32, $40, $FC, $80, $F8, $32, $C0, $FC, $80, $F8, $34, $40; $9D17 unread
	.byte $FC, $80, $F8, $36, $00, $FC, $80, $F8, $24, $00, $FC, $80, $F8, $38, $00, $F8; $9D27 unread
	.byte $F8, $38, $40, $00, $80, $F8, $3A, $00, $F8, $F8, $3A, $40, $00, $80, $F8, $3C; $9D37 unread
	.byte $00, $FC, $80, $F8, $3E, $00, $FC, $80, $00, $00, $AE, $06, $4E, $06, $F3, $05; $9D47 unread
	.byte $9E, $05, $4D, $05, $01, $05, $B9, $04, $75, $04, $35, $04, $F9, $03, $BF, $03; $9D57 unread
	.byte $8A, $03, $57, $03, $27, $03, $F9, $02, $CF, $02, $A6, $02, $80, $02, $5C, $02; $9D67 unread
	.byte $3A, $02, $1A, $02, $FC, $01, $DF, $01, $C5, $01, $AB, $01, $93, $01, $7C, $01; $9D77 unread
	.byte $67, $01, $53, $01, $40, $01, $2E, $01, $1D, $01, $0D, $01, $FE, $00, $EF, $00; $9D87 unread
	.byte $E2, $00, $D5, $00, $C9, $00, $BE, $00, $B3, $00, $A9, $00, $A0, $00, $97, $00; $9D97 unread
	.byte $8E, $00, $86, $00, $7F, $00, $77, $00, $71, $00, $6A, $00, $64, $00, $5F, $00; $9DA7 unread
	.byte $59, $00, $54, $00, $50, $00, $4B, $00, $47, $00, $43, $00, $3F, $00, $3B, $00; $9DB7 unread
	.byte $38, $00, $35, $00, $32, $00, $2F, $00, $2C, $00, $2A, $00, $28, $00, $25, $00; $9DC7 unread
	.byte $23, $00, $21, $00, $1F, $00, $1D, $00, $1C, $00, $1A, $00, $19, $00, $17, $00; $9DD7 unread
	.byte $16, $00, $15, $00, $14, $00, $12, $00, $11, $00, $10, $00, $0F, $00, $0E, $00; $9DE7 unread
	.byte $0E, $00, $FF, $FF, $00, $10, $04, $00, $05, $04, $04, $10, $0A, $15, $01, $16; $9DF7 unread
	.byte $0A, $01, $15, $16, $03, $17, $17, $04, $1C, $1C, $04, $22, $22, $01, $2A, $2A; $9E07 unread
	.byte $01, $2B, $2B, $01, $2C, $2C, $04, $39, $39, $0A, $48, $48, $13, $4F, $2C, $0A; $9E17 unread
	.byte $39, $17, $07, $1C, $4F, $01, $50, $50, $01, $51, $51, $01, $52, $52, $01, $53; $9E27 unread
	.byte $53, $01, $54, $2C, $01, $39, $0A, $04, $15, $54, $05, $5C, $5C, $05, $66, $66; $9E37 unread
	.byte $05, $6F, $6F, $02, $7C, $2C, $06, $39, $A5, $25, $9D, $50, $06, $A5, $26, $9D; $9E47 unread
	.byte $70, $06, $A5, $27, $9D, $D0, $06, $A5, $28, $9D, $F0, $06, $60; $9E57 unread

sub_01_9E64:
	lda #$0F                    ; $9E64  ; (not seen executing)
	ldx #$0F                    ; $9E66  ; (not seen executing)
loc_01_9E68:
	sta $034A,x                 ; $9E68  ; (not seen executing)
	dex                         ; $9E6B  ; (not seen executing)
	bpl loc_01_9E68             ; $9E6C  ; (not seen executing)
	rts                         ; $9E6E  ; (not seen executing)
	lda #$37                    ; $9E6F
	jsr sub_00_8B49             ; $9E71
	ldx $099E                   ; $9E74
	lda $49,x                   ; $9E77
	and #$10                    ; $9E79
	beq loc_01_9E7F             ; $9E7B
	lsr $B0                     ; $9E7D
loc_01_9E7F:
	ldx $099E                   ; $9E7F
	lda $49,x                   ; $9E82
	lsr a                       ; $9E84
	lsr a                       ; $9E85
	and #$03                    ; $9E86
	asl a                       ; $9E88
	tax                         ; $9E89
	lda dat_01_9EA4,x           ; $9E8A
	sta $25                     ; $9E8D
	lda dat_01_9EA5,x           ; $9E8F
	sta $26                     ; $9E92
	jsr sub_C6C3                ; $9E94
	ldx $099E                   ; $9E97
	lda $49,x                   ; $9E9A
	and #$20                    ; $9E9C
	beq loc_01_9EA3             ; $9E9E
	jsr sub_01_9EAD             ; $9EA0  ; (not seen executing)
loc_01_9EA3:
	rts                         ; $9EA3
dat_01_9EA4:
	.byte $AC                                                     ; $9EA4 read
dat_01_9EA5:
	.byte $9E                                                     ; $9EA5 read
	.byte $AD, $9E, $CC, $9E, $AC, $9E                            ; $9EA6 unread
	rts                         ; $9EAC

sub_01_9EAD:
	inc $07B0                   ; $9EAD  ; (not seen executing)
	lda $07B0                   ; $9EB0  ; (not seen executing)
	cmp #$04                    ; $9EB3  ; (not seen executing)
	bne loc_01_9EC2             ; $9EB5  ; (not seen executing)
	lda #$5C                    ; $9EB7  ; (not seen executing)
	sta $06B0                   ; $9EB9  ; (not seen executing)
	lda #$00                    ; $9EBC  ; (not seen executing)
	sta $07B0                   ; $9EBE  ; (not seen executing)
	rts                         ; $9EC1  ; (not seen executing)
loc_01_9EC2:
	lda $06B0                   ; $9EC2  ; (not seen executing)
	clc                         ; $9EC5  ; (not seen executing)
	adc #$10                    ; $9EC6  ; (not seen executing)
	sta $06B0                   ; $9EC8  ; (not seen executing)
	rts                         ; $9ECB  ; (not seen executing)
	.byte $CE, $B0, $07, $AD, $B0, $07, $C9, $FF, $D0, $0B, $A9, $8C, $8D, $B0, $06, $A9; $9ECC unread
	.byte $03, $8D, $B0, $07, $60, $AD, $B0, $06, $38, $E9, $10, $8D, $B0, $06, $60, $A9; $9EDC unread
	.byte $17, $20, $49, $8B, $AD, $B0, $07, $C9, $03, $D0, $01, $60, $20, $77, $9F, $20; $9EEC unread
	.byte $99, $9F, $20, $9D, $E9, $60, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9EFC unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F0C unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F1C unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F2C unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F3C unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F4C unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F5C unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $AE, $9E, $09, $B5, $49; $9F6C unread
	.byte $29, $80, $F0, $18, $AD, $30, $06, $18, $69, $08, $8D, $30, $06, $20, $CA, $9F; $9F7C unread
	.byte $EE, $B0, $07, $AD, $B0, $07, $C9, $03, $D0, $02, $46, $B0, $60, $AE, $9E, $09; $9F8C unread
	.byte $B5, $49, $4A, $4A, $29, $03, $0A, $AA, $BD, $B2, $9F, $85, $25, $BD, $B3, $9F; $9F9C unread
	.byte $85, $26, $20, $C3, $C6, $60, $BA, $9F, $BB, $9F, $D3, $9F, $BA, $9F, $60, $EE; $9FAC unread
	.byte $70, $07, $AD, $70, $07, $C9, $1A, $D0, $05, $A9, $00, $8D, $70, $07, $AC, $B0; $9FBC unread
	.byte $07, $AD, $70, $07, $91, $42, $60, $CE, $70, $07, $AD, $70, $07, $C9, $FF, $D0; $9FCC unread
	.byte $05, $A9, $19, $8D, $70, $07, $4C, $CA, $9F, $B5, $B0, $09, $40, $95, $B0, $60; $9FDC unread
	.byte $B5, $B0, $29, $BF, $95, $B0, $60, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9FEC unread
	.byte $00, $00, $00, $00                                      ; $9FFC unread

