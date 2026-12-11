# Refine Proposal: F21-Seg-3 [080f6260..080f72e8)

## 段测绘

2026-12-11，HEAD a55b4547。按路线图 §五从 080f6260 到 080f72e8 前一字节。asm/21_font_title_scene.s:4467–6811 逐地址回拼为 4,232 B，其中 13 个原生函数体占 3,960 B，1,973 个指令单元含 7 个四字节 BL。其余 64 个 word 占 256 B，8 个半字对齐占 16 B。原文与 ROM 同址字节一致。前段末字 080f625c 后接本段，末字 080f72e4 后即 080f72e8。 [总进度](../refine-progress.md) [路线图](21_font_title_scene.md)

|入口|原名|原标签行|直接 BL|
|---|---|---:|---:|
|080f6260|write_pack_obj_attr_by_dir_sq_mosaic|4467|0|
|080f6450|write_oam_entry_with_tile_inc|4739|39|
|080f64dc|write_obj_attr_256color_affine|4813|5|
|080f6578|write_obj_attr_with_priority|4895|1|
|080f6604|write_pack_obj_attr_by_dir_tall_mosaic|4976|0|
|080f67f4|write_oam_entry_with_slot_check|5248|16|
|080f6878|write_oam_entry_with_slot_check_b|5336|0|
|080f68ec|write_pack_obj_attr_by_dir_split|5398|9|
|080f6adc|write_pack_obj_attr_by_dir|5670|1|
|080f6ccc|write_pack_obj_attr_by_dir_stacked|5942|17|
|080f6ec8|write_pack_obj_attr_by_dir_tall_diag|6227|2|
|080f70c4|push_oam_entry_to_aob_slot|6505|6|
|080f7108|write_pack_obj_attr_by_dir_sq_pairs|6550|0|

原生只读快照在 output/ghidra-runs/F21-Seg-3/。executor-proof.json 记录从原始机器字独立得到的对齐、物理引用、分支、全部槽和 BL。

|文件|SHA256|
|---|---|
|native-before.json|71e702eba6a4a12939973c44ff59a69fb5251b1d0a1eb451411320923fbac48c|
|native-target-incoming.json|2d9376ecf252782324d3ec0e2744a3d023f4698cdd0322e876406a80b74c0629|
|function-context-before.json|c3925c1b487de0fd90ea2d66617118e15aefbe342ac0f1bcb735ee1af604193b|
|eol-padding-before.json|f2721d7c2a8be337bc57e6d528bd70b00591b17ceafbc21a93b174a72c5f4916|

## 数据块分类及边界

asm/21_font_title_scene.s 本窗口无 ROM_INCBIN、.byte 或无主数据块。8 个 .zero 0x2 首址依次为 080f64ce, 080f65f6, 080f6d4e, 080f6ebe, 080f6f4a, 080f70ba, 080f71d2, 080f72de。前一指令均为无条件转移或函数返回，后一地址都是对齐后的池字。按字节核对 eol-padding-before.json 的 16 个位置，原生指令、定义、符号和引用均空。扫全 ROM 每个可读 u32 窗口，比较全段任一原值与置低位值，包含不对齐位置。8 处对齐、13 个入口、64 个池槽均 raw=0、Thumb=0。25 个模块按汇编链继承指令模式。F00 从 asm/rom.s:133 的 .arm 开始，至 asm/00_system_str_vija.s:152 才切换 .thumb。080000c0–08000228 包含 89 个 ARM 单元。08000240 的 game_str_id_remap_count 是数据半字 0x0673，排除于指令计数。F23 按 asm/23_sound_cardlist_libc.s:14718、15069 的 .arm 与 .thumb 切换，另计 286 个 ARM 单元。重扫共 421,830 个 Thumb 单元（400,119 个 2 B、21,711 个 4 B）及 375 个 ARM 单元，直接跳转、调用、PC 相对载入和取址均未指入上述 16 字节。没有分派表或回调生产者指向对齐区。对齐维持原状，§5.1 新增 0。

|物理来源|u32|归属及排除证据|
|---|---|---|
|08b84207|080f6eac|asm/rom.s:146 的 6bpp 卡图 tile 区内，非对齐窗口，命中矩阵计数写回 strb。|
|08c327b6|080f6df6|同卡图区，非对齐窗口，命中居中计算中的 lsls。|
|09fa2eee|080f70c6|asm/rom.s:2567–2568 与 doc/dev/fs-tail-analysis.md:19,72–98 的高熵尾填充，非对齐窗口，命中 push 后的 adds。|

以上三个窗口是全段仅有的物理匹配，均为代码内部偶地址。来源属图块和填充，目标处有已归属的 Thumb 指令，三者无传址或跳表语境。另核实 13 个入口原生奇址无入边，偶址合计 96 条全为直接 BL，按 opcode 还原的目标与上下文一一对应。无 R4 恢复或新函数。64 个字中仅 03000040 为地址，余六类值均来自位掩码、结构偏移或 packed 属性比较。没有指向 ROM 的字，无 R7 carve、+1 表项、导出资产或新依赖。R8 核对针对写入的属性位和调用输入，历史 SB-OAM 的运行时 bit 13 项继续由专项证据判定。 [共享记录](backlog.md)

## R1–R3 槽计划

64 个 DEFAULT 动态主名逐槽换为下表 USER 主名并设 ASCII EOL。每个旧槽恰有一个 Thumb 字面量读者，用 ((PC+4) & ~3) + imm8*4 和 ROM 小端 u32 双核。保持每条入边、数据类型及现有单位边界。51 个 EQ_REUSE 在槽 operand 0 绑定既有等值常量，原先均无出边。13 个 REF_REUSE 的 DATA 已指向 gPrng，保留 12 个 /pointer 的 DEFAULT 边及 080f68e8 这个 /dword 的 USER_DEFINED 边，均为 operand 0 primary。另一个 /dword 为 080f68e4，其余 50 个常量为 /undefined4。GAS 的 .word 与 LDR 分别指向值表达式和新槽名，原指令字节注记沿用。

