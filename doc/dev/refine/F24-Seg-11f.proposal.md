# Refine Proposal: F24-Seg-11f  [0x084bf110..0x084c7638)

模块 `asm/24_libc_runtime.s` L10731..10883。路线图 `doc/dev/refine/24_libc_runtime.md` §5。机器计划在 `output/ghidra-runs/F24-Seg-11f/plan.json`。

## 段测绘

区间共 34,088 B，0 个函数、71 个 `.word` 共 284 B、2 个 `.hword` 共 4 B、25 个继承原始块共 33,800 B。现有 ROM USER 根共 9 个，无自动名槽。`sound_stereo_gain_by_level` 此前以 ROM 等址符号接入，实际表首 `0x084bf128` 在本段原位显式定义。

| 结构范围 `[首,尾)` | 规模 | 布局及用途 |
|---|---:|---|
| `[0x084bf110,0x084bf128)` | 12 × u16 | `sound_psg_noise_parameters`；通道 4 的参数半字，保留末项 0。 |
| `[0x084bf128,0x084c3128)` | 256 × 64 × u8 | `sound_stereo_gain_by_level`；输出电平为行、声道增益为列。具名原 ROM 数组。 |
| `[0x084c3128,0x084c4128)` | 16 × 256 × u8 | `sound_packed_nibble_scale_table`；已核验的双半字节缩放数据。具名原 ROM 数组。 |
| `[0x084c4128,0x084c5928)` | 3,072 × u16 | `sound_sample_pitch_q12_scale_table`；有符号索引 -1536..1535，原 `sound_sample_pitch_q12_scales` 对应索引 0。 |
| `[0x084c5928,0x084c6e28)` | 2,688 × u16 | `sound_psg_pitch_settings`；常规 PSG 音高设置。 |
| `[0x084c6e28,0x084c7368)` | 84 × 8 × u16 | `sound_psg_pitch_grouped_settings`；按 84 个半音分组的次组设置。 |
| `[0x084c7368,0x084c7568)` | 256 × s16 | `sound_vibrato_sine_q12`；Q12 正弦相位。 |
| `[0x084c7568,0x084c7572)` | 5 × u16 | `sound_timer_rate_q12_scales`；速率编号用 Q12 延迟偏移比率。 |
| `[0x084c7572,0x084c7624)` | 89 × u16 | `sound_adpcm_step_size_table`；IMA ADPCM 步长。 |
| `[0x084c7624,0x084c7634)` | 16 × s8 | `sound_dma_reset_data`；复制到 IWRAM 后供 ADPCM 解码使用。 |
| `[0x084c7634,0x084c7648)` | 5 × u32 | `sound_timer0_reload_values`；首项本段，尾四项在 asm/rom.s。 |

## 数据块分类 (Rule 2/3)

标准 `ref_scan.py` 的 word 索引只覆盖低于 `0x08200000` 的目标。对此段以 `python output/ghidra-runs/scan-rom-blocks.py output/ghidra-runs/F24-Seg-11f/raw-blocks-input.json output/ghidra-runs/F24-Seg-11f/raw-blocks-full-refs.json` 使用其四类扫描逻辑和完整 ROM 每 2 B 对齐 word 索引。25 个旧块得到 `1 REFERENCED / 12 NEEDS_REVIEW / 12 ZERO`。拆分后按 11 个完整表重扫得到 `9 REFERENCED / 2 NEEDS_REVIEW`。全表报告在同一输出目录的 `verified-object-refs.json`，以下是旧块 word 命中计数，奇偶表示原目标值低位。

