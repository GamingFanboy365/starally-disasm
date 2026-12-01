; BANK_00: ROM chunks $00, $01
.include "symbols.inc"
.include "globals.inc"
.segment "BANK_00"

; ROM chunk $00  file offset $00010-$0100F  mapped at $8000-$8FFF
; switchable 4K bank (paged into $8000-$9FFF through $4040/$4041)
; coverage: 3428 code bytes (3227 seen executing), 262 data bytes read, 0 gfx, 406 never touched

MasterTables:  ; module/stage tables, see docs/game/engine.md
	.byte $09, $09, $09, $02, $E6, $02, $E6, $02, $E6, $D3, $E6, $D3, $E6, $D3, $E6, $80; $8000 read
	.byte $87, $5E, $8F, $3C, $97, $88, $87, $66, $8F, $44, $97, $9E, $87, $7C, $8F, $61; $8010 read
	.byte $97, $04, $04, $05, $05, $97, $8E, $09, $9C, $B8, $8F, $A4, $9E, $00, $80, $B1; $8020 read
	.byte $8E, $00, $80, $D4, $8F, $00, $8A, $B1, $98, $00, $8A, $D4, $99, $48, $8E, $A1; $8030 read
	.byte $9B, $50, $8F, $3C, $9E, $57, $8E, $C9, $9B, $78, $8F, $64, $9E; $8040 read
	ldx #$00                    ; $804D
	lda paused                  ; $804F
	bne loc_00_805E             ; $8051
	lda player_flags,x          ; $8053
	bpl loc_00_8069             ; $8055
	txa                         ; $8057
	pha                         ; $8058
	jsr UpdatePlayer            ; $8059
	pla                         ; $805C
	tax                         ; $805D
loc_00_805E:
	lda player_flags,x          ; $805E
	bpl loc_00_8069             ; $8060
	txa                         ; $8062
	pha                         ; $8063
	jsr DrawPlayer              ; $8064
	pla                         ; $8067
	tax                         ; $8068
loc_00_8069:
	rts                         ; $8069

UpdatePlayer:  ; per player x: state player_state,x (0 = playing, 1 = dying/respawn)
	lda player_state,x          ; $806A
	asl a                       ; $806C
	tay                         ; $806D
	lda dat_00_807B,y           ; $806E
	sta $25                     ; $8071
	lda dat_00_807B+1,y         ; $8073
	sta $26                     ; $8076
	jmp ($0025)                 ; $8078
dat_00_807B:
	.word loc_00_807F, loc_00_83A5
loc_00_807F:
	lda player_flags,x          ; $807F
	and #$20                    ; $8081
	beq loc_00_8089             ; $8083
	jsr PlayerLaunchMove        ; $8085
	rts                         ; $8088
loc_00_8089:
	ldy $96                     ; $8089
	ldx cur_player              ; $808B
	lda joy_held,x              ; $808E
	and #$03                    ; $8090
	asl a                       ; $8092
	tax                         ; $8093
	lda dat_00_8326,x           ; $8094
	sta $25                     ; $8097
	lda dat_00_8326+1,x         ; $8099
	sta $26                     ; $809C
	jsr JumpVia25               ; $809E
	ldx cur_player              ; $80A1
	lda joy_held,x              ; $80A4
	lsr a                       ; $80A6
	lsr a                       ; $80A7
	and #$03                    ; $80A8
	asl a                       ; $80AA
	tax                         ; $80AB
	lda dat_00_832E,x           ; $80AC
	sta $25                     ; $80AF
	lda dat_00_832E+1,x         ; $80B1
	sta $26                     ; $80B4
	jsr JumpVia25               ; $80B6
	ldx cur_player              ; $80B9
	lda joy_pressed,x           ; $80BC
	and #$80                    ; $80BE
	beq loc_00_80CA             ; $80C0
	lda #$13                    ; $80C2
	sta sound_request           ; $80C4
	jsr FirePlayerWeapon        ; $80C7
loc_00_80CA:
	jsr UpdateInvincibility     ; $80CA
	rts                         ; $80CD

UpdateInvincibility:  ; blink while $0986 counts down after a respawn
	lda invincible_timer        ; $80CE
	beq loc_00_80EA             ; $80D1
	dec invincible_timer        ; $80D3
	beq loc_00_80E3             ; $80D6
	and #$03                    ; $80D8
	bne loc_00_80EA             ; $80DA
	lda player_flags            ; $80DC
	eor #$01                    ; $80DE
	sta player_flags            ; $80E0
	rts                         ; $80E2
loc_00_80E3:
	lda player_flags            ; $80E3
	and #$BE                    ; $80E5
	sta player_flags            ; $80E7
	rts                         ; $80E9
loc_00_80EA:
	rts                         ; $80EA

PlayerLaunchMove:  ; moves the ship up during the launch, then parks it at the start position
	lda player_y                ; $80EB
	sec                         ; $80EE
	sbc #$08                    ; $80EF
	sta player_y                ; $80F1
	cmp #$F8                    ; $80F4
	bcc loc_00_8107             ; $80F6
	jsr sub_01_9E64             ; $80F8
	lsr player_flags            ; $80FB
	lda #$80                    ; $80FD
	sta player_x                ; $80FF
	lda #$B0                    ; $8102
	sta player_y                ; $8104
loc_00_8107:
	rts                         ; $8107
	.byte $00, $00, $00, $00, $00, $00, $00, $00                  ; $8108 unread

FirePlayerWeapon:  ; dispatch on weapon (5 weapon types)
	lda weapon                  ; $8110
	asl a                       ; $8112
	tay                         ; $8113
	lda WeaponFireTable,y       ; $8114
	sta $25                     ; $8117
	lda WeaponFireTable+1,y     ; $8119
	sta $26                     ; $811C
	jmp ($0025)                 ; $811E
WeaponFireTable:
	.word loc_00_8130, loc_00_8199, loc_00_8244, loc_00_82B0, loc_00_81FF
	.byte $04, $06, $03, $05, $05                                 ; $812B unread
loc_00_8130:
	ldy weapon_level            ; $8130
	lda dat_00_816F,y           ; $8132
	jsr ListFreeObjectSlots     ; $8135
	bmi loc_00_816E             ; $8138
	ldy weapon_level            ; $813A
	ldx dat_00_816F,y           ; $813C
loc_00_813F:
	ldy $0970,x                 ; $813F
	lda #$9F                    ; $8142
	sta a:$00A0,y               ; $8144
	lda #$01                    ; $8147
	sta pshot_type,y            ; $8149
	lda dat_00_8171,x           ; $814C
	sta $0510,y                 ; $814F
	lda player_x                ; $8152
	sta pshot_x,y               ; $8155
	lda player_y                ; $8158
	sta pshot_y,y               ; $815B
	jsr sub_00_8177             ; $815E
	lda $25                     ; $8161
	sta $0550,y                 ; $8163
	lda $26                     ; $8166
	sta $0590,y                 ; $8168
	dex                         ; $816B
	bne loc_00_813F             ; $816C
loc_00_816E:
	rts                         ; $816E
dat_00_816F:
	.byte $01, $03                                                ; $816F read
dat_00_8171:
	.byte $05                                                     ; $8171 unread
	.byte $00, $01, $02                                           ; $8172 read
	.byte $03, $04                                                ; $8175 unread

sub_00_8177:
	lda weapon_level            ; $8177
	bne loc_00_8184             ; $8179
	lda #$00                    ; $817B
	sta $25                     ; $817D
	lda #$F6                    ; $817F
	sta $26                     ; $8181
	rts                         ; $8183
loc_00_8184:
	lda dat_00_818E,x           ; $8184
	sta $25                     ; $8187
	lda dat_00_8193,x           ; $8189
	sta $26                     ; $818C

dat_00_818E:
	rts                         ; $818E
	.byte $00, $02, $FE                                           ; $818F read
	.byte $04                                                     ; $8192 unread
dat_00_8193:
	.byte $FC                                                     ; $8193 unread
	.byte $F6, $F7, $F7                                           ; $8194 read
	.byte $F8, $F8                                                ; $8197 unread
loc_00_8199:
	lda #$03                    ; $8199
	jsr ListFreeObjectSlots     ; $819B
	bmi loc_00_81DD             ; $819E
	inc $95                     ; $81A0
	ldy weapon_level            ; $81A2
	ldx dat_00_81DE,y           ; $81A4
loc_00_81A7:
	ldy $0970,x                 ; $81A7
	lda #$DE                    ; $81AA
	sta a:$00A0,y               ; $81AC
	lda #$02                    ; $81AF
	sta pshot_type,y            ; $81B1
	jsr sub_00_81E1             ; $81B4
	sta $0510,y                 ; $81B7
	jsr sub_00_81EF             ; $81BA
	clc                         ; $81BD
	adc player_x                ; $81BE
	sta pshot_x,y               ; $81C1
	lda player_y                ; $81C4
	sec                         ; $81C7
	sbc #$04                    ; $81C8
	sta pshot_y,y               ; $81CA
	lda #$00                    ; $81CD
	sta $0550,y                 ; $81CF
	sta $0590,y                 ; $81D2
	txa                         ; $81D5
	asl a                       ; $81D6
	sta $05A0,y                 ; $81D7
	dex                         ; $81DA
	bne loc_00_81A7             ; $81DB
loc_00_81DD:
	rts                         ; $81DD
dat_00_81DE:
	.byte $01                                                     ; $81DE read
	.byte $03, $03                                                ; $81DF unread

sub_00_81E1:
	lda weapon_level            ; $81E1
	cmp #$02                    ; $81E3
	bne loc_00_81EC             ; $81E5
	lda $95                     ; $81E7  ; (not seen executing)
	and #$01                    ; $81E9  ; (not seen executing)
	rts                         ; $81EB  ; (not seen executing)
loc_00_81EC:
	lda #$04                    ; $81EC
	rts                         ; $81EE

sub_00_81EF:
	lda weapon_level            ; $81EF
	beq loc_00_81FE             ; $81F1
	lda $95                     ; $81F3  ; (not seen executing)
	and #$01                    ; $81F5  ; (not seen executing)
	bne loc_00_81FC             ; $81F7  ; (not seen executing)
	lda #$F9                    ; $81F9  ; (not seen executing)
	rts                         ; $81FB  ; (not seen executing)
loc_00_81FC:
	lda #$07                    ; $81FC  ; (not seen executing)
loc_00_81FE:
	rts                         ; $81FE
loc_00_81FF:
	ldy #$07                    ; $81FF
loc_00_8201:
	lda a:$00A0,y               ; $8201
	bpl loc_00_820A             ; $8204
	dey                         ; $8206
	bpl loc_00_8201             ; $8207
	rts                         ; $8209  ; (not seen executing)
loc_00_820A:
	lda #$8E                    ; $820A
	sta a:$00A0,y               ; $820C
	lda player_x                ; $820F
	sta pshot_x,y               ; $8212
	lda player_y                ; $8215
	sta pshot_y,y               ; $8218
	lda weapon_level            ; $821B
	cmp #$02                    ; $821D
	bne loc_00_8223             ; $821F
	lda #$03                    ; $8221  ; (not seen executing)
loc_00_8223:
	sta $0510,y                 ; $8223
	lda #$00                    ; $8226
	sta $0550,y                 ; $8228
	sta $0540,y                 ; $822B
	sta $0580,y                 ; $822E
	lda #$F8                    ; $8231
	sta $0590,y                 ; $8233
	lda #$03                    ; $8236
	sta pshot_type,y            ; $8238
	lda #$C0                    ; $823B
	sta $05A0,y                 ; $823D
	sta $05B0,y                 ; $8240
	rts                         ; $8243
loc_00_8244:
	ldy weapon_level            ; $8244
	lda dat_00_8286,y           ; $8246
	jsr ListFreeObjectSlots     ; $8249
	bmi loc_00_8285             ; $824C
	ldy weapon_level            ; $824E
	ldx dat_00_8286,y           ; $8250
loc_00_8253:
	ldy $0970,x                 ; $8253
	lda #$9F                    ; $8256
	sta a:$00A0,y               ; $8258
	lda #$04                    ; $825B
	sta pshot_type,y            ; $825D
	lda #$00                    ; $8260
	sta $0510,y                 ; $8262
	sta $0550,y                 ; $8265
	lda #$F4                    ; $8268
	sta $0590,y                 ; $826A
	jsr sub_00_8289             ; $826D
	lda player_x                ; $8270
	clc                         ; $8273
	adc $27                     ; $8274
	sta pshot_x,y               ; $8276
	lda player_y                ; $8279
	clc                         ; $827C
	adc $29                     ; $827D
	sta pshot_y,y               ; $827F
	dex                         ; $8282
	bne loc_00_8253             ; $8283
loc_00_8285:
	rts                         ; $8285
dat_00_8286:
	.byte $02, $03, $04                                           ; $8286 read

sub_00_8289:
	lda weapon_level            ; $8289
	cmp #$01                    ; $828B
	beq loc_00_829A             ; $828D
	lda dat_00_82A4,x           ; $828F
	sta $27                     ; $8292
	lda dat_00_82A8,x           ; $8294
	sta $29                     ; $8297
	rts                         ; $8299
loc_00_829A:
	lda dat_00_82AC,x           ; $829A
	sta $27                     ; $829D
	lda dat_00_82A9,x           ; $829F
	sta $29                     ; $82A2

dat_00_82A4:
	rts                         ; $82A4
	.byte $F8, $08, $F0                                           ; $82A5 read
dat_00_82A8:
	.byte $10                                                     ; $82A8 read
dat_00_82A9:
	.byte $00, $00, $0C                                           ; $82A9 read
dat_00_82AC:
	.byte $0C, $00, $F4, $0C                                      ; $82AC read
loc_00_82B0:
	ldy weapon_level            ; $82B0
	lda dat_00_82E2,y           ; $82B2
	jsr ListFreeObjectSlots     ; $82B5
	bmi loc_00_82E1             ; $82B8
	ldy weapon_level            ; $82BA
	ldx dat_00_82E2,y           ; $82BC
loc_00_82BF:
	ldy $0970,x                 ; $82BF
	lda #$9F                    ; $82C2
	sta a:$00A0,y               ; $82C4
	lda #$05                    ; $82C7
	sta pshot_type,y            ; $82C9
	jsr sub_00_82E5             ; $82CC
	sta $0510,y                 ; $82CF
	lda player_x                ; $82D2
	sta pshot_x,y               ; $82D5
	lda player_y                ; $82D8
	sta pshot_y,y               ; $82DB
	dex                         ; $82DE
	bne loc_00_82BF             ; $82DF
loc_00_82E1:
	rts                         ; $82E1
dat_00_82E2:
	.byte $03, $04                                                ; $82E2 read
	.byte $05                                                     ; $82E4 unread

sub_00_82E5:
	lda weapon_level            ; $82E5
	cmp #$01                    ; $82E7
	beq loc_00_82FB             ; $82E9
	lda dat_00_830F,x           ; $82EB
	sta $0550,y                 ; $82EE
	lda dat_00_8314,x           ; $82F1
	sta $0590,y                 ; $82F4
	lda dat_00_830A,x           ; $82F7
	rts                         ; $82FA
loc_00_82FB:
	lda dat_00_831D,x           ; $82FB
	sta $0550,y                 ; $82FE
	lda dat_00_8321,x           ; $8301
	sta $0590,y                 ; $8304
	lda dat_00_8319,x           ; $8307

dat_00_830A:
	rts                         ; $830A
	.byte $00, $02, $03                                           ; $830B read
	.byte $04                                                     ; $830E unread
dat_00_830F:
	.byte $05                                                     ; $830F unread
	.byte $00, $FB, $05                                           ; $8310 read
	.byte $FB                                                     ; $8313 unread
dat_00_8314:
	.byte $05                                                     ; $8314 unread
	.byte $F7, $F9, $F9                                           ; $8315 read
	.byte $07                                                     ; $8318 unread
dat_00_8319:
	.byte $07                                                     ; $8319 unread
	.byte $00, $02, $03                                           ; $831A read
dat_00_831D:
	.byte $01, $00, $FB, $05                                      ; $831D read
dat_00_8321:
	.byte $00, $F7, $F9, $F9, $09                                 ; $8321 read
dat_00_8326:
	.word loc_00_8336, loc_00_8347, loc_00_836A, loc_00_8336
dat_00_832E:
	.word loc_C6DC, loc_00_8383, loc_00_8394, loc_C6DC
loc_00_8336:
	lda $0980                   ; $8336
	cmp #$05                    ; $8339
	beq loc_00_8346             ; $833B
	bcs loc_00_8343             ; $833D
	inc $0980                   ; $833F
	rts                         ; $8342
loc_00_8343:
	dec $0980                   ; $8343
loc_00_8346:
	rts                         ; $8346
loc_00_8347:
	lda player_x                ; $8347
	sec                         ; $834A
	adc dat_00_8362,y           ; $834B
	cmp #$F4                    ; $834E
	bcc loc_00_8354             ; $8350
	lda #$F4                    ; $8352
loc_00_8354:
	sta player_x                ; $8354
	lda $0980                   ; $8357
	cmp #$0A                    ; $835A
	beq loc_00_8361             ; $835C
	inc $0980                   ; $835E
loc_00_8361:
	rts                         ; $8361
dat_00_8362:
	.byte $01, $02                                                ; $8362 unread
	.byte $03                                                     ; $8364 read
	.byte $04, $05, $04, $03, $02                                 ; $8365 unread
loc_00_836A:
	lda player_x                ; $836A
	clc                         ; $836D
	sbc dat_00_8362,y           ; $836E
	cmp #$0C                    ; $8371
	bcs loc_00_8377             ; $8373
	lda #$0C                    ; $8375
loc_00_8377:
	sta player_x                ; $8377
	lda $0980                   ; $837A
	beq loc_00_8382             ; $837D
	dec $0980                   ; $837F
loc_00_8382:
	rts                         ; $8382
loc_00_8383:
	lda player_y                ; $8383
	sec                         ; $8386
	adc dat_00_8362,y           ; $8387
	cmp #$C7                    ; $838A
	bcc loc_00_8390             ; $838C
	lda #$C7                    ; $838E
loc_00_8390:
	sta player_y                ; $8390
	rts                         ; $8393
loc_00_8394:
	lda player_y                ; $8394
	clc                         ; $8397
	sbc dat_00_8362,y           ; $8398
	cmp #$30                    ; $839B
	bcs loc_00_83A1             ; $839D
	lda #$30                    ; $839F
loc_00_83A1:
	sta player_y                ; $83A1
	rts                         ; $83A4
loc_00_83A5:
	inc invincible_timer,x      ; $83A5
	lda invincible_timer,x      ; $83A8
	lsr a                       ; $83AB
	lsr a                       ; $83AC
	lsr a                       ; $83AD
	lsr a                       ; $83AE
	sta $0980,x                 ; $83AF
	cmp #$04                    ; $83B2
	bne loc_00_83E1             ; $83B4
	sta player_flags,x          ; $83B6
	cpx #$00                    ; $83B8
	bne loc_00_83D2             ; $83BA
	dec lives                   ; $83BC
	bmi loc_00_83D3             ; $83BF
	lda $0989                   ; $83C1
	pha                         ; $83C4
	jsr InitPlayers             ; $83C5
	pla                         ; $83C8
	sta $0989                   ; $83C9
	lda player_flags            ; $83CC
	ora #$40                    ; $83CE
	sta player_flags            ; $83D0
loc_00_83D2:
	rts                         ; $83D2