|槽|旧主标签|ROM u32|动作|REF 目标|GAS 值表达式|新槽名|Thumb 读槽 PC|ASCII EOL|
|---|---|---|---|---|---|---|---|---|
|080f62e0|DAT_080f62e0|fffffe00|EQ_REUSE|-|OAM_ATTR1_X_CLEAR|lit_oam_attr1_x_clear_62e0|080f628c|Clear the low nine bits of the shifted packed flags for attr1 X.|
|080f62e4|PTR_gPrng_080f62e4|03000040|REF_REUSE|03000040|gPrng|lit_gprng_62e4|080f62a0|Shared IWRAM base. Load the OBJ shadow pointer at offset 0x1bc.|
|080f62e8|DAT_080f62e8|00004040|EQ_REUSE|-|OBJ_SHAPE_SIZE_HORIZONTAL_32X8|lit_obj_shape_size_32x8_62e8|080f62c4|Match the packed 32x8 OBJ code. Subtract 16 from X and 4 from Y.|
|080f6328|DAT_080f6328|00008080|EQ_REUSE|-|OAM_PACKED_TALL_16X32_ATTR|lit_obj_shape_size_16x32_6328|080f6316|Match the packed 16x32 OBJ code. Subtract 8 from X and 16 from Y.|
|080f6334|DAT_080f6334|000080c0|EQ_REUSE|-|PACK_OUTLINE_OBJ_32X64_PACKED_ATTR|lit_obj_shape_size_32x64_6334|080f632c|Match the packed 32x64 OBJ code. Subtract 16 from X and 32 from Y.|
|080f6448|DAT_080f6448|000001ff|EQ_REUSE|-|OAM_ATTR1_X_MASK|lit_oam_attr1_x_mask_6448|080f63fa|Keep the low nine bits of the OBJ X coordinate.|
|080f644c|DAT_080f644c|00000401|EQ_REUSE|-|OBJ_SHADOW_RESET_MARKER_OFFSET|lit_obj_shadow_affine_index_offset_644c|080f6404|Byte offset of the next affine matrix index in the OBJ shadow buffer.|
|080f64d0|DAT_080f64d0|fffffe00|EQ_REUSE|-|OAM_ATTR1_X_CLEAR|lit_oam_attr1_x_clear_64d0|080f6468|Clear the low nine bits of the shifted packed flags for attr1 X.|
|080f64d4|PTR_gPrng_080f64d4|03000040|REF_REUSE|03000040|gPrng|lit_gprng_64d4|080f6472|Shared IWRAM base. Load the OBJ shadow pointer at offset 0x1bc.|
|080f64d8|DAT_080f64d8|000001ff|EQ_REUSE|-|OAM_ATTR1_X_MASK|lit_oam_attr1_x_mask_64d8|080f649e|Keep nine bits for both attr1 X and the tile index before doubling it.|
|080f656c|DAT_080f656c|fffffe00|EQ_REUSE|-|OAM_ATTR1_X_CLEAR|lit_oam_attr1_x_clear_656c|080f64fe|Clear the low nine bits of the shifted packed flags for attr1 X.|
|080f6570|PTR_gPrng_080f6570|03000040|REF_REUSE|03000040|gPrng|lit_gprng_6570|080f6508|Shared IWRAM base. Load the OBJ shadow pointer at offset 0x1bc.|
|080f6574|DAT_080f6574|000001ff|EQ_REUSE|-|OAM_ATTR1_X_MASK|lit_oam_attr1_x_mask_6574|080f6534|Keep nine bits for both attr1 X and the tile index before doubling it.|
|080f65f8|DAT_080f65f8|fffffe00|EQ_REUSE|-|OAM_ATTR1_X_CLEAR|lit_oam_attr1_x_clear_65f8|080f6590|Clear the low nine bits of the shifted packed flags for attr1 X.|
|080f65fc|PTR_gPrng_080f65fc|03000040|REF_REUSE|03000040|gPrng|lit_gprng_65fc|080f659a|Shared IWRAM base. Load the OBJ shadow pointer at offset 0x1bc.|
|080f6600|DAT_080f6600|000001ff|EQ_REUSE|-|OAM_ATTR1_X_MASK|lit_oam_attr1_x_mask_6600|080f65c6|Keep nine bits for both attr1 X and the tile index before doubling it.|
|080f6684|DAT_080f6684|fffffe00|EQ_REUSE|-|OAM_ATTR1_X_CLEAR|lit_oam_attr1_x_clear_6684|080f6630|Clear the low nine bits of the shifted packed flags for attr1 X.|
|080f6688|PTR_gPrng_080f6688|03000040|REF_REUSE|03000040|gPrng|lit_gprng_6688|080f6644|Shared IWRAM base. Load the OBJ shadow pointer at offset 0x1bc.|
|080f668c|DAT_080f668c|00004040|EQ_REUSE|-|OBJ_SHAPE_SIZE_HORIZONTAL_32X8|lit_obj_shape_size_32x8_668c|080f6668|Match the packed 32x8 OBJ code. Subtract 16 from X and 4 from Y.|
|080f66cc|DAT_080f66cc|00008080|EQ_REUSE|-|OAM_PACKED_TALL_16X32_ATTR|lit_obj_shape_size_16x32_66cc|080f66ba|Match the packed 16x32 OBJ code. Subtract 8 from X and 16 from Y.|
|080f66d8|DAT_080f66d8|000080c0|EQ_REUSE|-|PACK_OUTLINE_OBJ_32X64_PACKED_ATTR|lit_obj_shape_size_32x64_66d8|080f66d0|Match the packed 32x64 OBJ code. Subtract 16 from X and 32 from Y.|
|080f67ec|DAT_080f67ec|000001ff|EQ_REUSE|-|OAM_ATTR1_X_MASK|lit_oam_attr1_x_mask_67ec|080f679e|Keep the low nine bits of the OBJ X coordinate.|
|080f67f0|DAT_080f67f0|00000401|EQ_REUSE|-|OBJ_SHADOW_RESET_MARKER_OFFSET|lit_obj_shadow_affine_index_offset_67f0|080f67a8|Byte offset of the next affine matrix index in the OBJ shadow buffer.|
|080f686c|DAT_080f686c|fffffe00|EQ_REUSE|-|OAM_ATTR1_X_CLEAR|lit_oam_attr1_x_clear_686c|080f6818|Clear the low nine bits of the shifted packed flags for attr1 X.|
|080f6870|PTR_gPrng_080f6870|03000040|REF_REUSE|03000040|gPrng|lit_gprng_6870|080f6822|Shared IWRAM base. Load the OBJ shadow pointer at offset 0x1bc.|
|080f6874|DAT_080f6874|000001ff|EQ_REUSE|-|OAM_ATTR1_X_MASK|lit_oam_attr1_x_mask_6874|080f6844|Keep the low nine bits of the OBJ X coordinate.|
|080f68e4|DWORD_080f68e4|fffffe00|EQ_REUSE|-|OAM_ATTR1_X_CLEAR|lit_oam_attr1_x_clear_68e4|080f6894|Clear the low nine bits of the shifted packed flags for attr1 X.|
|080f68e8|DWORD_080f68e8|03000040|REF_REUSE|03000040|gPrng|lit_gprng_68e8|080f689e|Shared IWRAM base. Load the OBJ shadow pointer at offset 0x1bc.|
|080f696c|DAT_080f696c|fffffe00|EQ_REUSE|-|OAM_ATTR1_X_CLEAR|lit_oam_attr1_x_clear_696c|080f6918|Clear the low nine bits of the shifted packed flags for attr1 X.|
|080f6970|PTR_gPrng_080f6970|03000040|REF_REUSE|03000040|gPrng|lit_gprng_6970|080f692c|Shared IWRAM base. Load the OBJ shadow pointer at offset 0x1bc.|
|080f6974|DAT_080f6974|00004040|EQ_REUSE|-|OBJ_SHAPE_SIZE_HORIZONTAL_32X8|lit_obj_shape_size_32x8_6974|080f6950|Match the packed 32x8 OBJ code. Subtract 16 from X and 4 from Y.|
|080f69b4|DAT_080f69b4|00008080|EQ_REUSE|-|OAM_PACKED_TALL_16X32_ATTR|lit_obj_shape_size_16x32_69b4|080f69a2|Match the packed 16x32 OBJ code. Subtract 8 from X and 16 from Y.|
|080f69c0|DAT_080f69c0|000080c0|EQ_REUSE|-|PACK_OUTLINE_OBJ_32X64_PACKED_ATTR|lit_obj_shape_size_32x64_69c0|080f69b8|Match the packed 32x64 OBJ code. Subtract 16 from X and 32 from Y.|
|080f6ad4|DAT_080f6ad4|000001ff|EQ_REUSE|-|OAM_ATTR1_X_MASK|lit_oam_attr1_x_mask_6ad4|080f6a86|Keep the low nine bits of the OBJ X coordinate.|
|080f6ad8|DAT_080f6ad8|00000401|EQ_REUSE|-|OBJ_SHADOW_RESET_MARKER_OFFSET|lit_obj_shadow_affine_index_offset_6ad8|080f6a90|Byte offset of the next affine matrix index in the OBJ shadow buffer.|
|080f6b5c|DAT_080f6b5c|fffffe00|EQ_REUSE|-|OAM_ATTR1_X_CLEAR|lit_oam_attr1_x_clear_6b5c|080f6b08|Clear the low nine bits of the shifted packed flags for attr1 X.|
|080f6b60|PTR_gPrng_080f6b60|03000040|REF_REUSE|03000040|gPrng|lit_gprng_6b60|080f6b1c|Shared IWRAM base. Load the OBJ shadow pointer at offset 0x1bc.|
|080f6b64|DAT_080f6b64|00004040|EQ_REUSE|-|OBJ_SHAPE_SIZE_HORIZONTAL_32X8|lit_obj_shape_size_32x8_6b64|080f6b40|Match the packed 32x8 OBJ code. Subtract 16 from X and 4 from Y.|
|080f6ba4|DAT_080f6ba4|00008080|EQ_REUSE|-|OAM_PACKED_TALL_16X32_ATTR|lit_obj_shape_size_16x32_6ba4|080f6b92|Match the packed 16x32 OBJ code. Subtract 8 from X and 16 from Y.|
|080f6bb0|DAT_080f6bb0|000080c0|EQ_REUSE|-|PACK_OUTLINE_OBJ_32X64_PACKED_ATTR|lit_obj_shape_size_32x64_6bb0|080f6ba8|Match the packed 32x64 OBJ code. Subtract 16 from X and 32 from Y.|
|080f6cc4|DAT_080f6cc4|000001ff|EQ_REUSE|-|OAM_ATTR1_X_MASK|lit_oam_attr1_x_mask_6cc4|080f6c76|Keep the low nine bits of the OBJ X coordinate.|
|080f6cc8|DAT_080f6cc8|00000401|EQ_REUSE|-|OBJ_SHADOW_RESET_MARKER_OFFSET|lit_obj_shadow_affine_index_offset_6cc8|080f6c80|Byte offset of the next affine matrix index in the OBJ shadow buffer.|
|080f6d50|DAT_080f6d50|fffffe00|EQ_REUSE|-|OAM_ATTR1_X_CLEAR|lit_oam_attr1_x_clear_6d50|080f6cf8|Clear the low nine bits of the shifted packed flags for attr1 X.|
|080f6d54|PTR_gPrng_080f6d54|03000040|REF_REUSE|03000040|gPrng|lit_gprng_6d54|080f6d0e|Shared IWRAM base. Load the OBJ shadow pointer at offset 0x1bc.|
|080f6d58|DAT_080f6d58|00004040|EQ_REUSE|-|OBJ_SHAPE_SIZE_HORIZONTAL_32X8|lit_obj_shape_size_32x8_6d58|080f6d32|Match the packed 32x8 OBJ code. Subtract 16 from X and 4 from Y.|
|080f6d98|DAT_080f6d98|00008080|EQ_REUSE|-|OAM_PACKED_TALL_16X32_ATTR|lit_obj_shape_size_16x32_6d98|080f6d86|Match the packed 16x32 OBJ code. Subtract 8 from X and 16 from Y.|
|080f6da4|DAT_080f6da4|000080c0|EQ_REUSE|-|PACK_OUTLINE_OBJ_32X64_PACKED_ATTR|lit_obj_shape_size_32x64_6da4|080f6d9c|Match the packed 32x64 OBJ code. Subtract 16 from X and 32 from Y.|
|080f6ec0|DAT_080f6ec0|000001ff|EQ_REUSE|-|OAM_ATTR1_X_MASK|lit_oam_attr1_x_mask_6ec0|080f6e66|Keep nine bits for both attr1 X and the tile index before doubling it.|
|080f6ec4|DAT_080f6ec4|00000401|EQ_REUSE|-|OBJ_SHADOW_RESET_MARKER_OFFSET|lit_obj_shadow_affine_index_offset_6ec4|080f6e70|Byte offset of the next affine matrix index in the OBJ shadow buffer.|
|080f6f4c|DAT_080f6f4c|fffffe00|EQ_REUSE|-|OAM_ATTR1_X_CLEAR|lit_oam_attr1_x_clear_6f4c|080f6ef4|Clear the low nine bits of the shifted packed flags for attr1 X.|
|080f6f50|PTR_gPrng_080f6f50|03000040|REF_REUSE|03000040|gPrng|lit_gprng_6f50|080f6f0a|Shared IWRAM base. Load the OBJ shadow pointer at offset 0x1bc.|
|080f6f54|DAT_080f6f54|00004040|EQ_REUSE|-|OBJ_SHAPE_SIZE_HORIZONTAL_32X8|lit_obj_shape_size_32x8_6f54|080f6f2e|Match the packed 32x8 OBJ code. Subtract 16 from X and 4 from Y.|
|080f6f94|DAT_080f6f94|00008080|EQ_REUSE|-|OAM_PACKED_TALL_16X32_ATTR|lit_obj_shape_size_16x32_6f94|080f6f82|Match the packed 16x32 OBJ code. Subtract 8 from X and 16 from Y.|
|080f6fa0|DAT_080f6fa0|000080c0|EQ_REUSE|-|PACK_OUTLINE_OBJ_32X64_PACKED_ATTR|lit_obj_shape_size_32x64_6fa0|080f6f98|Match the packed 32x64 OBJ code. Subtract 16 from X and 32 from Y.|
|080f70bc|DAT_080f70bc|000001ff|EQ_REUSE|-|OAM_ATTR1_X_MASK|lit_oam_attr1_x_mask_70bc|080f7062|Keep nine bits for both attr1 X and the tile index before doubling it.|
|080f70c0|DAT_080f70c0|00000401|EQ_REUSE|-|OBJ_SHADOW_RESET_MARKER_OFFSET|lit_obj_shadow_affine_index_offset_70c0|080f706c|Byte offset of the next affine matrix index in the OBJ shadow buffer.|
|080f7104|PTR_gPrng_080f7104|03000040|REF_REUSE|03000040|gPrng|lit_gprng_7104|080f70c8|Shared IWRAM base. Load the OBJ shadow pointer at offset 0x1bc.|
|080f717c|DAT_080f717c|fffffe00|EQ_REUSE|-|OAM_ATTR1_X_CLEAR|lit_oam_attr1_x_clear_717c|080f7130|Clear the low nine bits of the shifted packed flags for attr1 X.|
|080f7180|PTR_gPrng_080f7180|03000040|REF_REUSE|03000040|gPrng|lit_gprng_7180|080f713c|Shared IWRAM base. Load the OBJ shadow pointer at offset 0x1bc.|
|080f7184|DAT_080f7184|00004040|EQ_REUSE|-|OBJ_SHAPE_SIZE_HORIZONTAL_32X8|lit_obj_shape_size_32x8_7184|080f7160|Match the packed 32x8 OBJ code. Subtract 16 from X and 4 from Y.|
|080f71c4|DAT_080f71c4|00008080|EQ_REUSE|-|OAM_PACKED_TALL_16X32_ATTR|lit_obj_shape_size_16x32_71c4|080f71b2|Match the packed 16x32 OBJ code. Subtract 8 from X and 16 from Y.|
|080f71d4|DAT_080f71d4|000080c0|EQ_REUSE|-|PACK_OUTLINE_OBJ_32X64_PACKED_ATTR|lit_obj_shape_size_32x64_71d4|080f71c8|Match the packed 32x64 OBJ code. Subtract 16 from X and 32 from Y.|
|080f72e0|DAT_080f72e0|000001ff|EQ_REUSE|-|OAM_ATTR1_X_MASK|lit_oam_attr1_x_mask_72e0|080f7292|Keep the low nine bits of the OBJ X coordinate.|
|080f72e4|DAT_080f72e4|00000401|EQ_REUSE|-|OBJ_SHADOW_RESET_MARKER_OFFSET|lit_obj_shadow_affine_index_offset_72e4|080f729c|Byte offset of the next affine matrix index in the OBJ shadow buffer.|

