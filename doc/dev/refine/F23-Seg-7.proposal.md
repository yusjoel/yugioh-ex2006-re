# Refine Proposal: F23-Seg-7  [0x0810d524..0x0810e3f4)

模块 `asm/23_sound_cardlist_libc.s` L12589..14600。计划为 `output/ghidra-runs/F23-Seg-7/plan.json`。

## 段测绘

30 个现有入口。83 个 `.word` 含 80 个池槽与 3 条 ARM 指令。原路线图的自动名计数订正为 80 个池槽与 1 个 ADR 目标。3 个原始块共 80 B。落地新建 1 个 Thumb 函数与池槽，最终共 81 个池槽。

| 入口 | 现名 | 落地名 |
|---|---|---|
| `0x0810d524` | `query_channel_slot_status_by_id` | 保留 |
| `0x0810d5a4` | `query_indexed_slot_status_by_id` | 保留 |
| `0x0810d610` | `trigger_stop_on_channel_by_id` | `request_sound_loop_exit_by_id` |
| `0x0810d654` | `trigger_stop_on_all_channels` | `request_all_sound_loops_exit` |
| `0x0810d690` | `init_sound_channel_playback_slot` | 保留 |
| `0x0810d78c` | `reinit_playback_slot_from_channel` | 保留 |
| `0x0810d7a4` | `reinit_playback_slot_with_extra_params` | `reinit_playback_slot_with_stereo_gains` |
| `0x0810d7c4` | `count_active_dma_slot_flags` | 保留 |
| `0x0810d7fc` | `read_channel_id_if_active` | `read_active_sound_sequence_id` |
| `0x0810d82c` | `play_sound_channel_blocking` | `play_sound_sequence_blocking` |
| `0x0810d92c` | `load_sound_channel_batch_blocking` | `restart_sound_sequence_with_data_blocking` |
| `0x0810d9e0` | `restart_sound_channel_blocking` | `restart_sound_sequence_blocking` |
| `0x0810da84` | `tick_sound_engine_n_frames` | 保留 |
| `0x0810dab4` | `restart_sound_channel_with_config` | `restart_sound_sequence_with_fade` |
| `0x0810daf4` | `set_channel_volume_pan_by_id` | `set_sound_channel_stereo_gains_by_id` |
| `0x0810db50` | `set_channel_loop_count_by_id` | `set_sound_channel_gain_by_id` |
| `0x0810db94` | `set_channel_volume_pan_and_loop_by_id` | `set_sound_channel_gain_and_balance_by_id` |
| `0x0810dbb0` | `query_engine_dma_channel_access` | `query_sound_sequence_status_by_id` |
| `0x0810dc08` | `write_channel_vol_attenuation_by_entity` | `set_sound_channel_sequence_gain_by_id` |
| `0x0810dc48` | `find_dma_source_data_ptr_by_entity` | `find_dma_source_data_ptr_by_sound_id` |
| `0x0810dcc0` | `clear_freq_slot_dma_buf` | `clear_sound_delay_slot_buffer` |
| `0x0810dd1c` | `clear_freq_slots_by_index` | `clear_sound_delay_slot_buffers_by_index` |
| `0x0810dd40` | `init_freq_slot_buf_large` | `init_sound_delay_buffers_large` |
| `0x0810dd6c` | `init_freq_slot_buf_small` | `init_sound_delay_buffer_small` |
| `0x0810dd94` | `set_freq_slot_note_byte` | `set_sound_delay_slot_feedback_gain` |
| `0x0810ddd4` | `set_freq_slot_note_mask_bit` | `set_sound_delay_slot_channel_mask_bit` |
| `0x0810de30` | `set_freq_slot_volume_pitch` | `set_sound_delay_slot_write_offset` |
| `0x0810deb0` | `set_sound_engine_bit2_flag` | 保留 |
| `0x0810dec8` | `set_sound_engine_bit0_flag` | 保留 |
| `0x0810def8` | `scale_pitch_by_engine_rate` | 保留 |
| `0x0810d7f0` | 原始字节 | `read_sound_engine_sequence_tick_counter` |

## 数据块分类 (Rule 2/3)

| 原始块 | ref-scan 与全 ROM 对齐 word 核对 | 判定 |
|---|---|---|
| `[0x0810d7f0,0x0810d7fc)`，12 B | NEEDS_REVIEW。唯一 raw word `08138dd4 → 0810d7f8`，目标是池槽。Thumb 位指针、BL/B/Bcc 与标签引用均零。命中源落在备用样本记录 `08137924` 的样本数据，尚无登记排除项。 | 反汇编 6 B 叶子，保留 2 B 对齐，定义 4 B 池槽。 |
| `[0x0810de84,0x0810deb0)`，44 B | ZERO，另跑 `--expect-zero` 退出码 0。含 3 个写入桩，分别写引擎 +0x39c 字节、+0x374 半字，以及 +0x1c/+0x20 两字。 | §5.1 |
| `[0x0810dee0,0x0810def8)`，24 B | ZERO，另跑 `--expect-zero` 退出码 0。含一个将 `0x5` 并入 +0x364 的写入桩。 | §5.1 |

