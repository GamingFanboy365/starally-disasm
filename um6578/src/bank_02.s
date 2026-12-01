; BANK_02: ROM chunks $02, $03
.include "symbols.inc"
.include "globals.inc"
.segment "BANK_02"

; ROM chunk $02  file offset $02010-$0300F  mapped at $8000-$8FFF
; sound driver bank: paged into $8000-$9FFF (also visible, unused, at $A000-$BFFF)
; coverage: 3181 code bytes (1963 seen executing), 77 data bytes read, 0 gfx, 838 never touched


StopChannels:
	lda #$00                    ; $8000
	stx snd_tmp                 ; $8002
	tax                         ; $8004
@loc_02_8005:
	sta snd_channel_sound,x     ; $8005
	inx                         ; $8008
	cpx #$06                    ; $8009
	bcc @loc_02_8005            ; $800B
	sta snd_speed_divider       ; $800D
	ldx snd_tmp                 ; $8010

SilenceApu:  ; SND_CHN off/on, TRI_LINEAR 0, SQ1/SQ2/NOISE vol $30, sweeps $7F (tail of StopChannels, also used for stop-all)
	lda #$0B                    ; $8012
	sta SND_CHN                 ; $8014
	lda #$00                    ; $8017
	sta TRI_LINEAR              ; $8019
	lda #$0F                    ; $801C
	sta SND_CHN                 ; $801E
	lda #$30                    ; $8021
	sta SQ1_VOL                 ; $8023
	jsr ApuDelay                ; $8026
	sta SQ2_VOL                 ; $8029
	jsr ApuDelay                ; $802C
	sta NOISE_VOL               ; $802F
	jsr ApuDelay                ; $8032
	lda #$7F                    ; $8035
	jsr ApuDelay                ; $8037
	sta SQ1_SWEEP               ; $803A
	jsr ApuDelay                ; $803D
	sta SQ2_SWEEP               ; $8040
	rts                         ; $8043

PlaySound:  ; A = sound number
	sta snd_new_sound           ; $8044
	cmp #$37                    ; $8047
	bcc @loc_02_804E            ; $8049
	jmp PlayDmcSound            ; $804B  ; (not seen executing)
@loc_02_804E:
	cmp #$28                    ; $804E
	bcc @loc_02_8055            ; $8050
	jsr StopChannels            ; $8052
@loc_02_8055:
	jmp @loc_02_8058            ; $8055
@loc_02_8058:
	stx snd_tmp2                ; $8058
	sty snd_tmp3                ; $805A
	lda snd_new_sound           ; $805C
	asl a                       ; $805F
	tay                         ; $8060
	lda SoundHeaderTable,y      ; $8061
	sta snd_header_ptr          ; $8064
	iny                         ; $8066
	lda SoundHeaderTable,y      ; $8067
	sta snd_header_ptr+1        ; $806A
	ldy #$00                    ; $806C
	lda (snd_header_ptr),y      ; $806E
	sta snd_header_count        ; $8070
@loc_02_8072:
	iny                         ; $8072
	lda (snd_header_ptr),y      ; $8073
	tax                         ; $8075
	lda snd_new_sound           ; $8076
	cmp snd_channel_sound,x     ; $8079
	bcs @loc_02_8083            ; $807C
	iny                         ; $807E
	iny                         ; $807F
	jmp @loc_02_80E9            ; $8080
@loc_02_8083:
	iny                         ; $8083
	lda (snd_header_ptr),y      ; $8084
	sta snd_ptr_lo,x            ; $8086
	sta snd_init_ptr            ; $8089
	iny                         ; $808B
	lda (snd_header_ptr),y      ; $808C
	sta snd_ptr_hi,x            ; $808E
	sta snd_init_ptr+1          ; $8091
	lda #$00                    ; $8093
	sta snd_loop_counter,x      ; $8095
	lda #$01                    ; $8098
	sta snd_note_timer,x        ; $809A
	cpx #$03                    ; $809D
	beq @loc_02_80CD            ; $809F
	lda #$F8                    ; $80A1
	sta snd_period_hi_shadow,x  ; $80A3
	cpx #$05                    ; $80A6
	beq @loc_02_80CD            ; $80A8
	lda #$00                    ; $80AA
	sta snd_fx_flags,x          ; $80AC
	sta snd_vol_attenuation,x   ; $80AF
	sta snd_detune,x            ; $80B2
	cpx #$04                    ; $80B5
	beq @loc_02_80CD            ; $80B7
	sta snd_transpose,x         ; $80B9
	cpx #$02                    ; $80BC
	beq @loc_02_80CD            ; $80BE
	sta snd_duty_switch,x       ; $80C0
	lda #$01                    ; $80C3
	sta snd_vibrato_timer,x     ; $80C5
	lda #$80                    ; $80C8
	sta snd_echo_ctrl,x         ; $80CA
@loc_02_80CD:
	sty snd_tmp                 ; $80CD
	ldy #$00                    ; $80CF
	lda (snd_init_ptr),y        ; $80D1
	iny                         ; $80D3
	cmp #$10                    ; $80D4
	bcc @loc_02_80DD            ; $80D6
	cpx #$04                    ; $80D8
	beq @loc_02_80DD            ; $80DA
	dey                         ; $80DC
@loc_02_80DD:
	tya                         ; $80DD
	sta snd_channel_flags,x     ; $80DE
	ldy snd_tmp                 ; $80E1
	lda snd_new_sound           ; $80E3
	sta snd_channel_sound,x     ; $80E6
@loc_02_80E9:
	dec snd_header_count        ; $80E9
	bmi @loc_02_80F0            ; $80EB
	jmp @loc_02_8072            ; $80ED
@loc_02_80F0:
	ldx snd_tmp2                ; $80F0
	ldy snd_tmp3                ; $80F2
	rts                         ; $80F4

SetSoundPause:  ; A<>0: silence the APU, A=0: restore
	sta snd_cur_regofs          ; $80F5  ; (not seen executing)
	cmp #$00                    ; $80F8  ; (not seen executing)
	beq @loc_02_80FF            ; $80FA  ; (not seen executing)
	jmp SilenceApu              ; $80FC  ; (not seen executing)
@loc_02_80FF:
	lda snd_ch4_sound           ; $80FF  ; (not seen executing)
	bne @loc_02_8110            ; $8102  ; (not seen executing)
	lda snd_channel_sound       ; $8104  ; (not seen executing)
	beq @loc_02_8110            ; $8107  ; (not seen executing)
	ldx #$00                    ; $8109  ; (not seen executing)
	ldy #$00                    ; $810B  ; (not seen executing)
	jsr RestoreSq1Registers     ; $810D  ; (not seen executing)
@loc_02_8110:
	rts                         ; $8110  ; (not seen executing)

RestoreSq1_Muted:  ; channel resting/sfx-format: write vol $30 instead of envelope volume, then period
	lda #$30                    ; $8111
	sta SQ1_VOL,x               ; $8113
	jsr ApuDelay                ; $8116
	bne RestoreSq1_WritePeriod  ; $8119

RestoreSq1Registers:  ; rewrite SQ1 vol/period from channel 0's shadows (after the SQ1 sfx channel 4 ends)
	lda snd_channel_flags,x     ; $811B
	and #$41                    ; $811E
	ora snd_pause_flag          ; $8120
	bne RestoreSq1_Muted        ; $8123
	lda snd_cur_volume,x        ; $8125
	jsr WriteChannelVolume      ; $8128
	ldx #$00                    ; $812B

RestoreSq1_WritePeriod:  ; SQ1_LO,y = $18A9,x ; SQ1_HI,y = $1855,x | 8
	lda snd_period_lo_shadow,x  ; $812D
	sta SQ1_LO,y                ; $8130
	jsr ApuDelay                ; $8133
	lda snd_period_hi_shadow,x  ; $8136
	ora #$08                    ; $8139
	sta SQ1_HI,y                ; $813B
	jmp ApuDelay                ; $813E

Unref_02_8141:
	lda snd_speed_divider       ; $8141  ; (not seen executing)
	beq @loc_02_8157            ; $8144  ; (not seen executing)
	inc snd_speed_counter       ; $8146  ; (not seen executing)
	lda snd_speed_counter       ; $8149  ; (not seen executing)
	cmp snd_speed_divider       ; $814C  ; (not seen executing)
	bne @loc_02_8157            ; $814F  ; (not seen executing)
	lda #$00                    ; $8151  ; (not seen executing)
	sta snd_speed_counter       ; $8153  ; (not seen executing)
	rts                         ; $8156  ; (not seen executing)
@loc_02_8157:
	lda snd_pause_request       ; $8157  ; (not seen executing)
	cmp snd_pause_flag          ; $815A  ; (not seen executing)
	beq TickChannels            ; $815D  ; (not seen executing)
	jsr SetSoundPause           ; $815F  ; (not seen executing)

TickChannels:
	ldx #$00                    ; $8162
	ldy #$00                    ; $8164
@loc_02_8166:
	stx snd_cur_channel         ; $8166
	sty snd_cur_regofs          ; $8169
	lda snd_channel_sound,x     ; $816C
	beq @loc_02_8174            ; $816F
	jsr TickChannel             ; $8171
@loc_02_8174:
	inx                         ; $8174
	cpx #$06                    ; $8175
	beq TickChannels_Rts        ; $8177
	lda ChannelRegOffsetTable,x ; $8179
	tay                         ; $817C
	jmp @loc_02_8166            ; $817D

TickChannels_Rts:  ; shared rts (also TickChannel early exits)
	rts                         ; $8180

TickChannel:  ; one channel per frame: count down note, parse next event, run envelope/decay
	jsr SoundIdCheckStub        ; $8181
	lda snd_pause_flag          ; $8184
	beq @loc_02_8190            ; $8187
	lda snd_channel_sound,x     ; $8189  ; (not seen executing)
	cmp #$27                    ; $818C  ; (not seen executing)
	bne TickChannels_Rts        ; $818E  ; (not seen executing)
@loc_02_8190:
	dec snd_note_timer,x        ; $8190
	bne @loc_02_81A7            ; $8193
	ldy #$00                    ; $8195
	lda snd_ptr_lo,x            ; $8197
	sta snd_data_ptr            ; $819A
	lda snd_ptr_hi,x            ; $819C
	sta snd_data_ptr+1          ; $819F
	lda snd_channel_flags,x     ; $81A1
	jmp ParseChannelData        ; $81A4
@loc_02_81A7:
	cpx #$02                    ; $81A7
	beq @loc_02_821C            ; $81A9
	bcs TickChannels_Rts        ; $81AB
	lda snd_channel_flags,x     ; $81AD
	and #$41                    ; $81B0
	bne TickChannels_Rts        ; $81B2
	lda snd_echo_ctrl,x         ; $81B4
	bmi @loc_02_81DD            ; $81B7
	lda snd_length_unit,x       ; $81B9  ; (not seen executing)
	sta snd_tmp                 ; $81BC  ; (not seen executing)
	lda snd_echo_ctrl,x         ; $81BE  ; (not seen executing)
	and #$10                    ; $81C1  ; (not seen executing)
	beq @loc_02_81CA            ; $81C3  ; (not seen executing)
	lda snd_tmp                 ; $81C5  ; (not seen executing)
	asl a                       ; $81C7  ; (not seen executing)
	sta snd_tmp                 ; $81C8  ; (not seen executing)
@loc_02_81CA:
	lda snd_note_timer,x        ; $81CA  ; (not seen executing)
@loc_02_81CD:
	sec                         ; $81CD  ; (not seen executing)
	sbc snd_tmp                 ; $81CE  ; (not seen executing)
	beq @loc_02_820C            ; $81D0  ; (not seen executing)
	bcs @loc_02_81CD            ; $81D2  ; (not seen executing)
@loc_02_81D4:
	lda snd_channel_flags,x     ; $81D4  ; (not seen executing)
	and #$06                    ; $81D7  ; (not seen executing)
	cmp #$06                    ; $81D9  ; (not seen executing)
	beq @loc_02_81EC            ; $81DB  ; (not seen executing)
@loc_02_81DD:
	lda snd_fx_flags,x          ; $81DD
	and #$10                    ; $81E0
	beq @loc_02_81EC            ; $81E2
	dec snd_vibrato_timer,x     ; $81E4  ; (not seen executing)
	bne @loc_02_81EC            ; $81E7  ; (not seen executing)
	inc snd_vibrato_timer,x     ; $81E9  ; (not seen executing)
@loc_02_81EC:
	dec snd_env_timer,x         ; $81EC
	bne @loc_02_820B            ; $81EF
	inc snd_env_timer,x         ; $81F1
	jsr CheckNoteRelease        ; $81F4
	lda snd_channel_flags,x     ; $81F7
	and #$06                    ; $81FA
	tay                         ; $81FC
	lda EnvelopePhaseHandlers,y ; $81FD
	sta snd_tmp                 ; $8200
	iny                         ; $8202
	lda EnvelopePhaseHandlers,y ; $8203
	sta snd_tmp+1               ; $8206
	jmp (snd_tmp)               ; $8208
@loc_02_820B:
	rts                         ; $820B  ; (not seen executing)
@loc_02_820C:
	lda snd_base_period_lo,x    ; $820C  ; (not seen executing)
	sta snd_period_lo           ; $820F  ; (not seen executing)
	lda snd_base_period_hi,x    ; $8211  ; (not seen executing)
	sta snd_period_hi           ; $8214  ; (not seen executing)
	jsr Unref_02_8831           ; $8216  ; (not seen executing)
	jmp @loc_02_81D4            ; $8219  ; (not seen executing)
@loc_02_821C:
	inc snd_tri_decay_timer     ; $821C
	lda snd_tri_decay_timer     ; $821F
	and #$40                    ; $8222
	bne @loc_02_8247            ; $8224
	lda snd_tri_decay_timer     ; $8226
	and #$0F                    ; $8229
	bne @loc_02_8247            ; $822B
	lda snd_volume,x            ; $822D
	beq @loc_02_8247            ; $8230
	cmp #$80                    ; $8232
	bcs @loc_02_8247            ; $8234
	lda snd_tri_linear          ; $8236
	sec                         ; $8239
	sbc #$40                    ; $823A
	bcc @loc_02_8247            ; $823C
	sta snd_tri_linear          ; $823E  ; (not seen executing)
	sta TRI_LINEAR              ; $8241  ; (not seen executing)
	jsr ApuDelay                ; $8244  ; (not seen executing)
@loc_02_8247:
	rts                         ; $8247

EnvelopeStep:  ; phase 0: pointer from EnvelopePtrTable[$1897,x], read next envelope byte
	lda snd_envelope_id,x       ; $8248
	asl a                       ; $824B
	tay                         ; $824C
	lda EnvelopePtrTable,y      ; $824D
	sta snd_tmp                 ; $8250
	iny                         ; $8252
	lda EnvelopePtrTable,y      ; $8253
	sta snd_tmp+1               ; $8256

EnvelopeReadByte:  ; byte at $189B,x: >= $FB control, hi nibble = hold frames, lo nibble = volume
	lda snd_env_pos,x           ; $8258
	tay                         ; $825B
	lda (snd_tmp),y             ; $825C
	cmp #$FB                    ; $825E
	bcs EnvelopeControlByte     ; $8260
	cmp #$10                    ; $8262
	bcc @loc_02_826D            ; $8264
	lsr a                       ; $8266
	lsr a                       ; $8267
	lsr a                       ; $8268
	lsr a                       ; $8269
	sta snd_env_timer,x         ; $826A
@loc_02_826D:
	inc snd_env_pos,x           ; $826D
	lda (snd_tmp),y             ; $8270
	and #$0F                    ; $8272
	beq SetChannelVolume        ; $8274
	sec                         ; $8276
	sbc snd_release_atten,x     ; $8277
	bcc @loc_02_8280            ; $827A
	beq @loc_02_8280            ; $827C
	bne SetChannelVolume        ; $827E
@loc_02_8280:
	lda #$01                    ; $8280  ; (not seen executing)

