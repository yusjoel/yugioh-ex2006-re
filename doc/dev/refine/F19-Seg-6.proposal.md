# Refine Proposal: F19-Seg-6 [080e3ee8..080e51d8)

当前仅语义提案，未授模型、Native、保存或Source执行。日期由Root调用参数注入。

## 段测绘

25个既有Function；源码219WORD，其中080e4184的4B是可达Thumb双指令，普通数据槽218。218数据源均实际singleton DEFAULT，规划USER；目标EWRAM_BASE/card_stats_table保持。
无ROM_INCBIN/.byte。27个既有zero共54B完整保持，不新增§5.1。

- 080e3ee8 eval_pack_card_eligibility_by_ruleset_id -> check_deck_rule_eligibility (high)
- 080e40c2 fail_pack_eligibility -> return_deck_rule_failure (high)
- 080e47d0 check_pack_card_eligibility_by_atk -> require_deck_attack_below_1500 (high)
- 080e4874 enforce_pack_cand_lists_atk_min_1500 -> require_deck_defense_at_least_1500 (high)
- 080e4930 enforce_pack_cand_list_a_summon_restriction_0 -> reject_deck_list_a_flip_effect_cards (high)
- 080e4984 enforce_pack_cand_lists_field8_not_normal -> reject_deck_effect_monster_subtypes (high)
- 080e4a1c enforce_pack_cand_list_a_field8_not_0xd -> reject_deck_list_a_spells (high)
- 080e4a6c enforce_pack_cand_list_a_field8_not_0xe -> reject_deck_list_a_traps (high)
- 080e4abc enforce_pack_cand_list_a_count_min_80 -> require_deck_list_a_at_least_80_cards (high)
- 080e4ad8 enforce_pack_cand_list_a_count_max_20 -> require_deck_list_a_at_most_20_cards (high)
- 080e4af4 enforce_pack_cand_list_a_field8_is_6 -> require_deck_list_a_toon_monsters (high)
- 080e4b30 enforce_pack_cand_list_b_empty -> require_empty_deck_list_b (high)
- 080e4b50 enforce_pack_cand_list_a_field8_is_7 -> require_deck_list_a_spirit_monsters (high)
- 080e4bbc enforce_pack_cand_list_a_effect_type_b -> require_deck_list_a_lv_monsters (high)
- 080e4c28 enforce_pack_cand_lists_normal_summon_type -> require_deck_elemental_hero_monsters (high)
- 080e4cd0 enforce_pack_cand_list_a_field6_is_1 -> require_deck_list_a_dragon_monsters (high)
- 080e4d0c enforce_pack_cand_list_b_field6_is_1 -> require_deck_list_b_dragon_monsters (high)
- 080e4d68 enforce_pack_cand_lists_field6_is_0xf -> require_deck_warrior_monsters (high)
- 080e4e10 enforce_pack_cand_lists_field6_is_0x12 -> require_deck_spellcaster_monsters (high)
- 080e4eb4 enforce_pack_cand_lists_field6_is_0x11 -> require_deck_fairy_monsters (high)
- 080e4f58 enforce_pack_cand_list_a_field6_is_2 -> require_deck_list_a_zombie_monsters (high)
- 080e4f94 enforce_pack_cand_list_b_field6_is_2 -> require_deck_list_b_zombie_monsters (high)
- 080e4fec enforce_pack_cand_lists_field7_is_1 -> require_deck_light_monsters (high)
- 080e5090 enforce_pack_cand_lists_field7_is_2 -> require_deck_dark_monsters (high)
- 080e5134 enforce_pack_cand_lists_field7_is_6 -> require_deck_wind_monsters (high)

## 数据块分类与R4

080e4184..4188原/dword4且primaryNone，4182真实fallthrough和E3EE8原body已闭合。独立Pseudo解出cmp r5,r1及blt080e418c；pcode_observed=False。R4只清4B数据、保TMode、在精确mask中解两head；不重解码4188/418C。
4188既有UNCONDITIONAL_CALL/NONE/fallthrough418C；418C既有CALL_TERMINATOR/CALL_RETURN/fallthroughNone。完整Props/refs及Function body/ABI/override/noReturn保持，只允许批准名称显示投影。
Factory候选不是已有Symbol或实际B1；SDK只作规则证据，不复制scratch Symbol/Function DTO、ID、namespace或flags。418C正常LAB由独立规则建模并保持，不新增USER或Function。
Root先独立生成并审五树B1/B2；实际R4后durable capture及全B1 typed比较通过，才按绑定B1对象执行ordinary。trial POST不作B1或before oracle。

| 块 | raw/Thumb1和flow | 分类 | 动作 |
|---|---|---|---|
| 080e4184..4188 4B | 4182 fallthrough/原Function body/Pseudo两head | R4 code | clear DWORD4 + bounded Thumb2heads |
| 27 structured zero /54B | 每byte全ROM raw/OR1=0、25模块直入0、当前未定义且unowned | 原padding | wholeKEEP/不新增§5.1 |

## R1/R3完整逐槽目录

197EQ全部新增slot绑定，79名称=57当前Native复用+22实际字典不存在。21既有/pointer DEFAULT DATA核心保持；新增DATA引用0、普通新类型0。218源USER，新增target USER0。R4自动效应单列，不混普通计数。

