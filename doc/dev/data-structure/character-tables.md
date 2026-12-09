# 最终字符表

以下四份 JSON 是人工校对后的权威输入，保留在原路径，不合并、不重新生成：

| 文件 | 用途 |
|---|---|
| `tools/jp-decode/codetable.json` | 日文文本解码使用的码表 |
| `tools/card-desc/char_to_idx.json` | 卡牌描述编码使用的字符映射 |
| `tools/card-names/char_to_idx.json` | 卡牌名编码使用的字符映射 |
| `tools/game-strings/char_to_idx.json` | 游戏界面文本编码使用的字符映射 |

统一导出与文本编解码流程只读取这些最终结果。缺失时从已确认的 Git 版本恢复，不通过脚本重建；OCR 结果、卡名参考 CSV 和历史自动推测仅是当时建表参考，不是当前输入，也不能覆盖人工校对结果。

`tools/xx_codec.py` 是早期 XX 字段研究的局部解码辅助，保留了不完整的映射；它不代表上述最终字符表的覆盖率。CP1252 字符串的 GAS 写法见 [cp1252-strings-in-gas](../cp1252-strings-in-gas.md)。
