# 细化总进度

更新时间：2026-12-26。本文件只维护进度和续接入口；逐段计划、评审与验收见各模块文档。

## 一、当前状态与下一任务

- **主序进度**：00–24 共 **25/25 个模块**已完成主序。F05 仍有 1 项历史正引用补漏。
- **最近验收模块**：`asm/24_libc_runtime.s`，`[0x08110dc8, 0x084c7638)`，已完成 **16/16 段**。
- **最近完成**：[F24-Seg-11f](refine/F24-Seg-11f.review.md) 已验收。定型声音查表、ADPCM 参数与 Timer0 续表。
- **下一任务**：按 [历史正引用补漏](refine/backlog.md) 处理 F05-Seg-4b 的 `[0x0804becc, 0x0804bf20)`（84 B）。
- **模块记录**：[F24 进度与路线图](refine/24_libc_runtime.md)。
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
| `19_pack_eligibility_anim.s` | 10/10 | [模块记录](refine/19_pack_eligibility_anim.md) |
| `20_anim_jp_tileblit.s` | 10/10 | [模块记录](refine/20_anim_jp_tileblit.md) |
| `21_font_title_scene.s` | 10/10 | [模块记录](refine/21_font_title_scene.md) |
| `22_cardlist_scene.s` | 10/10 | [模块记录](refine/22_cardlist_scene.md) |
| `23_sound_cardlist_libc.s` | 10/10 | [模块记录](refine/23_sound_cardlist_libc.md) |
| `24_libc_runtime.s` | 16/16 | [模块记录](refine/24_libc_runtime.md) |

## 三、推进顺序

每段验收后单独提交，再从表中的下一任务按地址推进。主序全部完成后，按 [历史补漏与语义待证](refine/backlog.md) 继续核对。

方法见 [refine-loop](methodology/refine-loop.md) 和 [Ghidra 脚本规范](methodology/ghidra-scripting.md)；模块边界以 `tools/asm-regen/split_manifest.tsv` 为准。总表每个模块保留一行，不追加历史日志、重试过程、运行计数或输出哈希；这些内容记录在模块与段文档中。
