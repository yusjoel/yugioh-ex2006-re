# Refine Proposal: F23-Seg-9  [0x0810f218..0x0810fff4)

模块 `asm/23_sound_cardlist_libc.s` L16414..18084。路线图 `doc/dev/refine/23_sound_cardlist_libc.md` §5。落地计划在 `output/ghidra-runs/F23-Seg-9/plan.json`。

## 段测绘

区间共 3,548 B。10 个 Ghidra 原生入口，297 个 `.word` 含 34 个独立池槽和 263 个跳表 word。35 个自动名中有 34 个池槽名，另一个属于 `0x0810f6a8` 的表项。

| 地址 | 现名 | 落地名 |
|---|---|---|
| `0x0810f218` | `__svfscanf` | 保留 |
| `0x0810f23a` | `default` | `resume_svfscanf_format_scan` |
| `0x0810fdd2` | `exit_svfscanf_on_zero_match` | `exit_svfscanf_on_input_failure` |
| `0x0810fdde` | `exit_svfscanf_with_count` | 保留 |
| `0x0810fde0` | `restore_svfscanf_frame` | 保留 |
| `0x0810fdf0` | `__sccl` | 保留 |
| `0x0810fe6c` | `invoke_strtod_no_endptr` | 保留 |
| `0x0810fe78` | `fread` | 保留 |
| `0x0810fef8` | `flush_stream_callback` | 保留 |
| `0x0810ff00` | `__srefill` | 保留 |

## 数据块分类 (Rule 2/3)

`python tools/asm-regen/ref_scan.py scan --module asm/23_sound_cardlist_libc.s --range 0x0810f218 0x0810fff4` 得 `blocks=0 REFERENCED=0 NEEDS_REVIEW=0 ZERO=0`。段内没有 `ROM_INCBIN` 或 `.byte` 原始块。四个表由现有 `.word` 构成，保留当前区间和条目数，按真实消费者接通。

## 符号化计划 (R1/R2/R3)

35 个槽中 11 EQ、15 REF、9 KEEP。15 REF 给出 USER 目标及 DATA 引用。9 KEEP 含 8 个真实奇数 Thumb 入口和 1 个偶数 switch 表项。286 个独立地址的 GAS 表达式中包含 263 个表项和 23 个非表项槽。`0x0810f6a8` 同时有槽标签及其唯一表项 pin。

