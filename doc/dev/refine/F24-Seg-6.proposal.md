# Refine Proposal: F24-Seg-6  [0x081128a8..0x08112db0)

模块 `asm/24_libc_runtime.s` L3781..4457。路线图 `doc/dev/refine/24_libc_runtime.md` §5。落地计划在 `output/ghidra-runs/F24-Seg-6/plan.json`。

## 段测绘

区间共 1,288 B。19 个原生入口、25 个 `DAT_` 池槽、16 种原值。4 个原始块共 108 B。

| 入口 | 现名 | 落地名 |
|---|---|---|
| `0x081128a8` | `_swiwrite` | 保留 |
| `0x081128cc` | `_write` | 保留 |
| `0x08112918` | `_swiopen` | 保留 |
| `0x081129cc` | `_swiclose` | 保留 |
| `0x08112a00` | `wrap_close_r` | `close_with_semihost_errno` |
| `0x08112a50` | `_sbrk` | 保留 |
| `0x08112a8c` | `stub_semihost_close` | `stub_fstat_character_device` |
| `0x08112aa4` | `_gettimeofday` | 保留 |
| `0x08112ad0` | `_times` | 保留 |
| `0x08112af4` | `wrap_write_r` | 保留 |
| `0x08112b24` | `_calloc_r` | 保留 |
| `0x08112b7c` | `close_fd_reentrant` | 保留 |
| `0x08112ba8` | `get_global_reent` | 保留 |
| `0x08112bb4` | `wrap_sclose_r` | `fstat_fd_reentrant` |
| `0x08112be0` | `abort` | 保留 |
| `0x08112c00` | `stub_isatty_true` | 保留 |
| `0x08112c08` | `lseek_fd_reentrant` | 保留 |
| `0x08112c38` | `wrap_read_r` | 保留 |
| `0x08112c68` | `__pack_d` | 保留 |

## 数据块分类 (Rule 2/3)

| 原始范围 | 来源 | 4 类引用结论及机器码证据 | 归宿 |
|---|---|---|---|
| `[0x081129b6,0x081129cc)` 22 B | `ROM_INCBIN` L3922 | ZERO。`081129b4` 已 `pop {...,pc}`，`081129b6` 为零对齐。`081129b8` 起是一个完整 open 包装，调用 `_swiopen` (`081129be → 08112918`) 及 `handle_semihost_io_result` (`081129c2 → 08112794`)，在 `081129ca` 以 `bx r3` 返回。 | §5.1 |
| `[0x08112a0c,0x08112a50)` 68 B | `ROM_INCBIN` L3956 | ZERO。前置 `08112a0a` 已 `pop {pc}`。两份 Thumb 桩分别从 `08112a0c`、`08112a2c` 进入，执行 `SYS_EXIT` 0x18，读取各自块内 `08112a28`、`08112a48` 的 `0x20026`。末尾 `08112a4c` 为返回 1 的叶子。 | §5.1 |
| `[0x08112a96,0x08112aa4)` 14 B | `.byte` L4001 | ZERO。`08112a94` 已 `bx lr`。块首零对齐，`08112a98` 是返回 -1 的叶子，`08112aa0` 为 `bx lr` 空桩，两桩后均有零对齐。 | §5.1 |
| `[0x08112c04,0x08112c08)` 4 B | `.byte` L4219 | ZERO。`08112c02` 已 `bx lr`。块含第二个单独 `bx lr` 与一半字零对齐。 | §5.1 |

`--module --range` 扫两个 `ROM_INCBIN`，四块另用各自 `--block` 和 `--expect-zero` 复核，退出 0。实际 B/BL、按名、raw 对齐 word 和 Thumb 位 word 均零，每 2 B 对齐独立扫描也无命中。补充逐字节扫描仅有源 `0x08a1c39d` 的位形等于 `0x08112a0c`。其原始上下文为 `data/card-image-tiles.s:1108` 的 `tb1102.bin` 6bpp 卡图块内偏移 0x6dd，始址 `0x08a1bcc0`，4800 B 文件与原 ROM 已核对。不对齐的位形不构成对齐池槽或指针项。

## 符号化计划 (R1/R2/R3)

