# Refine Proposal: F23-Seg-6  [0x0810c6a6..0x0810d524)

模块 `asm/23_sound_cardlist_libc.s` L10566..12872。机器可读计划为 `output/ghidra-runs/F23-Seg-6/plan.json`。范围延续 F23-Seg-5 至下一段函数入口。

## 段测绘

39 个入口，128 个池槽（79 DAT、36 DWORD、13 PTR），54 种原值。按区间重跑 `ref_scan.py scan` 为 `blocks=0 REFERENCED=0 NEEDS_REVIEW=0 ZERO=0`。段内无 `ROM_INCBIN`、`.byte` 或跳转表项。

| 入口 | 原名 | 本段落地名 |
|---|---|---|
| `0x0810c6a6` | `tick_sound_all_channels` | 保留 |
| `0x0810ca20` | `restore_sound_engine_high_regs` | 保留 |
| `0x0810ca38` | `tick_sound_engine_dma_volume` | `tick_sound_engine_and_update_dma_statistics` |
| `0x0810ca9c` | `find_min_active_channel_priority` | `find_min_active_sound_sequence_gain` |
| `0x0810cad0` | `allocate_sound_channel_slot` | `allocate_sound_request_channels` |
| `0x0810cda0` | `start_sound_channel_playback` | 保留 |
| `0x0810ce9e` | `advance_sound_channel_loop_phase` | `commit_sound_sequence_start` |
| `0x0810cf10` | `init_sound_channel_entry` | 保留 |
| `0x0810cf54` | `reset_sound_channel_entry` | 保留 |
| `0x0810cf60` | `init_sound_channel_entry_trampoline` | 保留 |
| `0x0810cf6c` | `check_sound_channel_id_match` | 保留 |
| `0x0810cfa8` | `reset_sound_channel_if_mismatch` | 保留 |
| `0x0810cfe4` | `init_sound_channel_with_source` | 保留 |
| `0x0810d008` | `init_sound_channel_with_data` | 保留 |
| `0x0810d020` | `init_sound_channel_full` | 保留 |
| `0x0810d04c` | `read_channel_position_if_active` | `set_sound_fade_target_and_get_active_id` |
| `0x0810d0a4` | `write_sound_engine_request` | 保留 |
| `0x0810d0c0` | `set_sound_engine_request_with_flag` | 保留 |
| `0x0810d0f4` | `clear_sound_engine_request_flag` | 保留 |
| `0x0810d128` | `check_sound_channel_bytes_equal` | `check_sound_fade_target_reached` |
| `0x0810d150` | `init_sprite_entry_by_id` | `stage_sound_request` |
| `0x0810d1fc` | `init_sprite_entry_with_engine_ptr` | `stage_sound_request_with_stream_override` |
| `0x0810d214` | `set_sound_channel_vol_id` | `set_sound_slot2_note_and_level` |
| `0x0810d23c` | `init_sprite_channel_entry` | `stage_and_allocate_sound_request` |
| `0x0810d24c` | `init_sprite_entry_if_lower_priority` | `stage_sound_request_if_priority_at_least_pending` |
| `0x0810d2a0` | `init_sprite_entry_with_type` | `stage_sound_request_with_gain` |
| `0x0810d2c0` | `init_sprite_entry_with_type_and_offset` | `stage_sound_request_with_gain_and_pitch` |
| `0x0810d2ec` | `set_channel_slide_range` | 保留 |
| `0x0810d318` | `update_channel_freq_by_entity` | `set_sound_channel_pitch_slide_by_id` |
| `0x0810d370` | `init_sprite_entry_with_pan_mode` | `stage_sound_request_with_mode` |
| `0x0810d390` | `init_sprite_entry_with_type_and_pan` | `stage_sound_request_with_mode_and_gain` |
| `0x0810d3bc` | `set_channel_volume_and_pan_bytes` | `set_sound_request_stereo_gains` |
| `0x0810d404` | `init_sprite_entry_with_volume` | `stage_sound_request_with_balance` |
| `0x0810d418` | `init_sprite_entry_with_type_and_volume` | `stage_sound_request_with_gain_and_balance` |
| `0x0810d42c` | `init_sprite_entry_with_type_pan_and_volume` | `stage_sound_request_with_gain_mode_and_balance` |
| `0x0810d460` | `allocate_sound_channel_with_pan` | `allocate_sound_request_channels_with_mode` |
| `0x0810d47c` | `mark_active_channel_entries_by_id` | `request_sound_channels_stop_by_id` |
| `0x0810d4b4` | `mark_indexed_channel_entry_by_id` | `request_indexed_sound_channel_stop_by_id` |
| `0x0810d4f4` | `find_free_channel_slot_id` | `find_first_active_sound_channel_id` |

## 数据块分类 (Rule 2/3)

区间内无原始块，无 §5.1 新项。区间外两张分配模式表由本段消费者直接定界，见 R7。F24 中已分界的声音数据先接通符号，后续在其所属范围分析其完整边界。

## 符号化计划 (R1/R2/R3)

65 个 EQ、57 个 REF、6 个 KEEP。62 个源表达式钉住（57 个 REF 及 5 个等址算式），1 个 slot 2 音符哨兵保留字面值。复用 Seg-4 的引擎、DMA 和波形符号，复用 Seg-5 的主、次级增益、淡变、活动掩码、序列 ID、slot 2 音符及基础结构。(0x0810c7a4/a8/ac/b0) 均由 Seg-5 主引擎已分析的代码读出，到本段按实际池槽地址更新。

### 共享输出、PSG、DMA 和分配器 (0x0810c6a6..0x0810cda0)

