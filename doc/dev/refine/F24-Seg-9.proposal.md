# Refine Proposal: F24-Seg-9  [0x081138fc..0x08113e78)

模块 `asm/24_libc_runtime.s` L6065..6854。路线图 `doc/dev/refine/24_libc_runtime.md` §5。落地计划在 `output/ghidra-runs/F24-Seg-9/plan.json`。

## 段测绘

区间共 1,404 B。10 个原生入口、11 个 `.word`，全部是 `DAT_` 字面量池槽，共 7 种原值。8 处 `.zero 0x2` 为已表示的对齐填充。

| 入口 | 现名及落地名 |
|---|---|
| `0x081138fc` | `__fixdfsi` |
| `0x08113970` | `__negdf2` |
| `0x08113998` | `__make_dp` |
| `0x081139c0` | `__truncdfsf2` |
| `0x08113a04` | `__pack_f` |
| `0x08113abc` | `__unpack_f` |
| `0x08113b38` | `exec_addsubsf3_core` |
| `0x08113cb4` | `__addsf3` |
| `0x08113ce0` | `__subsf3` |
| `0x08113d14` | `__mulsf3` |

## 数据块分类 (Rule 2/3)

`python tools/asm-regen/ref_scan.py scan --module asm/24_libc_runtime.s --range 0x081138fc 0x08113e78` 输出 `blocks=0 REFERENCED=0 NEEDS_REVIEW=0 ZERO=0`。段内也无 `.byte` 原始块。

## 符号化计划 (R1/R2/R3)

| 地址及基线行 | 原自动名 | 原 ROM 值 | 类别 | 新槽名 | 等值源表达式 |
|---|---|---|---|---|---|---|
| `0x08113940` L6104 | `DAT_08113940` | `0x7fffffff` | EQ 复用 | `lit_newlib_signed_long_max_3940` | `NEWLIB_SIGNED_LONG_MAX` |
| `0x08113a00` L6204 | `DAT_08113a00` | `0x3fffffff` | EQ 新建 | `lit_binary64_to_binary32_discarded_low_bits_mask_3a00` | `BINARY64_TO_BINARY32_DISCARDED_LOW_BITS_MASK` |
| `0x08113aac` L6304 | `DAT_08113aac` | `0x007fffff` | EQ 新建 | `lit_binary32_fraction_mask_3aac` | `BINARY32_FRACTION_MASK` |
| `0x08113ab0` L6306 | `DAT_08113ab0` | `0xff800000` | EQ 新建 | `lit_binary32_sign_exponent_mask_3ab0` | `BINARY32_SIGN_EXPONENT_MASK` |
| `0x08113ab4` L6308 | `DAT_08113ab4` | `0x807fffff` | EQ 新建 | `lit_binary32_sign_fraction_mask_3ab4` | `BINARY32_SIGN_FRACTION_MASK` |
| `0x08113ab8` L6310 | `DAT_08113ab8` | `0x7fffffff` | EQ 新建 | `lit_binary32_magnitude_mask_3ab8` | `BINARY32_MAGNITUDE_MASK` |
| `0x08113afc` L6347 | `DAT_08113afc` | `0x3fffffff` | EQ 新建 | `lit_binary32_internal_unnormalized_limit_3afc` | `BINARY32_INTERNAL_UNNORMALIZED_LIMIT` |
| `0x08113b88` L6438 | `DAT_08113b88` | `0x03005840` | REF | `lit_libgcc_invalid_float_parts_3b88` | `gLibgccInvalidFloatParts` |
| `0x08113c84` L6585 | `DAT_08113c84` | `0x3ffffffe` | EQ 新建 | `lit_binary32_internal_difference_minus_one_limit_3c84` | `BINARY32_INTERNAL_DIFFERENCE_MINUS_ONE_LIMIT` |
| `0x08113d94` L6727 | `DAT_08113d94` | `0x03005840` | REF | `lit_libgcc_invalid_float_parts_3d94` | `gLibgccInvalidFloatParts` |
| `0x08113e74` L6854 | `DAT_08113e74` | `0x3fffffff` | EQ 新建 | `lit_binary32_internal_unnormalized_limit_3e74` | `BINARY32_INTERNAL_UNNORMALIZED_LIMIT` |

9 个 EQ 与 2 个 REF。两处 REF 连接同一 IWRAM USER DATA 标签，GAS 固定使用等值符号 `gLibgccInvalidFloatParts`。

### FUNC_RENAME

无。保留 9 个 runtime 名及有实证的共享实现名 `exec_addsubsf3_core`，后者有 `0x08113cd4` 和 `0x08113d08` 两条 BL 入边。

### PLATE (R5)

