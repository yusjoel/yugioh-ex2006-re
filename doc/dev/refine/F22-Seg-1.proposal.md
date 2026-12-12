# Refine Proposal: F22-Seg-1 [080fdd3c..080ff430)

## 一、路线图与段测绘

F22 尚未建档。本提案同时建立 `asm/22_cardlist_scene.s` `[0x080fdd3c,0x081078d4)` 共 39,832 B 的十段路线图。原生库存 `output/ghidra-runs/F22-Route/module-native.json` 记录 139 个函数、443 个函数体区间。分段沿函数入口，按每段 3,983 B 的二次误差最小化选取。

`tick_card_list_scene_frame`（080fe308）实际延伸到 `0x080ff428` 的 `bx r1`（`0x080ff42a` 为对齐半字）。Ghidra 把三处后续片段建成独立函数：`080fefaa` 没有入栈，前一条 `080fefa6` 的 BL 顺序落入；`080ff418` 只有 `movs r0,#0`；`080ff41a` 是 `add sp,#0x1c` 起的出栈尾。tick 函数内现有 15 处 BL 和 36 处 B/条件 B 指向 `080fefaa`（原始块解码后再增 21 处 BL），2 处 BL、4 处 B 指向 `080ff418`，1 处 BL 指向 `080ff41a`，均为同一函数内的长跳。这三个地址不作切点，Seg-1 因此到 `0x080ff430` 为止，共 5,876 B。

|段|范围|字节|原生函数|word|数据自动名|原始块 / B|
|---|---|---:|---:|---:|---:|---:|
|F22-Seg-1|`080fdd3c..080ff430`|5,876|11|101|84|1 / 482|
|F22-Seg-2|`080ff430..08100238`|3,592|21|79|62|0 / 0|
|F22-Seg-3|`08100238..08101068`|3,632|8|109|109|0 / 0|
|F22-Seg-4|`08101068..08101e2c`|3,524|15|124|124|0 / 0|
|F22-Seg-5|`08101e2c..08102c6c`|3,648|16|99|99|0 / 0|
|F22-Seg-6|`08102c6c..08103b3c`|3,792|20|130|121|0 / 0|
|F22-Seg-7|`08103b3c..081047e8`|3,244|14|73|73|0 / 0|
|F22-Seg-8|`081047e8..08105784`|3,996|8|124|83|4 / 472|
|F22-Seg-9|`08105784..081067e0`|4,188|16|150|128|1 / 8|
|F22-Seg-10|`081067e0..081078d4`|4,340|10|104|104|2 / 10|

本段 11 个原生函数，101 个 word：82 个池槽和 080fe3e4 起 19 项跳表。84 个数据自动名为 82 个池槽主名（含 `PTR_PTR_080fe3e0`）、跳表首 `PTR_DAT_080fe3e4` 和原始块首 `DAT_080fe430`。另由目标标签覆盖其余 9 个跳表目标的动态 `DAT_`、`DAT_0202a4d0/DAT_0202f3c0` 和 7 个 `DWORD_09e5…` 段外数据名。原始块仅 `asm/22_cardlist_scene.s:891` 的 `ROM_INCBIN 0xfe430, 0x1e2`。18 处 `.zero 0x2` 对齐全 ROM raw/OR1 无命中。

## 二、原始块（R4）

`[0x080fe430,0x080fe612)` 482 B。全 ROM 小端扫描：`0x080fe430` 9 次偶值命中、其余 9 个入口各 1–2 次，全部来自 080fe3e4 起的跳表（19 项，原生 DEFAULT DATA）；奇值 2 次：`080fe4df` 位于 `0813ce58`（F24 `ROM_INCBIN 0x12b12c` 数据区），`080fe555` 位于 `08a6fa9c`（卡图 tile 区），均为纯数据偶合，不构成入边。080fe3d6..080fe3de 以 `gCardListView+0x38`（`cmp #0x12; bls`）索引跳表后 `mov pc,r0`。

objdump 按 Thumb 逐字解码：块内 191 条指令（含 BL 4 字节），起止边界与 `080fe612` 的既有 `mov r0,r8` 相接，块尾 `080fe60e` 为 BL 080fefaa 长跳。无字面量、无对齐填充。处理：清除该范围、设 TMode=1，逐个跳表目标 `DisassembleCommand(target, [430,612))`，再从仍未解码的地址补起点，最终全 482 B 为指令；把该范围并入 080fe308 函数体。

