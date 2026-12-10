@ =============================================================================
@ Duel Field display constants (init_duel_field_icon_and_bg_vram / render_win_count / render_opp_wins)
@ File 01 Seg-7 (0x08020fa8..0x08024868)
@ =============================================================================

@ gPrng step index / frame control offsets
.equ GPRNG_STEP_IDX_OFF,          0x00000202  @ gPrng+0x202 halfword: step index field (tick_scene_step_by_step_table_d)
.equ GPRNG_FRAME_CTRL_OFF_203,    0x00000203  @ gPrng+0x203 byte: frame control field 2

@ OBJ palette
.equ OBJ_PAL_SLOT_1,              0x05000220  @ OBJ_PALRAM_BASE+0x20 = OBJ palette slot 1; 12 ROM refs

@ Duel field init values
.equ DUEL_FIELD_CTRL_VAL,         0x00000601  @ written to gPrng+0xba*2=gPrng+0x174 at duel field init
.equ DUEL_FIELD_BGCNT1_INIT,      0x00000105  @ BG1CNT init value for duel field (pri=1 charbase=0 scrbase=0)
.equ DUEL_FIELD_BGCNT2_INIT,      0x00000206  @ BG2CNT init value for duel field (pri=2 charbase=0 scrbase=0)
.equ DUEL_FIELD_BGCNT3_INIT,      0x00000307  @ BG3CNT init value for duel field (pri=3 charbase=0 scrbase=0)

@ Win count display
.equ GWINS_BASE_OFFSET,           0x00006e60  @ gWinsBase - EWRAM_BASE; win count record table offset
.equ GWINS_BASE_OFF_2,            0x00006e62  @ gWinsBase+2 - EWRAM_BASE; second field offset
.equ OPP_WIN_DIGIT_TILE_BASE,     0x00000474  @ OAM digit sprite tile base index for opponent win count
.equ OPP_WIN_SPRITE_OFFSCREEN_XY, 0x00004040  @ OAM attr0[y=0x40]|attr1[x=0x40] off-screen placeholder
.equ OPP_WIN_SEPARATOR_TILE_IDX,  0x00000454  @ First fixed separator sprite tile index

@ Unlocked duelists offset
.equ GUNLOCKED_DUELISTS_OFFSET,   0x00006e5c  @ gUnlockedDuelists - EWRAM_BASE

@ =============================================================================
@ Seg-8 additions: campaign scene / card stat render constants
@ =============================================================================

@ Campaign step counter / frame control masks
.equ GPRNG_STEP_CTR_MASK,         0xffffc03f  @ mask clears bits[13:6] of gPrng+0x202 halfword (step counter); 223 ROM refs
.equ SCENE_CTX_ANIM_MASK,         0xffff807f  @ mask clears bits[14:7] of scene_ctx+0x8 (anim frame field); 7 ROM refs
.equ SCENE_CTX_TIMER_CLEAR,       0xff807fff  @ mask clears bits[22:15] of scene_ctx+0x8 word (timer field); 4 ROM refs
.equ GPRNG_FIELD_ANIM_MASK,       0xfffffc1f  @ mask clears bits[7:5] of gPrng field anim state; 5 ROM refs

@ Campaign BG tile/map parameters (load_bg_tiles_palette_and_tilemap_4bpp args)
.equ CAMPAIGN_BG_TILE_PARAM_A,    0x00000be5  @ tile param A; 4 ROM refs
.equ CAMPAIGN_BG_TILE_PARAM_B,    0x000007c7  @ tile param B; 7 ROM refs
.equ CAMPAIGN_BG_TILE_PARAM_C,    0x00000bc1  @ tile param C; 4 ROM refs
.equ CAMPAIGN_BG_TILE_PARAM_D,    0x00000bff  @ tile param D; 6 ROM refs
.equ CAMPAIGN_BG_TILE_PARAM_E,    0x00000801  @ tile param E (step2/12/22); 3 ROM refs
.equ CAMPAIGN_BG_TILE_PARAM_F,    0x00000be4  @ tile param F (step11); 1 ROM ref
.equ CAMPAIGN_BG_TILE_PARAM_G,    0x00000707  @ tile param G (step11); 1 ROM ref
.equ CAMPAIGN_BG_TILE_PARAM_H,    0x00000b01  @ tile param H (step11); 1 ROM ref

@ Campaign win/decimal display arg
.equ DRAW_DECIMAL_WIN_LABEL_ARG,  0x0000010f  @ r2 arg to draw_decimal_with_offset for campaign win label; 33 ROM refs

@ Duel scene field offsets
.equ DUEL_SCENE_FIELD_OFF_6E58,   0x00006e58  @ EWRAM+0x6e58 = player name/level field C; 3 ROM refs

@ Duel scene field slot masks
.equ SCENE_SLOT_MASK_LO,          0x00000fff  @ keeps bits[11:0] of slot word; 3 Seg-8 refs (84 total)
.equ SCENE_SLOT_MASK_HI_CLEAR,    0xffe00000  @ clears bits[28:21] of slot word; 3 ROM refs
.equ SCENE_SLOT_FIELD_CLEAR,      0xfffff000  @ clears bits[11:0] of slot word; 3 ROM refs
.equ SCENE_SLOT_FIELD_MASK,       0x000003fe  @ mask bits[8:1] of slot field; 148 ROM refs
.equ SCENE_SLOT_CTR_CLEAR,        0xffc00fff  @ clears bits[21:12] of slot word; 3 ROM refs

@ Campaign duelist name display row parameters (step21)
.equ CAMPAIGN_DUELIST_NAME_ROW_A, 0x0000114f  @ duelist name display row param A (step21); 1 ROM ref
.equ CAMPAIGN_DUELIST_NAME_ROW_B, 0x00001138  @ duelist name display row param B (step21); 1 ROM ref

@ render_centered_text_to_bg_vram args
.equ DUEL_FIELD_TEXT_TILE_POS_A,  0x00000507  @ render_centered_text_to_bg_vram r0 arg: col=7 row=5; 34 refs
.equ DUEL_FIELD_TEXT_BG_WIDTH,    0x00000f09  @ render_centered_text_to_bg_vram r3 arg: BG width 0x0f; 14 refs
.equ DUEL_FIELD_TEXT_TILE_POS_B,  0x000004a7  @ render_centered_text_to_bg_vram r0 arg: col=7 row=4; 5 refs
.equ DUEL_FIELD_TEXT_TILE_POS_C,  0x00000567  @ render_centered_text_to_bg_vram r0 arg variant C; 8 refs

@ write_tile_row_to_vram tile descriptors
.equ DUEL_FIELD_TILE_ROW_ARG_A,   0x00000901  @ write_tile_row_to_vram tile descriptor A; 35 refs
.equ DUEL_FIELD_TILE_ROW_ARG_B,   0x000008a1  @ write_tile_row_to_vram tile descriptor B; 8 refs
.equ DUEL_FIELD_TILE_ROW_ARG_C,   0x00000961  @ write_tile_row_to_vram tile descriptor C; 5 refs

@ OAM duel field card sprite positions/indices
.equ DUEL_FIELD_OAM_COORDS_A,     0x00830070  @ packed OAM coords row=0x83 x=0x70 (duel field card sprite A); 2 refs
.equ DUEL_FIELD_OAM_COORDS_B,     0x00210070  @ packed OAM coords row=0x21 x=0x70 (duel field card sprite B); 1 ref
.equ DUEL_FIELD_OAM_TILE_IDX_A,   0x00000814  @ OAM tile index 0x814 for duel field card sprite; 28 refs
.equ DUEL_FIELD_OAM_TILE_IDX_B,   0x00000815  @ OAM tile index 0x815; 6 refs
.equ DUEL_FIELD_OAM_TILE_IDX_C,   0x00000816  @ OAM tile index 0x816; 5 refs

@ Duel scene flags / fields
.equ DUEL_SCENE_FLAGS_MASK_0F00,  0xffff0f00  @ mask bits[11:8] of duel scene flags word; 10 refs
.equ DUEL_SCENE_FIELD_OFF_6E48,   0x00006e48  @ EWRAM+0x6e48 = duel scene record field A; 10 refs
.equ DUEL_SCENE_FIELD_OFF_6E57,   0x00006e57  @ EWRAM+0x6e57 = duel scene record field B; 19 refs

@ =============================================================================
@ Seg-9 additions: campaign card-select handlers + pack scene init
@ =============================================================================

@ Campaign card-select SIO / display constants
.equ CAMPAIGN_SIO_CMD_MATCH,          0x00002c06  @ SIO link cmd code for card select sync; 4 ROM refs
.equ CAMPAIGN_CARD_STEP_COPY_MASK,    0xffe07fff  @ clears bits[28:15] from display ctx +0x1c word; 1 ROM ref
.equ CAMPAIGN_CARD_ANIM_STEP_MASK,    0xfffffe03  @ clears bits[9:2] of scene_ctx+0x3a halfword; 39 ROM refs
.equ GPRNG_SCENE_CTX_DISPLAY_FLAG_OFF, 0x00000584 @ gPrng+0x1c0 dereference + 0x584: display_ready flag byte; 20 ROM refs

@ Campaign OAM sprite positions (packed 32-bit: y[23:16] | x[7:0] written to write_oam_entry_from_packed_args)
.equ CAMPAIGN_CARD_SPRITE_POS_0,      0x003e0014  @ card sprite 0 xy (x=0x14, y=0x3e)
.equ CAMPAIGN_CARD_SPRITE_POS_1,      0x003e0034  @ card sprite 1 xy
.equ CAMPAIGN_CARD_SPRITE_POS_2,      0x003e0054  @ card sprite 2 xy
.equ CAMPAIGN_CARD_SPRITE_POS_3,      0x003e0084  @ card sprite 3 xy
.equ CAMPAIGN_CARD_SPRITE_POS_4,      0x003e00a4  @ card sprite 4 xy
.equ CAMPAIGN_CARD_SPRITE_POS_5,      0x003e00c4  @ card sprite 5 xy

@ Campaign hand sprite positions
.equ CAMPAIGN_HAND_SPRITE_POS_A,      0x006e0024  @ hand sprite A xy (x=0x24, y=0x6e)
.equ CAMPAIGN_HAND_SPRITE_POS_B,      0x006e0044  @ hand sprite B xy
.equ CAMPAIGN_HAND_SPRITE_POS_C,      0x006e0094  @ hand sprite C xy
.equ CAMPAIGN_HAND_SPRITE_POS_D,      0x006e00b4  @ hand sprite D xy

@ =============================================================================
@ Seg-10 additions: campaign victory / puzzle LP display constants
@ =============================================================================

@ Campaign challenge score / banner offsets
.equ GPRNG_CHALLENGE_SCORE_OFF,       0x00000241  @ gPrng+0x241: per-challenge score/win array offset; 24 ROM refs

@ Text render mode arg
.equ TEXT_RENDER_COLOR_MODE_1,        0x00008001  @ text_render_wrapper r2 arg: shadow=1 color-mode-1; 30 ROM refs

