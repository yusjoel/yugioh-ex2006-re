# F18-Seg-2 Slots

日期: 2026-11-28. 唯一fresh前态Root FULL BEFORE2. 102当前槽,31EQ/21REF_ADD/50REF_PRESERVE. 所有after EOL为ASCII,保留原值/type及非批准字段.

| 槽 | 原值 | 动作 | constant或target | 新槽名 | literal消费者 |
|---|---|---|---|---|---|
| 080d6d9c | 0x03005850 | REF_PRESERVE | pack_ui_state | tick_pack_card_detail_page_setup_pack_ui_state_6d9c | 080d6d3c |
| 080d6da0 | 0x000006fc | EQ | PACK_DESCRIPTOR_TABLE_PTR_OFF | tick_pack_card_detail_page_setup_descriptor_table_ptr_off_6da0 | 080d6d72 |
| 080d6da4 | 0x000006fa | EQ | PACK_CURRENT_RECORD_INDEX_OFF | tick_pack_card_detail_page_setup_current_record_index_off_6da4 | 080d6d76 |
| 080d6da8 | 0x00000704 | EQ | PACK_CARD_ENTRY_LIST_PTR_OFF | tick_pack_card_detail_page_setup_card_entry_list_ptr_off_6da8 | 080d6d84 |
| 080d6f0c | 0x05000200 | REF_ADD | OBJ_PALRAM_BASE | tick_pack_card_detail_page_setup_obj_palram_base_6f0c | 080d6dea |
| 080d6f10 | 0x08510440 | REF_PRESERVE | pack_banner_obj_palette | tick_pack_card_detail_page_setup_pack_banner_obj_palette_6f10 | 080d6dec |
| 080d6f14 | 0x000006ee | EQ | PACK_SCENE_RECORD_INDEX_REL_OFF | tick_pack_card_detail_page_setup_scene_record_index_rel_off_6f14 | 080d6e0e |
| 080d6f18 | 0x00000719 | EQ | PACK_SCENE_TEXT_FLAGS_FROM_SCROLL_OFF | tick_pack_card_detail_page_setup_scene_text_flags_rel_off_6f18 | 080d6e5c |
| 080d6f1c | 0x050001e0 | REF_ADD | BG_PALRAM_SLOT15_BASE | tick_pack_card_detail_page_setup_bg_palram_slot15_base_6f1c | 080d6e94 |
| 080d6f20 | 0x09ccd290 | REF_ADD | name_o_palette_data | tick_pack_card_detail_page_setup_name_o_palette_data_6f20 | 080d6e96 |
| 080d6f24 | 0x03005850 | REF_PRESERVE | pack_ui_state | tick_pack_card_detail_page_setup_pack_ui_state_6f24 | 080d6ef0 |
| 080d6f98 | 0x04000050 | REF_PRESERVE | BLDCNT | init_pack_card_detail_blend_regs_bldcnt_6f98 | 080d6f2a |
| 080d6f9c | 0x000002da | EQ | PACK_SCROLL_BLEND_CONTROL | init_pack_card_detail_blend_regs_bldcnt_6f9c | 080d6f2c |
| 080d6fa0 | 0x00003f3f | EQ | PACK_SCROLL_WINDOW_IN_FLAGS | init_pack_card_detail_blend_regs_window_in_flags_6fa0 | 080d6f40 |
| 080d6fa4 | 0x00003f1f | EQ | FIELD_BACKGROUND_WININ_FLAGS | init_pack_card_detail_blend_regs_window_out_flags_6fa4 | 080d6f48 |
| 080d6fa8 | 0x04000040 | REF_PRESERVE | WIN0H | init_pack_card_detail_blend_regs_win0h_6fa8 | 080d6f4e |
| 080d6fac | 0x00001030 | EQ | PACK_CARD_NAME_WIN0_VERTICAL_BOUNDS | init_pack_card_detail_blend_regs_win0_vertical_bounds_6fac | 080d6f56 |
| 080d6fb0 | 0x04000042 | REF_PRESERVE | WIN1H | init_pack_card_detail_blend_regs_win1h_6fb0 | 080d6f5c |
| 080d6fb4 | 0x00007090 | EQ | PACK_CARD_NAME_WIN1_VERTICAL_BOUNDS | init_pack_card_detail_blend_regs_win1_vertical_bounds_6fb4 | 080d6f62 |
| 080d6fb8 | 0x03005850 | REF_PRESERVE | pack_ui_state | init_pack_card_detail_blend_regs_pack_ui_state_6fb8 | 080d6f8a |
| 080d6ffc | 0x03005850 | REF_PRESERVE | pack_ui_state | tick_pack_slot_selection_list_setup_pack_ui_state_6ffc | 080d6fbe |
| 080d7000 | 0x03000040 | REF_PRESERVE | gPrng | tick_pack_slot_selection_list_setup_gprng_7000 | 080d6fd0 |
| 080d7004 | 0x0000fdff | EQ | DISPCNT_BG1_CLEAR_U16_MASK | tick_pack_slot_selection_list_setup_bg1_disable_u16_mask_7004 | 080d6fd8 |
| 080d7008 | 0x00000724 | EQ | PACK_SCENE_FLAGS_OFF | tick_pack_slot_selection_list_setup_scene_flags_off_7008 | 080d6fe8 |
| 080d7050 | 0x03005850 | REF_PRESERVE | pack_ui_state | tick_pack_card_info_step_pack_ui_state_7050 | 080d7016 |
| 080d7054 | 0x09e493e0 | REF_PRESERVE | pack_card_display_step_callbacks | tick_pack_card_info_step_pack_card_display_step_callbacks_7054 | 080d701c |
| 080d7058 | 0x03000040 | REF_PRESERVE | gPrng | tick_pack_card_info_step_gprng_7058 | 080d703e |
| 080d70c0 | 0x04000008 | REF_PRESERVE | BG0CNT | init_pack_card_info_bg_and_vram_bg0cnt_70c0 | 080d7066 |
| 080d70c4 | 0x00001d0d | EQ | BANLIST_PASS_BG1CNT_VAL | init_pack_card_info_bg_and_vram_bg1_control_70c4 | 080d7070 |
| 080d70c8 | 0x00001e8a | EQ | PACK_INFO_BG2_CONTROL | init_pack_card_info_bg_and_vram_bg2_control_70c8 | 080d7076 |
| 080d70cc | 0x0600e000 | REF_PRESERVE | BG_SCREENBLOCK_28_BASE | init_pack_card_info_bg_and_vram_bg_screenblock_28_base_70cc | 080d7086 |
| 080d70d0 | 0x0600d000 | REF_PRESERVE | pack_scene_bg_tiles | init_pack_card_info_bg_and_vram_pack_scene_bg_tiles_70d0 | 080d7092 |
| 080d70d4 | 0x0600e800 | REF_PRESERVE | BG_SCREENBLOCK_29_BASE | init_pack_card_info_bg_and_vram_bg_screenblock_29_base_70d4 | 080d709e |
| 080d70d8 | 0x06008000 | REF_PRESERVE | bg_character_block2_base | init_pack_card_info_bg_and_vram_bg_character_block2_base_70d8 | 080d70a6 |
| 080d70dc | 0x0600f000 | REF_PRESERVE | card_display_frame_bg_map | init_pack_card_info_bg_and_vram_card_display_frame_bg_map_70dc | 080d70ae |
| 080d7124 | 0x0600d000 | REF_ADD | pack_scene_bg_tiles | load_pack_card_info_tiles_and_palette_pack_scene_bg_tiles_7124 | 080d70f2 |
| 080d7128 | 0x09cce2b0 | REF_ADD | pack_scene_bg_tile_ptrs | load_pack_card_info_tiles_and_palette_pack_scene_bg_tile_ptrs_7128 | 080d70fe |
| 080d712c | 0x09cce2d0 | REF_ADD | pack_scene_bg_map_ptrs | load_pack_card_info_tiles_and_palette_pack_scene_bg_map_ptrs_712c | 080d7108 |
| 080d7130 | 0x0600e800 | REF_ADD | BG_SCREENBLOCK_29_BASE | load_pack_card_info_tiles_and_palette_bg_screenblock_29_base_7130 | 080d710c |
| 080d7134 | 0x050001a0 | REF_ADD | pack_scene_bg_palette_bank13 | load_pack_card_info_tiles_and_palette_pack_scene_bg_palette_bank13_7134 | 080d7112 |
| 080d7138 | 0x09cce2c0 | REF_ADD | pack_scene_bg_palette_ptrs | load_pack_card_info_tiles_and_palette_pack_scene_bg_palette_ptrs_7138 | 080d7114 |
| 080d7180 | 0x06000680 | REF_ADD | pack_total_dp_bg_buffer1_base | render_pack_info_total_dp_bg_text_pack_total_dp_bg_buffer1_base_7180 | 080d7166 |
| 080d71b8 | 0x0600f000 | REF_ADD | card_display_frame_bg_map | fill_pack_info_card_tiles_card_display_frame_bg_map_71b8 | 080d718e |
| 080d71d8 | 0x0600e000 | REF_ADD | BG_SCREENBLOCK_28_BASE | fill_pack_info_total_dp_bg_map_bg_screenblock_28_base_71d8 | 080d71be |
| 080d71dc | 0x00000404 | EQ | PACK_INFO_TOTAL_DP_BG_MAP_OFF | fill_pack_info_total_dp_bg_map_total_dp_bg_map_off_71dc | 080d71cc |
| 080d71f0 | 0x00000404 | EQ | PACK_INFO_TOTAL_DP_BG_MAP_OFF | fill_pack_info_total_dp_bg_map_total_dp_bg_map_off_71f0 | 080d71e0 |
| 080d7224 | 0x000080c0 | EQ | PACK_OUTLINE_OBJ_32X64_PACKED_ATTR | write_pack_card_obj_attr_by_affine_toggle_card_32x64_packed_attr_7224 | 080d7216 |
| 080d7240 | 0x000080c0 | EQ | PACK_OUTLINE_OBJ_32X64_PACKED_ATTR | write_pack_card_obj_attr_by_affine_toggle_card_32x64_packed_attr_7240 | 080d722c |
| 080d727c | 0x00900044 | EQ | PACK_INFO_EXCHANGE_LABEL_PACKED_XY | render_pack_info_exchange_return_labels_oam_exchange_label_packed_xy_727c | 080d7252 |
| 080d7280 | 0x0002000d | EQ | PACK_ACTION_LABEL_TILE_DIMENSIONS | render_pack_info_exchange_return_labels_oam_action_label_tile_dimensions_7280 | 080d7254 |
| 080d7284 | 0x0090fff4 | EQ | PACK_INFO_RETURN_LABEL_PACKED_XY | render_pack_info_exchange_return_labels_oam_return_label_packed_xy_7284 | 080d7268 |
| 080d72f0 | 0x03005850 | REF_PRESERVE | pack_ui_state | render_pack_info_card_presence_sprites_pack_ui_state_72f0 | 080d728c |
| 080d72f4 | 0x0000c00c | EQ | PACK_INFO_OK_MARKER_TILE_PALETTE | render_pack_info_card_presence_sprites_ok_marker_tile_palette_72f4 | 080d72a2 |
| 080d7334 | 0x03005850 | REF_PRESERVE | pack_ui_state | init_pack_card_info_overlay_and_selection_cache_pack_ui_state_7334 | 080d72fc |
| 080d7338 | 0x0200af20 | REF_ADD | gFsDecompBuf | init_pack_card_info_overlay_and_selection_cache_gfsdecompbuf_7338 | 080d7316 |
| 080d7434 | 0x03005850 | REF_PRESERVE | pack_ui_state | init_pack_card_info_detail_screen_pack_ui_state_7434 | 080d7344,080d7420 |
| 080d7438 | 0x0600e000 | REF_ADD | BG_SCREENBLOCK_28_BASE | init_pack_card_info_detail_screen_bg_screenblock_28_base_7438 | 080d738a |
| 080d743c | 0x050001e0 | REF_ADD | BG_PALRAM_SLOT15_BASE | init_pack_card_info_detail_screen_bg_palram_slot15_base_743c | 080d7396 |
| 080d7440 | 0x09ccd290 | REF_ADD | name_o_palette_data | init_pack_card_info_detail_screen_name_o_palette_data_7440 | 080d7398 |
| 080d7444 | 0x06010000 | REF_ADD | OBJ_TILE_VRAM_BASE | init_pack_card_info_detail_screen_obj_tile_vram_base_7444 | 080d73a2 |
| 080d7448 | 0x05000200 | REF_ADD | OBJ_PALRAM_BASE | init_pack_card_info_detail_screen_obj_palram_base_7448 | 080d73ac |
| 080d744c | 0x08510440 | REF_PRESERVE | pack_banner_obj_palette | init_pack_card_info_detail_screen_pack_banner_obj_palette_744c | 080d73ae |
| 080d7450 | 0x06008040 | REF_ADD | bg_character_block2_tile1_8bpp | init_pack_card_info_detail_screen_bg_character_block2_tile1_8bpp_7450 | 080d73be |
| 080d7454 | 0x0600f000 | REF_ADD | card_display_frame_bg_map | init_pack_card_info_detail_screen_card_display_frame_bg_map_7454 | 080d73d4 |
| 080d74e4 | 0x03005850 | REF_PRESERVE | pack_ui_state | tick_pack_card_reveal_animation_pack_ui_state_74e4 | 080d7460 |
| 080d74e8 | 0x00000724 | EQ | PACK_SCENE_FLAGS_OFF | tick_pack_card_reveal_animation_scene_flags_off_74e8 | 080d746c |
| 080d7628 | 0x03005850 | REF_PRESERVE | pack_ui_state | init_pack_card_info_display_state_pack_ui_state_7628 | 080d757a |
| 080d762c | 0x0600e426 | REF_ADD | pack_dp_balance_bg_map | init_pack_card_info_display_state_pack_dp_balance_bg_map_762c | 080d7590 |
| 080d7630 | 0x00000725 | EQ | PACK_SCENE_TEXT_FLAGS_OFF | init_pack_card_info_display_state_scene_text_flags_off_7630 | 080d759a |
| 080d7634 | 0x0400000c | REF_PRESERVE | BG2CNT | init_pack_card_info_display_state_bg2cnt_7634 | 080d75e8 |
| 080d7638 | 0x0000fffc | EQ | BG_CONTROL_PRIORITY_CLEAR_U16_MASK | init_pack_card_info_display_state_bg_priority_clear_u16_mask_7638 | 080d75ec |
| 080d763c | 0x04000008 | REF_PRESERVE | BG0CNT | init_pack_card_info_display_state_bg0cnt_763c | 080d7606 |
| 080d76a0 | 0x0400000e | REF_PRESERVE | BG3CNT | init_pack_card_info_display_state_bg3cnt_76a0 | 080d7640 |
| 080d76a4 | 0x0000fffc | EQ | BG_CONTROL_PRIORITY_CLEAR_U16_MASK | init_pack_card_info_display_state_bg_priority_clear_u16_mask_76a4 | 080d7644 |
| 080d76a8 | 0x04000008 | REF_PRESERVE | BG0CNT | init_pack_card_info_display_state_bg0cnt_76a8 | 080d7650 |
| 080d76ac | 0x04000050 | REF_PRESERVE | BLDCNT | init_pack_card_info_display_state_bldcnt_76ac | 080d7684 |
| 080d76b0 | 0x00001748 | EQ | PACK_OPENING_BLEND_CONTROL | init_pack_card_info_display_state_opening_bldcnt_76b0 | 080d7686 |
| 080d76e8 | 0x03005850 | REF_PRESERVE | pack_ui_state | tick_pack_card_info_fade_and_bg_mode_pack_ui_state_76e8 | 080d76b6 |
| 080d7718 | 0x04000052 | REF_PRESERVE | BLDALPHA | tick_pack_card_info_fade_and_bg_mode_bldalpha_7718 | 080d7702 |
| 080d7798 | 0x04000008 | REF_PRESERVE | BG0CNT | tick_pack_card_info_fade_and_bg_mode_bg0cnt_7798 | 080d7724 |
| 080d779c | 0x0000fffc | EQ | BG_CONTROL_PRIORITY_CLEAR_U16_MASK | tick_pack_card_info_fade_and_bg_mode_bg_priority_clear_u16_mask_779c | 080d7728 |
| 080d77a0 | 0x0400000a | REF_PRESERVE | BG1CNT | tick_pack_card_info_fade_and_bg_mode_bg1cnt_77a0 | 080d7734 |
| 080d77a4 | 0x04000050 | REF_PRESERVE | BLDCNT | tick_pack_card_info_fade_and_bg_mode_bldcnt_77a4 | 080d7768 |
| 080d77a8 | 0x00003f3f | EQ | PACK_ALL_LAYER_BLEND_CONTROL | tick_pack_card_info_fade_and_bg_mode_all_layer_bldcnt_77a8 | 080d776a |
| 080d77ac | 0x00001010 | EQ | BLEND_ALPHA_BOTH_FULL | tick_pack_card_info_fade_and_bg_mode_blend_alpha_both_full_77ac | 080d7772 |
| 080d781c | 0x03005850 | REF_PRESERVE | pack_ui_state | tick_pack_info_card_scroll_input_pack_ui_state_781c | 080d77c8 |
| 080d7820 | 0x03000040 | REF_PRESERVE | gPrng | tick_pack_info_card_scroll_input_gprng_7820 | 080d77ce |
| 080d7824 | 0x00000724 | EQ | PACK_SCENE_FLAGS_OFF | tick_pack_info_card_scroll_input_scene_flags_off_7824 | 080d7806 |
| 080d7894 | 0x03000040 | REF_PRESERVE | gPrng | tick_pack_info_card_scroll_input_gprng_7894 | 080d785e |
| 080d7898 | 0x03005850 | REF_PRESERVE | pack_ui_state | tick_pack_info_card_scroll_input_pack_ui_state_7898 | 080d788e |
| 080d78c4 | 0x03005850 | REF_PRESERVE | pack_ui_state | tick_pack_info_card_scroll_input_pack_ui_state_78c4 | 080d78be |
| 080d78e4 | 0x03005850 | REF_PRESERVE | pack_ui_state | tick_pack_info_card_scroll_input_pack_ui_state_78e4 | 080d78de |
| 080d7958 | 0x03005850 | REF_PRESERVE | pack_ui_state | tick_pack_info_card_scroll_input_pack_ui_state_7958 | 080d7900 |
| 080d79a0 | 0x03005850 | REF_PRESERVE | pack_ui_state | tick_pack_info_card_scroll_input_pack_ui_state_79a0 | 080d799a |
| 080d7a20 | 0x03005850 | REF_PRESERVE | pack_ui_state | tick_pack_info_card_scroll_input_pack_ui_state_7a20 | 080d79ca |
| 080d7a60 | 0x03005850 | REF_PRESERVE | pack_ui_state | tick_pack_info_card_scroll_input_pack_ui_state_7a60 | 080d7a5a |
| 080d7ad4 | 0x03005850 | REF_PRESERVE | pack_ui_state | tick_pack_info_card_scroll_input_pack_ui_state_7ad4 | 080d7a7e |
| 080d7b3c | 0x03005850 | REF_PRESERVE | pack_ui_state | tick_pack_info_card_scroll_input_pack_ui_state_7b3c | 080d7afa |
| 080d7bb0 | 0x03005850 | REF_PRESERVE | pack_ui_state | tick_pack_info_card_scroll_input_pack_ui_state_7bb0 | 080d7b58 |
| 080d7bec | 0x03005850 | REF_PRESERVE | pack_ui_state | tick_pack_info_card_scroll_input_pack_ui_state_7bec | 080d7be4 |
| 080d7c80 | 0x03005850 | REF_PRESERVE | pack_ui_state | tick_pack_info_card_scroll_input_pack_ui_state_7c80 | 080d7c36 |
| 080d7c84 | 0x03000040 | REF_PRESERVE | gPrng | tick_pack_info_card_scroll_input_gprng_7c84 | 080d7c42 |

