# Refine Proposal: F20-Seg-1 [080e90a0..080ea0a0)

## 段测绘

依据 [F20 地址序路线图](20_anim_jp_tileblit.md) §五。本段含 26 个既有函数、206 个 word、47 个数据自动槽、19 处结构化对齐和 3 个 .byte 原始块。按源码指令与 word 注释、对齐和原始块重建完整 4,096 B，与原 ROM 逐字节相等。

原生只读库存 `output/ghidra-runs/F20-Seg-1/native-before.json` SHA256 `970235579538140b52f1e6d52ae4614f715729c380d4b43774133bb03aa1e61b`。直接调用者库存 `function-context-before.json` SHA256 `7cdb762357ca812a6bde8a0ddf667f87964258a9e37d3786589b284abcbb908a`。

| 入口 | 既有函数 | 源码行 |
|---|---|---:|
|080e90a0|clear_anim_ctrl_aux_fields|5|
|080e90cc|zero_anim_ctrl_fields|29|
|080e90fc|set_anim_ctrl_position_fwd|56|
|080e91a8|bind_anim_ctrl_callback|147|
|080e91f0|set_cell_anim_callback_fields|186|
|080e9254|set_cell_anim_callback_type2|240|
|080e92a4|check_anim_ctrl_loop_is_reversible|284|
|080e9350|apply_cell_anim_frame|369|
|080e9400|bind_cell_anim_to_bank|455|
|080e94a4|init_cell_anim_with_seq|536|
|080e9500|init_cell_anim_sequence_and_frame|583|
|080e957c|advance_cell_anim_frame_guarded|645|
|080e95ec|step_cell_anim_sequence_guarded|703|
|080e9640|set_cell_anim_ctrl_speed|747|
|080e969c|build_oam_attrs_from_cell_with_affine|796|
|080e99f0|check_vram_size_for_type|1239|
|080e9a18|check_img_mapping_type|1267|
|080e9a94|init_img_proxy_fields|1343|
|080e9acc|set_img_proxy_vram_location|1375|
|080e9b40|get_img_proxy_vram_location|1436|
|080e9ba8|check_img_proxy_vram_location_valid|1492|
|080e9c38|init_renderer_img_proxy_fields|1567|
|080e9c74|set_img_proxy_vram_slot|1601|
|080e9ce8|get_renderer_img_proxy_vram_location|1662|
|080e9d54|check_renderer_img_proxy_vram_location_valid|1720|
|080e9de8|load_img_proxy_to_vram|1797|

## 原始块分类与引用扫描

| 范围 | 原始字节 | 全 ROM raw / Thumb 位 | 原生与控制流结论 | 处置 |
|---|---|---|---|---|
|[080e9340,080e9350)|011c0331802040028840000c70470000|16 个字节地址各 0 / 0|前邻 080e932c BX r1，之后为四格字面量池；后邻 080e9350 为新函数。Thumb 解码可见寄存器位移组合、080e934c BX LR 及 2 B 零尾。无已证独立入口。|保留 .byte，§5.1|
|[080e94a0,080e94a4)|70470000|4 个字节地址各 0 / 0|前邻 080e948c BX r0，之后为四格字面量池；后邻 080e94a4 为新函数。块内 BX LR 和 2 B 零尾。无已证独立入口。|保留 .byte，§5.1|
|[080e99ec,080e99f0)|70470000|4 个字节地址各 0 / 0|前邻 080e99d6 BX r1，之后为五格字面量池；后邻 080e99f0 为新函数。块内 BX LR 和 2 B 零尾。无已证独立入口。|保留 .byte，§5.1|

三个原始块的每个字节在 Ghidra 中均未定义，TMode 为 0，无符号、指令、函数归属及入出引用。按现行 25 个模块的模式及标注机器字节独立扫描 420,369 个 Thumb 位置、375 条 ARM 指令的直接分支、PC 相对读取和取址，三个原始块与下列结构化对齐均无目标命中。ARM 计数包含 00 模块首个 .thumb 之前的 89 条继承初始 ARM 模式的指令。保留原有类型、字节和函数边界，R4 无新建。

