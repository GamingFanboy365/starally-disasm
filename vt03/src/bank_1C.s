; BANK_1C: ROM chunks $1C
.include "symbols.inc"
.include "globals.inc"
.segment "BANK_1C"

; ROM chunk $1C  file offset $38010-$3A00F  mapped at $8000-$9FFF
; switchable 8K bank ($8000-$9FFF through $4107)
; coverage: 4385 code bytes (524 seen executing), 127 data bytes read, 0 gfx, 3680 never touched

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
	.byte $EF, $8B, $1A, $8E, $07, $8D                            ; $8047 unread
	ldx #$00                    ; $804D
	lda $32                     ; $804F
	bne loc_1C_805E             ; $8051
	lda $98,x                   ; $8053
	bpl loc_1C_8069             ; $8055
	txa                         ; $8057
	pha                         ; $8058
	jsr sub_1C_806A             ; $8059
	pla                         ; $805C
	tax                         ; $805D
loc_1C_805E:
	lda $98,x                   ; $805E
	bpl loc_1C_8069             ; $8060
	txa                         ; $8062
	pha                         ; $8063
	jsr sub_1C_84BB             ; $8064
	pla                         ; $8067
	tax                         ; $8068
loc_1C_8069:
	rts                         ; $8069

sub_1C_806A:
	lda $9A,x                   ; $806A
	asl a                       ; $806C
	tay                         ; $806D
	lda dat_1C_807B,y           ; $806E
	sta $25                     ; $8071
	lda dat_1C_807B+1,y         ; $8073
	sta $26                     ; $8076
	jmp ($0025)                 ; $8078
dat_1C_807B:
	.word loc_1C_807F, loc_1C_83A0
loc_1C_807F:
	lda $98,x                   ; $807F
	and #$20                    ; $8081
	beq loc_1C_8089             ; $8083
	jsr sub_1C_80EE             ; $8085  ; (not seen executing)
	rts                         ; $8088  ; (not seen executing)
loc_1C_8089:
	ldy $96                     ; $8089
	ldx $681C                   ; $808B
	lda $6F10,x                 ; $808E
	and #$03                    ; $8091
	asl a                       ; $8093
	tax                         ; $8094
	lda dat_1C_8321,x           ; $8095
	sta $25                     ; $8098
	lda dat_1C_8321+1,x         ; $809A
	sta $26                     ; $809D
	jsr sub_C963                ; $809F
	ldx $681C                   ; $80A2
	lda $6F10,x                 ; $80A5
	lsr a                       ; $80A8
	lsr a                       ; $80A9
	and #$03                    ; $80AA
	asl a                       ; $80AC
	tax                         ; $80AD
	lda dat_1C_8329,x           ; $80AE
	sta $25                     ; $80B1
	lda dat_1C_8329+1,x         ; $80B3
	sta $26                     ; $80B6
	jsr sub_C963                ; $80B8
	ldx $681C                   ; $80BB
	lda $6F12,x                 ; $80BE
	and #$80                    ; $80C1
	beq loc_1C_80CD             ; $80C3
	lda #$13                    ; $80C5  ; (not seen executing)
	sta $77CD                   ; $80C7  ; (not seen executing)
	jsr sub_1C_810B             ; $80CA  ; (not seen executing)
loc_1C_80CD:
	jsr sub_1C_80D1             ; $80CD
	rts                         ; $80D0

sub_1C_80D1:
	lda $6806                   ; $80D1
	beq loc_1C_80ED             ; $80D4
	dec $6806                   ; $80D6  ; (not seen executing)
	beq loc_1C_80E6             ; $80D9  ; (not seen executing)
	and #$03                    ; $80DB  ; (not seen executing)
	bne loc_1C_80ED             ; $80DD  ; (not seen executing)
	lda $98                     ; $80DF  ; (not seen executing)
	eor #$01                    ; $80E1  ; (not seen executing)
	sta $98                     ; $80E3  ; (not seen executing)
	rts                         ; $80E5  ; (not seen executing)
loc_1C_80E6:
	lda $98                     ; $80E6  ; (not seen executing)
	and #$BE                    ; $80E8  ; (not seen executing)
	sta $98                     ; $80EA  ; (not seen executing)
	rts                         ; $80EC  ; (not seen executing)
loc_1C_80ED:
	rts                         ; $80ED

sub_1C_80EE:
	lda $6804                   ; $80EE  ; (not seen executing)
	sec                         ; $80F1  ; (not seen executing)
	sbc #$08                    ; $80F2  ; (not seen executing)
	sta $6804                   ; $80F4  ; (not seen executing)
	cmp #$F8                    ; $80F7  ; (not seen executing)
	bcc loc_1C_810A             ; $80F9  ; (not seen executing)
	jsr sub_1C_9EAD             ; $80FB  ; (not seen executing)
	lsr $98                     ; $80FE  ; (not seen executing)
	lda #$80                    ; $8100  ; (not seen executing)
	sta $6802                   ; $8102  ; (not seen executing)
	lda #$B0                    ; $8105  ; (not seen executing)
	sta $6804                   ; $8107  ; (not seen executing)
loc_1C_810A:
	rts                         ; $810A  ; (not seen executing)

sub_1C_810B:
	lda $93                     ; $810B  ; (not seen executing)
	asl a                       ; $810D  ; (not seen executing)
	tay                         ; $810E  ; (not seen executing)
	lda dat_1C_811C,y           ; $810F  ; (not seen executing)
	sta $25                     ; $8112  ; (not seen executing)
	lda dat_1C_811C+1,y         ; $8114  ; (not seen executing)
	sta $26                     ; $8117  ; (not seen executing)
	jmp ($0025)                 ; $8119  ; (not seen executing)
dat_1C_811C:
	.word loc_1C_812B, loc_1C_8194, loc_1C_823F, loc_1C_82AB, loc_1C_81FA
	.byte $04, $06, $03, $05, $05                                 ; $8126 unread
loc_1C_812B:
	ldy $94                     ; $812B  ; (not seen executing)
	lda dat_1C_816A,y           ; $812D  ; (not seen executing)
	jsr sub_D23C                ; $8130  ; (not seen executing)
	bmi loc_1C_8169             ; $8133  ; (not seen executing)
	ldy $94                     ; $8135  ; (not seen executing)
	ldx dat_1C_816A,y           ; $8137  ; (not seen executing)
loc_1C_813A:
	ldy $6900,x                 ; $813A  ; (not seen executing)
	lda #$93                    ; $813D  ; (not seen executing)
	sta a:$00A0,y               ; $813F  ; (not seen executing)
	lda #$01                    ; $8142  ; (not seen executing)
	sta $0480,y                 ; $8144  ; (not seen executing)
	lda dat_1C_816C,x           ; $8147  ; (not seen executing)
	sta $0490,y                 ; $814A  ; (not seen executing)
	lda $6802                   ; $814D  ; (not seen executing)
	sta $04B0,y                 ; $8150  ; (not seen executing)
	lda $6804                   ; $8153  ; (not seen executing)
	sta $04F0,y                 ; $8156  ; (not seen executing)
	jsr sub_1C_8172             ; $8159  ; (not seen executing)
	lda $25                     ; $815C  ; (not seen executing)
	sta $04D0,y                 ; $815E  ; (not seen executing)
	lda $26                     ; $8161  ; (not seen executing)
	sta $0510,y                 ; $8163  ; (not seen executing)
	dex                         ; $8166  ; (not seen executing)
	bne loc_1C_813A             ; $8167  ; (not seen executing)
loc_1C_8169:
	rts                         ; $8169  ; (not seen executing)
dat_1C_816A:
	.byte $01, $03                                                ; $816A unread
dat_1C_816C:
	.byte $05, $00, $01, $02, $03, $04                            ; $816C unread

sub_1C_8172:
	lda $94                     ; $8172  ; (not seen executing)
	bne loc_1C_817F             ; $8174  ; (not seen executing)
	lda #$00                    ; $8176  ; (not seen executing)
	sta $25                     ; $8178  ; (not seen executing)
	lda #$F6                    ; $817A  ; (not seen executing)
	sta $26                     ; $817C  ; (not seen executing)
	rts                         ; $817E  ; (not seen executing)
loc_1C_817F:
	lda dat_1C_8189,x           ; $817F  ; (not seen executing)
	sta $25                     ; $8182  ; (not seen executing)
	lda dat_1C_818E,x           ; $8184  ; (not seen executing)
	sta $26                     ; $8187  ; (not seen executing)

dat_1C_8189:
	rts                         ; $8189  ; (not seen executing)
	.byte $00, $02, $FE, $04                                      ; $818A unread
dat_1C_818E:
	.byte $FC, $F6, $F7, $F7, $F8, $F8                            ; $818E unread
loc_1C_8194:
	lda #$03                    ; $8194  ; (not seen executing)
	jsr sub_D23C                ; $8196  ; (not seen executing)
	bmi loc_1C_81D8             ; $8199  ; (not seen executing)
	inc $95                     ; $819B  ; (not seen executing)
	ldy $94                     ; $819D  ; (not seen executing)
	ldx dat_1C_81D9,y           ; $819F  ; (not seen executing)
loc_1C_81A2:
	ldy $6900,x                 ; $81A2  ; (not seen executing)
	lda #$D2                    ; $81A5  ; (not seen executing)
	sta a:$00A0,y               ; $81A7  ; (not seen executing)
	lda #$02                    ; $81AA  ; (not seen executing)
	sta $0480,y                 ; $81AC  ; (not seen executing)
	jsr sub_1C_81DC             ; $81AF  ; (not seen executing)
	sta $0490,y                 ; $81B2  ; (not seen executing)
	jsr sub_1C_81EA             ; $81B5  ; (not seen executing)
	clc                         ; $81B8  ; (not seen executing)
	adc $6802                   ; $81B9  ; (not seen executing)
	sta $04B0,y                 ; $81BC  ; (not seen executing)
	lda $6804                   ; $81BF  ; (not seen executing)
	sec                         ; $81C2  ; (not seen executing)
	sbc #$04                    ; $81C3  ; (not seen executing)
	sta $04F0,y                 ; $81C5  ; (not seen executing)
	lda #$00                    ; $81C8  ; (not seen executing)
	sta $04D0,y                 ; $81CA  ; (not seen executing)
	sta $0510,y                 ; $81CD  ; (not seen executing)
	txa                         ; $81D0  ; (not seen executing)
	asl a                       ; $81D1  ; (not seen executing)
	sta $0520,y                 ; $81D2  ; (not seen executing)
	dex                         ; $81D5  ; (not seen executing)
	bne loc_1C_81A2             ; $81D6  ; (not seen executing)
loc_1C_81D8:
	rts                         ; $81D8  ; (not seen executing)
dat_1C_81D9:
	.byte $01, $03, $03                                           ; $81D9 unread

sub_1C_81DC:
	lda $94                     ; $81DC  ; (not seen executing)
	cmp #$02                    ; $81DE  ; (not seen executing)
	bne loc_1C_81E7             ; $81E0  ; (not seen executing)
	lda $95                     ; $81E2  ; (not seen executing)
	and #$01                    ; $81E4  ; (not seen executing)
	rts                         ; $81E6  ; (not seen executing)
loc_1C_81E7:
	lda #$04                    ; $81E7  ; (not seen executing)
	rts                         ; $81E9  ; (not seen executing)

sub_1C_81EA:
	lda $94                     ; $81EA  ; (not seen executing)
	beq loc_1C_81F9             ; $81EC  ; (not seen executing)
	lda $95                     ; $81EE  ; (not seen executing)
	and #$01                    ; $81F0  ; (not seen executing)
	bne loc_1C_81F7             ; $81F2  ; (not seen executing)
	lda #$F9                    ; $81F4  ; (not seen executing)
	rts                         ; $81F6  ; (not seen executing)
loc_1C_81F7:
	lda #$07                    ; $81F7  ; (not seen executing)
loc_1C_81F9:
	rts                         ; $81F9  ; (not seen executing)
loc_1C_81FA:
	ldy #$07                    ; $81FA  ; (not seen executing)
loc_1C_81FC:
	lda a:$00A0,y               ; $81FC  ; (not seen executing)
	bpl loc_1C_8205             ; $81FF  ; (not seen executing)
	dey                         ; $8201  ; (not seen executing)
	bpl loc_1C_81FC             ; $8202  ; (not seen executing)
	rts                         ; $8204  ; (not seen executing)
loc_1C_8205:
	lda #$82                    ; $8205  ; (not seen executing)
	sta a:$00A0,y               ; $8207  ; (not seen executing)
	lda $6802                   ; $820A  ; (not seen executing)
	sta $04B0,y                 ; $820D  ; (not seen executing)
	lda $6804                   ; $8210  ; (not seen executing)
	sta $04F0,y                 ; $8213  ; (not seen executing)
	lda $94                     ; $8216  ; (not seen executing)
	cmp #$02                    ; $8218  ; (not seen executing)
	bne loc_1C_821E             ; $821A  ; (not seen executing)
	lda #$03                    ; $821C  ; (not seen executing)
loc_1C_821E:
	sta $0490,y                 ; $821E  ; (not seen executing)
	lda #$00                    ; $8221  ; (not seen executing)
	sta $04D0,y                 ; $8223  ; (not seen executing)
	sta $04C0,y                 ; $8226  ; (not seen executing)
	sta $0500,y                 ; $8229  ; (not seen executing)
	lda #$F8                    ; $822C  ; (not seen executing)
	sta $0510,y                 ; $822E  ; (not seen executing)
	lda #$03                    ; $8231  ; (not seen executing)
	sta $0480,y                 ; $8233  ; (not seen executing)
	lda #$C0                    ; $8236  ; (not seen executing)
	sta $0520,y                 ; $8238  ; (not seen executing)
	sta $0530,y                 ; $823B  ; (not seen executing)
	rts                         ; $823E  ; (not seen executing)
loc_1C_823F:
	ldy $94                     ; $823F  ; (not seen executing)
	lda dat_1C_8281,y           ; $8241  ; (not seen executing)
	jsr sub_D23C                ; $8244  ; (not seen executing)
	bmi loc_1C_8280             ; $8247  ; (not seen executing)
	ldy $94                     ; $8249  ; (not seen executing)
	ldx dat_1C_8281,y           ; $824B  ; (not seen executing)
loc_1C_824E:
	ldy $6900,x                 ; $824E  ; (not seen executing)
	lda #$93                    ; $8251  ; (not seen executing)
	sta a:$00A0,y               ; $8253  ; (not seen executing)
	lda #$04                    ; $8256  ; (not seen executing)
	sta $0480,y                 ; $8258  ; (not seen executing)
	lda #$00                    ; $825B  ; (not seen executing)
	sta $0490,y                 ; $825D  ; (not seen executing)
	sta $04D0,y                 ; $8260  ; (not seen executing)
	lda #$F4                    ; $8263  ; (not seen executing)
	sta $0510,y                 ; $8265  ; (not seen executing)
	jsr sub_1C_8284             ; $8268  ; (not seen executing)
	lda $6802                   ; $826B  ; (not seen executing)
	clc                         ; $826E  ; (not seen executing)
	adc $27                     ; $826F  ; (not seen executing)
	sta $04B0,y                 ; $8271  ; (not seen executing)
	lda $6804                   ; $8274  ; (not seen executing)
	clc                         ; $8277  ; (not seen executing)
	adc $29                     ; $8278  ; (not seen executing)
	sta $04F0,y                 ; $827A  ; (not seen executing)
	dex                         ; $827D  ; (not seen executing)
	bne loc_1C_824E             ; $827E  ; (not seen executing)
loc_1C_8280:
	rts                         ; $8280  ; (not seen executing)
dat_1C_8281:
	.byte $02, $03, $04                                           ; $8281 unread

sub_1C_8284:
	lda $94                     ; $8284  ; (not seen executing)
	cmp #$01                    ; $8286  ; (not seen executing)
	beq loc_1C_8295             ; $8288  ; (not seen executing)
	lda dat_1C_829F,x           ; $828A  ; (not seen executing)
	sta $27                     ; $828D  ; (not seen executing)
	lda dat_1C_82A3,x           ; $828F  ; (not seen executing)
	sta $29                     ; $8292  ; (not seen executing)
	rts                         ; $8294  ; (not seen executing)
loc_1C_8295:
	lda dat_1C_82A7,x           ; $8295  ; (not seen executing)
	sta $27                     ; $8298  ; (not seen executing)
	lda dat_1C_82A4,x           ; $829A  ; (not seen executing)
	sta $29                     ; $829D  ; (not seen executing)

dat_1C_829F:
	rts                         ; $829F  ; (not seen executing)
	.byte $F8, $08, $F0                                           ; $82A0 unread
dat_1C_82A3:
	.byte $10                                                     ; $82A3 unread
dat_1C_82A4:
	.byte $00, $00, $0C                                           ; $82A4 unread
dat_1C_82A7:
	.byte $0C, $00, $F4, $0C                                      ; $82A7 unread
loc_1C_82AB:
	ldy $94                     ; $82AB  ; (not seen executing)
	lda dat_1C_82DD,y           ; $82AD  ; (not seen executing)
	jsr sub_D23C                ; $82B0  ; (not seen executing)
	bmi loc_1C_82DC             ; $82B3  ; (not seen executing)
	ldy $94                     ; $82B5  ; (not seen executing)
	ldx dat_1C_82DD,y           ; $82B7  ; (not seen executing)
loc_1C_82BA:
	ldy $6900,x                 ; $82BA  ; (not seen executing)
	lda #$93                    ; $82BD  ; (not seen executing)
	sta a:$00A0,y               ; $82BF  ; (not seen executing)
	lda #$05                    ; $82C2  ; (not seen executing)
	sta $0480,y                 ; $82C4  ; (not seen executing)
	jsr sub_1C_82E0             ; $82C7  ; (not seen executing)
	sta $0490,y                 ; $82CA  ; (not seen executing)
	lda $6802                   ; $82CD  ; (not seen executing)
	sta $04B0,y                 ; $82D0  ; (not seen executing)
	lda $6804                   ; $82D3  ; (not seen executing)
	sta $04F0,y                 ; $82D6  ; (not seen executing)
	dex                         ; $82D9  ; (not seen executing)
	bne loc_1C_82BA             ; $82DA  ; (not seen executing)
loc_1C_82DC:
	rts                         ; $82DC  ; (not seen executing)