| 入口 | ASCII 全文 |
|---|---|
| `0x081138fc` | Convert the binary64 high/low word pair in r0/r1 to a signed 32-bit integer in r0, truncating finite in-range values toward zero. Return zero for NaN, zero, or a finite exponent below zero. For infinity or an exponent above 30, select the corresponding signed 32-bit bound. Otherwise right-shift the internal significand by 60 minus the unbiased exponent and apply the input sign. |
| `0x08113970` | Unpack the binary64 high/low word pair in r0/r1, toggle the parts sign, and repack with __pack_d. Return high and low words in r0 and r1. |
| `0x08113998` | Build a binary64 parts record from kind in r0, sign in r1, exponent in r2, low significand word in r3, and high significand word on the incoming stack. Pack the record with __pack_d and return the high/low word pair in r0/r1. |
| `0x081139c0` | Narrow the binary64 high/low word pair in r0/r1 to a packed binary32 value in r0. Unpack the input and form the binary32 significand by shifting the internal double significand right by 30. Fold the discarded low bits into a sticky bit and pass kind, sign, exponent, and significand to __make_fp. |
| `0x08113a04` | Pack the binary32 parts record at r0 into a word in r0. The parts fields are kind at +0, sign at +4, exponent at +8, and significand at +0xc. Handle NaN, infinity, and signed zero. For finite values, branch on the exponent to pack a subnormal, zero, a normal value, or infinity. On the normal path, round the seven guard bits with a tie-to-even test. Pack fraction, exponent, and sign into their binary32 fields. |
| `0x08113abc` | Read the binary32 word at r0 and unpack it into the parts record at r1. The fields are kind, sign, exponent, and significand at +0, +4, +8, and +0xc. Classify zeros, infinities, and NaNs. Preserve the NaN payload, left-normalize subnormals, and add the implicit leading bit to the normal significand after its seven-bit shift. |
| `0x08113b38` | Combine binary32 parts records at r0 and r1 using result storage at r2. Return the selected parts-record pointer. Handle NaNs, infinities, and signed zeros before finite arithmetic. Align significands with sticky bits for exponent gaps up to 31. Add equal-sign significands or subtract opposite-sign ones, then normalize as needed. |
| `0x08113cb4` | Add packed binary32 operands in r0 and r1. Unpack both, call exec_addsubsf3_core, and return the packed binary32 result from __pack_f in r0. |
| `0x08113ce0` | Subtract packed binary32 r1 from packed binary32 r0. Unpack both operands, toggle the sign of the second parts record, and call exec_addsubsf3_core. Return the packed binary32 result from __pack_f in r0. |
| `0x08113d14` | Multiply packed binary32 operands in r0 and r1, returning the packed result in r0. Unpack both operands and handle NaNs, infinities, and zeros. Use the shared invalid-result record for zero times infinity. Multiply the finite significands with __muldi3, normalize the product, and adjust the halfway case using the low product word before calling __pack_f. |

### EOL (R2/R3)

| 字面量池槽 | ASCII 全文 |
|---|---|
| `0x08113940` | Return this positive signed 32-bit bound directly, or add one for the negative bound. |
| `0x08113a00` | Check the 30 discarded low bits for a sticky bit before packing binary32. |
| `0x08113aac` | Keep bits 0 through 22 of the packed fraction. |
| `0x08113ab0` | Clear the destination fraction field before inserting the fraction. |
| `0x08113ab4` | Clear the destination exponent field before inserting the encoded exponent. |
| `0x08113ab8` | Clear the destination sign bit before inserting the parts sign. |
| `0x08113afc` | Left-shift the internal subnormal significand while it is at or below this limit. |
| `0x08113b88` | Use the shared binary32 result-parts record for opposite-signed infinities. |
| `0x08113c84` | Compare the difference magnitude minus one before a left normalization shift. |
| `0x08113d94` | Pass the shared binary32 result-parts record to __pack_f for zero times infinity. |
| `0x08113e74` | Left-shift the product while its upper word is at or below this limit. |

## carve (R7)、disasm (R4) 及 §5.1 登记

均无。

## 新增 constants / 全局

| 文件 | 符号 | 原值 | 消费用途 |
|---|---|---|---|
| `constants/bitops.inc` | `BINARY64_TO_BINARY32_DISCARDED_LOW_BITS_MASK` | `0x3fffffff` | binary64 收窄时，检测丢弃的低 30 位以合入 sticky 位。 |
| `constants/bitops.inc` | `BINARY32_FRACTION_MASK` | `0x007fffff` | binary32 编码中的低 23 位小数字段。 |
| `constants/bitops.inc` | `BINARY32_SIGN_EXPONENT_MASK` | `0xff800000` | 装入 binary32 小数前保留符号和指数字段。 |
| `constants/bitops.inc` | `BINARY32_SIGN_FRACTION_MASK` | `0x807fffff` | 装入 binary32 指数前保留符号和小数字段。 |
| `constants/bitops.inc` | `BINARY32_MAGNITUDE_MASK` | `0x7fffffff` | 装入 binary32 符号前保留指数和小数字段。 |
| `constants/bitops.inc` | `BINARY32_INTERNAL_UNNORMALIZED_LIMIT` | `0x3fffffff` | binary32 内部有效数未达到隐含最高位 bit 30 时的最大值。 |
| `constants/bitops.inc` | `BINARY32_INTERNAL_DIFFERENCE_MINUS_ONE_LIMIT` | `0x3ffffffe` | binary32 异号加减比较有效数差的幅值减一时的左规限值。 |
| `constants/iwram.inc` | `gLibgccInvalidFloatParts` | `0x03005840` | libgcc binary32 无效运算路径交给 __pack_f 的共享 parts 记录。 |

