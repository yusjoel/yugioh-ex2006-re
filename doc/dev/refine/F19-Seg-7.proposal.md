# Refine Proposal: F19-Seg-7 [080e51d8..080e61c0)

状态: 完整语义提案，等待独立审核。无模型、Native或Source执行许可。

## 段测绘
30个既有Function、162WORD、26处结构padding52B、raw0。

## R1/R3 槽目录
72EQ/57ADD/33PRESERVE；162源USER与20目标USER(16DEFAULT/4EMPTY)分栏，既有14目标USER身份全保。

| slot | kind | value | constant/target | slot | EOL |
|---|---|---|---|---|---|
| 080e5254 | REF_PRESERVE | 098169b8 | 098169b8 | card_stats_table_source_5254 | Existing canonicalization table,22B per ICID. |
| 080e5258 | REF_ADD | 02000000 | 02000000 | ewram_base_source_5258 | Separate EWRAM base operand; do not fold offset into a new absolute expression. |
| 080e525c | EQ | 00001154 | DECK_RULE_LIST_A_ICIDS_OFFSET | deck_rule_list_a_icids_offset_source_525c | EWRAM-relative u16 list-A ICID array offset. |
| 080e5260 | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_source_5260 | EWRAM-relative list-A byte count offset. |
| 080e5264 | EQ | 00001152 | DECK_RULE_LIST_B_COUNT_OFFSET | deck_rule_list_b_count_offset_source_5264 | EWRAM-relative list-B byte count offset; do not reuse same-value MAGICIAN_OF_FAITH_CID. |
| 080e5268 | EQ | 00001212 | DECK_RULE_LIST_B_ICIDS_OFFSET | deck_rule_list_b_icids_offset_source_5268 | EWRAM-relative u16 list-B ICID array offset. |
| 080e52f4 | REF_ADD | 02000000 | 02000000 | ewram_base_source_52f4 | Separate EWRAM base operand; do not fold offset into a new absolute expression. |
| 080e52f8 | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_source_52f8 | EWRAM-relative list-A byte count offset. |
| 080e52fc | REF_PRESERVE | 098169b8 | 098169b8 | card_stats_table_source_52fc | Existing canonicalization table,22B per ICID. |
| 080e5300 | EQ | 00001154 | DECK_RULE_LIST_A_ICIDS_OFFSET | deck_rule_list_a_icids_offset_source_5300 | EWRAM-relative u16 list-A ICID array offset. |
| 080e5304 | EQ | ffffeeac | DECK_RULE_LIST_A_BASE_NEG_ADJUST | deck_rule_list_a_base_neg_adjust_source_5304 | Signed adjustment -0x1154 from list-A base back to EWRAM base. |
| 080e5308 | EQ | 00001152 | DECK_RULE_LIST_B_COUNT_OFFSET | deck_rule_list_b_count_offset_source_5308 | EWRAM-relative list-B byte count offset; do not reuse same-value MAGICIAN_OF_FAITH_CID. |
| 080e530c | EQ | 00001212 | DECK_RULE_LIST_B_ICIDS_OFFSET | deck_rule_list_b_icids_offset_source_530c | EWRAM-relative u16 list-B ICID array offset. |
| 080e5398 | REF_ADD | 02000000 | 02000000 | ewram_base_source_5398 | Separate EWRAM base operand; do not fold offset into a new absolute expression. |
| 080e539c | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_source_539c | EWRAM-relative list-A byte count offset. |
| 080e53a0 | REF_PRESERVE | 098169b8 | 098169b8 | card_stats_table_source_53a0 | Existing canonicalization table,22B per ICID. |
| 080e53a4 | EQ | 00001154 | DECK_RULE_LIST_A_ICIDS_OFFSET | deck_rule_list_a_icids_offset_source_53a4 | EWRAM-relative u16 list-A ICID array offset. |
| 080e53a8 | EQ | ffffeeac | DECK_RULE_LIST_A_BASE_NEG_ADJUST | deck_rule_list_a_base_neg_adjust_source_53a8 | Signed adjustment -0x1154 from list-A base back to EWRAM base. |
| 080e53ac | EQ | 00001152 | DECK_RULE_LIST_B_COUNT_OFFSET | deck_rule_list_b_count_offset_source_53ac | EWRAM-relative list-B byte count offset; do not reuse same-value MAGICIAN_OF_FAITH_CID. |
| 080e53b0 | EQ | 00001212 | DECK_RULE_LIST_B_ICIDS_OFFSET | deck_rule_list_b_icids_offset_source_53b0 | EWRAM-relative u16 list-B ICID array offset. |
| 080e5424 | REF_ADD | 02000000 | 02000000 | ewram_base_source_5424 | Separate EWRAM base operand; do not fold offset into a new absolute expression. |
| 080e5428 | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_source_5428 | EWRAM-relative list-A byte count offset. |
| 080e542c | EQ | 00001154 | DECK_RULE_LIST_A_ICIDS_OFFSET | deck_rule_list_a_icids_offset_source_542c | EWRAM-relative u16 list-A ICID array offset. |
| 080e5430 | EQ | 00001152 | DECK_RULE_LIST_B_COUNT_OFFSET | deck_rule_list_b_count_offset_source_5430 | EWRAM-relative list-B byte count offset; do not reuse same-value MAGICIAN_OF_FAITH_CID. |
| 080e5434 | EQ | 00001212 | DECK_RULE_LIST_B_ICIDS_OFFSET | deck_rule_list_b_icids_offset_source_5434 | EWRAM-relative u16 list-B ICID array offset. |
| 080e5510 | REF_PRESERVE | 098169b8 | 098169b8 | card_stats_table_source_5510 | Existing canonicalization table,22B per ICID. |
| 080e5514 | REF_ADD | 02000000 | 02000000 | ewram_base_source_5514 | Separate EWRAM base operand; do not fold offset into a new absolute expression. |
| 080e5518 | EQ | 00001154 | DECK_RULE_LIST_A_ICIDS_OFFSET | deck_rule_list_a_icids_offset_source_5518 | EWRAM-relative u16 list-A ICID array offset. |
| 080e551c | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_source_551c | EWRAM-relative list-A byte count offset. |
| 080e5520 | EQ | 00001152 | DECK_RULE_LIST_B_COUNT_OFFSET | deck_rule_list_b_count_offset_source_5520 | EWRAM-relative list-B byte count offset; do not reuse same-value MAGICIAN_OF_FAITH_CID. |
| 080e5524 | EQ | 00001212 | DECK_RULE_LIST_B_ICIDS_OFFSET | deck_rule_list_b_icids_offset_source_5524 | EWRAM-relative u16 list-B ICID array offset. |
| 080e5564 | REF_ADD | 02000000 | 02000000 | ewram_base_source_5564 | Separate EWRAM base operand; do not fold offset into a new absolute expression. |
| 080e5568 | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_source_5568 | EWRAM-relative list-A byte count offset. |
| 080e556c | REF_PRESERVE | 098169b8 | 098169b8 | card_stats_table_source_556c | Existing canonicalization table,22B per ICID. |
| 080e5570 | EQ | 00001154 | DECK_RULE_LIST_A_ICIDS_OFFSET | deck_rule_list_a_icids_offset_source_5570 | EWRAM-relative u16 list-A ICID array offset. |
| 080e55c0 | REF_ADD | 02000000 | 02000000 | ewram_base_source_55c0 | Separate EWRAM base operand; do not fold offset into a new absolute expression. |
| 080e55c4 | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_source_55c4 | EWRAM-relative list-A byte count offset. |
| 080e55c8 | REF_PRESERVE | 098169b8 | 098169b8 | card_stats_table_source_55c8 | Existing canonicalization table,22B per ICID. |
| 080e55cc | EQ | 00001154 | DECK_RULE_LIST_A_ICIDS_OFFSET | deck_rule_list_a_icids_offset_source_55cc | EWRAM-relative u16 list-A ICID array offset. |
| 080e55d0 | EQ | 00001152 | DECK_RULE_LIST_B_COUNT_OFFSET | deck_rule_list_b_count_offset_source_55d0 | EWRAM-relative list-B byte count offset; do not reuse same-value MAGICIAN_OF_FAITH_CID. |
| 080e5648 | REF_PRESERVE | 02029590 | 02029590 | gmenustate_source_5648 | Current menu state base. |
| 080e564c | EQ | fffffc03 | MENU_ROW_PALETTE_PHASE_CLEAR_MASK | menu_row_palette_phase_clear_mask_source_564c | Clear bits9:2 of u16(gMenuState+0xe) before inserting the incremented8bit palette phase; same value GL_CLEAR_BITS_9_2 has a separate field/consumer domain. |
| 080e5650 | REF_ADD | 050003fe | 050003fe | obj_palette_color_255_source_5650 | Last OBJ RGB555 palette halfword selected by the palette-cycle callback. |
| 080e5654 | REF_ADD | 09e5ec24 | 09e5ec24 | menu_row_palette_cycle_colors_source_5654 | 16RGB555 halfwords selected by low4bits of packed phase; no R7/type action yet. |
| 080e5678 | REF_PRESERVE | 04000050 | 04000050 | bldcnt_source_5678 | Hardware BLDCNT address; same base+2 writes BLDALPHA. |
| 080e567c | EQ | 00003b44 | MENU_ROW_BLEND_CONTROL | menu_row_blend_control_source_567c | Exact BLDCNT write0x3b44 for menu-row blending. |
| 080e5680 | EQ | 0000041b | MENU_ROW_BLEND_ALPHA | menu_row_blend_alpha_source_5680 | Exact BLDALPHA write0x041b; raw coefficient fields27 and4, no incorrect /32 description. |
| 080e5684 | REF_PRESERVE | 03000040 | 03000040 | gprng_source_5684 | Existing engine state base. |
| 080e5688 | REF_ADD | 080e5619 | 080e5619 | tick_menu_row_palette_cycle_1_source_5688 | Existing odd symbol and DATA reference stay same-ID; no numeric-equate surrogate. |
| 080e569c | REF_PRESERVE | 03000040 | 03000040 | gprng_source_569c | Existing engine state base. |
| 080e5728 | REF_ADD | 05000200 | 05000200 | obj_palette_base_source_5728 | Physical palette upload destination05000200. |
| 080e572c | REF_PRESERVE | 02029590 | 02029590 | gmenustate_source_572c | Current menu state base. |
| 080e5730 | REF_ADD | 09cf8894 | 09cf8894 | menu_page_palette_groups_source_5730 | Six128B64-color palettes for indexed menu-page diagnostic. |
| 080e5734 | REF_ADD | 09cf8b94 | 09cf8b94 | menu_page_indexed_tile_groups_source_5734 | Six8064B8bpp18x7tile groups; no runtime OAM composite claim. |
| 080e5738 | REF_ADD | 06010800 | 06010800 | vram_menu_page_tile_part_a_10800_source_5738 | Physical first1024B per row destination; runtime OAM format is not inferred. |
| 080e573c | REF_ADD | 06012400 | 06012400 | vram_menu_page_tile_part_b_12400_source_573c | Physical last128B per row destination. |
| 080e5818 | REF_ADD | 06004480 | 06004480 | bg_menu_row_tile_base_4480_source_5818 | First1536B BG row-template destination base. |
| 080e581c | REF_ADD | 09cf205c | 09cf205c | menu_row_tile_template_a_source_581c | 1536B4bpp24x2tile row template, no resource carve/type action requested. |
| 080e5820 | REF_ADD | 02006ed0 | 02006ed0 | gfontjpctx_source_5820 | Shared font context selected by gSettings language; actual name/ID from current Before. |
| 080e5824 | REF_ADD | 02000000 | 02000000 | ewram_base_source_5824 | Separate EWRAM base operand; do not fold offset into a new absolute expression. |
| 080e5828 | EQ | 00006c2c | GSETTINGS_OFFSET | gsettings_offset_source_5828 | EWRAM-relative gSettings base offset, low3bits language. |
| 080e582c | REF_PRESERVE | 09e5f854 | 09e5f854 | font_jp_base_table_source_582c | Existing shared font pointer table. |
| 080e5830 | EQ | 00008001 | TEXT_RENDER_COLOR_MODE_1 | text_render_color_mode_1_source_5830 | Same text_render_wrapper r2 control domain. |
| 080e5834 | REF_PRESERVE | 08000f40 | 08000f40 | game_str_pointer_table_source_5834 | Existing multilingual relative pointer table. |
| 080e5838 | REF_PRESERVE | 09db9c10 | 09db9c10 | game_str_ja_source_5838 | Existing multilingual relative-string base; preserve oldUSER alias and GNU expression. |
| 080e587c | EQ | 00002018 | MENU_ROW_BOTTOM_TILE_PALETTE2_BIAS | menu_row_bottom_tile_palette2_bias_source_587c | Add palette-bank2 bits0x2000 and24tile bottom-row offset to the sequential4bpp tile index. |
| 080e5980 | REF_ADD | 06007480 | 06007480 | bg_page_row_tile_base_7480_source_5980 | Second1536B BG row-template destination base. |
| 080e5984 | REF_ADD | 09cf265c | 09cf265c | menu_row_tile_template_b_source_5984 | Second1536B4bpp row template; observed/string740 unit must be preserved via finite observer. |
| 080e5988 | REF_ADD | 02006ed0 | 02006ed0 | gfontjpctx_source_5988 | Shared font context selected by gSettings language; actual name/ID from current Before. |
| 080e598c | REF_ADD | 02000000 | 02000000 | ewram_base_source_598c | Separate EWRAM base operand; do not fold offset into a new absolute expression. |
| 080e5990 | EQ | 00006c2c | GSETTINGS_OFFSET | gsettings_offset_source_5990 | EWRAM-relative gSettings base offset, low3bits language. |
| 080e5994 | REF_PRESERVE | 09e5f854 | 09e5f854 | font_jp_base_table_source_5994 | Existing shared font pointer table. |
| 080e5998 | EQ | 00008001 | TEXT_RENDER_COLOR_MODE_1 | text_render_color_mode_1_source_5998 | Same text_render_wrapper r2 control domain. |
| 080e599c | REF_PRESERVE | 08000f40 | 08000f40 | game_str_pointer_table_source_599c | Existing multilingual relative pointer table. |
| 080e59a0 | REF_PRESERVE | 09db9c10 | 09db9c10 | game_str_ja_source_59a0 | Existing multilingual relative-string base; preserve oldUSER alias and GNU expression. |
| 080e59e4 | EQ | 00002018 | MENU_ROW_BOTTOM_TILE_PALETTE2_BIAS | menu_row_bottom_tile_palette2_bias_source_59e4 | Add palette-bank2 bits0x2000 and24tile bottom-row offset to the sequential4bpp tile index. |
| 080e5ab0 | REF_ADD | 02006ed0 | 02006ed0 | gfontjpctx_source_5ab0 | Shared font context selected by gSettings language; actual name/ID from current Before. |
| 080e5ab4 | REF_ADD | 02000000 | 02000000 | ewram_base_source_5ab4 | Separate EWRAM base operand; do not fold offset into a new absolute expression. |
| 080e5ab8 | EQ | 00006c2c | GSETTINGS_OFFSET | gsettings_offset_source_5ab8 | EWRAM-relative gSettings base offset, low3bits language. |
| 080e5abc | REF_PRESERVE | 09e5f854 | 09e5f854 | font_jp_base_table_source_5abc | Existing shared font pointer table. |
| 080e5ac0 | EQ | 00008008 | CARD_DESC_RENDER_PARAM | card_desc_render_param_source_5ac0 | Same text_render_wrapper glyph control value0x8008; do not reuse sprite attr SPRITE_ATTR_MONSTER_8008. |
| 080e5ac4 | REF_ADD | 06004000 | 06004000 | bg_tile_vram_base_4000_source_5ac4 | Physical name tile destination base; u16tile index*32 added. |
| 080e5b74 | EQ | fffffe00 | STACK_ALLOC_NEG_512 | stack_alloc_neg_512_source_5b74 | Signed stack allocation -512 with add sp,r4, not OAM mask or equip payload mask. |
| 080e5b78 | REF_PRESERVE | 02029590 | 02029590 | gmenustate_source_5b78 | Current menu state base. |
| 080e5b7c | REF_PRESERVE | 08000f40 | 08000f40 | game_str_pointer_table_source_5b7c | Existing multilingual relative pointer table. |
| 080e5b80 | REF_ADD | 02000000 | 02000000 | ewram_base_source_5b80 | Separate EWRAM base operand; do not fold offset into a new absolute expression. |
| 080e5b84 | EQ | 00006c2c | GSETTINGS_OFFSET | gsettings_offset_source_5b84 | EWRAM-relative gSettings base offset, low3bits language. |
| 080e5b88 | REF_PRESERVE | 09db9c10 | 09db9c10 | game_str_ja_source_5b88 | Existing multilingual relative-string base; preserve oldUSER alias and GNU expression. |
| 080e5b8c | EQ | 00004774 | MENU_UNKNOWN_TEXT_JA_OFFSET | menu_unknown_text_ja_offset_source_5b8c | Relative to game_str_ja09DB9C10: full-width Japanese unknown-text string. |
| 080e5b90 | EQ | 0003f244 | MENU_UNKNOWN_TEXT_ES_OFFSET | menu_unknown_text_es_offset_source_5b90 | Relative to game_str_ja: Spanish unknown-text string. |
| 080e5b9c | EQ | 00033564 | MENU_UNKNOWN_TEXT_IT_OFFSET | menu_unknown_text_it_offset_source_5b9c | Relative to game_str_ja: Italian unknown-text string. |
| 080e5ba4 | EQ | 0002711e | MENU_UNKNOWN_TEXT_FR_OFFSET | menu_unknown_text_fr_offset_source_5ba4 | Relative to game_str_ja: French unknown-text string. |
| 080e5bb0 | EQ | 0001ae8a | MENU_UNKNOWN_TEXT_DE_OFFSET | menu_unknown_text_de_offset_source_5bb0 | Relative to game_str_ja: German unknown-text string. |
| 080e5bfc | EQ | 0000f82c | MENU_UNKNOWN_TEXT_EN_OFFSET | menu_unknown_text_en_offset_source_5bfc | Relative to game_str_ja: English question-mark placeholder. |
| 080e5c00 | REF_ADD | 06001004 | 06001004 | bg_menu_entry_tilemap_base_1004_source_5c00 | Physical BG tilemap destination two rows26cells. |
| 080e5c94 | REF_ADD | 02006ed0 | 02006ed0 | gfontjpctx_source_5c94 | Shared font context selected by gSettings language; actual name/ID from current Before. |
| 080e5c98 | REF_ADD | 02000000 | 02000000 | ewram_base_source_5c98 | Separate EWRAM base operand; do not fold offset into a new absolute expression. |
| 080e5c9c | EQ | 00006c2c | GSETTINGS_OFFSET | gsettings_offset_source_5c9c | EWRAM-relative gSettings base offset, low3bits language. |
| 080e5ca0 | REF_PRESERVE | 09e5f854 | 09e5f854 | font_jp_base_table_source_5ca0 | Existing shared font pointer table. |
| 080e5ca4 | REF_ADD | 06011800 | 06011800 | obj_menu_record_tile_base_11800_source_5ca4 | Record-panel tile destination and four512byte clears stride1024. |
| 080e5ca8 | REF_PRESERVE | 02029590 | 02029590 | gmenustate_source_5ca8 | Current menu state base. |
| 080e5cf4 | REF_ADD | 02000000 | 02000000 | ewram_base_source_5cf4 | Separate EWRAM base operand; do not fold offset into a new absolute expression. |
| 080e5cf8 | EQ | 00006c3c | GPRNG_CHALLENGE_ENTRY_OFF | gprng_challenge_entry_off_source_5cf8 | Existing EWRAM-relative challenge record array offset; all source formulas retain separate base+offset. |
| 080e5cfc | EQ | 00006c2c | GSETTINGS_OFFSET | gsettings_offset_source_5cfc | EWRAM-relative gSettings base offset, low3bits language. |
| 080e5d00 | REF_ADD | 09dc0208 | 09dc0208 | menu_record_turns_format_ja_source_5d00 | Japanese localized turns-count format. |
| 080e5d04 | EQ | 0003ab92 | MENU_RECORD_TURNS_ES_RELATIVE_OFFSET | menu_record_turns_es_relative_offset_source_5d04 | Spanish turns-format string relative to the Japanese turns-format address09DC0208. |
| 080e5d0c | REF_ADD | 09def1e2 | 09def1e2 | menu_record_turns_format_it_source_5d0c | Italian localized turns-count format. |
| 080e5d14 | REF_ADD | 09de2d34 | 09de2d34 | menu_record_turns_format_fr_source_5d14 | French localized turns-count format. |
| 080e5d1c | REF_ADD | 09dd69c2 | 09dd69c2 | menu_record_turns_format_de_source_5d1c | German localized turns-count format. |
| 080e5d48 | REF_ADD | 09dcafe8 | 09dcafe8 | menu_record_turns_format_en_source_5d48 | English literal %d turn(s). |
| 080e5d4c | REF_ADD | 02000000 | 02000000 | ewram_base_source_5d4c | Separate EWRAM base operand; do not fold offset into a new absolute expression. |
| 080e5d50 | EQ | 00006c2c | GSETTINGS_OFFSET | gsettings_offset_source_5d50 | EWRAM-relative gSettings base offset, low3bits language. |
| 080e5dac | REF_PRESERVE | 08000f40 | 08000f40 | game_str_pointer_table_source_5dac | Existing multilingual relative pointer table. |
| 080e5db0 | EQ | 00006c2c | GSETTINGS_OFFSET | gsettings_offset_source_5db0 | EWRAM-relative gSettings base offset, low3bits language. |
| 080e5db4 | REF_PRESERVE | 09db9c10 | 09db9c10 | game_str_ja_source_5db4 | Existing multilingual relative-string base; preserve oldUSER alias and GNU expression. |
| 080e5db8 | EQ | 00006c3c | GPRNG_CHALLENGE_ENTRY_OFF | gprng_challenge_entry_off_source_5db8 | Existing EWRAM-relative challenge record array offset; all source formulas retain separate base+offset. |
| 080e5e88 | REF_ADD | 02000000 | 02000000 | ewram_base_source_5e88 | Separate EWRAM base operand; do not fold offset into a new absolute expression. |
| 080e5e8c | EQ | 00006c3c | GPRNG_CHALLENGE_ENTRY_OFF | gprng_challenge_entry_off_source_5e8c | Existing EWRAM-relative challenge record array offset; all source formulas retain separate base+offset. |
| 080e5e90 | EQ | 000d2ec4 | MENU_TIME_RECORD_FALLBACK_FRAMES | menu_time_record_fallback_frames_source_5e90 | Equality sentinel863940 after stored word>>2, selecting the fallback record-format branch; do not claim a clamp or initialization action. |
| 080e5f24 | REF_PRESERVE | 02029590 | 02029590 | gmenustate_source_5f24 | Current menu state base. |
| 080e5f28 | EQ | 00000c1c | GAME_STR_TEXT_BASE | game_str_text_base_source_5f28 | 3100 plus menu-record subtype is passed to game_str_id_to_row. |
| 080e5f2c | REF_PRESERVE | 08000f40 | 08000f40 | game_str_pointer_table_source_5f2c | Existing multilingual relative pointer table. |
| 080e5f30 | REF_ADD | 02000000 | 02000000 | ewram_base_source_5f30 | Separate EWRAM base operand; do not fold offset into a new absolute expression. |
| 080e5f34 | EQ | 00006c2c | GSETTINGS_OFFSET | gsettings_offset_source_5f34 | EWRAM-relative gSettings base offset, low3bits language. |
| 080e5f38 | REF_PRESERVE | 09db9c10 | 09db9c10 | game_str_ja_source_5f38 | Existing multilingual relative-string base; preserve oldUSER alias and GNU expression. |
| 080e5f3c | EQ | 00006c3c | GPRNG_CHALLENGE_ENTRY_OFF | gprng_challenge_entry_off_source_5f3c | Existing EWRAM-relative challenge record array offset; all source formulas retain separate base+offset. |
| 080e5f40 | REF_ADD | 09dc01e6 | 09dc01e6 | menu_record_caption_ja_source_5f40 | Japanese localized record caption; ES uses explicit relative offset. |
| 080e5f44 | EQ | 0003ab8e | MENU_RECORD_CAPTION_ES_RELATIVE_OFFSET | menu_record_caption_es_relative_offset_source_5f44 | Spanish Best Record caption relative to Japanese caption address09DC01E6. |
| 080e5f4c | REF_ADD | 09def1b6 | 09def1b6 | menu_record_caption_it_source_5f4c | Italian localized record caption. |
| 080e5f54 | REF_ADD | 09de2d12 | 09de2d12 | menu_record_caption_fr_source_5f54 | French localized record caption. |
| 080e5f5c | REF_ADD | 09dd699c | 09dd699c | menu_record_caption_de_source_5f5c | German localized record caption. |
| 080e5f94 | REF_ADD | 09dcafc6 | 09dcafc6 | menu_record_caption_en_source_5f94 | English literal Best Record. |
| 080e5f98 | EQ | 00008001 | TEXT_RENDER_COLOR_MODE_1 | text_render_color_mode_1_source_5f98 | Same text_render_wrapper r2 control domain. |
| 080e5f9c | REF_ADD | 02000000 | 02000000 | ewram_base_source_5f9c | Separate EWRAM base operand; do not fold offset into a new absolute expression. |
| 080e5fa0 | EQ | 00006c2c | GSETTINGS_OFFSET | gsettings_offset_source_5fa0 | EWRAM-relative gSettings base offset, low3bits language. |
| 080e5fa4 | REF_ADD | 09dc01e6 | 09dc01e6 | menu_record_caption_ja_source_5fa4 | Japanese localized record caption; ES uses explicit relative offset. |
| 080e5fa8 | EQ | 0003ab8e | MENU_RECORD_CAPTION_ES_RELATIVE_OFFSET | menu_record_caption_es_relative_offset_source_5fa8 | Spanish Best Record caption relative to Japanese caption address09DC01E6. |
| 080e5fb0 | REF_ADD | 09def1b6 | 09def1b6 | menu_record_caption_it_source_5fb0 | Italian localized record caption. |
| 080e5fb8 | REF_ADD | 09de2d12 | 09de2d12 | menu_record_caption_fr_source_5fb8 | French localized record caption. |
| 080e5fc0 | REF_ADD | 09dd699c | 09dd699c | menu_record_caption_de_source_5fc0 | German localized record caption. |
| 080e6000 | REF_ADD | 09dcafc6 | 09dcafc6 | menu_record_caption_en_source_6000 | English literal Best Record. |
| 080e6004 | EQ | 00008008 | CARD_DESC_RENDER_PARAM | card_desc_render_param_source_6004 | Same text_render_wrapper glyph control value0x8008; do not reuse sprite attr SPRITE_ATTR_MONSTER_8008. |
| 080e6008 | REF_ADD | 06011800 | 06011800 | obj_menu_record_tile_base_11800_source_6008 | Record-panel tile destination and four512byte clears stride1024. |
| 080e6088 | REF_ADD | 02006ed0 | 02006ed0 | gfontjpctx_source_6088 | Shared font context selected by gSettings language; actual name/ID from current Before. |
| 080e608c | REF_ADD | 02000000 | 02000000 | ewram_base_source_608c | Separate EWRAM base operand; do not fold offset into a new absolute expression. |
| 080e6090 | EQ | 00006c2c | GSETTINGS_OFFSET | gsettings_offset_source_6090 | EWRAM-relative gSettings base offset, low3bits language. |
| 080e6094 | REF_PRESERVE | 09e5f854 | 09e5f854 | font_jp_base_table_source_6094 | Existing shared font pointer table. |
| 080e6098 | REF_ADD | 06012800 | 06012800 | obj_menu_description_tile_base_12800_source_6098 | Entry-description tile destination; ten896B clears stride1024. |
| 080e6154 | EQ | fffffe00 | STACK_ALLOC_NEG_512 | stack_alloc_neg_512_source_6154 | Signed stack allocation -512 with add sp,r4, not OAM mask or equip payload mask. |
| 080e6158 | REF_ADD | 02006ed0 | 02006ed0 | gfontjpctx_source_6158 | Shared font context selected by gSettings language; actual name/ID from current Before. |
| 080e615c | REF_ADD | 02000000 | 02000000 | ewram_base_source_615c | Separate EWRAM base operand; do not fold offset into a new absolute expression. |
| 080e6160 | EQ | 00006c2c | GSETTINGS_OFFSET | gsettings_offset_source_6160 | EWRAM-relative gSettings base offset, low3bits language. |
| 080e6164 | REF_PRESERVE | 09e5f854 | 09e5f854 | font_jp_base_table_source_6164 | Existing shared font pointer table. |
| 080e6168 | REF_PRESERVE | 02029590 | 02029590 | gmenustate_source_6168 | Current menu state base. |
| 080e616c | REF_PRESERVE | 08000f40 | 08000f40 | game_str_pointer_table_source_616c | Existing multilingual relative pointer table. |
| 080e6170 | REF_PRESERVE | 09db9c10 | 09db9c10 | game_str_ja_source_6170 | Existing multilingual relative-string base; preserve oldUSER alias and GNU expression. |
| 080e6174 | EQ | 00004774 | MENU_UNKNOWN_TEXT_JA_OFFSET | menu_unknown_text_ja_offset_source_6174 | Relative to game_str_ja09DB9C10: full-width Japanese unknown-text string. |
| 080e6178 | EQ | 0003f244 | MENU_UNKNOWN_TEXT_ES_OFFSET | menu_unknown_text_es_offset_source_6178 | Relative to game_str_ja: Spanish unknown-text string. |
| 080e6184 | EQ | 00033564 | MENU_UNKNOWN_TEXT_IT_OFFSET | menu_unknown_text_it_offset_source_6184 | Relative to game_str_ja: Italian unknown-text string. |
| 080e618c | EQ | 0002711e | MENU_UNKNOWN_TEXT_FR_OFFSET | menu_unknown_text_fr_offset_source_618c | Relative to game_str_ja: French unknown-text string. |
| 080e6198 | EQ | 0001ae8a | MENU_UNKNOWN_TEXT_DE_OFFSET | menu_unknown_text_de_offset_source_6198 | Relative to game_str_ja: German unknown-text string. |
| 080e61bc | EQ | 0000f82c | MENU_UNKNOWN_TEXT_EN_OFFSET | menu_unknown_text_en_offset_source_61bc | Relative to game_str_ja: English question-mark placeholder. |

