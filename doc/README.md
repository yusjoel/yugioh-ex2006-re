# 文档入口

## 当前工作

| 入口 | 内容 |
|---|---|
| [细化总进度](dev/refine-progress.md) | 25 模块状态、当前段和下一任务 |
| [细化待办](dev/refine/backlog.md) | 历史正引用补漏及未证语义 |
| [命名进度](dev/eval/PROGRESS.md) | 已完成命名范围、最近库存与未证参数 |
| [命名 CSV 说明](dev/naming-proposals-csv.md) | 当前命名登记及同步约定 |
| [后续工作](../PLAN.md) | 图形编辑、FS 与运行时研究待办 |

## 长期参考

- `dev/data-structure/`：已确认的数据布局；[最终字符表](dev/data-structure/character-tables.md) 只读使用，不通过 OCR/参考 CSV 重建。
- `dev/methodology/`：资产定位、构建、命名、细化、符号化和 [Ghidra 脚本规范](dev/methodology/ghidra-scripting.md)。
- `dev/tools/`：mGBA/GDB 的当前使用说明。
- `analysis/`：具有地址、现象或失败路径价值的调研记录；包括 [Pack 七状态与截图](analysis/pack-analysis/README.md) 和 [大块资源测绘](analysis/unstructured-regions-survey.md)。历史记录中的覆盖率和下一步仅代表当时状态。
- `um06-*`：外部表格转存。`um06-deck-modification-tool/data.md` 是现有导出工具读取的数据，不属于可随意删除的草稿。
- [refine 文档说明](dev/refine/README.md) 与 [eval 文档说明](dev/eval/README.md)：正式计划、评审、plate 及附件的保存范围。

## 维护约定

总进度只更新状态和下一任务；模块记录保存各段验收结果，proposal/review 保存具体分析。不要把一次运行的日志、完整 Program DTO、重试过程或大规模 before/after 表格持续追加到进度文档。

已清理旧 OCR 建表方法、早期命名表、临时清理报告、作废评审和已完成队列/原始 TSV 快照。旧文件及历史附件可从 Git `c1052b66aeed` 读取；旧 output 快照可能已被清理，不保证可以重放。不要为保留被删内容再创建一份完整历史进度副本。