loc_00_83D3:
	lda #$00                    ; $83D3
	sta $098E                   ; $83D5
	sta $86                     ; $83D8
	jsr sub_D707                ; $83DA
	jsr sub_D206                ; $83DD
loc_00_83E0:
	rts                         ; $83E0
loc_00_83E1:
	cpx #$00                    ; $83E1
	bne loc_00_83E0             ; $83E3
	ldy #$0F                    ; $83E5
loc_00_83E7:
	lda a:$00A0,y               ; $83E7
	bpl loc_00_83F0             ; $83EA
	dey                         ; $83EC
	bpl loc_00_83E7             ; $83ED
	rts                         ; $83EF  ; (not seen executing)
loc_00_83F0:
	lda #$01                    ; $83F0
	jsr sub_00_847D             ; $83F2
	lda $25                     ; $83F5
	clc                         ; $83F7
	adc player_x                ; $83F8
	sta pshot_x,y               ; $83FB
	lda #$00                    ; $83FE
	sta $0510,y                 ; $8400
	sta $05A0,y                 ; $8403
	adc $26                     ; $8406
	bne loc_00_8427             ; $8408
	lda $27                     ; $840A
	clc                         ; $840C
	adc player_y                ; $840D
	sta pshot_y,y               ; $8410
	lda #$00                    ; $8413
	adc $28                     ; $8415
	bne loc_00_8427             ; $8417
	lda frame_tick              ; $8419
	and #$01                    ; $841B
	ora #$AE                    ; $841D
	sta a:$00A0,y               ; $841F
	lda #$07                    ; $8422
	sta pshot_type,y            ; $8424
loc_00_8427:
	rts                         ; $8427

InitPlayers:
	ldx #$00                    ; $8428
	stx weapon_level            ; $842A
	stx weapon                  ; $842C
	ldx #$00                    ; $842E
	lda dat_00_845D,x           ; $8430
	sta player_flags,x          ; $8433
	lda dat_00_8461,x           ; $8435
	sta player_state,x          ; $8438
	lda dat_00_8465,x           ; $843A
	sta $0980,x                 ; $843D
	lda dat_00_8469,x           ; $8440
	sta invincible_timer,x      ; $8443
	lda dat_00_846D,x           ; $8446
	sta $0988,x                 ; $8449
	lda dat_00_8471,x           ; $844C
	sta $0989,x                 ; $844F
	lda #$80                    ; $8452
	sta player_x                ; $8454
	lda #$B0                    ; $8457
	sta player_y                ; $8459
	rts                         ; $845C
dat_00_845D:
	.byte $8A                                                     ; $845D read
	.byte $0B, $0B, $8E                                           ; $845E unread
dat_00_8461:
	.byte $00                                                     ; $8461 read
	.byte $02, $02, $03                                           ; $8462 unread
dat_00_8465:
	.byte $05                                                     ; $8465 read
	.byte $08, $08, $00                                           ; $8466 unread
dat_00_8469:
	.byte $80                                                     ; $8469 read
	.byte $20, $60, $00                                           ; $846A unread
dat_00_846D:
	.byte $00                                                     ; $846D read
	.byte $40, $40, $00                                           ; $846E unread
dat_00_8471:
	.byte $00                                                     ; $8471 read
	.byte $FF, $FF, $00, $20, $E8, $D7, $20, $94, $D3, $E6, $85   ; $8472 unread

sub_00_847D:
	sta $D0                     ; $847D
	lda #$4F                    ; $847F
	clc                         ; $8481
	adc rng_b                   ; $8482
	sta $25                     ; $8484
	lda #$9D                    ; $8486
	sta $26                     ; $8488
	lda ($25),y                 ; $848A
	sta $27                     ; $848C
	lda #$4F                    ; $848E
	clc                         ; $8490
	adc rng_a                   ; $8491
	sta $25                     ; $8493
	lda ($25),y                 ; $8495
	sta $25                     ; $8497
	lda #$00                    ; $8499
	sta $26                     ; $849B
	sta $28                     ; $849D
loc_00_849F:
	lda $25                     ; $849F
	cmp #$80                    ; $84A1
	ror a                       ; $84A3
	sta $25                     ; $84A4
	lda $27                     ; $84A6
	cmp #$80                    ; $84A8
	ror a                       ; $84AA
	sta $27                     ; $84AB
	dec $D0                     ; $84AD
	bpl loc_00_849F             ; $84AF
	lda $25                     ; $84B1
	bpl loc_00_84B7             ; $84B3
	dec $26                     ; $84B5
loc_00_84B7:
	lda $27                     ; $84B7
	bpl loc_00_84BD             ; $84B9
	dec $28                     ; $84BB
loc_00_84BD:
	rts                         ; $84BD
loc_00_84BE:
	rts                         ; $84BE  ; (not seen executing)

DrawPlayer:
	cpx #$00                    ; $84BF
	beq loc_00_84CA             ; $84C1
	txa                         ; $84C3  ; (not seen executing)
	eor frame_tick              ; $84C4  ; (not seen executing)
	and #$01                    ; $84C6  ; (not seen executing)
	beq loc_00_84BE             ; $84C8  ; (not seen executing)
loc_00_84CA:
	lda player_y,x              ; $84CA
	sta $53                     ; $84CD
	lda player_x,x              ; $84CF
	sta $51                     ; $84D2
	lda player_state,x          ; $84D4
	asl a                       ; $84D6
	tay                         ; $84D7
	lda dat_01_94A5,y           ; $84D8
	sta $25                     ; $84DB
	lda dat_01_94A5+1,y         ; $84DD
	sta $26                     ; $84E0
	lda $0980,x                 ; $84E2
	asl a                       ; $84E5
	tay                         ; $84E6
	lda player_flags,x          ; $84E7
	jmp DrawObjectSprite        ; $84E9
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
	lda paused                  ; $84FA
	bne loc_00_850F             ; $84FC
	lda $A0,x                   ; $84FE
	bpl loc_00_851A             ; $8500
	txa                         ; $8502
	pha                         ; $8503
	jsr UpdatePlayerShots       ; $8504
	pla                         ; $8507
	tax                         ; $8508
	pha                         ; $8509
	jsr MovePlayerShotsPhysics  ; $850A
	pla                         ; $850D
	tax                         ; $850E
loc_00_850F:
	lda $A0,x                   ; $850F
	bpl loc_00_851A             ; $8511
	txa                         ; $8513
	pha                         ; $8514
	jsr DrawPlayerShots         ; $8515
	pla                         ; $8518
	tax                         ; $8519
loc_00_851A:
	inx                         ; $851A
	cpx #$10                    ; $851B
	bne loc_00_8521             ; $851D
	ldx #$00                    ; $851F
loc_00_8521:
	cpx $8F                     ; $8521
	bne loc_00_84FA             ; $8523
	rts                         ; $8525

UpdatePlayerShots:  ; dispatch on pshot_type,x
	lda pshot_type,x            ; $8526
	asl a                       ; $8529
	tay                         ; $852A
	lda dat_00_8538,y           ; $852B
	sta $25                     ; $852E
	lda dat_00_8538+1,y         ; $8530
	sta $26                     ; $8533
	jmp ($0025)                 ; $8535
dat_00_8538:
	.word loc_00_8548, MovePlayerShot, loc_00_85C8, loc_00_862A, MovePlayerShot, MovePlayerShot, MovePlayerShot, loc_00_871B
loc_00_8548:
	lda $A0,x                   ; $8548
	ora #$2C                    ; $854A
	sta $A0,x                   ; $854C
	inc $0510,x                 ; $854E
	lda $0510,x                 ; $8551
	cmp #$04                    ; $8554
	bne loc_00_855A             ; $8556
	sta $A0,x                   ; $8558
loc_00_855A:
	rts                         ; $855A

MovePlayerShot:
	lda pshot_x,x               ; $855B
	sta $25                     ; $855E
	lda pshot_y,x               ; $8560
	sta $26                     ; $8563
	jsr sub_00_8570             ; $8565
	rts                         ; $8568
	.byte $00, $00, $00, $00, $00, $00, $00                       ; $8569 unread

sub_00_8570:
	lda $3A                     ; $8570
	beq loc_00_85AA             ; $8572
	lda $25                     ; $8574  ; (not seen executing)
	clc                         ; $8576  ; (not seen executing)
	adc scroll_y                ; $8577  ; (not seen executing)
	tay                         ; $8579  ; (not seen executing)
	lda #$00                    ; $857A  ; (not seen executing)
	adc ppuctrl_shadow          ; $857C  ; (not seen executing)
	lsr a                       ; $857E  ; (not seen executing)
	bcs loc_00_85AB             ; $857F  ; (not seen executing)
	tya                         ; $8581  ; (not seen executing)
	lsr a                       ; $8582  ; (not seen executing)
	lsr a                       ; $8583  ; (not seen executing)
	lsr a                       ; $8584  ; (not seen executing)
	sta $25                     ; $8585  ; (not seen executing)
	lda $26                     ; $8587  ; (not seen executing)
	ldy #$08                    ; $8589  ; (not seen executing)
	sty $26                     ; $858B  ; (not seen executing)
	clc                         ; $858D  ; (not seen executing)
	adc scroll_x                ; $858E  ; (not seen executing)
	bcs loc_00_8596             ; $8590  ; (not seen executing)
	cmp #$F0                    ; $8592  ; (not seen executing)
	bcc loc_00_859E             ; $8594  ; (not seen executing)
loc_00_8596:
	sbc #$F0                    ; $8596  ; (not seen executing)
	cmp #$F0                    ; $8598  ; (not seen executing)
	bcc loc_00_859E             ; $859A  ; (not seen executing)
	sbc #$F0                    ; $859C  ; (not seen executing)
loc_00_859E:
	and #$F8                    ; $859E  ; (not seen executing)
	asl a                       ; $85A0  ; (not seen executing)
	rol $26                     ; $85A1  ; (not seen executing)
	asl a                       ; $85A3  ; (not seen executing)
	rol $26                     ; $85A4  ; (not seen executing)
	ora $25                     ; $85A6  ; (not seen executing)
	sta $25                     ; $85A8  ; (not seen executing)
loc_00_85AA:
	rts                         ; $85AA
loc_00_85AB:
	lda #$00                    ; $85AB  ; (not seen executing)
	sta $26                     ; $85AD  ; (not seen executing)
	rts                         ; $85AF  ; (not seen executing)
	.byte $E0, $20                                                ; $85B0 unread

sub_00_85B2:
	iny                         ; $85B2
	cpy #$20                    ; $85B3
	bne loc_00_85B9             ; $85B5
	ldy #$00                    ; $85B7
loc_00_85B9:
	rts                         ; $85B9
loc_00_85BA:
	dec $05A0,x                 ; $85BA
	bpl loc_00_85C4             ; $85BD
	lda #$F8                    ; $85BF
	sta $0590,x                 ; $85C1
loc_00_85C4:
	rts                         ; $85C4
dat_00_85C5:
	.byte $FA, $06, $00                                           ; $85C5 unread
loc_00_85C8:
	jsr MovePlayerShot          ; $85C8
	lda $05A0,x                 ; $85CB
	bpl loc_00_85BA             ; $85CE
	ldy $0510,x                 ; $85D0
	cpy #$02                    ; $85D3
	bcs loc_00_8614             ; $85D5
	lda #$00                    ; $85D7  ; (not seen executing)
	sta $D1                     ; $85D9  ; (not seen executing)
	ldy #$1F                    ; $85DB  ; (not seen executing)
loc_00_85DD:
	lda a:obj_active,y          ; $85DD  ; (not seen executing)
	bpl loc_00_8611             ; $85E0  ; (not seen executing)
	lda $0730,y                 ; $85E2  ; (not seen executing)
	bmi loc_00_8611             ; $85E5  ; (not seen executing)
	beq loc_00_8611             ; $85E7  ; (not seen executing)
	lda pshot_y,x               ; $85E9  ; (not seen executing)
	sec                         ; $85EC  ; (not seen executing)
	sbc obj_y,y                 ; $85ED  ; (not seen executing)
	bmi loc_00_8611             ; $85F0  ; (not seen executing)
	sta $D0                     ; $85F2  ; (not seen executing)
	lda $0510,x                 ; $85F4  ; (not seen executing)
	bne loc_00_8602             ; $85F7  ; (not seen executing)
	lda pshot_x,x               ; $85F9  ; (not seen executing)
	sec                         ; $85FC  ; (not seen executing)
	sbc obj_x,y                 ; $85FD  ; (not seen executing)
	bne loc_00_8609             ; $8600  ; (not seen executing)
loc_00_8602:
	lda obj_x,y                 ; $8602  ; (not seen executing)
	sec                         ; $8605  ; (not seen executing)
	sbc pshot_x,x               ; $8606  ; (not seen executing)
loc_00_8609:
	bcc loc_00_8611             ; $8609  ; (not seen executing)
	sbc $D0                     ; $860B  ; (not seen executing)
	cmp #$F8                    ; $860D  ; (not seen executing)
	bcs loc_00_8615             ; $860F  ; (not seen executing)
loc_00_8611:
	dey                         ; $8611  ; (not seen executing)
	bpl loc_00_85DD             ; $8612  ; (not seen executing)
loc_00_8614:
	rts                         ; $8614
loc_00_8615:
	ldy $0510,x                 ; $8615  ; (not seen executing)
	lda dat_00_85C5,y           ; $8618  ; (not seen executing)
	sta $0550,x                 ; $861B  ; (not seen executing)
	inc $0510,x                 ; $861E  ; (not seen executing)
	inc $0510,x                 ; $8621  ; (not seen executing)
	lda #$FA                    ; $8624  ; (not seen executing)
	sta $0590,x                 ; $8626  ; (not seen executing)
	rts                         ; $8629  ; (not seen executing)
loc_00_862A:
	jsr MovePlayerShot          ; $862A
	ldy $05A0,x                 ; $862D
	bmi loc_00_8637             ; $8630
	lda a:obj_active,y          ; $8632
	bmi loc_00_8657             ; $8635
loc_00_8637:
	ldy $97                     ; $8637
loc_00_8639:
	lda a:obj_active,y          ; $8639
	bpl loc_00_8645             ; $863C
	lda $0730,y                 ; $863E
	bmi loc_00_8645             ; $8641
	bne loc_00_864D             ; $8643
loc_00_8645:
	jsr sub_00_85B2             ; $8645
	cpy $97                     ; $8648
	bne loc_00_8639             ; $864A
	rts                         ; $864C
loc_00_864D:
	tya                         ; $864D
	sta $05A0,x                 ; $864E
	jsr sub_00_85B2             ; $8651
	sty $97                     ; $8654
	tay                         ; $8656
loc_00_8657:
	lda pshot_x,x               ; $8657
	sta $2D                     ; $865A
	lda pshot_y,x               ; $865C
	sta $2E                     ; $865F
	lda $05B0,x                 ; $8661
	sta $2F                     ; $8664
	jsr sub_00_8692             ; $8666
	sta $D0                     ; $8669
	ldy weapon_level            ; $866B
	lda dat_00_868F,y           ; $866D
	beq loc_00_867D             ; $8670
	tay                         ; $8672  ; (not seen executing)
	lda $D0                     ; $8673  ; (not seen executing)
loc_00_8675:
	clc                         ; $8675  ; (not seen executing)
	adc $D0                     ; $8676  ; (not seen executing)
	dey                         ; $8678  ; (not seen executing)
	bne loc_00_8675             ; $8679  ; (not seen executing)
	sta $D0                     ; $867B  ; (not seen executing)
loc_00_867D:
	lda $05B0,x                 ; $867D
	clc                         ; $8680
	adc $D0                     ; $8681
	sta $05B0,x                 ; $8683
	txa                         ; $8686
	tay                         ; $8687
	lda $05B0,x                 ; $8688
	jmp loc_D3AD                ; $868B
	.byte $60                                                     ; $868E unread
dat_00_868F:
	.byte $00                                                     ; $868F read
	.byte $01, $04                                                ; $8690 unread

sub_00_8692:
	stx $34                     ; $8692
	lda $2F                     ; $8694
	jsr sub_00_86DC             ; $8696
	lda $29                     ; $8699
	sta $2B                     ; $869B
	lda $2A                     ; $869D
	sta $2C                     ; $869F
	lda $2F                     ; $86A1
	sec                         ; $86A3
	sbc #$02                    ; $86A4
	jsr sub_00_86DC             ; $86A6
	lda $2A                     ; $86A9
	cmp $2C                     ; $86AB
	bne loc_00_86B5             ; $86AD
	lda $29                     ; $86AF
	cmp $2B                     ; $86B1
	beq loc_00_86CD             ; $86B3
loc_00_86B5:
	bcc loc_00_86D7             ; $86B5
	lda $2F                     ; $86B7
	clc                         ; $86B9
	adc #$02                    ; $86BA
	jsr sub_00_86DC             ; $86BC
	lda $2A                     ; $86BF
	cmp $2C                     ; $86C1
	bne loc_00_86CB             ; $86C3
	lda $29                     ; $86C5
	cmp $2B                     ; $86C7
	beq loc_00_86CD             ; $86C9
loc_00_86CB:
	bcc loc_00_86D2             ; $86CB
loc_00_86CD:
	ldx $34                     ; $86CD
	lda #$00                    ; $86CF
	rts                         ; $86D1
loc_00_86D2:
	ldx $34                     ; $86D2
	lda #$01                    ; $86D4
	rts                         ; $86D6
loc_00_86D7:
	ldx $34                     ; $86D7
	lda #$FF                    ; $86D9
	rts                         ; $86DB

sub_00_86DC:
	jsr AngleToVelocity         ; $86DC
	lda $2D                     ; $86DF
	clc                         ; $86E1
	adc $26                     ; $86E2
	sec                         ; $86E4
	sbc obj_x,y                 ; $86E5
	bcs loc_00_86EF             ; $86E8
	eor #$FF                    ; $86EA
	clc                         ; $86EC
	adc #$01                    ; $86ED
loc_00_86EF:
	jsr sub_01_9446             ; $86EF
	lda $25                     ; $86F2
	sta $29                     ; $86F4
	lda $26                     ; $86F6
	sta $2A                     ; $86F8
	lda $2E                     ; $86FA
	clc                         ; $86FC
	adc $28                     ; $86FD
	sec                         ; $86FF
	sbc obj_y,y                 ; $8700
	bcs loc_00_870A             ; $8703
	eor #$FF                    ; $8705
	clc                         ; $8707
	adc #$01                    ; $8708
loc_00_870A:
	jsr sub_01_9446             ; $870A
	clc                         ; $870D
	lda $29                     ; $870E
	adc $25                     ; $8710
	sta $29                     ; $8712
	lda $2A                     ; $8714
	adc $26                     ; $8716
	sta $2A                     ; $8718
	rts                         ; $871A
loc_00_871B:
	inc $05A0,x                 ; $871B
	lda $05A0,x                 ; $871E
	cmp #$08                    ; $8721
	beq loc_00_872A             ; $8723
	lsr a                       ; $8725
	sta $0510,x                 ; $8726
	rts                         ; $8729
loc_00_872A:
	lsr $A0,x                   ; $872A
	rts                         ; $872C
loc_00_872D:
	rts                         ; $872D

