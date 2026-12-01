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
	bne @loc_00_805E            ; $8051
	lda player_flags,x          ; $8053
	bpl @loc_00_8069            ; $8055
	txa                         ; $8057
	pha                         ; $8058
	jsr UpdatePlayer            ; $8059
	pla                         ; $805C
	tax                         ; $805D
@loc_00_805E:
	lda player_flags,x          ; $805E
	bpl @loc_00_8069            ; $8060
	txa                         ; $8062
	pha                         ; $8063
	jsr DrawPlayer              ; $8064
	pla                         ; $8067
	tax                         ; $8068
@loc_00_8069:
	rts                         ; $8069

UpdatePlayer:  ; per player x: state player_state,x (0 = playing, 1 = dying/respawn)
	lda player_state,x          ; $806A
	asl a                       ; $806C
	tay                         ; $806D
	lda PlayerStateTable,y      ; $806E
	sta tmp_ptr25               ; $8071
	lda PlayerStateTable+1,y    ; $8073
	sta tmp_ptr25+1             ; $8076
	jmp (tmp_ptr25)             ; $8078
PlayerStateTable:  ; jump table for UpdatePlayer: player_state 0 playing, 1 dying/respawning
	.word PlayerState0, PlayerState1

PlayerState0:
	lda player_flags,x          ; $807F
	and #$20                    ; $8081
	beq @loc_00_8089            ; $8083
	jsr PlayerLaunchMove        ; $8085
	rts                         ; $8088
@loc_00_8089:
	ldy player_speed            ; $8089
	ldx cur_player              ; $808B
	lda joy_held,x              ; $808E
	and #$03                    ; $8090
	asl a                       ; $8092
	tax                         ; $8093
	lda PlayerSteerXTable,x     ; $8094
	sta tmp_ptr25               ; $8097
	lda PlayerSteerXTable+1,x   ; $8099
	sta tmp_ptr25+1             ; $809C
	jsr JumpVia25               ; $809E
	ldx cur_player              ; $80A1
	lda joy_held,x              ; $80A4
	lsr a                       ; $80A6
	lsr a                       ; $80A7
	and #$03                    ; $80A8
	asl a                       ; $80AA
	tax                         ; $80AB
	lda PlayerSteerYTable,x     ; $80AC
	sta tmp_ptr25               ; $80AF
	lda PlayerSteerYTable+1,x   ; $80B1
	sta tmp_ptr25+1             ; $80B4
	jsr JumpVia25               ; $80B6
	ldx cur_player              ; $80B9
	lda joy_pressed,x           ; $80BC
	and #$80                    ; $80BE
	beq @loc_00_80CA            ; $80C0
	lda #$13                    ; $80C2
	sta sound_request           ; $80C4
	jsr FirePlayerWeapon        ; $80C7
@loc_00_80CA:
	jsr UpdateInvincibility     ; $80CA
	rts                         ; $80CD

UpdateInvincibility:  ; blink while $0986 counts down after a respawn
	lda invincible_timer        ; $80CE
	beq @loc_00_80EA            ; $80D1
	dec invincible_timer        ; $80D3
	beq @loc_00_80E3            ; $80D6
	and #$03                    ; $80D8
	bne @loc_00_80EA            ; $80DA
	lda player_flags            ; $80DC
	eor #$01                    ; $80DE
	sta player_flags            ; $80E0
	rts                         ; $80E2
@loc_00_80E3:
	lda player_flags            ; $80E3
	and #$BE                    ; $80E5
	sta player_flags            ; $80E7
	rts                         ; $80E9
@loc_00_80EA:
	rts                         ; $80EA

PlayerLaunchMove:  ; moves the ship up during the launch, then parks it at the start position
	lda player_y                ; $80EB
	sec                         ; $80EE
	sbc #$08                    ; $80EF
	sta player_y                ; $80F1
	cmp #$F8                    ; $80F4
	bcc @loc_00_8107            ; $80F6
	jsr BlackOutPaletteEntries0Ato19; $80F8
	lsr player_flags            ; $80FB
	lda #$80                    ; $80FD
	sta player_x                ; $80FF
	lda #$B0                    ; $8102
	sta player_y                ; $8104
@loc_00_8107:
	rts                         ; $8107
	.byte $00, $00, $00, $00, $00, $00, $00, $00                  ; $8108 unread

FirePlayerWeapon:  ; dispatch on weapon (5 weapon types)
	lda weapon                  ; $8110
	asl a                       ; $8112
	tay                         ; $8113
	lda WeaponFireTable,y       ; $8114
	sta tmp_ptr25               ; $8117
	lda WeaponFireTable+1,y     ; $8119
	sta tmp_ptr25+1             ; $811C
	jmp (tmp_ptr25)             ; $811E
WeaponFireTable:
	.word FireWeapon0, FireWeapon1, FireWeapon2, FireWeapon3, FireWeapon4
	.byte $04, $06, $03, $05, $05                                 ; $812B unread

FireWeapon0:
	ldy weapon_level            ; $8130
	lda Weapon0ShotCount,y      ; $8132
	jsr ListFreePlayerShotSlots ; $8135
	bmi @loc_00_816E            ; $8138
	ldy weapon_level            ; $813A
	ldx Weapon0ShotCount,y      ; $813C
@loc_00_813F:
	ldy free_slot_list,x        ; $813F
	lda #$9F                    ; $8142
	sta a:pshot_active,y        ; $8144
	lda #$01                    ; $8147
	sta pshot_type,y            ; $8149
	lda Weapon0ShotFrameIndex,x ; $814C
	sta pshot_frame,y           ; $814F
	lda player_x                ; $8152
	sta pshot_x,y               ; $8155
	lda player_y                ; $8158
	sta pshot_y,y               ; $815B
	jsr Weapon0ShotVelocity     ; $815E
	lda tmp_ptr25               ; $8161
	sta pshot_dx,y              ; $8163
	lda tmp_ptr25+1             ; $8166
	sta pshot_dy,y              ; $8168
	dex                         ; $816B
	bne @loc_00_813F            ; $816C
@loc_00_816E:
	rts                         ; $816E
Weapon0ShotCount:  ; shots per volley by weapon_level: 1,3,(5 = first byte of Weapon0ShotFrameIndex)
	.byte $01, $03                                                ; $816F read
Weapon0ShotFrameIndex:  ; pshot frame per shot, indexed 1..count (0 straight, 1 right, 2 left, 3/4 wider)
	.byte $05                                                     ; $8171 unread
	.byte $00, $01, $02                                           ; $8172 read
	.byte $03, $04                                                ; $8175 unread

Weapon0ShotVelocity:  ; -> $25 dx, $26 dy for shot x: level 0 straight up (0,-10), else spread tables
	lda weapon_level            ; $8177
	bne @loc_00_8184            ; $8179
	lda #$00                    ; $817B
	sta tmp_ptr25               ; $817D
	lda #$F6                    ; $817F
	sta tmp_ptr25+1             ; $8181
	rts                         ; $8183
@loc_00_8184:
	lda Weapon0SpreadDX,x       ; $8184
	sta tmp_ptr25               ; $8187
	lda Weapon0SpreadDY,x       ; $8189
	sta tmp_ptr25+1             ; $818C

Weapon0SpreadDX:  ; indexed 1..5 (byte 0 is the rts): 0,+2,-2,+4,-4
	rts                         ; $818E
	.byte $00, $02, $FE                                           ; $818F read
	.byte $04                                                     ; $8192 unread
Weapon0SpreadDY:  ; indexed 1..5: -10,-9,-9,-8,-8
	.byte $FC                                                     ; $8193 unread
	.byte $F6, $F7, $F7                                           ; $8194 read
	.byte $F8, $F8                                                ; $8197 unread

FireWeapon1:
	lda #$03                    ; $8199
	jsr ListFreePlayerShotSlots ; $819B
	bmi @loc_00_81DD            ; $819E
	inc weapon1_volleys         ; $81A0
	ldy weapon_level            ; $81A2
	ldx Weapon1ShotCount,y      ; $81A4
@loc_00_81A7:
	ldy free_slot_list,x        ; $81A7
	lda #$DE                    ; $81AA
	sta a:pshot_active,y        ; $81AC
	lda #$02                    ; $81AF
	sta pshot_type,y            ; $81B1
	jsr Weapon1ShotFrame        ; $81B4
	sta pshot_frame,y           ; $81B7
	jsr Weapon1ShotOffsetX      ; $81BA
	clc                         ; $81BD
	adc player_x                ; $81BE
	sta pshot_x,y               ; $81C1
	lda player_y                ; $81C4
	sec                         ; $81C7
	sbc #$04                    ; $81C8
	sta pshot_y,y               ; $81CA
	lda #$00                    ; $81CD
	sta pshot_dx,y              ; $81CF
	sta pshot_dy,y              ; $81D2
	txa                         ; $81D5
	asl a                       ; $81D6
	sta pshot_timer,y           ; $81D7
	dex                         ; $81DA
	bne @loc_00_81A7            ; $81DB
@loc_00_81DD:
	rts                         ; $81DD
Weapon1ShotCount:  ; shots per volley by weapon_level: 1,3,3
	.byte $01                                                     ; $81DE read
	.byte $03, $03                                                ; $81DF unread

Weapon1ShotFrame:  ; pshot frame: level 2 -> $95 & 1 (seeking shot), else 4
	lda weapon_level            ; $81E1
	cmp #$02                    ; $81E3
	bne @loc_00_81EC            ; $81E5
	lda weapon1_volleys         ; $81E7  ; (not seen executing)
	and #$01                    ; $81E9  ; (not seen executing)
	rts                         ; $81EB  ; (not seen executing)
@loc_00_81EC:
	lda #$04                    ; $81EC
	rts                         ; $81EE

Weapon1ShotOffsetX:  ; x offset from the ship: level 0 -> 0, else -7/+7 alternating with $95 per volley
	lda weapon_level            ; $81EF
	beq @loc_00_81FE            ; $81F1
	lda weapon1_volleys         ; $81F3  ; (not seen executing)
	and #$01                    ; $81F5  ; (not seen executing)
	bne @loc_00_81FC            ; $81F7  ; (not seen executing)
	lda #$F9                    ; $81F9  ; (not seen executing)
	rts                         ; $81FB  ; (not seen executing)
@loc_00_81FC:
	lda #$07                    ; $81FC  ; (not seen executing)
@loc_00_81FE:
	rts                         ; $81FE

FireWeapon4:
	ldy #$07                    ; $81FF
@loc_00_8201:
	lda a:pshot_active,y        ; $8201
	bpl @loc_00_820A            ; $8204
	dey                         ; $8206
	bpl @loc_00_8201            ; $8207
	rts                         ; $8209  ; (not seen executing)
@loc_00_820A:
	lda #$8E                    ; $820A
	sta a:pshot_active,y        ; $820C
	lda player_x                ; $820F
	sta pshot_x,y               ; $8212
	lda player_y                ; $8215
	sta pshot_y,y               ; $8218
	lda weapon_level            ; $821B
	cmp #$02                    ; $821D
	bne @loc_00_8223            ; $821F
	lda #$03                    ; $8221  ; (not seen executing)
@loc_00_8223:
	sta pshot_frame,y           ; $8223
	lda #$00                    ; $8226
	sta pshot_dx,y              ; $8228
	sta pshot_dx_lo,y           ; $822B
	sta pshot_dy_lo,y           ; $822E
	lda #$F8                    ; $8231
	sta pshot_dy,y              ; $8233
	lda #$03                    ; $8236
	sta pshot_type,y            ; $8238
	lda #$C0                    ; $823B
	sta pshot_timer,y           ; $823D
	sta pshot_angle,y           ; $8240
	rts                         ; $8243

FireWeapon2:
	ldy weapon_level            ; $8244
	lda Weapon2ShotCount,y      ; $8246
	jsr ListFreePlayerShotSlots ; $8249
	bmi @loc_00_8285            ; $824C
	ldy weapon_level            ; $824E
	ldx Weapon2ShotCount,y      ; $8250
@loc_00_8253:
	ldy free_slot_list,x        ; $8253
	lda #$9F                    ; $8256
	sta a:pshot_active,y        ; $8258
	lda #$04                    ; $825B
	sta pshot_type,y            ; $825D
	lda #$00                    ; $8260
	sta pshot_frame,y           ; $8262
	sta pshot_dx,y              ; $8265
	lda #$F4                    ; $8268
	sta pshot_dy,y              ; $826A
	jsr Weapon2ShotOffset       ; $826D
	lda player_x                ; $8270
	clc                         ; $8273
	adc tmp_ptr27               ; $8274
	sta pshot_x,y               ; $8276
	lda player_y                ; $8279
	clc                         ; $827C
	adc tmp29                   ; $827D
	sta pshot_y,y               ; $827F
	dex                         ; $8282
	bne @loc_00_8253            ; $8283
@loc_00_8285:
	rts                         ; $8285
Weapon2ShotCount:  ; shots per volley by weapon_level: 2,3,4
	.byte $02, $03, $04                                           ; $8286 read

Weapon2ShotOffset:  ; -> $27 x / $29 y offset of shot x in the formation (level 1 has its own tables)
	lda weapon_level            ; $8289
	cmp #$01                    ; $828B
	beq @loc_00_829A            ; $828D
	lda Weapon2OffsetX,x        ; $828F
	sta tmp_ptr27               ; $8292
	lda Weapon2OffsetY,x        ; $8294
	sta tmp29                   ; $8297
	rts                         ; $8299
@loc_00_829A:
	lda Weapon2Lv1OffsetX,x     ; $829A
	sta tmp_ptr27               ; $829D
	lda Weapon2Lv1OffsetY,x     ; $829F
	sta tmp29                   ; $82A2

Weapon2OffsetX:  ; levels 0/2, indexed 1..4 (byte 0 is the rts): -8,+8,-16,+16
	rts                         ; $82A4
	.byte $F8, $08, $F0                                           ; $82A5 read
Weapon2OffsetY:  ; levels 0/2, indexed 1..4: 0,0,+12,+12
	.byte $10                                                     ; $82A8 read
Weapon2Lv1OffsetY:  ; level 1, indexed 1..3: 0,+12,+12
	.byte $00, $00, $0C                                           ; $82A9 read
Weapon2Lv1OffsetX:  ; level 1, indexed 1..3: 0,-12,+12
	.byte $0C, $00, $F4, $0C                                      ; $82AC read

FireWeapon3:
	ldy weapon_level            ; $82B0
	lda Weapon3ShotCount,y      ; $82B2
	jsr ListFreePlayerShotSlots ; $82B5
	bmi @loc_00_82E1            ; $82B8
	ldy weapon_level            ; $82BA
	ldx Weapon3ShotCount,y      ; $82BC
@loc_00_82BF:
	ldy free_slot_list,x        ; $82BF
	lda #$9F                    ; $82C2
	sta a:pshot_active,y        ; $82C4
	lda #$05                    ; $82C7
	sta pshot_type,y            ; $82C9
	jsr Weapon3ShotSetup        ; $82CC
	sta pshot_frame,y           ; $82CF
	lda player_x                ; $82D2
	sta pshot_x,y               ; $82D5
	lda player_y                ; $82D8
	sta pshot_y,y               ; $82DB
	dex                         ; $82DE
	bne @loc_00_82BF            ; $82DF
@loc_00_82E1:
	rts                         ; $82E1
Weapon3ShotCount:  ; shots per volley by weapon_level: 3,4,(5)
	.byte $03, $04                                                ; $82E2 read
	.byte $05                                                     ; $82E4 unread

Weapon3ShotSetup:  ; sets pshot dx/dy for shot x, returns its frame (separate tables for level 1)
	lda weapon_level            ; $82E5
	cmp #$01                    ; $82E7
	beq @loc_00_82FB            ; $82E9
	lda Weapon3ShotDX,x         ; $82EB
	sta pshot_dx,y              ; $82EE
	lda Weapon3ShotDY,x         ; $82F1
	sta pshot_dy,y              ; $82F4
	lda Weapon3ShotFrames,x     ; $82F7
	rts                         ; $82FA
@loc_00_82FB:
	lda Weapon3Lv1ShotDX,x      ; $82FB
	sta pshot_dx,y              ; $82FE
	lda Weapon3Lv1ShotDY,x      ; $8301
	sta pshot_dy,y              ; $8304
	lda Weapon3Lv1ShotFrames,x  ; $8307

Weapon3ShotFrames:  ; levels 0/2, indexed 1..5 (byte 0 is the rts): 0,2,3,4,5
	rts                         ; $830A
	.byte $00, $02, $03                                           ; $830B read
	.byte $04                                                     ; $830E unread
Weapon3ShotDX:  ; levels 0/2, indexed 1..5: 0,-5,+5,-5,+5
	.byte $05                                                     ; $830F unread
	.byte $00, $FB, $05                                           ; $8310 read
	.byte $FB                                                     ; $8313 unread
Weapon3ShotDY:  ; levels 0/2, indexed 1..5: -9,-7,-7,+7,+7 (level 2 also fires backwards)
	.byte $05                                                     ; $8314 unread
	.byte $F7, $F9, $F9                                           ; $8315 read
	.byte $07                                                     ; $8318 unread
