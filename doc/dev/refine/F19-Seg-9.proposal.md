# Refine Proposal: F19-Seg-9 [080e7188..080e7e0c)

## 段测绘

依据活动路线图 doc/dev/refine/19_pack_eligibility_anim.md §五。当前 13 个既有 Function、101 个 word 和 83 个 DEFAULT 自动槽。用现行汇编的地址及机器字节注释与 15 个 .zero 按地址拼合 3,204 B，逐字节核对原 ROM。范围内无 ROM_INCBIN、.incbin 或未分化 .byte。

Native 只读基线 output/ghidra-runs/F19-Seg-9/native-before.json 的 SHA256 为 1004b1ddc08e139f909ffde8b66abc9121208f2925d7b054bc11c2d6a7f21795。逐槽绑定该库存中的符号 ID、类型、现有引用、equate 与 EOL；见下表的槽地址和旧名。原 ROM 长度 33,554,432 B，SHA1 为 9689337d6aac1ce9699ab60aac73fc2cfdccad9b。

| 入口 | 既有函数 | 模块行 |
|---|---|---:|
|080e7188|tick_pack_scroll_cursor_input|16462|
|080e7294|init_pack_scene_card_list_fields|16598|
|080e72f8|reset_pack_nav_state_fields|16663|
|080e7370|init_pack_scene_display|16726|
|080e73b4|tick_duel_card_select_page|16762|
|080e7924|tick_pack_fadein|17476|
|080e7954|invoke_pack_scene_frame_callback|17504|
|080e7994|enter_campaign_page|17540|
|080e7a18|enter_link_duel_page|17609|
|080e7a9c|tick_pack_scroll_page_transition|17678|
|080e7bb4|tick_pack_scroll_input|17832|
|080e7cd4|render_pack_scroll_list_tilemap|17982|
|080e7d50|render_pack_scroll_list_tilemap_alt|18054|

## 数据块分类与引用扫描

| 块 | 全 ROM 小端 raw / Thumb&#124;1 | 判定 |
|---|---|---|
| 段内 15 个二字节 .zero | 对下列每片两个字节地址，各 0 / 0 | 既有结构化对齐保持，§5.1 无新增 |
| 080e7640..080e7688，72 B | 基址 1 / 0，080e763c；目标 080e7688 为 16 / 0、080e7694 为 1 / 0、080e76c0 为 1 / 0，命中均为下列表格内的 18 格 | 段内既有 /pointer 表，源表达式符号化，类型、自动分析符号和边保持 |
| 09e5ee14..09e5ee34，32 B | 基址 2 / 0，080e7d24 和 080e7dcc；其余七个对齐入口均 0 / 0；下一块基址 09e5ee34 为 1 / 0，080ebfa4 | R7 从 asm/rom.s 的外部 .incbin 切出八格数据，遵守两条消费路径的边界 |

结构化对齐范围起址依次为 080e7286, 080e72f2, 080e7366, 080e739a, 080e749e, 080e75fa, 080e7636, 080e7782, 080e7872, 080e791e, 080e794e, 080e7986, 080e7b82, 080e7ba6, 080e7d42，每片 2 B，共 30 B。现有对齐覆盖、指令与 ABI 保持。R4 和 §5.1 不产生任务。

## 符号化计划 R1 / R2 / R3

83 个槽分为 26 EQ (12 新定义使用次数、14 复用次数)，25 REF_ADD 和 32 REF_PRESERVE。全部槽使用 USER_DEFINED 标签及下表 ASCII EOL；不重建指令读槽的边。

EQ_NEW / EQ_REUSE 在槽的操作数 0 加 data-equate。REF_ADD 在操作数 0 加 primary USER_DEFINED DATA 边且保留现有类型；REF_PRESERVE 保持原引用的全部字段。新增目标 USER 标签限 gChallengeRuleMessage、menu_row_window_column_offsets 以及下表的 10 个结构化字符串标签。gMenuState、gPrng、EWRAM_BASE、menu_preview_bg_bundle_8bpp 均保留现有 USER 身份。08025c95 / 08028d41 保留源于既有函数的动态 DEFAULT 标签，各自的个别 DATA 边按 ROM 原值连到奇地址；080e7640 保留 ANALYSIS 命名空间及主标签 ID 5547。