@ Puzzle LP display constants
.equ PUZZLE_LP_DIGIT_TILE_BASE,       0x00001008  @ LP digit OAM tile base index; 71 ROM refs
.equ PUZZLE_LP_MAX,                   0x00002710  @ LP display max cap (+10000); 68 ROM refs
.equ PUZZLE_LP_STEP_1000,             0xfffffc18  @ -1000 (s32): LP step-down per display tick; 16 ROM refs
.equ PUZZLE_LP_NEG_10000,             0xffffd8f0  @ -10000 (s32): LP step-down 10000 single step; 1 ROM ref

@ =============================================================================
@ file 02 Seg-1 additions: label render ctx / dual label / text render flag
@ =============================================================================

.equ TEXT_RENDER_FLAG_LAYER2,         0x00008002  @ text render layer 2 flag; 21 ROM refs
.equ DUAL_LABEL_RENDER_STATE_CLEAR,   0xFFFC7FFF  @ clears bits[17:15] of scene_ctx+0x38 render state; 31 ROM refs
.equ LABEL_CTX_RENDER_STATE_CLEAR,    0xFFFFFC7F  @ clears 2 bits from slot render state (distinct from CAMPAIGN_CARD_ANIM_STEP_MASK); 1 ROM ref
.equ LABEL_CTX_DISPLAY_PARAM,         0x00A00030  @ display param for label render ctx init; 1 ROM ref

@ =============================================================================
@ file 02 Seg-2 additions: equip chain / duel field slot constants
@ =============================================================================

@ Equip chain node pool geometry
.equ EQUIP_NODE_BASE_OFFSET,  0x000014b0  @ positive offset from gDuelFieldSlots to gEquipNodePool (0x1d9c0-0x1c510=0x14b0); 4 refs
.equ NODE_POOL_NEG_OFFSET,    0xffffeb50  @ neg offset (-0x14b0) from gEquipNodePool to gDuelFieldSlots base; 5 refs
.equ EQUIP_CHAIN_LINK_OFFSET, 0xfffffc02  @ chain link sub-array base offset within node (-0x3fe); 1 ref (append_equip_chain_node_at_tail)
.equ FIELD_SLOT_PHASE_MASK,   0xfffffc07  @ clears bits[9:3] of AOB state halfword (scene_ctx+0x60); 3 refs

@ =============================================================================
@ file 02 Seg-5 additions: duel field zone slot / player active index constants
@ =============================================================================
.equ FIELD_SLOT_COUNT_OFF,      0x00001cb4  @ gDuelFieldSlots+0x1cb4: total placed-card count (7 ROM refs; 2 Seg-5 slots)
                                             @ incremented by place_card_into_monster_zone_slot / place_card_into_spelltrap_zone_slot
.equ SLOT_FACE_STATUS_ARRAY_OFF, 0x000010b1 @ gDuelFieldSlots+0x10b1: equip_face_bits status byte array base (16 ROM refs; 2 slots)
.equ FIELD_SPELL_CARD_REF_OFF,  0x00001390  @ card_id 0x1390 field-spell equip trigger guard (10 ROM refs; 1 slot)
.equ DUEL_ACTIVE_PLAYER_OFF,    0x00001cb8  @ gP1LifePoints+0x1cb8: active turn player idx (15 ROM refs; 1 slot)
.equ EQUIP_ZONE_COUNT_TABLE_OFF, 0x00001cb8  @ gDuelFieldSlots+0x1cb8=gEquipZoneCountTable(0x0201e1c8); offset used in file 08 slots; conf: high
.equ EQUIP_ZONE_COUNT_TABLE,     0x0201e1c8  @ gEquipZoneCountTable absolute addr; loaded as abs ptr in 9 Seg-7 literal pool slots; conf: high

@ =============================================================================
@ file 02 Seg-6 additions: equip slot active-state tag
@ =============================================================================
.equ EQUIP_SLOT_ACTIVE_TAG,     0xa5600000  @ packed slot word tag: slot[0]<<19==this -> equip slot active/live; 5 raw refs; 1 Seg-6 slot

@ =============================================================================
@ file 02 Seg-7 additions: effect zone offset constants
@ =============================================================================
.equ EFFECT_ZONE_PARTITION_OFF, 0x000010a4  @ gDuelFieldSlots+0x10a4 = effect zone slot array base offset (0x0201d5b4); 18 raw refs
.equ EFFECT_ZONE_BITMASK_OFF,   0x000010d0  @ gDuelFieldSlots+0x10a0 = effect zone occupation bitmask word offset; 45 raw refs
                                             @ (used as: r10=gDuelFieldSlots-0x30; r10+0x10d0=gDuelFieldSlots+0x10a0=0x0201d5b0)

@ =============================================================================
@ file 02 Seg-10a additions: slot activation state write offsets
@ =============================================================================
.equ ACTIVATION_STATE_A_OFF,   0x00001d48  @ gP1LifePoints+side*0x868+0x1d48: activation state field A;
                                            @ written 0x3 on bit21-set guard fail; 27 raw refs; 2 Seg-10a slots
.equ ACTIVATION_STATE_B_OFF,   0x00001d78  @ gP1LifePoints+side*0x868+0x1d78: activation state field B;
                                            @ written 0x13 on exit_slot_activation_with_state_write; 41 raw refs; 3 Seg-10a slots
.equ ACTIVE_EFFECT_CATEGORY_OFF, 0x000010d8 @ gP1LifePoints+0x10d8=0x0201D5B8: active effect slot category word;
                                             @ read by check_card_matches_active_effect_slot; 16 raw refs; 1 Seg-10a slot

@ =============================================================================
@ file 02 Seg-10b additions: field5 score activation thresholds
@ =============================================================================
.equ FIELD5_SCORE_ACTIVATION_THRESHOLD, 0x0000076b  @ get_slot_field5_score return > this -> not activatable in eval_slot_activation_eligibility_full; 8 raw refs
.equ FIELD5_SCORE_FIELDSPELL_THRESHOLD, 0x0000063f  @ get_slot_field5_score return <= this -> not activatable in eval_slot_fieldspell_activation_full; 3 raw refs

@ =============================================================================
@ file 03 Seg-1 additions: equip slot / phase lock / node pool offset constants
@ =============================================================================
.equ PHASE_LOCK_FLAG_OFF,           0x000004bc  @ gDuelPhaseFlags+0x4bc = phase lock global inhibit byte; 11 raw refs; check_zone_slot_equip_prerequisites
.equ EQUIP_SLOT_CARD_ID_RANGE_MAX,  0x00001388  @ upper bound for Horus-adjacent equip block card_id range [0x1386..0x1388]; not in card-stats.s; 28 raw refs
.equ NODE_POOL_TO_SLOT_STATE_OFF,   0xffffeb60  @ gEquipNodePool+0xffffeb60 = gDuelFieldSlotState (= gDuelFieldSlots+0x10); distinct from NODE_POOL_NEG_OFFSET=0xffffeb50; 2 raw refs (both Seg-1)

@ =============================================================================
@ file 03 Seg-3 additions: field array C to count neg offset
@ =============================================================================
.equ FIELD_ARRAY_C_TO_COUNT_NEG_OFF, 0xfffffeec  @ gP1FieldArrayCBase (0x0201c600) + 0xfffffeec = gP1ZoneHandCount (0x0201c4ec); neg delta -0x114 from field array C to count base; used per-player: (gP1FieldArrayCBase+player*0x868) + this = count_ptr; 10 raw refs; 1 Seg-3 slot

@ =============================================================================
@ file 03 Seg-4b additions: eval_slot_score_entry_full LP / score delta constants
@ =============================================================================
.equ LP_COST_3000,              0x00000bb8  @ 3000 LP cost threshold; used in eval_slot_score_entry_full LP-cost branch; 3 Seg-4b slots
.equ LP_COST_1500,              0x000005dc  @ 1500 LP cost threshold; used in eval_slot_score_entry_full LP-cost branch; 1 Seg-4b slot
.equ SCORE_DELTA_NEG_300,       0xfffffed4  @ -300 ATK/DEF score delta; apply_slot_score_bonus_by_state / adjust_slot_score_by_chain_and_zone; 2 Seg-4b slots
.equ SCORE_DELTA_NEG_500,       0xfffffe0c  @ -500 ATK/DEF score delta; apply_slot_score_bonus_by_state; 1 Seg-4b slot
.equ SCORE_DELTA_NEG_700,       0xfffffd44  @ -700 ATK/DEF score delta; adjust_slot_score_by_chain_and_zone; 1 Seg-4b slot
.equ FIELD_STATE_OFF,           0x00001cf4  @ gDuelFieldSlots+0x1cf4: equip activation phase/field state code;
                                            @ confirmed: asm/04 INIT_VAL_OFFSET=0x1cf4, asm/06 AUX_OFFSET_CF4, asm/07 STAGE_OFF/FIELD_STATE_OFFSET; 2 Seg-4b slots
.equ CHAIN_LINK_COUNTER_OFF,    0x00001cbc  @ gDuelFieldSlots+0x1cbc: chain link counter in equip chain;
                                            @ confirmed: asm/08 CHAIN_LINK_COUNTER_OFFSET=0x1cbc; 1 Seg-4b slot
.equ EQUIP_PHASE_STATE_OFF,     0x00001cc4  @ gDuelFieldSlots+0x1cc4: equip activation sub-phase state (compared to 2/3/4 in asm/12); med-conf; 1 Seg-4b slot

@ =============================================================================
@ file 03 Seg-7 additions: display sequence state offsets + sprite attr offsets
@ =============================================================================
.equ DISPLAY_SEQ_SLOT_IDX_OFF,      0x00000808  @ [gDuelDisplaySeqState+0x808] sprite write slot index; bounds-checked vs 0xff; 363 raw refs
.equ DISPLAY_SEQ_STEP_LOCK_OFF,     0x0000080c  @ [gDuelDisplaySeqState+0x80c] step lock / state clear flag; written 0 at end of every display seq handler; 178 raw refs
.equ DISPLAY_SEQ_ACTIVE_PLAYER_OFF, 0x00001d10  @ [gP1LifePoints+0x1d10] active player field in display seq; 25 raw refs
.equ DISPATCH_ACTIVE_FLAG_OFF,      0x00001d38  @ [gP1LifePoints+0x1d38] display dispatch in-progress flag; set :=1 at dispatch_duel_event_display_seq entry; 4 raw refs
.equ ACTIVATION_STATE_C_OFF,        0x00001d4c  @ [gP1LifePoints+0x1d4c] activation state field C; checked ==0 before play_ui_effect(0x31/0x32); distinct from A=0x1d48/B=0x1d78; 4 raw refs
.equ SPRITE_ATTR_FIELD1_OFF,        0x00000306  @ [gSpriteAttrBuf+0x306] sprite attr halfword 1; strh write in write_sprite_attr_record_entry; 56 raw refs
.equ SPRITE_ATTR_FIELD3_OFF,        0x0000030a  @ [gSpriteAttrBuf+0x30a] sprite attr halfword 3; strh write in write_sprite_attr_record_entry; 23 raw refs

