# Refine Proposal: F20-Seg-6 [080ee650..080ef818)

## 段测绘

范围以总进度和路线图 §五 为准，HEAD a576e5c0。既有 43 个原生函数、251 个 DEFAULT 主标签 word、32 处双字节对齐，无原始 ROM_INCBIN / .byte。源码机器字节加既有对齐可以完整回拼 4,552 B，逐字节与原 ROM 一致。 [总进度](../refine-progress.md) [F20 路线图](20_anim_jp_tileblit.md)

原生只读基线 native-before.json SHA256 e51a32892dfc5b05a7bce0f39aec50661ef6354ec7e08febfddf8a0f6c1d6431，function-context-before.json SHA256 347fdb0b94a58e2e7585189bb492a6b7ba8be2b602b7f1dc9e4d7cc9e7c09f63，补充只读基线 supplemental-before.json SHA256 a0f4cd766491b6b5bcd8d553b10fa9b8e318a96d25eedf6ad81cee259348705d, GL 表扩展补库存 supplemental-revised.json SHA256 b4e2bcfb43af539f636fae804a34055d8c42d3b79af384077c0bcd755b6d6b75，均位于 output/ghidra-runs/F20-Seg-6/。

| 地址 | 既有函数名 | 入口汇编行 |
|---|---|---:|
|080ee650|return_one_gl_stub|11198|
|080ee654|alloc_affine_oam_entry_with_defaults|11215|
|080ee6c0|tick_gl_fade_transition|11276|
|080ee714|tick_gl_scene_state_machine|11337|
|080ee76c|internal_card_id_to_card_id|11385|
|080ee7ac|select_charset_then_load_name|11422|
|080ee988|resolve_card_gfx_pointer_by_type|11691|
|080eeb54|card_data_query|11951|
|080eebfc|card_name_lookup_by_internal_id|12044|
|080eec28|query_card_data_by_internal_id|12077|
|080eec54|resolve_game_str_ptr|12100|
|080eeca8|get_game_text_ptr_by_lang_offset|12152|
|080eecfc|get_game_text_ptr_by_str_type_c|12212|
|080eed50|get_game_text_ptr_by_str_type_b|12263|
|080eeda4|get_game_text_ptr_by_str_type_d|12322|
|080eedf8|get_card_extended_stat_field6|12368|
|080eee24|get_card_extended_stat_field7|12395|
|080eee50|get_card_extended_stat_field5|12422|
|080eee7c|get_card_extended_stat_field9|12449|
|080eeea8|get_card_extended_stat_field8|12476|
|080eeed4|get_card_extended_stat_field3|12503|
|080eef0c|lookup_rom_card_attribute_table_a|12536|
|080eef44|get_card_extended_stat_field3_raw|12575|
|080eef70|get_card_extended_stat_field4_raw|12607|
|080eef9c|get_card_type_bits_by_internal_id|12634|
|080eefc0|get_banlist_limit_for_card|12670|
|080ef02c|check_deck_banlist_compliance|12744|
|080ef14c|write_banlist_limits_to_ewram|12904|
|080ef1cc|get_banlist_limit_for_card_by_fw|12988|
|080ef248|write_fw_banlist_limits_to_ewram|13065|
|080ef2cc|resolve_card_type_icon_ptr|13135|
|080ef35c|xor_with_lcg_rand|13225|
|080ef370|get_card_passcode_hash|13243|
|080ef38c|find_card_index_by_passcode_hash|13266|
|080ef3bc|check_card_atk_in_valid_range|13296|
|080ef454|lookup_level_glyph_index|13384|
|080ef488|resolve_card_flag_table_ptr|13416|
|080ef4bc|test_card_flag_bit|13448|
|080ef4f4|start_sio_master_if_ready|13492|
|080ef534|handle_sio_recv_packet|13542|
|080ef65c|init_sio_connection|13717|
|080ef77c|reinit_sio_link_with_timer3|13877|
|080ef7cc|compute_sio_link_checksum|13929|

## 数据块分类

保留 32 个既有结构化对齐，共 64 B，按全部原始地址与 OR1 去重后的整 ROM 指针扫描均为零。补充原生库存中 64 B 无指令、数据、符号和入边。独立复扫 25 个跟踪汇编模块的直接分支、PC 相对 literal 取址和 Thumb ADR，未命中对齐或五个外部结构化区间。R4 无，§5.1 无新登记。

对齐起址 080ee756, 080ee7de, 080ee82a, 080ee886, 080ee97e, 080ee9b2, 080ee9fe, 080eea5a, 080eeb4a, 080eeb9e, 080eebf2, 080eec1e, 080eec4a, 080eeca6, 080eecde, 080eecf6, 080eed4a, 080eed9e, 080eedf2, 080eefba, 080ef02a, 080ef14a, 080ef1b2, 080ef2b2, 080ef2fe, 080ef32e, 080ef33e, 080ef406, 080ef44a, 080ef486, 080ef63e, 080ef80a。

| 区间 | 结构 | raw / OR1 扫证 |
|---|---|---|
|[09e5ef1e,09e5ef30)|GL three-handler Thumb dispatch table with NULL terminator.|09e5ef20 ← 080ee758|
|[09e4f1c4,09e4f204)|16 u32 card subtype groups.|09e4f1c4 ← 080d1e6c, 080d1f1c, 080d1fcc, 080d207c, 080d212c, 080d2204, 080d3e04, 080daf78, 080db3b4, 080ef330, 080ff6a4, 08103a58, 08103d44, 08103d90, 08103e20, 08103f70, 081040d4, 081041bc, 08104310|
|[09e4f348,09e4f349)|NUL fallback string for a zero ID.|09e4f348 ← 080eecf8, 080eed4c, 080eeda0, 080eedf4|
|[0984a3f8,0984a3fa)|Halfword card flag record count.|0984a3f8 ← 080ef4a4|
|[0984cf2c,0984d00c)|Seven 16-color card type palettes.|0984cf2c ← 080ef358 / 0984cf4c ← 080ef340 / 0984cf6c ← 080ef348 / 0984cf8c ← 080ef350 / 0984cfac ← 080ef30c / 0984cfcc ← 080ef304 / 0984cfec ← 080ef2e0|

## R1–R3 槽计划

251 个槽为 58 个 EQ_NEW、42 个 EQ_REUSE、109 个 REF_ADD、41 个 REF_REUSE、1 个 REF_THUMB。REF_ADD 增加操作数 0 primary USER_DEFINED DATA。REF_REUSE 保持已存在 DATA 解析及身份。REF_THUMB 在奇目标添加 USER_DEFINED DATA，保持指令既有入边。新槽标签为 USER_DEFINED primary。所有原生数据类型及 Thumb 读槽边保持。080ef814 是明确误 DATA 边的单独处置，见目标及常量。