## 目标及常量

|地址|旧原生主名|新主名|原生入边数|
|---|---|---|---:|
|03000040|gPrng|gPrng|475|

原生 gPrng USER_DEFINED ID 15549，constants/iwram.inc:7 已正式定义。保留主名、类型、ID 和全部 475 条入边。加载基址再加 0x1bc，结果为 constants/iwram.inc:31 的 gOamWriteBufferPtr=030001fc，随后取出影子指针。唯一 REF 目标为既有 gPrng。下表六项全部复用，新增常量和 RAM 别名均为 0。

|复用常量|值|现有路径|
|---|---|---|
|OAM_ATTR1_X_CLEAR|0xfffffe00|constants/oam_attr.inc|
|OAM_ATTR1_X_MASK|0x000001ff|constants/oam_attr.inc|
|OBJ_SHAPE_SIZE_HORIZONTAL_32X8|0x00004040|constants/card_info.inc|
|OAM_PACKED_TALL_16X32_ATTR|0x00008080|constants/duel_field.inc|
|PACK_OUTLINE_OBJ_32X64_PACKED_ATTR|0x000080c0|constants/card_info.inc|
|OBJ_SHADOW_RESET_MARKER_OFFSET|0x00000401|constants/card_info.inc|

同域依据为 constants/oam_attr.inc:18–19 的 X 位域、card_info.inc:2268,2335 和 duel_field.inc:776 的形状尺寸码、card_info.inc:2991 的同一影子控制字节。0xfffffe00 在本段参与移位后的位与，栈调整 STACK_ALLOC_NEG_512 的语境在别处。0x4040 的 OPP_WIN_SPRITE_OFFSCREEN_XY 表示坐标，当前比较的是形状。0x8080 用通用 OAM 码，不引入卡图右列假设。0x80c0 以 080d7224、080d7240、080d9258、080d92c0 已给不同写入路径传递的同一 32x64 编码为准，局部槽名和 EOL 仅描述尺寸。0x401 在 080f4b38 与 080f5f24 已用于清零同一控制字节，本段以矩阵序号读取、使用并递增。五个同时服务 X 和 8bpp tile 下标的掩码在槽表逐项注明。

