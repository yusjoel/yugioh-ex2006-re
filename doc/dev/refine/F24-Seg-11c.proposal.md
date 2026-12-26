# Refine Proposal: F24-Seg-11c  [0x08194180..0x081d7ea0)

模块 `asm/24_libc_runtime.s` L8405..9109。路线图 `doc/dev/refine/24_libc_runtime.md` §5。落地计划在 `output/ghidra-runs/F24-Seg-11c/plan.json`。

## 段测绘

区间共 277,792 B，0 函数，655 个原有 `.word` 共 2,620 B，48 个原始块共 275,172 B。继承 1 个自动名 `DWORD_08194184`。首址是 `sound_sequence_set_records`，下一段 `sound_sample_pointer_table` 从 `0x081d7ea0` 开始。

| 区间 | 大小 | 原位结构 |
|---|---:|---|
| `[0x08194180,0x081944e0)` | 864 B | 24 个 0x24 B 主音序描述记录。每条 u32 流基址以及 16 个 u16 通道字节偏移。 |
| `[0x081944e0,0x081d7e99)` | 276,921 B | 24 个主音序命令流对象，按头指针和通道边界验证并使用原 ROM 切片。 |
| `[0x081d7e99,0x081d7ea0)` | 7 B | 原 ROM 全零，单独表示为 `.zero 0x7`。 |

## 数据块分类 (Rule 2/3)

标准模块扫描覆盖 27 个 `ROM_INCBIN`。另对全部 21 个 `.byte` 执行独立 `--block`。综合 `blocks=48 REFERENCED=2 NEEDS_REVIEW=10 ZERO=36`，没有真实 B/BL 入口。表中按 word 目标的原地址奇偶计数，奇数本身不确定数据或代码。落地期保留原输出 `output/ghidra-runs/F24-Seg-11c/ref-scan.log`，命令可从下表逐址重跑。