| 地址及行号 | 现槽名 | ROM 值 | 类别 | 新槽名 | GAS 表达式 |
|---|---|---|---|---|---|
| `0x0810f260` L16453 | `DAT_0810f260` | `0xfffffd90` | EQ | `lit_svfscanf_frame_alloc_f260` | `SVFSCANF_FRAME_ALLOC_NEG_0X270` |
| `0x0810f264` L16455 | `DAT_0810f264` | `0x09e58579` | REF | `lit_ctype_format_whitespace_f264` | `newlib_ctype_byte_flags` |
| `0x0810f2a0` L16486 | `DAT_0810f2a0` | `0x09e58579` | REF | `lit_ctype_input_whitespace_f2a0` | `newlib_ctype_byte_flags` |
| `0x0810f2c8` L16511 | `DAT_0810f2c8` | `0x0810f2cc` | REF | `lit_svfscanf_format_jump_table_f2c8` | `svfscanf_format_jump_table` |
| `0x0810f528` L16703 | `DAT_0810f528` | `0x08110c79` | KEEP | `lit_svfscanf_decimal_strtol_f528` | `strtol + 1` |
| `0x0810f538` L16712 | `DAT_0810f538` | `0x08110c79` | KEEP | `lit_svfscanf_autobase_strtol_f538` | `strtol + 1` |
| `0x0810f54c` L16724 | `DAT_0810f54c` | `0x08110dad` | KEEP | `lit_svfscanf_octal_strtoul_f54c` | `strtoul + 1` |
| `0x0810f55c` L16734 | `DAT_0810f55c` | `0x08110dad` | KEEP | `lit_svfscanf_decimal_strtoul_f55c` | `strtoul + 1` |
| `0x0810f574` L16747 | `DAT_0810f574` | `0x08110dad` | KEEP | `lit_svfscanf_hex_strtoul_f574` | `strtoul + 1` |
| `0x0810f5b0` L16781 | `DAT_0810f5b0` | `0x08110dad` | KEEP | `lit_svfscanf_pointer_strtoul_f5b0` | `strtoul + 1` |
| `0x0810f644` L16863 | `DAT_0810f644` | `0x09e58579` | REF | `lit_ctype_default_case_f644` | `newlib_ctype_byte_flags` |
| `0x0810f648` L16865 | `DAT_0810f648` | `0x08110c79` | KEEP | `lit_svfscanf_default_strtol_f648` | `strtol + 1` |
| `0x0810f694` L16908 | `DAT_0810f694` | `0x09e58579` | REF | `lit_ctype_conversion_whitespace_f694` | `newlib_ctype_byte_flags` |
| `0x0810f698` L16910 | `DAT_0810f698` | `0x0810f69c` | REF | `lit_svfscanf_conversion_jump_table_f698` | `svfscanf_conversion_jump_table` |
| `0x0810f6a8` L16916 | `PTR_caseD_3_0810f6a8` | `0x0810f8c0` | KEEP | `lit_svfscanf_integer_conversion_target_f6a8` | `switchD_0810f690__caseD_3` |
| `0x0810f808` L17111 | `DAT_0810f808` | `0x09e58579` | REF | `lit_ctype_suppressed_string_first_f808` | `newlib_ctype_byte_flags` |
| `0x0810f848` L17146 | `DAT_0810f848` | `0x09e58579` | REF | `lit_ctype_suppressed_string_next_f848` | `newlib_ctype_byte_flags` |
| `0x0810f870` L17167 | `DAT_0810f870` | `0x09e58579` | REF | `lit_ctype_string_first_f870` | `newlib_ctype_byte_flags` |
| `0x0810f8bc` L17208 | `DAT_0810f8bc` | `0x09e58579` | REF | `lit_ctype_string_next_f8bc` | `newlib_ctype_byte_flags` |
| `0x0810f8f4` L17241 | `DAT_0810f8f4` | `0x0810f8f8` | REF | `lit_svfscanf_integer_char_jump_table_f8f4` | `svfscanf_integer_char_jump_table` |
| `0x0810fa50` L17340 | `DAT_0810fa50` | `0xfffffd3f` | EQ | `lit_svfscanf_int_zero_clear_flags_fa50` | `SVFSCANF_INT_CLEAR_FLAGS_7_6_9` |
| `0x0810fa58` L17345 | `DAT_0810fa58` | `0xfffffe3f` | EQ | `lit_svfscanf_int_digit_clear_flags_fa58` | `SVFSCANF_INT_CLEAR_FLAGS_8_6` |
| `0x0810fa70` L17358 | `DAT_0810fa70` | `0x09e58554` | REF | `lit_svfscanf_radix_first_digit_fa70` | `newlib_scanf_integer_radix` |
| `0x0810fa74` L17360 | `DAT_0810fa74` | `0xfffffe3f` | EQ | `lit_svfscanf_int_digit_clear_flags_fa74` | `SVFSCANF_INT_CLEAR_FLAGS_8_6` |
| `0x0810fa90` L17375 | `DAT_0810fa90` | `0x09e58554` | REF | `lit_svfscanf_radix_high_digit_fa90` | `newlib_scanf_integer_radix` |
| `0x0810fa94` L17377 | `DAT_0810fa94` | `0xfffffe3f` | EQ | `lit_svfscanf_int_digit_clear_flags_fa94` | `SVFSCANF_INT_CLEAR_FLAGS_8_6` |
| `0x0810faa4` L17386 | `DAT_0810faa4` | `0xfffffe3f` | EQ | `lit_svfscanf_int_digit_clear_flags_faa4` | `SVFSCANF_INT_CLEAR_FLAGS_8_6` |
| `0x0810fae8` L17423 | `DAT_0810fae8` | `0x00000101` | EQ | `lit_svfscanf_int_prefix_cursor_fae8` | `SVFSCANF_INTEGER_PREFIX_CURSOR_SP_OFFSET` |
| `0x0810faec` L17425 | `DAT_0810faec` | `0xfffffeff` | EQ | `lit_svfscanf_int_prefix_clear_flag_faec` | `SVFSCANF_INT_CLEAR_FLAG_8` |
| `0x0810fbc8` L17548 | `DAT_0810fbc8` | `0x0810fbcc` | REF | `lit_svfscanf_float_char_jump_table_fbc8` | `svfscanf_float_char_jump_table` |
| `0x0810fce0` L17633 | `DAT_0810fce0` | `0xfffffebf` | EQ | `lit_svfscanf_float_point_clear_flags_fce0` | `SVFSCANF_FLOAT_CLEAR_FLAGS_8_6` |
| `0x0810fd10` L17659 | `DAT_0810fd10` | `0xfffffcff` | EQ | `lit_svfscanf_float_exponent_clear_flags_fd10` | `SVFSCANF_FLOAT_CLEAR_FLAGS_9_8` |
| `0x0810ff6c` L18012 | `DAT_0810ff6c` | `0x09ed4d94` | REF | `lit_newlib_impure_ptr_ff6c` | `newlib_impure_ptr` |
| `0x0810ffd8` L18067 | `DAT_0810ffd8` | `0x0810fef9` | KEEP | `lit_srefill_flush_callback_ffd8` | `flush_stream_callback + 1` |
| `0x0810ffdc` L18069 | `DAT_0810ffdc` | `0xffffdfff` | EQ | `lit_newlib_file_clear_flag_13_ffdc` | `NEWLIB_FILE_CLEAR_FLAG_13` |

