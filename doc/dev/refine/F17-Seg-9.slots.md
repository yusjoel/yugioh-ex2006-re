# Refine Slots: F17-Seg-9

日期: 2026-11-26。完整before/consumer/ref/EQ动作以semantic-primitives-v4为唯一权威。

| 槽 | 原值 | 动作 | 常量/目标 | 新槽名 | ASCII EOL |
|---|---|---|---|---|---|
| 080d3e98 | 0x09e4f284 | REF_ADD | zone_card_attribute_sort_keys | compare_zone_list_card_attributes_zone_card_attribute_sort_keys_3e98 | Ten u32 attribute ordering keys; normal key from record+8, special spell/trap bases at entries8/9. |
| 080d3e9c | 0x098169b8 | REF_PRESERVE | card_stats_table | compare_zone_list_card_attributes_card_stats_table_3e9c | Structured card stats label at098169b8; special race16/17 subtype fetched from runtime base+22*cardID+18. |
| 080d3efc | 0x02020160 | REF_ADD | gDuelCtx | compare_zone_list_card_attributes_gduelctx_3efc | Duel card-list records and packed list state; record stride0x28, sort list+0x2800, inverse order+0x2c00. |
| 080d3f00 | 0x09e4f32c | REF_ADD | trap_subtype_sort_offsets | compare_zone_list_card_attributes_trap_subtype_sort_offsets_3f00 | Seven signed u32 trap-subtype ordering offsets, indexed by card stats runtime+18 for race0x17; comparator adds7. |
| 080d3f18 | 0x09e4f310 | REF_ADD | spell_subtype_sort_offsets | compare_zone_list_card_attributes_spell_subtype_sort_offsets_3f18 | Seven signed u32 spell-subtype ordering offsets, indexed by card stats runtime+18 for race0x16. |
| 080d3f90 | 0x02020160 | REF_ADD | gDuelCtx | compare_zone_list_card_races_gduelctx_3f90 | Duel card-list records and packed list state; record stride0x28, sort list+0x2800, inverse order+0x2c00. |
| 080d3f94 | 0x098169b8 | REF_PRESERVE | card_stats_table | compare_zone_list_card_races_card_stats_table_3f94 | Structured card stats label at098169b8; special race16/17 subtype fetched from runtime base+22*cardID+18. |
| 080d3fe8 | 0x09e4f32c | REF_ADD | trap_subtype_sort_offsets | compare_zone_list_card_races_trap_subtype_sort_offsets_3fe8 | Seven signed u32 trap-subtype ordering offsets, indexed by card stats runtime+18 for race0x17; comparator adds7. |
| 080d3fec | 0x09e4f2ac | REF_ADD | zone_card_race_sort_keys | compare_zone_list_card_races_zone_card_race_sort_keys_3fec | Twenty-five u32 race ordering keys; normal key from record+4, special spell/trap bases at entries22/23. |
| 080d4004 | 0x09e4f310 | REF_ADD | spell_subtype_sort_offsets | compare_zone_list_card_races_spell_subtype_sort_offsets_4004 | Seven signed u32 spell-subtype ordering offsets, indexed by card stats runtime+18 for race0x16. |
| 080d4008 | 0x09e4f2ac | REF_ADD | zone_card_race_sort_keys | compare_zone_list_card_races_zone_card_race_sort_keys_4008 | Twenty-five u32 race ordering keys; normal key from record+4, special spell/trap bases at entries22/23. |
| 080d4038 | 0x09e4f2ac | REF_ADD | zone_card_race_sort_keys | compare_zone_list_card_races_zone_card_race_sort_keys_4038 | Twenty-five u32 race ordering keys; normal key from record+4, special spell/trap bases at entries22/23. |
| 080d40dc | 0x02020160 | REF_ADD | gDuelCtx | sort_zone_slots_by_stat_selection_gduelctx_40dc | Duel card-list records and packed list state; record stride0x28, sort list+0x2800, inverse order+0x2c00. |
| 080d40e0 | 0x00002f52 | EQ | DUEL_CTX_LIST_STYLE_SELECTOR_PACKED_OFF | sort_zone_slots_by_stat_selection_duel_ctx_list_style_selector_packed_off_40e0 | List style selector in bits12:5 of u16 at gDuelCtx+0x2f52; nonzero selects callback[style-1]. |
| 080d40e4 | 0x09e5abdc | REF_PRESERVE | zone_card_list_compare_callbacks | sort_zone_slots_by_stat_selection_zone_card_list_compare_callbacks_40e4 | Existing seven THUMB comparator pointers plusNULL retained; two odd target names follow approved comparator renames. |
| 080d40e8 | 0x00002f51 | EQ | DUEL_CTX_ZONE_STATE_OFF | sort_zone_slots_by_stat_selection_duel_ctx_zone_state_off_40e8 | List flags at gDuelCtx+0x2f51: bit3 reverses comparator order; bit1 marks pending sort update. |
| 080d41dc | 0x02020160 | REF_ADD | gDuelCtx | sort_zone_slots_by_stat_quicksort_gduelctx_41dc | Duel card-list records and packed list state; record stride0x28, sort list+0x2800, inverse order+0x2c00. |
| 080d41e0 | 0x00002f52 | EQ | DUEL_CTX_LIST_STYLE_SELECTOR_PACKED_OFF | sort_zone_slots_by_stat_quicksort_duel_ctx_list_style_selector_packed_off_41e0 | List style selector in bits12:5 of u16 at gDuelCtx+0x2f52; nonzero selects callback[style-1]. |
| 080d41e4 | 0x09e5abdc | REF_PRESERVE | zone_card_list_compare_callbacks | sort_zone_slots_by_stat_quicksort_zone_card_list_compare_callbacks_41e4 | Existing seven THUMB comparator pointers plusNULL retained; two odd target names follow approved comparator renames. |
| 080d41e8 | 0x00002f51 | EQ | DUEL_CTX_ZONE_STATE_OFF | sort_zone_slots_by_stat_quicksort_duel_ctx_zone_state_off_41e8 | List flags at gDuelCtx+0x2f51: bit3 reverses comparator order; bit1 marks pending sort update. |
| 080d42c8 | 0x02020160 | REF_ADD | gDuelCtx | setup_zone_slot_sorted_view_gduelctx_42c8 | Duel card-list records and packed list state; record stride0x28, sort list+0x2800, inverse order+0x2c00. |
| 080d42cc | 0x00002f52 | EQ | DUEL_CTX_LIST_STYLE_SELECTOR_PACKED_OFF | setup_zone_slot_sorted_view_duel_ctx_list_style_selector_packed_off_42cc | List style selector in bits12:5 of u16 at gDuelCtx+0x2f52; nonzero selects callback[style-1]. |
| 080d42d0 | 0x00002f57 | EQ | DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF | setup_zone_slot_sorted_view_duel_ctx_list_entry_count_lo_off_42d0 | Entry-count low3 bits come from byte gDuelCtx+0x2f57 bits7:5. |
| 080d42d4 | 0x00002f58 | EQ | DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF | setup_zone_slot_sorted_view_duel_ctx_list_entry_count_hi_off_42d4 | Entry-count high5 bits come from byte gDuelCtx+0x2f58 bits4:0. |
| 080d4370 | 0x00002f57 | EQ | DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF | setup_zone_slot_sorted_view_duel_ctx_list_entry_count_lo_off_4370 | Entry-count low3 bits come from byte gDuelCtx+0x2f57 bits7:5. |
| 080d4374 | 0x00002f58 | EQ | DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF | setup_zone_slot_sorted_view_duel_ctx_list_entry_count_hi_off_4374 | Entry-count high5 bits come from byte gDuelCtx+0x2f58 bits4:0. |
| 080d4378 | 0x02020160 | REF_ADD | gDuelCtx | setup_zone_slot_sorted_view_gduelctx_4378 | Duel card-list records and packed list state; record stride0x28, sort list+0x2800, inverse order+0x2c00. |
| 080d437c | 0x00002f53 | EQ | DUEL_CTX_LIST_CONTROL_2F53_OFF | setup_zone_slot_sorted_view_duel_ctx_list_control_2f53_off_437c | Packed filter selector starts at gDuelCtx+0x2f53 bit5 and continues through low5 bits at+0x2f54. |
| 080d4380 | 0x00002f54 | EQ | DUEL_CTX_LIST_CONTROL_2F54_OFF | setup_zone_slot_sorted_view_duel_ctx_list_control_2f54_off_4380 | List packed control at gDuelCtx+0x2f54; current paths use filter highbits, control-code field, and window/selection word. |
| 080d4458 | 0x00002f57 | EQ | DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF | setup_zone_slot_sorted_view_duel_ctx_list_entry_count_lo_off_4458 | Entry-count low3 bits come from byte gDuelCtx+0x2f57 bits7:5. |
| 080d445c | 0x00002f58 | EQ | DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF | setup_zone_slot_sorted_view_duel_ctx_list_entry_count_hi_off_445c | Entry-count high5 bits come from byte gDuelCtx+0x2f58 bits4:0. |
| 080d4460 | 0x00002e42 | EQ | DUEL_CTX_LIST_AUX_ICON_SELECTIONS_OFF | setup_zone_slot_sorted_view_duel_ctx_list_aux_icon_selections_off_4460 | List auxiliary icon selections/cache halfwords at gDuelCtx+0x2e42; reset for loaded visible rows. |
| 080d4464 | 0x02020160 | REF_ADD | gDuelCtx | setup_zone_slot_sorted_view_gduelctx_4464 | Duel card-list records and packed list state; record stride0x28, sort list+0x2800, inverse order+0x2c00. |
| 080d4468 | 0x00002f54 | EQ | DUEL_CTX_LIST_CONTROL_2F54_OFF | setup_zone_slot_sorted_view_duel_ctx_list_control_2f54_off_4468 | List packed control at gDuelCtx+0x2f54; current paths use filter highbits, control-code field, and window/selection word. |
| 080d446c | 0xffe01fff | EQ | DUEL_CTX_LIST_TARGET_CODE_CLEAR_MASK | setup_zone_slot_sorted_view_duel_ctx_list_target_code_clear_mask_446c | Raw u32 mask0xffe01fff clears bits20:13 of the word at gDuelCtx+0x2f54, resetting window start. |
| 080d4470 | 0x00002f56 | EQ | DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF | setup_zone_slot_sorted_view_duel_ctx_list_visible_selection_packed_off_4470 | Visible selection field in bits12:5 of u16 at gDuelCtx+0x2f56. |
| 080d4474 | 0xffffe01f | EQ | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK | setup_zone_slot_sorted_view_duel_ctx_list_count_field_clear_mask_4474 | Raw32 mask0xffffe01f; low16 mask0xe01f clears the current packed halfword field bits12:5. |
| 080d4494 | 0x02020160 | REF_ADD | gDuelCtx | tick_zone_card_list_state_machine_gduelctx_4494 | Duel card-list records and packed list state; record stride0x28, sort list+0x2800, inverse order+0x2c00. |
| 080d4498 | 0x00002f4d | EQ | DUEL_CTX_LIST_STEP_OFF | tick_zone_card_list_state_machine_duel_ctx_list_step_off_4498 | List sort-selection step byte at gDuelCtx+0x2f4d. |
| 080d44d4 | 0x03000040 | REF_PRESERVE | gPrng | tick_zone_card_list_state_machine_gprng_44d4 | Shared scene state: read key halfword at+0x148. |
| 080d44d8 | 0x00002f54 | EQ | DUEL_CTX_LIST_CONTROL_2F54_OFF | tick_zone_card_list_state_machine_duel_ctx_list_control_2f54_off_44d8 | List packed control at gDuelCtx+0x2f54; current paths use filter highbits, control-code field, and window/selection word. |
| 080d44dc | 0xffffe01f | EQ | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK | tick_zone_card_list_state_machine_duel_ctx_list_count_field_clear_mask_44dc | Raw32 mask0xffffe01f; low16 mask0xe01f clears the current packed halfword field bits12:5. |
| 080d44f8 | 0x00002f54 | EQ | DUEL_CTX_LIST_CONTROL_2F54_OFF | tick_zone_card_list_state_machine_duel_ctx_list_control_2f54_off_44f8 | List packed control at gDuelCtx+0x2f54; current paths use filter highbits, control-code field, and window/selection word. |
| 080d44fc | 0xffffe01f | EQ | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK | tick_zone_card_list_state_machine_duel_ctx_list_count_field_clear_mask_44fc | Raw32 mask0xffffe01f; low16 mask0xe01f clears the current packed halfword field bits12:5. |
| 080d4530 | 0x00002f52 | EQ | DUEL_CTX_LIST_STYLE_SELECTOR_PACKED_OFF | tick_zone_card_list_state_machine_duel_ctx_list_style_selector_packed_off_4530 | List style selector in bits12:5 of u16 at gDuelCtx+0x2f52; nonzero selects callback[style-1]. |
| 080d4534 | 0xffffe01f | EQ | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK | tick_zone_card_list_state_machine_duel_ctx_list_count_field_clear_mask_4534 | Raw32 mask0xffffe01f; low16 mask0xe01f clears the current packed halfword field bits12:5. |
| 080d4560 | 0xffffe01f | EQ | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK | tick_zone_card_list_state_machine_duel_ctx_list_count_field_clear_mask_4560 | Raw32 mask0xffffe01f; low16 mask0xe01f clears the current packed halfword field bits12:5. |
| 080d4564 | 0x00002f4d | EQ | DUEL_CTX_LIST_STEP_OFF | tick_zone_card_list_state_machine_duel_ctx_list_step_off_4564 | List sort-selection step byte at gDuelCtx+0x2f4d. |
| 080d4568 | 0x00002f51 | EQ | DUEL_CTX_ZONE_STATE_OFF | tick_zone_card_list_state_machine_duel_ctx_zone_state_off_4568 | List flags at gDuelCtx+0x2f51: bit3 reverses comparator order; bit1 marks pending sort update. |
| 080d45a8 | 0x00002f52 | EQ | DUEL_CTX_LIST_STYLE_SELECTOR_PACKED_OFF | tick_zone_card_list_state_machine_duel_ctx_list_style_selector_packed_off_45a8 | List style selector in bits12:5 of u16 at gDuelCtx+0x2f52; nonzero selects callback[style-1]. |
| 080d45ac | 0xffffe01f | EQ | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK | tick_zone_card_list_state_machine_duel_ctx_list_count_field_clear_mask_45ac | Raw32 mask0xffffe01f; low16 mask0xe01f clears the current packed halfword field bits12:5. |
| 080d45b0 | 0x00002f51 | EQ | DUEL_CTX_ZONE_STATE_OFF | tick_zone_card_list_state_machine_duel_ctx_zone_state_off_45b0 | List flags at gDuelCtx+0x2f51: bit3 reverses comparator order; bit1 marks pending sort update. |
| 080d45cc | 0x00002f54 | EQ | DUEL_CTX_LIST_CONTROL_2F54_OFF | tick_zone_card_list_state_machine_duel_ctx_list_control_2f54_off_45cc | List packed control at gDuelCtx+0x2f54; current paths use filter highbits, control-code field, and window/selection word. |
| 080d45d0 | 0xffffe01f | EQ | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK | tick_zone_card_list_state_machine_duel_ctx_list_count_field_clear_mask_45d0 | Raw32 mask0xffffe01f; low16 mask0xe01f clears the current packed halfword field bits12:5. |
| 080d45f8 | 0x00002f51 | EQ | DUEL_CTX_ZONE_STATE_OFF | tick_zone_card_list_state_machine_duel_ctx_zone_state_off_45f8 | List flags at gDuelCtx+0x2f51: bit3 reverses comparator order; bit1 marks pending sort update. |
| 080d4690 | 0x03005850 | REF_PRESERVE | pack_ui_state | load_pack_card_outline_obj_tiles_pack_ui_state_4690 | Pack UI state; outline context at+0x6b0 and scene subcontext at+0xc. |
| 080d4694 | 0x000003ff | EQ | OAM_ATTR2_CHARNAME_MASK | load_pack_card_outline_obj_tiles_oam_attr2_charname_mask_4694 | Largest valid10-bit OBJ tile index,0x3ff; loader compares tile indices against it. |
| 080d4698 | 0x06010000 | REF_ADD | OBJ_TILE_VRAM_BASE | load_pack_card_outline_obj_tiles_obj_tile_vram_base_4698 | OBJ tile base; outline loader adds32*each input tile index. |
| 080d469c | 0x09ce822c | REF_ADD | pack_ui_obj_tile_resource_ptrs | load_pack_card_outline_obj_tiles_pack_ui_obj_tile_resource_ptrs_469c | Eight-entry pack UI OBJ tile resource pointer table; current outline loader uses entries0,1,6. |
| 080d46a0 | 0x05000200 | REF_ADD | OBJ_PALRAM_BASE | load_pack_card_outline_obj_tiles_obj_palram_base_46a0 | OBJ palette base; outline palette destination is base+32*input palette bank. |
| 080d46a4 | 0x09ce824c | REF_ADD | pack_ui_obj_palette_resource_ptrs | load_pack_card_outline_obj_tiles_pack_ui_obj_palette_resource_ptrs_46a4 | Eight-entry pack UI OBJ palette pointer table; current outline uses entry0, including colors14/15 for pulse. |
| 080d46f8 | 0x03005850 | REF_PRESERVE | pack_ui_state | render_pack_card_outline_obj_pack_ui_state_46f8 | Pack UI state; outline context at+0x6b0 and scene subcontext at+0xc. |
| 080d46fc | 0x000080c0 | EQ | PACK_OUTLINE_OBJ_32X64_PACKED_ATTR | render_pack_card_outline_obj_pack_outline_obj_32x64_packed_attr_46fc | Packed OAM writer parameter0x80c0: attr0 upper0x8000, attr1 upper0xc000, vertical32x64. |
| 080d48c0 | 0x09ce824c | REF_ADD | pack_ui_obj_palette_resource_ptrs | render_pack_card_outline_obj_pack_ui_obj_palette_resource_ptrs_48c0 | Eight-entry pack UI OBJ palette pointer table; current outline uses entry0, including colors14/15 for pulse. |
| 080d48c4 | 0x0500021c | REF_ADD | pack_outline_palette_colors14_15 | render_pack_card_outline_obj_pack_outline_palette_colors14_15_48c4 | OBJ palette color14 base; pulse writes colors14 and15 in the selected palette bank by adding32*bank. |
| 080d48e4 | 0x03005850 | REF_PRESERVE | pack_ui_state | tick_pack_scroll_interp_step_pack_ui_state_48e4 | Pack UI state; outline context at+0x6b0 and scene subcontext at+0xc. |
| 080d4958 | 0x03005850 | REF_PRESERVE | pack_ui_state | set_pack_card_outline_position_pack_ui_state_4958 | Pack UI state; outline context at+0x6b0 and scene subcontext at+0xc. |
| 080d495c | 0x000006b2 | EQ | PACK_CARD_OUTLINE_X_OFF | set_pack_card_outline_position_pack_card_outline_x_off_495c | Current outline X halfword at pack_ui_state+0x6b2; renderer reads it and animation initializer snapshots it. |
| 080d4960 | 0x000006b4 | EQ | PACK_CARD_OUTLINE_Y_OFF | set_pack_card_outline_position_pack_card_outline_y_off_4960 | Current outline Y halfword at pack_ui_state+0x6b4; renderer reads it and animation initializer snapshots it. |
| 080d4984 | 0x03005850 | REF_PRESERVE | pack_ui_state | set_pack_card_outline_layout_pack_ui_state_4984 | Pack UI state; outline context at+0x6b0 and scene subcontext at+0xc. |
| 080d49c4 | 0x03005850 | REF_PRESERVE | pack_ui_state | init_pack_scroll_animation_pack_ui_state_49c4 | Pack UI state; outline context at+0x6b0 and scene subcontext at+0xc. |
| 080d49c8 | 0x000006b2 | EQ | PACK_CARD_OUTLINE_X_OFF | init_pack_scroll_animation_pack_card_outline_x_off_49c8 | Current outline X halfword at pack_ui_state+0x6b2; renderer reads it and animation initializer snapshots it. |
| 080d49cc | 0x000006b6 | EQ | PACK_CARD_OUTLINE_START_X_OFF | init_pack_scroll_animation_pack_card_outline_start_x_off_49cc | Animation start X halfword at pack_ui_state+0x6b6; adjacent+2 holds start Y. |
| 080d49d0 | 0x000006b4 | EQ | PACK_CARD_OUTLINE_Y_OFF | init_pack_scroll_animation_pack_card_outline_y_off_49d0 | Current outline Y halfword at pack_ui_state+0x6b4; renderer reads it and animation initializer snapshots it. |
| 080d49d4 | 0x000006ba | EQ | PACK_CARD_OUTLINE_TARGET_X_OFF | init_pack_scroll_animation_pack_card_outline_target_x_off_49d4 | Animation target X halfword at pack_ui_state+0x6ba; adjacent+2 holds target Y. |
| 080d49d8 | 0x000006c2 | EQ | PACK_CARD_OUTLINE_FRAME_TOTAL_OFF | init_pack_scroll_animation_pack_card_outline_frame_total_off_49d8 | Total interpolation duration at pack_ui_state+0x6c2; remaining frames at+0x6c0. |
| 080d4a40 | 0x03005850 | REF_PRESERVE | pack_ui_state | init_pack_scene_bg_and_vram_pack_ui_state_4a40 | Pack UI state; outline context at+0x6b0 and scene subcontext at+0xc. |
| 080d4a44 | 0x04000008 | REF_PRESERVE | BG0CNT | init_pack_scene_bg_and_vram_bg0cnt_4a44 | BG0CNT register; initializer also writes BG1CNT and BG2CNT through adjacent addresses. |
| 080d4a48 | 0x00001d86 | EQ | PACK_BG1CNT_INITIAL | init_pack_scene_bg_and_vram_pack_bg1cnt_initial_4a48 | BG1CNT initial0x1d86: priority2, character data at0x06004000, 8bpp, screenblock29. |
| 080d4a4c | 0x03000040 | REF_PRESERVE | gPrng | init_pack_scene_bg_and_vram_gprng_4a4c | Shared scene state: OR display-shadow halfword at+0x174 with0x200. |
| 080d4a50 | 0x0600e000 | REF_ADD | BG_SCREENBLOCK_28_BASE | init_pack_scene_bg_and_vram_bg_screenblock_28_base_4a50 | BG screenblock28; pack text map destination, with card-name row at base+0x400. |
| 080d4a54 | 0x06004000 | REF_ADD | BG_CHAR_VRAM_CB2 | init_pack_scene_bg_and_vram_bg_char_vram_cb2_4a54 | BG character data at0x06004000; scene initializer clears first0x40 bytes, with 8bpp BG1 configured to this base. |
| 080d4a58 | 0x0600e800 | REF_ADD | BG_SCREENBLOCK_29_BASE | init_pack_scene_bg_and_vram_bg_screenblock_29_base_4a58 | BG screenblock29 base; pack initializer clears0x800 bytes. |
| 080d4b48 | 0x03005850 | REF_PRESERVE | pack_ui_state | render_pack_label_text_by_flags_pack_ui_state_4b48 | Pack UI state; outline context at+0x6b0 and scene subcontext at+0xc. |
| 080d4b6c | 0x00000724 | EQ | PACK_SCENE_FLAGS_OFF | render_pack_label_text_by_flags_pack_scene_flags_off_4b6c | Pack scene flags byte at pack_ui_state+0x724; current label path tests bit3. |
| 080d4be0 | 0x03005850 | REF_PRESERVE | pack_ui_state | tick_pack_card_image_scroll_forward_pack_ui_state_4be0 | Pack UI state; outline context at+0x6b0 and scene subcontext at+0xc. |
| 080d4be4 | 0x000006fc | EQ | PACK_DESCRIPTOR_TABLE_PTR_OFF | tick_pack_card_image_scroll_forward_pack_descriptor_table_ptr_off_4be4 | Pointer to four-byte pack/card descriptor records at pack_ui_state+0x6fc. |
| 080d4be8 | 0x000006fa | EQ | PACK_CURRENT_RECORD_INDEX_OFF | tick_pack_card_image_scroll_forward_pack_current_record_index_off_4be8 | Current pack descriptor index halfword at pack_ui_state+0x6fa. |
| 080d4c54 | 0x000006ee | EQ | PACK_SCENE_RECORD_INDEX_REL_OFF | tick_pack_card_image_scroll_forward_pack_scene_record_index_rel_off_4c54 | Current descriptor index relative to scene subcontext pack_ui_state+0xc; +0x6ee reaches absolute+0x6fa. |
| 080d4ca0 | 0x03005850 | REF_PRESERVE | pack_ui_state | tick_pack_card_image_scroll_back_pack_ui_state_4ca0 | Pack UI state; outline context at+0x6b0 and scene subcontext at+0xc. |
| 080d4ca4 | 0x000006fc | EQ | PACK_DESCRIPTOR_TABLE_PTR_OFF | tick_pack_card_image_scroll_back_pack_descriptor_table_ptr_off_4ca4 | Pointer to four-byte pack/card descriptor records at pack_ui_state+0x6fc. |
| 080d4ca8 | 0x000006fa | EQ | PACK_CURRENT_RECORD_INDEX_OFF | tick_pack_card_image_scroll_back_pack_current_record_index_off_4ca8 | Current pack descriptor index halfword at pack_ui_state+0x6fa. |
| 080d4cac | 0x00000704 | EQ | PACK_CARD_ENTRY_LIST_PTR_OFF | tick_pack_card_image_scroll_back_pack_card_entry_list_ptr_off_4cac | Current pointer into packed card-entry words at pack_ui_state+0x704. |
| 080d4d18 | 0x000006ee | EQ | PACK_SCENE_RECORD_INDEX_REL_OFF | tick_pack_card_image_scroll_back_pack_scene_record_index_rel_off_4d18 | Current descriptor index relative to scene subcontext pack_ui_state+0xc; +0x6ee reaches absolute+0x6fa. |
| 080d4d44 | 0x09cce2b0 | REF_ADD | pack_scene_bg_tile_ptrs | load_pack_bg_tiles_and_palette_pack_scene_bg_tile_ptrs_4d44 | Four-entry pack BG LZ77 tile resource pointer table; current scene uses index3. |
| 080d4d48 | 0x0600d000 | REF_ADD | pack_scene_bg_tiles | load_pack_bg_tiles_and_palette_pack_scene_bg_tiles_4d48 | Pack scene BG tiles at0x0600d000; relative tile base128 under character base0x0600c000. |
| 080d4d4c | 0x09cce2d0 | REF_ADD | pack_scene_bg_map_ptrs | load_pack_bg_tiles_and_palette_pack_scene_bg_map_ptrs_4d4c | Four-entry pack BG LZ77 map resource pointer table; current scene uses index3. |
| 080d4d50 | 0x0600f000 | REF_ADD | card_display_frame_bg_map | load_pack_bg_tiles_and_palette_card_display_frame_bg_map_4d50 | Existing shared BG map alias retained; current pack BG2 LZ77 map destination is screenblock30. |
| 080d4d54 | 0x050001a0 | REF_ADD | pack_scene_bg_palette_bank13 | load_pack_bg_tiles_and_palette_pack_scene_bg_palette_bank13_4d54 | BG palette bank13 at0x050001a0; pack BG scene resource palette destination. |
| 080d4d58 | 0x09cce2c0 | REF_ADD | pack_scene_bg_palette_ptrs | load_pack_bg_tiles_and_palette_pack_scene_bg_palette_ptrs_4d58 | Four-entry pack BG palette pointer table; current scene copies32 bytes from index3. |
| 080d4d84 | 0x06004040 | REF_ADD | pack_card_frames_bg_tiles | render_pack_card_frame_to_slot_pack_card_frames_bg_tiles_4d84 | BG card-frame tile region at0x06004040; each slot uses0x600 bytes and group has five slots. |
| 080d4ddc | 0x03005850 | REF_PRESERVE | pack_ui_state | render_pack_name_to_bg_tile_row_pack_ui_state_4ddc | Pack UI state; outline context at+0x6b0 and scene subcontext at+0xc. |
| 080d4de0 | 0x0600e000 | REF_ADD | BG_SCREENBLOCK_28_BASE | render_pack_name_to_bg_tile_row_bg_screenblock_28_base_4de0 | BG screenblock28; pack text map destination, with card-name row at base+0x400. |
| 080d4e40 | 0x03005850 | REF_PRESERVE | pack_ui_state | render_pack_card_name_to_bg_tile_row_pack_ui_state_4e40 | Pack UI state; outline context at+0x6b0 and scene subcontext at+0xc. |
| 080d4e44 | 0x0600e000 | REF_ADD | BG_SCREENBLOCK_28_BASE | render_pack_card_name_to_bg_tile_row_bg_screenblock_28_base_4e44 | BG screenblock28; pack text map destination, with card-name row at base+0x400. |
| 080d4e88 | 0x0600e09e | REF_ADD | pack_owned_count_bg_map | render_pack_owned_count_to_bg_tile_row_pack_owned_count_bg_map_4e88 | Pack owned-count BG map starts at screenblock28+0x9e and fills two rows of13 entries. |

