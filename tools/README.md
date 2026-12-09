# 工具入口与保留范围

## 正式导出、构建与验证

| 入口 | 用途 |
|---|---|
| `rom-export/export_all.py` | 从原始 ROM 执行全部 44 步资源导出及文本编解码闭环 |
| `rom-export/verify_against_temp.py` | 按完整基线清单比较五个导出目录；由根目录的 clean-all/build-all 配合使用 |
| `asm-regen/ghidra-export-range.bat`、`asm-regen/inject_modes.py`、`asm-regen/split_all_s.py` | Ghidra listing 导出、GAS 规范化及模块拆分 |
| `ghidra-labeling/ExportRomLabelsToInc.py`、`asm-regen/verify_rom_labels.py` | ROM 标签候选导出，以及构建、逐字节验证通过后的正式常量更新 |
| `rom-export/export_assert_strings.py` | 独立的断言字符串分析、标注和 carve 辅助入口 |
| `fs-decompress.py`、`xx_codec.py` | 通用资源解压与文本编码辅助 |

`rom-export/` 中的单项导出器与共享库、文本编解码器、指针表和 remap 生成器均保留。

## 最终字符表

以下四份人工校对结果是权威输入，路径保持不变：

- `jp-decode/codetable.json`
- `card-desc/char_to_idx.json`
- `card-names/char_to_idx.json`
- `game-strings/char_to_idx.json`

构建和导出只读取最终字符表。历史 OCR、候选字符推测、自动修正和建表脚本已经删除；缺表时恢复已确认版本，不从 ROM、OCR 或参考 CSV 重建。

`card-desc/check_idx_context.py` 等只读诊断工具继续保留，供定位字符使用位置。

## Ghidra 库存与落地记录

- 库存与注释：`ExportFunctionInventory.py`、`ExportComments.py`、`ExportFunctionCallGraph.py`、`ExportFunctionLabelRefs.py`。
- 当前命名落地：`RenameFromCSV.py`；同步库存：`ad-hoc/sync_ghidra_names_to_proposals.py`。
- 历史恢复登记：`RenameKnownFunctions.py`、`RenameBatch63.py`。前者的数据位于 `ghidra-labeling/registries/known_function_renames.json`，支持 `--check-data` 只校验加载。
- `Refine*`、`Disassemble*`、`Annotate*` 等历史落地脚本保存了标签、常量、引用、函数边界及注释的具体变更，是细化评审与当前符号来源的证据，因此保留。

部分历史落地脚本绑定当时的 `output/` 快照或输入哈希。恢复某段时须先核对这些前提；这些脚本不属于日常构建入口，也不应整批重放。

## 通用分析与调试

- `ad-hoc/` 保留调用图闭包、批次选择、模块标签、FID 匹配、库存同步和可重复使用的 ROM 检查工具；部分工具需先生成 Ghidra 库存或调用图缓存。
- `ad-hoc/read_card_image.py` 接受 GBA 地址，`ad-hoc/scan_region_3mb.py` 接受 ROM 范围，供继续定位未知资产。
- `mgba-scripts/` 保留调试环境的启动、等待与停止入口；专用 `arm-none-eabi-gdb.exe` 和本机配置继续保留。
- `gen_gba_io_inc.py` 保留硬件寄存器常量生成能力。

## 本次清理与历史追溯

2026-12-09 删除了 103 个已失去当前用途的脚本，以及 F03 测绘派生 JSON 和旧 OCR 忽略配置：

- 已完成的字符表构建、OCR 投票、固定疑点核对及预览脚本。
- 依赖旧现场快照的 SS1 图形扫描、布局试验及早期卡图/字体定位脚本；正式资源由统一导出入口负责。
- 写死阶段号、批次号、旧名称和旧 CSV 模式的生成或覆盖脚本。
- F03 固定分段测绘脚本，以及八个固定地址、无参数的 Ghidra 调试探针。

删除前版本在 Git 提交 `b5b4a349` 中可追溯。历史分析文档中的这些路径记录当时的操作，不再作为当前工具入口。

另删除旧卡牌枚举探针：它按固定 22 字节读取统计表，遗漏首条记录为 20 字节的特例；当前记录布局以正式导出器 `rom-export/export_card_data.py` 为准。