`--range` 扫两段 `ROM_INCBIN`，另用 `--block` 扫三个精确区间。全 ROM 每 2 B 对齐独立扫描的 raw/Thumb 位结果一致。

## 符号化计划 (R1/R2/R3)

49 个 REF、28 个 EQ、4 个 KEEP。REF 与 RAM 等址算式共 53 个源码钉住。复用 Seg-4～6 的 IWRAM、音频字段、样本表、Timer 0 表和 MMIO 常量。

| 池槽及行号 | 原自动名 | ROM 值 | 种类 | 新槽名 | 源表达式 |
|---|---|---|---|---|---|
| `0x0810d558` L12617 | `DWORD_0810d558` | `0x030052f0` | REF | `lit_sound_secondary_channel_slots_d558` | `gSoundSecondaryChannelSlots` |
| `0x0810d55c` L12619 | `DWORD_0810d55c` | `0x030050cc` | REF | `lit_sound_engine_state_d55c` | `gSoundEngineState` |
| `0x0810d594` L12651 | `DWORD_0810d594` | `0x030050cc` | REF | `lit_sound_engine_state_d594` | `gSoundEngineState` |
| `0x0810d5d4` L12702 | `DWORD_0810d5d4` | `0x03005390` | KEEP | `lit_sound_secondary_channel_slots_plus_0xa0_d5d4` | `gSoundSecondaryChannelSlots + 0xa0` |
| `0x0810d604` L12730 | `DWORD_0810d604` | `0x030050cc` | REF | `lit_sound_engine_state_d604` | `gSoundEngineState` |
| `0x0810d650` L12793 | `DWORD_0810d650` | `0x030052f0` | REF | `lit_sound_secondary_channel_slots_d650` | `gSoundSecondaryChannelSlots` |
| `0x0810d68c` L12845 | `DWORD_0810d68c` | `0x030052f0` | REF | `lit_sound_secondary_channel_slots_d68c` | `gSoundSecondaryChannelSlots` |
| `0x0810d6b0` L12874 | `DAT_0810d6b0` | `0x00000fff` | EQ 复用 | `lit_sound_sample_id_mask_d6b0` | `SOUND_SAMPLE_ID_MASK` |
| `0x0810d6b4` L12876 | `DAT_0810d6b4` | `0x081d7ea0` | REF | `lit_sound_sample_pointer_table_d6b4` | `sound_sample_pointer_table` |
| `0x0810d6c8` L12887 | `DAT_0810d6c8` | `0x08114a90` | REF | `lit_sound_sample_pointer_table_alt_d6c8` | `sound_sample_pointer_table_alt` |
| `0x0810d70c` L12922 | `DAT_0810d70c` | `0x030050cc` | REF | `lit_sound_engine_state_d70c` | `gSoundEngineState` |
| `0x0810d710` L12924 | `DAT_0810d710` | `0xffffefff` | EQ 复用 | `lit_sound_sequence_sample_bit12_clear_d710` | `SOUND_SEQUENCE_SAMPLE_BIT12_CLEAR` |
| `0x0810d714` L12926 | `DAT_0810d714` | `0x084c76b0` | REF | `lit_sound_sample_timer_rate_q12_scales_d714` | `sound_sample_timer_rate_q12_scales` |
| `0x0810d718` L12928 | `DAT_0810d718` | `0x0000038a` | EQ 复用 | `lit_sound_engine_timer_rate_offset_d718` | `SOUND_ENGINE_TIMER_RATE_OFFSET` |
| `0x0810d76c` L12973 | `DAT_0810d76c` | `0x084c4d28` | REF | `lit_sound_sample_pitch_q12_scales_d76c` | `sound_sample_pitch_q12_scales` |
| `0x0810d770` L12975 | `DAT_0810d770` | `0x00ffffff` | EQ 新增 | `lit_sound_sample_length_mask_d770` | `SOUND_SAMPLE_LENGTH_MASK` |
| `0x0810d7ec` L13081 | `DAT_0810d7ec` | `0x0300546c` | REF | `lit_sound_dma_source_slots_d7ec` | `gSoundDmaSourceSlots` |
| `0x0810d7f8` L13082 | 新建 word | `0x030050cc` | REF | `lit_sound_engine_state_d7f8` | `gSoundEngineState` |
| `0x0810d81c` L13114 | `DWORD_0810d81c` | `0x030050cc` | REF | `lit_sound_engine_state_d81c` | `gSoundEngineState` |
| `0x0810d820` L13116 | `DWORD_0810d820` | `0x0000036a` | EQ 复用 | `lit_sound_engine_active_sequence_id_offset_d820` | `SOUND_ENGINE_ACTIVE_SEQUENCE_ID_OFFSET` |
| `0x0810d91c` L13249 | `DWORD_0810d91c` | `0x030050cc` | REF | `lit_sound_engine_state_d91c` | `gSoundEngineState` |
| `0x0810d920` L13251 | `DWORD_0810d920` | `0x00000381` | EQ 复用 | `lit_sound_engine_fade_target_level_offset_d920` | `SOUND_ENGINE_FADE_TARGET_LEVEL_OFFSET` |
| `0x0810d924` L13253 | `DWORD_0810d924` | `0x0000037e` | EQ 复用 | `lit_sound_engine_fade_level_q8_offset_d924` | `SOUND_ENGINE_FADE_LEVEL_Q8_OFFSET` |
| `0x0810d928` L13255 | `DWORD_0810d928` | `0x0000dfff` | EQ 新增 | `lit_sound_engine_blocking_flag_clear_d928` | `SOUND_ENGINE_BLOCKING_FLAG_CLEAR` |
| `0x0810d99c` L13315 | `DWORD_0810d99c` | `0x030050cc` | REF | `lit_sound_engine_state_d99c` | `gSoundEngineState` |
| `0x0810d9a0` L13317 | `DWORD_0810d9a0` | `0x00000381` | EQ 复用 | `lit_sound_engine_fade_target_level_offset_d9a0` | `SOUND_ENGINE_FADE_TARGET_LEVEL_OFFSET` |
| `0x0810d9a4` L13319 | `DWORD_0810d9a4` | `0x0000037e` | EQ 复用 | `lit_sound_engine_fade_level_q8_offset_d9a4` | `SOUND_ENGINE_FADE_LEVEL_Q8_OFFSET` |
| `0x0810d9d8` L13346 | `DWORD_0810d9d8` | `0x00000381` | EQ 复用 | `lit_sound_engine_fade_target_level_offset_d9d8` | `SOUND_ENGINE_FADE_TARGET_LEVEL_OFFSET` |
| `0x0810d9dc` L13348 | `DWORD_0810d9dc` | `0x0000dfff` | EQ 新增 | `lit_sound_engine_blocking_flag_clear_d9dc` | `SOUND_ENGINE_BLOCKING_FLAG_CLEAR` |
| `0x0810da44` L13412 | `DWORD_0810da44` | `0x030050cc` | REF | `lit_sound_engine_state_da44` | `gSoundEngineState` |
| `0x0810da48` L13414 | `DWORD_0810da48` | `0x00000381` | EQ 复用 | `lit_sound_engine_fade_target_level_offset_da48` | `SOUND_ENGINE_FADE_TARGET_LEVEL_OFFSET` |
| `0x0810da4c` L13416 | `DWORD_0810da4c` | `0x0000037e` | EQ 复用 | `lit_sound_engine_fade_level_q8_offset_da4c` | `SOUND_ENGINE_FADE_LEVEL_Q8_OFFSET` |
| `0x0810da7c` L13441 | `DWORD_0810da7c` | `0x00000381` | EQ 复用 | `lit_sound_engine_fade_target_level_offset_da7c` | `SOUND_ENGINE_FADE_TARGET_LEVEL_OFFSET` |
| `0x0810da80` L13443 | `DWORD_0810da80` | `0x0000dfff` | EQ 新增 | `lit_sound_engine_blocking_flag_clear_da80` | `SOUND_ENGINE_BLOCKING_FLAG_CLEAR` |
| `0x0810da9c` L13460 | `DWORD_0810da9c` | `0x030050cc` | REF | `lit_sound_engine_state_da9c` | `gSoundEngineState` |
| `0x0810dae4` L13500 | `DWORD_0810dae4` | `0x030050cc` | REF | `lit_sound_engine_state_dae4` | `gSoundEngineState` |
| `0x0810dae8` L13502 | `DWORD_0810dae8` | `0x00000381` | EQ 复用 | `lit_sound_engine_fade_target_level_offset_dae8` | `SOUND_ENGINE_FADE_TARGET_LEVEL_OFFSET` |
| `0x0810daec` L13504 | `DWORD_0810daec` | `0x0000037f` | EQ 复用 | `lit_sound_engine_fade_level_byte_offset_daec` | `SOUND_ENGINE_FADE_LEVEL_BYTE_OFFSET` |
| `0x0810daf0` L13506 | `DWORD_0810daf0` | `0x0000037e` | EQ 复用 | `lit_sound_engine_fade_level_q8_offset_daf0` | `SOUND_ENGINE_FADE_LEVEL_Q8_OFFSET` |
| `0x0810db4c` L13579 | `DWORD_0810db4c` | `0x03005390` | KEEP | `lit_sound_secondary_channel_slots_plus_0xa0_db4c` | `gSoundSecondaryChannelSlots + 0xa0` |
| `0x0810db90` L13636 | `DWORD_0810db90` | `0x030052f0` | REF | `lit_sound_secondary_channel_slots_db90` | `gSoundSecondaryChannelSlots` |
| `0x0810dbdc` L13699 | `DWORD_0810dbdc` | `0x030050cc` | REF | `lit_sound_engine_state_dbdc` | `gSoundEngineState` |
| `0x0810dbe0` L13701 | `DWORD_0810dbe0` | `0x0000036a` | EQ 复用 | `lit_sound_engine_active_sequence_id_offset_dbe0` | `SOUND_ENGINE_ACTIVE_SEQUENCE_ID_OFFSET` |
| `0x0810dbfc` L13717 | `DWORD_0810dbfc` | `0x00000366` | EQ 复用 | `lit_sound_engine_pending_sequence_id_offset_dbfc` | `SOUND_ENGINE_PENDING_SEQUENCE_ID_OFFSET` |
| `0x0810dc44` L13772 | `DWORD_0810dc44` | `0x03005390` | KEEP | `lit_sound_secondary_channel_slots_plus_0xa0_dc44` | `gSoundSecondaryChannelSlots + 0xa0` |
| `0x0810dc70` L13810 | `DWORD_0810dc70` | `0x030052f0` | REF | `lit_sound_secondary_channel_slots_dc70` | `gSoundSecondaryChannelSlots` |
| `0x0810dc74` L13812 | `DWORD_0810dc74` | `0x084c7648` | REF | `lit_sound_channel_dma_slot_map_dc74` | `sound_channel_dma_slot_map` |
| `0x0810dcb0` L13844 | `DWORD_0810dcb0` | `0x084c7648` | REF | `lit_sound_channel_dma_slot_map_dcb0` | `sound_channel_dma_slot_map` |
| `0x0810dcb4` L13846 | `DWORD_0810dcb4` | `0x0300546c` | REF | `lit_sound_dma_source_slots_dcb4` | `gSoundDmaSourceSlots` |
| `0x0810dd10` L13909 | `DAT_0810dd10` | `0x03005608` | REF | `lit_sound_freq_slots_dd10` | `gSoundFreqSlots` |
| `0x0810dd14` L13911 | `PTR_DMA3SAD_0810dd14` | `0x040000d4` | REF | `lit_dma3sad_dd14` | `DMA3SAD` |
| `0x0810dd18` L13913 | `DAT_0810dd18` | `0x81000200` | EQ 新增 | `lit_sound_dma3_clear_1k_control_dd18` | `SOUND_DMA3_CLEAR_1K_CONTROL` |
| `0x0810dd64` L13967 | `DAT_0810dd64` | `0x03005608` | REF | `lit_sound_freq_slots_dd64` | `gSoundFreqSlots` |
| `0x0810dd68` L13969 | `DAT_0810dd68` | `0x00003fff` | EQ 新增 | `lit_sound_delay_large_buffer_last_byte_dd68` | `SOUND_DELAY_LARGE_BUFFER_LAST_BYTE` |
| `0x0810dd8c` L13997 | `DAT_0810dd8c` | `0x03005608` | REF | `lit_sound_freq_slots_dd8c` | `gSoundFreqSlots` |
| `0x0810dd90` L13999 | `DAT_0810dd90` | `0x00001fff` | EQ 新增 | `lit_sound_delay_small_buffer_last_byte_dd90` | `SOUND_DELAY_SMALL_BUFFER_LAST_BYTE` |
| `0x0810ddb0` L14025 | `DAT_0810ddb0` | `0x03005608` | REF | `lit_sound_freq_slots_ddb0` | `gSoundFreqSlots` |
| `0x0810de00` L14080 | `DAT_0810de00` | `0x03005608` | REF | `lit_sound_freq_slots_de00` | `gSoundFreqSlots` |
| `0x0810de4c` L14136 | `DAT_0810de4c` | `0x03005608` | REF | `lit_sound_freq_slots_de4c` | `gSoundFreqSlots` |
| `0x0810de78` L14161 | `DAT_0810de78` | `0x084c7568` | REF | `lit_sound_timer_rate_q12_scales_de78` | `sound_timer_rate_q12_scales` |
| `0x0810de7c` L14163 | `DAT_0810de7c` | `0x030050cc` | REF | `lit_sound_engine_state_de7c` | `gSoundEngineState` |
| `0x0810de80` L14165 | `DAT_0810de80` | `0x0000038a` | EQ 复用 | `lit_sound_engine_timer_rate_offset_de80` | `SOUND_ENGINE_TIMER_RATE_OFFSET` |
| `0x0810dec4` L14186 | `DWORD_0810dec4` | `0x030050cc` | REF | `lit_sound_engine_state_dec4` | `gSoundEngineState` |
| `0x0810dedc` L14206 | `DAT_0810dedc` | `0x030050cc` | REF | `lit_sound_engine_state_dedc` | `gSoundEngineState` |
| `0x0810df20` L14238 | `DAT_0810df20` | `0x084c76b0` | REF | `lit_sound_sample_timer_rate_q12_scales_df20` | `sound_sample_timer_rate_q12_scales` |
| `0x0810df24` L14240 | `DAT_0810df24` | `0x030050cc` | REF | `lit_sound_engine_state_df24` | `gSoundEngineState` |
| `0x0810df28` L14242 | `DAT_0810df28` | `0x0000038a` | EQ 复用 | `lit_sound_engine_timer_rate_offset_df28` | `SOUND_ENGINE_TIMER_RATE_OFFSET` |
| `0x0810e3bc` L14574 | `DAT_0810e3bc` | `0x03005644` | REF | `lit_sound_mixer_control_e3bc` | `gSoundMixerControl` |
| `0x0810e3c0` L14576 | `DAT_0810e3c0` | `0x030055a0` | KEEP | `lit_sound_dma_source_slots_plus_0x134_e3c0` | `gSoundDmaSourceSlots + 0x134` |
| `0x0810e3c4` L14578 | `DAT_0810e3c4` | `0x030055c0` | REF | `lit_sound_fifo_dma_buffer_e3c4` | `gSoundFifoDmaBuffer` |
| `0x0810e3c8` L14580 | `DAT_0810e3c8` | `0x03005608` | REF | `lit_sound_freq_slots_e3c8` | `gSoundFreqSlots` |
| `0x0810e3cc` L14582 | `DAT_0810e3cc` | `0x030055c0` | REF | `lit_sound_fifo_dma_buffer_e3cc` | `gSoundFifoDmaBuffer` |
| `0x0810e3d0` L14584 | `PTR_FIFO_A_0810e3d0` | `0x040000a0` | REF | `lit_fifo_a_e3d0` | `FIFO_A` |
| `0x0810e3d4` L14586 | `DAT_0810e3d4` | `0x030055c0` | REF | `lit_sound_fifo_dma_buffer_e3d4` | `gSoundFifoDmaBuffer` |
| `0x0810e3d8` L14588 | `DAT_0810e3d8` | `0x84400004` | EQ 复用 | `lit_sound_dma_prime_copy_control_e3d8` | `SOUND_DMA_PRIME_COPY_CONTROL` |
| `0x0810e3dc` L14590 | `DAT_0810e3dc` | `0x030055bc` | REF | `lit_sound_dma_prime_sink_e3dc` | `gSoundDmaPrimeSink` |
| `0x0810e3e0` L14592 | `DAT_0810e3e0` | `0x081d7ea0` | REF | `lit_sound_sample_pointer_table_e3e0` | `sound_sample_pointer_table` |
| `0x0810e3e4` L14594 | `DAT_0810e3e4` | `0x08114a90` | REF | `lit_sound_sample_pointer_table_alt_e3e4` | `sound_sample_pointer_table_alt` |
| `0x0810e3e8` L14596 | `DAT_0810e3e8` | `0x084c7572` | REF | `lit_sound_adpcm_step_size_table_e3e8` | `sound_adpcm_step_size_table` |
| `0x0810e3ec` L14598 | `DAT_0810e3ec` | `0x00007fff` | EQ 新增 | `lit_sound_adpcm_sample_max_e3ec` | `SOUND_ADPCM_SAMPLE_MAX` |
| `0x0810e3f0` L14600 | `DAT_0810e3f0` | `0x03005648` | REF | `lit_sound_dma_reset_data_e3f0` | `gSoundDmaResetData` |

