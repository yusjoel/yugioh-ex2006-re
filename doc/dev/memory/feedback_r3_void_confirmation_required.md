---
name: R3 void 确认强制要求 — 不得默认写"待 runtime 验证"
description: 当 executor 无法从 callee 内部确定参数语义时, 必须首先检查函数入口前 5 条指令是否立即覆盖 r0-r3; 若第一条有效指令就覆盖某寄存器, 该寄存器不是调用方输入; 若整个函数体无读 rN 且 rN 在入口被立即覆盖或从未被读, 则参数为 void — 禁止写"待 runtime 验证"占位符。
type: feedback
originSessionId: 27279668-4298-4028-8cf8-003e76f8374d
---
## 问题描述

函数签名分析时, executor 在无法立即确定某寄存器语义时, 默认写成:

```
- r0: (unknown, 待 runtime 验证)
```

这是不合规的。`待 runtime 验证` 是零信息占位符, reviewer 见到即扣 R3 到 0。

## 静态确认 void 的方法 (优先级由高到低)

1. **入口覆盖法** (最快): 读函数体前 5 条指令。若第一条指令就将 rX 赋为另一值 (如 `movs r0, #0` / `ldr r0, [pc, #N]` / `adds r0, r1, #0`), 则调用方的 rX 在入口即被丢弃 — rX 不是独立参数, 标为已覆盖即可, 不标 unknown。

2. **无读法**: 从函数入口到第一个 `bl` / `bx lr` 的整个路径, 若某寄存器 rX 从未被读取 (只被写), 则 rX 不是调用方输入 — void。

3. **caller 追踪法**: 若函数体内 rX 确实被读, 但类型不明 — 读调用方在 `bl <addr>` 前 5-10 条指令, 确定参数类型与来源。(见 `feedback_caller_traced_param_type.md`)

## 参数签名书写规则

| 情形 | 正确写法 |
|------|---------|
| rX 在入口被 movs/ldr/adds 等立即覆盖 | 不列为参数; 行级注释说明"入口覆盖, 非调用方输入" |
| rX 整个函数体未被读 | 参数列 `r0: void (未使用)` 或直接省略 |
| rX 被读但语义不明 | 必须追 caller — 见 `feedback_caller_traced_param_type.md` |
| rX 类型明确 | 正常写 `type semantic_name [range]` |

**禁止**: `(unknown, 待 runtime 验证)`, `unknown`, `undefined`, `待确认`, `runtime 验证` 等任何占位符语言。

## Why

batch #10 共 15 个函数, 11 个函数因写 `(unknown, 待 runtime 验证)` 被扣 R3。统一修复方式: 读函数入口第一条指令是否覆盖该寄存器 — 若是, 直接确认 void, 无需 runtime。

受影响函数地址: 0x081081bc, 0x0810823c, 0x08107bdc, 0x080ff9e0, 0x08101764, 0x08101574, 0x080fefaa, 0x080fffc4, 0x0810796c, 0x08106ebc, 0x080ff8d0

**How to apply**:
- executor: Phase 3 写参数签名前, 先做"void 扫描": 读函数体前 5 条指令, 对每个 r0-r3 判断是否立即被覆盖或从未被读; 若是 → void, 无需追 caller; 若否且类型不明 → 追 caller (见 `feedback_caller_traced_param_type.md`); 最终任何参数行都不得含"待 runtime 验证"。
- reviewer: R3 段任何参数含 `runtime` / `unknown` / `待验证` → R3 = 0, 退回要求 void 扫描 + caller 追踪。
- fixer: 读函数体前 5 条指令, 若发现入口覆盖 → 删除该参数行 + 补注释; 若确实是输入但类型不明 → 追 caller asm。

**First observed**: scope=batch-10-bulk (0x081081bc 等 11 函数), date=2026-05-02
**Re-confirmed**: scope=batch-10-bulk, date=2026-05-02 (11/15 函数同一批次)