|目标|跳表索引|行为|新 USER 标签|
|---|---|---|---|
|080fe430|0–7, 9|`view+0x44==4` 调 apply_card_list_scroll_selection，否则 update_card_list_scroll_position|card_list_slot_type_case_scroll|
|080fe49a|8|`view+0x44==5` 调 apply_card_list_scroll_selection，否则 advance_card_list_scroll_entry|card_list_slot_type_case_entry|
|080fe4ca|10, 11|find_card_in_type_table_by_mode(2) 与 read/write_card_list_field_by_index|card_list_slot_type_case_field_index|
|080fe4f4|12|find_card_in_type_table_by_mode(3) 与 read/write_card_list_field_by_row_col(..., 0)|card_list_slot_type_case_row_col_0|
|080fe518|13|find_card_in_type_table_by_mode(4) 与 read/write_card_list_field_by_row_col(..., 1)|card_list_slot_type_case_row_col_1|
|080fe53c|14|find_card_in_type_table_by_mode(5) 与 read/write_card_list_field_by_row_col(..., 2)|card_list_slot_type_case_row_col_2|
|080fe560|15|find_card_in_type_table_by_mode(6) 与 read/write_card_list_field_by_row_col(..., 3)|card_list_slot_type_case_row_col_3|
|080fe584|16|find_card_in_type_table_by_mode(7) 与 read/write_card_list_field_by_row_col(..., 4)|card_list_slot_type_case_row_col_4|
|080fe5a8|17|find_card_in_type_table_by_mode(8) 与 read/write_card_list_field_by_row_col(..., 5)|card_list_slot_type_case_row_col_5|
|080fe5d2|18|find_card_in_type_table_by_mode(9) 与 read/write_card_list_field_by_row_col(..., 6)|card_list_slot_type_case_row_col_6|

跳表首 080fe3e4 加 USER 标签 `card_list_slot_type_case_table`。19 项保留原 DATA，导出为上述标签。

## 三、长跳 BL（FlowOverride）

对 `[080fe308,080ff42c)` 内所有目标为 080fefaa、080ff418、080ff41a 的 BL（现有 18 条，加新解码块内 21 条）设 `FlowOverride.BRANCH`。助记符、机器字不变；调用引用变为无条件跳转，消除虚假调用和顺序流。函数体分割维持现状，仅改名和注释说明。

## 四、函数改名与 plate（R2/R5/C11）

|入口|原名|新名|依据|
|---|---|---|---|
|080fdd3c|init_puzzle_scene_or_pack_by_ewram_flag|install_main_menu_or_new_game_handler|安装 tick_main_menu_scene 或 dispatch_new_game_setup_frame 为页处理器；09e5fd84 表第 6 项。原名的 puzzle/pack 无对应操作。|
|080fddd0|select_charset_by_region|select_save_language_by_region|按区域字母调用 set_save_language_index，设置启动步骤；不选字符集。|
|080fde9c|dispatch_game_text_scene_step_by_table|dispatch_boot_sequence_step|以 gPrng+0x204 bits 21:14 索引 09e5fd84 启动步骤表；表内是区域语言、语言页、GL、TitleEx 等启动处理器，不是 game text 场景。|
|080fe308|tick_card_list_scene_frame|tick_card_list_input_and_render|与 F16 `080c868a` 重名，源码被迫加 `__080fe308` 后缀；函数处理按键并在尾部渲染。|
|080fefaa|tick_card_display_render_panel|render_card_list_frame_tail|无入栈，由 tick 函数顺序落入和长跳进入，是渲染尾部。|
|080ff418|return_zero_epilogue_stub|return_zero_from_card_list_frame|tick 函数的返回 0 路径。|
|080ff41a|restore_regs_epilogue|return_from_card_list_frame|tick 函数的出栈尾，带入 r0。|