## R5 函数名与实际调用

保留 13 个 Function 对象、各自 ID、原始 body 的全部不连续区间、入口和签名类型。仅给下列十个对象改名，并沿相同入口更新 naming-proposals.csv 的当前名称和下列 BL 操作数。080f67f4、080f6878 和 080f70c4 保持既有函数名，按实际寄存器订正描述。各自 16、0、6 个直调无需改名。置信度 high。

|入口|原名|新名|直接 BL / 奇址引用|依据|
|---|---|---|---|---|
|080f6260|write_pack_obj_attr_by_dir_sq_mosaic|append_centered_alpha_obj_rot_scale|0 / 0|080f63ee..63f8 OR 0x0700，080f6420 调旋转缩放。|
|080f6450|write_oam_entry_with_tile_inc|append_8bpp_obj|39 / 0|080f6494..64b6 强制 8bpp，tile 字段乘二，递增的是影子计数。|
|080f64dc|write_obj_attr_256color_affine|append_8bpp_obj_with_attr1_flags|5 / 0|080f652a..6540 OR 0x2000 和独立的 u16(r3)，080c266a 的 r1=0x80，未启用仿射。|
|080f6578|write_obj_attr_with_priority|append_8bpp_alpha_obj|1 / 0|080f65bc..65de OR 0x2400，优先级与 6450、64dc 同取 r2 bits 11:10。|
|080f6604|write_pack_obj_attr_by_dir_tall_mosaic|append_centered_8bpp_alpha_obj_rot_scale|0 / 0|080f6792..67b8 OR 0x2700，整半字左移一位，080f67c4 调旋转缩放。|
|080f68ec|write_pack_obj_attr_by_dir_split|append_centered_obj_rot_scale|9 / 0|080f6a7a..6aa0 OR 0x0300，attr2 直写，080f6aac 调旋转缩放。|
|080f6adc|write_pack_obj_attr_by_dir|append_centered_obj_scale_diagonal|1 / 0|080f6c6a..6c90 OR 0x0300，attr2 直写，080f6c9c 调对角缩放。|
|080f6ccc|write_pack_obj_attr_by_dir_stacked|append_centered_8bpp_obj_rot_scale|17 / 0|080f6e5c..6e8a OR 0x2300，优先级原位、tile 乘二，080f6e96 调旋转缩放。|
|080f6ec8|write_pack_obj_attr_by_dir_tall_diag|append_centered_8bpp_obj_scale_diagonal|2 / 0|080f7058..7086 OR 0x2300，优先级原位、tile 乘二，080f7092 调对角缩放。|
|080f7108|write_pack_obj_attr_by_dir_sq_pairs|append_centered_obj_affine_matrix|0 / 0|080f7288..72aa OR 0x0300，attr2 来自 r1 高半字，080f72b6 写四个独立系数。|

本段外 74 个 BL 在已跟踪的汇编中逐条定位。对应偶入口已有 UNCONDITIONAL_CALL，保留原引用与指令。BL 操作数使用真实新名。080c3e8e 同行另有一处 EOL 旧 token，独立计入 EOL。

