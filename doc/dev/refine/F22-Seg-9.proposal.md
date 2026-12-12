# Refine Proposal: F22-Seg-9  [0x08105784..0x081067e0)

模块 `asm/22_cardlist_scene.s`（L16473..L18654），4,188 B。执行脚本 `output/ghidra-runs/F22-Seg-9/plan.py`（写 `plan.json`）与 `carve.py`；只读检查 `check.log` 为 `[PASS] check slots=128 labels=14 renames=14 plates=16 Program_writes=0`（comment substitutions pending=11，见 §Rule 1）。carve 在临时副本上测试：两次运行（第二次输出 `already carved`），临时 rom.s 汇编链接后 SHA1 = `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`（`carve-test-sha1.txt`，diff 见 `carve-test.diff`）。

## 段测绘

- 函数入口 16 个（Ghidra 原生）：`08105784` check_card_index_in_format_range、`08105850` check_card_list_category_unlocked、`081058c8` build_palette_row_to_obj_pal_slot、`08105948` tick_scene_anim_counter_mod29、`08105964` query_card_list_slot_validity、`08105bfc` init_card_list_sprite_oam_and_bg、`08105d94` render_game_string_line_to_sprite_vram、`08105f34` render_card_type_text_row_to_sprite、`081060e4` render_text_dual_pass_with_shadow、`08106130` write_vram_bg_tilemap_card_list、`081061d0` render_banlist_card_row_text、`08106588` copy_card_frame_tile_row_to_vram、`081065c0` load_card_frame_tile_to_vram_slot_a、`081065fc` write_card_slot_oam_all_rows、`081066fc` load_card_frame_tile_to_vram_slot_b、`0810672c` write_card_cursor_oam_by_scroll。
- 池 word 150 个：128 个普通字面量（全部 `DAT_`/`PTR_` 自动名）+ 22 个跳表项（0x08105864 10 项、0x0810598c 6 项、0x08105fa8 6 项，均为 ANALYSIS switch；22 个跳表项逐项 pin 为 ANALYSIS caseD 标签，见 §跳表项 pin）。
- 原始块 1 个：`.byte 0x01, 0x20, 0x70, 0x47, 0x01, 0x20, 0x70, 0x47`（L18654，0x081067d8..0x081067e0，路线图 §5.2）。段内 `ROM_INCBIN` 为 0（`ref_scan --range` 输出 `blocks=0`）。未定义字节 58 = 25 个 `.zero 0x2` 对齐填充 50 B + 原始块 8 B。

## 数据块分类 (Rule 2/3)

```
$ python tools/asm-regen/ref_scan.py scan --module asm/22_cardlist_scene.s --range 0x08105784 0x081067e0
blocks=0 REFERENCED=0 NEEDS_REVIEW=0 ZERO=0
$ python tools/asm-regen/ref_scan.py scan --block 0x081067d8:8 --expect-zero
ZERO         0x81067d8 +0x8 : label=None
blocks=1 REFERENCED=0 NEEDS_REVIEW=0 ZERO=1        (exit=0)
```

| 块 | ref-scan (raw / THUMB\|1) | 判定 | 理由 |
|---|---|---|---|
| 0x081067d8 8 B | raw=0 thumb=0 | §5.1 | 解码为两个 `movs r0,#1; bx lr`（objdump 081067d8/081067dc），结构同已命名的 `return_one_*` 桩；独立全 ROM 扫描：块内 4 个 2 字节对齐地址的 raw 与 \|1 共 8 个 word 值命中 0，0x08000000..0x08400000 的 BL 目标落入本块 0 处，无标签按名引用；前一函数 0810672c 以 081067d0 `bx r1` 结束、081067d4 为其池 word，后一函数 081067e0 有完整序言 |

段外 ROM 数据（全 ROM 4 字节 word 扫描，0x09e2feb4..0x09e317b4 与 0x09e60560..0x09e60800 两区间全部命中）：

| 目标 | 来源 | 现状 | 处理 |
|---|---|---|---|
|09e60600|08105d0c、08105f00、08106244、081065b8、081065f0（本段）|`.incbin 0x1E60568, 0xC24` 内|carve：`card_list_kind_gfx_sets` 7 x 32 B（0x09e606e0 起被 08107758 等他段引用，不并入）|
|09e605e8|08106668（本段）|同上|carve：`card_list_row_cursor_sprite_groups` 2 x 12 B|
|09e60568 / 09e605a8|09e605f0 / 09e605fc（上表指针）|同上|carve：`card_list_row_cursor_parts_0/1`，各 8 部件 x 8 B，与 card_list_menu_item_lists（止于 0x09e60568）首尾相接|
|09e2feb4、09e304b4、09e30ab4、09e30db4|kind 记录 +0/+8（09e60600 起）|`.incbin 0x1E2FEB4, 0x1200`（原注“post-case9 未知格式”）|carve：4 段带标签 incbin，0x600+0x600+0x300+0x300 = 0x1200 恰好覆盖整块|
|09e31714、09e31734|kind 记录 +4|`.incbin 0x1E31714, 0x40`（原注“未知”）|carve：拆为两段 0x20 带标签 incbin|
|09e31754|08105908（本段）、kind 0 记录 +0xc|`graphics/bin/ui-misc/FUN081058c8_anim_pal_01E31754.bin`|在该 incbin 前加标签 `card_list_row_cursor_palette`|
|09e31774|kind 1..6 记录 +0xc|`.incbin 0x1E31774, 0x20`（原注“未知”）|加标签 `card_list_row_cursor_palette_list`|
|09e310b4 / 09e31794|08106720 / 08106728（本段）|两个 graphics/bin incbin|加标签 `card_list_scroll_arrow_tiles` / `card_list_scroll_arrow_palette`|
|09e32bec、09e34344、09e317b4 / 09e36e74、09e37690、09e37ea0、09e3859c、09e363bc|kind 记录 +0x10 / +0x14（BG 资源包）|`.incbin 0x1E317B4, 0x7F04` 内（该块注释称 SDK 调试串）|记录内保留原值 `.word 0x09e…`（同 `card_list_bg3_panels` 先例），不拆该块；见 §求助/备注|

扫描另见 0x09e2fef6（源 08258b98）、0x09e30000（08a78aa8、08ae29ec）、0x09e3037b（09f702e0）、0x09e30e35（081806a4）、0x09e311a8（08af6fdc）：源在远端数据区，值为奇地址或落在上述 tile 块内部非起点处，不计为引用。

## 关键结构证据 (R6)