SetChannelVolume:  ; A -> $185B,x (current volume), then write it (falls into ApplyPitchSlide)
	sta snd_cur_volume,x        ; $8282

WriteChannelVolume:  ; envelope volume - attenuation, OR duty bits -> SQx_VOL
	ora snd_cur_volume,x        ; $8285
	beq @loc_02_8292            ; $8288
	sec                         ; $828A
	sbc snd_vol_attenuation,x   ; $828B
	bcc @loc_02_82AF            ; $828E
	beq @loc_02_82AF            ; $8290
@loc_02_8292:
	sta snd_tmp                 ; $8292
	lda snd_fx_flags,x          ; $8294
	and #$20                    ; $8297
	bne @loc_02_82B3            ; $8299
	lda snd_tmp                 ; $829B
	ora snd_duty,x              ; $829D
@loc_02_82A0:
	jsr ChannelRegisterOffset   ; $82A0
	bcs @loc_02_82AB            ; $82A3
	sta SQ1_VOL,x               ; $82A5
	jsr ApuDelay                ; $82A8
@loc_02_82AB:
	ldx snd_cur_channel         ; $82AB
	rts                         ; $82AE
@loc_02_82AF:
	lda #$01                    ; $82AF  ; (not seen executing)
	bne @loc_02_8292            ; $82B1  ; (not seen executing)
@loc_02_82B3:
	lda snd_duty_switch,x       ; $82B3  ; (not seen executing)
	and #$F0                    ; $82B6  ; (not seen executing)
	ora snd_tmp                 ; $82B8  ; (not seen executing)
	jmp @loc_02_82A0            ; $82BA  ; (not seen executing)

EnvelopeControlByte:  ; $FB-$FD loop mark, $FE nn loop nn times, $FF end -> sustain
	cmp #$FE                    ; $82BD
	beq @loc_02_82CF            ; $82BF
	bcs EnvelopeEnd             ; $82C1
	inc snd_env_pos,x           ; $82C3  ; (not seen executing)
	lda snd_env_pos,x           ; $82C6  ; (not seen executing)
	sta snd_env_loop_pos,x      ; $82C9  ; (not seen executing)
	jmp EnvelopeReadByte        ; $82CC  ; (not seen executing)
@loc_02_82CF:
	iny                         ; $82CF  ; (not seen executing)
	inc snd_env_loop_count,x    ; $82D0  ; (not seen executing)
	lda (snd_tmp),y             ; $82D3  ; (not seen executing)
	cmp snd_env_loop_count,x    ; $82D5  ; (not seen executing)
	bne @loc_02_82EB            ; $82D8  ; (not seen executing)
	lda #$00                    ; $82DA  ; (not seen executing)
	sta snd_env_loop_count,x    ; $82DC  ; (not seen executing)
	sta snd_env_loop_pos,x      ; $82DF  ; (not seen executing)
	inc snd_env_pos,x           ; $82E2  ; (not seen executing)
	inc snd_env_pos,x           ; $82E5  ; (not seen executing)
	jmp EnvelopeReadByte        ; $82E8  ; (not seen executing)
@loc_02_82EB:
	lda snd_env_loop_pos,x      ; $82EB  ; (not seen executing)
	sta snd_env_pos,x           ; $82EE  ; (not seen executing)
	jmp EnvelopeReadByte        ; $82F1  ; (not seen executing)
	.byte $DE, $9B, $18, $30, $49, $DE, $5B, $18, $30, $06, $BD, $5B, $18, $4C, $82, $82; $82F4 unread
	.byte $FE, $5B, $18, $60                                      ; $8304 unread
	lda snd_channel_flags,x     ; $8308
	and #$02                    ; $830B
	bne EnvelopeReleasePhase    ; $830D

CheckNoteRelease:  ; once remaining note time < $18A1,x switch envelope phase to 6 (release)
	lda snd_channel_flags,x     ; $830F
	and #$06                    ; $8312
	cmp #$06                    ; $8314
	beq Envelope_Rts            ; $8316
	lda snd_note_timer,x        ; $8318
	cmp snd_release_point,x     ; $831B
	bcs Envelope_Rts            ; $831E
	lda snd_channel_flags,x     ; $8320
	ora #$06                    ; $8323
	sta snd_channel_flags,x     ; $8325
	lda snd_duty_switch,x       ; $8328
	and #$0C                    ; $832B
	bne SetReleaseVolumeFixed   ; $832D
	jmp ReleaseDutySwitch       ; $832F

ReleaseDutySwitch:  ; $18B9,x bit1: enable alternate duty ($1872,x bit5) at release
	lda snd_duty_switch,x       ; $8332
	and #$02                    ; $8335
	beq @loc_02_8341            ; $8337
	lda snd_fx_flags,x          ; $8339  ; (not seen executing)
	ora #$20                    ; $833C  ; (not seen executing)
	sta snd_fx_flags,x          ; $833E  ; (not seen executing)
@loc_02_8341:
	rts                         ; $8341

EnvelopeEnd:  ; envelope $FF: phase bits -> 4 (sustain)
	lda snd_channel_flags,x     ; $8342
	ora #$04                    ; $8345
	and #$FD                    ; $8347
	sta snd_channel_flags,x     ; $8349

Envelope_Rts:  ; shared rts
	rts                         ; $834C

SetReleaseVolumeFixed:  ; release volume = ($18B9,x & $0C) >> 2
	lsr a                       ; $834D  ; (not seen executing)
	lsr a                       ; $834E  ; (not seen executing)
	sta snd_tmp                 ; $834F  ; (not seen executing)
	jsr ReleaseDutySwitch       ; $8351  ; (not seen executing)
	lda snd_tmp                 ; $8354  ; (not seen executing)
	jmp SetChannelVolume        ; $8356  ; (not seen executing)

EnvelopeReleasePhase:  ; phase 6: echo replay, then fade by release rate $18A5,x
	lda snd_echo_ctrl,x         ; $8359
	bmi @loc_02_8388            ; $835C
	sty snd_tmp                 ; $835E  ; (not seen executing)
	lda snd_echo_ctrl,x         ; $8360  ; (not seen executing)
	and #$0F                    ; $8363  ; (not seen executing)
	sta snd_tmp2                ; $8365  ; (not seen executing)
	lda snd_echo_index,x        ; $8367  ; (not seen executing)
	sec                         ; $836A  ; (not seen executing)
	sbc #$01                    ; $836B  ; (not seen executing)
	and #$03                    ; $836D  ; (not seen executing)
	sec                         ; $836F  ; (not seen executing)
	sbc snd_tmp2                ; $8370  ; (not seen executing)
	and #$03                    ; $8372  ; (not seen executing)
	cpx #$01                    ; $8374  ; (not seen executing)
	bne @loc_02_837A            ; $8376  ; (not seen executing)
	ora #$04                    ; $8378  ; (not seen executing)
@loc_02_837A:
	tay                         ; $837A  ; (not seen executing)
	lda snd_echo_period_lo,y    ; $837B  ; (not seen executing)
	sta snd_period_lo           ; $837E  ; (not seen executing)
	lda snd_echo_period_hi,y    ; $8380  ; (not seen executing)
	sta snd_period_hi           ; $8383  ; (not seen executing)
	jsr WriteChannelPeriodHi    ; $8385  ; (not seen executing)
@loc_02_8388:
	lda snd_duty_switch,x       ; $8388
	and #$0C                    ; $838B
	bne Envelope_Rts            ; $838D
	lda snd_envelope_id,x       ; $838F
	bmi @loc_02_83B9            ; $8392
	lda snd_env_pos,x           ; $8394
	bmi @loc_02_83B9            ; $8397
	dec snd_release_timer,x     ; $8399
	beq @loc_02_83A1            ; $839C
	jmp EnvelopeStep            ; $839E  ; (not seen executing)
@loc_02_83A1:
	inc snd_release_atten,x     ; $83A1
	lda snd_release_atten,x     ; $83A4
	cmp #$10                    ; $83A7
	bcc @loc_02_83B0            ; $83A9
	lda #$0F                    ; $83AB  ; (not seen executing)
	sta snd_release_atten,x     ; $83AD  ; (not seen executing)
@loc_02_83B0:
	lda snd_release_rate,x      ; $83B0
	sta snd_release_timer,x     ; $83B3
	jmp EnvelopeStep            ; $83B6
@loc_02_83B9:
	dec snd_release_timer,x     ; $83B9  ; (not seen executing)
	bne Envelope_Rts            ; $83BC  ; (not seen executing)
	lda snd_release_rate,x      ; $83BE  ; (not seen executing)
	sta snd_release_timer,x     ; $83C1  ; (not seen executing)
	dec snd_cur_volume,x        ; $83C4  ; (not seen executing)
	bmi @loc_02_83D2            ; $83C7  ; (not seen executing)
	lda #$01                    ; $83C9  ; (not seen executing)
	cmp snd_cur_volume,x        ; $83CB  ; (not seen executing)
	beq @loc_02_83D2            ; $83CE  ; (not seen executing)
	bcs @loc_02_83D8            ; $83D0  ; (not seen executing)
@loc_02_83D2:
	lda snd_cur_volume,x        ; $83D2  ; (not seen executing)
	jmp WriteChannelVolume      ; $83D5  ; (not seen executing)
@loc_02_83D8:
	inc snd_cur_volume,x        ; $83D8  ; (not seen executing)
	rts                         ; $83DB  ; (not seen executing)

Unref_02_83DC:
	lda snd_vibrato_id,x        ; $83DC  ; (not seen executing)
	asl a                       ; $83DF  ; (not seen executing)
	tay                         ; $83E0  ; (not seen executing)
	lda EnvelopePtrTable,y      ; $83E1  ; (not seen executing)
	sta snd_tmp                 ; $83E4  ; (not seen executing)
	iny                         ; $83E6  ; (not seen executing)
	lda EnvelopePtrTable,y      ; $83E7  ; (not seen executing)
	sta snd_tmp+1               ; $83EA  ; (not seen executing)
	lda snd_vibrato_pos,x       ; $83EC  ; (not seen executing)
	tay                         ; $83EF  ; (not seen executing)
	lda (snd_tmp),y             ; $83F0  ; (not seen executing)
	cmp #$FB                    ; $83F2  ; (not seen executing)
	bcs VibratoControlByte      ; $83F4  ; (not seen executing)
	cmp #$10                    ; $83F6  ; (not seen executing)
	bcc @loc_02_8401            ; $83F8  ; (not seen executing)
	lsr a                       ; $83FA  ; (not seen executing)
	lsr a                       ; $83FB  ; (not seen executing)
	lsr a                       ; $83FC  ; (not seen executing)
	lsr a                       ; $83FD  ; (not seen executing)
	sta snd_vibrato_timer,x     ; $83FE  ; (not seen executing)
@loc_02_8401:
	inc snd_vibrato_pos,x       ; $8401  ; (not seen executing)
	lda (snd_tmp),y             ; $8404  ; (not seen executing)
	and #$0F                    ; $8406  ; (not seen executing)
	sta snd_tmp                 ; $8408  ; (not seen executing)
	cmp #$08                    ; $840A  ; (not seen executing)
	bcs @loc_02_8415            ; $840C  ; (not seen executing)
	jsr MulByVibratoDepth       ; $840E  ; (not seen executing)
	jsr AddToNotePeriod         ; $8411  ; (not seen executing)
	rts                         ; $8414  ; (not seen executing)
@loc_02_8415:
	lda #$10                    ; $8415  ; (not seen executing)
	sec                         ; $8417  ; (not seen executing)
	sbc snd_tmp                 ; $8418  ; (not seen executing)
	sta snd_tmp                 ; $841A  ; (not seen executing)
	jsr MulByVibratoDepth       ; $841C  ; (not seen executing)
	jsr SubFromNotePeriod       ; $841F  ; (not seen executing)
	rts                         ; $8422  ; (not seen executing)

MulByVibratoDepth:  ; $E2 *= $18AF,x (vibrato depth)
	lda snd_vibrato_depth,x     ; $8423  ; (not seen executing)
	tax                         ; $8426  ; (not seen executing)
	lda snd_tmp                 ; $8427  ; (not seen executing)
@loc_02_8429:
	dex                         ; $8429  ; (not seen executing)
	beq @loc_02_8432            ; $842A  ; (not seen executing)
	clc                         ; $842C  ; (not seen executing)
	adc snd_tmp                 ; $842D  ; (not seen executing)
	jmp @loc_02_8429            ; $842F  ; (not seen executing)
@loc_02_8432:
	ldx snd_cur_channel         ; $8432  ; (not seen executing)
	sta snd_tmp                 ; $8435  ; (not seen executing)
	rts                         ; $8437  ; (not seen executing)

AddToNotePeriod:  ; ($EC,$ED) = base period ($1891/$1894,x) + A
	clc                         ; $8438  ; (not seen executing)
	adc snd_base_period_lo,x    ; $8439  ; (not seen executing)
	sta snd_period_lo           ; $843C  ; (not seen executing)
	bcc @loc_02_8448            ; $843E  ; (not seen executing)
	lda snd_base_period_hi,x    ; $8440  ; (not seen executing)
	sta snd_period_hi           ; $8443  ; (not seen executing)
	inc snd_period_hi           ; $8445  ; (not seen executing)
	rts                         ; $8447  ; (not seen executing)
@loc_02_8448:
	lda snd_base_period_hi,x    ; $8448  ; (not seen executing)
	sta snd_period_hi           ; $844B  ; (not seen executing)
	rts                         ; $844D  ; (not seen executing)

SubFromNotePeriod:  ; ($EC,$ED) = base period - $E2
	lda snd_base_period_lo,x    ; $844E  ; (not seen executing)
	sec                         ; $8451  ; (not seen executing)
	sbc snd_tmp                 ; $8452  ; (not seen executing)
	bcs @loc_02_8460            ; $8454  ; (not seen executing)
	sta snd_period_lo           ; $8456  ; (not seen executing)
	lda snd_base_period_hi,x    ; $8458  ; (not seen executing)
	sta snd_period_hi           ; $845B  ; (not seen executing)
	dec snd_period_hi           ; $845D  ; (not seen executing)
	rts                         ; $845F  ; (not seen executing)
@loc_02_8460:
	sta snd_period_lo           ; $8460  ; (not seen executing)
	lda snd_base_period_hi,x    ; $8462  ; (not seen executing)
	sta snd_period_hi           ; $8465  ; (not seen executing)
	rts                         ; $8467  ; (not seen executing)

VibratoControlByte:  ; vibrato table control bytes $FB-$FD/$FE/$FF (as volume envelope)
	cmp #$FE                    ; $8468  ; (not seen executing)
	beq @loc_02_847A            ; $846A  ; (not seen executing)
	bcs @loc_02_849F            ; $846C  ; (not seen executing)
	inc snd_vibrato_pos,x       ; $846E  ; (not seen executing)
	lda snd_vibrato_pos,x       ; $8471  ; (not seen executing)
	sta snd_vibrato_loop_pos,x  ; $8474  ; (not seen executing)
	jmp Unref_02_83DC           ; $8477  ; (not seen executing)
@loc_02_847A:
	iny                         ; $847A  ; (not seen executing)
	inc snd_vibrato_loop_count,x; $847B  ; (not seen executing)
	lda (snd_tmp),y             ; $847E  ; (not seen executing)
	cmp snd_vibrato_loop_count,x; $8480  ; (not seen executing)
	bne @loc_02_8496            ; $8483  ; (not seen executing)
	lda #$00                    ; $8485  ; (not seen executing)
	sta snd_vibrato_loop_count,x; $8487  ; (not seen executing)
	sta snd_vibrato_loop_pos,x  ; $848A  ; (not seen executing)
	inc snd_vibrato_pos,x       ; $848D  ; (not seen executing)
	inc snd_vibrato_pos,x       ; $8490  ; (not seen executing)
	jmp Unref_02_83DC           ; $8493  ; (not seen executing)
