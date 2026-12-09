# 细化总进度

更新时间：2026-12-09。本文件只维护进度和续接入口；逐段计划、评审与验收见各模块文档。

## 一、当前状态与下一任务

- **主序进度**：00–18 共 19/25 个模块已完成主序；F05 另有 1 项历史正引用补漏，尚未闭合。
- **当前文件**：`asm/19_pack_eligibility_anim.s`，`[0x080df368, 0x080e90a0)`，已完成 **8/10 段**。
- **最近完成**：F19-Seg-8 已验收并提交 `11d924a0`；当前未执行新的细化任务。
- **下一任务**：**F19-Seg-9**，`[0x080e7188, 0x080e7e0c)`，3,204 B；13 个既有 Function、101 个 word、83 个数据自动名，无显式 raw 块，尚未开始。
- **随后**：F19-Seg-10，`[0x080e7e0c, 0x080e90a0)`；含 1 个未分类 raw 块、28 B。
- **活动文档**：[F19 进度与路线图](refine/19_pack_eligibility_anim.md)；F19 当前合计 171 Function、1,652 word、146 个数据自动名。
- **待办保留**：[历史补漏与语义待证](refine/backlog.md)。正引用补漏计数仍为 1；OAM、R5 命名及 F20 跟进独立登记。
- **最近 ROM 验证**：逐字节一致；SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。

## 二、25 个模块

| 模块 | 主序进度 | 详细记录 |
|---|---|---|
| `00_system_str_vija.s` | 10/10 | [模块记录](p5-refine-00-system-str-vija.md) |
| `01_vija_scene_text.s` | 10/10 | [模块记录](p5-refine-01-vija-scene-text.md) |
| `02_text_lp_fieldspell.s` | 10/10 | [模块记录](p5-refine-02-text-lp-fieldspell.md) |
| `03_equip_chain_hand.s` | 10/10 | [模块记录](p5-refine-03-equip-chain-hand.md) |
| `04_card_zone_sprite.s` | 10/10 | [模块记录](p5-refine-04-card-zone-sprite.md) |
| `05_equip_eligibility_a.s` | 10/10；历史补漏 1 项 | [模块记录](p5-refine-05-equip-eligibility-a.md) |
| `06_equip_eligibility_b.s` | 10/10 | [模块记录](p5-refine-06-equip-eligibility-b.md) |
| `07_equip_effect_chain.s` | 10/10 | [模块记录](p5-refine-07-equip-effect-chain.md) |
| `08_equip_oam_neodaed.s` | 10/10 | [模块记录](p5-refine-08-equip-oam-neodaed.md) |
| `09_equip_lp_display.s` | 10/10 | [模块记录](p5-refine-09-equip-lp-display.md) |
| `10_equip_effect_dispatch.s` | 10/10 | [模块记录](p5-refine-10-equip-effect-dispatch.md) |
| `11_effect_slot_puzzletext.s` | 10/10 | [模块记录](p5-refine-11-effect-slot-puzzletext.md) |
| `12_equip_activation_scan.s` | 10/10 | [模块记录](p5-refine-12-equip-activation-scan.md) |
| `13_equip_placement.s` | 10/10 | [模块记录](p5-refine-13-equip-placement.md) |
| `14_equip_ai_scoring.s` | 10/10 | [模块记录](refine/14_equip_ai_scoring.md) |
| `15_equip_target_summon_zoom.s` | 10/10 | [模块记录](refine/15_equip_target_summon_zoom.md) |
| `16_duelfield_zone.s` | 10/10 | [模块记录](refine/16_duelfield_zone.md) |
| `17_duelfield_pack_frame.s` | 10/10 | [模块记录](refine/17_duelfield_pack_frame.md) |
| `18_pack_card_info.s` | 10/10 | [模块记录](refine/18_pack_card_info.md) |
| `19_pack_eligibility_anim.s` | 8/10 | [模块记录](refine/19_pack_eligibility_anim.md) |
| `20_anim_jp_tileblit.s` | 未开始 | — |
| `21_font_title_scene.s` | 未开始 | — |
| `22_cardlist_scene.s` | 未开始 | — |
| `23_sound_cardlist_libc.s` | 未开始 | — |
| `24_libc_runtime.s` | 未开始 | — |

## 三、推进顺序

恢复后从 F19-Seg-9 按地址顺序继续；完成本模块后进入 F20 并先建立分段路线图。主序完成后再闭合历史补漏，不能以主序完成代替总目标完成。执行与提交范围遵循当前用户指令。

方法见 [refine-loop](methodology/refine-loop.md) 和 [Ghidra 脚本规范](methodology/ghidra-scripting.md)；模块边界以 `tools/asm-regen/split_manifest.tsv` 为准。总表每个模块保留一行，不追加历史日志、重试过程、运行计数或输出哈希；这些内容记录在模块与段文档中。