- **card_list_menu_item_lists 复核（Seg-7 遗留，high）**：0x08105ca2..0x08105cfa 仅在 `gCardListState+0x18 == 0` 时执行，以记录 `+0`（r6 = 0x09e60558 + gCardListView+0x22 * 8，08105c18..08105c20）为循环上界，为每项映射 BG0 两行 24 个 tile（0x40 + n*48）；`render_card_list_menu_text` 08105e64..08105ee2 以同一计数循环，读记录 `+4` 半字数组项 ID，绘制 game string 0x69c + ID。game string 0x69c..0x6a4 依次为 Save Recipe、Read Recipe、Change Recipe Name、Empty Deck、Reset Deck、Edit Deck to fit Ltd Card Lst、Change Deck Name、Card name display settings、Card desc. display settings（`text/game-strings/en.txt` 经 game_str_id_remap_table 映射为行 755..763），与 Seg-8 菜单项分派（0..2 结果、3/4 消息、5 张数检查、6 改名）一致；语言非 0 的表缺项 7（仅日文的读音显示设置）。“菜单”语义确认，名称保留。
- **card_list_kind_gfx_sets（high）**：按 `gCardListState+0x18 * 0x20` 索引（08105c0c..08105c14 等 5 处），种类 0..6 共 7 条（0x09e606e0 为他段表起点）。字段用途：+0 由 copy_bytes_by_halfword 以 0x600 B 复制到 0x06000800 + 槽*0x600（081061f8..08106200、081065a2..081065a8、08105e7a..08105e84）；+4 复制 0x20 B 到 0x05000140（08105d6c..08105d74）；+8 经 tile_2d_row_copy(0x06016a80, +8, 12, 2)（081065ce..081065d6）；+0xc 复制到 0x05000360（081065da..081065e0）；+0x10/+0x18 为 4bpp 资源包与字符槽、+0x14/+0x1a 为 8bpp 资源包与字符槽（08105c24..08105c52）；+0x1c/+0x1e 取负写 BG2HOFS/BG2VOFS（08105c56..08105c68）。函数参数顺序取自 `copy_bytes_by_halfword`（`asm/21_font_title_scene.s:1755` plate：r0 目标、r1 源）与 `tile_2d_row_copy`（`asm/21_font_title_scene.s:7036`）；旧 plate 把源/目标写反。
- **BG0 布局（high）**：Seg-7 的 CARD_LIST_SCENE_INIT_BG0CNT = 字符块 0、屏幕块 28，故 0x0600e000 为 BG0 tilemap；标题 tile 2（0x06000040，tilemap 第 0..1 行，08105c74..08105ca0），行槽 tile 0x40（0x06000800），提示行 tile 0x1c0（0x06003800，tilemap 第 18..19 行，08105d2c..08105d62）。屏幕第 r 行显示行槽 (top + r) % 8（08106140..081061b2），`render_card_list_title_and_rows` 以 `render_card_list_entry_row(i % 8, i)` 重绘（08106092..081060b0），构成 8 槽环形缓冲。
- **行光标（high）**：`draw_card_list_row_cursor_sprites` tile = 0x354 + 行*32 + 列（081066aa..081066b8），0x354 * 32 + 0x06010000 = 0x06016a80 即 kind 记录 +8 的载入地址；attr2 0xb800/0xbc00 = 调色板 11，即 `cycle_card_list_row_cursor_palette` 每帧写入的 OBJ 调色板；Y 随 gCardListView+0x24（行）*16 变化（08106642..08106648）。
- **滚动箭头（high）**：attr2 0x8f18 = tile 0x318、优先级 3、调色板 8，0x318 * 32 + 0x06010000 = 0x06016300 即 `load_card_list_scroll_arrow_gfx` 目标，调色板 8 即其调色板目标 0x05000300；上箭头仅在 top > 0 时画（0810674a..0810674e），下箭头仅在 top 小于末页 top 时画（08106770..081067a8，阈值同 get_card_list_kind_entry_count - 8）；Y 偏移由 gCardListView+0x2a 相位 0..29 的抛物线给出（08106730..08106746），该相位由 `tick_card_list_scroll_arrow_phase` 递增（0810594a..0810595a，>29 归 0，周期 30 而非旧名所称 29）。+0x2e/+0x30 为 Seg-8 帧尾递减的箭头计时器（`asm/22_cardlist_scene.s:16129`）。
- **内建禁卡表（high）**：`check_card_list_category_unlocked` 唯一调用者 F23 0810865a..08108672 对 n = 0..9 调用，结果非 0 时把 n 存入 0x0202a4f6（gCardListState+0x26）并把个数存入 gCardListState+0x24；`render_card_list_entry_row` 对 i < +0x24 显示 game string BANLIST_NAME_GAME_STR_BASE + 字节 +0x26+i（081063de..081063ee），0x1069..0x1072 为 “List - August, 1999” .. “List - September, 2005”。故 n 为内建禁卡表编号，非“分类”。挑战码 20038..20041 走 check_standard_challenge_unlock_condition，与 F19 `DECK_RULE_KEY_200xx` 同一 20000 起编码（`asm/19_pack_eligibility_anim.s:3757`），复用 `DECK_RULE_KEY_20039` 并按同规则新建其余三个。
- **行状态（high）**：`get_card_list_entry_row_status` 返回值 1 → 文字色 8、2 → 7、其它 → 2（0810622e..0810623e、08106254）；1 来自 `find_deck_record_card_over_limit`（`asm/22_cardlist_scene.s:9832` plate：有卡超张数上限时非 0），2 为禁用（种类 5 的内建禁卡表不可被覆盖保存、种类 2/3/4/6 的无效条目）。
- **种类 4 名称（med）**：`lookup_card_entry_by_index(i)` 返回字符串，取 `+5` 起、长度 strlen - 9（081062c4..081062e2），与文件路径表 `deck/*.ydc` 形式（去掉 `deck/` 与 `.ydc`）相符；plate 只写截取规则。
- **render_text_dual_pass_with_shadow（high）**：第一遍 style = (r2 位 23:16) | 0x8100，第二遍 (r2 位 7:0) | 0x100（081060f0..0810611e）；`text_render_wrapper` plate 称 style 门控偏移字形遍，故打包值位 23:16 为阴影色、位 7:0 为文字色。

## 函数改名 (FUNC_RENAME)

|地址|旧名|新名|
|---|---|---|
|08105784|`check_card_index_in_format_range`|`check_card_list_entry_valid`|
|08105850|`check_card_list_category_unlocked`|`check_builtin_banlist_unlocked`|
|081058c8|`build_palette_row_to_obj_pal_slot`|`cycle_card_list_row_cursor_palette`|
|08105948|`tick_scene_anim_counter_mod29`|`tick_card_list_scroll_arrow_phase`|
|08105964|`query_card_list_slot_validity`|`get_card_list_entry_row_status`|
|08105bfc|`init_card_list_sprite_oam_and_bg`|`init_card_list_picker_bg_and_text`|
|08105d94|`render_game_string_line_to_sprite_vram`|`render_card_list_menu_text`|
|08105f34|`render_card_type_text_row_to_sprite`|`render_card_list_title_and_rows`|
|081061d0|`render_banlist_card_row_text`|`render_card_list_entry_row`|
|08106588|`copy_card_frame_tile_row_to_vram`|`copy_card_list_row_bg_tiles`|
|081065c0|`load_card_frame_tile_to_vram_slot_a`|`load_card_list_row_cursor_gfx`|
|081065fc|`write_card_slot_oam_all_rows`|`draw_card_list_row_cursor_sprites`|
|081066fc|`load_card_frame_tile_to_vram_slot_b`|`load_card_list_scroll_arrow_gfx`|
|0810672c|`write_card_cursor_oam_by_scroll`|`draw_card_list_scroll_arrow_sprites`|

理由（均依据上节证据）：08105784 检查列表条目（配方/禁卡表/预组）而非卡号（indeg 3，F23）；08105850 判定内建禁卡表开放（indeg 1）；081058c8 循环行光标调色板色 11..14（indeg 1）；08105948 为滚动箭头相位、周期 30（indeg 1）；08105964 返回三态行状态而非有效性（indeg 1）；08105bfc 不涉及 OAM，设置 BG 与文字（indeg 1）；08105d94 绘制菜单标题、牌组名与菜单项（indeg 1）；08105f34 绘制种类标题、提示与 8 行（indeg 2）；081061d0 绘制任意种类的条目行而非仅禁卡表（indeg 5）；08106588 复制行底 tile（indeg 1）；081065c0/081066fc 载入行光标/滚动箭头图形（indeg 各 1）；081065fc 绘制行光标条而非“卡槽行”（indeg 1）；0810672c 绘制滚动箭头（indeg 1）。`render_text_dual_pass_with_shadow`、`write_vram_bg_tilemap_card_list` 名称与代码一致，保留。新名在 `asm/ constants/ include/ data/` 整词 0 命中（plan.py 断言）。

## 新标签 (target_labels, 14)

全部由 carve.py 在 `asm/rom.s` 定义（plan.py 断言 carve.py 中逐一存在），Ghidra 同址建 USER 标签：

|地址|标签|
|---|---|
|09e2feb4|`card_list_row_bg_tiles_menu`|
|09e304b4|`card_list_row_bg_tiles_list`|
|09e30ab4|`card_list_row_cursor_tiles_menu`|
|09e30db4|`card_list_row_cursor_tiles_list`|
|09e310b4|`card_list_scroll_arrow_tiles`|
|09e31714|`card_list_bg_palette_menu`|
|09e31734|`card_list_bg_palette_list`|
|09e31754|`card_list_row_cursor_palette`|
|09e31774|`card_list_row_cursor_palette_list`|
|09e31794|`card_list_scroll_arrow_palette`|
|09e60568|`card_list_row_cursor_parts_0`|
|09e605a8|`card_list_row_cursor_parts_1`|
|09e605e8|`card_list_row_cursor_sprite_groups`|
|09e60600|`card_list_kind_gfx_sets`|