|BL PC|旧操作数|新操作数|源码位置|
|---|---|---|---|
|0801e576|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/01_vija_scene_text.s:3499|
|080bd03c|write_pack_obj_attr_by_dir|append_centered_obj_scale_diagonal|asm/15_equip_target_summon_zoom.s:17136|
|080bd19c|write_pack_obj_attr_by_dir_split|append_centered_obj_rot_scale|asm/15_equip_target_summon_zoom.s:17313|
|080bd1ac|write_pack_obj_attr_by_dir_split|append_centered_obj_rot_scale|asm/15_equip_target_summon_zoom.s:17320|
|080bd1c4|write_pack_obj_attr_by_dir_split|append_centered_obj_rot_scale|asm/15_equip_target_summon_zoom.s:17331|
|080bd4e2|write_pack_obj_attr_by_dir_split|append_centered_obj_rot_scale|asm/15_equip_target_summon_zoom.s:17732|
|080bd4f2|write_pack_obj_attr_by_dir_split|append_centered_obj_rot_scale|asm/15_equip_target_summon_zoom.s:17739|
|080bd50c|write_pack_obj_attr_by_dir_split|append_centered_obj_rot_scale|asm/15_equip_target_summon_zoom.s:17751|
|080c07b8|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/15_equip_target_summon_zoom.s:24402|
|080c08dc|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/15_equip_target_summon_zoom.s:24550|
|080c08f4|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/15_equip_target_summon_zoom.s:24561|
|080c090a|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/15_equip_target_summon_zoom.s:24571|
|080c0922|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/15_equip_target_summon_zoom.s:24582|
|080c0936|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/15_equip_target_summon_zoom.s:24591|
|080c0de0|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/15_equip_target_summon_zoom.s:25194|
|080c0df6|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/15_equip_target_summon_zoom.s:25204|
|080c0e3c|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/15_equip_target_summon_zoom.s:25237|
|080c0e52|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/15_equip_target_summon_zoom.s:25247|
|080c0e78|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/15_equip_target_summon_zoom.s:25265|
|080c0e8e|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/15_equip_target_summon_zoom.s:25275|
|080c10c2|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/15_equip_target_summon_zoom.s:25564|
|080c10d6|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/15_equip_target_summon_zoom.s:25573|
|080c1122|write_pack_obj_attr_by_dir_stacked|append_centered_8bpp_obj_rot_scale|asm/15_equip_target_summon_zoom.s:25610|
|080c1130|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/15_equip_target_summon_zoom.s:25616|
|080c1144|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/15_equip_target_summon_zoom.s:25625|
|080c1176|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/15_equip_target_summon_zoom.s:25650|
|080c1184|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/15_equip_target_summon_zoom.s:25656|
|080c1198|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/15_equip_target_summon_zoom.s:25665|
|080c138a|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/15_equip_target_summon_zoom.s:25926|
|080c13a2|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/15_equip_target_summon_zoom.s:25937|
|080c266a|write_obj_attr_256color_affine|append_8bpp_obj_with_attr1_flags|asm/16_duelfield_zone.s:2365|
|080c26bc|write_obj_attr_256color_affine|append_8bpp_obj_with_attr1_flags|asm/16_duelfield_zone.s:2407|
|080c2712|write_obj_attr_256color_affine|append_8bpp_obj_with_attr1_flags|asm/16_duelfield_zone.s:2449|
|080c276e|write_obj_attr_256color_affine|append_8bpp_obj_with_attr1_flags|asm/16_duelfield_zone.s:2496|
|080c27c8|write_obj_attr_256color_affine|append_8bpp_obj_with_attr1_flags|asm/16_duelfield_zone.s:2542|
|080c3020|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/16_duelfield_zone.s:3680|
|080c3038|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/16_duelfield_zone.s:3691|
|080c3e8e|write_pack_obj_attr_by_dir_stacked|append_centered_8bpp_obj_rot_scale|asm/16_duelfield_zone.s:5620|
|080c3f26|write_pack_obj_attr_by_dir_stacked|append_centered_8bpp_obj_rot_scale|asm/16_duelfield_zone.s:5700|
|080c407e|write_pack_obj_attr_by_dir_stacked|append_centered_8bpp_obj_rot_scale|asm/16_duelfield_zone.s:5879|
|080c46c6|write_pack_obj_attr_by_dir_stacked|append_centered_8bpp_obj_rot_scale|asm/16_duelfield_zone.s:6687|
|080c4a00|write_pack_obj_attr_by_dir_stacked|append_centered_8bpp_obj_rot_scale|asm/16_duelfield_zone.s:7097|
|080c4a8c|write_pack_obj_attr_by_dir_stacked|append_centered_8bpp_obj_rot_scale|asm/16_duelfield_zone.s:7169|
|080c5074|write_pack_obj_attr_by_dir_stacked|append_centered_8bpp_obj_rot_scale|asm/16_duelfield_zone.s:7922|
|080c50d0|write_pack_obj_attr_by_dir_stacked|append_centered_8bpp_obj_rot_scale|asm/16_duelfield_zone.s:7968|
|080c51b8|write_pack_obj_attr_by_dir_stacked|append_centered_8bpp_obj_rot_scale|asm/16_duelfield_zone.s:8089|
|080c526c|write_pack_obj_attr_by_dir_stacked|append_centered_8bpp_obj_rot_scale|asm/16_duelfield_zone.s:8184|
|080c531a|write_pack_obj_attr_by_dir_stacked|append_centered_8bpp_obj_rot_scale|asm/16_duelfield_zone.s:8272|
|080c53c6|write_pack_obj_attr_by_dir_stacked|append_centered_8bpp_obj_rot_scale|asm/16_duelfield_zone.s:8356|
|080d020c|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/17_duelfield_pack_frame.s:8856|
|080d022e|write_pack_obj_attr_by_dir_stacked|append_centered_8bpp_obj_rot_scale|asm/17_duelfield_pack_frame.s:8872|
|080d0266|write_pack_obj_attr_by_dir_stacked|append_centered_8bpp_obj_rot_scale|asm/17_duelfield_pack_frame.s:8900|
|080d0284|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/17_duelfield_pack_frame.s:8914|
|080d16e2|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/17_duelfield_pack_frame.s:11565|
|080d4842|write_pack_obj_attr_by_dir_split|append_centered_obj_rot_scale|asm/17_duelfield_pack_frame.s:18148|
|080d523c|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/17_duelfield_pack_frame.s:19503|
|080d52b8|write_pack_obj_attr_by_dir_tall_diag|append_centered_8bpp_obj_scale_diagonal|asm/17_duelfield_pack_frame.s:19570|
|080d52d6|write_pack_obj_attr_by_dir_tall_diag|append_centered_8bpp_obj_scale_diagonal|asm/17_duelfield_pack_frame.s:19584|
|080d52f2|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/17_duelfield_pack_frame.s:19598|
|080d530e|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/17_duelfield_pack_frame.s:19611|
|080d5596|write_pack_obj_attr_by_dir_split|append_centered_obj_rot_scale|asm/17_duelfield_pack_frame.s:19958|
|080d721c|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/18_pack_card_info.s:2515|
|080d7234|write_pack_obj_attr_by_dir_stacked|append_centered_8bpp_obj_rot_scale|asm/18_pack_card_info.s:2527|
|080d924c|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/18_pack_card_info.s:6722|
|080d92b2|write_pack_obj_attr_by_dir_stacked|append_centered_8bpp_obj_rot_scale|asm/18_pack_card_info.s:6774|
|080d93e6|write_pack_obj_attr_by_dir_split|append_centered_obj_rot_scale|asm/18_pack_card_info.s:6938|
|080e6ac2|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/19_pack_eligibility_anim.s:15584|
|080e6acc|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/19_pack_eligibility_anim.s:15588|
|080e6ada|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/19_pack_eligibility_anim.s:15594|
|080e6ae6|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/19_pack_eligibility_anim.s:15599|
|080fbdb0|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/21_font_title_scene.s:17226|
|080fbde0|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/21_font_title_scene.s:17252|
|08107bb6|write_oam_entry_with_tile_inc|append_8bpp_obj|asm/23_sound_cardlist_libc.s:415|
|08107bc8|write_obj_attr_with_priority|append_8bpp_alpha_obj|asm/23_sound_cardlist_libc.s:424|