## ASCII EOL逐槽

### 080d6d9c

Pack UI state base; pack_scene_state is this base+0xc.

### 080d6da0

Descriptor-table pointer at pack_ui_state+0x6fc; this slot uses the pack_ui_state base.

### 080d6da4

Halfword record index at pack_ui_state+0x6fa.

### 080d6da8

Pointer at pack_ui_state+0x704 to the packed current card entries.

### 080d6f0c

OBJ palette RAM base; destination of the0x120-byte shared banner-palette transfer.

### 080d6f10

Existing shared banner palette source, used for the0x120-byte bulk BG/OBJ palette restore.

### 080d6f14

pack_scene_state+0x6ee equals pack_ui_state+0x6fa, the current record index.

### 080d6f18

pack_scene_state+0x719 equals pack_ui_state+0x725, the text-buffer selector flags.

### 080d6f1c

BG palette bank15 destination; copy32bytes from name_o_palette_data.

### 080d6f20

Existing name_o_palette_data ROM source; copy32bytes to BG palette bank15.

### 080d6f24

Pack UI state base; pack_scene_state is this base+0xc.

### 080d6f98

Existing MMIO register BLDCNT; preserve its USER symbol and register width.

### 080d6f9c

BLDCNT preset0x02da for the info-detail scene.