@ =============================================================================
@ file 03 Seg-8 additions: slot active-bit masks + equip chain offsets + display seq offsets
@ =============================================================================
.equ SLOT_ACTIVE_BIT22_CLR,       0xffbfffff  @ AND mask clearing bit22 of zone slot word (chain-linked flag); tick_equip_chain_slot_ref_scan_seq asm 14365; 413 raw ROM refs
.equ SLOT_ACTIVE_BIT23_CLR,       0xff7fffff  @ AND mask clearing bit23 of zone slot word (chain-type flag); tick_equip_chain_slot_ref_scan_seq asm 14367; 188 raw ROM refs
.equ EQUIP_CHAIN_STEP_OFF,        0x00001d28  @ [gP1LifePoints+player*0x868+0x1d28] equip chain state step field; values: 0x6=activate, 0x9=ai_init, 0xb=ready, 0xc=finalize; 31 raw ROM refs
.equ EQUIP_CHAIN_ACTIVE_OFF,      0x00001d2c  @ [gP1LifePoints+player*0x868+0x1d2c] equip chain active player side flag; 0/1; 95 raw ROM refs
.equ SLOT_ACTIVE_BIT15_CLR,       0xffff7fff  @ AND mask clearing bit15 of zone slot display descriptor word; used in zone placement functions; 188 raw ROM refs
.equ SLOT_ACTIVE_BIT14_CLR,       0xffffbfff  @ AND mask clearing bit14 of zone slot display descriptor word; used alongside SLOT_ACTIVE_BIT15_CLR; 413 raw ROM refs
.equ SLOT_BITS14_15_CLR,          0xfffe7fff  @ AND mask clearing bits 14+15 simultaneously (=SLOT_ACTIVE_BIT14_CLR & SLOT_ACTIVE_BIT15_CLR); 6 raw ROM refs
.equ DISP_SEQ_STEP_LOCK_A_OFF,    0x0000080a  @ [gDuelDisplaySeqState+0x80a] secondary step lock A; cleared at step 2 in tick_zone_card_place_display_seq; 9 raw ROM refs
.equ DISP_SEQ_ALT_CTR_OFF,        0x0000080e  @ [gDuelDisplaySeqState+0x80e] step counter for alt zone-card-place and normal-summon sequences; 14 raw ROM refs
.equ DISP_SEQ_CARD_SET_CTR_OFF,   0x00000818  @ [gDuelDisplaySeqState+0x818] step counter for card-set display sequence; tick_zone_slot_card_set_display_seq; 26 raw ROM refs
.equ SLOT_BIT21_CLR,              0xffdfffff  @ AND mask clearing bit21 of zone slot word (equip-active bit); tick_zone_slot_card_set_display_seq asm 16670; 215 raw ROM refs

@ =============================================================================
@ file 03 Seg-9 additions: display context slot data mask
@ =============================================================================
.equ DISPLAY_CTX_SLOT_DATA_MASK,  0x00007fff  @ masks bit15 (player_id) from [gDuelDisplaySeqState+4] hword to extract slot_data field; write_zone_slot_display_args_by_state; 1 slot

@ =============================================================================
@ file 03 Seg-10 additions: zone slot chain-counter and bit20 clear masks
@ =============================================================================
.equ SLOT_CHAIN_CTR_CLR,          0xc03fffff  @ ~0x3fc00000; clears bits[29:22] chain-counter field in slot display-args word; place_card_to_zone_with_display_state; 1 slot
.equ SLOT_BIT20_CLR,              0xffefffff  @ ~0x00100000; clears bit20 of spell-trap zone slot entry word; place_card_to_zone_with_display_state; 1 slot

@ =============================================================================
@ file 04 Seg-1 additions: display mode variant / set-display state / equip main-phase / hand slot face-status
@ =============================================================================
.equ DISP_SET_VARIANT_OFF,        0x00001cfc  @ [gP1LifePoints+0x1cfc] display mode variant (1=A / 2=B); tick_set_display_mode_seq; asm/12:808 sprite_variant_offset; 19 raw refs
.equ SET_DISPLAY_STATE_SLOT_OFF,  0x00000894  @ [gP1LifePoints+0x894] set-mode display state slot; tick_set_display_mode_seq writes hword[gDuelDisplaySeqState+6]; 7 raw refs
.equ EQUIP_MAIN_PHASE_OFF,        0x00001d18  @ [gP1LifePoints+0x1d18] equip activation main-phase dispatch index; tick_equip_activation_dispatch_hub; asm/12:1490 main_phase_offset; 17 raw refs
.equ HAND_SLOT_FACE_ARRAY_OFF,    0x0000041a  @ gP1LifePoints+0x41a = gP1HandSlotArray+2 (0x0201c8fa): face-status byte-2 in hand slot entry (4B stride); tick_display_slot_flag_clear_seq ORs 0x10; 9 raw refs
.equ ALT_HAND_SLOT_FACE_ARRAY_OFF,0x000005d2  @ gP1LifePoints+0x5d2 = gP1AltHandSlotArray+2 (0x0201cab2): face-status byte-2 in alt-hand slot entry; symmetric; 3 raw refs

@ =============================================================================
@ file 04 Seg-4 additions: equip chain step base offset
@ =============================================================================
.equ EQUIP_CHAIN_STEP_BASE_OFF,     0x00001130  @ [gEquipChainSlotRefs+0x1130] equip chain refs step array base; tick_equip_chain_count_check_sequence passes to replace_equip_chain_slot_refs_by_match; 9 ROM refs; 1 Seg-4 slot

@ =============================================================================
@ file 04 Seg-7 additions: equip multi-slot control word offset
@ =============================================================================
.equ EQUIP_MULTI_SLOT_CTL_OFF,      0x00001ce0  @ [gP1LifePoints+0x1ce0] equip multi-slot selection control word; enqueue_equip_multi_slot_marker_sprite reads display flags r7; computed as 0xe7<<5; 1 raw ROM ref

@ =============================================================================
@ file 04 Seg-8a additions: equip chain slot refs list terminator sentinel
@ =============================================================================
.equ EQUIP_CHAIN_SENTINEL,          0xffff0000  @ gEquipChainSlotRefs list terminator sentinel; cmp rval, EQUIP_CHAIN_SENTINEL; beq exit loop; 3 pool refs in Seg-8a

@ =============================================================================
@ file 04 Seg-8b additions: equip target bitmap control word offset
@ =============================================================================
.equ EQUIP_BITMAP_CTRL_OFF,         0x000010d4  @ [gP1LifePoints+0x10d4] equip target bitmap control word; update_equip_target_bitmap_for_field writes combined sprite flags; 12 ROM refs

@ =============================================================================
@ file 04 Seg-10 additions: field copy count flag + equip zone effect attr OR mask
@ =============================================================================
.equ FIELD_COPY_COUNT_FLAG,          0x00010002  @ bit0=mode2,bit16=field_copy_exists; anded with count_field_copies_of_card return to detect duplicate presence; 740 raw refs
.equ EQUIP_ZONE_EFFECT_ATTR_OR,      0x1e501511  @ packed OR mask for find_effect_node_in_zone hit path; low16=0x1511 type; high16=0x1e50 mode; 1 pool ref; conf LOW

@ =============================================================================
@ file 05 Seg-2 additions: equip zone sprite x-position delta constants
@ Used by enqueue_monster_zone_equip_sprites_and_lp_counters to compute
@ sprite x-coordinates for equip zone rendering in monster zone row.
@ =============================================================================
.equ EQUIP_SPRITE_X_DELTA_A,   0xffffe730  @ neg x-position delta A for equip zone sprite in monster zone row; enqueue_monster_zone_equip_sprites_and_lp_counters; 3 raw ROM refs
.equ EQUIP_SPRITE_X_DELTA_B,   0xffffe32c  @ neg x-position delta B for equip zone sprite in monster zone row (player-stride variant); enqueue_monster_zone_equip_sprites_and_lp_counters; 1 raw ROM ref

@ =============================================================================
@ file 05 Seg-8 additions: equip slot card type field masks
@ Used in check_equip_slot_eligible_by_card_id_score (0x080517b4) type filter:
@ bits[11:6] of card[+2] halfword; (slot_word & 0xfc0) must be 0x180 or 0x1c0
@ =============================================================================
.equ SLOT_CARD_TYPE_MASK,       0x00000fc0  @ bits[11:6] type field in card[+2] halfword; lsls r1,#0xfc<<4=0xfc0; check_equip_slot_eligible_by_card_id_score inner filter; med-conf; 1 Seg-8 slot
.equ SLOT_CARD_TYPE_ELIGIBLE_A, 0x00000180  @ eligible slot type value A; lsls r0,#0xc0<<1=0x180; check_equip_slot_eligible_by_card_id_score; med-conf; 1 Seg-8 slot
.equ SLOT_CARD_TYPE_ELIGIBLE_B, 0x000001c0  @ eligible slot type value B; ELIGIBLE_A+0x40=0x1c0; check_equip_slot_eligible_by_card_id_score; med-conf; 1 Seg-8 slot

@ =============================================================================
@ file 06 Seg-2 additions: equip flag target ICID table offset
@ Source: asm/06_equip_eligibility_b.s, Seg-2 (check_equip_slot_eligible_by_card_specific_activation)
@ =============================================================================
.equ EQUIP_FLAG_TARGET_ICID_TABLE_OFF, 0x000010b0  @ gDuelFieldSlots+0x10b0: u16[] indexed by equip_slot[+0xa] (equip_flag); Roll Out! (0x1979) uses to resolve target card ICID; distinct from SLOT_FACE_STATUS_ARRAY_OFF=0x10b1 (byte array) by 1 byte; med-conf; 1 Seg-2 slot

@ =============================================================================
@ file 06 Seg-4 additions: equip activation step / trigger param / LP cost 5000 / equip zone sprite attr
@ Source: asm/06_equip_eligibility_b.s, Seg-4 (0x08055440..0x080565e8)
@ =============================================================================
.equ EQUIP_ACTIVATION_STEP_OFF, 0x000004ac  @ [gDuelPhaseFlags+0x4ac] equip activation state machine step counter; values 0/1/2 in tick_equip_activation_state_machine; 0xa/0xb in type8_entry wrapper; 4 Seg-4 slots; conf: high
.equ TRIGGER_OP_PARAM_107,      0x00000107  @ trigger_card_display_op31_if_not_active second arg; asm/06 line 6925; 1 Seg-4 slot; conf: med
.equ TRIGGER_OP_PARAM_139,      0x00000139  @ trigger_card_display_op31_if_not_active 2nd arg; file10 Seg-4 DAT_0807d1d8; state 0x7f of tick_equip_activation_display_state_machine; 28 ROM refs; conf: high
.equ TRIGGER_OP_PARAM_10D3,     0x000010d3  @ trigger_card_display_op31_if_not_active 2nd arg; file10 Seg-5a DAT_0807dc04; tick_equip_oam_activation_text_display; C5 grep=0 (new); conf: high
.equ invoke_effect_node_active_fn_ptr, 0x08090625  @ THUMB+1 ptr to invoke_effect_node_with_active_flag_3arg (fn at 0x08090624); ROM literal-pool immediate (not EWRAM slot); 3 cross-file occurrences asm/10; C5 grep=0 (new); conf: high
.equ LP_COST_5000,              0x00001388  @ get_card_lp_cost_by_id return 5000 LP; asm/06 line 5697; distinct from EQUIP_SLOT_CARD_ID_RANGE_MAX=0x1388 (card_id domain) and gap CID 0x1388 (score BST node); conf: high
.equ EQUIP_ZONE_SPRITE_ATTR,    0x00000fb6  @ enqueue_equip_zone_sprite_at_slot r2 arg to enqueue_sprite_attr_with_mode; 4022=0xfb6 sprite attr code; asm/06 line 6873; conf: high

