# Refine Proposal: F21-Seg-4 [080f72e8..080f83a4)

## 段测绘

2026-12-11，HEAD 3f218353。按 §五地址序，在 asm/21_font_title_scene.s:6767–9220 逐地址回拼 4,284 B，与 ROM 对应字节一致。21 个既有函数占 4,026 B，共 1,972 个 Thumb 单元，含 41 个四字节 BL。58 个 word 共 232 B，分为 44 个自动名、6 个现有 switch 指针和 8 个 USER 断言槽。13 处 .zero 0x2 共 26 B。080f72e4 的上一段末字后接本段入口，080f83a0 的末字后即 080f83a4。 [总进度](../refine-progress.md) [F21 路线图](21_font_title_scene.md)

|入口|原名|原标签行|直接 BL|
|---|---|---:|---:|
|080f72e8|write_oam_sprite_entry_by_flip_mode|6767|2|
|080f74d4|tile_2d_row_copy|7037|152|
|080f7528|write_tile_rows_to_vram_by_mode|7084|2|
|080f758c|upload_sprite_tile_and_palette|7144|0|
|080f75dc|copy_bg_tile_to_vram_slot|7196|1|
|080f75fc|zero_bg_tile_vram_slot|7225|0|
|080f7614|copy_bg_tile_block_to_vram|7245|0|
|080f7674|reset_display_and_obj_vram|7299|23|
|080f7708|init_anim_state_with_ptnsect|7390|0|
|080f77b8|seek_anim_frame_cursor|7483|4|
|080f77fc|tick_anim_frame_to_oam_by_flag|7540|0|
|080f79b0|tick_anim_frame_to_oam_by_ptr|7792|0|
|080f7b64|tick_anim_frame_to_oam_packed|8045|0|
|080f7d34|copy_anim_frame_to_bg_vram_slot|8305|0|
|080f7d58|copy_tile_row_to_bg_vram|8338|0|
|080f7d80|copy_anim_palette_to_obj_pal_slot|8373|0|
|080f7da4|init_aob_ctx_from_ptnsect|8393|15|
|080f7e0c|resolve_aob_pattern_entry_ptr|8447|3|
|080f7e48|init_aob_ctx_with_anm_entry|8480|20|
|080f7f08|tick_aob_frame_counter|8584|16|
|080f8000|render_aob_frame_to_oam|8720|17|

原生基线在 output/ghidra-runs/F21-Seg-4/，独立解析结果为 executor-proof.json。所有本段入口的原生偶址引用共 255 条，均为 UNCONDITIONAL_CALL，与解码后的实际 BL 逐一相符。奇址均无引用。

|文件|SHA256|
|---|---|
|native-before.json|f181d09efd36a88e61f37c5330b84f65809ec8b13172bbba0e6ddd9118e07907|
|native-target-incoming.json|2b3ec1ba9ae3ecf7d44d20b9921ce8130be9a1cd6e98f4cb0f45d551d5edfc6a|
|function-context-before.json|741e38f5d8d93a1d8dc89db7852cd4ef55899c9da2d1555dcc2055e036a4f8c8|
|eol-padding-before.json|42332933f608bc9a1f08dc7960a98f193d2890cf33baacf84a8121526d7982fc|

## 数据块分类及全 ROM 引用

窗口中没有 ROM_INCBIN 或 .byte 块。对齐首址为 080f73b2, 080f74ca, 080f7526, 080f75d2, 080f75f6, 080f769a, 080f76fe, 080f77fa, 080f7926, 080f79ae, 080f7ca6, 080f7ffe, 080f81de。原生每个字节均无定义、符号、指令或引用。逐地址扫描 32 MiB ROM 中每个 u32 窗口，覆盖非对齐位置及整段 raw、Thumb 位值。13 个对齐半字与 21 个函数入口全为零匹配。13 个物理命中中，7 个是下列同一内联 switch 的表基址与 6 个有效偶址项。另 6 个逐项见下表。

|源地址|小端 u32|排除依据|
|---|---|---|
|080cc603|080f8007|asm/17_duelfield_pack_frame.s:935–937，在 lsls、lsrs、subs 三条 Thumb 指令交界处截到 07 80 0f 08。|
|08a56b66|080f7a39|asm/rom.s:146 的 6bpp 卡图，低位清除后指入合成 attr1 的 orrs。|
|08cc3ab5|080f8071|同一图块区，目标是读取 ctx+0x10 的 ldrh。|
|08cde27b|080f8201|同一图块区，目标是寄存器间 MOV。|
|09f203c3|080f7632|asm/rom.s:2567–2568 及 doc/dev/fs-tail-analysis.md:19,72–98 的高熵 C 段，目标为比较行数的 cmp。|
|09f2c1e9|080f73cd|同一尾填充，清低位后指向尺寸分支内的 b。|

上述窗口无取址语境。控制流与 PC 相对扫描从 asm/rom.s:133 的初始 ARM 状态进入 F00，排除 08000240 的 game_str_id_remap_count 数据半字，在 asm/00_system_str_vija.s:152 和 asm/23_sound_cardlist_libc.s:14718,15069 按实际指令切换模式。共 421,830 个 Thumb 单元，含 400,119 个 2 B 与 21,711 个 4 B，另有 F00 的 89 个和 F23 的 286 个 ARM 单元。直接分支、BL、PC 相对 LDR、ADR 和 ARM PC 加减均未命中对齐区。前序均为已转移控制的指令，含 080f7698 的 MOV PC。原生 body、.zero 与全部边界保留，R4 和 §5.1 增量均为 0。

## R1–R3 自动槽账本

逐槽将 DEFAULT 动态主名换为 USER 主名并写入 ASCII EOL。44 个槽有 48 个 PC 读者，均用原半字验证 ((PC+4) & ~3) + imm8*4。保持 21 个 /undefined4、21 个 /dword、2 个 /pointer 的既有类型和每条 READ。20 个 EQ_REUSE 按 ROM 小端值在 operand 0 绑定已有 equate。5 个 REF_REUSE 保持原有 DATA，080f7360 与 080f7704 为 DEFAULT，其余三个为 USER_DEFINED。19 个 REF_ADD 在原先无出边的槽 operand 0 增加指向表列精确地址的 USER_DEFINED primary DATA。保留所有既有指令引用、参数边及表内别名。GNU 的 .word 使用值表达式，LDR 使用新槽名。

