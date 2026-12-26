# Refine Proposal: F24-Seg-8  [0x08113404..0x081138fc)

模块 `asm/24_libc_runtime.s` L5336..6065。路线图 `doc/dev/refine/24_libc_runtime.md` §5。落地计划在 `output/ghidra-runs/F24-Seg-8/plan.json`。

## 段测绘

区间共 1,272 B。10 个原生入口、6 个 `.word`，全部是 `DAT_` 字面量池槽，共 5 种原值。8 处 `.zero 0x2` 为已表示的对齐填充。

| 入口 | 现名及落地名 |
|---|---|
| `0x08113404` | `__divdf3` |
| `0x0811358c` | `__fpcmp_parts_d` |
| `0x0811368c` | `__cmpdf2` |
| `0x081136b8` | `compare_double_eq` |
| `0x08113704` | `compare_double_ne` |
| `0x08113750` | `compare_double_gt` |
| `0x0811379c` | `compare_double_ge` |
| `0x081137e8` | `compare_double_lt` |
| `0x08113834` | `compare_double_le` |
| `0x08113880` | `__floatsidf` |

## 数据块分类 (Rule 2/3)

`python tools/asm-regen/ref_scan.py scan --module asm/24_libc_runtime.s --range 0x08113404 0x081138fc` 输出 `blocks=0 REFERENCED=0 NEEDS_REVIEW=0 ZERO=0`。段内也无 `.byte` 原始块。

## 符号化计划 (R1/R2/R3)

| 地址及基线行 | 原自动名 | 原 ROM 值 | 类别 | 新槽名 | 等值源表达式 |
|---|---|---|---|---|---|---|
| `0x08113478` L5402 | `DAT_08113478` | `0x03005828` | REF 复用 | `lit_libgcc_invalid_double_parts_3478` | `gLibgccInvalidDoubleParts` |
| `0x08113584` L5549 | `DAT_08113584` | `0x00000000` | EQ 复用 | `lit_binary64_zero_word_3584` | `BINARY64_ZERO_WORD` |
| `0x08113588` L5551 | `DAT_08113588` | `0x10000000` | EQ 复用 | `lit_binary64_internal_normal_high_bit_3588` | `BINARY64_INTERNAL_NORMAL_HIGH_BIT` |
| `0x081138b0` L6024 | `DAT_081138b0` | `0xc1e00000` | EQ 新建 | `lit_binary64_int32_min_high_word_38b0` | `BINARY64_INT32_MIN_HIGH_WORD` |
| `0x081138b4` L6026 | `DAT_081138b4` | `0x00000000` | EQ 复用 | `lit_binary64_zero_word_38b4` | `BINARY64_ZERO_WORD` |
| `0x081138f8` L6065 | `DAT_081138f8` | `0x0fffffff` | EQ 复用 | `lit_binary64_internal_high_unnormalized_limit_38f8` | `BINARY64_INTERNAL_HIGH_UNNORMALIZED_LIMIT` |

5 个 EQ 从 `constants/bitops.inc` 解析。唯一 REF 连接上一段已注册的 IWRAM USER DATA 标签，GAS 固定使用等值符号 `gLibgccInvalidDoubleParts`。

### FUNC_RENAME

无。保留四个带 `__` 的 runtime 入口和六个比较包装现名。六个包装保留对应等式及关系比较约定，逐一在注释交代符号返回值与 NaN 返回码。

### PLATE (R5)

| 入口 | ASCII 全文 |
|---|---|
| `0x08113404` | Divide binary64 operands passed as high/low word pairs in r0/r1 and r2/r3. Unpack both operands and select the special-value paths. Use the shared invalid-result record for zero divided by zero or infinity divided by infinity. For two finite nonzero operands, adjust the exponent and build the quotient with a descending bit selector and a shifting remainder. Adjust the halfway guard-bit case using the remainder and pass the selected record to __pack_d. Return the high word in r0 and low word in r1. |
| `0x0811358c` | Compare the two unpacked binary64 parts records at r0 and r1. Return -1, 0, or +1 for ordered operands and +1 when either operand is NaN. Resolve infinity and signed zero before comparing finite signs, exponents, and unsigned significand words. Reverse magnitude ordering for equal negative signs. |
| `0x0811368c` | Unpack the binary64 operands from high/low word pairs in r0/r1 and r2/r3. Return the signed ordering code from __fpcmp_parts_d, which returns +1 if either operand is NaN. |
| `0x081136b8` | Unpack the binary64 operands from high/low word pairs in r0/r1 and r2/r3. Return +1 for NaN or the ordering code from __fpcmp_parts_d. A zero result satisfies the equality test. |
| `0x08113704` | Unpack the binary64 operands from high/low word pairs in r0/r1 and r2/r3. Return +1 for NaN or the ordering code from __fpcmp_parts_d. A nonzero result satisfies the inequality test. |
| `0x08113750` | Unpack the binary64 operands from high/low word pairs in r0/r1 and r2/r3. Return -1 for NaN or the ordering code from __fpcmp_parts_d. A positive result satisfies the greater-than test. |
| `0x0811379c` | Unpack the binary64 operands from high/low word pairs in r0/r1 and r2/r3. Return -1 for NaN or the ordering code from __fpcmp_parts_d. A nonnegative result satisfies the greater-than-or-equal test. |
| `0x081137e8` | Unpack the binary64 operands from high/low word pairs in r0/r1 and r2/r3. Return +1 for NaN or the ordering code from __fpcmp_parts_d. A negative result satisfies the less-than test. |
| `0x08113834` | Unpack the binary64 operands from high/low word pairs in r0/r1 and r2/r3. Return +1 for NaN or the ordering code from __fpcmp_parts_d. A nonpositive result satisfies the less-than-or-equal test. |
| `0x08113880` | Convert the signed 32-bit input in r0 to binary64, returning the high word in r0 and low word in r1. Return the exact word pair for the signed minimum directly. For other inputs, mark zero or normalize the absolute magnitude from exponent 60 and pass the parts record to __pack_d. |

