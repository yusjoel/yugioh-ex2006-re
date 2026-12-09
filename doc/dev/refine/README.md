# 细化文档

- [总进度](../refine-progress.md)：当前文件、下一任务和 25 模块状态。
- [独立待办](backlog.md)：正引用补漏及 OAM/R5 等未证语义。
- 00–13 模块记录位于上级目录的 `p5-refine-*.md`；14–19 模块记录位于本目录的 `NN_*.md`，保存路线图、完成结果和 §5.1 登记。
- `<Seg>.proposal.md` / `<Seg>.review.md`：正式计划及最终评审。
- `<Seg>.slots.md` / `<Seg>.plates.md`：正式计划的简洁表格附件，保留具体槽位与注释方案。

2026-12-09 清理了已完成段的 72 份原始 TSV 快照，以及 F13-Seg-7 作废的 implementation review v1–v9；最终 v10 与正式 proposal/review 保留。F12 历史残留已由 Historical-Closure 处理，不再保留未执行状态的旧登记。

被清理的历史附件和当时的文档版本可从 Git `c1052b66aeed` 读取。历史 proposal/review 中的 TSV、旧脚本、output 路径和哈希记录当时证据，不代表文件现在仍存在。新任务从当前源码和已保存工程建立新基线。

执行方法见 [refine-loop](../methodology/refine-loop.md) 和 [Ghidra 脚本规范](../methodology/ghidra-scripting.md)。总进度只更新状态，不追加每次运行的日志和哈希。
