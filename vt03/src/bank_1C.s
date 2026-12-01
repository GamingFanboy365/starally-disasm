; BANK_1C: ROM chunks $1C
.include "symbols.inc"
.include "globals.inc"
.segment "BANK_1C"

; ROM chunk $1C  file offset $38010-$3A00F  mapped at $8000-$9FFF
; switchable 8K bank ($8000-$9FFF through $4107)
; coverage: 4526 code bytes (4287 seen executing), 2154 data bytes read, 0 gfx, 1512 never touched

	.byte $38, $39, $3A, $15, $E0, $15, $E0, $15, $E0, $45, $E1, $45, $E1, $45, $E1, $10; $8000 read
	.byte $84, $04, $84, $00, $84, $06, $E0, $0B, $E0, $10, $E0, $18, $84, $0C, $84, $08; $8010 read
	.byte $84, $34, $35, $36, $37, $00, $80, $00, $80, $00, $80, $00, $80, $97, $8D, $98; $8020 read
	.byte $8C, $C3, $8E, $B0, $8D, $00, $8A, $00, $8A, $00, $8A, $00, $8A, $8E, $8D, $8F; $8030 read
	.byte $8C, $BA, $8E, $A7, $8D, $EE, $8C, $EF, $8B, $1A, $8E, $07, $8D; $8040 read
	ldx #$00                    ; $804D
	lda paused                  ; $804F
	bne DrawPlayerIfActive      ; $8051
	lda player_flags,x          ; $8053
	bpl UpdatePlayers_Done      ; $8055
	txa                         ; $8057
	pha                         ; $8058
	jsr UpdatePlayer            ; $8059
	pla                         ; $805C
	tax                         ; $805D

DrawPlayerIfActive:  ; player_flags,x bit 7 set -> DrawPlayer
	lda player_flags,x          ; $805E
	bpl UpdatePlayers_Done      ; $8060
	txa                         ; $8062
	pha                         ; $8063
	jsr DrawPlayer              ; $8064
	pla                         ; $8067
	tax                         ; $8068

UpdatePlayers_Done:
	rts                         ; $8069

UpdatePlayer:  ; same as UM6578
	lda player_state,x          ; $806A
	asl a                       ; $806C
	tay                         ; $806D
	lda PlayerStateTable,y      ; $806E
	sta tmp_ptr25               ; $8071
	lda PlayerStateTable+1,y    ; $8073
	sta tmp_ptr25+1             ; $8076
	jmp (tmp_ptr25)             ; $8078
PlayerStateTable:
	.word PlayerState0, PlayerState1

PlayerState0:
	lda player_flags,x          ; $807F
	and #$20                    ; $8081
	beq @loc_1C_8089            ; $8083
	jsr PlayerLaunchMove        ; $8085
	rts                         ; $8088
@loc_1C_8089:
	ldy $96                     ; $8089
	ldx cur_player              ; $808B
	lda joy_held,x              ; $808E
	and #$03                    ; $8091
	asl a                       ; $8093
	tax                         ; $8094
	lda PlayerSteerTable,x      ; $8095
	sta tmp_ptr25               ; $8098
	lda PlayerSteerTable+1,x    ; $809A
	sta tmp_ptr25+1             ; $809D
	jsr JumpVia25               ; $809F
	ldx cur_player              ; $80A2
	lda joy_held,x              ; $80A5
	lsr a                       ; $80A8
	lsr a                       ; $80A9
	and #$03                    ; $80AA
	asl a                       ; $80AC
	tax                         ; $80AD
	lda PlayerSteerTableUpDown,x; $80AE
	sta tmp_ptr25               ; $80B1
	lda PlayerSteerTableUpDown+1,x; $80B3
	sta tmp_ptr25+1             ; $80B6
	jsr JumpVia25               ; $80B8
	ldx cur_player              ; $80BB
	lda joy_pressed,x           ; $80BE
	and #$80                    ; $80C1
	beq @loc_1C_80CD            ; $80C3
	lda #$13                    ; $80C5
	sta sound_request           ; $80C7
	jsr FirePlayerWeapon        ; $80CA
@loc_1C_80CD:
	jsr UpdateInvincibility     ; $80CD
	rts                         ; $80D0

UpdateInvincibility:  ; blink while $0986 counts down after a respawn
	lda invincible_timer        ; $80D1
	beq @loc_1C_80ED            ; $80D4
	dec invincible_timer        ; $80D6
	beq @loc_1C_80E6            ; $80D9
	and #$03                    ; $80DB
	bne @loc_1C_80ED            ; $80DD
	lda player_flags            ; $80DF
	eor #$01                    ; $80E1
	sta player_flags            ; $80E3
	rts                         ; $80E5
@loc_1C_80E6:
	lda player_flags            ; $80E6
	and #$BE                    ; $80E8
	sta player_flags            ; $80EA
	rts                         ; $80EC
@loc_1C_80ED:
	rts                         ; $80ED

PlayerLaunchMove:  ; moves the ship up during the launch, then parks it at the start position
	lda player_y                ; $80EE
	sec                         ; $80F1
	sbc #$08                    ; $80F2
	sta player_y                ; $80F4
	cmp #$F8                    ; $80F7
	bcc @loc_1C_810A            ; $80F9
	jsr ReturnNoOpB             ; $80FB
	lsr player_flags            ; $80FE
	lda #$80                    ; $8100
	sta player_x                ; $8102
	lda #$B0                    ; $8105
	sta player_y                ; $8107
@loc_1C_810A:
	rts                         ; $810A

FirePlayerWeapon:  ; same as UM6578 (shifted +5)
	lda weapon                  ; $810B
	asl a                       ; $810D
	tay                         ; $810E
	lda WeaponFireTable,y       ; $810F
	sta tmp_ptr25               ; $8112
	lda WeaponFireTable+1,y     ; $8114
	sta tmp_ptr25+1             ; $8117
	jmp (tmp_ptr25)             ; $8119
WeaponFireTable:
	.word FireWeapon0, FireWeapon1, FireWeapon2, FireWeapon3, FireWeapon4
	.byte $04, $06, $03, $05, $05                                 ; $8126 unread

FireWeapon0:
	ldy weapon_level            ; $812B
	lda Weapon0ShotCount,y      ; $812D
	jsr ListFreePlayerShotSlots ; $8130
	bmi @loc_1C_8169            ; $8133
	ldy weapon_level            ; $8135
	ldx Weapon0ShotCount,y      ; $8137
@loc_1C_813A:
	ldy free_slot_list,x        ; $813A
	lda #$93                    ; $813D
	sta a:pshot_active,y        ; $813F
	lda #$01                    ; $8142
	sta pshot_type,y            ; $8144
	lda Weapon0ShotFrameIndex,x ; $8147
	sta pshot_frame,y           ; $814A
	lda player_x                ; $814D
	sta pshot_x,y               ; $8150
	lda player_y                ; $8153
	sta pshot_y,y               ; $8156
	jsr Weapon0ShotVelocity     ; $8159
	lda tmp_ptr25               ; $815C
	sta pshot_dx,y              ; $815E
	lda tmp_ptr25+1             ; $8161
	sta pshot_dy,y              ; $8163
	dex                         ; $8166
	bne @loc_1C_813A            ; $8167
@loc_1C_8169:
	rts                         ; $8169
Weapon0ShotCount:  ; = UM6578 $816F
	.byte $01, $03                                                ; $816A read
Weapon0ShotFrameIndex:
	.byte $05, $00, $01, $02, $03, $04                            ; $816C read

Weapon0ShotVelocity:  ; -> $25 dx, $26 dy for shot x: level 0 straight up (0,-10), else spread tables
	lda weapon_level            ; $8172
	bne @loc_1C_817F            ; $8174
	lda #$00                    ; $8176
	sta tmp_ptr25               ; $8178
	lda #$F6                    ; $817A
	sta tmp_ptr25+1             ; $817C
	rts                         ; $817E
@loc_1C_817F:
	lda Weapon0SpreadDX,x       ; $817F
	sta tmp_ptr25               ; $8182
	lda Weapon0SpreadDY,x       ; $8184
	sta tmp_ptr25+1             ; $8187

Weapon0SpreadDX:  ; same as UM6578 (shifted +5)
	rts                         ; $8189
	.byte $00, $02, $FE, $04                                      ; $818A read
Weapon0SpreadDY:
	.byte $FC, $F6, $F7, $F7, $F8, $F8                            ; $818E read

FireWeapon1:
	lda #$03                    ; $8194
	jsr ListFreePlayerShotSlots ; $8196
	bmi @loc_1C_81D8            ; $8199
	inc weapon1_volleys         ; $819B
	ldy weapon_level            ; $819D
	ldx Weapon1ShotCount,y      ; $819F
@loc_1C_81A2:
	ldy free_slot_list,x        ; $81A2
	lda #$D2                    ; $81A5
	sta a:pshot_active,y        ; $81A7
	lda #$02                    ; $81AA
	sta pshot_type,y            ; $81AC
	jsr Weapon1ShotFrame        ; $81AF
	sta pshot_frame,y           ; $81B2
	jsr Weapon1ShotOffsetX      ; $81B5
	clc                         ; $81B8
	adc player_x                ; $81B9
	sta pshot_x,y               ; $81BC
	lda player_y                ; $81BF
	sec                         ; $81C2
	sbc #$04                    ; $81C3
	sta pshot_y,y               ; $81C5
	lda #$00                    ; $81C8
	sta pshot_dx,y              ; $81CA
	sta pshot_dy,y              ; $81CD
	txa                         ; $81D0
	asl a                       ; $81D1
	sta pshot_timer,y           ; $81D2
	dex                         ; $81D5
	bne @loc_1C_81A2            ; $81D6
@loc_1C_81D8:
	rts                         ; $81D8
Weapon1ShotCount:
	.byte $01                                                     ; $81D9 read
	.byte $03, $03                                                ; $81DA unread

Weapon1ShotFrame:  ; pshot frame: level 2 -> $95 & 1 (seeking shot), else 4
	lda weapon_level            ; $81DC
	cmp #$02                    ; $81DE
	bne @loc_1C_81E7            ; $81E0
	lda weapon1_volleys         ; $81E2  ; (not seen executing)
	and #$01                    ; $81E4  ; (not seen executing)
	rts                         ; $81E6  ; (not seen executing)
@loc_1C_81E7:
	lda #$04                    ; $81E7
	rts                         ; $81E9

Weapon1ShotOffsetX:  ; x offset from the ship: level 0 -> 0, else -7/+7 alternating with $95 per volley
	lda weapon_level            ; $81EA
	beq @loc_1C_81F9            ; $81EC
	lda weapon1_volleys         ; $81EE  ; (not seen executing)
	and #$01                    ; $81F0  ; (not seen executing)
	bne @loc_1C_81F7            ; $81F2  ; (not seen executing)
	lda #$F9                    ; $81F4  ; (not seen executing)
	rts                         ; $81F6  ; (not seen executing)
@loc_1C_81F7:
	lda #$07                    ; $81F7  ; (not seen executing)
@loc_1C_81F9:
	rts                         ; $81F9

FireWeapon4:
	ldy #$07                    ; $81FA
@loc_1C_81FC:
	lda a:pshot_active,y        ; $81FC
	bpl @loc_1C_8205            ; $81FF
	dey                         ; $8201
	bpl @loc_1C_81FC            ; $8202
	rts                         ; $8204
@loc_1C_8205:
	lda #$82                    ; $8205
	sta a:pshot_active,y        ; $8207
	lda player_x                ; $820A
	sta pshot_x,y               ; $820D
	lda player_y                ; $8210
	sta pshot_y,y               ; $8213
	lda weapon_level            ; $8216
	cmp #$02                    ; $8218
	bne @loc_1C_821E            ; $821A
	lda #$03                    ; $821C  ; (not seen executing)
@loc_1C_821E:
	sta pshot_frame,y           ; $821E
	lda #$00                    ; $8221
	sta pshot_dx,y              ; $8223
	sta pshot_dx_lo,y           ; $8226
	sta pshot_dy_lo,y           ; $8229
	lda #$F8                    ; $822C
	sta pshot_dy,y              ; $822E
	lda #$03                    ; $8231
	sta pshot_type,y            ; $8233
	lda #$C0                    ; $8236
	sta pshot_timer,y           ; $8238
	sta pshot_angle,y           ; $823B
	rts                         ; $823E

FireWeapon2:
	ldy weapon_level            ; $823F
	lda Weapon2ShotCount,y      ; $8241
	jsr ListFreePlayerShotSlots ; $8244
	bmi @loc_1C_8280            ; $8247
	ldy weapon_level            ; $8249
	ldx Weapon2ShotCount,y      ; $824B
@loc_1C_824E:
	ldy free_slot_list,x        ; $824E
	lda #$93                    ; $8251
	sta a:pshot_active,y        ; $8253
	lda #$04                    ; $8256
	sta pshot_type,y            ; $8258
	lda #$00                    ; $825B
	sta pshot_frame,y           ; $825D
	sta pshot_dx,y              ; $8260
	lda #$F4                    ; $8263
	sta pshot_dy,y              ; $8265
	jsr Weapon2ShotOffset       ; $8268
	lda player_x                ; $826B
	clc                         ; $826E
	adc tmp_ptr27               ; $826F
	sta pshot_x,y               ; $8271
	lda player_y                ; $8274
	clc                         ; $8277
	adc tmp29                   ; $8278
	sta pshot_y,y               ; $827A
	dex                         ; $827D
	bne @loc_1C_824E            ; $827E
@loc_1C_8280:
	rts                         ; $8280
Weapon2ShotCount:
	.byte $02                                                     ; $8281 read
	.byte $03, $04                                                ; $8282 unread

Weapon2ShotOffset:  ; -> $27 x / $29 y offset of shot x in the formation (level 1 has its own tables)
	lda weapon_level            ; $8284
	cmp #$01                    ; $8286
	beq @loc_1C_8295            ; $8288
	lda Weapon2OffsetX,x        ; $828A
	sta tmp_ptr27               ; $828D
	lda Weapon2OffsetY,x        ; $828F
	sta tmp29                   ; $8292
	rts                         ; $8294
@loc_1C_8295:
	lda Weapon2Lv1OffsetX,x     ; $8295  ; (not seen executing)
	sta tmp_ptr27               ; $8298  ; (not seen executing)
	lda Weapon2Lv1OffsetY,x     ; $829A  ; (not seen executing)
	sta tmp29                   ; $829D  ; (not seen executing)

Weapon2OffsetX:  ; same as UM6578 (shifted +5)
	rts                         ; $829F  ; (not seen executing)
	.byte $F8, $08                                                ; $82A0 read
	.byte $F0                                                     ; $82A2 unread
Weapon2OffsetY:
	.byte $10                                                     ; $82A3 unread
Weapon2Lv1OffsetY:
	.byte $00, $00                                                ; $82A4 read
	.byte $0C                                                     ; $82A6 unread
Weapon2Lv1OffsetX:
	.byte $0C, $00, $F4, $0C                                      ; $82A7 unread

FireWeapon3:
	ldy weapon_level            ; $82AB
	lda Weapon3ShotCount,y      ; $82AD
	jsr ListFreePlayerShotSlots ; $82B0
	bmi @loc_1C_82DC            ; $82B3
	ldy weapon_level            ; $82B5
	ldx Weapon3ShotCount,y      ; $82B7
@loc_1C_82BA:
	ldy free_slot_list,x        ; $82BA
	lda #$93                    ; $82BD
	sta a:pshot_active,y        ; $82BF
	lda #$05                    ; $82C2
	sta pshot_type,y            ; $82C4
	jsr Weapon3ShotSetup        ; $82C7
	sta pshot_frame,y           ; $82CA
	lda player_x                ; $82CD
	sta pshot_x,y               ; $82D0
	lda player_y                ; $82D3
	sta pshot_y,y               ; $82D6
	dex                         ; $82D9
	bne @loc_1C_82BA            ; $82DA
@loc_1C_82DC:
	rts                         ; $82DC
Weapon3ShotCount:
	.byte $03                                                     ; $82DD read
	.byte $04, $05                                                ; $82DE unread

Weapon3ShotSetup:  ; sets pshot dx/dy for shot x, returns its frame (separate tables for level 1)
	lda weapon_level            ; $82E0
	cmp #$01                    ; $82E2
	beq @loc_1C_82F6            ; $82E4
	lda Weapon3ShotDX,x         ; $82E6
	sta pshot_dx,y              ; $82E9
	lda Weapon3ShotDY,x         ; $82EC
	sta pshot_dy,y              ; $82EF
	lda Weapon3ShotFrames,x     ; $82F2
	rts                         ; $82F5
@loc_1C_82F6:
	lda Weapon3Lv1ShotDX,x      ; $82F6  ; (not seen executing)
	sta pshot_dx,y              ; $82F9  ; (not seen executing)
	lda Weapon3Lv1ShotDY,x      ; $82FC  ; (not seen executing)
	sta pshot_dy,y              ; $82FF  ; (not seen executing)
	lda Weapon3Lv1ShotFrames,x  ; $8302  ; (not seen executing)

Weapon3ShotFrames:  ; same as UM6578 (shifted +5)
	rts                         ; $8305  ; (not seen executing)
	.byte $00, $02, $03                                           ; $8306 read
	.byte $04                                                     ; $8309 unread
Weapon3ShotDX:  ; same as UM6578 (shifted +5)
	.byte $05                                                     ; $830A unread
	.byte $00, $FB, $05                                           ; $830B read
	.byte $FB                                                     ; $830E unread