### EOL (R2/R3)

| 字面量池槽 | ASCII 全文 |
|---|---|
| `0x08113478` | Select the shared result-parts record when both operands are zero or both are infinity. |
| `0x08113584` | Initialize the low word of the quotient bit selector to zero. |
| `0x08113588` | Start the quotient bit selector at bit 28 of the high word. |
| `0x081138b0` | Return the binary64 high word for the exact signed 32-bit minimum. |
| `0x081138b4` | Return the zero low word for the exact signed 32-bit minimum. |
| `0x081138f8` | Shift the integer magnitude left until its high word exceeds this limit. |

## carve (R7)、disasm (R4) 及 §5.1 登记

均无。

## 新增 constants / 全局

| 文件 | 符号 | 原值 | 消费用途 |
|---|---|---|---|
| `constants/bitops.inc` | `BINARY64_INT32_MIN_HIGH_WORD` | `0xc1e00000` | 有符号 32 位最小值转换成 binary64 后的高 word，低 word 为零。 |

`constants/*.inc` 无 `0xc1e00000` 同值定义。复用 `BINARY64_ZERO_WORD`、`BINARY64_INTERNAL_NORMAL_HIGH_BIT`、`BINARY64_INTERNAL_HIGH_UNNORMALIZED_LIMIT`，以及 `constants/iwram.inc` 的 `gLibgccInvalidDoubleParts`。新增常量只覆盖精确返回常量的高 word。

## 消费者证据 (R6)

- high。`__divdf3` L5336..5349 将 `r0/r1` 与 `r2/r3` 的高低 word 依次保存给 `__unpack_d`，L5540..5546 将所选 parts 记录交给 `__pack_d`，返回高 word 在 `r0`、低 word 在 `r1`。`0x0811346a..0x08113476` 对零除以零、无穷除以无穷选择 `0x03005828`，与上一段两个无效结果消费者共用。
- high。`__divdf3` L5430..5459 对有限非零操作数取指数差，分子有效数小于分母时左移分子并将指数减一。L5460..5505 以 `(low=0, high=0x10000000)` 从内部有效数 bit 60 开始试商，每轮比较两个 word，当余数足够时设当前商位并减分母，随后右移商位选择器、左移余数。L5506..5539 商低八位等于 `0x80` 时检查 bit 8 与余数，任一非零则加 `0x80`，再把商的双字写入 parts 记录。
- high。`__fpcmp_parts_d` L5552..5705 的 NaN 分支直接返回 `+1`；两个带符号零返回 0。普通有序比较按符号、带符号指数、再按无符号高低 word 比较有效数，同为负数时反转幅值次序。`__cmpdf2` L5707..5725 直接转发核心结果。六个关系包装传入同样的高低 word 对，有序时转发 `-1/0/+1`，NaN 路径见下表。`asm/23_sound_cardlist_libc.s` 的十进制转换消费者以 `cmp r0,#0` 后的分支使用结果。

| 包装 | NaN 返回点及值 | 已见消费者的失败分支 |
|---|---|---|
| `compare_double_eq` | `0x081136f2` 返回 `+1` | `0x081105c8` 的 `bne`，另见 `0x081105f0`、`0x081106f6`。 |
| `compare_double_ne` | `0x0811373e` 返回 `+1` | 未见直接调用。其有序路径与 `compare_double_eq` 同样转发核心值。 |
| `compare_double_gt` | `0x0811378a` 返回 `-1` | `0x08110922` 的 `ble`。 |
| `compare_double_ge` | `0x081137d6` 返回 `-1` | `0x0811087c` 的 `blt`。 |
| `compare_double_lt` | `0x08113822` 返回 `+1` | `0x08110782` 的 `bge`，另见 `0x08110910`、`0x0811095e`。 |
| `compare_double_le` | `0x0811386e` 返回 `+1` | `0x0811071a` 的 `bgt`。 |

- high。`__floatsidf` L5997..6065 读取 `r0` 为 signed int32。零标 kind 2 后交给 `__pack_d`。`0x081138a4..0x081138ac` 对 `0x80000000` 专门返回 `(high=0xc1e00000, low=0)`，按 binary64 解码等于 `-2147483648.0`。其余非零值将绝对值放入有效数，从指数 60 开始左移，直至高 word 超过 `0x0fffffff`，随后调用 `__pack_d`。

## 求助

无。