@ Equip score literals (lookup_equip_card_score_by_card_id_and_player BST branch return values)
@ Mooyan Curry player 0/1 and A Rival Appears! player 1 scores:
.equ lookup_equip_score_mooyan_p0,        0x00000197  @ Mooyan Curry player 0 equip score; 1 Seg-4 slot
.equ lookup_equip_score_a_rival_appears_p1, 0x000001c7 @ A Rival Appears! player 1 equip score; 1 Seg-4 slot
.equ lookup_equip_score_mooyan_p1,        0x00000199  @ Mooyan Curry player 1 equip score; 1 Seg-4 slot
@ 22 neutral BST-branch score labels (0x1a5..0x1cf range):
.equ lookup_equip_score_b_0x1a5,          0x000001a5  @ BST branch score 0x1a5; 1 Seg-4 slot
.equ lookup_equip_score_b_0x1a7,          0x000001a7  @ BST branch score 0x1a7; 1 Seg-4 slot
.equ lookup_equip_score_b_0x1a9,          0x000001a9  @ BST branch score 0x1a9; 1 Seg-4 slot
.equ lookup_equip_score_b_0x1ab,          0x000001ab  @ BST branch score 0x1ab; 1 Seg-4 slot
.equ lookup_equip_score_b_0x1ad,          0x000001ad  @ BST branch score 0x1ad; 1 Seg-4 slot
.equ lookup_equip_score_b_0x1af,          0x000001af  @ BST branch score 0x1af; 1 Seg-4 slot
.equ lookup_equip_score_b_0x1b1,          0x000001b1  @ BST branch score 0x1b1; 1 Seg-4 slot
.equ lookup_equip_score_b_0x1b3,          0x000001b3  @ BST branch score 0x1b3; 1 Seg-4 slot
.equ lookup_equip_score_b_0x1b5,          0x000001b5  @ BST branch score 0x1b5; 1 Seg-4 slot
.equ lookup_equip_score_b_0x1b7,          0x000001b7  @ BST branch score 0x1b7; 1 Seg-4 slot
.equ lookup_equip_score_b_0x1b9,          0x000001b9  @ BST branch score 0x1b9; 1 Seg-4 slot
.equ lookup_equip_score_b_0x1bf,          0x000001bf  @ BST branch score 0x1bf; 1 Seg-4 slot
.equ lookup_equip_score_b_0x1c1,          0x000001c1  @ BST branch score 0x1c1; 1 Seg-4 slot
.equ lookup_equip_score_b_0x1c3,          0x000001c3  @ BST branch score 0x1c3; 1 Seg-4 slot
.equ lookup_equip_score_b_0x1c5,          0x000001c5  @ BST branch score 0x1c5; 1 Seg-4 slot
.equ lookup_equip_score_b_0x1c9,          0x000001c9  @ BST branch score 0x1c9; 1 Seg-4 slot
.equ lookup_equip_score_b_0x1cb,          0x000001cb  @ BST branch score 0x1cb; 1 Seg-4 slot
.equ lookup_equip_score_b_0x1cd,          0x000001cd  @ BST branch score 0x1cd; 1 Seg-4 slot
.equ lookup_equip_score_b_0x1cf,          0x000001cf  @ BST branch score 0x1cf; 1 Seg-4 slot

@ =============================================================================
@ file 06 Seg-5 additions: equip sprite card-data constant and activation score mode codes
@ Source: asm/06_equip_eligibility_b.s Seg-5 (0x080565e8..0x08057458)
@ =============================================================================
.equ EQUIP_SPRITE_CARD_DATA,    0x00001119  @ r2 arg to enqueue_sprite_attr_with_mode(mode=3) in enqueue_equip_card_sprite_mode3; fixed card-data field 0x1119; 1 Seg-5 slot; conf: high
.equ EQUIP_ACT_SCORE_MODE_103,  0x00000103  @ set_equip_activation_state_by_mode mode code 0x103; loaded into r8 via mov r8,r0 (.hword 0x4680) in dispatch_equip_activation_score_by_card_id; 1 Seg-5 slot; conf: med
.equ EQUIP_ACT_SCORE_MODE_117,  0x00000117  @ set_equip_activation_state_by_mode mode code 0x117; loaded into r8 via mov r8,r1 (.hword 0x4688) in dispatch_equip_activation_score_by_card_id 0x15cf/Second Goblin path; 1 Seg-5 slot; conf: med

@ =============================================================================
@ file 06 Seg-6 additions: equip activation auxiliary offset + equip zone sprite attr mode1
@ Source: asm/06_equip_eligibility_b.s Seg-6 (0x08057458..0x08058550)
@ =============================================================================
.equ EQUIP_ACTIVATION_AUX_OFF,      0x000004b4  @ [gDuelPhaseFlags+0x4b4] equip activation secondary counter; distinct from EQUIP_ACTIVATION_STEP_OFF=0x4ac; 8 Seg-6 slots in tick_equip_slot_score_fill_display_seq; conf: high
.equ EQUIP_ZONE_SPRITE_ATTR_MODE1,  0x0000152a  @ enqueue_equip_zone_sprite_mode1 r2 arg to enqueue_sprite_attr_with_mode; mode=1 sprite attr code 0x152a; sibling of EQUIP_ZONE_SPRITE_ATTR=0x0fb6 (mode=2); distinct from Swarm of Scarabs CID=0x152a (different domain); 1 Seg-6 slot; conf: high

@ =============================================================================
@ file 06 Seg-7 additions: equip active context slot pointer offset
@ Source: asm/06_equip_eligibility_b.s Seg-7 (0x08058550..0x08058cec)
@ =============================================================================
.equ EQUIP_ACTIVE_CTX_OFF,          0x00000484  @ [gDuelPhaseFlags+0x484] current equip activation context slot ptr; 46 ROM refs; asm/06 L12851 ACTIVATION_OFFSET=0x484; asm/09 L17878 ACTIVE_NODE_OFFSET=0x484; asm/10 L15465 SLOT_SNAPSHOT_OFFSET=0x484; conf: high

@ =============================================================================
@ file 06 Seg-8 additions: OP31 effect node count sub-op code
@ Source: asm/06_equip_eligibility_b.s Seg-8 (0x08058cec..0x08059de0)
@ =============================================================================
.equ OP31_EFFECT_NODE_COUNT_CODE,   0x0000013d  @ invoke_card_display_op_0x31_sub10 first arg (sub-op code 0x13d); tick_equip_effect_node_count_display_seq L14826; distinct from LP_ROW_OFF=0x13e; conf: high

@ =============================================================================
@ file 06 Seg-10 additions: zone summon eligibility value
@ Source: asm/06_equip_eligibility_b.s Seg-10 (0x0805b480..0x0805c2f0)
@ =============================================================================
.equ ZONE_STATUS_SUMMON_ELIGIBLE,  0x0000201c  @ slot[+2] & ZONE_STATUS_MASK(0x303e) == 0x201c tests summon-eligible zone status; check_card_normal/special_summon_eligible_full; conf: med

@ =============================================================================
@ file 07 Seg-5 additions: zone detail field bit-field mask
@ Source: asm/07_equip_effect_chain.s Seg-5 (0x0805fc94..0x08060898)
@ =============================================================================
.equ ZONE_DETAIL_FIELD_MASK_F88, 0x00f88000  @ slot[+0x14] bits[23:11] mask; used with 0x708000 (0xe1<<15) expected value in check_equip_slot_eligible_neo_daedalus_with_zone_field_guard; 1 Seg-5 slot DAT_08060264; conf: high

@ =============================================================================
@ file 07 Seg-8 additions: ATK threshold constant
@ Source: asm/07_equip_effect_chain.s Seg-8 (0x08061eb4..0x08062d28)
@ =============================================================================
.equ ATK_THRESHOLD_2999, 0x00000bb7  @ ATK threshold 2999; cmp halfword[+0x14] vs 0xbb7; bls->fail means ATK must be >2999 (>=3000) to pass; distinct from LP_COST_3000=0xbb8; 4 ROM refs (0x8062084/0x80a0db0/0x80bb1fc/0x89143ac); Seg-8 DWORD_08062084 in check_equip_slot_eligible_zone_type3c0_high_atk_field5; conf: high

@ =============================================================================
@ file 08 Seg-7 additions: LP row type8 all-slots mask
@ Source: asm/08_equip_oam_neodaed.s, Seg-7 (0x0806a118..0x0806ab0c)
@ =============================================================================
.equ LP_ROW_TYPE8_ALL_SLOTS_MASK, 0x0000ffff  @ r1 arg to set_lp_display_row_type8: all 5 equip slots selected; enqueue_lp_row_type8_if_equippable_slots_nonzero L14873; domain distinct from EQUIP_SLOT_SCORE_CAP=0xffff (equip score) / SLOT_CARD_EMPTY=0xffff (card sentinel) / OAM_ATTR0_HIDDEN=0xffff (OAM domain); 1 Seg-7 slot; conf: high

@ =============================================================================
@ file 08 Seg-10 additions: LP display seq progress offset + equip bitmap query key
@ Source: asm/08_equip_oam_neodaed.s, Seg-10 (0x0806d960..0x0806e76c)
@ tick_equip_lp_display_seq_with_prng + check_zone_tile_count_for_equip_bitmap_refresh
@ =============================================================================
.equ LP_DISPLAY_SEQ_PROGRESS_OFF, 0x00001d7a  @ [gDuelFieldSlots+player*0x868+0x1d7a] LP sequence progress halfword; tick_equip_lp_display_seq_with_prng state=0x7e: ldrh->cmp#0->beq exit; adjacent ACTIVATION_STATE_B_OFF=0x1d78; conf: high
.equ EQUIP_BITMAP_QUERY_KEY,      0x04000400  @ game-internal equip bitmap query key passed as r1 to query_equip_target_bitmap_default->update_equip_target_bitmap_for_field; 0x04000400 exceeds I/O range upper bound 0x040003FE (not a HW register); equip domain placed here; conf: high

@ =============================================================================
@ file 09 Seg-3 additions: equip zone field bitmask
@ Source: asm/09_equip_lp_display.s, Seg-3 (0x0807104c..0x080719fc)
@ =============================================================================
.equ EQUIP_ZONE_WORD_MASK,        0x00f0ffff  @ equip chain node zone_word bitmask; check_effect_slot_equip_zone_pattern ANDs zone_word[+0] with this mask, then compares result against 0x14c0 (equip zone type encoding 0xa6<<5); conf: high

@ =============================================================================
@ file 09 Seg-4b additions: LP delta constant
@ Source: asm/09_equip_lp_display.s, Seg-4b (0x08072404..0x08072d20)
@ =============================================================================
.equ LP_DELTA_6000,            0x00001770  @ fixed LP delta 6000 (decimal); dispatch_lp_delta_display_by_card_pair_diff asm/09 L8085: v==6 branch loads r2=0x1770=6000 LP delta and calls submit_lp_indicator_with_slot_xor_flag; domain distinct from MARSHMALLON_CID=0x1770 (card ID domain in card_info.inc); conf: high

