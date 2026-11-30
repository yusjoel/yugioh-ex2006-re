# Refine Proposal: F19-Seg-3 [080e1310..080e2224)

本文件是待独立语义复核的完整提案；不表示模型、原生、源码或保存已获准。

## 段测绘

3860B / 11个既有Function / 206word / 155个源DEFAULT / raw0。51个现有表cell分列为3个ANALYSIS和48个无primary；不得创建case USER或给even MOV-PC值加1。

## 数据块分类与保留

无ROM_INCBIN/.byte。15片已结构化.zero共30B逐byte raw/Thumb1全ROM0引用，25模块机器码/branch/literal扫描无入点，真实Main/Tiny逐字段保持，保留4片原TMode1，其余原值。无R4、类型或新§5.1动作。

## 符号化计划

| source | value | kind | constant/target expression | source label |
|---|---|---|---|---|
| 080e1380 | 02000000 | REF_ADD | EWRAM_BASE | apply_standard_challenge_unlock_at_index_ewram_base_slot_080e1380 |
| 080e1384 | 00006c3c | EQ | GPRNG_CHALLENGE_ENTRY_OFF | apply_standard_challenge_unlock_at_index_gprng_challenge_entry_off_slot_080e1384 |
| 080e1388 | 09e5e620 | REF_ADD | standard_challenge_record_array | apply_standard_challenge_unlock_at_index_standard_challenge_record_array_slot_080e1388 |
| 080e138c | 0000e0fc | EQ | CHALLENGE_UNLOCK_PROGRESS_SEED | apply_standard_challenge_unlock_at_index_challenge_unlock_progress_seed_slot_080e138c |
| 080e13b4 | 03000040 | REF_PRESERVE | gPrng | tick_limited_duel_page_gprng_slot_080e13b4 |
| 080e13b8 | 080e13bc | REF_PRESERVE | switchD_080e13b0__switchdataD_080e13bc | tick_limited_duel_page_switch_table_slot_080e13b8 |
| 080e13bc | 080e13dc | REF_PRESERVE | switchD_080e13b0__caseD_0 | KEEP |
| 080e13c0 | 080e146c | REF_PRESERVE | switchD_080e13b0__caseD_1 | KEEP |
| 080e13c4 | 080e14ac | REF_PRESERVE | switchD_080e13b0__caseD_2 | KEEP |
| 080e13c8 | 080e177c | REF_PRESERVE | switchD_080e13b0__caseD_3 | KEEP |
| 080e13cc | 080e177c | REF_PRESERVE | switchD_080e13b0__caseD_3 | KEEP |
| 080e13d0 | 080e1504 | REF_PRESERVE | switchD_080e13b0__caseD_5 | KEEP |
| 080e13d4 | 080e15fc | REF_PRESERVE | switchD_080e13b0__caseD_6 | KEEP |
| 080e13d8 | 080e1734 | REF_PRESERVE | switchD_080e13b0__caseD_7 | KEEP |
| 080e140c | 02000000 | REF_ADD | EWRAM_BASE | tick_limited_duel_page_ewram_base_slot_080e140c |
| 080e1410 | 00006c2c | EQ | GSETTINGS_OFFSET | tick_limited_duel_page_gsettings_offset_slot_080e1410 |
| 080e1414 | 09dbffe8 | REF_ADD | limited_duel_title_jp | tick_limited_duel_page_limited_duel_title_jp_slot_080e1414 |
| 080e1418 | 0003ab32 | EQ | CHALLENGE_TITLE_ES_FROM_JP_OFF | tick_limited_duel_page_challenge_title_es_from_jp_off_slot_080e1418 |
| 080e1420 | 09deef54 | REF_ADD | limited_duel_title_it | tick_limited_duel_page_limited_duel_title_it_slot_080e1420 |
| 080e1428 | 09de2aae | REF_ADD | limited_duel_title_fr | tick_limited_duel_page_limited_duel_title_fr_slot_080e1428 |
| 080e1430 | 09dd671a | REF_ADD | limited_duel_title_de | tick_limited_duel_page_limited_duel_title_de_slot_080e1430 |
| 080e1494 | 09dcadce | REF_ADD | limited_duel_title_en | tick_limited_duel_page_limited_duel_title_en_slot_080e1494 |
| 080e1498 | 09d33a7c | REF_ADD | limited_duel_challenge_image_blob | tick_limited_duel_page_limited_duel_challenge_image_blob_slot_080e1498 |
| 080e149c | 09e5e620 | REF_ADD | standard_challenge_record_array | tick_limited_duel_page_standard_challenge_record_array_slot_080e149c |
| 080e14a0 | 080e1311 | REF_ADD | apply_standard_challenge_unlock_at_index+1 | tick_limited_duel_page_apply_standard_challenge_unlock_at_index_thumb_slot_080e14a0 |
| 080e14a4 | 03000040 | REF_PRESERVE | gPrng | tick_limited_duel_page_gprng_slot_080e14a4 |
| 080e14a8 | ffc03fff | EQ | CHALLENGE_PAGE_STEP_CLEAR_MASK | tick_limited_duel_page_challenge_page_step_clear_mask_slot_080e14a8 |
| 080e14e0 | 03000040 | REF_PRESERVE | gPrng | tick_limited_duel_page_gprng_slot_080e14e0 |
| 080e14e4 | ffc03fff | EQ | CHALLENGE_PAGE_STEP_CLEAR_MASK | tick_limited_duel_page_challenge_page_step_clear_mask_slot_080e14e4 |
| 080e14fc | 03000040 | REF_PRESERVE | gPrng | tick_limited_duel_page_gprng_slot_080e14fc |
| 080e1500 | ffc03fff | EQ | CHALLENGE_PAGE_STEP_CLEAR_MASK | tick_limited_duel_page_challenge_page_step_clear_mask_slot_080e1500 |
| 080e15d4 | 02029590 | REF_PRESERVE | gMenuState | tick_limited_duel_page_gmenustate_slot_080e15d4 |
| 080e15d8 | 0801f445 | REF_ADD | tick_duel_puzzle_scene_step+1 | tick_limited_duel_page_tick_duel_puzzle_scene_step_thumb_slot_080e15d8 |
| 080e15dc | 03000040 | REF_PRESERVE | gPrng | tick_limited_duel_page_gprng_slot_080e15dc |
| 080e15e0 | 00000202 | EQ | GPRNG_STEP_IDX_OFF | tick_limited_duel_page_gprng_step_idx_off_slot_080e15e0 |
| 080e15e4 | ffffc03f | EQ | GPRNG_STEP_CTR_MASK | tick_limited_duel_page_gprng_step_ctr_mask_slot_080e15e4 |
| 080e15e8 | 00000203 | EQ | GPRNG_FRAME_CTRL_OFF_203 | tick_limited_duel_page_gprng_frame_ctrl_off_203_slot_080e15e8 |
| 080e15ec | 09e5e620 | REF_ADD | standard_challenge_record_array | tick_limited_duel_page_standard_challenge_record_array_slot_080e15ec |
| 080e15f0 | 0000023e | EQ | GPRNG_PACK_FRAME_OFF_23E | tick_limited_duel_page_gprng_pack_frame_off_23e_slot_080e15f0 |
| 080e15f4 | 00000213 | EQ | GPRNG_PRNG_STATE_OFF213 | tick_limited_duel_page_gprng_prng_state_off213_slot_080e15f4 |
| 080e15f8 | ffc03fff | EQ | CHALLENGE_PAGE_STEP_CLEAR_MASK | tick_limited_duel_page_challenge_page_step_clear_mask_slot_080e15f8 |
| 080e1680 | 03000040 | REF_PRESERVE | gPrng | tick_limited_duel_page_gprng_slot_080e1680 |
| 080e1684 | 00000213 | EQ | GPRNG_PRNG_STATE_OFF213 | tick_limited_duel_page_gprng_prng_state_off213_slot_080e1684 |
| 080e1688 | 02029590 | REF_PRESERVE | gMenuState | tick_limited_duel_page_gmenustate_slot_080e1688 |
| 080e168c | 0201e2a0 | REF_ADD | gDuelCardCtxBase | tick_limited_duel_page_gduelcardctxbase_slot_080e168c |
| 080e1690 | 02000000 | REF_ADD | EWRAM_BASE | tick_limited_duel_page_ewram_base_slot_080e1690 |
| 080e1694 | 00006c3c | EQ | GPRNG_CHALLENGE_ENTRY_OFF | tick_limited_duel_page_gprng_challenge_entry_off_slot_080e1694 |
| 080e171c | 02000000 | REF_ADD | EWRAM_BASE | tick_limited_duel_page_ewram_base_slot_080e171c |
| 080e1720 | 00006c3c | EQ | GPRNG_CHALLENGE_ENTRY_OFF | tick_limited_duel_page_gprng_challenge_entry_off_slot_080e1720 |
| 080e1724 | 02029590 | REF_PRESERVE | gMenuState | tick_limited_duel_page_gmenustate_slot_080e1724 |
| 080e1728 | fffffc3f | EQ | CHALLENGE_LIST_MODE_CLEAR_MASK | tick_limited_duel_page_challenge_list_mode_clear_mask_slot_080e1728 |
| 080e172c | 03000040 | REF_PRESERVE | gPrng | tick_limited_duel_page_gprng_slot_080e172c |
| 080e1730 | ffc03fff | EQ | CHALLENGE_PAGE_STEP_CLEAR_MASK | tick_limited_duel_page_challenge_page_step_clear_mask_slot_080e1730 |
| 080e1770 | 02029590 | REF_PRESERVE | gMenuState | tick_limited_duel_page_gmenustate_slot_080e1770 |
| 080e1774 | 03000040 | REF_PRESERVE | gPrng | tick_limited_duel_page_gprng_slot_080e1774 |
| 080e1778 | ffc03fff | EQ | CHALLENGE_PAGE_STEP_CLEAR_MASK | tick_limited_duel_page_challenge_page_step_clear_mask_slot_080e1778 |
| 080e1798 | 09e5e80c | REF_ADD | expert_challenge_record_array | find_expert_challenge_slot_by_id_expert_challenge_record_array_slot_080e1798 |
| 080e17d8 | 080e17dc | REF_PRESERVE | switchD_080e17d6__switchdataD_080e17dc | check_expert_challenge_unlock_condition_switch_table_slot_080e17d8 |
| 080e17dc | 080e1868 | REF_PRESERVE | switchD_080e17d6__caseD_0 | KEEP |
| 080e17e0 | 080e1868 | REF_PRESERVE | switchD_080e17d6__caseD_0 | KEEP |
| 080e17e4 | 080e1868 | REF_PRESERVE | switchD_080e17d6__caseD_0 | KEEP |
| 080e17e8 | 080e1868 | REF_PRESERVE | switchD_080e17d6__caseD_0 | KEEP |
| 080e17ec | 080e1868 | REF_PRESERVE | switchD_080e17d6__caseD_0 | KEEP |
| 080e17f0 | 080e1868 | REF_PRESERVE | switchD_080e17d6__caseD_0 | KEEP |
| 080e17f4 | 080e1868 | REF_PRESERVE | switchD_080e17d6__caseD_0 | KEEP |
| 080e17f8 | 080e1868 | REF_PRESERVE | switchD_080e17d6__caseD_0 | KEEP |
| 080e17fc | 080e1868 | REF_PRESERVE | switchD_080e17d6__caseD_0 | KEEP |
| 080e1800 | 080e1868 | REF_PRESERVE | switchD_080e17d6__caseD_0 | KEEP |
| 080e1804 | 080e186c | REF_PRESERVE | switchD_080e17d6__caseD_a | KEEP |
| 080e1808 | 080e187c | REF_PRESERVE | switchD_080e17d6__caseD_b | KEEP |
| 080e180c | 080e188c | REF_PRESERVE | switchD_080e17d6__caseD_c | KEEP |
| 080e1810 | 080e189c | REF_PRESERVE | switchD_080e17d6__caseD_d | KEEP |
| 080e1814 | 080e18ac | REF_PRESERVE | switchD_080e17d6__caseD_e | KEEP |
| 080e1818 | 080e18bc | REF_PRESERVE | switchD_080e17d6__caseD_f | KEEP |
| 080e181c | 080e18cc | REF_PRESERVE | switchD_080e17d6__caseD_10 | KEEP |
| 080e1820 | 080e18da | REF_PRESERVE | switchD_080e17d6__caseD_11 | KEEP |
| 080e1824 | 080e18e8 | REF_PRESERVE | switchD_080e17d6__caseD_12 | KEEP |
| 080e1828 | 080e18f6 | REF_PRESERVE | switchD_080e17d6__caseD_13 | KEEP |
| 080e182c | 080e1904 | REF_PRESERVE | switchD_080e17d6__caseD_14 | KEEP |
| 080e1830 | 080e1912 | REF_PRESERVE | switchD_080e17d6__caseD_15 | KEEP |
| 080e1834 | 080e1920 | REF_PRESERVE | switchD_080e17d6__caseD_16 | KEEP |
| 080e1838 | 080e192e | REF_PRESERVE | switchD_080e17d6__caseD_17 | KEEP |
| 080e183c | 080e193c | REF_PRESERVE | switchD_080e17d6__caseD_18 | KEEP |
| 080e1840 | 080e194a | REF_PRESERVE | switchD_080e17d6__caseD_19 | KEEP |
| 080e1844 | 080e1958 | REF_PRESERVE | switchD_080e17d6__caseD_1a | KEEP |
| 080e1848 | 080e1966 | REF_PRESERVE | switchD_080e17d6__caseD_1b | KEEP |
| 080e184c | 080e1974 | REF_PRESERVE | switchD_080e17d6__caseD_1c | KEEP |
| 080e1850 | 080e1982 | REF_PRESERVE | switchD_080e17d6__caseD_1d | KEEP |
| 080e1854 | 080e1990 | REF_PRESERVE | switchD_080e17d6__caseD_1e | KEEP |
| 080e1858 | 080e199e | REF_PRESERVE | switchD_080e17d6__caseD_1f | KEEP |
| 080e185c | 080e19ac | REF_PRESERVE | switchD_080e17d6__caseD_20 | KEEP |
| 080e1860 | 080e19ba | REF_PRESERVE | switchD_080e17d6__caseD_21 | KEEP |
| 080e1864 | 080e19c8 | REF_PRESERVE | switchD_080e17d6__caseD_22 | KEEP |
| 080e1a40 | 02000000 | REF_ADD | EWRAM_BASE | apply_expert_challenge_unlock_at_index_ewram_base_slot_080e1a40 |
| 080e1a44 | 00006c3c | EQ | GPRNG_CHALLENGE_ENTRY_OFF | apply_expert_challenge_unlock_at_index_gprng_challenge_entry_off_slot_080e1a44 |
| 080e1a48 | 09e5e80c | REF_ADD | expert_challenge_record_array | apply_expert_challenge_unlock_at_index_expert_challenge_record_array_slot_080e1a48 |
| 080e1a4c | 0000e0fc | EQ | CHALLENGE_UNLOCK_PROGRESS_SEED | apply_expert_challenge_unlock_at_index_challenge_unlock_progress_seed_slot_080e1a4c |
| 080e1a74 | 03000040 | REF_PRESERVE | gPrng | tick_duel_puzzle_page_gprng_slot_080e1a74 |
| 080e1a78 | 080e1a7c | REF_PRESERVE | switchD_080e1a70__switchdataD_080e1a7c | tick_duel_puzzle_page_switch_table_slot_080e1a78 |
| 080e1a7c | 080e1a9c | REF_PRESERVE | switchD_080e1a70__caseD_0 | KEEP |
| 080e1a80 | 080e1b2c | REF_PRESERVE | switchD_080e1a70__caseD_1 | KEEP |
| 080e1a84 | 080e1b6c | REF_PRESERVE | switchD_080e1a70__caseD_2 | KEEP |
| 080e1a88 | 080e1e00 | REF_PRESERVE | switchD_080e1a70__caseD_3 | KEEP |
| 080e1a8c | 080e1e00 | REF_PRESERVE | switchD_080e1a70__caseD_3 | KEEP |
| 080e1a90 | 080e1bc4 | REF_PRESERVE | switchD_080e1a70__caseD_5 | KEEP |
| 080e1a94 | 080e1cac | REF_PRESERVE | switchD_080e1a70__caseD_6 | KEEP |
| 080e1a98 | 080e1dd4 | REF_PRESERVE | switchD_080e1a70__caseD_7 | KEEP |
| 080e1acc | 02000000 | REF_ADD | EWRAM_BASE | tick_duel_puzzle_page_ewram_base_slot_080e1acc |
| 080e1ad0 | 00006c2c | EQ | GSETTINGS_OFFSET | tick_duel_puzzle_page_gsettings_offset_slot_080e1ad0 |
| 080e1ad4 | 09dbffda | REF_ADD | duel_puzzle_title_jp | tick_duel_puzzle_page_duel_puzzle_title_jp_slot_080e1ad4 |
| 080e1ad8 | 0003ab30 | EQ | DUEL_PUZZLE_TITLE_ES_FROM_JP_OFF | tick_duel_puzzle_page_duel_puzzle_title_es_from_jp_off_slot_080e1ad8 |
| 080e1ae0 | 09deef46 | REF_ADD | duel_puzzle_title_it | tick_duel_puzzle_page_duel_puzzle_title_it_slot_080e1ae0 |
| 080e1ae8 | 09de2aa2 | REF_ADD | duel_puzzle_title_fr | tick_duel_puzzle_page_duel_puzzle_title_fr_slot_080e1ae8 |
| 080e1af0 | 09dd670e | REF_ADD | duel_puzzle_title_de | tick_duel_puzzle_page_duel_puzzle_title_de_slot_080e1af0 |
| 080e1b54 | 09dcadc2 | REF_ADD | duel_puzzle_title_en | tick_duel_puzzle_page_duel_puzzle_title_en_slot_080e1b54 |
| 080e1b58 | 09d04894 | REF_ADD | duel_puzzle_challenge_image_blob | tick_duel_puzzle_page_duel_puzzle_challenge_image_blob_slot_080e1b58 |
| 080e1b5c | 09e5e80c | REF_ADD | expert_challenge_record_array | tick_duel_puzzle_page_expert_challenge_record_array_slot_080e1b5c |
| 080e1b60 | 080e19e1 | REF_ADD | apply_expert_challenge_unlock_at_index+1 | tick_duel_puzzle_page_apply_expert_challenge_unlock_at_index_thumb_slot_080e1b60 |
| 080e1b64 | 03000040 | REF_PRESERVE | gPrng | tick_duel_puzzle_page_gprng_slot_080e1b64 |
| 080e1b68 | ffc03fff | EQ | CHALLENGE_PAGE_STEP_CLEAR_MASK | tick_duel_puzzle_page_challenge_page_step_clear_mask_slot_080e1b68 |
| 080e1ba0 | 03000040 | REF_PRESERVE | gPrng | tick_duel_puzzle_page_gprng_slot_080e1ba0 |
| 080e1ba4 | ffc03fff | EQ | CHALLENGE_PAGE_STEP_CLEAR_MASK | tick_duel_puzzle_page_challenge_page_step_clear_mask_slot_080e1ba4 |
| 080e1bbc | 03000040 | REF_PRESERVE | gPrng | tick_duel_puzzle_page_gprng_slot_080e1bbc |
| 080e1bc0 | ffc03fff | EQ | CHALLENGE_PAGE_STEP_CLEAR_MASK | tick_duel_puzzle_page_challenge_page_step_clear_mask_slot_080e1bc0 |
| 080e1c84 | 02029590 | REF_PRESERVE | gMenuState | tick_duel_puzzle_page_gmenustate_slot_080e1c84 |
| 080e1c88 | 0801fec1 | REF_ADD | run_duel_puzzle_scene_state_machine+1 | tick_duel_puzzle_page_run_duel_puzzle_scene_state_machine_thumb_slot_080e1c88 |
| 080e1c8c | 03000040 | REF_PRESERVE | gPrng | tick_duel_puzzle_page_gprng_slot_080e1c8c |
| 080e1c90 | 00000202 | EQ | GPRNG_STEP_IDX_OFF | tick_duel_puzzle_page_gprng_step_idx_off_slot_080e1c90 |
| 080e1c94 | ffffc03f | EQ | GPRNG_STEP_CTR_MASK | tick_duel_puzzle_page_gprng_step_ctr_mask_slot_080e1c94 |
| 080e1c98 | 09e5e80c | REF_ADD | expert_challenge_record_array | tick_duel_puzzle_page_expert_challenge_record_array_slot_080e1c98 |
| 080e1c9c | 00007530 | EQ | EXPERT_CHALLENGE_ID_BASE | tick_duel_puzzle_page_expert_challenge_id_base_slot_080e1c9c |
| 080e1ca0 | 0000023e | EQ | GPRNG_PACK_FRAME_OFF_23E | tick_duel_puzzle_page_gprng_pack_frame_off_23e_slot_080e1ca0 |
| 080e1ca4 | 00000213 | EQ | GPRNG_PRNG_STATE_OFF213 | tick_duel_puzzle_page_gprng_prng_state_off213_slot_080e1ca4 |
| 080e1ca8 | ffc03fff | EQ | CHALLENGE_PAGE_STEP_CLEAR_MASK | tick_duel_puzzle_page_challenge_page_step_clear_mask_slot_080e1ca8 |
| 080e1d18 | 03000040 | REF_PRESERVE | gPrng | tick_duel_puzzle_page_gprng_slot_080e1d18 |
| 080e1d1c | 00000213 | EQ | GPRNG_PRNG_STATE_OFF213 | tick_duel_puzzle_page_gprng_prng_state_off213_slot_080e1d1c |
| 080e1d20 | 0201e2a0 | REF_ADD | gDuelCardCtxBase | tick_duel_puzzle_page_gduelcardctxbase_slot_080e1d20 |
| 080e1d24 | 02000000 | REF_ADD | EWRAM_BASE | tick_duel_puzzle_page_ewram_base_slot_080e1d24 |
| 080e1d28 | 02029590 | REF_PRESERVE | gMenuState | tick_duel_puzzle_page_gmenustate_slot_080e1d28 |
| 080e1d2c | 00006c3c | EQ | GPRNG_CHALLENGE_ENTRY_OFF | tick_duel_puzzle_page_gprng_challenge_entry_off_slot_080e1d2c |
| 080e1dbc | 02000000 | REF_ADD | EWRAM_BASE | tick_duel_puzzle_page_ewram_base_slot_080e1dbc |
| 080e1dc0 | 02029590 | REF_PRESERVE | gMenuState | tick_duel_puzzle_page_gmenustate_slot_080e1dc0 |
| 080e1dc4 | 00006c3c | EQ | GPRNG_CHALLENGE_ENTRY_OFF | tick_duel_puzzle_page_gprng_challenge_entry_off_slot_080e1dc4 |
| 080e1dc8 | fffffc3f | EQ | CHALLENGE_LIST_MODE_CLEAR_MASK | tick_duel_puzzle_page_challenge_list_mode_clear_mask_slot_080e1dc8 |
| 080e1dcc | 03000040 | REF_PRESERVE | gPrng | tick_duel_puzzle_page_gprng_slot_080e1dcc |
| 080e1dd0 | ffc03fff | EQ | CHALLENGE_PAGE_STEP_CLEAR_MASK | tick_duel_puzzle_page_challenge_page_step_clear_mask_slot_080e1dd0 |
| 080e1df8 | 03000040 | REF_PRESERVE | gPrng | tick_duel_puzzle_page_gprng_slot_080e1df8 |
| 080e1dfc | ffc03fff | EQ | CHALLENGE_PAGE_STEP_CLEAR_MASK | tick_duel_puzzle_page_challenge_page_step_clear_mask_slot_080e1dfc |
| 080e1ebc | 03000040 | REF_PRESERVE | gPrng | load_challenge_bitmap_and_obj_resources_gprng_slot_080e1ebc |
| 080e1ec0 | 02039eb0 | REF_ADD | gSceneWorkArea | load_challenge_bitmap_and_obj_resources_gsceneworkarea_slot_080e1ec0 |
| 080e1ec4 | 02029eb0 | REF_ADD | gVijaState | load_challenge_bitmap_and_obj_resources_gvijastate_slot_080e1ec4 |
| 080e1ec8 | 0400000c | REF_PRESERVE | BG2CNT | load_challenge_bitmap_and_obj_resources_bg2cnt_slot_080e1ec8 |
| 080e1ecc | 09dae9a4 | REF_ADD | challenge_mode4_background_descriptor | load_challenge_bitmap_and_obj_resources_challenge_mode4_background_descriptor_slot_080e1ecc |
| 080e1ed0 | 06014000 | REF_ADD | AOB_CARD_TILE_VRAM | load_challenge_bitmap_and_obj_resources_aob_card_tile_vram_slot_080e1ed0 |
| 080e1ed4 | 05000200 | REF_ADD | OBJ_PALRAM_BASE | load_challenge_bitmap_and_obj_resources_obj_palram_base_slot_080e1ed4 |
| 080e1ed8 | 09db81ac | REF_ADD | challenge_obj_palette_0 | load_challenge_bitmap_and_obj_resources_challenge_obj_palette_0_slot_080e1ed8 |
| 080e1edc | 09db81cc | REF_ADD | challenge_obj_tiles_0 | load_challenge_bitmap_and_obj_resources_challenge_obj_tiles_0_slot_080e1edc |
| 080e1ee0 | 05000220 | EQ | OBJ_PAL_SLOT_1 | load_challenge_bitmap_and_obj_resources_obj_pal_slot_1_slot_080e1ee0 |
| 080e1ee4 | 09db89cc | REF_ADD | challenge_obj_palette_1 | load_challenge_bitmap_and_obj_resources_challenge_obj_palette_1_slot_080e1ee4 |
| 080e1ee8 | 06016000 | REF_ADD | BANNER_TILE_VRAM | load_challenge_bitmap_and_obj_resources_banner_tile_vram_slot_080e1ee8 |
| 080e1eec | 09db89ec | REF_ADD | challenge_obj_tiles_1 | load_challenge_bitmap_and_obj_resources_challenge_obj_tiles_1_slot_080e1eec |
| 080e1ef0 | 05000240 | EQ | OBJ_PAL_ICON_BASE | load_challenge_bitmap_and_obj_resources_obj_pal_icon_base_slot_080e1ef0 |
| 080e1ef4 | 09db99ec | REF_ADD | challenge_obj_palette_2 | load_challenge_bitmap_and_obj_resources_challenge_obj_palette_2_slot_080e1ef4 |
| 080e1ef8 | 06016200 | REF_ADD | vram_obj_tile_base_16200 | load_challenge_bitmap_and_obj_resources_vram_obj_tile_base_16200_slot_080e1ef8 |
| 080e1efc | 09db9a0c | REF_ADD | challenge_obj_tiles_2 | load_challenge_bitmap_and_obj_resources_challenge_obj_tiles_2_slot_080e1efc |
| 080e1ffc | 02006ed0 | REF_ADD | gFontJpCtx | render_centered_text_to_obj_tiles_gfontjpctx_slot_080e1ffc |
| 080e2000 | 02000000 | REF_ADD | EWRAM_BASE | render_centered_text_to_obj_tiles_ewram_base_slot_080e2000 |
| 080e2004 | 00006c2c | EQ | GSETTINGS_OFFSET | render_centered_text_to_obj_tiles_gsettings_offset_slot_080e2004 |
| 080e2008 | 09e5f854 | REF_PRESERVE | font_jp_base_table | render_centered_text_to_obj_tiles_font_jp_base_table_slot_080e2008 |
| 080e204c | 06010000 | REF_ADD | OBJ_TILE_VRAM_BASE | render_centered_text_to_obj_tiles_obj_tile_vram_base_slot_080e204c |
| 080e207c | 02000000 | REF_ADD | EWRAM_BASE | render_survival_duel_menu_labels_ewram_base_slot_080e207c |
| 080e2080 | 00006c2c | EQ | GSETTINGS_OFFSET | render_survival_duel_menu_labels_gsettings_offset_slot_080e2080 |
| 080e2084 | 09dc0006 | REF_ADD | survival_duel_title_jp | render_survival_duel_menu_labels_survival_duel_title_jp_slot_080e2084 |
| 080e2088 | 0003ab32 | EQ | CHALLENGE_TITLE_ES_FROM_JP_OFF | render_survival_duel_menu_labels_challenge_title_es_from_jp_off_slot_080e2088 |
| 080e2090 | 09deef70 | REF_ADD | survival_duel_title_it | render_survival_duel_menu_labels_survival_duel_title_it_slot_080e2090 |
| 080e2098 | 09de2ac8 | REF_ADD | survival_duel_title_fr | render_survival_duel_menu_labels_survival_duel_title_fr_slot_080e2098 |
| 080e20a0 | 09dd6740 | REF_ADD | survival_duel_title_de | render_survival_duel_menu_labels_survival_duel_title_de_slot_080e20a0 |
| 080e20e4 | 09dcade8 | REF_ADD | survival_duel_title_en | render_survival_duel_menu_labels_survival_duel_title_en_slot_080e20e4 |
| 080e20e8 | 0000010f | EQ | CHALLENGE_TEXT_ATTR_PAIR_01_0F | render_survival_duel_menu_labels_challenge_text_attr_pair_01_0f_slot_080e20e8 |
| 080e20ec | 02000000 | REF_ADD | EWRAM_BASE | render_survival_duel_menu_labels_ewram_base_slot_080e20ec |
| 080e20f0 | 00006c2c | EQ | GSETTINGS_OFFSET | render_survival_duel_menu_labels_gsettings_offset_slot_080e20f0 |
| 080e20f4 | 09dc0188 | REF_ADD | survival_duel_best_record_format_jp | render_survival_duel_menu_labels_survival_duel_best_record_format_jp_slot_080e20f4 |
| 080e20f8 | 0003ab6e | EQ | SURVIVAL_RECORD_ES_FROM_JP_OFF | render_survival_duel_menu_labels_survival_record_es_from_jp_off_slot_080e20f8 |
| 080e2100 | 09def128 | REF_ADD | survival_duel_best_record_format_it | render_survival_duel_menu_labels_survival_duel_best_record_format_it_slot_080e2100 |
| 080e2108 | 09de2c94 | REF_ADD | survival_duel_best_record_format_fr | render_survival_duel_menu_labels_survival_duel_best_record_format_fr_slot_080e2108 |
| 080e2110 | 09dd6912 | REF_ADD | survival_duel_best_record_format_de | render_survival_duel_menu_labels_survival_duel_best_record_format_de_slot_080e2110 |
| 080e2164 | 09dcaf5a | REF_ADD | survival_duel_best_record_format_en | render_survival_duel_menu_labels_survival_duel_best_record_format_en_slot_080e2164 |
| 080e2168 | 02000000 | REF_ADD | EWRAM_BASE | render_survival_duel_menu_labels_ewram_base_slot_080e2168 |
| 080e216c | 00006e34 | EQ | PACK_UNLOCK_COUNTER_EWRAM_OFF | render_survival_duel_menu_labels_pack_unlock_counter_ewram_off_slot_080e216c |
| 080e2170 | 00000a01 | EQ | CHALLENGE_TEXT_ATTR_PAIR_0A_01 | render_survival_duel_menu_labels_challenge_text_attr_pair_0a_01_slot_080e2170 |
| 080e2174 | 00006c2c | EQ | GSETTINGS_OFFSET | render_survival_duel_menu_labels_gsettings_offset_slot_080e2174 |
| 080e2178 | 09dc0170 | REF_ADD | survival_duel_cancel_text_jp | render_survival_duel_menu_labels_survival_duel_cancel_text_jp_slot_080e2178 |
| 080e217c | 0003ab68 | EQ | SURVIVAL_CANCEL_ES_FROM_JP_OFF | render_survival_duel_menu_labels_survival_cancel_es_from_jp_off_slot_080e217c |
| 080e2184 | 09def10c | REF_ADD | survival_duel_cancel_text_it | render_survival_duel_menu_labels_survival_duel_cancel_text_it_slot_080e2184 |
| 080e218c | 09de2c7c | REF_ADD | survival_duel_cancel_text_fr | render_survival_duel_menu_labels_survival_duel_cancel_text_fr_slot_080e218c |
| 080e2194 | 09dd68ee | REF_ADD | survival_duel_cancel_text_de | render_survival_duel_menu_labels_survival_duel_cancel_text_de_slot_080e2194 |
| 080e21d4 | 09dcaf40 | REF_ADD | survival_duel_cancel_text_en | render_survival_duel_menu_labels_survival_duel_cancel_text_en_slot_080e21d4 |
| 080e21d8 | 02000000 | REF_ADD | EWRAM_BASE | render_survival_duel_menu_labels_ewram_base_slot_080e21d8 |
| 080e21dc | 00006c2c | EQ | GSETTINGS_OFFSET | render_survival_duel_menu_labels_gsettings_offset_slot_080e21dc |
| 080e21e0 | 09dc0168 | REF_ADD | survival_duel_start_text_jp | render_survival_duel_menu_labels_survival_duel_start_text_jp_slot_080e21e0 |
| 080e21e4 | 0003ab66 | EQ | SURVIVAL_START_ES_FROM_JP_OFF | render_survival_duel_menu_labels_survival_start_es_from_jp_off_slot_080e21e4 |
| 080e21ec | 09def102 | REF_ADD | survival_duel_start_text_it | render_survival_duel_menu_labels_survival_duel_start_text_it_slot_080e21ec |
| 080e21f4 | 09de2c72 | REF_ADD | survival_duel_start_text_fr | render_survival_duel_menu_labels_survival_duel_start_text_fr_slot_080e21f4 |
| 080e21fc | 09dd68e8 | REF_ADD | survival_duel_start_text_de | render_survival_duel_menu_labels_survival_duel_start_text_de_slot_080e21fc |
| 080e221c | 09dcaf3a | REF_ADD | survival_duel_start_text_en | render_survival_duel_menu_labels_survival_duel_start_text_en_slot_080e221c |
| 080e2220 | 00000a01 | EQ | CHALLENGE_TEXT_ATTR_PAIR_0A_01 | render_survival_duel_menu_labels_challenge_text_attr_pair_0a_01_slot_080e2220 |