### 080d6fa0

WININ low/high bytes both0x3f: enable the configured layer/effect bits in each window.

### 080d6fa4

WINOUT low byte0x1f and high byte0x3f; each window-region byte uses the same layer/effect bit layout.

### 080d6fa8

Existing MMIO register WIN0H; preserve its USER symbol and register width.

### 080d6fac

WIN0V top16,bottom48 for the card-name row.

### 080d6fb0

Existing MMIO register WIN1H; preserve its USER symbol and register width.

### 080d6fb4

WIN1V top112,bottom144 for the lower card-name row.

### 080d6fb8

Pack UI state base; pack_scene_state is this base+0xc.

### 080d6ffc

Pack UI state base; pack_scene_state is this base+0xc.

### 080d7000

Existing gPrng context; current consumers use input, scroll or display-shadow fields.

### 080d7004

Halfword mask clearing bit9 in gPrng+0x174, the DISPCNT shadow.

### 080d7008

Scene flag byte at pack_ui_state+0x724; the current consumers use initialization or boundary-feedback flags.

### 080d7050

Pack UI state base; pack_scene_state is this base+0xc.

### 080d7054

Existing21-callback plus NULL opened-pack display table, indexed by u16 scene step; keep its structure.

### 080d7058

Existing gPrng context; current consumers use input, scroll or display-shadow fields.