DrawPlayerShots:
	txa                         ; $872E
	eor frame_tick              ; $872F
	lsr a                       ; $8731
	bcc loc_00_872D             ; $8732
	lda pshot_y,x               ; $8734
	sta $53                     ; $8737
	lda pshot_x,x               ; $8739
	sta $51                     ; $873C
	lda pshot_type,x            ; $873E
	asl a                       ; $8741
	tay                         ; $8742
	lda dat_01_94BF,y           ; $8743
	sta $25                     ; $8746
	lda dat_01_94BF+1,y         ; $8748
	sta $26                     ; $874B
	lda $0510,x                 ; $874D
	asl a                       ; $8750
	tay                         ; $8751
	lda $A0,x                   ; $8752
	jmp DrawObjectSprite        ; $8754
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

MovePlayerShotsPhysics:
	lda $A0,x                   ; $8800
	asl a                       ; $8802
	asl a                       ; $8803
	bmi loc_00_8849             ; $8804
	asl a                       ; $8806
	bmi loc_00_882F             ; $8807
	lda $0520,x                 ; $8809
	adc $0540,x                 ; $880C
	sta $0520,x                 ; $880F
	lda pshot_x,x               ; $8812
	adc $0550,x                 ; $8815
	sta pshot_x,x               ; $8818
	clc                         ; $881B
	adc #$07                    ; $881C
	cmp #$0E                    ; $881E
	bcc loc_00_8850             ; $8820
	lda $0560,x                 ; $8822
	clc                         ; $8825
	adc $0580,x                 ; $8826
	sta $0560,x                 ; $8829
	jmp loc_00_8840             ; $882C
loc_00_882F:
	lda pshot_x,x               ; $882F
	adc $0550,x                 ; $8832
	sta pshot_x,x               ; $8835
	clc                         ; $8838
	adc #$07                    ; $8839
	cmp #$0E                    ; $883B
	bcc loc_00_8850             ; $883D
	clc                         ; $883F
loc_00_8840:
	lda pshot_y,x               ; $8840
	adc $0590,x                 ; $8843
	sta pshot_y,x               ; $8846
loc_00_8849:
	lda pshot_y,x               ; $8849
	cmp #$E0                    ; $884C
	bcc loc_00_8852             ; $884E
loc_00_8850:
	lsr $A0,x                   ; $8850
loc_00_8852:
	rts                         ; $8852
	ldx #$00                    ; $8853
	lda paused                  ; $8855
	bne loc_00_886F             ; $8857
loc_00_8859:
	lda obj_active,x            ; $8859
	bpl loc_00_886A             ; $885B
	txa                         ; $885D
	pha                         ; $885E
	jsr RunObjectHandler        ; $885F
	pla                         ; $8862
	tax                         ; $8863
	pha                         ; $8864
	jsr MoveObject              ; $8865
	pla                         ; $8868
	tax                         ; $8869
loc_00_886A:
	inx                         ; $886A
	cpx #$20                    ; $886B
	bne loc_00_8859             ; $886D
loc_00_886F:
	lda obj_start               ; $886F
	clc                         ; $8871
	adc #$04                    ; $8872
	cmp #$20                    ; $8874
	bcc UpdateObjects           ; $8876
	sbc #$20                    ; $8878

UpdateObjects:  ; walk the 32 object slots, starting at $91, run each active one
	sta obj_start               ; $887A
	tax                         ; $887C
loc_00_887D:
	lda obj_active,x            ; $887D
	bpl loc_00_8888             ; $887F
	txa                         ; $8881
	pha                         ; $8882
	jsr DrawObject              ; $8883
	pla                         ; $8886
	tax                         ; $8887
loc_00_8888:
	inx                         ; $8888
	cpx #$20                    ; $8889
	bne loc_00_888F             ; $888B
	ldx #$00                    ; $888D
loc_00_888F:
	cpx obj_start               ; $888F
	bne loc_00_887D             ; $8891
	rts                         ; $8893

RunObjectHandler:  ; jmp through ObjectHandlerTable[obj_type,x]
	lda obj_type,x              ; $8894
	asl a                       ; $8897
	tay                         ; $8898
	lda ObjectHandlerTable,y    ; $8899
	sta $25                     ; $889C
	lda ObjectHandlerTable+1,y  ; $889E
	sta $26                     ; $88A1
	jmp ($0025)                 ; $88A3

DrawObject:  ; obj_type -> metasprite list at $95EB, frame from $05F0,x
	lda obj_y,x                 ; $88A6
	sta $53                     ; $88A9
	lda obj_x,x                 ; $88AB
	sta $51                     ; $88AE
	lda obj_type,x              ; $88B0
	asl a                       ; $88B3
	tay                         ; $88B4
	lda dat_01_95EB,y           ; $88B5
	sta $25                     ; $88B8
	lda dat_01_95EB+1,y         ; $88BA
	sta $26                     ; $88BD
	lda $05F0,x                 ; $88BF
	asl a                       ; $88C2
	tay                         ; $88C3
	lda obj_active,x            ; $88C4
	jmp DrawObjectSprite        ; $88C6

MoveObject:  ; position += velocity (16-bit)
	lda obj_active,x            ; $88C9
	asl a                       ; $88CB
	asl a                       ; $88CC
	bpl loc_00_88D2             ; $88CD
	jmp loc_00_8915             ; $88CF
loc_00_88D2:
	asl a                       ; $88D2
	bmi loc_00_88FB             ; $88D3
	lda $0610,x                 ; $88D5
	adc obj_dx_lo,x             ; $88D8
	sta $0610,x                 ; $88DB
	lda obj_x,x                 ; $88DE
	adc obj_dx,x                ; $88E1
	sta obj_x,x                 ; $88E4
	clc                         ; $88E7
	adc #$07                    ; $88E8
	cmp #$0E                    ; $88EA
	bcc loc_00_891C             ; $88EC
	lda $0690,x                 ; $88EE
	clc                         ; $88F1
	adc obj_dy_lo,x             ; $88F2
	sta $0690,x                 ; $88F5
	jmp loc_00_890C             ; $88F8
loc_00_88FB:
	lda obj_x,x                 ; $88FB
	adc obj_dx,x                ; $88FE
	sta obj_x,x                 ; $8901
	clc                         ; $8904
	adc #$07                    ; $8905
	cmp #$0E                    ; $8907
	bcc loc_00_891C             ; $8909
	clc                         ; $890B
loc_00_890C:
	lda obj_y,x                 ; $890C
	adc obj_dy,x                ; $890F
	sta obj_y,x                 ; $8912
loc_00_8915:
	lda obj_y,x                 ; $8915
	cmp #$D8                    ; $8918
	bcc loc_00_891E             ; $891A
loc_00_891C:
	lsr obj_active,x            ; $891C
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
	lda paused                  ; $892D
	bne loc_00_8943             ; $892F
	lda eshot_active,x          ; $8931
	bpl loc_00_894F             ; $8934
	txa                         ; $8936
	pha                         ; $8937
	jsr UpdateEnemyShot         ; $8938
	pla                         ; $893B
	tax                         ; $893C
	pha                         ; $893D
	jsr MoveEnemyShot           ; $893E
	pla                         ; $8941
	tax                         ; $8942
loc_00_8943:
	lda eshot_active,x          ; $8943
	bpl loc_00_894F             ; $8946
	txa                         ; $8948
	pha                         ; $8949
	jsr DrawEnemyShot           ; $894A
	pla                         ; $894D
	tax                         ; $894E
loc_00_894F:
	inx                         ; $894F
	cpx #$20                    ; $8950
	bne loc_00_8956             ; $8952
	ldx #$00                    ; $8954
loc_00_8956:
	cpx $92                     ; $8956
	bne loc_00_892D             ; $8958
	rts                         ; $895A

UpdateEnemyShot:  ; dispatch on $07F0,x
	lda eshot_type,x            ; $895B
	asl a                       ; $895E
	tay                         ; $895F
	lda dat_00_896D,y           ; $8960
	sta $25                     ; $8963
	lda dat_00_896D+1,y         ; $8965
	sta $26                     ; $8968
	jmp ($0025)                 ; $896A
dat_00_896D:
	.word loc_00_897F, loc_00_89B1, loc_00_89B1, loc_00_89B1, loc_00_89B1, loc_00_89B1, loc_00_89B1, loc_00_89B1
	.word loc_00_89B2
loc_00_897F:
	inc $0930,x                 ; $897F
	lda $0930,x                 ; $8982
	lsr a                       ; $8985
	lsr a                       ; $8986
	and #$03                    ; $8987
	sta $0810,x                 ; $8989
	rts                         ; $898C

DrawEnemyShot:
	lda eshot_y,x               ; $898D
	sta $53                     ; $8990
	lda eshot_x,x               ; $8992
	sta $51                     ; $8995
	lda eshot_type,x            ; $8997
	asl a                       ; $899A
	tay                         ; $899B
	lda dat_01_9CE6,y           ; $899C
	sta $25                     ; $899F
	lda dat_01_9CE6+1,y         ; $89A1
	sta $26                     ; $89A4
	lda $0810,x                 ; $89A6
	asl a                       ; $89A9
	tay                         ; $89AA
	lda eshot_active,x          ; $89AB
	jmp DrawObjectSprite        ; $89AE
loc_00_89B1:
	rts                         ; $89B1
loc_00_89B2:
	dec $0930                   ; $89B2
	bne loc_00_89C3             ; $89B5
	lsr eshot_active            ; $89B7
	lda #$00                    ; $89BA
	sta $09A4                   ; $89BC
	lda #$01                    ; $89BF
	sta $31                     ; $89C1
loc_00_89C3:
	rts                         ; $89C3

MoveEnemyShot:
	lda eshot_active,x          ; $89C4
	asl a                       ; $89C7
	asl a                       ; $89C8
	bpl loc_00_89CE             ; $89C9
	jmp loc_00_8A11             ; $89CB  ; (not seen executing)
loc_00_89CE:
	asl a                       ; $89CE
	bmi loc_00_89F7             ; $89CF
	lda $08B0,x                 ; $89D1
	adc $08F0,x                 ; $89D4
	sta $08B0,x                 ; $89D7
	lda eshot_x,x               ; $89DA
	adc $0910,x                 ; $89DD
	sta eshot_x,x               ; $89E0
	clc                         ; $89E3
	adc #$07                    ; $89E4
	cmp #$0E                    ; $89E6
	bcc loc_00_8A18             ; $89E8
	lda $0830,x                 ; $89EA
	clc                         ; $89ED
	adc $0870,x                 ; $89EE
	sta $0830,x                 ; $89F1
	jmp loc_00_8A08             ; $89F4
loc_00_89F7:
	lda eshot_x,x               ; $89F7  ; (not seen executing)
	adc $0910,x                 ; $89FA  ; (not seen executing)
	sta eshot_x,x               ; $89FD  ; (not seen executing)
	clc                         ; $8A00  ; (not seen executing)
	adc #$08                    ; $8A01  ; (not seen executing)
	cmp #$10                    ; $8A03  ; (not seen executing)
	bcc loc_00_8A18             ; $8A05  ; (not seen executing)
	clc                         ; $8A07  ; (not seen executing)
loc_00_8A08:
	lda eshot_y,x               ; $8A08
	adc $0890,x                 ; $8A0B
	sta eshot_y,x               ; $8A0E
loc_00_8A11:
	lda eshot_y,x               ; $8A11
	cmp #$D0                    ; $8A14
	bcc loc_00_8A1B             ; $8A16
loc_00_8A18:
	lsr eshot_active,x          ; $8A18
loc_00_8A1B:
	rts                         ; $8A1B
	.byte $18, $7D, $90, $07, $9D, $90, $07, $29, $03, $D0, $03, $4C, $89, $DC, $60; $8A1C unread

DrawObjectSprite:  ; tile/attr offsets from per-palette tables, metasprite ptr from ($25),y
	and #$0F                    ; $8A2B
	tax                         ; $8A2D
	lda dat_00_8A44,x           ; $8A2E
	sta spr_tile_base           ; $8A31
	lda dat_00_8A54,x           ; $8A33
	sta spr_attr_add            ; $8A36
	lda ($25),y                 ; $8A38
	sta ptr16                   ; $8A3A
	iny                         ; $8A3C
	lda ($25),y                 ; $8A3D
	sta ptr16+1                 ; $8A3F
	jmp DrawMetasprite          ; $8A41
dat_00_8A44:
	.byte $00, $00, $00                                           ; $8A44 read
	.byte $00                                                     ; $8A47 unread
	.byte $40, $40                                                ; $8A48 read
	.byte $40, $40, $80, $80                                      ; $8A4A unread
	.byte $80, $80                                                ; $8A4E read
	.byte $C0, $C0                                                ; $8A50 unread
	.byte $C0, $C0                                                ; $8A52 read
dat_00_8A54:
	.byte $00, $01, $02                                           ; $8A54 read
	.byte $03                                                     ; $8A57 unread
	.byte $00, $01                                                ; $8A58 read
	.byte $02, $03, $00, $01                                      ; $8A5A unread
	.byte $02, $03                                                ; $8A5E read
	.byte $00, $01                                                ; $8A60 unread
	.byte $02, $03                                                ; $8A62 read
loc_00_8A64:
	clc                         ; $8A64
	adc obj_dx_lo,x             ; $8A65
	sta obj_dx_lo,x             ; $8A68
	bcc loc_00_8A70             ; $8A6B
	inc obj_dx,x                ; $8A6D
loc_00_8A70:
	rts                         ; $8A70
loc_00_8A71:
	sta $D0                     ; $8A71
	lda obj_dx_lo,x             ; $8A73
	sec                         ; $8A76
	sbc $D0                     ; $8A77
	sta obj_dx_lo,x             ; $8A79
	bcs loc_00_8A81             ; $8A7C
	dec obj_dx,x                ; $8A7E
loc_00_8A81:
	rts                         ; $8A81
loc_00_8A82:
	clc                         ; $8A82
	adc obj_dy_lo,x             ; $8A83
	sta obj_dy_lo,x             ; $8A86
	bcc loc_00_8A8E             ; $8A89
	inc obj_dy,x                ; $8A8B
loc_00_8A8E:
	rts                         ; $8A8E

SubtractObjectY:
	sta $33                     ; $8A8F
	lda obj_dy_lo,x             ; $8A91
	sec                         ; $8A94
	sbc $33                     ; $8A95
	sta obj_dy_lo,x             ; $8A97
	bcs loc_00_8A9F             ; $8A9A
	dec obj_dy,x                ; $8A9C
loc_00_8A9F:
	rts                         ; $8A9F
ObjectHandlerTable:  ; 42 object types; several share loc_00_8AF4 or are a bare rts
	.word loc_00_8AF4, loc_00_8B77, loc_00_8B9F, loc_00_8BAA, loc_00_8D76, loc_00_8DA9, loc_00_8DB6, loc_00_8DEF
	.word loc_00_8AF4, loc_00_8AF4, loc_00_8AF4, loc_00_8DF7, loc_00_8E7E, loc_00_8EC5, loc_00_8FC0, loc_01_90E7
	.word loc_01_922B, loc_00_8AF4, loc_00_8AF4, loc_00_8AF4, loc_00_8AF4, loc_00_8AF4, loc_00_8AF4, loc_00_8AF4
	.word loc_00_8AF4, loc_00_8AF4, loc_00_8AF4, loc_00_8AF4, loc_00_8AF4, loc_00_8AF4, loc_00_8AF4, loc_00_8AF4
	.word loc_00_8CB4, loc_00_8D03, loc_C6DC, loc_C6DC, loc_C6DC, loc_00_8D41, loc_00_8D66, loc_00_8D50
	.word loc_01_9E6F, loc_01_9EEB
loc_00_8AF4:
	lda #$33                    ; $8AF4
	jsr sub_00_8B49             ; $8AF6
	ldy $07B0,x                 ; $8AF9
	beq loc_00_8B16             ; $8AFC
	dey                         ; $8AFE
	beq loc_00_8B26             ; $8AFF
	lda obj_y,x                 ; $8B01
	sec                         ; $8B04
	sbc $0790,x                 ; $8B05
	bne loc_00_8B11             ; $8B08
	sta obj_dx,x                ; $8B0A
	dec $07B0,x                 ; $8B0D
	rts                         ; $8B10
loc_00_8B11:
	lda #$40                    ; $8B11
	jmp loc_00_8A82             ; $8B13
loc_00_8B16:
	inc $07B0,x                 ; $8B16
	lda obj_x,x                 ; $8B19
	bmi loc_00_8B22             ; $8B1C
	dec $0770,x                 ; $8B1E
	rts                         ; $8B21
loc_00_8B22:
	inc $0770,x                 ; $8B22
	rts                         ; $8B25
loc_00_8B26:
	lda obj_y,x                 ; $8B26
	cmp #$40                    ; $8B29
	beq loc_00_8B31             ; $8B2B
	cmp #$A0                    ; $8B2D
	bne loc_00_8B48             ; $8B2F
loc_00_8B31:
	sta $0790,x                 ; $8B31
	inc $07B0,x                 ; $8B34
	lda #$FC                    ; $8B37
	sta obj_dy,x                ; $8B39
	lda #$00                    ; $8B3C
	sec                         ; $8B3E
	sbc $0770,x                 ; $8B3F
	sta $0770,x                 ; $8B42
	sta obj_dx,x                ; $8B45
loc_00_8B48:
	rts                         ; $8B48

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
loc_00_8B77:
	lda #$34                    ; $8B77
	jsr sub_00_8B49             ; $8B79
	lda obj_dx,x                ; $8B7C
	bne loc_00_8B9E             ; $8B7F
	lda obj_y,x                 ; $8B81
	cmp #$A0                    ; $8B84
	bcc loc_00_8B9E             ; $8B86
	lda #$00                    ; $8B88
	sec                         ; $8B8A
	sbc obj_dy,x                ; $8B8B
	sta obj_dy,x                ; $8B8E
	ldy obj_x,x                 ; $8B91
	bpl loc_00_8B9B             ; $8B94
	eor #$FF                    ; $8B96
	clc                         ; $8B98
	adc #$01                    ; $8B99
loc_00_8B9B:
	sta obj_dx,x                ; $8B9B
loc_00_8B9E:
	rts                         ; $8B9E
loc_00_8B9F:
	lda #$34                    ; $8B9F
	jsr sub_00_8B49             ; $8BA1
	lda obj_dx,x                ; $8BA4
	bne loc_00_8BA9             ; $8BA7
loc_00_8BA9:
	rts                         ; $8BA9
loc_00_8BAA:
	lda obj_dx,x                ; $8BAA
	beq loc_00_8BCE             ; $8BAD
	lda #$71                    ; $8BAF
	jsr sub_00_8B49             ; $8BB1
	inc $0770,x                 ; $8BB4
	lda $0770,x                 ; $8BB7
	and #$1F                    ; $8BBA
	bne loc_00_8BC1             ; $8BBC
	jsr EnemyFireAtPlayer       ; $8BBE
loc_00_8BC1:
	lda #$20                    ; $8BC1
	ldy obj_dx,x                ; $8BC3
	bmi loc_00_8BCB             ; $8BC6
	jmp loc_00_8A64             ; $8BC8
loc_00_8BCB:
	jmp loc_00_8A71             ; $8BCB
loc_00_8BCE:
	lda obj_x,x                 ; $8BCE
	bmi loc_00_8BD7             ; $8BD1
	inc obj_dx,x                ; $8BD3
	rts                         ; $8BD6
loc_00_8BD7:
	dec obj_dx,x                ; $8BD7
loc_00_8BDA:
	rts                         ; $8BDA