| 池槽及行号 | 原自动名 | 原值 | 计划 | 新槽名 | 源表达式 |
|---|---|---|---|---|---|
| `0x0810c7a4` L10690 | `DAT_0810c7a4` | `0x0000039e` | EQ 复用 | `lit_sound_engine_primary_gain_offset_c7a4` | `SOUND_ENGINE_PRIMARY_GAIN_OFFSET` |
| `0x0810c7a8` L10692 | `DAT_0810c7a8` | `0x0000037f` | EQ 复用 | `lit_sound_engine_fade_level_byte_offset_c7a8` | `SOUND_ENGINE_FADE_LEVEL_BYTE_OFFSET` |
| `0x0810c7ac` L10694 | `DAT_0810c7ac` | `0x00000385` | EQ 复用 | `lit_sound_engine_prev_fade_level_offset_c7ac` | `SOUND_ENGINE_PREV_FADE_LEVEL_OFFSET` |
| `0x0810c7b0` L10696 | `DAT_0810c7b0` | `0x0000039f` | EQ 复用 | `lit_sound_engine_prev_primary_gain_offset_c7b0` | `SOUND_ENGINE_PREV_PRIMARY_GAIN_OFFSET` |
| `0x0810c7b4` L10698 | `DAT_0810c7b4` | `0x00000382` | EQ 复用 | `lit_sound_engine_channel_activity_offset_c7b4` | `SOUND_ENGINE_CHANNEL_ACTIVITY_OFFSET` |
| `0x0810c7b8` L10700 | `DAT_0810c7b8` | `0x0000ffbf` | EQ 新增 | `lit_sound_engine_secondary_active_clear_mask_c7b8` | `SOUND_ENGINE_SECONDARY_ACTIVE_CLEAR_MASK` |
| `0x0810c7bc` L10702 | `DAT_0810c7bc` | `0x00000389` | EQ 复用 | `lit_sound_engine_sequence_gain_offset_c7bc` | `SOUND_ENGINE_SEQUENCE_GAIN_OFFSET` |
| `0x0810c7c0` L10704 | `DAT_0810c7c0` | `0x04000081` | KEEP | `lit_soundcnt_l_plus_1_c7c0` | `SOUNDCNT_L + 1` |
| `0x0810c804` L10741 | `DAT_0810c804` | `0x04000081` | KEEP | `lit_soundcnt_l_plus_1_c804` | `SOUNDCNT_L + 1` |
| `0x0810c808` L10743 | `DAT_0810c808` | `0x084c5928` | REF | `lit_sound_psg_pitch_settings_c808` | `sound_psg_pitch_settings` |
| `0x0810c80c` L10745 | `PTR_SOUND1CNT_H_0810c80c` | `0x04000062` | REF | `lit_sound1cnt_h_c80c` | `SOUND1CNT_H` |
| `0x0810c810` L10747 | `PTR_SOUND1CNT_X_0810c810` | `0x04000064` | REF | `lit_sound1cnt_x_c810` | `SOUND1CNT_X` |
| `0x0810c844` L10776 | `PTR_SOUND1CNT_X_0810c844` | `0x04000064` | REF | `lit_sound1cnt_x_c844` | `SOUND1CNT_X` |
| `0x0810c848` L10778 | `DAT_0810c848` | `0x000007ff` | EQ 新增 | `lit_sound_psg_frequency_mask_c848` | `SOUND_PSG_FREQUENCY_MASK` |
| `0x0810c84c` L10780 | `DAT_0810c84c` | `0x084c5928` | REF | `lit_sound_psg_pitch_settings_c84c` | `sound_psg_pitch_settings` |
| `0x0810c874` L10802 | `DAT_0810c874` | `0xffffbfff` | EQ 复用 | `lit_sound_sequence_pitch_bit14_clear_c874` | `SOUND_SEQUENCE_PITCH_BIT14_CLEAR` |
| `0x0810c878` L10804 | `PTR_SOUND2CNT_L_0810c878` | `0x04000068` | REF | `lit_sound2cnt_l_c878` | `SOUND2CNT_L` |
| `0x0810c87c` L10806 | `PTR_SOUND2CNT_H_0810c87c` | `0x0400006c` | REF | `lit_sound2cnt_h_c87c` | `SOUND2CNT_H` |
| `0x0810c8b0` L10834 | `PTR_SOUND2CNT_H_0810c8b0` | `0x0400006c` | REF | `lit_sound2cnt_h_c8b0` | `SOUND2CNT_H` |
| `0x0810c8b4` L10836 | `DAT_0810c8b4` | `0x000007ff` | EQ 新增 | `lit_sound_psg_frequency_mask_c8b4` | `SOUND_PSG_FREQUENCY_MASK` |
| `0x0810c8b8` L10838 | `DAT_0810c8b8` | `0x084c5928` | REF | `lit_sound_psg_pitch_settings_c8b8` | `sound_psg_pitch_settings` |
| `0x0810c8bc` L10840 | `PTR_SOUND3CNT_H_0810c8bc` | `0x04000072` | REF | `lit_sound3cnt_h_c8bc` | `SOUND3CNT_H` |
| `0x0810c910` L10884 | `PTR_SOUND3CNT_H_0810c910` | `0x04000072` | REF | `lit_sound3cnt_h_c910` | `SOUND3CNT_H` |
| `0x0810c914` L10886 | `PTR_SOUND3CNT_X_0810c914` | `0x04000074` | REF | `lit_sound3cnt_x_c914` | `SOUND3CNT_X` |
| `0x0810c918` L10888 | `DAT_0810c918` | `0x00000202` | EQ 新增 | `lit_sound_noise_direct_params_mask_c918` | `SOUND_NOISE_DIRECT_PARAMS_MASK` |
| `0x0810c91c` L10890 | `PTR_SOUND4CNT_L_0810c91c` | `0x04000078` | REF | `lit_sound4cnt_l_c91c` | `SOUND4CNT_L` |
| `0x0810c920` L10892 | `PTR_SOUND4CNT_H_0810c920` | `0x0400007c` | REF | `lit_sound4cnt_h_c920` | `SOUND4CNT_H` |
| `0x0810c924` L10894 | `DAT_0810c924` | `0x084bf110` | REF | `lit_sound_psg_noise_parameters_c924` | `sound_psg_noise_parameters` |
| `0x0810c978` L10939 | `PTR_SOUND4CNT_L_0810c978` | `0x04000078` | REF | `lit_sound4cnt_l_c978` | `SOUND4CNT_L` |
| `0x0810c97c` L10941 | `PTR_SOUND4CNT_H_0810c97c` | `0x0400007c` | REF | `lit_sound4cnt_h_c97c` | `SOUND4CNT_H` |
| `0x0810c980` L10943 | `DAT_0810c980` | `0x030055a0` | KEEP | `lit_sound_dma_source_slots_plus_0x134_c980` | `gSoundDmaSourceSlots + 0x134` |
| `0x0810c984` L10945 | `DAT_0810c984` | `0x00000fff` | EQ 新增 | `lit_sound_sample_id_mask_c984` | `SOUND_SAMPLE_ID_MASK` |
| `0x0810c988` L10947 | `DAT_0810c988` | `0x084bf128` | REF | `lit_sound_stereo_gain_by_level_c988` | `sound_stereo_gain_by_level` |
| `0x0810c9c4` L10978 | `DAT_0810c9c4` | `0x08114a90` | REF | `lit_sound_sample_pointer_table_alt_c9c4` | `sound_sample_pointer_table_alt` |
| `0x0810ca30` L11042 | `DAT_0810ca30` | `0x081d7ea0` | REF | `lit_sound_sample_pointer_table_ca30` | `sound_sample_pointer_table` |
| `0x0810ca34` L11044 | `DAT_0810ca34` | `0x084c4d28` | REF | `lit_sound_sample_pitch_q12_scales_ca34` | `sound_sample_pitch_q12_scales` |
| `0x0810ca94` L11095 | `DAT_0810ca94` | `0x030050cc` | REF | `lit_sound_engine_state_ca94` | `gSoundEngineState` |
| `0x0810ca98` L11097 | `DAT_0810ca98` | `0x030055c0` | REF | `lit_sound_fifo_dma_buffer_ca98` | `gSoundFifoDmaBuffer` |
| `0x0810cacc` L11135 | `DAT_0810cacc` | `0x03005408` | KEEP | `lit_sound_secondary_channel_slots_plus_0x118_cacc` | `gSoundSecondaryChannelSlots + 0x118` |
| `0x0810cb0c` L11181 | `DAT_0810cb0c` | `0x030050cc` | REF | `lit_sound_engine_state_cb0c` | `gSoundEngineState` |
| `0x0810cb10` L11183 | `DAT_0810cb10` | `0x00000fff` | EQ 新增 | `lit_sound_request_id_mask_cb10` | `SOUND_REQUEST_ID_MASK` |
| `0x0810cc64` L11365 | `DAT_0810cc64` | `0x00000fff` | EQ 新增 | `lit_sound_request_id_mask_cc64` | `SOUND_REQUEST_ID_MASK` |
| `0x0810cc68` L11367 | `DAT_0810cc68` | `0x081143a0` | REF | `lit_sound_wave_pattern_bank_alt_cc68` | `sound_wave_pattern_bank_alt` |
| `0x0810cc6c` L11369 | `DAT_0810cc6c` | `0x084c7657` | REF | `lit_sound_channel_mode_slot_order_last_cc6c` | `sound_channel_mode_slot_order + 7` |
| `0x0810cc70` L11371 | `DAT_0810cc70` | `0x084c7670` | REF | `lit_sound_channel_mode_command_map_cc70` | `sound_channel_mode_command_map` |
| `0x0810cc74` L11373 | `DAT_0810cc74` | `0x0000035b` | EQ 新增 | `lit_sound_engine_last_channel_flags_offset_cc74` | `SOUND_ENGINE_LAST_CHANNEL_FLAGS_OFFSET` |
| `0x0810cc78` L11375 | `DAT_0810cc78` | `0x00000387` | EQ 新增 | `lit_sound_request_gain_offset_cc78` | `SOUND_REQUEST_GAIN_OFFSET` |
| `0x0810cd88` L11519 | `DAT_0810cd88` | `0x00000387` | EQ 新增 | `lit_sound_request_gain_offset_cd88` | `SOUND_REQUEST_GAIN_OFFSET` |
| `0x0810cd8c` L11521 | `DAT_0810cd8c` | `0x00000fff` | EQ 新增 | `lit_sound_request_id_mask_cd8c` | `SOUND_REQUEST_ID_MASK` |
| `0x0810cd90` L11523 | `DAT_0810cd90` | `0x0000036e` | EQ 新增 | `lit_sound_request_base_pitch_offset_cd90` | `SOUND_REQUEST_BASE_PITCH_OFFSET` |
| `0x0810cd94` L11525 | `DAT_0810cd94` | `0x00000372` | EQ 新增 | `lit_sound_request_pitch_step_offset_cd94` | `SOUND_REQUEST_PITCH_STEP_OFFSET` |
| `0x0810cd98` L11527 | `DAT_0810cd98` | `0x0000effb` | EQ 新增 | `lit_sound_engine_allocation_flags_clear_mask_cd98` | `SOUND_ENGINE_ALLOCATION_FLAGS_CLEAR_MASK` |
| `0x0810cd9c` L11529 | `DAT_0810cd9c` | `0x0000ffff` | EQ 复用 | `lit_sound_channel_invalid_id_cd9c` | `SOUND_CHANNEL_INVALID_ID` |

