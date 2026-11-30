# Refine Proposal: F19-Seg-4 [080e2224..080e3258)

本包是语义提案, 不授权运行模型、R4 trial、Native 持久化或 Source 落地. 当前真实 B0 和 SDK 默认值/引用规则分别绑定; 不把 scratch 或 trial POST 当生产 B1.

- Primitive: {"path": "output/refine-run-20261130-f19/f19-seg4-semantic-primitives-v1.json", "size": 5454987, "sha256": "de37ef0838d35ea6d5ed9b3a57f5303bee14ac1073c963920ffd84833ab25a48"}
- Actual Before: {"path": "output/refine-run-20261130-f19/root-f19-seg4-full-before-manifest-v1.json", "size": 19617, "sha256": "758a4f9086a81ee2c3e04580336a796e223b6297b1c6d44e2a1c6ed293213325"}

## 段测绘

本段4148B, 4个既有 Function, 当前84word/76数据自动名, 5块 ROM_INCBIN 共2518B. 708个现有源码 unit 完整重构 ROM, 无缺字节或重叠.
新增候选为973条已独立解码的 Thumb 指令/2028B, 94个literal DWORD, 21个新pointer4. 既有9个pointer4保持. 原B0完整证据为75/dword+9/undefined pointer+115未定义, source primary75DEFAULT/124None; 不以结构计划改写这些实测事实.

| raw span | size | physical fullspan raw/odd witnesses | 分类 |
|---|---:|---:|---|
| 080e2828..080e2858 | 48 | 0 | rooted code38 + literal8 + padding2 |
| 080e2870..080e2c34 | 964 | 15 | rooted code844 + literal112 + padding8 |
| 080e2c60..080e2cb4 | 84 | 1 | 21个新even switch pointer4候选 |
| 080e2cc0..080e3238 | 1400 | 44 | rooted code1146 + literal236 + padding18 |
| 080e3242..080e3258 | 22 | 0 | literal20 + padding2; 由前块真实LDR消费 |

所有物理命中位置在引用扫描报告保留. 正引用结构包括6项table、24项table及case目标; 其它 opcode/pixel 偶合不得冒充 pointer. 全25模块机器字节与ROM匹配, 既有外部直接流入raw为0; 新代码入口由本段真实可达链证明.

## 数据块分类和 R4

E2C34的有界24项MOV-PC分发表, index11 -> E2E98, BL E24B4之后BL E2828. E2828为真实Thumb prologue并驱动有界6项分发表, 不是仅因字节可解码创建函数.
只创建一个Function E2828. 22个case地址均是Label, 不创建case Function; even表值不加1.
新Function code-only body为11 ranges/882B; 既有E2C34 body按23 ranges/1192B扩展. 其它既有Function ABI/body保持. 两函数的池、表和padding不混入code body.
每个新增head显式启动, BL后半字不作为入口, 全指令2/4B extent必须落在code mask内; followFlow=False并不替代mask. 不设置FlowOverride/noReturn.
94 DWORD和21 pointer4是两类独立定义, pointer类型须镜像既有9格和已准入SDK事实. 它们不是已在B0存在的数据.

## 独立 B1 和运行前提

P1保留全部真实B0 before对象. effective_before_spec引用independently-modelled-R4阶段的精确地址, 不伪造B1 DTO.
Root必须先由P1、B0、真实detached Sleigh973和独立SDK规则生成并独审五完整B1模型. Native执行R4后先durable capture、绑定实际新Function ID并严格比较五树; 通过后才执行ordinary.
各ordinary action的before来自已绑定B1模型, 只叠加此前批准动作的精确投影. 禁止从刚测POST抽before, 禁止仅按address写入. 模型meta绑定P1; P1不反向嵌未来模型hash.
新Function默认calling convention=unknown/signature DEFAULT/parameters[]/return undefined+UNASSIGNED/stack purge2147483647及flags来自SDK准入. synthetic地址、名字、ID1、body、callers、refs不复制到生产; name/entry/body/prototype token来自声明和几何, ID晚绑定.

## 符号化计划 R1/R2/R3

199word: EQ93/REF_ADD69/REF_PRESERVE37. 93个slot binding全部新增, numeric对象47槽使用新名/46槽复用旧名, 新numeric名19个. 169个literal源USER和46个target USER合计215, 不含新Function身份.
目标分22case/2switch-base/20本地化字符串/2外部u16表. 191个B1 DEFAULT和24个EMPTY是独立B1必须核实的有限guard, 不是B0分类或实际after宣称.
30even pointer保持B1引用核心from/to/operand/type/source/primary. 目标USER引起的target_primary_id/name/type/source精确投影; 源符号袋保持, 仅两个table base经target计划改USER.
Source E2F40为08020301真实Thumb callback, 不是packed scalar. 对既有Function20300的odd DEFAULT由SDK规则在新增DATA后自动出现, 不设USER或手动DEFAULT label.

