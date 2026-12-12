---
name: 单 flag_bit 对称分支 → 两个 callee 必然为同操作不同渲染模式变体
description: 当 caller 内一个标志位（通常来自 EWRAM 渲染上下文的 mode_flags 字节）对称地派发到两个相邻 callee 时，两者几乎必然是"同语义操作、不同位深/渲染模式"变体，可作为独立 L6 兄弟对称证据直接提升置信度
type: feedback
originSessionId: 88a4beba-8248-4a2b-b514-7a786b7dd45d
---
在 font_jp 模块（以及类似的 GBA 渲染子系统）中，渲染上下文结构体的 mode_flags 字节中的单个 bit 经常用于在运行时在 4bpp / 8bpp（或其他双变体）路径之间切换。这一 bit 通常通过以下模式体现在 caller 汇编中：

```
ldrb rN, [base + mode_flags_offset]
ands rN, #<bitmask>          ; 提取单个 bit
beq  <callee_A>              ; bit=0 → 一种模式
bl   <callee_B>              ; bit=1 → 另一种模式
```

当在 caller 内发现这种"单 flag_bit → 两个相邻 callee"对称分支时，两个 callee 几乎必然满足：
1. 语义操作完全相同（写入相同的逻辑目标，如"将像素数据写入 VRAM tile 缓冲区"）
2. 仅在位深/格式/渲染路径上不同（4bpp read-modify-write nibble vs 8bpp direct byte write）
3. 若其中一个已命名，另一个的名称可通过替换位深 qualifier 直接推导

**Why**: 两个具体函数地址的复现：

- 0x080f1440 (`blit_glyph_row_to_buffer` 的 4bpp 变体)，2026-05-02：caller `font_jp_080f21e8` 在 `0x080f2930-0x080f2958` 和 `0x080f2644-0x080f266c` 两段代码中对称测试 `[0x02006ed0+0x15] & 0x10`（bit4），为 0 调 8bpp 变体，为 1 调 4bpp 变体；初次登记 pool 条目
- 0x080f1070 (`blit_glyph_col_to_buffer`)，2026-05-02：函数体内 `[0x02006ed0+0x15] & 0x08`（bit3）实现相同的 4bpp/8bpp 内部分支；proposal 明确标注"与 blit_glyph_row_to_buffer (0x080f0f70) 结构完全对称，唯一差异为迭代方向和循环次数"；pool 条目复现，晋升为本 feedback

**How to apply**:
- **executor**: 分析函数时，若发现函数体内部含 `ldrb [ctx+offset]; ands #bit_mask; bne/beq` 的模式标志位分支，立即在 proposal"置信度证据"中将其列为 L6 兄弟对称证据，并从 PROGRESS.md 或已命名函数列表中查找已命名对称体，用以直接推导当前函数名和置信度
- **reviewer**: caller 内或函数体内出现"单 flag_bit 对称分支"且 executor 已在置信度证据中明确列出对称 callee 的情况下，R7（caller 锚定）和 R8（置信度诚实）均可满分；若 executor 未提及此对称关系而审阅者在 caller 汇编中能看到，可要求补充
- **fixer**: 若 proposal 的名称 qualifier 未能反映对称体关系（例如仅用 `_variant_a`），修正为与对称 callee 一致的命名体系（`_row_` vs `_col_`，或 `_4bpp` vs 无修饰词）

**First observed**: scope=0x080f1440, date=2026-05-02
**Re-confirmed**: scope=0x080f1070, date=2026-05-02
**Re-confirmed (3rd)**: scope=0x080f1180, date=2026-05-02 — caller `render_glyph_jp_single_layer (0x080f19a4)` 在 LAB_080f1aac 内以 sp+0x8 标志位 (`cmp r3,#0x0; beq → blit_glyph_row_to_buffer; bl → blit_glyph_row_colored`) 分派；feedback 直接触发且工作正常（one-shot PASSED，proposal 在 R8 置信度证据中明确引用本规则）