## 新增 constants

新建（追加到 `constants/card_list.inc`）：

|名称|值|注释|
|---|---|---|
|`DECK_RULE_KEY_20038`|0x4e46|挑战码 20038：check_builtin_banlist_unlocked 以 check_standard_challenge_unlock_condition 判定内建禁卡表 8 是否开放|
|`DECK_RULE_KEY_20040`|0x4e48|挑战码 20040：内建禁卡表 6 的开放条件（check_standard_challenge_unlock_condition）|
|`DECK_RULE_KEY_20041`|0x4e49|挑战码 20041：内建禁卡表 5 的开放条件（check_standard_challenge_unlock_condition）|
|`CARD_LIST_PICKER_4BPP_BUNDLE_DEST`|0x1f03|卡表选择场景 4bpp BG 资源包目标：低字节字符页 3，高字节首屏幕块 31（load_bg_bundle_to_screen_blocks_4bpp 第 5 参数）|
|`CARD_LIST_PICKER_8BPP_BUNDLE_DEST`|0x1e03|卡表选择场景 8bpp BG 资源包目标：低字节字符页 3，高字节首屏幕块 30（load_bg_bundle_to_screen_blocks_8bpp 第 5 参数）|
|`CARD_LIST_PICKER_TITLE_TILES_VRAM`|0x6000040|卡表选择场景 BG0 tile 2：标题行文字 30x2 tile（tilemap 第 0..1 行）|
|`CARD_LIST_PICKER_ROW_TILES_VRAM`|0x6000800|卡表选择场景 BG0 tile 0x40：8 个列表行槽，每槽 24x2 tile = 0x600 B（行底 + 文字）|
|`CARD_LIST_PICKER_HINT_TILES_VRAM`|0x6003800|卡表选择场景 BG0 tile 0x1c0：START 提示行 24x2 tile（tilemap 第 18..19 行）|
|`CARD_LIST_SCROLL_ARROW_OBJ_TILES_VRAM`|0x6016300|OBJ tile 0x318：卡表滚动箭头 8x2 tile（card_list_scroll_arrow_tiles）|
|`CARD_LIST_TITLE_TEXT_COLORS`|0x30001|render_text_dual_pass_with_shadow 打包色：位 23:16 阴影色 3，位 7:0 文字色 1（牌组菜单标题）|
|`CARD_LIST_ROW_TEXT_COLORS`|0x10002|render_text_dual_pass_with_shadow 打包色：阴影色 1，文字色 2（牌组名、菜单项、START 提示）|
|`CARD_LIST_STR_DECK_MENU`|0x699|game string 0x699 "Deck Menu"（种类 0 标题）|
|`CARD_LIST_STR_UNUSED_SLOT`|0x69a|game string 0x69a "(not used)"（无效条目行）|
|`CARD_LIST_STR_START_VIEW_CONTENTS`|0x69b|game string 0x69b "START: View contents"（种类 1..6 提示行）|
|`CARD_LIST_MENU_ITEM_STR_BASE`|0x69c|菜单条目 ID n 的 game string = 0x69c + n（0 Save Recipe .. 8 Card desc. display settings）|
|`CARD_LIST_STR_SAVE_RECIPE`|0x69c|game string 0x69c "Save Recipe"（种类 1 标题）|
|`CARD_LIST_STR_READ_RECIPE`|0x69d|game string 0x69d "Read Recipe"（种类 2、4 标题）|
|`CARD_LIST_STR_CHANGE_RECIPE_NAME`|0x69e|game string 0x69e "Change Recipe Name"（种类 3 标题）|
|`CARD_LIST_STR_CHANGE_BANLIST`|0x6cc|game string 0x6cc "Change Forbidden/Limited Card List"（种类 6 标题）|
|`CARD_LIST_STR_SAVE_BANLIST`|0x6cd|game string 0x6cd "Save Forbidden/Limited Card List"（种类 5 标题）|
|`CUSTOM_BANLIST_TABLE_OFFSET`|0x53f8|EWRAM_BASE+0x53f8 = gRamBanlistTable：自定义禁卡表槽 j 在 +j*0x204|
|`CARD_LIST_UP_ARROW_ATTR2`|0x8f18|卡表上滚动箭头 OAM attr2：tile 0x318、优先级 3、调色板 8（计时器 +0x2e 非 0 时 +4 → tile 0x31c）|
|`CARD_LIST_DOWN_ARROW_ATTR2`|0x8f1e|卡表下滚动箭头 OAM attr2：tile 0x31e、优先级 3、调色板 8（计时器 +0x30 为 0 时 -4 → tile 0x31a）|

0x06000040 / 0x06000800 已有 Ghidra equate（CARD_LIST_THUMBNAIL_BG_TILES_VRAM = BG2 缩略图、CARD_DESC_BG_VRAM_A = 卡片说明页）语义不符本场景 BG0，故新建；0x00010002 已有 FIELD_COPY_COUNT_FLAG（决斗场张数标志）语义不符，新建 CARD_LIST_ROW_TEXT_COLORS。复用：`GSETTINGS_OFFSET`、`DECK_RECIPE_VALID_BITS_OFFSET`、`CUSTOM_BANLIST_VALID_BITS_OFFSET`、`DECK_RECIPE_NAME_LANG_OFFSET`、`DECK_RECIPE_TABLE_OFFSET`、`BANLIST_NAME_GAME_STR_BASE`、`DECK_RULE_KEY_20039`、`CARD_LIST_OBJ_PALETTE11_RAM`、`CARD_LIST_BG_PALETTE10_RAM`、`CARD_LIST_OBJ_PALETTE8_RAM`、`CARD_LIST_BG2_TILEMAP_VRAM`、`CARD_LIST_MODE_OBJ_TILES_VRAM`、`CARD_LIST_TILEMAP_PAL10`。0x0600e000 无 Ghidra equate，复用 `constants/gba_mem.inc` 的 `BG_SCREENBLOCK_28_BASE`，以 KEEP + pin 写入（不新建 equate，避免 card_list.inc 重复定义）。

## carve 计划 (R7)

`carve.py`（幂等，所有结构化字节由 ROM 生成，总长断言）：

1. `.incbin 0x1E2FEB4, 0x1200` → `card_list_row_bg_tiles_menu`/`_list`（各 0x600）、`card_list_row_cursor_tiles_menu`/`_list`（各 0x300）四段带标签 incbin。
2. `@ aux OBJ 箭头 …` 注释行替换为说明 + `card_list_scroll_arrow_tiles:`；`.incbin 0x1E31714, 0x40` → `card_list_bg_palette_menu`/`_list` 两段 0x20 + `card_list_row_cursor_palette:`（标在 FUN081058c8 调色板 bin 前）；`.incbin 0x1E31774, 0x20` 前加 `card_list_row_cursor_palette_list:`，其后加 `card_list_scroll_arrow_palette:`（标在 FUN081066fc 调色板 bin 前）。
3. `.incbin 0x1E60568, 0xC24` → `card_list_row_cursor_parts_0/1`（`.byte 列, 行` + `.hword dX, dY, 形状位`，16 部件）、`card_list_row_cursor_sprite_groups`（`.hword 0, -97, -8, 8` + `.word card_list_row_cursor_parts_n` x 2）、`card_list_kind_gfx_sets`（每条 `.word` 4 个符号指针 + 2 个资源包原值 + `.hword 2, 128|192, X, Y`）+ `.incbin 0x1E606E0, 0xAAC`（0x80 + 0x18 + 0xE0 + 0xAAC = 0xC24）。
4. 段首注释 0x1E2FEB4/0x1E310B4/0x1E31714/0x1E31754/0x1E31774/0x1E31794 六行改为新语义。

行光标部件表：组 0 = 列 0 左端（dX -4）、列 1 x 5（dX 0..128 步 32）、列 1（dX 160，形状 0x8000）、列 2 右端（dX 165）；组 1 同形但列 6/7/8。

## Rule 1（段前 plate 订正）

`comment_tokens` 全 ROM 生效，短语对先于名称对：