Weapon3ShotDY:  ; same as UM6578 (shifted +5)
	.byte $05                                                     ; $830F unread
	.byte $F7, $F9, $F9                                           ; $8310 read
	.byte $07                                                     ; $8313 unread
Weapon3Lv1ShotFrames:  ; same as UM6578 (shifted +5)
	.byte $07, $00, $02, $03                                      ; $8314 unread
Weapon3Lv1ShotDX:
	.byte $01, $00, $FB, $05                                      ; $8318 unread
Weapon3Lv1ShotDY:
	.byte $00, $F7, $F9, $F9, $09                                 ; $831C unread
PlayerSteerTable:
	.word PlayerSteer0, PlayerSteer1, PlayerSteer2, PlayerSteer0
PlayerSteerTableUpDown:  ; second half of PlayerSteerTable: up / down movers
	.word ObjType22_Update, PlayerMoveDown, PlayerMoveUp, ObjType22_Update

PlayerSteer0:
	lda player_bank_frame       ; $8331
	cmp #$05                    ; $8334
	beq @loc_1C_8341            ; $8336
	bcs @loc_1C_833E            ; $8338
	inc player_bank_frame       ; $833A
	rts                         ; $833D
@loc_1C_833E:
	dec player_bank_frame       ; $833E
@loc_1C_8341:
	rts                         ; $8341

PlayerSteer1:
	lda player_x                ; $8342
	sec                         ; $8345
	adc PlayerMoveSpeeds,y      ; $8346
	cmp #$F4                    ; $8349
	bcc @loc_1C_834F            ; $834B
	lda #$F4                    ; $834D
@loc_1C_834F:
	sta player_x                ; $834F
	lda player_bank_frame       ; $8352
	cmp #$0A                    ; $8355
	beq @loc_1C_835C            ; $8357
	inc player_bank_frame       ; $8359
@loc_1C_835C:
	rts                         ; $835C
PlayerMoveSpeeds:
	.byte $01, $02                                                ; $835D unread
	.byte $03                                                     ; $835F read
	.byte $04, $05, $04, $03, $02                                 ; $8360 unread

PlayerSteer2:
	lda player_x                ; $8365
	clc                         ; $8368
	sbc PlayerMoveSpeeds,y      ; $8369
	cmp #$0C                    ; $836C
	bcs @loc_1C_8372            ; $836E
	lda #$0C                    ; $8370
@loc_1C_8372:
	sta player_x                ; $8372
	lda player_bank_frame       ; $8375
	beq @loc_1C_837D            ; $8378
	dec player_bank_frame       ; $837A
@loc_1C_837D:
	rts                         ; $837D

PlayerMoveDown:  ; player_y += speed, clamped to $C0 (UM6578: $C7)
	lda player_y                ; $837E
	sec                         ; $8381
	adc PlayerMoveSpeeds,y      ; $8382
	cmp #$C0                    ; $8385
	bcc @loc_1C_838B            ; $8387
	lda #$C0                    ; $8389
@loc_1C_838B:
	sta player_y                ; $838B
	rts                         ; $838E

PlayerMoveUp:  ; player_y -= speed, clamped to $30
	lda player_y                ; $838F
	clc                         ; $8392
	sbc PlayerMoveSpeeds,y      ; $8393
	cmp #$30                    ; $8396
	bcs @loc_1C_839C            ; $8398
	lda #$30                    ; $839A
@loc_1C_839C:
	sta player_y                ; $839C
	rts                         ; $839F

PlayerState1:
	inc invincible_timer,x      ; $83A0
	lda invincible_timer,x      ; $83A3
	lsr a                       ; $83A6
	lsr a                       ; $83A7
	lsr a                       ; $83A8
	lsr a                       ; $83A9
	sta player_bank_frame       ; $83AA
	cmp #$04                    ; $83AD
	bne @loc_1C_83E5            ; $83AF
	sta player_flags            ; $83B1
	cpx #$00                    ; $83B3
	bne @loc_1C_83D4            ; $83B5
	stx tmp_ptr25               ; $83B7
	ldx cur_player              ; $83B9
	dec lives,x                 ; $83BC
	bmi @loc_1C_83D5            ; $83BF
	ldx tmp_ptr25               ; $83C1
	lda point_items             ; $83C3
	pha                         ; $83C6
	jsr InitPlayers             ; $83C7
	pla                         ; $83CA
	sta point_items             ; $83CB
	lda player_flags            ; $83CE
	ora #$40                    ; $83D0
	sta player_flags            ; $83D2
@loc_1C_83D4:
	rts                         ; $83D4
@loc_1C_83D5:
	ldx tmp_ptr25               ; $83D5
	lda #$00                    ; $83D7
	sta play_active             ; $83D9
	sta script_enabled          ; $83DC
	jsr KillAllObjects          ; $83DE
	jsr StartGameOverDelay      ; $83E1
@loc_1C_83E4:
	rts                         ; $83E4
@loc_1C_83E5:
	cpx #$00                    ; $83E5
	bne @loc_1C_83E4            ; $83E7
	ldy #$0F                    ; $83E9
@loc_1C_83EB:
	lda a:pshot_active,y        ; $83EB
	bpl @loc_1C_83F4            ; $83EE
	dey                         ; $83F0
	bpl @loc_1C_83EB            ; $83F1
	rts                         ; $83F3  ; (not seen executing)
@loc_1C_83F4:
	lda #$01                    ; $83F4
	jsr RandomOffsetPair        ; $83F6
	lda tmp_ptr25               ; $83F9
	clc                         ; $83FB
	adc player_x                ; $83FC
	sta pshot_x,y               ; $83FF
	lda #$00                    ; $8402
	sta pshot_frame,y           ; $8404
	sta pshot_timer,y           ; $8407
	adc tmp_ptr25+1             ; $840A
	bne @loc_1C_842B            ; $840C
	lda tmp_ptr27               ; $840E
	clc                         ; $8410
	adc player_y                ; $8411
	sta pshot_y,y               ; $8414
	lda #$00                    ; $8417
	adc tmp_ptr27+1             ; $8419
	bne @loc_1C_842B            ; $841B
	lda frame_tick              ; $841D
	and #$01                    ; $841F
	ora #$83                    ; $8421
	sta a:pshot_active,y        ; $8423
	lda #$07                    ; $8426
	sta pshot_type,y            ; $8428
@loc_1C_842B:
	rts                         ; $842B

InitPlayers:
	ldx #$00                    ; $842C
	stx weapon_level            ; $842E
	stx weapon                  ; $8430
	ldx #$00                    ; $8432
	lda #$82                    ; $8434
	sta player_flags            ; $8436
	lda #$00                    ; $8438
	sta player_state            ; $843A
	lda #$05                    ; $843C
	sta player_bank_frame       ; $843E
	lda #$80                    ; $8441
	sta invincible_timer        ; $8443
	lda #$00                    ; $8446
	sta player_item_flag        ; $8448
	sta point_items             ; $844B
	lda #$80                    ; $844E
	sta player_x                ; $8450
	lda #$B0                    ; $8453
	sta player_y                ; $8455
	rts                         ; $8458
	.byte $82, $0B, $0B, $8E, $00, $02, $02, $03, $05, $08, $08, $00, $80, $20, $60, $00; $8459 unread
	.byte $00, $40, $40, $00, $00, $FF, $FF, $00, $20, $E8, $D7, $20, $94, $D3, $E6, $85; $8469 unread

RandomOffsetPair:
	sta tmpd0                   ; $8479
	lda #$98                    ; $847B
	clc                         ; $847D
	adc rng_b                   ; $847E
	sta tmp_ptr25               ; $8480
	lda #$9D                    ; $8482
	sta tmp_ptr25+1             ; $8484
	lda (tmp_ptr25),y           ; $8486
	sta tmp_ptr27               ; $8488
	lda #$98                    ; $848A
	clc                         ; $848C
	adc rng_a                   ; $848D
	sta tmp_ptr25               ; $848F
	lda (tmp_ptr25),y           ; $8491
	sta tmp_ptr25               ; $8493
	lda #$00                    ; $8495
	sta tmp_ptr25+1             ; $8497
	sta tmp_ptr27+1             ; $8499
@loc_1C_849B:
	lda tmp_ptr25               ; $849B
	cmp #$80                    ; $849D
	ror a                       ; $849F
	sta tmp_ptr25               ; $84A0
	lda tmp_ptr27               ; $84A2
	cmp #$80                    ; $84A4
	ror a                       ; $84A6
	sta tmp_ptr27               ; $84A7
	dec tmpd0                   ; $84A9
	bpl @loc_1C_849B            ; $84AB
	lda tmp_ptr25               ; $84AD
	bpl @loc_1C_84B3            ; $84AF
	dec tmp_ptr25+1             ; $84B1
@loc_1C_84B3:
	lda tmp_ptr27               ; $84B3
	bpl @loc_1C_84B9            ; $84B5
	dec tmp_ptr27+1             ; $84B7
@loc_1C_84B9:
	rts                         ; $84B9

DrawPlayerSkip:  ; same as UM6578 (shifted +4)
	rts                         ; $84BA  ; (not seen executing)

DrawPlayer:
	cpx #$00                    ; $84BB
	beq @loc_1C_84C6            ; $84BD
	txa                         ; $84BF  ; (not seen executing)
	eor frame_tick              ; $84C0  ; (not seen executing)
	and #$01                    ; $84C2  ; (not seen executing)
	beq DrawPlayerSkip          ; $84C4  ; (not seen executing)
@loc_1C_84C6:
	lda player_y,x              ; $84C6
	sta draw_y                  ; $84C9
	lda player_x,x              ; $84CB
	sta draw_x                  ; $84CE
	lda player_state,x          ; $84D0
	asl a                       ; $84D2
	tay                         ; $84D3
	lda PlayerSpriteSets,y      ; $84D4
	sta tmp_ptr25               ; $84D7
	lda PlayerSpriteSets+1,y    ; $84D9
	sta tmp_ptr25+1             ; $84DC
	lda player_bank_frame,x     ; $84DE
	asl a                       ; $84E1
	tay                         ; $84E2
	lda player_flags,x          ; $84E3
	jmp DrawObjectSprite        ; $84E5
	lda pshot_start             ; $84E8
	clc                         ; $84EA
	adc #$02                    ; $84EB
	cmp #$10                    ; $84ED
	bcc @loc_1C_84F3            ; $84EF
	sbc #$10                    ; $84F1
@loc_1C_84F3:
	sta pshot_start             ; $84F3
	tax                         ; $84F5
@loc_1C_84F6:
	lda paused                  ; $84F6
	bne @loc_1C_850B            ; $84F8
	lda pshot_active,x          ; $84FA
	bpl @loc_1C_8516            ; $84FC
	txa                         ; $84FE
	pha                         ; $84FF
	jsr UpdatePlayerShots       ; $8500
	pla                         ; $8503
	tax                         ; $8504
	pha                         ; $8505
	jsr MovePlayerShotsPhysics  ; $8506
	pla                         ; $8509
	tax                         ; $850A
@loc_1C_850B:
	lda pshot_active,x          ; $850B
	bpl @loc_1C_8516            ; $850D
	txa                         ; $850F
	pha                         ; $8510
	jsr DrawPlayerShots         ; $8511
	pla                         ; $8514
	tax                         ; $8515
@loc_1C_8516:
	inx                         ; $8516
	cpx #$10                    ; $8517
	bne @loc_1C_851D            ; $8519
	ldx #$00                    ; $851B
@loc_1C_851D:
	cpx pshot_start             ; $851D
	bne @loc_1C_84F6            ; $851F
	rts                         ; $8521

UpdatePlayerShots:  ; same as UM6578 (shifted +4)
	lda pshot_type,x            ; $8522
	asl a                       ; $8525
	tay                         ; $8526
	lda PlayerShotTable,y       ; $8527
	sta tmp_ptr25               ; $852A
	lda PlayerShotTable+1,y     ; $852C
	sta tmp_ptr25+1             ; $852F
	jmp (tmp_ptr25)             ; $8531
PlayerShotTable:
	.word PlayerShotType0_Update, MovePlayerShot, PlayerShotType2_Update, PlayerShotType3_Update, MovePlayerShot, MovePlayerShot, MovePlayerShot, PlayerShotType7_Update

PlayerShotType0_Update:
	lda pshot_active,x          ; $8544
	ora #$20                    ; $8546
	sta pshot_active,x          ; $8548
	inc pshot_frame,x           ; $854A
	lda pshot_frame,x           ; $854D
	cmp #$04                    ; $8550
	bne @loc_1C_8556            ; $8552
	sta pshot_active,x          ; $8554
@loc_1C_8556:
	rts                         ; $8556

MovePlayerShot:
	lda pshot_x,x               ; $8557
	sta tmp_ptr25               ; $855A
	lda pshot_y,x               ; $855C
	sta tmp_ptr25+1             ; $855F
	jsr CalcShotTileAddress     ; $8561
	rts                         ; $8564
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00   ; $8565 unread

CalcShotTileAddress:  ; ($25 x, $26 y) -> nametable-buffer address in $25/$26 when $3A != 0; never taken in play
	lda shot_tile_check         ; $8570
	beq @loc_1C_85AA            ; $8572
	lda tmp_ptr25               ; $8574  ; (not seen executing)
	clc                         ; $8576  ; (not seen executing)
	adc scroll_y                ; $8577  ; (not seen executing)
	tay                         ; $8579  ; (not seen executing)
	lda #$00                    ; $857A  ; (not seen executing)
	adc ppuctrl_shadow          ; $857C  ; (not seen executing)
	lsr a                       ; $857E  ; (not seen executing)
	bcs @loc_1C_85AB            ; $857F  ; (not seen executing)
	tya                         ; $8581  ; (not seen executing)
	lsr a                       ; $8582  ; (not seen executing)
	lsr a                       ; $8583  ; (not seen executing)
	lsr a                       ; $8584  ; (not seen executing)
	sta tmp_ptr25               ; $8585  ; (not seen executing)
	lda tmp_ptr25+1             ; $8587  ; (not seen executing)
	ldy #$08                    ; $8589  ; (not seen executing)
	sty tmp_ptr25+1             ; $858B  ; (not seen executing)
	clc                         ; $858D  ; (not seen executing)
	adc scroll_x                ; $858E  ; (not seen executing)
	bcs @loc_1C_8596            ; $8590  ; (not seen executing)
	cmp #$F0                    ; $8592  ; (not seen executing)
	bcc @loc_1C_859E            ; $8594  ; (not seen executing)
@loc_1C_8596:
	sbc #$F0                    ; $8596  ; (not seen executing)
	cmp #$F0                    ; $8598  ; (not seen executing)
	bcc @loc_1C_859E            ; $859A  ; (not seen executing)
	sbc #$F0                    ; $859C  ; (not seen executing)
@loc_1C_859E:
	and #$F8                    ; $859E  ; (not seen executing)
	asl a                       ; $85A0  ; (not seen executing)
	rol tmp_ptr25+1             ; $85A1  ; (not seen executing)
	asl a                       ; $85A3  ; (not seen executing)
	rol tmp_ptr25+1             ; $85A4  ; (not seen executing)
	ora tmp_ptr25               ; $85A6  ; (not seen executing)
	sta tmp_ptr25               ; $85A8  ; (not seen executing)
@loc_1C_85AA:
	rts                         ; $85AA
@loc_1C_85AB:
	lda #$00                    ; $85AB  ; (not seen executing)
	sta tmp_ptr25+1             ; $85AD  ; (not seen executing)
	rts                         ; $85AF  ; (not seen executing)
	.byte $E0, $20                                                ; $85B0 unread

NextObjectSlotY:  ; y = (y + 1) & $1F
	iny                         ; $85B2
	cpy #$20                    ; $85B3
	bne @loc_1C_85B9            ; $85B5
	ldy #$00                    ; $85B7
@loc_1C_85B9:
	rts                         ; $85B9

Weapon1ShotWaitLaunch:  ; counts $05A0 down, then gives the shot dy = -8
	dec pshot_timer,x           ; $85BA
	bpl @loc_1C_85C4            ; $85BD
	lda #$F8                    ; $85BF
	sta pshot_dy,x              ; $85C1
@loc_1C_85C4:
	rts                         ; $85C4
Weapon1SeekDX:
	.byte $FA, $06, $00                                           ; $85C5 unread

PlayerShotType2_Update:
	jsr MovePlayerShot          ; $85C8
	lda pshot_timer,x           ; $85CB
	bpl Weapon1ShotWaitLaunch   ; $85CE
	ldy pshot_frame,x           ; $85D0
	cpy #$02                    ; $85D3
	bcs @loc_1C_8614            ; $85D5
	lda #$00                    ; $85D7  ; (not seen executing)
	sta tmpd1                   ; $85D9  ; (not seen executing)
	ldy #$1F                    ; $85DB  ; (not seen executing)
@loc_1C_85DD:
	lda a:obj_active,y          ; $85DD  ; (not seen executing)
	bpl @loc_1C_8611            ; $85E0  ; (not seen executing)
	lda obj_hp,y                ; $85E2  ; (not seen executing)
	bmi @loc_1C_8611            ; $85E5  ; (not seen executing)
	beq @loc_1C_8611            ; $85E7  ; (not seen executing)
	lda pshot_y,x               ; $85E9  ; (not seen executing)
	sec                         ; $85EC  ; (not seen executing)
	sbc obj_y,y                 ; $85ED  ; (not seen executing)
	bmi @loc_1C_8611            ; $85F0  ; (not seen executing)
	sta tmpd0                   ; $85F2  ; (not seen executing)
	lda pshot_frame,x           ; $85F4  ; (not seen executing)
	bne @loc_1C_8602            ; $85F7  ; (not seen executing)
	lda pshot_x,x               ; $85F9  ; (not seen executing)
	sec                         ; $85FC  ; (not seen executing)
	sbc obj_x,y                 ; $85FD  ; (not seen executing)
	bne @loc_1C_8609            ; $8600  ; (not seen executing)
