# Refine Proposal: F24-Seg-7  [0x08112db0..0x08113404)

模块 `asm/24_libc_runtime.s` L4452..5327。路线图 `doc/dev/refine/24_libc_runtime.md` §5。落地计划在 `output/ghidra-runs/F24-Seg-7/plan.json`。

## 段测绘

区间共 1,620 B。5 个原生入口、14 个 `.word`，全部为 `DAT_` 字面量池槽，共 9 种原值。5 处 `.zero 0x2` 均为已表示的对齐填充。

| 入口 | 现名及落地名 |
|---|---|
| `0x08112db0` | `__unpack_d` |
| `0x08112e88` | `exec_addsubdf3_core` |
| `0x081130f4` | `__adddf3` |
| `0x08113124` | `__subdf3` |
| `0x0811315c` | `__muldf3` |

## 数据块分类 (Rule 2/3)

`python tools/asm-regen/ref_scan.py scan --module asm/24_libc_runtime.s --range 0x08112db0 0x08113404` 输出 `blocks=0 REFERENCED=0 NEEDS_REVIEW=0 ZERO=0`。段内也无 `.byte` 原始块。

## 符号化计划 (R1/R2/R3)

| 地址及基线行 | 原自动名 | 原 ROM 值 | 类别 | 新槽名 | 等值源表达式 |
|---|---|---|---|---|---|
| `0x08112e1c` L4510 | `DAT_08112e1c` | `0xfffffc02` | EQ 复用 | `lit_binary64_min_normal_exponent_2e1c` | `BINARY64_MIN_NORMAL_EXPONENT` |
| `0x08112e20` L4512 | `DAT_08112e20` | `0x0fffffff` | EQ 新建 | `lit_binary64_internal_high_unnormalized_limit_2e20` | `BINARY64_INTERNAL_HIGH_UNNORMALIZED_LIMIT` |
| `0x08112e38` L4525 | `DAT_08112e38` | `0x000007ff` | EQ 复用 | `lit_binary64_exponent_field_mask_2e38` | `BINARY64_EXPONENT_FIELD_MASK` |
| `0x08112e7c` L4564 | `DAT_08112e7c` | `0xfffffc01` | EQ 新建 | `lit_binary64_exponent_unbias_delta_2e7c` | `BINARY64_EXPONENT_UNBIAS_DELTA` |
| `0x08112e80` L4566 | `DAT_08112e80` | `0x00000000` | EQ 复用 | `lit_binary64_zero_word_2e80` | `BINARY64_ZERO_WORD` |
| `0x08112e84` L4568 | `DAT_08112e84` | `0x10000000` | EQ 新建 | `lit_binary64_internal_normal_high_bit_2e84` | `BINARY64_INTERNAL_NORMAL_HIGH_BIT` |
| `0x08112ee0` L4629 | `DAT_08112ee0` | `0x03005828` | REF | `lit_libgcc_invalid_double_parts_2ee0` | `gLibgccInvalidDoubleParts` |
| `0x08113090` L4865 | `DAT_08113090` | `0x0fffffff` | EQ 新建 | `lit_binary64_internal_high_unnormalized_limit_3090` | `BINARY64_INTERNAL_HIGH_UNNORMALIZED_LIMIT` |
| `0x081130f0` L4917 | `DAT_081130f0` | `0x1fffffff` | EQ 复用 | `lit_binary64_pack_fraction_high_limit_30f0` | `BINARY64_PACK_FRACTION_HIGH_LIMIT` |
| `0x081131e0` L5039 | `DAT_081131e0` | `0x03005828` | REF | `lit_libgcc_invalid_double_parts_31e0` | `gLibgccInvalidDoubleParts` |
| `0x081133f4` L5321 | `DAT_081133f4` | `0x00000000` | EQ 复用 | `lit_binary64_zero_word_33f4` | `BINARY64_ZERO_WORD` |
| `0x081133f8` L5323 | `DAT_081133f8` | `0x00000001` | EQ 新建 | `lit_binary64_mul_cross_carry_high_word_33f8` | `BINARY64_MUL_CROSS_CARRY_HIGH_WORD` |
| `0x081133fc` L5325 | `DAT_081133fc` | `0x1fffffff` | EQ 复用 | `lit_binary64_pack_fraction_high_limit_33fc` | `BINARY64_PACK_FRACTION_HIGH_LIMIT` |
| `0x08113400` L5327 | `DAT_08113400` | `0x0fffffff` | EQ 新建 | `lit_binary64_internal_high_unnormalized_limit_3400` | `BINARY64_INTERNAL_HIGH_UNNORMALIZED_LIMIT` |

