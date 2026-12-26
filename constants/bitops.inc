@ =============================================================================
@ Bit-manipulation algorithm constants
@ Used by count_set_bits_in_word (0x08030208) parallel popcount implementation
@ =============================================================================

@ Popcount parallel-reduction masks (standard Hamming weight algorithm)
@ Step 1: 2-bit groups -- count bits pairwise
.equ POPCOUNT_MASK_ODD,   0xaaaaaaaa  @ even-bit pairs mask (bits set every other, hi); 1 Seg-4 use
.equ POPCOUNT_MASK_EVEN,  0x55555555  @ odd-bit pairs mask (bits set every other, lo); 1 use
@ Step 2: 4-bit groups -- sum 2-bit counts
.equ POPCOUNT_MASK_HI2,   0xcccccccc  @ hi nibble-pair mask (bits[3:2] of each group); 1 use
.equ POPCOUNT_MASK_LO2,   0x33333333  @ lo nibble-pair mask (bits[1:0] of each group); 1 use
@ Step 3: 8-bit groups -- sum 4-bit counts
.equ POPCOUNT_MASK_HI4,   0xf0f0f0f0  @ hi-4 mask (upper nibble of each byte); 1 use
.equ POPCOUNT_MASK_LO4,   0x0f0f0f0f  @ lo-4 mask (lower nibble of each byte); 1 use
@ Step 4: 16-bit groups -- sum 8-bit counts
.equ POPCOUNT_MASK_HI8,   0xff00ff00  @ hi-8 mask (upper byte of each halfword); 1 use
.equ POPCOUNT_MASK_LO8,   0x00ff00ff  @ lo-8 mask (lower byte of each halfword); 1 use
@ Step 5: final merge -- OAM_ATTR0_HIDDEN (0x0000ffff, oam_attr.inc) reused for MASK_LO16

@ F23-Seg-8
.equ LIBGCC_MULTIPLY_LOW_HALF_MASK, 0xffff  @ 64 位乘法的 16 位分量掩码。
.equ WORD_ZERO_BYTE_BIAS, 0xfefefeff  @ 按字检测零字节，先加此值再与原值反码和每字节高位相与。
.equ WORD_BYTE_HIGH_BITS, 0x80808080  @ 每字节最高位，供按字检测零字节。

@ F23-Seg-9
.equ SVFSCANF_FRAME_ALLOC_NEG_0X270, 0xfffffd90  @ 格式化输入例程的 0x270 B 栈帧分配增量。
.equ SVFSCANF_INT_CLEAR_FLAGS_7_6_9, 0xfffffd3f  @ 整数扫描接收前导零时清标志位 6、7、9。
.equ SVFSCANF_INT_CLEAR_FLAGS_8_6, 0xfffffe3f  @ 整数扫描接收数位后清标志位 6 到 8。
.equ SVFSCANF_INTEGER_PREFIX_CURSOR_SP_OFFSET, 0x101  @ 整数缓冲区起始后 1 B 的栈偏移，用于 x 或 X 前缀。
.equ SVFSCANF_INT_CLEAR_FLAG_8, 0xfffffeff  @ 整数扫描接收 x 或 X 后清位 8。
.equ SVFSCANF_FLOAT_CLEAR_FLAGS_8_6, 0xfffffebf  @ 浮点扫描接收小数点时清标志位 6、8。
.equ SVFSCANF_FLOAT_CLEAR_FLAGS_9_8, 0xfffffcff  @ 浮点扫描接收指数标记时清标志位 8、9。
.equ NEWLIB_FILE_CLEAR_FLAG_13, 0xffffdfff  @ 调用 FILE 读回调后清标志位 13。