### 主音序切换及淡变 (0x0810cda0..0x0810d150)

| 池槽及行号 | 原自动名 | 原值 | 计划 | 新槽名 | 源表达式 |
|---|---|---|---|---|---|
| `0x0810cdf4` L11590 | `DAT_0810cdf4` | `0x030050cc` | REF | `lit_sound_engine_state_cdf4` | `gSoundEngineState` |
| `0x0810cdf8` L11592 | `DAT_0810cdf8` | `0x00000366` | EQ 新增 | `lit_sound_engine_pending_sequence_id_offset_cdf8` | `SOUND_ENGINE_PENDING_SEQUENCE_ID_OFFSET` |
| `0x0810cdfc` L11594 | `DAT_0810cdfc` | `0x0000036a` | EQ 复用 | `lit_sound_engine_active_sequence_id_offset_cdfc` | `SOUND_ENGINE_ACTIVE_SEQUENCE_ID_OFFSET` |
| `0x0810ce00` L11596 | `DAT_0810ce00` | `0x0000037f` | EQ 复用 | `lit_sound_engine_fade_level_byte_offset_ce00` | `SOUND_ENGINE_FADE_LEVEL_BYTE_OFFSET` |
| `0x0810ce04` L11598 | `DAT_0810ce04` | `0x00000381` | EQ 复用 | `lit_sound_engine_fade_target_level_offset_ce04` | `SOUND_ENGINE_FADE_TARGET_LEVEL_OFFSET` |
| `0x0810ce24` L11615 | `DAT_0810ce24` | `0x00000386` | EQ 新增 | `lit_sound_sequence_initial_fade_step_offset_ce24` | `SOUND_SEQUENCE_INITIAL_FADE_STEP_OFFSET` |
| `0x0810ce28` L11617 | `DAT_0810ce28` | `0x0000037f` | EQ 复用 | `lit_sound_engine_fade_level_byte_offset_ce28` | `SOUND_ENGINE_FADE_LEVEL_BYTE_OFFSET` |
| `0x0810ce2c` L11619 | `DAT_0810ce2c` | `0x00000381` | EQ 复用 | `lit_sound_engine_fade_target_level_offset_ce2c` | `SOUND_ENGINE_FADE_TARGET_LEVEL_OFFSET` |
| `0x0810cef0` L11732 | `DAT_0810cef0` | `0x00000381` | EQ 复用 | `lit_sound_engine_fade_target_level_offset_cef0` | `SOUND_ENGINE_FADE_TARGET_LEVEL_OFFSET` |
| `0x0810cef4` L11734 | `DAT_0810cef4` | `0x0000037e` | EQ 复用 | `lit_sound_engine_fade_level_q8_offset_cef4` | `SOUND_ENGINE_FADE_LEVEL_Q8_OFFSET` |
| `0x0810cef8` L11736 | `DAT_0810cef8` | `0x00000366` | EQ 新增 | `lit_sound_engine_pending_sequence_id_offset_cef8` | `SOUND_ENGINE_PENDING_SEQUENCE_ID_OFFSET` |
| `0x0810cefc` L11738 | `DAT_0810cefc` | `0x0000ffff` | EQ 复用 | `lit_sound_channel_invalid_id_cefc` | `SOUND_CHANNEL_INVALID_ID` |
| `0x0810cf00` L11740 | `DAT_0810cf00` | `0x08194180` | REF | `lit_sound_sequence_set_records_cf00` | `sound_sequence_set_records` |
| `0x0810cf04` L11742 | `DAT_0810cf04` | `0x0000038b` | EQ 新增 | `lit_sound_sequence_source_channel_plus_one_offset_cf04` | `SOUND_SEQUENCE_SOURCE_CHANNEL_PLUS_ONE_OFFSET` |
| `0x0810cf08` L11744 | `DAT_0810cf08` | `0x00000376` | EQ 复用 | `lit_sound_engine_duration_scale_q8_offset_cf08` | `SOUND_ENGINE_DURATION_SCALE_Q8_OFFSET` |
| `0x0810cf0c` L11746 | `DAT_0810cf0c` | `0x0000afff` | EQ 新增 | `lit_sound_engine_sequence_start_flags_clear_mask_cf0c` | `SOUND_ENGINE_SEQUENCE_START_FLAGS_CLEAR_MASK` |
| `0x0810cf44` L11777 | `DAT_0810cf44` | `0x030050cc` | REF | `lit_sound_engine_state_cf44` | `gSoundEngineState` |
| `0x0810cf48` L11779 | `DAT_0810cf48` | `0x00000366` | EQ 新增 | `lit_sound_engine_pending_sequence_id_offset_cf48` | `SOUND_ENGINE_PENDING_SEQUENCE_ID_OFFSET` |
| `0x0810cf4c` L11781 | `DAT_0810cf4c` | `0x00000386` | EQ 新增 | `lit_sound_sequence_initial_fade_step_offset_cf4c` | `SOUND_SEQUENCE_INITIAL_FADE_STEP_OFFSET` |
| `0x0810cf50` L11783 | `DAT_0810cf50` | `0x0000038b` | EQ 新增 | `lit_sound_sequence_source_channel_plus_one_offset_cf50` | `SOUND_SEQUENCE_SOURCE_CHANNEL_PLUS_ONE_OFFSET` |
| `0x0810cf98` L11832 | `DWORD_0810cf98` | `0x030050cc` | REF | `lit_sound_engine_state_cf98` | `gSoundEngineState` |
| `0x0810cf9c` L11834 | `DWORD_0810cf9c` | `0x0000036a` | EQ 复用 | `lit_sound_engine_active_sequence_id_offset_cf9c` | `SOUND_ENGINE_ACTIVE_SEQUENCE_ID_OFFSET` |
| `0x0810cfd0` L11870 | `DWORD_0810cfd0` | `0x030050cc` | REF | `lit_sound_engine_state_cfd0` | `gSoundEngineState` |
| `0x0810cfd4` L11872 | `DWORD_0810cfd4` | `0x0000036a` | EQ 复用 | `lit_sound_engine_active_sequence_id_offset_cfd4` | `SOUND_ENGINE_ACTIVE_SEQUENCE_ID_OFFSET` |
| `0x0810d000` L11902 | `DWORD_0810d000` | `0x030050cc` | REF | `lit_sound_engine_state_d000` | `gSoundEngineState` |
| `0x0810d004` L11904 | `DWORD_0810d004` | `0x0000038b` | EQ 新增 | `lit_sound_sequence_source_channel_plus_one_offset_d004` | `SOUND_SEQUENCE_SOURCE_CHANNEL_PLUS_ONE_OFFSET` |
| `0x0810d01c` L11922 | `DWORD_0810d01c` | `0x030050cc` | REF | `lit_sound_engine_state_d01c` | `gSoundEngineState` |
| `0x0810d044` L11952 | `DWORD_0810d044` | `0x030050cc` | REF | `lit_sound_engine_state_d044` | `gSoundEngineState` |
| `0x0810d048` L11954 | `DWORD_0810d048` | `0x0000038b` | EQ 新增 | `lit_sound_sequence_source_channel_plus_one_offset_d048` | `SOUND_SEQUENCE_SOURCE_CHANNEL_PLUS_ONE_OFFSET` |
| `0x0810d08c` L12007 | `DWORD_0810d08c` | `0x030050cc` | REF | `lit_sound_engine_state_d08c` | `gSoundEngineState` |
| `0x0810d090` L12009 | `DWORD_0810d090` | `0x00000381` | EQ 复用 | `lit_sound_engine_fade_target_level_offset_d090` | `SOUND_ENGINE_FADE_TARGET_LEVEL_OFFSET` |
| `0x0810d094` L12011 | `DWORD_0810d094` | `0x0000036a` | EQ 复用 | `lit_sound_engine_active_sequence_id_offset_d094` | `SOUND_ENGINE_ACTIVE_SEQUENCE_ID_OFFSET` |
| `0x0810d0b8` L12034 | `DAT_0810d0b8` | `0x030050cc` | REF | `lit_sound_engine_state_d0b8` | `gSoundEngineState` |
| `0x0810d0bc` L12036 | `DAT_0810d0bc` | `0x00000381` | EQ 复用 | `lit_sound_engine_fade_target_level_offset_d0bc` | `SOUND_ENGINE_FADE_TARGET_LEVEL_OFFSET` |
| `0x0810d0ec` L12070 | `DAT_0810d0ec` | `0x030050cc` | REF | `lit_sound_engine_state_d0ec` | `gSoundEngineState` |
| `0x0810d0f0` L12072 | `DAT_0810d0f0` | `0x00000381` | EQ 复用 | `lit_sound_engine_fade_target_level_offset_d0f0` | `SOUND_ENGINE_FADE_TARGET_LEVEL_OFFSET` |
| `0x0810d11c` L12104 | `DAT_0810d11c` | `0x030050cc` | REF | `lit_sound_engine_state_d11c` | `gSoundEngineState` |
| `0x0810d120` L12106 | `DAT_0810d120` | `0x0000feff` | EQ 新增 | `lit_sound_engine_control_bit8_clear_mask_d120` | `SOUND_ENGINE_CONTROL_BIT8_CLEAR_MASK` |
| `0x0810d124` L12108 | `DAT_0810d124` | `0x00000381` | EQ 复用 | `lit_sound_engine_fade_target_level_offset_d124` | `SOUND_ENGINE_FADE_TARGET_LEVEL_OFFSET` |
| `0x0810d148` L12135 | `DAT_0810d148` | `0x030050cc` | REF | `lit_sound_engine_state_d148` | `gSoundEngineState` |
| `0x0810d14c` L12137 | `DAT_0810d14c` | `0x0000037f` | EQ 复用 | `lit_sound_engine_fade_level_byte_offset_d14c` | `SOUND_ENGINE_FADE_LEVEL_BYTE_OFFSET` |