|槽|旧主标签|ROM u32|动作|REF 目标|GAS 值表达式|新槽名|Thumb 读槽 PC|ASCII EOL|
|---|---|---|---|---|---|---|---|---|
|080f735c|DAT_080f735c|fffffe00|EQ_REUSE|-|OAM_ATTR1_X_CLEAR|lit_oam_attr1_x_clear_735c|080f7310|Clear attr1 bits 8:0 before inserting X.|
|080f7360|PTR_gPrng_080f7360|03000040|REF_REUSE|03000040|gPrng|lit_gprng_7360|080f731c|Shared IWRAM base. Load the OBJ shadow pointer at offset 0x1bc.|
|080f7364|DAT_080f7364|00004040|EQ_REUSE|-|OBJ_SHAPE_SIZE_HORIZONTAL_32X8|lit_obj_shape_size_32x8_7364|080f7340|Match the packed 32x8 OBJ code. Subtract 16 from X and 4 from Y.|
|080f73a4|DAT_080f73a4|00008080|EQ_REUSE|-|OAM_PACKED_TALL_16X32_ATTR|lit_obj_shape_size_16x32_73a4|080f7392|Match the packed 16x32 OBJ code. Subtract 8 from X and 16 from Y.|
|080f73b4|DAT_080f73b4|000080c0|EQ_REUSE|-|PACK_OUTLINE_OBJ_32X64_PACKED_ATTR|lit_obj_shape_size_32x64_73b4|080f73a8|Match the packed 32x64 OBJ code. Subtract 16 from X and 32 from Y.|
|080f74cc|DAT_080f74cc|000001ff|EQ_REUSE|-|OAM_ATTR1_X_MASK|lit_oam_attr1_x_mask_74cc|080f7472|Keep nine bits for both attr1 X and the tile index before doubling it.|
|080f74d0|DAT_080f74d0|00000401|EQ_REUSE|-|OBJ_SHADOW_RESET_MARKER_OFFSET|lit_obj_shadow_affine_index_offset_74d0|080f747c|Byte offset of the next affine matrix index in the OBJ shadow buffer.|
|080f75d4|DAT_080f75d4|06010000|REF_ADD|06010000|OBJ_TILE_VRAM_BASE|lit_obj_tile_vram_base_75d4|080f75aa|Add the OBJ tile index from r1 times 32 for the tile upload.|
|080f75d8|DAT_080f75d8|05000200|REF_ADD|05000200|OBJ_PALRAM_BASE|lit_obj_palram_base_75d8|080f75b8|Add the color index from r0 times two for the OBJ palette upload.|
|080f75f8|DWORD_080f75f8|06010000|REF_ADD|06010000|OBJ_TILE_VRAM_BASE|lit_obj_tile_vram_base_75f8|080f75e4|Shared OBJ tile base for the source and destination slots.|
|080f7610|DWORD_080f7610|06010000|REF_ADD|06010000|OBJ_TILE_VRAM_BASE|lit_obj_tile_vram_base_7610|080f7602|Base for clearing one 32-byte OBJ tile.|
|080f769c|DAT_080f769c|05000200|REF_ADD|05000200|OBJ_PALRAM_BASE|lit_obj_palram_base_769c|080f767e|Start of the 0x200-byte OBJ palette clear.|
|080f76a0|DAT_080f76a0|080f76a4|REF_ADD|080f76a4|switchD_080f7698__switchdataD_080f76a4|lit_obj_vram_reset_mode_table_76a0|080f7692|Six even MOV PC targets indexed by DISPCNT mode 0 through 5.|
|080f76c8|DAT_080f76c8|06010000|REF_ADD|06010000|OBJ_TILE_VRAM_BASE|lit_obj_tile_vram_base_76c8|080f76bc|Clear 0x8000 bytes of OBJ tile VRAM in modes 0 through 2.|
|080f76d8|DAT_080f76d8|06014000|REF_ADD|06014000|AOB_CARD_TILE_VRAM|lit_obj_bitmap_vram_base_76d8|080f76cc|Clear 0x4000 bytes of OBJ tile VRAM in modes 3 and 4.|
|080f7700|DAT_080f7700|06014000|REF_ADD|06014000|AOB_CARD_TILE_VRAM|lit_obj_bitmap_vram_base_7700|080f76dc|Clear 0x4000 bytes of OBJ tile VRAM in mode 5.|
|080f7704|PTR_gPrng_080f7704|03000040|REF_REUSE|03000040|gPrng|lit_gprng_7704|080f76ea|Shared IWRAM base. Install a nonzero OBJ shadow pointer at offset 0x1bc.|
|080f77ac|DAT_080f77ac|050003e0|REF_ADD|050003e0|obj_palette_bank_15|lit_obj_palette_bank_15_77ac|080f7724|Destination of the 32-byte ANO palette in OBJ bank 15.|
|080f77b0|DAT_080f77b0|06010000|REF_ADD|06010000|OBJ_TILE_VRAM_BASE|lit_obj_tile_vram_base_77b0|080f7740|Upload consecutive ANO tile blocks from the state tile base.|
|080f77b4|DAT_080f77b4|09e4f498|REF_ADD|09e4f498|objanime_load_ano_usage_format|lit_objanime_load_ano_usage_format_77b4|080f7792|Format string for the first and next free OBJ tile indices.|
|080f7928|DWORD_080f7928|03000040|REF_REUSE|03000040|gPrng|lit_gprng_7928|080f7844,080f78c6|Shared IWRAM base. Load the OBJ shadow pointer at offset 0x1bc.|
|080f792c|DWORD_080f792c|000001ff|EQ_REUSE|-|OAM_ATTR1_X_MASK|lit_oam_attr1_x_mask_792c|080f7882|Keep the low nine bits of the OBJ X coordinate.|
|080f7930|DWORD_080f7930|fffffe00|EQ_REUSE|-|OAM_ATTR1_X_CLEAR|lit_oam_attr1_x_clear_7930|080f7888|Clear attr1 bits 8:0 before inserting X.|
|080f7934|DWORD_080f7934|000003ff|EQ_REUSE|-|OAM_ATTR2_CHARNAME_MASK|lit_oam_attr2_charname_mask_7934|080f78dc|Keep the low ten bits of the base plus the derived tile offset.|
|080f7938|DWORD_080f7938|fffffc00|EQ_REUSE|-|OAM_ATTR2_CHARNAME_CLEAR|lit_oam_attr2_charname_clear_7938|080f78e2|Clear attr2 bits 9:0 before inserting the tile number.|
|080f7adc|DWORD_080f7adc|03000040|REF_REUSE|03000040|gPrng|lit_gprng_7adc|080f79fe,080f7a70|Shared IWRAM base. Load the OBJ shadow pointer at offset 0x1bc.|
|080f7ae0|DWORD_080f7ae0|000001ff|EQ_REUSE|-|OAM_ATTR1_X_MASK|lit_oam_attr1_x_mask_7ae0|080f7a2e|Keep the low nine bits of the OBJ X coordinate.|
|080f7ae4|DWORD_080f7ae4|fffffe00|EQ_REUSE|-|OAM_ATTR1_X_CLEAR|lit_oam_attr1_x_clear_7ae4|080f7a32|Clear attr1 bits 8:0 before inserting X.|
|080f7ae8|DWORD_080f7ae8|000003ff|EQ_REUSE|-|OAM_ATTR2_CHARNAME_MASK|lit_oam_attr2_charname_mask_7ae8|080f7a86|Keep the low ten bits of the base plus the derived tile offset.|
|080f7aec|DWORD_080f7aec|fffffc00|EQ_REUSE|-|OAM_ATTR2_CHARNAME_CLEAR|lit_oam_attr2_charname_clear_7aec|080f7a8c|Clear attr2 bits 9:0 before inserting the tile number.|
|080f7ca8|DWORD_080f7ca8|000001ff|EQ_REUSE|-|OAM_ATTR1_X_MASK|lit_oam_attr1_x_mask_7ca8|080f7bb0|Keep the low nine bits of the OBJ X coordinate.|
|080f7cac|DWORD_080f7cac|030001fc|REF_ADD|030001fc|gOamWriteBufferPtr|lit_goamwritebufferptr_7cac|080f7bc6,080f7bd8,080f7bea|IWRAM slot holding the current OBJ shadow pointer.|
|080f7cb0|DWORD_080f7cb0|fffffe00|EQ_REUSE|-|OAM_ATTR1_X_CLEAR|lit_oam_attr1_x_clear_7cb0|080f7bde|Clear attr1 bits 8:0 before inserting X.|
|080f7cb4|DWORD_080f7cb4|03000040|REF_REUSE|03000040|gPrng|lit_gprng_7cb4|080f7c1e|Shared IWRAM base. Load the OBJ shadow pointer at offset 0x1bc.|
|080f7cb8|DWORD_080f7cb8|000003ff|EQ_REUSE|-|OAM_ATTR2_CHARNAME_MASK|lit_oam_attr2_charname_mask_7cb8|080f7c36|Keep the low ten bits of the base plus the derived tile offset.|
|080f7cbc|DWORD_080f7cbc|fffffc00|EQ_REUSE|-|OAM_ATTR2_CHARNAME_CLEAR|lit_oam_attr2_charname_clear_7cbc|080f7c3c|Clear attr2 bits 9:0 before inserting the tile number.|
|080f7d54|DWORD_080f7d54|06010000|REF_ADD|06010000|OBJ_TILE_VRAM_BASE|lit_obj_tile_vram_base_7d54|080f7d3e|Add the destination slot times 32 for the tile section upload.|
|080f7d7c|DWORD_080f7d7c|06010000|REF_ADD|06010000|OBJ_TILE_VRAM_BASE|lit_obj_tile_vram_base_7d7c|080f7d66|Add the destination slot times 32 before the row copy or clear.|
|080f7da0|DWORD_080f7da0|05000200|REF_ADD|05000200|OBJ_PALRAM_BASE|lit_obj_palram_base_7da0|080f7d8a|Add the OBJ palette bank index times 32 for the color upload.|
|080f81e4|DAT_080f81e4|09e4f564|REF_ADD|09e4f564|aob_invalid_shape_assert_zero|lit_aob_invalid_shape_assert_zero_81e4|080f8146|Assertion expression for an unsupported AOB shape and size code.|
|080f81e8|DAT_080f81e8|06010000|REF_ADD|06010000|OBJ_TILE_VRAM_BASE|lit_obj_tile_vram_base_81e8|080f81ae|Destination base for contiguous AOB tile copies.|
|080f829c|DAT_080f829c|06010000|REF_ADD|06010000|OBJ_TILE_VRAM_BASE|lit_obj_tile_vram_base_829c|080f81fa|Destination base for AOB tile rows spaced 0x400 bytes apart.|
|080f82a0|DAT_080f82a0|000001ff|EQ_REUSE|-|OAM_ATTR1_X_MASK|lit_oam_attr1_x_mask_82a0|080f8272|Keep the low nine bits of the OBJ X coordinate.|
|080f83a0|DAT_080f83a0|000001ff|EQ_REUSE|-|OAM_ATTR1_X_MASK|lit_oam_attr1_x_mask_83a0|080f8368|Keep the low nine bits of the OBJ X coordinate.|

