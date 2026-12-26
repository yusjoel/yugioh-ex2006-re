# Refine Proposal: F24-Seg-4  [0x08111dc0..0x081122a8)

模块 `asm/24_libc_runtime.s` L2254..2923。路线图 `doc/dev/refine/24_libc_runtime.md` §5。落地计划在 `output/ghidra-runs/F24-Seg-4/plan.json`。

## 段测绘

区间共 1,256 B，9 个现有函数入口与 17 个 `DAT_` 池槽，涉及 13 种原值。段内无 `ROM_INCBIN` 或 `.byte` 原始块。

| 地址 | 现名 | 落地名 |
|---|---|---|
| `0x08111dc0` | `_pow5mult` | 保留 |
| `0x08111e58` | `_lshift` | 保留 |
| `0x08111ef8` | `__mcmp` | 保留 |
| `0x08111f38` | `__mdiff` | 保留 |
| `0x08112028` | `_ulp` | 保留 |
| `0x08112074` | `_b2d` | 保留 |
| `0x08112130` | `_d2b` | 保留 |
| `0x08112218` | `_ratio` | 保留 |
| `0x08112268` | `_mprec_log10` | 保留 |

## 数据块分类 (Rule 2/3)

`python tools/asm-regen/ref_scan.py scan --module asm/24_libc_runtime.s --range 0x08111dc0 0x081122a8` 返回 `blocks=0 REFERENCED=0 NEEDS_REVIEW=0 ZERO=0`。段外 ROM 的整数小幂表有本段直接消费者，按 R7 原址结构化。

## 符号化计划 (R1/R2/R3)

15 EQ、2 REF。REF 复用已有 10 的幂表并接通新增的 5 幂表，共两项等值 GAS pin。

| 地址及基线行 | 原自动名 | ROM 原值 | 类别 | 新槽名 | 源表达式 |
|---|---|---|---|---|---|
| `0x08111e0c` L2293 | `DAT_08111e0c` | `0x09e58680` | REF | `lit_newlib_small_powers_of_five_1e0c` | `newlib_small_powers_of_five` |
| `0x08111e10` L2295 | `DAT_08111e10` | `0x00000271` | EQ | `lit_newlib_pow5_cache_seed_1e10` | `NEWLIB_POW5_CACHE_SEED` |
| `0x08112004` L2561 | `DAT_08112004` | `0x0000ffff` | EQ | `lit_newlib_mdiff_low_half_mask_2004` | `NEWLIB_WORD_LOW_HALF_MASK` |
| `0x0811203c` L2593 | `DAT_0811203c` | `0x7ff00000` | EQ | `lit_binary64_high_exponent_mask_203c` | `BINARY64_HIGH_EXPONENT_MASK` |
| `0x08112040` L2595 | `DAT_08112040` | `0xfcc00000` | EQ | `lit_binary64_exponent_minus_52_delta_2040` | `BINARY64_EXPONENT_MINUS_52_DELTA` |
| `0x081120bc` L2662 | `DAT_081120bc` | `0x3ff00000` | EQ | `lit_binary64_one_high_word_20bc` | `BINARY64_ONE_HIGH_WORD` |
| `0x08112104` L2703 | `DAT_08112104` | `0x3ff00000` | EQ | `lit_binary64_one_high_word_2104` | `BINARY64_ONE_HIGH_WORD` |
| `0x0811212c` L2727 | `DAT_0811212c` | `0x3ff00000` | EQ | `lit_binary64_one_high_word_212c` | `BINARY64_ONE_HIGH_WORD` |
| `0x08112198` L2781 | `DAT_08112198` | `0x000fffff` | EQ | `lit_binary64_high_fraction_mask_2198` | `BINARY64_HIGH_FRACTION_MASK` |
| `0x0811219c` L2783 | `DAT_0811219c` | `0x7fffffff` | EQ | `lit_binary64_high_magnitude_mask_219c` | `BINARY64_HIGH_MAGNITUDE_MASK` |
| `0x081121e4` L2823 | `DAT_081121e4` | `0xfffffbcd` | EQ | `lit_binary64_normal_integer_exponent_delta_21e4` | `BINARY64_NORMAL_INTEGER_EXPONENT_DELTA` |
| `0x08112214` L2848 | `DAT_08112214` | `0xfffffbce` | EQ | `lit_binary64_subnormal_integer_exponent_base_2214` | `BINARY64_SUBNORMAL_INTEGER_EXPONENT_BASE` |
| `0x08112280` L2903 | `DAT_08112280` | `0x3ff00000` | EQ | `lit_binary64_one_high_word_2280` | `BINARY64_ONE_HIGH_WORD` |
| `0x08112284` L2905 | `DAT_08112284` | `0x00000000` | EQ | `lit_binary64_zero_word_2284` | `BINARY64_ZERO_WORD` |
| `0x08112288` L2907 | `DAT_08112288` | `0x09e5868c` | REF | `lit_newlib_decimal_powers_of_ten_2288` | `newlib_decimal_powers_of_ten` |
| `0x081122a0` L2921 | `DAT_081122a0` | `0x40240000` | EQ | `lit_binary64_ten_high_word_22a0` | `BINARY64_TEN_HIGH_WORD` |
| `0x081122a4` L2923 | `DAT_081122a4` | `0x00000000` | EQ | `lit_binary64_zero_word_22a4` | `BINARY64_ZERO_WORD` |