### 次级请求和活动槽 (0x0810d150..0x0810d524)

| 池槽及行号 | 原自动名 | 原值 | 计划 | 新槽名 | 源表达式 |
|---|---|---|---|---|---|
| `0x0810d1e0` L12218 | `DAT_0810d1e0` | `0x030050cc` | REF | `lit_sound_engine_state_d1e0` | `gSoundEngineState` |
| `0x0810d1e4` L12220 | `DAT_0810d1e4` | `0x00000387` | EQ 新增 | `lit_sound_request_gain_offset_d1e4` | `SOUND_REQUEST_GAIN_OFFSET` |
| `0x0810d1e8` L12222 | `DAT_0810d1e8` | `0x0000036e` | EQ 新增 | `lit_sound_request_base_pitch_offset_d1e8` | `SOUND_REQUEST_BASE_PITCH_OFFSET` |
| `0x0810d1ec` L12224 | `DAT_0810d1ec` | `0x00000372` | EQ 新增 | `lit_sound_request_pitch_step_offset_d1ec` | `SOUND_REQUEST_PITCH_STEP_OFFSET` |
| `0x0810d1f0` L12226 | `DAT_0810d1f0` | `0x0000037a` | EQ 复用 | `lit_sound_engine_slot2_note_offset_d1f0` | `SOUND_ENGINE_SLOT2_NOTE_OFFSET` |
| `0x0810d1f4` L12228 | `DAT_0810d1f4` | `0x0000ffff` | KEEP | `lit_sound_slot2_note_sentinel_d1f4` | 原数值 |
| `0x0810d1f8` L12230 | `DAT_0810d1f8` | `0x00003f3f` | EQ 复用 | `lit_sound_stereo_gains_full_d1f8` | `SOUND_STEREO_GAINS_FULL` |
| `0x0810d210` L12248 | `DAT_0810d210` | `0x030050cc` | REF | `lit_sound_engine_state_d210` | `gSoundEngineState` |
| `0x0810d234` L12276 | `DAT_0810d234` | `0x030050cc` | REF | `lit_sound_engine_state_d234` | `gSoundEngineState` |
| `0x0810d238` L12278 | `DAT_0810d238` | `0x0000037a` | EQ 复用 | `lit_sound_engine_slot2_note_offset_d238` | `SOUND_ENGINE_SLOT2_NOTE_OFFSET` |
| `0x0810d294` L12345 | `DWORD_0810d294` | `0x030050cc` | REF | `lit_sound_engine_state_d294` | `gSoundEngineState` |
| `0x0810d298` L12347 | `DWORD_0810d298` | `0x00000fff` | EQ 新增 | `lit_sound_request_id_mask_d298` | `SOUND_REQUEST_ID_MASK` |
| `0x0810d29c` L12349 | `DWORD_0810d29c` | `0x081143a0` | REF | `lit_sound_wave_pattern_bank_alt_d29c` | `sound_wave_pattern_bank_alt` |
| `0x0810d2b8` L12376 | `DWORD_0810d2b8` | `0x030050cc` | REF | `lit_sound_engine_state_d2b8` | `gSoundEngineState` |
| `0x0810d2bc` L12378 | `DWORD_0810d2bc` | `0x00000387` | EQ 新增 | `lit_sound_request_gain_offset_d2bc` | `SOUND_REQUEST_GAIN_OFFSET` |
| `0x0810d2e0` L12411 | `DWORD_0810d2e0` | `0x030050cc` | REF | `lit_sound_engine_state_d2e0` | `gSoundEngineState` |
| `0x0810d2e4` L12413 | `DWORD_0810d2e4` | `0x00000387` | EQ 新增 | `lit_sound_request_gain_offset_d2e4` | `SOUND_REQUEST_GAIN_OFFSET` |
| `0x0810d2e8` L12415 | `DWORD_0810d2e8` | `0x0000036e` | EQ 新增 | `lit_sound_request_base_pitch_offset_d2e8` | `SOUND_REQUEST_BASE_PITCH_OFFSET` |
| `0x0810d310` L12449 | `DWORD_0810d310` | `0x030050cc` | REF | `lit_sound_engine_state_d310` | `gSoundEngineState` |
| `0x0810d314` L12451 | `DWORD_0810d314` | `0x00000372` | EQ 新增 | `lit_sound_request_pitch_step_offset_d314` | `SOUND_REQUEST_PITCH_STEP_OFFSET` |
| `0x0810d35c` L12501 | `DWORD_0810d35c` | `0x030052f0` | REF | `lit_sound_secondary_channel_slots_d35c` | `gSoundSecondaryChannelSlots` |
| `0x0810d38c` L12541 | `DWORD_0810d38c` | `0x030050cc` | REF | `lit_sound_engine_state_d38c` | `gSoundEngineState` |
| `0x0810d3b4` L12576 | `DWORD_0810d3b4` | `0x030050cc` | REF | `lit_sound_engine_state_d3b4` | `gSoundEngineState` |
| `0x0810d3b8` L12578 | `DWORD_0810d3b8` | `0x00000387` | EQ 新增 | `lit_sound_request_gain_offset_d3b8` | `SOUND_REQUEST_GAIN_OFFSET` |
| `0x0810d3d8` L12611 | `DWORD_0810d3d8` | `0x030050cc` | REF | `lit_sound_engine_state_d3d8` | `gSoundEngineState` |
| `0x0810d3dc` L12613 | `DWORD_0810d3dc` | `0x0000037d` | EQ 新增 | `lit_sound_request_stereo_gain_second_offset_d3dc` | `SOUND_REQUEST_STEREO_GAIN_SECOND_OFFSET` |
| `0x0810d3fc` L12631 | `DWORD_0810d3fc` | `0x030050cc` | REF | `lit_sound_engine_state_d3fc` | `gSoundEngineState` |
| `0x0810d400` L12633 | `DWORD_0810d400` | `0x0000037d` | EQ 新增 | `lit_sound_request_stereo_gain_second_offset_d400` | `SOUND_REQUEST_STEREO_GAIN_SECOND_OFFSET` |
| `0x0810d458` L12706 | `DWORD_0810d458` | `0x030050cc` | REF | `lit_sound_engine_state_d458` | `gSoundEngineState` |
| `0x0810d45c` L12708 | `DWORD_0810d45c` | `0x00000387` | EQ 新增 | `lit_sound_request_gain_offset_d45c` | `SOUND_REQUEST_GAIN_OFFSET` |
| `0x0810d478` L12732 | `DWORD_0810d478` | `0x030050cc` | REF | `lit_sound_engine_state_d478` | `gSoundEngineState` |
| `0x0810d4b0` L12779 | `DWORD_0810d4b0` | `0x030052f0` | REF | `lit_sound_secondary_channel_slots_d4b0` | `gSoundSecondaryChannelSlots` |
| `0x0810d4f0` L12830 | `DWORD_0810d4f0` | `0x03005390` | KEEP | `lit_sound_secondary_channel_slots_plus_0xa0_d4f0` | `gSoundSecondaryChannelSlots + 0xa0` |
| `0x0810d514` L12864 | `DWORD_0810d514` | `0x030052f0` | REF | `lit_sound_secondary_channel_slots_d514` | `gSoundSecondaryChannelSlots` |