@loc_1C_8602:
	lda obj_x,y                 ; $8602  ; (not seen executing)
	sec                         ; $8605  ; (not seen executing)
	sbc pshot_x,x               ; $8606  ; (not seen executing)
@loc_1C_8609:
	bcc @loc_1C_8611            ; $8609  ; (not seen executing)
	sbc tmpd0                   ; $860B  ; (not seen executing)
	cmp #$F8                    ; $860D  ; (not seen executing)
	bcs @loc_1C_8615            ; $860F  ; (not seen executing)
@loc_1C_8611:
	dey                         ; $8611  ; (not seen executing)
	bpl @loc_1C_85DD            ; $8612  ; (not seen executing)
@loc_1C_8614:
	rts                         ; $8614
@loc_1C_8615:
	ldy pshot_frame,x           ; $8615  ; (not seen executing)
	lda Weapon1SeekDX,y         ; $8618  ; (not seen executing)
	sta pshot_dx,x              ; $861B  ; (not seen executing)
	inc pshot_frame,x           ; $861E  ; (not seen executing)
	inc pshot_frame,x           ; $8621  ; (not seen executing)
	lda #$FA                    ; $8624  ; (not seen executing)
	sta pshot_dy,x              ; $8626  ; (not seen executing)
	rts                         ; $8629  ; (not seen executing)

PlayerShotType3_Update:
	jsr MovePlayerShot          ; $862A
	ldy pshot_timer,x           ; $862D
	bmi @loc_1C_8637            ; $8630
	lda a:obj_active,y          ; $8632
	bmi @loc_1C_8657            ; $8635
@loc_1C_8637:
	ldy homing_search_slot      ; $8637
@loc_1C_8639:
	lda a:obj_active,y          ; $8639
	bpl @loc_1C_8645            ; $863C
	lda obj_hp,y                ; $863E
	bmi @loc_1C_8645            ; $8641
	bne @loc_1C_864D            ; $8643
@loc_1C_8645:
	jsr NextObjectSlotY         ; $8645
	cpy homing_search_slot      ; $8648
	bne @loc_1C_8639            ; $864A
	rts                         ; $864C
@loc_1C_864D:
	tya                         ; $864D
	sta pshot_timer,x           ; $864E
	jsr NextObjectSlotY         ; $8651
	sty homing_search_slot      ; $8654
	tay                         ; $8656
@loc_1C_8657:
	lda pshot_x,x               ; $8657
	sta spawn_block_ptr         ; $865A
	lda pshot_y,x               ; $865C
	sta spawn_block_ptr+1       ; $865F
	lda pshot_angle,x           ; $8661
	sta tmp2f                   ; $8664
	jsr HomingTurnDirection     ; $8666
	sta tmpd0                   ; $8669
	ldy weapon_level            ; $866B
	lda HomingTurnRateExtra,y   ; $866D
	beq @loc_1C_867D            ; $8670
	tay                         ; $8672  ; (not seen executing)
	lda tmpd0                   ; $8673  ; (not seen executing)
@loc_1C_8675:
	clc                         ; $8675  ; (not seen executing)
	adc tmpd0                   ; $8676  ; (not seen executing)
	dey                         ; $8678  ; (not seen executing)
	bne @loc_1C_8675            ; $8679  ; (not seen executing)
	sta tmpd0                   ; $867B  ; (not seen executing)
@loc_1C_867D:
	lda pshot_angle,x           ; $867D
	clc                         ; $8680
	adc tmpd0                   ; $8681
	sta pshot_angle,x           ; $8683
	txa                         ; $8686
	tay                         ; $8687
	lda pshot_angle,x           ; $8688
	jmp ComputeVelocity_Table   ; $868B
	.byte $60                                                     ; $868E unread
HomingTurnRateExtra:
	.byte $00                                                     ; $868F read
	.byte $01, $04                                                ; $8690 unread

HomingTurnDirection:  ; homing shot at ($2D,$2E) angle $2F vs object y: returns 0 / +1 / -1 turn (step 2)
	stx tmp34                   ; $8692
	lda tmp2f                   ; $8694
	jsr DistSqToObjectAtAngle   ; $8696
	lda tmp29                   ; $8699
	sta tmp_ptr2b               ; $869B
	lda tmp29+1                 ; $869D
	sta tmp_ptr2b+1             ; $869F
	lda tmp2f                   ; $86A1
	sec                         ; $86A3
	sbc #$02                    ; $86A4
	jsr DistSqToObjectAtAngle   ; $86A6
	lda tmp29+1                 ; $86A9
	cmp tmp_ptr2b+1             ; $86AB
	bne @loc_1C_86B5            ; $86AD
	lda tmp29                   ; $86AF
	cmp tmp_ptr2b               ; $86B1
	beq @loc_1C_86CD            ; $86B3
@loc_1C_86B5:
	bcc @loc_1C_86D7            ; $86B5
	lda tmp2f                   ; $86B7
	clc                         ; $86B9
	adc #$02                    ; $86BA
	jsr DistSqToObjectAtAngle   ; $86BC
	lda tmp29+1                 ; $86BF
	cmp tmp_ptr2b+1             ; $86C1
	bne @loc_1C_86CB            ; $86C3
	lda tmp29                   ; $86C5
	cmp tmp_ptr2b               ; $86C7
	beq @loc_1C_86CD            ; $86C9
@loc_1C_86CB:
	bcc @loc_1C_86D2            ; $86CB
@loc_1C_86CD:
	ldx tmp34                   ; $86CD
	lda #$00                    ; $86CF
	rts                         ; $86D1
@loc_1C_86D2:
	ldx tmp34                   ; $86D2
	lda #$01                    ; $86D4
	rts                         ; $86D6
@loc_1C_86D7:
	ldx tmp34                   ; $86D7
	lda #$FF                    ; $86D9
	rts                         ; $86DB

DistSqToObjectAtAngle:  ; same as UM6578
	jsr AngleToVelocity         ; $86DC
	lda spawn_block_ptr         ; $86DF
	clc                         ; $86E1
	adc tmp_ptr25+1             ; $86E2
	sec                         ; $86E4
	sbc obj_x,y                 ; $86E5
	bcs @loc_1C_86EF            ; $86E8
	eor #$FF                    ; $86EA
	clc                         ; $86EC
	adc #$01                    ; $86ED
@loc_1C_86EF:
	jsr SquareHalf              ; $86EF
	lda tmp_ptr25               ; $86F2
	sta tmp29                   ; $86F4
	lda tmp_ptr25+1             ; $86F6
	sta tmp29+1                 ; $86F8
	lda spawn_block_ptr+1       ; $86FA
	clc                         ; $86FC
	adc tmp_ptr27+1             ; $86FD
	sec                         ; $86FF
	sbc obj_y,y                 ; $8700
	bcs @loc_1C_870A            ; $8703
	eor #$FF                    ; $8705
	clc                         ; $8707
	adc #$01                    ; $8708
@loc_1C_870A:
	jsr SquareHalf              ; $870A
	clc                         ; $870D
	lda tmp29                   ; $870E
	adc tmp_ptr25               ; $8710
	sta tmp29                   ; $8712
	lda tmp29+1                 ; $8714
	adc tmp_ptr25+1             ; $8716
	sta tmp29+1                 ; $8718
	rts                         ; $871A

PlayerShotType7_Update:
	inc pshot_timer,x           ; $871B
	lda pshot_timer,x           ; $871E
	cmp #$08                    ; $8721
	beq @loc_1C_872A            ; $8723
	lsr a                       ; $8725
	sta pshot_frame,x           ; $8726
	rts                         ; $8729
@loc_1C_872A:
	lsr pshot_active,x          ; $872A
	rts                         ; $872C

DrawPlayerShotsSkip:  ; same as UM6578
	rts                         ; $872D

DrawPlayerShots:
	txa                         ; $872E
	eor frame_tick              ; $872F
	lsr a                       ; $8731
	bcc DrawPlayerShotsSkip     ; $8732
	lda pshot_y,x               ; $8734
	sta draw_y                  ; $8737
	lda pshot_x,x               ; $8739
	sta draw_x                  ; $873C
	lda pshot_type,x            ; $873E
	asl a                       ; $8741
	tay                         ; $8742
	lda PlayerShotFrameLists,y  ; $8743
	sta tmp_ptr25               ; $8746
	lda PlayerShotFrameListsB,y ; $8748
	sta tmp_ptr25+1             ; $874B
	lda pshot_frame,x           ; $874D
	asl a                       ; $8750
	tay                         ; $8751
	lda pshot_active,x          ; $8752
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
	lda pshot_active,x          ; $8800
	asl a                       ; $8802
	asl a                       ; $8803
	bmi @loc_1C_8849            ; $8804
	asl a                       ; $8806
	bmi @loc_1C_882F            ; $8807
	lda pshot_x_frac,x          ; $8809
	adc pshot_dx_lo,x           ; $880C
	sta pshot_x_frac,x          ; $880F
	lda pshot_x,x               ; $8812
	adc pshot_dx,x              ; $8815
	sta pshot_x,x               ; $8818
	clc                         ; $881B
	adc #$07                    ; $881C
	cmp #$0E                    ; $881E
	bcc @loc_1C_8850            ; $8820
	lda pshot_y_frac,x          ; $8822
	clc                         ; $8825
	adc pshot_dy_lo,x           ; $8826
	sta pshot_y_frac,x          ; $8829
	jmp @loc_1C_8840            ; $882C
@loc_1C_882F:
	lda pshot_x,x               ; $882F
	adc pshot_dx,x              ; $8832
	sta pshot_x,x               ; $8835
	clc                         ; $8838
	adc #$07                    ; $8839
	cmp #$0E                    ; $883B
	bcc @loc_1C_8850            ; $883D
	clc                         ; $883F
@loc_1C_8840:
	lda pshot_y,x               ; $8840
	adc pshot_dy,x              ; $8843
	sta pshot_y,x               ; $8846
@loc_1C_8849:
	lda pshot_y,x               ; $8849
	cmp #$E0                    ; $884C
	bcc @loc_1C_8852            ; $884E
@loc_1C_8850:
	lsr pshot_active,x          ; $8850
@loc_1C_8852:
	rts                         ; $8852
	ldx #$00                    ; $8853
	lda paused                  ; $8855
	bne @loc_1C_886F            ; $8857
@loc_1C_8859:
	lda obj_active,x            ; $8859
	bpl @loc_1C_886A            ; $885B
	txa                         ; $885D
	pha                         ; $885E
	jsr RunObjectHandler        ; $885F
	pla                         ; $8862
	tax                         ; $8863
	pha                         ; $8864
	jsr MoveObject              ; $8865
	pla                         ; $8868
	tax                         ; $8869
@loc_1C_886A:
	inx                         ; $886A
	cpx #$20                    ; $886B
	bne @loc_1C_8859            ; $886D
@loc_1C_886F:
	lda obj_start               ; $886F
	clc                         ; $8871
	adc #$04                    ; $8872
	cmp #$20                    ; $8874
	bcc UpdateObjects           ; $8876
	sbc #$20                    ; $8878

UpdateObjects:  ; walk the 32 object slots, starting at $91, run each active one
	sta obj_start               ; $887A
	tax                         ; $887C
@loc_1C_887D:
	lda obj_active,x            ; $887D
	bpl @loc_1C_8888            ; $887F
	txa                         ; $8881
	pha                         ; $8882
	jsr DrawObject              ; $8883
	pla                         ; $8886
	tax                         ; $8887
@loc_1C_8888:
	inx                         ; $8888
	cpx #$20                    ; $8889
	bne @loc_1C_888F            ; $888B
	ldx #$00                    ; $888D
@loc_1C_888F:
	cpx obj_start               ; $888F
	bne @loc_1C_887D            ; $8891
	rts                         ; $8893

RunObjectHandler:  ; same as UM6578
	lda obj_type,x              ; $8894
	asl a                       ; $8897
	tay                         ; $8898
	lda ObjectHandlerTable,y    ; $8899
	sta tmp_ptr25               ; $889C
	lda ObjectHandlerTable+1,y  ; $889E
	sta tmp_ptr25+1             ; $88A1
	jmp (tmp_ptr25)             ; $88A3

DrawObject:  ; same as UM6578
	lda obj_y,x                 ; $88A6
	sta draw_y                  ; $88A9
	lda obj_x,x                 ; $88AB
	sta draw_x                  ; $88AE
	lda obj_type,x              ; $88B0
	asl a                       ; $88B3
	tay                         ; $88B4
	lda ObjectSpriteSets,y      ; $88B5
	sta tmp_ptr25               ; $88B8
	lda ObjectSpriteSets+1,y    ; $88BA
	sta tmp_ptr25+1             ; $88BD
	lda obj_frame,x             ; $88BF
	asl a                       ; $88C2
	tay                         ; $88C3
	lda obj_active,x            ; $88C4
	jmp DrawObjectSprite        ; $88C6

MoveObject:  ; same as UM6578
	lda obj_active,x            ; $88C9
	asl a                       ; $88CB
	asl a                       ; $88CC
	bpl @loc_1C_88D2            ; $88CD
	jmp @loc_1C_8915            ; $88CF
@loc_1C_88D2:
	asl a                       ; $88D2
	bmi @loc_1C_88FB            ; $88D3
	lda obj_x_frac,x            ; $88D5
	adc obj_dx_lo,x             ; $88D8
	sta obj_x_frac,x            ; $88DB
	lda obj_x,x                 ; $88DE
	adc obj_dx,x                ; $88E1
	sta obj_x,x                 ; $88E4
	clc                         ; $88E7
	adc #$07                    ; $88E8
	cmp #$0E                    ; $88EA
	bcc @loc_1C_891C            ; $88EC
	lda obj_y_frac,x            ; $88EE
	clc                         ; $88F1
	adc obj_dy_lo,x             ; $88F2
	sta obj_y_frac,x            ; $88F5
	jmp @loc_1C_890C            ; $88F8
@loc_1C_88FB:
	lda obj_x,x                 ; $88FB
	adc obj_dx,x                ; $88FE
	sta obj_x,x                 ; $8901
	clc                         ; $8904
	adc #$07                    ; $8905
	cmp #$0E                    ; $8907
	bcc @loc_1C_891C            ; $8909
	clc                         ; $890B
@loc_1C_890C:
	lda obj_y,x                 ; $890C
	adc obj_dy,x                ; $890F
	sta obj_y,x                 ; $8912
@loc_1C_8915:
	lda obj_y,x                 ; $8915
	cmp #$D0                    ; $8918
	bcc @loc_1C_891E            ; $891A
@loc_1C_891C:
	lsr obj_active,x            ; $891C
@loc_1C_891E:
	rts                         ; $891E
	lda eshot_start             ; $891F
	clc                         ; $8921
	adc #$04                    ; $8922
	cmp #$20                    ; $8924
	bcc @loc_1C_892A            ; $8926
	sbc #$20                    ; $8928
@loc_1C_892A:
	sta eshot_start             ; $892A
	tax                         ; $892C
@loc_1C_892D:
	lda paused                  ; $892D
	bne @loc_1C_8943            ; $892F
	lda eshot_active,x          ; $8931
	bpl @loc_1C_894F            ; $8934
	txa                         ; $8936
	pha                         ; $8937
	jsr UpdateEnemyShot         ; $8938
	pla                         ; $893B
	tax                         ; $893C
	pha                         ; $893D
	jsr MoveEnemyShot           ; $893E
	pla                         ; $8941
	tax                         ; $8942
@loc_1C_8943:
	lda eshot_active,x          ; $8943
	bpl @loc_1C_894F            ; $8946
	txa                         ; $8948
	pha                         ; $8949
	jsr DrawEnemyShot           ; $894A
	pla                         ; $894D
	tax                         ; $894E
@loc_1C_894F:
	inx                         ; $894F
	cpx #$20                    ; $8950
	bne @loc_1C_8956            ; $8952
	ldx #$00                    ; $8954
@loc_1C_8956:
	cpx eshot_start             ; $8956
	bne @loc_1C_892D            ; $8958
	rts                         ; $895A

UpdateEnemyShot:  ; same as UM6578
	lda eshot_type,x            ; $895B
	asl a                       ; $895E
	tay                         ; $895F
	lda EnemyShotTable,y        ; $8960
	sta tmp_ptr25               ; $8963
	lda EnemyShotTable+1,y      ; $8965
	sta tmp_ptr25+1             ; $8968
	jmp (tmp_ptr25)             ; $896A
EnemyShotTable:
	.word EnemyShotType0_Update, EnemyShotType1_Update, EnemyShotType1_Update, EnemyShotType1_Update, EnemyShotType1_Update, EnemyShotType1_Update, EnemyShotType1_Update, EnemyShotType1_Update
	.word EnemyShotType8_Update

EnemyShotType0_Update:
	inc eshot_timer,x           ; $897F
	lda eshot_timer,x           ; $8982
	lsr a                       ; $8985
	lsr a                       ; $8986
	and #$03                    ; $8987
	sta eshot_frame,x           ; $8989
	rts                         ; $898C