## R6 消费者证据

以下均为 high。asm/21_font_title_scene.s:4468–4723 的 080f6260 先取 r0 低、高半字作 X、Y。080f627e..6296 取 flags 的高字节进 attr0，取 (flags << 8) & 0xfe00 进 attr1。080f62a0..62c2 解引用 [gPrng+0x1bc]，精确测试影子 +0x400 等于 128 或 +0x401 等于 32 的早退路径。080f63ce..6414 用第一个计数乘 8 定位记录、第二个计数左移 9 并入 attr1。080f6416..6436 以同一矩阵号调用辅助例程，两个计数各加一。其余六个仿射入口执行相同的计数检查和分配。+0x401 末次写入分别为 080f6436、080f67da、080f6ac2、080f6cb2、080f6eac、080f70a8、080f72cc。矩阵辅助例程把 slot*32 加到同一个影子基址，依次写 +6、+14、+22、+30，见 asm/21_font_title_scene.s:4193–4276,4306–4327。

七棵比较树的起点与合流点依次为 62c4→63ce、6668→6772、6950→6a5a、6b40→6c4a、6d32→6e3e、6f2e→703a、7160→726e，地址前缀 080f。用 ROM 原半字沿 LDR、CMP、条件和无条件跳转、移位、减法跟踪 7×12 条成功路径，下列地址是对应选择分支命中的第一条指令。各路径从 X、Y 分别扣除名义宽高的一半。比较对象是完整的低 16 位。对 0001、0100、0401、1000、2000、4041、80c1、c000、ffff 的 7×9 次检查均走默认分支直接合流，X/Y 原样参与后续掩码。高两位进入 attr0 的 shape 域，bits 7:6 进入 attr1 的 size 域。这里的 centered 指这次扣减，未推定最终屏幕位置。

|输入码|尺寸|6260|6604|68ec|6adc|6ccc|6ec8|7108|
|---|---|---|---|---|---|---|---|---|
|0000|8x8|080f6338|080f66dc|080f69c4|080f6bb4|080f6da8|080f6fa4|080f71d8|
|0040|16x16|080f6366|080f670a|080f69f2|080f6be2|080f6dd6|080f6fd2|080f7206|
|0080|32x32|080f639c|080f6740|080f6a28|080f6c18|080f6e0c|080f7008|080f723c|
|00c0|64x64|080f63be|080f6762|080f6a4a|080f6c3a|080f6e2e|080f702a|080f725e|
|4000|16x8|080f635a|080f66fe|080f69e6|080f6bd6|080f6dca|080f6fc6|080f71fa|
|4040|32x8|080f6382|080f6726|080f6a0e|080f6bfe|080f6df2|080f6fee|080f7222|
|4080|32x16|080f638e|080f6732|080f6a1a|080f6c0a|080f6dfe|080f6ffa|080f722e|
|40c0|64x32|080f63b0|080f6754|080f6a3c|080f6c2c|080f6e20|080f701c|080f7250|
|8000|8x16|080f6342|080f66e6|080f69ce|080f6bbe|080f6db2|080f6fae|080f71e2|
|8040|8x32|080f634e|080f66f2|080f69da|080f6bca|080f6dbe|080f6fba|080f71ee|
|8080|16x32|080f6374|080f6718|080f6a00|080f6bf0|080f6de4|080f6fe0|080f7214|
|80c0|32x64|080f63aa|080f674e|080f6a36|080f6c26|080f6e1a|080f7016|080f724a|

attr0 的 0x0300 启用双尺寸仿射，0x0400 为半透明模式位，0x2000 为 8bpp 位。0x0700、0x2700 均未强制 0x1000 mosaic，额外属性仍可由传入高字节 OR 入。各函数名的 alpha/8bpp 仅描述固定 OR 位。asm/21_font_title_scene.s:4705–4713,5214–5222,5636–5644,6180–6193 对应旋转缩放的四次调用，r3 高半字给 Q8 系数、低半字给角度，辅助例程把采样索引限制到 7 位。6604 的 080f67b4..67b8 是对整个 u16(r2) 左移一位取低半字。6ccc 的 080f6e7c..6e8a 和 6ec8 的 080f7078..7086 先保留 r2 的 0x0c00 位，低 9 位乘二后合并。6adc 的 080f6b14..6b1a 及 080f6c98..6c9c、6ec8 的 080f6f00..6f08 及 080f708e..7092 都传低半字作 PA、高半字作 PD，另两项置零。080d52aa..52b8 把 0x0100 装入高半字并在低半字保留独立横向比例。7108 的 080f7114..7126 将 r2、r3 存到 r9、r10，把 r1 高半字存到 r8，080f72a8..72b6 将 r8 写 attr2，向 080f6144 传两对 PA/PB、PC/PD。

asm/21_font_title_scene.s:4739–4966 的三条普通 8bpp 路径只测试 +0x400 等于 128，均取 (r2 & 0x0c00) 与 ((r2 & 0x01ff) << 1) 的并集。080c2662..266a 的 r1=0x80，r3 直接并入 attr1，支持 64dc 的名称。asm/21_font_title_scene.s:5248–5396 的 67f4 使用 packed XY 与独立 attr1 OR 参数，6878 则用两个单独坐标，080f68c4..68c6 以左移再右移 23 位取 X。asm/21_font_title_scene.s:6505–6538 的 70c4 将 r0 复制到 r2，取源半字 0、2、4 写到目标同偏移。六个普通入口均递增 +0x400，保留 +0x401。

## R5 其他当前依赖

原生全库 plate 精确命中八个段外函数。080c0760、080d0150、080d46a8、080d5184、080d5264 和 080d5470 只做完整标识符替换，保留其他原文。080fbd98 的 080fbd98..be28 给出可选图标和两个 i=0..5 的循环，0x4c 来自传入的 tile 下标，k 是状态字 bits 4:2。08107b90 的 08107b9e..7bc8 读取 0202f3de 半字，以槽 08107bc0 的 0x6002 与之按位与，比较 0xc0<<7=0x6000 和第四参零值；08107bcc 返回 1。该卡牌列表及统计界面共用入口有 8 条 BL 来自 6 个函数。两段修订后的完整原文见后面的 ASCII plate。段外只同步已列出的直接依赖。