| 继承块与当前源码行 | 标准判定 | WORD 偶 / 奇 | 重切后所覆盖的范围 |
|---|---|---:|---|
| `0x08194188 +0x3604` `ROM_INCBIN` L8409 | REFERENCED | 10 / 5 | 描述表、流 00..05 |
| `0x081977a0 +0xbc` `ROM_INCBIN` L8415 | ZERO | 0 / 0 | 流 05 |
| `0x08197870 +0x1e4` `ROM_INCBIN` L8421 | NEEDS_REVIEW | 1 / 0 | 流 05 |
| `0x08197a6c +0x2f0` `ROM_INCBIN` L8428 | ZERO | 0 / 0 | 流 05 |
| `0x08197d7c +0x25a68` `ROM_INCBIN` L8437 | REFERENCED | 241 / 191 | 流 05..15 |
| `0x081bd7fc +0x1d4` `ROM_INCBIN` L8444 | ZERO | 0 / 0 | 流 15 |
| `0x081bd9e8 +0x15c` `ROM_INCBIN` L8451 | ZERO | 0 / 0 | 流 15 |
| `0x081bdb5c +0x114` `ROM_INCBIN` L8458 | NEEDS_REVIEW | 0 / 1 | 流 15 |
| `0x081bdc84 +0x214` `ROM_INCBIN` L8464 | ZERO | 0 / 0 | 流 15 |
| `0x081bdeac +0x20` `ROM_INCBIN` L8470 | ZERO | 0 / 0 | 流 15 |
| `0x081bdee0 +0x2e7c` `ROM_INCBIN` L8476 | NEEDS_REVIEW | 14 / 14 | 流 15..16 |
| `0x081c0d70 +0x8c` `ROM_INCBIN` L8482 | ZERO | 0 / 0 | 流 16 |
| `0x081c0e10 +0x2b8` `ROM_INCBIN` L8488 | NEEDS_REVIEW | 3 / 5 | 流 16 |
| `0x081c10dc +0x1e8` `ROM_INCBIN` L8494 | NEEDS_REVIEW | 3 / 2 | 流 16 |
| `0x081c12d8 +0x18` `ROM_INCBIN` L8500 | ZERO | 0 / 0 | 流 16 |
| `0x081c1318 +0x28` `ROM_INCBIN` L8511 | ZERO | 0 / 0 | 流 16 |
| `0x081c1354 +0x4` `.byte` L8517 | ZERO | 0 / 0 | 流 16 |
| `0x081c137c +0x37b0` `ROM_INCBIN` L8527 | NEEDS_REVIEW | 45 / 37 | 流 16..17 |
| `0x081c4b94 +0x14` `ROM_INCBIN` L8554 | ZERO | 0 / 0 | 流 17 |
| `0x081c4c00 +0x4` `.byte` L8577 | ZERO | 0 / 0 | 流 17 |
| `0x081c4c20 +0x4` `.byte` L8585 | ZERO | 0 / 0 | 流 17 |
| `0x081c4c6c +0x4` `.byte` L8604 | ZERO | 0 / 0 | 流 17 |
| `0x081c4c9c +0x4` `.byte` L8616 | ZERO | 0 / 0 | 流 17 |
| `0x081c4d18 +0x4` `.byte` L8647 | ZERO | 0 / 0 | 流 17 |
| `0x081c4d44 +0x4` `.byte` L8658 | ZERO | 0 / 0 | 流 17 |
| `0x081c4d94 +0x4` `.byte` L8678 | ZERO | 0 / 0 | 流 17 |
| `0x081c4db0 +0x4` `.byte` L8685 | ZERO | 0 / 0 | 流 17 |
| `0x081c4e10 +0x10` `.byte` L8709 | ZERO | 0 / 0 | 流 17 |
| `0x081c4e8c +0x4` `.byte` L8737 | ZERO | 0 / 0 | 流 17 |
| `0x081c4ef8 +0x14` `ROM_INCBIN` L8764 | ZERO | 0 / 0 | 流 17 |
| `0x081c4f64 +0x4` `.byte` L8787 | ZERO | 0 / 0 | 流 17 |
| `0x081c4f84 +0x4` `.byte` L8795 | ZERO | 0 / 0 | 流 17 |
| `0x081c4fd0 +0x4` `.byte` L8814 | ZERO | 0 / 0 | 流 17 |
| `0x081c5000 +0x4` `.byte` L8826 | ZERO | 0 / 0 | 流 17 |
| `0x081c507c +0x4` `.byte` L8857 | ZERO | 0 / 0 | 流 17 |
| `0x081c50a8 +0x4` `.byte` L8868 | ZERO | 0 / 0 | 流 17 |
| `0x081c50f8 +0x4` `.byte` L8888 | ZERO | 0 / 0 | 流 17 |
| `0x081c5114 +0x4` `.byte` L8895 | ZERO | 0 / 0 | 流 17 |
| `0x081c5174 +0x10` `.byte` L8919 | ZERO | 0 / 0 | 流 17 |
| `0x081c51f0 +0x4` `.byte` L8947 | ZERO | 0 / 0 | 流 17 |
| `0x081c525c +0x9dcc` `ROM_INCBIN` L8974 | NEEDS_REVIEW | 73 / 98 | 流 17..20 |
| `0x081cf09c +0x244` `ROM_INCBIN` L9004 | NEEDS_REVIEW | 1 / 1 | 流 20 |
| `0x081cf318 +0x2c` `ROM_INCBIN` L9019 | ZERO | 0 / 0 | 流 20 |
| `0x081cf3a8 +0x38` `ROM_INCBIN` L9045 | ZERO | 0 / 0 | 流 20 |
| `0x081cf428 +0xbc` `ROM_INCBIN` L9064 | NEEDS_REVIEW | 1 / 0 | 流 20 |
| `0x081cf544 +0x114` `ROM_INCBIN` L9089 | ZERO | 0 / 0 | 流 20 |
| `0x081cf678 +0x60` `ROM_INCBIN` L9098 | ZERO | 0 / 0 | 流 20 |
| `0x081cf700 +0x87a0` `ROM_INCBIN` L9109 | NEEDS_REVIEW | 46 / 48 | 流 20..23、尾零 |

补充按完整描述表和 24 个流基址扫描，共 25 个对象。报告 `3 REFERENCED / 22 NEEDS_REVIEW`，其中 24 条记录头的 word 均逐项指向下表的流基址。描述表首的代码池入边为 `0x0810c488` 和 `0x0810cf00`。全对象报告含原始匹配的 `controller-object-refs.json` 在同目录。旧片段的 `ZERO` 多为从所在资产对象入口相对寻址的内部字节。各对象的结构取自描述表和读取器，因此对 48 块统一按 R7 原位覆盖。尾零另扫 `--block 0x081d7e99:0x7 --expect-zero` 返回 `ZERO`，退出 0。

## 描述记录和流指针 (R1/R3/R7)

