# Refine Proposal: F19-Seg-5 [080e3258..080e3ee8)

当前仅语义提案。Root执行本物化器，不运行模型、格式器、JVM或Program。

## 段测绘

9个既有函数、197个4B字槽、137个DEFAULT源槽，无ROM_INCBIN/.byte。17处既有.zero共34B按原态保持，不新增§5.1。

- 080e3258 get_duel_puzzle_count -> get_theme_duel_count (high)
- 080e325c find_puzzle_slot_by_id -> find_theme_duel_slot_by_id (high)
- 080e328c check_duel_puzzle_unlock_condition_by_index -> check_theme_duel_rule_unlock_condition (high)
- 080e386c apply_duel_puzzle_unlock_by_id -> update_theme_duel_unlock_by_index (high)
- 080e3904 enter_theme_duel_page -> tick_theme_duel_page (high)
- 080e3db8 check_card_in_stock_by_icid -> check_card_in_stock_by_icid (high)
- 080e3de8 count_duel_puzzle_victories -> sum_duelist_result_counters (high)
- 080e3e30 count_cleared_puzzle_stages -> count_cleared_challenge_records (high)
- 080e3e74 format_card_name_to_buf -> format_required_card_message_to_buf (high)

## 数据块分类和R4/R7

R4=0；新Function/Native类型/DEFAULT=0。17处.zero逐byte raw/THUMB|1全ROM及25模块机器控制流入口均0，完整Main/Tiny保持。外部既有记录表49*12修正为50*12，扩12B并等量缩短后继incbin，总字节不变。
R7沿用puzzle_challenge_record_array现有USER身份及实际dtype。原引用core保持；普通R3的5条新增DATA入引用及批准名称显示另投影，不锁整个incoming袋。
50条record key=10001..10052去10032/10033；52格switch中两缺key转080e3864返回0。row+8为u16 subtype，当前没有subtype7记录。subtype7分支在状态3后构造((0xE0FF>>2)*240)|3=0x0034BB13，不对旧word套mask。

## R1/R2/R3逐槽目录

100EQ均新增slot绑定；Native新对象5/GNU新numeric4（KAZEJIN_CID GNU既有）。23DATA新增前outgoing真实为空；74保持含60case、12既有DATA和2个switchbase空outgoing。148USER=137source+11target，143DEFAULT替换+5实际EMPTY，Native dtype全保持。

