@ =============================================================================
@ GBA 内存区基址常量 (硬件固定地址, 非 MMIO 寄存器)
@ 字面量池里的区基址常量经 ExportRangeToGas.resolve_word_equate 导出为符号;
@ GAS 用本表 .equ 解析回同值 -> byte-identical。
@ 仅被引用 (data-equate) 的常量才会出现在导出 .word; 其余为参考文档。
@ =============================================================================

.equ EWRAM_BASE,          0x02000000  @ External Work RAM base (256KB, 0x02000000..0x0203FFFF)
                                      @ 4295 ROM refs; used in base+offset form for gSettings etc.
.equ GBA_PALRAM_BASE,     0x05000000  @ 调色板 RAM (BG+OBJ, 各 0x200 字节)
.equ OBJ_PALRAM_BASE,     0x05000200  @ OBJ/sprite 调色板 RAM (PALRAM+0x200, 16 调色板 ×16 色)
.equ GBA_VRAM_BASE,       0x06000000  @ VRAM 基址 (BG char/screen map; 0xc0<<0x13 内联值)
.equ OBJ_TILE_VRAM_BASE,  0x06010000  @ OBJ/sprite tile 数据基址 (mode 0-2, VRAM+0x10000)
.equ GBA_OAM_BASE,        0x07000000  @ OAM (sprite 属性, 0x400 字节)
.equ BG_CHAR_VRAM_CB2,    0x06004000  @ BG charblock 2 base (GBA_VRAM_BASE + 0x4000); 43 ROM refs; BG char data start for card image tile writes
.equ BG_VRAM_TEXT_BASE,   0x06000020  @ BG text VRAM base+0x20 (tile slot 1); used by font/text render init
.equ BG_SCREEN_TILE_OFF_1,0x06000002  @ BG screen map entry 1 (tile row 0 col 1 = map base+2)
.equ BG_SCREEN_ROW1_OFF,  0x06000040  @ BG screen map row 1 base (32 tiles * 2B = 0x40 per row)
.equ BG_SCREEN_ROW1_TILE1,0x06000042  @ BG screen map row 1 col 1 (0x06000040+2)
.equ OBJ_TILE_VRAM_BASE_PAGE2,0x06010200  @ OBJ_TILE_VRAM_BASE+0x200; 16 ROM refs; icon tile base+0x200 (f01 Seg-7)

@ Seg-8 additions: Campaign VRAM BG tile bases
.equ CAMPAIGN_VRAM_BG_TILE_BASE,  0x06001100  @ campaign BG tile region base (pack display); 18 ROM refs
.equ CAMPAIGN_VRAM_BG_TILE_BASE_B,0x06001780  @ VRAM BG tile base variant B (step2/22); 2 ROM refs
.equ CAMPAIGN_VRAM_BG_TILE_BASE_C,0x06000f80  @ VRAM BG tile base variant C (step2/22); 2 ROM refs
.equ CAMPAIGN_VRAM_BG_TILE_BASE_D,0x06000d80  @ VRAM BG tile base variant D (step11); 1 ROM ref
.equ CAMPAIGN_VRAM_BG_TILE_BASE_E,0x06000900  @ VRAM BG tile base variant E (step11); 1 ROM ref
.equ CAMPAIGN_VRAM_BG_TILE_BASE_F,0x06001180  @ VRAM BG tile region F (campaign display); 5 ROM refs

@ =============================================================================
@ Seg-10 additions: pack info screen / puzzle display VRAM + palette addresses
@ =============================================================================

@ Pack info screen init values
.equ PACK_INFO_DISPCNT_SHADOW_INIT,  0x00000401  @ DISPCNT shadow init: BG0+OBJ 1D-map; 188 ROM refs
.equ PACK_INFO_BG2CNT_INIT,          0x0000820a  @ BG2CNT for pack info screen: charbase=2 scrbase=2; 5 ROM refs
.equ PACK_CARD_INFO_SPRITE_VRAM,     0x060053c0  @ OBJ VRAM commit target for card-name sprite (centered); 1 ROM ref
.equ PACK_CARD_INFO_TILEMAP_ADDR,    0x06000812  @ BG tilemap addr for card-name tile-index row; 1 ROM ref
.equ PACK_INFO_NAME_SPRITE_VRAM_B,   0x06004c40  @ OBJ VRAM commit target (wide/narrow font path); 1 ROM ref

@ Puzzle display VRAM addresses
.equ PUZZLE_NAME_SPRITE_VRAM,        0x06008020  @ Puzzle card-name sprite VRAM base; 8 ROM refs
.equ PUZZLE_TILEMAP_SCRATCH,         0x06001440  @ Puzzle tilemap scratch area; 1 ROM ref