## 目标及常量

|地址|旧原生主名|目标原生主名|原生入边数|
|---|---|---|---:|
|03000040|gPrng|gPrng|475|
|030001fc|gOamWriteBufferPtr|gOamWriteBufferPtr|85|
|05000200|OBJ_PALRAM_BASE|OBJ_PALRAM_BASE|36|
|050003e0|obj_palette_bank_15|obj_palette_bank_15|7|
|06010000|OBJ_TILE_VRAM_BASE|OBJ_TILE_VRAM_BASE|61|
|06014000|AOB_CARD_TILE_VRAM|AOB_CARD_TILE_VRAM|100|
|080f76a4|switchD_080f7698::switchdataD_080f76a4|switchD_080f7698::switchdataD_080f76a4|1|
|080f76bc|switchD_080f7698::caseD_0|switchD_080f7698::caseD_0|4|
|080f76cc|switchD_080f7698::caseD_3|switchD_080f7698::caseD_3|3|
|080f76dc|switchD_080f7698::caseD_5|switchD_080f7698::caseD_5|2|
|09e4f498|s_OBJANIME_LoadANO:Use_%d_-_%d_09e4f498|objanime_load_ano_usage_format|1|
|09e4f4b8|s_opdobj_c_filename|s_opdobj_c_filename|17|
|09e4f4cc|assert_ptnno_aob_ptnsect_header_p_ptn|assert_ptnno_aob_ptnsect_header_p_ptn|2|
|09e4f500|assert_anmno_aob_anmsect_header_p_anm|assert_anmno_aob_anmsect_header_p_anm|2|
|09e4f534|assert_pwork_canmwait_0|assert_pwork_canmwait_0|2|
|09e4f548|assert_pwork_canmcrntfrm_frmnum|assert_pwork_canmcrntfrm_frmnum|2|
|09e4f564|DWORD_09e4f564|aob_invalid_shape_assert_zero|5|

09e4f498 和 09e4f564 两个 DEFAULT 主名换为 USER 主名。其他目标沿用原生 ID、命名空间、主次关系和类型。GNU 展开 switch 命名空间时将双冒号写为双下划线。旧动态字符串名中的两个下划线相邻符号与百分号按原生原文匹配。新增 RAM 别名、常量定义均为 0。下表为现有常量的复用路径。

|复用常量|值|现有路径|
|---|---|---|
|OAM_ATTR1_X_CLEAR|0xfffffe00|constants/oam_attr.inc|
|OAM_ATTR1_X_MASK|0x000001ff|constants/oam_attr.inc|
|OAM_ATTR2_CHARNAME_MASK|0x000003ff|constants/oam_attr.inc|
|OAM_ATTR2_CHARNAME_CLEAR|0xfffffc00|constants/oam_attr.inc|
|OBJ_SHAPE_SIZE_HORIZONTAL_32X8|0x00004040|constants/card_info.inc|
|OAM_PACKED_TALL_16X32_ATTR|0x00008080|constants/duel_field.inc|
|PACK_OUTLINE_OBJ_32X64_PACKED_ATTR|0x000080c0|constants/card_info.inc|
|OBJ_SHADOW_RESET_MARKER_OFFSET|0x00000401|constants/card_info.inc|

constants/oam_attr.inc:10–11,18–19 分别定义 attr2 的十位 tile 号和 attr1 的九位 X。0xfffffc00 在 080f78e2、7a8c、7c3c 作用于 attr2，0xfffffe00 在本段清除 X 域，均按 OAM 字段复用。card_info.inc:2268,2335,2991 及 duel_field.inc:776 为上一段已核对的 shape/size 码和矩阵号偏移。080f74cc 的同一掩码也用于 8bpp tile 号。0x4040 在此参与尺寸比较，不使用 OPP_WIN_SPRITE_OFFSCREEN_XY。0x8080 取通用尺寸名。0x80c0 既有常量的值和形状字段相同，局部槽仅记 32x64。+0x401 在 080f4b38、080f5f24 已对应同一控制字节，080f7480..7486 将其左移 9 并入 attr1，080f74b4..74b8 将其加一。

gPrng 和 gOamWriteBufferPtr 在 constants/iwram.inc:7,31，前者加 0x1bc 即后者。080f7cac 直接载入指针槽地址，其余 gPrng 槽逐次构造该偏移。constants/gba_mem.inc:11,13,60,251 的 OBJ_PALRAM_BASE、OBJ_TILE_VRAM_BASE、AOB_CARD_TILE_VRAM、obj_palette_bank_15 都有同址 USER 标识。06014000 在本段为位图模式下 OBJ 页的清除起点，050003e0 为第 15 个从 0 编号的 OBJ 调色板 bank，具体使用者是 ANO 加载例程。

## 内联跳表与既有断言槽

asm/21_font_title_scene.s:7299–7369 的 080f767c 只读取 DISPCNT，080f7688..768e 对其低三位做无符号上界 5 检查，6、7 跳 080f76e6。080f7690..7696 将模式乘四加表基址，080f7698 的半字 0x4687 为 MOV PC,r0，六项均为真实偶地址。080f76a0 的 GNU 表达式精确为 switchD_080f7698__switchdataD_080f76a4。若中间导出给出数字，则仅在该槽或下列六项核对地址和原 u32 后把 .word 恢复为审定符号，保留地址与原字节注记。

|槽|模式|原值及目标|原入边 PC|GNU 表达式|
|---|---:|---|---|---|
|080f76a4|0|080f76bc|080f7696|switchD_080f7698__caseD_0|
|080f76a8|1|080f76bc|-|switchD_080f7698__caseD_0|
|080f76ac|2|080f76bc|-|switchD_080f7698__caseD_0|
|080f76b0|3|080f76cc|-|switchD_080f7698__caseD_3|
|080f76b4|4|080f76cc|-|switchD_080f7698__caseD_3|
|080f76b8|5|080f76dc|-|switchD_080f7698__caseD_5|

六项原生类型全部 /pointer，逐项保持唯一 operand 0 primary DEFAULT DATA 和原值。表首 ANALYSIS 标签 ID 3089 保留 080f7696 operand 1 的 ANALYSIS DATA，再接 080f76a0 新增的 DATA。其余五槽没有原生符号和入边。080f76bc 上 caseD_0/1/2 的 ID 为 3082/3083/3084，080f76cc 上 caseD_3/4 为 3085/3086，080f76dc 上 caseD_5 为 3087。三址分别保留 caseD_0、caseD_3、caseD_5 为主，均保留来自 080f7698 的 operand -1 ANALYSIS COMPUTED_JUMP，只有首条为 primary。函数 080f7674 的四个既有 body 区间为 [7674,769a)、[76bc,76c8)、[76cc,76d8)、[76dc,76fe)，前缀 080f。switch 表及其他字面量继续位于函数体空隙内。

八个既有 /undefined4 断言槽原名、EOL 和 .word 值表达式均保留。每项保留原有 USER_DEFINED operand 0 primary DATA 和表列读者。asm/rom.s:2188–2200 已有五个实际字符串标签。080f7f88 被两个 PC 读取。

|槽|既有主名|原值及目标|GNU 表达式|读槽 PC|
|---|---|---|---|---|
|080f7e40|resolve_aob_pattern_entry_ptr_s_opdobj_c_filename|09e4f4b8|s_opdobj_c_filename|080f7e24|
|080f7e44|resolve_aob_pattern_entry_ptr_assert_ptnno_aob_ptnsect_header_p_ptn|09e4f4cc|assert_ptnno_aob_ptnsect_header_p_ptn|080f7e26|
|080f7ea4|init_aob_ctx_with_anm_entry_s_opdobj_c_filename|09e4f4b8|s_opdobj_c_filename|080f7e6c|
|080f7ea8|init_aob_ctx_with_anm_entry_assert_anmno_aob_anmsect_header_p_anm|09e4f500|assert_anmno_aob_anmsect_header_p_anm|080f7e6e|
|080f7f88|tick_aob_frame_counter_s_opdobj_c_filename|09e4f4b8|s_opdobj_c_filename|080f7f2e,080f7f4e|
|080f7f8c|tick_aob_frame_counter_assert_pwork_canmwait_0|09e4f534|assert_pwork_canmwait_0|080f7f30|
|080f7f90|tick_aob_frame_counter_assert_pwork_canmcrntfrm_frmnum|09e4f548|assert_pwork_canmcrntfrm_frmnum|080f7f50|
|080f81e0|render_aob_frame_to_oam_s_opdobj_c_filename|09e4f4b8|s_opdobj_c_filename|080f8140|

## R7 外部数据

### asm/rom.s，旧 0x1E4F496 长 0x22

```asm
    .incbin "roms/2343.gba", 0x1E4F496, 0x2
objanime_load_ano_usage_format:
    .asciz "OBJANIME_LoadANO:Use %d - %d\n"
    .zero 2
```