段外同步：F21 `080fbacc`、`080fc850` 两个槽名 `lit_dispatch_game_text_scene_step_by_table_*` 改为 `lit_dispatch_boot_sequence_step_*`；源码钉住的 `.word dispatch_game_text_scene_step_by_table+1` 和 F23 四处 `bl tick_card_list_scene_frame__080fe308` 随名替换。全库注释中 7 个旧函数名和 2 个旧槽名按整词记号替换；`tick_card_list_scene_frame` 排除 `0801e984` 的 plate（指 F16 同名函数）。预计命中：F21 `080fbab4` plate、`080fbacc/080fc850` 槽；F22 `080ffaf8` 等段外 plate（asm/22:3608/3764/7297/7554）；F23 `08108788/08108cdc/08108fd8` plate、asm/23:432/3903，以及 `0810af00` plate 中的 `tick_card_list_scene_frame__080fe308`（asm/23:7335 与 `doc/dev/eval/0810af00.plate.txt`，该带后缀记号先于无后缀记号替换）。F21 `080fc850` EOL 整句改为 `Install the Thumb boot sequence handler when leaving the erase warning.`。`doc/dev/eval/*.plate.txt` 与 `naming-proposals.csv` 同步。

11 个函数的完整 plate（ASCII）：

- `080fdd3c`: Last step of boot_sequence_step_handlers. Copy bit 2 of the byte at gVijaState+0x390 to bit 0 of gPrng+0x23a. If it is set, install tick_main_menu_scene. Otherwise install dispatch_new_game_setup_frame and call verify_save_image_integrity. On success call init_save_choice_display and set step bits 13:6 of gPrng+0x204 to 11. On failure call init_no_save_background and set them to 20. Return 0.
- `080fddd0`: First step of boot_sequence_step_handlers. If verify_save_image_integrity succeeds, set boot step bits 21:14 of gPrng+0x204 to 2. Otherwise read the region letter from the high byte at ROM_REGION_CODE_ADDR. J calls set_save_language_index(0) and E calls set_save_language_index(1), both setting step 2. P calls set_save_language_index(1) and increments the step so the language selection page runs. Other regions leave the step unchanged. Return 0.
- `080fde90`: Step 1 of boot_sequence_step_handlers. Call enter_language_selection_page and return its result.
- `080fde9c`: Page handler for the boot sequence. Read boot step bits 21:14 of gPrng+0x204 and call the matching Thumb handler in boot_sequence_step_handlers through invoke_r0. A null entry returns 1. A nonzero handler result increments the step modulo 256. Then call return_void_handler and return 0. Installed after the splash screen and after the erase warning.
- `080fdef4`: Initialize the card list screen for the mode at gCardListState+0. Program BG0CNT through BG3CNT, the BG offsets, the window bytes and DISPCNT 0x1d00, store CARD_LIST_GPRNG_174_INIT at gPrng+0x174 and clear the starts of five VRAM blocks. Modes 0 through 2 use the title string at gCardListState+0x6c. Mode 3 uses the built-in banlist name BANLIST_NAME_GAME_STR_BASE+index or a custom banlist name. Draw the title with CARD_LIST_TITLE_TEXT_STYLE, centered on X 0x48 in modes 2 and 3, and refresh range 4 of card_list_text_tile_ranges. Then draw the mode labels, slots and entry row, load card_list_bg_palette_9 and the frame tiles, upload pack_banner_obj_palette to BG palette RAM and reset the scroll state. Return 1.
- `080fe2b4`: Reset card list fields for the mode at gCardListState+0. Mode 2 stores 2 at +6; modes 0, 1 and 3 store 0. Other modes leave +6 unchanged. Clear the halfwords at +8 through +0x12 and return 1.
- `080fe2e8`: Call clear_all_card_list_slot_flags, write 0 to DISPCNT and to BG palette color 0, then call init_scene_obj_list. Return 1.
- `080fe308`: Per-frame input handler of the card list screen. r6 is gCardListState and r7 is gCardListView. Read the key masks at gPrng+0x148, +0x14a and +0x14e. While gCardListView+0x1e bit 0 is set, run dispatch_card_info_list_tick_by_state, clear the bit when it returns nonzero and return 0. Otherwise handle key bits 1 and 3, the slot-type jump table indexed by gCardListView+0x38 and the input for page gCardListState+6 and mode gCardListState+0. Paths that leave the screen store an exit code at gCardListState+2 and return 1 through return_from_card_list_frame. Other paths continue in render_card_list_frame_tail. BL instructions to render_card_list_frame_tail, return_zero_from_card_list_frame and return_from_card_list_frame are long branches inside this function.
- `080fefaa`: Shared tail of tick_card_list_input_and_render, entered by long-branch BL and by B. Set gCardListView+0x1f bit 5 when any of fields 1 through 6 of the entry at gCardListState+4 is nonnegative. Draw the row, slot, cursor and highlight sprites and the mode-specific palette and digit sprites. Place the cursor from the page 0, 1 or 3 coordinate table, or from gCardListState+0xc and +0xe on page 2. Unless gCardListView+0x1e bit 1 is set, advance the frame counter and update the stats, attribute and name panels. Set the BG1 offsets, WIN0 and blending from the gCardListView+0x1e and +0x1f flags, then return 0 through return_zero_from_card_list_frame.
- `080ff418`: Return path of tick_card_list_input_and_render. Set r0 to 0 and fall into return_from_card_list_frame.
- `080ff41a`: Epilogue of tick_card_list_input_and_render. Release 0x1c stack bytes, restore r8 through r10 and r4 through r7, and return r0. Entered by fall-through from return_zero_from_card_list_frame and by a long-branch BL with r0 = 1.

