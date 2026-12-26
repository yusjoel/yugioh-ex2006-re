# Refine Proposal: F23-Seg-8  [0x0810e3f4..0x0810f218)

模块 `asm/23_sound_cardlist_libc.s`。活动路线图 `doc/dev/refine/23_sound_cardlist_libc.md` §5。落地计划 `output/ghidra-runs/F23-Seg-8/plan.json`。

## 段测绘

区间共 3,620 B。基线 36 个原生入口，34 个 `.word` 包含 33 个池槽与一组压成一 word 的 Thumb 序言。9 个原始块共 118 B。恢复 SRAM 验证器后为 37 个函数入口、35 个池槽。另为 `sscanf` 的已有回调指令定义本地语义标签。

| 地址 | 基线函数名 | 落地名 |
|---|---|---|
| `0x0810e3f4` | `bios_cpu_fast_set` | 保留 |
| `0x0810e3f8` | `bios_cpu_set` | 保留 |
| `0x0810e3fc` | `bios_div` | 保留 |
| `0x0810e400` | `get_bios_div_remainder` | 保留 |
| `0x0810e408` | `check_bios_checksum_parity` | 保留 |
| `0x0810e418` | `bios_huff_uncomp` | `bios_lz77_uncomp_vram` |
| `0x0810e41c` | `bios_lz77_uncomp` | `bios_lz77_uncomp_wram` |
| `0x0810e420` | `copy_bytes_with_waitcnt_rom_stub` | 保留 |
| `0x0810e460` | `copy_bytes_with_waitcnt` | 保留 |
| `0x0810e4a0` | `原始块入口` | `verify_sram_bytes_with_waitcnt_rom_stub` |
| `0x0810e4ec` | `init_sram_stubs_in_iwram` | 保留 |
| `0x0810e588` | `copy_with_waitcnt_and_verify_loop` | `copy_sram_bytes_and_verify` |
| `0x0810e5c8` | `invoke_r0` | 保留 |
| `0x0810e5cc` | `invoke_r1` | 保留 |
| `0x0810e5d0` | `invoke_r2` | 保留 |
| `0x0810e5d4` | `invoke_r3` | 保留 |
| `0x0810e5e0` | `invoke_r6` | 保留 |
| `0x0810e5e4` | `invoke_r7` | 保留 |
| `0x0810e5e8` | `invoke_r8` | 保留 |
| `0x0810e5f0` | `invoke_r10` | 保留 |
| `0x0810e604` | `__divsi3` | 保留 |
| `0x0810e698` | `ignore_div_by_zero` | 保留 |
| `0x0810e69c` | `__modsi3` | 保留 |
| `0x0810e76c` | `__muldi3` | 保留 |
| `0x0810e7dc` | `__udivsi3` | 保留 |
| `0x0810e854` | `__umodsi3` | 保留 |
| `0x0810e914` | `memcmp` | 保留 |
| `0x0810e95c` | `memcpy` | 保留 |
| `0x0810e9bc` | `memset` | 保留 |
| `0x0810ea10` | `qsort` | 保留 |
| `0x0810efa4` | `sscanf` | 保留 |
| `0x0810efec` | `strcat` | 保留 |
| `0x0810f034` | `strcmp` | 保留 |
| `0x0810f090` | `strcpy` | 保留 |
| `0x0810f0dc` | `strlen` | 保留 |
| `0x0810f120` | `strncmp` | 保留 |
| `0x0810f1a8` | `strncpy` | 保留 |

## 数据块分类 (Rule 2/3)