asm/rom.s:2187 的旧段起止为 [09e4f496,09e4f4b8)。前两个零字节承接既有启动日志，09e4f498 开始 30 B 含换行和 NUL，09e4f4b6..4b7 是末尾两零。全 ROM 窗口仅 080f77b4→09e4f498 一个匹配。保留原生 ds 字符串和 080f7792 的 ANALYSIS PARAM，新增 080f77b4 DATA。080f7794 取初始 tile 基号、080f7796 取累计到末端的下一编号，080f7798 调用 suppress_display_output。

### asm/rom.s，旧 0x1E4F564 长 0x11C0

```asm
aob_invalid_shape_assert_zero:
    .asciz "0"
    .zero 2
    .incbin "roms/2343.gba", 0x1E4F568, 0x11BC
```

asm/rom.s:2201，09e4f564 原字节 30 00 00 00。080f8140..814a 的无效形状路径传 system/s_opdobj.c、0x14c、字符串指针和 1 给 suppress_assert_report，沿用 asm/rom.s:2128–2130 的同类文本布局。原生保留原有 ddw 30h 单位和所有 5 个 ANALYSIS PARAM，新增 080f81e4 DATA。四个字节范围全 ROM 窗口恰有 080f81e4、080f8630、080f8900、080f8c18、080f8eec 五个偶值，无其他内部落点。既有 PARAM 来源分别是 080f8146、080f8588、080f88b8、080f8b78、080f8dfe。末四个池槽仍归各自地址段，若完整中间导出因新主名改变拼写，只允许在上述四址核对值为 09e4f564 后保留原来的跟踪源码。后缀由 09e4f568 开始，原样至 09e50724。

两处新切区域合计 32 B 字符串正文及终止字节，另有 4 B 尾对齐。两旧 anchor 按上述 GNU 声明回拼后长度、字节完全一致。对 [09e4f496,09e4f568) 全 ROM 扫描共 19 个窗口，除上述 6 个和 8 个既有断言槽外，080f862c、080f88f8、080f8c10、080f8ee8 复用 09e4f4b8，09f86898→09e4f4cc 属高熵尾区字节偶合。无新资产生成器或派生数据变动。

## R5 函数名与调用

21 个原生函数保持 ID、入口、函数体及原有签名类型。12 个有明确职责订正的函数按下表改名，doc/dev/naming-proposals.csv 同入口只更新当前名称。其余九个函数保名，plate 依据实际代码更新。置信度 high。

|入口|旧名|新名|直接 BL / 奇址入边|理由|
|---|---|---|---|---|
|080f72e8|write_oam_sprite_entry_by_flip_mode|append_centered_8bpp_obj_affine_matrix|2 / 0|080f7340..744e 选择 12 种尺寸，080f7468..74a2 强制 0x2300、合成 attr2、传四个矩阵系数。|
|080f7528|write_tile_rows_to_vram_by_mode|write_tile_rows_with_source_stride|2 / 0|080f7532..755c 第五参乘 32 决定源步长。两个调用现场的第五参分别为 3 和 16。|
|080f75dc|copy_bg_tile_to_vram_slot|copy_obj_tile_between_slots|1 / 0|080f75e2..75ee 两个槽同以 06010000 为基址，各乘 32，复制 32 B。|
|080f75fc|zero_bg_tile_vram_slot|clear_obj_tile_slot|0 / 0|080f7600..7608 用 06010000 加 r0 槽偏移清 32 B。|
|080f7614|copy_bg_tile_block_to_vram|copy_obj_tile_rect_between_slots|0 / 0|080f7644..7656 构造两套 OBJ 槽号，调用 75dc 逐 tile 复制。|
|080f7674|reset_display_and_obj_vram|reset_obj_palette_vram_and_list|23 / 0|080f767c 只读 DISPCNT，080f7684、76c2、76d2、76e2 清 OBJ 资源，080f76f4 初始化列表。|
|080f7708|init_anim_state_with_ptnsect|load_ano_into_obj_state|0 / 0|080f7724..778e 上传 ANO 调色板和图块并定位帧流，080f7792 的日志明确指示 LoadANO。|
|080f77fc|tick_anim_frame_to_oam_by_flag|tick_ano_frame_with_xy_offsets|0 / 0|080f784e..785c 每个图元读编号和两坐标，080f7880、789a 加调用方偏移。|
|080f79b0|tick_anim_frame_to_oam_by_ptr|tick_ano_frame_at_xy|0 / 0|080f7a08..7a10 每个图元仅读编号，固定坐标来自 r0、r1，r3 在 080f7b44..7b48 仅作是否推进的测试。|
|080f7d34|copy_anim_frame_to_bg_vram_slot|copy_tile_section_to_obj_vram|0 / 0|080f7d38..7d4c 从资源的 +0xc 相对偏移找到 tile 段，目标是 06010000 加槽偏移。|
|080f7d58|copy_tile_row_to_bg_vram|copy_tile_rows_to_obj_vram|0 / 0|080f7d62..7d72 向 06010000 加槽偏移写多行，宽高来自 r2 的两个字节。|
|080f7da4|init_aob_ctx_from_ptnsect|init_aob_ctx_from_resource|15 / 0|080f7db2..7dbc 读取资源头 +8 相对偏移并保存整个资源指针，080f7e16..7e1a 再以头部 +0 找到 PTN。|

43 个真实 BL 的操作数随动。原生保留其 CALL 边和编码。其余 212 个 BL 仍指向原函数名。080c400c 同行的旧 token 另计入 EOL。

|BL PC|旧操作数|新操作数|源码位置|
|---|---|---|---|
|0801d48c|reset_display_and_obj_vram|reset_obj_palette_vram_and_list|asm/01_vija_scene_text.s:1233|
|08023b8c|reset_display_and_obj_vram|reset_obj_palette_vram_and_list|asm/01_vija_scene_text.s:14222|
|080286ac|reset_display_and_obj_vram|reset_obj_palette_vram_and_list|asm/01_vija_scene_text.s:24530|
|0802b5ac|reset_display_and_obj_vram|reset_obj_palette_vram_and_list|asm/01_vija_scene_text.s:30648|
|0802cc92|reset_display_and_obj_vram|reset_obj_palette_vram_and_list|asm/02_text_lp_fieldspell.s:1342|
|0802d096|reset_display_and_obj_vram|reset_obj_palette_vram_and_list|asm/02_text_lp_fieldspell.s:1884|
|0802de3e|init_aob_ctx_from_ptnsect|init_aob_ctx_from_resource|asm/02_text_lp_fieldspell.s:3716|
|080bc9ce|init_aob_ctx_from_ptnsect|init_aob_ctx_from_resource|asm/15_equip_target_summon_zoom.s:16293|
|080bc9f0|init_aob_ctx_from_ptnsect|init_aob_ctx_from_resource|asm/15_equip_target_summon_zoom.s:16308|
|080bea5a|init_aob_ctx_from_ptnsect|init_aob_ctx_from_resource|asm/15_equip_target_summon_zoom.s:20510|
|080becfc|write_oam_sprite_entry_by_flip_mode|append_centered_8bpp_obj_affine_matrix|asm/15_equip_target_summon_zoom.s:20854|
|080bee66|init_aob_ctx_from_ptnsect|init_aob_ctx_from_resource|asm/15_equip_target_summon_zoom.s:21039|
|080bf648|init_aob_ctx_from_ptnsect|init_aob_ctx_from_resource|asm/15_equip_target_summon_zoom.s:22069|
|080bf872|init_aob_ctx_from_ptnsect|init_aob_ctx_from_resource|asm/15_equip_target_summon_zoom.s:22351|
|080bfe78|init_aob_ctx_from_ptnsect|init_aob_ctx_from_resource|asm/15_equip_target_summon_zoom.s:23166|
|080c0d06|init_aob_ctx_from_ptnsect|init_aob_ctx_from_resource|asm/15_equip_target_summon_zoom.s:25085|
|080c1b38|init_aob_ctx_from_ptnsect|init_aob_ctx_from_resource|asm/16_duelfield_zone.s:899|
|080c28a6|init_aob_ctx_from_ptnsect|init_aob_ctx_from_resource|asm/16_duelfield_zone.s:2660|
|080c318a|init_aob_ctx_from_ptnsect|init_aob_ctx_from_resource|asm/16_duelfield_zone.s:3859|
|080c400c|write_oam_sprite_entry_by_flip_mode|append_centered_8bpp_obj_affine_matrix|asm/16_duelfield_zone.s:5819|
|080c611e|write_tile_rows_to_vram_by_mode|write_tile_rows_with_source_stride|asm/16_duelfield_zone.s:10169|
|080c87cc|init_aob_ctx_from_ptnsect|init_aob_ctx_from_resource|asm/16_duelfield_zone.s:15350|
|080c8f7c|init_aob_ctx_from_ptnsect|init_aob_ctx_from_resource|asm/16_duelfield_zone.s:16375|
|080cc91a|reset_display_and_obj_vram|reset_obj_palette_vram_and_list|asm/17_duelfield_pack_frame.s:1365|
|080dc4c8|init_aob_ctx_from_ptnsect|init_aob_ctx_from_resource|asm/18_pack_card_info.s:13349|
|080dc504|write_tile_rows_to_vram_by_mode|write_tile_rows_with_source_stride|asm/18_pack_card_info.s:13381|
|080dd758|reset_display_and_obj_vram|reset_obj_palette_vram_and_list|asm/18_pack_card_info.s:15772|
|080ddcd4|reset_display_and_obj_vram|reset_obj_palette_vram_and_list|asm/18_pack_card_info.s:16519|
|080e1e54|reset_display_and_obj_vram|reset_obj_palette_vram_and_list|asm/19_pack_eligibility_anim.s:5555|
|080e6328|reset_display_and_obj_vram|reset_obj_palette_vram_and_list|asm/19_pack_eligibility_anim.s:14596|
|080ebb50|reset_display_and_obj_vram|reset_obj_palette_vram_and_list|asm/20_anim_jp_tileblit.s:5538|
|080ec218|reset_display_and_obj_vram|reset_obj_palette_vram_and_list|asm/20_anim_jp_tileblit.s:6406|
|080f7656|copy_bg_tile_to_vram_slot|copy_obj_tile_between_slots|asm/21_font_title_scene.s:7281|
|080fa6d0|reset_display_and_obj_vram|reset_obj_palette_vram_and_list|asm/21_font_title_scene.s:14426|
|080fb190|reset_display_and_obj_vram|reset_obj_palette_vram_and_list|asm/21_font_title_scene.s:15857|
|080fbe74|reset_display_and_obj_vram|reset_obj_palette_vram_and_list|asm/21_font_title_scene.s:17274|
|080fbf2c|reset_display_and_obj_vram|reset_obj_palette_vram_and_list|asm/21_font_title_scene.s:17375|
|081048d8|reset_display_and_obj_vram|reset_obj_palette_vram_and_list|asm/22_cardlist_scene.s:14417|
|081049e2|reset_display_and_obj_vram|reset_obj_palette_vram_and_list|asm/22_cardlist_scene.s:14551|
|08108676|reset_display_and_obj_vram|reset_obj_palette_vram_and_list|asm/23_sound_cardlist_libc.s:1833|
|081089e6|reset_display_and_obj_vram|reset_obj_palette_vram_and_list|asm/23_sound_cardlist_libc.s:2326|
|08108bca|reset_display_and_obj_vram|reset_obj_palette_vram_and_list|asm/23_sound_cardlist_libc.s:2580|
|0810ae30|reset_display_and_obj_vram|reset_obj_palette_vram_and_list|asm/23_sound_cardlist_libc.s:7252|