19 处既有两字节对齐起址：080e91de、932e、93c6、93fe、948e、95d2、9682、976e、98d6、9a4a、9a92、9abe、9b2a、9c66、9d3e、9dd2、9e82、9ef6、9fb6。逐字节 raw/OR1 唯一物理命中为 080e9a4b 在 08e72fcb。该位置是以 08e72bc0 开始的 6bpp 卡图索引 2050 的第 1035 字节，跨越两个 6-byte 像素组。已导出 `tb2050.bin` 的 4,800 B 与该 ROM 切片一致。依据 [原始图块布局](../../../asm/rom.s#L146) 与 [6bpp 解码](../../../tools/rom-export/export_card_images.py#L151) 判定为像素偶合。既有 .zero 保持原结构，§5.1 只新增上述三块。

## R1–R3 槽计划

覆盖 47 个旧数据自动槽，39 个 EQ 与 8 条新增 DATA 边。所有新槽标签和目标标签使用 USER_DEFINED，逐槽 ASCII EOL 如下。保留现有读槽边、已命名断言槽、数据类型与函数 ID。

| 槽 | 原 Ghidra 主标签 | ROM u32 | 动作 | REF 目标 | GAS 值表达式 | 新槽名 | Thumb 读槽 PC | ASCII EOL |
|---|---|---|---|---|---|---|---|---|
|080e90f4|DAT_080e90f4|00000225|EQ_NEW|-|G2D_ANIM_ASSERT_LINE_RESET_CALLBACK|g2d_anim_assert_line_reset_callback_source_90f4|080e90d6|Assertion line 549 in g2d_Animation.c checks pCallBack.|
|080e9134|DAT_080e9134|09e4a4a8|REF_ADD|09e4a4a8|g2d_animation_c_filename|reset_anim_ctrl_position_assert_filename_source_9134|080e9104|File string shared by both initial controller assertions.|
|080e9138|DAT_080e9138|0000023b|EQ_NEW|-|G2D_ANIM_ASSERT_LINE_RESET_POSITION|g2d_anim_assert_line_reset_position_source_9138|080e9106|Assertion line 571 in g2d_Animation.c checks pAnimCtrl.|
|080e913c|DAT_080e913c|09e4a49c|REF_ADD|09e4a49c|assert_panimctrl|reset_anim_ctrl_position_assert_ctrl_source_913c|080e9108|pAnimCtrl expression shared by both initial assertions.|
|080e91e8|DAT_080e91e8|00000261|EQ_NEW|-|G2D_ANIM_ASSERT_LINE_BIND_SEQUENCE|g2d_anim_assert_line_bind_sequence_source_91e8|080e91c6|Assertion line 609 in g2d_Animation.c checks pAnimSequence.|
|080e9240|DAT_080e9240|0000027f|EQ_NEW|-|G2D_ANIM_ASSERT_LINE_REGISTER_CALLBACK_CTRL|g2d_anim_assert_line_register_callback_ctrl_source_9240|080e9200|Assertion line 639 in g2d_Animation.c checks pAnimCtrl.|
|080e924c|DAT_080e924c|00000283|EQ_NEW|-|G2D_ANIM_ASSERT_LINE_REGISTER_CALLBACK_KIND|g2d_anim_assert_line_register_callback_kind_source_924c|080e9222|Assertion line 643 in g2d_Animation.c checks type != NNS_G2D_ANMCALLBACKTYPE_SPEC_FRM.|
|080e9294|DAT_080e9294|000002a2|EQ_NEW|-|G2D_ANIM_ASSERT_LINE_REGISTER_FRAME_CALLBACK_CTRL|g2d_anim_assert_line_register_frame_callback_ctrl_source_9294|080e9266|Assertion line 674 in g2d_Animation.c checks pAnimCtrl.|
|080e929c|DAT_080e929c|000002a3|EQ_NEW|-|G2D_ANIM_ASSERT_LINE_REGISTER_FRAME_CALLBACK_FUNC|g2d_anim_assert_line_register_frame_callback_func_source_929c|080e9276|Assertion line 675 in g2d_Animation.c checks (void*)pFunc.|
|080e9334|DAT_080e9334|000002bb|EQ_NEW|-|G2D_ANIM_ASSERT_LINE_LOOP_MODE_CTRL|g2d_anim_assert_line_loop_mode_ctrl_source_9334|080e92ae|Assertion line 699 in g2d_Animation.c checks pAnimCtrl.|
|080e956c|DAT_080e956c|00000101|EQ_NEW|-|G2D_CELLANIM_ASSERT_LINE_REBIND_SEQUENCE|g2d_cellanim_assert_line_rebind_sequence_source_956c|080e951e|Assertion line 257 in g2d_CellAnimation.c checks pAnimSeq.|
|080e9574|DAT_080e9574|00000103|EQ_NEW|-|G2D_CELLANIM_ASSERT_LINE_REBIND_CELL_ANIM_TYPE|g2d_cellanim_assert_line_rebind_cell_anim_type_source_9574|080e9530|Assertion line 259 in g2d_CellAnimation.c checks NNS_G2dGetAnimSequenceAnimType(pAnimSeq) == NNS_G2D_ANIMATIONTYPE_CELL.|
|080e95dc|DAT_080e95dc|00000123|EQ_NEW|-|G2D_CELLANIM_ASSERT_LINE_ADVANCE_SEQUENCE|g2d_cellanim_assert_line_advance_sequence_source_95dc|080e959c|Assertion line 291 in g2d_CellAnimation.c checks pCellAnim->animCtrl.pAnimSequence.|
|080e95e4|DAT_080e95e4|00000125|EQ_NEW|-|G2D_CELLANIM_ASSERT_LINE_ADVANCE_CELL_ANIM_TYPE|g2d_cellanim_assert_line_advance_cell_anim_type_source_95e4|080e95b0|Assertion line 293 in g2d_CellAnimation.c checks the animation sequence type is NNS_G2D_ANIMATIONTYPE_CELL.|
|080e9638|DAT_080e9638|00000143|EQ_NEW|-|G2D_CELLANIM_ASSERT_LINE_SELECT_FRAME_SEQUENCE|g2d_cellanim_assert_line_select_frame_sequence_source_9638|080e960e|Assertion line 323 in g2d_CellAnimation.c checks pCellAnim->animCtrl.pAnimSequence.|
|080e9688|DAT_080e9688|0000015f|EQ_NEW|-|G2D_CELLANIM_ASSERT_LINE_SET_SPEED_CTRL|g2d_cellanim_assert_line_set_speed_ctrl_source_9688|080e964c|Assertion line 351 in g2d_CellAnimation.c checks pCellAnim.|
|080e9774|DAT_080e9774|000002ab|EQ_NEW|-|G2D_CELL_DATA_ASSERT_LINE_OAM_DST|g2d_cell_data_assert_line_oam_dst_source_9774|080e96e8|Assertion line 683 in g2d_Cell_data.h checks pDst.|
|080e977c|DAT_080e977c|000001ff|EQ_REUSE|-|OAM_ATTR1_X_MASK|oam_attr1_x_mask_source_977c|080e971a|Extract the low nine X-coordinate bits from OAM attr1.|
|080e9780|DAT_080e9780|ffffff00|EQ_NEW|-|OAM_COORD_SIGN_EXTEND_MASK|oam_coord_sign_extend_mask_source_9780|080e9724, 080e973a|Fill high bits after the sign-bit test on the 9-bit X or 8-bit Y coordinate.|
|080e98d8|DAT_080e98d8|c000c000|EQ_NEW|-|OAM_ATTR01_SHAPE_SIZE_MASK|oam_attr01_shape_size_mask_source_98d8|080e9798|Extract attr0 shape bits 14:15 and attr1 size bits 14:15 from packed attr0/attr1.|
|080e98dc|DAT_080e98dc|09e4acaa|REF_ADD|09e4acaa|oam_shape_size_widths|oam_shape_size_widths_origin_offset_source_98dc|080e97a8|Width in pixels for the object whose center correction is being prepared.|
|080e98e0|DAT_080e98e0|09e4acc2|REF_ADD|09e4acc2|oam_shape_size_heights|oam_shape_size_heights_origin_offset_source_98e0|080e97b0|Height in pixels for the object whose center correction is being prepared.|
|080e98e4|DAT_080e98e4|00001000|EQ_NEW|-|OAM_AFFINE_PRODUCT_BIAS_LO|oam_affine_product_bias_lo_source_98e4|080e9808, 080e9848|Low half of the +0x1000 bias added to each signed 64-bit product sum before its shift by 12.|
|080e98e8|DAT_080e98e8|00000000|EQ_NEW|-|OAM_AFFINE_PRODUCT_BIAS_HI|oam_affine_product_bias_hi_source_98e8|080e980a, 080e984a|Zero high half of the 64-bit affine product bias. ADC propagates carry from its low half.|
|080e98f0|DAT_080e98f0|000001d5|EQ_NEW|-|GX_OAM_ASSERT_LINE_TRANSFORM_EFFECT|gx_oam_assert_line_transform_effect_source_98f0|080e989c|Assertion line 469 in g2_oam.h checks the effect value is one of the listed GX_OAM_EFFECT values.|
|080e98fc|DAT_080e98fc|c1fffcff|EQ_NEW|-|OAM_ATTR01_EFFECT_PARAM_CLEAR_MASK|oam_attr01_effect_param_clear_mask_source_98fc|080e98cc|Clear packed attr0 effect bits 8:9 and attr1 affine parameter bits 9:13 before inserting the new effect.|
|080e99d8|DAT_080e99d8|c1fffcff|EQ_NEW|-|OAM_ATTR01_EFFECT_PARAM_CLEAR_MASK|oam_attr01_effect_param_clear_mask_source_99d8|080e9902|Clear effect and affine parameter fields before inserting affine mode and the five-bit index.|
|080e99dc|DAT_080e99dc|c000c000|EQ_NEW|-|OAM_ATTR01_SHAPE_SIZE_MASK|oam_attr01_shape_size_mask_source_99dc|080e9914|Extract the destination object shape and size fields for the width and height lookups.|
|080e99e0|DAT_080e99e0|09e4acaa|REF_ADD|09e4acaa|oam_shape_size_widths|oam_shape_size_widths_transform_offset_source_99e0|080e9924|Width in pixels for the half-extent correction of the destination object.|
|080e99e4|DAT_080e99e4|09e4acc2|REF_ADD|09e4acc2|oam_shape_size_heights|oam_shape_size_heights_transform_offset_source_99e4|080e992c|Height in pixels for the half-extent correction of the destination object.|
|080e99e8|DAT_080e99e8|fe00ff00|EQ_NEW|-|OAM_ATTR01_XY_CLEAR_MASK|oam_attr01_xy_clear_mask_source_99e8|080e99a0|Clear packed attr0 Y bits 0:7 and attr1 X bits 0:8 before writing transformed coordinates.|
|080e9a38|DAT_080e9a38|00100010|EQ_NEW|-|G2D_OBJ_MAPPING_1D_64K|g2d_obj_mapping_1d_64k_source_9a38|080e9a24|Mapping code with a 64 KiB source-data limit in this check.|
|080e9a4c|DAT_080e9a4c|00200010|EQ_NEW|-|G2D_OBJ_MAPPING_1D_128K|g2d_obj_mapping_1d_128k_source_9a4c|080e9a3c|Mapping code with a 128 KiB source-data limit in this check.|
|080e9a50|DAT_080e9a50|00300010|EQ_NEW|-|G2D_OBJ_MAPPING_1D_256K|g2d_obj_mapping_1d_256k_source_9a50|080e9a42|Mapping code with a 256 KiB source-data limit in this check.|
|080e9ac4|DAT_080e9ac4|00000175|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_INIT_IMAGE_PROXY|g2d_image_assert_line_init_image_proxy_source_9ac4|080e9a9e|Assertion line 373 in g2d_Image.c checks pImg.|
|080e9b34|DAT_080e9b34|00000189|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_SET_IMAGE_VRAM_TYPE|g2d_image_assert_line_set_image_vram_type_source_9b34|080e9aec|Assertion line 393 in g2d_Image.c checks the VRAM type is in the range 0..2.|
|080e9b9c|DAT_080e9b9c|0000019d|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_GET_IMAGE_VRAM_TYPE|g2d_image_assert_line_get_image_vram_type_source_9b9c|080e9b5e|Assertion line 413 in g2d_Image.c checks the VRAM type is in the range 0..2.|
|080e9c28|DAT_080e9c28|000001af|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_TEST_IMAGE_PROXY|g2d_image_assert_line_test_image_proxy_source_9c28|080e9bb4|Assertion line 431 in g2d_Image.c checks pImg.|
|080e9c6c|DAT_080e9c6c|000001c1|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_INIT_PALETTE_PROXY|g2d_image_assert_line_init_palette_proxy_source_9c6c|080e9c42|Assertion line 449 in g2d_Image.c checks pImg.|
|080e9cdc|DAT_080e9cdc|000001d5|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_SET_PALETTE_VRAM_TYPE|g2d_image_assert_line_set_palette_vram_type_source_9cdc|080e9c94|Assertion line 469 in g2d_Image.c checks the VRAM type is in the range 0..2.|
|080e9d48|DAT_080e9d48|000001e9|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_GET_PALETTE_VRAM_TYPE|g2d_image_assert_line_get_palette_vram_type_source_9d48|080e9d06|Assertion line 489 in g2d_Image.c checks the VRAM type is in the range 0..2.|
|080e9dd8|DAT_080e9dd8|000001fb|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_TEST_PALETTE_PROXY|g2d_image_assert_line_test_palette_proxy_source_9dd8|080e9d60|Assertion line 507 in g2d_Image.c checks pImg.|
|080e9e88|DAT_080e9e88|00000221|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_LOAD_SOURCE|g2d_image_assert_line_load_src_data_source_9e88|080e9dfc|Assertion line 545 in g2d_Image.c checks pSrcData.|
|080e9e90|DAT_080e9e90|00000222|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_LOAD_OUTPUT_PROXY|g2d_image_assert_line_load_output_proxy_source_9e90|080e9e0c|Assertion line 546 in g2d_Image.c checks pImgProxy.|
|080e9e9c|DAT_080e9e9c|00000226|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_LOAD_DATA_SIZE|g2d_image_assert_line_load_data_size_source_9e9c|080e9e3e|Assertion line 550 in g2d_Image.c checks IsValidDataSize_(pSrcData, type).|
|080e9f08|DAT_080e9f08|080e9f0c|REF_ADD|080e9f0c|switchD_080e9ef4__switchdataD_080e9f0c|img_proxy_width_code_dispatch_table_source_9f08|080e9eee|Base of the 32-entry even-address MOV PC table indexed by the source width W at +2.|
|080e9fb8|DAT_080e9fb8|080e9fbc|REF_ADD|080e9fbc|switchD_080e9fb4__switchdataD_080e9fbc|img_proxy_height_code_dispatch_table_source_9fb8|080e9fae|Base of the 32-entry even-address MOV PC table indexed by the source height H at +0.|

### 新增定义与复用

| 原值 | 常量 | 位置 |
|---|---|---|
|00000101|G2D_CELLANIM_ASSERT_LINE_REBIND_SEQUENCE|constants/card_info.inc|
|00000103|G2D_CELLANIM_ASSERT_LINE_REBIND_CELL_ANIM_TYPE|constants/card_info.inc|
|00000123|G2D_CELLANIM_ASSERT_LINE_ADVANCE_SEQUENCE|constants/card_info.inc|
|00000125|G2D_CELLANIM_ASSERT_LINE_ADVANCE_CELL_ANIM_TYPE|constants/card_info.inc|
|00000143|G2D_CELLANIM_ASSERT_LINE_SELECT_FRAME_SEQUENCE|constants/card_info.inc|
|0000015f|G2D_CELLANIM_ASSERT_LINE_SET_SPEED_CTRL|constants/card_info.inc|
|00000175|G2D_IMAGE_ASSERT_LINE_INIT_IMAGE_PROXY|constants/card_info.inc|
|00000189|G2D_IMAGE_ASSERT_LINE_SET_IMAGE_VRAM_TYPE|constants/card_info.inc|
|0000019d|G2D_IMAGE_ASSERT_LINE_GET_IMAGE_VRAM_TYPE|constants/card_info.inc|
|000001af|G2D_IMAGE_ASSERT_LINE_TEST_IMAGE_PROXY|constants/card_info.inc|
|000001c1|G2D_IMAGE_ASSERT_LINE_INIT_PALETTE_PROXY|constants/card_info.inc|
|000001d5|G2D_IMAGE_ASSERT_LINE_SET_PALETTE_VRAM_TYPE|constants/card_info.inc|
|000001d5|GX_OAM_ASSERT_LINE_TRANSFORM_EFFECT|constants/card_info.inc|
|000001e9|G2D_IMAGE_ASSERT_LINE_GET_PALETTE_VRAM_TYPE|constants/card_info.inc|
|000001fb|G2D_IMAGE_ASSERT_LINE_TEST_PALETTE_PROXY|constants/card_info.inc|
|00000221|G2D_IMAGE_ASSERT_LINE_LOAD_SOURCE|constants/card_info.inc|
|00000222|G2D_IMAGE_ASSERT_LINE_LOAD_OUTPUT_PROXY|constants/card_info.inc|
|00000225|G2D_ANIM_ASSERT_LINE_RESET_CALLBACK|constants/card_info.inc|
|00000226|G2D_IMAGE_ASSERT_LINE_LOAD_DATA_SIZE|constants/card_info.inc|
|0000023b|G2D_ANIM_ASSERT_LINE_RESET_POSITION|constants/card_info.inc|
|00000261|G2D_ANIM_ASSERT_LINE_BIND_SEQUENCE|constants/card_info.inc|
|0000027f|G2D_ANIM_ASSERT_LINE_REGISTER_CALLBACK_CTRL|constants/card_info.inc|
|00000283|G2D_ANIM_ASSERT_LINE_REGISTER_CALLBACK_KIND|constants/card_info.inc|
|000002a2|G2D_ANIM_ASSERT_LINE_REGISTER_FRAME_CALLBACK_CTRL|constants/card_info.inc|
|000002a3|G2D_ANIM_ASSERT_LINE_REGISTER_FRAME_CALLBACK_FUNC|constants/card_info.inc|
|000002ab|G2D_CELL_DATA_ASSERT_LINE_OAM_DST|constants/card_info.inc|
|000002bb|G2D_ANIM_ASSERT_LINE_LOOP_MODE_CTRL|constants/card_info.inc|
|00100010|G2D_OBJ_MAPPING_1D_64K|constants/card_info.inc|
|00200010|G2D_OBJ_MAPPING_1D_128K|constants/card_info.inc|
|00300010|G2D_OBJ_MAPPING_1D_256K|constants/card_info.inc|
|00000000|OAM_AFFINE_PRODUCT_BIAS_HI|constants/oam_attr.inc|
|00001000|OAM_AFFINE_PRODUCT_BIAS_LO|constants/oam_attr.inc|
|c000c000|OAM_ATTR01_SHAPE_SIZE_MASK|constants/oam_attr.inc|
|c1fffcff|OAM_ATTR01_EFFECT_PARAM_CLEAR_MASK|constants/oam_attr.inc|
|fe00ff00|OAM_ATTR01_XY_CLEAR_MASK|constants/oam_attr.inc|
|ffffff00|OAM_COORD_SIGN_EXTEND_MASK|constants/oam_attr.inc|

复用 `constants/oam_attr.inc` 的 `OAM_ATTR1_X_MASK`。同值的决斗附加字段、滚动条掩码和数值 511 属于各自用途。断言行按文件及具体断言角色命名，同值的装备分值、卡框 tile 或回调类型属于其他用途。OAM 64 位积和的低半加数为 +0x1000，在右移 12 后贡献 +1 个结果低位。先前动画路径使用 +0x800 的舍入偏置。两次使用的形状尺寸掩码共享定义，两次使用的效果和仿射索引清除掩码亦共享定义。

080e9134/913c 使用已有 USER 字符串标签 `g2d_animation_c_filename` 和 `assert_panimctrl`。080e98dc/99e0 及 080e98e0/99e4 连接下列 R7 两张外部表。上述六槽在操作数 0 新建 primary USER_DEFINED DATA 边。080e9f08/9fb8 同样新建 DATA 边，目标处保留原 ANALYSIS 主符号和 ID 914、949，在 GNU 源码中另行投影。

## 两张内部 MOV PC 分发表的 GNU 投影

两个 32 格表由 `080e9ef4` 与 `080e9fb4` 的 Thumb MOV PC 分发。`NNSG2dCharacterData` 的前两个半字依次为高度 H（+0）和宽度 W（+2）。`080e9ee4` 读取 W，使用 `080e9f08` 的宽度表基址；`080e9fa4` 读取 H，使用 `080e9fb8` 的高度表基址。源值减一后在无符号 0..31 范围内查表。所有内部目标地址为偶数，维持 Thumb 状态。Ghidra 的类型、已有表内边和 ANALYSIS 符号状态保持。下表列出 64 格表项和两个基址槽的 66 个 GNU-only 投影。 [结构定义](../../../refs/NitroSystem/include/nnsys/g2d/fmt/g2d_Character_data.h#L98)

| 槽 | 原值 | GAS 表达式 |
|---|---|---|
|080e9f08|080e9f0c|switchD_080e9ef4__switchdataD_080e9f0c|
|080e9f0c|080e9fa0|switchD_080e9ef4__caseD_1|
|080e9f10|080e9f8c|switchD_080e9ef4__caseD_2|
|080e9f14|080e9fa0|switchD_080e9ef4__caseD_1|
|080e9f18|080e9f90|switchD_080e9ef4__caseD_4|
|080e9f1c|080e9fa0|switchD_080e9ef4__caseD_1|
|080e9f20|080e9fa0|switchD_080e9ef4__caseD_1|
|080e9f24|080e9fa0|switchD_080e9ef4__caseD_1|
|080e9f28|080e9f94|switchD_080e9ef4__caseD_8|
|080e9f2c|080e9fa0|switchD_080e9ef4__caseD_1|
|080e9f30|080e9fa0|switchD_080e9ef4__caseD_1|
|080e9f34|080e9fa0|switchD_080e9ef4__caseD_1|
|080e9f38|080e9fa0|switchD_080e9ef4__caseD_1|
|080e9f3c|080e9fa0|switchD_080e9ef4__caseD_1|
|080e9f40|080e9fa0|switchD_080e9ef4__caseD_1|
|080e9f44|080e9fa0|switchD_080e9ef4__caseD_1|
|080e9f48|080e9f98|switchD_080e9ef4__caseD_10|
|080e9f4c|080e9fa0|switchD_080e9ef4__caseD_1|
|080e9f50|080e9fa0|switchD_080e9ef4__caseD_1|
|080e9f54|080e9fa0|switchD_080e9ef4__caseD_1|
|080e9f58|080e9fa0|switchD_080e9ef4__caseD_1|
|080e9f5c|080e9fa0|switchD_080e9ef4__caseD_1|
|080e9f60|080e9fa0|switchD_080e9ef4__caseD_1|
|080e9f64|080e9fa0|switchD_080e9ef4__caseD_1|
|080e9f68|080e9fa0|switchD_080e9ef4__caseD_1|
|080e9f6c|080e9fa0|switchD_080e9ef4__caseD_1|
|080e9f70|080e9fa0|switchD_080e9ef4__caseD_1|
|080e9f74|080e9fa0|switchD_080e9ef4__caseD_1|
|080e9f78|080e9fa0|switchD_080e9ef4__caseD_1|
|080e9f7c|080e9fa0|switchD_080e9ef4__caseD_1|
|080e9f80|080e9fa0|switchD_080e9ef4__caseD_1|
|080e9f84|080e9fa0|switchD_080e9ef4__caseD_1|
|080e9f88|080e9f9c|switchD_080e9ef4__caseD_20|
|080e9fb8|080e9fbc|switchD_080e9fb4__switchdataD_080e9fbc|
|080e9fbc|080ea050|switchD_080e9fb4__caseD_1|
|080e9fc0|080ea03c|switchD_080e9fb4__caseD_2|
|080e9fc4|080ea050|switchD_080e9fb4__caseD_1|
|080e9fc8|080ea040|switchD_080e9fb4__caseD_4|
|080e9fcc|080ea050|switchD_080e9fb4__caseD_1|
|080e9fd0|080ea050|switchD_080e9fb4__caseD_1|
|080e9fd4|080ea050|switchD_080e9fb4__caseD_1|
|080e9fd8|080ea044|switchD_080e9fb4__caseD_8|
|080e9fdc|080ea050|switchD_080e9fb4__caseD_1|
|080e9fe0|080ea050|switchD_080e9fb4__caseD_1|
|080e9fe4|080ea050|switchD_080e9fb4__caseD_1|
|080e9fe8|080ea050|switchD_080e9fb4__caseD_1|
|080e9fec|080ea050|switchD_080e9fb4__caseD_1|
|080e9ff0|080ea050|switchD_080e9fb4__caseD_1|
|080e9ff4|080ea050|switchD_080e9fb4__caseD_1|
|080e9ff8|080ea048|switchD_080e9fb4__caseD_10|
|080e9ffc|080ea050|switchD_080e9fb4__caseD_1|
|080ea000|080ea050|switchD_080e9fb4__caseD_1|
|080ea004|080ea050|switchD_080e9fb4__caseD_1|
|080ea008|080ea050|switchD_080e9fb4__caseD_1|
|080ea00c|080ea050|switchD_080e9fb4__caseD_1|
|080ea010|080ea050|switchD_080e9fb4__caseD_1|
|080ea014|080ea050|switchD_080e9fb4__caseD_1|
|080ea018|080ea050|switchD_080e9fb4__caseD_1|
|080ea01c|080ea050|switchD_080e9fb4__caseD_1|
|080ea020|080ea050|switchD_080e9fb4__caseD_1|
|080ea024|080ea050|switchD_080e9fb4__caseD_1|
|080ea028|080ea050|switchD_080e9fb4__caseD_1|
|080ea02c|080ea050|switchD_080e9fb4__caseD_1|
|080ea030|080ea050|switchD_080e9fb4__caseD_1|
|080ea034|080ea050|switchD_080e9fb4__caseD_1|
|080ea038|080ea04c|switchD_080e9fb4__caseD_20|

## R7 段外 OAM 尺寸表

`asm/rom.s:1861` 现有 `.incbin "roms/2343.gba", 0x1E4ACA9, 0x33` 从 `[09e4aca9,09e4acdc)` 载入 51 B。前 1 B 与末 2 B 均为 0，分别保留为 `.zero 1`、`.zero 2`。两个标签对应目前 DEFAULT 动态的 `DAT_09e4acaa` 和 `DAT_09e4acc2`。在原偏移用下列结构替换，保留现有原生目标类型与邻接断言字符串。

```asm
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
```

宽表为 [09e4acaa,09e4acc2)，raw 基址命中 080e98dc、080e99e0；高表为 [09e4acc2,09e4acda)，raw 基址命中 080e98e0、080e99e4。两基址的 Thumb 位模式均无命中。逐字节扫描只有高表内部 09e4acc9 另在 09edc0d9 物理出现。此位置是不对齐的高熵 ROM 尾区字节，见 [FS 尾段分析](../fs-tail-analysis.md) 的 C 段，无已识别的指令、FS 载荷或指针表消费者。保留这个物理计数。两个基址的四处真实入边由具体读槽及后续 u16 读取证明。

查表偏移的字节式为 `shape*8 + size*2`，其中 shape 来自 packed attr0 bits 14:15，size 来自 packed attr1 bits 14:15。三行分别对应方形、横长和竖长，四列对应 size 0..3；两表配对逐项等于 `tools/rom-export/_nns_lib.py` 的 `OBJ_SIZE`。080e97ac/97b4 读取宽与高后乘 2048，080e9928/9930 读取后二分。两个实际消费者是 080e9796..97c2 与 080e9912..9934，置信度 high。

## R5 函数订正

| 入口 | 原名 | 新名 | 依据 |
|---|---|---|---|
|080e90cc|zero_anim_ctrl_fields|reset_anim_callback_fields|90e0..90e8 把三个 word 和一个 halfword 清零；90d8 的断言为 pCallBack，90ba 与 080e9074 传入控制器+0x1C。|
|080e90fc|set_anim_ctrl_position_fwd|reset_anim_ctrl_frame_position|9120..9196 依速度和方向选择 loop-start 或最后一帧，清 +0xC 并执行零增量步进。|
|080e91a8|bind_anim_ctrl_callback|bind_anim_ctrl_sequence|91c8 断言 pAnimSequence，91d0 将该指针写入 ctrl+0x18，91d4 调用位置重置。|
|080e91f0|set_cell_anim_callback_fields|set_anim_ctrl_callback|9202/9214/9224 的 pAnimCtrl、pFunc、SPEC_FRM 断言及 922c..9234 注册回调字段。|
|080e9254|set_cell_anim_callback_type2|set_anim_ctrl_callback_at_frame|9278 断言 pFunc，9280..9288 写类型 2 和指定帧索引；9224 的断言字符串标记该模式为 SPEC_FRM。|
|080e92a4|check_anim_ctrl_loop_is_reversible|check_anim_ctrl_play_mode_loops|9310..9326 返回模式是否为 2 或 4；F19 89e2/89e6 以同一组值决定重启播放，892e 起独立以 3 或 4 判定方向拨转。|
|080e95ec|step_cell_anim_sequence_guarded|select_cell_anim_frame_by_index|961c 按 u16 索引选择当前帧并清位置，成功后在 9626 应用帧；读取既有序列。|
|080e99f0|check_vram_size_for_type|check_img_mapping_type_range|9e16..9e1a 从字符数据+8 取映射码传入，9e28 的断言是 IsValid1DMappingType_；99fc..9a16 检查映射码区间。|
|080e9a18|check_img_mapping_type|check_img_size_for_mapping_type|9a22..9a86 检查映射码及字符数据+0x10 的字节数，9e40 断言 IsValidDataSize_。|
|080e9c38|init_renderer_img_proxy_fields|init_palette_proxy_vram_locations|9c4c..9c5e 把 +8/+C/+10 置为 -1；F00 08015d52 调用后的相同对象走 NCLR 调色板路径。|
|080e9c74|set_img_proxy_vram_slot|set_palette_proxy_vram_location|9c76..9ccc 把 r2 写到 r0+8+4*r1；F00 15d02 与 F20 ea604/ea798/eae3a 均为调色板路径。|
|080e9ce8|get_renderer_img_proxy_vram_location|get_palette_proxy_vram_location|9d12..9d36 从同一 +8+4*type 调色板位置数组按索引读出。|
|080e9d54|check_renderer_img_proxy_vram_location_valid|check_palette_proxy_vram_location_valid|9d74..9dca 测试同一 +8+4*type 调色板位置数组槽是否为 -1。|

仅改上述 13 个既有 Function 名字。保留函数入口、ID、ABI、函数体、已命名断言标签及既有引用。按这 13 个入口同步命名 CSV 和 ASCII 评估 plate。段内依赖由重导跟随；跨范围只做这些更名所必需的既有引用同步。

| 模块 | 实际 BL 位置 | 同步的调用者 plate |
|---|---|---|
| F00 | 080156e6、08015d02、08015d52、08015f12、08015f76 | 080156e0、08015c90、08015d30、08015ea4 |
| F19 | 080e8a0e、080e8ade、080e9074 | 080e88cc |
| F20 后续地址 | 080ea0e4、080ea604、080ea798、080eae3a | 080ea0a0、080ea564、080ea61c、080eadf0 |

### 段内 ASCII PLATE

### 080e90a0

Clear the animation controller callback substructure at +0x1C through reset_anim_callback_fields.

### 080e90cc

Clear the callback kind, context and function words at +0, +4 and +8, and the frame index halfword at +0xC. The input is the callback substructure at controller+0x1C. The assertion is pCallBack at g2d_Animation.c line 549.

### 080e90fc

Reset the current frame pointer to the sequence frame-array base plus eight times its loop-start index, or to the last sequence frame, according to the playback rate and direction. Clear the position accumulator and call step_anim_ctrl_by_frames with zero.

### 080e91a8

Bind r1 as the current animation sequence at controller+0x18, then call reset_anim_ctrl_frame_position. Assert the controller and sequence at g2d_Animation.c lines 608 and 609.

### 080e91f0

Register an animation controller callback. Store r1 as the callback kind at +0x1C, r2 as context at +0x20 and r3 as the function at +0x24, then clear the frame index at +0x28. The kind assertion excludes the specified-frame kind.

### 080e9254

Register a specified-frame animation callback. Set kind 2 at +0x1C, store r1 context at +0x20 and r2 function at +0x24, and write the low halfword of r3 as the frame index at +0x28.

### 080e92a4

Return one for animation play modes 2 and 4, which restart at the sequence boundary. Read the controller override at +0x14 when nonzero, otherwise use the mode at sequence+8.

### 080e9400

Initialize a cell animation from r0 cell animation, r1 animation sequence and r2 cell data bank. Store the bank at +0x30 and -1 at +0x34. Initialize the SRT block at +0x38 and the animation controller, then call init_cell_anim_with_seq with the supplied sequence.

### 080e94a4

Bind the cell sequence in r1 to the cell animation in r0 with bind_anim_ctrl_sequence, then apply its current frame. Assert a nonnull cell animation and sequence and require the cell animation type.

### 080e9500

Save the current frame index, install the supplied sequence, and call select_anim_ctrl_frame_preserving_position with the saved index. Reset through reset_anim_ctrl_frame_position if the index is outside the new sequence, then apply the current frame.

### 080e957c

Advance the cell animation controller by the supplied frame amount. Assert a cell sequence is bound, call step_anim_ctrl_by_frames and apply the current frame if the step reports a frame change.

### 080e95ec

Select the supplied u16 frame index within the current cell animation sequence via select_anim_ctrl_frame_and_reset_position. Apply the current frame if selection succeeds.

### 080e9640

Write the supplied signed fx32 playback rate to cell animation controller+0x10. Assert the cell animation and its bound sequence, then check the embedded controller before the write.

### 080e969c

Copy min(cell count, limit) records from a six-byte-stride cell array into eight-byte-stride OAM records. When requested, adjust coordinates using the fx32 matrix and translation inputs. Use object shape and size to look up the width and height for origin corrections. Return the number copied.

### 080e99f0

Check the unsigned mapping code range for a target type. Accept code minus 0x10 through 0x300000 for types 0 and 1, or through 0x200000 for type 2. Reject other types.

### 080e9a18

Accept type 0 immediately. For other types, read the mapping code at source+8 and byte count at source+0x10. Codes 0 and 0x10 permit 32 KiB; codes 0x00100010, 0x00200010 and 0x00300010 permit 64, 128 and 256 KiB respectively. Reject other codes.

### 080e9acc

Write r2 as the VRAM location of the image proxy slot selected by r1 at r0+4*r1. Assert the proxy and target type, then check the slot before storing.

### 080e9c38

Initialize the three palette proxy VRAM locations at +8, +0xC and +0x10 to -1. Leave the two prefix words unchanged.

### 080e9c74

Write r2 as the VRAM location of the palette proxy slot selected by r1 at r0+8+4*r1. Assert the proxy and target type, then check the slot before storing.

### 080e9ce8

Read the VRAM location from palette proxy+8+4*type after checking the proxy and target type.

### 080e9d54

Return one if the selected VRAM location at palette proxy+8+4*type is different from -1, zero otherwise.

### 080e9de8

Validate source character data r0, destination offset r1, target type r2 and output proxy r3. Copy character data for target type 1 and record the VRAM location. The two 32-entry tables map width W at +2 and height H at +0 to proxy attribute codes.

### 跨段联动 ASCII PLATE

### 080156e0

Truncate the supplied frame index to u16 and call select_cell_anim_frame_by_index for the supplied cell animation.

### 08015c90

Copy source palette data in r0 to OBJ palette RAM at OBJ_PALRAM_BASE+r1 through BIOS CpuFastSet for target type 1. Other target types trigger an assertion. Copy the first two source fields into the output palette proxy in r3 and call set_palette_proxy_vram_location with the target type r2 and destination offset r1.

### 08015d30

GL/IG2D_Main.c core G2D OBJ resource loader, line 813-874, indeg=6. r0=void* pOutState, r1=NNS_G2dCellAnimation** ppAnimCtrl (r8 via 0x4689), r2=G2dObjPathConfig* pPaths {ncer*,nanr*,ncgr*,nclr*}, r3=u32 vramFlags. Stack args: flag0/flag1/pFilePathTable/flag3/bufSize. Sequence: init_img_proxy_fields + init_palette_proxy_vram_locations, load_nce_cell_bank_from_file + load_nanr_anim_bank_from_file, alloc_cell_anim_slot + get_anim_sequence_ptr_by_index + bind_cell_anim_to_bank per seq, optional load_ncgr_char_data_from_file + load_img_proxy_to_vram (NCGR path), optional load_nclr_pltt_data_from_file + copy_pltt_data_to_vram_proxy (NCLR path). Side-effects: VRAM OBJ tile+palette written; ppAnimCtrl slots bound; ImageProxy set.

### 08015ea4

Splits a decimal integer into digits and for each calls select_cell_anim_frame_by_index to set animation frame then dispatch_isd_cell_anim_oam_setup to build OAM entry. Two execution paths: path A (r3!=0): loop divmod(10) to extract decimal digits, one cell anim tick and OAM build per digit; path B (r3==0): same OAM build logic for fixed sequence slots. Each iteration locates pCellAnim via r8 (array base + stride offset). indeg=0; caller not found in callgraph.

Params: r0=void* pCellAnim_base; r1=u16 base_seq_idx; r2=NNS_G2dCellDataBank* pCellBank; r3=s32 value_to_display; sp[0x50]=void* oam_base; sp[0x54]=void* pCell; sp[0x58]=u16 digit_stride; sp[0x5c]=u16 digit_count; sp[0x60]=u32 extra_flag
Returns: void (pop {r0}=lr overwrites r0)
Side effects: [gOamAttrBuildBuf (0x030007f8)+offset]: OAM attrs written via dispatch_isd_cell_anim_oam_setup; cell anim state updated via select_cell_anim_frame_by_index
Constants: __divsi3/__modsi3 divisor=10 (decimal digit extraction); OAM_BUF=gOamAttrBuildBuf (0x030007f8)

### 080e88cc

Apply the animation play mode at a frame boundary. Consult the controller override at +0x14 or the sequence mode. Reverse modes toggle direction at +4. The boundary callback may run before the controller stops at +8 or restarts through reset_anim_ctrl_frame_position. Clamp the current frame pointer to the sequence endpoints.

### 080ea0a0

Load source character data in r0 and update the output image proxy in r3. Call check_img_size_for_mapping_type with the source data and the target type in r2. Copy source character data to OBJ tile VRAM for target type 1 using destination offset r1.

### 080ea564

Copy source palette data in r0 to OBJ palette RAM at 0x05000200+r1 through BIOS CpuFastSet for target type 1. Copy the first two source fields to the output palette proxy in r3 and call set_palette_proxy_vram_location with target type r2 and destination offset r1.

### 080ea61c

Copy palette entries using the count and destination indices in the compression information pCmpInfo in r1. Copy the first two source palette fields into the output palette proxy and call set_palette_proxy_vram_location.

### 080eadf0

Copy the first two fields of the source palette data in r0 to the output palette proxy pPltProxy in r3. Call set_palette_proxy_vram_location with the proxy, target type r2 and supplied VRAM location r1.

## 消费者证据 R6/R8

- high：47 槽的读 PC 均为原生 READ 引用，逐槽 Thumb LDR literal 的基址对齐与偏移取回同一槽。断言行按上表四字节原值和各自紧邻的断言字符串及 suppress_assert_report 调用确认。现行汇编行 35..48、61..73、160..173、195..228、250..274、290..320、599..613、662..678、721..727、754..778、838..843、1062..1067、1348..1354、1390..1397、1450..1457、1497..1502、1571..1578、1616..1620、1676..1683、1725..1731、1806..1843。
- high：OAM 源记录复制的步长和字宽见 080e96da..970a，X/Y 位掩码及符号扩展见 080e971a..9748；可选 fx32 变换的积和与偏置见 080e97de..985e，效果和仿射参数位写在 080e98ba..9910，最终坐标合并于 080e999e..99b2。两张尺寸表用于坐标计算；R8 核对 square、wide、tall 三行与 shape/size 消费者的一致性。
- high：080e9e16 取源 +8 作为 E99F0 的参数，080e9e28 的断言字符串为 IsValid1DMappingType_；E9A18 在 080e9a54..9a86 比较源 +0x10 与 32/64/128/256 KiB，080e9e40 的断言明确 IsValidDataSize_。涉及的调色板代理是两个前缀字后接三格 VRAM 位置的布局；F00 08015cf4..15cfa 复制 NCLR 头，08015d02 注册该位置，08015d4e..15d52 的初始化参数复用随后去往 NCLR 路径的栈对象。

## 实施与验收

原始块三个均按 §5.1 保留，R4 新反汇编与新函数均为 0。R7 切出两张 24 B 维度表并保留外层 3 B 对齐。实施前备份工程，绑定只读库存和本提案，先校验旧值、旧符号、引用与名称冲突，再通过事务写入和冷回读。重导与构建后比较整 ROM，核对 33,554,432 B 和 SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。

低置信度待定项：无。
