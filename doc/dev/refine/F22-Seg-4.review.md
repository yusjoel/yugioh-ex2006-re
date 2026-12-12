# F22-Seg-4 独立评审

基线 `94eb14df`。评审对象：[提案](F22-Seg-4.proposal.md)（SHA256 `923c7c2dc402dd1c39ba49918bdbdbc678e201bd9d48681c62e35bd79094cd1a`）、`output/ghidra-runs/F22-Seg-4/plan.json`（SHA256 `f3e8d104ce22cb9dfb56530f9e7dee46a46dcc9d2f4ff715d55fbdcaae18a581`）、`carve.py`（SHA256 `5549bf7d0018352b57c508f1d3c04028a831763c27724f81f2f4259e4cfc9ce9`）。提案非空，不含 `[降级]/[跳过]/[待补全]`，P0 通过。核对依据：`roms/2343.gba`、`native-before.json`（124 个数据项、15 个函数、34 个未定义字节均为 `.zero 0x2` 对齐）、`all-equates.json`、`check.log`（`[PASS] check slots=124 labels=21 renames=11 plates=16 Program_writes=0`）、`asm/22_cardlist_scene.s:6825..8650` 段内源码（逐函数通读）。段范围 `[08101068,08101e2c)`，3,524 B。

## 核验（C1–C13）