DrawEnemyShot:  ; same as UM6578
	lda eshot_y,x               ; $898D
	sta draw_y                  ; $8990
	lda eshot_x,x               ; $8992
	sta draw_x                  ; $8995
	lda eshot_type,x            ; $8997
	asl a                       ; $899A
	tay                         ; $899B
	lda EnemyShotSpriteSets,y   ; $899C
	sta tmp_ptr25               ; $899F
	lda EnemyShotSpriteSets+1,y ; $89A1
	sta tmp_ptr25+1             ; $89A4
	lda eshot_frame,x           ; $89A6
	asl a                       ; $89A9
	tay                         ; $89AA
	lda eshot_active,x          ; $89AB
	jmp DrawObjectSprite        ; $89AE

EnemyShotType1_Update:
	rts                         ; $89B1

EnemyShotType8_Update:
	dec eshot_timer             ; $89B2
	bne @loc_1C_89C8            ; $89B5
	lsr eshot_active            ; $89B7
	lda #$00                    ; $89BA
	sta game_cleared            ; $89BC
	lda #$01                    ; $89BF
	sta game_loop_exit          ; $89C1
	lda #$01                    ; $89C3
	sta $6825                   ; $89C5
@loc_1C_89C8:
	rts                         ; $89C8

MoveEnemyShot:  ; same as UM6578 (shifted -5)
	lda eshot_active,x          ; $89C9
	asl a                       ; $89CC
	asl a                       ; $89CD
	bpl @loc_1C_89D3            ; $89CE
	jmp @loc_1C_8A16            ; $89D0  ; (not seen executing)
@loc_1C_89D3:
	asl a                       ; $89D3
	bmi @loc_1C_89FC            ; $89D4
	lda eshot_x_frac,x          ; $89D6
	adc eshot_dx_lo,x           ; $89D9
	sta eshot_x_frac,x          ; $89DC
	lda eshot_x,x               ; $89DF
	adc eshot_dx,x              ; $89E2
	sta eshot_x,x               ; $89E5
	clc                         ; $89E8
	adc #$07                    ; $89E9
	cmp #$0E                    ; $89EB
	bcc @loc_1C_8A1D            ; $89ED
	lda eshot_y_frac,x          ; $89EF
	clc                         ; $89F2
	adc eshot_dy_lo,x           ; $89F3
	sta eshot_y_frac,x          ; $89F6
	jmp @loc_1C_8A0D            ; $89F9
@loc_1C_89FC:
	lda eshot_x,x               ; $89FC  ; (not seen executing)
	adc eshot_dx,x              ; $89FF  ; (not seen executing)
	sta eshot_x,x               ; $8A02  ; (not seen executing)
	clc                         ; $8A05  ; (not seen executing)
	adc #$08                    ; $8A06  ; (not seen executing)
	cmp #$10                    ; $8A08  ; (not seen executing)
	bcc @loc_1C_8A1D            ; $8A0A  ; (not seen executing)
	clc                         ; $8A0C  ; (not seen executing)
@loc_1C_8A0D:
	lda eshot_y,x               ; $8A0D
	adc eshot_dy,x              ; $8A10
	sta eshot_y,x               ; $8A13
@loc_1C_8A16:
	lda eshot_y,x               ; $8A16
	cmp #$D0                    ; $8A19
	bcc @loc_1C_8A20            ; $8A1B
@loc_1C_8A1D:
	lsr eshot_active,x          ; $8A1D
@loc_1C_8A20:
	rts                         ; $8A20
	.byte $18, $7D, $10, $07, $9D, $10, $07, $49, $03, $B0, $03, $2C, $44, $DD, $60; $8A21 unread

DrawObjectSprite:  ; = UM6578 $8A2B (VT03: palette from the low 2 bits only)
	and #$03                    ; $8A30
	tax                         ; $8A32
	lda SpriteAttrAddByFlags,x  ; $8A33
	sta spr_attr_add            ; $8A36
	lda (tmp_ptr25),y           ; $8A38
	sta ptr16                   ; $8A3A
	iny                         ; $8A3C
	lda (tmp_ptr25),y           ; $8A3D
	sta ptr16+1                 ; $8A3F
	jmp DrawMetasprite          ; $8A41
SpriteAttrAddByFlags:  ; same as UM6578 (shifted +16)
	.byte $00, $01, $02, $03                                      ; $8A44 read
	.byte $00, $01, $02, $03, $00, $01, $02, $03, $00, $01, $02, $03; $8A48 unread

AddObjectDX:  ; same as UM6578 (shifted +16)
	clc                         ; $8A54
	adc obj_dx_lo,x             ; $8A55
	sta obj_dx_lo,x             ; $8A58
	bcc @loc_1C_8A60            ; $8A5B
	inc obj_dx,x                ; $8A5D
@loc_1C_8A60:
	rts                         ; $8A60

SubtractObjectDX:  ; same as UM6578 (shifted +16)
	sta tmpd0                   ; $8A61
	lda obj_dx_lo,x             ; $8A63
	sec                         ; $8A66
	sbc tmpd0                   ; $8A67
	sta obj_dx_lo,x             ; $8A69
	bcs @loc_1C_8A71            ; $8A6C
	dec obj_dx,x                ; $8A6E
@loc_1C_8A71:
	rts                         ; $8A71

AddObjectDY:  ; same as UM6578 (shifted +16)
	clc                         ; $8A72
	adc obj_dy_lo,x             ; $8A73
	sta obj_dy_lo,x             ; $8A76
	bcc @loc_1C_8A7E            ; $8A79
	inc obj_dy,x                ; $8A7B
@loc_1C_8A7E:
	rts                         ; $8A7E

SubtractObjectDY:  ; same as UM6578 (shifted +16)
	sta stage_data_bank         ; $8A7F
	lda obj_dy_lo,x             ; $8A81
	sec                         ; $8A84
	sbc stage_data_bank         ; $8A85
	sta obj_dy_lo,x             ; $8A87
	bcs @loc_1C_8A8F            ; $8A8A
	dec obj_dy,x                ; $8A8C
@loc_1C_8A8F:
	rts                         ; $8A8F
ObjectHandlerTable:  ; 41 object types
	.word ObjUpdate_Default, ObjType01_Update, ObjType02_Update, ObjType03_Update, ObjType04_Update, ObjType05_Update, ObjType06_Update, ObjType07_Update
	.word ObjUpdate_Default, ObjUpdate_Default, ObjUpdate_Default, ObjType0B_Update, ObjType0C_Update, ObjType0D_Update, ObjType0E_Update, ObjType0F_Update
	.word ObjType10_Update, ObjUpdate_Default, ObjUpdate_Default, ObjUpdate_Default, ObjUpdate_Default, ObjUpdate_Default, ObjUpdate_Default, ObjUpdate_Default
	.word ObjUpdate_Default, ObjUpdate_Default, ObjUpdate_Default, ObjUpdate_Default, ObjUpdate_Default, ObjUpdate_Default, ObjUpdate_Default, ObjUpdate_Default
	.word ObjType20_Update, ObjType21_Update, ObjType22_Update, ObjType22_Update, ObjType22_Update, ObjType25_Update, ObjType26_Update, ObjType27_Update
	.word ObjType22_Update
	.byte $AE, $9E                                                ; $8AE2 unread

ObjUpdate_Default:  ; object types with no behaviour of their own
	lda #$33                    ; $8AE4
	jsr AnimateObject           ; $8AE6
	ldy obj_phase,x             ; $8AE9
	beq @loc_1C_8B06            ; $8AEC
	dey                         ; $8AEE
	beq @loc_1C_8B16            ; $8AEF
	lda obj_y,x                 ; $8AF1
	sec                         ; $8AF4
	sbc obj_angle,x             ; $8AF5
	bne @loc_1C_8B01            ; $8AF8
	sta obj_dx,x                ; $8AFA
	dec obj_phase,x             ; $8AFD
	rts                         ; $8B00
@loc_1C_8B01:
	lda #$40                    ; $8B01
	jmp AddObjectDY             ; $8B03
@loc_1C_8B06:
	inc obj_phase,x             ; $8B06
	lda obj_x,x                 ; $8B09
	bmi @loc_1C_8B12            ; $8B0C
	dec obj_work,x              ; $8B0E
	rts                         ; $8B11
@loc_1C_8B12:
	inc obj_work,x              ; $8B12
	rts                         ; $8B15
@loc_1C_8B16:
	lda obj_y,x                 ; $8B16
	cmp #$40                    ; $8B19
	beq @loc_1C_8B21            ; $8B1B
	cmp #$A0                    ; $8B1D
	bne @loc_1C_8B38            ; $8B1F
@loc_1C_8B21:
	sta obj_angle,x             ; $8B21
	inc obj_phase,x             ; $8B24
	lda #$FC                    ; $8B27
	sta obj_dy,x                ; $8B29
	lda #$00                    ; $8B2C
	sec                         ; $8B2E
	sbc obj_work,x              ; $8B2F
	sta obj_work,x              ; $8B32
	sta obj_dx,x                ; $8B35
@loc_1C_8B38:
	rts                         ; $8B38

AnimateObject:  ; A = $NM: frames 0..N, M+1 ticks each ($0710 timer, $05F0 frame); Z set on reaching frame N
	pha                         ; $8B39
	lsr a                       ; $8B3A
	lsr a                       ; $8B3B
	lsr a                       ; $8B3C
	lsr a                       ; $8B3D
	sta tmpd0                   ; $8B3E
	pla                         ; $8B40
	and #$0F                    ; $8B41
	sec                         ; $8B43
	sbc obj_anim_timer,x        ; $8B44
	bne @loc_1C_8B63            ; $8B47
	sta obj_anim_timer,x        ; $8B49
	lda tmpd0                   ; $8B4C
	sec                         ; $8B4E
	sbc obj_frame,x             ; $8B4F
	bne @loc_1C_8B5A            ; $8B52
	sta obj_frame,x             ; $8B54
	lda #$01                    ; $8B57
	rts                         ; $8B59
@loc_1C_8B5A:
	inc obj_frame,x             ; $8B5A
	lda obj_frame,x             ; $8B5D
	cmp tmpd0                   ; $8B60
	rts                         ; $8B62
@loc_1C_8B63:
	inc obj_anim_timer,x        ; $8B63
	rts                         ; $8B66

ObjType01_Update:
	lda #$34                    ; $8B67
	jsr AnimateObject           ; $8B69
	lda obj_dx,x                ; $8B6C
	bne @loc_1C_8B8E            ; $8B6F
	lda obj_y,x                 ; $8B71
	cmp #$A0                    ; $8B74
	bcc @loc_1C_8B8E            ; $8B76
	lda #$00                    ; $8B78
	sec                         ; $8B7A
	sbc obj_dy,x                ; $8B7B
	sta obj_dy,x                ; $8B7E
	ldy obj_x,x                 ; $8B81
	bpl @loc_1C_8B8B            ; $8B84
	eor #$FF                    ; $8B86
	clc                         ; $8B88
	adc #$01                    ; $8B89
@loc_1C_8B8B:
	sta obj_dx,x                ; $8B8B
@loc_1C_8B8E:
	rts                         ; $8B8E

ObjType02_Update:
	lda #$34                    ; $8B8F
	jsr AnimateObject           ; $8B91
	lda obj_dx,x                ; $8B94
	bne @loc_1C_8B99            ; $8B97
@loc_1C_8B99:
	rts                         ; $8B99

ObjType03_Update:
	lda obj_dx,x                ; $8B9A
	beq @loc_1C_8BBE            ; $8B9D
	lda #$71                    ; $8B9F
	jsr AnimateObject           ; $8BA1
	inc obj_work,x              ; $8BA4
	lda obj_work,x              ; $8BA7
	and #$1F                    ; $8BAA
	bne @loc_1C_8BB1            ; $8BAC
	jsr EnemyFireAtPlayer       ; $8BAE
@loc_1C_8BB1:
	lda #$20                    ; $8BB1
	ldy obj_dx,x                ; $8BB3
	bmi @loc_1C_8BBB            ; $8BB6
	jmp AddObjectDX             ; $8BB8
@loc_1C_8BBB:
	jmp SubtractObjectDX        ; $8BBB
@loc_1C_8BBE:
	lda obj_x,x                 ; $8BBE
	bmi @loc_1C_8BC7            ; $8BC1
	inc obj_dx,x                ; $8BC3
	rts                         ; $8BC6
@loc_1C_8BC7:
	dec obj_dx,x                ; $8BC7

EnemyFireAtPlayerDone:  ; same as UM6578 (shifted +16)
	rts                         ; $8BCA

EnemyFireAtPlayer:
	lda #$03                    ; $8BCB
	jsr ListFreeShotSlots       ; $8BCD
	bmi EnemyFireAtPlayerDone   ; $8BD0
	lda #$00                    ; $8BD2
	jsr VectorToPlayer          ; $8BD4
	beq EnemyFireAtPlayerDone   ; $8BD7
	lda tmp_ptr25               ; $8BD9
	sta tmp29                   ; $8BDB
	lda tmp_ptr25+1             ; $8BDD
	sta tmp29+1                 ; $8BDF
	lda tmp_ptr27               ; $8BE1
	sta tmp_ptr2b               ; $8BE3
	lda tmp_ptr27+1             ; $8BE5
	sta tmp_ptr2b+1             ; $8BE7
	jsr HalveVector             ; $8BE9
	jsr HalveVector             ; $8BEC
	ldy free_slot_1             ; $8BEF
	jsr SetShotVelocity         ; $8BF2
	jsr SetShotPositionFromObject; $8BF5
	ldy free_slot_2             ; $8BF8
	lda tmp_ptr25               ; $8BFB
	clc                         ; $8BFD
	adc tmp_ptr2b               ; $8BFE
	sta eshot_dx_lo,y           ; $8C00
	lda tmp_ptr25+1             ; $8C03
	adc tmp_ptr2b+1             ; $8C05
	sta eshot_dx,y              ; $8C07
	lda tmp_ptr27               ; $8C0A
	sec                         ; $8C0C
	sbc tmp29                   ; $8C0D
	sta eshot_dy_lo,y           ; $8C0F
	lda tmp_ptr27+1             ; $8C12
	sbc tmp29+1                 ; $8C14
	sta eshot_dy,y              ; $8C16
	jsr SetShotPositionFromObject; $8C19
	ldy free_slot_3             ; $8C1C
	lda tmp_ptr25               ; $8C1F
	sec                         ; $8C21
	sbc tmp_ptr2b               ; $8C22
	sta eshot_dx_lo,y           ; $8C24
	lda tmp_ptr25+1             ; $8C27
	sbc tmp_ptr2b+1             ; $8C29
	sta eshot_dx,y              ; $8C2B
	lda tmp_ptr27               ; $8C2E
	clc                         ; $8C30
	adc tmp29                   ; $8C31
	sta eshot_dy_lo,y           ; $8C33
	lda tmp_ptr27+1             ; $8C36
	adc tmp29+1                 ; $8C38
	sta eshot_dy,y              ; $8C3A
	jsr SetShotPositionFromObject; $8C3D
	rts                         ; $8C40

HalveVector:  ; ($29/$2A, $2B/$2C) /= 2, signed
	lda tmp29+1                 ; $8C41
	cmp #$80                    ; $8C43
	ror tmp29+1                 ; $8C45
	ror tmp29                   ; $8C47
	lda tmp_ptr2b+1             ; $8C49
	cmp #$80                    ; $8C4B
	ror tmp_ptr2b+1             ; $8C4D
	ror tmp_ptr2b               ; $8C4F
	rts                         ; $8C51

VectorToPlayer:  ; player position - object position -> $25-$28
	sta tmpd0                   ; $8C52
	lda player_y                ; $8C54
	sec                         ; $8C57
	sbc obj_y,x                 ; $8C58
	sta tmp_ptr27               ; $8C5B
	lda #$00                    ; $8C5D
	sbc #$00                    ; $8C5F
	sta tmp_ptr27+1             ; $8C61
	lda player_x                ; $8C63
	sec                         ; $8C66
	sbc obj_x,x                 ; $8C67
	sta tmp_ptr25               ; $8C6A
	lda #$00                    ; $8C6C
	sbc #$00                    ; $8C6E
	sta tmp_ptr25+1             ; $8C70
	ora tmp_ptr25               ; $8C72
	ora tmp_ptr27               ; $8C74
	ora tmp_ptr27+1             ; $8C76
	bne @loc_1C_8C7B            ; $8C78
	rts                         ; $8C7A  ; (not seen executing)
@loc_1C_8C7B:
	asl tmp_ptr25               ; $8C7B
	rol tmp_ptr25+1             ; $8C7D
	asl tmp_ptr27               ; $8C7F
	rol tmp_ptr27+1             ; $8C81
	lda tmp_ptr25+1             ; $8C83
	sec                         ; $8C85
	sbc #$01                    ; $8C86
	cmp #$FE                    ; $8C88
	bcc @loc_1C_8C95            ; $8C8A
	lda tmp_ptr27+1             ; $8C8C
	sec                         ; $8C8E
	sbc #$01                    ; $8C8F
	cmp #$FE                    ; $8C91
	bcs @loc_1C_8C7B            ; $8C93
@loc_1C_8C95:
	asl tmp_ptr25               ; $8C95
	rol tmp_ptr25+1             ; $8C97
	asl tmp_ptr27               ; $8C99
	rol tmp_ptr27+1             ; $8C9B
	dec tmpd0                   ; $8C9D
	bpl @loc_1C_8C95            ; $8C9F
	lda #$01                    ; $8CA1
	rts                         ; $8CA3

ObjType20_Update:
	lda #$41                    ; $8CA4
	jsr AnimateObject           ; $8CA6
	bne @loc_1C_8CB0            ; $8CA9
	lsr obj_active,x            ; $8CAB
	jmp StageTimer0_Done        ; $8CAD