| 基线块 | 大小 | 来源 | 扫描与机器码证据 | 处置 |
|---|---|---|---|---|
| `0x0810e4a2..0x0810e4ec` | 74 B | `ROM_INCBIN` | 孤立 `--block` 返回 ZERO。合并前置 Thumb 半字后的 `[0x0810e4a0,0x0810e4ec)` 是实际复制范围，返回 REFERENCED。`0810e540 → 0810e4a1`（asm.word），`09e5853c → 0810e4a1`（data-region），两处 prev8 都是 `02029ea0 030056f9`。每 2 B 对齐原 ROM 复扫另见 `08e983aa → 0810e4df`，为指向块内 Thumb 指令位置的奇数 word 命中。 | 按 R4 恢复真实指令与池，原位保留对齐。 |
| `0x0810e5ca..0x0810e5cc` | 2 B | `.byte` | ZERO，raw=0，Thumb 位=0。`invoke_r0` 后 0x46c0 对齐 NOP。 | §5.1 |
| `0x0810e5ce..0x0810e5d0` | 2 B | `.byte` | ZERO，raw=0，Thumb 位=0。`invoke_r1` 后 0x46c0 对齐 NOP。 | §5.1 |
| `0x0810e5d2..0x0810e5d4` | 2 B | `.byte` | ZERO，raw=0，Thumb 位=0。`invoke_r2` 后 0x46c0 对齐 NOP。 | §5.1 |
| `0x0810e5d6..0x0810e5e0` | 10 B | `.byte` | ZERO，raw=0，Thumb 位=0。对齐 NOP 与 `bx r4`、`bx r5` 两个未引用跳板，各带 NOP。 | §5.1 |
| `0x0810e5e2..0x0810e5e4` | 2 B | `.byte` | ZERO，raw=0，Thumb 位=0。`invoke_r6` 后 0x46c0 对齐 NOP。 | §5.1 |
| `0x0810e5e6..0x0810e5e8` | 2 B | `.byte` | ZERO，raw=0，Thumb 位=0。`invoke_r7` 后 0x46c0 对齐 NOP。 | §5.1 |
| `0x0810e5ea..0x0810e5f0` | 6 B | `.byte` | ZERO，raw=0，Thumb 位=0。对齐 NOP 与 `bx r9` 未引用跳板及其 NOP。 | §5.1 |
| `0x0810e5f2..0x0810e604` | 18 B | `ROM_INCBIN` | ZERO，raw=0，Thumb 位=0。对齐 NOP，随后 `bx r11`、`bx r12`、`bx sp`、`bx lr` 四个未引用跳板，各带 NOP。 | §5.1 |

`ref_scan.py scan --module asm/23_sound_cardlist_libc.s --range 0x0810e3f4 0x0810f218` 检查两个 `ROM_INCBIN` 块。另对九块各跑 `--block`，对八个登记块分别带 `--expect-zero`，均退出 0。对同八块按名、实际 Thumb 分支和全 ROM 每 2 B 对齐的 raw/Thumb 位 word 交叉检查，均无外部入边。

## 符号化计划 (R1/R2/R3)

18 EQ、10 REF、7 KEEP。EQ 使用池值的数值等式。REF 接 RAM/ROM/MMIO 目标及数据引用。KEEP 为 Thumb 地址载体，GAS 用表中的 `+ 1` 表达式保持原 word。REF 与 KEEP 共 17 个可直接重放的精确表达式。