### 新增常量和目标标签

现有 `SOUND_CHANNEL_INVALID_ID` 是有符号请求 ID 的通用 -1 哨兵，复用于 `0810cd9c/cefc`，source slot 2 的无音符值保留。样本 ID 及待分配请求 ID 的 `0xfff` 低位掩码对应不同数据字段，现有同值符号为 F23-Seg-5 音高限值及其他模块的卡片号或 tile 字段。其余现有同值符号核对：`0x7ff` 的区域低 11 位与 PSG 频率不同，`0x202` 的场景偏移与噪声更新标志不同，`0xffffbfff` 同一语音链路复用 `SOUND_SEQUENCE_PITCH_BIT14_CLEAR`。RAM 数组内部地址使用基址与偏移，避免三份冗余数组定义。

| 文件 | 新符号 | 值 | 消费者 |
|---|---|---|---|
| `constants/iwram.inc` | `SOUND_ENGINE_SECONDARY_ACTIVE_CLEAR_MASK` | `0x0000ffbf` | 清引擎控制字位 6，次级活动声道为空时用。 |
| `constants/gba_io.inc` | `SOUND_PSG_FREQUENCY_MASK` | `0x000007ff` | PSG 频率寄存器只保留低 11 位。 |
| `constants/gba_io.inc` | `SOUND_NOISE_DIRECT_PARAMS_MASK` | `0x00000202` | 噪声声道声音更新记录的 +4/+5 两字节位 1，任一置位走直接参数。 |
| `constants/iwram.inc` | `SOUND_SAMPLE_ID_MASK` | `0x00000fff` | 样本半字低 12 位 ID。 |
| `constants/iwram.inc` | `SOUND_REQUEST_ID_MASK` | `0x00000fff` | 待分配音效请求低 12 位 ID，与样本 ID 域分开。 |
| `constants/iwram.inc` | `SOUND_ENGINE_LAST_CHANNEL_FLAGS_OFFSET` | `0x0000035b` | 次级声道末槽 +0x1f 标志的引擎内偏移。 |
| `constants/iwram.inc` | `SOUND_REQUEST_GAIN_OFFSET` | `0x00000387` | 待分配次级声道的 Q4 增益乘数。 |
| `constants/iwram.inc` | `SOUND_REQUEST_BASE_PITCH_OFFSET` | `0x0000036e` | 待分配音效基准音高，提交到次级槽 +0x1a。 |
| `constants/iwram.inc` | `SOUND_REQUEST_PITCH_STEP_OFFSET` | `0x00000372` | 待分配音效每步音高变化，提交到次级槽 +0x16。 |
| `constants/iwram.inc` | `SOUND_ENGINE_ALLOCATION_FLAGS_CLEAR_MASK` | `0x0000effb` | 音效分配结束清引擎控制位 2、12。 |
| `constants/iwram.inc` | `SOUND_ENGINE_PENDING_SEQUENCE_ID_OFFSET` | `0x00000366` | 待开始的主音序 ID 半字，成功开始时清为 -1。 |
| `constants/iwram.inc` | `SOUND_SEQUENCE_INITIAL_FADE_STEP_OFFSET` | `0x00000386` | 主音序待开始的淡变步长，非零时复制到 +0x380。 |
| `constants/iwram.inc` | `SOUND_SEQUENCE_SOURCE_CHANNEL_PLUS_ONE_OFFSET` | `0x0000038b` | 主音序可选源声道编号加一，零禁用。 |
| `constants/iwram.inc` | `SOUND_ENGINE_SEQUENCE_START_FLAGS_CLEAR_MASK` | `0x0000afff` | 主音序切换置活动位之后清控制位 12、14。 |
| `constants/iwram.inc` | `SOUND_ENGINE_CONTROL_BIT8_CLEAR_MASK` | `0x0000feff` | 引擎请求清除控制位 8。 |
| `constants/iwram.inc` | `gSoundSecondaryChannelSlots` | `0x030052f0` | 次级声音声道数组基址，8 槽，各 0x28 字节。 |
| `constants/iwram.inc` | `SOUND_REQUEST_STEREO_GAIN_SECOND_OFFSET` | `0x0000037d` | 待分配音效的第二侧增益字节。 |

