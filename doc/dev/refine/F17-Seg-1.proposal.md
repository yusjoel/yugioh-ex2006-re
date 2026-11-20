# Refine Proposal: F17-Seg-1 [080cbf0c..080cceb8)

状态: FINAL_STATIC_AUTHORING_PENDING_INDEPENDENT_REVIEW。Root已实际确认native边界及全部数据前态; 本文件不自评, 不执行Ghidra或构建。

## 段测绘

- 范围4012B, 17个Function, 164word, 159个自动数据literal标签, 112个普通控制流LAB。
- 段内ROM_INCBIN / .byte / .incbin为0。本段另消费外部20B回调表, 本轮执行R7 carve。
- 159个literal由172条PC相对LDR读取; 原ROM解码集合与native READ逐槽完全相同。
- 内部跳表5word的原值为even; 4个原匿名word保持匿名。普通控制流LAB不当作数据槽。

- 0x080cbf0c refresh_duel_field_zone_info, native body 70B / 1 ranges.
- 0x080cbf58 build_field_zone_display_state, native body 590B / 5 ranges.
- 0x080cc208 tick_zone_detail_render_step, native body 24B / 1 ranges.
- 0x080cc228 tick_zone_detail_panel_by_anim_state, native body 226B / 4 ranges.
- 0x080cc340 invert_zone_tick_result, native body 20B / 1 ranges.
- 0x080cc354 tick_zone_field_info_panel, native body 392B / 6 ranges.
- 0x080cc528 tick_zone_display_frame, native body 152B / 2 ranges.
- 0x080cc5f4 compare_zone_oam_entry_by_priority, native body 36B / 1 ranges.
- 0x080cc618 sort_zone_oam_entries_to_vram, native body 106B / 1 ranges.
- 0x080cc694 compute_duel_zone_dir_for_player, native body 378B / 4 ranges.
- 0x080cc83c zero_duel_scene_display_buffers, native body 98B / 1 ranges.
- 0x080cc8c8 ensure_card_id_cache_entry, native body 50B / 1 ranges.
- 0x080cc904 init_duel_field_vram_layout, native body 220B / 1 ranges.
- 0x080cca38 tick_duel_field_fadeout_step, native body 26B / 1 ranges.
- 0x080cca5c tick_duel_field_fadein_step, native body 28B / 1 ranges.
- 0x080cca80 play_ui_effect_03, native body 728B / 15 ranges.
- 0x080ccdf4 render_duel_field_oam_all, native body 164B / 1 ranges.

## 数据块分类 (Rule 2/3)

| 块 | ref-scan (raw / THUMB+1) | 判定 | 理由 |
|---|---|---|---|
| 段内raw块 | 0块 | none | 源线性测绘与native codeunit一致 |
| 09e5abc8 size0x14 | 基址1/0; 其余4候选0/0 | R7 carve | CC5B0提供基址, CC570 indexed LDR, CC572判null; 原ROM四个odd callback后一个0 |

scan逐命中源地址、完整类型和引用前态见semantic JSON R7。连续表项由消费者的索引和null终止界定, 不能把内部0引用项登记为孤儿。

## 符号化计划 (R1/R2/R3)

### EQ_SLOTS

61槽。现有常量先复用, 新建19个numeric equate。所有value均与ROM四字节小端及native getValue相同。精确全表见F17-Seg-1.slots.tsv及semantic JSON words。

