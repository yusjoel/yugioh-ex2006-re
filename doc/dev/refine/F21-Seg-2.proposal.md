# Refine Proposal: F21-Seg-2 [080f51ac..080f6260)

## 段测绘

HEAD 56b34350。按 F21 路线图 §五核对 [0x080f51ac,0x080f6260)，共 4,276 B。原生 43 函数、75 个 word 全为 DEFAULT 自动主名，29 处各 2 B 对齐，三个 ROM_INCBIN 共 142 B。源码地址、机器字节、对齐与原始段完整回拼，与对应原 ROM 字节一致。末槽 080f625c 的 0x000001ff 后接 Seg-3 首入口 080f6260。 [总进度](../refine-progress.md) [F21 路线图](21_font_title_scene.md)

原生快照位于 output/ghidra-runs/F21-Seg-2/。native-before.json SHA256 4146be371c0547c0103c20848ee8caa9c4dbc81f344951784a9391217bc509bd, native-target-incoming.json SHA256 df71921c5e40afe88e5577d003b4bb1a4dc2396cf911cf4b250f3ea103357ad1, function-context-before.json SHA256 da5732c4605632d8b299eafffe699d81b07327ee3469c3ddf66e24143b22f92a。回调和 R7 内部字节补库存见 r7-callback-before.json。

| 入口 | 既有函数名 | 汇编标签行 |
|---|---|---:|
|080f51ac|expand_card_name_escape_to_buf|2188|
|080f5228|expand_format_decimal_to_buf|2254|
|080f528c|expand_format_decimal_width_to_buf|2322|
|080f5390|expand_format_text_with_substr|2485|
|080f53ec|format_text_with_decimal_field|2563|
|080f54e0|count_bytes_until_null|2699|
|080f54f4|count_rendered_glyph_units|2723|
|080f5558|round_up_to_decade|2774|
|080f5570|compute_half_ceil|2804|
|080f5588|compute_half_floor|2836|
|080f55d4|disable_blend_and_clear_step|2850|
|080f55fc|clamp_blend_counter_to_target|2873|
|080f5668|tick_blend_step_with_bldcnt|2933|
|080f56dc|clamp_blend_counter_with_bldalpha|3011|
|080f5758|tick_blend_step_with_bldalpha|3094|
|080f57d0|apply_blend_fadeout_flat|3160|
|080f5808|init_blend_fadein_state|3217|
|080f5840|start_blend_fadein_with_target|3248|
|080f58b8|tick_blend_step_by_delta|3314|
|080f5928|start_blend_fade_with_evy|3376|
|080f59a0|advance_blend_evy_step|3442|
|080f5a10|reset_bg_hscroll_regs_and_shadows|3504|
|080f5a4c|reset_bg_vscroll_regs_and_shadows|3537|
|080f5a88|reset_all_bg_scroll_regs_and_shadows|3570|
|080f5a98|upload_pack_vram_and_palette|3579|
|080f5af8|blend_palette_entries_with_factor|3637|
|080f5bd4|sort_array_by_callback_a|3783|
|080f5c78|sort_array_by_callback_b|3886|
|080f5d1c|bsearch_index_by_callback|3971|
|080f5dc0|copy_halfwords_rounded_up|4070|
|080f5de0|copy_halfwords_rounded_up_b|4098|
|080f5e00|advance_lcg_rand_state|4124|
|080f5e1c|clear_obj_shadow_by_palette_range|4156|
|080f5e98|clear_obj_list_entries_range|4224|
|080f5ef4|init_scene_obj_list|4275|
|080f5f28|sort_obj_shadow_list_by_priority|4316|
|080f5fa0|write_obj_affine_from_sin_table|4394|
|080f6074|write_obj_affine_scale_diagonal|4485|
|080f609c|write_obj_affine_rot_scale|4508|
|080f6110|write_oam_entry_attr_pairs_neg_scale|4585|
|080f6144|write_oam_entry_attr_pairs|4614|
|080f616c|write_oam_entry_from_packed_args|4637|
|080f61e4|write_obj_attr_packed|4700|

## 数据块分类

三个裸块的每个地址跑整 ROM 滑窗，覆盖 raw/OR1 并按源和值去重。解析 25 个跟踪模块的已识别 Thumb/ARM 直接分支、PC literal load、Thumb ADR，均无入引用。原生 142 处地址均无符号、定义/owner 及入边，三个裸块前的函数均已返回。

| 区间 | raw / OR1 整 ROM | 判定 | 理由 |
|---|---|---|---|
|[080f5524,080f5558)|0 / 0|§5.1|080f5522 BX LR 后开始。080f5524 起可解为字节串比较叶片，首次不等取两 unsigned byte 之差。080f5544 起是步长 2 B 的 NUL 计数叶片。中间 080f5542 零填充。|
|[080f559e,080f55d4)|0 / 0|§5.1|080f559c BX 返回。080f559e 为两零，080f55a0 起将 gPrng+0x200 低六位设成 31，用 u16(r0) 写 BLDCNT，并将 31 写 BLDY。080f55c8/cc/d0 为此叶片的内部字面量。|
|[080f6050,080f6074)|0 / 0|§5.1|080f604e BX 返回。080f6050 起由 gPrng+0x1bc 取得 OBJ 影子基址，按 slot×32 写同一系数至 PA/PD 并清 PB/PC。080f6070 是其内部 gPrng 字面量，080f6074 是独立函数入口。|

登记上述三段，保留 ROM_INCBIN，共 142 B。段内物理 Thumb 叶片指针 080f5f88 → 080f5f91 落在已反汇编代码，详见回调节。段内无 R4 反汇编。

29 处既有对齐起址 080f525a, 080f528a, 080f52ea, 080f538e, 080f53ea, 080f556e, 080f5586, 080f55f2, 080f562a, 080f56c6, 080f570a, 080f574e, 080f589e, 080f58e2, 080f5986, 080f59ca, 080f5a96, 080f5ae2, 080f5d8a, 080f5dba, 080f5dde, 080f5dfe, 080f5e12, 080f5f7e, 080f6012, 080f6096, 080f6106, 080f613e, 080f61da。整 ROM 仅 08d47fef → 080f5f7f 命中 080f5f7e 的 OR1。来源为非对齐素材滑窗，目标是 080f5f7c BX 后的两零填充字节，原生无入边，无分支或读取消费者，保原对齐。

## R1–R3 槽计划

75 个槽为 48 个 REF_REUSE、9 个 REF_ADD、12 个 EQ_REUSE、5 个 EQ_NEW、1 个 REF_THUMB。新增 USER_DEFINED primary 槽标签和 ASCII EOL，保既有类型、读取边和原操作数。REF_REUSE 的 operand 0 DATA 保原目标、来源和 primary。REF_ADD 增加 operand 0 primary USER_DEFINED DATA。REF_THUMB 仅 080f5f88，从槽新增 operand 0 primary USER_DEFINED DATA 到 080f5f91，保 080f5f48 的 ANALYSIS PARAM，GNU 用偶入口 +1。RAM、IO、VRAM 和两个外部数据目标均为偶地址。

