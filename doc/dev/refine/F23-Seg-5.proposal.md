# Refine Proposal: F23-Seg-5  [0x0810b4a8..0x0810c6a6)

模块 `asm/23_sound_cardlist_libc.s` L8057..10562。机器可读计划为 `output/ghidra-runs/F23-Seg-5/plan.json`。

## 段测绘

| 函数入口 | 保留现名 | 证据 |
|---|---|---|
| `0x0810b4a8` | `tick_sound_channel_sequence` | 调用点 `0x0810c6ce..0x0810c714` 分别传 r1=0..7、栈上输出记录。函数累加一次声道状态并推进命令游标。 |
| `0x0810bc10` | `tick_sound_engine_main` | `0x0810ca58` 及批量 tick 包装器调用，每次更新引擎淡变、主序列和混音。输出路径延续到共享栈帧的 `0x0810c6a6`。 |

48 个池槽，40 DAT、6 DWORD、2 PTR，36 种不同原值。没有段内原始块、跳转表项或新建函数。

## 数据块分类 (Rule 2/3)

`python tools/asm-regen/ref_scan.py scan --module asm/23_sound_cardlist_libc.s --range 0x0810b4a8 0x0810c6a6` 返回 `blocks=0 REFERENCED=0 NEEDS_REVIEW=0 ZERO=0`。段内汇编无 `ROM_INCBIN` 或 `.byte`。对本段引用的三处段外 ROM 表，见 R7。

## 符号化计划 (R1/R2/R3)

47 槽关联符号，余 1 槽保留数值及 ASCII EOL。37 个 EQ 槽复用重复值的新常量定义，10 个 REF 槽用 USER 标签、DATA 引用与等址钉住。既有 MMIO 常量和 Seg-4 IWRAM 全局直接复用。

### 次级声道命令及音频输出 (0x0810b4a8)

| 槽及原始行号 | 自动名 | 原值 | 种类 | 新槽名 | 表达式 |
|---|---|---|---|---|---|
| `0x0810b540` L8135 | `DAT_0810b540` | `0x0000037a` | EQ 新增 | `lit_sound_engine_slot2_note_offset_b540` | `SOUND_ENGINE_SLOT2_NOTE_OFFSET` |
| `0x0810b6bc` L8342 | `DAT_0810b6bc` | `0x084c7648` | REF | `lit_sound_channel_dma_slot_map_b6bc` | `sound_channel_dma_slot_map` |
| `0x0810b6c0` L8344 | `DAT_0810b6c0` | `0x0300546c` | REF | `lit_sound_dma_source_slots_b6c0` | `gSoundDmaSourceSlots` |
| `0x0810b700` L8380 | `PTR_SOUNDCNT_H_0810b700` | `0x04000082` | REF | `lit_soundcnt_h_b700` | `SOUNDCNT_H` |
| `0x0810b748` L8417 | `DAT_0810b748` | `0x00000242` | EQ 新增 | `lit_sound_channel_loop_counters_offset_b748` | `SOUND_CHANNEL_LOOP_COUNTERS_OFFSET` |
| `0x0810b79c` L8466 | `DAT_0810b79c` | `0x00003f3f` | EQ 新增 | `lit_sound_stereo_gains_full_b79c` | `SOUND_STEREO_GAINS_FULL` |
| `0x0810b95c` L8713 | `DAT_0810b95c` | `0xfffffc00` | EQ 新增 | `lit_sound_sequence_pitch_delta_bias_b95c` | `SOUND_SEQUENCE_PITCH_DELTA_BIAS` |
| `0x0810ba2c` L8829 | `DAT_0810ba2c` | `0xfffffc00` | EQ 新增 | `lit_sound_sequence_pitch_delta_bias_ba2c` | `SOUND_SEQUENCE_PITCH_DELTA_BIAS` |
| `0x0810ba30` L8831 | `DAT_0810ba30` | `0xffffbfff` | EQ 新增 | `lit_sound_sequence_pitch_bit14_clear_ba30` | `SOUND_SEQUENCE_PITCH_BIT14_CLEAR` |
| `0x0810ba60` L8858 | `DAT_0810ba60` | `0xffff8000` | EQ 新增 | `lit_sound_sequence_pitch_bit15_marker_ba60` | `SOUND_SEQUENCE_PITCH_BIT15_MARKER` |
| `0x0810bb34` L8978 | `DAT_0810bb34` | `0xfffffc00` | EQ 新增 | `lit_sound_sequence_pitch_delta_bias_bb34` | `SOUND_SEQUENCE_PITCH_DELTA_BIAS` |
| `0x0810bb68` L9005 | `DAT_0810bb68` | `0x00000243` | EQ 新增 | `lit_sound_channel_flags_offset_bb68` | `SOUND_CHANNEL_FLAGS_OFFSET` |
| `0x0810bba8` L9041 | `DAT_0810bba8` | `0x03005608` | REF | `lit_sound_freq_slots_bba8` | `gSoundFreqSlots` |
| `0x0810bc0c` L9099 | `DAT_0810bc0c` | `0x00000382` | EQ 新增 | `lit_sound_engine_channel_activity_offset_bc0c` | `SOUND_ENGINE_CHANNEL_ACTIVITY_OFFSET` |