| slot | kind | ROM | constant/target | slot label | EOL ASCII | consumer |
|---|---|---|---|---|---|---|
| 080e3f48 | EQ | 00004e28 | DECK_RULE_KEY_20008 | deck_rule_key_20008_080e3f48 | Rule-key comparison anchor 20008; evaluator uses low16 of input. Not a card ID. | asm/19_pack_eligibility_anim.s:9821 @080e3ef8 |
| 080e3f4c | EQ | 00002739 | DECK_RULE_KEY_10041 | deck_rule_key_10041_080e3f4c | Rule-key comparison anchor 10041; evaluator uses low16 of input. Not a card ID. | asm/19_pack_eligibility_anim.s:9831 @080e3f0a |
| 080e3f50 | EQ | 00000fb7 | RIGHT_LEG_FORBIDDEN_ONE_CID | deck_rule_right_leg_forbidden_one_cid_080e3f50 | Required card ID RIGHT_LEG_FORBIDDEN_ONE_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:9862 @080e3f42 |
| 080e3f60 | EQ | 0000272c | DECK_RULE_KEY_10028 | deck_rule_key_10028_080e3f60 | Rule-key comparison anchor 10028; evaluator uses low16 of input. Not a card ID. | asm/19_pack_eligibility_anim.s:9872 @080e3f54 |
| 080e3f7c | EQ | 00002734 | DECK_RULE_KEY_10036 | deck_rule_key_10036_080e3f7c | Rule-key comparison anchor 10036; evaluator uses low16 of input. Not a card ID. | asm/19_pack_eligibility_anim.s:9881 @080e3f64 |
| 080e3fa4 | EQ | 00002736 | DECK_RULE_KEY_10038 | deck_rule_key_10038_080e3fa4 | Rule-key comparison anchor 10038; evaluator uses low16 of input. Not a card ID. | asm/19_pack_eligibility_anim.s:9897 @080e3f80 |
| 080e3fd8 | EQ | 00002743 | DECK_RULE_KEY_10051 | deck_rule_key_10051_080e3fd8 | Rule-key comparison anchor 10051; evaluator uses low16 of input. Not a card ID. | asm/19_pack_eligibility_anim.s:9921 @080e3fa8 |
| 080e4020 | EQ | 00004e22 | DECK_RULE_KEY_20002 | deck_rule_key_20002_080e4020 | Rule-key comparison anchor 20002; evaluator uses low16 of input. Not a card ID. | asm/19_pack_eligibility_anim.s:9972 @080e4000 |
| 080e4050 | EQ | 00004e24 | DECK_RULE_KEY_20004 | deck_rule_key_20004_080e4050 | Rule-key comparison anchor 20004; evaluator uses low16 of input. Not a card ID. | asm/19_pack_eligibility_anim.s:9993 @080e4024 |
| 080e409c | EQ | 00004e39 | DECK_RULE_KEY_20025 | deck_rule_key_20025_080e409c | Rule-key comparison anchor 20025; evaluator uses low16 of input. Not a card ID. | asm/19_pack_eligibility_anim.s:10017 @080e4054 |
| 080e40c8 | EQ | 00004e2e | DECK_RULE_KEY_20014 | deck_rule_key_20014_080e40c8 | Rule-key comparison anchor 20014; evaluator uses low16 of input. Not a card ID. | asm/19_pack_eligibility_anim.s:10055 @080e40a0 |
| 080e40cc | EQ | 02000000 | EWRAM_BASE | deck_rule_ewram_base_080e40cc | EWRAM origin; add the separate deck-list count or array offset used by this consumer. | asm/19_pack_eligibility_anim.s:10064 @080e40b2 |
| 080e40d0 | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_080e40d0 | Byte count at EWRAM+0x1150; this is an address offset, not a card ID. | asm/19_pack_eligibility_anim.s:10065 @080e40b4 |
| 080e410c | EQ | 00004e35 | DECK_RULE_KEY_20021 | deck_rule_key_20021_080e410c | Rule-key comparison anchor 20021; evaluator uses low16 of input. Not a card ID. | asm/19_pack_eligibility_anim.s:10086 @080e40d4 |
| 080e4110 | EQ | 02000000 | EWRAM_BASE | deck_rule_ewram_base_080e4110 | EWRAM origin; add the separate deck-list count or array offset used by this consumer. | asm/19_pack_eligibility_anim.s:10103 @080e40f6 |
| 080e4114 | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_080e4114 | Byte count at EWRAM+0x1150; this is an address offset, not a card ID. | asm/19_pack_eligibility_anim.s:10104 @080e40f8 |
| 080e4140 | EQ | 00004e37 | DECK_RULE_KEY_20023 | deck_rule_key_20023_080e4140 | Rule-key comparison anchor 20023; evaluator uses low16 of input. Not a card ID. | asm/19_pack_eligibility_anim.s:10120 @080e4118 |
| 080e4144 | EQ | 02000000 | EWRAM_BASE | deck_rule_ewram_base_080e4144 | EWRAM origin; add the separate deck-list count or array offset used by this consumer. | asm/19_pack_eligibility_anim.s:10130 @080e412c |
| 080e4148 | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_080e4148 | Byte count at EWRAM+0x1150; this is an address offset, not a card ID. | asm/19_pack_eligibility_anim.s:10131 @080e412e |
| 080e4190 | EQ | 00004e41 | DECK_RULE_KEY_20033 | deck_rule_key_20033_080e4190 | Rule-key comparison anchor 20033; evaluator uses low16 of input. Not a card ID. | asm/19_pack_eligibility_anim.s:10146 @080e414c |
| 080e4194 | EQ | 02000000 | EWRAM_BASE | deck_rule_ewram_base_080e4194 | EWRAM origin; add the separate deck-list count or array offset used by this consumer. | asm/19_pack_eligibility_anim.s:10170 @080e417c |
| 080e4198 | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_080e4198 | Byte count at EWRAM+0x1150; this is an address offset, not a card ID. | asm/19_pack_eligibility_anim.s:10171 @080e417e |
| 080e41c4 | EQ | 00004e3f | DECK_RULE_KEY_20031 | deck_rule_key_20031_080e41c4 | Rule-key comparison anchor 20031; evaluator uses low16 of input. Not a card ID. | asm/19_pack_eligibility_anim.s:10184 @080e419c |
| 080e41c8 | EQ | 02000000 | EWRAM_BASE | deck_rule_ewram_base_080e41c8 | EWRAM origin; add the separate deck-list count or array offset used by this consumer. | asm/19_pack_eligibility_anim.s:10194 @080e41b0 |
| 080e41cc | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_080e41cc | Byte count at EWRAM+0x1150; this is an address offset, not a card ID. | asm/19_pack_eligibility_anim.s:10195 @080e41b2 |
| 080e4208 | EQ | 00004e45 | DECK_RULE_KEY_20037 | deck_rule_key_20037_080e4208 | Rule-key comparison anchor 20037; evaluator uses low16 of input. Not a card ID. | asm/19_pack_eligibility_anim.s:10210 @080e41d0 |
| 080e420c | EQ | 02000000 | EWRAM_BASE | deck_rule_ewram_base_080e420c | EWRAM origin; add the separate deck-list count or array offset used by this consumer. | asm/19_pack_eligibility_anim.s:10227 @080e41f2 |
| 080e4210 | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_080e4210 | Byte count at EWRAM+0x1150; this is an address offset, not a card ID. | asm/19_pack_eligibility_anim.s:10228 @080e41f4 |
| 080e4240 | EQ | 00004e47 | DECK_RULE_KEY_20039 | deck_rule_key_20039_080e4240 | Rule-key comparison anchor 20039; evaluator uses low16 of input. Not a card ID. | asm/19_pack_eligibility_anim.s:10244 @080e4214 |
| 080e4260 | EQ | 00000fbb | EXODIA_THE_FORBIDDEN_ONE_CID | deck_rule_exodia_the_forbidden_one_cid_080e4260 | Required card ID EXODIA_THE_FORBIDDEN_ONE_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10275 @080e4254 |
| 080e42b8 | EQ | 00001468 | DESTINY_BOARD_CID | deck_rule_destiny_board_cid_080e42b8 | Required card ID DESTINY_BOARD_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10283 @080e4264 |
| 080e42bc | EQ | 00001497 | SPIRIT_MESSAGE_I_CID | deck_rule_spirit_message_i_cid_080e42bc | Required card ID SPIRIT_MESSAGE_I_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10290 @080e4274 |
| 080e42c0 | EQ | 00001498 | SPIRIT_MESSAGE_N_CID | deck_rule_spirit_message_n_cid_080e42c0 | Required card ID SPIRIT_MESSAGE_N_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10297 @080e4284 |
| 080e42c4 | EQ | 00001499 | SPIRIT_MESSAGE_A_CID | deck_rule_spirit_message_a_cid_080e42c4 | Required card ID SPIRIT_MESSAGE_A_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10304 @080e4294 |
| 080e42c8 | EQ | 0000149a | SPIRIT_MESSAGE_L_CID | deck_rule_spirit_message_l_cid_080e42c8 | Required card ID SPIRIT_MESSAGE_L_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10311 @080e42a4 |
| 080e42d0 | EQ | 0000169c | FINAL_COUNTDOWN_CID | deck_rule_final_countdown_cid_080e42d0 | Required card ID FINAL_COUNTDOWN_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10331 @080e42cc |
| 080e42d8 | EQ | 000014ff | YATA_GARASU_CID | deck_rule_yata_garasu_cid_080e42d8 | Required card ID YATA_GARASU_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10336 @080e42d4 |
| 080e4300 | EQ | 000014a5 | MAKYURA_THE_DESTRUCTOR_CID | deck_rule_makyura_the_destructor_cid_080e4300 | Required card ID MAKYURA_THE_DESTRUCTOR_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10341 @080e42dc |
| 080e4304 | EQ | 00001656 | DARK_SCORPION_CHICK_CID | deck_rule_dark_scorpion_chick_cid_080e4304 | Required card ID DARK_SCORPION_CHICK_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10348 @080e42ec |
| 080e4308 | EQ | 0000137d | CALL_OF_THE_HAUNTED_CID | deck_rule_call_of_the_haunted_cid_080e4308 | Required card ID CALL_OF_THE_HAUNTED_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10355 @080e42fc |
| 080e4310 | EQ | 000016ec | VICTORY_D_CID | deck_rule_victory_d_cid_080e4310 | Required card ID VICTORY_D_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10364 @080e430c |
| 080e438c | EQ | 000015b0 | Y_DRAGON_HEAD_CID | deck_rule_y_dragon_head_cid_080e438c | Required card ID Y_DRAGON_HEAD_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10377 @080e4326 |
| 080e4390 | EQ | 000015b3 | Z_METAL_TANK_CID | deck_rule_z_metal_tank_cid_080e4390 | Required card ID Z_METAL_TANK_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10384 @080e4336 |
| 080e4394 | EQ | 000015b4 | XYZ_DRAGON_CANNON_CID | deck_rule_xyz_dragon_cannon_cid_080e4394 | Required card ID XYZ_DRAGON_CANNON_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10391 @080e4346 |
| 080e4398 | EQ | 00001947 | V_TIGER_JET_CID | deck_rule_v_tiger_jet_cid_080e4398 | Required card ID V_TIGER_JET_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10398 @080e4356 |
| 080e439c | EQ | 0000194b | W_WING_CATAPULT_CID | deck_rule_w_wing_catapult_cid_080e439c | Required card ID W_WING_CATAPULT_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10405 @080e4366 |
| 080e43a0 | EQ | 00001953 | VW_TIGER_CATAPULT_CID | deck_rule_vw_tiger_catapult_cid_080e43a0 | Required card ID VW_TIGER_CATAPULT_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10412 @080e4376 |
| 080e43a4 | EQ | 00001954 | VWXYZ_DRAGON_CATAPULT_CANNON_CID | deck_rule_vwxyz_dragon_catapult_cannon_cid_080e43a4 | Required card ID VWXYZ_DRAGON_CATAPULT_CANNON_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10419 @080e4386 |
| 080e4410 | EQ | 000015b0 | Y_DRAGON_HEAD_CID | deck_rule_y_dragon_head_cid_080e4410 | Required card ID Y_DRAGON_HEAD_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10445 @080e43ba |
| 080e4414 | EQ | 000015b3 | Z_METAL_TANK_CID | deck_rule_z_metal_tank_cid_080e4414 | Required card ID Z_METAL_TANK_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10452 @080e43ca |
| 080e4418 | EQ | 000015b1 | XY_DRAGON_CANNON_CID | deck_rule_xy_dragon_cannon_cid_080e4418 | Required card ID XY_DRAGON_CANNON_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10459 @080e43da |
| 080e441c | EQ | 000015f9 | XZ_TANK_CANNON_CID | deck_rule_xz_tank_cannon_cid_080e441c | Required card ID XZ_TANK_CANNON_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10466 @080e43ea |
| 080e4420 | EQ | 000015fa | YZ_TANK_DRAGON_CID | deck_rule_yz_tank_dragon_cid_080e4420 | Required card ID YZ_TANK_DRAGON_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10473 @080e43fa |
| 080e4424 | EQ | 000015b4 | XYZ_DRAGON_CANNON_CID | deck_rule_xyz_dragon_cannon_cid_080e4424 | Required card ID XYZ_DRAGON_CANNON_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10480 @080e440a |
| 080e442c | EQ | 000019a3 | URIA_LORD_CID | deck_rule_uria_lord_cid_080e442c | Required card ID URIA_LORD_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10496 @080e4428 |
| 080e4434 | EQ | 000019a4 | HAMON_LORD_CID | deck_rule_hamon_lord_cid_080e4434 | Required card ID HAMON_LORD_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10501 @080e4430 |
| 080e443c | EQ | 000019a5 | RAVIEL_LORD_CID | deck_rule_raviel_lord_cid_080e443c | Required card ID RAVIEL_LORD_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10506 @080e4438 |
| 080e4474 | EQ | 00001681 | OJAMA_GREEN_CID | deck_rule_ojama_green_cid_080e4474 | Required card ID OJAMA_GREEN_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10511 @080e4440 |
| 080e4478 | EQ | 000016b3 | OJAMA_YELLOW_CID | deck_rule_ojama_yellow_cid_080e4478 | Required card ID OJAMA_YELLOW_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10518 @080e4450 |
| 080e447c | EQ | 000016b4 | OJAMA_BLACK_CID | deck_rule_ojama_black_cid_080e447c | Required card ID OJAMA_BLACK_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10525 @080e4460 |
| 080e4480 | EQ | 000016cf | OJAMA_DELTA_HURRICANE_CID | deck_rule_ojama_delta_hurricane_cid_080e4480 | Required card ID OJAMA_DELTA_HURRICANE_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10532 @080e4470 |
| 080e44b8 | EQ | 000015ca | PEOPLE_RUNNING_ABOUT_CID | deck_rule_people_running_about_cid_080e44b8 | Required card ID PEOPLE_RUNNING_ABOUT_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10543 @080e4484 |
| 080e44bc | EQ | 000015cb | OPPRESSED_PEOPLE_CID | deck_rule_oppressed_people_cid_080e44bc | Required card ID OPPRESSED_PEOPLE_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10550 @080e4494 |
| 080e44c0 | EQ | 000015cc | UNITED_RESISTANCE_CID | deck_rule_united_resistance_cid_080e44c0 | Required card ID UNITED_RESISTANCE_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10557 @080e44a4 |
| 080e44c4 | EQ | 000015ef | HUGE_REVOLUTION_CID | deck_rule_huge_revolution_cid_080e44c4 | Required card ID HUGE_REVOLUTION_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10564 @080e44b4 |
| 080e44ec | EQ | 000010bc | PETIT_MOTH_CID | deck_rule_petit_moth_cid_080e44ec | Required card ID PETIT_MOTH_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10575 @080e44c8 |
| 080e44f0 | EQ | 00000fee | COCOON_OF_EVOLUTION_CID | deck_rule_cocoon_of_evolution_cid_080e44f0 | Required card ID COCOON_OF_EVOLUTION_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10582 @080e44d8 |
| 080e44f4 | EQ | 00000fe9 | PERFECTLY_ULTIMATE_GREAT_MOTH_CID | deck_rule_perfectly_ultimate_great_moth_cid_080e44f4 | Required card ID PERFECTLY_ULTIMATE_GREAT_MOTH_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10589 @080e44e8 |
| 080e452c | EQ | 00001119 | SANGA_OF_THUNDER_CID | deck_rule_sanga_of_thunder_cid_080e452c | Required card ID SANGA_OF_THUNDER_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10598 @080e44f8 |
| 080e4530 | EQ | 0000111a | KAZEJIN_CID | deck_rule_kazejin_cid_080e4530 | Required card ID KAZEJIN_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10605 @080e4508 |
| 080e4534 | EQ | 0000111b | SUIJIN_CID | deck_rule_suijin_cid_080e4534 | Required card ID SUIJIN_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10612 @080e4518 |
| 080e4538 | EQ | 0000111c | GATE_GUARDIAN_CID | deck_rule_gate_guardian_cid_080e4538 | Required card ID GATE_GUARDIAN_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10619 @080e4528 |
| 080e4570 | EQ | 00001288 | ALPHA_MAGNET_WARRIOR_CID | deck_rule_alpha_magnet_warrior_cid_080e4570 | Required card ID ALPHA_MAGNET_WARRIOR_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10630 @080e453c |
| 080e4574 | EQ | 0000129b | BETA_MAGNET_WARRIOR_CID | deck_rule_beta_magnet_warrior_cid_080e4574 | Required card ID BETA_MAGNET_WARRIOR_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10637 @080e454c |
| 080e4578 | EQ | 000012b8 | GAMMA_MAGNET_WARRIOR_CID | deck_rule_gamma_magnet_warrior_cid_080e4578 | Required card ID GAMMA_MAGNET_WARRIOR_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10644 @080e455c |
| 080e457c | EQ | 0000138a | VALKYRION_THE_MAGNA_WARRIOR_CID | deck_rule_valkyrion_the_magna_warrior_cid_080e457c | Required card ID VALKYRION_THE_MAGNA_WARRIOR_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10651 @080e456c |
| 080e45b0 | EQ | 00000fb6 | TIME_WIZARD_CID | deck_rule_time_wizard_cid_080e45b0 | Required card ID TIME_WIZARD_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10662 @080e4580 |
| 080e45b4 | EQ | 00000fc9 | DARK_MAGICIAN_CID_0FC9 | deck_rule_dark_magician_cid_0fc9_080e45b4 | Required card ID DARK_MAGICIAN_CID_0FC9; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10669 @080e4590 |
| 080e45b8 | EQ | 0000142d | DARK_MAGICIAN_CID_142D | deck_rule_dark_magician_cid_142d_080e45b8 | Required card ID DARK_MAGICIAN_CID_142D; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10674 @080e459c |
| 080e45bc | EQ | 0000146e | DARK_SAGE_CID | deck_rule_dark_sage_cid_080e45bc | Required card ID DARK_SAGE_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10680 @080e45aa |
| 080e4614 | EQ | 000016a3 | DARK_SCORPION_COMBO_CID | deck_rule_dark_scorpion_combo_cid_080e4614 | Required card ID DARK_SCORPION_COMBO_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10692 @080e45c0 |
| 080e4618 | EQ | 00001532 | DON_ZALOOG_CID | deck_rule_don_zaloog_cid_080e4618 | Required card ID DON_ZALOOG_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10699 @080e45d0 |
| 080e461c | EQ | 0000161e | CLIFF_THE_TRAP_REMOVER_CID | deck_rule_cliff_the_trap_remover_cid_080e461c | Required card ID CLIFF_THE_TRAP_REMOVER_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10706 @080e45e0 |
| 080e4620 | EQ | 00001656 | DARK_SCORPION_CHICK_CID | deck_rule_dark_scorpion_chick_cid_080e4620 | Required card ID DARK_SCORPION_CHICK_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10713 @080e45f0 |
| 080e4624 | EQ | 00001685 | DARK_SCORPION_GORG_THE_STRONG_CID | deck_rule_dark_scorpion_gorg_the_strong_cid_080e4624 | Required card ID DARK_SCORPION_GORG_THE_STRONG_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10720 @080e4600 |
| 080e4628 | EQ | 00001686 | DARK_SCORPION_MEANAE_CID | deck_rule_dark_scorpion_meanae_cid_080e4628 | Required card ID DARK_SCORPION_MEANAE_CID; preserve its canonical CID domain. | asm/19_pack_eligibility_anim.s:10727 @080e4610 |
| 080e46a4 | EQ | 02000000 | EWRAM_BASE | deck_rule_ewram_base_080e46a4 | EWRAM origin; add the separate deck-list count or array offset used by this consumer. | asm/19_pack_eligibility_anim.s:10743 @080e462e; asm/19_pack_eligibility_anim.s:10776 @080e466a |
| 080e46a8 | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_080e46a8 | Byte count at EWRAM+0x1150; this is an address offset, not a card ID. | asm/19_pack_eligibility_anim.s:10744 @080e4630 |
| 080e46ac | REF_PRESERVE | 098169b8 | card_stats_table | deck_rule_card_stats_080e46ac | ICID-to-card-stats base; stride22, field0 card ID. Preserve existing pointer DATA core. | asm/19_pack_eligibility_anim.s:10749 @080e463a; asm/19_pack_eligibility_anim.s:10784 @080e467a |
| 080e46b0 | EQ | 00001154 | DECK_RULE_LIST_A_ICIDS_OFFSET | deck_rule_list_a_icids_offset_080e46b0 | A ICID array offset; both loops reuse A here, with A then B count. Do not substitute B array. | asm/19_pack_eligibility_anim.s:10752 @080e4640; asm/19_pack_eligibility_anim.s:10786 @080e467e |
| 080e46b4 | EQ | 00001152 | DECK_RULE_LIST_B_COUNT_OFFSET | deck_rule_list_b_count_offset_080e46b4 | Byte count at EWRAM+0x1152; same numeric value as Magician of Faith CID but a distinct offset domain. | asm/19_pack_eligibility_anim.s:10777 @080e466c |
| 080e4730 | EQ | 02000000 | EWRAM_BASE | deck_rule_ewram_base_080e4730 | EWRAM origin; add the separate deck-list count or array offset used by this consumer. | asm/19_pack_eligibility_anim.s:10818 @080e46ba; asm/19_pack_eligibility_anim.s:10850 @080e46f4 |
| 080e4734 | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_080e4734 | Byte count at EWRAM+0x1150; this is an address offset, not a card ID. | asm/19_pack_eligibility_anim.s:10819 @080e46bc |
| 080e4738 | REF_PRESERVE | 098169b8 | card_stats_table | deck_rule_card_stats_080e4738 | ICID-to-card-stats base; stride22, field0 card ID. Preserve existing pointer DATA core. | asm/19_pack_eligibility_anim.s:10824 @080e46c6; asm/19_pack_eligibility_anim.s:10858 @080e4704 |
| 080e473c | EQ | 00001154 | DECK_RULE_LIST_A_ICIDS_OFFSET | deck_rule_list_a_icids_offset_080e473c | A ICID array offset; both loops reuse A here, with A then B count. Do not substitute B array. | asm/19_pack_eligibility_anim.s:10827 @080e46cc; asm/19_pack_eligibility_anim.s:10860 @080e4708 |
| 080e4740 | EQ | 00001152 | DECK_RULE_LIST_B_COUNT_OFFSET | deck_rule_list_b_count_offset_080e4740 | Byte count at EWRAM+0x1152; same numeric value as Magician of Faith CID but a distinct offset domain. | asm/19_pack_eligibility_anim.s:10851 @080e46f6 |
| 080e47b8 | EQ | 02000000 | EWRAM_BASE | deck_rule_ewram_base_080e47b8 | EWRAM origin; add the separate deck-list count or array offset used by this consumer. | asm/19_pack_eligibility_anim.s:10893 @080e4746; asm/19_pack_eligibility_anim.s:10923 @080e477c |
| 080e47bc | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_080e47bc | Byte count at EWRAM+0x1150; this is an address offset, not a card ID. | asm/19_pack_eligibility_anim.s:10894 @080e4748 |
| 080e47c0 | REF_PRESERVE | 098169b8 | card_stats_table | deck_rule_card_stats_080e47c0 | ICID-to-card-stats base; stride22, field0 card ID. Preserve existing pointer DATA core. | asm/19_pack_eligibility_anim.s:10899 @080e4752; asm/19_pack_eligibility_anim.s:10931 @080e478c |
| 080e47c4 | EQ | 00001154 | DECK_RULE_LIST_A_ICIDS_OFFSET | deck_rule_list_a_icids_offset_080e47c4 | List-A halfword ICID array at EWRAM+0x1154; keep separate from EWRAM origin. | asm/19_pack_eligibility_anim.s:10902 @080e4758 |
| 080e47c8 | EQ | 00001152 | DECK_RULE_LIST_B_COUNT_OFFSET | deck_rule_list_b_count_offset_080e47c8 | Byte count at EWRAM+0x1152; same numeric value as Magician of Faith CID but a distinct offset domain. | asm/19_pack_eligibility_anim.s:10924 @080e477e |
| 080e47cc | EQ | 00001212 | DECK_RULE_LIST_B_ICIDS_OFFSET | deck_rule_list_b_icids_offset_080e47cc | List-B halfword ICID array at EWRAM+0x1212; keep separate from EWRAM origin. | asm/19_pack_eligibility_anim.s:10933 @080e4790 |
| 080e4854 | EQ | 02000000 | EWRAM_BASE | deck_rule_ewram_base_080e4854 | EWRAM origin; add the separate deck-list count or array offset used by this consumer. | asm/19_pack_eligibility_anim.s:10991 @080e47d2; asm/19_pack_eligibility_anim.s:11025 @080e4810 |
| 080e4858 | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_080e4858 | Byte count at EWRAM+0x1150; this is an address offset, not a card ID. | asm/19_pack_eligibility_anim.s:10992 @080e47d4 |
| 080e485c | REF_PRESERVE | 098169b8 | card_stats_table | deck_rule_card_stats_080e485c | ICID-to-card-stats base; stride22, field0 card ID. Preserve existing pointer DATA core. | asm/19_pack_eligibility_anim.s:10997 @080e47de; asm/19_pack_eligibility_anim.s:11033 @080e4820 |
| 080e4860 | EQ | 0000ffff | CARD_STAT_VALUE_MISSING | deck_rule_stat_missing_080e4860 | Missing card-stat sentinel0xFFFF; ATK gate accepts it, DEF minimum gate rejects it. | asm/19_pack_eligibility_anim.s:10998 @080e47e0; asm/19_pack_eligibility_anim.s:11034 @080e4822 |
| 080e4864 | EQ | 00001154 | DECK_RULE_LIST_A_ICIDS_OFFSET | deck_rule_list_a_icids_offset_080e4864 | List-A halfword ICID array at EWRAM+0x1154; keep separate from EWRAM origin. | asm/19_pack_eligibility_anim.s:10999 @080e47e2 |
| 080e4868 | EQ | 000005db | CARD_FIELD3_THRESHOLD_1499 | deck_rule_atk_max_1499_080e4868 | ATK>1499 fails, except0xFFFF; this is the ATK domain of CARD_FIELD3_THRESHOLD_1499. | asm/19_pack_eligibility_anim.s:11013 @080e47fc; asm/19_pack_eligibility_anim.s:11049 @080e483e |
| 080e486c | EQ | 00001152 | DECK_RULE_LIST_B_COUNT_OFFSET | deck_rule_list_b_count_offset_080e486c | Byte count at EWRAM+0x1152; same numeric value as Magician of Faith CID but a distinct offset domain. | asm/19_pack_eligibility_anim.s:11026 @080e4812 |
| 080e4870 | EQ | 00001212 | DECK_RULE_LIST_B_ICIDS_OFFSET | deck_rule_list_b_icids_offset_080e4870 | List-B halfword ICID array at EWRAM+0x1212; keep separate from EWRAM origin. | asm/19_pack_eligibility_anim.s:11035 @080e4824 |
| 080e4910 | EQ | 02000000 | EWRAM_BASE | deck_rule_ewram_base_080e4910 | EWRAM origin; add the separate deck-list count or array offset used by this consumer. | asm/19_pack_eligibility_anim.s:11080 @080e4876; asm/19_pack_eligibility_anim.s:11123 @080e48c8 |
| 080e4914 | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_080e4914 | Byte count at EWRAM+0x1150; this is an address offset, not a card ID. | asm/19_pack_eligibility_anim.s:11081 @080e4878 |
| 080e4918 | REF_PRESERVE | 098169b8 | card_stats_table | deck_rule_card_stats_080e4918 | ICID-to-card-stats base; stride22, field0 card ID. Preserve existing pointer DATA core. | asm/19_pack_eligibility_anim.s:11086 @080e4882; asm/19_pack_eligibility_anim.s:11131 @080e48d8 |
| 080e491c | EQ | 0000ffff | CARD_STAT_VALUE_MISSING | deck_rule_stat_missing_080e491c | Missing card-stat sentinel0xFFFF; ATK gate accepts it, DEF minimum gate rejects it. | asm/19_pack_eligibility_anim.s:11087 @080e4884; asm/19_pack_eligibility_anim.s:11132 @080e48da |
| 080e4920 | EQ | 00001154 | DECK_RULE_LIST_A_ICIDS_OFFSET | deck_rule_list_a_icids_offset_080e4920 | List-A halfword ICID array at EWRAM+0x1154; keep separate from EWRAM origin. | asm/19_pack_eligibility_anim.s:11089 @080e4888 |
| 080e4924 | EQ | 000005db | CARD_DEF_MIN_1500_MINUS_ONE | deck_rule_def_min_minus_one_080e4924 | DEF must exceed1499 after rejecting0xFFFF. List A first exempts level0; list B does not. | asm/19_pack_eligibility_anim.s:11111 @080e48b2; asm/19_pack_eligibility_anim.s:11148 @080e48f8 |
| 080e4928 | EQ | 00001152 | DECK_RULE_LIST_B_COUNT_OFFSET | deck_rule_list_b_count_offset_080e4928 | Byte count at EWRAM+0x1152; same numeric value as Magician of Faith CID but a distinct offset domain. | asm/19_pack_eligibility_anim.s:11124 @080e48ca |
| 080e492c | EQ | 00001212 | DECK_RULE_LIST_B_ICIDS_OFFSET | deck_rule_list_b_icids_offset_080e492c | List-B halfword ICID array at EWRAM+0x1212; keep separate from EWRAM origin. | asm/19_pack_eligibility_anim.s:11133 @080e48dc |
| 080e4974 | EQ | 02000000 | EWRAM_BASE | deck_rule_ewram_base_080e4974 | EWRAM origin; add the separate deck-list count or array offset used by this consumer. | asm/19_pack_eligibility_anim.s:11179 @080e4932 |
| 080e4978 | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_080e4978 | Byte count at EWRAM+0x1150; this is an address offset, not a card ID. | asm/19_pack_eligibility_anim.s:11180 @080e4934 |
| 080e497c | REF_PRESERVE | 098169b8 | card_stats_table | deck_rule_card_stats_080e497c | ICID-to-card-stats base; stride22, field0 card ID. Preserve existing pointer DATA core. | asm/19_pack_eligibility_anim.s:11187 @080e4942 |
| 080e4980 | EQ | 00001154 | DECK_RULE_LIST_A_ICIDS_OFFSET | deck_rule_list_a_icids_offset_080e4980 | List-A halfword ICID array at EWRAM+0x1154; keep separate from EWRAM origin. | asm/19_pack_eligibility_anim.s:11192 @080e494a |
| 080e4a04 | EQ | 02000000 | EWRAM_BASE | deck_rule_ewram_base_080e4a04 | EWRAM origin; add the separate deck-list count or array offset used by this consumer. | asm/19_pack_eligibility_anim.s:11223 @080e4986; asm/19_pack_eligibility_anim.s:11232 @080e4996; asm/19_pack_eligibility_anim.s:11254 @080e49c2 |
| 080e4a08 | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_080e4a08 | Byte count at EWRAM+0x1150; this is an address offset, not a card ID. | asm/19_pack_eligibility_anim.s:11224 @080e4988; asm/19_pack_eligibility_anim.s:11247 @080e49b6 |
| 080e4a0c | REF_PRESERVE | 098169b8 | card_stats_table | deck_rule_card_stats_080e4a0c | ICID-to-card-stats base; stride22, field0 card ID. Preserve existing pointer DATA core. | asm/19_pack_eligibility_anim.s:11229 @080e4992; asm/19_pack_eligibility_anim.s:11262 @080e49d2 |
| 080e4a10 | EQ | 00001154 | DECK_RULE_LIST_A_ICIDS_OFFSET | deck_rule_list_a_icids_offset_080e4a10 | List-A halfword ICID array at EWRAM+0x1154; keep separate from EWRAM origin. | asm/19_pack_eligibility_anim.s:11233 @080e4998 |
| 080e4a14 | EQ | 00001152 | DECK_RULE_LIST_B_COUNT_OFFSET | deck_rule_list_b_count_offset_080e4a14 | Byte count at EWRAM+0x1152; same numeric value as Magician of Faith CID but a distinct offset domain. | asm/19_pack_eligibility_anim.s:11255 @080e49c4 |
| 080e4a18 | EQ | 00001212 | DECK_RULE_LIST_B_ICIDS_OFFSET | deck_rule_list_b_icids_offset_080e4a18 | List-B halfword ICID array at EWRAM+0x1212; keep separate from EWRAM origin. | asm/19_pack_eligibility_anim.s:11267 @080e49da |
| 080e4a5c | EQ | 02000000 | EWRAM_BASE | deck_rule_ewram_base_080e4a5c | EWRAM origin; add the separate deck-list count or array offset used by this consumer. | asm/19_pack_eligibility_anim.s:11302 @080e4a1e |
| 080e4a60 | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_080e4a60 | Byte count at EWRAM+0x1150; this is an address offset, not a card ID. | asm/19_pack_eligibility_anim.s:11303 @080e4a20 |
| 080e4a64 | REF_PRESERVE | 098169b8 | card_stats_table | deck_rule_card_stats_080e4a64 | ICID-to-card-stats base; stride22, field0 card ID. Preserve existing pointer DATA core. | asm/19_pack_eligibility_anim.s:11310 @080e4a2e |
| 080e4a68 | EQ | 00001154 | DECK_RULE_LIST_A_ICIDS_OFFSET | deck_rule_list_a_icids_offset_080e4a68 | List-A halfword ICID array at EWRAM+0x1154; keep separate from EWRAM origin. | asm/19_pack_eligibility_anim.s:11313 @080e4a34 |
| 080e4aac | EQ | 02000000 | EWRAM_BASE | deck_rule_ewram_base_080e4aac | EWRAM origin; add the separate deck-list count or array offset used by this consumer. | asm/19_pack_eligibility_anim.s:11345 @080e4a6e |
| 080e4ab0 | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_080e4ab0 | Byte count at EWRAM+0x1150; this is an address offset, not a card ID. | asm/19_pack_eligibility_anim.s:11346 @080e4a70 |
| 080e4ab4 | REF_PRESERVE | 098169b8 | card_stats_table | deck_rule_card_stats_080e4ab4 | ICID-to-card-stats base; stride22, field0 card ID. Preserve existing pointer DATA core. | asm/19_pack_eligibility_anim.s:11353 @080e4a7e |
| 080e4ab8 | EQ | 00001154 | DECK_RULE_LIST_A_ICIDS_OFFSET | deck_rule_list_a_icids_offset_080e4ab8 | List-A halfword ICID array at EWRAM+0x1154; keep separate from EWRAM origin. | asm/19_pack_eligibility_anim.s:11356 @080e4a84 |
| 080e4ad0 | EQ | 02000000 | EWRAM_BASE | deck_rule_ewram_base_080e4ad0 | EWRAM origin; add the separate deck-list count or array offset used by this consumer. | asm/19_pack_eligibility_anim.s:11387 @080e4abc |
| 080e4ad4 | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_080e4ad4 | Byte count at EWRAM+0x1150; this is an address offset, not a card ID. | asm/19_pack_eligibility_anim.s:11388 @080e4abe |
| 080e4aec | EQ | 02000000 | EWRAM_BASE | deck_rule_ewram_base_080e4aec | EWRAM origin; add the separate deck-list count or array offset used by this consumer. | asm/19_pack_eligibility_anim.s:11403 @080e4ad8 |
| 080e4af0 | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_080e4af0 | Byte count at EWRAM+0x1150; this is an address offset, not a card ID. | asm/19_pack_eligibility_anim.s:11404 @080e4ada |
| 080e4b3c | REF_PRESERVE | 098169b8 | card_stats_table | deck_rule_card_stats_080e4b3c | ICID-to-card-stats base; stride22, field0 card ID. Preserve existing pointer DATA core. | asm/19_pack_eligibility_anim.s:11425 @080e4af4 |
| 080e4b40 | EQ | 02000000 | EWRAM_BASE | deck_rule_ewram_base_080e4b40 | EWRAM origin; add the separate deck-list count or array offset used by this consumer. | asm/19_pack_eligibility_anim.s:11427 @080e4af8; asm/19_pack_eligibility_anim.s:11447 @080e4b24; asm/19_pack_eligibility_anim.s:11459 @080e4b30 |
| 080e4b44 | EQ | 00001154 | DECK_RULE_LIST_A_ICIDS_OFFSET | deck_rule_list_a_icids_offset_080e4b44 | List-A halfword ICID array at EWRAM+0x1154; keep separate from EWRAM origin. | asm/19_pack_eligibility_anim.s:11428 @080e4afa |
| 080e4b48 | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_080e4b48 | Byte count at EWRAM+0x1150; this is an address offset, not a card ID. | asm/19_pack_eligibility_anim.s:11448 @080e4b26 |
| 080e4b4c | EQ | 00001152 | DECK_RULE_LIST_B_COUNT_OFFSET | deck_rule_list_b_count_offset_080e4b4c | Byte count at EWRAM+0x1152; same numeric value as Magician of Faith CID but a distinct offset domain. | asm/19_pack_eligibility_anim.s:11460 @080e4b32 |
| 080e4ba4 | EQ | 02000000 | EWRAM_BASE | deck_rule_ewram_base_080e4ba4 | EWRAM origin; add the separate deck-list count or array offset used by this consumer. | asm/19_pack_eligibility_anim.s:11486 @080e4b52; asm/19_pack_eligibility_anim.s:11521 @080e4b98 |
| 080e4ba8 | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_080e4ba8 | Byte count at EWRAM+0x1150; this is an address offset, not a card ID. | asm/19_pack_eligibility_anim.s:11487 @080e4b54 |
| 080e4bac | REF_PRESERVE | 098169b8 | card_stats_table | deck_rule_card_stats_080e4bac | ICID-to-card-stats base; stride22, field0 card ID. Preserve existing pointer DATA core. | asm/19_pack_eligibility_anim.s:11492 @080e4b5e |
| 080e4bb0 | EQ | 00001154 | DECK_RULE_LIST_A_ICIDS_OFFSET | deck_rule_list_a_icids_offset_080e4bb0 | List-A halfword ICID array at EWRAM+0x1154; keep separate from EWRAM origin. | asm/19_pack_eligibility_anim.s:11495 @080e4b62 |
| 080e4bb4 | EQ | ffffeeac | DECK_RULE_LIST_A_BASE_NEG_ADJUST | deck_rule_list_a_base_neg_adjust_080e4bb4 | Subtract 0x1154 from the list-A array base to recover the EWRAM origin. | asm/19_pack_eligibility_anim.s:11514 @080e4b8c |
| 080e4bb8 | EQ | 00001152 | DECK_RULE_LIST_B_COUNT_OFFSET | deck_rule_list_b_count_offset_080e4bb8 | Byte count at EWRAM+0x1152; same numeric value as Magician of Faith CID but a distinct offset domain. | asm/19_pack_eligibility_anim.s:11522 @080e4b9a |
| 080e4c10 | EQ | 02000000 | EWRAM_BASE | deck_rule_ewram_base_080e4c10 | EWRAM origin; add the separate deck-list count or array offset used by this consumer. | asm/19_pack_eligibility_anim.s:11548 @080e4bbe; asm/19_pack_eligibility_anim.s:11583 @080e4c04 |
| 080e4c14 | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_080e4c14 | Byte count at EWRAM+0x1150; this is an address offset, not a card ID. | asm/19_pack_eligibility_anim.s:11549 @080e4bc0 |
| 080e4c18 | REF_PRESERVE | 098169b8 | card_stats_table | deck_rule_card_stats_080e4c18 | ICID-to-card-stats base; stride22, field0 card ID. Preserve existing pointer DATA core. | asm/19_pack_eligibility_anim.s:11554 @080e4bca |
| 080e4c1c | EQ | 00001154 | DECK_RULE_LIST_A_ICIDS_OFFSET | deck_rule_list_a_icids_offset_080e4c1c | List-A halfword ICID array at EWRAM+0x1154; keep separate from EWRAM origin. | asm/19_pack_eligibility_anim.s:11557 @080e4bce |
| 080e4c20 | EQ | ffffeeac | DECK_RULE_LIST_A_BASE_NEG_ADJUST | deck_rule_list_a_base_neg_adjust_080e4c20 | Subtract 0x1154 from the list-A array base to recover the EWRAM origin. | asm/19_pack_eligibility_anim.s:11576 @080e4bf8 |
| 080e4c24 | EQ | 00001152 | DECK_RULE_LIST_B_COUNT_OFFSET | deck_rule_list_b_count_offset_080e4c24 | Byte count at EWRAM+0x1152; same numeric value as Magician of Faith CID but a distinct offset domain. | asm/19_pack_eligibility_anim.s:11584 @080e4c06 |
| 080e4cb4 | EQ | 02000000 | EWRAM_BASE | deck_rule_ewram_base_080e4cb4 | EWRAM origin; add the separate deck-list count or array offset used by this consumer. | asm/19_pack_eligibility_anim.s:11612 @080e4c2a; asm/19_pack_eligibility_anim.s:11648 @080e4c72 |
| 080e4cb8 | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_080e4cb8 | Byte count at EWRAM+0x1150; this is an address offset, not a card ID. | asm/19_pack_eligibility_anim.s:11613 @080e4c2c |
| 080e4cbc | REF_PRESERVE | 098169b8 | card_stats_table | deck_rule_card_stats_080e4cbc | ICID-to-card-stats base; stride22, field0 card ID. Preserve existing pointer DATA core. | asm/19_pack_eligibility_anim.s:11618 @080e4c36; asm/19_pack_eligibility_anim.s:11656 @080e4c82 |
| 080e4cc0 | EQ | 00001154 | DECK_RULE_LIST_A_ICIDS_OFFSET | deck_rule_list_a_icids_offset_080e4cc0 | List-A halfword ICID array at EWRAM+0x1154; keep separate from EWRAM origin. | asm/19_pack_eligibility_anim.s:11621 @080e4c3a |
| 080e4cc4 | EQ | ffffeeac | DECK_RULE_LIST_A_BASE_NEG_ADJUST | deck_rule_list_a_base_neg_adjust_080e4cc4 | Subtract 0x1154 from the list-A array base to recover the EWRAM origin. | asm/19_pack_eligibility_anim.s:11640 @080e4c64 |
| 080e4cc8 | EQ | 00001152 | DECK_RULE_LIST_B_COUNT_OFFSET | deck_rule_list_b_count_offset_080e4cc8 | Byte count at EWRAM+0x1152; same numeric value as Magician of Faith CID but a distinct offset domain. | asm/19_pack_eligibility_anim.s:11649 @080e4c74 |
| 080e4ccc | EQ | 00001212 | DECK_RULE_LIST_B_ICIDS_OFFSET | deck_rule_list_b_icids_offset_080e4ccc | List-B halfword ICID array at EWRAM+0x1212; keep separate from EWRAM origin. | asm/19_pack_eligibility_anim.s:11661 @080e4c8a |
| 080e4d50 | REF_PRESERVE | 098169b8 | card_stats_table | deck_rule_card_stats_080e4d50 | ICID-to-card-stats base; stride22, field0 card ID. Preserve existing pointer DATA core. | asm/19_pack_eligibility_anim.s:11703 @080e4cd0; asm/19_pack_eligibility_anim.s:11748 @080e4d1e |
| 080e4d54 | EQ | 02000000 | EWRAM_BASE | deck_rule_ewram_base_080e4d54 | EWRAM origin; add the separate deck-list count or array offset used by this consumer. | asm/19_pack_eligibility_anim.s:11705 @080e4cd4; asm/19_pack_eligibility_anim.s:11725 @080e4d00; asm/19_pack_eligibility_anim.s:11740 @080e4d0e |
| 080e4d58 | EQ | 00001154 | DECK_RULE_LIST_A_ICIDS_OFFSET | deck_rule_list_a_icids_offset_080e4d58 | List-A halfword ICID array at EWRAM+0x1154; keep separate from EWRAM origin. | asm/19_pack_eligibility_anim.s:11706 @080e4cd6 |
| 080e4d5c | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_080e4d5c | Byte count at EWRAM+0x1150; this is an address offset, not a card ID. | asm/19_pack_eligibility_anim.s:11726 @080e4d02 |
| 080e4d60 | EQ | 00001152 | DECK_RULE_LIST_B_COUNT_OFFSET | deck_rule_list_b_count_offset_080e4d60 | Byte count at EWRAM+0x1152; same numeric value as Magician of Faith CID but a distinct offset domain. | asm/19_pack_eligibility_anim.s:11741 @080e4d10 |
| 080e4d64 | EQ | 00001212 | DECK_RULE_LIST_B_ICIDS_OFFSET | deck_rule_list_b_icids_offset_080e4d64 | List-B halfword ICID array at EWRAM+0x1212; keep separate from EWRAM origin. | asm/19_pack_eligibility_anim.s:11753 @080e4d26 |
| 080e4df4 | EQ | 02000000 | EWRAM_BASE | deck_rule_ewram_base_080e4df4 | EWRAM origin; add the separate deck-list count or array offset used by this consumer. | asm/19_pack_eligibility_anim.s:11797 @080e4d6a; asm/19_pack_eligibility_anim.s:11833 @080e4db2 |
| 080e4df8 | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_080e4df8 | Byte count at EWRAM+0x1150; this is an address offset, not a card ID. | asm/19_pack_eligibility_anim.s:11798 @080e4d6c |
| 080e4dfc | REF_PRESERVE | 098169b8 | card_stats_table | deck_rule_card_stats_080e4dfc | ICID-to-card-stats base; stride22, field0 card ID. Preserve existing pointer DATA core. | asm/19_pack_eligibility_anim.s:11803 @080e4d76; asm/19_pack_eligibility_anim.s:11841 @080e4dc2 |
| 080e4e00 | EQ | 00001154 | DECK_RULE_LIST_A_ICIDS_OFFSET | deck_rule_list_a_icids_offset_080e4e00 | List-A halfword ICID array at EWRAM+0x1154; keep separate from EWRAM origin. | asm/19_pack_eligibility_anim.s:11806 @080e4d7a |
| 080e4e04 | EQ | ffffeeac | DECK_RULE_LIST_A_BASE_NEG_ADJUST | deck_rule_list_a_base_neg_adjust_080e4e04 | Subtract 0x1154 from the list-A array base to recover the EWRAM origin. | asm/19_pack_eligibility_anim.s:11825 @080e4da4 |
| 080e4e08 | EQ | 00001152 | DECK_RULE_LIST_B_COUNT_OFFSET | deck_rule_list_b_count_offset_080e4e08 | Byte count at EWRAM+0x1152; same numeric value as Magician of Faith CID but a distinct offset domain. | asm/19_pack_eligibility_anim.s:11834 @080e4db4 |
| 080e4e0c | EQ | 00001212 | DECK_RULE_LIST_B_ICIDS_OFFSET | deck_rule_list_b_icids_offset_080e4e0c | List-B halfword ICID array at EWRAM+0x1212; keep separate from EWRAM origin. | asm/19_pack_eligibility_anim.s:11846 @080e4dca |
| 080e4e98 | EQ | 02000000 | EWRAM_BASE | deck_rule_ewram_base_080e4e98 | EWRAM origin; add the separate deck-list count or array offset used by this consumer. | asm/19_pack_eligibility_anim.s:11891 @080e4e12; asm/19_pack_eligibility_anim.s:11927 @080e4e5a |
| 080e4e9c | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_080e4e9c | Byte count at EWRAM+0x1150; this is an address offset, not a card ID. | asm/19_pack_eligibility_anim.s:11892 @080e4e14 |
| 080e4ea0 | REF_PRESERVE | 098169b8 | card_stats_table | deck_rule_card_stats_080e4ea0 | ICID-to-card-stats base; stride22, field0 card ID. Preserve existing pointer DATA core. | asm/19_pack_eligibility_anim.s:11897 @080e4e1e; asm/19_pack_eligibility_anim.s:11935 @080e4e68 |
| 080e4ea4 | EQ | 00001154 | DECK_RULE_LIST_A_ICIDS_OFFSET | deck_rule_list_a_icids_offset_080e4ea4 | List-A halfword ICID array at EWRAM+0x1154; keep separate from EWRAM origin. | asm/19_pack_eligibility_anim.s:11900 @080e4e22 |
| 080e4ea8 | EQ | ffffeeac | DECK_RULE_LIST_A_BASE_NEG_ADJUST | deck_rule_list_a_base_neg_adjust_080e4ea8 | Subtract 0x1154 from the list-A array base to recover the EWRAM origin. | asm/19_pack_eligibility_anim.s:11919 @080e4e4c |
| 080e4eac | EQ | 00001152 | DECK_RULE_LIST_B_COUNT_OFFSET | deck_rule_list_b_count_offset_080e4eac | Byte count at EWRAM+0x1152; same numeric value as Magician of Faith CID but a distinct offset domain. | asm/19_pack_eligibility_anim.s:11928 @080e4e5c |
| 080e4eb0 | EQ | 00001212 | DECK_RULE_LIST_B_ICIDS_OFFSET | deck_rule_list_b_icids_offset_080e4eb0 | List-B halfword ICID array at EWRAM+0x1212; keep separate from EWRAM origin. | asm/19_pack_eligibility_anim.s:11940 @080e4e70 |
| 080e4f3c | EQ | 02000000 | EWRAM_BASE | deck_rule_ewram_base_080e4f3c | EWRAM origin; add the separate deck-list count or array offset used by this consumer. | asm/19_pack_eligibility_anim.s:11977 @080e4eb6; asm/19_pack_eligibility_anim.s:12013 @080e4efe |
| 080e4f40 | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_080e4f40 | Byte count at EWRAM+0x1150; this is an address offset, not a card ID. | asm/19_pack_eligibility_anim.s:11978 @080e4eb8 |
| 080e4f44 | REF_PRESERVE | 098169b8 | card_stats_table | deck_rule_card_stats_080e4f44 | ICID-to-card-stats base; stride22, field0 card ID. Preserve existing pointer DATA core. | asm/19_pack_eligibility_anim.s:11983 @080e4ec2; asm/19_pack_eligibility_anim.s:12021 @080e4f0c |
| 080e4f48 | EQ | 00001154 | DECK_RULE_LIST_A_ICIDS_OFFSET | deck_rule_list_a_icids_offset_080e4f48 | List-A halfword ICID array at EWRAM+0x1154; keep separate from EWRAM origin. | asm/19_pack_eligibility_anim.s:11986 @080e4ec6 |
| 080e4f4c | EQ | ffffeeac | DECK_RULE_LIST_A_BASE_NEG_ADJUST | deck_rule_list_a_base_neg_adjust_080e4f4c | Subtract 0x1154 from the list-A array base to recover the EWRAM origin. | asm/19_pack_eligibility_anim.s:12005 @080e4ef0 |
| 080e4f50 | EQ | 00001152 | DECK_RULE_LIST_B_COUNT_OFFSET | deck_rule_list_b_count_offset_080e4f50 | Byte count at EWRAM+0x1152; same numeric value as Magician of Faith CID but a distinct offset domain. | asm/19_pack_eligibility_anim.s:12014 @080e4f00 |
| 080e4f54 | EQ | 00001212 | DECK_RULE_LIST_B_ICIDS_OFFSET | deck_rule_list_b_icids_offset_080e4f54 | List-B halfword ICID array at EWRAM+0x1212; keep separate from EWRAM origin. | asm/19_pack_eligibility_anim.s:12026 @080e4f14 |
| 080e4fd4 | REF_PRESERVE | 098169b8 | card_stats_table | deck_rule_card_stats_080e4fd4 | ICID-to-card-stats base; stride22, field0 card ID. Preserve existing pointer DATA core. | asm/19_pack_eligibility_anim.s:12062 @080e4f58; asm/19_pack_eligibility_anim.s:12102 @080e4fa4 |
| 080e4fd8 | EQ | 02000000 | EWRAM_BASE | deck_rule_ewram_base_080e4fd8 | EWRAM origin; add the separate deck-list count or array offset used by this consumer. | asm/19_pack_eligibility_anim.s:12064 @080e4f5c; asm/19_pack_eligibility_anim.s:12084 @080e4f88; asm/19_pack_eligibility_anim.s:12094 @080e4f96 |
| 080e4fdc | EQ | 00001154 | DECK_RULE_LIST_A_ICIDS_OFFSET | deck_rule_list_a_icids_offset_080e4fdc | List-A halfword ICID array at EWRAM+0x1154; keep separate from EWRAM origin. | asm/19_pack_eligibility_anim.s:12065 @080e4f5e |
| 080e4fe0 | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_080e4fe0 | Byte count at EWRAM+0x1150; this is an address offset, not a card ID. | asm/19_pack_eligibility_anim.s:12085 @080e4f8a |
| 080e4fe4 | EQ | 00001152 | DECK_RULE_LIST_B_COUNT_OFFSET | deck_rule_list_b_count_offset_080e4fe4 | Byte count at EWRAM+0x1152; same numeric value as Magician of Faith CID but a distinct offset domain. | asm/19_pack_eligibility_anim.s:12095 @080e4f98 |
| 080e4fe8 | EQ | 00001212 | DECK_RULE_LIST_B_ICIDS_OFFSET | deck_rule_list_b_icids_offset_080e4fe8 | List-B halfword ICID array at EWRAM+0x1212; keep separate from EWRAM origin. | asm/19_pack_eligibility_anim.s:12107 @080e4fac |
| 080e5074 | EQ | 02000000 | EWRAM_BASE | deck_rule_ewram_base_080e5074 | EWRAM origin; add the separate deck-list count or array offset used by this consumer. | asm/19_pack_eligibility_anim.s:12142 @080e4fee; asm/19_pack_eligibility_anim.s:12178 @080e5036 |
| 080e5078 | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_080e5078 | Byte count at EWRAM+0x1150; this is an address offset, not a card ID. | asm/19_pack_eligibility_anim.s:12143 @080e4ff0 |
| 080e507c | REF_PRESERVE | 098169b8 | card_stats_table | deck_rule_card_stats_080e507c | ICID-to-card-stats base; stride22, field0 card ID. Preserve existing pointer DATA core. | asm/19_pack_eligibility_anim.s:12148 @080e4ffa; asm/19_pack_eligibility_anim.s:12186 @080e5044 |
| 080e5080 | EQ | 00001154 | DECK_RULE_LIST_A_ICIDS_OFFSET | deck_rule_list_a_icids_offset_080e5080 | List-A halfword ICID array at EWRAM+0x1154; keep separate from EWRAM origin. | asm/19_pack_eligibility_anim.s:12151 @080e4ffe |
| 080e5084 | EQ | ffffeeac | DECK_RULE_LIST_A_BASE_NEG_ADJUST | deck_rule_list_a_base_neg_adjust_080e5084 | Subtract 0x1154 from the list-A array base to recover the EWRAM origin. | asm/19_pack_eligibility_anim.s:12170 @080e5028 |
| 080e5088 | EQ | 00001152 | DECK_RULE_LIST_B_COUNT_OFFSET | deck_rule_list_b_count_offset_080e5088 | Byte count at EWRAM+0x1152; same numeric value as Magician of Faith CID but a distinct offset domain. | asm/19_pack_eligibility_anim.s:12179 @080e5038 |
| 080e508c | EQ | 00001212 | DECK_RULE_LIST_B_ICIDS_OFFSET | deck_rule_list_b_icids_offset_080e508c | List-B halfword ICID array at EWRAM+0x1212; keep separate from EWRAM origin. | asm/19_pack_eligibility_anim.s:12191 @080e504c |
| 080e5118 | EQ | 02000000 | EWRAM_BASE | deck_rule_ewram_base_080e5118 | EWRAM origin; add the separate deck-list count or array offset used by this consumer. | asm/19_pack_eligibility_anim.s:12228 @080e5092; asm/19_pack_eligibility_anim.s:12264 @080e50da |
| 080e511c | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_080e511c | Byte count at EWRAM+0x1150; this is an address offset, not a card ID. | asm/19_pack_eligibility_anim.s:12229 @080e5094 |
| 080e5120 | REF_PRESERVE | 098169b8 | card_stats_table | deck_rule_card_stats_080e5120 | ICID-to-card-stats base; stride22, field0 card ID. Preserve existing pointer DATA core. | asm/19_pack_eligibility_anim.s:12234 @080e509e; asm/19_pack_eligibility_anim.s:12272 @080e50e8 |
| 080e5124 | EQ | 00001154 | DECK_RULE_LIST_A_ICIDS_OFFSET | deck_rule_list_a_icids_offset_080e5124 | List-A halfword ICID array at EWRAM+0x1154; keep separate from EWRAM origin. | asm/19_pack_eligibility_anim.s:12237 @080e50a2 |
| 080e5128 | EQ | ffffeeac | DECK_RULE_LIST_A_BASE_NEG_ADJUST | deck_rule_list_a_base_neg_adjust_080e5128 | Subtract 0x1154 from the list-A array base to recover the EWRAM origin. | asm/19_pack_eligibility_anim.s:12256 @080e50cc |
| 080e512c | EQ | 00001152 | DECK_RULE_LIST_B_COUNT_OFFSET | deck_rule_list_b_count_offset_080e512c | Byte count at EWRAM+0x1152; same numeric value as Magician of Faith CID but a distinct offset domain. | asm/19_pack_eligibility_anim.s:12265 @080e50dc |
| 080e5130 | EQ | 00001212 | DECK_RULE_LIST_B_ICIDS_OFFSET | deck_rule_list_b_icids_offset_080e5130 | List-B halfword ICID array at EWRAM+0x1212; keep separate from EWRAM origin. | asm/19_pack_eligibility_anim.s:12277 @080e50f0 |
| 080e51bc | EQ | 02000000 | EWRAM_BASE | deck_rule_ewram_base_080e51bc | EWRAM origin; add the separate deck-list count or array offset used by this consumer. | asm/19_pack_eligibility_anim.s:12314 @080e5136; asm/19_pack_eligibility_anim.s:12350 @080e517e |
| 080e51c0 | EQ | 00001150 | DECK_RULE_LIST_A_COUNT_OFFSET | deck_rule_list_a_count_offset_080e51c0 | Byte count at EWRAM+0x1150; this is an address offset, not a card ID. | asm/19_pack_eligibility_anim.s:12315 @080e5138 |
| 080e51c4 | REF_PRESERVE | 098169b8 | card_stats_table | deck_rule_card_stats_080e51c4 | ICID-to-card-stats base; stride22, field0 card ID. Preserve existing pointer DATA core. | asm/19_pack_eligibility_anim.s:12320 @080e5142; asm/19_pack_eligibility_anim.s:12358 @080e518c |
| 080e51c8 | EQ | 00001154 | DECK_RULE_LIST_A_ICIDS_OFFSET | deck_rule_list_a_icids_offset_080e51c8 | List-A halfword ICID array at EWRAM+0x1154; keep separate from EWRAM origin. | asm/19_pack_eligibility_anim.s:12323 @080e5146 |
| 080e51cc | EQ | ffffeeac | DECK_RULE_LIST_A_BASE_NEG_ADJUST | deck_rule_list_a_base_neg_adjust_080e51cc | Subtract 0x1154 from the list-A array base to recover the EWRAM origin. | asm/19_pack_eligibility_anim.s:12342 @080e5170 |
| 080e51d0 | EQ | 00001152 | DECK_RULE_LIST_B_COUNT_OFFSET | deck_rule_list_b_count_offset_080e51d0 | Byte count at EWRAM+0x1152; same numeric value as Magician of Faith CID but a distinct offset domain. | asm/19_pack_eligibility_anim.s:12351 @080e5180 |
| 080e51d4 | EQ | 00001212 | DECK_RULE_LIST_B_ICIDS_OFFSET | deck_rule_list_b_icids_offset_080e51d4 | List-B halfword ICID array at EWRAM+0x1212; keep separate from EWRAM origin. | asm/19_pack_eligibility_anim.s:12363 @080e5194 |