| 槽 | 原原生主标签 | ROM u32 | 动作 | REF 目标 | GAS 值表达式 | 新槽名 | Thumb 读槽 PC | ASCII EOL |
|---|---|---:|---|---|---|---|---|---|
|080ee6b0|DAT_080ee6b0|c000a300|EQ_NEW|-|GL_AFFINE_OAM_ATTR01_INITIAL|gl_affine_oam_attr01_initial_e6b0|080ee65e|Initial packed OAM Attr0 and Attr1 value written to the allocated object.|
|080ee6b4|DAT_080ee6b4|fffffe00|EQ_REUSE|-|OAM_ATTR1_X_CLEAR|gl_affine_oam_attr1_x_clear_e6b4|080ee662|Clear the nine horizontal coordinate bits before setting OAM Attr1 X.|
|080ee6b8|DAT_080ee6b8|fffffc00|EQ_REUSE|-|OAM_ATTR2_CHARNAME_CLEAR|gl_affine_oam_attr2_charname_clear_e6b8|080ee672|Clear the ten character index bits before setting OAM Attr2.|
|080ee6bc|DAT_080ee6bc|03004c08|REF_ADD|03004c08|gOamAffineSlotCounter|gl_affine_goamaffineslotcounter_e6bc|080ee694|IWRAM counter incremented before initializing the next affine matrix.|
|080ee700|DAT_080ee700|0201af20|REF_ADD|0201af20|gGlSceneWork|gl_fade_work_base_e700|080ee6c2|GL scene work base containing the fade-out started flag at offset 0x88.|
|080ee704|PTR_gPrng_080ee704|03000040|REF_REUSE|03000040|gPrng|gl_fade_prng_base_e704|080ee6c4|Global state base containing the GL scene control fields.|
|080ee758|DAT_080ee758|09e5ef20|REF_ADD|09e5ef20|gl_scene_step_callbacks|gl_dispatch_gl_scene_step_callbacks_e758|080ee716|Three Thumb state callbacks followed by a null word.|
|080ee75c|PTR_gPrng_080ee75c|03000040|REF_REUSE|03000040|gPrng|gl_dispatch_prng_base_e75c|080ee718|Global state base containing the GL scene control fields.|
|080ee760|DAT_080ee760|ffffc03f|EQ_REUSE|-|LANG_SELECT_STAGE_CLEAR_MASK|gl_dispatch_gl_scene_step_index_clear_mask_e760|080ee746|Clear GL scene state index bits 6 through 13 in the halfword at gPrng+0x204.|
|080ee794|DAT_080ee794|00000fa6|EQ_NEW|-|INTERNAL_CARD_ID_BELOW_FIRST|card_id_map_id_lower_bound_e794|080ee772|Last out-of-range internal card ID below the first listed ID 4007.|
|080ee798|DAT_080ee798|00001ba6|EQ_NEW|-|INTERNAL_CARD_ID_LAST|card_id_map_internal_card_id_last_e798|080ee778|Last internal card ID accepted by cards_ids_array.|
|080ee79c|PTR_cards_ids_array_080ee79c|095b7ccc|REF_REUSE|095b7ccc|cards_ids_array|card_id_map_cards_ids_array_e79c|080ee77e|Internal card ID to card catalog index table.|
|080ee7a0|DAT_080ee7a0|fffff059|EQ_NEW|-|INTERNAL_CARD_ID_TO_ROW_BIAS|card_id_map_id_to_row_bias_e7a0|080ee780|Signed offset of -4007 converts an internal card ID to its zero-based ROM row.|
|080ee7a4|DAT_080ee7a4|0000ffff|EQ_REUSE|-|SLOT_CARD_EMPTY|card_id_map_slot_card_empty_e7a4|080ee78a|Unmapped card ID sentinel in cards_ids_array.|
|080ee7e0|DAT_080ee7e0|080000ae|REF_ADD|080000ae|ROM_REGION_CODE_ADDR|localized_name_rom_region_code_addr_e7e0|080ee7b0|High byte of the ROM game code used for the J region check.|
|080ee7e4|PTR_card_stats_table_080ee7e4|098169b8|REF_REUSE|098169b8|card_stats_table|localized_name_stats_base_e7e4|080ee7c2|Base of card stat records at their slot-ID halfword, with a 22-byte stride.|
|080ee7e8|DAT_080ee7e8|00001498|EQ_REUSE|-|SPIRIT_MESSAGE_N_CID|localized_name_spirit_message_n_cid_e7e8|080ee7cc|Internal card ID of Spirit Message N.|
|080ee7fc|DAT_080ee7fc|00001499|EQ_REUSE|-|SPIRIT_MESSAGE_A_CID|localized_name_spirit_message_a_cid_e7fc|080ee7ec|Internal card ID of Spirit Message A.|
|080ee82c|DAT_080ee82c|02000000|REF_ADD|02000000|EWRAM_BASE|localized_name_ewram_base_e82c|080ee800|Base used to address the EWRAM settings or deck record.|
|080ee830|DAT_080ee830|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|localized_name_settings_offset_e830|080ee802|Offset of the settings word from EWRAM_BASE.|
|080ee834|DAT_080ee834|09dc4578|REF_ADD|09dc4578|game_str_ja_1643|localized_name_game_str_ja_1643_e834|080ee81c|Existing JA substitute game string at row 1643. Use as the base for the matching ES delta when language is 5.|
|080ee838|DAT_080ee838|0003b45c|EQ_NEW|-|GAME_STR_ES_1643_FROM_JA_DELTA|localized_name_game_str_es_1643_from_ja_delta_e838|080ee824|Byte delta from game_str_ja_1643 to game_str_es_1643.|
|080ee840|DAT_080ee840|09df3c6a|REF_ADD|09df3c6a|game_str_it_1643|localized_name_game_str_it_1643_e840|080ee83c|Existing IT substitute game string at row 1643.|
|080ee848|DAT_080ee848|09de7cba|REF_ADD|09de7cba|game_str_fr_1643|localized_name_game_str_fr_1643_e848|080ee844|Existing FR substitute game string at row 1643.|
|080ee850|DAT_080ee850|09ddb7e2|REF_ADD|09ddb7e2|game_str_de_1643|localized_name_game_str_de_1643_e850|080ee84c|Existing DE substitute game string at row 1643.|
|080ee858|DAT_080ee858|09dcf474|REF_ADD|09dcf474|game_str_en_1643|localized_name_game_str_en_1643_e858|080ee854|Existing EN substitute game string at row 1643.|
|080ee888|DAT_080ee888|02000000|REF_ADD|02000000|EWRAM_BASE|localized_name_ewram_base_e888|080ee85c|Base used to address the EWRAM settings or deck record.|
|080ee88c|DAT_080ee88c|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|localized_name_settings_offset_e88c|080ee85e|Offset of the settings word from EWRAM_BASE.|
|080ee890|DAT_080ee890|09dc458e|REF_ADD|09dc458e|game_str_ja_1644|localized_name_game_str_ja_1644_e890|080ee878|Existing JA substitute game string at row 1644. Use as the base for the matching ES delta when language is 5.|
|080ee894|DAT_080ee894|0003b448|EQ_NEW|-|GAME_STR_ES_1644_FROM_JA_DELTA|localized_name_game_str_es_1644_from_ja_delta_e894|080ee880|Byte delta from game_str_ja_1644 to game_str_es_1644.|
|080ee89c|DAT_080ee89c|09df3c6c|REF_ADD|09df3c6c|game_str_it_1644|localized_name_game_str_it_1644_e89c|080ee898|Existing IT substitute game string at row 1644.|
|080ee8a4|DAT_080ee8a4|09de7cbc|REF_ADD|09de7cbc|game_str_fr_1644|localized_name_game_str_fr_1644_e8a4|080ee8a0|Existing FR substitute game string at row 1644.|
|080ee8ac|DAT_080ee8ac|09ddb7e4|REF_ADD|09ddb7e4|game_str_de_1644|localized_name_game_str_de_1644_e8ac|080ee8a8|Existing DE substitute game string at row 1644.|
|080ee8b4|DAT_080ee8b4|09dcf476|REF_ADD|09dcf476|game_str_en_1644|localized_name_game_str_en_1644_e8b4|080ee8b0|Existing EN substitute game string at row 1644.|
|080ee8e0|DAT_080ee8e0|02000000|REF_ADD|02000000|EWRAM_BASE|localized_name_ewram_base_e8e0|080ee8b8|Base used to address the EWRAM settings or deck record.|
|080ee8e4|DAT_080ee8e4|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|localized_name_settings_offset_e8e4|080ee8ba|Offset of the settings word from EWRAM_BASE.|
|080ee8e8|DAT_080ee8e8|09dc45a4|REF_ADD|09dc45a4|game_str_ja_1645|localized_name_game_str_ja_1645_e8e8|080ee8d4|Existing JA substitute game string at row 1645. Use as the base for the matching ES delta when language is 5.|
|080ee8ec|DAT_080ee8ec|0003b434|EQ_NEW|-|GAME_STR_ES_1645_FROM_JA_DELTA|localized_name_game_str_es_1645_from_ja_delta_e8ec|080ee8da|Byte delta from game_str_ja_1645 to game_str_es_1645.|
|080ee8f4|DAT_080ee8f4|09df3c6e|REF_ADD|09df3c6e|game_str_it_1645|localized_name_game_str_it_1645_e8f4|080ee8f0|Existing IT substitute game string at row 1645.|
|080ee8fc|DAT_080ee8fc|09de7cbe|REF_ADD|09de7cbe|game_str_fr_1645|localized_name_game_str_fr_1645_e8fc|080ee8f8|Existing FR substitute game string at row 1645.|
|080ee904|DAT_080ee904|09ddb7e6|REF_ADD|09ddb7e6|game_str_de_1645|localized_name_game_str_de_1645_e904|080ee900|Existing DE substitute game string at row 1645.|
|080ee90c|DAT_080ee90c|09dcf478|REF_ADD|09dcf478|game_str_en_1645|localized_name_game_str_en_1645_e90c|080ee908|Existing EN substitute game string at row 1645.|
|080ee938|DAT_080ee938|02000000|REF_ADD|02000000|EWRAM_BASE|localized_name_ewram_base_e938|080ee910|Base used to address the EWRAM settings or deck record.|
|080ee93c|DAT_080ee93c|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|localized_name_settings_offset_e93c|080ee912|Offset of the settings word from EWRAM_BASE.|
|080ee940|DAT_080ee940|09dc45ba|REF_ADD|09dc45ba|game_str_ja_1646|localized_name_game_str_ja_1646_e940|080ee92c|Existing JA substitute game string at row 1646. Use as the base for the matching ES delta when language is 5.|
|080ee944|DAT_080ee944|0003b420|EQ_NEW|-|GAME_STR_ES_1646_FROM_JA_DELTA|localized_name_game_str_es_1646_from_ja_delta_e944|080ee932|Byte delta from game_str_ja_1646 to game_str_es_1646.|
|080ee94c|DAT_080ee94c|09df3c70|REF_ADD|09df3c70|game_str_it_1646|localized_name_game_str_it_1646_e94c|080ee948|Existing IT substitute game string at row 1646.|
|080ee954|DAT_080ee954|09de7cc0|REF_ADD|09de7cc0|game_str_fr_1646|localized_name_game_str_fr_1646_e954|080ee950|Existing FR substitute game string at row 1646.|
|080ee95c|DAT_080ee95c|09ddb7e8|REF_ADD|09ddb7e8|game_str_de_1646|localized_name_game_str_de_1646_e95c|080ee958|Existing DE substitute game string at row 1646.|
|080ee964|DAT_080ee964|09dcf47a|REF_ADD|09dcf47a|game_str_en_1646|localized_name_game_str_en_1646_e964|080ee960|Existing EN substitute game string at row 1646.|
|080ee980|PTR_card_name_pointer_table_080ee980|095f3a5c|REF_REUSE|095f3a5c|card_name_pointer_table|localized_name_card_name_pointer_table_e980|080ee968|Six localized card-name offsets per catalog index.|
|080ee984|PTR_card_names_table_080ee984|095bb594|REF_REUSE|095bb594|card_names_table|localized_name_card_names_table_e984|080ee978|Localized card-name string pool.|
|080ee9b4|DAT_080ee9b4|080000ae|REF_ADD|080000ae|ROM_REGION_CODE_ADDR|encoded_name_rom_region_code_addr_e9b4|080ee98a|High byte of the ROM game code used for the J region check.|
|080ee9b8|PTR_card_stats_table_080ee9b8|098169b8|REF_REUSE|098169b8|card_stats_table|encoded_name_stats_base_e9b8|080ee996|Base of card stat records at their slot-ID halfword, with a 22-byte stride.|
|080ee9bc|DAT_080ee9bc|00001498|EQ_REUSE|-|SPIRIT_MESSAGE_N_CID|encoded_name_spirit_message_n_cid_e9bc|080ee9a0|Internal card ID of Spirit Message N.|
|080ee9d0|DAT_080ee9d0|00001499|EQ_REUSE|-|SPIRIT_MESSAGE_A_CID|encoded_name_spirit_message_a_cid_e9d0|080ee9c0|Internal card ID of Spirit Message A.|
|080eea00|DAT_080eea00|02000000|REF_ADD|02000000|EWRAM_BASE|encoded_name_ewram_base_ea00|080ee9d4|Base used to address the EWRAM settings or deck record.|
|080eea04|DAT_080eea04|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|encoded_name_settings_offset_ea04|080ee9d6|Offset of the settings word from EWRAM_BASE.|
|080eea08|DAT_080eea08|09dc45d0|REF_ADD|09dc45d0|game_str_ja_1647|encoded_name_game_str_ja_1647_ea08|080ee9f0|Existing JA substitute game string at row 1647. Use as the base for the matching ES delta when language is 5.|
|080eea0c|DAT_080eea0c|0003b40c|EQ_NEW|-|GAME_STR_ES_1647_FROM_JA_DELTA|encoded_name_game_str_es_1647_from_ja_delta_ea0c|080ee9f8|Byte delta from game_str_ja_1647 to game_str_es_1647.|
|080eea14|DAT_080eea14|09df3c72|REF_ADD|09df3c72|game_str_it_1647|encoded_name_game_str_it_1647_ea14|080eea10|Existing IT substitute game string at row 1647.|
|080eea1c|DAT_080eea1c|09de7cc2|REF_ADD|09de7cc2|game_str_fr_1647|encoded_name_game_str_fr_1647_ea1c|080eea18|Existing FR substitute game string at row 1647.|
|080eea24|DAT_080eea24|09ddb7ea|REF_ADD|09ddb7ea|game_str_de_1647|encoded_name_game_str_de_1647_ea24|080eea20|Existing DE substitute game string at row 1647.|
|080eea2c|DAT_080eea2c|09dcf47c|REF_ADD|09dcf47c|game_str_en_1647|encoded_name_game_str_en_1647_ea2c|080eea28|Existing EN substitute game string at row 1647.|
|080eea5c|DAT_080eea5c|02000000|REF_ADD|02000000|EWRAM_BASE|encoded_name_ewram_base_ea5c|080eea30|Base used to address the EWRAM settings or deck record.|
|080eea60|DAT_080eea60|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|encoded_name_settings_offset_ea60|080eea32|Offset of the settings word from EWRAM_BASE.|
|080eea64|DAT_080eea64|09dc45e4|REF_ADD|09dc45e4|game_str_ja_1648|encoded_name_game_str_ja_1648_ea64|080eea4c|Existing JA substitute game string at row 1648. Use as the base for the matching ES delta when language is 5.|
|080eea68|DAT_080eea68|0003b3fa|EQ_NEW|-|GAME_STR_ES_1648_FROM_JA_DELTA|encoded_name_game_str_es_1648_from_ja_delta_ea68|080eea54|Byte delta from game_str_ja_1648 to game_str_es_1648.|
|080eea70|DAT_080eea70|09df3c74|REF_ADD|09df3c74|game_str_it_1648|encoded_name_game_str_it_1648_ea70|080eea6c|Existing IT substitute game string at row 1648.|
|080eea78|DAT_080eea78|09de7cc4|REF_ADD|09de7cc4|game_str_fr_1648|encoded_name_game_str_fr_1648_ea78|080eea74|Existing FR substitute game string at row 1648.|
|080eea80|DAT_080eea80|09ddb7ec|REF_ADD|09ddb7ec|game_str_de_1648|encoded_name_game_str_de_1648_ea80|080eea7c|Existing DE substitute game string at row 1648.|
|080eea88|DAT_080eea88|09dcf47e|REF_ADD|09dcf47e|game_str_en_1648|encoded_name_game_str_en_1648_ea88|080eea84|Existing EN substitute game string at row 1648.|
|080eeab4|DAT_080eeab4|02000000|REF_ADD|02000000|EWRAM_BASE|encoded_name_ewram_base_eab4|080eea8c|Base used to address the EWRAM settings or deck record.|
|080eeab8|DAT_080eeab8|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|encoded_name_settings_offset_eab8|080eea8e|Offset of the settings word from EWRAM_BASE.|
|080eeabc|DAT_080eeabc|09dc45f8|REF_ADD|09dc45f8|game_str_ja_1649|encoded_name_game_str_ja_1649_eabc|080eeaa8|Existing JA substitute game string at row 1649. Use as the base for the matching ES delta when language is 5.|
|080eeac0|DAT_080eeac0|0003b3e8|EQ_NEW|-|GAME_STR_ES_1649_FROM_JA_DELTA|encoded_name_game_str_es_1649_from_ja_delta_eac0|080eeaae|Byte delta from game_str_ja_1649 to game_str_es_1649.|
|080eeac8|DAT_080eeac8|09df3c76|REF_ADD|09df3c76|game_str_it_1649|encoded_name_game_str_it_1649_eac8|080eeac4|Existing IT substitute game string at row 1649.|
|080eead0|DAT_080eead0|09de7cc6|REF_ADD|09de7cc6|game_str_fr_1649|encoded_name_game_str_fr_1649_ead0|080eeacc|Existing FR substitute game string at row 1649.|
|080eead8|DAT_080eead8|09ddb7ee|REF_ADD|09ddb7ee|game_str_de_1649|encoded_name_game_str_de_1649_ead8|080eead4|Existing DE substitute game string at row 1649.|
|080eeae0|DAT_080eeae0|09dcf480|REF_ADD|09dcf480|game_str_en_1649|encoded_name_game_str_en_1649_eae0|080eeadc|Existing EN substitute game string at row 1649.|
|080eeb0c|DAT_080eeb0c|02000000|REF_ADD|02000000|EWRAM_BASE|encoded_name_ewram_base_eb0c|080eeae4|Base used to address the EWRAM settings or deck record.|
|080eeb10|DAT_080eeb10|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|encoded_name_settings_offset_eb10|080eeae6|Offset of the settings word from EWRAM_BASE.|
|080eeb14|DAT_080eeb14|09dc460c|REF_ADD|09dc460c|game_str_ja_1650|encoded_name_game_str_ja_1650_eb14|080eeb00|Existing JA substitute game string at row 1650. Use as the base for the matching ES delta when language is 5.|
|080eeb18|DAT_080eeb18|0003b3d6|EQ_NEW|-|GAME_STR_ES_1650_FROM_JA_DELTA|encoded_name_game_str_es_1650_from_ja_delta_eb18|080eeb06|Byte delta from game_str_ja_1650 to game_str_es_1650.|
|080eeb20|DAT_080eeb20|09df3c78|REF_ADD|09df3c78|game_str_it_1650|encoded_name_game_str_it_1650_eb20|080eeb1c|Existing IT substitute game string at row 1650.|
|080eeb28|DAT_080eeb28|09de7cc8|REF_ADD|09de7cc8|game_str_fr_1650|encoded_name_game_str_fr_1650_eb28|080eeb24|Existing FR substitute game string at row 1650.|
|080eeb30|DAT_080eeb30|09ddb7f0|REF_ADD|09ddb7f0|game_str_de_1650|encoded_name_game_str_de_1650_eb30|080eeb2c|Existing DE substitute game string at row 1650.|
|080eeb38|DAT_080eeb38|09dcf482|REF_ADD|09dcf482|game_str_en_1650|encoded_name_game_str_en_1650_eb38|080eeb34|Existing EN substitute game string at row 1650.|
|080eeb4c|DAT_080eeb4c|0983885c|REF_ADD|0983885c|card_encoded_name_offsets|encoded_name_card_encoded_name_offsets_eb4c|080eeb3c|One relative 32-bit offset per catalog index into the encoded card-name pool.|
|080eeb50|DAT_080eeb50|0983a924|REF_ADD|0983a924|card_encoded_name_pool|encoded_name_card_encoded_name_pool_eb50|080eeb44|Base of the zero-terminated 16-bit encoded card-name strings.|
|080eeba0|DAT_080eeba0|080000ae|REF_ADD|080000ae|ROM_REGION_CODE_ADDR|localized_desc_rom_region_code_addr_eba0|080eeb58|High byte of the ROM game code used for the J region check.|
|080eeba4|PTR_card_stats_table_080eeba4|098169b8|REF_REUSE|098169b8|card_stats_table|localized_desc_stats_base_eba4|080eeb66|Base of card stat records at their slot-ID halfword, with a 22-byte stride.|
|080eeba8|DAT_080eeba8|00001468|EQ_REUSE|-|DESTINY_BOARD_CID|localized_desc_destiny_board_cid_eba8|080eeb6e|Internal card ID of Destiny Board.|
|080eebac|DAT_080eebac|02000000|REF_ADD|02000000|EWRAM_BASE|localized_desc_ewram_base_ebac|080eeb76|Base used to address the EWRAM settings or deck record.|
|080eebb0|DAT_080eebb0|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|localized_desc_settings_offset_ebb0|080eeb78|Offset of the settings word from EWRAM_BASE.|
|080eebb4|DAT_080eebb4|09dc4474|REF_ADD|09dc4474|game_str_ja_1642|localized_desc_game_str_ja_1642_ebb4|080eeb92|Existing JA substitute game string at row 1642. Use as the base for the matching ES delta when language is 5.|
|080eebb8|DAT_080eebb8|0003b55e|EQ_NEW|-|GAME_STR_ES_1642_FROM_JA_DELTA|localized_desc_game_str_es_1642_from_ja_delta_ebb8|080eeb98|Byte delta from game_str_ja_1642 to game_str_es_1642.|
|080eebc0|DAT_080eebc0|09df3c68|REF_ADD|09df3c68|game_str_it_1642|localized_desc_game_str_it_1642_ebc0|080eebbc|Existing IT substitute game string at row 1642.|
|080eebc8|DAT_080eebc8|09de7cb8|REF_ADD|09de7cb8|game_str_fr_1642|localized_desc_game_str_fr_1642_ebc8|080eebc4|Existing FR substitute game string at row 1642.|
|080eebd0|DAT_080eebd0|09ddb7e0|REF_ADD|09ddb7e0|game_str_de_1642|localized_desc_game_str_de_1642_ebd0|080eebcc|Existing DE substitute game string at row 1642.|
|080eebd8|DAT_080eebd8|09dcf472|REF_ADD|09dcf472|game_str_en_1642|localized_desc_game_str_en_1642_ebd8|080eebd4|Existing EN substitute game string at row 1642.|
|080eebf4|PTR_card_desc_pointer_table_080eebf4|0980a508|REF_REUSE|0980a508|card_desc_pointer_table|localized_desc_card_desc_pointer_table_ebf4|080eebdc|Six localized card-description offsets per catalog index.|
|080eebf8|PTR_card_descs_table_080eebf8|095fff0c|REF_REUSE|095fff0c|card_descs_table|localized_desc_card_descs_table_ebf8|080eebec|Localized card-description string pool.|
|080eec20|DAT_080eec20|02000000|REF_ADD|02000000|EWRAM_BASE|user_lang_card_name_ewram_base_ec20|080eec0a|Base used to address the EWRAM settings or deck record.|
|080eec24|DAT_080eec24|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|user_lang_card_name_settings_offset_ec24|080eec0c|Offset of the settings word from EWRAM_BASE.|
|080eec4c|DWORD_080eec4c|02000000|REF_ADD|02000000|EWRAM_BASE|user_lang_card_desc_ewram_base_ec4c|080eec36|Base used to address the EWRAM settings or deck record.|
|080eec50|DWORD_080eec50|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|user_lang_card_desc_settings_offset_ec50|080eec38|Offset of the settings word from EWRAM_BASE.|
|080eec8c|DAT_080eec8c|fffe0000|EQ_REUSE|-|GAME_STR_RAW_ID_MASK|game_str_resolve_game_str_raw_id_mask_ec8c|080eec58|A nonzero masked result is passed through as a pointer instead of being resolved as a numeric string ID.|
|080eec90|PTR_game_str_pointer_table_080eec90|08000f40|REF_REUSE|08000f40|game_str_pointer_table|game_str_resolve_game_str_pointer_table_ec90|080eec66|Game string relative offsets indexed by row and language.|
|080eec94|DAT_080eec94|02000000|REF_ADD|02000000|EWRAM_BASE|game_str_resolve_ewram_base_ec94|080eec72|Base used to address the EWRAM settings or deck record.|
|080eec98|DAT_080eec98|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|game_str_resolve_settings_offset_ec98|080eec74|Offset of the settings word from EWRAM_BASE.|
|080eec9c|PTR_game_str_ja_080eec9c|09db9c10|REF_REUSE|09db9c10|game_str_ja|game_str_resolve_game_str_ja_ec9c|080eec86|Base address shared by the relative game-string offsets.|
|080eece0|PTR_game_str_pointer_table_080eece0|08000f40|REF_REUSE|08000f40|game_str_pointer_table|text_a_game_str_pointer_table_ece0|080eecb8|Game string relative offsets indexed by row and language.|
|080eece4|DAT_080eece4|02000000|REF_ADD|02000000|EWRAM_BASE|text_a_ewram_base_ece4|080eecc4|Base used to address the EWRAM settings or deck record.|
|080eece8|DAT_080eece8|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|text_a_settings_offset_ece8|080eecc6|Offset of the settings word from EWRAM_BASE.|
|080eecec|PTR_game_str_ja_080eecec|09db9c10|REF_REUSE|09db9c10|game_str_ja|text_a_game_str_ja_ecec|080eecd8|Base address shared by the relative game-string offsets.|
|080eecf8|DAT_080eecf8|09e4f348|REF_ADD|09e4f348|empty_game_text_string|text_a_empty_game_text_string_ecf8|080eecf0|NUL-terminated empty string returned for a zero family text ID.|
|080eed30|DWORD_080eed30|00000226|EQ_NEW|-|GAME_TEXT_FAMILY_C_ID_BASE|text_c_game_text_family_c_id_base_ed30|080eed02|String ID offset for the family C lookup.|
|080eed34|DWORD_080eed34|08000f40|REF_REUSE|08000f40|game_str_pointer_table|text_c_game_str_pointer_table_ed34|080eed0a|Game string relative offsets indexed by row and language.|
|080eed38|DWORD_080eed38|02000000|REF_ADD|02000000|EWRAM_BASE|text_c_ewram_base_ed38|080eed16|Base used to address the EWRAM settings or deck record.|
|080eed3c|DWORD_080eed3c|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|text_c_settings_offset_ed3c|080eed18|Offset of the settings word from EWRAM_BASE.|
|080eed40|DWORD_080eed40|09db9c10|REF_REUSE|09db9c10|game_str_ja|text_c_game_str_ja_ed40|080eed2a|Base address shared by the relative game-string offsets.|
|080eed4c|DWORD_080eed4c|09e4f348|REF_ADD|09e4f348|empty_game_text_string|text_c_empty_game_text_string_ed4c|080eed44|NUL-terminated empty string returned for a zero family text ID.|
|080eed84|DAT_080eed84|00000212|EQ_NEW|-|GAME_TEXT_FAMILY_B_ID_BASE|text_b_game_text_family_b_id_base_ed84|080eed56|String ID offset for the family B lookup.|
|080eed88|PTR_game_str_pointer_table_080eed88|08000f40|REF_REUSE|08000f40|game_str_pointer_table|text_b_game_str_pointer_table_ed88|080eed5e|Game string relative offsets indexed by row and language.|
|080eed8c|DAT_080eed8c|02000000|REF_ADD|02000000|EWRAM_BASE|text_b_ewram_base_ed8c|080eed6a|Base used to address the EWRAM settings or deck record.|
|080eed90|DAT_080eed90|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|text_b_settings_offset_ed90|080eed6c|Offset of the settings word from EWRAM_BASE.|
|080eed94|PTR_game_str_ja_080eed94|09db9c10|REF_REUSE|09db9c10|game_str_ja|text_b_game_str_ja_ed94|080eed7e|Base address shared by the relative game-string offsets.|
|080eeda0|DAT_080eeda0|09e4f348|REF_ADD|09e4f348|empty_game_text_string|text_b_empty_game_text_string_eda0|080eed98|NUL-terminated empty string returned for a zero family text ID.|
|080eedd8|DWORD_080eedd8|0000023a|EQ_NEW|-|GAME_TEXT_FAMILY_D_ID_BASE|text_d_game_text_family_d_id_base_edd8|080eedaa|String ID offset for the family D lookup.|
|080eeddc|DWORD_080eeddc|08000f40|REF_REUSE|08000f40|game_str_pointer_table|text_d_game_str_pointer_table_eddc|080eedb2|Game string relative offsets indexed by row and language.|
|080eede0|DWORD_080eede0|02000000|REF_ADD|02000000|EWRAM_BASE|text_d_ewram_base_ede0|080eedbe|Base used to address the EWRAM settings or deck record.|
|080eede4|DWORD_080eede4|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|text_d_settings_offset_ede4|080eedc0|Offset of the settings word from EWRAM_BASE.|
|080eede8|DWORD_080eede8|09db9c10|REF_REUSE|09db9c10|game_str_ja|text_d_game_str_ja_ede8|080eedd2|Base address shared by the relative game-string offsets.|
|080eedf4|DWORD_080eedf4|09e4f348|REF_ADD|09e4f348|empty_game_text_string|text_d_empty_game_text_string_edf4|080eedec|NUL-terminated empty string returned for a zero family text ID.|
|080eee14|DAT_080eee14|00000fa6|EQ_NEW|-|INTERNAL_CARD_ID_BELOW_FIRST|stat_race_id_lower_bound_ee14|080eedfa|Last out-of-range internal card ID below the first listed ID 4007.|
|080eee18|DAT_080eee18|09821e04|REF_ADD|09821e04|extended_card_stats_table|stat_race_extended_stats_base_ee18|080eee00|Slot-ID halfword at card_2098 plus two, the start of the internal-ID-indexed card stat view.|
|080eee1c|DAT_080eee1c|fffff059|EQ_NEW|-|INTERNAL_CARD_ID_TO_ROW_BIAS|stat_race_id_to_row_bias_ee1c|080eee02|Signed offset of -4007 converts an internal card ID to its zero-based ROM row.|
|080eee40|DAT_080eee40|00000fa6|EQ_NEW|-|INTERNAL_CARD_ID_BELOW_FIRST|stat_attr_id_lower_bound_ee40|080eee26|Last out-of-range internal card ID below the first listed ID 4007.|
|080eee44|DAT_080eee44|09821e04|REF_ADD|09821e04|extended_card_stats_table|stat_attr_extended_stats_base_ee44|080eee2c|Slot-ID halfword at card_2098 plus two, the start of the internal-ID-indexed card stat view.|
|080eee48|DAT_080eee48|fffff059|EQ_NEW|-|INTERNAL_CARD_ID_TO_ROW_BIAS|stat_attr_id_to_row_bias_ee48|080eee2e|Signed offset of -4007 converts an internal card ID to its zero-based ROM row.|
|080eee6c|DAT_080eee6c|00000fa6|EQ_NEW|-|INTERNAL_CARD_ID_BELOW_FIRST|stat_level_id_lower_bound_ee6c|080eee52|Last out-of-range internal card ID below the first listed ID 4007.|
|080eee70|DAT_080eee70|09821e04|REF_ADD|09821e04|extended_card_stats_table|stat_level_extended_stats_base_ee70|080eee58|Slot-ID halfword at card_2098 plus two, the start of the internal-ID-indexed card stat view.|
|080eee74|DAT_080eee74|fffff059|EQ_NEW|-|INTERNAL_CARD_ID_TO_ROW_BIAS|stat_level_id_to_row_bias_ee74|080eee5a|Signed offset of -4007 converts an internal card ID to its zero-based ROM row.|
|080eee98|DAT_080eee98|00000fa6|EQ_NEW|-|INTERNAL_CARD_ID_BELOW_FIRST|stat_spell_trap_id_lower_bound_ee98|080eee7e|Last out-of-range internal card ID below the first listed ID 4007.|
|080eee9c|DAT_080eee9c|09821e04|REF_ADD|09821e04|extended_card_stats_table|stat_spell_trap_extended_stats_base_ee9c|080eee84|Slot-ID halfword at card_2098 plus two, the start of the internal-ID-indexed card stat view.|
|080eeea0|DAT_080eeea0|fffff059|EQ_NEW|-|INTERNAL_CARD_ID_TO_ROW_BIAS|stat_spell_trap_id_to_row_bias_eea0|080eee86|Signed offset of -4007 converts an internal card ID to its zero-based ROM row.|
|080eeec4|DAT_080eeec4|00000fa6|EQ_NEW|-|INTERNAL_CARD_ID_BELOW_FIRST|stat_subtype_id_lower_bound_eec4|080eeeaa|Last out-of-range internal card ID below the first listed ID 4007.|
|080eeec8|DAT_080eeec8|09821e04|REF_ADD|09821e04|extended_card_stats_table|stat_subtype_extended_stats_base_eec8|080eeeb0|Slot-ID halfword at card_2098 plus two, the start of the internal-ID-indexed card stat view.|
|080eeecc|DAT_080eeecc|fffff059|EQ_NEW|-|INTERNAL_CARD_ID_TO_ROW_BIAS|stat_subtype_id_to_row_bias_eecc|080eeeb2|Signed offset of -4007 converts an internal card ID to its zero-based ROM row.|
|080eeef8|DAT_080eeef8|00000fa6|EQ_NEW|-|INTERNAL_CARD_ID_BELOW_FIRST|stat_atk_id_lower_bound_eef8|080eeed6|Last out-of-range internal card ID below the first listed ID 4007.|
|080eeefc|DAT_080eeefc|09821e04|REF_ADD|09821e04|extended_card_stats_table|stat_atk_extended_stats_base_eefc|080eeedc|Slot-ID halfword at card_2098 plus two, the start of the internal-ID-indexed card stat view.|
|080eef00|DAT_080eef00|fffff059|EQ_NEW|-|INTERNAL_CARD_ID_TO_ROW_BIAS|stat_atk_id_to_row_bias_ef00|080eeede|Signed offset of -4007 converts an internal card ID to its zero-based ROM row.|
|080eef04|DAT_080eef04|0000ffff|EQ_REUSE|-|CARD_STAT_VALUE_MISSING|stat_atk_card_stat_value_missing_ef04|080eeeec|Missing card-stat value mapped to zero.|
|080eef30|DAT_080eef30|00000fa6|EQ_NEW|-|INTERNAL_CARD_ID_BELOW_FIRST|stat_def_id_lower_bound_ef30|080eef0e|Last out-of-range internal card ID below the first listed ID 4007.|
|080eef34|DAT_080eef34|09821e04|REF_ADD|09821e04|extended_card_stats_table|stat_def_extended_stats_base_ef34|080eef14|Slot-ID halfword at card_2098 plus two, the start of the internal-ID-indexed card stat view.|
|080eef38|DAT_080eef38|fffff059|EQ_NEW|-|INTERNAL_CARD_ID_TO_ROW_BIAS|stat_def_id_to_row_bias_ef38|080eef16|Signed offset of -4007 converts an internal card ID to its zero-based ROM row.|
|080eef3c|DAT_080eef3c|0000ffff|EQ_REUSE|-|CARD_STAT_VALUE_MISSING|stat_def_card_stat_value_missing_ef3c|080eef24|Missing card-stat value mapped to zero.|
|080eef60|DAT_080eef60|00000fa6|EQ_NEW|-|INTERNAL_CARD_ID_BELOW_FIRST|stat_atk_raw_id_lower_bound_ef60|080eef46|Last out-of-range internal card ID below the first listed ID 4007.|
|080eef64|DAT_080eef64|09821e04|REF_ADD|09821e04|extended_card_stats_table|stat_atk_raw_extended_stats_base_ef64|080eef4c|Slot-ID halfword at card_2098 plus two, the start of the internal-ID-indexed card stat view.|
|080eef68|DAT_080eef68|fffff059|EQ_NEW|-|INTERNAL_CARD_ID_TO_ROW_BIAS|stat_atk_raw_id_to_row_bias_ef68|080eef4e|Signed offset of -4007 converts an internal card ID to its zero-based ROM row.|
|080eef8c|DAT_080eef8c|00000fa6|EQ_NEW|-|INTERNAL_CARD_ID_BELOW_FIRST|stat_def_raw_id_lower_bound_ef8c|080eef72|Last out-of-range internal card ID below the first listed ID 4007.|
|080eef90|DAT_080eef90|09821e04|REF_ADD|09821e04|extended_card_stats_table|stat_def_raw_extended_stats_base_ef90|080eef78|Slot-ID halfword at card_2098 plus two, the start of the internal-ID-indexed card stat view.|
|080eef94|DAT_080eef94|fffff059|EQ_NEW|-|INTERNAL_CARD_ID_TO_ROW_BIAS|stat_def_raw_id_to_row_bias_ef94|080eef7a|Signed offset of -4007 converts an internal card ID to its zero-based ROM row.|
|080eefbc|DAT_080eefbc|02000006|REF_ADD|02000006|player_card_inventory_base|card_inventory_limit_player_card_inventory_base_efbc|080eefaa|Base of the per-card inventory halfwords with banlist limit bits.|
|080ef00c|PTR_banlist_master_table_080ef00c|09e5f6cc|REF_REUSE|09e5f6cc|banlist_master_table|banlist_query_banlist_master_table_f00c|080eefe0|Banlist master records providing start pointer and entry count.|
|080ef108|DAT_080ef108|02000000|REF_ADD|02000000|EWRAM_BASE|deck_compliance_ewram_base_f108|080ef03a|Base used to address the EWRAM settings or deck record.|
|080ef10c|DAT_080ef10c|00001150|EQ_REUSE|-|DECK_RULE_LIST_A_COUNT_OFFSET|deck_compliance_deck_rule_list_a_count_offset_f10c|080ef03c,080ef074|Offset of the main deck entry count from EWRAM_BASE.|
|080ef110|PTR_card_stats_table_080ef110|098169b8|REF_REUSE|098169b8|card_stats_table|deck_compliance_stats_base_f110|080ef048,080ef090,080ef0dc|Base of card stat records at their slot-ID halfword, with a 22-byte stride.|
|080ef114|DAT_080ef114|00001154|EQ_REUSE|-|DECK_RULE_LIST_A_ICIDS_OFFSET|deck_compliance_deck_rule_list_a_icids_offset_f114|080ef04e|Offset of the main deck halfword entries from EWRAM_BASE.|
|080ef118|DAT_080ef118|ffffeeac|EQ_REUSE|-|DECK_RULE_LIST_A_BASE_NEG_ADJUST|deck_compliance_deck_rule_list_a_base_neg_adjust_f118|080ef078|Subtract the main deck array offset to recover EWRAM_BASE.|
|080ef11c|DAT_080ef11c|00001151|EQ_NEW|-|DECK_SIDE_COUNT_OFFSET|deck_compliance_deck_side_count_offset_f11c|080ef086,080ef0bc|Offset of the side deck entry count from EWRAM_BASE.|
|080ef120|DAT_080ef120|000011f4|EQ_NEW|-|DECK_SIDE_ICIDS_OFFSET|deck_compliance_deck_side_icids_offset_f120|080ef096|Offset of the side deck halfword entries from EWRAM_BASE.|
|080ef124|DAT_080ef124|ffffee0c|EQ_NEW|-|DECK_SIDE_BASE_NEG_ADJUST|deck_compliance_deck_side_base_neg_adjust_f124|080ef0c0|Subtract the side deck array offset from its base pointer to recover EWRAM_BASE.|
|080ef128|DAT_080ef128|00001152|EQ_REUSE|-|DECK_RULE_LIST_B_COUNT_OFFSET|deck_compliance_deck_rule_list_b_count_offset_f128|080ef0ce|Offset of the third deck entry count from EWRAM_BASE.|
|080ef12c|DAT_080ef12c|00001212|EQ_REUSE|-|DECK_RULE_LIST_B_ICIDS_OFFSET|deck_compliance_deck_rule_list_b_icids_offset_f12c|080ef0e0|Offset of the third deck halfword entries from EWRAM_BASE.|
|080ef1b4|DAT_080ef1b4|095b7cca|REF_ADD|095b7cca|card_catalog_last_id_u16|banlist_apply_card_catalog_last_id_u16_f1b4|080ef152,080ef18c|Halfword holding the largest standard card catalog index.|
|080ef1b8|PTR_card_stats_table_080ef1b8|098169b8|REF_REUSE|098169b8|card_stats_table|banlist_apply_stats_base_f1b8|080ef15a|Base of card stat records at their slot-ID halfword, with a 22-byte stride.|
|080ef1bc|DAT_080ef1bc|02000006|REF_ADD|02000006|player_card_inventory_base|banlist_apply_player_card_inventory_base_f1bc|080ef170|Base of the per-card inventory halfwords with banlist limit bits.|
|080ef1c0|DAT_080ef1c0|02000000|REF_ADD|02000000|EWRAM_BASE|banlist_apply_ewram_base_f1c0|080ef194|Base used to address the EWRAM settings or deck record.|
|080ef1c4|DAT_080ef1c4|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|banlist_apply_settings_offset_f1c4|080ef196|Offset of the settings word from EWRAM_BASE.|
|080ef1c8|DAT_080ef1c8|fffffc0f|EQ_NEW|-|GSETTINGS_BANLIST_INDEX_CLEAR_MASK|banlist_apply_gsettings_banlist_index_clear_mask_f1c8|080ef1a0|Clear bits 4 through 9 of the settings halfword before writing the selected banlist index.|
|080ef220|DAT_080ef220|020053f8|REF_ADD|020053f8|gRamBanlistTable|ram_banlist_query_grambanlisttable_f220|080ef1ee|EWRAM banlist blocks with 2-byte entries and a count byte at offset 0x200 per block.|
|080ef2b4|DAT_080ef2b4|095b7cca|REF_ADD|095b7cca|card_catalog_last_id_u16|ram_banlist_apply_card_catalog_last_id_u16_f2b4|080ef24e,080ef288|Halfword holding the largest standard card catalog index.|
|080ef2b8|PTR_card_stats_table_080ef2b8|098169b8|REF_REUSE|098169b8|card_stats_table|ram_banlist_apply_stats_base_f2b8|080ef256|Base of card stat records at their slot-ID halfword, with a 22-byte stride.|
|080ef2bc|DAT_080ef2bc|02000006|REF_ADD|02000006|player_card_inventory_base|ram_banlist_apply_player_card_inventory_base_f2bc|080ef26c|Base of the per-card inventory halfwords with banlist limit bits.|
|080ef2c0|DAT_080ef2c0|02000000|REF_ADD|02000000|EWRAM_BASE|ram_banlist_apply_ewram_base_f2c0|080ef290|Base used to address the EWRAM settings or deck record.|
|080ef2c4|DAT_080ef2c4|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|ram_banlist_apply_settings_offset_f2c4|080ef296|Offset of the settings word from EWRAM_BASE.|
|080ef2c8|DAT_080ef2c8|fffffc0f|EQ_NEW|-|GSETTINGS_BANLIST_INDEX_CLEAR_MASK|ram_banlist_apply_gsettings_banlist_index_clear_mask_f2c8|080ef2a0|Clear bits 4 through 9 of the settings halfword before writing the selected banlist index.|
|080ef2dc|DAT_080ef2dc|095b7cca|REF_ADD|095b7cca|card_catalog_last_id_u16|card_palette_card_catalog_last_id_u16_f2dc|080ef2d0|Halfword holding the largest standard card catalog index.|
|080ef2e0|DAT_080ef2e0|0984cfec|REF_ADD|0984cfec|card_type_palette_out_of_range|card_palette_card_type_palette_out_of_range_f2e0|080ef2d8|Fallback card frame palette returned for an out-of-range catalog index.|
|080ef300|PTR_card_stats_table_080ef300|098169b8|REF_REUSE|098169b8|card_stats_table|card_palette_stats_base_f300|080ef2e4|Base of card stat records at their slot-ID halfword, with a 22-byte stride.|
|080ef304|DAT_080ef304|0984cfcc|REF_ADD|0984cfcc|card_type_palette_trap|card_palette_card_type_palette_trap_f304|080ef2fa|Card frame palette selected for race 0x17.|
|080ef30c|DAT_080ef30c|0984cfac|REF_ADD|0984cfac|card_type_palette_spell|card_palette_card_type_palette_spell_f30c|080ef308|Card frame palette selected for race 0x16.|
|080ef330|DAT_080ef330|09e4f1c4|REF_ADD|09e4f1c4|card_subtype_category_table|card_palette_card_subtype_category_table_f330|080ef310|Existing 16-entry u32 card subtype grouping table.|
|080ef340|DAT_080ef340|0984cf4c|REF_ADD|0984cf4c|card_type_palette_group1|card_palette_card_type_palette_group1_f340|080ef33a|Card frame palette selected for subtype group 1.|
|080ef348|DAT_080ef348|0984cf6c|REF_ADD|0984cf6c|card_type_palette_group3|card_palette_card_type_palette_group3_f348|080ef344|Card frame palette selected for subtype group 3.|
|080ef350|DAT_080ef350|0984cf8c|REF_ADD|0984cf8c|card_type_palette_group2|card_palette_card_type_palette_group2_f350|080ef34c|Card frame palette selected for subtype group 2.|
|080ef358|DAT_080ef358|0984cf2c|REF_ADD|0984cf2c|card_type_palette_default|card_palette_card_type_palette_default_f358|080ef354|BG or OBJ frame palette for the default card subtype group.|
|080ef388|PTR_card_passcode_table_080ef388|095b94cc|REF_REUSE|095b94cc|card_passcode_table|passcode_decode_card_passcode_table_f388|080ef378|Encrypted card passcodes indexed by catalog index.|
|080ef3b8|DAT_080ef3b8|095b7cca|REF_ADD|095b7cca|card_catalog_last_id_u16|passcode_find_card_catalog_last_id_u16_f3b8|080ef3a8|Halfword holding the largest standard card catalog index.|
|080ef3e8|PTR_card_stats_table_080ef3e8|098169b8|REF_REUSE|098169b8|card_stats_table|variable_atk_stats_base_f3e8|080ef3c0|Base of card stat records at their slot-ID halfword, with a 22-byte stride.|
|080ef3ec|DAT_080ef3ec|000018b4|EQ_REUSE|-|MEGAROCK_DRAGON_CID|variable_atk_megarock_dragon_cid_f3ec|080ef3ca|Internal card ID of Megarock Dragon.|
|080ef3f0|DAT_080ef3f0|000014fc|EQ_REUSE|-|GRADIUS_OPTION_CID|variable_atk_gradius_option_cid_f3f0|080ef3d4|Internal card ID of Gradius Option.|
|080ef3f4|DAT_080ef3f4|00001388|EQ_NEW|-|VARIABLE_ATK_EARLY_CID_RANGE_END|variable_atk_variable_atk_early_cid_range_end_f3f4|080ef3de|Upper bound of the earliest internal card-ID comparison range in this predicate.|
|080ef408|DAT_080ef408|000016ca|EQ_NEW|-|GREN_MAJU_DA_EIZA_CID|variable_atk_gren_maju_da_eiza_cid_f408|080ef3f8|Internal card ID of Gren Maju Da Eiza.|
|080ef410|DAT_080ef410|000018b0|EQ_REUSE|-|LOST_GUARDIAN_CID|variable_atk_lost_guardian_cid_f410|080ef40c|Internal card ID of Lost Guardian.|
|080ef42c|DAT_080ef42c|0000191b|EQ_REUSE|-|TYRANNO_INFINITY_CID|variable_atk_tyranno_infinity_cid_f42c|080ef414|Internal card ID of Tyranno Infinity.|
|080ef44c|DAT_080ef44c|000019c4|EQ_REUSE|-|PARASITIC_TICKY_CID|variable_atk_parasitic_ticky_cid_f44c|080ef430|Internal card ID of Parasitic Ticky.|
|080ef470|PTR_card_stats_table_080ef470|098169b8|REF_REUSE|098169b8|card_stats_table|card_level_caption_stats_base_f470|080ef45a|Base of card stat records at their slot-ID halfword, with a 22-byte stride.|
|080ef474|PTR_level_signature_table_080ef474|09e5f71c|REF_REUSE|09e5f71c|level_signature_table|card_level_caption_level_signature_table_f474|080ef464|Fourteen custom ATK and DEF text records keyed by internal card ID, with a 20-byte stride.|
|080ef4a0|DAT_080ef4a0|00000fa6|EQ_NEW|-|INTERNAL_CARD_ID_BELOW_FIRST|card_flag_record_id_lower_bound_f4a0|080ef48c|Last out-of-range internal card ID below the first listed ID 4007.|
|080ef4a4|DAT_080ef4a4|0984a3f8|REF_ADD|0984a3f8|extended_card_flag_record_count|card_flag_record_extended_card_flag_record_count_f4a4|080ef492|Count halfword immediately following the eight-byte flag records.|
|080ef4b4|DAT_080ef4b4|fffff059|EQ_NEW|-|INTERNAL_CARD_ID_TO_ROW_BIAS|card_flag_record_id_to_row_bias_f4b4|080ef4a8|Signed offset of -4007 converts an internal card ID to its zero-based ROM row.|
|080ef4b8|DAT_080ef4b8|09845138|REF_ADD|09845138|extended_card_flag_records|card_flag_record_extended_card_flag_records_f4b8|080ef4ae|Base of the eight-byte internal-ID flag records.|
|080ef520|DAT_080ef520|030003a0|REF_ADD|030003a0|gSioLinkWork|sio_master_work_base_f520|080ef4f4|Low-level SIO link work area.|
|080ef524|DAT_080ef524|0000033f|EQ_REUSE|-|SIO_LINK_STATUS_FLAG_OFFSET|sio_master_sio_link_status_flag_offset_f524|080ef4f6|Link status byte checked before issuing the initial serial transfer.|
|080ef528|PTR_SIOCNT_080ef528|04000128|REF_REUSE|04000128|SIOCNT|sio_master_siocnt_f528|080ef50a|Serial control register and adjacent send halfword.|
|080ef52c|DAT_080ef52c|0000fefe|EQ_NEW|-|SIO_LINK_ROUND_HEADER|sio_master_sio_link_round_header_f52c|080ef50c|Handshake halfword sent and recognized through the serial data registers.|
|080ef530|PTR_TM3CNT_H_080ef530|0400010e|REF_REUSE|0400010e|TM3CNT_H|sio_master_tm3cnt_h_f530|080ef518|Timer 3 control register.|
|080ef560|DAT_080ef560|030007a4|REF_ADD|030007a4|gSioLinkRxRegs|sio_recv_gsiolinkrxregs_f560|080ef536|IWRAM destination for the eight bytes captured from the serial data registers.|
|080ef564|PTR_SIODATA32_080ef564|04000120|REF_REUSE|04000120|SIODATA32|sio_recv_siodata32_f564|080ef538|Base of the eight serial data register bytes captured by the receive handler.|
|080ef568|DAT_080ef568|0000fefe|EQ_NEW|-|SIO_LINK_ROUND_HEADER|sio_recv_sio_link_round_header_f568|080ef542|Handshake halfword sent and recognized through the serial data registers.|
|080ef56c|DAT_080ef56c|fffffbfc|EQ_NEW|-|SIO_RX_REG_BUFFER_TO_LINK_WORK_BIAS|sio_recv_sio_rx_reg_buffer_to_link_work_bias_f56c|080ef55a|Signed offset from the SIO register-capture buffer back to the link work base.|
|080ef640|DAT_080ef640|030003a0|REF_ADD|030003a0|gSioLinkWork|sio_recv_work_base_f640|080ef570|Low-level SIO link work area.|
|080ef644|DAT_080ef644|0000041c|EQ_NEW|-|SIO_LINK_PLAYER_LOOP_OFFSET|sio_recv_sio_link_player_loop_offset_f644|080ef580|Link work offset of the temporary player index used during the receive copy.|
|080ef648|DAT_080ef648|00000404|EQ_NEW|-|SIO_LINK_RX_REG_BUFFER_OFFSET|sio_recv_sio_link_rx_reg_buffer_offset_f648|080ef592|Link work offset of the receive register-capture buffer.|
|080ef64c|DAT_080ef64c|0000040c|EQ_NEW|-|SIO_LINK_SAVED_BUFFER_PTR_OFFSET|sio_recv_sio_link_saved_buffer_ptr_offset_f64c|080ef5c6|Link work offset that holds the previous receive-record pointer after the final round.|
|080ef650|DAT_080ef650|0000033e|EQ_NEW|-|SIO_LINK_MASTER_FLAG_OFFSET|sio_recv_sio_link_master_flag_offset_f650|080ef5f8|Link work flag that gates Timer 3 and the next serial START request.|
|080ef654|PTR_TM3CNT_H_080ef654|0400010e|REF_REUSE|0400010e|TM3CNT_H|sio_recv_tm3cnt_h_f654|080ef602,080ef632|Timer 3 control register.|
|080ef658|PTR_SIOCNT_080ef658|04000128|REF_REUSE|04000128|SIOCNT|sio_recv_siocnt_f658|080ef612,080ef628|Serial control register and adjacent send halfword.|
|080ef750|PTR_IME_080ef750|04000208|REF_REUSE|04000208|IME|sio_init_ime_f750|080ef66a,080ef712|Master interrupt enable register.|
|080ef754|PTR_IE_080ef754|04000200|REF_REUSE|04000200|IE|sio_init_ie_f754|080ef670,080ef716|Interrupt enable register.|
|080ef758|DAT_080ef758|0000ff3f|EQ_NEW|-|IE_SIO_TIMER3_CLEAR_MASK|sio_init_ie_sio_timer3_clear_mask_f758|080ef674|Clear both the Timer 3 and Serial interrupt-enable bits in IE.|
|080ef75c|DAT_080ef75c|030003a0|REF_ADD|030003a0|gSioLinkWork|sio_init_work_base_f75c|080ef682|Low-level SIO link work area.|
|080ef760|DAT_080ef760|05000116|EQ_NEW|-|SIO_LINK_WORK_CPUSET_CLEAR|sio_init_sio_link_work_cpuset_clear_f760|080ef684|BIOS CpuSet fixed-source 32-bit fill of 0x116 words for the low-level link work area.|
|080ef764|DAT_080ef764|00000346|EQ_NEW|-|SIO_LINK_INIT_HALFWORD_OFFSET|sio_init_sio_link_init_halfword_offset_f764|080ef6d4|Offset of the link work halfword zeroed during connection initialization.|
|080ef768|PTR_RCNT_080ef768|04000134|REF_REUSE|04000134|RCNT|sio_init_rcnt_f768|080ef6dc|SIO mode control register.|
|080ef76c|PTR_SIOCNT_080ef76c|04000128|REF_REUSE|04000128|SIOCNT|sio_init_siocnt_f76c|080ef6e0|Serial control register and adjacent send halfword.|
|080ef770|DAT_080ef770|00004003|EQ_NEW|-|SIOCNT_LINK_NORMAL8_IRQ_INIT|sio_init_siocnt_link_normal8_irq_init_f770|080ef6ec|SIOCNT initial normal 8-bit configuration with the serial IRQ enabled and clock selection bits set.|
|080ef774|DAT_080ef774|080ef535|REF_THUMB|080ef535|handle_sio_recv_packet + 1|sio_init_irq_thumb_callback_f774|080ef720|Thumb address of the installed low-level serial receive handler.|
|080ef778|DAT_080ef778|0000042c|EQ_NEW|-|SIO_LINK_CONTROL_SNAPSHOT_OFFSET|sio_init_sio_link_control_snapshot_offset_f778|080ef72e|Offset at which init_sio_connection snapshots SIOCNT as a word.|
|080ef7b4|PTR_IME_080ef7b4|04000208|REF_REUSE|04000208|IME|sio_reset_ime_f7b4|080ef77c|Master interrupt enable register.|
|080ef7b8|PTR_IE_080ef7b8|04000200|REF_REUSE|04000200|IE|sio_reset_ie_f7b8|080ef782|Interrupt enable register.|
|080ef7bc|DAT_080ef7bc|0000ff3f|EQ_NEW|-|IE_SIO_TIMER3_CLEAR_MASK|sio_reset_ie_sio_timer3_clear_mask_f7bc|080ef786|Clear both the Timer 3 and Serial interrupt-enable bits in IE.|
|080ef7c0|DAT_080ef7c0|030003a0|REF_ADD|030003a0|gSioLinkWork|sio_reset_work_base_f7c0|080ef78c|Low-level SIO link work area.|
|080ef7c4|PTR_TM3CNT_L_080ef7c4|0400010c|REF_REUSE|0400010c|TM3CNT_L|sio_reset_tm3cnt_l_f7c4|080ef79c|Timer 3 reload register.|
|080ef7c8|DAT_080ef7c8|0000b1fc|EQ_NEW|-|SIO_LINK_TIMER3_RELOAD|sio_reset_sio_link_timer3_reload_f7c8|080ef79e|Timer 3 reload value written by the SIO link reset.|
|080ef80c|DAT_080ef80c|030003a0|REF_ADD|030003a0|gSioLinkWork|sio_checksum_work_base_f80c|080ef7d0,080ef7fa|Low-level SIO link work area.|
|080ef810|DAT_080ef810|0000035e|EQ_NEW|-|SIO_LINK_CHECKSUM_OFFSET|sio_checksum_sio_link_checksum_offset_f810|080ef7d2,080ef7fe|Offset of the complemented 16-bit packet checksum.|
|080ef814|PTR_DISPSTAT_080ef814|04000004|EQ_REUSE|-|CPU_SET_COPY_4_WORDS|sio_checksum_cpu_set_copy_4_words_f814|080ef7dc|BIOS CpuSet 32-bit copy control for four words loaded into r2.|