### 新增常量与目标标签

| 文件 | 常量 | 值 | 用途 |
|---|---|---|---|
| `constants/iwram.inc` | `SOUND_SAMPLE_LENGTH_MASK` | `0x00ffffff` | 压缩采样头的长度低 24 位。 |
| `constants/iwram.inc` | `SOUND_ENGINE_BLOCKING_FLAG_CLEAR` | `0x0000dfff` | 同步处理结束时清声音引擎控制位 13。 |
| `constants/gba_io.inc` | `SOUND_DMA3_CLEAR_1K_CONTROL` | `0x81000200` | DMA3 立即固定源填充 0x200 个半字。 |
| `constants/iwram.inc` | `SOUND_DELAY_LARGE_BUFFER_LAST_BYTE` | `0x00003fff` | 两个 0x2000 字节环形延迟缓冲的合计清零上界。 |
| `constants/iwram.inc` | `SOUND_DELAY_SMALL_BUFFER_LAST_BYTE` | `0x00001fff` | 单个 0x2000 字节延迟缓冲的最后字节下标。 |
| `constants/iwram.inc` | `SOUND_ADPCM_SAMPLE_MAX` | `0x00007fff` | IMA ADPCM 解码器有符号半字上饱和值。 |

`0xffffff` 在 `0810d744` 取压缩采样头的样本长度，已有同值的混音有效槽掩码对应不同字段。已有 `0xdfff`、`0x3fff`、`0x1fff`、`0x7fff` 符号分别属于显示寄存器、卡片位域、显示数据和随机数等不同用途。复用 `SOUND_DMA_PRIME_COPY_CONTROL`、`SOUND_SEQUENCE_SAMPLE_BIT12_CLEAR`；避免另定义 `gSoundDmaSourceSlots` 或 `gSoundSecondaryChannelSlots` 的内部偏移地址。