### 主引擎淡变与频率槽 (0x0810bc10..0x0810beb4)

| 槽及原始行号 | 自动名 | 原值 | 种类 | 新槽名 | 表达式 |
|---|---|---|---|---|---|
| `0x0810bc74` L9156 | `DAT_0810bc74` | `0x0000037f` | EQ 新增 | `lit_sound_engine_fade_level_byte_offset_bc74` | `SOUND_ENGINE_FADE_LEVEL_BYTE_OFFSET` |
| `0x0810bc78` L9158 | `DAT_0810bc78` | `0x00000385` | EQ 新增 | `lit_sound_engine_prev_fade_level_offset_bc78` | `SOUND_ENGINE_PREV_FADE_LEVEL_OFFSET` |
| `0x0810bc7c` L9160 | `DAT_0810bc7c` | `0x00000381` | EQ 新增 | `lit_sound_engine_fade_target_level_offset_bc7c` | `SOUND_ENGINE_FADE_TARGET_LEVEL_OFFSET` |
| `0x0810bc80` L9162 | `DAT_0810bc80` | `0x00000389` | EQ 新增 | `lit_sound_engine_sequence_gain_offset_bc80` | `SOUND_ENGINE_SEQUENCE_GAIN_OFFSET` |
| `0x0810bc84` L9164 | `DAT_0810bc84` | `0x0000f7f7` | EQ 新增 | `lit_sound_engine_tick_flags_clear_mask_bc84` | `SOUND_ENGINE_TICK_FLAGS_CLEAR_MASK` |
| `0x0810bc88` L9166 | `DAT_0810bc88` | `0x0000037e` | EQ 新增 | `lit_sound_engine_fade_level_q8_offset_bc88` | `SOUND_ENGINE_FADE_LEVEL_Q8_OFFSET` |
| `0x0810bc94` L9173 | `DAT_0810bc94` | `0x0000f3f7` | EQ 新增 | `lit_sound_engine_fade_zero_flags_clear_mask_bc94` | `SOUND_ENGINE_FADE_ZERO_FLAGS_CLEAR_MASK` |
| `0x0810bd1c` L9246 | `DWORD_0810bd1c` | `0x0000037e` | EQ 新增 | `lit_sound_engine_fade_level_q8_offset_bd1c` | `SOUND_ENGINE_FADE_LEVEL_Q8_OFFSET` |
| `0x0810bd20` L9248 | `DWORD_0810bd20` | `0x0000037f` | EQ 新增 | `lit_sound_engine_fade_level_byte_offset_bd20` | `SOUND_ENGINE_FADE_LEVEL_BYTE_OFFSET` |
| `0x0810bd80` L9300 | `DAT_0810bd80` | `0x03005608` | REF | `lit_sound_freq_slots_bd80` | `gSoundFreqSlots` |
| `0x0810bd84` L9302 | `DAT_0810bd84` | `0x00000382` | EQ 新增 | `lit_sound_engine_channel_activity_offset_bd84` | `SOUND_ENGINE_CHANNEL_ACTIVITY_OFFSET` |
| `0x0810bea0` L9450 | `DWORD_0810bea0` | `0x03005608` | REF | `lit_sound_freq_slots_bea0` | `gSoundFreqSlots` |
| `0x0810bea4` L9452 | `DWORD_0810bea4` | `0x00ffffff` | EQ 新增 | `lit_sound_mixer_active_mask_low24_bea4` | `SOUND_MIXER_ACTIVE_MASK_LOW24` |
| `0x0810bea8` L9454 | `DWORD_0810bea8` | `0x03005644` | REF | `lit_sound_mixer_control_bea8` | `gSoundMixerControl` |
| `0x0810beac` L9456 | `DWORD_0810beac` | `0x00003f3f` | EQ 新增 | `lit_sound_stereo_gains_full_beac` | `SOUND_STEREO_GAINS_FULL` |
| `0x0810beb0` L9458 | `DAT_0810beb0` | `0xffffbf7e` | EQ 新增 | `lit_sound_engine_stop_flags_clear_mask_beb0` | `SOUND_ENGINE_STOP_FLAGS_CLEAR_MASK` |