| 槽 | 原原生主标签 | ROM u32 | 动作 | REF 目标 | GAS 值表达式 | 新槽名 | Thumb 读槽 PC | ASCII EOL |
|---|---|---:|---|---|---|---|---|---|
|080f520c|PTR_gSettings_080f520c|02006c2c|REF_REUSE|02006c2c|gSettings|lit_gsettings_520c|080f51ba|Game settings byte whose low three bits select the language path.|
|080f525c|PTR_gSettings_080f525c|02006c2c|REF_REUSE|02006c2c|gSettings|lit_gsettings_525c|080f5234|Game settings byte whose low three bits select the language path.|
|080f52ec|DAT_080f52ec|02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_52ec|080f52d0|EWRAM base used to load gSettings by offset.|
|080f52f0|DAT_080f52f0|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|lit_gsettings_offset_52f0|080f52d2|Byte offset of gSettings from EWRAM_BASE.|
|080f55f4|PTR_gPrng_080f55f4|03000040|REF_REUSE|03000040|gPrng|lit_gprng_55f4|080f55d4|Shared IWRAM state base.|
|080f55f8|PTR_BLDCNT_080f55f8|04000050|REF_REUSE|04000050|BLDCNT|lit_bldcnt_55f8|080f55e6|GBA blend control register.|
|080f562c|PTR_gPrng_080f562c|03000040|REF_REUSE|03000040|gPrng|lit_gprng_562c|080f5604|Shared IWRAM state base.|
|080f5664|PTR_BLDY_080f5664|04000054|REF_REUSE|04000054|BLDY|lit_bldy_5664|080f5650|GBA brightness coefficient register.|
|080f56c8|PTR_BLDCNT_080f56c8|04000050|REF_REUSE|04000050|BLDCNT|lit_bldcnt_56c8|080f5670|GBA blend control register.|
|080f56cc|PTR_gPrng_080f56cc|03000040|REF_REUSE|03000040|gPrng|lit_gprng_56cc|080f5674|Shared IWRAM state base.|
|080f56d0|PTR_BLDY_080f56d0|04000054|REF_REUSE|04000054|BLDY|lit_bldy_56d0|080f56ac|GBA brightness coefficient register.|
|080f570c|PTR_gPrng_080f570c|03000040|REF_REUSE|03000040|gPrng|lit_gprng_570c|080f56e4|Shared IWRAM state base.|
|080f5750|PTR_BLDALPHA_080f5750|04000052|REF_REUSE|04000052|BLDALPHA|lit_bldalpha_5750|080f5730|GBA alpha coefficients register.|
|080f5754|PTR_BLDCNT_080f5754|04000050|REF_REUSE|04000050|BLDCNT|lit_bldcnt_5754|080f5742|GBA blend control register.|
|080f57bc|PTR_BLDCNT_080f57bc|04000050|REF_REUSE|04000050|BLDCNT|lit_bldcnt_57bc|080f5760|GBA blend control register.|
|080f57c0|PTR_gPrng_080f57c0|03000040|REF_REUSE|03000040|gPrng|lit_gprng_57c0|080f5764|Shared IWRAM state base.|
|080f57c4|PTR_BLDALPHA_080f57c4|04000052|REF_REUSE|04000052|BLDALPHA|lit_bldalpha_57c4|080f579c|GBA alpha coefficients register.|
|080f57f8|PTR_gPrng_080f57f8|03000040|REF_REUSE|03000040|gPrng|lit_gprng_57f8|080f57d0|Shared IWRAM state base.|
|080f57fc|PTR_BLDCNT_080f57fc|04000050|REF_REUSE|04000050|BLDCNT|lit_bldcnt_57fc|080f57e6|GBA blend control register.|
|080f5800|DAT_080f5800|00003fff|EQ_NEW|-|BLDCNT_ALL_TARGETS_DARKEN|lit_bldcnt_all_targets_darken_5800|080f57e8|Select all blend targets with the brightness-decrease effect.|
|080f5804|PTR_BLDY_080f5804|04000054|REF_REUSE|04000054|BLDY|lit_bldy_5804|080f57ee|GBA brightness coefficient register.|
|080f5830|DWORD_080f5830|03000040|REF_REUSE|03000040|gPrng|lit_gprng_5830|080f5808|Shared IWRAM state base.|
|080f5834|DWORD_080f5834|04000050|REF_REUSE|04000050|BLDCNT|lit_bldcnt_5834|080f581e|GBA blend control register.|
|080f5838|DWORD_080f5838|00003fbf|EQ_REUSE|-|PACK_OVERLAY_BRIGHTEN_BLEND_CONTROL|lit_pack_overlay_brighten_blend_control_5838|080f5820|Select all blend targets with the brightness-increase effect.|
|080f583c|DWORD_080f583c|04000054|REF_REUSE|04000054|BLDY|lit_bldy_583c|080f5826|GBA brightness coefficient register.|
|080f58a0|PTR_BLDCNT_080f58a0|04000050|REF_REUSE|04000050|BLDCNT|lit_bldcnt_58a0|080f5844|GBA blend control register.|
|080f58a4|DAT_080f58a4|00003fff|EQ_NEW|-|BLDCNT_ALL_TARGETS_DARKEN|lit_bldcnt_all_targets_darken_58a4|080f5846|Select all blend targets with the brightness-decrease effect.|
|080f58a8|PTR_gPrng_080f58a8|03000040|REF_REUSE|03000040|gPrng|lit_gprng_58a8|080f584c|Shared IWRAM state base.|
|080f58ac|PTR_BLDY_080f58ac|04000054|REF_REUSE|04000054|BLDY|lit_bldy_58ac|080f5884|GBA brightness coefficient register.|
|080f58e4|PTR_gPrng_080f58e4|03000040|REF_REUSE|03000040|gPrng|lit_gprng_58e4|080f58bc|Shared IWRAM state base.|
|080f5920|PTR_BLDY_080f5920|04000054|REF_REUSE|04000054|BLDY|lit_bldy_5920|080f5908|GBA brightness coefficient register.|
|080f5924|DAT_080f5924|00003fff|EQ_NEW|-|BLDCNT_ALL_TARGETS_DARKEN|lit_bldcnt_all_targets_darken_5924|080f5912|Select all blend targets with the brightness-decrease effect.|
|080f5988|PTR_BLDCNT_080f5988|04000050|REF_REUSE|04000050|BLDCNT|lit_bldcnt_5988|080f592c|GBA blend control register.|
|080f598c|DAT_080f598c|00003fbf|EQ_REUSE|-|PACK_OVERLAY_BRIGHTEN_BLEND_CONTROL|lit_pack_overlay_brighten_blend_control_598c|080f592e|Select all blend targets with the brightness-increase effect.|
|080f5990|PTR_gPrng_080f5990|03000040|REF_REUSE|03000040|gPrng|lit_gprng_5990|080f5934|Shared IWRAM state base.|
|080f5994|PTR_BLDY_080f5994|04000054|REF_REUSE|04000054|BLDY|lit_bldy_5994|080f596c|GBA brightness coefficient register.|
|080f59cc|PTR_gPrng_080f59cc|03000040|REF_REUSE|03000040|gPrng|lit_gprng_59cc|080f59a4|Shared IWRAM state base.|
|080f5a08|PTR_BLDY_080f5a08|04000054|REF_REUSE|04000054|BLDY|lit_bldy_5a08|080f59f0|GBA brightness coefficient register.|
|080f5a0c|DAT_080f5a0c|00003fbf|EQ_REUSE|-|PACK_OVERLAY_BRIGHTEN_BLEND_CONTROL|lit_pack_overlay_brighten_blend_control_5a0c|080f59fa|Select all blend targets with the brightness-increase effect.|
|080f5a44|PTR_BG0HOFS_080f5a44|04000010|REF_REUSE|04000010|BG0HOFS|lit_bg0hofs_5a44|080f5a10|Base of the four BG horizontal scroll registers, with a four-byte stride.|
|080f5a48|PTR_gPrng_080f5a48|03000040|REF_REUSE|03000040|gPrng|lit_gprng_5a48|080f5a22|Shared IWRAM state base.|
|080f5a80|PTR_BG0VOFS_080f5a80|04000012|REF_REUSE|04000012|BG0VOFS|lit_bg0vofs_5a80|080f5a4c|Base of the four BG vertical scroll registers, with a four-byte stride.|
|080f5a84|PTR_gPrng_080f5a84|03000040|REF_REUSE|03000040|gPrng|lit_gprng_5a84|080f5a5e|Shared IWRAM state base.|
|080f5ae4|DAT_080f5ae4|09ccd290|REF_ADD|09ccd290|name_o_palette_data|lit_name_o_palette_data_5ae4|080f5aa2|Sixteen RGB555 colors copied to the first BG and OBJ palette slots.|
|080f5ae8|DAT_080f5ae8|06004000|REF_ADD|06004000|BG_CHAR_VRAM_CB2|lit_bg_char_vram_cb2_5ae8|080f5ab0|BG character upload destination at VRAM plus 0x4000.|
|080f5aec|DAT_080f5aec|09ccd2b0|REF_ADD|09ccd2b0|name_o_shared_tiles|lit_name_o_shared_tiles_5aec|080f5ab2|Four consecutive 4bpp tiles copied to both BG and OBJ character VRAM.|
|080f5af0|DAT_080f5af0|05000200|REF_ADD|05000200|OBJ_PALRAM_BASE|lit_obj_palram_base_5af0|080f5ac0|OBJ palette RAM base.|
|080f5af4|DAT_080f5af4|06010000|REF_ADD|06010000|OBJ_TILE_VRAM_BASE|lit_obj_tile_vram_base_5af4|080f5acc|OBJ character tile RAM base.|
|080f5b38|PTR_gPrng_080f5b38|03000040|REF_REUSE|03000040|gPrng|lit_gprng_5b38|080f5b06|Shared IWRAM state base.|
|080f5b3c|DAT_080f5b3c|0000020e|EQ_REUSE|-|GPRNG_FRAME_COUNTER_OFFSET|lit_gprng_frame_counter_offset_5b3c|080f5b08|Offset of the frame counter, whose low six bits control palette scaling.|
|080f5d8c|DAT_080f5d8c|030001b6|REF_ADD|030001b6|gCallbackSearchLastIndex|lit_gcallbacksearchlastindex_5d8c|080f5d84|Halfword storing the result index or last compared midpoint.|
|080f5dbc|PTR_gPrng_080f5dbc|03000040|REF_REUSE|03000040|gPrng|lit_gprng_5dbc|080f5d9e|Shared IWRAM state base.|
|080f5e14|DAT_080f5e14|000343fd|EQ_REUSE|-|LCG_MUL_343FD|lit_lcg_mul_343fd_5e14|080f5e02|Multiplier used to advance the linear congruential seed.|
|080f5e18|DAT_080f5e18|00269ec3|EQ_REUSE|-|LCG_INC_269EC3|lit_lcg_inc_269ec3_5e18|080f5e06|Addend used to advance the linear congruential seed.|
|080f5e90|DAT_080f5e90|030001fc|REF_ADD|030001fc|gOamWriteBufferPtr|lit_goamwritebufferptr_5e90|080f5e2c|IWRAM slot holding the OAM shadow base pointer.|
|080f5e94|DAT_080f5e94|000003ff|EQ_REUSE|-|OAM_ATTR2_CHARNAME_MASK|lit_oam_attr2_charname_mask_5e94|080f5e32|Keep the ten-bit character tile index in OBJ attr2.|
|080f5ef0|DAT_080f5ef0|030001fc|REF_ADD|030001fc|gOamWriteBufferPtr|lit_goamwritebufferptr_5ef0|080f5ea8|IWRAM slot holding the OAM shadow base pointer.|
|080f5f20|PTR_gPrng_080f5f20|03000040|REF_REUSE|03000040|gPrng|lit_gprng_5f20|080f5efe|Shared IWRAM state base.|
|080f5f24|DAT_080f5f24|00000401|EQ_REUSE|-|OBJ_SHADOW_RESET_MARKER_OFFSET|lit_obj_shadow_reset_marker_offset_5f24|080f5f16|Offset of the OBJ shadow control byte cleared during initialization.|
|080f5f80|DAT_080f5f80|fffffbfc|EQ_NEW|-|OBJ_SHADOW_SORT_STACK_ALLOC_DELTA|lit_obj_shadow_sort_stack_alloc_delta_5f80|080f5f2a|Reserve 0x404 bytes of stack for the temporary sort image.|
|080f5f84|PTR_gPrng_080f5f84|03000040|REF_REUSE|03000040|gPrng|lit_gprng_5f84|080f5f2e|Shared IWRAM state base.|
|080f5f88|DAT_080f5f88|080f5f91|REF_THUMB|080f5f91|compare_obj_attr2_priority+1|lit_compare_obj_attr2_priority_5f88|080f5f48|Thumb qsort callback comparing the OBJ attr2 priority bits.|
|080f5f8c|DAT_080f5f8c|00000404|EQ_NEW|-|OBJ_SHADOW_SORT_STACK_SIZE|lit_obj_shadow_sort_stack_size_5f8c|080f5f74|Release the 0x404-byte temporary sort image.|
|080f6014|PTR_gPrng_080f6014|03000040|REF_REUSE|03000040|gPrng|lit_gprng_6014|080f5fac|Shared IWRAM state base.|
|080f6018|DAT_080f6018|09e5f8f0|REF_REUSE|09e5f8f0|rom_sin_table_q8|lit_rom_sin_table_q8_6018|080f5fb8|Signed 128-entry Q8 sine table indexed in halfwords.|
|080f6098|PTR_gPrng_080f6098|03000040|REF_REUSE|03000040|gPrng|lit_gprng_6098|080f6078|Shared IWRAM state base.|
|080f6108|PTR_gPrng_080f6108|03000040|REF_REUSE|03000040|gPrng|lit_gprng_6108|080f60ac|Shared IWRAM state base.|
|080f610c|DAT_080f610c|09e5f8f0|REF_REUSE|09e5f8f0|rom_sin_table_q8|lit_rom_sin_table_q8_610c|080f60b8|Signed 128-entry Q8 sine table indexed in halfwords.|
|080f6140|DWORD_080f6140|03000040|REF_REUSE|03000040|gPrng|lit_gprng_6140|080f611c|Shared IWRAM state base.|
|080f6168|PTR_gPrng_080f6168|03000040|REF_REUSE|03000040|gPrng|lit_gprng_6168|080f6148|Shared IWRAM state base.|
|080f61dc|DAT_080f61dc|fffffe00|EQ_REUSE|-|OAM_ATTR1_X_CLEAR|lit_oam_attr1_x_clear_61dc|080f6186|Clear OBJ attr1 bits 0 through 8 before inserting X.|
|080f61e0|PTR_gPrng_080f61e0|03000040|REF_REUSE|03000040|gPrng|lit_gprng_61e0|080f6190|Shared IWRAM state base.|
|080f6254|DAT_080f6254|fffffe00|EQ_REUSE|-|OAM_ATTR1_X_CLEAR|lit_oam_attr1_x_clear_6254|080f6204|Clear OBJ attr1 bits 0 through 8 before inserting X.|
|080f6258|PTR_gPrng_080f6258|03000040|REF_REUSE|03000040|gPrng|lit_gprng_6258|080f620e|Shared IWRAM state base.|
|080f625c|DAT_080f625c|000001ff|EQ_REUSE|-|OAM_ATTR1_X_MASK|lit_oam_attr1_x_mask_625c|080f6232|Keep the nine-bit OBJ attr1 X coordinate.|

