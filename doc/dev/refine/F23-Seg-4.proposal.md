# Refine Proposal: F23-Seg-4  [0x0810a52c..0x0810b4a8)

模块 `asm/23_sound_cardlist_libc.s` L5981..8154。范围紧随 F23-Seg-3，终点为下一段函数入口。提案的机器可读计划位于 `output/ghidra-runs/F23-Seg-4/plan.json`。

## 段测绘

20 个函数、131 个池槽（89 DAT、26 PTR、16 DWORD）、79 种原值，0 个段内原始块。函数和每一槽均按地址列出。

| 函数入口 | 现名 |
|---|---|
| `0x0810a52c` | `render_card_stats_panel` |
| `0x0810a8c0` | `clear_card_stats_render_flags` |
| `0x0810a8d4` | `set_card_stats_sprite_position` |
| `0x0810a8e4` | `copy_card_icon_tiles_to_vram` |
| `0x0810a944` | `render_card_name_text_to_vram` |
| `0x0810ab90` | `render_card_type_icon_oam` |
| `0x0810ad20` | `tick_card_list_hub_by_bg0cnt` |
| `0x0810ad98` | `init_card_list_main_scene` |
| `0x0810aeb4` | `init_puzzle_card_list_display` |
| `0x0810af00` | `tick_card_list_scene_frame_with_bg0cnt` |
| `0x0810af40` | `init_sound_dma_transfer_buffers` |
| `0x0810afd4` | `write_wave_pattern_to_ch3` |
| `0x0810b060` | `reset_sound_engine_state` |
| `0x0810b10c` | `configure_sound_dma_channel` |
| `0x0810b16c` | `set_sound_timer_rate` |
| `0x0810b1d0` | `init_sound_hardware_full` |
| `0x0810b310` | `init_sound_engine_hardware` |
| `0x0810b3e0` | `init_sound_engine_with_large_buf` |
| `0x0810b3f4` | `init_sound_engine_with_small_buf` |
| `0x0810b408` | `reinit_sound_dma_channels` |

## 数据块分类 (Rule 2/3)

`python tools/asm-regen/ref_scan.py scan --module asm/23_sound_cardlist_libc.s --range 0x0810a52c 0x0810b4a8` 得到 `blocks=0 REFERENCED=0 NEEDS_REVIEW=0 ZERO=0`。独立读汇编确认没有 `ROM_INCBIN`、`.byte`，段中 `.hword 0x46xx` 为高寄存器指令。两处段外 ROM 数据结构列在 R7。

## 符号化计划 (R1/R2/R3)

47 个 EQ 槽、79 个 REF 槽、5 个 KEEP 槽。80 项源表达式钉住（79 个 REF 与 `gCardListView + 0x4a`）。EQ 的 `新增` 项在下节列出，其余为既有常量。四个 KEEP 保留按原值写出的声音状态字段和写入值，并以 EOL 说明消费者。REF 槽接通对应 ROM 或 RAM 的 USER 标签与 DATA 引用，保留 MMIO 常量名。