- (080cc08c, 0x00002f5c, DUEL_CTX_LIST_WORK_BYTES, build_field_zone_display_state_duel_ctx_list_work_bytes_080cc08c) [新建 constants/duel_field.inc]
- (080cc090, 0x00002f50, DUEL_CTX_LIST_TARGET_CONTROL_OFF, build_field_zone_display_state_duel_ctx_list_target_control_off_080cc090) [新建 constants/duel_field.inc]
- (080cc094, 0xffe01fff, DUEL_CTX_LIST_TARGET_CODE_CLEAR_MASK, build_field_zone_display_state_duel_ctx_list_target_code_clear_mask_080cc094) [新建 constants/duel_field.inc]
- (080cc098, 0x00002f51, DUEL_CTX_ZONE_STATE_OFF, build_field_zone_display_state_duel_ctx_zone_state_off_080cc098) [复用 constants/ewram.inc]
- (080cc0a0, 0x00000215, DUEL_FIELD_UI_EFFECT_FLAGS_OFF, build_field_zone_display_state_duel_field_ui_effect_flags_off_080cc0a0) [复用 constants/ewram.inc]
- (080cc0a4, 0x00002f57, DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF, build_field_zone_display_state_duel_ctx_list_entry_count_lo_off_080cc0a4) [新建 constants/duel_field.inc]
- (080cc0a8, 0x00002f58, DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF, build_field_zone_display_state_duel_ctx_list_entry_count_hi_off_080cc0a8) [新建 constants/duel_field.inc]
- (080cc0ac, 0xffffe01f, DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK, build_field_zone_display_state_duel_ctx_list_count_field_clear_mask_080cc0ac) [新建 constants/duel_field.inc]
- (080cc17c, 0x00002f57, DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF, build_field_zone_display_state_duel_ctx_list_entry_count_lo_off_080cc17c) [新建 constants/duel_field.inc]
- (080cc188, 0x00000246, GAME_STR_YOUR_FUSION_DECK_ID, build_field_zone_display_state_game_str_your_fusion_deck_id_080cc188) [新建 constants/duel_field.inc]
- (080cc190, 0x00000247, GAME_STR_OPPONENT_FUSION_DECK_ID, build_field_zone_display_state_game_str_opponent_fusion_deck_id_080cc190) [新建 constants/duel_field.inc]
- (080cc19c, 0x0000024e, GAME_STR_CONFIRM_ID, build_field_zone_display_state_game_str_confirm_id_080cc19c) [新建 constants/duel_field.inc]
- (080cc1d8, 0x00000251, GAME_STR_SELECT_UP_TO_N_CARDS_ID, build_field_zone_display_state_game_str_select_up_to_n_cards_id_080cc1d8) [新建 constants/duel_field.inc]
- (080cc200, 0x0000024f, GAME_STR_SELECT_CARD_ID, build_field_zone_display_state_game_str_select_card_id_080cc200) [新建 constants/duel_field.inc]
- (080cc224, 0x00002f4d, DUEL_CTX_LIST_STEP_OFF, tick_zone_detail_render_step_duel_ctx_list_step_off_080cc224) [新建 constants/duel_field.inc]
- (080cc260, 0x00002f53, DUEL_CTX_LIST_CONTROL_2F53_OFF, tick_zone_detail_panel_by_anim_state_duel_ctx_list_control_2_f53_off_080cc260) [新建 constants/duel_field.inc]
- (080cc264, 0x00002f54, DUEL_CTX_LIST_CONTROL_2F54_OFF, tick_zone_detail_panel_by_anim_state_duel_ctx_list_control_2_f54_off_080cc264) [新建 constants/duel_field.inc]
- (080cc268, 0x00002f58, DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF, tick_zone_detail_panel_by_anim_state_duel_ctx_list_entry_count_hi_off_080cc268) [新建 constants/duel_field.inc]
- (080cc28c, 0x00002f57, DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF, tick_zone_detail_panel_by_anim_state_duel_ctx_list_entry_count_lo_off_080cc28c) [新建 constants/duel_field.inc]
- (080cc290, 0x00002f58, DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF, tick_zone_detail_panel_by_anim_state_duel_ctx_list_entry_count_hi_off_080cc290) [新建 constants/duel_field.inc]
- (080cc2fc, 0x00002f4d, DUEL_CTX_LIST_STEP_OFF, tick_zone_detail_panel_by_anim_state_duel_ctx_list_step_off_080cc2fc) [新建 constants/duel_field.inc]
- (080cc33c, 0x00002f54, DUEL_CTX_LIST_CONTROL_2F54_OFF, tick_zone_detail_panel_by_anim_state_duel_ctx_list_control_2_f54_off_080cc33c) [新建 constants/duel_field.inc]
- (080cc3c0, 0x00002f53, DUEL_CTX_LIST_CONTROL_2F53_OFF, tick_zone_field_info_panel_duel_ctx_list_control_2_f53_off_080cc3c0) [新建 constants/duel_field.inc]
- (080cc3c4, 0x00002f54, DUEL_CTX_LIST_CONTROL_2F54_OFF, tick_zone_field_info_panel_duel_ctx_list_control_2_f54_off_080cc3c4) [新建 constants/duel_field.inc]
- (080cc3c8, 0x00002f58, DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF, tick_zone_field_info_panel_duel_ctx_list_entry_count_hi_off_080cc3c8) [新建 constants/duel_field.inc]
- (080cc3ec, 0x00002f57, DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF, tick_zone_field_info_panel_duel_ctx_list_entry_count_lo_off_080cc3ec) [新建 constants/duel_field.inc]
- (080cc3f0, 0x00002f58, DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF, tick_zone_field_info_panel_duel_ctx_list_entry_count_hi_off_080cc3f0) [新建 constants/duel_field.inc]
- (080cc414, 0x00002f4d, DUEL_CTX_LIST_STEP_OFF, tick_zone_field_info_panel_duel_ctx_list_step_off_080cc414) [新建 constants/duel_field.inc]
- (080cc4e0, 0x00002f4d, DUEL_CTX_LIST_STEP_OFF, tick_zone_field_info_panel_duel_ctx_list_step_off_080cc4e0) [新建 constants/duel_field.inc]
- (080cc5a0, 0x00001d08, P1LP_BLOCK2_OFF, tick_zone_display_frame_p1_lp_block2_off_080cc5a0) [复用 constants/ewram.inc]
- (080cc5ac, 0x00000222, DUEL_FIELD_PRNG_ANIM_FLAG_OFF, tick_zone_display_frame_duel_field_prng_anim_flag_off_080cc5ac) [复用 constants/ewram.inc]
- (080cc5b8, 0x00002f4c, DUEL_CTX_LIST_CALLBACK_INDEX_OFF, tick_zone_display_frame_duel_ctx_list_callback_index_off_080cc5b8) [新建 constants/duel_field.inc]
- (080cc5bc, 0x00002f4d, DUEL_CTX_LIST_STEP_OFF, tick_zone_display_frame_duel_ctx_list_step_off_080cc5bc) [新建 constants/duel_field.inc]
- (080cc5e8, 0x00002f51, DUEL_CTX_ZONE_STATE_OFF, tick_zone_display_frame_duel_ctx_zone_state_off_080cc5e8) [复用 constants/ewram.inc]
- (080cc5f0, 0x00000215, DUEL_FIELD_UI_EFFECT_FLAGS_OFF, tick_zone_display_frame_duel_field_ui_effect_flags_off_080cc5f0) [复用 constants/ewram.inc]
- (080cc684, 0xfffffa00, OAM_SORT_STACK_FRAME_NEG, sort_oam_entries_by_priority_oam_sort_stack_frame_neg_080cc684) [新建 constants/duel_field.inc]
- (080cc68c, 0x080cc5f5, COMPARE_ZONE_OAM_ENTRY_BY_PRIORITY_THUMB_PTR, sort_oam_entries_by_priority_compare_zone_oam_entry_by_priority_thumb_ptr_080cc68c) [新建 constants/duel_field.inc]
- (080cc718, 0x00000868, PLAYER_BLOCK_STRIDE, resolve_duel_result_from_history_player_block_stride_080cc718) [复用 constants/ewram.inc]
- (080cc720, 0x0000023f, GPRNG_BANNER_FLAG_OFF, resolve_duel_result_from_history_gprng_banner_flag_off_080cc720) [复用 constants/ewram.inc]
- (080cc724, 0x00000241, GPRNG_CHALLENGE_SCORE_OFF, resolve_duel_result_from_history_gprng_challenge_score_off_080cc724) [复用 constants/duel_field.inc]
- (080cc7f8, 0x0000023f, GPRNG_BANNER_FLAG_OFF, resolve_duel_result_from_history_gprng_banner_flag_off_080cc7f8) [复用 constants/ewram.inc]
- (080cc800, 0x00000241, GPRNG_CHALLENGE_SCORE_OFF, resolve_duel_result_from_history_gprng_challenge_score_off_080cc800) [复用 constants/duel_field.inc]
- (080cc8b8, 0x00002f5c, DUEL_CTX_LIST_WORK_BYTES, zero_duel_scene_display_buffers_duel_ctx_list_work_bytes_080cc8b8) [新建 constants/duel_field.inc]
- (080cc9f0, 0x00001f08, DUEL_FIELD_BG0_CONTROL_INIT, init_duel_field_vram_layout_duel_field_bg0_control_init_080cc9f0) [新建 constants/duel_field.inc]
- (080cc9f4, 0x00001c0b, DUEL_FIELD_BG3_CONTROL_INIT, init_duel_field_vram_layout_duel_field_bg3_control_init_080cc9f4) [新建 constants/duel_field.inc]
- (080cca1c, 0x00000215, DUEL_FIELD_UI_EFFECT_FLAGS_OFF, init_duel_field_vram_layout_duel_field_ui_effect_flags_off_080cca1c) [复用 constants/ewram.inc]
- (080cca58, 0x00000215, DUEL_FIELD_UI_EFFECT_FLAGS_OFF, tick_duel_field_fadeout_step_duel_field_ui_effect_flags_off_080cca58) [复用 constants/ewram.inc]
- (080cca7c, 0x00000215, DUEL_FIELD_UI_EFFECT_FLAGS_OFF, tick_duel_field_fadein_step_duel_field_ui_effect_flags_off_080cca7c) [复用 constants/ewram.inc]
- (080cca98, 0x00001d50, LP_EQUIP_STATE_B_OFF, tick_duel_field_input_state_lp_equip_state_b_off_080cca98) [复用 constants/ewram.inc]
- (080ccb68, 0x0000021e, DUEL_FIELD_FADEIN_FLAG_OFF, tick_duel_field_input_state_duel_field_fadein_flag_off_080ccb68) [复用 constants/ewram.inc]
- (080ccbe0, 0x00000222, DUEL_FIELD_PRNG_ANIM_FLAG_OFF, tick_duel_field_input_state_duel_field_prng_anim_flag_off_080ccbe0) [复用 constants/ewram.inc]
- (080ccc20, 0x00000215, DUEL_FIELD_UI_EFFECT_FLAGS_OFF, tick_duel_field_input_state_duel_field_ui_effect_flags_off_080ccc20) [复用 constants/ewram.inc]
- (080ccc24, 0x00000222, DUEL_FIELD_PRNG_ANIM_FLAG_OFF, tick_duel_field_input_state_duel_field_prng_anim_flag_off_080ccc24) [复用 constants/ewram.inc]
- (080cccf8, 0x00000222, DUEL_FIELD_PRNG_ANIM_FLAG_OFF, tick_duel_field_input_state_duel_field_prng_anim_flag_off_080cccf8) [复用 constants/ewram.inc]
- (080ccd58, 0x00000222, DUEL_FIELD_PRNG_ANIM_FLAG_OFF, tick_duel_field_input_state_duel_field_prng_anim_flag_off_080ccd58) [复用 constants/ewram.inc]
- (080ccd60, 0x00000215, DUEL_FIELD_UI_EFFECT_FLAGS_OFF, tick_duel_field_input_state_duel_field_ui_effect_flags_off_080ccd60) [复用 constants/ewram.inc]
- (080ccda4, 0x00000215, DUEL_FIELD_UI_EFFECT_FLAGS_OFF, tick_duel_field_input_state_duel_field_ui_effect_flags_off_080ccda4) [复用 constants/ewram.inc]
- (080ccdd0, 0x00000215, DUEL_FIELD_UI_EFFECT_FLAGS_OFF, tick_duel_field_input_state_duel_field_ui_effect_flags_off_080ccdd0) [复用 constants/ewram.inc]
- (080cce9c, 0x00000215, DUEL_FIELD_UI_EFFECT_FLAGS_OFF, render_duel_field_oam_all_duel_field_ui_effect_flags_off_080cce9c) [复用 constants/ewram.inc]
- (080cceac, 0x00001cf4, DUEL_FIELD_CURSOR_STATE_OFF, render_duel_field_oam_all_duel_field_cursor_state_off_080cceac) [复用 constants/ewram.inc]
- (080cceb4, 0x00002f51, DUEL_CTX_ZONE_STATE_OFF, render_duel_field_oam_all_duel_ctx_zone_state_off_080cceb4) [复用 constants/ewram.inc]