## 目标及常量

| 地址 | 原生旧主名 | 新主名 | 基线入边数 |
|---|---|---|---:|
|02000000|EWRAM_BASE|EWRAM_BASE|311|
|02006c2c|gSettings|gSettings|366|
|03000040|gPrng|gPrng|475|
|030001b6|DAT_030001b6|gCallbackSearchLastIndex|4|
|030001fc|gOamWriteBufferPtr|gOamWriteBufferPtr|83|
|04000010|BG0HOFS|BG0HOFS|12|
|04000012|BG0VOFS|BG0VOFS|13|
|04000050|BLDCNT|BLDCNT|143|
|04000052|BLDALPHA|BLDALPHA|120|
|04000054|BLDY|BLDY|126|
|05000200|OBJ_PALRAM_BASE|OBJ_PALRAM_BASE|35|
|06004000|BG_CHAR_VRAM_CB2|BG_CHAR_VRAM_CB2|21|
|06010000|OBJ_TILE_VRAM_BASE|OBJ_TILE_VRAM_BASE|60|
|09ccd290|name_o_palette_data|name_o_palette_data|26|
|09ccd2b0|DWORD_09ccd2b0|name_o_shared_tiles|3|
|09e5f8f0|rom_sin_table_q8|rom_sin_table_q8|31|