Weapon3Lv1ShotFrames:  ; level 1, indexed 1..4: 0,2,3,1
	.byte $07                                                     ; $8319 unread
	.byte $00, $02, $03                                           ; $831A read
Weapon3Lv1ShotDX:  ; level 1, indexed 1..4: 0,-5,+5,0
	.byte $01, $00, $FB, $05                                      ; $831D read
Weapon3Lv1ShotDY:  ; level 1, indexed 1..4: -9,-7,-7,+9 (one straight back)
	.byte $00, $F7, $F9, $F9, $09                                 ; $8321 read
PlayerSteerXTable:  ; joy_held & 3 (right/left) -> PlayerSteer0/1/2 (banks the ship, moves x)
	.word PlayerSteer0, PlayerSteer1, PlayerSteer2, PlayerSteer0
PlayerSteerYTable:  ; (joy_held >> 2) & 3 (down/up) -> PlayerSteer4/5/6 (moves y)
	.word ReturnNoOp, PlayerMoveDown, PlayerMoveUp, ReturnNoOp

PlayerSteer0:
	lda player_bank_frame       ; $8336
	cmp #$05                    ; $8339
	beq @loc_00_8346            ; $833B
	bcs @loc_00_8343            ; $833D
	inc player_bank_frame       ; $833F
	rts                         ; $8342
@loc_00_8343:
	dec player_bank_frame       ; $8343
@loc_00_8346:
	rts                         ; $8346

PlayerSteer1:
	lda player_x                ; $8347
	sec                         ; $834A
	adc PlayerMoveSpeeds,y      ; $834B
	cmp #$F4                    ; $834E
	bcc @loc_00_8354            ; $8350
	lda #$F4                    ; $8352
@loc_00_8354:
	sta player_x                ; $8354
	lda player_bank_frame       ; $8357
	cmp #$0A                    ; $835A
	beq @loc_00_8361            ; $835C
	inc player_bank_frame       ; $835E
@loc_00_8361:
	rts                         ; $8361
PlayerMoveSpeeds:  ; indexed by $96 (speed setting, 2 in play): step = value + 1 pixels per frame
	.byte $01, $02                                                ; $8362 unread
	.byte $03                                                     ; $8364 read
	.byte $04, $05, $04, $03, $02                                 ; $8365 unread

PlayerSteer2:
	lda player_x                ; $836A
	clc                         ; $836D
	sbc PlayerMoveSpeeds,y      ; $836E
	cmp #$0C                    ; $8371
	bcs @loc_00_8377            ; $8373
	lda #$0C                    ; $8375
@loc_00_8377:
	sta player_x                ; $8377
	lda player_bank_frame       ; $837A
	beq @loc_00_8382            ; $837D
	dec player_bank_frame       ; $837F
@loc_00_8382:
	rts                         ; $8382

PlayerMoveDown:  ; player_y += speed, clamped to $C7
	lda player_y                ; $8383
	sec                         ; $8386
	adc PlayerMoveSpeeds,y      ; $8387
	cmp #$C7                    ; $838A
	bcc @loc_00_8390            ; $838C
	lda #$C7                    ; $838E
@loc_00_8390:
	sta player_y                ; $8390
	rts                         ; $8393

PlayerMoveUp:  ; player_y -= speed, clamped to $30
	lda player_y                ; $8394
	clc                         ; $8397
	sbc PlayerMoveSpeeds,y      ; $8398
	cmp #$30                    ; $839B
	bcs @loc_00_83A1            ; $839D
	lda #$30                    ; $839F
@loc_00_83A1:
	sta player_y                ; $83A1
	rts                         ; $83A4

PlayerState1:
	inc invincible_timer,x      ; $83A5
	lda invincible_timer,x      ; $83A8
	lsr a                       ; $83AB
	lsr a                       ; $83AC
	lsr a                       ; $83AD
	lsr a                       ; $83AE
	sta player_bank_frame,x     ; $83AF
	cmp #$04                    ; $83B2
	bne @loc_00_83E1            ; $83B4
	sta player_flags,x          ; $83B6
	cpx #$00                    ; $83B8
	bne @loc_00_83D2            ; $83BA
	dec lives                   ; $83BC
	bmi @loc_00_83D3            ; $83BF
	lda point_items             ; $83C1
	pha                         ; $83C4
	jsr InitPlayers             ; $83C5
	pla                         ; $83C8
	sta point_items             ; $83C9
	lda player_flags            ; $83CC
	ora #$40                    ; $83CE
	sta player_flags            ; $83D0
@loc_00_83D2:
	rts                         ; $83D2
@loc_00_83D3:
	lda #$00                    ; $83D3
	sta play_active             ; $83D5
	sta script_enabled          ; $83D8
	jsr KillAllObjects          ; $83DA
	jsr StartBossGfxDMA         ; $83DD
@loc_00_83E0:
	rts                         ; $83E0
@loc_00_83E1:
	cpx #$00                    ; $83E1
	bne @loc_00_83E0            ; $83E3
	ldy #$0F                    ; $83E5
@loc_00_83E7:
	lda a:pshot_active,y        ; $83E7
	bpl @loc_00_83F0            ; $83EA
	dey                         ; $83EC
	bpl @loc_00_83E7            ; $83ED
	rts                         ; $83EF  ; (not seen executing)
@loc_00_83F0:
	lda #$01                    ; $83F0
	jsr RandomOffsetPair        ; $83F2
	lda tmp_ptr25               ; $83F5
	clc                         ; $83F7
	adc player_x                ; $83F8
	sta pshot_x,y               ; $83FB
	lda #$00                    ; $83FE
	sta pshot_frame,y           ; $8400
	sta pshot_timer,y           ; $8403
	adc tmp_ptr25+1             ; $8406
	bne @loc_00_8427            ; $8408
	lda tmp_ptr27               ; $840A
	clc                         ; $840C
	adc player_y                ; $840D
	sta pshot_y,y               ; $8410
	lda #$00                    ; $8413
	adc tmp_ptr27+1             ; $8415
	bne @loc_00_8427            ; $8417
	lda frame_tick              ; $8419
	and #$01                    ; $841B
	ora #$AE                    ; $841D
	sta a:pshot_active,y        ; $841F
	lda #$07                    ; $8422
	sta pshot_type,y            ; $8424
@loc_00_8427:
	rts                         ; $8427

InitPlayers:
	ldx #$00                    ; $8428
	stx weapon_level            ; $842A
	stx weapon                  ; $842C
	ldx #$00                    ; $842E
	lda InitPlayerFlags,x       ; $8430
	sta player_flags,x          ; $8433
	lda InitPlayerState,x       ; $8435
	sta player_state,x          ; $8438
	lda InitPlayerBankFrame,x   ; $843A
	sta player_bank_frame,x     ; $843D
	lda InitInvincibleTimer,x   ; $8440
	sta invincible_timer,x      ; $8443
	lda InitPlayer0988,x        ; $8446
	sta player_item_flag,x      ; $8449
	lda InitPlayer0989,x        ; $844C
	sta point_items,x           ; $844F
	lda #$80                    ; $8452
	sta player_x                ; $8454
	lda #$B0                    ; $8457
	sta player_y                ; $8459
	rts                         ; $845C
InitPlayerFlags:  ; InitPlayers tables, 4 entries but only entry 0 is used ($8A for player 1)
	.byte $8A                                                     ; $845D read
	.byte $0B, $0B, $8E                                           ; $845E unread
InitPlayerState:  ; -> player_state
	.byte $00                                                     ; $8461 read
	.byte $02, $02, $03                                           ; $8462 unread
InitPlayerBankFrame:  ; -> $0980 (5 = level ship frame)
	.byte $05                                                     ; $8465 read
	.byte $08, $08, $00                                           ; $8466 unread
InitInvincibleTimer:  ; -> invincible_timer ($80)
	.byte $80                                                     ; $8469 read
	.byte $20, $60, $00                                           ; $846A unread
InitPlayer0988:  ; -> $0988 (cleared on weapon pickup; purpose unclear)
	.byte $00                                                     ; $846D read
	.byte $40, $40, $00                                           ; $846E unread
InitPlayer0989:  ; -> $0989 (point-item count, capped at $0F; kept across a death)
	.byte $00                                                     ; $8471 read
	.byte $FF, $FF, $00, $20, $E8, $D7, $20, $94, $D3, $E6, $85   ; $8472 unread

RandomOffsetPair:  ; random bytes from ($9D4F+rng),y each shifted right A+1 times -> signed $25/$26, $27/$28
	sta tmpd0                   ; $847D
	lda #$4F                    ; $847F
	clc                         ; $8481
	adc rng_b                   ; $8482
	sta tmp_ptr25               ; $8484
	lda #$9D                    ; $8486
	sta tmp_ptr25+1             ; $8488
	lda (tmp_ptr25),y           ; $848A
	sta tmp_ptr27               ; $848C
	lda #$4F                    ; $848E
	clc                         ; $8490
	adc rng_a                   ; $8491
	sta tmp_ptr25               ; $8493
	lda (tmp_ptr25),y           ; $8495
	sta tmp_ptr25               ; $8497
	lda #$00                    ; $8499
	sta tmp_ptr25+1             ; $849B
	sta tmp_ptr27+1             ; $849D
@loc_00_849F:
	lda tmp_ptr25               ; $849F
	cmp #$80                    ; $84A1
	ror a                       ; $84A3
	sta tmp_ptr25               ; $84A4
	lda tmp_ptr27               ; $84A6
	cmp #$80                    ; $84A8
	ror a                       ; $84AA
	sta tmp_ptr27               ; $84AB
	dec tmpd0                   ; $84AD
	bpl @loc_00_849F            ; $84AF
	lda tmp_ptr25               ; $84B1
	bpl @loc_00_84B7            ; $84B3
	dec tmp_ptr25+1             ; $84B5
@loc_00_84B7:
	lda tmp_ptr27               ; $84B7
	bpl @loc_00_84BD            ; $84B9
	dec tmp_ptr27+1             ; $84BB
@loc_00_84BD:
	rts                         ; $84BD

DrawPlayerSkip:  ; rts: player 2 is only drawn on alternate frames
	rts                         ; $84BE  ; (not seen executing)

DrawPlayer:
	cpx #$00                    ; $84BF
	beq @loc_00_84CA            ; $84C1
	txa                         ; $84C3  ; (not seen executing)
	eor frame_tick              ; $84C4  ; (not seen executing)
	and #$01                    ; $84C6  ; (not seen executing)
	beq DrawPlayerSkip          ; $84C8  ; (not seen executing)
@loc_00_84CA:
	lda player_y,x              ; $84CA
	sta draw_y                  ; $84CD
	lda player_x,x              ; $84CF
	sta draw_x                  ; $84D2
	lda player_state,x          ; $84D4
	asl a                       ; $84D6
	tay                         ; $84D7
	lda PlayerStateFrameLists,y ; $84D8
	sta tmp_ptr25               ; $84DB
	lda PlayerStateFrameLists+1,y; $84DD
	sta tmp_ptr25+1             ; $84E0
	lda player_bank_frame,x     ; $84E2
	asl a                       ; $84E5
	tay                         ; $84E6
	lda player_flags,x          ; $84E7
	jmp DrawObjectSprite        ; $84E9
	lda pshot_start             ; $84EC
	clc                         ; $84EE
	adc #$02                    ; $84EF
	cmp #$10                    ; $84F1
	bcc @loc_00_84F7            ; $84F3
	sbc #$10                    ; $84F5
@loc_00_84F7:
	sta pshot_start             ; $84F7
	tax                         ; $84F9
@loc_00_84FA:
	lda paused                  ; $84FA
	bne @loc_00_850F            ; $84FC
	lda pshot_active,x          ; $84FE
	bpl @loc_00_851A            ; $8500
	txa                         ; $8502
	pha                         ; $8503
	jsr UpdatePlayerShots       ; $8504
	pla                         ; $8507
	tax                         ; $8508
	pha                         ; $8509
	jsr MovePlayerShotsPhysics  ; $850A
	pla                         ; $850D
	tax                         ; $850E
@loc_00_850F:
	lda pshot_active,x          ; $850F
	bpl @loc_00_851A            ; $8511
	txa                         ; $8513
	pha                         ; $8514
	jsr DrawPlayerShots         ; $8515
	pla                         ; $8518
	tax                         ; $8519
@loc_00_851A:
	inx                         ; $851A
	cpx #$10                    ; $851B
	bne @loc_00_8521            ; $851D
	ldx #$00                    ; $851F
@loc_00_8521:
	cpx pshot_start             ; $8521
	bne @loc_00_84FA            ; $8523
	rts                         ; $8525

UpdatePlayerShots:  ; dispatch on pshot_type,x
	lda pshot_type,x            ; $8526
	asl a                       ; $8529
	tay                         ; $852A
	lda PlayerShotUpdateTable,y ; $852B
	sta tmp_ptr25               ; $852E
	lda PlayerShotUpdateTable+1,y; $8530
	sta tmp_ptr25+1             ; $8533
	jmp (tmp_ptr25)             ; $8535
PlayerShotUpdateTable:  ; jump table by pshot_type (0 impact, 1/4/5/6 plain move, 2 weapon 1, 3 homing, 7 player explosion puff)
	.word PlayerShotType0_Update, MovePlayerShot, PlayerShotType2_Update, PlayerShotType3_Update, MovePlayerShot, MovePlayerShot, MovePlayerShot, PlayerShotType7_Update

PlayerShotType0_Update:
	lda pshot_active,x          ; $8548
	ora #$2C                    ; $854A
	sta pshot_active,x          ; $854C
	inc pshot_frame,x           ; $854E
	lda pshot_frame,x           ; $8551
	cmp #$04                    ; $8554
	bne @loc_00_855A            ; $8556
	sta pshot_active,x          ; $8558
@loc_00_855A:
	rts                         ; $855A

MovePlayerShot:
	lda pshot_x,x               ; $855B
	sta tmp_ptr25               ; $855E
	lda pshot_y,x               ; $8560
	sta tmp_ptr25+1             ; $8563
	jsr CalcShotTileAddress     ; $8565
	rts                         ; $8568
	.byte $00, $00, $00, $00, $00, $00, $00                       ; $8569 unread

CalcShotTileAddress:  ; ($25 x, $26 y) -> nametable-buffer address in $25/$26 when $3A != 0; never taken in play
	lda shot_tile_check         ; $8570
	beq @loc_00_85AA            ; $8572
	lda tmp_ptr25               ; $8574  ; (not seen executing)
	clc                         ; $8576  ; (not seen executing)
	adc scroll_y                ; $8577  ; (not seen executing)
	tay                         ; $8579  ; (not seen executing)
	lda #$00                    ; $857A  ; (not seen executing)
	adc ppuctrl_shadow          ; $857C  ; (not seen executing)
	lsr a                       ; $857E  ; (not seen executing)
	bcs @loc_00_85AB            ; $857F  ; (not seen executing)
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
	bcs @loc_00_8596            ; $8590  ; (not seen executing)
	cmp #$F0                    ; $8592  ; (not seen executing)
	bcc @loc_00_859E            ; $8594  ; (not seen executing)
@loc_00_8596:
	sbc #$F0                    ; $8596  ; (not seen executing)
	cmp #$F0                    ; $8598  ; (not seen executing)
	bcc @loc_00_859E            ; $859A  ; (not seen executing)
	sbc #$F0                    ; $859C  ; (not seen executing)
@loc_00_859E:
	and #$F8                    ; $859E  ; (not seen executing)
	asl a                       ; $85A0  ; (not seen executing)
	rol tmp_ptr25+1             ; $85A1  ; (not seen executing)
	asl a                       ; $85A3  ; (not seen executing)
	rol tmp_ptr25+1             ; $85A4  ; (not seen executing)
	ora tmp_ptr25               ; $85A6  ; (not seen executing)
	sta tmp_ptr25               ; $85A8  ; (not seen executing)
@loc_00_85AA:
	rts                         ; $85AA
@loc_00_85AB:
	lda #$00                    ; $85AB  ; (not seen executing)
	sta tmp_ptr25+1             ; $85AD  ; (not seen executing)
	rts                         ; $85AF  ; (not seen executing)
	.byte $E0, $20                                                ; $85B0 unread

NextObjectSlotY:  ; y = (y + 1) & $1F
	iny                         ; $85B2
	cpy #$20                    ; $85B3
	bne @loc_00_85B9            ; $85B5
	ldy #$00                    ; $85B7
@loc_00_85B9:
	rts                         ; $85B9

Weapon1ShotWaitLaunch:  ; counts $05A0 down, then gives the shot dy = -8
	dec pshot_timer,x           ; $85BA
	bpl @loc_00_85C4            ; $85BD
	lda #$F8                    ; $85BF
	sta pshot_dy,x              ; $85C1
@loc_00_85C4:
	rts                         ; $85C4
Weapon1SeekDX:  ; dx when a level-2 weapon 1 shot veers towards an enemy: -6 / +6 (by frame)
	.byte $FA, $06, $00                                           ; $85C5 unread