全库原生 EOL 恰有两处命中，以以下正文完整替换，保持既有指令或数据定义。080c3e8e 的导出器分隔符由汇编导出阶段处理。080e6ac8 从 080e6b14 读 r2，080e6acc 传给 6450。

|地址|新 ASCII EOL|
|---|---|
|080c3e8e|Draw via append_centered_8bpp_obj_rot_scale using saved x/y.|
|080e6b14|Packed input 0x0c28 for append_8bpp_obj with priority 3 and tile index 0x028.|

doc/dev/eval 下已有同址 .plate.txt 的 080d46a8, 080d5184, 080d5264, 080d5470, 080f6260, 080f6604, 080f6878, 080f6ec8, 080f7108, 080fbd98 跟随下列原生正文。其他 5 份仅在 eval 文件里保有旧名。下表标识各文件的旧 token 与对应名称，执行时按文末 5 个独立 eval 小节用完整正文覆盖，仅涉及已有 .plate.txt。工具生产者与常量定义中无旧函数名依赖。历史 proposal、review、评分文件保留。

|已有文件|旧名|现名|旧名次数|
|---|---|---|---:|
|doc/dev/eval/080d71f4.plate.txt|write_oam_entry_with_tile_inc|append_8bpp_obj|1|
|doc/dev/eval/080d71f4.plate.txt|write_pack_obj_attr_by_dir_stacked|append_centered_8bpp_obj_rot_scale|1|
|doc/dev/eval/080d9200.plate.txt|write_oam_entry_with_tile_inc|append_8bpp_obj|1|
|doc/dev/eval/080d9200.plate.txt|write_pack_obj_attr_by_dir_stacked|append_centered_8bpp_obj_rot_scale|1|
|doc/dev/eval/080d925c.plate.txt|write_pack_obj_attr_by_dir_stacked|append_centered_8bpp_obj_rot_scale|1|
|doc/dev/eval/080d933c.plate.txt|write_pack_obj_attr_by_dir_split|append_centered_obj_rot_scale|1|
|doc/dev/eval/080e6974.plate.txt|write_oam_entry_with_tile_inc|append_8bpp_obj|1|

## R5 ASCII plate

下列 13 个本段入口和 8 个段外入口以地址对应的 text 正文为准，共 21 个原生 plate。

### 080f6260 append_centered_alpha_obj_rot_scale

```text
Append a double-size affine OBJ with 0x0700 ORed into attr0 for alpha mode. Take X and Y from the low and high halves of r0. For an exact shape/size code in u16(r1), subtract half the nominal width and height. Store u16(r2) as attr2. Use the high half of r3 for Q8 scale and the low half for the angle modulo 128. Return if the OBJ count is 128 or the matrix count is 32. On success advance both counts.
```

### 080f6450 append_8bpp_obj

```text
Append an 8bpp OBJ unless the shadow count at offset 0x400 equals 128. Take X and Y from the low and high halves of r0. Use bits 15:8 of r1 for attr0 and bits 7:1 for attr1 bits 15:9. Force attr0 bit 13. Keep priority bits 11:10 of r2 and double its low nine tile bits for attr2. Increment the OBJ count.
```

### 080f64dc append_8bpp_obj_with_attr1_flags

```text
Append an 8bpp OBJ unless the shadow count at offset 0x400 equals 128. Take X and Y from the low and high halves of r0 and packed flags from u16(r1). Force attr0 bit 13 and OR u16(r3) into attr1. Keep priority bits 11:10 of r2 and double its low nine tile bits for attr2. Increment the OBJ count.
```

### 080f6578 append_8bpp_alpha_obj

```text
Append an 8bpp OBJ with 0x2400 ORed into attr0 for alpha mode. Take X and Y from the low and high halves of r0 and packed flags from u16(r1). Keep priority bits 11:10 of r2 and double its low nine tile bits for attr2. Return if the shadow count at offset 0x400 equals 128. Otherwise increment the count after writing.
```

### 080f6604 append_centered_8bpp_alpha_obj_rot_scale

```text
Append a double-size affine 8bpp OBJ with 0x2700 ORed into attr0 for alpha mode. Take packed XY from r0. For an exact shape/size code in u16(r1), subtract half the nominal width and height. Store the low halfword of r2 shifted left by one as attr2. Use the high half of r3 for Q8 scale and the low half for the angle modulo 128. Return if the OBJ count is 128 or the matrix count is 32. On success advance both counts.
```

### 080f67f4 write_oam_entry_with_slot_check

```text
Load the OBJ shadow pointer at gPrng+0x1bc. Return if its byte count at offset 0x400 equals 128. Take X and Y from the low and high halves of r0 and packed flags from u16(r1). OR u16(r3) into attr1 and store u16(r2) as attr2. Increment the OBJ count after writing the three halfwords.
```

### 080f6878 write_oam_entry_with_slot_check_b

```text
Load the OBJ shadow pointer at gPrng+0x1bc. Return if its byte count at offset 0x400 equals 128. Use the low nine bits of r0 for X and the low eight bits of r1 for Y. Use bits 15:8 of r2 for attr0 and bits 7:1 for attr1 bits 15:9. Store u16(r3) as attr2 and increment the OBJ count.
```

### 080f68ec append_centered_obj_rot_scale

```text
Append a double-size affine OBJ with 0x0300 ORed into attr0. Take packed XY from r0. For an exact shape/size code in u16(r1), subtract half the nominal width and height. Store u16(r2) as attr2. Use the high half of r3 for Q8 scale and the low half for the angle modulo 128. Return if the OBJ count is 128 or the matrix count is 32. On success advance both counts.
```

### 080f6adc append_centered_obj_scale_diagonal

```text
Append a double-size affine OBJ with 0x0300 ORed into attr0. Take packed XY from r0. For an exact shape/size code in u16(r1), subtract half the nominal width and height. Store u16(r2) as attr2. Write the low and high halves of r3 to PA and PD, with PB and PC zero. Return if the OBJ count is 128 or the matrix count is 32. On success advance both counts.
```

### 080f6ccc append_centered_8bpp_obj_rot_scale

```text
Append a double-size affine 8bpp OBJ with 0x2300 ORed into attr0. Take packed XY from r0. For an exact shape/size code in u16(r1), subtract half the nominal width and height. Keep priority bits 11:10 of r2 and double its low nine tile bits for attr2. Use the high half of r3 for Q8 scale and the low half for the angle modulo 128. Return if the OBJ count is 128 or the matrix count is 32. On success advance both counts.
```

### 080f6ec8 append_centered_8bpp_obj_scale_diagonal

```text
Append a double-size affine 8bpp OBJ with 0x2300 ORed into attr0. Take packed XY from r0. For an exact shape/size code in u16(r1), subtract half the nominal width and height. Keep priority bits 11:10 of r2 and double its low nine tile bits for attr2. Write the low and high halves of r3 to PA and PD, with PB and PC zero. Return if the OBJ count is 128 or the matrix count is 32. On success advance both counts.
```

### 080f70c4 push_oam_entry_to_aob_slot

```text
Copy attr0, attr1 and attr2 from the three halfwords at r0 into the next eight-byte OBJ shadow entry. Preserve the fourth halfword for affine coefficients. Return when the byte count at shadow offset 0x400 equals 128. Otherwise increment the count after the copy.
```