@ BG palette address
.equ BG_PALRAM_SLOT15_BASE,          0x050001e0  @ BG PALRAM last 32 bytes (OBJ_PALRAM_BASE-0x20); 10 ROM refs

@ =============================================================================
@ file 02 Seg-1 additions: result screen / AOB display / opponent card / pack selection VRAM
@ =============================================================================

@ Result screen VRAM constants
.equ RESULT_SCREEN_TILE_IDX_VRAM,   0x06001080  @ BG VRAM tile-idx write base for result screen glyph line; 2 ROM refs
.equ RESULT_SCREEN_BG2CNT_INIT,     0x00008208  @ BG2CNT: pri=0 charbase=2 16col scrbase=2 size=0; 2 ROM refs
.equ RESULT_SCREEN_TILEMAP_TARGET,  0x06000806  @ BG VRAM tilemap write addr for result screen tile row; 1 ROM ref
.equ RESULT_SCREEN_FONT_CTX_OFF,    0x00000119  @ JP font direction flag offset in scene_ctx; 83 ROM refs
.equ RESULT_SCREEN_SPRITE_VRAM,     0x06004C80  @ OBJ VRAM base for result screen sprites; 1 ROM ref

@ AOB card display VRAM constants
.equ AOB_CARD_TILE_VRAM,            0x06014000  @ AOB card OBJ tile VRAM base; 67 ROM refs
.equ AOB_CARD_PAL_DST,              0x05000300  @ AOB card OBJ palette dst (PALRAM+0x100); 51 ROM refs
.equ AOB_INIT_MODE,                 0x02000007  @ AOB init mode: EWRAM_BASE|7; 48 ROM refs
.equ AOB_DISPLAY_TILE_VRAM_A,       0x06014200  @ AOB display OBJ tile VRAM A; 5 ROM refs
.equ AOB_DISPLAY_TILE_VRAM_B,       0x06014600  @ AOB display OBJ tile VRAM B; 1 ROM ref

@ Opponent card display VRAM constants
.equ OBJ_ICON_TILE_VRAM_BASE,       0x06011100  @ OBJ tile VRAM icon base (OPP_CARD_LABEL_TILE_VRAM_A+0x100); 1 ROM ref
.equ OPP_CARD_NAME_TILE_VRAM,       0x06012000  @ OBJ tile VRAM write base for opponent card name; 3 ROM refs
.equ OBJ_PAL_ICON_BASE,             0x05000240  @ OBJ palette base for card icons (PALRAM+0x40); 3 ROM refs
.equ OPP_CARD_LABEL_TILE_VRAM_A,    0x06011000  @ OBJ tile VRAM base A for opp card label; 11 ROM refs
.equ OPP_CARD_LABEL_TILE_VRAM_B,    0x06011400  @ OBJ tile VRAM base B for opp card label; 3 ROM refs
.equ OPP_CARD_LABEL_TILE_VRAM_C,    0x06011800  @ OBJ tile VRAM base C for opp card label; 5 ROM refs
.equ OPP_CARD_LABEL_TILE_VRAM_D,    0x06011C00  @ OBJ tile VRAM base D for opp card label; 1 ROM ref

