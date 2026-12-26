# Refine Proposal: F24-Seg-1  [0x08110dc8..0x081112d8)

模块 `asm/24_libc_runtime.s` L4..709。路线图见 `doc/dev/refine/24_libc_runtime.md` §5。落地计划在 `output/ghidra-runs/F24-Seg-1/plan.json`。

## 段测绘

区间共 1,296 B，包含 10 个现有函数入口、21 个 `.word` 和 21 个 `DAT_` 槽。段内无 `ROM_INCBIN` 或 `.byte` 原始块。

| 地址 | 现名 | 落地名 |
|---|---|---|
| `0x08110dc8` | `__submore` | 保留 |
| `0x08110e48` | `ungetc` | 保留 |
| `0x08110f28` | `fflush` | 保留 |
| `0x08110fbc` | `init_sfp_entry` | 保留 |
| `0x08110ff4` | `__sfmoreglue` | 保留 |
| `0x08111024` | `__sfp` | 保留 |
| `0x08111098` | `_cleanup_r` | 保留 |
| `0x081110a8` | `invoke_cleanup_r` | 保留 |
| `0x081110b8` | `__sinit` | 保留 |
| `0x08111118` | `_free_r` | 保留 |

## 数据块分类 (Rule 2/3)

`python tools/asm-regen/ref_scan.py scan --module asm/24_libc_runtime.s --range 0x08110dc8 0x081112d8` 返回 `blocks=0 REFERENCED=0 NEEDS_REVIEW=0 ZERO=0`。段外有用户导出原 ROM 字面量直接指向的 allocator bin 初始映像、trim 和 pad 配置，按 R7 在原地址结构化。

## 符号化计划 (R1/R2/R3)

4 EQ、10 REF 和 7 KEEP。10 个 REF 接通 data USER label 和 DATA 引用。7 个 KEEP 用 `+ 1` 生成真实 Thumb 回调地址。`0x081111f0` 的 Ghidra DATA 目标为 `newlib_malloc_remainder_bin`，源表达式用同址的 `newlib_malloc_bin_state + 8`。

| 地址及行号 | 原自动名 | ROM 原值 | 类别 | 新槽名 | GAS 表达式 |
|---|---|---|---|---|---|
| `0x08110e0c` L40 | `DAT_08110e0c` | `0x000003fd` | EQ | `lit_newlib_ungetc_heap_tail_offset_0e0c` | `NEWLIB_UNGETC_HEAP_TAIL_OFFSET` |
| `0x08110ed8` L146 | `DAT_08110ed8` | `0x09ed4d94` | REF | `lit_newlib_impure_ptr_0ed8` | `newlib_impure_ptr` |
| `0x08110f3c` L201 | `DAT_08110f3c` | `0x09ed4d94` | REF | `lit_newlib_impure_ptr_0f3c` | `newlib_impure_ptr` |
| `0x08110f40` L203 | `DAT_08110f40` | `0x08110f29` | KEEP | `lit_newlib_flush_all_callback_0f40` | `fflush + 1` |
| `0x08110f84` L239 | `DAT_08110f84` | `0x09ed4d94` | REF | `lit_newlib_impure_ptr_0f84` | `newlib_impure_ptr` |
| `0x08110fe4` L301 | `DAT_08110fe4` | `0x081125cd` | KEEP | `lit_newlib_file_read_callback_0fe4` | `__sread + 1` |
| `0x08110fe8` L303 | `DAT_08110fe8` | `0x08112601` | KEEP | `lit_newlib_file_write_callback_0fe8` | `__swrite + 1` |
| `0x08110fec` L305 | `DAT_08110fec` | `0x08112641` | KEEP | `lit_newlib_file_seek_callback_0fec` | `__sseek + 1` |
| `0x08110ff0` L307 | `DAT_08110ff0` | `0x08112681` | KEEP | `lit_newlib_file_close_callback_0ff0` | `__sclose + 1` |
| `0x08111094` L396 | `DAT_08111094` | `0x0000ffff` | EQ | `lit_newlib_file_unassigned_fd_1094` | `NEWLIB_FILE_UNASSIGNED_FD` |
| `0x081110a4` L404 | `DAT_081110a4` | `0x08110f29` | KEEP | `lit_newlib_cleanup_flush_callback_10a4` | `fflush + 1` |
| `0x081110b4` L419 | `DAT_081110b4` | `0x09ed4d94` | REF | `lit_newlib_impure_ptr_10b4` | `newlib_impure_ptr` |
| `0x08111114` L465 | `DAT_08111114` | `0x08111099` | KEEP | `lit_newlib_reent_cleanup_callback_1114` | `_cleanup_r + 1` |
| `0x0811118c` L526 | `DAT_0811118c` | `0x09ed4d98` | REF | `lit_newlib_malloc_bin_state_118c` | `newlib_malloc_bin_state` |
| `0x08111190` L528 | `DAT_08111190` | `0x09ed51a0` | REF | `lit_newlib_malloc_trim_threshold_1190` | `newlib_malloc_trim_threshold` |
| `0x08111194` L530 | `DAT_08111194` | `0x09ed51a4` | REF | `lit_newlib_malloc_top_pad_1194` | `newlib_malloc_top_pad` |
| `0x081111f0` L579 | `DAT_081111f0` | `0x09ed4da0` | REF | `lit_newlib_malloc_remainder_bin_11f0` | `newlib_malloc_bin_state + 8` |
| `0x0811122c` L611 | `DAT_0811122c` | `0x000001ff` | EQ | `lit_newlib_malloc_small_bin_size_limit_122c` | `NEWLIB_MALLOC_SMALL_BIN_SIZE_LIMIT` |
| `0x08111230` L613 | `DAT_08111230` | `0x09ed4d98` | REF | `lit_newlib_malloc_bin_state_1230` | `newlib_malloc_bin_state` |
| `0x08111280` L659 | `DAT_08111280` | `0x00000554` | EQ | `lit_newlib_malloc_bin_high_bucket_limit_1280` | `NEWLIB_MALLOC_BIN_HIGH_BUCKET_LIMIT` |
| `0x081112a4` L679 | `DAT_081112a4` | `0x09ed4d98` | REF | `lit_newlib_malloc_bin_state_12a4` | `newlib_malloc_bin_state` |

