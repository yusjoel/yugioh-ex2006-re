---
name: rename-function-ripple-checklist
description: p5 细化期函数改名的 ripple 处理清单：bl 自动更新但 plate 散文/CSV 需手动扫全 ROM
metadata: 
  node_type: memory
  type: feedback
  originSessionId: 53100c72-770b-4563-b9bc-b984b7148b35
---

p5 细化阶段给函数改名（Ghidra `fn.setName`）后，按此清单收尾，否则会残留旧名：

1. **`bl` 调用点** — 重导出（ghidra-export-range 全 ROM）自动更新，无需手改。
2. **plate 散文里的旧名** — 必须 `grep -rn "<旧名>" asm/*.s | grep "@" | grep -v "bl <旧名>"` 扫**全部模块**（旧名常被跨函数甚至跨模块的 caller plate 引用），逐条 setPlateComment 订正。本会话 b6 `gl_clear_frame_callbacks→reset_ig2d_load_counters` 命中 **5 个外部 caller plate**（含模块 21 @0x80fd2f0）。
3. **CSV 同步** — `ExportFunctionInventory.py` → `sync_ghidra_names_to_proposals.py`（会 warn 而非自动覆盖语义名）→ **手改 `doc/dev/naming-proposals.csv` 那一行**（name 列改新名，可顺便改 tags 子系统）。
4. **build + byte-identical 复验**（改名不改字节，但走完整 pipeline 确认）。

**Why:** 本会话 b2/b6 两次函数改名都涉及跨函数（甚至跨模块）的 plate 旧名引用；只靠 bl 自动更新会漏掉散文。sync 脚本对"语义名→新语义名"只 warn 不自动改，必须手改 CSV 那行。

**How to apply:** 改名脚本里就把外部 plate 的旧名替换一起写进去（PLATE_REPL），先 grep 全 ROM 列出所有 prose 命中点。关联 [[refine-finds-naming-phase-misnomers]]。
