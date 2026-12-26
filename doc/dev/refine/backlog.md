# 细化历史补漏与语义待证

本表保存主序之外的补漏结果和未决语义事项。主序进度见 [总进度](../refine-progress.md)。按地址复核正引用补漏后，逐项核对语义跟进。

## 正引用补漏：0 项待办

| 范围 | 状态 | 现有证据 | 后续处理 |
|---|---|---|---|
| `[0x0804becc, 0x0804bf20)`，84 B | CLOSED | `0x0804d374`、`0x080b9e0a` 的 BL 目标已恢复为 `check_card_id_gains_spell_counter_on_spell_activation`。 | 33 条 Thumb 指令、4 个 CID 池项及 2 B 零填充已逐字节验证。见 [F05-Seg-4b 评审与验收](F05-Seg-4b.review.md) |

历史登记已在 [F05 §5.1](../p5-refine-05-equip-eligibility-a.md) 订正。该范围由两个实存调用者接通。

## 独立语义跟进

### SB-OAM：运行时 bit 13 语义

状态 CLOSED。实际跑通 Duel Puzzle、Limited Duel 和 Theme Duel 列表，在 OAM 提交前对首个 OBJ 做单变量对照，确认 attr0 bit 13 清零为 4bpp、置位为 8bpp。三个列表及决斗谜题预览的同帧像素复算均为 512/512。结论限于实测槽位与场景，历史静态诊断图的用途保留。见 [F19-Seg-8b 评审与验收](F19-Seg-8b.review.md)。

### R5-F18-PASSWORD-ENTRY-DDDD4-01

状态 OPEN。已记录调用链：Password 菜单 `0x0bcd` → `0x080dddd4` → `0x080ddd3c`（UI+2=2）→ `0x080ddd5c` → `0x09e495a8[2]=0x080e0fb9` → `0x09e495f4` 的 `0x080dfb51/0x080dfc19` → `0x080dfc18` → `0x080de3e8` 密码标题。

分别复核 `tick_pack_shop_entry_sequence`（DDDD4）和 `enter_pack_scene_from_shop`（DDD3C），不能据此把整个函数族判错。若批准更名，须同步当前 Ghidra、源码、CSV/plate、调用和表项，以及真实生产者 `tools/rom-export/export_main_menu.py` 和派生 `data/main-menu.s`；不用兼容别名掩盖旧名，也不恢复已退役的 registry 脚本。

正式记录见 [F18-Seg-10 proposal](F18-Seg-10.proposal.md) 与 [review](F18-Seg-10.review.md)。历史输出证据 `f18-seg10-historical-password-r5-followup-v1.json` 的 SHA256 为 `904541a14abfe8a6258ab0e38c17d6c9b9d68c129624269c22b683016398f2ab`；旧 output 已清理，该文件名只作追溯。本项不增减正引用补漏计数。

### F20：EE010 / EE15C 的旧名称

状态 CLOSED。F20-Seg-5 依据 BG 字符区写入、调色板偏移和 tilemap 消费，把 `0x080ee010` 订正为 `load_bg_tiles_palette_and_tilemap_4bpp`，把 `0x080ee15c` 订正为 `load_bg_tiles_palette_and_tilemap_8bpp`。已同步调用并通过整 ROM 逐字节验证。此项不增减正引用补漏计数。 [F20-Seg-5 评审](F20-Seg-5.review.md) · [原记录](F19-Seg-8.proposal.md)

### R5-F22-CROSS-MODULE-GLOBALS

状态 OPEN。F22 消费者证明下列现有全局名与用途不符，因定义或主要用户在已完成模块，F22 只在 EOL/plate 写明用途，未改名：`run_campaign_card_select_handler_10_proto_row`（`0x02001138`，`gCardListDisplayBuf` 的别名，F22 用作 0x118 B 当前卡组记录）、`gCampaignSpriteCtxBase`（`0x02001250`，卡组配方数组，每条 0x118 B）、`IWRAM_OBJ_SCRATCH_BUF`（`0x03000288`，IWRAM 卡组记录）、`gMenuTextTileBuffer`（`0x0202a2c0`，F22 用作禁卡表密码输入缓冲）。改名须同步 Ghidra、源码钉住、常量与所有模块。证据见 [F22-Seg-5](F22-Seg-5.proposal.md)、[F22-Seg-8](F22-Seg-8.proposal.md)。本项不计入正引用补漏数。

### F22→F23 跟进

状态 CLOSED。F23-Seg-1 订正 `0x0810796c` 与 `0x08107a48` 的名称、消息框选项语义及语言表说明。F23-Seg-2 和 Seg-4 分别订正 `0x08108b38`、`0x0810ad98` 的初始化 plate。F23-Seg-3 接通 `0x08109808/18/28` 的图标表标签。对 `0x08200000` 以上的目标仍以全 ROM word 扫描补齐 `ref_scan.py` 的索引覆盖。

### F23-Seg-1 跟进

状态 OPEN。`gPuzzleCursorState`（`0x02006c30`，`constants/ewram.inc`）实为卡表选项保存字节（`finish_card_list_page_and_save_options` 写入 `EWRAM_BASE+0x6c30`），与 F21 用法冲突，改名须跨模块同步。F23-Seg-4 已订正浮窗框 tile 函数 `0x0810a8e4` 和统计面板坐标函数 `0x0810a8d4`。

### F23-Seg-2 跟进

状态 OPEN。`gPrng+0x244` bit 2 的读取者仍待查。F23-Seg-3 已细化选项网格记录的 +2/+8/+9 字段及图标映射表。F23-Seg-4 将 `0x0810aeb4` 订正为 `finish_card_list_main_page_and_save_deck`。

### F23-Seg-3 跟进

状态 OPEN。图标表 0/1/3/4/5 与映射表 3/4/5 按编号命名，仍待消费者提供语义。F23-Seg-4 已订正 `0x0810a8e4` 并复用三个浮窗 tile 常量，确认 `gCardListView` +0x4e/+0x52/+0x54/+0x56/+0x58 对应图标计数、卡名总字节数、可见字节数、滚动偏移和计时字段。见 [F23-Seg-4 提案](F23-Seg-4.proposal.md)。

### F23-Seg-4 跟进

状态 OPEN。`gSoundEngineStatePtr`（`0x03000020`）由 F21 的调用者传给 `init_sound_engine_with_large_buf`，F23-Seg-4 确认写入值为 IWRAM 混音器 ARM 镜像地址 `gSoundMixerArmImage`。跨模块核对该符号的全部生产者与消费者后同步命名。见 [F23-Seg-4 提案](F23-Seg-4.proposal.md)。
