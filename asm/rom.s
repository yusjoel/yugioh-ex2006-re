@ 选择 Unified Assembler Syntax（统一汇编语法）
@ unified 语法让 ARM 与 Thumb 指令在同一套语法规则下书写/解析，更通用。
	.syntax unified

@ 宏定义（deck_entry、banlist_entry、deck_card 等）
	.include "include/macros.inc"

@ 常量符号（EWRAM/IWRAM 变量地址，依据 Data Crystal RAM map）
	.include "constants/ewram.inc"
	.include "constants/iwram.inc"

@ GBA MMIO 寄存器（依据 refs/gba-ghidra-loader mapIO()）
	.include "constants/gba_io.inc"

@ GBA 内存区基址常量（VRAM/OBJ tile/PALRAM/OAM；BG VRAM 簇 OBJ_TILE_VRAM_BASE 用）
	.include "constants/gba_mem.inc"

@ GBA 中断 IRQ flag/掩码常量（IntrMain 优先级扫描/嵌套掩码用）
	.include "constants/gba_intr.inc"

@ demo scene (gDemoState) 字段掩码/初值常量（0x13510..0x14398 demo 场景簇用）
	.include "constants/demo_state.inc"

@ GL blend/brightness (gGlBlendState) 位掩码/控制字常量（0x14600..0x14a10 GL 簇用）
	.include "constants/gl_blend.inc"

@ GL 主状态 (gGlState) palette/OAM 簇 cpu_set 控制字（0x1510c..0x1522c GL 簇用）
	.include "constants/gl_state.inc"

@ GL_Scrollbar 字段位掩码/控制字（0x15384..0x155f4 scrollbar 簇用）
	.include "constants/gl_scrollbar.inc"

@ NNS G2D 资源块 FourCC tag（0x16140 find_gfx_entry_by_tag 簇用）
	.include "constants/g2d_tags.inc"

@ 硬件 OAM 项字段位掩码（0x15954 cell-anim OAM 构建簇用）
	.include "constants/oam_attr.inc"

@ ROM 区域/语言检测（0x080000ae game-code + gSettings language_id）
	.include "constants/rom_region.inc"

@ GFX 资源 BGDT/OBJD → state struct attr 字段位掩码（0x165bc apply_bgdt 簇用）
	.include "constants/gfx_resource.inc"

@ 名字输入 / banlist 页面常量（BG CNT init / cpuset 控制字 / gSettings offset; 0x171ec 簇用）
	.include "constants/name_input.inc"

@ Card Info Page BG CNT init / OBJ pal slot / BG-VRAM 写入基址（0x1d448 card_info 簇用）
	.include "constants/card_info.inc"

@ Field spell ATK bonus table index bias + zone-effect ATK penalty (0x08037904 Seg-4a cluster)
	.include "constants/field_spell_bonus.inc"

@ Bit-manipulation algorithm constants (popcount parallel-reduction masks; 0x08030208 cluster)
	.include "constants/bitops.inc"

@ Duel Field display constants (init_duel_field_icon_and_bg_vram / render_win_count; f01 Seg-7 0x20fa8 cluster)
	.include "constants/duel_field.inc"

@ Equip card LP delta penalty constants (s32; distinct from SCORE_DELTA_* ATK/DEF domain; asm/08 Seg-1 cluster)
	.include "constants/equip_lp_delta.inc"

@ ARM CPSR/SPSR 处理器状态位（crt0/IntrMain 模式切换用）
	.include "constants/arm_psr.inc"

@ ROM 数据段 symbol（由 tools/ghidra-labeling/ExportRomLabelsToInc.py 从 Ghidra 导出）
	.include "constants/rom_data.inc"

@ PRNG LCG constants (advance_prng_state LCG multiplier/increment; asm/12 Seg-1)
	.include "constants/prng.inc"
	.include "constants/card_list.inc"

@ file 08 THUMB fn-ptr +1 aliases -- GAS .equ for _cb_1 symbols
@ (asm/08 literal pool slots reference these _1 names; function label + GAS auto-|1 for THUMB)
	.equ check_activation_ctx_zone11_match_cb_1, check_activation_ctx_zone11_match_cb+1
	.equ check_zone_activation_ctx_match_cb_1, check_zone_activation_ctx_match_cb+1
	.equ check_equip_activation_at_slot11_1, check_equip_activation_at_slot11+1
	.equ check_equip_slot_eligible_by_equip_type_1, check_equip_slot_eligible_by_equip_type+1

@ file 13 Seg-5 THUMB function-pointer +1 aliases
	.equ check_equip_opponent_zone11_target_1, check_equip_opponent_zone11_target+1
	.equ check_equip_slot_card_stat8_is_7_1, check_equip_slot_card_stat8_is_7+1
	.equ check_equip_slot_card_field5_is_nonzero_1, check_equip_slot_card_field5_is_nonzero+1
	.equ check_equip_slot_eligibility_extended_1, check_equip_slot_eligibility_extended+1

@ file 13 Seg-6 THUMB function-pointer +1 aliases
	.equ check_equip_slot_by_card_id_dispatch_1, check_equip_slot_by_card_id_dispatch+1
	.equ check_equip_target_slot_state_matches_1, check_equip_target_slot_state_matches+1
	.equ check_equip_target_slot_eligible_for_equip_card_1, check_equip_target_slot_eligible_for_equip_card+1
	.equ check_equip_target_slot_eligible_with_whitelist_1, check_equip_target_slot_eligible_with_whitelist+1
	.equ check_equip_target_slot_eligible_active_card_1, check_equip_target_slot_eligible_active_card+1
	.equ check_equip_target_slot_eligible_with_field_checks_1, check_equip_target_slot_eligible_with_field_checks+1
	.equ check_equip_target_slot_eligible_pair_check_1, check_equip_target_slot_eligible_pair_check+1
	.equ check_equip_target_slot_eligible_via_activation_eval_1, check_equip_target_slot_eligible_via_activation_eval+1


@ file 13 Seg-7 THUMB function-pointer +1 aliases
	.equ check_uria_tribute_slot_eligible_1, check_uria_tribute_slot_eligible+1
	.equ check_hamon_tribute_slot_eligible_1, check_hamon_tribute_slot_eligible+1
	.equ check_anteatereatingant_tribute_slot_eligible_1, check_anteatereatingant_tribute_slot_eligible+1

@ file 13 Seg-8 THUMB function-pointer +1 alias
	.equ check_card_is_archfiend_type_1, check_card_is_archfiend_type+1

@ file 13 Seg-9 THUMB function-pointer +1 aliases
	.equ check_equip_sub_entry_slot_pair_eligible_1, check_equip_sub_entry_slot_pair_eligible+1
	.equ check_moth_evolution_slot_requirement_1, check_moth_evolution_slot_requirement+1
	.equ check_special_summon_slot_requirement_with_pair_exclusions_1, check_special_summon_slot_requirement_with_pair_exclusions+1
	.equ check_gate_guardian_material_slot_requirement_1, check_gate_guardian_material_slot_requirement+1
	.equ check_valkyrion_material_slot_requirement_1, check_valkyrion_material_slot_requirement+1
	.equ check_masked_beast_des_gardius_material_slot_requirement_1, check_masked_beast_des_gardius_material_slot_requirement+1
	.equ check_ancient_gear_castle_counter_slot_requirement_1, check_ancient_gear_castle_counter_slot_requirement+1

@ file 13 Seg-10 THUMB function-pointer +1 aliases
	.equ check_vampire_genesis_or_neo_bubbleman_slot_requirement_1, check_vampire_genesis_or_neo_bubbleman_slot_requirement+1
	.equ check_equip_target_slot_eligible_by_display_code_1, check_equip_target_slot_eligible_by_display_code+1
	.equ check_equip_target_slot_eligible_by_extended_stat_1, check_equip_target_slot_eligible_by_extended_stat+1

@ file 14 Seg-1 THUMB function-pointer +1 aliases
	.equ check_equip_target_slot_in_active_table_1, check_equip_target_slot_in_active_table+1
	.equ check_equip_target_slot_eligible_by_monster_space_1, check_equip_target_slot_eligible_by_monster_space+1
	.equ check_familiar_possessed_summon_slot_eligible_1, check_familiar_possessed_summon_slot_eligible+1
	.equ check_uria_hamon_anteatereatingant_tribute_slot_eligible_1, check_uria_hamon_anteatereatingant_tribute_slot_eligible+1
@ file 14 Seg-7 THUMB function-pointer +1 aliases
	.equ accept_slot_scan_candidate_unconditionally_1, accept_slot_scan_candidate_unconditionally+1
	.equ check_spell_equip_zone_field6_match_1, check_spell_equip_zone_field6_match+1
@ 把符号 Start 声明为全局可见，这样链接器在链接阶段就能找到它作为程序入口点。
	.global Start

@ 切换到 .text 代码段，所有后续的指令和数据都会放在这个段中，直到遇到下一个段声明。
	.text

@ 接下来按 ARM state（32-bit ARM 指令） 来汇编，而不是 Thumb（16-bit 为主）。
	.arm

Start:
	.include "asm/crt0.s"

	.include "asm/includes.inc"

@ ── 大卡图数据段（原在 all.s 末尾，移出以保持 all.s 纯代码）───────────────
@ ROM 偏移 0x4C7638 - 0x1000000，共约 11.5 MB
sound_timer0_reload_values_tail:  @ 0x084c7638
    .word 0x0000fc64
    .word 0x0000fbd8
    .word 0x0000fb1a
    .word 0x0000f9c4
sound_channel_dma_slot_map:  @ 0x084c7648
    .byte 0, 0, 0, 0, 11, 10, 9, 8
sound_channel_mode_slot_order:  @ 0x084c7650
    .byte 0, 1, 2, 3, 4, 5, 6, 7
    .byte 0, 1, 2, 3, 7, 4, 5, 6
    .byte 0, 1, 2, 3, 6, 7, 4, 5
    .byte 0, 1, 2, 3, 5, 6, 7, 4
sound_channel_mode_command_map:  @ 0x084c7670
    .byte 0, 1, 2, 3, 4, 5, 6, 7
    .byte 8, 9, 10, 11, 12, 13, 14, 15
    .byte 0, 8, 1, 9, 2, 10, 3, 11
    .byte 4, 12, 5, 13, 6, 14, 7, 15
    .byte 0, 4, 8, 12, 1, 5, 9, 13
    .byte 2, 6, 10, 14, 3, 7, 11, 15
    .byte 0, 2, 4, 6, 8, 10, 12, 14
    .byte 1, 3, 5, 7, 9, 11, 13, 15
sound_sample_timer_rate_q12_scales:  @ 0x084c76b0
    .hword 4096, 4742, 5461, 6436, 8192
    .incbin "roms/2343.gba", 0x4C76BA, 0x6
	.include "data/card-image-palettes.s"           @ 0x4C76C0..0x510440  2331 × 128 B 卡图调色板
pack_banner_obj_palette:
	.incbin "graphics/bin/pack-banners/palettes/pack_banner_palette.bin"  @ 0x510440..0x510640 pack banner OBJ 调色板 (256色, 512B)
	.include "data/card-image-tiles.s"              @ 0x510640..0xFBC080  2331 × 4800 B 6bpp tile 数据

@ card-medium-frame tile 数据（ROM偏移 0x0FBC080 - 0x1326280）
@ 2331 tile_block × 1536 B = 0x36A200；32×48 8bpp 带框卡 sprite
@ 加载函数 FUN_080c2d24；与 card-mini-frame 共享索引表 0x095B5C00
	.include "data/card-medium-frame.s"

@ card-mini-frame tile 数据（ROM偏移 0x1326280 - 0x15B5BFF）
@ 2331 tile_block × 1152 B = 0x28F980，末尾紧接 card-image-index.s
	.include "data/card-mini-frame.s"

@ 卡牌大图索引表（ROM偏移 0x15B5C00 - 0x15B7CCB）
@ 2099 cards × 2 × u16 = 8396 B = 0x20CC（card_id 0..2098）
	.include "data/card-image-index.s"

@ Cards IDs Array（ROM偏移 0x15B7CCC - 0x15B94CB）
@ 3072 × u16 = 6144 B = 0x1800（internal_card_id 4007..7078 → card_id）
@ Data Crystal ROM map function 0x080EE76C 验证
	.include "data/cards-ids-array.s"

@ 卡牌密码表（加密）（ROM偏移 0x15B94CC - 0x15BB593）
@ 2098 × u32 = 8,392 B；table[cid] XOR key(cid) = passcode_bcd
@   key(cid) = ((cid * 0x343FD + 0x269EC3) >> 16) | 0x9EC30000  （Borland rand LCG）
@ 解密器 FUN_080ef370 / 逆查 FUN_080ef38c
	.include "data/card-passcodes.s"

@ 卡牌名称统一区（ROM 偏移 0x15BB594 - 0x15FFF0B，共 280,952 字节）
@ 合并 card-names + card-name-pointer-table:
@   1. card_names_table        0x15BB594 - 0x15F3A5B (230,600 B)
@      2054 master 条目 × 6 langs (XX/EN/DE/FR/IT/ES)，CP1252，2B 对齐；alt-art 共享 master
@   2. card_name_pointer_table 0x15F3A5C - 0x15FFF0B (50,352 B = 2098 × 6 × u32)
@      Lookup: name_addr = card_names_table + ptr[card_id*6 + lang_id]（Data Crystal 0x080EE968）
@ 末 u32 指向 card-descriptions 文本池起点
	.include "data/card-names.s"

@ 卡牌描述统一区（ROM偏移 0x15FFF0C - 0x18169B8，共 2,190,508 字节）
@ 合并 card-effect-text + card-descriptions: text pool (2098 卡 × 6 langs null-terminated)
@ + card_desc_data (cid=0..2052 × 6 u32) + card_desc_ptr_table (cid=2053..2097 × 6 u32)
@ 末 u32 (cid=2097 ES offset) 高 2 B 与 card_stats[0].zero0 字节重叠
	.include "data/card-descriptions.s"

@ 卡牌属性数据表（ROM偏移 0x18169B8 - 0x18325FF）
@ 5170 条记录 (首条 20 B 少 zero0 字段由上游 Section C 提供; 其余 5169 条 × 22 B)
	.include "data/card-stats.s"

@ 后 16MB 第一段前半 seg-C：ROM偏移 0x1832602 - 0x1850B1B（属性表后，HUD 前）
@ 内嵌 HUD 元素 + 外场 tile image 指针表已拆出
@ seg-C pre-segment (to card_digit_glyph_data @ 0x0984f54c)
    .incbin "roms/2343.gba", 0x1832602, 0x17DF6
extended_card_flag_record_count:
    .hword 0x0a58
    .incbin "roms/2343.gba", 0x184A3FA, 0x2B32
card_type_palette_default:
    .hword 0x03e0, 0x52d6, 0x2508, 0x358a, 0x41cd, 0x5251, 0x57bf, 0x57df
    .hword 0x63df, 0x3611, 0x435d, 0x2a36, 0x375e, 0x373d, 0x331c, 0x3296
card_type_palette_group1:
    .hword 0x03e0, 0x52d6, 0x2508, 0x358a, 0x41cd, 0x5251, 0x46dc, 0x46da
    .hword 0x46da, 0x0114, 0x05ba, 0x090e, 0x05ba, 0x0198, 0x0998, 0x0114
card_type_palette_group3:
    .hword 0x03e0, 0x52d6, 0x2508, 0x358a, 0x41cd, 0x5251, 0x729a, 0x76ba
    .hword 0x7add, 0x414d, 0x7218, 0x5151, 0x69d6, 0x65b6, 0x61b5, 0x3618
card_type_palette_group2:
    .hword 0x03e0, 0x52d6, 0x2508, 0x358a, 0x41cd, 0x5251, 0x7291, 0x72b1
    .hword 0x76d2, 0x4546, 0x69c6, 0x5142, 0x69c6, 0x69a4, 0x69a0, 0x25b1
card_type_palette_spell:
    .hword 0x03e0, 0x52d6, 0x2508, 0x358a, 0x41cd, 0x5251, 0x6395, 0x67b6
    .hword 0x73d9, 0x3626, 0x530c, 0x3621, 0x46c8, 0x42c4, 0x3ac0, 0x29d5
card_type_palette_trap:
    .hword 0x03e0, 0x52d6, 0x2508, 0x358a, 0x41cd, 0x5251, 0x66df, 0x6adf
    .hword 0x6b1f, 0x3935, 0x499c, 0x45b6, 0x51bd, 0x51bd, 0x51dd, 0x2a3a
card_type_palette_out_of_range:
    .hword 0x03e0, 0x52d6, 0x2508, 0x358a, 0x41cd, 0x5251, 0x5bdf, 0x67ff
    .hword 0x73ff, 0x52d8, 0x5bdf, 0x471a, 0x5bdf, 0x53df, 0x47bf, 0x4b5c
    .incbin "roms/2343.gba", 0x184D00C, 0x2540
card_digit_glyph_data:                               @ 0x0984f54c (0x50 B, 6 ROM refs; 10 decimal digit bitmaps, 8B/glyph, 7px wide)
	.incbin "roms/2343.gba", 0x184F54C, 0x50         @ 10 digits x 8B/glyph
card_label_glyph_buf:                                @ 0x0984f59c (0x30 B, 3 ROM refs; label glyph buffer for LEVEL/ATK/DEF JP bitmaps)
	.incbin "roms/2343.gba", 0x184F59C, 0x30         @ label glyph data
card_glyph_table_3:                                  @ 0x0984f5cc (0x1550 B, 2 ROM refs; glyph table 3, consumed by file-C modules)
	.incbin "roms/2343.gba", 0x184F5CC, 0x1550       @ glyph table 3 body (to blob end 0x1850B1C; 0x1cf4a+0x50+0x30+0x1550=0x1e51a)
hud_life_points_font:
	.incbin "graphics/bin/duel-field/tiles/hud_life_points_font.bin"          @ 0x1850B1C, 0xAC0
hud_phase_highlights_palette:
	.incbin "graphics/bin/duel-field/palettes/hud_phase_highlights_palette.bin"  @ 0x18515DC, 0x20
hud_gap_tiles:
	.incbin "graphics/bin/duel-field/tiles/hud_gap_tiles.bin"                 @ 0x18515FC, 0x400（HUD gap 4bpp tile sheet）
hud_phases_highlight:
	.incbin "graphics/bin/duel-field/tiles/hud_phases_highlight.bin"          @ 0x18519FC, 0x3634（至 0x1855030）
@ 外场 tile image 指针表 @ 0x1855030, 7 × u32 (6 modes + sentinel)
duel_field_outer_tile_pointers:
	.word campaign_outer_image          @ 0x0985504C
	.word link_outer_image              @ 0x09855A2C
	.word puzzle_outer_image            @ 0x0985600C
	.word limited_outer_image           @ 0x098567EC
	.word theme_outer_image             @ 0x098575CC
	.word survival_outer_image          @ 0x09857FAC
	.word duel_field_outer_extra_tiles  @ 0x0985878C (sentinel)

@ ── 外场图块数据（6种决斗模式，大小各异）──────────────────────────────
@ duel_field_outer_tile_pointers @ 0x1855030 已拆出,指向本段 6 个 base + 1 sentinel
@ Campaign（战役）外场图块，ROM 0x185504C，0x9E0 字节（80 图块）
campaign_outer_image:
	.incbin "graphics/bin/duel-field/tiles/campaign_outer_image.bin"
@ Link Duel（联机）外场图块，ROM 0x1855A2C，0x5E0 字节（47 图块）
link_outer_image:
	.incbin "graphics/bin/duel-field/tiles/link_outer_image.bin"
@ Duel Puzzle（谜题）外场图块，ROM 0x185600C，0x7E0 字节（63 图块）
puzzle_outer_image:
	.incbin "graphics/bin/duel-field/tiles/puzzle_outer_image.bin"
@ Limited Duel（限定）外场图块，ROM 0x18567EC，0xDE0 字节（111 图块）
limited_outer_image:
	.incbin "graphics/bin/duel-field/tiles/limited_outer_image.bin"
@ Theme Duel（主题）外场图块，ROM 0x18575CC，0x9E0 字节（80 图块）
theme_outer_image:
	.incbin "graphics/bin/duel-field/tiles/theme_outer_image.bin"
@ Survival Mode（生存）外场图块，ROM 0x1857FAC，0x7E0 字节（63 图块）
survival_outer_image:
	.incbin "graphics/bin/duel-field/tiles/survival_outer_image.bin"

@ 外场 extra tile sheet + 外场调色板指针表
@ ROM 0x185878C - 0x1859388，0xBFC 字节
duel_field_outer_extra_tiles:
	.incbin "graphics/bin/duel-field/tiles/duel_field_outer_extra_tiles.bin"      @ 0x185878C, 0xBE0（~95 tiles 4bpp）

@ 外场调色板指针表 @ 0x185936C, 7 × u32 (6 modes + sentinel)
duel_field_outer_palette_pointers:
	.word campaign_outer_palette        @ 0x09859388
	.word link_outer_palette            @ 0x098593C8
	.word puzzle_outer_palette          @ 0x09859408
	.word limited_outer_palette         @ 0x09859448
	.word theme_outer_palette           @ 0x09859488
	.word survival_outer_palette        @ 0x098594C8
	.word duel_field_extra_palette      @ 0x09859508 (sentinel)

@ ── 外场调色板（6种模式，每个 0x40 字节 = 2个子调色板）────────────────
@ 调色板槽位 9–10 加载进 BG 调色板 RAM；Tilemap 条目主要引用槽位 9
campaign_outer_palette:
	.incbin "graphics/bin/duel-field/palettes/campaign_outer_palette.bin"
link_outer_palette:
	.incbin "graphics/bin/duel-field/palettes/link_outer_palette.bin"
puzzle_outer_palette:
	.incbin "graphics/bin/duel-field/palettes/puzzle_outer_palette.bin"
limited_outer_palette:
	.incbin "graphics/bin/duel-field/palettes/limited_outer_palette.bin"
theme_outer_palette:
	.incbin "graphics/bin/duel-field/palettes/theme_outer_palette.bin"
survival_outer_palette:
	.incbin "graphics/bin/duel-field/palettes/survival_outer_palette.bin"

@ 额外 palette (2×16 色) + LP/阶段 Tilemap 指针表
@ ROM 0x1859508 - 0x1859563，0x5C 字节
duel_field_extra_palette:
	.incbin "graphics/bin/duel-field/palettes/duel_field_extra_palette.bin"      @ 0x1859508, 0x40（2×16 色）

@ LP/阶段 Tilemap 指针表 @ 0x1859548, 7 × u32 (6 modes + sentinel)
hud_phases_tilemap_pointers:
	.word campaign_outer_lp_tilemap     @ 0x09859564
	.word link_outer_lp_tilemap         @ 0x09859A14
	.word puzzle_outer_lp_tilemap       @ 0x09859EC4
	.word limited_outer_lp_tilemap      @ 0x0985A374
	.word theme_outer_lp_tilemap        @ 0x0985A824
	.word survival_outer_lp_tilemap     @ 0x0985ACD4
	.word hud_phases_map                @ 0x0985B184 (sentinel)

@ ── LP/阶段显示区 Tilemap（6种模式，每个 0x4B0 字节 = 30×20 图块）──────
@ 与外场 Tilemap 共用同一套外场图块数据和调色板
campaign_outer_lp_tilemap:
	.incbin "graphics/bin/duel-field/tilemaps/campaign_outer_lp_tilemap.bin"
link_outer_lp_tilemap:
	.incbin "graphics/bin/duel-field/tilemaps/link_outer_lp_tilemap.bin"
puzzle_outer_lp_tilemap:
	.incbin "graphics/bin/duel-field/tilemaps/puzzle_outer_lp_tilemap.bin"
limited_outer_lp_tilemap:
	.incbin "graphics/bin/duel-field/tilemaps/limited_outer_lp_tilemap.bin"
theme_outer_lp_tilemap:
	.incbin "graphics/bin/duel-field/tilemaps/theme_outer_lp_tilemap.bin"
survival_outer_lp_tilemap:
	.incbin "graphics/bin/duel-field/tilemaps/survival_outer_lp_tilemap.bin"

@ "Phases Map?" 图块 + 外场 Tilemap 指针表
@ ROM 0x185B184 - 0x185B650，0x4CC 字节
hud_phases_map:
	.incbin "graphics/bin/duel-field/tiles/hud_phases_map.bin"                   @ 0x185B184, 0x4B0

@ 外场 Tilemap 指针表 @ 0x185B634, 7 × u32 (6 modes + sentinel)
duel_field_outer_tilemap_pointers:
	.word campaign_outer_tilemap        @ 0x0985B650
	.word link_outer_tilemap            @ 0x0985BB00
	.word puzzle_outer_tilemap          @ 0x0985BFB0
	.word limited_outer_tilemap         @ 0x0985C460
	.word theme_outer_tilemap           @ 0x0985C910
	.word survival_outer_tilemap        @ 0x0985CDC0
	.word duel_field_common_inner_tilemap  @ 0x0985D270 (sentinel)

@ ── 外场 Tilemap（6种模式，每个 0x4B0 字节 = 30×20 图块）──────────────
campaign_outer_tilemap:
	.incbin "graphics/bin/duel-field/tilemaps/campaign_outer_tilemap.bin"
link_outer_tilemap:
	.incbin "graphics/bin/duel-field/tilemaps/link_outer_tilemap.bin"
puzzle_outer_tilemap:
	.incbin "graphics/bin/duel-field/tilemaps/puzzle_outer_tilemap.bin"
limited_outer_tilemap:
	.incbin "graphics/bin/duel-field/tilemaps/limited_outer_tilemap.bin"
theme_outer_tilemap:
	.incbin "graphics/bin/duel-field/tilemaps/theme_outer_tilemap.bin"
survival_outer_tilemap:
	.incbin "graphics/bin/duel-field/tilemaps/survival_outer_tilemap.bin"

@ 内场公共 Tilemap（所有模式共享，0x4B0 字节 = 30×20 图块）
@ ROM 0x185D270 - 0x185D71F
duel_field_common_inner_tilemap:
	.incbin "graphics/bin/duel-field/tilemaps/duel_field_common_inner_tilemap.bin"

@ ── 内场图块数据（6种模式，每个 0x1680 字节 = 180 图块）────────────────
@ 数据从 0x185D720 开始（紧接内场公共 Tilemap 后），6 × 0x1680 = 0x8D00 字节
@ 代码用 campaign_inner_image + mode * 0x1680 访问,字面量池只引用 base
campaign_inner_image:
	.incbin "graphics/bin/duel-field/tiles/campaign_inner_image.bin"
link_inner_image:
	.incbin "graphics/bin/duel-field/tiles/link_inner_image.bin"
puzzle_inner_image:
	.incbin "graphics/bin/duel-field/tiles/puzzle_inner_image.bin"
limited_inner_image:
	.incbin "graphics/bin/duel-field/tiles/limited_inner_image.bin"
theme_inner_image:
	.incbin "graphics/bin/duel-field/tiles/theme_inner_image.bin"
survival_inner_image:
	.incbin "graphics/bin/duel-field/tiles/survival_inner_image.bin"

@ 第 7 inner tile 变体（0 代码/指针引用; 5×3 卡槽同构 survival_inner_image; 可能未实装 mode）
@ ROM 0x1865E20 - 0x186749F，0x1680 字节
unused_inner_image:
	.incbin "graphics/bin/duel-field/tiles/unused_inner_image.bin"

@ ── 内场调色板（6种模式，每个 0x20 字节 = 1个子调色板）────────────────
@ 代码用 campaign_inner_palette + mode * 0x20 访问,字面量池只引用 base
campaign_inner_palette:
	.incbin "graphics/bin/duel-field/palettes/campaign_inner_palette.bin"
	.incbin "graphics/bin/duel-field/palettes/link_inner_palette.bin"
	.incbin "graphics/bin/duel-field/palettes/puzzle_inner_palette.bin"
	.incbin "graphics/bin/duel-field/palettes/limited_inner_palette.bin"
	.incbin "graphics/bin/duel-field/palettes/theme_inner_palette.bin"
	.incbin "graphics/bin/duel-field/palettes/survival_inner_palette.bin"

@ 后 16MB 第一段剩余：ROM 0x1867560 - 0x188CF2F（内场调色板后,小图标图块前）
	.incbin "roms/2343.gba", 0x1867560, 0x259D0

@ ── 小图标图块 + 调色板 (131 个 icon, tiles 紧接 palettes)──────────────────
@ tiles    ROM 0x188CF30..0x1896290  (131 × 0x120 = 0x9360 B)
@ palettes ROM 0x1896290..0x18972F0  (131 × 0x20  = 0x1060 B)
@ 玩家 + 对手 + 其他角色,具体语义待逆向 mapping;暂用 icon_NNN 命名
icon_tiles_base:
	.incbin "graphics/bin/icons/tiles/icon_000.bin"
	.incbin "graphics/bin/icons/tiles/icon_001.bin"
	.incbin "graphics/bin/icons/tiles/icon_002.bin"
	.incbin "graphics/bin/icons/tiles/icon_003.bin"
	.incbin "graphics/bin/icons/tiles/icon_004.bin"
	.incbin "graphics/bin/icons/tiles/icon_005.bin"
	.incbin "graphics/bin/icons/tiles/icon_006.bin"
	.incbin "graphics/bin/icons/tiles/icon_007.bin"
	.incbin "graphics/bin/icons/tiles/icon_008.bin"
	.incbin "graphics/bin/icons/tiles/icon_009.bin"
	.incbin "graphics/bin/icons/tiles/icon_010.bin"
	.incbin "graphics/bin/icons/tiles/icon_011.bin"
	.incbin "graphics/bin/icons/tiles/icon_012.bin"
	.incbin "graphics/bin/icons/tiles/icon_013.bin"
	.incbin "graphics/bin/icons/tiles/icon_014.bin"
	.incbin "graphics/bin/icons/tiles/icon_015.bin"
	.incbin "graphics/bin/icons/tiles/icon_016.bin"
	.incbin "graphics/bin/icons/tiles/icon_017.bin"
	.incbin "graphics/bin/icons/tiles/icon_018.bin"
	.incbin "graphics/bin/icons/tiles/icon_019.bin"
	.incbin "graphics/bin/icons/tiles/icon_020.bin"
	.incbin "graphics/bin/icons/tiles/icon_021.bin"
	.incbin "graphics/bin/icons/tiles/icon_022.bin"
	.incbin "graphics/bin/icons/tiles/icon_023.bin"
	.incbin "graphics/bin/icons/tiles/icon_024.bin"
	.incbin "graphics/bin/icons/tiles/icon_025.bin"
	.incbin "graphics/bin/icons/tiles/icon_026.bin"
	.incbin "graphics/bin/icons/tiles/icon_027.bin"
	.incbin "graphics/bin/icons/tiles/icon_028.bin"
	.incbin "graphics/bin/icons/tiles/icon_029.bin"
	.incbin "graphics/bin/icons/tiles/icon_030.bin"
	.incbin "graphics/bin/icons/tiles/icon_031.bin"
	.incbin "graphics/bin/icons/tiles/icon_032.bin"
	.incbin "graphics/bin/icons/tiles/icon_033.bin"
	.incbin "graphics/bin/icons/tiles/icon_034.bin"
	.incbin "graphics/bin/icons/tiles/icon_035.bin"
	.incbin "graphics/bin/icons/tiles/icon_036.bin"
	.incbin "graphics/bin/icons/tiles/icon_037.bin"
	.incbin "graphics/bin/icons/tiles/icon_038.bin"
	.incbin "graphics/bin/icons/tiles/icon_039.bin"
	.incbin "graphics/bin/icons/tiles/icon_040.bin"
	.incbin "graphics/bin/icons/tiles/icon_041.bin"
	.incbin "graphics/bin/icons/tiles/icon_042.bin"
	.incbin "graphics/bin/icons/tiles/icon_043.bin"
	.incbin "graphics/bin/icons/tiles/icon_044.bin"
	.incbin "graphics/bin/icons/tiles/icon_045.bin"
	.incbin "graphics/bin/icons/tiles/icon_046.bin"
	.incbin "graphics/bin/icons/tiles/icon_047.bin"
	.incbin "graphics/bin/icons/tiles/icon_048.bin"
	.incbin "graphics/bin/icons/tiles/icon_049.bin"
	.incbin "graphics/bin/icons/tiles/icon_050.bin"
	.incbin "graphics/bin/icons/tiles/icon_051.bin"
	.incbin "graphics/bin/icons/tiles/icon_052.bin"
	.incbin "graphics/bin/icons/tiles/icon_053.bin"
	.incbin "graphics/bin/icons/tiles/icon_054.bin"
	.incbin "graphics/bin/icons/tiles/icon_055.bin"
	.incbin "graphics/bin/icons/tiles/icon_056.bin"
	.incbin "graphics/bin/icons/tiles/icon_057.bin"
	.incbin "graphics/bin/icons/tiles/icon_058.bin"
	.incbin "graphics/bin/icons/tiles/icon_059.bin"
	.incbin "graphics/bin/icons/tiles/icon_060.bin"
	.incbin "graphics/bin/icons/tiles/icon_061.bin"
	.incbin "graphics/bin/icons/tiles/icon_062.bin"
	.incbin "graphics/bin/icons/tiles/icon_063.bin"
	.incbin "graphics/bin/icons/tiles/icon_064.bin"
	.incbin "graphics/bin/icons/tiles/icon_065.bin"
	.incbin "graphics/bin/icons/tiles/icon_066.bin"
	.incbin "graphics/bin/icons/tiles/icon_067.bin"
	.incbin "graphics/bin/icons/tiles/icon_068.bin"
	.incbin "graphics/bin/icons/tiles/icon_069.bin"
	.incbin "graphics/bin/icons/tiles/icon_070.bin"
	.incbin "graphics/bin/icons/tiles/icon_071.bin"
	.incbin "graphics/bin/icons/tiles/icon_072.bin"
	.incbin "graphics/bin/icons/tiles/icon_073.bin"
	.incbin "graphics/bin/icons/tiles/icon_074.bin"
	.incbin "graphics/bin/icons/tiles/icon_075.bin"
	.incbin "graphics/bin/icons/tiles/icon_076.bin"
	.incbin "graphics/bin/icons/tiles/icon_077.bin"
	.incbin "graphics/bin/icons/tiles/icon_078.bin"
	.incbin "graphics/bin/icons/tiles/icon_079.bin"
	.incbin "graphics/bin/icons/tiles/icon_080.bin"
	.incbin "graphics/bin/icons/tiles/icon_081.bin"
	.incbin "graphics/bin/icons/tiles/icon_082.bin"
	.incbin "graphics/bin/icons/tiles/icon_083.bin"
	.incbin "graphics/bin/icons/tiles/icon_084.bin"
	.incbin "graphics/bin/icons/tiles/icon_085.bin"
	.incbin "graphics/bin/icons/tiles/icon_086.bin"
	.incbin "graphics/bin/icons/tiles/icon_087.bin"
	.incbin "graphics/bin/icons/tiles/icon_088.bin"
	.incbin "graphics/bin/icons/tiles/icon_089.bin"
	.incbin "graphics/bin/icons/tiles/icon_090.bin"
	.incbin "graphics/bin/icons/tiles/icon_091.bin"
	.incbin "graphics/bin/icons/tiles/icon_092.bin"
	.incbin "graphics/bin/icons/tiles/icon_093.bin"
	.incbin "graphics/bin/icons/tiles/icon_094.bin"
	.incbin "graphics/bin/icons/tiles/icon_095.bin"
	.incbin "graphics/bin/icons/tiles/icon_096.bin"
	.incbin "graphics/bin/icons/tiles/icon_097.bin"
	.incbin "graphics/bin/icons/tiles/icon_098.bin"
	.incbin "graphics/bin/icons/tiles/icon_099.bin"
	.incbin "graphics/bin/icons/tiles/icon_100.bin"
	.incbin "graphics/bin/icons/tiles/icon_101.bin"
	.incbin "graphics/bin/icons/tiles/icon_102.bin"
	.incbin "graphics/bin/icons/tiles/icon_103.bin"
	.incbin "graphics/bin/icons/tiles/icon_104.bin"
	.incbin "graphics/bin/icons/tiles/icon_105.bin"
	.incbin "graphics/bin/icons/tiles/icon_106.bin"
	.incbin "graphics/bin/icons/tiles/icon_107.bin"
	.incbin "graphics/bin/icons/tiles/icon_108.bin"
	.incbin "graphics/bin/icons/tiles/icon_109.bin"
	.incbin "graphics/bin/icons/tiles/icon_110.bin"
	.incbin "graphics/bin/icons/tiles/icon_111.bin"
	.incbin "graphics/bin/icons/tiles/icon_112.bin"
	.incbin "graphics/bin/icons/tiles/icon_113.bin"
	.incbin "graphics/bin/icons/tiles/icon_114.bin"
	.incbin "graphics/bin/icons/tiles/icon_115.bin"
	.incbin "graphics/bin/icons/tiles/icon_116.bin"
	.incbin "graphics/bin/icons/tiles/icon_117.bin"
	.incbin "graphics/bin/icons/tiles/icon_118.bin"
	.incbin "graphics/bin/icons/tiles/icon_119.bin"
	.incbin "graphics/bin/icons/tiles/icon_120.bin"
	.incbin "graphics/bin/icons/tiles/icon_121.bin"
	.incbin "graphics/bin/icons/tiles/icon_122.bin"
	.incbin "graphics/bin/icons/tiles/icon_123.bin"
	.incbin "graphics/bin/icons/tiles/icon_124.bin"
	.incbin "graphics/bin/icons/tiles/icon_125.bin"
	.incbin "graphics/bin/icons/tiles/icon_126.bin"
	.incbin "graphics/bin/icons/tiles/icon_127.bin"
	.incbin "graphics/bin/icons/tiles/icon_128.bin"
	.incbin "graphics/bin/icons/tiles/icon_129.bin"
	.incbin "graphics/bin/icons/tiles/icon_130.bin"

icon_palettes_base:
	.incbin "graphics/bin/icons/palettes/icon_000.bin"
	.incbin "graphics/bin/icons/palettes/icon_001.bin"
	.incbin "graphics/bin/icons/palettes/icon_002.bin"
	.incbin "graphics/bin/icons/palettes/icon_003.bin"
	.incbin "graphics/bin/icons/palettes/icon_004.bin"
	.incbin "graphics/bin/icons/palettes/icon_005.bin"
	.incbin "graphics/bin/icons/palettes/icon_006.bin"
	.incbin "graphics/bin/icons/palettes/icon_007.bin"
	.incbin "graphics/bin/icons/palettes/icon_008.bin"
	.incbin "graphics/bin/icons/palettes/icon_009.bin"
	.incbin "graphics/bin/icons/palettes/icon_010.bin"
	.incbin "graphics/bin/icons/palettes/icon_011.bin"
	.incbin "graphics/bin/icons/palettes/icon_012.bin"
	.incbin "graphics/bin/icons/palettes/icon_013.bin"
	.incbin "graphics/bin/icons/palettes/icon_014.bin"
	.incbin "graphics/bin/icons/palettes/icon_015.bin"
	.incbin "graphics/bin/icons/palettes/icon_016.bin"
	.incbin "graphics/bin/icons/palettes/icon_017.bin"
	.incbin "graphics/bin/icons/palettes/icon_018.bin"
	.incbin "graphics/bin/icons/palettes/icon_019.bin"
	.incbin "graphics/bin/icons/palettes/icon_020.bin"
	.incbin "graphics/bin/icons/palettes/icon_021.bin"
	.incbin "graphics/bin/icons/palettes/icon_022.bin"
	.incbin "graphics/bin/icons/palettes/icon_023.bin"
	.incbin "graphics/bin/icons/palettes/icon_024.bin"
	.incbin "graphics/bin/icons/palettes/icon_025.bin"
	.incbin "graphics/bin/icons/palettes/icon_026.bin"
	.incbin "graphics/bin/icons/palettes/icon_027.bin"
	.incbin "graphics/bin/icons/palettes/icon_028.bin"
	.incbin "graphics/bin/icons/palettes/icon_029.bin"
	.incbin "graphics/bin/icons/palettes/icon_030.bin"
	.incbin "graphics/bin/icons/palettes/icon_031.bin"
	.incbin "graphics/bin/icons/palettes/icon_032.bin"
	.incbin "graphics/bin/icons/palettes/icon_033.bin"
	.incbin "graphics/bin/icons/palettes/icon_034.bin"
	.incbin "graphics/bin/icons/palettes/icon_035.bin"
	.incbin "graphics/bin/icons/palettes/icon_036.bin"
	.incbin "graphics/bin/icons/palettes/icon_037.bin"
	.incbin "graphics/bin/icons/palettes/icon_038.bin"
	.incbin "graphics/bin/icons/palettes/icon_039.bin"
	.incbin "graphics/bin/icons/palettes/icon_040.bin"
	.incbin "graphics/bin/icons/palettes/icon_041.bin"
	.incbin "graphics/bin/icons/palettes/icon_042.bin"
	.incbin "graphics/bin/icons/palettes/icon_043.bin"
	.incbin "graphics/bin/icons/palettes/icon_044.bin"
	.incbin "graphics/bin/icons/palettes/icon_045.bin"
	.incbin "graphics/bin/icons/palettes/icon_046.bin"
	.incbin "graphics/bin/icons/palettes/icon_047.bin"
	.incbin "graphics/bin/icons/palettes/icon_048.bin"
	.incbin "graphics/bin/icons/palettes/icon_049.bin"
	.incbin "graphics/bin/icons/palettes/icon_050.bin"
	.incbin "graphics/bin/icons/palettes/icon_051.bin"
	.incbin "graphics/bin/icons/palettes/icon_052.bin"
	.incbin "graphics/bin/icons/palettes/icon_053.bin"
	.incbin "graphics/bin/icons/palettes/icon_054.bin"
	.incbin "graphics/bin/icons/palettes/icon_055.bin"
	.incbin "graphics/bin/icons/palettes/icon_056.bin"
	.incbin "graphics/bin/icons/palettes/icon_057.bin"
	.incbin "graphics/bin/icons/palettes/icon_058.bin"
	.incbin "graphics/bin/icons/palettes/icon_059.bin"
	.incbin "graphics/bin/icons/palettes/icon_060.bin"
	.incbin "graphics/bin/icons/palettes/icon_061.bin"
	.incbin "graphics/bin/icons/palettes/icon_062.bin"
	.incbin "graphics/bin/icons/palettes/icon_063.bin"
	.incbin "graphics/bin/icons/palettes/icon_064.bin"
	.incbin "graphics/bin/icons/palettes/icon_065.bin"
	.incbin "graphics/bin/icons/palettes/icon_066.bin"
	.incbin "graphics/bin/icons/palettes/icon_067.bin"
	.incbin "graphics/bin/icons/palettes/icon_068.bin"
	.incbin "graphics/bin/icons/palettes/icon_069.bin"
	.incbin "graphics/bin/icons/palettes/icon_070.bin"
	.incbin "graphics/bin/icons/palettes/icon_071.bin"
	.incbin "graphics/bin/icons/palettes/icon_072.bin"
	.incbin "graphics/bin/icons/palettes/icon_073.bin"
	.incbin "graphics/bin/icons/palettes/icon_074.bin"
	.incbin "graphics/bin/icons/palettes/icon_075.bin"
	.incbin "graphics/bin/icons/palettes/icon_076.bin"
	.incbin "graphics/bin/icons/palettes/icon_077.bin"
	.incbin "graphics/bin/icons/palettes/icon_078.bin"
	.incbin "graphics/bin/icons/palettes/icon_079.bin"
	.incbin "graphics/bin/icons/palettes/icon_080.bin"
	.incbin "graphics/bin/icons/palettes/icon_081.bin"
	.incbin "graphics/bin/icons/palettes/icon_082.bin"
	.incbin "graphics/bin/icons/palettes/icon_083.bin"
	.incbin "graphics/bin/icons/palettes/icon_084.bin"
	.incbin "graphics/bin/icons/palettes/icon_085.bin"
	.incbin "graphics/bin/icons/palettes/icon_086.bin"
	.incbin "graphics/bin/icons/palettes/icon_087.bin"
	.incbin "graphics/bin/icons/palettes/icon_088.bin"
	.incbin "graphics/bin/icons/palettes/icon_089.bin"
	.incbin "graphics/bin/icons/palettes/icon_090.bin"
	.incbin "graphics/bin/icons/palettes/icon_091.bin"
	.incbin "graphics/bin/icons/palettes/icon_092.bin"
	.incbin "graphics/bin/icons/palettes/icon_093.bin"
	.incbin "graphics/bin/icons/palettes/icon_094.bin"
	.incbin "graphics/bin/icons/palettes/icon_095.bin"
	.incbin "graphics/bin/icons/palettes/icon_096.bin"
	.incbin "graphics/bin/icons/palettes/icon_097.bin"
	.incbin "graphics/bin/icons/palettes/icon_098.bin"
	.incbin "graphics/bin/icons/palettes/icon_099.bin"
	.incbin "graphics/bin/icons/palettes/icon_100.bin"
	.incbin "graphics/bin/icons/palettes/icon_101.bin"
	.incbin "graphics/bin/icons/palettes/icon_102.bin"
	.incbin "graphics/bin/icons/palettes/icon_103.bin"
	.incbin "graphics/bin/icons/palettes/icon_104.bin"
	.incbin "graphics/bin/icons/palettes/icon_105.bin"
	.incbin "graphics/bin/icons/palettes/icon_106.bin"
	.incbin "graphics/bin/icons/palettes/icon_107.bin"
	.incbin "graphics/bin/icons/palettes/icon_108.bin"
	.incbin "graphics/bin/icons/palettes/icon_109.bin"
	.incbin "graphics/bin/icons/palettes/icon_110.bin"
	.incbin "graphics/bin/icons/palettes/icon_111.bin"
	.incbin "graphics/bin/icons/palettes/icon_112.bin"
	.incbin "graphics/bin/icons/palettes/icon_113.bin"
	.incbin "graphics/bin/icons/palettes/icon_114.bin"
	.incbin "graphics/bin/icons/palettes/icon_115.bin"
	.incbin "graphics/bin/icons/palettes/icon_116.bin"
	.incbin "graphics/bin/icons/palettes/icon_117.bin"
	.incbin "graphics/bin/icons/palettes/icon_118.bin"
	.incbin "graphics/bin/icons/palettes/icon_119.bin"
	.incbin "graphics/bin/icons/palettes/icon_120.bin"
	.incbin "graphics/bin/icons/palettes/icon_121.bin"
	.incbin "graphics/bin/icons/palettes/icon_122.bin"
	.incbin "graphics/bin/icons/palettes/icon_123.bin"
	.incbin "graphics/bin/icons/palettes/icon_124.bin"
	.incbin "graphics/bin/icons/palettes/icon_125.bin"
	.incbin "graphics/bin/icons/palettes/icon_126.bin"
	.incbin "graphics/bin/icons/palettes/icon_127.bin"
	.incbin "graphics/bin/icons/palettes/icon_128.bin"
	.incbin "graphics/bin/icons/palettes/icon_129.bin"
	.incbin "graphics/bin/icons/palettes/icon_130.bin"

@ ROM 0x18972F0 - 0x1B101AB (f02 Seg-1 carve Host A: 17 labels)
	.incbin "roms/2343.gba", 0x18972F0, 0x508     @ pre-aob_card_tile_src gap
aob_card_tile_src:                              @ 0x098977F8: AOB card tile data (0x2000B)
	.incbin "roms/2343.gba", 0x18977F8, 0x2000
aob_card_pal_src:                               @ 0x098997F8: AOB card palette (0x40B)
	.incbin "roms/2343.gba", 0x18997F8, 0x40
aob_ptnsect_src:                                @ 0x09899838，AOB 资源基址，PTN 段从 +0x10 开始，供 init_aob_ctx_from_resource 使用。
	.incbin "roms/2343.gba", 0x1899838, 0xB3EC4
campaign_bg_pal_src_a:                          @ 0x0994D6FC: campaign BG palette A (0x20B)
	.incbin "roms/2343.gba", 0x194D6FC, 0x20
campaign_bg_pal_src_b:                          @ 0x0994D71C: campaign BG palette B
	.incbin "roms/2343.gba", 0x194D71C, 0x2120
campaign_bg_tile_src:                           @ 0x0994F83C: campaign BG tile data
	.incbin "roms/2343.gba", 0x194F83C, 0x4000
campaign_bg_tilemap_src:                        @ 0x0995383C: campaign BG tilemap
	.incbin "roms/2343.gba", 0x195383C, 0x4B0
pack_deck_b_pal_src:                            @ 0x09953CEC: pack deck_b palette src
	.incbin "roms/2343.gba", 0x1953CEC, 0x2F40
pack_deck_b_tile1_src:                          @ 0x09956C2C: pack deck_b tile 1 src
	.incbin "roms/2343.gba", 0x1956C2C, 0x54000
pack_deck_b_tile3_src:                          @ 0x099AAC2C: pack deck_b tile 3 src
	.incbin "roms/2343.gba", 0x19AAC2C, 0xF420
pack_deck_b_tile2_src:                          @ 0x099BA04C: pack deck_b tile 2 src
	.incbin "roms/2343.gba", 0x19BA04C, 0x54000
pack_deck_b_tilemap_src:                        @ 0x09A0E04C: pack deck_b tilemap src
	.incbin "roms/2343.gba", 0x1A0E04C, 0xC4E0
campaign_bg_pal_src_c:                          @ 0x09A1A52C: campaign BG palette C
	.incbin "roms/2343.gba", 0x1A1A52C, 0x3A80
pack_deck_a_tile1_src:                          @ 0x09A1DFAC: pack deck_a tile 1 src
	.incbin "roms/2343.gba", 0x1A1DFAC, 0x68000
pack_deck_a_tile3_src:                          @ 0x09A85FAC: pack deck_a tile 3 src
	.incbin "roms/2343.gba", 0x1A85FAC, 0x12E40
pack_deck_a_tile2_src:                          @ 0x09A98DEC: pack deck_a tile 2 src
	.incbin "roms/2343.gba", 0x1A98DEC, 0x68000
pack_deck_a_tilemap_src:                        @ 0x09B00DEC: pack deck_a tilemap src
	.incbin "roms/2343.gba", 0x1B00DEC, 0xF3C0  @ tail to host end 0x1B101AB

@ 调色板块（Copy 1），ROM 0x1B101AC–0x1B1200B，7776 字节（27 个对手，每对手 288 字节）
@ 注意：Copy 2（0x1B4FE9C–0x1B51CFB）与本块内容完全相同，引用同一文件
@ 字面量池 0x0802D240 引用本 base（loader 函数指针表 5 项之一）
opponent_palettes_base:
	.incbin "graphics/bin/opponents/palettes/palette_copy1.bin"

@ Top 图块整块，ROM 0x1B1200C–0x1B4800B，221184 字节（27 × 0x2000）
@ 注意：第 20 个对手 Elemental Hero Electrum 图块偏移不规则（0x1B3899C），整段统一保留
@ 字面量池 0x0802D244 引用本 base
opponent_top_tiles_base:
	.incbin "graphics/bin/opponents/tiles/top_tiles_all.bin"

@ Top Tilemap（27 个对手），ROM 0x1B4800C–0x1B4FE9B，每个 0x4B0 字节
@ 字面量池 0x0802D24C 引用本 base
opponent_top_tilemap_base:
	.incbin "graphics/bin/opponents/tilemaps/kuriboh_top_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/scapegoat_top_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/skull_servant_top_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/watapon_top_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/pikeru_top_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/batteryman_c_top_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/ojama_yellow_top_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/goblin_king_top_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/des_frog_top_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/water_dragon_top_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/redd_top_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/vampire_genesis_top_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/infernal_flame_emperor_top_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/ocean_dragon_lord_top_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/helios_duo_megiste_top_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/gilford_the_legend_top_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/dark_eradicator_warlock_top_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/guardian_exode_top_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/goldd_top_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/elemental_hero_electrum_top_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/raviel_top_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/horus_top_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/stronghold_top_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/sacred_phoenix_top_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/cyber_end_dragon_top_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/mirror_match_top_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/copycat_top_tilemap.bin"

@ 调色板块（Copy 2），ROM 0x1B4FE9C–0x1B51CFB，7776 字节（内容与 Copy 1 完全相同）
@ 全 ROM 0 引用：loader 字面量池只引用 Copy 1，本块为冗余副本（仅文档边界标记，不进 rom_data.inc）
opponent_palettes_copy2_unused:
	.incbin "graphics/bin/opponents/palettes/palette_copy1.bin"

@ Bottom 图块整块，ROM 0x1B51CFC–0x1B87CFB，221184 字节（27 × 0x2000）
@ 字面量池 0x0802D248 引用本 base
opponent_bottom_tiles_base:
	.incbin "graphics/bin/opponents/tiles/bottom_tiles_all.bin"

@ Bottom Tilemap（27 个对手），ROM 0x1B87CFC–0x1B8FB8B，每个 0x4B0 字节
@ 字面量池 0x0802D250 引用本 base
opponent_bottom_tilemap_base:
	.incbin "graphics/bin/opponents/tilemaps/kuriboh_bottom_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/scapegoat_bottom_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/skull_servant_bottom_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/watapon_bottom_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/pikeru_bottom_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/batteryman_c_bottom_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/ojama_yellow_bottom_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/goblin_king_bottom_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/des_frog_bottom_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/water_dragon_bottom_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/redd_bottom_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/vampire_genesis_bottom_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/infernal_flame_emperor_bottom_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/ocean_dragon_lord_bottom_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/helios_duo_megiste_bottom_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/gilford_the_legend_bottom_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/dark_eradicator_warlock_bottom_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/guardian_exode_bottom_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/goldd_bottom_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/elemental_hero_electrum_bottom_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/raviel_bottom_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/horus_bottom_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/stronghold_bottom_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/sacred_phoenix_bottom_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/cyber_end_dragon_bottom_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/mirror_match_bottom_tilemap.bin"
	.incbin "graphics/bin/opponents/tilemaps/copycat_bottom_tilemap.bin"

@ 后 16MB 第一段剩余部分：ROM 0x1B8FB8C–0x1DBF019（内嵌英/日字库已拆出）
@ 头段：含 font_jp_sjis_lookup_table @ 0x1BA1524 (3850 B) + count u16 + 其他未识别数据
@ (f02 Seg-1 carve Host B: 8 labels)
	.incbin "roms/2343.gba", 0x1B8FB8C, 0x2648    @ pre-result_screen_pal2_src gap
result_screen_pal2_src:                         @ 0x09B921D4: result screen copy_bytes src (0x20B)
	.incbin "roms/2343.gba", 0x1B921D4, 0x20
result_screen_tile1_src:                        @ 0x09B921F4: result screen tile src 1
	.incbin "roms/2343.gba", 0x1B921F4, 0x800
result_screen_tile2_src:                        @ 0x09B929F4: result screen tile src 2
	.incbin "roms/2343.gba", 0x1B929F4, 0xA90
result_screen_tile3_src:                        @ 0x09B93484: result screen tile src 3
	.incbin "roms/2343.gba", 0x1B93484, 0x3C0
result_screen_tile4_src:                        @ 0x09B93844: result screen tile src 4
	.incbin "roms/2343.gba", 0x1B93844, 0x42E4
pack_default_pal_src:                           @ 0x09B97B28: init_pack_selection default pal src
	.incbin "roms/2343.gba", 0x1B97B28, 0x240
pack_default_tile_src:                          @ 0x09B97D68: init_pack_selection default tile src
	.incbin "roms/2343.gba", 0x1B97D68, 0x4000
pack_default_tilemap_src:                       @ 0x09B9BD68: init_pack_selection default tilemap src
	.incbin "roms/2343.gba", 0x1B9BD68, 0x10C3C  @ tail to host end 0x1BAC9A4

@ 日文字库（4 个 charset 变体，每个 1925 glyph，8bpp 预解码每像素 1 字节）
@ 索引 = (hi & 0xF) << 7 | (lo & 0x7F)；详见 doc/dev/xx-encoding-analysis.md + tools/rom-export/export_font_jp.py
@ ROM 顺序：main_small + outline_small（紧邻配对）→ gap1 → main_large + outline_large → 两个 indexed 1bpp 字形 bank
font_jp_main_small:                                @ 0x1BAC9A4..0x1BDB998 (192500 B = 1925 × 10×10)
	.incbin "graphics/bin/font-jp/main_small.bin"
font_jp_outline_small:                             @ 0x1BDB998..0x1C1F468 (277200 B = 1925 × 12×12)
	.incbin "graphics/bin/font-jp/outline_small.bin"

@ gap1：未识别数据 50052 B（main_small/outline_small 与 main_large/outline_large 之间）
	.incbin "roms/2343.gba", 0x1C1F468, 0xC384     @ 0x1C1F468..0x1C2B7EC

font_jp_main_large:                                @ 0x1C2B7EC..0x1C6F2BC (277200 B = 1925 × 12×12)
	.incbin "graphics/bin/font-jp/main_large.bin"
font_jp_outline_large:                             @ 0x1C6F2BC..0x1CCB490 (377300 B = 1925 × 14×14)
	.incbin "graphics/bin/font-jp/outline_large.bin"

@ 索引单字节字形（1bpp）：256 × 10 行，再接 256 × 12 行。每行 1 字节。
@ 0x1CCB490..0x1CCCA90
font_jp_indexed_glyph_rows_10:
    .incbin "roms/2343.gba", 0x1CCB490, 0xA00
font_jp_indexed_glyph_rows_12:
    .incbin "roms/2343.gba", 0x1CCBE90, 0xC00

@ 英文字库（1bpp 8×8，256 字符，ASCII 直接索引），ROM 0x1CCCA90–0x1CCD28F，2048 B
@ 加载函数 draw_ascii_8x8_glyph_to_buf @ 0x080f1b60；详见 doc/dev/p2-font-location-findings.md
	.include "data/font.s"

name_o_palette_data:                               @ 0x09ccd290 carve H: name_o OAM/BG palette (16 RGB15 colors, 32B)
	.hword 0x0000, 0x7c00, 0x001f, 0x7c1f, 0x83e0, 0xffe0, 0x83ff, 0xffff  @ entries [0..7]
	.hword 0x2108, 0x6000, 0x0018, 0x6018, 0x0300, 0x6300, 0x0318, 0x5294  @ entries [8..15]
name_o_shared_tiles:
@ 共 128 个 4bpp 图块，按 16 列、8 行排列。前 4 个也供独立的 0x80 字节复制使用。
	.word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 0
	.word 0x00222220, 0x02226222, 0x02666662, 0x02266622, 0x02266622, 0x02262622, 0x00222220, 0x00000000  @ tile 1
	.word 0x00000000, 0x00077700, 0x00788070, 0x08700870, 0x08700870, 0x08077700, 0x00888000, 0x00000000  @ tile 2
	.word 0x00000000, 0x00700070, 0x08870780, 0x00887800, 0x00078700, 0x00788870, 0x08800880, 0x00000000  @ tile 3
    .word 0x00000000, 0x00000000, 0x00000000, 0x08777770, 0x08888800, 0x00000000, 0x00000000, 0x00000000  @ tile 4
    .word 0x00088800, 0x00877780, 0x08777778, 0x00877780, 0x00087800, 0x00008000, 0x00000000, 0x00000000  @ tile 5
    .word 0x00000000, 0x00088800, 0x00877780, 0x08777778, 0x00877780, 0x00087800, 0x00008000, 0x00000000  @ tile 6
    .word 0x00000000, 0x00000000, 0x00088800, 0x00877780, 0x08777778, 0x00877780, 0x00087800, 0x00008000  @ tile 7
    .word 0x00000000, 0x00088800, 0x00877780, 0x08777778, 0x00877780, 0x00087800, 0x00008000, 0x00000000  @ tile 8
    .word 0x77777777, 0x91111117, 0x91111117, 0x91111117, 0x91111117, 0x91111117, 0x91111117, 0x99999991  @ tile 9
    .word 0x77777777, 0xa2222227, 0xa2222227, 0xa2222227, 0xa2222227, 0xa2222227, 0xa2222227, 0xaaaaaaa2  @ tile 10
    .word 0x77777777, 0xb3333337, 0xb3333337, 0xb3333337, 0xb3333337, 0xb3333337, 0xb3333337, 0xbbbbbbb3  @ tile 11
    .word 0x77777777, 0xc4444447, 0xc4444447, 0xc4444447, 0xc4444447, 0xc4444447, 0xc4444447, 0xccccccc4  @ tile 12
    .word 0x77777777, 0xd5555557, 0xd5555557, 0xd5555557, 0xd5555557, 0xd5555557, 0xd5555557, 0xddddddd5  @ tile 13
    .word 0x77777777, 0xe6666667, 0xe6666667, 0xe6666667, 0xe6666667, 0xe6666667, 0xe6666667, 0xeeeeeee6  @ tile 14
    .word 0x77777777, 0x88888887, 0xffffff87, 0xffffff87, 0x77777777, 0x88878888, 0xff87ffff, 0xff87ffff  @ tile 15
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 16
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 17
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 18
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 19
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 20
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 21
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 22
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 23
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 24
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 25
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 26
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 27
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 28
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 29
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 30
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 31
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 32
    .word 0x00077000, 0x00077000, 0x00077000, 0x00077000, 0x00000000, 0x00077000, 0x00077000, 0x00000000  @ tile 33
    .word 0x00077077, 0x00077077, 0x00070070, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 34
    .word 0x00700700, 0x07777700, 0x00700770, 0x00700700, 0x07777700, 0x00700770, 0x00700700, 0x00000000  @ tile 35
    .word 0x00777770, 0x07707077, 0x00007077, 0x00777770, 0x07707000, 0x07707077, 0x00777770, 0x00000000  @ tile 36
    .word 0x00000000, 0x07007770, 0x00707070, 0x00077770, 0x07777000, 0x07070700, 0x07770070, 0x00000000  @ tile 37
    .word 0x00077700, 0x00770770, 0x00077700, 0x00007770, 0x07077077, 0x00770077, 0x07077770, 0x00000000  @ tile 38
    .word 0x00000077, 0x00000077, 0x00000070, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 39
    .word 0x00000770, 0x00000077, 0x00000077, 0x00000077, 0x00000077, 0x00000077, 0x00000770, 0x00000000  @ tile 40
    .word 0x00770000, 0x07700000, 0x07700000, 0x07700000, 0x07700000, 0x07700000, 0x00770000, 0x00000000  @ tile 41
    .word 0x00000000, 0x00000000, 0x00007000, 0x00707070, 0x00077700, 0x00707070, 0x00007000, 0x00000000  @ tile 42
    .word 0x00000000, 0x00000000, 0x00007000, 0x00007000, 0x00777770, 0x00007000, 0x00007000, 0x00000000  @ tile 43
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000077, 0x00000077, 0x00000070  @ tile 44
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00777770, 0x00000000, 0x00000000, 0x00000000  @ tile 45
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000077, 0x00000077, 0x00000000  @ tile 46
    .word 0x07000000, 0x07700000, 0x00770000, 0x00077000, 0x00007700, 0x00000770, 0x00000077, 0x00000000  @ tile 47
    .word 0x00777770, 0x07700077, 0x07700077, 0x07700077, 0x07700077, 0x07700077, 0x00777770, 0x00000000  @ tile 48
    .word 0x00077000, 0x00077700, 0x00077770, 0x00077000, 0x00077000, 0x00077000, 0x00077000, 0x00000000  @ tile 49
    .word 0x00777770, 0x07700077, 0x07700077, 0x00777000, 0x00007770, 0x00000077, 0x07777777, 0x00000000  @ tile 50
    .word 0x00777770, 0x07700077, 0x07700000, 0x00777000, 0x07700000, 0x07700077, 0x00777770, 0x00000000  @ tile 51
    .word 0x00770000, 0x00777000, 0x00777700, 0x00770770, 0x00770077, 0x07777777, 0x00770000, 0x00000000  @ tile 52
    .word 0x07777777, 0x00000077, 0x00000077, 0x00777777, 0x07700000, 0x07700077, 0x00777770, 0x00000000  @ tile 53
    .word 0x00777770, 0x07700077, 0x00000077, 0x00777777, 0x07700077, 0x07700077, 0x00777770, 0x00000000  @ tile 54
    .word 0x07777777, 0x07770000, 0x00777000, 0x00077700, 0x00007700, 0x00007700, 0x00007700, 0x00000000  @ tile 55
    .word 0x00777770, 0x07700077, 0x07700077, 0x00777770, 0x07700077, 0x07700077, 0x00777770, 0x00000000  @ tile 56
    .word 0x00777770, 0x07700077, 0x07700077, 0x07777770, 0x07700000, 0x07700077, 0x00777770, 0x00000000  @ tile 57
    .word 0x00000000, 0x00000000, 0x00077000, 0x00077000, 0x00000000, 0x00077000, 0x00077000, 0x00000000  @ tile 58
    .word 0x00000000, 0x00000000, 0x00077000, 0x00077000, 0x00000000, 0x00077000, 0x00077000, 0x00070000  @ tile 59
    .word 0x00000000, 0x00770000, 0x00007700, 0x00000077, 0x00000077, 0x00007700, 0x00770000, 0x00000000  @ tile 60
    .word 0x00000000, 0x00000000, 0x00777770, 0x00000000, 0x00000000, 0x00777770, 0x00000000, 0x00000000  @ tile 61
    .word 0x00000000, 0x00000077, 0x00007700, 0x00770000, 0x00770000, 0x00007700, 0x00000077, 0x00000000  @ tile 62
    .word 0x00777770, 0x07700077, 0x07700000, 0x00777000, 0x00077000, 0x00000000, 0x00077000, 0x00000000  @ tile 63
    .word 0x00777770, 0x07700077, 0x07077007, 0x07070707, 0x07077707, 0x00770077, 0x00007770, 0x00000000  @ tile 64
    .word 0x00777770, 0x07700077, 0x07700077, 0x07777777, 0x07700077, 0x07700077, 0x07700077, 0x00000000  @ tile 65
    .word 0x00777777, 0x07700077, 0x07700077, 0x00777777, 0x07700077, 0x07700077, 0x00777777, 0x00000000  @ tile 66
    .word 0x00777770, 0x07700077, 0x07700077, 0x00000077, 0x07700077, 0x07700077, 0x00777770, 0x00000000  @ tile 67
    .word 0x00777777, 0x07700077, 0x07700077, 0x07700077, 0x07700077, 0x07700077, 0x00777777, 0x00000000  @ tile 68
    .word 0x07777777, 0x00000077, 0x00000077, 0x00777777, 0x00000077, 0x00000077, 0x07777777, 0x00000000  @ tile 69
    .word 0x07777777, 0x00000077, 0x00000077, 0x00777777, 0x00000077, 0x00000077, 0x00000077, 0x00000000  @ tile 70
    .word 0x00777770, 0x07700077, 0x00000077, 0x07777077, 0x07700077, 0x07700077, 0x00777770, 0x00000000  @ tile 71
    .word 0x07700077, 0x07700077, 0x07700077, 0x07777777, 0x07700077, 0x07700077, 0x07700077, 0x00000000  @ tile 72
    .word 0x00077000, 0x00077000, 0x00077000, 0x00077000, 0x00077000, 0x00077000, 0x00077000, 0x00000000  @ tile 73
    .word 0x07700000, 0x07700000, 0x07700000, 0x07700000, 0x07700000, 0x07700077, 0x00777770, 0x00000000  @ tile 74
    .word 0x07700077, 0x07770077, 0x00777077, 0x00077777, 0x00777077, 0x07770077, 0x07700077, 0x00000000  @ tile 75
    .word 0x00000077, 0x00000077, 0x00000077, 0x00000077, 0x00000077, 0x00000077, 0x07777777, 0x00000000  @ tile 76
    .word 0x07700077, 0x07700077, 0x07770777, 0x07770777, 0x07777777, 0x07707077, 0x07707077, 0x00000000  @ tile 77
    .word 0x07700077, 0x07700777, 0x07707777, 0x07777777, 0x07777077, 0x07770077, 0x07700077, 0x00000000  @ tile 78
    .word 0x00777770, 0x07700077, 0x07700077, 0x07700077, 0x07700077, 0x07700077, 0x00777770, 0x00000000  @ tile 79
    .word 0x00777777, 0x07700077, 0x07700077, 0x00777777, 0x00000077, 0x00000077, 0x00000077, 0x00000000  @ tile 80
    .word 0x00777770, 0x07700077, 0x07700077, 0x07700077, 0x07700077, 0x00777770, 0x07770000, 0x00000000  @ tile 81
    .word 0x00777777, 0x07700077, 0x07700077, 0x00777777, 0x07700077, 0x07700077, 0x07700077, 0x00000000  @ tile 82
    .word 0x00777770, 0x07700077, 0x00000077, 0x00777770, 0x07700000, 0x07700077, 0x00777770, 0x00000000  @ tile 83
    .word 0x07777770, 0x00077000, 0x00077000, 0x00077000, 0x00077000, 0x00077000, 0x00077000, 0x00000000  @ tile 84
    .word 0x00770077, 0x00770077, 0x00770077, 0x00770077, 0x00770077, 0x00770077, 0x00077770, 0x00000000  @ tile 85
    .word 0x07700077, 0x07700077, 0x00770770, 0x00770770, 0x00077700, 0x00077700, 0x00007000, 0x00000000  @ tile 86
    .word 0x07707077, 0x07707077, 0x07707077, 0x07707077, 0x07707077, 0x00777770, 0x00770770, 0x00000000  @ tile 87
    .word 0x07000007, 0x07700077, 0x00770770, 0x00077700, 0x00077700, 0x00770770, 0x07700077, 0x00000000  @ tile 88
    .word 0x07700770, 0x07700770, 0x07700770, 0x00777700, 0x00077000, 0x00077000, 0x00077000, 0x00000000  @ tile 89
    .word 0x07777777, 0x00770000, 0x00077000, 0x00007700, 0x00000770, 0x00000077, 0x07777777, 0x00000000  @ tile 90
    .word 0x00007777, 0x00000077, 0x00000077, 0x00000077, 0x00000077, 0x00000077, 0x00007777, 0x00000000  @ tile 91
    .word 0x07700770, 0x07700770, 0x77777777, 0x00077000, 0x77777777, 0x00077000, 0x00077000, 0x00000000  @ tile 92
    .word 0x07777000, 0x07700000, 0x07700000, 0x07700000, 0x07700000, 0x07700000, 0x07777000, 0x00000000  @ tile 93
    .word 0x00077700, 0x00770770, 0x00700070, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 94
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x07777777, 0x00000000  @ tile 95
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 96
    .word 0x00000000, 0x00000000, 0x07777700, 0x07700770, 0x07700770, 0x07770770, 0x07707700, 0x00000000  @ tile 97
    .word 0x00000770, 0x00000770, 0x00777770, 0x07700770, 0x07700770, 0x07700770, 0x00777770, 0x00000000  @ tile 98
    .word 0x00000000, 0x00000000, 0x00777700, 0x07700770, 0x00000770, 0x07700770, 0x00777700, 0x00000000  @ tile 99
    .word 0x07700000, 0x07700000, 0x07777700, 0x07700770, 0x07700770, 0x07700770, 0x07777700, 0x00000000  @ tile 100
    .word 0x00000000, 0x00000000, 0x00777700, 0x07700770, 0x07777770, 0x00000770, 0x00777700, 0x00000000  @ tile 101
    .word 0x07770000, 0x00077000, 0x07777770, 0x00077000, 0x00077000, 0x00077000, 0x00077000, 0x00000000  @ tile 102
    .word 0x00000000, 0x00000000, 0x00777700, 0x07700770, 0x07700770, 0x07777700, 0x07700000, 0x00777770  @ tile 103
    .word 0x00000770, 0x00000770, 0x00000770, 0x00777770, 0x07700770, 0x07700770, 0x07700770, 0x00000000  @ tile 104
    .word 0x00077000, 0x00077000, 0x00000000, 0x00077000, 0x00077000, 0x00077000, 0x00077000, 0x00000000  @ tile 105
    .word 0x00770000, 0x00770000, 0x00000000, 0x00770000, 0x00770000, 0x00770000, 0x00770077, 0x00077770  @ tile 106
    .word 0x00000077, 0x07700077, 0x00770077, 0x00077777, 0x00077777, 0x00770077, 0x07700077, 0x00000000  @ tile 107
    .word 0x00077000, 0x00077000, 0x00077000, 0x00077000, 0x00077000, 0x00077000, 0x00077000, 0x00000000  @ tile 108
    .word 0x00000000, 0x00000000, 0x00777777, 0x07707077, 0x07707077, 0x07707077, 0x07707077, 0x00000000  @ tile 109
    .word 0x00000000, 0x00000000, 0x00777770, 0x07700770, 0x07700770, 0x07700770, 0x07700770, 0x00000000  @ tile 110
    .word 0x00000000, 0x00000000, 0x00777700, 0x07700770, 0x07700770, 0x07700770, 0x00777700, 0x00000000  @ tile 111
    .word 0x00000000, 0x00000000, 0x00777770, 0x07700770, 0x07700770, 0x00777770, 0x00000770, 0x00000770  @ tile 112
    .word 0x00000000, 0x00000000, 0x07777700, 0x07700770, 0x07700770, 0x07777700, 0x07700000, 0x07700000  @ tile 113
    .word 0x00000000, 0x00000000, 0x00707700, 0x00077700, 0x00007700, 0x00007700, 0x00007700, 0x00000000  @ tile 114
    .word 0x00000000, 0x00000000, 0x00777700, 0x00000770, 0x00777700, 0x07700000, 0x00777700, 0x00000000  @ tile 115
    .word 0x00000000, 0x00077000, 0x00777700, 0x00077000, 0x00077000, 0x00077000, 0x00770000, 0x00000000  @ tile 116
    .word 0x00000000, 0x00000000, 0x07700770, 0x07700770, 0x07700770, 0x07700770, 0x07777700, 0x00000000  @ tile 117
    .word 0x00000000, 0x00000000, 0x07700770, 0x07700770, 0x07700770, 0x00777700, 0x00077000, 0x00000000  @ tile 118
    .word 0x00000000, 0x00000000, 0x77077077, 0x77077077, 0x77077077, 0x77077077, 0x07777770, 0x00000000  @ tile 119
    .word 0x00000000, 0x00000000, 0x07700770, 0x00777700, 0x00077000, 0x00777700, 0x07700770, 0x00000000  @ tile 120
    .word 0x00000000, 0x00000000, 0x07700770, 0x07700770, 0x07700770, 0x07777700, 0x07700000, 0x00777770  @ tile 121
    .word 0x00000000, 0x00000000, 0x07777770, 0x00770000, 0x00077000, 0x00007700, 0x07777770, 0x00000000  @ tile 122
    .word 0x00077700, 0x00000770, 0x00000770, 0x00000777, 0x00000770, 0x00000770, 0x00077700, 0x00000000  @ tile 123
    .word 0x00007000, 0x00007000, 0x00007000, 0x00007000, 0x00007000, 0x00007000, 0x00007000, 0x00000000  @ tile 124
    .word 0x00077700, 0x00770000, 0x00770000, 0x07770000, 0x00770000, 0x00770000, 0x00077700, 0x00000000  @ tile 125
    .word 0x07707700, 0x00777770, 0x00077077, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 126
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 127
    .incbin "roms/2343.gba", 0x1CCE2B0, 0x6B0

@ 卡包封面条幅图 (ROM 0x1CCE960..0x1CE822C, 0x198CC bytes)
@ 指针表 (.word label) + 51 × 0x800 bytes 8bpp OBJ tile data
	.include "data/pack-banners.s"

	.incbin "roms/2343.gba", 0x1CE822C, 0xD19E4     @ 0x1CE822C..0x1DB9C10 字库后段后部

@ 游戏文本字符串表 6 lang (ROM 偏移 0x1DB9C10 - 0x1DFF9E3, ~286 KB)
@ JA + EN/DE/FR/IT/ES, master pointer table @ ROM 0xF40 (1651 行)
@ 见 data/game-strings.s 的 wrapper 注释 + doc/dev/data-structure/game-strings.md
	.include "data/game-strings.s"

@ 后 16MB 中间段前部：ROM偏移 0x1DFF9E4 - 0x1E31553
@ 已拆分：
@   - 0x1DFF9E4..0x1E246D4 (0x24CF0 B): 启动位图、存档与图标选择背景、光标图块及保留区间
@   - 0x1E246D4..0x1E25554 (0xE80 B):   HUD 数字/图标 sheet (FUN_08101068)
@   - 0x1E25554..0x1E25674 (0x120 B):   卡表窗口框 3x3 tile（card_list_window_frame_tiles）
@   - 0x1E25674..0x1E25F34 (0x8C0 B):   state sheets (FUN_081016c0 s1 small/big + s3)
@   - 0x1E25F34..0x1E265B4 (0x680 B):   gap
@   - 0x1E265B4..0x1E2FEB4 (0x9900 B):  switch sheets 13 cases (get_card_list_icon_sheet_item_ptr)
@   - 0x1E2FEB4..0x1E310B4 (0x1200 B):  卡表行底 tile 与行光标 tile（card_list_kind_gfx_sets）
@   - 0x1E310B4..0x1E312B4 (0x200 B):   卡表滚动箭头 OBJ tile (load_card_list_scroll_arrow_gfx)
@   - 0x1E312B4..0x1E31554 (0x2A0 B):   剩余未知
boot_konami_bitmap:
    .hword 15, 0
    .hword 0x7fff, 0x0c59, 0x155b, 0x29db, 0x3a3c, 0x5afd, 0x739f, 0x111b
    .hword 0x4a7c, 0x6b7e, 0x0c99, 0x52bd, 0x1d9b, 0x10da, 0x633e
    .hword 240, 160
boot_konami_bitmap_pixels:
    .incbin "roms/2343.gba", 0x1DFFA0A, 0x9600
    .zero 2
boot_jp_title_bitmap:
    .hword 124, 0
    .hword 0x7fff, 0x77bd, 0x6739, 0x2108, 0x0000, 0x18c6, 0x4631, 0x39ce
    .hword 0x318c, 0x4e73, 0x0842, 0x5ef7, 0x1084, 0x6f7b, 0x739e, 0x56bc
    .hword 0x4a5b, 0x3599, 0x3179, 0x671d, 0x1496, 0x2938, 0x20f7, 0x7bdf
    .hword 0x3dda, 0x461a, 0x5efd, 0x673d, 0x5abc, 0x4a5b, 0x1cb7, 0x6b5e
    .hword 0x7fff, 0x527b, 0x1496, 0x4612, 0x0006, 0x148a, 0x292e, 0x6b5a
    .hword 0x7bdf, 0x0429, 0x2952, 0x77bd, 0x739e, 0x5294, 0x1cef, 0x0407
    .hword 0x56b5, 0x779f, 0x3599, 0x6739, 0x294a, 0x3178, 0x18ae, 0x0408
    .hword 0x4615, 0x631a, 0x7fff, 0x5efc, 0x7bde, 0x0c4b, 0x6f7b, 0x20f1
    .hword 0x042a, 0x77df, 0x39b4, 0x5278, 0x4638, 0x082b, 0x106d, 0x082b
    .hword 0x7fff, 0x082d, 0x39d7, 0x1490, 0x082d, 0x2533, 0x0c4e, 0x529a
    .hword 0x2d55, 0x5abc, 0x0c4e, 0x18b2, 0x0c4f, 0x0c4f, 0x0c50, 0x3dd8
    .hword 0x739e, 0x671c, 0x0c51, 0x1071, 0x0c51, 0x1cd4, 0x2d57, 0x35b6
    .hword 0x1072, 0x4a39, 0x1073, 0x18b4, 0x1073, 0x35b7, 0x3dd9, 0x2935
    .hword 0x671d, 0x2937, 0x20f7, 0x1074, 0x421a, 0x4a3a, 0x1074, 0x1475
    .hword 0x671d, 0x1cb7, 0x1475, 0x2d58, 0x1475, 0x1496, 0x4a5b, 0x2938
    .hword 0x1496, 0x20f7, 0x1496, 0x1496
    .hword 240, 160
boot_jp_title_bitmap_pixels:
    .incbin "roms/2343.gba", 0x1E0910C, 0x9600
no_save_bg_bundle:
    .hword 16, 16, 16, 16
    .hword 0x83e0, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x1465
    .hword 0x14a5, 0x18a7, 0x9c88, 0x0cc8, 0x827f, 0x831f, 0x5afa, 0x83df
    .hword 31, 31, 31, 31
no_save_bg_bundle_tiles:
    .incbin "roms/2343.gba", 0x1E1273C, 0x3E0
no_save_bg_bundle_map:
    .hword 600, 600, 600, 600
    .hword 0x0000, 0x0000, 0x0001, 0x0000, 0x0002, 0x0000, 0x0003, 0x0000, 0x0004, 0x0000, 0x0005, 0x0000, 0x0006, 0x0000, 0x0007, 0x0000, 0x0008, 0x0000, 0x0009, 0x0000
    .hword 0x000a, 0x0000, 0x000b, 0x0000, 0x000c, 0x0000, 0x000d, 0x0000, 0x000e, 0x0000, 0x000f, 0x0000, 0x0010, 0x0000, 0x0011, 0x0000, 0x0012, 0x0000, 0x0013, 0x0000
    .hword 0x0014, 0x0000, 0x0015, 0x0000, 0x0016, 0x0000, 0x0017, 0x0000, 0x0018, 0x0000, 0x0019, 0x0000, 0x001a, 0x0000, 0x001b, 0x0000, 0x001c, 0x0000, 0x001d, 0x0000
    .hword 0x0100, 0x0001, 0x0101, 0x0002, 0x0102, 0x0001, 0x0103, 0x0002, 0x0104, 0x0001, 0x0105, 0x0002, 0x0106, 0x0001, 0x0107, 0x0002, 0x0108, 0x0003, 0x0109, 0x0003
    .hword 0x010a, 0x0003, 0x010b, 0x0003, 0x010c, 0x0003, 0x010d, 0x0003, 0x010e, 0x0003, 0x010f, 0x0003, 0x0110, 0x0003, 0x0111, 0x0003, 0x0112, 0x0003, 0x0113, 0x0003
    .hword 0x0114, 0x0003, 0x0115, 0x0003, 0x0116, 0x0003, 0x0117, 0x0004, 0x0118, 0x0005, 0x0119, 0x0006, 0x011a, 0x0005, 0x011b, 0x0006, 0x011c, 0x0005, 0x011d, 0x0006
    .hword 0x0200, 0x0007, 0x0201, 0x0008, 0x0202, 0x0007, 0x0203, 0x0008, 0x0204, 0x0007, 0x0205, 0x0008, 0x0206, 0x0007, 0x0207, 0x0009, 0x0208, 0x0003, 0x0209, 0x0003
    .hword 0x020a, 0x0003, 0x020b, 0x0003, 0x020c, 0x0003, 0x020d, 0x0003, 0x020e, 0x0003, 0x020f, 0x0003, 0x0210, 0x0003, 0x0211, 0x0003, 0x0212, 0x0003, 0x0213, 0x0003
    .hword 0x0214, 0x0003, 0x0215, 0x0003, 0x0216, 0x0004, 0x0217, 0x000a, 0x0218, 0x000b, 0x0219, 0x000a, 0x021a, 0x000b, 0x021b, 0x000a, 0x021c, 0x000b, 0x021d, 0x000a
    .hword 0x0300, 0x000c, 0x0301, 0x000d, 0x0302, 0x000c, 0x0303, 0x000d, 0x0304, 0x000c, 0x0305, 0x000d, 0x0306, 0x000e, 0x0307, 0x000f, 0x0308, 0x000f, 0x0309, 0x000f
    .hword 0x030a, 0x000f, 0x030b, 0x000f, 0x030c, 0x000f, 0x030d, 0x000f, 0x030e, 0x000f, 0x030f, 0x000f, 0x0310, 0x000f, 0x0311, 0x000f, 0x0312, 0x000f, 0x0313, 0x000f
    .hword 0x0314, 0x000f, 0x0315, 0x000f, 0x0316, 0x0010, 0x0317, 0x0011, 0x0318, 0x0010, 0x0319, 0x0011, 0x031a, 0x0010, 0x031b, 0x0011, 0x031c, 0x0010, 0x031d, 0x0011
    .hword 0x0400, 0x0012, 0x0401, 0x0013, 0x0402, 0x0014, 0x0403, 0x0014, 0x0404, 0x0014, 0x0405, 0x0014, 0x0406, 0x0014, 0x0407, 0x0014, 0x0408, 0x0014, 0x0409, 0x0014
    .hword 0x040a, 0x0014, 0x040b, 0x0014, 0x040c, 0x0014, 0x040d, 0x0014, 0x040e, 0x0014, 0x040f, 0x0014, 0x0410, 0x0014, 0x0411, 0x0014, 0x0412, 0x0014, 0x0413, 0x0014
    .hword 0x0414, 0x0014, 0x0415, 0x0014, 0x0416, 0x0014, 0x0417, 0x0014, 0x0418, 0x0014, 0x0419, 0x0014, 0x041a, 0x0014, 0x041b, 0x0014, 0x041c, 0x0413, 0x041d, 0x0012
    .hword 0x0500, 0x0015, 0x0501, 0x0016, 0x0502, 0x0017, 0x0503, 0x0017, 0x0504, 0x0017, 0x0505, 0x0017, 0x0506, 0x0017, 0x0507, 0x0017, 0x0508, 0x0017, 0x0509, 0x0017
    .hword 0x050a, 0x0017, 0x050b, 0x0017, 0x050c, 0x0017, 0x050d, 0x0017, 0x050e, 0x0017, 0x050f, 0x0017, 0x0510, 0x0017, 0x0511, 0x0017, 0x0512, 0x0017, 0x0513, 0x0017
    .hword 0x0514, 0x0017, 0x0515, 0x0017, 0x0516, 0x0017, 0x0517, 0x0017, 0x0518, 0x0017, 0x0519, 0x0017, 0x051a, 0x0017, 0x051b, 0x0017, 0x051c, 0x0416, 0x051d, 0x0015
    .hword 0x0600, 0x0018, 0x0601, 0x0019, 0x0602, 0x0017, 0x0603, 0x0017, 0x0604, 0x0017, 0x0605, 0x0017, 0x0606, 0x0017, 0x0607, 0x0017, 0x0608, 0x0017, 0x0609, 0x0017
    .hword 0x060a, 0x0017, 0x060b, 0x0017, 0x060c, 0x0017, 0x060d, 0x0017, 0x060e, 0x0017, 0x060f, 0x0017, 0x0610, 0x0017, 0x0611, 0x0017, 0x0612, 0x0017, 0x0613, 0x0017
    .hword 0x0614, 0x0017, 0x0615, 0x0017, 0x0616, 0x0017, 0x0617, 0x0017, 0x0618, 0x0017, 0x0619, 0x0017, 0x061a, 0x0017, 0x061b, 0x0017, 0x061c, 0x0419, 0x061d, 0x0018
    .hword 0x0700, 0x0018, 0x0701, 0x0019, 0x0702, 0x0017, 0x0703, 0x0017, 0x0704, 0x0017, 0x0705, 0x0017, 0x0706, 0x0017, 0x0707, 0x0017, 0x0708, 0x0017, 0x0709, 0x0017
    .hword 0x070a, 0x0017, 0x070b, 0x0017, 0x070c, 0x0017, 0x070d, 0x0017, 0x070e, 0x0017, 0x070f, 0x0017, 0x0710, 0x0017, 0x0711, 0x0017, 0x0712, 0x0017, 0x0713, 0x0017
    .hword 0x0714, 0x0017, 0x0715, 0x0017, 0x0716, 0x0017, 0x0717, 0x0017, 0x0718, 0x0017, 0x0719, 0x0017, 0x071a, 0x0017, 0x071b, 0x0017, 0x071c, 0x0419, 0x071d, 0x0018
    .hword 0x0800, 0x0018, 0x0801, 0x0019, 0x0802, 0x0017, 0x0803, 0x0017, 0x0804, 0x0017, 0x0805, 0x0017, 0x0806, 0x0017, 0x0807, 0x0017, 0x0808, 0x0017, 0x0809, 0x0017
    .hword 0x080a, 0x0017, 0x080b, 0x0017, 0x080c, 0x0017, 0x080d, 0x0017, 0x080e, 0x0017, 0x080f, 0x0017, 0x0810, 0x0017, 0x0811, 0x0017, 0x0812, 0x0017, 0x0813, 0x0017
    .hword 0x0814, 0x0017, 0x0815, 0x0017, 0x0816, 0x0017, 0x0817, 0x0017, 0x0818, 0x0017, 0x0819, 0x0017, 0x081a, 0x0017, 0x081b, 0x0017, 0x081c, 0x0419, 0x081d, 0x0018
    .hword 0x0900, 0x0018, 0x0901, 0x0019, 0x0902, 0x0017, 0x0903, 0x0017, 0x0904, 0x0017, 0x0905, 0x0017, 0x0906, 0x0017, 0x0907, 0x0017, 0x0908, 0x0017, 0x0909, 0x0017
    .hword 0x090a, 0x0017, 0x090b, 0x0017, 0x090c, 0x0017, 0x090d, 0x0017, 0x090e, 0x0017, 0x090f, 0x0017, 0x0910, 0x0017, 0x0911, 0x0017, 0x0912, 0x0017, 0x0913, 0x0017
    .hword 0x0914, 0x0017, 0x0915, 0x0017, 0x0916, 0x0017, 0x0917, 0x0017, 0x0918, 0x0017, 0x0919, 0x0017, 0x091a, 0x0017, 0x091b, 0x0017, 0x091c, 0x0419, 0x091d, 0x0018
    .hword 0x0a00, 0x0018, 0x0a01, 0x001a, 0x0a02, 0x0017, 0x0a03, 0x0017, 0x0a04, 0x0017, 0x0a05, 0x0017, 0x0a06, 0x0017, 0x0a07, 0x0017, 0x0a08, 0x0017, 0x0a09, 0x0017
    .hword 0x0a0a, 0x0017, 0x0a0b, 0x0017, 0x0a0c, 0x0017, 0x0a0d, 0x0017, 0x0a0e, 0x0017, 0x0a0f, 0x0017, 0x0a10, 0x0017, 0x0a11, 0x0017, 0x0a12, 0x0017, 0x0a13, 0x0017
    .hword 0x0a14, 0x0017, 0x0a15, 0x0017, 0x0a16, 0x0017, 0x0a17, 0x0017, 0x0a18, 0x0017, 0x0a19, 0x0017, 0x0a1a, 0x0017, 0x0a1b, 0x0017, 0x0a1c, 0x0419, 0x0a1d, 0x0018
    .hword 0x0b00, 0x0018, 0x0b01, 0x0019, 0x0b02, 0x0017, 0x0b03, 0x0017, 0x0b04, 0x0017, 0x0b05, 0x0017, 0x0b06, 0x0017, 0x0b07, 0x0017, 0x0b08, 0x0017, 0x0b09, 0x0017
    .hword 0x0b0a, 0x0017, 0x0b0b, 0x0017, 0x0b0c, 0x0017, 0x0b0d, 0x0017, 0x0b0e, 0x0017, 0x0b0f, 0x0017, 0x0b10, 0x0017, 0x0b11, 0x0017, 0x0b12, 0x0017, 0x0b13, 0x0017
    .hword 0x0b14, 0x0017, 0x0b15, 0x0017, 0x0b16, 0x0017, 0x0b17, 0x0017, 0x0b18, 0x0017, 0x0b19, 0x0017, 0x0b1a, 0x0017, 0x0b1b, 0x0017, 0x0b1c, 0x0419, 0x0b1d, 0x0018
    .hword 0x0c00, 0x0018, 0x0c01, 0x0019, 0x0c02, 0x0017, 0x0c03, 0x0017, 0x0c04, 0x0017, 0x0c05, 0x0017, 0x0c06, 0x0017, 0x0c07, 0x0017, 0x0c08, 0x0017, 0x0c09, 0x0017
    .hword 0x0c0a, 0x0017, 0x0c0b, 0x0017, 0x0c0c, 0x0017, 0x0c0d, 0x0017, 0x0c0e, 0x0017, 0x0c0f, 0x0017, 0x0c10, 0x0017, 0x0c11, 0x0017, 0x0c12, 0x0017, 0x0c13, 0x0017
    .hword 0x0c14, 0x0017, 0x0c15, 0x0017, 0x0c16, 0x0017, 0x0c17, 0x0017, 0x0c18, 0x0017, 0x0c19, 0x0017, 0x0c1a, 0x0017, 0x0c1b, 0x0017, 0x0c1c, 0x0419, 0x0c1d, 0x0018
    .hword 0x0d00, 0x0018, 0x0d01, 0x0019, 0x0d02, 0x0017, 0x0d03, 0x0017, 0x0d04, 0x0017, 0x0d05, 0x0017, 0x0d06, 0x0017, 0x0d07, 0x0017, 0x0d08, 0x0017, 0x0d09, 0x0017
    .hword 0x0d0a, 0x0017, 0x0d0b, 0x0017, 0x0d0c, 0x0017, 0x0d0d, 0x0017, 0x0d0e, 0x0017, 0x0d0f, 0x0017, 0x0d10, 0x0017, 0x0d11, 0x0017, 0x0d12, 0x0017, 0x0d13, 0x0017
    .hword 0x0d14, 0x0017, 0x0d15, 0x0017, 0x0d16, 0x0017, 0x0d17, 0x0017, 0x0d18, 0x0017, 0x0d19, 0x0017, 0x0d1a, 0x0017, 0x0d1b, 0x0017, 0x0d1c, 0x0419, 0x0d1d, 0x0018
    .hword 0x0e00, 0x0018, 0x0e01, 0x0019, 0x0e02, 0x0017, 0x0e03, 0x0017, 0x0e04, 0x0017, 0x0e05, 0x0017, 0x0e06, 0x0017, 0x0e07, 0x0017, 0x0e08, 0x0017, 0x0e09, 0x0017
    .hword 0x0e0a, 0x0017, 0x0e0b, 0x0017, 0x0e0c, 0x0017, 0x0e0d, 0x0017, 0x0e0e, 0x0017, 0x0e0f, 0x0017, 0x0e10, 0x0017, 0x0e11, 0x0017, 0x0e12, 0x0017, 0x0e13, 0x0017
    .hword 0x0e14, 0x0017, 0x0e15, 0x0017, 0x0e16, 0x0017, 0x0e17, 0x0017, 0x0e18, 0x0017, 0x0e19, 0x0017, 0x0e1a, 0x0017, 0x0e1b, 0x0017, 0x0e1c, 0x0419, 0x0e1d, 0x0018
    .hword 0x0f00, 0x0018, 0x0f01, 0x0019, 0x0f02, 0x0017, 0x0f03, 0x0017, 0x0f04, 0x0017, 0x0f05, 0x0017, 0x0f06, 0x0017, 0x0f07, 0x0017, 0x0f08, 0x0017, 0x0f09, 0x0017
    .hword 0x0f0a, 0x0017, 0x0f0b, 0x0017, 0x0f0c, 0x0017, 0x0f0d, 0x0017, 0x0f0e, 0x0017, 0x0f0f, 0x0017, 0x0f10, 0x0017, 0x0f11, 0x0017, 0x0f12, 0x0017, 0x0f13, 0x0017
    .hword 0x0f14, 0x0017, 0x0f15, 0x0017, 0x0f16, 0x0017, 0x0f17, 0x0017, 0x0f18, 0x0017, 0x0f19, 0x0017, 0x0f1a, 0x0017, 0x0f1b, 0x0017, 0x0f1c, 0x0419, 0x0f1d, 0x0018
    .hword 0x1000, 0x0018, 0x1001, 0x0019, 0x1002, 0x0017, 0x1003, 0x0017, 0x1004, 0x0017, 0x1005, 0x0017, 0x1006, 0x0017, 0x1007, 0x0017, 0x1008, 0x0017, 0x1009, 0x0017
    .hword 0x100a, 0x0017, 0x100b, 0x0017, 0x100c, 0x0017, 0x100d, 0x0017, 0x100e, 0x0017, 0x100f, 0x0017, 0x1010, 0x0017, 0x1011, 0x0017, 0x1012, 0x0017, 0x1013, 0x0017
    .hword 0x1014, 0x0017, 0x1015, 0x0017, 0x1016, 0x0017, 0x1017, 0x0017, 0x1018, 0x0017, 0x1019, 0x0017, 0x101a, 0x0017, 0x101b, 0x0017, 0x101c, 0x0419, 0x101d, 0x0018
    .hword 0x1100, 0x0018, 0x1101, 0x0019, 0x1102, 0x0017, 0x1103, 0x0017, 0x1104, 0x0017, 0x1105, 0x0017, 0x1106, 0x0017, 0x1107, 0x0017, 0x1108, 0x0017, 0x1109, 0x0017
    .hword 0x110a, 0x0017, 0x110b, 0x0017, 0x110c, 0x0017, 0x110d, 0x0017, 0x110e, 0x0017, 0x110f, 0x0017, 0x1110, 0x0017, 0x1111, 0x0017, 0x1112, 0x0017, 0x1113, 0x0017
    .hword 0x1114, 0x0017, 0x1115, 0x0017, 0x1116, 0x0017, 0x1117, 0x0017, 0x1118, 0x0017, 0x1119, 0x0017, 0x111a, 0x0017, 0x111b, 0x0017, 0x111c, 0x0419, 0x111d, 0x0018
    .hword 0x1200, 0x001b, 0x1201, 0x001c, 0x1202, 0x001d, 0x1203, 0x001d, 0x1204, 0x001d, 0x1205, 0x001d, 0x1206, 0x001d, 0x1207, 0x001d, 0x1208, 0x001d, 0x1209, 0x001d
    .hword 0x120a, 0x001d, 0x120b, 0x001d, 0x120c, 0x001d, 0x120d, 0x001d, 0x120e, 0x001d, 0x120f, 0x001d, 0x1210, 0x001d, 0x1211, 0x001d, 0x1212, 0x001d, 0x1213, 0x001d
    .hword 0x1214, 0x001d, 0x1215, 0x001d, 0x1216, 0x001d, 0x1217, 0x001d, 0x1218, 0x001d, 0x1219, 0x001d, 0x121a, 0x001d, 0x121b, 0x001d, 0x121c, 0x041c, 0x121d, 0x001b
    .hword 0x1300, 0x001e, 0x1301, 0x001e, 0x1302, 0x001e, 0x1303, 0x001e, 0x1304, 0x001e, 0x1305, 0x001e, 0x1306, 0x001e, 0x1307, 0x001e, 0x1308, 0x001e, 0x1309, 0x001e
    .hword 0x130a, 0x001e, 0x130b, 0x001e, 0x130c, 0x001e, 0x130d, 0x001e, 0x130e, 0x001e, 0x130f, 0x001e, 0x1310, 0x001e, 0x1311, 0x001e, 0x1312, 0x001e, 0x1313, 0x001e
    .hword 0x1314, 0x001e, 0x1315, 0x001e, 0x1316, 0x001e, 0x1317, 0x001e, 0x1318, 0x001e, 0x1319, 0x001e, 0x131a, 0x001e, 0x131b, 0x001e, 0x131c, 0x001e, 0x131d, 0x001e
name_prompt_bg_bundle:
    .hword 16, 16, 16, 16
    .hword 0x83e0, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000
    .hword 0x0012, 0x8118, 0x017f, 0x821c, 0x025f, 0x827f, 0x831f, 0x03ff
    .hword 12, 12, 12, 12
name_prompt_bg_bundle_tiles:
    .incbin "roms/2343.gba", 0x1E134B4, 0x180
name_prompt_bg_bundle_map:
    .hword 600, 600, 600, 600
    .hword 0x0000, 0x0000, 0x0001, 0x0000, 0x0002, 0x0000, 0x0003, 0x0000, 0x0004, 0x0000, 0x0005, 0x0000, 0x0006, 0x0000, 0x0007, 0x0000, 0x0008, 0x0000, 0x0009, 0x0000
    .hword 0x000a, 0x0000, 0x000b, 0x0000, 0x000c, 0x0000, 0x000d, 0x0000, 0x000e, 0x0000, 0x000f, 0x0000, 0x0010, 0x0000, 0x0011, 0x0000, 0x0012, 0x0000, 0x0013, 0x0000
    .hword 0x0014, 0x0000, 0x0015, 0x0000, 0x0016, 0x0000, 0x0017, 0x0000, 0x0018, 0x0000, 0x0019, 0x0000, 0x001a, 0x0000, 0x001b, 0x0000, 0x001c, 0x0000, 0x001d, 0x0000
    .hword 0x0100, 0x0001, 0x0101, 0x0001, 0x0102, 0x0001, 0x0103, 0x0001, 0x0104, 0x0001, 0x0105, 0x0001, 0x0106, 0x0001, 0x0107, 0x0001, 0x0108, 0x0001, 0x0109, 0x0001
    .hword 0x010a, 0x0001, 0x010b, 0x0001, 0x010c, 0x0001, 0x010d, 0x0001, 0x010e, 0x0001, 0x010f, 0x0001, 0x0110, 0x0001, 0x0111, 0x0001, 0x0112, 0x0001, 0x0113, 0x0001
    .hword 0x0114, 0x0001, 0x0115, 0x0001, 0x0116, 0x0001, 0x0117, 0x0001, 0x0118, 0x0001, 0x0119, 0x0001, 0x011a, 0x0001, 0x011b, 0x0001, 0x011c, 0x0001, 0x011d, 0x0001
    .hword 0x0200, 0x0002, 0x0201, 0x0002, 0x0202, 0x0002, 0x0203, 0x0002, 0x0204, 0x0002, 0x0205, 0x0002, 0x0206, 0x0002, 0x0207, 0x0002, 0x0208, 0x0002, 0x0209, 0x0002
    .hword 0x020a, 0x0002, 0x020b, 0x0002, 0x020c, 0x0002, 0x020d, 0x0002, 0x020e, 0x0002, 0x020f, 0x0002, 0x0210, 0x0002, 0x0211, 0x0002, 0x0212, 0x0002, 0x0213, 0x0002
    .hword 0x0214, 0x0002, 0x0215, 0x0002, 0x0216, 0x0002, 0x0217, 0x0002, 0x0218, 0x0002, 0x0219, 0x0002, 0x021a, 0x0002, 0x021b, 0x0002, 0x021c, 0x0002, 0x021d, 0x0002
    .hword 0x0300, 0x0003, 0x0301, 0x0003, 0x0302, 0x0003, 0x0303, 0x0003, 0x0304, 0x0003, 0x0305, 0x0003, 0x0306, 0x0003, 0x0307, 0x0003, 0x0308, 0x0003, 0x0309, 0x0003
    .hword 0x030a, 0x0003, 0x030b, 0x0003, 0x030c, 0x0003, 0x030d, 0x0003, 0x030e, 0x0003, 0x030f, 0x0003, 0x0310, 0x0003, 0x0311, 0x0003, 0x0312, 0x0003, 0x0313, 0x0003
    .hword 0x0314, 0x0003, 0x0315, 0x0003, 0x0316, 0x0003, 0x0317, 0x0003, 0x0318, 0x0003, 0x0319, 0x0003, 0x031a, 0x0003, 0x031b, 0x0003, 0x031c, 0x0003, 0x031d, 0x0003
    .hword 0x0400, 0x0000, 0x0401, 0x0000, 0x0402, 0x0000, 0x0403, 0x0000, 0x0404, 0x0000, 0x0405, 0x0000, 0x0406, 0x0000, 0x0407, 0x0000, 0x0408, 0x0000, 0x0409, 0x0000
    .hword 0x040a, 0x0000, 0x040b, 0x0000, 0x040c, 0x0000, 0x040d, 0x0000, 0x040e, 0x0000, 0x040f, 0x0000, 0x0410, 0x0000, 0x0411, 0x0000, 0x0412, 0x0000, 0x0413, 0x0000
    .hword 0x0414, 0x0000, 0x0415, 0x0000, 0x0416, 0x0000, 0x0417, 0x0000, 0x0418, 0x0000, 0x0419, 0x0000, 0x041a, 0x0000, 0x041b, 0x0000, 0x041c, 0x0000, 0x041d, 0x0000
    .hword 0x0500, 0x0001, 0x0501, 0x0001, 0x0502, 0x0001, 0x0503, 0x0001, 0x0504, 0x0001, 0x0505, 0x0001, 0x0506, 0x0001, 0x0507, 0x0001, 0x0508, 0x0001, 0x0509, 0x0001
    .hword 0x050a, 0x0001, 0x050b, 0x0001, 0x050c, 0x0001, 0x050d, 0x0001, 0x050e, 0x0001, 0x050f, 0x0001, 0x0510, 0x0001, 0x0511, 0x0001, 0x0512, 0x0001, 0x0513, 0x0001
    .hword 0x0514, 0x0001, 0x0515, 0x0001, 0x0516, 0x0001, 0x0517, 0x0001, 0x0518, 0x0001, 0x0519, 0x0001, 0x051a, 0x0001, 0x051b, 0x0001, 0x051c, 0x0001, 0x051d, 0x0001
    .hword 0x0600, 0x0002, 0x0601, 0x0002, 0x0602, 0x0002, 0x0603, 0x0002, 0x0604, 0x0002, 0x0605, 0x0002, 0x0606, 0x0002, 0x0607, 0x0002, 0x0608, 0x0002, 0x0609, 0x0002
    .hword 0x060a, 0x0002, 0x060b, 0x0002, 0x060c, 0x0002, 0x060d, 0x0002, 0x060e, 0x0002, 0x060f, 0x0002, 0x0610, 0x0002, 0x0611, 0x0002, 0x0612, 0x0002, 0x0613, 0x0002
    .hword 0x0614, 0x0002, 0x0615, 0x0002, 0x0616, 0x0002, 0x0617, 0x0002, 0x0618, 0x0002, 0x0619, 0x0002, 0x061a, 0x0002, 0x061b, 0x0002, 0x061c, 0x0002, 0x061d, 0x0002
    .hword 0x0700, 0x0003, 0x0701, 0x0003, 0x0702, 0x0003, 0x0703, 0x0003, 0x0704, 0x0003, 0x0705, 0x0003, 0x0706, 0x0003, 0x0707, 0x0003, 0x0708, 0x0003, 0x0709, 0x0003
    .hword 0x070a, 0x0003, 0x070b, 0x0003, 0x070c, 0x0003, 0x070d, 0x0003, 0x070e, 0x0003, 0x070f, 0x0003, 0x0710, 0x0003, 0x0711, 0x0003, 0x0712, 0x0003, 0x0713, 0x0003
    .hword 0x0714, 0x0003, 0x0715, 0x0003, 0x0716, 0x0003, 0x0717, 0x0003, 0x0718, 0x0003, 0x0719, 0x0003, 0x071a, 0x0003, 0x071b, 0x0003, 0x071c, 0x0003, 0x071d, 0x0003
    .hword 0x0800, 0x0000, 0x0801, 0x0004, 0x0802, 0x0005, 0x0803, 0x0006, 0x0804, 0x0006, 0x0805, 0x0006, 0x0806, 0x0006, 0x0807, 0x0006, 0x0808, 0x0006, 0x0809, 0x0006
    .hword 0x080a, 0x0006, 0x080b, 0x0006, 0x080c, 0x0006, 0x080d, 0x0006, 0x080e, 0x0006, 0x080f, 0x0006, 0x0810, 0x0006, 0x0811, 0x0006, 0x0812, 0x0006, 0x0813, 0x0006
    .hword 0x0814, 0x0006, 0x0815, 0x0006, 0x0816, 0x0006, 0x0817, 0x0006, 0x0818, 0x0006, 0x0819, 0x0006, 0x081a, 0x0006, 0x081b, 0x0405, 0x081c, 0x0404, 0x081d, 0x0000
    .hword 0x0900, 0x0001, 0x0901, 0x0007, 0x0902, 0x0008, 0x0903, 0x0008, 0x0904, 0x0008, 0x0905, 0x0008, 0x0906, 0x0008, 0x0907, 0x0008, 0x0908, 0x0008, 0x0909, 0x0008
    .hword 0x090a, 0x0008, 0x090b, 0x0008, 0x090c, 0x0008, 0x090d, 0x0008, 0x090e, 0x0008, 0x090f, 0x0008, 0x0910, 0x0008, 0x0911, 0x0008, 0x0912, 0x0008, 0x0913, 0x0008
    .hword 0x0914, 0x0008, 0x0915, 0x0008, 0x0916, 0x0008, 0x0917, 0x0008, 0x0918, 0x0008, 0x0919, 0x0008, 0x091a, 0x0008, 0x091b, 0x0008, 0x091c, 0x0407, 0x091d, 0x0001
    .hword 0x0a00, 0x0002, 0x0a01, 0x0009, 0x0a02, 0x0008, 0x0a03, 0x0008, 0x0a04, 0x0008, 0x0a05, 0x0008, 0x0a06, 0x0008, 0x0a07, 0x0008, 0x0a08, 0x0008, 0x0a09, 0x0008
    .hword 0x0a0a, 0x0008, 0x0a0b, 0x0008, 0x0a0c, 0x0008, 0x0a0d, 0x0008, 0x0a0e, 0x0008, 0x0a0f, 0x0008, 0x0a10, 0x0008, 0x0a11, 0x0008, 0x0a12, 0x0008, 0x0a13, 0x0008
    .hword 0x0a14, 0x0008, 0x0a15, 0x0008, 0x0a16, 0x0008, 0x0a17, 0x0008, 0x0a18, 0x0008, 0x0a19, 0x0008, 0x0a1a, 0x0008, 0x0a1b, 0x0008, 0x0a1c, 0x0409, 0x0a1d, 0x0002
    .hword 0x0b00, 0x0003, 0x0b01, 0x0804, 0x0b02, 0x0805, 0x0b03, 0x0806, 0x0b04, 0x0806, 0x0b05, 0x0806, 0x0b06, 0x0806, 0x0b07, 0x0806, 0x0b08, 0x0806, 0x0b09, 0x0806
    .hword 0x0b0a, 0x0806, 0x0b0b, 0x0806, 0x0b0c, 0x0806, 0x0b0d, 0x0806, 0x0b0e, 0x0806, 0x0b0f, 0x0806, 0x0b10, 0x0806, 0x0b11, 0x0806, 0x0b12, 0x0806, 0x0b13, 0x0806
    .hword 0x0b14, 0x0806, 0x0b15, 0x0806, 0x0b16, 0x0806, 0x0b17, 0x0806, 0x0b18, 0x0806, 0x0b19, 0x0806, 0x0b1a, 0x0806, 0x0b1b, 0x000a, 0x0b1c, 0x000b, 0x0b1d, 0x0003
    .hword 0x0c00, 0x0000, 0x0c01, 0x0000, 0x0c02, 0x0000, 0x0c03, 0x0000, 0x0c04, 0x0000, 0x0c05, 0x0000, 0x0c06, 0x0000, 0x0c07, 0x0000, 0x0c08, 0x0000, 0x0c09, 0x0000
    .hword 0x0c0a, 0x0000, 0x0c0b, 0x0000, 0x0c0c, 0x0000, 0x0c0d, 0x0000, 0x0c0e, 0x0000, 0x0c0f, 0x0000, 0x0c10, 0x0000, 0x0c11, 0x0000, 0x0c12, 0x0000, 0x0c13, 0x0000
    .hword 0x0c14, 0x0000, 0x0c15, 0x0000, 0x0c16, 0x0000, 0x0c17, 0x0000, 0x0c18, 0x0000, 0x0c19, 0x0000, 0x0c1a, 0x0000, 0x0c1b, 0x0000, 0x0c1c, 0x0000, 0x0c1d, 0x0000
    .hword 0x0d00, 0x0001, 0x0d01, 0x0001, 0x0d02, 0x0001, 0x0d03, 0x0001, 0x0d04, 0x0001, 0x0d05, 0x0001, 0x0d06, 0x0001, 0x0d07, 0x0001, 0x0d08, 0x0001, 0x0d09, 0x0001
    .hword 0x0d0a, 0x0001, 0x0d0b, 0x0001, 0x0d0c, 0x0001, 0x0d0d, 0x0001, 0x0d0e, 0x0001, 0x0d0f, 0x0001, 0x0d10, 0x0001, 0x0d11, 0x0001, 0x0d12, 0x0001, 0x0d13, 0x0001
    .hword 0x0d14, 0x0001, 0x0d15, 0x0001, 0x0d16, 0x0001, 0x0d17, 0x0001, 0x0d18, 0x0001, 0x0d19, 0x0001, 0x0d1a, 0x0001, 0x0d1b, 0x0001, 0x0d1c, 0x0001, 0x0d1d, 0x0001
    .hword 0x0e00, 0x0002, 0x0e01, 0x0002, 0x0e02, 0x0002, 0x0e03, 0x0002, 0x0e04, 0x0002, 0x0e05, 0x0002, 0x0e06, 0x0002, 0x0e07, 0x0002, 0x0e08, 0x0002, 0x0e09, 0x0002
    .hword 0x0e0a, 0x0002, 0x0e0b, 0x0002, 0x0e0c, 0x0002, 0x0e0d, 0x0002, 0x0e0e, 0x0002, 0x0e0f, 0x0002, 0x0e10, 0x0002, 0x0e11, 0x0002, 0x0e12, 0x0002, 0x0e13, 0x0002
    .hword 0x0e14, 0x0002, 0x0e15, 0x0002, 0x0e16, 0x0002, 0x0e17, 0x0002, 0x0e18, 0x0002, 0x0e19, 0x0002, 0x0e1a, 0x0002, 0x0e1b, 0x0002, 0x0e1c, 0x0002, 0x0e1d, 0x0002
    .hword 0x0f00, 0x0003, 0x0f01, 0x0003, 0x0f02, 0x0003, 0x0f03, 0x0003, 0x0f04, 0x0003, 0x0f05, 0x0003, 0x0f06, 0x0003, 0x0f07, 0x0003, 0x0f08, 0x0003, 0x0f09, 0x0003
    .hword 0x0f0a, 0x0003, 0x0f0b, 0x0003, 0x0f0c, 0x0003, 0x0f0d, 0x0003, 0x0f0e, 0x0003, 0x0f0f, 0x0003, 0x0f10, 0x0003, 0x0f11, 0x0003, 0x0f12, 0x0003, 0x0f13, 0x0003
    .hword 0x0f14, 0x0003, 0x0f15, 0x0003, 0x0f16, 0x0003, 0x0f17, 0x0003, 0x0f18, 0x0003, 0x0f19, 0x0003, 0x0f1a, 0x0003, 0x0f1b, 0x0003, 0x0f1c, 0x0003, 0x0f1d, 0x0003
    .hword 0x1000, 0x0000, 0x1001, 0x0000, 0x1002, 0x0000, 0x1003, 0x0000, 0x1004, 0x0000, 0x1005, 0x0000, 0x1006, 0x0000, 0x1007, 0x0000, 0x1008, 0x0000, 0x1009, 0x0000
    .hword 0x100a, 0x0000, 0x100b, 0x0000, 0x100c, 0x0000, 0x100d, 0x0000, 0x100e, 0x0000, 0x100f, 0x0000, 0x1010, 0x0000, 0x1011, 0x0000, 0x1012, 0x0000, 0x1013, 0x0000
    .hword 0x1014, 0x0000, 0x1015, 0x0000, 0x1016, 0x0000, 0x1017, 0x0000, 0x1018, 0x0000, 0x1019, 0x0000, 0x101a, 0x0000, 0x101b, 0x0000, 0x101c, 0x0000, 0x101d, 0x0000
    .hword 0x1100, 0x0001, 0x1101, 0x0001, 0x1102, 0x0001, 0x1103, 0x0001, 0x1104, 0x0001, 0x1105, 0x0001, 0x1106, 0x0001, 0x1107, 0x0001, 0x1108, 0x0001, 0x1109, 0x0001
    .hword 0x110a, 0x0001, 0x110b, 0x0001, 0x110c, 0x0001, 0x110d, 0x0001, 0x110e, 0x0001, 0x110f, 0x0001, 0x1110, 0x0001, 0x1111, 0x0001, 0x1112, 0x0001, 0x1113, 0x0001
    .hword 0x1114, 0x0001, 0x1115, 0x0001, 0x1116, 0x0001, 0x1117, 0x0001, 0x1118, 0x0001, 0x1119, 0x0001, 0x111a, 0x0001, 0x111b, 0x0001, 0x111c, 0x0001, 0x111d, 0x0001
    .hword 0x1200, 0x0002, 0x1201, 0x0002, 0x1202, 0x0002, 0x1203, 0x0002, 0x1204, 0x0002, 0x1205, 0x0002, 0x1206, 0x0002, 0x1207, 0x0002, 0x1208, 0x0002, 0x1209, 0x0002
    .hword 0x120a, 0x0002, 0x120b, 0x0002, 0x120c, 0x0002, 0x120d, 0x0002, 0x120e, 0x0002, 0x120f, 0x0002, 0x1210, 0x0002, 0x1211, 0x0002, 0x1212, 0x0002, 0x1213, 0x0002
    .hword 0x1214, 0x0002, 0x1215, 0x0002, 0x1216, 0x0002, 0x1217, 0x0002, 0x1218, 0x0002, 0x1219, 0x0002, 0x121a, 0x0002, 0x121b, 0x0002, 0x121c, 0x0002, 0x121d, 0x0002
    .hword 0x1300, 0x0003, 0x1301, 0x0003, 0x1302, 0x0003, 0x1303, 0x0003, 0x1304, 0x0003, 0x1305, 0x0003, 0x1306, 0x0003, 0x1307, 0x0003, 0x1308, 0x0003, 0x1309, 0x0003
    .hword 0x130a, 0x0003, 0x130b, 0x0003, 0x130c, 0x0003, 0x130d, 0x0003, 0x130e, 0x0003, 0x130f, 0x0003, 0x1310, 0x0003, 0x1311, 0x0003, 0x1312, 0x0003, 0x1313, 0x0003
    .hword 0x1314, 0x0003, 0x1315, 0x0003, 0x1316, 0x0003, 0x1317, 0x0003, 0x1318, 0x0003, 0x1319, 0x0003, 0x131a, 0x0003, 0x131b, 0x0003, 0x131c, 0x0003, 0x131d, 0x0003
icon_selection_bg_bundle:
    .hword 16, 16, 16, 16
    .hword 0x83e0, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000
    .hword 0x0012, 0x8118, 0x017f, 0x821c, 0x025f, 0x827f, 0x831f, 0x03ff
    .hword 13, 13, 13, 13
icon_selection_bg_bundle_tiles:
    .incbin "roms/2343.gba", 0x1E13FCC, 0x1A0
icon_selection_bg_bundle_map:
    .hword 600, 600, 600, 600
    .hword 0x0000, 0x0000, 0x0001, 0x0000, 0x0002, 0x0000, 0x0003, 0x0000, 0x0004, 0x0000, 0x0005, 0x0000, 0x0006, 0x0000, 0x0007, 0x0000, 0x0008, 0x0000, 0x0009, 0x0000
    .hword 0x000a, 0x0000, 0x000b, 0x0000, 0x000c, 0x0000, 0x000d, 0x0000, 0x000e, 0x0000, 0x000f, 0x0000, 0x0010, 0x0000, 0x0011, 0x0000, 0x0012, 0x0000, 0x0013, 0x0000
    .hword 0x0014, 0x0000, 0x0015, 0x0000, 0x0016, 0x0000, 0x0017, 0x0000, 0x0018, 0x0000, 0x0019, 0x0000, 0x001a, 0x0000, 0x001b, 0x0000, 0x001c, 0x0000, 0x001d, 0x0000
    .hword 0x0100, 0x0001, 0x0101, 0x0001, 0x0102, 0x0002, 0x0103, 0x0003, 0x0104, 0x0004, 0x0105, 0x0004, 0x0106, 0x0004, 0x0107, 0x0004, 0x0108, 0x0004, 0x0109, 0x0004
    .hword 0x010a, 0x0004, 0x010b, 0x0004, 0x010c, 0x0004, 0x010d, 0x0004, 0x010e, 0x0004, 0x010f, 0x0004, 0x0110, 0x0004, 0x0111, 0x0004, 0x0112, 0x0004, 0x0113, 0x0004
    .hword 0x0114, 0x0004, 0x0115, 0x0004, 0x0116, 0x0004, 0x0117, 0x0004, 0x0118, 0x0004, 0x0119, 0x0004, 0x011a, 0x0403, 0x011b, 0x0402, 0x011c, 0x0001, 0x011d, 0x0001
    .hword 0x0200, 0x0005, 0x0201, 0x0005, 0x0202, 0x0006, 0x0203, 0x0007, 0x0204, 0x0007, 0x0205, 0x0007, 0x0206, 0x0007, 0x0207, 0x0007, 0x0208, 0x0007, 0x0209, 0x0007
    .hword 0x020a, 0x0007, 0x020b, 0x0007, 0x020c, 0x0007, 0x020d, 0x0007, 0x020e, 0x0007, 0x020f, 0x0007, 0x0210, 0x0007, 0x0211, 0x0007, 0x0212, 0x0007, 0x0213, 0x0007
    .hword 0x0214, 0x0007, 0x0215, 0x0007, 0x0216, 0x0007, 0x0217, 0x0007, 0x0218, 0x0007, 0x0219, 0x0007, 0x021a, 0x0007, 0x021b, 0x0406, 0x021c, 0x0005, 0x021d, 0x0005
    .hword 0x0300, 0x0008, 0x0301, 0x0008, 0x0302, 0x0806, 0x0303, 0x0007, 0x0304, 0x0007, 0x0305, 0x0007, 0x0306, 0x0007, 0x0307, 0x0007, 0x0308, 0x0007, 0x0309, 0x0007
    .hword 0x030a, 0x0007, 0x030b, 0x0007, 0x030c, 0x0007, 0x030d, 0x0007, 0x030e, 0x0007, 0x030f, 0x0007, 0x0310, 0x0007, 0x0311, 0x0007, 0x0312, 0x0007, 0x0313, 0x0007
    .hword 0x0314, 0x0007, 0x0315, 0x0007, 0x0316, 0x0007, 0x0317, 0x0007, 0x0318, 0x0007, 0x0319, 0x0007, 0x031a, 0x0007, 0x031b, 0x0009, 0x031c, 0x0008, 0x031d, 0x0008
    .hword 0x0400, 0x0000, 0x0401, 0x0000, 0x0402, 0x0802, 0x0403, 0x0803, 0x0404, 0x0804, 0x0405, 0x0804, 0x0406, 0x0804, 0x0407, 0x0804, 0x0408, 0x0804, 0x0409, 0x0804
    .hword 0x040a, 0x0804, 0x040b, 0x0804, 0x040c, 0x0804, 0x040d, 0x0804, 0x040e, 0x0804, 0x040f, 0x0804, 0x0410, 0x0804, 0x0411, 0x0804, 0x0412, 0x0804, 0x0413, 0x0804
    .hword 0x0414, 0x0804, 0x0415, 0x0804, 0x0416, 0x0804, 0x0417, 0x0804, 0x0418, 0x0804, 0x0419, 0x0804, 0x041a, 0x000a, 0x041b, 0x000b, 0x041c, 0x0000, 0x041d, 0x0000
    .hword 0x0500, 0x0001, 0x0501, 0x0001, 0x0502, 0x0001, 0x0503, 0x0001, 0x0504, 0x0001, 0x0505, 0x0001, 0x0506, 0x0001, 0x0507, 0x0001, 0x0508, 0x0001, 0x0509, 0x0001
    .hword 0x050a, 0x0001, 0x050b, 0x0001, 0x050c, 0x0001, 0x050d, 0x0001, 0x050e, 0x0001, 0x050f, 0x0001, 0x0510, 0x0001, 0x0511, 0x0001, 0x0512, 0x0001, 0x0513, 0x0001
    .hword 0x0514, 0x0001, 0x0515, 0x0001, 0x0516, 0x0001, 0x0517, 0x0001, 0x0518, 0x0001, 0x0519, 0x0001, 0x051a, 0x0001, 0x051b, 0x0001, 0x051c, 0x0001, 0x051d, 0x0001
    .hword 0x0600, 0x0005, 0x0601, 0x0005, 0x0602, 0x0005, 0x0603, 0x0005, 0x0604, 0x0005, 0x0605, 0x0005, 0x0606, 0x0005, 0x0607, 0x0005, 0x0608, 0x0005, 0x0609, 0x0005
    .hword 0x060a, 0x0005, 0x060b, 0x0005, 0x060c, 0x0005, 0x060d, 0x0005, 0x060e, 0x0005, 0x060f, 0x0005, 0x0610, 0x0005, 0x0611, 0x0005, 0x0612, 0x0005, 0x0613, 0x0005
    .hword 0x0614, 0x0005, 0x0615, 0x0005, 0x0616, 0x0005, 0x0617, 0x0005, 0x0618, 0x0005, 0x0619, 0x0005, 0x061a, 0x0005, 0x061b, 0x0005, 0x061c, 0x0005, 0x061d, 0x0005
    .hword 0x0700, 0x0008, 0x0701, 0x0002, 0x0702, 0x0003, 0x0703, 0x0004, 0x0704, 0x0004, 0x0705, 0x0004, 0x0706, 0x0004, 0x0707, 0x0004, 0x0708, 0x0004, 0x0709, 0x0004
    .hword 0x070a, 0x0004, 0x070b, 0x0004, 0x070c, 0x0004, 0x070d, 0x0004, 0x070e, 0x0004, 0x070f, 0x0004, 0x0710, 0x0004, 0x0711, 0x0004, 0x0712, 0x0004, 0x0713, 0x0004
    .hword 0x0714, 0x0004, 0x0715, 0x0004, 0x0716, 0x0004, 0x0717, 0x0004, 0x0718, 0x0004, 0x0719, 0x0004, 0x071a, 0x0004, 0x071b, 0x0403, 0x071c, 0x0402, 0x071d, 0x0008
    .hword 0x0800, 0x0000, 0x0801, 0x0006, 0x0802, 0x0007, 0x0803, 0x0007, 0x0804, 0x0007, 0x0805, 0x0007, 0x0806, 0x0007, 0x0807, 0x0007, 0x0808, 0x0007, 0x0809, 0x0007
    .hword 0x080a, 0x0007, 0x080b, 0x0007, 0x080c, 0x0007, 0x080d, 0x0007, 0x080e, 0x0007, 0x080f, 0x0007, 0x0810, 0x0007, 0x0811, 0x0007, 0x0812, 0x0007, 0x0813, 0x0007
    .hword 0x0814, 0x0007, 0x0815, 0x0007, 0x0816, 0x0007, 0x0817, 0x0007, 0x0818, 0x0007, 0x0819, 0x0007, 0x081a, 0x0007, 0x081b, 0x0007, 0x081c, 0x0406, 0x081d, 0x0000
    .hword 0x0900, 0x0001, 0x0901, 0x000c, 0x0902, 0x0007, 0x0903, 0x0007, 0x0904, 0x0007, 0x0905, 0x0007, 0x0906, 0x0007, 0x0907, 0x0007, 0x0908, 0x0007, 0x0909, 0x0007
    .hword 0x090a, 0x0007, 0x090b, 0x0007, 0x090c, 0x0007, 0x090d, 0x0007, 0x090e, 0x0007, 0x090f, 0x0007, 0x0910, 0x0007, 0x0911, 0x0007, 0x0912, 0x0007, 0x0913, 0x0007
    .hword 0x0914, 0x0007, 0x0915, 0x0007, 0x0916, 0x0007, 0x0917, 0x0007, 0x0918, 0x0007, 0x0919, 0x0007, 0x091a, 0x0007, 0x091b, 0x0007, 0x091c, 0x040c, 0x091d, 0x0001
    .hword 0x0a00, 0x0005, 0x0a01, 0x000c, 0x0a02, 0x0007, 0x0a03, 0x0007, 0x0a04, 0x0007, 0x0a05, 0x0007, 0x0a06, 0x0007, 0x0a07, 0x0007, 0x0a08, 0x0007, 0x0a09, 0x0007
    .hword 0x0a0a, 0x0007, 0x0a0b, 0x0007, 0x0a0c, 0x0007, 0x0a0d, 0x0007, 0x0a0e, 0x0007, 0x0a0f, 0x0007, 0x0a10, 0x0007, 0x0a11, 0x0007, 0x0a12, 0x0007, 0x0a13, 0x0007
    .hword 0x0a14, 0x0007, 0x0a15, 0x0007, 0x0a16, 0x0007, 0x0a17, 0x0007, 0x0a18, 0x0007, 0x0a19, 0x0007, 0x0a1a, 0x0007, 0x0a1b, 0x0007, 0x0a1c, 0x040c, 0x0a1d, 0x0005
    .hword 0x0b00, 0x0008, 0x0b01, 0x000c, 0x0b02, 0x0007, 0x0b03, 0x0007, 0x0b04, 0x0007, 0x0b05, 0x0007, 0x0b06, 0x0007, 0x0b07, 0x0007, 0x0b08, 0x0007, 0x0b09, 0x0007
    .hword 0x0b0a, 0x0007, 0x0b0b, 0x0007, 0x0b0c, 0x0007, 0x0b0d, 0x0007, 0x0b0e, 0x0007, 0x0b0f, 0x0007, 0x0b10, 0x0007, 0x0b11, 0x0007, 0x0b12, 0x0007, 0x0b13, 0x0007
    .hword 0x0b14, 0x0007, 0x0b15, 0x0007, 0x0b16, 0x0007, 0x0b17, 0x0007, 0x0b18, 0x0007, 0x0b19, 0x0007, 0x0b1a, 0x0007, 0x0b1b, 0x0007, 0x0b1c, 0x040c, 0x0b1d, 0x0008
    .hword 0x0c00, 0x0000, 0x0c01, 0x000c, 0x0c02, 0x0007, 0x0c03, 0x0007, 0x0c04, 0x0007, 0x0c05, 0x0007, 0x0c06, 0x0007, 0x0c07, 0x0007, 0x0c08, 0x0007, 0x0c09, 0x0007
    .hword 0x0c0a, 0x0007, 0x0c0b, 0x0007, 0x0c0c, 0x0007, 0x0c0d, 0x0007, 0x0c0e, 0x0007, 0x0c0f, 0x0007, 0x0c10, 0x0007, 0x0c11, 0x0007, 0x0c12, 0x0007, 0x0c13, 0x0007
    .hword 0x0c14, 0x0007, 0x0c15, 0x0007, 0x0c16, 0x0007, 0x0c17, 0x0007, 0x0c18, 0x0007, 0x0c19, 0x0007, 0x0c1a, 0x0007, 0x0c1b, 0x0007, 0x0c1c, 0x040c, 0x0c1d, 0x0000
    .hword 0x0d00, 0x0001, 0x0d01, 0x000c, 0x0d02, 0x0007, 0x0d03, 0x0007, 0x0d04, 0x0007, 0x0d05, 0x0007, 0x0d06, 0x0007, 0x0d07, 0x0007, 0x0d08, 0x0007, 0x0d09, 0x0007
    .hword 0x0d0a, 0x0007, 0x0d0b, 0x0007, 0x0d0c, 0x0007, 0x0d0d, 0x0007, 0x0d0e, 0x0007, 0x0d0f, 0x0007, 0x0d10, 0x0007, 0x0d11, 0x0007, 0x0d12, 0x0007, 0x0d13, 0x0007
    .hword 0x0d14, 0x0007, 0x0d15, 0x0007, 0x0d16, 0x0007, 0x0d17, 0x0007, 0x0d18, 0x0007, 0x0d19, 0x0007, 0x0d1a, 0x0007, 0x0d1b, 0x0007, 0x0d1c, 0x040c, 0x0d1d, 0x0001
    .hword 0x0e00, 0x0005, 0x0e01, 0x000c, 0x0e02, 0x0007, 0x0e03, 0x0007, 0x0e04, 0x0007, 0x0e05, 0x0007, 0x0e06, 0x0007, 0x0e07, 0x0007, 0x0e08, 0x0007, 0x0e09, 0x0007
    .hword 0x0e0a, 0x0007, 0x0e0b, 0x0007, 0x0e0c, 0x0007, 0x0e0d, 0x0007, 0x0e0e, 0x0007, 0x0e0f, 0x0007, 0x0e10, 0x0007, 0x0e11, 0x0007, 0x0e12, 0x0007, 0x0e13, 0x0007
    .hword 0x0e14, 0x0007, 0x0e15, 0x0007, 0x0e16, 0x0007, 0x0e17, 0x0007, 0x0e18, 0x0007, 0x0e19, 0x0007, 0x0e1a, 0x0007, 0x0e1b, 0x0007, 0x0e1c, 0x040c, 0x0e1d, 0x0005
    .hword 0x0f00, 0x0008, 0x0f01, 0x000c, 0x0f02, 0x0007, 0x0f03, 0x0007, 0x0f04, 0x0007, 0x0f05, 0x0007, 0x0f06, 0x0007, 0x0f07, 0x0007, 0x0f08, 0x0007, 0x0f09, 0x0007
    .hword 0x0f0a, 0x0007, 0x0f0b, 0x0007, 0x0f0c, 0x0007, 0x0f0d, 0x0007, 0x0f0e, 0x0007, 0x0f0f, 0x0007, 0x0f10, 0x0007, 0x0f11, 0x0007, 0x0f12, 0x0007, 0x0f13, 0x0007
    .hword 0x0f14, 0x0007, 0x0f15, 0x0007, 0x0f16, 0x0007, 0x0f17, 0x0007, 0x0f18, 0x0007, 0x0f19, 0x0007, 0x0f1a, 0x0007, 0x0f1b, 0x0007, 0x0f1c, 0x040c, 0x0f1d, 0x0008
    .hword 0x1000, 0x0000, 0x1001, 0x000c, 0x1002, 0x0007, 0x1003, 0x0007, 0x1004, 0x0007, 0x1005, 0x0007, 0x1006, 0x0007, 0x1007, 0x0007, 0x1008, 0x0007, 0x1009, 0x0007
    .hword 0x100a, 0x0007, 0x100b, 0x0007, 0x100c, 0x0007, 0x100d, 0x0007, 0x100e, 0x0007, 0x100f, 0x0007, 0x1010, 0x0007, 0x1011, 0x0007, 0x1012, 0x0007, 0x1013, 0x0007
    .hword 0x1014, 0x0007, 0x1015, 0x0007, 0x1016, 0x0007, 0x1017, 0x0007, 0x1018, 0x0007, 0x1019, 0x0007, 0x101a, 0x0007, 0x101b, 0x0007, 0x101c, 0x040c, 0x101d, 0x0000
    .hword 0x1100, 0x0001, 0x1101, 0x0806, 0x1102, 0x0007, 0x1103, 0x0007, 0x1104, 0x0007, 0x1105, 0x0007, 0x1106, 0x0007, 0x1107, 0x0007, 0x1108, 0x0007, 0x1109, 0x0007
    .hword 0x110a, 0x0007, 0x110b, 0x0007, 0x110c, 0x0007, 0x110d, 0x0007, 0x110e, 0x0007, 0x110f, 0x0007, 0x1110, 0x0007, 0x1111, 0x0007, 0x1112, 0x0007, 0x1113, 0x0007
    .hword 0x1114, 0x0007, 0x1115, 0x0007, 0x1116, 0x0007, 0x1117, 0x0007, 0x1118, 0x0007, 0x1119, 0x0007, 0x111a, 0x0007, 0x111b, 0x0007, 0x111c, 0x0009, 0x111d, 0x0001
    .hword 0x1200, 0x0005, 0x1201, 0x0802, 0x1202, 0x0803, 0x1203, 0x0804, 0x1204, 0x0804, 0x1205, 0x0804, 0x1206, 0x0804, 0x1207, 0x0804, 0x1208, 0x0804, 0x1209, 0x0804
    .hword 0x120a, 0x0804, 0x120b, 0x0804, 0x120c, 0x0804, 0x120d, 0x0804, 0x120e, 0x0804, 0x120f, 0x0804, 0x1210, 0x0804, 0x1211, 0x0804, 0x1212, 0x0804, 0x1213, 0x0804
    .hword 0x1214, 0x0804, 0x1215, 0x0804, 0x1216, 0x0804, 0x1217, 0x0804, 0x1218, 0x0804, 0x1219, 0x0804, 0x121a, 0x0804, 0x121b, 0x000a, 0x121c, 0x000b, 0x121d, 0x0005
    .hword 0x1300, 0x0008, 0x1301, 0x0008, 0x1302, 0x0008, 0x1303, 0x0008, 0x1304, 0x0008, 0x1305, 0x0008, 0x1306, 0x0008, 0x1307, 0x0008, 0x1308, 0x0008, 0x1309, 0x0008
    .hword 0x130a, 0x0008, 0x130b, 0x0008, 0x130c, 0x0008, 0x130d, 0x0008, 0x130e, 0x0008, 0x130f, 0x0008, 0x1310, 0x0008, 0x1311, 0x0008, 0x1312, 0x0008, 0x1313, 0x0008
    .hword 0x1314, 0x0008, 0x1315, 0x0008, 0x1316, 0x0008, 0x1317, 0x0008, 0x1318, 0x0008, 0x1319, 0x0008, 0x131a, 0x0008, 0x131b, 0x0008, 0x131c, 0x0008, 0x131d, 0x0008
starter_deck_obj_palette:
    .hword 0x83e0, 0x0400, 0x8403, 0xb000, 0x0c62, 0x1426, 0x1c0a, 0xa428
    .hword 0x806a, 0x18a6, 0xb0a4, 0x0d22, 0xa42e, 0x806e, 0x50a1, 0xbc4c
    .hword 0x04ea, 0x9453, 0x28e9, 0xb071, 0x3926, 0x9984, 0x890d, 0x3caf
    .hword 0x84d3, 0xb12b, 0x5964, 0x2911, 0x3cd4, 0x88ba, 0x25e6, 0x358b
    .hword 0x0d90, 0xcd12, 0x9137, 0xbcf7, 0x5cf6, 0x39ce, 0xe5c7, 0xc5eb
    .hword 0x39b1, 0x7dc6, 0x2e68, 0x857d, 0x99f4, 0xed1b, 0xd198, 0xaec9
    .hword 0x4e8c, 0xc613, 0x9e36, 0xe212, 0x09fe, 0xaa78, 0x0e5f, 0x563a
    .hword 0x62ee, 0x8ebf, 0x62d7, 0xbadb, 0x135f, 0x673e, 0x83ff, 0x67ff
    .incbin "roms/2343.gba", 0x1E14B54, 0x180
starter_deck_obj_tiles:
    .incbin "roms/2343.gba", 0x1E14CD4, 0x4000
icon_cursor_palette:
    .hword 0x83e0, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000
    .hword 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x7dc6, 0x83ff
icon_cursor_tiles:
    .word 0xffffffff, 0xeeeeeeef, 0xeeeeeeef, 0xeeeeeeef, 0xeeeeeeef, 0xeeeeeeef, 0xeeeeeeef, 0xeeeeeeef
    .word 0xffffffff, 0xeeeeeeee, 0xeeeeeeee, 0xeeeeeeee, 0xeeeeeeee, 0xeeeeeeee, 0xeeeeeeee, 0xeeeeeeee
    .word 0xffffffff, 0xfeeeeeee, 0xfeeeeeee, 0xfeeeeeee, 0xfeeeeeee, 0xfeeeeeee, 0xfeeeeeee, 0xfeeeeeee
    .word 0xeeeeeeef, 0xeeeeeeef, 0xeeeeeeef, 0xeeeeeeef, 0xeeeeeeef, 0xeeeeeeef, 0xeeeeeeef, 0xeeeeeeef
    .word 0xeeeeeeee, 0xeeeeeeee, 0xeeeeeeee, 0xeeeeeeee, 0xeeeeeeee, 0xeeeeeeee, 0xeeeeeeee, 0xeeeeeeee
    .word 0xfeeeeeee, 0xfeeeeeee, 0xfeeeeeee, 0xfeeeeeee, 0xfeeeeeee, 0xfeeeeeee, 0xfeeeeeee, 0xfeeeeeee
    .word 0xeeeeeeef, 0xeeeeeeef, 0xeeeeeeef, 0xeeeeeeef, 0xeeeeeeef, 0xeeeeeeef, 0xeeeeeeef, 0xffffffff
    .word 0xeeeeeeee, 0xeeeeeeee, 0xeeeeeeee, 0xeeeeeeee, 0xeeeeeeee, 0xeeeeeeee, 0xeeeeeeee, 0xffffffff
    .word 0xfeeeeeee, 0xfeeeeeee, 0xfeeeeeee, 0xfeeeeeee, 0xfeeeeeee, 0xfeeeeeee, 0xfeeeeeee, 0xffffffff
    .incbin "roms/2343.gba", 0x1E18E14, 0xB8C0

@ 卡表数字/图标 sheet (load_card_list_digit_icon_tiles_and_palettes, 116 tiles 4bpp, 3712 B)
card_list_stat_icon_tiles:  @ 0x09e246d4 BG tile 0x21d 起 7 个统计图标；本文件内另有 row/grid mark、digit、small digit、obj_tiles_360/380/3a0、count glyph、scrollbar 子块（标签见 constants/rom_data.inc）
	.incbin "graphics/bin/ui-misc/_MERGED_HUD_sheet_01E246D4_01E25554.bin"

@ 卡表窗口框 tile（4bpp，3x3 tile = 9 个，0x120 B）：左上、上边、右上、左边、中心、右边、左下、下边、右下；
@ draw_card_list_message_frame 复制到 BG tile 0xa0（CARD_LIST_BG1_PANEL_TILES_VRAM）拼消息框，
@ 0x08109a44 / 0x0810a938 处的 F23 代码以 tile_2d_row_copy 3x3 载入
card_list_window_frame_tiles:  @ 0x09e25554
	.incbin "roms/2343.gba", 0x1E25554, 0x120

@ 模式 1/3 OBJ sheets (load_card_list_mode_obj_tiles)
card_list_timer_digit_tiles:  @ 0x09e25674 模式 1 计时器 11 个 1x2 tile 字形（0..9 与分隔符），每个 0x40 B
	.incbin "graphics/bin/ui-misc/FUN081016c0_s1_small_01E25674.bin"
card_list_mode1_marker_tiles:  @ 0x09e25934 模式 1 的 12x2 tile（三个 32x16 精灵）
	.incbin "graphics/bin/ui-misc/FUN081016c0_s1_big_01E25934.bin"
card_list_mode3_marker_tiles:  @ 0x09e25c34 模式 3 六个 2x2 tile 块，每块 0x80 B
	.incbin "graphics/bin/ui-misc/FUN081016c0_s3_01E25C34.bin"

@ 卡表光标精灵 tile：两块 4x4 tile（4bpp，各 0x200 B），show_card_list_cursor_sprite 按记录半字 0 选块复制到 OBJ tile 0x39c
card_list_cursor_sprite_tiles:  @ 0x09e25f34
	.incbin "roms/2343.gba", 0x1E25F34, 0x400
@ 选项格框 BG tile（4bpp 20 个）：open_card_list_option_grid 复制到 BG tile 0xa0..0xb3；
@ 0xa0..0xa7 框角与边，0xa8..0xb3 三组 2x2 格底（记录 +4/+5 选组）
card_list_option_grid_frame_tiles:  @ 0x09e26334
	.incbin "roms/2343.gba", 0x1E26334, 0x280

@ 卡表图标 sheet 13 张（8bpp 16x16，每项 0x100 B = 4x2 tile）：get_card_list_icon_sheet_item_ptr(s, i) 返回
@ 第 s 张基址 + i*0x100；选项格框记录 +0 与排序键浮窗选 sheet。sheet 2..9 的项数与
@ map_value_to_card_list_icon_item 的 (值, 项) 对表条数一致；sheet 10..12（_alt）沿用 6..8 的对表
card_list_card_action_icon_sheet:  @ 0x09e265b4 sheet 0，5 项；外观：箱/包状图标 3 个（下标 0、1、3）、S 形花纹图案 1 个（下标 2）与 1 个放大镜（下标 4）
	.incbin "graphics/bin/ui-misc/switch_sheets/case_0_0x01E265B4.bin"
card_list_category_action_icon_sheet:  @ 0x09e26ab4 sheet 1，6 项；外观：带数字 1..5 的心形 5 个与 1 个放大镜
	.incbin "graphics/bin/ui-misc/switch_sheets/case_1_0x01E26AB4.bin"
card_list_sort_key_icon_sheet:  @ 0x09e270b4 sheet 2，11 项
	.incbin "graphics/bin/ui-misc/switch_sheets/case_2_0x01E270B4.bin"
card_list_category_threshold_icon_sheet:  @ 0x09e27bb4 sheet 3，5 项；外观：带数字 1..5 的心形，前 4 个带上箭头
	.incbin "graphics/bin/ui-misc/switch_sheets/case_3_0x01E27BB4.bin"
card_list_card_type_filter_icon_sheet:  @ 0x09e280b4 sheet 4，9 项；外观：卡片图标 9 个：下标 0 为黑底上的 4 张小卡组合；下标 1..8 带暗红外框，卡面红/褐/黑/黄色不等，其中下标 3、6 为两张卡组合，其余为单张
	.incbin "graphics/bin/ui-misc/switch_sheets/case_4_0x01E280B4.bin"
card_list_level_range_filter_icon_sheet:  @ 0x09e289b4 sheet 5，4 项
	.incbin "graphics/bin/ui-misc/switch_sheets/case_5_0x01E289B4.bin"
card_attribute_icon_sheet:  @ 0x09e28db4 属性图标 10 项，每项 0x100 B（4x2 tile），行号由 map_value_to_card_list_icon_item 给出
	.incbin "graphics/bin/ui-misc/switch_sheets/case_6_0x01E28DB4.bin"
card_attribute_icon_sheet_alt:  @ 0x09e297b4 sheet 10，10 项；外观：属性徽章（外圈带彩色环）
	.incbin "graphics/bin/ui-misc/switch_sheets/case_a_0x01E297B4.bin"
card_race_icon_sheet:  @ 0x09e2a1b4 种族图标 22 项，每项 0x100 B（4x2 tile），行号由 map_value_to_card_list_icon_item 给出
	.incbin "graphics/bin/ui-misc/switch_sheets/case_7_0x01E2A1B4.bin"
card_race_icon_sheet_alt:  @ 0x09e2b7b4 sheet 11，22 项
	.incbin "graphics/bin/ui-misc/switch_sheets/case_b_0x01E2B7B4.bin"
card_spell_trap_icon_sheet:  @ 0x09e2cdb4 魔法/陷阱细分图标 8 项，每项 0x100 B（4x2 tile），行号由 map_value_to_card_list_icon_item 给出
	.incbin "graphics/bin/ui-misc/switch_sheets/case_8_0x01E2CDB4.bin"
card_spell_trap_icon_sheet_alt:  @ 0x09e2d5b4 sheet 12，8 项
	.incbin "graphics/bin/ui-misc/switch_sheets/case_c_0x01E2D5B4.bin"
card_status_sprite_sheet:  @ 0x09e2ddb4 (32+1 card status OBJ sprite items, 0x100B each, index 0..31 active)
	.incbin "graphics/bin/ui-misc/switch_sheets/case_9_0x01E2DDB4.bin"

@ 卡表列表行底 tile（4bpp，24x2 tile = 0x600 B）：card_list_kind_gfx_sets +0，复制到 BG0 tile 0x40 + 槽*48
card_list_row_bg_tiles_menu:  @ 0x09e2feb4 种类 0（牌组菜单）
	.incbin "roms/2343.gba", 0x1E2FEB4, 0x600
card_list_row_bg_tiles_list:  @ 0x09e304b4 种类 1..6
	.incbin "roms/2343.gba", 0x1E304B4, 0x600
@ 卡表行光标 OBJ tile（4bpp，12x2 tile，每行 0x180 B）：card_list_kind_gfx_sets +8，载入 OBJ tile 0x354
card_list_row_cursor_tiles_menu:  @ 0x09e30ab4 种类 0
	.incbin "roms/2343.gba", 0x1E30AB4, 0x300
card_list_row_cursor_tiles_list:  @ 0x09e30db4 种类 1..6
	.incbin "roms/2343.gba", 0x1E30DB4, 0x300

@ 卡表滚动箭头 OBJ tile（4bpp，8x2 tile）：load_card_list_scroll_arrow_gfx 载入 OBJ tile 0x318；
@ 2x2 tile 块依次为上箭头、下箭头，以及计时器 +0x2e / +0x30 非 0 时替换显示的上、下箭头帧（draw_card_list_scroll_arrow_sprites）
card_list_scroll_arrow_tiles:  @ 0x09e310b4
	.incbin "graphics/bin/ui-misc/FUN081066fc_obj_01E310B4.bin"

	.incbin "roms/2343.gba", 0x1E312B4, 0x2A0

@ card-mini-frame OBJ 调色板（ROM偏移 0x1E31554 - 0x1E31713，0x1C0 B）
	.include "data/card-mini-frame-palette.s"

@ 后 16MB 中间段后部：ROM偏移 0x1E31714 - 0x1E58D0D
@ 已拆分：
@   - 0x1E31714..0x1E31754 (0x40 B): 卡表 BG 调色板 10（菜单 / 列表）
@   - 0x1E31754..0x1E31774 (0x20 B): 卡表行光标 OBJ 调色板 (cycle_card_list_row_cursor_palette)
@   - 0x1E31774..0x1E31794 (0x20 B): 卡表行光标 OBJ 调色板（列表种类 1..6）
@   - 0x1E31794..0x1E317B4 (0x20 B): 卡表滚动箭头 OBJ 调色板 (load_card_list_scroll_arrow_gfx)
@   - 0x1E317B4..0x1E58D0B (0x27558 B) 含 demo 资源、SDK 断言、TitleEx 表与路径及后续数据，分界见下
@ 卡表 BG 调色板 10（card_list_kind_gfx_sets +4，复制到 CARD_LIST_BG_PALETTE10_RAM）
card_list_bg_palette_menu:  @ 0x09e31714 种类 0
	.incbin "roms/2343.gba", 0x1E31714, 0x20
card_list_bg_palette_list:  @ 0x09e31734 种类 1..6
	.incbin "roms/2343.gba", 0x1E31734, 0x20
@ 卡表行光标 OBJ 调色板 11（card_list_kind_gfx_sets +0xc）；种类 0 的一份同时是
@ cycle_card_list_row_cursor_palette 每帧循环色 11..14 的来源
card_list_row_cursor_palette:  @ 0x09e31754
	.incbin "graphics/bin/ui-misc/FUN081058c8_anim_pal_01E31754.bin"
card_list_row_cursor_palette_list:  @ 0x09e31774 种类 1..6
	.incbin "roms/2343.gba", 0x1E31774, 0x20
@ 卡表滚动箭头 OBJ 调色板 8（load_card_list_scroll_arrow_gfx）
card_list_scroll_arrow_palette:  @ 0x09e31794
	.incbin "graphics/bin/ui-misc/FUN081066fc_obj_pal_01E31794.bin"
	.incbin "roms/2343.gba", 0x1E317B4, 0x7F04      @ 0x1E317B4..0x1E396B8 demo 资源块前 (SDK 调试串等, 未结构化)
@ demo/exodia 资源块 (0x1E396B8..0x1E398DC, 548B)，生成: tools/rom-export/export_demo_exodia_resources.py
	.include "data/demo-exodia-resources.s"
@ 0x1E398DC..0x1E58D0C 内的 NNS/GL SDK 断言串与已核实的场景资源
@ 生成: tools/rom-export/export_assert_strings.py -> assert_carve_block.txt
@ ----------------------------------------------------------------------------
@ NNS/GL SDK 断言串 (suppress_assert_report file/expr 参数) — carve 自 0x1E317B4 blob 的
@ after-demo 段中被代码引用的断言字符串以具名 .asciz 保存。
@ TitleEx 半字表、文件路径、指针和动画位置另按消费者展开，未拆分部分保留 .incbin。
@ ----------------------------------------------------------------------------
gl_common_c_filename:
	.asciz "GL/GL_Common.c"
	.incbin "roms/2343.gba", 0x1E398EB, 0x1
assert_bright_16_bright_16:
	.asciz "bright >= -16 && bright <= 16"
	.incbin "roms/2343.gba", 0x1E3990A, 0x2
assert_blend1_0_blend1_16:
	.asciz "blend1 >= 0 && blend1 <= 16"
assert_blend2_0_blend2_16:
	.asciz "blend2 >= 0 && blend2 <= 16"
assert_u32_psrc_0x3_0:
	.asciz "((u32)pSrc & 0x3) == 0"
	.incbin "roms/2343.gba", 0x1E3995B, 0x1
gl_file_c_filename:
	.asciz "GL/GL_File.c"
	.incbin "roms/2343.gba", 0x1E39969, 0x3
assert_psrc:
	.asciz "pSrc"
	.incbin "roms/2343.gba", 0x1E39971, 0x3
assert_pkey:
	.asciz "pKey"
	.incbin "roms/2343.gba", 0x1E39979, 0x3   @ 3B 对齐填充
@ fs_load 用 3 个路径前缀魔数 (each NUL-terminated, 4B 对齐):
@   ".LZ" = 解压后缀；"#" = 语言占位符 (替换为 j/e/g/f/i/s)；"!" = 区域占位符 (替换为 'J'/'E')
fs_key_lz_suffix:
	.asciz ".LZ"                              @ 0x09e3997c (4B incl NUL)
fs_key_hash:
	.ascii "#\0\0\0"                          @ 0x09e39980 (1 char + 3B pad)
fs_key_excl:
	.ascii "!\0\0\0"                          @ 0x09e39984
fs_lang_char_j:
	.ascii "j\0\0\0"                          @ 0x09e39988 = JP language char
fs_lang_char_e:
	.ascii "e\0\0\0"                          @ 0x09e3998c = EN
fs_lang_char_g:
	.ascii "g\0\0\0"                          @ 0x09e39990 = DE (g for German)
fs_lang_char_f:
	.ascii "f\0\0\0"                          @ 0x09e39994 = FR
fs_lang_char_i:
	.ascii "i\0\0\0"                          @ 0x09e39998 = IT
fs_lang_char_s:
	.ascii "s\0\0\0"                          @ 0x09e3999c = ES
@ 6 ptr 表, gSettings 低 3 位 (language_id) ×4 索引, fs_load 入口 ldmia ×2 复制 24 B 进栈
fs_language_char_ptr_table:                   @ 0x09e399a0
	.word fs_lang_char_j                      @ language_id 0
	.word fs_lang_char_e                      @ language_id 1
	.word fs_lang_char_g                      @ language_id 2
	.word fs_lang_char_f                      @ language_id 3
	.word fs_lang_char_i                      @ language_id 4
	.word fs_lang_char_s                      @ language_id 5
assert_phead_comptype_1:
	.asciz "pHead->compType == 1"
	.incbin "roms/2343.gba", 0x1E399CD, 0x3   @ 0x1E399CD..0x1E399D0 对齐填充 (00 00 00)
@ trig_table: 256 项 s16 cos/sin 查表 (幅值 256 = Q8.8 的 1.0; 全圆 256 步, 1 步≈1.406°)
@   sin(a) = trig_table[a]; cos(a) = trig_table[a+0x40]; compute_bg_affine_matrix_scaled 用
@   trig[0]=0 trig[0x40]=256(sin90) trig[0x80]=0 trig[0xc0]=-256(sin270)
trig_table:
	.hword 0, 6, 12, 18, 25, 31, 37, 43, 49, 56, 62, 68, 74, 80, 86, 92
	.hword 97, 103, 109, 115, 120, 126, 131, 136, 142, 147, 152, 157, 162, 167, 171, 176
	.hword 181, 185, 189, 193, 197, 201, 205, 209, 212, 216, 219, 222, 225, 228, 231, 234
	.hword 236, 238, 241, 243, 244, 246, 248, 249, 251, 252, 253, 254, 254, 255, 255, 255
	.hword 256, 255, 255, 255, 254, 254, 253, 252, 251, 249, 248, 246, 244, 243, 241, 238
	.hword 236, 234, 231, 228, 225, 222, 219, 216, 212, 209, 205, 201, 197, 193, 189, 185
	.hword 181, 176, 171, 167, 162, 157, 152, 147, 142, 136, 131, 126, 120, 115, 109, 103
	.hword 97, 92, 86, 80, 74, 68, 62, 56, 49, 43, 37, 31, 25, 18, 12, 6
	.hword 0, -6, -12, -18, -25, -31, -37, -43, -49, -56, -62, -68, -74, -80, -86, -92
	.hword -97, -103, -109, -115, -120, -126, -131, -136, -142, -147, -152, -157, -162, -167, -171, -176
	.hword -181, -185, -189, -193, -197, -201, -205, -209, -212, -216, -219, -222, -225, -228, -231, -234
	.hword -236, -238, -241, -243, -244, -246, -248, -249, -251, -252, -253, -254, -254, -255, -255, -255
	.hword -256, -255, -255, -255, -254, -254, -253, -252, -251, -249, -248, -246, -244, -243, -241, -238
	.hword -236, -234, -231, -228, -225, -222, -219, -216, -212, -209, -205, -201, -197, -193, -189, -185
	.hword -181, -176, -171, -167, -162, -157, -152, -147, -142, -136, -131, -126, -120, -115, -109, -103
	.hword -97, -92, -86, -80, -74, -68, -62, -56, -49, -43, -37, -31, -25, -18, -12, -6
	.incbin "roms/2343.gba", 0x1E39BD0, 0x80   @ trig_table 之后剩余 blob
gl_oam_c_filename:
	.asciz "GL/GL_Oam.c"
assert_num_32:
	.asciz "num < 32"
	.incbin "roms/2343.gba", 0x1E39C65, 0x3
gl_scrollbar_c_filename:
	.asciz "GL/GL_Scrollbar.c"
	.incbin "roms/2343.gba", 0x1E39C7A, 0x2
assert_pthis:
	.asciz "pThis"
	.incbin "roms/2343.gba", 0x1E39C82, 0x806
ig2d_main_c_filename:
	.asciz "GL/IG2D_Main.c"
	.incbin "roms/2343.gba", 0x1E3A497, 0x1
assert_usedncebuff_ig2d_load_anm_max:
	.asciz "UsedNceBuff < IG2D_LOAD_ANM_MAX"
assert_usednanbuff_ig2d_load_anm_max:
	.asciz "UsedNanBuff < IG2D_LOAD_ANM_MAX"
assert_psequence:
	.asciz "pSequence"
	.incbin "roms/2343.gba", 0x1E3A4E2, 0x2
assert_bg_2_bg_3:
	.asciz "bg == 2 || bg == 3"
	.incbin "roms/2343.gba", 0x1E3A4F7, 0x1   @ 前缀 1B (00)
assert_expr_zero:
	.asciz "0"                                @ resolve_bg_affine_param_offset 的 assert(0) 表达式串
	.incbin "roms/2343.gba", 0x1E3A4FA, 0x2   @ 后缀 2B
assert_pcell_null:
	.asciz "( pCell ) != NULL"
	.incbin "roms/2343.gba", 0x1E3A50E, 0x2
assert_usedcellanm_nelems_cellanmbank:
	.asciz "UsedCellAnm < NELEMS(CellAnmBank)"
	.incbin "roms/2343.gba", 0x1E3A532, 0x2
assert_ppcellbank_null:
	.asciz "( ppCellBank ) != NULL"
	.incbin "roms/2343.gba", 0x1E3A54B, 0x1
assert_pfname_null:
	.asciz "( pFname ) != NULL"
	.incbin "roms/2343.gba", 0x1E3A55F, 0x1
assert_ppanimbank_null:
	.asciz "( ppAnimBank ) != NULL"
	.incbin "roms/2343.gba", 0x1E3A577, 0x1
assert_ppchardata_null:
	.asciz "( ppCharData ) != NULL"
	.incbin "roms/2343.gba", 0x1E3A58F, 0x1
assert_pppltdata_null:
	.asciz "( ppPltData ) != NULL"
	.incbin "roms/2343.gba", 0x1E3A5A6, 0x2
assert_psrcdata:
	.asciz "pSrcData"
	.incbin "roms/2343.gba", 0x1E3A5B1, 0x3
assert_ppltproxt:
	.asciz "pPltProxt"
	.incbin "roms/2343.gba", 0x1E3A5BE, 0x2
assert_false:
	.asciz "FALSE"
	.incbin "roms/2343.gba", 0x1E3A5C6, 0x2
assert_pbuf_null:
	.asciz "( pBuf ) != NULL"
	.incbin "roms/2343.gba", 0x1E3A5D9, 0x3
assert_ppanimbank_numsequences_0:
	.asciz "(*ppAnimBank)->numSequences != 0"
	.incbin "roms/2343.gba", 0x1E3A5FD, 0x3
assert_ppcellanim_null:
	.asciz "( *ppCellAnim ) != NULL"
assert_ppanimbank_psequencearrayhead:
	.asciz "( &((*ppAnimBank)->pSequenceArrayHead[i]) ) != NULL"
isd_draw_c_filename:
	.asciz "GL/ISD_Draw.c"
	.incbin "roms/2343.gba", 0x1E3A65A, 0x2     @ 前缀 2B
assert_expr_zero_65c:
	.asciz "0"                                  @ 0x09e3a65c ISD_Draw 类型 assert(0) 条件串
	.incbin "roms/2343.gba", 0x1E3A65E, 0x2     @ 2B align pad after assert_expr_zero_65c
char_frame_decode_lut:                            @ 0x09e3a660
	.incbin "roms/2343.gba", 0x1E3A660, 0x110   @ 272B: 68 entries x 4B halfword-pair decode LUT
	                                              @ LUT[2*char_idx + encode_mode] -> VRAM halfword
	                                              @ Consumed by: decode_char_frame_to_vram DWORD_08017410
prh_main_c_filename:
	.asciz "GL/PRH_Main.c"
	.incbin "roms/2343.gba", 0x1E3A77E, 0x2
assert_pdst_nameid:
	.asciz "pDst->nameID"
	.incbin "roms/2343.gba", 0x1E3A78D, 0x83B   @ 2107B: up to sprite_gfx_type_meta
sprite_gfx_type_meta:                             @ 0x09e3afc8
	.word 0x031e0000                              @ type0: [tile_start=0x00, tile_count=0x1e, screen_page=0x03, ...]
	.word 0x061e0300                              @ type1
	.word 0x081e0600                              @ type2
	.word 0x0a1e0800                              @ type3 (4 entries x 4B = 16B)
sprite_palette_type_table:                        @ 0x09e3afd8
	.byte 1, 1, 16, 16                            @ palette indices for sprite types 0..3 (4B)
banlist_jp_str_src:
	.incbin "roms/2343.gba", 0x1E3AFDC, 0x7C
name_char_group_47:
	.incbin "roms/2343.gba", 0x1E3B058, 0x8
name_char_group_46:
	.incbin "roms/2343.gba", 0x1E3B060, 0x8
name_char_group_45:
	.incbin "roms/2343.gba", 0x1E3B068, 0x8
name_char_group_44:
	.incbin "roms/2343.gba", 0x1E3B070, 0x8
name_char_group_43:
	.incbin "roms/2343.gba", 0x1E3B078, 0x8
name_char_group_42:
	.incbin "roms/2343.gba", 0x1E3B080, 0x8
name_char_group_41:
	.incbin "roms/2343.gba", 0x1E3B088, 0x8
name_char_group_40:
	.incbin "roms/2343.gba", 0x1E3B090, 0x8
name_char_group_39:
	.incbin "roms/2343.gba", 0x1E3B098, 0xC
name_char_group_37:
	.incbin "roms/2343.gba", 0x1E3B0A4, 0xC
name_char_group_36:
	.incbin "roms/2343.gba", 0x1E3B0B0, 0x4
name_char_group_35:
	.incbin "roms/2343.gba", 0x1E3B0B4, 0xC
name_char_group_34:
	.incbin "roms/2343.gba", 0x1E3B0C0, 0x8
name_char_group_33:
	.incbin "roms/2343.gba", 0x1E3B0C8, 0x8
name_char_group_32:
	.incbin "roms/2343.gba", 0x1E3B0D0, 0x8
name_char_group_31:
	.incbin "roms/2343.gba", 0x1E3B0D8, 0x8
name_char_group_30:
	.incbin "roms/2343.gba", 0x1E3B0E0, 0x8
name_char_group_29:
	.incbin "roms/2343.gba", 0x1E3B0E8, 0x10
name_char_group_28:
	.incbin "roms/2343.gba", 0x1E3B0F8, 0x10
name_char_group_27:
	.incbin "roms/2343.gba", 0x1E3B108, 0x10
name_char_group_26:
	.incbin "roms/2343.gba", 0x1E3B118, 0x10
name_char_group_25:
	.incbin "roms/2343.gba", 0x1E3B128, 0x10
name_char_group_24:
	.incbin "roms/2343.gba", 0x1E3B138, 0x8
name_char_group_23:
	.incbin "roms/2343.gba", 0x1E3B140, 0x8
name_char_group_22:
	.incbin "roms/2343.gba", 0x1E3B148, 0x8
name_char_group_21:
	.incbin "roms/2343.gba", 0x1E3B150, 0x8
name_char_group_20:
	.incbin "roms/2343.gba", 0x1E3B158, 0x8
name_char_group_19:
	.incbin "roms/2343.gba", 0x1E3B160, 0xC
name_char_group_18:
	.incbin "roms/2343.gba", 0x1E3B16C, 0xC
name_char_group_17:
	.incbin "roms/2343.gba", 0x1E3B178, 0x10
name_char_group_16:
	.incbin "roms/2343.gba", 0x1E3B188, 0xC
name_char_group_15:
	.incbin "roms/2343.gba", 0x1E3B194, 0xC
name_char_group_14:
	.incbin "roms/2343.gba", 0x1E3B1A0, 0xC
name_char_group_13:
	.incbin "roms/2343.gba", 0x1E3B1AC, 0xC
name_char_group_12:
	.incbin "roms/2343.gba", 0x1E3B1B8, 0xC
name_char_group_11:
	.incbin "roms/2343.gba", 0x1E3B1C4, 0xC
name_char_group_10:
	.incbin "roms/2343.gba", 0x1E3B1D0, 0xC
name_char_group_09:
	.incbin "roms/2343.gba", 0x1E3B1DC, 0xC
name_char_group_08:
	.incbin "roms/2343.gba", 0x1E3B1E8, 0xC
name_char_group_07:
	.incbin "roms/2343.gba", 0x1E3B1F4, 0xC
name_char_group_06:
	.incbin "roms/2343.gba", 0x1E3B200, 0xC
name_char_group_05:
	.incbin "roms/2343.gba", 0x1E3B20C, 0xC
name_char_group_04:
	.incbin "roms/2343.gba", 0x1E3B218, 0xC
name_char_group_03:
	.incbin "roms/2343.gba", 0x1E3B224, 0xC
name_char_group_02:
	.incbin "roms/2343.gba", 0x1E3B230, 0xC
name_char_group_01:
	.incbin "roms/2343.gba", 0x1E3B23C, 0xC
name_char_group_00:
	.incbin "roms/2343.gba", 0x1E3B248, 0x9
name_char_range_table:
	.incbin "roms/2343.gba", 0x1E3B251, 0x63
line_break_seq:
	.incbin "roms/2343.gba", 0x1E3B2B4, 0x4
name_main_c_filename:
	.asciz "NameInput/Name_main.c"
	.incbin "roms/2343.gba", 0x1E3B2CE, 0x2
assert_cnt_name_mojitbl_width_1_name:
	.asciz "(cnt + NAME_MOJITBL_WIDTH - 1) / NAME_MOJITBL_WIDTH * NAME_MOJITBL_WIDTH < sizeof(pThis->mojiTbl) / 2"
	.incbin "roms/2343.gba", 0x1E3B336, 0x2
assert_table_last_fmt:
	.asciz "TableLast(%d)\n"
	.incbin "roms/2343.gba", 0x1E3B347, 0x1
assert_dir_1_dir_1:
	.asciz "dir == 1 || dir == -1"
	.incbin "roms/2343.gba", 0x1E3B35E, 0x2   @ 2B pad before name_o paths
name_o_ncer_path:                              @ 0x09e3b360
	.asciz "name_input/name_o_01.LZncer"      @ 27+NUL=28B (4B-aligned, no extra pad)
name_o_nanr_path:                              @ 0x09e3b37c
	.asciz "name_input/name_o_01.LZnanr"      @ 27+NUL=28B
name_o_ncgr_path:                              @ 0x09e3b398
	.asciz "name_input/name_o_01.LZncgr"      @ 27+NUL=28B
name_o_nclr_path:                              @ 0x09e3b3b4
	.asciz "name_input/name_o_01.LZnclr"      @ 27+NUL=28B
name_o_resource_desc:                          @ 0x09e3b3d0 carve F: name_o_01 G2D resource desc (4 path ptrs)
	.word name_o_ncer_path
	.word name_o_nanr_path
	.word name_o_ncgr_path
	.word name_o_nclr_path
name_b_01_path:                                @ 0x09e3b3e0
	.asciz "name_input/name_b_01.LZ5bg"       @ 26+NUL=27B + 1B pad = 28B
	.byte 0x00                                 @ 1B align pad
name_b_02_path:                                @ 0x09e3b3fc
	.asciz "name_input/name_b_02.LZ5bg"       @ 26+NUL=27B + 1B pad = 28B
	.byte 0x00                                 @ 1B align pad
name_b_04_path:                                @ 0x09e3b418
	.asciz "name_input/name_b_04.LZ5bg"       @ 26+NUL=27B + 1B pad = 28B
	.byte 0x00                                 @ 1B align pad -> host end 0x1E3B434
assert_anmid_ig2d_getanmsequencescoun:
	.asciz "anmID < IG2D_GetAnmSequencesCount(pThis->pAnimBank[anmID])"
cursor_anim_data_a:                    @ 0x09e3b46f carve G: cursor anim frame bytes (12B x/y offsets for 5 cursor cells)
	.byte 6, 8, 10, 6, 8, 10, 10, 8, 10, 8, 10, 8
	.incbin "roms/2343.gba", 0x1E3B47B, 0x1   @ 1B gap
cursor_anim_data_b:                    @ 0x09e3b47c carve G: cursor anim coord table (7 s32 values)
	.word 0xffffffc1    @ cell 0: x_start (signed -63)
	.word 0x00000085    @ cell 1
	.word 0x00000019    @ cell 2
	.word 0x00000085    @ cell 3
	.word 0x00000071    @ cell 4
	.word 0x00000085    @ cell 5
	.word 0x000000c9    @ cell 6
	.incbin "roms/2343.gba", 0x1E3B498, 0xC     @ 0x09e3b498..0x09e3b4a4 (3 words: anim coords continued)
name_input_render_param_4b:                    @ 0x09e3b4a4 (4B render param block: 38 84 88 84; memcpy src in tick_name_input_render_by_state)
	.incbin "roms/2343.gba", 0x1E3B4A4, 0x4
name_input_default_name:                       @ 0x09e3b4a8 (SJIS "tesuto" default commit name; dispatch_name_input_confirm_state src)
	.incbin "roms/2343.gba", 0x1E3B4A8, 0x809   @ 0x09e3b4a8..0x09e3bcb1
banlist_char_candidate_str:                    @ 0x09e3bcb1 (90 SJIS pairs + null pair; init_banlist_pass_input_bg0_page)
	.incbin "roms/2343.gba", 0x1E3BCB1, 0xB6    @ 182B
	.incbin "roms/2343.gba", 0x1E3BD67, 0xD5    @ 0xd5 bytes prefix before ext_char_group
banlist_pass_ext_char_group:                   @ 0x09e3be3c (417B SJIS null-padded char groups; retreat_banlist_password_char_and_render)
	.incbin "roms/2343.gba", 0x1E3BE3C, 0x1A1  @ 417B ext char group data
banlist_pass_char_str:                         @ 0x09e3bfdd (99B SJIS char str; encode_pass_table_entry_to_line_buf)
	.incbin "roms/2343.gba", 0x1E3BFDD, 0x63    @ 99B
banlist_pass_alt_char:                         @ 0x09e3c040 (4B SJIS full-width space + null; encode_pass_table_entry_to_line_buf)
	.incbin "roms/2343.gba", 0x1E3C040, 0x4     @ 4B
rom_password_table:                            @ 0x09e3c044 (671x2B LE halfwords; load_banlist_password_table_from_rom)
	.incbin "roms/2343.gba", 0x1E3C044, 0x53E   @ 671*2=1342B
	.incbin "roms/2343.gba", 0x1E3C582, 0x2     @ trailing pad to host end
pass_main_c_filename:
	.asciz "PassInput/Pass_main.c"
	.incbin "roms/2343.gba", 0x1E3C59A, 0x2
assert_dir_1_dir_1_59c:
	.asciz "dir == 1 || dir == -1"
	.incbin "roms/2343.gba", 0x1E3C5B2, 0x2      @ 2B pre-pad
banlist_pass_obj_ncer_path:                    @ 0x09e3c5b4
	.incbin "roms/2343.gba", 0x1E3C5B4, 0x1C    @ "pass_input/pass_o_01.LZncer\0" (28B)
banlist_pass_obj_nanr_path:                    @ 0x09e3c5d0
	.incbin "roms/2343.gba", 0x1E3C5D0, 0x1C    @ "pass_input/pass_o_01.LZnanr\0" (28B)
banlist_pass_obj_ncgr_path:                    @ 0x09e3c5ec
	.incbin "roms/2343.gba", 0x1E3C5EC, 0x1C    @ "pass_input/pass_o_01.LZncgr\0" (28B)
banlist_pass_obj_nclr_path:                    @ 0x09e3c608
	.incbin "roms/2343.gba", 0x1E3C608, 0x1C    @ "pass_input/pass_o_01.LZnclr\0" (28B)
banlist_pass_obj_resource_desc:                @ 0x09e3c624 (4-word ptr struct; load_banlist_pass_input_scene_resources)
	.word banlist_pass_obj_ncer_path
	.word banlist_pass_obj_nanr_path
	.word banlist_pass_obj_ncgr_path
	.word banlist_pass_obj_nclr_path
banlist_pass_bg1_fs_path:                      @ 0x09e3c634
	.incbin "roms/2343.gba", 0x1E3C634, 0x1C    @ "pass_input/pass_b_01.LZ5bg\0" (28B)
banlist_pass_bg2_fs_path:                      @ 0x09e3c650
	.incbin "roms/2343.gba", 0x1E3C650, 0x20    @ "pass_input/moziire_b_01.LZ5bg\0\0\0" (32B)
assert_anmid_ig2d_getanmsequencescoun_670:
	.asciz "anmID < IG2D_GetAnmSequencesCount(pThis->pAnimBank[anmID])"
banlist_scroll_view_anim_params:               @ 0x09e3c6ab (6B: view-state anim params indexed by gSettings encoding bits; tick_banlist_scroll_view_by_state)
	.byte 0x06, 0x06, 0x07, 0x07, 0x07, 0x07
	.incbin "roms/2343.gba", 0x1E3C6B1, 0x3    @ 3 NUL bytes pad
assert_dstbuffid_0_dstbuffid_def_prhl:
	.asciz "dstBuffID >= 0 && dstBuffID < DEF_PRHLIST_MAX"
	.incbin "roms/2343.gba", 0x1E3C6E2, 0x88E
shu_main_c_filename:
	.asciz "Shuen/SHU_main.c"
	.incbin "roms/2343.gba", 0x1E3CF81, 0x3
assert_anmid_ig2d_getanmsequencescoun_f84:
	.asciz "anmID < IG2D_GetAnmSequencesCount(pThis->pAnimBank[anmID])"
	.incbin "roms/2343.gba", 0x1E3CFBF, 0x9C5
vij_main_c_filename:
	.asciz "Vija/VIJ_main.c"
assert_anmid_ig2d_getanmsequencescoun_994:
	.asciz "anmID < IG2D_GetAnmSequencesCount(pThis->pAnimBank[anmID])"
	.incbin "roms/2343.gba", 0x1E3D9CF, 0x5        @ 5B pre-pad (bytes 00 01 02 01 00)
vija_bg_jp_path:                                   @ GBA 0x09e3d9d4
	.asciz "demo/vija/BG1_all.LZ5bg"              @ 24B (23 chars + NUL, 4-byte aligned)
vija_bg_us_path:                                   @ GBA 0x09e3d9ec
	.asciz "demo/vija/BG1_all_US.LZ5bg"           @ 27B (26 chars + NUL)
	.byte  0x0                                     @ 1B alignment pad -> total 28B
vija_bg_fs_path_pair:                              @ GBA 0x09e3da08 (ref: DAT_0801cbf4)
	.word  vija_bg_jp_path                         @ [0] JP FS path ptr
	.word  vija_bg_us_path                         @ [4] US FS path ptr
vija_obj_slot_seq:                                 @ GBA 0x09e3da10 (ref: DAT_0801ce00)
	.byte  0x01, 0x03, 0x00, 0x02, 0x04           @ OBJ slot index sequence [phase 0..4]
	.byte  0x0, 0x0, 0x0                           @ 3B pad
	.incbin "roms/2343.gba", 0x1E3DA18, 0x1534    @ remainder prefix [0x1e3da18..0x1e3ef4b]
monster_slot_order_table:                        @ GBA 0x09e3ef4c, ref: find_first_placeable_monster_slot
MONSTER_SLOT_ORDER_TABLE = monster_slot_order_table
	.word 2                                      @ preferred slot idx [0]
	.word 3                                      @ preferred slot idx [1]
	.word 1                                      @ preferred slot idx [2]
	.word 4                                      @ preferred slot idx [3]
	.word 0                                      @ preferred slot idx [4]
available_slot_order_table:                      @ GBA 0x09e3ef60, ref: find_first_available_monster_slot_for_player
AVAIL_SLOT_ORDER_TABLE = available_slot_order_table
	.word 2                                      @ preferred slot idx [0]
	.word 3                                      @ preferred slot idx [1]
	.word 1                                      @ preferred slot idx [2]
	.word 4                                      @ preferred slot idx [3]
	.word 0                                      @ preferred slot idx [4]
field_spell_atk_bonus_table:                    @ GBA 0x09e3ef74; 6x24 s16 ATK bonus table (field spell cards Forest/Wasteland/Mountain/Sogen/Umi/Yami, row=card_id-0x10f0, col=field_level)
	.incbin "roms/2343.gba", 0x1E3EF74, 0x120   @ table data (6 rows x 24 s16, stride=0x30)
zone_monster_field_bonus_table:                 @ GBA 0x09e3f094; 14 entries x 16B (13 valid + 1 sentinel)
	@ Each entry: {card_id(s16), bonus_forest, bonus_wasteland, bonus_mountain, bonus_sogen, bonus_umi, bonus_yami, pad}
	@ entries [0..6]: field-spell ATK bonuses; entries [7..12]: CID-encoded associated-card entries
	@ [0] Hoshiningen: Forest+500, Wasteland-400
	.hword  0x1192,  500, -400,    0,    0,    0,    0,    0
	@ [1] Witch's Apprentice: Forest-400, Wasteland+500
	.hword  0x121a, -400,  500,    0,    0,    0,    0,    0
	@ [2] Star Boy: Mountain+500, Sogen-400
	.hword  0x11b2,    0,    0,  500, -400,    0,    0,    0
	@ [3] Little Chimera: Mountain-400, Sogen+500
	.hword  0x11fc,    0,    0, -400,  500,    0,    0,    0
	@ [4] Milus Radiant: Umi+500, Yami-400
	.hword  0x11b5,    0,    0,    0,    0,  500, -400,    0
	@ [5] Bladefly: Umi-400, Yami+500
	.hword  0x1207,    0,    0,    0,    0, -400,  500,    0
	@ [6] Harpie Lady 1: Yami+300
	.hword  0x182a,    0,    0,    0,    0,    0,  300,    0
	@ [7..12]: CID-encoded associated-card entries (Destiny Board + Spirit Messages cluster)
zone_monster_field_bonus_dest_entry7:           @ GBA 0x09e3f104; offset +0x70 from base (entry 7)
	@ [7]
	.hword  0x1468,    0, 0x1497,    0, 0x1498,    0, 0x1499,    0
	@ [8]
	.hword  0x149a,    0,    0xa,    0, 0x14f9,    0, 0x154f,    0
	@ [9]
	.hword  0x1550,    0, 0x1551,    0, 0x1730,    0, 0x1731,    0
	@ [10]
	.hword  0x1670,    0, 0x1671,    0, 0x1672,    0, 0x1288,    0
	@ [11]
	.hword  0x129b,    0, 0x12b8,    0,    0xa,    0, 0x15fb,    0
	@ [12]
	.hword  0x10ef,    0, 0x17a6,    0, 0x197b,    0, 0x1704,    0
	@ [13] sentinel
	.hword  0xffff, 0xffff, 0xffff, 0xffff, 0xffff, 0xffff, 0xffff, 0xffff
	@ [14..18]: trailing padding / garbage bytes after sentinel (byte-identical padding)
	.hword  0xffff, 0xffff, 0xffff, 0xffff, 0xffff, 0xffff, 0xffff, 0xffff
	.hword  0xffff, 0xffff, 0xffff, 0xffff, 0xffff, 0xffff, 0xffff, 0xffff
	.hword  0xffff, 0xffff, 0xffff, 0xffff, 0x0fee, 0x0000, 0x4679, 0x0806
	.hword  0x000d, 0x0805, 0xc395, 0x0805, 0x6559, 0x0805, 0x1c55, 0x0808
	.hword  0x10d3, 0x0000, 0x4679, 0x0806, 0x000d, 0x0805, 0x0000, 0x0000
	.incbin "roms/2343.gba", 0x1E3F1C4, 0x82A0  @ before string table [0x1e3f1c4..0x1e47464]

puzzle_token_str_end:
	.asciz "[END]"
	.byte 0x00, 0x00                    @ pad (5+1NUL+2pad = 8B)
puzzle_token_str_player_lp:
	.asciz "PlayerLP"
	.byte 0x00, 0x00, 0x00              @ pad (8+1NUL+3pad = 12B)
puzzle_token_fmt_d:
	.asciz "%d"
	.byte 0x00                          @ pad (2+1NUL+1pad = 4B)
puzzle_token_str_phase:
	.asciz "Phase"
	.byte 0x00, 0x00                    @ pad (5+1NUL+2pad = 8B)
puzzle_token_str_card_in:
	.asciz "CardIn"
	.byte 0x00                          @ pad (6+1NUL+1pad = 8B)
puzzle_token_str_eq:
	.asciz "="
	.byte 0x00, 0x00                    @ pad (1+1NUL+2pad = 4B)
puzzle_token_str_face:
	.asciz "_Face"
	.byte 0x00, 0x00                    @ pad (5+1NUL+2pad = 8B)
puzzle_token_str_turn:
	.asciz "_Turn"
	.byte 0x00, 0x00                    @ pad (5+1NUL+2pad = 8B)
puzzle_token_str_param:
	.asciz "_Param"
	.byte 0x00                          @ pad (6+1NUL+1pad = 8B)
puzzle_token_str_equip_act:
	.asciz "EquipAct"
	.byte 0x00, 0x00, 0x00             @ pad (8+1NUL+3pad = 12B)
puzzle_token_str_src_player:
	.asciz "SrcPlayer"
	.byte 0x00, 0x00                    @ pad (9+1NUL+2pad = 12B)
puzzle_token_str_src_locate:
	.asciz "SrcLocate"
	.byte 0x00, 0x00                    @ pad (9+1NUL+2pad = 12B)
puzzle_token_str_src_card_id:
	.asciz "SrcCardID"
	.byte 0x00, 0x00                    @ pad (9+1NUL+2pad = 12B)
puzzle_token_str_dst_player:
	.asciz "DstPlayer"
	.byte 0x00, 0x00                    @ pad (9+1NUL+2pad = 12B)
puzzle_token_str_dst_locate:
	.asciz "DstLocate"
	.byte 0x00, 0x00                    @ pad (9+1NUL+2pad = 12B)
puzzle_token_str_type:
	.asciz "Type"
	.byte 0x00, 0x00, 0x00             @ pad (4+1NUL+3pad = 8B)
puzzle_token_str_only_in_turn:
	.asciz "ONLYINTURN"
	.byte 0x00                          @ pad (10+1NUL+1pad = 12B)
puzzle_token_str_only_face_turn:
	.asciz "ONLYFACETURN"
	.byte 0x00, 0x00, 0x00             @ pad (12+1NUL+3pad = 16B)
puzzle_token_str_only_face:
	.asciz "ONLYFACE"
	.byte 0x00, 0x00, 0x00             @ pad (8+1NUL+3pad = 12B)
puzzle_token_str_forever:
	.asciz "FOREVER"
	                                    @ no pad (7+1NUL = 8B)
puzzle_token_str_permanent:
	.asciz "PERMANENT"
	.byte 0x00, 0x00                    @ pad (9+1NUL+2pad = 12B)
puzzle_token_str_during_face:
	.asciz "DURINGFACE"
	.byte 0x00                          @ pad (10+1NUL+1pad = 12B)
puzzle_token_str_equipment:
	.asciz "EQUIPMENT"
	.byte 0x00, 0x00                    @ pad (9+1NUL+2pad = 12B)
puzzle_token_str_union:
	.asciz "UNION"
	.byte 0x00, 0x00                    @ pad (5+1NUL+2pad = 8B)
puzzle_token_str_captured:
	.ascii "CAPTURED"                   @ 8B NO NUL (NUL at 0x09e4755c is in after-incbin)

.incbin "roms/2343.gba", 0x1e4755c, 0x154
equip_activation_phase11_callbacks:
    .word scan_monster_zone_for_equip_activation_spiritual_energy_settle_machine + 1
    .word scan_all_monster_zone_slots_for_equip_activation_mirage_knight + 1
    .word scan_equip_zone_for_interdimensional_matter_transporter + 1
    .word scan_equip_zone_for_strike_ninja_activation + 1
    .word scan_zone_f_for_equip_activation_dd_scout_plane + 1
    .word scan_equip_slot_for_dd_survivor_activation + 1
    .word scan_monster_zone_slots_for_equip_activation_by_cid_table + 1
    .word scan_equip_zone_for_super_rejuvenation_activation + 1
    .word scan_spell_trap_zone_for_two_man_cell_battle_equip + 1
    .word scan_monster_zone_slots_for_equip_activation_solar_flare_dragon + 1
    .word scan_monster_zone_slots_for_equip_activation_satellite_cannon + 1
    .word scan_spell_trap_zone_slots_for_equip_activation_ectoplasmer + 1
    .word scan_monster_zone_slots_for_equip_activation_berserk_dragon + 1
    .word scan_monster_zone_slots_for_equip_activation_reserved_icid_d + 1
    .word scan_equip_zone_for_return_of_the_doomed_activation + 1
    .word scan_equip_activation_candidates_with_name_display + 1
    .word scan_all_monster_zone_slots_for_equip_activation_insect_queen + 1
    .word scan_equip_zone_for_infinite_dismissal_activation + 1
    .word scan_equip_zone_chain_for_sprite_and_bitmap_update + 1
    .word scan_all_monster_zone_slots_for_equip_activation_dd_guide + 1
    .word scan_all_zone_slots_for_equip_chain_sprite_karate_man + 1
    .word scan_all_zone_slots_for_equip_chain_sprite_wild_natures_release + 1
    .word scan_all_zone_slots_for_equip_chain_sprite_limiter_removal + 1
    .word scan_spell_trap_zone_for_equip_activation_bottomless_shifting_sand + 1
    .word scan_spell_trap_zone_for_equip_activation_destiny_board + 1
    .word scan_spell_trap_zone_for_equip_activation_first_sarcophagus + 1
    .word scan_monster_zone_for_equip_activation_garuda_opponent + 1
    .word scan_equip_zone_for_fox_fire_activation + 1
    .word scan_spell_trap_zone_slots_for_equip_activation_human_wave_tactics + 1
    .word scan_spell_trap_zone_slots_for_equip_activation_boss_rush + 1
    .word scan_equip_zone_for_helios_duo_megiste_activation + 1
    .word scan_equip_zone_for_helios_tris_megiste_activation + 1
    .word scan_monster_zone_slots_for_equip_activation_little_winguard + 1
    .word scan_spell_trap_zone_slots_for_equip_activation_labyrinth_of_nightmare + 1
equip_activation_phase12_callbacks:
    .word scan_spell_trap_zone_slots_for_equip_activation_greed + 1
    .word scan_equip_chain_for_power_bond_sprite_and_lp_indicator + 1
    .word scan_monster_zone_slots_for_equip_activation_cyber_archfiend + 1
    .word scan_field_slots_for_equip_bitmap_update_by_card_range + 1
    .word scan_monster_zone_for_equip_activation_spiritual_energy_settle_machine + 1
    .word scan_all_monster_zone_slots_for_equip_activation_crush_d_gandra + 1
    .word scan_monster_zone_for_equip_sprite_and_bitmap_wicked_worm_beast + 1
    .word scan_all_zone_slots_for_equip_chain_sprite_magical_scientist + 1
    .word scan_all_monster_zone_slots_for_equip_activation_gaia_soul + 1
    .word scan_all_zone_slots_for_equip_chain_sprite_limiter_removal + 1
    .word scan_all_zone_slots_for_equip_chain_sprite_summoner_of_illusions + 1
    .word scan_all_zone_slots_for_equip_chain_sprite_archfiends_roar + 1
    .word scan_all_zone_slots_for_equip_chain_sprite_rescue_cat + 1
    .word scan_all_zone_slots_for_return_from_different_dimension_equip + 1
    .word scan_equip_chain_and_slots_for_graverobber_sprite + 1
    .word scan_equip_zone_for_super_rejuvenation_activation + 1
    .word scan_equip_slot_for_twin_headed_behemoth_activation + 1
    .word scan_equip_zone_for_dark_necrofear_activation + 1
    .word scan_equip_zone_for_interdimensional_matter_transporter + 1
    .word scan_equip_zone_for_strike_ninja_activation + 1
    .word scan_zone_f_for_equip_activation_dd_scout_plane + 1
    .word scan_equip_slot_for_dd_survivor_activation + 1
    .word scan_equip_zone_for_manticore_of_darkness_activation + 1
    .word scan_equip_zone_for_infinite_cards_lp_display_update + 1
    .word scan_equip_zone_for_last_turn_sprite + 1
equip_activation_phase20_callbacks:
    .word scan_equip_chain_list_for_sprite_crush_card + 1
    .word scan_equip_chain_list_for_sprite_deck_devastation_virus + 1
    .word scan_equip_chain_list_for_sprite_pikeru_second_sight + 1
    .word scan_equip_zone_for_final_countdown_sprite + 1
equip_activation_phase3_callbacks:
    .word scan_equip_zone_for_dimensionhole + 1
    .word scan_monster_zone_slots_for_equip_activation_reserved_icid_g + 1
    .word scan_monster_zone_for_equip_activation_spirit_of_the_breeze + 1
    .word scan_monster_zone_for_equip_activation_dancing_fairy + 1
    .word scan_monster_zone_for_equip_activation_cure_mermaid + 1
    .word scan_player_card_array_for_equip_activation_marie_the_fallen_one + 1
    .word scan_trap_zone_for_equip_activation_life_absorbing_machine + 1
    .word scan_monster_zone_for_equip_activation_white_magician_pikeru + 1
    .word scan_monster_zone_for_equip_activation_princess_pikeru + 1
    .word scan_monster_zone_for_equip_activation_bowganian + 1
    .word scan_all_zone_slots_for_equip_lp_indicator_graverobbers_retribution + 1
    .word scan_trap_zone_for_equip_activation_mask_of_dispel + 1
    .word scan_trap_zone_for_equip_activation_mask_of_accursed + 1
    .word scan_trap_zone_for_equip_activation_nightmare_wheel + 1
    .word scan_trap_zone_for_equip_activation_ominous_fortunetelling + 1
    .word scan_monster_zone_for_equip_activation_ebon_magician_curran + 1
    .word scan_monster_zone_for_equip_activation_princess_curran + 1
    .word scan_monster_zone_for_equip_activation_reserved_icid_b + 1
    .word scan_monster_zone_for_equip_activation_a_man_with_wdjat + 1
    .word scan_monster_zone_for_equip_activation_reserved_icid_c + 1
    .word scan_trap_zone_for_equip_activation_blind_destruction + 1
    .word scan_trap_zone_for_equip_activation_needle_wall + 1
    .word scan_trap_zone_for_equip_activation_dangerous_machine_type6 + 1
    .word scan_monster_zone_slots_for_equip_activation_mucus_yolk + 1
    .word scan_monster_zone_for_equip_activation_legendary_fiend + 1
    .word scan_monster_zone_for_equip_activation_exodia_necross + 1
    .word scan_all_spell_trap_zone_slots_for_equip_activation_mirage_of_nightmare + 1
    .word scan_monster_zone_for_equip_activation_agent_of_wisdom_mercury + 1
    .word scan_monster_zone_for_equip_activation_amazoness_blowpiper + 1
    .word scan_field_slots_for_lv_monster_equip_activation + 1
    .word scan_monster_zone_for_equip_activation_reserved_icid_a + 1
    .word scan_monster_zone_for_equip_activation_reserved_icid_f + 1
    .word scan_all_zone_slots_for_lp_indicator_burning_land + 1
    .word scan_monster_zone_for_equip_activation_lava_golem + 1
    .word scan_trap_slots_for_kiseitai_equip_chain_sprite + 1
    .word scan_trap_zone_for_equip_activation_blast_sphere + 1
    .word scan_trap_zone_for_equip_activation_adhesive_explosive + 1
    .word scan_trap_zone_for_equip_activation_minor_goblin_official + 1
    .word scan_monster_zone_for_equip_activation_malice_ascendant + 1
    .word scan_trap_zone_for_equip_activation_snatch_steal + 1
    .word scan_trap_zone_for_equip_activation_brain_jacker + 1
    .word scan_trap_zone_for_equip_activation_the_eye_of_truth + 1
    .word scan_trap_zone_for_equip_activation_falling_down + 1
    .word scan_equip_zone_for_equip_activation_vampire_lord + 1
    .word scan_equip_zone_for_equip_activation_sacred_phoenix + 1
    .word scan_equip_zone_for_equip_activation_revival_jam + 1
    .word scan_equip_zone_for_entity_sprite_activation_curse_of_vampire + 1
    .word scan_equip_zone_for_entity_sprite_activation_curse_of_vampire_opponent + 1
    .word scan_trap_zone_for_equip_activation_jam_breeding_machine + 1
    .word scan_all_monster_zone_slots_for_equip_activation_infernalqueen_archfiend + 1
    .word scan_spell_trap_zone_for_equip_activation_reserved_icid_e + 1
    .word scan_spell_trap_zone_for_equip_activation_recycle + 1
    .word scan_monster_zone_for_equip_activation_aqua_spirit_opponent + 1
    .word scan_trap_zone_for_equip_activation_senri_eye + 1
equip_activation_phase1_callbacks:
    .word scan_trap_zone_for_equip_bitmap_update_bottomless_shifting_sand + 1
    .word scan_equip_zone_for_special_summon_activation_return_zombie + 1
    .word scan_player_card_array_for_equip_activation_sinister_serpent + 1
    .word scan_player_card_array_for_equip_activation_treeborn_frog + 1
	.incbin "roms/2343.gba", 0x1e47894, 0x4
gate_guardian_material_cids:
    .word SANGA_OF_THUNDER_CID
    .word KAZEJIN_CID
    .word SUIJIN_CID
valkyrion_material_cids:
    .word ALPHA_MAGNET_WARRIOR_CID
    .word BETA_MAGNET_WARRIOR_CID
    .word GAMMA_MAGNET_WARRIOR_CID
valkyrion_target_material_cids:
    .word ALPHA_MAGNET_WARRIOR_CID
    .word BETA_MAGNET_WARRIOR_CID
    .word GAMMA_MAGNET_WARRIOR_CID
valkyrion_prompt_material_cids:
    .word ALPHA_MAGNET_WARRIOR_CID
    .word BETA_MAGNET_WARRIOR_CID
    .word GAMMA_MAGNET_WARRIOR_CID
equip_mode1_counter_trap_cids:
    .hword HORN_OF_HEAVEN_CID
    .hword SOLEMN_JUDGMENT_CID
    .hword TRIAGE_CID
	.incbin "roms/2343.gba", 0x1e478ce, 0x2
	.include "asm/normal_summon_response_tables.inc"
	.include "asm/equip_activation_response_tables.inc"
	.incbin "roms/2343.gba", 0x1E491C0, 0x220
.global pack_card_display_step_callbacks
pack_card_display_step_callbacks:
    .word init_pack_aob_scroll_state+1
    .word init_pack_scene_full_layout+1
    .word tick_pack_card_blend_fade_in+1
    .word tick_pack_card_scroll_input+1
    .word tick_pack_card_scroll_y_interp+1
    .word render_pack_card_static_frame+1
    .word render_pack_card_info_frame_row+1
    .word tick_pack_card_reveal_frame+1
    .word show_pack_all_opened_dialog+1
    .word tick_pack_card_overlay_intro+1
    .word tick_pack_card_reveal_fade_in+1
    .word tick_pack_card_bldy_fade_out+1
    .word tick_pack_card_alpha_crossfade+1
    .word tick_pack_card_scroll_label_with_aob+1
    .word tick_pack_card_scroll_by_nav_input+1
    .word tick_pack_card_scroll_final_step+1
    .word tick_pack_card_scroll_slot_fill_with_aob+1
    .word enter_pack_card_info_page+1
    .word tick_pack_card_detail_page_setup+1
    .word init_pack_card_detail_blend_regs+1
    .word tick_pack_slot_selection_list_setup+1
    .word 0
.global pack_card_info_step_callbacks
pack_card_info_step_callbacks:
    .word init_pack_card_info_overlay_and_selection_cache+1
    .word init_pack_card_info_detail_screen+1
    .word tick_pack_card_reveal_animation+1
    .word init_pack_card_info_display_state+1
    .word tick_pack_card_info_fade_and_bg_mode+1
    .word tick_pack_info_card_scroll_input+1
    .word tick_pack_info_card_scroll_step+1
    .word tick_pack_info_card_select_toggle+1
    .word tick_pack_card_info_selection_input+1
    .word tick_pack_card_info_label_vram+1
    .word tick_pack_card_info_input_with_scroll+1
    .word tick_pack_card_info_confirm_input+1
    .word tick_pack_card_info_scroll_interp+1
    .word tick_pack_card_info_overlay_scroll+1
    .word tick_pack_card_info_fadein_bg_a+1
    .word tick_pack_card_info_fadein_bg_b+1
    .word tick_pack_frame_delay_counter+1
    .word 0x00000000
.global pack_card_reveal_step_callbacks
pack_card_reveal_step_callbacks:
    .word init_pack_confirm_panel_overlay+1
    .word init_pack_saving_text_overlay+1
    .word tick_pack_card_flip_wait+1
    .word tick_pack_card_reveal_slot_loop+1
    .word build_pack_card_select_slots_for_pack+1
    .word finalize_pack_deal+1
    .word tick_pack_deal_countdown+1
    .word tick_pack_overlay_fadeout+1
    .word set_pack_card_state_init_flag+1
    .word 0x00000000
.global pack_list_scene_step_callbacks
pack_list_scene_step_callbacks:
    .word init_pack_list_selection_state+1
    .word pack_list_page_init+1
    .word render_pack_slots_after_scroll_in+1
    .word init_pack_list_detail_display+1
    .word tick_pack_list_entry_fade_in+1
    .word tick_pack_list_navigation+1
    .word tick_pack_list_scroll_interp+1
    .word refresh_pack_list_selection_display+1
    .word tick_pack_list_page_slide_out+1
    .word init_next_pack_list_visible_entry+1
    .word tick_pack_list_page_slide_in+1
    .word tick_pack_list_selected_pack_focus+1
    .word tick_pack_list_exit_collapse+1
    .word tick_pack_list_label_vram+1
    .word tick_pack_list_control_input+1
    .word tick_pack_list_confirm_input+1
    .word tick_pack_list_control_outline_interp+1
    .word tick_pack_list_overlay_scroll+1
    .word tick_pack_list_fadein_bg+1
    .word tick_pack_list_overlay_anim+1
    .word tick_pack_entry_reveal_timer+1
    .word 0x00000000
.global pack_list_r_button_obj_tiles
pack_list_r_button_obj_tiles:
    .hword 0x034e,0x038c,0x038e
    .zero 0x2
.global pack_list_r_button_animation_timing
pack_list_r_button_animation_timing:
    .hword 0,30,1,36,2,60,1,66,0,90
.global pack_shop_scene_step_callbacks
pack_shop_scene_step_callbacks:
    .word init_pack_scene_selection_state+1
    .word init_pack_card_detail_view+1
    .word tick_pack_fadeout_step+1
    .word dispatch_pack_shop_scene_by_state+1
    .word tick_pack_fadein_step+1
    .word clear_pack_page_return_state+1
    .word 0
.global pack_card_name_color_mask
pack_card_name_color_mask:
    .hword 0xbc9a,0xbc9a,0xc9ab,0xc9ab,0x9abc,0x9abc,0xabc9,0xabc9,0xbc9a,0xbc9a,0xc9ab,0xc9ab,0x9abc,0x9abc,0xabc9,0xabc9
.global obj_shape_size_flags_by_log2_tile_dims
obj_shape_size_flags_by_log2_tile_dims:
    .hword 0x0000,0x4000,0x4040,0xffff,0x8000,0x0040,0x4080,0xffff,0x8040,0x8080,0x0080,0x40c0,0xffff,0xffff,0x80c0,0x00c0
.global pack_scene_entry_page_callbacks
pack_scene_entry_page_callbacks:
    .word init_pack_scene_full_state+1
    .word dispatch_pack_page_state+1
    .word return_pack_page_step_complete+1
    .word 0
.global pack_list_entry_page_callbacks
pack_list_entry_page_callbacks:
    .word enter_pack_scene_from_list+1
    .word dispatch_pack_page_state+1
    .word return_pack_page_step_complete+1
    .word 0
.global password_entry_sequence_callbacks
password_entry_sequence_callbacks:
    .word init_password_entry_transition+1
    .word dispatch_pack_page_state+1
    .word return_pack_page_step_complete+1
    .word 0
.global pack_page_state_callbacks
pack_page_state_callbacks:
    .word dispatch_pack_exchange_substep+1
    .word tick_pack_shop_scene_step+1
    .word dispatch_password_entry_substep+1
    .word 0
    .incbin "roms/2343.gba", 0x1E495B8, 0x8
.global pack_exchange_get_pack_text
pack_exchange_get_pack_text:
    .asciz "Get Pack"
    .zero 0x3
.global pack_exchange_password_text
pack_exchange_password_text:
    .asciz "Password"
    .zero 0x3
.global pack_exchange_page_callbacks
pack_exchange_page_callbacks:
    .word init_pack_exchange_page_display+1
    .word render_pack_exchange_page_text+1
    .word tick_pack_exchange_fadein_step+1
    .word tick_pack_exchange_input_step+1
    .word tick_pack_exchange_fadeout_step+1
    .word finalize_pack_exchange_page_state+1
    .word 0
@ F19-Seg-1 reviewed callbacks and OBJ resource metadata
.global password_entry_step_callbacks
password_entry_step_callbacks:
    .word init_password_ui_animation_state+1
    .word init_password_entry_display+1
    .word tick_password_display_fadein+1
    .word tick_password_keypad_input+1
    .word tick_password_digit_cursor_slide+1
    .word tick_password_selection_focus_motion+1
    .word tick_password_digit_insertion+1
    .word tick_password_digit_ejection+1
    .word tick_password_display_shutdown+1
    .word tick_password_return_action_scroll+1
    .word commit_password_digits_to_packed_value+1
    .word resolve_password_card_and_dp_cost+1
    .word tick_password_digit_row_blink+1
    .word create_password_invalid_message_overlay+1
    .word tick_password_invalid_message_overlay+1
    .word tick_password_return_action_hide+1
    .word tick_password_card_preview+1
    .word tick_password_card_preview_scale_restore+1
    .word tick_password_card_preview_fade_from_white+1
    .word create_password_status_message_overlay+1
    .word tick_password_status_message_dismissal+1
    .word create_password_purchase_prompt_overlay+1
    .word tick_password_purchase_prompt_reveal+1
    .word tick_password_purchase_choice_input+1
    .word tick_password_purchase_choice_motion+1
    .word tick_password_card_details_transition+1
    .word tick_password_card_preview_hide+1
    .word tick_password_card_acquisition+1
    .word tick_password_acquired_message_dismissal+1
    .word set_password_page_result_cancel+1
    .word 0
.global card_ui_obj_tile_pair_resource_indices
card_ui_obj_tile_pair_resource_indices:
.hword 2
.hword 3
.hword 4
.hword 5
.hword 6
.hword 7
.hword 8
.hword 9
.hword 0
.hword 1
.global card_ui_obj_tile_pair_tile_starts
card_ui_obj_tile_pair_tile_starts:
.hword 128
.hword 192
.hword 0
.hword 64
.hword 16
.hword 80
.hword 7
.hword 71
.hword 130
.hword 194
.global card_ui_obj_tile_pair_dimensions
card_ui_obj_tile_pair_dimensions:
.hword 2
.global card_ui_obj_tile_pair_heights
card_ui_obj_tile_pair_heights:
.hword 2
.hword 7
.hword 2
.hword 13
.hword 2
.hword 9
.hword 2
.hword 14
.hword 2
    .incbin "roms/2343.gba", 0x1E496AC, 0x660
assert_pdst_null:
	.asciz "(pDst) != NULL"
	.incbin "roms/2343.gba", 0x1E49D1B, 0x1
assert_psrc_null:
	.asciz "(pSrc) != NULL"
	.incbin "roms/2343.gba", 0x1E49D2B, 0x1
fx_mtx22_c_filename:
	.asciz "nnsys/g2d/fx_mtx22.c"
	.incbin "roms/2343.gba", 0x1E49D41, 0x3
assert_a_null:
	.asciz "(a) != NULL"
assert_b_null:
	.asciz "(b) != NULL"
assert_ab_null:
	.asciz "(ab) != NULL"
	.incbin "roms/2343.gba", 0x1E49D69, 0x70B
g2d_animation_inline_h_filename:
	.asciz "inc/nnsys/g2d/g2d_Animation_inline.h"
	.incbin "roms/2343.gba", 0x1E4A499, 0x3
assert_panimctrl:
	.asciz "pAnimCtrl"
	.incbin "roms/2343.gba", 0x1E4A4A6, 0x2
g2d_animation_c_filename:
	.asciz "nnsys/g2d/g2d_Animation.c"
	.incbin "roms/2343.gba", 0x1E4A4C2, 0x2
assert_psequence_4c4:
	.asciz "pSequence"
	.incbin "roms/2343.gba", 0x1E4A4CE, 0x2
assert_panimctrl_panimsequence:
	.asciz "pAnimCtrl->pAnimSequence"
	.incbin "roms/2343.gba", 0x1E4A4E9, 0x3
assert_panimctrl_pcurrent:
	.asciz "pAnimCtrl->pCurrent"
assert_pfunctor:
	.asciz "pFunctor"
	.incbin "roms/2343.gba", 0x1E4A509, 0x3
assert_pframe:
	.asciz "pFrame"
	.incbin "roms/2343.gba", 0x1E4A513, 0x1
assert_panimctrl_callbackfunctor_pfun:
	.asciz "pAnimCtrl->callbackFunctor.pFunc"
	.incbin "roms/2343.gba", 0x1E4A535, 0x3
assert_void_panimctrl_pcurrent_pconte:
	.asciz "(void*)pAnimCtrl->pCurrent->pContent"
	.incbin "roms/2343.gba", 0x1E4A55D, 0x3
assert_pnext_pcontent:
	.asciz "pNext->pContent"
assert_frames_0:
	.asciz "frames >= 0"
assert_pcallback:
	.asciz "pCallBack"
	.incbin "roms/2343.gba", 0x1E4A586, 0x2
assert_panimsequence:
	.asciz "pAnimSequence"
	.incbin "roms/2343.gba", 0x1E4A596, 0x2
assert_void_pfunc:
	.asciz "(void*)pFunc"
	.incbin "roms/2343.gba", 0x1E4A5A5, 0x3
assert_type_nns_g2d_anmcallbacktype_s:
	.asciz "type != NNS_G2D_ANMCALLBACKTYPE_SPEC_FRM"
	.incbin "roms/2343.gba", 0x1E4A5D1, 0x3
g2_oam_h_filename:
	.asciz "inc/nitro/g2_oam.h"
	.incbin "roms/2343.gba", 0x1E4A5E7, 0xC5
assert_effect_gx_oam_effect_none_effe:
	.asciz "(effect) == GX_OAM_EFFECT_NONE || (effect) == GX_OAM_EFFECT_FLIP_H || (effect) == GX_OAM_EFFECT_FLIP_V || (effect) == GX_OAM_EFFECT_FLIP_HV || (effect) == GX_OAM_EFFECT_AFFINE || (effect) == GX_OAM_EFFECT_NODISPLAY || (effect) == GX_OAM_EFFECT_AFFINE_DOUBLE"
	.incbin "roms/2343.gba", 0x1E4A7AE, 0x2
assert_rsparam_0_rsparam_31:
	.asciz "(rsParam) >= ( 0) && (rsParam) <= ( 31)"
	.incbin "roms/2343.gba", 0x1E4A7D8, 0x494
g2d_cell_data_h_filename:
	.asciz "inc/nnsys/g2d/fmt/g2d_Cell_data.h"
	.incbin "roms/2343.gba", 0x1E4AC8E, 0x16
assert_pdst:
	.asciz "pDst"
    .zero 1
oam_shape_size_widths:
    .hword 8, 16, 32, 64
    .hword 16, 32, 32, 64
    .hword 8, 8, 16, 32
oam_shape_size_heights:
    .hword 8, 16, 32, 64
    .hword 8, 8, 16, 32
    .hword 16, 32, 32, 64
    .zero 2
g2d_animation_inline_h_filename_cdc:
	.asciz "inc/nnsys/g2d/g2d_Animation_inline.h"
	.incbin "roms/2343.gba", 0x1E4AD01, 0x3
assert_panimctrl_d04:
	.asciz "pAnimCtrl"
	.incbin "roms/2343.gba", 0x1E4AD0E, 0x56
assert_pcellanim:
	.asciz "pCellAnim"
	.incbin "roms/2343.gba", 0x1E4AD6E, 0xF2
g2d_cellanimation_c_filename:
	.asciz "nnsys/g2d/g2d_CellAnimation.c"
	.incbin "roms/2343.gba", 0x1E4AE7E, 0x2
assert_pcellanim_pcelldatabank:
	.asciz "pCellAnim->pCellDataBank"
	.incbin "roms/2343.gba", 0x1E4AE99, 0x3
assert_pcellanim_pcurrentcell:
	.asciz "pCellAnim->pCurrentCell"
assert_panimseq:
	.asciz "pAnimSeq"
	.incbin "roms/2343.gba", 0x1E4AEBD, 0x3
assert_pcelldatabank:
	.asciz "pCellDataBank"
	.incbin "roms/2343.gba", 0x1E4AECE, 0x2
assert_nns_g2dgetanimsequenceanimtype:
	.asciz "NNS_G2dGetAnimSequenceAnimType( pAnimSeq ) == NNS_G2D_ANIMATIONTYPE_CELL"
	.incbin "roms/2343.gba", 0x1E4AF19, 0x3
assert_pcellanim_animctrl_panimsequen:
	.asciz "pCellAnim->animCtrl.pAnimSequence"
	.incbin "roms/2343.gba", 0x1E4AF3E, 0x2
assert_nns_g2dgetanimsequenceanimtype_f40:
	.asciz "NNS_G2dGetAnimSequenceAnimType( pCellAnim->animCtrl.pAnimSequence ) == NNS_G2D_ANIMATIONTYPE_CELL"
	.incbin "roms/2343.gba", 0x1E4AFA2, 0x66E
assert_pimgproxy:
	.asciz "pImgProxy"
	.incbin "roms/2343.gba", 0x1E4B61A, 0x2
g2d_image_c_filename:
	.asciz "nnsys/g2d/g2d_Image.c"
	.incbin "roms/2343.gba", 0x1E4B632, 0x2
assert_pvramlocation:
	.asciz "pVramLocation"
	.incbin "roms/2343.gba", 0x1E4B642, 0x2
assert_type_nns_g2d_vram_type_3dmain:
	.asciz "( type ) == NNS_G2D_VRAM_TYPE_3DMAIN || ( type ) == NNS_G2D_VRAM_TYPE_2DMAIN || ( type ) == NNS_G2D_VRAM_TYPE_2DSUB"
assert_psrc_6b8:
	.asciz "pSrc"
	.incbin "roms/2343.gba", 0x1E4B6BD, 0x3
assert_pdst_6c0:
	.asciz "pDst"
	.incbin "roms/2343.gba", 0x1E4B6C5, 0x3
assert_psrc_w_nns_g2d_1d_mapping_char:
	.asciz "(pSrc->W == NNS_G2D_1D_MAPPING_CHAR_SIZE) && (pSrc->H == NNS_G2D_1D_MAPPING_CHAR_SIZE)"
	.incbin "roms/2343.gba", 0x1E4B71F, 0x1
assert_nnsi_g2discharactervramtransfe:
	.asciz "!NNSi_G2dIsCharacterVramTransfered( pSrcData->characterFmt )"
	.incbin "roms/2343.gba", 0x1E4B75D, 0x3
assert_charfmt_nns_g2d_character_fmt:
	.asciz "charFmt == NNS_G2D_CHARACTER_FMT_CHAR"
	.incbin "roms/2343.gba", 0x1E4B786, 0x2
assert_false_788:
	.asciz "FALSE"
	.incbin "roms/2343.gba", 0x1E4B78E, 0x2
assert_psrcdata_790:
	.asciz "pSrcData"
	.incbin "roms/2343.gba", 0x1E4B799, 0x3
assert_psrcdata_fmt_gx_texfmt_pltt256:
	.asciz "pSrcData->fmt == GX_TEXFMT_PLTT256"
	.incbin "roms/2343.gba", 0x1E4B7BF, 0x1
assert_pcmpinfo:
	.asciz "pCmpInfo"
	.incbin "roms/2343.gba", 0x1E4B7C9, 0x3
assert_pimg:
	.asciz "pImg"
	.incbin "roms/2343.gba", 0x1E4B7D1, 0x3
assert_isvalid1dmappingtype_type_psrc:
	.asciz "IsValid1DMappingType_( type, pSrcData->mapingType )"
assert_isvaliddatasize_psrcdata_type:
	.asciz "IsValidDataSize_( pSrcData, type )"
	.incbin "roms/2343.gba", 0x1E4B82B, 0x1
assert_psrcdata_mapingtype_gx_objvram:
	.asciz "pSrcData->mapingType == GX_OBJVRAMMODE_CHAR_2D"
	.incbin "roms/2343.gba", 0x1E4B85B, 0x1
assert_nnsi_g2discharactervramtransfe_85c:
	.asciz "NNSi_G2dIsCharacterVramTransfered( pSrcData->characterFmt )"
assert_ppltproxy:
	.asciz "pPltProxy"
	.incbin "roms/2343.gba", 0x1E4B8A2, 0x73A
g2d_load_c_filename:
	.asciz "nnsys/g2d/g2d_Load.c"
	.incbin "roms/2343.gba", 0x1E4BFF1, 0x3
assert_pbinfileheader:
	.asciz "pBinFileHeader"
	.incbin "roms/2343.gba", 0x1E4C003, 0x1
assert_pcursor:
	.asciz "pCursor"
	.incbin "roms/2343.gba", 0x1E4C00C, 0x708
g2d_nan_load_h_filename:
	.asciz "inc/nnsys/g2d/load/g2d_NAN_load.h"
    .zero 2
assert_panimbank:
    .asciz "pAnimBank"
    .zero 2
g2d_nan_load_c_filename:
	.asciz "nnsys/g2d/g2d_NAN_load.c"
	.incbin "roms/2343.gba", 0x1E4C75D, 0x3
assert_pnanrfile:
	.asciz "pNanrFile"
	.incbin "roms/2343.gba", 0x1E4C76A, 0x2
assert_ppanimbank:
	.asciz "ppAnimBank"
	.incbin "roms/2343.gba", 0x1E4C777, 0x1
assert_nnsi_g2disbinfilesignaturevali:
	.asciz "NNSi_G2dIsBinFileSignatureValid( pNanrFile, (u32)'NANR' )"
	.incbin "roms/2343.gba", 0x1E4C7B2, 0x2
assert_nnsi_g2disbinfileversionvalid:
	.asciz "NNSi_G2dIsBinFileVersionValid( pNanrFile, NNS_G2dMakeVersionData( 1, 0 ) )"
	.incbin "roms/2343.gba", 0x1E4C7FF, 0x1
assert_nnsi_g2disbinfilesignaturevali_800:
	.asciz "NNSi_G2dIsBinFileSignatureValid( pNanrFile, (u32)'NMAR' )"
	.incbin "roms/2343.gba", 0x1E4C83A, 0x2
assert_pdata:
	.asciz "pData"
	.incbin "roms/2343.gba", 0x1E4C842, 0x2
assert_checkanimsequencevalidity_pseq:
	.asciz "CheckAnimSequenceValidity_( &pSeq[i] )"
	.incbin "roms/2343.gba", 0x1E4C86B, 0x739
g2d_ncg_load_c_filename:
	.asciz "nnsys/g2d/g2d_NCG_load.c"
	.incbin "roms/2343.gba", 0x1E4CFBD, 0x3
assert_pncgrfile:
	.asciz "pNcgrFile"
	.incbin "roms/2343.gba", 0x1E4CFCA, 0x2
assert_ppchardata:
	.asciz "ppCharData"
	.incbin "roms/2343.gba", 0x1E4CFD7, 0x1
assert_nnsi_g2disbinfilesignaturevali_fd8:
	.asciz "NNSi_G2dIsBinFileSignatureValid( pNcgrFile, (u32)'NCGR' )"
	.incbin "roms/2343.gba", 0x1E4D012, 0x2
assert_nnsi_g2disbinfileversionvalid_014:
	.asciz "NNSi_G2dIsBinFileVersionValid( pNcgrFile, NNS_G2dMakeVersionData( (u8)1, (u8)0 ) )"
	.incbin "roms/2343.gba", 0x1E4D067, 0x1
assert_pchardata:
	.asciz "pCharData"
	.incbin "roms/2343.gba", 0x1E4D072, 0x2
assert_pchardata_pixelfmt_gx_texfmt_p:
	.asciz "( pCharData->pixelFmt == GX_TEXFMT_PLTT16 && pCharData->W == 32 ) || ( pCharData->pixelFmt == GX_TEXFMT_PLTT256 && pCharData->W == 16 )"
assert_ppcharposinfo:
	.asciz "ppCharPosInfo"
	.incbin "roms/2343.gba", 0x1E4D10A, 0x2
assert_nnsi_g2disbinfileversionvalid_10c:
	.asciz "NNSi_G2dIsBinFileVersionValid( pNcgrFile, NNS_G2dMakeVersionData( (u8)1, (u8)1 ) )"
	.incbin "roms/2343.gba", 0x1E4D15F, 0x1
assert_nnsi_g2dgetcharacterfmttype_pc:
	.asciz "NNSi_G2dGetCharacterFmtType( pCharData->characterFmt ) == NNS_G2D_CHARACTER_FMT_CHAR"
	.incbin "roms/2343.gba", 0x1E4D1B5, 0x73B
g2d_ncl_load_c_filename:
	.asciz "nnsys/g2d/g2d_NCL_load.c"
	.incbin "roms/2343.gba", 0x1E4D909, 0x3
assert_pplttdata:
	.asciz "pPlttData"
	.incbin "roms/2343.gba", 0x1E4D916, 0x2
assert_pplttdata_prawdata:
	.asciz "pPlttData->pRawData"
nclr_palette_dump_banner:
    .asciz "\n ---------------- palette ---------------- \n"
    .zero 2
nclr_palette_dump_newline:
    .asciz "\n"
    .zero 2
nclr_palette_dump_color_fmt:
    .asciz " %04X "
    .zero 1
assert_pnclrfile:
	.asciz "pNclrFile"
	.incbin "roms/2343.gba", 0x1E4D972, 0x2
assert_pppltdata:
	.asciz "ppPltData"
	.incbin "roms/2343.gba", 0x1E4D97E, 0x2
assert_pbinfile_signature_u32_nclr_pb:
	.asciz "pBinFile->signature == (u32)'NCLR' || pBinFile->signature == (u32)'NCPR'"
	.incbin "roms/2343.gba", 0x1E4D9C9, 0x3
assert_nnsi_g2disbinfileversionvalid_9cc:
	.asciz "NNSi_G2dIsBinFileVersionValid( pNclrFile, NNS_G2dMakeVersionData( (u8)1, (u8)0 ) )"
	.incbin "roms/2343.gba", 0x1E4DA1F, 0x1
assert_pppltcmpinfo:
	.asciz "ppPltCmpInfo"
	.incbin "roms/2343.gba", 0x1E4DA2D, 0x3
assert_pplttcmpinfo:
	.asciz "pPlttCmpInfo"
	.incbin "roms/2343.gba", 0x1E4DA3D, 0x6BF
assert_pcellbank:
	.asciz "pCellBank"
	.incbin "roms/2343.gba", 0x1E4E106, 0x72
g2d_nob_load_c_filename:
	.asciz "nnsys/g2d/g2d_NOB_load.c"
	.incbin "roms/2343.gba", 0x1E4E191, 0x3
assert_pexdata:
	.asciz "pExData"
assert_pncerfile:
	.asciz "pNcerFile"
	.incbin "roms/2343.gba", 0x1E4E1A6, 0x2
assert_ppcellbank:
	.asciz "ppCellBank"
	.incbin "roms/2343.gba", 0x1E4E1B3, 0x1
assert_nnsi_g2disbinfilesignaturevali_1b4:
	.asciz "NNSi_G2dIsBinFileSignatureValid( pNcerFile, (u32)'NCER' )"
	.incbin "roms/2343.gba", 0x1E4E1EE, 0x2
assert_nnsi_g2disbinfileversionvalid_1f0:
	.asciz "NNSi_G2dIsBinFileVersionValid( pNcerFile, NNS_G2dMakeVersionData( 1, 0 ) )"
	.incbin "roms/2343.gba", 0x1E4E23B, 0x1
assert_pcelldata:
	.asciz "pCellData"
	.incbin "roms/2343.gba", 0x1E4E246, 0x69E
fx_mtx22_h_filename:
	.asciz "inc/nitro/fx_mtx22.h"
	.incbin "roms/2343.gba", 0x1E4E8F9, 0x3
assert_pdst_null_8fc:
	.asciz "(pDst) != NULL"
	.incbin "roms/2343.gba", 0x1E4E90B, 0x11
g2d_srtcontrol_c_filename:
	.asciz "nnsys/g2d/g2d_SRTControl.c"
    .zero 1
srt_invalid_type_assert_zero:
    .asciz "0"
    .zero 2
assert_pctrl:
	.asciz "pCtrl"
	.incbin "roms/2343.gba", 0x1E4E942, 0x2
assert_pctrl_type_nns_g2d_srtcontrolt:
	.asciz "( pCtrl->type ) == NNS_G2D_SRTCONTROLTYPE_SRT"
	.incbin "roms/2343.gba", 0x1E4E972, 0x2
assert_pdst_974:
	.asciz "pDst"
    .incbin "roms/2343.gba", 0x1E4E979, 0x3
your_status_empty_name:
    .asciz ""
    .incbin "roms/2343.gba", 0x1E4E97D, 0x3
sio_receive_index_by_player_id:
    .byte 1, 0, 0, 0
sio_retry_format:
    .asciz "Retry %04X\n"
sio_receive_timeout_format:
    .asciz "BASICSIO:Time Out Recieve:%d\n"
    .incbin "roms/2343.gba", 0x1E4E9AE, 0x806
font_test_ascii:
    .asciz "Test"
    .zero 3
font_test_sjis:
    .byte 0x83, 0x65, 0x83, 0x58, 0x83, 0x67, 0x00
    .zero 1
card_subtype_category_table:
    .word 0, 1, 3, 3, 2, 2, 1, 1
    .word 1, 0, 4, 5, 6, 7, 8, 9
card_attr_order_table:  @ 0x09e4f204 (32 u32 card attr flag IDs, indexed by display slot)
    .word 21, 22, 23, 24, 26, 18, 25, 3
    .word 4, 5, 27, 6, 7, 11, 10, 8
    .word 9, 28, 29, 12, 13, 20, 2, 16
    .word 14, 15, 0, 1, 30, 31, 19, 17
    .incbin "roms/2343.gba", 0x1E4F284, 0xC4
empty_game_text_string:
    .asciz ""
    .incbin "roms/2343.gba", 0x1E4F349, 0xD9
font_1bpp_nibble_to_4bpp_lanes:
    .hword 0x0000, 0x1000, 0x0100, 0x1100, 0x0010, 0x1010, 0x0110, 0x1110
    .hword 0x0001, 0x1001, 0x0101, 0x1101, 0x0011, 0x1011, 0x0111, 0x1111
    .incbin "roms/2343.gba", 0x1E4F442, 0x2
scene_bg_scroll_update_rules:
    .word BG0HOFS
    .hword 0x0010, 0
    .word BG1HOFS
    .hword 0x0020, 0
    .word BG2HOFS
    .hword 0x0040, 0
    .word BG3HOFS
    .hword 0x0080, 0
    .word BG0VOFS
    .hword 0x0100, 0
    .word BG1VOFS
    .hword 0x0200, 0
    .word BG2VOFS
    .hword 0x0400, 0
    .word BG3VOFS
    .hword 0x0800, 0
system_init_start_text:
    .asciz "Start initialize\n"
    .incbin "roms/2343.gba", 0x1E4F496, 0x2
objanime_load_ano_usage_format:
    .asciz "OBJANIME_LoadANO:Use %d - %d\n"
    .zero 2
s_opdobj_c_filename:
	.asciz "system/s_opdobj.c"
	.incbin "roms/2343.gba", 0x1E4F4CA, 0x2
assert_ptnno_aob_ptnsect_header_p_ptn:
	.asciz "PtnNo < ((AOB_PTNSECT_HEADER*)p_ptnsect)->PtnNum"
	.incbin "roms/2343.gba", 0x1E4F4FD, 0x3
assert_anmno_aob_anmsect_header_p_anm:
	.asciz "AnmNo < ((AOB_ANMSECT_HEADER*)p_anmsect)->AnmNum"
	.incbin "roms/2343.gba", 0x1E4F531, 0x3
assert_pwork_canmwait_0:
	.asciz "pWork->cAnmWait > 0"
assert_pwork_canmcrntfrm_frmnum:
	.asciz "pWork->cAnmCrntFrm < frmnum"
aob_invalid_shape_assert_zero:
    .asciz "0"
    .zero 2
save_image_signature:
    .ascii "YWCT2006"
card_browser_select_prompt:
    .asciz "[PUSH SELECT BUTTON]"
    .zero 3
sio_test_title:
    .byte 0x81, 0x79, 0x92, 0xca, 0x90, 0x4d, 0x83, 0x65, 0x83, 0x58, 0x83, 0x67, 0x81, 0x7a
    .zero 2
sio_test_initializing:
    .byte 0x92, 0xca, 0x90, 0x4d, 0x8f, 0x89, 0x8a, 0xfa, 0x89, 0xbb, 0x92, 0x86, 0x81, 0x63
    .zero 2
sio_test_init_received:
    .byte 0x8f, 0x89, 0x8a, 0xfa, 0x89, 0xbb, 0x8e, 0xf3, 0x90, 0x4d, 0x81, 0x49
    .zero 4
sio_test_peer_not_found:
    .byte 0x91, 0x8a, 0x8e, 0xe8, 0x82, 0xaa, 0x8c, 0xa9, 0x82, 0xc2, 0x82, 0xa9, 0x82, 0xe8, 0x82, 0xdc, 0x82, 0xb9, 0x82, 0xf1, 0x81, 0x63
    .zero 2
sio_test_timeout:
    .byte 0x83, 0x5e, 0x83, 0x43, 0x83, 0x80, 0x83, 0x41, 0x83, 0x45, 0x83, 0x67, 0x81, 0x49
    .zero 2
    .incbin "roms/2343.gba", 0x1E4F5E0, 0x804
user_support_title:
    .byte 0x83, 0x86, 0x81, 0x5b, 0x83, 0x55, 0x81, 0x5b, 0x83, 0x54, 0x83, 0x7c, 0x81, 0x5b, 0x83, 0x67, 0x81, 0x99, 0x83, 0x7e
    .zero 4
user_support_receive_recipes:
    .byte 0x91, 0x53, 0x83, 0x8c, 0x83, 0x56, 0x83, 0x73, 0x8e, 0xf3, 0x90, 0x4d
    .zero 4
user_support_receive_current_deck:
    .byte 0x8c, 0xbb, 0x83, 0x66, 0x83, 0x62, 0x83, 0x4c, 0x8e, 0xf3, 0x90, 0x4d
    .zero 4
user_support_give_card:
    .byte 0x8e, 0x77, 0x92, 0xe8, 0x83, 0x4a, 0x81, 0x5b, 0x83, 0x68, 0x91, 0xa1, 0x92, 0xe6
    .zero 2
user_support_take_card:
    .byte 0x8e, 0x77, 0x92, 0xe8, 0x83, 0x4a, 0x81, 0x5b, 0x83, 0x68, 0x8b, 0xad, 0x92, 0x44
    .zero 2
user_support_give_all_cards:
    .byte 0x91, 0x53, 0x83, 0x4a, 0x81, 0x5b, 0x83, 0x68, 0x91, 0xa1, 0x92, 0xe6
    .zero 4
user_support_unlock_challenges:
    .byte 0x83, 0x60, 0x83, 0x83, 0x83, 0x8c, 0x83, 0x93, 0x83, 0x57, 0x91, 0x53, 0x95, 0x94, 0x8f, 0x6f, 0x82, 0xb7
    .zero 2
user_support_give_dp:
    .byte 0x82, 0x63, 0x82, 0x6f, 0x91, 0xa1, 0x92, 0xe6
    .zero 4
user_support_communicating:
    .byte 0x92, 0xca, 0x90, 0x4d, 0x92, 0x86, 0x81, 0x63
    .zero 4
boot_license_text:
    .asciz "LICENSED BY NINTENDO"
    .zero 3
    .incbin "roms/2343.gba", 0x1E4FE90, 0x802
title_ex_bg_tile_bases:
    .hword 0x0040, 0x3240, 0x4b40, 0x4b40
title_ex_bg_palette_sizes:
    .hword 0x0200, 0x0200, 0x0200, 0x0020
    .zero 2
title_ex_obj_ncer_path:
    .asciz "titleEx/title_obj_#.LZncer"
    .zero 1
title_ex_obj_nanr_path:
    .asciz "titleEx/title_obj_#.LZnanr"
    .zero 1
title_ex_obj_ncgr_path:
    .asciz "titleEx/title_obj_#.LZncgr"
    .zero 1
title_ex_obj_nclr_path:
    .asciz "titleEx/title_obj_#.LZnclr"
    .zero 1
title_ex_obj_resource_paths:
    .word title_ex_obj_ncer_path
    .word title_ex_obj_nanr_path
    .word title_ex_obj_ncgr_path
    .word title_ex_obj_nclr_path
titleex_main_c_filename:
	.asciz "titleEx/TitleEx_main.c"
	.incbin "roms/2343.gba", 0x1E5073B, 0x1
assert_anmid_ig2d_getanmsequencescoun_73c:
	.asciz "anmID < IG2D_GetAnmSequencesCount(pThis->pAnimBank[anmID])"
title_ex_animation_positions:
    .byte 0x68, 0x0e
    .byte 0x91, 0x12
    .byte 0xb1, 0x20
    .byte 0xca, 0x38
    .byte 0xd2, 0x51
    .byte 0xc8, 0x64
    .byte 0xba, 0x70
    .byte 0xa8, 0x78
    .byte 0x99, 0x81
    .byte 0x85, 0x84
    .byte 0x70, 0x85
    .byte 0x5b, 0x84
    .byte 0x47, 0x81
    .byte 0x30, 0x78
    .byte 0x1e, 0x70
    .byte 0x10, 0x64
    .byte 0x06, 0x51
    .byte 0x0e, 0x38
    .byte 0x1f, 0x20
    .byte 0x3f, 0x12
    .zero 1
title_ex_bg3_2_path:
    .asciz "titleEx/bg3_2.LZ5bg"
title_ex_bg3_path:
    .asciz "titleEx/bg3.LZ5bg"
    .zero 2
title_ex_bg0_path:
    .asciz "titleEx/bg0_!.LZ5bg"
title_ex_bg1_path:
    .asciz "titleEx/bg1_!.LZ5bg"
    .incbin "roms/2343.gba", 0x1E507F0, 0x804
card_name_ellipsis_dot_str:  @ 0x09e50ff4 render_card_name_label 在截断卡名后于 X 157/162 画两次
    .asciz "."
    .incbin "roms/2343.gba", 0x1E50FF6, 0x180E
@ 空字符串：dispatch_card_list_scene_state 在已存名称的语言类别与当前语言不符时以此作为名称输入初值
card_list_empty_name_str:  @ 0x09e52804
    .asciz ""
    .zero 3
	.incbin "roms/2343.gba", 0x1E52808, 0x4020
@ map_card_name_initial_to_sjis：单字节字符 c（<= 0xff）的 Shift-JIS 全角码，256 项、高字节在前
@ （ASCII 转全角，Latin-1 带音调字母折为基本字母，未定义处为 0x819a）
latin1_fullwidth_sjis_map:  @ 0x09e56828
    .byte  0x81, 0x9a, 0x81, 0x9a, 0x81, 0x9a, 0x81, 0x9a, 0x81, 0x9a, 0x81, 0x9a, 0x81, 0x9a, 0x81, 0x9a  @ ★★★★★★★★
    .byte  0x81, 0x9a, 0x81, 0x9a, 0x81, 0x9a, 0x81, 0x9a, 0x81, 0x9a, 0x81, 0x9a, 0x81, 0x9a, 0x81, 0x9a  @ ★★★★★★★★
    .byte  0x81, 0x9a, 0x81, 0x9a, 0x81, 0x9a, 0x81, 0x9a, 0x81, 0x9a, 0x81, 0x9a, 0x81, 0x9a, 0x81, 0x9a  @ ★★★★★★★★
    .byte  0x81, 0x9a, 0x81, 0x9a, 0x81, 0x9a, 0x81, 0x9a, 0x81, 0x9a, 0x81, 0x9a, 0x81, 0x9a, 0x81, 0x9a  @ ★★★★★★★★
    .byte  0x81, 0x40, 0x81, 0x49, 0x81, 0x68, 0x81, 0x94, 0x81, 0x90, 0x81, 0x93, 0x81, 0x95, 0x81, 0x66
    .byte  0x81, 0x69, 0x81, 0x6a, 0x81, 0x96, 0x81, 0x7b, 0x81, 0x43, 0x81, 0x7c, 0x81, 0x44, 0x81, 0x5e  @ （）＊＋，－．／
    .byte  0x82, 0x4f, 0x82, 0x50, 0x82, 0x51, 0x82, 0x52, 0x82, 0x53, 0x82, 0x54, 0x82, 0x55, 0x82, 0x56  @ ０１２３４５６７
    .byte  0x82, 0x57, 0x82, 0x58, 0x81, 0x46, 0x81, 0x47, 0x81, 0x83, 0x81, 0x81, 0x81, 0x84, 0x81, 0x48  @ ８９：；＜＝＞？
    .byte  0x81, 0x97, 0x82, 0x60, 0x82, 0x61, 0x82, 0x62, 0x82, 0x63, 0x82, 0x64, 0x82, 0x65, 0x82, 0x66  @ ＠ＡＢＣＤＥＦＧ
    .byte  0x82, 0x67, 0x82, 0x68, 0x82, 0x69, 0x82, 0x6a, 0x82, 0x6b, 0x82, 0x6c, 0x82, 0x6d, 0x82, 0x6e  @ ＨＩＪＫＬＭＮＯ
    .byte  0x82, 0x6f, 0x82, 0x70, 0x82, 0x71, 0x82, 0x72, 0x82, 0x73, 0x82, 0x74, 0x82, 0x75, 0x82, 0x76  @ ＰＱＲＳＴＵＶＷ
    .byte  0x82, 0x77, 0x82, 0x78, 0x82, 0x79, 0x81, 0x6d, 0x81, 0x5f, 0x81, 0x6e, 0x81, 0x4f, 0x81, 0x51  @ ＸＹＺ［＼］＾＿
    .byte  0x81, 0x65, 0x82, 0x81, 0x82, 0x82, 0x82, 0x83, 0x82, 0x84, 0x82, 0x85, 0x82, 0x86, 0x82, 0x87  @ ‘ａｂｃｄｅｆｇ
    .byte  0x82, 0x88, 0x82, 0x89, 0x82, 0x8a, 0x82, 0x8b, 0x82, 0x8c, 0x82, 0x8d, 0x82, 0x8e, 0x82, 0x8f  @ ｈｉｊｋｌｍｎｏ
    .byte  0x82, 0x90, 0x82, 0x91, 0x82, 0x92, 0x82, 0x93, 0x82, 0x94, 0x82, 0x95, 0x82, 0x96, 0x82, 0x97  @ ｐｑｒｓｔｕｖｗ
    .byte  0x82, 0x98, 0x82, 0x99, 0x82, 0x9a, 0x81, 0x6f, 0x81, 0x62, 0x81, 0x70, 0x81, 0x60, 0x81, 0x40
    .byte  0x81, 0x91, 0x81, 0x9a, 0x81, 0x43, 0x82, 0x86, 0x81, 0x43, 0x81, 0x63, 0x81, 0xf5, 0x81, 0xf6  @ ￠★，ｆ，…†‡
    .byte  0x81, 0x4f, 0x81, 0xf1, 0x82, 0x72, 0x81, 0x83, 0x82, 0x6e, 0x81, 0x9a, 0x82, 0x79, 0x81, 0x9a  @ ＾‰Ｓ＜Ｏ★Ｚ★
    .byte  0x81, 0x9a, 0x81, 0x65, 0x81, 0x66, 0x81, 0x67, 0x81, 0x68, 0x81, 0x45, 0x81, 0x5d, 0x81, 0x5c  @ ★‘’“”・‐―
    .byte  0x81, 0x60, 0x82, 0x73, 0x82, 0x93, 0x81, 0x84, 0x82, 0x8f, 0x81, 0x9a, 0x82, 0x9a, 0x82, 0x78  @ ～Ｔｓ＞ｏ★ｚＹ
    .byte  0x81, 0x9a, 0x81, 0x49, 0x81, 0x91, 0x81, 0x92, 0x82, 0x8f, 0x81, 0x8f, 0x81, 0x62, 0x81, 0x98  @ ★！￠￡ｏ￥｜§
    .byte  0x81, 0x4e, 0x82, 0x62, 0x82, 0x81, 0x81, 0xe1, 0x81, 0xca, 0x81, 0x7c, 0x82, 0x71, 0x81, 0x50  @ ¨Ｃａ≪￢－Ｒ￣
    .byte  0x81, 0x4b, 0x81, 0x7d, 0x82, 0x51, 0x82, 0x52, 0x81, 0x8c, 0x83, 0xca, 0x81, 0xf7, 0x81, 0x45  @ ゜±２３′μ¶・
    .byte  0x81, 0x43, 0x82, 0x50, 0x81, 0x8b, 0x81, 0xe2, 0x82, 0x53, 0x82, 0x51, 0x82, 0x52, 0x81, 0x48  @ ，１°≫４２３？
    .byte  0x82, 0x60, 0x82, 0x60, 0x82, 0x60, 0x82, 0x60, 0x82, 0x60, 0x82, 0x60, 0x82, 0x60, 0x82, 0x62  @ ＡＡＡＡＡＡＡＣ
    .byte  0x82, 0x64, 0x82, 0x64, 0x82, 0x64, 0x82, 0x64, 0x82, 0x68, 0x82, 0x68, 0x82, 0x68, 0x82, 0x68  @ ＥＥＥＥＩＩＩＩ
    .byte  0x82, 0x63, 0x82, 0x6d, 0x82, 0x6e, 0x82, 0x6e, 0x82, 0x6e, 0x82, 0x6e, 0x82, 0x6e, 0x81, 0x7e  @ ＤＮＯＯＯＯＯ×
    .byte  0x82, 0x6e, 0x82, 0x74, 0x82, 0x74, 0x82, 0x74, 0x82, 0x74, 0x82, 0x78, 0x82, 0x90, 0x82, 0x93  @ ＯＵＵＵＵＹｐｓ
    .byte  0x82, 0x81, 0x82, 0x81, 0x82, 0x81, 0x82, 0x81, 0x82, 0x81, 0x82, 0x81, 0x82, 0x81, 0x82, 0x83  @ ａａａａａａａｃ
    .byte  0x82, 0x85, 0x82, 0x85, 0x82, 0x85, 0x82, 0x85, 0x82, 0x89, 0x82, 0x89, 0x82, 0x89, 0x82, 0x89  @ ｅｅｅｅｉｉｉｉ
    .byte  0x83, 0xc2, 0x82, 0x8e, 0x82, 0x8f, 0x82, 0x8f, 0x82, 0x8f, 0x82, 0x8f, 0x82, 0x8f, 0x81, 0x80  @ δｎｏｏｏｏｏ÷
    .byte  0x82, 0x8f, 0x82, 0x95, 0x82, 0x95, 0x82, 0x95, 0x82, 0x95, 0x82, 0x99, 0x82, 0x90, 0x82, 0x99  @ ｏｕｕｕｕｙｐｙ
    .zero  4
@ map_card_name_initial_to_sjis：与 card_name_initial_fold_keys 逐项平行的折叠结果（小写/浊音/半浊音假名折为清音平假名，片假名折为对应平假名，另有１→し、Ｄ→て 等），176 项
card_name_initial_fold_chars:  @ 0x09e56a2c
    .byte  0x82, 0xb5, 0x82, 0xc9, 0x82, 0xb3, 0x82, 0xc4, 0x82, 0xaf, 0x82, 0xc4, 0x82, 0xe4, 0x82, 0xa0  @ しにさてけてゆあ
    .byte  0x82, 0xa0, 0x82, 0xa2, 0x82, 0xa2, 0x82, 0xa4, 0x82, 0xa4, 0x82, 0xa6, 0x82, 0xa6, 0x82, 0xa8  @ あいいううええお
    .byte  0x82, 0xa8, 0x82, 0xa9, 0x82, 0xa9, 0x82, 0xab, 0x82, 0xab, 0x82, 0xad, 0x82, 0xad, 0x82, 0xaf  @ おかかききくくけ
    .byte  0x82, 0xaf, 0x82, 0xb1, 0x82, 0xb1, 0x82, 0xb3, 0x82, 0xb3, 0x82, 0xb5, 0x82, 0xb5, 0x82, 0xb7  @ けここささししす
    .byte  0x82, 0xb7, 0x82, 0xb9, 0x82, 0xb9, 0x82, 0xbb, 0x82, 0xbb, 0x82, 0xbd, 0x82, 0xbd, 0x82, 0xbf  @ すせせそそたたち
    .byte  0x82, 0xbf, 0x82, 0xc2, 0x82, 0xc2, 0x82, 0xc2, 0x82, 0xc4, 0x82, 0xc4, 0x82, 0xc6, 0x82, 0xc6  @ ちつつつててとと
    .byte  0x82, 0xc8, 0x82, 0xc9, 0x82, 0xca, 0x82, 0xcb, 0x82, 0xcc, 0x82, 0xcd, 0x82, 0xcd, 0x82, 0xcd  @ なにぬねのははは
    .byte  0x82, 0xd0, 0x82, 0xd0, 0x82, 0xd0, 0x82, 0xd3, 0x82, 0xd3, 0x82, 0xd3, 0x82, 0xd6, 0x82, 0xd6  @ ひひひふふふへへ
    .byte  0x82, 0xd6, 0x82, 0xd9, 0x82, 0xd9, 0x82, 0xd9, 0x82, 0xdc, 0x82, 0xdd, 0x82, 0xde, 0x82, 0xdf  @ へほほほまみむめ
    .byte  0x82, 0xe0, 0x82, 0xe2, 0x82, 0xe2, 0x82, 0xe4, 0x82, 0xe4, 0x82, 0xe6, 0x82, 0xe6, 0x82, 0xe7  @ もややゆゆよよら
    .byte  0x82, 0xe8, 0x82, 0xe9, 0x82, 0xea, 0x82, 0xeb, 0x82, 0xed, 0x82, 0xed, 0x82, 0xee, 0x82, 0xef  @ りるれろわわゐゑ
    .byte  0x82, 0xf0, 0x82, 0xf1, 0x82, 0xa0, 0x82, 0xa0, 0x82, 0xa2, 0x82, 0xa2, 0x82, 0xa4, 0x82, 0xa4  @ をんああいいうう
    .byte  0x82, 0xa6, 0x82, 0xa6, 0x82, 0xa8, 0x82, 0xa8, 0x82, 0xa9, 0x82, 0xa9, 0x82, 0xab, 0x82, 0xab  @ ええおおかかきき
    .byte  0x82, 0xad, 0x82, 0xad, 0x82, 0xaf, 0x82, 0xaf, 0x82, 0xb1, 0x82, 0xb1, 0x82, 0xb3, 0x82, 0xb3  @ くくけけここささ
    .byte  0x82, 0xb5, 0x82, 0xb5, 0x82, 0xb7, 0x82, 0xb7, 0x82, 0xb9, 0x82, 0xb9, 0x82, 0xbb, 0x82, 0xbb  @ ししすすせせそそ
    .byte  0x82, 0xbd, 0x82, 0xbd, 0x82, 0xbf, 0x82, 0xbf, 0x82, 0xc2, 0x82, 0xc2, 0x82, 0xc2, 0x82, 0xc4  @ たたちちつつつて
    .byte  0x82, 0xc4, 0x82, 0xc6, 0x82, 0xc6, 0x82, 0xc8, 0x82, 0xc9, 0x82, 0xca, 0x82, 0xcb, 0x82, 0xcc  @ てととなにぬねの
    .byte  0x82, 0xcd, 0x82, 0xcd, 0x82, 0xcd, 0x82, 0xd0, 0x82, 0xd0, 0x82, 0xd0, 0x82, 0xd3, 0x82, 0xd3  @ はははひひひふふ
    .byte  0x82, 0xd3, 0x82, 0xd6, 0x82, 0xd6, 0x82, 0xd6, 0x82, 0xd9, 0x82, 0xd9, 0x82, 0xd9, 0x82, 0xdc  @ ふへへへほほほま
    .byte  0x82, 0xdd, 0x82, 0xde, 0x82, 0xdf, 0x82, 0xe0, 0x82, 0xe2, 0x82, 0xe2, 0x82, 0xe4, 0x82, 0xe4  @ みむめもややゆゆ
    .byte  0x82, 0xe6, 0x82, 0xe6, 0x82, 0xe7, 0x82, 0xe8, 0x82, 0xe9, 0x82, 0xea, 0x82, 0xeb, 0x82, 0xed  @ よよらりるれろわ
    .byte  0x82, 0xed, 0x82, 0xee, 0x82, 0xef, 0x82, 0xf0, 0x82, 0xf1, 0x82, 0xd3, 0x82, 0xa9, 0x82, 0xaf  @ わゐゑをんふかけ
    .zero  4
@ 卡名首字符折叠键：按码值升序的 Shift-JIS 字符串（项数 = strlen/2，bsearch_index_by_callback 查找）
card_name_initial_fold_keys:  @ 0x09e56b90
    .byte  0x82, 0x50, 0x82, 0x51, 0x82, 0x52, 0x82, 0x63, 0x82, 0x6a, 0x82, 0x73, 0x82, 0x74, 0x82, 0x9f  @ １２３ＤＫＴＵぁ
    .byte  0x82, 0xa0, 0x82, 0xa1, 0x82, 0xa2, 0x82, 0xa3, 0x82, 0xa4, 0x82, 0xa5, 0x82, 0xa6, 0x82, 0xa7  @ あぃいぅうぇえぉ
    .byte  0x82, 0xa8, 0x82, 0xa9, 0x82, 0xaa, 0x82, 0xab, 0x82, 0xac, 0x82, 0xad, 0x82, 0xae, 0x82, 0xaf  @ おかがきぎくぐけ
    .byte  0x82, 0xb0, 0x82, 0xb1, 0x82, 0xb2, 0x82, 0xb3, 0x82, 0xb4, 0x82, 0xb5, 0x82, 0xb6, 0x82, 0xb7  @ げこごさざしじす
    .byte  0x82, 0xb8, 0x82, 0xb9, 0x82, 0xba, 0x82, 0xbb, 0x82, 0xbc, 0x82, 0xbd, 0x82, 0xbe, 0x82, 0xbf  @ ずせぜそぞただち
    .byte  0x82, 0xc0, 0x82, 0xc1, 0x82, 0xc2, 0x82, 0xc3, 0x82, 0xc4, 0x82, 0xc5, 0x82, 0xc6, 0x82, 0xc7  @ ぢっつづてでとど
    .byte  0x82, 0xc8, 0x82, 0xc9, 0x82, 0xca, 0x82, 0xcb, 0x82, 0xcc, 0x82, 0xcd, 0x82, 0xce, 0x82, 0xcf  @ なにぬねのはばぱ
    .byte  0x82, 0xd0, 0x82, 0xd1, 0x82, 0xd2, 0x82, 0xd3, 0x82, 0xd4, 0x82, 0xd5, 0x82, 0xd6, 0x82, 0xd7  @ ひびぴふぶぷへべ
    .byte  0x82, 0xd8, 0x82, 0xd9, 0x82, 0xda, 0x82, 0xdb, 0x82, 0xdc, 0x82, 0xdd, 0x82, 0xde, 0x82, 0xdf  @ ぺほぼぽまみむめ
    .byte  0x82, 0xe0, 0x82, 0xe1, 0x82, 0xe2, 0x82, 0xe3, 0x82, 0xe4, 0x82, 0xe5, 0x82, 0xe6, 0x82, 0xe7  @ もゃやゅゆょよら
    .byte  0x82, 0xe8, 0x82, 0xe9, 0x82, 0xea, 0x82, 0xeb, 0x82, 0xec, 0x82, 0xed, 0x82, 0xee, 0x82, 0xef  @ りるれろゎわゐゑ
    .byte  0x82, 0xf0, 0x82, 0xf1, 0x83, 0x40, 0x83, 0x41, 0x83, 0x42, 0x83, 0x43, 0x83, 0x44, 0x83, 0x45  @ をんァアィイゥウ
    .byte  0x83, 0x46, 0x83, 0x47, 0x83, 0x48, 0x83, 0x49, 0x83, 0x4a, 0x83, 0x4b, 0x83, 0x4c, 0x83, 0x4d  @ ェエォオカガキギ
    .byte  0x83, 0x4e, 0x83, 0x4f, 0x83, 0x50, 0x83, 0x51, 0x83, 0x52, 0x83, 0x53, 0x83, 0x54, 0x83, 0x55  @ クグケゲコゴサザ
    .byte  0x83, 0x56, 0x83, 0x57, 0x83, 0x58, 0x83, 0x59, 0x83, 0x5a, 0x83, 0x5b, 0x83, 0x5c, 0x83, 0x5d  @ シジスズセゼソゾ
    .byte  0x83, 0x5e, 0x83, 0x5f, 0x83, 0x60, 0x83, 0x61, 0x83, 0x62, 0x83, 0x63, 0x83, 0x64, 0x83, 0x65  @ タダチヂッツヅテ
    .byte  0x83, 0x66, 0x83, 0x67, 0x83, 0x68, 0x83, 0x69, 0x83, 0x6a, 0x83, 0x6b, 0x83, 0x6c, 0x83, 0x6d  @ デトドナニヌネノ
    .byte  0x83, 0x6e, 0x83, 0x6f, 0x83, 0x70, 0x83, 0x71, 0x83, 0x72, 0x83, 0x73, 0x83, 0x74, 0x83, 0x75  @ ハバパヒビピフブ
    .byte  0x83, 0x76, 0x83, 0x77, 0x83, 0x78, 0x83, 0x79, 0x83, 0x7a, 0x83, 0x7b, 0x83, 0x7c, 0x83, 0x7d  @ プヘベペホボポマ
    .byte  0x83, 0x7e, 0x83, 0x80, 0x83, 0x81, 0x83, 0x82, 0x83, 0x83, 0x83, 0x84, 0x83, 0x85, 0x83, 0x86  @ ミムメモャヤュユ
    .byte  0x83, 0x87, 0x83, 0x88, 0x83, 0x89, 0x83, 0x8a, 0x83, 0x8b, 0x83, 0x8c, 0x83, 0x8d, 0x83, 0x8e  @ ョヨラリルレロヮ
    .byte  0x83, 0x8f, 0x83, 0x90, 0x83, 0x91, 0x83, 0x92, 0x83, 0x93, 0x83, 0x94, 0x83, 0x95, 0x83, 0x96  @ ワヰヱヲンヴヵヶ
    .byte  0
    .zero  3
@ format_decimal_with_percent_d 的格式串
decimal_format_str:  @ 0x09e56cf4
    .asciz "%d"
    .zero  1
@ format_signed_decimal_fullwidth_sjis：全角 0..9 与负号（第 10 项，+0x14），11 项
sjis_fullwidth_digits:  @ 0x09e56cf8
    .byte  0x82, 0x4f, 0x82, 0x50, 0x82, 0x51, 0x82, 0x52, 0x82, 0x53, 0x82, 0x54, 0x82, 0x55, 0x82, 0x56  @ ０１２３４５６７
    .byte  0x82, 0x57, 0x82, 0x58, 0x81, 0x7c  @ ８９－
    .incbin "roms/2343.gba", 0x1E56D0E, 0x1846
newlib_scanf_integer_radix:  @ 0x09e58554
    .hword 10, 1, 2, 3, 4, 5, 6, 7
    .hword 8, 9, 10, 11, 12, 13, 14, 15
    .hword 16
    .incbin "roms/2343.gba", 0x1E58576, 0x3
newlib_ctype_byte_flags:  @ 0x09e58579
    .byte 32, 32, 32, 32, 32, 32, 32, 32
    .byte 32, 40, 40, 40, 40, 40, 32, 32
    .byte 32, 32, 32, 32, 32, 32, 32, 32
    .byte 32, 32, 32, 32, 32, 32, 32, 32
    .byte 136, 16, 16, 16, 16, 16, 16, 16
    .byte 16, 16, 16, 16, 16, 16, 16, 16
    .byte 4, 4, 4, 4, 4, 4, 4, 4
    .byte 4, 4, 16, 16, 16, 16, 16, 16
    .byte 16, 65, 65, 65, 65, 65, 65, 1
    .byte 1, 1, 1, 1, 1, 1, 1, 1
    .byte 1, 1, 1, 1, 1, 1, 1, 1
    .byte 1, 1, 1, 16, 16, 16, 16, 16
    .byte 16, 66, 66, 66, 66, 66, 66, 2
    .byte 2, 2, 2, 2, 2, 2, 2, 2
    .byte 2, 2, 2, 2, 2, 2, 2, 2
    .byte 2, 2, 2, 16, 16, 16, 16, 32
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .byte 0, 0, 0, 0, 0, 0, 0, 0
    .incbin "roms/2343.gba", 0x1E58679, 0x7
newlib_small_powers_of_five:  @ 0x09e58680
    .word 5, 25, 125
newlib_decimal_powers_of_ten:  @ 0x09e5868c
    .word 0x3ff00000, 0x00000000
    .word 0x40240000, 0x00000000
    .word 0x40590000, 0x00000000
    .word 0x408f4000, 0x00000000
    .word 0x40c38800, 0x00000000
    .word 0x40f86a00, 0x00000000
    .word 0x412e8480, 0x00000000
    .word 0x416312d0, 0x00000000
    .word 0x4197d784, 0x00000000
    .word 0x41cdcd65, 0x00000000
    .word 0x4202a05f, 0x20000000
    .word 0x42374876, 0xe8000000
    .word 0x426d1a94, 0xa2000000
    .word 0x42a2309c, 0xe5400000
    .word 0x42d6bcc4, 0x1e900000
    .word 0x430c6bf5, 0x26340000
    .word 0x4341c379, 0x37e08000
    .word 0x43763457, 0x85d8a000
    .word 0x43abc16d, 0x674ec800
    .word 0x43e158e4, 0x60913d00
    .word 0x4415af1d, 0x78b58c40
    .word 0x444b1ae4, 0xd6e2ef50
    .word 0x4480f0cf, 0x064dd592
    .word 0x44b52d02, 0xc7e14af6
    .word 0x44ea7843, 0x79d99db4
newlib_decimal_large_powers_of_ten:  @ 0x09e58754
    .word 0x4341c379, 0x37e08000
    .word 0x4693b8b5, 0xb5056e17
    .word 0x4d384f03, 0xe93ff9f5
    .word 0x5a827748, 0xf9301d32
    .word 0x75154fdd, 0x7f73bf3c
newlib_decimal_tiny_powers_of_ten:  @ 0x09e5877c
    .word 0x3c9cd2b2, 0x97d889bc
    .word 0x3949f623, 0xd5a8a733
    .word 0x32a50ffd, 0x44f4a73d
    .word 0x255bba08, 0xcf8c979d
    .word 0x0ac80628, 0x64ac6f43
newlib_double_positive_infinity:  @ 0x09e587a4
    .word 0x7ff00000, 0x00000000
newlib_semihost_terminal_path:  @ 0x09e587ac
    .byte 0x3a, 0x74, 0x74, 0x00
newlib_sbrk_collision_message:  @ 0x09e587b0
    .asciz "_sbrk: Heap and stack collision\n"
    .incbin "roms/2343.gba", 0x1E587D1, 0x3
demo_scene_phase_table:                           @ 0x09e587d4 demo 场景阶段分派表 (THUMB fn ptr, addr|1)
	.word reset_display_and_gl_state + 1          @ phase 0: 复位显示/GL 状态
	.word load_demo_obj_resource_slot0 + 1        @ phase 1: 加载 demo OBJ 资源 slot0
	.word tick_demo_scene_state_machine + 1       @ phase 2: tick demo 场景状态机
	.word 0x0                                     @ NULL 终止 (序列结束哨兵)
isd_affine_matrix_ptr_type4:
	.word 0x0                                     @ 0x09e587e4 ISD affine 矩阵指针槽 (type 4=BG2; ROM 内 NULL)
isd_affine_matrix_ptr_type9:
	.word 0x0                                     @ 0x09e587e8 ISD affine 矩阵指针槽 (type 9=BG3; ROM 内 NULL)
name_char_tile_slot_table:                        @ 0x09e587ec carve A: ping-pong OBJ tile indices
	.hword 0x012c                                 @ ping-pong buf0 tile 300
	.hword 0x014e                                 @ ping-pong buf1 tile 334
name_char_group_ptr_table:                        @ 0x09e587f0 carve B: 50-entry kana group ptr table
	.word name_char_group_00             @ [ 0] 0x09e3b248
	.word name_char_group_01             @ [ 1] 0x09e3b23c
	.word name_char_group_02             @ [ 2] 0x09e3b230
	.word name_char_group_03             @ [ 3] 0x09e3b224
	.word name_char_group_04             @ [ 4] 0x09e3b218
	.word name_char_group_05             @ [ 5] 0x09e3b20c
	.word name_char_group_06             @ [ 6] 0x09e3b200
	.word name_char_group_07             @ [ 7] 0x09e3b1f4
	.word name_char_group_08             @ [ 8] 0x09e3b1e8
	.word name_char_group_09             @ [ 9] 0x09e3b1dc
	.word name_char_group_10             @ [10] 0x09e3b1d0
	.word name_char_group_11             @ [11] 0x09e3b1c4
	.word name_char_group_12             @ [12] 0x09e3b1b8
	.word name_char_group_13             @ [13] 0x09e3b1ac
	.word name_char_group_14             @ [14] 0x09e3b1a0
	.word name_char_group_15             @ [15] 0x09e3b194
	.word name_char_group_16             @ [16] 0x09e3b188
	.word name_char_group_17             @ [17] 0x09e3b178
	.word name_char_group_18             @ [18] 0x09e3b16c
	.word name_char_group_19             @ [19] 0x09e3b160
	.word name_char_group_20             @ [20] 0x09e3b158
	.word name_char_group_21             @ [21] 0x09e3b150
	.word name_char_group_22             @ [22] 0x09e3b148
	.word name_char_group_23             @ [23] 0x09e3b140
	.word name_char_group_24             @ [24] 0x09e3b138
	.word name_char_group_25             @ [25] 0x09e3b128
	.word name_char_group_26             @ [26] 0x09e3b118
	.word name_char_group_27             @ [27] 0x09e3b108
	.word name_char_group_28             @ [28] 0x09e3b0f8
	.word name_char_group_29             @ [29] 0x09e3b0e8
	.word name_char_group_30             @ [30] 0x09e3b0e0
	.word name_char_group_31             @ [31] 0x09e3b0d8
	.word name_char_group_32             @ [32] 0x09e3b0d0
	.word name_char_group_33             @ [33] 0x09e3b0c8
	.word name_char_group_34             @ [34] 0x09e3b0c0
	.word name_char_group_35             @ [35] 0x09e3b0b4
	.word name_char_group_36             @ [36] 0x09e3b0b0
	.word name_char_group_37             @ [37] 0x09e3b0a4
	.word name_char_group_36             @ [38] 0x09e3b0b0 (shared target)
	.word name_char_group_39             @ [39] 0x09e3b098
	.word name_char_group_40             @ [40] 0x09e3b090
	.word name_char_group_41             @ [41] 0x09e3b088
	.word name_char_group_42             @ [42] 0x09e3b080
	.word name_char_group_43             @ [43] 0x09e3b078
	.word name_char_group_44             @ [44] 0x09e3b070
	.word name_char_group_45             @ [45] 0x09e3b068
	.word name_char_group_46             @ [46] 0x09e3b060
	.word name_char_group_47             @ [47] 0x09e3b058
	.word name_char_group_36             @ [48] 0x09e3b0b0 (shared target)
	.word name_char_group_36             @ [49] 0x09e3b0b0 (shared target)
name_input_state_table:                        @ 0x09e588b8 (page state fn-ptr table; page_state_dispatcher index)
	.word name_input_page_init+1               @ [0] 0x08017575 THUMB
	.word name_input_page_load_assets+1        @ [1] 0x080180ad THUMB
	.word name_input_page_tick+1               @ [2] 0x08019495 THUMB
	.word name_input_page_exit+1               @ [3] 0x080194ed THUMB
	.word 0                                    @ [4] NULL sentinel
banlist_pass_char_group_ptr_table:             @ 0x09e588cc (8 ROM data ptrs; encode_pass_table_entry_to_line_buf index)
	.word 0x09e3bfd4                           @ [0] char_group_0
	.word 0x09e3bfc8                           @ [1] char_group_1
	.word 0x09e3bfbc                           @ [2] char_group_2
	.word 0x09e3bfb0                           @ [3] char_group_3
	.word 0x09e3bfa4                           @ [4] char_group_4
	.word 0x09e3bf98                           @ [5] char_group_5
	.word 0x09e3bf8c                           @ [6] char_group_6
	.word 0x09e3bf80                           @ [7] char_group_7
	@ banlist_pass_char_group_ptr_table entries [8..49] (42 more .word ptrs, 168B = 0xA8)
	.word 0x09e3bf74                           @ [8]
	.word 0x09e3bf68                           @ [9]
	.word 0x09e3bf5c                           @ [10]
	.word 0x09e3bf50                           @ [11]
	.word 0x09e3bf44                           @ [12]
	.word 0x09e3bf38                           @ [13]
	.word 0x09e3bf2c                           @ [14]
	.word 0x09e3bf20                           @ [15]
	.word 0x09e3bf14                           @ [16]
	.word 0x09e3bf04                           @ [17]
	.word 0x09e3bef8                           @ [18]
	.word 0x09e3beec                           @ [19]
	.word 0x09e3bee4                           @ [20]
	.word 0x09e3bedc                           @ [21]
	.word 0x09e3bed4                           @ [22]
	.word 0x09e3becc                           @ [23]
	.word 0x09e3bec4                           @ [24]
	.word 0x09e3beb4                           @ [25]
	.word 0x09e3bea4                           @ [26]
	.word 0x09e3be94                           @ [27]
	.word 0x09e3be84                           @ [28]
	.word 0x09e3be74                           @ [29]
	.word 0x09e3be6c                           @ [30]
	.word 0x09e3be64                           @ [31]
	.word 0x09e3be5c                           @ [32]
	.word 0x09e3be54                           @ [33]
	.word 0x09e3be4c                           @ [34]
	.word 0x09e3be40                           @ [35]
	.word 0x09e3be3c                           @ [36]
	.word 0x09e3be30                           @ [37]
	.word 0x09e3be3c                           @ [38]
	.word 0x09e3be24                           @ [39]
	.word 0x09e3be1c                           @ [40]
	.word 0x09e3be14                           @ [41]
	.word 0x09e3be0c                           @ [42]
	.word 0x09e3be04                           @ [43]
	.word 0x09e3bdfc                           @ [44]
	.word 0x09e3bdf4                           @ [45]
	.word 0x09e3bdec                           @ [46]
	.word 0x09e3bde4                           @ [47]
	.word 0x09e3be3c                           @ [48]
	.word 0x09e3be3c                           @ [49]
banlist_handler_table:                         @ 0x09e58994 (3 THUMB fn-ptrs +1 + NULL sentinel; dispatch_banlist_scene_handler_frame)
	.word 0x08019661                           @ [0] dispatch_banlist_scene_handler+1 (THUMB)
	.word 0x0801a329                           @ [1] (handler+1, THUMB)
	.word 0x0801b5d9                           @ [2] tick_banlist_scene_frame+1 (THUMB)
	.word 0x00000000                           @ [3] NULL sentinel
	.incbin "roms/2343.gba", 0x1E589A4, 0x20     @ gap before sjis_char_fold_table (0x20 B)
sjis_char_fold_table:                            @ 0x09e589c4 (256B, 4 ROM refs; SJIS/ASCII char normalization: lowercase->uppercase fold + SJIS lead-byte remap)
	.incbin "roms/2343.gba", 0x1E589C4, 0x100   @ sjis_char_fold_table body (256 B)
card_type_alt_display_table:  @ 0x09e58ac4 (card type/display index mapping table, u16 pairs)
	.incbin "roms/2343.gba", 0x1E58AC4, 0x44    @ card_type_alt_display_table u16 pairs (0x44 B)
card_deck_fs_path_table:      @ 0x09e58b08 (deck FS path string pointer array; 100+ entries; 1 raw ref)
	.incbin "roms/2343.gba", 0x1E58B08, 0x204   @ card_deck_fs_path_table body (0x248-0x44=0x204 B)

@ Deck Record Table（原名 opponent_card_values，ROM偏移 0x1E58D0C - 0x1E59C2B）
@ 121 条 × 32 B = 0xF20 B = 3872 B (Opponent 27 + Theme 52 + Limited 42)
@ 代码访问: FUN_0801f3e8 base=0x09E58D0C stride=32 loop r1<=0x78
	.include "data/opponent-card-values.s"

@ 后 16MB 中间段：ROM偏移 0x1E59C2C - 0x1E5ABFB（deck record table 后，卡包卡牌列表前）
@ Carve A-C (Seg-9): campaign_oam_slot_count_table / pack_strip_tile_id_table / pack_card_grid_tile_table
	.incbin "roms/2343.gba", 0x1E59C2C, 0x10C      @ pre-table gap (0x1E59C2C..0x1E59D37)
campaign_oam_slot_count_table:                      @ 0x09e59d38: 29 halfword OAM slot counts (indexed mod-32)
	.incbin "roms/2343.gba", 0x1E59D38, 0x40       @ 29 slot counts + 6B pad
pack_strip_tile_id_table:                           @ 0x09e59d78: 8 halfword tile IDs for pack strip sprites
	.incbin "roms/2343.gba", 0x1E59D78, 0x10       @ 8 strip tile IDs
pack_card_grid_tile_table:                          @ 0x09e59d88: 16 halfword tile offsets for pack card grid
	.incbin "roms/2343.gba", 0x1E59D88, 0x20       @ 16 grid tile offsets
	.incbin "roms/2343.gba", 0x1E59DA8, 0xC        @ pre-aob_phase_table gap (f02 Seg-1 carve Host C)
aob_phase_table:                                @ 0x09E59DB4: AOB phase dispatch table (halfword stride 2, phase [0..7])
	.incbin "roms/2343.gba", 0x1E59DB4, 0x10   @ aob_phase_table body (8 halfwords, phase->offset)
deck_type_table:                                @ 0x09E59DC4: 8-entry u16 deck_type->sprite_tile_offset lookup (f02 Seg-2 carve)
	.incbin "roms/2343.gba", 0x1E59DC4, 0x10   @ deck_type_table (8 halfwords)
scene_scroll_table:                             @ 0x09E59DD4: 0x20-entry u16 symmetric scroll position table (f02 Seg-2 carve)
	.incbin "roms/2343.gba", 0x1E59DD4, 0xD54  @ scene_scroll_table + prefix to 0x1E5AB28
equip_hand_candidate_card_id_table:             @ 0x09E5AB28: 25 internal CIDs used by equip hand-candidate scans
	.hword CHANGE_OF_HEART_CID                   @ 0x09e5ab28
	.hword MIRROR_FORCE_CID                      @ 0x09e5ab2a
	.hword RAIGEKI_CID                           @ 0x09e5ab2c
	.hword MONSTER_REBORN_CID                    @ 0x09e5ab2e
	.hword SNATCH_STEAL_CID                      @ 0x09e5ab30
	.hword JINZO_CID                             @ 0x09e5ab32
	.hword DARK_HOLE_CID                         @ 0x09e5ab34
	.hword HARPIES_FEATHER_DUSTER_CID            @ 0x09e5ab36
	.hword POT_OF_GREED_CID                      @ 0x09e5ab38
	.hword PENGUIN_SOLDIER_CID                   @ 0x09e5ab3a
	.hword MAN_EATER_BUG_CID                     @ 0x09e5ab3c
	.hword MAGICIAN_OF_FAITH_CID                 @ 0x09e5ab3e
	.hword WALL_OF_ILLUSION_CID                  @ 0x09e5ab40
	.hword NEEDLE_WORM_CID                       @ 0x09e5ab42
	.hword HANE_HANE_CID                         @ 0x09e5ab44
	.hword ROYAL_DECREE_CID                      @ 0x09e5ab46
	.hword IMPERIAL_ORDER_CID                    @ 0x09e5ab48
	.hword MAGIC_JAMMER_CID                      @ 0x09e5ab4a
	.hword SEVEN_TOOLS_OF_THE_BANDIT_CID         @ 0x09e5ab4c
	.hword GEMINI_ELF_CID                        @ 0x09e5ab4e
	.hword VORSE_RAIDER_CID                      @ 0x09e5ab50
	.hword SUMMONED_SKULL_CID                    @ 0x09e5ab52
	.hword CYBER_TECH_ALLIGATOR_CID              @ 0x09e5ab54
	.hword WITCH_OF_THE_BLACK_FOREST_CID         @ 0x09e5ab56
	.hword SANGAN_CID                            @ 0x09e5ab58
	.incbin "roms/2343.gba", 0x1E5AB5A, 0x2
duel_field_ai_state_callback_table:
    .word dispatch_equip_activation_ai_by_phase+1
    .word dispatch_equip_activation_by_field_state+1
    .word run_equip_activation_state_machine_p1+1
    .word dispatch_equip_activation_phase_by_state+1
    .word try_execute_toon_world_equip_placement+1
    .word run_equip_activation_state_machine_p1+1
    .word dispatch_equip_activation_phase_by_state+1
    .word run_equip_activation_state_machine_p2+1
    .word eval_field_spell_equip_activation_candidate+1
duel_field_ai_state_callback_table_end:
    .word 0
@ 决斗操作菜单阶段回调；阶段4与7为空。
.global duel_action_menu_phase_handlers
duel_action_menu_phase_handlers:
    .word init_duel_action_menu_vram+1
    .word tick_duel_action_menu_open_step+1
    .word tick_duel_action_menu_input_step+1
    .word tick_duel_action_menu_close_step+1
    .word 0
    .word tick_duel_action_menu_close_step+1
    .word run_duel_action_menu_card_info_transition+1
    .word 0
.global card_display_scene_phase_handlers
card_display_scene_phase_handlers:
    .word init_card_display_frame_by_mode+1
    .word animate_card_display_frame_open+1
    .word tick_card_list_display_master+1
    .word animate_card_display_frame_close+1
    .word 0
.global field_background_transition_handlers
field_background_transition_handlers:
    .word init_field_background_window_regs+1
    .word tick_field_background_window_transition+1
    .word reset_field_background_window_regs+1
    .word 0
.global zone_card_list_display_step_table
zone_card_list_display_step_table:
    .word tick_zone_detail_render_step+1
    .word tick_zone_detail_panel_by_anim_state+1
    .word invert_zone_tick_result+1
    .word tick_zone_field_info_panel+1
    .word 0
.global zone_card_list_compare_callbacks
zone_card_list_compare_callbacks:
    .word compare_zone_slot_visibility_pair+1
    .word compare_zone_slot_stat_with_type_alt+1
    .word compare_zone_slot_card_stat_pair+1
    .word compare_zone_slot_card_stat_pair_alt+1
    .word compare_zone_list_card_categories+1
    .word compare_zone_list_card_attributes+1
    .word compare_zone_list_card_races+1
    .word 0

@ 卡包卡牌列表 + 信息表（ROM偏移 0x1E5ABFC - 0x1E5E617）
@ 45 个 pack 共 3515 条卡牌条目 + 51 条 pack 信息记录，共 0x3A1C 字节
	.include "data/pack-card-lists.s"

@ 后 16MB 中间段前部：ROM偏移 0x1E5E618 - 0x1E5ECD3（卡包信息表后，主菜单数据前）
@ Carve D-F (Seg-9): standard/expert/puzzle_challenge_record_array
.global pack_exchange_get_pack_text_ptr
pack_exchange_get_pack_text_ptr:
    .word  pack_exchange_get_pack_text    @ 09e5e618 c095e409  Pointer to the existing9-byte ASCII option string; preserve old READ/PARAM refs and add explicit DATA linkage.
.global pack_exchange_password_text_ptr
pack_exchange_password_text_ptr:
    .word  pack_exchange_password_text    @ 09e5e61c cc95e409  Pointer to the existing9-byte ASCII option string; preserve old READ/PARAM refs and add explicit DATA linkage.
standard_challenge_record_array:                    @ 0x09e5e620: 41 challenge records (stride 0xc)
	.incbin "roms/2343.gba", 0x1E5E620, 0x1EC       @ 41 x 12B = 0x1EC
expert_challenge_record_array:                      @ 0x09e5e80c: 35 challenge records
	.incbin "roms/2343.gba", 0x1E5E80C, 0x1A4       @ 35 x 12B = 0x1A4
.global survival_page_slide_y_positions
survival_page_slide_y_positions:
    .hword 160, 152, 137, 115, 85, 62, 47, 40
.global survival_icon_scroll_steps
survival_icon_scroll_steps:
    .hword 1, 2, 3, 4, 6, 8
puzzle_challenge_record_array:                      @ 0x09e5e9cc: 50 Theme Duel records; existing legacy label kept
	.incbin "roms/2343.gba", 0x1E5E9CC, 0x258       @ 50 x 12B = 0x258
	.incbin "roms/2343.gba", 0x1E5EC24, 0xB0        @ unchanged remainder through 0x1E5ECD4

@ 主菜单 page table + sub-row 数组（ROM偏移 0x1E5ECD4 - 0x1E5EE13, 0x140 字节）
@ 6 子页 + sub-rows 结构化数据
	.include "data/main-menu.s"

@ 菜单滚动窗口的列偏移表，8 个 u32（ROM 偏移 0x1E5EE14）
.global menu_row_window_column_offsets
menu_row_window_column_offsets:
    .word 0, 1, 3, 6, 10, 15, 21, 28

@ 主菜单滚动表之后至禁卡表之前的原始数据
lang_select_cursor_positions:
    .word 0x00170002, 0x00170051, 0x001700a0
    .word 0x00500002, 0x00500051, 0x005000a0
lang_select_navigation_table:
    .word 3, 3, 2, 1
    .word 4, 4, 0, 2
    .word 5, 5, 1, 0
    .word 0, 0, 5, 4
    .word 1, 1, 3, 5
    .word 2, 2, 4, 3
your_status_rank_text_ids:
    .hword 0x0dac, 0x0dad, 0x0dae, 0x0daf, 0x0db2, 0x0db3
    .hword 0x0db4, 0x0db7, 0x0db8, 0x0dbb, 0x0dbc, 0x0dc0
your_status_row_obj_tile_offsets:
    .hword 4, 4, 0x44, 4, 0x84, 4, 0xc4, 4
    .hword 0xc4, 4, 0x84, 4, 0x44, 4, 4, 4
your_status_cursor_tile_offsets:
    .hword 0xc, 0x10, 0x14, 0x18, 0x1c, 0x18, 0x14, 0x10
sio_type_f0_record:
    .hword 0xf002, 0, 0, 0, 0, 0, 0
sio_type_d0_record:
    .hword 0xd002, 0, 0, 0, 0, 0, 0
sio_type_e0_record:
    .hword 0xe002, 0, 0, 0, 0, 0, 0
    .zero 2
gl_scene_step_callbacks:
    .word init_gl_scene_state + 1
    .word return_one_gl_stub + 1
    .word tick_gl_fade_transition + 1
    .word 0

@ 禁卡表数据 + Banlist Master Table（ROM偏移 0x1E5EF30 - 0x1E5F71B）
@ 8 个 banlist (487 条 × 4B) + master table (10 × 8B = 80 B), 共 0x7EC 字节
	.include "data/banlists.s"

@ 4 张未结构化数据表（master table 后，starter-deck 前; ROM 0x1E5F71C..0x1E5F883, 0x168 B）
@   level_signature_table 280 B + font_jp_dim/base/stride 80 B
	.include "data/post-banlists-tables.s"

@ 40 项初始卡牌、10 项按键和一个尾随零半字（ROM偏移 0x1E5F884 - 0x1E5F8E9）
@ 50 张牌 + 终止符，共 0x66 字节
	.include "data/starter-deck.s"

@ 后 16MB 中间段：ROM偏移 0x1E5F8EA - 0x1E5FA57（初始卡组后，预组前）
	.incbin "roms/2343.gba", 0x1E5F8EA, 0x6
rom_sin_table_q8:
@ 128 项有符号 Q8 正弦值，每项为 16 位。
	.hword 0, 12, 25, 37, 49, 62, 74, 86  @ [0..7]
	.hword 97, 109, 120, 131, 142, 152, 162, 171  @ [8..15]
	.hword 181, 189, 197, 205, 212, 219, 225, 231  @ [16..23]
	.hword 236, 241, 244, 248, 251, 253, 254, 255  @ [24..31]
	.hword 256, 255, 254, 253, 251, 248, 244, 241  @ [32..39]
	.hword 236, 231, 225, 219, 212, 205, 197, 189  @ [40..47]
	.hword 181, 171, 162, 152, 142, 131, 120, 109  @ [48..55]
	.hword 97, 86, 74, 62, 49, 37, 25, 12  @ [56..63]
	.hword 0, -12, -25, -37, -49, -62, -74, -86  @ [64..71]
	.hword -97, -109, -120, -131, -142, -152, -162, -171  @ [72..79]
	.hword -181, -189, -197, -205, -212, -219, -225, -231  @ [80..87]
	.hword -236, -241, -244, -248, -251, -253, -254, -255  @ [88..95]
	.hword -256, -255, -254, -253, -251, -248, -244, -241  @ [96..103]
	.hword -236, -231, -225, -219, -212, -205, -197, -189  @ [104..111]
	.hword -181, -171, -162, -152, -142, -131, -120, -109  @ [112..119]
	.hword -97, -86, -74, -62, -49, -37, -25, -12  @ [120..127]
card_browser_page_handlers:
    .word init_card_browser_context+1
    .word tick_card_browser_display_init+1
    .word tick_card_browser_input_and_info+1
    .word tick_card_browser_fade_out+1
    .word 0
sio_test_hex_digit_tiles:
    .hword 0x0060, 0x0061, 0x0062, 0x0063, 0x0064, 0x0065, 0x0066, 0x0067
    .hword 0x0068, 0x0069, 0x0081, 0x0082, 0x0083, 0x0084, 0x0085, 0x0086
sio_test_page_handlers:
    .word return_sio_test_page_ready+1
    .word init_sio_test_display+1
    .word tick_sio_test_frame+1
    .word tick_sio_test_fade_out+1
    .word 0
user_support_page_handlers:
    .word init_user_support_page+1
    .word tick_user_support_controls+1
    .word tick_user_support_fade_out+1
    .word 0
boot_splash_frame_handlers:
    .word init_boot_splash_display+1
    .word tick_boot_splash_by_region+1
    .word install_post_splash_page_handler+1
    .word 0

@ 预组数据（ROM偏移 0x1E5FA58 - 0x1E5FD83）
@ 包含 6 个预组及其指针表，共 0x32C 字节
	.include "data/struct-decks.s"

@ 后 16MB 剩余部分：ROM偏移 0x1E5FD84 - 0x1E6468D（预组后，对手卡组前）
boot_sequence_step_handlers:
@ 启动步骤处理器：dispatch_boot_sequence_step 以 gPrng+0x204 bits 21:14 为索引，空项结束。
    .word select_save_language_by_region+1
    .word invoke_language_selection_page+1
    .word init_gl_scene_hardware+1
    .word load_title_ex_obj_resource_set_step+1
    .word tick_title_ex_scene_state_machine+1
    .word install_main_menu_or_new_game_handler+1
    .word 0
card_list_bg3_panels:
@ 卡表 BG3 面板：tilemap/tile/调色板指针，起始行、宽、高，首 tile、tile 数，调色板组偏移、调色板数；draw_card_list_bg3_panel 读取。
    .word 0x09e18e14, 0x09e1c294, 0x09e312b4  @ [0]
    .byte 0, 0, 30, 2
    .hword 0x2, 27
    .byte 0, 1, 0, 0
    .word 0x09e18e8c, 0x09e1c5f4, 0x09e312d4  @ [1]
    .byte 0, 0, 30, 2
    .hword 0x2, 27
    .byte 0, 1, 0, 0
    .word 0x09e18f04, 0x09e1c954, 0x09e312f4  @ [2]
    .byte 0, 0, 30, 2
    .hword 0x2, 27
    .byte 0, 1, 0, 0
    .word 0x09e18f7c, 0x09e1ccb4, 0x09e31314  @ [3]
    .byte 0, 2, 30, 3
    .hword 0x1e, 55
    .byte 1, 1, 0, 0
    .word 0x09e19030, 0x09e1d394, 0x09e31334  @ [4]
    .byte 0, 5, 30, 15
    .hword 0x56, 68
    .byte 2, 1, 0, 0
    .word 0x09e193b4, 0x09e1dc14, 0x09e31354  @ [5]
    .byte 0, 5, 30, 15
    .hword 0x56, 68
    .byte 2, 1, 0, 0
    .word 0x09e19738, 0x09e1e494, 0x09e31374  @ [6]
    .byte 0, 5, 30, 15
    .hword 0x56, 68
    .byte 2, 1, 0, 0
    .word 0x09e19abc, 0x09e1ed14, 0x09e31394  @ [7]
    .byte 0, 5, 30, 15
    .hword 0x56, 68
    .byte 2, 1, 0, 0
    .word 0x09e19e40, 0x09e1f594, 0x09e313b4  @ [8]
    .byte 0, 0, 30, 5
    .hword 0x2, 46
    .byte 0, 1, 0, 0
    .word 0x09e19f6c, 0x09e1fb54, 0x09e313d4  @ [9]
    .byte 0, 0, 30, 5
    .hword 0x2, 52
    .byte 0, 1, 0, 0
    .word 0x09e1a098, 0x09e201d4, 0x09e313f4  @ [10]
    .byte 0, 5, 30, 15
    .hword 0x36, 55
    .byte 2, 1, 0, 0
    .word 0x09e1a41c, 0x09e208b4, 0x09e31414  @ [11]
    .byte 0, 5, 30, 15
    .hword 0x36, 56
    .byte 2, 1, 0, 0
    .word 0x09e1a7a0, 0x09e20fb4, 0x09e31434  @ [12]
    .byte 0, 0, 30, 5
    .hword 0x2, 9
    .byte 0, 1, 0, 0
    .word 0x09e1a8cc, 0x09e210d4, 0x09e31454  @ [13]
    .byte 0, 5, 30, 15
    .hword 0x56, 63
    .byte 2, 1, 0, 0
    .word 0x09e1ac50, 0x09e218b4, 0x09e31474  @ [14]
    .byte 0, 5, 30, 15
    .hword 0x56, 63
    .byte 2, 1, 0, 0
    .word 0x09e1afd4, 0x09e22094, 0x09e31494  @ [15]
    .byte 0, 5, 30, 15
    .hword 0x56, 63
    .byte 2, 1, 0, 0
    .word 0x09e1b358, 0x09e22874, 0x09e314b4  @ [16]
    .byte 0, 0, 30, 5
    .hword 0x2, 47
    .byte 0, 1, 0, 0
    .word 0x09e1b484, 0x09e22e54, 0x09e314d4  @ [17]
    .byte 0, 5, 30, 15
    .hword 0x32, 49
    .byte 2, 1, 0, 0
    .word 0x09e1b808, 0x09e23474, 0x09e314f4  @ [18]
    .byte 0, 5, 30, 15
    .hword 0x32, 49
    .byte 2, 1, 0, 0
    .word 0x09e1bb8c, 0x09e23a94, 0x09e31514  @ [19]
    .byte 0, 5, 30, 15
    .hword 0x32, 49
    .byte 2, 1, 0, 0
    .word 0x09e1bf10, 0x09e240b4, 0x09e31534  @ [20]
    .byte 0, 5, 30, 15
    .hword 0x32, 49
    .byte 2, 1, 0, 0
@ 卡表文字区间 (列, 行) 位置表：每表 6 项对应 card_list_text_tile_ranges 0..5；draw_card_list_text_tilemap 按模式选表，行 0..3 项亦供 redraw_card_list_entry_rows / render_card_list_row_sprites_oam。
card_list_text_xy_mode0:
    .hword 4, 6, 4, 9, 4, 12, 4, 15  @ 区间 0..3（列表行）
    .hword 12, 0, 0, 0  @ 区间 4、5；模式 0
card_list_text_xy_mode1_timer:
    .hword 4, 6, 4, 9, 4, 12, 4, 15  @ 区间 0..3（列表行）
    .hword 12, 0, 1, 3  @ 区间 4、5；模式 1 且 gCardListState+0x16 bit5（卡组计时）
card_list_text_xy_mode2:
    .hword 4, 6, 4, 9, 4, 12, 4, 15  @ 区间 0..3（列表行）
    .hword 6, 1, 0, 0  @ 区间 4、5；模式 2
card_list_text_xy_mode3:
    .hword 4, 6, 4, 9, 4, 12, 4, 15  @ 区间 0..3（列表行）
    .hword 12, 0, 3, 3  @ 区间 4、5；模式 3，以及模式 1 无计时位
card_list_text_tile_ranges:
@ 卡表文字图块区间：(BG 字符块 2 起始 tile, tile 数)；card_list_screen_init 用第 4 项刷新标题。
    .hword 0x258, 0x2a, 0x282, 0x2a, 0x2ac, 0x2a, 0x2d6, 0x2a
    .hword 0x230, 0x28, 0x06e, 0x32
@ 卡表精灵位置表 (X, Y) 半字对与分类计数隐藏标志；均由 asm/22 Seg-4 函数读取。
card_list_section_count_xy:
    .hword 20, 150, 76, 150, 132, 150, 188, 150  @ 区段 0..3 张数位置，模式 0 与模式 3（draw_card_list_section_count_sprites）
card_list_section_count_xy_mode1:
    .hword 0, 0, 25, 150, 183, 150, 0, 0  @ 模式 1：区段 0/3 不画
card_list_section_count_xy_mode2:
    .hword 0, 0, 20, 150, 76, 150, 132, 150  @ 模式 2：区段 0 不画
card_list_mode3_marker_xy:
    .hword 505, 145, 231, 145, 12, 145, 65, 145, 122, 145, 179, 145  @ 模式 3 六个 16x16 标记精灵（X 为 9 位 OAM 坐标，505 即 -7）
card_list_deck_timer_digit_xy:
    .hword 211, 25, 218, 25, 221, 25, 228, 25  @ 计时器 分、分隔符、秒十位、秒个位（render_deck_timer_digits_oam）
card_list_category_count_xy:
    .hword 11, 41, 35, 41, 59, 41, 79, 41, 198, 41  @ 分类 0..4
    .hword 222, 41, 109, 41, 144, 41, 175, 41  @ 分类 5..8（draw_card_list_category_count_sprites）
card_list_category_count_hidden_flags:
    .hword 0, 0, 0, 0, 0, 0, 0, 0, 0  @ 区段 0：非 0 且非模式 3 时以 tile 0x34f 代替计数
    .hword 0, 0, 0, 1, 0, 0, 0, 0, 0  @ 区段 1：非 0 且非模式 3 时以 tile 0x34f 代替计数
    .hword 0, 0, 0, 1, 0, 0, 0, 0, 0  @ 区段 2：非 0 且非模式 3 时以 tile 0x34f 代替计数
    .hword 1, 1, 1, 0, 1, 1, 0, 0, 0  @ 区段 3：非 0 且非模式 3 时以 tile 0x34f 代替计数
@ 卡表光标坐标 (X, Y)，由 render_card_list_frame_tail 按页与模式选取。
card_list_page0_cursor_xy:
    .hword 12, 8, 36, 8, 60, 8, 84, 8                 @ 第 0 页，模式 0/2，索引 gCardListState+8
card_list_page1_cursor_xy:
    .hword 18, 28, 56, 28, 96, 28, 178, 28            @ 第 1 页，索引 gCardListState+0xa
card_list_page3_cursor_xy:
    .hword 132, 28, 150, 28, 166, 28, 182, 28         @ 第 3 页，索引 gCardListState+0x12
    .hword 198, 28, 214, 28, 230, 28
card_list_page0_cursor_xy_mode1:
    .hword 12, 10, 42, 10, 78, 10                     @ 第 0 页，模式 1
card_list_page0_cursor_xy_mode3:
    .hword 12, 10, 36, 10, 60, 10, 84, 10             @ 第 0 页，模式 3
card_list_banlist_title_colors:
@ 禁卡表模式（模式 3）标题前景色：按区段 gCardListState+4 取低字节，与 0x100 相或作为字形样式；render_game_text_centered_label 读取。
    .hword 13, 10, 14, 12
card_list_bg_palette_9:
@ 卡表 BG 调色板 9：8 个饱和色与 8 个浅色。
    .hword 0x0000, 0x7c00, 0x001f, 0x7c1f, 0x03e0, 0x7fe0, 0x03ff, 0x7fff
    .hword 0x0000, 0x7ef7, 0x5eff, 0x7eff, 0x5ff7, 0x7ff7, 0x5fff, 0x5ef7
@ 卡表光标精灵部件表：每部件 8 B = tile 列 (u8)、tile 行 (u8)、dX、dY (s16)、OAM 形状/尺寸位 (u16)；
@ draw_card_list_cursor_sprites 以 tile 0x39c + 行*32 + 列、调色板 10 绘制。
card_list_cursor_parts_0:  @ 0x09e60154 光标 0/12，4 个部件
    .byte 0, 0
    .hword 0, 0, 0x0040
    .byte 0, 3
    .hword 0, 16, 0x4000
    .byte 2, 0
    .hword 14, 0, 0x0040
    .byte 2, 3
    .hword 14, 16, 0x4000
card_list_cursor_parts_1:  @ 0x09e60174 光标 1，8 个部件
    .byte 0, 0
    .hword 0, 0, 0x0040
    .byte 0, 3
    .hword 0, 16, 0x4000
    .byte 2, 0
    .hword 44, 0, 0x0040
    .byte 2, 3
    .hword 44, 16, 0x4000
    .byte 1, 0
    .hword 16, 0, 0x4000
    .byte 1, 3
    .hword 16, 16, 0x4000
    .byte 1, 0
    .hword 32, 0, 0x4000
    .byte 1, 3
    .hword 32, 16, 0x4000
card_list_cursor_parts_2:  @ 0x09e601b4 光标 2，6 个部件
    .byte 0, 0
    .hword 0, 0, 0x0040
    .byte 0, 3
    .hword 0, 16, 0x4000
    .byte 2, 0
    .hword 24, 0, 0x0040
    .byte 2, 3
    .hword 24, 16, 0x4000
    .byte 1, 0
    .hword 16, 0, 0x0000
    .byte 1, 3
    .hword 16, 16, 0x0000
card_list_cursor_parts_3:  @ 0x09e601e4 光标 3，6 个部件
    .byte 0, 0
    .hword 0, 0, 0x0040
    .byte 0, 3
    .hword 0, 14, 0x4000
    .byte 2, 0
    .hword 20, 0, 0x0040
    .byte 2, 3
    .hword 20, 14, 0x4000
    .byte 1, 0
    .hword 16, 0, 0x0000
    .byte 1, 3
    .hword 16, 14, 0x0000
card_list_cursor_parts_4:  @ 0x09e60214 光标 4/6，6 个部件
    .byte 0, 0
    .hword 0, 0, 0x0040
    .byte 0, 2
    .hword 0, 10, 0x0040
    .byte 2, 0
    .hword 20, 0, 0x0040
    .byte 2, 2
    .hword 20, 10, 0x0040
    .byte 1, 0
    .hword 16, 0, 0x0000
    .byte 1, 3
    .hword 16, 18, 0x0000
card_list_cursor_parts_5:  @ 0x09e60244 光标 5，6 个部件
    .byte 0, 0
    .hword 0, 0, 0x0040
    .byte 0, 2
    .hword 0, 10, 0x0040
    .byte 2, 0
    .hword 32, 0, 0x0040
    .byte 2, 2
    .hword 32, 10, 0x0040
    .byte 1, 0
    .hword 16, 0, 0x4000
    .byte 1, 3
    .hword 16, 18, 0x4000
card_list_cursor_parts_7:  @ 0x09e60274 光标 7，6 个部件
    .byte 0, 0
    .hword 0, 0, 0x0040
    .byte 0, 2
    .hword 0, 13, 0x0040
    .byte 2, 0
    .hword 32, 0, 0x0040
    .byte 2, 2
    .hword 32, 13, 0x0040
    .byte 1, 0
    .hword 16, 0, 0x4000
    .byte 1, 3
    .hword 16, 21, 0x4000
card_list_cursor_parts_8:  @ 0x09e602a4 光标 8，8 个部件
    .byte 0, 0
    .hword 0, 0, 0x0040
    .byte 0, 2
    .hword 0, 13, 0x0040
    .byte 2, 0
    .hword 36, 0, 0x0040
    .byte 2, 2
    .hword 36, 13, 0x0040
    .byte 1, 0
    .hword 16, 0, 0x4000
    .byte 1, 0
    .hword 32, 0, 0x0000
    .byte 1, 3
    .hword 16, 21, 0x4000
    .byte 1, 3
    .hword 32, 21, 0x0000
card_list_cursor_parts_9:  @ 0x09e602e4 光标 9，18 个部件
    .byte 0, 0
    .hword 0, 0, 0x0040
    .byte 0, 2
    .hword 0, 13, 0x0040
    .byte 2, 0
    .hword 120, 0, 0x0040
    .byte 2, 2
    .hword 120, 13, 0x0040
    .byte 1, 0
    .hword 16, 0, 0x4000
    .byte 1, 0
    .hword 32, 0, 0x4000
    .byte 1, 0
    .hword 48, 0, 0x4000
    .byte 1, 0
    .hword 64, 0, 0x4000
    .byte 1, 0
    .hword 80, 0, 0x4000
    .byte 1, 0
    .hword 96, 0, 0x4000
    .byte 1, 0
    .hword 112, 0, 0x0000
    .byte 1, 3
    .hword 16, 21, 0x4000
    .byte 1, 3
    .hword 32, 21, 0x4000
    .byte 1, 3
    .hword 48, 21, 0x4000
    .byte 1, 3
    .hword 64, 21, 0x4000
    .byte 1, 3
    .hword 80, 21, 0x4000
    .byte 1, 3
    .hword 96, 21, 0x4000
    .byte 1, 3
    .hword 112, 21, 0x0000
card_list_cursor_parts_10:  @ 0x09e60374 光标 10，1 个部件
    .byte 0, 0
    .hword 0, 0, 0x0080
card_list_cursor_parts_11:  @ 0x09e6037c 光标 11，28 个部件
    .byte 0, 0
    .hword 0, 0, 0x8080
    .byte 2, 0
    .hword 224, 0, 0x8080
    .byte 1, 0
    .hword 16, 0, 0x4000
    .byte 1, 0
    .hword 32, 0, 0x4000
    .byte 1, 0
    .hword 48, 0, 0x4000
    .byte 1, 0
    .hword 64, 0, 0x4000
    .byte 1, 0
    .hword 80, 0, 0x4000
    .byte 1, 0
    .hword 96, 0, 0x4000
    .byte 1, 0
    .hword 112, 0, 0x4000
    .byte 1, 0
    .hword 128, 0, 0x4000
    .byte 1, 0
    .hword 144, 0, 0x4000
    .byte 1, 0
    .hword 160, 0, 0x4000
    .byte 1, 0
    .hword 176, 0, 0x4000
    .byte 1, 0
    .hword 192, 0, 0x4000
    .byte 1, 0
    .hword 208, 0, 0x4000
    .byte 1, 3
    .hword 16, 24, 0x4000
    .byte 1, 3
    .hword 32, 24, 0x4000
    .byte 1, 3
    .hword 48, 24, 0x4000
    .byte 1, 3
    .hword 64, 24, 0x4000
    .byte 1, 3
    .hword 80, 24, 0x4000
    .byte 1, 3
    .hword 96, 24, 0x4000
    .byte 1, 3
    .hword 112, 24, 0x4000
    .byte 1, 3
    .hword 128, 24, 0x4000
    .byte 1, 3
    .hword 144, 24, 0x4000
    .byte 1, 3
    .hword 160, 24, 0x4000
    .byte 1, 3
    .hword 176, 24, 0x4000
    .byte 1, 3
    .hword 192, 24, 0x4000
    .byte 1, 3
    .hword 208, 24, 0x4000
card_list_cursor_parts_13:  @ 0x09e6045c 光标 13，6 个部件
    .byte 0, 0
    .hword 0, 0, 0x0040
    .byte 0, 3
    .hword 0, 16, 0x4000
    .byte 2, 0
    .hword 20, 0, 0x0040
    .byte 2, 3
    .hword 20, 16, 0x4000
    .byte 1, 0
    .hword 16, 0, 0x0000
    .byte 1, 3
    .hword 16, 16, 0x0000
@ 卡表光标精灵记录 14 条 x 12 B：tile 块号、dX、dY、部件数 (s16)，部件表指针；位置为 gCardListState+0x34/+0x36 + n*4
card_list_cursor_sprite_groups:  @ 0x09e6048c
    .hword 0, -15, -12, 4
    .word card_list_cursor_parts_0  @ 光标 0
    .hword 1, -30, -12, 8
    .word card_list_cursor_parts_1  @ 光标 1
    .hword 1, -20, -12, 6
    .word card_list_cursor_parts_2  @ 光标 2
    .hword 0, -18, -11, 6
    .word card_list_cursor_parts_3  @ 光标 3
    .hword 0, -18, -13, 6
    .word card_list_cursor_parts_4  @ 光标 4
    .hword 0, -24, -13, 6
    .word card_list_cursor_parts_5  @ 光标 5
    .hword 0, -18, -13, 6
    .word card_list_cursor_parts_4  @ 光标 6
    .hword 0, -24, -15, 6
    .word card_list_cursor_parts_7  @ 光标 7
    .hword 0, -26, -15, 8
    .word card_list_cursor_parts_8  @ 光标 8
    .hword 0, -68, -15, 18
    .word card_list_cursor_parts_9  @ 光标 9
    .hword 0, -16, -16, 1
    .word card_list_cursor_parts_10  @ 光标 10
    .hword 0, -120, -16, 28
    .word card_list_cursor_parts_11  @ 光标 11
    .hword 0, -15, -12, 4
    .word card_list_cursor_parts_0  @ 光标 12
    .hword 0, -18, -12, 6
    .word card_list_cursor_parts_13  @ 光标 13
card_list_menu_items_lang0:  @ 0x09e60534 gSettings 语言 0 的菜单条目 ID（9 项）
    .hword 0, 1, 2, 3, 4, 5, 6, 7, 8
card_list_menu_items_other_lang:  @ 0x09e60546 其它语言的菜单条目 ID（8 项，无 7）
    .hword 0, 1, 2, 3, 4, 5, 6, 8
    .hword 0  @ 对齐
@ 菜单条目表 2 条 x 8 B（u32 条目数、条目 ID 半字数组指针），按 gCardListView+0x22（语言非 0 为 1）选取
card_list_menu_item_lists:  @ 0x09e60558
    .word 9, card_list_menu_items_lang0
    .word 8, card_list_menu_items_other_lang
@ 卡表行光标精灵部件表（格式同 card_list_cursor_parts_*：tile 列 (u8)、tile 行 (u8)、dX、dY (s16)、OAM 形状/尺寸位 (u16)）；
@ draw_card_list_row_cursor_sprites 以 OBJ tile 0x354 + 行*32 + 列、调色板 11 绘制
card_list_row_cursor_parts_0:  @ 0x09e60568 组 0，8 个部件
    .byte 0, 0
    .hword -4, 0, 0x8000
    .byte 1, 0
    .hword 0, 0, 0x4080
    .byte 1, 0
    .hword 32, 0, 0x4080
    .byte 1, 0
    .hword 64, 0, 0x4080
    .byte 1, 0
    .hword 96, 0, 0x4080
    .byte 1, 0
    .hword 128, 0, 0x4080
    .byte 1, 0
    .hword 160, 0, 0x8000
    .byte 2, 0
    .hword 165, 0, 0x4080
card_list_row_cursor_parts_1:  @ 0x09e605a8 组 1，8 个部件
    .byte 6, 0
    .hword -4, 0, 0x8000
    .byte 7, 0
    .hword 0, 0, 0x4080
    .byte 7, 0
    .hword 32, 0, 0x4080
    .byte 7, 0
    .hword 64, 0, 0x4080
    .byte 7, 0
    .hword 96, 0, 0x4080
    .byte 7, 0
    .hword 128, 0, 0x4080
    .byte 7, 0
    .hword 160, 0, 0x8000
    .byte 8, 0
    .hword 165, 0, 0x4080
@ 卡表行光标精灵组 2 条 x 12 B：块号、dX、dY、部件数 (s16)，部件表指针；位置为 X 120、Y 行*16 + 24（种类 0）或 25
card_list_row_cursor_sprite_groups:  @ 0x09e605e8
    .hword 0, -97, -8, 8
    .word card_list_row_cursor_parts_0  @ 组 0
    .hword 0, -97, -8, 8
    .word card_list_row_cursor_parts_1  @ 组 1
@ 列表种类 0..6 的图形记录 7 条 x 32 B：+0 行底 tile、+4 BG 调色板 10、+8 行光标 tile、+0xc 行光标调色板、
@ +0x10 4bpp BG 资源包（BG3 屏幕块 31）、+0x14 8bpp BG 资源包（BG2 屏幕块 30）、+0x18/+0x1a 两包的字符槽、
@ +0x1c/+0x1e BG2HOFS/BG2VOFS 取负；init_card_list_picker_bg_and_text 等按 gCardListState+0x18 取用
card_list_kind_gfx_sets:  @ 0x09e60600
    .word card_list_row_bg_tiles_menu, card_list_bg_palette_menu  @ 种类 0
    .word card_list_row_cursor_tiles_menu, card_list_row_cursor_palette
    .word 0x09e317b4, 0x09e363bc  @ 4bpp / 8bpp BG 资源包
    .hword 2, 128, 171, 124
    .word card_list_row_bg_tiles_list, card_list_bg_palette_list  @ 种类 1
    .word card_list_row_cursor_tiles_list, card_list_row_cursor_palette_list
    .word 0x09e32bec, 0x09e36e74  @ 4bpp / 8bpp BG 资源包
    .hword 2, 128, 188, 109
    .word card_list_row_bg_tiles_list, card_list_bg_palette_list  @ 种类 2
    .word card_list_row_cursor_tiles_list, card_list_row_cursor_palette_list
    .word 0x09e32bec, 0x09e37690  @ 4bpp / 8bpp BG 资源包
    .hword 2, 128, 182, 114
    .word card_list_row_bg_tiles_list, card_list_bg_palette_list  @ 种类 3
    .word card_list_row_cursor_tiles_list, card_list_row_cursor_palette_list
    .word 0x09e32bec, 0x09e37ea0  @ 4bpp / 8bpp BG 资源包
    .hword 2, 128, 183, 122
    .word card_list_row_bg_tiles_list, card_list_bg_palette_list  @ 种类 4
    .word card_list_row_cursor_tiles_list, card_list_row_cursor_palette_list
    .word 0x09e32bec, 0x09e37690  @ 4bpp / 8bpp BG 资源包
    .hword 2, 128, 182, 114
    .word card_list_row_bg_tiles_list, card_list_bg_palette_list  @ 种类 5
    .word card_list_row_cursor_tiles_list, card_list_row_cursor_palette_list
    .word 0x09e34344, 0x09e3859c  @ 4bpp / 8bpp BG 资源包
    .hword 2, 192, 192, 109
    .word card_list_row_bg_tiles_list, card_list_bg_palette_list  @ 种类 6
    .word card_list_row_cursor_tiles_list, card_list_row_cursor_palette_list
    .word 0x09e34344, 0x09e3859c  @ 4bpp / 8bpp BG 资源包
    .hword 2, 192, 192, 109
@ 卡表消息框选项文字 game string ID（draw_card_list_message_frame 按记录 +0 种类取用）
card_list_message_row_label_strs:  @ 0x09e606e0 种类 3 的三行行名：Card Name / Type/Attribute / Effect Type Icon
    .hword 0x6b7, 0x6b8, 0x6b9
card_list_message_yes_no_strs:  @ 0x09e606e6 种类 1：YES / NO
    .hword 0x6ba, 0x6bb
card_list_message_name_mode_strs:  @ 0x09e606ea 种类 2（卡名显示方式）：NORMAL / Kana
    .hword 0x6bc, 0x6bd
card_list_message_on_off_strs:  @ 0x09e606ee 种类 3 每行两列：ON / OFF
    .hword 0x6be, 0x6bf
    .hword 0  @ 对齐填充
@ 卡表消息框记录 26 条 x 16 B（下标 = 消息框号，gCardListView+0x38）：
@ +0 种类 (s16: 0 仅文字, 1 是/否, 2 卡名显示方式, 3 三行开/关, 4 数字 0..9)、+2 自动关闭帧数 (s16, 0 不关闭)、
@ +4 宽、+5 高 (u8, tile)、+6/+8 文字 X/Y (s16, 像素)、+0xa/+0xc 文字区宽/高 (s16, 像素)、+0xe 正文 game string ID (s16, 0 = 用卡名)
@ gSettings 位 2:0 为 0（日语）用 _ja 表，其余语言用 _intl 表
card_list_message_frames_ja:  @ 0x09e606f4
    .hword 0, 0
    .byte 20, 5
    .hword 12, 2, 146, 38, 0x6a6  @ 消息框 0x00
    .hword 0, 0
    .byte 24, 7
    .hword 10, 4, 182, 50, 0x6a7  @ 消息框 0x01
    .hword 0, 0
    .byte 18, 4
    .hword 10, 4, 134, 26, 0x6a8  @ 消息框 0x02
    .hword 0, 0
    .byte 18, 4
    .hword 10, 4, 134, 26, 0x6a9  @ 消息框 0x03
    .hword 0, 0
    .byte 23, 4
    .hword 12, 4, 170, 26, 0x6aa  @ 消息框 0x04
    .hword 0, 0
    .byte 21, 4
    .hword 10, 4, 158, 26, 0x6ab  @ 消息框 0x05
    .hword 1, 0
    .byte 23, 7
    .hword 12, 2, 170, 54, 0x6ac  @ 消息框 0x06
    .hword 1, 0
    .byte 18, 7
    .hword 10, 2, 134, 54, 0x6ad  @ 消息框 0x07
    .hword 1, 0
    .byte 20, 7
    .hword 12, 2, 146, 54, 0x6ae  @ 消息框 0x08
    .hword 1, 0
    .byte 21, 7
    .hword 10, 2, 158, 54, 0x6b0  @ 消息框 0x09
    .hword 1, 0
    .byte 23, 7
    .hword 12, 2, 170, 54, 0x6b1  @ 消息框 0x0a
    .hword 1, 0
    .byte 21, 10
    .hword 10, 2, 158, 78, 0x6b2  @ 消息框 0x0b
    .hword 0, 0
    .byte 21, 5
    .hword 10, 2, 158, 38, 0x6b3  @ 消息框 0x0c
    .hword 2, 0
    .byte 18, 7
    .hword 10, 2, 134, 54, 0x6b4  @ 消息框 0x0d
    .hword 3, 0
    .byte 25, 10
    .hword 6, 2, 194, 78, 0x6b5  @ 消息框 0x0e
    .hword 4, 0
    .byte 27, 6
    .hword 3, 2, 210, 46, 0x000  @ 消息框 0x0f
    .hword 1, 0
    .byte 21, 8
    .hword 10, 2, 158, 62, 0x6c4  @ 消息框 0x10
    .hword 0, 0
    .byte 20, 5
    .hword 12, 2, 146, 38, 0x6c5  @ 消息框 0x11
    .hword 0, 900
    .byte 20, 5
    .hword 12, 2, 146, 38, 0x6c6  @ 消息框 0x12
    .hword 1, 0
    .byte 17, 8
    .hword 12, 2, 122, 62, 0x6cf  @ 消息框 0x13
    .hword 1, 0
    .byte 17, 8
    .hword 12, 2, 122, 62, 0x6d1  @ 消息框 0x14
    .hword 1, 0
    .byte 17, 8
    .hword 12, 2, 122, 62, 0x6d2  @ 消息框 0x15
    .hword 1, 0
    .byte 20, 8
    .hword 12, 2, 146, 62, 0x6d3  @ 消息框 0x16
    .hword 0, 0
    .byte 20, 4
    .hword 12, 4, 146, 26, 0x6d4  @ 消息框 0x17
    .hword 0, 0
    .byte 21, 5
    .hword 10, 2, 158, 38, 0x6d5  @ 消息框 0x18
    .hword 1, 0
    .byte 24, 10
    .hword 10, 2, 182, 78, 0x6d7  @ 消息框 0x19
card_list_message_frames_intl:  @ 0x09e60894
    .hword 0, 0
    .byte 23, 5
    .hword 12, 2, 170, 38, 0x6a6  @ 消息框 0x00
    .hword 0, 0
    .byte 26, 10
    .hword 2, 4, 206, 74, 0x6a7  @ 消息框 0x01
    .hword 0, 0
    .byte 20, 4
    .hword 12, 4, 146, 26, 0x6a8  @ 消息框 0x02
    .hword 0, 0
    .byte 23, 4
    .hword 12, 4, 170, 26, 0x6a9  @ 消息框 0x03
    .hword 0, 0
    .byte 24, 4
    .hword 10, 4, 182, 26, 0x6aa  @ 消息框 0x04
    .hword 0, 0
    .byte 24, 4
    .hword 10, 4, 182, 26, 0x6ab  @ 消息框 0x05
    .hword 1, 0
    .byte 18, 7
    .hword 10, 2, 134, 54, 0x6ac  @ 消息框 0x06
    .hword 1, 0
    .byte 18, 7
    .hword 10, 2, 134, 54, 0x6ad  @ 消息框 0x07
    .hword 1, 0
    .byte 18, 7
    .hword 10, 2, 134, 54, 0x6ae  @ 消息框 0x08
    .hword 1, 0
    .byte 18, 7
    .hword 10, 2, 134, 54, 0x6b0  @ 消息框 0x09
    .hword 1, 0
    .byte 18, 7
    .hword 10, 2, 134, 54, 0x6b1  @ 消息框 0x0a
    .hword 1, 0
    .byte 24, 10
    .hword 10, 2, 182, 78, 0x6b2  @ 消息框 0x0b
    .hword 0, 0
    .byte 24, 7
    .hword 10, 4, 182, 50, 0x6b3  @ 消息框 0x0c
    .hword 2, 0
    .byte 18, 7
    .hword 10, 2, 134, 54, 0x6b4  @ 消息框 0x0d
    .hword 3, 0
    .byte 27, 10
    .hword 0, 2, 216, 78, 0x6b5  @ 消息框 0x0e
    .hword 4, 0
    .byte 27, 6
    .hword 3, 2, 210, 46, 0x000  @ 消息框 0x0f
    .hword 1, 0
    .byte 21, 8
    .hword 10, 2, 158, 62, 0x6c4  @ 消息框 0x10
    .hword 0, 0
    .byte 25, 7
    .hword 6, 4, 194, 50, 0x6c5  @ 消息框 0x11
    .hword 0, 900
    .byte 20, 5
    .hword 12, 2, 146, 38, 0x6c6  @ 消息框 0x12
    .hword 1, 0
    .byte 25, 8
    .hword 6, 2, 194, 62, 0x6cf  @ 消息框 0x13
    .hword 1, 0
    .byte 25, 8
    .hword 6, 2, 194, 62, 0x6d1  @ 消息框 0x14
    .hword 1, 0
    .byte 25, 8
    .hword 6, 2, 194, 62, 0x6d2  @ 消息框 0x15
    .hword 1, 0
    .byte 25, 10
    .hword 6, 2, 194, 78, 0x6d3  @ 消息框 0x16
    .hword 0, 0
    .byte 21, 4
    .hword 10, 4, 158, 26, 0x6d4  @ 消息框 0x17
    .hword 0, 0
    .byte 21, 5
    .hword 10, 2, 158, 38, 0x6d5  @ 消息框 0x18
    .hword 1, 0
    .byte 26, 12
    .hword 2, 2, 206, 92, 0x6d7  @ 消息框 0x19
@ 每种语言（gSettings 位 2:0 = 0..5）一组 (dX, dY) s16：draw_card_list_message_frame 以标志 1 重绘高亮名称时相对文字起点的偏移
card_list_message_card_name_offsets:  @ 0x09e60a34 卡名（卡号 > 0 时引号内的 %s）
    .hword 0, 0, 0, 12, 0, 12, 0, 12, 0, 12, 0, 12
card_list_message_banlist_name_offsets:  @ 0x09e60a4c 消息框 0x18 的自定义禁卡表名
    .hword 0, 0, 0, 12, 0, 12, 0, 24, 0, 12, 0, 12
@ 卡表页面步骤函数表：enter_forb_ltd_lists_page 取 gPrng+0x204 位 13:6 为步骤号调用对应 Thumb 函数，
@ 函数返回非 0 时清子步骤位；空项令页面结束（enter_forb_ltd_lists_page 返回 1）
forb_ltd_lists_page_step_fns:  @ 0x09e60a64
    .word init_card_list_scene_state+1  @ 步骤 0：初始化卡表状态（模式 3）
    .word tick_forb_ltd_lists_card_list_scene+1  @ 步骤 1：禁卡表卡表逐帧；出口码选步骤 2/3/6
    .word finish_card_list_page_and_save_options+1  @ 步骤 2：保存选项并结束（置步骤 9）
    .word init_banlist_picker_display+1  @ 步骤 3：禁卡表选择列表显示初始化（种类 6 或 5）
    .word tick_banlist_picker_frame+1  @ 步骤 4：禁卡表选择列表逐帧；关闭后回步骤 0
    .word return_one_forb_ltd_lists_step5_stub+1  @ 步骤 5：返回 1 桩（无步骤选中 5）
    .word clear_banlist_pass_input_buffer+1  @ 步骤 6：清密码输入禁卡表块（gSharedMenuWorkBuffer 0x204 B）
    .word tick_banlist_pass_input_frame+1  @ 步骤 7：密码输入逐帧；确认后开保存选择列表（种类 5）
    .word return_one_forb_ltd_lists_step8_stub+1  @ 步骤 8：返回 1 桩（无步骤选中 8）
    .word 0  @ 步骤 9：页面结束（空项，返回 1）
@ Deck Edit 页面步骤函数表：enter_deck_edit_page 取 gPrng+0x204 位 13:6 为步骤号调用对应 Thumb 函数；
@ 各组 init/逐帧/返回 1 桩三项（步骤 0..2 / 3..5 / 6..8 / 9..11），步骤 2 置 12（空项）结束页面
deck_edit_page_step_fns:  @ 0x09e60a8c
    .word init_deck_edit_card_list_scene+1  @ 步骤 0：初始化卡组卡表（模式 0）
    .word tick_deck_edit_card_list_scene+1  @ 步骤 1：卡组卡表逐帧；出口码 1 开 Deck Menu
    .word finish_deck_edit_page_and_save_deck+1  @ 步骤 2：保存卡组与选项并结束（置步骤 12）
    .word init_deck_menu_picker_display+1  @ 步骤 3：Deck Menu 显示初始化（种类 0）
    .word tick_deck_menu_picker_frame+1  @ 步骤 4：Deck Menu 逐帧；结果 1..4 开配方列表
    .word return_one_deck_edit_step5_stub+1  @ 步骤 5：返回 1 桩（无步骤选中 5）
    .word init_deck_recipe_picker_display+1  @ 步骤 6：配方列表显示初始化（种类 1..4）
    .word tick_deck_recipe_picker_frame+1  @ 步骤 7：配方列表逐帧；START 开内容浏览
    .word return_one_deck_edit_step8_stub+1  @ 步骤 8：返回 1 桩（无步骤选中 8）
    .word init_deck_recipe_contents_view+1  @ 步骤 9：配方内容浏览初始化（模式 2）
    .word tick_deck_recipe_contents_view+1  @ 步骤 10：配方内容浏览逐帧；结束回步骤 6
    .word return_one_deck_edit_step11_stub+1  @ 步骤 11：返回 1 桩（无步骤选中 11）
    .word 0  @ 步骤 12：页面结束（空项，返回 1）
@ 选项格框各格回答值（s16，行优先 row*cols+col；负值格不可选、不画图标），A 键写入 gCardListView+0x44
card_list_option_grid_cell_values:  @ 0x09e60ac0
    @ +0x0：框 0x0，4 列 x 1 行
    .hword 4, 1, 2, 3
    @ +0x8：框 0x1，3 列 x 1 行
    .hword 4, 1, 2
    @ +0xe：框 0x2，2 列 x 1 行
    .hword 4, 3
    @ +0x12：框 0x3，3 列 x 1 行
    .hword 0, 4, 2
    @ +0x18：框 0x4，3 列 x 1 行
    .hword 0, 1, 4
    @ +0x1e：框 0x5，2 列 x 1 行
    .hword 0, 4
    @ +0x22：框 0x6，2 列 x 1 行
    .hword 4, 2
    @ +0x26：框 0x7，2 列 x 1 行
    .hword 1, 4
    @ +0x2a：框 0x8，6 列 x 1 行
    .hword 5, 0, 1, 2, 3, 4
    @ +0x36：框 0x9，1 列 x 1 行
    .hword 4
    @ +0x38：框 0xa/0xb，2 列 x 6 行
    .hword 0, 2, 1, 3, 6, 8, 4, 9
    .hword 5, 10, 7, -1
    @ +0x50：框 0xc，1 列 x 5 行
    .hword 0, 1, 2, 3, 4
    @ +0x5a：框 0xd，2 列 x 5 行
    .hword 0, -1, 1, 4, 2, 5, 3, 6
    .hword 8, 7
    @ +0x6e：框 0xe，1 列 x 4 行
    .hword 0, 1, 2, 3
    @ +0x76：框 0xf，1 列 x 7 行
    .hword 0, 4, 1, 6, 2, 3, 5
    @ +0x84：框 0x10，3 列 x 7 行
    .hword 11, 6, 0, 15, 5, 1, 16, 7
    .hword 2, 10, 13, 3, 18, 17, 4, 14
    .hword 12, 8, 19, 20, 9
    @ +0xae：框 0x11，2 列 x 4 行
    .hword 5, 0, 1, 4, 6, 3, 7, 2
    @ +0xbe：框 0x12，5 列 x 7 行
    .hword 15, 25, 7, 3, 0, 14, 26, 8
    .hword 2, 20, 16, 23, 9, 5, 21, 29
    .hword 24, 6, 4, 22, 30, 31, 12, 1
    .hword 19, -1, 32, 10, 17, 28, -1, 13
    .hword 11, 18, 27
@ 选项格框各格 game string ID（0xffff 无文字），与回答值数组逐格平行（记录 +0x10）
card_list_option_grid_cell_strs:  @ 0x09e60bc4
    @ +0x0：框 0x0，4 列 x 1 行
    .hword 0x642, 0x644, 0x645, 0x646
    @ +0x8：框 0x1，3 列 x 1 行
    .hword 0x642, 0x644, 0x645
    @ +0xe：框 0x2，2 列 x 1 行
    .hword 0x642, 0x646
    @ +0x12：框 0x3，3 列 x 1 行
    .hword 0x643, 0x642, 0x645
    @ +0x18：框 0x4，3 列 x 1 行
    .hword 0x643, 0x644, 0x642
    @ +0x1e：框 0x5，2 列 x 1 行
    .hword 0x643, 0x642
    @ +0x22：框 0x6，2 列 x 1 行
    .hword 0x642, 0x645
    @ +0x26：框 0x7，2 列 x 1 行
    .hword 0x644, 0x642
    @ +0x2a：框 0x8，6 列 x 1 行
    .hword 0x648, 0x649, 0x64a, 0x64b, 0x64c, 0x64d
    @ +0x36：框 0x9，1 列 x 1 行
    .hword 0x642
    @ +0x38：框 0xa/0xb，2 列 x 6 行
    .hword 0x64f, 0x655, 0x650, 0x656, 0x651, 0x657, 0x652, 0x658
    .hword 0x653, 0x659, 0x654, 0xffff
    @ +0x50：框 0xc，1 列 x 5 行
    .hword 0x65d, 0x65e, 0x65f, 0x660, 0x661
    @ +0x5a：框 0xd，2 列 x 5 行
    .hword 0x65b, 0xffff, 0x663, 0x667, 0x664, 0x668, 0x669, 0x66a
    .hword 0x665, 0x666
    @ +0x6e：框 0xe，1 列 x 4 行
    .hword 0x65b, 0x66c, 0x66d, 0x66e
    @ +0x76：框 0xf，1 列 x 7 行
    .hword 0x65b, 0x213, 0x214, 0x217, 0x215, 0x216, 0x218
    @ +0x84：框 0x10，3 列 x 7 行
    .hword 0x1f5, 0x202, 0x65b, 0x1ff, 0x1f8, 0x203, 0x200, 0x1fa
    .hword 0x206, 0x1fd, 0x204, 0x205, 0x1fc, 0x201, 0x1f7, 0x1f9
    .hword 0x1fe, 0x1f6, 0x208, 0x207, 0x1fb
    @ +0xae：框 0x11，2 列 x 4 行
    .hword 0x670, 0x65b, 0x674, 0x672, 0x675, 0x671, 0x676, 0x673
    @ +0xbe：框 0x12，5 列 x 7 行
    .hword 0x684, 0x67a, 0x68d, 0x680, 0x65b, 0x685, 0x688, 0x68e
    .hword 0x681, 0x693, 0x68c, 0x686, 0x68f, 0x694, 0x67e, 0x68b
    .hword 0x687, 0x690, 0x695, 0x67f, 0x689, 0x67c, 0x692, 0x682
    .hword 0x683, 0xffff, 0x67d, 0x68a, 0x696, 0x678, 0xffff, 0x67b
    .hword 0x691, 0x697, 0x679
@ 选项格框记录（日文（gSettings 位 2:0 为 0）），20 B：+0 图标 sheet（get_card_list_icon_sheet_item_ptr 第 1 参）、+2 说明框方位（0 上/1 下/2 左/3 右/4 列 0 左否则右）、
@ +4/+5 格底 2x2 块序号（普通/当前值）、+6 列数、+7 行数、+8/+9 定位锚格列/行、+0xa/+0xb 初始列/行、+0xc 回答值、+0x10 文字 ID
card_list_option_grid_frames_ja:  @ 0x09e60cc8
    @ 框 0x0
    .hword 0, 0
    .byte  0, 0, 4, 1, 0, 0, 0, 0
    .word  card_list_option_grid_cell_values+0x0, card_list_option_grid_cell_strs+0x0
    @ 框 0x1
    .hword 0, 0
    .byte  0, 0, 3, 1, 0, 0, 0, 0
    .word  card_list_option_grid_cell_values+0x8, card_list_option_grid_cell_strs+0x8
    @ 框 0x2
    .hword 0, 0
    .byte  0, 0, 2, 1, 0, 0, 0, 0
    .word  card_list_option_grid_cell_values+0xe, card_list_option_grid_cell_strs+0xe
    @ 框 0x3
    .hword 0, 0
    .byte  0, 0, 3, 1, 1, 0, 1, 0
    .word  card_list_option_grid_cell_values+0x12, card_list_option_grid_cell_strs+0x12
    @ 框 0x4
    .hword 0, 0
    .byte  0, 0, 3, 1, 2, 0, 2, 0
    .word  card_list_option_grid_cell_values+0x18, card_list_option_grid_cell_strs+0x18
    @ 框 0x5
    .hword 0, 0
    .byte  0, 0, 2, 1, 1, 0, 1, 0
    .word  card_list_option_grid_cell_values+0x1e, card_list_option_grid_cell_strs+0x1e
    @ 框 0x6
    .hword 0, 0
    .byte  0, 0, 2, 1, 0, 0, 0, 0
    .word  card_list_option_grid_cell_values+0x22, card_list_option_grid_cell_strs+0x22
    @ 框 0x7
    .hword 0, 0
    .byte  0, 0, 2, 1, 1, 0, 1, 0
    .word  card_list_option_grid_cell_values+0x26, card_list_option_grid_cell_strs+0x26
    @ 框 0x8
    .hword 1, 0
    .byte  0, 2, 6, 1, 0, 0, 0, 0
    .word  card_list_option_grid_cell_values+0x2a, card_list_option_grid_cell_strs+0x2a
    @ 框 0x9
    .hword 0, 0
    .byte  0, 0, 1, 1, 0, 0, 0, 0
    .word  card_list_option_grid_cell_values+0x36, card_list_option_grid_cell_strs+0x36
    @ 框 0xa
    .hword 2, 4
    .byte  1, 1, 2, 6, 0, 0, 0, 0
    .word  card_list_option_grid_cell_values+0x38, card_list_option_grid_cell_strs+0x38
    @ 框 0xb
    .hword 2, 3
    .byte  1, 1, 2, 6, 0, 0, 0, 0
    .word  card_list_option_grid_cell_values+0x38, card_list_option_grid_cell_strs+0x38
    @ 框 0xc
    .hword 3, 3
    .byte  1, 1, 1, 5, 0, 0, 0, 0
    .word  card_list_option_grid_cell_values+0x50, card_list_option_grid_cell_strs+0x50
    @ 框 0xd
    .hword 4, 4
    .byte  1, 1, 2, 5, 0, 0, 0, 0
    .word  card_list_option_grid_cell_values+0x5a, card_list_option_grid_cell_strs+0x5a
    @ 框 0xe
    .hword 5, 3
    .byte  1, 1, 1, 4, 0, 0, 0, 0
    .word  card_list_option_grid_cell_values+0x6e, card_list_option_grid_cell_strs+0x6e
    @ 框 0xf
    .hword 6, 3
    .byte  1, 1, 1, 7, 0, 0, 0, 0
    .word  card_list_option_grid_cell_values+0x76, card_list_option_grid_cell_strs+0x76
    @ 框 0x10
    .hword 7, 2
    .byte  1, 1, 3, 7, 2, 0, 2, 0
    .word  card_list_option_grid_cell_values+0x84, card_list_option_grid_cell_strs+0x84
    @ 框 0x11
    .hword 8, 2
    .byte  1, 1, 2, 4, 1, 0, 1, 0
    .word  card_list_option_grid_cell_values+0xae, card_list_option_grid_cell_strs+0xae
    @ 框 0x12
    .hword 9, 2
    .byte  1, 1, 5, 7, 4, 0, 4, 0
    .word  card_list_option_grid_cell_values+0xbe, card_list_option_grid_cell_strs+0xbe
@ 选项格框记录（其他语言），20 B：+0 图标 sheet（get_card_list_icon_sheet_item_ptr 第 1 参）、+2 说明框方位（0 上/1 下/2 左/3 右/4 列 0 左否则右）、
@ +4/+5 格底 2x2 块序号（普通/当前值）、+6 列数、+7 行数、+8/+9 定位锚格列/行、+0xa/+0xb 初始列/行、+0xc 回答值、+0x10 文字 ID
card_list_option_grid_frames_intl:  @ 0x09e60e44
    @ 框 0x0
    .hword 0, 0
    .byte  0, 0, 4, 1, 0, 0, 0, 0
    .word  card_list_option_grid_cell_values+0x0, card_list_option_grid_cell_strs+0x0
    @ 框 0x1
    .hword 0, 0
    .byte  0, 0, 3, 1, 0, 0, 0, 0
    .word  card_list_option_grid_cell_values+0x8, card_list_option_grid_cell_strs+0x8
    @ 框 0x2
    .hword 0, 0
    .byte  0, 0, 2, 1, 0, 0, 0, 0
    .word  card_list_option_grid_cell_values+0xe, card_list_option_grid_cell_strs+0xe
    @ 框 0x3
    .hword 0, 0
    .byte  0, 0, 3, 1, 1, 0, 1, 0
    .word  card_list_option_grid_cell_values+0x12, card_list_option_grid_cell_strs+0x12
    @ 框 0x4
    .hword 0, 0
    .byte  0, 0, 3, 1, 2, 0, 2, 0
    .word  card_list_option_grid_cell_values+0x18, card_list_option_grid_cell_strs+0x18
    @ 框 0x5
    .hword 0, 0
    .byte  0, 0, 2, 1, 1, 0, 1, 0
    .word  card_list_option_grid_cell_values+0x1e, card_list_option_grid_cell_strs+0x1e
    @ 框 0x6
    .hword 0, 0
    .byte  0, 0, 2, 1, 0, 0, 0, 0
    .word  card_list_option_grid_cell_values+0x22, card_list_option_grid_cell_strs+0x22
    @ 框 0x7
    .hword 0, 0
    .byte  0, 0, 2, 1, 1, 0, 1, 0
    .word  card_list_option_grid_cell_values+0x26, card_list_option_grid_cell_strs+0x26
    @ 框 0x8
    .hword 1, 0
    .byte  0, 2, 6, 1, 0, 0, 0, 0
    .word  card_list_option_grid_cell_values+0x2a, card_list_option_grid_cell_strs+0x2a
    @ 框 0x9
    .hword 0, 0
    .byte  0, 0, 1, 1, 0, 0, 0, 0
    .word  card_list_option_grid_cell_values+0x36, card_list_option_grid_cell_strs+0x36
    @ 框 0xa
    .hword 2, 3
    .byte  1, 1, 2, 6, 0, 0, 0, 0
    .word  card_list_option_grid_cell_values+0x38, card_list_option_grid_cell_strs+0x38
    @ 框 0xb
    .hword 2, 3
    .byte  1, 1, 2, 6, 0, 0, 0, 0
    .word  card_list_option_grid_cell_values+0x38, card_list_option_grid_cell_strs+0x38
    @ 框 0xc
    .hword 3, 3
    .byte  1, 1, 1, 5, 0, 0, 0, 0
    .word  card_list_option_grid_cell_values+0x50, card_list_option_grid_cell_strs+0x50
    @ 框 0xd
    .hword 4, 2
    .byte  1, 1, 2, 5, 0, 0, 0, 0
    .word  card_list_option_grid_cell_values+0x5a, card_list_option_grid_cell_strs+0x5a
    @ 框 0xe
    .hword 5, 2
    .byte  1, 1, 1, 4, 0, 0, 0, 0
    .word  card_list_option_grid_cell_values+0x6e, card_list_option_grid_cell_strs+0x6e
    @ 框 0xf
    .hword 6, 2
    .byte  1, 1, 1, 7, 0, 0, 0, 0
    .word  card_list_option_grid_cell_values+0x76, card_list_option_grid_cell_strs+0x76
    @ 框 0x10
    .hword 7, 2
    .byte  1, 1, 3, 7, 2, 0, 2, 0
    .word  card_list_option_grid_cell_values+0x84, card_list_option_grid_cell_strs+0x84
    @ 框 0x11
    .hword 8, 2
    .byte  1, 1, 2, 4, 1, 0, 1, 0
    .word  card_list_option_grid_cell_values+0xae, card_list_option_grid_cell_strs+0xae
    @ 框 0x12
    .hword 9, 2
    .byte  1, 1, 5, 7, 4, 0, 4, 0
    .word  card_list_option_grid_cell_values+0xbe, card_list_option_grid_cell_strs+0xbe
@ 卡表图标 (值, 项) s16 对表：map_value_to_card_list_icon_item(s, v) 取首个值 = v 的项，
@ map_card_list_icon_item_to_value(s, k) 取首个项 = k 的值；sheet 10..12 沿用 6..8，条数取自代码 movs r3
card_list_sort_key_icon_map:  @ 0x09e60fc0 sheet 2，11 对
    .hword 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7
    .hword 8, 8, 9, 9, 10, 10
card_list_category_threshold_icon_map:  @ 0x09e60fec sheet 3，5 对
    .hword 1, 0, 2, 1, 3, 2, 4, 3, 5, 4
card_list_card_type_filter_icon_map:  @ 0x09e61000 sheet 4，9 对
    .hword 0, 1, 1, 2, 2, 7, 3, 8, 7, 4, 8, 5, 240, 3, 241, 6
    .hword -1, 0
card_list_level_range_filter_icon_map:  @ 0x09e61024 sheet 5，4 对
    .hword -1, 0, 0, 1, 1, 2, 2, 3
card_attribute_icon_map:  @ 0x09e61034 sheet 6/10，10 对
    .hword 1, 4, 2, 1, 3, 2, 4, 3, 5, 6, 6, 5, 7, 9, 8, 7
    .hword 9, 8, -1, 0
card_race_icon_map:  @ 0x09e6105c sheet 7/11，22 对
    .hword 1, 11, 2, 8, 3, 4, 4, 5, 5, 14, 6, 7, 7, 9, 8, 18
    .hword 9, 10, 10, 12, 11, 15, 12, 16, 13, 17, 14, 6, 15, 1, 16, 13
    .hword 17, 3, 18, 2, 19, 20, 20, 19, 21, 21, -1, 0
card_spell_trap_icon_map:  @ 0x09e610b4 sheet 8/12，8 对
    .hword 0, 7, 1, 5, 2, 3, 3, 4, 4, 2, 5, 1, 6, 6, -1, 0
card_status_icon_map:  @ 0x09e610d4 sheet 9，33 对
    .hword 0, 28, 1, 27, 2, 25, 3, 13, 4, 31, 5, 32, 6, 21, 7, 22
    .hword 8, 3, 9, 2, 10, 1, 11, 19, 12, 15, 13, 14, 14, 23, 15, 24
    .hword 16, 26, 17, 30, 18, 10, 19, 29, 20, 16, 21, 7, 22, 8, 23, 9
    .hword 24, 6, 25, 11, 26, 12, 27, 20, 28, 5, 29, 4, 30, 17, 31, 18
    .hword -1, 0
latin1_fullwidth_sjis_map_ptr:  @ 0x09e61158
    .word  latin1_fullwidth_sjis_map  @ map_card_name_initial_to_sjis 读：c <= 0xff 的全角码表
card_name_initial_fold_table:  @ 0x09e6115c
    .word  card_name_initial_fold_keys  @ +0 折叠键串
    .word  card_name_initial_fold_chars  @ +4 折叠结果
sjis_fullwidth_digits_ptr:  @ 0x09e61164
    .word  sjis_fullwidth_digits  @ format_signed_decimal_fullwidth_sjis 读：全角数字与负号
card_list_main_page_step_fns:  @ 0x09e61168
    .word init_card_list_main_scene + 1
    .word tick_card_list_main_page_frame + 1
    .word finish_card_list_main_page_and_save_deck + 1
    .word 0
    .incbin "roms/2343.gba", 0x1E61178, 0x14

@ 内部文件路径表（ROM偏移 0x1E6118C - 0x1E63BE8）
@ 339 条 null 终止 ASCII 文件路径（deck/*.ydc, titleEx/*.LZncgr 等），共 10,844 字节
	.include "data/file-paths.s"

@ 内嵌文件系统索引表（ROM偏移 0x1E63BE8 - 0x1E64684）
@ offset_table (339 × u32) + size_table (340 × u32)，共 0xA9C 字节
	.include "data/fs-tables.s"

@ ROM 内嵌文件系统数据区（ROM偏移 0x1E64684 - 0x1ED4AA4，0x70420 B = 459,808 B）
@ 339 个文件 tight-pack 顺序：215 .ydc + 35 .ydq + 26 .LZ5bg + 18 .LZnclr + 17 .LZncgr + 14 .LZnanr + 14 .LZncer
@ 含 FID 339 orphan palette (title_obj_s.LZnclr, 208 B @ 0x1ED49D4，位于 szs[0] 声称的 0x70350 外)
@ 索引：data/fs-tables.s；路径：data/file-paths.s；文件体：fs/<原始路径>
@ 映射：path[i] ↔ FID[i+1]（见 tools/rom-export/export_fs_files.py）
	.include "data/fs-payload.s"

@ FS 后尾段：ROM 0x1ED4AA4 - 0x2000000（0x12B55C = 1,225,564 B，分析见 doc/dev/fs-tail-analysis.md）
    .incbin "roms/2343.gba", 0x1ED4AA4, 0x2F0
newlib_impure_ptr:  @ 0x09ed4d94
    .word 0x09ed4aa8
newlib_malloc_bin_state:  @ 0x09ed4d98
    .word 0x00000000, 0x00000000
    .word newlib_malloc_bin_state, newlib_malloc_bin_state
    .word newlib_malloc_bin_state + 0x8, newlib_malloc_bin_state + 0x8
    .word newlib_malloc_bin_state + 0x10, newlib_malloc_bin_state + 0x10
    .word newlib_malloc_bin_state + 0x18, newlib_malloc_bin_state + 0x18
    .word newlib_malloc_bin_state + 0x20, newlib_malloc_bin_state + 0x20
    .word newlib_malloc_bin_state + 0x28, newlib_malloc_bin_state + 0x28
    .word newlib_malloc_bin_state + 0x30, newlib_malloc_bin_state + 0x30
    .word newlib_malloc_bin_state + 0x38, newlib_malloc_bin_state + 0x38
    .word newlib_malloc_bin_state + 0x40, newlib_malloc_bin_state + 0x40
    .word newlib_malloc_bin_state + 0x48, newlib_malloc_bin_state + 0x48
    .word newlib_malloc_bin_state + 0x50, newlib_malloc_bin_state + 0x50
    .word newlib_malloc_bin_state + 0x58, newlib_malloc_bin_state + 0x58
    .word newlib_malloc_bin_state + 0x60, newlib_malloc_bin_state + 0x60
    .word newlib_malloc_bin_state + 0x68, newlib_malloc_bin_state + 0x68
    .word newlib_malloc_bin_state + 0x70, newlib_malloc_bin_state + 0x70
    .word newlib_malloc_bin_state + 0x78, newlib_malloc_bin_state + 0x78
    .word newlib_malloc_bin_state + 0x80, newlib_malloc_bin_state + 0x80
    .word newlib_malloc_bin_state + 0x88, newlib_malloc_bin_state + 0x88
    .word newlib_malloc_bin_state + 0x90, newlib_malloc_bin_state + 0x90
    .word newlib_malloc_bin_state + 0x98, newlib_malloc_bin_state + 0x98
    .word newlib_malloc_bin_state + 0xa0, newlib_malloc_bin_state + 0xa0
    .word newlib_malloc_bin_state + 0xa8, newlib_malloc_bin_state + 0xa8
    .word newlib_malloc_bin_state + 0xb0, newlib_malloc_bin_state + 0xb0
    .word newlib_malloc_bin_state + 0xb8, newlib_malloc_bin_state + 0xb8
    .word newlib_malloc_bin_state + 0xc0, newlib_malloc_bin_state + 0xc0
    .word newlib_malloc_bin_state + 0xc8, newlib_malloc_bin_state + 0xc8
    .word newlib_malloc_bin_state + 0xd0, newlib_malloc_bin_state + 0xd0
    .word newlib_malloc_bin_state + 0xd8, newlib_malloc_bin_state + 0xd8
    .word newlib_malloc_bin_state + 0xe0, newlib_malloc_bin_state + 0xe0
    .word newlib_malloc_bin_state + 0xe8, newlib_malloc_bin_state + 0xe8
    .word newlib_malloc_bin_state + 0xf0, newlib_malloc_bin_state + 0xf0
    .word newlib_malloc_bin_state + 0xf8, newlib_malloc_bin_state + 0xf8
    .word newlib_malloc_bin_state + 0x100, newlib_malloc_bin_state + 0x100
    .word newlib_malloc_bin_state + 0x108, newlib_malloc_bin_state + 0x108
    .word newlib_malloc_bin_state + 0x110, newlib_malloc_bin_state + 0x110
    .word newlib_malloc_bin_state + 0x118, newlib_malloc_bin_state + 0x118
    .word newlib_malloc_bin_state + 0x120, newlib_malloc_bin_state + 0x120
    .word newlib_malloc_bin_state + 0x128, newlib_malloc_bin_state + 0x128
    .word newlib_malloc_bin_state + 0x130, newlib_malloc_bin_state + 0x130
    .word newlib_malloc_bin_state + 0x138, newlib_malloc_bin_state + 0x138
    .word newlib_malloc_bin_state + 0x140, newlib_malloc_bin_state + 0x140
    .word newlib_malloc_bin_state + 0x148, newlib_malloc_bin_state + 0x148
    .word newlib_malloc_bin_state + 0x150, newlib_malloc_bin_state + 0x150
    .word newlib_malloc_bin_state + 0x158, newlib_malloc_bin_state + 0x158
    .word newlib_malloc_bin_state + 0x160, newlib_malloc_bin_state + 0x160
    .word newlib_malloc_bin_state + 0x168, newlib_malloc_bin_state + 0x168
    .word newlib_malloc_bin_state + 0x170, newlib_malloc_bin_state + 0x170
    .word newlib_malloc_bin_state + 0x178, newlib_malloc_bin_state + 0x178
    .word newlib_malloc_bin_state + 0x180, newlib_malloc_bin_state + 0x180
    .word newlib_malloc_bin_state + 0x188, newlib_malloc_bin_state + 0x188
    .word newlib_malloc_bin_state + 0x190, newlib_malloc_bin_state + 0x190
    .word newlib_malloc_bin_state + 0x198, newlib_malloc_bin_state + 0x198
    .word newlib_malloc_bin_state + 0x1a0, newlib_malloc_bin_state + 0x1a0
    .word newlib_malloc_bin_state + 0x1a8, newlib_malloc_bin_state + 0x1a8
    .word newlib_malloc_bin_state + 0x1b0, newlib_malloc_bin_state + 0x1b0
    .word newlib_malloc_bin_state + 0x1b8, newlib_malloc_bin_state + 0x1b8
    .word newlib_malloc_bin_state + 0x1c0, newlib_malloc_bin_state + 0x1c0
    .word newlib_malloc_bin_state + 0x1c8, newlib_malloc_bin_state + 0x1c8
    .word newlib_malloc_bin_state + 0x1d0, newlib_malloc_bin_state + 0x1d0
    .word newlib_malloc_bin_state + 0x1d8, newlib_malloc_bin_state + 0x1d8
    .word newlib_malloc_bin_state + 0x1e0, newlib_malloc_bin_state + 0x1e0
    .word newlib_malloc_bin_state + 0x1e8, newlib_malloc_bin_state + 0x1e8
    .word newlib_malloc_bin_state + 0x1f0, newlib_malloc_bin_state + 0x1f0
    .word newlib_malloc_bin_state + 0x1f8, newlib_malloc_bin_state + 0x1f8
    .word newlib_malloc_bin_state + 0x200, newlib_malloc_bin_state + 0x200
    .word newlib_malloc_bin_state + 0x208, newlib_malloc_bin_state + 0x208
    .word newlib_malloc_bin_state + 0x210, newlib_malloc_bin_state + 0x210
    .word newlib_malloc_bin_state + 0x218, newlib_malloc_bin_state + 0x218
    .word newlib_malloc_bin_state + 0x220, newlib_malloc_bin_state + 0x220
    .word newlib_malloc_bin_state + 0x228, newlib_malloc_bin_state + 0x228
    .word newlib_malloc_bin_state + 0x230, newlib_malloc_bin_state + 0x230
    .word newlib_malloc_bin_state + 0x238, newlib_malloc_bin_state + 0x238
    .word newlib_malloc_bin_state + 0x240, newlib_malloc_bin_state + 0x240
    .word newlib_malloc_bin_state + 0x248, newlib_malloc_bin_state + 0x248
    .word newlib_malloc_bin_state + 0x250, newlib_malloc_bin_state + 0x250
    .word newlib_malloc_bin_state + 0x258, newlib_malloc_bin_state + 0x258
    .word newlib_malloc_bin_state + 0x260, newlib_malloc_bin_state + 0x260
    .word newlib_malloc_bin_state + 0x268, newlib_malloc_bin_state + 0x268
    .word newlib_malloc_bin_state + 0x270, newlib_malloc_bin_state + 0x270
    .word newlib_malloc_bin_state + 0x278, newlib_malloc_bin_state + 0x278
    .word newlib_malloc_bin_state + 0x280, newlib_malloc_bin_state + 0x280
    .word newlib_malloc_bin_state + 0x288, newlib_malloc_bin_state + 0x288
    .word newlib_malloc_bin_state + 0x290, newlib_malloc_bin_state + 0x290
    .word newlib_malloc_bin_state + 0x298, newlib_malloc_bin_state + 0x298
    .word newlib_malloc_bin_state + 0x2a0, newlib_malloc_bin_state + 0x2a0
    .word newlib_malloc_bin_state + 0x2a8, newlib_malloc_bin_state + 0x2a8
    .word newlib_malloc_bin_state + 0x2b0, newlib_malloc_bin_state + 0x2b0
    .word newlib_malloc_bin_state + 0x2b8, newlib_malloc_bin_state + 0x2b8
    .word newlib_malloc_bin_state + 0x2c0, newlib_malloc_bin_state + 0x2c0
    .word newlib_malloc_bin_state + 0x2c8, newlib_malloc_bin_state + 0x2c8
    .word newlib_malloc_bin_state + 0x2d0, newlib_malloc_bin_state + 0x2d0
    .word newlib_malloc_bin_state + 0x2d8, newlib_malloc_bin_state + 0x2d8
    .word newlib_malloc_bin_state + 0x2e0, newlib_malloc_bin_state + 0x2e0
    .word newlib_malloc_bin_state + 0x2e8, newlib_malloc_bin_state + 0x2e8
    .word newlib_malloc_bin_state + 0x2f0, newlib_malloc_bin_state + 0x2f0
    .word newlib_malloc_bin_state + 0x2f8, newlib_malloc_bin_state + 0x2f8
    .word newlib_malloc_bin_state + 0x300, newlib_malloc_bin_state + 0x300
    .word newlib_malloc_bin_state + 0x308, newlib_malloc_bin_state + 0x308
    .word newlib_malloc_bin_state + 0x310, newlib_malloc_bin_state + 0x310
    .word newlib_malloc_bin_state + 0x318, newlib_malloc_bin_state + 0x318
    .word newlib_malloc_bin_state + 0x320, newlib_malloc_bin_state + 0x320
    .word newlib_malloc_bin_state + 0x328, newlib_malloc_bin_state + 0x328
    .word newlib_malloc_bin_state + 0x330, newlib_malloc_bin_state + 0x330
    .word newlib_malloc_bin_state + 0x338, newlib_malloc_bin_state + 0x338
    .word newlib_malloc_bin_state + 0x340, newlib_malloc_bin_state + 0x340
    .word newlib_malloc_bin_state + 0x348, newlib_malloc_bin_state + 0x348
    .word newlib_malloc_bin_state + 0x350, newlib_malloc_bin_state + 0x350
    .word newlib_malloc_bin_state + 0x358, newlib_malloc_bin_state + 0x358
    .word newlib_malloc_bin_state + 0x360, newlib_malloc_bin_state + 0x360
    .word newlib_malloc_bin_state + 0x368, newlib_malloc_bin_state + 0x368
    .word newlib_malloc_bin_state + 0x370, newlib_malloc_bin_state + 0x370
    .word newlib_malloc_bin_state + 0x378, newlib_malloc_bin_state + 0x378
    .word newlib_malloc_bin_state + 0x380, newlib_malloc_bin_state + 0x380
    .word newlib_malloc_bin_state + 0x388, newlib_malloc_bin_state + 0x388
    .word newlib_malloc_bin_state + 0x390, newlib_malloc_bin_state + 0x390
    .word newlib_malloc_bin_state + 0x398, newlib_malloc_bin_state + 0x398
    .word newlib_malloc_bin_state + 0x3a0, newlib_malloc_bin_state + 0x3a0
    .word newlib_malloc_bin_state + 0x3a8, newlib_malloc_bin_state + 0x3a8
    .word newlib_malloc_bin_state + 0x3b0, newlib_malloc_bin_state + 0x3b0
    .word newlib_malloc_bin_state + 0x3b8, newlib_malloc_bin_state + 0x3b8
    .word newlib_malloc_bin_state + 0x3c0, newlib_malloc_bin_state + 0x3c0
    .word newlib_malloc_bin_state + 0x3c8, newlib_malloc_bin_state + 0x3c8
    .word newlib_malloc_bin_state + 0x3d0, newlib_malloc_bin_state + 0x3d0
    .word newlib_malloc_bin_state + 0x3d8, newlib_malloc_bin_state + 0x3d8
    .word newlib_malloc_bin_state + 0x3e0, newlib_malloc_bin_state + 0x3e0
    .word newlib_malloc_bin_state + 0x3e8, newlib_malloc_bin_state + 0x3e8
    .word newlib_malloc_bin_state + 0x3f0, newlib_malloc_bin_state + 0x3f0
    .word newlib_malloc_bin_state + 0x3f8, newlib_malloc_bin_state + 0x3f8
newlib_malloc_trim_threshold:  @ 0x09ed51a0
    .word 0x00020000
newlib_malloc_top_pad:  @ 0x09ed51a4
    .word 0x00000000
newlib_malloc_sbrk_base:  @ 0x09ed51a8
    .word 0xffffffff
newlib_malloc_peak_footprint_a:  @ 0x09ed51ac
    .word 0x00000000
newlib_malloc_peak_footprint_b:  @ 0x09ed51b0
    .word 0x00000000
newlib_malloc_sbrk_footprint:  @ 0x09ed51b4
    .word 0x00000000
    .incbin "roms/2343.gba", 0x1ED51B8, 0x12AE48
