# 函数和数据细化计划 · `asm/24_libc_runtime.s`

建档于 2026-12-26。模块范围为 `[0x08110dc8, 0x084c7638)`，共 3,893,360 B。前置工作为 F23-Seg-10，提交 `6f339858`。

## 一、测绘基线

- 模块起点来自 `tools/asm-regen/split_manifest.tsv`，右端是 `ghidra-export-range` 的末地址 `0x084c7637` 加 1。Ghidra 只读测绘覆盖整个区间，共 110 个函数、170 个函数体区间。最后一个函数 `__negdi2` 的右端为 `0x0811439a`，其后 6 B 是对齐填充。
- 源码的地址、指令编码、对齐及原始块连续覆盖本模块，逐项与原 ROM 字节相等。基线含 3,012 个 word、162 个数据自动名、213 个原始块。
- `[0x08110dc8, 0x081143a0)` 含 newlib 与 libgcc 函数、池槽和跳表。10 个段按地址均分，内部分界都落在原生函数入口，已核对完整函数体不会跨过分界。`[0x081143a0, 0x084c7638)` 是本文件的尾部数据，沿现有声音表头和有效负载边界分为 Seg-11a 至 Seg-11f。

## 二、执行顺序

逐段核对池槽、静态表和原始块。尾部数据按完整对象、实际消费者与引用范围定分界。F23 已记录的声音序列表、振音查表和混合字序相邻表在其所属区间复核。跨出模块右端的表按同一对象核对，ROM 偏移保持原值。

## 三、当前进度

已完成 16/16 段。

## 四、验收记录

### F24-Seg-1 · 已验收（2026-12-26）

`[0x08110dc8, 0x081112d8)`，1,296 B。核对 10 个函数与 21 个池槽，补齐 `ungetc` 回退缓冲、`fflush`、stdio 流池及 `_free_r` 的注释。池槽使用现有运行库标签或等值符号。

结构化 `newlib_malloc_bin_state` 的两个头字和 128 对 bin 指针，以及相邻的 `newlib_malloc_trim_threshold` 与 `newlib_malloc_top_pad`。分配器引用的 `0x09ed4da0` 在 GAS 中表达为 `newlib_malloc_bin_state + 8`。本段没有原始块。

隔离构建与正式构建均与原 ROM 的 33,554,432 B 逐字节一致，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。`ref_scan.py diff` 通过。[提案](F24-Seg-1.proposal.md) · [评审与验收](F24-Seg-1.review.md)

### F24-Seg-2 · 已验收（2026-12-26）

`[0x081112d8, 0x081119d0)`，1,784 B。核对 5 个函数和 30 个池槽，补齐堆裁剪、流遍历与缓冲创建、经 `sbrk` 扩展堆及分箱分配的注释。复用上一段建立的 bin 表、顶块预留量和余块哨位表达式。

结构化 `[0x09ed51a8, 0x09ed51b8)` 的 `sbrk` 首地址、两个峰值记录和当前占用量。本段没有原始块。

隔离构建与正式构建均与原 ROM 的 33,554,432 B 逐字节一致，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。`ref_scan.py diff` 通过。[提案](F24-Seg-2.proposal.md) · [评审与验收](F24-Seg-2.review.md)

### F24-Seg-3 · 已验收（2026-12-26）

`[0x081119d0, 0x08111dc0)`，1,008 B。核对 10 个函数和 4 个字面量池槽。补齐分配器空钩子、Bigint 空闲链、十进制和整数转换、前导零计数、低位归一化及乘法的源码注释。

乘法池槽复用 `LIBGCC_MULTIPLY_LOW_HALF_MASK`。位扫描分别记录高、低半字掩码。本段原始块计数为 0。

隔离构建与正式构建均与原 ROM 的 33,554,432 B 逐字节一致，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。`ref_scan.py diff` 通过。[提案](F24-Seg-3.proposal.md) · [评审与验收](F24-Seg-3.review.md)

### F24-Seg-4 · 已验收（2026-12-26）

细化 `_pow5mult`、`_lshift`、`__mcmp`、`__mdiff`、`_ulp`、`_b2d`、`_d2b`、`_ratio` 和 `_mprec_log10`，同步 9 份 ASCII plate，将 17 个字面量池槽细化为 15 个 EQ 和 2 条 REF。新增 6 个常量定义，复用前段的 binary64 掩码以及 1.0 和零的字值。

在 ROM 原位结构化 `newlib_small_powers_of_five` 的三个 32 位表项 5、25、125。保留前置 7 B，后接既有 `newlib_decimal_powers_of_ten`，并接通两张表的函数读取引用。段内无原始块。

隔离构建与正式构建均与原 ROM 的 33,554,432 B 逐字节一致，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。`ref_scan.py diff` 通过。[提案](F24-Seg-4.proposal.md) · [评审与验收](F24-Seg-4.review.md)

### F24-Seg-5 · 已验收（2026-12-26）

细化 realloc、文件流读写/定位及 semihosting 底层，覆盖 3 个 EQ、15 个 REF 和 16 份段内 ASCII plate，显式同步 3 份段外调用者注释。复用 allocator 分箱和默认 reent 指针，接通 errno、标准流宿主句柄与句柄槽表。

订正 4 个现有函数名并同步命名 CSV，区分 fd 到宿主句柄映射、SYS_ERRNO 查询、默认 reent 的 errno 写入和带 errno 处理的定位包装。原位刻画四字节 `:tt` 终端路径，保留后续 36 B。段内无原始块。

隔离构建与正式构建均与原 ROM 的 33,554,432 B 逐字节一致，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。`ref_scan.py diff` 通过。[提案](F24-Seg-5.proposal.md) · [评审与验收](F24-Seg-5.review.md)

### F24-Seg-6 · 已验收（2026-12-26）

细化 19 个函数，覆盖 newlib I/O、堆边界、时间、重入包装及 binary64 打包。25 个池槽落地 13 个 EQ 和 12 条 REF，更新 19 份段内 ASCII plate 和 1 份段外调用者注释。