13 EQ、12 REF。12 个 REF 接现有或新增 USER DATA 目标，并给源表达式同值 pin。

| 地址及基线行 | 原自动名 | 原 ROM 值 | 类别 | 新槽名 | 源表达式 |
|---|---|---|---|---|---|
| `0x08112914` L3837 | `DAT_08112914` | `0x03005788` | REF | `lit_semihost_handle_slots_2914` | `gSemihostHandleSlots` |
| `0x081129a4` L3913 | `DAT_081129a4` | `0x03005788` | REF | `lit_semihost_handle_slots_29a4` | `gSemihostHandleSlots` |
| `0x081129fc` L3948 | `DAT_081129fc` | `0x03005788` | REF | `lit_semihost_handle_slots_29fc` | `gSemihostHandleSlots` |
| `0x08112a80` L3983 | `DAT_08112a80` | `0x03005778` | REF | `lit_newlib_heap_break_2a80` | `gNewlibHeapBreak` |
| `0x08112a84` L3985 | `DAT_08112a84` | `0x03005f78` | REF | `lit_newlib_heap_start_2a84` | `gNewlibHeapStart` |
| `0x08112a88` L3987 | `DAT_08112a88` | `0x09e587b0` | REF | `lit_newlib_sbrk_collision_message_2a88` | `newlib_sbrk_collision_message` |
| `0x08112b20` L4078 | `DAT_08112b20` | `0x02029ea8` | REF | `lit_newlib_syscall_errno_2b20` | `gNewlibSyscallErrno` |
| `0x08112ba4` L4155 | `DAT_08112ba4` | `0x02029ea8` | REF | `lit_newlib_syscall_errno_2ba4` | `gNewlibSyscallErrno` |
| `0x08112bb0` L4164 | `DAT_08112bb0` | `0x09ed4d94` | REF | `lit_newlib_impure_ptr_2bb0` | `newlib_impure_ptr` |
| `0x08112bdc` L4194 | `DAT_08112bdc` | `0x02029ea8` | REF | `lit_newlib_syscall_errno_2bdc` | `gNewlibSyscallErrno` |
| `0x08112bfc` L4211 | `DAT_08112bfc` | `0x00020022` | EQ | `lit_semihost_exit_reason_step_complete_2bfc` | `SEMIHOST_EXIT_REASON_STEP_COMPLETE` |
| `0x08112c34` L4246 | `DAT_08112c34` | `0x02029ea8` | REF | `lit_newlib_syscall_errno_2c34` | `gNewlibSyscallErrno` |
| `0x08112c64` L4278 | `DAT_08112c64` | `0x02029ea8` | REF | `lit_newlib_syscall_errno_2c64` | `gNewlibSyscallErrno` |
| `0x08112c94` L4304 | `DAT_08112c94` | `0x000007ff` | EQ | `lit_binary64_exponent_field_mask_2c94` | `BINARY64_EXPONENT_FIELD_MASK` |
| `0x08112c98` L4306 | `DAT_08112c98` | `0x00000000` | EQ | `lit_binary64_zero_word_2c98` | `BINARY64_ZERO_WORD` |
| `0x08112c9c` L4308 | `DAT_08112c9c` | `0x00080000` | EQ | `lit_binary64_high_quiet_nan_bit_2c9c` | `BINARY64_HIGH_QUIET_NAN_BIT` |
| `0x08112cdc` L4344 | `DAT_08112cdc` | `0xfffffc02` | EQ | `lit_binary64_min_normal_exponent_2cdc` | `BINARY64_MIN_NORMAL_EXPONENT` |
| `0x08112cfc` L4362 | `DAT_08112cfc` | `0x000003ff` | EQ | `lit_binary64_exponent_bias_2cfc` | `BINARY64_EXPONENT_BIAS` |
| `0x08112d00` L4364 | `DAT_08112d00` | `0x000007ff` | EQ | `lit_binary64_exponent_field_mask_2d00` | `BINARY64_EXPONENT_FIELD_MASK` |
| `0x08112d2c` L4387 | `DAT_08112d2c` | `0x000003ff` | EQ | `lit_binary64_exponent_bias_2d2c` | `BINARY64_EXPONENT_BIAS` |
| `0x08112d9c` L4449 | `DAT_08112d9c` | `0x1fffffff` | EQ | `lit_binary64_pack_fraction_high_limit_2d9c` | `BINARY64_PACK_FRACTION_HIGH_LIMIT` |
| `0x08112da0` L4451 | `DAT_08112da0` | `0x000fffff` | EQ | `lit_binary64_high_fraction_mask_2da0` | `BINARY64_HIGH_FRACTION_MASK` |
| `0x08112da4` L4453 | `DAT_08112da4` | `0xfff00000` | EQ | `lit_binary64_high_sign_exponent_mask_2da4` | `BINARY64_HIGH_SIGN_EXPONENT_MASK` |
| `0x08112da8` L4455 | `DAT_08112da8` | `0x000007ff` | EQ | `lit_binary64_exponent_field_mask_2da8` | `BINARY64_EXPONENT_FIELD_MASK` |
| `0x08112dac` L4457 | `DAT_08112dac` | `0xffff800f` | EQ | `lit_binary64_high_half_clear_exponent_mask_2dac` | `BINARY64_HIGH_HALF_CLEAR_EXPONENT_MASK` |