## 26目标

| 地址 | 名称 | Native动作 | GNU文件/动作 | 语义 |
|---|---|---|---|---|
| 02020160 | gDuelCtx | PRESERVE_EXISTING_USER_PRIMARY | constants/ewram.inc/REUSE_EXISTING_EQU | Duel card-list records and packed list state; record stride0x28, sort list+0x2800, inverse order+0x2c00. |
| 03000040 | gPrng | PRESERVE_EXISTING_USER_PRIMARY | constants/iwram.inc/REUSE_EXISTING_EQU | Shared scene state; current uses read held/repeat keys at+0x148 or set display-shadow bit0x200 at+0x174. |
| 03005850 | pack_ui_state | PRESERVE_EXISTING_USER_PRIMARY | constants/iwram.inc/REUSE_EXISTING_EQU | Pack UI state; outline context at+0x6b0 and scene subcontext at+0xc. |
| 04000008 | BG0CNT | PRESERVE_EXISTING_USER_PRIMARY | constants/gba_io.inc/REUSE_EXISTING_EQU | BG0CNT register; initializer also writes BG1CNT and BG2CNT through adjacent addresses. |
| 050001a0 | pack_scene_bg_palette_bank13 | CREATE_USER_PRIMARY | constants/gba_mem.inc/ADD_ADDRESS_EQU | BG palette bank13 at0x050001a0; pack BG scene resource palette destination. |
| 05000200 | OBJ_PALRAM_BASE | PRESERVE_EXISTING_USER_PRIMARY | constants/gba_mem.inc/REUSE_EXISTING_EQU | OBJ palette base; outline palette destination is base+32*input palette bank. |
| 0500021c | pack_outline_palette_colors14_15 | CREATE_USER_PRIMARY | constants/gba_mem.inc/ADD_ADDRESS_EQU | OBJ palette color14 base; pulse writes colors14 and15 in the selected palette bank by adding32*bank. |
| 06004000 | BG_CHAR_VRAM_CB2 | CREATE_USER_PRIMARY | constants/gba_mem.inc/REUSE_EXISTING_EQU | BG character data at0x06004000; scene initializer clears first0x40 bytes, with 8bpp BG1 configured to this base. |
| 06004040 | pack_card_frames_bg_tiles | CREATE_USER_PRIMARY | constants/gba_mem.inc/ADD_ADDRESS_EQU | BG card-frame tile region at0x06004040; each slot uses0x600 bytes and group has five slots. |
| 0600d000 | pack_scene_bg_tiles | CREATE_USER_PRIMARY | constants/gba_mem.inc/ADD_ADDRESS_EQU | Pack scene BG tiles at0x0600d000; relative tile base128 under character base0x0600c000. |
| 0600e000 | BG_SCREENBLOCK_28_BASE | PRESERVE_EXISTING_USER_PRIMARY | constants/gba_mem.inc/REUSE_EXISTING_EQU | BG screenblock28; pack text map destination, with card-name row at base+0x400. |
| 0600e09e | pack_owned_count_bg_map | CREATE_USER_PRIMARY | constants/gba_mem.inc/ADD_ADDRESS_EQU | Pack owned-count BG map starts at screenblock28+0x9e and fills two rows of13 entries. |
| 0600e800 | BG_SCREENBLOCK_29_BASE | PRESERVE_EXISTING_USER_PRIMARY | constants/gba_mem.inc/REUSE_EXISTING_EQU | BG screenblock29 base; pack initializer clears0x800 bytes. |
| 0600f000 | card_display_frame_bg_map | PRESERVE_EXISTING_USER_PRIMARY | constants/card_info.inc/REUSE_EXISTING_EQU | Existing shared BG map alias retained; current pack BG2 LZ77 map destination is screenblock30. |
| 06010000 | OBJ_TILE_VRAM_BASE | PRESERVE_EXISTING_USER_PRIMARY | constants/gba_mem.inc/REUSE_EXISTING_EQU | OBJ tile base; outline loader adds32*each input tile index. |
| 098169b8 | card_stats_table | PRESERVE_EXISTING_USER_PRIMARY | data/card-stats.s/REUSE_STRUCTURED_LABEL | Structured card stats label at098169b8; special race16/17 subtype fetched from runtime base+22*cardID+18. |
| 09cce2b0 | pack_scene_bg_tile_ptrs | CREATE_USER_PRIMARY | constants/card_info.inc/ADD_ADDRESS_EQU | Four-entry pack BG LZ77 tile resource pointer table; current scene uses index3. |
| 09cce2c0 | pack_scene_bg_palette_ptrs | CREATE_USER_PRIMARY | constants/card_info.inc/ADD_ADDRESS_EQU | Four-entry pack BG palette pointer table; current scene copies32 bytes from index3. |
| 09cce2d0 | pack_scene_bg_map_ptrs | CREATE_USER_PRIMARY | constants/card_info.inc/ADD_ADDRESS_EQU | Four-entry pack BG LZ77 map resource pointer table; current scene uses index3. |
| 09ce822c | pack_ui_obj_tile_resource_ptrs | CREATE_USER_PRIMARY | constants/card_info.inc/ADD_ADDRESS_EQU | Eight-entry pack UI OBJ tile resource pointer table; current outline loader uses entries0,1,6. |
| 09ce824c | pack_ui_obj_palette_resource_ptrs | CREATE_USER_PRIMARY | constants/card_info.inc/ADD_ADDRESS_EQU | Eight-entry pack UI OBJ palette pointer table; current outline uses entry0, including colors14/15 for pulse. |
| 09e4f284 | zone_card_attribute_sort_keys | CREATE_USER_PRIMARY | constants/card_info.inc/ADD_ADDRESS_EQU | Ten u32 attribute ordering keys; normal key from record+8, special spell/trap bases at entries8/9. |
| 09e4f2ac | zone_card_race_sort_keys | CREATE_USER_PRIMARY | constants/card_info.inc/ADD_ADDRESS_EQU | Twenty-five u32 race ordering keys; normal key from record+4, special spell/trap bases at entries22/23. |
| 09e4f310 | spell_subtype_sort_offsets | CREATE_USER_PRIMARY | constants/card_info.inc/ADD_ADDRESS_EQU | Seven signed u32 spell-subtype ordering offsets, indexed by card stats runtime+18 for race0x16. |
| 09e4f32c | trap_subtype_sort_offsets | CREATE_USER_PRIMARY | constants/card_info.inc/ADD_ADDRESS_EQU | Seven signed u32 trap-subtype ordering offsets, indexed by card stats runtime+18 for race0x17; comparator adds7. |
| 09e5abdc | zone_card_list_compare_callbacks | PRESERVE_EXISTING_USER_PRIMARY | asm/rom.s/REUSE_STRUCTURED_LABEL | Existing seven THUMB comparator pointers plusNULL retained; two odd target names follow approved comparator renames. |