@ =============================================================================
@ file 10 Seg-1 additions: card display op-id + equip paired-slot predicate
@ Source: asm/10_equip_effect_dispatch.s, Seg-1 (0x08079e60..0x0807ae84)
@ C5 grep 0x137 in constants/: 0 hits (0x137b EYE_OF_TRUTH_CID distinct); grep 0x181e: 0 hits
@ =============================================================================
.equ CARD_DISPLAY_OP_ID_137,   0x00000137  @ op-id argument to invoke_card_display_op_0x31_sub1; dispatch_equip_banisher_activation_by_state asm/10 L954-L955; Banisher activation display operation; conf: high
.equ EQUIP_PAIRED_SLOT_PRED,   0x0000181e  @ predicate/slot-type filter for count_equipped_paired_slots_for_player; tick_paired_slot_counter_update asm/10 L1391-L1392; encodes paired-slot type attribute; conf: med
.equ zone_query_hand_tag_12a1, 0x000012a1  @ zone query node-type tag for find_effect_node_in_zone (hand zone=0xb); tick_hand_effect_node_match_display_seq asm/10 L821; NOT PARASITE_PARACIDE_CID (semantic collision, different domain); conf: high

@ =============================================================================
@ file 10 Seg-6 additions: equip criteria field offsets (gDuelPhaseFlags domain)
@ Source: asm/10_equip_effect_dispatch.s, Seg-6 (0x0807f730..0x08080ba0)
@ C5 grep 0x59c/0x5a4/0x5ac/0xfffffa54 in constants/: 0 hits each
@ =============================================================================
.equ EQUIP_ZONE_ATTR_COMPOSITE_OFF,    0x0000059c  @ gDuelPhaseFlags+0x59c: composite zone+player attribute field; build_equip_criteria_for_target_slots loads before zone-attr check; x4 slots; conf: high
.equ EQUIP_CRITERIA_TARGETED_FLAG_OFF, 0x000005a4  @ gDuelPhaseFlags+0x5a4: targeted-card criteria flag in equip eligibility logic; check_equip_slot_eligible_with_criteria_and_target; x11 slots; conf: high
.equ EQUIP_CRITERIA_DISPLAY_ARR_OFF,   0x000005ac  @ gDuelPhaseFlags+0x5ac: criteria display code array base; fill_equip_criteria_display_code_array writes [base+i*4]; x9 slots; conf: high
.equ EQUIP_CRITERIA_ARR_NEG_OFF,       0xfffffa54  @ negated EQUIP_CRITERIA_DISPLAY_ARR_OFF (-0x5ac mod 2^32 = 0xfffffa54); find_first_equip_slot_criteria_by_state_code recovers gDuelPhaseFlags base via adds r1,r4,r0; x1 slot; conf: high

@ =============================================================================
@ file 10 Seg-7a additions: effect slot type mask + stack alloc + display op id
@ Source: asm/10_equip_effect_dispatch.s, Seg-7a (0x08080ba0..0x08081900)
@ C5 grep 0xffffc01f/0xfffffe00/0x00000119 in constants/: 0 hits each
@   (0xfffffe00 exists in oam_attr.inc as OAM_ATTR1_X_CLEAR but semantics differ: stack -0x200 vs OAM mask)
@   (0x00000119 exists in gba_mem.inc as RESULT_SCREEN_FONT_CTX_OFF but semantics differ: op sub-id vs struct off)
@ =============================================================================
.equ EFFECT_SLOT_TYPE_CLEAR_MASK, 0xffffc01f  @ AND mask clearing bits[13:5] of zone attr; assemble_effect_slot_attr_with_zone_lookup clears equip type field before ORing zone_type; x2 slots (c30/c94); conf: high
.equ STACK_ALLOC_NEG_512,         0xfffffe00  @ -0x200 used with add sp,r4 to allocate 512B stack frame in dispatch_equip_card_display_op_by_card_id (0x08080ea0); SP_FRAME=0x200 comment; conf: high
.equ EQUIP_DISP_OP_ID_0x119,      0x00000119  @ display op sub-id 0x119; trigger_card_display_op_0x119 asm/10 L16748; exceeds 8-bit immediate range; x2 slots (DAT_08081788/DAT_080818c4); conf: high

@ =============================================================================
@ file 10 Seg-8a additions: equip display fn-ptr constants + op param
@ Source: asm/10_equip_effect_dispatch.s, Seg-8a (0x08082290..0x08082b18)
@ C5 grep 0x080905e9/0x0805000d/0x000001a1 in constants/: 0 hits each
@ =============================================================================
.equ set_equip_activation_state_by_mode_alt_fn_ptr, 0x080905e9  @ THUMB+1 ptr to set_equip_activation_state_by_mode_alt (fn at 0x080905e8 PUSH b570 confirmed); 20 ROM refs; asm/10 Seg-8a x2 slots (DWORD_0808245c/080826cc); C5 grep=0 (new); conf: high
.equ check_equip_slot_eligible_by_card_id_and_prereqs_fn_ptr, 0x0805000d  @ THUMB+1 ptr to check_equip_slot_eligible_by_card_id_and_prereqs (fn at 0x0805000c naming-proposals.csv:1115 PUSH b570 confirmed); 114 ROM refs; asm/10 Seg-8a x1 slot (DWORD_080825a8); C5 grep=0 (new); conf: high
.equ EQUIP_DISPLAY_OP_PARAM_1A1,  0x000001a1  @ r2 arg to invoke_card_display_op_0x31_sub3_with_packed_params; sibling to EQUIP_ACT_SCORE_MODE_103(r0=0x103)+r1=0x1a0+r3=0x1a2 in tick_equip_activation_display_4state; 15 ROM refs; asm/10 L18252; C5 grep=0 (new); conf: med

@ =============================================================================
@ file 10 Seg-8b additions: ROM equip pair entry table base
@ Source: asm/10_equip_effect_dispatch.s, Seg-8b (0x08082b18..0x08083450)
@ C5 grep 0x09e3f140 in constants/: 0 hits
@ =============================================================================
.equ EQUIP_PAIR_ENTRY_TABLE_BASE, 0x09e3f140  @ ROM equip pair entry table base; enqueue_equip_slot_sprites_for_pair_loop loads r2=base, loop r6=0..2 reads [r2+r6*4]; 1 ROM ref (DAT_080833f8); C5 grep=0 (new); conf: high

@ =============================================================================
@ file 10 Seg-9 additions: equip LP activation display op params
@ Source: asm/10_equip_effect_dispatch.s, Seg-9 (0x08083450..0x08084318)
@ C5 grep verified: 0x00000109 / 0x00001d40 -> 0 hits each in constants/ before adding
@ =============================================================================
.equ INVOKE_OP31_SUB1_PARAM_109,  0x00000109  @ r0 arg to invoke_card_display_op_0x31_sub1; tick_equip_lamp_dream_zone_activation_3state state==10 non-confirm branch at 0x080837ca; distinct from TRIGGER_OP_PARAM_107(0x107); C5 grep=0 (new); conf: high

@ =============================================================================
@ file 10 Seg-10 additions: fn-ptr equates (THUMB+1)
@ Source: asm/10_equip_effect_dispatch.s, Seg-10 (0x08084318..0x080850d8)
@ C5 grep verified: 0x080557e1 / 0x080554c5 / 0x08054899 / 0x08084a99 -> 0 hits each in constants/ before adding
@ =============================================================================
.equ check_equip_slot_eligible_by_card_id_bst_special_cases_fn_ptr, 0x080557e1  @ THUMB+1 ptr to check_equip_slot_eligible_by_card_id_bst_special_cases (fn@0x080557e0 push f0b5 confirmed asm/06:5044); tick_equip_activation_display_seq_b state=0 fn-ptr mode_a; C5 grep=0 (new); conf: high
.equ check_equip_slot_eligible_by_cross_player_and_field6_zero_fn_ptr, 0x080554c5  @ THUMB+1 ptr to check_equip_slot_eligible_by_cross_player_and_field6_zero (fn@0x080554c4 push 30b5 confirmed asm/06:4532); tick_equip_activation_display_seq_b state=2 fn-ptr mode_b; C5 grep=0 (new); conf: high
.equ check_equip_slot_eligible_by_same_side_and_prereqs_fn_ptr, 0x08054899  @ THUMB+1 ptr to check_equip_slot_eligible_by_same_side_and_prereqs (fn@0x08054898 push 30b5 confirmed asm/06:2545+asm/07:19152); tick_equip_activation_display_seq_c state=2 dispatch fn-ptr; C5 grep=0 (new); conf: high
.equ check_equip_slot_target_not_blocked_fn_ptr, 0x08084a99  @ THUMB+1 ptr to check_equip_slot_target_not_blocked (fn@0x08084a98 push b570 confirmed byte-scan); BLK5 Ojama King sub-stubs pool@0x08084b60/bac/c10; C5 grep=0 (new); conf: high

@ =============================================================================
@ file 11 Seg-5 additions: effect handler table + equip candidate tables
@ Source: asm/11_effect_slot_puzzletext.s, Seg-5 [0x0808d7f4..0x0808e8fc)
@ C5 grep verified all values -> 0 hits before adding
@ =============================================================================
.equ gEffectHandlerTable,       0x09e5a128  @ ROM effect handler dispatch table; 0x132 entries x 8B; binary search in find_effect_record_index_by_id; fn_ptr at [+4] via invoke_r3; C5 grep=0 (new); conf: high
.equ gEquipCandidateScoreBase,  0x09e3f150  @ ROM equip candidate score table base; 5 words per player; scan_all_slots_for_max_equip_match inner scan; adjacent EQUIP_PAIR_ENTRY_TABLE_BASE+0x10; C5 grep=0 (new); conf: high
.equ gEquipCandidateInitBase,   0x09e3f164  @ ROM equip candidate init template; 10 words copied to sp+4 work buf in scan_all_slots_for_max_equip_match; C5 grep=0 (new); conf: high
@ =============================================================================
@ file 11 Seg-6 additions: equip chain node tag mask
@ Source: asm/11_effect_slot_puzzletext.s, Seg-6 [0x0808ea28..0x0808f7c0)
@ C5 grep verified value -> 0 hits before adding
@ =============================================================================
.equ EQUIP_NODE_TAG_MASK,       0x000fffff  @ chain node [+0] low-20-bit tag mask; ands r1,r0 before comparing zone11 tag; scan_chain_nodes_for_equip_zone_sprite + scan_chain_nodes_for_equip_zone11_sprite 2 slots; C5 grep=0 (new); conf: high
.equ SLOT_ACTIVE_CHECK_CODE,    0x0000104c  @ test_slot_has_active_card 3rd param (activation check code); scan_slots_activate_equip_by_effect_id + enqueue_equip_chain_sprites_for_zones; C5 grep=0 (new); conf: med