| slot | B0 primary | kind | value | slot label | symbol / constant | EOL |
|---|---|---|---|---|---|---|
| 080e2254 | DWORD_080e2254 | EQ | fffffdfc | survival_result_result_stack_frame_neg_e2254 | SURVIVAL_RESULT_STACK_FRAME_NEG | Negative516-byte local stack-frame adjustment used by add sp at the result-text renderer entry. |
| 080e2258 | DWORD_080e2258 | EQ | 02000000 | survival_result_ewram_base_e2258 | EWRAM_BASE | Reuse the exact physical EWRAM_BASE address equate and preserve its existing USER identity. |
| 080e225c | DWORD_080e225c | EQ | 00006c2c | survival_result_gsettings_offset_e225c | GSETTINGS_OFFSET | Physical EWRAM-relative gSettings offset; low3 bits select the localized string. |
| 080e2260 | DWORD_080e2260 | REF_ADD | 09dc0006 | survival_result_title_jp_e2260 | survival_duel_title_jp | Address of survival_duel_title_jp; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2264 | DWORD_080e2264 | EQ | 0003ab32 | survival_result_challenge_title_es_from_jp_off_e2264 | CHALLENGE_TITLE_ES_FROM_JP_OFF | Spanish Survival Duel title pointer minus the exact same Japanese base used by the approved title renderer. |
| 080e226c | DWORD_080e226c | REF_ADD | 09deef70 | survival_result_title_it_e226c | survival_duel_title_it | Address of survival_duel_title_it; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2274 | DWORD_080e2274 | REF_ADD | 09de2ac8 | survival_result_title_fr_e2274 | survival_duel_title_fr | Address of survival_duel_title_fr; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e227c | DWORD_080e227c | REF_ADD | 09dd6740 | survival_result_title_de_e227c | survival_duel_title_de | Address of survival_duel_title_de; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e22c0 | DWORD_080e22c0 | REF_ADD | 09dcade8 | survival_result_title_en_e22c0 | survival_duel_title_en | Address of survival_duel_title_en; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e22c4 | DWORD_080e22c4 | EQ | 0000010f | survival_result_challenge_text_attr_pair_01_0f_e22c4 | CHALLENGE_TEXT_ATTR_PAIR_01_0F | Packed text attribute bytes high01/low0F forwarded to the existing text renderer. |
| 080e22c8 | DWORD_080e22c8 | EQ | 02000000 | survival_result_ewram_base_e22c8 | EWRAM_BASE | Reuse the exact physical EWRAM_BASE address equate and preserve its existing USER identity. |
| 080e22cc | DWORD_080e22cc | EQ | 00006c2c | survival_result_gsettings_offset_e22cc | GSETTINGS_OFFSET | Physical EWRAM-relative gSettings offset; low3 bits select the localized string. |
| 080e22d0 | DWORD_080e22d0 | REF_ADD | 09dc0188 | survival_result_best_record_format_jp_e22d0 | survival_duel_best_record_format_jp | Address of survival_duel_best_record_format_jp; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e22d4 | DWORD_080e22d4 | EQ | 0003ab6e | survival_result_record_es_from_jp_off_e22d4 | SURVIVAL_RECORD_ES_FROM_JP_OFF | Spanish Best record format pointer minus its exact Japanese base. |
| 080e22dc | DWORD_080e22dc | REF_ADD | 09def128 | survival_result_best_record_format_it_e22dc | survival_duel_best_record_format_it | Address of survival_duel_best_record_format_it; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e22e4 | DWORD_080e22e4 | REF_ADD | 09de2c94 | survival_result_best_record_format_fr_e22e4 | survival_duel_best_record_format_fr | Address of survival_duel_best_record_format_fr; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e22ec | DWORD_080e22ec | REF_ADD | 09dd6912 | survival_result_best_record_format_de_e22ec | survival_duel_best_record_format_de | Address of survival_duel_best_record_format_de; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2350 | DWORD_080e2350 | REF_ADD | 09dcaf5a | survival_result_best_record_format_en_e2350 | survival_duel_best_record_format_en | Address of survival_duel_best_record_format_en; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2354 | DWORD_080e2354 | EQ | 02000000 | survival_result_ewram_base_e2354 | EWRAM_BASE | Reuse the exact physical EWRAM_BASE address equate and preserve its existing USER identity. |
| 080e2358 | DWORD_080e2358 | EQ | 00006e34 | survival_result_pack_unlock_counter_ewram_off_e2358 | PACK_UNLOCK_COUNTER_EWRAM_OFF | The exact shared physical saved u16 at EWRAM+6E34; Survival Duel reads or updates its best win count here. |
| 080e235c | DWORD_080e235c | EQ | 00000a01 | survival_result_challenge_text_attr_pair_0a_01_e235c | CHALLENGE_TEXT_ATTR_PAIR_0A_01 | Packed text attribute bytes high0A/low01 forwarded to the existing text renderer. |
| 080e2360 | DWORD_080e2360 | REF_PRESERVE | 02029590 | survival_result_g_menu_state_e2360 | gMenuState | Address of gMenuState; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2364 | DWORD_080e2364 | EQ | 05f5e0ff | survival_result_lp_display_max_e2364 | SURVIVAL_LP_DISPLAY_MAX | Unsigned99999999 cap applied to the current LP number before formatting; this is not the DP-display domain. |
| 080e2368 | DWORD_080e2368 | EQ | 00006c2c | survival_result_gsettings_offset_e2368 | GSETTINGS_OFFSET | Physical EWRAM-relative gSettings offset; low3 bits select the localized string. |
| 080e236c | DWORD_080e236c | REF_ADD | 09dc0196 | survival_result_lp_win_format_jp_e236c | survival_duel_lp_win_format_jp | Address of survival_duel_lp_win_format_jp; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2370 | DWORD_080e2370 | EQ | 0003ab7c | survival_result_lp_win_format_es_from_jp_off_e2370 | SURVIVAL_LP_WIN_FORMAT_ES_FROM_JP_OFF | Spanish LP/win-count format pointer minus the Japanese format base. |
| 080e2378 | DWORD_080e2378 | REF_ADD | 09def148 | survival_result_lp_win_format_it_e2378 | survival_duel_lp_win_format_it | Address of survival_duel_lp_win_format_it; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2380 | DWORD_080e2380 | REF_ADD | 09de2cb6 | survival_result_lp_win_format_fr_e2380 | survival_duel_lp_win_format_fr | Address of survival_duel_lp_win_format_fr; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2388 | DWORD_080e2388 | REF_ADD | 09dd692e | survival_result_lp_win_format_de_e2388 | survival_duel_lp_win_format_de | Address of survival_duel_lp_win_format_de; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e23ec | DWORD_080e23ec | REF_ADD | 09dcaf70 | survival_result_lp_win_format_en_e23ec | survival_duel_lp_win_format_en | Address of survival_duel_lp_win_format_en; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e23f0 | DWORD_080e23f0 | REF_PRESERVE | 02029590 | survival_result_g_menu_state_e23f0 | gMenuState | Address of gMenuState; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e23f4 | DWORD_080e23f4 | EQ | 0000024a | survival_result_run_win_count_off_e23f4 | SURVIVAL_RUN_WIN_COUNT_OFF | u16 run-win count at gMenuState+24A used by result formatting, increment and saved-record comparison. |
| 080e23f8 | DWORD_080e23f8 | EQ | 00000a01 | survival_result_challenge_text_attr_pair_0a_01_e23f8 | CHALLENGE_TEXT_ATTR_PAIR_0A_01 | Packed text attribute bytes high0A/low01 forwarded to the existing text renderer. |
| 080e23fc | DWORD_080e23fc | EQ | 02000000 | survival_result_ewram_base_e23fc | EWRAM_BASE | Reuse the exact physical EWRAM_BASE address equate and preserve its existing USER identity. |
| 080e2400 | DWORD_080e2400 | EQ | 00006c2c | survival_result_gsettings_offset_e2400 | GSETTINGS_OFFSET | Physical EWRAM-relative gSettings offset; low3 bits select the localized string. |
| 080e2404 | DWORD_080e2404 | REF_ADD | 09dc0180 | survival_result_finish_jp_e2404 | survival_duel_finish_jp | Address of survival_duel_finish_jp; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2408 | DWORD_080e2408 | EQ | 0003ab6c | survival_result_finish_es_from_jp_off_e2408 | SURVIVAL_FINISH_ES_FROM_JP_OFF | Spanish Finish string pointer minus its Japanese base. |
| 080e2410 | DWORD_080e2410 | REF_ADD | 09def120 | survival_result_finish_it_e2410 | survival_duel_finish_it | Address of survival_duel_finish_it; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2418 | DWORD_080e2418 | REF_ADD | 09de2c8e | survival_result_finish_fr_e2418 | survival_duel_finish_fr | Address of survival_duel_finish_fr; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2420 | DWORD_080e2420 | REF_ADD | 09dd6904 | survival_result_finish_de_e2420 | survival_duel_finish_de | Address of survival_duel_finish_de; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2460 | DWORD_080e2460 | REF_ADD | 09dcaf52 | survival_result_finish_en_e2460 | survival_duel_finish_en | Address of survival_duel_finish_en; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2464 | DWORD_080e2464 | EQ | 02000000 | survival_result_ewram_base_e2464 | EWRAM_BASE | Reuse the exact physical EWRAM_BASE address equate and preserve its existing USER identity. |
| 080e2468 | DWORD_080e2468 | EQ | 00006c2c | survival_result_gsettings_offset_e2468 | GSETTINGS_OFFSET | Physical EWRAM-relative gSettings offset; low3 bits select the localized string. |
| 080e246c | DWORD_080e246c | REF_ADD | 09dc0178 | survival_result_continue_jp_e246c | survival_duel_continue_jp | Address of survival_duel_continue_jp; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2470 | DWORD_080e2470 | EQ | 0003ab6a | survival_result_continue_es_from_jp_off_e2470 | SURVIVAL_CONTINUE_ES_FROM_JP_OFF | Spanish Continue string pointer minus its Japanese base. |
| 080e2478 | DWORD_080e2478 | REF_ADD | 09def116 | survival_result_continue_it_e2478 | survival_duel_continue_it | Address of survival_duel_continue_it; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2480 | DWORD_080e2480 | REF_ADD | 09de2c84 | survival_result_continue_fr_e2480 | survival_duel_continue_fr | Address of survival_duel_continue_fr; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2488 | DWORD_080e2488 | REF_ADD | 09dd68f8 | survival_result_continue_de_e2488 | survival_duel_continue_de | Address of survival_duel_continue_de; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e24ac | DWORD_080e24ac | REF_ADD | 09dcaf48 | survival_result_continue_en_e24ac | survival_duel_continue_en | Address of survival_duel_continue_en; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e24b0 | DWORD_080e24b0 | EQ | 00000a01 | survival_result_challenge_text_attr_pair_0a_01_e24b0 | CHALLENGE_TEXT_ATTR_PAIR_0A_01 | Packed text attribute bytes high0A/low01 forwarded to the existing text renderer. |
| 080e2574 | DWORD_080e2574 | REF_PRESERVE | 02029590 | survival_oam_g_menu_state_e2574 | gMenuState | Address of gMenuState; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2578 | DWORD_080e2578 | REF_ADD | 09e5e9b0 | survival_oam_page_slide_y_positions_e2578 | survival_page_slide_y_positions | Address of survival_page_slide_y_positions; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e257c | DWORD_080e257c | EQ | 000007fe | survival_oam_slide_byte_offset_mask_e257c | SURVIVAL_SLIDE_BYTE_OFFSET_MASK | Select bits10:1 of u16(gMenuState+240) as the byte offset into the u16 Y-position table. |
| 080e2580 | DWORD_080e2580 | EQ | 000080c0 | survival_oam_pack_outline_obj_32x64_packed_attr_e2580 | PACK_OUTLINE_OBJ_32X64_PACKED_ATTR | Exact same packed OBJ shape2/size3 descriptor for32x64 sprites; highbyte80 supplies attr0 upper bits and lowbyteC0 supplies attr1 upper bits. |
| 080e2584 | DWORD_080e2584 | EQ | 00001308 | survival_oam_obj_attr2_tile308_pal1_e2584 | SURVIVAL_OBJ_ATTR2_TILE308_PAL1 | OAM attr2 tile index308 and palette bank1; passed as attr2, not an X coordinate. |
| 080e2588 | DWORD_080e2588 | EQ | 0000130b | survival_oam_obj_attr2_tile30b_pal1_e2588 | SURVIVAL_OBJ_ATTR2_TILE30B_PAL1 | OAM attr2 tile index30B and palette bank1; the same-value UNHAPPY_MAIDEN_CID has a different domain. |
| 080e258c | DWORD_080e258c | EQ | 00000242 | survival_oam_icon_control_off_e258c | SURVIVAL_ICON_CONTROL_OFF | Packed icon-control field at gMenuState+242; consumers use its byte and halfword views. |
| 080e2668 | DWORD_080e2668 | REF_ADD | 09e5e9b0 | survival_oam_page_slide_y_positions_e2668 | survival_page_slide_y_positions | Address of survival_page_slide_y_positions; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e266c | DWORD_080e266c | EQ | 000007fe | survival_oam_slide_byte_offset_mask_e266c | SURVIVAL_SLIDE_BYTE_OFFSET_MASK | Select bits10:1 of u16(gMenuState+240) as the byte offset into the u16 Y-position table. |
| 080e2670 | DWORD_080e2670 | EQ | 000080c0 | survival_oam_pack_outline_obj_32x64_packed_attr_e2670 | PACK_OUTLINE_OBJ_32X64_PACKED_ATTR | Exact same packed OBJ shape2/size3 descriptor for32x64 sprites; highbyte80 supplies attr0 upper bits and lowbyteC0 supplies attr1 upper bits. |
| 080e2674 | DWORD_080e2674 | EQ | 00001308 | survival_oam_obj_attr2_tile308_pal1_e2674 | SURVIVAL_OBJ_ATTR2_TILE308_PAL1 | OAM attr2 tile index308 and palette bank1; passed as attr2, not an X coordinate. |
| 080e2678 | DWORD_080e2678 | EQ | 0000130b | survival_oam_obj_attr2_tile30b_pal1_e2678 | SURVIVAL_OBJ_ATTR2_TILE30B_PAL1 | OAM attr2 tile index30B and palette bank1; the same-value UNHAPPY_MAIDEN_CID has a different domain. |
| 080e267c | DWORD_080e267c | EQ | 00000242 | survival_oam_icon_control_off_e267c | SURVIVAL_ICON_CONTROL_OFF | Packed icon-control field at gMenuState+242; consumers use its byte and halfword views. |
| 080e2680 | DWORD_080e2680 | EQ | 00002310 | survival_oam_obj_attr2_tile310_pal2_e2680 | SURVIVAL_OBJ_ATTR2_TILE310_PAL2 | OAM attr2 tile index310 and palette bank2 for the selection overlay. |
| 080e27c0 | DWORD_080e27c0 | REF_ADD | 09e5e9b0 | survival_oam_page_slide_y_positions_e27c0 | survival_page_slide_y_positions | Address of survival_page_slide_y_positions; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e27c4 | DWORD_080e27c4 | REF_PRESERVE | 02029590 | survival_oam_g_menu_state_e27c4 | gMenuState | Address of gMenuState; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e27c8 | DWORD_080e27c8 | EQ | 000007fe | survival_oam_slide_byte_offset_mask_e27c8 | SURVIVAL_SLIDE_BYTE_OFFSET_MASK | Select bits10:1 of u16(gMenuState+240) as the byte offset into the u16 Y-position table. |
| 080e27cc | DWORD_080e27cc | EQ | 00002310 | survival_oam_obj_attr2_tile310_pal2_e27cc | SURVIVAL_OBJ_ATTR2_TILE310_PAL2 | OAM attr2 tile index310 and palette bank2 for the selection overlay. |
| 080e27d0 | DWORD_080e27d0 | EQ | 00000202 | survival_oam_obj_attr2_tile202_pal0_e27d0 | SURVIVAL_OBJ_ATTR2_TILE202_PAL0 | OAM attr2 tile index202 and palette bank0; this is an attr2 argument, not the same-value gPrng field offset. |
| 080e2818 | DWORD_080e2818 | REF_ADD | 05000260 | survival_icon_load_obj_palram_slot_3_e2818 | OBJ_PALRAM_SLOT_3 | Address of OBJ_PALRAM_SLOT_3; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e281c | DWORD_080e281c | REF_PRESERVE | 09896290 | survival_icon_load_icon_palettes_base_e281c | icon_palettes_base | Address of icon_palettes_base; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2820 | DWORD_080e2820 | EQ | 06010000 | survival_icon_load_obj_tile_vram_base_e2820 | OBJ_TILE_VRAM_BASE | Reuse the exact physical OBJ_TILE_VRAM_BASE address equate and preserve its existing USER identity. |
| 080e2824 | DWORD_080e2824 | REF_PRESERVE | 0988cf30 | survival_icon_load_icon_tiles_base_e2824 | icon_tiles_base | Address of icon_tiles_base; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2850 | - | REF_ADD | 02029590 | survival_opponent_g_menu_state_e2850 | gMenuState | Address of gMenuState; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2854 | - | REF_ADD | 080e2858 | survival_opponent_opponent_case_table_e2854 | survival_opponent_case_table | Address of survival_opponent_case_table; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2858 | - | REF_PRESERVE | 080e2870 | [B1 bag KEEP / approved table-base exception] | survival_opponent_case_initialize | Initialize packed icon fields and three selectors, then load the initial icon graphics. Even Thumb MOV-PC target; preserve bit0clear. |
| 080e285c | - | REF_PRESERVE | 080e28e8 | [B1 bag KEEP / approved table-base exception] | survival_opponent_case_slide_in | Advance the slide counter across the eight Y positions. Even Thumb MOV-PC target; preserve bit0clear. |
| 080e2860 | - | REF_PRESERVE | 080e2946 | [B1 bag KEEP / approved table-base exception] | survival_opponent_case_cycle_icons | Cycle modulo25 opponent icons and accelerate the initialized scroll. Even Thumb MOV-PC target; preserve bit0clear. |
| 080e2864 | - | REF_PRESERVE | 080e2aa8 | [B1 bag KEEP / approved table-base exception] | survival_opponent_case_decelerate | Decrement the scroll amount; at boundaries reduce the nonzero speed index and refresh a modulo3 slot. Even Thumb MOV-PC target; preserve bit0clear. |
| 080e2868 | - | REF_PRESERVE | 080e2b90 | [B1 bag KEEP / approved table-base exception] | survival_opponent_case_hold_selection | Advance the packed wait counter through64. Even Thumb MOV-PC target; preserve bit0clear. |
| 080e286c | - | REF_PRESERVE | 080e2bd0 | [B1 bag KEEP / approved table-base exception] | survival_opponent_case_slide_out | Decrement the slide counter, then advance beyond active phase5. Even Thumb MOV-PC target; preserve bit0clear. |
| 080e28fc | - | REF_ADD | 02029590 | survival_opponent_g_menu_state_e28fc | gMenuState | Address of gMenuState; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2900 | - | EQ | fffff801 | survival_opponent_slide_counter_clear_mask_e2900 | SURVIVAL_SLIDE_COUNTER_CLEAR_MASK | Clear bits10:1 of gMenuState+240 while preserving bit0 and the phase field. |
| 080e2904 | - | EQ | 00000242 | survival_opponent_icon_control_off_e2904 | SURVIVAL_ICON_CONTROL_OFF | Packed icon-control field at gMenuState+242; consumers use its byte and halfword views. |
| 080e2908 | - | EQ | ffffc03f | survival_opponent_scroll_counter_clear_mask_e2908 | SURVIVAL_SCROLL_COUNTER_CLEAR_MASK | Clear bits13:6 of the gMenuState+242 icon-control halfword; preserve both surrounding fields. |
| 080e290c | - | EQ | 00000245 | survival_opponent_icon_selectors_off_e290c | SURVIVAL_ICON_SELECTORS_OFF | Base of the three selector bytes at gMenuState+245, indexed by the current slot. |
| 080e2910 | - | EQ | fff807ff | survival_opponent_icon_phase_clear_mask_e2910 | SURVIVAL_ICON_PHASE_CLEAR_MASK | Clear bits18:11 of the u32 at gMenuState+240; this function uses that field as its icon-selection phase. |
| 080e2a10 | - | EQ | 00000243 | survival_opponent_icon_input_control_off_e2a10 | SURVIVAL_ICON_INPUT_CONTROL_OFF | Byte view at gMenuState+243 used for packed selected-icon input/control bits. |
| 080e2a14 | - | EQ | fff807ff | survival_opponent_icon_phase_clear_mask_e2a14 | SURVIVAL_ICON_PHASE_CLEAR_MASK | Clear bits18:11 of the u32 at gMenuState+240; this function uses that field as its icon-selection phase. |
| 080e2a18 | - | REF_ADD | 02029590 | survival_opponent_g_menu_state_e2a18 | gMenuState | Address of gMenuState; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2a1c | - | EQ | 00000242 | survival_opponent_icon_control_off_e2a1c | SURVIVAL_ICON_CONTROL_OFF | Packed icon-control field at gMenuState+242; consumers use its byte and halfword views. |
| 080e2a20 | - | REF_ADD | 03000040 | survival_opponent_g_prng_e2a20 | gPrng | Address of gPrng; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2a24 | - | REF_ADD | 09e5e9c0 | survival_opponent_icon_scroll_steps_e2a24 | survival_icon_scroll_steps | Address of survival_icon_scroll_steps; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2a28 | - | EQ | ffffc03f | survival_opponent_scroll_counter_clear_mask_e2a28 | SURVIVAL_SCROLL_COUNTER_CLEAR_MASK | Clear bits13:6 of the gMenuState+242 icon-control halfword; preserve both surrounding fields. |
| 080e2aa0 | - | EQ | ffffc03f | survival_opponent_scroll_counter_clear_mask_e2aa0 | SURVIVAL_SCROLL_COUNTER_CLEAR_MASK | Clear bits13:6 of the gMenuState+242 icon-control halfword; preserve both surrounding fields. |
| 080e2aa4 | - | EQ | 00000245 | survival_opponent_icon_selectors_off_e2aa4 | SURVIVAL_ICON_SELECTORS_OFF | Base of the three selector bytes at gMenuState+245, indexed by the current slot. |
| 080e2ae0 | - | EQ | 00000242 | survival_opponent_icon_control_off_e2ae0 | SURVIVAL_ICON_CONTROL_OFF | Packed icon-control field at gMenuState+242; consumers use its byte and halfword views. |
| 080e2ae4 | - | REF_ADD | 09e5e9c0 | survival_opponent_icon_scroll_steps_e2ae4 | survival_icon_scroll_steps | Address of survival_icon_scroll_steps; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2ae8 | - | EQ | ffffc03f | survival_opponent_scroll_counter_clear_mask_e2ae8 | SURVIVAL_SCROLL_COUNTER_CLEAR_MASK | Clear bits13:6 of the gMenuState+242 icon-control halfword; preserve both surrounding fields. |
| 080e2b64 | - | EQ | ffffc03f | survival_opponent_scroll_counter_clear_mask_e2b64 | SURVIVAL_SCROLL_COUNTER_CLEAR_MASK | Clear bits13:6 of the gMenuState+242 icon-control halfword; preserve both surrounding fields. |
| 080e2b68 | - | EQ | 00000245 | survival_opponent_icon_selectors_off_e2b68 | SURVIVAL_ICON_SELECTORS_OFF | Base of the three selector bytes at gMenuState+245, indexed by the current slot. |
| 080e2b8c | - | EQ | fff807ff | survival_opponent_icon_phase_clear_mask_e2b8c | SURVIVAL_ICON_PHASE_CLEAR_MASK | Clear bits18:11 of the u32 at gMenuState+240; this function uses that field as its icon-selection phase. |
| 080e2bac | - | EQ | 00000242 | survival_opponent_icon_control_off_e2bac | SURVIVAL_ICON_CONTROL_OFF | Packed icon-control field at gMenuState+242; consumers use its byte and halfword views. |
| 080e2bb0 | - | EQ | ffffc03f | survival_opponent_scroll_counter_clear_mask_e2bb0 | SURVIVAL_SCROLL_COUNTER_CLEAR_MASK | Clear bits13:6 of the gMenuState+242 icon-control halfword; preserve both surrounding fields. |
| 080e2bfc | - | EQ | fff807ff | survival_opponent_icon_phase_clear_mask_e2bfc | SURVIVAL_ICON_PHASE_CLEAR_MASK | Clear bits18:11 of the u32 at gMenuState+240; this function uses that field as its icon-selection phase. |
| 080e2c00 | - | EQ | 000007fe | survival_opponent_slide_byte_offset_mask_e2c00 | SURVIVAL_SLIDE_BYTE_OFFSET_MASK | Select bits10:1 of u16(gMenuState+240) as the byte offset into the u16 Y-position table. |
| 080e2c04 | - | EQ | 000003ff | survival_opponent_slide_counter_value_mask_e2c04 | SURVIVAL_SLIDE_COUNTER_VALUE_MASK | Ten-bit value mask before shifting the slide counter into bits10:1; not an OAM tile-index operation. |
| 080e2c08 | - | EQ | fffff801 | survival_opponent_slide_counter_clear_mask_e2c08 | SURVIVAL_SLIDE_COUNTER_CLEAR_MASK | Clear bits10:1 of gMenuState+240 while preserving bit0 and the phase field. |
| 080e2c24 | - | EQ | fff807ff | survival_opponent_icon_phase_clear_mask_e2c24 | SURVIVAL_ICON_PHASE_CLEAR_MASK | Clear bits18:11 of the u32 at gMenuState+240; this function uses that field as its icon-selection phase. |
| 080e2c58 | DWORD_080e2c58 | REF_PRESERVE | 03000040 | survival_page_g_prng_e2c58 | gPrng | Address of gPrng; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2c5c | DWORD_080e2c5c | REF_ADD | 080e2c60 | survival_page_page_case_table_e2c5c | survival_page_case_table | Address of survival_page_case_table; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2c60 | - | REF_PRESERVE | 080e2cc0 | [B1 bag KEEP / approved table-base exception] | survival_page_case_initialize | Initialize graphics/title, LP8000 and run-win count0. Even Thumb MOV-PC target; preserve bit0clear. |
| 080e2c64 | - | REF_PRESERVE | 080e2d04 | [B1 bag KEEP / approved table-base exception] | survival_page_case_fade_in | Render OAM and wait for fade-in; shared by initial/result steps. Even Thumb MOV-PC target; preserve bit0clear. |
| 080e2c68 | - | REF_PRESERVE | 080e2d4c | [B1 bag KEEP / approved table-base exception] | survival_page_case_wait_menu_choice | Handle menu choice and confirm/cancel input; render OAM. Even Thumb MOV-PC target; preserve bit0clear. |
| 080e2c6c | - | REF_PRESERVE | 080e2e24 | [B1 bag KEEP / approved table-base exception] | survival_page_case_fade_out_exit | Wait for fade-out, clear DISPCNT and return completion. Even Thumb MOV-PC target; preserve bit0clear. |
| 080e2c70 | - | REF_PRESERVE | 080e3238 | [B1 bag KEEP / approved table-base exception] | survival_page_case_return_complete | Return1 for terminal, unused and out-of-range steps. Even Thumb MOV-PC target; preserve bit0clear. |
| 080e2c74 | - | REF_PRESERVE | 080e3238 | [B1 bag KEEP / approved table-base exception] | survival_page_case_return_complete | Return1 for terminal, unused and out-of-range steps. Even Thumb MOV-PC target; preserve bit0clear. |
| 080e2c78 | - | REF_PRESERVE | 080e3238 | [B1 bag KEEP / approved table-base exception] | survival_page_case_return_complete | Return1 for terminal, unused and out-of-range steps. Even Thumb MOV-PC target; preserve bit0clear. |
| 080e2c7c | - | REF_PRESERVE | 080e3238 | [B1 bag KEEP / approved table-base exception] | survival_page_case_return_complete | Return1 for terminal, unused and out-of-range steps. Even Thumb MOV-PC target; preserve bit0clear. |
| 080e2c80 | - | REF_PRESERVE | 080e3238 | [B1 bag KEEP / approved table-base exception] | survival_page_case_return_complete | Return1 for terminal, unused and out-of-range steps. Even Thumb MOV-PC target; preserve bit0clear. |
| 080e2c84 | - | REF_PRESERVE | 080e3238 | [B1 bag KEEP / approved table-base exception] | survival_page_case_return_complete | Return1 for terminal, unused and out-of-range steps. Even Thumb MOV-PC target; preserve bit0clear. |
| 080e2c88 | - | REF_PRESERVE | 080e2e6c | [B1 bag KEEP / approved table-base exception] | survival_page_case_reset_icon_phase | Reset the icon phase and advance to selection. Even Thumb MOV-PC target; preserve bit0clear. |
| 080e2c8c | - | REF_PRESERVE | 080e2e98 | [B1 bag KEEP / approved table-base exception] | survival_page_case_select_opponent | Tick selection and transfer the chosen selector to gDuelSceneBase+2 low5 bits. Even Thumb MOV-PC target; preserve bit0clear. |
| 080e2c90 | - | REF_PRESERVE | 080e2f00 | [B1 bag KEEP / approved table-base exception] | survival_page_case_fade_before_duel | Wait for fade-out and install Thumb callback08020301 at gMenuState+234. Even Thumb MOV-PC target; preserve bit0clear. |
| 080e2c94 | - | REF_PRESERVE | 080e2f4c | [B1 bag KEEP / approved table-base exception] | survival_page_case_initialize_duel | Copy retained LP into callback argument and reset shared packed callback fields. Even Thumb MOV-PC target; preserve bit0clear. |
| 080e2c98 | - | REF_PRESERVE | 080e2fd2 | [B1 bag KEEP / approved table-base exception] | survival_page_case_wait_duel_result | Wait for the callback; on a win preserve LP, increment run count and update the saved record. Even Thumb MOV-PC target; preserve bit0clear. |
| 080e2c9c | - | REF_PRESERVE | 080e3094 | [B1 bag KEEP / approved table-base exception] | survival_page_case_draw_results | Initialize graphics and render the five result rows. Even Thumb MOV-PC target; preserve bit0clear. |
| 080e2ca0 | - | REF_PRESERVE | 080e2d04 | [B1 bag KEEP / approved table-base exception] | survival_page_case_fade_in | Render OAM and wait for fade-in; shared by initial/result steps. Even Thumb MOV-PC target; preserve bit0clear. |
| 080e2ca4 | - | REF_PRESERVE | 080e2d4c | [B1 bag KEEP / approved table-base exception] | survival_page_case_wait_menu_choice | Handle menu choice and confirm/cancel input; render OAM. Even Thumb MOV-PC target; preserve bit0clear. |
| 080e2ca8 | - | REF_PRESERVE | 080e2e3c | [B1 bag KEEP / approved table-base exception] | survival_page_case_fade_to_reward | Wait for fade-out, then set page step20. Even Thumb MOV-PC target; preserve bit0clear. |
| 080e2cac | - | REF_PRESERVE | 080e3238 | [B1 bag KEEP / approved table-base exception] | survival_page_case_return_complete | Return1 for terminal, unused and out-of-range steps. Even Thumb MOV-PC target; preserve bit0clear. |
| 080e2cb0 | - | REF_PRESERVE | 080e309e | [B1 bag KEEP / approved table-base exception] | survival_page_case_prepare_dp_reward | Prepare localized count-only text and run-win-count times100 for the shared display sequence. Even Thumb MOV-PC target; preserve bit0clear. |
| 080e2cb4 | - | REF_PRESERVE | 080e3184 | [B1 bag KEEP / approved table-base exception] | survival_page_case_fade_in_reward | Tick the number display and blend; reset display-control fields when done. Even Thumb MOV-PC target; preserve bit0clear. |
| 080e2cb8 | - | REF_PRESERVE | 080e31d8 | [B1 bag KEEP / approved table-base exception] | survival_page_case_wait_reward_sequence | Tick the shared queued-number display sequence until complete. Even Thumb MOV-PC target; preserve bit0clear. |
| 080e2cbc | - | REF_PRESERVE | 080e320c | [B1 bag KEEP / approved table-base exception] | survival_page_case_commit_reward | Finish fade, add the prepared amount to capped money, and update the saved record. Even Thumb MOV-PC target; preserve bit0clear. |
| 080e2cf8 | - | REF_ADD | 02029590 | survival_page_g_menu_state_e2cf8 | gMenuState | Address of gMenuState; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2cfc | - | EQ | 0000024a | survival_page_run_win_count_off_e2cfc | SURVIVAL_RUN_WIN_COUNT_OFF | u16 run-win count at gMenuState+24A used by result formatting, increment and saved-record comparison. |
| 080e2d00 | - | REF_ADD | 03000040 | survival_page_g_prng_e2d00 | gPrng | Address of gPrng; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2d44 | - | REF_ADD | 03000040 | survival_page_g_prng_e2d44 | gPrng | Address of gPrng; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2d48 | - | EQ | ffc03fff | survival_page_challenge_page_step_clear_mask_e2d48 | CHALLENGE_PAGE_STEP_CLEAR_MASK | Clear the exact same bits21:14 page-step field in u32(gPrng+200) used by the other challenge pages. |
| 080e2db4 | - | REF_ADD | 02029590 | survival_page_g_menu_state_e2db4 | gMenuState | Address of gMenuState; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2db8 | - | EQ | ffc03fff | survival_page_challenge_page_step_clear_mask_e2db8 | CHALLENGE_PAGE_STEP_CLEAR_MASK | Clear the exact same bits21:14 page-step field in u32(gPrng+200) used by the other challenge pages. |
| 080e2df4 | - | REF_ADD | 02029590 | survival_page_g_menu_state_e2df4 | gMenuState | Address of gMenuState; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2df8 | - | EQ | ffc03fff | survival_page_challenge_page_step_clear_mask_e2df8 | CHALLENGE_PAGE_STEP_CLEAR_MASK | Clear the exact same bits21:14 page-step field in u32(gPrng+200) used by the other challenge pages. |
| 080e2e20 | - | EQ | ffc03fff | survival_page_challenge_page_step_clear_mask_e2e20 | CHALLENGE_PAGE_STEP_CLEAR_MASK | Clear the exact same bits21:14 page-step field in u32(gPrng+200) used by the other challenge pages. |
| 080e2e64 | - | REF_ADD | 03000040 | survival_page_g_prng_e2e64 | gPrng | Address of gPrng; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2e68 | - | EQ | ffc03fff | survival_page_challenge_page_step_clear_mask_e2e68 | CHALLENGE_PAGE_STEP_CLEAR_MASK | Clear the exact same bits21:14 page-step field in u32(gPrng+200) used by the other challenge pages. |
| 080e2eec | - | REF_ADD | 02029590 | survival_page_g_menu_state_e2eec | gMenuState | Address of gMenuState; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2ef0 | - | EQ | fff807ff | survival_page_icon_phase_clear_mask_e2ef0 | SURVIVAL_ICON_PHASE_CLEAR_MASK | Clear bits18:11 of the u32 at gMenuState+240; this function uses that field as its icon-selection phase. |
| 080e2ef4 | - | EQ | ffc03fff | survival_page_challenge_page_step_clear_mask_e2ef4 | CHALLENGE_PAGE_STEP_CLEAR_MASK | Clear the exact same bits21:14 page-step field in u32(gPrng+200) used by the other challenge pages. |
| 080e2ef8 | - | REF_ADD | 02023360 | survival_page_g_duel_scene_base_e2ef8 | gDuelSceneBase | Address of gDuelSceneBase; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2efc | - | REF_ADD | 03000040 | survival_page_g_prng_e2efc | gPrng | Address of gPrng; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2f3c | - | REF_ADD | 02029590 | survival_page_g_menu_state_e2f3c | gMenuState | Address of gMenuState; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2f40 | - | REF_ADD | 08020301 | survival_page_scene_callback_e2f40 | tick_lp_record_scene_step+1 | Existing Thumb callback at gMenuState+234; any new DEFAULT offcut symbol requires independent SDK ref-effects admission. |
| 080e2f44 | - | REF_ADD | 03000040 | survival_page_g_prng_e2f44 | gPrng | Address of gPrng; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e2f48 | - | EQ | ffc03fff | survival_page_challenge_page_step_clear_mask_e2f48 | CHALLENGE_PAGE_STEP_CLEAR_MASK | Clear the exact same bits21:14 page-step field in u32(gPrng+200) used by the other challenge pages. |
| 080e3040 | - | REF_ADD | 02029590 | survival_page_g_menu_state_e3040 | gMenuState | Address of gMenuState; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e3044 | - | EQ | 00000202 | survival_page_gprng_step_idx_off_e3044 | GPRNG_STEP_IDX_OFF | Exact physical gPrng+202 halfword packed-control offset. |
| 080e3048 | - | EQ | ffffc03f | survival_page_gprng_step_ctr_mask_e3048 | GPRNG_STEP_CTR_MASK | Clear bits13:6 of the gPrng+202, +204 and +206 halfwords during shared callback-field reset; preserve the surrounding bits. |
| 080e304c | - | EQ | 00000203 | survival_page_gprng_frame_ctrl_off_203_e304c | GPRNG_FRAME_CTRL_OFF_203 | Exact physical gPrng+203 packed frame-control byte offset. |
| 080e3050 | - | EQ | ffc03fff | survival_page_challenge_page_step_clear_mask_e3050 | CHALLENGE_PAGE_STEP_CLEAR_MASK | Clear bits21:14 of u32(gPrng+204) during shared callback-field reset and of u32(gPrng+200) during page-step transitions; preserve all other bits. |
| 080e3054 | - | EQ | 00000206 | survival_page_gprng_pack_page_high_u16_offset_e3054 | GPRNG_PACK_PAGE_HIGH_U16_OFFSET | Exact physical gPrng+206 halfword view of the shared page-control word. |
| 080e3058 | - | EQ | 00000207 | survival_page_gprng_pack_page_high_u8_offset_e3058 | GPRNG_PACK_PAGE_HIGH_U8_OFFSET | Exact physical gPrng+207 byte view of the shared page-control word. |
| 080e305c | - | REF_ADD | 0201e2a0 | survival_page_g_duel_card_ctx_base_e305c | gDuelCardCtxBase | Address of gDuelCardCtxBase; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e3060 | - | REF_ADD | 0201c4e0 | survival_page_g_p1_life_points_e3060 | gP1LifePoints | Address of gP1LifePoints; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e3064 | - | EQ | 0000024a | survival_page_run_win_count_off_e3064 | SURVIVAL_RUN_WIN_COUNT_OFF | u16 run-win count at gMenuState+24A used by result formatting, increment and saved-record comparison. |
| 080e3068 | - | REF_ADD | 03000040 | survival_page_g_prng_e3068 | gPrng | Address of gPrng; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e306c | - | EQ | 02000000 | survival_page_ewram_base_e306c | EWRAM_BASE | Reuse the exact physical EWRAM_BASE address equate and preserve its existing USER identity. |
| 080e3070 | - | EQ | 00006e34 | survival_page_pack_unlock_counter_ewram_off_e3070 | PACK_UNLOCK_COUNTER_EWRAM_OFF | The exact shared physical saved u16 at EWRAM+6E34; Survival Duel reads or updates its best win count here. |
| 080e308c | - | REF_ADD | 03000040 | survival_page_g_prng_e308c | gPrng | Address of gPrng; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e3090 | - | EQ | ffc03fff | survival_page_challenge_page_step_clear_mask_e3090 | CHALLENGE_PAGE_STEP_CLEAR_MASK | Clear the exact same bits21:14 page-step field in u32(gPrng+200) used by the other challenge pages. |
| 080e30c8 | - | EQ | 02000000 | survival_page_ewram_base_e30c8 | EWRAM_BASE | Reuse the exact physical EWRAM_BASE address equate and preserve its existing USER identity. |
| 080e30cc | - | EQ | 00006c2c | survival_page_gsettings_offset_e30cc | GSETTINGS_OFFSET | Physical EWRAM-relative gSettings offset; low3 bits select the localized string. |
| 080e30d0 | - | REF_ADD | 09dc0006 | survival_page_title_jp_e30d0 | survival_duel_title_jp | Address of survival_duel_title_jp; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e30d4 | - | EQ | 0003ab32 | survival_page_challenge_title_es_from_jp_off_e30d4 | CHALLENGE_TITLE_ES_FROM_JP_OFF | Spanish Survival Duel title pointer minus the exact same Japanese base used by the approved title renderer. |
| 080e30dc | - | REF_ADD | 09deef70 | survival_page_title_it_e30dc | survival_duel_title_it | Address of survival_duel_title_it; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e30e4 | - | REF_ADD | 09de2ac8 | survival_page_title_fr_e30e4 | survival_duel_title_fr | Address of survival_duel_title_fr; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e30ec | - | REF_ADD | 09dd6740 | survival_page_title_de_e30ec | survival_duel_title_de | Address of survival_duel_title_de; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e3128 | - | REF_ADD | 09dcade8 | survival_page_title_en_e3128 | survival_duel_title_en | Address of survival_duel_title_en; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e312c | - | EQ | 02000000 | survival_page_ewram_base_e312c | EWRAM_BASE | Reuse the exact physical EWRAM_BASE address equate and preserve its existing USER identity. |
| 080e3130 | - | EQ | 00006c2c | survival_page_gsettings_offset_e3130 | GSETTINGS_OFFSET | Physical EWRAM-relative gSettings offset; low3 bits select the localized string. |
| 080e3134 | - | REF_ADD | 09dc0162 | survival_page_win_count_format_jp_e3134 | survival_duel_win_count_format_jp | Address of survival_duel_win_count_format_jp; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e3138 | - | EQ | 0003ab60 | survival_page_win_format_es_from_jp_off_e3138 | SURVIVAL_WIN_FORMAT_ES_FROM_JP_OFF | Spanish count-only consecutive-wins format pointer minus its Japanese base. |
| 080e3140 | - | REF_ADD | 09def0f2 | survival_page_win_count_format_it_e3140 | survival_duel_win_count_format_it | Address of survival_duel_win_count_format_it; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e3148 | - | REF_ADD | 09de2c62 | survival_page_win_count_format_fr_e3148 | survival_duel_win_count_format_fr | Address of survival_duel_win_count_format_fr; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e3150 | - | REF_ADD | 09dd68dc | survival_page_win_count_format_de_e3150 | survival_duel_win_count_format_de | Address of survival_duel_win_count_format_de; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e3178 | - | REF_ADD | 09dcaf30 | survival_page_win_count_format_en_e3178 | survival_duel_win_count_format_en | Address of survival_duel_win_count_format_en; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e317c | - | REF_ADD | 02029590 | survival_page_g_menu_state_e317c | gMenuState | Address of gMenuState; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e3180 | - | EQ | 0000024a | survival_page_run_win_count_off_e3180 | SURVIVAL_RUN_WIN_COUNT_OFF | u16 run-win count at gMenuState+24A used by result formatting, increment and saved-record comparison. |
| 080e31cc | - | REF_ADD | 03000040 | survival_page_g_prng_e31cc | gPrng | Address of gPrng; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e31d0 | - | EQ | 00000203 | survival_page_gprng_frame_ctrl_off_203_e31d0 | GPRNG_FRAME_CTRL_OFF_203 | Exact physical gPrng+203 packed frame-control byte offset. |
| 080e31d4 | - | EQ | ffc03fff | survival_page_challenge_page_step_clear_mask_e31d4 | CHALLENGE_PAGE_STEP_CLEAR_MASK | Clear the exact same bits21:14 page-step field in u32(gPrng+200) used by the other challenge pages. |
| 080e3204 | - | REF_ADD | 03000040 | survival_page_g_prng_e3204 | gPrng | Address of gPrng; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e3208 | - | EQ | ffc03fff | survival_page_challenge_page_step_clear_mask_e3208 | CHALLENGE_PAGE_STEP_CLEAR_MASK | Clear the exact same bits21:14 page-step field in u32(gPrng+200) used by the other challenge pages. |
| 080e3244 | - | REF_ADD | 02023360 | survival_page_g_duel_scene_base_e3244 | gDuelSceneBase | Address of gDuelSceneBase; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e3248 | - | REF_ADD | 02029590 | survival_page_g_menu_state_e3248 | gMenuState | Address of gMenuState; keep its type/value and use only the approved target intent or existing USER identity. |
| 080e324c | - | EQ | 0000024a | survival_page_run_win_count_off_e324c | SURVIVAL_RUN_WIN_COUNT_OFF | u16 run-win count at gMenuState+24A used by result formatting, increment and saved-record comparison. |
| 080e3250 | - | EQ | 02000000 | survival_page_ewram_base_e3250 | EWRAM_BASE | Reuse the exact physical EWRAM_BASE address equate and preserve its existing USER identity. |
| 080e3254 | - | EQ | 00006e34 | survival_page_pack_unlock_counter_ewram_off_e3254 | PACK_UNLOCK_COUNTER_EWRAM_OFF | The exact shared physical saved u16 at EWRAM+6E34; Survival Duel reads or updates its best win count here. |