@loc_1C_8CB0:
	rts                         ; $8CB0
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8CB1 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8CC1 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8CD1 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8CE1 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8CF1 unread

DeactivateObject:  ; same as UM6578
	lsr obj_active,x            ; $8D00
	rts                         ; $8D02

ObjType21_Update:
	dec obj_anim_timer,x        ; $8D03
	beq DeactivateObject        ; $8D06
	lda obj_angle,x             ; $8D08
	clc                         ; $8D0B
	adc obj_work,x              ; $8D0C
	sta obj_angle,x             ; $8D0F
	ldy #$0C                    ; $8D12
	jsr SetObjectVelocityFromAngle; $8D14
	jsr FindFreeEnemySlotY      ; $8D17
	bmi DeactivateObject        ; $8D1A
	lda obj_active,x            ; $8D1C
	ora #$20                    ; $8D1E
	sta a:obj_active,y          ; $8D20
	lda obj_phase,x             ; $8D23
	sta obj_type,y              ; $8D26
	lda #$00                    ; $8D29
	sta obj_frame,y             ; $8D2B
	sta obj_anim_timer,y        ; $8D2E
	sta obj_hp,y                ; $8D31
	lda obj_x,x                 ; $8D34
	sta obj_x,y                 ; $8D37
	lda obj_y,x                 ; $8D3A
	sta obj_y,y                 ; $8D3D
	rts                         ; $8D40

ObjType25_Update:
	lda obj_y,x                 ; $8D41
	cmp #$D0                    ; $8D44
	bcc ObjType26_Update        ; $8D46
	lda #$00                    ; $8D48  ; (not seen executing)
	sta item_onscreen           ; $8D4A  ; (not seen executing)
	sta obj_active,x            ; $8D4D  ; (not seen executing)
	rts                         ; $8D4F  ; (not seen executing)

ObjType27_Update:
	lda frame_tick              ; $8D50
	and #$3F                    ; $8D52
	bne @loc_1C_8D5B            ; $8D54
	lda #$41                    ; $8D56
	jsr AnimateObject           ; $8D58
@loc_1C_8D5B:
	jmp ObjType26_Update        ; $8D5B
	.byte $40, $40, $30, $30, $30, $30, $40, $40                  ; $8D5E unread

ObjType26_Update:
	lda obj_x,x                 ; $8D66
	cmp obj_work,x              ; $8D69
	lda #$10                    ; $8D6C
	bcs @loc_1C_8D73            ; $8D6E
	jmp AddObjectDX             ; $8D70
@loc_1C_8D73:
	jmp SubtractObjectDX        ; $8D73

ObjType04_Update:
	lda obj_phase,x             ; $8D76
	bne @loc_1C_8D8D            ; $8D79
	inc obj_phase,x             ; $8D7B
	lda obj_x,x                 ; $8D7E
	bmi @loc_1C_8D88            ; $8D81
	lda #$00                    ; $8D83
	jmp @loc_1C_8D88            ; $8D85
@loc_1C_8D88:
	lda #$01                    ; $8D88
	sta obj_frame,x             ; $8D8A
@loc_1C_8D8D:
	lda obj_x,x                 ; $8D8D
	cmp #$80                    ; $8D90
	bcs @loc_1C_8D9E            ; $8D92
	lda #$20                    ; $8D94
	jsr AddObjectDX             ; $8D96
	lda #$00                    ; $8D99
	jmp @loc_1C_8DA5            ; $8D9B
@loc_1C_8D9E:
	lda #$20                    ; $8D9E
	jsr SubtractObjectDX        ; $8DA0
	lda #$01                    ; $8DA3
@loc_1C_8DA5:
	sta obj_frame,x             ; $8DA5
	rts                         ; $8DA8

ObjType05_Update:
	lda obj_y,x                 ; $8DA9
	cmp #$30                    ; $8DAC
	bcc @loc_1C_8DB5            ; $8DAE
	lda #$20                    ; $8DB0
	jsr AddObjectDY             ; $8DB2
@loc_1C_8DB5:
	rts                         ; $8DB5

ObjType06_Update:
	inc obj_work,x              ; $8DB6
	lda obj_work,x              ; $8DB9
	and #$07                    ; $8DBC
	bne @loc_1C_8DEA            ; $8DBE
	lda obj_dx,x                ; $8DC0
	cmp #$80                    ; $8DC3
	ror obj_dx,x                ; $8DC5
	ror obj_dx_lo,x             ; $8DC8
	lda obj_dy,x                ; $8DCB
	cmp #$80                    ; $8DCE
	ror obj_dy,x                ; $8DD0
	ror obj_dy_lo,x             ; $8DD3
	dec obj_angle,x             ; $8DD6
	bne @loc_1C_8DEA            ; $8DD9
	lda #$01                    ; $8DDB
	jsr VectorToPlayer          ; $8DDD
	beq @loc_1C_8DEA            ; $8DE0
	jsr SetObjectVelocityFrom25 ; $8DE2
	lda #$08                    ; $8DE5
	sta obj_angle,x             ; $8DE7
@loc_1C_8DEA:
	lda #$33                    ; $8DEA
	jmp AnimateObject           ; $8DEC

ObjType07_Update:
	dec obj_work,x              ; $8DEF
	bne @loc_1C_8DF6            ; $8DF2
	lsr obj_active,x            ; $8DF4
@loc_1C_8DF6:
	rts                         ; $8DF6

ObjType0B_Update:
	ldy obj_phase,x             ; $8DF7
	beq @loc_1C_8E03            ; $8DFA
	dey                         ; $8DFC
	beq @loc_1C_8E14            ; $8DFD
	jsr ObjType0B_ExitSideways  ; $8DFF
	rts                         ; $8E02
@loc_1C_8E03:
	lda obj_y,x                 ; $8E03
	cmp player_y                ; $8E06
	bcc @loc_1C_8E13            ; $8E09
	lda #$00                    ; $8E0B
	sta obj_dy,x                ; $8E0D
	inc obj_phase,x             ; $8E10
@loc_1C_8E13:
	rts                         ; $8E13
@loc_1C_8E14:
	inc obj_work,x              ; $8E14
	lda obj_work,x              ; $8E17
	cmp #$80                    ; $8E1A
	bcc @loc_1C_8E27            ; $8E1C
	lda #$00                    ; $8E1E
	sta obj_work,x              ; $8E20
	inc obj_phase,x             ; $8E23
	rts                         ; $8E26
@loc_1C_8E27:
	jsr ObjType0B_AimAtPlayer   ; $8E27
	lda frame_tick              ; $8E2A
	and #$0F                    ; $8E2C
	bne @loc_1C_8E54            ; $8E2E
	ldy #$02                    ; $8E30
	lda obj_angle,x             ; $8E32
	jsr ComputeVelocity         ; $8E35
	jsr FindFreeShotSlot        ; $8E38
	bmi @loc_1C_8E54            ; $8E3B
	jsr SetShotPositionFromObject; $8E3D
	lda tmp_ptr25               ; $8E40
	sta eshot_dx_lo,y           ; $8E42
	lda tmp_ptr25+1             ; $8E45
	sta eshot_dx,y              ; $8E47
	lda tmp_ptr27               ; $8E4A
	sta eshot_dy_lo,y           ; $8E4C
	lda tmp_ptr27+1             ; $8E4F
	sta eshot_dy,y              ; $8E51
@loc_1C_8E54:
	rts                         ; $8E54

ObjType0B_ExitSideways:  ; dx = -2 if on the left half, +2 if on the right half
	lda obj_x,x                 ; $8E55
	bmi @loc_1C_8E60            ; $8E58
	lda #$FE                    ; $8E5A
	sta obj_dx,x                ; $8E5C
	rts                         ; $8E5F
@loc_1C_8E60:
	lda #$02                    ; $8E60
	sta obj_dx,x                ; $8E62
	rts                         ; $8E65

ObjType0B_AimAtPlayer:  ; every 8 frames turn $0790 towards the player (step $10), frame = 8-way direction
	lda frame_tick              ; $8E66
	and #$07                    ; $8E68
	bne @loc_1C_8E7D            ; $8E6A
	lda #$10                    ; $8E6C
	jsr TurnObjectTowardsPlayer ; $8E6E
	lda obj_angle,x             ; $8E71
	and #$7F                    ; $8E74
	lsr a                       ; $8E76
	lsr a                       ; $8E77
	lsr a                       ; $8E78
	lsr a                       ; $8E79
	sta obj_frame,x             ; $8E7A
@loc_1C_8E7D:
	rts                         ; $8E7D

ObjType0C_Update:
	lda obj_phase,x             ; $8E7E
	asl a                       ; $8E81
	tay                         ; $8E82
	lda ObjType0C_PhaseTable,y  ; $8E83
	sta tmp_ptr25               ; $8E86
	lda ObjType0C_PhaseTable+1,y; $8E88
	sta tmp_ptr25+1             ; $8E8B
	jmp (tmp_ptr25)             ; $8E8D
ObjType0C_PhaseTable:  ; same as UM6578
	.word ObjType0C_Phase0, ObjType0C_Phase1, ObjType0C_Phase2, ObjType0C_Phase3

ObjType0C_Phase0:
	lda obj_y,x                 ; $8E98
	cmp #$80                    ; $8E9B
	bcc ObjType0C_Return        ; $8E9D
	lda #$00                    ; $8E9F
	sta obj_dy,x                ; $8EA1

ObjType0C_NextPhase:  ; same as UM6578
	inc obj_phase,x             ; $8EA4
	rts                         ; $8EA7

ObjType0C_Phase1:
	inc obj_work,x              ; $8EA8
	bmi ObjType0C_NextPhase     ; $8EAB
	lda obj_work,x              ; $8EAD
	and #$0F                    ; $8EB0
	bne ObjType0C_Return        ; $8EB2
	jmp FireAimedShot           ; $8EB4

ObjType0C_Phase2:
	lda #$34                    ; $8EB7
	jsr AnimateObject           ; $8EB9
	beq ObjType0C_NextPhase     ; $8EBC

ObjType0C_Return:  ; same as UM6578
	rts                         ; $8EBE

ObjType0C_Phase3:
	lda #$FD                    ; $8EBF
	sta obj_dy,x                ; $8EC1
	rts                         ; $8EC4

ObjType0D_Update:
	lda obj_frame,x             ; $8EC5
	cmp #$04                    ; $8EC8
	beq @loc_1C_8ED0            ; $8ECA
	jsr ObjType0D_UpdateSidePart; $8ECC
	rts                         ; $8ECF
@loc_1C_8ED0:
	lda obj_phase,x             ; $8ED0
	asl a                       ; $8ED3
	tay                         ; $8ED4
	lda ObjType0D_PhaseTable,y  ; $8ED5
	sta tmp_ptr27               ; $8ED8
	lda ObjType0D_PhaseTable+1,y; $8EDA
	sta tmp_ptr27+1             ; $8EDD
	jmp (tmp_ptr27)             ; $8EDF
ObjType0D_PhaseTable:  ; same as UM6578
	.word ObjType0D_Phase0, ObjType0D_Phase1, ObjType0D_Phase2, ObjType0D_Phase3

ObjType0D_UpdateSidePart:  ; boss 1 side parts (frame != 4): stick to the body, flap frame +-1 every 16 frames
	jsr ObjType0D_FollowBody    ; $8EEA
	lda frame_tick              ; $8EED
	and #$0F                    ; $8EEF
	beq @loc_1C_8EF4            ; $8EF1
	rts                         ; $8EF3
@loc_1C_8EF4:
	lda obj_work,x              ; $8EF4
	eor #$01                    ; $8EF7
	sta obj_work,x              ; $8EF9
	tay                         ; $8EFC
	lda ObjType0D_SidePartFrameStep,y; $8EFD
	clc                         ; $8F00
	adc obj_frame,x             ; $8F01
	sta obj_frame,x             ; $8F04
	rts                         ; $8F07
ObjType0D_SidePartFrameStep:
	.byte $FF, $01                                                ; $8F08 read

ObjType0D_FollowBody:  ; part position = body (slot $1F) +-$18 x, +$18 y (frames 0-1 left, 2-3 right)
	lda obj_frame,x             ; $8F0A
	cmp #$02                    ; $8F0D
	bcs @loc_1C_8F24            ; $8F0F
	lda boss_x                  ; $8F11
	sec                         ; $8F14
	sbc #$18                    ; $8F15
	sta obj_x,x                 ; $8F17
	lda boss_y                  ; $8F1A
	clc                         ; $8F1D
	adc #$18                    ; $8F1E
	sta obj_y,x                 ; $8F20
	rts                         ; $8F23
@loc_1C_8F24:
	lda boss_x                  ; $8F24
	clc                         ; $8F27
	adc #$18                    ; $8F28
	sta obj_x,x                 ; $8F2A
	lda boss_y                  ; $8F2D
	clc                         ; $8F30
	adc #$18                    ; $8F31
	sta obj_y,x                 ; $8F33
	rts                         ; $8F36

ObjType0D_Phase0:
	jsr SetObjectShotImmune     ; $8F37
	lda obj_y,x                 ; $8F3A
	cmp #$A0                    ; $8F3D
	bcc @loc_1C_8F4D            ; $8F3F
	inc obj_phase,x             ; $8F41
	lda #$00                    ; $8F44
	sta obj_dy_lo,x             ; $8F46
	sta obj_dy,x                ; $8F49
	rts                         ; $8F4C
@loc_1C_8F4D:
	lda #$20                    ; $8F4D
	jsr AddObjectDY             ; $8F4F
	rts                         ; $8F52

ObjType0D_Phase1:
	lda obj_y,x                 ; $8F53
	cmp #$30                    ; $8F56
	bcs ObjType0D_AccelUp       ; $8F58

ObjType0D_StopAndNextPhase:  ; make shootable again, next phase, dy = 0
	jsr ClearObjectShotImmune   ; $8F5A
	inc obj_phase,x             ; $8F5D
	lda #$00                    ; $8F60
	sta obj_dy_lo,x             ; $8F62
	sta obj_dy,x                ; $8F65
	rts                         ; $8F68

ObjType0D_AccelUp:  ; same as UM6578
	lda #$10                    ; $8F69
	jsr SubtractObjectDY        ; $8F6B
	rts                         ; $8F6E

ObjType0D_Phase2:
	inc obj_anim_timer,x        ; $8F6F
	lda obj_anim_timer,x        ; $8F72
	cmp #$F0                    ; $8F75
	bne @loc_1C_8F7C            ; $8F77
	jmp ObjType0D_StopAndNextPhase; $8F79
@loc_1C_8F7C:
	jsr ObjType0D_SweepX        ; $8F7C
	jsr ObjType0D_FireEvery32   ; $8F7F
	rts                         ; $8F82

ObjType0D_FireEvery32:  ; same as UM6578
	lda frame_tick              ; $8F83
	and #$1F                    ; $8F85
	beq @loc_1C_8F8A            ; $8F87
	rts                         ; $8F89
@loc_1C_8F8A:
	jmp FireAimedFiveWaySpread  ; $8F8A

ObjType0D_SweepX:  ; 1 px/frame between x=$20 and $E0, $0770 = direction
	lda obj_work,x              ; $8F8D
	beq @loc_1C_8FA6            ; $8F90
	lda obj_x,x                 ; $8F92
	cmp #$E0                    ; $8F95
	beq @loc_1C_8FA0            ; $8F97
	clc                         ; $8F99
	adc #$01                    ; $8F9A
	sta obj_x,x                 ; $8F9C
	rts                         ; $8F9F
@loc_1C_8FA0:
	lda #$00                    ; $8FA0
	sta obj_work,x              ; $8FA2
	rts                         ; $8FA5
@loc_1C_8FA6:
	lda obj_x,x                 ; $8FA6
	cmp #$20                    ; $8FA9
	beq @loc_1C_8FB4            ; $8FAB
	sec                         ; $8FAD
	sbc #$01                    ; $8FAE
	sta obj_x,x                 ; $8FB0
	rts                         ; $8FB3
@loc_1C_8FB4:
	lda #$01                    ; $8FB4
	sta obj_work,x              ; $8FB6
	rts                         ; $8FB9

ObjType0D_Phase3:
	lda #$00                    ; $8FBA
	sta obj_phase,x             ; $8FBC
	rts                         ; $8FBF

ObjType0E_Update:
	lda obj_phase,x             ; $8FC0
	asl a                       ; $8FC3
	tay                         ; $8FC4
	lda ObjType0E_PhaseTable,y  ; $8FC5
	sta tmp_ptr27               ; $8FC8
	lda ObjType0E_PhaseTable+1,y; $8FCA
	sta tmp_ptr27+1             ; $8FCD
	jmp (tmp_ptr27)             ; $8FCF
ObjType0E_PhaseTable:
	.word ObjType0E_Phase0, ObjType0E_Phase1

ObjType0E_Phase0:
	lda obj_y,x                 ; $8FD6
	cmp #$50                    ; $8FD9
	bcc @loc_1C_8FEF            ; $8FDB
	inc obj_phase,x             ; $8FDD
	lda #$00                    ; $8FE0
	sta obj_dy_lo,x             ; $8FE2
	sta obj_dy,x                ; $8FE5
	lda obj_angle,x             ; $8FE8
	sta obj_anim_timer,x        ; $8FEB
	rts                         ; $8FEE
@loc_1C_8FEF:
	lda #$20                    ; $8FEF
	jsr AddObjectDY             ; $8FF1
	rts                         ; $8FF4

