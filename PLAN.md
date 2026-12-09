# 后续工作

本文件只列待办；细化进度和下一段以 [refine-progress](doc/dev/refine-progress.md) 为准。文档分类与维护规则见 [文档入口](doc/README.md)。

## 图形编辑

- T2.3：PNG → tiles/tilemap 的导入与 ROM 回写能力（`tools/import_gfx.py` 尚未实现）。

## 内嵌文件系统深化

现有导出、解压和构建入口已打通；以下研究项尚未在原计划中闭合，需要开始前核对当前实现。

| 优先级 | 范围 | 目标 |
|---|---|---|
| 🟡 | C1 title 画面 BG 合成 | **单文件已 OK**（bg0_E/J/P/j_tri 各自可见），但多文件合成（bg0 + bg1 + bg3 → 完整标题画面）未做；需建加载清单机制 |
| ⭐ | 其它 NNS 格式 spec + 渲染器 | 63 个 `.ncgr`/`.nclr`/`.ncer`/`.nanr`（OBJ sprite + 动画）未展开 |
| ⭐ | `.ydc` 语义解码（B1 第二阶段） | 解 3 种 4B key（`4f57443f`/`7f217741`/`39a7cf42`）含义、body `so_code*4\|qty` 编码验证、tail 字段用途（LV2_kaeru 等含非零数据）|
| ⭐ | `.ydc` loader 追溯 | 反编译定位 OCG/TCG flag 选 FID 的具体函数。**注意**：`fs_load` 已命名，可从 `grep "bl fs_load"` 19 处 XREF 反查各调用点 |
| — | FS 尾段 B 区 2 KB pointer table | 追 consumer 反推 C struct；覆盖率收益仅 ~0.006% |
| — | `NTBG.BGDT.flags` 字节 0 语义 | `0x00` vs `0x01` 变体功能待反向（palette variant 猜测未验证）|

---

## 资源与运行时研究

- [Coinflip](doc/dev/t-coinflip-research.md)：加载消费者、实际格式和尺寸语义仍需核实；现有 raw 分段不等于识别完成。
- [Theme Duel](doc/dev/t-theme-research.md)：补齐其他对手图形地址、尺寸及消费者。
- [Pack 动态观察](doc/analysis/pack-analysis/README.md)：DP 存储单位、价格表消费者及 SRAM 库存映射仍有待证项。
- XX 字段的运行时用途需追踪当前消费者；已有 [早期编码研究](doc/dev/xx-encoding-analysis.md) 和 [最终字符表](doc/dev/data-structure/character-tables.md)，不得重走建表流程。
- [大块资源测绘](doc/analysis/unstructured-regions-survey.md) 和 [HUD/UI 地址线索](doc/dev/ss1-rom-image-survey.md) 保留为定位参考，开始专项前核对当前导出与源码覆盖。