| 池槽及行号 | 现有自动名 | 原值 | 种类 | 新槽名 | 表达式 |
|---|---|---|---|---|---|
| `0x0810a660` L6143 | `DAT_0810a660` | `0x0202f3c0` | REF | `lit_card_list_view_a660` | `gCardListView` |
| `0x0810a664` L6145 | `PTR_card_stats_table_0810a664` | `0x098169b8` | REF | `lit_card_stats_table_a664` | `card_stats_table` |
| `0x0810a668` L6147 | `DAT_0810a668` | `0x0202a4d0` | REF | `lit_card_list_state_a668` | `gCardListState` |
| `0x0810a66c` L6149 | `DAT_0810a66c` | `0x09e4f204` | REF | `lit_card_attr_order_table_a66c` | `card_attr_order_table` |
| `0x0810a670` L6151 | `DAT_0810a670` | `0x0000ffff` | EQ 复用 | `lit_card_stat_value_missing_a670` | `CARD_STAT_VALUE_MISSING` |
| `0x0810a7ac` L6310 | `DAT_0810a7ac` | `0x0202a4d0` | REF | `lit_card_list_state_a7ac` | `gCardListState` |
| `0x0810a7b0` L6312 | `PTR_card_stats_table_0810a7b0` | `0x098169b8` | REF | `lit_card_stats_table_a7b0` | `card_stats_table` |
| `0x0810a7b4` L6314 | `DAT_0810a7b4` | `0x06011000` | EQ 复用 | `lit_card_list_sort_popup_icon_obj_tiles_vram_a7b4` | `CARD_LIST_SORT_POPUP_ICON_OBJ_TILES_VRAM` |
| `0x0810a874` L6407 | `DAT_0810a874` | `0x06011000` | EQ 复用 | `lit_card_list_sort_popup_icon_obj_tiles_vram_a874` | `CARD_LIST_SORT_POPUP_ICON_OBJ_TILES_VRAM` |
| `0x0810a878` L6409 | `DAT_0810a878` | `0x0202a4d0` | REF | `lit_card_list_state_a878` | `gCardListState` |
| `0x0810a8d0` L6458 | `DAT_0810a8d0` | `0x0202f3c0` | REF | `lit_card_list_view_a8d0` | `gCardListView` |
| `0x0810a8e0` L6469 | `DAT_0810a8e0` | `0x0202f3c0` | REF | `lit_card_list_view_a8e0` | `gCardListView` |
| `0x0810a934` L6513 | `DAT_0810a934` | `0x06017280` | EQ 复用 | `lit_card_list_popup_frame_obj_tiles_vram_a934` | `CARD_LIST_POPUP_FRAME_OBJ_TILES_VRAM` |
| `0x0810a938` L6515 | `DAT_0810a938` | `0x09e25554` | REF | `lit_card_list_window_frame_tiles_a938` | `card_list_window_frame_tiles` |
| `0x0810a93c` L6517 | `DAT_0810a93c` | `0x060172a0` | EQ 复用 | `lit_card_list_popup_frame_edge_obj_tiles_vram_a93c` | `CARD_LIST_POPUP_FRAME_EDGE_OBJ_TILES_VRAM` |
| `0x0810a940` L6519 | `DAT_0810a940` | `0x06017300` | EQ 复用 | `lit_card_list_popup_fill_obj_tiles_vram_a940` | `CARD_LIST_POPUP_FILL_OBJ_TILES_VRAM` |
| `0x0810a96c` L6544 | `DAT_0810a96c` | `0x0202a4d0` | REF | `lit_card_list_state_a96c` | `gCardListState` |
| `0x0810a970` L6546 | `DAT_0810a970` | `0x0202f3c0` | REF | `lit_card_list_view_a970` | `gCardListView` |
| `0x0810a974` L6548 | `DAT_0810a974` | `0x0600e800` | EQ 复用 | `lit_bg_screenblock_29_base_a974` | `BG_SCREENBLOCK_29_BASE` |
| `0x0810a9d0` L6591 | `DAT_0810a9d0` | `0x06009800` | EQ 复用 | `lit_card_list_message_text_tiles_vram_a9d0` | `CARD_LIST_MESSAGE_TEXT_TILES_VRAM` |
| `0x0810a9d4` L6593 | `DAT_0810a9d4` | `0x02006ed0` | REF | `lit_font_jp_ctx_a9d4` | `gFontJpCtx` |
| `0x0810a9d8` L6595 | `DAT_0810a9d8` | `0x02000000` | EQ 复用 | `lit_ewram_base_a9d8` | `EWRAM_BASE` |
| `0x0810a9dc` L6597 | `DAT_0810a9dc` | `0x00006c2c` | EQ 复用 | `lit_gsettings_offset_a9dc` | `GSETTINGS_OFFSET` |
| `0x0810aa44` L6648 | `DAT_0810aa44` | `0x02000000` | EQ 复用 | `lit_ewram_base_aa44` | `EWRAM_BASE` |
| `0x0810aa48` L6650 | `DAT_0810aa48` | `0x00006c2c` | EQ 复用 | `lit_gsettings_offset_aa48` | `GSETTINGS_OFFSET` |
| `0x0810ab24` L6767 | `DAT_0810ab24` | `0x0000ffe3` | EQ 新增 | `lit_card_list_stats_popup_y_offset_ab24` | `CARD_LIST_STATS_POPUP_Y_OFFSET` |
| `0x0810ab8c` L6827 | `DAT_0810ab8c` | `0xffff9000` | EQ 复用 | `lit_card_list_tilemap_pal9_ab8c` | `CARD_LIST_TILEMAP_PAL9` |
| `0x0810abb0` L6848 | `DAT_0810abb0` | `0x0202a4d0` | REF | `lit_card_list_state_abb0` | `gCardListState` |
| `0x0810abb4` L6850 | `DAT_0810abb4` | `0x0202f3c0` | REF | `lit_card_list_view_abb4` | `gCardListView` |
| `0x0810accc` L7000 | `DAT_0810accc` | `0x0202f40a` | KEEP | `lit_card_list_stats_popup_x_offset_addr_accc` | `gCardListView + 0x4a` |
| `0x0810acd0` L7002 | `DAT_0810acd0` | `0x00008040` | EQ 复用 | `lit_obj_shape_size_vertical_8_x32_acd0` | `OBJ_SHAPE_SIZE_VERTICAL_8X32` |
| `0x0810acd4` L7004 | `DAT_0810acd4` | `0x00009b94` | EQ 复用 | `lit_card_list_sort_popup_left_oam_tile_acd4` | `CARD_LIST_SORT_POPUP_LEFT_OAM_TILE` |
| `0x0810acd8` L7006 | `DAT_0810acd8` | `0x00009b96` | EQ 复用 | `lit_card_list_sort_popup_right_oam_tile_acd8` | `CARD_LIST_SORT_POPUP_RIGHT_OAM_TILE` |
| `0x0810acf0` L7020 | `DAT_0810acf0` | `0x00008040` | EQ 复用 | `lit_obj_shape_size_vertical_8_x32_acf0` | `OBJ_SHAPE_SIZE_VERTICAL_8X32` |
| `0x0810ad1c` L7045 | `DAT_0810ad1c` | `0x00009b98` | EQ 复用 | `lit_card_list_sort_popup_fill_oam_tile_ad1c` | `CARD_LIST_SORT_POPUP_FILL_OAM_TILE` |
| `0x0810ad78` L7102 | `DAT_0810ad78` | `0x09e61168` | REF | `lit_card_list_main_page_step_fns_ad78` | `card_list_main_page_step_fns` |
| `0x0810ad7c` L7104 | `PTR_gPrng_0810ad7c` | `0x03000040` | REF | `lit_prng_ad7c` | `gPrng` |
| `0x0810ad80` L7106 | `DAT_0810ad80` | `0xffc03fff` | EQ 复用 | `lit_name_input_page_state_clear_ad80` | `NAME_INPUT_PAGE_STATE_CLEAR` |
| `0x0810ad84` L7108 | `DAT_0810ad84` | `0x00000206` | EQ 复用 | `lit_gprng_pack_page_high_u16_offset_ad84` | `GPRNG_PACK_PAGE_HIGH_U16_OFFSET` |
| `0x0810ad88` L7110 | `DAT_0810ad88` | `0xffffc03f` | EQ 复用 | `lit_gprng_step_ctr_mask_ad88` | `GPRNG_STEP_CTR_MASK` |
| `0x0810ad8c` L7112 | `DAT_0810ad8c` | `0x00000207` | EQ 复用 | `lit_gprng_pack_page_high_u8_offset_ad8c` | `GPRNG_PACK_PAGE_HIGH_U8_OFFSET` |
| `0x0810ae8c` L7246 | `DAT_0810ae8c` | `0x0202f3c0` | REF | `lit_card_list_view_ae8c` | `gCardListView` |
| `0x0810ae90` L7248 | `PTR_gPrng_0810ae90` | `0x03000040` | REF | `lit_prng_ae90` | `gPrng` |
| `0x0810ae94` L7250 | `DAT_0810ae94` | `0x0202a4d0` | REF | `lit_card_list_state_ae94` | `gCardListState` |
| `0x0810ae98` L7252 | `DAT_0810ae98` | `0x00004ee4` | EQ 复用 | `lit_card_list_state_size_ae98` | `CARD_LIST_STATE_SIZE` |
| `0x0810ae9c` L7254 | `DAT_0810ae9c` | `0x0000020e` | EQ 复用 | `lit_gprng_frame_counter_offset_ae9c` | `GPRNG_FRAME_COUNTER_OFFSET` |
| `0x0810aea0` L7256 | `DAT_0810aea0` | `0x02000000` | EQ 复用 | `lit_ewram_base_aea0` | `EWRAM_BASE` |
| `0x0810aea4` L7258 | `DAT_0810aea4` | `0x00006c30` | EQ 复用 | `lit_card_list_options_save_offset_aea4` | `CARD_LIST_OPTIONS_SAVE_OFFSET` |
| `0x0810aea8` L7260 | `DAT_0810aea8` | `0x02029eb0` | REF | `lit_vija_state_aea8` | `gVijaState` |
| `0x0810aeac` L7262 | `DAT_0810aeac` | `0x0202f440` | REF | `lit_card_list_font_buf_aeac` | `gCardListFontBuf` |
| `0x0810aeb0` L7264 | `DAT_0810aeb0` | `0xffffc03f` | EQ 复用 | `lit_gprng_step_ctr_mask_aeb0` | `GPRNG_STEP_CTR_MASK` |
| `0x0810aef4` L7302 | `DWORD_0810aef4` | `0x0202a4d0` | REF | `lit_card_list_state_aef4` | `gCardListState` |
| `0x0810aef8` L7304 | `DWORD_0810aef8` | `0x03000040` | REF | `lit_prng_aef8` | `gPrng` |
| `0x0810aefc` L7306 | `DWORD_0810aefc` | `0xffffc03f` | EQ 复用 | `lit_gprng_step_ctr_mask_aefc` | `GPRNG_STEP_CTR_MASK` |
| `0x0810af30` L7336 | `DWORD_0810af30` | `0x03000040` | REF | `lit_prng_af30` | `gPrng` |
| `0x0810af34` L7338 | `DWORD_0810af34` | `0xffffc03f` | EQ 复用 | `lit_gprng_step_ctr_mask_af34` | `GPRNG_STEP_CTR_MASK` |
| `0x0810afb0` L7422 | `DAT_0810afb0` | `0x0300546c` | REF | `lit_sound_dma_source_slots_afb0` | `gSoundDmaSourceSlots` |
| `0x0810afb4` L7424 | `DAT_0810afb4` | `0x030055c0` | REF | `lit_sound_fifo_dma_buffer_afb4` | `gSoundFifoDmaBuffer` |
| `0x0810afb8` L7426 | `DAT_0810afb8` | `0x084c7624` | REF | `lit_sound_dma_reset_data_afb8` | `sound_dma_reset_data` |
| `0x0810afbc` L7428 | `DAT_0810afbc` | `0x03005648` | REF | `lit_sound_dma_reset_data_afbc` | `gSoundDmaResetData` |
| `0x0810afc0` L7430 | `DAT_0810afc0` | `0x0810df38` | REF | `lit_sound_mixer_arm_image_afc0` | `sound_mixer_arm_image` |
| `0x0810afc4` L7432 | `DAT_0810afc4` | `0x03004c0c` | REF | `lit_sound_mixer_arm_image_afc4` | `gSoundMixerArmImage` |
| `0x0810afc8` L7434 | `PTR_DMA3SAD_0810afc8` | `0x040000d4` | REF | `lit_dma3_sad_afc8` | `DMA3SAD` |
| `0x0810afcc` L7436 | `DAT_0810afcc` | `0x80000008` | EQ 新增 | `lit_dma3_copy_8_halfwords_afcc` | `DMA3_COPY_8_HALFWORDS` |
| `0x0810afd0` L7438 | `DAT_0810afd0` | `0x84000130` | EQ 新增 | `lit_sound_dma3_mixer_arm_copy_control_afd0` | `SOUND_DMA3_MIXER_ARM_COPY_CONTROL` |
| `0x0810b010` L7483 | `DAT_0810b010` | `0x084be710` | REF | `lit_sound_wave_pattern_bank_b010` | `sound_wave_pattern_bank` |
| `0x0810b014` L7485 | `DAT_0810b014` | `0x081143a0` | REF | `lit_sound_wave_pattern_bank_alt_b014` | `sound_wave_pattern_bank_alt` |
| `0x0810b018` L7487 | `PTR_WAVE_RAM_0810b018` | `0x04000090` | REF | `lit_wave_ram_b018` | `WAVE_RAM` |
| `0x0810b058` L7522 | `PTR_WAVE_RAM_0810b058` | `0x04000090` | REF | `lit_wave_ram_b058` | `WAVE_RAM` |
| `0x0810b05c` L7524 | `PTR_SOUND3CNT_L_0810b05c` | `0x04000070` | REF | `lit_sound3_cnt_l_b05c` | `SOUND3CNT_L` |
| `0x0810b0f4` L7612 | `DAT_0810b0f4` | `0x030050cc` | REF | `lit_sound_engine_state_b0f4` | `gSoundEngineState` |
| `0x0810b0f8` L7614 | `DAT_0810b0f8` | `0x00000366` | KEEP | `lit_sound_engine_reset_halfword_offset_b0f8` | 保留原值 |
| `0x0810b0fc` L7616 | `DAT_0810b0fc` | `0x0000ffff` | KEEP | `lit_sound_engine_reset_halfword_value_b0fc` | 保留原值 |
| `0x0810b100` L7618 | `DAT_0810b100` | `0x0000037e` | KEEP | `lit_sound_engine_reset_zero_byte_offset_b100` | 保留原值 |
| `0x0810b104` L7620 | `DAT_0810b104` | `0x0000037f` | KEEP | `lit_sound_engine_reset_default_byte_offset_b104` | 保留原值 |
| `0x0810b108` L7622 | `PTR_SOUND3CNT_X_0810b108` | `0x04000074` | REF | `lit_sound3_cnt_x_b108` | `SOUND3CNT_X` |
| `0x0810b140` L7664 | `DAT_0810b140` | `0x030050cc` | REF | `lit_sound_engine_state_b140` | `gSoundEngineState` |
| `0x0810b144` L7666 | `PTR_SOUNDCNT_H_0810b144` | `0x04000082` | REF | `lit_soundcnt_h_b144` | `SOUNDCNT_H` |
| `0x0810b148` L7668 | `DAT_0810b148` | `0x0000ffef` | EQ 新增 | `lit_sound_engine_dma_route_flag_clear_b148` | `SOUND_ENGINE_DMA_ROUTE_FLAG_CLEAR` |
| `0x0810b168` L7686 | `DAT_0810b168` | `0xffffccff` | EQ 新增 | `lit_soundcnt_h_fifo_route_clear_mask_b168` | `SOUNDCNT_H_FIFO_ROUTE_CLEAR_MASK` |
| `0x0810b1b8` L7741 | `DAT_0810b1b8` | `0x030050cc` | REF | `lit_sound_engine_state_b1b8` | `gSoundEngineState` |
| `0x0810b1bc` L7743 | `DAT_0810b1bc` | `0x0000038a` | EQ 新增 | `lit_sound_engine_timer_rate_offset_b1bc` | `SOUND_ENGINE_TIMER_RATE_OFFSET` |
| `0x0810b1c0` L7745 | `PTR_TM0CNT_L_0810b1c0` | `0x04000100` | REF | `lit_tm0_cnt_l_b1c0` | `TM0CNT_L` |
| `0x0810b1c4` L7747 | `DAT_0810b1c4` | `0x084c7634` | REF | `lit_sound_timer0_reload_values_b1c4` | `sound_timer0_reload_values` |
| `0x0810b1c8` L7749 | `DAT_0810b1c8` | `0x03005608` | REF | `lit_sound_freq_slots_b1c8` | `gSoundFreqSlots` |
| `0x0810b1cc` L7751 | `DAT_0810b1cc` | `0x084c7568` | REF | `lit_sound_timer_rate_q12_scales_b1cc` | `sound_timer_rate_q12_scales` |
| `0x0810b2c0` L7891 | `PTR_IE_0810b2c0` | `0x04000200` | REF | `lit_ie_b2c0` | `IE` |
| `0x0810b2c4` L7893 | `DAT_0810b2c4` | `0x0000fdf7` | EQ 新增 | `lit_ie_timer0_dma1_clear_mask_b2c4` | `IE_TIMER0_DMA1_CLEAR_MASK` |
| `0x0810b2c8` L7895 | `PTR_DMA1SAD_0810b2c8` | `0x040000bc` | REF | `lit_dma1_sad_b2c8` | `DMA1SAD` |
| `0x0810b2cc` L7897 | `DAT_0810b2cc` | `0x030055c0` | REF | `lit_sound_fifo_dma_buffer_b2cc` | `gSoundFifoDmaBuffer` |
| `0x0810b2d0` L7899 | `DAT_0810b2d0` | `0x030055bc` | REF | `lit_sound_dma_prime_sink_b2d0` | `gSoundDmaPrimeSink` |
| `0x0810b2d4` L7901 | `DAT_0810b2d4` | `0x84400004` | EQ 新增 | `lit_sound_dma_prime_copy_control_b2d4` | `SOUND_DMA_PRIME_COPY_CONTROL` |
| `0x0810b2d8` L7903 | `PTR_DMA1CNT_H_0810b2d8` | `0x040000c6` | REF | `lit_dma1_cnt_h_b2d8` | `DMA1CNT_H` |
| `0x0810b2dc` L7905 | `PTR_DMA2CNT_H_0810b2dc` | `0x040000d2` | REF | `lit_dma2_cnt_h_b2dc` | `DMA2CNT_H` |
| `0x0810b2e0` L7907 | `PTR_DMA1CNT_L_0810b2e0` | `0x040000c4` | REF | `lit_dma1_cnt_l_b2e0` | `DMA1CNT_L` |
| `0x0810b2e4` L7909 | `PTR_SOUNDCNT_X_0810b2e4` | `0x04000084` | REF | `lit_soundcnt_x_b2e4` | `SOUNDCNT_X` |
| `0x0810b2e8` L7911 | `PTR_SOUNDCNT_L_0810b2e8` | `0x04000080` | REF | `lit_soundcnt_l_b2e8` | `SOUNDCNT_L` |
| `0x0810b2ec` L7913 | `PTR_SOUND1CNT_L_0810b2ec` | `0x04000060` | REF | `lit_sound1_cnt_l_b2ec` | `SOUND1CNT_L` |
| `0x0810b2f0` L7915 | `PTR_FIFO_A_0810b2f0` | `0x040000a0` | REF | `lit_fifo_a_b2f0` | `FIFO_A` |
| `0x0810b2f4` L7917 | `PTR_FIFO_B_0810b2f4` | `0x040000a4` | REF | `lit_fifo_b_b2f4` | `FIFO_B` |
| `0x0810b2f8` L7919 | `DAT_0810b2f8` | `0xf6000004` | EQ 新增 | `lit_sound_fifo_a_dma_control_b2f8` | `SOUND_FIFO_A_DMA_CONTROL` |
| `0x0810b2fc` L7921 | `DAT_0810b2fc` | `0xb6000004` | EQ 新增 | `lit_sound_fifo_b_dma_control_b2fc` | `SOUND_FIFO_B_DMA_CONTROL` |
| `0x0810b300` L7923 | `DAT_0810b300` | `0x030050cc` | REF | `lit_sound_engine_state_b300` | `gSoundEngineState` |
| `0x0810b304` L7925 | `DAT_0810b304` | `0x0000038a` | EQ 新增 | `lit_sound_engine_timer_rate_offset_b304` | `SOUND_ENGINE_TIMER_RATE_OFFSET` |
| `0x0810b308` L7927 | `DAT_0810b308` | `0x0000bb77` | EQ 新增 | `lit_soundcnt_l_engine_init_b308` | `SOUNDCNT_L_ENGINE_INIT` |
| `0x0810b30c` L7929 | `DAT_0810b30c` | `0x0000a90e` | EQ 新增 | `lit_soundcnt_h_engine_init_b30c` | `SOUNDCNT_H_ENGINE_INIT` |
| `0x0810b3a8` L8013 | `PTR_SOUNDBIAS_0810b3a8` | `0x04000088` | REF | `lit_soundbias_b3a8` | `SOUNDBIAS` |
| `0x0810b3ac` L8015 | `DAT_0810b3ac` | `0x00003fff` | EQ 新增 | `lit_soundbias_pwm_clear_mask_b3ac` | `SOUNDBIAS_PWM_CLEAR_MASK` |
| `0x0810b3b0` L8017 | `PTR_SOUNDCNT_X_0810b3b0` | `0x04000084` | REF | `lit_soundcnt_x_b3b0` | `SOUNDCNT_X` |
| `0x0810b3b4` L8019 | `DAT_0810b3b4` | `0x030055c0` | REF | `lit_sound_fifo_dma_buffer_b3b4` | `gSoundFifoDmaBuffer` |
| `0x0810b3b8` L8021 | `DAT_0810b3b8` | `0x030055bc` | REF | `lit_sound_dma_prime_sink_b3b8` | `gSoundDmaPrimeSink` |
| `0x0810b3bc` L8023 | `DAT_0810b3bc` | `0x84400004` | EQ 新增 | `lit_sound_dma_prime_copy_control_b3bc` | `SOUND_DMA_PRIME_COPY_CONTROL` |
| `0x0810b3c0` L8025 | `PTR_DMA1CNT_H_0810b3c0` | `0x040000c6` | REF | `lit_dma1_cnt_h_b3c0` | `DMA1CNT_H` |
| `0x0810b3c4` L8027 | `PTR_DMA2CNT_H_0810b3c4` | `0x040000d2` | REF | `lit_dma2_cnt_h_b3c4` | `DMA2CNT_H` |
| `0x0810b3c8` L8029 | `PTR_DMA1CNT_L_0810b3c8` | `0x040000c4` | REF | `lit_dma1_cnt_l_b3c8` | `DMA1CNT_L` |
| `0x0810b3cc` L8031 | `DAT_0810b3cc` | `0x03004c0c` | REF | `lit_sound_mixer_arm_image_b3cc` | `gSoundMixerArmImage` |
| `0x0810b3d0` L8033 | `DAT_0810b3d0` | `0x030050cc` | REF | `lit_sound_engine_state_b3d0` | `gSoundEngineState` |
| `0x0810b3d4` L8035 | `DAT_0810b3d4` | `0x0000038a` | EQ 新增 | `lit_sound_engine_timer_rate_offset_b3d4` | `SOUND_ENGINE_TIMER_RATE_OFFSET` |
| `0x0810b3d8` L8037 | `DAT_0810b3d8` | `0x03005644` | REF | `lit_sound_mixer_control_b3d8` | `gSoundMixerControl` |
| `0x0810b3dc` L8039 | `DAT_0810b3dc` | `0x03005608` | REF | `lit_sound_freq_slots_b3dc` | `gSoundFreqSlots` |
| `0x0810b47c` L8134 | `DWORD_0810b47c` | `0x040000bc` | REF | `lit_dma1_sad_b47c` | `DMA1SAD` |
| `0x0810b480` L8136 | `DWORD_0810b480` | `0x030055c0` | REF | `lit_sound_fifo_dma_buffer_b480` | `gSoundFifoDmaBuffer` |
| `0x0810b484` L8138 | `DWORD_0810b484` | `0x030055bc` | REF | `lit_sound_dma_prime_sink_b484` | `gSoundDmaPrimeSink` |
| `0x0810b488` L8140 | `DWORD_0810b488` | `0x84400004` | EQ 新增 | `lit_sound_dma_prime_copy_control_b488` | `SOUND_DMA_PRIME_COPY_CONTROL` |
| `0x0810b48c` L8142 | `DWORD_0810b48c` | `0x040000c6` | REF | `lit_dma1_cnt_h_b48c` | `DMA1CNT_H` |
| `0x0810b490` L8144 | `DWORD_0810b490` | `0x040000d2` | REF | `lit_dma2_cnt_h_b490` | `DMA2CNT_H` |
| `0x0810b494` L8146 | `DWORD_0810b494` | `0x040000c4` | REF | `lit_dma1_cnt_l_b494` | `DMA1CNT_L` |
| `0x0810b498` L8148 | `DWORD_0810b498` | `0x04000200` | REF | `lit_ie_b498` | `IE` |
| `0x0810b49c` L8150 | `DWORD_0810b49c` | `0x0000fdf7` | EQ 新增 | `lit_ie_timer0_dma1_clear_mask_b49c` | `IE_TIMER0_DMA1_CLEAR_MASK` |
| `0x0810b4a0` L8152 | `DWORD_0810b4a0` | `0x04000082` | REF | `lit_soundcnt_h_b4a0` | `SOUNDCNT_H` |
| `0x0810b4a4` L8154 | `DWORD_0810b4a4` | `0x04000080` | REF | `lit_soundcnt_l_b4a4` | `SOUNDCNT_L` |