## R2/R5完整PLATE与消费者

25改名；25owned+18external=43PLATE。外18名称/ID/ABI/body保持。新PLATE和218EOL均ASCII、各<=500。
逻辑stats行从slot_id起：halfword3=ATK、4=DEF、5=level、6=race、7=attribute、8=subtype。E4874实际DEF>=1500，A level0豁免而B无此豁免。E4BBC为22LV名单，E4C28为19Elemental Hero名单。E4930对应20005英文Flip Effects forbidden，classifier0/1/2行为保持，不沿外callee召唤误名。
A/B保持精确offset中性名。E462C/E46B8第二loop按B count界但重读A数组；外E549E innercounter递增而读取指针固定，重复self-pair，不能概括标准unordered-pair。共享退出恢复E3EE8栈帧，不等同局部BL返回；Native flags全保。

### 080e3ee8 eval_pack_card_eligibility_by_ruleset_id -> check_deck_rule_eligibility

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:9812-10965

```text
Check low16(r0) as a deck-rule key using the loaded ICID lists and r1 output buffer. Dispatch required-card combinations, banlist modes and stat/type constraints; unhandled keys pass. Missing cards format a localized requirement message. Gates share this entry's stack frame and return Boolean through the common epilogue at080e560a. Preserve the existing noncontiguous body, including its internal dispatcher fragments.
```