| 槽 | 原 Ghidra 主标签 | ROM u32 | 动作 | REF 目标 | GAS 值表达式 | 新槽名 | Thumb 读槽 PC | ASCII EOL |
|---|---|---|---|---|---|---|---|---|
|080e7288|DAT_080e7288|02029590|REF_PRESERVE|02029590|gMenuState|gmenustate_source_7288|080e7190, 080e720c, 080e7266|Read selection and count fields and write the cursor transition step and flags.|
|080e728c|PTR_gPrng_080e728c|03000040|REF_PRESERVE|03000040|gPrng|gprng_source_728c|080e71a0, 080e71fa|Read previous and next cursor requests from u16(gPrng+148).|
|080e7290|DAT_080e7290|0000ffff|EQ_NEW|-|MENU_SIGNED_STEP_MINUS_ONE_U16|menu_signed_step_minus_one_u16_source_7290|080e71c0|Set the signed cursor step at gMenuState+2C to -1.|
|080e72f4|DAT_080e72f4|02029590|REF_PRESERVE|02029590|gMenuState|gmenustate_source_72f4|080e729c|Store card-list sources, callback, mode byte, and packed last passing index in gMenuState.|
|080e7368|DAT_080e7368|02029590|REF_PRESERVE|02029590|gMenuState|gmenustate_source_7368|080e72fa|Reset the shared challenge menu navigation fields.|
|080e736c|DAT_080e736c|fffffc7f|EQ_REUSE|-|MENU_SELECTION_BITS9_7_CLEAR_MASK|menu_selection_bits9_7_clear_mask_source_736c|080e731c|Clear bits9:7 of u16(gMenuState+28).|
|080e739c|DAT_080e739c|02029590|REF_PRESERVE|02029590|gMenuState|gmenustate_source_739c|080e7372|Check and set the display-initialized bit at gMenuState+24.|
|080e7444|DAT_080e7444|02029590|REF_PRESERVE|02029590|gMenuState|gmenustate_source_7444|080e73bc, 080e7418|Read the list cursor, preview parity, and selected-entry callback and record fields.|
|080e7448|PTR_gPrng_080e7448|03000040|REF_PRESERVE|03000040|gPrng|gprng_source_7448|080e73e2|Read input state at gPrng+146/+148 and update the scroll shadow at gPrng+1E2.|
|080e744c|DAT_080e744c|09cf687c|REF_ADD|09cf687c|menu_preview_bg_bundle_8bpp|menu_preview_bg_bundle_8bpp_source_744c|080e743c|8bpp preview bundle used when the current selection callback returns zero.|
|080e74a0|DAT_080e74a0|02029590|REF_PRESERVE|02029590|gMenuState|gmenustate_source_74a0|080e7478|Render the selected record panel and update preview-transition flags.|
|080e75ac|DAT_080e75ac|02029590|REF_PRESERVE|02029590|gMenuState|gmenustate_source_75ac|080e74a4|Read the selected record and confirmation eligibility and slide state.|
|080e75b0|DAT_080e75b0|0203a2c0|REF_ADD|0203a2c0|gChallengeRuleMessage|challenge_rule_message_source_75b0|080e7530|Zero 256 bytes of message scratch before passing it to check_deck_rule_eligibility.|
|080e75b4|DAT_080e75b4|fffffc3f|EQ_REUSE|-|CHALLENGE_LIST_MODE_CLEAR_MASK|challenge_list_mode_clear_mask_source_75b4|080e757c|Clear bits9:6 of u16(gMenuState+2A) to reset the confirmation slide position.|
|080e75fc|DAT_080e75fc|fffffc3f|EQ_REUSE|-|CHALLENGE_LIST_MODE_CLEAR_MASK|challenge_list_mode_clear_mask_source_75fc|080e75dc|Clear bits9:6 of u16(gMenuState+2A) before inserting the next four-bit slide position.|
|080e7638|DAT_080e7638|02029590|REF_PRESERVE|02029590|gMenuState|gmenustate_source_7638|080e761c|Read the confirmation substate byte at gMenuState+2E.|
|080e763c|DAT_080e763c|080e7640|REF_ADD|080e7640|switchD_080e7634__switchdataD_080e7640|challenge_confirm_substate_table_source_763c|080e762e|18-entry confirmation substate table indexed by gMenuState[2E]-1.|
|080e76b8|PTR_gPrng_080e76b8|03000040|REF_PRESERVE|03000040|gPrng|gprng_source_76b8|080e7694|Read A/B request bits at gPrng+148 in confirmation substate 9.|
|080e76bc|DAT_080e76bc|02029590|REF_PRESERVE|02029590|gMenuState|gmenustate_source_76bc|080e76ac|Advance gMenuState+2E after the substate 9 key test.|
|080e7784|PTR_gPrng_080e7784|03000040|REF_PRESERVE|03000040|gPrng|gprng_source_7784|080e76c8, 080e76f8, 080e7728|Read A/B and left/right requests at gPrng+148 in the confirmation input path.|
|080e7788|DAT_080e7788|02029590|REF_PRESERVE|02029590|gMenuState|gmenustate_source_7788|080e770a, 080e7740, 080e775e|Update the confirmation choice and signed slide step, then read the selected rule key.|
|080e778c|DAT_080e778c|0000ffff|EQ_NEW|-|MENU_SIGNED_STEP_MINUS_ONE_U16|menu_signed_step_minus_one_u16_source_778c|080e774e|Set the signed confirmation slide step at gMenuState+2C to -1 when B cancels.|
|080e77e4|DAT_080e77e4|00002710|EQ_NEW|-|CHALLENGE_NOTICE_FIRST_RULE_KEY|challenge_notice_first_rule_key_source_77e4|080e77a6|First rule key in the 10000..29999 notice range.|
|080e77e8|DAT_080e77e8|00004e1f|EQ_NEW|-|CHALLENGE_NOTICE_RULE_MESSAGE_LAST_RULE_KEY|challenge_notice_rule_message_last_rule_key_source_77e8|080e77ae|Last rule key using the localized notice and scratch-buffer row.|
|080e77ec|DAT_080e77ec|0000752f|EQ_NEW|-|CHALLENGE_NOTICE_TWO_ROWS_LAST_RULE_KEY|challenge_notice_two_rows_last_rule_key_source_77ec|080e77b4|Last rule key using the fixed two-row localized notice.|
|080e77f0|DAT_080e77f0|02000000|REF_ADD|02000000|EWRAM_BASE|ewram_base_source_77f0|080e77bc|EWRAM base used with the separate GSETTINGS_OFFSET literal.|
|080e77f4|DAT_080e77f4|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|gsettings_offset_source_77f4|080e77be|Offset from EWRAM_BASE to gSettings; low3 bits select the language.|
|080e77f8|DAT_080e77f8|09dc0058|REF_ADD|09dc0058|game_str_ja_0881|game_str_ja_0881_source_77f8|080e77d8|Japanese unable-to-challenge notice, master string row 0881.|
|080e77fc|DAT_080e77fc|0003ab4a|EQ_NEW|-|CHALLENGE_UNAVAILABLE_ES_TEXT_DELTA|challenge_unavailable_es_text_delta_source_77fc|080e77de|Spanish row0881 address minus its Japanese row0881 address.|
|080e7804|DAT_080e7804|09deefd0|REF_ADD|09deefd0|game_str_it_0881|game_str_it_0881_source_7804|080e7800|Italian unable-to-challenge notice, master string row 0881.|
|080e780c|DAT_080e780c|09de2b1e|REF_ADD|09de2b1e|game_str_fr_0881|game_str_fr_0881_source_780c|080e7808|French unable-to-challenge notice, master string row 0881.|
|080e7814|DAT_080e7814|09dd67a2|REF_ADD|09dd67a2|game_str_de_0881|game_str_de_0881_source_7814|080e7810|German unable-to-challenge notice, master string row 0881.|
|080e7840|DAT_080e7840|09dcae3a|REF_ADD|09dcae3a|game_str_en_0881|game_str_en_0881_source_7840|080e7818|English unable-to-challenge notice, master string row 0881.|
|080e7844|DAT_080e7844|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|gsettings_offset_source_7844|080e781a|Offset from EWRAM_BASE to gSettings; low3 bits select the language.|
|080e7848|DAT_080e7848|09dc0068|REF_ADD|09dc0068|game_str_ja_0882|game_str_ja_0882_source_7848|080e7834|Japanese deck-limit explanation, master string row 0882.|
|080e784c|DAT_080e784c|0003ab50|EQ_NEW|-|CHALLENGE_DECK_LIMIT_ES_TEXT_DELTA|challenge_deck_limit_es_text_delta_source_784c|080e783a|Spanish row0882 address minus its Japanese row0882 address.|
|080e7854|DAT_080e7854|09deefe2|REF_ADD|09deefe2|game_str_it_0882|game_str_it_0882_source_7854|080e7850|Italian deck-limit explanation, master string row 0882.|
|080e785c|DAT_080e785c|09de2b3e|REF_ADD|09de2b3e|game_str_fr_0882|game_str_fr_0882_source_785c|080e7858|French deck-limit explanation, master string row 0882.|
|080e7864|DAT_080e7864|09dd67c2|REF_ADD|09dd67c2|game_str_de_0882|game_str_de_0882_source_7864|080e7860|German deck-limit explanation, master string row 0882.|
|080e7874|DAT_080e7874|09dcae50|REF_ADD|09dcae50|game_str_en_0882|game_str_en_0882_source_7874|080e7868|English deck-limit explanation, master string row 0882.|
|080e78a0|DAT_080e78a0|02000000|REF_ADD|02000000|EWRAM_BASE|ewram_base_source_78a0|080e7878|EWRAM base used with the separate GSETTINGS_OFFSET literal.|
|080e78a4|DAT_080e78a4|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|gsettings_offset_source_78a4|080e787a|Offset from EWRAM_BASE to gSettings; low3 bits select the language.|
|080e78a8|DAT_080e78a8|09dc0058|REF_ADD|09dc0058|game_str_ja_0881|game_str_ja_0881_source_78a8|080e7894|Japanese unable-to-challenge notice, master string row 0881.|
|080e78ac|DAT_080e78ac|0003ab4a|EQ_NEW|-|CHALLENGE_UNAVAILABLE_ES_TEXT_DELTA|challenge_unavailable_es_text_delta_source_78ac|080e789a|Spanish row0881 address minus its Japanese row0881 address.|
|080e78b4|DAT_080e78b4|09deefd0|REF_ADD|09deefd0|game_str_it_0881|game_str_it_0881_source_78b4|080e78b0|Italian unable-to-challenge notice, master string row 0881.|
|080e78bc|DAT_080e78bc|09de2b1e|REF_ADD|09de2b1e|game_str_fr_0881|game_str_fr_0881_source_78bc|080e78b8|French unable-to-challenge notice, master string row 0881.|
|080e78c4|DAT_080e78c4|09dd67a2|REF_ADD|09dd67a2|game_str_de_0881|game_str_de_0881_source_78c4|080e78c0|German unable-to-challenge notice, master string row 0881.|
|080e78e0|DAT_080e78e0|09dcae3a|REF_ADD|09dcae3a|game_str_en_0881|game_str_en_0881_source_78e0|080e78c8|English unable-to-challenge notice, master string row 0881.|
|080e78e4|DAT_080e78e4|0203a2c0|REF_ADD|0203a2c0|gChallengeRuleMessage|challenge_rule_message_source_78e4|080e78ca|Use the deck-rule message scratch as the second rendered text row.|
|080e78e8|DAT_080e78e8|02029590|REF_PRESERVE|02029590|gMenuState|gmenustate_source_78e8|080e78d0|Store confirmation substate 1 at gMenuState+2E after showing the notice.|
|080e78f8|DAT_080e78f8|0000ffff|EQ_NEW|-|MENU_SIGNED_STEP_MINUS_ONE_U16|menu_signed_step_minus_one_u16_source_78f8|080e78f2|Set the signed confirmation slide step at gMenuState+2C to -1 when A activates the cancel choice.|
|080e7920|PTR_gPrng_080e7920|03000040|REF_PRESERVE|03000040|gPrng|gprng_source_7920|080e78fc|Read B request at gPrng+148 to signal a return to the previous page.|
|080e7950|PTR_gPrng_080e7950|03000040|REF_PRESERVE|03000040|gPrng|gprng_source_7950|080e793c|Clear the frame callback word at gPrng+1F4 when the blend step completes.|
|080e7988|DAT_080e7988|02029590|REF_PRESERVE|02029590|gMenuState|gmenustate_source_7988|080e7956|Read frame callback and argument at gMenuState+234/+238 and store its result at +23C.|
|080e79fc|PTR_gPrng_080e79fc|03000040|REF_PRESERVE|03000040|gPrng|gprng_source_79fc|080e7996|Read and update the packed Campaign page controls at gPrng+200 through +204.|
|080e7a00|DAT_080e7a00|02029590|REF_PRESERVE|02029590|gMenuState|gmenustate_source_7a00|080e79a8|Install the Campaign frame callback into gMenuState+234.|
|080e7a04|DAT_080e7a04|08025c95|REF_ADD|08025c95|campaign_scene_handler+1|campaign_scene_callback_source_7a04|080e79b0|Thumb Campaign frame callback installed at gMenuState+234.|
|080e7a08|DAT_080e7a08|00000202|EQ_REUSE|-|GPRNG_STEP_IDX_OFF|gprng_step_idx_off_source_7a08|080e79b4|Offset of the packed frame-control halfword from gPrng.|
|080e7a0c|DAT_080e7a0c|ffffc03f|EQ_REUSE|-|GPRNG_STEP_CTR_MASK|gprng_step_ctr_mask_source_7a0c|080e79b8|Clear bits13:6 of u16(gPrng+202).|
|080e7a10|DAT_080e7a10|00000203|EQ_REUSE|-|GPRNG_FRAME_CTRL_OFF_203|gprng_frame_ctrl_off_203_source_7a10|080e79c0|Offset of the byte whose upper two bits are cleared separately.|
|080e7a14|DAT_080e7a14|ffc03fff|EQ_REUSE|-|CHALLENGE_PAGE_STEP_CLEAR_MASK|challenge_page_step_clear_mask_source_7a14|080e79ea|Replace bits21:14 of u32(gPrng+200) before invoking the registered callback.|
|080e7a80|PTR_gPrng_080e7a80|03000040|REF_PRESERVE|03000040|gPrng|gprng_source_7a80|080e7a1a|Read and update the packed Link Duel page controls at gPrng+200 through +204.|
|080e7a84|DAT_080e7a84|02029590|REF_PRESERVE|02029590|gMenuState|gmenustate_source_7a84|080e7a2c|Install the Link Duel frame callback into gMenuState+234.|
|080e7a88|DAT_080e7a88|08028d41|REF_ADD|08028d41|dispatch_campaign_scene_by_prng_state+1|link_duel_scene_callback_source_7a88|080e7a34|Thumb Link Duel frame callback installed at gMenuState+234.|
|080e7a8c|DAT_080e7a8c|00000202|EQ_REUSE|-|GPRNG_STEP_IDX_OFF|gprng_step_idx_off_source_7a8c|080e7a38|Offset of the packed frame-control halfword from gPrng.|
|080e7a90|DAT_080e7a90|ffffc03f|EQ_REUSE|-|GPRNG_STEP_CTR_MASK|gprng_step_ctr_mask_source_7a90|080e7a3c|Clear bits13:6 of u16(gPrng+202).|
|080e7a94|DAT_080e7a94|00000203|EQ_REUSE|-|GPRNG_FRAME_CTRL_OFF_203|gprng_frame_ctrl_off_203_source_7a94|080e7a44|Offset of the byte whose upper two bits are cleared separately.|
|080e7a98|DAT_080e7a98|ffc03fff|EQ_REUSE|-|CHALLENGE_PAGE_STEP_CLEAR_MASK|challenge_page_step_clear_mask_source_7a98|080e7a6e|Replace bits21:14 of u32(gPrng+200) before invoking the registered callback.|
|080e7b84|DAT_080e7b84|02029590|REF_PRESERVE|02029590|gMenuState|gmenustate_source_7b84|080e7a9e, 080e7af6, 080e7b24|Read the page index and update the page timer, signed step, and completion flags.|
|080e7b88|PTR_gPrng_080e7b88|03000040|REF_PRESERVE|03000040|gPrng|gprng_source_7b88|080e7aaa, 080e7ae4|Read previous and next page requests from u16(gPrng+148).|
|080e7b8c|DAT_080e7b8c|0000ffff|EQ_NEW|-|MENU_SIGNED_STEP_MINUS_ONE_U16|menu_signed_step_minus_one_u16_source_7b8c|080e7ac4|Set the signed page transition step at gMenuState+C to -1 for the previous page.|
|080e7ba8|PTR_gPrng_080e7ba8|03000040|REF_PRESERVE|03000040|gPrng|gprng_source_7ba8|080e7b90|Read the confirm request from u16(gPrng+148) when no page transition is active.|
|080e7cbc|DAT_080e7cbc|02029590|REF_PRESERVE|02029590|gMenuState|gmenustate_source_7cbc|080e7bb6, 080e7c08, 080e7c3e|Read the active page and child count, then update the signed step and child scroll fields.|
|080e7cc0|PTR_gPrng_080e7cc0|03000040|REF_PRESERVE|03000040|gPrng|gprng_source_7cc0|080e7bc2, 080e7bf6|Read previous and next child-row requests from u16(gPrng+148).|
|080e7cc4|DAT_080e7cc4|0000ffff|EQ_NEW|-|MENU_SIGNED_STEP_MINUS_ONE_U16|menu_signed_step_minus_one_u16_source_7cc4|080e7be0|Set the signed child-row transition step at gMenuState+C to -1 for the previous row.|
|080e7cc8|DAT_080e7cc8|fffffe3f|EQ_NEW|-|MENU_CHILD_ROW_INDEX_CLEAR_MASK|menu_child_row_index_clear_mask_source_7cc8|080e7cae|Clear bits8:6 of u16(gMenuState+10) before inserting the child row index.|
|080e7d24|DAT_080e7d24|09e5ee14|REF_ADD|09e5ee14|menu_row_window_column_offsets|menu_row_window_column_offsets_source_7d24|080e7cf6|Eight 32-bit column offsets indexed by min(animation counter - row, 7) when the counter exceeds the row.|
|080e7d28|DAT_080e7d28|02029590|REF_PRESERVE|02029590|gMenuState|gmenustate_source_7d28|080e7d0a, 080e7d16|Read page-row count at gMenuState+4 and update the decrement path at +8.|
|080e7d44|DAT_080e7d44|02029590|REF_PRESERVE|02029590|gMenuState|gmenustate_source_7d44|080e7d2c|Advance the row window counter at gMenuState+8 up to page-row count plus 7.|
|080e7d64|DAT_080e7d64|02029590|REF_PRESERVE|02029590|gMenuState|gmenustate_source_7d64|080e7d5c|Read current page bits6:4 from gMenuState+B before iterating its child rows.|
|080e7dcc|DAT_080e7dcc|09e5ee14|REF_ADD|09e5ee14|menu_row_window_column_offsets|menu_row_window_column_offsets_source_7dcc|080e7d7c|Eight 32-bit column offsets indexed by min(animation counter - row, 7) when the counter exceeds the row.|
|080e7dd0|DAT_080e7dd0|02029590|REF_PRESERVE|02029590|gMenuState|gmenustate_source_7dd0|080e7db8, 080e7d86, 080e7d9c|Read page index and child count, then update the child row window counter and flags.|
|080e7e00|DAT_080e7e00|02029590|REF_PRESERVE|02029590|gMenuState|gmenustate_source_7e00|080e7dda|Advance the child window counter at gMenuState+9 up to child count plus 7.|