### 新增 constants 与全局

查 `constants/*.inc` 和 `include/*.inc` 后复用已定义的视图、字体、VRAM、OAM、场景阶段掩码和 I/O 寄存器。ATK/DEF 哨兵复用 `constants/card_info.inc` L2253 的 `CARD_STAT_VALUE_MISSING`。`SOUNDBIAS_PWM_CLEAR_MASK` 清 SOUNDBIAS 位 14、15，现有 0x3fff 常量对应不同寄存器和字段。

| 文件 | 新符号 | 原值 | 证据 |
|---|---|---|---|
| `constants/card_list.inc` | `CARD_LIST_STATS_POPUP_Y_OFFSET` | `0x0000ffe3` | 统计浮窗相对 Y 偏移（有符号半字 -29）。 |
| `constants/gba_io.inc` | `DMA3_COPY_8_HALFWORDS` | `0x80000008` | DMA3 立即递增复制 8 个半字。 |
| `constants/gba_io.inc` | `SOUND_DMA3_MIXER_ARM_COPY_CONTROL` | `0x84000130` | DMA3 立即递增复制混音器 ARM 镜像 0x130 个字。 |
| `constants/iwram.inc` | `SOUND_ENGINE_DMA_ROUTE_FLAG_CLEAR` | `0x0000ffef` | 清声音引擎 +0x364 半字 bit 4 的路由标记。 |
| `constants/gba_io.inc` | `SOUNDCNT_H_FIFO_ROUTE_CLEAR_MASK` | `0xffffccff` | 清 Direct Sound FIFO A/B 左右输出路由四个位。 |
| `constants/iwram.inc` | `SOUND_ENGINE_TIMER_RATE_OFFSET` | `0x0000038a` | gSoundEngineState 的 Timer 0 速率索引字节偏移。 |
| `constants/gba_io.inc` | `IE_TIMER0_DMA1_CLEAR_MASK` | `0x0000fdf7` | IE 清 Timer 0 与 DMA1 中断许可（位 3、9）。 |
| `constants/gba_io.inc` | `SOUND_DMA_PRIME_COPY_CONTROL` | `0x84400004` | 声音 FIFO DMA 启动前立即递增读取四个字，目标固定。 |
| `constants/gba_io.inc` | `SOUND_FIFO_A_DMA_CONTROL` | `0xf6000004` | FIFO A DMA1 特殊时序、重复、32 位、启用及中断。 |
| `constants/gba_io.inc` | `SOUND_FIFO_B_DMA_CONTROL` | `0xb6000004` | FIFO B DMA2 特殊时序、重复、32 位、启用。 |
| `constants/gba_io.inc` | `SOUNDCNT_L_ENGINE_INIT` | `0x0000bb77` | 声音引擎初始化的 PSG 音量与输出路由。 |
| `constants/gba_io.inc` | `SOUNDCNT_H_ENGINE_INIT` | `0x0000a90e` | 声音引擎初始化的 Direct Sound 配置与 PSG 混音比例。 |
| `constants/gba_io.inc` | `SOUNDBIAS_PWM_CLEAR_MASK` | `0x00003fff` | 保留 SOUNDBIAS 低 14 位，清 PWM 采样模式位。 |
| `constants/iwram.inc` | `gSoundDmaSourceSlots` | `0x0300546c` | 12 个 DMA 源记录，步长 0x1c。 |
| `constants/iwram.inc` | `gSoundFifoDmaBuffer` | `0x030055c0` | FIFO DMA 两段连续源缓冲，每段 0x20 字节。 |
| `constants/iwram.inc` | `gSoundDmaResetData` | `0x03005648` | DMA3 复制 8 个半字的声音重置数据目标。 |
| `constants/iwram.inc` | `gSoundMixerArmImage` | `0x03004c0c` | DMA3 装载的 ARM 混音镜像入口。 |
| `constants/iwram.inc` | `gSoundEngineState` | `0x030050cc` | IWRAM 声音引擎状态，+0x364 控制半字。 |
| `constants/iwram.inc` | `gSoundFreqSlots` | `0x03005608` | 三个频率槽，步长 0x14。 |
| `constants/iwram.inc` | `gSoundDmaPrimeSink` | `0x030055bc` | 声音 DMA1/2 启动前的固定写入目标。 |
| `constants/iwram.inc` | `gSoundMixerControl` | `0x03005644` | 声音混音控制字，初始化频率槽前清零。 |