53EQ全部新增槽绑定，21名字=11新数值对象+10精确复用；73新DATA须原出边全空，80PRESERVE完整保原引用core。155源DEFAULT和40目标(12DEFAULT+28真实EMPTY)共195USER；无新DEFAULT或Function。

## Function误名订正与PLATE

- 080e1310 apply_standard_challenge_unlock_by_id -> apply_standard_challenge_unlock_at_index。理由: Incoming argument is a local index, not an external ID.
- 080e1390 enter_limited_duel_page -> tick_limited_duel_page。理由: The eight-case routine is ticked across frames.
- 080e19e0 apply_expert_challenge_unlock_by_id -> apply_expert_challenge_unlock_at_index。理由: Incoming argument is a local index, not an external ID.
- 080e1a50 enter_duel_puzzle_page -> tick_duel_puzzle_page。理由: The eight-case routine is ticked across frames.
- 080e1e0c copy_bg_tile_data_to_vram -> copy_indexed_bitmap_and_palette_to_vram。理由: Actual indexed bitmap/palette, OBJ VRAM or localized Survival Duel operation contradicts the old name.
- 080e1e3c init_duel_puzzle_scene_vram -> load_challenge_bitmap_and_obj_resources。理由: Actual indexed bitmap/palette, OBJ VRAM or localized Survival Duel operation contradicts the old name.
- 080e1f00 render_string_to_bg_tile_row -> render_centered_text_to_obj_tiles。理由: Actual indexed bitmap/palette, OBJ VRAM or localized Survival Duel operation contradicts the old name.
- 080e2050 render_duel_puzzle_scene_labels -> render_survival_duel_menu_labels。理由: Actual indexed bitmap/palette, OBJ VRAM or localized Survival Duel operation contradicts the old name.

