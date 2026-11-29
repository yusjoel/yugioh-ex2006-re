# F18-Seg-6 slots

日期:2026-11-28. 全部before和consumer PC见唯一机器原语.

161word:38EQ/18REF_ADD/105REF_PRESERVE. 99DEFAULT source->USER;3ANALYSIS/59None保持. external C8AC另1DATA/EOL.

| Slot | Kind | ROM value | Constant or GNU target | Source label after | ASCII EOL |
| --- | --- | --- | --- | --- | --- |
| 0x080da944 | REF_PRESERVE | 0x03005850 | pack_ui_state | pack_ui_state_080da944 | Shared Pack UI context base; current scene fields start at base+0x0c. |
| 0x080da9d0 | REF_PRESERVE | 0x03005850 | pack_ui_state | pack_ui_state_080da9d0 | Shared Pack UI context base; current scene fields start at base+0x0c. |
| 0x080da9d4 | REF_PRESERVE | 0x03000040 | gPrng | gprng_080da9d4 | Shared game/PRNG context; use the input-state pointer and key fields in this function. |
| 0x080da9d8 | EQ | 0x00000724 | PACK_SCENE_FLAGS_OFF | pack_scene_flags_off_080da9d8 | Pack UI transition flags byte offset; bit1 initializes the current fade/timer and bit5 tracks control input. |
| 0x080da9f4 | EQ | 0x00000724 | PACK_SCENE_FLAGS_OFF | pack_scene_flags_off_080da9f4 | Pack UI transition flags byte offset; bit1 initializes the current fade/timer and bit5 tracks control input. |
| 0x080daa2c | EQ | 0x00000724 | PACK_SCENE_FLAGS_OFF | pack_scene_flags_off_080daa2c | Pack UI transition flags byte offset; bit1 initializes the current fade/timer and bit5 tracks control input. |
| 0x080daa4c | EQ | 0x00000724 | PACK_SCENE_FLAGS_OFF | pack_scene_flags_off_080daa4c | Pack UI transition flags byte offset; bit1 initializes the current fade/timer and bit5 tracks control input. |
| 0x080daa6c | EQ | 0x00000724 | PACK_SCENE_FLAGS_OFF | pack_scene_flags_off_080daa6c | Pack UI transition flags byte offset; bit1 initializes the current fade/timer and bit5 tracks control input. |
| 0x080daab0 | EQ | 0x00000724 | PACK_SCENE_FLAGS_OFF | pack_scene_flags_off_080daab0 | Pack UI transition flags byte offset; bit1 initializes the current fade/timer and bit5 tracks control input. |
| 0x080dab1c | EQ | 0x00000724 | PACK_SCENE_FLAGS_OFF | pack_scene_flags_off_080dab1c | Pack UI transition flags byte offset; bit1 initializes the current fade/timer and bit5 tracks control input. |
| 0x080dab20 | REF_PRESERVE | 0x03000040 | gPrng | gprng_080dab20 | Shared game/PRNG context; use the input-state pointer and key fields in this function. |
| 0x080dab84 | REF_PRESERVE | 0x03000040 | gPrng | gprng_080dab84 | Shared game/PRNG context; use the input-state pointer and key fields in this function. |
| 0x080dab88 | REF_PRESERVE | 0x03005850 | pack_ui_state | pack_ui_state_080dab88 | Shared Pack UI context base; current scene fields start at base+0x0c. |
| 0x080dabcc | REF_PRESERVE | 0x03005850 | pack_ui_state | pack_ui_state_080dabcc | Shared Pack UI context base; current scene fields start at base+0x0c. |
| 0x080dac20 | REF_PRESERVE | 0x03005850 | pack_ui_state | pack_ui_state_080dac20 | Shared Pack UI context base; current scene fields start at base+0x0c. |
| 0x080dacd8 | REF_PRESERVE | 0x03005850 | pack_ui_state | pack_ui_state_080dacd8 | Shared Pack UI context base; current scene fields start at base+0x0c. |
| 0x080dacdc | EQ | 0x00000724 | PACK_SCENE_FLAGS_OFF | pack_scene_flags_off_080dacdc | Pack UI transition flags byte offset; bit1 initializes the current fade/timer and bit5 tracks control input. |
| 0x080dace0 | REF_PRESERVE | 0x0400000e | BG3CNT | bg3cnt_080dace0 | BG3 control register, including the low two priority bits. |
| 0x080dace4 | EQ | 0x0000fffc | BG_CONTROL_PRIORITY_CLEAR_U16_MASK | bg_control_priority_clear_u16_mask_080dace4 | Clear BG control priority bits1:0 while preserving the other u16 register fields. |
| 0x080dace8 | REF_PRESERVE | 0x04000008 | BG0CNT | bg0cnt_080dace8 | BG0 control register, including the low two priority bits. |
| 0x080dacec | REF_PRESERVE | 0x0400000a | BG1CNT | bg1cnt_080dacec | BG1 control register, including the low two priority bits. |
| 0x080dacf0 | EQ | 0x00001748 | PACK_OPENING_BLEND_CONTROL | pack_opening_blend_control_080dacf0 | BLDCNT alpha blend0x1748: first target BG3; second targets BG0/BG1/BG2/OBJ. |
| 0x080dacf4 | REF_PRESERVE | 0x04000052 | BLDALPHA | bldalpha_080dacf4 | GBA alpha-blend coefficients register. |
| 0x080dad90 | REF_PRESERVE | 0x04000008 | BG0CNT | bg0cnt_080dad90 | BG0 control register, including the low two priority bits. |
| 0x080dad94 | EQ | 0x0000fffc | BG_CONTROL_PRIORITY_CLEAR_U16_MASK | bg_control_priority_clear_u16_mask_080dad94 | Clear BG control priority bits1:0 while preserving the other u16 register fields. |
| 0x080dad98 | REF_PRESERVE | 0x0400000e | BG3CNT | bg3cnt_080dad98 | BG3 control register, including the low two priority bits. |
| 0x080dad9c | REF_PRESERVE | 0x04000050 | BLDCNT | bldcnt_080dad9c | GBA blend-control register. |
| 0x080dada0 | EQ | 0x00001010 | BLEND_ALPHA_BOTH_FULL | blend_alpha_both_full_080dada0 | BLDALPHA coefficients EVA=16 and EVB=16. |
| 0x080dada4 | REF_PRESERVE | 0x03005850 | pack_ui_state | pack_ui_state_080dada4 | Shared Pack UI context base; current scene fields start at base+0x0c. |
| 0x080dadf0 | REF_PRESERVE | 0x03000040 | gPrng | gprng_080dadf0 | Shared game/PRNG context; use the input-state pointer and key fields in this function. |
| 0x080dadf4 | REF_PRESERVE | 0x03005850 | pack_ui_state | pack_ui_state_080dadf4 | Shared Pack UI context base; current scene fields start at base+0x0c. |
| 0x080dae3c | REF_PRESERVE | 0x03005850 | pack_ui_state | pack_ui_state_080dae3c | Shared Pack UI context base; current scene fields start at base+0x0c. |
| 0x080dae40 | EQ | 0x00000724 | PACK_SCENE_FLAGS_OFF | pack_scene_flags_off_080dae40 | Pack UI transition flags byte offset; bit1 initializes the current fade/timer and bit5 tracks control input. |
| 0x080dae6c | REF_PRESERVE | 0x03005850 | pack_ui_state | pack_ui_state_080dae6c | Shared Pack UI context base; current scene fields start at base+0x0c. |
| 0x080dae70 | REF_PRESERVE | 0x09e494a8 | pack_list_scene_step_callbacks | pack_list_scene_step_callbacks_080dae70 | Existing21-callback pack-list step table plus NULL; preserve its previously carved structure. |
| 0x080dae9c | REF_PRESERVE | 0x03005850 | pack_ui_state | pack_ui_state_080dae9c | Shared Pack UI context base; current scene fields start at base+0x0c. |
| 0x080daea0 | REF_ADD | 0x080daea4 | switchD_080dae9a__switchdataD_080daea4 | pack_card_count_switch_table_080daea0 | Existing ANALYSIS switch-table base; words are even MOV-PC targets, not THUMB call pointers. Preserve every table/case identity. |
| 0x080daea4 | REF_PRESERVE | 0x080daecc | switchD_080dae9a__caseD_2d | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID45; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080daea8 | REF_PRESERVE | 0x080daed0 | switchD_080dae9a__caseD_2e | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID46; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080daeac | REF_PRESERVE | 0x080daed4 | switchD_080dae9a__caseD_2f | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID47; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080daeb0 | REF_PRESERVE | 0x080daed8 | switchD_080dae9a__caseD_30 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID48; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080daeb4 | REF_PRESERVE | 0x080daedc | switchD_080dae9a__caseD_31 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID49; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080daeb8 | REF_PRESERVE | 0x080daee0 | switchD_080dae9a__caseD_32 | pack_card_count_case_50_target_080daeb8 | Even MOV-PC switch target for pack ID50; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080daec8 | REF_PRESERVE | 0x09e5e2e8 | pack_info_table | pack_info_table_080daec8 | Existing16-byte pack metadata records: price,+2 cards-per-pack-minus-one,+4 card count,+0x0c card-list pointer. |
| 0x080daefc | REF_ADD | 0x080daf00 | switchD_080daef8__switchdataD_080daf00 | pack_card_filter_switch_table_080daefc | Existing ANALYSIS switch-table base; words are even MOV-PC targets, not THUMB call pointers. Preserve every table/case identity. |
| 0x080daf00 | REF_PRESERVE | 0x080daf1c | switchD_080daef8__caseD_2d | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID45; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080daf04 | REF_PRESERVE | 0x080daf38 | switchD_080daef8__caseD_2e | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID46; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080daf08 | REF_PRESERVE | 0x080daf54 | switchD_080daef8__caseD_2f | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID47; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080daf0c | REF_PRESERVE | 0x080daf80 | switchD_080daef8__caseD_30 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID48; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080daf10 | REF_PRESERVE | 0x080daf9c | switchD_080daef8__caseD_31 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID49; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080daf14 | REF_PRESERVE | 0x080dafbc | switchD_080daef8__caseD_32 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID50; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080daf34 | REF_PRESERVE | 0x098169b8 | card_stats_table | card_stats_table_080daf34 | Runtime card-stat base:22-byte identifier stride, race at+12 and subtype at+16. |
| 0x080daf50 | REF_PRESERVE | 0x098169b8 | card_stats_table | card_stats_table_080daf50 | Runtime card-stat base:22-byte identifier stride, race at+12 and subtype at+16. |
| 0x080daf78 | REF_ADD | 0x09e4f1c4 | card_subtype_category_table | card_subtype_category_table_080daf78 | Existing card-subtype category lookup; category3 groups fusion and effect-fusion subtypes. |
| 0x080daf7c | REF_PRESERVE | 0x098169b8 | card_stats_table | card_stats_table_080daf7c | Runtime card-stat base:22-byte identifier stride, race at+12 and subtype at+16. |
| 0x080daf98 | REF_PRESERVE | 0x098169b8 | card_stats_table | card_stats_table_080daf98 | Runtime card-stat base:22-byte identifier stride, race at+12 and subtype at+16. |
| 0x080dafb8 | REF_PRESERVE | 0x098169b8 | card_stats_table | card_stats_table_080dafb8 | Runtime card-stat base:22-byte identifier stride, race at+12 and subtype at+16. |
| 0x080db158 | REF_ADD | 0x02000000 | EWRAM_BASE | ewram_base_080db158 | EWRAM base; read saved progress counters using separate literal offsets. |
| 0x080db15c | EQ | 0x00006e34 | PACK_UNLOCK_COUNTER_EWRAM_OFF | pack_unlock_counter_ewram_off_080db15c | EWRAM-relative saved counter read as u16 and stored as the u32 first pack-unlock summary field. |
| 0x080db160 | EQ | 0x00006e60 | GWINS_BASE_OFFSET | gwins_base_offset_080db160 | EWRAM-relative first opponent-win record; low12 bits enter the first five-opponent minimum. |
| 0x080db164 | EQ | 0x00006e68 | GWINS_SKULL_SERVANT_OFFSET | gwins_skull_servant_offset_080db164 | EWRAM-relative opponent-win record0x6e68; use its low12-bit count in the corresponding pack-unlock group minimum. |
| 0x080db168 | EQ | 0x00006e6c | GWINS_WATAPON_OFFSET | gwins_watapon_offset_080db168 | EWRAM-relative opponent-win record0x6e6c; use its low12-bit count in the corresponding pack-unlock group minimum. |
| 0x080db16c | EQ | 0x00006e70 | GWINS_WHITE_MAGICIAN_PIKERU_OFFSET | gwins_white_magician_pikeru_offset_080db16c | EWRAM-relative opponent-win record0x6e70; use its low12-bit count in the corresponding pack-unlock group minimum. |
| 0x080db170 | EQ | 0x00006e74 | GWINS_BATTERYMAN_C_OFFSET | gwins_batteryman_c_offset_080db170 | EWRAM-relative opponent-win record0x6e74; use its low12-bit count in the corresponding pack-unlock group minimum. |
| 0x080db174 | EQ | 0x00006e78 | GWINS_OJAMA_YELLOW_OFFSET | gwins_ojama_yellow_offset_080db174 | EWRAM-relative opponent-win record0x6e78; use its low12-bit count in the corresponding pack-unlock group minimum. |
| 0x080db178 | EQ | 0x00006e7c | GWINS_GOBLIN_KING_OFFSET | gwins_goblin_king_offset_080db178 | EWRAM-relative opponent-win record0x6e7c; use its low12-bit count in the corresponding pack-unlock group minimum. |
| 0x080db17c | EQ | 0x00006e84 | GWINS_WATER_DRAGON_OFFSET | gwins_water_dragon_offset_080db17c | EWRAM-relative opponent-win record0x6e84; use its low12-bit count in the corresponding pack-unlock group minimum. |
| 0x080db180 | EQ | 0x00006e88 | GWINS_RED_EYES_DARKNESS_DRAGON_OFFSET | gwins_red_eyes_darkness_dragon_offset_080db180 | EWRAM-relative opponent-win record0x6e88; use its low12-bit count in the corresponding pack-unlock group minimum. |
| 0x080db184 | EQ | 0x00006e8c | GWINS_VAMPIRE_GENESIS_OFFSET | gwins_vampire_genesis_offset_080db184 | EWRAM-relative opponent-win record0x6e8c; use its low12-bit count in the corresponding pack-unlock group minimum. |
| 0x080db188 | EQ | 0x00006e90 | GWINS_INFERNAL_FLAME_EMPEROR_OFFSET | gwins_infernal_flame_emperor_offset_080db188 | EWRAM-relative opponent-win record0x6e90; use its low12-bit count in the corresponding pack-unlock group minimum. |
| 0x080db18c | EQ | 0x00006e94 | GWINS_OCEAN_DRAGON_LORD_OFFSET | gwins_ocean_dragon_lord_offset_080db18c | EWRAM-relative opponent-win record0x6e94; use its low12-bit count in the corresponding pack-unlock group minimum. |
| 0x080db190 | EQ | 0x00006e98 | GWINS_HELIOS_DUO_MEGISTE_OFFSET | gwins_helios_duo_megiste_offset_080db190 | EWRAM-relative opponent-win record0x6e98; use its low12-bit count in the corresponding pack-unlock group minimum. |
| 0x080db194 | EQ | 0x00006e9c | GWINS_GILFORD_THE_LEGEND_OFFSET | gwins_gilford_the_legend_offset_080db194 | EWRAM-relative opponent-win record0x6e9c; use its low12-bit count in the corresponding pack-unlock group minimum. |
| 0x080db198 | EQ | 0x00006ea0 | GWINS_DARK_ERADICATOR_WARLOCK_OFFSET | gwins_dark_eradicator_warlock_offset_080db198 | EWRAM-relative opponent-win record0x6ea0; use its low12-bit count in the corresponding pack-unlock group minimum. |
| 0x080db19c | EQ | 0x00006ea4 | GWINS_GUARDIAN_EXODE_OFFSET | gwins_guardian_exode_offset_080db19c | EWRAM-relative opponent-win record0x6ea4; use its low12-bit count in the corresponding pack-unlock group minimum. |
| 0x080db1a0 | EQ | 0x00006ea8 | GWINS_GOLDD_OFFSET | gwins_goldd_offset_080db1a0 | EWRAM-relative opponent-win record0x6ea8; use its low12-bit count in the corresponding pack-unlock group minimum. |
| 0x080db1a4 | EQ | 0x00006eac | GWINS_ELEMENTAL_HERO_ERIKSHIELER_OFFSET | gwins_elemental_hero_erikshieler_offset_080db1a4 | EWRAM-relative opponent-win record0x6eac; use its low12-bit count in the corresponding pack-unlock group minimum. |
| 0x080db1a8 | EQ | 0x00006eb0 | GWINS_RAVIEL_LORD_OF_PHANTASMS_OFFSET | gwins_raviel_lord_of_phantasms_offset_080db1a8 | EWRAM-relative opponent-win record0x6eb0; use its low12-bit count in the corresponding pack-unlock group minimum. |
| 0x080db1ac | EQ | 0x00006eb4 | GWINS_HORUS_LV8_OFFSET | gwins_horus_lv8_offset_080db1ac | EWRAM-relative opponent-win record0x6eb4; use its low12-bit count in the corresponding pack-unlock group minimum. |
| 0x080db1b0 | EQ | 0x00006eb8 | GWINS_STRONGHOLD_OFFSET | gwins_stronghold_offset_080db1b0 | EWRAM-relative opponent-win record0x6eb8; use its low12-bit count in the corresponding pack-unlock group minimum. |
| 0x080db1cc | REF_ADD | 0x080db1d0 | switchD_080db1ca__switchdataD_080db1d0 | pack_unlock_switch_table_080db1cc | Existing ANALYSIS switch-table base; words are even MOV-PC targets, not THUMB call pointers. Preserve every table/case identity. |
| 0x080db1d0 | REF_PRESERVE | 0x080db352 | switchD_080db1ca__caseD_0 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID0; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db1d4 | REF_PRESERVE | 0x080db352 | switchD_080db1ca__caseD_0 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID1; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db1d8 | REF_PRESERVE | 0x080db352 | switchD_080db1ca__caseD_0 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID2; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db1dc | REF_PRESERVE | 0x080db352 | switchD_080db1ca__caseD_0 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID3; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db1e0 | REF_PRESERVE | 0x080db352 | switchD_080db1ca__caseD_0 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID4; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db1e4 | REF_PRESERVE | 0x080db352 | switchD_080db1ca__caseD_0 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID5; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db1e8 | REF_PRESERVE | 0x080db352 | switchD_080db1ca__caseD_0 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID6; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db1ec | REF_PRESERVE | 0x080db352 | switchD_080db1ca__caseD_0 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID7; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db1f0 | REF_PRESERVE | 0x080db352 | switchD_080db1ca__caseD_0 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID8; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db1f4 | REF_PRESERVE | 0x080db352 | switchD_080db1ca__caseD_0 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID9; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db1f8 | REF_PRESERVE | 0x080db352 | switchD_080db1ca__caseD_0 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID10; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db1fc | REF_PRESERVE | 0x080db29c | switchD_080db1ca__caseD_b | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID11; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db200 | REF_PRESERVE | 0x080db2a4 | switchD_080db1ca__caseD_c | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID12; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db204 | REF_PRESERVE | 0x080db2ac | switchD_080db1ca__caseD_d | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID13; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db208 | REF_PRESERVE | 0x080db2b4 | switchD_080db1ca__caseD_e | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID14; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db20c | REF_PRESERVE | 0x080db2bc | switchD_080db1ca__caseD_f | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID15; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db210 | REF_PRESERVE | 0x080db2c4 | switchD_080db1ca__caseD_10 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID16; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db214 | REF_PRESERVE | 0x080db2cc | switchD_080db1ca__caseD_11 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID17; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db218 | REF_PRESERVE | 0x080db2d4 | switchD_080db1ca__caseD_12 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID18; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db21c | REF_PRESERVE | 0x080db2dc | switchD_080db1ca__caseD_13 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID19; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db220 | REF_PRESERVE | 0x080db2e4 | switchD_080db1ca__caseD_14 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID20; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db224 | REF_PRESERVE | 0x080db2e4 | switchD_080db1ca__caseD_14 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID21; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db228 | REF_PRESERVE | 0x080db2a4 | switchD_080db1ca__caseD_c | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID22; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db22c | REF_PRESERVE | 0x080db2ec | switchD_080db1ca__caseD_17 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID23; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db230 | REF_PRESERVE | 0x080db29c | switchD_080db1ca__caseD_b | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID24; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db234 | REF_PRESERVE | 0x080db2f4 | switchD_080db1ca__caseD_19 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID25; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db238 | REF_PRESERVE | 0x080db29c | switchD_080db1ca__caseD_b | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID26; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db23c | REF_PRESERVE | 0x080db2f4 | switchD_080db1ca__caseD_19 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID27; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db240 | REF_PRESERVE | 0x080db2a4 | switchD_080db1ca__caseD_c | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID28; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db244 | REF_PRESERVE | 0x080db2ec | switchD_080db1ca__caseD_17 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID29; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db248 | REF_PRESERVE | 0x080db2ec | switchD_080db1ca__caseD_17 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID30; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db24c | REF_PRESERVE | 0x080db29c | switchD_080db1ca__caseD_b | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID31; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db250 | REF_PRESERVE | 0x080db2f4 | switchD_080db1ca__caseD_19 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID32; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db254 | REF_PRESERVE | 0x080db2fc | switchD_080db1ca__caseD_21 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID33; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db258 | REF_PRESERVE | 0x080db304 | switchD_080db1ca__caseD_22 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID34; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db25c | REF_PRESERVE | 0x080db29c | switchD_080db1ca__caseD_b | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID35; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db260 | REF_PRESERVE | 0x080db2cc | switchD_080db1ca__caseD_11 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID36; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db264 | REF_PRESERVE | 0x080db30c | switchD_080db1ca__caseD_25 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID37; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db268 | REF_PRESERVE | 0x080db314 | switchD_080db1ca__caseD_26 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID38; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db26c | REF_PRESERVE | 0x080db314 | switchD_080db1ca__caseD_26 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID39; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db270 | REF_PRESERVE | 0x080db31c | switchD_080db1ca__caseD_28 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID40; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db274 | REF_PRESERVE | 0x080db2dc | switchD_080db1ca__caseD_13 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID41; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db278 | REF_PRESERVE | 0x080db31c | switchD_080db1ca__caseD_28 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID42; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db27c | REF_PRESERVE | 0x080db2d4 | switchD_080db1ca__caseD_12 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID43; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db280 | REF_PRESERVE | 0x080db324 | switchD_080db1ca__caseD_2c | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID44; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db284 | REF_PRESERVE | 0x080db32c | switchD_080db1ca__caseD_2d | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID45; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db288 | REF_PRESERVE | 0x080db334 | switchD_080db1ca__caseD_2e | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID46; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db28c | REF_PRESERVE | 0x080db334 | switchD_080db1ca__caseD_2e | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID47; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db290 | REF_PRESERVE | 0x080db33c | switchD_080db1ca__caseD_30 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID48; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db294 | REF_PRESERVE | 0x080db344 | switchD_080db1ca__caseD_31 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID49; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db298 | REF_PRESERVE | 0x080db34c | switchD_080db1ca__caseD_32 | (preserve ANALYSIS/None) | Even MOV-PC switch target for pack ID50; preserve the existing pointer cell, case-label namespace and DATA reference. |
| 0x080db3a4 | REF_PRESERVE | 0x03005850 | pack_ui_state | pack_ui_state_080db3a4 | Shared Pack UI context base; current scene fields start at base+0x0c. |
| 0x080db3a8 | EQ | 0x0000071c | PACK_SCENE_STATE_CLEAR_BYTES | pack_scene_state_clear_bytes_080db3a8 | Bytes cleared from pack_ui_state+0x0c during pack-scene initialization. |
| 0x080db3ac | REF_ADD | 0x095b7cca | card_catalog_last_id_u16 | card_catalog_last_id_u16_080db3ac | Existing catalog final card identifier u16; an inclusive scan bound, not an owned-card count. |
| 0x080db3b0 | REF_PRESERVE | 0x098169b8 | card_stats_table | card_stats_table_080db3b0 | Runtime card-stat base:22-byte identifier stride, race at+12 and subtype at+16. |
| 0x080db3b4 | REF_ADD | 0x09e4f1c4 | card_subtype_category_table | card_subtype_category_table_080db3b4 | Existing card-subtype category lookup; category3 groups fusion and effect-fusion subtypes. |
| 0x080db414 | REF_ADD | 0x095b7cca | card_catalog_last_id_u16 | card_catalog_last_id_u16_080db414 | Existing catalog final card identifier u16; an inclusive scan bound, not an owned-card count. |
| 0x080db464 | REF_PRESERVE | 0x03005850 | pack_ui_state | pack_ui_state_080db464 | Shared Pack UI context base; current scene fields start at base+0x0c. |
| 0x080db478 | REF_ADD | 0x080dae45 | tick_pack_list_scene_step+1 | tick_pack_list_scene_step_thumb_080db478 | THUMB callback pointer to tick_pack_list_scene_step; preserve Function body and ABI. |
| 0x080db480 | REF_ADD | 0x080d8505 | tick_pack_card_select_step+1 | tick_pack_card_select_step_thumb_080db480 | THUMB callback pointer to tick_pack_card_select_step; preserve Function body and ABI. |
| 0x080db488 | REF_PRESERVE | 0x080d8d4d | tick_pack_card_reveal_step+1 | tick_pack_card_reveal_step_thumb_080db488 | THUMB callback pointer to tick_pack_card_reveal_step; preserve Function body and ABI. |
| 0x080db4b8 | REF_ADD | 0x080d7015 | tick_pack_card_info_step+1 | tick_pack_card_info_step_thumb_080db4b8 | THUMB callback pointer to tick_pack_card_info_step; preserve Function body and ABI. |
| 0x080db4f0 | REF_PRESERVE | 0x03005850 | pack_ui_state | pack_ui_state_080db4f0 | Shared Pack UI context base; current scene fields start at base+0x0c. |
| 0x080db534 | REF_PRESERVE | 0x03005850 | pack_ui_state | pack_ui_state_080db534 | Shared Pack UI context base; current scene fields start at base+0x0c. |
| 0x080db538 | REF_ADD | 0x020363c0 | card_owned_presence_bitmap | card_owned_presence_bitmap_080db538 | Card-ID presence bitmap cached from nonzero inventory count nibbles; one bit per identifier in u16 groups of16. |
| 0x080db53c | REF_ADD | 0x095b7cca | card_catalog_last_id_u16 | card_catalog_last_id_u16_080db53c | Existing catalog final card identifier u16; an inclusive scan bound, not an owned-card count. |
| 0x080db540 | REF_ADD | 0x02000006 | player_card_inventory_base | player_card_inventory_base_080db540 | Existing player card inventory base; read the low-nibble count in each two-byte identifier record. |
| 0x080db5f0 | EQ | 0x000006ec | PACK_SELECTED_CARD_TOTAL_FROM_SCENE_OFF | pack_selected_card_total_from_scene_off_080db5f0 | Scene-relative selected-card total; scene+0x6ec equals pack_ui_state+0x6f8. |
| 0x080db5f4 | REF_ADD | 0x02029eb0 | gVijaState | gvijastate_080db5f4 | Existing shared EWRAM work buffer; initialize scene+0x6f0/+0x6f4 stream pointers to this address. |
| 0x080db5f8 | EQ | 0x000006f4 | PACK_RARITY_STREAM_END_FROM_SCENE_OFF | pack_rarity_stream_end_from_scene_off_080db5f8 | Scene-relative rarity-stream end pointer; initialize it to the same work-buffer pointer as scene+0x6f0. |
| 0x080db61c | REF_PRESERVE | 0x09e5e2e8 | pack_info_table | pack_info_table_080db61c | Existing16-byte pack metadata records: price,+2 cards-per-pack-minus-one,+4 card count,+0x0c card-list pointer. |
| 0x080db620 | REF_ADD | 0x020363c0 | card_owned_presence_bitmap | card_owned_presence_bitmap_080db620 | Card-ID presence bitmap cached from nonzero inventory count nibbles; one bit per identifier in u16 groups of16. |
| 0x080db6b0 | REF_ADD | 0x095b7cca | card_catalog_last_id_u16 | card_catalog_last_id_u16_080db6b0 | Existing catalog final card identifier u16; an inclusive scan bound, not an owned-card count. |
| 0x080db6b4 | REF_ADD | 0x020363c0 | card_owned_presence_bitmap | card_owned_presence_bitmap_080db6b4 | Card-ID presence bitmap cached from nonzero inventory count nibbles; one bit per identifier in u16 groups of16. |
| 0x080db6f8 | REF_PRESERVE | 0x03005850 | pack_ui_state | pack_ui_state_080db6f8 | Shared Pack UI context base; current scene fields start at base+0x0c. |
| 0x080db6fc | REF_PRESERVE | 0x09e5e2e8 | pack_info_table | pack_info_table_080db6fc | Existing16-byte pack metadata records: price,+2 cards-per-pack-minus-one,+4 card count,+0x0c card-list pointer. |
| 0x080db740 | REF_PRESERVE | 0x03005850 | pack_ui_state | pack_ui_state_080db740 | Shared Pack UI context base; current scene fields start at base+0x0c. |
| 0x080db744 | REF_PRESERVE | 0x09e5e2e8 | pack_info_table | pack_info_table_080db744 | Existing16-byte pack metadata records: price,+2 cards-per-pack-minus-one,+4 card count,+0x0c card-list pointer. |
| 0x080db7bc | REF_PRESERVE | 0x03005850 | pack_ui_state | pack_ui_state_080db7bc | Shared Pack UI context base; current scene fields start at base+0x0c. |
| 0x080db7c0 | REF_PRESERVE | 0x09e5e2e8 | pack_info_table | pack_info_table_080db7c0 | Existing16-byte pack metadata records: price,+2 cards-per-pack-minus-one,+4 card count,+0x0c card-list pointer. |

## 外部连接

080dc8ac ->09e4951c:新增USER DATA operand0和ASCII EOL, 保DAT原ID/name/undefined4. R7六odd均显式Main/Tiny观察,NULL只建DWORD4.

所有existing DATA bag保multiplicity/source/operand/primary. 020363c2保持原生null与Tiny缺datatype键形态.