仅 030001b6 和 09ccd2b0 新增 USER_DEFINED primary，保留旧原生 data 定义、范围及既有入边。其它地址沿用各自 USER identity。06004000 沿用已有工程符号 BG_CHAR_VRAM_CB2，EOL 记实际 VRAM+0x4000。共享目标变更只投影本段经审的槽表达式，段外原数字或同名符号按原址和原写法保留。

| 新符号 | 值 | 正式定义文件 |
|---|---:|---|
|BLDCNT_ALL_TARGETS_DARKEN|0x00003fff|constants/gl_blend.inc|
|OBJ_SHADOW_SORT_STACK_ALLOC_DELTA|0xfffffbfc|constants/oam_attr.inc|
|OBJ_SHADOW_SORT_STACK_SIZE|0x00000404|constants/oam_attr.inc|
|gCallbackSearchLastIndex|0x030001b6|constants/iwram.inc|

0x3fff 三个 LDR 绑定到 BLDCNT 写，bits 7:6 为 3 即降低亮度。已有同值 DISPCNT_WIN1_OBJWIN_CLEAR_MASK 等是其它寄存器或独立字段。0x3fbf 的 bits 7:6 为 2，与已有 PACK_OVERLAY_BRIGHTEN_BLEND_CONTROL 同一 BLDCNT 用法。0xfffffbfc 与 0x404 是同一 OBJ 排序栈帧的分配和回收，旧 SIO、手牌、tile 同值属于不同存储区。0x401 复用前段的 OBJ_SHADOW_RESET_MARKER_OFFSET。0x3ff 用于 OBJ attr2 bits 9:0，0x1ff 与 0xfffffe00 属 OBJ attr1 九位 X，复用既有硬件掩码。LCG 两个整数取 prng.inc 现义值。

## 已反汇编 Thumb 回调登记

080f5f48 从 080f5f88 取 r3 = 080f5f91，080f5f50 BL qsort，r2 = 8。080f5f90–080f5f9f 的八条 Thumb 指令都已存在，无函数 owner。两个 LDRB 读取各记录 +5，再用左移 28、右移 30 取原 byte bits 3:2（attr2 bits 11:10），相减后 BX LR。地址原值与参数用途独立证明入口。

新增原生 Function compare_obj_attr2_priority，范围 [080f5f90,080f5fa0)，保原生 Thumb 及所有指令和引用。偶入口无真实符号，GNU 在原第一条指令前增同名普通标签。奇入口 080f5f91 保留 DEFAULT 动态符号 ID 4611686018562613137，由新偶址函数派生显示名。原 080f5f48 operand 0 primary ANALYSIS PARAM 保留，新加 080f5f88 operand 0 primary USER_DEFINED DATA → 080f5f91。脚本仅建立偶址 Function，冷读核对奇址无持久符号且两条实际引用完整。GNU 槽用 compare_obj_attr2_priority+1 保留原奇值。整 ROM 只有此一真指针，原生 direct CALL 为零。

## R7 carve 计划

### asm/rom.s，旧 0x1CCD2B0 长 0x16B0

```asm
name_o_shared_tiles:
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000
    .word 0x00222220, 0x02226222, 0x02666662, 0x02266622
    .word 0x02266622, 0x02262622, 0x00222220, 0x00000000
    .word 0x00000000, 0x00077700, 0x00788070, 0x08700870
    .word 0x08700870, 0x08077700, 0x00888000, 0x00000000
    .word 0x00000000, 0x00700070, 0x08870780, 0x00887800
    .word 0x00078700, 0x00788870, 0x08800880, 0x00000000
    .incbin "roms/2343.gba", 0x1CCD330, 0x1630
```

[09ccd2b0,09ccd330) 为四个各 32 B 的 8×8 4bpp tile。080f5ab2–080f5ab8、080f5ace–080f5ad2 同指针各复制 0x80 B 至 BG 和 OBJ，相邻 palette 09ccd290 复制 32 B。按低 nibble 先读解码，首 tile 全零，后 3 个为非零点阵，使用调色板索引 2、6、7、8。GNU 四组 tile 以原序列小端 word 回拼，128 B 段长和余块后继不变。09ccd2b0 保留原 native /dword 和 080f5ab4、080f5ace、080fb19a 三条 ANALYSIS PARAM，新加槽 DATA 和同址 USER 标签。

基址也被 080fa7bc、080fb2ec 使用，两个未来段源码保持原表达式。09ccd2d0 = name_o_shared_tiles+0x20，保留 constants/card_info.inc:42 的绝对 CARD_OVERLAY_TILE_SRC。其原生 USER 主符号/ID、data 与 7 入边保持。物理指针在表内只命中 09ccd2b0 三处和 09ccd2d0 五处（0801dab8、080c075c、080c7940、080cca2c、080df070）。另 08826146 → 09ccd318 是来源非对齐素材滑窗，无原生内点边。相邻原色板、表外图块与后继字节保持原址和定义。