### 新增 equate 与标签

| `constants/bitops.inc` 新常量 | 值 | 消费用途 |
|---|---|---|
| `SVFSCANF_FRAME_ALLOC_NEG_0X270` | `0xfffffd90` | 格式化输入例程的 0x270 B 栈帧分配增量。 |
| `SVFSCANF_INT_CLEAR_FLAGS_7_6_9` | `0xfffffd3f` | 整数扫描接收前导零时清标志位 6、7、9。 |
| `SVFSCANF_INT_CLEAR_FLAGS_8_6` | `0xfffffe3f` | 整数扫描接收数位后清标志位 6 到 8。 |
| `SVFSCANF_INTEGER_PREFIX_CURSOR_SP_OFFSET` | `0x00000101` | 整数缓冲区起始后 1 B 的栈偏移，用于 x 或 X 前缀。 |
| `SVFSCANF_INT_CLEAR_FLAG_8` | `0xfffffeff` | 整数扫描接收 x 或 X 后清位 8。 |
| `SVFSCANF_FLOAT_CLEAR_FLAGS_8_6` | `0xfffffebf` | 浮点扫描接收小数点时清标志位 6、8。 |
| `SVFSCANF_FLOAT_CLEAR_FLAGS_9_8` | `0xfffffcff` | 浮点扫描接收指数标记时清标志位 8、9。 |
| `NEWLIB_FILE_CLEAR_FLAG_13` | `0xffffdfff` | 调用 FILE 读回调后清标志位 13。 |

在 `constants/` 按原值和含义查重。`0xfffffe3f` 同值用于装备状态及菜单位字段。`0x101` 同值用于 G2D/OAM 结构。`0xffffdfff` 的旧名用于精灵属性。各调用域独立，新增常量以 libc 消费者命名。另复用 Seg-8 在 `asm/rom.s` 定义的 `newlib_impure_ptr`，值为 `0x09ed4d94`。

| USER 地址 | 新标签 |
|---|---|
| `0x0810f2cc` | `svfscanf_format_jump_table` |
| `0x0810f69c` | `svfscanf_conversion_jump_table` |
| `0x0810f8f8` | `svfscanf_integer_char_jump_table` |
| `0x0810fbcc` | `svfscanf_float_char_jump_table` |
| `0x09e58554` | `newlib_scanf_integer_radix` |
| `0x09e58579` | `newlib_ctype_byte_flags` |

### 四张原位 Thumb 内部跳表

| 表名 | 跳转指令 | ROM 范围 | 项数 | 索引来源 |
|---|---|---|---|---|
| `svfscanf_format_jump_table` | `0x0810f2c4` | `0x0810f2cc..0x0810f4b0` | 121 | `[0,0x78]`，`%` 之后的指令字节。 |
| `svfscanf_conversion_jump_table` | `0x0810f690` | `0x0810f69c..0x0810f6b0` | 5 | `[0,4]`，字符、扫描集、字符串、整数、浮点五类。 |
| `svfscanf_integer_char_jump_table` | `0x0810f8f2` | `0x0810f8f8..0x0810fa30` | 78 | `[0x2b,0x78]`，输入字节减 `0x2b` 后索引。 |
| `svfscanf_float_char_jump_table` | `0x0810fbc4` | `0x0810fbcc..0x0810fcb8` | 59 | `[0x2b,0x65]`，输入字节减 `0x2b` 后索引。 |