### 0801f3e8 find_deck_record_index_by_key (external_R5_only)

Search deck_record_table using32-byte stride and compare each first u16 with incoming r0. Test indices0..120 inclusive; return the first matching index or-1. Used by tick_limited_duel_page, tick_duel_puzzle_page, enter_theme_duel_page and card-tile upload callers. This function does not truncate the incoming key.

### 080e1310 apply_standard_challenge_unlock_at_index (owned)

Take local standard-challenge index r0, not an external ID. Inspect low2 progress bits at EWRAM+6C3C+4*(r0+35). If zero, read the ID from the12-byte standard record and call check_standard_challenge_unlock_condition. Any nonzero result sets the low bits to3; record type7 also rebuilds the upper progress field from seed0xE0FC. Return the final low2 bits. No index bounds check is performed.

### 080e1390 tick_limited_duel_page (owned)

Tick the Limited Duel page using bits21:14 at gPrng+0x200 and eight even MOV-PC cases. Initialize the localized title and41 standard records, run the shared selector/display transitions, launch callback0801F444+1 after selection, and update progress at EWRAM+6C3C+4*(35+selection). Return0 during active states; the terminal/default state forwards tick_pack_fadein.

### 080e1788 get_expert_challenge_count (owned)

Return35, the number of12-byte records in expert_challenge_record_array.