### 080e40c2 fail_pack_eligibility -> return_deck_rule_failure

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:10076-10140

```text
Set r0=0 and enter the common evaluator epilogue at080e560a. It unwinds the stack frame established by check_deck_rule_eligibility rather than returning locally to the gate's BL. This Function also owns existing dispatcher fragments at later addresses; preserve its complete current body and ABI.
```

### 080e47d0 check_pack_card_eligibility_by_atk -> require_deck_attack_below_1500

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:10989-11075

```text
Within the deck-rule evaluator frame, scan list A then list B. Read ATK from logical card-stats halfword3 for each ICID. Reject ATK>1499 except the0xFFFF missing-stat sentinel, which passes. Use the shared failure or success exit; this gate has no independent prologue.
```

### 080e4874 enforce_pack_cand_lists_atk_min_1500 -> require_deck_defense_at_least_1500

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:11078-11174

```text
Within the evaluator frame, require DEF>1499 and DEF!=0xFFFF. List A first checks logical halfword5(level) and exempts level0; list B checks every entry without that precheck. DEF is logical halfword4, not ATK. Use the shared failure or success exit.
```

### 080e4930 enforce_pack_cand_list_a_summon_restriction_0 -> reject_deck_list_a_flip_effect_cards

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:11177-11218; asm/21_font_title_scene.s:1866-1919, ROM logical20005->row1457->09dcdfa6