## 目标及常量

| REF 地址 | 既有主符号 | 计划主符号 | 既有原生入边数量 |
|---|---|---|---:|
|02000000|EWRAM_BASE|EWRAM_BASE|282|
|02000006|player_card_inventory_base|player_card_inventory_base|24|
|020053f8|DAT_020053f8|gRamBanlistTable|4|
|0201af20|gGlSceneWork|gGlSceneWork|1|
|03000040|gPrng|gPrng|475|
|030003a0|gSioLinkWork|gSioLinkWork|5|
|030007a4|DAT_030007a4|gSioLinkRxRegs|3|
|03004c08|DAT_03004c08|gOamAffineSlotCounter|2|
|0400010c|TM3CNT_L|TM3CNT_L|3|
|0400010e|TM3CNT_H|TM3CNT_H|5|
|04000120|SIODATA32|SIODATA32|2|
|04000128|SIOCNT|SIOCNT|28|
|04000134|RCNT|RCNT|2|
|04000200|IE|IE|31|
|04000208|IME|IME|33|
|080000ae|ROM_REGION_CODE_ADDR|ROM_REGION_CODE_ADDR|38|
|08000f40|game_str_pointer_table|game_str_pointer_table|233|
|095b7cca|card_catalog_last_id_u16|card_catalog_last_id_u16|39|
|095b7ccc|cards_ids_array|cards_ids_array|2|
|095b94cc|card_passcode_table|card_passcode_table|3|
|095bb594|card_names_table|card_names_table|1|
|095f3a5c|card_name_pointer_table|card_name_pointer_table|2|
|095fff0c|card_descs_table|card_descs_table|1|
|0980a508|card_desc_pointer_table|card_desc_pointer_table|2|
|098169b8|card_stats_table|card_stats_table|310|
|09821e04|DWORD_09821e04|extended_card_stats_table|11|
|0983885c|DWORD_0983885c|card_encoded_name_offsets|1|
|0983a924|-|card_encoded_name_pool|0|
|09845138|-|extended_card_flag_records|0|
|0984a3f8|DAT_0984a3f8|extended_card_flag_record_count|1|
|0984cf2c|DWORD_0984cf2c|card_type_palette_default|1|
|0984cf4c|DWORD_0984cf4c|card_type_palette_group1|1|
|0984cf6c|DWORD_0984cf6c|card_type_palette_group3|1|
|0984cf8c|DWORD_0984cf8c|card_type_palette_group2|1|
|0984cfac|DWORD_0984cfac|card_type_palette_spell|1|
|0984cfcc|DWORD_0984cfcc|card_type_palette_trap|1|
|0984cfec|DWORD_0984cfec|card_type_palette_out_of_range|1|
|09db9c10|game_str_ja|game_str_ja|97|
|09dc4474|DWORD_09dc4474|game_str_ja_1642|1|
|09dc4578|DWORD_09dc4578|game_str_ja_1643|1|
|09dc458e|DAT_09dc458e|game_str_ja_1644|1|
|09dc45a4|DWORD_09dc45a4|game_str_ja_1645|1|
|09dc45ba|DAT_09dc45ba|game_str_ja_1646|1|
|09dc45d0|DWORD_09dc45d0|game_str_ja_1647|1|
|09dc45e4|DWORD_09dc45e4|game_str_ja_1648|1|
|09dc45f8|DWORD_09dc45f8|game_str_ja_1649|1|
|09dc460c|DWORD_09dc460c|game_str_ja_1650|1|
|09dcf472|s__09dcf472|game_str_en_1642|1|
|09dcf474|DWORD_09dcf474|game_str_en_1643|1|
|09dcf476|DWORD_09dcf474+2|game_str_en_1644|1|
|09dcf478|DWORD_09dcf478|game_str_en_1645|1|
|09dcf47a|DWORD_09dcf478+2|game_str_en_1646|1|
|09dcf47c|DWORD_09dcf47c|game_str_en_1647|1|
|09dcf47e|DWORD_09dcf47c+2|game_str_en_1648|1|
|09dcf480|DWORD_09dcf480|game_str_en_1649|1|
|09dcf482|DWORD_09dcf480+2|game_str_en_1650|1|
|09ddb7e0|DWORD_09ddb7e0|game_str_de_1642|1|
|09ddb7e2|DWORD_09ddb7e0+2|game_str_de_1643|1|
|09ddb7e4|DWORD_09ddb7e4|game_str_de_1644|1|
|09ddb7e6|DWORD_09ddb7e4+2|game_str_de_1645|1|
|09ddb7e8|DWORD_09ddb7e8|game_str_de_1646|1|
|09ddb7ea|DWORD_09ddb7e8+2|game_str_de_1647|1|
|09ddb7ec|DWORD_09ddb7ec|game_str_de_1648|1|
|09ddb7ee|DWORD_09ddb7ec+2|game_str_de_1649|1|
|09ddb7f0|DWORD_09ddb7f0|game_str_de_1650|1|
|09de7cb8|DWORD_09de7cb8|game_str_fr_1642|1|
|09de7cba|DWORD_09de7cb8+2|game_str_fr_1643|1|
|09de7cbc|DWORD_09de7cbc|game_str_fr_1644|1|
|09de7cbe|DWORD_09de7cbc+2|game_str_fr_1645|1|
|09de7cc0|DWORD_09de7cc0|game_str_fr_1646|1|
|09de7cc2|DWORD_09de7cc0+2|game_str_fr_1647|1|
|09de7cc4|DWORD_09de7cc4|game_str_fr_1648|1|
|09de7cc6|DWORD_09de7cc4+2|game_str_fr_1649|1|
|09de7cc8|DWORD_09de7cc8|game_str_fr_1650|1|
|09df3c68|DWORD_09df3c68|game_str_it_1642|1|
|09df3c6a|DWORD_09df3c68+2|game_str_it_1643|1|
|09df3c6c|DWORD_09df3c6c|game_str_it_1644|1|
|09df3c6e|DWORD_09df3c6c+2|game_str_it_1645|1|
|09df3c70|DWORD_09df3c70|game_str_it_1646|1|
|09df3c72|DWORD_09df3c70+2|game_str_it_1647|1|
|09df3c74|DWORD_09df3c74|game_str_it_1648|1|
|09df3c76|DWORD_09df3c74+2|game_str_it_1649|1|
|09df3c78|DWORD_09df3c78|game_str_it_1650|1|
|09e4f1c4|card_subtype_category_table|card_subtype_category_table|27|
|09e4f348|DWORD_09e4f348|empty_game_text_string|2|
|09e5ef20|DWORD_09e5ef20|gl_scene_step_callbacks|2|
|09e5f6cc|banlist_master_table|banlist_master_table|2|
|09e5f71c|level_signature_table|level_signature_table|2|
|080ef535|handle_sio_recv_packet+1|handle_sio_recv_packet+1|2|

