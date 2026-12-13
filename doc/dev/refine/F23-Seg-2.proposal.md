# Refine Proposal: F23-Seg-2  [0x08108788..0x08109608)

模块 `asm/23_sound_cardlist_libc.s`（L1968..L3921），路线图见 `doc/dev/refine/23_sound_cardlist_libc.md`。计划单一来源 `output/ghidra-runs/F23-Seg-2/plan.py`（生成 `plan.json`），carve 脚本 `output/ghidra-runs/F23-Seg-2/carve.py`。只读检查 `check.log`：`[PASS] check slots=117 labels=6 renames=24 plates=25 Program_writes=0`（另有 label_renames 13 项、eol_set 1 项，预检通过），待替换注释 12 处。

## 段测绘

- 函数入口 25 个（Ghidra 原生）：`08108788` tick_card_list_scene_mode2_init、`0810890c` init_card_list_bg_scroll、`0810893c` return_one_puzzle_card_list_stub（asm 标签带 GAS 后缀 `__0810893c`）、`08108940` tick_card_list_scene_mode0_exit、`0810899c` clear_card_display_work_buf、`081089d4` return_one_puzzle_deck_init_stub（`__081089d4`）、`081089d8` transition_banlist_pass_to_card_list、`08108ac0` enter_deck_edit_page、`08108b38` init_deck_edit_card_list_scene、`08108c4c` init_puzzle_deck_edit_card_list、`08108cdc` tick_deck_edit_card_list_scene、`08108d70` init_card_list_scene_bg_for_deck_edit、`08108da0` return_one_deck_edit_stub、`08108da4` tick_deck_edit_card_list_frame、`08108eb8` init_card_list_scene_bg_with_scroll_reset、`08108ee8` return_one_deck_edit_input_stub、`08108eec` tick_deck_edit_name_input_frame、`08108f80` init_card_list_scene_for_deck_slot、`08108fd4` return_one_card_info_stub、`08108fd8` tick_card_info_display_frame、`08109034` return_one_card_list_main_stub、`08109038` return_one_puzzle_deck_init_stub、`0810903c` dispatch_card_stats_text_render、`08109300` render_card_frame_slot_to_vram、`081095e8` clear_card_list_slot0_and_mode_bits。
- word 122 个：池槽 117 个（全部 `DAT_`/`PTR_` 自动名，无 equate、无 EOL），跳表项 5 个（0x08108ddc，`switchD_08108dd2`）。
- 原始块 1 处：`.byte 0x01, 0x20, 0x70, 0x47`，`0x081092fc..0x08109300`（L3511，`ref_scan.py --range` 未列出，按下文单独分类）。

## 数据块分类 (Rule 2/3)

| 块 | ref-scan | 判定 | 理由 |
|---|---|---|---|
| 0x081092fc 4 B | `ZERO 0x81092fc +0x4 : label=None`，`blocks=1 REFERENCED=0 NEEDS_REVIEW=0 ZERO=1`；`--expect-zero` 退出码 0 | §5.1 | 静态解码 `movs r0,#1; bx lr`，紧接 `handle_card_list_option_grid_input` 的 `bx r1`（0x081092fa）之后、`open_card_list_option_grid`（0x08109300）之前 |

`ref_scan.py scan --module asm/23_sound_cardlist_libc.s --range 0x08108788 0x08109608` 输出 `blocks=0`（该工具不列 `.byte`），故另行扫描：

- 独立扫描（`ref_scan.py` 只索引 0x08200000 以下）：全 ROM 每个 2 字节对齐偏移读 u32，与 0x081092fc..0x081092ff（原值与 +1）比较，命中 0；0x08000000..0x08200000 的 Thumb BL 目标落入该块者 0；0x08108300..0x0810a300 内 B/Bcond 目标落入该块者 0；源码中该块无标签，按名引用为 0。

段外 ROM 数据（全 ROM 对齐 word 扫描 0x09e60a8c..0x09e6118c 与本段读取的其他 0x09e… 目标）：

- `0x09e60a8c`：仅 `08108b18`（enter_deck_edit_page）引用。13 个 word：12 个 Thumb 函数指针（0x08108b39..0x08108fd9）+ 0（下标 12）。项数依据：本段各步骤函数写入的步骤号为 1、2、3、4、6、7、9、10、12（`(old & 0xc03f) | step << 6`，见各槽 EOL），最大者 12 由步骤 2（`08108cb8` `adds r3,#0xfc` 得 0x300）写入且该项为 0，`enter_deck_edit_page` 遇空项返回 1（08108ad8..08108ada、08108b30）；下标 13 起（0x09e60ac0）是选项格框记录 +0xc 指向的回答值数组。→ carve 为 `deck_edit_page_step_fns`。
- `0x09e60cc8` / `0x09e60e44`：本段 `081090b0`/`08109340` 与 `0810910c`/`081094c0` 引用（Seg-3 另有 4 处）。各 19 条 20 B 记录：`open_card_list_option_grid_for_page` 传入的框号为 1..9、0xa、0xb、0xc、0xd..0x12（`asm/22_cardlist_scene.s` 080ff5bc、080ff5f4、080ff628、080ff69e..080ff70c、080ff77c..080ff790），最大 0x12 → 19 条；0x09e60cc8 + 19×20 = 0x09e60e44 恰为第二表起点，0x09e60e44 + 19×20 = 0x09e60fc0 为另一张被 0x08109898 等引用的表起点。→ carve 为 `card_list_option_grid_frames_ja` / `_intl`。
- `0x09e60ac0..0x09e60cc8`：两表记录的 +0xc / +0x10 指针目标（38 条指针，均落在此区），两段各 0x104 B，各记录 +0x10 − +0xc 恒为 0x104，每段跨度 = 列数×行数×2。→ carve 为 `card_list_option_grid_cell_values`（s16 回答值）与 `card_list_option_grid_cell_strs`（game string ID；Seg-3 的 08109b64、08109e9e 以 +0x10 取值调用 `game_str_id_to_row`），记录内指针写成 `label+偏移`。
- `0x09e26334`：仅 `081094c8` 引用，`asm/rom.s:1274` 已是独立 `.incbin 0x1E26334, 0x280`（注释“由 0x081094c8 引用（F23），未结构化”）。`copy_bytes_by_halfword(0x06009400, 0x09e26334, 0x280)` = 20 个 4bpp tile → 加标签 `card_list_option_grid_frame_tiles`。
- `0x09e315fa`：仅 `081095e4` 引用，位于生成文件 `data/card-mini-frame-palette.s` 的 `card_mini_frame_pal_gap`（0x09e31594，0x80 B）内 +0x66。不改生成文件，槽用 KEEP + pin `card_mini_frame_pal_gap+0x66`（plan.py 断言 pal_128/pal_144 各 0x20 B、pal_gap 0x80 B，且 0x09e31554+0x40+0x66 等于 ROM word）。
- 另：0x09e60ca1（0x08a70b70 处）与 0x09e60f81（0x09f273f8 处）两个奇值命中落在 cell_strs 数组与 intl 记录内部，不在任何结构起点；carve 不改字节，不影响二者。

## 关键结构证据 (R6)