@loc_02_8496:
	lda snd_vibrato_loop_pos,x  ; $8496  ; (not seen executing)
	sta snd_vibrato_pos,x       ; $8499  ; (not seen executing)
	jmp Unref_02_83DC           ; $849C  ; (not seen executing)
@loc_02_849F:
	lda #$FF                    ; $849F  ; (not seen executing)
	sta snd_vibrato_timer,x     ; $84A1  ; (not seen executing)
	rts                         ; $84A4  ; (not seen executing)

ParseChannelData:  ; A = $1813,x flags: bit0 set -> ParseSfxData, else ParseMusicData
	lsr a                       ; $84A5
	bcc ParseMusicData          ; $84A6
	jmp ParseSfxData            ; $84A8

ParseMusicData:  ; music format: $00-$BF note, $Cn rest, $Dn instrument, $En octave/ext, $Fn control
	lda snd_cur_channel         ; $84AB
	cmp #$03                    ; $84AE
	beq ParseDrumData           ; $84B0
	lda (snd_data_ptr),y        ; $84B2
	and #$F0                    ; $84B4
	cmp #$C0                    ; $84B6
	bcs @loc_02_84BD            ; $84B8
	jmp MusicNote               ; $84BA
@loc_02_84BD:
	and #$30                    ; $84BD
	lsr a                       ; $84BF
	lsr a                       ; $84C0
	lsr a                       ; $84C1
	tax                         ; $84C2
	lda MusicCmdHandlers,x      ; $84C3
	sta snd_tmp                 ; $84C6
	inx                         ; $84C8
	lda MusicCmdHandlers,x      ; $84C9
	sta snd_tmp+1               ; $84CC
	ldx snd_cur_channel         ; $84CE
	lda (snd_data_ptr),y        ; $84D1
	and #$0F                    ; $84D3
	jmp (snd_tmp)               ; $84D5

ParseDrumData:  ; channel 3 (drum track) format
	lda (snd_data_ptr),y        ; $84D8  ; (not seen executing)
	and #$F0                    ; $84DA  ; (not seen executing)
	cmp #$F0                    ; $84DC  ; (not seen executing)
	bne @loc_02_84EE            ; $84DE  ; (not seen executing)
	lda (snd_data_ptr),y        ; $84E0  ; (not seen executing)
	and #$0F                    ; $84E2  ; (not seen executing)
	cmp #$0B                    ; $84E4  ; (not seen executing)
	bcs @loc_02_84EB            ; $84E6  ; (not seen executing)
	jmp SetNoteLength           ; $84E8  ; (not seen executing)
@loc_02_84EB:
	jmp ControlCmd              ; $84EB  ; (not seen executing)
@loc_02_84EE:
	cmp #$E0                    ; $84EE  ; (not seen executing)
	beq DrumCmdSelectKit        ; $84F0  ; (not seen executing)
	cmp #$D0                    ; $84F2  ; (not seen executing)
	beq @loc_02_84F9            ; $84F4  ; (not seen executing)
	jmp SetNoteLength           ; $84F6  ; (not seen executing)
@loc_02_84F9:
	lda (snd_data_ptr),y        ; $84F9  ; (not seen executing)
	and #$0F                    ; $84FB  ; (not seen executing)
	sta snd_length_unit,x       ; $84FD  ; (not seen executing)
	lda snd_channel_flags,x     ; $8500  ; (not seen executing)
	and #$7F                    ; $8503  ; (not seen executing)
	sta snd_channel_flags,x     ; $8505  ; (not seen executing)
	iny                         ; $8508  ; (not seen executing)
	jmp ParseDrumData           ; $8509  ; (not seen executing)

Unref_02_850C:
	lda (snd_data_ptr),y        ; $850C  ; (not seen executing)
	lsr a                       ; $850E  ; (not seen executing)
	lsr a                       ; $850F  ; (not seen executing)
	lsr a                       ; $8510  ; (not seen executing)
	lsr a                       ; $8511  ; (not seen executing)
	cmp #$0F                    ; $8512  ; (not seen executing)
	bne @loc_02_851C            ; $8514  ; (not seen executing)
	lda #$0F                    ; $8516  ; (not seen executing)
	sta SND_CHN                 ; $8518  ; (not seen executing)
	rts                         ; $851B  ; (not seen executing)
@loc_02_851C:
	cmp #$0C                    ; $851C  ; (not seen executing)
	bne @loc_02_8521            ; $851E  ; (not seen executing)
	rts                         ; $8520  ; (not seen executing)
@loc_02_8521:
	tax                         ; $8521  ; (not seen executing)
	lda snd_ch3_flags           ; $8522  ; (not seen executing)
	bmi PlayDrumKitSample       ; $8525  ; (not seen executing)
	lda DrumSoundTable,x        ; $8527  ; (not seen executing)
	ldx snd_cur_channel         ; $852A  ; (not seen executing)
	cmp #$37                    ; $852D  ; (not seen executing)
	bcs PlayDmcSound            ; $852F  ; (not seen executing)
	jmp PlayDrumSound           ; $8531  ; (not seen executing)

DrumCmdSelectKit:  ; drum $En: use DMC kit, $1884 = 3/$0F/$1B by n
	lda snd_channel_flags,x     ; $8534  ; (not seen executing)
	ora #$80                    ; $8537  ; (not seen executing)
	sta snd_channel_flags,x     ; $8539  ; (not seen executing)
	lda (snd_data_ptr),y        ; $853C  ; (not seen executing)
	and #$0F                    ; $853E  ; (not seen executing)
	cmp #$04                    ; $8540  ; (not seen executing)
	bne @loc_02_854D            ; $8542  ; (not seen executing)
	lda #$03                    ; $8544  ; (not seen executing)
	sta snd_drum_kit_offset     ; $8546  ; (not seen executing)
@loc_02_8549:
	iny                         ; $8549  ; (not seen executing)
	jmp ParseDrumData           ; $854A  ; (not seen executing)
@loc_02_854D:
	cmp #$03                    ; $854D  ; (not seen executing)
	bne @loc_02_8556            ; $854F  ; (not seen executing)
	lda #$0F                    ; $8551  ; (not seen executing)
	sta snd_drum_kit_offset     ; $8553  ; (not seen executing)
@loc_02_8556:
	bne @loc_02_8549            ; $8556  ; (not seen executing)
	lda #$1B                    ; $8558  ; (not seen executing)
	sta snd_drum_kit_offset     ; $855A  ; (not seen executing)
	bne @loc_02_8549            ; $855D  ; (not seen executing)

PlayDrumKitSample:  ; DMC sample = drum number + $1884
	txa                         ; $855F  ; (not seen executing)
	clc                         ; $8560  ; (not seen executing)
	adc snd_drum_kit_offset     ; $8561  ; (not seen executing)
	bne PlayDmcSample           ; $8564  ; (not seen executing)

PlayDmcSound:  ; sound numbers >= $37: DMC sample (A - $35)
	sec                         ; $8566  ; (not seen executing)
	sbc #$35                    ; $8567  ; (not seen executing)
	sta snd_new_sound           ; $8569  ; (not seen executing)
	lda snd_new_sound           ; $856C  ; (not seen executing)

PlayDmcSample:  ; A = sample index: DMC registers from DmcSample* (4 bytes per sample)
	asl a                       ; $856F  ; (not seen executing)
	asl a                       ; $8570  ; (not seen executing)
	tax                         ; $8571  ; (not seen executing)
	lda #$0F                    ; $8572  ; (not seen executing)
	sta SND_CHN                 ; $8574  ; (not seen executing)
	lda DmcSampleFreq,x         ; $8577  ; (not seen executing)
	sta DMC_FREQ                ; $857A  ; (not seen executing)
	lda DmcSampleRaw,x          ; $857D  ; (not seen executing)
	sta DMC_RAW                 ; $8580  ; (not seen executing)
	lda DmcSampleStart,x        ; $8583  ; (not seen executing)
	sta DMC_START               ; $8586  ; (not seen executing)
	lda DmcSampleLength,x       ; $8589  ; (not seen executing)
	sta DMC_LEN                 ; $858C  ; (not seen executing)
	lda #$1F                    ; $858F  ; (not seen executing)
	sta SND_CHN                 ; $8591  ; (not seen executing)
	ldx #$03                    ; $8594  ; (not seen executing)
	rts                         ; $8596  ; (not seen executing)

ParseSfxData:  ; sfx/register format: $0n ctl [sweep] = set length+duty, $VP [lo] = volume + raw period
	lda (snd_data_ptr),y        ; $8597
	cmp #$E6                    ; $8599
	bcs @loc_02_85A0            ; $859B
	jmp @loc_02_85B5            ; $859D
@loc_02_85A0:
	cmp #$F0                    ; $85A0
	bcc @loc_02_85B1            ; $85A2
	and #$0F                    ; $85A4
	cmp #$0B                    ; $85A6
	bcc @loc_02_85AD            ; $85A8
	jmp ControlCmd              ; $85AA
@loc_02_85AD:
	lda (snd_data_ptr),y        ; $85AD
	bne @loc_02_85B5            ; $85AF
@loc_02_85B1:
	cpx #$05                    ; $85B1
	beq @loc_02_85B5            ; $85B3
@loc_02_85B5:
	and #$F0                    ; $85B5
	cmp #$00                    ; $85B7
	bne @loc_02_862E            ; $85B9
	lda (snd_data_ptr),y        ; $85BB
	and #$0F                    ; $85BD
	bne @loc_02_85C4            ; $85BF
	jmp @loc_02_862E            ; $85C1
@loc_02_85C4:
	sta snd_length_unit,x       ; $85C4
	lda snd_channel_flags,x     ; $85C7
	and #$F9                    ; $85CA
	sta snd_channel_flags,x     ; $85CC
	iny                         ; $85CF
	lda (snd_data_ptr),y        ; $85D0
	cpx #$02                    ; $85D2
	beq @loc_02_861C            ; $85D4
	cpx #$05                    ; $85D6
	bne @loc_02_85E2            ; $85D8
	lda #$30                    ; $85DA
	sta snd_duty,x              ; $85DC
	jmp @loc_02_8626            ; $85DF
@loc_02_85E2:
	sta snd_duty,x              ; $85E2
	iny                         ; $85E5
	lda (snd_data_ptr),y        ; $85E6
	cmp #$88                    ; $85E8
	beq @loc_02_860F            ; $85EA
	lda snd_channel_flags,x     ; $85EC
	ora #$80                    ; $85EF
	sta snd_channel_flags,x     ; $85F1
	lda (snd_data_ptr),y        ; $85F4
@loc_02_85F6:
	cpx #$04                    ; $85F6
	bne @loc_02_85FD            ; $85F8
	sta snd_sfx_sweep           ; $85FA
@loc_02_85FD:
	jsr ChannelRegisterOffset   ; $85FD
	bcs @loc_02_8608            ; $8600
	sta SQ1_SWEEP,x             ; $8602
	jsr ApuDelay                ; $8605
@loc_02_8608:
	ldx snd_cur_channel         ; $8608
	iny                         ; $860B
@loc_02_860C:
	jmp ParseSfxData            ; $860C
@loc_02_860F:
	lda snd_channel_flags,x     ; $860F
	and #$7F                    ; $8612
	sta snd_channel_flags,x     ; $8614
	lda #$7F                    ; $8617
	jmp @loc_02_85F6            ; $8619
@loc_02_861C:
	sta TRI_LINEAR              ; $861C  ; (not seen executing)
	jsr ApuDelay                ; $861F  ; (not seen executing)
	iny                         ; $8622  ; (not seen executing)
	jmp ParseSfxData            ; $8623  ; (not seen executing)
@loc_02_8626:
	cmp #$00                    ; $8626
	bne @loc_02_860C            ; $8628
	iny                         ; $862A  ; (not seen executing)
	jmp ParseSfxData            ; $862B  ; (not seen executing)
@loc_02_862E:
	cpx #$05                    ; $862E
	bne @loc_02_8639            ; $8630
	lda (snd_data_ptr),y        ; $8632
	cmp #$10                    ; $8634
	bne @loc_02_8639            ; $8636
	iny                         ; $8638  ; (not seen executing)
@loc_02_8639:
	lda snd_length_unit,x       ; $8639
	sta snd_note_timer,x        ; $863C
	lda (snd_data_ptr),y        ; $863F
	cpx #$02                    ; $8641
	beq @loc_02_8668            ; $8643
	lsr a                       ; $8645
	lsr a                       ; $8646
	lsr a                       ; $8647
	lsr a                       ; $8648
	sta snd_volume,x            ; $8649
	cpx #$05                    ; $864C
	beq @loc_02_865A            ; $864E
	lda snd_duty,x              ; $8650
	and #$10                    ; $8653
	beq @loc_02_8684            ; $8655
	lda snd_volume,x            ; $8657
@loc_02_865A:
	ora snd_duty,x              ; $865A
@loc_02_865D:
	jsr ChannelRegisterOffset   ; $865D
	bcs @loc_02_8668            ; $8660
	sta SQ1_VOL,x               ; $8662
	jsr ApuDelay                ; $8665
@loc_02_8668:
	ldx snd_cur_channel         ; $8668
	lda (snd_data_ptr),y        ; $866B
	and #$0F                    ; $866D
	cpx #$05                    ; $866F
	beq @loc_02_867C            ; $8671
	sta snd_period_hi           ; $8673
	lda (snd_data_ptr),y        ; $8675
	beq @loc_02_867C            ; $8677
	iny                         ; $8679
	lda (snd_data_ptr),y        ; $867A
@loc_02_867C:
	sta snd_period_lo           ; $867C
	jsr WriteChannelRegisters   ; $867E
	jmp SaveChannelDataPtr      ; $8681
@loc_02_8684:
	lda snd_duty,x              ; $8684  ; (not seen executing)
	jmp @loc_02_865D            ; $8687  ; (not seen executing)

TriangleNoteStart:  ; TRI_LINEAR = $1863 scaled by note length, then pitch
	lda (snd_data_ptr),y        ; $868A
	and #$0F                    ; $868C
	tax                         ; $868E
	inx                         ; $868F
	lda #$00                    ; $8690
	sta snd_tri_decay_timer     ; $8692
	lda snd_tri_linear_param    ; $8695
	sta snd_tmp                 ; $8698
	beq @loc_02_86B3            ; $869A
	cmp #$80                    ; $869C
	bcs @loc_02_86CA            ; $869E
	inc snd_tmp                 ; $86A0
	lda snd_tmp                 ; $86A2
@loc_02_86A4:
	dex                         ; $86A4
	beq @loc_02_86AF            ; $86A5
	clc                         ; $86A7
	adc snd_tmp                 ; $86A8
	bcs @loc_02_86B3            ; $86AA
	jmp @loc_02_86A4            ; $86AC
@loc_02_86AF:
	cmp #$80                    ; $86AF
	bcc @loc_02_86B5            ; $86B1
@loc_02_86B3:
	lda #$90                    ; $86B3  ; (not seen executing)
@loc_02_86B5:
	sta TRI_LINEAR              ; $86B5
	jsr ApuDelay                ; $86B8
	sta snd_tri_linear          ; $86BB
	ldx snd_cur_channel         ; $86BE
	lda snd_fx_flags,x          ; $86C1
	bpl @loc_02_86C7            ; $86C4
	rts                         ; $86C6  ; (not seen executing)
@loc_02_86C7:
	jmp ComputeNotePeriod       ; $86C7
@loc_02_86CA:
	sec                         ; $86CA  ; (not seen executing)
	sbc #$80                    ; $86CB  ; (not seen executing)
	jmp @loc_02_86B5            ; $86CD  ; (not seen executing)