ObjType0E_Phase1:
	jsr ObjType0E_FireSixWayRing; $8FF5
	lda obj_work,x              ; $8FF8
	beq @loc_1C_9003            ; $8FFB
	inc obj_angle,x             ; $8FFD
	jmp @loc_1C_9006            ; $9000
@loc_1C_9003:
	dec obj_angle,x             ; $9003
@loc_1C_9006:
	lda obj_angle,x             ; $9006
	asl a                       ; $9009
	cmp obj_anim_timer,x        ; $900A
	bne @loc_1C_902B            ; $900D
	lda obj_work,x              ; $900F
	eor #$01                    ; $9012
	sta obj_work,x              ; $9014
	beq @loc_1C_9022            ; $9017
	lda #$00                    ; $9019
	sta obj_angle,x             ; $901B
	sta obj_anim_timer,x        ; $901E
	rts                         ; $9021
@loc_1C_9022:
	lda #$00                    ; $9022
	sta obj_angle,x             ; $9024
	sta obj_anim_timer,x        ; $9027
	rts                         ; $902A
@loc_1C_902B:
	ldy #$02                    ; $902B
	jsr SetObjectVelocityFromAngle; $902D
	rts                         ; $9030

ObjType0E_FireSixWayRing:  ; same as UM6578
	lda frame_tick              ; $9031
	and #$3F                    ; $9033
	beq @loc_1C_9038            ; $9035
	rts                         ; $9037
@loc_1C_9038:
	lda #$06                    ; $9038
	jsr ListFreeShotSlots       ; $903A
	bpl @loc_1C_9040            ; $903D
	rts                         ; $903F  ; (not seen executing)
@loc_1C_9040:
	lda #$00                    ; $9040
	jsr ObjType0E_GunPosition   ; $9042
	ldy #$03                    ; $9045
	lda #$00                    ; $9047
	jsr ComputeVelocity         ; $9049
	ldy free_slot_1             ; $904C
	jsr SpawnShotAtPoint        ; $904F
	lda #$01                    ; $9052
	jsr ObjType0E_GunPosition   ; $9054
	ldy #$03                    ; $9057
	lda #$14                    ; $9059
	jsr ComputeVelocity         ; $905B
	ldy free_slot_2             ; $905E
	jsr SpawnShotAtPoint        ; $9061
	lda #$02                    ; $9064
	jsr ObjType0E_GunPosition   ; $9066
	ldy #$03                    ; $9069
	lda #$2B                    ; $906B
	jsr ComputeVelocity         ; $906D
	ldy free_slot_3             ; $9070
	jsr SpawnShotAtPoint        ; $9073
	lda #$03                    ; $9076
	jsr ObjType0E_GunPosition   ; $9078
	ldy #$03                    ; $907B
	lda #$40                    ; $907D
	jsr ComputeVelocity         ; $907F
	ldy free_slot_4             ; $9082
	jsr SpawnShotAtPoint        ; $9085
	lda #$04                    ; $9088
	jsr ObjType0E_GunPosition   ; $908A
	ldy #$03                    ; $908D
	lda #$54                    ; $908F
	jsr ComputeVelocity         ; $9091
	ldy free_slot_5             ; $9094
	jsr SpawnShotAtPoint        ; $9097
	lda #$05                    ; $909A
	jsr ObjType0E_GunPosition   ; $909C
	ldy #$03                    ; $909F
	lda #$68                    ; $90A1
	jsr ComputeVelocity         ; $90A3
	ldy free_slot_6             ; $90A6
	jsr SpawnShotAtPoint        ; $90A9
	rts                         ; $90AC

ObjType0E_GunPosition:  ; same as UM6578
	asl a                       ; $90AD
	tay                         ; $90AE
	lda ObjType0E_GunOffsets,y  ; $90AF
	sta tmpd0                   ; $90B2
	lda obj_x,x                 ; $90B4
	clc                         ; $90B7
	adc tmpd0                   ; $90B8
	sta tmp_ptr12               ; $90BA
	lda ObjType0E_GunOffsetsY,y ; $90BC
	sta tmpd0                   ; $90BF
	lda obj_y,x                 ; $90C1
	clc                         ; $90C4
	adc tmpd0                   ; $90C5
	sta tmp_ptr12+1             ; $90C7
	rts                         ; $90C9
ObjType0E_GunOffsets:  ; same as UM6578
	.byte $00                                                     ; $90CA read
ObjType0E_GunOffsetsY:  ; same as UM6578
	.byte $20, $18, $10, $18, $E8, $00, $E8, $E8, $F0, $EC, $10   ; $90CB read

SpawnShotAtPoint:  ; same as UM6578
	jsr SetShotVelocity         ; $90D6
	lda tmp_ptr12               ; $90D9
	sta eshot_x,y               ; $90DB
	lda tmp_ptr12+1             ; $90DE
	sta eshot_y,y               ; $90E0
	jsr InitShot                ; $90E3
	rts                         ; $90E6

ObjType0F_Update:
	lda obj_phase,x             ; $90E7
	asl a                       ; $90EA
	tay                         ; $90EB
	lda ObjType0F_PhaseTable,y  ; $90EC
	sta tmp_ptr27               ; $90EF
	lda ObjType0F_PhaseTable+1,y; $90F1
	sta tmp_ptr27+1             ; $90F4
	jmp (tmp_ptr27)             ; $90F6
ObjType0F_PhaseTable:  ; same as UM6578
	.word ObjType0F_Phase0, ObjType0F_Phase1, ObjType0F_Phase2, ObjType0F_Phase3

ObjType0F_Phase0:
	jmp ObjType0D_Phase0        ; $9101

ObjType0F_Phase1:
	jmp ObjType0D_Phase1        ; $9104

ObjType0F_Phase2:
	inc obj_work,x              ; $9107
	lda obj_work,x              ; $910A
	cmp #$F0                    ; $910D
	bne @loc_1C_9115            ; $910F
	inc obj_phase,x             ; $9111
	rts                         ; $9114
@loc_1C_9115:
	lda frame_tick              ; $9115
	and #$1F                    ; $9117
	beq FireAimedFiveWaySpread  ; $9119
	rts                         ; $911B

FireAimedFiveWaySpread:  ; same as UM6578
	lda #$05                    ; $911C
	jsr ListFreeShotSlots       ; $911E
	bpl @loc_1C_9124            ; $9121
	rts                         ; $9123  ; (not seen executing)
@loc_1C_9124:
	lda #$08                    ; $9124
	jsr TurnObjectTowardsPlayer ; $9126
	ldy #$02                    ; $9129
	lda obj_angle,x             ; $912B
	jsr ComputeVelocity         ; $912E
	ldy free_slot_1             ; $9131
	jsr SetShotVelocity         ; $9134
	jsr SetShotPositionFromObject; $9137
	ldy #$02                    ; $913A
	lda obj_angle,x             ; $913C
	clc                         ; $913F
	adc #$02                    ; $9140
	jsr ComputeVelocity         ; $9142
	ldy free_slot_2             ; $9145
	jsr SetShotVelocity         ; $9148
	jsr SetShotPositionFromObject; $914B
	ldy #$02                    ; $914E
	lda obj_angle,x             ; $9150
	clc                         ; $9153
	adc #$04                    ; $9154
	jsr ComputeVelocity         ; $9156
	ldy free_slot_3             ; $9159
	jsr SetShotVelocity         ; $915C
	jsr SetShotPositionFromObject; $915F
	ldy #$02                    ; $9162
	lda obj_angle,x             ; $9164
	sec                         ; $9167
	sbc #$02                    ; $9168
	jsr ComputeVelocity         ; $916A
	ldy free_slot_4             ; $916D
	jsr SetShotVelocity         ; $9170
	jsr SetShotPositionFromObject; $9173
	ldy #$02                    ; $9176
	lda obj_angle,x             ; $9178
	sec                         ; $917B
	sbc #$04                    ; $917C
	jsr ComputeVelocity         ; $917E
	ldy free_slot_5             ; $9181
	jsr SetShotVelocity         ; $9184
	jsr SetShotPositionFromObject; $9187
	rts                         ; $918A

ObjType0F_Phase3:
	inc obj_work,x              ; $918B
	lda obj_work,x              ; $918E
	cmp #$F0                    ; $9191
	bne @loc_1C_919B            ; $9193
	lda #$00                    ; $9195
	sta obj_phase,x             ; $9197
	rts                         ; $919A
@loc_1C_919B:
	lda frame_tick              ; $919B
	and #$03                    ; $919D
	beq @loc_1C_91A2            ; $919F
	rts                         ; $91A1
@loc_1C_91A2:
	lda #$03                    ; $91A2
	jsr ListFreeShotSlots       ; $91A4
	bpl @loc_1C_91AA            ; $91A7
	rts                         ; $91A9
@loc_1C_91AA:
	lda #$00                    ; $91AA
	jsr ObjType0F_GunPosition   ; $91AC
	ldy free_slot_1             ; $91AF
	jsr SpawnFallingShotAtPoint ; $91B2
	lda #$01                    ; $91B5
	jsr ObjType0F_GunPosition   ; $91B7
	ldy free_slot_2             ; $91BA
	jsr SpawnFallingShotAtPoint ; $91BD
	lda #$02                    ; $91C0
	jsr ObjType0F_GunPosition   ; $91C2
	ldy free_slot_3             ; $91C5

SpawnFallingShotAtPoint:  ; same as UM6578
	jsr SetShotVelocityDown     ; $91C8
	lda tmp_ptr12               ; $91CB
	sta eshot_x,y               ; $91CD
	lda tmp_ptr12+1             ; $91D0
	sta eshot_y,y               ; $91D2
	jsr InitFallingShot         ; $91D5
	rts                         ; $91D8

SetShotVelocityDown:  ; dx = 0, dy = $0200
	lda #$00                    ; $91D9
	sta eshot_dx_lo,y           ; $91DB
	sta eshot_dx,y              ; $91DE
	sta eshot_dy_lo,y           ; $91E1
	lda #$02                    ; $91E4
	sta eshot_dy,y              ; $91E6
	rts                         ; $91E9

ObjType0F_GunPosition:  ; same as UM6578
	asl a                       ; $91EA
	tay                         ; $91EB
	lda ObjType0F_GunOffsetX,y  ; $91EC
	sta tmpd0                   ; $91EF
	lda obj_x,x                 ; $91F1
	clc                         ; $91F4
	adc tmpd0                   ; $91F5
	sta tmp_ptr12               ; $91F7
	lda ObjType0F_GunOffsetY,y  ; $91F9
	sta tmpd0                   ; $91FC
	lda obj_y,x                 ; $91FE
	clc                         ; $9201
	adc tmpd0                   ; $9202
	sta tmp_ptr12+1             ; $9204
	rts                         ; $9206
ObjType0F_GunOffsetX:
	.byte $E8                                                     ; $9207 read
ObjType0F_GunOffsetY:
	.byte $10, $00, $00, $18, $10                                 ; $9208 read

InitFallingShot:  ; same as UM6578
	lda #$83                    ; $920D
	sta eshot_active,y          ; $920F
	lda #$03                    ; $9212
	sta eshot_type,y            ; $9214
	lda #$04                    ; $9217
	sta eshot_dy,y              ; $9219
	lda #$00                    ; $921C
	sta eshot_frame,y           ; $921E
	sta eshot_x_frac,y          ; $9221
	sta eshot_y_frac,y          ; $9224
	sta eshot_timer,y           ; $9227
	rts                         ; $922A

ObjType10_Update:
	lda obj_phase,x             ; $922B
	asl a                       ; $922E
	tay                         ; $922F
	lda ObjType10_PhaseTable,y  ; $9230
	sta tmp_ptr27               ; $9233
	lda ObjType10_PhaseTable+1,y; $9235
	sta tmp_ptr27+1             ; $9238
	jmp (tmp_ptr27)             ; $923A
ObjType10_PhaseTable:  ; same as UM6578
	.word ObjType10_Phase0, ObjType10_Phase1, ObjType10_Phase2, ObjType10_Phase3, ObjType10_Phase4

ObjType10_Phase0:
	lda obj_y,x                 ; $9247
	cmp #$80                    ; $924A
	bcc @loc_1C_9259            ; $924C
	inc obj_phase,x             ; $924E
	ldy #$01                    ; $9251
	lda #$50                    ; $9253
	jsr SetObjectVelocity       ; $9255
	rts                         ; $9258
@loc_1C_9259:
	lda #$20                    ; $9259
	jsr AddObjectDY             ; $925B
	jsr FireEightWayRing        ; $925E
	rts                         ; $9261

ObjType10_Phase1:
	lda obj_y,x                 ; $9262
	cmp #$30                    ; $9265
	bcs ObjType10_RiseFiring    ; $9267
	inc obj_phase,x             ; $9269

StopObject:  ; obj_dx/obj_dy (both bytes) = 0
	lda #$00                    ; $926C
	sta obj_dx_lo,x             ; $926E
	sta obj_dx,x                ; $9271
	sta obj_dy_lo,x             ; $9274
	sta obj_dy,x                ; $9277
	rts                         ; $927A

ObjType10_RiseFiring:  ; same as UM6578
	jsr FireEightWayRing        ; $927B
	rts                         ; $927E

ObjType10_Phase2:
	lda obj_x,x                 ; $927F
	cmp #$C0                    ; $9282
	bcc @loc_1C_9291            ; $9284
	inc obj_phase,x             ; $9286
	ldy #$01                    ; $9289
	lda #$70                    ; $928B
	jsr SetObjectVelocity       ; $928D
	rts                         ; $9290
@loc_1C_9291:
	lda #$20                    ; $9291
	jsr AddObjectDX             ; $9293
	jsr FireEightWayRing        ; $9296
	rts                         ; $9299

ObjType10_Phase3:
	lda obj_y,x                 ; $929A
	cmp #$80                    ; $929D
	bcc @loc_1C_92A8            ; $929F
	inc obj_phase,x             ; $92A1
	jsr StopObject              ; $92A4
	rts                         ; $92A7
@loc_1C_92A8:
	jsr FireEightWayRing        ; $92A8
	rts                         ; $92AB

ObjType10_Phase4:
	jsr SetObjectShotImmune     ; $92AC
	lda obj_y,x                 ; $92AF
	cmp #$30                    ; $92B2
	bcs @loc_1C_92C5            ; $92B4
	jsr ClearObjectShotImmune   ; $92B6
	lda #$00                    ; $92B9
	sta obj_phase,x             ; $92BB
	sta obj_dy_lo,x             ; $92BE
	sta obj_dy,x                ; $92C1
	rts                         ; $92C4
@loc_1C_92C5:
	lda #$08                    ; $92C5
	jsr SubtractObjectDY        ; $92C7
	jsr FindFreeShotSlot        ; $92CA
	bpl @loc_1C_92D0            ; $92CD
	rts                         ; $92CF  ; (not seen executing)
@loc_1C_92D0:
	lda #$00                    ; $92D0
	lda obj_x,x                 ; $92D2
	sta tmp_ptr12               ; $92D5
	lda obj_y,x                 ; $92D7
	clc                         ; $92DA
	adc #$20                    ; $92DB
	sta tmp_ptr12+1             ; $92DD
	jsr SpawnFallingShotAtPoint ; $92DF
	rts                         ; $92E2

FireEightWayRing:  ; same as UM6578
	lda frame_tick              ; $92E3
	and #$3F                    ; $92E5
	beq @loc_1C_92EA            ; $92E7
	rts                         ; $92E9
@loc_1C_92EA:
	lda #$08                    ; $92EA
	jsr ListFreeShotSlots       ; $92EC
	bpl @loc_1C_92F2            ; $92EF
	rts                         ; $92F1  ; (not seen executing)
@loc_1C_92F2:
	ldy #$02                    ; $92F2
	lda #$00                    ; $92F4
	jsr ComputeVelocity         ; $92F6
	ldy free_slot_1             ; $92F9
	jsr SetShotVelocity         ; $92FC
	jsr SetShotPositionFromObject; $92FF
	ldy #$02                    ; $9302
	lda #$10                    ; $9304
	jsr ComputeVelocity         ; $9306
	ldy free_slot_2             ; $9309
	jsr SetShotVelocity         ; $930C
	jsr SetShotPositionFromObject; $930F
	ldy #$02                    ; $9312
	lda #$20                    ; $9314
	jsr ComputeVelocity         ; $9316
	ldy free_slot_3             ; $9319
	jsr SetShotVelocity         ; $931C
	jsr SetShotPositionFromObject; $931F
	ldy #$02                    ; $9322
	lda #$30                    ; $9324
	jsr ComputeVelocity         ; $9326
	ldy free_slot_4             ; $9329
	jsr SetShotVelocity         ; $932C
	jsr SetShotPositionFromObject; $932F
	ldy #$02                    ; $9332
	lda #$40                    ; $9334
	jsr ComputeVelocity         ; $9336
	ldy free_slot_5             ; $9339
	jsr SetShotVelocity         ; $933C
	jsr SetShotPositionFromObject; $933F
	ldy #$02                    ; $9342
	lda #$50                    ; $9344
	jsr ComputeVelocity         ; $9346
	ldy free_slot_6             ; $9349
	jsr SetShotVelocity         ; $934C
	jsr SetShotPositionFromObject; $934F
	ldy #$02                    ; $9352
	lda #$60                    ; $9354
	jsr ComputeVelocity         ; $9356
	ldy free_slot_7             ; $9359
	jsr SetShotVelocity         ; $935C
	jsr SetShotPositionFromObject; $935F
	ldy #$02                    ; $9362
	lda #$70                    ; $9364
	jsr ComputeVelocity         ; $9366
	ldy free_slot_7             ; $9369
	jsr SetShotVelocity         ; $936C
	jsr SetShotPositionFromObject; $936F
	rts                         ; $9372