EnemyFireAtPlayer:
	lda #$03                    ; $8BDB
	jsr ListFreeShotSlots       ; $8BDD
	bmi loc_00_8BDA             ; $8BE0
	lda #$00                    ; $8BE2
	jsr VectorToPlayer          ; $8BE4
	beq loc_00_8BDA             ; $8BE7
	lda $25                     ; $8BE9
	sta $29                     ; $8BEB
	lda $26                     ; $8BED
	sta $2A                     ; $8BEF
	lda $27                     ; $8BF1
	sta $2B                     ; $8BF3
	lda $28                     ; $8BF5
	sta $2C                     ; $8BF7
	jsr HalveVector             ; $8BF9
	jsr HalveVector             ; $8BFC
	ldy $0971                   ; $8BFF
	jsr SetShotVelocity         ; $8C02
	jsr SetShotPositionFromObject; $8C05
	ldy $0972                   ; $8C08
	lda $25                     ; $8C0B
	clc                         ; $8C0D
	adc $2B                     ; $8C0E
	sta $08F0,y                 ; $8C10
	lda $26                     ; $8C13
	adc $2C                     ; $8C15
	sta $0910,y                 ; $8C17
	lda $27                     ; $8C1A
	sec                         ; $8C1C
	sbc $29                     ; $8C1D
	sta $0870,y                 ; $8C1F
	lda $28                     ; $8C22
	sbc $2A                     ; $8C24
	sta $0890,y                 ; $8C26
	jsr SetShotPositionFromObject; $8C29
	ldy $0973                   ; $8C2C
	lda $25                     ; $8C2F
	sec                         ; $8C31
	sbc $2B                     ; $8C32
	sta $08F0,y                 ; $8C34
	lda $26                     ; $8C37
	sbc $2C                     ; $8C39
	sta $0910,y                 ; $8C3B
	lda $27                     ; $8C3E
	clc                         ; $8C40
	adc $29                     ; $8C41
	sta $0870,y                 ; $8C43
	lda $28                     ; $8C46
	adc $2A                     ; $8C48
	sta $0890,y                 ; $8C4A
	jsr SetShotPositionFromObject; $8C4D
	rts                         ; $8C50

HalveVector:  ; ($29/$2A, $2B/$2C) /= 2, signed
	lda $2A                     ; $8C51
	cmp #$80                    ; $8C53
	ror $2A                     ; $8C55
	ror $29                     ; $8C57
	lda $2C                     ; $8C59
	cmp #$80                    ; $8C5B
	ror $2C                     ; $8C5D
	ror $2B                     ; $8C5F
	rts                         ; $8C61

VectorToPlayer:  ; player position - object position -> $25-$28
	sta $D0                     ; $8C62
	lda player_y                ; $8C64
	sec                         ; $8C67
	sbc obj_y,x                 ; $8C68
	sta $27                     ; $8C6B
	lda #$00                    ; $8C6D
	sbc #$00                    ; $8C6F
	sta $28                     ; $8C71
	lda player_x                ; $8C73
	sec                         ; $8C76
	sbc obj_x,x                 ; $8C77
	sta $25                     ; $8C7A
	lda #$00                    ; $8C7C
	sbc #$00                    ; $8C7E
	sta $26                     ; $8C80
	ora $25                     ; $8C82
	ora $27                     ; $8C84
	ora $28                     ; $8C86
	bne loc_00_8C8B             ; $8C88
	rts                         ; $8C8A  ; (not seen executing)
loc_00_8C8B:
	asl $25                     ; $8C8B
	rol $26                     ; $8C8D
	asl $27                     ; $8C8F
	rol $28                     ; $8C91
	lda $26                     ; $8C93
	sec                         ; $8C95
	sbc #$01                    ; $8C96
	cmp #$FE                    ; $8C98
	bcc loc_00_8CA5             ; $8C9A
	lda $28                     ; $8C9C
	sec                         ; $8C9E
	sbc #$01                    ; $8C9F
	cmp #$FE                    ; $8CA1
	bcs loc_00_8C8B             ; $8CA3
loc_00_8CA5:
	asl $25                     ; $8CA5
	rol $26                     ; $8CA7
	asl $27                     ; $8CA9
	rol $28                     ; $8CAB
	dec $D0                     ; $8CAD
	bpl loc_00_8CA5             ; $8CAF
	lda #$01                    ; $8CB1
	rts                         ; $8CB3
loc_00_8CB4:
	lda #$41                    ; $8CB4
	jsr sub_00_8B49             ; $8CB6
	bne loc_00_8CC0             ; $8CB9
	lsr obj_active,x            ; $8CBB
	jmp loc_DC77                ; $8CBD
loc_00_8CC0:
	rts                         ; $8CC0
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8CC1 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8CD1 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8CE1 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8CF1 unread
loc_00_8D00:
	lsr obj_active,x            ; $8D00
	rts                         ; $8D02
loc_00_8D03:
	dec $0710,x                 ; $8D03
	beq loc_00_8D00             ; $8D06
	lda $0790,x                 ; $8D08
	clc                         ; $8D0B
	adc $0770,x                 ; $8D0C
	sta $0790,x                 ; $8D0F
	ldy #$0C                    ; $8D12
	jsr SetObjectVelocityFromAngle; $8D14
	jsr FindFreeEnemySlotY      ; $8D17
	bmi loc_00_8D00             ; $8D1A
	lda obj_active,x            ; $8D1C
	ora #$20                    ; $8D1E
	sta a:obj_active,y          ; $8D20
	lda $07B0,x                 ; $8D23
	sta obj_type,y              ; $8D26
	lda #$00                    ; $8D29
	sta $05F0,y                 ; $8D2B
	sta $0710,y                 ; $8D2E
	sta $0730,y                 ; $8D31
	lda obj_x,x                 ; $8D34
	sta obj_x,y                 ; $8D37
	lda obj_y,x                 ; $8D3A
	sta obj_y,y                 ; $8D3D
	rts                         ; $8D40
loc_00_8D41:
	lda obj_y,x                 ; $8D41
	cmp #$D0                    ; $8D44
	bcc loc_00_8D66             ; $8D46
	lda #$00                    ; $8D48
	sta $0990                   ; $8D4A
	sta obj_active,x            ; $8D4D
	rts                         ; $8D4F
loc_00_8D50:
	lda frame_tick              ; $8D50
	and #$3F                    ; $8D52
	bne loc_00_8D5B             ; $8D54
	lda #$41                    ; $8D56
	jsr sub_00_8B49             ; $8D58
loc_00_8D5B:
	jmp loc_00_8D66             ; $8D5B
	.byte $40, $40, $30, $30, $30, $30, $40, $40                  ; $8D5E unread
loc_00_8D66:
	lda obj_x,x                 ; $8D66
	cmp $0770,x                 ; $8D69
	lda #$10                    ; $8D6C
	bcs loc_00_8D73             ; $8D6E
	jmp loc_00_8A64             ; $8D70
loc_00_8D73:
	jmp loc_00_8A71             ; $8D73
loc_00_8D76:
	lda $07B0,x                 ; $8D76
	bne loc_00_8D8D             ; $8D79
	inc $07B0,x                 ; $8D7B
	lda obj_x,x                 ; $8D7E
	bmi loc_00_8D88             ; $8D81
	lda #$00                    ; $8D83
	jmp loc_00_8D88             ; $8D85
loc_00_8D88:
	lda #$01                    ; $8D88
	sta $05F0,x                 ; $8D8A
loc_00_8D8D:
	lda obj_x,x                 ; $8D8D
	cmp #$80                    ; $8D90
	bcs loc_00_8D9E             ; $8D92
	lda #$20                    ; $8D94
	jsr loc_00_8A64             ; $8D96
	lda #$00                    ; $8D99
	jmp loc_00_8DA5             ; $8D9B
loc_00_8D9E:
	lda #$20                    ; $8D9E
	jsr loc_00_8A71             ; $8DA0
	lda #$01                    ; $8DA3
loc_00_8DA5:
	sta $05F0,x                 ; $8DA5
	rts                         ; $8DA8
loc_00_8DA9:
	lda obj_y,x                 ; $8DA9
	cmp #$30                    ; $8DAC
	bcc loc_00_8DB5             ; $8DAE
	lda #$20                    ; $8DB0
	jsr loc_00_8A82             ; $8DB2
loc_00_8DB5:
	rts                         ; $8DB5
loc_00_8DB6:
	inc $0770,x                 ; $8DB6
	lda $0770,x                 ; $8DB9
	and #$07                    ; $8DBC
	bne loc_00_8DEA             ; $8DBE
	lda obj_dx,x                ; $8DC0
	cmp #$80                    ; $8DC3
	ror obj_dx,x                ; $8DC5
	ror obj_dx_lo,x             ; $8DC8
	lda obj_dy,x                ; $8DCB
	cmp #$80                    ; $8DCE
	ror obj_dy,x                ; $8DD0
	ror obj_dy_lo,x             ; $8DD3
	dec $0790,x                 ; $8DD6
	bne loc_00_8DEA             ; $8DD9
	lda #$01                    ; $8DDB
	jsr VectorToPlayer          ; $8DDD
	beq loc_00_8DEA             ; $8DE0
	jsr sub_01_9E4F             ; $8DE2
	lda #$08                    ; $8DE5
	sta $0790,x                 ; $8DE7
loc_00_8DEA:
	lda #$33                    ; $8DEA
	jmp sub_00_8B49             ; $8DEC
loc_00_8DEF:
	dec $0770,x                 ; $8DEF
	bne loc_00_8DF6             ; $8DF2
	lsr obj_active,x            ; $8DF4
loc_00_8DF6:
	rts                         ; $8DF6
loc_00_8DF7:
	ldy $07B0,x                 ; $8DF7
	beq loc_00_8E03             ; $8DFA
	dey                         ; $8DFC
	beq loc_00_8E14             ; $8DFD
	jsr sub_00_8E55             ; $8DFF
	rts                         ; $8E02
loc_00_8E03:
	lda obj_y,x                 ; $8E03
	cmp player_y                ; $8E06
	bcc loc_00_8E13             ; $8E09
	lda #$00                    ; $8E0B
	sta obj_dy,x                ; $8E0D
	inc $07B0,x                 ; $8E10
loc_00_8E13:
	rts                         ; $8E13
loc_00_8E14:
	inc $0770,x                 ; $8E14
	lda $0770,x                 ; $8E17
	cmp #$80                    ; $8E1A
	bcc loc_00_8E27             ; $8E1C
	lda #$00                    ; $8E1E
	sta $0770,x                 ; $8E20
	inc $07B0,x                 ; $8E23
	rts                         ; $8E26
loc_00_8E27:
	jsr sub_00_8E66             ; $8E27
	lda frame_tick              ; $8E2A
	and #$0F                    ; $8E2C
	bne loc_00_8E54             ; $8E2E
	ldy #$02                    ; $8E30
	lda $0790,x                 ; $8E32
	jsr ComputeVelocity         ; $8E35
	jsr FindFreeShotSlot        ; $8E38
	bmi loc_00_8E54             ; $8E3B
	jsr SetShotPositionFromObject; $8E3D
	lda $25                     ; $8E40
	sta $08F0,y                 ; $8E42
	lda $26                     ; $8E45
	sta $0910,y                 ; $8E47
	lda $27                     ; $8E4A
	sta $0870,y                 ; $8E4C
	lda $28                     ; $8E4F
	sta $0890,y                 ; $8E51
loc_00_8E54:
	rts                         ; $8E54

sub_00_8E55:
	lda obj_x,x                 ; $8E55
	bmi loc_00_8E60             ; $8E58
	lda #$FE                    ; $8E5A
	sta obj_dx,x                ; $8E5C
	rts                         ; $8E5F
loc_00_8E60:
	lda #$02                    ; $8E60
	sta obj_dx,x                ; $8E62
	rts                         ; $8E65

sub_00_8E66:
	lda frame_tick              ; $8E66
	and #$07                    ; $8E68
	bne loc_00_8E7D             ; $8E6A
	lda #$10                    ; $8E6C
	jsr sub_01_9373             ; $8E6E
	lda $0790,x                 ; $8E71
	and #$7F                    ; $8E74
	lsr a                       ; $8E76
	lsr a                       ; $8E77
	lsr a                       ; $8E78
	lsr a                       ; $8E79
	sta $05F0,x                 ; $8E7A
loc_00_8E7D:
	rts                         ; $8E7D
loc_00_8E7E:
	lda $07B0,x                 ; $8E7E
	asl a                       ; $8E81
	tay                         ; $8E82
	lda dat_00_8E90,y           ; $8E83
	sta $25                     ; $8E86
	lda dat_00_8E90+1,y         ; $8E88
	sta $26                     ; $8E8B
	jmp ($0025)                 ; $8E8D
dat_00_8E90:
	.word loc_00_8E98, loc_00_8EA8, loc_00_8EB7, loc_00_8EBF
loc_00_8E98:
	lda obj_y,x                 ; $8E98
	cmp #$80                    ; $8E9B
	bcc loc_00_8EBE             ; $8E9D
	lda #$00                    ; $8E9F
	sta obj_dy,x                ; $8EA1
loc_00_8EA4:
	inc $07B0,x                 ; $8EA4
	rts                         ; $8EA7
loc_00_8EA8:
	inc $0770,x                 ; $8EA8
	bmi loc_00_8EA4             ; $8EAB
	lda $0770,x                 ; $8EAD
	and #$0F                    ; $8EB0
	bne loc_00_8EBE             ; $8EB2
	jmp loc_DC89                ; $8EB4
loc_00_8EB7:
	lda #$34                    ; $8EB7
	jsr sub_00_8B49             ; $8EB9
	beq loc_00_8EA4             ; $8EBC
loc_00_8EBE:
	rts                         ; $8EBE
loc_00_8EBF:
	lda #$FD                    ; $8EBF
	sta obj_dy,x                ; $8EC1
	rts                         ; $8EC4
loc_00_8EC5:
	lda $05F0,x                 ; $8EC5
	cmp #$04                    ; $8EC8
	beq loc_00_8ED0             ; $8ECA
	jsr sub_00_8EEA             ; $8ECC
	rts                         ; $8ECF
loc_00_8ED0:
	lda $07B0,x                 ; $8ED0
	asl a                       ; $8ED3
	tay                         ; $8ED4
	lda dat_00_8EE2,y           ; $8ED5
	sta $27                     ; $8ED8
	lda dat_00_8EE2+1,y         ; $8EDA
	sta $28                     ; $8EDD
	jmp ($0027)                 ; $8EDF
dat_00_8EE2:
	.word loc_00_8F37, loc_00_8F53, loc_00_8F6F, loc_00_8FBA

sub_00_8EEA:
	jsr sub_00_8F0A             ; $8EEA
	lda frame_tick              ; $8EED
	and #$0F                    ; $8EEF
	beq loc_00_8EF4             ; $8EF1
	rts                         ; $8EF3
loc_00_8EF4:
	lda $0770,x                 ; $8EF4
	eor #$01                    ; $8EF7
	sta $0770,x                 ; $8EF9
	tay                         ; $8EFC
	lda dat_00_8F08,y           ; $8EFD
	clc                         ; $8F00
	adc $05F0,x                 ; $8F01
	sta $05F0,x                 ; $8F04
	rts                         ; $8F07
dat_00_8F08:
	.byte $FF, $01                                                ; $8F08 read

sub_00_8F0A:
	lda $05F0,x                 ; $8F0A
	cmp #$02                    ; $8F0D
	bcs loc_00_8F24             ; $8F0F
	lda $064F                   ; $8F11
	sec                         ; $8F14
	sbc #$18                    ; $8F15
	sta obj_x,x                 ; $8F17
	lda $06CF                   ; $8F1A
	clc                         ; $8F1D
	adc #$18                    ; $8F1E
	sta obj_y,x                 ; $8F20
	rts                         ; $8F23
loc_00_8F24:
	lda $064F                   ; $8F24
	clc                         ; $8F27
	adc #$18                    ; $8F28
	sta obj_x,x                 ; $8F2A
	lda $06CF                   ; $8F2D
	clc                         ; $8F30
	adc #$18                    ; $8F31
	sta obj_y,x                 ; $8F33
	rts                         ; $8F36
loc_00_8F37:
	jsr sub_01_9FE5             ; $8F37
	lda obj_y,x                 ; $8F3A
	cmp #$A0                    ; $8F3D
	bcc loc_00_8F4D             ; $8F3F
	inc $07B0,x                 ; $8F41
	lda #$00                    ; $8F44
	sta obj_dy_lo,x             ; $8F46
	sta obj_dy,x                ; $8F49
	rts                         ; $8F4C
loc_00_8F4D:
	lda #$20                    ; $8F4D
	jsr loc_00_8A82             ; $8F4F
	rts                         ; $8F52
loc_00_8F53:
	lda obj_y,x                 ; $8F53
	cmp #$30                    ; $8F56
	bcs loc_00_8F69             ; $8F58
loc_00_8F5A:
	jsr sub_01_9FEC             ; $8F5A
	inc $07B0,x                 ; $8F5D
	lda #$00                    ; $8F60
	sta obj_dy_lo,x             ; $8F62
	sta obj_dy,x                ; $8F65
	rts                         ; $8F68
loc_00_8F69:
	lda #$10                    ; $8F69
	jsr SubtractObjectY         ; $8F6B
	rts                         ; $8F6E
loc_00_8F6F:
	inc $0710,x                 ; $8F6F
	lda $0710,x                 ; $8F72
	cmp #$F0                    ; $8F75
	bne loc_00_8F7C             ; $8F77
	jmp loc_00_8F5A             ; $8F79
loc_00_8F7C:
	jsr sub_00_8F8D             ; $8F7C
	jsr sub_00_8F83             ; $8F7F
	rts                         ; $8F82

sub_00_8F83:
	lda frame_tick              ; $8F83
	and #$1F                    ; $8F85
	beq loc_00_8F8A             ; $8F87
	rts                         ; $8F89
loc_00_8F8A:
	jmp loc_01_911C             ; $8F8A

sub_00_8F8D:
	lda $0770,x                 ; $8F8D
	beq loc_00_8FA6             ; $8F90
	lda obj_x,x                 ; $8F92
	cmp #$E0                    ; $8F95
	beq loc_00_8FA0             ; $8F97
	clc                         ; $8F99
	adc #$01                    ; $8F9A
	sta obj_x,x                 ; $8F9C
	rts                         ; $8F9F
loc_00_8FA0:
	lda #$00                    ; $8FA0
	sta $0770,x                 ; $8FA2
	rts                         ; $8FA5
loc_00_8FA6:
	lda obj_x,x                 ; $8FA6
	cmp #$20                    ; $8FA9
	beq loc_00_8FB4             ; $8FAB
	sec                         ; $8FAD
	sbc #$01                    ; $8FAE
	sta obj_x,x                 ; $8FB0
	rts                         ; $8FB3
loc_00_8FB4:
	lda #$01                    ; $8FB4
	sta $0770,x                 ; $8FB6
	rts                         ; $8FB9
loc_00_8FBA:
	lda #$00                    ; $8FBA
	sta $07B0,x                 ; $8FBC
	rts                         ; $8FBF
loc_00_8FC0:
	lda $07B0,x                 ; $8FC0
	asl a                       ; $8FC3
	tay                         ; $8FC4
	lda dat_00_8FD2,y           ; $8FC5
	sta $27                     ; $8FC8
	lda dat_00_8FD2+1,y         ; $8FCA
	sta $28                     ; $8FCD
	jmp ($0027)                 ; $8FCF
dat_00_8FD2:
	.word loc_00_8FD6, loc_00_8FF5