保持已有正式目标主标签身份及有效边。地址无正式主符号时建 USER_DEFINED primary，旧分析符号可为次标签，动态自动名自然消失。近邻用户标签及交叠分析 Data 的边界保持，被指向字节按精确地址接边。080ef774 保持 odd 目标 080ef535，GAS 使用 handle_sio_recv_packet + 1。080ef814 现有 DEFAULT DATA 指向 DISPSTAT（04000004）为错误推断，080ef7dc 的 LDR 将其加载到 r2，080ef7de 将 r2 直接作为 bios_cpu_set 控制字。只移除 080ef814 自身操作数 0 的误 DATA，添加既有 CPU_SET_COPY_4_WORDS equate，保留字槽原生 Data type、080ef7dc 读槽边以及 DISPSTAT 其他真实引用。

| EQ_NEW 名 | 值 |
|---|---:|
|DECK_SIDE_BASE_NEG_ADJUST|0xffffee0c|
|DECK_SIDE_COUNT_OFFSET|0x00001151|
|DECK_SIDE_ICIDS_OFFSET|0x000011f4|
|GAME_STR_ES_1642_FROM_JA_DELTA|0x0003b55e|
|GAME_STR_ES_1643_FROM_JA_DELTA|0x0003b45c|
|GAME_STR_ES_1644_FROM_JA_DELTA|0x0003b448|
|GAME_STR_ES_1645_FROM_JA_DELTA|0x0003b434|
|GAME_STR_ES_1646_FROM_JA_DELTA|0x0003b420|
|GAME_STR_ES_1647_FROM_JA_DELTA|0x0003b40c|
|GAME_STR_ES_1648_FROM_JA_DELTA|0x0003b3fa|
|GAME_STR_ES_1649_FROM_JA_DELTA|0x0003b3e8|
|GAME_STR_ES_1650_FROM_JA_DELTA|0x0003b3d6|
|GAME_TEXT_FAMILY_B_ID_BASE|0x00000212|
|GAME_TEXT_FAMILY_C_ID_BASE|0x00000226|
|GAME_TEXT_FAMILY_D_ID_BASE|0x0000023a|
|GL_AFFINE_OAM_ATTR01_INITIAL|0xc000a300|
|GREN_MAJU_DA_EIZA_CID|0x000016ca|
|GSETTINGS_BANLIST_INDEX_CLEAR_MASK|0xfffffc0f|
|IE_SIO_TIMER3_CLEAR_MASK|0x0000ff3f|
|INTERNAL_CARD_ID_BELOW_FIRST|0x00000fa6|
|INTERNAL_CARD_ID_LAST|0x00001ba6|
|INTERNAL_CARD_ID_TO_ROW_BIAS|0xfffff059|
|SIOCNT_LINK_NORMAL8_IRQ_INIT|0x00004003|
|SIO_LINK_CHECKSUM_OFFSET|0x0000035e|
|SIO_LINK_INIT_HALFWORD_OFFSET|0x00000346|
|SIO_LINK_MASTER_FLAG_OFFSET|0x0000033e|
|SIO_LINK_PLAYER_LOOP_OFFSET|0x0000041c|
|SIO_LINK_ROUND_HEADER|0x0000fefe|
|SIO_LINK_RX_REG_BUFFER_OFFSET|0x00000404|
|SIO_LINK_SAVED_BUFFER_PTR_OFFSET|0x0000040c|
|SIO_LINK_CONTROL_SNAPSHOT_OFFSET|0x0000042c|
|SIO_LINK_TIMER3_RELOAD|0x0000b1fc|
|SIO_LINK_WORK_CPUSET_CLEAR|0x05000116|
|SIO_RX_REG_BUFFER_TO_LINK_WORK_BIAS|0xfffffbfc|
|VARIABLE_ATK_EARLY_CID_RANGE_END|0x00001388|

