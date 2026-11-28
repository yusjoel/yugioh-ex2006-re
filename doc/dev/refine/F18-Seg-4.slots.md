# Refine Slots: F18-Seg-4

> 2026-11-29. [0x080d8a88,0x080d9a00), 118word. 全部before以唯一RootFullBefore1为准. Ghidra after文本均ASCII.

| Slot | Raw value | Action | Constant/target | USER slot label | Meaning/EOL |
|---|---|---|---|---|---|
| 0x080d8afc | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_ui_state_080d8afc | Pack UI state base; this consumer derives its scene structure at+0x0c. |
| 0x080d8b00 | 0x000006fc | EQ | PACK_DESCRIPTOR_TABLE_PTR_OFF | pack_descriptor_table_ptr_off_080d8b00 | Descriptor-stream base pointer at pack_ui_state+0x6fc. |
| 0x080d8b04 | 0x000006fa | EQ | PACK_CURRENT_RECORD_INDEX_OFF | pack_current_record_index_off_080d8b04 | Current requested pack descriptor index at pack_ui_state+0x6fa. |
| 0x080d8b08 | 0x00000704 | EQ | PACK_CARD_ENTRY_LIST_PTR_OFF | pack_card_entry_list_ptr_off_080d8b08 | Sampled-card output cursor at pack_ui_state+0x704; later reset to the list base for revealing. |
| 0x080d8bd4 | 0x000003e7 | EQ | PACK_DEAL_SHUFFLE_LAST_ITERATION | pack_deal_shuffle_last_iteration_080d8bd4 | Inclusive final loop index999, giving1000 random pair swaps within the current pack output. |
| 0x080d8bd8 | 0x000006ee | EQ | PACK_SCENE_RECORD_INDEX_REL_OFF | pack_scene_record_index_rel_off_080d8bd8 | Descriptor index offset from scene=pack_ui_state+0x0c; aliases absolute pack_ui_state+0x6fa. |
| 0x080d8bdc | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_ui_state_080d8bdc | Pack UI state base; this consumer derives its scene structure at+0x0c. |
| 0x080d8c18 | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_ui_state_080d8c18 | Pack UI state base; this consumer derives its scene structure at+0x0c. |
| 0x080d8c1c | 0x000006fc | EQ | PACK_DESCRIPTOR_TABLE_PTR_OFF | pack_descriptor_table_ptr_off_080d8c1c | Descriptor-stream base pointer at pack_ui_state+0x6fc. |
| 0x080d8cb8 | 0x02000006 | REF_ADD | player_card_inventory_base | player_card_inventory_base_080d8cb8 | Shared player card inventory; indexed by sampled card ID from card-entry bits15:4. |
| 0x080d8cbc | 0x000006ee | EQ | PACK_SCENE_RECORD_INDEX_REL_OFF | pack_scene_record_index_rel_off_080d8cbc | Descriptor index offset from scene=pack_ui_state+0x0c; aliases absolute pack_ui_state+0x6fa. |
| 0x080d8cc0 | 0x000006f4 | EQ | PACK_RARITY_STREAM_END_FROM_SCENE_OFF | pack_rarity_stream_end_from_scene_off_080d8cc0 | Saved card-list base at scene+0x6f4, equivalent to pack_ui_state+0x700. |
| 0x080d8cc4 | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_ui_state_080d8cc4 | Pack UI state base; this consumer derives its scene structure at+0x0c. |
| 0x080d8cf4 | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_ui_state_080d8cf4 | Pack UI state base; this consumer derives its scene structure at+0x0c. |
| 0x080d8d24 | 0xffffefff | EQ | DISPCNT_OBJ_CLEAR_U32_MASK | dispcnt_obj_clear_u32_mask_080d8d24 | Clear DISPCNT bit12 to disable OBJ after the overlay fade completes; u32 literal is truncated by the halfword destination. |
| 0x080d8d28 | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_ui_state_080d8d28 | Pack UI state base; this consumer derives its scene structure at+0x0c. |
| 0x080d8d44 | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_ui_state_080d8d44 | Pack UI state base; this consumer derives its scene structure at+0x0c. |
| 0x080d8d48 | 0x00000724 | EQ | PACK_SCENE_FLAGS_OFF | pack_scene_flags_off_080d8d48 | Pack scene flags byte at pack_ui_state+0x724; each consumer applies its own bit operation. |
| 0x080d8d74 | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_ui_state_080d8d74 | Pack UI state base; this consumer derives its scene structure at+0x0c. |
| 0x080d8d78 | 0x09e49480 | REF_PRESERVE | pack_card_reveal_step_callbacks | pack_card_reveal_step_callbacks_080d8d78 | Existing nine-callback reveal/deal table plus NULL; preserve its pointer types, refs, labels and structure. |
| 0x080d8dc8 | 0x04000008 | REF_PRESERVE | BG0CNT | bg0cnt_080d8dc8 | BG0CNT register base; this initializer also writes BG2CNT at+4. |
| 0x080d8dcc | 0x00001e0d | EQ | PACK_LIST_BG2_CONTROL | pack_list_bg2_control_080d8dcc | BG2CNT priority1, character block3, screen block30,4bpp,256x256 map. |
| 0x080d8dd0 | 0x0600e000 | REF_ADD | BG_SCREENBLOCK_28_BASE | bg_screenblock_28_base_080d8dd0 | BG0 screen block28 destination for cached name, price, percentage and Total DP tile-map rows. |
| 0x080d8dd4 | 0x0600d000 | REF_ADD | pack_scene_bg_tiles | pack_scene_bg_tiles_080d8dd4 | Pack-list BG2 character tiles loaded by LZ77 VRAM transfer into character block3 at tile128. |
| 0x080d8dd8 | 0x0600f000 | REF_ADD | card_display_frame_bg_map | card_display_frame_bg_map_080d8dd8 | BG2 screen block30 destination for the pack-list background map. |
| 0x080d8df4 | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_ui_state_080d8df4 | Pack UI state base; this consumer derives its scene structure at+0x0c. |
| 0x080d8e94 | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_ui_state_080d8e94 | Pack UI state base; this consumer derives its scene structure at+0x0c. |
| 0x080d8ef8 | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_ui_state_080d8ef8 | Pack UI state base; this consumer derives its scene structure at+0x0c. |
| 0x080d8efc | 0x02029eb7 | REF_ADD | pack_list_text_cache_alignment_seed | pack_list_text_cache_alignment_seed_080d8efc | Alignment seed gVijaState+7, AND with~7 before selecting a1288-byte visible-slot cache entry; this is not the aligned cache base. |
| 0x080d8f00 | 0x00001288 | EQ | PACK_LIST_TEXT_CACHE_ENTRY_STRIDE | pack_list_text_cache_entry_stride_080d8f00 | Byte stride4744 for one aligned per-visible-slot cache entry. |
| 0x080d8f04 | 0x00000c08 | EQ | PACK_LIST_TEXT_CACHE_PRICE_OFF | pack_list_text_cache_price_off_080d8f04 | Cached price-text tiles at aligned entry+0xc08, after the name tiles and8-byte header. |
| 0x080d8f30 | 0x09cce2b0 | REF_ADD | pack_scene_bg_tile_ptrs | pack_scene_bg_tile_ptrs_080d8f30 | Shared BG tile resource pointers; this scene reads index1 and performs LZ77 VRAM transfer. |
| 0x080d8f34 | 0x0600d000 | REF_ADD | pack_scene_bg_tiles | pack_scene_bg_tiles_080d8f34 | Pack-list BG2 character tiles loaded by LZ77 VRAM transfer into character block3 at tile128. |
| 0x080d8f38 | 0x09cce2d0 | REF_ADD | pack_scene_bg_map_ptrs | pack_scene_bg_map_ptrs_080d8f38 | Shared BG map resource pointers; this scene reads index1 and performs LZ77 VRAM transfer. |
| 0x080d8f3c | 0x0600f000 | REF_ADD | card_display_frame_bg_map | card_display_frame_bg_map_080d8f3c | BG2 screen block30 destination for the pack-list background map. |
| 0x080d8f40 | 0x050001a0 | REF_ADD | pack_scene_bg_palette_bank13 | pack_scene_bg_palette_bank13_080d8f40 | BG palette bank13 destination for the pack-list background. |
| 0x080d8f44 | 0x09cce2c0 | REF_ADD | pack_scene_bg_palette_ptrs | pack_scene_bg_palette_ptrs_080d8f44 | Shared BG palette resource pointers; this scene reads index1 and copies32 bytes to BG bank13. |
| 0x080d8f80 | 0x06014000 | REF_ADD | AOB_CARD_TILE_VRAM | aob_card_tile_vram_080d8f80 | Shared OBJ tile base used here for visible pack banners, with a slot-dependent tile offset. |
| 0x080d8f9c | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_ui_state_080d8f9c | Pack UI state base; this consumer derives its scene structure at+0x0c. |
| 0x080d8fa0 | 0x0000ffff | EQ | PACK_LIST_TEXT_CLEAR_SENTINEL | pack_list_text_clear_sentinel_080d8fa0 | Explicit clear request0xffff for the name, price, owned-percentage or Total DP BG text wrapper. |
| 0x080d8fa4 | 0x06000240 | REF_ADD | pack_list_name_bg_tiles | pack_list_name_bg_tiles_080d8fa4 | BG character tiles for the cached pack-name48x2 tile strip. |
| 0x080d8fdc | 0x02029eb7 | REF_ADD | pack_list_text_cache_alignment_seed | pack_list_text_cache_alignment_seed_080d8fdc | Alignment seed gVijaState+7, AND with~7 before selecting a1288-byte visible-slot cache entry; this is not the aligned cache base. |
| 0x080d8fe0 | 0x00001288 | EQ | PACK_LIST_TEXT_CACHE_ENTRY_STRIDE | pack_list_text_cache_entry_stride_080d8fe0 | Byte stride4744 for one aligned per-visible-slot cache entry. |
| 0x080d8fe4 | 0x06000240 | REF_ADD | pack_list_name_bg_tiles | pack_list_name_bg_tiles_080d8fe4 | BG character tiles for the cached pack-name48x2 tile strip. |
| 0x080d8fe8 | 0x0600e000 | REF_ADD | BG_SCREENBLOCK_28_BASE | bg_screenblock_28_base_080d8fe8 | BG0 screen block28 destination for cached name, price, percentage and Total DP tile-map rows. |
| 0x080d9000 | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_ui_state_080d9000 | Pack UI state base; this consumer derives its scene structure at+0x0c. |
| 0x080d903c | 0x0600e000 | REF_ADD | BG_SCREENBLOCK_28_BASE | bg_screenblock_28_base_080d903c | BG0 screen block28 destination for cached name, price, percentage and Total DP tile-map rows. |
| 0x080d9054 | 0x0000ffff | EQ | PACK_LIST_TEXT_CLEAR_SENTINEL | pack_list_text_clear_sentinel_080d9054 | Explicit clear request0xffff for the name, price, owned-percentage or Total DP BG text wrapper. |
| 0x080d9058 | 0x06000e40 | REF_ADD | pack_price_bg_tiles | pack_price_bg_tiles_080d9058 | BG character destination for a13x2 cached pack-price text line. |
| 0x080d9088 | 0x02029eb7 | REF_ADD | pack_list_text_cache_alignment_seed | pack_list_text_cache_alignment_seed_080d9088 | Alignment seed gVijaState+7, AND with~7 before selecting a1288-byte visible-slot cache entry; this is not the aligned cache base. |
| 0x080d908c | 0x00001288 | EQ | PACK_LIST_TEXT_CACHE_ENTRY_STRIDE | pack_list_text_cache_entry_stride_080d908c | Byte stride4744 for one aligned per-visible-slot cache entry. |
| 0x080d9090 | 0x00000c08 | EQ | PACK_LIST_TEXT_CACHE_PRICE_OFF | pack_list_text_cache_price_off_080d9090 | Cached price-text tiles at aligned entry+0xc08, after the name tiles and8-byte header. |
| 0x080d9094 | 0x06000e40 | REF_ADD | pack_price_bg_tiles | pack_price_bg_tiles_080d9094 | BG character destination for a13x2 cached pack-price text line. |
| 0x080d9098 | 0x0600e084 | REF_ADD | pack_price_bg_map | pack_price_bg_map_080d9098 | BG map destination for two rows of13 cached pack-price entries, base tile0x72,palette15. |
| 0x080d90b0 | 0x0000ffff | EQ | PACK_LIST_TEXT_CLEAR_SENTINEL | pack_list_text_clear_sentinel_080d90b0 | Explicit clear request0xffff for the name, price, owned-percentage or Total DP BG text wrapper. |
| 0x080d90b4 | 0x06001180 | REF_ADD | vram_bg_tile_base_01180 | pack_list_owned_percentage_bg_tiles_080d90b4 | Shared BG character address0x06001180; this consumer copies the current pack owned-percentage cache here. |
| 0x080d90e4 | 0x02029eb7 | REF_ADD | pack_list_text_cache_alignment_seed | pack_list_text_cache_alignment_seed_080d90e4 | Alignment seed gVijaState+7, AND with~7 before selecting a1288-byte visible-slot cache entry; this is not the aligned cache base. |
| 0x080d90e8 | 0x00001288 | EQ | PACK_LIST_TEXT_CACHE_ENTRY_STRIDE | pack_list_text_cache_entry_stride_080d90e8 | Byte stride4744 for one aligned per-visible-slot cache entry. |
| 0x080d90ec | 0x00000f48 | EQ | PACK_LIST_TEXT_CACHE_OWNED_PERCENT_OFF | pack_list_text_cache_owned_percent_off_080d90ec | Cached owned-card percentage tiles at aligned entry+0xf48. |
| 0x080d90f0 | 0x06001180 | REF_ADD | vram_bg_tile_base_01180 | pack_list_owned_percentage_bg_tiles_080d90f0 | Shared BG character address0x06001180; this consumer copies the current pack owned-percentage cache here. |
| 0x080d90f4 | 0x0600e09e | REF_ADD | pack_owned_count_bg_map | pack_owned_count_bg_map_080d90f4 | BG map destination for two rows of13 cached owned-percentage entries, base tile0x8c,palette15. |
| 0x080d9108 | 0x0000ffff | EQ | PACK_LIST_TEXT_CLEAR_SENTINEL | pack_list_text_clear_sentinel_080d9108 | Explicit clear request0xffff for the name, price, owned-percentage or Total DP BG text wrapper. |
| 0x080d910c | 0x060014c0 | REF_ADD | pack_total_dp_bg_tiles | pack_total_dp_bg_tiles_080d910c | BG character destination for the localized Total DP row. |
| 0x080d9124 | 0x060014c0 | REF_ADD | pack_total_dp_bg_tiles | pack_total_dp_bg_tiles_080d9124 | BG character destination for the localized Total DP row. |
| 0x080d9128 | 0x0600e404 | REF_ADD | pack_total_dp_bg_map | pack_total_dp_bg_map_080d9128 | BG map destination for two rows of17 Total DP entries, base tile0xa6,palette15. |
| 0x080d91cc | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_ui_state_080d91cc | Pack UI state base; this consumer derives its scene structure at+0x0c. |
| 0x080d91d0 | 0x06017ac0 | REF_ADD | pack_list_selected_count_obj_tiles | pack_list_selected_count_obj_tiles_080d91d0 | OBJ digit tiles for per-visible-slot selected quantities, byte stride0x40 and second tile row+0x400. |
| 0x080d91d4 | 0x02006ed0 | REF_ADD | gFontJpCtx | gfontjpctx_080d91d4 | EWRAM font/line-buffer context; width and height are line-buffer dimensions, not font IDs. |
| 0x080d91d8 | 0x09e5f854 | REF_PRESERVE | font_jp_base_table | font_jp_base_table_080d91d8 | Localized font base-pointer table selected by the configured font mode. |
| 0x080d91dc | 0x00008002 | EQ | TEXT_RENDER_FLAG_LAYER2 | text_render_flag_layer2_080d91dc | Outlined color2 decimal-glyph parameter; the second pass uses color6. |
| 0x080d9258 | 0x000080c0 | EQ | PACK_OUTLINE_OBJ_32X64_PACKED_ATTR | pack_outline_obj_32x64_packed_attr_080d9258 | Packed OBJ shape/size flags for one32x64 vertical8bpp pack banner OAM entry. |
| 0x080d92c0 | 0x000080c0 | EQ | PACK_OUTLINE_OBJ_32X64_PACKED_ATTR | pack_outline_obj_32x64_packed_attr_080d92c0 | Packed OBJ shape/size flags for one32x64 vertical8bpp pack banner OAM entry. |
| 0x080d9310 | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_ui_state_080d9310 | Pack UI state base; this consumer derives its scene structure at+0x0c. |
| 0x080d9394 | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_ui_state_080d9394 | Pack UI state base; this consumer derives its scene structure at+0x0c. |
| 0x080d9428 | 0x0000e30c | EQ | PACK_LIST_NEW_BADGE_TILE_PALETTE | pack_list_new_badge_tile_palette_080d9428 | OBJ tile0x30c and palette14 for the32x16 NEW badge; caller separately inserts priority bits11:10. |
| 0x080d942c | 0x09ce824c | REF_ADD | pack_ui_obj_palette_resource_ptrs | pack_ui_obj_palette_resource_ptrs_080d942c | Shared OBJ palette resource pointers; current palette pulse consumers read indices2 and4. |
| 0x080d9430 | 0x050003d2 | REF_ADD | pack_list_new_badge_palette_colors | pack_list_new_badge_palette_colors_080d9430 | OBJ palette14 color9; seven NEW-badge colors are hue-rotated from resource palette index2 starting at color9. |
| 0x080d94f4 | 0x09ce824c | REF_ADD | pack_ui_obj_palette_resource_ptrs | pack_ui_obj_palette_resource_ptrs_080d94f4 | Shared OBJ palette resource pointers; current palette pulse consumers read indices2 and4. |
| 0x080d94f8 | 0x05000388 | REF_ADD | pack_list_paging_arrow_palette_colors | pack_list_paging_arrow_palette_colors_080d94f8 | OBJ palette12 color4; twelve colors are hue-rotated from resource palette index4 starting at color4. |
| 0x080d94fc | 0x0000c34c | EQ | PACK_LIST_PAGING_ARROW_TILE_PALETTE | pack_list_paging_arrow_tile_palette_080d94fc | OBJ tile0x34c and palette12; direction comes from the separate attr1 flags. |
| 0x080d95a8 | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_ui_state_080d95a8 | Pack UI state base; this consumer derives its scene structure at+0x0c. |
| 0x080d95ac | 0x09e49508 | REF_ADD | pack_list_r_button_animation_timing | pack_list_r_button_animation_timing_080d95ac | Five(frameIndex,cumulativeBoundary) u16 pairs:0/30,1/36,2/60,1/66,0/90. |
| 0x080d95b0 | 0x09e49500 | REF_ADD | pack_list_r_button_obj_tiles | pack_list_r_button_obj_tiles_080d95b0 | Three u16 OBJ tile indices0x34e/0x38c/0x38e for the R-button animation; fixed count3, no terminator. |
| 0x080d95b4 | 0x00700090 | EQ | PACK_LIST_R_BUTTON_PACKED_XY | pack_list_r_button_packed_xy_080d95b4 | Packed screen X144,Y112 for the animated R-button hint. |
| 0x080d95b8 | 0x007000a0 | EQ | PACK_LIST_DETAIL_LABEL_LEFT_PACKED_XY | pack_list_detail_label_left_packed_xy_080d95b8 | Packed screen X160,Y112 for the first detail-label OAM segment. |
| 0x080d95bc | 0x0000f3cc | EQ | PACK_LIST_DETAIL_LABEL_LEFT_TILE_PALETTE | pack_list_detail_label_left_tile_palette_080d95bc | OBJ tile0x3cc and palette15 for the first detail-label segment. |
| 0x080d95c0 | 0x007000c0 | EQ | PACK_LIST_DETAIL_LABEL_MIDDLE_PACKED_XY | pack_list_detail_label_middle_packed_xy_080d95c0 | Packed screen X192,Y112 for the second detail-label OAM segment. |
| 0x080d95c4 | 0x0000f3d0 | EQ | PACK_LIST_DETAIL_LABEL_MIDDLE_TILE_PALETTE | pack_list_detail_label_middle_tile_palette_080d95c4 | OBJ tile0x3d0 and palette15 for the second detail-label segment. |
| 0x080d95c8 | 0x007000e0 | EQ | PACK_LIST_DETAIL_LABEL_RIGHT_PACKED_XY | pack_list_detail_label_right_packed_xy_080d95c8 | Packed screen X224,Y112 for the final detail-label OAM segment. |
| 0x080d95cc | 0x0000f3d4 | EQ | PACK_LIST_DETAIL_LABEL_RIGHT_TILE_PALETTE | pack_list_detail_label_right_tile_palette_080d95cc | OBJ tile0x3d4 and palette15 for the final detail-label segment. |
| 0x080d9648 | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_ui_state_080d9648 | Pack UI state base; this consumer derives its scene structure at+0x0c. |
| 0x080d964c | 0x000003d6 | EQ | PACK_LIST_SELECTED_COUNT_FIRST_OBJ_TILE | pack_list_selected_count_first_obj_tile_080d964c | First per-slot selected-count OBJ tile; slot index adds2 tiles. |
| 0x080d9688 | 0x00900044 | EQ | PACK_INFO_EXCHANGE_LABEL_PACKED_XY | pack_info_exchange_label_packed_xy_080d9688 | Packed screen X68,Y144 for the Exchange action label. |
| 0x080d968c | 0x0002000d | EQ | PACK_ACTION_LABEL_TILE_DIMENSIONS | pack_action_label_tile_dimensions_080d968c | Packed width13,height2 tiles for either localized action-label OAM area. |
| 0x080d9690 | 0x0090fff4 | EQ | PACK_INFO_RETURN_LABEL_PACKED_XY | pack_info_return_label_packed_xy_080d9690 | Packed signed X-12,Y144 for the Return action label. |
| 0x080d96d0 | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_ui_state_080d96d0 | Pack UI state base; this consumer derives its scene structure at+0x0c. |
| 0x080d96d4 | 0x00000724 | EQ | PACK_SCENE_FLAGS_OFF | pack_scene_flags_off_080d96d4 | Pack scene flags byte at pack_ui_state+0x724; each consumer applies its own bit operation. |
| 0x080d9714 | 0x000006c4 | EQ | PACK_LIST_OVERLAY_FROM_SCENE_OFF | pack_list_overlay_from_scene_off_080d9714 | Overlay structure offset from scene=pack_ui_state+0x0c, giving absolute pack_ui_state+0x6d0. |
| 0x080d9718 | 0x0200af20 | REF_ADD | gFsDecompBuf | gfsdecompbuf_080d9718 | Shared filesystem decompression scratch buffer passed to overlay initialization. |
| 0x080d974c | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_ui_state_080d974c | Pack UI state base; this consumer derives its scene structure at+0x0c. |
| 0x080d97ec | 0x05000200 | REF_ADD | OBJ_PALRAM_BASE | obj_palram_base_080d97ec | OBJ palette RAM base; this scene copies0x120 bytes from the shared banner palette. |
| 0x080d97f0 | 0x08510440 | REF_PRESERVE | pack_banner_obj_palette | pack_banner_obj_palette_080d97f0 | Shared pack-banner OBJ palette source,0x120 bytes in this scene. |
| 0x080d97f4 | 0x09e49500 | REF_ADD | pack_list_r_button_obj_tiles | pack_list_r_button_obj_tiles_080d97f4 | Three u16 OBJ tile indices0x34e/0x38c/0x38e for the R-button animation; fixed count3, no terminator. |
| 0x080d97f8 | 0x02006ed0 | REF_ADD | gFontJpCtx | gfontjpctx_080d97f8 | EWRAM font/line-buffer context; width and height are line-buffer dimensions, not font IDs. |
| 0x080d97fc | 0x09e5f854 | REF_PRESERVE | font_jp_base_table | font_jp_base_table_080d97fc | Localized font base-pointer table selected by the configured font mode. |
| 0x080d9800 | 0x06017980 | REF_ADD | pack_list_detail_label_obj_tiles | pack_list_detail_label_obj_tiles_080d9800 | OBJ tiles for the localized Detail header, rendered into a10x2 line buffer. |
| 0x080d9804 | 0x02000000 | REF_ADD | EWRAM_BASE | ewram_base_080d9804 | EWRAM base used with GSETTINGS_OFFSET; language is in low3 bits of the settings byte. |
| 0x080d9808 | 0x00006c2c | EQ | GSETTINGS_OFFSET | gsettings_offset_080d9808 | EWRAM base-relative language/settings byte; low3 bits select language. |
| 0x080d980c | 0x000013f8 | EQ | GAME_STR_PACK_DETAILS_ID | game_str_pack_details_id_080d980c | Logical string13f8, master row1087; Japanese pack-details header. |
| 0x080d9888 | 0x00000642 | EQ | GAME_STR_DETAIL_ID | game_str_detail_id_080d9888 | Logical string0642, master row665; non-Japanese Detail header. |
| 0x080d988c | 0x08000f40 | REF_PRESERVE | game_str_pointer_table | game_str_pointer_table_080d988c | Six-language game-string offset table, indexed by the remapped master row. |
| 0x080d9890 | 0x09db9c10 | REF_PRESERVE | game_str_ja | game_str_ja_080d9890 | Shared game-string byte base; language-specific offsets are added by the caller. |
| 0x080d9894 | 0x00008008 | EQ | CARD_DESC_RENDER_PARAM | card_desc_render_param_080d9894 | Outlined color8 glyph parameter, using the configured line buffer and font. |
| 0x080d9898 | 0x050001e0 | REF_ADD | BG_PALRAM_SLOT15_BASE | bg_palram_slot15_base_080d9898 | BG palette bank15 for the cached text-map rows. |
| 0x080d989c | 0x09ccd290 | REF_ADD | name_o_palette_data | name_o_palette_data_080d989c | Existing shared palette label;32 bytes supply BG text palette bank15 here. |
| 0x080d98a0 | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_ui_state_080d98a0 | Pack UI state base; this consumer derives its scene structure at+0x0c. |
| 0x080d9954 | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_ui_state_080d9954 | Pack UI state base; this consumer derives its scene structure at+0x0c. |
| 0x080d9958 | 0x00000724 | EQ | PACK_SCENE_FLAGS_OFF | pack_scene_flags_off_080d9958 | Pack scene flags byte at pack_ui_state+0x724; each consumer applies its own bit operation. |