|项|结果|独立核验记录|
|---|---|---|
|C1 地址顺序|✅|`22_cardlist_scene.md` §五 第 4 段为 `0x08101068..0x08101e2c`，起点即 Seg-3 终点，终点 `08101e2c` 是 `render_card_list_scrollbar_oam`（Seg-5 起点）。15 个函数入口与原生库存一一对应。|
|C2 原始块归属|✅|段内源码 `ROM_INCBIN`/`.byte`/`.incbin` 为 0（grep 复核）；`ref_scan.py scan --range 0x08101068 0x08101e2c` 输出 `blocks=0`。`.hword 0x46xx` 均为高寄存器 mov 指令编码，非数据。段外被读的 `.incbin 0x1E60010,0xC4` 由 carve.py 结构化；4 个合并/单 sheet `.incbin` 仅插标签。|
|C3 全 ROM 引用|✅|本段不新增 §5.1。`ref_scan.py scan --block 0x09e60010:0xc4` 报 ZERO，原因是工具的 word 索引不收 0x09e… 值（与提案 §二 说明一致）；我另用全 ROM 4 字节对齐扫描（raw 与 \|1）复核：`0x09e246d4..0x09e25f34`、`0x09e60010..0x09e600d4`、`0x09e31594..0x09e315d4` 内的命中与提案 §二 表完全相同（含 F23 `08107960`→`09e252f4`；块外/非起点命中 `08107374/08109a44/0810a938`→`09e25554`、`08969e54`、`08c40550`→`09e60012`、`08dddcf8`、`08e4f0b0` 均落在图形/卡图数据内或下一块起点，不影响标签）。15 个函数均有入边。|
|C4 字值|✅|逐个读取 124 个池槽的 ROM 小端字，全部等于 `value`；原生 124 个数据项集合与 slots 集合相同，无跳表项。EQ 槽常量值（新建 41、复用 7）与 ROM 值逐个一致；REF 槽值与 `existing`/`target_labels` 地址逐个一致。|
|C5 常量复用|✅|7 个复用名在 Ghidra equate 与源码中真实存在且同值（`CARD_LIST_BG2VOFS_INIT`/`BG2HOFS_INIT`/`SECTION_COUNT_TABLE_OFFSET`/`DECK_COUNT_OFFSET`/`COUNT_SLOT5_OFFSET` 在 `constants/card_list.inc`，`GPRNG_FRAME_COUNTER_OFFSET` 在 `card_info.inc:2823`，`OBJ_PALRAM_BASE` 在 `gba_mem.inc:11`）。41 个新名在 Ghidra equate 与 `asm/ data/ constants/ include/` 中整词检索均为 0。同值检索命中 `card_description_scroll_obj_tiles`、`ZONE_DISPLAY_DIGIT_TILE_VRAM`、`field_background_palette_ram`、`AOB_CARD_PAL_DST`、`BG_SCREEN_ROW1_OFF`、`card_display_frame_bg_map`、`CHALLENGE_NOTICE_FIRST_RULE_KEY/PUZZLE_LP_MAX`、`FONT_STATE_ZONE_REFERENCE_CLEAR_MASK`，与提案 §六 所列完全一致，均属其他场景语义；无通用 `OBJ_PALRAM_SLOT_8/9/11` 或 `BG_PALRAM_SLOT_10` 可复用，新建成立。|
|C6 命名|✅|124 个槽标签全部匹配 `^lit_[a-z0-9_]+_<槽地址低 4 位>$`，无重复；21 个目标标签、11 个新函数名在源码中整词为 0；新函数名均为 verb_object 形式。|
|C7 引用接通|✅|12 个 `existing` 在 `native-before.json` targets 中均为 `USER_DEFINED` 且地址相符。21 个 `target_labels` 现为 `DWORD_/DAT_` 自动名或无名。其中 11 个由 carve.py 在 `rom.s` 定义（nm 核对地址一致，见下文）；其余 10 个（`card_list_row_mark_tiles`、`_grid_mark_tiles`、`_digit_tiles`、`_small_digit_tiles`、`_obj_tiles_360/380/3a0`、`_count_glyph_tiles`、`_scrollbar_tiles`、`card_list_mode3_marker_palette`）落在合并 .bin 内部，只建 Ghidra USER 标签。按 `tools/asm-regen/rom_label_export.py:select_labels` 逻辑，源码标签与已有 `.equ` 名会被跳过、同名异址会抛错；这 10 个名在 `asm/ data/ constants/ include/`（含现 `constants/rom_data.inc`）中均不存在，rom_data.inc 中也无同址其他名，不会冲突；`rom.s:67` 先 `.include "constants/rom_data.inc"`，导出的 `.word <name>` 可解析。32 个 pins 全部求值等于 ROM 字，段内 32 个 VRAM/PALRAM/`0x0202f438` 槽全部有 pin；所用 `OBJ_TILE_VRAM_BASE`（`gba_mem.inc:13`）、`BG_PALRAM_SLOT_11_BASE`（`gba_mem.inc:152`）、`gCardListView`（`ewram.inc:285`）均已定义。无新 RAM 全局。|
|C8 现名随动|❌|16 份 plate 与 124 条 EOL 不含 `FUN_/DAT_/PTR_/DWORD_/UNK_` 与 11 个旧名；token 替换覆盖 080ff56c/080ff824/0810445c 的旧符号。但 Seg-1 `080fdef4` 与 Seg-2 `080fefaa` 的 plate 用普通措辞复述了本段旧名的错误语义（"slots"、"frame tiles"、"slot, cursor and highlight sprites"、"reset the scroll state"），本段改名后它们是已证伪的描述；按 Rule 1 严格地址序，后续段不会回到这两个函数，提案"建议后续订正"在流程上不会发生，须在本段 plan 中订正（修改项 1、2）。|
|C9 ASCII|✅|16 份 plate 与 124 条 EOL 逐字符检查全为 ASCII。carve.py 写入 `rom.s` 的中文为源码注释，不进 Ghidra。|
|C10 表与指针|✅|本段无函数指针/跳表，无 `+1` 需求。carve 7 张表字节由 ROM 生成，见下文。|
|C11 函数语义|✅|11 个改名逐个与代码一致（见逐函数核对）；保留的 `setup_card_list_bg2_tilemap`、`clear_all_card_list_slot_flags`、`render_deck_timer_digits_oam`、`query_deck_timer_remaining` 与行为一致。|
|C12 证据|❌|结构结论经代码证实（见下文）。两份 plate 把偏移常量直接相减，缺 `gCardListState+` 限定，字面读作常量差（修改项 3）。提案 §一 的自动名计数与源码不符（修改项 4）。无零容忍词。|
|C13 残留|✅|段内自动名定义 `DAT_`×110、`PTR_<sym>_`×14，共 124，与 slots 一一对应（提案写作 112/12，见修改项 4）。|

### 逐函数核对（源码 `asm/22_cardlist_scene.s`）

