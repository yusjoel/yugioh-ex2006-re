# F22-Seg-7 独立评审

基线 `33130033`。评审对象：[提案](F22-Seg-7.proposal.md)（SHA256 `93b90f4c02779166d47dd9d593b309d610bb4443f17c62eb4858f53444597e7a`）、`output/ghidra-runs/F22-Seg-7/plan.py`（SHA256 `a02cb4af1ff4d375348398a092d0755d7f7f2f729c7071b0c8af3d6e40a88e2c`）及其输出 `plan.json`（SHA256 `c95bee2dbeca035378833feb09424fb4795b9a86e268832c65c8df40de9d29b9`；重跑 plan.py 输出 `73 REF 44/EQ 15/KEEP 14, pins 2, renames 11, plates 15, new_eq 8, labels 18, create_functions 1`，断言全部通过）、`carve.py`（SHA256 `2391a4a91b408a4b037f6cc551a787807722b4cae7c1f68f45f5b0802a2c1f26`）。提案非空，不含 `[降级]/[跳过]/[待补全]`，P0 通过。核对依据：`roms/2343.gba`、`native-before.json`、`all-equates.json`、`check.log`（`[PASS] check slots=73 labels=18 renames=11 plates=15 Program_writes=0`，注释替换 32 处）、`asm/22_cardlist_scene.s` L12641..14404 段内源码（14 个函数加 `0x08103c90` 比较器逐条通读）、段前 `08101454/081014e4`（L7335..7428）、全 ROM Thumb BL 扫描与 4 字节 word 扫描。段范围 `[08103b3c,081047e8)`，3,244 B。

## 核验（C1–C13）