### 080e178c find_expert_challenge_slot_by_id (owned)

Scan35 records at expert_challenge_record_array, advancing12 bytes per record. Compare the first u16 with the full incoming r0; return the zero-based matching slot or-1. The incoming ID is not truncated to u16 by this routine.

### 080e17bc check_expert_challenge_unlock_condition (owned)

Map external ID r0 with find_expert_challenge_slot_by_id; return0 if the result is outside0..34. Slots0..9 return1. Slots10..19 require count_duel_puzzle_victories(0)>4,9,...,49; slots20..34 require it>59,69,...,199. Comparisons are signed and strictly greater. Return1 when the selected threshold is met, otherwise0.

### 080e19e0 apply_expert_challenge_unlock_at_index (owned)

Take local expert-challenge index r0, not an external ID. Inspect low2 progress bits at EWRAM+6C3C+4*r0. If zero, load the ID from the12-byte expert record and call check_expert_challenge_unlock_condition. Any nonzero result sets the low bits to3 and rebuilds the upper progress field from seed0xE0FC. Return the final low2 bits; no index bounds check is performed.

### 080e1a50 tick_duel_puzzle_page (owned)

Tick the Duel Puzzle page using bits21:14 at gPrng+0x200 and eight even MOV-PC cases. Initialize the localized Duel Puzzle title and35 expert-table records, run the shared selector/display transitions, and launch callback0801FEC0+1 after selection. Update progress at EWRAM+6C3C+4*selection. Return0 during active states; the terminal/default state forwards tick_pack_fadein.