| 继承块与当前源码行 | 全 ROM 判定 | WORD 偶 / 奇 |
|---|---|---:|
| `0x084bf114 +0xfc` L10733 | REFERENCED | 1 / 0 |
| `0x084bf224 +0x13dd` L10739 | NEEDS_REVIEW | 42 / 24 |
| `0x084c0601 +0x28` L10740 | ZERO | 0 / 0 |
| `0x084c0629 +0x223` L10743 | NEEDS_REVIEW | 3 / 1 |
| `0x084c084c +0x1d` L10744 | NEEDS_REVIEW | 1 / 0 |
| `0x084c0869 +0x254` L10746 | NEEDS_REVIEW | 1 / 0 |
| `0x084c0abd +0x2c` L10747 | ZERO | 0 / 0 |
| `0x084c0ae9 +0x351` L10750 | NEEDS_REVIEW | 1 / 1 |
| `0x084c0e3a +0x2f` L10751 | ZERO | 0 / 0 |
| `0x084c0e69 +0x273f` L10754 | NEEDS_REVIEW | 11 / 9 |
| `0x084c35a8 +0x81` L10755 | ZERO | 0 / 0 |
| `0x084c3629 +0x5f` L10764 | ZERO | 0 / 0 |
| `0x084c3688 +0xa1` L10765 | ZERO | 0 / 0 |
| `0x084c3729 +0x4f` L10776 | ZERO | 0 / 0 |
| `0x084c3778 +0xb1` L10777 | ZERO | 0 / 0 |
| `0x084c3829 +0x4f` L10789 | ZERO | 0 / 0 |
| `0x084c3878 +0xb1` L10790 | NEEDS_REVIEW | 0 / 1 |
| `0x084c3929 +0x1107` L10802 | NEEDS_REVIEW | 8 / 3 |
| `0x084c4b20 +0x208` L10863 | ZERO | 0 / 0 |
| `0x084c4d2c +0xbfc` L10866 | NEEDS_REVIEW | 2 / 3 |
| `0x084c592c +0x1a3c` L10869 | NEEDS_REVIEW | 1 / 3 |
| `0x084c736c +0x1fc` L10872 | NEEDS_REVIEW | 2 / 0 |
| `0x084c756a +0x8` L10875 | ZERO | 0 / 0 |
| `0x084c7574 +0xb0` L10878 | NEEDS_REVIEW | 0 / 1 |
| `0x084c7628 +0xc` L10881 | ZERO | 0 / 0 |

已证代码池命中见下表。额外 `asm:subs`、`asm:orrs` 和 `asm:ldr` 的字形来自两个连续 Thumb 半字拼成的四字节，例如 `0x0810e6dc..0x0810e6df` 的 `subs` 加 `lsrs`、`0x0810e64c..0x0810e64f` 的 `orrs` 加 `lsrs`、`0x080dceee..0x080dcef1` 的 `ldr` 加 `lsrs`。两个还未定位到直接读取器的表有数据区 word 匹配，均按 `NEEDS_REVIEW` 保留全部原字节与符号目标。原始碎片全部被重新定型数据覆盖，无函数间孤块。

| 完整表首或读基址 | 明确来源代码池 |
|---|---|
| `0x084bf110` | `0x0810c924` |
| `0x084bf128` | `0x0810c988` |
| `0x084c4d28` | `0x0810ca34`、`0x0810d76c` |
| `0x084c5928` | `0x0810c808`、`0x0810c84c`、`0x0810c8b8` |
| `0x084c7368` | `0x0810c5e0` |
| `0x084c7568` | `0x0810b1cc`、`0x0810de78` |
| `0x084c7572` | `0x0810e3e8` |
| `0x084c7624` | `0x0810afb8` 经 DMA 读整个块 |
| `0x084c7634` | `0x0810b1c4` |

## 结构化及既有引用 (R1/R3/R5/R7)

`inline_data` 在原位定义说明中的 10 个精确范围。通道噪声、音高、频率、正弦及步长按 `.hword` 原值组装，调整表按 `.byte`，当前模块内的 Timer 首项按 `.word`。两个 byte 查表以 Ghidra 定长数据和 GAS 具名 `.incbin "roms/2343.gba"` 原址切片保存，布局和 SHA256 均机器核验。`sound_stereo_gain_by_level` 切换为原址实体标签，原同址 fallback 等值定义由导出器同步。9 个既有根及其 25 条实际入边保留，逐项回读原来源、目标、类型、操作数、主标记。新增表界标签是已独立核验的起点。

只读工程盘点的 65 个 `/undefined *` 旧数据项为同值 DEFAULT DATA operand 0 主引用。5 个源在已证 stereo gain 的四字节区，60 个源恰为两个相邻有符号索引 u16 Q12 值。逐项核对后仅清除计划中 65 个精确假出边和旧误类型。另有 8 个 `/string` 旧误类型，4 个在 gain、4 个在 packed nibble 数值数组。清单核对各地址、类型、长度和 SHA256 后重定型。两种情况都按原址生成相同数据，段外源或其他原引用不受误类型处理。

| 原 `/string` 起址 | 长度 | 已证对象 |
|---|---:|---|
| `0x084c0601` | 40 B | stereo gain |
| `0x084c084c` | 29 B | stereo gain |
| `0x084c0abd` | 44 B | stereo gain |
| `0x084c0e3a` | 47 B | stereo gain |
| `0x084c35a8` | 129 B | packed nibble |
| `0x084c3688` | 161 B | packed nibble |
| `0x084c3778` | 177 B | packed nibble |
| `0x084c3878` | 177 B | packed nibble |

数据说明在计划 `comments` 的 PRE 字段，全部为 ASCII。无函数改名、反汇编、新常量或 §5.1 登记。

## Timer 0 跨模块 carve (R7)