PlayerShotType2_Update:
	jsr MovePlayerShot          ; $85C8
	lda pshot_timer,x           ; $85CB
	bpl Weapon1ShotWaitLaunch   ; $85CE
	ldy pshot_frame,x           ; $85D0
	cpy #$02                    ; $85D3
	bcs @loc_00_8614            ; $85D5
	lda #$00                    ; $85D7  ; (not seen executing)
	sta tmpd1                   ; $85D9  ; (not seen executing)
	ldy #$1F                    ; $85DB  ; (not seen executing)
@loc_00_85DD:
	lda a:obj_active,y          ; $85DD  ; (not seen executing)
	bpl @loc_00_8611            ; $85E0  ; (not seen executing)
	lda obj_hp,y                ; $85E2  ; (not seen executing)
	bmi @loc_00_8611            ; $85E5  ; (not seen executing)
	beq @loc_00_8611            ; $85E7  ; (not seen executing)
	lda pshot_y,x               ; $85E9  ; (not seen executing)
	sec                         ; $85EC  ; (not seen executing)
	sbc obj_y,y                 ; $85ED  ; (not seen executing)
	bmi @loc_00_8611            ; $85F0  ; (not seen executing)
	sta tmpd0                   ; $85F2  ; (not seen executing)
	lda pshot_frame,x           ; $85F4  ; (not seen executing)
	bne @loc_00_8602            ; $85F7  ; (not seen executing)
	lda pshot_x,x               ; $85F9  ; (not seen executing)
	sec                         ; $85FC  ; (not seen executing)
	sbc obj_x,y                 ; $85FD  ; (not seen executing)
	bne @loc_00_8609            ; $8600  ; (not seen executing)
@loc_00_8602:
	lda obj_x,y                 ; $8602  ; (not seen executing)
	sec                         ; $8605  ; (not seen executing)
	sbc pshot_x,x               ; $8606  ; (not seen executing)
@loc_00_8609:
	bcc @loc_00_8611            ; $8609  ; (not seen executing)
	sbc tmpd0                   ; $860B  ; (not seen executing)
	cmp #$F8                    ; $860D  ; (not seen executing)
	bcs @loc_00_8615            ; $860F  ; (not seen executing)
@loc_00_8611:
	dey                         ; $8611  ; (not seen executing)
	bpl @loc_00_85DD            ; $8612  ; (not seen executing)
@loc_00_8614:
	rts                         ; $8614
@loc_00_8615:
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
	bmi @loc_00_8637            ; $8630
	lda a:obj_active,y          ; $8632
	bmi @loc_00_8657            ; $8635
@loc_00_8637:
	ldy homing_search_slot      ; $8637
@loc_00_8639:
	lda a:obj_active,y          ; $8639
	bpl @loc_00_8645            ; $863C
	lda obj_hp,y                ; $863E
	bmi @loc_00_8645            ; $8641
	bne @loc_00_864D            ; $8643
@loc_00_8645:
	jsr NextObjectSlotY         ; $8645
	cpy homing_search_slot      ; $8648
	bne @loc_00_8639            ; $864A
	rts                         ; $864C
@loc_00_864D:
	tya                         ; $864D
	sta pshot_timer,x           ; $864E
	jsr NextObjectSlotY         ; $8651
	sty homing_search_slot      ; $8654
	tay                         ; $8656
@loc_00_8657:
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
	beq @loc_00_867D            ; $8670
	tay                         ; $8672  ; (not seen executing)
	lda tmpd0                   ; $8673  ; (not seen executing)
@loc_00_8675:
	clc                         ; $8675  ; (not seen executing)
	adc tmpd0                   ; $8676  ; (not seen executing)
	dey                         ; $8678  ; (not seen executing)
	bne @loc_00_8675            ; $8679  ; (not seen executing)
	sta tmpd0                   ; $867B  ; (not seen executing)
@loc_00_867D:
	lda pshot_angle,x           ; $867D
	clc                         ; $8680
	adc tmpd0                   ; $8681
	sta pshot_angle,x           ; $8683
	txa                         ; $8686
	tay                         ; $8687
	lda pshot_angle,x           ; $8688
	jmp ComputeVelocity_Table   ; $868B
	.byte $60                                                     ; $868E unread
HomingTurnRateExtra:  ; by weapon_level: extra additions of the turn step (0,1,4 -> x1,x2,x5)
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
	bne @loc_00_86B5            ; $86AD
	lda tmp29                   ; $86AF
	cmp tmp_ptr2b               ; $86B1
	beq @loc_00_86CD            ; $86B3
@loc_00_86B5:
	bcc @loc_00_86D7            ; $86B5
	lda tmp2f                   ; $86B7
	clc                         ; $86B9
	adc #$02                    ; $86BA
	jsr DistSqToObjectAtAngle   ; $86BC
	lda tmp29+1                 ; $86BF
	cmp tmp_ptr2b+1             ; $86C1
	bne @loc_00_86CB            ; $86C3
	lda tmp29                   ; $86C5
	cmp tmp_ptr2b               ; $86C7
	beq @loc_00_86CD            ; $86C9
@loc_00_86CB:
	bcc @loc_00_86D2            ; $86CB
@loc_00_86CD:
	ldx tmp34                   ; $86CD
	lda #$00                    ; $86CF
	rts                         ; $86D1
@loc_00_86D2:
	ldx tmp34                   ; $86D2
	lda #$01                    ; $86D4
	rts                         ; $86D6
@loc_00_86D7:
	ldx tmp34                   ; $86D7
	lda #$FF                    ; $86D9
	rts                         ; $86DB

DistSqToObjectAtAngle:  ; squared distance/2 from ($2D,$2E)+unit(A) to object y -> $29/$2A
	jsr AngleToVelocity         ; $86DC
	lda spawn_block_ptr         ; $86DF
	clc                         ; $86E1
	adc tmp_ptr25+1             ; $86E2
	sec                         ; $86E4
	sbc obj_x,y                 ; $86E5
	bcs @loc_00_86EF            ; $86E8
	eor #$FF                    ; $86EA
	clc                         ; $86EC
	adc #$01                    ; $86ED
@loc_00_86EF:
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
	bcs @loc_00_870A            ; $8703
	eor #$FF                    ; $8705
	clc                         ; $8707
	adc #$01                    ; $8708
@loc_00_870A:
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
	beq @loc_00_872A            ; $8723
	lsr a                       ; $8725
	sta pshot_frame,x           ; $8726
	rts                         ; $8729
@loc_00_872A:
	lsr pshot_active,x          ; $872A
	rts                         ; $872C

DrawPlayerShotsSkip:  ; rts: each shot is drawn on alternate frames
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
	lda PlayerShotFrameLists+1,y; $8748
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
	bmi @loc_00_8849            ; $8804
	asl a                       ; $8806
	bmi @loc_00_882F            ; $8807
	lda pshot_x_frac,x          ; $8809
	adc pshot_dx_lo,x           ; $880C
	sta pshot_x_frac,x          ; $880F
	lda pshot_x,x               ; $8812
	adc pshot_dx,x              ; $8815
	sta pshot_x,x               ; $8818
	clc                         ; $881B
	adc #$07                    ; $881C
	cmp #$0E                    ; $881E
	bcc @loc_00_8850            ; $8820
	lda pshot_y_frac,x          ; $8822
	clc                         ; $8825
	adc pshot_dy_lo,x           ; $8826
	sta pshot_y_frac,x          ; $8829
	jmp @loc_00_8840            ; $882C
@loc_00_882F:
	lda pshot_x,x               ; $882F
	adc pshot_dx,x              ; $8832
	sta pshot_x,x               ; $8835
	clc                         ; $8838
	adc #$07                    ; $8839
	cmp #$0E                    ; $883B
	bcc @loc_00_8850            ; $883D
	clc                         ; $883F
@loc_00_8840:
	lda pshot_y,x               ; $8840
	adc pshot_dy,x              ; $8843
	sta pshot_y,x               ; $8846
@loc_00_8849:
	lda pshot_y,x               ; $8849
	cmp #$E0                    ; $884C
	bcc @loc_00_8852            ; $884E
@loc_00_8850:
	lsr pshot_active,x          ; $8850
@loc_00_8852:
	rts                         ; $8852
	ldx #$00                    ; $8853
	lda paused                  ; $8855
	bne @loc_00_886F            ; $8857
@loc_00_8859:
	lda obj_active,x            ; $8859
	bpl @loc_00_886A            ; $885B
	txa                         ; $885D
	pha                         ; $885E
	jsr RunObjectHandler        ; $885F
	pla                         ; $8862
	tax                         ; $8863
	pha                         ; $8864
	jsr MoveObject              ; $8865
	pla                         ; $8868
	tax                         ; $8869
@loc_00_886A:
	inx                         ; $886A
	cpx #$20                    ; $886B
	bne @loc_00_8859            ; $886D
@loc_00_886F:
	lda obj_start               ; $886F
	clc                         ; $8871
	adc #$04                    ; $8872
	cmp #$20                    ; $8874
	bcc UpdateObjects           ; $8876
	sbc #$20                    ; $8878

UpdateObjects:  ; walk the 32 object slots, starting at $91, run each active one
	sta obj_start               ; $887A
	tax                         ; $887C
@loc_00_887D:
	lda obj_active,x            ; $887D
	bpl @loc_00_8888            ; $887F
	txa                         ; $8881
	pha                         ; $8882
	jsr DrawObject              ; $8883
	pla                         ; $8886
	tax                         ; $8887
@loc_00_8888:
	inx                         ; $8888
	cpx #$20                    ; $8889
	bne @loc_00_888F            ; $888B
	ldx #$00                    ; $888D
@loc_00_888F:
	cpx obj_start               ; $888F
	bne @loc_00_887D            ; $8891
	rts                         ; $8893

RunObjectHandler:  ; jmp through ObjectHandlerTable[obj_type,x]
	lda obj_type,x              ; $8894
	asl a                       ; $8897
	tay                         ; $8898
	lda ObjectHandlerTable,y    ; $8899
	sta tmp_ptr25               ; $889C
	lda ObjectHandlerTable+1,y  ; $889E
	sta tmp_ptr25+1             ; $88A1
	jmp (tmp_ptr25)             ; $88A3

DrawObject:  ; obj_type -> metasprite list at $95EB, frame from $05F0,x
	lda obj_y,x                 ; $88A6
	sta draw_y                  ; $88A9
	lda obj_x,x                 ; $88AB
	sta draw_x                  ; $88AE
	lda obj_type,x              ; $88B0
	asl a                       ; $88B3
	tay                         ; $88B4
	lda ObjectFrameLists,y      ; $88B5
	sta tmp_ptr25               ; $88B8
	lda ObjectFrameLists+1,y    ; $88BA
	sta tmp_ptr25+1             ; $88BD
	lda obj_frame,x             ; $88BF
	asl a                       ; $88C2
	tay                         ; $88C3
	lda obj_active,x            ; $88C4
	jmp DrawObjectSprite        ; $88C6

MoveObject:  ; position += velocity (16-bit)
	lda obj_active,x            ; $88C9
	asl a                       ; $88CB
	asl a                       ; $88CC
	bpl @loc_00_88D2            ; $88CD
	jmp @loc_00_8915            ; $88CF
@loc_00_88D2:
	asl a                       ; $88D2
	bmi @loc_00_88FB            ; $88D3
	lda obj_x_frac,x            ; $88D5
	adc obj_dx_lo,x             ; $88D8
	sta obj_x_frac,x            ; $88DB
	lda obj_x,x                 ; $88DE
	adc obj_dx,x                ; $88E1
	sta obj_x,x                 ; $88E4
	clc                         ; $88E7
	adc #$07                    ; $88E8
	cmp #$0E                    ; $88EA
	bcc @loc_00_891C            ; $88EC
	lda obj_y_frac,x            ; $88EE
	clc                         ; $88F1
	adc obj_dy_lo,x             ; $88F2
	sta obj_y_frac,x            ; $88F5
	jmp @loc_00_890C            ; $88F8
@loc_00_88FB:
	lda obj_x,x                 ; $88FB
	adc obj_dx,x                ; $88FE
	sta obj_x,x                 ; $8901
	clc                         ; $8904
	adc #$07                    ; $8905
	cmp #$0E                    ; $8907
	bcc @loc_00_891C            ; $8909
	clc                         ; $890B
@loc_00_890C:
	lda obj_y,x                 ; $890C
	adc obj_dy,x                ; $890F
	sta obj_y,x                 ; $8912
@loc_00_8915:
	lda obj_y,x                 ; $8915
	cmp #$D8                    ; $8918
	bcc @loc_00_891E            ; $891A
@loc_00_891C:
	lsr obj_active,x            ; $891C
@loc_00_891E:
	rts                         ; $891E
	lda eshot_start             ; $891F
	clc                         ; $8921
	adc #$04                    ; $8922
	cmp #$20                    ; $8924
	bcc @loc_00_892A            ; $8926
	sbc #$20                    ; $8928
@loc_00_892A:
	sta eshot_start             ; $892A
	tax                         ; $892C
@loc_00_892D:
	lda paused                  ; $892D
	bne @loc_00_8943            ; $892F
	lda eshot_active,x          ; $8931
	bpl @loc_00_894F            ; $8934
	txa                         ; $8936
	pha                         ; $8937
	jsr UpdateEnemyShot         ; $8938
	pla                         ; $893B
	tax                         ; $893C
	pha                         ; $893D
	jsr MoveEnemyShot           ; $893E
	pla                         ; $8941
	tax                         ; $8942
@loc_00_8943:
	lda eshot_active,x          ; $8943
	bpl @loc_00_894F            ; $8946
	txa                         ; $8948
	pha                         ; $8949
	jsr DrawEnemyShot           ; $894A
	pla                         ; $894D
	tax                         ; $894E
@loc_00_894F:
	inx                         ; $894F
	cpx #$20                    ; $8950
	bne @loc_00_8956            ; $8952
	ldx #$00                    ; $8954
@loc_00_8956:
	cpx eshot_start             ; $8956
	bne @loc_00_892D            ; $8958
	rts                         ; $895A

UpdateEnemyShot:  ; dispatch on $07F0,x
	lda eshot_type,x            ; $895B
	asl a                       ; $895E
	tay                         ; $895F
	lda EnemyShotUpdateTable,y  ; $8960
	sta tmp_ptr25               ; $8963
	lda EnemyShotUpdateTable+1,y; $8965
	sta tmp_ptr25+1             ; $8968
	jmp (tmp_ptr25)             ; $896A
EnemyShotUpdateTable:  ; jump table by eshot_type (0 cycles 4 frames, 1-7 nothing, 8 game-over text timer)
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

DrawEnemyShot:
	lda eshot_y,x               ; $898D
	sta draw_y                  ; $8990
	lda eshot_x,x               ; $8992
	sta draw_x                  ; $8995
	lda eshot_type,x            ; $8997
	asl a                       ; $899A
	tay                         ; $899B
	lda EnemyShotFrameLists,y   ; $899C
	sta tmp_ptr25               ; $899F
	lda EnemyShotFrameLists+1,y ; $89A1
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
	bne @loc_00_89C3            ; $89B5
	lsr eshot_active            ; $89B7
	lda #$00                    ; $89BA
	sta game_cleared            ; $89BC
	lda #$01                    ; $89BF
	sta game_loop_exit          ; $89C1
@loc_00_89C3:
	rts                         ; $89C3

MoveEnemyShot:
	lda eshot_active,x          ; $89C4
	asl a                       ; $89C7
	asl a                       ; $89C8
	bpl @loc_00_89CE            ; $89C9
	jmp @loc_00_8A11            ; $89CB  ; (not seen executing)
@loc_00_89CE:
	asl a                       ; $89CE
	bmi @loc_00_89F7            ; $89CF
	lda eshot_x_frac,x          ; $89D1
	adc eshot_dx_lo,x           ; $89D4
	sta eshot_x_frac,x          ; $89D7
	lda eshot_x,x               ; $89DA
	adc eshot_dx,x              ; $89DD
	sta eshot_x,x               ; $89E0
	clc                         ; $89E3
	adc #$07                    ; $89E4
	cmp #$0E                    ; $89E6
	bcc @loc_00_8A18            ; $89E8
	lda eshot_y_frac,x          ; $89EA
	clc                         ; $89ED
	adc eshot_dy_lo,x           ; $89EE
	sta eshot_y_frac,x          ; $89F1
	jmp @loc_00_8A08            ; $89F4
@loc_00_89F7:
	lda eshot_x,x               ; $89F7  ; (not seen executing)
	adc eshot_dx,x              ; $89FA  ; (not seen executing)
	sta eshot_x,x               ; $89FD  ; (not seen executing)
	clc                         ; $8A00  ; (not seen executing)
	adc #$08                    ; $8A01  ; (not seen executing)
	cmp #$10                    ; $8A03  ; (not seen executing)
	bcc @loc_00_8A18            ; $8A05  ; (not seen executing)
	clc                         ; $8A07  ; (not seen executing)
@loc_00_8A08:
	lda eshot_y,x               ; $8A08
	adc eshot_dy,x              ; $8A0B
	sta eshot_y,x               ; $8A0E