- **两张页面步骤表同构（high）**：`enter_deck_edit_page` 08108ac2..08108b36 与 Seg-1 的 `enter_forb_ltd_lists_page` 逐条相同（取 gPrng+0x204 位 13:6、`invoke_r0`、空项返回 1、非零结果清 +0x204 位 21:14 / +0x206 位 13:6 / +0x207 位 7:6 / +0x208 位 5:0）。两表都按“init / 逐帧 / 返回 1 桩”三项一组：禁卡表 (0,1,2)(3,4,5)(6,7,8)+空 9；Deck Edit (0,1,2)(3,4,5)(6,7,8)(9,10,11)+空 12。第三项除两组首组外均为 `movs r0,#1; bx lr`，本段所有步骤函数都不写入步骤 5/8/11。
- **禁卡表页（high）**：步骤 1（08108788）按卡表出口码 gCardListState+2 分派（081087a2..081087bc）：1 置 gPrng+0x244 bit 2 → 步骤 2；2 → 列表种类 +0x18 = 6（“Change Forbidden/Limited Card List”，`constants/card_list.inc:153`），光标行按 gSettings 位 9:4（`GSETTINGS_BANLIST_INDEX_CLEAR_MASK` 0xfffffc0f，`constants/card_info.inc:2918`）在 +0x26 内建表号字节中查找（081087d8..0810884a），>9 时为 b−10+内建数（08108858..08108864）→ 步骤 3；3 → apply_blend_fadeout_flat → 步骤 6；其他清 bit 2 → 步骤 2。步骤 3/4 为选择列表显示初始化与逐帧（`init_card_list_scene_display_and_cursor` 即选择场景显示与光标初始化，`asm/22_cardlist_scene.s:14113` plate），步骤 4 关闭后恢复 +4、置 gPrng+0x244 bit 0、回步骤 0（08108958..08108988）。步骤 6 清 gMenuTextTileBuffer 0x204 B（F22 已记该处为密码输入禁卡表块，`asm/22_cardlist_scene.s:14897` EOL）→ 步骤 7：`dispatch_banlist_pass_input_frame(gMenuTextTileBuffer)` 完成后，gPrng+0x23a bit 0 清 → 种类 5（Save），光标置首个未保存自定义槽 → 步骤 3；置位 → 回步骤 0（081089f0..08108aa8）。gPrng+0x23a bit 0 的“未提交”含义与 dispatch_card_list_scene_state 名称输入一致（`asm/22_cardlist_scene.s:14398` plate）。
- **Deck Edit 页（high）**：步骤 0 模式 +0 = 0、区段 +4 = 1（08108b6c..08108b70，`movs r1,#1; mov r8,r1`），清 gPrng+0x244 **bit 0**（08108bf6..08108bfe，`movs r0,#2; rsbs` = 0xfffffffe），旧 plate 的“bit1”“256 halfword”有误（zero_fill 长度 0x80 字节）。步骤 1 出口码 1 → 种类 0（Deck Menu）→ 步骤 3；其余 → 步骤 2（保存卡组、选项、SRAM，置步骤 12 结束）。步骤 4 按菜单结果 +0x1e 跳表：1..4 → 种类 r（种类 1 光标置首个无效条目即空槽，2..4 置首个有效条目，08108e12..08108e3a）→ 步骤 6；0 → 恢复 +4、置 0x244 bit 0 → 步骤 0。步骤 7 按选择结果 +0x20：1（START 查看）→ 步骤 9；其他 → +0x1a = 种类、种类 = 0 → 步骤 3。步骤 9 模式 +0 = 2、`load_deck_record_into_card_list(种类 == 4, +0x22)` → 步骤 10；步骤 10 结束后 `restore_card_list_from_deck_snapshot`、模式 0 → 步骤 6。故原名中的 name_input、card_info、deck_slot、puzzle 均无代码依据。
- **gCardListState+0x1a（high）**：三处写 0xffff、配方列表取消时写原种类（08108f4a..08108f4e）；`init_card_list_scene_display_and_cursor` 在 +0x1a >= 0 时把 1/2/3/4 映射为菜单项并预置光标行（`asm/22_cardlist_scene.s:14113` plate、08104736..08104778）。新建 `CARD_LIST_PREV_KIND_NONE`。
- **选项格框（high）**：`render_card_frame_slot_to_vram`（08109300）按框号 f 取 20 B 记录（日文/其他语言两表，0810931c..0810934e），拷 20 个框 tile 到 BG tile 0xa0（08109350..08109358），按格回答值 >= 0 拷 16x16 8bpp 图标到 OBJ tile 0x80 起（0810937c..081093ba），在 BG1 tilemap（BG_SCREENBLOCK_29_BASE）画 (2c+2)×(2r+2) 边框：(0,0)=0xb0a0、(0,2c+1)=0xb0a1、(2r+1,0)=0xb0a2、(2r+1,2c+1)=0xb0a3、上边 0xb0a4、下边 0xb0a5、左边 0xb0a6、右边 0xb0a7（081093d2..081094b8），每格 2x2 底块 0xa8+4k（k = 当前值格取 +5，否则 +4，081094ec..08109576）；置 +0x38 = f、+0x40/+0x42 初始列行、+0x1e bit 3/6（08109594..081095be）。该布局与 F22 消息框的 `CARD_LIST_MSG_FRAME_*`（0xa1 上边、0xa2 右上、0xa3 左边…，`constants/card_list.inc:162..169`）不同，故新建 `CARD_LIST_OPTION_GRID_*_ENTRY`。`dispatch_card_stats_text_render`（0810903c）是打开后的逐帧输入：A 取格回答值写 +0x44 并置 bit 5（负值格报错音 2），B 写 0xffff 并置 bit 5，方向键环绕移动并置 bit 6，再画各格图标精灵与光标（08109088..081092e6）。调用链：`tick_card_list_input_and_render` 在 +0x1e bit 3 时调 080ff7e0 → 0810903c，bit 5 后读 +0x44、调 081095e8 关闭、按 +0x38 分派（`asm/22_cardlist_scene.s:834..860`）。与“卡片统计文字渲染”“卡帧槽 VRAM 渲染”无关。

## 符号化计划

统计：EQ 47、REF 66、KEEP 4；pin 9（KEEP 4 + 跳表项 5）。新增 USER 标签 6（全部由 carve 在 `asm/rom.s` 定义）。

### 新建 equate（10，追加到 `constants/card_list.inc`）

| 名称 | 值 | 说明 |
|---|---|---|
| CARD_LIST_PREV_KIND_NONE | 0xffff | gCardListState+0x1a 无前一列表种类 |
| CARD_LIST_CUSTOM_BANLIST_SLOT_BIAS | 0xfff6 | u16 −10：禁卡表号 b → 自定义槽 b−10 |
| CARD_LIST_OPTION_GRID_ICON_OBJ_TILES_VRAM | 0x06011000 | 选项格框格图标 OBJ tile 0x80 起 |
| CARD_LIST_OPTION_GRID_TL_ENTRY / _BL_ / _TOP_ / _BOTTOM_ / _LEFT_ / _RIGHT_ENTRY | 0xb0a0 / 0xb0a2 / 0xb0a4 / 0xb0a5 / 0xb0a6 / 0xb0a7 | 选项格框边框 tilemap 项（调色板 11） |
| CARD_LIST_BG_PALETTE11_COLOR3_RAM | 0x05000166 | BG 调色板 11 第 3 色起 13 色 |

现有同值者语义不符：0x06011000 的 `CARD_LIST_SORT_POPUP_ICON_OBJ_TILES_VRAM`（Seg-1 排序键浮窗）、`ICON_SLOT_OBJ_TILE_VRAM_BASE`、`OPP_CARD_LABEL_TILE_VRAM_A`；0xb0a0/0xb0a2/0xb0a5..0xb0a7 的 `CARD_LIST_MSG_FRAME_*`（消息框 9 tile 布局）；0xffff 的 `CARD_LIST_CURSOR_CACHE_NONE` 等。0x05000166、0xfff6 无现有 equate（`BG_PALRAM_SLOT_11_BASE` 为 0x05000160）。

### 复用 equate（11）

GSETTINGS_OFFSET、GPRNG_STEP_CTR_MASK、GPRNG_MAIN_MENU_LAYOUT_FLAGS_OFFSET（gPrng+0x23a，同 F22-Seg-8）、NAME_INPUT_PAGE_STATE_CLEAR、GPRNG_PACK_PAGE_HIGH_U16_OFFSET、GPRNG_PACK_PAGE_HIGH_U8_OFFSET（后三者同 Seg-1 enter_forb_ltd_lists_page）、CARD_LIST_STATE_SIZE、CARD_LIST_OPTIONS_SAVE_OFFSET、CARD_LIST_MESSAGE_ANSWER_NONE（+0x44 取消值）、CARD_LIST_BG1_PANEL_TILES_VRAM（BG tile 0xa0 框 tile 区）、CARD_LIST_TILEMAP_PAL11。

### 新增 USER 标签（6，carve 定义）