`0x08113940` 复用 `NEWLIB_SIGNED_LONG_MAX`。目标上的两段转换共享有符号 32 位边界 `0x7fffffff`，负边界也由同样的加一指令得到，既有 `asm/23_sound_cardlist_libc.s` 的证据在 `0x08110c38..0x08110c44` 附近。`__pack_f` 的 `0x7fffffff` 是 binary32 格式的符号清除掩码，现有同值的 `BINARY64_HIGH_MAGNITUDE_MASK` 对应 binary64 高 word。`0x3fffffff` 分为一个收窄时取低 30 位的掩码，以及两处对内部有效数 bit 30 的归一化范围比较。其余新增掩码、差值减一比较界限与 IWRAM 地址在 `constants/*.inc` 没有已定义的同值符号。

## 消费者证据 (R6)

- high。`__fixdfsi` L6065..6129 将 `r0/r1` 高低 word 解包，零和 NaN 直接回 0。`0x08113932..0x0811393c` 遇无穷或指数 `>30` 按符号选正负界；指数 `<0` 回 0。指数 `0..30` 用 `__lshrdi3` 将低字先行的有效数对右移 `60-exp`，取低 word 后应用原符号。`__negdf2` L6131..6149 也先解包，在 parts +4 处翻转符号，再由 `__pack_d` 产生原外部高低字序。
- high。`__make_dp` L6151..6169 用三个寄存器接 kind、sign、exp，`r3` 接内部有效数低 word，入口 `[sp]` 接高 word，组成 parts 再走 `__pack_d`。`__truncdfsf2` L6171..6202 从 `r0/r1` 高低 word 转入 `__unpack_d`。`0x081139d4..0x081139f8` 合成 `(high << 2) | (low >> 30)`，并检查低 word 的低 30 位。低 30 位中任一位为 1 就把结果 bit 0 置 1，然后调用 `__make_fp(kind,sign,exp,significand)`。
- high。`__pack_f` L6205..6302 以内部分支构造 binary32。NaN 路径在 `0x08113a1c..0x08113a20` 置 payload bit 20，`__unpack_f` 在 `0x08113b0e..0x08113b1a` 用同一位区分本实现的两类 NaN。打包将指数 `<-126` 的移位差额限制为 25，超出则将有效数置零，此支路直接进入七位剥离。指数 `>127` 走无穷分支；普通指数支路在 `0x08113a6a..0x08113a88` 处理七个保护位和半途取偶。`0x08113a8a..0x08113aa8` 分别合成小数位 22:0、指数位 30:23 与符号位 31。
- high。`__unpack_f` L6311..6380 从指针读取一个 packed word，输出 kind、sign、exp、significand 四个 word。次正规数从指数 `-126` 开始把带七个保护位的小数左移至超过 `0x3fffffff`；正常数的指数减 127 后给已经左移七位的小数补上 bit 30；NaN 保留输入 payload。
- high。共享 binary32 加减核 L6390..6610 先处理 NaN、无穷和零。`0x08113be0..0x08113c38` 比较指数差，差值超过 31 时清较小指数方的有效数，否则逐位移位并保留 sticky。`0x08113c66..0x08113c7e` 对异号相加所得幅值先减一，比较 `0x3ffffffe`，并在左移时同步减指数。用无符号比较使幅值零经减一后离开循环。正负同号分支相加，结果最高位进位时右移并加指数。两个外层函数从 `r0/r1` 接收 packed binary32，以 `r0` 返回 packed 结果，减法在 `0x08113cfe..0x08113d00` 先翻转第二操作数 parts 符号。
- high。`__mulsf3` 在 `0x08113dd4..0x08113ddc` 将两个 32 位有效数零扩展传给 `__muldi3`，`0x08113e20..0x08113e44` 在上半 word 不超过 `0x3fffffff` 时跨 word 左规并减指数。`0x08113e46..0x08113e5a` 当上半 word 的低七位为 `0x40` 时检查 bit 7 与下半 word，按分支加 `0x40`，最终用 `__pack_f` 组字。
- high。`0x08113b84` 的异号无穷路径和 `0x08113d8e` 的零乘无穷路径分别读取 `0x08113b88` 和 `0x08113d94`，将同一 IWRAM 记录交给 `__pack_f`。全 ROM 逐字节检查只有这两处及 Seg-10 的 `0x08113ee8` 命中原值 `0x03005840`，后者在 `0x08113ee2` 用于零除以零或无穷除以无穷。符号以消费者角色为界，和 Seg-7 的 `gLibgccInvalidDoubleParts` 分开命名。

## 求助

无。