12 个 EQ。已有符号继续取自 `constants/bitops.inc`。两处 REF 以同一 IWRAM USER DATA 标签为目标，GAS 两处固定使用等值符号 `gLibgccInvalidDoubleParts`。

### FUNC_RENAME

无。`__unpack_d`、`__adddf3`、`__subdf3` 和 `__muldf3` 保留 runtime 名。`exec_addsubdf3_core` 两条入边为 `0x08113118` 和 `0x08113150`，现名与共享实现一致。

### PLATE (R5)

| 入口 | ASCII 全文 |
|---|---|
| `0x08112db0` | Unpack a binary64 source at r0 into the parts record at r1. Copy the source high and low words from +0 and +4 to a low-first stack pair, then extract the exponent and sign from the stack high word. Parts fields are kind, sign, exponent, and the low and high significand words at +0, +4, +8, +0xc, and +0x10. Preserve the NaN payload. On nonzero finite paths, shift the fraction left by eight guard bits, then normalize subnormals or insert the implicit leading bit for normal inputs. |
| `0x08112e88` | Combine two unpacked binary64 parts records at r0 and r1 with result storage at r2. Special-value paths can return an operand, the supplied result storage, or the shared invalid-result record. For finite operands, align the significands with sticky bits in the shift loops, add or subtract according to the signs, and normalize as needed. Return the selected result-parts pointer in r0. |
| `0x081130f4` | Add two binary64 operands passed as high/low word pairs in r0/r1 and r2/r3. Unpack both operands, call exec_addsubdf3_core, and pass the selected result-parts pointer to __pack_d. Return the high word in r0 and low word in r1. |
| `0x08113124` | Subtract the second binary64 operand from the first. The operands arrive as high/low word pairs in r0/r1 and r2/r3. Unpack both operands, toggle the second parts record's sign, and call exec_addsubdf3_core. Return the packed high word in r0 and low word in r1. |
| `0x0811315c` | Multiply binary64 operands passed as high/low word pairs in r0/r1 and r2/r3. Unpack both operands and select special-value results before finite multiplication. Use the shared invalid-result record for zero times infinity. Combine four integer partial products, propagate carries and sticky bits, normalize, and pack the result with its high word in r0 and low word in r1. |

### EOL (R2/R3)

| 字面量池槽 | ASCII 全文 |
|---|---|
| `0x08112e1c` | Start subnormal normalization at the minimum normal exponent. |
| `0x08112e20` | Shift the subnormal significand left while its high word is at or below this limit. |
| `0x08112e38` | Recognize the all-ones biased exponent for infinities and NaNs. |
| `0x08112e7c` | Add minus 1023 to convert the normal biased exponent. |
| `0x08112e80` | Load a zero word into r2 on the normal unpack path. |
| `0x08112e84` | Insert the implicit leading bit at bit 28 of the internal high word. |
| `0x08112ee0` | Return the shared result-parts record for opposite-signed infinities. |
| `0x08113090` | Compare the high word of the difference significand minus one before a left shift. |
| `0x081130f0` | Check the internal sum high word for a carry requiring a right shift. |
| `0x081131e0` | Select the same shared result-parts record for zero times infinity. |
| `0x081133f4` | Set the low word of the cross-product carry pair to zero. |
| `0x081133f8` | Set the high word of the cross-product carry pair to one. |
| `0x081133fc` | Test the high product word for a carry requiring a right shift. |
| `0x08113400` | Shift the product significand left while its high word is at or below this limit. |

## carve (R7)、disasm (R4) 及 §5.1 登记

均无。

## 新增 constants / 全局