dat_1C_82DD:
	.byte $03, $04, $05                                           ; $82DD unread

sub_1C_82E0:
	lda $94                     ; $82E0  ; (not seen executing)
	cmp #$01                    ; $82E2  ; (not seen executing)
	beq loc_1C_82F6             ; $82E4  ; (not seen executing)
	lda dat_1C_830A,x           ; $82E6  ; (not seen executing)
	sta $04D0,y                 ; $82E9  ; (not seen executing)
	lda dat_1C_830F,x           ; $82EC  ; (not seen executing)
	sta $0510,y                 ; $82EF  ; (not seen executing)
	lda dat_1C_8305,x           ; $82F2  ; (not seen executing)
	rts                         ; $82F5  ; (not seen executing)
loc_1C_82F6:
	lda dat_1C_8318,x           ; $82F6  ; (not seen executing)
	sta $04D0,y                 ; $82F9  ; (not seen executing)
	lda dat_1C_831C,x           ; $82FC  ; (not seen executing)
	sta $0510,y                 ; $82FF  ; (not seen executing)
	lda dat_1C_8314,x           ; $8302  ; (not seen executing)

dat_1C_8305:
	rts                         ; $8305  ; (not seen executing)
	.byte $00, $02, $03, $04                                      ; $8306 unread
dat_1C_830A:
	.byte $05, $00, $FB, $05, $FB                                 ; $830A unread
dat_1C_830F:
	.byte $05, $F7, $F9, $F9, $07                                 ; $830F unread
dat_1C_8314:
	.byte $07, $00, $02, $03                                      ; $8314 unread
dat_1C_8318:
	.byte $01, $00, $FB, $05                                      ; $8318 unread
dat_1C_831C:
	.byte $00, $F7, $F9, $F9, $09                                 ; $831C unread
dat_1C_8321:
	.word loc_1C_8331, loc_1C_8342, loc_1C_8365, loc_1C_8331
dat_1C_8329:
	.word loc_CA11, loc_1C_837E, loc_1C_838F, loc_CA11
loc_1C_8331:
	lda $6800                   ; $8331
	cmp #$05                    ; $8334
	beq loc_1C_8341             ; $8336
	bcs loc_1C_833E             ; $8338  ; (not seen executing)
	inc $6800                   ; $833A  ; (not seen executing)
	rts                         ; $833D  ; (not seen executing)
loc_1C_833E:
	dec $6800                   ; $833E  ; (not seen executing)
loc_1C_8341:
	rts                         ; $8341
loc_1C_8342:
	lda $6802                   ; $8342  ; (not seen executing)
	sec                         ; $8345  ; (not seen executing)
	adc dat_1C_835D,y           ; $8346  ; (not seen executing)
	cmp #$F4                    ; $8349  ; (not seen executing)
	bcc loc_1C_834F             ; $834B  ; (not seen executing)
	lda #$F4                    ; $834D  ; (not seen executing)
loc_1C_834F:
	sta $6802                   ; $834F  ; (not seen executing)
	lda $6800                   ; $8352  ; (not seen executing)
	cmp #$0A                    ; $8355  ; (not seen executing)
	beq loc_1C_835C             ; $8357  ; (not seen executing)
	inc $6800                   ; $8359  ; (not seen executing)
loc_1C_835C:
	rts                         ; $835C  ; (not seen executing)
dat_1C_835D:
	.byte $01, $02, $03, $04, $05, $04, $03, $02                  ; $835D unread
loc_1C_8365:
	lda $6802                   ; $8365  ; (not seen executing)
	clc                         ; $8368  ; (not seen executing)
	sbc dat_1C_835D,y           ; $8369  ; (not seen executing)
	cmp #$0C                    ; $836C  ; (not seen executing)
	bcs loc_1C_8372             ; $836E  ; (not seen executing)
	lda #$0C                    ; $8370  ; (not seen executing)
loc_1C_8372:
	sta $6802                   ; $8372  ; (not seen executing)
	lda $6800                   ; $8375  ; (not seen executing)
	beq loc_1C_837D             ; $8378  ; (not seen executing)
	dec $6800                   ; $837A  ; (not seen executing)
loc_1C_837D:
	rts                         ; $837D  ; (not seen executing)
loc_1C_837E:
	lda $6804                   ; $837E  ; (not seen executing)
	sec                         ; $8381  ; (not seen executing)
	adc dat_1C_835D,y           ; $8382  ; (not seen executing)
	cmp #$C0                    ; $8385  ; (not seen executing)
	bcc loc_1C_838B             ; $8387  ; (not seen executing)
	lda #$C0                    ; $8389  ; (not seen executing)
loc_1C_838B:
	sta $6804                   ; $838B  ; (not seen executing)
	rts                         ; $838E  ; (not seen executing)
loc_1C_838F:
	lda $6804                   ; $838F  ; (not seen executing)
	clc                         ; $8392  ; (not seen executing)
	sbc dat_1C_835D,y           ; $8393  ; (not seen executing)
	cmp #$30                    ; $8396  ; (not seen executing)
	bcs loc_1C_839C             ; $8398  ; (not seen executing)
	lda #$30                    ; $839A  ; (not seen executing)
loc_1C_839C:
	sta $6804                   ; $839C  ; (not seen executing)
	rts                         ; $839F  ; (not seen executing)
loc_1C_83A0:
	inc $6806,x                 ; $83A0  ; (not seen executing)
	lda $6806,x                 ; $83A3  ; (not seen executing)
	lsr a                       ; $83A6  ; (not seen executing)
	lsr a                       ; $83A7  ; (not seen executing)
	lsr a                       ; $83A8  ; (not seen executing)
	lsr a                       ; $83A9  ; (not seen executing)
	sta $6800                   ; $83AA  ; (not seen executing)
	cmp #$04                    ; $83AD  ; (not seen executing)
	bne loc_1C_83E5             ; $83AF  ; (not seen executing)
	sta $98                     ; $83B1  ; (not seen executing)
	cpx #$00                    ; $83B3  ; (not seen executing)
	bne loc_1C_83D4             ; $83B5  ; (not seen executing)
	stx $25                     ; $83B7  ; (not seen executing)
	ldx $681C                   ; $83B9  ; (not seen executing)
	dec lives,x                 ; $83BC  ; (not seen executing)
	bmi loc_1C_83D5             ; $83BF  ; (not seen executing)
	ldx $25                     ; $83C1  ; (not seen executing)
	lda $6809                   ; $83C3  ; (not seen executing)
	pha                         ; $83C6  ; (not seen executing)
	jsr sub_1C_842C             ; $83C7  ; (not seen executing)
	pla                         ; $83CA  ; (not seen executing)
	sta $6809                   ; $83CB  ; (not seen executing)
	lda $98                     ; $83CE  ; (not seen executing)
	ora #$40                    ; $83D0  ; (not seen executing)
	sta $98                     ; $83D2  ; (not seen executing)
loc_1C_83D4:
	rts                         ; $83D4  ; (not seen executing)
loc_1C_83D5:
	ldx $25                     ; $83D5  ; (not seen executing)
	lda #$00                    ; $83D7  ; (not seen executing)
	sta $680E                   ; $83D9  ; (not seen executing)
	sta $86                     ; $83DC  ; (not seen executing)
	jsr sub_D853                ; $83DE  ; (not seen executing)
	jsr sub_D254                ; $83E1  ; (not seen executing)
loc_1C_83E4:
	rts                         ; $83E4  ; (not seen executing)
loc_1C_83E5:
	cpx #$00                    ; $83E5  ; (not seen executing)
	bne loc_1C_83E4             ; $83E7  ; (not seen executing)
	ldy #$0F                    ; $83E9  ; (not seen executing)
loc_1C_83EB:
	lda a:$00A0,y               ; $83EB  ; (not seen executing)
	bpl loc_1C_83F4             ; $83EE  ; (not seen executing)
	dey                         ; $83F0  ; (not seen executing)
	bpl loc_1C_83EB             ; $83F1  ; (not seen executing)
	rts                         ; $83F3  ; (not seen executing)
loc_1C_83F4:
	lda #$01                    ; $83F4  ; (not seen executing)
	jsr sub_1C_8479             ; $83F6  ; (not seen executing)
	lda $25                     ; $83F9  ; (not seen executing)
	clc                         ; $83FB  ; (not seen executing)
	adc $6802                   ; $83FC  ; (not seen executing)
	sta $04B0,y                 ; $83FF  ; (not seen executing)
	lda #$00                    ; $8402  ; (not seen executing)
	sta $0490,y                 ; $8404  ; (not seen executing)
	sta $0520,y                 ; $8407  ; (not seen executing)
	adc $26                     ; $840A  ; (not seen executing)
	bne loc_1C_842B             ; $840C  ; (not seen executing)
	lda $27                     ; $840E  ; (not seen executing)
	clc                         ; $8410  ; (not seen executing)
	adc $6804                   ; $8411  ; (not seen executing)
	sta $04F0,y                 ; $8414  ; (not seen executing)
	lda #$00                    ; $8417  ; (not seen executing)
	adc $28                     ; $8419  ; (not seen executing)
	bne loc_1C_842B             ; $841B  ; (not seen executing)
	lda $39                     ; $841D  ; (not seen executing)
	and #$01                    ; $841F  ; (not seen executing)
	ora #$83                    ; $8421  ; (not seen executing)
	sta a:$00A0,y               ; $8423  ; (not seen executing)
	lda #$07                    ; $8426  ; (not seen executing)
	sta $0480,y                 ; $8428  ; (not seen executing)
loc_1C_842B:
	rts                         ; $842B  ; (not seen executing)

sub_1C_842C:
	ldx #$00                    ; $842C  ; (not seen executing)
	stx $94                     ; $842E  ; (not seen executing)
	stx $93                     ; $8430  ; (not seen executing)
	ldx #$00                    ; $8432  ; (not seen executing)
	lda #$82                    ; $8434  ; (not seen executing)
	sta $98                     ; $8436  ; (not seen executing)
	lda #$00                    ; $8438  ; (not seen executing)
	sta $9A                     ; $843A  ; (not seen executing)
	lda #$05                    ; $843C  ; (not seen executing)
	sta $6800                   ; $843E  ; (not seen executing)
	lda #$80                    ; $8441  ; (not seen executing)
	sta $6806                   ; $8443  ; (not seen executing)
	lda #$00                    ; $8446  ; (not seen executing)
	sta $6808                   ; $8448  ; (not seen executing)
	sta $6809                   ; $844B  ; (not seen executing)
	lda #$80                    ; $844E  ; (not seen executing)
	sta $6802                   ; $8450  ; (not seen executing)
	lda #$B0                    ; $8453  ; (not seen executing)
	sta $6804                   ; $8455  ; (not seen executing)
	rts                         ; $8458  ; (not seen executing)
	.byte $82, $0B, $0B, $8E, $00, $02, $02, $03, $05, $08, $08, $00, $80, $20, $60, $00; $8459 unread
	.byte $00, $40, $40, $00, $00, $FF, $FF, $00, $20, $E8, $D7, $20, $94, $D3, $E6, $85; $8469 unread

sub_1C_8479:
	sta $D0                     ; $8479  ; (not seen executing)
	lda #$98                    ; $847B  ; (not seen executing)
	clc                         ; $847D  ; (not seen executing)
	adc $38                     ; $847E  ; (not seen executing)
	sta $25                     ; $8480  ; (not seen executing)
	lda #$9D                    ; $8482  ; (not seen executing)
	sta $26                     ; $8484  ; (not seen executing)
	lda ($25),y                 ; $8486  ; (not seen executing)
	sta $27                     ; $8488  ; (not seen executing)
	lda #$98                    ; $848A  ; (not seen executing)
	clc                         ; $848C  ; (not seen executing)
	adc $37                     ; $848D  ; (not seen executing)
	sta $25                     ; $848F  ; (not seen executing)
	lda ($25),y                 ; $8491  ; (not seen executing)
	sta $25                     ; $8493  ; (not seen executing)
	lda #$00                    ; $8495  ; (not seen executing)
	sta $26                     ; $8497  ; (not seen executing)
	sta $28                     ; $8499  ; (not seen executing)
loc_1C_849B:
	lda $25                     ; $849B  ; (not seen executing)
	cmp #$80                    ; $849D  ; (not seen executing)
	ror a                       ; $849F  ; (not seen executing)
	sta $25                     ; $84A0  ; (not seen executing)
	lda $27                     ; $84A2  ; (not seen executing)
	cmp #$80                    ; $84A4  ; (not seen executing)
	ror a                       ; $84A6  ; (not seen executing)
	sta $27                     ; $84A7  ; (not seen executing)
	dec $D0                     ; $84A9  ; (not seen executing)
	bpl loc_1C_849B             ; $84AB  ; (not seen executing)
	lda $25                     ; $84AD  ; (not seen executing)
	bpl loc_1C_84B3             ; $84AF  ; (not seen executing)
	dec $26                     ; $84B1  ; (not seen executing)
loc_1C_84B3:
	lda $27                     ; $84B3  ; (not seen executing)
	bpl loc_1C_84B9             ; $84B5  ; (not seen executing)
	dec $28                     ; $84B7  ; (not seen executing)
loc_1C_84B9:
	rts                         ; $84B9  ; (not seen executing)
loc_1C_84BA:
	rts                         ; $84BA  ; (not seen executing)

sub_1C_84BB:
	cpx #$00                    ; $84BB
	beq loc_1C_84C6             ; $84BD
	txa                         ; $84BF  ; (not seen executing)
	eor $39                     ; $84C0  ; (not seen executing)
	and #$01                    ; $84C2  ; (not seen executing)
	beq loc_1C_84BA             ; $84C4  ; (not seen executing)
loc_1C_84C6:
	lda $6804,x                 ; $84C6
	sta $53                     ; $84C9
	lda $6802,x                 ; $84CB
	sta $51                     ; $84CE
	lda $9A,x                   ; $84D0
	asl a                       ; $84D2
	tay                         ; $84D3
	lda dat_1C_94A5,y           ; $84D4
	sta $25                     ; $84D7
	lda dat_1C_94A5+1,y         ; $84D9
	sta $26                     ; $84DC
	lda $6800,x                 ; $84DE
	asl a                       ; $84E1
	tay                         ; $84E2
	lda $98,x                   ; $84E3
	jmp loc_1C_8A30             ; $84E5
	lda $8F                     ; $84E8
	clc                         ; $84EA
	adc #$02                    ; $84EB
	cmp #$10                    ; $84ED
	bcc loc_1C_84F3             ; $84EF
	sbc #$10                    ; $84F1
loc_1C_84F3:
	sta $8F                     ; $84F3
	tax                         ; $84F5
loc_1C_84F6:
	lda $32                     ; $84F6
	bne loc_1C_850B             ; $84F8
	lda $A0,x                   ; $84FA
	bpl loc_1C_8516             ; $84FC
	txa                         ; $84FE  ; (not seen executing)
	pha                         ; $84FF  ; (not seen executing)
	jsr sub_1C_8522             ; $8500  ; (not seen executing)
	pla                         ; $8503  ; (not seen executing)
	tax                         ; $8504  ; (not seen executing)
	pha                         ; $8505  ; (not seen executing)
	jsr sub_1C_8800             ; $8506  ; (not seen executing)
	pla                         ; $8509  ; (not seen executing)
	tax                         ; $850A  ; (not seen executing)
loc_1C_850B:
	lda $A0,x                   ; $850B  ; (not seen executing)
	bpl loc_1C_8516             ; $850D  ; (not seen executing)
	txa                         ; $850F  ; (not seen executing)
	pha                         ; $8510  ; (not seen executing)
	jsr sub_1C_872E             ; $8511  ; (not seen executing)
	pla                         ; $8514  ; (not seen executing)
	tax                         ; $8515  ; (not seen executing)
loc_1C_8516:
	inx                         ; $8516
	cpx #$10                    ; $8517
	bne loc_1C_851D             ; $8519
	ldx #$00                    ; $851B
loc_1C_851D:
	cpx $8F                     ; $851D
	bne loc_1C_84F6             ; $851F
	rts                         ; $8521

sub_1C_8522:
	lda $0480,x                 ; $8522  ; (not seen executing)
	asl a                       ; $8525  ; (not seen executing)
	tay                         ; $8526  ; (not seen executing)
	lda dat_1C_8534,y           ; $8527  ; (not seen executing)
	sta $25                     ; $852A  ; (not seen executing)
	lda dat_1C_8534+1,y         ; $852C  ; (not seen executing)
	sta $26                     ; $852F  ; (not seen executing)
	jmp ($0025)                 ; $8531  ; (not seen executing)
dat_1C_8534:
	.word loc_1C_8544, sub_1C_8557, loc_1C_85C8, loc_1C_862A, sub_1C_8557, sub_1C_8557, sub_1C_8557, loc_1C_871B
loc_1C_8544:
	lda $A0,x                   ; $8544  ; (not seen executing)
	ora #$20                    ; $8546  ; (not seen executing)
	sta $A0,x                   ; $8548  ; (not seen executing)
	inc $0490,x                 ; $854A  ; (not seen executing)
	lda $0490,x                 ; $854D  ; (not seen executing)
	cmp #$04                    ; $8550  ; (not seen executing)
	bne loc_1C_8556             ; $8552  ; (not seen executing)
	sta $A0,x                   ; $8554  ; (not seen executing)
loc_1C_8556:
	rts                         ; $8556  ; (not seen executing)

sub_1C_8557:
	lda $04B0,x                 ; $8557  ; (not seen executing)
	sta $25                     ; $855A  ; (not seen executing)
	lda $04F0,x                 ; $855C  ; (not seen executing)
	sta $26                     ; $855F  ; (not seen executing)
	jsr sub_1C_8570             ; $8561  ; (not seen executing)
	rts                         ; $8564  ; (not seen executing)
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00   ; $8565 unread