### REF_SLOTS

103槽: 新增USER DATA operand0引用77, 保留原DATA引用身份和顺序26。所有引用均指向ROM保存的目标。47个不同目标中27个既有USER primary保持; 20个目标补Global USER primary。

- (080cbf54, 02023130, gDuelFieldState, refresh_duel_field_zone_info_ptr_g_duel_field_state_080cbf54) [REF_ADD]
- (080cc088, 02020160, gDuelCtx, build_field_zone_display_state_ptr_g_duel_ctx_080cc088) [REF_ADD]
- (080cc09c, 02023130, gDuelFieldState, build_field_zone_display_state_ptr_g_duel_field_state_080cc09c) [REF_ADD]
- (080cc0b0, 0201e500, gEquipLpZoneEntryBase, build_field_zone_display_state_ptr_g_equip_lp_zone_entry_base_080cc0b0) [REF_ADD]
- (080cc0b4, 02022d60, gZoneCardListOrder, build_field_zone_display_state_ptr_g_zone_card_list_order_080cc0b4) [REF_ADD]
- (080cc174, 098169b8, card_stats_table, build_field_zone_display_state_ptr_card_stats_table_080cc174) [REF_PRESERVE]
- (080cc178, 02020160, gDuelCtx, build_field_zone_display_state_ptr_g_duel_ctx_080cc178) [REF_ADD]
- (080cc180, 020230b8, gZoneCardListCountPackedHi, build_field_zone_display_state_ptr_g_zone_card_list_count_packed_hi_080cc180) [REF_ADD]
- (080cc184, 0201e4f0, gEquipEffectZoneBase, build_field_zone_display_state_ptr_g_equip_effect_zone_base_080cc184) [REF_ADD]
- (080cc18c, 0201e2a0, gDuelCardCtxBase, build_field_zone_display_state_ptr_g_duel_card_ctx_base_080cc18c) [REF_ADD]
- (080cc204, 02022fac, gZoneCardListPromptBuffer, build_field_zone_display_state_ptr_g_zone_card_list_prompt_buffer_080cc204) [REF_ADD]
- (080cc220, 02020160, gDuelCtx, tick_zone_detail_render_step_ptr_g_duel_ctx_080cc220) [REF_ADD]
- (080cc25c, 02020160, gDuelCtx, tick_zone_detail_panel_by_anim_state_ptr_g_duel_ctx_080cc25c) [REF_ADD]
- (080cc294, 0988b434, zone_card_list_frame_map_large, tick_zone_detail_panel_by_anim_state_ptr_zone_card_list_frame_map_large_080cc294) [REF_ADD]
- (080cc2f8, 0988b178, zone_card_list_frame_map_small, tick_zone_detail_panel_by_anim_state_ptr_zone_card_list_frame_map_small_080cc2f8) [REF_ADD]
- (080cc300, 0600f00a, card_display_frame_bg_map_left, tick_zone_detail_panel_by_anim_state_ptr_card_display_frame_bg_map_left_080cc300) [REF_ADD]
- (080cc304, 0600f24a, zone_card_list_lower_bg_map, tick_zone_detail_panel_by_anim_state_ptr_zone_card_list_lower_bg_map_080cc304) [REF_ADD]
- (080cc3b4, 0600f00a, card_display_frame_bg_map_left, tick_zone_field_info_panel_ptr_card_display_frame_bg_map_left_080cc3b4) [REF_ADD]
- (080cc3b8, 02023130, gDuelFieldState, tick_zone_field_info_panel_ptr_g_duel_field_state_080cc3b8) [REF_ADD]
- (080cc3bc, 02020160, gDuelCtx, tick_zone_field_info_panel_ptr_g_duel_ctx_080cc3bc) [REF_ADD]
- (080cc3f4, 0988b434, zone_card_list_frame_map_large, tick_zone_field_info_panel_ptr_zone_card_list_frame_map_large_080cc3f4) [REF_ADD]
- (080cc410, 0988b178, zone_card_list_frame_map_small, tick_zone_field_info_panel_ptr_zone_card_list_frame_map_small_080cc410) [REF_ADD]
- (080cc4dc, 02020160, gDuelCtx, tick_zone_field_info_panel_ptr_g_duel_ctx_080cc4dc) [REF_ADD]
- (080cc4e4, 0600f00a, card_display_frame_bg_map_left, tick_zone_field_info_panel_ptr_card_display_frame_bg_map_left_080cc4e4) [REF_ADD]
- (080cc4e8, 0600f24a, zone_card_list_lower_bg_map, tick_zone_field_info_panel_ptr_zone_card_list_lower_bg_map_080cc4e8) [REF_ADD]
- (080cc50c, 050002e0, duel_field_panel_obj_palette_ram, tick_zone_field_info_panel_ptr_duel_field_panel_obj_palette_ram_080cc50c) [REF_ADD]
- (080cc510, 0985329c, duel_field_panel_obj_palette, tick_zone_field_info_panel_ptr_duel_field_panel_obj_palette_080cc510) [REF_ADD]
- (080cc59c, 0201c4e0, gP1LifePoints, tick_zone_display_frame_ptr_g_p1_life_points_080cc59c) [REF_PRESERVE]
- (080cc5a4, 03000040, gPrng, tick_zone_display_frame_ptr_g_prng_080cc5a4) [REF_PRESERVE]
- (080cc5a8, 02023130, gDuelFieldState, tick_zone_display_frame_ptr_g_duel_field_state_080cc5a8) [REF_ADD]
- (080cc5b0, 09e5abc8, zone_card_list_display_step_table, tick_zone_display_frame_ptr_zone_card_list_display_step_table_080cc5b0) [REF_ADD]
- (080cc5b4, 02020160, gDuelCtx, tick_zone_display_frame_ptr_g_duel_ctx_080cc5b4) [REF_ADD]
- (080cc5ec, 02023130, gDuelFieldState, tick_zone_display_frame_ptr_g_duel_field_state_080cc5ec) [REF_ADD]
- (080cc688, 03000040, gPrng, sort_oam_entries_by_priority_ptr_g_prng_080cc688) [REF_PRESERVE]
- (080cc690, 030001fc, gOamWriteBufferPtr, sort_oam_entries_by_priority_ptr_g_oam_write_buffer_ptr_080cc690) [REF_ADD]
- (080cc6ac, 0201c4e0, gP1LifePoints, resolve_duel_result_from_history_ptr_g_p1_life_points_080cc6ac) [REF_PRESERVE]
- (080cc6b0, 0201e2a0, gDuelCardCtxBase, resolve_duel_result_from_history_ptr_g_duel_card_ctx_base_080cc6b0) [REF_ADD]
- (080cc710, 0201c4e0, gP1LifePoints, resolve_duel_result_from_history_ptr_g_p1_life_points_080cc710) [REF_PRESERVE]
- (080cc714, 0201e2a0, gDuelCardCtxBase, resolve_duel_result_from_history_ptr_g_duel_card_ctx_base_080cc714) [REF_ADD]
- (080cc71c, 03000040, gPrng, resolve_duel_result_from_history_ptr_g_prng_080cc71c) [REF_PRESERVE]
- (080cc7fc, 02023360, gDuelSceneBase, resolve_duel_result_from_history_ptr_g_duel_scene_base_080cc7fc) [REF_ADD]
- (080cc8a0, 0201ff60, gCardIdCache, zero_duel_scene_display_buffers_ptr_g_card_id_cache_080cc8a0) [REF_ADD]
- (080cc8a4, 02023130, gDuelFieldState, zero_duel_scene_display_buffers_ptr_g_duel_field_state_080cc8a4) [REF_ADD]
- (080cc8a8, 02023110, gUIEffectState, zero_duel_scene_display_buffers_ptr_g_uieffect_state_080cc8a8) [REF_PRESERVE]
- (080cc8ac, 0201f440, gFontState, zero_duel_scene_display_buffers_ptr_g_font_state_080cc8ac) [REF_ADD]
- (080cc8b0, 0201ff30, gCardCtxSlotData, zero_duel_scene_display_buffers_ptr_g_card_ctx_slot_data_080cc8b0) [REF_ADD]
- (080cc8b4, 02020160, gDuelCtx, zero_duel_scene_display_buffers_ptr_g_duel_ctx_080cc8b4) [REF_ADD]
- (080cc8bc, 0201fec0, gBannerState, zero_duel_scene_display_buffers_ptr_g_banner_state_080cc8bc) [REF_PRESERVE]
- (080cc8c0, 0201fe60, gZoneDisplayState, zero_duel_scene_display_buffers_ptr_g_zone_display_state_080cc8c0) [REF_ADD]
- (080cc8c4, 03000040, gPrng, zero_duel_scene_display_buffers_ptr_g_prng_080cc8c4) [REF_PRESERVE]
- (080cc8fc, 0201ff60, gCardIdCache, ensure_card_id_cache_entry_ptr_g_card_id_cache_080cc8fc) [REF_ADD]
- (080cc900, 0201c4e0, gP1LifePoints, ensure_card_id_cache_entry_ptr_g_p1_life_points_080cc900) [REF_PRESERVE]
- (080cc9e0, 02029eb0, gVijaState, init_duel_field_vram_layout_ptr_g_vija_state_080cc9e0) [REF_ADD]
- (080cc9e4, 0203eeb0, gDuelDispCtx, init_duel_field_vram_layout_ptr_g_duel_disp_ctx_080cc9e4) [REF_ADD]
- (080cc9e8, 03000040, gPrng, init_duel_field_vram_layout_ptr_g_prng_080cc9e8) [REF_PRESERVE]
- (080cc9ec, 04000008, BG0CNT, init_duel_field_vram_layout_ptr_bg0_cnt_080cc9ec) [REF_PRESERVE]
- (080cc9f8, 06010040, CARD_DESC_OBJ_TILE_BASE, init_duel_field_vram_layout_ptr_card_desc_obj_tile_base_080cc9f8) [REF_ADD]
- (080cc9fc, 098515fc, hud_gap_tiles, init_duel_field_vram_layout_ptr_hud_gap_tiles_080cc9fc) [REF_PRESERVE]
- (080cca00, 06010400, duel_field_aux_obj_tiles_2x1, init_duel_field_vram_layout_ptr_duel_field_aux_obj_tiles_2x1_080cca00) [REF_ADD]
- (080cca04, 098525fc, duel_field_aux_obj_tile_data_2x1, init_duel_field_vram_layout_ptr_duel_field_aux_obj_tile_data_2x1_080cca04) [REF_ADD]
- (080cca08, 06011f60, duel_field_aux_obj_tiles_3x1, init_duel_field_vram_layout_ptr_duel_field_aux_obj_tiles_3x1_080cca08) [REF_ADD]
- (080cca0c, 0985337c, duel_field_aux_obj_tile_data_3x1, init_duel_field_vram_layout_ptr_duel_field_aux_obj_tile_data_3x1_080cca0c) [REF_ADD]
- (080cca10, 050002e0, duel_field_panel_obj_palette_ram, init_duel_field_vram_layout_ptr_duel_field_panel_obj_palette_ram_080cca10) [REF_ADD]
- (080cca14, 0985329c, duel_field_panel_obj_palette, init_duel_field_vram_layout_ptr_duel_field_panel_obj_palette_080cca14) [REF_ADD]
- (080cca18, 02023130, gDuelFieldState, init_duel_field_vram_layout_ptr_g_duel_field_state_080cca18) [REF_ADD]
- (080cca20, 06013400, card_selection_panel_label_obj_tiles, init_duel_field_vram_layout_ptr_card_selection_panel_label_obj_tiles_080cca20) [REF_ADD]
- (080cca24, 099082a4, card_count_panel_label_tiles, init_duel_field_vram_layout_ptr_card_count_panel_label_tiles_080cca24) [REF_ADD]
- (080cca28, 06010800, card_selection_panel_overlay_obj_tile, init_duel_field_vram_layout_ptr_card_selection_panel_overlay_obj_tile_080cca28) [REF_ADD]
- (080cca2c, 09ccd2d0, CARD_OVERLAY_TILE_SRC, init_duel_field_vram_layout_ptr_card_overlay_tile_src_080cca2c) [REF_ADD]
- (080cca30, 05000260, OBJ_PALRAM_SLOT_3, init_duel_field_vram_layout_ptr_obj_palram_slot_3_080cca30) [REF_ADD]
- (080cca34, 09850c5c, duel_field_shared_obj_palette, init_duel_field_vram_layout_ptr_duel_field_shared_obj_palette_080cca34) [REF_ADD]
- (080cca54, 02023130, gDuelFieldState, tick_duel_field_fadeout_step_ptr_g_duel_field_state_080cca54) [REF_ADD]
- (080cca78, 02023130, gDuelFieldState, tick_duel_field_fadein_step_ptr_g_duel_field_state_080cca78) [REF_ADD]
- (080cca94, 0201c4e0, gP1LifePoints, tick_duel_field_input_state_ptr_g_p1_life_points_080cca94) [REF_PRESERVE]
- (080ccab4, 02023130, gDuelFieldState, tick_duel_field_input_state_ptr_g_duel_field_state_080ccab4) [REF_ADD]
- (080ccab8, 080ccabc, duel_field_input_state_jump_table, tick_duel_field_input_state_ptr_duel_field_input_state_jump_table_080ccab8) [REF_ADD]
- (080ccabc, 080ccad0, tick_duel_field_input_state_idle, duel_field_input_state_jump_table) [REF_PRESERVE]
- (080ccac0, 080cccc4, tick_duel_field_input_state_menu, anonymous-preserved) [REF_PRESERVE]
- (080ccac4, 080cccdc, tick_duel_field_input_state_description, anonymous-preserved) [REF_PRESERVE]
- (080ccac8, 080cccfc, tick_duel_field_input_state_card_info, anonymous-preserved) [REF_PRESERVE]
- (080ccacc, 080ccd64, tick_duel_field_input_state_card_name, anonymous-preserved) [REF_PRESERVE]
- (080ccb5c, 0201ff30, gCardCtxSlotData, tick_duel_field_input_state_ptr_g_card_ctx_slot_data_080ccb5c) [REF_ADD]
- (080ccb60, 03000040, gPrng, tick_duel_field_input_state_ptr_g_prng_080ccb60) [REF_PRESERVE]
- (080ccb64, 02023130, gDuelFieldState, tick_duel_field_input_state_ptr_g_duel_field_state_080ccb64) [REF_ADD]
- (080ccb7c, 02023130, gDuelFieldState, tick_duel_field_input_state_ptr_g_duel_field_state_080ccb7c) [REF_ADD]
- (080ccba4, 0201fe60, gZoneDisplayState, tick_duel_field_input_state_ptr_g_zone_display_state_080ccba4) [REF_ADD]
- (080ccbdc, 02023130, gDuelFieldState, tick_duel_field_input_state_ptr_g_duel_field_state_080ccbdc) [REF_ADD]
- (080ccc1c, 0201ff30, gCardCtxSlotData, tick_duel_field_input_state_ptr_g_card_ctx_slot_data_080ccc1c) [REF_ADD]
- (080ccc5c, 03000040, gPrng, tick_duel_field_input_state_ptr_g_prng_080ccc5c) [REF_PRESERVE]
- (080ccc60, 02023130, gDuelFieldState, tick_duel_field_input_state_ptr_g_duel_field_state_080ccc60) [REF_ADD]
- (080cccb8, 02023130, gDuelFieldState, tick_duel_field_input_state_ptr_g_duel_field_state_080cccb8) [REF_ADD]
- (080cccbc, 03000040, gPrng, tick_duel_field_input_state_ptr_g_prng_080cccbc) [REF_PRESERVE]
- (080cccc0, 0201e2a0, gDuelCardCtxBase, tick_duel_field_input_state_ptr_g_duel_card_ctx_base_080cccc0) [REF_ADD]
- (080cccd8, 02023130, gDuelFieldState, tick_duel_field_input_state_ptr_g_duel_field_state_080cccd8) [REF_ADD]
- (080cccf4, 02023130, gDuelFieldState, tick_duel_field_input_state_ptr_g_duel_field_state_080cccf4) [REF_ADD]
- (080ccd54, 03000040, gPrng, tick_duel_field_input_state_ptr_g_prng_080ccd54) [REF_PRESERVE]
- (080ccd5c, 02023130, gDuelFieldState, tick_duel_field_input_state_ptr_g_duel_field_state_080ccd5c) [REF_ADD]
- (080ccda8, 03000040, gPrng, tick_duel_field_input_state_ptr_g_prng_080ccda8) [REF_PRESERVE]
- (080cce98, 02023130, gDuelFieldState, render_duel_field_oam_all_ptr_g_duel_field_state_080cce98) [REF_ADD]
- (080ccea0, 0201f440, gFontState, render_duel_field_oam_all_ptr_g_font_state_080ccea0) [REF_ADD]
- (080ccea4, 0201ff30, gCardCtxSlotData, render_duel_field_oam_all_ptr_g_card_ctx_slot_data_080ccea4) [REF_ADD]
- (080ccea8, 0201c4e0, gP1LifePoints, render_duel_field_oam_all_ptr_g_p1_life_points_080ccea8) [REF_PRESERVE]
- (080cceb0, 02020160, gDuelCtx, render_duel_field_oam_all_ptr_g_duel_ctx_080cceb0) [REF_ADD]