## R6 消费者证据

以下各项均为 high，地址省略的高四位为 080f，行号按 asm/21_font_title_scene.s 的基线。

### 仿射 OBJ

6768–7034 行。72f4..7306 将 r2、r3 保存在 r9、r10，r1 高半字保存在 r12。732e、733a 在影子计数恰为 128 或 32 时返回。按 ROM 半字从 7340 复算十二条成功分支到 744e，低 16 位精确匹配时分别扣除名义宽高的一半。0001、0100、0401、1000、2000、4041、80c1、c000、ffff 走默认分支，坐标直接合流。7468..7470 将 0x2300 并入 attr0。7488..7496 从 r1 高半字保留 priority bits 11:10，将低九位 tile 乘二。749e..74a2 将 r2/r3 的两对高、低半字交给 080f6144 写 PA、PB、PC、PD。080becfc 和 080c400c 的实际入参均有打包系数，见 asm/15_equip_target_summon_zoom.s:20842–20854 与 asm/16_duelfield_zone.s:5807–5819。

|低半字|名义尺寸|分支首址|
|---|---|---|
|0000|8x8|080f73b8|
|0040|16x16|080f73e6|
|0080|32x32|080f741c|
|00c0|64x64|080f743e|
|4000|16x8|080f73da|
|4040|32x8|080f7402|
|4080|32x16|080f740e|
|40c0|64x32|080f7430|
|8000|8x16|080f73c2|
|8040|8x32|080f73ce|
|8080|16x32|080f73f4|
|80c0|32x64|080f742a|

### 行复制和 OBJ 存储

7037–7369 行。74d4 与 7528 的 r0 为目标，r1 为源，r2、r3 的低半字是每行 tile 数、行数。74e0 与 753e 形成 u16(r2)*32 字节，目标始终跨 0x400。74fa 采用紧排列源，7532、7548、755c 则采用第五参低半字乘 32 的源步长。080c6114..611e 给 1×2、步长 3，080dc4fc..c504 给 8×6、步长 16。源空按相同行宽清零。字节单位由 1723–1756 行的 zero_fill_by_halfword、zero_fill_halfword_wrapper 和 copy_bytes_by_halfword 确认。

758c 的 r2 资源首半字是颜色数 n，颜色自 +8 开始，+8+2n 的半字是 tile 数，+16+2n 是 tile 数据。75a8..75c6 先拷图块后拷颜色，75ca 返回 tile 数。75dc、75fc 操作单个 32 B OBJ tile。7614 按 r2 高字节行数、低字节列数循环，目标和源偏移均为 32*row+column，行列数分别由 7630 和 7636..7638 提取。7674 先清 0x200 B OBJ 调色板，模式 0..2 清 06010000 起 0x8000 B，模式 3..5 清 06014000 起 0x4000 B。模式 6、7 直接进入 76e6。只有非零 r0 替换 [gPrng+0x1bc]，所有模式均调用 init_scene_obj_list。

### ANO 与资源段

7391–8303 行。7708 的 r0 是 ANO 数据，r1 是 state。7724..772a 拷首 32 B 到 OBJ bank 15，7730..773a 读 +0x20 的块数 n，跨过 n 个四字节描述符。774c..777c 依次读取块长度半字并上传其后 length*32 字节，从 state+8 的 tile 号开始。777e..778e 与 77b8..77f2 将帧数写至 state+0xa，帧号清零到 +0xc，+4 指向帧流。77b8 重新按块长跳过数据，无 VRAM 写入。

三条 tick 均先比较 state+0xc 与 +0xa，超界调用 77b8 并返回。正常路径 OR DISPCNT 的 0x40，选择 OBJ 一维映射。读 [state+4] 所指帧的首半字到 +0x10，从影子第 0 项起每 8 B 写入。77fc 每图元取三个半字 (id,x,y)，与 r0、r1 相加。79b0 和 7b64 每图元只读编号，前者直接用 r0、r1，后者用打包 r0，并以 7c72..7c84 将 r3 bit 0 放入 attr1 bit 12。7990..799c 与 7b44..7b52 测 r3，7d14..7d22 测 r2，非零才更新帧流指针和帧号。

78b2..78c4、7a5c..7a6e、7c0a..7c1c 均按长度遍历至 id 对应的块，再用 id * 该块长度 + state 的起始 tile 号，截取十位写 attr2。三处均清 attr0 bit 13、置调色板 15、清优先级；后两例还清 attr0 形状两位。描述符首半字只在恰为 0000、4000、8000、c000 时覆盖 attr1 的尺寸两位。8306–8390 行中的 7d34 和 7d80 则使用资源起点加 +0xc 或 +8 处的相对偏移，取子段首半字为数量，数据从该段 +4 开始，单位分别为 32 B 和 2 B。7d58 将 r2 低字节作为宽、高八位中的 bits 15:8 作为行数传给 74d4。

### AOB

8394–8720 行。7da4 先清 0x14 B 上下文。r1 是完整 AOB 资源基址，7db2..7db4 通过 +8 取得相对段，7e16..7e1a 通过 +0 取得 PTN，7e5a..7e5e 通过 +4 取得 ANM。以 asm/02_text_lp_fieldspell.s:3711–3716,3794–3797 的 09899838 为例，头四字为 0x10、0x334、0、0，PTN 数量在 +0x10 等于 24。080dc4c8 所传 09ceb210 的前两字为 0x10、0x634，PTN 数量为 46。当 +8 偏移为零时，7dd4 仍从资源起点取半字比较 16。7e0c 与 7e48 以段首 +4 开始的 u32 相对表取项，越界均报告后继续。7e48 用 ctx+0x13 bit 3 决定首末帧，bit 4 决定固定等待或按 ctx+0xe 除帧时长，结果至少 1。7f08 将 ctx+0x12 bit 5 视为结束标记，bit 4 决定是否循环。7f70..7f76 对递减的低字节做有符号负值检查。