## R2/R5 函数与注释
25改名、5现名保持、30owned+8外PLATE。参数/返回/签名source/body/context保持，仅批准名称token投影。

### 080e51d8 require_list_a_fire_monsters_loop

```text
Shared-frame list-A loop from index r5. Canonicalize each ICID via card_stats_table; when extended level is positive, require FIRE attribute4. Advance to the next list-A index, then fall through to the list-B FIRE check. Preserve the existing shared frame.
```

### 080e5214 require_list_b_fire_attribute

```text
Scan list-B ICIDs from index0, canonicalize each through card_stats_table, and require attribute4(FIRE) without the list-A level exemption. On mismatch use the shared rule-failure path; after the scan branch to the shared success return.
```

### 080e526c require_deck_lists_earth_attribute

```text
Require EARTH attribute5 for positive-level canonical cards in listA and for every canonical card in listB. List-A nonmonsters are exempt. Empty scans continue to the shared success return; mismatch uses the shared rule-failure path.
```

### 080e5310 require_deck_lists_water_attribute

```text
Require WATER attribute3 for positive-level canonical cards in listA and for every canonical card in listB. List-A nonmonsters are exempt. Empty scans continue to the shared success return; mismatch uses the shared rule-failure path.
```

### 080e53b4 require_deck_lists_type3_flags