sub_1C_8570:
	lda $3A                     ; $8570  ; (not seen executing)
	beq loc_1C_85AA             ; $8572  ; (not seen executing)
	lda $25                     ; $8574  ; (not seen executing)
	clc                         ; $8576  ; (not seen executing)
	adc $62                     ; $8577  ; (not seen executing)
	tay                         ; $8579  ; (not seen executing)
	lda #$00                    ; $857A  ; (not seen executing)
	adc $0A                     ; $857C  ; (not seen executing)
	lsr a                       ; $857E  ; (not seen executing)
	bcs loc_1C_85AB             ; $857F  ; (not seen executing)
	tya                         ; $8581  ; (not seen executing)
	lsr a                       ; $8582  ; (not seen executing)
	lsr a                       ; $8583  ; (not seen executing)
	lsr a                       ; $8584  ; (not seen executing)
	sta $25                     ; $8585  ; (not seen executing)
	lda $26                     ; $8587  ; (not seen executing)
	ldy #$08                    ; $8589  ; (not seen executing)
	sty $26                     ; $858B  ; (not seen executing)
	clc                         ; $858D  ; (not seen executing)
	adc $60                     ; $858E  ; (not seen executing)
	bcs loc_1C_8596             ; $8590  ; (not seen executing)
	cmp #$F0                    ; $8592  ; (not seen executing)
	bcc loc_1C_859E             ; $8594  ; (not seen executing)
loc_1C_8596:
	sbc #$F0                    ; $8596  ; (not seen executing)
	cmp #$F0                    ; $8598  ; (not seen executing)
	bcc loc_1C_859E             ; $859A  ; (not seen executing)
	sbc #$F0                    ; $859C  ; (not seen executing)
loc_1C_859E:
	and #$F8                    ; $859E  ; (not seen executing)
	asl a                       ; $85A0  ; (not seen executing)
	rol $26                     ; $85A1  ; (not seen executing)
	asl a                       ; $85A3  ; (not seen executing)
	rol $26                     ; $85A4  ; (not seen executing)
	ora $25                     ; $85A6  ; (not seen executing)
	sta $25                     ; $85A8  ; (not seen executing)
loc_1C_85AA:
	rts                         ; $85AA  ; (not seen executing)
loc_1C_85AB:
	lda #$00                    ; $85AB  ; (not seen executing)
	sta $26                     ; $85AD  ; (not seen executing)
	rts                         ; $85AF  ; (not seen executing)
	.byte $E0, $20                                                ; $85B0 unread

sub_1C_85B2:
	iny                         ; $85B2  ; (not seen executing)
	cpy #$20                    ; $85B3  ; (not seen executing)
	bne loc_1C_85B9             ; $85B5  ; (not seen executing)
	ldy #$00                    ; $85B7  ; (not seen executing)
loc_1C_85B9:
	rts                         ; $85B9  ; (not seen executing)
loc_1C_85BA:
	dec $0520,x                 ; $85BA  ; (not seen executing)
	bpl loc_1C_85C4             ; $85BD  ; (not seen executing)
	lda #$F8                    ; $85BF  ; (not seen executing)
	sta $0510,x                 ; $85C1  ; (not seen executing)
loc_1C_85C4:
	rts                         ; $85C4  ; (not seen executing)
dat_1C_85C5:
	.byte $FA, $06, $00                                           ; $85C5 unread
loc_1C_85C8:
	jsr sub_1C_8557             ; $85C8  ; (not seen executing)
	lda $0520,x                 ; $85CB  ; (not seen executing)
	bpl loc_1C_85BA             ; $85CE  ; (not seen executing)
	ldy $0490,x                 ; $85D0  ; (not seen executing)
	cpy #$02                    ; $85D3  ; (not seen executing)
	bcs loc_1C_8614             ; $85D5  ; (not seen executing)
	lda #$00                    ; $85D7  ; (not seen executing)
	sta $D1                     ; $85D9  ; (not seen executing)
	ldy #$1F                    ; $85DB  ; (not seen executing)
loc_1C_85DD:
	lda a:$00B0,y               ; $85DD  ; (not seen executing)
	bpl loc_1C_8611             ; $85E0  ; (not seen executing)
	lda $06B0,y                 ; $85E2  ; (not seen executing)
	bmi loc_1C_8611             ; $85E5  ; (not seen executing)
	beq loc_1C_8611             ; $85E7  ; (not seen executing)
	lda $04F0,x                 ; $85E9  ; (not seen executing)
	sec                         ; $85EC  ; (not seen executing)
	sbc $0630,y                 ; $85ED  ; (not seen executing)
	bmi loc_1C_8611             ; $85F0  ; (not seen executing)
	sta $D0                     ; $85F2  ; (not seen executing)
	lda $0490,x                 ; $85F4  ; (not seen executing)
	bne loc_1C_8602             ; $85F7  ; (not seen executing)
	lda $04B0,x                 ; $85F9  ; (not seen executing)
	sec                         ; $85FC  ; (not seen executing)
	sbc $05B0,y                 ; $85FD  ; (not seen executing)
	bne loc_1C_8609             ; $8600  ; (not seen executing)
loc_1C_8602:
	lda $05B0,y                 ; $8602  ; (not seen executing)
	sec                         ; $8605  ; (not seen executing)
	sbc $04B0,x                 ; $8606  ; (not seen executing)
loc_1C_8609:
	bcc loc_1C_8611             ; $8609  ; (not seen executing)
	sbc $D0                     ; $860B  ; (not seen executing)
	cmp #$F8                    ; $860D  ; (not seen executing)
	bcs loc_1C_8615             ; $860F  ; (not seen executing)
loc_1C_8611:
	dey                         ; $8611  ; (not seen executing)
	bpl loc_1C_85DD             ; $8612  ; (not seen executing)
loc_1C_8614:
	rts                         ; $8614  ; (not seen executing)
loc_1C_8615:
	ldy $0490,x                 ; $8615  ; (not seen executing)
	lda dat_1C_85C5,y           ; $8618  ; (not seen executing)
	sta $04D0,x                 ; $861B  ; (not seen executing)
	inc $0490,x                 ; $861E  ; (not seen executing)
	inc $0490,x                 ; $8621  ; (not seen executing)
	lda #$FA                    ; $8624  ; (not seen executing)
	sta $0510,x                 ; $8626  ; (not seen executing)
	rts                         ; $8629  ; (not seen executing)
loc_1C_862A:
	jsr sub_1C_8557             ; $862A  ; (not seen executing)
	ldy $0520,x                 ; $862D  ; (not seen executing)
	bmi loc_1C_8637             ; $8630  ; (not seen executing)
	lda a:$00B0,y               ; $8632  ; (not seen executing)
	bmi loc_1C_8657             ; $8635  ; (not seen executing)
loc_1C_8637:
	ldy $97                     ; $8637  ; (not seen executing)
loc_1C_8639:
	lda a:$00B0,y               ; $8639  ; (not seen executing)
	bpl loc_1C_8645             ; $863C  ; (not seen executing)
	lda $06B0,y                 ; $863E  ; (not seen executing)
	bmi loc_1C_8645             ; $8641  ; (not seen executing)
	bne loc_1C_864D             ; $8643  ; (not seen executing)
loc_1C_8645:
	jsr sub_1C_85B2             ; $8645  ; (not seen executing)
	cpy $97                     ; $8648  ; (not seen executing)
	bne loc_1C_8639             ; $864A  ; (not seen executing)
	rts                         ; $864C  ; (not seen executing)
loc_1C_864D:
	tya                         ; $864D  ; (not seen executing)
	sta $0520,x                 ; $864E  ; (not seen executing)
	jsr sub_1C_85B2             ; $8651  ; (not seen executing)
	sty $97                     ; $8654  ; (not seen executing)
	tay                         ; $8656  ; (not seen executing)
loc_1C_8657:
	lda $04B0,x                 ; $8657  ; (not seen executing)
	sta $2D                     ; $865A  ; (not seen executing)
	lda $04F0,x                 ; $865C  ; (not seen executing)
	sta $2E                     ; $865F  ; (not seen executing)
	lda $0530,x                 ; $8661  ; (not seen executing)
	sta $2F                     ; $8664  ; (not seen executing)
	jsr sub_1C_8692             ; $8666  ; (not seen executing)
	sta $D0                     ; $8669  ; (not seen executing)
	ldy $94                     ; $866B  ; (not seen executing)
	lda dat_1C_868F,y           ; $866D  ; (not seen executing)
	beq loc_1C_867D             ; $8670  ; (not seen executing)
	tay                         ; $8672  ; (not seen executing)
	lda $D0                     ; $8673  ; (not seen executing)
loc_1C_8675:
	clc                         ; $8675  ; (not seen executing)
	adc $D0                     ; $8676  ; (not seen executing)
	dey                         ; $8678  ; (not seen executing)
	bne loc_1C_8675             ; $8679  ; (not seen executing)
	sta $D0                     ; $867B  ; (not seen executing)
loc_1C_867D:
	lda $0530,x                 ; $867D  ; (not seen executing)
	clc                         ; $8680  ; (not seen executing)
	adc $D0                     ; $8681  ; (not seen executing)
	sta $0530,x                 ; $8683  ; (not seen executing)
	txa                         ; $8686  ; (not seen executing)
	tay                         ; $8687  ; (not seen executing)
	lda $0530,x                 ; $8688  ; (not seen executing)
	jmp loc_D4F6                ; $868B  ; (not seen executing)
	.byte $60                                                     ; $868E unread
dat_1C_868F:
	.byte $00, $01, $04                                           ; $868F unread

sub_1C_8692:
	stx $34                     ; $8692  ; (not seen executing)
	lda $2F                     ; $8694  ; (not seen executing)
	jsr sub_1C_86DC             ; $8696  ; (not seen executing)
	lda $29                     ; $8699  ; (not seen executing)
	sta $2B                     ; $869B  ; (not seen executing)
	lda $2A                     ; $869D  ; (not seen executing)
	sta $2C                     ; $869F  ; (not seen executing)
	lda $2F                     ; $86A1  ; (not seen executing)
	sec                         ; $86A3  ; (not seen executing)
	sbc #$02                    ; $86A4  ; (not seen executing)
	jsr sub_1C_86DC             ; $86A6  ; (not seen executing)
	lda $2A                     ; $86A9  ; (not seen executing)
	cmp $2C                     ; $86AB  ; (not seen executing)
	bne loc_1C_86B5             ; $86AD  ; (not seen executing)
	lda $29                     ; $86AF  ; (not seen executing)
	cmp $2B                     ; $86B1  ; (not seen executing)
	beq loc_1C_86CD             ; $86B3  ; (not seen executing)
loc_1C_86B5:
	bcc loc_1C_86D7             ; $86B5  ; (not seen executing)
	lda $2F                     ; $86B7  ; (not seen executing)
	clc                         ; $86B9  ; (not seen executing)
	adc #$02                    ; $86BA  ; (not seen executing)
	jsr sub_1C_86DC             ; $86BC  ; (not seen executing)
	lda $2A                     ; $86BF  ; (not seen executing)
	cmp $2C                     ; $86C1  ; (not seen executing)
	bne loc_1C_86CB             ; $86C3  ; (not seen executing)
	lda $29                     ; $86C5  ; (not seen executing)
	cmp $2B                     ; $86C7  ; (not seen executing)
	beq loc_1C_86CD             ; $86C9  ; (not seen executing)
loc_1C_86CB:
	bcc loc_1C_86D2             ; $86CB  ; (not seen executing)
loc_1C_86CD:
	ldx $34                     ; $86CD  ; (not seen executing)
	lda #$00                    ; $86CF  ; (not seen executing)
	rts                         ; $86D1  ; (not seen executing)
loc_1C_86D2:
	ldx $34                     ; $86D2  ; (not seen executing)
	lda #$01                    ; $86D4  ; (not seen executing)
	rts                         ; $86D6  ; (not seen executing)
loc_1C_86D7:
	ldx $34                     ; $86D7  ; (not seen executing)
	lda #$FF                    ; $86D9  ; (not seen executing)
	rts                         ; $86DB  ; (not seen executing)

sub_1C_86DC:
	jsr sub_D408                ; $86DC  ; (not seen executing)
	lda $2D                     ; $86DF  ; (not seen executing)
	clc                         ; $86E1  ; (not seen executing)
	adc $26                     ; $86E2  ; (not seen executing)
	sec                         ; $86E4  ; (not seen executing)
	sbc $05B0,y                 ; $86E5  ; (not seen executing)
	bcs loc_1C_86EF             ; $86E8  ; (not seen executing)
	eor #$FF                    ; $86EA  ; (not seen executing)
	clc                         ; $86EC  ; (not seen executing)
	adc #$01                    ; $86ED  ; (not seen executing)
loc_1C_86EF:
	jsr sub_1C_9446             ; $86EF  ; (not seen executing)
	lda $25                     ; $86F2  ; (not seen executing)
	sta $29                     ; $86F4  ; (not seen executing)
	lda $26                     ; $86F6  ; (not seen executing)
	sta $2A                     ; $86F8  ; (not seen executing)
	lda $2E                     ; $86FA  ; (not seen executing)
	clc                         ; $86FC  ; (not seen executing)
	adc $28                     ; $86FD  ; (not seen executing)
	sec                         ; $86FF  ; (not seen executing)
	sbc $0630,y                 ; $8700  ; (not seen executing)
	bcs loc_1C_870A             ; $8703  ; (not seen executing)
	eor #$FF                    ; $8705  ; (not seen executing)
	clc                         ; $8707  ; (not seen executing)
	adc #$01                    ; $8708  ; (not seen executing)
loc_1C_870A:
	jsr sub_1C_9446             ; $870A  ; (not seen executing)
	clc                         ; $870D  ; (not seen executing)
	lda $29                     ; $870E  ; (not seen executing)
	adc $25                     ; $8710  ; (not seen executing)
	sta $29                     ; $8712  ; (not seen executing)
	lda $2A                     ; $8714  ; (not seen executing)
	adc $26                     ; $8716  ; (not seen executing)
	sta $2A                     ; $8718  ; (not seen executing)
	rts                         ; $871A  ; (not seen executing)
loc_1C_871B:
	inc $0520,x                 ; $871B  ; (not seen executing)
	lda $0520,x                 ; $871E  ; (not seen executing)
	cmp #$08                    ; $8721  ; (not seen executing)
	beq loc_1C_872A             ; $8723  ; (not seen executing)
	lsr a                       ; $8725  ; (not seen executing)
	sta $0490,x                 ; $8726  ; (not seen executing)
	rts                         ; $8729  ; (not seen executing)
loc_1C_872A:
	lsr $A0,x                   ; $872A  ; (not seen executing)
	rts                         ; $872C  ; (not seen executing)
loc_1C_872D:
	rts                         ; $872D  ; (not seen executing)

sub_1C_872E:
	txa                         ; $872E  ; (not seen executing)
	eor $39                     ; $872F  ; (not seen executing)
	lsr a                       ; $8731  ; (not seen executing)
	bcc loc_1C_872D             ; $8732  ; (not seen executing)
	lda $04F0,x                 ; $8734  ; (not seen executing)
	sta $53                     ; $8737  ; (not seen executing)
	lda $04B0,x                 ; $8739  ; (not seen executing)
	sta $51                     ; $873C  ; (not seen executing)
	lda $0480,x                 ; $873E  ; (not seen executing)
	asl a                       ; $8741  ; (not seen executing)
	tay                         ; $8742  ; (not seen executing)
	lda dat_1C_94BF,y           ; $8743  ; (not seen executing)
	sta $25                     ; $8746  ; (not seen executing)
	lda dat_1C_94C0,y           ; $8748  ; (not seen executing)
	sta $26                     ; $874B  ; (not seen executing)
	lda $0490,x                 ; $874D  ; (not seen executing)
	asl a                       ; $8750  ; (not seen executing)
	tay                         ; $8751  ; (not seen executing)
	lda $A0,x                   ; $8752  ; (not seen executing)
	jmp loc_1C_8A30             ; $8754  ; (not seen executing)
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

sub_1C_8800:
	lda $A0,x                   ; $8800  ; (not seen executing)
	asl a                       ; $8802  ; (not seen executing)
	asl a                       ; $8803  ; (not seen executing)
	bmi loc_1C_8849             ; $8804  ; (not seen executing)
	asl a                       ; $8806  ; (not seen executing)
	bmi loc_1C_882F             ; $8807  ; (not seen executing)
	lda $04A0,x                 ; $8809  ; (not seen executing)
	adc $04C0,x                 ; $880C  ; (not seen executing)
	sta $04A0,x                 ; $880F  ; (not seen executing)
	lda $04B0,x                 ; $8812  ; (not seen executing)
	adc $04D0,x                 ; $8815  ; (not seen executing)
	sta $04B0,x                 ; $8818  ; (not seen executing)
	clc                         ; $881B  ; (not seen executing)
	adc #$07                    ; $881C  ; (not seen executing)
	cmp #$0E                    ; $881E  ; (not seen executing)
	bcc loc_1C_8850             ; $8820  ; (not seen executing)
	lda $04E0,x                 ; $8822  ; (not seen executing)
	clc                         ; $8825  ; (not seen executing)
	adc $0500,x                 ; $8826  ; (not seen executing)
	sta $04E0,x                 ; $8829  ; (not seen executing)
	jmp loc_1C_8840             ; $882C  ; (not seen executing)
loc_1C_882F:
	lda $04B0,x                 ; $882F  ; (not seen executing)
	adc $04D0,x                 ; $8832  ; (not seen executing)
	sta $04B0,x                 ; $8835  ; (not seen executing)
	clc                         ; $8838  ; (not seen executing)
	adc #$07                    ; $8839  ; (not seen executing)
	cmp #$0E                    ; $883B  ; (not seen executing)
	bcc loc_1C_8850             ; $883D  ; (not seen executing)
	clc                         ; $883F  ; (not seen executing)
loc_1C_8840:
	lda $04F0,x                 ; $8840  ; (not seen executing)
	adc $0510,x                 ; $8843  ; (not seen executing)
	sta $04F0,x                 ; $8846  ; (not seen executing)
loc_1C_8849:
	lda $04F0,x                 ; $8849  ; (not seen executing)
	cmp #$E0                    ; $884C  ; (not seen executing)
	bcc loc_1C_8852             ; $884E  ; (not seen executing)
loc_1C_8850:
	lsr $A0,x                   ; $8850  ; (not seen executing)
loc_1C_8852:
	rts                         ; $8852  ; (not seen executing)
	ldx #$00                    ; $8853
	lda $32                     ; $8855
	bne loc_1C_886F             ; $8857
loc_1C_8859:
	lda $B0,x                   ; $8859
	bpl loc_1C_886A             ; $885B
	txa                         ; $885D
	pha                         ; $885E
	jsr sub_1C_8894             ; $885F
	pla                         ; $8862
	tax                         ; $8863
	pha                         ; $8864
	jsr sub_1C_88C9             ; $8865
	pla                         ; $8868
	tax                         ; $8869