@ F23-Seg-10
.equ STRTOD_EXPONENT_MAX_MAGNITUDE, 0x98967f
.equ BINARY64_TWO_POW_32_HIGH_WORD, 0x41f00000
.equ BINARY64_ZERO_WORD, 0x0
.equ BINARY64_EXPONENT_MINUS_53_DELTA, 0xfcb00000
.equ BINARY64_HIGH_EXPONENT_MASK, 0x7ff00000
.equ STRTOD_SCALED_UPPER_EXPONENT_LIMIT, 0x7ca00000
.equ STRTOD_SCALED_MAX_FINITE_EXPONENT, 0x7c900000
.equ BINARY64_MAX_FINITE_HIGH_WORD, 0x7fefffff
.equ BINARY64_HIGH_FRACTION_MASK, 0xfffff
.equ BINARY64_EXPONENT_MINUS_ONE_DELTA, 0xfff00000
.equ BINARY64_TWO_HIGH_WORD, 0x40000000
.equ BINARY64_ONE_HIGH_WORD, 0x3ff00000
.equ BINARY64_NEG_ONE_HIGH_WORD, 0xbff00000
.equ BINARY64_HALF_HIGH_WORD, 0x3fe00000
.equ BINARY64_MAX_FINITE_EXPONENT, 0x7fe00000
.equ STRTOD_SCALED_MAX_FINITE_HIGH_WORD, 0x7c9fffff
.equ STRTOD_HALF_ULP_LOWER_BOUND_HIGH_WORD, 0x3fdfffff
.equ STRTOD_ROUNDING_BOUND_SHARED_LOW_WORD, 0x94a03595
.equ STRTOD_HALF_ULP_UPPER_BOUND_LOW_WORD, 0x35afe535
.equ STRTOD_QUARTER_ULP_LOWER_BOUND_HIGH_WORD, 0x3fcfffff
.equ BINARY64_MIN_NORMAL_EXPONENT, 0xfffffc02
.equ STRTOD_SUBNORMAL_SCALE_BIAS, 0x433
.equ NEWLIB_SIGNED_LONG_MAX, 0x7fffffff

@ F24-Seg-1
.equ NEWLIB_UNGETC_HEAP_TAIL_OFFSET, 0x3fd  @ 将内嵌的 3 B 推回数据放到 1024 B 分配区尾端。
.equ NEWLIB_FILE_UNASSIGNED_FD, 0xffff  @ 预留 FILE 条目时保存为半字的描述符 -1。
.equ NEWLIB_MALLOC_SMALL_BIN_SIZE_LIMIT, 0x1ff  @ 小型内存块 bin 的大小比较上限。
.equ NEWLIB_MALLOC_BIN_HIGH_BUCKET_LIMIT, 0x554  @ 大块大小右移 9 后选择最后一段大小相关 bin 公式的阈值。

@ F24-Seg-2
.equ NEWLIB_MALLOC_TRIM_ROUNDING_BIAS, 0xfef  @ 释放空闲顶块时加上 4096 减 17 的偏置，再按页计算。
.equ NEWLIB_MALLOC_GROW_ROUNDING_BIAS, 0x100f  @ 已建立的堆将 16 B 最小余块及 4095 B 向上对齐偏置加到请求。
.equ NEWLIB_MALLOC_PAGE_ALIGN_DOWN_MASK, 0xfffff000  @ 按 4 KiB 页对齐扩堆请求。
.equ NEWLIB_MALLOC_SMALL_REQUEST_FAST_PATH_LIMIT, 0x1f7  @ 已对齐请求进入连续两个小 bin 快速查找的比较上限。

@ F24-Seg-3
.equ NEWLIB_WORD_LOW_HALF_MASK, 0xffff  @ newlib 的低位零计数使用的低半字掩码。
.equ NEWLIB_WORD_HIGH_HALF_MASK, 0xffff0000  @ newlib 的高位零计数使用的高半字掩码。

@ F24-Seg-4
.equ NEWLIB_POW5_CACHE_SEED, 0x271  @ 按 5^4 起始建立 newlib 多精度 5 的幂缓存。
.equ BINARY64_EXPONENT_MINUS_52_DELTA, 0xfcc00000  @ binary64 相邻值间距计算中，从编码指数减去 52 阶。
.equ BINARY64_HIGH_MAGNITUDE_MASK, 0x7fffffff  @ 保留 binary64 高 word 的指数和小数位，清符号位。
.equ BINARY64_NORMAL_INTEGER_EXPONENT_DELTA, 0xfffffbcd  @ 常规 binary64 格式拆为整数乘以 2 的幂时的指数增量 -1075。
.equ BINARY64_SUBNORMAL_INTEGER_EXPONENT_BASE, 0xfffffbce  @ 非正规 binary64 格式拆为整数乘以 2 的幂时的指数基值 -1074。
.equ BINARY64_TEN_HIGH_WORD, 0x40240000  @ binary64 10.0 的高 word。