存量 EQ_REUSE 的值、作用和出处按仓库已有定义。OAM 两项见 constants/oam_attr.inc，游戏字符串的掩码及 gSettings 偏移见 constants/ewram.inc 与 constants/name_input.inc，卡片 ID、缺字段哨兵及 deck offsets 见 constants/card_info.inc，CPU_SET_COPY_4_WORDS 见 constants/gba_mem.inc:257。LANG_SELECT_STAGE_CLEAR_MASK 是 gPrng+0x204 的同一阶段字段，GL 也只清该半字的 bits 6..13，因此复用已有精确值。GPRNG_STEP_CTR_MASK 所记的 gPrng+0x202 为另一字段。新标量可按地址相关分组加入 constants/card_info.inc 的 Seg-6 小节。

| 新 GAS 目标名 | 值 | 定义位置 |
|---|---|---|
|gRamBanlistTable|0x020053f8|constants/ewram.inc|
|gSioLinkRxRegs|0x030007a4|constants/iwram.inc|
|gOamAffineSlotCounter|0x03004c08|constants/iwram.inc|
|extended_card_stats_table|0x09821e04|constants/rom_data.inc，同值已汇编数据 card_2098 + 2|
|card_encoded_name_offsets|0x0983885c|constants/rom_data.inc，既有 ROM 资产范围|
|card_encoded_name_pool|0x0983a924|constants/rom_data.inc，既有 ROM 资产范围|
|extended_card_flag_records|0x09845138|constants/rom_data.inc，既有 ROM 资产范围|