| 池槽及基线行号 | 自动名 | ROM 值 | 类别 | 新槽名 | GAS 表达式 |
|---|---|---|---|---|---|
| `0x0810e414` L14383 | `DAT_0810e414` | `0xbaae187f` | EQ | `lit_bios_checksum_parity_reference_e414` | `BIOS_CHECKSUM_PARITY_REFERENCE` |
| `0x0810e458` L14432 | `PTR_WAITCNT_0810e458` | `0x04000204` | REF | `lit_waitcnt_e458` | `WAITCNT` |
| `0x0810e45c` L14434 | `DAT_0810e45c` | `0x0000fffc` | EQ | `lit_waitcnt_sram_wait_clear_mask_e45c` | `WAITCNT_SRAM_WAIT_CLEAR_MASK` |
| `0x0810e498` L14469 | `PTR_WAITCNT_0810e498` | `0x04000204` | REF | `lit_waitcnt_e498` | `WAITCNT` |
| `0x0810e49c` L14471 | `DAT_0810e49c` | `0x0000fffc` | EQ | `lit_waitcnt_sram_wait_clear_mask_e49c` | `WAITCNT_SRAM_WAIT_CLEAR_MASK` |
| `0x0810e4d4` L14474 | `DAT_0810e4d4` | `0x04000204` | REF | `lit_waitcnt_e4d4` | `WAITCNT` |
| `0x0810e4d8` L14474 | `DAT_0810e4d8` | `0x0000fffc` | EQ | `lit_waitcnt_sram_wait_clear_mask_e4d8` | `WAITCNT_SRAM_WAIT_CLEAR_MASK` |
| `0x0810e500` L14500 | `DAT_0810e500` | `0x0810e421` | KEEP | `lit_copy_bytes_with_waitcnt_rom_stub_plus_1_e500` | `copy_bytes_with_waitcnt_rom_stub + 1` |
| `0x0810e504` L14502 | `DAT_0810e504` | `0x030056f8` | REF | `lit_iwram_sram_read_routine_e504` | `gIwramSramReadRoutine` |
| `0x0810e508` L14504 | `DAT_0810e508` | `0x0810e461` | KEEP | `lit_copy_bytes_with_waitcnt_plus_1_e508` | `copy_bytes_with_waitcnt + 1` |
| `0x0810e538` L14530 | `DAT_0810e538` | `0x02029ea0` | REF | `lit_sram_read_routine_ptr_e538` | `gSramReadRoutinePtr` |
| `0x0810e53c` L14532 | `DAT_0810e53c` | `0x030056f9` | KEEP | `lit_iwram_sram_read_routine_plus_1_e53c` | `gIwramSramReadRoutine + 1` |
| `0x0810e540` L14534 | `DAT_0810e540` | `0x0810e4a1` | KEEP | `lit_verify_sram_bytes_with_waitcnt_rom_stub_plus_1_e540` | `verify_sram_bytes_with_waitcnt_rom_stub + 1` |
| `0x0810e544` L14536 | `DAT_0810e544` | `0x03005658` | REF | `lit_iwram_sram_verify_routine_e544` | `gIwramSramVerifyRoutine` |
| `0x0810e548` L14538 | `DAT_0810e548` | `0x0810e4ed` | KEEP | `lit_init_sram_stubs_in_iwram_plus_1_e548` | `init_sram_stubs_in_iwram + 1` |
| `0x0810e578` L14564 | `DAT_0810e578` | `0x02029ea4` | REF | `lit_sram_verify_routine_ptr_e578` | `gSramVerifyRoutinePtr` |
| `0x0810e57c` L14566 | `DAT_0810e57c` | `0x03005659` | KEEP | `lit_iwram_sram_verify_routine_plus_1_e57c` | `gIwramSramVerifyRoutine + 1` |
| `0x0810e580` L14568 | `PTR_WAITCNT_0810e580` | `0x04000204` | REF | `lit_waitcnt_e580` | `WAITCNT` |
| `0x0810e584` L14570 | `DAT_0810e584` | `0x0000fffc` | EQ | `lit_waitcnt_sram_wait_clear_mask_e584` | `WAITCNT_SRAM_WAIT_CLEAR_MASK` |
| `0x0810e5c4` L14606 | `DAT_0810e5c4` | `0x02029ea4` | REF | `lit_sram_verify_routine_ptr_e5c4` | `gSramVerifyRoutinePtr` |
| `0x0810e7d8` L14916 | `DAT_0810e7d8` | `0x0000ffff` | EQ | `lit_libgcc_multiply_low_half_mask_e7d8` | `LIBGCC_MULTIPLY_LOW_HALF_MASK` |
| `0x0810efe4` L16044 | `DAT_0810efe4` | `0x0810efa1` | KEEP | `lit_sscanf_empty_stream_read_plus_1_efe4` | `sscanf_empty_stream_read + 1` |
| `0x0810efe8` L16046 | `DAT_0810efe8` | `0x09ed4d94` | REF | `lit_newlib_impure_ptr_efe8` | `newlib_impure_ptr` |
| `0x0810f008` L16063 | `DAT_0810f008` | `0xfefefeff` | EQ | `lit_word_zero_byte_bias_f008` | `WORD_ZERO_BYTE_BIAS` |
| `0x0810f00c` L16065 | `DAT_0810f00c` | `0x80808080` | EQ | `lit_word_byte_high_bits_f00c` | `WORD_BYTE_HIGH_BITS` |
| `0x0810f060` L16112 | `DAT_0810f060` | `0xfefefeff` | EQ | `lit_word_zero_byte_bias_f060` | `WORD_ZERO_BYTE_BIAS` |
| `0x0810f064` L16114 | `DAT_0810f064` | `0x80808080` | EQ | `lit_word_byte_high_bits_f064` | `WORD_BYTE_HIGH_BITS` |
| `0x0810f0b0` L16158 | `DAT_0810f0b0` | `0xfefefeff` | EQ | `lit_word_zero_byte_bias_f0b0` | `WORD_ZERO_BYTE_BIAS` |
| `0x0810f0b4` L16160 | `DAT_0810f0b4` | `0x80808080` | EQ | `lit_word_byte_high_bits_f0b4` | `WORD_BYTE_HIGH_BITS` |
| `0x0810f0f8` L16198 | `DAT_0810f0f8` | `0xfefefeff` | EQ | `lit_word_zero_byte_bias_f0f8` | `WORD_ZERO_BYTE_BIAS` |
| `0x0810f0fc` L16200 | `DAT_0810f0fc` | `0x80808080` | EQ | `lit_word_byte_high_bits_f0fc` | `WORD_BYTE_HIGH_BITS` |
| `0x0810f17c` L16272 | `DAT_0810f17c` | `0xfefefeff` | EQ | `lit_word_zero_byte_bias_f17c` | `WORD_ZERO_BYTE_BIAS` |
| `0x0810f180` L16274 | `DAT_0810f180` | `0x80808080` | EQ | `lit_word_byte_high_bits_f180` | `WORD_BYTE_HIGH_BITS` |
| `0x0810f1cc` L16319 | `DAT_0810f1cc` | `0xfefefeff` | EQ | `lit_word_zero_byte_bias_f1cc` | `WORD_ZERO_BYTE_BIAS` |
| `0x0810f1d0` L16321 | `DAT_0810f1d0` | `0x80808080` | EQ | `lit_word_byte_high_bits_f1d0` | `WORD_BYTE_HIGH_BITS` |