@ Pack selection / campaign BG VRAM constants
.equ OBJ_VRAM_BASE_1000,            0x06001000  @ VRAM base 0x06001000 (BG tile write target B); 85 ROM refs
.equ CAMPAIGN_BG_TILEMAP_BASE,      0x06001800  @ campaign BG tilemap VRAM base; 4 ROM refs
.equ OBJ_PALRAM_SLOT_3, 0x05000260
.equ OBJ_PALRAM_SLOT_4, 0x05000280
.equ VIJA_INTRO_TILE_VRAM, 0x06013800
.equ BANNER_TILE_VRAM, 0x06016000
.equ OBJ_PALRAM_SLOT_5, 0x050002a0
.equ BANNER_SECONDARY_TILE_VRAM, 0x06015000
.equ CARD_IMAGE_TILE_VRAM_BASE, 0x060148c0
.equ CARD_NAME_OBJ_TILE_VRAM, 0x06013c40
.equ CARD_STATS_OBJ_TILE_VRAM, 0x06017840
.equ card_display_overlay_tile_vram, 0x06014100
.equ card_effect_count_panel_tile_vram_a, 0x06014300
.equ card_effect_count_panel_tile_vram_b, 0x06014340
.equ card_effect_count_digits_tile_vram, 0x06014900
.equ ZONE_DISPLAY_DIGIT_TILE_VRAM, 0x06017800
.equ BG_SCREENBLOCK_29_BASE, 0x0600e800
.equ BG_PALRAM_SLOT_1, 0x05000020
.equ DUEL_FIELD_OPP_SLOT_TILE_VRAM, 0x060031c0
.equ card_selection_panel_label_obj_tiles, 0x06013400
.equ card_selection_panel_overlay_obj_tile, 0x06010800
.equ card_display_frame_bg_tiles, 0x0600a7c0
.equ card_display_frame_bg_map, 0x0600f000
.equ card_display_frame_bg_map_left, 0x0600f00a
.equ card_display_frame_bg_map_right, 0x0600f020
.equ duel_field_aux_obj_tiles_6x4, 0x06010140
.equ duel_field_aux_obj_tiles_10x1, 0x060111c0
.equ duel_field_aux_obj_tiles_4x1, 0x06011b40
.equ duel_field_aux_obj_tiles_14x2_a, 0x06012240
.equ field_background_palette_ram, 0x05000140
.equ field_background_tile_vram, 0x06009000
.equ card_description_scroll_obj_tiles, 0x06016400
.equ card_description_scroll_obj_tiles_row1, 0x06016600
.equ BG_PALRAM_SLOT_9_BASE, 0x05000120
.equ BG_PALRAM_SLOT_12_BASE, 0x05000180
.equ card_detail_frame_bg_tiles, 0x06006340
.equ card_stat_digit_bg_tiles_a, 0x06008120
.equ card_stat_digit_bg_tiles_b, 0x060081a0
.equ duel_field_outer_bg_tiles, 0x06008220
.equ duel_lp_digit_bg_tiles, 0x0600a680
.equ card_detail_name_bg_tiles, 0x0600a8e0
.equ duel_hud_number_bg_tiles_a, 0x0600b4c0
.equ duel_hud_decimal_bg_tiles, 0x0600b6e0
.equ duel_hud_number_bg_tiles_b, 0x0600b820
.equ duel_player_icon_bg_tiles_local, 0x0600b9c0
.equ duel_player_icon_bg_tiles_opponent, 0x0600bae0
.equ BG_SCREENBLOCK_28_BASE, 0x0600e000
.equ field_background_bg_map, 0x0600e0d4
.equ duel_hud_aux_bg_map_6x4, 0x0600e900
.equ card_stat_digit_bg_map_b, 0x0600f300
.equ duel_player_icon_bg_map_opponent, 0x0600f840
.equ card_level_bg_map, 0x0600f904
.equ card_effect_counter_bg_map, 0x0600fa40
.equ card_detail_symbol_bg_map, 0x0600fa80
.equ card_stat_digit_bg_map_a, 0x0600fb00
.equ duel_player_icon_bg_map_local, 0x0600fb80
.equ card_detail_name_bg_map, 0x0600fc80
.equ duel_end_phase_timer_obj_tiles, 0x06010240
.equ duel_phase_label_obj_tiles, 0x06010280
.equ duel_timer_frame_obj_tiles, 0x06011340
.equ duel_player_count_label_obj_tiles, 0x060113c0
.equ duel_decimal_digit_obj_tiles, 0x060115c0
.equ duel_result_history_obj_tiles, 0x06011f00
.equ BG_PALRAM_SLOT14_BASE, 0x050001c0
.equ card_detail_type_bg_tiles, 0x060080a0
.equ card_effect_counter_bg_map_last_entry, 0x0600fa46
.equ duel_field_panel_obj_palette_ram, 0x050002e0
.equ zone_card_list_lower_bg_map, 0x0600f24a
.equ duel_field_aux_obj_tiles_2x1, 0x06010400
.equ duel_field_aux_obj_tiles_3x1, 0x06011f60
.equ phase_choice_obj_palette_ram, 0x050002c0
.equ choice_cursor_obj_tile, 0x06010c00
.equ phase_choice_obj_tiles, 0x06013000
.equ dice_choice_face_obj_tiles, 0x060153c0
.equ dice_choice_marker_obj_tiles, 0x06016b40
.equ shared_obj_text_tiles_12800, 0x06012800
.equ BG_PALRAM_SLOT_11_BASE, 0x05000160
.equ zone_card_list_frame_bg_tiles, 0x0600b0e0
.equ zone_card_list_prompt_bg_tiles, 0x0600bc00
.equ shared_obj_text_tiles_12c00, 0x06012c00
.equ zone_card_list_aux_obj_tiles_16x2_b, 0x06013600
.equ zone_card_list_square_cursor_obj_tiles, 0x06013f80
.equ zone_card_list_small_cursor_obj_tiles, 0x06014f00
.equ zone_card_list_ok_label_obj_tiles, 0x06014f80
.equ zone_card_list_round_marker_obj_tiles, 0x06015600
.equ zone_card_list_aux_obj_tiles_10x2_a, 0x06015680
.equ zone_card_list_scrollbar_obj_tiles, 0x060157c0
.equ zone_card_list_aux_obj_tiles_10x2_b, 0x06015e80
.equ zone_card_list_frame_map_body_dest, 0x0600f08a
.equ zone_card_list_frame_map_footer_dest, 0x0600f3ca
.equ zone_card_list_entry_name_obj_tiles, 0x06013c00
.equ zone_card_list_entry_icon_obj_tiles, 0x06013c20
.equ pack_scene_bg_palette_bank13, 0x050001a0
.equ pack_outline_palette_colors14_15, 0x0500021c
.equ pack_card_frames_bg_tiles, 0x06004040
.equ pack_scene_bg_tiles, 0x0600d000
.equ pack_owned_count_bg_map, 0x0600e09e
.equ BG_CONTROL_PRIORITY_CLEAR_U16_MASK, 0x0000fffc
.equ BLEND_ALPHA_BOTH_FULL, 0x00001010
.equ PACK_SCROLL_WINDOW_IN_FLAGS, 0x00003f3f
.equ PACK_SCROLL_WIN0_VERTICAL_BOUNDS, 0x00001010
.equ PACK_SCROLL_WIN1_VERTICAL_BOUNDS, 0x00009090
.equ pack_pulse_palette_colors9_15, 0x05000352
.equ pack_price_bg_map, 0x0600e084
.equ pack_card_grid_bg_map, 0x0600e80a
.equ DISPCNT_WIN1_CLEAR_U16_MASK, 0x0000bfff
.equ pack_scene_obj_list_buffer, 0x02035fb0
.equ pack_scene_state, 0x0300585c
.equ pack_current_record_index, 0x03005f4a
.equ pack_descriptor_table_ptr, 0x03005f4c