### RENAME_SLOTS

纯RENAME为0。159个自动literal槽与EQ/REF一起设置新Global USER primary。CCABC table base复用target label; CCAC0/CCAC4/CCAC8/CCACC保持匿名。6个原switchD namespace ANALYSIS符号全保留, 新Global USER primary不搬迁或删除旧scoped符号。

### FUNC_RENAME

- (080cc618, sort_zone_oam_entries_to_vram, sort_oam_entries_by_priority), native indeg=3. 实际回写RAM指针指向的OAM缓冲, 原名to_vram错误。
- (080cc694, compute_duel_zone_dir_for_player, resolve_duel_result_from_history), native indeg=3. 三个banner caller传1/2/3, F16结果历史渲染器证实history code; 原区域方向描述错误。
- (080cca80, play_ui_effect_03, tick_duel_field_input_state), native indeg=1. 替换数字UI effect名; 输入/state消费者给出完整职责。

### PLATE

段内17 full rewrite + context08096ECC必要R5联动。所有拟写PLATE/EOL均ASCII且<=500字符。签名只写文档, 不修改真实ABI。完整native Function DTO、registry tuple和每条after文本见F17-Seg-1.plates.tsv。16个instruction EOL见semantic JSON instruction_eol。

## carve 计划 (R7)