@ F24-Seg-5
.equ NEWLIB_FILE_CLEAR_OFFSET_VALID, 0xffffefff  @ 清除 FILE 标志 bit 12，使缓存文件位置失效。

@ F24-Seg-6
.equ SEMIHOST_EXIT_REASON_STEP_COMPLETE, 0x20022  @ abort 包装使用的 SYS_EXIT 原原因码，Arm 定义为 ADP_Stopped_StepComplete。
.equ BINARY64_EXPONENT_FIELD_MASK, 0x7ff  @ binary64 的十一位未移位编码指数字段。
.equ BINARY64_HIGH_QUIET_NAN_BIT, 0x80000  @ binary64 高 word 小数部分的 quiet NaN 位。
.equ BINARY64_EXPONENT_BIAS, 0x3ff  @ binary64 指数偏置 1023，也等于最大有限无偏指数。
.equ BINARY64_PACK_FRACTION_HIGH_LIMIT, 0x1fffffff  @ binary64 打包过程中，去除保护位前检查进位所用的内部高 word 上限。
.equ BINARY64_HIGH_SIGN_EXPONENT_MASK, 0xfff00000  @ binary64 高 word 合并小数位时保留符号和指数。
.equ BINARY64_HIGH_HALF_CLEAR_EXPONENT_MASK, 0xffff800f  @ 清 binary64 最高半字的指数字段，保留符号和小数余位。

@ F24-Seg-7
.equ BINARY64_INTERNAL_HIGH_UNNORMALIZED_LIMIT, 0xfffffff  @ binary64 内部有效数未达到归一化最高位时的高 word 上限。
.equ BINARY64_EXPONENT_UNBIAS_DELTA, 0xfffffc01  @ binary64 正常数的编码指数去偏置增量 -1023。
.equ BINARY64_INTERNAL_NORMAL_HIGH_BIT, 0x10000000  @ binary64 内部有效数高 word 的隐含最高位，包含八位保护位的移位布局。
.equ BINARY64_MUL_CROSS_CARRY_HIGH_WORD, 0x1  @ binary64 乘法的交叉乘积加法溢出时，64 位进位对的高 word。

@ F24-Seg-8
.equ BINARY64_INT32_MIN_HIGH_WORD, 0xc1e00000  @ 有符号 32 位最小值转换成 binary64 后的高 word，低 word 为零。

@ F24-Seg-9
.equ BINARY64_TO_BINARY32_DISCARDED_LOW_BITS_MASK, 0x3fffffff  @ binary64 收窄时，检测丢弃的低 30 位以合入 sticky 位。
.equ BINARY32_FRACTION_MASK, 0x7fffff  @ binary32 编码中的低 23 位小数字段。
.equ BINARY32_SIGN_EXPONENT_MASK, 0xff800000  @ 装入 binary32 小数前保留符号和指数字段。
.equ BINARY32_SIGN_FRACTION_MASK, 0x807fffff  @ 装入 binary32 指数前保留符号和小数字段。
.equ BINARY32_MAGNITUDE_MASK, 0x7fffffff  @ 装入 binary32 符号前保留指数和小数字段。
.equ BINARY32_INTERNAL_UNNORMALIZED_LIMIT, 0x3fffffff  @ binary32 内部有效数未达到隐含最高位 bit 30 时的最大值。
.equ BINARY32_INTERNAL_DIFFERENCE_MINUS_ONE_LIMIT, 0x3ffffffe  @ binary32 异号加减比较有效数差的幅值减一时的左规限值。

@ F24-Seg-10
.equ BINARY32_INT32_MIN_WORD, 0xcf000000  @ 有符号 32 位最小值 -2147483648 的完整 binary32 编码。