订正带 errno 的关闭包装、字符设备状态桩与重入 fstat 包装三处函数名，接通原址堆栈冲突提示。字符串的 32 B 正文和 1 B NUL 一并用 `.asciz` 表示，后续 3 B 保持原位。

地址范围残留门识别的两处 `ROM_INCBIN` 均原位保留。另两处无地址注释的 `.byte` 通过显式范围扫描复核。四处共 108 B，均登记于 §5.1。

隔离构建与正式构建均与原 ROM 的 33,554,432 B 逐字节一致，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。`ref_scan.py diff` 通过。[提案](F24-Seg-6.proposal.md) · [评审与验收](F24-Seg-6.review.md)

### F24-Seg-7 · 已验收（2026-12-26）

细化 `__unpack_d`、`exec_addsubdf3_core`、`__adddf3`、`__subdf3` 和 `__muldf3`。处理 14 个池槽，其中 12 个 EQ、2 条 REF，更新 5 份 ASCII plate。

复用既有 binary64 掩码和范围常量，补充解包与乘法所用常量。将相加、相乘的无效操作路径接到共用的 IWRAM 浮点拆分记录。段内无原始块。

隔离构建与正式构建均与原 ROM 的 33,554,432 B 逐字节一致，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。`ref_scan.py diff` 通过。[提案](F24-Seg-7.proposal.md) · [评审与验收](F24-Seg-7.review.md)

### F24-Seg-8 · 已验收（2026-12-26）

细化 10 个函数及 6 个字面量池。将 5 处等值常量接入 EQ，除法无效操作路径的一处引用复用 `gLibgccInvalidDoubleParts`，同步 10 份 ASCII plate。

新增 `BINARY64_INT32_MIN_HIGH_WORD` 表示 `__floatsidf` 的 INT32_MIN 转换结果高字，复用既有零低字。段内无原始块。

隔离构建与正式构建均与原 ROM 的 33,554,432 B 逐字节一致，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。`ref_scan.py diff` 通过。[提案](F24-Seg-8.proposal.md) · [评审与验收](F24-Seg-8.review.md)

### F24-Seg-9 · 已验收（2026-12-26）

细化 10 个函数，覆盖有符号整数转换、binary64 取负、binary64 到 binary32 的舍入、binary32 打包与解包及单精度加减乘法。处理 11 个池槽和 10 份 ASCII plate。

将 9 处等值常量接入 EQ，区分转换的舍弃位掩码、binary32 字段掩码和内部规格化阈值。将 2 条无效运算结果引用接到共享的 IWRAM `gLibgccInvalidFloatParts`。段内无原始块。

隔离构建与正式构建均与原 ROM 的 33,554,432 B 逐字节一致，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。`ref_scan.py diff` 通过。[提案](F24-Seg-9.proposal.md) · [评审与验收](F24-Seg-9.review.md)

### F24-Seg-10 · 已验收（2026-12-26）

细化代码区末尾 16 个函数，覆盖 binary32 除法、比较、取负、整数转换、binary32 到 binary64 的扩展及 64 位整数辅助函数。4 个池槽落地 3 个 EQ 和 1 条 REF，同步 16 份 ASCII plate。

补充 `BINARY32_INT32_MIN_WORD`，将无效除法路径接到现有的 `gLibgccInvalidFloatParts`。末尾 6 B 对齐保留，下一段从 `0x081143a0` 开始处理数据。

隔离构建与正式构建均与原 ROM 的 33,554,432 B 逐字节一致，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。`ref_scan.py diff` 通过。[提案](F24-Seg-10.proposal.md) · [评审与验收](F24-Seg-10.review.md)

### F24-Seg-11a · 已验收（2026-12-26）

在原址定型 39 个 0x24 B 备用效果描述符及 36 项备用采样头目录，共 387 个 word。处理 4 个现有自动名槽，接通 39 条命令流 DATA 引用和 36 条采样头 DATA 引用。

命令流分别以带名称的 39 个原 ROM 切片表示，共 363 B，末尾保留 9 B 零对齐。采样目录使用采样库基址及逐项偏移，下一段继续处理采样头和原始载荷。

原 16 B `.byte` 和 1,740 B `ROM_INCBIN` 都有对应的定型范围，归宿见 §5.2。

隔离构建与正式构建均与原 ROM 的 33,554,432 B 逐字节一致，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。`ref_scan.py diff` 通过。[提案](F24-Seg-11a.proposal.md) · [评审与验收](F24-Seg-11a.review.md)

### F24-Seg-11b · 已验收（2026-12-26）

将备用采样目录指向的 36 个对象拆为 12 B 头、定长载荷与零填充。共 108 个头 word，保留 36 个原 ROM 载荷切片，逐项检查起点、长度和 SHA256。

保持目录原地址及 35 条已存在的段外到载荷内部的 Ghidra 数据引用。清理 1,178 个误定型的载荷词及对应的默认外出引用，其中三项曾导出为 `EWRAM_BASE`。原 41 个未分化块均按对象边界覆盖，见 §5.2。

隔离构建与正式构建均与原 ROM 的 33,554,432 B 逐字节一致，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。`ref_scan.py diff` 通过。[提案](F24-Seg-11b.proposal.md) · [评审与验收](F24-Seg-11b.review.md)

### F24-Seg-11c · 已验收（2026-12-26）

原址定型 24 项 0x24 B 音序记录，每项含 1 个流指针和 16 个通道偏移，共 24 个 word、384 个 halfword。流指针接入 USER DATA，其中 8 个真实目标为奇地址，按其原值储存。

将 24 个音序对象表示为逐项带校验摘要的原 ROM `.incbin`，保留末尾 7 B 零对齐。清除旧指针型标量表示时，653 条原 DEFAULT DATA 出边以原址、属性及主引用状态保留。9 条原入边保持。

原 48 个未分化块均按记录、载荷和对齐边界覆盖，见 §5.2。