loc_1C_886A:
	inx                         ; $886A
	cpx #$20                    ; $886B
	bne loc_1C_8859             ; $886D
loc_1C_886F:
	lda $91                     ; $886F
	clc                         ; $8871
	adc #$04                    ; $8872
	cmp #$20                    ; $8874
	bcc loc_1C_887A             ; $8876
	sbc #$20                    ; $8878
loc_1C_887A:
	sta $91                     ; $887A
	tax                         ; $887C
loc_1C_887D:
	lda $B0,x                   ; $887D
	bpl loc_1C_8888             ; $887F
	txa                         ; $8881
	pha                         ; $8882
	jsr sub_1C_88A6             ; $8883
	pla                         ; $8886
	tax                         ; $8887
loc_1C_8888:
	inx                         ; $8888
	cpx #$20                    ; $8889
	bne loc_1C_888F             ; $888B
	ldx #$00                    ; $888D
loc_1C_888F:
	cpx $91                     ; $888F
	bne loc_1C_887D             ; $8891
	rts                         ; $8893

sub_1C_8894:
	lda $0550,x                 ; $8894
	asl a                       ; $8897
	tay                         ; $8898
	lda dat_1C_8A90,y           ; $8899
	sta $25                     ; $889C
	lda dat_1C_8A90+1,y         ; $889E
	sta $26                     ; $88A1
	jmp ($0025)                 ; $88A3

sub_1C_88A6:
	lda $0630,x                 ; $88A6
	sta $53                     ; $88A9
	lda $05B0,x                 ; $88AB
	sta $51                     ; $88AE
	lda $0550,x                 ; $88B0
	asl a                       ; $88B3
	tay                         ; $88B4
	lda dat_1C_950B,y           ; $88B5
	sta $25                     ; $88B8
	lda dat_1C_950B+1,y         ; $88BA
	sta $26                     ; $88BD
	lda $0570,x                 ; $88BF
	asl a                       ; $88C2
	tay                         ; $88C3
	lda $B0,x                   ; $88C4
	jmp loc_1C_8A30             ; $88C6

sub_1C_88C9:
	lda $B0,x                   ; $88C9
	asl a                       ; $88CB
	asl a                       ; $88CC
	bpl loc_1C_88D2             ; $88CD
	jmp loc_1C_8915             ; $88CF
loc_1C_88D2:
	asl a                       ; $88D2
	bmi loc_1C_88FB             ; $88D3
	lda $0590,x                 ; $88D5
	adc $05D0,x                 ; $88D8
	sta $0590,x                 ; $88DB
	lda $05B0,x                 ; $88DE
	adc $05F0,x                 ; $88E1
	sta $05B0,x                 ; $88E4
	clc                         ; $88E7
	adc #$07                    ; $88E8
	cmp #$0E                    ; $88EA
	bcc loc_1C_891C             ; $88EC
	lda $0610,x                 ; $88EE
	clc                         ; $88F1
	adc $0650,x                 ; $88F2
	sta $0610,x                 ; $88F5
	jmp loc_1C_890C             ; $88F8
loc_1C_88FB:
	lda $05B0,x                 ; $88FB
	adc $05F0,x                 ; $88FE
	sta $05B0,x                 ; $8901
	clc                         ; $8904
	adc #$07                    ; $8905
	cmp #$0E                    ; $8907
	bcc loc_1C_891C             ; $8909
	clc                         ; $890B
loc_1C_890C:
	lda $0630,x                 ; $890C
	adc $0670,x                 ; $890F
	sta $0630,x                 ; $8912
loc_1C_8915:
	lda $0630,x                 ; $8915
	cmp #$D0                    ; $8918
	bcc loc_1C_891E             ; $891A
loc_1C_891C:
	lsr $B0,x                   ; $891C  ; (not seen executing)
loc_1C_891E:
	rts                         ; $891E
	lda $92                     ; $891F
	clc                         ; $8921
	adc #$04                    ; $8922
	cmp #$20                    ; $8924
	bcc loc_1C_892A             ; $8926
	sbc #$20                    ; $8928
loc_1C_892A:
	sta $92                     ; $892A
	tax                         ; $892C
loc_1C_892D:
	lda $32                     ; $892D
	bne loc_1C_8943             ; $892F
	lda $7C00,x                 ; $8931
	bpl loc_1C_894F             ; $8934
	txa                         ; $8936  ; (not seen executing)
	pha                         ; $8937  ; (not seen executing)
	jsr sub_1C_895B             ; $8938  ; (not seen executing)
	pla                         ; $893B  ; (not seen executing)
	tax                         ; $893C  ; (not seen executing)
	pha                         ; $893D  ; (not seen executing)
	jsr sub_1C_89C9             ; $893E  ; (not seen executing)
	pla                         ; $8941  ; (not seen executing)
	tax                         ; $8942  ; (not seen executing)
loc_1C_8943:
	lda $7C00,x                 ; $8943  ; (not seen executing)
	bpl loc_1C_894F             ; $8946  ; (not seen executing)
	txa                         ; $8948  ; (not seen executing)
	pha                         ; $8949  ; (not seen executing)
	jsr sub_1C_898D             ; $894A  ; (not seen executing)
	pla                         ; $894D  ; (not seen executing)
	tax                         ; $894E  ; (not seen executing)
loc_1C_894F:
	inx                         ; $894F
	cpx #$20                    ; $8950
	bne loc_1C_8956             ; $8952
	ldx #$00                    ; $8954
loc_1C_8956:
	cpx $92                     ; $8956
	bne loc_1C_892D             ; $8958
	rts                         ; $895A

sub_1C_895B:
	lda $7C20,x                 ; $895B  ; (not seen executing)
	asl a                       ; $895E  ; (not seen executing)
	tay                         ; $895F  ; (not seen executing)
	lda dat_1C_896D,y           ; $8960  ; (not seen executing)
	sta $25                     ; $8963  ; (not seen executing)
	lda dat_1C_896D+1,y         ; $8965  ; (not seen executing)
	sta $26                     ; $8968  ; (not seen executing)
	jmp ($0025)                 ; $896A  ; (not seen executing)
dat_1C_896D:
	.word loc_1C_897F
	.byte $B1, $89, $B1, $89, $B1, $89, $B1, $89, $B1, $89, $B1, $89, $B1, $89, $B2, $89; $896F unread
loc_1C_897F:
	inc $7D60,x                 ; $897F  ; (not seen executing)
	lda $7D60,x                 ; $8982  ; (not seen executing)
	lsr a                       ; $8985  ; (not seen executing)
	lsr a                       ; $8986  ; (not seen executing)
	and #$03                    ; $8987  ; (not seen executing)
	sta $7C40,x                 ; $8989  ; (not seen executing)
	rts                         ; $898C  ; (not seen executing)

sub_1C_898D:
	lda $7C80,x                 ; $898D  ; (not seen executing)
	sta $53                     ; $8990  ; (not seen executing)
	lda $7D00,x                 ; $8992  ; (not seen executing)
	sta $51                     ; $8995  ; (not seen executing)
	lda $7C20,x                 ; $8997  ; (not seen executing)
	asl a                       ; $899A  ; (not seen executing)
	tay                         ; $899B  ; (not seen executing)
	lda dat_1C_95F0,y           ; $899C  ; (not seen executing)
	sta $25                     ; $899F  ; (not seen executing)
	lda dat_1C_95F1,y           ; $89A1  ; (not seen executing)
	sta $26                     ; $89A4  ; (not seen executing)
	lda $7C40,x                 ; $89A6  ; (not seen executing)
	asl a                       ; $89A9  ; (not seen executing)
	tay                         ; $89AA  ; (not seen executing)
	lda $7C00,x                 ; $89AB  ; (not seen executing)
	jmp loc_1C_8A30             ; $89AE  ; (not seen executing)
	.byte $60, $AE, $60, $7D, $B0, $11, $2E, $00, $7C, $C9, $00, $8D, $22, $68, $C9, $01; $89B1 unread
	.byte $85, $31, $C9, $01, $8D, $25, $68, $60                  ; $89C1 unread

sub_1C_89C9:
	lda $7C00,x                 ; $89C9  ; (not seen executing)
	asl a                       ; $89CC  ; (not seen executing)
	asl a                       ; $89CD  ; (not seen executing)
	bpl loc_1C_89D3             ; $89CE  ; (not seen executing)
	jmp loc_1C_8A16             ; $89D0  ; (not seen executing)
loc_1C_89D3:
	asl a                       ; $89D3  ; (not seen executing)
	bmi loc_1C_89FC             ; $89D4  ; (not seen executing)
	lda $7CE0,x                 ; $89D6  ; (not seen executing)
	adc $7D20,x                 ; $89D9  ; (not seen executing)
	sta $7CE0,x                 ; $89DC  ; (not seen executing)
	lda $7D00,x                 ; $89DF  ; (not seen executing)
	adc $7D40,x                 ; $89E2  ; (not seen executing)
	sta $7D00,x                 ; $89E5  ; (not seen executing)
	clc                         ; $89E8  ; (not seen executing)
	adc #$07                    ; $89E9  ; (not seen executing)
	cmp #$0E                    ; $89EB  ; (not seen executing)
	bcc loc_1C_8A1D             ; $89ED  ; (not seen executing)
	lda $7C60,x                 ; $89EF  ; (not seen executing)
	clc                         ; $89F2  ; (not seen executing)
	adc $7CA0,x                 ; $89F3  ; (not seen executing)
	sta $7C60,x                 ; $89F6  ; (not seen executing)
	jmp loc_1C_8A0D             ; $89F9  ; (not seen executing)
loc_1C_89FC:
	lda $7D00,x                 ; $89FC  ; (not seen executing)
	adc $7D40,x                 ; $89FF  ; (not seen executing)
	sta $7D00,x                 ; $8A02  ; (not seen executing)
	clc                         ; $8A05  ; (not seen executing)
	adc #$08                    ; $8A06  ; (not seen executing)
	cmp #$10                    ; $8A08  ; (not seen executing)
	bcc loc_1C_8A1D             ; $8A0A  ; (not seen executing)
	clc                         ; $8A0C  ; (not seen executing)
loc_1C_8A0D:
	lda $7C80,x                 ; $8A0D  ; (not seen executing)
	adc $7CC0,x                 ; $8A10  ; (not seen executing)
	sta $7C80,x                 ; $8A13  ; (not seen executing)
loc_1C_8A16:
	lda $7C80,x                 ; $8A16  ; (not seen executing)
	cmp #$D0                    ; $8A19  ; (not seen executing)
	bcc loc_1C_8A20             ; $8A1B  ; (not seen executing)
loc_1C_8A1D:
	lsr $7C00,x                 ; $8A1D  ; (not seen executing)
loc_1C_8A20:
	rts                         ; $8A20  ; (not seen executing)
	.byte $18, $7D, $10, $07, $9D, $10, $07, $49, $03, $B0, $03, $2C, $44, $DD, $60; $8A21 unread
loc_1C_8A30:
	and #$03                    ; $8A30
	tax                         ; $8A32
	lda dat_1C_8A44,x           ; $8A33
	sta $36                     ; $8A36
	lda ($25),y                 ; $8A38
	sta $16                     ; $8A3A
	iny                         ; $8A3C
	lda ($25),y                 ; $8A3D
	sta $17                     ; $8A3F
	jmp loc_F7EB                ; $8A41
dat_1C_8A44:
	.byte $00                                                     ; $8A44 unread
	.byte $01, $02, $03                                           ; $8A45 read
	.byte $00, $01, $02, $03, $00, $01, $02, $03, $00, $01, $02, $03; $8A48 unread
loc_1C_8A54:
	clc                         ; $8A54  ; (not seen executing)
	adc $05D0,x                 ; $8A55  ; (not seen executing)
	sta $05D0,x                 ; $8A58  ; (not seen executing)
	bcc loc_1C_8A60             ; $8A5B  ; (not seen executing)
	inc $05F0,x                 ; $8A5D  ; (not seen executing)
loc_1C_8A60:
	rts                         ; $8A60  ; (not seen executing)
loc_1C_8A61:
	sta $D0                     ; $8A61  ; (not seen executing)
	lda $05D0,x                 ; $8A63  ; (not seen executing)
	sec                         ; $8A66  ; (not seen executing)
	sbc $D0                     ; $8A67  ; (not seen executing)
	sta $05D0,x                 ; $8A69  ; (not seen executing)
	bcs loc_1C_8A71             ; $8A6C  ; (not seen executing)
	dec $05F0,x                 ; $8A6E  ; (not seen executing)
loc_1C_8A71:
	rts                         ; $8A71  ; (not seen executing)
loc_1C_8A72:
	clc                         ; $8A72  ; (not seen executing)
	adc $0650,x                 ; $8A73  ; (not seen executing)
	sta $0650,x                 ; $8A76  ; (not seen executing)
	bcc loc_1C_8A7E             ; $8A79  ; (not seen executing)
	inc $0670,x                 ; $8A7B  ; (not seen executing)
loc_1C_8A7E:
	rts                         ; $8A7E  ; (not seen executing)

sub_1C_8A7F:
	sta $33                     ; $8A7F  ; (not seen executing)
	lda $0650,x                 ; $8A81  ; (not seen executing)
	sec                         ; $8A84  ; (not seen executing)
	sbc $33                     ; $8A85  ; (not seen executing)
	sta $0650,x                 ; $8A87  ; (not seen executing)
	bcs loc_1C_8A8F             ; $8A8A  ; (not seen executing)
	dec $0670,x                 ; $8A8C  ; (not seen executing)
loc_1C_8A8F:
	rts                         ; $8A8F  ; (not seen executing)
dat_1C_8A90:
	.word loc_1C_8AE4, loc_1C_8B67, loc_1C_8B8F, loc_1C_8B9A, loc_1C_8D76, loc_1C_8DA9, loc_1C_8DB6, loc_1C_8DEF
	.word loc_1C_8AE4, loc_1C_8AE4, loc_1C_8AE4, loc_1C_8DF7, loc_1C_8E7E, loc_1C_8EC5, loc_1C_8FC0, loc_1C_90E7
	.word loc_1C_922B, loc_1C_8AE4, loc_1C_8AE4, loc_1C_8AE4, loc_1C_8AE4, loc_1C_8AE4, loc_1C_8AE4, loc_1C_8AE4
	.word loc_1C_8AE4, loc_1C_8AE4, loc_1C_8AE4, loc_1C_8AE4, loc_1C_8AE4, loc_1C_8AE4, loc_1C_8AE4, loc_1C_8AE4
	.word loc_1C_8CA4, loc_1C_8D03, loc_CA11, loc_CA11, loc_CA11, loc_1C_8D41, loc_1C_8D66, loc_1C_8D50
	.word loc_CA11
	.byte $AE, $9E                                                ; $8AE2 unread
loc_1C_8AE4:
	lda #$33                    ; $8AE4  ; (not seen executing)
	jsr sub_1C_8B39             ; $8AE6  ; (not seen executing)
	ldy $0730,x                 ; $8AE9  ; (not seen executing)
	beq loc_1C_8B06             ; $8AEC  ; (not seen executing)
	dey                         ; $8AEE  ; (not seen executing)
	beq loc_1C_8B16             ; $8AEF  ; (not seen executing)
	lda $0630,x                 ; $8AF1  ; (not seen executing)
	sec                         ; $8AF4  ; (not seen executing)
	sbc $0710,x                 ; $8AF5  ; (not seen executing)
	bne loc_1C_8B01             ; $8AF8  ; (not seen executing)
	sta $05F0,x                 ; $8AFA  ; (not seen executing)
	dec $0730,x                 ; $8AFD  ; (not seen executing)
	rts                         ; $8B00  ; (not seen executing)
loc_1C_8B01:
	lda #$40                    ; $8B01  ; (not seen executing)
	jmp loc_1C_8A72             ; $8B03  ; (not seen executing)
loc_1C_8B06:
	inc $0730,x                 ; $8B06  ; (not seen executing)
	lda $05B0,x                 ; $8B09  ; (not seen executing)
	bmi loc_1C_8B12             ; $8B0C  ; (not seen executing)
	dec $06F0,x                 ; $8B0E  ; (not seen executing)
	rts                         ; $8B11  ; (not seen executing)
loc_1C_8B12:
	inc $06F0,x                 ; $8B12  ; (not seen executing)
	rts                         ; $8B15  ; (not seen executing)
loc_1C_8B16:
	lda $0630,x                 ; $8B16  ; (not seen executing)
	cmp #$40                    ; $8B19  ; (not seen executing)
	beq loc_1C_8B21             ; $8B1B  ; (not seen executing)
	cmp #$A0                    ; $8B1D  ; (not seen executing)
	bne loc_1C_8B38             ; $8B1F  ; (not seen executing)
loc_1C_8B21:
	sta $0710,x                 ; $8B21  ; (not seen executing)
	inc $0730,x                 ; $8B24  ; (not seen executing)
	lda #$FC                    ; $8B27  ; (not seen executing)
	sta $0670,x                 ; $8B29  ; (not seen executing)
	lda #$00                    ; $8B2C  ; (not seen executing)
	sec                         ; $8B2E  ; (not seen executing)
	sbc $06F0,x                 ; $8B2F  ; (not seen executing)
	sta $06F0,x                 ; $8B32  ; (not seen executing)
	sta $05F0,x                 ; $8B35  ; (not seen executing)
loc_1C_8B38:
	rts                         ; $8B38  ; (not seen executing)

sub_1C_8B39:
	pha                         ; $8B39
	lsr a                       ; $8B3A
	lsr a                       ; $8B3B
	lsr a                       ; $8B3C
	lsr a                       ; $8B3D
	sta $D0                     ; $8B3E
	pla                         ; $8B40
	and #$0F                    ; $8B41
	sec                         ; $8B43
	sbc $0690,x                 ; $8B44
	bne loc_1C_8B63             ; $8B47
	sta $0690,x                 ; $8B49
	lda $D0                     ; $8B4C
	sec                         ; $8B4E
	sbc $0570,x                 ; $8B4F
	bne loc_1C_8B5A             ; $8B52
	sta $0570,x                 ; $8B54
	lda #$01                    ; $8B57
	rts                         ; $8B59