`deck_edit_page_step_fns` 0x09e60a8c、`card_list_option_grid_cell_values` 0x09e60ac0、`card_list_option_grid_cell_strs` 0x09e60bc4、`card_list_option_grid_frames_ja` 0x09e60cc8、`card_list_option_grid_frames_intl` 0x09e60e44、`card_list_option_grid_frame_tiles` 0x09e26334。REF 复用现有 USER 标签：gCardListState、gCardListView、EWRAM_BASE、gPrng、gMenuTextTileBuffer、gVijaState、gCardListFontBuf。

### pin

- KEEP：`switchD_08108dd2__switchdataD_08108ddc`（08108dd8）、`BG_SCREENBLOCK_29_BASE`（081094d0、081095dc，导出器不解析 VRAM 字）、`card_mini_frame_pal_gap+0x66`（081095e4）。
- 5 个跳表项钉到 asm 中现有 ANALYSIS 标签：0x08108ddc..0x08108dec → `switchD_08108dd2__caseD_0,1,2,3,4`。
- EQ/REF 槽不加 pin（equate/标签已能渲染）。VRAM/PALRAM 值的 EQ 槽（0x06009400、0x06011000、0x05000166）由 equate 渲染。

### 槽表（117）

|槽|值|类|名称 / pin|标签|EOL|
|---|---|---|---|---|---|
|081087c0|0202a4d0|REF|gCardListState|lit_gcardliststate_87c0|r5: exit code +2; code 2 sets kind +0x18 = 6, +0x1a, +0x1c = section +4; +0x24 offered banlist count, +0x26 their numbers.|
|08108804|0000ffff|EQ|CARD_LIST_PREV_KIND_NONE|lit_card_list_prev_kind_none_8804|Exit code 2: +0x1a = none, so the Change banlist picker presets no menu row.|
|08108808|02000000|REF|EWRAM_BASE|lit_ewram_base_8808|Current banlist: EWRAM base of gSettings.|
|0810880c|00006c2c|EQ|GSETTINGS_OFFSET|lit_gsettings_offset_880c|Current banlist b = gSettings bits 9:4 (0..9 built-in, 10+ custom slot b - 10).|
|08108810|0202f3c0|REF|gCardListView|lit_gcardlistview_8810|r6: cursor row +0x24 = index of b among the offered built-in banlists (0 if absent), top row +0x26 = 0.|
|08108814|03000040|REF|gPrng|lit_gprng_8814|r7: step field halfword at +0x204.|
|0810884c|0202a4d0|REF|gCardListState|lit_gcardliststate_884c|Scan loop: +0x24 count and byte list +0x26 of the offered built-in banlist numbers.|
|08108850|02000000|REF|EWRAM_BASE|lit_ewram_base_8850|Scan loop: EWRAM base of gSettings.|
|08108854|00006c2c|EQ|GSETTINGS_OFFSET|lit_gsettings_offset_8854|Scan loop: compare each offered number with gSettings bits 9:4.|
|08108880|0202f3c0|REF|gCardListView|lit_gcardlistview_8880|b above 9: cursor row +0x24 = b - 10 + gCardListState+0x24 (custom slot row).|
|08108884|0000fff6|EQ|CARD_LIST_CUSTOM_BANLIST_SLOT_BIAS|lit_card_list_custom_banlist_slot_bias_8884|u16 -10: banlist number b (gSettings bits 9:4) to custom slot b - 10, added to the built-in count.|
|08108888|03000040|REF|gPrng|lit_gprng_8888|r7: step field halfword at +0x204 (path b above 9).|
|0810888c|ffffc03f|EQ|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_888c|Exit code 2: (old & 0xc03f) \| 0xc0 = step 3 (init_banlist_picker_display).|
|081088b8|03000040|REF|gPrng|lit_gprng_88b8|Exit code 3: step field halfword at +0x204.|
|081088bc|ffffc03f|EQ|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_88bc|Exit code 3: (old & 0xc03f) \| 0x180 = step 6 (clear_banlist_pass_input_buffer).|
|081088d0|03000040|REF|gPrng|lit_gprng_88d0|Exit code 1: set byte +0x244 bit 2, then step 2.|
|081088fc|03000040|REF|gPrng|lit_gprng_88fc|Other exit codes: clear byte +0x244 bit 2, then step 2.|
|08108900|ffffc03f|EQ|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_8900|(old & 0xc03f) \| 0x80 = step 2 (finish_card_list_page_and_save_options).|
|08108934|03000040|REF|gPrng|lit_gprng_8934|Step field halfword at +0x204.|
|08108938|ffffc03f|EQ|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_8938|(old & 0xc03f) \| 0x100 = step 4 (tick_banlist_picker_frame).|
|08108990|0202a4d0|REF|gCardListState|lit_gcardliststate_8990|Picker closed: section +4 = saved section +0x1c.|
|08108994|03000040|REF|gPrng|lit_gprng_8994|Set byte +0x244 bit 0 (step 0 keeps the card list state), then the step field at +0x204.|
|08108998|ffffc03f|EQ|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_8998|old & 0xc03f = step 0 (init_card_list_scene_state rebuilds the banlist list display).|
|081089c8|0202a2c0|REF|gMenuTextTileBuffer|lit_gmenutexttilebuffer_89c8|0x204 bytes cleared: banlist block filled by the password input (dispatch_banlist_pass_input_frame).|
|081089cc|03000040|REF|gPrng|lit_gprng_89cc|Step field halfword at +0x204.|
|081089d0|ffffc03f|EQ|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_89d0|(old & 0xc03f) \| 0x1c0 = step 7 (tick_banlist_pass_input_frame).|
|08108a1c|0202a2c0|REF|gMenuTextTileBuffer|lit_gmenutexttilebuffer_8a1c|Argument of dispatch_banlist_pass_input_frame: the 0x204-byte banlist block being entered.|
|08108a20|02029eb0|REF|gVijaState|lit_gvijastate_8a20|OBJ shadow pointer argument of reset_obj_palette_vram_and_list.|
|08108a24|0202f440|REF|gCardListFontBuf|lit_gcardlistfontbuf_8a24|Stored at gFontJpCtx+0 by store_ewram_ctx_ptr_and_clear_mode_flags.|
|08108a28|03000040|REF|gPrng|lit_gprng_8a28|r2: input flag byte +0x23a; step field +0x204, byte +0x244.|
|08108a2c|0000023a|EQ|GPRNG_MAIN_MENU_LAYOUT_FLAGS_OFFSET|lit_gprng_input_flags_offset_8a2c|Bit 0 set: input not committed, back to step 0; clear: open the Save banlist picker.|
|08108a30|0202a4d0|REF|gCardListState|lit_gcardliststate_8a30|r4: kind +0x18 = 5, +0x1a, +0x1c = section +4; scan starts at +0x24 (first custom slot).|
|08108a34|0000ffff|EQ|CARD_LIST_PREV_KIND_NONE|lit_card_list_prev_kind_none_8a34|+0x1a = none: the Save banlist picker presets no menu row.|
|08108a58|0202f3c0|REF|gCardListView|lit_gcardlistview_8a58|Cursor row +0x24 = first unsaved custom slot (else gCardListState+0x24), top row +0x26 = 0.|
|08108a5c|0202a4d0|REF|gCardListState|lit_gcardliststate_8a5c|No free slot: the row falls back to +0x24 (the built-in count).|
|08108a80|03000040|REF|gPrng|lit_gprng_8a80|Step field halfword at +0x204.|
|08108a84|ffffc03f|EQ|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_8a84|(old & 0xc03f) \| 0xc0 = step 3 (init_banlist_picker_display).|
|08108ab0|0202a4d0|REF|gCardListState|lit_gcardliststate_8ab0|Not committed: section +4 = saved section +0x1c.|
|08108ab4|ffffc03f|EQ|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_8ab4|After setting gPrng+0x244 bit 0: old & 0xc03f = step 0.|
|08108b18|09e60a8c|REF|deck_edit_page_step_fns|lit_deck_edit_page_step_fns_8b18|Step function = table[gPrng+0x204 bits 13:6]; the null entry 12 returns 1.|
|08108b1c|03000040|REF|gPrng|lit_gprng_8b1c|r5: page step fields at +0x204..+0x208.|
|08108b20|ffc03fff|EQ|NAME_INPUT_PAGE_STATE_CLEAR|lit_name_input_page_state_clear_8b20|Step returned nonzero: clear bits 21:14 of the word at gPrng+0x204.|
|08108b24|00000206|EQ|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|lit_gprng_pack_page_high_u16_offset_8b24|Then the halfword at gPrng+0x206.|
|08108b28|ffffc03f|EQ|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_8b28|Clear bits 13:6 of the gPrng+0x206 halfword.|
|08108b2c|00000207|EQ|GPRNG_PACK_PAGE_HIGH_U8_OFFSET|lit_gprng_pack_page_high_u8_offset_8b2c|Byte gPrng+0x207 &= 0x3f, then byte gPrng+0x208 &= 0xc0.|
|08108c28|0202f3c0|REF|gCardListView|lit_gcardlistview_8c28|0x80 bytes cleared.|
|08108c2c|03000040|REF|gPrng|lit_gprng_8c2c|r9: byte +0x244 bit 0 set keeps the card list state (cleared at the end); +0x204 step field.|
|08108c30|0202a4d0|REF|gCardListState|lit_gcardliststate_8c30|Fresh state: cleared, mode +0 = 0, section +4 = 1, +0x16 bits 0..4 from the saved options.|
|08108c34|00004ee4|EQ|CARD_LIST_STATE_SIZE|lit_card_list_state_size_8c34|zero_fill_by_halfword byte count of gCardListState.|
|08108c38|02000000|REF|EWRAM_BASE|lit_ewram_base_8c38|Saved card list options byte at EWRAM_BASE+0x6c30.|
|08108c3c|00006c30|EQ|CARD_LIST_OPTIONS_SAVE_OFFSET|lit_card_list_options_save_offset_8c3c|Bits 0..4 copied to gCardListState+0x16 bits 0..4.|
|08108c40|02029eb0|REF|gVijaState|lit_gvijastate_8c40|OBJ shadow pointer argument of reset_obj_palette_vram_and_list.|
|08108c44|0202f440|REF|gCardListFontBuf|lit_gcardlistfontbuf_8c44|Stored at gFontJpCtx+0 by store_ewram_ctx_ptr_and_clear_mode_flags.|
|08108c48|ffffc03f|EQ|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_8c48|Halfword gPrng+0x204 = (old & 0xc03f) \| 0x40: step 1.|
|08108cc8|02000000|REF|EWRAM_BASE|lit_ewram_base_8cc8|Saved card list options byte at EWRAM_BASE+0x6c30.|
|08108ccc|0202a4d0|REF|gCardListState|lit_gcardliststate_8ccc|+0x16 bits 0..4 copied to the saved options byte (bits 7:5 kept).|
|08108cd0|00006c30|EQ|CARD_LIST_OPTIONS_SAVE_OFFSET|lit_card_list_options_save_offset_8cd0|Saved options byte receiving gCardListState+0x16 bits 0..4.|
|08108cd4|03000040|REF|gPrng|lit_gprng_8cd4|Halfword +0x204 page step field.|
|08108cd8|ffffc03f|EQ|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_8cd8|(old & 0xc03f) \| 0x300: step 12, the null entry that ends the page.|
|08108d34|0202a4d0|REF|gCardListState|lit_gcardliststate_8d34|r4: exit code +2; code 1 sets kind +0x18 = 0 (Deck Menu), +0x1a, +0x1c = section +4.|
|08108d38|0000ffff|EQ|CARD_LIST_PREV_KIND_NONE|lit_card_list_prev_kind_none_8d38|Exit code 1: +0x1a = none, the Deck Menu cursor starts on row 0.|
|08108d3c|0202f3c0|REF|gCardListView|lit_gcardlistview_8d3c|Cursor row +0x24 = 0 and top row +0x26 = 0.|
|08108d40|03000040|REF|gPrng|lit_gprng_8d40|Exit code 1: step field halfword at +0x204.|
|08108d44|ffffc03f|EQ|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_8d44|Exit code 1: (old & 0xc03f) \| 0xc0 = step 3 (init_deck_menu_picker_display).|
|08108d60|03000040|REF|gPrng|lit_gprng_8d60|Other exit codes: step field halfword at +0x204.|
|08108d64|ffffc03f|EQ|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_8d64|(old & 0xc03f) \| 0x80 = step 2 (finish_deck_edit_page_and_save_deck).|
|08108d98|03000040|REF|gPrng|lit_gprng_8d98|Step field halfword at +0x204.|
|08108d9c|ffffc03f|EQ|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_8d9c|(old & 0xc03f) \| 0x100 = step 4 (tick_deck_menu_picker_frame).|
|08108dd4|0202a4d0|REF|gCardListState|lit_gcardliststate_8dd4|Menu result +0x1e (0..4 through the jump table); kind +0x18, +0x1a, section +4 / +0x1c.|
|08108dd8|08108ddc|KEEP|pin `switchD_08108dd2__switchdataD_08108ddc`|lit_deck_menu_result_switch_table_8dd8|5 cases for menu result +0x1e = 0..4; others take case 0.|
|08108e2c|0202a4d0|REF|gCardListState|lit_gcardliststate_8e2c|Scan loop: kind +0x18 = 1 stops at the first invalid entry, kinds 2..4 at the first valid entry.|
|08108e6c|0202f3c0|REF|gCardListView|lit_gcardlistview_8e6c|Cursor row +0x24 = the entry found (else 0), top row +0x26 = 0.|
|08108e70|03000040|REF|gPrng|lit_gprng_8e70|Results 1..4: step field halfword at +0x204.|
|08108e74|ffffc03f|EQ|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_8e74|Results 1..4: (old & 0xc03f) \| 0x180 = step 6 (init_deck_recipe_picker_display).|
|08108ea8|03000040|REF|gPrng|lit_gprng_8ea8|Result 0: set byte +0x244 bit 0, then the step field at +0x204.|
|08108eac|ffffc03f|EQ|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_8eac|Result 0: old & 0xc03f = step 0 (back to the deck card list, state kept).|
|08108ee0|03000040|REF|gPrng|lit_gprng_8ee0|Step field halfword at +0x204.|
|08108ee4|ffffc03f|EQ|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_8ee4|(old & 0xc03f) \| 0x1c0 = step 7 (tick_deck_recipe_picker_frame).|
|08108f34|0202a4d0|REF|gCardListState|lit_gcardliststate_8f34|Picker result +0x20: 1 (Start on entry +0x22) opens the contents view.|
|08108f38|03000040|REF|gPrng|lit_gprng_8f38|Result 1: step field halfword at +0x204.|
|08108f3c|ffffc03f|EQ|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_8f3c|Result 1: (old & 0xc03f) \| 0x240 = step 9 (init_deck_recipe_contents_view).|
|08108f6c|0202a4d0|REF|gCardListState|lit_gcardliststate_8f6c|Other results: +0x1a = kind +0x18, kind +0x18 = 0 (Deck Menu).|
|08108f70|03000040|REF|gPrng|lit_gprng_8f70|Other results: step field halfword at +0x204.|
|08108f74|ffffc03f|EQ|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_8f74|Other results: (old & 0xc03f) \| 0xc0 = step 3 (init_deck_menu_picker_display).|
|08108fc8|0202a4d0|REF|gCardListState|lit_gcardliststate_8fc8|Mode +0 = 2, section +4 = 1; kind +0x18 = 4 selects record kind 1, entry +0x22.|
|08108fcc|03000040|REF|gPrng|lit_gprng_8fcc|Step field halfword at +0x204.|
|08108fd0|ffffc03f|EQ|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_8fd0|(old & 0xc03f) \| 0x280 = step 10 (tick_deck_recipe_contents_view).|
|08109028|0202a4d0|REF|gCardListState|lit_gcardliststate_9028|View closed: mode +0 = 0.|
|0810902c|03000040|REF|gPrng|lit_gprng_902c|Step field halfword at +0x204.|
|08109030|ffffc03f|EQ|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_9030|(old & 0xc03f) \| 0x180 = step 6 (back to the recipe picker).|
|08109080|0202f3c0|REF|gCardListView|lit_gcardlistview_9080|r5: +0x1e bits 3..6, frame +0x38, col +0x40, row +0x42, answer +0x44, XY +0x34/+0x36.|
|08109084|03000040|REF|gPrng|lit_gprng_9084|Keys k = u16 +0x148; A and B use k & ~u16 +0x14e, directions use k.|
|081090a8|02000000|REF|EWRAM_BASE|lit_ewram_base_90a8|Frame table select: EWRAM base of gSettings.|
|081090ac|00006c2c|EQ|GSETTINGS_OFFSET|lit_gsettings_offset_90ac|Frame table select: gSettings bits 2:0 = language (0 Japanese).|
|081090b0|09e60cc8|REF|card_list_option_grid_frames_ja|lit_card_list_option_grid_frames_ja_90b0|Japanese: record R = table + frame * 20; +6 cols, +7 rows, +0xc cell values.|
|0810910c|09e60e44|REF|card_list_option_grid_frames_intl|lit_card_list_option_grid_frames_intl_910c|Other languages: record R = table + frame * 20.|
|08109138|0000ffff|EQ|CARD_LIST_MESSAGE_ANSWER_NONE|lit_card_list_message_answer_none_9138|B: answer +0x44 = none, then +0x1e bit 5 (answered).|
|08109334|0202f3c0|REF|gCardListView|lit_gcardlistview_9334|Kept at sp+0xc: frame +0x38, col +0x40, row +0x42, flags +0x1e.|
|08109338|02000000|REF|EWRAM_BASE|lit_ewram_base_9338|Frame table select: EWRAM base of gSettings.|
|0810933c|00006c2c|EQ|GSETTINGS_OFFSET|lit_gsettings_offset_933c|Frame table select: gSettings bits 2:0 = language (0 Japanese).|
|08109340|09e60cc8|REF|card_list_option_grid_frames_ja|lit_card_list_option_grid_frames_ja_9340|Japanese: record R = table + frame * 20.|
|081094c0|09e60e44|REF|card_list_option_grid_frames_intl|lit_card_list_option_grid_frames_intl_94c0|Other languages: record R = table + frame * 20.|
|081094c4|06009400|EQ|CARD_LIST_BG1_PANEL_TILES_VRAM|lit_card_list_bg1_panel_tiles_vram_94c4|0x280 bytes: 20 frame and cell tiles at BG tile 0xa0.|
|081094c8|09e26334|REF|card_list_option_grid_frame_tiles|lit_card_list_option_grid_frame_tiles_94c8|Tiles 0xa0..0xa7 border, 0xa8..0xb3 three 2x2 cell backgrounds.|
|081094cc|06011000|EQ|CARD_LIST_OPTION_GRID_ICON_OBJ_TILES_VRAM|lit_card_list_option_grid_icon_obj_tiles_vram_94cc|Icon of cell i at + (i / 8) * 0x800 + (i % 8) * 0x80 (4x2 tiles).|
|081094d0|0600e800|KEEP|pin `BG_SCREENBLOCK_29_BASE`|lit_bg_screenblock_29_base_94d0|BG1 tilemap: 0x800 bytes cleared, then the frame border of (2 * cols + 2) x (2 * rows + 2) entries.|
|081094d4|0000b0a0|EQ|CARD_LIST_OPTION_GRID_TL_ENTRY|lit_card_list_option_grid_tl_entry_94d4|(0, 0); +1 = top-right corner at column 2 * cols + 1.|
|081094d8|0000b0a2|EQ|CARD_LIST_OPTION_GRID_BL_ENTRY|lit_card_list_option_grid_bl_entry_94d8|Row 2 * rows + 1, column 0; +1 = bottom-right corner.|
|081094dc|0000b0a4|EQ|CARD_LIST_OPTION_GRID_TOP_ENTRY|lit_card_list_option_grid_top_entry_94dc|Row 0, columns 1..2 * cols.|
|081094e0|0000b0a5|EQ|CARD_LIST_OPTION_GRID_BOTTOM_ENTRY|lit_card_list_option_grid_bottom_entry_94e0|Row 2 * rows + 1, columns 1..2 * cols.|
|081094e4|0000b0a6|EQ|CARD_LIST_OPTION_GRID_LEFT_ENTRY|lit_card_list_option_grid_left_entry_94e4|Column 0, rows 1..2 * rows.|
|081094e8|0000b0a7|EQ|CARD_LIST_OPTION_GRID_RIGHT_ENTRY|lit_card_list_option_grid_right_entry_94e8|Column 2 * cols + 1, rows 1..2 * rows.|
|08109534|ffffb000|EQ|CARD_LIST_TILEMAP_PAL11|lit_card_list_tilemap_pal11_9534|Cell 2x2 entries 0xa8 + 4k + 0..3 with palette 11; k = R+5 for the current value r2, else R+4.|
|081095dc|0600e800|KEEP|pin `BG_SCREENBLOCK_29_BASE`|lit_bg_screenblock_29_base_95dc|Cell (row, col) entries at tilemap row 2 * row + 1, column 2 * col + 1.|
|081095e0|05000166|EQ|CARD_LIST_BG_PALETTE11_COLOR3_RAM|lit_card_list_bg_palette11_color3_ram_95e0|0x1a bytes: BG palette 11 colors 3..15.|
|081095e4|09e315fa|KEEP|pin `card_mini_frame_pal_gap+0x66`|lit_card_mini_frame_pal_gap_colors_95e4|13 colors from card_mini_frame_pal_gap+0x66 (its fourth 16-color palette, colors 3..15).|
|08109604|0202f3c0|REF|gCardListView|lit_gcardlistview_9604|Clear +0x1e bits 0 and 3 (option grid open) after hiding cursor sprite 0.|

