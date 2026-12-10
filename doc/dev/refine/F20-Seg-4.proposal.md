# Refine Proposal: F20-Seg-4 [080ec2d0..080ed484)

## 段测绘

从 Seg-3 的右端起按地址推进。本段范围为 `[0x080ec2d0,0x080ed484)`，4,532 B。有 3 个原生 Function、17 个已定义 word、11 个数据自动主标签、1 处 2 B 结构化对齐、4 处原始块共 4,028 B。依照源码现行指令字节、数据、对齐与原始块重建段内字节。 [路线图](20_anim_jp_tileblit.md#五地址序路线图) [本段汇编](../../../asm/20_anim_jp_tileblit.s#L6508)

| 入口 | 原生名称 | 原 Function body（右端不含） | 新状态 |
|---|---|---|---|
|080ec2d0|compute_active_slot_ratio_pct|[080ec2d0,080ec314)|保留 ID、名称、body，修订 plate。|
|080ec31c|-|-|建立 load_your_status_graphics_and_stats。body 取 [080ec31c,080ecce8) 内逐址复核的 868 条指令，排除字面量槽及对齐。|
|080ecce8|write_pack_scroll_oam_entries|[080ecce8,080ece24)|保留 ID、body，订正为 write_your_status_oam_entries。|
|080ece40|enter_your_status_page|[080ece40,080ece62), [080ed474,080ed484)|保留 ID、名称，合入 [080ecec4,080ed474) 的已验证指令体，排除字面量池和对齐。完整 body 为 [080ece40,080ed484) 内 617 条指令，排除分派表和字面量。|

## 块引用与 R4 / R7 分工

| 原始块（右端不含） | B | 原始物理匹配 | 可验证的入口或消费 | 处理 |
|---|---:|---|---|---|
|[080ec31c,080ec4c4)|424|087ce7ca → 080ec3be|已恢复 Your Status case 0 在 080ecec8 BL 080ec31c。|R4 402 B 指令、5 个 word、2 B 对齐。|
|[080ec4d8,080ecce8)|2,064|08212681 → 080ec7f9|080ec4ac 的无条件 B 越过常量池进到 080ec522。其余是同一函数可达分支、读槽和尾部返回。|R4 1,434 B 指令、153 个 word、18 B 对齐。|
|[080ece6c,080ecec0)|84|080ece68 → 080ece6c、08b6f371 → 080ece6f|080ece52 的上界 0x15，080ece58..60 读取 u32 表项并写 Thumb PC。|在原址结构化前 21 个表项，再与既有 ecec0 字合并为完整 22 项。|
|[080ecec4,080ed474)|1,456|44 个匹配，逐个区分表值与资产偶合|11 个表内 case 入口加默认尾 080ed474；直接分支、PC 读取和返回覆盖范围。|R4 1,248 B 指令、49 个 word、12 B 对齐。|

四处原始块均有可验证消费。恢复的 **3,084 B 指令 + 207 个字面量 word（828 B）+ 21 个表项 word（84 B）+ 16 处对齐（32 B）= 4,028 B**。§5.1 新登记 0。两处 R7 段外 carve 另见后文。

### 原生库存与误配证据

写入依据均来自 `output/ghidra-runs/F20-Seg-4/`。native-before.json SHA256 `1cc074d2ff233c606015877b13c65d50a75b9c7caa7e70d46534e60c4880f308`，function-context-before.json SHA256 `478aca1a51aea05cc53bdb3c79e648d401e9d3a94a4d69a043bf0151309a5c8e`，supplemental-before.json SHA256 `fc8fd6df0badc3bc92d7b58419531746a5fdab2a727aa896f58860f10629c74b`。补充库存覆盖本提案 66 个 REF 地址及初评的 equate 集合。落地预检按修订后的槽表核对复用值及既有引用，包含 Seg-3 的 `LANG_SELECT_STAGE_CLEAR_MASK`。

基线在四个原始块无既有指令、数据定义或函数归属。唯一已识别的表字 DATA 边来自原块外 `080ecec0`。按原模式走查 25 个已导出模块中的 441,998 个 Thumb 半字和 375 条 ARM 指令，已导出代码的直接分支、PC 相对读取或 ADR 均不进入四块或两处段外数据。新解码流的直接边及表的内联目标由下文覆盖。

`087ce7ca`、`08b6f371` 和 `086c6d78` 分别落在与原 ROM 整片吻合的 4,800 B 6bpp 图块 `tb0599.bin+0x24a`、`tb1391.bin+0xbf1` 与 `tb0374.bin+0x2b8`。 `08212681` 是原始数据范围 `[08208478,0825c37c)` 中的非对齐数值，所指 `080ec7f8` 在状态文本计算中间，依赖已建立的寄存器和栈。第四块的 44 个物理匹配中有 11 条真实表指针，第 22 格在原始表范围外；其它 33 个物理匹配由 1 个卡图字节值、28 个 `[08197d7c,081bd7e4)` 内值及 4 个 `[081cf700,081d7ea0)` 内值组成。后两处源块的相邻取值重复类似 `05 d4 14 09 d3 15 07 e0 02 d3 0e 08 d3 11` 与 `d2 04 0f d2 0b 0f d2 10 08 d2 0e 08 d2 0b` 的字节记录，含多个不对齐匹配，目标多为 `080ed300` 的池内部或 BL 的第二半字。表内偶地址逐格按实际 MOV-PC 消费验证；匿名匹配无独立调用/字面量池结构的佐证。 [后部原始数据](../../../asm/24_libc_runtime.s#L8926) [卡图结构](../../../asm/rom.s#L146)

### 可达流解码合同

按 Thumb ARMv4T 模式从 `080ec31c`、`080ece40` 和下表 12 个已有状态目标分别解码。PC 相对 LDR 用 `((PC+4)&~3) + imm8*4` 得到池槽。条件分支保留真假边，直接 BL 查目标且保留回边，B 沿目标，BX 返回。现有 `080ece60` 是 `mov pc, r0`，表中保存的是偶地址，12 个不同流程目标都按 Thumb 逐个落实。预先确认列表中已有定义的 17 个 word 和 1 处 .zero，既有 5 个无名 VRAM word 位于池中，既有 `080ecec0` 是最后一个 case 表项。

第一函数有 868 条指令、1,836 指令字节、163 个 literal 和 10 处对齐。第二函数有 617 条指令、1,298 指令字节、51 个 literal、22 个 case 项、7 处对齐。每段可达指令地址集由其完整窗口减去下表 literal 的 4 B 单元、case 表和对齐得到。复核分支目标均落在已验证的指令地址，且 BL 二半字和 PC-relative LDR 解析一致。完整解码扫描的中间证据为 `output/ghidra-runs/F20-Seg-4/executor-flow.json`。落地先预检字面量/表/对齐和目标，设置 Thumb context 后逐可达入口 disassemble，禁止按连续地址将池/表当指令。新 Function 用精确指令 AddressSet 建立。既有两段体的 `enter_your_status_page` 使用原 Function ID 并合并恢复的指令 AddressSet。

对齐起址（各 2 B）：
- load_your_status_graphics_and_stats：`080ec4ae,080ec556,080ec6b6,080ec6f6,080ec702,080ec73e,080ec97e,080ecb9a,080ecc5e,080eccd6`。
- enter_your_status_page：`080ece62`（既有），`080ecf12,080ecf62,080ecff2,080ed2ee,080ed336,080ed38e`。

### Your Status 分派表

本表位于已分析函数的入口内联数据。Ghidra 在 `080ece6c` 定义 `your_status_stage_targets` 并保留 22 个独立 4 B code unit，`080ecec0` 的既有 DEFAULT DATA 边原样保留。其它 21 格按原值各增加一条 operand 0 primary USER_DEFINED DATA。每个目标地址用下列代码标签，在 `080ece60` 建 12 条 COMPUTED_JUMP 到已解码偶地址；调用方 Function 体保持单一，不建 case Function。GNU 每项使用对应标签本身，低位 0，不加 1。 `080ece68` 的 GNU 值是 `your_status_stage_targets`。

| 槽 | 状态 | 原始 u32 | GAS 表达式 |
|---|---:|---:|---|
|080ece6c|0|080ecec4|your_status_stage_0|
|080ece70|1|080ecf24|your_status_stage_1|
|080ece74|2|080ecf6c|your_status_stage_2|
|080ece78|3|080ed088|your_status_stage_3|
|080ece7c|4|080ed474|your_status_stage_exit|
|080ece80|5|080ed474|your_status_stage_exit|
|080ece84|6|080ed474|your_status_stage_exit|
|080ece88|7|080ed474|your_status_stage_exit|
|080ece8c|8|080ed474|your_status_stage_exit|
|080ece90|9|080ed474|your_status_stage_exit|
|080ece94|10|080ed09a|your_status_stage_10|
|080ece98|11|080ed0be|your_status_stage_11|
|080ece9c|12|080ed13e|your_status_stage_12|
|080ecea0|13|080ed474|your_status_stage_exit|
|080ecea4|14|080ed474|your_status_stage_exit|
|080ecea8|15|080ed290|your_status_stage_15|
|080eceac|16|080ed2b4|your_status_stage_16|
|080eceb0|17|080ed474|your_status_stage_exit|
|080eceb4|18|080ed474|your_status_stage_exit|
|080eceb8|19|080ed474|your_status_stage_exit|
|080ecebc|20|080ed348|your_status_stage_20|
|080ecec0|21|080ed39c|your_status_stage_21|

调用入口 roles 由现行 `options_rows[0]` 指针确认。跳表地址 080ed39c 已验证起始指令为 `movs r3,#0`，在其后进入名称输入分支。取第一层表项后不再经过第二次 PC 间接分派。 [菜单入口](../../../data/main-menu.s#L89) [范围检查及分派](../../../asm/20_anim_jp_tileblit.s#L6747)

## R1–R3 槽计划

22 个 case 项使用前表。其余 223 个槽由 207 个新识别 literal 和 16 个既有槽构成。下表使用 38 处 EQ_NEW（24 个新名）、46 处 EQ_REUSE、137 处 REF_ADD、2 处 REF_REUSE。 `UNDEFINED` 表示基线无 CodeUnit；其余 `-` 表示既有 CodeUnit 无主标签。新增先创建原值 `dword` 单元，并在 Thumb 读槽处检查 Ghidra 的 READ 边指向本槽。既有无名 5 格保留当前 4 B CodeUnit 和原先 VRAM DATA 目标，同时按 EQ 绑定写出命名表达式。所有行的槽主标签设为 USER_DEFINED。EQ 槽按行指定常量和值，REF_ADD 加 operand 0 primary USER_DEFINED DATA，REF_REUSE 保留现有原生引用来源、目标、主位和类型。

| 槽 | 原原生主标签 | ROM u32 | 动作 | REF 目标 | GAS 值表达式 | 新槽名 | Thumb 读槽 PC | ASCII EOL |
|---|---|---:|---|---|---|---|---|---|
|080ec314|DWORD_080ec314|02000000|REF_ADD|02000000|EWRAM_BASE|your_status_save_ewram_base_c314|080ec2e4|Base used with an immediate offset to read a saved value.|
|080ec318|DWORD_080ec318|00006c3c|EQ_REUSE|-|GPRNG_CHALLENGE_ENTRY_OFF|your_status_challenge_record_array_offset_c318|080ec2e8|Offset of the saved four-byte challenge record array from EWRAM_BASE.|
|080ec4b0|UNDEFINED|0800fdb0|REF_ADD|0800fdb0|your_status_bg_bundle_first|your_status_bg_bundle_first_ptr_c4b0|080ec32c|First palette, 4bpp tile and tilemap bundle for the Your Status page.|
|080ec4b4|UNDEFINED|08010538|REF_ADD|08010538|your_status_bg_bundle_second|your_status_bg_bundle_second_ptr_c4b4|080ec33a|Second palette, 4bpp tile and tilemap bundle for the Your Status page.|
|080ec4b8|UNDEFINED|09896290|REF_ADD|09896290|icon_palettes_base|your_status_icon_palettes_ptr_c4b8|080ec386|Source of the 0x20-byte OBJ palette record for each icon.|
|080ec4bc|UNDEFINED|06004000|EQ_REUSE|-|BG_CHAR_VRAM_CB2|your_status_bg_char_tile_base_c4bc|080ec396|BG character VRAM base used for the copied 3 by 3 icon tiles.|
|080ec4c0|UNDEFINED|0988cf30|REF_ADD|0988cf30|icon_tiles_base|your_status_icon_tiles_ptr_c4c0|080ec39a|Source of the 0x120-byte 3 by 3 tile record for each icon.|
|080ec4c4|-|06000002|EQ_REUSE|-|BG_SCREEN_TILE_OFF_1|your_status_icon_bg_map_row0_col1_c4c4|080ec3b4|BG map base plus two bytes, column 1 of the icon tile block.|
|080ec4c8|-|06000040|EQ_REUSE|-|BG_SCREEN_ROW1_OFF|your_status_icon_bg_map_row1_col0_c4c8|080ec3c4|BG map base plus one map row, for the icon tile block.|
|080ec4cc|-|06000044|EQ_NEW|-|YOUR_STATUS_ICON_BG_MAP_ROW1_COL2|your_status_icon_bg_map_row1_col2_c4cc|080ec3d4|BG map row 1 and column 2 destination for the icon tile block.|
|080ec4d0|-|06000082|EQ_NEW|-|YOUR_STATUS_ICON_BG_MAP_ROW2_COL1|your_status_icon_bg_map_row2_col1_c4d0|080ec3e4|BG map row 2 and column 1 destination for the icon tile block.|
|080ec4d4|-|06000084|EQ_NEW|-|YOUR_STATUS_ICON_BG_MAP_ROW2_COL2|your_status_icon_bg_map_row2_col2_c4d4|080ec3ec|BG map row 2 and column 2 destination for the icon tile block.|
|080ec4d8|UNDEFINED|03000040|REF_ADD|03000040|gPrng|your_status_frame_state_ptr_c4d8|080ec416|IWRAM state base for submenu stage, input, or animation fields.|
|080ec4dc|UNDEFINED|06010000|EQ_REUSE|-|OBJ_TILE_VRAM_BASE|your_status_obj_tile_vram_base_c4dc|080ec422|Clear OBJ tile VRAM and load the Your Status OBJ tiles.|
|080ec4e0|UNDEFINED|05000220|EQ_REUSE|-|OBJ_PAL_SLOT_1|your_status_main_obj_palette_base_c4e0|080ec42e|Destination for the 32-byte Your Status OBJ palette.|
|080ec4e4|UNDEFINED|080114f0|REF_ADD|080114f0|your_status_obj_palette|your_status_obj_palette_ptr_c4e4|080ec430|Source of 32 bytes copied to OBJ palette slot 1.|
|080ec4e8|UNDEFINED|08011510|REF_ADD|08011510|your_status_obj_tiles|your_status_obj_tiles_ptr_c4e8|080ec438|Source of 0x2000 bytes copied to OBJ tile VRAM.|
|080ec4ec|UNDEFINED|02000000|REF_ADD|02000000|EWRAM_BASE|your_status_save_ewram_base_c4ec|080ec444|Base used with an immediate offset to read a saved value.|
|080ec4f0|UNDEFINED|00006e57|EQ_NEW|-|PLAYER_ICON_NAME_MODE_EWRAM_OFFSET|your_status_player_icon_record_offset_c4f0|080ec446|Offset of the saved player icon and low three name-mode bits.|
|080ec4f4|UNDEFINED|02006ed0|REF_ADD|02006ed0|gFontJpCtx|your_status_font_context_ptr_c4f4|080ec45c|Font render context updated for the selected name or interface language.|
|080ec4f8|UNDEFINED|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|your_status_language_settings_offset_c4f8|080ec45e|Offset of the saved language selection in EWRAM.|
|080ec4fc|UNDEFINED|09e5f854|REF_ADD|09e5f854|font_jp_base_table|your_status_font_dispatch_table_ptr_c4fc|080ec47c|Font dispatch table indexed by the selected encoding and outline flags.|
|080ec500|UNDEFINED|09dc011c|REF_ADD|09dc011c|game_str_ja_0893|your_status_title_ja_text_ptr_c500|080ec4a2|Address of the Japanese Your Status string.|
|080ec504|UNDEFINED|0003ab58|EQ_NEW|-|YOUR_STATUS_TITLE_ES_DELTA|your_status_title_es_delta_c504|080ec4a8|Add to the Japanese Your Status title to reach the Spanish title.|
|080ec50c|UNDEFINED|09def0a8|REF_ADD|09def0a8|game_str_it_0893|your_status_title_it_text_ptr_c50c|080ec508|Address of the Italian Your Status string.|
|080ec514|UNDEFINED|09de2c0c|REF_ADD|09de2c0c|game_str_fr_0893|your_status_title_fr_text_ptr_c514|080ec510|Address of the French Your Status string.|
|080ec51c|UNDEFINED|09dd6892|REF_ADD|09dd6892|game_str_de_0893|your_status_title_de_text_ptr_c51c|080ec518|Address of the German Your Status string.|
|080ec558|UNDEFINED|09dcaef0|REF_ADD|09dcaef0|game_str_en_0893|your_status_title_en_text_ptr_c558|080ec520|Address of the English Your Status string.|
|080ec55c|UNDEFINED|02000000|REF_ADD|02000000|EWRAM_BASE|your_status_save_ewram_base_c55c|080ec52e|Base used with an immediate offset to read a saved value.|
|080ec560|UNDEFINED|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|your_status_language_settings_offset_c560|080ec530|Offset of the saved language selection in EWRAM.|
|080ec564|UNDEFINED|09dc011c|REF_ADD|09dc011c|game_str_ja_0893|your_status_title_ja_text_ptr_c564|080ec54a|Address of the Japanese Your Status string.|
|080ec568|UNDEFINED|0003ab58|EQ_NEW|-|YOUR_STATUS_TITLE_ES_DELTA|your_status_title_es_delta_c568|080ec550|Add to the Japanese Your Status title to reach the Spanish title.|
|080ec570|UNDEFINED|09def0a8|REF_ADD|09def0a8|game_str_it_0893|your_status_title_it_text_ptr_c570|080ec56c|Address of the Italian Your Status string.|
|080ec578|UNDEFINED|09de2c0c|REF_ADD|09de2c0c|game_str_fr_0893|your_status_title_fr_text_ptr_c578|080ec574|Address of the French Your Status string.|
|080ec580|UNDEFINED|09dd6892|REF_ADD|09dd6892|game_str_de_0893|your_status_title_de_text_ptr_c580|080ec57c|Address of the German Your Status string.|
|080ec5c8|UNDEFINED|09dcaef0|REF_ADD|09dcaef0|game_str_en_0893|your_status_title_en_text_ptr_c5c8|080ec584|Address of the English Your Status string.|
|080ec5cc|UNDEFINED|02000000|REF_ADD|02000000|EWRAM_BASE|your_status_save_ewram_base_c5cc|080ec590|Base used with an immediate offset to read a saved value.|
|080ec5d0|UNDEFINED|00006e57|EQ_NEW|-|PLAYER_ICON_NAME_MODE_EWRAM_OFFSET|your_status_player_icon_record_offset_c5d0|080ec592|Offset of the saved player icon and low three name-mode bits.|
|080ec5d4|UNDEFINED|02006ed0|REF_ADD|02006ed0|gFontJpCtx|your_status_font_context_ptr_c5d4|080ec59e|Font render context updated for the selected name or interface language.|
|080ec5d8|UNDEFINED|09e5f854|REF_ADD|09e5f854|font_jp_base_table|your_status_font_dispatch_table_ptr_c5d8|080ec5aa|Font dispatch table indexed by the selected encoding and outline flags.|
|080ec5dc|UNDEFINED|00006e48|EQ_NEW|-|PLAYER_NAME_EWRAM_OFFSET|your_status_player_name_offset_c5dc|080ec5b8|Offset of the saved name buffer in EWRAM.|
|080ec6b8|UNDEFINED|02006ed0|REF_ADD|02006ed0|gFontJpCtx|your_status_font_context_ptr_c6b8|080ec5e0,080ec60e|Font render context updated for the selected name or interface language.|
|080ec6bc|UNDEFINED|09e5f854|REF_ADD|09e5f854|font_jp_base_table|your_status_font_dispatch_table_ptr_c6bc|080ec5ea,080ec630|Font dispatch table indexed by the selected encoding and outline flags.|
|080ec6c0|UNDEFINED|00006e48|EQ_NEW|-|PLAYER_NAME_EWRAM_OFFSET|your_status_player_name_offset_c6c0|080ec600|Offset of the saved name buffer in EWRAM.|
|080ec6c4|UNDEFINED|02000000|REF_ADD|02000000|EWRAM_BASE|your_status_save_ewram_base_c6c4|080ec610|Base used with an immediate offset to read a saved value.|
|080ec6c8|UNDEFINED|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|your_status_language_settings_offset_c6c8|080ec612|Offset of the saved language selection in EWRAM.|
|080ec6cc|UNDEFINED|09e5eeac|REF_ADD|09e5eeac|your_status_rank_text_ids|your_status_rank_text_id_table_ptr_c6cc|080ec646|Rank 0 through 11 selects a game string ID from this halfword table.|
|080ec6d0|UNDEFINED|00006c3c|EQ_REUSE|-|GPRNG_CHALLENGE_ENTRY_OFF|your_status_challenge_record_array_offset_c6d0|080ec648|Offset of the saved four-byte challenge record array from EWRAM_BASE.|
|080ec6d4|UNDEFINED|08000f40|REF_ADD|08000f40|game_str_pointer_table|your_status_game_string_offset_table_ptr_c6d4|080ec65a|Six localized text offsets per row for resolving the rank string.|
|080ec6d8|UNDEFINED|09db9c10|REF_ADD|09db9c10|game_str_ja|your_status_jp_game_string_base_c6d8|080ec674|Base added to relative text offsets from the game string table.|
|080ec6dc|UNDEFINED|00006c38|EQ_REUSE|-|MONEY_DP_EWRAM_OFFSET|your_status_duelist_points_offset_c6dc|080ec682|Offset of the saved duelist point balance in EWRAM.|
|080ec6e0|UNDEFINED|0000654c|EQ_NEW|-|YOUR_STATUS_DP_UNIT_JA_OFFSET|your_status_dp_label_ja_text_offset_c6e0|080ec6a8|Japanese DP unit string offset from game_str_ja.|
|080ec6e4|UNDEFINED|000410ae|EQ_NEW|-|YOUR_STATUS_DP_UNIT_ES_OFFSET|your_status_dp_label_es_text_offset_c6e4|080ec6b0|Spanish DP unit string offset from game_str_ja.|
|080ec6ec|UNDEFINED|000354de|EQ_NEW|-|YOUR_STATUS_DP_UNIT_IT_OFFSET|your_status_dp_label_it_text_offset_c6ec|080ec6e8|Italian DP unit string offset from game_str_ja.|
|080ec6f8|UNDEFINED|0002904e|EQ_NEW|-|YOUR_STATUS_DP_UNIT_FR_OFFSET|your_status_dp_label_fr_text_offset_c6f8|080ec6f0|French DP unit string offset from game_str_ja.|
|080ec704|UNDEFINED|0001ccc8|EQ_NEW|-|YOUR_STATUS_DP_UNIT_DE_OFFSET|your_status_dp_label_de_text_offset_c704|080ec6fc|German DP unit string offset from game_str_ja.|
|080ec740|UNDEFINED|0001131c|EQ_NEW|-|YOUR_STATUS_DP_UNIT_EN_OFFSET|your_status_dp_label_en_text_offset_c740|080ec708|English DP unit string offset from game_str_ja.|
|080ec744|UNDEFINED|02000000|REF_ADD|02000000|EWRAM_BASE|your_status_save_ewram_base_c744|080ec716|Base used with an immediate offset to read a saved value.|
|080ec748|UNDEFINED|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|your_status_language_settings_offset_c748|080ec718|Offset of the saved language selection in EWRAM.|
|080ec74c|UNDEFINED|09dbe758|REF_ADD|09dbe758|game_str_ja_0559|your_status_total_ja_text_ptr_c74c|080ec732|Address of the Japanese Total string.|
|080ec750|UNDEFINED|0003ab1c|EQ_NEW|-|YOUR_STATUS_TOTAL_ES_DELTA|your_status_total_label_es_delta_c750|080ec738|Add to the Japanese Total label to reach the Spanish Total label.|
|080ec758|UNDEFINED|09ded5d6|REF_ADD|09ded5d6|game_str_it_0559|your_status_total_it_text_ptr_c758|080ec754|Address of the Italian Total string.|
|080ec760|UNDEFINED|09de113c|REF_ADD|09de113c|game_str_fr_0559|your_status_total_fr_text_ptr_c760|080ec75c|Address of the French Total string.|
|080ec768|UNDEFINED|09dd4ea8|REF_ADD|09dd4ea8|game_str_de_0559|your_status_total_de_text_ptr_c768|080ec764|Address of the German Total string.|
|080ec7c8|UNDEFINED|09dc9810|REF_ADD|09dc9810|game_str_en_0559|your_status_total_en_text_ptr_c7c8|080ec76c|Address of the English Total string.|
|080ec7cc|UNDEFINED|02000000|REF_ADD|02000000|EWRAM_BASE|your_status_save_ewram_base_c7cc|080ec7a0|Base used with an immediate offset to read a saved value.|
|080ec7d0|UNDEFINED|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|your_status_language_settings_offset_c7d0|080ec7a2|Offset of the saved language selection in EWRAM.|
|080ec7d4|UNDEFINED|09dc0158|REF_ADD|09dc0158|game_str_ja_0897|your_status_percent_suffix_ja_text_ptr_c7d4|080ec7bc|Address of the Japanese percent sign string.|
|080ec7d8|UNDEFINED|0003ab64|EQ_NEW|-|YOUR_STATUS_PERCENT_SUFFIX_ES_DELTA|your_status_percent_suffix_es_delta_c7d8|080ec7c2|Add to the Japanese percent sign address to reach the Spanish percent sign.|
|080ec7e0|UNDEFINED|09def0ec|REF_ADD|09def0ec|game_str_it_0897|your_status_percent_suffix_it_text_ptr_c7e0|080ec7dc|Address of the Italian percent sign string.|
|080ec7e8|UNDEFINED|09de2c5c|REF_ADD|09de2c5c|game_str_fr_0897|your_status_percent_suffix_fr_text_ptr_c7e8|080ec7e4|Address of the French percent sign string.|
|080ec7f0|UNDEFINED|09dd68d6|REF_ADD|09dd68d6|game_str_de_0897|your_status_percent_suffix_de_text_ptr_c7f0|080ec7ec|Address of the German percent sign string.|
|080ec828|UNDEFINED|09dcaf2a|REF_ADD|09dcaf2a|game_str_en_0897|your_status_percent_suffix_en_text_ptr_c828|080ec7f4|Address of the English percent sign string.|
|080ec82c|UNDEFINED|02000000|REF_ADD|02000000|EWRAM_BASE|your_status_save_ewram_base_c82c|080ec800|Base used with an immediate offset to read a saved value.|
|080ec830|UNDEFINED|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|your_status_language_settings_offset_c830|080ec802|Offset of the saved language selection in EWRAM.|
|080ec834|UNDEFINED|09dbffda|REF_ADD|09dbffda|duel_puzzle_title_jp|your_status_duel_puzzle_ja_text_ptr_c834|080ec81c|Address of the Japanese Duel Puzzle string.|
|080ec838|UNDEFINED|0003ab30|EQ_REUSE|-|DUEL_PUZZLE_TITLE_ES_FROM_JP_OFF|your_status_duel_puzzle_title_es_delta_c838|080ec822|Add to the Japanese Duel Puzzle title to reach the Spanish title.|
|080ec840|UNDEFINED|09deef46|REF_ADD|09deef46|duel_puzzle_title_it|your_status_duel_puzzle_it_text_ptr_c840|080ec83c|Address of the Italian Duel Puzzle string.|
|080ec848|UNDEFINED|09de2aa2|REF_ADD|09de2aa2|duel_puzzle_title_fr|your_status_duel_puzzle_fr_text_ptr_c848|080ec844|Address of the French Duel Puzzle string.|
|080ec850|UNDEFINED|09dd670e|REF_ADD|09dd670e|duel_puzzle_title_de|your_status_duel_puzzle_de_text_ptr_c850|080ec84c|Address of the German Duel Puzzle string.|
|080ec8a0|UNDEFINED|09dcadc2|REF_ADD|09dcadc2|duel_puzzle_title_en|your_status_duel_puzzle_en_text_ptr_c8a0|080ec854|Address of the English Duel Puzzle string.|
|080ec8a4|UNDEFINED|02000000|REF_ADD|02000000|EWRAM_BASE|your_status_save_ewram_base_c8a4|080ec878|Base used with an immediate offset to read a saved value.|
|080ec8a8|UNDEFINED|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|your_status_language_settings_offset_c8a8|080ec87a|Offset of the saved language selection in EWRAM.|
|080ec8ac|UNDEFINED|09dc0158|REF_ADD|09dc0158|game_str_ja_0897|your_status_percent_suffix_ja_text_ptr_c8ac|080ec894|Address of the Japanese percent sign string.|
|080ec8b0|UNDEFINED|0003ab64|EQ_NEW|-|YOUR_STATUS_PERCENT_SUFFIX_ES_DELTA|your_status_percent_suffix_es_delta_c8b0|080ec89a|Add to the Japanese percent sign address to reach the Spanish percent sign.|
|080ec8b8|UNDEFINED|09def0ec|REF_ADD|09def0ec|game_str_it_0897|your_status_percent_suffix_it_text_ptr_c8b8|080ec8b4|Address of the Italian percent sign string.|
|080ec8c0|UNDEFINED|09de2c5c|REF_ADD|09de2c5c|game_str_fr_0897|your_status_percent_suffix_fr_text_ptr_c8c0|080ec8bc|Address of the French percent sign string.|
|080ec8c8|UNDEFINED|09dd68d6|REF_ADD|09dd68d6|game_str_de_0897|your_status_percent_suffix_de_text_ptr_c8c8|080ec8c4|Address of the German percent sign string.|
|080ec900|UNDEFINED|09dcaf2a|REF_ADD|09dcaf2a|game_str_en_0897|your_status_percent_suffix_en_text_ptr_c900|080ec8cc|Address of the English percent sign string.|
|080ec904|UNDEFINED|02000000|REF_ADD|02000000|EWRAM_BASE|your_status_save_ewram_base_c904|080ec8d8|Base used with an immediate offset to read a saved value.|
|080ec908|UNDEFINED|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|your_status_language_settings_offset_c908|080ec8da|Offset of the saved language selection in EWRAM.|
|080ec90c|UNDEFINED|09dbffe8|REF_ADD|09dbffe8|limited_duel_title_jp|your_status_limited_duel_ja_text_ptr_c90c|080ec8f4|Address of the Japanese Limited Duel string.|
|080ec910|UNDEFINED|0003ab32|EQ_REUSE|-|CHALLENGE_TITLE_ES_FROM_JP_OFF|your_status_limited_duel_title_es_delta_c910|080ec8fa|Add to the Japanese Limited Duel title to reach the Spanish title.|
|080ec918|UNDEFINED|09deef54|REF_ADD|09deef54|limited_duel_title_it|your_status_limited_duel_it_text_ptr_c918|080ec914|Address of the Italian Limited Duel string.|
|080ec920|UNDEFINED|09de2aae|REF_ADD|09de2aae|limited_duel_title_fr|your_status_limited_duel_fr_text_ptr_c920|080ec91c|Address of the French Limited Duel string.|
|080ec928|UNDEFINED|09dd671a|REF_ADD|09dd671a|limited_duel_title_de|your_status_limited_duel_de_text_ptr_c928|080ec924|Address of the German Limited Duel string.|
|080ec980|UNDEFINED|09dcadce|REF_ADD|09dcadce|limited_duel_title_en|your_status_limited_duel_en_text_ptr_c980|080ec92c|Address of the English Limited Duel string.|
|080ec984|UNDEFINED|02000000|REF_ADD|02000000|EWRAM_BASE|your_status_save_ewram_base_c984|080ec956|Base used with an immediate offset to read a saved value.|
|080ec988|UNDEFINED|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|your_status_language_settings_offset_c988|080ec958|Offset of the saved language selection in EWRAM.|
|080ec98c|UNDEFINED|09dc0158|REF_ADD|09dc0158|game_str_ja_0897|your_status_percent_suffix_ja_text_ptr_c98c|080ec972|Address of the Japanese percent sign string.|
|080ec990|UNDEFINED|0003ab64|EQ_NEW|-|YOUR_STATUS_PERCENT_SUFFIX_ES_DELTA|your_status_percent_suffix_es_delta_c990|080ec978|Add to the Japanese percent sign address to reach the Spanish percent sign.|
|080ec998|UNDEFINED|09def0ec|REF_ADD|09def0ec|game_str_it_0897|your_status_percent_suffix_it_text_ptr_c998|080ec994|Address of the Italian percent sign string.|
|080ec9a0|UNDEFINED|09de2c5c|REF_ADD|09de2c5c|game_str_fr_0897|your_status_percent_suffix_fr_text_ptr_c9a0|080ec99c|Address of the French percent sign string.|
|080ec9a8|UNDEFINED|09dd68d6|REF_ADD|09dd68d6|game_str_de_0897|your_status_percent_suffix_de_text_ptr_c9a8|080ec9a4|Address of the German percent sign string.|
|080ec9e0|UNDEFINED|09dcaf2a|REF_ADD|09dcaf2a|game_str_en_0897|your_status_percent_suffix_en_text_ptr_c9e0|080ec9ac|Address of the English percent sign string.|
|080ec9e4|UNDEFINED|02000000|REF_ADD|02000000|EWRAM_BASE|your_status_save_ewram_base_c9e4|080ec9b8|Base used with an immediate offset to read a saved value.|
|080ec9e8|UNDEFINED|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|your_status_language_settings_offset_c9e8|080ec9ba|Offset of the saved language selection in EWRAM.|
|080ec9ec|UNDEFINED|09dbfff6|REF_ADD|09dbfff6|theme_duel_title_jp|your_status_theme_duel_ja_text_ptr_c9ec|080ec9d4|Address of the Japanese Theme Duel string.|
|080ec9f0|UNDEFINED|0003ab34|EQ_REUSE|-|THEME_DUEL_TITLE_ES_FROM_JP_OFF|your_status_theme_duel_title_es_delta_c9f0|080ec9da|Add to the Japanese Theme Duel title to reach the Spanish title.|
|080ec9f8|UNDEFINED|09deef64|REF_ADD|09deef64|theme_duel_title_it|your_status_theme_duel_it_text_ptr_c9f8|080ec9f4|Address of the Italian Theme Duel string.|
|080eca00|UNDEFINED|09de2aba|REF_ADD|09de2aba|theme_duel_title_fr|your_status_theme_duel_fr_text_ptr_ca00|080ec9fc|Address of the French Theme Duel string.|
|080eca08|UNDEFINED|09dd672c|REF_ADD|09dd672c|theme_duel_title_de|your_status_theme_duel_de_text_ptr_ca08|080eca04|Address of the German Theme Duel string.|
|080eca64|UNDEFINED|09dcaddc|REF_ADD|09dcaddc|theme_duel_title_en|your_status_theme_duel_en_text_ptr_ca64|080eca0c|Address of the English Theme Duel string.|
|080eca68|UNDEFINED|02000000|REF_ADD|02000000|EWRAM_BASE|your_status_save_ewram_base_ca68|080eca3c|Base used with an immediate offset to read a saved value.|
|080eca6c|UNDEFINED|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|your_status_language_settings_offset_ca6c|080eca3e|Offset of the saved language selection in EWRAM.|
|080eca70|UNDEFINED|09dc0158|REF_ADD|09dc0158|game_str_ja_0897|your_status_percent_suffix_ja_text_ptr_ca70|080eca58|Address of the Japanese percent sign string.|
|080eca74|UNDEFINED|0003ab64|EQ_NEW|-|YOUR_STATUS_PERCENT_SUFFIX_ES_DELTA|your_status_percent_suffix_es_delta_ca74|080eca5e|Add to the Japanese percent sign address to reach the Spanish percent sign.|
|080eca7c|UNDEFINED|09def0ec|REF_ADD|09def0ec|game_str_it_0897|your_status_percent_suffix_it_text_ptr_ca7c|080eca78|Address of the Italian percent sign string.|
|080eca84|UNDEFINED|09de2c5c|REF_ADD|09de2c5c|game_str_fr_0897|your_status_percent_suffix_fr_text_ptr_ca84|080eca80|Address of the French percent sign string.|
|080eca8c|UNDEFINED|09dd68d6|REF_ADD|09dd68d6|game_str_de_0897|your_status_percent_suffix_de_text_ptr_ca8c|080eca88|Address of the German percent sign string.|
|080ecac4|UNDEFINED|09dcaf2a|REF_ADD|09dcaf2a|game_str_en_0897|your_status_percent_suffix_en_text_ptr_cac4|080eca90|Address of the English percent sign string.|
|080ecac8|UNDEFINED|02000000|REF_ADD|02000000|EWRAM_BASE|your_status_save_ewram_base_cac8|080eca9c|Base used with an immediate offset to read a saved value.|
|080ecacc|UNDEFINED|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|your_status_language_settings_offset_cacc|080eca9e|Offset of the saved language selection in EWRAM.|
|080ecad0|UNDEFINED|09dc0006|REF_ADD|09dc0006|survival_duel_title_jp|your_status_survival_duel_ja_text_ptr_cad0|080ecab8|Address of the Japanese Survival Duel string.|
|080ecad4|UNDEFINED|0003ab32|EQ_REUSE|-|CHALLENGE_TITLE_ES_FROM_JP_OFF|your_status_survival_duel_title_es_delta_cad4|080ecabe|Add to the Japanese Survival Duel title to reach the Spanish title.|
|080ecadc|UNDEFINED|09deef70|REF_ADD|09deef70|survival_duel_title_it|your_status_survival_duel_it_text_ptr_cadc|080ecad8|Address of the Italian Survival Duel string.|
|080ecae4|UNDEFINED|09de2ac8|REF_ADD|09de2ac8|survival_duel_title_fr|your_status_survival_duel_fr_text_ptr_cae4|080ecae0|Address of the French Survival Duel string.|
|080ecaec|UNDEFINED|09dd6740|REF_ADD|09dd6740|survival_duel_title_de|your_status_survival_duel_de_text_ptr_caec|080ecae8|Address of the German Survival Duel string.|
|080ecb34|UNDEFINED|09dcade8|REF_ADD|09dcade8|survival_duel_title_en|your_status_survival_duel_en_text_ptr_cb34|080ecaf0|Address of the English Survival Duel string.|
|080ecb38|UNDEFINED|02000000|REF_ADD|02000000|EWRAM_BASE|your_status_save_ewram_base_cb38|080ecafc|Base used with an immediate offset to read a saved value.|
|080ecb3c|UNDEFINED|00006e34|EQ_REUSE|-|PACK_UNLOCK_COUNTER_EWRAM_OFF|your_status_survival_progress_counter_offset_cb3c|080ecafe|Offset of the saved count rendered under the Survival Duel heading.|
|080ecb40|UNDEFINED|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|your_status_language_settings_offset_cb40|080ecb0e|Offset of the saved language selection in EWRAM.|
|080ecb44|UNDEFINED|09dc0140|REF_ADD|09dc0140|game_str_ja_0895|your_status_change_name_ja_text_ptr_cb44|080ecb28|Address of the Japanese Change Name string.|
|080ecb48|UNDEFINED|0003ab5e|EQ_NEW|-|YOUR_STATUS_CHANGE_NAME_ES_DELTA|your_status_change_name_es_delta_cb48|080ecb2e|Add to the Japanese Change Name label to reach the Spanish label.|
|080ecb50|UNDEFINED|09def0d2|REF_ADD|09def0d2|game_str_it_0895|your_status_change_name_it_text_ptr_cb50|080ecb4c|Address of the Italian Change Name string.|
|080ecb58|UNDEFINED|09de2c3c|REF_ADD|09de2c3c|game_str_fr_0895|your_status_change_name_fr_text_ptr_cb58|080ecb54|Address of the French Change Name string.|
|080ecb60|UNDEFINED|09dd68bc|REF_ADD|09dd68bc|game_str_de_0895|your_status_change_name_de_text_ptr_cb60|080ecb5c|Address of the German Change Name string.|
|080ecb9c|UNDEFINED|09dcaf12|REF_ADD|09dcaf12|game_str_en_0895|your_status_change_name_en_text_ptr_cb9c|080ecb64|Address of the English Change Name string.|
|080ecba0|UNDEFINED|02000000|REF_ADD|02000000|EWRAM_BASE|your_status_save_ewram_base_cba0|080ecb72|Base used with an immediate offset to read a saved value.|
|080ecba4|UNDEFINED|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|your_status_language_settings_offset_cba4|080ecb74|Offset of the saved language selection in EWRAM.|
|080ecba8|UNDEFINED|09dc0140|REF_ADD|09dc0140|game_str_ja_0895|your_status_change_name_ja_text_ptr_cba8|080ecb8e|Address of the Japanese Change Name string.|
|080ecbac|UNDEFINED|0003ab5e|EQ_NEW|-|YOUR_STATUS_CHANGE_NAME_ES_DELTA|your_status_change_name_es_delta_cbac|080ecb94|Add to the Japanese Change Name label to reach the Spanish label.|
|080ecbb4|UNDEFINED|09def0d2|REF_ADD|09def0d2|game_str_it_0895|your_status_change_name_it_text_ptr_cbb4|080ecbb0|Address of the Italian Change Name string.|
|080ecbbc|UNDEFINED|09de2c3c|REF_ADD|09de2c3c|game_str_fr_0895|your_status_change_name_fr_text_ptr_cbbc|080ecbb8|Address of the French Change Name string.|
|080ecbc4|UNDEFINED|09dd68bc|REF_ADD|09dd68bc|game_str_de_0895|your_status_change_name_de_text_ptr_cbc4|080ecbc0|Address of the German Change Name string.|
|080ecbfc|UNDEFINED|09dcaf12|REF_ADD|09dcaf12|game_str_en_0895|your_status_change_name_en_text_ptr_cbfc|080ecbc8|Address of the English Change Name string.|
|080ecc00|UNDEFINED|02000000|REF_ADD|02000000|EWRAM_BASE|your_status_save_ewram_base_cc00|080ecbd4|Base used with an immediate offset to read a saved value.|
|080ecc04|UNDEFINED|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|your_status_language_settings_offset_cc04|080ecbd6|Offset of the saved language selection in EWRAM.|
|080ecc08|UNDEFINED|09dc014a|REF_ADD|09dc014a|game_str_ja_0896|your_status_change_icon_ja_text_ptr_cc08|080ecbf0|Address of the Japanese Change Icon string.|
|080ecc0c|UNDEFINED|0003ab64|EQ_NEW|-|YOUR_STATUS_CHANGE_ICON_ES_DELTA|your_status_change_icon_es_delta_cc0c|080ecbf6|Add to the Japanese Change Icon label to reach the Spanish label.|
|080ecc14|UNDEFINED|09def0de|REF_ADD|09def0de|game_str_it_0896|your_status_change_icon_it_text_ptr_cc14|080ecc10|Address of the Italian Change Icon string.|
|080ecc1c|UNDEFINED|09de2c4c|REF_ADD|09de2c4c|game_str_fr_0896|your_status_change_icon_fr_text_ptr_cc1c|080ecc18|Address of the French Change Icon string.|
|080ecc24|UNDEFINED|09dd68c8|REF_ADD|09dd68c8|game_str_de_0896|your_status_change_icon_de_text_ptr_cc24|080ecc20|Address of the German Change Icon string.|
|080ecc60|UNDEFINED|09dcaf1e|REF_ADD|09dcaf1e|game_str_en_0896|your_status_change_icon_en_text_ptr_cc60|080ecc28|Address of the English Change Icon string.|
|080ecc64|UNDEFINED|02000000|REF_ADD|02000000|EWRAM_BASE|your_status_save_ewram_base_cc64|080ecc36|Base used with an immediate offset to read a saved value.|
|080ecc68|UNDEFINED|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|your_status_language_settings_offset_cc68|080ecc38|Offset of the saved language selection in EWRAM.|
|080ecc6c|UNDEFINED|09dc014a|REF_ADD|09dc014a|game_str_ja_0896|your_status_change_icon_ja_text_ptr_cc6c|080ecc52|Address of the Japanese Change Icon string.|
|080ecc70|UNDEFINED|0003ab64|EQ_NEW|-|YOUR_STATUS_CHANGE_ICON_ES_DELTA|your_status_change_icon_es_delta_cc70|080ecc58|Add to the Japanese Change Icon label to reach the Spanish label.|
|080ecc78|UNDEFINED|09def0de|REF_ADD|09def0de|game_str_it_0896|your_status_change_icon_it_text_ptr_cc78|080ecc74|Address of the Italian Change Icon string.|
|080ecc80|UNDEFINED|09de2c4c|REF_ADD|09de2c4c|game_str_fr_0896|your_status_change_icon_fr_text_ptr_cc80|080ecc7c|Address of the French Change Icon string.|
|080ecc88|UNDEFINED|09dd68c8|REF_ADD|09dd68c8|game_str_de_0896|your_status_change_icon_de_text_ptr_cc88|080ecc84|Address of the German Change Icon string.|
|080eccd8|UNDEFINED|09dcaf1e|REF_ADD|09dcaf1e|game_str_en_0896|your_status_change_icon_en_text_ptr_ccd8|080ecc8c|Address of the English Change Icon string.|
|080eccdc|UNDEFINED|06005500|EQ_NEW|-|YOUR_STATUS_SUMMARY_BG_TILE_BASE|your_status_summary_bg_tiles_destination_ccdc|080ecc98|Destination for the committed status text panel glyph tiles.|
|080ecce0|UNDEFINED|000010a8|EQ_NEW|-|YOUR_STATUS_SUMMARY_MAP_FIRST_ENTRY|your_status_summary_bg_map_first_tile_cce0|080ecca0|First BG map entry in the sequential 30-column summary panel tilemap.|
|080ecce4|UNDEFINED|06001000|EQ_NEW|-|YOUR_STATUS_SUMMARY_BG_MAP_BASE|your_status_summary_bg_map_destination_cce4|080ecca4|Destination for the 20 by 30 sequential summary panel tilemap.|
|080ece24|DWORD_080ece24|0014001d|EQ_NEW|-|YOUR_STATUS_BASE_OBJ_PACKED_XY|your_status_base_obj_packed_xy_ce24|080eccf0|Packed base OBJ position, low halfword X 29 and high halfword Y 20.|
|080ece28|DWORD_080ece28|020297e0|REF_ADD|020297e0|gOptionsSubmenuState|your_status_packed_submenu_state_ptr_ce28|080eccfc|Shared Options submenu word with cursor, sprite visibility, and selection fields.|
|080ece2c|DWORD_080ece2c|09e5eee4|REF_ADD|09e5eee4|your_status_cursor_tile_offsets|your_status_cursor_tile_offsets_ptr_ce2c|080ecd3e|Eight tile offsets indexed by bits 2 through 4 of the UI phase halfword.|
|080ece30|DWORD_080ece30|03000040|REF_REUSE|03000040|gPrng|your_status_frame_state_ptr_ce30|080ecd40,080ecd8c|IWRAM state base for submenu stage, input, or animation fields.|
|080ece34|DWORD_080ece34|09e5eec4|REF_ADD|09e5eec4|your_status_row_obj_tile_offsets|your_status_row_obj_tile_offsets_ptr_ce34|080ecd82|Eight pairs of tile offsets indexed by frame phase and the row-set flag.|
|080ece38|DWORD_080ece38|00001c01|EQ_NEW|-|YOUR_STATUS_SECOND_ROW_OBJ_ATTR2_BASE|your_status_second_row_obj_attr2_base_ce38|080ecdd8|Base attr2 with tile 1, priority 3 and palette 1 before the table tile offset.|
|080ece3c|DWORD_080ece3c|00001c02|EQ_NEW|-|YOUR_STATUS_THIRD_ROW_OBJ_ATTR2_BASE|your_status_third_row_obj_attr2_base_ce3c|080ece0a|Base attr2 with tile 2, priority 3 and palette 1 before the table tile offset.|
|080ece64|DWORD_080ece64|03000040|REF_REUSE|03000040|gPrng|your_status_frame_state_ptr_ce64|080ece42|IWRAM state base for submenu stage, input, or animation fields.|
|080ece68|DWORD_080ece68|080ece6c|REF_ADD|080ece6c|your_status_stage_targets|your_status_stage_table_ptr_ce68|080ece5a|Base of the 22-entry even-address Thumb stage table.|
|080ecf14|UNDEFINED|020297e0|REF_ADD|020297e0|gOptionsSubmenuState|your_status_packed_submenu_state_ptr_cf14|080ececc|Shared Options submenu word with cursor, sprite visibility, and selection fields.|
|080ecf18|UNDEFINED|fffffe1f|EQ_REUSE|-|LANG_SELECT_INDEX_CLEAR_MASK|your_status_options_shared_index_clear_mask_cf18|080ecece|Clear the shared Options submenu bits 5 through 8 on entry.|
|080ecf1c|UNDEFINED|03000040|REF_ADD|03000040|gPrng|your_status_frame_state_ptr_cf1c|080eceea|IWRAM state base for submenu stage, input, or animation fields.|
|080ecf20|UNDEFINED|ffffc03f|EQ_REUSE|-|LANG_SELECT_STAGE_CLEAR_MASK|your_status_stage_clear_mask_cf20|080ecf00|Clear bits 6 through 13 of the shared Options stage halfword at gPrng+0x204.|
|080ecf64|UNDEFINED|03000040|REF_ADD|03000040|gPrng|your_status_frame_state_ptr_cf64|080ecf42|IWRAM state base for submenu stage, input, or animation fields.|
|080ecf68|UNDEFINED|ffffc03f|EQ_REUSE|-|LANG_SELECT_STAGE_CLEAR_MASK|your_status_stage_clear_mask_cf68|080ecf58|Clear bits 6 through 13 of the shared Options stage halfword at gPrng+0x204.|
|080ecff4|UNDEFINED|03000040|REF_ADD|03000040|gPrng|your_status_frame_state_ptr_cff4|080ecf70,080ecf9c,080ecfca|IWRAM state base for submenu stage, input, or animation fields.|
|080ecff8|UNDEFINED|020297e0|REF_ADD|020297e0|gOptionsSubmenuState|your_status_packed_submenu_state_ptr_cff8|080ecf82,080ecfae|Shared Options submenu word with cursor, sprite visibility, and selection fields.|
|080ecffc|UNDEFINED|ffffc03f|EQ_REUSE|-|LANG_SELECT_STAGE_CLEAR_MASK|your_status_stage_clear_mask_cffc|080ecfe8|Clear bits 6 through 13 of the shared Options stage halfword at gPrng+0x204.|
|080ed05c|UNDEFINED|020297e0|REF_ADD|020297e0|gOptionsSubmenuState|your_status_packed_submenu_state_ptr_d05c|080ed010|Shared Options submenu word with cursor, sprite visibility, and selection fields.|
|080ed060|UNDEFINED|02000000|REF_ADD|02000000|EWRAM_BASE|your_status_save_ewram_base_d060|080ed020|Base used with an immediate offset to read a saved value.|
|080ed064|UNDEFINED|00006e57|EQ_NEW|-|PLAYER_ICON_NAME_MODE_EWRAM_OFFSET|your_status_player_icon_record_offset_d064|080ed022|Offset of the saved player icon and low three name-mode bits.|
|080ed068|UNDEFINED|ffffc03f|EQ_REUSE|-|LANG_SELECT_STAGE_CLEAR_MASK|your_status_stage_clear_mask_d068|080ed04c|Clear bits 6 through 13 of the shared Options stage halfword at gPrng+0x204.|
|080ed084|UNDEFINED|ffffc03f|EQ_REUSE|-|LANG_SELECT_STAGE_CLEAR_MASK|your_status_stage_clear_mask_d084|080ed072|Clear bits 6 through 13 of the shared Options stage halfword at gPrng+0x204.|
|080ed108|UNDEFINED|04000050|REF_ADD|04000050|BLDCNT|your_status_blend_control_reg_d108|080ed09a|Display blend target and effect selection register.|
|080ed10c|UNDEFINED|00003c43|EQ_NEW|-|YOUR_STATUS_NAME_EDIT_BLDCNT|your_status_panel_blend_alpha_control_d10c|080ed09c|Enable alpha mixing of BG0 and BG1 with BG2, BG3, OBJ and backdrop.|
|080ed110|UNDEFINED|ffffc03f|EQ_REUSE|-|LANG_SELECT_STAGE_CLEAR_MASK|your_status_stage_clear_mask_d110|080ed0b6|Clear bits 6 through 13 of the shared Options stage halfword at gPrng+0x204.|
|080ed114|UNDEFINED|04000052|REF_ADD|04000052|BLDALPHA|your_status_blend_alpha_reg_d114|080ed0be|Blend alpha register used to update the displayed pair of coefficients.|
|080ed118|UNDEFINED|020297e0|REF_ADD|020297e0|gOptionsSubmenuState|your_status_packed_submenu_state_ptr_d118|080ed0c0|Shared Options submenu word with cursor, sprite visibility, and selection fields.|
|080ed278|UNDEFINED|04000050|REF_ADD|04000050|BLDCNT|your_status_blend_control_reg_d278|080ed11c|Display blend target and effect selection register.|
|080ed27c|UNDEFINED|03000040|REF_ADD|03000040|gPrng|your_status_frame_state_ptr_d27c|080ed120,080ed144|IWRAM state base for submenu stage, input, or animation fields.|
|080ed280|UNDEFINED|ffffc03f|EQ_REUSE|-|LANG_SELECT_STAGE_CLEAR_MASK|your_status_stage_clear_mask_d280|080ed136,080ed21e,080ed266|Clear bits 6 through 13 of the shared Options stage halfword at gPrng+0x204.|
|080ed284|UNDEFINED|020297e0|REF_ADD|020297e0|gOptionsSubmenuState|your_status_packed_submenu_state_ptr_d284|080ed15e,080ed192,080ed1c6,080ed1ec,080ed242|Shared Options submenu word with cursor, sprite visibility, and selection fields.|
|080ed288|UNDEFINED|02000000|REF_ADD|02000000|EWRAM_BASE|your_status_save_ewram_base_d288|080ed208,080ed240|Base used with an immediate offset to read a saved value.|
|080ed28c|UNDEFINED|00006e57|EQ_NEW|-|PLAYER_ICON_NAME_MODE_EWRAM_OFFSET|your_status_player_icon_record_offset_d28c|080ed20a,080ed248|Offset of the saved player icon and low three name-mode bits.|
|080ed2f0|UNDEFINED|04000050|REF_ADD|04000050|BLDCNT|your_status_blend_control_reg_d2f0|080ed290|Display blend target and effect selection register.|
|080ed2f4|UNDEFINED|00003c43|EQ_NEW|-|YOUR_STATUS_NAME_EDIT_BLDCNT|your_status_panel_blend_alpha_control_d2f4|080ed292|Enable alpha mixing of BG0 and BG1 with BG2, BG3, OBJ and backdrop.|
|080ed2f8|UNDEFINED|ffffc03f|EQ_REUSE|-|LANG_SELECT_STAGE_CLEAR_MASK|your_status_stage_clear_mask_d2f8|080ed2ac|Clear bits 6 through 13 of the shared Options stage halfword at gPrng+0x204.|
|080ed2fc|UNDEFINED|04000052|REF_ADD|04000052|BLDALPHA|your_status_blend_alpha_reg_d2fc|080ed2b4|Blend alpha register used to update the displayed pair of coefficients.|
|080ed300|UNDEFINED|020297e0|REF_ADD|020297e0|gOptionsSubmenuState|your_status_packed_submenu_state_ptr_d300|080ed2b6|Shared Options submenu word with cursor, sprite visibility, and selection fields.|
|080ed338|UNDEFINED|0000fcff|EQ_NEW|-|YOUR_STATUS_DISPCNT_HIDE_BG01_MASK|your_status_dispcnt_hide_bg01_mask_d338|080ed30a|Clear display-enable bits 8 and 9 for BG0 and BG1 in DISPCNT.|
|080ed33c|UNDEFINED|04000050|REF_ADD|04000050|BLDCNT|your_status_blend_control_reg_d33c|080ed310|Display blend target and effect selection register.|
|080ed340|UNDEFINED|03000040|REF_ADD|03000040|gPrng|your_status_frame_state_ptr_d340|080ed316|IWRAM state base for submenu stage, input, or animation fields.|
|080ed344|UNDEFINED|ffffc03f|EQ_REUSE|-|LANG_SELECT_STAGE_CLEAR_MASK|your_status_stage_clear_mask_d344|080ed31e|Clear bits 6 through 13 of the shared Options stage halfword at gPrng+0x204.|
|080ed390|UNDEFINED|03000040|REF_ADD|03000040|gPrng|your_status_frame_state_ptr_d390|080ed360|IWRAM state base for submenu stage, input, or animation fields.|
|080ed394|UNDEFINED|ffc03fff|EQ_REUSE|-|NAME_INPUT_PAGE_STATE_CLEAR|your_status_name_input_stage_clear_mask_d394|080ed36a|Clear the nested name page state in bits 14 through 21.|
|080ed398|UNDEFINED|ffffc03f|EQ_REUSE|-|LANG_SELECT_STAGE_CLEAR_MASK|your_status_stage_clear_mask_d398|080ed384|Clear bits 6 through 13 of the shared Options stage halfword at gPrng+0x204.|
|080ed3c8|UNDEFINED|02000000|REF_ADD|02000000|EWRAM_BASE|your_status_save_ewram_base_d3c8|080ed39e|Base used with an immediate offset to read a saved value.|
|080ed3cc|UNDEFINED|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|your_status_language_settings_offset_d3cc|080ed3a0|Offset of the saved language selection in EWRAM.|
|080ed3d0|UNDEFINED|00006e57|EQ_NEW|-|PLAYER_ICON_NAME_MODE_EWRAM_OFFSET|your_status_player_icon_record_offset_d3d0|080ed3b4|Offset of the saved player icon and low three name-mode bits.|
|080ed3dc|UNDEFINED|09e4e97c|REF_ADD|09e4e97c|your_status_empty_name|your_status_empty_name_input_ptr_d3dc|080ed3d8|One-byte empty C string passed as initial input to the name page.|
|080ed454|UNDEFINED|02006e48|REF_ADD|02006e48|gPlayerName|your_status_player_name_buffer_ptr_d454|080ed3e0|Use the saved player name as the initial name-input buffer.|
|080ed458|UNDEFINED|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|your_status_language_settings_offset_d458|080ed3e2|Offset of the saved language selection in EWRAM.|
|080ed45c|UNDEFINED|03000040|REF_ADD|03000040|gPrng|your_status_frame_state_ptr_d45c|080ed400|IWRAM state base for submenu stage, input, or animation fields.|
|080ed460|UNDEFINED|0000023a|EQ_REUSE|-|GPRNG_MAIN_MENU_LAYOUT_FLAGS_OFFSET|your_status_name_input_mode_flags_offset_d460|080ed402|Byte offset of the name-input mode flag tested after the name page returns.|
|080ed464|UNDEFINED|00006e48|EQ_NEW|-|PLAYER_NAME_EWRAM_OFFSET|your_status_player_name_offset_d464|080ed410|Offset of the saved name buffer in EWRAM.|
|080ed468|UNDEFINED|00006e57|EQ_NEW|-|PLAYER_ICON_NAME_MODE_EWRAM_OFFSET|your_status_player_icon_record_offset_d468|080ed422|Offset of the saved player icon and low three name-mode bits.|
|080ed46c|UNDEFINED|ffc03fff|EQ_REUSE|-|NAME_INPUT_PAGE_STATE_CLEAR|your_status_name_input_stage_clear_mask_d46c|080ed444|Clear the nested name page state in bits 14 through 21.|
|080ed470|UNDEFINED|ffffc03f|EQ_REUSE|-|LANG_SELECT_STAGE_CLEAR_MASK|your_status_stage_clear_mask_d470|080ed44a|Clear bits 6 through 13 of the shared Options stage halfword at gPrng+0x204.|

### 新旧目标身份与常量定义

66 个被引用目标按槽表同名选择。以下 34 个地址需要创建 USER_DEFINED 主标签，原生旧状态来自补充库存。其它 32 个目标中，31 个沿用既有主符号和身份，另一个沿用原主符号并新增次标签。绑定前按槽表读取原始字节和引用。新符号接管目标主位并保留已有 CodeUnit、入边和符号。文本复用生成的 game_str 系列，挑战模式标题复用 F19 主符号。

| 目标地址 | 原 Ghidra 主标签 | 新 Ghidra 主标签 | GAS 定义处 |
|---|---|---|---|
|0800fdb0|-|your_status_bg_bundle_first|constants/card_info.inc 数值别名|
|08010538|-|your_status_bg_bundle_second|constants/card_info.inc 数值别名|
|080114f0|-|your_status_obj_palette|constants/card_info.inc 数值别名|
|08011510|-|your_status_obj_tiles|constants/card_info.inc 数值别名|
|080ece6c|-|your_status_stage_targets|函数内联分派表|
|09dbe758|DWORD_09dbe758|game_str_ja_0559|既有文本行|
|09dc011c|-|game_str_ja_0893|既有文本行|
|09dc0140|-|game_str_ja_0895|既有文本行|
|09dc014a|-|game_str_ja_0896|既有文本行|
|09dc0158|-|game_str_ja_0897|既有文本行|
|09dc9810|s_Total_09dc9810|game_str_en_0559|既有文本行|
|09dcaef0|-|game_str_en_0893|既有文本行|
|09dcaf12|-|game_str_en_0895|既有文本行|
|09dcaf1e|-|game_str_en_0896|既有文本行|
|09dcaf2a|-|game_str_en_0897|既有文本行|
|09dd4ea8|s_Gesamt_09dd4ea8|game_str_de_0559|既有文本行|
|09dd6892|-|game_str_de_0893|既有文本行|
|09dd68bc|-|game_str_de_0895|既有文本行|
|09dd68c8|-|game_str_de_0896|既有文本行|
|09dd68d6|-|game_str_de_0897|既有文本行|
|09de113c|s_Total_09de113c|game_str_fr_0559|既有文本行|
|09de2c0c|-|game_str_fr_0893|既有文本行|
|09de2c3c|-|game_str_fr_0895|既有文本行|
|09de2c4c|-|game_str_fr_0896|既有文本行|
|09de2c5c|-|game_str_fr_0897|既有文本行|
|09ded5d6|s_Totale_09ded5d6|game_str_it_0559|既有文本行|
|09def0a8|-|game_str_it_0893|既有文本行|
|09def0d2|-|game_str_it_0895|既有文本行|
|09def0de|-|game_str_it_0896|既有文本行|
|09def0ec|-|game_str_it_0897|既有文本行|
|09e4e97c|-|your_status_empty_name|asm/rom.s 字符串切割|
|09e5eeac|-|your_status_rank_text_ids|asm/rom.s 查表切割|
|09e5eec4|-|your_status_row_obj_tile_offsets|asm/rom.s 查表切割|
|09e5eee4|-|your_status_cursor_tile_offsets|asm/rom.s 查表切割|

24 个 EQ_NEW 定义加入 `constants/card_info.inc` 的 F20-Seg-4 小节，值由槽表绑定。四个已导出图像源在同一小节用绝对 `.equ`，取目标表中四个 ROM 地址，字节维持现成的 `data/boot-ui-gfx.s` 生成路径。复用 16 个已存在常量，具体名称和值见 EQ_REUSE 各槽。0x6e48 和 0x6e57 的旧等值名标记 duel scene 区间，本段字段意义由 `gPlayerName`、`gPlayerIcon` 与实际访问范围共同证明。0x10a8 是 BG map 首项值，同值卡片编号属其它用途。0x06001000 的既有等值名含 OBJ，本段从该处写 20 行 BG map。 [EWRAM 字段](../../../constants/ewram.inc#L38) [既有 UI 和挑战常量](../../../constants/card_info.inc#L2407)

11 个 `0xffffc03f` 字面量复用 Seg-3 的 `LANG_SELECT_STAGE_CLEAR_MASK`。两个 Options 子页用它清除 `gPrng+0x204` 阶段半字的位 6–13。主菜单 `MAIN_MENU_SCENE_STEP_CLEAR_MASK` 保持其 `gPrng+0x200` 的原绑定。 [本段读取](../../../asm/20_anim_jp_tileblit.s#L6750) [Seg-3 同字段绑定](../../../asm/20_anim_jp_tileblit.s#L6180) [主菜单字段绑定](../../../asm/19_pack_eligibility_anim.s#L18344)

在 `constants/ewram.inc` 为 0x020297e0 增加数值等值别名 `gOptionsSubmenuState`，Ghidra 在同地址建立 USER_DEFINED 次标签，保留 `gLangSelectState` 的原主位和原生 ID。槽表中七条同址 REF_ADD 绑定相同地址。GNU 独立投影到中性别名 `gOptionsSubmenuState` 的七处地址以槽表表达式为准。两个 Options 子页共享该结构，名称范围因此精确到两个子页。

### 消费证据

- 新函数在 `080ec332/080ec340` 调用 `load_pack_tile_and_map_to_vram`。两个源的三段计数分别为 (16,26,260) 与 (16,49,600)，均是 8 B header 和 palette/u16、4bpp tile/32 B、map/u16 的连续记录。计算的右端为 `08010330` 与 `08011040`。 `080ec434` 从 `080114f0` 复制 32 B 调色板。 `080ec440` 从 `08011510` 复制 0x2000 B 至 OBJ tile VRAM，源块止于现有代码起点 `08013510`。资产沿用既有生成文件和切分。 [消费者](../../../asm/20_anim_jp_tileblit.s#L8538) [生成引入](../../../asm/00_system_str_vija.s#L154) [资源格式](../../../tools/rom-export/export_ui_tile_blocks.py)
- `080ec386..080ec414` 读十组 icon palette/tile，排为两行各五格，每格复制 32 B palette、0x120 B tile，并按行跨度 0x40 写 3×3 BG tilemap。五个现存无名 VRAM 字是单格坐标偏移。 `080ec446..080ec450` 由玩家图标字段调用专用上传。 `080ecc98..080eccc6` 将文本缓冲写到 BG tile 0x06005500，随后从 0x10a8 递增填充 0x06001000 的 20 行×30 列 map。 [图标记录格式](../../../asm/rom.s#L368)
- `080ec64c` 通过 `compute_player_rank_from_records` 得到 0..11 索引，对应十二个 u16 文本 ID。 `game_str_id_to_row` 与六语言偏移表将 ID 映射至等级名称。 `080ec686..080ec68e` 读 DP，`080ec6a8..080ec708` 查六个语言单位偏移。 `080ec790/080ec868/080ec946/080eca2c` 查挑战分组状态并生成整数百分比。该字面量池也服务于玩家名字、图标和 Survival Duel 计数。 [rank 计算](../../../asm/21_font_title_scene.s#L13061) [挑战记录偏移](../../../constants/ewram.inc#L265)
- 生成文本中 0559 为 Total，0873..0876 依次为 Duel Puzzle、Limited Duel、Theme Duel、Survival Duel，0893 为 Your Status，0895 为 Change Name，0896 为 Change Icon，0897 为百分号。JP/EN/DE/FR/IT 指针可复用已生成的文本符号，ES 由日文基址加差值。ELF 地址与文本行逐项吻合。 [文本数据](../../../data/game-strings-en.s) [F19 记录](19_pack_eligibility_anim.md)
- `080ecd08..080ecd24` 对选择索引取模 5 和除 5。显示位为真才查八格光标 tile 偏移。 `080ecd82..080ece14` 的三次 OAM 写共用 8×2 半字表，索引式为 `phase*4 + group*2`（byte），再加各行 attr2 基数。写入函数用坐标字高半字作 Y、低半字作 X。 [OAM 写入](../../../asm/21_font_title_scene.s#L4856)
- `080ed39c..080ed3f6` 读取两处低三位 name/语言字段，按条件选择空名称或 `gPlayerName`，再调用 `page_state_dispatcher`。分派器在内页首阶段把源名交给以 NUL 终止的复制 helper。以上图像、字串与表消费证据置信度 high。 [名称复制](../../../asm/00_system_str_vija.s#L13005) [内页分派](../../../asm/00_system_str_vija.s#L13072)

## R7 段外数据切割

`asm/rom.s` 的旧 `.incbin "roms/2343.gba", 0x1E5EEAC, 0x84` 换成以下结构。三表占 0x48 B，余下 0x3C B 保持原始数据。

```asm
your_status_rank_text_ids:
    .hword 0x0dac, 0x0dad, 0x0dae, 0x0daf, 0x0db2, 0x0db3
    .hword 0x0db4, 0x0db7, 0x0db8, 0x0dbb, 0x0dbc, 0x0dc0
your_status_row_obj_tile_offsets:
    .hword 4, 4, 0x44, 4, 0x84, 4, 0xc4, 4
    .hword 0xc4, 4, 0x84, 4, 0x44, 4, 4, 4
your_status_cursor_tile_offsets:
    .hword 0xc, 0x10, 0x14, 0x18, 0x1c, 0x18, 0x14, 0x10
    .incbin "roms/2343.gba", 0x1E5EEF4, 0x3C
```

旧 `.incbin "roms/2343.gba", 0x1E4E979, 0x88B` 换成下面结构。用实际消费的一个 NUL 定义空字符串，前后字节继续从 ROM 读取。

```asm
    .incbin "roms/2343.gba", 0x1E4E979, 0x3
your_status_empty_name:
    .asciz ""
    .incbin "roms/2343.gba", 0x1E4E97D, 0x887
```

全 ROM raw/OR1 逐地址扫描两处段外 carve，得到 `09e4e97c ← 080ed3dc`、`09e5eeac ← 080ec6cc`、`09e5eec4 ← 080ece34`、`09e5eee4 ← 080ece2c` 四个匹配，均为对应的已识别 literal。新入口 `080ec31c` 与改名入口 `080ecce8` 的偶值和 Thumb 位均无物理匹配，直接 BL 入边按下表同步。

## FUNC_RENAME 与依赖同步

| 地址 | 旧名 | 新名 | 原生入度 | 证据 (high) |
|---|---|---|---:|---|
|080ecce8|write_pack_scroll_oam_entries|write_your_status_oam_entries|0|恢复七处直接 BL 后入度 7。调用者均为 Your Status 状态机，复用 Options 状态位和三行 OAM 数据。|

调用 PC 为 `080ecf34,080ecf6c,080ed088,080ed0e4,080ed13e,080ed2cc,080ed348`。其中 `080ecf6c`、`080ed088`、`080ed348` 分别是状态 2、3、20 的第一条指令，ROM 字节依次为 `fff7bcfe`、`fff72efe`、`fff7cefc`。七处均解码至 `080ecce8`。按原目标地址同步原生和汇编名称。新入口 `080ec31c` 的直接 BL 为 `080ecec8`，前接 `080ecec4` 调用 `init_display_vram_for_mode_11`。 `compute_active_slot_ratio_pct` 新恢复 `080ec790,080ec868,080ec946,080eca2c` 四条调用。新增和更名按地址同步 `doc/dev/naming-proposals.csv`，新增条目为 `0x080ec31c,load_your_status_graphics_and_stats` 对应列，`080ecce8` 行保留其余列。所有既有函数 ID 按基线确认，新增一项进入全量清单。

## PLATE (全 ASCII)

### 080ec2d0

Compute the integer percentage of challenge records whose low two bits are 1. r0 is the first record index and r1 is the count in the four-byte record array at EWRAM_BASE plus GPRNG_CHALLENGE_ENTRY_OFF. Advance by four bytes per record and return active count times 100 divided by the supplied count. A zero count returns zero. Used to render the Your Status completion percentages.

### 080ec31c

Load the Your Status graphics and render the saved status values. Load two BG bundles, build a two-row icon grid, upload the player icon and its OBJ data, and prepare the font context from the save language and name mode. Render the localized title, name, rank, duelist points, challenge completion percentages and survival count. Commit the text tiles and write a 20 by 30 BG tilemap. Called from stage 0 of enter_your_status_page.

### 080ecce8

Write the Your Status OAM entries. Emit the base OBJ and three status panel rows. gOptionsSubmenuState supplies the row set, cursor visibility, and cursor cell. If enabled, use the five-column cursor index and the animated tile offset from your_status_cursor_tile_offsets. The three row entries use your_status_row_obj_tile_offsets and the current frame phase. No caller arguments are consumed.

### 080ece40

Run the Your Status Options subpage. Dispatch stages 0 through 21 using the even Thumb targets at your_status_stage_targets. Stage 0 initializes display mode 0x11 and loads status graphics and values. The active stages draw status sprites and handle name and icon selection. The name path runs page_state_dispatcher and saves changes when required. Exit disables display and returns 1; active stages return 0.

## R8/R9 与验收

R8 通过已有图像导出边界和体内 palette/tile/map 消费跨度核对。检查原始四个块达到 4,028 B 精确指令、数据、零对齐覆盖。按 SHA256 绑定评审提案和基线，落地前备份，事务内和保存后独立只读重开校验 4 个函数身份、入口、直接调用以及 22 个分派槽。对 `write_your_status_oam_entries` 逐一核对前文列出的七处 BL 和指向 `080ecce8` 的原生入边，入度须为 7。逐项核对全部 245 个 word，比较两处段外结构化的数据与对应 ROM 字节。按全库重导、Thumb 模式插入和拆分重新构建，完整 ROM 33,554,432 B 经逐字节和 SHA1 验证，SHA1 应为 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。

## 求助

无。