- `08105520` render_card_list_scene_frame_tail（Seg-8，`asm/22_cardlist_scene.s:16129`）：`Draw the slot rows with write_card_slot_oam_all_rows` → `Draw the row cursor with draw_card_list_row_cursor_sprites`；`draw the cursor with write_card_cursor_oam_by_scroll` → `draw the scroll arrows with draw_card_list_scroll_arrow_sprites`；其余两名按名称对替换。
- `081045c4` init_card_list_scene_display_and_cursor（Seg-7，L14113）：三个被调名按名称对替换，句意不变。
- `081047e8` dispatch_card_list_scene_state（Seg-8，L14398）：`render_banlist_card_row_text` 按名称对替换。
- F23（段外，名称对自动随动）：`081085d0`（L1748 短语对：`test categories 0 through 9 with check_card_list_category_unlocked, store the unlocked IDs` → `test built-in banlists 0 through 9 with check_builtin_banlist_unlocked, store the offered banlist numbers`）、`081089d8`（L2300）、`08108da4`（L2794）。
- 段内 5 处（08105964、081060e4、081061d0、081065c0、081066fc 原 plate）随新 plate 覆盖。段内 5 + 段外 6 = check.log 列出的 11 处。

## §5.1 登记

| 块 | 大小 | 内容 | 证据 |
|---|---|---|---|
| `0x081067d8..0x081067e0` | 8 | 两个 `movs r0,#1; bx lr` 桩 | `ref_scan --expect-zero` 退出码 0；raw/\|1 word 8 个值全 ROM 0 命中；BL 目标 0；无标签引用 |

## 跳表项 pin (22)

导出器对指向 ANALYSIS 标签的 word 不解析（`ExportRangeToGas.py` `resolve_word_symbol` 对非 USER 符号返回 None），故逐项 pin 为源码中目标地址的现有 caseD 标签；plan.py 断言每个标签在 asm 源码中定义且其首条指令地址 = 表项 ROM 字。连同 3 个跳表基址与 2 个 BG0 tilemap，pins 共 27。

|表项|值|pin|
|---|---|---|
|08105864|081058c0|`switchD_0810585e__caseD_0`|
|08105868|081058c0|`switchD_0810585e__caseD_0`|
|0810586c|081058c0|`switchD_0810585e__caseD_0`|
|08105870|081058c0|`switchD_0810585e__caseD_0`|
|08105874|081058c0|`switchD_0810585e__caseD_0`|
|08105878|0810588c|`switchD_0810585e__caseD_5`|
|0810587c|08105898|`switchD_0810585e__caseD_6`|
|08105880|081058a4|`switchD_0810585e__caseD_7`|
|08105884|081058b0|`switchD_0810585e__caseD_8`|
|08105888|081058bc|`switchD_0810585e__caseD_9`|
|0810598c|081059a4|`switchD_08105982__caseD_0`|
|08105990|08105a38|`switchD_08105982__caseD_1`|
|08105994|08105a38|`switchD_08105982__caseD_1`|
|08105998|08105ac8|`switchD_08105982__caseD_3`|
|0810599c|08105b64|`switchD_08105982__caseD_4`|
|081059a0|08105b76|`switchD_08105982__caseD_5`|
|08105fa8|08105fc0|`switchD_08105f8c__caseD_0`|
|08105fac|08105fcc|`switchD_08105f8c__caseD_1`|
|08105fb0|08105fd4|`switchD_08105f8c__caseD_2`|
|08105fb4|08105fcc|`switchD_08105f8c__caseD_1`|
|08105fb8|08105fe0|`switchD_08105f8c__caseD_4`|
|08105fbc|08105fec|`switchD_08105f8c__caseD_5`|

## Plates (16)