```text
Scan listA and listB. For each ICID read EWRAM[2*ICID+7]&3 and require3; reject values0..2. Preserve the two list counts, u16 ICID arrays and the shared caller frame; after both scans branch to the shared success return.
```

### 080e5438 check_list_a_card_pair_conflicts_loop

```text
Shared-frame list-A pair loop starting at outer index r5. Canonicalize each pair i<j through card_stats_table and call check_card_pair_allowed. Its nonzero result takes the rule-failure path. After list-A pairs, continue into the list-B checker.
```

### 080e549e check_list_b_repeated_self_pairs

```text
For each list-B outer index before count-1, keep the inner ICID pointer fixed at that outer entry while incrementing the inner counter. Pass the same canonical card ID on both predicate inputs repeatedly; a nonzero result takes the rule-failure path. This is not an unordered-pair walk.
```

### 080e5528 require_list_a_positive_level_cards

```text
Scan list-A ICIDs and canonicalize each through card_stats_table. Require a positive extended-card level through check_card_field5_is_nonzero; any zero result takes the shared rule-failure path. Empty or completed listA branches directly to shared success.
```

### 080e5574 require_nonmonster_list_a_and_empty_list_b

```text
Require zero extended-card level for each canonical list-A card. After listA, load the list-B count address and continue into the shared empty-list-B tail. A positive list-A level or nonempty listB takes the rule-failure path.
```