8721–9220 行。8000 读 ctx+4 当前 PTN，按 count 倒序处理从 PTN+4 起的 8 B 记录。8028..8058 以 ctx+0x13 bits 2:1 形成 attr0 bits 11:10，以 ctx+0x12 bit 7 决定是否 OR 0x2000，低四位提供调色板，r3 低字节左移 10 后参与 attr2。805a..8064 测 ctx+0x12 bit 6。清位时，8096..814a 从记录 +6 取 0xf0，十二个有效码为 00/40/80/c0、10/50/90/d0、20/60/a0/e0，其余走断言。8150..8166 按 bit 7 把 8bpp 源宽度加倍，按 32 B 单位累计 tile 数。81a2..81c0 连续拷贝或 81ec..8232 逐行按 0x400 目标间隔拷贝，依据 ctx+0x13 bit 0。8294..82ac 相应推进面积或行宽。置位时，82e2..8306 使用 ctx 起始 tile + 32*高字节 + 低字节，8bpp 时再加低字节，沿 838e 返回 0。两条路径都以 r2 的低两位异或记录翻转标记后写入 attr1，并在 8284 或 837a 调用 push_oam_entry_to_aob_slot。R8 以实际数据格式、地址、字段和复制单位检查。本段结论限定在指令写入与参数映射，历史 SB-OAM 运行时 bit 13 项保留。 [共享记录](backlog.md)

## 段外依赖

原生全库 EOL 有 10 个现有命中。080cca04、080cca0c、080e624c 全指保名的 tile_2d_row_copy，维持原文。下列七项以新 ASCII 正文替换。0802dee0 已据头偏移改称资源头。080c400c 按指令 EOL 正文写入，导出时沿用原分隔符。其他五项只改旧名称。

|地址|新 ASCII EOL|
|---|---|
|0802dee0|AOB resource header passed to init_aob_ctx_from_resource.|
|080c400c|Draw via append_centered_8bpp_obj_affine_matrix with packed coefficients.|
|080d6d28|Pack-scene OBJ-list storage: reset_obj_palette_vram_and_list installs this pointer at gPrng+0x1bc; card-info entry saves it for restoration.|
|080ddd0c|Existing OBJ-list EWRAM buffer supplied to reset_obj_palette_vram_and_list.|
|080e6394|Existing scene work area supplied to reset_obj_palette_vram_and_list.|
|080ebbc4|State argument to reset_obj_palette_vram_and_list.|
|080ec274|State argument to reset_obj_palette_vram_and_list.|

正式定义的说明中仅 constants/ewram.inc:256 有一处同名依赖，按完整 token 更新。现有 .equ 名称和值保留。

|路径|旧 token|新 token|次数|
|---|---|---|---:|
|constants/ewram.inc|reset_display_and_obj_vram|reset_obj_palette_vram_and_list|1|

12 处段外原生 plate 见下文。其中 08023b6c、08028694、0802d074、080fa68c 订正 OBJ 地址与单位。08023bbc..23bd8、080286dc..286f8、0802d0c6..2d0e6 均按 0x8000、0x2000、0x8000 字节清除 06004000、06000000、06010000。0802d0b0..2d0bc 从 0x207 加 0xfd 得 BG3CNT=0x304。080fa724..a72c 取 080fa7b8 的 06010000 为目标和 080fa7bc 的 09ccd2b0 为源。另四处订正调用、寄存器、循环和状态字段。080fbe2c 的标志顺序见 asm/21_font_title_scene.s:17240–17292，调用者见 asm/22_cardlist_scene.s:5–30。080fbf18 的 BG 写入、标题串、20×30 地图和 2×5 图标见 asm/21_font_title_scene.s:17372–17426、17463–17531、17542–17588、17648–17720、17721–17853。081085d0 和 081089d8 的分派、公共枚举与状态写回见 asm/23_sound_cardlist_libc.s:1684–1699、1730、1750–1890、2320–2439。原 ROM 两个表槽 09e60a64→081085d1 和 09e60a80→081089d9 仅作证据，原生 DATA 不变。余下 0802cc68、080dc4b0、080dc4ec、080fa4d8 四处按完整标识符替换，原有分行规范为 LF。旧名称依赖只涉及随动调用、注释、文档和命名 CSV。

doc/dev/eval/ 下与 33 个原生 plate 同址且已有 .plate.txt 的 22 处为 08023b6c, 08028694, 0802d074, 080dc4b0, 080dc4ec, 080f758c, 080f75dc, 080f75fc, 080f7614, 080f7708, 080f77b8, 080f77fc, 080f79b0, 080f7b64, 080f7d34, 080f7d58, 080f7d80, 080fa68c, 080fbe2c, 080fbf18, 081085d0, 081089d8，以原生新正文同步。另有六份旧名称只存在于 eval 文件，表中列旧 token 命中次数，应用文末六个独立 eval 小节的完整正文。历史评分、proposal、review 维持原记录。

|已有文件|旧名|现名|旧名次数|
|---|---|---|---:|
|doc/dev/eval/080be9bc.plate.txt|init_aob_ctx_from_ptnsect|init_aob_ctx_from_resource|1|
|doc/dev/eval/080dd748.plate.txt|reset_display_and_obj_vram|reset_obj_palette_vram_and_list|1|
|doc/dev/eval/080ddcc4.plate.txt|reset_display_and_obj_vram|reset_obj_palette_vram_and_list|1|
|doc/dev/eval/080e1e3c.plate.txt|reset_display_and_obj_vram|reset_obj_palette_vram_and_list|1|
|doc/dev/eval/080e6310.plate.txt|reset_display_and_obj_vram|reset_obj_palette_vram_and_list|1|
|doc/dev/eval/080ebb38.plate.txt|reset_display_and_obj_vram|reset_obj_palette_vram_and_list|1|

## R5 ASCII plate

以下正文对应本段 21 个入口及 12 个段外依赖。

### 080f72e8 append_centered_8bpp_obj_affine_matrix

```text
Append a double-size affine 8bpp OBJ. Take packed XY from r0 and subtract half the nominal dimensions on an exact shape/size match in u16(r1). OR 0x2300 into attr0. From the high half of r1 keep priority bits 11:10 and double the low nine tile bits for attr2. Take PA and PB from the high and low halves of r2, then PC and PD from the high and low halves of r3. Return if the OBJ count is 128 or the matrix count is 32. On success advance both counts.
```

### 080f74d4 tile_2d_row_copy

```text
Copy u16(r3) rows from r1 to r0, each u16(r2) times 32 bytes. Advance the destination by 0x400 bytes per row and the source by the row byte count. A null source clears the destination rows. A zero row count performs no writes.
```

### 080f7528 write_tile_rows_with_source_stride

```text
Copy u16(r3) rows from r1 to r0, each u16(r2) times 32 bytes. Advance the destination by 0x400 bytes and the source by 32 times the low halfword of the fifth argument per row. A null source clears the destination rows. A zero row count performs no writes.
```

### 080f758c upload_sprite_tile_and_palette

```text
Read the color count n at resource r2 and the tile count at r2+8+2*n. Copy the tiles at r2+16+2*n to OBJ VRAM at tile u16(r1), using 32 bytes per tile. Copy n colors from r2+8 to OBJ palette RAM at color index u16(r0). Return the tile count.
```

### 080f75dc copy_obj_tile_between_slots

```text
Copy one 32-byte tile from OBJ slot u16(r1) to OBJ slot u16(r0). Both indices are relative to 0x06010000.
```

### 080f75fc clear_obj_tile_slot

```text
Clear 32 bytes at 0x06010000 plus 32 times the low halfword of r0.
```

### 080f7614 copy_obj_tile_rect_between_slots

```text
Copy a rectangle of OBJ tiles from slot u16(r1) to slot u16(r0) in forward row order. Use bits 7:0 of r2 for columns and bits 15:8 for rows. Both grids use a 32-slot row stride. Call copy_obj_tile_between_slots once per tile with the computed 16-bit slot indices.
```

### 080f7674 reset_obj_palette_vram_and_list

```text
Read the DISPCNT mode and clear 0x200 bytes of OBJ palette RAM. Clear 0x8000 bytes at 0x06010000 in modes 0 through 2 or 0x4000 bytes at 0x06014000 in modes 3 through 5. Modes 6 and 7 skip the tile clear. Install r0 as the OBJ shadow pointer when nonzero, then call init_scene_obj_list in every mode.
```

### 080f7708 load_ano_into_obj_state

```text
Load the ANO resource in r0 into state r1. Enable 1D OBJ mapping and copy the first 32 bytes to OBJ palette bank 15. Read the block count at offset 0x20 and skip four descriptor bytes per block. Upload each length-prefixed block in 32-byte units starting at the tile number in state+8. Rewind to the first frame and pass the starting and next free tile indices to the diagnostic stub.
```