### asm/rom.s，旧 0x1E5F8EA 长 0x16E

```asm
    .incbin "roms/2343.gba", 0x1E5F8EA, 0x6
rom_sin_table_q8:
    .hword 0, 12, 25, 37, 49, 62, 74, 86
    .hword 97, 109, 120, 131, 142, 152, 162, 171
    .hword 181, 189, 197, 205, 212, 219, 225, 231
    .hword 236, 241, 244, 248, 251, 253, 254, 255
    .hword 256, 255, 254, 253, 251, 248, 244, 241
    .hword 236, 231, 225, 219, 212, 205, 197, 189
    .hword 181, 171, 162, 152, 142, 131, 120, 109
    .hword 97, 86, 74, 62, 49, 37, 25, 12
    .hword 0, -12, -25, -37, -49, -62, -74, -86
    .hword -97, -109, -120, -131, -142, -152, -162, -171
    .hword -181, -189, -197, -205, -212, -219, -225, -231
    .hword -236, -241, -244, -248, -251, -253, -254, -255
    .hword -256, -255, -254, -253, -251, -248, -244, -241
    .hword -236, -231, -225, -219, -212, -205, -197, -189
    .hword -181, -171, -162, -152, -142, -131, -120, -109
    .hword -97, -86, -74, -62, -49, -37, -25, -12
    .incbin "roms/2343.gba", 0x1E5F9F0, 0x68
```

表长 0x100，起点 09e5f8f0、末项 09e5f9ee，前 6 B 零填充和上界 09e5f9f0 起的 0x68 B 保留。移动 constants/rom_data.inc 的唯一 rom_sin_table_q8 定义，从绝对 equate 改为同地址实体标签，保留同名、同值及现存十个物理 base 引用的源表达式。两个本段槽 080f6018、080f610c 按现状 REF_REUSE。原生保已有 USER ID、undefined2 及全部分析边。保留 09e5f970、09e5f9b0 的旧 DEFAULT 半字、派生标签及各自 080becb2、080becc4 的 READ。

080f5fba–080f5fdc 对三个相位各 AND 0x7f 后乘 2，以 LDRH 读取，随后符号扩展。080f60ba–080f60e0 同样限制索引并用 LDRSH，接着乘 Q8 比例并 ASR 8，写出 PA/PD 对角、PB 与 PC。两个消费者最大索引 127，不触及 09e5f9f0。核对四分周样本 0、256、0、-256 及全部 128 个有符号值。08138866 → 09e5f904 是源 mod4 为 2 的素材滑窗，native 无边。09e5f9f0、09e5fa04、09e5fa24、09e5fa38、09e5fa48 的后续消费者在其它段，保留原尾。

## R5 函数改名及调用随动

既有 43 函数的 body、签名、入口模式和 native ID 保留。三处改名和上节回调同步命名 CSV。三个改名入口的 raw/OR1 全 ROM 零，奇址原生边为零。32 条直接 BL 仅同步调用投影，原 opcode、目标地址和既有原生 CALL 边保持。

| 地址 | 旧名 | 新名 | direct BL / odd DATA | 证据 |
|---|---|---|---|---|
|080f5558|round_up_to_decade|round_to_nearest_decade|0 / 0|080f555a–080f5568 算 signed (r0+5)/10×10，对非负输入取最接近十位。|
|080f5840|start_blend_fadein_with_target|advance_blend_darken_step|32 / 0|080f5846–080f584a 写 BLDCNT=0x3fff，选择降低亮度。080f5842 保存 r0，080f585c–080f5866 将它加到低六位步值，080f5878–080f5882 限在 31，080f5892 写 BLDY，080f5896–080f589a 在步值大于 30 时返回 1。|
|080f5e1c|clear_obj_shadow_by_palette_range|clear_obj_entries_by_tile_index_range|0 / 0|080f5e48–080f5e5c 取影子 attr2 bits 9:0，080f5e66–080f5e7a 对实际 OAM 重复条件，均写 attr0/1=0、attr2=0xC00。|

|BL PC|旧操作数|新操作数|源码位置|
|---|---|---|---|
|0801e348|start_blend_fadein_with_target|advance_blend_darken_step|01_vija_scene_text.s:3194|
|080266c2|start_blend_fadein_with_target|advance_blend_darken_step|01_vija_scene_text.s:20054|
|08026726|start_blend_fadein_with_target|advance_blend_darken_step|01_vija_scene_text.s:20112|
|080295ce|start_blend_fadein_with_target|advance_blend_darken_step|01_vija_scene_text.s:26339|
|08029e66|start_blend_fadein_with_target|advance_blend_darken_step|01_vija_scene_text.s:27495|
|0802aac6|start_blend_fadein_with_target|advance_blend_darken_step|01_vija_scene_text.s:29163|
|0802b436|start_blend_fadein_with_target|advance_blend_darken_step|01_vija_scene_text.s:30467|
|0802bdec|start_blend_fadein_with_target|advance_blend_darken_step|01_vija_scene_text.s:31795|
|0802cfb8|start_blend_fadein_with_target|advance_blend_darken_step|02_text_lp_fieldspell.s:1752|
|0802e940|start_blend_fadein_with_target|advance_blend_darken_step|02_text_lp_fieldspell.s:5198|
|080bd082|start_blend_fadein_with_target|advance_blend_darken_step|15_equip_target_summon_zoom.s:17171|
|080bd5f6|start_blend_fadein_with_target|advance_blend_darken_step|15_equip_target_summon_zoom.s:17869|
|080bd80a|start_blend_fadein_with_target|advance_blend_darken_step|15_equip_target_summon_zoom.s:18136|
|080cca70|start_blend_fadein_with_target|advance_blend_darken_step|17_duelfield_pack_frame.s:1528|
|080db4ca|start_blend_fadein_with_target|advance_blend_darken_step|18_pack_card_info.s:11204|
|080ddf84|start_blend_fadein_with_target|advance_blend_darken_step|18_pack_card_info.s:16888|
|080e01ae|start_blend_fadein_with_target|advance_blend_darken_step|19_pack_eligibility_anim.s:1851|
|080e0b7e|start_blend_fadein_with_target|advance_blend_darken_step|19_pack_eligibility_anim.s:3144|
|080e2e2a|start_blend_fadein_with_target|advance_blend_darken_step|19_pack_eligibility_anim.s:7600|
|080e2e42|start_blend_fadein_with_target|advance_blend_darken_step|19_pack_eligibility_anim.s:7611|
|080e2f06|start_blend_fadein_with_target|advance_blend_darken_step|19_pack_eligibility_anim.s:7709|
|080e7928|start_blend_fadein_with_target|advance_blend_darken_step|19_pack_eligibility_anim.s:17464|
|080e80a2|start_blend_fadein_with_target|advance_blend_darken_step|19_pack_eligibility_anim.s:18449|
|080ec1be|start_blend_fadein_with_target|advance_blend_darken_step|20_anim_jp_tileblit.s:6356|
|080ed08e|start_blend_fadein_with_target|advance_blend_darken_step|20_anim_jp_tileblit.s:8278|
|080ed34e|start_blend_fadein_with_target|advance_blend_darken_step|20_anim_jp_tileblit.s:8629|
|080fa164|start_blend_fadein_with_target|advance_blend_darken_step|21_font_title_scene.s:14003|
|080fa41c|start_blend_fadein_with_target|advance_blend_darken_step|21_font_title_scene.s:14372|
|080fac30|start_blend_fadein_with_target|advance_blend_darken_step|21_font_title_scene.s:15477|
|080fb61c|start_blend_fadein_with_target|advance_blend_darken_step|21_font_title_scene.s:16835|
|080fb886|start_blend_fadein_with_target|advance_blend_darken_step|21_font_title_scene.s:17003|
|080fba8a|start_blend_fadein_with_target|advance_blend_darken_step|21_font_title_scene.s:17052|