| 地址 | USER 标签 |
|---|---|
| `0x084c76b0` | `sound_sample_timer_rate_q12_scales` |
| `0x084c7572` | `sound_adpcm_step_size_table` |
| `0x0810e204` | `sound_adpcm_decode_or_reuse_sample` |

`0810e200` 用 ADR 将续接地址装入 r10，`0810e19c/1f4` 经 r10 返回，`0810e204` 分派复用已有样本或继续解码。此处为 ARM 指令标签。

### FUNC_RENAME

| 入口 | 原名 | 新名 | BL 入边 |
|---|---|---|---:|
| `0x0810d610` | `trigger_stop_on_channel_by_id` | `request_sound_loop_exit_by_id` | 0 |
| `0x0810d654` | `trigger_stop_on_all_channels` | `request_all_sound_loops_exit` | 0 |
| `0x0810d7a4` | `reinit_playback_slot_with_extra_params` | `reinit_playback_slot_with_stereo_gains` | 1 |
| `0x0810d7fc` | `read_channel_id_if_active` | `read_active_sound_sequence_id` | 0 |
| `0x0810d82c` | `play_sound_channel_blocking` | `play_sound_sequence_blocking` | 0 |
| `0x0810d92c` | `load_sound_channel_batch_blocking` | `restart_sound_sequence_with_data_blocking` | 0 |
| `0x0810d9e0` | `restart_sound_channel_blocking` | `restart_sound_sequence_blocking` | 2 |
| `0x0810dab4` | `restart_sound_channel_with_config` | `restart_sound_sequence_with_fade` | 0 |
| `0x0810daf4` | `set_channel_volume_pan_by_id` | `set_sound_channel_stereo_gains_by_id` | 1 |
| `0x0810db50` | `set_channel_loop_count_by_id` | `set_sound_channel_gain_by_id` | 1 |
| `0x0810db94` | `set_channel_volume_pan_and_loop_by_id` | `set_sound_channel_gain_and_balance_by_id` | 0 |
| `0x0810dbb0` | `query_engine_dma_channel_access` | `query_sound_sequence_status_by_id` | 0 |
| `0x0810dc08` | `write_channel_vol_attenuation_by_entity` | `set_sound_channel_sequence_gain_by_id` | 0 |
| `0x0810dc48` | `find_dma_source_data_ptr_by_entity` | `find_dma_source_data_ptr_by_sound_id` | 0 |
| `0x0810dcc0` | `clear_freq_slot_dma_buf` | `clear_sound_delay_slot_buffer` | 5 |
| `0x0810dd1c` | `clear_freq_slots_by_index` | `clear_sound_delay_slot_buffers_by_index` | 0 |
| `0x0810dd40` | `init_freq_slot_buf_large` | `init_sound_delay_buffers_large` | 1 |
| `0x0810dd6c` | `init_freq_slot_buf_small` | `init_sound_delay_buffer_small` | 1 |
| `0x0810dd94` | `set_freq_slot_note_byte` | `set_sound_delay_slot_feedback_gain` | 9 |
| `0x0810ddd4` | `set_freq_slot_note_mask_bit` | `set_sound_delay_slot_channel_mask_bit` | 9 |
| `0x0810de30` | `set_freq_slot_volume_pitch` | `set_sound_delay_slot_write_offset` | 4 |