```text
For rule20005(Flip Effects forbidden), scan list A and convert each ICID to its canonical card ID. Require the legacy get_card_field_summon_restriction classifier to return0; both nonzero codes1 and2 enter the shared failure exit. The localized rule, not the legacy callee name, identifies the purpose. An empty or exhausted list reaches shared evaluator success. Preserve the actual classifier and shared-frame behavior.
```

### 080e4984 enforce_pack_cand_lists_field8_not_normal -> reject_deck_effect_monster_subtypes

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:11221-11297; asm/05_equip_eligibility_a.s:3920-3959

```text
Scan both deck ICID lists and reject any card for which check_card_field8_is_normal returns1. Its exact rejected subtype set is{1,3,5,6,7,8,10,11,12}; the legacy predicate name is not a normal-summon classification. There is no level precheck in either loop. Use the shared evaluator exits.
```

### 080e4a1c enforce_pack_cand_list_a_field8_not_0xd -> reject_deck_list_a_spells

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:11300-11340

```text
Scan list A and read logical card-stats halfword8(subtype) directly for each ICID. Subtype13(Spell card) enters the shared evaluator failure exit. Empty or exhausted list A enters the shared success exit. No independent stack frame or type mutation.
```

### 080e4a6c enforce_pack_cand_list_a_field8_not_0xe -> reject_deck_list_a_traps

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:11343-11383

