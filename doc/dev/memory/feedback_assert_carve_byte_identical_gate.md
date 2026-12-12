---
name: assert-carve-byte-identical-gate
description: 断言串 carve / 字面量池符号化改动后必须 build 复验 byte-identical; _verify_carve 不覆盖 .word 符号解析
metadata: 
  node_type: memory
  type: feedback
  originSessionId: 53100c72-770b-4563-b9bc-b984b7148b35
---

assert-carve / 字符串 carve 类改动后，**必须跑 build + byte-identical 复验**，不能只信 `_verify_carve.py`。

**Why:** p5 batch-2 (2026-06-05) 重导出后发现 HEAD 自身就有 2 字节 byte-identical 回归 @0x0801a4f8（commit 7e770e1 断言串 carve 引入，潜伏未被发现）。根因：同前缀断言串靠**地址尾号后缀**去碰撞（base `assert_..._getanmsequencescoun` @0x09e3b434 vs `_670` @0x09e3c670），但 `AddAssertStringLabels.py` 把 0x09e3c670 的 Ghidra 符号遗留成**裸 base 名**（无 `_670`），与 base carve label 同名碰撞 → `resolve_word_symbol` 导出裸名 → GAS 解析到错误地址。`_verify_carve.py` 只验 carve 块字节 == ROM，**不覆盖 all.s 里 .word 的符号解析**，所以漏网；唯一防线是 build byte-identical。

**How to apply:** (1) 改 carve/符号化后立即 `build.bat` + `Get-FileHash` 对比 9689337d6aac1ce9699ab60aac73fc2cfdccad9b。(2) 同前缀 carve 串：确保 Ghidra 目标符号名 == carve label 名（带尾号后缀），AddAssertStringLabels 须用 assert_labels.csv 的 label 列（含后缀）。(3) 修复脚本范例 `tools/ghidra-labeling/FixAssert670Label.py`（1 符号补后缀）。(4) 二分 HEAD vs 工作树：byte-diff 在改动区外 → 先 build 纯 HEAD 排除 pre-existing。相关 [[milestone-rom-naming-100pct]]。