| 地址 | USER 标签 |
|---|---|
| `0x030052f0` | `gSoundSecondaryChannelSlots` |
| `0x08114a90` | `sound_sample_pointer_table_alt` |
| `0x081d7ea0` | `sound_sample_pointer_table` |
| `0x084bf110` | `sound_psg_noise_parameters` |
| `0x084bf128` | `sound_stereo_gain_by_level` |
| `0x084c4d28` | `sound_sample_pitch_q12_scales` |
| `0x084c5928` | `sound_psg_pitch_settings` |
| `0x084c7657` | `sound_channel_mode_slot_order_last` |
| `0x084c7670` | `sound_channel_mode_command_map` |

`0x081143a0` 同时被 Seg-4 作为备选波形库读入、本段按 0x24 B 步长读描述记录。此处沿用已有 `sound_wave_pattern_bank_alt` 地址符号并在 EOL 说明其当前消费者。读取范围的准确组织及统一根标签留 F24 核对。

### FUNC_RENAME

| 入口 | 入边与对应代码 |
|---|---|
| `0x0810ca38` | 1 BL。引擎 tick 后保存计数及商，见 `0810ca64..0810ca88`。 |
| `0x0810ca9c` | 1 BL。最小 +0x24 是增益而非 +0x1c 优先级，见 `0810cab0` 与 `0810cc46..0810cc5c`。 |
| `0x0810cad0` | 4 BL。根据请求和模式选出被请求的声道，允许一次初始化多槽，见 `0810ccd2..0810cd54`。 |
| `0x0810ce9e` | 0 个 BL/B/指针命中。通过 `0810ce9c` 顺序进入，切换源指针、延时倍率并设置主音序活动。 |
| `0x0810d04c` | 0 个 BL/B/指针命中。写淡变目标和步长，返回 +0x36a 活动 ID，见 `0810d06c..0810d086`。 |
| `0x0810d128` | 0 个 BL/B/指针命中。比较当前与目标淡变字节，见 `0810d12e..0810d142`。 |
| `0x0810d150` | 10 BL。保存音效请求并初始化参数，见 `0810d190..0810d1d8`。 |
| `0x0810d1fc` | 0 个 BL/B/指针命中。另设数据流覆盖指针，见 `0810d206` 与 `0810ccfc..0810cd0a`。 |
| `0x0810d214` | 0 个 BL/B/指针命中。更新 slot 2 音符参数和电平，见 `0810d226..0810d22c` 与 `0810b554/566`。 |
| `0x0810d23c` | 0 个 BL/B/指针命中。登记待处理请求，随后立即调用分配器。 |
| `0x0810d24c` | 0 个 BL/B/指针命中。CMP 后 BLT 跳过；新请求优先级大于等于当前待处理时登记。 |
| `0x0810d2a0` | 1 BL。附加 Q4 请求增益，见 `0810d2ae` 与 `0810cc54..0810cc5a`。 |
| `0x0810d2c0` | 0 个 BL/B/指针命中。附加 Q4 增益和起音音高，见 `0810d2d0..0810d2d6`。 |
| `0x0810d318` | 0 个 BL/B/指针命中。为第一处匹配活动音效设置目标音高和每步增量。 |
| `0x0810d370` | 0 个 BL/B/指针命中。设置请求的 2 位分配模式，见 `0810d384` 与 `0810cb40`。 |
| `0x0810d390` | 0 个 BL/B/指针命中。同时设置模式和 Q4 增益，分别从 r1、r2 取值。 |
| `0x0810d3bc` | 3 BL。写两侧的声像增益值，见 `0810d3cc..0810d3f4`。 |
| `0x0810d404` | 0 个 BL/B/指针命中。登记请求并将其 r1 映射为两侧增益。 |
| `0x0810d418` | 0 个 BL/B/指针命中。登记请求与 Q4 增益，再以 r2 写两侧增益。 |
| `0x0810d42c` | 1 个 raw 匹配（NEEDS_REVIEW）。登记请求并合并 Q4 增益、模式、两侧增益，数据区另有一个对齐 raw word 命中。 |
| `0x0810d460` | 0 个 BL/B/指针命中。在分配前写 2 位分配模式。 |
| `0x0810d47c` | 0 个 BL/B/指针命中。为匹配 ID 的活动次级槽设置停止请求位。 |
| `0x0810d4b4` | 0 个 BL/B/指针命中。在以槽 4 为基址的指定活动槽设置停止请求位。 |
| `0x0810d4f4` | 0 个 BL/B/指针命中。`0810d504 bne` 仅在活动位为 1 时返回首个匹配 ID。 |

