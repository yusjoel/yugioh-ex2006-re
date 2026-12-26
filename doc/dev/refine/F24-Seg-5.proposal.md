# Refine Proposal: F24-Seg-5  [0x081122a8..0x081128a8)

模块 `asm/24_libc_runtime.s` L2942..3801。路线图 `doc/dev/refine/24_libc_runtime.md` §5。落地计划在 `output/ghidra-runs/F24-Seg-5/plan.json`。

## 段测绘

区间共 1,536 B。16 个现有函数入口、18 个 `DAT_` 池槽，涉及 9 种原值。无段内 `ROM_INCBIN` 或 `.byte` 原始块。

| 地址 | 现名 | 落地名 |
|---|---|---|
| `0x081122a8` | `_realloc_r` | 保留 |
| `0x081125a0` | `wrap_sbrk_r` | 保留 |
| `0x081125cc` | `__sread` | 保留 |
| `0x08112600` | `__swrite` | 保留 |
| `0x08112640` | `__sseek` | 保留 |
| `0x08112680` | `__sclose` | 保留 |
| `0x08112690` | `find_semihost_handle_slot` | 保留 |
| `0x081126b0` | `resolve_stdio_file_by_fd` | `map_fd_to_semihost_handle` |
| `0x081126fc` | `initialise_monitor_handles` | 保留 |
| `0x0811276c` | `query_semihost_heap_info` | `read_semihost_errno` |
| `0x08112780` | `init_reent_heap_ptr_via_semihost` | `store_semihost_errno_in_default_reent` |
| `0x08112794` | `handle_semihost_io_result` | 保留 |
| `0x081127ac` | `_swiread` | 保留 |
| `0x081127d0` | `_read` | 保留 |
| `0x08112818` | `_swilseek` | 保留 |
| `0x0811289c` | `wrap_lseek_r` | `seek_with_semihost_errno` |

## 数据块分类 (Rule 2/3)

`python tools/asm-regen/ref_scan.py scan --module asm/24_libc_runtime.s --range 0x081122a8 0x081128a8` 返回 `blocks=0 REFERENCED=0 NEEDS_REVIEW=0 ZERO=0`。段外 ROM 中初始化句柄的终端路径由本段引用，原址按 R7 切分。

## 符号化计划 (R1/R2/R3)

3 EQ、15 REF。REF 接通 DATA 目标并使用同值 GAS pin。复用 F24-Seg-1 的 `newlib_malloc_bin_state` 和 F23-Seg-8 的 `newlib_impure_ptr`。