|项|结果|独立核验记录|
|---|---|---|
|C1 地址顺序|✅|`22_cardlist_scene.md` §五 第 79 行 Seg-7 = `0x08103b3c..0x081047e8`，14 函数 / 73 word / 73 自动名，起点为 Seg-6 终点，终点为 `dispatch_card_list_scene_state`（Seg-8 起点）。Seg-5 留给本段的 `compare_card_list_entry_ids` 函数与 plate（第 57 行）已由 `create_functions` 承接。|
|C2 原始块归属|✅|段内 `ROM_INCBIN`/`.byte`/`.incbin` 为 0（grep 复核）；自跑 `ref_scan.py scan --range 0x08103b3c 0x081047e8` 输出 `blocks=0 REFERENCED=0 NEEDS_REVIEW=0 ZERO=0`。段外被读 ROM 数据见下文 carve 节。|
|C3 全 ROM 引用|✅（§5.1 无新增）|本段不登记 §5.1。|
|C4 字值|✅|脚本按源码 `@ 地址` 注释解析段内 `.word` 共 73 个，地址集合 = plan 73 slots（无跳表），73 个值逐个等于 ROM 小端字。|
|C5 常量复用|✅|5 个复用名 `GSETTINGS_OFFSET/CARD_LIST_BG1CNT/CARD_LIST_GPRNG_174_INIT/BG_CHAR_VRAM_CB2/OBJ_TILE_VRAM_BASE` 在 Ghidra 与 `constants/*.inc` 同名同值。8 个新名在 Ghidra equate 与 `constants/ include/ asm/` 中为 0。同值现有名：0x1c02 `NAME_INPUT_BG0CNT_INIT`/`YOUR_STATUS_THIRD_ROW_OBJ_ATTR2_BASE`、0x1f0f `BANLIST_PASS_BG3CNT_VAL` 属他场景；`card_list.inc:3..6` 的 `CARD_LIST_BG0CNT/BG2CNT/BG3CNT` 值为 0x1c0a/0x1e83/0x1f0b（字符块不同，Seg-1 屏），故新建 `CARD_LIST_SCENE_INIT_BG*CNT` 成立。0x2a6/0x2aa/0x2ae/0x06017380/0x05000340/0x1e8f 无任何同值 equate。新 VRAM/PALRAM 常量不钉住：`ExportRangeToGas.py:632-636` 在 `resolve_word_symbol` 返回 None（0x05–0x07 目标）后回落 `resolve_word_equate`，Seg-1 `080fe014 .word BG_CHAR_VRAM_CB2`（L379）即无钉住渲染，成立。BG*CNT 位解码（优先级/字符块/256 色/屏幕块）逐个核对与 EOL 一致。|
|C6 命名|✅|73 个槽标签匹配 `^lit_[a-z0-9_]+_<低 4 位>$`、无重复。11 个新函数名与 18 个 ROM 标签在 `asm/ constants/ include/ data/` 中整词为 0（plan 断言 + 独立 grep）；`card_list_cursor_palette` 不在 `rom_data.inc`，0x09e315d4 在 Ghidra 仅 `DWORD_09e315d4`（DEFAULT），无同址 USER 名。|
|C7 引用接通|✅|16 个 `existing` 数据目标在 `native-before.json` targets 中均为 `USER_DEFINED` 且地址相符；`compare_card_list_entry_ids` 为源码 L12855 代码标签 @08103c90。2 个 pin（`081046c4→bg_character_block2_base`、`081046c8→vram_bg_charblock3_base`）与 Seg-1 `080fe018/080fe01c` 同做法，值等于 ROM 字。REF 槽现有 outgoing 全部指向同值（plan 断言）。4 个 `target_labels` 现为 DEFAULT/无名，可建 USER 标签。|
|C7a create_functions|✅|`08103c90` 落在 `apply_card_obj_attr_by_type` 体 `08103c3c..08103c87` 与 `compare_deck_slot_entries_for_sort` 体 `08103ca0..` 之间的空隙，`native-before` insns 有 `ldr r0,[r0,#0x0]`，不属任何函数体（plan 断言 + ApplyPlan 预检通过）。体为 8 条指令以 `bx lr` 结束：`(r0[0] & 0xfff) - (r1[0] & 0xfff)`。三处 `compare_card_list_entry_ids+1` 钉住在 `search_card_list_subtable_by_key`（08102528，L9575）与 `move_card_copies_between_sections`（08102a18/08102ae8，L10282/L10395），plate 所述调用者正确。|
|C8 现名随动|✅|15 份 plate、73 条 EOL 不含 `FUN_/DAT_/PTR_/LAB_/DWORD_` 与 11 个旧名；plate 内全部 snake 标识符在源码/常量中有定义或属本段新名（plan 断言）。段前 7 处待替换 plate 逐一读过：L9832 `081026f4`、`08102c6c`、`081031a4`、`0810322c`、`081035f4` 纯名称替换后语义成立；短语对原文在源码 L7335 逐字存在 1 次。但 `08101454/081014e4` 的函数名本身与新语义矛盾，见 C11。|
|C9 ASCII|✅|15 份 plate、73 条 EOL、comment_tokens 全 ASCII（逐字符检查）。|
|C10 表与指针|✅|carve 的 14 条记录 `+8` 指针 = 12 个部件表标签，ROM 原值与 nm 标签地址一致（见 carve 节）；本段无 Thumb 函数指针槽。|
|C11 函数语义|❌|11 个改名逐个与代码一致（见逐函数核对）。问题两处：① `081045c4` plate 写 “Clear gCardListView+0x1f bits 6 and 0”，代码 08104630..08104638 为 `movs r0,#0x41; rsbs r0,r0,#0` = `~0x40`，只清 bit 6（bit 0 清的是 +0x20，08104722..08104734，plate 后文已另写）。② Rule 1：本段把被调函数改为 `show_card_list_cursor_sprite`/`hide_card_list_cursor_sprite` 后，段前 `08101454 load_card_frame_tiles_for_page`（L7336：先隐藏全部光标，再按页 +6 与 +8/+0xa/+0x12/+0x16 选 n = 3..13 调 `show_card_list_cursor_sprite`，页 4/5 时只隐藏）与 `081014e4 clear_all_card_list_slot_flags`（L7418：n = 0..13 调 `hide_card_list_cursor_sprite`）的名字与代码直接矛盾。后续段严格按地址推进，不会再回到 0x081014xx；提案“改名留待后续”没有任何承接段，等于永久保留误名。两函数唯一的命名依据就是本段建立的光标精灵语义，必须在本计划内改名（renames 支持段外入口，ApplyPlan 只核 `getFunctionAt` 现名）。见修改项 1、3。|
|C12 证据|❌（轻微）|关键结构有 file:line 与置信度，提案无零容忍词（grep 复核）。`08103c3c` plate “v = 0 keeps the mask” 表述有歧义：代码 08103c50..08103c5c 先写 `+0x7c = 1 << v`，v = 0 即掩码 = 1 后直接返回，并非保留旧掩码。见修改项 2。另外提案第 93、162、163 行为 GBK 字节（`|槽|值|类型|名称 / 钉住|槽标签|EOL|` 与两处全角逗号），全文件不是合法 UTF-8，见修改项 4。|
|C13 残留|✅|段内自动名定义 73 个（`DAT_`×58、`PTR_card_stats_table_*`×12、`PTR_BG0CNT/PTR_BG0HOFS/PTR_gPrng` 各 1，合计 73），与 slots 一一对应。|

