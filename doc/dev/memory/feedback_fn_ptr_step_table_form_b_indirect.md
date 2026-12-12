---
name: fn-ptr-step-table-form-b-indirect-callgraph-indeg-0-step-table-r7-form-b
description: 当函数 callgraph indeg=0 但出现在 ROM fn-ptr step-table 条目中时，该函数仍属 form(b)，引用 step-table dispatcher hub 及表地址作为间接调用方，不得写 form(c) 死代码结论。
metadata: 
  node_type: memory
  type: feedback
  originSessionId: f35abd73-33b3-40ea-b50d-320727cda4cd
---

## 规则正文

函数 R7 的 form(c) ("dead code / runtime fn-ptr not visible") 结论仅适用于以下情况：
1. callgraph indeg=0（无 bl 直接调用方）
2. `.word 0x<ADDR+1>` fn-ptr grep 返回 0 hits（无函数指针表槽位）

如果 callgraph indeg=0 **但** asm 中存在 step-table 引用（即某个已命名的 dispatch_*_by_table 函数的跳转表中存在 `.word 0x<ADDR+1>` 条目），则该函数是 **form(b)**，间接调用方为该 dispatcher hub，引用机制为 step-table（ROM 地址 0x09eXXXXX 等）。

### 正确的 form(b) 写法（step-table 间接分派场景）

```
R7 caller: form(b) — indeg=0 in Ghidra callgraph (no direct bl callers).
  Reachable via fn-ptr step-table at ROM 0x<TABLE_ADDR>.
  Table dispatcher: dispatch_<scope>_step_by_table (<dispatcher_addr>)
  grep `.word 0x<ADDR+1>` in asm/all.s → 1 hit at step-table slot [N].
  Function is NOT dead code; it is a step-handler called via table dispatch.
```

### 区别于其他 form(c) Sub-types

| Sub-type | 条件 | 处理 |
|----------|------|------|
| A (无引用) | indeg=0 + fn-ptr grep 0 hits | form(c) dead-code |
| B (fn-ptr 表槽) | indeg=0 + fn-ptr grep 1+ hits (generic fn-ptr assignment) | form(c) Sub-type B (fn-ptr slot, no direct caller) |
| **Step-table** | indeg=0 + step-table entry (dispatcher hub 已命名) | **form(b)** citing dispatcher hub |

Sub-type B (generic fn-ptr 赋值) 与 step-table 的关键差异：step-table 场景下有一个 **已命名的 dispatcher hub 函数**（如 `dispatch_game_text_scene_step_by_table`），该 hub 是实际的语义调用方，R7 应将 hub 列为 caller；Sub-type B 场景缺少此命名 hub，只有一个数据表槽位。

### 识别指纹

在 asm/all.s 中，step-table entry 通常以注释形式出现，形如：
```
.word 0x<ADDR+1>    @ 或 step_table[N] 注释
```
或通过 Ghidra 分析视图中 `dispatch_*_by_table` 函数的 tbl/ldr-from-table 读取序列能追溯到该函数地址。

## Why

两批次独立复现，两者 dispatcher hub 和 table 地址不同，确认此为通用模式：

- **batch#203** (2026-06-02): scope=0x080fdd3c + 0x080fb350 + 0x080fda04 — title_ex/puzzle scene step handlers; step-table at ROM 0x09e5fd84, dispatcher hub `dispatch_game_text_scene_step_by_table`; callgraph indeg=0 by direct-bl grep; executor correctly identified this via asm step-table comment scan and wrote form(b) (POSITIVE — no failure).
- **batch#205** (2026-06-02): scope=0x0801fec0 — scattered banlist/name-input region; step-table dispatch at ROM 0x080e1c88 (jump table); callgraph indeg=0 by direct-bl grep; executor correctly classified as form(c) Sub-type B (called via ROM fn-ptr dispatch table 0x080e1c88) — this represents the same indirect-dispatch-table pattern as batch#203 (2nd independent batch occurrence → promotion threshold met).

## How to apply

- executor: Phase 1 前置检查 — 若 callgraph indeg=0 且 asm 注释或 grep 显示 `.word 0x<ADDR+1>` 命中于 step-table（dispatcher hub 已命名），写 form(b) 引用该 dispatcher hub + table ROM 地址；不写 form(c) dead-code 结论。若命中于 generic fn-ptr 表（无已命名 dispatcher hub）→ form(c) Sub-type B。
- reviewer: 见 indeg=0 + form(c) 结论时，若函数名称或 asm 上下文暗示该函数是场景/菜单/状态机的 step-handler（命名含 `init_`/`tick_`/`cleanup_` + 场景名），需核查是否存在 step-table 引用；若有命名 dispatcher hub → form(b) 评分；若写 form(c) dead-code → R7=0 要求补充。
- fixer: 执行 `grep -r "$(printf '\x%02x\x%02x\x%02x\x%02x' ...)` 搜索 ADDR+1；若在 step-table 数据中找到 → 确认 dispatcher hub 名称 → 重写为 form(b)。

**First observed**: scope=0x080fdd3c+0x080fb350+0x080fda04 (batch#203, title_ex/puzzle scene step handlers), date=2026-06-02
**Re-confirmed**: scope=0x0801fec0 (batch#205, banlist/name-input region via ROM dispatch table 0x080e1c88), date=2026-06-02

**NEW FAILURE FLAVOR — simultaneous Sub-type A + step-table assertion (batch#206)**: scope=0x08086cdc, date=2026-06-03. Executor did not just write the wrong sub-type — it asserted BOTH "dead code Sub-type A (indeg=0, no fn-ptr hits)" AND "step-table indirect dispatch via tick_pack_card_info_step at table 0x09e493e0" simultaneously, without resolving the contradiction. The table address was also omitted from the R7 section. Fix: resolved to consistent form(c) Sub-type B citing dispatcher hub (tick_pack_card_info_step) + table 0x09e493e0.

**Sub-rule for simultaneous-classification**: when a step-table entry exists, Sub-type A (dead code) is definitively FALSE — a step-table slot IS a fn-ptr reference (grep `.word 0x<ADDR+1>` returns ≥1 hit). Executor must NEVER assert both "dead code" and "step-table dispatch" for the same function; the presence of a step-table entry immediately rules out dead-code status. Resolution order: (1) check for step-table entry → if found, it is Sub-type B (generic fn-ptr) or form(b) (named dispatcher hub), NOT Sub-type A; (2) only if NO step-table entry AND NO other fn-ptr reference does Sub-type A apply. The two classifications are mutually exclusive by definition.