### 新常量与目标标签

| 文件 | 符号 | 原值 | 消费用途 |
|---|---|---|---|
| `constants/bitops.inc` | `SEMIHOST_EXIT_REASON_STEP_COMPLETE` | `0x00020022` | abort 包装使用的 SYS_EXIT 原原因码，Arm 定义为 ADP_Stopped_StepComplete。 |
| `constants/iwram.inc` | `gNewlibHeapBreak` | `0x03005778` | _sbrk 管理的 IWRAM 当前 break 字槽。 |
| `constants/iwram.inc` | `gNewlibHeapStart` | `0x03005f78` | 当前 break 为零时写入的 IWRAM 初始 break 地址。 |
| `constants/bitops.inc` | `BINARY64_EXPONENT_FIELD_MASK` | `0x000007ff` | binary64 的十一位未移位编码指数字段。 |
| `constants/bitops.inc` | `BINARY64_HIGH_QUIET_NAN_BIT` | `0x00080000` | binary64 高 word 小数部分的 quiet NaN 位。 |
| `constants/bitops.inc` | `BINARY64_EXPONENT_BIAS` | `0x000003ff` | binary64 指数偏置 1023，也等于最大有限无偏指数。 |
| `constants/bitops.inc` | `BINARY64_PACK_FRACTION_HIGH_LIMIT` | `0x1fffffff` | binary64 打包过程中，去除保护位前检查进位所用的内部高 word 上限。 |
| `constants/bitops.inc` | `BINARY64_HIGH_SIGN_EXPONENT_MASK` | `0xfff00000` | binary64 高 word 合并小数位时保留符号和指数。 |
| `constants/bitops.inc` | `BINARY64_HIGH_HALF_CLEAR_EXPONENT_MASK` | `0xffff800f` | 清 binary64 最高半字的指数字段，保留符号和小数余位。 |

继续复用 F24-Seg-5 的 `gSemihostHandleSlots`、`gNewlibSyscallErrno` 和 F23-Seg-8 的 `newlib_impure_ptr`。复用 F23-Seg-10 binary64 的 `BINARY64_ZERO_WORD`、`BINARY64_MIN_NORMAL_EXPONENT` 与 `BINARY64_HIGH_FRACTION_MASK`。`0xfff00000` 在这里保留符号和指数字段，既有同值 `BINARY64_EXPONENT_MINUS_ONE_DELTA` 用于算术指数调整。`0x7ff`、`0x3ff` 的旧同值符号属于声频或图形字段。两项 IWRAM 地址和字符串首址按计划分别注册 USER 标签。

### FUNC_RENAME