## 函数改名 (FUNC_RENAME，24：段内 21 + F22 段外 3)

| 地址 | 旧名 | 新名 | 理由 |
|---|---|---|---|
| 08108788 | tick_card_list_scene_mode2_init | tick_forb_ltd_lists_card_list_scene | 禁卡表页步骤 1，逐帧跑模式 3 卡表并按出口码选步骤；与 mode 2/init 无关 |
| 0810890c | init_card_list_bg_scroll | init_banlist_picker_display | 步骤 3：禁卡表选择列表（种类 6/5）显示初始化 |
| 0810893c | return_one_puzzle_card_list_stub（asm `__0810893c`） | return_one_forb_ltd_lists_step5_stub | 步骤表项 5 的返回 1 桩；与 08106eb8 重名 |
| 08108940 | tick_card_list_scene_mode0_exit | tick_banlist_picker_frame | 步骤 4：选择列表逐帧 |
| 0810899c | clear_card_display_work_buf | clear_banlist_pass_input_buffer | 步骤 6：清密码输入禁卡表块 0x204 B |
| 081089d4 | return_one_puzzle_deck_init_stub（asm `__081089d4`） | return_one_forb_ltd_lists_step8_stub | 步骤表项 8 的返回 1 桩；与 08109038 重名 |
| 081089d8 | transition_banlist_pass_to_card_list | tick_banlist_pass_input_frame | 步骤 7：密码输入逐帧，确认后开保存选择列表而非卡表 |
| 08108c4c | init_puzzle_deck_edit_card_list | finish_deck_edit_page_and_save_deck | Deck Edit 步骤 2：保存卡组/选项/SRAM，置空项 12 结束 |
| 08108d70 | init_card_list_scene_bg_for_deck_edit | init_deck_menu_picker_display | 步骤 3：Deck Menu（种类 0）显示初始化 |
| 08108da0 | return_one_deck_edit_stub | return_one_deck_edit_step5_stub | 步骤表项 5 桩 |
| 08108da4 | tick_deck_edit_card_list_frame | tick_deck_menu_picker_frame | 步骤 4：Deck Menu 逐帧 |
| 08108eb8 | init_card_list_scene_bg_with_scroll_reset | init_deck_recipe_picker_display | 步骤 6：配方列表（种类 1..4）显示初始化 |
| 08108ee8 | return_one_deck_edit_input_stub | return_one_deck_edit_step8_stub | 步骤表项 8 桩 |
| 08108eec | tick_deck_edit_name_input_frame | tick_deck_recipe_picker_frame | 步骤 7：配方列表逐帧，无名称输入 |
| 08108f80 | init_card_list_scene_for_deck_slot | init_deck_recipe_contents_view | 步骤 9：模式 2 载入所选配方 |
| 08108fd4 | return_one_card_info_stub | return_one_deck_edit_step11_stub | 步骤表项 11 桩，与卡片信息无关 |
| 08108fd8 | tick_card_info_display_frame | tick_deck_recipe_contents_view | 步骤 10：配方内容浏览逐帧 |
| 08109038 | return_one_puzzle_deck_init_stub | return_one_card_list_exit_second_stub | 三个调用者都是卡表退出步骤（081086fe、08108c52、0810aeba），紧随 08106eb8 调用，与 puzzle/init 无关 |
| 0810903c | dispatch_card_stats_text_render | handle_card_list_option_grid_input | 选项格框逐帧输入与精灵 |
| 08109300 | render_card_frame_slot_to_vram | open_card_list_option_grid | 打开选项格框 |
| 081095e8 | clear_card_list_slot0_and_mode_bits | close_card_list_option_grid | 隐藏光标 0、清 +0x1e bit 0/3 |
| 080ff56c | open_card_frame_view_for_page | open_card_list_option_grid_for_page | 规则 1（F22 段外）：按页选框号后调 open_card_list_option_grid |
| 080ff7e0 | render_card_stats_text_unless_timed_out | handle_card_list_option_grid_unless_timed_out | 规则 1（F22 段外）：计时未到期时调 handle_card_list_option_grid_input 并返回 +0x1e bit 5 |
| 08106eb8 | return_one_puzzle_card_list_stub | return_one_card_list_exit_first_stub | 规则 1（F22 段外）：三个调用者（081086fa、08108c4e、0810aeb6）都是卡表页退出步骤的固定序列首桩（先 08106eb8、再 08109038、再 return_one_card_list_stub、init_card_list_display_and_objs），081086f8 为禁卡表页退出、08108c4c 为 Deck Edit 页退出，puzzle 无代码依据；与 08109038 成对命名。plan.py 断言 asm `return_one_puzzle_card_list_stub:` 下首条指令为 `movs r0,#0x1 @ 08106eb8` |