| slot | kind | raw | constant/target | slot label | EOL ASCII | consumer |
|---|---|---|---|---|---|---|
| 080e3268 | REF_ADD | 09e5e9cc | puzzle_challenge_record_array | theme_unlock_puzzle_challenge_record_array_080e3268 | Existing USER puzzle_challenge_record_array at09e5e9cc; keep target identity/dtype and reference core except the explicitly approved source DATA addition. | asm/19_pack_eligibility_anim.s:8157 @080e3262 |
| 080e32a4 | EQ | ffffd8ef | CARD_ID_BASE_NEG_ADJ | theme_unlock_card_id_base_neg_adj_080e32a4 | Subtract0x2711 modulo32bits from the incoming Theme Duel rule key; unsigned normalized values0..0x33 enter the52-slot switch. | asm/19_pack_eligibility_anim.s:8203 @080e328e |
| 080e32a8 | REF_PRESERVE | 080e32ac | switchD_080e32a0__switchdataD_080e32ac | theme_unlock_switchd_080e32a0__switchdatad_080e32ac_080e32a8 | Source primary changes DEFAULT to USER; keep target switch-table ANALYSIS identity, even address, source empty outgoing reference bag and dtype. Project only the approved existing ANALYSIS source expression. | asm/19_pack_eligibility_anim.s:8210 @080e329a |
| 080e32ac | REF_PRESERVE | 080e3694 | switchD_080e32a0__caseD_2711 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2711; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e32b0 | REF_PRESERVE | 080e3794 | switchD_080e32a0__caseD_2712 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2712; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e32b4 | REF_PRESERVE | 080e3748 | switchD_080e32a0__caseD_2713 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2713; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e32b8 | REF_PRESERVE | 080e377c | switchD_080e32a0__caseD_2714 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2714; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e32bc | REF_PRESERVE | 080e3830 | switchD_080e32a0__caseD_2715 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2715; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e32c0 | REF_PRESERVE | 080e36c8 | switchD_080e32a0__caseD_2716 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2716; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e32c4 | REF_PRESERVE | 080e3854 | switchD_080e32a0__caseD_2717 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2717; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e32c8 | REF_PRESERVE | 080e36b8 | switchD_080e32a0__caseD_2718 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2718; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e32cc | REF_PRESERVE | 080e37e2 | switchD_080e32a0__caseD_2719 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2719; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e32d0 | REF_PRESERVE | 080e36a8 | switchD_080e32a0__caseD_271a | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_271a; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e32d4 | REF_PRESERVE | 080e37ae | switchD_080e32a0__caseD_271b | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_271b; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e32d8 | REF_PRESERVE | 080e37fc | switchD_080e32a0__caseD_271c | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_271c; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e32dc | REF_PRESERVE | 080e383c | switchD_080e32a0__caseD_271d | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_271d; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e32e0 | REF_PRESERVE | 080e3710 | switchD_080e32a0__caseD_271e | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_271e; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e32e4 | REF_PRESERVE | 080e3694 | switchD_080e32a0__caseD_2711 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2711; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e32e8 | REF_PRESERVE | 080e36f0 | switchD_080e32a0__caseD_2720 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2720; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e32ec | REF_PRESERVE | 080e3700 | switchD_080e32a0__caseD_2721 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2721; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e32f0 | REF_PRESERVE | 080e372c | switchD_080e32a0__caseD_2722 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2722; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e32f4 | REF_PRESERVE | 080e36f0 | switchD_080e32a0__caseD_2720 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2720; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e32f8 | REF_PRESERVE | 080e3700 | switchD_080e32a0__caseD_2721 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2721; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e32fc | REF_PRESERVE | 080e3794 | switchD_080e32a0__caseD_2712 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2712; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e3300 | REF_PRESERVE | 080e36b8 | switchD_080e32a0__caseD_2718 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2718; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e3304 | REF_PRESERVE | 080e3694 | switchD_080e32a0__caseD_2711 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2711; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e3308 | REF_PRESERVE | 080e3764 | switchD_080e32a0__caseD_2728 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2728; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e330c | REF_PRESERVE | 080e3848 | switchD_080e32a0__caseD_2729 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2729; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e3310 | REF_PRESERVE | 080e35e4 | switchD_080e32a0__caseD_272a | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_272a; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e3314 | REF_PRESERVE | 080e3464 | switchD_080e32a0__caseD_272b | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_272b; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e3318 | REF_PRESERVE | 080e35a4 | switchD_080e32a0__caseD_272c | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_272c; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e331c | REF_PRESERVE | 080e3694 | switchD_080e32a0__caseD_2711 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2711; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e3320 | REF_PRESERVE | 080e36d0 | switchD_080e32a0__caseD_272e | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_272e; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e3324 | REF_PRESERVE | 080e3816 | switchD_080e32a0__caseD_272f | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_272f; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e3328 | REF_PRESERVE | 080e3864 | switchD_080e32a0__caseD_2730 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2730; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e332c | REF_PRESERVE | 080e3864 | switchD_080e32a0__caseD_2730 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2730; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e3330 | REF_PRESERVE | 080e37ae | switchD_080e32a0__caseD_271b | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_271b; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e3334 | REF_PRESERVE | 080e3694 | switchD_080e32a0__caseD_2711 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2711; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e3338 | REF_PRESERVE | 080e345c | switchD_080e32a0__caseD_2734 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2734; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e333c | REF_PRESERVE | 080e337c | switchD_080e32a0__caseD_2735 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2735; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e3340 | REF_PRESERVE | 080e33f4 | switchD_080e32a0__caseD_2736 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2736; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e3344 | REF_PRESERVE | 080e350c | switchD_080e32a0__caseD_2737 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2737; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e3348 | REF_PRESERVE | 080e3514 | switchD_080e32a0__caseD_2738 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2738; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e334c | REF_PRESERVE | 080e351c | switchD_080e32a0__caseD_2739 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2739; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e3350 | REF_PRESERVE | 080e34ac | switchD_080e32a0__caseD_273a | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_273a; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e3354 | REF_PRESERVE | 080e35ac | switchD_080e32a0__caseD_273b | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_273b; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e3358 | REF_PRESERVE | 080e37c8 | switchD_080e32a0__caseD_273c | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_273c; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e335c | REF_PRESERVE | 080e37ae | switchD_080e32a0__caseD_271b | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_271b; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e3360 | REF_PRESERVE | 080e36c8 | switchD_080e32a0__caseD_2716 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2716; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e3364 | REF_PRESERVE | 080e34e4 | switchD_080e32a0__caseD_273f | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_273f; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e3368 | REF_PRESERVE | 080e362c | switchD_080e32a0__caseD_2740 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2740; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e336c | REF_PRESERVE | 080e3664 | switchD_080e32a0__caseD_2741 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2741; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e3370 | REF_PRESERVE | 080e3524 | switchD_080e32a0__caseD_2742 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2742; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e3374 | REF_PRESERVE | 080e354c | switchD_080e32a0__caseD_2743 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2743; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e3378 | REF_PRESERVE | 080e36e0 | switchD_080e32a0__caseD_2744 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e32a0__caseD_2744; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:8212 @080e329e |
| 080e33d8 | EQ | 000015b0 | Y_DRAGON_HEAD_CID | theme_unlock_y_dragon_head_cid_080e33d8 | Internal card ID0x15B0 (Y-Dragon Head) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8281 @080e338a |
| 080e33dc | EQ | 000015b3 | Z_METAL_TANK_CID | theme_unlock_z_metal_tank_cid_080e33dc | Internal card ID0x15B3 (Z-Metal Tank) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8287 @080e3396 |
| 080e33e0 | EQ | 00001947 | V_TIGER_JET_CID | theme_unlock_v_tiger_jet_cid_080e33e0 | Internal card ID0x1947 (V-Tiger Jet) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8293 @080e33a2 |
| 080e33e4 | EQ | 0000194b | W_WING_CATAPULT_CID | theme_unlock_w_wing_catapult_cid_080e33e4 | Internal card ID0x194B (W-Wing Catapult) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8299 @080e33ae |
| 080e33e8 | EQ | 000015b4 | XYZ_DRAGON_CANNON_CID | theme_unlock_xyz_dragon_cannon_cid_080e33e8 | Internal card ID0x15B4 (XYZ-Dragon Cannon) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8305 @080e33ba |
| 080e33ec | EQ | 00001953 | VW_TIGER_CATAPULT_CID | theme_unlock_vw_tiger_catapult_cid_080e33ec | Internal card ID0x1953 (VW-Tiger Catapult) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8311 @080e33c6 |
| 080e33f0 | EQ | 00001954 | VWXYZ_DRAGON_CATAPULT_CANNON_CID | theme_unlock_vwxyz_dragon_catapult_cannon_cid_080e33f0 | Internal card ID0x1954 (VWXYZ-Dragon Catapult Cannon) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8317 @080e33d2 |
| 080e3444 | EQ | 000015b0 | Y_DRAGON_HEAD_CID | theme_unlock_y_dragon_head_cid_080e3444 | Internal card ID0x15B0 (Y-Dragon Head) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8342 @080e3402 |
| 080e3448 | EQ | 000015b3 | Z_METAL_TANK_CID | theme_unlock_z_metal_tank_cid_080e3448 | Internal card ID0x15B3 (Z-Metal Tank) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8348 @080e340e |
| 080e344c | EQ | 000015b1 | XY_DRAGON_CANNON_CID | theme_unlock_xy_dragon_cannon_cid_080e344c | Internal card ID0x15B1 (XY-Dragon Cannon) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8354 @080e341a |
| 080e3450 | EQ | 000015f9 | XZ_TANK_CANNON_CID | theme_unlock_xz_tank_cannon_cid_080e3450 | Internal card ID0x15F9 (XZ-Tank Cannon) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8360 @080e3426 |
| 080e3454 | EQ | 000015fa | YZ_TANK_DRAGON_CID | theme_unlock_yz_tank_dragon_cid_080e3454 | Internal card ID0x15FA (YZ-Tank Dragon) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8366 @080e3432 |
| 080e3458 | EQ | 000015b4 | XYZ_DRAGON_CANNON_CID | theme_unlock_xyz_dragon_cannon_cid_080e3458 | Internal card ID0x15B4 (XYZ-Dragon Cannon) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8372 @080e343e |
| 080e3460 | EQ | 000016ec | VICTORY_D_CID | theme_unlock_victory_d_cid_080e3460 | Internal card ID0x16EC (Victory D.) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8388 @080e345c |
| 080e3498 | EQ | 00001468 | DESTINY_BOARD_CID | theme_unlock_destiny_board_cid_080e3498 | Internal card ID0x1468 (Destiny Board) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8393 @080e3464 |
| 080e349c | EQ | 00001497 | SPIRIT_MESSAGE_I_CID | theme_unlock_spirit_message_i_cid_080e349c | Internal card ID0x1497 (Spirit Message "I") passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8399 @080e3470 |
| 080e34a0 | EQ | 00001498 | SPIRIT_MESSAGE_N_CID | theme_unlock_spirit_message_n_cid_080e34a0 | Internal card ID0x1498 (Spirit Message "N") passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8405 @080e347c |
| 080e34a4 | EQ | 00001499 | SPIRIT_MESSAGE_A_CID | theme_unlock_spirit_message_a_cid_080e34a4 | Internal card ID0x1499 (Spirit Message "A") passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8411 @080e3488 |
| 080e34a8 | EQ | 0000149a | SPIRIT_MESSAGE_L_CID | theme_unlock_spirit_message_l_cid_080e34a8 | Internal card ID0x149A (Spirit Message "L") passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8417 @080e3494 |
| 080e34d4 | EQ | 00001681 | OJAMA_GREEN_CID | theme_unlock_ojama_green_cid_080e34d4 | Internal card ID0x1681 (Ojama Green) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8430 @080e34ac |
| 080e34d8 | EQ | 000016b3 | OJAMA_YELLOW_CID | theme_unlock_ojama_yellow_cid_080e34d8 | Internal card ID0x16B3 (Ojama Yellow) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8436 @080e34b8 |
| 080e34dc | EQ | 000016b4 | OJAMA_BLACK_CID | theme_unlock_ojama_black_cid_080e34dc | Internal card ID0x16B4 (Ojama Black) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8442 @080e34c4 |
| 080e34e0 | EQ | 000016cf | OJAMA_DELTA_HURRICANE_CID | theme_unlock_ojama_delta_hurricane_cid_080e34e0 | Internal card ID0x16CF (Ojama Delta Hurricane!!) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8448 @080e34d0 |
| 080e3500 | EQ | 00000fe9 | PERFECTLY_ULTIMATE_GREAT_MOTH_CID | theme_unlock_perfectly_ultimate_great_moth_cid_080e3500 | Internal card ID0x0FE9 (Perfectly Ultimate Great Moth) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8459 @080e34e4 |
| 080e3504 | EQ | 00000fee | COCOON_OF_EVOLUTION_CID | theme_unlock_cocoon_of_evolution_cid_080e3504 | Internal card ID0x0FEE (Cocoon of Evolution) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8465 @080e34f0 |
| 080e3508 | EQ | 000010bc | PETIT_MOTH_CID | theme_unlock_petit_moth_cid_080e3508 | Internal card ID0x10BC (Petit Moth) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8471 @080e34fc |
| 080e3510 | EQ | 000019a3 | URIA_LORD_CID | theme_unlock_uria_lord_cid_080e3510 | Internal card ID0x19A3 (Uria, Lord of Searing Flames) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8480 @080e350c |
| 080e3518 | EQ | 000019a4 | HAMON_LORD_CID | theme_unlock_hamon_lord_cid_080e3518 | Internal card ID0x19A4 (Hamon, Lord of Striking Thunder) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8485 @080e3514 |
| 080e3520 | EQ | 000019a5 | RAVIEL_LORD_CID | theme_unlock_raviel_lord_cid_080e3520 | Internal card ID0x19A5 (Raviel, Lord of Phantasms) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8490 @080e351c |
| 080e3540 | EQ | 00000fb6 | TIME_WIZARD_CID | theme_unlock_time_wizard_cid_080e3540 | Internal card ID0x0FB6 (Time Wizard) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8495 @080e3524 |
| 080e3544 | EQ | 00000fc9 | DARK_MAGICIAN_CID_0FC9 | theme_unlock_dark_magician_cid_0fc9_080e3544 | Internal card ID0x0FC9 (Dark Magician) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8501 @080e3530 |
| 080e3548 | EQ | 0000146e | DARK_SAGE_CID | theme_unlock_dark_sage_cid_080e3548 | Internal card ID0x146E (Dark Sage) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8507 @080e353c |
| 080e358c | EQ | 00001532 | DON_ZALOOG_CID | theme_unlock_don_zaloog_cid_080e358c | Internal card ID0x1532 (Don Zaloog) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8516 @080e354c |
| 080e3590 | EQ | 0000161e | CLIFF_THE_TRAP_REMOVER_CID | theme_unlock_cliff_the_trap_remover_cid_080e3590 | Internal card ID0x161E (Cliff the Trap Remover) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8522 @080e3558 |
| 080e3594 | EQ | 00001656 | DARK_SCORPION_CHICK_CID | theme_unlock_dark_scorpion_chick_cid_080e3594 | Internal card ID0x1656 (Dark Scorpion - Chick the Yellow) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8528 @080e3564 |
| 080e3598 | EQ | 00001685 | DARK_SCORPION_GORG_THE_STRONG_CID | theme_unlock_dark_scorpion_gorg_the_strong_cid_080e3598 | Internal card ID0x1685 (Dark Scorpion - Gorg the Strong) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8534 @080e3570 |
| 080e359c | EQ | 00001686 | DARK_SCORPION_MEANAE_CID | theme_unlock_dark_scorpion_meanae_cid_080e359c | Internal card ID0x1686 (Dark Scorpion - Meanae the Thorn) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8540 @080e357c |
| 080e35a0 | EQ | 000016a3 | DARK_SCORPION_COMBO_CID | theme_unlock_dark_scorpion_combo_cid_080e35a0 | Internal card ID0x16A3 (Dark Scorpion Combination) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8546 @080e3588 |
| 080e35a8 | EQ | 0000169c | FINAL_COUNTDOWN_CID | theme_unlock_final_countdown_cid_080e35a8 | Internal card ID0x169C (Final Countdown) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8561 @080e35a4 |
| 080e35d4 | EQ | 000015ca | PEOPLE_RUNNING_ABOUT_CID | theme_unlock_people_running_about_cid_080e35d4 | Internal card ID0x15CA (People Running About) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8566 @080e35ac |
| 080e35d8 | EQ | 000015cb | OPPRESSED_PEOPLE_CID | theme_unlock_oppressed_people_cid_080e35d8 | Internal card ID0x15CB (Oppressed People) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8572 @080e35b8 |
| 080e35dc | EQ | 000015cc | UNITED_RESISTANCE_CID | theme_unlock_united_resistance_cid_080e35dc | Internal card ID0x15CC (United Resistance) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8578 @080e35c4 |
| 080e35e0 | EQ | 000015ef | HUGE_REVOLUTION_CID | theme_unlock_huge_revolution_cid_080e35e0 | Internal card ID0x15EF (Huge Revolution) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8584 @080e35d0 |
| 080e3618 | EQ | 00000fb7 | RIGHT_LEG_FORBIDDEN_ONE_CID | theme_unlock_right_leg_forbidden_one_cid_080e3618 | Internal card ID0x0FB7 (Right Leg of the Forbidden One) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8595 @080e35e4 |
| 080e361c | EQ | 00000fb8 | LEFT_LEG_FORBIDDEN_ONE_CID | theme_unlock_left_leg_forbidden_one_cid_080e361c | Internal card ID0x0FB8 (Left Leg of the Forbidden One) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8601 @080e35f0 |
| 080e3620 | EQ | 00000fb9 | RIGHT_ARM_FORBIDDEN_ONE_CID | theme_unlock_right_arm_forbidden_one_cid_080e3620 | Internal card ID0x0FB9 (Right Arm of the Forbidden One) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8607 @080e35fc |
| 080e3624 | EQ | 00000fba | LEFT_ARM_FORBIDDEN_ONE_CID | theme_unlock_left_arm_forbidden_one_cid_080e3624 | Internal card ID0x0FBA (Left Arm of the Forbidden One) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8613 @080e3608 |
| 080e3628 | EQ | 00000fbb | EXODIA_THE_FORBIDDEN_ONE_CID | theme_unlock_exodia_the_forbidden_one_cid_080e3628 | Internal card ID0x0FBB (Exodia the Forbidden One) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8619 @080e3614 |
| 080e3654 | EQ | 00001119 | SANGA_OF_THUNDER_CID | theme_unlock_sanga_of_thunder_cid_080e3654 | Internal card ID0x1119 (Sanga of the Thunder) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8632 @080e362c |
| 080e3658 | EQ | 0000111a | KAZEJIN_CID | theme_unlock_kazejin_cid_080e3658 | Internal card ID0x111A (Kazejin) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8638 @080e3638 |
| 080e365c | EQ | 0000111b | SUIJIN_CID | theme_unlock_suijin_cid_080e365c | Internal card ID0x111B (Suijin) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8644 @080e3644 |
| 080e3660 | EQ | 0000111c | GATE_GUARDIAN_CID | theme_unlock_gate_guardian_cid_080e3660 | Internal card ID0x111C (Gate Guardian) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8650 @080e3650 |
| 080e3698 | EQ | 00001288 | ALPHA_MAGNET_WARRIOR_CID | theme_unlock_alpha_magnet_warrior_cid_080e3698 | Internal card ID0x1288 (Alpha The Magnet Warrior) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8661 @080e3664 |
| 080e369c | EQ | 0000129b | BETA_MAGNET_WARRIOR_CID | theme_unlock_beta_magnet_warrior_cid_080e369c | Internal card ID0x129B (Beta The Magnet Warrior) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8667 @080e3670 |
| 080e36a0 | EQ | 000012b8 | GAMMA_MAGNET_WARRIOR_CID | theme_unlock_gamma_magnet_warrior_cid_080e36a0 | Internal card ID0x12B8 (Gamma The Magnet Warrior) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8673 @080e367c |
| 080e36a4 | EQ | 0000138a | VALKYRION_THE_MAGNA_WARRIOR_CID | theme_unlock_valkyrion_the_magna_warrior_cid_080e36a4 | Internal card ID0x138A (Valkyrion the Magna Warrior) passed to check_card_in_stock_by_icid; do not substitute same-value non-card constants. | asm/19_pack_eligibility_anim.s:8679 @080e3688 |
| 080e3724 | EQ | 02000000 | EWRAM_BASE | theme_unlock_ewram_base_080e3724 | Reuse EWRAM_BASE=02000000 as the physical base of the separately encoded saved-data offset; preserve its existing USER identity and dtype. | asm/19_pack_eligibility_anim.s:8756 @080e3712 |
| 080e3728 | EQ | 00006e34 | PACK_UNLOCK_COUNTER_EWRAM_OFF | theme_unlock_pack_unlock_counter_ewram_off_080e3728 | Existing shared saved u16 at EWRAM_BASE+6E34; compare its Survival best-count value against the selected rule threshold. | asm/19_pack_eligibility_anim.s:8757 @080e3714 |
| 080e3740 | EQ | 02000000 | EWRAM_BASE | theme_unlock_ewram_base_080e3740 | Reuse EWRAM_BASE=02000000 as the physical base of the separately encoded saved-data offset; preserve its existing USER identity and dtype. | asm/19_pack_eligibility_anim.s:8772 @080e372e |
| 080e3744 | EQ | 00006e34 | PACK_UNLOCK_COUNTER_EWRAM_OFF | theme_unlock_pack_unlock_counter_ewram_off_080e3744 | Existing shared saved u16 at EWRAM_BASE+6E34; compare its Survival best-count value against the selected rule threshold. | asm/19_pack_eligibility_anim.s:8773 @080e3730 |
| 080e375c | EQ | 02000000 | EWRAM_BASE | theme_unlock_ewram_base_080e375c | Reuse EWRAM_BASE=02000000 as the physical base of the separately encoded saved-data offset; preserve its existing USER identity and dtype. | asm/19_pack_eligibility_anim.s:8788 @080e374a |
| 080e3760 | EQ | 00006e34 | PACK_UNLOCK_COUNTER_EWRAM_OFF | theme_unlock_pack_unlock_counter_ewram_off_080e3760 | Existing shared saved u16 at EWRAM_BASE+6E34; compare its Survival best-count value against the selected rule threshold. | asm/19_pack_eligibility_anim.s:8789 @080e374c |
| 080e3774 | EQ | 02000000 | EWRAM_BASE | theme_unlock_ewram_base_080e3774 | Reuse EWRAM_BASE=02000000 as the physical base of the separately encoded saved-data offset; preserve its existing USER identity and dtype. | asm/19_pack_eligibility_anim.s:8804 @080e3766 |
| 080e3778 | EQ | 00006e34 | PACK_UNLOCK_COUNTER_EWRAM_OFF | theme_unlock_pack_unlock_counter_ewram_off_080e3778 | Existing shared saved u16 at EWRAM_BASE+6E34; compare its Survival best-count value against the selected rule threshold. | asm/19_pack_eligibility_anim.s:8805 @080e3768 |
| 080e378c | EQ | 02000000 | EWRAM_BASE | theme_unlock_ewram_base_080e378c | Reuse EWRAM_BASE=02000000 as the physical base of the separately encoded saved-data offset; preserve its existing USER identity and dtype. | asm/19_pack_eligibility_anim.s:8817 @080e377e |
| 080e3790 | EQ | 00006e34 | PACK_UNLOCK_COUNTER_EWRAM_OFF | theme_unlock_pack_unlock_counter_ewram_off_080e3790 | Existing shared saved u16 at EWRAM_BASE+6E34; compare its Survival best-count value against the selected rule threshold. | asm/19_pack_eligibility_anim.s:8818 @080e3780 |
| 080e38b0 | EQ | 02000000 | EWRAM_BASE | theme_progress_ewram_base_080e38b0 | Reuse EWRAM_BASE=02000000 as the physical base of the separately encoded saved-data offset; preserve its existing USER identity and dtype. | asm/19_pack_eligibility_anim.s:8947 @080e3870 |
| 080e38b4 | EQ | 00006c3c | GPRNG_CHALLENGE_ENTRY_OFF | theme_progress_gprng_challenge_entry_off_080e38b4 | Reuse offset0x6C3C from EWRAM_BASE to four-byte challenge records; the address base here is EWRAM, not gPrng. | asm/19_pack_eligibility_anim.s:8952 @080e387a |
| 080e38b8 | REF_ADD | 09e5e9cc | puzzle_challenge_record_array | theme_progress_puzzle_challenge_record_array_080e38b8 | Existing USER puzzle_challenge_record_array at09e5e9cc; keep target identity/dtype and reference core except the explicitly approved source DATA addition. | asm/19_pack_eligibility_anim.s:8958 @080e3886 |
| 080e38f8 | EQ | 0000e0fc | CHALLENGE_UNLOCK_PROGRESS_SEED | theme_progress_challenge_unlock_progress_seed_080e38f8 | Type7 initialization seed: after setting status3, construct ((0xE0FF>>2)*240)&#124;3 =0x0034BB13. This is not a mask of the old record word. | asm/19_pack_eligibility_anim.s:8993 @080e38ca |
| 080e38fc | EQ | 02000000 | EWRAM_BASE | theme_progress_ewram_base_080e38fc | Reuse EWRAM_BASE=02000000 as the physical base of the separately encoded saved-data offset; preserve its existing USER identity and dtype. | asm/19_pack_eligibility_anim.s:9004 @080e38dc |
| 080e3900 | EQ | 00006c3c | GPRNG_CHALLENGE_ENTRY_OFF | theme_progress_gprng_challenge_entry_off_080e3900 | Reuse offset0x6C3C from EWRAM_BASE to four-byte challenge records; the address base here is EWRAM, not gPrng. | asm/19_pack_eligibility_anim.s:9009 @080e38e6 |
| 080e3928 | REF_PRESERVE | 03000040 | gPrng | theme_page_gprng_080e3928 | Existing USER gPrng at03000040; keep target identity/dtype and reference core except the explicitly approved source DATA addition. | asm/19_pack_eligibility_anim.s:9029 @080e3908 |
| 080e392c | REF_PRESERVE | 080e3930 | switchD_080e3924__switchdataD_080e3930 | theme_page_switchd_080e3924__switchdatad_080e3930_080e392c | Source primary changes DEFAULT to USER; keep target switch-table ANALYSIS identity, even address, source empty outgoing reference bag and dtype. Project only the approved existing ANALYSIS source expression. | asm/19_pack_eligibility_anim.s:9041 @080e391e |
| 080e3930 | REF_PRESERVE | 080e3950 | switchD_080e3924__caseD_0 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e3924__caseD_0; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:9043 @080e3922 |
| 080e3934 | REF_PRESERVE | 080e39e0 | switchD_080e3924__caseD_1 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e3924__caseD_1; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:9043 @080e3922 |
| 080e3938 | REF_PRESERVE | 080e3a20 | switchD_080e3924__caseD_2 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e3924__caseD_2; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:9043 @080e3922 |
| 080e393c | REF_PRESERVE | 080e3dac | switchD_080e3924__caseD_3 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e3924__caseD_3; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:9043 @080e3922 |
| 080e3940 | REF_PRESERVE | 080e3dac | switchD_080e3924__caseD_3 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e3924__caseD_3; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:9043 @080e3922 |
| 080e3944 | REF_PRESERVE | 080e3a78 | switchD_080e3924__caseD_5 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e3924__caseD_5; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:9043 @080e3922 |
| 080e3948 | REF_PRESERVE | 080e3b70 | switchD_080e3924__caseD_6 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e3924__caseD_6; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:9043 @080e3922 |
| 080e394c | REF_PRESERVE | 080e3d64 | switchD_080e3924__caseD_7 | KEEP_FULL_ORIGINAL_BAG | Even MOV-PC case target switchD_080e3924__caseD_7; preserve value bit0clear, full source symbol bag, pointer dtype and existing reference core. | asm/19_pack_eligibility_anim.s:9043 @080e3922 |
| 080e3980 | EQ | 02000000 | EWRAM_BASE | theme_page_ewram_base_080e3980 | Reuse EWRAM_BASE=02000000 as the physical base of the separately encoded saved-data offset; preserve its existing USER identity and dtype. | asm/19_pack_eligibility_anim.s:9063 @080e3956 |
| 080e3984 | EQ | 00006c2c | GSETTINGS_OFFSET | theme_page_gsettings_offset_080e3984 | Offset0x6C2C from EWRAM_BASE to gSettings; low3 bits select language. | asm/19_pack_eligibility_anim.s:9064 @080e3958 |
| 080e3988 | REF_ADD | 09dbfff6 | theme_duel_title_jp | theme_page_theme_duel_title_jp_080e3988 | Japanese Theme Duel title base; Spanish is selected by adding the separate approved offset. | asm/19_pack_eligibility_anim.s:9077 @080e3972 |
| 080e398c | EQ | 0003ab34 | THEME_DUEL_TITLE_ES_FROM_JP_OFF | theme_page_theme_duel_title_es_from_jp_off_080e398c | Spanish Theme Duel title offset from its Japanese title base; preserve the separate base-plus-offset computation. | asm/19_pack_eligibility_anim.s:9080 @080e3978 |
| 080e3994 | REF_ADD | 09deef64 | theme_duel_title_it | theme_page_theme_duel_title_it_080e3994 | Italian localized Theme Duel title. | asm/19_pack_eligibility_anim.s:9093 @080e3990 |
| 080e399c | REF_ADD | 09de2aba | theme_duel_title_fr | theme_page_theme_duel_title_fr_080e399c | French localized Theme Duel title. | asm/19_pack_eligibility_anim.s:9098 @080e3998 |
| 080e39a4 | REF_ADD | 09dd672c | theme_duel_title_de | theme_page_theme_duel_title_de_080e39a4 | German localized Theme Duel title. | asm/19_pack_eligibility_anim.s:9103 @080e39a0 |
| 080e3a08 | REF_ADD | 09dcaddc | theme_duel_title_en | theme_page_theme_duel_title_en_080e3a08 | English title: Theme Duel. | asm/19_pack_eligibility_anim.s:9108 @080e39a8 |
| 080e3a0c | REF_ADD | 09d6b1b4 | theme_duel_bg_preview_resource_base | theme_page_theme_duel_bg_preview_resource_base_080e3a0c | Base of50 packed BG preview resources selected by each12-byte Theme Duel record word+4; keep native dtype. | asm/19_pack_eligibility_anim.s:9110 @080e39aa |
| 080e3a10 | REF_ADD | 09e5e9cc | puzzle_challenge_record_array | theme_page_puzzle_challenge_record_array_080e3a10 | Existing USER puzzle_challenge_record_array at09e5e9cc; keep target identity/dtype and reference core except the explicitly approved source DATA addition. | asm/19_pack_eligibility_anim.s:9111 @080e39ac |
| 080e3a14 | REF_ADD | 080e386d | update_theme_duel_unlock_by_index+1 | theme_page_update_theme_duel_unlock_by_index_1_080e3a14 | Thumb callback update_theme_duel_unlock_by_index+1; existing DEFAULT offcut keeps its ID and follows only the approved Function name. Preserve the odd ROM value. | asm/19_pack_eligibility_anim.s:9114 @080e39b2 |
| 080e3a18 | REF_PRESERVE | 03000040 | gPrng | theme_page_gprng_080e3a18 | Existing USER gPrng at03000040; keep target identity/dtype and reference core except the explicitly approved source DATA addition. | asm/19_pack_eligibility_anim.s:9120 @080e39c2; asm/19_pack_eligibility_anim.s:9139 @080e39e8 |
| 080e3a1c | EQ | ffc03fff | CHALLENGE_PAGE_STEP_CLEAR_MASK | theme_page_challenge_page_step_clear_mask_080e3a1c | Clear bits21:14 of the gPrng+200 page-state word before replacing its eight-bit step index. | asm/19_pack_eligibility_anim.s:9131 @080e39d8; asm/19_pack_eligibility_anim.s:9150 @080e39fe |
| 080e3a54 | REF_PRESERVE | 03000040 | gPrng | theme_page_gprng_080e3a54 | Existing USER gPrng at03000040; keep target identity/dtype and reference core except the explicitly approved source DATA addition. | asm/19_pack_eligibility_anim.s:9179 @080e3a36 |
| 080e3a58 | EQ | ffc03fff | CHALLENGE_PAGE_STEP_CLEAR_MASK | theme_page_challenge_page_step_clear_mask_080e3a58 | Clear bits21:14 of the gPrng+200 page-state word before replacing its eight-bit step index. | asm/19_pack_eligibility_anim.s:9190 @080e3a4c |
| 080e3a70 | REF_PRESERVE | 03000040 | gPrng | theme_page_gprng_080e3a70 | Existing USER gPrng at03000040; keep target identity/dtype and reference core except the explicitly approved source DATA addition. | asm/19_pack_eligibility_anim.s:9199 @080e3a5c |
| 080e3a74 | EQ | ffc03fff | CHALLENGE_PAGE_STEP_CLEAR_MASK | theme_page_challenge_page_step_clear_mask_080e3a74 | Clear bits21:14 of the gPrng+200 page-state word before replacing its eight-bit step index. | asm/19_pack_eligibility_anim.s:9204 @080e3a66 |
| 080e3b48 | REF_PRESERVE | 02029590 | gMenuState | theme_page_gmenustate_080e3b48 | Existing USER gMenuState at02029590; keep target identity/dtype and reference core except the explicitly approved source DATA addition. | asm/19_pack_eligibility_anim.s:9217 @080e3a80 |
| 080e3b4c | REF_ADD | 08022e2d | tick_scene_step_by_step_table_d+1 | theme_page_tick_scene_step_by_step_table_d_1_080e3b4c | Existing Thumb Function callback; preserve target DEFAULT identity and full Function/ABI/body. Add only the approved source DATA reference and keep the odd ROM value. | asm/19_pack_eligibility_anim.s:9221 @080e3a88 |
| 080e3b50 | REF_PRESERVE | 03000040 | gPrng | theme_page_gprng_080e3b50 | Existing USER gPrng at03000040; keep target identity/dtype and reference core except the explicitly approved source DATA addition. | asm/19_pack_eligibility_anim.s:9223 @080e3a8c |
| 080e3b54 | EQ | 00000202 | GPRNG_STEP_IDX_OFF | theme_page_gprng_step_idx_off_080e3b54 | Offset0x202 from gPrng to the halfword containing scene step bits13:6. | asm/19_pack_eligibility_anim.s:9224 @080e3a8e |
| 080e3b58 | EQ | ffffc03f | GPRNG_STEP_CTR_MASK | theme_page_gprng_step_ctr_mask_080e3b58 | Clear bits13:6 of the gPrng+202 halfword while retaining the other control bits. | asm/19_pack_eligibility_anim.s:9226 @080e3a92 |
| 080e3b5c | EQ | 00000203 | GPRNG_FRAME_CTRL_OFF_203 | theme_page_gprng_frame_ctrl_off_203_080e3b5c | Offset0x203 from gPrng; retain the frame-control byte low6 bits. | asm/19_pack_eligibility_anim.s:9230 @080e3a9a |
| 080e3b60 | REF_ADD | 09e5e9cc | puzzle_challenge_record_array | theme_page_puzzle_challenge_record_array_080e3b60 | Existing USER puzzle_challenge_record_array at09e5e9cc; keep target identity/dtype and reference core except the explicitly approved source DATA addition. | asm/19_pack_eligibility_anim.s:9244 @080e3ab6 |
| 080e3b64 | EQ | 0000023e | GPRNG_PACK_FRAME_OFF_23E | theme_page_gprng_pack_frame_off_23e_080e3b64 | Offset0x23E from gPrng; store the selected deck-record index byte. | asm/19_pack_eligibility_anim.s:9266 @080e3ae4 |
| 080e3b68 | EQ | 00000213 | GPRNG_PRNG_STATE_OFF213 | theme_page_gprng_prng_state_off213_080e3b68 | Offset0x213 from gPrng; OR bit7 in this control byte. | asm/19_pack_eligibility_anim.s:9295 @080e3b1e |
| 080e3b6c | EQ | ffc03fff | CHALLENGE_PAGE_STEP_CLEAR_MASK | theme_page_challenge_page_step_clear_mask_080e3b6c | Clear bits21:14 of the gPrng+200 page-state word before replacing its eight-bit step index. | asm/19_pack_eligibility_anim.s:9311 @080e3b3e |
| 080e3c18 | REF_PRESERVE | 02029590 | gMenuState | theme_page_gmenustate_080e3c18 | Existing USER gMenuState at02029590; keep target identity/dtype and reference core except the explicitly approved source DATA addition. | asm/19_pack_eligibility_anim.s:9342 @080e3b7a |
| 080e3c1c | EQ | 02000000 | EWRAM_BASE | theme_page_ewram_base_080e3c1c | Reuse EWRAM_BASE=02000000 as the physical base of the separately encoded saved-data offset; preserve its existing USER identity and dtype. | asm/19_pack_eligibility_anim.s:9361 @080e3b9c |
| 080e3c20 | EQ | 00006c3c | GPRNG_CHALLENGE_ENTRY_OFF | theme_page_gprng_challenge_entry_off_080e3c20 | Reuse offset0x6C3C from EWRAM_BASE to four-byte challenge records; the address base here is EWRAM, not gPrng. | asm/19_pack_eligibility_anim.s:9371 @080e3bb0 |
| 080e3c24 | REF_ADD | 09e5e9cc | puzzle_challenge_record_array | theme_page_puzzle_challenge_record_array_080e3c24 | Existing USER puzzle_challenge_record_array at09e5e9cc; keep target identity/dtype and reference core except the explicitly approved source DATA addition. | asm/19_pack_eligibility_anim.s:9394 @080e3be2 |
| 080e3c28 | REF_ADD | 02023360 | gDuelSceneBase | theme_page_gduelscenebase_080e3c28 | Existing USER gDuelSceneBase at02023360; keep target identity/dtype and reference core except the explicitly approved source DATA addition. | asm/19_pack_eligibility_anim.s:9407 @080e3bfc |
| 080e3c5c | REF_ADD | 02023360 | gDuelSceneBase | theme_page_gduelscenebase_080e3c5c | Existing USER gDuelSceneBase at02023360; keep target identity/dtype and reference core except the explicitly approved source DATA addition. | asm/19_pack_eligibility_anim.s:9445 @080e3c46 |
| 080e3c80 | REF_ADD | 02023360 | gDuelSceneBase | theme_page_gduelscenebase_080e3c80 | Existing USER gDuelSceneBase at02023360; keep target identity/dtype and reference core except the explicitly approved source DATA addition. | asm/19_pack_eligibility_anim.s:9467 @080e3c70 |
| 080e3ccc | REF_ADD | 02023360 | gDuelSceneBase | theme_page_gduelscenebase_080e3ccc | Existing USER gDuelSceneBase at02023360; keep target identity/dtype and reference core except the explicitly approved source DATA addition. | asm/19_pack_eligibility_anim.s:9478 @080e3c84 |
| 080e3cd0 | REF_PRESERVE | 02029590 | gMenuState | theme_page_gmenustate_080e3cd0 | Existing USER gMenuState at02029590; keep target identity/dtype and reference core except the explicitly approved source DATA addition. | asm/19_pack_eligibility_anim.s:9503 @080e3cb0 |
| 080e3cd4 | EQ | 00006d6c | THEME_DUEL_SCORES_EWRAM_OFF | theme_page_theme_duel_scores_ewram_off_080e3cd4 | Offset0x6D6C from EWRAM_BASE to50 four-byte Theme Duel score/status records. | asm/19_pack_eligibility_anim.s:9509 @080e3cbc |
| 080e3d4c | EQ | 02000000 | EWRAM_BASE | theme_page_ewram_base_080e3d4c | Reuse EWRAM_BASE=02000000 as the physical base of the separately encoded saved-data offset; preserve its existing USER identity and dtype. | asm/19_pack_eligibility_anim.s:9524 @080e3cd8 |
| 080e3d50 | EQ | 00006d6c | THEME_DUEL_SCORES_EWRAM_OFF | theme_page_theme_duel_scores_ewram_off_080e3d50 | Offset0x6D6C from EWRAM_BASE to50 four-byte Theme Duel score/status records. | asm/19_pack_eligibility_anim.s:9531 @080e3ce6 |
| 080e3d54 | REF_PRESERVE | 02029590 | gMenuState | theme_page_gmenustate_080e3d54 | Existing USER gMenuState at02029590; keep target identity/dtype and reference core except the explicitly approved source DATA addition. | asm/19_pack_eligibility_anim.s:9552 @080e3d0c |
| 080e3d58 | EQ | fffffc3f | CHALLENGE_LIST_MODE_CLEAR_MASK | theme_page_challenge_list_mode_clear_mask_080e3d58 | Clear bits9:6 of the gMenuState+2A halfword while retaining all other bits. | asm/19_pack_eligibility_anim.s:9560 @080e3d1c |
| 080e3d5c | REF_PRESERVE | 03000040 | gPrng | theme_page_gprng_080e3d5c | Existing USER gPrng at03000040; keep target identity/dtype and reference core except the explicitly approved source DATA addition. | asm/19_pack_eligibility_anim.s:9564 @080e3d24 |
| 080e3d60 | EQ | ffc03fff | CHALLENGE_PAGE_STEP_CLEAR_MASK | theme_page_challenge_page_step_clear_mask_080e3d60 | Clear bits21:14 of the gPrng+200 page-state word before replacing its eight-bit step index. | asm/19_pack_eligibility_anim.s:9575 @080e3d3a |
| 080e3da0 | REF_PRESERVE | 02029590 | gMenuState | theme_page_gmenustate_080e3da0 | Existing USER gMenuState at02029590; keep target identity/dtype and reference core except the explicitly approved source DATA addition. | asm/19_pack_eligibility_anim.s:9596 @080e3d64 |
| 080e3da4 | REF_PRESERVE | 03000040 | gPrng | theme_page_gprng_080e3da4 | Existing USER gPrng at03000040; keep target identity/dtype and reference core except the explicitly approved source DATA addition. | asm/19_pack_eligibility_anim.s:9614 @080e3d88 |
| 080e3da8 | EQ | ffc03fff | CHALLENGE_PAGE_STEP_CLEAR_MASK | theme_page_challenge_page_step_clear_mask_080e3da8 | Clear bits21:14 of the gPrng+200 page-state word before replacing its eight-bit step index. | asm/19_pack_eligibility_anim.s:9619 @080e3d92 |
| 080e3ddc | REF_ADD | 02000006 | player_card_inventory_base | card_stock_player_card_inventory_base_080e3ddc | Existing USER player_card_inventory_base at02000006; keep target identity/dtype and reference core except the explicitly approved source DATA addition. | asm/19_pack_eligibility_anim.s:9658 @080e3dc8 |
| 080e3e24 | EQ | 02000000 | EWRAM_BASE | challenge_counter_ewram_base_080e3e24 | Reuse EWRAM_BASE=02000000 as the physical base of the separately encoded saved-data offset; preserve its existing USER identity and dtype. | asm/19_pack_eligibility_anim.s:9693 @080e3dee |
| 080e3e28 | EQ | 00006e60 | GWINS_BASE_OFFSET | challenge_counter_gwins_base_offset_080e3e28 | Offset0x6E60 from EWRAM_BASE to27 four-byte packed CPU duel-result records. | asm/19_pack_eligibility_anim.s:9696 @080e3df2 |
| 080e3e2c | EQ | 00006e62 | GWINS_BASE_OFF_2 | challenge_counter_gwins_base_off_2_080e3e2c | Offset0x6E62 from EWRAM_BASE to the upper halfword of each packed duel-result record. | asm/19_pack_eligibility_anim.s:9708 @080e3e0a |
| 080e3e6c | EQ | 02000000 | EWRAM_BASE | challenge_status_ewram_base_080e3e6c | Reuse EWRAM_BASE=02000000 as the physical base of the separately encoded saved-data offset; preserve its existing USER identity and dtype. | asm/19_pack_eligibility_anim.s:9751 @080e3e44 |
| 080e3e70 | EQ | 00006c3c | GPRNG_CHALLENGE_ENTRY_OFF | challenge_status_gprng_challenge_entry_off_080e3e70 | Reuse offset0x6C3C from EWRAM_BASE to four-byte challenge records; the address base here is EWRAM, not gPrng. | asm/19_pack_eligibility_anim.s:9753 @080e3e48 |
| 080e3ea4 | EQ | 02000000 | EWRAM_BASE | card_requirement_ewram_base_080e3ea4 | Reuse EWRAM_BASE=02000000 as the physical base of the separately encoded saved-data offset; preserve its existing USER identity and dtype. | asm/19_pack_eligibility_anim.s:9799 @080e3e7c |
| 080e3ea8 | EQ | 00006c2c | GSETTINGS_OFFSET | card_requirement_gsettings_offset_080e3ea8 | Offset0x6C2C from EWRAM_BASE to gSettings; low3 bits select language. | asm/19_pack_eligibility_anim.s:9800 @080e3e7e |
| 080e3eac | REF_ADD | 09dc0094 | card_requirement_message_jp | card_requirement_card_requirement_message_jp_080e3eac | Japanese required-card-in-Deck format base; preserve the separate Spanish offset. | asm/19_pack_eligibility_anim.s:9813 @080e3e98 |
| 080e3eb0 | EQ | 0003ab4e | CARD_REQUIREMENT_ES_FROM_JP_OFF | card_requirement_card_requirement_es_from_jp_off_080e3eb0 | Spanish required-card message offset from its Japanese template base; preserve the separate base-plus-offset computation. | asm/19_pack_eligibility_anim.s:9816 @080e3e9e |
| 080e3eb8 | REF_ADD | 09def018 | card_requirement_message_it | card_requirement_card_requirement_message_it_080e3eb8 | Italian required-card-in-Deck format. | asm/19_pack_eligibility_anim.s:9828 @080e3eb4 |
| 080e3ec0 | REF_ADD | 09de2b74 | card_requirement_message_fr | card_requirement_card_requirement_message_fr_080e3ec0 | French required-card-in-Deck format. | asm/19_pack_eligibility_anim.s:9833 @080e3ebc |
| 080e3ec8 | REF_ADD | 09dd6804 | card_requirement_message_de | card_requirement_card_requirement_message_de_080e3ec8 | German required-card-in-Deck format. | asm/19_pack_eligibility_anim.s:9838 @080e3ec4 |
| 080e3ee4 | REF_ADD | 09dcae7a | card_requirement_message_en | card_requirement_card_requirement_message_en_080e3ee4 | English format: "%s" is required in your Deck. | asm/19_pack_eligibility_anim.s:9843 @080e3ecc |