@loc_00_8A11:
	lda eshot_y,x               ; $8A11
	cmp #$D0                    ; $8A14
	bcc @loc_00_8A1B            ; $8A16
@loc_00_8A18:
	lsr eshot_active,x          ; $8A18
@loc_00_8A1B:
	rts                         ; $8A1B
	.byte $18, $7D, $90, $07, $9D, $90, $07, $29, $03, $D0, $03, $4C, $89, $DC, $60; $8A1C unread

DrawObjectSprite:  ; tile/attr offsets from per-palette tables, metasprite ptr from ($25),y
	and #$0F                    ; $8A2B
	tax                         ; $8A2D
	lda SpriteTileBaseByFlags,x ; $8A2E
	sta spr_tile_base           ; $8A31
	lda SpriteAttrAddByFlags,x  ; $8A33
	sta spr_attr_add            ; $8A36
	lda (tmp_ptr25),y           ; $8A38
	sta ptr16                   ; $8A3A
	iny                         ; $8A3C
	lda (tmp_ptr25),y           ; $8A3D
	sta ptr16+1                 ; $8A3F
	jmp DrawMetasprite          ; $8A41
SpriteTileBaseByFlags:  ; flags & $0F -> spr_tile_base: bits 2-3 pick a $40-tile page
	.byte $00, $00, $00                                           ; $8A44 read
	.byte $00                                                     ; $8A47 unread
	.byte $40, $40                                                ; $8A48 read
	.byte $40, $40, $80, $80                                      ; $8A4A unread
	.byte $80, $80                                                ; $8A4E read
	.byte $C0, $C0                                                ; $8A50 unread
	.byte $C0, $C0                                                ; $8A52 read
SpriteAttrAddByFlags:  ; flags & $0F -> spr_attr_add: bits 0-1 pick the palette
	.byte $00, $01, $02                                           ; $8A54 read
	.byte $03                                                     ; $8A57 unread
	.byte $00, $01                                                ; $8A58 read
	.byte $02, $03, $00, $01                                      ; $8A5A unread
	.byte $02, $03                                                ; $8A5E read
	.byte $00, $01                                                ; $8A60 unread
	.byte $02, $03                                                ; $8A62 read

AddObjectDX:  ; obj_dx (16-bit) += A (fraction units)
	clc                         ; $8A64
	adc obj_dx_lo,x             ; $8A65
	sta obj_dx_lo,x             ; $8A68
	bcc @loc_00_8A70            ; $8A6B
	inc obj_dx,x                ; $8A6D
@loc_00_8A70:
	rts                         ; $8A70

SubtractObjectDX:  ; obj_dx (16-bit) -= A
	sta tmpd0                   ; $8A71
	lda obj_dx_lo,x             ; $8A73
	sec                         ; $8A76
	sbc tmpd0                   ; $8A77
	sta obj_dx_lo,x             ; $8A79
	bcs @loc_00_8A81            ; $8A7C
	dec obj_dx,x                ; $8A7E
@loc_00_8A81:
	rts                         ; $8A81

AddObjectDY:  ; obj_dy (16-bit) += A
	clc                         ; $8A82
	adc obj_dy_lo,x             ; $8A83
	sta obj_dy_lo,x             ; $8A86
	bcc @loc_00_8A8E            ; $8A89
	inc obj_dy,x                ; $8A8B
@loc_00_8A8E:
	rts                         ; $8A8E

SubtractObjectDY:
	sta stage_data_bank         ; $8A8F
	lda obj_dy_lo,x             ; $8A91
	sec                         ; $8A94
	sbc stage_data_bank         ; $8A95
	sta obj_dy_lo,x             ; $8A97
	bcs @loc_00_8A9F            ; $8A9A
	dec obj_dy,x                ; $8A9C
@loc_00_8A9F:
	rts                         ; $8A9F
ObjectHandlerTable:  ; 42 object types; several share loc_00_8AF4 or are a bare rts
	.word ObjUpdate_Default, ObjType01_Update, ObjType02_Update, ObjType03_Update, ObjType04_Update, ObjType05_Update, ObjType06_Update, ObjType07_Update
	.word ObjUpdate_Default, ObjUpdate_Default, ObjUpdate_Default, ObjType0B_Update, ObjType0C_Update, ObjType0D_Update, ObjType0E_Update, ObjType0F_Update
	.word ObjType10_Update, ObjUpdate_Default, ObjUpdate_Default, ObjUpdate_Default, ObjUpdate_Default, ObjUpdate_Default, ObjUpdate_Default, ObjUpdate_Default
	.word ObjUpdate_Default, ObjUpdate_Default, ObjUpdate_Default, ObjUpdate_Default, ObjUpdate_Default, ObjUpdate_Default, ObjUpdate_Default, ObjUpdate_Default
	.word ObjType20_Update, ObjType21_Update, ReturnNoOp, ReturnNoOp, ReturnNoOp, ObjType25_Update, ObjType26_Update, ObjType27_Update
	.word ObjType28_Update, ObjType29_Update

ObjUpdate_Default:  ; object types with no behaviour of their own
	lda #$33                    ; $8AF4
	jsr AnimateObject           ; $8AF6
	ldy obj_phase,x             ; $8AF9
	beq @loc_00_8B16            ; $8AFC
	dey                         ; $8AFE
	beq @loc_00_8B26            ; $8AFF
	lda obj_y,x                 ; $8B01
	sec                         ; $8B04
	sbc obj_angle,x             ; $8B05
	bne @loc_00_8B11            ; $8B08
	sta obj_dx,x                ; $8B0A
	dec obj_phase,x             ; $8B0D
	rts                         ; $8B10
@loc_00_8B11:
	lda #$40                    ; $8B11
	jmp AddObjectDY             ; $8B13
@loc_00_8B16:
	inc obj_phase,x             ; $8B16
	lda obj_x,x                 ; $8B19
	bmi @loc_00_8B22            ; $8B1C
	dec obj_work,x              ; $8B1E
	rts                         ; $8B21
@loc_00_8B22:
	inc obj_work,x              ; $8B22
	rts                         ; $8B25
@loc_00_8B26:
	lda obj_y,x                 ; $8B26
	cmp #$40                    ; $8B29
	beq @loc_00_8B31            ; $8B2B
	cmp #$A0                    ; $8B2D
	bne @loc_00_8B48            ; $8B2F
@loc_00_8B31:
	sta obj_angle,x             ; $8B31
	inc obj_phase,x             ; $8B34
	lda #$FC                    ; $8B37
	sta obj_dy,x                ; $8B39
	lda #$00                    ; $8B3C
	sec                         ; $8B3E
	sbc obj_work,x              ; $8B3F
	sta obj_work,x              ; $8B42
	sta obj_dx,x                ; $8B45
@loc_00_8B48:
	rts                         ; $8B48

AnimateObject:  ; A = $NM: frames 0..N, M+1 ticks each ($0710 timer, $05F0 frame); Z set on reaching frame N
	pha                         ; $8B49
	lsr a                       ; $8B4A
	lsr a                       ; $8B4B
	lsr a                       ; $8B4C
	lsr a                       ; $8B4D
	sta tmpd0                   ; $8B4E
	pla                         ; $8B50
	and #$0F                    ; $8B51
	sec                         ; $8B53
	sbc obj_anim_timer,x        ; $8B54
	bne @loc_00_8B73            ; $8B57
	sta obj_anim_timer,x        ; $8B59
	lda tmpd0                   ; $8B5C
	sec                         ; $8B5E
	sbc obj_frame,x             ; $8B5F
	bne @loc_00_8B6A            ; $8B62
	sta obj_frame,x             ; $8B64
	lda #$01                    ; $8B67
	rts                         ; $8B69
@loc_00_8B6A:
	inc obj_frame,x             ; $8B6A
	lda obj_frame,x             ; $8B6D
	cmp tmpd0                   ; $8B70
	rts                         ; $8B72
@loc_00_8B73:
	inc obj_anim_timer,x        ; $8B73
	rts                         ; $8B76

ObjType01_Update:
	lda #$34                    ; $8B77
	jsr AnimateObject           ; $8B79
	lda obj_dx,x                ; $8B7C
	bne @loc_00_8B9E            ; $8B7F
	lda obj_y,x                 ; $8B81
	cmp #$A0                    ; $8B84
	bcc @loc_00_8B9E            ; $8B86
	lda #$00                    ; $8B88
	sec                         ; $8B8A
	sbc obj_dy,x                ; $8B8B
	sta obj_dy,x                ; $8B8E
	ldy obj_x,x                 ; $8B91
	bpl @loc_00_8B9B            ; $8B94
	eor #$FF                    ; $8B96
	clc                         ; $8B98
	adc #$01                    ; $8B99
@loc_00_8B9B:
	sta obj_dx,x                ; $8B9B
@loc_00_8B9E:
	rts                         ; $8B9E

ObjType02_Update:
	lda #$34                    ; $8B9F
	jsr AnimateObject           ; $8BA1
	lda obj_dx,x                ; $8BA4
	bne @loc_00_8BA9            ; $8BA7
@loc_00_8BA9:
	rts                         ; $8BA9

ObjType03_Update:
	lda obj_dx,x                ; $8BAA
	beq @loc_00_8BCE            ; $8BAD
	lda #$71                    ; $8BAF
	jsr AnimateObject           ; $8BB1
	inc obj_work,x              ; $8BB4
	lda obj_work,x              ; $8BB7
	and #$1F                    ; $8BBA
	bne @loc_00_8BC1            ; $8BBC
	jsr EnemyFireAtPlayer       ; $8BBE
@loc_00_8BC1:
	lda #$20                    ; $8BC1
	ldy obj_dx,x                ; $8BC3
	bmi @loc_00_8BCB            ; $8BC6
	jmp AddObjectDX             ; $8BC8
@loc_00_8BCB:
	jmp SubtractObjectDX        ; $8BCB
@loc_00_8BCE:
	lda obj_x,x                 ; $8BCE
	bmi @loc_00_8BD7            ; $8BD1
	inc obj_dx,x                ; $8BD3
	rts                         ; $8BD6
@loc_00_8BD7:
	dec obj_dx,x                ; $8BD7

EnemyFireAtPlayerDone:  ; shared rts (no free shot slots / zero vector)
	rts                         ; $8BDA

EnemyFireAtPlayer:
	lda #$03                    ; $8BDB
	jsr ListFreeShotSlots       ; $8BDD
	bmi EnemyFireAtPlayerDone   ; $8BE0
	lda #$00                    ; $8BE2
	jsr VectorToPlayer          ; $8BE4
	beq EnemyFireAtPlayerDone   ; $8BE7
	lda tmp_ptr25               ; $8BE9
	sta tmp29                   ; $8BEB
	lda tmp_ptr25+1             ; $8BED
	sta tmp29+1                 ; $8BEF
	lda tmp_ptr27               ; $8BF1
	sta tmp_ptr2b               ; $8BF3
	lda tmp_ptr27+1             ; $8BF5
	sta tmp_ptr2b+1             ; $8BF7
	jsr HalveVector             ; $8BF9
	jsr HalveVector             ; $8BFC
	ldy free_slot_1             ; $8BFF
	jsr SetShotVelocity         ; $8C02
	jsr SetShotPositionFromObject; $8C05
	ldy free_slot_2             ; $8C08
	lda tmp_ptr25               ; $8C0B
	clc                         ; $8C0D
	adc tmp_ptr2b               ; $8C0E
	sta eshot_dx_lo,y           ; $8C10
	lda tmp_ptr25+1             ; $8C13
	adc tmp_ptr2b+1             ; $8C15
	sta eshot_dx,y              ; $8C17
	lda tmp_ptr27               ; $8C1A
	sec                         ; $8C1C
	sbc tmp29                   ; $8C1D
	sta eshot_dy_lo,y           ; $8C1F
	lda tmp_ptr27+1             ; $8C22
	sbc tmp29+1                 ; $8C24
	sta eshot_dy,y              ; $8C26
	jsr SetShotPositionFromObject; $8C29
	ldy free_slot_3             ; $8C2C
	lda tmp_ptr25               ; $8C2F
	sec                         ; $8C31
	sbc tmp_ptr2b               ; $8C32
	sta eshot_dx_lo,y           ; $8C34
	lda tmp_ptr25+1             ; $8C37
	sbc tmp_ptr2b+1             ; $8C39
	sta eshot_dx,y              ; $8C3B
	lda tmp_ptr27               ; $8C3E
	clc                         ; $8C40
	adc tmp29                   ; $8C41
	sta eshot_dy_lo,y           ; $8C43
	lda tmp_ptr27+1             ; $8C46
	adc tmp29+1                 ; $8C48
	sta eshot_dy,y              ; $8C4A
	jsr SetShotPositionFromObject; $8C4D
	rts                         ; $8C50

HalveVector:  ; ($29/$2A, $2B/$2C) /= 2, signed
	lda tmp29+1                 ; $8C51
	cmp #$80                    ; $8C53
	ror tmp29+1                 ; $8C55
	ror tmp29                   ; $8C57
	lda tmp_ptr2b+1             ; $8C59
	cmp #$80                    ; $8C5B
	ror tmp_ptr2b+1             ; $8C5D
	ror tmp_ptr2b               ; $8C5F
	rts                         ; $8C61

VectorToPlayer:  ; player position - object position -> $25-$28
	sta tmpd0                   ; $8C62
	lda player_y                ; $8C64
	sec                         ; $8C67
	sbc obj_y,x                 ; $8C68
	sta tmp_ptr27               ; $8C6B
	lda #$00                    ; $8C6D
	sbc #$00                    ; $8C6F
	sta tmp_ptr27+1             ; $8C71
	lda player_x                ; $8C73
	sec                         ; $8C76
	sbc obj_x,x                 ; $8C77
	sta tmp_ptr25               ; $8C7A
	lda #$00                    ; $8C7C
	sbc #$00                    ; $8C7E
	sta tmp_ptr25+1             ; $8C80
	ora tmp_ptr25               ; $8C82
	ora tmp_ptr27               ; $8C84
	ora tmp_ptr27+1             ; $8C86
	bne @loc_00_8C8B            ; $8C88
	rts                         ; $8C8A  ; (not seen executing)
@loc_00_8C8B:
	asl tmp_ptr25               ; $8C8B
	rol tmp_ptr25+1             ; $8C8D
	asl tmp_ptr27               ; $8C8F
	rol tmp_ptr27+1             ; $8C91
	lda tmp_ptr25+1             ; $8C93
	sec                         ; $8C95
	sbc #$01                    ; $8C96
	cmp #$FE                    ; $8C98
	bcc @loc_00_8CA5            ; $8C9A
	lda tmp_ptr27+1             ; $8C9C
	sec                         ; $8C9E
	sbc #$01                    ; $8C9F
	cmp #$FE                    ; $8CA1
	bcs @loc_00_8C8B            ; $8CA3
@loc_00_8CA5:
	asl tmp_ptr25               ; $8CA5
	rol tmp_ptr25+1             ; $8CA7
	asl tmp_ptr27               ; $8CA9
	rol tmp_ptr27+1             ; $8CAB
	dec tmpd0                   ; $8CAD
	bpl @loc_00_8CA5            ; $8CAF
	lda #$01                    ; $8CB1
	rts                         ; $8CB3

ObjType20_Update:
	lda #$41                    ; $8CB4
	jsr AnimateObject           ; $8CB6
	bne @loc_00_8CC0            ; $8CB9
	lsr obj_active,x            ; $8CBB
	jmp StageTimer0_Done        ; $8CBD
@loc_00_8CC0:
	rts                         ; $8CC0
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8CC1 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8CD1 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8CE1 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $8CF1 unread

DeactivateObject:  ; lsr obj_active,x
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
	lda #$00                    ; $8D48
	sta item_onscreen           ; $8D4A
	sta obj_active,x            ; $8D4D
	rts                         ; $8D4F

ObjType27_Update:
	lda frame_tick              ; $8D50
	and #$3F                    ; $8D52
	bne @loc_00_8D5B            ; $8D54
	lda #$41                    ; $8D56
	jsr AnimateObject           ; $8D58
@loc_00_8D5B:
	jmp ObjType26_Update        ; $8D5B
	.byte $40, $40, $30, $30, $30, $30, $40, $40                  ; $8D5E unread

ObjType26_Update:
	lda obj_x,x                 ; $8D66
	cmp obj_work,x              ; $8D69
	lda #$10                    ; $8D6C
	bcs @loc_00_8D73            ; $8D6E
	jmp AddObjectDX             ; $8D70
@loc_00_8D73:
	jmp SubtractObjectDX        ; $8D73

ObjType04_Update:
	lda obj_phase,x             ; $8D76
	bne @loc_00_8D8D            ; $8D79
	inc obj_phase,x             ; $8D7B
	lda obj_x,x                 ; $8D7E
	bmi @loc_00_8D88            ; $8D81
	lda #$00                    ; $8D83
	jmp @loc_00_8D88            ; $8D85
@loc_00_8D88:
	lda #$01                    ; $8D88
	sta obj_frame,x             ; $8D8A