loc_00_8FD6:
	lda obj_y,x                 ; $8FD6
	cmp #$50                    ; $8FD9
	bcc loc_00_8FEF             ; $8FDB
	inc $07B0,x                 ; $8FDD
	lda #$00                    ; $8FE0
	sta obj_dy_lo,x             ; $8FE2
	sta obj_dy,x                ; $8FE5
	lda $0790,x                 ; $8FE8
	sta $0710,x                 ; $8FEB
	rts                         ; $8FEE
loc_00_8FEF:
	lda #$20                    ; $8FEF
	jsr loc_00_8A82             ; $8FF1
	rts                         ; $8FF4
loc_00_8FF5:
	jsr sub_01_9031             ; $8FF5
	lda $0770,x                 ; $8FF8
	beq loc_01_9003             ; $8FFB
	inc $0790,x                 ; $8FFD

; ROM chunk $01  file offset $01010-$0200F  mapped at $9000-$9FFF
; switchable 4K bank (paged into $8000-$9FFF through $4040/$4041)
; coverage: 1394 code bytes (1325 seen executing), 2129 data bytes read, 0 gfx, 573 never touched

	jmp loc_01_9006             ; $9000
loc_01_9003:
	dec $0790,x                 ; $9003
loc_01_9006:
	lda $0790,x                 ; $9006
	asl a                       ; $9009
	cmp $0710,x                 ; $900A
	bne loc_01_902B             ; $900D
	lda $0770,x                 ; $900F
	eor #$01                    ; $9012
	sta $0770,x                 ; $9014
	beq loc_01_9022             ; $9017
	lda #$00                    ; $9019
	sta $0790,x                 ; $901B
	sta $0710,x                 ; $901E
	rts                         ; $9021
loc_01_9022:
	lda #$00                    ; $9022
	sta $0790,x                 ; $9024
	sta $0710,x                 ; $9027
	rts                         ; $902A
loc_01_902B:
	ldy #$02                    ; $902B
	jsr SetObjectVelocityFromAngle; $902D
	rts                         ; $9030

sub_01_9031:
	lda frame_tick              ; $9031
	and #$3F                    ; $9033
	beq loc_01_9038             ; $9035
	rts                         ; $9037
loc_01_9038:
	lda #$06                    ; $9038
	jsr ListFreeShotSlots       ; $903A
	bpl loc_01_9040             ; $903D
	rts                         ; $903F  ; (not seen executing)
loc_01_9040:
	lda #$00                    ; $9040
	jsr sub_01_90AD             ; $9042
	ldy #$03                    ; $9045
	lda #$00                    ; $9047
	jsr ComputeVelocity         ; $9049
	ldy $0971                   ; $904C
	jsr sub_01_90D6             ; $904F
	lda #$01                    ; $9052
	jsr sub_01_90AD             ; $9054
	ldy #$03                    ; $9057
	lda #$14                    ; $9059
	jsr ComputeVelocity         ; $905B
	ldy $0972                   ; $905E
	jsr sub_01_90D6             ; $9061
	lda #$02                    ; $9064
	jsr sub_01_90AD             ; $9066
	ldy #$03                    ; $9069
	lda #$2B                    ; $906B
	jsr ComputeVelocity         ; $906D
	ldy $0973                   ; $9070
	jsr sub_01_90D6             ; $9073
	lda #$03                    ; $9076
	jsr sub_01_90AD             ; $9078
	ldy #$03                    ; $907B
	lda #$40                    ; $907D
	jsr ComputeVelocity         ; $907F
	ldy $0974                   ; $9082
	jsr sub_01_90D6             ; $9085
	lda #$04                    ; $9088
	jsr sub_01_90AD             ; $908A
	ldy #$03                    ; $908D
	lda #$54                    ; $908F
	jsr ComputeVelocity         ; $9091
	ldy $0975                   ; $9094
	jsr sub_01_90D6             ; $9097
	lda #$05                    ; $909A
	jsr sub_01_90AD             ; $909C
	ldy #$03                    ; $909F
	lda #$68                    ; $90A1
	jsr ComputeVelocity         ; $90A3
	ldy $0976                   ; $90A6
	jsr sub_01_90D6             ; $90A9
	rts                         ; $90AC

sub_01_90AD:
	asl a                       ; $90AD
	tay                         ; $90AE
	lda dat_01_90CA,y           ; $90AF
	sta $D0                     ; $90B2
	lda obj_x,x                 ; $90B4
	clc                         ; $90B7
	adc $D0                     ; $90B8
	sta $12                     ; $90BA
	lda dat_01_90CB,y           ; $90BC
	sta $D0                     ; $90BF
	lda obj_y,x                 ; $90C1
	clc                         ; $90C4
	adc $D0                     ; $90C5
	sta $13                     ; $90C7
	rts                         ; $90C9
dat_01_90CA:
	.byte $00                                                     ; $90CA read
dat_01_90CB:
	.byte $20, $18, $10, $18, $E8, $00, $E8, $E8, $F0, $EC, $10   ; $90CB read

sub_01_90D6:
	jsr SetShotVelocity         ; $90D6
	lda $12                     ; $90D9
	sta eshot_x,y               ; $90DB
	lda $13                     ; $90DE
	sta eshot_y,y               ; $90E0
	jsr InitShot                ; $90E3
	rts                         ; $90E6
loc_01_90E7:
	lda $07B0,x                 ; $90E7
	asl a                       ; $90EA
	tay                         ; $90EB
	lda dat_01_90F9,y           ; $90EC
	sta $27                     ; $90EF
	lda dat_01_90F9+1,y         ; $90F1
	sta $28                     ; $90F4
	jmp ($0027)                 ; $90F6
dat_01_90F9:
	.word loc_01_9101, loc_01_9104, loc_01_9107, loc_01_918B
loc_01_9101:
	jmp loc_00_8F37             ; $9101
loc_01_9104:
	jmp loc_00_8F53             ; $9104
loc_01_9107:
	inc $0770,x                 ; $9107
	lda $0770,x                 ; $910A
	cmp #$F0                    ; $910D
	bne loc_01_9115             ; $910F
	inc $07B0,x                 ; $9111
	rts                         ; $9114
loc_01_9115:
	lda frame_tick              ; $9115
	and #$1F                    ; $9117
	beq loc_01_911C             ; $9119
	rts                         ; $911B
loc_01_911C:
	lda #$05                    ; $911C
	jsr ListFreeShotSlots       ; $911E
	bpl loc_01_9124             ; $9121
	rts                         ; $9123  ; (not seen executing)
loc_01_9124:
	lda #$08                    ; $9124
	jsr sub_01_9373             ; $9126
	ldy #$02                    ; $9129
	lda $0790,x                 ; $912B
	jsr ComputeVelocity         ; $912E
	ldy $0971                   ; $9131
	jsr SetShotVelocity         ; $9134
	jsr SetShotPositionFromObject; $9137
	ldy #$02                    ; $913A
	lda $0790,x                 ; $913C
	clc                         ; $913F
	adc #$02                    ; $9140
	jsr ComputeVelocity         ; $9142
	ldy $0972                   ; $9145
	jsr SetShotVelocity         ; $9148
	jsr SetShotPositionFromObject; $914B
	ldy #$02                    ; $914E
	lda $0790,x                 ; $9150
	clc                         ; $9153
	adc #$04                    ; $9154
	jsr ComputeVelocity         ; $9156
	ldy $0973                   ; $9159
	jsr SetShotVelocity         ; $915C
	jsr SetShotPositionFromObject; $915F
	ldy #$02                    ; $9162
	lda $0790,x                 ; $9164
	sec                         ; $9167
	sbc #$02                    ; $9168
	jsr ComputeVelocity         ; $916A
	ldy $0974                   ; $916D
	jsr SetShotVelocity         ; $9170
	jsr SetShotPositionFromObject; $9173
	ldy #$02                    ; $9176
	lda $0790,x                 ; $9178
	sec                         ; $917B
	sbc #$04                    ; $917C
	jsr ComputeVelocity         ; $917E
	ldy $0975                   ; $9181
	jsr SetShotVelocity         ; $9184
	jsr SetShotPositionFromObject; $9187
	rts                         ; $918A
loc_01_918B:
	inc $0770,x                 ; $918B
	lda $0770,x                 ; $918E
	cmp #$F0                    ; $9191
	bne loc_01_919B             ; $9193
	lda #$00                    ; $9195
	sta $07B0,x                 ; $9197
	rts                         ; $919A
loc_01_919B:
	lda frame_tick              ; $919B
	and #$03                    ; $919D
	beq loc_01_91A2             ; $919F
	rts                         ; $91A1
loc_01_91A2:
	lda #$03                    ; $91A2
	jsr ListFreeShotSlots       ; $91A4
	bpl loc_01_91AA             ; $91A7
	rts                         ; $91A9
loc_01_91AA:
	lda #$00                    ; $91AA
	jsr sub_01_91EA             ; $91AC
	ldy $0971                   ; $91AF
	jsr sub_01_91C8             ; $91B2
	lda #$01                    ; $91B5
	jsr sub_01_91EA             ; $91B7
	ldy $0972                   ; $91BA
	jsr sub_01_91C8             ; $91BD
	lda #$02                    ; $91C0
	jsr sub_01_91EA             ; $91C2
	ldy $0973                   ; $91C5

sub_01_91C8:
	jsr sub_01_91D9             ; $91C8
	lda $12                     ; $91CB
	sta eshot_x,y               ; $91CD
	lda $13                     ; $91D0
	sta eshot_y,y               ; $91D2
	jsr sub_01_920D             ; $91D5
	rts                         ; $91D8

sub_01_91D9:
	lda #$00                    ; $91D9
	sta $08F0,y                 ; $91DB
	sta $0910,y                 ; $91DE
	sta $0870,y                 ; $91E1
	lda #$02                    ; $91E4
	sta $0890,y                 ; $91E6
	rts                         ; $91E9

sub_01_91EA:
	asl a                       ; $91EA
	tay                         ; $91EB
	lda dat_01_9207,y           ; $91EC
	sta $D0                     ; $91EF
	lda obj_x,x                 ; $91F1
	clc                         ; $91F4
	adc $D0                     ; $91F5
	sta $12                     ; $91F7
	lda dat_01_9208,y           ; $91F9
	sta $D0                     ; $91FC
	lda obj_y,x                 ; $91FE
	clc                         ; $9201
	adc $D0                     ; $9202
	sta $13                     ; $9204
	rts                         ; $9206
dat_01_9207:
	.byte $E8                                                     ; $9207 read
dat_01_9208:
	.byte $10, $00, $00, $18, $10                                 ; $9208 read

sub_01_920D:
	lda #$8F                    ; $920D
	sta eshot_active,y          ; $920F
	lda #$03                    ; $9212
	sta eshot_type,y            ; $9214
	lda #$04                    ; $9217
	sta $0890,y                 ; $9219
	lda #$00                    ; $921C
	sta $0810,y                 ; $921E
	sta $08B0,y                 ; $9221
	sta $0830,y                 ; $9224
	sta $0930,y                 ; $9227
	rts                         ; $922A
loc_01_922B:
	lda $07B0,x                 ; $922B
	asl a                       ; $922E
	tay                         ; $922F
	lda dat_01_923D,y           ; $9230
	sta $27                     ; $9233
	lda dat_01_923D+1,y         ; $9235
	sta $28                     ; $9238
	jmp ($0027)                 ; $923A
dat_01_923D:
	.word loc_01_9247, loc_01_9262, loc_01_927F, loc_01_929A, loc_01_92AC
loc_01_9247:
	lda obj_y,x                 ; $9247
	cmp #$80                    ; $924A
	bcc loc_01_9259             ; $924C
	inc $07B0,x                 ; $924E
	ldy #$01                    ; $9251
	lda #$50                    ; $9253
	jsr SetObjectVelocity       ; $9255
	rts                         ; $9258
loc_01_9259:
	lda #$20                    ; $9259
	jsr loc_00_8A82             ; $925B
	jsr sub_01_92E3             ; $925E
	rts                         ; $9261
loc_01_9262:
	lda obj_y,x                 ; $9262
	cmp #$30                    ; $9265
	bcs loc_01_927B             ; $9267
	inc $07B0,x                 ; $9269

sub_01_926C:
	lda #$00                    ; $926C
	sta obj_dx_lo,x             ; $926E
	sta obj_dx,x                ; $9271
	sta obj_dy_lo,x             ; $9274
	sta obj_dy,x                ; $9277
	rts                         ; $927A
loc_01_927B:
	jsr sub_01_92E3             ; $927B
	rts                         ; $927E
loc_01_927F:
	lda obj_x,x                 ; $927F
	cmp #$C0                    ; $9282
	bcc loc_01_9291             ; $9284
	inc $07B0,x                 ; $9286
	ldy #$01                    ; $9289
	lda #$70                    ; $928B
	jsr SetObjectVelocity       ; $928D
	rts                         ; $9290
loc_01_9291:
	lda #$20                    ; $9291
	jsr loc_00_8A64             ; $9293
	jsr sub_01_92E3             ; $9296
	rts                         ; $9299
loc_01_929A:
	lda obj_y,x                 ; $929A
	cmp #$80                    ; $929D
	bcc loc_01_92A8             ; $929F
	inc $07B0,x                 ; $92A1
	jsr sub_01_926C             ; $92A4
	rts                         ; $92A7
loc_01_92A8:
	jsr sub_01_92E3             ; $92A8
	rts                         ; $92AB
loc_01_92AC:
	jsr sub_01_9FE5             ; $92AC
	lda obj_y,x                 ; $92AF
	cmp #$30                    ; $92B2
	bcs loc_01_92C5             ; $92B4
	jsr sub_01_9FEC             ; $92B6
	lda #$00                    ; $92B9
	sta $07B0,x                 ; $92BB
	sta obj_dy_lo,x             ; $92BE
	sta obj_dy,x                ; $92C1
	rts                         ; $92C4
loc_01_92C5:
	lda #$08                    ; $92C5
	jsr SubtractObjectY         ; $92C7
	jsr FindFreeShotSlot        ; $92CA
	bpl loc_01_92D0             ; $92CD
	rts                         ; $92CF  ; (not seen executing)
loc_01_92D0:
	lda #$00                    ; $92D0
	lda obj_x,x                 ; $92D2
	sta $12                     ; $92D5
	lda obj_y,x                 ; $92D7
	clc                         ; $92DA
	adc #$20                    ; $92DB
	sta $13                     ; $92DD
	jsr sub_01_91C8             ; $92DF
	rts                         ; $92E2

sub_01_92E3:
	lda frame_tick              ; $92E3
	and #$3F                    ; $92E5
	beq loc_01_92EA             ; $92E7
	rts                         ; $92E9
loc_01_92EA:
	lda #$08                    ; $92EA
	jsr ListFreeShotSlots       ; $92EC
	bpl loc_01_92F2             ; $92EF
	rts                         ; $92F1  ; (not seen executing)
loc_01_92F2:
	ldy #$02                    ; $92F2
	lda #$00                    ; $92F4
	jsr ComputeVelocity         ; $92F6
	ldy $0971                   ; $92F9
	jsr SetShotVelocity         ; $92FC
	jsr SetShotPositionFromObject; $92FF
	ldy #$02                    ; $9302
	lda #$10                    ; $9304
	jsr ComputeVelocity         ; $9306
	ldy $0972                   ; $9309
	jsr SetShotVelocity         ; $930C
	jsr SetShotPositionFromObject; $930F
	ldy #$02                    ; $9312
	lda #$20                    ; $9314
	jsr ComputeVelocity         ; $9316
	ldy $0973                   ; $9319
	jsr SetShotVelocity         ; $931C
	jsr SetShotPositionFromObject; $931F
	ldy #$02                    ; $9322
	lda #$30                    ; $9324
	jsr ComputeVelocity         ; $9326
	ldy $0974                   ; $9329
	jsr SetShotVelocity         ; $932C
	jsr SetShotPositionFromObject; $932F
	ldy #$02                    ; $9332
	lda #$40                    ; $9334
	jsr ComputeVelocity         ; $9336
	ldy $0975                   ; $9339
	jsr SetShotVelocity         ; $933C
	jsr SetShotPositionFromObject; $933F
	ldy #$02                    ; $9342
	lda #$50                    ; $9344
	jsr ComputeVelocity         ; $9346
	ldy $0976                   ; $9349
	jsr SetShotVelocity         ; $934C
	jsr SetShotPositionFromObject; $934F
	ldy #$02                    ; $9352
	lda #$60                    ; $9354
	jsr ComputeVelocity         ; $9356
	ldy $0977                   ; $9359
	jsr SetShotVelocity         ; $935C
	jsr SetShotPositionFromObject; $935F
	ldy #$02                    ; $9362
	lda #$70                    ; $9364
	jsr ComputeVelocity         ; $9366
	ldy $0977                   ; $9369
	jsr SetShotVelocity         ; $936C
	jsr SetShotPositionFromObject; $936F
	rts                         ; $9372

sub_01_9373:
	sta $34                     ; $9373
	lda obj_x,x                 ; $9375
	sta $2D                     ; $9378
	lda obj_y,x                 ; $937A
	sta $2E                     ; $937D
	lda $0790,x                 ; $937F
	sta $2F                     ; $9382
	jsr sub_01_9394             ; $9384
	beq loc_01_9392             ; $9387
	clc                         ; $9389
	adc $0790,x                 ; $938A
	sta $0790,x                 ; $938D
	clc                         ; $9390
	rts                         ; $9391
loc_01_9392:
	sec                         ; $9392
	rts                         ; $9393

sub_01_9394:
	txa                         ; $9394
	pha                         ; $9395
	lda $2F                     ; $9396
	jsr sub_01_93E6             ; $9398
	lda $29                     ; $939B
	sta $2B                     ; $939D
	lda $2A                     ; $939F
	sta $2C                     ; $93A1
	lda $2F                     ; $93A3
	sec                         ; $93A5
	sbc $34                     ; $93A6
	jsr sub_01_93E6             ; $93A8
	lda $2A                     ; $93AB
	cmp $2C                     ; $93AD
	bne loc_01_93B5             ; $93AF
	lda $29                     ; $93B1
	cmp $2B                     ; $93B3
loc_01_93B5:
	beq loc_01_93BC             ; $93B5
	bcs loc_01_93BC             ; $93B7
	jmp loc_01_93DD             ; $93B9
loc_01_93BC:
	lda $2F                     ; $93BC
	clc                         ; $93BE
	adc $34                     ; $93BF
	jsr sub_01_93E6             ; $93C1
	lda $2A                     ; $93C4
	cmp $2C                     ; $93C6
	bne loc_01_93CE             ; $93C8
	lda $29                     ; $93CA
	cmp $2B                     ; $93CC
loc_01_93CE:
	beq loc_01_93D2             ; $93CE
	bcc loc_01_93D7             ; $93D0
loc_01_93D2:
	pla                         ; $93D2
	tax                         ; $93D3
	lda #$00                    ; $93D4
	rts                         ; $93D6
loc_01_93D7:
	pla                         ; $93D7
	tax                         ; $93D8
	lda $34                     ; $93D9
	clc                         ; $93DB
	rts                         ; $93DC
loc_01_93DD:
	pla                         ; $93DD
	tax                         ; $93DE
	lda #$00                    ; $93DF
	sec                         ; $93E1
	sbc $34                     ; $93E2
	sec                         ; $93E4
	rts                         ; $93E5

sub_01_93E6:
	jsr AngleToVelocity         ; $93E6
	lda $2D                     ; $93E9
	clc                         ; $93EB
	adc $26                     ; $93EC
	sec                         ; $93EE
	sbc player_x                ; $93EF
	bcs loc_01_93F9             ; $93F2
	eor #$FF                    ; $93F4
	clc                         ; $93F6
	adc #$01                    ; $93F7