| 地址 | 旧名 | 新名 | 入边及实证 |
|---|---|---|---|
| `0x08112a00` | `wrap_close_r` | `close_with_semihost_errno` | 1 BL `08112b88`。只有 fd 输入，调用 `_swiclose` 和 `handle_semihost_io_result`。调用者 `close_fd_reentrant` 才负责保存传入的 reent、清暂存槽及失败时回写。 |
| `0x08112a8c` | `stub_semihost_close` | `stub_fstat_character_device` | 1 BL `08112bc2`。写 `stat+4` 的 mode word 为 `0x2000` 并返回 0。 |
| `0x08112bb4` | `wrap_sclose_r` | `fstat_fd_reentrant` | 1 BL `081113f8`。传入 `(reent, fd, stat*)`。以 `(fd, stat*)` 调用模式桩并保留重入错误路径。 |

三处均无已识别 ROM 数据指针。同步三条 CSV、BL 和旧 plate。`__sclose` 保留 ABI 和真正的关闭链入口。段外 `0x081113d8` 以现有 `__smakebuf` 名称更新 plate，闭合 F24-Seg-2 的 fstat 跟进。

### PLATE (R5)

| 地址 | ASCII 文本 |
|---|---|
| `0x081128a8` | Map the target file descriptor to a host handle and pass it with the buffer and byte count in a SYS_WRITE argument block. Return the raw semihost result. |
| `0x081128cc` | Write through _swiwrite and subtract the host unwritten count from the request. Advance the position for a tracked host handle. If the host returns -1 or leaves all requested bytes unwritten, record host errno in the default reentrancy record and return -1. |
| `0x08112918` | Find an unused handle slot, translate target open flags to a semihost mode, and call SYS_OPEN with the pathname and its length. Record the returned host handle and zero position. Return the handle plus 0x20 on success, or the failure value if the slot search or open fails. |
| `0x081129cc` | Map the target descriptor to a host handle, mark its tracked slot unused if present, and return the raw SYS_CLOSE result. |
| `0x08112a00` | Pass the descriptor to _swiclose and return its result through handle_semihost_io_result, which stores the host errno in the default reentrancy record on failure. |
| `0x08112a50` | Initialize the IWRAM break on first use. If the candidate break exceeds the current stack pointer, write the 32-byte diagnostic to descriptor 1 and call abort. The update path stores the incremented break and returns its previous address. |
| `0x08112a8c` | Accept a descriptor in r0 and a status buffer in r1. Write the character-device mode 0x2000 to the word at buffer offset 4 and return zero. |
| `0x08112aa4` | When a timeval pointer is present, store SYS_TIME seconds and zero microseconds. Clear the two output timezone words when their pointer is present and return zero. |
| `0x08112ad0` | Return the SYS_CLOCK centisecond count. When an output pointer is present, put the count in its first word and clear the remaining three words. |
| `0x08112af4` | Clear the staged syscall errno and call _write with descriptor, buffer and length. If it returns -1, copy a nonzero staged errno to the supplied reentrancy record. Return the original write result. |
| `0x08112b24` | Multiply the count and element size and request that many bytes from _malloc_r. On success clear the aligned chunk size minus four bytes, using inline word stores for small payloads or memset for larger ones. Return the allocated pointer or NULL. |
| `0x08112b7c` | Clear the staged syscall errno, call close_with_semihost_errno for the descriptor, and copy a nonzero staged errno to the supplied reentrancy record if the result is -1. Return the close result. |
| `0x08112ba8` | Read and return the default newlib reentrancy record via newlib_impure_ptr. |
| `0x08112bb4` | Call stub_fstat_character_device with the descriptor and stat output buffer after clearing staged syscall errno. If the result is -1, copy a nonzero staged errno to the supplied reentrancy record. The FILE buffer setup uses the returned character-device mode. |
| `0x08112be0` | Issue Arm semihosting SYS_EXIT with reason 0x20022 (ADP_Stopped_StepComplete). The epilogue restores r8 and returns to the caller if the trap returns. |
| `0x08112c00` | Return 1 for the descriptor passed by FILE buffer setup. |
| `0x08112c08` | Clear staged syscall errno, call seek_with_semihost_errno with descriptor, offset and whence, and propagate a nonzero staged errno to the supplied record if the result is -1. Return the seek result. |
| `0x08112c38` | Clear staged syscall errno and call _read with descriptor, buffer and length. If it returns -1, copy a nonzero staged errno to the supplied reentrancy record. Return the original read result. |
| `0x08112c68` | Pack an internal floating-point record into binary64, handling NaN, infinity, zero, normal and subnormal cases. Round the normal significand from its guard bits and shift the subnormal path directly before field assembly. Return the high word in r0 and low word in r1. |
| `0x081113d8` | Set up a FILE buffer with a 1024-byte allocation or the inline one-byte buffer when unbuffered mode is set or allocation fails. Query descriptor status through fstat_fd_reentrant. Use the status mode to select regular-file buffering with __sseek or terminal line buffering. Install _cleanup_r after successful allocation. |