### Target USER目录

| address | category | B0 primary | USER name |
|---|---|---|---|
| 080e2858 | SWITCH_BASE | - | survival_opponent_case_table |
| 080e2870 | CASE_TARGET | DAT_080e2870 | survival_opponent_case_initialize |
| 080e28e8 | CASE_TARGET | DAT_080e28e8 | survival_opponent_case_slide_in |
| 080e2946 | CASE_TARGET | DAT_080e2946 | survival_opponent_case_cycle_icons |
| 080e2aa8 | CASE_TARGET | DAT_080e2aa8 | survival_opponent_case_decelerate |
| 080e2b90 | CASE_TARGET | DAT_080e2b90 | survival_opponent_case_hold_selection |
| 080e2bd0 | CASE_TARGET | DAT_080e2bd0 | survival_opponent_case_slide_out |
| 080e2c60 | SWITCH_BASE | - | survival_page_case_table |
| 080e2cc0 | CASE_TARGET | - | survival_page_case_initialize |
| 080e2d04 | CASE_TARGET | - | survival_page_case_fade_in |
| 080e2d4c | CASE_TARGET | - | survival_page_case_wait_menu_choice |
| 080e2e24 | CASE_TARGET | - | survival_page_case_fade_out_exit |
| 080e2e3c | CASE_TARGET | - | survival_page_case_fade_to_reward |
| 080e2e6c | CASE_TARGET | - | survival_page_case_reset_icon_phase |
| 080e2e98 | CASE_TARGET | - | survival_page_case_select_opponent |
| 080e2f00 | CASE_TARGET | - | survival_page_case_fade_before_duel |
| 080e2f4c | CASE_TARGET | - | survival_page_case_initialize_duel |
| 080e2fd2 | CASE_TARGET | - | survival_page_case_wait_duel_result |
| 080e3094 | CASE_TARGET | - | survival_page_case_draw_results |
| 080e309e | CASE_TARGET | - | survival_page_case_prepare_dp_reward |
| 080e3184 | CASE_TARGET | DAT_080e3184 | survival_page_case_fade_in_reward |
| 080e31d8 | CASE_TARGET | DAT_080e31d8 | survival_page_case_wait_reward_sequence |
| 080e320c | CASE_TARGET | DAT_080e320c | survival_page_case_commit_reward |
| 080e3238 | CASE_TARGET | LAB_080e3238 | survival_page_case_return_complete |
| 09dc0162 | STRING_TARGET | - | survival_duel_win_count_format_jp |
| 09dc0178 | STRING_TARGET | - | survival_duel_continue_jp |
| 09dc0180 | STRING_TARGET | - | survival_duel_finish_jp |
| 09dc0196 | STRING_TARGET | - | survival_duel_lp_win_format_jp |
| 09dcaf30 | STRING_TARGET | - | survival_duel_win_count_format_en |
| 09dcaf48 | STRING_TARGET | - | survival_duel_continue_en |
| 09dcaf52 | STRING_TARGET | - | survival_duel_finish_en |
| 09dcaf70 | STRING_TARGET | - | survival_duel_lp_win_format_en |
| 09dd68dc | STRING_TARGET | - | survival_duel_win_count_format_de |
| 09dd68f8 | STRING_TARGET | - | survival_duel_continue_de |
| 09dd6904 | STRING_TARGET | - | survival_duel_finish_de |
| 09dd692e | STRING_TARGET | - | survival_duel_lp_win_format_de |
| 09de2c62 | STRING_TARGET | - | survival_duel_win_count_format_fr |
| 09de2c84 | STRING_TARGET | - | survival_duel_continue_fr |
| 09de2c8e | STRING_TARGET | - | survival_duel_finish_fr |
| 09de2cb6 | STRING_TARGET | - | survival_duel_lp_win_format_fr |
| 09def0f2 | STRING_TARGET | - | survival_duel_win_count_format_it |
| 09def116 | STRING_TARGET | - | survival_duel_continue_it |
| 09def120 | STRING_TARGET | - | survival_duel_finish_it |
| 09def148 | STRING_TARGET | - | survival_duel_lp_win_format_it |
| 09e5e9b0 | EXTERNAL_R7_BASE | - | survival_page_slide_y_positions |
| 09e5e9c0 | EXTERNAL_R7_BASE | - | survival_icon_scroll_steps |