@ F18-Seg-2 reviewed numeric/address constants
.equ DISPCNT_BG1_CLEAR_U16_MASK, 0x0000fdff
.equ bg_character_block2_base, 0x06008000
.equ pack_total_dp_bg_buffer1_base, 0x06000680
.equ bg_character_block2_tile1_8bpp, 0x06008040
.equ pack_dp_balance_bg_map, 0x0600e426

@ F18-Seg-4 reviewed numeric/address constants
.equ DISPCNT_OBJ_CLEAR_U32_MASK, 0xffffefff
.equ pack_list_paging_arrow_palette_colors, 0x05000388
.equ pack_list_new_badge_palette_colors, 0x050003d2
.equ pack_list_name_bg_tiles, 0x06000240
.equ pack_price_bg_tiles, 0x06000e40
.equ pack_total_dp_bg_tiles, 0x060014c0
.equ pack_total_dp_bg_map, 0x0600e404
.equ pack_list_detail_label_obj_tiles, 0x06017980
.equ pack_list_selected_count_obj_tiles, 0x06017ac0

@ F18-Seg-7 reviewed numeric/address constants
.equ vram_bg_charblock3_base, 0x0600c000
.equ vram_bg_charblock3_first_data_tile, 0x0600c020
.equ vram_bg_screenblock31_base, 0x0600f800

@ F18-Seg-8 reviewed numeric/address constants
.equ vram_obj_tile_base_10420, 0x06010420

@ F18-Seg-9 reviewed numeric/address constants
.equ obj_palram_color1_base, 0x05000202
.equ vram_bg_tile_base_04020, 0x06004020
.equ vram_bg_map_base_0f8e8, 0x0600f8e8
.equ pack_scene_bg_tiles_resource_ptr, 0x09ceb930
.equ pack_scene_bg_palette_resource_ptr, 0x09ceb934
.equ pack_scene_bg_map_resource_ptr, 0x09ceb938
.equ pack_slot_obj_palette_resource_ptrs, 0x09cebf30
.equ bg_palette_bank6_base, 0x050000c0
.equ bg_palette_bank7_base, 0x050000e0
.equ bg_character_block2_tile15_8bpp, 0x060083c0
.equ bg_character_block2_tile59_8bpp, 0x06008ec0
.equ bg_character_block2_tile225_8bpp, 0x0600b840
.equ vram_obj_tile_base_113a0, 0x060113a0