## carve 计划 (R7)

从 asm/rom.s L2950 的原范围 [0x09e587b0,0x09e587d4) 切出 [0x09e587b0,0x09e587d1)，命名 newlib_sbrk_collision_message，输出 .asciz "_sbrk: Heap and stack collision\n"。正文 32 B，原址 NUL 1 B，保留 0x09e587d1..0x09e587d4 的 3 B 零。

唯一 raw 入引用 `0x08112a88 → 0x09e587b0`。`08112a68..08112a6e` 读取该诊断首址，将 32 B 向 fd=1 写出，紧接着调用 `abort`。精确 33 字节在机器计划中同时用正文字符串与原字节列表表示。

## disasm / §5.1

无重新反汇编区间。四块共 108 B 原位列入 §5.1，按表中的入口形态和处理依据登记，并在落地后对每块复跑 `--expect-zero`。

## 消费者证据 (R6)

- `asm/24_libc_runtime.s:3786..3793` 构造宿主句柄、缓冲区、长度的 `SYS_WRITE` 三字参数。L3811..3831 将未写计数换算到已写字节，宿主返回 -1 或全部未写时回填默认 errno。L3848..3854 先查找句柄 -1 的空槽。L3887..3909 调用 `SYS_OPEN`、保存宿主句柄及初始位置并返回 `handle + 0x20`。L3926..3944 在 `SYS_CLOSE` 前标空表项的原句柄字 (high)。[Arm semihosting ABI §6.2、§6.12、§6.22](https://github.com/ARM-software/abi-aa/blob/main/semihosting/semihosting.rst)
- L3960..3980 证明 `0x03005778` 是当前 break 槽，初值为 `0x03005f78`。L4090..4122 的 `_calloc_r` 从 chunk header 读大小，清理 `(size & ~3) - 4` 字节有效载荷。`_sbrk` 诊断输出长度 0x20 由 `08112a6c` 直接给出 (high)。
- Seg-2 `081113f0..081113f8` 传 `(reent, fd, stat*)`，`08112bb8..08112bc2` 以 `(fd, stat*)` 调桩。L3996..4000 只有 `stat+4=0x2000` 的输出和返回零。`08111414..08111424` 检查 `mode & 0xf000` 等于 `0x2000`，配合 `stub_isatty_true` 给字符设备启用行缓冲。`0811268a → 08112b7c → 08112a00 → 081129cc` 是独立的关闭链，实际调用 `SYS_CLOSE` (high)。
- L4008..4026 读 `SYS_TIME` 后把秒数与零微秒写入输出。L4030..4045 读 `SYS_CLOCK`，返回百分之一秒计数，同时按有无输出指针写第一字和清后三字。L4200..4208 的 `abort` 以 0x18 和 `0x20022` 调用 SVC，Arm 定义该原原因码为 `ADP_Stopped_StepComplete`。零引用的另两桩使用 `0x20026` `ADP_Stopped_ApplicationExit`。`abort` 末尾保留 `bx lr` (high)。[Arm semihosting ABI §6.1、§6.5、§6.20](https://github.com/ARM-software/abi-aa/blob/main/semihosting/semihosting.rst)
- L4283..4326 按内部类别、符号及两字小数组装 NaN、无穷和零。L4333..4351 在非正规分支右移后直接进入公共字段组装。L4369..4405 的正常分支依据保护位与半途奇偶选择加数，检查进位后移除 8 个保护位。L4417..4445 合入 exponent 和 sign 并将高/低 word 返回于 r0/r1 (high)。

## 求助

无。