### 080e55b6 require_empty_list_b_tail

```text
Shared-frame tail: read the byte count at r0, branch to shared success when it is zero, and otherwise call the shared rule-failure path. The preceding list-A checker prepares r0 as the list-B count address.
```

### 080e55d4 check_deck_banlist_compliance_mode9

```text
Pass fixed mode9 to check_deck_banlist_compliance, then branch to the shared epilogue without replacing its returned r0. Preserve the existing shared frame and signature.
```

### 080e55dc check_deck_banlist_compliance_mode8

```text
Pass fixed mode8 to check_deck_banlist_compliance, then branch to the shared epilogue without replacing its returned r0. Preserve the existing shared frame and signature.
```

### 080e55e4 check_deck_banlist_compliance_mode7

```text
Pass fixed mode7 to check_deck_banlist_compliance, then branch to the shared epilogue without replacing its returned r0. Preserve the existing shared frame and signature.
```

### 080e55ec check_deck_banlist_compliance_mode6

```text
Pass fixed mode6 to check_deck_banlist_compliance, then branch to the shared epilogue without replacing its returned r0. Preserve the existing shared frame and signature.
```

### 080e55f4 check_deck_banlist_compliance_mode5

```text
Pass fixed mode5 to check_deck_banlist_compliance, then branch to the shared epilogue without replacing its returned r0. Preserve the existing shared frame and signature.
```