TurnObjectTowardsPlayer:  ; A = step: $0790 += -step/0/+step; carry set when no turn
	sta tmp34                   ; $9373
	lda obj_x,x                 ; $9375
	sta spawn_block_ptr         ; $9378
	lda obj_y,x                 ; $937A
	sta spawn_block_ptr+1       ; $937D
	lda obj_angle,x             ; $937F
	sta tmp2f                   ; $9382
	jsr ChooseTurnTowardsPlayer ; $9384
	beq @loc_1C_9392            ; $9387
	clc                         ; $9389
	adc obj_angle,x             ; $938A
	sta obj_angle,x             ; $938D
	clc                         ; $9390
	rts                         ; $9391
@loc_1C_9392:
	sec                         ; $9392
	rts                         ; $9393

ChooseTurnTowardsPlayer:  ; ($2D,$2E) angle $2F step $34 -> A = -step / 0 / +step, whichever gets closer to the player
	txa                         ; $9394
	pha                         ; $9395
	lda tmp2f                   ; $9396
	jsr DistSqToPlayerAtAngle   ; $9398
	lda tmp29                   ; $939B
	sta tmp_ptr2b               ; $939D
	lda tmp29+1                 ; $939F
	sta tmp_ptr2b+1             ; $93A1
	lda tmp2f                   ; $93A3
	sec                         ; $93A5
	sbc tmp34                   ; $93A6
	jsr DistSqToPlayerAtAngle   ; $93A8
	lda tmp29+1                 ; $93AB
	cmp tmp_ptr2b+1             ; $93AD
	bne @loc_1C_93B5            ; $93AF
	lda tmp29                   ; $93B1
	cmp tmp_ptr2b               ; $93B3
@loc_1C_93B5:
	beq @loc_1C_93BC            ; $93B5
	bcs @loc_1C_93BC            ; $93B7
	jmp @loc_1C_93DD            ; $93B9
@loc_1C_93BC:
	lda tmp2f                   ; $93BC
	clc                         ; $93BE
	adc tmp34                   ; $93BF
	jsr DistSqToPlayerAtAngle   ; $93C1
	lda tmp29+1                 ; $93C4
	cmp tmp_ptr2b+1             ; $93C6
	bne @loc_1C_93CE            ; $93C8
	lda tmp29                   ; $93CA
	cmp tmp_ptr2b               ; $93CC
@loc_1C_93CE:
	beq @loc_1C_93D2            ; $93CE
	bcc @loc_1C_93D7            ; $93D0
@loc_1C_93D2:
	pla                         ; $93D2
	tax                         ; $93D3
	lda #$00                    ; $93D4
	rts                         ; $93D6
@loc_1C_93D7:
	pla                         ; $93D7
	tax                         ; $93D8
	lda tmp34                   ; $93D9
	clc                         ; $93DB
	rts                         ; $93DC
@loc_1C_93DD:
	pla                         ; $93DD
	tax                         ; $93DE
	lda #$00                    ; $93DF
	sec                         ; $93E1
	sbc tmp34                   ; $93E2
	sec                         ; $93E4
	rts                         ; $93E5

DistSqToPlayerAtAngle:  ; same as UM6578
	jsr AngleToVelocity         ; $93E6
	lda spawn_block_ptr         ; $93E9
	clc                         ; $93EB
	adc tmp_ptr25+1             ; $93EC
	sec                         ; $93EE
	sbc player_x                ; $93EF
	bcs @loc_1C_93F9            ; $93F2
	eor #$FF                    ; $93F4
	clc                         ; $93F6
	adc #$01                    ; $93F7
@loc_1C_93F9:
	jsr SquareHalf              ; $93F9
	lda tmp_ptr25               ; $93FC
	sta tmp29                   ; $93FE
	lda tmp_ptr25+1             ; $9400
	sta tmp29+1                 ; $9402
	lda spawn_block_ptr+1       ; $9404
	clc                         ; $9406
	adc tmp_ptr27+1             ; $9407
	sec                         ; $9409
	sbc player_y                ; $940A
	bcs @loc_1C_9414            ; $940D
	eor #$FF                    ; $940F
	clc                         ; $9411
	adc #$01                    ; $9412
@loc_1C_9414:
	jsr SquareHalf              ; $9414
	clc                         ; $9417
	lda tmp29                   ; $9418
	adc tmp_ptr25               ; $941A
	sta tmp29                   ; $941C
	lda tmp29+1                 ; $941E
	adc tmp_ptr25+1             ; $9420
	sta tmp29+1                 ; $9422
	rts                         ; $9424
	.byte $85, $34, $DD, $00, $7D, $85, $2D, $DD, $80, $7C, $85, $2E, $DD, $60, $7D, $85; $9425 unread
	.byte $2F, $40, $94, $93, $F0, $09, $18, $7D, $60, $7D, $9D, $60, $7D, $18, $60, $58; $9435 unread
	.byte $60                                                     ; $9445 unread

SquareHalf:  ; $25/$26 = A*A/2
	sty tmpd1                   ; $9446
	sta tmpd0                   ; $9448
	sta tmp_ptr25+1             ; $944A
	lda #$00                    ; $944C
	ldy #$07                    ; $944E
@loc_1C_9450:
	asl a                       ; $9450
	rol tmp_ptr25+1             ; $9451
	bcc @loc_1C_945C            ; $9453
	clc                         ; $9455
	adc tmpd0                   ; $9456
	bcc @loc_1C_945C            ; $9458
	inc tmp_ptr25+1             ; $945A
@loc_1C_945C:
	dey                         ; $945C
	bpl @loc_1C_9450            ; $945D
	lsr tmp_ptr25+1             ; $945F
	ror a                       ; $9461
	sta tmp_ptr25               ; $9462
	ldy tmpd1                   ; $9464
	rts                         ; $9466
	.byte $DD, $10, $07, $18, $69, $08, $49, $7F, $2A, $2A, $2A, $2A, $9D, $70, $05, $60; $9467 unread
	.byte $DD, $10, $07, $18, $69, $04, $49, $7F, $2A, $2A, $2A, $9D, $70, $05, $60, $DD; $9477 unread
	.byte $10, $07, $18, $69, $04, $49, $7F, $2A, $2A, $2A, $09, $10, $9D, $70, $05, $60; $9487 unread
	.byte $DD, $10, $07, $18, $69, $02, $49, $3F, $2A, $2A, $9D, $70, $05, $60; $9497 unread
PlayerSpriteSets:
	.word PlayerSpriteSet0, PlayerSpriteSet1
PlayerSpriteSet0:
	.word PlayerSpriteSet2, PlayerSpriteSet3, PlayerSpriteSet3, PlayerSpriteSet3, PlayerSpriteSet3, PlayerSpriteSet7, PlayerSpriteSet8, PlayerSpriteSet8
	.word PlayerSpriteSet8, PlayerSpriteSet8, PlayerSpriteSet12
PlayerShotFrameLists:  ; same as UM6578
	.byte $03                                                     ; $94BF read
PlayerShotFrameListsB:  ; continuation of the shot frame-list table
	.byte $95, $E1, $94, $F9, $94, $D7, $94, $EB, $94, $ED, $94   ; $94C0 read
	.byte $11, $CA                                                ; $94CB unread
	.byte $CF, $94, $81, $9C, $78, $9C, $66, $9C, $6F, $9C        ; $94CD read
PlayerSpriteSet1:
	.byte $61, $9C, $66, $9C, $6F, $9C, $78, $9C                  ; $94D7 read
	.byte $81, $9C                                                ; $94DF unread
	.byte $E1, $9C, $E6, $9C, $D8, $9C, $EF, $9C, $D3, $9C, $F4, $9C, $02, $9D; $94E1 read
	.byte $22, $9D                                                ; $94EF unread
	.byte $F9, $9C, $07, $9D                                      ; $94F1 read
	.byte $10, $9D, $19, $9D, $27, $9D, $27, $9D, $35, $9D, $2C   ; $94F5 unread
	.byte $9D, $27, $9D                                           ; $9500 read
	.byte $43, $9D                                                ; $9503 unread
	.byte $4C, $9D, $55, $9D, $4C, $9D                            ; $9505 read
ObjectSpriteSets:
	.word ObjType00_Frames, ObjType00_Frames, ObjType00_Frames
	.byte $8B, $95, $9B, $95, $9F, $95, $A3, $95, $BB, $95        ; $9511 read
	.byte $A3, $95, $A3, $95, $A3, $95                            ; $951B unread
	.byte $C7, $95, $D7, $95, $AB, $95, $B5, $95, $B7, $95, $B9, $95; $9521 read
	.byte $A3, $95, $A3, $95, $A3, $95, $A3, $95, $A3, $95, $A3, $95, $A3, $95, $A3, $95; $952D unread
	.byte $A3, $95, $A3, $95, $A3, $95, $A3, $95, $A3, $95, $A3, $95, $A3, $95; $953D unread
	.byte $D7, $94, $ED, $95                                      ; $954B read
	.byte $ED, $95, $ED, $95, $ED, $95                            ; $954F unread
	.byte $DF, $95, $E1, $95, $E3, $95                            ; $9555 read
	.byte $1A, $96, $23, $96, $2C, $96, $35, $96, $3E, $96, $47, $96, $50, $96, $59, $96; $955B unread
	.byte $62, $96, $6B, $96, $74, $96, $7D, $96, $86, $96, $8F, $96, $98, $96, $A1, $96; $956B unread
	.byte $AA, $96, $B3, $96, $BC, $96, $C5, $96                  ; $957B unread
ObjType00_Frames:
	.byte $CE, $96, $D7, $96, $E0, $96, $E9, $96, $F2, $96, $FB, $96, $04, $97, $0D, $97; $9583 read
	.byte $16, $97, $1F, $97, $28, $97, $31, $97, $82, $97, $8B, $97, $94, $97; $9593 read
	.byte $A5, $97                                                ; $95A1 unread
	.byte $B6, $97, $BF, $97, $C8, $97, $D1, $97, $6E, $99, $77, $99, $80, $99, $89, $99; $95A3 read
	.byte $FD, $98, $92, $99, $13, $9A, $8C, $9A, $05, $9B, $1E, $9B, $37, $9B, $50, $9B; $95B3 read
	.byte $69, $9B, $86, $9B, $DA, $97, $F3, $97, $0C, $98, $25, $98, $3E, $98, $57, $98; $95C3 read
	.byte $70, $98, $89, $98, $A2, $98, $AF, $98, $BC, $98, $C9, $98, $0E, $9C, $05, $9C; $95D3 read
	.byte $C4, $9B, $D1, $9B, $DE, $9B, $EB, $9B, $F8, $9B, $EF, $95, $80; $95E3 read
EnemyShotSpriteSets:
	.word EnemyShotType0_Frames
	.byte $02, $96, $0C, $96                                      ; $95F2 unread
	.byte $0E, $96                                                ; $95F6 read
	.byte $10, $96, $12, $96, $14, $96, $16, $96                  ; $95F8 unread
	.byte $18, $96, $3E, $9D                                      ; $9600 read