@loc_00_8D8D:
	lda obj_x,x                 ; $8D8D
	cmp #$80                    ; $8D90
	bcs @loc_00_8D9E            ; $8D92
	lda #$20                    ; $8D94
	jsr AddObjectDX             ; $8D96
	lda #$00                    ; $8D99
	jmp @loc_00_8DA5            ; $8D9B
@loc_00_8D9E:
	lda #$20                    ; $8D9E
	jsr SubtractObjectDX        ; $8DA0
	lda #$01                    ; $8DA3
@loc_00_8DA5:
	sta obj_frame,x             ; $8DA5
	rts                         ; $8DA8

ObjType05_Update:
	lda obj_y,x                 ; $8DA9
	cmp #$30                    ; $8DAC
	bcc @loc_00_8DB5            ; $8DAE
	lda #$20                    ; $8DB0
	jsr AddObjectDY             ; $8DB2
@loc_00_8DB5:
	rts                         ; $8DB5

ObjType06_Update:
	inc obj_work,x              ; $8DB6
	lda obj_work,x              ; $8DB9
	and #$07                    ; $8DBC
	bne @loc_00_8DEA            ; $8DBE
	lda obj_dx,x                ; $8DC0
	cmp #$80                    ; $8DC3
	ror obj_dx,x                ; $8DC5
	ror obj_dx_lo,x             ; $8DC8
	lda obj_dy,x                ; $8DCB
	cmp #$80                    ; $8DCE
	ror obj_dy,x                ; $8DD0
	ror obj_dy_lo,x             ; $8DD3
	dec obj_angle,x             ; $8DD6
	bne @loc_00_8DEA            ; $8DD9
	lda #$01                    ; $8DDB
	jsr VectorToPlayer          ; $8DDD
	beq @loc_00_8DEA            ; $8DE0
	jsr SetObjectVelocityFromVector; $8DE2
	lda #$08                    ; $8DE5
	sta obj_angle,x             ; $8DE7
@loc_00_8DEA:
	lda #$33                    ; $8DEA
	jmp AnimateObject           ; $8DEC

ObjType07_Update:
	dec obj_work,x              ; $8DEF
	bne @loc_00_8DF6            ; $8DF2
	lsr obj_active,x            ; $8DF4
@loc_00_8DF6:
	rts                         ; $8DF6

ObjType0B_Update:
	ldy obj_phase,x             ; $8DF7
	beq @loc_00_8E03            ; $8DFA
	dey                         ; $8DFC
	beq @loc_00_8E14            ; $8DFD
	jsr ObjType0B_ExitSideways  ; $8DFF
	rts                         ; $8E02
@loc_00_8E03:
	lda obj_y,x                 ; $8E03
	cmp player_y                ; $8E06
	bcc @loc_00_8E13            ; $8E09
	lda #$00                    ; $8E0B
	sta obj_dy,x                ; $8E0D
	inc obj_phase,x             ; $8E10
@loc_00_8E13:
	rts                         ; $8E13
@loc_00_8E14:
	inc obj_work,x              ; $8E14
	lda obj_work,x              ; $8E17
	cmp #$80                    ; $8E1A
	bcc @loc_00_8E27            ; $8E1C
	lda #$00                    ; $8E1E
	sta obj_work,x              ; $8E20
	inc obj_phase,x             ; $8E23
	rts                         ; $8E26
@loc_00_8E27:
	jsr ObjType0B_AimAtPlayer   ; $8E27
	lda frame_tick              ; $8E2A
	and #$0F                    ; $8E2C
	bne @loc_00_8E54            ; $8E2E
	ldy #$02                    ; $8E30
	lda obj_angle,x             ; $8E32
	jsr ComputeVelocity         ; $8E35
	jsr FindFreeShotSlot        ; $8E38
	bmi @loc_00_8E54            ; $8E3B
	jsr SetShotPositionFromObject; $8E3D
	lda tmp_ptr25               ; $8E40
	sta eshot_dx_lo,y           ; $8E42
	lda tmp_ptr25+1             ; $8E45
	sta eshot_dx,y              ; $8E47
	lda tmp_ptr27               ; $8E4A
	sta eshot_dy_lo,y           ; $8E4C
	lda tmp_ptr27+1             ; $8E4F
	sta eshot_dy,y              ; $8E51
@loc_00_8E54:
	rts                         ; $8E54

ObjType0B_ExitSideways:  ; dx = -2 if on the left half, +2 if on the right half
	lda obj_x,x                 ; $8E55
	bmi @loc_00_8E60            ; $8E58
	lda #$FE                    ; $8E5A
	sta obj_dx,x                ; $8E5C
	rts                         ; $8E5F
@loc_00_8E60:
	lda #$02                    ; $8E60
	sta obj_dx,x                ; $8E62
	rts                         ; $8E65

ObjType0B_AimAtPlayer:  ; every 8 frames turn $0790 towards the player (step $10), frame = 8-way direction
	lda frame_tick              ; $8E66
	and #$07                    ; $8E68
	bne @loc_00_8E7D            ; $8E6A
	lda #$10                    ; $8E6C
	jsr TurnObjectTowardsPlayer ; $8E6E
	lda obj_angle,x             ; $8E71
	and #$7F                    ; $8E74
	lsr a                       ; $8E76
	lsr a                       ; $8E77
	lsr a                       ; $8E78
	lsr a                       ; $8E79
	sta obj_frame,x             ; $8E7A
@loc_00_8E7D:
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
ObjType0C_PhaseTable:  ; jump table by obj_phase
	.word ObjType0C_Phase0, ObjType0C_Phase1, ObjType0C_Phase2, ObjType0C_Phase3

ObjType0C_Phase0:
	lda obj_y,x                 ; $8E98
	cmp #$80                    ; $8E9B
	bcc ObjType0C_Return        ; $8E9D
	lda #$00                    ; $8E9F
	sta obj_dy,x                ; $8EA1

ObjType0C_NextPhase:  ; inc obj_phase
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

ObjType0C_Return:  ; shared rts
	rts                         ; $8EBE

ObjType0C_Phase3:
	lda #$FD                    ; $8EBF
	sta obj_dy,x                ; $8EC1
	rts                         ; $8EC4

ObjType0D_Update:
	lda obj_frame,x             ; $8EC5
	cmp #$04                    ; $8EC8
	beq @loc_00_8ED0            ; $8ECA
	jsr ObjType0D_UpdateSidePart; $8ECC
	rts                         ; $8ECF
@loc_00_8ED0:
	lda obj_phase,x             ; $8ED0
	asl a                       ; $8ED3
	tay                         ; $8ED4
	lda ObjType0D_PhaseTable,y  ; $8ED5
	sta tmp_ptr27               ; $8ED8
	lda ObjType0D_PhaseTable+1,y; $8EDA
	sta tmp_ptr27+1             ; $8EDD
	jmp (tmp_ptr27)             ; $8EDF
ObjType0D_PhaseTable:  ; boss 1 (SpawnBoss1) body, jump table by obj_phase
	.word ObjType0D_Phase0, ObjType0D_Phase1, ObjType0D_Phase2, ObjType0D_Phase3

ObjType0D_UpdateSidePart:  ; boss 1 side parts (frame != 4): stick to the body, flap frame +-1 every 16 frames
	jsr ObjType0D_FollowBody    ; $8EEA
	lda frame_tick              ; $8EED
	and #$0F                    ; $8EEF
	beq @loc_00_8EF4            ; $8EF1
	rts                         ; $8EF3
@loc_00_8EF4:
	lda obj_work,x              ; $8EF4
	eor #$01                    ; $8EF7
	sta obj_work,x              ; $8EF9
	tay                         ; $8EFC
	lda ObjType0D_SidePartFrameStep,y; $8EFD
	clc                         ; $8F00
	adc obj_frame,x             ; $8F01
	sta obj_frame,x             ; $8F04
	rts                         ; $8F07
ObjType0D_SidePartFrameStep:  ; -1, +1
	.byte $FF, $01                                                ; $8F08 read

ObjType0D_FollowBody:  ; part position = body (slot $1F) +-$18 x, +$18 y (frames 0-1 left, 2-3 right)
	lda obj_frame,x             ; $8F0A
	cmp #$02                    ; $8F0D
	bcs @loc_00_8F24            ; $8F0F
	lda boss_x                  ; $8F11
	sec                         ; $8F14
	sbc #$18                    ; $8F15
	sta obj_x,x                 ; $8F17
	lda boss_y                  ; $8F1A
	clc                         ; $8F1D
	adc #$18                    ; $8F1E
	sta obj_y,x                 ; $8F20
	rts                         ; $8F23
@loc_00_8F24:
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
	jsr MakeObjectInvulnerable  ; $8F37
	lda obj_y,x                 ; $8F3A
	cmp #$A0                    ; $8F3D
	bcc @loc_00_8F4D            ; $8F3F
	inc obj_phase,x             ; $8F41
	lda #$00                    ; $8F44
	sta obj_dy_lo,x             ; $8F46
	sta obj_dy,x                ; $8F49
	rts                         ; $8F4C
@loc_00_8F4D:
	lda #$20                    ; $8F4D
	jsr AddObjectDY             ; $8F4F
	rts                         ; $8F52

ObjType0D_Phase1:
	lda obj_y,x                 ; $8F53
	cmp #$30                    ; $8F56
	bcs ObjType0D_AccelUp       ; $8F58

ObjType0D_StopAndNextPhase:  ; make shootable again, next phase, dy = 0
	jsr MakeObjectVulnerable    ; $8F5A
	inc obj_phase,x             ; $8F5D
	lda #$00                    ; $8F60
	sta obj_dy_lo,x             ; $8F62
	sta obj_dy,x                ; $8F65
	rts                         ; $8F68

ObjType0D_AccelUp:  ; obj_dy -= $10 (rising)
	lda #$10                    ; $8F69
	jsr SubtractObjectDY        ; $8F6B
	rts                         ; $8F6E

ObjType0D_Phase2:
	inc obj_anim_timer,x        ; $8F6F
	lda obj_anim_timer,x        ; $8F72
	cmp #$F0                    ; $8F75
	bne @loc_00_8F7C            ; $8F77
	jmp ObjType0D_StopAndNextPhase; $8F79
@loc_00_8F7C:
	jsr ObjType0D_SweepX        ; $8F7C
	jsr ObjType0D_FireEvery32   ; $8F7F
	rts                         ; $8F82

ObjType0D_FireEvery32:  ; every 32 frames FireAimedFiveWaySpread
	lda frame_tick              ; $8F83
	and #$1F                    ; $8F85
	beq @loc_00_8F8A            ; $8F87
	rts                         ; $8F89
@loc_00_8F8A:
	jmp FireAimedFiveWaySpread  ; $8F8A

ObjType0D_SweepX:  ; 1 px/frame between x=$20 and $E0, $0770 = direction
	lda obj_work,x              ; $8F8D
	beq @loc_00_8FA6            ; $8F90
	lda obj_x,x                 ; $8F92
	cmp #$E0                    ; $8F95
	beq @loc_00_8FA0            ; $8F97
	clc                         ; $8F99
	adc #$01                    ; $8F9A
	sta obj_x,x                 ; $8F9C
	rts                         ; $8F9F
@loc_00_8FA0:
	lda #$00                    ; $8FA0
	sta obj_work,x              ; $8FA2
	rts                         ; $8FA5
@loc_00_8FA6:
	lda obj_x,x                 ; $8FA6
	cmp #$20                    ; $8FA9
	beq @loc_00_8FB4            ; $8FAB
	sec                         ; $8FAD
	sbc #$01                    ; $8FAE
	sta obj_x,x                 ; $8FB0
	rts                         ; $8FB3
@loc_00_8FB4:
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
ObjType0E_PhaseTable:  ; boss 2 (SpawnBoss2), jump table by obj_phase
	.word ObjType0E_Phase0, ObjType0E_Phase1

ObjType0E_Phase0:
	lda obj_y,x                 ; $8FD6
	cmp #$50                    ; $8FD9
	bcc @loc_00_8FEF            ; $8FDB
	inc obj_phase,x             ; $8FDD
	lda #$00                    ; $8FE0
	sta obj_dy_lo,x             ; $8FE2
	sta obj_dy,x                ; $8FE5
	lda obj_angle,x             ; $8FE8
	sta obj_anim_timer,x        ; $8FEB
	rts                         ; $8FEE
@loc_00_8FEF:
	lda #$20                    ; $8FEF
	jsr AddObjectDY             ; $8FF1
	rts                         ; $8FF4

ObjType0E_Phase1:
	jsr ObjType0E_FireSixWayRing; $8FF5
	lda obj_work,x              ; $8FF8
	beq @loc_01_9003            ; $8FFB
	inc obj_angle,x             ; $8FFD

; ROM chunk $01  file offset $01010-$0200F  mapped at $9000-$9FFF
; switchable 4K bank (paged into $8000-$9FFF through $4040/$4041)
; coverage: 1394 code bytes (1325 seen executing), 2129 data bytes read, 0 gfx, 573 never touched

	jmp @loc_01_9006            ; $9000
@loc_01_9003:
	dec obj_angle,x             ; $9003
@loc_01_9006:
	lda obj_angle,x             ; $9006
	asl a                       ; $9009
	cmp obj_anim_timer,x        ; $900A
	bne @loc_01_902B            ; $900D
	lda obj_work,x              ; $900F
	eor #$01                    ; $9012
	sta obj_work,x              ; $9014
	beq @loc_01_9022            ; $9017
	lda #$00                    ; $9019
	sta obj_angle,x             ; $901B
	sta obj_anim_timer,x        ; $901E
	rts                         ; $9021
@loc_01_9022:
	lda #$00                    ; $9022
	sta obj_angle,x             ; $9024
	sta obj_anim_timer,x        ; $9027
	rts                         ; $902A
@loc_01_902B:
	ldy #$02                    ; $902B
	jsr SetObjectVelocityFromAngle; $902D
	rts                         ; $9030

ObjType0E_FireSixWayRing:  ; every 64 frames: 6 shots, angles 0,$14,$2B,$40,$54,$68, each from its own gun offset
	lda frame_tick              ; $9031
	and #$3F                    ; $9033
	beq @loc_01_9038            ; $9035
	rts                         ; $9037
@loc_01_9038:
	lda #$06                    ; $9038
	jsr ListFreeShotSlots       ; $903A
	bpl @loc_01_9040            ; $903D
	rts                         ; $903F  ; (not seen executing)
@loc_01_9040:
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

ObjType0E_GunPosition:  ; A = gun 0-5 -> $12/$13 = object position + ObjType0E_GunOffsets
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
ObjType0E_GunOffsets:  ; 6 (dx,dy) pairs; this label = the dx bytes
	.byte $00                                                     ; $90CA read
ObjType0E_GunOffsetsY:  ; the dy bytes of the same pairs
	.byte $20, $18, $10, $18, $E8, $00, $E8, $E8, $F0, $EC, $10   ; $90CB read

SpawnShotAtPoint:  ; SetShotVelocity, position from $12/$13, InitShot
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
ObjType0F_PhaseTable:  ; boss 3 (SpawnBoss3), jump table by obj_phase
	.word ObjType0F_Phase0, ObjType0F_Phase1, ObjType0F_Phase2, ObjType0F_Phase3

ObjType0F_Phase0:
	jmp ObjType0D_Phase0        ; $9101

ObjType0F_Phase1:
	jmp ObjType0D_Phase1        ; $9104

ObjType0F_Phase2:
	inc obj_work,x              ; $9107
	lda obj_work,x              ; $910A
	cmp #$F0                    ; $910D
	bne @loc_01_9115            ; $910F
	inc obj_phase,x             ; $9111
	rts                         ; $9114
@loc_01_9115:
	lda frame_tick              ; $9115
	and #$1F                    ; $9117
	beq FireAimedFiveWaySpread  ; $9119
	rts                         ; $911B

FireAimedFiveWaySpread:  ; turn $0790 towards the player (step 8), 5 shots at angle, +-2, +-4 (bosses 1 and 3)
	lda #$05                    ; $911C
	jsr ListFreeShotSlots       ; $911E
	bpl @loc_01_9124            ; $9121
	rts                         ; $9123  ; (not seen executing)
@loc_01_9124:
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
	bne @loc_01_919B            ; $9193
	lda #$00                    ; $9195
	sta obj_phase,x             ; $9197
	rts                         ; $919A
@loc_01_919B:
	lda frame_tick              ; $919B
	and #$03                    ; $919D
	beq @loc_01_91A2            ; $919F
	rts                         ; $91A1
@loc_01_91A2:
	lda #$03                    ; $91A2
	jsr ListFreeShotSlots       ; $91A4
	bpl @loc_01_91AA            ; $91A7
	rts                         ; $91A9
@loc_01_91AA:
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

SpawnFallingShotAtPoint:  ; shot y at $12/$13 falling straight down (eshot type 3)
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

ObjType0F_GunPosition:  ; A = gun 0-2 -> $12/$13 = object position + offset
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
ObjType0F_GunOffsetX:  ; interleaved with the dy bytes: -24, 0, +24
	.byte $E8                                                     ; $9207 read