### 080e1e0c copy_indexed_bitmap_and_palette_to_vram (owned)

Copy the indexed bitmap descriptor in r0. Read palette_count=u16[r0], palette=r0+4, then width/height at palette+2*palette_count. Copy width*height pixel bytes after that size header to06000000, then palette_count*2 bytes to05000000. The current descriptor is240x1608bpp with255 BGR555 colors. Sizes passed to copy_bytes_by_halfword are bytes, not halfwords.

### 080e1e3c load_challenge_bitmap_and_obj_resources (owned)

Load shared challenge bitmap/OBJ resources: set gPrng+0x174=1, write DISPCNT=4, reset display state, bind context02029EB0 and set BG2CNT=1. Copy the240x160 indexed bitmap descriptor at09DAE9A4, clear0x4000 bytes at06014000, then load three16-color OBJ palettes and tile blocks at06014000/06016000/06016200. The row copies use1024-byte destination stride.

### 080e1f00 render_centered_text_to_obj_tiles (owned)

Render a centered string to OBJ tiles at06010000+32*u16(r1). Low/high bytes of u16(r0) give line-buffer width/height in tiles. Low/high bytes of u16(r3) feed the text attributes; r2 selects the offset shadow pass. Measure the string, apply the narrower-font fallback and center it, then write the line buffer. The fifth argument is the string pointer. This is an OBJ path, not BG tile VRAM.

