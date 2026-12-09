# Refine Proposal: F20-Seg-2 [080ea0a0..080eb1f4)

## 段测绘

按 F20 路线图 §五。本段含 20 个既有函数、339 个 word、46 个数据自动槽、20 处结构化对齐及 1 个 20 B 原始块。按源码机器字节、对齐和原始块重建全部 4,436 B，逐字节等于原 ROM。 [F20 路线图](20_anim_jp_tileblit.md)

Ghidra 原生只读库存 `output/ghidra-runs/F20-Seg-2/native-before.json` SHA256 `d375e3dd8af472e2ca322377ce09cebcdb12d3b0ca4b3964c69c5a868afd32d2`，直接调用库存 `function-context-before.json` SHA256 `eb94f3742915f8fc194e073b79677fb7b47b14baaf44ef343899bfa5b177b64f`。

| 入口 | 既有函数 | `asm/20_anim_jp_tileblit.s` 行 |
|---|---|---:|
|080ea0a0|load_img_proxy_to_vram_1d|2097|
|080ea354|load_img_proxy_to_vram_vt|2402|
|080ea564|load_palette_proxy_to_vram|2625|
|080ea61c|load_pltt_bank_proxy_to_vram|2719|
|080ea7c8|set_renderer_img_proxy_vram_location|2931|
|080ea838|get_vram_location_slot_value|2995|
|080ea8a0|check_vram_location_slot_set|3056|
|080ea930|copy_char_data_to_obj_vram_by_type|3136|
|080ea9cc|dispatch_char_data_to_vram_by_type|3222|
|080eac04|upload_pltt_data_to_2dmain_palette|3470|
|080eac88|upload_pltt_entries_to_palette_vram|3545|
|080eadf0|init_plt_proxy_vram_slot_from_src|3732|
|080eae5c|check_vram_location_slot|3788|
|080eaec4|find_bin_block_by_type|3843|
|080eaf28|relocate_bin_block_ptrs|3900|
|080eaf58|link_nanr_anim_bank|3929|
|080eafb4|check_anim_block_has_data|3978|
|080eafd4|load_nanr_anim_bank|4000|
|080eb064|load_nmar_anim_bank|4081|
|080eb0f4|relocate_nanr_block_ptrs|4157|

## 数据块分类与 §5.1 登记

| 范围 | 原始字节 | 全 ROM raw / Thumb 位 | 判定 |
|---|---|---|---|
|[080ea7b4,080ea7c8)|01225242011c08310a6004398142fbda70470000|20 个字节地址各 0 / 0|保留 `ROM_INCBIN 0xea7b4, 0x14`，登记 §5.1。|