### 新常量和目标标签

| `constants/bitops.inc` 新常量 | 原值 | 消费用途 |
|---|---|---|
| `NEWLIB_POW5_CACHE_SEED` | `0x00000271` | 按 5^4 起始建立 newlib 多精度 5 的幂缓存。 |
| `BINARY64_EXPONENT_MINUS_52_DELTA` | `0xfcc00000` | binary64 相邻值间距计算中，从编码指数减去 52 阶。 |
| `BINARY64_HIGH_MAGNITUDE_MASK` | `0x7fffffff` | 保留 binary64 高 word 的指数和小数位，清符号位。 |
| `BINARY64_NORMAL_INTEGER_EXPONENT_DELTA` | `0xfffffbcd` | 常规 binary64 格式拆为整数乘以 2 的幂时的指数增量 -1075。 |
| `BINARY64_SUBNORMAL_INTEGER_EXPONENT_BASE` | `0xfffffbce` | 非正规 binary64 格式拆为整数乘以 2 的幂时的指数基值 -1074。 |
| `BINARY64_TEN_HIGH_WORD` | `0x40240000` | binary64 10.0 的高 word。 |

复用 F24-Seg-3 的 `NEWLIB_WORD_LOW_HALF_MASK`，在比较低半字或取低半字参与借位时均选择 bits 0-15。复用 F23-Seg-10 的 `BINARY64_HIGH_EXPONENT_MASK`、`BINARY64_HIGH_FRACTION_MASK`、`BINARY64_ONE_HIGH_WORD`、`BINARY64_ZERO_WORD` 及 `newlib_decimal_powers_of_ten`。既有 `0x7fffffff` 用作有符号 long 饱和值或帧计数掩码，本段按 binary64 高 word 的符号字段保留另一语义符号。`0xfcc00000` 为 −52 个编码指数阶，F23 的既有 `0xfcb00000` 对应 −53 阶。

在 `0x09e58680` 建 USER 标签 `newlib_small_powers_of_five`。`0x08112288` 的 REF 则直接接既有 `0x09e5868c` 处 `newlib_decimal_powers_of_ten`。

### FUNC_RENAME

无。9 个 newlib ABI 名沿用现有拼写。`__mcmp`、`__mdiff` 保留双下划线。`_ulp`、`_b2d`、`_ratio`、`_mprec_log10` 输出 binary64 高 word 于 r0、低 word 于 r1，延续 F23-Seg-10 已确认的调用约定。

### PLATE (R5)