### 080d70c0

Existing MMIO register BG0CNT; preserve its USER symbol and register width.

### 080d70c4

BG1CNT0x1d0d pack-info preset: priority1,charblock3,4bpp,screenblock29,size0; reuse the existing same-register preset alias.

### 080d70c8

BG2CNT0x1e8a: priority2,charblock2,8bpp,screenblock30,size0.

### 080d70cc

BG screenblock28 map base; cleared here or used as base for the total-DP map offset.

### 080d70d0

Shared pack-scene BG tiles destination; info-page LZ77 tiles are loaded at character-block3 tile128.

### 080d70d4

BG screenblock29 map base; cleared or loaded by info-page LZ77 tilemap transfer.

### 080d70d8

Hardware BG character block2 base0x06008000; cleared here and shared by BG tile consumers.

### 080d70dc

BG screenblock30 map base; current card-image map consumer writes tiles1..32 in4x8 cells.

### 080d7124

Shared pack-scene BG tiles destination; info-page LZ77 tiles are loaded at character-block3 tile128.

### 080d7128

Existing pack-scene LZ77 tile-pointer table; info-page consumer selects entry2 at+8.

### 080d712c

Existing pack-scene LZ77 map-pointer table; info-page consumer selects entry2 at+8.

### 080d7130

BG screenblock29 map base; cleared or loaded by info-page LZ77 tilemap transfer.