入边由 `ref_scan.py scan` 核对，21 个改名入口均无函数指针命中。更新跨段调用和 plate 记号。新建的计数读取函数单列于 R4，扫描只命中相邻池槽。

### PLATE (R5)

- `0x0810d524` Return 1 for an active secondary channel matching r0, or any active channel for negative r0. Otherwise return 2 when a nonnegative r0 matches the staged request at +0x368, or for negative r0 when that staged request is nonnegative. Return 0 otherwise.
- `0x0810d5a4` Select a slot relative to secondary slot 4 using r1, or (r1 & 0xf) - 4 when its bit 7 is set. Return 1 for an active slot with ID r0, or an active slot for negative r0. For nonnegative r0, return 2 for a matching staged request if the slot fails the first test. Return 0 otherwise.
- `0x0810d610` Set state bit 2 in each active secondary channel with signed ID r0. If state bit 0 is set, clear the DMA wait and set delay counter +0xc to one. The sequencer uses bit 2 to exit a conditional loop.
- `0x0810d654` Request loop exit by setting state bit 2 in each active secondary channel. Clear any DMA wait at bit 0 and set the corresponding delay counter +0xc to one.
- `0x0810d690` Initialize DMA playback record r0 from sample ID and flags r1, update byte r2, and pitch index r3. Select the alternate ROM sample table with bit 15, or the table at engine +0x20 with bit 13, which takes precedence. Index by bits 0..11. Scale the sample step by Timer 0 rate and pitch multipliers, and set its pointers, length and default stereo gains. A negative length selects compressed data. Bit 14 selects starting from the final sample byte. Return playback flags.
- `0x0810d78c` Clear playback slot flags at +0xe, call init_sound_channel_playback_slot with the same arguments, and store the returned flags at +0xe.
- `0x0810d7a4` Clear the flag byte at +0xe and call init_sound_channel_playback_slot using the pitch index from the second stack argument. Store stereo gains from r3 and the first stack argument in +0x10 and +0x11, then write the returned flags at +0xe.
- `0x0810d7c4` Scan twelve DMA source slots at stride 0x1c and return the count with +0xe bit 7 set.
- `0x0810d7f0` Return the sound engine sequence tick counter word at gSoundEngineState + 0x18.
- `0x0810d7fc` Return the signed primary sequence ID at engine +0x36a when control bit 7 is set. Return -1 otherwise.
- `0x0810d82c` Set blocking and stop bits and tick until control bits 0 and 7 clear. For nonnegative r0, stage and start that sequence, clear the fade target and current level, and choose target 0x10 for exit. Wait for bit 14 and a nonzero +0x18 counter, then until that counter falls or the active bit clears. Request stop again, wait for bits 0 and 7 to clear, restore the exit fade target, clear the blocking bit, and return the preceding counter.
- `0x0810d92c` Set blocking and stop bits and tick until control bits 0 and 7 clear. For nonnegative sequence ID r0, call init_sound_channel_full(r0, r2, r3, stack argument), start it, and clear the fade target and current level. Tick r1 times for a nonnegative count. Restore the prior target if no start was requested, or set target 0x10 after a start. Clear the blocking bit.
- `0x0810d9e0` Set blocking and stop bits and tick until control bits 0 and 7 clear. For a nonnegative ID r0, stage and start it and clear the fade target and current level. Tick r1 times for a nonnegative count. Restore the prior target if no start was requested, or set target 0x10 after a start. Clear the blocking bit.
- `0x0810da84` For a negative count r0, call restart_sound_sequence_blocking(-1, -r0). For r0 >= 0, call tick_sound_engine_main exactly r0 times.
- `0x0810dab4` Call restart_sound_sequence_blocking with the supplied sequence ID and count. Set fade step +0x380 to r2, target +0x381 to 0x10 and the Q8 current level +0x37e to zero.
- `0x0810daf4` Convert r1 to two stereo gains: (r1, 0x3f) when r1 <= 0x3f and (0x3f, 0x7f - r1) otherwise. For eight 0x28-byte records starting at slot 4, write +0x26/+0x27 for active matching IDs r0 and set +0x22 bit 7.
- `0x0810db50` Use gain 0xf for negative r1 and cap other values at 0x10. Scan sixteen 0x28-byte records starting at gSoundSecondaryChannelSlots. Write the gain to +0x20 for each active record with signed ID r0.
- `0x0810db94` For ID r0 call set_sound_channel_stereo_gains_by_id(r0, r2) and set_sound_channel_gain_by_id(r0, r1).
- `0x0810dbb0` If the primary sequence is active, return 1 when r0 is negative or matches the active ID. If inactive, return 2 when the pending ID is nonnegative and r0 is negative or matches it. Return 0 otherwise.
- `0x0810dc08` Compute 0x10 - ((r1 * r2) >> 4) and write its low byte to +0x24 of each active record with signed ID r0 in the eight-record scan from slot 4. Return the full value.
- `0x0810dc48` Search secondary channels 7 down to 4 for the first active record with signed ID r0. Map its index through sound_channel_dma_slot_map. Return the DMA source's data pointer if its playback slot is active, or null otherwise.
- `0x0810dcc0` When the buffer pointer in delay record r0 is nonnull, clear its 0x2000 bytes with eight synchronous DMA3 fixed-source transfers of 0x400 bytes each.
- `0x0810dd1c` Clear the selected delay buffer when r0 is nonnegative. Clear all three delay buffers when r0 is negative.
- `0x0810dd40` Set delay slot 0 to the buffer at r0. Set slots 1 and 2 to the same buffer at r0 + 0x2000, then clear 0x4000 bytes starting at r0.
- `0x0810dd6c` Set delay slot 0 to the buffer at r0, clear the pointers of slots 1 and 2, and clear the 0x2000-byte buffer.
- `0x0810dd94` For delay slot r0, set staged feedback gain byte +0x10 from r1. A nonzero r2 also copies the gain to live byte +0xb, and mirrors it to slot 1 when selecting slot 2. Clear both bytes when the buffer pointer is null.
- `0x0810ddd4` For a supported delay slot r0 and channel index r1, set or clear bit 2 * (11 - r1) of requested routing mask +0xc according to r2. Set mask bit 30 when any routing bits remain. A null buffer or negative channel index clears masks +4 and +0xc.
- `0x0810de30` For delay slot r0, scale r1 by sound_timer_rate_q12_scales[rate] and write 2 * ((r1 * scale) >> 12) as the ring offset in blocks at +8. When r2 is nonzero, also store r1 in +9 and +0x11. For a null buffer set +9 and +0x11 to 0x7f.
- `0x0810deb0` Set bit 2 of the sound engine control halfword at +0x364.
- `0x0810dec8` Set bit 0 of the sound engine control halfword at +0x364.
- `0x0810def8` Copy five halfword sample rate multipliers from sound_sample_timer_rate_q12_scales. Return r0 unchanged for Timer 0 rate index zero. Otherwise multiply by the indexed Q12 coefficient and shift the signed result right by 12.
- `0x0810df38` ROM source of the ARM sound mixer loaded into gSoundMixerArmImage in IWRAM. Mix twelve sample playback slots with optional delay lines, write the two FIFO source buffers and prime DMA. Decode compressed samples using step-size and step-index delta tables with signed 16-bit saturation.