隔离构建与正式构建均与原 ROM 的 33,554,432 B 逐字节一致，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。`ref_scan.py diff` 通过。[提案](F24-Seg-11c.proposal.md) · [评审与验收](F24-Seg-11c.review.md)

### F24-Seg-11d · 已验收（2026-12-26）

将 233 个现有主采样目录 word 接到原采样头的确切地址，GAS 使用 `sound_sample_bank` 及其逐项偏移。保留目录原表头与七条既有入边。

在下一段首址 `0x081d8244` 建立采样库锚点，后续采样头、原 ROM 载荷和填充继续由 F24-Seg-11e 处理。本段无原始块。

隔离构建与正式构建均与原 ROM 的 33,554,432 B 逐字节一致，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。`ref_scan.py diff` 通过。[提案](F24-Seg-11d.proposal.md) · [评审与验收](F24-Seg-11d.review.md)

### F24-Seg-11e · 已验收（2026-12-26）

按原地址定型 233 个主采样对象的 699 个头字。原 PCM 载荷共 3,037,290 B，波形区保留 10 个 256 B 原 ROM 切片，187 处零填充共 374 B。

逐项保留 233 项已验收的主采样目录表达式和全部 454 条既有数据入边。重新定型 679 个被误读为指针的 PCM 字、1 个字符串和 24 条误解码指令，其中旧跳转仅在同一 PCM 载荷内部。

原 93 个未分化块均按采样头、载荷、波形组及尾部对齐边界覆盖，归宿见 §5.2。

隔离构建与正式构建均与原 ROM 的 33,554,432 B 逐字节一致，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。`ref_scan.py diff` 通过。[提案](F24-Seg-11e.proposal.md) · [评审与验收](F24-Seg-11e.review.md)

### F24-Seg-11f · 已验收（2026-12-26）

定型 6,794 个半字、16 个字节和 1 个 Timer0 重装 word。SFX 立体声增益表和 packed nibble 数值表保留为两个带 SHA256 校验的原 ROM 切片。

在 `asm/rom.s` 原址结构化 Timer0 表的最后 4 个 word，与本段末项连续。保留 25 条现有入边，并清理已核实为数值位形误判的 65 条默认引用和 8 个误定型字符串。

本段原 25 个未分化块均已按表边界定型，见 §5.2。

隔离与正式构建均与原 ROM 的 33,554,432 B 逐字节一致，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。`ref_scan.py diff` 通过。[提案](F24-Seg-11f.proposal.md) · [评审与验收](F24-Seg-11f.review.md)

### F24 全模块验收

源地址从 `0x08110dc8` 到 `0x084c7638` 连续覆盖 3,893,360 B。尾数据 209 个旧块均已记录归宿，代码区 §5.1 的四处原块共 108 B，逐块复扫依然为零引用。

## 五、地址序路线图

| 段 | 范围（右端不含） | 字节 | 原生函数 | word | 数据自动名 | 原始块 / B | 状态 |
|---|---|---:|---:|---:|---:|---:|---|
| F24-Seg-1 | `0x08110dc8..0x081112d8` | 1,296 | 10 | 21 | 0 | 0 / 0 | ✅ 已验收 |
| F24-Seg-2 | `0x081112d8..0x081119d0` | 1,784 | 5 | 30 | 0 | 0 / 0 | ✅ 已验收 |
| F24-Seg-3 | `0x081119d0..0x08111dc0` | 1,008 | 10 | 4 | 0 | 0 / 0 | ✅ 已验收 |
| F24-Seg-4 | `0x08111dc0..0x081122a8` | 1,256 | 9 | 17 | 0 | 0 / 0 | ✅ 已验收 |
| F24-Seg-5 | `0x081122a8..0x081128a8` | 1,536 | 16 | 18 | 0 | 0 / 0 | ✅ 已验收 |
| F24-Seg-6 | `0x081128a8..0x08112db0` | 1,288 | 19 | 25 | 0 | 4 / 108 | ✅ 已验收 |
| F24-Seg-7 | `0x08112db0..0x08113404` | 1,620 | 5 | 14 | 0 | 0 / 0 | ✅ 已验收 |
| F24-Seg-8 | `0x08113404..0x081138fc` | 1,272 | 10 | 6 | 0 | 0 / 0 | ✅ 已验收 |
| F24-Seg-9 | `0x081138fc..0x08113e78` | 1,404 | 10 | 11 | 0 | 0 / 0 | ✅ 已验收 |
| F24-Seg-10 | `0x08113e78..0x081143a0` | 1,320 | 16 | 4 | 0 | 0 / 0 | ✅ 已验收 |
| F24-Seg-11a | `0x081143a0..0x08114b20` | 1,920 | 0 | 387 | 0 | 0 / 0 | ✅ 已验收 |
| F24-Seg-11b | `0x08114b20..0x08194180` | 521,824 | 0 | 108 | 0 | 0 / 0 | ✅ 已验收 |
| F24-Seg-11c | `0x08194180..0x081d7ea0` | 277,792 | 0 | 24 | 0 | 0 / 0 | ✅ 已验收 |
| F24-Seg-11d | `0x081d7ea0..0x081d8244` | 932 | 0 | 233 | 0 | 0 / 0 | ✅ 已验收 |
| F24-Seg-11e | `0x081d8244..0x084bf110` | 3,043,020 | 0 | 699 | 0 | 0 / 0 | ✅ 已验收 |
| F24-Seg-11f | `0x084bf110..0x084c7638` | 34,088 | 0 | 1 | 0 | 0 / 0 | ✅ 已验收 |

### 5.1 零引用块登记