### 080f7108 append_centered_obj_affine_matrix

```text
Append a double-size affine OBJ with 0x0300 ORed into attr0. Take packed XY from r0. For an exact shape/size code in the low half of r1, subtract half the nominal width and height. Store the high half of r1 as attr2. Take PA and PB from the high and low halves of r2, then PC and PD from the high and low halves of r3. Return if the OBJ count is 128 or the matrix count is 32. On success advance both counts.
```

### 080c0760 write_card_image_oam_grid

```text
Attempt20 OAM writes as a 5-row,4-column card grid. The tile argument is0xe1+0x40*row+4*column; append_8bpp_obj doubles its char-name bits. Nonzero r0 adds packed attribute0x400. The normal row attribute is0x80, bottom row0x4080, right column0x8080, and bottom-right0x40. r1 is overwritten at entry.
```

### 080d0150 render_zone_card_detail_pair_oam

```text
Draw the two small-card images for the mode7 detail dialog. Derive a Q8 scale from u16[gPrng+0x20c] and the packed phase using signed division and modulo8. The ordinal at font+0xa14 selects which side uses append_centered_8bpp_obj_rot_scale; the other uses append_8bpp_obj. Place both from the dialog row count and cached Y.
```

### 080d46a8 render_pack_card_outline_obj

```text
Draw the pack-card outline with OAM priority r0. Layout0 uses one32x64 OBJ; layout1 uses three32x16 OBJs for an80px-wide resource; layout2 combines32x32 and32x16 OBJs. Use stored tile indices, X/Y and palette bank. Scale256 uses the normal writer; other scales use append_centered_obj_rot_scale. Advance the pulse phase modulo its period and adjust colors14/15 in the selected bank with a triangular factor. No flip-state argument is consumed.
```

### 080d5184 render_pack_card_slot_oam

```text
Render up to four visible card-slot sprites using pack_ui_state+0xc list/scroll fields. Select an anchor from the current descriptor and count, include the preceding slot(s) required by the signed interpolation direction, and skip negative indices. Derive wrapped Y from the shared scroll value and cycle four tile columns. Clamp priority to3 and pass the packed32x64 shape0x80c0 to append_8bpp_obj.
```

### 080d5264 write_pack_obj_card_entry

```text
Write two8bpp card sprites for slot, using tile base256+8*(slot&3)+192*(slot>>2) and the next half at+128. Clamp priority to3. Emit nothing for x_scale==0. At x_scale==256 use ordinary OAM writes; otherwise use append_centered_8bpp_obj_scale_diagonal with independent diagonal scales x=(u16)x_scale and y=256. The third parameter is OAM priority, not a sprite type.
```

### 080d5470 render_pack_new_badges_pulse_oam

```text
Advance the30-frame Q8 pulse scale between192 and256 and hue-rotate seven resource colors into OBJ palette10 colors9..15. With prefix_count==0, render all bit3-marked badge entries only when descriptor bit7 is set. A nonzero prefix_count enables rendering regardless of that bit and limits indices to below prefix_count. Use append_centered_obj_rot_scale with scale in r3 high16 and angle low16=0; clamp priority to3.
```

### 080fbd98 render_starter_deck_info_panel_oam

```text
Draw the starter deck panel. Set k to bits 4:2 of the word at 0x020297e4. When r0 is nonzero, call append_8bpp_obj at (28 + 32*k, 96) with tile index 0x4c. Call append_8bpp_obj six times at (28 + 32*i, 96) for i = 0..5. Then call write_oam_entry_from_packed_args six times at (24 + 32*i, 68) with packed flags 0x4080 and attr2 = 0x7100 + 64*k + 4*i.
```

### 08107b90 write_oam_entry_priority_aware

```text
Select the 8bpp OBJ writer for the card list and card statistics panels. Pass packed XY in r0, packed flags in u16(r1) and tile and priority in u16(r2). If (u16[0x0202f3de] & 0x6002) == 0x6000 and r3 == 0, call append_8bpp_alpha_obj. Otherwise call append_8bpp_obj. Return 1.
```

## 仅现有 eval 文件的正文

以下 5 处依据已校准的原生正文与实际 BL 修订旧记录。080d71f4 的两条路径见 asm/18_pack_card_info.s:2495–2527。080d9200 和 080d925c 的 32x64 形状、零缩放早退及形状实参见该文件 6715–6774，080d9266 留存 r2、080d9286..928a 恢复并比较它。080d933c 在 080d93dc..93e6 令 r1=0x4080、r3=scale<<16。080e6974 在 asm/19_pack_eligibility_anim.s:15575–15599 测 menu+0x0e 的 bit 1 并调用四次。对应原生对象无需写入。

### eval 080d71f4

```text
Subtract 16 from packed X and 32 from packed Y in r0. For scale r2 == 0x100, call append_8bpp_obj. Otherwise call append_centered_8bpp_obj_rot_scale with scale in the high half of r3 and angle zero. Both paths pass shape/size 0x80c0 and the tile attribute argument (r1 & 0x3f) << 10.
```

### eval 080d9200

```text
Draw one unscaled 32x64 pack banner. Derive the tile base from slot r0, subtract 16 and 32 from the packed coordinates in r1 and clamp priority r2 to 3. Pass shape/size 0x80c0 to append_8bpp_obj. The affine sibling at 0x080d925c uses append_centered_8bpp_obj_rot_scale.
```

### eval 080d925c

```text
Draw one affine 32x64 pack banner for slot r0 at packed coordinates r1. Return when scale r2 is zero. Clamp priority r3 to 3, derive the tile base from the slot and call append_centered_8bpp_obj_rot_scale with shape/size 0x80c0, Q8 scale in the high half of the last argument and angle zero.
```

### eval 080d933c

```text
Animate NEW badges and paging arrows with priority r0 clamped to 3. Pulse the Q8 scale between 256 and 192 over 30 frames. For records with bit 0 at offset 0x1c set, call append_centered_obj_rot_scale with shape/size 0x4080 and angle zero. Rotate seven badge colors in OBJ bank 14 and twelve arrow colors in bank 12 with opposite hue offsets. Move the available paging arrows horizontally with a triangular displacement.
```

### eval 080e6974

```text
Append menu frame entries using fixed cap tiles and five-piece middle runs. The first Y is menu[0x0a] + 6. Bit 0 of menu[0x0e] enables a second Y at 16 * (((menu[0x0b] >> 4) & 7) + 1) + 6 + ((u16(menu + 0x0f) >> 2) & 255). Use write_obj_attr_packed for the next layer. When bit 1 of menu[0x0e] is set, issue four additional calls to append_8bpp_obj.
```

## R9 自检

全段 64 个数据自动名均有唯一合法小写槽名、ASCII EOL、精确 LDR 地址和 ROM 反核。10 个改名与既有 ELF 名无冲突。原生 21 段及纯 eval 5 段正文已检查 ASCII。落地核对 13 个原生 Function ID 和 body、64 个数据类型及入出边、现有 gPrng 的 475 条入边、74 个改名直调及两个段外 EOL，再按项目导出、汇编并逐字节比较完整 ROM。当前提案无待决语义。