### 新建常量与目标标签

| 区域 | 符号 | 原值 | 含义 |
|---|---|---|---|
| `constants/gba_mem.inc` | `BIOS_CHECKSUM_PARITY_REFERENCE` | `0xbaae187f` | BIOS 校验和最低位比较所用的参考值。 |
| `constants/gba_io.inc` | `WAITCNT_SRAM_WAIT_CLEAR_MASK` | `0x0000fffc` | WAITCNT 清 SRAM 等候字段位 0、1。 |
| `constants/iwram.inc` | `gIwramSramReadRoutine` | `0x030056f8` | 从 ROM 复制的 SRAM 读取 Thumb 存放地址，入口标记另加一。 |
| `constants/iwram.inc` | `gIwramSramVerifyRoutine` | `0x03005658` | 从 ROM 复制的 SRAM 验证 Thumb 存放地址，入口标记另加一。 |
| `constants/ewram.inc` | `gSramVerifyRoutinePtr` | `0x02029ea4` | 指向已复制到 IWRAM 的 SRAM 验证例程。 |
| `constants/bitops.inc` | `LIBGCC_MULTIPLY_LOW_HALF_MASK` | `0x0000ffff` | 64 位乘法的 16 位分量掩码。 |
| `constants/bitops.inc` | `WORD_ZERO_BYTE_BIAS` | `0xfefefeff` | 按字检测零字节，先加此值再与原值反码和每字节高位相与。 |
| `constants/bitops.inc` | `WORD_BYTE_HIGH_BITS` | `0x80808080` | 每字节最高位，供按字检测零字节。 |

复用 `constants/gba_io.inc:124` 的 `WAITCNT` 和 `constants/ewram.inc:785` 的 `gSramReadRoutinePtr`。按原值搜索 `constants/`，前三个 SRAM RAM 地址、BIOS 参考值和两个逐字零字节常量均无等值现有项。`0xfffc` 同值现有项服务于 BG 优先级或滚动坐标。`0xffff` 的现有半字掩码为精灵、卡片及场景专用。这两个新常量分别服务于 WAITCNT SRAM 等候字段和 libgcc 乘法部分积。对三项新 RAM 地址注册同名 USER 标签。

在 `0x09ed4d94` 建 USER 标签 `newlib_impure_ptr`，在已有代码 `0x0810efa0` 建 USER 标签 `sscanf_empty_stream_read`，后者由 `0x0810efe4` 表达式加 Thumb 位。

### FUNC_RENAME