ObjType0F_GunOffsetY:  ; +16, 0, +16
	.byte $10, $00, $00, $18, $10                                 ; $9208 read

InitFallingShot:  ; eshot active $8F, type 3, dy = 4, frame/fractions/timer cleared
	lda #$8F                    ; $920D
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
ObjType10_PhaseTable:  ; boss 4 (SpawnBoss4), jump table by obj_phase
	.word ObjType10_Phase0, ObjType10_Phase1, ObjType10_Phase2, ObjType10_Phase3, ObjType10_Phase4

ObjType10_Phase0:
	lda obj_y,x                 ; $9247
	cmp #$80                    ; $924A
	bcc @loc_01_9259            ; $924C
	inc obj_phase,x             ; $924E
	ldy #$01                    ; $9251
	lda #$50                    ; $9253
	jsr SetObjectVelocity       ; $9255
	rts                         ; $9258
@loc_01_9259:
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

ObjType10_RiseFiring:  ; phase 1 not yet at the top: keep firing the ring
	jsr FireEightWayRing        ; $927B
	rts                         ; $927E

ObjType10_Phase2:
	lda obj_x,x                 ; $927F
	cmp #$C0                    ; $9282
	bcc @loc_01_9291            ; $9284
	inc obj_phase,x             ; $9286
	ldy #$01                    ; $9289
	lda #$70                    ; $928B
	jsr SetObjectVelocity       ; $928D
	rts                         ; $9290
@loc_01_9291:
	lda #$20                    ; $9291
	jsr AddObjectDX             ; $9293
	jsr FireEightWayRing        ; $9296
	rts                         ; $9299

ObjType10_Phase3:
	lda obj_y,x                 ; $929A
	cmp #$80                    ; $929D
	bcc @loc_01_92A8            ; $929F
	inc obj_phase,x             ; $92A1
	jsr StopObject              ; $92A4
	rts                         ; $92A7
@loc_01_92A8:
	jsr FireEightWayRing        ; $92A8
	rts                         ; $92AB

ObjType10_Phase4:
	jsr MakeObjectInvulnerable  ; $92AC
	lda obj_y,x                 ; $92AF
	cmp #$30                    ; $92B2
	bcs @loc_01_92C5            ; $92B4
	jsr MakeObjectVulnerable    ; $92B6
	lda #$00                    ; $92B9
	sta obj_phase,x             ; $92BB
	sta obj_dy_lo,x             ; $92BE
	sta obj_dy,x                ; $92C1
	rts                         ; $92C4
@loc_01_92C5:
	lda #$08                    ; $92C5
	jsr SubtractObjectDY        ; $92C7
	jsr FindFreeShotSlot        ; $92CA
	bpl @loc_01_92D0            ; $92CD
	rts                         ; $92CF  ; (not seen executing)
@loc_01_92D0:
	lda #$00                    ; $92D0
	lda obj_x,x                 ; $92D2
	sta tmp_ptr12               ; $92D5
	lda obj_y,x                 ; $92D7
	clc                         ; $92DA
	adc #$20                    ; $92DB
	sta tmp_ptr12+1             ; $92DD
	jsr SpawnFallingShotAtPoint ; $92DF
	rts                         ; $92E2

FireEightWayRing:  ; every 64 frames: 8 shots at angles 0,$10..$70 (full circle = $80)
	lda frame_tick              ; $92E3
	and #$3F                    ; $92E5
	beq @loc_01_92EA            ; $92E7
	rts                         ; $92E9
@loc_01_92EA:
	lda #$08                    ; $92EA
	jsr ListFreeShotSlots       ; $92EC
	bpl @loc_01_92F2            ; $92EF
	rts                         ; $92F1  ; (not seen executing)
@loc_01_92F2:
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
	beq @loc_01_9392            ; $9387
	clc                         ; $9389
	adc obj_angle,x             ; $938A
	sta obj_angle,x             ; $938D
	clc                         ; $9390
	rts                         ; $9391
@loc_01_9392:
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
	bne @loc_01_93B5            ; $93AF
	lda tmp29                   ; $93B1
	cmp tmp_ptr2b               ; $93B3
@loc_01_93B5:
	beq @loc_01_93BC            ; $93B5
	bcs @loc_01_93BC            ; $93B7
	jmp @loc_01_93DD            ; $93B9
@loc_01_93BC:
	lda tmp2f                   ; $93BC
	clc                         ; $93BE
	adc tmp34                   ; $93BF
	jsr DistSqToPlayerAtAngle   ; $93C1
	lda tmp29+1                 ; $93C4
	cmp tmp_ptr2b+1             ; $93C6
	bne @loc_01_93CE            ; $93C8
	lda tmp29                   ; $93CA
	cmp tmp_ptr2b               ; $93CC
@loc_01_93CE:
	beq @loc_01_93D2            ; $93CE
	bcc @loc_01_93D7            ; $93D0
@loc_01_93D2:
	pla                         ; $93D2
	tax                         ; $93D3
	lda #$00                    ; $93D4
	rts                         ; $93D6
@loc_01_93D7:
	pla                         ; $93D7
	tax                         ; $93D8
	lda tmp34                   ; $93D9
	clc                         ; $93DB
	rts                         ; $93DC
@loc_01_93DD:
	pla                         ; $93DD
	tax                         ; $93DE
	lda #$00                    ; $93DF
	sec                         ; $93E1
	sbc tmp34                   ; $93E2
	sec                         ; $93E4
	rts                         ; $93E5

DistSqToPlayerAtAngle:  ; squared distance/2 from ($2D,$2E)+unit(A) to the player -> $29/$2A
	jsr AngleToVelocity         ; $93E6
	lda spawn_block_ptr         ; $93E9
	clc                         ; $93EB
	adc tmp_ptr25+1             ; $93EC
	sec                         ; $93EE
	sbc player_x                ; $93EF
	bcs @loc_01_93F9            ; $93F2
	eor #$FF                    ; $93F4
	clc                         ; $93F6
	adc #$01                    ; $93F7
@loc_01_93F9:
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
	bcs @loc_01_9414            ; $940D
	eor #$FF                    ; $940F
	clc                         ; $9411
	adc #$01                    ; $9412
@loc_01_9414:
	jsr SquareHalf              ; $9414
	clc                         ; $9417
	lda tmp29                   ; $9418
	adc tmp_ptr25               ; $941A
	sta tmp29                   ; $941C
	lda tmp29+1                 ; $941E
	adc tmp_ptr25+1             ; $9420
	sta tmp29+1                 ; $9422
	rts                         ; $9424

Unref_01_9425:
	sta tmp34                   ; $9425  ; (not seen executing)
	lda eshot_x,x               ; $9427  ; (not seen executing)
	sta spawn_block_ptr         ; $942A  ; (not seen executing)
	lda eshot_y,x               ; $942C  ; (not seen executing)
	sta spawn_block_ptr+1       ; $942F  ; (not seen executing)
	lda eshot_timer,x           ; $9431  ; (not seen executing)
	sta tmp2f                   ; $9434  ; (not seen executing)
	jsr ChooseTurnTowardsPlayer ; $9436  ; (not seen executing)
	beq @loc_01_9444            ; $9439  ; (not seen executing)
	clc                         ; $943B  ; (not seen executing)
	adc eshot_timer,x           ; $943C  ; (not seen executing)
	sta eshot_timer,x           ; $943F  ; (not seen executing)
	clc                         ; $9442  ; (not seen executing)
	rts                         ; $9443  ; (not seen executing)
@loc_01_9444:
	sec                         ; $9444  ; (not seen executing)
	rts                         ; $9445  ; (not seen executing)

SquareHalf:  ; $25/$26 = A*A/2
	sty tmpd1                   ; $9446
	sta tmpd0                   ; $9448
	sta tmp_ptr25+1             ; $944A
	lda #$00                    ; $944C
	ldy #$07                    ; $944E
@loc_01_9450:
	asl a                       ; $9450
	rol tmp_ptr25+1             ; $9451
	bcc @loc_01_945C            ; $9453
	clc                         ; $9455
	adc tmpd0                   ; $9456
	bcc @loc_01_945C            ; $9458
	inc tmp_ptr25+1             ; $945A
@loc_01_945C:
	dey                         ; $945C
	bpl @loc_01_9450            ; $945D
	lsr tmp_ptr25+1             ; $945F
	ror a                       ; $9461
	sta tmp_ptr25               ; $9462
	ldy tmpd1                   ; $9464
	rts                         ; $9466

Unref_01_9467:
	lda obj_angle,x             ; $9467  ; (not seen executing)
	clc                         ; $946A  ; (not seen executing)
	adc #$08                    ; $946B  ; (not seen executing)
	and #$7F                    ; $946D  ; (not seen executing)
	lsr a                       ; $946F  ; (not seen executing)
	lsr a                       ; $9470  ; (not seen executing)
	lsr a                       ; $9471  ; (not seen executing)
	lsr a                       ; $9472  ; (not seen executing)
	sta obj_frame,x             ; $9473  ; (not seen executing)
	rts                         ; $9476  ; (not seen executing)
	.byte $BD, $90, $07, $18, $69, $04, $29, $7F, $4A, $4A, $4A, $9D, $F0, $05, $60, $BD; $9477 unread
	.byte $90, $07, $18, $69, $04, $29, $7F, $4A, $4A, $4A, $09, $10, $9D, $F0, $05, $60; $9487 unread
	.byte $BD, $90, $07, $18, $69, $02, $29, $3F, $4A, $4A, $9D, $F0, $05, $60; $9497 unread
PlayerStateFrameLists:  ; by player_state: PlayerSprites (bank frames), explosion frames ($94D7)
	.word PlayerSprites
	.byte $D7, $94                                                ; $94A7 read
PlayerSprites:
	.word PlayerFrame0, PlayerFrame1, PlayerFrame1, PlayerFrame1, PlayerFrame1, PlayerFrame5, PlayerFrame6, PlayerFrame6
	.word PlayerFrame6, PlayerFrame6, PlayerFrame10
PlayerShotFrameLists:  ; by pshot_type (entry 6 is garbage, type unused)
	.word HitSparkFrames
	.byte $E1, $94, $F9, $94, $D7, $94, $EB, $94, $ED, $94        ; $94C1 read
	.byte $DC, $C6                                                ; $94CB unread
	.byte $CF, $94                                                ; $94CD read
PlayerExplosionPuffFrames:  ; pshot type 7 frame list (shares the ExplosionFrame metasprites)
	.word ExplosionFrame4, ExplosionFrame3, ExplosionFrame1, ExplosionFrame2, ExplosionFrame0, ExplosionFrame1, ExplosionFrame2, ExplosionFrame3
	.byte $2B, $95                                                ; $94DF unread
Weapon0ShotFrames:  ; pshot type 1 frame list
	.word Weapon0ShotStraight, Weapon0ShotRight, Weapon0ShotLeft
	.byte $81, $95, $65, $95                                      ; $94E7 unread
Weapon2ShotFrames:  ; pshot type 4 frame list; the weapon 3 (type 5) list starts 2 bytes in
	.word Weapon2Shot, Weapon3ShotUp, Weapon3ShotDown, Weapon3ShotUpLeft, Weapon3ShotUpRight
	.byte $A7, $95, $B0, $95, $B9, $95, $B9, $95, $C7, $95, $BE, $95; $94F5 unread
	.byte $B9, $95                                                ; $9501 read
HitSparkFrames:
	.byte $D0, $95                                                ; $9503 read
ShotImpactFrames1to3:  ; entries 1-3 of the pshot type 0 (shot hit spark) list at $9503
	.word ShotImpactFrame1, ShotImpactFrame2, ShotImpactFrame1
ExplosionFrame0:  ; explosion: player death (state 1), object type $20, player shots 3/7
	.byte $F8, $00, $00, $FC                                      ; $950B dy tile attr dx
	.byte $80                                                      ; end
ExplosionFrame1:
	.byte $F8, $02, $00, $F8                                      ; $9510 dy tile attr dx
	.byte $F8, $02, $40, $00                                      ; $9514 dy tile attr dx
	.byte $80                                                      ; end
ExplosionFrame2:
	.byte $F8, $04, $00, $F8                                      ; $9519 dy tile attr dx
	.byte $F8, $04, $40, $00                                      ; $951D dy tile attr dx
	.byte $80                                                      ; end
ExplosionFrame3:
	.byte $F8, $06, $00, $F8                                      ; $9522 dy tile attr dx
	.byte $F8, $06, $40, $00                                      ; $9526 dy tile attr dx
	.byte $80                                                      ; end
ExplosionFrame4:
	.byte $F4, $08, $00, $F4                                      ; $952B read
	.byte $F4, $0A, $00, $FC                                      ; $952F dy tile attr dx
	.byte $F4, $08, $40, $04                                      ; $9533 dy tile attr dx
	.byte $80                                                      ; end
	.byte $F8, $00, $00, $FC, $80, $F8, $02                       ; $9538 read
	.byte $00, $F8, $F8, $02, $40, $00, $80, $F8, $04, $00, $F8, $F8, $04, $40, $00, $80; $953F unread
	.byte $F8, $06, $00, $F8, $F8, $06, $40, $00, $80, $F4, $08, $00, $F4, $F4, $0A, $00; $954F unread
	.byte $FC, $F4, $08, $40, $04, $80, $F8, $0C, $00, $FC, $80   ; $955F unread
Weapon0ShotLeft:  ; weapon 0 shot moving left (dx -2)
	.byte $F8, $0E, $00, $F8                                      ; $956A dy tile attr dx
	.byte $F8, $10, $00, $00                                      ; $956E dy tile attr dx
	.byte $80                                                      ; end
Weapon0ShotStraight:  ; weapon 0 shot straight up
	.byte $F8, $12, $00, $FC                                      ; $9573 dy tile attr dx
	.byte $80                                                      ; end
Weapon0ShotRight:  ; weapon 0 shot moving right (dx +2), mirror of Weapon0ShotLeft
	.byte $F8, $10, $40, $F8                                      ; $9578 dy tile attr dx
	.byte $F8, $0E, $40, $00                                      ; $957C dy tile attr dx
	.byte $80                                                      ; end
	.byte $F8, $0C, $40, $FC, $80                                 ; $9581 unread
Weapon2Shot:  ; weapon 2 (pshot type 4) shot
	.byte $F8, $14, $00, $FC                                      ; $9586 dy tile attr dx
	.byte $80                                                      ; end
Weapon3ShotUpLeft:  ; weapon 3 frame 2 (dx -5)
	.byte $F8, $16, $00, $F8                                      ; $958B dy tile attr dx
	.byte $F8, $18, $00, $00                                      ; $958F dy tile attr dx
	.byte $80                                                      ; end
Weapon3ShotUp:  ; weapon 3 frame 0
	.byte $F8, $1A, $00, $FC                                      ; $9594 dy tile attr dx
	.byte $80                                                      ; end
Weapon3ShotDown:  ; weapon 3 frame 1 (vertical flip, backwards shot)
	.byte $F8, $1A, $80, $FC                                      ; $9599 dy tile attr dx
	.byte $80                                                      ; end
Weapon3ShotUpRight:  ; weapon 3 frame 3 (dx +5)
	.byte $F8, $18, $40, $F8                                      ; $959E dy tile attr dx
	.byte $F8, $16, $40, $00                                      ; $95A2 dy tile attr dx
	.byte $80                                                      ; end
	.byte $F8, $1C, $00, $F8, $F8, $1E, $00, $00, $80, $F8, $18, $C0, $F8, $F8, $16, $C0; $95A7 unread
	.byte $00, $80                                                ; $95B7 unread
	.byte $F8, $24, $00, $FC                                      ; $95B9 dy tile attr dx
	.byte $80                                                      ; end
	.byte $F8, $26, $00, $F8, $F8, $26, $C0, $00, $80, $F8, $28, $40, $F8, $F8, $26, $40; $95BE unread
	.byte $00, $80, $F8, $2C, $00, $F8, $F8, $2C, $40, $00, $80   ; $95CE unread
ShotImpactFrame1:  ; pshot type 0 frames 1 and 3
	.byte $F8, $2E, $00, $F8                                      ; $95D9 dy tile attr dx
	.byte $F8, $2E, $40, $00                                      ; $95DD dy tile attr dx
	.byte $80                                                      ; end
ShotImpactFrame2:
	.byte $F8, $30, $00, $F8                                      ; $95E2 dy tile attr dx
	.byte $F8, $30, $40, $00                                      ; $95E6 dy tile attr dx
	.byte $80                                                      ; end
ObjectFrameLists:  ; by obj_type (42 entries): frame list for DrawObject
	.word ObjType00_Frames, ObjType00_Frames, ObjType00_Frames, ObjType03_Frames, ObjType04_Frames, ObjType05_Frames, ObjType06_Frames, ObjType07_Frames
	.word ObjType06_Frames, ObjType06_Frames, ObjType06_Frames, ObjType0B_Frames
	.byte $F5, $96, $C9, $96, $D3, $96, $D5, $96, $D7, $96        ; $9603 read
	.byte $C1, $96, $C1, $96, $C1, $96, $C1, $96, $C1, $96, $C1, $96, $C1, $96, $C1, $96; $960D unread
	.byte $C1, $96, $C1, $96, $C1, $96, $C1, $96, $C1, $96, $C1, $96, $C1, $96; $961D unread
	.byte $D7, $94, $EB, $99                                      ; $962B read
	.byte $EB, $99, $EB, $99, $EB, $99                            ; $962F unread
	.byte $DD, $99, $DF, $99, $E1, $99, $3F, $96, $47, $96        ; $9635 read