loc_01_93F9:
	jsr sub_01_9446             ; $93F9
	lda $25                     ; $93FC
	sta $29                     ; $93FE
	lda $26                     ; $9400
	sta $2A                     ; $9402
	lda $2E                     ; $9404
	clc                         ; $9406
	adc $28                     ; $9407
	sec                         ; $9409
	sbc player_y                ; $940A
	bcs loc_01_9414             ; $940D
	eor #$FF                    ; $940F
	clc                         ; $9411
	adc #$01                    ; $9412
loc_01_9414:
	jsr sub_01_9446             ; $9414
	clc                         ; $9417
	lda $29                     ; $9418
	adc $25                     ; $941A
	sta $29                     ; $941C
	lda $2A                     ; $941E
	adc $26                     ; $9420
	sta $2A                     ; $9422
	rts                         ; $9424

Unref_01_9425:
	sta $34                     ; $9425  ; (not seen executing)
	lda eshot_x,x               ; $9427  ; (not seen executing)
	sta $2D                     ; $942A  ; (not seen executing)
	lda eshot_y,x               ; $942C  ; (not seen executing)
	sta $2E                     ; $942F  ; (not seen executing)
	lda $0930,x                 ; $9431  ; (not seen executing)
	sta $2F                     ; $9434  ; (not seen executing)
	jsr sub_01_9394             ; $9436  ; (not seen executing)
	beq loc_01_9444             ; $9439  ; (not seen executing)
	clc                         ; $943B  ; (not seen executing)
	adc $0930,x                 ; $943C  ; (not seen executing)
	sta $0930,x                 ; $943F  ; (not seen executing)
	clc                         ; $9442  ; (not seen executing)
	rts                         ; $9443  ; (not seen executing)
loc_01_9444:
	sec                         ; $9444  ; (not seen executing)
	rts                         ; $9445  ; (not seen executing)

sub_01_9446:
	sty $D1                     ; $9446
	sta $D0                     ; $9448
	sta $26                     ; $944A
	lda #$00                    ; $944C
	ldy #$07                    ; $944E
loc_01_9450:
	asl a                       ; $9450
	rol $26                     ; $9451
	bcc loc_01_945C             ; $9453
	clc                         ; $9455
	adc $D0                     ; $9456
	bcc loc_01_945C             ; $9458
	inc $26                     ; $945A
loc_01_945C:
	dey                         ; $945C
	bpl loc_01_9450             ; $945D
	lsr $26                     ; $945F
	ror a                       ; $9461
	sta $25                     ; $9462
	ldy $D1                     ; $9464
	rts                         ; $9466

Unref_01_9467:
	lda $0790,x                 ; $9467  ; (not seen executing)
	clc                         ; $946A  ; (not seen executing)
	adc #$08                    ; $946B  ; (not seen executing)
	and #$7F                    ; $946D  ; (not seen executing)
	lsr a                       ; $946F  ; (not seen executing)
	lsr a                       ; $9470  ; (not seen executing)
	lsr a                       ; $9471  ; (not seen executing)
	lsr a                       ; $9472  ; (not seen executing)
	sta $05F0,x                 ; $9473  ; (not seen executing)
	rts                         ; $9476  ; (not seen executing)
	.byte $BD, $90, $07, $18, $69, $04, $29, $7F, $4A, $4A, $4A, $9D, $F0, $05, $60, $BD; $9477 unread
	.byte $90, $07, $18, $69, $04, $29, $7F, $4A, $4A, $4A, $09, $10, $9D, $F0, $05, $60; $9487 unread
	.byte $BD, $90, $07, $18, $69, $02, $29, $3F, $4A, $4A, $9D, $F0, $05, $60; $9497 unread
dat_01_94A5:
	.word dat_01_94A9
	.byte $D7, $94                                                ; $94A7 read
dat_01_94A9:
	.word ms_01_9BB9, ms_01_9BC2, ms_01_9BC2, ms_01_9BC2, ms_01_9BC2, ms_01_9BDD, ms_01_9BCB, ms_01_9BCB
	.word ms_01_9BCB, ms_01_9BCB, ms_01_9BD4
dat_01_94BF:
	.word dat_01_9503
	.byte $E1, $94, $F9, $94, $D7, $94, $EB, $94, $ED, $94        ; $94C1 read
	.byte $DC, $C6                                                ; $94CB unread
	.byte $CF, $94                                                ; $94CD read
dat_01_94CF:
	.word ms_01_952B, ms_01_9522, ms_01_9510, ms_01_9519, ms_01_950B, ms_01_9510, ms_01_9519, ms_01_9522
	.byte $2B, $95                                                ; $94DF unread
dat_01_94E1:
	.word ms_01_9573, ms_01_9578, ms_01_956A
	.byte $81, $95, $65, $95                                      ; $94E7 unread
dat_01_94EB:
	.word ms_01_9586, ms_01_9594, ms_01_9599, ms_01_958B, ms_01_959E
	.byte $A7, $95, $B0, $95, $B9, $95, $B9, $95, $C7, $95, $BE, $95; $94F5 unread
	.byte $B9, $95                                                ; $9501 read
dat_01_9503:
	.byte $D0, $95                                                ; $9503 read
dat_01_9505:
	.word ms_01_95D9, ms_01_95E2, ms_01_95D9
ms_01_950B:
	.byte $F8, $00, $00, $FC                                      ; $950B dy tile attr dx
	.byte $80                                                      ; end
ms_01_9510:
	.byte $F8, $02, $00, $F8                                      ; $9510 dy tile attr dx
	.byte $F8, $02, $40, $00                                      ; $9514 dy tile attr dx
	.byte $80                                                      ; end
ms_01_9519:
	.byte $F8, $04, $00, $F8                                      ; $9519 dy tile attr dx
	.byte $F8, $04, $40, $00                                      ; $951D dy tile attr dx
	.byte $80                                                      ; end
ms_01_9522:
	.byte $F8, $06, $00, $F8                                      ; $9522 dy tile attr dx
	.byte $F8, $06, $40, $00                                      ; $9526 dy tile attr dx
	.byte $80                                                      ; end
ms_01_952B:
	.byte $F4, $08, $00, $F4                                      ; $952B dy tile attr dx
	.byte $F4, $0A, $00, $FC                                      ; $952F dy tile attr dx
	.byte $F4, $08, $40, $04                                      ; $9533 dy tile attr dx
	.byte $80                                                      ; end
	.byte $F8, $00, $00, $FC, $80, $F8, $02                       ; $9538 read
	.byte $00, $F8, $F8, $02, $40, $00, $80, $F8, $04, $00, $F8, $F8, $04, $40, $00, $80; $953F unread
	.byte $F8, $06, $00, $F8, $F8, $06, $40, $00, $80, $F4, $08, $00, $F4, $F4, $0A, $00; $954F unread
	.byte $FC, $F4, $08, $40, $04, $80, $F8, $0C, $00, $FC, $80   ; $955F unread
ms_01_956A:
	.byte $F8, $0E, $00, $F8                                      ; $956A dy tile attr dx
	.byte $F8, $10, $00, $00                                      ; $956E dy tile attr dx
	.byte $80                                                      ; end
ms_01_9573:
	.byte $F8, $12, $00, $FC                                      ; $9573 dy tile attr dx
	.byte $80                                                      ; end
ms_01_9578:
	.byte $F8, $10, $40, $F8                                      ; $9578 dy tile attr dx
	.byte $F8, $0E, $40, $00                                      ; $957C dy tile attr dx
	.byte $80                                                      ; end
	.byte $F8, $0C, $40, $FC, $80                                 ; $9581 unread
ms_01_9586:
	.byte $F8, $14, $00, $FC                                      ; $9586 dy tile attr dx
	.byte $80                                                      ; end
ms_01_958B:
	.byte $F8, $16, $00, $F8                                      ; $958B dy tile attr dx
	.byte $F8, $18, $00, $00                                      ; $958F dy tile attr dx
	.byte $80                                                      ; end
ms_01_9594:
	.byte $F8, $1A, $00, $FC                                      ; $9594 dy tile attr dx
	.byte $80                                                      ; end
ms_01_9599:
	.byte $F8, $1A, $80, $FC                                      ; $9599 dy tile attr dx
	.byte $80                                                      ; end
ms_01_959E:
	.byte $F8, $18, $40, $F8                                      ; $959E dy tile attr dx
	.byte $F8, $16, $40, $00                                      ; $95A2 dy tile attr dx
	.byte $80                                                      ; end
	.byte $F8, $1C, $00, $F8, $F8, $1E, $00, $00, $80, $F8, $18, $C0, $F8, $F8, $16, $C0; $95A7 unread
	.byte $00, $80                                                ; $95B7 unread
	.byte $F8, $24, $00, $FC                                      ; $95B9 dy tile attr dx
	.byte $80                                                      ; end
	.byte $F8, $26, $00, $F8, $F8, $26, $C0, $00, $80, $F8, $28, $40, $F8, $F8, $26, $40; $95BE unread
	.byte $00, $80, $F8, $2C, $00, $F8, $F8, $2C, $40, $00, $80   ; $95CE unread
ms_01_95D9:
	.byte $F8, $2E, $00, $F8                                      ; $95D9 dy tile attr dx
	.byte $F8, $2E, $40, $00                                      ; $95DD dy tile attr dx
	.byte $80                                                      ; end
ms_01_95E2:
	.byte $F8, $30, $00, $F8                                      ; $95E2 dy tile attr dx
	.byte $F8, $30, $40, $00                                      ; $95E6 dy tile attr dx
	.byte $80                                                      ; end
dat_01_95EB:
	.word dat_01_96A1, dat_01_96A1, dat_01_96A1, dat_01_96A9, dat_01_96B9, dat_01_96BD, dat_01_96C1, dat_01_96D9
	.word dat_01_96C1, dat_01_96C1, dat_01_96C1, dat_01_96E5
	.byte $F5, $96, $C9, $96, $D3, $96, $D5, $96, $D7, $96        ; $9603 read
	.byte $C1, $96, $C1, $96, $C1, $96, $C1, $96, $C1, $96, $C1, $96, $C1, $96, $C1, $96; $960D unread
	.byte $C1, $96, $C1, $96, $C1, $96, $C1, $96, $C1, $96, $C1, $96, $C1, $96; $961D unread
	.byte $D7, $94, $EB, $99                                      ; $962B read
	.byte $EB, $99, $EB, $99, $EB, $99                            ; $962F unread
	.byte $DD, $99, $DF, $99, $E1, $99, $3F, $96, $47, $96        ; $9635 read
dat_01_963F:
	.word ms_01_964B, ms_01_9654, ms_01_965D, ms_01_9666, ms_01_966F, ms_01_9674
ms_01_964B:
	.byte $F8, $00, $00, $F8                                      ; $964B dy tile attr dx
	.byte $F8, $02, $00, $00                                      ; $964F dy tile attr dx
	.byte $80                                                      ; end
ms_01_9654:
	.byte $F8, $04, $00, $F8                                      ; $9654 dy tile attr dx
	.byte $F8, $06, $00, $00                                      ; $9658 dy tile attr dx
	.byte $80                                                      ; end
ms_01_965D:
	.byte $F8, $08, $00, $F8                                      ; $965D dy tile attr dx
	.byte $F8, $0A, $00, $00                                      ; $9661 dy tile attr dx
	.byte $80                                                      ; end
ms_01_9666:
	.byte $F8, $0C, $00, $F8                                      ; $9666 dy tile attr dx
	.byte $F8, $0E, $00, $00                                      ; $966A dy tile attr dx
	.byte $80                                                      ; end
ms_01_966F:
	.byte $F8, $12, $00, $FC                                      ; $966F dy tile attr dx
	.byte $80                                                      ; end
ms_01_9674:
	.byte $F8, $10, $00, $FC                                      ; $9674 dy tile attr dx
	.byte $80                                                      ; end
	.byte $FD, $96, $06, $97, $0F, $97, $18, $97, $21, $97, $2A, $97, $33, $97, $3C, $97; $9679 unread
	.byte $45, $97, $4E, $97, $57, $97, $60, $97, $69, $97, $72, $97, $7B, $97, $84, $97; $9689 unread
	.byte $8D, $97, $96, $97, $9F, $97, $A8, $97                  ; $9699 unread
dat_01_96A1:
	.word ms_01_97B1, ms_01_97BA, ms_01_97C3, ms_01_97CC
dat_01_96A9:
	.word ms_01_99EE, ms_01_99F7, ms_01_9A00, ms_01_9A09, ms_01_9A12, ms_01_9A1B, ms_01_9A24, ms_01_9A2D
dat_01_96B9:
	.word ms_01_9A36, ms_01_9A3F
dat_01_96BD:
	.word ms_01_9A48
	.byte $59, $9A                                                ; $96BF unread
dat_01_96C1:
	.word ms_01_9A6A, ms_01_9A73, ms_01_9A7C, ms_01_9A85, ms_01_97D5, ms_01_97DE, ms_01_97E7, ms_01_97F0
	.word ms_01_97F9, ms_01_986A, ms_01_98EB, ms_01_9964
dat_01_96D9:
	.word ms_01_9A8E, ms_01_9AA7, ms_01_9AC0, ms_01_9AD9, ms_01_9AF2, ms_01_9B0F
dat_01_96E5:
	.word ms_01_9BEA, ms_01_9C03, ms_01_9C1C, ms_01_9C35, ms_01_9C4E, ms_01_9C67, ms_01_9C80, ms_01_9C99
	.word ms_01_9CB2, ms_01_9CBF, ms_01_9CCC, ms_01_9CD9
	.byte $F8, $00, $00                                           ; $96FD unread
	.byte $F8, $F8, $02, $00                                      ; $9700 dy tile attr dx
	.byte $00, $80, $F8, $04                                      ; $9704 dy tile attr dx
	.byte $00, $F8, $F8, $06                                      ; $9708 dy tile attr dx
	.byte $00, $00, $80, $F8                                      ; $970C dy tile attr dx
	.byte $08, $00, $F8, $F8                                      ; $9710 dy tile attr dx
	.byte $0A, $00, $00, $80                                      ; $9714 dy tile attr dx
	.byte $F8, $0C, $00, $F8                                      ; $9718 dy tile attr dx
	.byte $F8, $0E, $00, $00                                      ; $971C dy tile attr dx
	.byte $80                                                      ; end
	.byte $F8, $10, $00, $F8                                      ; $9721 dy tile attr dx
	.byte $F8, $12, $00, $00                                      ; $9725 dy tile attr dx
	.byte $80                                                      ; end
	.byte $F8, $0C, $80, $F8                                      ; $972A dy tile attr dx
	.byte $F8, $0E, $80, $00                                      ; $972E dy tile attr dx
	.byte $80                                                      ; end
	.byte $F8, $08, $80, $F8                                      ; $9733 dy tile attr dx
	.byte $F8, $0A, $80, $00                                      ; $9737 dy tile attr dx
	.byte $80                                                      ; end
	.byte $F8, $04, $80, $F8                                      ; $973C dy tile attr dx
	.byte $F8, $06, $80, $00                                      ; $9740 dy tile attr dx
	.byte $80                                                      ; end
	.byte $F8, $02, $C0, $F8                                      ; $9745 dy tile attr dx
	.byte $F8, $00, $C0, $00                                      ; $9749 dy tile attr dx
	.byte $80                                                      ; end
	.byte $F8, $06, $C0, $F8                                      ; $974E dy tile attr dx
	.byte $F8, $04, $C0, $00                                      ; $9752 dy tile attr dx
	.byte $80                                                      ; end
	.byte $F8, $0A, $C0, $F8                                      ; $9757 dy tile attr dx
	.byte $F8, $08, $C0, $00                                      ; $975B dy tile attr dx
	.byte $80                                                      ; end
	.byte $F8, $0E, $C0, $F8                                      ; $9760 dy tile attr dx
	.byte $F8, $0C, $C0, $00                                      ; $9764 dy tile attr dx
	.byte $80                                                      ; end
	.byte $F8, $12, $40, $F8                                      ; $9769 dy tile attr dx
	.byte $F8, $10, $40, $00                                      ; $976D dy tile attr dx
	.byte $80                                                      ; end
	.byte $F8, $0E, $40, $F8, $F8, $0C, $40, $00, $80, $F8, $0A, $40, $F8, $F8, $08, $40; $9772 unread
	.byte $00, $80, $F8, $06, $40, $F8, $F8, $04, $40, $00, $80, $F8, $24, $00, $F8, $F8; $9782 unread
	.byte $26, $00, $00, $80, $F8, $28, $00, $F8, $F8, $2A, $00, $00, $80, $F8, $2C, $00; $9792 unread
	.byte $F8, $F8, $2E, $00, $00, $80, $F8, $2A, $40, $F8, $F8, $28, $40, $00, $80; $97A2 unread
ms_01_97B1:
	.byte $F8, $30, $00, $F8                                      ; $97B1 dy tile attr dx
	.byte $F8, $32, $00, $00                                      ; $97B5 dy tile attr dx
	.byte $80                                                      ; end
ms_01_97BA:
	.byte $F8, $34, $00, $F8                                      ; $97BA dy tile attr dx
	.byte $F8, $36, $00, $00                                      ; $97BE dy tile attr dx
	.byte $80                                                      ; end
ms_01_97C3:
	.byte $F8, $38, $00, $F8                                      ; $97C3 dy tile attr dx
	.byte $F8, $3A, $00, $00                                      ; $97C7 dy tile attr dx
	.byte $80                                                      ; end
ms_01_97CC:
	.byte $F8, $36, $40, $F9                                      ; $97CC dy tile attr dx
	.byte $F8, $34, $40, $01                                      ; $97D0 dy tile attr dx
	.byte $80                                                      ; end
ms_01_97D5:
	.byte $F8, $02, $01, $F8                                      ; $97D5 dy tile attr dx
	.byte $F8, $04, $01, $00                                      ; $97D9 dy tile attr dx
	.byte $80                                                      ; end
ms_01_97DE:
	.byte $F8, $06, $01, $F8                                      ; $97DE dy tile attr dx
	.byte $F8, $08, $01, $00                                      ; $97E2 dy tile attr dx
	.byte $80                                                      ; end
ms_01_97E7:
	.byte $F8, $08, $41, $F8                                      ; $97E7 dy tile attr dx
	.byte $F8, $06, $41, $00                                      ; $97EB dy tile attr dx
	.byte $80                                                      ; end
ms_01_97F0:
	.byte $F8, $04, $41, $F8                                      ; $97F0 dy tile attr dx
	.byte $F8, $02, $41, $00                                      ; $97F4 dy tile attr dx
	.byte $80                                                      ; end