080f5570 和 080f5588 的同簇旧名通过下方 plate 订正，既有 doc/dev/eval/080f5570.plate.txt 与 doc/dev/eval/080f5588.plate.txt 同步全文。段外跟踪代码无这两旧 token。另有 14 份段外原生 plate 和 3 份仅 eval 随动，按下列正文同步。

|仅文本位置|旧 token|新 token|次数|
|---|---|---|---:|
|doc/dev/eval/080db4bc.plate.txt|start_blend_fadein_with_target|advance_blend_darken_step|1|
|doc/dev/eval/080ddf80.plate.txt|start_blend_fadein_with_target|advance_blend_darken_step|1|
|doc/dev/eval/080e01a8.plate.txt|start_blend_fadein_with_target|advance_blend_darken_step|1|

同一文件先替换旧 token，再逐条替换下表的相邻原文，每行一次。

|文件地址|旧相邻文本|新相邻文本|次数|
|---|---|---|---:|
|080db4bc|pack shop scene fadein animation on entry|pack shop display transition on entry|1|
|080db4bc|with delta=4 to advance fadein by one frame. When fadein completes (returns 1)|with delta=4 to advance the darkening step. When it returns 1|1|
|080ddf80|(r0=4) to advance fadeout|(4) to advance the darkening step|1|
|080e01a8|Pack card-select scene fadein complete step function.|Pack card-select scene display shutdown step.|1|
|080e01a8|(4); if returns 1 (fadein done),|(4) with a darkening increment of 4. If it returns 1,|1|
|080e01a8|(0=fadein in progress/1=fadein done)|(0=darkening in progress/1=darkening complete)|1|

## R5 ASCII plate

以下 44 份段内 ASCII plate 包括 43 个既有函数和 080f5f90 新入口。另列 14 份段外原生随动正文。已有同地址 doc/dev/eval/<地址>.plate.txt 同步，历史评审和提案保留。函数数目 43→44，仅加入已证回调。

### 080f51ac expand_card_name_escape_to_buf

```text
Copy format text at r1 to the destination in r0. On a percent-c pair, parse exactly four following bytes as decimal digits and resolve the resulting internal card ID. Use the language bits from gSettings to append the localized name, then append the remaining format text and return.
```

### 080f5228 expand_format_decimal_to_buf

```text
Copy the format at r1 to the buffer in r0. Replace the first percent-d pair with the value in r2 and append the remaining text. The language field in gSettings selects Shift-JIS fullwidth digits when zero and ASCII digits otherwise.
```

### 080f528c expand_format_decimal_width_to_buf

```text
Copy the format at r1 to r0 and expand a decimal placeholder for the value in r2. Handle an optional single-digit field width by inserting spaces. Use r3 to control two-byte at-sign escapes and the fifth argument to allow ASCII for values above nine. The unrestricted decimal placeholder otherwise chooses its digit encoding through gSettings.
```

### 080f5390 expand_format_text_with_substr

```text
Copy the format at r1 to r0 and insert the substring at r2 at the first recognized percent-s field. Accept both the plain two-byte field and the six-byte control form beginning with an at sign. Append the remaining input after the inserted string.
```

### 080f53ec format_text_with_decimal_field

```text
Scan the format at r1 and write to r0. Expand a plain decimal field or the form surrounded by at-sign controls using the value in r2. A single width digit adds leading spaces before the ASCII decimal text. Append the remaining input after the replaced field.
```

### 080f54e0 count_bytes_until_null

```text
Return the number of nonzero bytes before the terminator in the string at r0.
```

### 080f54f4 count_rendered_glyph_units

```text
Count display units in the string at r0. A normal byte advances one position. At-sign followed by an ASCII digit advances three positions and a doubled at-sign advances two positions. Each of those cases increments the count once. Stop at a NUL at the current cursor.
```

### 080f5558 round_to_nearest_decade

```text
Return ten times the signed quotient of (r0+5) divided by ten. For nonnegative values this rounds to the nearest multiple of ten with ties upward.
```

### 080f5570 compute_half_ceil

```text
Return the signed quotient (5*r0+5)/10. For nonnegative input this is the ceiling of half the value. This helper and round_to_nearest_decade use signed division by ten.
```

### 080f5588 compute_half_floor

```text
Return the signed quotient (5*r0+4)/10. For nonnegative input this is the floor of half the value. This helper and round_to_nearest_decade use signed division by ten.
```

### 080f55d4 disable_blend_and_clear_step

```text
Clear the low six step bits at gPrng+0x200 and preserve the high two bits. Write zero to BLDCNT and BLDY.
```

### 080f55fc clamp_blend_counter_to_target

```text
Subtract r0 from the stored six-bit brightness step. When the subtraction path has a positive step, write it to BLDY, write the control halfword from r1 to BLDCNT and return zero. At the zero endpoint call disable_blend_and_clear_step and return one.
```

### 080f5668 tick_blend_step_with_bldcnt

```text
Write the control halfword from r1 to BLDCNT. Add r0 to the six-bit brightness step while it is below 31, and cap the masked result at 31. Write the step to BLDY and return one at the upper endpoint.
```

### 080f56dc clamp_blend_counter_with_bldalpha

```text
Decrease the stored six-bit step by r0. On the continuing path write BLDALPHA as step + ((31-step)<<8), so EVA is step and EVB is 31 minus step. Write the supplied BLDCNT halfword and return zero. Disable blending at the lower endpoint and return one.
```

### 080f5758 tick_blend_step_with_bldalpha

```text
Write the supplied control halfword to BLDCNT. Advance the stored six-bit blend step by r0 toward 31. Write BLDALPHA as step + ((31-step)<<8), so EVA is step and EVB is 31 minus step. Return one at the upper endpoint.
```

### 080f57d0 apply_blend_fadeout_flat

```text
Set the six-bit step at gPrng+0x200 to 31 and write it to BLDY. Set BLDCNT to the all-target brightness-decrease mode.
```

### 080f5808 init_blend_fadein_state

```text
Set the six-bit step at gPrng+0x200 to 31 and write it to BLDY. Set BLDCNT to the all-target brightness-increase mode.
```

### 080f5840 advance_blend_darken_step

```text
Write 0x3fff to BLDCNT to select brightness decrease. When the current low-six-bit step at gPrng+0x200 is below 31, add the increment in r0 and keep the low six bits. Cap the step at 31 and write it to BLDY. Return one when the step is greater than 30 and zero otherwise.
```