### 主序列重置、样本参数、延时和包络 (0x0810bec0..0x0810c6a6)

| 槽及原始行号 | 自动名 | 原值 | 种类 | 新槽名 | 表达式 |
|---|---|---|---|---|---|
| `0x0810bff4` L9624 | `DAT_0810bff4` | `0x00003f3f` | EQ 新增 | `lit_sound_stereo_gains_full_bff4` | `SOUND_STEREO_GAINS_FULL` |
| `0x0810bff8` L9626 | `DAT_0810bff8` | `0x0000039f` | EQ 新增 | `lit_sound_engine_prev_primary_gain_offset_bff8` | `SOUND_ENGINE_PREV_PRIMARY_GAIN_OFFSET` |
| `0x0810bffc` L9628 | `DAT_0810bffc` | `0x0000039e` | EQ 新增 | `lit_sound_engine_primary_gain_offset_bffc` | `SOUND_ENGINE_PRIMARY_GAIN_OFFSET` |
| `0x0810c000` L9630 | `DAT_0810c000` | `0x0000039d` | EQ 新增 | `lit_sound_engine_duration_fraction_offset_c000` | `SOUND_ENGINE_DURATION_FRACTION_OFFSET` |
| `0x0810c004` L9632 | `PTR_SOUND3CNT_H_0810c004` | `0x04000072` | REF | `lit_sound3cnt_h_c004` | `SOUND3CNT_H` |
| `0x0810c088` L9708 | `DAT_0810c088` | `0x0000039e` | EQ 新增 | `lit_sound_engine_primary_gain_offset_c088` | `SOUND_ENGINE_PRIMARY_GAIN_OFFSET` |
| `0x0810c19c` L9857 | `DAT_0810c19c` | `0x000083ff` | EQ 新增 | `lit_sound_sequence_sample_entry_mask_c19c` | `SOUND_SEQUENCE_SAMPLE_ENTRY_MASK` |
| `0x0810c1ec` L9903 | `DAT_0810c1ec` | `0xfffffc00` | EQ 新增 | `lit_sound_sequence_pitch_delta_bias_c1ec` | `SOUND_SEQUENCE_PITCH_DELTA_BIAS` |
| `0x0810c3b0` L10155 | `DAT_0810c3b0` | `0xffffafff` | EQ 新增 | `lit_sound_sequence_sample_flags_clear_mask_c3b0` | `SOUND_SEQUENCE_SAMPLE_FLAGS_CLEAR_MASK` |
| `0x0810c3b4` L10157 | `DAT_0810c3b4` | `0xffffefff` | EQ 新增 | `lit_sound_sequence_sample_bit12_clear_c3b4` | `SOUND_SEQUENCE_SAMPLE_BIT12_CLEAR` |
| `0x0810c410` L10206 | `DAT_0810c410` | `0x0000ffff` | KEEP | `lit_sound_sequence_sample_halfword_mask_c410` | 原值 |
| `0x0810c414` L10208 | `DAT_0810c414` | `0x00000fff` | EQ 新增 | `lit_sound_sequence_pitch_offset_limit_c414` | `SOUND_SEQUENCE_PITCH_OFFSET_LIMIT` |
| `0x0810c484` L10268 | `DAT_0810c484` | `0x0000036a` | EQ 新增 | `lit_sound_engine_active_sequence_id_offset_c484` | `SOUND_ENGINE_ACTIVE_SEQUENCE_ID_OFFSET` |
| `0x0810c488` L10270 | `DAT_0810c488` | `0x08194180` | REF | `lit_sound_sequence_set_records_c488` | `sound_sequence_set_records` |
| `0x0810c558` L10384 | `DAT_0810c558` | `0x00000376` | EQ 新增 | `lit_sound_engine_duration_scale_q8_offset_c558` | `SOUND_ENGINE_DURATION_SCALE_Q8_OFFSET` |
| `0x0810c55c` L10386 | `DAT_0810c55c` | `0x0000039d` | EQ 新增 | `lit_sound_engine_duration_fraction_offset_c55c` | `SOUND_ENGINE_DURATION_FRACTION_OFFSET` |
| `0x0810c5e0` L10457 | `DAT_0810c5e0` | `0x084c7368` | REF | `lit_sound_vibrato_sine_q12_c5e0` | `sound_vibrato_sine_q12` |
| `0x0810c5e4` L10459 | `DAT_0810c5e4` | `0x0000010f` | EQ 新增 | `lit_sound_envelope_attack_numerator_base_c5e4` | `SOUND_ENVELOPE_ATTACK_NUMERATOR_BASE` |