两枚奇地址回调及 080e763c 的源表达式随现有导出保形规则精确投影。回调保留 +1，080e763c 使用原表基址命名空间的 GAS 名。同一位置若已有拟新增名称，须核对地址及身份。无 FUNC_RENAME 和 CSV 修改。

### 保持原指针类型与分析符号的 18 格分发表

080e7622..080e7634 从 u8(gMenuState+2E) 减一，以无符号方式检查结果 <=17，按四字节索引取表值，再执行 Thumb MOV pc,r0。表项为偶地址且同指令集内部跳转。080e7688 递增子状态，080e7694 消费 A/B 后递增，080e76c0 清零后进入 default 输入逻辑。现有 Ghidra case 主标签、重叠 case 别名、原始边、类型和 18 个格的 EOL 均保持。仅下列 .word 值表达式引用既有 GAS 命名空间标签。

| 槽 | 原值 | GAS 表达式 |
|---|---|---|
|080e7640|080e7688|switchD_080e7634__caseD_1|
|080e7644|080e7688|switchD_080e7634__caseD_1|
|080e7648|080e7688|switchD_080e7634__caseD_1|
|080e764c|080e7688|switchD_080e7634__caseD_1|
|080e7650|080e7688|switchD_080e7634__caseD_1|
|080e7654|080e7688|switchD_080e7634__caseD_1|
|080e7658|080e7688|switchD_080e7634__caseD_1|
|080e765c|080e7688|switchD_080e7634__caseD_1|
|080e7660|080e7694|switchD_080e7634__caseD_9|
|080e7664|080e7688|switchD_080e7634__caseD_1|
|080e7668|080e7688|switchD_080e7634__caseD_1|
|080e766c|080e7688|switchD_080e7634__caseD_1|
|080e7670|080e7688|switchD_080e7634__caseD_1|
|080e7674|080e7688|switchD_080e7634__caseD_1|
|080e7678|080e7688|switchD_080e7634__caseD_1|
|080e767c|080e7688|switchD_080e7634__caseD_1|
|080e7680|080e7688|switchD_080e7634__caseD_1|
|080e7684|080e76c0|switchD_080e7634__caseD_12|

