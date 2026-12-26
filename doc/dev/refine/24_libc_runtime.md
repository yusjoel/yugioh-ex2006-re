# 函数和数据细化计划 · `asm/24_libc_runtime.s`

建档于 2026-12-26。模块范围为 `[0x08110dc8, 0x084c7638)`，共 3,893,360 B。前置工作为 F23-Seg-10，提交 `6f339858`。

## 一、测绘基线

- 模块起点来自 `tools/asm-regen/split_manifest.tsv`，右端是 `ghidra-export-range` 的末地址 `0x084c7637` 加 1。Ghidra 只读测绘覆盖整个区间，共 110 个函数、170 个函数体区间。最后一个函数 `__negdi2` 的右端为 `0x0811439a`，其后 6 B 是对齐填充。
- 源码的地址、指令编码、对齐及原始块连续覆盖本模块，逐项与原 ROM 字节相等。基线含 3,012 个 word、162 个数据自动名、213 个原始块。
- `[0x08110dc8, 0x081143a0)` 含 newlib 与 libgcc 函数、池槽和跳表。10 个段按地址均分，内部分界都落在原生函数入口，已核对完整函数体不会跨过分界。`[0x081143a0, 0x084c7638)` 是本文件的尾部数据，单列第 11 段。若需拆批，按综述表中的地址顺序编为 Seg-11a、Seg-11b 等。

## 二、执行顺序

逐段核对池槽、静态表和原始块。尾部数据按完整对象、实际消费者与引用范围定分界。F23 已记录的声音序列表、振音查表和混合字序相邻表在其所属区间复核。跨出模块右端的表按同一对象核对，ROM 偏移保持原值。

## 三、当前进度

已完成 10/11 段。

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
| F24-Seg-11 | `0x081143a0..0x084c7638` | 3,879,576 | 0 | 2,862 | 12 | 209 / 3,868,076 | 待处理 |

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

Seg-11 的 209 个原始块在处理该段时逐项分类，记录对象边界、消费者和查到的指针。`ref_scan.py` 的 ROM 指针索引止于 `0x08200000`，较高地址另做全 ROM 字扫描。

## 六、续接

下一段为 F24-Seg-11，`[0x081143a0, 0x084c7638)`。[总进度](../refine-progress.md)