### 080e2050 render_survival_duel_menu_labels (owned)

Render the localized Survival Duel title, Best record:%d win(s) template, Cancel and Start labels using render_centered_text_to_obj_tiles. Select strings with gSettings low3 bits and expand the saved u16 at EWRAM+6E34 into a stack buffer for the record row. Packed line dimensions, OBJ tile indices, shadow flag and text attributes are separate arguments; the apparent coordinate words are not screen X/Y pairs.

### 080e2224 render_duel_puzzle_score_text_to_bg (external_R5_only)

Render five localized Survival Duel result rows through render_centered_text_to_obj_tiles: title, Best record:%d win(s), LP:%d / %d win(s), Finish and Continue. Expand the record row from saved EWRAM+6E34. For the LP/win row, unsigned-clamp gMenuState+24C to99999999 and use u16(gMenuState+24A) in two formatting stages. Preserve the existing OBJ tile indices and packed line/text-attribute arguments; retain this Function's legacy name.

### 080e7294 init_pack_scene_card_list_fields (external_R5_only)

Store r0/r1/r2 in gMenuState+14/+18/+1C, the fifth argument byte in+31 and the sixth argument callback in+20. Preserve bit0 of+24; for each index below r3, call the callback if nonnull and record the last passing index as(index+1)<<1 while retaining bit0. Used by tick_limited_duel_page, tick_duel_puzzle_page and enter_theme_duel_page.