### 080f58b8 tick_blend_step_by_delta

```text
Decrease the six-bit brightness step by r0 and preserve the high two state bits. While the step is nonzero, write it to BLDY, restore the all-target brightness-decrease mode in BLDCNT and return zero. At zero disable blending and return one.
```

### 080f5928 start_blend_fade_with_evy

```text
Write the all-target brightness-increase mode to BLDCNT. Advance the six-bit step by r0, cap the masked step at 31 and write the result to BLDY. Return one at the upper endpoint.
```

### 080f59a0 advance_blend_evy_step

```text
Decrease the stored six-bit brightness step by r0. While the step is nonzero, write it to BLDY, restore the all-target brightness-increase mode and return zero. Disable blending and return one when the step reaches zero.
```

### 080f5a10 reset_bg_hscroll_regs_and_shadows

```text
Zero the four hardware BG horizontal scroll registers and the four corresponding IWRAM halfwords at gPrng+0x1E0 through +0x1E6.
```

### 080f5a4c reset_bg_vscroll_regs_and_shadows

```text
Zero the four hardware BG vertical scroll registers and the four corresponding IWRAM halfwords at gPrng+0x1E8 through +0x1EE.
```

### 080f5a88 reset_all_bg_scroll_regs_and_shadows

```text
Reset the horizontal and vertical scroll registers and their IWRAM shadows for all four backgrounds.
```

### 080f5a98 upload_pack_vram_and_palette

```text
Copy the 32-byte name_o_palette_data to the first BG and OBJ palettes and clear color zero in both. Copy the four 4bpp tiles at name_o_shared_tiles to BG character VRAM at 0x06004000 and to OBJ character VRAM at 0x06010000. All sources and destinations are fixed.
```

### 080f5af8 blend_palette_entries_with_factor

```text
Scale the RGB555 channels of the palette at r1 and store the adjusted entries at r0. Use the low byte of r2 as the entry count. Derive the per-channel factor from the low six bits of the frame counter and the packed parameters in r3. Clamp the channel results to their five-bit range.
```

### 080f5bd4 sort_array_by_callback_a

```text
Sort fixed-stride array entries in place using the supplied comparison callback. The routine swaps entries through a temporary byte buffer and delegates the copies to copy_bytes_by_halfword.
```

### 080f5c78 sort_array_by_callback_b

```text
Sort fixed-stride array entries in place with the supplied comparison callback. Preserve this separate entry alongside the matching callback-based implementation at 0x080F5BD4.
```

### 080f5d1c bsearch_index_by_callback

```text
Search the sorted array at entry r1 for the key at entry r0. Use the low halfwords of r2 and r3 for count and stride and the fifth argument as the comparator. After a match, compare the preceding record only while the current record address is above the saved entry r1 address in r8. Follow equal comparisons backward, then store the reached index in gCallbackSearchLastIndex and return it. On a miss, store the last midpoint there and return the low-halfword count.
```

### 080f5dc0 copy_halfwords_rounded_up

```text
Round the byte count in r2 up to an even count and copy that many bytes from the original r0 to the original r1 through copy_bytes_by_halfword. Return the number of halfwords copied.
```

### 080f5de0 copy_halfwords_rounded_up_b

```text
Round the byte count in r2 up to an even count and copy that many bytes from the original r0 to the original r1 through copy_bytes_by_halfword. Return the number of halfwords copied.
```

### 080f5e00 advance_lcg_rand_state

```text
Return the 32-bit linear congruential update of r0 using multiplier 0x343FD and addend 0x269EC3.
```

### 080f5e1c clear_obj_entries_by_tile_index_range

```text
Visit all 128 entries of both the OBJ shadow list and hardware OAM. For an entry whose attr2 tile index lies between the low halfwords of r0 and r1 inclusive, clear attr0 and attr1 and write 0x0C00 to attr2.
```

### 080f5e98 clear_obj_list_entries_range

```text
Reset the eight-byte OBJ shadow records from index r0 up to r1 exclusive. After zeroing each record, set the two attr2 priority bits and the non-affine disable bit in attr0.
```

### 080f5ef4 init_scene_obj_list

```text
Reset all 128 entries in the current OBJ shadow list. Write 128 to the control byte at offset 0x400 and zero to the byte at offset 0x401.
```

### 080f5f28 sort_obj_shadow_list_by_priority

```text
Copy the OBJ shadow list into a 0x404-byte stack buffer and sort the count at offset 0x400 with qsort and compare_obj_attr2_priority. Copy only attr0, attr1 and attr2 from each sorted eight-byte record back to the shadow list, preserving the affine padding halfwords at their original positions.
```

### 080f5f90 compare_obj_attr2_priority

```text
Return the difference between the OBJ priority fields of the records at r0 and r1. Read bits 2 and 3 of byte 5 in each record, which are bits 10 and 11 of attr2. The OBJ shadow sort passes this Thumb entry as its qsort comparator.
```

### 080f5fa0 write_obj_affine_from_sin_table

```text
Write one affine matrix to slot r0 in the OBJ shadow buffer. Use the angle in r1 modulo 128 to read sine at phases 0, 32 and 64 from rom_sin_table_q8. Divide by one plus the high-nibble scale selector when it is below eight, or multiply by the selector minus eight otherwise. Store the phase-32 value in both diagonal positions.
```

### 080f6074 write_obj_affine_scale_diagonal

```text
Write a diagonal affine matrix to the OBJ shadow slot selected by the low halfword of r0. Use the low halfwords of r1 and r2 for PA and PD and zero for PB and PC. Each affine slot spans 32 bytes.
```

### 080f609c write_obj_affine_rot_scale

```text
Write a rotation and scale matrix to OBJ affine slot r0. Read signed Q8 samples at angles r2, r2+32 and r2+64 with all three indices masked to seven bits. Multiply by the low halfword of r1 and shift each result right by eight. Use the phase-32 coefficient for both diagonal positions.
```

### 080f6110 write_oam_entry_attr_pairs_neg_scale

```text
Write the affine coefficients PA=r1, PB=r2, PC=-r2 and PD=r1 to slot r0 of the OBJ shadow buffer. Store each coefficient as a halfword.
```

### 080f6144 write_oam_entry_attr_pairs

```text
Write four affine coefficients to slot r0 of the OBJ shadow buffer. Store the high and low halfwords of r1 as PA and PB, then the high and low halfwords of r2 as PC and PD.
```

### 080f616c write_oam_entry_from_packed_args

```text
Read the byte count at OBJ shadow offset 0x400 and use it to locate the next eight-byte entry. Take X from the low halfword of r0, Y from the high halfword and the remaining attribute bits from r1. Store the low halfword of r2 as attr2. Increment the byte count unconditionally after the write.
```

### 080f61e4 write_obj_attr_packed

```text
Return without writing when the OBJ shadow byte count at offset 0x400 is 128. Otherwise append an entry and set bit 10 of attr0. Take the packed X and Y coordinates from r0, combine the noncoordinate attribute bits from r1 and store the low halfword of r2 as attr2.
```

## R5 段外随动 ASCII plate