```text
Scan list A and read logical card-stats halfword8(subtype) directly for each ICID. Subtype14(Trap card) enters the shared evaluator failure exit. Empty or exhausted list A enters the shared success exit. No independent stack frame or type mutation.
```

### 080e4abc enforce_pack_cand_list_a_count_min_80 -> require_deck_list_a_at_least_80_cards

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:11386-11399

```text
Read the unsigned list-A count byte at EWRAM+0x1150. Counts>=80 enter the shared evaluator success exit; counts<=79 enter the shared failure exit. This gate shares the evaluator frame and does not return locally from either exit call.
```

### 080e4ad8 enforce_pack_cand_list_a_count_max_20 -> require_deck_list_a_at_most_20_cards

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:11402-11415

```text
Read the unsigned list-A count byte at EWRAM+0x1150. Counts<=20 enter the shared evaluator success exit; counts>20 enter the shared failure exit. This gate shares the evaluator frame and does not return locally from either exit call.
```

### 080e4af4 enforce_pack_cand_list_a_field8_is_6 -> require_deck_list_a_toon_monsters

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:11424-11455

```text
Enter the list-A loop with the caller's r5 index. For each positive-level card, require subtype6(Toon), not Spell. Level0 cards bypass that predicate. When list A is exhausted, fall through to require_empty_deck_list_b. A predicate failure uses the common evaluator failure exit; no independent frame is created.
```

### 080e4b30 enforce_pack_cand_list_b_empty -> require_empty_deck_list_b

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:11458-11473

```text
Form the address EWRAM+0x1152 and transfer to fail_pack_if_cand_list_b_nonempty. That helper selects shared evaluator success for a zero count byte and shared failure for a nonzero byte. Reached after Toon/Spirit/LV list-A checks as well as by the existing entry flow; no local return is made.
```

### 080e4b50 enforce_pack_cand_list_a_field8_is_7 -> require_deck_list_a_spirit_monsters

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:11484-11537

```text
Scan list A from index0. Positive-level cards must have subtype7(Spirit), not Fusion/Ritual; level0 cards bypass the subtype test. On completion, require the list-B count byte to be zero via fail_pack_if_cand_list_b_nonempty. Uses the evaluator's shared frame and failure/success exits.
```

### 080e4bbc enforce_pack_cand_list_a_effect_type_b -> require_deck_list_a_lv_monsters

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:11546-11599; asm/05_equip_eligibility_a.s:4462-4537

```text
Scan list A from index0. Positive-level cards must belong to the22-card LV whitelist implemented by check_card_id_is_effect_monster_type_b; level0 cards bypass it. Then require list B to be empty. The predicate name is legacy; its exact accepted card IDs are recorded separately. Uses shared evaluator exits.
```