### 080f77b8 seek_anim_frame_cursor

```text
Rewind ANO state r0. Read the block count from resource offset 0x20, skip its four-byte descriptors and walk each length-prefixed tile block. Store the frame count at state+0x0a, clear the frame index at +0x0c and point state+4 past the count at the first frame.
```

### 080f77fc tick_ano_frame_with_xy_offsets

```text
Read an ANO frame from state r2. Rewind and return if the frame index has reached the count. Enable 1D OBJ mapping and read an ID, X and Y halfword per sprite. Add r0 and r1 to its coordinates and update consecutive OBJ shadow slots from slot zero. Select 4bpp, palette 15 and priority zero. Use the ID and its block length to derive the tile number. Commit the next cursor and increment the frame index only when r3 is nonzero.
```

### 080f79b0 tick_ano_frame_at_xy

```text
Read an ANO frame from state r2. Rewind and return if the frame index has reached the count. Enable 1D OBJ mapping and read one ID halfword per sprite. Write consecutive OBJ shadow slots from slot zero at the common X and Y in r0 and r1. Select square 4bpp objects, palette 15 and priority zero. Derive the tile and size from each ID. Commit the next cursor and increment the frame index only when r3 is nonzero.
```

### 080f7b64 tick_anim_frame_to_oam_packed

```text
Read an ANO frame from state r1. Rewind and return if the frame index has reached the count. Enable 1D OBJ mapping and read one ID halfword per sprite. Write consecutive OBJ shadow slots at the common packed XY in r0, starting at slot zero. Select square 4bpp objects, palette 15 and priority zero. Put r3 bit 0 in attr1 bit 12. Commit the next cursor and increment the frame index only when r2 is nonzero.
```

### 080f7d34 copy_tile_section_to_obj_vram

```text
Add the word at resource r0+0x0c to r0 to locate the tile section. Use its first halfword as a count of 32-byte units and copy from section+4 to OBJ VRAM at tile u16(r1).
```

### 080f7d58 copy_tile_rows_to_obj_vram

```text
Copy tile rows from r0 to OBJ VRAM at tile u16(r1). Use bits 7:0 of r2 as the width in 32-byte units and bits 15:8 as the row count. Delegate to tile_2d_row_copy with a 0x400-byte destination stride. A null source clears the rows.
```

### 080f7d80 copy_anim_palette_to_obj_pal_slot

```text
Add the word at resource r0+8 to r0 to locate the palette section. Copy the number of colors in its first halfword from section+4 to OBJ palette RAM at 0x05000200 plus 32 times the low byte of r1.
```

### 080f7da4 init_aob_ctx_from_resource

```text
Clear the 0x14-byte AOB context in r0 and store resource base r1. Use the high half of r2 for the tile base and its low nibble for the palette. Set context byte 0x12 bit 7 when the halfword at r1 plus the relative offset stored at r1+8 exceeds 16. Copy r3 bit 0 to bit 6 of that byte. Set the timing byte at +0x0e to 1 and resolve pattern zero.
```

### 080f7e0c resolve_aob_pattern_entry_ptr

```text
Locate the pattern section through the first relative offset of the resource in context r0. Report a pattern index u16(r1) outside the count at system/s_opdobj.c line 188. Continue through the section-relative offset table at +4 and store the pattern address at context+4.
```

### 080f7e48 init_aob_ctx_with_anm_entry

```text
Select animation u16(r1) from the resource section referenced at offset 4. Report an out-of-range index at system/s_opdobj.c line 207 and continue. Store the entry at context r0+8. Start on the last frame when byte 0x13 bit 3 is set, otherwise on the first. Set the wait to at least one tick, copy r2 bit 0 to the loop flag in byte 0x12 bit 4, clear the finished flag and resolve the selected pattern.
```

### 080f7f08 tick_aob_frame_counter

```text
Return zero if context r0 is finished. Decrement the frame wait and return one while it remains nonzero. On expiry, step the frame index in the direction selected by byte 0x13 bit 3. Loop when byte 0x12 bit 4 is set, otherwise mark completion and return zero at the boundary. Reload a wait of at least one, resolve the next pattern and return one. The wait and index checks report at system/s_opdobj.c lines 241 and 245.
```

### 080f8000 render_aob_frame_to_oam

```text
Visit eight-byte records of the current AOB pattern in reverse order. Add the packed XY in r1, XOR the low two bits of r2 with the record flip bits and use r3 for the priority contribution. When context r0 byte 0x12 bit 6 is set, use resident tiles and return zero. Otherwise copy tiles to OBJ VRAM contiguously or by 0x400-byte rows according to byte 0x13 bit 0 and return the total in 32-byte units. Bit 7 of byte 0x12 selects 8bpp addressing. Send each entry to push_oam_entry_to_aob_slot.
```

### 08023b6c init_duel_field_icon_and_bg_vram

```text
Initialize duel field icons and background VRAM. Set gPrng+0x174 to 0x0601 and clear DISPCNT. Call reset_obj_palette_vram_and_list with gDuelDispCtx and install gVijaState through store_ewram_ctx_ptr_and_clear_mode_flags. Set BG0 through BG3, reset scroll and upload the common graphics. Clear 0x8000 bytes at 0x06004000, 0x2000 at 0x06000000 and 0x8000 at 0x06010000. Copy 32 palette bytes to 0x05000200 and four 16-tile rows to 0x06010200. Upload the background tiles, palettes and maps. Use copy_icon_tile_to_vram_row for the icon list, selecting gPlayerIcon for index 0x19.
```

### 08028694 init_pack_scene_vram_regs

```text
Initialize the pack scene display. Set gPrng+0x174 to 0x0601 and write zero to DISPCNT. Call reset_obj_palette_vram_and_list with gDuelDispCtx and install gVijaState through store_ewram_ctx_ptr_and_clear_mode_flags. Write 0x0004, 0x0105, 0x0206 and 0x0307 to BG0CNT through BG3CNT. Reset scroll and upload the common tiles and palette. Clear 0x8000 bytes at 0x06004000, 0x2000 at 0x06000000 and 0x8000 at 0x06010000.
```

### 0802cc68 init_card_name_result_screen

```text
Fully initialize the card-name result screen: validate card_id range, configure VRAM/BG registers, upload tiles and palette, init font buffer, render card name. r0=card_id [0x2711..0x2744]; validated as r0-0x2711 in [0..0x33], else return 0. Steps: clear DISPCNT, reset_obj_palette_vram_and_list, store_ewram_ctx_ptr_and_clear_mode_flags, set BG0-3CNT, reset_all_bg_scroll_regs_and_shadows, upload_pack_vram_and_palette, zero_fill_by_halfword (VRAM regions), copy_bytes_by_halfword (tiles/palette), load_bg_tiles_palette_and_tilemap_4bpp, setup_line_buf_pos_and_font, init_jp_font_linebuf_for_render, render_card_name_escape_to_line, commit_glyph_linebuf_to_sprite_vram_with_index. Returns 1 on success, 0 if card_id out of range. Side effects: DISPCNT=0, BG0CNT=0x5, BG1CNT=0x104, BG2CNT=0x8208, BG3CNT=0x407, VRAM/PAL. Constants: DISPCNT=0x04000000, card_id_adjust=-0x2711, max_adjusted=0x33, gPrng_slot_offset=0x174, VRAM_BG=0x06004000, PAL_BASE=0x05000220.
```

### 0802d074 init_campaign_bg_and_obj_vram

```text
Initialize the campaign opponent display in step 20. Set gPrng+0x174 to 0x0601 and clear DISPCNT. Call reset_obj_palette_vram_and_list with gDuelDispCtx and install gVijaState through store_ewram_ctx_ptr_and_clear_mode_flags. Set BG0CNT through BG3CNT to 0x0005, 0x0107, 0x0207 and 0x0304. Reset scroll and upload the common graphics. Clear 0x8000 bytes at 0x06004000, 0x2000 at 0x06000000 and 0x8000 at 0x06010000. Copy 32 OBJ palette bytes to 0x05000220 and 0x2000 bytes of OBJ tiles to 0x06010000. Upload nine BG palette banks, a 4bpp BG tile block and tilemap rows. Copy 32 palette bytes to 0x050001e0 and write 64 sequential halfwords starting at 0xf210 to 0x06001800.
```

### 080dc4b0 init_pack_card_slot_aob_from_ptn

```text
Initialize context r2 from pattern resource field7. Pass u16(r0)|(r1<<16) and flag1 to init_aob_ctx_from_resource. That helper sets the context palette from r0&15 and initially takes its tile base from u16(r1); afterward this wrapper overwrites ctx+0x10 with u16(r0). Set ctx+0x13 bit0 and bits2:1 to1. No animation variant is selected here.
```