| 入口 | ASCII 文本 |
|---|---|
| `0x08111dc0` | Scale a Bigint by a nonnegative power of five. Select 5, 25 or 125 for the low two exponent bits, then use the cached chain starting at 5^4 in the reentrancy record. Create missing cache entries by squaring and recycle replaced input values. |
| `0x08111e58` | Left-shift a Bigint magnitude into a new allocation. Insert zero whole limbs, shift the remaining bits with carry, and append a nonzero final carry. Recycle the input and return the new value. |
| `0x08111ef8` | Compare two Bigint magnitudes. Return their used-word-count difference if the counts differ. Otherwise compare unsigned words from most significant to least and return -1, 0 or 1. |
| `0x08111f38` | Compare the operand magnitudes, allocate a Bigint and subtract the smaller from the larger with halfword borrow propagation. Store the ordering sign and trim high zero words. Return a one-word zero when the inputs compare equal. |
| `0x08112028` | Build a positive binary64 spacing from the input exponent field. Subtract 52 exponent steps and encode the result as normal or subnormal, with a minimum of one least subnormal unit. Return the high word in r0 and low word in r1. |
| `0x08112074` | Normalize the most significant words of a Bigint magnitude into the fraction of a binary64 result with exponent bias 1023. Store the significant-bit count of the highest limb through the output pointer. Return the high word in r0 and low word in r1. |
| `0x08112130` | Convert a binary64 magnitude into a Bigint significand and output a binary exponent and bit count. Restore the implicit leading bit for a nonzero exponent field and remove trailing zero bits across the fraction words. The input high and low words are in r1 and r2. |
| `0x08112218` | Approximate a ratio of two Bigint magnitudes. Convert both with _b2d, adjust for the difference in their top-limb bit counts and whole limb counts, then divide the normalized binary64 values. Return the high word in r0 and low word in r1. |
| `0x08112268` | Return 10 raised to a nonnegative integer exponent as binary64. Read the shared table through exponent 23, or start at 1.0 and multiply repeatedly by 10.0. Return the high word in r0 and low word in r1. |

## carve 计划 (R7)

`asm/rom.s:2905` 原留范围 `[0x09e58679,0x09e5868c)` 为 0x13 B。前 7 B 保持原址，拆出 `[0x09e58680,0x09e5868c)` 的 `newlib_small_powers_of_five`，按同位 `.word 5, 25, 125` 输出。新的 12 B 紧邻既有的 25 项 binary64 十进制幂表。小 5 幂表是一项一个 u32，既有 10 幂表是一项一对高/低 u32。

`ref_scan.py scan --block 0x09e58680:0xc` 返回技术性 ZERO，其原 word 索引只接受目标 `< 0x08200000`。全 ROM 每 2 B 对齐扫描 12 个字节地址只发现 `0x08111e0c → 0x09e58680`。`0x08111dd4..08111ddc` 的直接取址与 word 索引确认正引用和 3 项边界。

## disasm / §5.1

无新增项。

## 消费者证据 (R6)

- `asm/24_libc_runtime.s:2261..2273` 以非零 `k & 3` 减一做索引，使用 `_multadd` 处理 `5^1`、`5^2`、`5^3`。L2276..2306 对 `k >> 2` 使用 `reent + 0x48` 缓存头，以 625 建首项并按需平方。L2310..2326 按余指数的位选取并更新积。F23 `asm/23_sound_cardlist_libc.s:19406`、19432 从十进制转换到此 (high)。
- `asm/24_libc_runtime.s:2356..2411` 分配新 Bigint、写入低端零整 word 和位移后的字，再回收旧对象。L2422..2452 在 word 数不同的情况下直接返回差值，等长时按无符号高到低比较。L2467..2494 的 `__mdiff` 按大小交换操作数并记录 sign，L2513..2558 以低半字掩码与借位分步减，原有半字写入位置 `08111fd6/fd8` 和 `08111ff8/fffa` 保持 (high)。
- L2583..2623 先从高 word 取偏置指数，再减去编码的 52 步。调整后的指数大于零时构造正常间距，其他指数走次正规分支，最小低 word 设 1。L2641..2645 的 `_b2d` 输出最高一 limb 内的 `32 - clz`，L2863..2886 的 `_ratio` 再叠加 limb 数差乘 32，调整指数后调用 `__divdf3` (high)。
- L2746..2758 对 `_d2b` 的 r1 高 word 抽取小数位、清符号、读取指数，正常指数补隐含首位。L2760..2808 去尾零并生成一或两个 limbs。L2812..2820 的正常路径使用 `raw_exp - 1075 + trailing_zero_count`。L2825..2837 的非正规路径使用 `-1074 + trailing_zero_count` 并按最高 limb 计算位数 (high)。
- L2894..2901 的 `_mprec_log10` 对有效非负指数 0..23 直接查 F23 的表，同一 8 B 项先读高 word 到 r0、后读低 word 到 r1。L2909..2917 对 `n >= 24` 从 1.0 开始重复乘以 10.0。既有表本身有 25 项，当前入口的分支上界为 23 (high)。

## 求助

无。