| 所属段 | 范围（右端不含） | 字节 | 引用证据 |
|---|---|---:|---|
| F24-Seg-6 | `0x081129b6..0x081129cc` | 22 | `--block --expect-zero` 返回 0 引用。未被引用的 open 包装，BL 到 `_swiopen` 后转错误结果处理。 |
| F24-Seg-6 | `0x08112a0c..0x08112a50` | 68 | `--block --expect-zero` 返回 0 引用。两处带内联池的退出桩、返回 1 的桩及对齐。卡图块内的不对齐字节命中经复核无指针入边。 |
| F24-Seg-6 | `0x08112a96..0x08112aa4` | 14 | `--block --expect-zero` 返回 0 引用。返回 -1 的 Thumb 桩、空返回桩及对齐。 |
| F24-Seg-6 | `0x08112c04..0x08112c08` | 4 | `--block --expect-zero` 返回 0 引用。Thumb 空返回桩及对齐。 |

本表累计 4 处、108 B。

### 5.2 原始块清单

| 所属段 | 范围（右端不含） | 字节 | 现行表示 | 状态 |
|---|---|---:|---|---|
| F24-Seg-6 | `0x081129b6..0x081129cc` | 22 | `ROM_INCBIN` | 零引用，见 §5.1 |
| F24-Seg-6 | `0x08112a0c..0x08112a50` | 68 | `ROM_INCBIN` | 零引用，见 §5.1 |
| F24-Seg-6 | `0x08112a96..0x08112aa4` | 14 | `.byte` | 零引用，见 §5.1 |
| F24-Seg-6 | `0x08112c04..0x08112c08` | 4 | `.byte` | 零引用，见 §5.1 |
| F24-Seg-11a | `0x081143b0..0x081143c0` | 16 | 4 个 `.word` | 已按描述符槽位定型。 |
| F24-Seg-11a | `0x081143c4..0x08114a90` | 1740 | 描述符 `.word`、39 个原 ROM `.incbin`、`.zero` | 描述符和各命令流边界均已核对，保留 9 B 对齐。 |
| F24-Seg-11b | `0x08114b20..0x08129390` | 84080 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 00–06的原址对象边界覆盖。 |
| F24-Seg-11b | `0x081293d8..0x08129908` | 1328 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 06的原址对象边界覆盖。 |
| F24-Seg-11b | `0x08129974..0x08129d8c` | 1048 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 06的原址对象边界覆盖。 |
| F24-Seg-11b | `0x08129dd4..0x08129e00` | 44 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 06的原址对象边界覆盖。 |
| F24-Seg-11b | `0x08129e1c..0x0812a988` | 2924 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 06的原址对象边界覆盖。 |
| F24-Seg-11b | `0x0812a9cc..0x0812abd8` | 524 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 06的原址对象边界覆盖。 |
| F24-Seg-11b | `0x0812abfc..0x0812ae14` | 536 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 06的原址对象边界覆盖。 |
| F24-Seg-11b | `0x0812ae2c..0x0812ae30` | 4 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 06的原址对象边界覆盖。 |
| F24-Seg-11b | `0x0812ae4c..0x0812ae68` | 28 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 06的原址对象边界覆盖。 |
| F24-Seg-11b | `0x0812aea4..0x0812aebc` | 24 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 06的原址对象边界覆盖。 |
| F24-Seg-11b | `0x0812aed8..0x0812b0c0` | 488 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 06的原址对象边界覆盖。 |
| F24-Seg-11b | `0x0812b0d8..0x0812b0dc` | 4 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 06的原址对象边界覆盖。 |
| F24-Seg-11b | `0x0812b0f8..0x0812b114` | 28 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 06的原址对象边界覆盖。 |
| F24-Seg-11b | `0x0812b12c..0x08169638` | 255244 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 06–23的原址对象边界覆盖。 |
| F24-Seg-11b | `0x0816964c..0x08169684` | 56 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 23的原址对象边界覆盖。 |
| F24-Seg-11b | `0x08169698..0x081698a4` | 524 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 23的原址对象边界覆盖。 |
| F24-Seg-11b | `0x081698bc..0x081699d4` | 280 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 23的原址对象边界覆盖。 |
| F24-Seg-11b | `0x081699ec..0x08169c4c` | 608 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 23的原址对象边界覆盖。 |
| F24-Seg-11b | `0x08169c68..0x08169de4` | 380 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 23的原址对象边界覆盖。 |
| F24-Seg-11b | `0x08169dfc..0x0817e89c` | 84640 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 23–28的原址对象边界覆盖。 |
| F24-Seg-11b | `0x0817e8b4..0x08182098` | 14308 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 28–30的原址对象边界覆盖。 |
| F24-Seg-11b | `0x081820b8..0x081820bc` | 4 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 30的原址对象边界覆盖。 |
| F24-Seg-11b | `0x081820d0..0x08183714` | 5700 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 30的原址对象边界覆盖。 |
| F24-Seg-11b | `0x08183740..0x08183768` | 40 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 30的原址对象边界覆盖。 |
| F24-Seg-11b | `0x08183794..0x081837bc` | 40 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 30的原址对象边界覆盖。 |
| F24-Seg-11b | `0x08183d10..0x08184220` | 1296 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 30的原址对象边界覆盖。 |
| F24-Seg-11b | `0x081849c0..0x0818de88` | 38088 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 30–32的原址对象边界覆盖。 |
| F24-Seg-11b | `0x0818dea0..0x0818df68` | 200 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 32的原址对象边界覆盖。 |
| F24-Seg-11b | `0x0818df8c..0x0818e1e0` | 596 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 32的原址对象边界覆盖。 |
| F24-Seg-11b | `0x0818e200..0x0818e300` | 256 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 32的原址对象边界覆盖。 |
| F24-Seg-11b | `0x0818e328..0x0818e394` | 108 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 32的原址对象边界覆盖。 |
| F24-Seg-11b | `0x0818e3ac..0x0818e3d8` | 44 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 32的原址对象边界覆盖。 |
| F24-Seg-11b | `0x0818e3ec..0x0818e43c` | 80 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 32的原址对象边界覆盖。 |
| F24-Seg-11b | `0x0818e470..0x0818e4b4` | 68 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 32的原址对象边界覆盖。 |
| F24-Seg-11b | `0x0818e4d0..0x0818e508` | 56 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 32的原址对象边界覆盖。 |
| F24-Seg-11b | `0x0818e560..0x0818e610` | 176 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 32的原址对象边界覆盖。 |
| F24-Seg-11b | `0x0818e634..0x0818e69c` | 104 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 32的原址对象边界覆盖。 |
| F24-Seg-11b | `0x0818e6c0..0x0818e76c` | 172 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 32的原址对象边界覆盖。 |
| F24-Seg-11b | `0x0818e780..0x0818e8d4` | 340 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 32的原址对象边界覆盖。 |
| F24-Seg-11b | `0x0818e8ec..0x0818e984` | 152 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 32的原址对象边界覆盖。 |
| F24-Seg-11b | `0x0818e9a4..0x08194180` | 22492 | 样本头 `.word`、原 ROM `.incbin` 或 `.zero` | 已按样本 32–35的原址对象边界覆盖。 |
| F24-Seg-11c | `0x08194188..0x0819778c` | 13828 | 记录 `.word/.hword`、原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081977a0..0x0819785c` | 188 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x08197870..0x08197a54` | 484 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x08197a6c..0x08197d5c` | 752 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x08197d7c..0x081bd7e4` | 154216 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081bd7fc..0x081bd9d0` | 468 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081bd9e8..0x081bdb44` | 348 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081bdb5c..0x081bdc70` | 276 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081bdc84..0x081bde98` | 532 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081bdeac..0x081bdecc` | 32 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081bdee0..0x081c0d5c` | 11900 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081c0d70..0x081c0dfc` | 140 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081c0e10..0x081c10c8` | 696 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081c10dc..0x081c12c4` | 488 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081c12d8..0x081c12f0` | 24 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081c1318..0x081c1340` | 40 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081c1354..0x081c1358` | 4 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081c137c..0x081c4b2c` | 14256 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081c4b94..0x081c4ba8` | 20 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081c4c00..0x081c4c04` | 4 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081c4c20..0x081c4c24` | 4 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081c4c6c..0x081c4c70` | 4 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081c4c9c..0x081c4ca0` | 4 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081c4d18..0x081c4d1c` | 4 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081c4d44..0x081c4d48` | 4 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081c4d94..0x081c4d98` | 4 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081c4db0..0x081c4db4` | 4 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081c4e10..0x081c4e20` | 16 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081c4e8c..0x081c4e90` | 4 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081c4ef8..0x081c4f0c` | 20 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081c4f64..0x081c4f68` | 4 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081c4f84..0x081c4f88` | 4 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081c4fd0..0x081c4fd4` | 4 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081c5000..0x081c5004` | 4 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081c507c..0x081c5080` | 4 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081c50a8..0x081c50ac` | 4 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081c50f8..0x081c50fc` | 4 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081c5114..0x081c5118` | 4 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081c5174..0x081c5184` | 16 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081c51f0..0x081c51f4` | 4 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081c525c..0x081cf028` | 40396 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081cf09c..0x081cf2e0` | 580 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081cf318..0x081cf344` | 44 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081cf3a8..0x081cf3e0` | 56 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081cf428..0x081cf4e4` | 188 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081cf544..0x081cf658` | 276 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081cf678..0x081cf6d8` | 96 | 原 ROM `.incbin` | 已按音序对象边界覆盖。 |
| F24-Seg-11c | `0x081cf700..0x081d7ea0` | 34720 | 原 ROM `.incbin`、`.zero` | 已按音序对象边界覆盖。 |
| F24-Seg-11e | `0x081d8244..0x081d9d50` | 6924 | 样本头 `.word`、原 ROM 样本 `.incbin`、`.zero` | 已按样本 000–002的原址对象边界覆盖。 |
| F24-Seg-11e | `0x081d9d84..0x081dbaf0` | 7532 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 002–004的原址对象边界覆盖。 |
| F24-Seg-11e | `0x081dbb18..0x081e0600` | 19176 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 004–010的原址对象边界覆盖。 |
| F24-Seg-11e | `0x081e0604..0x081e2af8` | 9460 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 010–012的原址对象边界覆盖。 |
| F24-Seg-11e | `0x081e2b20..0x081e63f4` | 14548 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 012–016的原址对象边界覆盖。 |
| F24-Seg-11e | `0x081e641c..0x081e947c` | 12384 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 016–019的原址对象边界覆盖。 |
| F24-Seg-11e | `0x081e9494..0x081e9564` | 208 | 原 ROM 样本 `.incbin` | 已按样本 019的原址对象边界覆盖。 |
| F24-Seg-11e | `0x081e957c..0x081ea1a8` | 3116 | 原 ROM 样本 `.incbin` | 已按样本 019的原址对象边界覆盖。 |
| F24-Seg-11e | `0x081ea1c0..0x081ea1d4` | 20 | 原 ROM 样本 `.incbin` | 已按样本 019的原址对象边界覆盖。 |
| F24-Seg-11e | `0x081ea1ec..0x081ea2b8` | 204 | 原 ROM 样本 `.incbin` | 已按样本 019的原址对象边界覆盖。 |
| F24-Seg-11e | `0x081ea2f4..0x081ea3c8` | 212 | 原 ROM 样本 `.incbin` | 已按样本 019的原址对象边界覆盖。 |
| F24-Seg-11e | `0x081ea3fc..0x081ea4dc` | 224 | 原 ROM 样本 `.incbin` | 已按样本 019的原址对象边界覆盖。 |
| F24-Seg-11e | `0x081ea500..0x081edf64` | 14948 | 原 ROM 样本 `.incbin`、样本头 `.word`、`.zero` | 已按样本 019–021的原址对象边界覆盖。 |
| F24-Seg-11e | `0x081edf7c..0x081eeac0` | 2884 | 原 ROM 样本 `.incbin` | 已按样本 021的原址对象边界覆盖。 |
| F24-Seg-11e | `0x081eead4..0x081eed98` | 708 | 原 ROM 样本 `.incbin` | 已按样本 021的原址对象边界覆盖。 |
| F24-Seg-11e | `0x081eedb4..0x081f0654` | 6304 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 021–023的原址对象边界覆盖。 |
| F24-Seg-11e | `0x081f0654..0x081f06a0` | 76 | 原 ROM 样本 `.incbin` | 已按样本 023的原址对象边界覆盖。 |
| F24-Seg-11e | `0x081f06a0..0x081f1de0` | 5952 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 023–024的原址对象边界覆盖。 |
| F24-Seg-11e | `0x081f1e20..0x082020e4` | 66244 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 024–038的原址对象边界覆盖。 |
| F24-Seg-11e | `0x08202118..0x082021dc` | 196 | 原 ROM 样本 `.incbin` | 已按样本 038的原址对象边界覆盖。 |
| F24-Seg-11e | `0x08202208..0x082022d4` | 204 | 原 ROM 样本 `.incbin` | 已按样本 038的原址对象边界覆盖。 |
| F24-Seg-11e | `0x082022f8..0x08203a44` | 5964 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 038–039的原址对象边界覆盖。 |
| F24-Seg-11e | `0x08203a58..0x08203e88` | 1072 | 原 ROM 样本 `.incbin` | 已按样本 039的原址对象边界覆盖。 |
| F24-Seg-11e | `0x08203ea8..0x08206df4` | 12108 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 039–041的原址对象边界覆盖。 |
| F24-Seg-11e | `0x08206e0c..0x082083b0` | 5540 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 041–043的原址对象边界覆盖。 |
| F24-Seg-11e | `0x082083e0..0x08208454` | 116 | 原 ROM 样本 `.incbin` | 已按样本 043的原址对象边界覆盖。 |
| F24-Seg-11e | `0x08208478..0x0825c37c` | 343812 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 043–075的原址对象边界覆盖。 |
| F24-Seg-11e | `0x0825c390..0x082a874c` | 312252 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 075–099的原址对象边界覆盖。 |
| F24-Seg-11e | `0x082a8760..0x082a87a8` | 72 | 原 ROM 样本 `.incbin` | 已按样本 099的原址对象边界覆盖。 |
| F24-Seg-11e | `0x082a87c0..0x082ab478` | 11448 | 原 ROM 样本 `.incbin`、样本头 `.word` | 已按样本 099–100的原址对象边界覆盖。 |
| F24-Seg-11e | `0x082ab48c..0x082b1214` | 23944 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 100–103的原址对象边界覆盖。 |
| F24-Seg-11e | `0x082b1216..0x082c63c4` | 86446 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 103–112的原址对象边界覆盖。 |
| F24-Seg-11e | `0x082c63e0..0x082c7bcc` | 6124 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 112–114的原址对象边界覆盖。 |
| F24-Seg-11e | `0x082c7bec..0x082cc8f4` | 19720 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 114–118的原址对象边界覆盖。 |
| F24-Seg-11e | `0x082cc908..0x082cca20` | 280 | 原 ROM 样本 `.incbin` | 已按样本 118的原址对象边界覆盖。 |
| F24-Seg-11e | `0x082cca34..0x082ccb30` | 252 | 原 ROM 样本 `.incbin` | 已按样本 118的原址对象边界覆盖。 |
| F24-Seg-11e | `0x082ccb48..0x082ccdc8` | 640 | 原 ROM 样本 `.incbin` | 已按样本 118的原址对象边界覆盖。 |
| F24-Seg-11e | `0x082ccddc..0x082ccfc8` | 492 | 原 ROM 样本 `.incbin` | 已按样本 118的原址对象边界覆盖。 |
| F24-Seg-11e | `0x082ccfe4..0x082cd100` | 284 | 原 ROM 样本 `.incbin` | 已按样本 118的原址对象边界覆盖。 |
| F24-Seg-11e | `0x082cd11c..0x082cd140` | 36 | 原 ROM 样本 `.incbin` | 已按样本 118的原址对象边界覆盖。 |
| F24-Seg-11e | `0x082cd158..0x082cd258` | 256 | 原 ROM 样本 `.incbin` | 已按样本 118的原址对象边界覆盖。 |
| F24-Seg-11e | `0x082cd274..0x082cf204` | 8080 | 原 ROM 样本 `.incbin`、样本头 `.word`、`.zero` | 已按样本 118–120的原址对象边界覆盖。 |
| F24-Seg-11e | `0x082cf220..0x082cf2a8` | 136 | 原 ROM 样本 `.incbin` | 已按样本 120的原址对象边界覆盖。 |
| F24-Seg-11e | `0x082cf2e4..0x082cf354` | 112 | 原 ROM 样本 `.incbin` | 已按样本 120的原址对象边界覆盖。 |
| F24-Seg-11e | `0x082cf380..0x082cf3fc` | 124 | 原 ROM 样本 `.incbin` | 已按样本 120的原址对象边界覆盖。 |
| F24-Seg-11e | `0x082cf428..0x082cf4a4` | 124 | 原 ROM 样本 `.incbin` | 已按样本 120的原址对象边界覆盖。 |
| F24-Seg-11e | `0x082cf4c4..0x082d2bac` | 14056 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 120–126的原址对象边界覆盖。 |
| F24-Seg-11e | `0x082d2bc0..0x082d3a48` | 3720 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 126–128的原址对象边界覆盖。 |
| F24-Seg-11e | `0x082d3a5c..0x082d3aa4` | 72 | 原 ROM 样本 `.incbin` | 已按样本 128的原址对象边界覆盖。 |
| F24-Seg-11e | `0x082d3ac8..0x082d4d90` | 4808 | 原 ROM 样本 `.incbin`、样本头 `.word` | 已按样本 128–129的原址对象边界覆盖。 |
| F24-Seg-11e | `0x082d4da8..0x082d4e5c` | 180 | 原 ROM 样本 `.incbin` | 已按样本 129的原址对象边界覆盖。 |
| F24-Seg-11e | `0x082d4e74..0x0832cb2c` | 359608 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 129–179的原址对象边界覆盖。 |
| F24-Seg-11e | `0x0832cb54..0x0832d918` | 3524 | 原 ROM 样本 `.incbin` | 已按样本 179的原址对象边界覆盖。 |
| F24-Seg-11e | `0x0832d938..0x0832da54` | 284 | 原 ROM 样本 `.incbin` | 已按样本 179的原址对象边界覆盖。 |
| F24-Seg-11e | `0x0832da74..0x0832dcac` | 568 | 原 ROM 样本 `.incbin` | 已按样本 179的原址对象边界覆盖。 |
| F24-Seg-11e | `0x0832dcd4..0x0832ddd8` | 260 | 原 ROM 样本 `.incbin` | 已按样本 179的原址对象边界覆盖。 |
| F24-Seg-11e | `0x0832ddf4..0x0832df30` | 316 | 原 ROM 样本 `.incbin` | 已按样本 179的原址对象边界覆盖。 |
| F24-Seg-11e | `0x0832df6c..0x08331dd8` | 15980 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 179–186的原址对象边界覆盖。 |
| F24-Seg-11e | `0x08331df8..0x08331f18` | 288 | 原 ROM 样本 `.incbin` | 已按样本 186的原址对象边界覆盖。 |
| F24-Seg-11e | `0x08331f34..0x08333098` | 4452 | 原 ROM 样本 `.incbin` | 已按样本 186的原址对象边界覆盖。 |
| F24-Seg-11e | `0x083330b0..0x083331d8` | 296 | 原 ROM 样本 `.incbin` | 已按样本 186的原址对象边界覆盖。 |
| F24-Seg-11e | `0x08333204..0x08335df8` | 11252 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 186–189的原址对象边界覆盖。 |
| F24-Seg-11e | `0x08335e10..0x08336074` | 612 | 原 ROM 样本 `.incbin` | 已按样本 189的原址对象边界覆盖。 |
| F24-Seg-11e | `0x0833608c..0x08336090` | 4 | 原 ROM 样本 `.incbin` | 已按样本 189的原址对象边界覆盖。 |
| F24-Seg-11e | `0x083360a4..0x083361ac` | 264 | 原 ROM 样本 `.incbin` | 已按样本 189的原址对象边界覆盖。 |
| F24-Seg-11e | `0x083361c0..0x08336e18` | 3160 | 原 ROM 样本 `.incbin` | 已按样本 189的原址对象边界覆盖。 |
| F24-Seg-11e | `0x08336e2c..0x08336e34` | 8 | 原 ROM 样本 `.incbin` | 已按样本 189的原址对象边界覆盖。 |
| F24-Seg-11e | `0x08336e48..0x08336f74` | 300 | 原 ROM 样本 `.incbin` | 已按样本 189的原址对象边界覆盖。 |
| F24-Seg-11e | `0x08336f94..0x0833a908` | 14708 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 189–192的原址对象边界覆盖。 |
| F24-Seg-11e | `0x0833a924..0x0833a928` | 4 | 原 ROM 样本 `.incbin` | 已按样本 192的原址对象边界覆盖。 |
| F24-Seg-11e | `0x0833a93c..0x0833aa58` | 284 | 原 ROM 样本 `.incbin` | 已按样本 192的原址对象边界覆盖。 |
| F24-Seg-11e | `0x0833aa6c..0x0833acc8` | 604 | 原 ROM 样本 `.incbin` | 已按样本 192的原址对象边界覆盖。 |
| F24-Seg-11e | `0x0833ace0..0x0833b6a0` | 2496 | 原 ROM 样本 `.incbin` | 已按样本 192的原址对象边界覆盖。 |
| F24-Seg-11e | `0x0833b6b8..0x0833dd98` | 9952 | 原 ROM 样本 `.incbin`、样本头 `.word`、`.zero` | 已按样本 192–195的原址对象边界覆盖。 |
| F24-Seg-11e | `0x0833dde4..0x0833f1c0` | 5084 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 195–197的原址对象边界覆盖。 |
| F24-Seg-11e | `0x0833f1d4..0x08341090` | 7868 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 197–199的原址对象边界覆盖。 |
| F24-Seg-11e | `0x083410dc..0x08342f60` | 7812 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 199–202的原址对象边界覆盖。 |
| F24-Seg-11e | `0x08342f7c..0x083442fc` | 4992 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 202–203的原址对象边界覆盖。 |
| F24-Seg-11e | `0x0834434c..0x08345968` | 5660 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 203–205的原址对象边界覆盖。 |
| F24-Seg-11e | `0x0834597c..0x08345f84` | 1544 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 205–206的原址对象边界覆盖。 |
| F24-Seg-11e | `0x08345f98..0x083474fc` | 5476 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 206–207的原址对象边界覆盖。 |
| F24-Seg-11e | `0x08347548..0x08348c70` | 5928 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 207–210的原址对象边界覆盖。 |
| F24-Seg-11e | `0x08348c84..0x0834b01c` | 9112 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 210–211的原址对象边界覆盖。 |
| F24-Seg-11e | `0x0834b034..0x08360e1a` | 89574 | 原 ROM 样本 `.incbin`、样本头 `.word`、`.zero` | 已按样本 211–216的原址对象边界覆盖。 |
| F24-Seg-11e | `0x08360e1c..0x083615d2` | 1974 | 原 ROM 样本 `.incbin` | 已按样本 216的原址对象边界覆盖。 |
| F24-Seg-11e | `0x083615fe..0x08381630` | 131122 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 216–223的原址对象边界覆盖。 |
| F24-Seg-11e | `0x08381644..0x083818c4` | 640 | 原 ROM 样本 `.incbin` | 已按样本 223的原址对象边界覆盖。 |
| F24-Seg-11e | `0x083818d8..0x0848d934` | 1097820 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 223–231的原址对象边界覆盖。 |
| F24-Seg-11e | `0x0848d950..0x0848e618` | 3272 | 原 ROM 样本 `.incbin` | 已按样本 231的原址对象边界覆盖。 |
| F24-Seg-11e | `0x0848e62c..0x0848e79c` | 368 | 原 ROM 样本 `.incbin` | 已按样本 231的原址对象边界覆盖。 |
| F24-Seg-11e | `0x0848e7b0..0x084bb73c` | 184204 | 原 ROM 样本 `.incbin`、`.zero`、样本头 `.word` | 已按样本 231–232的原址对象边界覆盖。 |
| F24-Seg-11e | `0x084bb750..0x084be710` | 12224 | 原 ROM 样本 `.incbin`、`.zero` | 已按样本 232的原址对象边界覆盖。 |
| F24-Seg-11e | `0x084be720..0x084bf110` | 2544 | 原 ROM 波形组 `.incbin` | 已按主波形的原址对象边界覆盖。 |
| F24-Seg-11f | `0x084bf114..0x084bf210` | 252 | `.hword`、`.incbin` | 已按`sound_psg_noise_parameters`、`sound_stereo_gain_by_level`的原址边界定型。 |
| F24-Seg-11f | `0x084bf224..0x084c0601` | 5085 | `.incbin` | 已按`sound_stereo_gain_by_level`的原址边界定型。 |
| F24-Seg-11f | `0x084c0601..0x084c0629` | 40 | `.incbin` | 已按`sound_stereo_gain_by_level`的原址边界定型。 |
| F24-Seg-11f | `0x084c0629..0x084c084c` | 547 | `.incbin` | 已按`sound_stereo_gain_by_level`的原址边界定型。 |
| F24-Seg-11f | `0x084c084c..0x084c0869` | 29 | `.incbin` | 已按`sound_stereo_gain_by_level`的原址边界定型。 |
| F24-Seg-11f | `0x084c0869..0x084c0abd` | 596 | `.incbin` | 已按`sound_stereo_gain_by_level`的原址边界定型。 |
| F24-Seg-11f | `0x084c0abd..0x084c0ae9` | 44 | `.incbin` | 已按`sound_stereo_gain_by_level`的原址边界定型。 |
| F24-Seg-11f | `0x084c0ae9..0x084c0e3a` | 849 | `.incbin` | 已按`sound_stereo_gain_by_level`的原址边界定型。 |
| F24-Seg-11f | `0x084c0e3a..0x084c0e69` | 47 | `.incbin` | 已按`sound_stereo_gain_by_level`的原址边界定型。 |
| F24-Seg-11f | `0x084c0e69..0x084c35a8` | 10047 | `.incbin` | 已按`sound_stereo_gain_by_level`、`sound_packed_nibble_scale_table`的原址边界定型。 |
| F24-Seg-11f | `0x084c35a8..0x084c3629` | 129 | `.incbin` | 已按`sound_packed_nibble_scale_table`的原址边界定型。 |
| F24-Seg-11f | `0x084c3629..0x084c3688` | 95 | `.incbin` | 已按`sound_packed_nibble_scale_table`的原址边界定型。 |
| F24-Seg-11f | `0x084c3688..0x084c3729` | 161 | `.incbin` | 已按`sound_packed_nibble_scale_table`的原址边界定型。 |
| F24-Seg-11f | `0x084c3729..0x084c3778` | 79 | `.incbin` | 已按`sound_packed_nibble_scale_table`的原址边界定型。 |
| F24-Seg-11f | `0x084c3778..0x084c3829` | 177 | `.incbin` | 已按`sound_packed_nibble_scale_table`的原址边界定型。 |
| F24-Seg-11f | `0x084c3829..0x084c3878` | 79 | `.incbin` | 已按`sound_packed_nibble_scale_table`的原址边界定型。 |
| F24-Seg-11f | `0x084c3878..0x084c3929` | 177 | `.incbin` | 已按`sound_packed_nibble_scale_table`的原址边界定型。 |
| F24-Seg-11f | `0x084c3929..0x084c4a30` | 4359 | `.incbin`、`.hword` | 已按`sound_packed_nibble_scale_table`、`sound_sample_pitch_q12_scale_table`的原址边界定型。 |
| F24-Seg-11f | `0x084c4b20..0x084c4d28` | 520 | `.hword` | 已按`sound_sample_pitch_q12_scale_table`的原址边界定型。 |
| F24-Seg-11f | `0x084c4d2c..0x084c5928` | 3068 | `.hword` | 已按`sound_sample_pitch_q12_scales`的原址边界定型。 |
| F24-Seg-11f | `0x084c592c..0x084c7368` | 6716 | `.hword` | 已按`sound_psg_pitch_settings`、`sound_psg_pitch_grouped_settings`的原址边界定型。 |
| F24-Seg-11f | `0x084c736c..0x084c7568` | 508 | `.hword` | 已按`sound_vibrato_sine_q12`的原址边界定型。 |
| F24-Seg-11f | `0x084c756a..0x084c7572` | 8 | `.hword` | 已按`sound_timer_rate_q12_scales`的原址边界定型。 |
| F24-Seg-11f | `0x084c7574..0x084c7624` | 176 | `.hword` | 已按`sound_adpcm_step_size_table`的原址边界定型。 |
| F24-Seg-11f | `0x084c7628..0x084c7634` | 12 | `.byte` | 已按`sound_dma_reset_data`的原址边界定型。 |

Seg-11a 至 Seg-11f 的 209 个原始块已按六个区间逐项分类，记录对象边界、消费者和查到的指针。其原址分别与备用波形及目录、备用采样数据、音序记录及数据、主采样目录、主采样数据和后续声音查表对应。`ref_scan.py` 的 ROM 指针索引止于 `0x08200000`，较高地址另做全 ROM 字扫描。

## 六、续接

F24 主序已完成，续接 [F05 历史正引用补漏](backlog.md) 的 `[0x0804becc, 0x0804bf20)`。[总进度](../refine-progress.md)
