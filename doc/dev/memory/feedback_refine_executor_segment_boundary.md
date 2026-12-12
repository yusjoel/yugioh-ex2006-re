---
name: feedback-refine-executor-segment-boundary
description: "refine-executor 易越 Seg 边界拉入下一段函数/数据块; reviewer C1 须逐槽地址裁定 [start,end)"
metadata: 
  node_type: memory
  type: feedback
  originSessionId: a1bdfce6-ecb8-45e5-9ffb-12dd9926ac0e
---

Seg-8 踩坑 (2026-06-07, commit 591314c): refine-executor 把 Seg-8 [0x19a58,0x1a794) 写成了
**Seg-8+Seg-9 混合 proposal** —— 纳入了 36 个 ≥0x1a794 的 Seg-9 项 (4 EQ + 18 RENAME + 7+3 REF +
2 ROM_INCBIN block + 1 disasm + 1 carve label), 即使它自己的函数表正确标了 0x1a794 = Seg-9 起点。

**Why**: executor 测绘时倾向按"功能簇"(banlist password) 自然延伸到下一段, 或全文件扫 incbin 块时把
段外块也纳入。违反 Hard Rule 1 (严格地址序, 不越界)。越界 carve 还会引入错误覆盖 (Seg-9-only label
混进 host incbin split 改变覆盖等式)。

**How to apply**:
1. **executor**: 强制 scope = [seg_start, seg_end); 任何槽地址 / ROM_INCBIN 块地址 / 引用代码地址
   ≥ seg_end → 不纳入, 留下一段。carve target 只在**引用代码地址 < seg_end** 时本段 carve
   (远端 ROM data 地址本身可 ≥, 看谁引用它)。
2. **reviewer C1 (边界) 必做**: 逐 EQ/REF/RENAME/carve/disasm/§5.1 项核地址, 越界全列"移除清单";
   移除 Seg-9-only carve label 后**重算 host incbin 覆盖等式** (gap 合并回单一 span)。Seg-8 reviewer
   靠此抓出 36 项 + host2 bg2 size 0x1E→0x20 (差 2B 会破 byte-identical)。
3. **越界预析可复用**: 被裁的 Seg-9 项在下段 executor 可直接复用 (省重析), driver 在 refine-progress
   "下一任务"备注列出。
参见 [[feedback-refine-loop-continuous]] [[carve-eq-label-collision]]。