NoteStartNoEnvelope:  ; $1897 bit7: fixed volume $1861,x, envelope phase 2 (linear decay)
	lda #$01                    ; $86D0  ; (not seen executing)
	sta snd_env_timer,x         ; $86D2  ; (not seen executing)
	lda snd_volume,x            ; $86D5  ; (not seen executing)
	jsr SetChannelVolume        ; $86D8  ; (not seen executing)
	lda snd_envelope_id,x       ; $86DB  ; (not seen executing)
	and #$0F                    ; $86DE  ; (not seen executing)
	sta snd_env_pos,x           ; $86E0  ; (not seen executing)
	lda snd_channel_flags,x     ; $86E3  ; (not seen executing)
	and #$BB                    ; $86E6  ; (not seen executing)
	ora #$02                    ; $86E8  ; (not seen executing)
	sta snd_channel_flags,x     ; $86EA  ; (not seen executing)
	lda snd_fx_flags,x          ; $86ED  ; (not seen executing)
	and #$DF                    ; $86F0  ; (not seen executing)
	sta snd_fx_flags,x          ; $86F2  ; (not seen executing)
	jmp ComputeNotePeriod       ; $86F5  ; (not seen executing)

ResetNoteDuty:  ; alternate duty ($1872,x bit5) on only if $18B9,x bit0
	lda snd_fx_flags,x          ; $86F8
	and #$DF                    ; $86FB
	sta snd_fx_flags,x          ; $86FD
	lda snd_duty_switch,x       ; $8700
	lsr a                       ; $8703
	bcc @loc_02_870E            ; $8704
	lda snd_fx_flags,x          ; $8706  ; (not seen executing)
	ora #$20                    ; $8709  ; (not seen executing)
	sta snd_fx_flags,x          ; $870B  ; (not seen executing)
@loc_02_870E:
	rts                         ; $870E

LookupPeriodNegTranspose:  ; negative transpose: index into NotePeriodTableLowOctave
	and #$7F                    ; $870F  ; (not seen executing)
	sta snd_tmp2                ; $8711  ; (not seen executing)
	txa                         ; $8713  ; (not seen executing)
	sec                         ; $8714  ; (not seen executing)
	sbc snd_tmp2                ; $8715  ; (not seen executing)
	bcs LookupNotePeriodIndexed ; $8717  ; (not seen executing)
	sec                         ; $8719  ; (not seen executing)
	sbc #$E8                    ; $871A  ; (not seen executing)
	tax                         ; $871C  ; (not seen executing)
	lda NotePeriodTableLowOctave,x; $871D  ; (not seen executing)
	sta snd_period_lo           ; $8720  ; (not seen executing)
	inx                         ; $8722  ; (not seen executing)
	lda NotePeriodTableLowOctave,x; $8723  ; (not seen executing)
	sta snd_period_hi           ; $8726  ; (not seen executing)
	jmp ShiftPeriodForOctave    ; $8728  ; (not seen executing)

MusicNote:  ; note byte: hi nibble pitch, lo nibble length multiplier
	jsr SetNoteLength           ; $872B
	cpx #$02                    ; $872E
	bne @loc_02_8735            ; $8730
	jmp TriangleNoteStart       ; $8732
@loc_02_8735:
	jsr ResetNoteDuty           ; $8735
	lda snd_envelope_id,x       ; $8738
	bmi NoteStartNoEnvelope     ; $873B
	lda #$00                    ; $873D
	sta snd_release_atten,x     ; $873F
	sta snd_env_pos,x           ; $8742
	sta snd_env_loop_pos,x      ; $8745
	sta snd_env_loop_count,x    ; $8748
	sta snd_env_timer,x         ; $874B
	inc snd_env_timer,x         ; $874E
	sty snd_tmp2                ; $8751
	jsr EnvelopeStep            ; $8753
	ldy snd_tmp2                ; $8756
	lda snd_channel_flags,x     ; $8758
	and #$B9                    ; $875B
	sta snd_channel_flags,x     ; $875D
	lda snd_fx_flags,x          ; $8760
	and #$DF                    ; $8763
	sta snd_fx_flags,x          ; $8765

ComputeNotePeriod:  ; pitch*2 (+ transpose $188E,x) -> period, shifted by octave
	lda (snd_data_ptr),y        ; $8768
	and #$F0                    ; $876A
	lsr a                       ; $876C
	lsr a                       ; $876D
	lsr a                       ; $876E
	tax                         ; $876F
	tya                         ; $8770
	pha                         ; $8771
	ldy snd_cur_channel         ; $8772
	lda snd_transpose,y         ; $8775
	beq LookupNotePeriod        ; $8778
	bmi LookupPeriodNegTranspose; $877A
	txa                         ; $877C
	clc                         ; $877D
	adc snd_transpose,y         ; $877E

LookupNotePeriodIndexed:  ; tax, then NotePeriodTable lookup
	tax                         ; $8781

LookupNotePeriod:  ; ($EC,$ED) = NotePeriodTable[x]
	lda NotePeriodTable,x       ; $8782
	sta snd_period_lo           ; $8785
	inx                         ; $8787
	lda NotePeriodTable,x       ; $8788
	sta snd_period_hi           ; $878B

ShiftPeriodForOctave:  ; period >>= (5 - $188B,x), store base period $1891/$1894,x
	pla                         ; $878D
	tay                         ; $878E
	ldx snd_cur_channel         ; $878F
	lda snd_octave,x            ; $8792
	tax                         ; $8795
@loc_02_8796:
	cpx #$05                    ; $8796
	beq @loc_02_87A1            ; $8798
	lsr snd_period_hi           ; $879A
	ror snd_period_lo           ; $879C
	inx                         ; $879E
	bne @loc_02_8796            ; $879F
@loc_02_87A1:
	ldx snd_cur_channel         ; $87A1
	lda snd_period_lo           ; $87A4
	sta snd_base_period_lo,x    ; $87A6
	lda snd_period_hi           ; $87A9
	sta snd_base_period_hi,x    ; $87AB
	cpx #$02                    ; $87AE
	beq @loc_02_87CD            ; $87B0
	lda snd_echo_ctrl,x         ; $87B2
	bmi @loc_02_87BA            ; $87B5
	jsr Unref_02_8831           ; $87B7  ; (not seen executing)
@loc_02_87BA:
	lda snd_fx_flags,x          ; $87BA
	and #$10                    ; $87BD
	beq @loc_02_87CD            ; $87BF
	lda snd_vibrato_delay,x     ; $87C1  ; (not seen executing)
	bne @loc_02_87CD            ; $87C4  ; (not seen executing)
	tya                         ; $87C6  ; (not seen executing)
	pha                         ; $87C7  ; (not seen executing)
	jsr Unref_02_83DC           ; $87C8  ; (not seen executing)
	pla                         ; $87CB  ; (not seen executing)
	tay                         ; $87CC  ; (not seen executing)
@loc_02_87CD:
	jsr WriteChannelRegisters   ; $87CD
	jmp SaveChannelDataPtr      ; $87D0

WriteChannelRegisters:
	cpx #$05                    ; $87D3
	beq WriteChannelPeriodHi    ; $87D5
	jsr ApplyDetune             ; $87D7
	cpx #$02                    ; $87DA
	beq WriteChannelPeriodHi    ; $87DC
	lda snd_fx_flags,x          ; $87DE
	and #$10                    ; $87E1
	beq @loc_02_87ED            ; $87E3
	lda snd_vibrato_timer,x     ; $87E5  ; (not seen executing)
	cmp #$FF                    ; $87E8  ; (not seen executing)
	bne @loc_02_87ED            ; $87EA  ; (not seen executing)
	rts                         ; $87EC  ; (not seen executing)
@loc_02_87ED:
	lda snd_period_hi           ; $87ED
	cmp snd_period_hi_shadow,x  ; $87EF
	bne WritePeriodHi_A         ; $87F2
	lda snd_channel_flags,x     ; $87F4
	and #$81                    ; $87F7
	cmp #$81                    ; $87F9
	beq WriteChannelPeriodHi    ; $87FB
	lda snd_duty,x              ; $87FD
	and #$10                    ; $8800
	bne WritePeriodLo           ; $8802

WriteChannelPeriodHi:
	lda snd_period_hi           ; $8804

WritePeriodHi_A:  ; A -> $1855,x shadow and SQ1_HI,x (| 8)
	sta snd_period_hi_shadow,x  ; $8806
	ora #$08                    ; $8809
	jsr ChannelRegisterOffset   ; $880B
	bcs WritePeriodLo           ; $880E
	sta SQ1_HI,x                ; $8810
	jsr ApuDelay                ; $8813

WritePeriodLo:  ; $EC -> $18A9,x shadow (squares) and SQ1_LO,x
	lda snd_period_lo           ; $8816
	ldx snd_cur_channel         ; $8818
	cpx #$02                    ; $881B
	bcs @loc_02_8822            ; $881D
	sta snd_period_lo_shadow,x  ; $881F
@loc_02_8822:
	jsr ChannelRegisterOffset   ; $8822
	bcs @loc_02_882D            ; $8825
	sta SQ1_LO,x                ; $8827
	jsr ApuDelay                ; $882A
@loc_02_882D:
	ldx snd_cur_channel         ; $882D
	rts                         ; $8830

Unref_02_8831:
	sty snd_tmp                 ; $8831  ; (not seen executing)
	lda snd_echo_index,x        ; $8833  ; (not seen executing)
	cpx #$01                    ; $8836  ; (not seen executing)
	bne @loc_02_883C            ; $8838  ; (not seen executing)
	ora #$04                    ; $883A  ; (not seen executing)
@loc_02_883C:
	tay                         ; $883C  ; (not seen executing)
	lda snd_period_hi           ; $883D  ; (not seen executing)
	sta snd_echo_period_hi,y    ; $883F  ; (not seen executing)
	lda snd_period_lo           ; $8842  ; (not seen executing)
	sta snd_echo_period_lo,y    ; $8844  ; (not seen executing)
	lda snd_echo_ctrl,x         ; $8847  ; (not seen executing)
	and #$40                    ; $884A  ; (not seen executing)
	beq @loc_02_8869            ; $884C  ; (not seen executing)
	lda snd_echo_ctrl,x         ; $884E  ; (not seen executing)
	and #$BF                    ; $8851  ; (not seen executing)
	sta snd_echo_ctrl,x         ; $8853  ; (not seen executing)
	lda #$03                    ; $8856  ; (not seen executing)
	sta snd_tmp2                ; $8858  ; (not seen executing)
@loc_02_885A:
	iny                         ; $885A  ; (not seen executing)
	lda snd_period_hi           ; $885B  ; (not seen executing)
	sta snd_echo_period_hi,y    ; $885D  ; (not seen executing)
	lda snd_period_lo           ; $8860  ; (not seen executing)
	sta snd_echo_period_lo,y    ; $8862  ; (not seen executing)
	dec snd_tmp2                ; $8865  ; (not seen executing)
	bne @loc_02_885A            ; $8867  ; (not seen executing)
@loc_02_8869:
	ldy snd_tmp                 ; $8869  ; (not seen executing)
	inc snd_echo_index,x        ; $886B  ; (not seen executing)
	lda snd_echo_index,x        ; $886E  ; (not seen executing)
	and #$03                    ; $8871  ; (not seen executing)
	sta snd_echo_index,x        ; $8873  ; (not seen executing)
	rts                         ; $8876  ; (not seen executing)

ApplyDetune:  ; ($EC,$ED) +/- $1886,x (bit7 set = add low 7 bits, else subtract)
	lda snd_detune,x            ; $8877
	sta snd_tmp                 ; $887A
	beq @loc_02_888F            ; $887C
	bpl @loc_02_8890            ; $887E  ; (not seen executing)
	and #$7F                    ; $8880  ; (not seen executing)
	sta snd_tmp                 ; $8882  ; (not seen executing)
	lda snd_period_lo           ; $8884  ; (not seen executing)
	clc                         ; $8886  ; (not seen executing)
	adc snd_tmp                 ; $8887  ; (not seen executing)
	sta snd_period_lo           ; $8889  ; (not seen executing)
	bcc @loc_02_888F            ; $888B  ; (not seen executing)
	inc snd_period_hi           ; $888D  ; (not seen executing)
@loc_02_888F:
	rts                         ; $888F
@loc_02_8890:
	lda snd_period_lo           ; $8890  ; (not seen executing)
	sec                         ; $8892  ; (not seen executing)
	sbc snd_tmp                 ; $8893  ; (not seen executing)
	sta snd_period_lo           ; $8895  ; (not seen executing)
	bcs @loc_02_889B            ; $8897  ; (not seen executing)
	dec snd_period_hi           ; $8899  ; (not seen executing)
@loc_02_889B:
	rts                         ; $889B  ; (not seen executing)

DrumNote:  ; channel 3: save pointer, play drum (Unref_02_850C)
	jsr SaveChannelDataPtr      ; $889C  ; (not seen executing)
	dey                         ; $889F  ; (not seen executing)
	jmp Unref_02_850C           ; $88A0  ; (not seen executing)

SetNoteLength:  ; length multiplier = low nibble of data byte
	lda (snd_data_ptr),y        ; $88A3
	and #$0F                    ; $88A5

SetNoteLengthA:  ; $1801,x = $180D,x * A (0 = 1x); reset vibrato, compute release point
	sta snd_tmp                 ; $88A7
	beq @loc_02_88B8            ; $88A9
	lda snd_length_unit,x       ; $88AB
@loc_02_88AE:
	clc                         ; $88AE
	adc snd_length_unit,x       ; $88AF
	dec snd_tmp                 ; $88B2
	bne @loc_02_88AE            ; $88B4
	beq @loc_02_88BB            ; $88B6
@loc_02_88B8:
	lda snd_length_unit,x       ; $88B8
@loc_02_88BB:
	sta snd_note_timer,x        ; $88BB
	cpx #$02                    ; $88BE
	bcs @loc_02_88DD            ; $88C0
	lda snd_fx_flags,x          ; $88C2
	and #$10                    ; $88C5
	beq @loc_02_88DD            ; $88C7
	lda snd_vibrato_delay,x     ; $88C9  ; (not seen executing)
	sta snd_vibrato_timer,x     ; $88CC  ; (not seen executing)
	inc snd_vibrato_timer,x     ; $88CF  ; (not seen executing)
	lda #$00                    ; $88D2  ; (not seen executing)
	sta snd_vibrato_pos,x       ; $88D4  ; (not seen executing)
	sta snd_vibrato_loop_count,x; $88D7  ; (not seen executing)
	sta snd_vibrato_loop_pos,x  ; $88DA  ; (not seen executing)
@loc_02_88DD:
	cpx #$02                    ; $88DD
	beq @loc_02_88F3            ; $88DF
	cpx #$03                    ; $88E1
	beq DrumNote                ; $88E3
	lda snd_release_fraction,x  ; $88E5
	jsr ComputeReleasePoint     ; $88E8
	sta snd_release_point,x     ; $88EB
	lda #$01                    ; $88EE
	sta snd_release_timer,x     ; $88F0
@loc_02_88F3:
	rts                         ; $88F3

ComputeReleasePoint:  ; A = (note length * (A & $0F)) / 16
	and #$0F                    ; $88F4
	sta snd_tmp                 ; $88F6
	lda #$00                    ; $88F8
	sta snd_tmp2                ; $88FA
	sta snd_tmp3                ; $88FC
@loc_02_88FE:
	dec snd_tmp                 ; $88FE
	bmi @loc_02_8910            ; $8900
	clc                         ; $8902
	lda snd_note_timer,x        ; $8903
	adc snd_tmp2                ; $8906
	sta snd_tmp2                ; $8908
	bcc @loc_02_88FE            ; $890A
	inc snd_tmp3                ; $890C  ; (not seen executing)
	bne @loc_02_88FE            ; $890E  ; (not seen executing)
@loc_02_8910:
	asl a                       ; $8910
	rol snd_tmp3                ; $8911
	asl a                       ; $8913
	rol snd_tmp3                ; $8914
	asl a                       ; $8916
	rol snd_tmp3                ; $8917
	asl a                       ; $8919
	rol snd_tmp3                ; $891A
	lda snd_tmp3                ; $891C
	rts                         ; $891E

ChannelRegisterOffset:
	pha                         ; $891F
	cpx #$00                    ; $8920
	beq @loc_02_892B            ; $8922