### 080e55fc fail_deck_rule_with_required_card_message

```text
Pass r4 and r5 to format_required_card_message_to_buf, then take the shared deck-rule failure path. This formats the requirement message; it does not directly render a card-name sprite. Preserve the existing shared caller frame.
```

### 080e5608 return_deck_rule_success

```text
Set r0=1 and fall through to the existing shared deck-rule epilogue. Do not introduce a new prologue, parameters, body range or return type.
```

### 080e560a finish_deck_rule_shared_frame

```text
Restore the existing shared frame: discard8 stack bytes, restore saved r8/r9 and r4-r7, pop the return address and branch through r1. Preserve incoming r0. The following existing-code callback at080e5618 is a separate observation candidate.
```

### 080e5658 install_menu_palette_cycle_callback

```text
Write0x3b44 to BLDCNT and0x041b to BLDALPHA, then store Thumb callback080e5619 at gPrng+0x1f4. The callback advances an8bit phase in gMenuState+0xe and updates palette color050003fe. No scroll-position word is initialized here.
```

### 080e568c clear_menu_palette_cycle_callback

```text
Clear the32bit callback slot at gPrng+0x1f4. This is the same slot populated by install_menu_palette_cycle_callback and by other menu callback installers; no scroll coordinate is cleared.
```