### 新numeric名

| name | uint32 value |
|---|---|
| SURVIVAL_RESULT_STACK_FRAME_NEG | fffffdfc |
| SURVIVAL_LP_DISPLAY_MAX | 05f5e0ff |
| SURVIVAL_LP_WIN_FORMAT_ES_FROM_JP_OFF | 0003ab7c |
| SURVIVAL_RUN_WIN_COUNT_OFF | 0000024a |
| SURVIVAL_FINISH_ES_FROM_JP_OFF | 0003ab6c |
| SURVIVAL_CONTINUE_ES_FROM_JP_OFF | 0003ab6a |
| SURVIVAL_SLIDE_BYTE_OFFSET_MASK | 000007fe |
| SURVIVAL_OBJ_ATTR2_TILE308_PAL1 | 00001308 |
| SURVIVAL_OBJ_ATTR2_TILE30B_PAL1 | 0000130b |
| SURVIVAL_ICON_CONTROL_OFF | 00000242 |
| SURVIVAL_OBJ_ATTR2_TILE310_PAL2 | 00002310 |
| SURVIVAL_OBJ_ATTR2_TILE202_PAL0 | 00000202 |
| SURVIVAL_SLIDE_COUNTER_CLEAR_MASK | fffff801 |
| SURVIVAL_SCROLL_COUNTER_CLEAR_MASK | ffffc03f |
| SURVIVAL_ICON_SELECTORS_OFF | 00000245 |
| SURVIVAL_ICON_PHASE_CLEAR_MASK | fff807ff |
| SURVIVAL_ICON_INPUT_CONTROL_OFF | 00000243 |
| SURVIVAL_SLIDE_COUNTER_VALUE_MASK | 000003ff |
| SURVIVAL_WIN_FORMAT_ES_FROM_JP_OFF | 0003ab60 |