### 新增 constants 与标签

所有新 EQ 写入 `constants/iwram.inc` 的本段块。地址型值使用已有 RAM/MMIO 定义或目标 ROM 标签。值相同的非声音常量经检查属于不同语义，如 `0xfffffc00` 的 OAM 掩码与 DMA 1 KiB 位移、`0xffff8000` 的字体或 OAM 掩码、`0x3f3f` 的图层混合、`0xffffbfff` 的显示槽标记、`0x0fff` 的卡表槽字段，以及 `0x010f` 的文字样式。源槽 `0x0810c410` 保留通用低半字掩码 `0x0000ffff`。

| 新等式 | 原值 | 用途 |
|---|---|---|
| `SOUND_ENVELOPE_ATTACK_NUMERATOR_BASE` | `0x0000010f` | 起音包络乘法分子为此值减剩余计数。 |
| `SOUND_CHANNEL_LOOP_COUNTERS_OFFSET` | `0x00000242` | 次级声道 0 的 +0x1e 循环计数，后续记录步长 0x28。 |
| `SOUND_CHANNEL_FLAGS_OFFSET` | `0x00000243` | 次级声道 0 的 +0x1f 标志，后续记录步长 0x28。 |
| `SOUND_ENGINE_ACTIVE_SEQUENCE_ID_OFFSET` | `0x0000036a` | 当前序列组编号，有符号半字，索引 0x24 B 记录。 |
| `SOUND_ENGINE_DURATION_SCALE_Q8_OFFSET` | `0x00000376` | 把主声道延时命令转换为 tick 的 Q8 乘数。 |
| `SOUND_ENGINE_SLOT2_NOTE_OFFSET` | `0x0000037a` | 引擎中的 slot 2 音符参数，次级声道起步时按有符号半字读取。 |
| `SOUND_ENGINE_FADE_LEVEL_Q8_OFFSET` | `0x0000037e` | 当前 Q8 淡变电平半字。 |
| `SOUND_ENGINE_FADE_LEVEL_BYTE_OFFSET` | `0x0000037f` | 当前 Q8 淡变电平半字的整数高字节。 |
| `SOUND_ENGINE_FADE_TARGET_LEVEL_OFFSET` | `0x00000381` | 乘有符号序列增益前的淡变目标电平。 |
| `SOUND_ENGINE_CHANNEL_ACTIVITY_OFFSET` | `0x00000382` | 活动次级声道掩码半字，每声道间隔两位。 |
| `SOUND_ENGINE_PREV_FADE_LEVEL_OFFSET` | `0x00000385` | 主 tick 入口保存的淡变电平高字节。 |
| `SOUND_ENGINE_SEQUENCE_GAIN_OFFSET` | `0x00000389` | 次级序列的增益值，汇合点从 +0x384 复制。 |
| `SOUND_ENGINE_DURATION_FRACTION_OFFSET` | `0x0000039d` | Q8 延时累加器的小数余量字节。 |
| `SOUND_ENGINE_PRIMARY_GAIN_OFFSET` | `0x0000039e` | 主声道增益，0xfb 命令写入。 |
| `SOUND_ENGINE_PREV_PRIMARY_GAIN_OFFSET` | `0x0000039f` | 上一次主声道增益，重置为 0x80。 |
| `SOUND_SEQUENCE_PITCH_OFFSET_LIMIT` | `0x00000fff` | 主序列的音高偏移上限，超过则清零基值。 |
| `SOUND_STEREO_GAINS_FULL` | `0x00003f3f` | 左右输出增益字节均为 0x3f。 |
| `SOUND_SEQUENCE_SAMPLE_ENTRY_MASK` | `0x000083ff` | 样本表半字保留位 0..9 和位 15。 |
| `SOUND_ENGINE_FADE_ZERO_FLAGS_CLEAR_MASK` | `0x0000f3f7` | 淡变差值和低电平半字节为零时清控制位 3、10、11。 |
| `SOUND_ENGINE_TICK_FLAGS_CLEAR_MASK` | `0x0000f7f7` | 主 tick 开始时清控制半字位 3、11。 |
| `SOUND_MIXER_ACTIVE_MASK_LOW24` | `0x00ffffff` | 混音控制字只接收剔除另一槽掩码后的低 24 位。 |
| `SOUND_SEQUENCE_PITCH_BIT15_MARKER` | `0xffff8000` | 将输入字节写成带位 15 标记的输出半字。 |
| `SOUND_SEQUENCE_SAMPLE_FLAGS_CLEAR_MASK` | `0xffffafff` | 样本表半字清位 12、14。 |
| `SOUND_ENGINE_STOP_FLAGS_CLEAR_MASK` | `0xffffbf7e` | 停止序列的输出路径清控制半字位 0、7、14。 |
| `SOUND_SEQUENCE_PITCH_BIT14_CLEAR` | `0xffffbfff` | 从已保存音高半字清位 14。 |
| `SOUND_SEQUENCE_SAMPLE_BIT12_CLEAR` | `0xffffefff` | 选中的样本半字先置位 15，再清位 12。 |
| `SOUND_SEQUENCE_PITCH_DELTA_BIAS` | `0xfffffc00` | 从编码的相对音高减去 0x400。 |

