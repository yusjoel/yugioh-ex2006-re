---
name: render 族函数 qualifier 优先区分"输入模态"而非实现细节
description: 当同一 caller 下存在多个 render 变体时，qualifier 应优先区分"输入模态"（_indexed / _jp / _charcoded），其次区分"输出格式"（_4bpp / _8bpp），最后区分"层数"（_dual_layer / _single_layer）；形成可按语义选择的正交矩阵
type: feedback
originSessionId: 88a4beba-8248-4a2b-b514-7a786b7dd45d
---
在同一个 caller 下存在多个"同功能、不同入参/格式"渲染变体时，qualifier 命名策略决定整个函数族是否可导航。正确的优先级：

1. **输入模态**（最高优先）: `_indexed`（预映射字形索引直传）vs `_jp`（char_code 经 `char_code_to_glyph_index` 转换）
2. **输出格式**: `_4bpp` vs `_8bpp`（省略则默认 8bpp，但若同族内两者都有则必须显式标注）
3. **层数**: `_dual_layer`（`str r0,[r4] + adds r4,#0x20` 双写）vs `_single_layer`（仅单写）

实战矩阵（`font_jp_080f21e8` 为 caller）：

| 输入模态 | 位深 | 层数 | 函数名 | 地址 |
|---------|------|------|--------|------|
| glyph_index | 4bpp | dual | `render_glyph_indexed_dual_layer` | 0x080f1720 |
| JP char_code | 4bpp | dual | `render_glyph_jp_4bpp_dual_layer` | 0x080f1440 |
| JP char_code | 8bpp | dual | `render_glyph_jp_dual_layer` | — |
| JP char_code | 8bpp | single | `render_glyph_jp_single_layer` | — |

当 4bpp 与 8bpp 变体共存时，8bpp 变体保留无位深 qualifier（因为 8bpp 是默认格式，4bpp 是特殊路径），4bpp 变体显式加 `_4bpp`。

**Why**: 两次命名循环中均遇到此族，qualifier 模式在两次中保持一致且互相印证。

- 0x080f1720 (`render_glyph_indexed_dual_layer`，2026-05-02）：发现 `_indexed` vs `_jp` 区分，`_dual_layer` 区分；添加首次 pool 观察
- 0x080f1440 (`render_glyph_jp_4bpp_dual_layer`，2026-05-02）：4bpp vs 8bpp 变体在同一 caller 内对称调度（`flag_bit=0 → 8bpp; flag_bit=1 → 4bpp`），4 变体矩阵完整闭合；pool 条目晋升为本 feedback

**How to apply**:
- **executor**: 分析 render 族函数时，先从 caller 调度代码中读取完整的兄弟变体列表（Grep callee 地址 + 已有命名），画出"输入模态 × 位深 × 层数"矩阵，再决定当前函数填哪个格子。矩阵缺格说明尚未命名的兄弟函数存在，可作为额外 L6 证据。
- **reviewer**: 若 executor 已识别出 render 族矩阵并在"置信度证据"中以兄弟函数配对形式展示，R7（caller 锚定）和 R8（置信度）均可满分；若仅命名而未展示矩阵，R8 可视情扣分（缺 L6 兄弟函数对称证据）。
- **fixer**: 若 proposal 的 qualifier 仅描述实现细节（如 `_with_color_multiply` / `_variant_b`），而同 caller 下已有命名兄弟函数用了"输入模态"qualifier，在 fix 时对齐到同一命名体系。

**First observed**: scope=0x080f1720, date=2026-05-02
**Re-confirmed**: scope=0x080f1440, date=2026-05-02