## 函数命名与R5完整PLATE

8项改名，9owned+10external=19PLATE。ABI/return/parameters/signature source/body/context/namespace保持；prototype仅同步批准Function名称token。以下PLATE和197EOL均ASCII且各<=500字符。

### 080e3258 get_duel_puzzle_count -> get_theme_duel_count

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:8149-8150;9061-9117

```text
Return50, the fixed record count used by the Theme Duel page and its ID lookup. No parameters or writes.
```

### 080e325c find_puzzle_slot_by_id -> find_theme_duel_slot_by_id

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:8154-8180

```text
Search50 Theme Duel records at puzzle_challenge_record_array with12-byte stride. Compare each row first u16 with the full incoming r0; return its zero-based slot or-1. Preserve the existing shared table USER identity.
```

### 080e328c check_duel_puzzle_unlock_condition_by_index -> check_theme_duel_rule_unlock_condition

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:8202-8272;8273-8928;asm/21_font_title_scene.s:770-789

```text
Check a Theme Duel unlock rule using the record first u16 key. Subtract0x2711 with32-bit arithmetic; return0 if the unsigned result exceeds0x33, otherwise dispatch one of52 even MOV-PC entries. Test card stock and the selected save-record thresholds. Return1 for a satisfied condition or0. The record subtype at+8 is separate; input is not narrowed here.
```