TitleCursorFrames:  ; object type $28 frame list; the type $29 list starts at +8
	.word TitleCursorFrame0, TitleCursorFrame1, TitleCursorFrame2, TitleCursorFrame3, NameEntryCursorFrame0, NameEntryCursorFrame1
TitleCursorFrame0:  ; title menu cursor (object type $28), animated $37
	.byte $F8, $00, $00, $F8                                      ; $964B dy tile attr dx
	.byte $F8, $02, $00, $00                                      ; $964F dy tile attr dx
	.byte $80                                                      ; end
TitleCursorFrame1:
	.byte $F8, $04, $00, $F8                                      ; $9654 dy tile attr dx
	.byte $F8, $06, $00, $00                                      ; $9658 dy tile attr dx
	.byte $80                                                      ; end
TitleCursorFrame2:
	.byte $F8, $08, $00, $F8                                      ; $965D dy tile attr dx
	.byte $F8, $0A, $00, $00                                      ; $9661 dy tile attr dx
	.byte $80                                                      ; end
TitleCursorFrame3:
	.byte $F8, $0C, $00, $F8                                      ; $9666 dy tile attr dx
	.byte $F8, $0E, $00, $00                                      ; $966A dy tile attr dx
	.byte $80                                                      ; end
NameEntryCursorFrame0:  ; ranking name-entry cursor (object type $29), animated $17
	.byte $F8, $12, $00, $FC                                      ; $966F dy tile attr dx
	.byte $80                                                      ; end
NameEntryCursorFrame1:
	.byte $F8, $10, $00, $FC                                      ; $9674 dy tile attr dx
	.byte $80                                                      ; end
	.byte $FD, $96, $06, $97, $0F, $97, $18, $97, $21, $97, $2A, $97, $33, $97, $3C, $97; $9679 unread
	.byte $45, $97, $4E, $97, $57, $97, $60, $97, $69, $97, $72, $97, $7B, $97, $84, $97; $9689 unread
	.byte $8D, $97, $96, $97, $9F, $97, $A8, $97                  ; $9699 unread
ObjType00_Frames:
	.word ObjType00_Frame0, ObjType00_Frame1, ObjType00_Frame2, ObjType00_Frame3
ObjType03_Frames:
	.word ObjType03_Frame0, ObjType03_Frame1, ObjType03_Frame2, ObjType03_Frame3, ObjType03_Frame4, ObjType03_Frame5, ObjType03_Frame6, ObjType03_Frame7
ObjType04_Frames:
	.word ObjType04_Frame0, ObjType04_Frame1
ObjType05_Frames:
	.word ObjType05_Frame0
	.byte $59, $9A                                                ; $96BF unread
ObjType06_Frames:
	.word ObjType06_Frame0, ObjType06_Frame1, ObjType06_Frame2, ObjType06_Frame3, ObjType06_Frame4, ObjType06_Frame5, ObjType06_Frame6, ObjType06_Frame7
	.word ObjType06_Frame8, ObjType06_Frame9, ObjType06_Frame10, ObjType06_Frame11
ObjType07_Frames:
	.word ObjType07_Frame0, ObjType07_Frame1, ObjType07_Frame2, ObjType07_Frame3, ObjType07_Frame4, ObjType07_Frame5
ObjType0B_Frames:
	.word ObjType0B_Frame0, ObjType0B_Frame1, ObjType0B_Frame2, ObjType0B_Frame3, ObjType0B_Frame4, ObjType0B_Frame5, ObjType0B_Frame6, ObjType0B_Frame7
	.word ObjType0B_Frame8, ObjType0B_Frame9, ObjType0B_Frame10, ObjType0B_Frame11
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
ObjType00_Frame0:
	.byte $F8, $30, $00, $F8                                      ; $97B1 dy tile attr dx
	.byte $F8, $32, $00, $00                                      ; $97B5 dy tile attr dx
	.byte $80                                                      ; end
ObjType00_Frame1:
	.byte $F8, $34, $00, $F8                                      ; $97BA dy tile attr dx
	.byte $F8, $36, $00, $00                                      ; $97BE dy tile attr dx
	.byte $80                                                      ; end
ObjType00_Frame2:
	.byte $F8, $38, $00, $F8                                      ; $97C3 dy tile attr dx
	.byte $F8, $3A, $00, $00                                      ; $97C7 dy tile attr dx
	.byte $80                                                      ; end
ObjType00_Frame3:
	.byte $F8, $36, $40, $F9                                      ; $97CC dy tile attr dx
	.byte $F8, $34, $40, $01                                      ; $97D0 dy tile attr dx
	.byte $80                                                      ; end
ObjType06_Frame4:
	.byte $F8, $02, $01, $F8                                      ; $97D5 dy tile attr dx
	.byte $F8, $04, $01, $00                                      ; $97D9 dy tile attr dx
	.byte $80                                                      ; end
ObjType06_Frame5:
	.byte $F8, $06, $01, $F8                                      ; $97DE dy tile attr dx
	.byte $F8, $08, $01, $00                                      ; $97E2 dy tile attr dx
	.byte $80                                                      ; end
ObjType06_Frame6:
	.byte $F8, $08, $41, $F8                                      ; $97E7 dy tile attr dx
	.byte $F8, $06, $41, $00                                      ; $97EB dy tile attr dx
	.byte $80                                                      ; end
ObjType06_Frame7:
	.byte $F8, $04, $41, $F8                                      ; $97F0 dy tile attr dx
	.byte $F8, $02, $41, $00                                      ; $97F4 dy tile attr dx
	.byte $80                                                      ; end
ObjType06_Frame8:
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
ObjType06_Frame9:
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
ObjType06_Frame10:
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
ObjType06_Frame11:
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
ItemFrameLists:  ; item objects: type $25 list at +0, $26 at +2, $27 at +4 (5 weapon icons + empty)
	.word PointItemFrame, ExtraLifeItemFrame, WeaponItemFrame0, WeaponItemFrame1, WeaponItemFrame2, WeaponItemFrame3, WeaponItemFrame4, EmptyMetasprite
EmptyMetasprite:  ; just $80: invisible types $21-$24, weapon item frame 5
	.byte $80                                                      ; end
ObjType03_Frame0:
	.byte $F8, $00, $00, $F8                                      ; $99EE dy tile attr dx
	.byte $F8, $02, $00, $00                                      ; $99F2 dy tile attr dx
	.byte $80                                                      ; end
ObjType03_Frame1:
	.byte $F8, $04, $00, $F8                                      ; $99F7 dy tile attr dx
	.byte $F8, $06, $00, $00                                      ; $99FB dy tile attr dx
	.byte $80                                                      ; end
ObjType03_Frame2:
	.byte $F8, $08, $00, $F8                                      ; $9A00 dy tile attr dx
	.byte $F8, $0A, $00, $00                                      ; $9A04 dy tile attr dx
	.byte $80                                                      ; end
ObjType03_Frame3:
	.byte $F8, $0C, $00, $F8                                      ; $9A09 dy tile attr dx
	.byte $F8, $0E, $00, $00                                      ; $9A0D dy tile attr dx
	.byte $80                                                      ; end
ObjType03_Frame4:
	.byte $F8, $10, $00, $F8                                      ; $9A12 dy tile attr dx
	.byte $F8, $12, $00, $00                                      ; $9A16 dy tile attr dx
	.byte $80                                                      ; end
ObjType03_Frame5:
	.byte $F8, $14, $00, $F8                                      ; $9A1B dy tile attr dx
	.byte $F8, $16, $00, $00                                      ; $9A1F dy tile attr dx
	.byte $80                                                      ; end
ObjType03_Frame6:
	.byte $F8, $18, $00, $F8                                      ; $9A24 dy tile attr dx
	.byte $F8, $1A, $00, $00                                      ; $9A28 dy tile attr dx
	.byte $80                                                      ; end
ObjType03_Frame7:
	.byte $F8, $1C, $00, $F8                                      ; $9A2D dy tile attr dx
	.byte $F8, $1E, $00, $00                                      ; $9A31 dy tile attr dx
	.byte $80                                                      ; end
ObjType04_Frame0:
	.byte $F8, $20, $00, $F8                                      ; $9A36 dy tile attr dx
	.byte $F8, $22, $00, $00                                      ; $9A3A dy tile attr dx
	.byte $80                                                      ; end
ObjType04_Frame1:
	.byte $F8, $22, $40, $F8                                      ; $9A3F dy tile attr dx
	.byte $F8, $20, $40, $00                                      ; $9A43 dy tile attr dx
	.byte $80                                                      ; end
ObjType05_Frame0:
	.byte $F0, $24, $00, $F8                                      ; $9A48 dy tile attr dx
	.byte $F0, $26, $00, $00                                      ; $9A4C dy tile attr dx
	.byte $00, $28, $00, $F8                                      ; $9A50 dy tile attr dx
	.byte $00, $28, $40, $00                                      ; $9A54 dy tile attr dx
	.byte $80                                                      ; end
	.byte $F0, $24, $00, $F8, $F0, $26, $00, $00, $00, $28, $00, $F8, $00, $28, $40, $00; $9A59 unread
	.byte $80                                                     ; $9A69 unread
ObjType06_Frame0:
	.byte $F8, $2A, $00, $F8                                      ; $9A6A dy tile attr dx
	.byte $F8, $2C, $00, $00                                      ; $9A6E dy tile attr dx
	.byte $80                                                      ; end
ObjType06_Frame1:
	.byte $F8, $2E, $00, $F8                                      ; $9A73 dy tile attr dx
	.byte $F8, $30, $00, $00                                      ; $9A77 dy tile attr dx
	.byte $80                                                      ; end
ObjType06_Frame2:
	.byte $F8, $32, $00, $F8                                      ; $9A7C dy tile attr dx
	.byte $F8, $34, $00, $00                                      ; $9A80 dy tile attr dx
	.byte $80                                                      ; end
ObjType06_Frame3:
	.byte $F8, $36, $00, $F8                                      ; $9A85 dy tile attr dx
	.byte $F8, $38, $00, $00                                      ; $9A89 dy tile attr dx
	.byte $80                                                      ; end
ObjType07_Frame0:
	.byte $F8, $32, $00, $E4                                      ; $9A8E dy tile attr dx
	.byte $F8, $34, $00, $EC                                      ; $9A92 dy tile attr dx
	.byte $F8, $14, $00, $F4                                      ; $9A96 dy tile attr dx
	.byte $F8, $20, $00, $FC                                      ; $9A9A dy tile attr dx
	.byte $F8, $1C, $00, $04                                      ; $9A9E dy tile attr dx
	.byte $F8, $02, $00, $14                                      ; $9AA2 dy tile attr dx
	.byte $80                                                      ; end
ObjType07_Frame1:
	.byte $F8, $32, $00, $E4                                      ; $9AA7 dy tile attr dx
	.byte $F8, $34, $00, $EC                                      ; $9AAB dy tile attr dx
	.byte $F8, $14, $00, $F4                                      ; $9AAF dy tile attr dx
	.byte $F8, $20, $00, $FC                                      ; $9AB3 dy tile attr dx
	.byte $F8, $1C, $00, $04                                      ; $9AB7 dy tile attr dx
	.byte $F8, $04, $00, $14                                      ; $9ABB dy tile attr dx
	.byte $80                                                      ; end
ObjType07_Frame2:
	.byte $F8, $32, $00, $E4                                      ; $9AC0 dy tile attr dx
	.byte $F8, $34, $00, $EC                                      ; $9AC4 dy tile attr dx
	.byte $F8, $14, $00, $F4                                      ; $9AC8 dy tile attr dx
	.byte $F8, $20, $00, $FC                                      ; $9ACC dy tile attr dx
	.byte $F8, $1C, $00, $04                                      ; $9AD0 dy tile attr dx
	.byte $F8, $06, $00, $14                                      ; $9AD4 dy tile attr dx
	.byte $80                                                      ; end
ObjType07_Frame3:
	.byte $F8, $32, $00, $E4                                      ; $9AD9 dy tile attr dx
	.byte $F8, $34, $00, $EC                                      ; $9ADD dy tile attr dx
	.byte $F8, $14, $00, $F4                                      ; $9AE1 dy tile attr dx
	.byte $F8, $20, $00, $FC                                      ; $9AE5 dy tile attr dx
	.byte $F8, $1C, $00, $04                                      ; $9AE9 dy tile attr dx
	.byte $F8, $08, $00, $14                                      ; $9AED dy tile attr dx
	.byte $80                                                      ; end
ObjType07_Frame4:
	.byte $F8, $02, $00, $E0                                      ; $9AF2 dy tile attr dx
	.byte $F8, $2E, $00, $E8                                      ; $9AF6 dy tile attr dx
	.byte $F8, $30, $00, $F8                                      ; $9AFA dy tile attr dx
	.byte $F8, $1C, $00, $00                                      ; $9AFE dy tile attr dx
	.byte $F8, $14, $00, $08                                      ; $9B02 dy tile attr dx
	.byte $F8, $1A, $00, $10                                      ; $9B06 dy tile attr dx
	.byte $F8, $3C, $00, $18                                      ; $9B0A dy tile attr dx
	.byte $80                                                      ; end
ObjType07_Frame5:
	.byte $F8, $04, $00, $E0                                      ; $9B0F dy tile attr dx
	.byte $F8, $2E, $00, $E8                                      ; $9B13 dy tile attr dx
	.byte $F8, $30, $00, $F8                                      ; $9B17 dy tile attr dx
	.byte $F8, $1C, $00, $00                                      ; $9B1B dy tile attr dx
	.byte $F8, $14, $00, $08                                      ; $9B1F dy tile attr dx
	.byte $F8, $1A, $00, $10                                      ; $9B23 dy tile attr dx
	.byte $F8, $3C, $00, $18                                      ; $9B27 dy tile attr dx
	.byte $80                                                      ; end
GameOverText:  ; 8 letter tiles in a row (repeated tile $1C fits GAME OVER); eshot type 8, spawned by sub_D206 when lives run out
	.byte $F8, $20, $00, $E0                                      ; $9B2C dy tile attr dx
	.byte $F8, $14, $00, $E8                                      ; $9B30 dy tile attr dx
	.byte $F8, $2A, $00, $F0                                      ; $9B34 dy tile attr dx
	.byte $F8, $1C, $00, $F8                                      ; $9B38 dy tile attr dx
	.byte $F8, $00, $00, $10                                      ; $9B3C dy tile attr dx
	.byte $F8, $38, $00, $18                                      ; $9B40 dy tile attr dx
	.byte $F8, $1C, $00, $20                                      ; $9B44 dy tile attr dx
	.byte $F8, $30, $00, $28                                      ; $9B48 dy tile attr dx
	.byte $80                                                      ; end
WeaponItemFrame0:  ; weapon item (type $27): icon for weapon 0; frame = weapon given on pickup
	.byte $F8, $00, $00, $F4                                      ; $9B4D dy tile attr dx
	.byte $F8, $02, $00, $FC                                      ; $9B51 dy tile attr dx
	.byte $F8, $04, $00, $04                                      ; $9B55 dy tile attr dx
	.byte $80                                                      ; end
WeaponItemFrame1:
	.byte $F8, $00, $00, $F4                                      ; $9B5A dy tile attr dx
	.byte $F8, $06, $00, $FC                                      ; $9B5E dy tile attr dx
	.byte $F8, $04, $00, $04                                      ; $9B62 dy tile attr dx
	.byte $80                                                      ; end
WeaponItemFrame2:
	.byte $F8, $00, $00, $F4                                      ; $9B67 dy tile attr dx
	.byte $F8, $08, $00, $FC                                      ; $9B6B dy tile attr dx
	.byte $F8, $04, $00, $04                                      ; $9B6F dy tile attr dx
	.byte $80                                                      ; end
WeaponItemFrame3:
	.byte $F8, $00, $00, $F4                                      ; $9B74 dy tile attr dx
	.byte $F8, $0A, $00, $FC                                      ; $9B78 dy tile attr dx
	.byte $F8, $04, $00, $04                                      ; $9B7C dy tile attr dx
	.byte $80                                                      ; end
WeaponItemFrame4:
	.byte $F8, $00, $00, $F4                                      ; $9B81 dy tile attr dx
	.byte $F8, $0C, $00, $FC                                      ; $9B85 dy tile attr dx
	.byte $F8, $04, $00, $04                                      ; $9B89 dy tile attr dx
	.byte $80                                                      ; end
ExtraLifeItemFrame:  ; object type $26 (PlayerHit_Case1: lives + 1)
	.byte $F8, $0E, $00, $F8                                      ; $9B8E dy tile attr dx
	.byte $F8, $10, $00, $00                                      ; $9B92 dy tile attr dx
	.byte $80                                                      ; end