@ =============================================================================
@ file 11 Seg-7 additions: Sphinx activation template + effect node BST tables
@ Source: asm/11_effect_slot_puzzletext.s, Seg-7 [0x0808f7c0..0x08090a78)
@ C5 grep verified all values -> 0 hits before adding
@ =============================================================================
.equ SPHINX_ACTIVATION_INIT_TEMPLATE,   0x09e3f18c  @ 4-word init template; scan_card_placement_for_activation ldmia r0!,{r2,r3,r4} @ 0x0808fc84; raw=1 thumb=0 ROM refs; conf: high
.equ EFFECT_NODE_TABLE_TYPE0_BASE,      0x09e3f19c  @ effect node BST table type=0; 0x2a3 entries x 0xc stride; find_card_effect_node_entry; raw=1 thumb=0; conf: high
.equ EFFECT_NODE_TABLE_TYPE0_COUNT,     0x000002a3  @ entry count for EFFECT_NODE_TABLE_TYPE0_BASE; conf: high
.equ EFFECT_NODE_TABLE_TYPE1_BASE,      0x09e430fc  @ effect node BST table type=1; 0x187 entries; conf: high
.equ EFFECT_NODE_TABLE_TYPE1_COUNT,     0x00000187  @ entry count for EFFECT_NODE_TABLE_TYPE1_BASE; conf: high
.equ EFFECT_NODE_TABLE_TYPE2_BASE,      0x09e455bc  @ effect node BST table type=2; 0x8e entries; conf: high
.equ EFFECT_NODE_TABLE_TYPE3_BASE,      0x09e46324  @ effect node BST table type=3; 0xb7 entries; conf: high

@ =============================================================================
@ file 11 Seg-9 additions: equip activation count saturation cap
@ Source: asm/11_effect_slot_puzzletext.s, Seg-9 [0x08091888..0x08093598)
@ C5 grep verified: 0 hits in constants/ (domain distinct from LP_ROW_TYPE8_ALL_SLOTS_MASK/EQUIP_SLOT_SCORE_CAP/SLOT_CARD_EMPTY/OAM_ATTR0_HIDDEN which all share value 0xffff)
@ =============================================================================
.equ EQUIP_ACTIVATION_CNT_CAP, 0x0000ffff  @ gEquipChainSlotRefs+0x9c activation count saturation cap; flush_field_spell_equip_slot_sprites; domain distinct from score/LP/card-sentinel/OAM constants sharing 0xffff; C5 grep=0; conf: high

@ =============================================================================
@ file 12 Seg-1 additions: duel-phase sprite attr codes + LP timer uninit guard
@ Source: asm/12_equip_activation_scan.s, Seg-1 [0x080941c4..0x08094f20)
@ C5 grep verified: 0x800b/0x8023/0x8006/0x8007/0x8005 -> 0 hits before adding
@   0x8008 has 1 hit (CARD_DESC_RENDER_PARAM in card_info.inc:60, jp-glyph-layer domain);
@   this domain = sprite OAM attr queue -> domain-distinct new constant per C5 policy.
@   0xffff has 5 hits (OAM_ATTR0_HIDDEN/SLOT_CARD_EMPTY/EQUIP_SLOT_SCORE_CAP/
@   LP_ROW_TYPE8_ALL_SLOTS_MASK/EQUIP_ACTIVATION_CNT_CAP); LP timer guard domain distinct.
@ =============================================================================
.equ SPRITE_ATTR_DUEL_PHASE_P2,   0x0000800b  @ enqueue_duel_phase_sprite_by_side: P2-side duel phase sprite attr code (player_id!=0); companion P1 code = 0x000b; 2 ROM refs; C5 grep=0; conf: high
.equ SPRITE_ATTR_DUEL_PHASE_P2_B, 0x00008023  @ init_duel_phase_display_flag_with_sprite: P2 attr type 0x8023; companion P1 = 0x0023; 6 ROM refs; C5 grep=0; conf: high
.equ SPRITE_ATTR_SPELL_8006,      0x00008006  @ process_card_play_ok_sequence: spell phase enqueue_sprite_attr_record arg; 6 ROM refs; C5 grep=0; conf: high
.equ SPRITE_ATTR_TRAP_8007,       0x00008007  @ process_card_play_ok_sequence: trap phase sprite attr; 5 ROM refs; C5 grep=0; conf: high
.equ SPRITE_ATTR_MONSTER_8008,    0x00008008  @ process_card_play_ok_sequence: monster phase sprite attr; existing CARD_DESC_RENDER_PARAM=0x8008 (card_info.inc:60, jp-glyph-layer domain) is domain-distinct; 145 ROM refs; C5 domain-exception; conf: high
.equ SPRITE_ATTR_ALT_8005,        0x00008005  @ process_card_play_ok_sequence: P2==0 fallback sprite attr; 5 ROM refs; C5 grep=0; conf: high
.equ UNINIT_GUARD_FFFF,           0x0000ffff  @ enqueue_duel_phase_sprite_by_side: [gP1LifePoints+P1LP_BACKUP_DST_OFF(0x1cf0)]==0xffff guards against double-init; LP timer guard domain distinct from OAM/card-slot/score/row-mask/counter-cap constants at 0xffff; C5 5-hit domain-exception; conf: high


@ =============================================================================
@ file 12 Seg-2 additions: sprite attr row packing masks + dispatch table address
@ Source: asm/12_equip_activation_scan.s, Seg-2 [0x08094f20..0x08095ba8)
@ C5 grep verified: SPRITE_HIGH_HALF_MASK 1 hit (EQUIP_CHAIN_SENTINEL) domain-distinct;
@   SPRITE_LOW_HALF_MASK 6 hits all domain-distinct; SPRITE_ROW_BITS18_15_CLEAR_MASK/SPRITE_ROW_DISPATCH_TABLE 0 hits
@ =============================================================================
@ =============================================================================
@ file 12 Seg-3 additions: zone phase / activation entry struct fields
@ Source: asm/12_equip_activation_scan.s, Seg-3 [0x08095ba8..0x08096a4c)
@ C5 grep verified: ZONE_PHASE_STATUS_OFF/ZONE_EVAL_PHASE_CODE_OFF/ACTIVATION_ENTRY_PTR_OFF = 0 hits;
@   ACTIVATION_ENTRY_CLR_BITS_11_6 1 hit OAM domain-distinct;
@   ACTIVATION_ENTRY_CLR_BITS_14_6 2 hits (slot_field_scan/scrollbar) domain-distinct;
@ =============================================================================
@ gDuelFieldSlots-relative offsets
.equ ZONE_EVAL_PHASE_CODE_OFF,   0x00001bd4  @ [gDuelFieldSlots+0x1bd4] zone_phase_code; values 2/3/4 -> three dispatch paths (field-spell/equip/pass) in eval_spell_activation_flags_by_zone; 3 ROM refs; C5 grep=0; conf: high
.equ ZONE_PHASE_STATUS_OFF,      0x00001c58  @ [gDuelFieldSlots+0x1c58] zone phase status code; written 0x10/0x17/5/0xc/0xf/6 by eval_spell_activation_flags_by_zone (different zone_phase paths); read by Seg-4+ callers; 8 ROM refs; C5 grep=0; conf: high
@ Activation entry struct bitmask constants (equip activation entry [+2]/[+4] halfword fields)
.equ ACTIVATION_ENTRY_CLR_BITS_11_6, 0xfffff03f  @ ands mask clearing bits[11:6] of activation entry halfword at struct+2; setup_equip_slot_activation_entry / _alt; domain = equip activation entry struct (distinct from OAM_ATTR2_CLR_BITS_11_6); 14 ROM refs; conf: high
.equ ACTIVATION_ENTRY_CLR_BITS_14_6, 0xffff803f  @ ands mask clearing bits[14:6] of activation entry halfword at struct+4; setup_equip_slot_activation_entry / _alt; domain = equip activation entry struct (distinct from SCROLLBAR_CLEAR_BITS_14_6 and slot_field_mask_ffff803f); 37 ROM refs; conf: high
@ gP1LifePoints-relative offset
.equ ACTIVATION_ENTRY_PTR_OFF,   0x00001d7c  @ [gP1LifePoints+0x1d7c] zone_eval_fn callback pointer; write_card_display_ctx_fields writes 0; init_zone_activation_display_fields stores zone_eval_fn; init_zone_activation_display_state_p1_entry stores zone_or_card_param; 9 ROM refs; C5 grep=0; conf: high

.equ SPRITE_HIGH_HALF_MASK,      0xffff0000  @ pack_sprite_row_attr_words: ands r1,r4 clears low 16 bits of sprite attr word before ORing y-coord (packing domain); domain-distinct from EQUIP_CHAIN_SENTINEL=0xffff0000 (list terminator for gEquipChainSlotRefs); 2 ROM refs; conf: high
.equ SPRITE_LOW_HALF_MASK,       0x0000ffff  @ pack_sprite_row_attr_words: ands r1,r5 clears high 16 bits of sprite attr word; sprite attr low-halfword mask; 6 existing hits all domain-distinct (SLOT_CARD_EMPTY/LP_ROW_TYPE8_ALL_SLOTS_MASK/EQUIP_ACTIVATION_CNT_CAP/UNINIT_GUARD_FFFF/OAM_ATTR0_HIDDEN/EQUIP_SLOT_SCORE_CAP); domain-exception; 2 ROM refs; conf: high
.equ SPRITE_ROW_BITS18_15_CLEAR_MASK, 0xfff87fff  @ dispatch_sprite_row_write_by_type caseD_2: ands r0,r3 clears bits[18:15] of sprite row word before ORing new direction field ((new_dir&0xf)<<15); 2 ROM refs; C5 grep=0; conf: high
.equ SPRITE_ROW_DISPATCH_TABLE,  0x080953dc  @ dispatch_sprite_row_write_by_type: 30-entry switch table (2 case targets: 0x08095454/0x0809548e); DAT_080953d8 holds address; dispatch via 0x4687 mov pc,r7; 1 ROM ref; C5 grep=0; conf: high

@ =============================================================================
@ file 12 Seg-4 additions: equip chain cancel field + handler table ROM constants
@ Source: asm/12_equip_activation_scan.s, Seg-4 [0x08096a4c..0x08097828)
@ C5 grep verified: 0 hits each before adding
@ =============================================================================
.equ EQUIP_CHAIN_CANCEL_OFF,     0x00001d30  @ [gP1LifePoints+player*0x868+0x1d30] equip chain cancel/deactivation trigger field; enqueue_frozen_soul_zone_sprite_or_default writes 1 to [+0x1d30] on frozen_soul found path; adjacent to EQUIP_CHAIN_STEP_OFF(0x1d28)+8; 14 ROM refs; C5 grep=0; conf: high
.equ EQUIP_ACTIVATION_HANDLER_TABLE, 0x09e47560  @ ROM equip activation handler dispatch table base; 18 entries x 0x10B stride; fields [+0x0]=card_type, [+0x4]=param, [+0x8]=fn_activate+1(THUMB), [+0xc]=fn_id_lookup+1(THUMB); scan_card_type_effect_handler_table + get_equip_handler_card_type/param; 5 ROM refs; C5 grep=0; conf: high
.equ APPLY_EQUIP_ACT_ID_LOOKUP_TYPE_A_THUMB, 0x08097025  @ THUMB+1 fn-ptr to apply_equip_activation_with_id_lookup_type_a (fn@0x08097024 push{lr} confirmed); check_equip_handler_uses_fixed_activation: table[r0*0x10+0xc] compared vs this; eors/rsbs/orrs/lsrs#0x1f pattern = equals-0 test; returns 0 if handler==this (uses id_lookup), 1 otherwise (uses fixed/non-id-lookup); 6 ROM refs; C5 grep=0; conf: high