### 080e386c apply_duel_puzzle_unlock_by_id -> update_theme_duel_unlock_by_index

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:8945-9023

```text
For incoming Theme Duel slot r0, inspect low2 status at gDuelPuzzleProgress+4*(slot+76). If zero, check the row first u16 rule key and set status3 on success. New subtype4 records become3; the subtype7 branch constructs0x0034BB13 from0xE0FC and status3. Return the final low2 status. Other statuses bypass this initialization.
```

### 080e3904 enter_theme_duel_page -> tick_theme_duel_page

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:9027-9639;data/main-menu.s:64-67;tools/rom-export/export_main_menu.py:61,78

```text
Tick the Theme Duel page using gPrng+200 bits21:14 and eight even MOV-PC cases. Initialize the localized title,50 records and the per-slot unlock callback; run shared selection/display/fade transitions. Launch the selected scene callback, update its saved result/value and return through the shared page flow. Return0 while active; terminal/default forwards tick_pack_fadein.
```

### 080e3db8 check_card_in_stock_by_icid -> check_card_in_stock_by_icid

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:9651-9675

```text
Zero-extend incoming internal card ID to16bits and convert it to card ID. Zero-extend that result, read the byte at player_card_inventory_base+2*card_id and test low4 bits. Return1 if nonzero, otherwise0. Preserve the existing Function name and ABI.
```