保留首址 `sound_sequence_set_records`。记录 01..23 使用 `sound_sequence_set_NN_record`。每记录的 +0 在 Ghidra 用 u32 并添加对同值流地址的 USER DATA 引用，GAS `.word` 用相应的 `sound_sequence_set_NN_stream`。其余 +4..+0x23 是 16 个 u16，Ghidra/GAS 按半字表示并保留原值。`0x08194184` 的旧 `DWORD_08194184` 原值 `0x000e0000`，实际是通道 0 和 1 的偏移。该处按精确 `[0x08194184,0x08194188)` 重新定型为两个半字，偏移表首名 `sound_sequence_set_00_channel_offsets`。原分析型 DATA 入边继续连接 `0x08194184` 和 `0x08194186`。后一个半字以 USER 名 `sound_sequence_set_00_channel_1_offset` 表示，替代副本导出生成的 `WORD_08194186`。

| ID | 记录首址暨指针槽 | 既有流指针 / 新流首 | 流尾 (开区间) | 载荷大小 | 最大通道偏移 |
|---:|---|---|---|---:|---:|
| 00 | `0x08194180` | `0x081944e0` | `0x0819568d` | 4,525 B | `0x11ab` |
| 01 | `0x081941a4` | `0x0819568d` | `0x081956ce` | 65 B | `0x3f` |
| 02 | `0x081941c8` | `0x081956ce` | `0x0819570b` | 61 B | `0x3b` |
| 03 | `0x081941ec` | `0x0819570b` | `0x08195748` | 61 B | `0x3b` |
| 04 | `0x08194210` | `0x08195748` | `0x081970fa` | 6,578 B | `0x19b0` |
| 05 | `0x08194234` | `0x081970fa` | `0x08199bb3` | 10,937 B | `0x2ab7` |
| 06 | `0x08194258` | `0x08199bb3` | `0x0819bc78` | 8,389 B | `0x20c3` |
| 07 | `0x0819427c` | `0x0819bc78` | `0x0819d100` | 5,256 B | `0x1486` |
| 08 | `0x081942a0` | `0x0819d100` | `0x081a2214` | 20,756 B | `0x5112` |
| 09 | `0x081942c4` | `0x081a2214` | `0x081a5abd` | 14,505 B | `0x38a7` |
| 10 | `0x081942e8` | `0x081a5abd` | `0x081ab88a` | 24,013 B | `0x5dcb` |
| 11 | `0x0819430c` | `0x081ab88a` | `0x081af91a` | 16,528 B | `0x408e` |
| 12 | `0x08194330` | `0x081af91a` | `0x081b4286` | 18,796 B | `0x496a` |
| 13 | `0x08194354` | `0x081b4286` | `0x081b870c` | 17,542 B | `0x4484` |
| 14 | `0x08194378` | `0x081b870c` | `0x081bc1a4` | 15,000 B | `0x3a96` |
| 15 | `0x0819439c` | `0x081bc1a4` | `0x081bfc25` | 14,977 B | `0x3a7f` |
| 16 | `0x081943c0` | `0x081bfc25` | `0x081c2e33` | 12,814 B | `0x320c` |
| 17 | `0x081943e4` | `0x081c2e33` | `0x081c6d43` | 16,144 B | `0x3f0e` |
| 18 | `0x08194408` | `0x081c6d43` | `0x081ca0ae` | 13,163 B | `0x3369` |
| 19 | `0x0819442c` | `0x081ca0ae` | `0x081ce29e` | 16,880 B | `0x41ee` |
| 20 | `0x08194450` | `0x081ce29e` | `0x081d0f24` | 11,398 B | `0x2c84` |
| 21 | `0x08194474` | `0x081d0f24` | `0x081d4735` | 14,353 B | `0x380f` |
| 22 | `0x08194498` | `0x081d4735` | `0x081d7e60` | 14,123 B | `0x3729` |
| 23 | `0x081944bc` | `0x081d7e60` | `0x081d7e99` | 57 B | `0x37` |

24 个流基址严格递增，16 偶 8 奇。Ghidra DATA 目标和 GAS `.word` 保持原始字节地址。384 个半字均落在相应对象内，各记录正好一项偏移 0。每组最大偏移之后有两字节末通道标记，末字节 `0xfd` 由 F23 读取器关闭该通道。前 23 组的此标记止于下一组基址，末组止于 `0x081d7e99`。