| 入口 | 旧名 | 新名 | 已识别入边与事实 |
|---|---|---|---|
| `0x0810e418` | `bios_huff_uncomp` | `bios_lz77_uncomp_vram` | 11 BL，`08015076`、`080d4d24`、`080d4d2e`、`080d7104`、`080d710e`、`080d8f10`、`080d8f1a`、`080dba12`、`080dba1c`、`080de284`、`080de28e`。SVC 0x12，F17/F18 的输入头 `0x10` 且输出到 VRAM。 |
| `0x0810e41c` | `bios_lz77_uncomp` | `bios_lz77_uncomp_wram` | 1 BL，`080150be`。SVC 0x11，源为 LZ77，使用字节目的写入。 |
| `0x0810e588` | `copy_with_waitcnt_and_verify_loop` | `copy_sram_bytes_and_verify` | 1 BL，`080f9c96`。拷贝至 SRAM 后通过 `gSramVerifyRoutinePtr` 校验，失败至多进行三次尝试。 |

将三个改名同步至命名 CSV、所有 BL 和 Ghidra plate 中的旧 token。四处早期调用者的解释需同步至 F17/F18 的 `080d4d1c`、`080d70f0`、`080db9fc`、`080de27c`，以本段附列的显式 ASCII plate 覆盖。F21 `080f9c88` 的保存入口按 token 替换。

### PLATE (R5)