四个消费者都读取 32 位目标后执行 Thumb `mov pc,r0` (`0x4687`)。所有 263 个原 word 均为偶数内部指令地址。源表达式复用已有 `switchD_*__caseD_*` 标签本身。以下按目标分组列出所有槽索引，第三、四表以未减偏移的原输入字节表示。

| 表头 | 目标地址 | 现标签 | 原索引/字节 |
|---|---|---|---|
| `0x0810f2cc` | `0x0810f4b0` | `switchD_0810f2c4__caseD_25` | `0x25` |
| `0x0810f2cc` | `0x0810f4f8` | `switchD_0810f2c4__caseD_2a` | `0x2a` |
| `0x0810f2cc` | `0x0810f4fe` | `switchD_0810f2c4__caseD_6c` | `0x6c` |
| `0x0810f2cc` | `0x0810f504` | `switchD_0810f2c4__caseD_4c` | `0x4c` |
| `0x0810f2cc` | `0x0810f50a` | `switchD_0810f2c4__caseD_68` | `0x68` |
| `0x0810f2cc` | `0x0810f510` | `switchD_0810f2c4__caseD_30` | `0x30..0x39` |
| `0x0810f2cc` | `0x0810f51e` | `switchD_0810f2c4__caseD_44` | `0x44` |
| `0x0810f2cc` | `0x0810f522` | `switchD_0810f2c4__caseD_64` | `0x64` |
| `0x0810f2cc` | `0x0810f52c` | `switchD_0810f2c4__caseD_69` | `0x69` |
| `0x0810f2cc` | `0x0810f53c` | `switchD_0810f2c4__caseD_4f` | `0x4f` |
| `0x0810f2cc` | `0x0810f540` | `switchD_0810f2c4__caseD_6f` | `0x6f` |
| `0x0810f2cc` | `0x0810f550` | `switchD_0810f2c4__caseD_75` | `0x75` |
| `0x0810f2cc` | `0x0810f560` | `switchD_0810f2c4__caseD_58` | `0x58, 0x78` |
| `0x0810f2cc` | `0x0810f578` | `switchD_0810f2c4__caseD_45` | `0x45, 0x47, 0x65..0x67` |
| `0x0810f2cc` | `0x0810f57c` | `switchD_0810f2c4__caseD_73` | `0x73` |
| `0x0810f2cc` | `0x0810f580` | `switchD_0810f2c4__caseD_5b` | `0x5b` |
| `0x0810f2cc` | `0x0810f596` | `switchD_0810f2c4__caseD_63` | `0x63` |
| `0x0810f2cc` | `0x0810f59e` | `switchD_0810f2c4__caseD_70` | `0x70` |
| `0x0810f2cc` | `0x0810f5b4` | `switchD_0810f2c4__caseD_6e` | `0x6e` |
| `0x0810f2cc` | `0x0810f5fe` | `switchD_0810f2c4__caseD_0` | `0x00` |
| `0x0810f2cc` | `0x0810f606` | `switchD_0810f2c4__caseD_1` | `0x01..0x24, 0x26..0x29, 0x2b..0x2f, 0x3a..0x43, 0x46, 0x48..0x4b, 0x4d..0x4e, 0x50..0x57, 0x59..0x5a, 0x5c..0x62, 0x6a..0x6b, 0x6d, 0x71..0x72, 0x74, 0x76..0x77` |
| `0x0810f69c` | `0x0810f6b0` | `switchD_0810f690__caseD_0` | `0x00` |
| `0x0810f69c` | `0x0810f71a` | `switchD_0810f690__caseD_1` | `0x01` |
| `0x0810f69c` | `0x0810f7de` | `switchD_0810f690__caseD_2` | `0x02` |
| `0x0810f69c` | `0x0810f8c0` | `switchD_0810f690__caseD_3` | `0x03` |
| `0x0810f69c` | `0x0810fb92` | `switchD_0810f690__caseD_4` | `0x04` |
| `0x0810f8f8` | `0x0810fa30` | `switchD_0810f8f2__caseD_30` | `0x30` |
| `0x0810f8f8` | `0x0810fa5c` | `switchD_0810f8f2__caseD_31` | `0x31..0x37` |
| `0x0810f8f8` | `0x0810fa78` | `switchD_0810f8f2__caseD_38` | `0x38..0x39` |
| `0x0810f8f8` | `0x0810fa98` | `switchD_0810f8f2__caseD_41` | `0x41..0x46, 0x61..0x66` |
| `0x0810f8f8` | `0x0810faa8` | `switchD_0810f8f2__caseD_2b` | `0x2b, 0x2d` |
| `0x0810f8f8` | `0x0810fab6` | `switchD_0810f8f2__caseD_58` | `0x58, 0x78` |
| `0x0810f8f8` | `0x0810fb06` | `switchD_0810f8f2__caseD_2c` | `0x2c, 0x2e..0x2f, 0x3a..0x40, 0x47..0x57, 0x59..0x60, 0x67..0x77` |
| `0x0810fbcc` | `0x0810fcb8` | `switchD_0810fbc4__caseD_30` | `0x30..0x39` |
| `0x0810fbcc` | `0x0810fcc0` | `switchD_0810fbc4__caseD_2b` | `0x2b, 0x2d` |
| `0x0810fbcc` | `0x0810fcd0` | `switchD_0810fbc4__caseD_2e` | `0x2e` |
| `0x0810fbcc` | `0x0810fce4` | `switchD_0810fbc4__caseD_45` | `0x45, 0x65` |
| `0x0810fbcc` | `0x0810fd2a` | `switchD_0810fbc4__caseD_2c` | `0x2c, 0x2f, 0x3a..0x44, 0x46..0x64` |

