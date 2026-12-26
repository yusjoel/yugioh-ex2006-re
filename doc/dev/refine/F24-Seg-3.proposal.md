# Refine Proposal: F24-Seg-3  [0x081119d0..0x08111dc0)

模块 `asm/24_libc_runtime.s` L1690..2241。路线图 `doc/dev/refine/24_libc_runtime.md` §5。落地计划在 `output/ghidra-runs/F24-Seg-3/plan.json`。

## 段测绘

区间共 1,008 B。10 个现有函数入口、4 个 `DAT_` 字面量、2 种原值。段内无 `ROM_INCBIN` 或 `.byte` 原始块。

| 入口 | 现名 | 落地名 |
|---|---|---|
| `0x081119d0` | `stub_malloc_lock` | 保留 |
| `0x081119d4` | `stub_malloc_unlock` | 保留 |
| `0x081119d8` | `_Balloc` | 保留 |
| `0x08111a30` | `_Bfree` | 保留 |
| `0x08111a48` | `_multadd` | 保留 |
| `0x08111ae0` | `_s2b` | 保留 |
| `0x08111b64` | `_hi0bits` | 保留 |
| `0x08111bbc` | `_lo0bits` | 保留 |
| `0x08111c40` | `_i2b` | 保留 |
| `0x08111c54` | `_multiply` | 保留 |

## 数据块分类 (Rule 2/3)

`python tools/asm-regen/ref_scan.py scan --module asm/24_libc_runtime.s --range 0x081119d0 0x08111dc0` 返回 `blocks=0 REFERENCED=0 NEEDS_REVIEW=0 ZERO=0`。

## 符号化计划 (R1/R2/R3)

4 EQ。乘法拆分 32 位 word 的低半字，两处复用 `constants/bitops.inc:22` 的 `LIBGCC_MULTIPLY_LOW_HALF_MASK`。另两处为高位/低位零计数的探测掩码，给出各自的 newlib 常量。保留所有函数名及 ABI。

| 池槽及基线行 | 原自动名 | ROM 值 | 新槽名 | 源表达式 |
|---|---|---|---|---|
| `0x08111adc` L1839 | `DAT_08111adc` | `0x0000ffff` | `lit_newlib_multadd_low_half_mask_1adc` | `LIBGCC_MULTIPLY_LOW_HALF_MASK` |
| `0x08111bb4` L1956 | `DAT_08111bb4` | `0xffff0000` | `lit_newlib_hi0bits_high_half_mask_1bb4` | `NEWLIB_WORD_HIGH_HALF_MASK` |
| `0x08111c34` L2030 | `DAT_08111c34` | `0x0000ffff` | `lit_newlib_lo0bits_low_half_mask_1c34` | `NEWLIB_WORD_LOW_HALF_MASK` |
| `0x08111d94` L2218 | `DAT_08111d94` | `0x0000ffff` | `lit_newlib_multiply_low_half_mask_1d94` | `LIBGCC_MULTIPLY_LOW_HALF_MASK` |

### 新常量

| `constants/bitops.inc` | 原值 | 消费用途 |
|---|---|---|
| `NEWLIB_WORD_LOW_HALF_MASK` | `0x0000ffff` | newlib 的低位零计数使用的低半字掩码。 |
| `NEWLIB_WORD_HIGH_HALF_MASK` | `0xffff0000` | newlib 的高位零计数使用的高半字掩码。 |

现有 `LIBGCC_MULTIPLY_LOW_HALF_MASK` 的低半字分量提取与 `_multadd` 和 `_multiply` 同义。`_lo0bits` 将低半字掩码用于零比较后的移位和计数。`0xffff0000` 的现有同值常量用于精灵属性、高位字段或其他哨兵，`_hi0bits` 使用已知语义的高半字零测试。

### FUNC_RENAME

无。现名分别对应 allocator 的一指令调用桩、Bigint 的分配/回收与运算、以及两种零位计数。`_Balloc`、`_Bfree` 等的大小写也按现有 newlib ABI 保留。

### PLATE (R5)

| 入口 | ASCII 文本 |
|---|---|
| `0x081119d0` | Return immediately without altering memory or acquiring a lock. Called at entry to allocator operations. |
| `0x081119d4` | Return immediately without altering memory or releasing a lock. Paired with stub_malloc_lock at allocator exits. |
| `0x081119d8` | Get a Bigint of class k from the reentrancy record freelist, creating the freelist when needed. Reuse its first node or allocate zeroed storage for a header and 1 << k limbs. Reset the sign and used limb count. Return NULL if storage allocation fails. |
| `0x08111a30` | Return a non-null Bigint to the head of the reentrancy record freelist indexed by its size class. |
| `0x08111a48` | Multiply the used Bigint limbs by the scalar in r2 and add the initial carry in r3. Append a nonzero final carry. If another limb is needed beyond capacity, move the value to the next size class and recycle the old Bigint. |
| `0x08111ae0` | Build a Bigint for parsed decimal digits using the caller's initial unsigned digit accumulator. Use the counts of integer and total digits to consume the remaining digits and skip the radix point. Append each digit through _multadd with multiplier 10. |
| `0x08111b64` | Return the leading zero count of the word in r0, including 32 for zero. |
| `0x08111bbc` | Count trailing zero bits in the word addressed by r0 and shift the nonzero word right by that count. Return 32 for zero. |
| `0x08111c40` | Allocate a class-1 Bigint with capacity for two limbs, store the input word as its first limb, and set the used limb count to one. |
| `0x08111c54` | Accumulate the two Bigint limb arrays with 16-bit partial products and carries. Allocate a separate result, process the shorter operand in the outer loop, and trim zero words from the high end of the result. |

## carve / disasm / §5.1

无新增项。

## 消费者证据 (R6)

- `asm/24_libc_runtime.s:1691` 和 L1698 均只执行 `bx lr`。L1704..1723 在 `reent + 0x4c` 初始化 64 B 的类头表，以 `k * 4` 访问并摘下链首。L1725..1745 将新容量设为 `1 << k` 个 32 位 word，分配 `0x14 + 4 * capacity` 字节，返回前清 `+0xc` 符号和 `+0x10` 使用 word 数。L1752..1760 以相同级别字段把非空对象放回对应链首 (high)。
- L1776..1797 读 `0xffff` 取乘法分量、传播进位并组合半字，L1801..1831 在容量已满时分配下一类，并在末尾追加非零进位。L1848..1868 按总位数选 Bigint 容量，从 `[sp+0x18]` 装载调用方预先累积的前最多九位。L1869..1903 续读剩余数字，跨小数点后继续调用 `_multadd`。调用方 `asm/23_sound_cardlist_libc.s:18888..18895` 把已累积值放在栈上传入 (high)。
- `asm/24_libc_runtime.s:1913..1918` 的 `0xffff0000` 检测最高 16 位，为全零时计数加 16 并左移。L1990..1995 的 `0x0000ffff` 镜像检查最低 16 位并右移。`_hi0bits` 返回前导零数，`_lo0bits` 将非零结果右移后存回原地址，两者输入为零时都返回 32 (high)。
- L2040..2044 为 `_i2b` 建类 1，写第一个 32 位值并将使用计数置一。L2121..2122 和 L2173..2191 为 `_multiply` 取 low half 并累加部分积与进位。`08111d22`、`08111d24` 将当次部分和分别以 `strh r2,[r5,#0]`、`strh r4,[r5,#2]` 写入原位，L2224..2233 以 32 位 word 检查并去掉结果高端零项。注释按已观察的累加、半字写入和收尾行为描述 (high)。

## 求助

无。