@loc_02_8924:
	clc                         ; $8924
@loc_02_8925:
	lda ChannelRegOffsetTable,x ; $8925
	tax                         ; $8928
	pla                         ; $8929
	rts                         ; $892A
@loc_02_892B:
	lda snd_ch4_sound           ; $892B
	beq @loc_02_8924            ; $892E
	sec                         ; $8930
	bne @loc_02_8925            ; $8931
	jsr SetNoteLengthA          ; $8933
	lda #$00                    ; $8936
	cpx #$02                    ; $8938
	bne @loc_02_8942            ; $893A
	jsr ResetApu                ; $893C
	jmp @loc_02_894F            ; $893F
@loc_02_8942:
	lda #$30                    ; $8942
	jsr ChannelRegisterOffset   ; $8944
	bcs @loc_02_894F            ; $8947
	sta SQ1_VOL,x               ; $8949
	jsr ApuDelay                ; $894C
@loc_02_894F:
	ldx snd_cur_channel         ; $894F
	lda snd_channel_flags,x     ; $8952
	ora #$40                    ; $8955
	sta snd_channel_flags,x     ; $8957
	jmp SaveChannelDataPtr      ; $895A
	sta snd_length_unit,x       ; $895D
	iny                         ; $8960
	lda (snd_data_ptr),y        ; $8961
	cpx #$02                    ; $8963
	beq @loc_02_89BC            ; $8965
	and #$F0                    ; $8967
	sta snd_duty,x              ; $8969
	lda (snd_data_ptr),y        ; $896C
	and #$0F                    ; $896E
	sta snd_volume,x            ; $8970
	iny                         ; $8973
	lda (snd_data_ptr),y        ; $8974
	and #$40                    ; $8976
	bne @loc_02_897F            ; $8978
	lda (snd_data_ptr),y        ; $897A
	jmp @loc_02_898B            ; $897C
@loc_02_897F:
	lda snd_fx_flags,x          ; $897F  ; (not seen executing)
	ora #$80                    ; $8982  ; (not seen executing)
	sta snd_fx_flags,x          ; $8984  ; (not seen executing)
	lda (snd_data_ptr),y        ; $8987  ; (not seen executing)
	and #$BF                    ; $8989  ; (not seen executing)
@loc_02_898B:
	sta snd_envelope_id,x       ; $898B
	bpl @loc_02_8994            ; $898E
	lda #$00                    ; $8990  ; (not seen executing)
	beq @loc_02_8997            ; $8992  ; (not seen executing)
@loc_02_8994:
	lda snd_volume,x            ; $8994
@loc_02_8997:
	sta snd_vol_attenuation,x   ; $8997
	iny                         ; $899A
	lda (snd_data_ptr),y        ; $899B
	and #$0F                    ; $899D
	sta snd_release_fraction,x  ; $899F
	lda (snd_data_ptr),y        ; $89A2
	lsr a                       ; $89A4
	lsr a                       ; $89A5
	lsr a                       ; $89A6
	lsr a                       ; $89A7
	sta snd_release_rate,x      ; $89A8
	lda snd_release_rate,x      ; $89AB
	bne @loc_02_89B5            ; $89AE
	lda #$01                    ; $89B0  ; (not seen executing)
	sta snd_release_rate,x      ; $89B2  ; (not seen executing)
@loc_02_89B5:
	sta snd_release_timer,x     ; $89B5
	iny                         ; $89B8
	jmp ParseMusicData          ; $89B9
@loc_02_89BC:
	sta snd_tri_linear_param    ; $89BC
	iny                         ; $89BF
	jmp ParseMusicData          ; $89C0
	sta snd_tmp                 ; $89C3
	lda snd_fx_flags,x          ; $89C5
	and #$7F                    ; $89C8
	sta snd_fx_flags,x          ; $89CA
	lda snd_tmp                 ; $89CD
	cmp #$06                    ; $89CF
	bcs @loc_02_89DA            ; $89D1
	sta snd_octave,x            ; $89D3
	iny                         ; $89D6
	jmp ParseMusicData          ; $89D7
@loc_02_89DA:
	and #$0F                    ; $89DA
	sec                         ; $89DC
	sbc #$06                    ; $89DD
	asl a                       ; $89DF
	tax                         ; $89E0
	lda MusicCmdEx_Handlers,x   ; $89E1
	sta snd_tmp                 ; $89E4
	inx                         ; $89E6
	lda MusicCmdEx_Handlers,x   ; $89E7
	sta snd_tmp+1               ; $89EA
	ldx snd_cur_channel         ; $89EC
	jmp (snd_tmp)               ; $89EF
MusicCmdEx_Handlers:  ; jump table for $E6-$EF
	.byte $06, $8A, $1D, $8A, $2F, $8A                            ; $89F2 unread
	.byte $33, $8A, $65, $8A                                      ; $89F8 read
	.byte $78, $8A, $C8, $8A, $F8, $8A, $05, $8B, $F8, $8A, $C8, $B1, $E0, $9D, $0D, $18; $89FC unread
	.byte $BD, $72, $18, $10, $08, $BD, $0D, $18, $29, $0F, $9D, $0D, $18, $C8, $4C, $AB; $8A0C unread
	.byte $84, $C8, $B1, $E0, $9D, $97, $18, $BD, $72, $18, $29, $7F, $9D, $72, $18, $C8; $8A1C unread
	.byte $4C, $AB, $84, $C8, $4C, $9B, $89                       ; $8A2C unread
	iny                         ; $8A33
	lda (snd_data_ptr),y        ; $8A34
	beq @loc_02_8A4D            ; $8A36
	and #$0F                    ; $8A38
	beq @loc_02_8A5D            ; $8A3A
	lda (snd_data_ptr),y        ; $8A3C  ; (not seen executing)
	sta snd_duty_switch,x       ; $8A3E  ; (not seen executing)
	lda snd_fx_flags,x          ; $8A41  ; (not seen executing)
	ora #$20                    ; $8A44  ; (not seen executing)
	sta snd_fx_flags,x          ; $8A46  ; (not seen executing)
@loc_02_8A49:
	iny                         ; $8A49
	jmp ParseMusicData          ; $8A4A
@loc_02_8A4D:
	lda snd_fx_flags,x          ; $8A4D  ; (not seen executing)
	and #$DF                    ; $8A50  ; (not seen executing)
	sta snd_fx_flags,x          ; $8A52  ; (not seen executing)
	lda #$00                    ; $8A55  ; (not seen executing)
	sta snd_duty_switch,x       ; $8A57  ; (not seen executing)
	jmp @loc_02_8A49            ; $8A5A  ; (not seen executing)
@loc_02_8A5D:
	lda (snd_data_ptr),y        ; $8A5D
	sta snd_duty,x              ; $8A5F
	jmp @loc_02_8A49            ; $8A62
	iny                         ; $8A65
	lda (snd_data_ptr),y        ; $8A66
	bmi @loc_02_8A72            ; $8A68
	asl a                       ; $8A6A
@loc_02_8A6B:
	sta snd_transpose,x         ; $8A6B
	iny                         ; $8A6E
	jmp ParseMusicData          ; $8A6F
@loc_02_8A72:
	asl a                       ; $8A72  ; (not seen executing)
	ora #$80                    ; $8A73  ; (not seen executing)
	jmp @loc_02_8A6B            ; $8A75  ; (not seen executing)

Unref_02_8A78:
	iny                         ; $8A78  ; (not seen executing)
	lda (snd_data_ptr),y        ; $8A79  ; (not seen executing)
	beq @loc_02_8ABC            ; $8A7B  ; (not seen executing)
	sec                         ; $8A7D  ; (not seen executing)
	sbc #$50                    ; $8A7E  ; (not seen executing)
	sta snd_vibrato_id,x        ; $8A80  ; (not seen executing)
	lda snd_fx_flags,x          ; $8A83  ; (not seen executing)
	ora #$10                    ; $8A86  ; (not seen executing)
	sta snd_fx_flags,x          ; $8A88  ; (not seen executing)
	iny                         ; $8A8B  ; (not seen executing)
	lda (snd_data_ptr),y        ; $8A8C  ; (not seen executing)
	and #$F0                    ; $8A8E  ; (not seen executing)
	lsr a                       ; $8A90  ; (not seen executing)
	lsr a                       ; $8A91  ; (not seen executing)
	lsr a                       ; $8A92  ; (not seen executing)
	lsr a                       ; $8A93  ; (not seen executing)
	cmp #$00                    ; $8A94  ; (not seen executing)
	beq @loc_02_8AAE            ; $8A96  ; (not seen executing)
	sta snd_tmp                 ; $8A98  ; (not seen executing)
	dec snd_tmp                 ; $8A9A  ; (not seen executing)
	beq @loc_02_8AAB            ; $8A9C  ; (not seen executing)
	lda snd_length_unit,x       ; $8A9E  ; (not seen executing)
	clc                         ; $8AA1  ; (not seen executing)
@loc_02_8AA2:
	adc snd_length_unit,x       ; $8AA2  ; (not seen executing)
	dec snd_tmp                 ; $8AA5  ; (not seen executing)
	bne @loc_02_8AA2            ; $8AA7  ; (not seen executing)
	beq @loc_02_8AAE            ; $8AA9  ; (not seen executing)
@loc_02_8AAB:
	lda snd_length_unit,x       ; $8AAB  ; (not seen executing)
@loc_02_8AAE:
	sta snd_vibrato_delay,x     ; $8AAE  ; (not seen executing)
	lda (snd_data_ptr),y        ; $8AB1  ; (not seen executing)
	and #$0F                    ; $8AB3  ; (not seen executing)
	sta snd_vibrato_depth,x     ; $8AB5  ; (not seen executing)
	iny                         ; $8AB8  ; (not seen executing)
	jmp ParseMusicData          ; $8AB9  ; (not seen executing)
@loc_02_8ABC:
	lda snd_fx_flags,x          ; $8ABC  ; (not seen executing)
	and #$EF                    ; $8ABF  ; (not seen executing)
	sta snd_fx_flags,x          ; $8AC1  ; (not seen executing)
	iny                         ; $8AC4  ; (not seen executing)
	jmp ParseMusicData          ; $8AC5  ; (not seen executing)
	.byte $C8, $BD, $72, $18, $10, $08, $B1, $E0, $29, $0F, $F0, $1D, $D0, $04, $B1, $E0; $8AC8 unread
	.byte $F0, $17, $C9, $04, $90, $05, $38, $E9, $03, $09, $10, $09, $40, $9D, $BB, $18; $8AD8 unread
	.byte $A9, $00, $9D, $BD, $18, $C8, $4C, $AB, $84, $A9, $80, $9D, $BB, $18, $D0, $F5; $8AE8 unread
	.byte $C8, $B1, $E0, $9D, $86, $18, $BD, $13, $18, $C8, $4C, $AB, $84, $C8, $B1, $E0; $8AF8 unread
	.byte $8D, $6A, $18, $A9, $00, $8D, $70, $18, $C8, $4C, $AB, $84; $8B08 unread

LoopJumpBack:  ; data pointer = loop start ($1831/$1837,x)
	lda snd_loop_ptr_lo,x       ; $8B14
	sta snd_ptr_lo,x            ; $8B17
	lda snd_loop_ptr_hi,x       ; $8B1A
	sta snd_ptr_hi,x            ; $8B1D
	jmp ReloadChannelDataPtr    ; $8B20

CmdLoop:  ; $FE nn: repeat from $FB mark nn times; $FE $FF lo hi: jump
	iny                         ; $8B23
	lda (snd_data_ptr),y        ; $8B24
	cmp #$FF                    ; $8B26
	bne LoopCountCheck          ; $8B28
	iny                         ; $8B2A
	lda (snd_data_ptr),y        ; $8B2B
	sta snd_ptr_lo,x            ; $8B2D
	sta snd_tmp                 ; $8B30
	iny                         ; $8B32
	lda (snd_data_ptr),y        ; $8B33
	sta snd_ptr_hi,x            ; $8B35
	sta snd_data_ptr+1          ; $8B38
	lda snd_tmp                 ; $8B3A
	sta snd_data_ptr            ; $8B3C
	ldy #$00                    ; $8B3E

ResumeParse:  ; continue parsing in the channel's format ($1813,x bit0)
	lda snd_channel_flags,x     ; $8B40
	lsr a                       ; $8B43
	bcs @loc_02_8B49            ; $8B44
	jmp ParseMusicData          ; $8B46
@loc_02_8B49:
	jmp ParseSfxData            ; $8B49

LoopCountCheck:  ; ++$1819,x vs count
	inc snd_loop_counter,x      ; $8B4C
	cmp snd_loop_counter,x      ; $8B4F
	beq LoopDone                ; $8B52
	bcs LoopJumpBack            ; $8B54

ReloadChannelDataPtr:  ; ($E0) = $1825/$182B,x, y = 0, ResumeParse
	ldy #$00                    ; $8B56
	lda snd_ptr_lo,x            ; $8B58
	sta snd_data_ptr            ; $8B5B
	lda snd_ptr_hi,x            ; $8B5D
	sta snd_data_ptr+1          ; $8B60
	bne ResumeParse             ; $8B62

LoopDone:  ; clear loop counter and flag bit3, continue after the count byte
	lda #$00                    ; $8B64
	sta snd_loop_counter,x      ; $8B66
	lda snd_channel_flags,x     ; $8B69
	and #$F7                    ; $8B6C
	sta snd_channel_flags,x     ; $8B6E
	iny                         ; $8B71
	tya                         ; $8B72
	clc                         ; $8B73
	adc snd_data_ptr            ; $8B74
	sta snd_data_ptr            ; $8B76
	lda #$00                    ; $8B78
	tay                         ; $8B7A
	adc snd_data_ptr+1          ; $8B7B
	sta snd_data_ptr+1          ; $8B7D
	lda snd_channel_flags,x     ; $8B7F
	lsr a                       ; $8B82
	bcs @loc_02_8B88            ; $8B83
	jmp ParseMusicData          ; $8B85  ; (not seen executing)
@loc_02_8B88:
	lda snd_channel_flags,x     ; $8B88
	and #$FB                    ; $8B8B
	sta snd_channel_flags,x     ; $8B8D
	jmp ParseSfxData            ; $8B90

ControlCmd:  ; $Fn: $FB loop mark, $FC, $FD call/return, $FE loop/jump, $FF end; $F0-$FA vol attenuation
	cmp #$0E                    ; $8B93
	beq CmdLoop                 ; $8B95
	bcc @loc_02_8B9C            ; $8B97
	jmp @loc_02_8C18            ; $8B99
@loc_02_8B9C:
	cmp #$0D                    ; $8B9C
	beq @loc_02_8BD9            ; $8B9E
	cmp #$0C                    ; $8BA0
	beq @loc_02_8BCD            ; $8BA2
	cmp #$0B                    ; $8BA4
	beq @loc_02_8BB3            ; $8BA6
	lda (snd_data_ptr),y        ; $8BA8  ; (not seen executing)
	and #$0F                    ; $8BAA  ; (not seen executing)
	sta snd_vol_attenuation,x   ; $8BAC  ; (not seen executing)
	iny                         ; $8BAF  ; (not seen executing)
	jmp ParseMusicData          ; $8BB0  ; (not seen executing)
@loc_02_8BB3:
	iny                         ; $8BB3
	tya                         ; $8BB4
	clc                         ; $8BB5
	adc snd_data_ptr            ; $8BB6
	sta snd_loop_ptr_lo,x       ; $8BB8
	lda #$00                    ; $8BBB
	adc snd_data_ptr+1          ; $8BBD
	sta snd_loop_ptr_hi,x       ; $8BBF
	lda snd_channel_flags,x     ; $8BC2
	ora #$08                    ; $8BC5
	sta snd_channel_flags,x     ; $8BC7
	jmp ParseChannelData        ; $8BCA