## carve 计划 (R7)

`[0x084c76b0,0x084c76ba)`，10 B。源为 `asm/rom.s` 中以 0x4c76b0 起、大小 0x10 的区间，余 `[0x084c76ba,0x084c76c0)` 原样续接。写 `sound_sample_timer_rate_q12_scales` 与五个 `.hword`，值为 `4096, 4742, 5461, 6436, 8192`。全 ROM 对齐 raw 仅 `0810d714/df20`，Thumb 位为零。该目标高于工具 word 索引上界，`ref_scan.py` 返回的 ZERO 须按独立全 ROM 扫描和消费者证据订正。两消费者各拷贝 10 B，按 +0x38a 的 Timer 0 速率取半字再以 Q12 乘样本音高。速率 0 路径返回原值。

`0x084c7572` 在 F24 已存在 halfword 表首，接 `sound_adpcm_step_size_table`。ARM 解码以 +0x18 保存的 step index 查 89 个半字，索引上限 0x58，结束接 `084c7624` 的 16 项有符号索引增量模板。模板由 Seg-4 DMA3 启动复制到 `gSoundDmaResetData`。F24 再核对两表的结构化区间。

## disasm 计划 (R4)

- `[0x0810d7f0,0x0810d7f6)` 按 Thumb 反汇编为 `ldr r0,[pc,#4]`、`ldr r0,[r0,#0x18]`、`bx lr`，原字节 `01 48 80 69 70 47`。建 `read_sound_engine_sequence_tick_counter`，返回主引擎在 `0810bfaa..bfae` 更新的计数。接通 `0810d7f8` 的 `gSoundEngineState` 符号。