### 逐函数核对（源码 `asm/22_cardlist_scene.s`）

- `08103b3c` → `collect_deck_record_copies_of_card` ✅：r9 = 卡 r1 的 `card_stats_table` 字段 0（08103b4c..08103b56），三表 0x1c/0xbc/0xda（计数字节 0x18/0x19/0x1a）逐张 `check_card_pair_allowed(r9, 字段0(c))`；非 0 时 r8≠NULL 才 `str r4,[r7]`，r7 与计数无条件前进。唯一 BL 调用 081027f2（`find_deck_record_card_over_limit`）。`check_card_pair_allowed` 同 ID 返回 1 并含别名表（`05_equip_eligibility_a.s:3582`），“copies” 成立。
- `08103c3c` → `set_sort_keys_from_section_field` ✅（名）/ 修改项 2（plate 措辞）：v = `gCardListState+0x29c+s*2`（0xa7<<2）有符号；v=1/7 只或 0x8000，其余非 0 先或 0x4000 再或 0x8000。BL 调用者 3 个（08102d36/08102e24/08103200）。
- `08103c90` compare_card_list_entry_ids ✅（见 C7a）。
- `08103ca0` compare_deck_slot_entries_for_sort（保留）✅：位 0/15 名称键 `card_name_sort_keys[(id*3*2+lang)*2]` 升序；位 1/14 分类升序；位 2/3 分类 7→0xfe、8→0xff、其余 0 升序，再对非 7/8 比字段 3/4 降序（`subs r0,r0,r1` = b−a）；位 4/5 属性/种族键表升序；位 6 字段 5 降序；位 7 分类 7→−2、8→−1、其余原值升序，同为 7/8 时查 `spell_/trap_subtype_sort_offsets[字段 9]`；位 8 库存 byte1&3 升序，位 9 byte1 bit4 降序，位 10 byte0>>4 降序；末尾 a−b。plate 与 26 条 EOL 一致。
- `08104130` → `check_card_matches_section_filters` ✅：k0 `byte0>>4 < 字段` 拒绝；k1 0xf0 → 分类 ≤1、0xf1 → 分类 7..8、否则相等；k2 字段 0/1/2 → 等级 1..4 / 5..6 / >6，其余放行；k3 字段 7、k4 字段 6 相等；k5 分类 7..8 且字段 9 相等；k6 `test_card_flag_bit(字段0, 字段)`。门控 `gCardListView+0x7e` 位 k。与 deck slot 无关，改名成立。
- `08104318` → `reset_card_list_cursor_pulse` ✅：只写 `gCardListView+0x32 = 0`。全模块 22/23 中 `#0x32]` 访问仅 0810431c/0810448e/08104594..081045a4，全部是脉动相位，旧名“scroll offset”不成立。
- `08104328`/`08104458`（保留）✅：BL 扫描 13 / 7 个调用点；`08104458` 的 7 个调用点（08108798…0810af10）均紧随 `0810432c` 的调用点（08108790…0810af08）+8，plate “Called next to …” 成立。
- `0810432c` → `draw_card_list_cursor_sprites` ✅：+0x1e bit0 或 +0x1f bit7 跳过；n 0..13 测 `gCardListState+0x30` 位 n，n=0 另需 +0x1e & 0x18 == 0x18；X = `+0x34+n*4` + 记录 dx + 部件 dx（负加 0x200），Y 同理加 0x100；attr2 = `0x39c + 行*32 + 列` | 0xa000（调色板 10），+0x1e bit1 时 | 0xa800（优先级 2）；末尾 +0x30 非 0 调脉动函数。
- `0810445c` → `show_card_list_cursor_sprite` ✅：`tile_2d_row_copy(0x06017380, tiles + 记录半字0 * 0x200, 4, 4)`（`21_font_title_scene.s:7036`：每行 r2 个 tile，目标行距 0x400），置 +0x30 位 n，`gCardListView+0x32 = 0`。0x06017380 − 0x06010000 = 0x7380 = tile 0x39c。
- `081044ac` → `hide_card_list_cursor_sprite` ✅：只 `bics` +0x30 位 n，旧注释“+0x32 置 0”不成立。
- `081044c0` → `set_card_list_cursor_sprite_xy` ✅：`strh r1,[+0x34+n*4]`、`strh r2,[+0x36+n*4]`。
- `081044d4` → `pulse_card_list_cursor_palette` ✅：t = p（p ≤ 15）或 30−p；16 色每通道 `(c*(15−t) + ((c+0x5d)>>2)*t) / 15`（`__divsi3`）；`copy_bytes_by_halfword(0x05000340, buf, 0x20)`；p+1，>0x1d 归零。0x05000340 = OBJ 调色板 10，与 attr2 调色板 10 一致。
- `081045c4` → `init_card_list_scene_display_and_cursor` ✅（名）/ 修改项 1（plate）：BG0..3CNT、清 BG0HOFS..BG3VOFS、`BG0HOFS+0x38` = 0x04000048 起 4 字节（WININ/WINOUT）、`BG3CNT−0xe` = DISPCNT ← 0x1d00、0x05000000 ← 0；`apply_blend_fadeout_flat`；+0x1f 清 bit 6；gPrng+0x174（0xba<<1）← 0x5001；5 块 VRAM 清 0x40 B；+0x22 = (gSettings&7)≠0；光标夹紧（kind 4 / 5..6 / 其它 59）、行 >7 移入 top；清 +0x28..+0x30 与 +0x20 bit 0；+0x1a 1/2/3/4 → 0/1/2/1，在 `card_list_menu_item_lists[+0x22]` 中定位写 +0x24；4 个调用。
- `081047cc` → `clear_dispcnt_backdrop_and_obj_list` ✅：`0x80<<0x13` = 0x04000000、`0xa0<<0x13` = 0x05000000，无 BLDCNT。