### FUNC_RENAME

- `0x0810f23a` 的 `switchD_0810f690::default` 改为 `resume_svfscanf_format_scan`。Ghidra 核对确认是原生函数，当前位于 switch 命名空间，命名 CSV 记为 `default`。采用已核对命名空间的迁移，使产出的 GAS 使用全局语义名。同一 `__svfscanf` 栈帧从 `0x0810f238` 顺序进入此处，段内另有 12 B、1 BL 返回循环，`0x0810fdce` 的 BL 沿共享结束路径离开。保留 `__svfscanf` 公共符号及所有库 ABI 名。
- `0x0810fdd2` 的 `exit_svfscanf_on_zero_match` 改为 `exit_svfscanf_on_input_failure`。入边来自 `0x0810f4ce`、`f636`、`f66e`、`f6e2`、`f70e`、`f754`、`f7a4`，为 `__srefill` 返回失败或 `fread` 返回零。若已有赋值，直接返回保存的计数，否则返回 -1。格式匹配失败可走 `exit_svfscanf_with_count`。
- 同步上述两处 CSV 和现有指令引用。仅使用完整旧 switch 导出标签或原结束函数的完整名称替换注释，避免对 `default` 全局替换。同步后续 `strtol`、`strtoul` plate 中的本段旧池名引用。

### PLATE (R5)

| 地址 | ASCII 文本 |
|---|---|
| `0x0810f218` | Scan a FILE input stream using the format and variadic argument list in r1 and r2. Track bytes consumed and assignments made. Dispatch format bytes and conversion classes, and use the integer and floating-point byte tables for numeric tokens. Return the assignment count or EOF on an input failure before any assignment. |
| `0x0810f23a` | Resume the format loop in the established __svfscanf frame. Fetch the next format byte via sp + 0x260, dispatch whitespace, literal matching or percent conversion, and exit with the assignment count at the format terminator. |
| `0x0810fdd2` | Handle an input failure in the active __svfscanf frame. Return its assignment count from sp + 0x264 if nonzero, or EOF (-1) if no assignment has been made. |
| `0x0810fdde` | Load the assignment count from sp + 0x264 and pass it to the shared __svfscanf frame cleanup. |
| `0x0810fde0` | Release the 0x270-byte __svfscanf frame and restore r8, r9 and r10 from r3, r4 and r5 respectively. Restore the other saved registers and return the value already in r0. |
| `0x0810fdf0` | Build a 256-byte membership table for the scanf scanset. Recognize a leading caret for inversion, ascending hyphen ranges and the closing bracket. Return the next format address, or the address of the NUL terminator on an incomplete scanset. |
| `0x0810fe6c` | Call strtod with the input string and a null end-pointer argument. Return both words of the double result to the scanner. |
| `0x0810fe78` | Copy up to size times count bytes from the FILE buffer, refilling it as needed. Return count on a full read or the number of complete elements copied if refill fails. |
| `0x0810fef8` | Accept a FILE pointer in r0, call fflush and return its result. Used as a Thumb callback by _fwalk during input refill. |
| `0x0810ff00` | Refill a FILE input stream. Supply a reentrancy record and initialize stdio as needed. Restore pending pushback bytes when available. Otherwise prepare the buffer, flush relevant streams via _fwalk, and call the FILE read callback. Return zero when bytes are available or -1 on EOF or error. |
| `0x08110c78` | Call _strtol_r with the default reentrancy record and the public strtol arguments in r0 through r2. The format scanner uses this Thumb entry for signed decimal and radix-detecting integer conversion. |
| `0x08110dac` | Call _strtoul_r with the default reentrancy record and the public strtoul arguments in r0 through r2. The format scanner uses this Thumb entry for unsigned integer and hexadecimal pointer conversion. |