### 080e56a0 upload_menu_page_tiles_and_palette

```text
Extract gMenuState byte+0xb bits6:4 as a page index. Copy128 palette bytes from09cf8894+index*128 to05000200. For7rows copy1024+128 bytes from09cf8b94+index*8064 with source stride1152 to06010800/06012400 with destination stride1024. The routine has no independent index clamp.
```

### 080e5740 render_game_string_menu_row_to_bg

```text
Copy the1536byte row template09cf205c to06004480+row*1536. Resolve the input game-string key for gSettings language, select the shared font context, render two passes at(3,1), and commit the line buffer to that BG tile destination.
```

### 080e583c write_menu_row_window_tilemap

```text
Write two30column BG tilemap rows. The active signed24column window uses palette2 and sequential tiles starting at0x24+row*48; its bottom row adds24. Clear both cells outside the window. Screenblock is supplied by the second input; preserve Native ABI.
```

### 080e58a8 render_game_string_page_row_to_bg

```text
Copy the1536byte row template09cf265c to06007480+row*1536. Resolve the input game-string key for gSettings language, select the shared font context, render two passes at(14,1), and commit the line buffer to that BG tile destination. Preserve the existing ROM data type.
```

### 080e59a4 write_page_row_window_tilemap

```text
Write two30column BG tilemap rows with a signed24column window. Sequential palette2 tiles start at0x1a4+row*48 and the bottom row adds24. The vertical tilemap row also includes the third input. Clear both cells outside the window; preserve Native ABI.
```