@ F19-Seg-1 reviewed numeric/address constants
.equ vram_obj_tile_base_103a0, 0x060103a0
.equ vram_obj_tile_base_10ba0, 0x06010ba0
.equ vram_obj_tile_base_11200, 0x06011200
.equ vram_obj_tile_base_11260, 0x06011260

@ F19-Seg-2 reviewed numeric/address constants
.equ password_message_text_buffer, 0x02035eb0

@ F19-Seg-3 reviewed numeric/address constants
.equ vram_obj_tile_base_16200, 0x06016200

@ F19-Seg-7: approved scalar/address definitions; Native resource dtype is preserved.
.equ obj_palette_color_255, 0x050003fe
.equ vram_menu_page_tile_part_b_12400, 0x06012400
.equ bg_menu_row_tile_base_4480, 0x06004480
.equ bg_page_row_tile_base_7480, 0x06007480
.equ bg_menu_entry_tilemap_base_1004, 0x06001004

@ F19-Seg-8: approved scalar/address definitions; preserve Native resource data types.
.equ bg_palette_color_32_base, 0x05000040
.equ obj_palette_bank_13, 0x050003a0
.equ obj_palette_bank_14, 0x050003c0
.equ obj_palette_bank_15, 0x050003e0
.equ obj_tile_vram_088, 0x06011100
.equ obj_tile_vram_0d0, 0x06011a00
.equ obj_tile_vram_281, 0x06015020

@ F19-Seg-10：BIOS CpuSet 四个 32 位字复制控制字
.equ CPU_SET_COPY_4_WORDS, 0x04000004

@ F21-Seg-1 初始化、输入历史和显存写入
.equ CPU_SET_FILL_26_HALFWORDS, 0x0100001a
.equ DMA3_CLEAR_EWRAM_WORDS_CONTROL, 0x85010000
.equ DMA3_CLEAR_IWRAM_WORDS_CONTROL, 0x85001d80
.equ SYSTEM_INITIAL_IRQ_ENABLE_MASK, 0x00002601
.equ SYSTEM_INITIAL_WAITCNT_VALUE, 0x00004014
.equ DMA3_1K_CHUNK_THRESHOLD, 0x000003ff
.equ DMA3_COPY_1K_HALFWORD_CONTROL, 0x80000200
.equ DMA3_1K_CHUNK_BYTE_DELTA, 0xfffffc00
.equ DMA3_COPY_256B_HALFWORD_CONTROL, 0x80000080
.equ DMA3_256B_CHUNK_BYTE_DELTA, 0xffffff00

@ F21-Seg-6 字面量
.equ CARD_BROWSER_BG_MAP_COLUMN_11, 0x06000016
.equ CARD_BROWSER_BG_MAP_COLUMN_4, 0x06000008
.equ CARD_BROWSER_BG_MAP_COLUMN_7, 0x0600000e
.equ CARD_BROWSER_BG_MAP_ROW_2, 0x06000080
.equ CARD_BROWSER_DETAIL_BG_TILES, 0x06004200
.equ CARD_BROWSER_FIRST_MEDIUM_BG_TILES, 0x06008400
.equ CARD_BROWSER_FIRST_MINI_BG_TILES, 0x06008a00
.equ CARD_BROWSER_SECOND_MEDIUM_BG_TILES, 0x06008e80
.equ CARD_BROWSER_SECOND_MINI_BG_TILES, 0x06009480
.equ CARD_BROWSER_TITLE_BG_TILES, 0x06005a00

@ F21-Seg-7 字面量
.equ SIO_MENU_BG_TEXT_TILES, 0x06004400
.equ SIO_TEST_STATUS_BG_TILES, 0x06005c00

@ F21-Seg-8 字面量
.equ ICON_CURSOR_OBJ_TILES, 0x06010080
.equ ICON_MAP_R0_C1_BASE, 0x06000802
.equ ICON_MAP_R1_C0_BASE, 0x06000840
.equ ICON_MAP_R1_C2_BASE, 0x06000844
.equ ICON_MAP_R2_C1_BASE, 0x06000882
.equ ICON_MAP_R2_C2_BASE, 0x06000884

@ F21-Seg-9 字面量
.equ ERASE_WARNING_BG_TILES, 0x06004440
.equ vram_obj_tile_base_12000, 0x06012000

@ F21-Seg-10 字面量
.equ CPU_SET_COPY_8_WORDS, 0x04000008
.equ CPU_SET_COPY_96_WORDS, 0x04000060
.equ CPU_SET_FILL_231_WORDS, 0x050000e7

@ F23-Seg-8
.equ BIOS_CHECKSUM_PARITY_REFERENCE, 0xbaae187f  @ BIOS 校验和最低位比较所用的参考值。