## 外部连接(保留DEFAULT源名/ID)

- `0x080dae70` -> `0x09e494a8`: DATA op0 USER primary; Twenty-one Thumb pack-list callbacks plus NULL; indexed by the u16 step at pack_ui_state+0x10.
- `0x080db488` -> `0x080d8d4d`: DATA op0 USER primary; Thumb pointer to tick_pack_card_reveal_step, selected for pack-shop scene2.

## 数值常量复用与新增

| Name | Value | Policy | Definition/alias evidence |
|---|---|---|---|
| PACK_SCENE_RECORD_INDEX_REL_OFF | 0x000006ee | REUSE | constants/card_info.inc:2329 |
| PACK_RARITY_STREAM_END_FROM_SCENE_OFF | 0x000006f4 | REUSE | constants/card_info.inc:2378 |
| PACK_CURRENT_RECORD_INDEX_OFF | 0x000006fa | REUSE | constants/card_info.inc:2330 |
| PACK_DESCRIPTOR_TABLE_PTR_OFF | 0x000006fc | REUSE | constants/card_info.inc:2331 |
| PACK_CARD_ENTRY_LIST_PTR_OFF | 0x00000704 | REUSE | constants/card_info.inc:2332 |
| PACK_SCENE_FLAGS_OFF | 0x00000724 | REUSE | constants/card_info.inc:2333 |
| GSETTINGS_OFFSET | 0x00006c2c | REUSE | constants/name_input.inc:18 |
| TEXT_RENDER_FLAG_LAYER2 | 0x00008002 | REUSE | constants/duel_field.inc:133 |
| CARD_DESC_RENDER_PARAM | 0x00008008 | REUSE | constants/card_info.inc:60 |
| PACK_OUTLINE_OBJ_32X64_PACKED_ATTR | 0x000080c0 | REUSE | constants/card_info.inc:2335 |
| PACK_ACTION_LABEL_TILE_DIMENSIONS | 0x0002000d | REUSE | constants/card_info.inc:2350 |
| PACK_INFO_EXCHANGE_LABEL_PACKED_XY | 0x00900044 | REUSE | constants/card_info.inc:2370 |
| PACK_INFO_RETURN_LABEL_PACKED_XY | 0x0090fff4 | REUSE | constants/card_info.inc:2371 |
| PACK_LIST_SELECTED_COUNT_FIRST_OBJ_TILE | 0x000003d6 | NEW | Same-value candidates: none; consumer domain differs. |
| PACK_DEAL_SHUFFLE_LAST_ITERATION | 0x000003e7 | NEW | Same-value candidates: CARD_STAT_LP_THRESHOLD_999, CARD_COUNT_DISPLAY_MAX_999, PACK_CARD_SAMPLE_DUPLICATE_RETRY_LIMIT, EQUIP_SCORE_THRESHOLD_999; consumer domain differs. |
| GAME_STR_DETAIL_ID | 0x00000642 | NEW | Same-value candidates: none; consumer domain differs. |
| PACK_LIST_OVERLAY_FROM_SCENE_OFF | 0x000006c4 | NEW | Same-value candidates: none; consumer domain differs. |
| PACK_LIST_TEXT_CACHE_PRICE_OFF | 0x00000c08 | NEW | Same-value candidates: none; consumer domain differs. |
| PACK_LIST_TEXT_CACHE_OWNED_PERCENT_OFF | 0x00000f48 | NEW | Same-value candidates: none; consumer domain differs. |
| PACK_LIST_TEXT_CACHE_ENTRY_STRIDE | 0x00001288 | NEW | Same-value candidates: ALPHA_MAGNET_WARRIOR_CID; consumer domain differs. |
| GAME_STR_PACK_DETAILS_ID | 0x000013f8 | NEW | Same-value candidates: INFINITE_DISMISSAL_CID; consumer domain differs. |
| PACK_LIST_BG2_CONTROL | 0x00001e0d | NEW | Same-value candidates: none; consumer domain differs. |
| PACK_LIST_PAGING_ARROW_TILE_PALETTE | 0x0000c34c | NEW | Same-value candidates: none; consumer domain differs. |
| PACK_LIST_NEW_BADGE_TILE_PALETTE | 0x0000e30c | NEW | Same-value candidates: none; consumer domain differs. |
| PACK_LIST_DETAIL_LABEL_LEFT_TILE_PALETTE | 0x0000f3cc | NEW | Same-value candidates: none; consumer domain differs. |
| PACK_LIST_DETAIL_LABEL_MIDDLE_TILE_PALETTE | 0x0000f3d0 | NEW | Same-value candidates: none; consumer domain differs. |
| PACK_LIST_DETAIL_LABEL_RIGHT_TILE_PALETTE | 0x0000f3d4 | NEW | Same-value candidates: none; consumer domain differs. |
| PACK_LIST_TEXT_CLEAR_SENTINEL | 0x0000ffff | NEW | Same-value candidates: SLOT_CARD_EMPTY, CARD_STAT_VALUE_MISSING, EFFECT_OPTION_INDEX_U16_MASK, LP_ROW_TYPE8_ALL_SLOTS_MASK, EQUIP_ACTIVATION_CNT_CAP, UNINIT_GUARD_FFFF, SPRITE_LOW_HALF_MASK, EQUIP_ACTIVATION_CID_U16_MASK, EQUIP_CHAIN_PAIR_MISSING, DUEL_FIELD_DETAIL_CACHE_INVALID, OAM_ATTR0_HIDDEN, EQUIP_SLOT_SCORE_CAP; consumer domain differs. |
| PACK_LIST_R_BUTTON_PACKED_XY | 0x00700090 | NEW | Same-value candidates: none; consumer domain differs. |
| PACK_LIST_DETAIL_LABEL_LEFT_PACKED_XY | 0x007000a0 | NEW | Same-value candidates: none; consumer domain differs. |
| PACK_LIST_DETAIL_LABEL_MIDDLE_PACKED_XY | 0x007000c0 | NEW | Same-value candidates: none; consumer domain differs. |
| PACK_LIST_DETAIL_LABEL_RIGHT_PACKED_XY | 0x007000e0 | NEW | Same-value candidates: none; consumer domain differs. |
| DISPCNT_OBJ_CLEAR_U32_MASK | 0xffffefff | NEW | Same-value candidates: ZONE_SLOT_ATTR_BIT12_CLEAR_MASK; consumer domain differs. |

## 既有GNU别名投影

`0x080d90b4`和`0x080d90f0`仅按精确slot/value复用`CAMPAIGN_VRAM_BG_TILE_BASE_F=0x06001180`. 新native目标为小写中性名`vram_bg_tile_base_01180`; SourcePlan独立列alias-equivalent, 不宣称字符串nativeExact, 不另建同值.equ, 不改变旧400pin.