### FUNC_RENAME

| 地址 | 旧名 | 新名 | 入边 | 语义证据 |
|---|---|---|---|---|
| `0x0810a52c` | `render_card_stats_panel` | `prepare_card_list_stats_panel` | 1 BL（`080ff938`） | 准备统计面板的 tile、数字、图标和显示标志。每帧绘制由 `0810a22c` 处理。 |
| `0x0810a8c0` | `clear_card_stats_render_flags` | `clear_card_list_message_and_stats_flags` | 5 BL（`080ff1b4/4fe/91c/954/98e`） | 清 `gCardListView+0x1f` 的消息框和统计面板位（位 0、1）。 |
| `0x0810a8d4` | `set_card_stats_sprite_position` | `set_card_list_stats_panel_position` | 1 BL（`080ff134`） | 写 `gCardListView+0x34/+0x36` 面板坐标，等价于 `081081a0`。 |
| `0x0810a8e4` | `copy_card_icon_tiles_to_vram` | `build_card_list_stats_and_sort_popup_frame_obj_tiles` | 2 BL（`08107e60`、`0810a716`） | 和 `081099f0` 相同的浮窗框 tile 构造，两个调用分别来自排序键与统计浮窗。 |
| `0x0810ab90` | `render_card_type_icon_oam` | `draw_card_list_stats_popup_frame` | 1 BL（`0810a268`） | 写左、右、中三种边框精灵，图标由调用者绘制。 |
| `0x0810ad20` | `tick_card_list_hub_by_bg0cnt` | `tick_card_list_main_page` | 0，BL/B/指针扫描为 ZERO | 索引打包场景步骤半字，调用四项表，以空项为完成条件。 |
| `0x0810aeb4` | `init_puzzle_card_list_display` | `finish_card_list_main_page_and_save_deck` | 1 BL（`0802a8c4`）+ 1 Thumb 项（`09e61170`） | 第 2 步调用退出清理、恢复显示并按退出码保存卡组。 |
| `0x0810af00` | `tick_card_list_scene_frame_with_bg0cnt` | `tick_card_list_main_page_frame` | 1 BL（`0802a864`）+ 1 Thumb 项（`09e6116c`） | 第 1 步执行当前页输入与绘制并更新步骤。 |
| `0x0810b10c` | `configure_sound_dma_channel` | `set_direct_sound_stereo_routing` | 1 BL（`0810b2b4`） | 修改 Direct Sound FIFO A/B 左右输出路由，保留并返回先前状态位。 |