`0810d42c` 的 raw 匹配来自 `085fd57c`，原值为偶地址，保留工具判定。F21 调用点 `080f4aaa` 和 `080f9ad0` 随导出更新，现有段外注释按二十四个旧名的整词匹配同步。

### PLATE (R5)

39 份全量订正。新 plate 和 EOL 均纯 ASCII。

- `0x0810c6a6` Continue tick_sound_engine_main with its r9 engine base and stack frame. Clear the activity mask and initialize the minimum secondary sequence gain to 0x10. If engine control bit 6 is set, advance the eight secondary channels into the shared output records and clear bit 6 when none remain active. Store the minimum at +0x389. Use the first four output records to update PSG stereo routing and channels 1 through 4. Process twelve DMA source slots in descending order using the remaining output records, updating their sample settings, Q12 pitch, and left and right gains. Fall through to restore_sound_engine_high_regs.
- `0x0810ca20` Shared return path of tick_sound_engine_main and tick_sound_all_channels. Release the 0xe0-byte frame, restore r8 through r10 and r4 through r7, and return to the original caller using its saved link register.
- `0x0810ca38` Return immediately if gSoundEngineState + 0x364 bit 13 is set. Otherwise advance tick_sound_engine_main. Read unsigned halfwords at gSoundFifoDmaBuffer + 0x40 and +0x42, clear both, and write the first value to +0x44. Write their quotient to +0x46, using zero when the divisor is zero.
- `0x0810ca9c` Scan eight secondary channels backwards from the last slot, selecting the minimum +0x24 sequence gain of slots with +0x1f bit 7 set. Return 0x10 when no smaller gain is present. The allocator uses this value to compute the staged sequence gain adjustment.
- `0x0810cad0` Consume the signed pending sound request at gSoundEngineState + 0x368 when nonnegative. Bit 13 chooses the descriptor base from +0x1c instead of sound_wave_pattern_bank_alt. Resolve the 0x24-byte descriptor using the request's low 12 bits, then map the requested channel mask and stream order through the selected allocation mode. Do not replace an active selected channel with a higher priority, or retrigger the same ID while its delay byte is nonzero. Mark conflicting channel groups for stop, compute sequence gain, and initialize each selected secondary channel with its stream pointer, state, priority and request pitch and gain settings. Set engine control bit 6 and clear bits 2 and 12 when allocation proceeds. Clear the pending request and optional stream override after processing.
- `0x0810cda0` Allocate the staged secondary sound request first. If the pending primary sequence ID at +0x366 is negative, return. If the active sequence differs and the fade level is nonzero, request a fade to zero and leave the pending ID for a later attempt. Otherwise apply the staged fade step, copy the pending ID to +0x36a, clear the pending ID, and load the shared stream pointer and sixteen channel offsets from sound_sequence_set_records. Continue in commit_sound_sequence_start.
- `0x0810ce9e` Continue start_sound_channel_playback with its r5 and stack frame. If the optional source channel selector at +0x38b is positive, enable that primary channel's source data. Move the staged pointers +8 and +0x10 to +4 and +0xc, clear the staged fields, and copy the staged Q8 delay scale from +0x374 to +0x376. Clear the pending primary sequence ID, set engine control bit 7, clear bits 12 and 14, and return.
- `0x0810cf10` Stage a primary sequence ID r0 at gSoundEngineState + 0x366 and an initial fade step r1 at +0x386. Clear the source channel selector and staged data pointer +0x10. Set +0x39c to 0xff and the staged Q8 delay scale at +0x374 to 0x100.
- `0x0810cf54` Call init_sound_channel_entry with sequence ID r0 and an initial fade step of zero.
- `0x0810cf60` Call init_sound_channel_entry with the caller's sequence ID and fade step.
- `0x0810cf6c` Return 1 when gSoundEngineState + 0x364 bit 7 is set and the signed active primary sequence ID at +0x36a equals r0. Return 0 otherwise.
- `0x0810cfa8` Return 0 when a primary sequence is active and its signed ID equals r0. Otherwise call reset_sound_channel_entry(r0) and return 1.
- `0x0810cfe4` Stage sequence ID r0 with reset_sound_channel_entry. Store the optional source pointer r1 at engine +8 and the source channel index r2 plus one at +0x38b.
- `0x0810d008` Stage sequence ID r0 with reset_sound_channel_entry and store data pointer r1 at engine +0x10.
- `0x0810d020` Stage sequence ID r0 with reset_sound_channel_entry and store data pointer r3 at engine +0x10. For a signed source channel index r2 greater than 3, store source pointer r1 at +8 and index plus one in +0x38b.
- `0x0810d04c` Return -1 if no primary sequence is active or if r0 already equals the fade target at +0x381. Otherwise set engine control bit 10, write the low byte of r0 as the target, set fade step +0x380 to 0x40, and return the signed active primary sequence ID from +0x36a.
- `0x0810d0a4` Set the engine fade target at +0x381 to zero and write r0 to the fade step byte +0x380.
- `0x0810d0c0` Set engine control bit 8, set fade target +0x381 to zero, and write r0 to fade step +0x380.
- `0x0810d0f4` Clear engine control bit 8, set fade target +0x381 to 0x10, and write r0 to fade step +0x380.
- `0x0810d128` Return whether the current fade level byte +0x37f equals the target fade level byte +0x381.
- `0x0810d150` Stage the secondary sound request ID r0 at gSoundEngineState + 0x368. If bit 15 is set and an active secondary channel already has the same signed ID, return before staging it. Initialize request gain to 0x10, reset allocation mode, base pitch, pitch target, pitch step and stream override, set the slot 2 note and level halfwords to -1, and set both stereo gains to 0x3f.
- `0x0810d1fc` Call stage_sound_request(r0) and store the stream override pointer r1 at engine +0. Allocation uses it in place of descriptor streams and advances it by 0x800 per selected slot.
- `0x0810d214` Store note parameter r0 at engine +0x37a and level r1 at +0x378. Clamp r1 to 0x7f when it exceeds that value in signed comparison.
- `0x0810d23c` Call stage_sound_request(r0), then allocate_sound_request_channels.
- `0x0810d24c` If no secondary request is pending, call stage_sound_request(r0). Otherwise read the two ROM descriptor priorities at offset +0x20 and stage r0 only when its unsigned priority is at least the pending request's priority.
- `0x0810d2a0` Call stage_sound_request(r0) and store the request gain r1 in engine byte +0x387.
- `0x0810d2c0` Call stage_sound_request(r0), store request gain r1 at engine +0x387, and store base pitch r2 at +0x36e.
- `0x0810d2ec` Store target pitch r1 at engine +0x370 and the signed quotient (r1 - r0) / r2 at +0x372. The allocator copies both halfwords into selected secondary channel slots.
- `0x0810d318` Allocate the staged secondary sound request first if its ID at +0x368 equals r0. Scan for an active secondary channel with the same signed ID. On the first match, write current pitch +0x8 plus r1 as the target at +0x14 and write r1 / r2 as the signed pitch step at +0x16. Return 1 on a match and 0 otherwise.
- `0x0810d370` Call stage_sound_request(r0) and store r1 & 3 as the allocation mode at engine +0x388.
- `0x0810d390` Call stage_sound_request(r0), store r1 & 3 as the allocation mode at engine +0x388, and store request gain r2 at +0x387.
- `0x0810d3bc` For signed input r0 <= 0x3f set the two request gain bytes +0x37c and +0x37d to r0 and 0x3f. For r0 > 0x3f write 0x3f and 0x7f - r0. Allocation copies the pair into a secondary channel slot.
- `0x0810d404` Call stage_sound_request(r0), then set_sound_request_stereo_gains(r1).
- `0x0810d418` Call stage_sound_request_with_gain(r0, r1), then set_sound_request_stereo_gains(r2).
- `0x0810d42c` Call stage_sound_request(r0), store request gain r1 and allocation mode r3 & 3, then call set_sound_request_stereo_gains(r2).
- `0x0810d460` Set the staged allocation mode to r0 & 3 and call allocate_sound_request_channels.
- `0x0810d47c` Scan all eight secondary channels and set state bit 3 in each active slot with signed ID equal to r0. The secondary sequencer consumes the stop request.
- `0x0810d4b4` Select a secondary channel relative to slot 4. The relative index is r1 when bit 7 is clear or (r1 & 0xf) - 4 otherwise. If the selected slot is active and its signed ID equals r0, set state bit 3 to request a stop.
- `0x0810d4f4` Scan the eight secondary channel slots in ascending order and return the signed +0xe ID of the first with +0x1f bit 7 set. Return -1 when no slot is active.

