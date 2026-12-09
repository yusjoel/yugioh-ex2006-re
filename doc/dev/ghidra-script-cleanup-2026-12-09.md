# Ghidra 历史脚本清理验收（2026-12-09）

## 清理结果

- 删除 463 个固定段、固定批次、一次性修复/标注脚本及旧登记数据 `registries/known_function_renames.json`，保留 24 个通用脚本和三份断言工具输入。
- 删除已跟踪的 `bash.exe.stackdump`（538 字节），增加 `*.stackdump` 忽略规则。
- 新增 [Ghidra 脚本编写与验收规范](methodology/ghidra-scripting.md)，集中保存模板和 API 检查项。专属执行脚本生成到 `output/ghidra-runs/<任务>/`，完成后可清理。
- 同步 README、AGENTS/CLAUDE、命名/细化技能、fixer 提示和当前方法论文档。旧 proposal/review 保留原始路径，历史脚本从 Git `14b9f5eb` 追溯。
- 通用驱动增加 `--read-only`、仓库相对/绝对脚本路径及退出码传递，从 `LOCAL.md` 读取 Ghidra 位置；仍兼容通用脚本 basename。

部分历史脚本依赖已删除、未入库的 output 控制器，不能保证从 Git 完整重放。当前 `.gpr/.rep` 和最近两份完整备份保存已确认状态；本次没有重放旧写入脚本。

## 验证

| 检查 | 结果 |
|---|---|
| Python 自动测试 | 24 项通过，含空格路径、只读标志、旧 basename、缺脚本拒绝、退出码 17 传递 |
| 技能与代理配置 | 四份技能通过 quick_validate；镜像正文仅保留环境路径差异；fixer TOML 解析通过 |
| 真实 Jython 编译 | 24 个保留脚本与 ExportRangeToGas，共 25 个；文档模板另外编译通过 |
| 模板与真实工程 | 对既有函数入口运行 check 通过；Program_writes=0 |
| 四项 Ghidra 导出 | 函数 5,417（已命名 5,327、自动名 90），注释 24,824，调用边 14,923，标签引用覆盖函数 3,729 |
| ROM 标签候选 | 3,979 项，与正式 rom_data.inc 字节完全一致；不覆盖正式文件 |
| 隔离资源导出 | 44/44 步实际执行；五目录 18,200 个文件的集合与全部字节均一致 |
| 隔离构建与整 ROM | fc /b、长度及内存字节比较通过；33,554,432 字节；SHA1 为 9689337d6aac1ce9699ab60aac73fc2cfdccad9b |
| 工程与备份 | 原工程和两份备份共 46 个文件的 SHA256 与清理前一致 |
| 资源与字符表 | 正式五目录、四份最终人工校对 JSON、原始 ROM 与清理前一致；未读取 OCR/参考卡名 CSV，未执行建表脚本 |
| 保留工具依赖 | 脚本集合与白名单一致，没有导入已删除模块的代码 |

五目录文件数：data 38、fs 238、fs-decompressed 78、graphics 17,826、text 20。本次验证脚本、日志、隔离副本和生成 ROM 均位于以下两个 output 目录；删除请求被自动审批拦截，尚未清理。

## 未能删除的缓存

旧缓存的删除已获用户明确授权，但删除工具在执行前被自动审批拒绝，只返回 `blocked by policy`，没有提供更具体原因。本次验证产物的删除也被同样拒绝。以下四个目录仍在原位置，需要用户手动删除：

- `C:\Users\yushj\.codex\tmp\yugioh-ex2006-re-cleanup-20261209-3movmg7k`
- `C:\Users\yushj\.codex\tmp\yugioh-tools-cleanup-20261209-sjp_bt7j`
- `E:\Workspace\yugioh-ex2006-re\output\ghidra-retirement-20261209`
- `E:\Workspace\yugioh-ex2006-re\output\verify-rom-labels-j90ln3lb`

这四个目录均非正式资源或 Ghidra 工程。下面是供用户在 PowerShell 中手动执行的固定路径清理代码；先检查全部目标，再执行删除，任何路径或重解析点异常都会终止：

```powershell
$ErrorActionPreference = 'Stop'
$targets = @(
    'C:\Users\yushj\.codex\tmp\yugioh-ex2006-re-cleanup-20261209-3movmg7k'
    'C:\Users\yushj\.codex\tmp\yugioh-tools-cleanup-20261209-sjp_bt7j'
    'E:\Workspace\yugioh-ex2006-re\output\ghidra-retirement-20261209'
    'E:\Workspace\yugioh-ex2006-re\output\verify-rom-labels-j90ln3lb'
)
$verified = @()
foreach ($target in $targets) {
    if (-not (Test-Path -LiteralPath $target)) { continue }
    $item = Get-Item -LiteralPath $target -Force
    if ($item.FullName -ne $target -or -not $item.PSIsContainer) {
        throw "Unexpected target: $target"
    }
    if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) {
        throw "Reparse target refused: $target"
    }
    if (@(Get-ChildItem -LiteralPath $target -Recurse -Force -Attributes ReparsePoint).Count) {
        throw "Nested reparse point refused: $target"
    }
    $verified += $item.FullName
}
foreach ($target in $verified) {
    Remove-Item -LiteralPath $target -Recurse -Force
}
$outputRoot = 'E:\Workspace\yugioh-ex2006-re\output'
if ((Test-Path -LiteralPath $outputRoot) -and
    @(Get-ChildItem -LiteralPath $outputRoot -Force).Count -eq 0) {
    Remove-Item -LiteralPath $outputRoot
}
```