### 080e4c28 enforce_pack_cand_lists_normal_summon_type -> require_deck_elemental_hero_monsters

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:11610-11693; asm/05_equip_eligibility_a.s:4538-4623

```text
Require the19-card Elemental Hero whitelist implemented by the legacy check_card_id_is_normal_summon_type. List A applies it only to positive-level cards; list B applies it to every card. The accepted set includes Fusion Elemental Heroes, so it is not a normal-summon predicate. Uses the evaluator frame and shared exits.
```

### 080e4cd0 enforce_pack_cand_list_a_field6_is_1 -> require_deck_list_a_dragon_monsters

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:11702-11734

```text
Enter the list-A loop with caller-provided r5. For each positive-level card, require extended logical race1(Dragon); level0 cards bypass this test. When the list is exhausted, fall through to require_deck_list_b_dragon_monsters. A mismatch uses the shared evaluator failure exit; no independent frame.
```

### 080e4d0c enforce_pack_cand_list_b_field6_is_1 -> require_deck_list_b_dragon_monsters

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:11738-11783

```text
Scan list B from index0 and require logical race1(Dragon) for every canonical card ID. This loop has no list-A level precheck. A mismatch uses the shared evaluator failure exit; empty or exhausted list B uses the shared success exit. No independent stack frame.
```

### 080e4d68 enforce_pack_cand_lists_field6_is_0xf -> require_deck_warrior_monsters

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:11795-11878

```text
Require logical race15(Warrior). Scan list A with a positive-level precheck, then list B without that precheck; derive each canonical card ID from its ICID row first. Level0 list-A entries bypass the race test. A mismatch fails through the shared evaluator exit; both loops complete through shared success.
```

### 080e4e10 enforce_pack_cand_lists_field6_is_0x12 -> require_deck_spellcaster_monsters

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:11889-11972

```text
Require logical race18(Spellcaster). Scan list A with a positive-level precheck, then list B without that precheck; derive each canonical card ID from its ICID row first. Level0 list-A entries bypass the race test. A mismatch fails through the shared evaluator exit; both loops complete through shared success.
```

### 080e4eb4 enforce_pack_cand_lists_field6_is_0x11 -> require_deck_fairy_monsters

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:11975-12058

```text
Require logical race17(Fairy). Scan list A with a positive-level precheck, then list B without that precheck; derive each canonical card ID from its ICID row first. Level0 list-A entries bypass the race test. A mismatch fails through the shared evaluator exit; both loops complete through shared success.
```

### 080e4f58 enforce_pack_cand_list_a_field6_is_2 -> require_deck_list_a_zombie_monsters

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:12061-12091

```text
Enter the list-A loop with caller-provided r5. For each positive-level card, require logical race2(Zombie); level0 cards bypass the test. On exhaustion fall through to require_deck_list_b_zombie_monsters. A mismatch uses the shared evaluator failure exit; no independent frame.
```

### 080e4f94 enforce_pack_cand_list_b_field6_is_2 -> require_deck_list_b_zombie_monsters

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:12092-12137

```text
Scan list B from index0 and require logical race2(Zombie) for every canonical card ID. This loop has no list-A level precheck. A mismatch uses the shared evaluator failure exit; empty or exhausted list B uses the shared success exit. No independent stack frame.
```

### 080e4fec enforce_pack_cand_lists_field7_is_1 -> require_deck_light_monsters

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:12140-12223

```text
Require logical attribute1(LIGHT). Scan list A with a positive-level precheck, then list B without that precheck; derive each canonical card ID from its ICID row first. Level0 list-A entries bypass the attribute test. A mismatch uses the shared evaluator failure exit; both loops complete through shared success.
```

### 080e5090 enforce_pack_cand_lists_field7_is_2 -> require_deck_dark_monsters

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:12226-12309

```text
Require logical attribute2(DARK). Scan list A with a positive-level precheck, then list B without that precheck; derive each canonical card ID from its ICID row first. Level0 list-A entries bypass the attribute test. A mismatch uses the shared evaluator failure exit; both loops complete through shared success.
```

### 080e5134 enforce_pack_cand_lists_field7_is_6 -> require_deck_wind_monsters

Scope: owned; confidence: high; evidence: asm/19_pack_eligibility_anim.s:12312-12395

```text
Require logical attribute6(WIND). Scan list A with a positive-level precheck, then list B without that precheck; derive each canonical card ID from its ICID row first. Level0 list-A entries bypass the attribute test. A mismatch uses the shared evaluator failure exit; both loops complete through shared success.
```

### 080e51d8 enforce_pack_cand_list_a_field7_is_4 -> enforce_pack_cand_list_a_field7_is_4

Scope: external_PLATE_only; confidence: high; evidence: Actual explicit Function before, machine body and owned-name propagation catalog

```text
List-A attribute4(FIRE) filter within check_deck_rule_eligibility. Enter with caller-provided r5; positive-level cards must have logical attribute4, while level0 cards bypass the test. A mismatch enters return_deck_rule_failure. On exhaustion fall through to the existing list-B attribute4 gate. Preserve this external Function name, ABI and body.
```

### 080e5214 enforce_pack_cand_list_b_field7_is_4 -> enforce_pack_cand_list_b_field7_is_4

Scope: external_PLATE_only; confidence: high; evidence: Actual explicit Function before, machine body and owned-name propagation catalog

```text
List-B attribute4(FIRE) filter within check_deck_rule_eligibility. Scan every list-B card from index0 without the list-A level precheck. A mismatch enters return_deck_rule_failure; empty or exhausted list B enters the shared success exit. Preserve this external Function name, ABI and body.
```

### 080e526c enforce_pack_cand_lists_field7_is_5 -> enforce_pack_cand_lists_field7_is_5

Scope: external_PLATE_only; confidence: high; evidence: Actual explicit Function before, machine body and owned-name propagation catalog

```text
Within check_deck_rule_eligibility, require logical attribute5(EARTH) for positive-level list-A cards and all list-B cards. Level0 list-A entries bypass the test. Canonical card IDs come from the ICID stats rows. A mismatch fails through the shared exit; both loops completing reaches shared success. Preserve this external Function name, ABI and body.
```

### 080e5310 enforce_pack_cand_lists_field7_is_3 -> enforce_pack_cand_lists_field7_is_3

Scope: external_PLATE_only; confidence: high; evidence: Actual explicit Function before, machine body and owned-name propagation catalog

```text
Within check_deck_rule_eligibility, require logical attribute3(WATER) for positive-level list-A cards and all list-B cards. Level0 list-A entries bypass the test. Canonical card IDs come from the ICID stats rows. A mismatch fails through the shared exit; both loops completing reaches shared success. Preserve this external Function name, ABI and body.
```

### 080e53b4 enforce_pack_cand_lists_pair_type_code_3 -> enforce_pack_cand_lists_pair_type_code_3

Scope: external_PLATE_only; confidence: high; evidence: Actual explicit Function before, machine body and owned-name propagation catalog

```text
Within check_deck_rule_eligibility, scan both ICID lists and inspect the low2 bits of the byte at EWRAM+6+2*ICID+1. Require value3; values<=2 enter return_deck_rule_failure. Both loops completing reaches shared success. This is a packed-field test, not a new card-ID/type inference. Preserve this external Function name, ABI and body.
```

### 080e5438 enforce_pack_cand_list_a_all_pairs_allowed -> enforce_pack_cand_list_a_all_pairs_allowed

Scope: external_PLATE_only; confidence: high; evidence: Actual explicit Function before, machine body and owned-name propagation catalog

```text
List-A pair gate within check_deck_rule_eligibility. Start the outer loop at caller-provided r5 and check every later index with check_card_pair_allowed on canonical card IDs. A nonzero predicate result enters return_deck_rule_failure; zero continues. After list-A pairs, fall through to the existing list-B pair gate. Preserve this external Function name, ABI and body.
```

### 080e549e enforce_pack_cand_list_b_all_pairs_allowed -> enforce_pack_cand_list_b_all_pairs_allowed

Scope: external_PLATE_only; confidence: high; evidence: Actual explicit Function before, machine body and owned-name propagation catalog

```text
Within check_deck_rule_eligibility, list-B counts0/1 pass. For each outer index i=0..n-2, load its canonical card ID. The inner counter visits j=i+1..n-1, but r6 remains at ListB+2*i: each predicate call compares the outer card with itself. A nonzero check_card_pair_allowed result enters return_deck_rule_failure; otherwise continue to shared success. Preserve this fixed-pointer behavior; it is not an unordered-pair enumeration.
```

### 080e5528 enforce_pack_cand_list_a_field5_is_nonzero -> enforce_pack_cand_list_a_field5_is_nonzero

Scope: external_PLATE_only; confidence: high; evidence: Actual explicit Function before, machine body and owned-name propagation catalog

```text
Within check_deck_rule_eligibility, require positive logical level for every list-A card. Convert each ICID through card-stats field0 and use check_card_field5_is_nonzero, whose field5 is level. A level0 entry enters return_deck_rule_failure; an empty or exhausted list passes through shared success. Preserve this external Function name, ABI and body.
```

### 080e5574 enforce_pack_cand_list_a_field5_is_zero -> enforce_pack_cand_list_a_field5_is_zero

Scope: external_PLATE_only; confidence: high; evidence: Actual explicit Function before, machine body and owned-name propagation catalog

```text
Within check_deck_rule_eligibility, require logical level0 for every list-A card, then require list B to be empty. check_card_field5_is_nonzero reads level, not an inactive-state flag. Positive level enters return_deck_rule_failure; after list A, pass its list-B count address to fail_pack_if_cand_list_b_nonempty. Preserve this external Function name, ABI and body.
```

### 080e55b6 fail_pack_if_cand_list_b_nonempty -> fail_pack_if_cand_list_b_nonempty

Scope: external_PLATE_only; confidence: high; evidence: Actual explicit Function before, machine body and owned-name propagation catalog

```text
Read the count byte addressed by r0. Zero transfers to shared evaluator success; nonzero calls return_deck_rule_failure. Actual callers pass EWRAM+0x1152 after require_empty_deck_list_b, require_deck_list_a_spirit_monsters, require_deck_list_a_lv_monsters or the existing level0 gate. The selected exit unwinds the shared evaluator frame. Preserve this external Function name, ABI and body.
```

### 080e55d4 check_deck_banlist_compliance_mode9 -> check_deck_banlist_compliance_mode9

Scope: external_PLATE_only; confidence: high; evidence: Actual explicit Function before, machine body and owned-name propagation catalog

```text
Within check_deck_rule_eligibility, set r0=9, call check_deck_banlist_compliance, and branch to exit_pack_scene_handler. The compliance result in r0 passes through the shared evaluator epilogue. This is a direct dispatcher entry, not a jump-table claim. Preserve this external Function name, ABI and body.
```

### 080e55dc check_deck_banlist_compliance_mode8 -> check_deck_banlist_compliance_mode8

Scope: external_PLATE_only; confidence: high; evidence: Actual explicit Function before, machine body and owned-name propagation catalog

```text
Within check_deck_rule_eligibility, set r0=8, call check_deck_banlist_compliance, and branch to exit_pack_scene_handler. The compliance result in r0 passes through the shared evaluator epilogue. This is a direct dispatcher entry, not a jump-table claim. Preserve this external Function name, ABI and body.
```

### 080e55e4 check_deck_banlist_compliance_mode7 -> check_deck_banlist_compliance_mode7

Scope: external_PLATE_only; confidence: high; evidence: Actual explicit Function before, machine body and owned-name propagation catalog

```text
Within check_deck_rule_eligibility, set r0=7, call check_deck_banlist_compliance, and branch to exit_pack_scene_handler. The compliance result in r0 passes through the shared evaluator epilogue. This is a direct dispatcher entry, not a jump-table claim. Preserve this external Function name, ABI and body.
```

### 080e55ec check_deck_banlist_compliance_mode6 -> check_deck_banlist_compliance_mode6

Scope: external_PLATE_only; confidence: high; evidence: Actual explicit Function before, machine body and owned-name propagation catalog