### 新常量与目标标签

| `constants/bitops.inc` 新符号 | 原值 | 消费用途 |
|---|---|---|
| `NEWLIB_UNGETC_HEAP_TAIL_OFFSET` | `0x000003fd` | 将内嵌的 3 B 推回数据放到 1024 B 分配区尾端。 |
| `NEWLIB_FILE_UNASSIGNED_FD` | `0x0000ffff` | 预留 FILE 条目时保存为半字的描述符 -1。 |
| `NEWLIB_MALLOC_SMALL_BIN_SIZE_LIMIT` | `0x000001ff` | 小型内存块 bin 的大小比较上限。 |
| `NEWLIB_MALLOC_BIN_HIGH_BUCKET_LIMIT` | `0x00000554` | 大块大小右移 9 后选择最后一段大小相关 bin 公式的阈值。 |

现有 `0x000001ff` 是 OAM、SIO 或其他字段的掩码，`0x0000ffff` 常量多为卡片哨兵及 OAM 字段。FILE 预留槽的描述符和 allocator 小块比较按各自消费者取名。`0x3fd`、`0x554` 在现有 `constants/` 无同值符号。

| ROM 地址 | 新 USER 标签 | 消费用途 |
|---|---|---|
| `0x09ed4d98` | `newlib_malloc_bin_state` | allocator bin 映像基址。`+4` 作为分组 bitmap，`+8` 槽参与读取和更新 top chunk 指针。 |
| `0x09ed4da0` | `newlib_malloc_remainder_bin` | allocator last-remainder bin 的 sentinel 地址。 |
| `0x09ed51a0` | `newlib_malloc_trim_threshold` | 合并后的 top chunk 达到此值时调用 trim。 |
| `0x09ed51a4` | `newlib_malloc_top_pad` | 传给 trim 的 padding，其他地址的扩堆消费者也会将它加入请求。 |

复用 Seg-8 的 `newlib_impure_ptr` (`0x09ed4d94`) 及既有 `fflush`、`_cleanup_r`、`__sread`、`__swrite`、`__sseek`、`__sclose` 入口。六个函数入口均以原定义为准，`+ 1` 只用于这七处字面量。

### FUNC_RENAME

无。标准 libc ABI 和另外两处已命名内部包装沿用现名。

### PLATE (R5)

| 地址 | ASCII 文本 |
|---|---|
| `0x08110dc8` | Grow the FILE pushback buffer. Move the inline three-byte buffer into the end of a new 1024-byte block, or double an existing heap buffer and move its saved bytes into the second half. Return zero on success or -1 on allocation failure. |
| `0x08110e48` | Push one input byte back onto a FILE stream and return the byte. Initialize stdio or switch an update stream to reading when needed. Rewind a matching previous byte or use the pushback buffer, expanding it if full. Return -1 for EOF or failure. |
| `0x08110f28` | Flush buffered output via the FILE write callback, repeating partial writes until complete. For a null stream, walk streams in the default reentrancy record and flush each. Return -1 and set the stream error flag when a write makes no progress. |
| `0x08110fbc` | Initialize a standard FILE entry with the supplied flags, descriptor and reentrancy record. Set its callback cookie to the FILE pointer itself and install __sread, __swrite, __sseek and __sclose. |
| `0x08110ff4` | Allocate a 12-byte stream-list header followed by the requested number of 0x58-byte FILE entries. Set the next link, count and entries pointer, then zero the entries. Return the header or NULL on allocation failure. |
| `0x08111024` | Find an unused FILE entry in the stream-list chain. Grow the chain by four entries if needed. Reserve the entry, clear its buffer fields and set its descriptor to -1. Set error 12 in the reentrancy record and return NULL if allocation fails. |
| `0x08111098` | Walk the FILE entries in the supplied reentrancy record and call fflush for each active stream. |
| `0x081110a8` | Load the default reentrancy record from newlib_impure_ptr and call _cleanup_r to flush its streams. |
| `0x081110b8` | Initialize stdin, stdout and stderr in the supplied reentrancy record. Install the _cleanup_r hook at offset 0x3c, mark stdio initialized at offset 0x38 and set up the first three-entry stream-list node. |
| `0x08111118` | Release a non-null allocation using the newlib allocator state. Coalesce adjacent free chunks, merge with the top chunk when adjacent and attempt to trim it at the configured threshold. Otherwise preserve the remainder-bin link or insert the merged chunk into its size bin. |