仅[09E5ABC8,09E5ABDC),20B。asm/rom.s:2104原始incbin为off0x1E5ABC8,size0x34。前驱[09E5ABB8,09E5ABC8)已结构化, 后继表[09E5ABDC,09E5ABFC)由独立消费者使用。完整保护[09E5ABB8,09E5AC00)72B中carve外的类型、符号、引用、注释、bytes/TMode。

```asm
.global zone_card_list_display_step_table
zone_card_list_display_step_table:
    .word tick_zone_detail_render_step+1
    .word tick_zone_detail_panel_by_anim_state+1
    .word invert_zone_tick_result+1
    .word tick_zone_field_info_panel+1
    .word 0
.incbin "roms/2343.gba", 0x1E5ABDC, 0x20
```

Ghidra首word已有/dword4保持; 后4word data_at=NULL, 只新增4个/dword4。四个非零word新增指向保存odd值的USER DATA ref, null不加ref。不创建odd USER label。4个prospective DEFAULT的public ID/name/namespace/even Function完整前态已封存, 以lossless Python整数进入模型, 不接受未知POST身份。代码槽CC5B0新增DATA ref接通table global label。

## disasm 计划 (R4)

无。不改TMode, 不新建/删除/合并Function, 不改body或ABI。66条高寄存器指令已从ROM原字逐条解码并与native instruction完全相同。