目标或槽的别名在段外完整中间导出发生的格式投影，先核实原 u32、槽地址及已评审表达式，再保留段外源文件原拼写。现有 45 个本地化资源标签的链接值以生成 ELF 为准，对应 Ghidra USER 目标名仅用于修正本段指针边。西语九个分支保留原 JA 基址加精确正偏移。


## R7 carve 计划

以下汇编块按原 .incbin 锚点给出替换文本。保持原锚点总长，段外 Ghidra 已定义数据、有效入边和 USER 标签按前表保留。四个锚点覆盖五个结构化区间。

### asm/rom.s:2439，旧 0x1E5EF1E 长 0x12

```asm
    .zero 2
gl_scene_step_callbacks:
    .word init_gl_scene_state + 1
    .word return_one_gl_stub + 1
    .word tick_gl_fade_transition + 1
    .word 0
```

| 表项地址 | 原 u32 | Ghidra DATA 目标 | 源码表达式 | 实际职责 |
|---|---|---|---|---|
|09e5ef20|080ee52d|080ee52d|init_gl_scene_state + 1|GL 初始化，复用 Seg-5 的既有函数|
|09e5ef24|080ee651|080ee651|return_one_gl_stub + 1|固定成功，推进到下一状态|
|09e5ef28|080ee6c1|080ee6c1|tick_gl_fade_transition + 1|逐帧运行退出渐变|
|09e5ef2c|00000000|-|0|停止 sentinel|

080ee716 读取表地址字槽 080ee758。080ee720–080ee72e 从 8 bit 状态索引寻址，并在 NULL 时完成。080ee730 通过 invoke_r0 执行，保留各 Thumb 指针 bit0=1。09e5ef20 保持现有 dword 及两条原生入边（080ee716 PARAM、080ee72a DATA），其原生 outgoing 为空。09e5ef24/28/2c 在补库存中均未定义，逐项定义 u32，为 09e5ef20/24/28 添加指向奇地址的 operand 0 primary USER_DEFINED DATA。NULL 项无 outgoing。三个偶入口保留既有 Function ID、body、入口模式和正式函数名。09e5ef1e 两字节零对齐与 09e5ef30 下一资产起址不变。

### asm/rom.s:2120，旧 0x1E4F1C4 长 0x40

```asm
card_subtype_category_table:
    .word 0, 1, 3, 3, 2, 2, 1, 1
    .word 1, 0, 4, 5, 6, 7, 8, 9
```

在 GNU 将 constants/rom_data.inc 的同名绝对定义迁移为实际源标签，保持地址 09e4f1c4 与现有 Ghidra USER 主符号 ID。18 处段外精确原始指针与本段 080ef330 同地址。080ef310–080ef31e 读取 card_stats subtype 后按 4 字节索引，既有 F17/F18 消费证实是同一类别分组。

### asm/rom.s:2122，旧 0x1E4F204 长 0x2B4

```asm
    .incbin "roms/2343.gba", 0x1E4F204, 0x144
empty_game_text_string:
    .asciz ""
    .incbin "roms/2343.gba", 0x1E4F349, 0x16F
```

保留前置 card_attr_order_table 源标签。09e4f348 位于既有七项 trap_subtype_sort_offsets 之后，由四个 family 字符串函数的零参数分支直接返回。结构化已消费的首个 NUL。

### asm/rom.s:193，旧 0x1832602 长 0x1CF4A

```asm
    .incbin "roms/2343.gba", 0x1832602, 0x17DF6
extended_card_flag_record_count:
    .hword 0x0a58
    .incbin "roms/2343.gba", 0x184A3FA, 0x2B32
card_type_palette_default:
    .hword 0x03e0, 0x52d6, 0x2508, 0x358a, 0x41cd, 0x5251, 0x57bf, 0x57df
    .hword 0x63df, 0x3611, 0x435d, 0x2a36, 0x375e, 0x373d, 0x331c, 0x3296
card_type_palette_group1:
    .hword 0x03e0, 0x52d6, 0x2508, 0x358a, 0x41cd, 0x5251, 0x46dc, 0x46da
    .hword 0x46da, 0x0114, 0x05ba, 0x090e, 0x05ba, 0x0198, 0x0998, 0x0114
card_type_palette_group3:
    .hword 0x03e0, 0x52d6, 0x2508, 0x358a, 0x41cd, 0x5251, 0x729a, 0x76ba
    .hword 0x7add, 0x414d, 0x7218, 0x5151, 0x69d6, 0x65b6, 0x61b5, 0x3618
card_type_palette_group2:
    .hword 0x03e0, 0x52d6, 0x2508, 0x358a, 0x41cd, 0x5251, 0x7291, 0x72b1
    .hword 0x76d2, 0x4546, 0x69c6, 0x5142, 0x69c6, 0x69a4, 0x69a0, 0x25b1
card_type_palette_spell:
    .hword 0x03e0, 0x52d6, 0x2508, 0x358a, 0x41cd, 0x5251, 0x6395, 0x67b6
    .hword 0x73d9, 0x3626, 0x530c, 0x3621, 0x46c8, 0x42c4, 0x3ac0, 0x29d5
card_type_palette_trap:
    .hword 0x03e0, 0x52d6, 0x2508, 0x358a, 0x41cd, 0x5251, 0x66df, 0x6adf
    .hword 0x6b1f, 0x3935, 0x499c, 0x45b6, 0x51bd, 0x51bd, 0x51dd, 0x2a3a
card_type_palette_out_of_range:
    .hword 0x03e0, 0x52d6, 0x2508, 0x358a, 0x41cd, 0x5251, 0x5bdf, 0x67ff
    .hword 0x73ff, 0x52d8, 0x5bdf, 0x471a, 0x5bdf, 0x53df, 0x47bf, 0x4b5c
    .incbin "roms/2343.gba", 0x184D00C, 0x2540
```

七块 palette 各 16 色按 ROM 原半字写回。0984a3f8 是 080ef494 所读 u16 上界计数，0xA58×8 恰覆盖 09845138..0984a3f8，各记录前两个半字由 080ef4e0 作为 flags 消费。0983885c..0983a924 为 2,098×u32 偏移表，后接 16 bit 编码名称池直到 09845138。偏移逐项校对为偶，2054 个唯一名称起点都存在 u16 NUL。长资源数据沿用已有 ROM 数据范围，以精确 GAS/Ghidra 入口标记已知视图。09821e04 落于已导出的 card_2098+2，沿用生成的 card-stats 数据范围。

四处源锚点回拼逐字节与原 ROM 对照均一致。结构化量为 309 B，其中 GL 段 18 B 含零对齐及 NULL。


## R5 函数改名及调用随动

按下表更改 10 个有明确证据的现名。保留所有既有原生 Function ID、入口模式、body 与 ABI，增删函数为零。九个扩展统计访问器的数字字段名保留，其现行字段职责见 plate，以免沿段外批量替换旧引用。

| 地址 | 原名 | 新名 | direct BL / odd DATA | 核心证据 |
|---|---|---|---|---|
|080ee7ac|select_charset_then_load_name|get_localized_card_name|19 / 0|按 catalog index 与参数语言返回本地化字串，函数无字符集状态写入|
|080ee988|resolve_card_gfx_pointer_by_type|get_encoded_card_name|6 / 0|普通分支以索引和相对偏移返回编码名称字串，消费者直接 strlen/strcpy 或解析字形|
|080eeb54|card_data_query|get_localized_card_description|4 / 0|六语描述 offset 指向文本池，非通用属性读取|
|080eec28|query_card_data_by_internal_id|get_card_description_by_internal_id|0 / 0|ICID 转 catalog index 再按设置语言取得描述字符串|
|080eef9c|get_card_type_bits_by_internal_id|get_active_banlist_limit_by_internal_id|10 / 0|读取 080ef14c/080ef248 写入同一字节的低两位，值为当前禁限数量|
|080ef2cc|resolve_card_type_icon_ptr|get_card_type_palette|5 / 0|五条调用均把结果作为 32 B palette 复制的源|
|080ef370|get_card_passcode_hash|decode_card_passcode_bcd|2 / 0|以卡片索引执行 LCG XOR 解密，返回十进制数字的 packed BCD|
|080ef38c|find_card_index_by_passcode_hash|find_card_index_by_passcode_bcd|0 / 0|对解密后的 packed BCD 密码作精确匹配|
|080ef3bc|check_card_atk_in_valid_range|has_custom_card_atk_def_text|3 / 0|接受的 CID 集合精确匹配 ATK/DEF 字符串表的 14 条记录键|
|080ef454|lookup_level_glyph_index|lookup_card_atk_def_text_index|4 / 0|比较 ATK/DEF 字符串表每条记录起始 ID 并返回行索引|