### 新增常量与地址标签

| 值 | 名称 | 定义位置 |
|---|---|---|
|0000ffff|MENU_SIGNED_STEP_MINUS_ONE_U16|constants/card_info.inc|
|00002710|CHALLENGE_NOTICE_FIRST_RULE_KEY|constants/card_info.inc|
|00004e1f|CHALLENGE_NOTICE_RULE_MESSAGE_LAST_RULE_KEY|constants/card_info.inc|
|0000752f|CHALLENGE_NOTICE_TWO_ROWS_LAST_RULE_KEY|constants/card_info.inc|
|0003ab4a|CHALLENGE_UNAVAILABLE_ES_TEXT_DELTA|constants/card_info.inc|
|0003ab50|CHALLENGE_DECK_LIMIT_ES_TEXT_DELTA|constants/card_info.inc|
|fffffe3f|MENU_CHILD_ROW_INDEX_CLEAR_MASK|constants/card_info.inc|
|0203a2c0|gChallengeRuleMessage|constants/ewram.inc|
|09e5ee14|menu_row_window_column_offsets|asm/rom.s|

复用项中 GSETTINGS_OFFSET 来自 constants/name_input.inc，GPRNG_STEP_IDX_OFF、GPRNG_FRAME_CTRL_OFF_203、GPRNG_STEP_CTR_MASK 来自 constants/duel_field.inc，其余来自 constants/card_info.inc。已查同值域。00002710 的 PUZZLE_LP_MAX 是 LP 上限，fffffe3f 的 EQUIP_STATE_CLEAR_BITS_8_6_MASK 是装备状态字段，0000ffff 的现有同值用于卡槽、OAM、清空标志等其他用途。CHALLENGE_PROMPT_ES_TEXT_DELTA 属于第 0880 行的提问句，0881 行采用独立名称以记录本次消费的日文基址和西文目标。

