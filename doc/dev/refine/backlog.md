# 细化历史补漏与语义待证

本表保存主序之外尚未关闭的事项。主序进度见 [总进度](../refine-progress.md)。主序全部完成后，先按地址闭合正引用补漏，再逐项复核语义跟进；不能因某模块已完成而自动关闭本表。

## 正引用补漏：1 项

| 范围 | 状态 | 现有证据 | 后续处理 |
|---|---|---|---|
| `[0x0804becc, 0x0804bf20)`，84 B | OPEN | `asm/05_equip_eligibility_a.s` 中仍为 `SUB_0804becc` / ROM_INCBIN；调用源为 `0x0804d374` 与 `0x080b9e0a` | 重新分类 F05-Seg-4b 的旧 §5.1 登记，按被引用块执行 carve/disasm 评审与验证 |

原始登记见 [F05 §5.1](../p5-refine-05-equip-eligibility-a.md)。该登记中的“零引用”是历史结论，已被后续实际调用推翻，不能继续按孤儿块处理。

## 独立语义跟进

### SB-OAM：运行时 bit 13 语义

状态 OPEN。静态 PNG、tile 格式和消费者分析不能证明实际运行时 OAM 合成中的 bit 13 行为。保留 F19 原有运行时未证边界，不把诊断图描述为实际屏幕。需专项动态证据后才能关闭，参考 [F19 完成记录](19_pack_eligibility_anim.md)。本项不计入正引用补漏数。

### R5-F18-PASSWORD-ENTRY-DDDD4-01

状态 OPEN。已记录调用链：Password 菜单 `0x0bcd` → `0x080dddd4` → `0x080ddd3c`（UI+2=2）→ `0x080ddd5c` → `0x09e495a8[2]=0x080e0fb9` → `0x09e495f4` 的 `0x080dfb51/0x080dfc19` → `0x080dfc18` → `0x080de3e8` 密码标题。

分别复核 `tick_pack_shop_entry_sequence`（DDDD4）和 `enter_pack_scene_from_shop`（DDD3C），不能据此把整个函数族判错。若批准更名，须同步当前 Ghidra、源码、CSV/plate、调用和表项，以及真实生产者 `tools/rom-export/export_main_menu.py` 和派生 `data/main-menu.s`；不用兼容别名掩盖旧名，也不恢复已退役的 registry 脚本。

正式记录见 [F18-Seg-10 proposal](F18-Seg-10.proposal.md) 与 [review](F18-Seg-10.review.md)。历史输出证据 `f18-seg10-historical-password-r5-followup-v1.json` 的 SHA256 为 `904541a14abfe8a6258ab0e38c17d6c9b9d68c129624269c22b683016398f2ab`；旧 output 已清理，该文件名只作追溯。本项不增减正引用补漏计数。

### F20：EE010 / EE15C 的旧名称

状态 CLOSED。F20-Seg-5 依据 BG 字符区写入、调色板偏移和 tilemap 消费，把 `0x080ee010` 订正为 `load_bg_tiles_palette_and_tilemap_4bpp`，把 `0x080ee15c` 订正为 `load_bg_tiles_palette_and_tilemap_8bpp`。已同步调用并通过整 ROM 逐字节验证。此项不增减正引用补漏计数。 [F20-Seg-5 评审](F20-Seg-5.review.md) · [原记录](F19-Seg-8.proposal.md)