loc_1C_8B5A:
	inc $0570,x                 ; $8B5A
	lda $0570,x                 ; $8B5D
	cmp $D0                     ; $8B60
	rts                         ; $8B62
loc_1C_8B63:
	inc $0690,x                 ; $8B63
	rts                         ; $8B66
loc_1C_8B67:
	lda #$34                    ; $8B67  ; (not seen executing)
	jsr sub_1C_8B39             ; $8B69  ; (not seen executing)
	lda $05F0,x                 ; $8B6C  ; (not seen executing)
	bne loc_1C_8B8E             ; $8B6F  ; (not seen executing)
	lda $0630,x                 ; $8B71  ; (not seen executing)
	cmp #$A0                    ; $8B74  ; (not seen executing)
	bcc loc_1C_8B8E             ; $8B76  ; (not seen executing)
	lda #$00                    ; $8B78  ; (not seen executing)
	sec                         ; $8B7A  ; (not seen executing)
	sbc $0670,x                 ; $8B7B  ; (not seen executing)
	sta $0670,x                 ; $8B7E  ; (not seen executing)
	ldy $05B0,x                 ; $8B81  ; (not seen executing)
	bpl loc_1C_8B8B             ; $8B84  ; (not seen executing)
	eor #$FF                    ; $8B86  ; (not seen executing)
	clc                         ; $8B88  ; (not seen executing)
	adc #$01                    ; $8B89  ; (not seen executing)
loc_1C_8B8B:
	sta $05F0,x                 ; $8B8B  ; (not seen executing)
loc_1C_8B8E:
	rts                         ; $8B8E  ; (not seen executing)
loc_1C_8B8F:
	lda #$34                    ; $8B8F
	jsr sub_1C_8B39             ; $8B91
	lda $05F0,x                 ; $8B94
	bne loc_1C_8B99             ; $8B97
loc_1C_8B99:
	rts                         ; $8B99
loc_1C_8B9A:
	lda $05F0,x                 ; $8B9A  ; (not seen executing)
	beq loc_1C_8BBE             ; $8B9D  ; (not seen executing)
	lda #$71                    ; $8B9F  ; (not seen executing)
	jsr sub_1C_8B39             ; $8BA1  ; (not seen executing)
	inc $06F0,x                 ; $8BA4  ; (not seen executing)
	lda $06F0,x                 ; $8BA7  ; (not seen executing)
	and #$1F                    ; $8BAA  ; (not seen executing)
	bne loc_1C_8BB1             ; $8BAC  ; (not seen executing)
	jsr sub_1C_8BCB             ; $8BAE  ; (not seen executing)
loc_1C_8BB1:
	lda #$20                    ; $8BB1  ; (not seen executing)
	ldy $05F0,x                 ; $8BB3  ; (not seen executing)
	bmi loc_1C_8BBB             ; $8BB6  ; (not seen executing)
	jmp loc_1C_8A54             ; $8BB8  ; (not seen executing)
loc_1C_8BBB:
	jmp loc_1C_8A61             ; $8BBB  ; (not seen executing)
loc_1C_8BBE:
	lda $05B0,x                 ; $8BBE  ; (not seen executing)
	bmi loc_1C_8BC7             ; $8BC1  ; (not seen executing)
	inc $05F0,x                 ; $8BC3  ; (not seen executing)
	rts                         ; $8BC6  ; (not seen executing)
loc_1C_8BC7:
	dec $05F0,x                 ; $8BC7  ; (not seen executing)
loc_1C_8BCA:
	rts                         ; $8BCA  ; (not seen executing)

sub_1C_8BCB:
	lda #$03                    ; $8BCB  ; (not seen executing)
	jsr sub_DD72                ; $8BCD  ; (not seen executing)
	bmi loc_1C_8BCA             ; $8BD0  ; (not seen executing)
	lda #$00                    ; $8BD2  ; (not seen executing)
	jsr sub_1C_8C52             ; $8BD4  ; (not seen executing)
	beq loc_1C_8BCA             ; $8BD7  ; (not seen executing)
	lda $25                     ; $8BD9  ; (not seen executing)
	sta $29                     ; $8BDB  ; (not seen executing)
	lda $26                     ; $8BDD  ; (not seen executing)
	sta $2A                     ; $8BDF  ; (not seen executing)
	lda $27                     ; $8BE1  ; (not seen executing)
	sta $2B                     ; $8BE3  ; (not seen executing)
	lda $28                     ; $8BE5  ; (not seen executing)
	sta $2C                     ; $8BE7  ; (not seen executing)
	jsr sub_1C_8C41             ; $8BE9  ; (not seen executing)
	jsr sub_1C_8C41             ; $8BEC  ; (not seen executing)
	ldy $6901                   ; $8BEF  ; (not seen executing)
	jsr sub_DD8C                ; $8BF2  ; (not seen executing)
	jsr sub_DDA1                ; $8BF5  ; (not seen executing)
	ldy $6902                   ; $8BF8  ; (not seen executing)
	lda $25                     ; $8BFB  ; (not seen executing)
	clc                         ; $8BFD  ; (not seen executing)
	adc $2B                     ; $8BFE  ; (not seen executing)
	sta $7D20,y                 ; $8C00  ; (not seen executing)
	lda $26                     ; $8C03  ; (not seen executing)
	adc $2C                     ; $8C05  ; (not seen executing)
	sta $7D40,y                 ; $8C07  ; (not seen executing)
	lda $27                     ; $8C0A  ; (not seen executing)
	sec                         ; $8C0C  ; (not seen executing)
	sbc $29                     ; $8C0D  ; (not seen executing)
	sta $7CA0,y                 ; $8C0F  ; (not seen executing)
	lda $28                     ; $8C12  ; (not seen executing)
	sbc $2A                     ; $8C14  ; (not seen executing)
	sta $7CC0,y                 ; $8C16  ; (not seen executing)
	jsr sub_DDA1                ; $8C19  ; (not seen executing)
	ldy $6903                   ; $8C1C  ; (not seen executing)
	lda $25                     ; $8C1F  ; (not seen executing)
	sec                         ; $8C21  ; (not seen executing)
	sbc $2B                     ; $8C22  ; (not seen executing)
	sta $7D20,y                 ; $8C24  ; (not seen executing)
	lda $26                     ; $8C27  ; (not seen executing)
	sbc $2C                     ; $8C29  ; (not seen executing)
	sta $7D40,y                 ; $8C2B  ; (not seen executing)
	lda $27                     ; $8C2E  ; (not seen executing)
	clc                         ; $8C30  ; (not seen executing)
	adc $29                     ; $8C31  ; (not seen executing)
	sta $7CA0,y                 ; $8C33  ; (not seen executing)
	lda $28                     ; $8C36  ; (not seen executing)
	adc $2A                     ; $8C38  ; (not seen executing)
	sta $7CC0,y                 ; $8C3A  ; (not seen executing)
	jsr sub_DDA1                ; $8C3D  ; (not seen executing)
	rts                         ; $8C40  ; (not seen executing)

sub_1C_8C41:
	lda $2A                     ; $8C41  ; (not seen executing)
	cmp #$80                    ; $8C43  ; (not seen executing)
	ror $2A                     ; $8C45  ; (not seen executing)
	ror $29                     ; $8C47  ; (not seen executing)
	lda $2C                     ; $8C49  ; (not seen executing)
	cmp #$80                    ; $8C4B  ; (not seen executing)
	ror $2C                     ; $8C4D  ; (not seen executing)
	ror $2B                     ; $8C4F  ; (not seen executing)
	rts                         ; $8C51  ; (not seen executing)

sub_1C_8C52:
	sta $D0                     ; $8C52  ; (not seen executing)
	lda $6804                   ; $8C54  ; (not seen executing)
	sec                         ; $8C57  ; (not seen executing)
	sbc $0630,x                 ; $8C58  ; (not seen executing)
	sta $27                     ; $8C5B  ; (not seen executing)
	lda #$00                    ; $8C5D  ; (not seen executing)
	sbc #$00                    ; $8C5F  ; (not seen executing)
	sta $28                     ; $8C61  ; (not seen executing)
	lda $6802                   ; $8C63  ; (not seen executing)
	sec                         ; $8C66  ; (not seen executing)
	sbc $05B0,x                 ; $8C67  ; (not seen executing)
	sta $25                     ; $8C6A  ; (not seen executing)
	lda #$00                    ; $8C6C  ; (not seen executing)
	sbc #$00                    ; $8C6E  ; (not seen executing)
	sta $26                     ; $8C70  ; (not seen executing)
	ora $25                     ; $8C72  ; (not seen executing)
	ora $27                     ; $8C74  ; (not seen executing)
	ora $28                     ; $8C76  ; (not seen executing)
	bne loc_1C_8C7B             ; $8C78  ; (not seen executing)
	rts                         ; $8C7A  ; (not seen executing)
loc_1C_8C7B:
	asl $25                     ; $8C7B  ; (not seen executing)
	rol $26                     ; $8C7D  ; (not seen executing)
	asl $27                     ; $8C7F  ; (not seen executing)
	rol $28                     ; $8C81  ; (not seen executing)
	lda $26                     ; $8C83  ; (not seen executing)
	sec                         ; $8C85  ; (not seen executing)
	sbc #$01                    ; $8C86  ; (not seen executing)
	cmp #$FE                    ; $8C88  ; (not seen executing)
	bcc loc_1C_8C95             ; $8C8A  ; (not seen executing)
	lda $28                     ; $8C8C  ; (not seen executing)
	sec                         ; $8C8E  ; (not seen executing)
	sbc #$01                    ; $8C8F  ; (not seen executing)
	cmp #$FE                    ; $8C91  ; (not seen executing)
	bcs loc_1C_8C7B             ; $8C93  ; (not seen executing)
loc_1C_8C95:
	asl $25                     ; $8C95  ; (not seen executing)
	rol $26                     ; $8C97  ; (not seen executing)
	asl $27                     ; $8C99  ; (not seen executing)
	rol $28                     ; $8C9B  ; (not seen executing)
	dec $D0                     ; $8C9D  ; (not seen executing)
	bpl loc_1C_8C95             ; $8C9F  ; (not seen executing)
	lda #$01                    ; $8CA1  ; (not seen executing)
	rts                         ; $8CA3  ; (not seen executing)
loc_1C_8CA4:
	lda #$41                    ; $8CA4  ; (not seen executing)
	jsr sub_1C_8B39             ; $8CA6  ; (not seen executing)
	bne loc_1C_8CB0             ; $8CA9  ; (not seen executing)
	lsr $B0,x                   ; $8CAB  ; (not seen executing)
	jmp loc_DD43                ; $8CAD  ; (not seen executing)
loc_1C_8CB0:
	rts                         ; $8CB0  ; (not seen executing)
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8CB1 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8CC1 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8CD1 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8CE1 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8CF1 unread
loc_1C_8D00:
	lsr $B0,x                   ; $8D00  ; (not seen executing)
	rts                         ; $8D02  ; (not seen executing)
loc_1C_8D03:
	dec $0690,x                 ; $8D03  ; (not seen executing)
	beq loc_1C_8D00             ; $8D06  ; (not seen executing)
	lda $0710,x                 ; $8D08  ; (not seen executing)
	clc                         ; $8D0B  ; (not seen executing)
	adc $06F0,x                 ; $8D0C  ; (not seen executing)
	sta $0710,x                 ; $8D0F  ; (not seen executing)
	ldy #$0C                    ; $8D12  ; (not seen executing)
	jsr sub_D4DB                ; $8D14  ; (not seen executing)
	jsr sub_DB65                ; $8D17  ; (not seen executing)
	bmi loc_1C_8D00             ; $8D1A  ; (not seen executing)
	lda $B0,x                   ; $8D1C  ; (not seen executing)
	ora #$20                    ; $8D1E  ; (not seen executing)
	sta a:$00B0,y               ; $8D20  ; (not seen executing)
	lda $0730,x                 ; $8D23  ; (not seen executing)
	sta $0550,y                 ; $8D26  ; (not seen executing)
	lda #$00                    ; $8D29  ; (not seen executing)
	sta $0570,y                 ; $8D2B  ; (not seen executing)
	sta $0690,y                 ; $8D2E  ; (not seen executing)
	sta $06B0,y                 ; $8D31  ; (not seen executing)
	lda $05B0,x                 ; $8D34  ; (not seen executing)
	sta $05B0,y                 ; $8D37  ; (not seen executing)
	lda $0630,x                 ; $8D3A  ; (not seen executing)
	sta $0630,y                 ; $8D3D  ; (not seen executing)
	rts                         ; $8D40  ; (not seen executing)
loc_1C_8D41:
	lda $0630,x                 ; $8D41  ; (not seen executing)
	cmp #$D0                    ; $8D44  ; (not seen executing)
	bcc loc_1C_8D66             ; $8D46  ; (not seen executing)
	lda #$00                    ; $8D48  ; (not seen executing)
	sta $680F                   ; $8D4A  ; (not seen executing)
	sta $B0,x                   ; $8D4D  ; (not seen executing)
	rts                         ; $8D4F  ; (not seen executing)
loc_1C_8D50:
	lda $39                     ; $8D50  ; (not seen executing)
	and #$3F                    ; $8D52  ; (not seen executing)
	bne loc_1C_8D5B             ; $8D54  ; (not seen executing)
	lda #$41                    ; $8D56  ; (not seen executing)
	jsr sub_1C_8B39             ; $8D58  ; (not seen executing)
loc_1C_8D5B:
	jmp loc_1C_8D66             ; $8D5B  ; (not seen executing)
	.byte $40, $40, $30, $30, $30, $30, $40, $40                  ; $8D5E unread
loc_1C_8D66:
	lda $05B0,x                 ; $8D66  ; (not seen executing)
	cmp $06F0,x                 ; $8D69  ; (not seen executing)
	lda #$10                    ; $8D6C  ; (not seen executing)
	bcs loc_1C_8D73             ; $8D6E  ; (not seen executing)
	jmp loc_1C_8A54             ; $8D70  ; (not seen executing)
loc_1C_8D73:
	jmp loc_1C_8A61             ; $8D73  ; (not seen executing)
loc_1C_8D76:
	lda $0730,x                 ; $8D76  ; (not seen executing)
	bne loc_1C_8D8D             ; $8D79  ; (not seen executing)
	inc $0730,x                 ; $8D7B  ; (not seen executing)
	lda $05B0,x                 ; $8D7E  ; (not seen executing)
	bmi loc_1C_8D88             ; $8D81  ; (not seen executing)
	lda #$00                    ; $8D83  ; (not seen executing)
	jmp loc_1C_8D88             ; $8D85  ; (not seen executing)
loc_1C_8D88:
	lda #$01                    ; $8D88  ; (not seen executing)
	sta $0570,x                 ; $8D8A  ; (not seen executing)
loc_1C_8D8D:
	lda $05B0,x                 ; $8D8D  ; (not seen executing)
	cmp #$80                    ; $8D90  ; (not seen executing)
	bcs loc_1C_8D9E             ; $8D92  ; (not seen executing)
	lda #$20                    ; $8D94  ; (not seen executing)
	jsr loc_1C_8A54             ; $8D96  ; (not seen executing)
	lda #$00                    ; $8D99  ; (not seen executing)
	jmp loc_1C_8DA5             ; $8D9B  ; (not seen executing)
loc_1C_8D9E:
	lda #$20                    ; $8D9E  ; (not seen executing)
	jsr loc_1C_8A61             ; $8DA0  ; (not seen executing)
	lda #$01                    ; $8DA3  ; (not seen executing)
loc_1C_8DA5:
	sta $0570,x                 ; $8DA5  ; (not seen executing)
	rts                         ; $8DA8  ; (not seen executing)
loc_1C_8DA9:
	lda $0630,x                 ; $8DA9  ; (not seen executing)
	cmp #$30                    ; $8DAC  ; (not seen executing)
	bcc loc_1C_8DB5             ; $8DAE  ; (not seen executing)
	lda #$20                    ; $8DB0  ; (not seen executing)
	jsr loc_1C_8A72             ; $8DB2  ; (not seen executing)
loc_1C_8DB5:
	rts                         ; $8DB5  ; (not seen executing)
loc_1C_8DB6:
	inc $06F0,x                 ; $8DB6  ; (not seen executing)
	lda $06F0,x                 ; $8DB9  ; (not seen executing)
	and #$07                    ; $8DBC  ; (not seen executing)
	bne loc_1C_8DEA             ; $8DBE  ; (not seen executing)
	lda $05F0,x                 ; $8DC0  ; (not seen executing)
	cmp #$80                    ; $8DC3  ; (not seen executing)
	ror $05F0,x                 ; $8DC5  ; (not seen executing)
	ror $05D0,x                 ; $8DC8  ; (not seen executing)
	lda $0670,x                 ; $8DCB  ; (not seen executing)
	cmp #$80                    ; $8DCE  ; (not seen executing)
	ror $0670,x                 ; $8DD0  ; (not seen executing)
	ror $0650,x                 ; $8DD3  ; (not seen executing)
	dec $0710,x                 ; $8DD6  ; (not seen executing)
	bne loc_1C_8DEA             ; $8DD9  ; (not seen executing)
	lda #$01                    ; $8DDB  ; (not seen executing)
	jsr sub_1C_8C52             ; $8DDD  ; (not seen executing)
	beq loc_1C_8DEA             ; $8DE0  ; (not seen executing)
	jsr sub_1C_9E98             ; $8DE2  ; (not seen executing)
	lda #$08                    ; $8DE5  ; (not seen executing)
	sta $0710,x                 ; $8DE7  ; (not seen executing)
loc_1C_8DEA:
	lda #$33                    ; $8DEA  ; (not seen executing)
	jmp sub_1C_8B39             ; $8DEC  ; (not seen executing)
loc_1C_8DEF:
	dec $06F0,x                 ; $8DEF
	bne loc_1C_8DF6             ; $8DF2
	lsr $B0,x                   ; $8DF4
loc_1C_8DF6:
	rts                         ; $8DF6
loc_1C_8DF7:
	ldy $0730,x                 ; $8DF7  ; (not seen executing)
	beq loc_1C_8E03             ; $8DFA  ; (not seen executing)
	dey                         ; $8DFC  ; (not seen executing)
	beq loc_1C_8E14             ; $8DFD  ; (not seen executing)
	jsr sub_1C_8E55             ; $8DFF  ; (not seen executing)
	rts                         ; $8E02  ; (not seen executing)