@ =============================================================================
@ file 12 Seg-6 additions: activation display phases and card predicates
@ Source: doc/dev/refine/F12-Seg-6.proposal.md (review PASS)
@ =============================================================================
.equ EQUIP_CHAIN_STEP_FROM_FIELD_OFF, 0x00001cf8  @ gDuelFieldSlots+0x1cf8 = gP1LifePoints+EQUIP_CHAIN_STEP_OFF; equip display step word.
.equ EQUIP_CHAIN_ACTIVE_FROM_FIELD_OFF, 0x00001cfc  @ gDuelFieldSlots+0x1cfc = gP1LifePoints+EQUIP_CHAIN_ACTIVE_OFF; equip activation phase word.
.equ EQUIP_ACTIVATION_PACKED_TYPE18, 0x24200000  @ Packed activation: type 18 in bits 30:25 plus bit21; record +2 bits 11:6 = 18, +3 bits 5:4 = 1.
.equ EQUIP_ACTIVATION_PACKED_TYPE20, 0x28200000  @ Packed activation: type 20 in bits 30:25 plus bit21; record +2 bits 11:6 = 20, +3 bits 5:4 = 1.
.equ CHECK_CARD_ID_IS_NORMAL_SUMMON_TYPE_THUMB, 0x0804b165  @ check_card_id_is_normal_summon_type+1; THUMB predicate for count_monster_slots_by_fnptr.

@ =============================================================================
@ file 12 Seg-7 additions: equip field, slot, and spell display phases
@ Source: doc/dev/refine/F12-Seg-7.proposal.md (review PASS)
@ =============================================================================
.equ EQUIP_PAYLOAD_LOW9_MASK, 0x000001ff  @ Low 9-bit entity field of packed equip activation extra_payload; read context[+0xc] before packing.
.equ EQUIP_PAYLOAD_CLEAR_LOW9_MASK, 0xfffffe00  @ Clear low 9 bits of packed equip activation extra_payload before inserting context[+0xc] low bits.
.equ EQUIP_ACTIVATION_PACKED_TYPE21, 0x2a200000  @ Packed activation: type 21 in bits 30:25 plus bit21; record +2 bits 11:6 = 21, +3 bits 5:4 = 1.

@ =============================================================================
@ file 12 Seg-8 additions: paired equip eligibility display
@ Source: doc/dev/refine/F12-Seg-8.proposal.md (review PASS)
@ =============================================================================
.equ EQUIP_ACTIVATION_PACKED_TYPE22, 0x2c200000  @ Packed activation: type 22 in bits 30:25 plus bit21; record +2 bits 11:6 = 22, +3 bits 5:4 = 1.

@ =============================================================================
@ file 12 Seg-9 additions: equip display state and phase dispatch
@ Source: doc/dev/refine/F12-Seg-9.proposal.md (review PASS)
@ =============================================================================
.equ TRIGGER_OP_PARAM_133, 0x00000133  @ Second argument to trigger_card_display_op31_if_not_active; forwarded as dispatch op31 parameter.
.equ EQUIP_PHASE_DISPLAY_STATE_OFF, 0x00001d94  @ Byte offset from gP1LifePoints to the outer equip display state word; distinct from step and active phase.

@ =============================================================================
@ file 12 Seg-10 additions: equip activation scans and candidate tables
@ Source: doc/dev/refine/F12-Seg-10.proposal.md (review PASS)
@ =============================================================================
.equ EQUIP_ACTIVATION_SCAN_CURSOR_OFF, 0x00001d24  @ Byte offset from gP1LifePoints to the shared u32 activation scan cursor.
.equ EQUIP_ACTIVATION_CID_U16_MASK, 0x0000ffff  @ Keep the input CID low16 before OR into packed activation attributes; not an empty-slot sentinel.
.equ DD_SCOUT_PLANE_SLOT_MATCH_MASK, 0x00301fff  @ Keep slot CID bits12:0 and flags21:20 for equality with DD_SCOUT_PLANE_CID.
.equ EQUIP_SCAN_CID_TABLE_NEG_BASE, 0xffffe82e  @ u32 negative CID base -0x17d2; add to CID before the nine-entry switch bounds check.

@ F13-Seg-1: reviewed literal values and RAM timer address.
@ Display op0x31 parameter, forwarded from r1 by trigger_card_display_op31_if_not_active.
.equ CARD_DISPLAY_OP31_PARAM_0135, 0x00000135

@ =============================================================================
@ file 13 Seg-2 additions: equip activation subphase dispatcher and card-array scans
@ Source: doc/dev/refine/F13-Seg-2.proposal.md (review PASS)
@ =============================================================================
.equ EQUIP_ACTIVATION_SAVED_PHASE_OFF, 0x00001cf8  @ Byte offset from gP1LifePoints to saved activation phase; copied from LP+0x1cf4.
.equ EQUIP_ACTIVATION_SUBPHASE_OFF, 0x00001d34  @ Byte offset from gP1LifePoints to the u32 activation subphase counter.
.equ CARD_WORD_CID_AND_BIT21_MASK, 0x00201fff  @ Keep card-word CID bits 0..12 and exclusion bit 21 for exact CID comparisons.
.equ EQUIP_ACTIVATION_CARD_ARRAY_ATTR_PREFIX, 0x044e0000  @ Packed activation prefix: bits 16..20=14 and bits 21..26=34; player and CID supplied separately.
.equ DIMENSIONHOLE_PACKED_ACTIVATION_ATTR, 0x0450140c  @ Packed activation word 0x0450140c: Dimensionhole CID 0x140c, upper half 0x0450; player bit supplied separately.
.equ LAST_TURN_SETUP_EXTRA_WORD, 0x151e0000  @ Setup extra word: low16=0, high16=Last Turn CID; callee stores halves at context+4 and +6.
.equ EQUIP_CHAIN_PAIR_MISSING, 0x0000ffff  @ Missing player/slot pair returned as 0xffff by find_equip_chain_pair_across_field.

@ =============================================================================
@ file 13 Seg-3 additions: equip activation display phase and callback tables
@ Source: doc/dev/refine/F13-Seg-3.proposal.md (review PASS)
@ =============================================================================
.equ CHECK_SLOT_EQUIPPABLE_FOR_ACTIVE_PLAYER_THUMB_PTR, 0x0809f945  @ THUMB callback value check_slot_equippable_for_active_player+1.
.equ CHECK_SLOT_EFFECT_VALID_FOR_ACTIVE_PLAYER_THUMB_PTR, 0x0809f98d  @ THUMB callback value check_slot_effect_valid_for_active_player+1.
.equ EQUIP_PHASE_FRAME_ALLOC_NEG_0X298, 0xfffffd68  @ Signed -0x298 used by add sp in run_equip_activation_display_phase_by_state_code.
.equ FIELD_SPELL_TO_ZONE_COUNT_DELTA_NEG_0X100, 0xffffff00  @ Signed -0x100 converts gDuelFieldSpellZoneBase to the per-player zone-count base.

@ =============================================================================
@ file 13 Seg-4 additions: equip reroll display fields and prompt
@ Source: doc/dev/refine/F13-Seg-4.proposal.md (review PASS)
@ =============================================================================
.equ GAME_STR_PERFORM_COIN_TOSS_AGAIN_ID, 0x0000011f  @ Game string 287: Perform coin toss again?.
.equ EQUIP_CONTEXT_PLAYER_OFF, 0x00001d8c  @ gP1LifePoints-relative equip context player field.
.equ EQUIP_REROLL_SPRITE_PARAM_OFF, 0x00001d98  @ gP1LifePoints-relative coin/dice sprite parameter hword.
.equ EQUIP_REROLL_COUNT_TARGET_OFF, 0x00001d9a  @ gP1LifePoints-relative packed reroll count/target hword.

@ =============================================================================
@ file 13 Seg-5 additions: equip-card message and row-display state
@ Source: doc/dev/refine/F13-Seg-5.proposal.md (review EXPANDED_IMPLEMENTATION_PASS)
@ =============================================================================
.equ EQUIP_CARD_MESSAGE_FRAME_NEG, 0xfffffcf0  @ Signed -0x310 stack-frame adjustment in tick_equip_card_message_by_id.
.equ EQUIP_CARD_MESSAGE_FORMAT_ID_129, 0x00000129  @ Game-text format ID passed to format_game_text_with_int_arg.
.equ EQUIP_CARD_DISPLAY_SUB_ID_141, 0x00000141  @ Card-display sub-ID passed to trigger_card_display_op31_if_not_active.
.equ LP_EQUIP_ROW_ACTIVE_OFF, 0x00001d88  @ gP1LifePoints-relative equip-row active flag.
.equ LP_EQUIP_ROW_TYPE_OFF, 0x00001d90  @ gP1LifePoints-relative equip-row type/state selector.

@ =============================================================================
@ file 13 Seg-6 additions: equip-target selection and display state
@ Source: doc/dev/refine/F13-Seg-6.proposal.md (review PASS)
@ =============================================================================
.equ EQUIP_DISPLAY_HANDLER_SUCCESS_OP31_SUB, 0x00000121
.equ EQUIP_TARGET_SELECTION_DELAY_OFF, 0x00001d9e
.equ EQUIP_LP_ACTIV_BITMAP_FROM_FIELD_SLOTS_OFF, 0x00001d10

@ =============================================================================
@ file 13 Seg-7 additions: equip-score display and activation masks
@ Source: doc/dev/refine/F13-Seg-7.proposal.md (review PASS)
@ =============================================================================
.equ EQUIP_SCORE_DISPLAY_SLOT_12D, 0x0000012d
.equ EQUIP_SCORE_DISPLAY_FIELD_12F, 0x0000012f
.equ EQUIP_ACTIVATION_CARD_ID_MASK, 0x00007fff
.equ EQUIP_ACTIVATION_CARD_ID_CLEAR_MASK, 0xff8000ff

@ =============================================================================
@ file 13 Seg-8 addition: equip placement card-ID range lower bound
@ Source: doc/dev/refine/F13-Seg-8.proposal.md (review PASS)
@ =============================================================================
.equ EQUIP_SLOT_CARD_ID_RANGE_MIN,         0x00001386

@ =============================================================================
@ file 14 Seg-1 additions: equip selection display and slot-array offsets
@ Source: doc/dev/refine/F14-Seg-1.proposal.md (review PASS)
@ =============================================================================
.equ EQUIP_CRITERIA_DISPLAY_THIRD_OFF, 0x000005b4
.equ EQUIP_SELECTED_SLOT_ARRAY_OFF,    0x000005c4

@ =============================================================================
@ file 14 Seg-2 additions: mode-1 equip-state masks
@ Source: doc/dev/refine/F14-Seg-2.proposal.md (review PASS)
@ =============================================================================
.equ EQUIP_STATE_CLEAR_BITS_8_1_MASK,  0xfffffe01
.equ EQUIP_STATE_CLEAR_BITS_16_9_MASK, 0xfffe01ff

@ file 14 Seg-3: Harpies' Hunting Ground equip activation attributes
.equ HARPIES_HUNTING_GROUND_EQUIP_ATTR_FLAGGED, 0x012a183f
.equ HARPIES_HUNTING_GROUND_EQUIP_ATTR_BASE,    0x002a183f