原始块逐字节未定义，Ghidra 无符号、指令、函数归属和入出引用。前一函数在 `080ea7aa` BX 后返回，`080ea7ac` 与 `080ea7b0` 是其断言字面量槽，后一函数从 `080ea7c8` 开始。独立 Thumb 解码从 `080ea7b4` 将 `r2` 设为 `0xffffffff`，令 `r1 = r0+8`，在 `080ea7bc` 写入并按步长 -4 迭代到 `r0`，`080ea7c4` BX LR，`080ea7c6..7c8` 为 2 B 零尾。此结构与通用 VRAM location 三槽初始化行为吻合。当前 ROM 引用证据为 0。置信度 high。 [ASM](../../../asm/20_anim_jp_tileblit.s#L2919) [初始化](../../../refs/NitroSystem/libraries/g2d/src/g2d_Image.c#L8) [SDK 入口](../../../refs/NitroSystem/libraries/g2d/src/g2d_Image.c#L394)

25 个现行模块按注释机器字节和 `.arm`/`.thumb` 状态扫描，共 441,998 个 Thumb 半字位置及 375 条 ARM 指令。直接分支、PC 相对读指令的实际读取区间和 ADR 目标对原始块及以下结构化对齐均为 0 命中。对齐起址 `080ea132`、`080ea1aa`、`080ea26a`、`080ea3ba`、`080ea47a`、`080ea612`、`080ea6c6`、`080ea88a`、`080ea91a`、`080ea992`、`080ea9c2`、`080eaa4a`、`080eab1a`、`080eadaa`、`080eaeb6`、`080eaee2`、`080eaf06`、`080eafd2`、`080eb04a`、`080eb0da`，各 2 B，逐字节 raw/OR1 扫描同为 0。20 处 `.zero` 保持，R4/R7 为 0。

## R1–R3 槽计划

46 个旧数据自动名覆盖为 40 个 EQ（36 格采用新定义，4 格复用）和 6 个 REF_ADD。所有槽及 EOL 按下表。新增 REF 为槽操作数 0 的 primary USER_DEFINED DATA 边，目标处保留原生 ANALYSIS switchdata 符号及 ID。读槽入边不改动。

| 槽 | 原 Ghidra 主标签 | ROM u32 | 动作 | REF 目标 | GAS 值表达式 | 新槽名 | Thumb 读槽 PC | ASCII EOL |
|---|---|---|---|---|---|---|---|---|
|080ea138|DAT_080ea138|0000024d|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_LOAD_2D_SOURCE|g2d_image_assert_line_load_2d_source_a138|080ea0b4|Assertion line 589 in g2d_Image.c checks pSrcData.|
|080ea140|DAT_080ea140|0000024e|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_LOAD_2D_PROXY|g2d_image_assert_line_load_2d_proxy_a140|080ea0c4|Assertion line 590 in g2d_Image.c checks pImgProxy.|
|080ea148|DAT_080ea148|0000024f|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_LOAD_2D_MAPPING|g2d_image_assert_line_load_2d_mapping_a148|080ea0d6|Assertion line 591 in g2d_Image.c checks GX_OBJVRAMMODE_CHAR_2D.|
|080ea150|DAT_080ea150|00000251|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_LOAD_2D_SIZE|g2d_image_assert_line_load_2d_size_a150|080ea0ee|Assertion line 593 in g2d_Image.c checks IsValidDataSize_(pSrcData, type).|
|080ea1bc|DAT_080ea1bc|080ea1c0|REF_ADD|080ea1c0|switchD_080ea1a8__switchdataD_080ea1c0|g2d_load_2d_width_table_base_a1bc|080ea1a2|Base of the 32-entry width-to-sizeS table for the 2D image loader.|
|080ea26c|DAT_080ea26c|080ea270|REF_ADD|080ea270|switchD_080ea268__switchdataD_080ea270|g2d_load_2d_height_table_base_a26c|080ea262|Base of the 32-entry height-to-sizeT table for the 2D image loader.|
|080ea3cc|DAT_080ea3cc|080ea3d0|REF_ADD|080ea3d0|switchD_080ea3b8__switchdataD_080ea3d0|g2d_vram_transfer_width_table_base_a3cc|080ea3b2|Base of the 32-entry width-to-sizeS table for the transfer image proxy.|
|080ea47c|DAT_080ea47c|080ea480|REF_ADD|080ea480|switchD_080ea478__switchdataD_080ea480|g2d_vram_transfer_height_table_base_a47c|080ea472|Base of the 32-entry height-to-sizeT table for the transfer image proxy.|
|080ea5d0|DAT_080ea5d0|0000029f|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_LOAD_PALETTE_SOURCE|g2d_image_assert_line_load_palette_source_a5d0|080ea578|Assertion line 671 in g2d_Image.c checks pSrcData.|
|080ea5dc|DAT_080ea5dc|000002a1|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_LOAD_PALETTE_PROXY|g2d_image_assert_line_load_palette_proxy_a5dc|080ea59a|Assertion line 673 in g2d_Image.c checks pPltProxy.|
|080ea5e4|DAT_080ea5e4|05000200|EQ_REUSE|-|OBJ_PALRAM_BASE|g2d_load_palette_obj_palram_base_a5e4|080ea5be|OBJ palette RAM base added to the caller's destination offset.|
|080ea6cc|DAT_080ea6cc|000002c7|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_LOAD_COMPRESSED_PALETTE_SOURCE|g2d_image_assert_line_load_compressed_palette_source_a6cc|080ea636|Assertion line 711 in g2d_Image.c checks pSrcData.|
|080ea6d8|DAT_080ea6d8|000002c9|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_LOAD_COMPRESSED_PALETTE_TYPE|g2d_image_assert_line_load_compressed_palette_type_a6d8|080ea65a|Assertion line 713 in g2d_Image.c checks the VRAM type range.|
|080ea6e0|DAT_080ea6e0|000002ca|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_LOAD_COMPRESSED_PALETTE_PROXY|g2d_image_assert_line_load_compressed_palette_proxy_a6e0|080ea66c|Assertion line 714 in g2d_Image.c checks pPltProxy.|
|080ea6e8|DAT_080ea6e8|0000014f|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_COPY_COMPRESSED_PALETTE_SOURCE|g2d_image_assert_line_copy_compressed_palette_source_a6e8|080ea67e|Assertion line 335 in the shared palette loop checks pSrcData.|
|080ea6ec|DAT_080ea6ec|00000151|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_COPY_COMPRESSED_PALETTE_TYPE|g2d_image_assert_line_copy_compressed_palette_type_a6ec|080ea6a2|Assertion line 337 in the shared palette loop checks the VRAM type range.|
|080ea6f0|DAT_080ea6f0|00000131|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_GET_PALETTE_STRIDE_SOURCE|g2d_image_assert_line_get_palette_stride_source_a6f0|080ea6b2|Assertion line 305 checks pSrcData before reading the palette format to determine stride.|
|080ea768|DAT_080ea768|05000200|EQ_REUSE|-|OBJ_PALRAM_BASE|g2d_load_palette_bank_obj_palram_base_a768|080ea74c|OBJ palette RAM base added to addr plus compressed index times stride.|
|080ea76c|DAT_080ea76c|001fffff|EQ_NEW|-|G2D_PALETTE_CPU_FAST_SET_WORD_COUNT_MASK|g2d_palette_cpu_fast_set_word_count_mask_a76c|080ea750|Keep the low 21 bits of stride in words for the BIOS CpuFastSet copy argument.|
|080ea828|DAT_080ea828|000002e9|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_WRITE_VRAM_LOCATION|g2d_image_assert_line_write_vram_location_a828|080ea7d6|Assertion line 745 in g2d_Image.c checks pVramLocation.|
|080ea830|DAT_080ea830|000002ea|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_WRITE_VRAM_LOCATION_TYPE|g2d_image_assert_line_write_vram_location_type_a830|080ea7e6|Assertion line 746 in g2d_Image.c checks the VRAM type range.|
|080ea890|DAT_080ea890|000002f1|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_GET_VRAM_LOCATION|g2d_image_assert_line_get_vram_location_a890|080ea844|Assertion line 753 in g2d_Image.c checks pVramLocation.|
|080ea898|DAT_080ea898|000002f2|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_GET_VRAM_LOCATION_TYPE|g2d_image_assert_line_get_vram_location_type_a898|080ea854|Assertion line 754 in g2d_Image.c checks the VRAM type range.|
|080ea920|DAT_080ea920|000002fa|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_TEST_VRAM_LOCATION|g2d_image_assert_line_test_vram_location_a920|080ea8ac|Assertion line 762 in g2d_Image.c checks pVramLocation.|
|080ea928|DAT_080ea928|000002fb|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_TEST_VRAM_LOCATION_TYPE|g2d_image_assert_line_test_vram_location_type_a928|080ea8bc|Assertion line 763 in g2d_Image.c checks the VRAM type range.|
|080ea998|DAT_080ea998|00000309|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_COPY_CHAR_DATA_SOURCE|g2d_image_assert_line_copy_char_data_source_a998|080ea93e|Assertion line 777 in g2d_Image.c checks pSrcData.|
|080ea9a0|DAT_080ea9a0|0000030a|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_COPY_CHAR_DATA_TYPE|g2d_image_assert_line_copy_char_data_type_a9a0|080ea94e|Assertion line 778 in g2d_Image.c checks the VRAM type range.|
|080eaa50|DAT_080eaa50|0000031a|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_SETUP_IMAGE_PROXY_SOURCE|g2d_image_assert_line_setup_image_proxy_source_aa50|080ea9e0|Assertion line 794 in g2d_Image.c checks pSrcData.|
|080eaa58|DAT_080eaa58|0000031b|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_SETUP_IMAGE_PROXY_TYPE|g2d_image_assert_line_setup_image_proxy_type_aa58|080ea9f0|Assertion line 795 in g2d_Image.c checks the VRAM type range.|
|080eaa6c|DAT_080eaa6c|080eaa70|REF_ADD|080eaa70|switchD_080eaa48__switchdataD_080eaa70|g2d_setup_proxy_width_table_base_aa6c|080eaa42|Base of the 32-entry width-to-sizeS table for image proxy setup.|
|080eab1c|DAT_080eab1c|080eab20|REF_ADD|080eab20|switchD_080eab18__switchdataD_080eab20|g2d_setup_proxy_height_table_base_ab1c|080eab12|Base of the 32-entry height-to-sizeT table for image proxy setup.|
|080eac58|DAT_080eac58|0000032a|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_UPLOAD_PALETTE_SOURCE|g2d_image_assert_line_upload_palette_source_ac58|080eac12|Assertion line 810 in g2d_Image.c checks pSrcData.|
|080eac60|DAT_080eac60|0000032b|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_UPLOAD_PALETTE_TYPE|g2d_image_assert_line_upload_palette_type_ac60|080eac22|Assertion line 811 in g2d_Image.c checks the VRAM type range.|
|080eac68|DAT_080eac68|05000200|EQ_REUSE|-|OBJ_PALRAM_BASE|g2d_upload_palette_obj_palram_base_ac68|080eac46|OBJ palette RAM base added to the caller's destination offset.|
|080ead2c|DAT_080ead2c|0000033d|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_UPLOAD_COMPRESSED_PALETTE_INFO|g2d_image_assert_line_upload_compressed_palette_info_ad2c|080eacb4|Assertion line 829 in g2d_Image.c checks pCmpInfo.|
|080ead34|DAT_080ead34|0000033e|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_UPLOAD_COMPRESSED_PALETTE_TYPE|g2d_image_assert_line_upload_compressed_palette_type_ad34|080eacc6|Assertion line 830 in g2d_Image.c checks the VRAM type range.|
|080ead3c|DAT_080ead3c|0000014f|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_COPY_COMPRESSED_PALETTE_SOURCE|g2d_image_assert_line_copy_compressed_palette_source_ad3c|080eacda|Assertion line 335 in the shared palette loop checks pSrcData.|
|080ead40|DAT_080ead40|00000151|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_COPY_COMPRESSED_PALETTE_TYPE|g2d_image_assert_line_copy_compressed_palette_type_ad40|080eacfe|Assertion line 337 in the shared palette loop checks the VRAM type range.|
|080ead44|DAT_080ead44|00000131|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_GET_PALETTE_STRIDE_SOURCE|g2d_image_assert_line_get_palette_stride_source_ad44|080ead10|Assertion line 305 checks pSrcData before reading the palette format to determine stride.|
|080eadb8|DAT_080eadb8|05000200|EQ_REUSE|-|OBJ_PALRAM_BASE|g2d_upload_palette_entries_obj_palram_base_adb8|080ead9a|OBJ palette RAM base added to addr plus compressed index times stride.|
|080eadbc|DAT_080eadbc|001fffff|EQ_NEW|-|G2D_PALETTE_CPU_FAST_SET_WORD_COUNT_MASK|g2d_palette_cpu_fast_set_word_count_mask_adbc|080ead9e|Keep the low 21 bits of stride in words for the BIOS CpuFastSet copy argument.|
|080eae48|DAT_080eae48|0000034e|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_SETUP_PALETTE_PROXY_SOURCE|g2d_image_assert_line_setup_palette_proxy_source_ae48|080eae00|Assertion line 846 in g2d_Image.c checks pSrcData.|
|080eae50|DAT_080eae50|0000034f|EQ_NEW|-|G2D_IMAGE_ASSERT_LINE_SETUP_PALETTE_PROXY_TYPE|g2d_image_assert_line_setup_palette_proxy_type_ae50|080eae10|Assertion line 847 in g2d_Image.c checks the VRAM type range.|
|080eaf9c|DAT_080eaf9c|41424e4b|EQ_NEW|-|G2D_ABNK_BLOCK_SIGNATURE|g2d_abnk_block_signature_source_af9c|080eaf7e|ABNK block signature passed to find_bin_block_by_type. Bytes in ROM are KNBA.|
|080eb058|DAT_080eb058|4e414e52|EQ_NEW|-|G2D_NANR_FILE_SIGNATURE|g2d_nanr_file_signature_source_b058|080eb002|NANR file header signature. Bytes in ROM are RNAN.|
|080eb0e8|DAT_080eb0e8|4e4d4152|EQ_NEW|-|G2D_NMAR_FILE_SIGNATURE|g2d_nmar_file_signature_source_b0e8|080eb092|NMAR file header signature. Bytes in ROM are RAMN.|

新增 32 个不同的 equate。上表的 `G2D_IMAGE_ASSERT_LINE_*` 依同一文件内的语义分辨，沿用 `constants/card_info.inc` 的 F20 断言行区。`0x131` 的既有 `G2D_ANIM_ASSERT_LINE_CURRENT_CONTENT_PTR` 属 `g2d_Animation.c` 的另一断言。四个 `0x05000200` 复用 `constants/gba_mem.inc` 的 `OBJ_PALRAM_BASE`。`G2D_PALETTE_CPU_FAST_SET_WORD_COUNT_MASK` 在 `constants/g2d_tags.inc` 之外单独沿本段 G2D 断言定义之后放置，现有控制值是特定 copy/fill 用途，常量表中无 `0x001fffff`。三个签名在已包含的 `constants/g2d_tags.inc` 新建，保留字符顺序与原文件字节序的注解。除六个内部表基址外无新全局，无新增 `rom.s` 引用或节。

断言槽的 Thumb 读槽 PC 见上表。`r0` 指向 `g2d_Image.c` 字符串，`r1` 按槽加载行号，`r2` 选择断言串，再调用 `suppress_assert_report`，置信度 high。两组共用断言、步长及掩码的消费者见 `080ea674..080ea70c`、`080eacd0..080ead5e`、`080ea714..080ea756`、`080ead5e..080eada4`。`pCmpInfo->pPlttIdxTbl[i]` 给目标原始索引，源地址使用循环下标 `i`，复制 word 数来自 `stride >> 2` 的低 21 位。四个硬件基址读槽后加到 BIOS 目的指针。置信度 high。 [ASM](../../../asm/20_anim_jp_tileblit.s#L2842) [压缩调色板逻辑](../../../refs/NitroSystem/libraries/g2d/src/g2d_Image.c#L219)

ABNK 在 `080eaf7e..080eaf86` 用作块检索键，NANR 和 NMAR 在 `080eb000..080eb008`、`080eb090..080eb098` 与文件首 word 比较。ARM 多字符常量的数值依 SDK 定义，用 ARM 的小端存储读取。置信度 high。 [块查找](../../../asm/20_anim_jp_tileblit.s#L3949) [签名定义](../../../refs/NitroSystem/include/nnsys/g2d/fmt/g2d_Anim_data.h#L14)

## 六张内部 MOV PC 分发表的 GNU 投影

源结构 `NNSG2dCharacterData` 含 H（+0）、W（+2）。映射类型为 2D 时分别将 W、H 映射到 `sizeS`（代理 +0xc）、`sizeT`（代理 +0x10）。六张表均以源半字减一在无符号 0..31 内查表。`0x4687` 是 Thumb `mov pc, r0`，维持 Thumb 状态，全部代码目标为偶地址。本表为 192 个 word 的完整生成规则。 [结构](../../../refs/NitroSystem/include/nnsys/g2d/fmt/g2d_Character_data.h#L98) [消费者](../../../refs/NitroSystem/libraries/g2d/src/g2d_Image.c#L44)

| 表首地址 | MOV PC 地址 | 消费者/源码行 | 默认值 | i=1 | i=3 | i=7 | i=15 | i=31 |
|---|---|---|---|---|---|---|---|---|
|080ea1c0|080ea1a8|W，2222–2231|080ea254|080ea240|080ea244|080ea248|080ea24c|080ea250|
|080ea270|080ea268|H，2295–2304|080ea304|080ea2f0|080ea2f4|080ea2f8|080ea2fc|080ea300|
|080ea3d0|080ea3b8|W，2446–2455|080ea464|080ea450|080ea454|080ea458|080ea45c|080ea460|
|080ea480|080ea478|H，2519–2528|080ea514|080ea500|080ea504|080ea508|080ea50c|080ea510|
|080eaa70|080eaa48|W，3278–3287|080eab04|080eaaf0|080eaaf4|080eaaf8|080eaafc|080eab00|
|080eab20|080eab18|H，3359–3368|080eabb4|080eaba0|080eaba4|080eaba8|080eabac|080eabb0|

`i ∈ [0,31]` 的槽地址为 `表首地址 + 4*i`。五个指定索引按顺序投影 `.word switchD_<MOV PC 地址>__caseD_<后缀>`，后缀为 `2`、`4`、`8`、`10`、`20`。其他 27 个索引使用后缀 `1`。六个表首标签使用对应槽计划的 `switchD_<MOV PC 地址>__switchdataD_<表首地址>`，以单一 GNU 标签定义投影在第一格之前。各槽表达式的符号地址逐格核对 ROM u32。基址字面量与 case 表项一律使用地址本身。Ghidra 的 192 格保持原生指针数据、分析符号和分析边，GNU 独立投影这 192 格及上表的 6 个基址。置信度 high。

## FUNC_RENAME 与依赖同步

| 地址 | 旧名 | 新名 | 原生入度 | 证据 (high) |
|---|---|---|---:|---|
|080ea0a0|load_img_proxy_to_vram_1d|load_img_proxy_to_vram_2d|0|`080ea0ce..080ea0dc` 要求 `mappingType == GX_OBJVRAMMODE_CHAR_2D`，`080ea0e4` 调大小检查，`080ea12c` 搬运，`080ea33e` 提交代理位置。与 SDK `NNS_G2dLoadImage2DMapping` 对应，见 `g2d_Image.c:332–345`。|
|080ea354|load_img_proxy_to_vram_vt|init_vram_transfer_img_proxy|0|`080ea362..080ea378` 断言 characterFmt bit 8，`080ea530..080ea54e` 设置代理属性和位置。机器码调用为断言和代理位置写入。SDK `g2d_Image.c:347–363` 的公共入口附带 proxy setup。|
|080ea7c8|set_renderer_img_proxy_vram_location|write_vram_location_slot|0|`080ea7d8` 加载 `pVramLocation` 断言串，`080ea810..080ea81c` 检查并直接写 `r0+4*r1`。`g2d_Image.c:399–405` 的 `NNSi_G2dSetVramLocation` 使用同类型。|
|080ea9cc|dispatch_char_data_to_vram_by_type|init_img_proxy_from_char_data|0|`080eaa38..080eab06` 装填 W/H 尺寸编码，`080eabd0..080eabee` 写入代理属性与位置。与 `g2d_Image.c:431–438` 的内部 image proxy setup 对应。|
|080eaf28|relocate_bin_block_ptrs|relocate_cell_attr_bank_ptrs|1|`080eaf2c..080eaf50` 重定位 cell attr 数组及各 4 B 指针，调用处 `080eb730` 已跳过扩展块头 8 B。与 `g2d_Load.c:30` 的 `NNSi_G2dUnpackUserExCellAttrBank` 对应。|
|080eaf58|link_nanr_anim_bank|link_abnk_anim_bank|2|`080eaf7e..080eafaa` 用 ABNK 查块、取 payload 并开始重定位。NANR、NMAR 两个入口共用，见 `g2d_NAN_load.c:35–52,69–99`。|
|080eafb4|check_anim_block_has_data|check_anim_sequence_has_duration|1|`080eafb6..080eafcc` 遍历 `numFrames`，测试每格 `u16 frames`。`g2d_NAN_load.c:55–67` 确认有效帧条件。|
|080eb0f4|relocate_nanr_block_ptrs|relocate_abnk_anim_bank_ptrs|1|接收两种文件共用的 ABNK payload，分别按 bank、frame array、content、extension bank 的基址重定位。`g2d_NAN_load.c:101–149` 与 `080eb110..080eb1da` 对应。|

原生调用库存按 even/odd 地址复核。上述八个函数的 raw/OR1 全 ROM 扫描均无字面量指针命中。改名以原函数 ID 落地，保留命名 CSV 的行及元数据。受改名影响的直接 BL 清单如下。

| PC | 所属函数 | 新被调用名 | 作用范围 |
|---|---|---|---|
|080eafa6|link_abnk_anim_bank|relocate_abnk_anim_bank_ptrs|本段|
|080eb040|load_nanr_anim_bank|link_abnk_anim_bank|本段|
|080eb0d0|load_nmar_anim_bank|link_abnk_anim_bank|本段|
|080eb168|relocate_abnk_anim_bank_ptrs|check_anim_sequence_has_duration|本段|
|080eb730|relocate_nob_exdata_block_ptrs|relocate_cell_attr_bank_ptrs|段外既有 BL 与 080eb718 plate，仅名称和被调对象描述同步|

### RENAME_SLOTS

下列 37 个已有 USER 槽的主标签以函数旧名前缀替换为 FUNC_RENAME 表的新名。原前缀后的 `_...` 原样保留，现有 EOL、类型、DATA 边及读槽边保持。

| 旧函数名前缀 | 槽地址 |
|---|---|
|load_img_proxy_to_vram_1d|080ea134, 080ea13c, 080ea144, 080ea14c, 080ea154, 080ea158, 080ea15c, 080ea1ac, 080ea1b0, 080ea1b4, 080ea1b8, 080ea34c, 080ea350|
|load_img_proxy_to_vram_vt|080ea3bc, 080ea3c0, 080ea3c4, 080ea3c8, 080ea55c, 080ea560|
|set_renderer_img_proxy_vram_location|080ea824, 080ea82c, 080ea834|
|dispatch_char_data_to_vram_by_type|080eaa4c, 080eaa54, 080eaa5c, 080eaa60, 080eaa64, 080eaa68, 080eabfc, 080eac00|
|link_nanr_anim_bank|080eaf90, 080eaf94, 080eaf98|
|relocate_nanr_block_ptrs|080eb12c, 080eb130, 080eb1ec, 080eb1f0|

## PLATE (全 ASCII)

全量替换下面的 21 处 plate。080eb718 为段外既有调用者 plate 的随动更新。路径与证据见前文，并由相应入口至返回的完整汇编直接复核。

### 080ea0a0

Load character data using the 2D mapping entry point. r0 is the source character data, r1 is the destination VRAM offset, r2 is the VRAM type, and r3 is the output image proxy. Assert 2D mapping and a valid size via check_img_size_for_mapping_type. For type 1, copy raw pixels through copy_to_obj_tile_vram. Populate image attributes and pass the supplied offset to set_img_proxy_vram_location.

### 080ea354

Initialize an image proxy for VRAM-transfer character data. r0 is the source character data, r1 is the VRAM offset, r2 is the VRAM type, and r3 is the output proxy. Check bit 8 of source characterFmt. Copy pixel format and mapping mode into the proxy and derive sizeS and sizeT from W and H in 2D mapping mode. Set the selected VRAM slot through set_img_proxy_vram_location for the subsequent transfer.

### 080ea564

Load palette data into OBJ palette RAM and update a palette proxy. r0 is the palette data, r1 is the destination offset, r2 is the VRAM type, and r3 is the output proxy. For type 1, BIOS CpuFastSet copies the source data to OBJ_PALRAM_BASE plus the offset. Copy fmt and bExtendedPlt into the proxy, then call set_palette_proxy_vram_location.

### 080ea61c

Load compressed palette entries from the source palette data in r0 using the count and index table in r1. r2 is the destination offset, r3 is the VRAM type, and the fifth argument is the output proxy. Read consecutive source entries with a 32-byte or 512-byte stride selected by palette format. For type 1, BIOS CpuFastSet copies each entry to OBJ_PALRAM_BASE plus the destination offset and indexed stride. Copy fmt and bExtendedPlt into the proxy, then call set_palette_proxy_vram_location.

### 080ea7c8

Write r2 to the slot in NNSG2dVRamLocation at r0 + 4 * r1. Assert a non-null location and a VRAM type in 0..2. Call check_vram_location_slot before storing the supplied address. The structure holds one address per VRAM type.

### 080ea838

Read the raw address from the NNSG2dVRamLocation slot at r0 + 4 * r1. Assert a non-null location and a VRAM type in 0..2. The slot can contain the uninitialized sentinel 0xffffffff.

### 080ea8a0

Return 1 when the NNSG2dVRamLocation slot at r0 + 4 * r1 contains an address other than 0xffffffff. Zero is a valid slot value. Assert a non-null location and a VRAM type in 0..2. The complemented address is reduced to a boolean with NEG, ORR, and LSR.

### 080ea930

Copy raw pixels from the NNSG2dCharacterData in r0 to OBJ tile VRAM at offset r1 for VRAM type 1 in r2. Check characterFmt bit 8 and the low format byte before calling copy_to_obj_tile_vram with pRawData at +0x14 and szByte at +0x10. Other VRAM types take an assertion path.

### 080ea9cc

Initialize image proxy attributes from the character data in r0 for the VRAM offset in r1 and type in r2. r3 points to the output proxy. For 2D mapping, map source W and H in tiles to the sizeS and sizeT texture size encodings. In other mapping modes, check the packed W and H sentinel and copy both halfwords. Copy pixel format and mapping mode, clear bExtendedPlt, select transparent palette color zero, and call set_img_proxy_vram_location.

### 080eac04

Upload palette data from r0 to OBJ palette RAM at OBJ_PALRAM_BASE plus the offset in r1 for VRAM type 1 in r2. Read the byte count at source +8 and the data pointer at +0xc. Pass the copy word count to BIOS CpuFastSet. Other VRAM types take an assertion path.

### 080eac88

Copy compressed palette entries to OBJ palette RAM. r0 is the palette data, r1 is the palette compression info, r2 is the destination offset, and r3 is the VRAM type. Palette formats 3 and 4 use 32-byte and 512-byte entries. For type 1, copy consecutive source entries to OBJ_PALRAM_BASE plus the destination offset and the indexed stride. The table at compression info +4 gives a halfword destination index per entry. BIOS CpuFastSet receives the stride in words masked to 21 bits.

### 080eadf0

Initialize the palette proxy in r3 from the fmt and bExtendedPlt fields of the palette data in r0. Call set_palette_proxy_vram_location with the supplied location in r1 and the VRAM type in r2.

### 080eae5c

Return 1 when the NNSG2dVRamLocation slot at r0 + 4 * r1 contains an address other than 0xffffffff. Zero is a valid slot value. Assert a non-null location and a VRAM type in 0..2. Called by set_img_proxy_vram_location, set_palette_proxy_vram_location, and write_vram_location_slot.

### 080eaec4

Search a Nitro System binary file for a block with signature r1. r0 points to the file header. The first block is at file base plus the halfword header size at +0xc. The halfword at +0xe counts blocks. Compare each block's signature at +0, advance by its size at +4, and return the matching block header or null.

### 080eaf28

Relocate the cell attribute bank payload in r0. Add the bank base to the cell attribute array offset at +4. Iterate the u16 cell count at +0 and rebase each cell's attribute pointer to the bank payload. relocate_nob_exdata_block_ptrs supplies the payload after the 8-byte extension block header.

### 080eaf58

Find the ABNK block in the Nitro System file in r0 and expose its animation bank through r1. Assert both pointers. On a match, skip the 8-byte block header, call relocate_abnk_anim_bank_ptrs, store the bank pointer, and return 1. On a miss, write null and return 0. Both NANR and NMAR loaders use this helper.

### 080eafb4

Test whether the animation sequence in r0 has an effective frame. Read numFrames at +0 and the frame array at +0xc. Return 1 when a frame has a nonzero u16 duration at +4 within its 8-byte entry. relocate_abnk_anim_bank_ptrs calls this after fixing the sequence and frame pointers.

### 080eafd4

Load a cell animation bank from a NANR file in memory. r0 is the file header and r1 receives the bank pointer. Assert the pointers, the G2D_NANR_FILE_SIGNATURE header word, and a halfword version at +6 of at least 0x100. Return the result of link_abnk_anim_bank.

### 080eb064

Load a multicell animation bank from an NMAR file in memory. r0 is the file header and r1 receives the bank pointer. Assert the pointers, the G2D_NMAR_FILE_SIGNATURE header word, and a halfword version at +6 of at least 0x100. Return the result of link_abnk_anim_bank.

### 080eb0f4

Relocate an ABNK animation bank payload in place. Rebase the sequence array, frame array, and animation contents offsets at +4, +8, and +0xc to the bank base. Rebase each sequence's frame array to the frame-array base and each frame's content to the content base, then check_anim_sequence_has_duration. When +0x14 points to extension data, rebase it to the bank, skip its 8-byte header, and rebase the sequence attribute array, per-sequence attribute and frame attribute array, and each frame attribute to the extension payload.

### 080eb718

nnsys/g2d/g2d_NOB_load.c line 28 (pExData). Relocate internal pointers in a NOB extra-data block. Assert the block pointer in r0. Skip the 8-byte block header and pass the cell attribute bank payload to relocate_cell_attr_bank_ptrs. relocate_nob_cell_bank_ptrs calls this when the extension pointer at pNcerData +0x14 is present.

## R8/R9 与验收

核对原生符号、入出引用、指令边界及导出 GNU 标签。每项 EQ 读取 ROM 对照原值，验证新增六边与 192 个偶地址 case 值，检查 46 个自动名和 37 个旧前缀是否消除，确认无新增函数及数据重分类。按流程备份 Ghidra 后落地，重新整库导出、拆分、构建，并用 `fc /b` 或程序字节比较核对完整 ROM，SHA1 必须为 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。记录原始块 §5.1，更新八个函数 CSV 名称字段和本段进度。例行人工抽看使用导出源码与只读库存。

## 求助

无。