## carve 计划 (R7)

从 `asm/rom.s:2866` 的 `0x1e56d0e + 0x1ac6` 连续原段中，按地址序拆两张由现有指针直接引用的表。

- `[0x09e58554,0x09e58576)` 命名 `newlib_scanf_integer_radix`。17 个 s16 值 `{10,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}` 用 `.hword` 保存。`0x0810fa70`、`0x0810fa90` 两个原始字面量均直接命中表首。`0x0810fa60..fa68` 与 `0x0810fa7c..fa86` 用 radix 选择值乘二进行有符号半字读取。输入选择值 0 默认对应十进制路径。
- `[0x09e58579,0x09e58679)` 命名 `newlib_ctype_byte_flags`，原样写 256 个 `.byte`。首项为字节值 0 的分类，原位保留 `0x09e58578` 的前置零字节和 `0x09e58576..0x09e58578` 两字节间隔。ASCII 控制类、数字、大小写与空白的位图互相验证，例如 `' '` 为 0x88、`'0'` 为 0x04、`'A'` 为 0x41、`'a'` 为 0x42。全 ROM 每 2 B 对齐 raw word 复扫得到 10 个表首入边，本段有 8 个 (`f264/f2a0/f644/f694/f808/f848/f870/f8bc`)，后续 `08110b88/08110cd0` 也按原角色消费。
- `ref_scan.py scan --block` 对两处段外数据因超过导出范围返回技术性 ZERO。全 ROM 原值复扫及反汇编直接读取提供正引用证据。切分后的前缀为 `0x1e56d0e + 0x1846`，两表之间保留 `0x1e58576 + 3`，尾段 `0x1e58679 + 0x15b` 接续到 `0x1e587d4`。

## disasm 计划 (R4)

无新代码区间。四张 switch 表保留其原有 `.word` 类型和内部指令目标。

## §5.1 登记 (Rule 3)

无新增项。

## 消费者证据 (R6)

- `asm/23_sound_cardlist_libc.s:16420` 的负常量给 SP 减 0x270，L17782..17789 恢复同量栈和保存寄存器。L16424、16429、16433..16439 分别建立格式游标与计数，进入循环后按格式终止符返回 (high)。
- `asm/23_sound_cardlist_libc.s:16503..16508`、L16900..16905、L17234..17239、L17540..17545 依次展示四个 word 表的取址与 `mov pc,r0`。`0x0810f6a8` 的 word `0x0810f8c0` 是转换类 3 的整数分支 (high)。
- `asm/23_sound_cardlist_libc.s:16700` 起区别 `strtol` 和 `strtoul`，L17473..17477 向 r0/r1/r2 放入缓冲区、空 endptr 和 base，再经 r3 调用。`0x08110c78`、`0x08110dac` 是三参数公开接口，源码在 L19720、19898 (high)。
- `asm/23_sound_cardlist_libc.s:17328..17410` 与 L17624..17646 给出整数、浮点扫描的 AND/OR 和接受字符分支。`sp + 0x101` 比较时数字缓冲起始为 `sp + 0x100`。区分两种扫描器各自的标志布局 (high)。
- `asm/23_sound_cardlist_libc.s:17958..17963` 为默认重入记录赋值。L18044..18046 把 Thumb 回调交给 `_fwalk`，其 `asm/24_libc_runtime.s:823..825` 只传一个 FILE 指针到 r0。L18052..18059 则在调用 FILE 自身的读取回调后清其标志位 13 (high)。

## 求助

无。