| 地址及基线行 | 原自动名 | ROM 原值 | 类别 | 新槽名 | 源表达式 |
|---|---|---|---|---|---|
| `0x08112360` L3038 | `DAT_08112360` | `0x09ed4d98` | REF | `lit_newlib_malloc_bin_state_2360` | `newlib_malloc_bin_state` |
| `0x0811242c` L3146 | `DAT_0811242c` | `0x09ed4d98` | REF | `lit_newlib_malloc_bin_state_242c` | `newlib_malloc_bin_state` |
| `0x081125c8` L3370 | `DAT_081125c8` | `0x02029ea8` | REF | `lit_newlib_syscall_errno_25c8` | `gNewlibSyscallErrno` |
| `0x081125fc` L3398 | `DAT_081125fc` | `0xffffefff` | EQ | `lit_newlib_file_clear_offset_valid_25fc` | `NEWLIB_FILE_CLEAR_OFFSET_VALID` |
| `0x0811263c` L3430 | `DAT_0811263c` | `0xffffefff` | EQ | `lit_newlib_file_clear_offset_valid_263c` | `NEWLIB_FILE_CLEAR_OFFSET_VALID` |
| `0x08112668` L3452 | `DAT_08112668` | `0xffffefff` | EQ | `lit_newlib_file_clear_offset_valid_2668` | `NEWLIB_FILE_CLEAR_OFFSET_VALID` |
| `0x08112698` L3488 | `DAT_08112698` | `0x03005788` | REF | `lit_semihost_handle_slots_2698` | `gSemihostHandleSlots` |
| `0x081126c4` L3526 | `DAT_081126c4` | `0x09ed4d94` | REF | `lit_newlib_impure_ptr_26c4` | `newlib_impure_ptr` |
| `0x081126c8` L3528 | `DAT_081126c8` | `0x0300577c` | REF | `lit_semihost_stdin_handle_26c8` | `gSemihostStdinHandle` |
| `0x081126dc` L3539 | `DAT_081126dc` | `0x03005780` | REF | `lit_semihost_stdout_handle_26dc` | `gSemihostStdoutHandle` |
| `0x081126f8` L3557 | `DAT_081126f8` | `0x03005784` | REF | `lit_semihost_stderr_handle_26f8` | `gSemihostStderrHandle` |
| `0x08112758` L3607 | `DAT_08112758` | `0x09e587ac` | REF | `lit_newlib_semihost_terminal_path_2758` | `newlib_semihost_terminal_path` |
| `0x0811275c` L3609 | `DAT_0811275c` | `0x0300577c` | REF | `lit_semihost_stdin_handle_275c` | `gSemihostStdinHandle` |
| `0x08112760` L3611 | `DAT_08112760` | `0x03005780` | REF | `lit_semihost_stdout_handle_2760` | `gSemihostStdoutHandle` |
| `0x08112764` L3613 | `DAT_08112764` | `0x03005784` | REF | `lit_semihost_stderr_handle_2764` | `gSemihostStderrHandle` |
| `0x08112768` L3615 | `DAT_08112768` | `0x03005788` | REF | `lit_semihost_handle_slots_2768` | `gSemihostHandleSlots` |
| `0x08112814` L3723 | `DAT_08112814` | `0x03005788` | REF | `lit_semihost_handle_slots_2814` | `gSemihostHandleSlots` |
| `0x08112898` L3792 | `DAT_08112898` | `0x03005788` | REF | `lit_semihost_handle_slots_2898` | `gSemihostHandleSlots` |

### 新常量和目标标签

| 文件 | 符号 | 原值 | 消费用途 |
|---|---|---|---|
| `constants/bitops.inc` | `NEWLIB_FILE_CLEAR_OFFSET_VALID` | `0xffffefff` | 清除 FILE 标志 bit 12，使缓存文件位置失效。 |
| `constants/ewram.inc` | `gNewlibSyscallErrno` | `0x02029ea8` | newlib 重入 syscall 包装器的 EWRAM errno 暂存槽。 |
| `constants/iwram.inc` | `gSemihostStdinHandle` | `0x0300577c` | 监视器终端标准输入的宿主句柄。 |
| `constants/iwram.inc` | `gSemihostStdoutHandle` | `0x03005780` | 监视器终端标准输出的宿主句柄。 |
| `constants/iwram.inc` | `gSemihostStderrHandle` | `0x03005784` | 监视器终端标准错误的宿主句柄。 |
| `constants/iwram.inc` | `gSemihostHandleSlots` | `0x03005788` | 20 项宿主句柄追踪表，每项 8 B 依次为句柄和位置。 |

`0xffffefff` 的同值常量用于显示控制、区域属性或声音样本。这里关联 FILE 的 `+0xc` 半字标志与 `+0x50` 缓存位置，三处库回调共享 `NEWLIB_FILE_CLEAR_OFFSET_VALID`。`constants/` 未见上述五个 RAM 地址的既有名，按等址在 Ghidra 建 USER 符号。另在 `0x09e587ac` 建新 ROM USER label `newlib_semihost_terminal_path`。

### FUNC_RENAME