### 080dc4ec write_pack_card_tile_rows_to_obj_vram

```text
Copy field7 tile data to OBJ_TILE_VRAM_BASE+32*r0 as eight tiles per row for six rows. write_tile_rows_with_source_stride advances destination rows1024 bytes and source rows16 tiles(512 bytes). When unsigned r1<=15, copy32 bytes from palette resource field7 to OBJ_PALRAM_BASE+32*r1.
```

### 080fa4d8 return_void_noop

```text
Release-build zero-argument no-op. Executes only bx lr. Four call sites invoke it immediately after suppress_display_output: play_attack_flip_card_display_effect, tick_sio_deck_sync_session, init_system_hardware_and_drivers, and load_ano_into_obj_state. Unlike suppress_assert_report, it has no prepared arguments.
```

### 080fa68c tick_pack_scene_init_sequence

```text
Run the pack scene setup phase selected by bits 13:6 of gPrng+0x206. Phase 0 resets the affine backgrounds, installs the shared context, calls reset_obj_palette_vram_and_list, uploads the common graphics, resets scroll and starts the fade with DISPCNT zero and BG0CNT set to 5. Phase 1 copies eight rows of 16 tiles from 0x09ccd2b0 to 0x06010000 with tile_2d_row_copy and renders the label text. These phases advance the field and return zero. Later phases OR 0x1100 into DISPCNT and return the result of tick_blend_step_by_delta with delta 4.
```

### 080fbe2c init_puzzle_scene

```text
Initialize the puzzle display. The caller init_puzzle_scene_or_pack_by_ewram_flag invokes this routine after a successful integrity check. Set the halfword at gPrng+0x174 to 1. Clear only bit 1 of the byte at 0x020297e4 with the mask -3, then replace bit 0 with the low bit returned by verify_puzzle_ewram_integrity. If that bit is zero, set bit 1. Call reset_affine_bg_matrix_and_scroll, store_ewram_ctx_ptr_and_clear_mode_flags(0x02029eb0), reset_obj_palette_vram_and_list(0x02039eb0), reset_all_bg_scroll_regs_and_shadows and apply_blend_fadeout_flat. Write 1 to BG2CNT.
```

### 080fbf18 init_pack_scene_vram_full

```text
Initialize the icon selection display. Call store_ewram_ctx_ptr_and_clear_mode_flags(0x02029eb0) and reset_obj_palette_vram_and_list(0x02039eb0). Clear DISPCNT and set BG0CNT, BG1CNT and BG2CNT to 0x0004, 0x0105 and 0x0206 respectively. Set gPrng+0x174 to 0x21, reset scroll, upload the shared graphics and clear three VRAM regions. Copy a 3x3 block of OBJ tiles to 0x06010080, copy the palette to 0x05000220 and load the 4bpp background. Use the low three bits at 0x02006c2c to select a title string. Values 1 through 5 select 0x09dc9f24, 0x09dd564e, 0x09de1976, 0x09dede3e and 0x09df9a30 respectively. The default is 0x09dbefe0. For title length n in bytes, render the same title at (121 - 3*n, 20) with style 2 and (120 - 3*n, 19) with style 7. Call commit_font_tiles_to_vram(0x06004200, 0). Write 20 rows of 30 tilemap entries starting at 0x06000000, with tile numbers starting at 0x10. Load two groups of five icons, copying 0x20 palette bytes and 0x120 tile bytes per icon and writing a 3x3 tilemap for each.
```

### 081085d0 init_card_list_scene_state

```text
Initialize the card list through slot 0 of the enter_forb_ltd_lists_page table at 0x09e60a64, which holds 0x081085d1. Clear 0x80 bytes at 0x0202f3c0. If bit 0 at gPrng+0x244 is clear, clear 0x4ee4 bytes at 0x0202a4d0 and write 3 at offset 0. On both paths, test categories 0 through 9 with check_card_list_category_unlocked, store the unlocked IDs at 0x0202a4f6 and write their count at 0x0202a4d0+0x24. Call reset_obj_palette_vram_and_list(0x02029eb0) and store_ewram_ctx_ptr_and_clear_mode_flags(0x0202f440). Call populate_deck_slots_from_banlist only if bit 0 at gPrng+0x244 is clear. Call reset_card_list_scene_state, card_list_screen_init, reset_card_list_scroll_offset, return_one_card_list_main_stub and return_one_card_list_scene_stub. Clear bit 0 at gPrng+0x244 and update the dispatch halfword at gPrng+0x204 to (old & 0xc03f) | 0x40. Return 1.
```

### 081089d8 transition_banlist_pass_to_card_list

```text
Handle the transition from banlist password input through slot 7 of the enter_forb_ltd_lists_page table. The word at 0x09e60a80 holds 0x081089d9. Return 0 if dispatch_banlist_pass_input_frame(0x0202a2c0) returns zero. Otherwise call reset_obj_palette_vram_and_list(0x02029eb0) and store_ewram_ctx_ptr_and_clear_mode_flags(0x0202f440). Let list be 0x0202a4d0 and old be the dispatch halfword at gPrng+0x204. If bit 0 at gPrng+0x23a is clear, write 5 at list+0x18 and 0xffff at list+0x1a, then save list+4 at list+0x1c. Scan from signed halfword list+0x24 up to but excluding query_card_list_max_index() for the first index where check_card_index_in_format_range returns zero. Store that index or the original starting value at 0x0202f3c0+0x24, zero the next halfword and write (old & 0xc03f) | 0xc0 to that dispatch halfword. If bit 0 is set, restore list+4 from list+0x1c, set bit 0 at gPrng+0x244 and write old & 0xc03f to that dispatch halfword. Return 1 on either completed path.
```

## 仅现有 eval 文件的正文

以下已校准的原生说明和 BL 支持六处纯文件修订。080bea5a 为资源初始化，080dd758、080ddcd4、080e1e54、080e6328、080ebb50 为 OBJ 重置。对应原生 plate 不含本段旧 token，保持原样。

### eval 080be9bc

```text
Load the pack AOB resources for mode 0, 5, 7 or 8 and return zero for any other mode. Copy a 32-byte OBJ palette to 0x050002a0 and tile rows to 0x06014000. Call init_aob_ctx_from_resource for gVijaIntroAobCtxA with packed argument 0x02000005. Set bits 0 and 4 at context+0x13 and set context+0x0e to 2. Select animation u16(r1) and return one.
```

### eval 080dd748

```text
Clear DISPCNT, reset the BG2 and BG3 affine matrices and call reset_obj_palette_vram_and_list with the existing OBJ buffer. Reset the scroll registers and their shadows. Clear 0x18000 bytes starting at 0x06000000, covering BG and OBJ VRAM.
```

### eval 080ddcc4

```text
Clear 0x728 bytes at pack_ui_state. Pass 0x02035fb0 to reset_obj_palette_vram_and_list and bind gFsDecompBuf as the shared EWRAM context. Write 0x1001 to gPrng+0x174, clear UI bytes 2 and 4 and clear bit 1 of UI byte 8. Return one.
```

### eval 080e1e3c

```text
Set gPrng+0x174 to 1 and DISPCNT to 4. Call reset_obj_palette_vram_and_list, bind the context at 0x02029eb0 and set BG2CNT to 1. Load the 240x160 indexed challenge bitmap, clear 0x4000 bytes at 0x06014000 and upload three 16-color OBJ palettes and tile blocks at 0x06014000, 0x06016000 and 0x06016200.
```

### eval 080e6310

```text
Set gPrng+0x174 to 0x0f21 and clear DISPCNT. Call reset_obj_palette_vram_and_list and install the shared work context. Set BG0CNT through BG3CNT to 0x0004, 0x0185, 0x0206 and 0x0307. Reset scroll and palette state, clear the three VRAM ranges and clear bit 0 of gMenuState+0x2a.
```

### eval 080ebb38

```text
Initialize the Language Selection display at stage zero. Set gPrng+0x174 to 1, clear DISPCNT, call reset_obj_palette_vram_and_list and register gMenuTextTileBuffer. Copy the active language into gLangSelectState bits 8:5. Configure all four backgrounds, reset scroll and upload the common resources. Clear 0x8000 bytes at 0x06004000, 0x2000 at 0x06000000 and 0x8000 at 0x06010000.
```

## R9 自检

44 个槽名均唯一、符合小写规则，全部 EOL 与 33+6 个 text 正文通过 ASCII 检查。12 个新函数名及两处 ROM 主名与当前 ELF 无重名。无未决语义。落地后核对已有 21 个函数 ID 与 body、58 个数据单位、43 条随动 BL、两侧 R7 原字节、各目标增量和 13 个对齐半字，再按项目流水线重导、构建和全 ROM 逐字节验收。
