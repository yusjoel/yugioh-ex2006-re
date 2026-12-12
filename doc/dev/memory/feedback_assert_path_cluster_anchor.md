---
name: assert 路径串 `<dir>/<file>.c` 是模块簇命名锚
description: 当 assert 字符串为 `<dir>/<file>.c` 形式时，同文件内所有函数共享模块命名空间；先 grep 全 ROM 枚举同路径的所有引用函数
type: feedback
originSessionId: 88a4beba-8248-4a2b-b514-7a786b7dd45d
---
ROM 内遗留的 assert 字符串常以 `"<dir>/<file>.c"` 形式内联，例如 `"GL/GL_File.c"`、`"GL/PRH_Main.c"`。这类字符串是**跨函数的模块簇锚点**：凡引用同一路径串的函数，在 C 源码中均位于同一翻译单元，因此共享相同的模块命名空间和上下文（全局/静态变量、inline helper、assert 条件）。

**Why**: 两次独立命名均验证了此规律。`0x08014eb4` (scope) 中字符串 `"GL/GL_File.c"` 同时确认了 `fs_load` / `find_substr_offset` / `measure_str_bytelen` / `suppress_assert_report` 四函数的 GL 归属。`0x08016afc` 中字符串 `"GL/PRH_Main.c"` 直接定位函数为 PRH（禁止牌列表）模块，并通过第二条串 `"pDst->nameID"` 精确泄露结构体字段名，支撑了 `resolve_prhlist_entry_name_ptr` 命名。

**How to apply**:
- executor: 在 Phase 2 (Layer 4 字符串锚) 中，若发现 `"<dir>/<file>.c"` 形式的 assert 路径，立刻执行以下额外步骤：`Grep -a '<file>.c' asm/all.s` 找到所有引用该路径的函数地址，将其视为同一逻辑模块，从已命名的兄弟函数推断模块前缀和 plate 上下文，可直接提升置信度到 high。
- reviewer: R8 检查时，若函数含 `"<dir>/<file>.c"` assert 锚且 executor 未做跨函数模块簇枚举，视为 Layer 4 证据未充分展开，可按情节扣 R8；若 executor 已做枚举但漏了已命名兄弟函数，同样扣 R7（caller 锚定不完整）。
- fixer: 若 proposal 仅列出单个 assert 路径而未枚举同模块兄弟函数，在 fix 时补充 "同文件兄弟函数" 段到置信度证据，并确认 plate 首句包含具名 caller 或具名兄弟函数。

**First observed**: scope=0x08014eb4, date=2026-05-02
**Re-confirmed**: scope=0x08016afc, date=2026-05-02