| ROM 地址 | USER/GAS 标签 |
|---|---|
| `0x08194180` | `sound_sequence_set_records` |
| `0x084c7368` | `sound_vibrato_sine_q12` |
| `0x084c7648` | `sound_channel_dma_slot_map` |

### FUNC_RENAME

无。两现名与实际调用和行为一致。

### PLATE (R5)

- 旧次级声道 plate 的 `OBJ output` 更正为栈上声音更新记录，`0xef` 是命令分组阈值，`0xf6` 更新 +0x24 而非序列跳转。
- 旧引擎 plate 对声道数、共享栈帧转接和频率槽写入有误，改为区别 16 个主序列记录、8 个次级声道以及软件混音输出。

- `0x0810b4a8` Advance secondary sequencer channel r1 (0..7) in the sound engine at r0. Its state starts at r0 + 0x224 + 0x28 * r1. Write a 12-byte channel output update record at r2. Skip a channel with state byte +0x1f bit 7 clear. Handle channel initialization, stop requests and the per-channel wait counter at +0xc. During a DMA wait, use sound_channel_dma_slot_map and gSoundDmaSourceSlots + 0xe bit 7. When the delay reaches zero, interpret commands for pitch, gain, waits, loops and branches and save the stream cursor. A still-active channel sets bit 2 * r1 in the engine activity mask at +0x382 and contributes its +0x24 byte to the minimum at engine +0x384.
- `0x0810bc10` Advance one sound engine tick with r0 as the engine state. Save the current fade level byte, smooth the Q8 level toward the scaled target, and update the engine control halfword at +0x364. Reconcile the first two gSoundFreqSlots records with channel activity and store the packed gSoundMixerControl word. Handle stop and initialization paths, then step the 16 primary sequence records with their delay counters, command streams, sample settings, vibrato, and gain envelopes. Build per-channel 12-byte output updates on the stack. Paths that proceed to output continue in tick_sound_all_channels with this frame, which also advances the eight secondary channels when enabled. Early exit paths use restore_sound_engine_high_regs.

## carve 计划 (R7)