24 个流在 Ghidra 用定长数组保留同址。GAS 针对每个名字直接引用 `.incbin "roms/2343.gba", <offset>, <length>`，计划只提供原址、长度和 SHA256。末尾另输出 `.zero 0x7`。不展开音乐或命令载荷。全段 864 B 记录、276,921 B 载荷和 7 B 尾零无缺口、无重叠，右端保持主采样指针表原址。

## 既有 Ghidra 引用保护

只读审计确认全段有两处 `/dword` 定义和 653 处 `/undefined *`，无指令、函数、旧注释或 equate。653 个 `/undefined *` 都在 24 个流的原有效载荷内部，基线 `.word` 和 ROM 源字逐项等于该数据项的现有段外引用目标。每项原边为 `DEFAULT DATA operand 0` 的主引用，目标按原值分为 492 个 `08xxxxxx` 和 161 个 `09xxxxxx`。定型为定长数组后，同址恢复这 653 条既有引用并逐项回读，避免修改当前证据未能区分的引用。源码从原 ROM 读取相同的有效载荷。

旧入边 guard 将写前和写后的下列 9 条引用逐项比较源、目标、操作数、类型、主引用标志。后两条落在有效载荷内部并列入 `preserved_payload_refs`。`0x084c4a34` 的原字由音高 Q12 表索引 -378 与 -377 的两个 u16 组成，和播放地址形状重合；`0x09d7e370` 仍处于 `asm/rom.s:991` 的原数据区，保留现有引用。

| 段外源 | 段内目标 | 现类型与操作数 | 主引用 |
|---|---|---|---|
| `0x0810ce78` | `0x08194180` | `ANALYSIS DATA`，operand 0 | 是 |
| `0x0810c456` | `0x08194180` | `ANALYSIS DATA`，operand 1 | 是 |
| `0x0810c488` | `0x08194180` | `USER_DEFINED DATA`，operand 0 | 是 |
| `0x0810cf00` | `0x08194180` | `USER_DEFINED DATA`，operand 0 | 是 |
| `0x0810ce7a` | `0x08194182` | `ANALYSIS DATA`，operand 1 | 是 |
| `0x0810ce8c` | `0x08194184` | `ANALYSIS DATA`，operand 1 | 是 |
| `0x0810ce8c` | `0x08194186` | `ANALYSIS DATA`，operand 1 | 否 |
| `0x084c4a34` | `0x081a0816` | `DEFAULT DATA`，operand 0 | 是 |
| `0x09d7e370` | `0x081c0509` | `DEFAULT DATA`，operand 0 | 是 |

## ASCII 注释 (R5)

| 地址 | 类型 | 文本 |
|---|---|---|
| `0x08194180` | PRE | Primary sound sequence sets. Each 0x24-byte record stores a byte-stream pointer followed by 16 unsigned channel start offsets relative to that stream. |
| `0x08194184` | EOL | Channel 0 start offset from the set stream base. |
| `0x08194186` | EOL | Channel 1 start offset from the set stream base. |

## 函数改名、disasm、新增常量与 §5.1 登记

均无。

## 消费者证据 (R6)

- high。`asm/23_sound_cardlist_libc.s` 的 `start_sound_channel_playback` 在 `0x0810ce6e..0x0810ce82` 用 `(id*8+id)*4` 取得 `0x24` B 记录，从两个半字拼出 +0 的 32 位流基址并放进引擎状态 +0x14，接着 `0x0810ce84..0x0810ce9a` 循环 16 次将 u16 起始偏移写入各声道记录 +4。第一条指针恰指到 `0x081944e0`，距表首 864 B，和 24 项的实际跨度一致。
- high。`tick_sound_engine_main` 在 `0x0810be26..0x0810be28` 将引擎 +0x14 的流基址放在栈 +0xc8，随后 `0x0810c016..0x0810c022` 读取声道 +6 的位置和 +4 的无符号起始偏移，在两者与基址相加后逐字节读命令。`0x0810c044..0x0810c05e` 的 `0xfd` 分支把声道播放标志置零，对应每组最大通道偏移末的控制路径。
- high。音高 Q12 倍率在 `0x0810c9de..0x0810c9ea` 使用有符号下标乘二，并从 `0x084c4d28` 基址读一个 u16。`0x084c4a34..0x084c4a37` 因此是两个相邻倍率值。沿用 Seg-11b 的区分方式，保存这里既有的 Ghidra 引用元数据及这个原 word 的两个半字。

## 求助

无。