## R5 Plate

以下替换正文及其源投影为 ASCII。080e7cd4、080e7d50 的原表地址改用新表名。其余 5 个 plate 按基线保持。

### 080e72f8

Reset challenge navigation fields in gMenuState. Clear bytes at +25/+26 and set +27 to 0x10. Clear bits0:6 of byte +28, then clear bits9:7 of u16(+28) and bits2:6 of byte +29. Zero u16(+2C), clear bit0 at +24, and copy low bit of r0 to bit5 of byte +2A.

### 080e73b4

Tick the shared Limited Duel, Duel Puzzle, and Theme Duel selector. Update the cursor and preview, check the selected record callback and deck rule, then run the confirmation slide and input substates. Return 0 while the selector remains active, 1 on B from the selector, and 2 when A accepts the eligible confirmation choice.

### 080e7924

Call start_blend_fadein_with_target with argument 4. While the blend step is active return 0. On completion write zero to DISPCNT, clear the frame callback at gPrng+1F4, and return 1.

### 080e7994

Enter Campaign from Free Duel row 0 or alternate main-menu entry 7. On page step zero, install campaign_scene_handler at gMenuState+234, clear its packed control bits, and advance the page step. Invoke invoke_pack_scene_frame_callback each tick.

### 080e7a18

Enter Link Duel from Free Duel row 1. On page step zero, install dispatch_campaign_scene_by_prng_state at gMenuState+234, clear its packed control bits, and advance the page step. Invoke invoke_pack_scene_frame_callback each tick.