## 五、九栏槽（R1/R2/R3）

EQ=数据 equate；REF=USER 目标标签 + operand 0 primary USER DATA；KEEP=已有引用/钉住，仅改槽名与 EOL。`080fe018/080fe01c/080fe188/080fe1e4` 的目标是现有 VRAM/PALRAM USER 标签，导出器不解析 0x05–0x07，导出后按原值钉为对应符号（plan.json `pins`），与 F18/F16 现有写法一致。

|槽|原值|类型|符号|槽名|EOL|
|---|---|---|---|---|---|
|080fdd88|02029eb0|REF|gVijaState|lit_gvijastate_dd88|Bit 2 of the byte at gVijaState+0x390 selects tick_main_menu_scene over new game setup.|
|080fdd8c|03000040|KEEP|—|lit_gprng_dd8c|Base for the flag byte at +0x23a and the step halfword at +0x204.|
|080fdd90|0000023a|EQ|GPRNG_MAIN_MENU_LAYOUT_FLAGS_OFFSET|lit_gprng_main_menu_layout_flags_off_dd90|gPrng+0x23a bit 0 receives the copied gVijaState+0x390 bit 2.|
|080fdd94|080fc2f5|KEEP|—|lit_dispatch_new_game_setup_frame_dd94|Thumb page handler installed when the copied bit is clear.|
|080fdd98|ffffc03f|EQ|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_dd98|Clear step bits 13:6 of gPrng+0x204 before storing step 11 for a valid save.|
|080fddb8|ffffc03f|EQ|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_ddb8|Clear step bits 13:6 of gPrng+0x204 before storing step 20 when no valid save exists.|
|080fddcc|080e7e0d|KEEP|—|lit_tick_main_menu_scene_ddcc|Thumb page handler installed when the copied bit is set.|
|080fddf0|03000040|KEEP|—|lit_gprng_ddf0|Page word gPrng+0x204; bits 21:14 hold the boot sequence step.|
|080fddf4|ffc03fff|EQ|NAME_INPUT_PAGE_STATE_CLEAR|lit_page_state_clear_mask_ddf4|Valid save: clear the boot step before setting step 2.|
|080fde0c|080000ae|REF|ROM_REGION_CODE_ADDR|lit_rom_region_code_addr_de0c|The high byte of the game-code halfword is the region letter J, E or P.|
|080fde30|03000040|KEEP|—|lit_gprng_de30|Page word gPrng+0x204; bits 21:14 hold the boot sequence step.|
|080fde34|ffc03fff|EQ|NAME_INPUT_PAGE_STATE_CLEAR|lit_page_state_clear_mask_de34|Region J: clear the boot step before setting step 2.|
|080fde54|03000040|KEEP|—|lit_gprng_de54|Page word gPrng+0x204; bits 21:14 hold the boot sequence step.|
|080fde58|ffc03fff|EQ|NAME_INPUT_PAGE_STATE_CLEAR|lit_page_state_clear_mask_de58|Region E: clear the boot step before setting step 2.|
|080fde88|03000040|KEEP|—|lit_gprng_de88|Page word gPrng+0x204; bits 21:14 hold the boot sequence step.|
|080fde8c|ffc03fff|EQ|NAME_INPUT_PAGE_STATE_CLEAR|lit_page_state_clear_mask_de8c|Region P: clear the boot step before storing the incremented step.|
|080fdee0|09e5fd84|REF|boot_sequence_step_handlers|lit_boot_sequence_step_handlers_dee0|Six Thumb boot step handlers followed by a null terminator.|
|080fdee4|03000040|KEEP|—|lit_gprng_dee4|Page word gPrng+0x204; bits 21:14 index boot_sequence_step_handlers.|
|080fdee8|ffc03fff|EQ|NAME_INPUT_PAGE_STATE_CLEAR|lit_page_state_clear_mask_dee8|Clear bits 21:14 before storing the incremented boot step.|
|080fdfe4|0202a4d0|REF|gCardListState|lit_gcardliststate_dfe4|Card list state; the signed mode at +0 selects the title, labels and slot tiles.|
|080fdfe8|04000008|KEEP|—|lit_bg0cnt_dfe8|Write BG0CNT through BG3CNT in turn, then 1 to BG0HOFS.|
|080fdfec|00001c0a|EQ|CARD_LIST_BG0CNT|lit_card_list_bg0cnt_dfec|BG0: priority 2, char block 2, screen block 28.|
|080fdff0|00001d09|EQ|CARD_LIST_BG1CNT|lit_card_list_bg1cnt_dff0|BG1: priority 1, char block 2, screen block 29.|
|080fdff4|00001e83|EQ|CARD_LIST_BG2CNT|lit_card_list_bg2cnt_dff4|BG2: priority 3, char block 0, 256 colors, screen block 30.|
|080fdff8|00001f0b|EQ|CARD_LIST_BG3CNT|lit_card_list_bg3cnt_dff8|BG3: priority 3, char block 2, screen block 31.|
|080fdffc|04000012|KEEP|—|lit_bg0vofs_dffc|Clear BG0VOFS, BG1HOFS and BG1VOFS.|
|080fe000|0000fffc|EQ|CARD_LIST_BG2HOFS_INIT|lit_card_list_bg2hofs_init_e000|BG2HOFS starts at -4.|
|080fe004|0000ffd0|EQ|CARD_LIST_BG2VOFS_INIT|lit_card_list_bg2vofs_init_e004|BG2VOFS starts at -48.|
|080fe008|0400001c|KEEP|—|lit_bg3hofs_e008|Clear BG3HOFS, BG3VOFS and the WININ and WINOUT bytes at +0x2c.|
|080fe00c|03000040|KEEP|—|lit_gprng_e00c|Store CARD_LIST_GPRNG_174_INIT at gPrng+0x174.|
|080fe010|00005001|EQ|CARD_LIST_GPRNG_174_INIT|lit_card_list_gprng_174_init_e010|Halfword stored at gPrng+0x174 before the VRAM clears.|
|080fe014|06004000|EQ|BG_CHAR_VRAM_CB2|lit_bg_char_vram_cb2_e014|zero_fill_by_halfword length 0x40 at VRAM 0x06004000.|
|080fe018|06008000|REF|bg_character_block2_base|lit_bg_character_block2_base_e018|zero_fill_by_halfword length 0x40 at VRAM 0x06008000.|
|080fe01c|0600c000|REF|vram_bg_charblock3_base|lit_vram_bg_charblock3_base_e01c|zero_fill_by_halfword length 0x40 at VRAM 0x0600c000.|
|080fe020|06010000|EQ|OBJ_TILE_VRAM_BASE|lit_obj_tile_vram_base_e020|zero_fill_by_halfword length 0x40 at OBJ tile VRAM.|
|080fe024|02006ed0|REF|gFontJpCtx|lit_gfontjpctx_e024|Font selector bits at +8 choose the pointer stored at +4.|
|080fe028|09e5f854|KEEP|—|lit_font_jp_base_table_e028|Font base pointers indexed by gFontJpCtx+8 bits 1:0.|
|080fe0bc|02000000|REF|EWRAM_BASE|lit_ewram_base_e0bc|EWRAM base combined with GSETTINGS_OFFSET to address gSettings.|
|080fe0c0|00006c2c|EQ|GSETTINGS_OFFSET|lit_gsettings_offset_e0c0|gSettings bits 2:0 give the language and bits 9:4 the banlist index.|
|080fe0c4|00001069|EQ|BANLIST_NAME_GAME_STR_BASE|lit_banlist_name_game_str_base_e0c4|Game string ID of built-in banlist 0; indices 0 through 9 are added to it.|
|080fe0c8|08000f40|KEEP|—|lit_game_str_pointer_table_e0c8|Six language offsets per game string row.|
|080fe0cc|09db9c10|KEEP|—|lit_game_str_ja_e0cc|Base added to the selected game string offset.|
|080fe100|00003fd0|EQ|CUSTOM_BANLIST_TABLE_EWRAM_OFFSET|lit_custom_banlist_table_ewram_offset_e100|Banlist index 10 or more: entry at EWRAM_BASE+0x3fd0+index*0x204.|
|080fe180|00000107|EQ|CARD_LIST_TITLE_TEXT_STYLE|lit_card_list_title_text_style_e180|Glyph style passed to text_render_wrapper for the title string.|
|080fe184|09e5fff8|REF|card_list_text_tile_ranges|lit_card_list_text_tile_ranges_e184|Entry 4 gives the first tile and tile count cleared and committed after the title.|
|080fe188|06008000|REF|bg_character_block2_base|lit_bg_character_block2_base_e188|Title tiles start at char block 2 plus first_tile*32.|
|080fe1e0|0202f3c0|REF|gCardListView|lit_gcardlistview_e1e0|Store 0x3f or 0x1f at +0, then 15 at +2 and +4.|
|080fe1e4|05000120|REF|BG_PALRAM_SLOT_9_BASE|lit_bg_palram_slot_9_base_e1e4|Copy 32 bytes of card_list_bg_palette_9 to BG palette 9.|
|080fe1e8|09e60134|REF|card_list_bg_palette_9|lit_card_list_bg_palette_9_e1e8|Eight saturated colors and eight pastel tints.|
|080fe2ac|08510440|KEEP|—|lit_pack_banner_obj_palette_e2ac|Copy 0x120 bytes to BG palette RAM, then clear color 0.|
|080fe2b0|0202f3c0|REF|gCardListView|lit_gcardlistview_e2b0|Clear the halfword at gCardListView+0xa.|
|080fe2c8|0202a4d0|REF|gCardListState|lit_gcardliststate_e2c8|Mode at +0; +6 and the halfwords +8 through +0x12 are reset.|
|080fe36c|0202a4d0|REF|gCardListState|lit_gcardliststate_e36c|r6: mode +0, exit code +2, entry +4, page +6 and cursor fields.|
|080fe370|0202f3c0|REF|gCardListView|lit_gcardlistview_e370|r7: view flags +0x1e and +0x1f, slot type +0x38.|
|080fe374|03000040|KEEP|—|lit_gprng_e374|Key masks at gPrng+0x148, +0x14a and +0x14e.|
|080fe3e0|080fe3e4|REF|card_list_slot_type_case_table|lit_card_list_slot_type_case_table_e3e0|19-entry jump table indexed by gCardListView+0x38.|
|080fe948|00001a16|EQ|CARD_LIST_DECK_COUNT_OFFSET|lit_card_list_deck_count_off_e948|Mode 0: a count of 39 or less sets gCardListView+6 to 3.|
|080fe98c|00001a16|EQ|CARD_LIST_DECK_COUNT_OFFSET|lit_card_list_deck_count_off_e98c|Mode 1: compare the deck count with count slot 5.|
|080fe990|00001a1e|EQ|CARD_LIST_COUNT_SLOT5_OFFSET|lit_card_list_count_slot5_off_e990|Halfword 5 of the table at gCardListState+0x1a14; equal sets view+6 to 7, else 8.|
|080ff058|09e600d4|REF|card_list_page0_cursor_xy|lit_card_list_page0_cursor_xy_f058|Page 0, modes 0 and 2: X,Y pair indexed by gCardListState+8.|
|080ff074|09e60110|REF|card_list_page0_cursor_xy_mode1|lit_card_list_page0_cursor_xy_mode1_f074|Page 0, mode 1: X,Y pair indexed by gCardListState+8.|
|080ff090|09e6011c|REF|card_list_page0_cursor_xy_mode3|lit_card_list_page0_cursor_xy_mode3_f090|Page 0, mode 3: X,Y pair indexed by gCardListState+8.|
|080ff0b8|09e600e4|REF|card_list_page1_cursor_xy|lit_card_list_page1_cursor_xy_f0b8|Page 1: X,Y pair indexed by gCardListState+0xa.|
|080ff1ac|09e600f4|REF|card_list_page3_cursor_xy|lit_card_list_page3_cursor_xy_f1ac|Page 3: X,Y pair indexed by gCardListState+0x12.|
|080ff248|04000014|KEEP|—|lit_bg1hofs_f248|View+0x1e bit 4 with bit 3 or 7: BG1 offset 8 minus view+0x34.|
|080ff24c|04000016|KEEP|—|lit_bg1vofs_f24c|BG1VOFS is 8 minus view+0x36 on the same path.|
|080ff27c|04000014|KEEP|—|lit_bg1hofs_f27c|View+0x1e bits 1 and 4: BG1 offsets are the negated view+0x34 and +0x36.|
|080ff2c4|04000014|KEEP|—|lit_bg1hofs_f2c4|View+0x1f bit 1 or 3: BG1 offsets follow the panel position at view+0x4a and +0x4c.|
|080ff334|0000fdff|EQ|DISPCNT_BG1_CLEAR_U16_MASK|lit_dispcnt_bg1_clear_mask_f334|Hide BG1 when no panel offset applies.|
|080ff338|04000040|KEEP|—|lit_win0h_f338|View+0x1f bit 1: WIN0 spans the panel width 5*view+0x54+1.|
|080ff33c|04000044|KEEP|—|lit_win0v_f33c|WIN0 is 15 lines tall from the panel Y.|
|080ff340|04000048|KEEP|—|lit_winin_f340|WININ 0x3f and WINOUT 0x3d.|
|080ff388|04000040|KEEP|—|lit_win0h_f388|View+0x1e bit 1: fixed WIN0 rectangle.|
|080ff38c|000038b8|EQ|CARD_LIST_PANEL_WIN0H|lit_card_list_panel_win0h_f38c|WIN0 X range 56 to 184.|
|080ff390|00001888|EQ|CARD_LIST_PANEL_WIN0V|lit_card_list_panel_win0v_f390|WIN0 Y range 24 to 136; view+0x1e bit 2 uses 0x2080 instead.|
|080ff394|04000044|KEEP|—|lit_win0v_f394|WIN0V for the fixed rectangle.|
|080ff398|04000048|KEEP|—|lit_winin_f398|WININ 0x3f and WINOUT 0x3d.|
|080ff3c4|0000dfff|EQ|DISPCNT_WIN0_CLEAR_MASK|lit_dispcnt_win0_clear_mask_f3c4|Disable WIN0 when neither window flag is set.|
|080ff3e4|04000050|KEEP|—|lit_bldcnt_f3e4|View+0x1e bit 1: BLDCNT 0xfd, BLDALPHA 0x10, BLDY 8.|
|080ff40c|04000050|KEEP|—|lit_bldcnt_f40c|View+0x1f bit 5: darken blend with BLDY 6.|
|080ff410|00002fd0|EQ|CARD_LIST_BLDCNT_OBJ_DARKEN|lit_card_list_bldcnt_obj_darken_f410|OBJ first target, darken, BG0-BG3 and backdrop second target.|
|080ff42c|04000050|KEEP|—|lit_bldcnt_f42c|Clear BLDCNT when no blend flag is set.|

