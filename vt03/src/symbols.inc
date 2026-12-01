; generated from symbols.txt (RAM, registers)
.ifndef SYMBOLS_INC
SYMBOLS_INC = 1
stage_map_ptr            = $0000  ; = UM6578 $0000: map header ($8025+2s); ReadStageMapHeader/InitStageScroll step it past the 2+4 header bytes, then it is the screen layout (one screen number per map screen, row-major, map_width per row) read by ReadMapCell. Also the base of the zero-page clear loops, and GameScriptEnd's source pointer for the ExitToMenuStub copy (11/11 votes)
stage_screens_ptr        = $0002  ; = UM6578 $0002: screen data ($802D+2s): 256 metatile numbers per screen, ReadMapCell adds the screen number to the high byte. GameScriptEnd copies ExitToMenuStub to $0002 and jumps there (1/1 votes)
metatile_table_ptr       = $0004  ; = UM6578 $0004: metatile definitions ($8035+2s), 8 bytes per metatile (LookupMetatile) (1/1 votes)
stage_gfx_ptr            = $0006  ; = UM6578 $0006: $803D+2s: DMA list (LoadStageGfx) / table of DMA-list pointers (ScriptOpQueueGfx, script op $27) (2/2 votes)
ppuctrl_shadow           = $000A
scroll_y_ppu             = $000B  ; scroll_y mod 240, written to PPUSCROLL
brightness               = $000F  ; = UM6578 $0991: added to every palette byte on copy (fades) (1/1 votes)
tmp_ptr10                = $0010  ; = UM6578 $0010: scratch pointer: InitStageScript (StageScriptTable), HandleTitleChoice (jmp vector), ranking table walk at $1350+ (DrawRanking, InsertRankingEntry, name entry) (39/39 votes)
tmp_ptr12                = $0012  ; = UM6578 $0012: scratch pointer: ranking entry (DrawRankingName/Score, InsertRankingEntry), RunStageTimer jump vector (JumpVia12); bank 0 gun routines use $12/$13 as a spawn point x/y for SpawnShotAtPoint / SpawnFallingShotAtPoint (43/43 votes)
ranking_row_dest         = $0014  ; = UM6578 $0014: DrawRanking: per-row destination ($1410 + $80*row), copied to ptr16 for DrawLetter/DrawBigDigit (4/4 votes)
ptr16                    = $0016  ; = UM6578 $0016: general pointer (metasprite, DMA list, jump vector) (14/16 votes)
copy_src_ptr             = $001A  ; = UM6578 $001A: CopyBytesAddBrightness source (IncPtr1A); also built by LookupMetatile (metatile entry), ReadMapCell (screen data), CalcColumnVRAMAddr (VRAM address, unused) and Unref_FAD6 (2/2 votes)
copy_dest_ptr            = $001C  ; = UM6578 $001C: CopyBytesAddBrightness destination (IncPtr1C): palette_src for CopyPaletteFromStack, $0410 for LookupMetatile (2/2 votes)
copy_count               = $001E  ; = UM6578 $001E: CopyBytesAddBrightness: byte count - 1 (16-bit, counts down to -1) (2/2 votes)
tmp_ptr25                = $0025  ; = UM6578 $0025: shared scratch: frame-list pointer for DrawObjectSprite, jmp vector (JumpVia25), PutSprite y/x ($25/$26), SquareHalf result, vector/velocity results (VectorToPlayer, ComputeVelocity, RandomOffsetPair), CountObjectsByGroup counters ($25,x) (85/85 votes)
tmp_ptr27                = $0027  ; = UM6578 $0027: shared scratch: PaletteEffect jmp vector, second word of vector/velocity results (dy), Weapon2ShotOffset (33/34 votes)
tmp29                    = $0029  ; = UM6578 $0029: shared 16-bit scratch: DistSqToObjectAtAngle/DistSqToPlayerAtAngle result, HalveVector x part, ComputeVelocity table x, Weapon2ShotOffset (22/22 votes)
tmp_ptr2b                = $002B  ; = UM6578 $002B: shared scratch: saved distance in HomingTurnDirection/ChooseTurnTowardsPlayer, HalveVector y part, ComputeVelocity table y, jmp vector in SpawnObjectFromBlock, counter in CountFreeObjectRun (14/14 votes)
spawn_block_ptr          = $002D  ; = UM6578 $002D: shared scratch: spawn/graphics parameter-block pointer (ScriptOpNN_Spawn, CopyObjectTemplate, LoadObjectPalette, PaletteMatches, ChooseSpritePalette); homing shot x/y in HomingTurnDirection/DistSqToObjectAtAngle (33/33 votes)
tmp2f                    = $002F  ; = UM6578 $002F: scratch: homing angle (HomingTurnDirection, ChooseTurnTowardsPlayer, PlayerShotType3_Update); sprite palette attribute chosen by ChooseSpritePalette/UsePalette1/AllocateObjects (0 or 4, ORed with tmp34) (17/18 votes)
stage                    = $0030  ; = UM6578 $0030: 0-3 (5/6 votes)
game_loop_exit           = $0031  ; = UM6578 $0031: nonzero ends GameLoop: set by ScriptOp2F_GameClear ($09A4=1) and EnemyShotType8_Update (game-over timer, $09A4=0); cleared by StartGame/GameLoop (1/1 votes)
paused                   = $0032  ; = UM6578 $0032 (8/8 votes)
stage_data_bank          = $0033  ; = UM6578 $0033: 8K bank of the stage data ($8021+stage), paged by SelectStageBank (same value as stage_bank); SubtractObjectDY also uses it as a temp (clobbers it) (3/3 votes)
tmp34                    = $0034  ; = UM6578 $0034: scratch: saved x (HomingTurnDirection, TurnObjectTowardsPlayer), sprite palette slot found by FindFreeSlots/SetupPaletteSlot2 (0-3), ChooseTurnTowardsPlayer difference (19/19 votes)
spr_attr_add             = $0036  ; = UM6578 $0036: added to every metasprite attribute (2/2 votes)
rng_a                    = $0037  ; = UM6578 $0037 (4/4 votes)
rng_b                    = $0038  ; = UM6578 $0038 (4/4 votes)
frame_tick               = $0039  ; = UM6578 $0039 (16/16 votes)
shot_tile_check          = $003A  ; = UM6578 $003A: nonzero enables CalcShotTileAddress's background lookup; only ever cleared (InitStageScript), so never taken (2/2 votes)
module                   = $0044  ; = UM6578 $0044: 0 title, 1/2 other screens (see docs/game/engine.md) (5/5 votes)
module_bank              = $0045  ; = UM6578 $0045 (1/1 votes)
draw_x                   = $0051  ; = UM6578 $0051: DrawMetasprite screen x (set by DrawPlayer/DrawPlayerShots/DrawObject/DrawEnemyShot), copied to spr_x (5/5 votes)
draw_y                   = $0053  ; = UM6578 $0053: DrawMetasprite screen y, copied to spr_y (5/5 votes)
spr_count                = $0055  ; = UM6578 $0055 (9/9 votes)
spr_x                    = $0056  ; = UM6578 $0056 (3/3 votes)
spr_y                    = $0058  ; = UM6578 $0058 (3/3 votes)
spr_piece_x              = $005A  ; = UM6578 $005A: DrawMetasprite: x of the current piece (spr_x + dx) (5/5 votes)
spr_piece_y              = $005C  ; = UM6578 $005C: DrawMetasprite: y of the current piece (spr_y + dy), written to OAM (5/5 votes)
oam_index                = $005E  ; = UM6578 $005E (10/10 votes)
oam_rotation             = $005F  ; = UM6578 $005F (2/2 votes)
scroll_x                 = $0060  ; = UM6578 $0060 (5/6 votes)
scroll_y                 = $0062  ; = UM6578 $0062 (10/12 votes)
map_width                = $0066  ; = UM6578 $0064: map header byte 0: screens per map row (ReadMapCell multiplies fill_y+1 by it) (1/1 votes)
map_height               = $0067  ; = UM6578 $0065: map header byte 1 (stored, never read) (1/1 votes)
mul_a                    = $0070  ; = UM6578 $0070: Multiply8x8 factor (shifted out, destroyed) (1/1 votes)
mul_b                    = $0074  ; = UM6578 $0074: Multiply8x8 factor (1/1 votes)
mul_result               = $0078  ; = UM6578 $0078: Multiply8x8 product mul_a*mul_b (2/2 votes)
script_ptr               = $0084  ; = UM6578 $0084 (13/13 votes)
script_enabled           = $0086  ; = UM6578 $0086 (5/5 votes)
script_frame_count       = $0087  ; = UM6578 $0087: ScriptTick frame counter, ANDed with script_tick_mask (3/3 votes)
repeat_depth             = $0088  ; = UM6578 $0088: script repeat stack depth (ops $2C/$2D), index into repeat_count/repeat_ptr_lo/repeat_ptr_hi (5/5 votes)
script_wait              = $0089  ; = UM6578 $0089 (3/3 votes)
free_obj_search          = $008A  ; = UM6578 $008A: FindFreeEnemySlot/FindFreeEnemySlotY: next slot to test (counts down; UpdateRandom resets it to $1F each frame, negative = none left) (5/5 votes)
free_eshot_search        = $008C  ; = UM6578 $008C: FindFreeShotSlot/ListFreeShotSlots: same for enemy-shot slots (4/4 votes)
pshot_start              = $008F  ; = UM6578 $008F: rotating first slot of the player-shot update loop (+2 per frame, mod 16) (3/3 votes)
obj_start                = $0091  ; = UM6578 $0091: rotating first slot for UpdateObjects (3/3 votes)
eshot_start              = $0092  ; = UM6578 $0092: rotating first slot of the enemy-shot update loop (+4 per frame, mod 32) (3/3 votes)
weapon                   = $0093  ; = UM6578 $0093: 0-4 (5/5 votes)
weapon_level             = $0094  ; = UM6578 $0094 (18/18 votes)
weapon1_volleys          = $0095  ; = UM6578 $0095: FireWeapon1 volley counter; bit 0 alternates the shot side/frame at weapon_level > 0 (3/3 votes)
homing_search_slot       = $0097  ; = UM6578 $0097: rotating start of the homing shots' target search (3/3 votes)
player_flags             = $0098  ; = UM6578 $0098: per player (18/19 votes)
player_state             = $009A  ; = UM6578 $009A: per player (5/6 votes)
pshot_active             = $00A0  ; = UM6578 $00A0: 16 player-shot slots, bit 7 active, bit 6 piercing, low nibble = sprite flags (20/20 votes)
obj_active               = $00B0  ; = UM6578 $00B0: 32 slots, bit 7 = active (30/30 votes)
obj_active_1d            = $00CD  ; = UM6578 $00CD: obj_active+$1D (slot 29): ObjType0D_Hit (boss 1) lsr deactivates this part (1/1 votes)
obj_active_1e            = $00CE  ; = UM6578 $00CE: obj_active+$1E (slot 30): ObjType0D_Hit lsr deactivates this part (1/1 votes)
tmpd0                    = $00D0  ; = UM6578 $00D0: shared scratch: gun offsets (ObjType0E/0F_GunPosition), loop counters (RandomOffsetPair, ListFreeShotSlots), SquareHalf/ComputeVelocity factor, PlayerShotType2/3 temps (48/48 votes)
tmpd1                    = $00D1  ; = UM6578 $00D1: scratch: saved y in SquareHalf, saved x in ComputeVelocity (5/5 votes)
repeat_count             = $00D2  ; = UM6578 $00D2: array [4], index x = nesting level (repeat_depth-1): remaining repeats (op $2C arg) (2/2 votes)
repeat_ptr_lo            = $00D6  ; = UM6578 $00D6: array [4], index x = nesting level: script_ptr after the $2C op (loop start), low byte (2/2 votes)
repeat_ptr_hi            = $00DA  ; = UM6578 $00DA: array [4], index x = nesting level: loop start, high byte (2/2 votes)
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
oam_buf                  = $0200  ; = UM6578 $0200: 256-byte OAM shadow (DMAed via OAMDMA); entry byte 0 = Y, index x = oam_index; also a RAM-clear page base (6/7 votes)
oam_buf_attr             = $0202  ; = UM6578 $0202: OAM entry byte 2 (2/2 votes)
oam_buf_x                = $0203  ; = UM6578 $0203: OAM entry byte 3 (1/1 votes)
palette_buf_spr1_c1      = $0310  ; = UM6578 $0355: sprite palette 1 colour 1 (LoadObjectPalette, SetupPaletteSlot2) (1/1 votes)
palette_buf_spr0_c1      = $0311  ; = UM6578 $0351: sprite palette 0 colour 1 (FindFreeSlots) (1/1 votes)
fill_x                   = $0400  ; 16-bit
fill_y                   = $0402  ; 16-bit
fill_rows_left           = $040A  ; = UM6578 $0408: FillStageScreen: rows left (32 down); also the column-build entry counter (unused column path) (1/1 votes)
scroll_y_cell            = $041A  ; = UM6578 $041B: scroll_y & $F8 after a vertical scroll step (4/4 votes)
built_row_y              = $041B  ; = UM6578 $041D: scroll_y_cell of the last row built; BuildNewRow runs when they differ (2/2 votes)
scroll_dist_y            = $0422  ; = UM6578 $0422: vertical scroll distance left (from the stage map header): low 15 bits = pixels, b7 of hi byte = direction (1 = up) (4/4 votes)
scroll_speed             = $0424
row_upload_queued        = $0425
row_buf_a                = $0430
row_buf_b                = $0440
row_buf_c                = $0450  ; bottom-left tiles of the metatile row
row_buf_d                = $0460  ; bottom-right tiles
attr_row_buf             = $0470  ; 8 attribute bytes for the row
pshot_type               = $0480  ; = UM6578 $0500: player shots (10/10 votes)
pshot_frame              = $0490  ; = UM6578 $0510 (16/16 votes)
pshot_x_frac             = $04A0  ; = UM6578 $0520: array, index x = player-shot slot: x sub-pixel (fraction of pshot_x) (2/2 votes)
pshot_x                  = $04B0  ; = UM6578 $0530 (16/16 votes)
pshot_dx_lo              = $04C0  ; = UM6578 $0540: array, index x = player-shot slot: x velocity fraction (pairs with pshot_dx) (3/3 votes)
pshot_dx                 = $04D0  ; = UM6578 $0550 (10/10 votes)
pshot_y_frac             = $04E0  ; = UM6578 $0560: array, index x = player-shot slot: y sub-pixel (fraction of pshot_y) (2/2 votes)
pshot_y                  = $04F0  ; = UM6578 $0570 (14/14 votes)
pshot_dy_lo              = $0500  ; = UM6578 $0580: array, index x = player-shot slot: y velocity fraction (pairs with pshot_dy) (3/3 votes)
pshot_dy                 = $0510  ; = UM6578 $0590 (10/10 votes)
pshot_timer              = $0520  ; = UM6578 $05A0: launch delay (weapon 1), target slot (homing), life counter (puffs) (9/9 votes)
pshot_angle              = $0530  ; = UM6578 $05B0: homing shot direction ($80 = full circle) (5/5 votes)
obj_type                 = $0550
obj_frame                = $0570  ; = UM6578 $05F0 (23/24 votes)
obj_x_frac               = $0590  ; = UM6578 $0610: array, index x = object slot: x sub-pixel (fraction of obj_x) (3/3 votes)
obj_x                    = $05B0  ; = UM6578 $0630 (48/49 votes)
boss_x                   = $05CF  ; = UM6578 $064F: obj_x+$1F: x of object slot $1F (the boss/large object SpawnSingleObject puts there); read by ObjType0D_FollowBody (2/2 votes)
obj_dx_lo                = $05D0  ; = UM6578 $0650 (11/11 votes)
obj_dx                   = $05F0  ; = UM6578 $0670 (22/22 votes)
obj_y_frac               = $0610  ; = UM6578 $0690: array, index x = object slot: y sub-pixel (fraction of obj_y) (3/3 votes)
obj_y                    = $0630  ; = UM6578 $06B0 (45/46 votes)
boss_y                   = $064F  ; = UM6578 $06CF: obj_y+$1F: y of object slot $1F (boss body); read by ObjType0D_FollowBody (2/2 votes)
obj_dy_lo                = $0650  ; = UM6578 $06D0 (15/15 votes)
obj_dy                   = $0670  ; = UM6578 $06F0 (20/20 votes)
obj_anim_timer           = $0690  ; = UM6578 $0710 (14/14 votes)
obj_hp                   = $06B0  ; = UM6578 $0730: 0 = not shootable, negative = indestructible (12/13 votes)
obj_points               = $06D0  ; = UM6578 $0750: score value nibbles for AwardPoints (6/6 votes)
obj_work                 = $06F0  ; = UM6578 $0770: array, index x = object slot: per-type work byte (counter, sweep direction, turn rate, target x, ...); slot 0 = name-entry letter (33/34 votes)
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
player_item_flag         = $6808  ; = UM6578 $0988: per player (x = player): init from InitPlayers table (0), cleared on a weapon-item pickup; never read (2/2 votes)
point_items              = $6809  ; = UM6578 $0989: per player (x = player): point items collected, capped at $0F, kept across a death (5/5 votes)
script_tick_mask         = $680B  ; = UM6578 $098B (1/1 votes)
kill_count               = $680C  ; = UM6578 $098C: 16-bit count of enemies exploded (ObjHit_Explode): every 16th spawns an item (low byte bits 4-6 pick Explosion_Case); on low-byte wrap, hi byte & ExplosionDrop[stage] = 0 -> DropItem (4/4 votes)
play_active              = $680E  ; = UM6578 $098E: nonzero while the player is in play: joypads are read, items drop; 0 after game over (3/3 votes)
item_onscreen            = $680F  ; = UM6578 $0990: cleared when a point item (type $25) falls off the bottom; never set or read elsewhere (1/1 votes)
lives                    = $6810  ; indexed by player
split_irq_enabled        = $6812
frame_ready              = $6816  ; main loop sets 1, NMI does the frame work and clears it
frame_counter            = $6817  ; = UM6578 $0999 (1/1 votes)
boss_defeated            = $6818  ; = UM6578 $099A: set when a boss dies; script opcode $2A waits for it (4/4 votes)
boss_active              = $6819  ; = UM6578 $099B: set by SpawnSingleObject, cleared when the boss (ObjType0D_Hit) dies; FlagBossHit only flashes while set (3/3 votes)
palette_effect           = $681A  ; = UM6578 $099C: boss-hit flash: 3 counts down to 0, RunPaletteEffect runs PaletteEffect(n-1) each frame (6/6 votes)
two_players              = $681B
cur_player               = $681C
game_cleared             = $6822  ; = UM6578 $09A4: set by script opcode $2F (game clear): run the ending module; cleared by the game-over text timer (1/1 votes)
saved_scroll_speed       = $6823  ; = UM6578 $09A5: scroll_speed set by script opcode $23, restored when unpausing (2/2 votes)
score_p1                 = $6826  ; 8 digits
score_p1_tens            = $6827  ; = UM6578 $1201: score_p1+1, indexed by digit position (x = obj_points low nibble, 0 = tens); AddScoreDigits adds with carry (3/3 votes)
score_p2                 = $682E
score_p2_tens            = $682F  ; = UM6578 $1209: score_p2+1, indexed by digit position (2-player AwardPoints path) (3/3 votes)
free_slot_list           = $6900  ; = UM6578 $0970: filled by ListFreeObjectSlots / ListFreeShotSlots, 1-based (6/6 votes)
free_slot_1              = $6901  ; = UM6578 $0971: free_slot_list+1: 1st free slot found by ListFreeObjectSlots / ListFreeShotSlots (5/5 votes)
free_slot_2              = $6902  ; = UM6578 $0972: free_slot_list+2: 2nd free slot (5/5 votes)
free_slot_3              = $6903  ; = UM6578 $0973: free_slot_list+3: 3rd free slot (5/5 votes)
free_slot_4              = $6904  ; = UM6578 $0974: free_slot_list+4: 4th free slot (3/3 votes)
free_slot_5              = $6905  ; = UM6578 $0975: free_slot_list+5: 5th free slot (3/3 votes)
free_slot_6              = $6906  ; = UM6578 $0976: free_slot_list+6: 6th free slot (2/2 votes)
free_slot_7              = $6907  ; = UM6578 $0977: free_slot_list+7: 7th free slot (2/2 votes)
videoctrl_shadow         = $6F00
chr_high_shadow          = $6F01
chr_bank_base            = $6F02
joy_held                 = $6F10  ; per player
joy_held_p2              = $6F11  ; = UM6578 $0048: joy_held+1 (pad 2); ReadJoypads ORs it into joy_held so both pads drive player 1 (2/2 votes)
joy_pressed              = $6F12  ; per player
joy_pressed_p2           = $6F13  ; = UM6578 $004A: joy_pressed+1 (pad 2); ORed into joy_pressed (2/2 votes)
joy_prev                 = $6F14  ; per player
joy_prev_p2              = $6F15  ; = UM6578 $004C: joy_prev+1 (pad 2); ORed into joy_prev (2/2 votes)
snd_note_timer           = $7701  ; = UM6578 $1801: [6] frames left in the current note/event (7/7 votes)
snd_channel_sound        = $7707  ; = UM6578 $1807: [6] sound number on the channel, 0 = idle; a new sound takes a channel only if >= this (8/8 votes)
snd_ch4_sound            = $770B  ; = UM6578 $180B: snd_channel_sound+4: channel 4 (SQ1 sfx); nonzero = channel 0's SQ1 writes are skipped (1/1 votes)
snd_length_unit          = $770D  ; = UM6578 $180D: [6] frames per length step ($0n / $Dn / $E6) (8/8 votes)
snd_channel_flags        = $7713  ; = UM6578 $1813: [6] b0 sfx (register) format, b1-2 envelope phase, b3 loop mark set, b5 in subroutine, b6 resting, b7 sweep on (ch3: DMC kit) (43/43 votes)
snd_ch3_flags            = $7716  ; = UM6578 $1816: snd_channel_flags+3: drum channel flags (b7 = DMC kit) (1/1 votes)
snd_ch4_flags            = $7717  ; = UM6578 $1817: snd_channel_flags+4: SQ1 sfx channel flags (b1-2 cleared when it ends) (2/2 votes)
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
eshot_y_frac             = $7C60  ; = UM6578 $0830: array, index x = enemy-shot slot: y sub-pixel (fraction of eshot_y) (4/4 votes)
eshot_y                  = $7C80  ; = UM6578 $0850 (8/8 votes)
eshot_dy_lo              = $7CA0  ; = UM6578 $0870 (6/6 votes)
eshot_dy                 = $7CC0  ; = UM6578 $0890 (7/7 votes)
eshot_x_frac             = $7CE0  ; = UM6578 $08B0: array, index x = enemy-shot slot: x sub-pixel (fraction of eshot_x) (4/4 votes)
eshot_x                  = $7D00  ; = UM6578 $08D0 (9/9 votes)
eshot_dx_lo              = $7D20  ; = UM6578 $08F0 (6/6 votes)
eshot_dx                 = $7D40  ; = UM6578 $0910 (7/7 votes)
eshot_timer              = $7D60  ; = UM6578 $0930: array, index x = enemy-shot slot: animation counter (type 0), game-over text timer (type 8, slot 0), angle (Unref_01_9425) (5/5 votes)
palette_src_spr1_c1      = $7E00  ; = UM6578 $0315: palette_src+$15: sprite palette 1 colour 1 (LoadObjectPalette) (1/1 votes)
palette_src_spr0_c2      = $7E02  ; = UM6578 $0312: palette_src+$12: PaletteEffect0 restores palette_buf_spr0_c2 from it (1/1 votes)
ranking_rows             = $7F00  ; = UM6578 $1330: rows in ranking_table including the new entry (7) (2/2 votes)
ranking_entry_size       = $7F01  ; = UM6578 $1331: bytes per ranking entry (10: 3 letters + 7 digits); also picks NameEntryLetterCase9 (swap 10 bytes) (4/4 votes)
ranking_score_offset     = $7F02  ; = UM6578 $1332: offset of the score digits in an entry (3) (4/4 votes)
ranking_digits           = $7F03  ; = UM6578 $1333: score digits compared (7): picks RankingCase6/RankingCaseB6 (4/4 votes)
name_entry_active        = $7F04
ranking_row_counter      = $7F05  ; = UM6578 $1335: outer row counter of the sort / scan; ranking_rows - this = row of the new entry (4/4 votes)
ranking_inner_counter    = $7F06  ; = UM6578 $1336: inner loop counter of the InsertRankingEntry bubble sort (2/2 votes)
rank_a_digit0            = $7F07  ; = UM6578 $1337: compare buffer A: score digit 0 (most significant) of entry ($10); $1337-$1340 also the 10-byte swap buffer (4/4 votes)
rank_a_digit1            = $7F08  ; = UM6578 $1338: compare buffer A: digit 1; swap buffer byte 1 (4/4 votes)
rank_a_digit2            = $7F09  ; = UM6578 $1339: compare buffer A: digit 2; swap buffer byte 2 (4/4 votes)
rank_a_digit3            = $7F0A  ; = UM6578 $133A: compare buffer A: digit 3; swap buffer byte 3 (5/5 votes)
rank_a_digit4            = $7F0B  ; = UM6578 $133B: compare buffer A: digit 4; swap buffer byte 4 (5/5 votes)
rank_a_digit5            = $7F0C  ; = UM6578 $133C: compare buffer A: digit 5; swap buffer byte 5 (5/5 votes)
rank_a_digit6            = $7F0D  ; = UM6578 $133D: compare buffer A: digit 6 (least significant); swap buffer byte 6 (5/5 votes)
rank_b_digit0            = $7F0E  ; = UM6578 $133E: compare buffer B: score digit 0 (most significant) of entry ($12); swap buffer byte 7 (4/4 votes)
rank_b_digit1            = $7F0F  ; = UM6578 $133F: compare buffer B: digit 1; swap buffer byte 8 (4/4 votes)
rank_b_digit2            = $7F10  ; = UM6578 $1340: compare buffer B: digit 2; swap buffer byte 9 (4/4 votes)
rank_b_digit3            = $7F11  ; = UM6578 $1341: compare buffer B: digit 3 (2/2 votes)
rank_b_digit4            = $7F12  ; = UM6578 $1342: compare buffer B: digit 4 (2/2 votes)
rank_b_digit5            = $7F13  ; = UM6578 $1343: compare buffer B: digit 5 (2/2 votes)
rank_b_digit6            = $7F14  ; = UM6578 $1344: compare buffer B: digit 6 (least significant) (2/2 votes)
ranking_initialized      = $7F15
.endif