| BL PC | 旧操作数 | 新操作数 | 源码位置 |
|---|---|---|---|
|0801d59c|resolve_card_gfx_pointer_by_type|get_encoded_card_name|01_vija_scene_text.s:1367|
|0801d5c2|select_charset_then_load_name|get_localized_card_name|01_vija_scene_text.s:1386|
|0801d612|select_charset_then_load_name|get_localized_card_name|01_vija_scene_text.s:1428|
|0801d938|lookup_level_glyph_index|lookup_card_atk_def_text_index|01_vija_scene_text.s:1843|
|0801da32|resolve_card_type_icon_ptr|get_card_type_palette|01_vija_scene_text.s:1976|
|0801da74|check_card_atk_in_valid_range|has_custom_card_atk_def_text|01_vija_scene_text.s:2003|
|0801dad4|resolve_card_type_icon_ptr|get_card_type_palette|01_vija_scene_text.s:2052|
|0801db44|resolve_card_type_icon_ptr|get_card_type_palette|01_vija_scene_text.s:2102|
|0801dc22|resolve_card_gfx_pointer_by_type|get_encoded_card_name|01_vija_scene_text.s:2223|
|0801dc42|select_charset_then_load_name|get_localized_card_name|01_vija_scene_text.s:2239|
|0801e46c|card_data_query|get_localized_card_description|01_vija_scene_text.s:3380|
|0807e1d2|get_card_type_bits_by_internal_id|get_active_banlist_limit_by_internal_id|10_equip_effect_dispatch.s:9132|
|0807ee40|get_card_type_bits_by_internal_id|get_active_banlist_limit_by_internal_id|10_equip_effect_dispatch.s:10747|
|0807efc0|get_card_type_bits_by_internal_id|get_active_banlist_limit_by_internal_id|10_equip_effect_dispatch.s:10918|
|080ae582|get_card_type_bits_by_internal_id|get_active_banlist_limit_by_internal_id|14_equip_ai_scoring.s:14830|
|080aea3e|get_card_type_bits_by_internal_id|get_active_banlist_limit_by_internal_id|14_equip_ai_scoring.s:15451|
|080aeac8|get_card_type_bits_by_internal_id|get_active_banlist_limit_by_internal_id|14_equip_ai_scoring.s:15520|
|080b47a8|get_card_type_bits_by_internal_id|get_active_banlist_limit_by_internal_id|14_equip_ai_scoring.s:28296|
|080b59f2|get_card_type_bits_by_internal_id|get_active_banlist_limit_by_internal_id|15_equip_target_summon_zoom.s:900|
|080b731a|get_card_type_bits_by_internal_id|get_active_banlist_limit_by_internal_id|15_equip_target_summon_zoom.s:4442|
|080b9a68|get_card_type_bits_by_internal_id|get_active_banlist_limit_by_internal_id|15_equip_target_summon_zoom.s:9824|
|080c01ba|check_card_atk_in_valid_range|has_custom_card_atk_def_text|15_equip_target_summon_zoom.s:23595|
|080c01c4|lookup_level_glyph_index|lookup_card_atk_def_text_index|15_equip_target_summon_zoom.s:23599|
|080c01d2|lookup_level_glyph_index|lookup_card_atk_def_text_index|15_equip_target_summon_zoom.s:23605|
|080c062c|resolve_card_type_icon_ptr|get_card_type_palette|15_equip_target_summon_zoom.s:24201|
|080c99a4|card_data_query|get_localized_card_description|16_duelfield_zone.s:17774|
|080caf8c|select_charset_then_load_name|get_localized_card_name|16_duelfield_zone.s:20652|
|080d38fe|select_charset_then_load_name|get_localized_card_name|17_duelfield_pack_frame.s:16116|
|080dbd18|select_charset_then_load_name|get_localized_card_name|18_pack_card_info.s:12323|
|080dec14|resolve_card_type_icon_ptr|get_card_type_palette|18_pack_card_info.s:18561|
|080dedc0|select_charset_then_load_name|get_localized_card_name|18_pack_card_info.s:18780|
|080df116|check_card_atk_in_valid_range|has_custom_card_atk_def_text|18_pack_card_info.s:19211|
|080df120|lookup_level_glyph_index|lookup_card_atk_def_text_index|18_pack_card_info.s:19215|
|080e02e6|get_card_passcode_hash|decode_card_passcode_bcd|19_pack_eligibility_anim.s:2014|
|080e0e72|select_charset_then_load_name|get_localized_card_name|19_pack_eligibility_anim.s:3520|
|080eec16|select_charset_then_load_name|get_localized_card_name|20_anim_jp_tileblit.s:12056|
|080eec42|card_data_query|get_localized_card_description|20_anim_jp_tileblit.s:12089|
|080ef39a|get_card_passcode_hash|decode_card_passcode_bcd|20_anim_jp_tileblit.s:13274|
|080f51f6|select_charset_then_load_name|get_localized_card_name|21_font_title_scene.s:2446|
|080f9ce6|select_charset_then_load_name|get_localized_card_name|21_font_title_scene.s:13607|
|080f9d2a|select_charset_then_load_name|get_localized_card_name|21_font_title_scene.s:13639|
|081009a2|resolve_card_gfx_pointer_by_type|get_encoded_card_name|22_cardlist_scene.s:5771|
|081009bc|select_charset_then_load_name|get_localized_card_name|22_cardlist_scene.s:5784|
|08100ac4|select_charset_then_load_name|get_localized_card_name|22_cardlist_scene.s:5918|
|08100b20|resolve_card_gfx_pointer_by_type|get_encoded_card_name|22_cardlist_scene.s:5960|
|08106c36|card_data_query|get_localized_card_description|22_cardlist_scene.s:18922|
|081073da|select_charset_then_load_name|get_localized_card_name|22_cardlist_scene.s:19956|
|08107470|select_charset_then_load_name|get_localized_card_name|22_cardlist_scene.s:20031|
|081074de|select_charset_then_load_name|get_localized_card_name|22_cardlist_scene.s:20084|
|0810826c|resolve_card_gfx_pointer_by_type|get_encoded_card_name|23_sound_cardlist_libc.s:1298|
|081082a2|select_charset_then_load_name|get_localized_card_name|23_sound_cardlist_libc.s:1324|
|0810a9ca|resolve_card_gfx_pointer_by_type|get_encoded_card_name|23_sound_cardlist_libc.s:6633|
|0810a9ee|select_charset_then_load_name|get_localized_card_name|23_sound_cardlist_libc.s:6651|

两处 SIO 回调存储 080ef724 与 080ef728 既有 ANALYSIS DATA 保留，080ef774 添到 080ef535 的 primary USER_DEFINED DATA。该回调函数名及奇地址派生符号保持。三个 GL 分派入口按 R7 保存现名和地址。按本节十项同步现行 CSV。十个更名入口的偶地址与 THUMB OR1 全 ROM 物理扫证均为 0。历史 proposal/review 保留历史名称。

## R5 ASCII plate

下面地址逐址替换已有原生 plate，共 43 处段内、15 处实含旧名的段外随动。已有 doc/dev/eval/<地址>.plate.txt 同步为相同 ASCII plate。

仅旧快照含旧名而原生已有当前文字的地址为 080dbcfc, 080e0d40。对应快照同步到原生基线文本，无需额外 Ghidra 写入。

### 0801d510 render_card_name_to_line_buf

```text
Render the card name for r0 into the glyph line buffer. Load gFontJpCtx directly from its literal and configure it using the low three bits of gSettings. gCardInfoPageState participates in choosing get_encoded_card_name or get_localized_card_name. Race values 0x16 and 0x17 in card_stats_table select 7 for the fourth glyph renderer argument (r3), which defaults to 8. Walk the selected string and stop drawing when the cumulative width would exceed 0x5c.
```

### 0801d92c draw_card_level_label_to_vram

```text
r0 is the card ID. Call lookup_card_atk_def_text_index and return 0 if it returns -1, which indicates that the card has no matching custom text row. Otherwise call setup_line_buf_pos_and_font at (0xe, 2), render the indexed text through render_card_level_text_to_buf, and commit the line buffer to 0x06008580. Update the BG tilemap entries and return 1. Called by card_image_decode_wrapper.
```

### 0801dbdc render_card_name_to_desc_page_vram

```text
@ Render the card name on the description page. Extract the index from bits 3 through 16 of
@ gCardInfoPageState+0 with logical (word << 15) >> 18. Bit 0 selects get_encoded_card_name
@ when set and get_localized_card_name with the low three bits of gSettings otherwise.
@ Render the selected string, clear 0x1000 bytes at 0x06007100 through zero_fill_by_halfword,
@ and commit the line buffer to that address.
@ Rewrite the BG tilemap using one of two layouts selected by the current state. Clear the
@ scroll state at gCardInfoPageState+0x18 and +0x1c, and the halfword at gPrng+0x1e2.
```

### 0801e440 card_info_page_entry

```text
@ Top-level card info page init: decodes card image, renders name+description+stats.
@ Both the image and description use the card index in bits 3 through 16 of
@ gCardInfoPageState+0, extracted by logical (word << 15) >> 18.
@ Calls: card_info_page_init_bg0, card_image_decode_wrapper, render_card_name_to_desc_page_vram,
@   get_localized_card_description, render_card_description_text, card_info_page_finalize.
@ r1=[r4+0xc] pal_offset, r2=[r4+0x10] atk_stat passed to card_image_decode_wrapper.
@ Returns void (Pattern B: pop {r4}; pop {r0}; bx r0).
```

### 080c0180 draw_card_stats_label_to_obj_tile_vram

```text
Render a card's stats or level text to OBJ tile VRAM at0x06017840. Map ATK/DEF0xffff to0 and initialize the line buffer. If has_custom_card_atk_def_text returns0, render ATK/DEF. Otherwise render level text only when lookup_card_atk_def_text_index returns!=-1; a -1 result has no ATK/DEF fallback. Finally write the line buffer with ink pair0x0808. Input r0 is a u16 card index.
```

### 080c992c init_card_description_scroll_tiles

```text
Initialize scrolling card-description tiles for internal card index r0. Clear the four-byte scroll state and0x5000 bytes of gSceneWorkArea, and clear seven full OBJ tile rows at card_description_scroll_obj_tiles. Configure the font context with16 tile columns and84 rows, select its language/font flags, and render the localized description from get_localized_card_description. Pack up to13 text rows starting at OBJ row1. Store ceil(rendered_height/8)+1 in scroll-state bits6:0, preserving bit7.
```

### 080caf68 render_card_name_bg_tiles

```text
Render the card name to card_detail_name_bg_tiles. r0=player,r1=card-stats index. get_localized_card_name chooses the name from the selected language. Configure gFontJpCtx and clear0x800 bytes at the fixed BG destination. Short names use two text_render_wrapper passes; long names use wide or narrow glyph loops with dot truncation. The foreground color compares player with gDuelCardCtxBase+4 xor1. Commit the line buffer to BG VRAM; r1 is not a destination pointer.
```

### 080e02c8 resolve_password_card_and_dp_cost

```text
Search up to300 candidate card IDs per call, comparing decode_card_passcode_bcd(ID) with packed UI+20 and storing a match at UI+24. After the scan passes the catalog end, resolve u32 UI+28 from the DP-cost table (zero for either sentinel ID), set UI+26 bit1 when the cost exceeds gMoneyDp, and choose substep11 for a sentinel or15 for a card. Return1 on resolution, otherwise advance the candidate at UI+2C and return0. Caller inputs are ignored.
```

### 080ee650 return_one_gl_stub

```text
Complete this GL scene step immediately by returning 1. gl_scene_step_callbacks uses the Thumb entry for state index 1.
```

### 080ee654 alloc_affine_oam_entry_with_defaults

```text
Allocate an object entry with argument 16 and initialize its attributes. Set the initial Y position to 0x30, X position to 0x68 and character number to 0x320. Increment gOamAffineSlotCounter and pass its previous value with scales 0x1800 and 0x1200 to setup_oam_affine_matrix_from_scale.
```

### 080ee6c0 tick_gl_fade_transition

```text
Tick the GL fade-out state. Start a fade-out when gPrng+0x148 bit 1 is set and mark gGlSceneWork+0x88 bit 0. Return 1 when the blend transition finishes after fade-out was marked. Otherwise step the blend transition and return 0.
```

### 080ee714 tick_gl_scene_state_machine

```text
Dispatch the current GL state using bits 6 through 13 of gPrng+0x204 and gl_scene_step_callbacks. Return 1 for a null table entry. Pass each nonzero Thumb address to invoke_r0. A nonzero callback result advances the state modulo 256. Otherwise keep it. Return 0 after a live state.
```

### 080ee76c internal_card_id_to_card_id

```text
Convert the low 16 bits of r0 from internal card ID 4007 through 7078 to a card catalog index through cards_ids_array. Return zero for an out-of-range ID or an unmapped 0xFFFF table entry.
```

### 080ee7ac select_charset_then_load_name

```text
Return the localized card name for catalog index r0 and language r1. The normal path resolves one of six relative offsets against card_names_table. When the requested language is zero and the ROM region is other than J, internal IDs 0x1497 through 0x149A use the substitute strings selected by the language in gSettings.
```

### 080ee988 resolve_card_gfx_pointer_by_type

```text
Return the encoded card name for catalog index r0. Resolve card_encoded_name_offsets[r0] relative to card_encoded_name_pool. Outside ROM region J, internal IDs 0x1497 through 0x149A use substitute rows 1647 through 1650 selected by gSettings.
```

### 080eeb54 card_data_query

```text
Return the localized card description for catalog index r0 and language r1. Resolve one of six relative offsets from card_desc_pointer_table against card_descs_table. Outside ROM region J, a language-zero request for Destiny Board uses substitute game string row 1642 in the language currently set in gSettings.
```

### 080eebfc card_name_lookup_by_internal_id

```text
Convert the internal card ID in r0 to its catalog index, read language bits 0 through 2 from gSettings, then return get_localized_card_name for the catalog index and language.
```

### 080eec28 query_card_data_by_internal_id

```text
Convert the internal card ID in r0 to its catalog index. Read language bits 0 through 2 from gSettings and return get_localized_card_description for the result and selected language.
```

### 080eec54 resolve_game_str_ptr