loc_1C_8E03:
	lda $0630,x                 ; $8E03  ; (not seen executing)
	cmp $6804                   ; $8E06  ; (not seen executing)
	bcc loc_1C_8E13             ; $8E09  ; (not seen executing)
	lda #$00                    ; $8E0B  ; (not seen executing)
	sta $0670,x                 ; $8E0D  ; (not seen executing)
	inc $0730,x                 ; $8E10  ; (not seen executing)
loc_1C_8E13:
	rts                         ; $8E13  ; (not seen executing)
loc_1C_8E14:
	inc $06F0,x                 ; $8E14  ; (not seen executing)
	lda $06F0,x                 ; $8E17  ; (not seen executing)
	cmp #$80                    ; $8E1A  ; (not seen executing)
	bcc loc_1C_8E27             ; $8E1C  ; (not seen executing)
	lda #$00                    ; $8E1E  ; (not seen executing)
	sta $06F0,x                 ; $8E20  ; (not seen executing)
	inc $0730,x                 ; $8E23  ; (not seen executing)
	rts                         ; $8E26  ; (not seen executing)
loc_1C_8E27:
	jsr sub_1C_8E66             ; $8E27  ; (not seen executing)
	lda $39                     ; $8E2A  ; (not seen executing)
	and #$0F                    ; $8E2C  ; (not seen executing)
	bne loc_1C_8E54             ; $8E2E  ; (not seen executing)
	ldy #$02                    ; $8E30  ; (not seen executing)
	lda $0710,x                 ; $8E32  ; (not seen executing)
	jsr sub_D41F                ; $8E35  ; (not seen executing)
	jsr sub_DD63                ; $8E38  ; (not seen executing)
	bmi loc_1C_8E54             ; $8E3B  ; (not seen executing)
	jsr sub_DDA1                ; $8E3D  ; (not seen executing)
	lda $25                     ; $8E40  ; (not seen executing)
	sta $7D20,y                 ; $8E42  ; (not seen executing)
	lda $26                     ; $8E45  ; (not seen executing)
	sta $7D40,y                 ; $8E47  ; (not seen executing)
	lda $27                     ; $8E4A  ; (not seen executing)
	sta $7CA0,y                 ; $8E4C  ; (not seen executing)
	lda $28                     ; $8E4F  ; (not seen executing)
	sta $7CC0,y                 ; $8E51  ; (not seen executing)
loc_1C_8E54:
	rts                         ; $8E54  ; (not seen executing)

sub_1C_8E55:
	lda $05B0,x                 ; $8E55  ; (not seen executing)
	bmi loc_1C_8E60             ; $8E58  ; (not seen executing)
	lda #$FE                    ; $8E5A  ; (not seen executing)
	sta $05F0,x                 ; $8E5C  ; (not seen executing)
	rts                         ; $8E5F  ; (not seen executing)
loc_1C_8E60:
	lda #$02                    ; $8E60  ; (not seen executing)
	sta $05F0,x                 ; $8E62  ; (not seen executing)
	rts                         ; $8E65  ; (not seen executing)

sub_1C_8E66:
	lda $39                     ; $8E66  ; (not seen executing)
	and #$07                    ; $8E68  ; (not seen executing)
	bne loc_1C_8E7D             ; $8E6A  ; (not seen executing)
	lda #$10                    ; $8E6C  ; (not seen executing)
	jsr sub_1C_9373             ; $8E6E  ; (not seen executing)
	lda $0710,x                 ; $8E71  ; (not seen executing)
	and #$7F                    ; $8E74  ; (not seen executing)
	lsr a                       ; $8E76  ; (not seen executing)
	lsr a                       ; $8E77  ; (not seen executing)
	lsr a                       ; $8E78  ; (not seen executing)
	lsr a                       ; $8E79  ; (not seen executing)
	sta $0570,x                 ; $8E7A  ; (not seen executing)
loc_1C_8E7D:
	rts                         ; $8E7D  ; (not seen executing)
loc_1C_8E7E:
	lda $0730,x                 ; $8E7E  ; (not seen executing)
	asl a                       ; $8E81  ; (not seen executing)
	tay                         ; $8E82  ; (not seen executing)
	lda dat_1C_8E90,y           ; $8E83  ; (not seen executing)
	sta $25                     ; $8E86  ; (not seen executing)
	lda dat_1C_8E90+1,y         ; $8E88  ; (not seen executing)
	sta $26                     ; $8E8B  ; (not seen executing)
	jmp ($0025)                 ; $8E8D  ; (not seen executing)
dat_1C_8E90:
	.word loc_1C_8E98, loc_1C_8EA8, loc_1C_8EB7, loc_1C_8EBF
loc_1C_8E98:
	lda $0630,x                 ; $8E98  ; (not seen executing)
	cmp #$80                    ; $8E9B  ; (not seen executing)
	bcc loc_1C_8EBE             ; $8E9D  ; (not seen executing)
	lda #$00                    ; $8E9F  ; (not seen executing)
	sta $0670,x                 ; $8EA1  ; (not seen executing)
loc_1C_8EA4:
	inc $0730,x                 ; $8EA4  ; (not seen executing)
	rts                         ; $8EA7  ; (not seen executing)
loc_1C_8EA8:
	inc $06F0,x                 ; $8EA8  ; (not seen executing)
	bmi loc_1C_8EA4             ; $8EAB  ; (not seen executing)
	lda $06F0,x                 ; $8EAD  ; (not seen executing)
	and #$0F                    ; $8EB0  ; (not seen executing)
	bne loc_1C_8EBE             ; $8EB2  ; (not seen executing)
	jmp loc_DD44                ; $8EB4  ; (not seen executing)
loc_1C_8EB7:
	lda #$34                    ; $8EB7  ; (not seen executing)
	jsr sub_1C_8B39             ; $8EB9  ; (not seen executing)
	beq loc_1C_8EA4             ; $8EBC  ; (not seen executing)
loc_1C_8EBE:
	rts                         ; $8EBE  ; (not seen executing)
loc_1C_8EBF:
	lda #$FD                    ; $8EBF  ; (not seen executing)
	sta $0670,x                 ; $8EC1  ; (not seen executing)
	rts                         ; $8EC4  ; (not seen executing)
loc_1C_8EC5:
	lda $0570,x                 ; $8EC5  ; (not seen executing)
	cmp #$04                    ; $8EC8  ; (not seen executing)
	beq loc_1C_8ED0             ; $8ECA  ; (not seen executing)
	jsr sub_1C_8EEA             ; $8ECC  ; (not seen executing)
	rts                         ; $8ECF  ; (not seen executing)
loc_1C_8ED0:
	lda $0730,x                 ; $8ED0  ; (not seen executing)
	asl a                       ; $8ED3  ; (not seen executing)
	tay                         ; $8ED4  ; (not seen executing)
	lda dat_1C_8EE2,y           ; $8ED5  ; (not seen executing)
	sta $27                     ; $8ED8  ; (not seen executing)
	lda dat_1C_8EE2+1,y         ; $8EDA  ; (not seen executing)
	sta $28                     ; $8EDD  ; (not seen executing)
	jmp ($0027)                 ; $8EDF  ; (not seen executing)
dat_1C_8EE2:
	.word loc_1C_8F37, loc_1C_8F53, loc_1C_8F6F, loc_1C_8FBA

sub_1C_8EEA:
	jsr sub_1C_8F0A             ; $8EEA  ; (not seen executing)
	lda $39                     ; $8EED  ; (not seen executing)
	and #$0F                    ; $8EEF  ; (not seen executing)
	beq loc_1C_8EF4             ; $8EF1  ; (not seen executing)
	rts                         ; $8EF3  ; (not seen executing)
loc_1C_8EF4:
	lda $06F0,x                 ; $8EF4  ; (not seen executing)
	eor #$01                    ; $8EF7  ; (not seen executing)
	sta $06F0,x                 ; $8EF9  ; (not seen executing)
	tay                         ; $8EFC  ; (not seen executing)
	lda dat_1C_8F08,y           ; $8EFD  ; (not seen executing)
	clc                         ; $8F00  ; (not seen executing)
	adc $0570,x                 ; $8F01  ; (not seen executing)
	sta $0570,x                 ; $8F04  ; (not seen executing)
	rts                         ; $8F07  ; (not seen executing)
dat_1C_8F08:
	.byte $FF, $01                                                ; $8F08 unread

sub_1C_8F0A:
	lda $0570,x                 ; $8F0A  ; (not seen executing)
	cmp #$02                    ; $8F0D  ; (not seen executing)
	bcs loc_1C_8F24             ; $8F0F  ; (not seen executing)
	lda $05CF                   ; $8F11  ; (not seen executing)
	sec                         ; $8F14  ; (not seen executing)
	sbc #$18                    ; $8F15  ; (not seen executing)
	sta $05B0,x                 ; $8F17  ; (not seen executing)
	lda $064F                   ; $8F1A  ; (not seen executing)
	clc                         ; $8F1D  ; (not seen executing)
	adc #$18                    ; $8F1E  ; (not seen executing)
	sta $0630,x                 ; $8F20  ; (not seen executing)
	rts                         ; $8F23  ; (not seen executing)
loc_1C_8F24:
	lda $05CF                   ; $8F24  ; (not seen executing)
	clc                         ; $8F27  ; (not seen executing)
	adc #$18                    ; $8F28  ; (not seen executing)
	sta $05B0,x                 ; $8F2A  ; (not seen executing)
	lda $064F                   ; $8F2D  ; (not seen executing)
	clc                         ; $8F30  ; (not seen executing)
	adc #$18                    ; $8F31  ; (not seen executing)
	sta $0630,x                 ; $8F33  ; (not seen executing)
	rts                         ; $8F36  ; (not seen executing)
loc_1C_8F37:
	jsr sub_1C_9EAF             ; $8F37  ; (not seen executing)
	lda $0630,x                 ; $8F3A  ; (not seen executing)
	cmp #$A0                    ; $8F3D  ; (not seen executing)
	bcc loc_1C_8F4D             ; $8F3F  ; (not seen executing)
	inc $0730,x                 ; $8F41  ; (not seen executing)
	lda #$00                    ; $8F44  ; (not seen executing)
	sta $0650,x                 ; $8F46  ; (not seen executing)
	sta $0670,x                 ; $8F49  ; (not seen executing)
	rts                         ; $8F4C  ; (not seen executing)
loc_1C_8F4D:
	lda #$20                    ; $8F4D  ; (not seen executing)
	jsr loc_1C_8A72             ; $8F4F  ; (not seen executing)
	rts                         ; $8F52  ; (not seen executing)
loc_1C_8F53:
	lda $0630,x                 ; $8F53  ; (not seen executing)
	cmp #$30                    ; $8F56  ; (not seen executing)
	bcs loc_1C_8F69             ; $8F58  ; (not seen executing)
loc_1C_8F5A:
	jsr sub_1C_9EB6             ; $8F5A  ; (not seen executing)
	inc $0730,x                 ; $8F5D  ; (not seen executing)
	lda #$00                    ; $8F60  ; (not seen executing)
	sta $0650,x                 ; $8F62  ; (not seen executing)
	sta $0670,x                 ; $8F65  ; (not seen executing)
	rts                         ; $8F68  ; (not seen executing)
loc_1C_8F69:
	lda #$10                    ; $8F69  ; (not seen executing)
	jsr sub_1C_8A7F             ; $8F6B  ; (not seen executing)
	rts                         ; $8F6E  ; (not seen executing)
loc_1C_8F6F:
	inc $0690,x                 ; $8F6F  ; (not seen executing)
	lda $0690,x                 ; $8F72  ; (not seen executing)
	cmp #$F0                    ; $8F75  ; (not seen executing)
	bne loc_1C_8F7C             ; $8F77  ; (not seen executing)
	jmp loc_1C_8F5A             ; $8F79  ; (not seen executing)
loc_1C_8F7C:
	jsr sub_1C_8F8D             ; $8F7C  ; (not seen executing)
	jsr sub_1C_8F83             ; $8F7F  ; (not seen executing)
	rts                         ; $8F82  ; (not seen executing)

sub_1C_8F83:
	lda $39                     ; $8F83  ; (not seen executing)
	and #$1F                    ; $8F85  ; (not seen executing)
	beq loc_1C_8F8A             ; $8F87  ; (not seen executing)
	rts                         ; $8F89  ; (not seen executing)
loc_1C_8F8A:
	jmp loc_1C_911C             ; $8F8A  ; (not seen executing)

sub_1C_8F8D:
	lda $06F0,x                 ; $8F8D  ; (not seen executing)
	beq loc_1C_8FA6             ; $8F90  ; (not seen executing)
	lda $05B0,x                 ; $8F92  ; (not seen executing)
	cmp #$E0                    ; $8F95  ; (not seen executing)
	beq loc_1C_8FA0             ; $8F97  ; (not seen executing)
	clc                         ; $8F99  ; (not seen executing)
	adc #$01                    ; $8F9A  ; (not seen executing)
	sta $05B0,x                 ; $8F9C  ; (not seen executing)
	rts                         ; $8F9F  ; (not seen executing)
loc_1C_8FA0:
	lda #$00                    ; $8FA0  ; (not seen executing)
	sta $06F0,x                 ; $8FA2  ; (not seen executing)
	rts                         ; $8FA5  ; (not seen executing)
loc_1C_8FA6:
	lda $05B0,x                 ; $8FA6  ; (not seen executing)
	cmp #$20                    ; $8FA9  ; (not seen executing)
	beq loc_1C_8FB4             ; $8FAB  ; (not seen executing)
	sec                         ; $8FAD  ; (not seen executing)
	sbc #$01                    ; $8FAE  ; (not seen executing)
	sta $05B0,x                 ; $8FB0  ; (not seen executing)
	rts                         ; $8FB3  ; (not seen executing)
loc_1C_8FB4:
	lda #$01                    ; $8FB4  ; (not seen executing)
	sta $06F0,x                 ; $8FB6  ; (not seen executing)
	rts                         ; $8FB9  ; (not seen executing)
loc_1C_8FBA:
	lda #$00                    ; $8FBA  ; (not seen executing)
	sta $0730,x                 ; $8FBC  ; (not seen executing)
	rts                         ; $8FBF  ; (not seen executing)
loc_1C_8FC0:
	lda $0730,x                 ; $8FC0  ; (not seen executing)
	asl a                       ; $8FC3  ; (not seen executing)
	tay                         ; $8FC4  ; (not seen executing)
	lda dat_1C_8FD2,y           ; $8FC5  ; (not seen executing)
	sta $27                     ; $8FC8  ; (not seen executing)
	lda dat_1C_8FD2+1,y         ; $8FCA  ; (not seen executing)
	sta $28                     ; $8FCD  ; (not seen executing)
	jmp ($0027)                 ; $8FCF  ; (not seen executing)
dat_1C_8FD2:
	.word loc_1C_8FD6, loc_1C_8FF5
loc_1C_8FD6:
	lda $0630,x                 ; $8FD6  ; (not seen executing)
	cmp #$50                    ; $8FD9  ; (not seen executing)
	bcc loc_1C_8FEF             ; $8FDB  ; (not seen executing)
	inc $0730,x                 ; $8FDD  ; (not seen executing)
	lda #$00                    ; $8FE0  ; (not seen executing)
	sta $0650,x                 ; $8FE2  ; (not seen executing)
	sta $0670,x                 ; $8FE5  ; (not seen executing)
	lda $0710,x                 ; $8FE8  ; (not seen executing)
	sta $0690,x                 ; $8FEB  ; (not seen executing)
	rts                         ; $8FEE  ; (not seen executing)
loc_1C_8FEF:
	lda #$20                    ; $8FEF  ; (not seen executing)
	jsr loc_1C_8A72             ; $8FF1  ; (not seen executing)
	rts                         ; $8FF4  ; (not seen executing)
loc_1C_8FF5:
	jsr sub_1C_9031             ; $8FF5  ; (not seen executing)
	lda $06F0,x                 ; $8FF8  ; (not seen executing)
	beq loc_1C_9003             ; $8FFB  ; (not seen executing)
	inc $0710,x                 ; $8FFD  ; (not seen executing)
	jmp loc_1C_9006             ; $9000  ; (not seen executing)
loc_1C_9003:
	dec $0710,x                 ; $9003  ; (not seen executing)
loc_1C_9006:
	lda $0710,x                 ; $9006  ; (not seen executing)
	asl a                       ; $9009  ; (not seen executing)
	cmp $0690,x                 ; $900A  ; (not seen executing)
	bne loc_1C_902B             ; $900D  ; (not seen executing)
	lda $06F0,x                 ; $900F  ; (not seen executing)
	eor #$01                    ; $9012  ; (not seen executing)
	sta $06F0,x                 ; $9014  ; (not seen executing)
	beq loc_1C_9022             ; $9017  ; (not seen executing)
	lda #$00                    ; $9019  ; (not seen executing)
	sta $0710,x                 ; $901B  ; (not seen executing)
	sta $0690,x                 ; $901E  ; (not seen executing)
	rts                         ; $9021  ; (not seen executing)
loc_1C_9022:
	lda #$00                    ; $9022  ; (not seen executing)
	sta $0710,x                 ; $9024  ; (not seen executing)
	sta $0690,x                 ; $9027  ; (not seen executing)
	rts                         ; $902A  ; (not seen executing)
loc_1C_902B:
	ldy #$02                    ; $902B  ; (not seen executing)
	jsr sub_D4DB                ; $902D  ; (not seen executing)
	rts                         ; $9030  ; (not seen executing)

sub_1C_9031:
	lda $39                     ; $9031  ; (not seen executing)
	and #$3F                    ; $9033  ; (not seen executing)
	beq loc_1C_9038             ; $9035  ; (not seen executing)
	rts                         ; $9037  ; (not seen executing)
loc_1C_9038:
	lda #$06                    ; $9038  ; (not seen executing)
	jsr sub_DD72                ; $903A  ; (not seen executing)
	bpl loc_1C_9040             ; $903D  ; (not seen executing)
	rts                         ; $903F  ; (not seen executing)
