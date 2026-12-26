# Refine Proposal: F24-Seg-2  [0x081112d8..0x081119d0)

模块 `asm/24_libc_runtime.s` L714..1691。路线图见 `doc/dev/refine/24_libc_runtime.md` §5。落地计划在 `output/ghidra-runs/F24-Seg-2/plan.json`。

## 段测绘

区间共 1,784 B，包含 5 个现有函数入口、30 个 `DAT_` word 和 15 种原值。段内无 `ROM_INCBIN` 或 `.byte` 原始块。

| 地址 | 现名 | 落地名 |
|---|---|---|
| `0x081112d8` | `_malloc_trim_r` | 保留 |
| `0x08111398` | `_fwalk` | 保留 |
| `0x081113d8` | `__smakebuf` | 保留 |
| `0x081114b4` | `grow_heap_via_sbrk` | 保留 |
| `0x08111610` | `_malloc_r` | 保留 |

## 数据块分类 (Rule 2/3)

`python tools/asm-regen/ref_scan.py scan --module asm/24_libc_runtime.s --range 0x081112d8 0x081119d0` 返回 `blocks=0 REFERENCED=0 NEEDS_REVIEW=0 ZERO=0`。四个段外原始 word 有本段实际消费者，见 R7。

## 符号化计划 (R1/R2/R3)

7 EQ、21 REF 和 2 KEEP。21 REF 接通 data USER 目标和 DATA 引用。两个现有 ABI Thumb 地址使用 `+ 1`，合计 23 个 GAS pin。