同步点包括 `asm/01_vija_scene_text.s` L28694/28744 的直接调用，`asm/22_cardlist_scene.s` L19574 与 `asm/23_sound_cardlist_libc.s` L3113 的出口桩 plate，以及 F22/F23 其余按名引用。ROM 指针表的三个 Thumb 项逐项按 +1 核对。

### PLATE (R5)

本段 20 份全量替换。Ghidra plate 和逐槽 EOL 均为 ASCII，完整 EOL 字段见计划。段外按上述改名记号同步。

- `0x0810a52c` Prepare the stats popup for catalog row r0. When gCardListState + 0x16 bit 4 is set, collect set status flags in card_attr_order_table order, putting the selected filter flag first when present. When (options & 5) == 5 and the card class is outside 0x16..0x17, write the ATK and DEF digits at gCardListView + 0x5a..0x61 and set +0x1f bit 2. Clear that bit otherwise. Build the shared popup frame tiles. When (options & 9) == 9, load the type and attribute icons, with special cases for classes 0x15..0x17. Append the status icons. Return 0 when (options & 5) != 5 and no icons were loaded. Otherwise store icon count at +0x4e and the catalog row at +0x50, clear scrolling fields +0x56 and +0x58, set +0x1f bit 1 and +0x1e bit 6, and return 1.
- `0x0810a8c0` Clear message box and stats panel enable bits 0 and 1 of gCardListView + 0x1f before switching the active card list panel.
- `0x0810a8d4` Store r0 and r1 as halfwords at gCardListView + 0x34 and +0x36, the shared panel X and Y coordinates. Leaf variant of set_card_list_panel_position, called by the card list frame tail.
- `0x0810a8e4` Build shared frame tiles for the stats and scrollbar sort key popups. Clear a 4 by 4 OBJ tile area, copy 3 by 3 card_list_window_frame_tiles, then replicate the middle column into each of four fill columns for four rows, with 0x400 bytes between rows. The instruction sequence matches build_card_list_popup_frame_obj_tiles.
- `0x0810a944` Return 0 if gCardListView + 0x1f bit 1 is clear. Clear 0x800 bytes each of the name tilemap and glyph tiles. Set up the line buffer and clear gFontJpCtx + 8 bit 1. Read the catalog row at gCardListView + 0x50. Use get_encoded_card_name when option bit 1 is set and the language is 0, or get_localized_card_name otherwise. Truncate to 50 bytes. When (gCardListState + 0x16 & 5) == 5, store the truncated length at +0x52 and the visible byte count at +0x54, capped by 40 and twice trunc((204 or 226 - 14 * icon count) / 10), using 204 when gCardListView + 0x1f bit 2 is set, 226 otherwise. Render and commit the name glyphs. In other modes clear both lengths. Compute panel width and clamp its X offset (+0x4a); set Y offset (+0x4c) to -29. Fill two name tilemap rows with palette 9 tiles 0xc0..0xff and return 1.
- `0x0810ab90` Draw the stats popup frame while gCardListView + 0x1f bit 1 is set. Width = 5 * visible name bytes (+0x54) + 14 * icon count (+0x4e), plus 22 when bit 2 is set, minus 8 when (gCardListState + 0x16 & 5) != 5. Draw the 8-by-32-pixel end pieces at X = +0x34 + +0x4a - 8 and X plus width plus 8, with Y = +0x36 + +0x4c - 5. Fill between them with 8-, 16- or 32-pixel strips and return 1. Return 0 when the panel is hidden.
- `0x0810ad20` Use bits 6..13 of the halfword gPrng + 0x204 to index card_list_main_page_step_fns. Return 1 for a null entry. Invoke a non-null callback and return 0. If its return is nonzero, clear bits 14..21 of the word at +0x204, bits 6..13 of the halfword at +0x206, bits 6..7 of the byte at +0x207 and bits 0..5 of the byte at +0x208. These writes retain the selected step. Static call and pointer scans find no incoming reference to this dispatcher.
- `0x0810ad98` Step 0 of card_list_main_page_step_fns. Clear 0x80 bytes of gCardListView. If gPrng + 0x244 bit 0 is clear, clear CARD_LIST_STATE_SIZE bytes of gCardListState, set mode and section to 1, copy the frame counter to +0x14, and copy saved options bits 0..4 to +0x16 while setting bit 5. Reset OBJ state with gVijaState and install gCardListFontBuf. If the same flag is clear, load_card_list_from_iwram_deck_record. Call reset_card_list_scene_state, card_list_screen_init, reset_card_list_cursor_pulse, return_one_card_list_main_stub and return_one_card_list_scene_stub. Clear gPrng + 0x244 bit 0, set_channel_if_changed(6), select step 1 and return 1.
- `0x0810aeb4` Step 2 of card_list_main_page_step_fns. Call return_one_card_list_exit_first_stub, return_one_card_list_exit_second_stub, return_one_card_list_stub and init_card_list_display_and_objs. Call save_card_list_to_iwram_deck_record with (gCardListState + 2 exit code != 1). Select step 3 and return 1.
- `0x0810af00` Step 1 of card_list_main_page_step_fns. Call tick_card_list_input_and_render, draw_card_list_cursor_sprites, return_one_scene_card_list and return_one_card_list_oam_stub. Return 0 if the first call returns 0. Otherwise select step 2 and return 1.
- `0x0810af40` Clear +0xc (halfword) and +0xe (byte) of all 12 gSoundDmaSourceSlots records at stride 0x1c, then clear 0x40 bytes of gSoundFifoDmaBuffer. Use DMA3 to copy 8 halfwords from sound_dma_reset_data to gSoundDmaResetData and 0x130 words from sound_mixer_arm_image to gSoundMixerArmImage. Both transfers increment source and destination, start immediately and wait for DMA3 enable to clear.
- `0x0810afd4` Write a 16-byte channel 3 wave pattern to WAVE_RAM. Write zeros for slot r2 == 0. Otherwise read the pattern at 16 * (16 * instrument + slot); instrument r1 bit 7 selects sound_wave_pattern_bank_alt and selects the index from bits 0..6, with sound_wave_pattern_bank used when bit 7 is clear. Toggle sound state r0 + 0x364 bit 9 and write SOUND3CNT_L with bit 7 and the new bank bit at bit 6.
- `0x0810b060` Initialize gSoundEngineState: clear halfword +0x364; set halfwords +0x366 and +0x368 to 0xffff. Clear byte +0x37e, set bytes +0x37f, +0x380, +0x381 and +0x389 to 0x10, set word +0x18 to -1 and clear words +0x1c and +0x20. Clear byte +0x14 of the 16 records starting at +0x24 at stride 0x20. Clear word +0 and byte +0x1f of eight records from +0x33c down to +0x224 at stride 0x28. Write a zero wave pattern, write 0x8000 to SOUND3CNT_X, and initialize the sound DMA transfer buffers.
- `0x0810b10c` Set Direct Sound routing from r0 and return the former value of gSoundEngineState + 0x364 bit 4 as 0 or 1. For r0 == 0, OR 0x3300 into SOUNDCNT_H to route both FIFOs to both sides and clear state bit 4. Otherwise keep SOUNDCNT_H bits under mask 0xccff, set 0x2100 to route FIFO A to the right and FIFO B to the left, and set state bit 4.
- `0x0810b16c` Clamp an unsigned rate index above 4 to 0 and store it at gSoundEngineState + 0x38a. Clear the combined Timer 0 register, then load sound_timer0_reload_values[index] with bit 23 set to start Timer 0. For each of the three gSoundFreqSlots records, write 2 * ((slot[9] * sound_timer_rate_q12_scales[index]) >> 12) to byte +8.
- `0x0810b1d0` Clear IE Timer 0 and DMA1 bits. Prime DMA1 and DMA2 with four words each from gSoundFifoDmaBuffer and +0x20 to the fixed gSoundDmaPrimeSink. Clear DMA1 control, enable sound, initialize PSG and Direct Sound registers, and reset the sound engine state. Zero FIFO A and B with eight word writes each. Configure DMA1 to feed FIFO_A with IRQ and DMA2 to feed FIFO_B. Set IE DMA1, set_sound_timer_rate using state byte +0x38a, set SOUNDCNT_L to 0xbb77 and SOUNDCNT_H to 0xa90e, then call set_direct_sound_stereo_routing(1).
- `0x0810b310` Preserve the low 14 bits of SOUNDBIAS and set bit 14. Write 0 to SOUNDCNT_X. Prime DMA1 and DMA2 with four words each from gSoundFifoDmaBuffer and +0x20 to gSoundDmaPrimeSink, then clear DMA1 control. Store gSoundMixerArmImage at *r0 when r0 is non-null. Clear the Timer 0 rate index and gSoundMixerControl. Initialize three gSoundFreqSlots records with byte +9 and +0x11 set to 0x7f and selected other fields zero. Call init_sound_hardware_full.
- `0x0810b3e0` Call init_sound_engine_hardware with r0 as the optional output pointer for the IWRAM mixer. Then call init_freq_slot_buf_large with r2 as the buffer base for the 0x4000-byte clear.
- `0x0810b3f4` Call init_sound_engine_hardware with r0 as the optional output pointer for the IWRAM mixer. Then call init_freq_slot_buf_small with r2 as the buffer base for the 0x2000-byte clear.
- `0x0810b408` Reset the sound engine state. Prime DMA1 and DMA2 with four words each from gSoundFifoDmaBuffer and +0x20 to gSoundDmaPrimeSink. Write zero words at DMA1CNT_L and TM0CNT_L. Clear IE Timer 0 and DMA1 bits. Write 0x8800 to SOUNDCNT_H, clear SOUNDCNT_L and SOUNDCNT_X, and call set_freq_slot_note_byte for slots 0 and 1 with zero note and mode.