```text
Within check_deck_rule_eligibility, set r0=6, call check_deck_banlist_compliance, and branch to exit_pack_scene_handler. The compliance result in r0 passes through the shared evaluator epilogue. This is a direct dispatcher entry, not a jump-table claim. Preserve this external Function name, ABI and body.
```

### 080e55f4 check_deck_banlist_compliance_mode5 -> check_deck_banlist_compliance_mode5

Scope: external_PLATE_only; confidence: high; evidence: Actual explicit Function before, machine body and owned-name propagation catalog

```text
Within check_deck_rule_eligibility, set r0=5, call check_deck_banlist_compliance, and branch to exit_pack_scene_handler. The compliance result in r0 passes through the shared evaluator epilogue. This is a direct dispatcher entry, not a jump-table claim. Preserve this external Function name, ABI and body.
```

### 080e55fc fail_pack_with_card_name -> fail_pack_with_card_name

Scope: external_PLATE_only; confidence: high; evidence: Actual explicit Function before, machine body and owned-name propagation catalog

```text
Within check_deck_rule_eligibility, pass its r4 output buffer and the required card ID in r5 to format_required_card_message_to_buf. This writes the localized card-requirement template, not just a plain card name. Then call return_deck_rule_failure to unwind the evaluator frame with r0=0. No predicate is tested here. Preserve this external Function name, ABI and body.
```

### 080e5608 return_pack_handler_success -> return_pack_handler_success

Scope: external_PLATE_only; confidence: high; evidence: Actual explicit Function before, machine body and owned-name propagation catalog

```text
Set r0=1 and fall through to exit_pack_scene_handler at080e560a, which unwinds check_deck_rule_eligibility's shared frame. Success does not return locally to a gate's BL continuation. Preserve this external Function name, ABI and existing body.
```

### 080e560a exit_pack_scene_handler -> exit_pack_scene_handler

Scope: external_PLATE_only; confidence: high; evidence: Actual explicit Function before, machine body and owned-name propagation catalog

```text
Unwind check_deck_rule_eligibility's frame: release8 stack bytes, restore r8/r9 and r4-r7, pop the saved return address and branch to it. Keep r0 as the selected result. The existing Function body also includes a separate palette-callback fragment after this epilogue; preserve all current body ranges. This is not a return to the immediately preceding gate BL. Preserve this external Function name and ABI.
```

## C5与Source闭包

1152地址offset不复用Magician of Faith CID；ATK1499复用CARD_FIELD3_THRESHOLD_1499，DEF1499另建域；FFFF复用CARD_STAT_VALUE_MISSING。旧定义不改。
Registry43条全部APPEND，2163->2206；两主CSV/TXT各25name-only，无新增Fn行、长度或ABI。GNU只增22numeric，地址新增0。
89include旧名/FUNalias只命中asm19；25模块38049WORD逐字节ROM一致。922值扫描SourceWORD命中0；全ROM保留0861970C像素偶合(080E420A)，tb0226整4800B==ROM并跨两个6B pixelpack组，当前E420A入引用0。physical1不擦成0。
Exporter/generated-data79文件旧名命中0，不改menu或资产文本，不造compat alias。历史SourceOnly10不当Current facade。Source363+canonical3未来366。
继承502pins/245ANA/CAMP2/OPP1=750norm、722实际gaps、2joins、148manualWORD/76HWORD=224cells/182physical完整保护。新formatter/pin数量不预判。

## §5.1与历史

无新增§5.1。positive-reference backlog1与R5-F18-PASSWORD-ENTRY-DDDD4-01 OPEN各自继承。

## 证据记录

- DB15-backup: output/refine-run-20261130-f19/root-seg6-db-backup-v1.json (2982 B; SHA256 d91474a6d4e77b2217bc43844be04860121b3c480528e7ecea6f38acaa1d9404)
- R4-intent-precheck: output/refine-run-20261130-f19/f19-seg6-R4-intent-finite-precheck-v1.json (15038 B; SHA256 7c4ebbd1cb0a20edf34a545b9fe865e190867e3c66644170157e9776e809b0fa)
- R5-closure: output/refine-run-20261130-f19/f19-seg6-r5-external-and-source-closure-partial-v3.json (164442 B; SHA256 91e69588000fb91886e702a153d060060a57ef3d85895948d83af2510ffc2934)
- ROM: roms/2343.gba (33554432 B; SHA256 f405c620da05a817a5d63f45a4707b914260fb5802fe519b1e31bf050ba8f524)
- actual_E1: output/refine-run-20261130-f19/root-f19-seg6-full-E1-before-v2.json (1556 B; SHA256 e8b28f0f6c02a254d437eae0fc71c805c45458954ed89a7b52b00da9bc3d2a5f)
- actual_Tiny: output/refine-run-20261130-f19/root-f19-seg6-full-Tiny-before-v2.json (34480615 B; SHA256 b0ac4581ef110e3aae21039b26467f6727a9966dcad8a47c6981533bfec126d2)
- actual_global: output/refine-run-20261130-f19/root-f19-seg6-full-global-named-before-v2.json (50356778 B; SHA256 716f9b3c30ff253756b234b17ac058398fcc222707b32581e2179f51b9e3fa0c)
- actual_native: output/refine-run-20261130-f19/root-f19-seg6-full-native-before-v2.json (157405098 B; SHA256 3906b321798a10d32b25a005beee830d5c42ed62aee5a211bc21651aa5c46f76)
- actual_properties: output/refine-run-20261130-f19/root-f19-seg6-full-properties-before-v2.json (37542940 B; SHA256 65f3420c3a4d8102746f4393b9cae36cc7a76103865bee022534ed63811d19b3)
- before: output/refine-run-20261130-f19/root-f19-seg6-full-before-manifest-v2.json (95304 B; SHA256 33fb02eb4f89a176a9c4cf84f7e2eff1535d068b0cb9c09677d391367da16c7c)
- current-rebinding: output/refine-run-20261130-f19/f19-seg6-current-before-rebinding-partial-v3.json (1549013 B; SHA256 7545945d6bcb6f2b6d32fff0bd0b9d17b82f83c822690ea84d797fcd14c32a74)
- functions: output/refine-run-20261130-f19/f19-seg6-functions-intents-partial-v2.json (26962 B; SHA256 18df806f784df8a212a911687abf9642b91dd59365719dec17778cf4d6f27795)
- id_factory: output/refine-run-20261130-f19/root-f19-seg6-current-ID-factory-evidence-v1.json (357638 B; SHA256 6b20a7ebd7056065374b242e9aa5a91568e2566c05c26ea702bfbb9dcb4e3bd8)
- id_factory_review: output/refine-run-20261130-f19/f19-seg6-current-ID-factory-actual-review-v1.json (21017 B; SHA256 3d8ed0dba80ff94edf2ff749ae243f726c69e28d155dd34b6dadbee734e78e52)
- inherited: output/refine-run-20261130-f19/f19-seg6-inherited-source-vectors-final-v1.json (2098848 B; SHA256 2cea9bb5f0e253423f80fcd0348ac6dc712be09001a8828276b3de66ec9749da)
- inherited-review: output/refine-run-20261130-f19/f19-seg6-inherited-source-vectors-review-v1.json (10444 B; SHA256 9fcce347b49d9dea80613c79a32b9b1b4c4929728c37489c95336371bdb4104b)
- localized-rule-evidence: output/refine-run-20261130-f19/f19-seg6-rule-key-localized-ROM-evidence-v1.json (20800 B; SHA256 45ecac44f59690c8dc847d08a6673fc68de79dcebf4a617edbf33a4fc90c42dd)
- mapping: output/refine-run-20261130-f19/f19-seg6-initial-static-mapping-partial-v2.json (654172 B; SHA256 ebe7080aabaf5765bb970de2218a2c60ea57c1a795115aaa5aaf981db0f1d5dc)
- precheck-closure: output/refine-run-20261130-f19/f19-seg6-listB-fixed-pointer-precheck-closure-review-v1.json (5162 B; SHA256 ad599913a1aa4d57b253e21c4495d0f5f7601918a969cbcb6fa013a618db61d5)
- precision-revision: output/refine-run-20261130-f19/f19-seg6-listB-fixed-inner-pointer-precision-revision-v1.json (11473 B; SHA256 9f8c3294a7d22fac0ab52e08f25ceb045c0789b1b5010b31c3cac0b193f7d3c6)
- predicate-evidence: output/refine-run-20261130-f19/f19-seg6-predicate-whitelists-static-evidence-v1.json (57469 B; SHA256 3079954bc0cabd67b7198c08847c93ca21c98b10abf2eb723591cf629ebf14f4)
- pseudo: output/refine-run-20261130-f19/root-f19-seg6-readonly-Sleigh-evidence-v1.json (10946 B; SHA256 802101d7214c334f866dc45d7781ad9cf47cf8cce533a53b19f9aba9da5be3e3)
- pseudo-physical: output/refine-run-20261130-f19/root-f19-seg6-readonly-decode-query-v1-physical.json (8515 B; SHA256 0b1e1fa853c65a25a62026266149f08ff86790654ada0b20bc97e7a5e632a19a)
- pseudo-review: output/refine-run-20261130-f19/f19-seg6-readonly-decode-actual-review-v1.json (25465 B; SHA256 28c24d32c9e4fd172c0c59bae5a3d5975b001cec2f92f962ef714441a787d35a)
- r4_intent: output/refine-run-20261130-f19/f19-seg6-effective-R4-intent-spec-v1.json (213062 B; SHA256 268dee522bd066ed84b596d18c6b4a4c9a860ba4361d5876459ea48cc16fec32)
- registry-closure: output/refine-run-20261130-f19/f19-seg6-build-include-and-registry-closure-partial-v3.json (131019 B; SHA256 66324bd890b3a20f67b0e4bc2772e7d365b5db0a39d226ed5af627976f44e7b7)
- scope: output/refine-run-20261130-f19/f19-seg6-complete-extra-scope-request-candidate-v4.json (132103 B; SHA256 eaa6761dc2f378e24690802c06ba40256fa5f97d8e332a1bdd3642d2f51c5d85)
- scope-review: output/refine-run-20261130-f19/f19-seg6-full-scope-before-review-v1.json (56777 B; SHA256 1e9f52b93ce2e5c8d6b38a75a51122757cb94f7d08f207f93f0078dae593084a)
- sdk_effects: output/refine-run-20261130-f19/root-f19-seg6-conditional-sdk-effects-v1.json (66792 B; SHA256 68a6b53182cc3e6811a981713c0c9598ffbf276f3cc81741aa8e381f309b6d97)
- sdk_review: output/refine-run-20261130-f19/f19-seg6-conditional-sdk-actual-review-v1.json (25312 B; SHA256 87d6af8117d23324fdc1558c3dbb8fe2b51c5573d39b9c74eb4a54c59d542c4b)
- source-baseline: output/refine-run-20261130-f19/root-source-baseline-f19seg6.json (91821 B; SHA256 4953eff608fd03b4dfa3d08fc6c427c92a1d5dddf3a65523b0e5d631656106cb)
- stat-evidence: output/refine-run-20261130-f19/f19-seg6-card-stat-consumer-evidence-partial-v1.json (15646 B; SHA256 36cd5879b8776a158c8cd5e210a6d5ef11e7ed20181caf38f03e57198a1dbd29)
- value-propagation: output/refine-run-20261130-f19/f19-seg6-source-label-function-value-propagation-scan-v2.json (213628 B; SHA256 8f0cb17ab84c1aa264bd9b589adb177e0619b95d0bb12cff9d2db16380748e67)
- words: output/refine-run-20261130-f19/f19-seg6-ordinary-word-intents-partial-v1.json (373667 B; SHA256 2774f87fd6d615a5a8c4f41e743ac031c37f365a584c0000dc5ba3d84725f2d7)
- zero-current: output/refine-run-20261130-f19/f19-seg6-current-zero54-shared-exit-flow-evidence-v1.json (99241 B; SHA256 e6da1cd703ac483547f653b299f58e959f2cea57548a899c4e4ffee08234905f)
- zero-proof: output/refine-run-20261130-f19/f19-seg6-structured-zero-refscan-partial-v1.json (82831 B; SHA256 9c83bcadd968eafb25d85bd00035fc701934fb1e1224f3809dfc52f48f37ac0a)

## 求助

none；独审前不授任何生产执行。