## 新增 constants / 全局

完整解析constants/*.inc等式后复用; 新建19个numeric equate、12个address equate、1个rom.s carve global。0x246现有CARD_IMAGE_TILE_BASE_INDEX为tile index, 本槽经resolve_game_str_ptr读取logical text ID0x246, 不混用。

- constants/duel_field.inc: GAME_STR_YOUR_FUSION_DECK_ID=0x00000246. Logical string0x246, master row447, Your Fusion Deck.
- constants/duel_field.inc: GAME_STR_OPPONENT_FUSION_DECK_ID=0x00000247. Logical string0x247, master row448, Opponent's Fusion Deck.
- constants/duel_field.inc: GAME_STR_CONFIRM_ID=0x0000024e. Logical string0x24e, master row455, Confirm.
- constants/duel_field.inc: GAME_STR_SELECT_CARD_ID=0x0000024f. Logical string0x24f, master row456, Select a card.
- constants/duel_field.inc: GAME_STR_SELECT_UP_TO_N_CARDS_ID=0x00000251. Logical string0x251, master row458, You may select up to %d cards.
- constants/duel_field.inc: DUEL_FIELD_BG0_CONTROL_INIT=0x00001f08. BG0 control: priority0, charblock2, screenblock31,4bpp.
- constants/duel_field.inc: DUEL_FIELD_BG3_CONTROL_INIT=0x00001c0b. BG3 control: priority3, charblock2, screenblock28,4bpp.
- constants/duel_field.inc: DUEL_CTX_LIST_CALLBACK_INDEX_OFF=0x00002f4c. gDuelCtx zone-list callback selector byte offset.
- constants/duel_field.inc: DUEL_CTX_LIST_STEP_OFF=0x00002f4d. gDuelCtx zone-list shared animation step byte offset.
- constants/duel_field.inc: DUEL_CTX_LIST_TARGET_CONTROL_OFF=0x00002f50. gDuelCtx packed target/list control word offset; r0 low8 at bits20:13.
- constants/duel_field.inc: DUEL_CTX_LIST_CONTROL_2F53_OFF=0x00002f53. Packed list-control byte; bits7:5 combine with+0x2f54 low5.
- constants/duel_field.inc: DUEL_CTX_LIST_CONTROL_2F54_OFF=0x00002f54. Packed list-control word; consumed for count and selection fields.
- constants/duel_field.inc: DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF=0x00002f57. Entry count low3 bits occupy byte bits7:5.
- constants/duel_field.inc: DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF=0x00002f58. Entry count high5 bits occupy byte bits4:0; upper bits hold other list control.
- constants/duel_field.inc: DUEL_CTX_LIST_WORK_BYTES=0x00002f5c. Byte size cleared by the zone-list builder and scene reset.
- constants/duel_field.inc: DUEL_CTX_LIST_TARGET_CODE_CLEAR_MASK=0xffe01fff. Clear packed target-code bits20:13, retain all other word bits.
- constants/duel_field.inc: DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK=0xffffe01f. Clear packed entry-count bits12:5, retain all other halfword bits.
- constants/duel_field.inc: OAM_SORT_STACK_FRAME_NEG=0xfffffa00. Signed -0x600 stack allocation for128 temporary12-byte OAM records.
- constants/duel_field.inc: COMPARE_ZONE_OAM_ENTRY_BY_PRIORITY_THUMB_PTR=0x080cc5f5. Thumb callback compare_zone_oam_entry_by_priority+1; raw value must remain odd.
- constants/ewram.inc: gZoneCardListOrder @ 02022d60. u16 zone-card list order initialized to identity indices.
- constants/ewram.inc: gZoneCardListPromptBuffer @ 02022fac. Localized selection prompt destination copied by copy_cstr_to_buf.
- constants/ewram.inc: gZoneCardListCountPackedHi @ 020230b8. Absolute alias of gDuelCtx+0x2f58, low5 count-high bits.
- constants/iwram.inc: gOamWriteBufferPtr @ 030001fc. Pointer cell holding the active OAM write buffer.
- constants/gba_mem.inc: duel_field_panel_obj_palette_ram @ 050002e0. OBJ palette bank7 destination for the duel panel glyphs.
- constants/gba_mem.inc: zone_card_list_lower_bg_map @ 0600f24a. BG screenblock30 at row9,column5; lower animation strip anchor.
- constants/gba_mem.inc: duel_field_aux_obj_tiles_2x1 @ 06010400. OBJ2D destination of the2x1 tile copy.
- constants/gba_mem.inc: duel_field_aux_obj_tiles_3x1 @ 06011f60. OBJ2D destination of the3x1 tile copy.
- constants/rom_data.inc: duel_field_aux_obj_tile_data_2x1 @ 098525fc. Raw2x1,4bpp tile source; copied by tile_2d_row_copy.
- constants/rom_data.inc: duel_field_aux_obj_tile_data_3x1 @ 0985337c. Raw3x1,4bpp tile source; copied by tile_2d_row_copy.
- constants/rom_data.inc: zone_card_list_frame_map_small @ 0988b178. 25x14 list-frame map selected for the small count branch.
- constants/rom_data.inc: zone_card_list_frame_map_large @ 0988b434. 25x14 list-frame map selected for count>5.
- asm/rom.s: zone_card_list_display_step_table @ 09e5abc8. Four odd Thumb callbacks at CC208,CC228,CC340,CC354 and a zero terminator.
- Global code label: duel_field_input_state_jump_table @ 080ccabc. Five even target addresses consumed by MOV pc,r0, retaining Thumb mode.
- Global code label: tick_duel_field_input_state_idle @ 080ccad0. Input-state case0.
- Global code label: tick_duel_field_input_state_menu @ 080cccc4. Input-state case1, action-menu tick.
- Global code label: tick_duel_field_input_state_description @ 080cccdc. Input-state case2, description-window tick.
- Global code label: tick_duel_field_input_state_card_info @ 080cccfc. Input-state case3, card-info transition.
- Global code label: tick_duel_field_input_state_card_name @ 080ccd64. Input-state case4, card-name screen/fade substate.

## §5.1 登记 (Rule 3)

无。

## 消费者证据 (R6)

- 164word逐槽给出源行、原ROM值、真实native完整state和消费者PC, 置信度high。159literal的172个READ源PC与ROM指令解码完全一致。
- asm/21_font_title_scene.s:1934: zero_fill_by_halfword以byte_count为单位, 先除2并处理末尾strb; builder清零0x2f5c字节。
- asm/17_duelfield_pack_frame.s:991/:999: sort读取*[030001FC]后逐项拷6B, 实际目标为RAM OAM缓冲。
- asm/16_duelfield_zone.s:19084: result-history renderer读取相同gPrng+0x241和packed count; 三个banner caller传result1/2/3。
- asm/17_duelfield_pack_frame.s:1584: ROM0x4687=MOV pc,r0, 内部跳表5项保持even; callback literal CC68C保持odd080CC5F5。
- asm/17_duelfield_pack_frame.s:2046与asm/16_duelfield_zone.s:15963: phase==3调用区域slot AOB pass, 不写phase highlight误说明。

## R8

已从ROM使用callee装入的31个4bpp tile及BG palette11重建两张25x14 map。executor与Root均view_image核对: 紫色横条列表面板同有右上手形箭头; 0988B434多底部滚动条, 0988B178无。OBJ双palette只作对照, 新标签保持2x1/3x1结构命名。PNG20,097B/SHA25696e0a8823b0ad9221cc07c5044541a093a235ace81941275b7662220f8704fc5。

## source registry / observer边界

- RenameKnownFunctions.RENAMES中15项精确替换, 080CC5F4/080CC83C/080CCDF4三个缺失项追加。AnnotateDuelFieldZoneInfo.py的EOL_COMMENTS_080CBF0C同步11条ASCII after, 防止重跑恢复旧说明。均由Root source-plan CAS落地。
- 182个primary变化地址=159literal+20target+3Fn。已收集其296条真实入边/283个不同源PC, 再加62个受影响unit/body内既有DEFAULT地址, 形成333个实际owner查询种子。Root ModeB前须完成全observer/property/typed-pointer/default闭包; 不能只保护当前69个函数, 不能把未读取的全局DEFAULT名称依赖计0。
- 新RUN f17-seg1-observer-closure-input-partial-v2.json及独立source-owner/slots输入供Root扩展。语义FINAL与ModeB执行验收分离。

## 求助

无语义求助。独立review和Root完整observer模型、source244/snapshot249/DB15 custody、dry-run与真实byte-identical验收属于后续落地门禁。

## Executor Report: F17-Seg-1
- 槽: EQ=61 REF=103 (ADD77/PRESERVE26) RENAME=0 FUNC_RENAME=3 PLATE=18 (17段内+1context)
- carve=1 (20B,4新增dword/4odd DATA ref/1首dword保持) disasm=0 range §5.1=0
- 新增constants/全局: numeric19,address12,carve global1; 新target USER primary20
- 求助: none
- proposal: doc/dev/refine/F17-Seg-1.proposal.md