### 080d7134

BG palette bank13 destination for the info-page background palette.

### 080d7138

Existing pack-scene palette-pointer table; info-page consumer selects entry2 at+8.

### 080d7180

Alternate total-DP BG text-buffer base; render_pack_info_total_dp_bg_text adds0x240 to select tiles70 onward.

### 080d71b8

BG screenblock30 map base; current card-image map consumer writes tiles1..32 in4x8 cells.

### 080d71d8

BG screenblock28 map base; cleared here or used as base for the total-DP map offset.

### 080d71dc

Byte offset0x404 from BG_SCREENBLOCK_28_BASE: tile row16,column2 for two rows of17 total-DP text tiles.

### 080d71f0

Byte offset0x404 from BG_SCREENBLOCK_28_BASE: tile row16,column2 for two rows of17 total-DP text tiles.

### 080d7224

Packed32x64 OBJ shape/size flags passed as r1 to the OAM writer; not an address.

### 080d7240

Packed32x64 OBJ shape/size flags passed as r1 to the OAM writer; not an address.

### 080d727c

Packed X68,Y144 for the Exchange action-label strip.

### 080d7280

Packed dimensions width13,height2 in tiles for each Exchange/Return action-label strip.

### 080d7284

Packed X=-12,Y144 (X stored as0xfff4) for the Return action-label strip.