PointItemFrame:  ; object type $25 (PlayerHit_Case0: points, $0989 + 1)
	.byte $F8, $12, $00, $F8                                      ; $9B97 dy tile attr dx
	.byte $F8, $14, $00, $00                                      ; $9B9B dy tile attr dx
	.byte $80                                                      ; end
	.byte $F8, $16, $00, $E8, $F8, $18, $00, $F0, $F8, $1A, $00, $F8, $F8, $1C, $00, $00; $9BA0 unread
	.byte $F8, $1E, $00, $08, $F8, $20, $00, $10, $80             ; $9BB0 unread
PlayerFrame0:
	.byte $F8, $22, $00, $F8                                      ; $9BB9 dy tile attr dx
	.byte $F8, $24, $00, $00                                      ; $9BBD dy tile attr dx
	.byte $80                                                      ; end
PlayerFrame1:
	.byte $F8, $26, $00, $F8                                      ; $9BC2 dy tile attr dx
	.byte $F8, $28, $00, $00                                      ; $9BC6 dy tile attr dx
	.byte $80                                                      ; end
PlayerFrame6:
	.byte $F8, $28, $40, $F8                                      ; $9BCB dy tile attr dx
	.byte $F8, $26, $40, $00                                      ; $9BCF dy tile attr dx
	.byte $80                                                      ; end
PlayerFrame10:
	.byte $F8, $24, $40, $F8                                      ; $9BD4 dy tile attr dx
	.byte $F8, $22, $40, $00                                      ; $9BD8 dy tile attr dx
	.byte $80                                                      ; end
PlayerFrame5:
	.byte $F8, $2A, $00, $F4                                      ; $9BDD dy tile attr dx
	.byte $F8, $2C, $00, $FC                                      ; $9BE1 dy tile attr dx
	.byte $F8, $2A, $40, $04                                      ; $9BE5 dy tile attr dx
	.byte $80                                                      ; end
ObjType0B_Frame0:
	.byte $F0, $00, $00, $F4                                      ; $9BEA dy tile attr dx
	.byte $F0, $02, $00, $FC                                      ; $9BEE dy tile attr dx
	.byte $F0, $00, $40, $04                                      ; $9BF2 dy tile attr dx
	.byte $00, $04, $00, $F4                                      ; $9BF6 dy tile attr dx
	.byte $00, $06, $00, $FC                                      ; $9BFA dy tile attr dx
	.byte $00, $04, $40, $04                                      ; $9BFE dy tile attr dx
	.byte $80                                                      ; end
ObjType0B_Frame1:
	.byte $F0, $08, $00, $F4                                      ; $9C03 dy tile attr dx
	.byte $F0, $0A, $00, $FC                                      ; $9C07 dy tile attr dx
	.byte $F0, $0C, $00, $04                                      ; $9C0B dy tile attr dx
	.byte $00, $0E, $00, $F4                                      ; $9C0F dy tile attr dx
	.byte $00, $10, $00, $FC                                      ; $9C13 dy tile attr dx
	.byte $00, $12, $00, $04                                      ; $9C17 dy tile attr dx
	.byte $80                                                      ; end
ObjType0B_Frame2:
	.byte $F0, $14, $00, $F4                                      ; $9C1C dy tile attr dx
	.byte $F0, $16, $00, $FC                                      ; $9C20 dy tile attr dx
	.byte $F0, $18, $00, $04                                      ; $9C24 dy tile attr dx
	.byte $00, $1A, $00, $F4                                      ; $9C28 dy tile attr dx
	.byte $00, $1C, $00, $FC                                      ; $9C2C dy tile attr dx
	.byte $00, $1E, $00, $04                                      ; $9C30 dy tile attr dx
	.byte $80                                                      ; end
ObjType0B_Frame3:
	.byte $F0, $0E, $80, $F4                                      ; $9C35 dy tile attr dx
	.byte $F0, $10, $80, $FC                                      ; $9C39 dy tile attr dx
	.byte $F0, $12, $80, $04                                      ; $9C3D dy tile attr dx
	.byte $00, $08, $80, $F4                                      ; $9C41 dy tile attr dx
	.byte $00, $0A, $80, $FC                                      ; $9C45 dy tile attr dx
	.byte $00, $0C, $80, $04                                      ; $9C49 dy tile attr dx
	.byte $80                                                      ; end
ObjType0B_Frame4:
	.byte $F0, $04, $80, $F4                                      ; $9C4E dy tile attr dx
	.byte $F0, $06, $C0, $FC                                      ; $9C52 dy tile attr dx
	.byte $F0, $04, $C0, $04                                      ; $9C56 dy tile attr dx
	.byte $00, $00, $80, $F4                                      ; $9C5A dy tile attr dx
	.byte $00, $02, $C0, $FC                                      ; $9C5E dy tile attr dx
	.byte $00, $00, $C0, $04                                      ; $9C62 dy tile attr dx
	.byte $80                                                      ; end
ObjType0B_Frame5:
	.byte $F0, $28, $00, $F4                                      ; $9C67 dy tile attr dx
	.byte $F0, $2A, $00, $FC                                      ; $9C6B dy tile attr dx
	.byte $F0, $2C, $00, $04                                      ; $9C6F dy tile attr dx
	.byte $00, $2E, $00, $F4                                      ; $9C73 dy tile attr dx
	.byte $00, $30, $00, $FC                                      ; $9C77 dy tile attr dx
	.byte $00, $32, $00, $04                                      ; $9C7B dy tile attr dx
	.byte $80                                                      ; end
ObjType0B_Frame6:
	.byte $F0, $18, $40, $F4                                      ; $9C80 dy tile attr dx
	.byte $F0, $16, $40, $FC                                      ; $9C84 dy tile attr dx
	.byte $F0, $14, $40, $04                                      ; $9C88 dy tile attr dx
	.byte $00, $1E, $40, $F4                                      ; $9C8C dy tile attr dx
	.byte $00, $1C, $40, $FC                                      ; $9C90 dy tile attr dx
	.byte $00, $1A, $40, $04                                      ; $9C94 dy tile attr dx
	.byte $80                                                      ; end
ObjType0B_Frame7:
	.byte $F0, $0C, $40, $F4                                      ; $9C99 dy tile attr dx
	.byte $F0, $0A, $40, $FC                                      ; $9C9D dy tile attr dx
	.byte $F0, $08, $40, $04                                      ; $9CA1 dy tile attr dx
	.byte $00, $12, $40, $F4                                      ; $9CA5 dy tile attr dx
	.byte $00, $10, $40, $FC                                      ; $9CA9 dy tile attr dx
	.byte $00, $0E, $40, $04                                      ; $9CAD dy tile attr dx
	.byte $80                                                      ; end
ObjType0B_Frame8:
	.byte $F8, $34, $00, $F4                                      ; $9CB2 dy tile attr dx
	.byte $F8, $36, $00, $FC                                      ; $9CB6 dy tile attr dx
	.byte $F8, $38, $00, $04                                      ; $9CBA dy tile attr dx
	.byte $80                                                      ; end
ObjType0B_Frame9:
	.byte $F8, $3A, $00, $F4                                      ; $9CBF dy tile attr dx
	.byte $F8, $36, $00, $FC                                      ; $9CC3 dy tile attr dx
	.byte $F8, $3C, $00, $04                                      ; $9CC7 dy tile attr dx
	.byte $80                                                      ; end
ObjType0B_Frame10:
	.byte $F8, $3E, $00, $F4                                      ; $9CCC dy tile attr dx
	.byte $F8, $36, $00, $FC                                      ; $9CD0 dy tile attr dx
	.byte $F8, $3E, $40, $04                                      ; $9CD4 dy tile attr dx
	.byte $80                                                      ; end
ObjType0B_Frame11:
	.byte $F8, $40, $00, $F4                                      ; $9CD9 dy tile attr dx
	.byte $F8, $36, $00, $FC                                      ; $9CDD dy tile attr dx
	.byte $F8, $40, $40, $04                                      ; $9CE1 dy tile attr dx
	.byte $80                                                      ; end
EnemyShotFrameLists:  ; by eshot_type (9 entries)
	.word EnemyShotType0_Frames, EnemyShotType1_Frames, EnemyShotType2_Frames, EnemyShotType3_Frames
	.byte $06, $9D, $08, $9D, $0A, $9D, $0C, $9D                  ; $9CEE unread
	.byte $0E, $9D                                                ; $9CF6 read
EnemyShotType1_Frames:
	.byte $10, $9D                                                ; $9CF8 unread
EnemyShotType0_Frames:
	.word EnemyShotType0_Frame0, EnemyShotType0_Frame1, EnemyShotType0_Frame2, EnemyShotType0_Frame3
EnemyShotType2_Frames:
	.byte $29, $9D                                                ; $9D02 read
EnemyShotType3_Frames:
	.byte $2E, $9D, $33, $9D, $3C, $9D, $45, $9D, $4A, $9D        ; $9D04 read
GameOverTextFrames:  ; eshot type 8 frame list
	.word GameOverText
	.byte $F8, $2A, $00, $FC, $80                                 ; $9D10 read
EnemyShotType0_Frame0:
	.byte $F8, $32, $00, $FC                                      ; $9D15 dy tile attr dx
	.byte $80                                                      ; end
EnemyShotType0_Frame1:
	.byte $F8, $32, $40, $FC                                      ; $9D1A dy tile attr dx
	.byte $80                                                      ; end
EnemyShotType0_Frame2:
	.byte $F8, $32, $C0, $FC                                      ; $9D1F dy tile attr dx
	.byte $80                                                      ; end
EnemyShotType0_Frame3:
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

SetObjectVelocityFromVector:  ; obj_dx/obj_dy (16-bit) = $25/$26, $27/$28
	lda tmp_ptr25               ; $9E4F
	sta obj_dx_lo,x             ; $9E51
	lda tmp_ptr25+1             ; $9E54
	sta obj_dx,x                ; $9E56
	lda tmp_ptr27               ; $9E59
	sta obj_dy_lo,x             ; $9E5B
	lda tmp_ptr27+1             ; $9E5E
	sta obj_dy,x                ; $9E60
	rts                         ; $9E63

BlackOutPaletteEntries0Ato19:  ; palette_buf+$0A..+$19 = $0F (at the end of PlayerLaunchMove)
	lda #$0F                    ; $9E64
	ldx #$0F                    ; $9E66
@loc_01_9E68:
	sta palette_buf_0a,x        ; $9E68
	dex                         ; $9E6B
	bpl @loc_01_9E68            ; $9E6C
	rts                         ; $9E6E

ObjType28_Update:
	lda #$37                    ; $9E6F
	jsr AnimateObject           ; $9E71
	ldx cur_player              ; $9E74
	lda joy_pressed,x           ; $9E77
	and #$10                    ; $9E79
	beq @loc_01_9E7F            ; $9E7B
	lsr obj_active              ; $9E7D
@loc_01_9E7F:
	ldx cur_player              ; $9E7F
	lda joy_pressed,x           ; $9E82
	lsr a                       ; $9E84
	lsr a                       ; $9E85
	and #$03                    ; $9E86
	asl a                       ; $9E88
	tax                         ; $9E89
	lda TitleCursorMoveTable,x  ; $9E8A
	sta tmp_ptr25               ; $9E8D
	lda TitleCursorMoveTable+1,x; $9E8F
	sta tmp_ptr25+1             ; $9E92
	jsr JumpVia25               ; $9E94
	ldx cur_player              ; $9E97
	lda joy_pressed,x           ; $9E9A
	and #$20                    ; $9E9C
	beq @loc_01_9EA3            ; $9E9E
	jsr ObjType28_Case1         ; $9EA0
@loc_01_9EA3:
	rts                         ; $9EA3
TitleCursorMoveTable:  ; (joy_pressed >> 2) & 3: down -> cursor + 1, up -> cursor - 1
	.word ObjType28_Case0, ObjType28_Case1, ObjType28_Case2, ObjType28_Case0

ObjType28_Case0:
	rts                         ; $9EAC

ObjType28_Case1:
	inc obj_phase               ; $9EAD
	lda obj_phase               ; $9EB0
	cmp #$04                    ; $9EB3
	bne @loc_01_9EC2            ; $9EB5
	lda #$5C                    ; $9EB7
	sta obj_y                   ; $9EB9
	lda #$00                    ; $9EBC
	sta obj_phase               ; $9EBE
	rts                         ; $9EC1
@loc_01_9EC2:
	lda obj_y                   ; $9EC2
	clc                         ; $9EC5
	adc #$10                    ; $9EC6
	sta obj_y                   ; $9EC8
	rts                         ; $9ECB

ObjType28_Case2:
	dec obj_phase               ; $9ECC
	lda obj_phase               ; $9ECF
	cmp #$FF                    ; $9ED2
	bne @loc_01_9EE1            ; $9ED4
	lda #$8C                    ; $9ED6
	sta obj_y                   ; $9ED8
	lda #$03                    ; $9EDB
	sta obj_phase               ; $9EDD
	rts                         ; $9EE0
@loc_01_9EE1:
	lda obj_y                   ; $9EE1
	sec                         ; $9EE4
	sbc #$10                    ; $9EE5
	sta obj_y                   ; $9EE7
	rts                         ; $9EEA

ObjType29_Update:
	lda #$17                    ; $9EEB
	jsr AnimateObject           ; $9EED
	lda obj_phase               ; $9EF0
	cmp #$03                    ; $9EF3
	bne @loc_01_9EF8            ; $9EF5
	rts                         ; $9EF7  ; (not seen executing)
@loc_01_9EF8:
	jsr NameEntryConfirmLetter  ; $9EF8
	jsr NameEntryChangeLetter   ; $9EFB
	jsr DrawRanking             ; $9EFE
	rts                         ; $9F01
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F02 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F12 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F22 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F32 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F42 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F52 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F62 unread
	.byte $00, $00, $00, $00, $00                                 ; $9F72 unread

NameEntryConfirmLetter:  ; A: store letter, cursor x + 8, next position; deactivate after 3
	ldx cur_player              ; $9F77
	lda joy_pressed,x           ; $9F7A
	and #$80                    ; $9F7C
	beq @loc_01_9F98            ; $9F7E
	lda obj_x                   ; $9F80
	clc                         ; $9F83
	adc #$08                    ; $9F84
	sta obj_x                   ; $9F86
	jsr NameEntryStoreLetter    ; $9F89
	inc obj_phase               ; $9F8C
	lda obj_phase               ; $9F8F
	cmp #$03                    ; $9F92
	bne @loc_01_9F98            ; $9F94
	lsr obj_active              ; $9F96
@loc_01_9F98:
	rts                         ; $9F98

NameEntryChangeLetter:  ; dispatch on up/down through NameEntryUpDownTable
	ldx cur_player              ; $9F99
	lda joy_pressed,x           ; $9F9C
	lsr a                       ; $9F9E
	lsr a                       ; $9F9F
	and #$03                    ; $9FA0
	asl a                       ; $9FA2
	tax                         ; $9FA3
	lda NameEntryUpDownTable,x  ; $9FA4
	sta tmp_ptr25               ; $9FA7
	lda NameEntryUpDownTable+1,x; $9FA9
	sta tmp_ptr25+1             ; $9FAC
	jsr JumpVia25               ; $9FAE
	rts                         ; $9FB1
NameEntryUpDownTable:  ; down -> next letter, up -> previous (26 letters, wraps)
	.word ObjType29_Case0, ObjType29_Case1, ObjType29_Case2, ObjType29_Case0

ObjType29_Case0:
	rts                         ; $9FBA

ObjType29_Case1:
	inc obj_work                ; $9FBB  ; (not seen executing)
	lda obj_work                ; $9FBE  ; (not seen executing)
	cmp #$1A                    ; $9FC1  ; (not seen executing)
	bne NameEntryStoreLetter    ; $9FC3  ; (not seen executing)
	lda #$00                    ; $9FC5  ; (not seen executing)
	sta obj_work                ; $9FC7  ; (not seen executing)

NameEntryStoreLetter:  ; ($42),obj_phase = letter $0770
	ldy obj_phase               ; $9FCA
	lda obj_work                ; $9FCD
	sta (name_entry_ptr),y      ; $9FD0
	rts                         ; $9FD2

ObjType29_Case2:
	dec obj_work                ; $9FD3
	lda obj_work                ; $9FD6
	cmp #$FF                    ; $9FD9
	bne @loc_01_9FE2            ; $9FDB
	lda #$19                    ; $9FDD
	sta obj_work                ; $9FDF
@loc_01_9FE2:
	jmp NameEntryStoreLetter    ; $9FE2

MakeObjectInvulnerable:  ; obj_active |= $40 (player shots are not tested against it)
	lda obj_active,x            ; $9FE5
	ora #$40                    ; $9FE7
	sta obj_active,x            ; $9FE9
	rts                         ; $9FEB

MakeObjectVulnerable:  ; obj_active &= ~$40
	lda obj_active,x            ; $9FEC
	and #$BF                    ; $9FEE
	sta obj_active,x            ; $9FF0
	rts                         ; $9FF2
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9FF3 unread