保留模块结束在 `0x084c7638`。将 `asm/rom.s:143` 的整个原 `.incbin "roms/2343.gba", 0x4C7638, 0x10` 替换为同址 `sound_timer0_reload_values_tail` 与原 4 个 u32。原地址相加仍与本模块尾 `0x084c7634` 首项连续，并紧接既有 `0x084c7648 sound_channel_dma_slot_map`。

| 编号 | ROM 槽 | reload 原值 | 计时周期 ticks | 本段 Q12 延迟比率 |
|---:|---|---|---:|---|
| 0 | `0x084c7634` | `0x0000fce2` | 798 | `0x1000` |
| 1 | `0x084c7638` | `0x0000fc64` | 924 | `0x0dd1` |
| 2 | `0x084c763c` | `0x0000fbd8` | 1,064 | `0x0c00` |
| 3 | `0x084c7640` | `0x0000fb1a` | 1,254 | `0x0a2e` |
| 4 | `0x084c7644` | `0x0000f9c4` | 1,596 | `0x0800` |

## 消费者证据 (R6)

- high。`asm/23_sound_cardlist_libc.s` 的 `0x0810c8fe..0x0810c90a` 用有符号通道索引乘二，从 `sound_psg_noise_parameters` 读一个 u16 后写 `SOUND4CNT_H`。十二个原半字位于下一已证表首之前，前 11 项为 `0x8010..0x80b0`，末项为 0。
- high。`0x0810c94a..0x0810c960` 读输出电平 byte 乘 64，再以左右增益 byte 分别索引 `sound_stereo_gain_by_level`。位宽对应 256 行，原 ROM 的 256×64 字节逐行单调不减、首列为 0、末列等于行编号。实测范围止于 `0x084c3128`。
- high（布局）。`0x084c3128..0x084c4128` 的 4,096 个原字节全部匹配 `((g*(x>>4)//15)<<4) | (g*(x&15)//15)`，其中 `g=0..15`、`x=0..255`。确认它由两个独立缩放的 4 位值组字。尚无直接代码消费者证据，按已证数值和物理边界保留，具体运行时用途未定。
- high。`0x0810c9de..0x0810c9ea` 及 `0x0810d726..0x0810d732` 以 `0x084c4d28` 为索引零的基址取 u16 Q12 倍率，再乘播放值并右移 12。完整 3,072 个值逐项匹配 `round(4096*2^(i/384))`，`i=-1536..1535`。据此闭合前段曾保留的 `0x084c4a30 -> 0x0813080f`（Seg-11b）和 `0x084c4a34 -> 0x081a0816`（Seg-11c）两条默认入边。两处各为连续的两个 u16 倍率值，本段按精确旧源和旧目标清除误类型出边，原前段采样或音序字节、源码和地址保持。
- high。`0x0810c7de..0x0810c800`、`0x0810c838..0x0810c85a` 和 `0x0810c892..0x0810c8a0` 分别按两字节索引取得 PSG 设置或低 11 位频率。主表全部 2,688 项为 `0x8000 | F(i)`，`F(i)=floor(2048-131072/(440*2^(-33/12+i/384)))`。后续 84×8 项逐组以 `i=32*n`，前四列为 `max(F(i-32),min(F(i)-j,F(i-j)))`，后四列为 `min(F(i+32),max(F(i)+j,F(i+j)))`，`j=0..3`，均带 bit 15。全组与原 ROM 精确相等，定位出 `0x084c6e28` 组界，尚无直接读者证据。
- high。`0x0810c560..0x0810c576` 将 byte 相位作为 u8 下标，`ldrsh` 读正弦后乘振幅并右移 12。256 个 s16 逐项匹配 `trunc(4096*sin(2*pi*i/256))`，四个四分之一位置分别为 `0/4096/0/-4096`。
- high。`0x0810e240..0x0810e24c` 将步长索引乘二取得 u16，`0x0810e288..0x0810e29c` 从 IWRAM 已初始化副本取带符号调整字节并将新索引夹到 `0..88`。源 `0x084c7624` 对应 `0x0810af48..0x0810af74` 的 DMA3 八半字拷贝。其 16 个 s8 为两遍 `(-1,-1,-1,-1,2,4,6,8)`。
- high。`set_sound_timer_rate` 在 `0x0810b16e..0x0810b17e` 将越界编号折回 0，在 `0x0810b184..0x0810b192` 用编号乘四读取 reload，设置启用位并写 TM0。`0x0810b194..0x0810b1a8` 同号读取 u16 延迟缩放值用于 3 个槽，`0x0810de58..0x0810de6e` 同样消费此表。计时周期为 `65536-reload`，本段 5 项为 `floor(4096*798/period)`，既有 `0x084c76b0` 的播放倍率为 `floor(4096*period/798)`。

## 求助

无。