## carve 计划 (R7)

- `[0x09e4f204,0x09e4f284)`，128 B。保留 `card_attr_order_table`，用 32 项 u32 结构化，值为 `21, 22, 23, 24, 26, 18, 25, 3, 4, 5, 27, 6, 7, 11, 10, 8, 9, 28, 29, 12, 13, 20, 2, 16, 14, 15, 0, 1, 30, 31, 19, 17`。两处对齐 raw 引用为 `0801e284` 和 `0810a66c`。从 `[0x09e4f284,0x09e4f348)` 接续 ROM 原区间。尾部四张排序表已有其他段的消费者记录，未纳入这 32 项。
- `[0x09e61168,0x09e61178)`，16 B。建立 `card_list_main_page_step_fns`，依次写 `.word init_card_list_main_scene + 1`（`0810ad99`）、`.word tick_card_list_main_page_frame + 1`（`0810af01`）、`.word finish_card_list_main_page_and_save_deck + 1`（`0810aeb5`）、`.word 0`。全 ROM 每 2 B 对齐的 raw/Thumb 扫描命中表头的唯一入引用为 `0810ad78`，三个回调各有一处表指针。紧随的 `[0x09e61178,0x09e6118c)` 属文件系统主结构，被 `08015084` 单独引用。
- 其他 ROM 目标均为已有结构或已解码数据单元，接入标签。ARM 混音镜像开头 `0810df38` 和 F24 声音表的位置跨后续段，按地址序保留后续落地边界。