### 080e7bb4

Start a previous or next child-row transition when the current row is within bounds. During the transition add signed u16(gMenuState+C) times 8 to the packed position at +F/+10 and decrement the four-bit timer at +10. At timer zero update the three-bit child index and clear the signed step. Return 0 on transition ticks and 1 when idle.

### 080e7cd4

Install the menu palette-cycle callback and redraw a 24-column window for each unselected page row in BG screenblock 2. Use menu_row_window_column_offsets to derive the window start. Increment gMenuState+8 to page count plus 7 when r0 is zero, or decrement it until a call observes zero. Return 1 at the bound and 0 while active.

### 080e7d50

Install the menu palette-cycle callback and redraw a 24-column window for each unselected child row in BG screenblock 2, with vertical bias 2*(page+1). Use menu_row_window_column_offsets to derive the window start. Increment gMenuState+9 to child count plus 7 when r0 is zero, or decrement it until a call observes zero and sets gMenuState+E bit0.

## R7 Carve 与 R4

在 asm/rom.s:2370 将原 .incbin 0x1e5ee14,0x11c 的头 0x20 B 改为下列八项 u32。其后原始区改从 0x1e5ee34 开始、长度 0xfc，结束地址保持 0x1e5ef30。两个消费者都在无图像资源的这一张表上取值，Ghidra 只在表首加 USER 标签及两条源 DATA 边，保留 Native 数据类型。无需反汇编。

    menu_row_window_column_offsets:
        .word 0, 1, 3, 6, 10, 15, 21, 28