### 080e3de8 count_duel_puzzle_victories -> sum_duelist_result_counters

Scope: owned; confidence: med; evidence: asm/19_pack_eligibility_anim.s:9690-9727

```text
Sum packed counters from27 four-byte records at EWRAM+6E60. Always add each word low12 bits. When incoming r0 equals0 also add bits12:21 and22:31; otherwise add only low12. Return the accumulated sum. No win/loss/draw meaning or Expert/Standard category is assigned to these fields.
```

### 080e3e30 count_cleared_puzzle_stages -> count_cleared_challenge_records

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:9740-9778

```text
Count records whose low2 status bits equal1 at gDuelPuzzleProgress+4*start_index, advancing4 bytes per record for incoming count. Return0 when the signed count is nonpositive. Status3 is not counted; this is an equality test, not a general bit0 test. Preserve input widths, Native ABI and body.
```

### 080e3e74 format_card_name_to_buf -> format_required_card_message_to_buf

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:9795-9856

```text
If destination r0 is null, leave it untouched. Otherwise obtain the card name for internal card ID r1 and expand the localized required-card-in-Deck message into the destination. gSettings low3 bits select the template: modes1..4 use direct localized addresses, mode5 adds the Spanish offset to the base template, and other values use the base template.
```

### 0801f3e8 find_deck_record_index_by_key -> find_deck_record_index_by_key