- `[0x0810d7f6,0x0810d7f8)` 两字节 00 对齐保留。 `[0x0810d7f8,0x0810d7fc)` 单独创建 4 B 只读池槽，raw 值 `0x030050cc`。外部命中仅指向该池槽。
- ARM 混音镜像 `0x0810df38` 的入口四字节 `f0 5f 2d e9` 解为 `stmdb sp!,{r4-r12,lr}`，沿用镜像标签。单条 ARM 指令恢复，无新增调度入口。
- ARM `0x0810e26c` 的 `02 09 53 52` 和 `0x0810e27c` 的 `02 09 93 42` 分别为 `subspl r0,r3,#0x8000` 和 `addsmi r0,r3,#0x8000`，两条用于有符号 16 位饱和。GAS 投影使用这两个后缀形式，Ghidra 仍保存指令。副本导出后独立汇编已验证三条 ARM 的 12 B 一致。
- 启动代码按 0x130 × 4 B 复制 `[0x0810df38,0x0810e3f8)`。当前 ARM 指令和池止在 `0x0810e3f4`，末尾 4 B 属下一段的 `svc 0xc; bx lr`。

## §5.1 登记

新增两处 68 B。 `0810de84:0x2c` 和 `0810dee0:0x18` 的 `ref_scan.py scan --block ... --expect-zero` 均为 ZERO，出口前后留存指令集边界。