ms_01_97F9:
	.byte $E0, $0A, $00, $E0                                      ; $97F9 dy tile attr dx
	.byte $E0, $0C, $00, $E8                                      ; $97FD dy tile attr dx
	.byte $E0, $0E, $00, $F0                                      ; $9801 dy tile attr dx
	.byte $E0, $10, $00, $F8                                      ; $9805 dy tile attr dx
	.byte $E0, $10, $40, $00                                      ; $9809 dy tile attr dx
	.byte $E0, $0E, $20, $08                                      ; $980D dy tile attr dx
	.byte $E0, $0C, $40, $10                                      ; $9811 dy tile attr dx
	.byte $E0, $0A, $40, $18                                      ; $9815 dy tile attr dx
	.byte $F0, $12, $00, $E0                                      ; $9819 dy tile attr dx
	.byte $F0, $14, $00, $E8                                      ; $981D dy tile attr dx
	.byte $F0, $16, $00, $F0                                      ; $9821 dy tile attr dx
	.byte $F0, $18, $00, $F8                                      ; $9825 dy tile attr dx
	.byte $F0, $18, $40, $00                                      ; $9829 dy tile attr dx
	.byte $F0, $16, $20, $08                                      ; $982D dy tile attr dx
	.byte $F0, $14, $40, $10                                      ; $9831 dy tile attr dx
	.byte $F0, $12, $40, $18                                      ; $9835 dy tile attr dx
	.byte $00, $1A, $00, $E0                                      ; $9839 dy tile attr dx
	.byte $00, $1C, $00, $E8                                      ; $983D dy tile attr dx
	.byte $00, $1E, $00, $F0                                      ; $9841 dy tile attr dx
	.byte $00, $20, $00, $F8                                      ; $9845 dy tile attr dx
	.byte $00, $20, $40, $00                                      ; $9849 dy tile attr dx
	.byte $00, $1E, $20, $08                                      ; $984D dy tile attr dx
	.byte $00, $1C, $40, $10                                      ; $9851 dy tile attr dx
	.byte $00, $1A, $40, $18                                      ; $9855 dy tile attr dx
	.byte $10, $22, $00, $F0                                      ; $9859 dy tile attr dx
	.byte $10, $24, $00, $F8                                      ; $985D dy tile attr dx
	.byte $10, $24, $40, $00                                      ; $9861 dy tile attr dx
	.byte $10, $22, $40, $08                                      ; $9865 dy tile attr dx
	.byte $80                                                      ; end
ms_01_986A:
	.byte $E0, $02, $00, $E0                                      ; $986A dy tile attr dx
	.byte $E0, $04, $00, $E8                                      ; $986E dy tile attr dx
	.byte $E0, $06, $00, $F0                                      ; $9872 dy tile attr dx
	.byte $E0, $08, $00, $F8                                      ; $9876 dy tile attr dx
	.byte $E0, $08, $40, $00                                      ; $987A dy tile attr dx
	.byte $E0, $06, $40, $08                                      ; $987E dy tile attr dx
	.byte $E0, $04, $40, $10                                      ; $9882 dy tile attr dx
	.byte $E0, $02, $40, $18                                      ; $9886 dy tile attr dx
	.byte $F0, $0A, $00, $E0                                      ; $988A dy tile attr dx
	.byte $F0, $0C, $00, $E8                                      ; $988E dy tile attr dx
	.byte $F0, $0E, $01, $F0                                      ; $9892 dy tile attr dx
	.byte $F0, $10, $01, $F8                                      ; $9896 dy tile attr dx
	.byte $F0, $10, $41, $00                                      ; $989A dy tile attr dx
	.byte $F0, $0E, $41, $08                                      ; $989E dy tile attr dx
	.byte $F0, $0C, $40, $10                                      ; $98A2 dy tile attr dx
	.byte $F0, $0A, $40, $18                                      ; $98A6 dy tile attr dx
	.byte $00, $12, $00, $E0                                      ; $98AA dy tile attr dx
	.byte $00, $14, $00, $E8                                      ; $98AE dy tile attr dx
	.byte $00, $16, $00, $F0                                      ; $98B2 dy tile attr dx
	.byte $00, $18, $00, $F8                                      ; $98B6 dy tile attr dx
	.byte $00, $18, $40, $00                                      ; $98BA dy tile attr dx
	.byte $00, $16, $40, $08                                      ; $98BE dy tile attr dx
	.byte $00, $14, $40, $10                                      ; $98C2 dy tile attr dx
	.byte $00, $12, $40, $18                                      ; $98C6 dy tile attr dx
	.byte $10, $1A, $00, $E0                                      ; $98CA dy tile attr dx
	.byte $10, $1C, $00, $E8                                      ; $98CE dy tile attr dx
	.byte $10, $1E, $00, $F0                                      ; $98D2 dy tile attr dx
	.byte $10, $20, $00, $F8                                      ; $98D6 dy tile attr dx
	.byte $10, $20, $40, $00                                      ; $98DA dy tile attr dx
	.byte $10, $1E, $40, $08                                      ; $98DE dy tile attr dx
	.byte $10, $1C, $40, $10                                      ; $98E2 dy tile attr dx
	.byte $10, $1A, $40, $18                                      ; $98E6 dy tile attr dx
	.byte $80                                                      ; end
ms_01_98EB:
	.byte $E0, $02, $00, $E0                                      ; $98EB dy tile attr dx
	.byte $E0, $04, $00, $E8                                      ; $98EF dy tile attr dx
	.byte $E0, $06, $00, $F0                                      ; $98F3 dy tile attr dx
	.byte $E0, $08, $00, $F8                                      ; $98F7 dy tile attr dx
	.byte $E0, $08, $40, $00                                      ; $98FB dy tile attr dx
	.byte $E0, $06, $40, $08                                      ; $98FF dy tile attr dx
	.byte $E0, $04, $40, $10                                      ; $9903 dy tile attr dx
	.byte $E0, $02, $40, $18                                      ; $9907 dy tile attr dx
	.byte $F0, $0A, $00, $E0                                      ; $990B dy tile attr dx
	.byte $F0, $0C, $00, $E8                                      ; $990F dy tile attr dx
	.byte $F0, $0E, $00, $F0                                      ; $9913 dy tile attr dx
	.byte $F0, $10, $00, $F8                                      ; $9917 dy tile attr dx
	.byte $F0, $10, $40, $00                                      ; $991B dy tile attr dx
	.byte $F0, $0E, $40, $08                                      ; $991F dy tile attr dx
	.byte $F0, $0C, $40, $10                                      ; $9923 dy tile attr dx
	.byte $F0, $0A, $40, $18                                      ; $9927 dy tile attr dx
	.byte $00, $12, $00, $E0                                      ; $992B dy tile attr dx
	.byte $00, $14, $00, $E8                                      ; $992F dy tile attr dx
	.byte $00, $16, $01, $F0                                      ; $9933 dy tile attr dx
	.byte $00, $18, $01, $F8                                      ; $9937 dy tile attr dx
	.byte $00, $18, $41, $00                                      ; $993B dy tile attr dx
	.byte $00, $16, $41, $08                                      ; $993F dy tile attr dx
	.byte $00, $14, $40, $10                                      ; $9943 dy tile attr dx
	.byte $00, $12, $40, $18                                      ; $9947 dy tile attr dx
	.byte $10, $1A, $00, $E0                                      ; $994B dy tile attr dx
	.byte $10, $1C, $00, $E8                                      ; $994F dy tile attr dx
	.byte $10, $1E, $00, $F0                                      ; $9953 dy tile attr dx
	.byte $10, $1E, $40, $08                                      ; $9957 dy tile attr dx
	.byte $10, $1C, $40, $10                                      ; $995B dy tile attr dx
	.byte $10, $1A, $40, $18                                      ; $995F dy tile attr dx
	.byte $80                                                      ; end
ms_01_9964:
	.byte $E0, $02, $00, $E0                                      ; $9964 dy tile attr dx
	.byte $E0, $04, $00, $E8                                      ; $9968 dy tile attr dx
	.byte $E0, $06, $01, $F0                                      ; $996C dy tile attr dx
	.byte $E0, $08, $01, $F8                                      ; $9970 dy tile attr dx
	.byte $E0, $08, $41, $00                                      ; $9974 dy tile attr dx
	.byte $E0, $06, $41, $08                                      ; $9978 dy tile attr dx
	.byte $E0, $04, $40, $10                                      ; $997C dy tile attr dx
	.byte $E0, $02, $40, $18                                      ; $9980 dy tile attr dx
	.byte $F0, $0A, $00, $E0                                      ; $9984 dy tile attr dx
	.byte $F0, $0C, $00, $E8                                      ; $9988 dy tile attr dx
	.byte $F0, $0E, $01, $F0                                      ; $998C dy tile attr dx
	.byte $F0, $10, $01, $F8                                      ; $9990 dy tile attr dx
	.byte $F0, $10, $41, $00                                      ; $9994 dy tile attr dx
	.byte $F0, $0E, $41, $08                                      ; $9998 dy tile attr dx
	.byte $F0, $0C, $40, $10                                      ; $999C dy tile attr dx
	.byte $F0, $0A, $40, $18                                      ; $99A0 dy tile attr dx
	.byte $00, $12, $00, $E0                                      ; $99A4 dy tile attr dx
	.byte $00, $14, $00, $E8                                      ; $99A8 dy tile attr dx
	.byte $00, $16, $01, $F0                                      ; $99AC dy tile attr dx
	.byte $00, $18, $01, $F8                                      ; $99B0 dy tile attr dx
	.byte $00, $1A, $01, $00                                      ; $99B4 dy tile attr dx
	.byte $00, $16, $41, $08                                      ; $99B8 dy tile attr dx
	.byte $00, $14, $40, $10                                      ; $99BC dy tile attr dx
	.byte $00, $12, $40, $18                                      ; $99C0 dy tile attr dx
	.byte $10, $1C, $00, $E0                                      ; $99C4 dy tile attr dx
	.byte $10, $1E, $00, $E8                                      ; $99C8 dy tile attr dx
	.byte $10, $20, $00, $F8                                      ; $99CC dy tile attr dx
	.byte $10, $22, $00, $00                                      ; $99D0 dy tile attr dx
	.byte $10, $1E, $40, $10                                      ; $99D4 dy tile attr dx
	.byte $10, $1C, $40, $18                                      ; $99D8 dy tile attr dx
	.byte $80                                                      ; end
dat_01_99DD:
	.word ms_01_9B97, ms_01_9B8E, ms_01_9B4D, ms_01_9B5A, ms_01_9B67, ms_01_9B74, ms_01_9B81, ms_01_99ED
ms_01_99ED:
	.byte $80                                                      ; end
ms_01_99EE:
	.byte $F8, $00, $00, $F8                                      ; $99EE dy tile attr dx
	.byte $F8, $02, $00, $00                                      ; $99F2 dy tile attr dx
	.byte $80                                                      ; end
ms_01_99F7:
	.byte $F8, $04, $00, $F8                                      ; $99F7 dy tile attr dx
	.byte $F8, $06, $00, $00                                      ; $99FB dy tile attr dx
	.byte $80                                                      ; end
ms_01_9A00:
	.byte $F8, $08, $00, $F8                                      ; $9A00 dy tile attr dx
	.byte $F8, $0A, $00, $00                                      ; $9A04 dy tile attr dx
	.byte $80                                                      ; end
ms_01_9A09:
	.byte $F8, $0C, $00, $F8                                      ; $9A09 dy tile attr dx
	.byte $F8, $0E, $00, $00                                      ; $9A0D dy tile attr dx
	.byte $80                                                      ; end
ms_01_9A12:
	.byte $F8, $10, $00, $F8                                      ; $9A12 dy tile attr dx
	.byte $F8, $12, $00, $00                                      ; $9A16 dy tile attr dx
	.byte $80                                                      ; end
ms_01_9A1B:
	.byte $F8, $14, $00, $F8                                      ; $9A1B dy tile attr dx
	.byte $F8, $16, $00, $00                                      ; $9A1F dy tile attr dx
	.byte $80                                                      ; end
ms_01_9A24:
	.byte $F8, $18, $00, $F8                                      ; $9A24 dy tile attr dx
	.byte $F8, $1A, $00, $00                                      ; $9A28 dy tile attr dx
	.byte $80                                                      ; end
ms_01_9A2D:
	.byte $F8, $1C, $00, $F8                                      ; $9A2D dy tile attr dx
	.byte $F8, $1E, $00, $00                                      ; $9A31 dy tile attr dx
	.byte $80                                                      ; end
ms_01_9A36:
	.byte $F8, $20, $00, $F8                                      ; $9A36 dy tile attr dx
	.byte $F8, $22, $00, $00                                      ; $9A3A dy tile attr dx
	.byte $80                                                      ; end
ms_01_9A3F:
	.byte $F8, $22, $40, $F8                                      ; $9A3F dy tile attr dx
	.byte $F8, $20, $40, $00                                      ; $9A43 dy tile attr dx
	.byte $80                                                      ; end
ms_01_9A48:
	.byte $F0, $24, $00, $F8                                      ; $9A48 dy tile attr dx
	.byte $F0, $26, $00, $00                                      ; $9A4C dy tile attr dx
	.byte $00, $28, $00, $F8                                      ; $9A50 dy tile attr dx
	.byte $00, $28, $40, $00                                      ; $9A54 dy tile attr dx
	.byte $80                                                      ; end
	.byte $F0, $24, $00, $F8, $F0, $26, $00, $00, $00, $28, $00, $F8, $00, $28, $40, $00; $9A59 unread
	.byte $80                                                     ; $9A69 unread
ms_01_9A6A:
	.byte $F8, $2A, $00, $F8                                      ; $9A6A dy tile attr dx
	.byte $F8, $2C, $00, $00                                      ; $9A6E dy tile attr dx
	.byte $80                                                      ; end
ms_01_9A73:
	.byte $F8, $2E, $00, $F8                                      ; $9A73 dy tile attr dx
	.byte $F8, $30, $00, $00                                      ; $9A77 dy tile attr dx
	.byte $80                                                      ; end
ms_01_9A7C:
	.byte $F8, $32, $00, $F8                                      ; $9A7C dy tile attr dx
	.byte $F8, $34, $00, $00                                      ; $9A80 dy tile attr dx
	.byte $80                                                      ; end
ms_01_9A85:
	.byte $F8, $36, $00, $F8                                      ; $9A85 dy tile attr dx
	.byte $F8, $38, $00, $00                                      ; $9A89 dy tile attr dx
	.byte $80                                                      ; end
ms_01_9A8E:
	.byte $F8, $32, $00, $E4                                      ; $9A8E dy tile attr dx
	.byte $F8, $34, $00, $EC                                      ; $9A92 dy tile attr dx
	.byte $F8, $14, $00, $F4                                      ; $9A96 dy tile attr dx
	.byte $F8, $20, $00, $FC                                      ; $9A9A dy tile attr dx
	.byte $F8, $1C, $00, $04                                      ; $9A9E dy tile attr dx
	.byte $F8, $02, $00, $14                                      ; $9AA2 dy tile attr dx
	.byte $80                                                      ; end
ms_01_9AA7:
	.byte $F8, $32, $00, $E4                                      ; $9AA7 dy tile attr dx
	.byte $F8, $34, $00, $EC                                      ; $9AAB dy tile attr dx
	.byte $F8, $14, $00, $F4                                      ; $9AAF dy tile attr dx
	.byte $F8, $20, $00, $FC                                      ; $9AB3 dy tile attr dx
	.byte $F8, $1C, $00, $04                                      ; $9AB7 dy tile attr dx
	.byte $F8, $04, $00, $14                                      ; $9ABB dy tile attr dx
	.byte $80                                                      ; end
ms_01_9AC0:
	.byte $F8, $32, $00, $E4                                      ; $9AC0 dy tile attr dx
	.byte $F8, $34, $00, $EC                                      ; $9AC4 dy tile attr dx
	.byte $F8, $14, $00, $F4                                      ; $9AC8 dy tile attr dx
	.byte $F8, $20, $00, $FC                                      ; $9ACC dy tile attr dx
	.byte $F8, $1C, $00, $04                                      ; $9AD0 dy tile attr dx
	.byte $F8, $06, $00, $14                                      ; $9AD4 dy tile attr dx
	.byte $80                                                      ; end
ms_01_9AD9:
	.byte $F8, $32, $00, $E4                                      ; $9AD9 dy tile attr dx
	.byte $F8, $34, $00, $EC                                      ; $9ADD dy tile attr dx
	.byte $F8, $14, $00, $F4                                      ; $9AE1 dy tile attr dx
	.byte $F8, $20, $00, $FC                                      ; $9AE5 dy tile attr dx
	.byte $F8, $1C, $00, $04                                      ; $9AE9 dy tile attr dx
	.byte $F8, $08, $00, $14                                      ; $9AED dy tile attr dx
	.byte $80                                                      ; end
ms_01_9AF2:
	.byte $F8, $02, $00, $E0                                      ; $9AF2 dy tile attr dx
	.byte $F8, $2E, $00, $E8                                      ; $9AF6 dy tile attr dx
	.byte $F8, $30, $00, $F8                                      ; $9AFA dy tile attr dx
	.byte $F8, $1C, $00, $00                                      ; $9AFE dy tile attr dx
	.byte $F8, $14, $00, $08                                      ; $9B02 dy tile attr dx
	.byte $F8, $1A, $00, $10                                      ; $9B06 dy tile attr dx
	.byte $F8, $3C, $00, $18                                      ; $9B0A dy tile attr dx
	.byte $80                                                      ; end
ms_01_9B0F:
	.byte $F8, $04, $00, $E0                                      ; $9B0F dy tile attr dx
	.byte $F8, $2E, $00, $E8                                      ; $9B13 dy tile attr dx
	.byte $F8, $30, $00, $F8                                      ; $9B17 dy tile attr dx
	.byte $F8, $1C, $00, $00                                      ; $9B1B dy tile attr dx
	.byte $F8, $14, $00, $08                                      ; $9B1F dy tile attr dx
	.byte $F8, $1A, $00, $10                                      ; $9B23 dy tile attr dx
	.byte $F8, $3C, $00, $18                                      ; $9B27 dy tile attr dx
	.byte $80                                                      ; end
ms_01_9B2C:
	.byte $F8, $20, $00, $E0                                      ; $9B2C dy tile attr dx
	.byte $F8, $14, $00, $E8                                      ; $9B30 dy tile attr dx
	.byte $F8, $2A, $00, $F0                                      ; $9B34 dy tile attr dx
	.byte $F8, $1C, $00, $F8                                      ; $9B38 dy tile attr dx
	.byte $F8, $00, $00, $10                                      ; $9B3C dy tile attr dx
	.byte $F8, $38, $00, $18                                      ; $9B40 dy tile attr dx
	.byte $F8, $1C, $00, $20                                      ; $9B44 dy tile attr dx
	.byte $F8, $30, $00, $28                                      ; $9B48 dy tile attr dx
	.byte $80                                                      ; end
ms_01_9B4D:
	.byte $F8, $00, $00, $F4                                      ; $9B4D dy tile attr dx
	.byte $F8, $02, $00, $FC                                      ; $9B51 dy tile attr dx
	.byte $F8, $04, $00, $04                                      ; $9B55 dy tile attr dx
	.byte $80                                                      ; end
ms_01_9B5A:
	.byte $F8, $00, $00, $F4                                      ; $9B5A dy tile attr dx
	.byte $F8, $06, $00, $FC                                      ; $9B5E dy tile attr dx
	.byte $F8, $04, $00, $04                                      ; $9B62 dy tile attr dx
	.byte $80                                                      ; end
ms_01_9B67:
	.byte $F8, $00, $00, $F4                                      ; $9B67 dy tile attr dx
	.byte $F8, $08, $00, $FC                                      ; $9B6B dy tile attr dx
	.byte $F8, $04, $00, $04                                      ; $9B6F dy tile attr dx
	.byte $80                                                      ; end
ms_01_9B74:
	.byte $F8, $00, $00, $F4                                      ; $9B74 dy tile attr dx
	.byte $F8, $0A, $00, $FC                                      ; $9B78 dy tile attr dx
	.byte $F8, $04, $00, $04                                      ; $9B7C dy tile attr dx
	.byte $80                                                      ; end