### 0801e344 tick_blend_fadein_and_poll_done

```text
Call advance_blend_darken_step with a delta of 4 each frame. When it returns 1, clear DISPCNT bits 8 through 12 with DISPCNT_BG_OBJ_CLEAR_MASK (0xe0ff) and return 1. Return 0 while the step is in progress. Called by tick_card_info_page_by_state and advance_pack_fadein_to_card_info.
```

### 080266bc run_campaign_step3_opp_wins_fadein_tick

```text
Tick campaign scene dispatch step 3. Refresh the opponent wins sprites with render_opp_wins_display_oam. Call advance_blend_darken_step with a delta of 4. If it returns nonzero, call the routine at 0x08027768. Both paths continue through the shared routine at 0x08026714.
```

### 080266d0 run_campaign_step4_wins_and_blend_tick

```text
Tick campaign scene dispatch step 4 and refresh the opponent wins sprites. Read the split frame counter from gPrng+0x203 bits 7:6 and gPrng+0x204 bits 5:0. Increment it while at or below 29 and continue through the shared routine at 0x08026714. Above 29, call advance_blend_darken_step with a delta of 4. Continue through the shared routine when it returns zero, or take the scene-step transition at 0x08026c56 when it returns nonzero.
```

### 0802bde4 tick_lp_display_and_fadein_check

```text
Refresh the LP digit sprites with render_puzzle_lp_digit_sprites, then call advance_blend_darken_step with a delta of 4. Return 0 while the step is in progress. When it returns nonzero, clear DISPCNT and return 1. Called by run_campaign_step33_duel_reward_and_fadein_tick and run_duel_puzzle_scene_state_machine.
```

### 0802cfb4 tick_scene_blend_fadein_step

```text
Call advance_blend_darken_step with a delta of 4 from tick_scene_blend_fade_sequence. Return 0 while the step is in progress. When it completes, write zero to DISPCNT at 0x04000000 and return 1.
```

### 0802e938 tick_aob_display_with_fadein

```text
Advance opponent AOB animation with tick_opponent_aob_display, then call advance_blend_darken_step with a delta of 4. Return 0 while the step is in progress. When it completes, clear DISPCNT and return 1 for the caller to advance the scene. Called from 0x0802727c and run_campaign_step26_init_duel_puzzle_scene.
```

### 080bcc6c dispatch_banner_anim_tick_by_state

```text
Shared inner banner renderer using gBannerState+0x11. Case 0 selects resource pair 1 or 2 from +8. Cases 1 and 3 run 9 alpha steps. Case 2 advances directly. Cases 4 and 6 wait 33 halfword ticks. Case 5 runs 17 window steps. Case 7 runs 9 action steps. Case 8 calls advance_blend_darken_step with a delta of 1 and advances the inner state only when it returns nonzero. Cases 0 through 8 return 1, including case 8 after setting the inner state to 9. An inner state above 8 returns 0 without cleanup or an outer state write.
```

### 080cca5c tick_duel_field_fadein_step

```text
Clear bit 1 of the gDuelFieldState UI flags and return the result of advance_blend_darken_step with a delta of 2. Takes no inputs.
```

### 080e7924 tick_pack_fadein

```text
Call advance_blend_darken_step with a delta of 4. Return 0 while the step is in progress. When it completes, write zero to DISPCNT, clear the frame callback at gPrng+0x1f4 and return 1.
```

### 080fa418 tick_pack_state_fadein_done

```text
Tick case 3 of pack state machine A, dispatched by dispatch_pack_state_handler_a using the table at 0x09e5f9f0. Call advance_blend_darken_step with a delta of 4. Return 0 while the step is in progress. When it completes, clear DISPCNT and return 1 to advance the state machine.
```

### 080fac2c tick_pack_state_fadein_done_b

```text
Tick case 3 of pack state machine B, dispatched by dispatch_pack_state_handler_b using the table at 0x09e5fa24. Call advance_blend_darken_step with a delta of 4. Return 0 while the step is in progress. When it completes, clear DISPCNT and return 1 to advance the state machine.
```

### 080fb614 tick_pack_fadein_with_stats

```text
Update the card attribute display with render_card_oam_stats_panel and call advance_blend_darken_step with a delta of 8. Return 0 while the step is in progress. When it completes, clear DISPCNT for the subsequent page switch and return 1. Entered through a frame driver table slot.
```

### 080fb6f0 dispatch_game_text_step_handler_jp

```text
Read the game text scene step from gPrng+0x204 bits 14 through 21. For steps 0 through 5, load the entry from the inline table at 0x080fb71c and dispatch with MOV PC. For an out-of-range step, call advance_blend_darken_step with a delta of 2 and return. The frame region dispatcher selects this variant for the JP region marker 0x4a.
```

### 080fb890 dispatch_game_text_step_handler_us

```text
Read the game text scene step from gPrng+0x204 bits 14 through 21. For steps 0 through 5, load the entry from the inline table at 0x080fb8bc and dispatch with MOV PC. For an out-of-range step, call advance_blend_darken_step with a delta of 2 and return. The frame region dispatcher selects this variant for the non-JP region markers.
```

## 消费者证据

| 事项 | 证据位置 | 置信度 |
|---|---|---|
|文本字面量与语言|080f51ba/080f5234、080f52d0–080f52d8 分别直接及 base+offset 读同一 gSettings。080f51c8–080f51de 的有符号逆计数循环从 3 到 0 共读四字节。|high|
|亮度模式|080f57e6–080f57f4、080f5844–080f584a、080f5908–080f5916 向 BLDCNT 写 0x3fff。080f581e–080f582c、080f592c–080f5932、080f59f0–080f59fe 的 0x3fbf 写效果位 2，均与 BLDY 的 EVY 路径配对。|high|
|对象栈帧和优先级回调|080f5f2a–080f5f2c 分配 0x404 B，080f5f40–080f5f50 拷贝整块并 qsort，080f5f66–080f5f68 每条仅回写 6 B 属性，080f5f74–080f5f76 回收原栈帧。080f5f90–080f5f9e 取 attr2 priority。|high|
|搜索结果与对象清位|080f5d72–080f5d80 只在当前记录地址大于保存于 r8 的入口 r1 地址时回扫上一条。080f5d82–080f5d86 写到达索引，080f5da6/080f5da8 未命中时写最后中点并返回低半字 count。080f5e48/080f5e66 的掩码选择 attr2 tile index，080f6232–080f623a 的九位掩码写 attr1 X。|high|
|图块和正弦资产|080f5aa2–080f5ad2 给出两个目的/精确长度。只读图块解码见 r8-name-o-tiles.png/json，首图块全空，第二图块为既有 overlay 星形，其后二图块非零点阵。080f5fba–080f5fdc、080f60ba–080f60e0 给出所有相位的七位索引和半字尺度。|high|

## 验收与求助

静态自检覆盖 4,276 B 连续回拼、75 槽的值和 Thumb LDR、三原始块整 ROM 零引用、既有回调的奇偶值、三处已证误名、32 条原 BL、44 份段内和 14 份段外 ASCII plate，以及 3 份仅 eval 随动。两项段外 R7 原字节及边界已核。独立评审后验证原生导出、资源流水线和整 ROM 逐字节结果。