| 地址 | 现名 | 新名 | 原入边及证据 |
|---|---|---|---|
| `0x081126b0` | `resolve_stdio_file_by_fd` | `map_fd_to_semihost_handle` | 7 BL，`081127b4/081127d8/08112826/08112862/081128b0/081128d4/081129d0`。比较三个 FILE 的有符号描述符，匹配时返回对应槽中的宿主句柄，其他分支返回 fd 减 0x20。 |
| `0x0811276c` | `query_semihost_heap_info` | `read_semihost_errno` | 1 BL，`0811278a`。`r0=0x13`、`r1=0` 后执行 `svc 0xab`。 |
| `0x08112780` | `init_reent_heap_ptr_via_semihost` | `store_semihost_errno_in_default_reent` | 4 BL，`081127a6/081127f4/081128f6/081129aa`。读取默认重入记录，获取宿主 errno，写 `record+0`，保存 r0 的输入返回值。 |
| `0x0811289c` | `wrap_lseek_r` | `seek_with_semihost_errno` | 1 BL，`08112c18`。三参数 `(fd, offset, whence)` 转发到 `_swilseek`，与 `0x08112c08` 的四参数重入包装有独立入口。 |

四处的原 ROM raw 与 Thumb 位 word 扫描均无命中。同步 4 条 CSV 和以上 13 条 BL 的投影。三个段外旧语义 plate 按最终 ASCII 文本覆盖。

### PLATE (R5)

| 地址 | ASCII 文本 |
|---|---|
| `0x081122a8` | Resize an allocation using the supplied reentrancy record. Try the top chunk and adjacent free chunks before allocating a replacement. When moving data, copy the old chunk size minus four bytes. Free a usable split remainder or the old allocation as appropriate. A null input delegates to _malloc_r, and allocation failure returns NULL. |
| `0x081125a0` | Clear the staged syscall errno, call _sbrk with the signed increment, and copy a nonzero staged errno to the supplied reentrancy record if _sbrk returns -1. Return the original _sbrk result. |
| `0x081125cc` | Read from the FILE descriptor using its reentrancy record. Add the nonnegative byte count to the cached offset, or clear the offset-valid flag after a read failure. Return the underlying read result. |
| `0x08112600` | Seek to end of file when the append flag is set, clear the cached offset-valid flag, then write through the reentrant wrapper using this FILE descriptor and record. |
| `0x08112640` | Seek through the reentrant wrapper using this FILE descriptor and record. Store the returned position and set the offset-valid flag on success. Clear the flag when the result is -1. |
| `0x08112680` | Close the FILE descriptor through the reentrant close wrapper using the FILE reentrancy record. |
| `0x08112690` | Return the first index of a matching host handle in the 20-entry tracking table, or 20 when no entry matches. |
| `0x081126b0` | Map a target-side file descriptor to a host handle. Compare it with the three FILE descriptors in the default reentrancy record and return their stored handles on a match. Return the descriptor minus 0x20 for other descriptors. |
| `0x081126fc` | Open the semihost terminal :tt with SYS_OPEN in modes 0 and 4. Record the input handle and share the output handle between stdout and stderr. Set the 20 tracking entries' handle words to -1, then seed the first two handles and their zero positions. |
| `0x0811276c` | Return the host errno from Arm semihosting SYS_ERRNO (operation 0x13, parameter r1 equal to zero). |
| `0x08112780` | Read the host errno and write it to offset 0 of the default newlib reentrancy record. Preserve the incoming return value in r0 across this update. |
| `0x08112794` | Return the original semihost I/O result. When the result is -1, fetch the host errno and store it in the default newlib reentrancy record. |
| `0x081127ac` | Map the target descriptor to a host handle and pass the handle, buffer and byte count in a three-word SYS_READ argument block. Return the host result, which gives the unread byte count on success. |
| `0x081127d0` | Read through _swiread and convert the host unread count to bytes transferred. Advance the tracked host-handle position for a known slot. If the host read result is negative, record host errno and return -1. |
| `0x08112818` | Translate a target descriptor and seek position for SYS_SEEK. Add the tracked offset for SEEK_CUR, or the SYS_FLEN result for SEEK_END. Update the tracked slot position after a successful seek and return that absolute position. Return -1 when SEEK_CUR lacks a tracked slot or SYS_SEEK fails. |
| `0x0811289c` | Pass the descriptor, offset and whence to _swilseek. Return its result through handle_semihost_io_result, which records host errno in the default reentrancy record on failure. |
| `0x08112a00` | Call _swiclose and pass the result through handle_semihost_io_result to record host errno on failure. The caller close_fd_reentrant supplies and manages its own reentrancy record. |
| `0x08112ba8` | Read and return the default newlib reentrancy record via newlib_impure_ptr. The semihost error helper uses this record to store host errno. |
| `0x08112c08` | Clear the staged syscall errno, pass descriptor, offset and whence to seek_with_semihost_errno, and propagate a nonzero staged errno to the supplied reentrancy record if the result is -1. Return the seek result. |