C5逐consumer判断. E3048复用GPRNG_STEP_CTR_MASK, 清gPrng+202/+204/+206 halfword bits13:6. E3050仍复用CHALLENGE_PAGE_STEP_CLEAR_MASK, 同时覆盖u32(gPrng+204)和+200的bits21:14. 旧预审两个finding和全部旧partial保持原bytes.
0x130B的OAM attr2不能复用卡牌ID; E27D0的0x202是attr2, 不套gPrng offset. LP上限不套DP显示域常量. 02000000/06010000复用真实EWRAM_BASE/OBJ_TILE_VRAM_BASE, 05000260复用既有USER OBJ_PALRAM_SLOT_3.

## Function名称和 R5

| entry | before | after | action |
|---|---|---|---|
| 080e2224 | render_duel_puzzle_score_text_to_bg | render_survival_duel_result_text | RENAME |
| 080e24b4 | render_pack_card_oam_sprites | render_survival_duel_oam_sprites | RENAME |
| 080e27d4 | copy_icon_palette_and_tile_to_vram | load_survival_icon_tiles_and_palette | RENAME |
| 080e2c34 | enter_survival_duel_page | tick_survival_duel_page | RENAME |
| 080e2828 | actual absent | tick_survival_opponent_selection | CREATE with independent SDK defaults / late ID |