Scope: external_R5_only; confidence: high; evidence: Actual complete Function in current743 explicit catalog; corresponding current ASM definition and call sites

```text
Search deck_record_table using32-byte stride and compare each first u16 with incoming r0. Test indices0..120 inclusive; return the first matching index or-1. Used by tick_limited_duel_page, tick_duel_puzzle_page, tick_theme_duel_page and card-tile upload callers. This function does not truncate the incoming key.
```

### 0801fec0 run_duel_puzzle_scene_state_machine -> run_duel_puzzle_scene_state_machine

Scope: external_R5_only; confidence: high; evidence: Actual complete Function in current743 explicit catalog; corresponding current ASM definition and call sites

```text
Tick nine scene steps selected from gPrng+202 bits13:6. Initialize the puzzle deck and duel field, run fade/main-duel/display steps, call count_cleared_challenge_records, update DP and call save helpers. Shared exits return0 or0x100. Preserve the existing scene Function name, Native ABI and body.
```

### 080e17bc check_expert_challenge_unlock_condition -> check_expert_challenge_unlock_condition

Scope: external_R5_only; confidence: high; evidence: Actual complete Function in current743 explicit catalog; corresponding current ASM definition and call sites

```text
Map external ID r0 with find_expert_challenge_slot_by_id; return0 if the result is outside0..34. Slots0..9 return1. Slots10..19 require sum_duelist_result_counters(0)>4,9,...,49; slots20..34 require it>59,69,...,199. Comparisons are signed and strictly greater. Return1 when the selected threshold is met, otherwise0.
```