- `08101068`：`copy_bytes_by_halfword` 0x1c0 B→0x0600c040（(0xc040-0x8000)/32 = BG tile 0x202）；`tile_2d_row_copy(dst, src, 每行 tile 数, 行数)`（`asm/21:7036` plate）把 14/16 tile 一行拷到 OBJ 0x06016400/0x06016800（tile 0x320/0x340）；0x1a0 B→0x0600c200（0x210）；obj_tiles_360/380/3a0 各 16 tile；0xe0/0x80/0x100 B→0x0600c3a0/c480/c500（0x21d/0x224/0x228）；9 tile→0x06017800（0x3c0）、10 tile→0x06017c00（0x3e0）；循环 4 次 0x20 B 从 0x06017c40（0x3e2）到 0x06017260+k*0x400（0x393 列）；四组调色板。源块大小 0xe0/0x80/0x100/0x1c0/0x200×4/0x120/0x140 首尾相接，恰为合并 sheet 0xE80 B。改名 `load_card_list_digit_icon_tiles_and_palettes` 成立，plate 正确。
- 2D OBJ 映射：除 `tile_2d_row_copy` 每行 +0x400 外，`card_list_screen_init` 写 DISPCNT 0x1d00（bit 6 = 0，即 2D 映射），佐证成立。8bpp 加倍：`append_8bpp_obj` plate（`asm/21:4730`）"double its low nine tile bits"，tile 0x22→0x06010880、0x24+2i→0x06010900+i*0x80 与 `081014fc` 写入地址一致。
- `081011c4`：网格槽 = row*10+col，条目 (top+row)*10+col < `[0x0202f438]` 才拷，否则不动；列表路径比较的是 i < count（不是 top+i），plate 措辞 "slot i ... when i is below the count" 准确；图像列 c 仅在 `ROM_REGION_CODE_ADDR` 高字节 0x4a 且语言=0 时为 0；源 = tile_data + image*0x480，拷 0x240 B；`zero_fill_by_halfword` 参数为字节数（`asm/21:1723`）。改名成立。
- `0810133c`：清 0x800 B；网格 3x3 块位于 (3*row+j)*32+3*col，tile 号仅对绘制格递增（条目单调，故与缩略图槽一致）；HOFS 0/VOFS 0xffd0；列表 4 块于第 0 列、行 0..11，HOFS 0xfffc。plate 正确。
- `08101454`：页 0：模式 1 → +8==0 ? 4 : 5，模式 3 → 6，其他 3；页 1：+0xa 0→7、3→9、其他 8；页 2：bit0 ? 10 : 11；页 3：+0x12≠0 ? 12 : 13。按页分派，原名 by_type 错误，改名 `load_card_frame_tiles_for_page` 成立。
- `081014e4`：`clear_card_list_slot_flag_by_index` 为 `bics [gCardListState+0x30], 1<<r0`（`asm/22:14023`），plate 正确。
- `081014fc`：类型 2 区段图标→0x06010880，i=0..5 类型 i+4、`read_card_list_field_by_row_col(s,i+1)`→0x06010900+i*0x80，均 4x2 tile。改名成立。
- `08101574`：调用方 `080fefe6` 仅在模式 0 调用；区段图标 (0x60,0x14)、六字段图标 X 0x8e+16i、Y 0x14、tile (0x24+2i)|0xc00、flags 0x40；r3=1 条件为 +0x1f bit5 且字段为负；n 个 0x9fc6 于 X 0x2a+6k、Y 0x15；0x3bf+n|0x9c00 于 0x1c0031（n=5 时 +4）；n≠5 画 0x9fc5。plate 正确，改名成立。
- `081016a4`：调用方 `080fefec` 仅在模式 1 调用；(0x28,2)、tile 0xc22、flags 0x40。原名"cursor"错误，改名成立。
- `081016c0`：模式 1：12x2 tile→0x06016a80（tile 0x354）、11 个 1x2 字形 src+k*0x40→0x060162a0+k*0x20（tile 0x315+k）、pal_gap→OBJ 调色板 11；模式 3：6 个 2x2 块 src+k*0x80→+k*0x40、0x09e315b4（pal_gap+0x20）→OBJ 调色板 11。源块大小 0x2c0/0x300/0x300 与 sheet 边界一致。改名成立。
- `08101764`：模式 1 跳过区段 0/3，模式 2 跳过 0；表基按模式选 0x09e60010/20/30，+4s；网格计数 < 区段计数时 Y+1，网格值在 Y-5、X+3 起每位 +5（仅绘制位推进），后缀在 X+5*位数+4；模式 1 差值两位 X 0x71/0x78 或 0x75、Y 0x94、0x8000 调色板 8 优先级 0；三个 flags 0x4080 精灵 X 0x48+0x20k、Y 0x90、tile 0x354+4k；模式 3 六个 flags 0x40 精灵 tile 0x354+2k。plate 与改名成立（限定措辞见修改项 3）。
- `08101a88`：d=0：颜色 1..10 取基色 2；d<0：buf[k]=base[7-((p+k-3) mod 5)]、buf1=buf3、buf2=base2；d>0：buf[10-k]=…、buf1=base2、buf2=buf7；写 OBJ 调色板 11；+0xa 自增，>29 归 0（每 6 帧一步、30 帧一周）。改名 `cycle_card_list_obj_palette11` 成立。
- `08101ba8`：模式 1 且 bit5；字形 (t/60)%10、10、(t%60)/10、t%10；tile 0x315+v|0xbc00、flags 0x8000。plate 正确。
- `08101c40`：e = u16 帧计数 − u16 +0x14，负则 +0x10000；`__divsi3((0x2a6b−e),60)`，负则 0。0x2a6b = 10859 = 180*60+59，起始显示 3:00，提案结论成立。
- `08101c94`：模式 0；v≤0x13 时 c=v/2+0x15，否则 0x1f−(v−0x14)/2，c 在 0x15..0x1f 往返；写 c|c<<5 与 0 到 0x05000162（BG 调色板 11 颜色 1、2）；+0xc >0x27 归 0（40 帧一周）。改名成立。
- `08101d0c`：i=0..8；非模式 3 且 hidden_flags[s*9+i]≠0 画 0x8f4f；否则 `+0x1a24+s*18+2i` 的值以 1000..1 四位、前导零跳过、左对齐每位 4 px，>99 时起点 −2。`build_deck_slot_count_table`（`08103a84..08103ab4`）按卡类/等级分档把副本数累加到该表，"category" 成立。改名成立。
- `080fffc4` 订正 plate：与 `080fffca..08100040` 逐句一致（panel 基值 4/9/12/0x11 加区段、+0=15 后 `draw_card_list_text_tilemap`、+2/+4=15 后 `redraw_card_list_entry_rows`、再两个载入函数）。