保留：`enter_deck_edit_page`、`init_deck_edit_card_list_scene`、`tick_deck_edit_card_list_scene`、`return_one_card_list_main_stub`（名可用，仅重写 plate）。新名在 asm/*.s、data、constants、include 与 naming CSV 中均未出现。

重名处理：Ghidra 中 0810893c 与 08106eb8 同名 `return_one_puzzle_card_list_stub`，081089d4 与 08109038 同名 `return_one_puzzle_deck_init_stub`，asm 以 GAS 后缀区分（0810893c、081089d4 带后缀）。renames 用 Ghidra 原名（ApplyPlan 以函数地址核对）。08106eb8 与 08109038 现均改名，故两个裸名都作为 comment_tokens（`return_one_puzzle_card_list_stub → return_one_card_list_exit_first_stub`、`return_one_puzzle_deck_init_stub → return_one_card_list_exit_second_stub`），段外注释中二者只指 08106eb8 / 08109038 的调用语境（081086f8、0810aeb4、08106eb8 plate）；0810893c、081089d4 自身旧 plate 被新 plate 覆盖（ApplyPlan 先替换注释、后写 plate）。另保留两个 GAS 后缀名对；令牌正则 `(?<![A-Za-z0-9_])…(?![A-Za-z0-9_])` 不会命中带后缀的名字。
## PLATE（25，全 ASCII）

- `08108788` tick_forb_ltd_lists_card_list_scene: Step 1 of forb_ltd_lists_page_step_fns: per-frame banlist card list (mode 3). Call tick_card_list_input_and_render, draw_card_list_cursor_sprites, return_one_scene_card_list and return_one_card_list_oam_stub; return 0 while the tick returns 0. Exit code gCardListState+2: 1 sets gPrng+0x244 bit 2 and selects step 2. 2 opens the Change banlist picker: return_one_card_list_stub, init_card_list_display_and_objs, kind +0x18 = 6, +0x1a = CARD_LIST_PREV_KIND_NONE, +0x1c = section +4; with b = gSettings bits 9:4 the cursor row gCardListView+0x24 is the index of b in the offered built-in banlist bytes +0x26 (count +0x24, row 0 if absent) for b <= 9, else b - 10 + count (CARD_LIST_CUSTOM_BANLIST_SLOT_BIAS); top row +0x26 = 0; step 3. 3: return_one_card_list_stub, init_card_list_display_and_objs, apply_blend_fadeout_flat, step 6 (password input). Other codes clear gPrng+0x244 bit 2 and select step 2. Steps are written (halfword gPrng+0x204 = (old & 0xc03f) \| step << 6). Return 1.
- `0810890c` init_banlist_picker_display: Step 3 of forb_ltd_lists_page_step_fns: init_card_list_scene_display_and_cursor (picker display for list kind gCardListState+0x18, 6 Change or 5 Save banlist), reset_card_list_cursor_pulse, select step 4. Return 1.
- `0810893c` return_one_forb_ltd_lists_step5_stub: Return 1 (movs r0, #1; bx lr). Entry 5 of forb_ltd_lists_page_step_fns, the third slot of the init/tick/exit group of steps 3..5; no step function of the table selects step 5.
- `08108940` tick_banlist_picker_frame: Step 4 of forb_ltd_lists_page_step_fns: banlist picker frame. Call dispatch_card_list_scene_state, draw_card_list_cursor_sprites, return_one_scene_stub and return_one_card_list_oam_stub; return 0 while dispatch returns 0. Then section gCardListState+4 = +0x1c, return_one_card_list_stub, clear_dispcnt_backdrop_and_obj_list, set gPrng+0x244 bit 0 (step 0 keeps the card list state) and select step 0. Return 1.
- `0810899c` clear_banlist_pass_input_buffer: Step 6 of forb_ltd_lists_page_step_fns: zero_fill_by_halfword(gMenuTextTileBuffer, 0x204) clears the banlist block filled by the password input, select step 7. Return 1.
- `081089d4` return_one_forb_ltd_lists_step8_stub: Return 1 (movs r0, #1; bx lr). Entry 8 of forb_ltd_lists_page_step_fns, the third slot of the init/tick/exit group of steps 6..8; no step function of the table selects step 8.
- `081089d8` tick_banlist_pass_input_frame: Step 7 of forb_ltd_lists_page_step_fns: banlist password input frame. Return 0 while dispatch_banlist_pass_input_frame(gMenuTextTileBuffer) returns 0. Then reset_obj_palette_vram_and_list(gVijaState) and store_ewram_ctx_ptr_and_clear_mode_flags(gCardListFontBuf). gPrng+0x23a bit 0 clear: open the Save banlist picker: kind gCardListState+0x18 = 5, +0x1a = CARD_LIST_PREV_KIND_NONE, +0x1c = section +4; cursor row gCardListView+0x24 = first i from gCardListState+0x24 below get_card_list_kind_entry_count() with check_card_list_entry_valid(i) == 0 (first unsaved custom slot), else +0x24; top row +0x26 = 0; step 3. Bit 0 set (input not committed): section +4 = +0x1c, set gPrng+0x244 bit 0, step 0. Return 1.
- `08108ac0` enter_deck_edit_page: Main menu page callback for Deck Edit (init callback of main_menu_page_table entry 0 and main_menu_alt_page_table entry 6). Step s = gPrng+0x204 bits 13:6; call deck_edit_page_step_fns[s] with invoke_r0. A null entry (step 12) returns 1 (page finished). A nonzero result clears bits 21:14 of the word at gPrng+0x204, bits 13:6 of the halfword at +0x206, bits 7:6 of byte +0x207 and bits 5:0 of byte +0x208; return 0.
- `08108b38` init_deck_edit_card_list_scene: Step 0 of deck_edit_page_step_fns. Clear 0x80 bytes of gCardListView. When gPrng+0x244 bit 0 is clear: clear CARD_LIST_STATE_SIZE bytes of gCardListState, mode +0 = 0, section +4 = 1 and +0x16 bits 0..4 = bits 0..4 of the saved options byte EWRAM_BASE+CARD_LIST_OPTIONS_SAVE_OFFSET. reset_obj_palette_vram_and_list(gVijaState), store_ewram_ctx_ptr_and_clear_mode_flags(gCardListFontBuf), load_card_list_from_current_deck (only with gPrng+0x244 bit 0 clear), reset_card_list_scene_state, card_list_screen_init, reset_card_list_cursor_pulse, return_one_card_list_main_stub, return_one_card_list_scene_stub. Clear gPrng+0x244 bit 0, set_channel_if_changed(6), select step 1 (halfword gPrng+0x204 = (old & 0xc03f) \| step << 6). Return 1.
- `08108c4c` finish_deck_edit_page_and_save_deck: Step 2 of deck_edit_page_step_fns. Call return_one_card_list_exit_first_stub, return_one_card_list_exit_second_stub, return_one_card_list_stub, init_card_list_display_and_objs and save_card_list_to_current_deck; copy gCardListState+0x16 bits 0..4 into bits 0..4 of the saved options byte EWRAM_BASE+CARD_LIST_OPTIONS_SAVE_OFFSET (bits 7:5 kept), write_save_image_to_sram, select step 12, the null entry that ends the page. Return 1.
- `08108cdc` tick_deck_edit_card_list_scene: Step 1 of deck_edit_page_step_fns: per-frame deck card list (mode 0). Call tick_card_list_input_and_render, draw_card_list_cursor_sprites, return_one_scene_card_list and return_one_card_list_oam_stub; return 0 while the tick returns 0. Exit code gCardListState+2 = 1 opens the Deck Menu: return_one_card_list_stub, init_card_list_display_and_objs, kind +0x18 = 0, +0x1a = CARD_LIST_PREV_KIND_NONE, +0x1c = section +4, gCardListView+0x24 = +0x26 = 0, step 3. Other codes select step 2 (save and leave). Return 1.
- `08108d70` init_deck_menu_picker_display: Step 3 of deck_edit_page_step_fns: init_card_list_scene_display_and_cursor (Deck Menu, kind 0), reset_card_list_cursor_pulse, select step 4. Return 1.
- `08108da0` return_one_deck_edit_step5_stub: Return 1 (movs r0, #1; bx lr). Entry 5 of deck_edit_page_step_fns, the third slot of the init/tick/exit group of steps 3..5; no step function of the table selects step 5.
- `08108da4` tick_deck_menu_picker_frame: Step 4 of deck_edit_page_step_fns: Deck Menu frame. Call dispatch_card_list_scene_state, draw_card_list_cursor_sprites, return_one_scene_stub and return_one_card_list_oam_stub; return 0 while dispatch returns 0. Menu result r = gCardListState+0x1e through a 5-entry jump table: r 1..4 open the recipe list of kind r (+0x18 = r, +0x1a = 0) with the cursor row gCardListView+0x24 = first entry i < get_card_list_kind_entry_count() that check_card_list_entry_valid reports invalid (kind 1, a free slot to save into) or valid (kinds 2..4), else 0; top row +0x26 = 0; return_one_card_list_stub, clear_dispcnt_backdrop_and_obj_list, step 6. r outside 1..4 (bhi is an unsigned compare, so 0, negative values and values above 4): section +4 = +0x1c, return_one_card_list_stub, clear_dispcnt_backdrop_and_obj_list, set gPrng+0x244 bit 0, step 0 (deck card list with its state kept). Return 1.
- `08108eb8` init_deck_recipe_picker_display: Step 6 of deck_edit_page_step_fns: init_card_list_scene_display_and_cursor (recipe list kind gCardListState+0x18 = 1..4), reset_card_list_cursor_pulse, select step 7. Return 1.
- `08108ee8` return_one_deck_edit_step8_stub: Return 1 (movs r0, #1; bx lr). Entry 8 of deck_edit_page_step_fns, the third slot of the init/tick/exit group of steps 6..8; no step function of the table selects step 8.
- `08108eec` tick_deck_recipe_picker_frame: Step 7 of deck_edit_page_step_fns: recipe list frame. Call dispatch_card_list_scene_state, draw_card_list_cursor_sprites, return_one_scene_stub and return_one_card_list_oam_stub; return 0 while dispatch returns 0. Picker result gCardListState+0x20 = 1 (Start on entry +0x22): return_one_card_list_stub, clear_dispcnt_backdrop_and_obj_list, step 9. Other results: the same two calls, +0x1a = kind +0x18, kind +0x18 = 0 (Deck Menu; init_card_list_scene_display_and_cursor presets its row from +0x1a), step 3. Return 1.
- `08108f80` init_deck_recipe_contents_view: Step 9 of deck_edit_page_step_fns: open the recipe contents view. gCardListState mode +0 = 2, section +4 = 1; load_deck_record_into_card_list(kind +0x18 == 4, entry +0x22); reset_card_list_scene_state, card_list_screen_init, reset_card_list_cursor_pulse; select step 10. Return 1.
- `08108fd4` return_one_deck_edit_step11_stub: Return 1 (movs r0, #1; bx lr). Entry 11 of deck_edit_page_step_fns, the third slot of the init/tick/exit group of steps 9..11; no step function of the table selects step 11.
- `08108fd8` tick_deck_recipe_contents_view: Step 10 of deck_edit_page_step_fns: recipe contents view frame. Call tick_card_list_input_and_render, draw_card_list_cursor_sprites, return_one_scene_card_list and return_one_card_list_oam_stub; return 0 while the tick returns 0. Then return_one_card_list_stub, init_card_list_display_and_objs, restore_card_list_from_deck_snapshot, mode gCardListState+0 = 0 and step 6 (back to the recipe list). Return 1.
- `08109034` return_one_card_list_main_stub: Return 1 (movs r0, #1; bx lr). Called by init_card_list_scene_state, init_deck_edit_card_list_scene and init_card_list_main_scene after reset_card_list_cursor_pulse, next to return_one_card_list_scene_stub.
- `08109038` return_one_card_list_exit_second_stub: Return 1 (movs r0, #1; bx lr). Called by finish_card_list_page_and_save_options, finish_deck_edit_page_and_save_deck and init_puzzle_card_list_display, right after return_one_card_list_exit_first_stub.
- `0810903c` handle_card_list_option_grid_input: Per-frame input and sprites of the open option grid; return 1. gCardListView+0x1e bit 3 clear: nothing. Bit 4 clear: set it and stop (first frame). R = card_list_option_grid_frames_ja (Japanese, gSettings bits 2:0 zero) or card_list_option_grid_frames_intl entry gCardListView+0x38 (20 bytes: +0 icon group, +4/+5 cell background normal/current, +6 cols, +7 rows, +0xa/+0xb initial col/row, +0xc cell values, +0x10 cell game string IDs). Keys k = gPrng+0x148, A and B tested on k & ~gPrng+0x14e. A: v = R+0xc[row * cols + col] (row +0x42, col +0x40); v >= 0 plays sound 0x24, answer +0x44 = v and sets bit 5, v < 0 plays sound 2. B: sound 1, answer = CARD_LIST_MESSAGE_ANSWER_NONE, set bit 5. Else up/down (rows > 1) or left/right (cols > 1) play sound 0, move the row or column with wrap and set bit 6. Unless bit 5 is set: each cell i with value >= 0 gets dispatch_8bpp_oam_write_by_mode 16x16 (flags 0x40) tile ((i / 8) * 64 + (i % 8) * 4 + 0x80) / 2 with priority 1 at (+0x34 + col * 16, +0x36 + row * 16); bit 6 runs render_card_jp_text_to_vram and clears it; then render_card_stats_text_full and set_card_list_cursor_sprite_xy(0, +0x34 + col * 16 + 8, +0x36 + row * 16 + 8). Called by handle_card_list_option_grid_unless_timed_out.
- `08109300` open_card_list_option_grid: Open option grid frame f (r0) with current value r2. R = card_list_option_grid_frames_ja (Japanese, gSettings bits 2:0 zero) or card_list_option_grid_frames_intl entry f (20 bytes: +0 icon group, +4/+5 cell background normal/current, +6 cols, +7 rows, +0xa/+0xb initial col/row, +0xc cell values, +0x10 cell game string IDs). Copy 0x280 bytes of card_list_option_grid_frame_tiles to CARD_LIST_BG1_PANEL_TILES_VRAM (BG tiles 0xa0..0xb3). For each cell i with value v >= 0 copy the icon resolve_card_frame_palette_by_type(R+0, v) (tile_2d_row_copy 4 x 2) to CARD_LIST_OPTION_GRID_ICON_OBJ_TILES_VRAM + (i / 8) * 0x800 + (i % 8) * 0x80. BG1 tilemap BG_SCREENBLOCK_29_BASE: clear 0x800 bytes, border of (2 * cols + 2) x (2 * rows + 2) entries (CARD_LIST_OPTION_GRID_TL_ENTRY and +1, CARD_LIST_OPTION_GRID_BL_ENTRY and +1 at the corners, CARD_LIST_OPTION_GRID_TOP_ENTRY, CARD_LIST_OPTION_GRID_BOTTOM_ENTRY, CARD_LIST_OPTION_GRID_LEFT_ENTRY and CARD_LIST_OPTION_GRID_RIGHT_ENTRY edges), and per cell a 2x2 block 0xa8 + 4k + 0..3 with CARD_LIST_TILEMAP_PAL11 at row 2 * row + 1, column 2 * col + 1, k = R+5 when the value equals r2, else R+4. Copy 13 colors from card_mini_frame_pal_gap+0x66 to CARD_LIST_BG_PALETTE11_COLOR3_RAM, show_card_list_cursor_sprite(0), copy_card_frame_tile_rows_to_vram. gCardListView+0x38 = f, +0x40 = R+0xa, +0x42 = R+0xb; +0x1e: set bits 3 and 6, clear bits 0, 4 and 5. r1 >= 0 calls compute_card_slot_display_offset. Return 1. Called by open_card_list_option_grid_for_page.
- `081095e8` close_card_list_option_grid: Close the option grid: hide_card_list_cursor_sprite(0), clear gCardListView+0x1e bits 0 and 3. Return 1. Called by tick_card_list_input_and_render after reading the answer gCardListView+0x44.

## 注释同步 (Rule 1)

- `comment_tokens` = 2 个短语 + 13 个标签旧名→新名 + 22 个函数旧名→新名（含两个退出桩裸名）+ 2 个 GAS 后缀名对。短语（先于名称替换）：
  - `asm/22_cardlist_scene.s:3217`（080ff56c plate）“Open the card frame for page” → “Open the option grid frame for page”；
  - `asm/22_cardlist_scene.s:763`（080fe308 tick_card_list_input_and_render plate）“bit 3, the slot-type jump table indexed by gCardListView+0x38” → “bit 3 (option grid; its answer runs card_list_option_grid_case_table indexed by the frame number gCardListView+0x38)”。
- 规则 1 标签订正（`label_renames`，ApplyPlan 预检主符号名）：gCardListView+0x38 是选项格框框号（open_card_list_option_grid 写入 f，tick_card_list_input_and_render 080fe3ca..080fe3d8 读 +0x38、`cmp #0x12; bls` 后进 19 项跳表），F22-Seg-1 按“slot type”命名的跳表与分支标签改为 option grid：
  - `card_list_slot_type_case_table`（0x080fe3e4）→ `card_list_option_grid_case_table`；`card_list_slot_type_case_{scroll,entry,field_index,row_col_0..6}`（0x080fe430、0x080fe49a、0x080fe4ca、0x080fe4f4、0x080fe518、0x080fe53c、0x080fe560、0x080fe584、0x080fe5a8、0x080fe5d2）→ `card_list_option_grid_case_*`（后缀不变）；
  - 槽标签 `lit_card_list_slot_type_case_table_e3e0`（0x080fe3e0）→ `lit_card_list_option_grid_case_table_e3e0`；
  - 080ff56c 内槽标签 `lit_card_frame_page3_switch_table_f760`（0x080ff760）→ `lit_option_grid_page3_frame_switch_table_f760`（EOL 保留）。
  地址取自 `output/ghidra-runs/F22-Seg-1/plan.json` 的 target_labels / slots，plan.py 断言每个旧标签在 asm 中唯一且位于该地址、新名在 asm/data/constants/include 中整词 0 出现。
- `eol_set`：080fe370 EOL “r7: view flags +0x1e and +0x1f, slot type +0x38.” → “r7: view flags +0x1e and +0x1f, option grid frame number +0x38.”。
- 只读检查列出待替换注释 12 处：0801b6a0（dispatch_banlist_pass_input_frame plate）、080fe308、080ff56c、080ff7e0、08105754、08105784、08106eb8（F22 plate）、081086f8（Seg-1 plate）、081089d4、08108fd4（本段新 plate 覆盖）、08109608、0810aeb4（F23 后续段 plate）。
- `asm/rom.s` 按名引用：Seg-1 的 `forb_ltd_lists_page_step_fns` 引用了本段步骤 1、3..8 的 7 个函数名，由 carve.py 第 1 部分重新生成该表 10 行（见下）。carve.py 不引用 08106eb8、08109038 与上述标签。

## carve 计划 (R7)

`carve.py`（幂等，所有结构化字节由 ROM 生成并断言）：

1. `forb_ltd_lists_page_step_fns`（rom.s 已有）：以 ROM 指针 −1 查 asm 函数标签、经 RENAMED 映射为新名，重新生成 10 行（步骤注释补全），与现有行不同才写入。
2. `.incbin "roms/2343.gba", 0x1E60A8C, 0x700` → `deck_edit_page_step_fns`（13 个 `.word`：12 个 `<fn>+1` + `0`）+ `card_list_option_grid_cell_values`（130 个 s16，按记录指针起点分组注释“框 n，c 列 x r 行”）+ `card_list_option_grid_cell_strs`（130 个 game string ID）+ `card_list_option_grid_frames_ja` / `_intl`（各 19 条：`.hword` ×2、`.byte` ×8、`.word values+off, strs+off`）+ `.incbin 0x1E60FC0, 0x1CC`；断言 0x34 + 2×0x104 + 2×19×20 + 0x1cc = 0x700，每段数组跨度 = 列×行×2，+0x10 − +0xc = 0x104。
3. `.incbin 0x1E26334, 0x280` 前加注释与标签 `card_list_option_grid_frame_tiles`。

验证：在 `output/ghidra-runs/F23-Seg-2/carvetest/rom.s` 副本上连续运行两次（第二次输出 `already carved`），diff 见 `carve-test.diff`；把新函数名换回旧名（`rom_oldnames.s`，因 asm 尚未投影）后以 as/ld/objcopy 构建，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`（`carve-test-sha1.txt`）。carve 引用本段新名，须在 project（Ghidra 改名导出）之后运行，`land.sh` 的顺序满足。

## §5.1 登记 (Rule 3)

| 所属段 | 范围（右端不含） | 字节 | 引用证据 |
|---|---|---:|---|
| F23-Seg-2 | `0x081092fc..0x08109300` | 4 | `ref_scan.py scan --block 0x081092fc:4 --expect-zero` 为 ZERO（退出码 0）；全 ROM 2 字节对齐 word（原值/+1）、Thumb BL、附近 B/Bcond、源码按名引用均为零。静态解码 `movs r0,#1; bx lr`，保留原字节 |

## 新增 constants / 全局

10 个 equate（见上表）进 `constants/card_list.inc`；无新 RAM 标签（0x0202a2c0 复用 `gMenuTextTileBuffer`）。

## 待办登记（交 driver 写入 backlog）

- 选项格框记录 +2 半字与 +8/+9 字节、0x09e60fc0 起的表（0x08109898 等引用）由 Seg-3 的 `compute_card_slot_display_offset`、`render_card_jp_text_to_vram`、`render_card_stats_text_full` 等读取，名称与 plate 在 Seg-3 订正。
- gPrng+0x244 bit 2（禁卡表页出口码 1 置位、其他清除）的消费者未在本段核实。
- `0810aeb4 init_puzzle_card_list_display`：函数体为退出序列（三个桩、`init_card_list_display_and_objs`、`save_card_list_to_iwram_deck_record`、置步骤 3），名称中的 init/display 与代码不符，留待所属 F23 段订正。

## 求助

无。