## carve 计划 (R7)

以 `asm/rom.s` 偏移 0x4c7650、大小 0x70 的原区间为源，按地址切割以下两表。前段已切出的八字节 `sound_channel_dma_slot_map` 紧随其前。最后保留 `[0x084c76b0,0x084c76c0)` 的 0x10 字节。

| 区间 | 消费者、ROM 字节和输出 |
|---|---|
| `[0x084c7650,0x084c7670)` | `0x0810cb40..0810cb46` 加 8×mode 到字面量 `0x084c7657`，`0x0810ccf0` 取索引，`0x0810cd46` 使指针倒退。四行各八项，四行都为 0..7 的排列。落地 `sound_channel_mode_slot_order` 加 32 个字节。Ghidra 中 `0810cc6c` 接 `sound_channel_mode_slot_order_last`，GAS 等址表达式 `sound_channel_mode_slot_order + 7`。 |
| `[0x084c7670,0x084c76b0)` | `0x0810cb50..0810cb66` 取分配模式行和描述记录的低命令半字节。四行各十六项，四行都是 0..15 的排列。落地 `sound_channel_mode_command_map` 加 64 个字节。 |

全 ROM 每 2 B 对齐 raw 指针扫得 `0x084c7657` 只由 `0810cc6c` 引用，`0x084c7670` 只由 `0810cc70` 引用。前者本身为奇字节地址，Thumb 入口位解释与已观察到的 `ldrb` 取数组索引不符。 `ref_scan` 对 0x084c 目标的 word 索引超出上界，采用独立扫描与消费者证据。

## disasm 计划 (R4) 与 §5.1

段内无原始块。为 F24 数据表绑定目标与 DATA 引用，待其所属段核对表示和段界。F24 的 `084bf128` 落在 `084bf114..084bf210` 原始块内，由 ROM 标签导出与等址准入保证可解析。

## 消费者证据 (R6)

- **共用主引擎帧与更新记录（高）**。 `asm/23_sound_cardlist_libc.s` L10566..10636 读取由 `tick_sound_engine_main` 保存的 r9 和栈记录。八个调用按 12 B 间隔传输更新记录。L10639..10669 用第 4/5/8/9 字节构造低 8 位 PSG 声像路由，存至 `SOUNDCNT_L+1`。L11024..11040 延入共享返回段并出栈 0xe0 B。L10674..10687 依据声道 3 的音量/更新字段设置控制位 5。
- **PSG 寄存器（高）**。 同文件 L10715..10857 查半字频率表，写四类 duty/envelope/频率字段。两处不触发更新路径仅写 `0x7ff` 低 11 位。 `0810c850..0810c858` 清声道 2 位 14 并置位 15。L10859..10901 从输出记录 +4/+5 位 1 决定噪声参数直写或查表。
- **DMA 播放槽（高）**。 L10903..11026 起始为 `gSoundDmaSourceSlots+11*0x1c`，下降处理 12 项。音量表下标为输出级别×64+左/右增益；样本 ID 位 15 决定两张指针表之一，位 0..11 用作样本索引。 `0810c9d6` 调整基础 pitch，L10989..10998 乘 Q12 倍率；播放槽 +0xe/+0xf 和左右增益字节直接更新。Seg-7/8 的 ARM 混音镜像也用 `0x030055a0` 最后槽地址和两张指针表。
- **音效分配（高）**。 L11155..11227 先按请求 ID 位 13 选择 ROM 或 +0x1c 描述记录表，再按 +0x388 两位模式映射槽组。L11242..11279 按槽掩码、活动位、存量优先级和重触发倒计数筛选；+0x1c 为优先级，+0x24 为序列增益。L11349..11479 混合 Q4 增益、取描述中的命令流指针和请求参数，然后初始化所有被选中的次级声道。 `084c7650` 的通道序读取由 `0x0810ccf0` 和 `0x0810cd46` 共同确认。
- **主音序和淡变（高）**。 L11547..11725 由 +0x366 待处理 ID 启动，必要时先把目标电平设零，之后将 ID 写到 +0x36a 并清待处理。 `0810ce78..0810ce90` 读主流和十六个偏移。 `0810cf30..0810cf3c` 先生成固定的 0xff 再加一，故 +0x374 默认 Q8 倍率为 0x100。L11974..12018 写新目标并回传当前活动音序 ID。
- **请求参数与停止（高）**。 L12141..12212 阶段化待分配音效和默认增益，分配器分别读取 Q4 请求增益 +0x387 与分配模式 +0x388。L12600..12625 更新 +0x37c/+0x37d 声像增益字节；停止入口 L12756..12768、L12813..12824 设置活动槽状态位 3，`0810b4da..0810b50c` 消费该位并清理。L12851..12867 在活动位有效时返回 ID，修正旧 free 名。没有图形消费者。

## 跟进

F24 核对 `081143a0` 作为 0x24 B 描述记录和备选波形数据两条路径的根标签，并结构化本段接通的 PSG 参数、两张样本指针表、增益表与 Q12 倍率表。下一段仍由 `0x0810d524` 起按地址推进。

## 求助

本段无。