## carve 计划 (R7)

从 `asm/rom.s:4312` 的 `[0x09ed4d98,0x0a000000)` 原块按序拆三处，共 0x410 B。`newlib_impure_ptr` 和它引用的 `0x09ed4aa8` 重入记录位于该起点之前，保持两个对象与 allocator 数据的独立边界。

| 范围 | 源标签 | 原始布局 | 正引用证据 |
|---|---|---|---|
| `[0x09ed4d98,0x09ed51a0)` 0x408 B | `newlib_malloc_bin_state` | 前两字为 0，随后 128 对同值指针。第 `i` 对 (`0 <= i < 128`) 容纳 `newlib_malloc_bin_state + 8*i` 的原值，分别为初始双向列表中的两个自环链接。首对指向基址，末对指向 `0x09ed5190`。逐对输出两条原位 `.word` 表达式。 | 基址有 15 个代码池 direct word，含 `0811118c`、`08111230`、`081112a4`，以及该映像自己的两项自指。`0x09ed4da0` 有 2 个代码池 direct word `081111f0`、`08111774` 和与其对应的两项自指。 |
| `[0x09ed51a0,0x09ed51a4)` 4 B | `newlib_malloc_trim_threshold` | `.word 0x00020000`。 | `08111190` 的 raw word 指向该阈值，`08111170..08111176` 读取并比较 top chunk 大小。 |
| `[0x09ed51a4,0x09ed51a8)` 4 B | `newlib_malloc_top_pad` | `.word 0x00000000`。 | `08111194`、`0811152c` 的两个 raw word 指向该配置。`0811117a..0811117e` 读取后传给 `_malloc_trim_r`，`081114d4..081114d8` 还将其加到系统扩堆请求。 |

`ref_scan.py --block` 对这些 ROM 尾段目标返回技术性 ZERO，其 word 索引仅接受 `< 0x08200000` 的目标。另以全 ROM 每 2 B 对齐精确 raw word 扫描得到表中的正引用。三次切分以旧区间 0x12b268、0x12ae60、0x12ae5c 依次执行，保留最终尾部 `[0x09ed51a8,0x0a000000)` 的 0x12ae58 B。后续代码消费者按 F24 路线图的对应段接通本段符号。

## disasm 计划 (R4)

无。段内各代码区间已经反汇编。

## §5.1 登记 (Rule 3)

无新增项。

## 消费者证据 (R6)

- `asm/24_libc_runtime.s:13..35` 的推进量是 `1024 - 3`，循环复制 FILE 内嵌推回缓冲区的三个字节。L41..59 则用 `_realloc_r` 将动态缓冲区倍增，并将原长数据移到后半区 (high)。
- L81..90、L195..198、L208..217、L414..416 读 Seg-8 已确定的默认重入记录指针。L255..259 用 FILE `+0x1c` 作为传给写入回调的 cookie，L289 写入 FILE 本身。L290..297 按 read/write/seek/close 的顺序存四个奇数回调值，各目标真实入口见 L3343、3371、3403、3437 (high)。
- L333..392 的 FILE 槽获取以 `+0xc` 的半字标志 0 判断空槽，用 1 占位，将 `+0xe` 设为 `0xffff`。L3350、3410、3441 的 `ldrsh` 把描述符作为有符号半字。L399..400 的 reentrant cleanup 只把 `fflush + 1` 交给 `_fwalk`，L423..426 在重入结构 `+0x3c` 安装 `_cleanup_r + 1` 并设置 `+0x38` 初始化标记 (high)。
- L489..519 在 allocator 基址 `+8` 读写 top chunk 指针，比较合并大小后调用 trim。L567..575 以相同的 `base + 8` 地址作 remainder 链表 sentinel，将两个链接写到该头的 `+8/+0xc`。L1320..1344 的 `_malloc_r` 用同一头处理上次分割的余块，证明它与单独取出的 top chunk 指针使用是不同字段语义 (high)。
- L595..608 中的 0x1ff 决定小块按 `size >> 3` 计算 bin 下标。L615、L650..661 将 `size >> 9` 与 0x554 比较，随后选 `size >> 18` 加 0x7c 的最后一段公式或固定 bin 0x7e。L664..675 用下标乘 8 寻址，再位或更新 `base + 4` 的 bin 组 bitmap (high)。

## 求助

无。