### carve 与 ROM 标签

- 全 ROM 4 字节 word 扫描（独立脚本）命中 `0x09e25f34..0x09e265b4`、`0x09e60154..0x09e60568`、`0x09e315d4..0x09e315f4` 的全部来源：本段 08104414/081044a0/081044a8/081045bc/08104760；Seg-8/9 08104870/08105d10/08105f04（均为 0x09e60558）；F23 081094c8（0x09e26334）；记录内 14 个部件指针（09e60494..09e60530）与 2 个条目数组指针（09e6055c/09e60564）；另 3 处 `0x09e604fb`（源 08137dec，位于 `DAT_08114b20..DWORD_08194180` 数据区）、`0x09e261f9`（源 0819b870，数据区）、`0x09e60304`（源 08f84e40，`card_image_tiles` 内），两个为奇数值，一个在卡图 tile 数据内，不是本结构的引用。与提案表一致，无遗漏消费者。
- 计数依据：记录 `+6` 部件数被 `draw_card_list_cursor_sprites` 08104388/0810442c 作循环上界；12 个部件表按指针升序首尾相接（0x09e60154 → 0x09e6048c，4+8+6+6+6+6+6+8+18+1+28+6 = 103 部件 × 8 B = 0x338），光标 6 复用 4、12 复用 0；记录块号仅 0/1（tile 段 0x400）；条目表 `{9, 0x09e60534}`、`{8, 0x09e60546}`，数组 0..8 与 0..6,8，`0x09e60556` 半字 0 为 `.word` 表前对齐；`setup` 08104778..0810479c 以 `[rec+0]` 为条目数、`[rec+4]` 为数组指针。
- 在临时副本上自跑 `carve.py`：首次 `carve changes: 2`，再跑 `carve changes: 0`（幂等），产物仅两处 hunk（rom.s L1267 与 L3230）；devkitARM as/ld/objcopy 产物 SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b` = 原 ROM；nm 显示 17 个标签地址与 `target_labels` 逐一相同。临时目录已删除。
- `card_list_cursor_palette` 0x09e315d4 = `card_mini_frame_pal_gap`（0x09e31594，`data/card-mini-frame-palette.s`）+0x40，在 0x80 B 的 pal_gap.bin 内，走 `rom_data.inc` 导出，同 Seg-4 `card_list_mode3_marker_palette`（+0x20）做法；名称不冲突。

## 状态: NEEDS_FIX

## 修改清单

### #1 — C11 — 订正 `081045c4` plate 的 +0x1f 位

`plan.py` `PLATES[0x081045c4]` 与提案 §PLATE 中 `Clear gCardListView+0x1f bits 6 and 0,` 改为 `Clear gCardListView+0x1f bit 6,`（ASCII，其余不变；+0x20 bit 0 已在后文 `Clear +0x28..+0x30 and +0x20 bit 0` 中）。

### #2 — C12 — 订正 `08103c3c` plate 的 v = 0 措辞

`PLATES[0x08103c3c]` 与提案 §PLATE 中 `v = 0 keeps the mask;` 改为 `v = 0 adds no tie-break bits (mask = 1);`。

### #3 — C11 / Rule 1 — 在本计划内改名段前两个光标函数

1. `plan.py` `RENAMES` 追加：
   - `(0x08101454, "load_card_frame_tiles_for_page", "show_card_list_cursor_for_page")`
   - `(0x081014e4, "clear_all_card_list_slot_flags", "hide_all_card_list_cursor_sprites")`
   
   两个新名在 `asm/ constants/ include/ data/ doc/dev/naming-proposals.csv` 中整词为 0（已 grep）。
2. 两入口不在 `native-before.json` functions 中，现名断言改为按源码核对：`assert re.search(r"^" + o + r":\r?\n\s+push \{r4,lr\}\s+@ %08x " % a, src, re.M)`（仅对这两项；段内 11 项保持 `names_now` 断言）。
3. `PHRASES` 追加一对（原文在源码 L7335 出现 1 次）：`("Other pages load nothing.", "Other pages show no cursor.")`，放在名称记号之前。`COMMENT_TOKENS` 由 RENAMES 自动带上两对新名记号（L746、L3051 等 `clear_all_card_list_slot_flags`，L238/L3217/L3584/L4630 等 `load_card_frame_tiles_for_page` 随之替换，替换后语义成立：页 4/5 时只隐藏全部光标）。
4. 提案改：函数改名表追加两行（理由：`08101454` 先 `hide_all_card_list_cursor_sprites`，再按页 +6 与 +8/+0xa/+0x12/+0x16 bit0 选光标 3..13 调 `show_card_list_cursor_sprite`，无 tile 帧加载；`081014e4` 对 n = 0..13 调 `hide_card_list_cursor_sprite`）；§Rule 1 改为“2 个段外改名 + 2 个短语对”；删去 §后续提示 第一条“改名留待后续”。
5. 重跑 `python output/ghidra-runs/F22-Seg-7/plan.py` 与只读 `ApplyPlan.py check F22-Seg-7`，须 `[PASS] check slots=73 labels=18 renames=13 plates=15`，并核对 pending 列表新增的段前注释地址。落地时 `naming-proposals.csv` 同步 13 项。

### #4 — C12 — 提案编码统一为 UTF-8

`doc/dev/refine/F22-Seg-7.proposal.md` 第 93、162、163 行为 GBK 字节：第 93 行改为 UTF-8 的 `|槽|值|类型|名称 / 钉住|槽标签|EOL|`，第 162、163 行的 `\xa3\xac` 改为 UTF-8 全角逗号 `，`。改后 `python -c "open(p,'rb').read().decode('utf-8')"` 不报错。

## 非阻塞备注

- `compare_deck_slot_entries_for_sort` 保留：比较对象是区段视图列表条目，“deck slot” 与 Seg-7 去掉的 `check_card_valid_for_deck_slot` 属同一旧概念。改名须连带 Seg-6 三个 `lit_compare_deck_slot_entries_for_sort_ptr_*` 槽与 `+1` 钉住，提案已说明理由，本轮不强制。
- `create_functions` 目标处已有同名 USER 代码标签，落地后核对 `getFunctionAt(0x08103c90).getName() == "compare_card_list_entry_ids"` 且该地址无重复标签，导出源码中只出现一次 `compare_card_list_entry_ids:`。
- 新常量 `CARD_LIST_CURSOR_OBJ_TILES_VRAM`/`CARD_LIST_OBJ_PALETTE10_RAM` 不钉住，依赖 equate 回落渲染（C5）；落地后 grep 导出源码 `081044a4/081045c0` 两行须为常量名而非裸值。

## Reviewer Verdict: F22-Seg-7 = NEEDS_FIX(4 items)

## Mode A 复审

复审对象：提案 SHA256 `a47040d45ae40c2191b2e0eca21115e50886cd0edfeb5bf26155542eab3a5ca0`、`plan.py` SHA256 `0f88e96ffeacdc9730c0f5a3709dcf205251db990fd111e5333bfc20e5664f01`、`plan.json` SHA256 `c9d7133ad08962f0f1a579f58ab9d4655a84b4ed1f95b0ab9d89c9b12b8998d3`。重跑 plan.py：`73 REF 44/EQ 15/KEEP 14, pins 2, renames 13, plates 15, new_eq 8, labels 18, create_functions 1`，断言全部通过。`check.log`：`[PASS] check slots=73 labels=18 renames=13 plates=15 Program_writes=0`，注释替换 pending 40 处。

|项|结果|记录|
|---|---|---|
|#1 `081045c4` +0x1f 位|✅|plan.json plate 为 `Clear gCardListView+0x1f bit 6, store CARD_LIST_GPRNG_174_INIT ...`，与 08104630..08104638 `~0x40` 一致；`+0x20 bit 0` 句保留。|
|#2 `08103c3c` v = 0|✅|plate 为 `v = 0 adds no tie-break bits (mask = 1);`，与 08103c50..08103c5c 一致。|
|#3 段外改名|✅|RENAMES 追加 `0x08101454 load_card_frame_tiles_for_page → show_card_list_cursor_for_page`、`0x081014e4 clear_all_card_list_slot_flags → hide_all_card_list_cursor_sprites`。plan.py 对这两项按源码断言 `^<旧名>:\n push {r4,lr} @ <地址>`，源码 L7336/L7418 逐字匹配（断言通过）；ApplyPlan 预检 `getFunctionAt` 现名接受（renames=13 PASS）。新名在 asm/constants/include 中整词为 0（plan 断言）。短语对 `Other pages load nothing.` → `Other pages show no cursor.` 原文在源码出现 1 次，排在名称记号前（comment_tokens 第 2 项）。提案改名表补两行、§Rule 1 改写、§后续提示 的“改名留待后续”已删除。|
|#3 受影响注释通读|✅|以源码注释模拟 ApplyPlan 整词替换（同正则），共 40 处，与 pending 数一致。段前英文 plate 替换后逐条读过，语义成立：L238 `card_list_screen_init`（调 `show_card_list_cursor_for_page`）、L746 与 L3051（调 `hide_all_card_list_cursor_sprites` 后清显示）、L3217/L3584（页设为 4/5 后调 `show_card_list_cursor_for_page`，此时只隐藏全部光标，与代码 081014dc 分支一致）、L4630、L7335（`Call hide_all_card_list_cursor_sprites, then pick a cursor sprite index ... show_card_list_cursor_sprite. ... Other pages show no cursor.`）、L7417（`Call hide_card_list_cursor_sprite for indices 0..13, clearing bits 0..13 of gCardListState+0x30.`）、L9832、L10603、L11324、L11397、L11918。F23 英文 plate（`23_sound_cardlist_libc.s` L1748/1961/2173/2208/7147/7335、`22` L16889）只换函数名，替换后指向正确函数。段内 7 份旧 CJK plate 随后被整篇覆盖；Seg-8 `081047e8` 与 F23 旧 CJK plate 仅名称替换，其余内容留待各自段整篇重写。|
|#4 提案编码|✅|全文件 `decode('utf-8')` 通过。|
|回归|✅|73 个槽值重新对 ROM 核对一致；15 份 plate、73 条 EOL、全部 comment_tokens 新文本纯 ASCII，无 `FUN_/DAT_/PTR_/LAB_/DWORD_`，plate 中无 13 个旧名；pins、create_functions、target_labels、新旧 equate 与首审相同；carve.py 未改动（首审已验 byte-identical 与幂等）。提案 grep 零容忍词与 `[降级]/[跳过]/[待补全]` 为 0。|

遗留（非阻塞，fixer 落地时顺手改）：提案第 3 行仍写 `renames=11`，应为 `renames=13`（check.log 实际为 13）；§Rule 1 “其余段前 plate” 未列出新增记号触及的 `080fdef4/080fe2e8/080ff434/080ff56c/080ff824/080fffc4`，内容已在上表核对。落地时 `naming-proposals.csv` 同步 13 项，并核对 `0x08103c90` 函数名与 `081044a4/081045c0` 常量渲染（首审非阻塞备注）。

## 状态: PASS

## Reviewer Verdict: F22-Seg-7 = PASS

## 落地验收（2026-12-12）

- 写入前完整备份工程（`.rep.bak-20261212-f22-seg7-db15`、`.gpr.bak-20261212-f22-seg7`），段内 0 个原始块。只读检查通过后 `apply`：73 个池槽、15 个 equate 绑定、44 条 USER DATA 引用、18 个新标签、新建函数 1 个、13 个函数改名、15 份 plate、40 处注释同步。
- 重导出后模块 22、23 变化，段外仅改名与注释同步，投影冲突为零，2 项 VRAM 钉住。`0x08103c90` 导出为 `compare_card_list_entry_ids:` 函数入口，`081044a4`、`081045c0` 两槽导出为常量名。
- `carve.py` 对 `asm/rom.s` 做 2 处结构化；`constants/card_list.inc` 新增 8 个常量。ROM 标签候选经隔离构建 44 步 PASS；`export_all.py` 44/44，`fc /b` 无差异，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。`ref_scan.py diff` 无新增原始块。
- CSV 同步 13 行，`doc/dev/eval/` 写入 15 份段内 plate，段外 19 份记号同步。

本地验收记录位于 `output/ghidra-runs/F22-Seg-7/`。