### 080e5a10 render_card_name_to_bg_tiles

```text
Render the input string in two passes at(8,3). If byte length exceeds33, switch to the narrower font variant without promising a fit. Clear1664bytes at06004000+u16(tile_index)*32 and commit the line buffer there. The physical destination is BG tile VRAM.
```

### 080e5ac8 render_menu_entry_name_and_bg_tilemap

```text
Read the selected12byte menu record key and resolve its localized game string. Expand escapes; when the optional predicate returns zero, substitute localized unknown text. Render the name at tilebase0x1fe+(index%5)*52, then write two26cell BG tilemap rows at06001004 using signed(index+1)%16.
```

### 080e5c04 render_menu_entry_record_panel_to_obj

```text
Clear four512byte OBJ rows at06011800 with stride1024; stop if an installed entry predicate returns zero. Build record text by the full u16 subtype at record+8, including counter/zero and frame-time paths; render localized Best Record and the value, then write the line buffer to06011800.
```

### 080e600c render_text_to_obj_vram_12800

```text
Select the shared font context from gSettings language, initialize a28x10 line buffer and draw the input string at(0,0). Clear ten896byte destination rows at06012800 with stride1024, then write the line buffer there. The physical destination is OBJ VRAM despite the legacy to_bg name.
```

### 080e609c render_menu_entry_description_to_obj

```text
Resolve game-string key(record+0)+1000 for the selected12byte menu record and current language, then expand escapes. An optional predicate can substitute localized unknown text. Pass the resulting string to the renderer that writes06012800; this is menu-entry help text, not a card-type getter.
```

### 080e4b30 require_empty_deck_list_b

```text
Form the address EWRAM+0x1152 and transfer to require_empty_list_b_tail. That helper selects shared evaluator success for a zero count byte and shared failure for a nonzero byte. Reached after Toon/Spirit/LV list-A checks as well as by the existing entry flow; no local return is made.
```

### 080e4b50 require_deck_list_a_spirit_monsters

```text
Scan list A from index0. Positive-level cards must have subtype7(Spirit), not Fusion/Ritual; level0 cards bypass the subtype test. On completion, require the list-B count byte to be zero via require_empty_list_b_tail. Uses the evaluator's shared frame and failure/success exits.
```

### 080e6404 init_pack_card_list_vram_and_sprites

```text
Initialize the menu-entry list display: clear32768bytes at06010000, load tile/map resources and palettes, install callback080e6295 at gPrng+1f4, and select the shared font. Draw the title, call render_menu_entry_name_and_bg_tilemap for five entries, update engine state and optional validation-dependent graphics, then call render_menu_entry_record_panel_to_obj. Preserve the existing name and ABI.
```

### 080e7188 tick_pack_scroll_cursor_input

```text
Refresh the list cursor. When transition bits3:6 at menu+29 are clear, bound previous/next input by the selected7bit index and count, set signed step at+2c, and preload an adjacent entry name via render_menu_entry_name_and_bg_tilemap when the packed intra-window position requires it. Mark an active transition and call tick_pack_scroll_position_fields; preserve its returned value.
```

### 080e7a9c tick_pack_scroll_page_transition

```text
Update the page transition from gMenuState byte+B. Idle previous/next requests are bounded by page index and count. Move byte+A by signed(+C)*8 while the low-nibble timer decrements. On completion update bits6:4 modulo8, clear+C, call upload_menu_page_tiles_and_palette and set bit1 at+E. Idle input bit0 can return1; active transitions return0. Preserve name and ABI.
```

### 080e7cd4 render_pack_scroll_list_tilemap

```text
Install the menu palette-cycle callback. For each page row except the selected input, compute a sliding24tile window from animation byte+8 and table09e5ee14, then call write_menu_row_window_tilemap with screenblock2. Increment byte+8 until page_count+7, or decrement until an entry observes zero; return1 at the bound and0 while active. Preserve the existing name and ABI.
```

### 080e7d50 render_pack_scroll_list_tilemap_alt

```text
Install the menu palette-cycle callback. For unselected child rows in the active20byte page record, derive the sliding window from byte+9 and table09e5ee14, then call write_page_row_window_tilemap with screenblock2 and vertical bias2*(page+1). Increment until child_count+7, or decrement until zero; zero on the decrement path sets menu+E bit0. Preserve name and ABI.
```

### 080e7e0c tick_pack_scene_state_machine

```text
Dispatch21 state cases from gPrng+200 bits13:6. Use six20byte menu-page records, initialize hardware, render game-string menu rows, manage selection/page transitions and child dispatch, and reload indexed page tiles/palettes. Approved callees include render_game_string_menu_row_to_bg, upload_menu_page_tiles_and_palette and clear_menu_palette_cycle_callback. Preserve the current Function name, ABI and body.
```