| 地址 | ASCII 文本 |
|---|---|
| `0x080d4d1c` | Load pack scene BG resource index 3. Decompress the LZ77 tiles to 0x0600d000 and map to 0x0600f000 via bios_lz77_uncomp_vram. Copy 32 palette bytes to BG palette bank 13. |
| `0x080d70f0` | Clear 0x1000 bytes at 0x0600d000 and select pack scene BG resource index 2. Decompress the LZ77 tiles to 0x0600d000 and map to 0x0600e800 via bios_lz77_uncomp_vram. Copy 32 palette bytes to BG palette bank 13. |
| `0x080db9fc` | Set BG3CNT to 0x1f0f and clear the blank tile at 0x0600c000. Decompress the first pack scene BG tile and map resources to 0x0600c020 and 0x0600f800 via bios_lz77_uncomp_vram. Copy 32 palette bytes to 0x050001c0. |
| `0x080de27c` | Decompress the fixed pack scene BG tiles to 0x06004020 and the map to 0x0600e000 via bios_lz77_uncomp_vram. Copy 64 palette bytes to BG palette banks 14 and 15 at 0x050001c0. |
| `0x0810e3f4` | Invoke BIOS CpuFastSet (SVC 0x0c) using r0 source, r1 destination, and r2 transfer control. |
| `0x0810e3f8` | Invoke BIOS CpuSet (SVC 0x0b) using r0 source, r1 destination, and r2 transfer control. |
| `0x0810e3fc` | Invoke BIOS Div (SVC 6) and return its signed quotient in r0. The BIOS also leaves the remainder in r1. |
| `0x0810e400` | Invoke BIOS Div (SVC 6), copy the remainder from r1 to r0 and return. |
| `0x0810e408` | Invoke BIOS CheckSum (SVC 0x0d). Return bit 0 of the BIOS value minus BIOS_CHECKSUM_PARITY_REFERENCE. |
| `0x0810e418` | Invoke the BIOS LZ77 decompressor with halfword destination writes (SVC 0x12). The source is r0 and the destination is r1. |
| `0x0810e41c` | Invoke the BIOS LZ77 decompressor with byte destination writes (SVC 0x11). The source is r0 and the destination is r1. |
| `0x0810e420` | ROM source of the 64-byte Thumb routine copied by init_sram_stubs_in_iwram. Set SRAM wait bits to 3, then copy r2 bytes from r0 to r1. A zero count skips the byte loop. |
| `0x0810e460` | Set WAITCNT SRAM wait bits to 3 and copy r2 bytes from r0 to r1. A zero count skips the byte loop. Used by the SRAM copy and verify retry loop. |
| `0x0810e4a0` | ROM source of the 0x4c-byte verifier copied into IWRAM. Set SRAM wait bits to 3 and compare r2 bytes at r0 and r1. Return zero when the bytes match or the byte count is zero. On a mismatch return the address in the second buffer. |
| `0x0810e4ec` | Clear the Thumb bit from the two source entries. Copy the 0x40-byte read routine and the 0x4c-byte verifier into gIwramSramReadRoutine and gIwramSramVerifyRoutine. Publish the Thumb-marked entries through gSramReadRoutinePtr and gSramVerifyRoutinePtr, then set the WAITCNT SRAM wait bits to 3. |
| `0x0810e588` | Copy r2 bytes from r0 to r1 with copy_bytes_with_waitcnt, then call the IWRAM verifier through gSramVerifyRoutinePtr with the same arguments. Retry on a nonzero result, for at most three attempts. Return zero on a full match or the first mismatching address in the destination from the final attempt. |
| `0x0810e5c8` | Branch through r0, preserving the return address from the caller. The target low bit selects Thumb or ARM state. |
| `0x0810e5cc` | Branch through r1, preserving the return address from the caller. The target low bit selects Thumb or ARM state. |
| `0x0810e5d0` | Branch through r2, preserving the return address from the caller. The target low bit selects Thumb or ARM state. |
| `0x0810e5d4` | Branch through r3, preserving the return address from the caller. The target low bit selects Thumb or ARM state. |
| `0x0810e5e0` | Branch through r6, preserving the return address from the caller. The target low bit selects Thumb or ARM state. |
| `0x0810e5e4` | Branch through r7, preserving the return address from the caller. The target low bit selects Thumb or ARM state. |
| `0x0810e5e8` | Branch through r8, preserving the return address from the caller. The target low bit selects Thumb or ARM state. |
| `0x0810e5f0` | Branch through r10, preserving the return address from the caller. The target low bit selects Thumb or ARM state. |
| `0x0810e604` | Return the signed quotient of r0 divided by r1 with truncation toward zero. Dispatch a zero divisor to ignore_div_by_zero and return zero. |
| `0x0810e698` | Return immediately to the Thumb caller. The division helpers supply their zero result separately. |
| `0x0810e69c` | Return the signed remainder of r0 divided by r1 with the sign of the dividend. Dispatch a zero divisor to ignore_div_by_zero and return zero. |
| `0x0810e76c` | Multiply the two 64-bit register pairs r0:r1 and r2:r3, with the low word first in each pair. Use 16-bit partial products and return the low 64 bits in r0:r1. |
| `0x0810e7dc` | Return the unsigned quotient of r0 divided by r1 using shifts and conditional subtraction. Dispatch a zero divisor to ignore_div_by_zero and return zero. |
| `0x0810e854` | Return the unsigned remainder of r0 divided by r1 using shifts and conditional subtraction. Dispatch a zero divisor to ignore_div_by_zero and return zero. |
| `0x0810e914` | Compare up to r2 bytes at r0 and r1 as unsigned bytes. Return zero for equality or the difference between the first differing bytes. |
| `0x0810e95c` | Copy r2 bytes from r1 to r0 and return the original destination. Use aligned word copies when source, destination and remaining length permit. |
| `0x0810e9bc` | Fill r2 bytes at r0 with the low byte of r1. Use repeated-byte words for a sufficiently long aligned destination and return the original destination. |
| `0x0810ea10` | Sort the r1 elements of width r2 at r0 using the comparator in r3. Partition longer ranges and use insertion sorting on short ranges. |
| `0x0810efa4` | Prepare a memory-backed input stream for the NUL-terminated source, the format, and the variadic argument list. Install sscanf_empty_stream_read as the refill callback and pass the stream to __svfscanf. |
| `0x0810efec` | Find the NUL terminator of r0, append the NUL-terminated string from r1 including its terminator, and return the original destination. |
| `0x0810f034` | Compare two NUL-terminated strings as unsigned bytes. Return zero at a shared terminator or the difference between the first differing bytes. |
| `0x0810f090` | Copy the NUL-terminated string from r1 into r0, including the terminator, and return the original destination. |
| `0x0810f0dc` | Return the bytes before the first NUL at r0. Use a zero-byte test on aligned words before checking the terminating bytes. |
| `0x0810f120` | Compare up to r2 bytes of the two strings as unsigned bytes. Return zero on equality within the limit or the difference between the first differing bytes. |
| `0x0810f1a8` | Copy up to r2 bytes from r1 to r0, padding the remaining destination bytes with NUL if the source terminates early. Return the original destination. |

