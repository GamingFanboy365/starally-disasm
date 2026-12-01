; generated from symbols.txt (RAM, registers)
.ifndef SYMBOLS_INC
SYMBOLS_INC = 1
stage_map_ptr            = $0000  ; map header ($8025+2s); ReadStageMapHeader/InitStageScroll step it past the 2+4 header bytes, then it is the screen layout (one screen number per map screen, row-major, map_width per row) read by ReadMapCell. Also the base of the zero-page clear loops, and GameScriptEnd's source pointer for the ExitToMenuStub copy
stage_screens_ptr        = $0002  ; screen data ($802D+2s): 256 metatile numbers per screen, ReadMapCell adds the screen number to the high byte. GameScriptEnd copies ExitToMenuStub to $0002 and jumps there
metatile_table_ptr       = $0004  ; metatile definitions ($8035+2s), 8 bytes per metatile (LookupMetatile)
stage_gfx_ptr            = $0006  ; $803D+2s: DMA list (LoadStageGfx) / table of DMA-list pointers (ScriptOpQueueGfx, script op $27)
stage_palette_ptr        = $0008  ; $8045+2s: 64-byte stage palette (LoadStagePalette pushes it for CopyPaletteFromStack)
tmp_ptr10                = $0010  ; scratch pointer: InitStageScript (StageScriptTable), HandleTitleChoice (jmp vector), ranking table walk at $1350+ (DrawRanking, InsertRankingEntry, name entry)
tmp_ptr12                = $0012  ; scratch pointer: ranking entry (DrawRankingName/Score, InsertRankingEntry), RunStageTimer jump vector (JumpVia12); bank 0 gun routines use $12/$13 as a spawn point x/y for SpawnShotAtPoint / SpawnFallingShotAtPoint
ranking_row_dest         = $0014  ; DrawRanking: per-row destination ($1410 + $80*row), copied to ptr16 for DrawLetter/DrawBigDigit
ptr16                    = $0016  ; general pointer (metasprite, DMA list, jump vector)
copy_src_ptr             = $001A  ; CopyBytesAddBrightness source (IncPtr1A); also built by LookupMetatile (metatile entry), ReadMapCell (screen data), CalcColumnVRAMAddr (VRAM address, unused) and Unref_FAD6
copy_dest_ptr            = $001C  ; CopyBytesAddBrightness destination (IncPtr1C): palette_src for CopyPaletteFromStack, $0410 for LookupMetatile
copy_count               = $001E  ; CopyBytesAddBrightness: byte count - 1 (16-bit, counts down to -1)
tmp_ptr25                = $0025  ; shared scratch: frame-list pointer for DrawObjectSprite, jmp vector (JumpVia25), PutSprite y/x ($25/$26), SquareHalf result, vector/velocity results (VectorToPlayer, ComputeVelocity, RandomOffsetPair), CountObjectsByGroup counters ($25,x)
tmp_ptr27                = $0027  ; shared scratch: PaletteEffect jmp vector, second word of vector/velocity results (dy), Weapon2ShotOffset
tmp29                    = $0029  ; shared 16-bit scratch: DistSqToObjectAtAngle/DistSqToPlayerAtAngle result, HalveVector x part, ComputeVelocity table x, Weapon2ShotOffset
tmp_ptr2b                = $002B  ; shared scratch: saved distance in HomingTurnDirection/ChooseTurnTowardsPlayer, HalveVector y part, ComputeVelocity table y, jmp vector in SpawnObjectFromBlock, counter in CountFreeObjectRun
spawn_block_ptr          = $002D  ; shared scratch: spawn/graphics parameter-block pointer (ScriptOpNN_Spawn, CopyObjectTemplate, LoadObjectPalette, PaletteMatches, ChooseSpritePalette); homing shot x/y in HomingTurnDirection/DistSqToObjectAtAngle
tmp2f                    = $002F  ; scratch: homing angle (HomingTurnDirection, ChooseTurnTowardsPlayer, PlayerShotType3_Update); sprite palette attribute chosen by ChooseSpritePalette/UsePalette1/AllocateObjects (0 or 4, ORed with tmp34)
stage                    = $0030  ; 0-3
game_loop_exit           = $0031  ; nonzero ends GameLoop: set by ScriptOp2F_GameClear ($09A4=1) and EnemyShotType8_Update (game-over timer, $09A4=0); cleared by StartGame/GameLoop
paused                   = $0032
stage_data_bank          = $0033  ; 8K bank of the stage data ($8021+stage), paged by SelectStageBank (same value as stage_bank); SubtractObjectDY also uses it as a temp (clobbers it)
tmp34                    = $0034  ; scratch: saved x (HomingTurnDirection, TurnObjectTowardsPlayer), sprite palette slot found by FindFreeSlots/SetupPaletteSlot2 (0-3), ChooseTurnTowardsPlayer difference
spr_tile_base            = $0035  ; added to every metasprite tile
spr_attr_add             = $0036  ; added to every metasprite attribute
rng_a                    = $0037
rng_b                    = $0038
frame_tick               = $0039
shot_tile_check          = $003A  ; nonzero enables CalcShotTileAddress's background lookup; only ever cleared (InitStageScript), so never taken
obj_gfx_slot0            = $003D  ; graphics block id loaded in sprite gfx/palette slot 0 (QueueObjectGfx, ChooseSpritePalette); StartObjectGfxDMA source = id*4 | $C0
obj_gfx_slot1            = $003E  ; graphics block id loaded in sprite gfx/palette slot 1 (palette attr 4; FindSlotWithAttr4 path)
cur_bank                 = $0040
dma_bank                 = $0041  ; 8K bank of the current DMA source (first byte of a DMA list entry); UM_DMAPAGE = dma_bank/4 + prg_base/8, srchi += (bank&3)*$20
name_entry_ptr           = $0042  ; ranking entry being written ($1350 + 10*rank, DrawRankingRow), NameEntryStoreLetter stores through it
module                   = $0044  ; 0 title, 1/2 other screens (see docs/game/engine.md)
module_bank              = $0045
dma_page_tmp             = $0046  ; prg_base/8, added to dma_bank/4 to form UM_DMAPAGE
joy_held                 = $0047  ; per player (x = player)
joy_held_p2              = $0048  ; joy_held+1 (pad 2); ReadJoypads ORs it into joy_held so both pads drive player 1
joy_pressed              = $0049  ; newly pressed this frame, per player
joy_pressed_p2           = $004A  ; joy_pressed+1 (pad 2); ORed into joy_pressed
joy_prev                 = $004B
joy_prev_p2              = $004C  ; joy_prev+1 (pad 2); ORed into joy_prev
draw_x                   = $0051  ; DrawMetasprite screen x (set by DrawPlayer/DrawPlayerShots/DrawObject/DrawEnemyShot), copied to spr_x
draw_y                   = $0053  ; DrawMetasprite screen y, copied to spr_y
spr_count                = $0055
spr_x                    = $0056
spr_y                    = $0058
spr_piece_x              = $005A  ; DrawMetasprite: x of the current piece (spr_x + dx)
spr_piece_y              = $005C  ; DrawMetasprite: y of the current piece (spr_y + dy), written to OAM
oam_index                = $005E
oam_rotation             = $005F
scroll_x                 = $0060
scroll_y                 = $0062
map_width                = $0064  ; map header byte 0: screens per map row (ReadMapCell multiplies fill_y+1 by it)
map_height               = $0065  ; map header byte 1 (stored, never read)
mul_a                    = $0070  ; Multiply8x8 factor (shifted out, destroyed)
mul_b                    = $0074  ; Multiply8x8 factor
mul_result               = $0078  ; Multiply8x8 product mul_a*mul_b
script_ptr               = $0084
script_enabled           = $0086
script_frame_count       = $0087  ; ScriptTick frame counter, ANDed with script_tick_mask
repeat_depth             = $0088  ; script repeat stack depth (ops $2C/$2D), index into repeat_count/repeat_ptr_lo/repeat_ptr_hi
script_wait              = $0089
free_obj_search          = $008A  ; FindFreeEnemySlot/FindFreeEnemySlotY: next slot to test (counts down; UpdateRandom resets it to $1F each frame, negative = none left)
free_eshot_search        = $008C  ; FindFreeShotSlot/ListFreeShotSlots: same for enemy-shot slots
stage_bank               = $008D
pshot_start              = $008F  ; rotating first slot of the player-shot update loop (+2 per frame, mod 16)
obj_start                = $0091  ; rotating first slot for UpdateObjects
eshot_start              = $0092  ; rotating first slot of the enemy-shot update loop (+4 per frame, mod 32)
weapon                   = $0093  ; 0-4
weapon_level             = $0094
weapon1_volleys          = $0095  ; FireWeapon1 volley counter; bit 0 alternates the shot side/frame at weapon_level > 0
player_speed             = $0096  ; index into PlayerMoveSpeeds
homing_search_slot       = $0097  ; rotating start of the homing shots' target search
player_flags             = $0098  ; per player
player_state             = $009A  ; per player
pshot_active             = $00A0  ; 16 player-shot slots, bit 7 active, bit 6 piercing, low nibble = sprite flags
obj_active               = $00B0  ; 32 slots, bit 7 = active
obj_active_1d            = $00CD  ; obj_active+$1D (slot 29): ObjType0D_Hit (boss 1) lsr deactivates this part
obj_active_1e            = $00CE  ; obj_active+$1E (slot 30): ObjType0D_Hit lsr deactivates this part
tmpd0                    = $00D0  ; shared scratch: gun offsets (ObjType0E/0F_GunPosition), loop counters (RandomOffsetPair, ListFreeShotSlots), SquareHalf/ComputeVelocity factor, PlayerShotType2/3 temps
tmpd1                    = $00D1  ; scratch: saved y in SquareHalf, saved x in ComputeVelocity
repeat_count             = $00D2  ; array [4], index x = nesting level (repeat_depth-1): remaining repeats (op $2C arg)
repeat_ptr_lo            = $00D6  ; array [4], index x = nesting level: script_ptr after the $2C op (loop start), low byte
repeat_ptr_hi            = $00DA  ; array [4], index x = nesting level: loop start, high byte
ppuctrl_shadow           = $00DF
snd_data_ptr             = $00E0  ; (2) current channel's data pointer while parsing
snd_tmp                  = $00E2  ; (2) scratch; also the indirect-jump vector for the handler tables
snd_tmp2                 = $00E4  ; scratch (saved x in PlaySound, loop/echo temps)
snd_tmp3                 = $00E5  ; scratch (saved y in PlaySound, ComputeReleasePoint high byte)
snd_init_ptr             = $00E6  ; (2) PlaySound: channel data pointer being installed
snd_header_ptr           = $00E8  ; (2) PlaySound: pointer to the sound header
snd_header_count         = $00EA  ; PlaySound: channels left in the header
snd_period_lo            = $00EC  ; period being built/written (noise: period index)
snd_period_hi            = $00ED
ram_page_01              = $0100  ; stack page; only the RAM-clear loops in Reset/GameScriptEnd address it as a base
column_list_vram_hi      = $0140  ; array of 4-byte column entries in the stack page ($0140-$01BF), index x = ($0408-1)*4; StoreColumnEntry (never run, horizontal scrolling): VRAM address high
column_list_vram_lo      = $0141  ; column entry byte 1: VRAM address low
column_list_tile         = $0142  ; column entry byte 2: nametable entry low ($0418)
column_list_attr         = $0143  ; column entry byte 3: nametable entry high ($0419)
unused_01c0              = $01C0  ; cleared every GameLoop frame, never read
oam_buf                  = $0200  ; 256-byte OAM shadow (DMAed via OAMDMA); entry byte 0 = Y, index x = oam_index; also a RAM-clear page base
oam_buf_tile             = $0201  ; OAM entry byte 1 (PutSprite)
oam_buf_attr             = $0202  ; OAM entry byte 2
oam_buf_x                = $0203  ; OAM entry byte 3
palette_src              = $0300  ; 64 bytes
palette_src_spr0         = $0310  ; palette_src+$10: sprite palette 0 (LoadObjectPalette writes +1..+3, index y)
palette_src_spr0_c2      = $0312  ; palette_src+$12: PaletteEffect0 restores palette_buf_spr0_c2 from it
palette_src_spr1_c1      = $0315  ; palette_src+$15: sprite palette 1 colour 1 (LoadObjectPalette)
palette_src_spr1_c2      = $0316  ; palette_src+$16 (PaletteEffect0 restores palette_buf_spr1_c2 from it)
palette_src_spr1_c3      = $0317  ; palette_src+$17
palette_src_status       = $0318  ; palette_src+$18..$1F, index x: StatusBarPalette (8 bytes, InitStatusPalette)
palette_buf              = $0340  ; 64 bytes, DMAed to UM_PALETTE each NMI
palette_buf_01           = $0341  ; palette_buf+1: PaletteMatches compares palette_buf,x / +1,x / +2,x (x = $11/$15/$19/$23)
palette_buf_02           = $0342  ; palette_buf+2: also StageTimer0 swaps it with palette_buf_03 every 16 frames (colour cycle)
palette_buf_03           = $0343  ; palette_buf+3 (StageTimer0)
palette_buf_0a           = $034A  ; palette_buf+$0A: BlackOutPaletteEntries0Ato19 fills $034A-$0359 with $0F
palette_buf_spr0         = $0350  ; palette_buf+$10: sprite palette 0 (LoadObjectPalette writes +1..+3, index y)
palette_buf_spr0_c1      = $0351  ; sprite palette 0 colour 1 (FindFreeSlots)
palette_buf_spr0_c2      = $0352  ; sprite palette 0 colour 2 (FindFreeSlots; PaletteEffect0-2 flash it)
palette_buf_spr0_c3      = $0353  ; sprite palette 0 colour 3 (FindFreeSlots)
palette_buf_spr1_c1      = $0355  ; sprite palette 1 colour 1 (LoadObjectPalette, SetupPaletteSlot2)
palette_buf_spr1_c2      = $0356  ; sprite palette 1 colour 2 (also flashed by PaletteEffect0-2)
palette_buf_spr1_c3      = $0357  ; sprite palette 1 colour 3
palette_buf_20           = $0360  ; palette_buf+$20: ScriptOp25_Blackout fills $0360-$0380 (x=$20..0, one byte past palette_buf, so it also sets fade_delay)
fade_delay               = $0380  ; frames per FadeIn/FadeOut step (StartGame sets 4)
fade_timer               = $0381  ; FadeIn/FadeOut countdown of fade_delay
fade_changed             = $0382  ; FadeIn/FadeOut: entries changed this step (then 1 = more steps); MaybeUploadPalette shifts out b0 to decide on an upload
fill_x                   = $0400  ; map cursor for row/column building
fill_y                   = $0402
fill_row_start_x         = $0404  ; FillStageScreen: fill_x saved at the start of each row (restored per row)
metatile_id              = $0406  ; ReadMapCell -> LookupMetatile: metatile number of the current map cell
fill_cols_left           = $0407  ; columns left in the row being built (counts 32 down)
fill_rows_left           = $0408  ; FillStageScreen: rows left (32 down); also the column-build entry counter (unused column path)
metatile_entries         = $0410  ; 8 bytes: the metatile's four 2-byte nametable entries (tile, attr), copied by LookupMetatile; PickMetatileQuarter indexes lo/hi with x
tile_entry               = $0418  ; PickMetatileQuarter result: nametable entry (lo = tile, hi = attr | $08), stored by StoreRowEntry/StoreColumnEntry
scroll_x_cell            = $041A  ; scroll_x & $F8 after a horizontal scroll step (horizontal scrolling never used)
scroll_y_cell            = $041B  ; scroll_y & $F8 after a vertical scroll step
built_col_x              = $041C  ; scroll_x_cell of the last column built; BuildNewColumn runs when they differ (never used)
built_row_y              = $041D  ; scroll_y_cell of the last row built; BuildNewRow runs when they differ
scroll_dist_x            = $0420  ; horizontal scroll distance left: low 15 bits = pixels, b7 of hi byte = direction (1 = left); 0 in this game
scroll_dist_y            = $0422  ; vertical scroll distance left (from the stage map header): low 15 bits = pixels, b7 of hi byte = direction (1 = up)
scroll_speed             = $0424
row_upload_pending       = $0425  ; nonzero: NMI_UploadRow DMAs row_buffer to the nametable (cleared there)
col_upload_pending       = $0426  ; set when a column is finished (column path never used; never read)
row_vram_addr            = $0427  ; nametable address for the row DMA (SetRowDMATarget), read by NMI_UploadRow
row_buffer               = $0440  ; 64 bytes: one nametable row (32 two-byte entries)
pshot_type               = $0500  ; player shots
pshot_frame              = $0510
pshot_x_frac             = $0520  ; array, index x = player-shot slot: x sub-pixel (fraction of pshot_x)
pshot_x                  = $0530
pshot_dx_lo              = $0540  ; array, index x = player-shot slot: x velocity fraction (pairs with pshot_dx)
pshot_dx                 = $0550
pshot_y_frac             = $0560  ; array, index x = player-shot slot: y sub-pixel (fraction of pshot_y)
pshot_y                  = $0570
pshot_dy_lo              = $0580  ; array, index x = player-shot slot: y velocity fraction (pairs with pshot_dy)
pshot_dy                 = $0590
pshot_timer              = $05A0  ; launch delay (weapon 1), target slot (homing), life counter (puffs)
pshot_angle              = $05B0  ; homing shot direction ($80 = full circle)
obj_type                 = $05D0  ; 32 slots
obj_frame                = $05F0
ram_page_06              = $0600  ; page base used only by the RAM-clear loops (Reset, GameScriptEnd); lies inside obj_frame
obj_x_frac               = $0610  ; array, index x = object slot: x sub-pixel (fraction of obj_x)
obj_x                    = $0630
boss_x                   = $064F  ; obj_x+$1F: x of object slot $1F (the boss/large object SpawnSingleObject puts there); read by ObjType0D_FollowBody
obj_dx_lo                = $0650
obj_dx                   = $0670
obj_y_frac               = $0690  ; array, index x = object slot: y sub-pixel (fraction of obj_y)
obj_y                    = $06B0
boss_y                   = $06CF  ; obj_y+$1F: y of object slot $1F (boss body); read by ObjType0D_FollowBody
obj_dy_lo                = $06D0
obj_dy                   = $06F0
ram_page_07              = $0700  ; page base used only by the RAM-clear loops (Reset, GameScriptEnd)
obj_anim_timer           = $0710
obj_hp                   = $0730  ; 0 = not shootable, negative = indestructible
obj_points               = $0750  ; score value nibbles for AwardPoints
obj_work                 = $0770  ; array, index x = object slot: per-type work byte (counter, sweep direction, turn rate, target x, ...); slot 0 = name-entry letter
obj_angle                = $0790  ; direction for SetObjectVelocityFromAngle (also a scratch counter for some types)
obj_phase                = $07B0  ; per object; also the title menu cursor (slot 0)
eshot_active             = $07D0  ; enemy shots
eshot_type               = $07F0
ram_page_08              = $0800  ; page base used only by the RAM-clear loops (Reset, GameScriptEnd)
eshot_frame              = $0810
eshot_y_frac             = $0830  ; array, index x = enemy-shot slot: y sub-pixel (fraction of eshot_y)
eshot_y                  = $0850
eshot_dy_lo              = $0870
eshot_dy                 = $0890
eshot_x_frac             = $08B0  ; array, index x = enemy-shot slot: x sub-pixel (fraction of eshot_x)
eshot_x                  = $08D0
eshot_dx_lo              = $08F0
ram_page_09              = $0900  ; page base used only by the RAM-clear loops (Reset, GameScriptEnd)
eshot_dx                 = $0910
eshot_timer              = $0930  ; array, index x = enemy-shot slot: animation counter (type 0), game-over text timer (type 8, slot 0), angle (Unref_01_9425)
free_slot_list           = $0970  ; filled by ListFreeObjectSlots / ListFreeShotSlots, 1-based
free_slot_1              = $0971  ; free_slot_list+1: 1st free slot found by ListFreeObjectSlots / ListFreeShotSlots
free_slot_2              = $0972  ; free_slot_list+2: 2nd free slot
free_slot_3              = $0973  ; free_slot_list+3: 3rd free slot
free_slot_4              = $0974  ; free_slot_list+4: 4th free slot
free_slot_5              = $0975  ; free_slot_list+5: 5th free slot
free_slot_6              = $0976  ; free_slot_list+6: 6th free slot
free_slot_7              = $0977  ; free_slot_list+7: 7th free slot
player_bank_frame        = $0980  ; per player: 0-10 ship banking frame (5 level); explosion frame while dying
player_x                 = $0982  ; per player
player_y                 = $0984  ; per player
invincible_timer         = $0986
player_item_flag         = $0988  ; per player (x = player): init from InitPlayers table (0), cleared on a weapon-item pickup; never read
point_items              = $0989  ; per player (x = player): point items collected, capped at $0F, kept across a death
script_tick_mask         = $098B
kill_count               = $098C  ; 16-bit count of enemies exploded (ObjHit_Explode): every 16th spawns an item (low byte bits 4-6 pick Explosion_Case); on low-byte wrap, hi byte & ExplosionDrop[stage] = 0 -> DropItem
play_active              = $098E  ; nonzero while the player is in play: joypads are read, items drop; 0 after game over
item_onscreen            = $0990  ; cleared when a point item (type $25) falls off the bottom; never set or read elsewhere
brightness               = $0991  ; added to every palette byte on copy (fades)
lives                    = $0992
obj_gfx_dma_pending      = $0995  ; 1: StartObjectGfxDMA starts the queued sprite-tile DMA this frame (then clears it)
dma_queued               = $0996
obj_gfx_dma_slot         = $0997  ; sprite palette/CHR slot of the queued DMA: 0 = bank $3D to PPU $0000, 1 = bank $3E to PPU $0400
nmi_flags                = $0998  ; b7: main loop finished a frame
frame_counter            = $0999
boss_defeated            = $099A  ; set when a boss dies; script opcode $2A waits for it
boss_active              = $099B  ; set by SpawnSingleObject, cleared when the boss (ObjType0D_Hit) dies; FlagBossHit only flashes while set
palette_effect           = $099C  ; boss-hit flash: 3 counts down to 0, RunPaletteEffect runs PaletteEffect(n-1) each frame
two_player               = $099D  ; 0 = 1-player game, 1 = 2-player game (TitleChoice0/1)
cur_player               = $099E
split_enabled            = $099F  ; toggled by script opcode $2B: timer-IRQ screen split on/off
timer_ctrl_shadow        = $09A0  ; written to UM_TIMERCTRL every NMI ($A0 split on, 0 off)
timer_latch_shadow       = $09A1  ; written to UM_TIMERLATCH every NMI ($E6 split on, 0 off)
module_done              = $09A2  ; set by ModuleMain0/1 to leave the module (title/ranking) loop
module_input_timer       = $09A3  ; module loop frame counter (init $80); joypads not read on the frame it reaches 0
game_cleared             = $09A4  ; set by script opcode $2F (game clear): run the ending module; cleared by the game-over text timer
saved_scroll_speed       = $09A5  ; scroll_speed set by script opcode $23, restored when unpausing
prg_base                 = $09A6  ; $4040 as found at reset (multicart offset)
ram_page_0A              = $0A00  ; page base used only by the RAM-clear loops (Reset, GameScriptEnd)
ram_page_0B              = $0B00  ; page base used only by the RAM-clear loops (Reset, GameScriptEnd)
ram_page_0C              = $0C00  ; page base used only by the RAM-clear loops (Reset, GameScriptEnd)
ram_page_0D              = $0D00  ; page base used only by the RAM-clear loops (Reset, GameScriptEnd)
ram_page_0E              = $0E00  ; page base used only by the RAM-clear loops (Reset, GameScriptEnd)
ram_page_0F              = $0F00  ; page base used only by the RAM-clear loops (Reset, GameScriptEnd)
ram_page_10              = $1000  ; page base used only by the RAM-clear loops (Reset, GameScriptEnd)
spawn_arg_attr           = $1001  ; ScriptOpSpawnArg: sprite attribute bits returned by AllocateObjects; written, never read
dummy_read_1002          = $1002  ; dummy read (value discarded) at $E602, the module-screen setup entry after CallSoundDriver
lives_line               = $1100  ; status-bar lives buffer (also a RAM-clear page base): byte 0 = lives, then 6 tile/attr pairs from $1101 (DMA source)
lives_dma_mode           = $1120  ; lives-line DMA descriptor (UploadLivesLine -> RunDMADescriptor) byte 0: 0 (read and discarded)
lives_dma_src_lo         = $1121  ; descriptor: source lo ($01 -> $1101)
lives_dma_src_hi         = $1122  ; descriptor: source hi ($11)
lives_dma_dst_lo         = $1123  ; descriptor: VRAM destination lo ($0A for 1P, $2E for 2P)
lives_dma_dst_hi         = $1124  ; descriptor: VRAM destination hi ($10)
lives_dma_len_lo         = $1125  ; descriptor: length-1 lo ($0C)
lives_dma_len_hi         = $1126  ; descriptor: length-1 hi (0)
lives_dma_end            = $1127  ; descriptor terminator ($FF)
score_p1                 = $1200  ; 8 decimal digits, one per byte
score_p1_tens            = $1201  ; score_p1+1, indexed by digit position (x = obj_points low nibble, 0 = tens); AddScoreDigits adds with carry
score_p2                 = $1208
score_p2_tens            = $1209  ; score_p2+1, indexed by digit position (2-player AwardPoints path)
score_tiles              = $1300  ; 8 two-byte entries (tile, attr) for the score digits, built by DigitToTiles, reversed by RenderScoreDigits; also a RAM-clear page base
score_dma_mode           = $1310  ; score-line DMA descriptor (UploadScoreLine -> RunDMADescriptor) byte 0: 0 (read and discarded)
score_dma_src_lo         = $1311  ; descriptor: source lo (0 -> score_tiles)
score_dma_src_hi         = $1312  ; descriptor: source hi ($13)
score_dma_dst_lo         = $1313  ; descriptor: VRAM destination lo ($44 P1, $68 P2)
score_dma_dst_hi         = $1314  ; descriptor: VRAM destination hi ($10)
score_dma_len_lo         = $1315  ; descriptor: length-1 lo ($0F)
score_dma_len_hi         = $1316  ; descriptor: length-1 hi (0)
score_dma_end            = $1317  ; descriptor terminator ($FF)
ranking_rows             = $1330  ; rows in ranking_table including the new entry (7)
ranking_entry_size       = $1331  ; bytes per ranking entry (10: 3 letters + 7 digits); also picks NameEntryLetterCase9 (swap 10 bytes)
ranking_score_offset     = $1332  ; offset of the score digits in an entry (3)
ranking_digits           = $1333  ; score digits compared (7): picks RankingCase6/RankingCaseB6
name_entry_active        = $1334  ; 1 when the new score made the table (DrawRankingRow): spawn the name-entry cursor
ranking_row_counter      = $1335  ; outer row counter of the sort / scan; ranking_rows - this = row of the new entry
ranking_inner_counter    = $1336  ; inner loop counter of the InsertRankingEntry bubble sort
rank_a_digit0            = $1337  ; compare buffer A: score digit 0 (most significant) of entry ($10); $1337-$1340 also the 10-byte swap buffer
rank_a_digit1            = $1338  ; compare buffer A: digit 1; swap buffer byte 1
rank_a_digit2            = $1339  ; compare buffer A: digit 2; swap buffer byte 2
rank_a_digit3            = $133A  ; compare buffer A: digit 3; swap buffer byte 3
rank_a_digit4            = $133B  ; compare buffer A: digit 4; swap buffer byte 4
rank_a_digit5            = $133C  ; compare buffer A: digit 5; swap buffer byte 5
rank_a_digit6            = $133D  ; compare buffer A: digit 6 (least significant); swap buffer byte 6
rank_b_digit0            = $133E  ; compare buffer B: score digit 0 (most significant) of entry ($12); swap buffer byte 7
rank_b_digit1            = $133F  ; compare buffer B: digit 1; swap buffer byte 8
rank_b_digit2            = $1340  ; compare buffer B: digit 2; swap buffer byte 9
rank_b_digit3            = $1341  ; compare buffer B: digit 3
rank_b_digit4            = $1342  ; compare buffer B: digit 4
rank_b_digit5            = $1343  ; compare buffer B: digit 5
rank_b_digit6            = $1344  ; compare buffer B: digit 6 (least significant)
ranking_initialized      = $1345  ; 0 at power-on: InitRankingTable copies DefaultRanking, then sets 1
ranking_table            = $1350  ; 7 entries x 10 bytes (3 name letters, 7 score digits high first); entry 6 = the player's new score
ranking_new_entry        = $138C  ; ranking_table+$3C: first name byte of the new entry ($FF from CopyScoreToEntry, $F0 from ClearScores)
ram_page_14              = $1400  ; page base used only by the RAM-clear loops (Reset, GameScriptEnd)
ram_page_15              = $1500  ; page base used only by the RAM-clear loops (Reset, GameScriptEnd)
ram_page_16              = $1600  ; page base used only by the RAM-clear loops (Reset, GameScriptEnd)
ram_page_17              = $1700  ; page base used only by the RAM-clear loops (Reset, GameScriptEnd)
snd_pause_request        = $1800  ; only read by Unref_02_8141: compared with snd_pause_flag, passed to SelectSong
snd_note_timer           = $1801  ; [6] frames left in the current note/event
snd_channel_sound        = $1807  ; [6] sound number on the channel, 0 = idle; a new sound takes a channel only if >= this
snd_ch1_sound            = $1808  ; snd_channel_sound+1: channel 1 (music SQ2); cleared by sound $FE
snd_ch2_sound            = $1809  ; snd_channel_sound+2: channel 2 (music TRI); cleared by sound $FE
snd_ch3_sound            = $180A  ; snd_channel_sound+3: channel 3 (drums); cleared by sound $FE
snd_ch4_sound            = $180B  ; snd_channel_sound+4: channel 4 (SQ1 sfx); nonzero = channel 0's SQ1 writes are skipped
snd_ch5_sound            = $180C  ; snd_channel_sound+5: channel 5 (noise sfx); cleared by sound $FE
snd_length_unit          = $180D  ; [6] frames per length step ($0n / $Dn / $E6)
snd_channel_flags        = $1813  ; [6] b0 sfx (register) format, b1-2 envelope phase, b3 loop mark set, b5 in subroutine, b6 resting, b7 sweep on (ch3: DMC kit)
snd_ch3_flags            = $1816  ; snd_channel_flags+3: drum channel flags (b7 = DMC kit)
snd_ch4_flags            = $1817  ; snd_channel_flags+4: SQ1 sfx channel flags (b1-2 cleared when it ends)
snd_loop_counter         = $1819  ; [6]
snd_ptr_lo               = $1825  ; [6] channel data pointer
snd_ptr_hi               = $182B  ; [6]
snd_loop_ptr_lo          = $1831  ; [6] $FB loop start
snd_loop_ptr_hi          = $1837  ; [6]
snd_return_ptr_lo        = $1849  ; [6] $FD call return address
snd_return_ptr_hi        = $184F  ; [6]
snd_period_hi_shadow     = $1855  ; [6] last value written to SQx_HI etc. ($F8 at start forces a write)
snd_cur_channel          = $1858  ; channel being ticked (0-5)
snd_cur_volume           = $185B  ; [2] current envelope volume (squares)
snd_cur_regofs           = $185D  ; APU register offset of the channel being ticked (also written by SelectSong)
snd_new_sound            = $185E  ; PlaySound: sound number being started
snd_volume               = $1861  ; [6] volume / attenuation nibble from $Dn or sfx notes
snd_tri_linear_param     = $1863  ; triangle: $Dn parameter for TRI_LINEAR (= snd_volume+2)
snd_tri_decay_timer      = $1864  ; frame counter for the triangle linear-counter decay
snd_duty                 = $1867  ; [2..] duty/control bits ORed into SQx_VOL (b4 = constant volume)
snd_pause_flag           = $1869  ; nonzero: only sound $27 ticks, SQ1 restore writes silence; never written in this ROM (would be snd_duty+2)
snd_speed_divider        = $186A  ; $EE: tick only every N calls (used by Unref_02_8141 only)
snd_vol_attenuation      = $186D  ; [3] subtracted from envelope volume ($F0-$FA, $Dn)
snd_speed_counter        = $1870  ; counter for snd_speed_divider
snd_fx_flags             = $1872  ; [5] b4 vibrato on, b5 alternate duty active, b7 set by $Dn envelope bit6
snd_sfx_sweep            = $187A  ; channel-4 sweep value written (never read)
snd_drum_kit_offset      = $1884  ; DMC kit: sample index = drum number + this (3/$0F/$1B)
snd_detune               = $1886  ; [5] period offset ($ED/$EF): b7 set = add, else subtract
snd_tri_linear           = $1889  ; last value written to TRI_LINEAR
snd_detune_ch4           = $188A  ; snd_detune+4, also cleared when the SQ1 sfx ends
snd_octave               = $188B  ; [3] $E0-$E5: period >>= (5 - octave)
snd_transpose            = $188E  ; [3] $EA: note index offset (2 per semitone, b7 = down)
snd_base_period_lo       = $1891  ; [3] note period before detune/vibrato
snd_base_period_hi       = $1894  ; [3]
snd_envelope_id          = $1897  ; [2] EnvelopePtrTable index, b7 = none (linear decay instead)
snd_env_timer            = $1899  ; [2] frames left on the current envelope step
snd_env_pos              = $189B  ; [2]
snd_env_loop_count       = $189D  ; [2]
snd_env_loop_pos         = $189F  ; [2]
snd_release_point        = $18A1  ; [2] release starts when snd_note_timer drops below this
snd_release_fraction     = $18A3  ; [2] release point = note length * n / 16
snd_release_rate         = $18A5  ; [2] frames per release step
snd_release_timer        = $18A7  ; [2]
snd_period_lo_shadow     = $18A9  ; [2] last SQx_LO written
snd_vibrato_delay        = $18AB  ; [2]
snd_vibrato_timer        = $18AD  ; [2] $FF = vibrato table ended
snd_vibrato_depth        = $18AF  ; [2]
snd_vibrato_id           = $18B1  ; [2] EnvelopePtrTable index for the pitch table ($EB arg - $50)
snd_vibrato_pos          = $18B3  ; [2]
snd_vibrato_loop_pos     = $18B5  ; [2]
snd_vibrato_loop_count   = $18B7  ; [2]
snd_duty_switch          = $18B9  ; [2] $E9: hi nibble alternate duty, b0 at note start, b1 at release, b2-3 fixed release volume
snd_echo_ctrl            = $18BB  ; [2] $EC: b7 off, lo nibble delay, b4 double rate, b6 fill history
snd_echo_index           = $18BD  ; [2] 0-3 ring position
snd_release_atten        = $18BF  ; [2] subtracted from envelope volume during release (max $0F)
snd_echo_period_lo       = $18C1  ; [8] 4-entry period history per square channel
snd_echo_period_hi       = $18C9  ; [8]
snd_drum_sound           = $18CB  ; PlayDrumSound temp
sound_request            = $18CD  ; $FF none, $FE stop all, else a sound id (cleared to $FF when started)
ram_page_19              = $1900  ; page base used only by the RAM-clear loops (Reset, GameScriptEnd)
ram_page_1A              = $1A00  ; page base used only by the RAM-clear loops (Reset, GameScriptEnd)
ram_page_1B              = $1B00  ; page base used only by the RAM-clear loops (Reset, GameScriptEnd)
ram_page_1C              = $1C00  ; page base used only by the RAM-clear loops (Reset, GameScriptEnd)
ram_page_1D              = $1D00  ; page base used only by the RAM-clear loops (Reset, GameScriptEnd)
ram_page_1E              = $1E00  ; page base used only by the RAM-clear loops (Reset, GameScriptEnd)
ram_page_1F              = $1F00  ; page base used only by the RAM-clear loops (Reset, GameScriptEnd)
PPUCTRL                  = $2000
PPUMASK                  = $2001
PPUSTATUS                = $2002
OAMADDR                  = $2003
OAMDATA                  = $2004
PPUSCROLL                = $2005
PPUADDR                  = $2006
PPUDATA                  = $2007
UM_PPUMODE               = $2008  ; b7 4bpp BG, b0 nametable page, b2-3 sprite CHR page
UM_PALETTE               = $2040  ; $2040-$207F: 64 palette entries, CPU-writable directly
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
UM_KBD                   = $4020  ; keyboard / misc
UM_IO                    = $4026
UM_PCM                   = $4027  ; 8-bit PCM DAC
UM_UNLOCK                = $4031  ; written $65,$76 at boot
UM_IRQMASK               = $4032
UM_IRQSTAT               = $4033
UM_TIMERCTRL             = $4034
UM_TIMERLATCH            = $4035
UM_TIMERVAL              = $4036
UM_PRG0                  = $4040  ; 4K PRG bank at $8000
UM_PRG1                  = $4041  ; 4K PRG bank at $9000
UM_PRG2                  = $4042
UM_PRG3                  = $4043
UM_PRG4                  = $4044
UM_PRG5                  = $4045
UM_PRG6                  = $4046
UM_PRG7                  = $4047
UM_DMACTRL               = $4048  ; b7 start, b6 speed, b5 1=to CPU RAM / 0=to VRAM
UM_DMAPAGE               = $4049  ; 32K ROM page for sources >= $8000
UM_DMASRC_LO             = $404A
UM_DMASRC_HI             = $404B
UM_DMADST_LO             = $404C
UM_DMADST_HI             = $404D
UM_DMALEN_LO             = $404E
UM_DMALEN_HI             = $404F
.endif