## 消费者证据 (R6)

- **次级状态（高）**。 `asm/23_sound_cardlist_libc.s` L12589..12736 区分活动槽与 +0x368 的暂存请求。负 ID 的全量查询在无活动槽时还读暂存请求，指定槽查询则直接返回 0。L12758..12845 写 +0x1f 位 2，并按位 0 清等待。 `0810b7a4..0810b7da` 的 0xfc 命令在计数参数为零时读取并清位 2 后跳过跳转目标，证明是循环退出请求。
- **采样头与持续子例程（高）**。 同文件 L12856..12990 以 bit 13/15 选择采样表，bit 13 优先，样本参数由 12 位索引选择。L12922..12975 是两个 Q12 音高级与压缩长度的低 24 位掩码。L13034..13045 从两个栈参数取第二侧增益及音高索引，L10953..10961 提供完整调用证据。L13064..13074 从首槽起扫描 12 个 DMA 源记录。
- **阻塞和淡变（高）**。 L13126..13247 等待活动位和 +0x18 计数变化，恢复目标电平并清位 13。L13264..13336 的有符号序列 ID 非负才调用一次初始化并启动，然后仅循环 tick；不重复调用初始化。L13362..13433 无附加源数据参数，L13447..13467 对负计数调用阻塞路径。L13476..13494 设置步长及 0x10 目标。
- **增益、ID 与分配（高）**。 L13534..13571 的声像写入限于从槽 4 基址起八次 stride，L13603..13630 的 +0x20 为 Q4 增益，由 `0810bbc4..0810bbca` 乘输出使用。L13676..13722 读主音序当前或待处理 ID，不涉及 DMA 授权。L13741..13767 更新指定 ID 的 +0x24 序列增益。L13789..13851 从槽 7 向下查至槽 4，经 `sound_channel_dma_slot_map` 取得数据指针。
- **延迟缓冲（高）**。 L13866..13901 的 `0x81000200` DMA3 控制字以栈顶零为固定源，逐段填充合计 0x2000 B。L13947..13994 初始化一段或两段 0x2000 B。ARM `0810e004..0810e044` 按 32 B 块的环形游标选择当前块，以 +0x8 决定写入块，对当前采样先乘 +0xb 并按 256 缩放。故 L14009..14158 的三处分别操作反馈增益、声道路由掩码和延迟环形写入偏移。既有全局 `gSoundFreqSlots` 继续用于同址，统一更名需后续同步跨段使用。
- **ARM ADPCM（高）**。 `0810e220..0810e25c` 选取半字节并按步长计算预测值变化，`0810e268..0810e284` 做有符号 16 位饱和，`0810e288..0810e29c` 加有符号索引增量并夹到 0..88。与 `084c7572` 及 `gSoundDmaResetData` 的数据边界吻合。本段无图形消费者。

## 求助

本段无。