## 消费者证据 R6 / R8

- high：各槽直接读 PC 见上表；文内证据的汇编文件除另标外均为 asm/19_pack_eligibility_anim.s。16464..16585 的光标输入使用 u16(gPrng+148) 的 0x40/0x80 按键位、低 7 位选中索引和计数。16603..16643 记录并调用索引回调。16664..16715 的实写位域支持导航 reset plate，先清 byte(+28) 的 bits6:0，再清 u16(+28) 的 bits9:7，另清 +24 bit0、写 +2A bit5。16728..16759 的 DISPCNT 和初始化门控与现有 plate 一致。
- high：16818..16833 调用选中回调，零值沿 fallback 分支以 09cf687c 为预览包；14493..14512 以 parity 计算 BG 目标。F19-Seg-8 已对相同资源的 88x64 静态预览图做 R8 复核，记录见 doc/dev/refine/F19-Seg-8.proposal.md:68 和 F19-Seg-8.review.md:39。本段新增代码侧引用，完整资源保持。
- high：16955..16962 先以 r1=256 调 zero_fill_by_halfword，再把缓冲区传给 check_deck_rule_eligibility。清零函数按 byte_count 计算，见 asm/21_font_title_scene.s:1920；规则入口在 9786..9795，结果消息格式化路径见 12870..12875。17421..17423 将同一缓冲地址作为 render_two_text_rows_to_obj_panel 的第二参数，该函数在 14466..14470 绘制第二行。
- high：17247..17270 从选中 12 字节记录开头读取 u16 规则键。10000..19999 进入 17375..17423 的本地化主行加缓冲第二行；20000..29999 进入 17271..17371 的固定双行。ROM 0xf40 处每行 24 B 的六语言相对指针表确认 0881/0882，基址 09db9c10；两组分别是无法挑战和卡组限制说明，见 text/game-strings/en.txt:2629 及 data/game-strings-en.s:2664。西文算术为 09dc0058+3ab4a=09dfaba2、09dc0068+3ab50=09dfabb8，与两行第六列相等。
- high：16989..16992 和 17030..17040 对 gMenuState+2A 使用同一个 bits9:6 清除掩码。17070..17144 证明现有偶地址分发表；17231..17239 与 17446..17459 区分确认结果 2 和 B 返回 1。三处 caller 在 4310、5175、9137 用两个独立分支消费返回值。
- high：17477..17496 清 DISPCNT 和 gPrng+1F4，gPrng+1F4 的帧回调安装可见 14734..14750。17505..17526 对 gMenuState+234/+238/+23C 执行回调和返回门控。17541..17589 与 17610..17658 只在初始页步装入两个奇地址回调，之后调用共享 wrapper。回调入口见 asm/01_vija_scene_text.s:18770、25553；消费者菜单表见 data/main-menu.s:46 和 :162。
- high：17679..17821 更新页级动画，读 +B page index、+4 count，写 +A 位置、+C signed step、+E 标志。17833..17979 更新活动页的子行，查 gMenuState[0] 所指 20 B 页记录的 +10 子行数，使用 byte[+10] bits5:2 timer 和 u16(+10) bits8:6 子行索引。fffffe3f 清除的正是后三位。
- high：17989..18009 和 18066..18092 在动画计数超过 row 时以 min(delta,7) 读取表中 u32，再加 3 作为列起点，两个写图函数分别于 13197..13205、13381..13389 验证其为 24 列窗口。动态输入最多索引 7。相邻地址 09e5ee34 的独立读取见 asm/20_anim_jp_tileblit.s:6218、6266，其作为语言页 OAM 资源的作用由其 6 格索引路径证明。

## 自检与落地范围

已核对所有 101 个 .word 的 ROM 小端值，83 个槽有逐槽唯一新名、直接负载证据和 ASCII EOL。15 片 .zero 通过逐字节 raw / Thumb 位扫描。R9 在后续落地前备份 .rep，重导并汇编后需对 33,554,432 B 原 ROM 做逐字节比较。所有 13 个函数保留名称、签名、body 和函数身份。

低置信度待定项：无。