| 文件 | 符号 | 原值 | 消费用途 |
|---|---|---|---|
| `constants/bitops.inc` | `BINARY64_INTERNAL_HIGH_UNNORMALIZED_LIMIT` | `0x0fffffff` | binary64 内部有效数未达到归一化最高位时的高 word 上限。 |
| `constants/bitops.inc` | `BINARY64_EXPONENT_UNBIAS_DELTA` | `0xfffffc01` | binary64 正常数的编码指数去偏置增量 -1023。 |
| `constants/bitops.inc` | `BINARY64_INTERNAL_NORMAL_HIGH_BIT` | `0x10000000` | binary64 内部有效数高 word 的隐含最高位，包含八位保护位的移位布局。 |
| `constants/bitops.inc` | `BINARY64_MUL_CROSS_CARRY_HIGH_WORD` | `0x00000001` | binary64 乘法的交叉乘积加法溢出时，64 位进位对的高 word。 |
| `constants/iwram.inc` | `gLibgccInvalidDoubleParts` | `0x03005828` | libgcc binary64 无效运算路径交给 __pack_d 的共享 parts 记录。 |

`0x0fffffff` 的既有 `CARD_FIELD_STAT_CLEAR_UPPER4_MASK` 消费于卡片字段，三个浮点消费者复用本段新增的共同归一化下界。`BINARY64_EXPONENT_BIAS` 的 `0x3ff` 是正偏置，本段池值 `0xfffffc01` 是加到指数上的负增量。位 28 和交叉乘积进位对的高 word 在 `constants/bitops.inc` 无已有定义。共享记录在已命名的 IWRAM 分配中无同址符号。保留先前的 `BINARY64_MIN_NORMAL_EXPONENT`、`BINARY64_ZERO_WORD`、`BINARY64_EXPONENT_FIELD_MASK`、`BINARY64_PACK_FRACTION_HIGH_LIMIT`。

## 消费者证据 (R6)

- high。外部双字 ABI 由 `asm/24_libc_runtime.s` L4918..4938、L4939..4963 和 L4964..4989 的保存顺序，以及 `__pack_d` 的共同出参路径 `0x08112d7c..0x08112d96` 交叉验证。传入 `r0/r1` 和 `r2/r3`、返回 `r0/r1` 都按高 word、低 word。`__unpack_d` L4452..4470 从输入 +4 取低 word 到栈 +0，从输入 +0 取高 word 到栈 +4。`0x08112dc0` 的 Thumb 高寄存器指令把 `r2` 改为 `sp`，所以其后读 +6 半字和 +7 字节仍取高 word 的编码字段。
- high。`__unpack_d` L4472..4559 分类零、次正规数、无穷和两种 NaN。指数从 `-1022` 起以跨 word 左移归一化次正规数，正常指数加 `-1023`。正常数在左移八位后写入高 word 的 bit 28，即内部有效数 bit 60。NaN 在 `0x08112e54..0x08112e58` 直接写原 payload，指数槽只供有限非零路径；`0x08112e6e` 载入的零未被后续 limb 合并读取。
- high。共享加减核 L4584..4675 对 NaN、无穷与零选择原操作数、共享无效结果记录或调用者的临时结果。两个零在 `0x08112f08..0x08112f1c` 复制记录再对符号求 AND。L4676..4777 处理指数差、跨 word 移位与 sticky，指数差大于 63 时单独处理。L4825..4865 的左移判定先算结果有效数减一，以比较高 word `0x0fffffff`，高 word 等于限值时补比低 word `0xfffffffe`。L4879..4908 的同域高 word 上限 `0x1fffffff` 则决定是否右移并增加指数。`__subdf3` 在 `0x08113146..0x08113148` 翻转第二操作数的 parts 符号位后复用同一核。
- high。`__muldf3` 的有限分支用四次 `__muldi3` 合并 32 位 limb 的偏积。L5130..5142 比较交叉项和并写进位对 `(low=0, high=1)`，L5177..5180 再累加该进位。`0x0811330c..0x08113354` 高于 `0x1fffffff` 时右移并递增指数，`0x08113356..0x081133a6` 高 word 不大于 `0x0fffffff` 时左移并递减指数。尾段保留低积与 sticky 证据并进入 `__pack_d`。
- high。`0x08112eda` 在异号无穷相加路径取池 `0x08112ee0`，`0x081131da` 在零乘无穷路径取池 `0x081131e0`。两条路径把同址 IWRAM 记录交给 `__pack_d`。对整份 ROM 的对齐地址扫描另有 Seg-8 的 `0x08113478`，其加载点 `0x08113474` 也是除法无效运算后共用记录。符号限定其消费者角色，未给记录内容或初始化方式下结论。

## 求助

无。
