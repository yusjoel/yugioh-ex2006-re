# 函数命名进度

更新时间：2026-12-09。本文件保留命名状态及未证语义；逐函数证据在本目录，不在这里追加批次日志。

## 当前状态

- 原 analysis-loop 的 Phase 1–12、batch 1–217 已完成当时 4,641 个函数的命名（2026-06-03）。该历史范围不代表今天的全 ROM 函数集合。
- 最近已验收的工程库存（2026-12-09）：5,417 个 Function，已命名 5,327、自动名 90。当前 CSV 为 5,328 行，含 1 个历史 Label 入口例外，见 [CSV 规范](../naming-proposals-csv.md)。这些数字是最近库存快照，开始新任务前应重新只读导出核对。
- 后续主线是 [细化总进度](../refine-progress.md)，下一段 F19-Seg-9；本次只整理文档，没有启动分析或细化任务。
- **下一步**：按用户指定范围进入命名或细化流程。新命名批次应从当前调用图重新选取，不重放已经完成的 ready_batches 历史队列。

## 记录索引

- `doc/dev/naming-proposals.csv`：当前命名登记。
- `<地址>.proposal.md` / `<地址>.md`：函数分析和最终评审；`0x` 前缀版本保留为历史证据。
- `<地址>.plate.txt`：`RenameFromCSV.py` 使用的 ASCII plate，继续保留。
- [observation_pool.md](../memory/observation_pool.md)：lesson-keeper 仍在使用的观察记录（2026-12-12 迁至 `doc/dev/memory/`）。

## BLOCKED 追踪

| SB 编号 | 日期 | 阻塞原因 | 解除前置条件 |
|---------|------|----------|-------------|
| SB-080fa4dc-1 | 2026-05-02 | r3 assert_type 枚举语义需 debug build 验证 (函数命名本身已 PASSED) | 找到 debug build 或匹配工程的 assert 宏定义 |
| SB-080f5e98-1 | 2026-05-02 | 条目 +5 / +1 的 bit mask 操作语义需 mGBA 在 scene_card_list 初始化时 dump gPrng+0x1bc 所指内存结构 (before/after) 确认 | mGBA 断点 FUN_080f5ef4 入口，dump [gPrng+0x1bc] before/after 各条目的 +5/+1 字节变化 |

> 格式: `SB-<ADDR>-<N> | <YYYY-MM-DD> | <阻塞原因> | <解除前置条件>`