### 表项数与 carve

- 表项数由消费者证实：`card_list_section_count_xy*` 各 4 对（模式 1 只用 s=1,2，模式 2 用 s=1..3）；`card_list_mode3_marker_xy` k=0..5 6 对；`card_list_deck_timer_digit_xy` 4 对；`card_list_category_count_xy` 9 对；`card_list_category_count_hidden_flags` 下标 s*9+i 共 36 半字。0x30+0x18+0x10+0x24+0x48 = 0xC4，与原 `.incbin` 一致。
- 在临时副本上运行 carve.py：第一次 7 处修改，第二次 0 处（幂等）；无 CR，UTF-8。用 devkitARM `as/ld/objcopy` 汇编临时 `rom.s`，输出 SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`，与原 ROM 一致；`nm` 显示 11 个标签地址（`09e246d4`、`09e25674`、`09e25934`、`09e25c34`、`09e60010/20/30/40/58/68/8c`）与 `target_labels` 一致。临时目录已删除。

## 状态: NEEDS_FIX

## 修改清单

### #1 — C8 — 订正 `080fefaa` render_card_list_frame_tail plate（Seg-2 遗留，本段改名使其失真）

依据：`080fefd4..080ff01c`：`render_card_list_row_sprites_oam`；模式 0 `draw_card_list_section_icon_sprites`（`080fefe6`），模式 1 `draw_card_list_section_icon_sprite_mode1`（`080fefec`）；`draw_card_list_section_count_sprites`；模式 1 `cycle_card_list_obj_palette11`，再按 `+0x16` bit 5 `render_deck_timer_digits_oam`；模式 0 `pulse_card_list_bg_palette11_color`；`draw_card_list_category_count_sprites`；`render_card_list_scrollbar_oam`。

在 plan.py `PLATES` 中新增 `0x080fefaa`，文本取当前 plate 全文，只把
"Draw the row, slot, cursor and highlight sprites and the mode-specific palette and digit sprites."
替换为
"Call render_card_list_row_sprites_oam; in mode 0 call draw_card_list_section_icon_sprites and in mode 1 draw_card_list_section_icon_sprite_mode1; call draw_card_list_section_count_sprites; in mode 1 call cycle_card_list_obj_palette11 and, with gCardListState+0x16 bit 5, render_deck_timer_digits_oam; in mode 0 call pulse_card_list_bg_palette11_color; then call draw_card_list_category_count_sprites and render_card_list_scrollbar_oam."
其余句子不变（ASCII）。

### #2 — C8 — 订正 `080fdef4` card_list_screen_init plate 尾部（Seg-1 遗留）

依据：`080fe170..080fe29a`。旧句漏掉 BG3 面板、缩略图、区段图标、模式 tile 等调用，"slots"/"frame tiles" 是旧误名语义，"reset the scroll state" 实为 `reset_card_list_cursor_cache` 与清 `gCardListView+0xa`（调色板循环计数）。

在 plan.py `PLATES` 中新增 `0x080fdef4`，文本取当前 plate 全文，只把
"Then draw the mode labels, slots and entry row, load card_list_bg_palette_9 and the frame tiles, upload pack_banner_obj_palette to BG palette RAM and reset the scroll state. Return 1."
替换为
"Then call render_deck_count_diff_label (mode 1) or render_game_text_centered_label (mode 3) and select_card_list_section_entries, set gCardListView+0 to 0x3f (modes 1 and 3) or 0x1f and call draw_card_list_text_tilemap, set +2 and +4 to 15 and call redraw_card_list_entry_rows. Copy card_list_bg_palette_9 to BG palette 9 and call load_card_list_digit_icon_tiles_and_palettes. Draw BG3 panels by mode: mode 0 panel 0 on page 0, otherwise 1 or 2 (gCardListState+0x16 bit 6), then panel 3 and 4 plus section; mode 1 panel 8 or 9 (bit 5) and 9 plus section; mode 2 panel 12 and 12 plus section; mode 3 panel 16 and 17 plus section. Call load_card_list_thumbnail_tiles and setup_card_list_bg2_tilemap, copy 0x120 bytes of pack_banner_obj_palette to BG palette RAM and clear color 0, call load_card_frame_tiles_for_page, load_card_list_section_icon_tiles, load_card_list_mode_obj_tiles and reset_card_list_cursor_cache, and clear gCardListView+0xa. Return 1."

#1、#2 同时：把 plan.py:406 的 `assert seg_entries | {0x080fffc4} == set(PLATES)` 改为 `{0x080fffc4, 0x080fdef4, 0x080fefaa}`；提案 §四 删去"建议后续订正"小节，改为"已在本 plan 订正"并列出两份新 plate 全文。

### #3 — C12 — 两份 plate 的偏移常量缺 `gCardListState+` 限定

- `PLATES[0x08101a88]`："let d = CARD_LIST_DECK_COUNT_OFFSET - CARD_LIST_COUNT_SLOT5_OFFSET" → "let d = gCardListState+CARD_LIST_DECK_COUNT_OFFSET minus gCardListState+CARD_LIST_COUNT_SLOT5_OFFSET"。
- `PLATES[0x08101764]`："When CARD_LIST_GRID_COUNT_TABLE_OFFSET[s] is below" → "When gCardListState+CARD_LIST_GRID_COUNT_TABLE_OFFSET[s] is below"；"a nonzero |CARD_LIST_DECK_COUNT_OFFSET - CARD_LIST_COUNT_SLOT5_OFFSET|" → "a nonzero |gCardListState+CARD_LIST_DECK_COUNT_OFFSET - gCardListState+CARD_LIST_COUNT_SLOT5_OFFSET|"。

### #4 — C12/C13 — 提案 §一 自动名计数

提案第 5 行 "自动名 `DAT_`×112、`PTR_<sym>_`×12" 改为 "`DAT_`×110、`PTR_<sym>_`×14"（源码 `^DAT_[0-9a-f]{8}:` 110 个，`^PTR_…_[0-9a-f]{8}:` 14 个：gSettings/card_image_index/card_mini_frame_tile_data/BG2HOFS/card_mini_frame_pal_gap 各 2，pal_128/pal_144/pal_main/gPrng 各 1）。

完成后：重跑 `python output/ghidra-runs/F22-Seg-4/plan.py`；同步提案 §四 plate 与 §九 计数（plates=18）；再跑只读 `ApplyPlan.py check F22-Seg-4`，确认 `[PASS]` 且 `plates=18`。carve.py 无需改动。

### 非阻塞备注

- `data/card-mini-frame-palette.s:3` 头注释 "card_list_screen_init (FUN_080fdef4 → FUN_081011c4) 4 次 memcpy" 有误（调色板由 `load_card_list_digit_icon_tiles_and_palettes` 载入），也写了 FUN_ 旧名；不属本段 plan 范围，可在落地时顺手订正。
- `08101574`/`081016a4` plate 的 "Mode 0"/"Mode 1" 来自调用方条件（函数体本身不判模式），事实成立。

## Reviewer Verdict: F22-Seg-4 = NEEDS_FIX(4 items)

## Mode A 复审

复审对象：fixer Mode A 修订后的提案（SHA256 `b6e36c37e6e387cf4d9b433990b858401885c1add065caee57d72de0082e130c`）、`plan.json`（SHA256 `d359f8da9b996eb3dffdb84e7097061c70d22fc0ad0f8724c8b617e8ff860134`）、`carve.py`（SHA256 `07e3f532e0343dc2f426b5a2c9e0a7ee716ea19ec17ffae0a4aa3f2870df6512`）。

|项|结果|核验|
|---|---|---|
|#1 `080fefaa` plate|✅|plan.json 新增该 plate；与 `asm/22` 现 plate 比对，旧句前后文本逐字保留，仅旧句被替换为评审给出的调用序列文字（与 `080fefd4..080ff01c` 一致）。|
|#2 `080fdef4` plate|✅|同法比对：前缀与结尾逐字保留，尾句替换为评审文字（与 `080fe170..080fe29a` 一致）。`plan.py:409` 断言已改为 `{0x080fffc4, 0x080fdef4, 0x080fefaa}`；提案 §四 改为“已在本 plan 订正”并列出新 plate。|
|#3 偏移限定|✅|`08101a88` 为 "d = gCardListState+CARD_LIST_DECK_COUNT_OFFSET minus gCardListState+CARD_LIST_COUNT_SLOT5_OFFSET"；`08101764` 两处均已加 `gCardListState+`。|
|#4 计数|✅|提案第 5 行为 `DAT_`×110、`PTR_<sym>_`×14，与源码一致。|
|carve 注释步骤|✅|新步骤仅在无路径参数（真实落地）或设 `CARVE_COMMENT_ROOT`（测试）时执行，带路径参数时不碰真实文件（复核后真实 `data/card-mini-frame-palette.s`、`export_card_mini_frame.py` 未变）。在临时副本上：第一次 rom.s 7 处 + 注释 2 处，第二次 0 + 0（幂等）；data 文件 CRLF 保持，生成器仍可被 Python 解析，第 189 行模板与 data 第 3 行替换后文本相同，重导出结果与 carve 后文件一致。原/新 data 文件单独汇编后二进制相同；临时 rom.s 完整汇编 SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`，与原 ROM 一致。临时目录已删除。|
|回归|✅|slots 124（ROM 字值全部相符）、pins 32、renames 11、target_labels 21、new_equates 41、plates 18；全部 plate/EOL 为 ASCII，无 `FUN_/DAT_/PTR_/DWORD_` 与旧函数名；提案无零容忍词；`check.log` 为 `[PASS] check slots=124 labels=21 renames=11 plates=18 Program_writes=0`。|