## carve 计划 (R7)

`asm/rom.s:2948` 原连续块 `[0x09e587ac,0x09e587d4)`，0x28 B。原址拆出首 4 B 为 `newlib_semihost_terminal_path`，输出 `.byte 0x3a, 0x74, 0x74, 0x00`，保留原终止符。余段从 `0x09e587b0` 接续 0x24 B，后接原 `demo_scene_phase_table`。全 ROM raw 扫描在此四字节地址及其 Thumb 位取值中只有 `08112758 → 09e587ac`。`ref_scan.py --block` 因目标超出其 word 索引范围返回技术性 ZERO。两处 `SYS_OPEN` 从同一池取路径并传长度 3，证明原址 carve 的正引用及边界。`SYS_OPEN` 的监视器终端路径为 `:tt`。[Arm semihosting ABI §6.12](https://github.com/ARM-software/abi-aa/blob/main/semihosting/semihosting.rst#sys_open-0x01)

## disasm / §5.1

无新增项。

## 消费者证据 (R6)

- `asm/24_libc_runtime.s:2960..2970` 从有效载荷指针减 8 得 chunk 头，并以 `-4` 从 size 移除低两位标记。L2992..3031 比较并更新 `bin_state + 8` 的 top 指针。L3088..3128、L3174..3214、L3244..3285 的复制计数均为旧 chunk size 减 4，短段逐 word，长段调用 `memcpy`。L3291..3325 检查余块是否至少 16 B，并在切分后回收它 (high)。
- L3352..3364 先清 `0x02029ea8` 暂存槽，再在 `_sbrk` 失败且该槽非零时存入调用者 reent。`08112772..08112776` 用操作号 `0x13` 和参数 0 进入 semihosting，L3641..3645 将返回值写默认 reent 的 `+0`。默认记录从 `0x09ed4d94` 的 `newlib_impure_ptr` 读取。L3662..3667 在返回 -1 时进入这条错误路径。Arm ABI 将 `0x13` 定义为 `SYS_ERRNO`、`0x16` 定义为 `SYS_HEAPINFO`，与 ROM 操作数及 errno 消费吻合 (high)。[Arm semihosting ABI §6.4](https://github.com/ARM-software/abi-aa/blob/main/semihosting/semihosting.rst#sys_errno-0x13)
- L3383..3392、L3417..3420、L3446..3460 显示 FILE `+0x50` 的缓存位置由 bit 12 管理。L3483..3500 用 8 B stride 比较宿主句柄，索引 20 表示未登记。L3515..3554 比较三个 FILE 的 `+0xe` 描述符，返回 IWRAM 槽中的宿主句柄。L3561..3603 两次打开 `:tt`，第二个句柄同时写 stdout 与 stderr。20 项都将句柄字置为 -1，再初始化首两项的句柄和位置 (high)。
- L3675..3685 构造 `SYS_READ` 三字参数。L3693..3718 以请求长度减宿主未读量，成功后只更新匹配表项的 `+4` 位置。L3736..3785 对 SEEK_CUR 加缓存位置、对 SEEK_END 加 `SYS_FLEN` 结果，再调用 `SYS_SEEK` 提交绝对位置并更新匹配槽。操作号 `0x06`、`0x0c`、`0x0a` 的含义与 ABI 一致 (high)。[Arm semihosting ABI §6.7、§6.13、§6.17](https://github.com/ARM-software/abi-aa/blob/main/semihosting/semihosting.rst)

## 求助

无。