### 080e7294 init_pack_scene_card_list_fields -> init_pack_scene_card_list_fields

Scope: external_R5_only; confidence: high; evidence: Actual complete Function in current743 explicit catalog; corresponding current ASM definition and call sites

```text
Store r0/r1/r2 in gMenuState+14/+18/+1C, the fifth argument byte in+31 and the sixth argument callback in+20. Preserve bit0 of+24; for each index below r3, call the callback if nonnull and record the last passing index as(index+1)<<1 while retaining bit0. Used by tick_limited_duel_page, tick_duel_puzzle_page and tick_theme_duel_page.
```

### 080e7370 init_pack_scene_display -> init_pack_scene_display

Scope: external_R5_only; confidence: high; evidence: Actual complete Function in current743 explicit catalog; corresponding current ASM definition and call sites

```text
On the first call, set gMenuState+24 bit0, call init_scene_pack_hardware_regs and init_pack_card_list_vram_and_sprites, then return0. Later calls OR0x1F00 into DISPCNT and return tick_blend_step_by_delta(4). Shared by tick_limited_duel_page, tick_duel_puzzle_page and tick_theme_duel_page.
```

### 080e73b4 tick_duel_card_select_page -> tick_duel_card_select_page

Scope: external_R5_only; confidence: high; evidence: Actual complete Function in current743 explicit catalog; corresponding current ASM definition and call sites

```text
Tick the shared challenge-card selector called by tick_limited_duel_page, tick_duel_puzzle_page and tick_theme_duel_page. Poll the cursor or advance an active scroll; invoke the registered selection callback before evaluating/displaying the chosen record. gMenuState+2E controls the animation substate. Return0 while waiting,1 for accepted selection or2 for leaving.
```

### 080f4564 rebuild_all_challenge_unlock_flags -> rebuild_all_challenge_unlock_flags

Scope: external_R5_only; confidence: high; evidence: Actual complete Function in current743 explicit catalog; corresponding current ASM definition and call sites

```text
Clear504 bytes from gDuelPuzzleProgress and rebuild Expert, Limited and Theme groups using their count functions and rule checks. Passing records receive low2 status3 and the prescribed packed seed. Theme rules read row+0; row+8 is subtype: new subtype4 records become3, while the subtype7 branch constructs0x0034BB13. The current50 Theme records contain no subtype7. Preserve the existing Function name and ABI.
```

### 080f8f1c accrue_money_with_cap -> accrue_money_with_cap

Scope: external_R5_only; confidence: high; evidence: Actual complete Function in current743 explicit catalog; corresponding current ASM definition and call sites

```text
Add incoming r0 to saved DP at EWRAM+6C38 using32-bit arithmetic. Write the sum when it is at most99999998; otherwise write99999999. Always call init_puzzle_wram_and_checksum afterward. Used by duel-reward paths including tick_theme_duel_page. Preserve the existing Function name and native return behavior.
```

### 080f9944 compute_player_rank_from_records -> compute_player_rank_from_records

Scope: external_R5_only; confidence: high; evidence: Actual complete Function in current743 explicit catalog; corresponding current ASM definition and call sites