ms_01_9B81:
	.byte $F8, $00, $00, $F4                                      ; $9B81 dy tile attr dx
	.byte $F8, $0C, $00, $FC                                      ; $9B85 dy tile attr dx
	.byte $F8, $04, $00, $04                                      ; $9B89 dy tile attr dx
	.byte $80                                                      ; end
ms_01_9B8E:
	.byte $F8, $0E, $00, $F8                                      ; $9B8E dy tile attr dx
	.byte $F8, $10, $00, $00                                      ; $9B92 dy tile attr dx
	.byte $80                                                      ; end
ms_01_9B97:
	.byte $F8, $12, $00, $F8                                      ; $9B97 dy tile attr dx
	.byte $F8, $14, $00, $00                                      ; $9B9B dy tile attr dx
	.byte $80                                                      ; end
	.byte $F8, $16, $00, $E8, $F8, $18, $00, $F0, $F8, $1A, $00, $F8, $F8, $1C, $00, $00; $9BA0 unread
	.byte $F8, $1E, $00, $08, $F8, $20, $00, $10, $80             ; $9BB0 unread
ms_01_9BB9:
	.byte $F8, $22, $00, $F8                                      ; $9BB9 dy tile attr dx
	.byte $F8, $24, $00, $00                                      ; $9BBD dy tile attr dx
	.byte $80                                                      ; end
ms_01_9BC2:
	.byte $F8, $26, $00, $F8                                      ; $9BC2 dy tile attr dx
	.byte $F8, $28, $00, $00                                      ; $9BC6 dy tile attr dx
	.byte $80                                                      ; end
ms_01_9BCB:
	.byte $F8, $28, $40, $F8                                      ; $9BCB dy tile attr dx
	.byte $F8, $26, $40, $00                                      ; $9BCF dy tile attr dx
	.byte $80                                                      ; end
ms_01_9BD4:
	.byte $F8, $24, $40, $F8                                      ; $9BD4 dy tile attr dx
	.byte $F8, $22, $40, $00                                      ; $9BD8 dy tile attr dx
	.byte $80                                                      ; end
ms_01_9BDD:
	.byte $F8, $2A, $00, $F4                                      ; $9BDD dy tile attr dx
	.byte $F8, $2C, $00, $FC                                      ; $9BE1 dy tile attr dx
	.byte $F8, $2A, $40, $04                                      ; $9BE5 dy tile attr dx
	.byte $80                                                      ; end
ms_01_9BEA:
	.byte $F0, $00, $00, $F4                                      ; $9BEA dy tile attr dx
	.byte $F0, $02, $00, $FC                                      ; $9BEE dy tile attr dx
	.byte $F0, $00, $40, $04                                      ; $9BF2 dy tile attr dx
	.byte $00, $04, $00, $F4                                      ; $9BF6 dy tile attr dx
	.byte $00, $06, $00, $FC                                      ; $9BFA dy tile attr dx
	.byte $00, $04, $40, $04                                      ; $9BFE dy tile attr dx
	.byte $80                                                      ; end
ms_01_9C03:
	.byte $F0, $08, $00, $F4                                      ; $9C03 dy tile attr dx
	.byte $F0, $0A, $00, $FC                                      ; $9C07 dy tile attr dx
	.byte $F0, $0C, $00, $04                                      ; $9C0B dy tile attr dx
	.byte $00, $0E, $00, $F4                                      ; $9C0F dy tile attr dx
	.byte $00, $10, $00, $FC                                      ; $9C13 dy tile attr dx
	.byte $00, $12, $00, $04                                      ; $9C17 dy tile attr dx
	.byte $80                                                      ; end
ms_01_9C1C:
	.byte $F0, $14, $00, $F4                                      ; $9C1C dy tile attr dx
	.byte $F0, $16, $00, $FC                                      ; $9C20 dy tile attr dx
	.byte $F0, $18, $00, $04                                      ; $9C24 dy tile attr dx
	.byte $00, $1A, $00, $F4                                      ; $9C28 dy tile attr dx
	.byte $00, $1C, $00, $FC                                      ; $9C2C dy tile attr dx
	.byte $00, $1E, $00, $04                                      ; $9C30 dy tile attr dx
	.byte $80                                                      ; end
ms_01_9C35:
	.byte $F0, $0E, $80, $F4                                      ; $9C35 dy tile attr dx
	.byte $F0, $10, $80, $FC                                      ; $9C39 dy tile attr dx
	.byte $F0, $12, $80, $04                                      ; $9C3D dy tile attr dx
	.byte $00, $08, $80, $F4                                      ; $9C41 dy tile attr dx
	.byte $00, $0A, $80, $FC                                      ; $9C45 dy tile attr dx
	.byte $00, $0C, $80, $04                                      ; $9C49 dy tile attr dx
	.byte $80                                                      ; end
ms_01_9C4E:
	.byte $F0, $04, $80, $F4                                      ; $9C4E dy tile attr dx
	.byte $F0, $06, $C0, $FC                                      ; $9C52 dy tile attr dx
	.byte $F0, $04, $C0, $04                                      ; $9C56 dy tile attr dx
	.byte $00, $00, $80, $F4                                      ; $9C5A dy tile attr dx
	.byte $00, $02, $C0, $FC                                      ; $9C5E dy tile attr dx
	.byte $00, $00, $C0, $04                                      ; $9C62 dy tile attr dx
	.byte $80                                                      ; end
ms_01_9C67:
	.byte $F0, $28, $00, $F4                                      ; $9C67 dy tile attr dx
	.byte $F0, $2A, $00, $FC                                      ; $9C6B dy tile attr dx
	.byte $F0, $2C, $00, $04                                      ; $9C6F dy tile attr dx
	.byte $00, $2E, $00, $F4                                      ; $9C73 dy tile attr dx
	.byte $00, $30, $00, $FC                                      ; $9C77 dy tile attr dx
	.byte $00, $32, $00, $04                                      ; $9C7B dy tile attr dx
	.byte $80                                                      ; end
ms_01_9C80:
	.byte $F0, $18, $40, $F4                                      ; $9C80 dy tile attr dx
	.byte $F0, $16, $40, $FC                                      ; $9C84 dy tile attr dx
	.byte $F0, $14, $40, $04                                      ; $9C88 dy tile attr dx
	.byte $00, $1E, $40, $F4                                      ; $9C8C dy tile attr dx
	.byte $00, $1C, $40, $FC                                      ; $9C90 dy tile attr dx
	.byte $00, $1A, $40, $04                                      ; $9C94 dy tile attr dx
	.byte $80                                                      ; end
ms_01_9C99:
	.byte $F0, $0C, $40, $F4                                      ; $9C99 dy tile attr dx
	.byte $F0, $0A, $40, $FC                                      ; $9C9D dy tile attr dx
	.byte $F0, $08, $40, $04                                      ; $9CA1 dy tile attr dx
	.byte $00, $12, $40, $F4                                      ; $9CA5 dy tile attr dx
	.byte $00, $10, $40, $FC                                      ; $9CA9 dy tile attr dx
	.byte $00, $0E, $40, $04                                      ; $9CAD dy tile attr dx
	.byte $80                                                      ; end
ms_01_9CB2:
	.byte $F8, $34, $00, $F4                                      ; $9CB2 dy tile attr dx
	.byte $F8, $36, $00, $FC                                      ; $9CB6 dy tile attr dx
	.byte $F8, $38, $00, $04                                      ; $9CBA dy tile attr dx
	.byte $80                                                      ; end
ms_01_9CBF:
	.byte $F8, $3A, $00, $F4                                      ; $9CBF dy tile attr dx
	.byte $F8, $36, $00, $FC                                      ; $9CC3 dy tile attr dx
	.byte $F8, $3C, $00, $04                                      ; $9CC7 dy tile attr dx
	.byte $80                                                      ; end
ms_01_9CCC:
	.byte $F8, $3E, $00, $F4                                      ; $9CCC dy tile attr dx
	.byte $F8, $36, $00, $FC                                      ; $9CD0 dy tile attr dx
	.byte $F8, $3E, $40, $04                                      ; $9CD4 dy tile attr dx
	.byte $80                                                      ; end
ms_01_9CD9:
	.byte $F8, $40, $00, $F4                                      ; $9CD9 dy tile attr dx
	.byte $F8, $36, $00, $FC                                      ; $9CDD dy tile attr dx
	.byte $F8, $40, $40, $04                                      ; $9CE1 dy tile attr dx
	.byte $80                                                      ; end
dat_01_9CE6:
	.word dat_01_9CFA, dat_01_9CF8, dat_01_9D02, dat_01_9D04
	.byte $06, $9D, $08, $9D, $0A, $9D, $0C, $9D                  ; $9CEE unread
	.byte $0E, $9D                                                ; $9CF6 read
dat_01_9CF8:
	.byte $10, $9D                                                ; $9CF8 unread
dat_01_9CFA:
	.word ms_01_9D15, ms_01_9D1A, ms_01_9D1F, ms_01_9D24
dat_01_9D02:
	.byte $29, $9D                                                ; $9D02 read
dat_01_9D04:
	.byte $2E, $9D, $33, $9D, $3C, $9D, $45, $9D, $4A, $9D        ; $9D04 read
dat_01_9D0E:
	.word ms_01_9B2C
	.byte $F8, $2A, $00, $FC, $80                                 ; $9D10 read
ms_01_9D15:
	.byte $F8, $32, $00, $FC                                      ; $9D15 dy tile attr dx
	.byte $80                                                      ; end
ms_01_9D1A:
	.byte $F8, $32, $40, $FC                                      ; $9D1A dy tile attr dx
	.byte $80                                                      ; end
ms_01_9D1F:
	.byte $F8, $32, $C0, $FC                                      ; $9D1F dy tile attr dx
	.byte $80                                                      ; end
ms_01_9D24:
	.byte $F8, $34, $40, $FC                                      ; $9D24 dy tile attr dx
	.byte $80                                                      ; end
	.byte $F8, $36, $00, $FC, $80, $F8, $24, $00, $FC, $80, $F8, $38, $00, $F8, $F8, $38; $9D29 read
	.byte $40, $00, $80, $F8, $3A, $00, $F8, $F8, $3A, $40, $00, $80, $F8, $3C, $00, $FC; $9D39 read
	.byte $80, $F8, $3E, $00, $FC, $80, $00, $00, $AE, $06, $4E, $06, $F3, $05, $9E, $05; $9D49 read
	.byte $4D, $05, $01, $05, $B9, $04, $75, $04, $35, $04, $F9, $03, $BF, $03, $8A, $03; $9D59 read
	.byte $57, $03, $27, $03, $F9, $02, $CF, $02, $A6, $02, $80, $02, $5C, $02, $3A, $02; $9D69 read
	.byte $1A, $02, $FC, $01, $DF, $01, $C5, $01, $AB, $01, $93, $01, $7C, $01, $67, $01; $9D79 read
	.byte $53, $01, $40, $01, $2E, $01, $1D, $01, $0D, $01, $FE, $00, $EF, $00, $E2, $00; $9D89 read
	.byte $D5, $00, $C9, $00, $BE, $00, $B3, $00, $A9, $00, $A0, $00, $97, $00, $8E, $00; $9D99 read
	.byte $86, $00, $7F, $00, $77, $00, $71, $00, $6A, $00, $64, $00, $5F, $00, $59, $00; $9DA9 read
	.byte $54, $00, $50, $00, $4B, $00, $47, $00, $43, $00, $3F, $00, $3B, $00, $38, $00; $9DB9 read
	.byte $35, $00, $32, $00, $2F, $00, $2C, $00, $2A, $00, $28, $00, $25, $00, $23, $00; $9DC9 read
	.byte $21, $00, $1F, $00, $1D, $00, $1C, $00, $1A, $00, $19, $00, $17, $00, $16, $00; $9DD9 read
	.byte $15, $00, $14, $00, $12, $00, $11, $00, $10, $00, $0F, $00, $0E, $00, $0E, $00; $9DE9 read
	.byte $FF, $FF, $00, $10, $04, $00, $05, $04, $04, $10, $0A, $15, $01, $16, $0A, $01; $9DF9 read
	.byte $15, $16, $03, $17, $17, $04                            ; $9E09 read
	.byte $1C, $1C, $04, $22, $22, $01, $2A, $2A, $01, $2B, $2B, $01, $2C, $2C, $04, $39; $9E0F unread
	.byte $39, $0A, $48, $48, $13, $4F, $2C, $0A, $39, $17, $07, $1C, $4F, $01, $50, $50; $9E1F unread
	.byte $01, $51, $51, $01, $52, $52, $01, $53, $53, $01, $54, $2C, $01, $39, $0A, $04; $9E2F unread
	.byte $15, $54, $05, $5C, $5C, $05, $66, $66, $05, $6F, $6F, $02, $7C, $2C, $06, $39; $9E3F unread

sub_01_9E4F:
	lda $25                     ; $9E4F
	sta obj_dx_lo,x             ; $9E51
	lda $26                     ; $9E54
	sta obj_dx,x                ; $9E56
	lda $27                     ; $9E59
	sta obj_dy_lo,x             ; $9E5B
	lda $28                     ; $9E5E
	sta obj_dy,x                ; $9E60
	rts                         ; $9E63

sub_01_9E64:
	lda #$0F                    ; $9E64
	ldx #$0F                    ; $9E66
loc_01_9E68:
	sta $034A,x                 ; $9E68
	dex                         ; $9E6B
	bpl loc_01_9E68             ; $9E6C
	rts                         ; $9E6E
loc_01_9E6F:
	lda #$37                    ; $9E6F
	jsr sub_00_8B49             ; $9E71
	ldx cur_player              ; $9E74
	lda joy_pressed,x           ; $9E77
	and #$10                    ; $9E79
	beq loc_01_9E7F             ; $9E7B
	lsr obj_active              ; $9E7D
loc_01_9E7F:
	ldx cur_player              ; $9E7F
	lda joy_pressed,x           ; $9E82
	lsr a                       ; $9E84
	lsr a                       ; $9E85
	and #$03                    ; $9E86
	asl a                       ; $9E88
	tax                         ; $9E89
	lda dat_01_9EA4,x           ; $9E8A
	sta $25                     ; $9E8D
	lda dat_01_9EA4+1,x         ; $9E8F
	sta $26                     ; $9E92
	jsr JumpVia25               ; $9E94
	ldx cur_player              ; $9E97
	lda joy_pressed,x           ; $9E9A
	and #$20                    ; $9E9C
	beq loc_01_9EA3             ; $9E9E
	jsr sub_01_9EAD             ; $9EA0
loc_01_9EA3:
	rts                         ; $9EA3
dat_01_9EA4:
	.word loc_01_9EAC, sub_01_9EAD, loc_01_9ECC, loc_01_9EAC
loc_01_9EAC:
	rts                         ; $9EAC

sub_01_9EAD:
	inc $07B0                   ; $9EAD
	lda $07B0                   ; $9EB0
	cmp #$04                    ; $9EB3
	bne loc_01_9EC2             ; $9EB5
	lda #$5C                    ; $9EB7
	sta obj_y                   ; $9EB9
	lda #$00                    ; $9EBC
	sta $07B0                   ; $9EBE
	rts                         ; $9EC1
loc_01_9EC2:
	lda obj_y                   ; $9EC2
	clc                         ; $9EC5
	adc #$10                    ; $9EC6
	sta obj_y                   ; $9EC8
	rts                         ; $9ECB
loc_01_9ECC:
	dec $07B0                   ; $9ECC
	lda $07B0                   ; $9ECF
	cmp #$FF                    ; $9ED2
	bne loc_01_9EE1             ; $9ED4
	lda #$8C                    ; $9ED6
	sta obj_y                   ; $9ED8
	lda #$03                    ; $9EDB
	sta $07B0                   ; $9EDD
	rts                         ; $9EE0
loc_01_9EE1:
	lda obj_y                   ; $9EE1
	sec                         ; $9EE4
	sbc #$10                    ; $9EE5
	sta obj_y                   ; $9EE7
	rts                         ; $9EEA
loc_01_9EEB:
	lda #$17                    ; $9EEB
	jsr sub_00_8B49             ; $9EED
	lda $07B0                   ; $9EF0
	cmp #$03                    ; $9EF3
	bne loc_01_9EF8             ; $9EF5
	rts                         ; $9EF7  ; (not seen executing)
loc_01_9EF8:
	jsr sub_01_9F77             ; $9EF8
	jsr sub_01_9F99             ; $9EFB
	jsr sub_E99D                ; $9EFE
	rts                         ; $9F01
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F02 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F12 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F22 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F32 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F42 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F52 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F62 unread
	.byte $00, $00, $00, $00, $00                                 ; $9F72 unread

sub_01_9F77:
	ldx cur_player              ; $9F77
	lda joy_pressed,x           ; $9F7A
	and #$80                    ; $9F7C
	beq loc_01_9F98             ; $9F7E
	lda obj_x                   ; $9F80
	clc                         ; $9F83
	adc #$08                    ; $9F84
	sta obj_x                   ; $9F86
	jsr sub_01_9FCA             ; $9F89
	inc $07B0                   ; $9F8C
	lda $07B0                   ; $9F8F
	cmp #$03                    ; $9F92
	bne loc_01_9F98             ; $9F94
	lsr obj_active              ; $9F96
loc_01_9F98:
	rts                         ; $9F98

sub_01_9F99:
	ldx cur_player              ; $9F99
	lda joy_pressed,x           ; $9F9C
	lsr a                       ; $9F9E
	lsr a                       ; $9F9F
	and #$03                    ; $9FA0
	asl a                       ; $9FA2
	tax                         ; $9FA3
	lda dat_01_9FB2,x           ; $9FA4
	sta $25                     ; $9FA7
	lda dat_01_9FB2+1,x         ; $9FA9
	sta $26                     ; $9FAC
	jsr JumpVia25               ; $9FAE
	rts                         ; $9FB1
dat_01_9FB2:
	.word loc_01_9FBA, loc_01_9FBB, loc_01_9FD3, loc_01_9FBA
loc_01_9FBA:
	rts                         ; $9FBA
loc_01_9FBB:
	inc $0770                   ; $9FBB  ; (not seen executing)
	lda $0770                   ; $9FBE  ; (not seen executing)
	cmp #$1A                    ; $9FC1  ; (not seen executing)
	bne sub_01_9FCA             ; $9FC3  ; (not seen executing)
	lda #$00                    ; $9FC5  ; (not seen executing)
	sta $0770                   ; $9FC7  ; (not seen executing)

sub_01_9FCA:
	ldy $07B0                   ; $9FCA
	lda $0770                   ; $9FCD
	sta ($42),y                 ; $9FD0
	rts                         ; $9FD2
loc_01_9FD3:
	dec $0770                   ; $9FD3
	lda $0770                   ; $9FD6
	cmp #$FF                    ; $9FD9
	bne loc_01_9FE2             ; $9FDB
	lda #$19                    ; $9FDD
	sta $0770                   ; $9FDF
loc_01_9FE2:
	jmp sub_01_9FCA             ; $9FE2

sub_01_9FE5:
	lda obj_active,x            ; $9FE5
	ora #$40                    ; $9FE7
	sta obj_active,x            ; $9FE9
	rts                         ; $9FEB

sub_01_9FEC:
	lda obj_active,x            ; $9FEC
	and #$BF                    ; $9FEE
	sta obj_active,x            ; $9FF0
	rts                         ; $9FF2
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9FF3 unread

