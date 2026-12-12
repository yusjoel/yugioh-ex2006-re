# 函数命名记录

当前状态见 [PROGRESS](PROGRESS.md)，当前名字见上级 `naming-proposals.csv`。

- 地址命名的 proposal、最终 eval 和 ASCII plate 保留；plate 由 `RenameFromCSV.py` 读取，不能按“历史文件”整批删除。
- `observation_pool.md` 已于 2026-12-12 迁至 [`doc/dev/memory/`](../memory/observation_pool.md)，与 feedback 经验库放在一起。
- 原 Phase 1–12 已完成，10 份 `ready_batches*.json` 只记录旧调度集合，已清理；历史队列从 Git `c1052b66aeed` 追溯。新任务重新使用当前库存与调用图选择批次。
- 历史 eval 中的旧脚本与 output 路径是当时操作记录；不能据此假定临时产物仍在。