```text
Compute player rank0..11. Count completion records in the caller-supplied save base at group offsets0,35 and76 using Expert, Limited and Theme counts; form the integer completion percentage. Read the separate u16 at EWRAM+6E34. Test completion/percentage/extra-record thresholds, then use sum_duelist_result_counters(1) thresholds for lower ranks. Preserve the existing Function name and native ABI.
```

### 080f9c88 init_puzzle_wram_then_copy -> init_puzzle_wram_then_copy

Scope: external_R5_only; confidence: high; evidence: Actual complete Function in current743 explicit catalog; corresponding current ASM definition and call sites

```text
Call init_puzzle_wram_and_checksum, then copy_with_waitcnt_and_verify_loop with source02000000, destination0E000000 and byte count0x6ED0. Used by tick_duel_puzzle_page, tick_limited_duel_page and tick_theme_duel_page. Preserve its existing save-memory transfer and return behavior.
```

## 完整显示闭包与保护

E386D现有DEFAULT同ID派生名同步update_theme_duel_unlock_by_index+1；其它7odd无primary且不创建。完整84822公开目录中仅143被替换DEFAULT/8Function/此1派生名变化。预期static40527/dynamic44300/total84827，Function5416。148新USER实际ID晚绑定，互异且与旧ID集不交，不要求连续或最大值上界。
Typed拓扑2700保持，7条源primary显示投影；incoming29654->29677。E1整个实际对象保持；模块17/18四字段及Function保护保持。
BL@0801FC74实际FunctionContaining=None，不能凭前置1F444源label伪造owner。完整ST/Props已有，仅同步调用目标名，不创建Function。

## Source/C5/R8

62处是已有ANALYSIS标签表达式意图（60case+2base），无新标签/generic alias；不等于62归一化项，不预加继承183。Root原Word AST决定NativeExact与有限表达式投影。继承500pin/183ANA/CAMP2/OPP1、544gaps/2joins、148manualWORD/76HWORD保持。
Registry19tuple=9REPLACE+10APPEND，2153->2163；两CSV/TXT各8name-only；GNU4numeric+11address。menu producer/consumer各1token，09e5ecf8值080e3905及Thumb+1保持，无compat alias。assets仅data/main-menu.s批准文本hash投影，其他18199path/size/hash保持，不force-add忽略文件。Source360+canonical3=363。
全25模块197槽之外新增标签/Fn even/odd同值WORD传播目录0；历史SourceOnly10不扩Native七roles。Root已解码查看50张BG预览，不沿旧Sprite/OBJ名字命名，不推具体卡身份或运行画面。

## §5.1与历史

本段无新增§5.1，17zero保持。positive-reference backlog1与R5-F18-PASSWORD-ENTRY-DDDD4-01 OPEN分别继承。

## 证据绑定

- C5: output/refine-run-20261130-f19/f19-seg5-C5-constants-and-card-remap-partial-v1.json (1989219 B, SHA256 8853fbca2012aef7bd9a7e73f481124e5aa3cff5e88f1fe055d118599b77eb34)
- DB15_baseline: output/refine-run-20261130-f19/root-seg5-db-backup-v1.json (2982 B, SHA256 a4837c62f6854a3657ff8cc1b5a20a6afd647d6dbd4f477e8ec148056c8096b4)
- R8-decode: output/refine-run-20261130-f19/root-f19-seg5-R8-theme-BG-decode-v1.json (28558 B, SHA256 d77e8910db798c2b5c2f8ea85fe9143c9d7800c9ad463e520257724a0c5fe757)
- R8-visual: output/refine-run-20261130-f19/root-f19-seg5-R8-theme-BG-visual-inspection-v1.json (1326 B, SHA256 15974a8206dfd82f5ad3b16af7a53069a956fd486add8fa54638576101e14eee)
- ROM: roms/2343.gba (33554432 B, SHA256 f405c620da05a817a5d63f45a4707b914260fb5802fe519b1e31bf050ba8f524)
- actual_E1: output/refine-run-20261130-f19/root-f19-seg5-full-E1-before-v1.json (1556 B, SHA256 ed786d749be2d0ae193b74fa5608cb5274dafa978782ad2c537541d8b70f77bf)
- actual_Tiny: output/refine-run-20261130-f19/root-f19-seg5-full-Tiny-before-v1.json (33752023 B, SHA256 3247c5a8f9eaec886bfe3994250f45fefbfaf73c9b2ac2b9eb3610c61b2f84ce)
- actual_global: output/refine-run-20261130-f19/root-f19-seg5-full-global-named-before-v1.json (50329212 B, SHA256 a4c126a90196c622407b323985fb0a1692881b5ee7509eac3a5d3bd05628ce55)
- actual_native: output/refine-run-20261130-f19/root-f19-seg5-full-native-before-v1.json (154254423 B, SHA256 af284e4bfe5527f9a329eb4b0f617adab1b01fe15431ef18fd5eea5adc548894)
- actual_properties: output/refine-run-20261130-f19/root-f19-seg5-full-properties-before-v1.json (37260871 B, SHA256 0211bda17dfac26cd5ee84a8a6221f10bc34a642a476acb413e32376aa4e3d7a)
- before: output/refine-run-20261130-f19/root-f19-seg5-full-before-manifest-v1.json (143625 B, SHA256 c6fc1267380d603cee506402959d572a00cfd25e02dd1fed12030b07242b033b)
- functions: output/refine-run-20261130-f19/f19-seg5-functions-plates-R7-blueprint-v3.json (41927 B, SHA256 b54314f6ed6fb80816bdaeae4daab53d8f4b068ce6bc3569e0ce53a992fb2c44)
- inherited: output/refine-run-20261130-f19/f19-seg5-inherited-source-vectors-final-v1.json (1215480 B, SHA256 ca5221cd73c26d65d697a0098ae7b203a994a404c9c623a1f50935c86689181c)
- inherited-review: output/refine-run-20261130-f19/f19-seg5-inherited-source-vectors-review-v1.json (8260 B, SHA256 dd1e490dc6096e3a5a47df8ebaff19ebeb27fc798190293ea6062344fd431d25)
- initial: output/refine-run-20261130-f19/f19-seg5-initial-static-mapping-partial-v1.json (335451 B, SHA256 2ef83477f1c6eee7a382564dafe91191313a8fc8fe77ca85100b0bec38796078)
- name-closure: output/refine-run-20261130-f19/f19-seg5-global-name-and-comment-closure-planning-v1.json (21409 B, SHA256 93896c5e88c18a66c154caefe8c899fc43523e960d32ade2d5e3ebb4b7cf11c9)
- scope: output/refine-run-20261130-f19/f19-seg5-complete-extra-scope-request-candidate-v2.json (583602 B, SHA256 f44c1aa3ca753e85d3645af09f62e09647ecb441a3d08601b7ef6de40a2e2b96)
- scope-review: output/refine-run-20261130-f19/f19-seg5-readonly-scope-review-v1.json (15745 B, SHA256 6cea53d0bd538452b1d07d32b4017319218e867826299f8c1abda59a432b3539)
- source-baseline: output/refine-run-20261130-f19/root-source-baseline-f19seg5.json (90631 B, SHA256 eaf40dc76f14e5899a85d35426d5c0127ae19e9b4e03dfc853e73399fabb0c94)
- source-planning: output/refine-run-20261130-f19/f19-seg5-source-lexical-intents-v1.json (34871 B, SHA256 613385bff07a3f2a172ec0bf8098cb16738078bed1ea80cd7d6332230f1a6af4)
- source_baseline: output/refine-run-20261130-f19/root-source-baseline-f19seg5.json (90631 B, SHA256 eaf40dc76f14e5899a85d35426d5c0127ae19e9b4e03dfc853e73399fabb0c94)
- token-survey: output/refine-run-20261130-f19/f19-seg5-all25-source-token-survey-candidate-v1.json (81150 B, SHA256 7ee5bd4f959198127d60a70f930c533adf4f7c20baf45b3a360861c0b07a7819)
- words: output/refine-run-20261130-f19/f19-seg5-word-action-blueprint-v2.json (507146 B, SHA256 831c4138ad184192115696acaf7e2b826807504db81c1da8458dbf06941cff27)
- zero-proof: output/refine-run-20261130-f19/f19-seg5-structured-zero-refscan-partial-v1.json (31177 B, SHA256 425eb577aafe52c5bc61d50ad783c4ec5a4fe7ae92fde445c93f7b083c492aac)

## 求助

none；独审前不授模型/Native/Source/保存。
