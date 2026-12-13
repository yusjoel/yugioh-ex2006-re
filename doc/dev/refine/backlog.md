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

### R5-F22-CROSS-MODULE-GLOBALS

状态 OPEN。F22 消费者证明下列现有全局名与用途不符，因定义或主要用户在已完成模块，F22 只在 EOL/plate 写明用途，未改名：`run_campaign_card_select_handler_10_proto_row`（`0x02001138`，`gCardListDisplayBuf` 的别名，F22 用作 0x118 B 当前卡组记录）、`gCampaignSpriteCtxBase`（`0x02001250`，卡组配方数组，每条 0x118 B）、`IWRAM_OBJ_SCRATCH_BUF`（`0x03000288`，IWRAM 卡组记录）、`gMenuTextTileBuffer`（`0x0202a2c0`，F22 用作禁卡表密码输入缓冲）。改名须同步 Ghidra、源码钉住、常量与所有模块。证据见 [F22-Seg-5](F22-Seg-5.proposal.md)、[F22-Seg-8](F22-Seg-8.proposal.md)。本项不计入正引用补漏数。

### F22→F23 跟进

状态 OPEN，随 F23 细化处理：`tick_card_stat_bonus_oam`（`0x0810796c`）绘制消息框选项标记、`calc_card_stat_bonus_by_type`（`0x08107a48`）计算消息框选项坐标，两者名称与 plate 有误（plate 中两张语言表写反、地址有误）；`0x0810ad98`、`0x08108b38` 的 plate 在 F22 改名后措辞失准；`0x08109808/18/28` 三槽可接 F22-Seg-3 新建的图标表标签。另：`tools/asm-regen/ref_scan.py` 只索引 0x08200000 以下的 word，0x09e… 目标需另跑全 ROM word 扫描。

### F23-Seg-1 跟进

状态 OPEN：`gPuzzleCursorState`（`0x02006c30`，`constants/ewram.inc`）实为卡表选项保存字节（`finish_card_list_page_and_save_options` 写入 `EWRAM_BASE+0x6c30`），与 F21 用法冲突，改名须跨模块同步；`copy_card_icon_tiles_to_vram`（F23-Seg-4）加载的是排序键浮窗边框 tile；`set_card_stats_sprite_position`（`0x0810a8d4`，F23-Seg-4）与 `set_card_list_panel_position` 功能相同。见 [F23-Seg-1 提案](F23-Seg-1.proposal.md)。

### F23-Seg-2 跟进

状态 OPEN：`0x0810aeb4 init_puzzle_card_list_display` 函数体为出口/保存序列，名称有误，于其所属 F23 段订正；选项网格记录 +2 半字、+8/+9 字节与 `0x09e60fc0` 表由 Seg-3 函数读取，留 Seg-3；`gPrng+0x244` bit 2 的读取者未找到。见 [F23-Seg-2 提案](F23-Seg-2.proposal.md)。

### F23-Seg-3 跟进

状态 OPEN：Seg-4 `copy_card_icon_tiles_to_vram`（`0x0810a8e4`）与 `build_card_list_popup_frame_obj_tiles` 逐条指令相同，名称有误，可复用三个浮窗 tile 常量；`gCardListView` +0x4e/+0x52/+0x54/+0x56/+0x58 在 Seg-4 写入，待该段确认；图标表 0/1/3/4/5 与映射表 3/4/5 暂按编号命名。见 [F23-Seg-3 提案](F23-Seg-3.proposal.md)。