@loc_02_8BCD:
	iny                         ; $8BCD  ; (not seen executing)
	lda snd_channel_flags,x     ; $8BCE  ; (not seen executing)
	and #$DF                    ; $8BD1  ; (not seen executing)
	sta snd_channel_flags,x     ; $8BD3  ; (not seen executing)
	jmp ParseChannelData        ; $8BD6  ; (not seen executing)
@loc_02_8BD9:
	lda snd_channel_flags,x     ; $8BD9  ; (not seen executing)
	and #$20                    ; $8BDC  ; (not seen executing)
	beq @loc_02_8BE3            ; $8BDE  ; (not seen executing)
	jmp @loc_02_8C01            ; $8BE0  ; (not seen executing)
@loc_02_8BE3:
	jsr ReadChannelDataPtr      ; $8BE3  ; (not seen executing)
	iny                         ; $8BE6  ; (not seen executing)
	tya                         ; $8BE7  ; (not seen executing)
	clc                         ; $8BE8  ; (not seen executing)
	adc snd_data_ptr            ; $8BE9  ; (not seen executing)
	sta snd_return_ptr_lo,x     ; $8BEB  ; (not seen executing)
	lda #$00                    ; $8BEE  ; (not seen executing)
	tay                         ; $8BF0  ; (not seen executing)
	adc snd_data_ptr+1          ; $8BF1  ; (not seen executing)
	sta snd_return_ptr_hi,x     ; $8BF3  ; (not seen executing)
	lda snd_channel_flags,x     ; $8BF6  ; (not seen executing)
	ora #$20                    ; $8BF9  ; (not seen executing)
	sta snd_channel_flags,x     ; $8BFB  ; (not seen executing)
	jmp ReloadChannelDataPtr    ; $8BFE  ; (not seen executing)
@loc_02_8C01:
	lda snd_return_ptr_lo,x     ; $8C01  ; (not seen executing)
	sta snd_data_ptr            ; $8C04  ; (not seen executing)
	lda snd_return_ptr_hi,x     ; $8C06  ; (not seen executing)
	sta snd_data_ptr+1          ; $8C09  ; (not seen executing)
	lda snd_channel_flags,x     ; $8C0B  ; (not seen executing)
	and #$DF                    ; $8C0E  ; (not seen executing)
	sta snd_channel_flags,x     ; $8C10  ; (not seen executing)
	ldy #$00                    ; $8C13  ; (not seen executing)
	jmp ParseChannelData        ; $8C15  ; (not seen executing)
@loc_02_8C18:
	lda snd_channel_sound,x     ; $8C18
	sta snd_tmp2                ; $8C1B
	lda #$00                    ; $8C1D
	sta snd_channel_sound,x     ; $8C1F
	txa                         ; $8C22
	asl a                       ; $8C23
	tax                         ; $8C24
	lda ChannelEndHandlers,x    ; $8C25
	sta snd_tmp                 ; $8C28
	inx                         ; $8C2A
	lda ChannelEndHandlers,x    ; $8C2B
	sta snd_tmp+1               ; $8C2E
	ldx snd_cur_channel         ; $8C30
	jmp (snd_tmp)               ; $8C33
	lda #$30                    ; $8C36
	jsr ChannelRegisterOffset   ; $8C38
	bcs @loc_02_8C43            ; $8C3B
	sta SQ1_VOL,x               ; $8C3D
	jsr ApuDelay                ; $8C40
@loc_02_8C43:
	ldx snd_cur_channel         ; $8C43
	rts                         ; $8C46

ResetApu:
	lda #$0B                    ; $8C47
	sta SND_CHN                 ; $8C49
	lda #$00                    ; $8C4C
	sta TRI_LINEAR              ; $8C4E
	lda #$0F                    ; $8C51
	sta SND_CHN                 ; $8C53
	rts                         ; $8C56
	ldx snd_cur_regofs          ; $8C57
	lda #$30                    ; $8C5A
	sta SQ1_VOL,x               ; $8C5C
	jsr ApuDelay                ; $8C5F
	lda #$7F                    ; $8C62
	sta SQ1_SWEEP,x             ; $8C64
	jsr ApuDelay                ; $8C67
	lda snd_ch4_flags           ; $8C6A
	and #$F9                    ; $8C6D
	sta snd_ch4_flags           ; $8C6F
	stx snd_detune_ch4          ; $8C72
	lda snd_channel_sound,x     ; $8C75
	beq @loc_02_8C80            ; $8C78
	ldy snd_cur_regofs          ; $8C7A
	jsr RestoreSq1Registers     ; $8C7D
@loc_02_8C80:
	ldx snd_cur_channel         ; $8C80
	rts                         ; $8C83
	.byte $A9, $30, $8D, $0C, $40, $20, $AA, $8C, $60             ; $8C84 unread

SaveChannelDataPtr:  ; $1825/$182B,x = ($E0) + y + 1
	iny                         ; $8C8D
	tya                         ; $8C8E
	clc                         ; $8C8F
	adc snd_data_ptr            ; $8C90
	sta snd_ptr_lo,x            ; $8C92
	lda #$00                    ; $8C95
	adc snd_data_ptr+1          ; $8C97
	sta snd_ptr_hi,x            ; $8C99
	rts                         ; $8C9C

ReadChannelDataPtr:
	iny                         ; $8C9D  ; (not seen executing)
	lda (snd_data_ptr),y        ; $8C9E  ; (not seen executing)
	sta snd_ptr_lo,x            ; $8CA0  ; (not seen executing)
	iny                         ; $8CA3  ; (not seen executing)
	lda (snd_data_ptr),y        ; $8CA4  ; (not seen executing)
	sta snd_ptr_hi,x            ; $8CA6  ; (not seen executing)
	rts                         ; $8CA9  ; (not seen executing)

ApuDelay:  ; 10 nops: spacing between APU register writes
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

SoundUpdate:  ; called once per frame (CallSoundDriver): start a requested sound, then tick all channels
	lda sound_request           ; $8CB5
	cmp #$FF                    ; $8CB8
	beq @loc_02_8CC8            ; $8CBA
	cmp #$FE                    ; $8CBC
	beq @loc_02_8CCC            ; $8CBE
	jsr StartRequestedSound     ; $8CC0
	lda #$FF                    ; $8CC3
	sta sound_request           ; $8CC5
@loc_02_8CC8:
	jsr TickChannels            ; $8CC8
	rts                         ; $8CCB
@loc_02_8CCC:
	lda #$00                    ; $8CCC
	sta snd_channel_sound       ; $8CCE
	sta snd_ch1_sound           ; $8CD1
	sta snd_ch2_sound           ; $8CD4
	sta snd_ch3_sound           ; $8CD7
	sta snd_ch4_sound           ; $8CDA
	sta snd_ch5_sound           ; $8CDD
	jsr SilenceApu              ; $8CE0
	jsr TickChannels            ; $8CE3
	lda #$FF                    ; $8CE6
	sta sound_request           ; $8CE8
	rts                         ; $8CEB

StartRequestedSound:  ; sound_request -> sound number via the table at $8FF8
	ldy sound_request           ; $8CEC
	lda SoundRequestTable,y     ; $8CEF
	jsr PlaySound               ; $8CF2
	rts                         ; $8CF5

PlayDrumSound:  ; drum mapped to a sound number < $37: PlaySound it (noise sounds 1-5)
	sta snd_drum_sound          ; $8CF6  ; (not seen executing)
	lda #$3D                    ; $8CF9  ; (not seen executing)
	jsr SoundIdCheckStub        ; $8CFB  ; (not seen executing)
	lda snd_drum_sound          ; $8CFE  ; (not seen executing)
	jsr PlaySound               ; $8D01  ; (not seen executing)
	tay                         ; $8D04  ; (not seen executing)
	lda #$07                    ; $8D05  ; (not seen executing)
	rts                         ; $8D07  ; (not seen executing)

SoundIdCheckStub:  ; y = $31 (A = $32/$36) or $3D, A = 7; results unused by its callers
	ldy #$31                    ; $8D08
	cmp #$32                    ; $8D0A
	beq @loc_02_8D14            ; $8D0C
	cmp #$36                    ; $8D0E
	beq @loc_02_8D14            ; $8D10
	ldy #$3D                    ; $8D12
@loc_02_8D14:
	lda #$07                    ; $8D14
	rts                         ; $8D16
DrumSoundTable:  ; drum number 0-11 -> sound number (1-5 noise, $37-$3B DMC)
	.byte $01, $02, $03, $04, $05, $3A, $3A, $37, $38, $39, $3A, $3B; $8D17 unread
ChannelRegOffsetTable:  ; channel -> APU register offset: SQ1 SQ2 TRI NOISE SQ1 NOISE
	.byte $00, $04, $08, $0C, $00, $0C                            ; $8D23 read
EnvelopePhaseHandlers:  ; ($1813,x & 6): 0 run envelope, 2 linear decay, 4 sustain, 6 release
	.byte $48, $82                                                ; $8D29 read
	.byte $F4, $82                                                ; $8D2B unread
	.byte $08, $83, $59, $83                                      ; $8D2D read
ChannelEndHandlers:  ; per channel, run at $FF (end of data): silence / restore SQ1
	.byte $36, $8C, $36, $8C, $47, $8C, $84, $8C                  ; $8D31 unread
	.byte $57, $8C, $36, $8C                                      ; $8D39 read
MusicCmdHandlers:  ; $Cn rest, $Dn instrument, $En octave/ext, $Fn control
	.byte $33, $89, $5D, $89, $C3, $89, $93, $8B                  ; $8D3D read
NotePeriodTableLowOctave:  ; 12 periods, octave below NotePeriodTable (negative transpose)
	.byte $5C, $0D, $9C, $0C, $E8, $0B, $3C, $0B, $9C, $0A, $02, $0A, $72, $09, $EC, $08; $8D45 unread
	.byte $6C, $08, $F2, $07, $80, $07, $14, $07                  ; $8D55 unread
NotePeriodTable:  ; 24 periods C..B over 2 octaves ($06AE = C), shifted right per octave
	.byte $AE, $06                                                ; $8D5D unread
	.byte $4E, $06, $F4, $05, $9E, $05, $4E, $05, $01, $05, $B9, $04, $76, $04, $36, $04; $8D5F read
	.byte $F9, $03, $C0, $03, $8A, $03, $57, $03, $27, $03, $FA, $02, $CF, $02; $8D6F read
	.byte $A7, $02, $81, $02, $5D, $02, $3B, $02, $1B, $02, $FD, $01, $E0, $01, $C5, $01; $8D7D unread
	.byte $00, $05, $DB, $8F, $00, $05, $DB, $8F, $00, $05, $E1, $8F, $00, $05, $EE, $8F; $8D8D unread
	.byte $00, $05, $EE, $8F                                      ; $8D9D unread
EnvelopePtrTable:  ; 49 pointers to volume (and vibrato) envelopes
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
	.byte $35, $44, $53                                           ; $8F05 unread
	.byte $42, $FF, $FB, $11, $12                                 ; $8F08 read
	.byte $13, $12, $11, $10, $1F, $1E, $1D, $1E, $1F, $10, $FE, $FF, $FB, $11, $12, $23; $8F0D unread
	.byte $12, $11, $20, $1F, $1E, $2D, $1E, $1F, $10, $FE, $FF, $FB, $11, $12, $13, $12; $8F1D unread
	.byte $11, $10, $1F, $1E, $2D, $1E, $1F, $10, $FE, $FF, $FB, $11, $12, $13, $12, $11; $8F2D unread
	.byte $20, $1F, $1E, $1D, $1E, $1F, $20, $FE, $FF, $FB, $10, $17, $FE, $FF, $FF, $50; $8F3D unread
	.byte $FB, $11, $12, $13, $12, $11, $10, $1F, $1E, $1D, $1E, $1F, $10, $FE, $FF, $FB; $8F4D unread
	.byte $11, $12, $14, $12, $11, $10, $1F, $1E, $2D, $1E, $1F, $10, $FE, $FF; $8F5D unread
DmcSampleFreq:  ; DMC sample table, 4 bytes per sample: DMC_FREQ
	.byte $0F                                                     ; $8F6B unread
DmcSampleRaw:  ; DMC_RAW
	.byte $00                                                     ; $8F6C unread
DmcSampleStart:  ; DMC_START
	.byte $05                                                     ; $8F6D unread
DmcSampleLength:  ; DMC_LEN
	.byte $20, $0C, $00, $00, $14, $0D, $00, $00, $14, $0E, $00, $00, $14, $0F, $00, $00; $8F6E unread
	.byte $14, $0F, $00, $05, $20, $09, $00, $0D, $01, $0D, $00, $0E, $2C, $0D, $00, $0E; $8F7E unread
	.byte $2C, $0D, $00, $0E, $2C, $0D, $00, $0E, $2C, $0D, $00, $0E, $2C, $0D, $00, $0E; $8F8E unread
	.byte $2C, $0D, $00, $0E, $2C, $0D, $00, $0E, $2C, $0D, $00, $0E, $2C, $0D, $00, $0E; $8F9E unread
	.byte $2C, $0D, $00, $0E, $2C, $0D, $00, $19, $2C, $0D, $00, $24, $2C, $0D, $00, $2F; $8FAE unread
	.byte $2C, $0D, $00, $3A, $2C, $0D, $00, $3A, $2C, $0D, $00, $45, $2C, $0D, $00, $50; $8FBE unread
	.byte $2C, $0D, $00, $5B, $2C, $0D, $00, $66, $2C, $0D, $00, $71, $2C, $01, $45, $24; $8FCE unread
	.byte $21, $11, $FF, $01, $A2, $A1, $71, $61, $51, $50, $51, $50, $51, $50, $41, $FF; $8FDE unread
	.byte $01, $EE, $86, $34, $33, $24, $13, $12, $12, $FF        ; $8FEE unread
SoundRequestTable:  ; sound_request -> sound number ($28-$37 music, $06-$25 sfx)
	.byte $28, $29, $2A, $2B, $2C, $2D                            ; $8FF8 read
	.byte $2E, $2F                                                ; $8FFE unread

; ROM chunk $03  file offset $03010-$0400F  mapped at $9000-$9FFF
; sound driver bank: paged into $8000-$9FFF (also visible, unused, at $A000-$BFFF)
; coverage: 0 code bytes (0 seen executing), 3129 data bytes read, 0 gfx, 967 never touched

	.byte $30, $31, $32, $33, $34, $35, $36, $37                  ; $9000 unread
	.byte $06, $07, $08, $09, $0A                                 ; $9008 read
	.byte $0B, $0C, $0D, $0E, $0F, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $1A; $900D unread
	.byte $1B, $1C, $1D, $1E, $1F, $20, $21, $22, $23, $24, $25   ; $901D unread