| 地址及基线行 | 原自动名 | ROM 原值 | 类别 | 新槽名 | 源表达式 |
|---|---|---|---|---|---|
| `0x08111360` L779 | `DAT_08111360` | `0x09ed4d98` | REF | `lit_newlib_malloc_bin_state_1360` | `newlib_malloc_bin_state` |
| `0x08111364` L781 | `DAT_08111364` | `0x00000fef` | EQ | `lit_newlib_malloc_trim_rounding_bias_1364` | `NEWLIB_MALLOC_TRIM_ROUNDING_BIAS` |
| `0x08111368` L783 | `DAT_08111368` | `0x09ed51b4` | REF | `lit_newlib_malloc_sbrk_footprint_1368` | `newlib_malloc_sbrk_footprint` |
| `0x0811136c` L785 | `DAT_0811136c` | `0x09ed51a8` | REF | `lit_newlib_malloc_sbrk_base_136c` | `newlib_malloc_sbrk_base` |
| `0x08111394` L806 | `DAT_08111394` | `0x09ed51b4` | REF | `lit_newlib_malloc_sbrk_footprint_1394` | `newlib_malloc_sbrk_footprint` |
| `0x08111448` L904 | `DAT_08111448` | `0x08112641` | KEEP | `lit_newlib_file_default_seek_callback_1448` | `__sseek + 1` |
| `0x081114b0` L960 | `DAT_081114b0` | `0x08111099` | KEEP | `lit_newlib_reent_cleanup_callback_14b0` | `_cleanup_r + 1` |
| `0x08111528` L1038 | `DAT_08111528` | `0x09ed4d98` | REF | `lit_newlib_malloc_bin_state_1528` | `newlib_malloc_bin_state` |
| `0x0811152c` L1040 | `DAT_0811152c` | `0x09ed51a4` | REF | `lit_newlib_malloc_top_pad_152c` | `newlib_malloc_top_pad` |
| `0x08111530` L1042 | `DAT_08111530` | `0x09ed51a8` | REF | `lit_newlib_malloc_sbrk_base_1530` | `newlib_malloc_sbrk_base` |
| `0x08111534` L1044 | `DAT_08111534` | `0x0000100f` | EQ | `lit_newlib_malloc_grow_rounding_bias_1534` | `NEWLIB_MALLOC_GROW_ROUNDING_BIAS` |
| `0x08111538` L1046 | `DAT_08111538` | `0xfffff000` | EQ | `lit_newlib_malloc_page_align_down_mask_1538` | `NEWLIB_MALLOC_PAGE_ALIGN_DOWN_MASK` |
| `0x0811153c` L1048 | `DAT_0811153c` | `0x09ed51b4` | REF | `lit_newlib_malloc_sbrk_footprint_153c` | `newlib_malloc_sbrk_footprint` |
| `0x081115b0` L1110 | `DAT_081115b0` | `0x09ed51b4` | REF | `lit_newlib_malloc_sbrk_footprint_15b0` | `newlib_malloc_sbrk_footprint` |
| `0x081115b4` L1112 | `DAT_081115b4` | `0x09ed4d98` | REF | `lit_newlib_malloc_bin_state_15b4` | `newlib_malloc_bin_state` |
| `0x08111604` L1155 | `DAT_08111604` | `0x09ed51b4` | REF | `lit_newlib_malloc_sbrk_footprint_1604` | `newlib_malloc_sbrk_footprint` |
| `0x08111608` L1157 | `DAT_08111608` | `0x09ed51ac` | REF | `lit_newlib_malloc_peak_footprint_a_1608` | `newlib_malloc_peak_footprint_a` |
| `0x0811160c` L1159 | `DAT_0811160c` | `0x09ed51b0` | REF | `lit_newlib_malloc_peak_footprint_b_160c` | `newlib_malloc_peak_footprint_b` |
| `0x0811167c` L1218 | `DAT_0811167c` | `0x000001f7` | EQ | `lit_newlib_malloc_small_request_fast_path_limit_167c` | `NEWLIB_MALLOC_SMALL_REQUEST_FAST_PATH_LIMIT` |
| `0x08111680` L1220 | `DAT_08111680` | `0x09ed4d98` | REF | `lit_newlib_malloc_bin_state_1680` | `newlib_malloc_bin_state` |
| `0x081116e0` L1275 | `DAT_081116e0` | `0x00000554` | EQ | `lit_newlib_malloc_bin_high_bucket_limit_16e0` | `NEWLIB_MALLOC_BIN_HIGH_BUCKET_LIMIT` |
| `0x0811170c` L1300 | `DAT_0811170c` | `0x09ed4d98` | REF | `lit_newlib_malloc_bin_state_170c` | `newlib_malloc_bin_state` |
| `0x08111774` L1357 | `DAT_08111774` | `0x09ed4da0` | REF | `lit_newlib_malloc_remainder_bin_1774` | `newlib_malloc_bin_state + 8` |
| `0x081117b0` L1389 | `DAT_081117b0` | `0x000001ff` | EQ | `lit_newlib_malloc_small_bin_size_limit_17b0` | `NEWLIB_MALLOC_SMALL_BIN_SIZE_LIMIT` |
| `0x081117fc` L1433 | `DAT_081117fc` | `0x00000554` | EQ | `lit_newlib_malloc_bin_high_bucket_limit_17fc` | `NEWLIB_MALLOC_BIN_HIGH_BUCKET_LIMIT` |
| `0x08111820` L1453 | `DAT_08111820` | `0x09ed4d98` | REF | `lit_newlib_malloc_bin_state_1820` | `newlib_malloc_bin_state` |
| `0x08111870` L1500 | `DAT_08111870` | `0x09ed4d98` | REF | `lit_newlib_malloc_bin_state_1870` | `newlib_malloc_bin_state` |
| `0x08111900` L1582 | `DAT_08111900` | `0x09ed4d98` | REF | `lit_newlib_malloc_bin_state_1900` | `newlib_malloc_bin_state` |
| `0x0811194c` L1622 | `DAT_0811194c` | `0x09ed4d98` | REF | `lit_newlib_malloc_bin_state_194c` | `newlib_malloc_bin_state` |
| `0x081119cc` L1691 | `DAT_081119cc` | `0x09ed4d98` | REF | `lit_newlib_malloc_bin_state_19cc` | `newlib_malloc_bin_state` |

### 新常量和目标标签

