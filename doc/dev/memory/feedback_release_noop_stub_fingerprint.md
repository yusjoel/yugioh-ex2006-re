---
name: release build no-op stub fingerprint (bx lr + high indeg)
description: 函数体仅 bx lr + indeg ≥ 5 + caller 来自页面状态机或 assert 路径 → release build no-op stub；命名族 suppress_*/return_void_*/discard_*；参数行为在 no-op 实现下静态不可验证
type: feedback
originSessionId: 88a4beba-8248-4a2b-b514-7a786b7dd45d
---
GBA release build 中存在两类常见 no-op stub，均可通过函数体 + indeg 组合指纹识别：

**类型 A — assert 消音器** (`suppress_assert_report`)：函数体仅 `bx lr`，indeg ≥ 30，所有 callsite 在条件失败分支传入 `(file_path_str, line_no, expr_str, severity)` 四参数。命名推荐 `suppress_*/discard_*/noop_assert_*`。参数枚举值在 no-op 实现下行为无差异，R3 应标注 "release build 下行为无差异 (均 no-op)" + 置信度 med。

**类型 B — 页面处理器占位** (`return_void_handler`)：函数体仅 `bx lr`，indeg ≥ 5，所有 caller 为页面状态机（读 gPrng+0x204 状态字分发 / init/tick/exit 槽位）。无参数，无返回值，命名推荐 `return_void_handler` / `noop_page_handler`。置信度可达 high（FID 层 1 唯一 + 层 6 多 caller 跨模块）。

两类的关键区分：类型 A 的 caller 传入 4 个字符串/整数参数（assert 四元组），类型 B 的 caller 传入 0 个参数；可通过调用位置的寄存器赋值数量区分。

**Why**: 两次独立复现：
- 0x080fa4dc (`suppress_assert_report`)：2026-05-02，indeg=137，所有 callsite 为 assert 条件失败分支，4 参数传入；首次识别类型 A
- 0x080fa4d4 (`return_void_handler`)：2026-05-02，indeg=9，9 个 caller 均为页面状态分发器（banlist/font_jp/name_input/settings/pass_input），0 参数；首次识别类型 B

**How to apply**:
- **executor**: 遇到 `bx lr`-only 函数，先 grep callsites 检查参数数量：4 参数 → 类型 A；0 参数 → 类型 B；其他参数数量 → 非标准 stub，需更深分析
- **reviewer**: 类型 B 函数无参数、无副作用，R3/R5 均应满分（"无参数"和"无副作用"均为合法答案）；R8 置信度 high 在层 1（FID 唯一）+ 层 6（多 caller 跨模块）下成立，不得要求 runtime 验证
- **executor**: 类型 A 的 r3 参数（severity enum）在 release no-op 下无可区分效果，置信度应降为 med，并在 R3 中注明"release build 下行为无差异"

**First observed**: scope=0x080fa4dc, date=2026-05-02
**Re-confirmed**: scope=0x080fa4d4, date=2026-05-02
**Re-confirmed**: scope=0x080fa4d8 (type B) + 0x080fa4cc (type B), date=2026-05-09 — batch #28; two more bx-lr-only stubs with 0-param callers from page state machines (suppress_display_output + return_void_noop), both first-shot PASSED confirming fingerprint reliability
**Re-confirmed**: scope=0x0801f3d4 (`return_void_noop_stub`, type B), date=2026-05-10 — batch #36; 1-instruction bx lr, 0-param callers from page state machines; first-shot PASSED; confirms fingerprint remains reliable for type B detection at 5th+ occurrence