| 范围 | 证据与处理 |
|---|---|
| `[0x084c7648,0x084c7650)` | 全 ROM 每 2 B 对齐 raw 命中 `0x0810b6bc`、`0x0810dc74`、`0x0810dcb0`，Thumb 门位值命中 0。命中源从表内 `[channel]` 取 DMA 源槽，继而按 stride 0x1c 访问 `gSoundDmaSourceSlots`。在 `asm/rom.s` 切已有 0x88 B 区间，保留前 0x10 B 与后 0x70 B，用 `sound_channel_dma_slot_map: .byte 0, 0, 0, 0, 11, 10, 9, 8` 结构化该数组。0 表示本段的等待分支跳过 DMA 探测。 |
| `0x08194180` | 表头 raw 命中 `0x0810c488`、`0x0810cf00`。表首指针与随后 16 项 u16 分别由 `0x0810ce78..0x0810ce8e` 读取，stride 为 0x24。首指针指向 `0x081944e0`，与从表头算出的 24 条记录范围相接，完整表界保留 F24 核验。候选范围内部另有 `0x08d70698 → 0x0819428a` 的数据区 word 命中。本段仅给已有 F24 数据单元 `DWORD_08194180` 接通 `sound_sequence_set_records`。 |
| `[0x084c7368,0x084c7568)` | 全 ROM 对齐 raw 命中 `0x0810c5e0`，Thumb 门位值命中 0。相位 0/64/128/192 分别取 0/4096/0/-4096，组内符号对称，消费者按字节相位索引 256 个 s16 项。给已有 F24 数据单元接通 `sound_vibrato_sine_q12`，F24 再核对整个区间。 |

`ref_scan.py` 查 `0x08194180` 段内的目标回报 REFERENCED。对两处 `0x084c...` 目标的 word 索引超出工具现有上界，以上结论取全 ROM 对齐扫描与实际消费者，不以工具的 ZERO 作为分类证据。

## disasm 计划 (R4) 与 §5.1

段内均无。下一段地址仍为 `0x0810c6a6`。主引擎在本段末尾用条件分支进入该共享输出入口，两处较早的 BL 也沿共享 r9 和外层 0xe0 B 栈帧转入该处。取值位于 `0x0810c7a4..0x0810c7b0` 的字面量按槽地址留至 Seg-6，届时复用本段偏移名称。

## 消费者证据 (R6)

- **次级声道字段（高）**。 `asm/23_sound_cardlist_libc.s` L8064..8078 建立 0x224 + 0x28×channel 状态槽，L8121..8159 读取有符号参数 +0x37a 并设置 slot 2 音符。L8284..8312 以 `sound_channel_dma_slot_map` 查 DMA 槽并根据 +0xe 位 7 等待。
- **次级命令组（高）**。 同文件 L8403..8413 写目标声道 +0x1e 计数，L8481..8504 在 0xfc 组读写当前声道同一字段。L8506..8524 处理 0xfa/0xfb 的四字节跳转目标与返回位置，L8550..8598 写增益比例 +0x20，L8363..8368 的 0xf6 写 +0x24，L9061..9064 和 L9080..9089 分别消费这两个字段。L8982..9003 更新目标声道 +0x1f bit 4。L9071..9079 把每声道偶数位写到 +0x382；L9249..9258 读该半字高字节用于频率槽掩码。
- **有符号音高与声像（高）**。 同文件 L8693..8710、L8731..8753、L8955..8975、L9886..9917 使用 `-0x400` 解码音高偏移。L8737..8744 清基准音高半字的 bit 14，L8846..8854 把 bit 15 标记放入输出半字。L8530..8549 与 L9935..9963 按比例写左右两个增益字节，L10649..10693 的输出阶段比较两增益并选择声像路由。
- **包络淡变和混音（高）**。 同文件 L9112..9213 对 +0x37e 的 Q8 电平做有界步进，+0x37f 高字节为当前整数电平，+0x385 保存其快照。+0x381 乘 +0x389 的有符号序列增益后得到目标，后者由 L10643..10648 从各次级声道汇总值复制。L9368..9388 按掩码组合生成 `gSoundMixerControl`。
- **主序列参数（高）**。 同文件 L9833..9853 按 `0x83ff` 过滤样本半字，L10115..10157 清选中样本的标志位，L10195..10214 处理音高偏移阈值；L10225..10256 从 +0x36a 和声道索引求 0x24 B 描述记录内的偏移。L10324..10335 使用 +0x376 的 Q8 乘数与 +0x39d 余量计算延时。L10387..10413 的相位查表是有符号 Q12 振动，L10424..10438 用 `0x10f` 计算起音包络的增益。
- **音频输出与地址序（高）**。 同文件 L10295..10335 更新主序列 32 B 记录的游标和等待，L10551..10561 推进下一声道或进共享尾部；L10594..10630 八个调用填 12 B 间隔的栈记录。Ghidra 地址外的辅助字段和 F24 数据结构保留其所属段复核。本段未选图形资产。

## 求助

本段无。