新建常量（`constants/card_list.inc`，并在 rom.s include）：`CARD_LIST_BG0CNT`=0x1c0a、`CARD_LIST_BG1CNT`=0x1d09、`CARD_LIST_BG2CNT`=0x1e83、`CARD_LIST_BG3CNT`=0x1f0b、`CARD_LIST_BG2HOFS_INIT`=0xfffc、`CARD_LIST_BG2VOFS_INIT`=0xffd0、`CARD_LIST_GPRNG_174_INIT`=0x5001、`BANLIST_NAME_GAME_STR_BASE`=0x1069、`CUSTOM_BANLIST_TABLE_EWRAM_OFFSET`=0x3fd0、`CARD_LIST_TITLE_TEXT_STYLE`=0x107、`CARD_LIST_DECK_COUNT_OFFSET`=0x1a16、`CARD_LIST_COUNT_SLOT5_OFFSET`=0x1a1e、`CARD_LIST_PANEL_WIN0H`=0x38b8、`CARD_LIST_PANEL_WIN0V`=0x1888、`CARD_LIST_BLDCNT_OBJ_DARKEN`=0x2fd0。复用：`GPRNG_MAIN_MENU_LAYOUT_FLAGS_OFFSET`、`GPRNG_STEP_CTR_MASK`、`NAME_INPUT_PAGE_STATE_CLEAR`、`BG_CHAR_VRAM_CB2`、`OBJ_TILE_VRAM_BASE`、`GSETTINGS_OFFSET`、`DISPCNT_BG1_CLEAR_U16_MASK`、`DISPCNT_WIN0_CLEAR_MASK`。不复用 `PACK_TEXT_FOREGROUND_PARAM`(0x107) 与 `MENU_BG1_HOFS_MINUS4`(0xfffc)：同值，但名称前缀指卡包文本和菜单 BG1，用于卡表标题样式和 BG2 偏移会误名。新 EWRAM 全局写入 `constants/ewram.inc`：`gCardListState`=0x0202a4d0（0x4ee4 B，init_card_list_scene_state 以此长度清零），`gCardListView`=0x0202f3c0（0x80 B，同函数清零）。