loc_1C_9040:
	lda #$00                    ; $9040  ; (not seen executing)
	jsr sub_1C_90AD             ; $9042  ; (not seen executing)
	ldy #$03                    ; $9045  ; (not seen executing)
	lda #$00                    ; $9047  ; (not seen executing)
	jsr sub_D41F                ; $9049  ; (not seen executing)
	ldy $6901                   ; $904C  ; (not seen executing)
	jsr sub_1C_90D6             ; $904F  ; (not seen executing)
	lda #$01                    ; $9052  ; (not seen executing)
	jsr sub_1C_90AD             ; $9054  ; (not seen executing)
	ldy #$03                    ; $9057  ; (not seen executing)
	lda #$14                    ; $9059  ; (not seen executing)
	jsr sub_D41F                ; $905B  ; (not seen executing)
	ldy $6902                   ; $905E  ; (not seen executing)
	jsr sub_1C_90D6             ; $9061  ; (not seen executing)
	lda #$02                    ; $9064  ; (not seen executing)
	jsr sub_1C_90AD             ; $9066  ; (not seen executing)
	ldy #$03                    ; $9069  ; (not seen executing)
	lda #$2B                    ; $906B  ; (not seen executing)
	jsr sub_D41F                ; $906D  ; (not seen executing)
	ldy $6903                   ; $9070  ; (not seen executing)
	jsr sub_1C_90D6             ; $9073  ; (not seen executing)
	lda #$03                    ; $9076  ; (not seen executing)
	jsr sub_1C_90AD             ; $9078  ; (not seen executing)
	ldy #$03                    ; $907B  ; (not seen executing)
	lda #$40                    ; $907D  ; (not seen executing)
	jsr sub_D41F                ; $907F  ; (not seen executing)
	ldy $6904                   ; $9082  ; (not seen executing)
	jsr sub_1C_90D6             ; $9085  ; (not seen executing)
	lda #$04                    ; $9088  ; (not seen executing)
	jsr sub_1C_90AD             ; $908A  ; (not seen executing)
	ldy #$03                    ; $908D  ; (not seen executing)
	lda #$54                    ; $908F  ; (not seen executing)
	jsr sub_D41F                ; $9091  ; (not seen executing)
	ldy $6905                   ; $9094  ; (not seen executing)
	jsr sub_1C_90D6             ; $9097  ; (not seen executing)
	lda #$05                    ; $909A  ; (not seen executing)
	jsr sub_1C_90AD             ; $909C  ; (not seen executing)
	ldy #$03                    ; $909F  ; (not seen executing)
	lda #$68                    ; $90A1  ; (not seen executing)
	jsr sub_D41F                ; $90A3  ; (not seen executing)
	ldy $6906                   ; $90A6  ; (not seen executing)
	jsr sub_1C_90D6             ; $90A9  ; (not seen executing)
	rts                         ; $90AC  ; (not seen executing)

sub_1C_90AD:
	asl a                       ; $90AD  ; (not seen executing)
	tay                         ; $90AE  ; (not seen executing)
	lda dat_1C_90CA,y           ; $90AF  ; (not seen executing)
	sta $D0                     ; $90B2  ; (not seen executing)
	lda $05B0,x                 ; $90B4  ; (not seen executing)
	clc                         ; $90B7  ; (not seen executing)
	adc $D0                     ; $90B8  ; (not seen executing)
	sta $12                     ; $90BA  ; (not seen executing)
	lda dat_1C_90CB,y           ; $90BC  ; (not seen executing)
	sta $D0                     ; $90BF  ; (not seen executing)
	lda $0630,x                 ; $90C1  ; (not seen executing)
	clc                         ; $90C4  ; (not seen executing)
	adc $D0                     ; $90C5  ; (not seen executing)
	sta $13                     ; $90C7  ; (not seen executing)
	rts                         ; $90C9  ; (not seen executing)
dat_1C_90CA:
	.byte $00                                                     ; $90CA unread
dat_1C_90CB:
	.byte $20, $18, $10, $18, $E8, $00, $E8, $E8, $F0, $EC, $10   ; $90CB unread

sub_1C_90D6:
	jsr sub_DD8C                ; $90D6  ; (not seen executing)
	lda $12                     ; $90D9  ; (not seen executing)
	sta $7D00,y                 ; $90DB  ; (not seen executing)
	lda $13                     ; $90DE  ; (not seen executing)
	sta $7C80,y                 ; $90E0  ; (not seen executing)
	jsr sub_DDAD                ; $90E3  ; (not seen executing)
	rts                         ; $90E6  ; (not seen executing)
loc_1C_90E7:
	lda $0730,x                 ; $90E7  ; (not seen executing)
	asl a                       ; $90EA  ; (not seen executing)
	tay                         ; $90EB  ; (not seen executing)
	lda dat_1C_90F9,y           ; $90EC  ; (not seen executing)
	sta $27                     ; $90EF  ; (not seen executing)
	lda dat_1C_90FA,y           ; $90F1  ; (not seen executing)
	sta $28                     ; $90F4  ; (not seen executing)
	jmp ($0027)                 ; $90F6  ; (not seen executing)
dat_1C_90F9:
	.byte $01                                                     ; $90F9 unread
dat_1C_90FA:
	.byte $91, $04, $91, $07, $91, $8B, $91, $2C, $37, $8F, $2C, $53, $8F, $FE, $F0, $06; $90FA unread
	.byte $DD, $F0, $06, $A9, $F0, $B0, $04, $FE, $30, $07, $60, $C5, $39, $49, $1F, $F0; $910A unread
	.byte $01, $60                                                ; $911A unread
loc_1C_911C:
	lda #$05                    ; $911C  ; (not seen executing)
	jsr sub_DD72                ; $911E  ; (not seen executing)
	bpl loc_1C_9124             ; $9121  ; (not seen executing)
	rts                         ; $9123  ; (not seen executing)
loc_1C_9124:
	lda #$08                    ; $9124  ; (not seen executing)
	jsr sub_1C_9373             ; $9126  ; (not seen executing)
	ldy #$02                    ; $9129  ; (not seen executing)
	lda $0710,x                 ; $912B  ; (not seen executing)
	jsr sub_D41F                ; $912E  ; (not seen executing)
	ldy $6901                   ; $9131  ; (not seen executing)
	jsr sub_DD8C                ; $9134  ; (not seen executing)
	jsr sub_DDA1                ; $9137  ; (not seen executing)
	ldy #$02                    ; $913A  ; (not seen executing)
	lda $0710,x                 ; $913C  ; (not seen executing)
	clc                         ; $913F  ; (not seen executing)
	adc #$02                    ; $9140  ; (not seen executing)
	jsr sub_D41F                ; $9142  ; (not seen executing)
	ldy $6902                   ; $9145  ; (not seen executing)
	jsr sub_DD8C                ; $9148  ; (not seen executing)
	jsr sub_DDA1                ; $914B  ; (not seen executing)
	ldy #$02                    ; $914E  ; (not seen executing)
	lda $0710,x                 ; $9150  ; (not seen executing)
	clc                         ; $9153  ; (not seen executing)
	adc #$04                    ; $9154  ; (not seen executing)
	jsr sub_D41F                ; $9156  ; (not seen executing)
	ldy $6903                   ; $9159  ; (not seen executing)
	jsr sub_DD8C                ; $915C  ; (not seen executing)
	jsr sub_DDA1                ; $915F  ; (not seen executing)
	ldy #$02                    ; $9162  ; (not seen executing)
	lda $0710,x                 ; $9164  ; (not seen executing)
	sec                         ; $9167  ; (not seen executing)
	sbc #$02                    ; $9168  ; (not seen executing)
	jsr sub_D41F                ; $916A  ; (not seen executing)
	ldy $6904                   ; $916D  ; (not seen executing)
	jsr sub_DD8C                ; $9170  ; (not seen executing)
	jsr sub_DDA1                ; $9173  ; (not seen executing)
	ldy #$02                    ; $9176  ; (not seen executing)
	lda $0710,x                 ; $9178  ; (not seen executing)
	sec                         ; $917B  ; (not seen executing)
	sbc #$04                    ; $917C  ; (not seen executing)
	jsr sub_D41F                ; $917E  ; (not seen executing)
	ldy $6905                   ; $9181  ; (not seen executing)
	jsr sub_DD8C                ; $9184  ; (not seen executing)
	jsr sub_DDA1                ; $9187  ; (not seen executing)
	rts                         ; $918A  ; (not seen executing)
	.byte $FE, $F0, $06, $DD, $F0, $06, $A9, $F0, $B0, $06, $C9, $00, $9D, $30, $07, $60; $918B unread
	.byte $C5, $39, $49, $03, $F0, $01, $60, $C9, $03, $40, $72, $DD, $10, $01, $60, $C9; $919B unread
	.byte $00, $40, $EA, $91, $CC, $01, $69, $40, $C8, $91, $C9, $01, $40, $EA, $91, $CC; $91AB unread
	.byte $02, $69, $40, $C8, $91, $C9, $02, $40, $EA, $91, $CC, $03, $69; $91BB unread

sub_1C_91C8:
	jsr sub_1C_91D9             ; $91C8  ; (not seen executing)
	lda $12                     ; $91CB  ; (not seen executing)
	sta $7D00,y                 ; $91CD  ; (not seen executing)
	lda $13                     ; $91D0  ; (not seen executing)
	sta $7C80,y                 ; $91D2  ; (not seen executing)
	jsr sub_1C_920D             ; $91D5  ; (not seen executing)
	rts                         ; $91D8  ; (not seen executing)

sub_1C_91D9:
	lda #$00                    ; $91D9  ; (not seen executing)
	sta $7D20,y                 ; $91DB  ; (not seen executing)
	sta $7D40,y                 ; $91DE  ; (not seen executing)
	sta $7CA0,y                 ; $91E1  ; (not seen executing)
	lda #$02                    ; $91E4  ; (not seen executing)
	sta $7CC0,y                 ; $91E6  ; (not seen executing)
	rts                         ; $91E9  ; (not seen executing)
	.byte $0A, $C8, $D9, $07, $92, $85, $D0, $DD, $B0, $05, $18, $65, $D0, $85, $12, $D9; $91EA unread
	.byte $08, $92, $85, $D0, $DD, $30, $06, $18, $65, $D0, $85, $13, $60, $E8, $10, $00; $91FA unread
	.byte $00, $18, $10                                           ; $920A unread

sub_1C_920D:
	lda #$83                    ; $920D  ; (not seen executing)
	sta $7C00,y                 ; $920F  ; (not seen executing)
	lda #$03                    ; $9212  ; (not seen executing)
	sta $7C20,y                 ; $9214  ; (not seen executing)
	lda #$04                    ; $9217  ; (not seen executing)
	sta $7CC0,y                 ; $9219  ; (not seen executing)
	lda #$00                    ; $921C  ; (not seen executing)
	sta $7C40,y                 ; $921E  ; (not seen executing)
	sta $7CE0,y                 ; $9221  ; (not seen executing)
	sta $7C60,y                 ; $9224  ; (not seen executing)
	sta $7D60,y                 ; $9227  ; (not seen executing)
	rts                         ; $922A  ; (not seen executing)
loc_1C_922B:
	lda $0730,x                 ; $922B  ; (not seen executing)
	asl a                       ; $922E  ; (not seen executing)
	tay                         ; $922F  ; (not seen executing)
	lda dat_1C_923D,y           ; $9230  ; (not seen executing)
	sta $27                     ; $9233  ; (not seen executing)
	lda dat_1C_923D+1,y         ; $9235  ; (not seen executing)
	sta $28                     ; $9238  ; (not seen executing)
	jmp ($0027)                 ; $923A  ; (not seen executing)
dat_1C_923D:
	.word loc_1C_9247, loc_1C_9262, loc_1C_927F, loc_1C_929A, loc_1C_92AC
loc_1C_9247:
	lda $0630,x                 ; $9247  ; (not seen executing)
	cmp #$80                    ; $924A  ; (not seen executing)
	bcc loc_1C_9259             ; $924C  ; (not seen executing)
	inc $0730,x                 ; $924E  ; (not seen executing)
	ldy #$01                    ; $9251  ; (not seen executing)
	lda #$50                    ; $9253  ; (not seen executing)
	jsr sub_D4DE                ; $9255  ; (not seen executing)
	rts                         ; $9258  ; (not seen executing)
loc_1C_9259:
	lda #$20                    ; $9259  ; (not seen executing)
	jsr loc_1C_8A72             ; $925B  ; (not seen executing)
	jsr sub_1C_92E3             ; $925E  ; (not seen executing)
	rts                         ; $9261  ; (not seen executing)
loc_1C_9262:
	lda $0630,x                 ; $9262  ; (not seen executing)
	cmp #$30                    ; $9265  ; (not seen executing)
	bcs loc_1C_927B             ; $9267  ; (not seen executing)
	inc $0730,x                 ; $9269  ; (not seen executing)

sub_1C_926C:
	lda #$00                    ; $926C  ; (not seen executing)
	sta $05D0,x                 ; $926E  ; (not seen executing)
	sta $05F0,x                 ; $9271  ; (not seen executing)
	sta $0650,x                 ; $9274  ; (not seen executing)
	sta $0670,x                 ; $9277  ; (not seen executing)
	rts                         ; $927A  ; (not seen executing)
loc_1C_927B:
	jsr sub_1C_92E3             ; $927B  ; (not seen executing)
	rts                         ; $927E  ; (not seen executing)
loc_1C_927F:
	lda $05B0,x                 ; $927F  ; (not seen executing)
	cmp #$C0                    ; $9282  ; (not seen executing)
	bcc loc_1C_9291             ; $9284  ; (not seen executing)
	inc $0730,x                 ; $9286  ; (not seen executing)
	ldy #$01                    ; $9289  ; (not seen executing)
	lda #$70                    ; $928B  ; (not seen executing)
	jsr sub_D4DE                ; $928D  ; (not seen executing)
	rts                         ; $9290  ; (not seen executing)
loc_1C_9291:
	lda #$20                    ; $9291  ; (not seen executing)
	jsr loc_1C_8A54             ; $9293  ; (not seen executing)
	jsr sub_1C_92E3             ; $9296  ; (not seen executing)
	rts                         ; $9299  ; (not seen executing)
loc_1C_929A:
	lda $0630,x                 ; $929A  ; (not seen executing)
	cmp #$80                    ; $929D  ; (not seen executing)
	bcc loc_1C_92A8             ; $929F  ; (not seen executing)
	inc $0730,x                 ; $92A1  ; (not seen executing)
	jsr sub_1C_926C             ; $92A4  ; (not seen executing)
	rts                         ; $92A7  ; (not seen executing)
loc_1C_92A8:
	jsr sub_1C_92E3             ; $92A8  ; (not seen executing)
	rts                         ; $92AB  ; (not seen executing)
loc_1C_92AC:
	jsr sub_1C_9EAF             ; $92AC  ; (not seen executing)
	lda $0630,x                 ; $92AF  ; (not seen executing)
	cmp #$30                    ; $92B2  ; (not seen executing)
	bcs loc_1C_92C5             ; $92B4  ; (not seen executing)
	jsr sub_1C_9EB6             ; $92B6  ; (not seen executing)
	lda #$00                    ; $92B9  ; (not seen executing)
	sta $0730,x                 ; $92BB  ; (not seen executing)
	sta $0650,x                 ; $92BE  ; (not seen executing)
	sta $0670,x                 ; $92C1  ; (not seen executing)
	rts                         ; $92C4  ; (not seen executing)
loc_1C_92C5:
	lda #$08                    ; $92C5  ; (not seen executing)
	jsr sub_1C_8A7F             ; $92C7  ; (not seen executing)
	jsr sub_DD63                ; $92CA  ; (not seen executing)
	bpl loc_1C_92D0             ; $92CD  ; (not seen executing)
	rts                         ; $92CF  ; (not seen executing)
loc_1C_92D0:
	lda #$00                    ; $92D0  ; (not seen executing)
	lda $05B0,x                 ; $92D2  ; (not seen executing)
	sta $12                     ; $92D5  ; (not seen executing)
	lda $0630,x                 ; $92D7  ; (not seen executing)
	clc                         ; $92DA  ; (not seen executing)
	adc #$20                    ; $92DB  ; (not seen executing)
	sta $13                     ; $92DD  ; (not seen executing)
	jsr sub_1C_91C8             ; $92DF  ; (not seen executing)
	rts                         ; $92E2  ; (not seen executing)

sub_1C_92E3:
	lda $39                     ; $92E3  ; (not seen executing)
	and #$3F                    ; $92E5  ; (not seen executing)
	beq loc_1C_92EA             ; $92E7  ; (not seen executing)
	rts                         ; $92E9  ; (not seen executing)
loc_1C_92EA:
	lda #$08                    ; $92EA  ; (not seen executing)
	jsr sub_DD72                ; $92EC  ; (not seen executing)
	bpl loc_1C_92F2             ; $92EF  ; (not seen executing)
	rts                         ; $92F1  ; (not seen executing)
loc_1C_92F2:
	ldy #$02                    ; $92F2  ; (not seen executing)
	lda #$00                    ; $92F4  ; (not seen executing)
	jsr sub_D41F                ; $92F6  ; (not seen executing)
	ldy $6901                   ; $92F9  ; (not seen executing)
	jsr sub_DD8C                ; $92FC  ; (not seen executing)
	jsr sub_DDA1                ; $92FF  ; (not seen executing)
	ldy #$02                    ; $9302  ; (not seen executing)
	lda #$10                    ; $9304  ; (not seen executing)
	jsr sub_D41F                ; $9306  ; (not seen executing)
	ldy $6902                   ; $9309  ; (not seen executing)
	jsr sub_DD8C                ; $930C  ; (not seen executing)
	jsr sub_DDA1                ; $930F  ; (not seen executing)
	ldy #$02                    ; $9312  ; (not seen executing)
	lda #$20                    ; $9314  ; (not seen executing)
	jsr sub_D41F                ; $9316  ; (not seen executing)
	ldy $6903                   ; $9319  ; (not seen executing)
	jsr sub_DD8C                ; $931C  ; (not seen executing)
	jsr sub_DDA1                ; $931F  ; (not seen executing)
	ldy #$02                    ; $9322  ; (not seen executing)
	lda #$30                    ; $9324  ; (not seen executing)
	jsr sub_D41F                ; $9326  ; (not seen executing)
	ldy $6904                   ; $9329  ; (not seen executing)
	jsr sub_DD8C                ; $932C  ; (not seen executing)
	jsr sub_DDA1                ; $932F  ; (not seen executing)
	ldy #$02                    ; $9332  ; (not seen executing)
	lda #$40                    ; $9334  ; (not seen executing)
	jsr sub_D41F                ; $9336  ; (not seen executing)
	ldy $6905                   ; $9339  ; (not seen executing)
	jsr sub_DD8C                ; $933C  ; (not seen executing)
	jsr sub_DDA1                ; $933F  ; (not seen executing)
	ldy #$02                    ; $9342  ; (not seen executing)
	lda #$50                    ; $9344  ; (not seen executing)
	jsr sub_D41F                ; $9346  ; (not seen executing)
	ldy $6906                   ; $9349  ; (not seen executing)
	jsr sub_DD8C                ; $934C  ; (not seen executing)
	jsr sub_DDA1                ; $934F  ; (not seen executing)
	ldy #$02                    ; $9352  ; (not seen executing)
	lda #$60                    ; $9354  ; (not seen executing)
	jsr sub_D41F                ; $9356  ; (not seen executing)
	ldy $6907                   ; $9359  ; (not seen executing)
	jsr sub_DD8C                ; $935C  ; (not seen executing)
	jsr sub_DDA1                ; $935F  ; (not seen executing)
	ldy #$02                    ; $9362  ; (not seen executing)
	lda #$70                    ; $9364  ; (not seen executing)
	jsr sub_D41F                ; $9366  ; (not seen executing)
	ldy $6907                   ; $9369  ; (not seen executing)
	jsr sub_DD8C                ; $936C  ; (not seen executing)
	jsr sub_DDA1                ; $936F  ; (not seen executing)
	rts                         ; $9372  ; (not seen executing)