非阻塞：`tools/rom-export/export_card_mini_frame.py:20` 文档字符串仍写 "card_list_screen_init (FUN_080fdef4 → FUN_081011c4) 4 次 memcpy"，不影响生成结果，可在落地时顺手订正。

## 状态: PASS

## Reviewer Verdict: F22-Seg-4 = PASS

## 落地验收（2026-12-12）

- 写入前完整备份工程（`.rep.bak-20261212-f22-seg4-db15`、`.gpr.bak-20261212-f22-seg4`），`ref_scan.py snapshot` 段内 0 个原始块。只读检查通过后 `apply`：124 个池槽、60 个 equate 绑定、58 条 USER DATA 引用、21 个新标签、11 个函数改名、18 份 plate、5 处注释记号同步。
- 首次投影因 equate 已导出符号的槽再钉住时断言过严而中止（未写源码）；放宽为“仅数值操作数需核对原值”后从投影步续跑，Ghidra 状态未变。冲突为零，32 项钉住。
- `carve.py`：`asm/rom.s` 7 处改动；调色板数据头注释及其导出模板 `tools/rom-export/export_card_mini_frame.py` 同步现名。`constants/rom_data.inc` 新增 10 个合并资源内标签，`constants/card_list.inc` 新增 41 个常量。
- `verify_rom_labels.py --apply` 隔离构建 44 步 PASS；`export_all.py` 44/44，`fc /b` 无差异，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。`ref_scan.py diff` 无新增原始块。CSV 同步 11 行，`doc/dev/eval/` 写入 18 份 plate、段外 2 份记号同步。

本地验收记录位于 `output/ghidra-runs/F22-Seg-4/`。