SoundHeaderTable:  ; sound number -> header [count-1, {channel, ptr lo, ptr hi}...]
	.byte $00, $00, $8D, $8D, $91, $8D, $95, $8D, $99, $8D, $9D, $8D; $9028 unread
	.byte $EF, $9B, $0E, $9C, $33, $9C, $A9, $9C, $BE, $9C        ; $9034 read
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $903E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $904E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $905E unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00        ; $906E unread
	.byte $86, $90, $92, $91, $88, $93, $21, $95, $C0, $97, $4B, $9A; $9078 read
	.byte $00, $00                                                ; $9084 unread
	.byte $02, $00, $90, $90, $01, $E9, $90, $02, $48, $91, $E9, $30, $EA, $03, $D6, $70; $9086 read
	.byte $02, $12, $E2, $41, $C1, $C1, $C1, $41, $C1, $C1, $C1, $C1, $41, $C1, $31, $C1; $9096 read
	.byte $21, $C1, $11, $C1, $01, $C1, $E3, $B1, $C1, $A1, $C1, $91, $40, $50, $40, $30; $90A6 read
	.byte $43, $43, $E4, $93, $E3, $B2, $B0, $B1, $41, $41, $31, $43, $92, $90, $91, $41; $90B6 read
	.byte $21, $11, $23, $00, $20, $00, $20, $40, $50, $40, $50, $40, $80, $40, $80, $40; $90C6 read
	.byte $B0, $40, $B0, $E2, $90, $40, $00, $E3, $90, $E2, $41, $01, $E3, $97, $FE, $FF; $90D6 read
	.byte $90, $90                                                ; $90E6 read
	.byte $FD                                                     ; $90E8 unread
	.byte $EA, $03, $D6, $70, $02, $12, $E3, $40, $E2, $01, $E3, $40, $E2, $01, $E3, $41; $90E9 read
	.byte $C1, $41, $71, $41, $41, $E4, $70, $E3, $40, $E4, $71, $C1, $71, $C1, $71, $C1; $90F9 read
	.byte $E3, $41, $C1, $41, $C1, $41, $C1, $41, $C1, $E4, $71, $C1, $71, $C1, $91, $C1; $9109 read
	.byte $E3, $01, $E4, $91, $41, $71, $B1, $E3, $41, $73, $E4, $B1, $71, $91, $B0, $E3; $9119 read
	.byte $00, $41, $21, $E4, $71, $C1, $71, $C1, $41, $71, $01, $41, $41, $B1, $41, $B1; $9129 read
	.byte $91, $41, $E3, $01, $E4, $41, $91, $91, $C1, $91, $FE, $FF, $E9, $90; $9139 read
	.byte $FD                                                     ; $9147 unread
	.byte $EA, $03, $D6, $02, $E3, $41, $41, $41, $41, $71, $71, $71, $71, $41, $C1, $31; $9148 read
	.byte $C1, $21, $C1, $11, $C1, $41, $C1, $41, $C1, $41, $C1, $41, $C1, $41, $41, $01; $9158 read
	.byte $01, $41, $41, $91, $C1, $41, $C1, $41, $C1, $71, $C1, $71, $C1, $41, $C1, $41; $9168 read
	.byte $C1, $71, $71, $71, $71, $01, $C1, $01, $01, $41, $C1, $41, $41, $41, $C1, $41; $9178 read
	.byte $C1, $91, $C1, $91, $91, $FE, $FF, $48, $91             ; $9188 read
	.byte $FD                                                     ; $9191 unread
	.byte $02, $00, $9C, $91, $01, $53, $92, $02, $EE, $92, $E9, $30, $EA, $01, $D5, $70; $9192 read
	.byte $02, $12, $E4, $91, $E3, $41, $01, $41, $E4, $91, $E3, $41, $01, $41, $21, $91; $91A2 read
	.byte $51, $91, $41, $91, $01, $41, $01, $41, $91, $41, $E4, $91, $E3, $41, $01, $11; $91B2 read
	.byte $21, $53, $91, $51, $93, $E2, $21, $E3, $41, $E4, $81, $B1, $E3, $41, $E4, $81; $91C2 read
	.byte $B1, $E3, $41, $E4, $81, $41, $91, $E3, $01, $41, $E4, $91, $E3, $01, $E4, $91; $91D2 read
	.byte $41, $51, $91, $E3, $21, $E4, $51, $91, $E3, $21, $E4, $51, $91, $B1, $81, $41; $91E2 read
	.byte $B1, $81, $41, $B1, $81, $91, $C1, $E3, $01, $C1, $41, $C1, $41, $C1, $01, $E4; $91F2 read
	.byte $91, $E3, $01, $E4, $91, $E3, $41, $C1, $41, $41, $E4, $93, $E3, $11, $41, $E4; $9202 read
	.byte $83, $E3, $11, $41, $E4, $61, $91, $E3, $13, $E4, $91, $E3, $11, $63, $41, $E4; $9212 read
	.byte $81, $B1, $E3, $41, $21, $E4, $81, $B1, $E3, $21, $13, $E4, $B1, $97, $91, $E3; $9222 read
	.byte $61, $21, $63, $93, $81, $61, $43, $E4, $81, $B3, $E3, $41, $21, $11, $E4, $B1; $9232 read
	.byte $E3, $11, $23, $E4, $41, $81, $E3, $13, $E4, $B1, $9B, $91, $FE, $FF, $9C, $91; $9242 read
	.byte $FD                                                     ; $9252 unread
	.byte $EA, $01, $D5, $70, $02, $12, $E3, $91, $E2, $03, $E3, $93, $41, $93, $21, $41; $9253 read
	.byte $51, $E2, $21, $03, $E3, $91, $E2, $01, $C0, $E3, $40, $B0, $40, $90, $40, $80; $9263 read
	.byte $40, $90, $40, $80, $40, $70, $40, $50, $40, $21, $21, $21, $21, $E2, $21, $21; $9273 read
	.byte $21, $21, $E3, $B1, $83, $41, $B1, $81, $43, $91, $E2, $03, $93, $43, $E3, $91; $9283 read
	.byte $E2, $21, $53, $93, $53, $21, $E3, $41, $83, $B3, $E2, $41, $23, $01, $E3, $91; $9293 read
	.byte $E2, $01, $E3, $91, $B1, $81, $B1, $81, $9F, $91, $11, $41, $91, $81, $11, $41; $92A3 read
	.byte $81, $63, $11, $61, $67, $41, $83, $B3, $E2, $41, $23, $01, $E3, $91, $E2, $01; $92B3 read
	.byte $E3, $91, $B1, $81, $B1, $81, $91, $C1, $C1, $91, $91, $C1, $C1, $91, $91, $11; $92C3 read
	.byte $41, $91, $81, $11, $41, $81, $63, $11, $61, $67, $41, $E4, $81, $B1, $E3, $41; $92D3 read
	.byte $21, $E4, $81, $B1, $E3, $21, $FE, $FF, $53, $92        ; $92E3 read
	.byte $FD                                                     ; $92ED unread
	.byte $EA, $01, $D5, $02, $E3, $41, $C1, $C1, $41, $41, $C1, $41, $41, $21, $C1, $21; $92EE read
	.byte $21, $41, $C1, $41, $41, $41, $C1, $41, $C1, $41, $C1, $C1, $41, $21, $C1, $21; $92FE read
	.byte $21, $21, $C1, $C1, $21, $41, $C1, $41, $C1, $41, $C1, $C1, $41, $41, $C1, $91; $930E read
	.byte $C1, $91, $C1, $91, $C1, $21, $C1, $51, $C1, $21, $C1, $51, $C1, $41, $C1, $71; $931E read
	.byte $C1, $41, $C1, $71, $C1, $41, $C1, $C1, $91, $41, $C1, $C1, $91, $41, $C1, $41; $932E read
	.byte $C1, $91, $C1, $91, $C1, $91, $C1, $91, $C1, $41, $C1, $41, $41, $11, $C1, $11; $933E read
	.byte $C1, $11, $C1, $11, $C1, $41, $C1, $41, $C1, $21, $C1, $21, $C1, $01, $C1, $41; $934E read
	.byte $C1, $41, $C1, $41, $C1, $21, $C1, $51, $C1, $41, $C1, $21, $C1, $41, $C1, $41; $935E read
	.byte $C1, $41, $C1, $71, $C1, $41, $C1, $21, $C1, $41, $C1, $11, $C1, $41, $C1, $91; $936E read
	.byte $C1, $91, $C1, $91, $91, $FE, $FF, $EE, $92             ; $937E read
	.byte $FD                                                     ; $9387 unread
	.byte $02, $00, $92, $93, $01, $43, $94, $02, $B0, $94, $E9, $30, $EA, $03, $D6, $70; $9388 read
	.byte $02, $12, $E4, $01, $71, $E3, $01, $41, $71, $E2, $01, $E3, $71, $41, $01, $51; $9398 read
	.byte $91, $E2, $01, $51, $01, $E3, $91, $51, $71, $51, $41, $21, $41, $51, $41, $21; $93A8 read
	.byte $01, $21, $43, $21, $51, $21, $51, $41, $01, $E4, $71, $E3, $01, $41, $71, $E2; $93B8 read
	.byte $01, $E3, $71, $00, $20, $41, $50, $70, $91, $E2, $01, $E3, $91, $71, $51, $B1; $93C8 read
	.byte $71, $51, $21, $00, $40, $70, $40, $00, $40, $70, $40, $E4, $B0, $E3, $20, $70; $93D8 read
	.byte $20, $E4, $B0, $E3, $20, $70, $20, $E4, $70, $B0, $E3, $20, $50, $70, $50, $20; $93E8 read
	.byte $E4, $B0, $40, $70, $40, $70, $40, $70, $40, $E3, $00, $00, $40, $00, $40, $20; $93F8 read
	.byte $40, $70, $40, $E4, $90, $E3, $00, $E4, $90, $E3, $00, $E4, $90, $E3, $00, $50; $9408 read
	.byte $00, $90, $70, $70, $50, $70, $40, $50, $20, $E4, $70, $B0, $E3, $20, $70, $B0; $9418 read
	.byte $70, $20, $E4, $B0, $70, $B0, $E3, $20, $70, $B0, $70, $20, $E4, $B0, $E3, $01; $9428 read
	.byte $01, $03, $C3, $C3, $C3, $C3, $FE, $FF, $92, $93        ; $9438 read
	.byte $FD                                                     ; $9442 unread
	.byte $EA, $03, $D6, $70, $02, $12, $E3, $01, $21, $43, $E2, $03, $E3, $B3, $91, $55; $9443 read
	.byte $21, $41, $53, $B3, $93, $81, $95, $41, $51, $73, $51, $25, $03, $E4, $B1, $E3; $9453 read
	.byte $01, $07, $41, $E2, $01, $E3, $91, $51, $91, $53, $91, $E2, $21, $E3, $B1, $51; $9463 read
	.byte $21, $41, $03, $41, $E4, $71, $B1, $E3, $21, $51, $71, $B1, $E2, $21, $51, $E4; $9473 read
	.byte $41, $71, $B1, $E3, $01, $41, $71, $B1, $E2, $01, $E4, $91, $E3, $01, $41, $51; $9483 read
	.byte $91, $E2, $01, $41, $51, $21, $E3, $71, $E2, $71, $E3, $71, $E2, $51, $21, $E3; $9493 read
	.byte $B1, $71, $E2, $07, $C3, $C3, $C3, $C3, $FE, $FF, $43, $94; $94A3 read
	.byte $FD                                                     ; $94AF unread
	.byte $EA, $03, $D6, $02, $E3, $01, $00, $00, $41, $01, $41, $01, $41, $71, $51, $50; $94B0 read
	.byte $50, $51, $51, $51, $C1, $51, $C1, $21, $41, $51, $71, $41, $C1, $41, $C1, $01; $94C0 read
	.byte $C1, $01, $C1, $21, $C1, $21, $21, $41, $C1, $01, $C1, $41, $C1, $01, $C1, $01; $94D0 read
	.byte $41, $21, $51, $41, $C1, $21, $C1, $71, $C1, $21, $C1, $01, $C1, $01, $C1, $21; $94E0 read
	.byte $C1, $71, $C1, $21, $21, $21, $21, $41, $C1, $41, $C1, $01, $C1, $41, $C1, $51; $94F0 read
	.byte $C1, $51, $C1, $51, $C1, $21, $C1, $21, $21, $71, $C1, $21, $21, $71, $71, $01; $9500 read
	.byte $01, $01, $01, $51, $01, $51, $91, $71, $20, $20, $71, $21, $FE, $FF, $B0, $94; $9510 read
	.byte $FD                                                     ; $9520 unread
	.byte $02, $00, $2B, $95, $01, $07, $96, $02, $F6, $96, $E9, $30, $EA, $04, $D5, $70; $9521 read
	.byte $02, $12, $E3, $01, $E4, $71, $91, $71, $B1, $71, $E3, $01, $E4, $71, $E3, $21; $9531 read
	.byte $E4, $91, $A1, $91, $B1, $91, $E3, $01, $E4, $91, $E3, $51, $E4, $91, $E3, $01; $9541 read
	.byte $E4, $91, $E3, $21, $E4, $91, $E3, $41, $E4, $91, $E3, $51, $41, $21, $01, $E4; $9551 read
	.byte $B1, $E3, $21, $01, $E4, $B1, $91, $B1, $E3, $01, $41, $E4, $91, $B1, $E3, $01; $9561 read
	.byte $41, $E4, $B1, $E3, $01, $41, $71, $E4, $B1, $E3, $01, $41, $71, $01, $01, $E2; $9571 read
	.byte $03, $E3, $01, $01, $B3, $01, $91, $01, $71, $01, $51, $01, $41, $21, $E4, $71; $9581 read
	.byte $B1, $E3, $01, $21, $41, $53, $41, $51, $51, $71, $71, $91, $91, $B1, $21, $41; $9591 read
	.byte $41, $51, $51, $71, $71, $91, $01, $11, $21, $31, $41, $51, $61, $71, $91, $71; $95A1 read
	.byte $41, $01, $91, $71, $41, $01, $51, $73, $91, $21, $43, $51, $E4, $71, $91, $B1; $95B1 read
	.byte $E3, $01, $21, $41, $51, $71, $0F, $21, $E4, $71, $B1, $E3, $01, $21, $41, $53; $95C1 read
	.byte $41, $51, $51, $71, $71, $91, $91, $B1, $21, $41, $41, $51, $51, $71, $71, $91; $95D1 read
	.byte $01, $11, $21, $31, $41, $51, $61, $71, $91, $71, $41, $01, $91, $71, $41, $01; $95E1 read
	.byte $51, $73, $91, $21, $43, $51, $E4, $71, $91, $B1, $E3, $01, $21, $41, $51, $71; $95F1 read
	.byte $0F, $FE, $FF, $2B, $95                                 ; $9601 read
	.byte $FD                                                     ; $9606 unread
	.byte $EA, $04, $D5, $70, $02, $12, $E3, $01, $E4, $41, $E3, $21, $E4, $41, $E3, $41; $9607 read
	.byte $E4, $41, $E3, $51, $E4, $41, $51, $C1, $41, $71, $41, $C1, $41, $C1, $E3, $21; $9617 read
	.byte $E4, $B1, $71, $41, $91, $41, $B1, $41, $E3, $01, $C1, $E4, $71, $C1, $71, $C1; $9627 read
	.byte $71, $C1, $E3, $45, $91, $E2, $05, $E3, $91, $41, $C1, $71, $C1, $B1, $C1, $71; $9637 read
	.byte $C1, $E4, $41, $41, $E3, $41, $E4, $41, $41, $41, $E3, $41, $E4, $41, $E3, $01; $9647 read
	.byte $C1, $41, $C1, $51, $C1, $71, $C1, $E4, $71, $C1, $71, $C1, $71, $C1, $E3, $21; $9657 read
	.byte $41, $21, $21, $41, $41, $51, $51, $71, $21, $41, $01, $21, $21, $41, $41, $51; $9667 read
	.byte $01, $C1, $21, $C1, $41, $C1, $C1, $C1, $E4, $91, $E3, $41, $01, $41, $E4, $91; $9677 read
	.byte $E3, $41, $01, $41, $21, $41, $51, $71, $E4, $B1, $E3, $01, $21, $41, $21, $C1; $9687 read
	.byte $E4, $71, $C1, $E3, $21, $C1, $21, $41, $E4, $01, $41, $71, $E3, $01, $41, $71; $9697 read
	.byte $E2, $01, $E3, $71, $21, $E4, $71, $B1, $E3, $01, $21, $41, $53, $41, $51, $51; $96A7 read
	.byte $71, $71, $91, $91, $B1, $21, $41, $41, $51, $51, $71, $71, $91, $01, $11, $21; $96B7 read
	.byte $31, $41, $51, $61, $71, $91, $41, $03, $E4, $91, $E3, $01, $41, $71, $51, $41; $96C7 read
	.byte $21, $41, $E4, $71, $91, $E3, $41, $21, $E4, $71, $51, $41, $21, $71, $51, $41; $96D7 read
	.byte $21, $E3, $03, $E4, $41, $71, $E3, $05, $E4, $71, $FE, $FF, $07, $96; $96E7 read
	.byte $FD                                                     ; $96F5 unread
	.byte $EA, $04, $D5, $02, $E3, $01, $C1, $41, $C1, $41, $C1, $21, $C1, $21, $C1, $41; $96F6 read
	.byte $C1, $41, $C1, $41, $C1, $21, $C1, $41, $C1, $41, $C1, $41, $C1, $01, $C1, $01; $9706 read
	.byte $01, $01, $C1, $01, $01, $41, $C1, $91, $C1, $41, $C1, $91, $C1, $41, $C1, $71; $9716 read
	.byte $71, $41, $C1, $C1, $41, $41, $C1, $41, $C1, $41, $C1, $41, $C1, $01, $C1, $41; $9726 read
	.byte $C1, $51, $C1, $71, $C1, $71, $C1, $71, $C1, $71, $C1, $71, $C1, $41, $C1, $41; $9736 read
	.byte $C1, $41, $C1, $C1, $41, $21, $C1, $21, $C1, $41, $C1, $41, $C1, $01, $C1, $21; $9746 read
	.byte $C1, $41, $C1, $01, $01, $41, $C1, $41, $C1, $41, $C1, $41, $C1, $21, $C1, $21; $9756 read
	.byte $C1, $41, $C1, $71, $C1, $21, $C1, $71, $C1, $21, $C1, $21, $C1, $01, $C1, $41; $9766 read
	.byte $C1, $71, $C1, $41, $C1, $21, $C1, $21, $C1, $21, $C1, $21, $C1, $41, $C1, $21; $9776 read
	.byte $C1, $41, $C1, $51, $C1, $21, $C1, $41, $C1, $21, $C1, $41, $C1, $01, $C1, $21; $9786 read
	.byte $C1, $41, $C1, $21, $C1, $41, $C1, $41, $C1, $41, $C1, $41, $41, $51, $41, $21; $9796 read
	.byte $41, $71, $C1, $41, $C1, $71, $51, $41, $21, $71, $51, $41, $21, $01, $C1, $01; $97A6 read
	.byte $C1, $01, $01, $C1, $01, $FE, $FF, $F6, $96             ; $97B6 read
	.byte $FD                                                     ; $97BF unread
	.byte $02, $00, $CA, $97, $01, $BF, $98, $02, $A9, $99, $E9, $30, $EA, $04, $D5, $70; $97C0 read
	.byte $02, $12, $E4, $41, $71, $21, $51, $41, $C1, $41, $C1, $E3, $21, $C1, $01, $C1; $97D0 read
	.byte $E4, $71, $71, $E3, $21, $21, $21, $20, $40, $51, $40, $20, $E4, $B1, $B0, $E3; $97E0 read
	.byte $00, $21, $C1, $E4, $70, $70, $70, $70, $E3, $40, $40, $40, $40, $20, $20, $20; $97F0 read
	.byte $20, $01, $C1, $E2, $01, $E3, $B1, $91, $C1, $71, $51, $41, $C1, $91, $71, $51; $9800 read
	.byte $C1, $41, $C1, $41, $C1, $51, $20, $50, $41, $C1, $41, $00, $40, $21, $C1, $E4; $9810 read
	.byte $71, $91, $B1, $71, $E3, $07, $20, $40, $20, $40, $51, $51, $E4, $B0, $E3, $00; $9820 read
	.byte $E4, $B0, $E3, $00, $21, $21, $E4, $70, $E3, $70, $E4, $70, $E3, $70, $40, $E2; $9830 read
	.byte $40, $E3, $40, $E2, $00, $E3, $20, $20, $20, $10, $01, $C1, $E2, $01, $E3, $B1; $9840 read
	.byte $90, $70, $91, $71, $51, $40, $50, $71, $90, $50, $40, $20, $51, $C1, $40, $00; $9850 read
	.byte $E4, $B0, $E3, $00, $41, $C1, $51, $C0, $50, $41, $C0, $40, $21, $C0, $20, $E4; $9860 read
	.byte $B1, $C1, $71, $91, $B1, $71, $E3, $07, $E4, $70, $E3, $70, $E4, $70, $E3, $70; $9870 read
	.byte $40, $E2, $40, $E3, $40, $E2, $00, $E3, $20, $20, $20, $10, $01, $C1, $E2, $01; $9880 read
	.byte $E3, $B1, $90, $70, $91, $71, $51, $40, $50, $71, $90, $50, $40, $20, $51, $C1; $9890 read
	.byte $40, $00, $E4, $B0, $E3, $00, $41, $C1, $51, $C0, $50, $41, $C0, $40, $21, $C0; $98A0 read
	.byte $20, $E4, $B1, $C1, $71, $91, $B1, $71, $E3, $07, $FE, $FF, $CA, $97; $98B0 read
	.byte $FD                                                     ; $98BE unread
	.byte $EA, $04, $D5, $70, $02, $12, $E3, $70, $00, $20, $40, $51, $C1, $90, $C0, $80; $98BF read
	.byte $C0, $70, $C0, $60, $C0, $50, $E4, $B0, $E3, $00, $20, $41, $C1, $20, $40, $00; $98CF read
	.byte $20, $50, $70, $40, $50, $50, $80, $50, $80, $50, $90, $50, $90, $20, $40, $20; $98DF read
	.byte $40, $50, $70, $50, $70, $0B, $E4, $01, $21, $E3, $40, $40, $40, $00, $51, $40; $98EF read
	.byte $50, $20, $20, $20, $E4, $B0, $E3, $41, $20, $40, $00, $E4, $91, $E3, $00, $50; $98FF read
	.byte $21, $50, $80, $41, $80, $90, $C0, $90, $C0, $50, $50, $50, $C0, $71, $50, $70; $990F read
	.byte $40, $40, $40, $00, $51, $40, $50, $20, $20, $20, $E4, $B0, $E3, $41, $20, $00; $991F read
	.byte $07, $E4, $71, $71, $E3, $21, $51, $E4, $71, $71, $E3, $51, $21, $0B, $00, $20; $992F read
	.byte $40, $50, $70, $70, $70, $40, $91, $70, $90, $20, $20, $20, $E4, $B0, $E3, $71; $993F read
	.byte $50, $70, $E4, $91, $E3, $01, $51, $91, $41, $C1, $C1, $41, $20, $50, $91, $41; $994F read
	.byte $C1, $20, $50, $71, $21, $E4, $71, $E3, $20, $20, $20, $E4, $B0, $E3, $41, $21; $995F read
	.byte $07, $0B, $00, $20, $40, $50, $70, $70, $70, $40, $91, $70, $90, $20, $20, $20; $996F read
	.byte $E4, $B0, $E3, $71, $50, $70, $E4, $91, $E3, $01, $51, $91, $41, $C1, $C1, $41; $997F read
	.byte $20, $50, $91, $41, $C1, $20, $50, $71, $21, $E4, $71, $E3, $20, $20, $20, $E4; $998F read
	.byte $B0, $E3, $41, $21, $07, $FE, $FF, $BF, $98             ; $999F read
	.byte $FD                                                     ; $99A8 unread
	.byte $EA, $04, $D5, $02, $E3, $71, $C1, $41, $C1, $51, $C1, $51, $C1, $21, $C1, $41; $99A9 read
	.byte $C1, $41, $C1, $21, $C1, $51, $C1, $51, $51, $51, $C1, $51, $51, $01, $C1, $01; $99B9 read
	.byte $C1, $01, $C1, $C1, $01, $41, $C1, $21, $C1, $21, $C1, $41, $C1, $51, $51, $21; $99C9 read
	.byte $21, $41, $41, $41, $41, $21, $21, $21, $21, $41, $C1, $21, $C1, $21, $C1, $41; $99D9 read
	.byte $C1, $01, $C1, $01, $01, $71, $71, $21, $C1, $71, $71, $21, $C1, $01, $C1, $41; $99E9 read
	.byte $C1, $01, $C1, $01, $C1, $41, $C1, $41, $C1, $21, $C1, $21, $C1, $51, $C1, $51; $99F9 read
	.byte $C1, $41, $C1, $41, $C1, $21, $C1, $41, $C1, $21, $C1, $21, $21, $71, $C1, $71; $9A09 read
	.byte $C1, $01, $C1, $01, $C1, $01, $C1, $41, $C1, $01, $C1, $01, $C1, $41, $C1, $41; $9A19 read
	.byte $C1, $21, $C1, $21, $C1, $51, $C1, $51, $C1, $41, $C1, $41, $C1, $21, $C1, $41; $9A29 read
	.byte $C1, $21, $C1, $21, $21, $71, $C1, $71, $C1, $01, $C1, $01, $C1, $FE, $FF, $A9; $9A39 read
	.byte $99                                                     ; $9A49 read
	.byte $FD                                                     ; $9A4A unread
	.byte $02, $00, $55, $9A, $01, $0C, $9B, $02, $95, $9B, $E9, $30, $EA, $04, $D6, $70; $9A4B read
	.byte $02, $12, $E4, $70, $50, $40, $20, $70, $50, $40, $20, $70, $50, $40, $20, $70; $9A5B read
	.byte $50, $40, $20, $50, $40, $20, $00, $50, $40, $20, $00, $50, $40, $20, $00, $50; $9A6B read
	.byte $40, $20, $00, $20, $30, $40, $50, $60, $70, $80, $90, $A0, $B0, $E3, $00, $20; $9A7B read
	.byte $40, $50, $40, $30, $E4, $71, $90, $70, $71, $90, $70, $51, $70, $50, $51, $70; $9A8B read
	.byte $50, $40, $40, $E5, $70, $70, $E4, $40, $40, $E5, $70, $70, $E4, $40, $40, $E5; $9A9B read
	.byte $70, $70, $E4, $40, $40, $70, $70, $90, $E3, $00, $20, $30, $40, $50, $70, $80; $9AAB read
	.byte $E4, $90, $E3, $00, $20, $30, $40, $50, $70, $80, $90, $40, $00, $E4, $B0, $90; $9ABB read
	.byte $40, $00, $E5, $B0, $E4, $92, $90, $E3, $01, $E4, $91, $E3, $20, $40, $51, $50; $9ACB read
	.byte $70, $91, $90, $E2, $20, $51, $E4, $90, $E3, $20, $51, $E4, $40, $70, $B0, $70; $9ADB read
	.byte $B0, $E3, $40, $E4, $B0, $E3, $40, $70, $40, $70, $B0, $70, $B0, $E2, $41, $E3; $9AEB read
	.byte $91, $90, $90, $91, $90, $90, $41, $40, $40, $41, $40, $40, $FE, $FF, $55, $9A; $9AFB read
	.byte $FD                                                     ; $9B0B unread
	.byte $EA, $04, $D6, $70, $02, $12, $E2, $02, $E3, $70, $41, $C1, $71, $C1, $71, $C1; $9B0C read
	.byte $52, $40, $21, $C1, $91, $C1, $91, $91, $E4, $20, $30, $40, $50, $60, $70, $80; $9B1C read
	.byte $90, $A0, $B0, $E3, $00, $20, $40, $50, $40, $30, $E4, $71, $90, $70, $71, $90; $9B2C read
	.byte $70, $51, $70, $50, $51, $70, $50, $E3, $01, $71, $41, $E2, $01, $E3, $71, $41; $9B3C read
	.byte $E2, $01, $E3, $41, $E4, $90, $E3, $00, $20, $30, $40, $50, $70, $80, $E4, $90; $9B4C read
	.byte $E3, $00, $20, $30, $40, $50, $70, $80, $92, $40, $02, $E4, $B0, $92, $90, $E3; $9B5C read
	.byte $01, $E4, $91, $91, $E3, $21, $51, $91, $E2, $21, $21, $21, $21, $42, $40, $71; $9B6C read
	.byte $41, $E3, $B1, $71, $41, $C1, $01, $00, $00, $41, $40, $40, $E4, $91, $90, $90; $9B7C read
	.byte $E3, $01, $00, $00, $FE, $FF, $0C, $9B                  ; $9B8C read
	.byte $FD                                                     ; $9B94 unread
	.byte $EA, $04, $D6, $02, $E3, $72, $70, $71, $71, $72, $70, $71, $C1, $51, $C1, $21; $9B95 read
	.byte $C1, $51, $C1, $71, $21, $71, $C1, $21, $C1, $41, $C1, $51, $C1, $41, $C1, $41; $9BA5 read
	.byte $C1, $21, $C1, $21, $C1, $01, $C1, $41, $C1, $01, $C1, $41, $C1, $42, $40, $21; $9BB5 read
	.byte $C1, $41, $C1, $41, $C1, $41, $C1, $41, $C1, $41, $41, $C1, $41, $21, $C1, $21; $9BC5 read
	.byte $21, $21, $C1, $21, $C1, $41, $C1, $C1, $41, $41, $C1, $C1, $41, $91, $C1, $C1; $9BD5 read
	.byte $91, $91, $C1, $C1, $91, $FE, $FF, $95, $9B             ; $9BE5 read
	.byte $FD                                                     ; $9BEE unread
	.byte $00, $04, $F3, $9B, $01, $70, $88, $B0, $64, $B0, $15, $B0, $59; $9BEF read
	.byte $B0, $11, $FB, $B0, $50, $FE, $04, $FB, $B0, $15, $FE, $03, $FB, $B0, $64, $FE; $9BFC unread
	.byte $04, $FF                                                ; $9C0C unread
	.byte $00, $05, $12, $9C, $01, $FB, $EE, $EF, $FE, $02, $01, $EF, $F8, $EF, $EC, $EB; $9C0E read
	.byte $00, $00, $EB, $EB, $EB, $02, $DB, $CD, $BC, $AB, $9B, $BB, $7B, $6B, $03, $5B; $9C1E read
	.byte $4B, $3C, $2C, $1B, $FF, $01, $04, $3A, $9C, $05, $6A, $9C, $01, $70, $A2, $FB; $9C2E read
	.byte $F3, $BA, $83, $97, $53, $37, $23, $17, $FE, $18, $FB, $B3, $8A, $33, $37, $23; $9C3E read
	.byte $27, $13, $27, $FE, $03, $FB, $73, $8A, $33, $37, $23, $27, $13, $27, $FE, $03; $9C4E read
	.byte $FB, $43, $8A, $33, $37, $23, $27, $13, $27, $FE, $03, $FF, $02, $FB, $6E, $5E; $9C5E read
	.byte $FE, $03, $02, $FB, $EA, $EF, $FE, $02, $0A, $EE, $01, $EF, $02, $FB, $EA, $EF; $9C6E read
	.byte $FE, $04, $0A, $ED, $01, $EF, $0A, $ED, $ED, $03, $FB, $E9, $EF, $FE, $04, $0A; $9C7E read
	.byte $ED, $01, $EF, $03, $EA, $EF, $0A, $ED, $01, $EF, $07, $EC, $EB, $DB, $CB, $BB; $9C8E read
	.byte $AB, $9B, $8B, $7B, $6B, $5C, $4B, $3B, $2C, $1C, $FF, $00, $04, $AD, $9C, $03; $9C9E read
	.byte $33, $83, $64, $33, $B1, $7D, $70, $7F, $50, $5F, $40, $5F, $30, $5F, $00, $FF; $9CAE read
	.byte $00, $04, $C2, $9C, $0F, $10, $AA, $F0, $EF, $FF        ; $9CBE read
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9CC8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9CD8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9CE8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9CF8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9D08 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9D18 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9D28 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9D38 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9D48 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9D58 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9D68 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9D78 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9D88 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9D98 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9DA8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9DB8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9DC8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9DD8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9DE8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9DF8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9E08 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9E18 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9E28 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9E38 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9E48 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9E58 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9E68 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9E78 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9E88 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9E98 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9EA8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9EB8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9EC8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9ED8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9EE8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9EF8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F08 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F18 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F28 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F38 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F48 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F58 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F68 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F78 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F88 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9F98 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9FA8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9FB8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9FC8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9FD8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00; $9FE8 unread
	.byte $00, $00, $00, $00, $00, $00, $00, $00                  ; $9FF8 unread