既有Function calling convention/return/parameters/signature_source/context保持, prototype仅批准name token同步; body仅受独立R4几何的明确扩展. 外2BD64仅PLATE改写, 保现名/ABI/body/symbols. 全部Native PLATE/EOL为ASCII且不超过500字符.

### 080e2224 render_survival_duel_result_text

Render five localized Survival Duel result rows through render_centered_text_to_obj_tiles: title, Best record:%d win(s), LP:%d / %d win(s), Finish and Continue. Expand the saved u16 at EWRAM+6E34 for the record row. Unsigned-clamp gMenuState+24C to99999999 and combine it with u16(+24A) in two formatting stages for the LP/win row. Preserve OBJ tile indices and packed text attributes.

### 080e24b4 render_survival_duel_oam_sprites

Append Survival Duel frame/control sprites and the three-icon strip to the buffered OAM list. Load gMenuState locally; u32(+240) bits18:11 choose the mode and u16(+240)&0x7FE is a byte offset into the vertical-position table. Modes1..3 draw the icon strip; modes4..5 draw the result controls. Pass low16 X/high16 Y, OBJ shape/size flags and attr2 separately to write_oam_entry_from_packed_args.

### 080e27d4 load_survival_icon_tiles_and_palette

Load source icon index r1+10 into display slot r0. Copy32 palette bytes from icon_palettes_base+(r1+10)*32 to05000260+r0*32. Copy a3x3-tile block from icon_tiles_base+(r1+10)*288 with96 source bytes per row and1024 destination bytes per row. For the observed slots0..2, destination tile VRAM starts at06016280+r0*128. Preserve the full input-register arithmetic and existing globals.