- `08105784` check_card_list_entry_valid: Return nonzero when entry i (r0) of list kind k = gCardListState+0x18 exists and is valid, else 0: 1 for kinds 4, 5 and 6, the masked bitmap bit for the recipe kinds. Range: i < get_card_data_format_id() for k 4, i < gCardListState+0x24 + 12 for k 5 and 6, i <= 59 otherwise. Entry i is valid: kind 4 needs 0 <= i < get_card_data_format_id(); kinds 5 and 6 need 0 <= i < gCardListState+0x24 or bit i - gCardListState+0x24 of the u32 bitmap at EWRAM_BASE+CUSTOM_BANLIST_VALID_BITS_OFFSET; other kinds need bit i at EWRAM_BASE+DECK_RECIPE_VALID_BITS_OFFSET. F23 callers scan entries with it: transition_banlist_pass_to_card_list and tick_deck_edit_card_list_frame (kind 1) stop at the first entry where it returns 0 (first free slot); tick_deck_edit_card_list_frame for kinds 2..4 stops at the first nonzero.
- `08105850` check_builtin_banlist_unlocked: Return whether built-in banlist n (r0) is offered in the banlist lists: n 0..4 return 0, n 5, 6, 7 and 8 return check_standard_challenge_unlock_condition of DECK_RULE_KEY_20041, DECK_RULE_KEY_20040, DECK_RULE_KEY_20039 and DECK_RULE_KEY_20038 respectively, n 9 returns 1, n above 9 returns 0. The F23 card list init tests n 0..9, stores the offered n from gCardListState+0x26 and their count at gCardListState+0x24; built-in banlist n is named by game string BANLIST_NAME_GAME_STR_BASE + n.
- `081058c8` cycle_card_list_row_cursor_palette: Build 16 colors from card_list_row_cursor_palette on the stack: color c of 11..14 takes entry 11 + (c - 7 - p) mod 4 with p = gCardListView+0x28 / 8, other colors are copied. Copy them with copy_bytes_by_halfword to OBJ palette 11 (CARD_LIST_OBJ_PALETTE11_RAM), increment gCardListView+0x28 and reset it to 0 above 31. Return 1. Called every frame by render_card_list_scene_frame_tail.
- `08105948` tick_card_list_scroll_arrow_phase: Increment the scroll arrow phase gCardListView+0x2a and reset it to 0 above 29 (30-frame period); draw_card_list_scroll_arrow_sprites derives the arrow offset from it. Return 1. Called by render_card_list_scene_frame_tail for list kinds other than 0.
- `08105964` get_card_list_entry_row_status: Return the display status of entry i (r0) for list kind k = gCardListState+0x18: 0 normal, 1 deck with a card over its copy limit, 2 disabled. k 1: valid i returns find_deck_record_card_over_limit(0, i) != 0, invalid i returns 0. k 2, 3: valid i as for k 1, invalid i returns 2. k 4: valid i returns find_deck_record_card_over_limit(1, i) != 0, invalid i returns 2. k 5: i in 0..gCardListState+0x24 - 1 (built-in banlists) returns 2, others 0. k 6: valid i returns 0, invalid i returns 2. Other k return 0. Entry i is valid: kind 4 needs 0 <= i < get_card_data_format_id(); kinds 5 and 6 need 0 <= i < gCardListState+0x24 or bit i - gCardListState+0x24 of the u32 bitmap at EWRAM_BASE+CUSTOM_BANLIST_VALID_BITS_OFFSET; other kinds need bit i at EWRAM_BASE+DECK_RECIPE_VALID_BITS_OFFSET. render_card_list_entry_row picks text color 2, 8 or 7 from it.
- `08105bfc` init_card_list_picker_bg_and_text: Set up the BG layers of the card list picker from record R = card_list_kind_gfx_sets[gCardListState+0x18]. load_bg_bundle_to_screen_blocks_4bpp(0, 0x90, R+0x18, R+0x10, CARD_LIST_PICKER_4BPP_BUNDLE_DEST); clear 0x800 bytes at CARD_LIST_BG2_TILEMAP_VRAM; load_bg_bundle_to_screen_blocks_8bpp(0, 0xc0, R+0x1a, R+0x14, CARD_LIST_PICKER_8BPP_BUNDLE_DEST); BG2HOFS = -R+0x1c and BG2VOFS = -R+0x1e. Clear the BG0 tilemap BG_SCREENBLOCK_28_BASE (0x800 bytes) and map rows 0..1 to title tiles 2 + row * 30 (CARD_LIST_TILEMAP_PAL10). Kind 0: for each item n of card_list_menu_item_lists[gCardListView+0x22] map rows 2 + 2n and 3 + 2n from column 3 to 24 tiles at 0x40 + n * 48, then call render_card_list_menu_text. Other kinds: map rows 18..19 to the hint tiles 0x1c0 + row * 24, call write_vram_bg_tilemap_card_list and render_card_list_title_and_rows. Copy 0x20 bytes from R+4 to CARD_LIST_BG_PALETTE10_RAM and return 1. Called by init_card_list_scene_display_and_cursor.
- `08105d94` render_card_list_menu_text: Draw the text of the deck menu (list kind 0). Set gFontJpCtx+8 bit 0 clear, bit 1 set and font_jp_base_table[1] at gFontJpCtx+4, clear 0x780 bytes at CARD_LIST_PICKER_TITLE_TILES_VRAM, set up a 0x1e by 2 line buffer and draw game string CARD_LIST_STR_DECK_MENU at (6, 2) with CARD_LIST_TITLE_TEXT_COLORS. Set gFontJpCtx+8 bit 0 when the deck name language gCardListState+0x83 is nonzero, load font_jp_base_table[bit 1 + 2 * bit 0] and draw the deck name gCardListState+0x6c at (0x66, 2) with CARD_LIST_ROW_TEXT_COLORS; commit the buffer to the title tiles. For each item n of card_list_menu_item_lists[gCardListView+0x22]: copy the 0x600-byte row background of card_list_kind_gfx_sets[gCardListState+0x18] to CARD_LIST_PICKER_ROW_TILES_VRAM + n * 0x600, set up a 0x18 by 2 buffer, draw game string CARD_LIST_MENU_ITEM_STR_BASE + item ID at (6, 2) with CARD_LIST_ROW_TEXT_COLORS and commit it over the slot. Game strings use the gSettings language. Return 1.
- `08105f34` render_card_list_title_and_rows: Draw the title, hint and visible rows of list kinds 1..6. Set gFontJpCtx+8 bit 0 clear, bit 1 set and font_jp_base_table[1] at gFontJpCtx+4, clear 0x780 bytes at CARD_LIST_PICKER_TITLE_TILES_VRAM and set up a 0x1e by 2 line buffer. Title by kind 1..6: CARD_LIST_STR_SAVE_RECIPE (text color 4), CARD_LIST_STR_READ_RECIPE (5), CARD_LIST_STR_CHANGE_RECIPE_NAME (6), CARD_LIST_STR_READ_RECIPE (5), CARD_LIST_STR_SAVE_BANLIST (4), CARD_LIST_STR_CHANGE_BANLIST (5); other kinds keep r5/r6 from the caller. Draw it at X 120 - 3 * strlen, Y 2 with shadow color 1 and commit to the title tiles. Clear 0x600 bytes at CARD_LIST_PICKER_HINT_TILES_VRAM, set up 0x18 by 2, draw CARD_LIST_STR_START_VIEW_CONTENTS at (6, 3) with CARD_LIST_ROW_TEXT_COLORS and commit it. Then call render_card_list_entry_row(i % 8, i) for i = gCardListView+0x26 .. +0x26 + 7. Return 1.
- `081060e4` render_text_dual_pass_with_shadow: Draw string r3 at X r0, Y r1 with text_render_wrapper twice: first with glyph style (bits 23:16 of r2) | 0x8100, then with (bits 7:0 of r2) | 0x100; the packed r2 holds the shadow color in bits 23:16 and the text color in bits 7:0. Return 1.
- `08106130` write_vram_bg_tilemap_card_list: Map the 8 visible list rows onto the BG0 tilemap BG_SCREENBLOCK_28_BASE: screen row r (0..7) shows row slot s = (gCardListView+0x26 + r) % 8, tilemap rows 2 + 2r and 3 + 2r from column 3 get 24 entries each of tiles 0x40 + s * 48 + half * 24 + k with CARD_LIST_TILEMAP_PAL10. Return 1.
- `081061d0` render_card_list_entry_row: Draw list entry i (r1) into row slot s (r0) for list kind k = gCardListState+0x18. Copy the 0x600-byte row background of card_list_kind_gfx_sets[k] to CARD_LIST_PICKER_ROW_TILES_VRAM + s * 0x600 and set up a 0x18 by 2 line buffer. Text color = 8, 7 or 2 for get_card_list_entry_row_status(i) 1, 2 or other; draw the label of i + 1 as two digits and a colon at (6, 3). Name: k 4 takes the deck file path of lookup_card_entry_by_index(i) without its first 5 and last 4 characters at X min(96 - 3 * strlen, 30); for a valid i of k 5 and 6 game string BANLIST_NAME_GAME_STR_BASE + byte gCardListState+0x26+i (i < gCardListState+0x24) or resolve_prhlist_entry_name_ptr of custom banlist i - gCardListState+0x24 at EWRAM_BASE+CUSTOM_BANLIST_TABLE_OFFSET + j * 0x204; for a valid recipe i the name at EWRAM_BASE+DECK_RECIPE_TABLE_OFFSET + i * 0x118 cut to 22 characters at X 30; an invalid i shows CARD_LIST_STR_UNUSED_SLOT. Banlist and unused names are cut to 22 characters at X 96 - 3 * strlen. The font follows the language (gSettings, recipe byte +0x17). Commit the buffer to the slot and return 1. Entry i is valid: kind 4 needs 0 <= i < get_card_data_format_id(); kinds 5 and 6 need 0 <= i < gCardListState+0x24 or bit i - gCardListState+0x24 of the u32 bitmap at EWRAM_BASE+CUSTOM_BANLIST_VALID_BITS_OFFSET; other kinds need bit i at EWRAM_BASE+DECK_RECIPE_VALID_BITS_OFFSET.
- `08106588` copy_card_list_row_bg_tiles: Copy the 0x600-byte row background tiles (record +0 of card_list_kind_gfx_sets[gCardListState+0x18]) to row slot r0 at CARD_LIST_PICKER_ROW_TILES_VRAM + r0 * 0x600. Return 1.
- `081065c0` load_card_list_row_cursor_gfx: Load the row cursor graphics of list kind gCardListState+0x18 from card_list_kind_gfx_sets: tile_2d_row_copy(CARD_LIST_MODE_OBJ_TILES_VRAM, record+8, 12, 2) and copy_bytes_by_halfword(CARD_LIST_OBJ_PALETTE11_RAM, record+0xc, 0x20). Return 1. Called by init_card_list_scene_display_and_cursor.
- `081065fc` draw_card_list_row_cursor_sprites: Draw the row cursor bar from the two card_list_row_cursor_sprite_groups records at list row gCardListView+0x24. Part p of group g: X = 120 + group dX + part dX, Y = row * 16 + group dY + part dY + 24 (kind 0) or 25 (other kinds), negative X wrapped by 512 and negative Y by 256; tile 0x354 + part row * 32 + part column, palette 11, priority 2 for part row 0 and 3 otherwise; attribute bits from the part; written with dispatch_oam_write_by_mode. Return 1.
- `081066fc` load_card_list_scroll_arrow_gfx: Load the scroll arrow graphics: tile_2d_row_copy(CARD_LIST_SCROLL_ARROW_OBJ_TILES_VRAM, card_list_scroll_arrow_tiles, 8, 2) and copy_bytes_by_halfword(CARD_LIST_OBJ_PALETTE8_RAM, card_list_scroll_arrow_palette, 0x20). Return 1. Called by init_card_list_scene_display_and_cursor for list kinds other than 0.
- `0810672c` draw_card_list_scroll_arrow_sprites: Draw the scroll arrows of the card list. o = (225 - (gCardListView+0x2a - 15)^2) * 4 / 225. When the top row gCardListView+0x26 is above 0 draw the up arrow at X 4, Y 16 + o with CARD_LIST_UP_ARROW_ATTR2, tile + 4 while timer +0x2e is nonzero. When rows follow the visible 8 (top < get_card_data_format_id() - 8 for kind 4, top < gCardListState+0x24 + 4 for kinds 5 and 6, top <= 51 otherwise) draw the down arrow at X 4, Y 128 - o with CARD_LIST_DOWN_ARROW_ATTR2, tile - 4 while timer +0x30 is zero. Both use attribute bits 0x40 and dispatch_oam_write_by_mode. Return 1.

