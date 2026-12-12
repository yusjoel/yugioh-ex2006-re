---
name: analysis-loop autonomous mode (v2)
description: analysis-loop 全自动模式 — batch 推进, 失败自动记录跳过不停询问, byte-identical 失败自动回滚 + 整 batch 标 FAIL
type: feedback
originSessionId: 88a4beba-8248-4a2b-b514-7a786b7dd45d
---

analysis-loop 连续自动运行, **任何情况都不停下询问用户**。失败走"记录 + 跳过"路径, 后续 batch 自动避开。

## 默认行为

1. **batch 模式默认** (N=15, 用 `pick_batch.py --max <N>`): 单次 4-agent loop 处理 N 个函数, 单 Ghidra session + 单 build + 单 sha1 verify
2. **PASSED → 自动 commit**: 格式 `feat(naming): <names list>` 含 byte-identical sha1 + PROGRESS 增量
3. **commit 后立即调起下一 batch** (重新跑 `pick_batch.py`, 拿新 batch.json)
4. **杂项修复** (skill 漂移 / observation_pool / agent.md 回灌) 与本 batch 命名打包进同一 commit

## 失败处理 (不停下询问)

四种失败类型, fixer 自动走对应路径:

| 失败类型 | 触发条件 | 回滚动作 | 标记 |
|---------|---------|---------|------|
| **BUILD_FAIL** | byte-identical sha1 不一致 | `cp -r .rep.bak <rep>; git checkout -- asm/all.s tools/ghidra-labeling/RenameKnownFunctions.py doc/dev/naming-proposals.csv` | 整 batch N 个函数全标 FAIL |
| **MAX_ITER** | reviewer 第 3 轮仍 NEEDS_FIX | 不写 Ghidra; 提案保留 | 该函数标 FAIL, batch 其他正常落地 |
| **AGENT_HELP** | 任一 sub-agent 主动求助 | 不写 Ghidra; 提案保留 | 该函数标 FAIL, batch 其他正常落地 |
| **UNNAMABLE** | proposal 含零容忍词 / P0 修复后仍触发 | 不写 Ghidra | 该函数标 FAIL, batch 其他正常落地 |

每次失败必须:
1. 在 `doc/dev/eval/PROGRESS.md` "失败追踪" 段追加 `0x<ADDR> | <YYYY-MM-DD> | <REASON> | <一句 why>`
2. 函数列表对应行 `分析后` 列填 `⚠ FAIL (<REASON>)`
3. proposal/eval 文件保留 (供 lesson-keeper 抽教训)
4. 继续推进下一 batch

**`pick_batch.py` 自动 cascade SKIP**: 任何函数其 callee 含失败 ADDR → 自动跳过 (R7 caller chain 无法满足, 强行命名会污染下游)。被 cascade SKIP 的函数不进入失败追踪 (它们只是暂时不可分析, 待人工解开失败函数后可重新入队)。

## BLOCKED 仍正常落地

BLOCKED 是 SB tracking 状态 (某个参数/字段语义需 runtime 验证), **函数命名本身有效**, 走正常落地 phase。不要把 BLOCKED 当失败处理。

只有 "无法命名" (UNNAMABLE) 才走失败路径。

## Why

用户 2026-05-02 明确指示:
- "后续都自动继续，不要询问我" (autonomous 模式)
- "不要停下询问，遇到问题记录到 PROGRESS 文档，处理的函数标注失败，之后跳过失败函数的 caller，继续下一批函数的分析" (失败 auto-skip)

loop 是 ~250 函数批量任务, 每函数 stop-and-ask 不可行。质量已由 4-agent 角色分离 + byte-identical 红线 + R1-R9 严格评分兜住。失败函数的少数错命会被 cascade SKIP 隔离, 不污染主流程。

## How to apply

- driver / fixer agent: 任何失败走"记录 + 跳过", 不输出"求助用户"或"等待确认"
- pick_batch.py: 已实现 cascade SKIP (`load_failed_addrs()` + callee filter)
- PROGRESS.md: "失败追踪" 段格式 `| 0x<ADDR> | YYYY-MM-DD | REASON | why |`, 含 5 种 reason: BUILD_FAIL / MAX_ITER / AGENT_HELP / UNNAMABLE
- commit message: batch commit 应注明本 batch 中失败函数 (如有) 及原因