## 六、段外 ROM 数据（R7/R8）

`asm/rom.s` 的 `.incbin 0x1E5FD84, 0x1408` 切出：

- `boot_sequence_step_handlers` 09e5fd84，28 B：select_save_language_by_region+1、invoke_language_selection_page+1、init_gl_scene_hardware+1、load_title_ex_obj_resource_set_step+1、tick_title_ex_scene_state_machine+1、install_main_menu_or_new_game_handler+1、0。ROM 原值全部为奇地址。
- `card_list_text_tile_ranges` 09e5fff8，6 对 (首 tile, tile 数)：(0x258,0x2a)(0x282,0x2a)(0x2ac,0x2a)(0x2d6,0x2a)(0x230,0x28)(0x6e,0x32)。本段读第 4 项；其余 5 个池槽在 Seg-3 再接。下一个被引用地址为 09e60010。
- 09e600d4..09e6012c 五张光标坐标表（X,Y 有符号半字对）：page0 模式 0/2 4 项、page1 4 项、page3 7 项、page0 模式 1 3 项、page0 模式 3 4 项。项数以各索引的取值分支与相邻表首确定。
- `card_list_bg_palette_9` 09e60134，16 色：0000 7c00 001f 7c1f 03e0 7fe0 03ff 7fff 0000 7ef7 5eff 7eff 5ff7 7ff7 5fff 5ef7。目视色块：前 8 色为黑、蓝、红、品红、绿、青、黄、白，后 8 色为黑与 7 个浅色。`r8-palette9.png`。

其余区间保留 `.incbin`。

## 七、§5.1

无新增。

## 八、消费者证据（R6）

- 0x1a16：080fe936 `cmp #0x27; bhi`，≤39 时写 view+6=3（mode 0）；080fe97a 与 0x1a1e 比较（mode 1）。`render_deck_count_diff_label`（08100d70）显示二者之差。表基址 0x1a14 在 080ffc96 以 `+2*k` 索引。置信度：0x1a16 为卡组张数 med；0x1a1e 仅按表位置命名 high。
- 0x3fd0：080fe0d0..080fe0dc 计算 `idx*0x204 + EWRAM_BASE + 0x3fd0` 交给 resolve_prhlist_entry_name_ptr（读 +0x201 nameID）。idx 来自 gSettings bits 9:4（GSETTINGS_BANLIST_INDEX_CLEAR_MASK 同域），≤9 走 0x1069+idx 字符串。high。
- 0x5001 写 gPrng+0x174；同址其它场景写 0x0601/0x0401，语义未证，常量按地址中性命名。
- BGxCNT 四值按位域解码；WIN0H/WIN0V、BLDCNT 按 GBA 寄存器位域解码。high。