EnemyShotType0_Frames:
	.byte $5E, $9D, $63, $9D, $68, $9D, $6D, $9D                  ; $9604 read
	.byte $72, $9D                                                ; $960C unread
	.byte $77, $9D                                                ; $960E read
	.byte $7C, $9D, $85, $9D, $8E, $9D, $93, $9D                  ; $9610 unread
	.byte $A3, $9B                                                ; $9618 read
	.byte $F8, $03, $00, $F8, $F8, $05, $00, $00, $80, $F8, $07, $00, $F8, $F8, $09, $00; $961A unread
	.byte $00, $80, $F8, $0B, $00, $F8, $F8, $0D, $00, $00, $80, $F8, $0F, $00, $F8, $F8; $962A unread
	.byte $11, $00, $00, $80, $F8, $13, $00, $F8, $F8, $15, $00, $00, $80, $F8, $17, $00; $963A unread
	.byte $F8, $F8, $19, $00, $00, $80, $F8, $1B, $00, $F8, $F8, $1D, $00, $00, $80, $F8; $964A unread
	.byte $1F, $00, $F8, $F8, $21, $00, $00, $80, $F8, $23, $00, $F8, $F8, $25, $00, $00; $965A unread
	.byte $80, $F8, $21, $40, $F8, $F8, $1F, $40, $00, $80, $F8, $1D, $40, $F8, $F8, $1B; $966A unread
	.byte $40, $00, $80, $F8, $19, $40, $F8, $F8, $17, $40, $00, $80, $F8, $15, $40, $F8; $967A unread
	.byte $F8, $13, $40, $00, $80, $F8, $11, $40, $F8, $F8, $0F, $40, $00, $80, $F8, $0D; $968A unread
	.byte $40, $F8, $F8, $0B, $40, $00, $80, $F8, $09, $40, $F8, $F8, $07, $40, $00, $80; $969A unread
	.byte $F8, $27, $00, $F8, $F8, $29, $00, $00, $80, $F8, $2B, $00, $F8, $F8, $2D, $00; $96AA unread
	.byte $00, $80, $F8, $2F, $00, $F8, $F8, $31, $00, $00, $80, $F8, $2D, $40, $F8, $F8; $96BA unread
	.byte $2B, $40, $00, $80                                      ; $96CA unread
	.byte $F8, $33, $00, $F8, $F8, $35, $00, $00, $80, $F8, $37, $00, $F8, $F8, $39, $00; $96CE read
	.byte $00, $80, $F8, $3B, $00, $F8, $F8, $3D, $00, $00, $80, $F8, $39, $40, $F8, $F8; $96DE read
	.byte $37, $40, $00, $80, $F8, $3F, $00, $F8, $F8, $01, $04, $00, $80, $F8, $03, $04; $96EE read
	.byte $F8, $F8, $05, $04, $00, $80, $F8, $07, $04, $F8, $F8, $09, $04, $00, $80, $F8; $96FE read
	.byte $0B, $04, $F8, $F8, $0D, $04, $00, $80, $F8, $0F, $04, $F8, $F8, $11, $04, $00; $970E read
	.byte $80, $F8, $13, $04, $F8, $F8, $15, $04, $00, $80, $F8, $17, $04, $F8, $F8, $19; $971E read
	.byte $04, $00, $80, $F8, $1B, $04, $F8, $F8, $1D, $04, $00, $80; $972E read
	.byte $F8, $3F, $00, $F8, $F8, $01, $04, $00, $80, $F8, $03, $04, $F8, $F8, $05, $04; $973A unread
	.byte $00, $80, $F8, $07, $04, $F8, $F8, $09, $04, $00, $80, $F8, $0B, $04, $F8, $F8; $974A unread
	.byte $0D, $04, $00, $80, $F8, $0F, $04, $F8, $F8, $11, $04, $00, $80, $F8, $13, $04; $975A unread
	.byte $F8, $F8, $15, $04, $00, $80, $F8, $17, $04, $F8, $F8, $19, $04, $00, $80, $F8; $976A unread
	.byte $1B, $04, $F8, $F8, $1D, $04, $00, $80                  ; $977A unread
	.byte $F8, $1F, $04, $F8, $F8, $21, $04, $00, $80, $F8, $21, $44, $F8, $F8, $1F, $44; $9782 read
	.byte $00, $80, $F0, $23, $04, $F8, $F0, $25, $04, $00, $00, $27, $04, $F8, $00, $27; $9792 read
	.byte $44, $00, $80                                           ; $97A2 read
	.byte $F0, $23, $04, $F8, $F0, $25, $04, $00, $00, $27, $04, $F8, $00, $27, $44, $00; $97A5 unread
	.byte $80                                                     ; $97B5 unread
	.byte $F8, $29, $04, $F8, $F8, $2B, $04, $00, $80, $F8, $2D, $04, $F8, $F8, $2F, $04; $97B6 read
	.byte $00, $80, $F8, $31, $04, $F8, $F8, $33, $04, $00, $80, $F8, $35, $04, $F8, $F8; $97C6 read
	.byte $37, $04, $00, $80, $F0, $39, $04, $F4, $F0, $3B, $04, $FC, $F0, $39, $44, $04; $97D6 read
	.byte $00, $3D, $04, $F4, $00, $3F, $04, $FC, $00, $3D, $44, $04, $80, $F0, $01, $08; $97E6 read
	.byte $F4, $F0, $03, $08, $FC, $F0, $05, $08, $04, $00, $07, $08, $F4, $00, $09, $08; $97F6 read
	.byte $FC, $00, $0B, $08, $04, $80, $F0, $0D, $08, $F4, $F0, $0F, $08, $FC, $F0, $11; $9806 read
	.byte $08, $04, $00, $13, $08, $F4, $00, $15, $08, $FC, $00, $17, $08, $04, $80, $F0; $9816 read
	.byte $19, $08, $F4, $F0, $1B, $08, $FC, $F0, $1D, $08, $04, $00, $1F, $08, $F4, $00; $9826 read
	.byte $21, $08, $FC, $00, $23, $08, $04, $80, $F0, $25, $08, $F4, $F0, $27, $08, $FC; $9836 read
	.byte $F0, $25, $48, $04, $00, $29, $08, $F4, $00, $2B, $08, $FC, $00, $29, $48, $04; $9846 read
	.byte $80, $F0, $2D, $08, $F4, $F0, $2F, $08, $FC, $F0, $31, $08, $04, $00, $33, $08; $9856 read
	.byte $F4, $00, $35, $08, $FC, $00, $37, $08, $04, $80, $F0, $11, $48, $F4, $F0, $0F; $9866 read
	.byte $48, $FC, $F0, $0D, $48, $04, $00, $17, $48, $F4, $00, $15, $48, $FC, $00, $13; $9876 read
	.byte $48, $04, $80, $F0, $05, $48, $F4, $F0, $03, $48, $FC, $F0, $01, $48, $04, $00; $9886 read
	.byte $0B, $48, $F4, $00, $09, $48, $FC, $00, $07, $48, $04, $80, $F8, $39, $08, $F4; $9896 read
	.byte $F8, $3B, $08, $FC, $F8, $3D, $08, $04, $80, $F8, $3F, $08, $F4, $F8, $3B, $08; $98A6 read
	.byte $FC, $F8, $01, $0C, $04, $80, $F8, $03, $0C, $F4, $F8, $3B, $08, $FC, $F8, $03; $98B6 read
	.byte $4C, $04, $80, $F8, $05, $0C, $F4, $F8, $3B, $08, $FC, $F8, $05, $4C, $04, $80; $98C6 read
	.byte $F8, $07, $0C, $F4, $F8, $3B, $08, $FC, $F8, $07, $4C, $04, $80, $F8, $09, $0C; $98D6 unread
	.byte $F4, $F8, $3B, $08, $FC, $F8, $09, $4C, $04, $80, $F8, $0B, $0C, $F4, $F8, $3B; $98E6 unread
	.byte $08, $FC, $F8, $0D, $0C, $04, $80                       ; $98F6 unread
	.byte $E0, $0F, $0C, $E0, $E0, $11, $0C, $E8, $E0, $13, $0C, $F0, $E0, $15, $0C, $F8; $98FD read
	.byte $E0, $15, $4C, $00, $E0, $13, $4C, $08, $E0, $11, $4C, $10, $E0, $0F, $4C, $18; $990D read
	.byte $F0, $17, $0C, $E0, $F0, $19, $0C, $E8, $F0, $1B, $0C, $F0, $F0, $1D, $0C, $F8; $991D read
	.byte $F0, $1D, $4C, $00, $F0, $1B, $4C, $08, $F0, $19, $4C, $10, $F0, $17, $4C, $18; $992D read
	.byte $00, $1F, $0C, $E0, $00, $21, $0C, $E8, $00, $23, $0C, $F0, $00, $25, $0C, $F8; $993D read
	.byte $00, $25, $4C, $00, $00, $23, $4C, $08, $00, $21, $4C, $10, $00, $1F, $4C, $18; $994D read
	.byte $10, $27, $0C, $F0, $10, $29, $0C, $F8, $10, $29, $4C, $00, $10, $27, $4C, $08; $995D read
	.byte $80, $F8, $2B, $0C, $F8, $F8, $2D, $0C, $00, $80, $F8, $2F, $0C, $F8, $F8, $31; $996D read
	.byte $0C, $00, $80, $F8, $31, $4C, $F8, $F8, $2F, $4C, $00, $80, $F8, $2D, $4C, $F8; $997D read
	.byte $F8, $2B, $4C, $00, $80, $E0, $33, $0C, $E0, $E0, $35, $0C, $E8, $E0, $37, $0C; $998D read
	.byte $F0, $E0, $39, $0C, $F8, $E0, $39, $4C, $00, $E0, $37, $4C, $08, $E0, $35, $4C; $999D read
	.byte $10, $E0, $33, $4C, $18, $F0, $3B, $0C, $E0, $F0, $3D, $0C, $E8, $F0, $3F, $0D; $99AD read
	.byte $F0, $F0, $41, $01, $F8, $F0, $41, $41, $00, $F0, $3F, $4D, $09, $F0, $3D, $4C; $99BD read
	.byte $10, $F0, $3B, $4C, $18, $00, $43, $00, $E0, $00, $45, $00, $E8, $00, $47, $00; $99CD read
	.byte $F0, $00, $49, $00, $F8, $00, $49, $40, $00, $00, $47, $40, $08, $00, $45, $40; $99DD read
	.byte $10, $00, $43, $40, $18, $10, $4B, $00, $E0, $10, $4D, $00, $E8, $10, $4F, $00; $99ED read
	.byte $F0, $10, $51, $00, $F8, $10, $51, $40, $00, $10, $4F, $40, $08, $10, $4D, $40; $99FD read
	.byte $10, $10, $4B, $40, $18, $80, $E0, $53, $00, $E0, $E0, $55, $00, $E8, $E0, $57; $9A0D read
	.byte $00, $F0, $E0, $59, $00, $F8, $E0, $59, $40, $00, $E0, $57, $40, $08, $E0, $55; $9A1D read
	.byte $40, $10, $E0, $53, $40, $18, $F0, $5B, $00, $E0, $F0, $5D, $00, $E8, $F0, $5F; $9A2D read
	.byte $00, $F0, $F0, $61, $00, $F8, $F0, $61, $40, $00, $F0, $5F, $40, $08, $F0, $5D; $9A3D read
	.byte $40, $10, $F0, $5B, $40, $18, $00, $63, $00, $E0, $00, $65, $00, $E8, $00, $67; $9A4D read
	.byte $01, $F0, $00, $69, $01, $F8, $00, $69, $41, $00, $00, $67, $41, $08, $00, $65; $9A5D read
	.byte $40, $10, $00, $63, $40, $18, $10, $6B, $00, $E0, $10, $6D, $00, $E8, $10, $6F; $9A6D read
	.byte $00, $F0, $10, $6F, $40, $08, $10, $6D, $40, $10, $10, $6B, $40, $18, $80, $E0; $9A7D read
	.byte $71, $00, $E0, $E0, $73, $00, $E8, $E0, $75, $01, $F0, $E0, $77, $01, $F8, $E0; $9A8D read
	.byte $77, $41, $00, $E0, $75, $41, $08, $E0, $73, $40, $10, $E0, $71, $40, $18, $F0; $9A9D read
	.byte $79, $00, $E0, $F0, $7B, $00, $E8, $F0, $7D, $01, $F0, $F0, $7F, $01, $F8, $F0; $9AAD read
	.byte $7F, $41, $00, $F0, $7D, $41, $08, $F0, $7B, $40, $10, $F0, $79, $40, $18, $00; $9ABD read
	.byte $41, $04, $E0, $00, $43, $04, $E8, $00, $45, $05, $F0, $00, $47, $05, $F8, $00; $9ACD read
	.byte $49, $05, $00, $00, $45, $45, $08, $00, $43, $44, $10, $00, $41, $44, $18, $10; $9ADD read
	.byte $4B, $04, $E0, $10, $4D, $04, $E8, $10, $4F, $04, $F8, $10, $51, $04, $00, $10; $9AED read
	.byte $4D, $44, $10, $10, $4B, $44, $18, $80, $F8, $45, $08, $E4, $F8, $47, $08, $EC; $9AFD read
	.byte $F8, $67, $04, $F4, $F8, $73, $04, $FC, $F8, $6F, $04, $04, $F8, $55, $04, $14; $9B0D read
	.byte $80, $F8, $45, $08, $E4, $F8, $47, $08, $EC, $F8, $67, $04, $F4, $F8, $73, $04; $9B1D read
	.byte $FC, $F8, $6F, $04, $04, $F8, $57, $04, $14, $80, $F8, $45, $08, $E4, $F8, $47; $9B2D read
	.byte $08, $EC, $F8, $67, $04, $F4, $F8, $73, $04, $FC, $F8, $6F, $04, $04, $F8, $59; $9B3D read
	.byte $04, $14, $80, $F8, $45, $08, $E4, $F8, $47, $08, $EC, $F8, $67, $04, $F4, $F8; $9B4D read
	.byte $73, $04, $FC, $F8, $6F, $04, $04, $F8, $5B, $04, $14, $80, $F8, $55, $04, $E0; $9B5D read
	.byte $F8, $41, $08, $E8, $F8, $43, $08, $F8, $F8, $6F, $04, $00, $F8, $67, $04, $08; $9B6D read
	.byte $F8, $6D, $04, $10, $F8, $4F, $08, $18, $80, $F8, $57, $04, $E0, $F8, $41, $08; $9B7D read
	.byte $E8, $F8, $43, $08, $F8, $F8, $6F, $04, $00, $F8, $67, $04, $08, $F8, $6D, $04; $9B8D read
	.byte $10, $F8, $4F, $08, $18, $80, $F8, $73, $04, $DC, $F8, $67, $04, $E4, $F8, $7D; $9B9D read
	.byte $04, $EC, $F8, $6F, $04, $F4, $F8, $53, $04, $04, $F8, $4B, $08, $0C, $F8, $6F; $9BAD read
	.byte $04, $14, $F8, $43, $08, $1C, $80, $F8, $53, $08, $F4, $F8, $55, $08, $FC, $F8; $9BBD read
	.byte $57, $08, $04, $80, $F8, $53, $08, $F4, $F8, $59, $08, $FC, $F8, $57, $08, $04; $9BCD read
	.byte $80, $F8, $53, $08, $F4, $F8, $5B, $08, $FC, $F8, $57, $08, $04, $80, $F8, $53; $9BDD read
	.byte $08, $F4, $F8, $5D, $08, $FC, $F8, $57, $08, $04, $80, $F8, $53, $08, $F4, $F8; $9BED read
	.byte $5F, $08, $FC, $F8, $57, $08, $04, $80, $F8, $61, $08, $F8, $F8, $63, $08, $00; $9BFD read
	.byte $80, $F8, $65, $08, $F8, $F8, $67, $08, $00, $80        ; $9C0D read
	.byte $F8, $69, $08, $E8, $F8, $6B, $08, $F0, $F8, $6D, $08, $F8, $F8, $6F, $08, $00; $9C17 unread
	.byte $F8, $71, $08, $08, $F8, $73, $08, $10, $80             ; $9C27 unread
PlayerSpriteSet2:
	.byte $F8, $75, $08, $F8, $F8, $77, $08, $00, $80             ; $9C30 read
PlayerSpriteSet3:
	.byte $F8, $79, $08, $F8, $F8, $7B, $08, $00, $80             ; $9C39 read
PlayerSpriteSet8:
	.byte $F8, $7B, $48, $F8, $F8, $79, $48, $00, $80             ; $9C42 read
PlayerSpriteSet12:
	.byte $F8, $77, $48, $F8, $F8, $75, $48, $00, $80             ; $9C4B read
PlayerSpriteSet7:
	.byte $F8, $7D, $08, $F4, $F8, $7F, $08, $FC, $F8, $7D, $48, $04, $80, $F8, $41, $0C; $9C54 read
	.byte $FC, $80, $F8, $43, $0C, $F8, $F8, $43, $4C, $00, $80, $F8, $45, $0C, $F8, $F8; $9C64 read
	.byte $45, $4C, $00, $80, $F8, $47, $0C, $F8, $F8, $47, $4C, $00, $80, $F0, $49, $0C; $9C74 read
	.byte $F4, $F0, $4B, $0C, $FC, $F0, $49, $4C, $04, $00, $4D, $0C, $F4, $00, $4F, $0C; $9C84 read
	.byte $FC, $00, $4D, $4C, $04, $80                            ; $9C94 read
	.byte $F0, $49, $0C, $F4, $F0, $4B, $0C, $FC, $F0, $49, $4C, $04, $00, $4D, $0C, $F4; $9C9A unread
	.byte $00, $4F, $0C, $FC, $00, $4D, $4C, $04, $80, $F8, $41, $0C, $FC, $80, $F8, $43; $9CAA unread
	.byte $0C, $F8, $F8, $43, $4C, $00, $80, $F8, $45, $0C, $F8, $F8, $45, $4C, $00, $80; $9CBA unread
	.byte $F8, $47, $0C, $F8, $F8, $47, $4C, $00, $80             ; $9CCA unread
	.byte $F8, $51, $0C, $FC, $80, $F8, $53, $0C, $F8, $F8, $55, $0C, $00, $80, $F8, $57; $9CD3 read
	.byte $0C, $FC, $80, $F8, $55, $4C, $F8, $F8, $53, $4C, $00, $80, $F8, $51, $4C, $FC; $9CE3 read
	.byte $80, $F8, $59, $0C, $FC, $80, $F8, $5B, $0C, $F8, $F8, $5D, $0C, $00, $80, $F8; $9CF3 read
	.byte $5F, $0C, $FC, $80, $F8, $5D, $4C, $F8, $F8, $5B, $4C, $00, $80, $F8, $61, $0C; $9D03 read
	.byte $F8, $F8, $63, $0C, $00, $80, $F8, $65, $0C, $F8, $F8, $67, $0C, $00, $80, $F8; $9D13 read
	.byte $69, $0C, $FC, $80, $F8, $6B, $0C, $FC, $80, $F8, $6D, $0C, $F8, $F8, $6F, $0C; $9D23 read
	.byte $00, $80, $F8, $6F, $4C, $F8, $F8, $6D, $4C, $00, $80, $F8, $6E, $4C, $FC, $80; $9D33 read
	.byte $F8, $71, $0C, $F8, $F8, $71, $4C, $00, $80, $F8, $73, $0C, $F8, $F8, $73, $4C; $9D43 read
	.byte $00, $80, $F8, $75, $0C, $F8, $F8, $75, $4C, $00, $80, $F8, $77, $0C, $FC, $80; $9D53 read
	.byte $F8, $77, $4C, $FC, $80, $F8, $79, $0C, $FC, $80, $F8, $79, $4C, $FC, $80, $F8; $9D63 read
	.byte $7B, $0C, $FC, $80, $F8, $6B, $0C, $FC, $80, $F8, $7D, $0C, $F8, $F8, $7D, $4C; $9D73 read
	.byte $00, $80, $F8, $7F, $0C, $F8, $F8, $7F, $4C, $00, $80, $F8, $81, $00, $FC, $80; $9D83 read
	.byte $F8, $83, $00, $FC, $80, $00, $00, $AE, $06, $4E, $06, $F3, $05, $9E, $05, $4D; $9D93 read
	.byte $05, $01, $05, $B9, $04, $75, $04, $35, $04, $F9, $03, $BF, $03, $8A, $03, $57; $9DA3 read
	.byte $03, $27, $03, $F9, $02, $CF, $02, $A6, $02, $80, $02, $5C, $02, $3A, $02, $1A; $9DB3 read
	.byte $02, $FC, $01, $DF, $01, $C5, $01, $AB, $01, $93, $01, $7C, $01, $67, $01, $53; $9DC3 read
	.byte $01, $40, $01, $2E, $01, $1D, $01, $0D, $01, $FE, $00, $EF, $00, $E2, $00, $D5; $9DD3 read
	.byte $00, $C9, $00, $BE, $00, $B3, $00, $A9, $00, $A0, $00, $97, $00, $8E, $00, $86; $9DE3 read
	.byte $00, $7F, $00, $77, $00, $71, $00, $6A, $00, $64, $00, $5F, $00, $59, $00, $54; $9DF3 read
	.byte $00, $50, $00, $4B, $00, $47, $00, $43, $00, $3F, $00, $3B; $9E03 read
	.byte $00, $38, $00, $35, $00, $32, $00, $2F, $00, $2C, $00, $2A, $00, $28, $00, $25; $9E0F unread
	.byte $00, $23, $00, $21, $00, $1F, $00, $1D, $00, $1C, $00, $1A, $00, $19, $00, $17; $9E1F unread
	.byte $00, $16, $00, $15, $00, $14, $00, $12, $00, $11, $00, $10, $00, $0F, $00, $0E; $9E2F unread
	.byte $00, $0E, $00, $FF, $FF, $00, $10, $04, $00, $05, $04, $04, $10, $0A, $15, $01; $9E3F unread
	.byte $16, $0A, $01, $15, $16, $03, $17, $17, $04, $1C, $1C, $04, $22, $22, $01, $2A; $9E4F unread
	.byte $2A, $01, $2B, $2B, $01, $2C, $2C, $04, $39, $39, $0A, $48, $48, $13, $4F, $2C; $9E5F unread
	.byte $0A, $39, $17, $07, $1C, $4F, $01, $50, $50, $01, $51, $51, $01, $52, $52, $01; $9E6F unread
	.byte $53, $53, $01, $54, $2C, $01, $39, $0A, $04, $15, $54, $05, $5C, $5C, $05, $66; $9E7F unread
	.byte $66, $05, $6F, $6F, $02, $7C, $2C, $06, $39             ; $9E8F unread

SetObjectVelocityFrom25:  ; $25-$28 -> the object's 16-bit dx/dy
	lda tmp_ptr25               ; $9E98
	sta obj_dx_lo,x             ; $9E9A
	lda tmp_ptr25+1             ; $9E9D
	sta obj_dx,x                ; $9E9F
	lda tmp_ptr27               ; $9EA2
	sta obj_dy_lo,x             ; $9EA4
	lda tmp_ptr27+1             ; $9EA7
	sta obj_dy,x                ; $9EA9
	rts                         ; $9EAC

ReturnNoOpB:
	rts                         ; $9EAD
	.byte $60                                                     ; $9EAE unread

SetObjectShotImmune:  ; obj_active |= $40
	lda obj_active,x            ; $9EAF
	ora #$40                    ; $9EB1
	sta obj_active,x            ; $9EB3
	rts                         ; $9EB5

ClearObjectShotImmune:  ; obj_active &= ~$40
	lda obj_active,x            ; $9EB6
	and #$BF                    ; $9EB8
	sta obj_active,x            ; $9EBA
	rts                         ; $9EBC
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

