; generated from symbols.txt (RAM, registers)
.ifndef SYMBOLS_INC
SYMBOLS_INC = 1
stage_map_ptr            = $0000  ; = UM6578 $0000: map header ($8025+2s); ReadStageMapHeader/InitStageScroll step it past the 2+4 header bytes, then it is the screen layout (one screen number per map screen, row-major, map_width per row) read by ReadMapCell. Also the base of the zero-page clear loops, and GameScriptEnd's source pointer for the ExitToMenuStub copy (11/11 votes)
stage_screens_ptr        = $0002  ; = UM6578 $0002: screen data ($802D+2s): 256 metatile numbers per screen, ReadMapCell adds the screen number to the high byte. GameScriptEnd copies ExitToMenuStub to $0002 and jumps there (1/1 votes)
metatile_table_ptr       = $0004  ; = UM6578 $0004: metatile definitions ($8035+2s), 8 bytes per metatile (LookupMetatile) (1/1 votes)
stage_gfx_ptr            = $0006  ; = UM6578 $0006: $803D+2s: DMA list (LoadStageGfx) / table of DMA-list pointers (ScriptOpQueueGfx, script op $27) (2/2 votes)
stage_palette_ptr        = $0008  ; = UM6578 $0008: $8045+2s (ReadStageHeader): stage palette, copied to copy_src_ptr by LoadStagePalette
ppuctrl_shadow           = $000A
scroll_y_ppu             = $000B  ; scroll_y mod 240, written to PPUSCROLL
fade_delay               = $000C  ; = UM6578 fade_delay ($0380): frames per fade step; written (4 by ChangeStage, 2 by the module-loop setup at $E015) but never read: FadeIn/FadeOut are instant on VT03
brightness               = $000F  ; = UM6578 $0991: added to every palette byte on copy (fades) (1/1 votes)
tmp_ptr10                = $0010  ; = UM6578 $0010: scratch pointer: InitStageScript (StageScriptTable), HandleTitleChoice (jmp vector), ranking table walk at $1350+ (DrawRanking, InsertRankingEntry, name entry) (39/39 votes)
tmp_ptr12                = $0012  ; = UM6578 $0012: scratch pointer: ranking entry (DrawRankingName/Score, InsertRankingEntry), RunStageTimer jump vector (JumpVia12); bank 0 gun routines use $12/$13 as a spawn point x/y for SpawnShotAtPoint / SpawnFallingShotAtPoint (43/43 votes)
ranking_row_dest         = $0014  ; = UM6578 $0014: DrawRanking: per-row destination ($1410 + $80*row), copied to ptr16 for DrawLetter/DrawBigDigit (4/4 votes)
ptr16                    = $0016  ; = UM6578 $0016: general pointer (metasprite, DMA list, jump vector) (14/16 votes)
chr_reg_ptr              = $0018  ; RunCHRBankList: address of the CHR bank register being written (from CHRBankRegTable: $2016/$2017/$2012-$2015), stored through with (chr_reg_ptr),y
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
cur_bank                 = $0040  ; = UM6578 $0040: 8K bank paged at $8000 (SetPrgBank and the Select*Bank routines write it with VT_PRG0); NMI_Handler / CallSoundDriver save and restore it
name_entry_ptr           = $0042  ; = UM6578 $0042: ranking entry being written (set by BeginNameEntry: $6400 + 10*row), StoreNameLetter stores through it
module                   = $0044  ; = UM6578 $0044: 0 title, 1/2 other screens (see docs/game/engine.md) (5/5 votes)
module_bank              = $0045  ; = UM6578 $0045 (1/1 votes)
metasprite_id            = $0050  ; DrawMetaspriteFromTable: metasprite number, index into the $8000 pointer table of the paged bank (set by DrawModuleObject from ModuleObjSpriteTable)
draw_x                   = $0051  ; = UM6578 $0051: DrawMetasprite screen x (set by DrawPlayer/DrawPlayerShots/DrawObject/DrawEnemyShot), copied to spr_x (5/5 votes)
draw_x_hi                = $0052  ; draw_x+1: cleared by DrawModuleObject, never read (DrawMetasprite zeroes spr_x+1 itself)
draw_y                   = $0053  ; = UM6578 $0053: DrawMetasprite screen y, copied to spr_y (5/5 votes)
draw_y_hi                = $0054  ; draw_y+1: cleared by DrawModuleObject, never read
spr_count                = $0055  ; = UM6578 $0055 (9/9 votes)
spr_x                    = $0056  ; = UM6578 $0056 (3/3 votes)
spr_y                    = $0058  ; = UM6578 $0058 (3/3 votes)
spr_piece_x              = $005A  ; = UM6578 $005A: DrawMetasprite: x of the current piece (spr_x + dx) (5/5 votes)
spr_piece_y              = $005C  ; = UM6578 $005C: DrawMetasprite: y of the current piece (spr_y + dy), written to OAM (5/5 votes)
oam_index                = $005E  ; = UM6578 $005E (10/10 votes)
oam_rotation             = $005F  ; = UM6578 $005F (2/2 votes)
scroll_x                 = $0060  ; = UM6578 $0060 (5/6 votes)
scroll_y                 = $0062  ; = UM6578 $0062 (10/12 votes)
module_saved_scroll_x    = $0064  ; RunModule: scroll_x saved before the module runs, restored after it
module_saved_scroll_y    = $0065  ; RunModule: scroll_y saved before the module runs, restored after it
map_width                = $0066  ; = UM6578 $0064: map header byte 0: screens per map row (ReadMapCell multiplies fill_y+1 by it) (1/1 votes)
map_height               = $0067  ; = UM6578 $0065: map header byte 1 (stored, never read) (1/1 votes)
aux_scroll_x             = $0068  ; zeroed (with PPUSCROLL, scroll_y_ppu and $6A) by the module-loop setup at $E015; RunModule saves/restores it in module_saved_aux_x; never otherwise used
aux_scroll_y             = $006A  ; zeroed with aux_scroll_x at $E015; RunModule saves/restores it in module_saved_aux_y; never otherwise used
module_saved_aux_x       = $006C  ; RunModule: aux_scroll_x saved before the module runs, restored after it
module_saved_aux_y       = $006D  ; RunModule: aux_scroll_y saved before the module runs, restored after it
mul_a                    = $0070  ; = UM6578 $0070: Multiply8x8 factor (shifted out, destroyed) (1/1 votes)
mul_a_byte1              = $0071  ; Divide32By16: byte 1 of the 32-bit dividend/quotient mul_a..$73 (CalcFillRowPosition / CalcScrollYInScreen put the high byte of fill_y / scroll_y here; CalcMapRowPtr clears it)
mul_a_byte2              = $0072  ; Divide32By16: byte 2 of the 32-bit dividend/quotient (only rotated)
mul_a_byte3              = $0073  ; Divide32By16: byte 3 (most significant) of the 32-bit dividend/quotient (only rotated)
mul_b                    = $0074  ; = UM6578 $0074: Multiply8x8 factor (1/1 votes)
mul_b_hi                 = $0075  ; Divide32By16: high byte of the 16-bit divisor mul_b (callers set 0; CalcMapRowPtr also clears it)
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
player_speed             = $0096  ; = UM6578 $0096: index passed in y to the PlayerSteer routines (PlayerState0); InitStageScript sets 2
homing_search_slot       = $0097  ; = UM6578 $0097: rotating start of the homing shots' target search (3/3 votes)
player_flags             = $0098  ; = UM6578 $0098: per player (18/19 votes)
player_state             = $009A  ; = UM6578 $009A: per player (5/6 votes)
pshot_active             = $00A0  ; = UM6578 $00A0: 16 player-shot slots, bit 7 active, bit 6 piercing, low nibble = sprite flags (20/20 votes)
obj_active               = $00B0  ; = UM6578 $00B0: 32 slots, bit 7 = active (30/30 votes)
obj_active_01            = $00B1  ; obj_active+1 (slot 1): title menu item object; ModuleB0 sets $80, HandleTitleChoice lsr deactivates; also the base of SetTitleItemActive's $00B1,y (y = menu item 0-3 -> slots 1-4)
obj_active_02            = $00B2  ; obj_active+2 (slot 2): title menu item object (ModuleB0 / HandleTitleChoice)
obj_active_03            = $00B3  ; obj_active+3 (slot 3): title menu item object (ModuleB0 / HandleTitleChoice)
obj_active_04            = $00B4  ; obj_active+4 (slot 4): title menu item object (ModuleB0 / HandleTitleChoice)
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
upload_saved_sp          = $00EF  ; UploadScoreP1/P2, UploadLivesP1/P2: stack pointer saved while the stack pointer is aimed at the page-1 tile buffer for the pla copy
row_dma_buf              = $0100  ; 64 bytes, DMAed to the nametable
row_dma_buf_01           = $0101  ; row_dma_buf+$01: top tile row, tile column 1 (BuildRowDMABuffer copies row_buf_b)
row_dma_buf_02           = $0102  ; row_dma_buf+$02: top tile row, tile column 2 (BuildRowDMABuffer copies row_buf_a+$1)
row_dma_buf_03           = $0103  ; row_dma_buf+$03: top tile row, tile column 3 (BuildRowDMABuffer copies row_buf_b+$1)
row_dma_buf_04           = $0104  ; row_dma_buf+$04: top tile row, tile column 4 (BuildRowDMABuffer copies row_buf_a+$2)
row_dma_buf_05           = $0105  ; row_dma_buf+$05: top tile row, tile column 5 (BuildRowDMABuffer copies row_buf_b+$2)
row_dma_buf_06           = $0106  ; row_dma_buf+$06: top tile row, tile column 6 (BuildRowDMABuffer copies row_buf_a+$3)
row_dma_buf_07           = $0107  ; row_dma_buf+$07: top tile row, tile column 7 (BuildRowDMABuffer copies row_buf_b+$3)
row_dma_buf_08           = $0108  ; row_dma_buf+$08: top tile row, tile column 8 (BuildRowDMABuffer copies row_buf_a+$4)
row_dma_buf_09           = $0109  ; row_dma_buf+$09: top tile row, tile column 9 (BuildRowDMABuffer copies row_buf_b+$4)
row_dma_buf_0a           = $010A  ; row_dma_buf+$0A: top tile row, tile column 10 (BuildRowDMABuffer copies row_buf_a+$5)
row_dma_buf_0b           = $010B  ; row_dma_buf+$0B: top tile row, tile column 11 (BuildRowDMABuffer copies row_buf_b+$5)
row_dma_buf_0c           = $010C  ; row_dma_buf+$0C: top tile row, tile column 12 (BuildRowDMABuffer copies row_buf_a+$6)
row_dma_buf_0d           = $010D  ; row_dma_buf+$0D: top tile row, tile column 13 (BuildRowDMABuffer copies row_buf_b+$6)
row_dma_buf_0e           = $010E  ; row_dma_buf+$0E: top tile row, tile column 14 (BuildRowDMABuffer copies row_buf_a+$7)
row_dma_buf_0f           = $010F  ; row_dma_buf+$0F: top tile row, tile column 15 (BuildRowDMABuffer copies row_buf_b+$7)
row_dma_buf_10           = $0110  ; row_dma_buf+$10: top tile row, tile column 16 (BuildRowDMABuffer copies row_buf_a+$8)
row_dma_buf_11           = $0111  ; row_dma_buf+$11: top tile row, tile column 17 (BuildRowDMABuffer copies row_buf_b+$8)
row_dma_buf_12           = $0112  ; row_dma_buf+$12: top tile row, tile column 18 (BuildRowDMABuffer copies row_buf_a+$9)
row_dma_buf_13           = $0113  ; row_dma_buf+$13: top tile row, tile column 19 (BuildRowDMABuffer copies row_buf_b+$9)
row_dma_buf_14           = $0114  ; row_dma_buf+$14: top tile row, tile column 20 (BuildRowDMABuffer copies row_buf_a+$A)
row_dma_buf_15           = $0115  ; row_dma_buf+$15: top tile row, tile column 21 (BuildRowDMABuffer copies row_buf_b+$A)
row_dma_buf_16           = $0116  ; row_dma_buf+$16: top tile row, tile column 22 (BuildRowDMABuffer copies row_buf_a+$B)
row_dma_buf_17           = $0117  ; row_dma_buf+$17: top tile row, tile column 23 (BuildRowDMABuffer copies row_buf_b+$B)
row_dma_buf_18           = $0118  ; row_dma_buf+$18: top tile row, tile column 24 (BuildRowDMABuffer copies row_buf_a+$C)
row_dma_buf_19           = $0119  ; row_dma_buf+$19: top tile row, tile column 25 (BuildRowDMABuffer copies row_buf_b+$C)
row_dma_buf_1a           = $011A  ; row_dma_buf+$1A: top tile row, tile column 26 (BuildRowDMABuffer copies row_buf_a+$D)
row_dma_buf_1b           = $011B  ; row_dma_buf+$1B: top tile row, tile column 27 (BuildRowDMABuffer copies row_buf_b+$D)
row_dma_buf_1c           = $011C  ; row_dma_buf+$1C: top tile row, tile column 28 (BuildRowDMABuffer copies row_buf_a+$E)
row_dma_buf_1d           = $011D  ; row_dma_buf+$1D: top tile row, tile column 29 (BuildRowDMABuffer copies row_buf_b+$E)
row_dma_buf_1e           = $011E  ; row_dma_buf+$1E: top tile row, tile column 30 (BuildRowDMABuffer copies row_buf_a+$F)
row_dma_buf_1f           = $011F  ; row_dma_buf+$1F: top tile row, tile column 31 (BuildRowDMABuffer copies row_buf_b+$F)
row_dma_buf_20           = $0120  ; row_dma_buf+$20: bottom tile row, tile column 0 (BuildRowDMABuffer copies row_buf_c)
row_dma_buf_21           = $0121  ; row_dma_buf+$21: bottom tile row, tile column 1 (BuildRowDMABuffer copies row_buf_d)
row_dma_buf_22           = $0122  ; row_dma_buf+$22: bottom tile row, tile column 2 (BuildRowDMABuffer copies row_buf_c+$1)
row_dma_buf_23           = $0123  ; row_dma_buf+$23: bottom tile row, tile column 3 (BuildRowDMABuffer copies row_buf_d+$1)
row_dma_buf_24           = $0124  ; row_dma_buf+$24: bottom tile row, tile column 4 (BuildRowDMABuffer copies row_buf_c+$2)
row_dma_buf_25           = $0125  ; row_dma_buf+$25: bottom tile row, tile column 5 (BuildRowDMABuffer copies row_buf_d+$2)
row_dma_buf_26           = $0126  ; row_dma_buf+$26: bottom tile row, tile column 6 (BuildRowDMABuffer copies row_buf_c+$3)
row_dma_buf_27           = $0127  ; row_dma_buf+$27: bottom tile row, tile column 7 (BuildRowDMABuffer copies row_buf_d+$3)
row_dma_buf_28           = $0128  ; row_dma_buf+$28: bottom tile row, tile column 8 (BuildRowDMABuffer copies row_buf_c+$4)
row_dma_buf_29           = $0129  ; row_dma_buf+$29: bottom tile row, tile column 9 (BuildRowDMABuffer copies row_buf_d+$4)
row_dma_buf_2a           = $012A  ; row_dma_buf+$2A: bottom tile row, tile column 10 (BuildRowDMABuffer copies row_buf_c+$5)
row_dma_buf_2b           = $012B  ; row_dma_buf+$2B: bottom tile row, tile column 11 (BuildRowDMABuffer copies row_buf_d+$5)
row_dma_buf_2c           = $012C  ; row_dma_buf+$2C: bottom tile row, tile column 12 (BuildRowDMABuffer copies row_buf_c+$6)
row_dma_buf_2d           = $012D  ; row_dma_buf+$2D: bottom tile row, tile column 13 (BuildRowDMABuffer copies row_buf_d+$6)
row_dma_buf_2e           = $012E  ; row_dma_buf+$2E: bottom tile row, tile column 14 (BuildRowDMABuffer copies row_buf_c+$7)
row_dma_buf_2f           = $012F  ; row_dma_buf+$2F: bottom tile row, tile column 15 (BuildRowDMABuffer copies row_buf_d+$7)
row_dma_buf_30           = $0130  ; row_dma_buf+$30: bottom tile row, tile column 16 (BuildRowDMABuffer copies row_buf_c+$8)
row_dma_buf_31           = $0131  ; row_dma_buf+$31: bottom tile row, tile column 17 (BuildRowDMABuffer copies row_buf_d+$8)
row_dma_buf_32           = $0132  ; row_dma_buf+$32: bottom tile row, tile column 18 (BuildRowDMABuffer copies row_buf_c+$9)
row_dma_buf_33           = $0133  ; row_dma_buf+$33: bottom tile row, tile column 19 (BuildRowDMABuffer copies row_buf_d+$9)
row_dma_buf_34           = $0134  ; row_dma_buf+$34: bottom tile row, tile column 20 (BuildRowDMABuffer copies row_buf_c+$A)
row_dma_buf_35           = $0135  ; row_dma_buf+$35: bottom tile row, tile column 21 (BuildRowDMABuffer copies row_buf_d+$A)
row_dma_buf_36           = $0136  ; row_dma_buf+$36: bottom tile row, tile column 22 (BuildRowDMABuffer copies row_buf_c+$B)
row_dma_buf_37           = $0137  ; row_dma_buf+$37: bottom tile row, tile column 23 (BuildRowDMABuffer copies row_buf_d+$B)
row_dma_buf_38           = $0138  ; row_dma_buf+$38: bottom tile row, tile column 24 (BuildRowDMABuffer copies row_buf_c+$C)
row_dma_buf_39           = $0139  ; row_dma_buf+$39: bottom tile row, tile column 25 (BuildRowDMABuffer copies row_buf_d+$C)
row_dma_buf_3a           = $013A  ; row_dma_buf+$3A: bottom tile row, tile column 26 (BuildRowDMABuffer copies row_buf_c+$D)
row_dma_buf_3b           = $013B  ; row_dma_buf+$3B: bottom tile row, tile column 27 (BuildRowDMABuffer copies row_buf_d+$D)
row_dma_buf_3c           = $013C  ; row_dma_buf+$3C: bottom tile row, tile column 28 (BuildRowDMABuffer copies row_buf_c+$E)
row_dma_buf_3d           = $013D  ; row_dma_buf+$3D: bottom tile row, tile column 29 (BuildRowDMABuffer copies row_buf_d+$E)
row_dma_buf_3e           = $013E  ; row_dma_buf+$3E: bottom tile row, tile column 30 (BuildRowDMABuffer copies row_buf_c+$F)
row_dma_buf_3f           = $013F  ; row_dma_buf+$3F: bottom tile row, tile column 31 (BuildRowDMABuffer copies row_buf_d+$F)
status_buf_lives_p1      = $0140  ; 8 tiles, index y/x: P1 lives ($43 ship per life, $40 blank), StatusBarInitTiles at start (InitStatusBarBuffers); UploadLivesP1 -> PPU $2C25
status_buf_lives_p2      = $0148  ; 8 tiles, index y/x: P2 lives (BuildLivesP2, InitStatusBarBuffers2P); UploadLivesP2 -> PPU $2C37
status_buf_score_p1      = $0150  ; 8 tiles, index x: P1 score digits, most significant first (BuildScoreP1, DigitTiles[score_p1+7-x]); cleared by InitStatusBarBuffers; UploadScoreP1 -> PPU $2C42
status_buf_score_p2      = $0158  ; 8 tiles, index x: P2 score digits (BuildScoreP2); UploadScoreP2 -> PPU $2C54
boot_chr_high            = $01FD  ; left at the top of the stack page by the multicart loader; ResetMain copies it to chr_high_shadow
boot_chr_bank_base       = $01FE  ; multicart loader value; ResetMain copies it to chr_bank_base
boot_param_6f03          = $01FF  ; multicart loader value; ResetMain copies it to $6F03 (never read)
oam_buf                  = $0200  ; = UM6578 $0200: 256-byte OAM shadow (DMAed via OAMDMA); entry byte 0 = Y, index x = oam_index; also a RAM-clear page base (6/7 votes)
oam_buf_tile             = $0201  ; OAM entry byte 1: tile (PutSprite; ClearOAM, index x)
oam_buf_attr             = $0202  ; = UM6578 $0202: OAM entry byte 2 (2/2 votes)
oam_buf_x                = $0203  ; = UM6578 $0203: OAM entry byte 3 (1/1 votes)
palette_buf              = $0300  ; 128 entries (1st byte of each colour pair), index x; also a RAM-clear page base (ResetMain); ScriptOp25_Handler blacks out BG palette 0 at +$00/$20/$40/$60 (x = 0)
palette_buf_01           = $0301  ; BG palette 0 colour 1, planes 2/3 = 0 (ScriptOp25_Handler sets $0F)
palette_buf_02           = $0302  ; BG palette 0 colour 2, planes 2/3 = 0 (ScriptOp25_Handler sets $0F)
palette_buf_03           = $0303  ; BG palette 0 colour 3, planes 2/3 = 0 (ScriptOp25_Handler sets $0F)
palette_buf_spr0         = $0310  ; base of sprite palette 0 (LoadObjectPalette: x = 1-3 sprite palette 0, x = 5-7 sprite palette 1)
palette_buf_spr0_c1      = $0311  ; = UM6578 $0351: sprite palette 0 colour 1 (FindFreeSlots) (1/1 votes)
palette_buf_spr0_c2      = $0312  ; sprite palette 0 colour 2: flashed by PaletteEffect0-2 (restored from palette_src_spr0_c2), set by FindFreeSlots, compared by PaletteMatches (+x)
palette_buf_spr0_c3      = $0313  ; sprite palette 0 colour 3 (FindFreeSlots; PaletteMatches +x)
palette_buf_spr1_c1      = $0315  ; sprite palette 1 colour 1 (UsePalette1). (palette_buf_spr1_c1 is taken by $0310, which is really sprite colour 0 / LoadObjectPalette's base)
palette_buf_spr1_c2      = $0316  ; sprite palette 1 colour 2 (UsePalette1)
palette_buf_spr1_c3      = $0317  ; sprite palette 1 colour 3 (UsePalette1)
palette_buf_20           = $0320  ; BG palette 0 colour 0, planes 2/3 = 1 (4bpp; ScriptOp25_Handler sets $0F)
palette_buf_21           = $0321  ; BG palette 0 colour 1, planes 2/3 = 1 (4bpp; ScriptOp25_Handler sets $0F)
palette_buf_22           = $0322  ; BG palette 0 colour 2, planes 2/3 = 1 (4bpp; ScriptOp25_Handler sets $0F)
palette_buf_23           = $0323  ; BG palette 0 colour 3, planes 2/3 = 1 (4bpp; ScriptOp25_Handler sets $0F)
palette_buf_40           = $0340  ; BG palette 0 colour 0, planes 2/3 = 2 (4bpp; ScriptOp25_Handler sets $0F)
palette_buf_41           = $0341  ; BG palette 0 colour 1, planes 2/3 = 2 (4bpp; ScriptOp25_Handler sets $0F)
palette_buf_42           = $0342  ; BG palette 0 colour 2, planes 2/3 = 2 (4bpp; ScriptOp25_Handler sets $0F)
palette_buf_43           = $0343  ; BG palette 0 colour 3, planes 2/3 = 2 (4bpp; ScriptOp25_Handler sets $0F)
palette_buf_60           = $0360  ; BG palette 0 colour 0, planes 2/3 = 3 (4bpp; ScriptOp25_Handler sets $0F)
palette_buf_61           = $0361  ; BG palette 0 colour 1, planes 2/3 = 3 (4bpp; ScriptOp25_Handler sets $0F)
palette_buf_62           = $0362  ; BG palette 0 colour 2, planes 2/3 = 3 (4bpp; ScriptOp25_Handler sets $0F)
palette_buf_63           = $0363  ; BG palette 0 colour 3, planes 2/3 = 3 (4bpp; ScriptOp25_Handler sets $0F)
palette_buf_hi           = $0380  ; 128 entries: 2nd byte of each colour pair (palette_buf+$80; COLCOMP 12-bit half, 0 in practice), index x; ScriptOp25_Handler zeroes +$00/$20/$40/$60 (x = 0)
palette_buf_hi_01        = $0381  ; 2nd byte of BG palette 0 colour 1, planes 2/3 = 0 (ScriptOp25_Handler sets 0)
palette_buf_hi_02        = $0382  ; 2nd byte of BG palette 0 colour 2, planes 2/3 = 0 (ScriptOp25_Handler sets 0)
palette_buf_hi_03        = $0383  ; 2nd byte of BG palette 0 colour 3, planes 2/3 = 0 (ScriptOp25_Handler sets 0)
palette_buf_hi_spr0      = $0390  ; palette_buf_hi+$10: 2nd byte of sprite colour 0; base for LoadObjectPalette's $0390,x (x = 1-3, 5-7: sprite palettes 0 and 1)
palette_buf_hi_spr0_c1   = $0391  ; 2nd byte of sprite palette 0 colour 1 (PaletteEffect0-2, FindFreeSlots, PaletteMatches +x)
palette_buf_hi_spr0_c2   = $0392  ; 2nd byte of sprite palette 0 colour 2 (PaletteEffect0-2, FindFreeSlots, PaletteMatches +x)
palette_buf_hi_spr0_c3   = $0393  ; 2nd byte of sprite palette 0 colour 3 (FindFreeSlots, PaletteMatches +x)
palette_buf_hi_spr1_c1   = $0395  ; 2nd byte of sprite palette 1 colour 1 (UsePalette1)
palette_buf_hi_spr1_c2   = $0396  ; 2nd byte of sprite palette 1 colour 2 (UsePalette1)
palette_buf_hi_spr1_c3   = $0397  ; 2nd byte of sprite palette 1 colour 3 (UsePalette1)
palette_buf_hi_20        = $03A0  ; 2nd byte of BG palette 0 colour 0, planes 2/3 = 1 (ScriptOp25_Handler sets 0)
palette_buf_hi_21        = $03A1  ; 2nd byte of BG palette 0 colour 1, planes 2/3 = 1 (ScriptOp25_Handler sets 0)
palette_buf_hi_22        = $03A2  ; 2nd byte of BG palette 0 colour 2, planes 2/3 = 1 (ScriptOp25_Handler sets 0)
palette_buf_hi_23        = $03A3  ; 2nd byte of BG palette 0 colour 3, planes 2/3 = 1 (ScriptOp25_Handler sets 0)
palette_buf_hi_40        = $03C0  ; 2nd byte of BG palette 0 colour 0, planes 2/3 = 2 (ScriptOp25_Handler sets 0)
palette_buf_hi_41        = $03C1  ; 2nd byte of BG palette 0 colour 1, planes 2/3 = 2 (ScriptOp25_Handler sets 0)
palette_buf_hi_42        = $03C2  ; 2nd byte of BG palette 0 colour 2, planes 2/3 = 2 (ScriptOp25_Handler sets 0)
palette_buf_hi_43        = $03C3  ; 2nd byte of BG palette 0 colour 3, planes 2/3 = 2 (ScriptOp25_Handler sets 0)
palette_buf_hi_60        = $03E0  ; 2nd byte of BG palette 0 colour 0, planes 2/3 = 3 (ScriptOp25_Handler sets 0)
palette_buf_hi_61        = $03E1  ; 2nd byte of BG palette 0 colour 1, planes 2/3 = 3 (ScriptOp25_Handler sets 0)
palette_buf_hi_62        = $03E2  ; 2nd byte of BG palette 0 colour 2, planes 2/3 = 3 (ScriptOp25_Handler sets 0)
palette_buf_hi_63        = $03E3  ; 2nd byte of BG palette 0 colour 3, planes 2/3 = 3 (ScriptOp25_Handler sets 0)
palette_buf_hi_7f        = $03FF  ; last byte of the palette page: UploadPalette writes it to $3FFF by hand after the (one-byte-shifted) DMA
fill_x                   = $0400  ; 16-bit
fill_y                   = $0402  ; 16-bit
fill_row_in_screen       = $0406  ; CalcFillRowPosition: fill_y mod 240 (pixel row within the screen); CalcMapRowPtr uses & $F0, CalcRowVRAMAddr >> 4, CalcRowAttrAddr >> 5; b4 picks attr_keep_mask
fill_screen_index        = $0407  ; CalcFillRowPosition: fill_y / 240 (map screen row); CalcMapRowPtr multiplies it by map_width
metatile_id              = $0408  ; BuildMetatileRow: metatile number of the current map cell (x5 into the metatile table)
fill_rows_left           = $040A  ; = UM6578 $0408: FillStageScreen: rows left (32 down); also the column-build entry counter (unused column path) (1/1 votes)
scroll_y_cell            = $041A  ; = UM6578 $041B: scroll_y & $F8 after a vertical scroll step (4/4 votes)
built_row_y              = $041B  ; = UM6578 $041D: scroll_y_cell of the last row built; BuildNewRow runs when they differ (2/2 votes)
scroll_dist_x            = $0420  ; horizontal scroll distance (pairs with scroll_dist_y); only cleared by InitStageScroll
scroll_dist_y            = $0422  ; = UM6578 $0422: vertical scroll distance left (from the stage map header): low 15 bits = pixels, b7 of hi byte = direction (1 = up) (4/4 votes)
scroll_speed             = $0424
row_upload_queued        = $0425
row_vram_addr            = $0427  ; nametable address of the row DMA (CalcRowVRAMAddr from RowVRAMAddrTable), read by NMI_UploadRow
row_attr_vram_addr       = $0429  ; attribute-table address of the row: $23C0 + (fill_row_in_screen >> 5) * 8 (CalcRowAttrAddr); UpdateAttributeByte rewrites 8 bytes from here
metatile_attr_bits       = $042B  ; BuildMetatileRow: metatile byte 4 (attribute bits), masked to this metatile's quadrant and OR-ed into attr_row_buf
attr_keep_mask           = $042C  ; CalcFillRowPosition: $F0 (row in the top half of an attribute cell) or $0F (bottom half): attribute bits kept by UpdateAttributeByte; BuildMetatileRow tests it for $F0 to pick the quadrant
row_buf_a                = $0430
row_buf_a_01             = $0431  ; row_buf_a+$1: top-left tile of metatile 1 of the row (BuildRowDMABuffer)
row_buf_a_02             = $0432  ; row_buf_a+$2: top-left tile of metatile 2 of the row (BuildRowDMABuffer)
row_buf_a_03             = $0433  ; row_buf_a+$3: top-left tile of metatile 3 of the row (BuildRowDMABuffer)
row_buf_a_04             = $0434  ; row_buf_a+$4: top-left tile of metatile 4 of the row (BuildRowDMABuffer)
row_buf_a_05             = $0435  ; row_buf_a+$5: top-left tile of metatile 5 of the row (BuildRowDMABuffer)
row_buf_a_06             = $0436  ; row_buf_a+$6: top-left tile of metatile 6 of the row (BuildRowDMABuffer)
row_buf_a_07             = $0437  ; row_buf_a+$7: top-left tile of metatile 7 of the row (BuildRowDMABuffer)
row_buf_a_08             = $0438  ; row_buf_a+$8: top-left tile of metatile 8 of the row (BuildRowDMABuffer)
row_buf_a_09             = $0439  ; row_buf_a+$9: top-left tile of metatile 9 of the row (BuildRowDMABuffer)
row_buf_a_0a             = $043A  ; row_buf_a+$A: top-left tile of metatile 10 of the row (BuildRowDMABuffer)
row_buf_a_0b             = $043B  ; row_buf_a+$B: top-left tile of metatile 11 of the row (BuildRowDMABuffer)
row_buf_a_0c             = $043C  ; row_buf_a+$C: top-left tile of metatile 12 of the row (BuildRowDMABuffer)
row_buf_a_0d             = $043D  ; row_buf_a+$D: top-left tile of metatile 13 of the row (BuildRowDMABuffer)
row_buf_a_0e             = $043E  ; row_buf_a+$E: top-left tile of metatile 14 of the row (BuildRowDMABuffer)
row_buf_a_0f             = $043F  ; row_buf_a+$F: top-left tile of metatile 15 of the row (BuildRowDMABuffer)
row_buf_b                = $0440
row_buf_b_01             = $0441  ; row_buf_b+$1: top-right tile of metatile 1 of the row (BuildRowDMABuffer)
row_buf_b_02             = $0442  ; row_buf_b+$2: top-right tile of metatile 2 of the row (BuildRowDMABuffer)
row_buf_b_03             = $0443  ; row_buf_b+$3: top-right tile of metatile 3 of the row (BuildRowDMABuffer)
row_buf_b_04             = $0444  ; row_buf_b+$4: top-right tile of metatile 4 of the row (BuildRowDMABuffer)
row_buf_b_05             = $0445  ; row_buf_b+$5: top-right tile of metatile 5 of the row (BuildRowDMABuffer)
row_buf_b_06             = $0446  ; row_buf_b+$6: top-right tile of metatile 6 of the row (BuildRowDMABuffer)
row_buf_b_07             = $0447  ; row_buf_b+$7: top-right tile of metatile 7 of the row (BuildRowDMABuffer)
row_buf_b_08             = $0448  ; row_buf_b+$8: top-right tile of metatile 8 of the row (BuildRowDMABuffer)
row_buf_b_09             = $0449  ; row_buf_b+$9: top-right tile of metatile 9 of the row (BuildRowDMABuffer)
row_buf_b_0a             = $044A  ; row_buf_b+$A: top-right tile of metatile 10 of the row (BuildRowDMABuffer)
row_buf_b_0b             = $044B  ; row_buf_b+$B: top-right tile of metatile 11 of the row (BuildRowDMABuffer)
row_buf_b_0c             = $044C  ; row_buf_b+$C: top-right tile of metatile 12 of the row (BuildRowDMABuffer)
row_buf_b_0d             = $044D  ; row_buf_b+$D: top-right tile of metatile 13 of the row (BuildRowDMABuffer)
row_buf_b_0e             = $044E  ; row_buf_b+$E: top-right tile of metatile 14 of the row (BuildRowDMABuffer)
row_buf_b_0f             = $044F  ; row_buf_b+$F: top-right tile of metatile 15 of the row (BuildRowDMABuffer)
row_buf_c                = $0450  ; bottom-left tiles of the metatile row
row_buf_c_01             = $0451  ; row_buf_c+$1: bottom-left tile of metatile 1 of the row (BuildRowDMABuffer)
row_buf_c_02             = $0452  ; row_buf_c+$2: bottom-left tile of metatile 2 of the row (BuildRowDMABuffer)
row_buf_c_03             = $0453  ; row_buf_c+$3: bottom-left tile of metatile 3 of the row (BuildRowDMABuffer)
row_buf_c_04             = $0454  ; row_buf_c+$4: bottom-left tile of metatile 4 of the row (BuildRowDMABuffer)
row_buf_c_05             = $0455  ; row_buf_c+$5: bottom-left tile of metatile 5 of the row (BuildRowDMABuffer)
row_buf_c_06             = $0456  ; row_buf_c+$6: bottom-left tile of metatile 6 of the row (BuildRowDMABuffer)
row_buf_c_07             = $0457  ; row_buf_c+$7: bottom-left tile of metatile 7 of the row (BuildRowDMABuffer)
row_buf_c_08             = $0458  ; row_buf_c+$8: bottom-left tile of metatile 8 of the row (BuildRowDMABuffer)
row_buf_c_09             = $0459  ; row_buf_c+$9: bottom-left tile of metatile 9 of the row (BuildRowDMABuffer)
row_buf_c_0a             = $045A  ; row_buf_c+$A: bottom-left tile of metatile 10 of the row (BuildRowDMABuffer)
row_buf_c_0b             = $045B  ; row_buf_c+$B: bottom-left tile of metatile 11 of the row (BuildRowDMABuffer)
row_buf_c_0c             = $045C  ; row_buf_c+$C: bottom-left tile of metatile 12 of the row (BuildRowDMABuffer)
row_buf_c_0d             = $045D  ; row_buf_c+$D: bottom-left tile of metatile 13 of the row (BuildRowDMABuffer)
row_buf_c_0e             = $045E  ; row_buf_c+$E: bottom-left tile of metatile 14 of the row (BuildRowDMABuffer)
row_buf_c_0f             = $045F  ; row_buf_c+$F: bottom-left tile of metatile 15 of the row (BuildRowDMABuffer)
row_buf_d                = $0460  ; bottom-right tiles
row_buf_d_01             = $0461  ; row_buf_d+$1: bottom-right tile of metatile 1 of the row (BuildRowDMABuffer)
row_buf_d_02             = $0462  ; row_buf_d+$2: bottom-right tile of metatile 2 of the row (BuildRowDMABuffer)
row_buf_d_03             = $0463  ; row_buf_d+$3: bottom-right tile of metatile 3 of the row (BuildRowDMABuffer)
row_buf_d_04             = $0464  ; row_buf_d+$4: bottom-right tile of metatile 4 of the row (BuildRowDMABuffer)
row_buf_d_05             = $0465  ; row_buf_d+$5: bottom-right tile of metatile 5 of the row (BuildRowDMABuffer)
row_buf_d_06             = $0466  ; row_buf_d+$6: bottom-right tile of metatile 6 of the row (BuildRowDMABuffer)
row_buf_d_07             = $0467  ; row_buf_d+$7: bottom-right tile of metatile 7 of the row (BuildRowDMABuffer)
row_buf_d_08             = $0468  ; row_buf_d+$8: bottom-right tile of metatile 8 of the row (BuildRowDMABuffer)
row_buf_d_09             = $0469  ; row_buf_d+$9: bottom-right tile of metatile 9 of the row (BuildRowDMABuffer)
row_buf_d_0a             = $046A  ; row_buf_d+$A: bottom-right tile of metatile 10 of the row (BuildRowDMABuffer)
row_buf_d_0b             = $046B  ; row_buf_d+$B: bottom-right tile of metatile 11 of the row (BuildRowDMABuffer)
row_buf_d_0c             = $046C  ; row_buf_d+$C: bottom-right tile of metatile 12 of the row (BuildRowDMABuffer)
row_buf_d_0d             = $046D  ; row_buf_d+$D: bottom-right tile of metatile 13 of the row (BuildRowDMABuffer)
row_buf_d_0e             = $046E  ; row_buf_d+$E: bottom-right tile of metatile 14 of the row (BuildRowDMABuffer)
row_buf_d_0f             = $046F  ; row_buf_d+$F: bottom-right tile of metatile 15 of the row (BuildRowDMABuffer)
attr_row_buf             = $0470  ; 8 attribute bytes for the row
attr_row_buf_01          = $0471  ; attr_row_buf+1: attribute byte 1 of the row (UpdateAttributeByte)
attr_row_buf_02          = $0472  ; attr_row_buf+2: attribute byte 2 of the row (UpdateAttributeByte)
attr_row_buf_03          = $0473  ; attr_row_buf+3: attribute byte 3 of the row (UpdateAttributeByte)
attr_row_buf_04          = $0474  ; attr_row_buf+4: attribute byte 4 of the row (UpdateAttributeByte)
attr_row_buf_05          = $0475  ; attr_row_buf+5: attribute byte 5 of the row (UpdateAttributeByte)
attr_row_buf_06          = $0476  ; attr_row_buf+6: attribute byte 6 of the row (UpdateAttributeByte)
attr_row_buf_07          = $0477  ; attr_row_buf+7: attribute byte 7 of the row (UpdateAttributeByte)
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
vt_ram_page_06           = $0600  ; page base used only by ResetMain's RAM-clear loop; lies inside obj_dx
obj_y_frac               = $0610  ; = UM6578 $0690: array, index x = object slot: y sub-pixel (fraction of obj_y) (3/3 votes)
obj_y                    = $0630  ; = UM6578 $06B0 (45/46 votes)
boss_y                   = $064F  ; = UM6578 $06CF: obj_y+$1F: y of object slot $1F (boss body); read by ObjType0D_FollowBody (2/2 votes)
obj_dy_lo                = $0650  ; = UM6578 $06D0 (15/15 votes)
obj_dy                   = $0670  ; = UM6578 $06F0 (20/20 votes)
obj_anim_timer           = $0690  ; = UM6578 $0710 (14/14 votes)
obj_hp                   = $06B0  ; = UM6578 $0730: 0 = not shootable, negative = indestructible (12/13 votes)
obj_points               = $06D0  ; = UM6578 $0750: score value nibbles for AwardPoints (6/6 votes)
obj_work                 = $06F0  ; = UM6578 $0770: array, index x = object slot: per-type work byte (counter, sweep direction, turn rate, target x, ...); slot 0 = name-entry letter (33/34 votes)
vt_ram_page_07           = $0700  ; page base used only by ResetMain's RAM-clear loop; lies inside obj_work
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
ranking_screen_buf       = $6000  ; ranking-screen nametable image of PPU $2100-$2280 ($181 bytes, UploadRankingTable); DrawRanking writes row r at $6008+$40*r (name letters, 2 tile rows); also a RAM-clear page base (ResetMain)
rank_scr_r0_l0_top       = $6008  ; ranking_screen_buf+$008: row 0 name letter 0, upper tile (ModuleObjAnim0 re-uploads it to PPU $2108)
rank_scr_r0_l1_top       = $6009  ; ranking_screen_buf+$009: row 0 name letter 1, upper tile (ModuleObjAnim0 re-uploads it to PPU $2109)
rank_scr_r0_l2_top       = $600A  ; ranking_screen_buf+$00A: row 0 name letter 2, upper tile (ModuleObjAnim0 re-uploads it to PPU $210A)
rank_scr_r0_l0_bot       = $6028  ; ranking_screen_buf+$028: row 0 name letter 0, lower tile (ModuleObjAnim0 re-uploads it to PPU $2128)
rank_scr_r0_l1_bot       = $6029  ; ranking_screen_buf+$029: row 0 name letter 1, lower tile (ModuleObjAnim0 re-uploads it to PPU $2129)
rank_scr_r0_l2_bot       = $602A  ; ranking_screen_buf+$02A: row 0 name letter 2, lower tile (ModuleObjAnim0 re-uploads it to PPU $212A)
rank_scr_r1_l0_top       = $6048  ; ranking_screen_buf+$048: row 1 name letter 0, upper tile (ModuleObjAnim1 re-uploads it to PPU $2148)
rank_scr_r1_l1_top       = $6049  ; ranking_screen_buf+$049: row 1 name letter 1, upper tile (ModuleObjAnim1 re-uploads it to PPU $2149)
rank_scr_r1_l2_top       = $604A  ; ranking_screen_buf+$04A: row 1 name letter 2, upper tile (ModuleObjAnim1 re-uploads it to PPU $214A)
rank_scr_r1_l0_bot       = $6068  ; ranking_screen_buf+$068: row 1 name letter 0, lower tile (ModuleObjAnim1 re-uploads it to PPU $2168)
rank_scr_r1_l1_bot       = $6069  ; ranking_screen_buf+$069: row 1 name letter 1, lower tile (ModuleObjAnim1 re-uploads it to PPU $2169)
rank_scr_r1_l2_bot       = $606A  ; ranking_screen_buf+$06A: row 1 name letter 2, lower tile (ModuleObjAnim1 re-uploads it to PPU $216A)
rank_scr_r2_l0_top       = $6088  ; ranking_screen_buf+$088: row 2 name letter 0, upper tile (ModuleObjAnim2 re-uploads it to PPU $2188)
rank_scr_r2_l1_top       = $6089  ; ranking_screen_buf+$089: row 2 name letter 1, upper tile (ModuleObjAnim2 re-uploads it to PPU $2189)
rank_scr_r2_l2_top       = $608A  ; ranking_screen_buf+$08A: row 2 name letter 2, upper tile (ModuleObjAnim2 re-uploads it to PPU $218A)
rank_scr_r2_l0_bot       = $60A8  ; ranking_screen_buf+$0A8: row 2 name letter 0, lower tile (ModuleObjAnim2 re-uploads it to PPU $21A8)
rank_scr_r2_l1_bot       = $60A9  ; ranking_screen_buf+$0A9: row 2 name letter 1, lower tile (ModuleObjAnim2 re-uploads it to PPU $21A9)
rank_scr_r2_l2_bot       = $60AA  ; ranking_screen_buf+$0AA: row 2 name letter 2, lower tile (ModuleObjAnim2 re-uploads it to PPU $21AA)
rank_scr_r3_l0_top       = $60C8  ; ranking_screen_buf+$0C8: row 3 name letter 0, upper tile (ModuleObjAnim3 re-uploads it to PPU $21C8)
rank_scr_r3_l1_top       = $60C9  ; ranking_screen_buf+$0C9: row 3 name letter 1, upper tile (ModuleObjAnim3 re-uploads it to PPU $21C9)
rank_scr_r3_l2_top       = $60CA  ; ranking_screen_buf+$0CA: row 3 name letter 2, upper tile (ModuleObjAnim3 re-uploads it to PPU $21CA)
rank_scr_r3_l0_bot       = $60E8  ; ranking_screen_buf+$0E8: row 3 name letter 0, lower tile (ModuleObjAnim3 re-uploads it to PPU $21E8)
rank_scr_r3_l1_bot       = $60E9  ; ranking_screen_buf+$0E9: row 3 name letter 1, lower tile (ModuleObjAnim3 re-uploads it to PPU $21E9)
rank_scr_r3_l2_bot       = $60EA  ; ranking_screen_buf+$0EA: row 3 name letter 2, lower tile (ModuleObjAnim3 re-uploads it to PPU $21EA)
rank_scr_row4            = $6100  ; ranking_screen_buf+$100: start of ranking row 4; used by name only as a RAM-clear page base (ResetMain)
rank_scr_r4_l0_top       = $6108  ; ranking_screen_buf+$108: row 4 name letter 0, upper tile (ModuleObjAnim4 re-uploads it to PPU $2208)
rank_scr_r4_l1_top       = $6109  ; ranking_screen_buf+$109: row 4 name letter 1, upper tile (ModuleObjAnim4 re-uploads it to PPU $2209)
rank_scr_r4_l2_top       = $610A  ; ranking_screen_buf+$10A: row 4 name letter 2, upper tile (ModuleObjAnim4 re-uploads it to PPU $220A)
rank_scr_r4_l0_bot       = $6128  ; ranking_screen_buf+$128: row 4 name letter 0, lower tile (ModuleObjAnim4 re-uploads it to PPU $2228)
rank_scr_r4_l1_bot       = $6129  ; ranking_screen_buf+$129: row 4 name letter 1, lower tile (ModuleObjAnim4 re-uploads it to PPU $2229)
rank_scr_r4_l2_bot       = $612A  ; ranking_screen_buf+$12A: row 4 name letter 2, lower tile (ModuleObjAnim4 re-uploads it to PPU $222A)
rank_scr_r5_l0_top       = $6148  ; ranking_screen_buf+$148: row 5 name letter 0, upper tile (ModuleObjAnim5 re-uploads it to PPU $2248)
rank_scr_r5_l1_top       = $6149  ; ranking_screen_buf+$149: row 5 name letter 1, upper tile (ModuleObjAnim5 re-uploads it to PPU $2249)
rank_scr_r5_l2_top       = $614A  ; ranking_screen_buf+$14A: row 5 name letter 2, upper tile (ModuleObjAnim5 re-uploads it to PPU $224A)
rank_scr_r5_l0_bot       = $6168  ; ranking_screen_buf+$168: row 5 name letter 0, lower tile (ModuleObjAnim5 re-uploads it to PPU $2268)
rank_scr_r5_l1_bot       = $6169  ; ranking_screen_buf+$169: row 5 name letter 1, lower tile (ModuleObjAnim5 re-uploads it to PPU $2269)
rank_scr_r5_l2_bot       = $616A  ; ranking_screen_buf+$16A: row 5 name letter 2, lower tile (ModuleObjAnim5 re-uploads it to PPU $226A)
ram_page_62              = $6200  ; page base used only by the RAM-clear loop in ResetMain
ram_page_63              = $6300  ; page base used only by the RAM-clear loop in ResetMain
ranking_table            = $6400  ; 7 entries of 10 bytes (3 letters, 7 digits)
ram_page_65              = $6500  ; page base used only by the RAM-clear loop in ResetMain
ram_page_66              = $6600  ; page base used only by the RAM-clear loop in ResetMain
ram_page_67              = $6700  ; page base used only by the RAM-clear loop in ResetMain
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
lives_p2                 = $6811  ; lives+1: player 2's lives (InitLives2P, BuildLivesP2)
split_irq_enabled        = $6812
spawn_arg_flag           = $6814  ; ScriptOpSpawnArg: cleared when an arg>=$80 object (player marker) is dropped in a 1-player game; never read
frame_ready              = $6816  ; main loop sets 1, NMI does the frame work and clears it
frame_counter            = $6817  ; = UM6578 $0999 (1/1 votes)
boss_defeated            = $6818  ; = UM6578 $099A: set when a boss dies; script opcode $2A waits for it (4/4 votes)
boss_active              = $6819  ; = UM6578 $099B: set by SpawnSingleObject, cleared when the boss (ObjType0D_Hit) dies; FlagBossHit only flashes while set (3/3 votes)
palette_effect           = $681A  ; = UM6578 $099C: boss-hit flash: 3 counts down to 0, RunPaletteEffect runs PaletteEffect(n-1) each frame (6/6 votes)
two_players              = $681B
cur_player               = $681C
module_done              = $6820  ; = UM6578 $09A2: set by ModuleD0/D1 to leave the module (title/ranking) loop (ModuleB2), cleared by ModuleB0/B1 and on exit
module_input_timer       = $6821  ; = UM6578 $09A3: module loop frame counter (init $80 at $E02D); joypads not read on the frame it reaches 0
game_cleared             = $6822  ; = UM6578 $09A4: set by script opcode $2F (game clear): run the ending module; cleared by the game-over text timer (1/1 votes)
saved_scroll_speed       = $6823  ; = UM6578 $09A5: scroll_speed set by script opcode $23, restored when unpausing (2/2 votes)
game_ended               = $6825  ; 1 = the game is over (EnemyShotType8_Update game-over timer, ScriptOp2F_Handler game clear): GameMain goes on to the ending/ranking; 0 (ScriptOpNextStage) = start the next stage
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
ram_page_6A              = $6A00  ; page base used only by the RAM-clear loop in ResetMain
ram_page_6B              = $6B00  ; page base used only by the RAM-clear loop in ResetMain
ram_page_6C              = $6C00  ; page base used only by the RAM-clear loop in ResetMain
ram_page_6D              = $6D00  ; page base used only by the RAM-clear loop in ResetMain
ram_page_6E              = $6E00  ; page base used only by the RAM-clear loop in ResetMain
videoctrl_shadow         = $6F00
chr_high_shadow          = $6F01
chr_bank_base            = $6F02
multicart_param_01ff     = $6F03  ; copied from $01FF at reset (left by the multicart menu, like chr_high_shadow/chr_bank_base from $01FD/$01FE); never read
chr_bank_add             = $6F04  ; RunCHRBankList: chr_bank_base shifted left once (twice for the 1K registers in 2bpp-sprite mode), added to each bank value of the list
joy_held                 = $6F10  ; per player
joy_held_p2              = $6F11  ; = UM6578 $0048: joy_held+1 (pad 2); ReadJoypads ORs it into joy_held so both pads drive player 1 (2/2 votes)
joy_pressed              = $6F12  ; per player
joy_pressed_p2           = $6F13  ; = UM6578 $004A: joy_pressed+1 (pad 2); ORed into joy_pressed (2/2 votes)
joy_prev                 = $6F14  ; per player
joy_prev_p2              = $6F15  ; = UM6578 $004C: joy_prev+1 (pad 2); ORed into joy_prev (2/2 votes)
ram_page_70              = $7000  ; page base used only by the RAM-clear loop in ResetMain
ram_page_71              = $7100  ; page base used only by the RAM-clear loop in ResetMain
ram_page_72              = $7200  ; page base used only by the RAM-clear loop in ResetMain
ram_page_73              = $7300  ; page base used only by the RAM-clear loop in ResetMain
ram_page_74              = $7400  ; page base used only by the RAM-clear loop in ResetMain
ram_page_75              = $7500  ; page base used only by the RAM-clear loop in ResetMain
ram_page_76              = $7600  ; page base used only by the RAM-clear loop in ResetMain
snd_pause_request        = $7700  ; = UM6578 $1800: compared with snd_pause_flag by the undisassembled copy of Unref_02_8141 ($815A area, .byte); also the base of ResetMain's $7700 page clear
snd_note_timer           = $7701  ; = UM6578 $1801: [6] frames left in the current note/event (7/7 votes)
snd_channel_sound        = $7707  ; = UM6578 $1807: [6] sound number on the channel, 0 = idle; a new sound takes a channel only if >= this (8/8 votes)
snd_ch1_sound            = $7708  ; = UM6578 $1808: snd_channel_sound+1: channel 1 (music SQ2); cleared by sound $FE
snd_ch2_sound            = $7709  ; = UM6578 $1809: snd_channel_sound+2: channel 2 (music TRI); cleared by sound $FE
snd_ch3_sound            = $770A  ; = UM6578 $180A: snd_channel_sound+3: channel 3 (drums); cleared by sound $FE
snd_ch4_sound            = $770B  ; = UM6578 $180B: snd_channel_sound+4: channel 4 (SQ1 sfx); nonzero = channel 0's SQ1 writes are skipped (1/1 votes)
snd_ch5_sound            = $770C  ; = UM6578 $180C: snd_channel_sound+5: channel 5 (noise sfx); cleared by sound $FE
snd_length_unit          = $770D  ; = UM6578 $180D: [6] frames per length step ($0n / $Dn / $E6) (8/8 votes)
snd_channel_flags        = $7713  ; = UM6578 $1813: [6] b0 sfx (register) format, b1-2 envelope phase, b3 loop mark set, b5 in subroutine, b6 resting, b7 sweep on (ch3: DMC kit) (43/43 votes)
snd_ch3_flags            = $7716  ; = UM6578 $1816: snd_channel_flags+3: drum channel flags (b7 = DMC kit) (1/1 votes)
snd_ch4_flags            = $7717  ; = UM6578 $1817: snd_channel_flags+4: SQ1 sfx channel flags (b1-2 cleared when it ends) (2/2 votes)
snd_loop_counter         = $7719  ; = UM6578 $1819: [6] (4/4 votes)
snd_ptr_lo               = $7725  ; = UM6578 $1825: [6] channel data pointer (6/6 votes)
snd_ptr_hi               = $772B  ; = UM6578 $182B: [6] (6/6 votes)
snd_loop_ptr_lo          = $7731  ; = UM6578 $1831: [6] $FB loop start (set by CmdLoop's mark, reloaded into snd_ptr_lo at $8B14)
snd_loop_ptr_hi          = $7737  ; = UM6578 $1837: [6]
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
ram_page_78              = $7800  ; page base used only by the RAM-clear loop in ResetMain
ram_page_79              = $7900  ; page base used only by the RAM-clear loop in ResetMain
ram_page_7A              = $7A00  ; page base used only by the RAM-clear loop in ResetMain
ram_page_7B              = $7B00  ; page base used only by the RAM-clear loop in ResetMain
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
palette_src_spr0         = $7E00  ; base of the sprite palette source copy (LoadObjectPalette indexes it with x = 1-3, 5-7)
obj_pal_backup_c1        = $7E01  ; copy of sprite colour $0311 kept by LoadObjectPalette ($7E00,x, x = 1-3); PaletteEffect0 restores palette_buf_spr0_c1 from it after the boss-hit flash
palette_src_spr0_c2      = $7E02  ; = UM6578 $0312: palette_src+$12: PaletteEffect0 restores palette_buf_spr0_c2 from it (1/1 votes)
obj_pal_backup_hi        = $7E10  ; array, index x = colour 1-3: LoadObjectPalette's copy of the second-half palette bytes $0391-$0393 ($0390,x)
obj_pal_backup_hi_c1     = $7E11  ; obj_pal_backup_hi+1: PaletteEffect0 restores $0391 from it
obj_pal_backup_hi_c2     = $7E12  ; obj_pal_backup_hi+2: PaletteEffect0 restores $0392 from it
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