### 080d72f0

Pack UI state base; pack_scene_state is this base+0xc.

### 080d72f4

OBJ tile12 with palette bank12; the caller ORs min(priority,3)<<10.

### 080d7334

Pack UI state base; pack_scene_state is this base+0xc.

### 080d7338

Existing shared gFsDecompBuf work buffer passed to overlay initialization.

### 080d7434

Pack UI state base; pack_scene_state is this base+0xc.

### 080d7438

BG screenblock28 map base; cleared here or used as base for the total-DP map offset.

### 080d743c

BG palette bank15 destination; copy32bytes from name_o_palette_data.

### 080d7440

Existing name_o_palette_data ROM source; copy32bytes to BG palette bank15.

### 080d7444

OBJ tile VRAM base used by the selected pack-banner transfer.

### 080d7448

OBJ palette RAM base; destination of the0x120-byte shared banner-palette transfer.

### 080d744c

Existing shared banner palette source, used for the0x120-byte bulk BG/OBJ palette restore.

### 080d7450

First8bpp tile of BG character block2, shared by pack-banner and packed card-grid transfers.

### 080d7454

BG screenblock30 map base; current card-image map consumer writes tiles1..32 in4x8 cells.

### 080d74e4

Pack UI state base; pack_scene_state is this base+0xc.