## carve 计划 (R7)

- `asm/rom.s:4229` 的原范围 `[0x09ed4aa4,0x0a000000)`。保留此前 0x2f0 B，从 `[0x09ed4d94,0x09ed4d98)` 原位拆出 `newlib_impure_ptr: .word 0x09ed4aa8`，余下 0x12b268 B 接续到 `0x0a000000`。该 4 B 保存 libc 初始重入状态指针，`sscanf` 的双重取值证明它是指针载体。
- 原 ROM 的 2 B 对齐核对有 11 处直接字值引用 `0x09ed4d94`。原值 `0x09ed4aa8` 的唯一同类引用来自这一个 word。`0x09ed4aa8` 保留在原文件范围，其内部布局交由 libc 其余消费者核实。

## disasm 计划 (R4)

- `[0x0810e420,0x0810e424)` 的 ROM `30 b5 05 1c` 恢复 `push {r4,r5,lr}`、`adds r5,r0,#0`。保留原生函数 `copy_bytes_with_waitcnt_rom_stub` 的体所有权 `[0x0810e420,0x0810e456)`。`0810e500`、`09e58528` 两处源指针带 Thumb 位，复制范围 `[0x0810e420,0x0810e460)` 也含 WAITCNT 池。
- `[0x0810e4a0,0x0810e4d2)` 和 `[0x0810e4dc,0x0810e4ea)` 恢复 Thumb，合为新函数 `verify_sram_bytes_with_waitcnt_rom_stub` 的两个体区间。原位保留 `[0x0810e4d2,0x0810e4d4)` 与 `[0x0810e4ea,0x0810e4ec)` 两处 2 B 零对齐。原位按两条 4 B 池声明 `[0x0810e4d4,0x0810e4dc)`，分别是 WAITCNT 和 SRAM 等候位清除掩码。
- 上段 ARM 源镜像的 DMA 读区间 `[0x0810df38,0x0810e3f8)` 与本段首个 BIOS Thumb 包装重叠 4 B。本段保留 `0x0810e3f4` 的 `svc 0xc; bx lr` 及原地址。

## §5.1 登记 (Rule 3)

数据块分类表的八个 ZERO 范围共 44 B，按表逐项登记原地址、大小、来源及 NOP/跳板证据。字节和原有断点均保留，落地后逐块复跑 `--expect-zero`。

## 消费者证据 (R6)

- `asm/23_sound_cardlist_libc.s:14375` 至 14383 用 SVC 0x0d、减法和 `& 1` 计算校验和最低位差 (high)。
- `asm/17_duelfield_pack_frame.s:18795`、`asm/18_pack_card_info.s:2353`、11924、17320 记载 LZ77 头与 VRAM 目标。`asm/00_system_str_vija.s:3803`、3839 的包装调用与 `asm/23_sound_cardlist_libc.s:14387`、14392 的 SVC 号分辨两种输出写入 (high)。
- `asm/23_sound_cardlist_libc.s:14401` 及 14437 的拷贝逻辑在计数为零时跳过写入。14519..14552 按奇数首尾指针之差复制 0x4c B，写 `0x03005659` 到 EWRAM 槽。恢复后 `0810e4c0..0810e4d0` 在差异时返回第二缓冲区的第一个不匹配地址，`0810e4e2` 在零长度或全体匹配时返回零 (high)。
- `asm/23_sound_cardlist_libc.s:14573` 起经 `invoke_r3` 调用 `[0x02029ea4]`，保存最后一次校验的结果。`asm/21_font_title_scene.s:12569` 进入时参数表明从 EWRAM 到 SRAM 的保存写入 (high)。
- `asm/23_sound_cardlist_libc.s:14916` 的 `0xffff` 将乘数分解成低 16 位分量。L16063、16112、16158、16198、16272、16319 起的常量对给出 `(word + 0xfefefeff) & ~word & 0x80808080` 零字节测试 (high)。
- `asm/23_sound_cardlist_libc.s:16010` 的回调返回 0 字节。L16021..16036 建输入缓冲，设置 FILE 的 `+0x20` 回调和 `+0x54` 重入记录指针，继而调用 `__svfscanf` (high)。

## 求助

无。