| `constants/bitops.inc` 新常量 | 原值 | 消费用途 |
|---|---|---|
| `NEWLIB_MALLOC_TRIM_ROUNDING_BIAS` | `0x00000fef` | 释放空闲顶块时加上 4096 减 17 的偏置，再按页计算。 |
| `NEWLIB_MALLOC_GROW_ROUNDING_BIAS` | `0x0000100f` | 已建立的堆将 16 B 最小余块及 4095 B 向上对齐偏置加到请求。 |
| `NEWLIB_MALLOC_PAGE_ALIGN_DOWN_MASK` | `0xfffff000` | 按 4 KiB 页对齐扩堆请求。 |
| `NEWLIB_MALLOC_SMALL_REQUEST_FAST_PATH_LIMIT` | `0x000001f7` | 已对齐请求进入连续两个小 bin 快速查找的比较上限。 |

按 `constants/` 原值核对。`0xfef`、`0x100f` 无同值现名。`0x1f7` 的现有 G2D 常量和 `0xfffff000` 的场景字段掩码各属不同消费者。复用 Seg-1 的 `NEWLIB_MALLOC_BIN_HIGH_BUCKET_LIMIT = 0x554` 和 `NEWLIB_MALLOC_SMALL_BIN_SIZE_LIMIT = 0x1ff`。保留 `0x1f7` 的独立常量用于已对齐请求的双 bin 快速路径。

| ROM 地址 | 新 USER 标签 |
|---|---|
| `0x09ed51a8` | `newlib_malloc_sbrk_base` |
| `0x09ed51ac` | `newlib_malloc_peak_footprint_a` |
| `0x09ed51b0` | `newlib_malloc_peak_footprint_b` |
| `0x09ed51b4` | `newlib_malloc_sbrk_footprint` |

复用 Seg-1 的 `newlib_malloc_bin_state` (`0x09ed4d98`) 和 `newlib_malloc_top_pad` (`0x09ed51a4`)。`0x09ed4da0` 的 remainder sentinel 在 Ghidra 接同名的 `newlib_malloc_remainder_bin`，源文件沿用等值 `newlib_malloc_bin_state + 8`。`base + 8` 也是真正保存 top chunk 指针的 word，两个用法由寻址区分。作为 bin sentinel 时用地址本身及其 `+8/+0xc` 链接。作为 top 字段时取 `base + 8` 处的指针值。所有 ROM 引用仍用原物理地址。

### FUNC_RENAME

无。保留本段 5 个入口及各自 ABI。

### PLATE (R5)

| 地址 | ASCII 文本 |
|---|---|
| `0x081112d8` | Compute a page-sized release from the top chunk after accounting for the caller's pad. Require the current break to equal the top chunk end before requesting a negative sbrk increment. On success update the top header and footprint and return 1. If the release fails, requery the break, update the tracking fields when the remaining top is large enough, and return 0. |
| `0x08111398` | Walk the stream-list chain at reentrancy record offset 0x1d8. Visit each 0x58-byte FILE entry whose flags are nonzero, pass its pointer to the callback, and return the bitwise OR of the callback results. |
| `0x081113d8` | Select and allocate a 1024-byte FILE buffer. Use the inline one-byte buffer when unbuffered mode is set or allocation fails. Query descriptor status for regular-file buffering with __sseek or terminal line buffering, and install _cleanup_r after a successful allocation. |
| `0x081114b4` | Extend the allocator heap using the reentrancy record in r0 and internal chunk size in r1. Add configured padding and request more space via wrap_sbrk_r. Extend the old top in place when contiguous. Otherwise use a second break increment for alignment, install a new top, and fence off or free the old top. Maintain the recorded break base, sbrk footprint and two high-water counters. |
| `0x08111610` | Round the request to an aligned internal chunk size with a 16-byte minimum. Search small or size-selected bins, the last remainder, and nonempty bin groups before splitting the top chunk. Grow the heap when needed. Return the payload address after the eight-byte header, or NULL if space is still insufficient. |

## carve 计划 (R7)

从 `asm/rom.s:4446` 的 `[0x09ed51a8,0x0a000000)` 原块，按四个单 word 的边界顺序拆出字段。`0x09ed51a0` 和 `0x09ed51a4` 配置已经由 Seg-1 结构化。四个新字段共 16 B，位于 top pad 之后。