### 080d74e8

Scene flag byte at pack_ui_state+0x724; the current consumers use initialization or boundary-feedback flags.

### 080d7628

Pack UI state base; pack_scene_state is this base+0xc.

### 080d762c

Two-row9-column BG map at row16,column19 of screenblock28 for the current DP balance text; tiles start0 and palette bank15.

### 080d7630

Text-buffer selector flags at pack_ui_state+0x725.

### 080d7634

Existing MMIO register BG2CNT; preserve its USER symbol and register width.

### 080d7638

Halfword mask clearing BG control priority bits1:0.

### 080d763c

Existing MMIO register BG0CNT; preserve its USER symbol and register width.

### 080d76a0

Existing MMIO register BG3CNT; preserve its USER symbol and register width.

### 080d76a4

Halfword mask clearing BG control priority bits1:0.

### 080d76a8

Existing MMIO register BG0CNT; preserve its USER symbol and register width.

### 080d76ac

Existing MMIO register BLDCNT; preserve its USER symbol and register width.

### 080d76b0

BLDCNT0x1748: alpha blending with the configured pack-info layer targets.

### 080d76e8

Pack UI state base; pack_scene_state is this base+0xc.

### 080d7718

Existing MMIO register BLDALPHA; preserve its USER symbol and register width.

### 080d7798

Existing MMIO register BG0CNT; preserve its USER symbol and register width.

### 080d779c

Halfword mask clearing BG control priority bits1:0.

### 080d77a0

Existing MMIO register BG1CNT; preserve its USER symbol and register width.

### 080d77a4

Existing MMIO register BLDCNT; preserve its USER symbol and register width.

### 080d77a8

BLDCNT0x3f3f final pack-info blend control.

### 080d77ac

BLDALPHA EVA=16 and EVB=16.

### 080d781c

Pack UI state base; pack_scene_state is this base+0xc.

### 080d7820

Existing gPrng context; current consumers use input, scroll or display-shadow fields.

### 080d7824

Scene flag byte at pack_ui_state+0x724; the current consumers use initialization or boundary-feedback flags.

### 080d7894

Existing gPrng context; current consumers use input, scroll or display-shadow fields.

### 080d7898

Pack UI state base; pack_scene_state is this base+0xc.

### 080d78c4

Pack UI state base; pack_scene_state is this base+0xc.

### 080d78e4

Pack UI state base; pack_scene_state is this base+0xc.

### 080d7958

Pack UI state base; pack_scene_state is this base+0xc.

### 080d79a0

Pack UI state base; pack_scene_state is this base+0xc.

### 080d7a20

Pack UI state base; pack_scene_state is this base+0xc.

### 080d7a60

Pack UI state base; pack_scene_state is this base+0xc.

### 080d7ad4

Pack UI state base; pack_scene_state is this base+0xc.

### 080d7b3c

Pack UI state base; pack_scene_state is this base+0xc.

### 080d7bb0

Pack UI state base; pack_scene_state is this base+0xc.

### 080d7bec

Pack UI state base; pack_scene_state is this base+0xc.

### 080d7c80

Pack UI state base; pack_scene_state is this base+0xc.

### 080d7c84

Existing gPrng context; current consumers use input, scroll or display-shadow fields.

## 外部R7源与类型保护

080d8530 -> pack_card_info_step_callbacks. 保留DEFAULT name/id,新增DATA operand0 primaryTrue, EOL: Pack-info step table:17 Thumb callbacks plus NULL, indexed by the u16 scene step at pack_ui_state+0x10.

72B整表17Pointer+NULL; 只09e4947c新DWORD,其余dtype和oddDEFAULT DATA精确保留. 其他未来源码槽不R2.
