; generated from symbols.txt (RAM, registers)
.ifndef SYMBOLS_INC
SYMBOLS_INC = 1
ppuctrl_shadow           = $000A
scroll_y_ppu             = $000B  ; scroll_y mod 240, written to PPUSCROLL
brightness               = $000F  ; = UM6578 $0991: added to every palette byte on copy (fades) (1/1 votes)
ptr16                    = $0016  ; = UM6578 $0016: general pointer (metasprite, DMA list, jump vector) (14/16 votes)
stage                    = $0030  ; = UM6578 $0030: 0-3 (5/6 votes)
paused                   = $0032  ; = UM6578 $0032 (8/8 votes)
spr_attr_add             = $0036  ; = UM6578 $0036: added to every metasprite attribute (2/2 votes)
rng_a                    = $0037  ; = UM6578 $0037 (4/4 votes)
rng_b                    = $0038  ; = UM6578 $0038 (4/4 votes)
frame_tick               = $0039  ; = UM6578 $0039 (16/16 votes)
module                   = $0044  ; = UM6578 $0044: 0 title, 1/2 other screens (see docs/game/engine.md) (5/5 votes)
spr_count                = $0055  ; = UM6578 $0055 (9/9 votes)
spr_x                    = $0056  ; = UM6578 $0056 (3/3 votes)
spr_y                    = $0058  ; = UM6578 $0058 (3/3 votes)
oam_index                = $005E  ; = UM6578 $005E (10/10 votes)
oam_rotation             = $005F  ; = UM6578 $005F (2/2 votes)
scroll_x                 = $0060  ; = UM6578 $0060 (5/6 votes)
scroll_y                 = $0062  ; = UM6578 $0062 (10/12 votes)
script_ptr               = $0084  ; = UM6578 $0084 (13/13 votes)
script_enabled           = $0086  ; = UM6578 $0086 (5/5 votes)
script_wait              = $0089  ; = UM6578 $0089 (3/3 votes)
obj_start                = $0091  ; = UM6578 $0091: rotating first slot for UpdateObjects (3/3 votes)
weapon                   = $0093  ; = UM6578 $0093: 0-4 (5/5 votes)
weapon_level             = $0094  ; = UM6578 $0094 (18/18 votes)
homing_search_slot       = $0097  ; = UM6578 $0097: rotating start of the homing shots' target search (3/3 votes)
player_flags             = $0098  ; = UM6578 $0098: per player (18/19 votes)
player_state             = $009A  ; = UM6578 $009A: per player (5/6 votes)
pshot_active             = $00A0  ; = UM6578 $00A0: 16 player-shot slots, bit 7 active, bit 6 piercing, low nibble = sprite flags (20/20 votes)
obj_active               = $00B0  ; = UM6578 $00B0: 32 slots, bit 7 = active (30/30 votes)
snd_data_ptr             = $00E0  ; = UM6578 $00E0: (2) current channel's data pointer while parsing (43/43 votes)
snd_tmp                  = $00E2  ; = UM6578 $00E2: (2) scratch; also the indirect-jump vector for the handler tables (51/51 votes)
snd_tmp2                 = $00E4  ; = UM6578 $00E4: scratch (saved x in PlaySound, loop/echo temps) (14/14 votes)
snd_tmp3                 = $00E5  ; = UM6578 $00E5: scratch (saved y in PlaySound, ComputeReleasePoint high byte) (9/9 votes)
snd_init_ptr             = $00E6  ; = UM6578 $00E6: (2) PlaySound: channel data pointer being installed (2/2 votes)
snd_header_ptr           = $00E8  ; = UM6578 $00E8: (2) PlaySound: pointer to the sound header (5/5 votes)
snd_header_count         = $00EA  ; = UM6578 $00EA: PlaySound: channels left in the header (2/2 votes)
snd_period_lo            = $00EC  ; = UM6578 $00EC: period being built/written (noise: period index) (17/17 votes)
snd_period_hi            = $00ED  ; = UM6578 $00ED (19/19 votes)
row_dma_buf              = $0100  ; 64 bytes, DMAed to the nametable
fill_x                   = $0400  ; 16-bit
fill_y                   = $0402  ; 16-bit
scroll_speed             = $0424
row_upload_queued        = $0425
row_buf_a                = $0430
row_buf_b                = $0440
row_buf_c                = $0450  ; bottom-left tiles of the metatile row
row_buf_d                = $0460  ; bottom-right tiles
attr_row_buf             = $0470  ; 8 attribute bytes for the row
pshot_type               = $0480  ; = UM6578 $0500: player shots (10/10 votes)
pshot_frame              = $0490  ; = UM6578 $0510 (16/16 votes)
pshot_x                  = $04B0  ; = UM6578 $0530 (16/16 votes)
pshot_dx                 = $04D0  ; = UM6578 $0550 (10/10 votes)
pshot_y                  = $04F0  ; = UM6578 $0570 (14/14 votes)
pshot_dy                 = $0510  ; = UM6578 $0590 (10/10 votes)
pshot_timer              = $0520  ; = UM6578 $05A0: launch delay (weapon 1), target slot (homing), life counter (puffs) (9/9 votes)
pshot_angle              = $0530  ; = UM6578 $05B0: homing shot direction ($80 = full circle) (5/5 votes)
obj_type                 = $0550
obj_frame                = $0570  ; = UM6578 $05F0 (23/24 votes)
obj_x                    = $05B0  ; = UM6578 $0630 (48/49 votes)
obj_dx_lo                = $05D0  ; = UM6578 $0650 (11/11 votes)
obj_dx                   = $05F0  ; = UM6578 $0670 (22/22 votes)
obj_y                    = $0630  ; = UM6578 $06B0 (45/46 votes)
obj_dy_lo                = $0650  ; = UM6578 $06D0 (15/15 votes)
obj_dy                   = $0670  ; = UM6578 $06F0 (20/20 votes)
obj_anim_timer           = $0690  ; = UM6578 $0710 (14/14 votes)
obj_hp                   = $06B0  ; = UM6578 $0730: 0 = not shootable, negative = indestructible (12/13 votes)
obj_points               = $06D0  ; = UM6578 $0750: score value nibbles for AwardPoints (6/6 votes)
obj_angle                = $0710  ; = UM6578 $0790: direction for SetObjectVelocityFromAngle (also a scratch counter for some types) (27/27 votes)
obj_phase                = $0730
PPUCTRL                  = $2000
PPUMASK                  = $2001
PPUSTATUS                = $2002
OAMADDR                  = $2003
OAMDATA                  = $2004
PPUSCROLL                = $2005
PPUADDR                  = $2006
PPUDATA                  = $2007
VT_VIDEOCTRL             = $2010  ; extended video modes (4bpp BG/sprites etc.)
VT_LCDCTRL               = $2011
VT_CHR_1K_4              = $2012  ; CHR bank regs (1K units, MMC3-style)
VT_CHR_1K_5              = $2013
VT_CHR_1K_6              = $2014
VT_CHR_1K_7              = $2015
VT_CHR_2K_0              = $2016
VT_CHR_2K_2              = $2017
VT_CHR_HIGH              = $2018  ; VA18-20, BKPAGE, VRWB
VT_GUN                   = $2019
VT_CHR_OUTER             = $201A
SQ1_VOL                  = $4000
SQ1_SWEEP                = $4001
SQ1_LO                   = $4002
SQ1_HI                   = $4003
SQ2_VOL                  = $4004
SQ2_SWEEP                = $4005
SQ2_LO                   = $4006
SQ2_HI                   = $4007
TRI_LINEAR               = $4008
TRI_LO                   = $400A
TRI_HI                   = $400B
NOISE_VOL                = $400C
NOISE_LO                 = $400E
NOISE_HI                 = $400F
DMC_FREQ                 = $4010
DMC_RAW                  = $4011
DMC_START                = $4012
DMC_LEN                  = $4013
OAMDMA                   = $4014
SND_CHN                  = $4015
JOY1                     = $4016
JOY2                     = $4017
VT_OUTERBANK             = $4100
VT_IRQLATCH              = $4101
VT_IRQRELOAD             = $4102
VT_IRQDISABLE            = $4103
VT_IRQENABLE             = $4104
VT_BANKMODE              = $4105
VT_MIRROR                = $4106
VT_PRG0                  = $4107  ; 8K PRG bank at $8000
VT_PRG1                  = $4108  ; 8K PRG bank at $A000
VT_PRG2                  = $4109
VT_PRG3                  = $410A
VT_PRGSIZE               = $410B
VT_ENCRYPT               = $4169  ; Jungletac: b0=1 disables opcode scrambling (never written)
ranking_table            = $6400  ; 7 entries of 10 bytes (3 letters, 7 digits)
player_bank_frame        = $6800
player_x                 = $6802  ; per player
player_y                 = $6804  ; per player
invincible_timer         = $6806  ; = UM6578 $0986 (6/6 votes)
script_tick_mask         = $680B  ; = UM6578 $098B (1/1 votes)
lives                    = $6810  ; indexed by player
split_irq_enabled        = $6812
frame_ready              = $6816  ; main loop sets 1, NMI does the frame work and clears it
frame_counter            = $6817  ; = UM6578 $0999 (1/1 votes)
boss_defeated            = $6818  ; = UM6578 $099A: set when a boss dies; script opcode $2A waits for it (4/4 votes)
two_players              = $681B
cur_player               = $681C
score_p1                 = $6826  ; 8 digits
score_p2                 = $682E
free_slot_list           = $6900  ; = UM6578 $0970: filled by ListFreeObjectSlots / ListFreeShotSlots, 1-based (6/6 votes)
videoctrl_shadow         = $6F00
chr_high_shadow          = $6F01
chr_bank_base            = $6F02
joy_held                 = $6F10  ; per player
joy_pressed              = $6F12  ; per player
joy_prev                 = $6F14  ; per player
snd_note_timer           = $7701  ; = UM6578 $1801: [6] frames left in the current note/event (7/7 votes)
snd_channel_sound        = $7707  ; = UM6578 $1807: [6] sound number on the channel, 0 = idle; a new sound takes a channel only if >= this (8/8 votes)
snd_length_unit          = $770D  ; = UM6578 $180D: [6] frames per length step ($0n / $Dn / $E6) (8/8 votes)
snd_channel_flags        = $7713  ; = UM6578 $1813: [6] b0 sfx (register) format, b1-2 envelope phase, b3 loop mark set, b5 in subroutine, b6 resting, b7 sweep on (ch3: DMC kit) (43/43 votes)
snd_loop_counter         = $7719  ; = UM6578 $1819: [6] (4/4 votes)
snd_ptr_lo               = $7725  ; = UM6578 $1825: [6] channel data pointer (6/6 votes)
snd_ptr_hi               = $772B  ; = UM6578 $182B: [6] (6/6 votes)
snd_return_ptr_lo        = $7749  ; = UM6578 $1849: [6] $FD call return address (2/2 votes)
snd_return_ptr_hi        = $774F  ; = UM6578 $184F: [6] (2/2 votes)
snd_period_hi_shadow     = $7755  ; = UM6578 $1855: [6] last value written to SQx_HI etc. ($F8 at start forces a write) (4/4 votes)
snd_cur_channel          = $7758  ; = UM6578 $1858: channel being ticked (0-5) (19/19 votes)
snd_cur_volume           = $775B  ; = UM6578 $185B: [2] current envelope volume (squares) (7/7 votes)
snd_cur_regofs           = $775D  ; = UM6578 $185D: APU register offset of the channel being ticked (also written by SelectSong) (3/3 votes)
snd_new_sound            = $775E  ; = UM6578 $185E: PlaySound: sound number being started (6/6 votes)
snd_volume               = $7761  ; = UM6578 $1861: [6] volume / attenuation nibble from $Dn or sfx notes (6/6 votes)
snd_tri_linear_param     = $7763  ; = UM6578 $1863: triangle: $Dn parameter for TRI_LINEAR (= snd_volume+2) (2/2 votes)
snd_tri_decay_timer      = $7764  ; = UM6578 $1864: frame counter for the triangle linear-counter decay (4/4 votes)
snd_duty                 = $7767  ; = UM6578 $1867: [2..] duty/control bits ORed into SQx_VOL (b4 = constant volume) (8/8 votes)
snd_pause_flag           = $7769  ; = UM6578 $1869: nonzero: only sound $27 ticks, SQ1 restore writes silence; never written in this ROM (would be snd_duty+2) (2/2 votes)
snd_speed_divider        = $776A  ; = UM6578 $186A: $EE: tick only every N calls (used by Unref_02_8141 only) (1/1 votes)
snd_vol_attenuation      = $776D  ; = UM6578 $186D: [3] subtracted from envelope volume ($F0-$FA, $Dn) (4/4 votes)
snd_fx_flags             = $7772  ; = UM6578 $1872: [5] b4 vibrato on, b5 alternate duty active, b7 set by $Dn envelope bit6 (21/21 votes)
snd_sfx_sweep            = $777A  ; = UM6578 $187A: channel-4 sweep value written (never read) (1/1 votes)
snd_drum_kit_offset      = $7784  ; = UM6578 $1884: DMC kit: sample index = drum number + this (3/$0F/$1B) (4/4 votes)
snd_detune               = $7786  ; = UM6578 $1886: [5] period offset ($ED/$EF): b7 set = add, else subtract (2/2 votes)
snd_tri_linear           = $7789  ; = UM6578 $1889: last value written to TRI_LINEAR (3/3 votes)
snd_detune_ch4           = $778A  ; = UM6578 $188A: snd_detune+4, also cleared when the SQ1 sfx ends (1/1 votes)
snd_octave               = $778B  ; = UM6578 $188B: [3] $E0-$E5: period >>= (5 - octave) (2/2 votes)
snd_transpose            = $778E  ; = UM6578 $188E: [3] $EA: note index offset (2 per semitone, b7 = down) (3/3 votes)
snd_base_period_lo       = $7791  ; = UM6578 $1891: [3] note period before detune/vibrato (4/4 votes)
snd_base_period_hi       = $7794  ; = UM6578 $1894: [3] (6/6 votes)
snd_envelope_id          = $7797  ; = UM6578 $1897: [2] EnvelopePtrTable index, b7 = none (linear decay instead) (5/5 votes)
snd_env_timer            = $7799  ; = UM6578 $1899: [2] frames left on the current envelope step (6/6 votes)
snd_env_pos              = $779B  ; = UM6578 $189B: [2] (10/10 votes)
snd_env_loop_count       = $779D  ; = UM6578 $189D: [2] (4/4 votes)
snd_env_loop_pos         = $779F  ; = UM6578 $189F: [2] (4/4 votes)
snd_release_point        = $77A1  ; = UM6578 $18A1: [2] release starts when snd_note_timer drops below this (2/2 votes)
snd_release_fraction     = $77A3  ; = UM6578 $18A3: [2] release point = note length * n / 16 (2/2 votes)
snd_release_rate         = $77A5  ; = UM6578 $18A5: [2] frames per release step (5/5 votes)
snd_release_timer        = $77A7  ; = UM6578 $18A7: [2] (6/6 votes)
snd_period_lo_shadow     = $77A9  ; = UM6578 $18A9: [2] last SQx_LO written (2/2 votes)
snd_vibrato_delay        = $77AB  ; = UM6578 $18AB: [2] (2/2 votes)
snd_vibrato_timer        = $77AD  ; = UM6578 $18AD: [2] $FF = vibrato table ended (8/8 votes)
snd_vibrato_depth        = $77AF  ; = UM6578 $18AF: [2] (1/1 votes)
snd_vibrato_id           = $77B1  ; = UM6578 $18B1: [2] EnvelopePtrTable index for the pitch table ($EB arg - $50) (1/1 votes)
snd_vibrato_pos          = $77B3  ; = UM6578 $18B3: [2] (8/8 votes)
snd_vibrato_loop_pos     = $77B5  ; = UM6578 $18B5: [2] (4/4 votes)
snd_vibrato_loop_count   = $77B7  ; = UM6578 $18B7: [2] (4/4 votes)
snd_duty_switch          = $77B9  ; = UM6578 $18B9: [2] $E9: hi nibble alternate duty, b0 at note start, b1 at release, b2-3 fixed release volume (6/6 votes)
snd_echo_ctrl            = $77BB  ; = UM6578 $18BB: [2] $EC: b7 off, lo nibble delay, b4 double rate, b6 fill history (9/9 votes)
snd_echo_index           = $77BD  ; = UM6578 $18BD: [2] 0-3 ring position (5/5 votes)
snd_release_atten        = $77BF  ; = UM6578 $18BF: [2] subtracted from envelope volume during release (max $0F) (5/5 votes)
snd_echo_period_lo       = $77C1  ; = UM6578 $18C1: [8] 4-entry period history per square channel (3/3 votes)
snd_echo_period_hi       = $77C9  ; = UM6578 $18C9: [8] (3/3 votes)
snd_drum_sound           = $77CB  ; = UM6578 $18CB: PlayDrumSound temp (2/2 votes)
sound_request            = $77CD
eshot_active             = $7C00  ; = UM6578 $07D0: enemy shots (14/14 votes)
eshot_type               = $7C20
eshot_frame              = $7C40  ; = UM6578 $0810 (4/4 votes)
eshot_y                  = $7C80  ; = UM6578 $0850 (8/8 votes)
eshot_dy_lo              = $7CA0  ; = UM6578 $0870 (6/6 votes)
eshot_dy                 = $7CC0  ; = UM6578 $0890 (7/7 votes)
eshot_x                  = $7D00  ; = UM6578 $08D0 (9/9 votes)
eshot_dx_lo              = $7D20  ; = UM6578 $08F0 (6/6 votes)
eshot_dx                 = $7D40  ; = UM6578 $0910 (7/7 votes)
name_entry_active        = $7F04
ranking_initialized      = $7F15
.endif