## R4 既有代码leaf Function候选
080e5618..080e5648的24条已有Instruction组成48B code-only body；后16B pool保持。仅Function创建意图，无重解码/类型/override/noreturn动作。独立SDK archetype、晚ID及B1/B2全模型必须先完成，禁止合成ABI或after Function。
```text
Advance u16(gMenuState+0xe) bits9:2 modulo256 while preserving other bits. Use the low4 phase bits to select one of16 RGB555 halfwords at09e5ec24 and write it to OBJ palette color050003fe. Return through lr. This existing-code callback has no stack frame.
```

## R7 / §5.1
R7/type动作0；26处52B结构padding全原态保护，无新增§5.1。E6182物理raw命中085A5882落tb0127 6bpp像素，physical1保留，不抹为0。

## R8
6页144x56/8bpp/64色与两模板192x16/4bpp分栏；runtime OAM bit13未证的SB只约束该断言，名称采用中性资源结构。Native/string740由独立有限观察器全保护，不能伪作Tiny已有。

## Source闭包
7104 GNU表达式全部解析；13numeric+20address增量。Registry2206->2224，21replace18append含newleaf候选。全25模块234动作值只有26owned WORD命中、域外0；79producer/generated token0。无menu或rom.s修改，资产18200整体保持。Source366+canonical3后369；旧502pins/245ANA/CAMP2/OPP1、1029gaps、2joins、224cells182spans保持，不预判新formatter计数。

## 历史
positive-reference backlog1与R5-F18-PASSWORD-ENTRY-DDDD4-01 OPEN保持。

## 证据
- before: output/refine-run-20261130-f19/root-f19-seg7-full-before-manifest-v2.json SHA256 968be98982a126e2441bd9633198dce75dd8bbf0055cc077761eb5a15ef1e80b
- scope_review: output/refine-run-20261130-f19/f19-seg7-full-scope-before-review-v1.json SHA256 f5fc68c876a6712a0de6b2c7f32f96583e438970c44e25163be87607c709f735
- rebind: output/refine-run-20261130-f19/f19-seg7-current-epoch2-semantic-rebinding-partial-v1.json SHA256 4f90b72c0d45a20013c8f09084913c21c695b27eea920c9f6461f53777ae4a19
- C5: output/refine-run-20261130-f19/f19-seg7-complete-GNU-expression-C5-index-partial-v1.json SHA256 a850fd8e6525da67b764818edce90df391afff570584fcf68546220fdf73891a
- functions: output/refine-run-20261130-f19/f19-seg7-functions-consumer-semantics-partial-v1.json SHA256 db9a4e74b5e6498166cf2739a051c03c287b6ccce494ea7387ae138313076adc
- R5_registry: output/refine-run-20261130-f19/f19-seg7-external-R5-registry-static-candidates-partial-v2.json SHA256 b1fa12822544cc723e1fbd5cc1cd3a7e5ae71bc798d862af8dcfbd0795ee056d
- word_intents: output/refine-run-20261130-f19/f19-seg7-all162-word-consumer-C5-intents-partial-v1.json SHA256 4b20cef8d6405334b3caf1a639b8ba95bbe4bd7f1f53ee60ca218d43aef6e8ba
- source_value_scan: output/refine-run-20261130-f19/f19-seg7-source25-full-ROM-value-propagation-scan-partial-v1.json SHA256 0b9fa7f25223346fe1205310910046601d1f5ecfa8691108154f7de8c01f53e6
- active_source_closure: output/refine-run-20261130-f19/f19-seg7-observed-epoch1-target-source-propagation-closure-partial-v1.json SHA256 dcccb4b3b69d007c0527d0f2f07cec1c9e2303de75f74bb1a6c0468fb4cbc5bc
- zero_scan: output/refine-run-20261130-f19/f19-seg7-structured-zero-refscan-partial-v1.json SHA256 c8b4dea0e42b20ad9a19c3c249f878970ab41f15a6020f84fb6c8b4cf09c3c54
- zero_hit_asset: output/refine-run-20261130-f19/f19-seg7-zero-E6182-raw-hit-6bpp-asset-evidence-partial-v1.json SHA256 3635e27889c138460a5e5797cadbdf657bcebf6d65785c179a9766064c458b7e
- R8: output/refine-run-20261130-f19/f19-seg7-R8-static-resource-extraction-plan-partial-v2.json SHA256 367c67d31b88cdec33daa33621e50e79d61f2eaaedea7c9fe776682faa998d75
- mapping: output/refine-run-20261130-f19/f19-seg7-initial-static-mapping-partial-v1.json SHA256 6284e349822ddaa40582cf43376026c42a2d26b7b512dc91ded0e50622d71ff5
- source_baseline: output/refine-run-20261130-f19/root-source-baseline-f19seg7.json SHA256 e409860b3fd0a7335afc991586d4d8b84a7b61ff4b565839f0721149aaebf6f5
- DB15_backup: output/refine-run-20261130-f19/root-seg7-db-backup-v1.json SHA256 b85e8b312c636eefef4f9cf5aaef919ff4372e580683fdab35d0adadabb42d64
- source_vectors: output/refine-run-20261130-f19/f19-seg7-inherited-source-vectors-final-v1.json SHA256 ee8ccc9bb0f8e43511ef2767a0c99713cd4ff855c41fa47779483e9ff0ab2e57
- source_vectors_review: output/refine-run-20261130-f19/f19-seg7-inherited-source-vectors-review-v1.json SHA256 420f8a183193bf5a1aa5242733656fd25fba5d51aa856b08f885ba1eeac75065
- finite740: output/refine-run-20261130-f19/root-f19-seg7-full-finite-string740-before-v2.json SHA256 56572ed0397d284328d63d7bb976ae35d73a78c315a4643a52293732c6a4379e
- ROM: roms/2343.gba SHA256 f405c620da05a817a5d63f45a4707b914260fb5802fe519b1e31bf050ba8f524