### 080e2828 tick_survival_opponent_selection

Advance the six-phase Survival Duel opponent-icon selection using gMenuState+240..247. Initialize three icon selectors, cycle slots with random values modulo25, apply scroll steps, and load changed icon graphics. Preserve the selected-slot and animation counters in their packed fields. The caller copies the chosen selector to gDuelSceneBase+2 low5 bits for opponent deck-record selection. Return0 for active phases0..5 and1 when the phase index exceeds5.

### 080e2c34 tick_survival_duel_page

Advance the Survival Duel page using the24-way state index in u32(gPrng+200) bits21:14. Initialize graphics, title, LP8000 and win count; handle Start/Finish input and fades; run the icon-selection animation and selected scene callback. On a win, retain current LP, increment the run count and update the saved best record. Render result rows or grant the prepared DP reward through accrue_money_with_cap. Return0 while active and1 on terminal/fallback states.

### 0802bd64 zero_sprite_vram_with_tile_seq

Zero0x7E00 bytes at06008020 through zero_fill_by_halfword, then call commit_line_buffer_to_sprite_vram(dst,0). Build42 tilemap rows at06001440, each containing3 zero halfwords,24 sequential tile numbers and5 zero halfwords; tile numbers begin at1 and continue between rows. These destinations are BG character/tilemap VRAM. Preserve the existing Function name and native ABI.