### 080e7370 init_pack_scene_display (external_R5_only)

On the first call, set gMenuState+24 bit0, call init_scene_pack_hardware_regs and init_pack_card_list_vram_and_sprites, then return0. Later calls OR0x1F00 into DISPCNT and return tick_blend_step_by_delta(4). Shared by tick_limited_duel_page, tick_duel_puzzle_page and enter_theme_duel_page.

### 080e73b4 tick_duel_card_select_page (external_R5_only)

Tick the shared challenge-card selector called by tick_limited_duel_page, tick_duel_puzzle_page and enter_theme_duel_page. Poll the cursor or advance an active scroll; invoke the registered selection callback before evaluating/displaying the chosen record. gMenuState+2E controls the animation substate. Return0 while waiting,1 for accepted selection or2 for leaving.

### 080e7954 invoke_pack_scene_frame_callback (external_R5_only)

If gMenuState+234 has a callback, invoke it with argument+238 and store the result at+23C. Return0 when result bit8(0x100) is set, otherwise1; a missing callback also returns1. Used by tick_limited_duel_page, tick_duel_puzzle_page and the other existing challenge-page callers. This wrapper tests bit8, not bit7.

### 080f9c88 init_puzzle_wram_then_copy (external_R5_only)

Call init_puzzle_wram_and_checksum, then copy_with_waitcnt_and_verify_loop with source02000000, destination0E000000 and byte count0x6ED0. Used by tick_duel_puzzle_page, tick_limited_duel_page and enter_theme_duel_page. Preserve its existing save-memory transfer and return behavior.