```text
Resolve a numeric game string ID through game_str_id_to_row and the six-column game_str_pointer_table, using gSettings language bits 0 through 2. Add the relative offset to game_str_ja. An argument with any bits 17 through 31 set is already a pointer and is returned unchanged.
```

### 080eeca8 get_game_text_ptr_by_lang_offset

```text
Resolve the nonzero family A text selector in r0 as game string ID 0x1F4 plus the selector, using the current gSettings language. Return empty_game_text_string when the selector is zero.
```

### 080eecfc get_game_text_ptr_by_str_type_c

```text
Resolve the nonzero family C text selector in r0 as game string ID 0x226 plus the selector, using the current gSettings language. Return empty_game_text_string when the selector is zero.
```

### 080eed50 get_game_text_ptr_by_str_type_b

```text
Resolve the nonzero family B text selector in r0 as game string ID 0x212 plus the selector, using the current gSettings language. Return empty_game_text_string when the selector is zero.
```

### 080eeda4 get_game_text_ptr_by_str_type_d

```text
Resolve the nonzero family D text selector in r0 as game string ID 0x23A plus the selector, using the current gSettings language. Return empty_game_text_string when the selector is zero.
```

### 080eedf8 get_card_extended_stat_field6

```text
Read race, halfword column 6 in extended_card_stats_table, using r0 minus 4007 as the 22-byte row index. Return zero for input at or below 4006.
```

### 080eee24 get_card_extended_stat_field7

```text
Read attribute, halfword column 7 in extended_card_stats_table, using r0 minus 4007 as the 22-byte row index. Return zero for input at or below 4006.
```

### 080eee50 get_card_extended_stat_field5

```text
Read level, halfword column 5 in extended_card_stats_table, using r0 minus 4007 as the 22-byte row index. Return zero for input at or below 4006.
```

### 080eee7c get_card_extended_stat_field9

```text
Read the spell or trap subclass, halfword column 9 in extended_card_stats_table, using r0 minus 4007 as the 22-byte row index. Return zero for input at or below 4006.
```

### 080eeea8 get_card_extended_stat_field8

```text
Read card subtype, halfword column 8 in extended_card_stats_table, using r0 minus 4007 as the 22-byte row index. Return zero for input at or below 4006.
```

### 080eeed4 get_card_extended_stat_field3

```text
Read ATK, halfword column 3 in extended_card_stats_table, using r0 minus 4007 as the 22-byte row index. Return zero for input at or below 4006 or a stored value of 0xFFFF.
```

### 080eef0c lookup_rom_card_attribute_table_a

```text
Read DEF, halfword column 4 in extended_card_stats_table, using r0 minus 4007 as the 22-byte row index. Return zero for input at or below 4006 or a stored value of 0xFFFF.
```

### 080eef44 get_card_extended_stat_field3_raw

```text
Read raw ATK, halfword column 3 in extended_card_stats_table, preserving a stored value of 0xFFFF. Use r0 minus 4007 as the 22-byte row index. Return zero for input at or below 4006.
```

### 080eef70 get_card_extended_stat_field4_raw

```text
Read raw DEF, halfword column 4 in extended_card_stats_table, preserving a stored value of 0xFFFF. Use r0 minus 4007 as the 22-byte row index. Return zero for input at or below 4006.
```

### 080eef9c get_card_type_bits_by_internal_id

```text
Convert the internal card ID in r0 to its catalog index and return the current banlist limit from bits 0 and 1 of its inventory high byte. The values 0 through 3 encode forbidden, limited, semi-limited and unlimited.
```

### 080eefc0 get_banlist_limit_for_card

```text
Read the ROM banlist indexed by r0 and return the allowed count for the low 16 bits of r1. Scan the selected banlist_master_table start pointer and count, matching a canonical alias when needed. Return 3 for a card with no matching entry.
```

### 080ef02c check_deck_banlist_compliance

```text
Test the main deck, side deck and third deck list against the ROM banlist indexed by r0. Convert each deck catalog index to an internal card ID at the start of a 22-byte stat record. Compare its total deck count against get_banlist_limit_for_card. Return 0 on the first violation or 1 when all three lists pass.
```

### 080ef14c write_banlist_limits_to_ewram

```text
Copy the limits for ROM banlist r0 into bits 0 and 1 of each card inventory high byte, preserving the other bits. Write the selected six-bit banlist index to bits 4 through 9 in gSettings and return 1.
```

### 080ef1cc get_banlist_limit_for_card_by_fw

```text
Return the allowed count for the low 16 bits of r1 from RAM banlist r0. Each 0x204-byte block at gRamBanlistTable has packed two-byte entries and a count byte at offset 0x200. Match card IDs from entry bits 2 through 15, including canonical aliases when needed. Return entry bits 0 and 1, or 3 if no record matches.
```

### 080ef248 write_fw_banlist_limits_to_ewram

```text
Copy the limits for RAM banlist r0 into bits 0 and 1 of each card inventory high byte. Preserve other inventory bits. Save the six-bit banlist index in gSettings bits 4 through 9 and return 1.
```

### 080ef2cc resolve_card_type_icon_ptr

```text
Return the 16-color card frame palette for catalog index r0. Use the spell and trap palettes for race 0x16 and 0x17. For other races choose a palette by the card subtype group in card_subtype_category_table. Use the out-of-range palette if the index exceeds the catalog limit.
```

### 080ef35c xor_with_lcg_rand

```text
XOR r0 with the value returned by advance_lcg_rand_state for seed r1. The return value is the XOR result.
```

### 080ef370 get_card_passcode_hash

```text
Decode the BCD card passcode for catalog index r0. Read the indexed encrypted word from card_passcode_table and XOR it with the LCG-derived value seeded by the catalog index.
```

### 080ef38c find_card_index_by_passcode_hash

```text
Find the catalog index whose decoded BCD passcode equals r0. Scan from index 1 through the last catalog index and return zero if none matches.
```

### 080ef3bc check_card_atk_in_valid_range

```text
Test whether the card at catalog index r0 uses a custom ATK and DEF text row. Read its internal card ID from card_stats_table and compare with the IDs represented in level_signature_table. Return 1 on a recognized ID or 0 otherwise.
```

### 080ef454 lookup_level_glyph_index

```text
Find the custom ATK and DEF text row for catalog index r0. Read its internal card ID from card_stats_table and compare it with the key at offset 0 of each 20-byte level_signature_table record. Return the matching index in 0 through 13, or -1.
```

### 080ef488 resolve_card_flag_table_ptr

```text
Return the eight-byte flag record for the internal card ID in r0. Reject IDs at or below 4006 and above 4006 plus extended_card_flag_record_count. Otherwise use ID minus 4007 as the index into extended_card_flag_records.
```

### 080ef4bc test_card_flag_bit

```text
Look up the flag record for the internal card ID in r0. Test bit r1 in its first two halfwords. Return 0 for a missing record or a bit index greater than 31, and otherwise return the tested bit.
```

### 080ef4f4 start_sio_master_if_ready

```text
Start the first serial transfer when both SIO work flags at offsets 0x33F and 0x344 are set. Write 0xFEFE to the send halfword next to SIOCNT, set its START bit and write 0xC0 to Timer 3 control.
```

### 080ef534 handle_sio_recv_packet

```text
Handle a serial transfer interrupt. Capture eight serial register bytes in gSioLinkRxRegs and reject a stale 0xFEFE header after round 9. For a live round copy the two received halfwords to the active receive record. Switch saved buffers after round 9. Update the round counter, send the next halfword and gate next-transfer START and Timer 3 by the master flag.
```

### 080ef65c init_sio_connection

```text
Initialize low-level SIO link state. Gate interrupts while updating IE, clear 0x116 words at gSioLinkWork, initialize the receive record pointers and configure RCNT and SIOCNT. Install the handle_sio_recv_packet Thumb pointer at the two vector addresses supplied in r0 and r1. Snapshot SIOCNT at work offset 0x42C, and enable Serial and Timer 3 interrupts.
```

### 080ef77c reinit_sio_link_with_timer3

```text
Reset the low-level SIO link. Disable the Serial and Timer 3 IE bits, clear the two registered interrupt vectors and restore IME. Write Timer 3 reload 0xB1FC, set SIOCNT to 0x2000 and acknowledge the Serial and Timer 3 interrupt flags.
```

### 080ef7cc compute_sio_link_checksum

```text
Prepare the outgoing SIO record and checksum. Zero the checksum halfword at work offset 0x35E, copy four words through BIOS CpuSet to the outgoing buffer at offset 0x360, and sum ten halfwords from offset 0x35C. Store the 16-bit complement of that sum at offset 0x35E.
```

### 080f51ac expand_card_name_escape_to_buf

```text
Scan format string for percent-c escape sequence (0x25 0x63), read 3 decimal digit characters, call internal_card_id_to_card_id + get_localized_card_name + append_text_to_buf_end to append the card name. r0=ptr fmt_str, r1=ptr out_buf. Returns void. Caller: expand_format_text_to_buf (format engine). Constants: ESCAPE_PERCENT=0x25, ESCAPE_C=0x63, digit_count=3.
```

### 08100980 render_card_name_label

```text
Select the current card-name source from the display flags. Use get_encoded_card_name for the encoded path or get_localized_card_name with the active language. Draw the selected name and update the render position for the card-list label.
```

### 08100ab0 render_card_name_gfx_type_text

```text
Draw the localized and encoded names for card ID r0. Call get_localized_card_name with the low three bits of gSettings, copy the returned name into the local buffer with a 30-byte limit, and draw it at rows 3 and 2, column 6. Call get_encoded_card_name, copy its returned name into the local buffer with the same 30-byte limit, and draw it at rows 1 and 0, column 1. Terminate truncated copies with NUL. Call text_render_wrapper four times and return 1.

Constants:
- 0x02000000[+0x6c2c] = language setting byte, low 3 bits = charset_id [0..7]
- 0x1e = maximum copied bytes for each name (30 bytes)
- text_render_wrapper (row, col, r2, sp_buf) x4
```

### 08106c10 render_card_name_text_to_bg

```text
Prepare the card-description text for rendering to BG. Select the current language, call get_localized_card_description with the card catalog index and render the returned text using the configured text buffer.
```

### 08107198 render_card_frame_scene

```text
Draw the card frame scene for the current card. Resolve the localized name through get_localized_card_name and use its text during the frame rendering path.
```

### 0810823c render_card_name_glyph_to_vram

```text
Called by tick_card_stats_render_panel when bit 4 is set. Read the signed field index at EWRAM address 0x0202a4d0+4 and call read_card_list_field_by_index. Build an empty glyph buffer when the selected card index is nonpositive. Otherwise use the low three bits of gSettings to choose between get_encoded_card_name and get_localized_card_name. The encoded path combines the first two bytes and calls char_code_to_glyph_index. The localized path reads the first byte. Both then call lookup_sjis_font_index_by_char and store the two glyph bytes and a NUL in the local buffer. Dispatch rendering using the field value returned by read_card_list_field_by_index.
```

### 0810a944 render_card_name_text_to_vram

```text
Choose the encoded or localized name for the current catalog index. Read the render flags and language, call get_encoded_card_name or get_localized_card_name, and draw the returned string to the card display's VRAM.
```

## 消费者证据

| 事项 | PC 或数据来源 | 置信度 |
|---|---|---|
|GL 交换与分派|080ee6c2–080ee708 使用 gGlSceneWork+0x88 状态，080ee716–080ee74c 使用三项 Thumb 表及末位 NULL。080ee660、080ee66c、080ee680 分别使用 packed attrs、X mask 和 char index mask。|high|
|三套卡片名称与描述访问|080ee968–080ee97e 按 catalog index 和语言取 name offset，080eeb3c–080eeb46 索引 u32 偏移池，080eebdc–080eebee 取描述 offset。08100b20–08100b32 用返回值做 strlen/strcpy，0810826c–08108284 逐字节取字形代码。generated game-strings-*.s 里的行 1642..1650 和 ELF 数值确证 45 个已有文本标签，西班牙语用 JA+差。|high|
|内部卡号视图|080ee772/080ee778 确证 4007..7078；080ee780 减去 4007 得到从零开始的下标。080eedfa–080eef80 的九个 stride 22 accessor 基于 card_2098+2，data/card-stats.s 开头各字段布局对照列 3 ATK、4 DEF、5 level、6 race、7 attr、8 subtype、9 spsub。|high|
|卡限值及各副牌组|080ef170–080ef184 和 080ef26c–080ef280 直接写库存高字节低两位，080eefaa–080eefb4 从同位读取。080ef1ee–080ef238 使用 RAM banlist 0x204 块。080ef050/080ef098/080ef0e2 区分三个 deck 清单。|high|
|卡面调色板|080ef2f0–080ef31e 读取 race 和 subtype，0801da32–0801da3c、080c062c–080c0636、080dec14–080dec1e 均复制 32 B 到 palette RAM。七项原 ROM 各 16 色，R7 见独立字节扫证。|high|
|卡片解密与 ATK/DEF 文本|080ef378–080ef380 取密文并以 catalog index 为 XOR seed，tools/rom-export/export_card_passcodes.py 核对解密后的 packed BCD 数字格式。080ef3c0–080ef452 的接受 CID 集与 09e5f71c 的 14 项逐条一致。080ef462 读取的是内部卡号，080ef47e 允许索引 13。080df116–080df12c 使用此对函数选择 ATK/DEF 自定义字符串路径。|high|
|低级 SIO|080ef53e/080ef540 捕获 8 B 到 030007a4，080ef55c 用负偏移还原 030003a0。080ef724/080ef728 写既有 odd callback，080ef734 将 SIOCNT 回读保存至 +0x42C。080ef7dc 加载 CpuSet control，080ef7de 不访问 DISPSTAT。|high|

旧值对照包括 0x0fa6 的单个旧 gap 卡号、0x1388 的装备范围上限和 LP 值、0x0226 的 G2D 断言行及 0x023a 的选项布局字段，角色与本段各用途独立。新 SIO 字段使用工作区字段含义，0x404/0x33e 的其它域定义不重复复用。新九个 ES 偏移以生成 ELF 中游戏字符串准确边界验证，不将它们视为 ROM 地址。

## 验收与求助

确认 251 个原生 u32 字槽、32 处对齐、10 个既有函数 ID、各准确 BL/Thumb DATA 和 GL 逐项字节。全部新 plate/EOL 使用 ASCII。独立评审后原生落地、按既有管线重新导出并构建，验证原 ROM 逐字节。无未决语义。