## 完整槽表 (128)

|槽|值|类型|名称|槽标签|EOL|
|---|---|---|---|---|---|
|0810579c|0202a4d0|REF|gCardListState|lit_gcardliststate_579c|+0x18 list kind; +0x24 built-in banlist count (kinds 5, 6).|
|08105818|02000000|REF|EWRAM_BASE|lit_ewram_base_5818|Kinds 5/6: EWRAM base of the saved-slot bitmap.|
|0810581c|00006c28|EQ|CUSTOM_BANLIST_VALID_BITS_OFFSET|lit_custom_banlist_valid_bits_offset_581c|Kinds 5/6: bit i - gCardListState+0x24 = custom banlist slot saved.|
|08105848|02000000|REF|EWRAM_BASE|lit_ewram_base_5848|Recipe kinds: EWRAM base of the saved-slot bitmap.|
|0810584c|000053f0|EQ|DECK_RECIPE_VALID_BITS_OFFSET|lit_deck_recipe_valid_bits_offset_584c|Recipe kinds: bit i = deck recipe i saved.|
|08105860|08105864|KEEP|KEEP, pin `switchD_0810585e__switchdataD_08105864`|lit_builtin_banlist_switch_table_5860|10 cases for built-in banlist n = r0 (0..9).|
|08105894|00004e49|EQ|DECK_RULE_KEY_20041|lit_deck_rule_key_20041_5894|Banlist 5: check_standard_challenge_unlock_condition(20041).|
|081058a0|00004e48|EQ|DECK_RULE_KEY_20040|lit_deck_rule_key_20040_58a0|Banlist 6: check_standard_challenge_unlock_condition(20040).|
|081058ac|00004e47|EQ|DECK_RULE_KEY_20039|lit_deck_rule_key_20039_58ac|Banlist 7: check_standard_challenge_unlock_condition(20039).|
|081058b8|00004e46|EQ|DECK_RULE_KEY_20038|lit_deck_rule_key_20038_58b8|Banlist 8: check_standard_challenge_unlock_condition(20038).|
|08105904|0202f3c0|REF|gCardListView|lit_gcardlistview_5904|+0x28 palette cycle counter (0..31); colors 11..14 rotate by counter / 8.|
|08105908|09e31754|REF|card_list_row_cursor_palette|lit_card_list_row_cursor_palette_5908|16 source colors; entries 11..14 are rotated.|
|08105944|05000360|EQ|CARD_LIST_OBJ_PALETTE11_RAM|lit_card_list_obj_palette11_ram_5944|copy_bytes_by_halfword destination, 0x20 bytes from the stack buffer.|
|08105960|0202f3c0|REF|gCardListView|lit_gcardlistview_5960|+0x2a scroll arrow phase, 0..29.|
|08105984|0202a4d0|REF|gCardListState|lit_gcardliststate_5984|+0x18 list kind (switch on kind - 1); +0x24 built-in banlist count.|
|08105988|0810598c|KEEP|KEEP, pin `switchD_08105982__switchdataD_0810598c`|lit_row_status_switch_table_5988|6 cases for list kind gCardListState+0x18 - 1.|
|081059fc|02000000|REF|EWRAM_BASE|lit_ewram_base_59fc|Kind 1, kinds 5/6 test: EWRAM base of the saved-slot bitmap.|
|08105a00|00006c28|EQ|CUSTOM_BANLIST_VALID_BITS_OFFSET|lit_custom_banlist_valid_bits_offset_5a00|Kind 1, kinds 5/6 test: bit i - gCardListState+0x24 = custom banlist slot saved.|
|08105a30|02000000|REF|EWRAM_BASE|lit_ewram_base_5a30|Kind 1, recipe test: EWRAM base of the saved-slot bitmap.|
|08105a34|000053f0|EQ|DECK_RECIPE_VALID_BITS_OFFSET|lit_deck_recipe_valid_bits_offset_5a34|Kind 1, recipe test: bit i = deck recipe i saved.|
|08105a90|02000000|REF|EWRAM_BASE|lit_ewram_base_5a90|Kinds 2/3, kinds 5/6 test: EWRAM base of the saved-slot bitmap.|
|08105a94|00006c28|EQ|CUSTOM_BANLIST_VALID_BITS_OFFSET|lit_custom_banlist_valid_bits_offset_5a94|Kinds 2/3, kinds 5/6 test: bit i - gCardListState+0x24 = custom banlist slot saved.|
|08105ac0|02000000|REF|EWRAM_BASE|lit_ewram_base_5ac0|Kinds 2/3, recipe test: EWRAM base of the saved-slot bitmap.|
|08105ac4|000053f0|EQ|DECK_RECIPE_VALID_BITS_OFFSET|lit_deck_recipe_valid_bits_offset_5ac4|Kinds 2/3, recipe test: bit i = deck recipe i saved.|
|08105b1c|02000000|REF|EWRAM_BASE|lit_ewram_base_5b1c|Kind 4, kinds 5/6 test: EWRAM base of the saved-slot bitmap.|
|08105b20|00006c28|EQ|CUSTOM_BANLIST_VALID_BITS_OFFSET|lit_custom_banlist_valid_bits_offset_5b20|Kind 4, kinds 5/6 test: bit i - gCardListState+0x24 = custom banlist slot saved.|
|08105b5c|02000000|REF|EWRAM_BASE|lit_ewram_base_5b5c|Kind 4, recipe test: EWRAM base of the saved-slot bitmap.|
|08105b60|000053f0|EQ|DECK_RECIPE_VALID_BITS_OFFSET|lit_deck_recipe_valid_bits_offset_5b60|Kind 4, recipe test: bit i = deck recipe i saved.|
|08105bbc|02000000|REF|EWRAM_BASE|lit_ewram_base_5bbc|Kind 6, kinds 5/6 test: EWRAM base of the saved-slot bitmap.|
|08105bc0|00006c28|EQ|CUSTOM_BANLIST_VALID_BITS_OFFSET|lit_custom_banlist_valid_bits_offset_5bc0|Kind 6, kinds 5/6 test: bit i - gCardListState+0x24 = custom banlist slot saved.|
|08105bf4|02000000|REF|EWRAM_BASE|lit_ewram_base_5bf4|Kind 6, recipe test: EWRAM base of the saved-slot bitmap.|
|08105bf8|000053f0|EQ|DECK_RECIPE_VALID_BITS_OFFSET|lit_deck_recipe_valid_bits_offset_5bf8|Kind 6, recipe test: bit i = deck recipe i saved.|
|08105d04|0202a4d0|REF|gCardListState|lit_gcardliststate_5d04|r7: +0x18 list kind selects the gfx record and the kind 0 branch.|
|08105d08|0202f3c0|REF|gCardListView|lit_gcardlistview_5d08|+0x22 menu list index.|
|08105d0c|09e60600|REF|card_list_kind_gfx_sets|lit_card_list_kind_gfx_sets_5d0c|r8 = record +0x18 kind * 0x20.|
|08105d10|09e60558|REF|card_list_menu_item_lists|lit_card_list_menu_item_lists_5d10|r6 = record gCardListView+0x22 * 8: u32 item count, pointer to item IDs.|
|08105d14|00001f03|EQ|CARD_LIST_PICKER_4BPP_BUNDLE_DEST|lit_card_list_picker_4bpp_bundle_dest_5d14|Fifth argument of the 4bpp bundle load: char page 3, screenblock 31.|
|08105d18|0600f000|EQ|CARD_LIST_BG2_TILEMAP_VRAM|lit_card_list_bg2_tilemap_vram_5d18|Cleared (0x800 bytes) before the 8bpp bundle load.|
|08105d1c|00001e03|EQ|CARD_LIST_PICKER_8BPP_BUNDLE_DEST|lit_card_list_picker_8bpp_bundle_dest_5d1c|Fifth argument of the 8bpp bundle load: char page 3, screenblock 30.|
|08105d20|04000018|REF|BG2HOFS|lit_bg2hofs_5d20|BG2HOFS = -record+0x1c, BG2VOFS = -record+0x1e.|
|08105d24|0600e000|KEEP|KEEP, pin `BG_SCREENBLOCK_28_BASE`|lit_bg0_tilemap_5d24|BG0 tilemap (screenblock 28): cleared, rows 0..1 map the title tiles.|
|08105d28|ffffa000|EQ|CARD_LIST_TILEMAP_PAL10|lit_card_list_tilemap_pal10_5d28|Tilemap palette 10 bits for the title and menu row entries.|
|08105d8c|ffffa000|EQ|CARD_LIST_TILEMAP_PAL10|lit_card_list_tilemap_pal10_5d8c|Tilemap palette 10 bits for the hint rows 18..19.|
|08105d90|05000140|EQ|CARD_LIST_BG_PALETTE10_RAM|lit_card_list_bg_palette10_ram_5d90|Receives 0x20 bytes from record+4.|
|08105ef8|0202a4d0|REF|gCardListState|lit_gcardliststate_5ef8|r6: +0x18 kind, +0x6c deck name, +0x83 deck name language.|
|08105efc|0202f3c0|REF|gCardListView|lit_gcardlistview_5efc|+0x22 menu list index.|
|08105f00|09e60600|REF|card_list_kind_gfx_sets|lit_card_list_kind_gfx_sets_5f00|[sp] = record +0x18 kind * 0x20; +0 row background tiles.|
|08105f04|09e60558|REF|card_list_menu_item_lists|lit_card_list_menu_item_lists_5f04|r10 = record gCardListView+0x22 * 8: item count and item IDs.|
|08105f08|02006ed0|REF|gFontJpCtx|lit_gfontjpctx_5f08|+8 font selector bits, +4 active font pointer.|
|08105f0c|09e5f854|REF|font_jp_base_table|lit_font_jp_base_table_5f0c|Font pointer = entry bit1 + 2 * bit0 of gFontJpCtx+8.|
|08105f10|06000040|EQ|CARD_LIST_PICKER_TITLE_TILES_VRAM|lit_card_list_picker_title_tiles_vram_5f10|Cleared (0x780 bytes); receives the title line.|
|08105f14|00000699|EQ|CARD_LIST_STR_DECK_MENU|lit_card_list_str_deck_menu_5f14|Game string 0x699 Deck Menu.|
|08105f18|02006c2c|REF|gSettings|lit_gsettings_5f18|Bits 2:0 language pick the game string column.|
|08105f1c|08000f40|REF|game_str_pointer_table|lit_game_str_pointer_table_5f1c|Row * 6 + language words.|
|08105f20|09db9c10|REF|game_str_ja|lit_game_str_ja_5f20|Base added to the string offsets.|
|08105f24|00030001|EQ|CARD_LIST_TITLE_TEXT_COLORS|lit_card_list_title_text_colors_5f24|Shadow color 3, text color 1.|
|08105f28|00010002|EQ|CARD_LIST_ROW_TEXT_COLORS|lit_card_list_row_text_colors_5f28|Shadow color 1, text color 2: deck name and menu items.|
|08105f2c|06000800|EQ|CARD_LIST_PICKER_ROW_TILES_VRAM|lit_card_list_picker_row_tiles_vram_5f2c|Menu row slot n at +n * 0x600: row background then item text.|
|08105f30|0000069c|EQ|CARD_LIST_MENU_ITEM_STR_BASE|lit_card_list_menu_item_str_base_5f30|Item ID n shows game string 0x69c + n.|
|08105f90|0202a4d0|REF|gCardListState|lit_gcardliststate_5f90|+0x18 list kind selects the title string and color.|
|08105f94|0202f3c0|REF|gCardListView|lit_gcardlistview_5f94|r10: +0x26 top row for the 8 redrawn rows.|
|08105f98|02006ed0|REF|gFontJpCtx|lit_gfontjpctx_5f98|Clear bit 0, set bit 1 of +8; +4 = font_jp_base_table[1].|
|08105f9c|09e5f854|REF|font_jp_base_table|lit_font_jp_base_table_5f9c|Entry 1 after the selector update.|
|08105fa0|06000040|EQ|CARD_LIST_PICKER_TITLE_TILES_VRAM|lit_card_list_picker_title_tiles_vram_5fa0|Cleared (0x780 bytes); receives the title line.|
|08105fa4|08105fa8|KEEP|KEEP, pin `switchD_08105f8c__switchdataD_08105fa8`|lit_title_switch_table_5fa4|6 cases for list kind gCardListState+0x18 - 1.|
|08105fc8|0000069c|EQ|CARD_LIST_STR_SAVE_RECIPE|lit_card_list_str_save_recipe_5fc8|Kind 1 title Save Recipe, color 4.|
|08105fd0|0000069d|EQ|CARD_LIST_STR_READ_RECIPE|lit_card_list_str_read_recipe_5fd0|Kinds 2 and 4 title Read Recipe, color 5.|
|08105fdc|0000069e|EQ|CARD_LIST_STR_CHANGE_RECIPE_NAME|lit_card_list_str_change_recipe_name_5fdc|Kind 3 title Change Recipe Name, color 6.|
|08105fe8|000006cd|EQ|CARD_LIST_STR_SAVE_BANLIST|lit_card_list_str_save_banlist_5fe8|Kind 5 title Save Forbidden/Limited Card List, color 4.|
|081060c4|000006cc|EQ|CARD_LIST_STR_CHANGE_BANLIST|lit_card_list_str_change_banlist_60c4|Kind 6 title Change Forbidden/Limited Card List, color 5.|
|081060c8|08000f40|REF|game_str_pointer_table|lit_game_str_pointer_table_60c8|r9: row * 6 + language words.|
|081060cc|02000000|REF|EWRAM_BASE|lit_ewram_base_60cc|gSettings base for the language bits.|
|081060d0|00006c2c|EQ|GSETTINGS_OFFSET|lit_gsettings_offset_60d0|Bits 2:0 language pick the game string column.|
|081060d4|09db9c10|REF|game_str_ja|lit_game_str_ja_60d4|Base added to the string offsets.|
|081060d8|06003800|EQ|CARD_LIST_PICKER_HINT_TILES_VRAM|lit_card_list_picker_hint_tiles_vram_60d8|Cleared (0x600 bytes); receives the START hint line.|
|081060dc|0000069b|EQ|CARD_LIST_STR_START_VIEW_CONTENTS|lit_card_list_str_start_view_contents_60dc|Hint START: View contents.|
|081060e0|00010002|EQ|CARD_LIST_ROW_TEXT_COLORS|lit_card_list_row_text_colors_60e0|Hint drawn at (6, 3) with shadow color 1, text color 2.|
|081061c4|0202f3c0|REF|gCardListView|lit_gcardlistview_61c4|+0x26 top row; screen row r shows slot (top + r) % 8.|
|081061c8|0600e000|KEEP|KEEP, pin `BG_SCREENBLOCK_28_BASE`|lit_bg0_tilemap_61c8|BG0 tilemap: rows 2 + 2r and 3 + 2r from column 3.|
|081061cc|ffffa000|EQ|CARD_LIST_TILEMAP_PAL10|lit_card_list_tilemap_pal10_61cc|Tilemap palette 10 bits of the row entries.|
|08106240|0202a4d0|REF|gCardListState|lit_gcardliststate_6240|r8: +0x18 kind selects the gfx record and the name source.|
|08106244|09e60600|REF|card_list_kind_gfx_sets|lit_card_list_kind_gfx_sets_6244|Record +0 row background (0x600 bytes) is copied to the slot.|
|08106248|06000800|EQ|CARD_LIST_PICKER_ROW_TILES_VRAM|lit_card_list_picker_row_tiles_vram_6248|r10 = slot r0 * 0x600 above this base.|
|0810624c|02006ed0|REF|gFontJpCtx|lit_gfontjpctx_624c|Set bit 0 of +8 for the NN: label.|
|08106250|09e5f854|REF|font_jp_base_table|lit_font_jp_base_table_6250|Font for the NN: label.|
|08106300|02006ed0|REF|gFontJpCtx|lit_gfontjpctx_6300|Kind 4: set bit 0 of +8 for the deck file name.|
|08106304|09e5f854|REF|font_jp_base_table|lit_font_jp_base_table_6304|Kind 4 font pointer.|
|08106320|0202a4d0|REF|gCardListState|lit_gcardliststate_6320|+0x18 kind and +0x24 built-in banlist count for the entry test.|
|08106364|02000000|REF|EWRAM_BASE|lit_ewram_base_6364|Entry test, kinds 5/6: EWRAM base of the saved-slot bitmap.|
|08106368|00006c28|EQ|CUSTOM_BANLIST_VALID_BITS_OFFSET|lit_custom_banlist_valid_bits_offset_6368|Entry test, kinds 5/6: bit i - gCardListState+0x24 = custom banlist slot saved.|
|08106404|02000000|REF|EWRAM_BASE|lit_ewram_base_6404|Recipe bitmap base; then base of gSettings and the custom banlist table (kinds 5/6).|
|08106408|000053f0|EQ|DECK_RECIPE_VALID_BITS_OFFSET|lit_deck_recipe_valid_bits_offset_6408|Entry test, recipe kinds: bit i = deck recipe i saved.|
|0810640c|02006ed0|REF|gFontJpCtx|lit_gfontjpctx_640c|Kinds 5/6: bit 0 of +8 = gSettings language nonzero.|
|08106410|00006c2c|EQ|GSETTINGS_OFFSET|lit_gsettings_offset_6410|Language bits 2:0 for the font and the string column.|
|08106414|09e5f854|REF|font_jp_base_table|lit_font_jp_base_table_6414|Kinds 5/6 font pointer.|
|08106418|00001069|EQ|BANLIST_NAME_GAME_STR_BASE|lit_banlist_name_game_str_base_6418|Built-in banlist i: game string 0x1069 + byte gCardListState+0x26+i.|
|0810641c|08000f40|REF|game_str_pointer_table|lit_game_str_pointer_table_641c|Row * 6 + language words for the banlist name.|
|08106438|000053f8|EQ|CUSTOM_BANLIST_TABLE_OFFSET|lit_custom_banlist_table_offset_6438|EWRAM_BASE+0x53f8 + j * 0x204: custom banlist j = i - gCardListState+0x24.|
|081064a0|02006ed0|REF|gFontJpCtx|lit_gfontjpctx_64a0|Recipes: bit 0 of +8 = recipe language byte nonzero.|
|081064a4|02000000|REF|EWRAM_BASE|lit_ewram_base_64a4|Base of the deck recipe array.|
|081064a8|00001267|EQ|DECK_RECIPE_NAME_LANG_OFFSET|lit_deck_recipe_name_lang_offset_64a8|Language byte (+0x17) of recipe i at +i * 0x118.|
|081064ac|09e5f854|REF|font_jp_base_table|lit_font_jp_base_table_64ac|Recipe name font pointer.|
|081064b0|00001250|EQ|DECK_RECIPE_TABLE_OFFSET|lit_deck_recipe_table_offset_64b0|Name of recipe i at +i * 0x118, cut to 22 characters.|
|0810656c|02006ed0|REF|gFontJpCtx|lit_gfontjpctx_656c|Invalid entry: bit 0 of +8 = gSettings language nonzero.|
|08106570|02000000|REF|EWRAM_BASE|lit_ewram_base_6570|gSettings base for the language bits.|
|08106574|00006c2c|EQ|GSETTINGS_OFFSET|lit_gsettings_offset_6574|Language bits 2:0 for the font and the string column.|
|08106578|09e5f854|REF|font_jp_base_table|lit_font_jp_base_table_6578|Invalid entry font pointer.|
|0810657c|0000069a|EQ|CARD_LIST_STR_UNUSED_SLOT|lit_card_list_str_unused_slot_657c|Invalid entry text (not used).|
|08106580|08000f40|REF|game_str_pointer_table|lit_game_str_pointer_table_6580|Row * 6 + language words.|
|08106584|09db9c10|REF|game_str_ja|lit_game_str_ja_6584|Base added to the string offsets.|
|081065b4|0202a4d0|REF|gCardListState|lit_gcardliststate_65b4|+0x18 list kind selects the gfx record.|
|081065b8|09e60600|REF|card_list_kind_gfx_sets|lit_card_list_kind_gfx_sets_65b8|Record +0: 0x600 bytes of row background tiles.|
|081065bc|06000800|EQ|CARD_LIST_PICKER_ROW_TILES_VRAM|lit_card_list_picker_row_tiles_vram_65bc|Destination slot r0 at +r0 * 0x600.|
|081065ec|0202a4d0|REF|gCardListState|lit_gcardliststate_65ec|+0x18 list kind selects the gfx record.|
|081065f0|09e60600|REF|card_list_kind_gfx_sets|lit_card_list_kind_gfx_sets_65f0|Record +8 tiles and +0xc palette.|
|081065f4|06016a80|EQ|CARD_LIST_MODE_OBJ_TILES_VRAM|lit_card_list_mode_obj_tiles_vram_65f4|OBJ tile 0x354: 12 by 2 tiles from record+8.|
|081065f8|05000360|EQ|CARD_LIST_OBJ_PALETTE11_RAM|lit_card_list_obj_palette11_ram_65f8|0x20 bytes from record+0xc.|
|08106664|0202f3c0|REF|gCardListView|lit_gcardlistview_6664|r10: +0x24 row selects Y = row * 16.|
|08106668|09e605e8|REF|card_list_row_cursor_sprite_groups|lit_card_list_row_cursor_sprite_groups_6668|Group g at +g * 12: dX +2, dY +4, part count +6, parts +8.|
|0810666c|0202a4d0|REF|gCardListState|lit_gcardliststate_666c|+0x18 kind 0 adds 24 to Y, other kinds 25.|
|0810671c|06016300|EQ|CARD_LIST_SCROLL_ARROW_OBJ_TILES_VRAM|lit_card_list_scroll_arrow_obj_tiles_vram_671c|OBJ tile 0x318: 8 by 2 arrow tiles.|
|08106720|09e310b4|REF|card_list_scroll_arrow_tiles|lit_card_list_scroll_arrow_tiles_6720|Source of tile_2d_row_copy, 2 rows of 8 tiles.|
|08106724|05000300|EQ|CARD_LIST_OBJ_PALETTE8_RAM|lit_card_list_obj_palette8_ram_6724|Arrow palette destination (0x20 bytes).|
|08106728|09e31794|REF|card_list_scroll_arrow_palette|lit_card_list_scroll_arrow_palette_6728|16 colors for OBJ palette 8.|
|08106784|0202f3c0|REF|gCardListView|lit_gcardlistview_6784|r5: +0x2a phase, +0x26 top row, +0x2e/+0x30 arrow timers.|
|08106788|00008f18|EQ|CARD_LIST_UP_ARROW_ATTR2|lit_card_list_up_arrow_attr2_6788|Up arrow tile 0x318, palette 8, priority 3; tile 0x31c while +0x2e is nonzero.|
|0810678c|0202a4d0|REF|gCardListState|lit_gcardliststate_678c|+0x18 kind and +0x24 count give the last top row.|
|081067d4|00008f1e|EQ|CARD_LIST_DOWN_ARROW_ATTR2|lit_card_list_down_arrow_attr2_67d4|Down arrow tile 0x31e while +0x30 is nonzero, else tile 0x31a.|

## 求助 / 备注

- 无阻塞求助。
- 备注：kind 记录 +0x10/+0x14 指向的 BG 资源包位于 `.incbin 0x1E317B4, 0x7F04` 内，与该块“SDK 调试串”注释不符；拆分需要确定 7 个资源包的格式与长度，留待处理该区段时进行。

## Executor Report: F22-Seg-9
- 槽: EQ=55 REF=68 RENAME=5 (KEEP，其中 3 个跳表基址 pin、2 个 BG0 tilemap pin) FUNC_RENAME=14 PLATE=16；pins 27 = 3 跳表基址 + 22 跳表项 + 2 BG0 tilemap
- carve=1 (rom.s 4 处：0x1E2FEB4 拆 4 段、0x1E31714 拆 2 段 + 3 个 graphics 标签、0x1E60568 结构化 0x178 B) disasm=0 §5.1=1 (0x081067d8 8 B)
- 新增 constants/全局: 23 个 equate（见 §新增 constants）；14 个 ROM 标签；无 RAM 全局
- 求助: none
- proposal: doc/dev/refine/F22-Seg-9.proposal.md