## 消费者与C5证据

本段区分41条Limited Duel记录页、35条Duel Puzzle记录页、以及直接英文Survival Duel/Best record/Start/Cancel菜单。E1310/E19E0接收local index；E17BC使用signed严格大于阈值。E1E0C为indexed8bpp bitmap/palette复制；E1E3C保持中性共享资源名；E1F00写06010000+32*OBJ tile index，packed宽高与text属性分栏，不保证任意字符串fit。

全部6913 GNU定义已求值；对同值的不同字段/参数域明确拒复用。PACK_UNLOCK_COUNTER_EWRAM_OFF复用精确同一02006E34保存u16，本处将其格式化为Survival Duel best record；不改旧equate定义。

每槽完整消费者PC/file:line在primitive words[].consumer_evidence。新40target before使用当前927wrapper的all4588-source列表，原类型/符号/引用逐字段保留；28EMPTY是真实primaryNone/symbols[]/count0三重证据，不合成DEFAULT。

## 全域名字与typed闭包

完整84620 named目录对12个DEFAULT target旧名、各原dtype内部身份和8个Function旧名/qualified_name扫描。额外PTR/内部data-offcut身份均0；仅2个既有odd DEFAULT(E1311/E19E1)随名字被动投影，其余6个缺失odd不创建。730是显式Fn请求，working F/FA实际去重为735；1F444等wrapper-only完整真实Function不伪塞入730数组。

2603 typed拓扑/原序不变，仅16个既有源primary显示字段按批准USER变动，target typed metadata0。incoming拟27548->27621。全局拟84648=40163static+44485dynamic/F5415；195实际ID由Root运行后绑定，无序列或最大值假设。

## R7与Source-only落地约束

新carve0/type0，旧148manual word+62halfword完整保持；489pins/129ANALYSIS/CAMP2/OPP1、621norm/283finite gaps/2joins继承。本段currentSourceOnly54=3base literal+51case，独立于129旧项，不做generic alias或Native ref/type动作，不预测新增pin数量。

Registry18行精确3REPLACE+15APPEND至2149；owned8名字另同步两CSV和TXT。GNU新增11numeric+40address。全部37934 annotatedWORD与ROM实值扫描，域外15处仅Source候选，五处额外真实getter证据必绑；ordinary Native动作不扩。

export_main_menu.py与data/main-menu.s各两个旧名字token同步，保THUMB+1与原ROM值，不加兼容alias。不可变baseline353不改，未来phase357=353+canonical3+现有生成消费者1。资产18200只投影data/main-menu.s这一个批准文本after，其他18199全字段/哈希保持；不force-add生成data文件。

## R8

Root已实际查看mode4背景与三个OBJ atlas；全部palette/tile rawhash、4bpp低nibble先、15bit bitrep和背景240x160对应真实消费者。atlas0仅8x8诊断排布，不声称一个运行时64x64对象，不以PNG猜共享资源所属场景。

## R9与后续门禁

当前仅提案；不运行模型、Program、源码或构建。独审后由Root完成完整模型、真实回滚、唯一保存、新进程/独立Java、Source正逆、49资产与33554432B全ROM byte equality。历史positive-reference backlog1与独立R5-DDDD4 OPEN保持，严格提交后继续Seg4，不push。

## 证据记录

Primitive: `output/refine-run-20261130-f19/f19-seg3-semantic-primitives-v1.json` / `07c04858dc82468062634e311d07032ee39a3683d40734680000fe5f06b54fc8`。
Before: `output/refine-run-20261130-f19/root-f19-seg3-full-before-manifest-v1.json` / `b9696d881442a83dcfad59e5717c14db0eacab64341b65ca481086673596e2a0`。
Scope review: `output/refine-run-20261130-f19/f19-seg3-readonly-scope-review-v1.json` / `800ab91d7be2975279fb787747ee76cb5ac25730d6250c5c1a47fb2aff0b2464`。
Source-only五word: `output/refine-run-20261130-f19/root-f19-seg3-source-only-five-before-v2.json` / `c937ab0719e7ef401e597bcefc694468a71c4ab8ffd2c58a4f42cbb7999817a2`。

## 求助

none。