sub_1C_9373:
	sta $34                     ; $9373  ; (not seen executing)
	lda $05B0,x                 ; $9375  ; (not seen executing)
	sta $2D                     ; $9378  ; (not seen executing)
	lda $0630,x                 ; $937A  ; (not seen executing)
	sta $2E                     ; $937D  ; (not seen executing)
	lda $0710,x                 ; $937F  ; (not seen executing)
	sta $2F                     ; $9382  ; (not seen executing)
	jsr sub_1C_9394             ; $9384  ; (not seen executing)
	beq loc_1C_9392             ; $9387  ; (not seen executing)
	clc                         ; $9389  ; (not seen executing)
	adc $0710,x                 ; $938A  ; (not seen executing)
	sta $0710,x                 ; $938D  ; (not seen executing)
	clc                         ; $9390  ; (not seen executing)
	rts                         ; $9391  ; (not seen executing)
loc_1C_9392:
	sec                         ; $9392  ; (not seen executing)
	rts                         ; $9393  ; (not seen executing)

sub_1C_9394:
	txa                         ; $9394  ; (not seen executing)
	pha                         ; $9395  ; (not seen executing)
	lda $2F                     ; $9396  ; (not seen executing)
	jsr sub_1C_93E6             ; $9398  ; (not seen executing)
	lda $29                     ; $939B  ; (not seen executing)
	sta $2B                     ; $939D  ; (not seen executing)
	lda $2A                     ; $939F  ; (not seen executing)
	sta $2C                     ; $93A1  ; (not seen executing)
	lda $2F                     ; $93A3  ; (not seen executing)
	sec                         ; $93A5  ; (not seen executing)
	sbc $34                     ; $93A6  ; (not seen executing)
	jsr sub_1C_93E6             ; $93A8  ; (not seen executing)
	lda $2A                     ; $93AB  ; (not seen executing)
	cmp $2C                     ; $93AD  ; (not seen executing)
	bne loc_1C_93B5             ; $93AF  ; (not seen executing)
	lda $29                     ; $93B1  ; (not seen executing)
	cmp $2B                     ; $93B3  ; (not seen executing)
loc_1C_93B5:
	beq loc_1C_93BC             ; $93B5  ; (not seen executing)
	bcs loc_1C_93BC             ; $93B7  ; (not seen executing)
	jmp loc_1C_93DD             ; $93B9  ; (not seen executing)
loc_1C_93BC:
	lda $2F                     ; $93BC  ; (not seen executing)
	clc                         ; $93BE  ; (not seen executing)
	adc $34                     ; $93BF  ; (not seen executing)
	jsr sub_1C_93E6             ; $93C1  ; (not seen executing)
	lda $2A                     ; $93C4  ; (not seen executing)
	cmp $2C                     ; $93C6  ; (not seen executing)
	bne loc_1C_93CE             ; $93C8  ; (not seen executing)
	lda $29                     ; $93CA  ; (not seen executing)
	cmp $2B                     ; $93CC  ; (not seen executing)
loc_1C_93CE:
	beq loc_1C_93D2             ; $93CE  ; (not seen executing)
	bcc loc_1C_93D7             ; $93D0  ; (not seen executing)
loc_1C_93D2:
	pla                         ; $93D2  ; (not seen executing)
	tax                         ; $93D3  ; (not seen executing)
	lda #$00                    ; $93D4  ; (not seen executing)
	rts                         ; $93D6  ; (not seen executing)
loc_1C_93D7:
	pla                         ; $93D7  ; (not seen executing)
	tax                         ; $93D8  ; (not seen executing)
	lda $34                     ; $93D9  ; (not seen executing)
	clc                         ; $93DB  ; (not seen executing)
	rts                         ; $93DC  ; (not seen executing)
loc_1C_93DD:
	pla                         ; $93DD  ; (not seen executing)
	tax                         ; $93DE  ; (not seen executing)
	lda #$00                    ; $93DF  ; (not seen executing)
	sec                         ; $93E1  ; (not seen executing)
	sbc $34                     ; $93E2  ; (not seen executing)
	sec                         ; $93E4  ; (not seen executing)
	rts                         ; $93E5  ; (not seen executing)

sub_1C_93E6:
	jsr sub_D408                ; $93E6  ; (not seen executing)
	lda $2D                     ; $93E9  ; (not seen executing)
	clc                         ; $93EB  ; (not seen executing)
	adc $26                     ; $93EC  ; (not seen executing)
	sec                         ; $93EE  ; (not seen executing)
	sbc $6802                   ; $93EF  ; (not seen executing)
	bcs loc_1C_93F9             ; $93F2  ; (not seen executing)
	eor #$FF                    ; $93F4  ; (not seen executing)
	clc                         ; $93F6  ; (not seen executing)
	adc #$01                    ; $93F7  ; (not seen executing)
loc_1C_93F9:
	jsr sub_1C_9446             ; $93F9  ; (not seen executing)
	lda $25                     ; $93FC  ; (not seen executing)
	sta $29                     ; $93FE  ; (not seen executing)
	lda $26                     ; $9400  ; (not seen executing)
	sta $2A                     ; $9402  ; (not seen executing)
	lda $2E                     ; $9404  ; (not seen executing)
	clc                         ; $9406  ; (not seen executing)
	adc $28                     ; $9407  ; (not seen executing)
	sec                         ; $9409  ; (not seen executing)
	sbc $6804                   ; $940A  ; (not seen executing)
	bcs loc_1C_9414             ; $940D  ; (not seen executing)
	eor #$FF                    ; $940F  ; (not seen executing)
	clc                         ; $9411  ; (not seen executing)
	adc #$01                    ; $9412  ; (not seen executing)
loc_1C_9414:
	jsr sub_1C_9446             ; $9414  ; (not seen executing)
	clc                         ; $9417  ; (not seen executing)
	lda $29                     ; $9418  ; (not seen executing)
	adc $25                     ; $941A  ; (not seen executing)
	sta $29                     ; $941C  ; (not seen executing)
	lda $2A                     ; $941E  ; (not seen executing)
	adc $26                     ; $9420  ; (not seen executing)
	sta $2A                     ; $9422  ; (not seen executing)
	rts                         ; $9424  ; (not seen executing)
	.byte $85, $34, $DD, $00, $7D, $85, $2D, $DD, $80, $7C, $85, $2E, $DD, $60, $7D, $85; $9425 unread
	.byte $2F, $40, $94, $93, $F0, $09, $18, $7D, $60, $7D, $9D, $60, $7D, $18, $60, $58; $9435 unread
	.byte $60                                                     ; $9445 unread

sub_1C_9446:
	sty $D1                     ; $9446  ; (not seen executing)
	sta $D0                     ; $9448  ; (not seen executing)
	sta $26                     ; $944A  ; (not seen executing)
	lda #$00                    ; $944C  ; (not seen executing)
	ldy #$07                    ; $944E  ; (not seen executing)
loc_1C_9450:
	asl a                       ; $9450  ; (not seen executing)
	rol $26                     ; $9451  ; (not seen executing)
	bcc loc_1C_945C             ; $9453  ; (not seen executing)
	clc                         ; $9455  ; (not seen executing)
	adc $D0                     ; $9456  ; (not seen executing)
	bcc loc_1C_945C             ; $9458  ; (not seen executing)
	inc $26                     ; $945A  ; (not seen executing)
loc_1C_945C:
	dey                         ; $945C  ; (not seen executing)
	bpl loc_1C_9450             ; $945D  ; (not seen executing)
	lsr $26                     ; $945F  ; (not seen executing)
	ror a                       ; $9461  ; (not seen executing)
	sta $25                     ; $9462  ; (not seen executing)
	ldy $D1                     ; $9464  ; (not seen executing)
	rts                         ; $9466  ; (not seen executing)
	.byte $DD, $10, $07, $18, $69, $08, $49, $7F, $2A, $2A, $2A, $2A, $9D, $70, $05, $60; $9467 unread
	.byte $DD, $10, $07, $18, $69, $04, $49, $7F, $2A, $2A, $2A, $9D, $70, $05, $60, $DD; $9477 unread
	.byte $10, $07, $18, $69, $04, $49, $7F, $2A, $2A, $2A, $09, $10, $9D, $70, $05, $60; $9487 unread
	.byte $DD, $10, $07, $18, $69, $02, $49, $3F, $2A, $2A, $9D, $70, $05, $60; $9497 unread
dat_1C_94A5:
	.word dat_1C_94A9, dat_1C_94D7
dat_1C_94A9:
	.word dat_1C_9C30, dat_1C_9C39, dat_1C_9C39, dat_1C_9C39, dat_1C_9C39, dat_1C_9C54
	.byte $42, $9C, $42, $9C, $42, $9C, $42, $9C, $4B, $9C        ; $94B5 unread
dat_1C_94BF:
	.byte $03                                                     ; $94BF unread
dat_1C_94C0:
	.byte $95, $E1, $94, $F9, $94, $D7, $94, $EB, $94, $ED, $94, $11, $CA, $CF, $94, $81; $94C0 unread
	.byte $9C, $78, $9C, $66, $9C, $6F, $9C                       ; $94D0 unread
dat_1C_94D7:
	.byte $61, $9C, $66, $9C, $6F, $9C, $78, $9C, $81, $9C, $E1, $9C, $E6, $9C, $D8, $9C; $94D7 unread
	.byte $EF, $9C, $D3, $9C, $F4, $9C, $02, $9D, $22, $9D, $F9, $9C, $07, $9D, $10, $9D; $94E7 unread
	.byte $19, $9D, $27, $9D, $27, $9D, $35, $9D, $2C, $9D, $27, $9D, $43, $9D, $4C, $9D; $94F7 unread
	.byte $55, $9D, $4C, $9D                                      ; $9507 unread
dat_1C_950B:
	.word dat_1C_9583, dat_1C_9583, dat_1C_9583
	.byte $8B, $95, $9B, $95, $9F, $95, $A3, $95                  ; $9511 unread
	.byte $BB, $95                                                ; $9519 read
	.byte $A3, $95, $A3, $95, $A3, $95, $C7, $95, $D7, $95, $AB, $95, $B5, $95, $B7, $95; $951B unread
	.byte $B9, $95, $A3, $95, $A3, $95, $A3, $95, $A3, $95, $A3, $95, $A3, $95, $A3, $95; $952B unread
	.byte $A3, $95, $A3, $95, $A3, $95, $A3, $95, $A3, $95, $A3, $95, $A3, $95, $A3, $95; $953B unread
	.byte $D7, $94, $ED, $95, $ED, $95, $ED, $95, $ED, $95, $DF, $95, $E1, $95, $E3, $95; $954B unread
	.byte $1A, $96, $23, $96, $2C, $96, $35, $96, $3E, $96, $47, $96, $50, $96, $59, $96; $955B unread
	.byte $62, $96, $6B, $96, $74, $96, $7D, $96, $86, $96, $8F, $96, $98, $96, $A1, $96; $956B unread
	.byte $AA, $96, $B3, $96, $BC, $96, $C5, $96                  ; $957B unread
dat_1C_9583:
	.byte $CE, $96, $D7, $96, $E0, $96, $E9, $96                  ; $9583 read
	.byte $F2, $96, $FB, $96, $04, $97, $0D, $97, $16, $97, $1F, $97, $28, $97, $31, $97; $958B unread
	.byte $82, $97, $8B, $97, $94, $97, $A5, $97, $B6, $97, $BF, $97, $C8, $97, $D1, $97; $959B unread
	.byte $6E, $99, $77, $99, $80, $99, $89, $99, $FD, $98, $92, $99, $13, $9A, $8C, $9A; $95AB unread
	.byte $05, $9B                                                ; $95BB read
	.byte $1E, $9B, $37, $9B, $50, $9B, $69, $9B, $86, $9B, $DA, $97, $F3, $97, $0C, $98; $95BD unread
	.byte $25, $98, $3E, $98, $57, $98, $70, $98, $89, $98, $A2, $98, $AF, $98, $BC, $98; $95CD unread
	.byte $C9, $98, $0E, $9C, $05, $9C, $C4, $9B, $D1, $9B, $DE, $9B, $EB, $9B, $F8, $9B; $95DD unread
	.byte $EF, $95, $80                                           ; $95ED unread
dat_1C_95F0:
	.byte $04                                                     ; $95F0 unread
dat_1C_95F1:
	.byte $96, $02, $96, $0C, $96, $0E, $96, $10, $96, $12, $96, $14, $96, $16, $96, $18; $95F1 unread
	.byte $96, $3E, $9D, $5E, $9D, $63, $9D, $68, $9D, $6D, $9D, $72, $9D, $77, $9D, $7C; $9601 unread
	.byte $9D, $85, $9D, $8E, $9D, $93, $9D, $A3, $9B, $F8, $03, $00, $F8, $F8, $05, $00; $9611 unread
	.byte $00, $80, $F8, $07, $00, $F8, $F8, $09, $00, $00, $80, $F8, $0B, $00, $F8, $F8; $9621 unread
	.byte $0D, $00, $00, $80, $F8, $0F, $00, $F8, $F8, $11, $00, $00, $80, $F8, $13, $00; $9631 unread
	.byte $F8, $F8, $15, $00, $00, $80, $F8, $17, $00, $F8, $F8, $19, $00, $00, $80, $F8; $9641 unread
	.byte $1B, $00, $F8, $F8, $1D, $00, $00, $80, $F8, $1F, $00, $F8, $F8, $21, $00, $00; $9651 unread
	.byte $80, $F8, $23, $00, $F8, $F8, $25, $00, $00, $80, $F8, $21, $40, $F8, $F8, $1F; $9661 unread
	.byte $40, $00, $80, $F8, $1D, $40, $F8, $F8, $1B, $40, $00, $80, $F8, $19, $40, $F8; $9671 unread
	.byte $F8, $17, $40, $00, $80, $F8, $15, $40, $F8, $F8, $13, $40, $00, $80, $F8, $11; $9681 unread
	.byte $40, $F8, $F8, $0F, $40, $00, $80, $F8, $0D, $40, $F8, $F8, $0B, $40, $00, $80; $9691 unread
	.byte $F8, $09, $40, $F8, $F8, $07, $40, $00, $80, $F8, $27, $00, $F8, $F8, $29, $00; $96A1 unread
	.byte $00, $80, $F8, $2B, $00, $F8, $F8, $2D, $00, $00, $80, $F8, $2F, $00, $F8, $F8; $96B1 unread
	.byte $31, $00, $00, $80, $F8, $2D, $40, $F8, $F8, $2B, $40, $00, $80; $96C1 unread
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
	.byte $10, $80                                                ; $9C2E unread
dat_1C_9C30:
	.byte $F8, $75, $08, $F8, $F8, $77, $08, $00, $80             ; $9C30 unread
dat_1C_9C39:
	.byte $F8, $79, $08, $F8, $F8, $7B, $08, $00, $80, $F8, $7B, $48, $F8, $F8, $79, $48; $9C39 unread
	.byte $00, $80, $F8, $77, $48, $F8, $F8, $75, $48, $00, $80   ; $9C49 unread
dat_1C_9C54:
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
	.byte $6F, $6F, $02, $7C, $2C, $06, $39                       ; $9E91 unread

sub_1C_9E98:
	lda $25                     ; $9E98  ; (not seen executing)
	sta $05D0,x                 ; $9E9A  ; (not seen executing)
	lda $26                     ; $9E9D  ; (not seen executing)
	sta $05F0,x                 ; $9E9F  ; (not seen executing)
	lda $27                     ; $9EA2  ; (not seen executing)
	sta $0650,x                 ; $9EA4  ; (not seen executing)
	lda $28                     ; $9EA7  ; (not seen executing)
	sta $0670,x                 ; $9EA9  ; (not seen executing)
	rts                         ; $9EAC  ; (not seen executing)

sub_1C_9EAD:
	rts                         ; $9EAD  ; (not seen executing)
	.byte $60                                                     ; $9EAE unread

sub_1C_9EAF:
	lda $B0,x                   ; $9EAF  ; (not seen executing)
	ora #$40                    ; $9EB1  ; (not seen executing)
	sta $B0,x                   ; $9EB3  ; (not seen executing)
	rts                         ; $9EB5  ; (not seen executing)

sub_1C_9EB6:
	lda $B0,x                   ; $9EB6  ; (not seen executing)
	and #$BF                    ; $9EB8  ; (not seen executing)
	sta $B0,x                   ; $9EBA  ; (not seen executing)
	rts                         ; $9EBC  ; (not seen executing)
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9EBD unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9ECD unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9EDD unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9EED unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9EFD unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F0D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F1D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F2D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F3D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F4D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F5D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F6D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F7D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F8D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F9D unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9FAD unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9FBD unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9FCD unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9FDD unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9FED unread
	.byte $00, $00, $00                                           ; $9FFD unread