@ =============================================================================
@ file 14 Seg-4 additions: equip activation masks and score thresholds
@ Source: doc/dev/refine/F14-Seg-4.proposal.md (review PASS)
@ =============================================================================
.equ EQUIP_STATE_CLEAR_BITS_8_6_MASK,            0xfffffe3f
.equ EQUIP_SLOT_SCORE_FIELD5_HIGH,               0x00000834
.equ EQUIP_SCORE_THRESHOLD_1500,                 0x000005dc
.equ EQUIP_SCORE_THRESHOLD_999,                  0x000003e7
.equ EQUIP_SCORE_THRESHOLD_1699,                 0x000006a3
.equ EQUIP_ACTIVATION_LP_THRESHOLD_3999,         0x00000f9f
.equ EQUIP_ACTIVATION_SCORE_RANGE_NEG_1101,      0xfffffbb3
.equ EQUIP_ACTIVATION_SCORE_RANGE_WIDTH_798,     0x0000031e
@ file 14 Seg-6 score scan ceiling.
.equ ZONE_SCORE_CEILING_99999, 0x0001869f
@ =============================================================================
@ file 14 Seg-7 equip score deltas and thresholds
@ Source: doc/dev/refine/F14-Seg-7.proposal.md (review PASS)
@ =============================================================================
.equ SCORE_DELTA_NEG_1000,                        0xfffffc18  @ signed score -1000
.equ SCORE_DELTA_NEG_1001,                        0xfffffc17  @ signed score -1001
.equ ZONE_SCORE_THRESHOLD_898,                    0x00000382  @ zone score threshold 898
.equ ZONE_SCORE_THRESHOLD_299,                    0x0000012b  @ zone score threshold 299
@ =============================================================================
@ file 14 Seg-8 placement and zone-score constants
@ Source: doc/dev/refine/F14-Seg-8.proposal.md (review PASS)
@ =============================================================================
.equ FIELD_PLACEMENT_SCORE_SENTINEL_NEG_65536,       0xffff0000  @ signed placement score -65536
.equ SLOT_CARD_SET_CODE_CLEAR_MASK,                  0xffffe000  @ clear low 13-bit slot CID/set-code field
.equ ZONE_SCORE_THRESHOLD_899,                       0x00000383  @ zone score threshold 899
@ =============================================================================
@ file 14 Seg-9 normal-summon response constants
@ Source: doc/dev/refine/F14-Seg-9.proposal.md (review PASS)
@ =============================================================================
.equ SCORE_DIFFERENCE_THRESHOLD_1499,                0x000005db
.equ TARGET_SCORE_THRESHOLD_1799,                    0x00000707
.equ SCORE_DELTA_NEG_4000,                           0xfffff060
.equ EQUIP_ELIGIBILITY_LP_THRESHOLD_2500, 0x000009c4
.equ RESPONSE_OPPONENT_LP_THRESHOLD_2900, 0x00000b54
.equ VIJA_INTRO_WIN0H_BOUNDS, 0x000028f0
.equ VIJA_INTRO_AOB_PACKED_INIT, 0x01c00003
.equ BGR555_WHITE, 0x00007fff
.equ LARGE_CARD_DISPLAY_ZONE13_MODE_BASE, 0x0000401a
.equ AOB_MODE_TILE_BASE_512_PAL5, 0x02000005
.equ NIBBLE_PAIR_MASK_0F0F, 0x00000f0f
.equ AOB_POS_X124_Y56, 0x0038007c
.equ AOB_POS_X124_Y88, 0x0058007c
.equ AOB_MODE_TILE_BASE_512_PAL2, 0x02000002
.equ AOB_MODE_TILE_BASE_512_PAL3, 0x02000003
.equ ZONE_DISPLAY_PACKED_BYTE_CLEAR_MASK, 0xfffff807
.equ ZONE_DISPLAY_SUBPHASE_CLEAR_MASK, 0xfff807ff
.equ AOB_MODE_TILE_BASE_128_PAL2, 0x00800002
.equ AOB_MODE_TILE_BASE_528_PAL3, 0x02100003
.equ DUEL_ZONE_ACTIVATION_LOW11_MASK, 0x000007ff
.equ DUEL_CHAIN_RENDER_MASK_LOW14, 0x00003fff
.equ UI_SLOT_REF_SUBINDEX_CLEAR_MASK, 0xffffc03f
.equ FIELD_SLOT_OAM_FLAG1_GATE_OFF, 0x00001cd0
.equ OAM_ATTR2_TILE_FB_PAL7, 0x000070fb
.equ OAM_ATTR2_TILE_FC_PAL7, 0x000070fc
.equ OAM_ATTR2_TILE_FD_PAL7, 0x000070fd
.equ DUEL_ACTION_LABEL_ES_JA_DELTA_0960, 0x0003aa7e
.equ DUEL_ACTION_LABEL_ES_JA_DELTA_0476_0477, 0x0003aaa8
.equ DUEL_ACTION_LABEL_ES_JA_DELTA_0478, 0x0003aaac
.equ DUEL_ACTION_LABEL_ES_JA_DELTA_0479, 0x0003aaae
.equ DUEL_ACTION_LABEL_ES_JA_DELTA_0480_0481_0483_0485, 0x0003aab2
.equ DUEL_ACTION_LABEL_ES_JA_DELTA_0482_0484, 0x0003aab4
.equ DUEL_ACTION_LABEL_ES_JA_DELTA_0487, 0x0003aab8
.equ DUEL_ACTION_LABEL_ES_JA_DELTA_0491, 0x0003aac4
.equ ZONE_COORD_X_NEG24_U16, 0x0000ffe8
.equ DUEL_ZONE_ACTIVE_HIGH_COUNT_ATTR2, 0x00000cc4
.equ FIELD_CARD_GAUGE_MIDDLE_ATTR2, 0x000001a1
.equ FIELD_BACKGROUND_WIN_V_BOUNDS, 0x00001878
.equ FIELD_BACKGROUND_WININ_FLAGS, 0x00003f1f
.equ FIELD_BACKGROUND_WIN_H_BOUNDS, 0x000050c8
.equ FIELD_BACKGROUND_WIN_H_COLLAPSED, 0x00008c8c
.equ CARD_NAME_BG_FIRST_TILE, 0x00000147
.equ DUEL_HUD_AUX_BG_FIRST_TILE, 0x0000018d
.equ DUEL_TIMER_FRAME_ATTR2, 0x0000049a
.equ DUEL_PLAYER_COUNT_LABEL_ATTR2, 0x0000049e
.equ DUEL_HUD_BG_MAP_DIMENSIONS, 0x0000141e
.equ CARD_DESCRIPTION_WININ_FLAGS, 0x00002f3f
.equ CARD_DESCRIPTION_WIN0H_BOUNDS, 0x00004ccc
.equ OAM_PACKED_TALL_16X32_ATTR, 0x00008080
.equ DUEL_TIMER_UPPER_FRAME_POS, 0x00190028
.equ DUEL_TIMER_LOWER_FRAME_POS, 0x00660028
.equ BG_TILE_PALETTE15_EXTENDED_BITS, 0xfffff000
.equ CARD_LEVEL_PREFIX_BG_TILE, 0x000001b3
.equ CARD_EFFECT_COUNTER_PREFIX_BG_TILE, 0x000001b5
.equ CARD_LEVEL_INCREASED_DIGIT_BG_BASE, 0x000001b7
.equ CARD_LEVEL_DECREASED_DIGIT_BG_BASE, 0x000001c1
.equ GAME_STR_FUSION_DECK_PLAYER0_ID, 0x000003ea
.equ GAME_STR_GRAVEYARD_PLAYER0_ID, 0x000003ee
.equ DUEL_FIELD_DETAIL_CACHE_INVALID, 0x0000ffff
.equ CARD_NAME_SHADOW_PARAM_HIGH16, 0x0c070000
.equ GAME_STR_YOUR_FUSION_DECK_ID, 0x00000246
.equ GAME_STR_OPPONENT_FUSION_DECK_ID, 0x00000247
.equ GAME_STR_CONFIRM_ID, 0x0000024e
.equ GAME_STR_SELECT_CARD_ID, 0x0000024f
.equ GAME_STR_SELECT_UP_TO_N_CARDS_ID, 0x00000251
.equ DUEL_FIELD_BG0_CONTROL_INIT, 0x00001f08
.equ DUEL_FIELD_BG3_CONTROL_INIT, 0x00001c0b
.equ DUEL_CTX_LIST_CALLBACK_INDEX_OFF, 0x00002f4c
.equ DUEL_CTX_LIST_STEP_OFF, 0x00002f4d
.equ DUEL_CTX_LIST_TARGET_CONTROL_OFF, 0x00002f50
.equ DUEL_CTX_LIST_CONTROL_2F53_OFF, 0x00002f53
.equ DUEL_CTX_LIST_CONTROL_2F54_OFF, 0x00002f54
.equ DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF, 0x00002f57
.equ DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF, 0x00002f58
.equ DUEL_CTX_LIST_WORK_BYTES, 0x00002f5c
.equ DUEL_CTX_LIST_TARGET_CODE_CLEAR_MASK, 0xffe01fff
.equ DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK, 0xffffe01f
.equ OAM_SORT_STACK_FRAME_NEG, 0xfffffa00
.equ COMPARE_ZONE_OAM_ENTRY_BY_PRIORITY_THUMB_PTR, 0x080cc5f5
.equ DUEL_CTX_LIST_STYLE_SELECTOR_PACKED_OFF, 0x00002f52
.equ DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF, 0x00002f56
.equ DUEL_CTX_LIST_AUX_ICON_SELECTIONS_OFF, 0x00002e42
.equ ZONE_CARD_LIST_FIXED_MARKER_XY, 0x0080007c
.equ ZONE_CARD_LIST_SECONDARY_ARROW_TILE, 0x00000141
.equ ZONE_CARD_LIST_RECORD_MARKER_ATTR_HIGH_BITS, 0xffffa400
.equ ZONE_CARD_LIST_ZONE_BADGE_TILE_BASE, 0x000002b2
.equ ZONE_CARD_LIST_EFFECT_BADGE_TILE_BASE, 0x000002f2
.equ ZONE_CARD_LIST_STYLE2_ICON_ATTR2, 0x000025a4
.equ ZONE_CARD_LIST_STYLE3_ICON_ATTR2, 0x000005a6
.equ ZONE_CARD_LIST_STYLE4_ICON_ATTR2, 0x000025a8
.equ ZONE_CARD_LIST_STYLE5_ICON_ATTR2, 0x000005aa
.equ ZONE_CARD_LIST_FOOTER_MAP_SIZE, 0x00000119
.equ ZONE_CARD_LIST_FRAME_MAP_SIZE, 0x00000e19
.equ DUEL_FIELD_MAIN_WIN_H_BOUNDS, 0x000028f0
.equ DUEL_CTX_LIST_AUX_RECORDS_PREBASE_OFF, 0x00002dfe
.equ DUEL_CTX_LIST_ACTION_PHASE_OFF, 0x00002f4e
.equ DUEL_CTX_LIST_DESCRIPTION_PHASE_OFF, 0x00002f4f
.equ DUEL_CTX_LIST_WINDOW_SELECTION_TEST_MASK, 0x1fffe000
.equ ZONE_CARD_LIST_NAME_OUTLINE_GLYPH_PARAM, 0x00008c08
.equ ZONE_CARD_LIST_NAME_FOREGROUND_GLYPH_PARAM, 0x00000c07
.equ ZONE_CARD_LIST_ENTRY_ICON_TILE_BASE, 0x000001e1