## disasm 计划 (R4) 与 §5.1

段内均无。对 `0810df38` 的 ARM 镜像只建立源标签供本段 DMA3 消费者引用。F23-Seg-7/8 核对范围 `[0x0810df38,0x0810e3f8)` 的代码、字面量与边界。Timer 0 的五项 reload 表始于 `084c7634`，后四项跨 F24 导出边界进入 `asm/rom.s` 的 incbin；到 F24 末段时一并结构化。五项 Q12 倍率表位于 `084c7568`、均为 16 位。

## 消费者证据 (R6)

- **统计图标和面板（高）**。 `asm/23_sound_cardlist_libc.s` L6018..6060 将当前筛选旗标优先放入候选列表，遍历 32 个旗标并筛选模式。L6071..6237 处理 22 B 卡片记录的 ATK/DEF 和显示条件，L6240..6382 把图标 sheet 9..12 的 4×2 tile 拷入 OBJ tile，从 L6411..6436 确认 `+0x4e` 图标计数、`+0x50` 卡目录号和清零的 `+0x56/+0x58` 滚动字段。F23-Seg-3 的 `0810a22c` 是 OAM/滚动的消费者。框的 3×3 tile 与旧段共用已核图像，未新增素材。
- **名字长度和框（高）**。 同文件 L6530..6642 证实名字选择由选项和语言共同决定。L6654..6708 写 `+0x52`（最多 50 的字节数）和 `+0x54`（按图标数缩短且最多 40 的可见字节数）。L6717..6816 形成 `+0x4a/+0x4c` 布局和两行 tilemap。L6852..7032 以这组字段生成左、右和填充精灵。 `0810a8e4` 与 `081099f0` 逐条比较确认复用同一帧素材和 VRAM 三常量。
- **主卡表三步（高）**。 同文件 L7057..7117 从 `gPrng+0x204` 半字位 13:6 查四项表。非空回调返回时 dispatcher 返回 0，空回调返回 1。L7132..7263 只在 bit 0 未置位时重建卡表状态，载入保存选项，复位阶段标志；L7273..7300 从 `gCardListState+2` 取退出码，按其是否为 1 保存记录；L7314..7334 将每帧结果推进到第 2 步。 `zero_fill_by_halfword` 的长度单位为字节，见 `asm/21_font_title_scene.s` L1723 起。
- **DMA 复制与 ARM 镜像（高）**。 同文件 L7358..7438 的两套 DMA3 寄存器赋值、宽度和等待循环直接证明从 ROM 复制 16 与 0x4c0 B。 `0810df38` 为 ARM 压栈指令，L7977..7980 允许调用者取得对应 IWRAM 入口。L7772..7885 分开设置 IWRAM 预传送与后续 FIFO DMA，DMA1 的 FIFO 模式带中断，DMA2 的 FIFO 模式无中断。 `030055bc` 是两次预传送的固定目标，DMA2 的预传送源地址由前者加 `0x20`。
- **声音波形、路由与定时器（高）**。 同文件 L7450..7524 写每 bank 16 字节并翻转 bank 标记。L7635..7686 的立即数经过左移 6，值为 `0x3300/0x2100`，作用在 SOUNDCNT_H 的 A/B 左右路由位，状态 bit 4 设置为输入是否非零。L7699..7750 以 `0x00800000` 启动 Timer 0，三个槽从 `+9` 读值，经 Q12 缩放并乘 2 写 `+8`。
- **偏移命名边界（高）**。 同文件 L7560..7576 证明 `+0x366/+0x37e/+0x37f` 的重置写入和邻接字段；三个偏移保持原值，在槽名与 EOL 描述写入而不赋予额外业务语义。 `0810b0fc` 的 0xffff 属声音重置，不复用卡片显示哨兵。 `gCardListView+0x4a` 表达式由 L6730..6740 的写入和 L6930..6933 的读取证实。

## 跟进

本段关闭 `0810ad98` 旧 plate、`0810aeb4` 出口误名、`0810a8d4` 坐标函数及 `0810a8e4` 浮窗框函数误名，确认 `+0x4e/+0x52/+0x54/+0x56/+0x58`。跨模块的 `gPuzzleCursorState` 命名及 `gPrng+0x244` bit 2 消费者仍由既有待办跟踪。F21 定义的 `gSoundEngineStatePtr`（`0x03000020`）在 `asm/21_font_title_scene.s` L1546/1600 传给 `init_sound_engine_with_large_buf`，实际接收 `gSoundMixerArmImage`，请在后续跨模块 R5 核对时同步其生产者、消费者和符号定义。

## 求助

本段无。