| 原范围 | 源标签 | 原值 | ROM 全量对齐字引用 | 消费用途 |
|---|---|---|---|---|
| `[0x09ed51a8,0x09ed51ac)` | `newlib_malloc_sbrk_base` | `0xffffffff`，有符号初值 -1。 | `0811136c`、`08111530`。 | 首次接受非连续扩堆时记录初始 break。trim 失败后重新查询 break 时从中减去这个基准。 |
| `[0x09ed51ac,0x09ed51b0)` | `newlib_malloc_peak_footprint_a` | `0x00000000`。 | `08111608`。 | 将当前 sbrk 占用量与本字段比较，较大时更新。 |
| `[0x09ed51b0,0x09ed51b4)` | `newlib_malloc_peak_footprint_b` | `0x00000000`。 | `0811160c`。 | 再次将同一个当前占用量与本字段独立比较，较大时更新。 |
| `[0x09ed51b4,0x09ed51b8)` | `newlib_malloc_sbrk_footprint` | `0x00000000`。 | `08111368`、`08111394`、`0811153c`、`081115b0`、`08111604`。 | 扩堆时累加，trim 成功时扣减，trim 失败而重新查询有效时按 break 差重算。 |

`ref_scan.py --block` 对这些段外目标返回技术性 ZERO。该工具的 word 索引限目标 `< 0x08200000`。以原 ROM 每 2 B 对齐精确扫描复核到上表所列入边，再与实际 LDR/STR 消费核对。四次切分的旧块长度依次为 0x12ae58、0x12ae54、0x12ae50、0x12ae4c，最后从 `0x09ed51b8` 保留 0x12ae48 B 尾段。两个峰值字段的更新条件由同一当前值驱动，以各自地址对应现有的 A/B 次序。

## disasm 计划 (R4)

无。

## §5.1 登记 (Rule 3)

无新增项。

## 消费者证据 (R6)

- `asm/24_libc_runtime.s:721` 起读 `[bin_state+8]` 指向的 top chunk。`0x081112f4..08111308` 计算 `(((top_size - pad + 0xfef) / 0x1000) - 1) << 12`，除法调用 `__udivsi3`。`08111312..08111326` 要求当前 break 与顶块末地址相等才发负增量。L756..772 和 L786..799 分别处理 trim 失败后的查询与 trim 成功后的统计更新 (high)。
- L813..838 展开 `_fwalk` 的 `reent + 0x1d8` 链头和 0x58 B stride。L823..829 只传一个 `FILE*` 给回调，并按位 OR 每次返回值。L853..895 的 `__smakebuf` 用描述符和状况缓冲读取 `st_mode`，L892..900 检查标准 `__sseek + 1`。分配后 L932..953 安装 `_cleanup_r + 1` 和按状态选择行缓冲 (high)。
- L985..1017 的首次 `wrap_sbrk_r` 接受本轮 chunk 大小加 top pad，未记录 break 时加 16 B，已有 break 时计算 `(chunk_size + top_pad + 0x100f) & 0xfffff000`。L1024..1035 直接检查与原顶块连续的扩展。L1060..1107 处理非连续扩展、8 B 对齐和第二次 break 增量。L1114..1132 保留尾部边界标记，并在原顶块足够大时将剩余接回 free。L1134..1146 各自比较更新两个峰值 (high)。
- L1168..1179 先把请求规范化为最小 16 B、8 B 对齐的内部块。L1184..1199 启动 `<=0x1f7` 的两个小 bin 快速检查。L1265..1277 与 L1425..1435 复用最后一级的 `size >> 9` 分档阈值 0x554。L1324..1347 操作 last-remainder bin，L1484..1579 扫四 bin 一组的 bitmap，L1590..1615 和 L1667..1682 在不足时扩堆并从 top 返回有效载荷 (high)。

## 地址序跟进

`wrap_sclose_r` (`0x08112bb4`) 和 `stub_semihost_close` (`0x08112a8c`) 的名称应在 F24-Seg-6 修正。`081113f0..081113f8` 实传 `(reent, fd, stat*)`，`08112bb4..08112bc2` 转发 `(fd, stat*)`，`08112a90` 把 `0x2000` 写入 `stat + 4`。`08111414..08111424` 用该字段的 `0xf000` 位组判定字符设备。本段消费说明已按文件状态路径订正。

## 求助

无。