## R7 外部两张u16表

asm/rom.s原单incbin [09e5e9b0,09e5e9cc)28B, CC后是既有puzzle_challenge_record_array. 只source carve14halfword及两个global labels:
- survival_page_slide_y_positions: 160,152,137,115,85,62,47,40.
- survival_icon_scroll_steps: 1,2,3,4,6,8.
Native所有实际类型/边界保持, 无外R7 type setter. 两base USER和incoming按批准target/word动作投影, 不称整个symbol/refbag保持.
OAM callee F616C证实low16 X/high16 Y; 第一表是Y位置. 速度index从初始化0开始, case2在<=4时加1, case3非零时减1; 不声称篡坏6/7会被hard-clamp.

## Padding和规则3

原8个结构化.zero共16B逐byte/raw+odd全0, 保全部原生状态和源码, 不重复登记.
raw中新15片共30B均0000, 14片逐byte/raw+odd0. E30C6唯一物理hit08F53BF1必须保留: 它位于6bpp card tile block2242的offset49, tb2242.bin整4800B与ROM一致; 6B/3u16解包为8个6bit像素, 不是LZ或真实pointer. 分类为有实证的像素偶合, 真控制流/数据引用为0.
新padding均保持全部bytes/types/context/symbols/refs, 不R4. 正式规则3登记时同时列原physical计数和6bpp偶合解释, 不把rawhit1擦成0.

## 消费者证据 R6/R8

- E2224: 五次OBJ文本绘制; LP unsigned min(99999999)与u16 win count两级格式化.
- E24B4: gMenuState在本函数载入r8, mode是u32(+240)bits18:11; buffered OAM不是直接硬件OAM.
- E27D4: copy32 palette bytes; 源index=r1+10, 3x3 tiles/288B, source row96B/destination row1024B. 有界slot0..2时tile dest06016280+slot*128, PAL05000260+slot*32.
- E2828: modulo25图标选择. Caller把结果写gDuelSceneBase+2 low5; 26C96..26D14真实消费者用它索引32B deck_record_table, +2卡ID/+4字符串ID.
- Root实际decode/view资源index10..34的25个24x24图标, bitrep/低nibble先/index0透明, 每项repack==ROM. 只陈述静态外观, 不推25个具体身份、属性类型或runtime屏幕.
- 外2BD64: 32256字节BG清零, 42行各3zero+24递增tile+5zero. 修正旧halfword计数与prefix长度.

## Source和派生闭合

全25模块37934 annotatedWORD逐ROM核, 225候选值33hits=28owned+5outside. 新5地址20CA4/20CB0/20CB8/20CC0/20CEC已独立实际观测, 与旧5 C40/C4C/C54/C5C/C98分组; 两组均不扩Native七roles. 是否改写数字只由原formatter AST裁定.
Source继承357成员, canonical3后集合360, 旧498pins/183ANALYSIS/CAMP2/OPP1、148manualWord/62halfword、457有限空格及2blankjoin完整保持. 新R7仅14halfword, 不recarve旧manual.
existing source75+Function4在84648 named catalog中仅79个本体命中, passive PTR/qname命中0; SDK/R4新DEFAULT与旧9DAT->LAB另行独立模型闭合.
菜单producer export_main_menu.py和消费者data/main-menu.s各1个批准Function token同步, ROM09E5ED00=080E2C35保持THUMB+1, 不设兼容alias. 两文件均已是357成员; 资产只允许该文本consumer的精确after投影, 其它资产wholeKEEP.
registry2149按6PLATE tuple作2REPLACE+4APPEND至2153. 两主CSV旧4改name并新增Function行; tempCSV的2C34 body length另按批准R4几何/实际导出, 其余列和duplicate4保持. 主TXT为temp/ghidra-functions-renamed.txt.
不预测新pin数量或regenerated路径, 原AST/Source full forward/inverse和33554432B整ROM逐字节验证由Root后续实际执行.

## 权限与求助

当前无未决语义SB. 本包不授模型/Native/Source执行或保存. 仅Root在正式语义审查通过后按完整门禁推进; 不调用旧段live BEFORE custody, 不扩外段R2, 不改历史eval plate文档, 不push.

## 公共派生头计数的精确约定

E1 的 source units、原始字节、符号和指针边全部保持。新建唯一 Function 后，真实 getter 公共头 function_count 由 5415 变为 5416；B1/B2 均为 5416。E1 wholeKEEP 仅覆盖上述数据载荷，其它公共头保持。Native、Properties、Tiny 的公共计数也必须来自批准的新函数集合；不会为了保持旧计数而改写实际观测。此修订不新增任何 Native 动作。
