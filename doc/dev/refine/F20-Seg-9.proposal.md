# Refine Proposal: F20-Seg-9 [080f1bbc..080f2e4c)

## 段测绘

HEAD 86e76737。按总进度与 F20 路线图 §五核对 [0x080f1bbc,0x080f2e4c)，共 4,752 B。原生 15 个函数、441 个 4 B 数据槽（52 个原生 DEFAULT 主标签槽，389 个其余已建模表项）、24 处 2 B 零对齐。源文件中的机器字节和零对齐按地址连续回拼，与原 ROM 逐字节一致。 [总进度](../refine-progress.md) [F20 路线图](20_anim_jp_tileblit.md)

原生快照位于 output/ghidra-runs/F20-Seg-9/。native-before.json SHA256 45da1f6635ce4aa0d2e8aa5db75646047227f3f700dd640284ae8d590f890e22, native-target-incoming.json SHA256 c06a009b214f7f1aa477b0efcf10b35d4390f76b087dcdec8606f0849ae81478, function-context-before.json SHA256 bf2142cdbe88fde2c6e3756ac5d09edfc67da40ea41bf833237e4af2c8d53ccb。

| 入口 | 既有函数名 | 汇编标签行 |
|---|---|---:|
|080f1bbc|count_word_charlen|18167|
|080f1ed0|scan_string_to_char_limit|18406|
|080f21e8|render_jp_string_glyph_loop|18636|
|080f2a44|render_jp_string_nowrap|19723|
|080f2a60|render_jp_string_nowrap_with_offset|19739|
|080f2a7c|text_render_wrapper|19755|
|080f2aa8|render_string_to_line_buffer|19779|
|080f2c1c|render_text_with_u16_width_a|19981|
|080f2c2c|render_text_with_u16_width|19991|
|080f2c3c|render_text_with_u16_width_b|20021|
|080f2c4c|render_decimal_digits_jp_signed|20031|
|080f2c8c|render_decimal_digits_jp|20064|
|080f2cd4|render_decimal_digits_jp_with_count|20111|
|080f2d2c|render_decimal_digits_jp_row_pair|20157|
|080f2d68|pack_4bit_pairs_to_halfword|20208|

## 数据块分类

本段无 ROM_INCBIN 或独立 .byte 数据块。441 个 word 中的三个内联分派表已定义为原生指针，表项实际由 MOV PC 消费。24 处对齐各 2 B，起址 080f1bd6, 080f1eee, 080f21e6, 080f22ee, 080f231e, 080f23a6, 080f23be, 080f23e2, 080f2672, 080f2736, 080f27e2, 080f295e, 080f2a06, 080f2a3e, 080f2a5e, 080f2aa2, 080f2ade, 080f2afa, 080f2c0e, 080f2c2a, 080f2c3a, 080f2c4a, 080f2d66, 080f2e4a。原 ROM 对对齐字节的 raw / OR1 去重扫描零命中。25 个跟踪代码模块的 Thumb/ARM 直接分支、PC 相对 literal load 与 Thumb ADR 复核均无对齐目标。native-align-before.json 所列 48 个对齐字节均无代码单元、引用、符号或函数归属。对齐按原字节保留。

27 个引用槽的值只落在既有 EWRAM gFontJpCtx 或本段内联表和本地跳转桩。无需 R4 反汇编或 R7 carve。本段无 §5.1 条目。

## R1–R3 槽计划

52 个槽为 26 个 REF_ADD、1 个 REF_REUSE、25 个 EQ_NEW。新增 USER_DEFINED primary 槽标签及 ASCII EOL，保持原类型和读槽边。REF_ADD 新增 operand 0 primary USER_DEFINED DATA 引用。REF_REUSE 080f277c 保持原 outgoing operand 0 primary DEFAULT DATA → 080f27c8。其唯一原生 incoming 为 080f2732 operand 1 non-primary ANALYSIS READ，对应第三张表的 indexed LDR。该槽兼记于全量表项台账，两处 GNU 值表达式相同。所在表共用的原生 DATA 及 computed jump 不由这次槽改名新增或重建。

| 槽 | 原原生主标签 | ROM u32 | 动作 | REF 目标 | GAS 值表达式 | 新槽名 | Thumb 读槽 PC | ASCII EOL |
|---|---|---:|---|---|---|---|---|---|
|080f1bd8|DAT_080f1bd8|080f1bdc|REF_ADD|080f1bdc|word_charlen_dispatch|word_charlen_dispatch_base_1bd8|080f1bce|Base of the existing even jump table for Thumb MOV PC.|
|080f1ef0|DAT_080f1ef0|080f1ef4|REF_ADD|080f1ef4|string_char_limit_dispatch|string_char_limit_dispatch_base_1ef0|080f1ee6|Base of the existing even jump table for Thumb MOV PC.|
|080f22bc|DAT_080f22bc|02006ed0|REF_ADD|02006ed0|gFontJpCtx|font_ctx_22bc|080f21fa,080f228e,080f2298,080f22a0,080f22ae,080f22b4|Shared font renderer context.|
|080f22c0|DAT_080f22c0|fffffc00|EQ_NEW|-|FONT_JP_HEIGHT_EXTENT_CLEAR_MASK|font_jp_height_extent_clear_mask_22c0|080f2216|Clear the low ten height-extent bits at context offset 0xE.|
|080f22c4|DAT_080f22c4|000003ff|EQ_NEW|-|FONT_JP_PACKED_COORD_MASK|font_jp_packed_coord_mask_22c4|080f2246|Keep the low ten bits of the initial Y and line-start X coordinates.|
|080f22c8|DAT_080f22c8|ffffc00f|EQ_NEW|-|FONT_JP_CURRENT_Y_CLEAR_MASK|font_jp_current_y_clear_mask_22c8|080f2250|Clear current Y at context offset 0x10 bits 4 through 13.|
|080f22cc|DAT_080f22cc|ff003fff|EQ_NEW|-|FONT_JP_LINE_START_X_CLEAR_MASK|font_jp_line_start_x_clear_mask_22cc|080f2264|Clear line-start X at context offset 0x10 bits 14 through 23.|
|080f22f0|DAT_080f22f0|02006ed0|REF_ADD|02006ed0|gFontJpCtx|font_ctx_22f0|080f22d0|Shared font renderer context.|
|080f2320|DAT_080f2320|02006ed0|REF_ADD|02006ed0|gFontJpCtx|font_ctx_2320|080f2312|Shared font renderer context.|
|080f23a8|DAT_080f23a8|02006ed0|REF_ADD|02006ed0|gFontJpCtx|font_ctx_23a8|080f232e,080f2340,080f2348,080f2378,080f2380,080f239e|Shared font renderer context.|
|080f23ac|DAT_080f23ac|000003ff|EQ_NEW|-|FONT_JP_PACKED_COORD_MASK|font_jp_packed_coord_mask_23ac|080f236a|Keep the low ten bits of the next line Y coordinate.|
|080f23b0|DAT_080f23b0|ffffc00f|EQ_NEW|-|FONT_JP_CURRENT_Y_CLEAR_MASK|font_jp_current_y_clear_mask_23b0|080f2372|Clear current Y at context offset 0x10 bits 4 through 13.|
|080f23c0|DAT_080f23c0|02006ed0|REF_ADD|02006ed0|gFontJpCtx|font_ctx_23c0|080f23b4|Shared font renderer context.|
|080f23e4|DAT_080f23e4|0000fff0|EQ_NEW|-|FONT_JP_GLYPH_STYLE_LOW_NIBBLE_CLEAR_MASK|font_jp_glyph_style_low_nibble_clear_mask_23e4|080f23c4|Clear the low style nibble before inserting the next input byte low nibble.|
|080f23e8|DAT_080f23e8|02006ed0|REF_ADD|02006ed0|gFontJpCtx|font_ctx_23e8|080f23ca,080f23d8|Shared font renderer context.|
|080f24bc|DAT_080f24bc|02006ed0|REF_ADD|02006ed0|gFontJpCtx|font_ctx_24bc|080f240a,080f2414,080f242e,080f243a,080f2468,080f249a|Shared font renderer context.|
|080f24c0|DAT_080f24c0|000003ff|EQ_NEW|-|FONT_JP_PACKED_COORD_MASK|font_jp_packed_coord_mask_24c0|080f248c|Keep the low ten bits of the next line Y coordinate.|
|080f24c4|DAT_080f24c4|ffffc00f|EQ_NEW|-|FONT_JP_CURRENT_Y_CLEAR_MASK|font_jp_current_y_clear_mask_24c4|080f2494|Clear current Y at context offset 0x10 bits 4 through 13.|
|080f2530|DAT_080f2530|02006ed0|REF_ADD|02006ed0|gFontJpCtx|font_ctx_2530|080f24d0,080f250e|Shared font renderer context.|
|080f25d8|DAT_080f25d8|02006ed0|REF_ADD|02006ed0|gFontJpCtx|font_ctx_25d8|080f254a,080f2560,080f256c,080f2582,080f25b4|Shared font renderer context.|
|080f25dc|DAT_080f25dc|000003ff|EQ_NEW|-|FONT_JP_PACKED_COORD_MASK|font_jp_packed_coord_mask_25dc|080f25a6|Keep the low ten bits of the next line Y coordinate.|
|080f25e0|DAT_080f25e0|ffffc00f|EQ_NEW|-|FONT_JP_CURRENT_Y_CLEAR_MASK|font_jp_current_y_clear_mask_25e0|080f25ae|Clear current Y at context offset 0x10 bits 4 through 13.|
|080f2674|DAT_080f2674|02006ed0|REF_ADD|02006ed0|gFontJpCtx|font_ctx_2674|080f25fc,080f262a,080f2648|Shared font renderer context.|
|080f2678|DAT_080f2678|0000fff7|EQ_NEW|-|FONT_JP_GLYPH_STYLE_BIT3_CLEAR_MASK|font_jp_glyph_style_bit3_clear_mask_2678|080f2620|Clear style bit 3 before forcing it high for the offset glyph pass.|
|080f2738|DAT_080f2738|02006ed0|REF_ADD|02006ed0|gFontJpCtx|font_ctx_2738|080f2698,080f26c0,080f26c4,080f26ea|Shared font renderer context.|
|080f273c|DAT_080f273c|000003ff|EQ_NEW|-|FONT_JP_PACKED_COORD_MASK|font_jp_packed_coord_mask_273c|080f26dc|Keep the low ten bits of the updated height extent.|
|080f2740|DAT_080f2740|fffffc00|EQ_NEW|-|FONT_JP_HEIGHT_EXTENT_CLEAR_MASK|font_jp_height_extent_clear_mask_2740|080f26e2|Clear the low ten height-extent bits at context offset 0xE.|
|080f2744|DAT_080f2744|080f2748|REF_ADD|080f2748|glyph_wrap_after_byte_dispatch|glyph_wrap_after_byte_dispatch_base_2744|080f272e|Base of the existing even jump table for Thumb MOV PC.|
|080f277c|PTR_caseD_20_080f277c|080f27c8|REF_REUSE|080f27c8|glyph_wrap_clear_pending|glyph_wrap_hyphen_case_277c|080f2732|Hyphen dispatch. Clear the pending word continuation flag.|
|080f27e4|DAT_080f27e4|02006ed0|REF_ADD|02006ed0|gFontJpCtx|font_ctx_27e4|080f27d4|Shared font renderer context.|
|080f289c|DAT_080f289c|02006ed0|REF_ADD|02006ed0|gFontJpCtx|font_ctx_289c|080f27e8,080f2838|Shared font renderer context.|
|080f28a0|DAT_080f28a0|000003ff|EQ_NEW|-|FONT_JP_PACKED_COORD_MASK|font_jp_packed_coord_mask_28a0|080f2870|Keep the low ten bits of the next line Y coordinate.|
|080f28a4|DAT_080f28a4|ffffc00f|EQ_NEW|-|FONT_JP_CURRENT_Y_CLEAR_MASK|font_jp_current_y_clear_mask_28a4|080f2878|Clear current Y at context offset 0x10 bits 4 through 13.|
|080f2960|DAT_080f2960|02006ed0|REF_ADD|02006ed0|gFontJpCtx|font_ctx_2960|080f28a8,080f2934|Shared font renderer context.|
|080f2964|DAT_080f2964|000003ff|EQ_NEW|-|FONT_JP_PACKED_COORD_MASK|font_jp_packed_coord_mask_2964|080f28e8|Keep the low ten bits of the updated height extent.|
|080f2968|DAT_080f2968|fffffc00|EQ_NEW|-|FONT_JP_HEIGHT_EXTENT_CLEAR_MASK|font_jp_height_extent_clear_mask_2968|080f28ee|Clear the low ten height-extent bits at context offset 0xE.|
|080f296c|DAT_080f296c|0000fff7|EQ_NEW|-|FONT_JP_GLYPH_STYLE_BIT3_CLEAR_MASK|font_jp_glyph_style_bit3_clear_mask_296c|080f2910|Clear style bit 3 before forcing it high for the offset glyph pass.|
|080f2a08|DAT_080f2a08|02006ed0|REF_ADD|02006ed0|gFontJpCtx|font_ctx_2a08|080f298c,080f29ce,080f29fa|Shared font renderer context.|
|080f2a0c|DAT_080f2a0c|000003ff|EQ_NEW|-|FONT_JP_PACKED_COORD_MASK|font_jp_packed_coord_mask_2a0c|080f29ee|Keep the low ten bits of the corrected height extent.|
|080f2a10|DAT_080f2a10|fffffc00|EQ_NEW|-|FONT_JP_HEIGHT_EXTENT_CLEAR_MASK|font_jp_height_extent_clear_mask_2a10|080f29f4|Clear the low ten height-extent bits at context offset 0xE.|
|080f2a40|DAT_080f2a40|02006ed0|REF_ADD|02006ed0|gFontJpCtx|font_ctx_2a40|080f2a14,080f2a20,080f2a26|Shared font renderer context.|
|080f2aa4|DAT_080f2aa4|02006ed0|REF_ADD|02006ed0|gFontJpCtx|font_ctx_2aa4|080f2a94|Context with the resulting string-byte cursor at offset 0x24.|
|080f2ae0|DAT_080f2ae0|02006ed0|REF_ADD|02006ed0|gFontJpCtx|font_ctx_2ae0|080f2aca|Shared font renderer context.|
|080f2ae4|DAT_080f2ae4|fffffc00|EQ_NEW|-|FONT_JP_HEIGHT_EXTENT_CLEAR_MASK|font_jp_height_extent_clear_mask_2ae4|080f2ad4|Clear the low ten height-extent bits at context offset 0xE.|
|080f2afc|DAT_080f2afc|02006ed0|REF_ADD|02006ed0|gFontJpCtx|font_ctx_2afc|080f2af2|Shared font renderer context.|
|080f2b8c|DAT_080f2b8c|02006ed0|REF_ADD|02006ed0|gFontJpCtx|font_ctx_2b8c|080f2b00,080f2b08,080f2b48|Shared font renderer context.|
|080f2c10|DAT_080f2c10|02006ed0|REF_ADD|02006ed0|gFontJpCtx|font_ctx_2c10|080f2bbc|Shared font renderer context.|
|080f2c14|DAT_080f2c14|000003ff|EQ_NEW|-|FONT_JP_PACKED_COORD_MASK|font_jp_packed_coord_mask_2c14|080f2bdc|Keep the low ten bits of the ASCII line-buffer height extent.|
|080f2c18|DAT_080f2c18|fffffc00|EQ_NEW|-|FONT_JP_HEIGHT_EXTENT_CLEAR_MASK|font_jp_height_extent_clear_mask_2c18|080f2be2|Clear the low ten height-extent bits at context offset 0xE.|
|080f2c88|DAT_080f2c88|ffff824f|EQ_NEW|-|SJIS_FULLWIDTH_ZERO_S16|sjis_fullwidth_zero_s16_2c88|080f2c60|Sign-extended Shift-JIS fullwidth zero, used before truncating to a 16-bit glyph code.|
|080f2cd0|DAT_080f2cd0|02006ed0|REF_ADD|02006ed0|gFontJpCtx|font_ctx_2cd0|080f2cb2|Font rendering context, with spacing mode in offset 8 bit 1.|
|080f2d28|DAT_080f2d28|02006ed0|REF_ADD|02006ed0|gFontJpCtx|font_ctx_2d28|080f2d04|Font rendering context, with spacing mode in offset 8 bit 1.|

## 既有内联分派表

| MOV PC,r0 | 基址读槽指令 / 基址槽 | indexed LDR | 原生表范围 | 表项数 | 索引范围及越界行为 |
|---|---|---|---|---:|---|
|080f1bd4|080f1bce / 080f1bd8|080f1bd2|[080f1bdc,080f1ea8)|179|无符号 byte−0x09，0x09..0xbb 进表。其它非 NUL 字节由 080f1bca 走默认计数桩。|
|080f1eec|080f1ee6 / 080f1ef0|080f1eea|[080f1ef4,080f21c0)|179|无符号 byte−0x09，0x09..0xbb 进表。其它非 NUL 字节由 080f1ee2 走默认计数桩。|
|080f2734|080f272e / 080f2744|080f2732|[080f2748,080f27c8)|32|无符号 byte−0x20，0x20..0x3f 进表。080f272a 越界直达 080f27cc。|

三个分派位点原 opcode 均为 0x4687。MOV PC,r0 留在 Thumb 状态，390 个表指针逐项保持偶地址。GNU 每项改成对应的本地偶地址标签，无 +1 和 .thumb_func 修饰。三个地址段中的 390 个 /pointer 数据均已有一条 operand 0 primary DEFAULT DATA 至本地桩地址。原生逐项保留类型、源、目标、operand 和 primary。switch namespace、原有 Ghidra 符号 ID 和模板次标签保留。基址和本地桩各加同址全局命名空间 USER_DEFINED primary。GNU 导出用这 14 个新主符号定义同址标签。080f277c 额外增加本地数据槽名并设 EOL。

| 地址 | 现有原生主名 | 新 USER primary / GAS 源标签 | 既有原生入边数 | 行为 |
|---|---|---|---:|---|
|080f1bdc|switchD_080f1bd4::switchdataD_080f1bdc|word_charlen_dispatch|1|按 byte - 9 索引的前缀计数表|
|080f1ea8|switchD_080f1bd4::caseD_25|word_charlen_skip_escaped_byte|3|跳过 % 或 @ 后的额外字节，不计数|
|080f1eac|switchD_080f1bd4::caseD_21|word_charlen_count_then_stop|14|先计当前字节，再按边界返回|
|080f1eae|switchD_080f1bd4::caseD_9|word_charlen_finish_boundary|6|以当前计数返回，边界遇在开头返回 1|
|080f1eb6|switchD_080f1bd4::caseD_2e|word_charlen_count_dot|2|计当前点号，仅在后一字节同为点号时继续|
|080f1ec0|switchD_080f1bd4::caseD_b|word_charlen_count_and_continue|160|计当前字节并推进指针|
|080f1ef4|switchD_080f1eec::switchdataD_080f1ef4|string_char_limit_dispatch|1|按 byte - 9 索引的限长扫描表|
|080f21c0|switchD_080f1eec::caseD_25|string_char_limit_skip_escaped_byte|3|跳过 % 或 @ 后的额外字节，不计数|
|080f21c4|switchD_080f1eec::caseD_2e|string_char_limit_count_dot|2|当前点号计数，后一字节同为点号时才继续推进|
|080f21ce|switchD_080f1eec::caseD_b|string_char_limit_count_and_continue|160|计当前字节并推进指针|
|080f21de|switchD_080f1eec::caseD_9|string_char_limit_stop|22|返回当前输入指针|
|080f2748|switchD_080f2734::switchdataD_080f2748|glyph_wrap_after_byte_dispatch|1|按 byte - 0x20 索引已消费单字节后的换行续读表|
|080f27c8|switchD_080f2734::caseD_20|glyph_wrap_clear_pending|11|清零栈上词组续读标志，落入下一桩|
|080f27cc|switchD_080f2734::caseD_23|glyph_wrap_test_pending|25|检查词组续读标志和下一个输入字节|

三处基址既有 ANALYSIS operand 1 primary DATA 分别来自 080f1bd2、080f1eea、080f2732。11 个桩的 computed jump 原生边分别来自所属表的 MOV PC，均为 ANALYSIS operand -1。其 primary 标志保持原样，分别是 080f1eae、080f21de、080f27c8 为 primary，其余桩为 non-primary。下表直接分支只更新 GNU 标签操作数，原生分支身份与目标均保留。

| 分支 PC | 指令 | 原目标 | GNU 新表达式 |
|---|---|---|---|
|080f1bca|B|080f1ec0|word_charlen_count_and_continue|
|080f1ee2|B|080f21ce|string_char_limit_count_and_continue|
|080f21cc|B|080f21de|string_char_limit_stop|
|080f21d6|BEQ|080f21de|string_char_limit_stop|
|080f21da|BGE|080f21de|string_char_limit_stop|
|080f25ce|B|080f27cc|glyph_wrap_test_pending|
|080f272a|BHI|080f27cc|glyph_wrap_test_pending|

前两张表含全部高位输入项 0x80..0xbb。入口以 LDRB 后无符号范围检查直接索引，这些输入均可达。第一张表的 13 项计后返回和 5 项原地结束，在第二张表汇合为 18 项均返回当前指针。第三表在 080f271e–080f2722 已前推输入游标，10 个清标志的输入是 0x20、0x21、0x22、0x29、0x2d、0x2e、0x2f、0x3a、0x3b、0x3f。清标志后落入 080f27cc。余下 22 项直接落在 080f27cc。只有栈 sp+4 非零且下一字节非 NUL 才经 080f27de 回到 080f24dc 的当前词续读点。

| 现有表项地址 | 输入 byte | ROM u32 | GNU 偶地址表达式 | Ghidra 动作 |
|---|---|---:|---|---|
|080f1bdc|09|080f1eae|word_charlen_finish_boundary|保留|
|080f1be0|0a|080f1eae|word_charlen_finish_boundary|保留|
|080f1be4|0b|080f1ec0|word_charlen_count_and_continue|保留|
|080f1be8|0c|080f1ec0|word_charlen_count_and_continue|保留|
|080f1bec|0d|080f1eae|word_charlen_finish_boundary|保留|
|080f1bf0|0e|080f1ec0|word_charlen_count_and_continue|保留|
|080f1bf4|0f|080f1ec0|word_charlen_count_and_continue|保留|
|080f1bf8|10|080f1ec0|word_charlen_count_and_continue|保留|
|080f1bfc|11|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c00|12|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c04|13|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c08|14|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c0c|15|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c10|16|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c14|17|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c18|18|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c1c|19|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c20|1a|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c24|1b|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c28|1c|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c2c|1d|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c30|1e|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c34|1f|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c38|20|080f1eae|word_charlen_finish_boundary|保留|
|080f1c3c|21|080f1eac|word_charlen_count_then_stop|保留|
|080f1c40|22|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c44|23|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c48|24|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c4c|25|080f1ea8|word_charlen_skip_escaped_byte|保留|
|080f1c50|26|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c54|27|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c58|28|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c5c|29|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c60|2a|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c64|2b|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c68|2c|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c6c|2d|080f1eae|word_charlen_finish_boundary|保留|
|080f1c70|2e|080f1eb6|word_charlen_count_dot|保留|
|080f1c74|2f|080f1eac|word_charlen_count_then_stop|保留|
|080f1c78|30|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c7c|31|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c80|32|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c84|33|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c88|34|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c8c|35|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c90|36|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c94|37|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c98|38|080f1ec0|word_charlen_count_and_continue|保留|
|080f1c9c|39|080f1ec0|word_charlen_count_and_continue|保留|
|080f1ca0|3a|080f1eac|word_charlen_count_then_stop|保留|
|080f1ca4|3b|080f1eac|word_charlen_count_then_stop|保留|
|080f1ca8|3c|080f1ec0|word_charlen_count_and_continue|保留|
|080f1cac|3d|080f1ec0|word_charlen_count_and_continue|保留|
|080f1cb0|3e|080f1ec0|word_charlen_count_and_continue|保留|
|080f1cb4|3f|080f1eac|word_charlen_count_then_stop|保留|
|080f1cb8|40|080f1ea8|word_charlen_skip_escaped_byte|保留|
|080f1cbc|41|080f1ec0|word_charlen_count_and_continue|保留|
|080f1cc0|42|080f1ec0|word_charlen_count_and_continue|保留|
|080f1cc4|43|080f1ec0|word_charlen_count_and_continue|保留|
|080f1cc8|44|080f1ec0|word_charlen_count_and_continue|保留|
|080f1ccc|45|080f1ec0|word_charlen_count_and_continue|保留|
|080f1cd0|46|080f1ec0|word_charlen_count_and_continue|保留|
|080f1cd4|47|080f1ec0|word_charlen_count_and_continue|保留|
|080f1cd8|48|080f1ec0|word_charlen_count_and_continue|保留|
|080f1cdc|49|080f1ec0|word_charlen_count_and_continue|保留|
|080f1ce0|4a|080f1ec0|word_charlen_count_and_continue|保留|
|080f1ce4|4b|080f1ec0|word_charlen_count_and_continue|保留|
|080f1ce8|4c|080f1ec0|word_charlen_count_and_continue|保留|
|080f1cec|4d|080f1ec0|word_charlen_count_and_continue|保留|
|080f1cf0|4e|080f1ec0|word_charlen_count_and_continue|保留|
|080f1cf4|4f|080f1ec0|word_charlen_count_and_continue|保留|
|080f1cf8|50|080f1ec0|word_charlen_count_and_continue|保留|
|080f1cfc|51|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d00|52|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d04|53|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d08|54|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d0c|55|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d10|56|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d14|57|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d18|58|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d1c|59|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d20|5a|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d24|5b|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d28|5c|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d2c|5d|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d30|5e|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d34|5f|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d38|60|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d3c|61|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d40|62|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d44|63|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d48|64|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d4c|65|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d50|66|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d54|67|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d58|68|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d5c|69|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d60|6a|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d64|6b|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d68|6c|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d6c|6d|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d70|6e|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d74|6f|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d78|70|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d7c|71|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d80|72|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d84|73|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d88|74|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d8c|75|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d90|76|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d94|77|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d98|78|080f1ec0|word_charlen_count_and_continue|保留|
|080f1d9c|79|080f1ec0|word_charlen_count_and_continue|保留|
|080f1da0|7a|080f1ec0|word_charlen_count_and_continue|保留|
|080f1da4|7b|080f1ec0|word_charlen_count_and_continue|保留|
|080f1da8|7c|080f1ec0|word_charlen_count_and_continue|保留|
|080f1dac|7d|080f1ec0|word_charlen_count_and_continue|保留|
|080f1db0|7e|080f1ec0|word_charlen_count_and_continue|保留|
|080f1db4|7f|080f1ec0|word_charlen_count_and_continue|保留|
|080f1db8|80|080f1ec0|word_charlen_count_and_continue|保留|
|080f1dbc|81|080f1ec0|word_charlen_count_and_continue|保留|
|080f1dc0|82|080f1ec0|word_charlen_count_and_continue|保留|
|080f1dc4|83|080f1ec0|word_charlen_count_and_continue|保留|
|080f1dc8|84|080f1ec0|word_charlen_count_and_continue|保留|
|080f1dcc|85|080f1ec0|word_charlen_count_and_continue|保留|
|080f1dd0|86|080f1ec0|word_charlen_count_and_continue|保留|
|080f1dd4|87|080f1ec0|word_charlen_count_and_continue|保留|
|080f1dd8|88|080f1ec0|word_charlen_count_and_continue|保留|
|080f1ddc|89|080f1ec0|word_charlen_count_and_continue|保留|
|080f1de0|8a|080f1ec0|word_charlen_count_and_continue|保留|
|080f1de4|8b|080f1ec0|word_charlen_count_and_continue|保留|
|080f1de8|8c|080f1ec0|word_charlen_count_and_continue|保留|
|080f1dec|8d|080f1ec0|word_charlen_count_and_continue|保留|
|080f1df0|8e|080f1ec0|word_charlen_count_and_continue|保留|
|080f1df4|8f|080f1ec0|word_charlen_count_and_continue|保留|
|080f1df8|90|080f1ec0|word_charlen_count_and_continue|保留|
|080f1dfc|91|080f1eac|word_charlen_count_then_stop|保留|
|080f1e00|92|080f1eac|word_charlen_count_then_stop|保留|
|080f1e04|93|080f1eac|word_charlen_count_then_stop|保留|
|080f1e08|94|080f1eac|word_charlen_count_then_stop|保留|
|080f1e0c|95|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e10|96|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e14|97|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e18|98|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e1c|99|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e20|9a|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e24|9b|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e28|9c|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e2c|9d|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e30|9e|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e34|9f|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e38|a0|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e3c|a1|080f1eac|word_charlen_count_then_stop|保留|
|080f1e40|a2|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e44|a3|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e48|a4|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e4c|a5|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e50|a6|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e54|a7|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e58|a8|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e5c|a9|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e60|aa|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e64|ab|080f1eac|word_charlen_count_then_stop|保留|
|080f1e68|ac|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e6c|ad|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e70|ae|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e74|af|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e78|b0|080f1eac|word_charlen_count_then_stop|保留|
|080f1e7c|b1|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e80|b2|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e84|b3|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e88|b4|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e8c|b5|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e90|b6|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e94|b7|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e98|b8|080f1ec0|word_charlen_count_and_continue|保留|
|080f1e9c|b9|080f1ec0|word_charlen_count_and_continue|保留|
|080f1ea0|ba|080f1ec0|word_charlen_count_and_continue|保留|
|080f1ea4|bb|080f1eac|word_charlen_count_then_stop|保留|
|080f1ef4|09|080f21de|string_char_limit_stop|保留|
|080f1ef8|0a|080f21de|string_char_limit_stop|保留|
|080f1efc|0b|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f00|0c|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f04|0d|080f21de|string_char_limit_stop|保留|
|080f1f08|0e|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f0c|0f|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f10|10|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f14|11|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f18|12|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f1c|13|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f20|14|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f24|15|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f28|16|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f2c|17|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f30|18|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f34|19|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f38|1a|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f3c|1b|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f40|1c|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f44|1d|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f48|1e|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f4c|1f|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f50|20|080f21de|string_char_limit_stop|保留|
|080f1f54|21|080f21de|string_char_limit_stop|保留|
|080f1f58|22|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f5c|23|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f60|24|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f64|25|080f21c0|string_char_limit_skip_escaped_byte|保留|
|080f1f68|26|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f6c|27|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f70|28|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f74|29|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f78|2a|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f7c|2b|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f80|2c|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f84|2d|080f21de|string_char_limit_stop|保留|
|080f1f88|2e|080f21c4|string_char_limit_count_dot|保留|
|080f1f8c|2f|080f21de|string_char_limit_stop|保留|
|080f1f90|30|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f94|31|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f98|32|080f21ce|string_char_limit_count_and_continue|保留|
|080f1f9c|33|080f21ce|string_char_limit_count_and_continue|保留|
|080f1fa0|34|080f21ce|string_char_limit_count_and_continue|保留|
|080f1fa4|35|080f21ce|string_char_limit_count_and_continue|保留|
|080f1fa8|36|080f21ce|string_char_limit_count_and_continue|保留|
|080f1fac|37|080f21ce|string_char_limit_count_and_continue|保留|
|080f1fb0|38|080f21ce|string_char_limit_count_and_continue|保留|
|080f1fb4|39|080f21ce|string_char_limit_count_and_continue|保留|
|080f1fb8|3a|080f21de|string_char_limit_stop|保留|
|080f1fbc|3b|080f21de|string_char_limit_stop|保留|
|080f1fc0|3c|080f21ce|string_char_limit_count_and_continue|保留|
|080f1fc4|3d|080f21ce|string_char_limit_count_and_continue|保留|
|080f1fc8|3e|080f21ce|string_char_limit_count_and_continue|保留|
|080f1fcc|3f|080f21de|string_char_limit_stop|保留|
|080f1fd0|40|080f21c0|string_char_limit_skip_escaped_byte|保留|
|080f1fd4|41|080f21ce|string_char_limit_count_and_continue|保留|
|080f1fd8|42|080f21ce|string_char_limit_count_and_continue|保留|
|080f1fdc|43|080f21ce|string_char_limit_count_and_continue|保留|
|080f1fe0|44|080f21ce|string_char_limit_count_and_continue|保留|
|080f1fe4|45|080f21ce|string_char_limit_count_and_continue|保留|
|080f1fe8|46|080f21ce|string_char_limit_count_and_continue|保留|
|080f1fec|47|080f21ce|string_char_limit_count_and_continue|保留|
|080f1ff0|48|080f21ce|string_char_limit_count_and_continue|保留|
|080f1ff4|49|080f21ce|string_char_limit_count_and_continue|保留|
|080f1ff8|4a|080f21ce|string_char_limit_count_and_continue|保留|
|080f1ffc|4b|080f21ce|string_char_limit_count_and_continue|保留|
|080f2000|4c|080f21ce|string_char_limit_count_and_continue|保留|
|080f2004|4d|080f21ce|string_char_limit_count_and_continue|保留|
|080f2008|4e|080f21ce|string_char_limit_count_and_continue|保留|
|080f200c|4f|080f21ce|string_char_limit_count_and_continue|保留|
|080f2010|50|080f21ce|string_char_limit_count_and_continue|保留|
|080f2014|51|080f21ce|string_char_limit_count_and_continue|保留|
|080f2018|52|080f21ce|string_char_limit_count_and_continue|保留|
|080f201c|53|080f21ce|string_char_limit_count_and_continue|保留|
|080f2020|54|080f21ce|string_char_limit_count_and_continue|保留|
|080f2024|55|080f21ce|string_char_limit_count_and_continue|保留|
|080f2028|56|080f21ce|string_char_limit_count_and_continue|保留|
|080f202c|57|080f21ce|string_char_limit_count_and_continue|保留|
|080f2030|58|080f21ce|string_char_limit_count_and_continue|保留|
|080f2034|59|080f21ce|string_char_limit_count_and_continue|保留|
|080f2038|5a|080f21ce|string_char_limit_count_and_continue|保留|
|080f203c|5b|080f21ce|string_char_limit_count_and_continue|保留|
|080f2040|5c|080f21ce|string_char_limit_count_and_continue|保留|
|080f2044|5d|080f21ce|string_char_limit_count_and_continue|保留|
|080f2048|5e|080f21ce|string_char_limit_count_and_continue|保留|
|080f204c|5f|080f21ce|string_char_limit_count_and_continue|保留|
|080f2050|60|080f21ce|string_char_limit_count_and_continue|保留|
|080f2054|61|080f21ce|string_char_limit_count_and_continue|保留|
|080f2058|62|080f21ce|string_char_limit_count_and_continue|保留|
|080f205c|63|080f21ce|string_char_limit_count_and_continue|保留|
|080f2060|64|080f21ce|string_char_limit_count_and_continue|保留|
|080f2064|65|080f21ce|string_char_limit_count_and_continue|保留|
|080f2068|66|080f21ce|string_char_limit_count_and_continue|保留|
|080f206c|67|080f21ce|string_char_limit_count_and_continue|保留|
|080f2070|68|080f21ce|string_char_limit_count_and_continue|保留|
|080f2074|69|080f21ce|string_char_limit_count_and_continue|保留|
|080f2078|6a|080f21ce|string_char_limit_count_and_continue|保留|
|080f207c|6b|080f21ce|string_char_limit_count_and_continue|保留|
|080f2080|6c|080f21ce|string_char_limit_count_and_continue|保留|
|080f2084|6d|080f21ce|string_char_limit_count_and_continue|保留|
|080f2088|6e|080f21ce|string_char_limit_count_and_continue|保留|
|080f208c|6f|080f21ce|string_char_limit_count_and_continue|保留|
|080f2090|70|080f21ce|string_char_limit_count_and_continue|保留|
|080f2094|71|080f21ce|string_char_limit_count_and_continue|保留|
|080f2098|72|080f21ce|string_char_limit_count_and_continue|保留|
|080f209c|73|080f21ce|string_char_limit_count_and_continue|保留|
|080f20a0|74|080f21ce|string_char_limit_count_and_continue|保留|
|080f20a4|75|080f21ce|string_char_limit_count_and_continue|保留|
|080f20a8|76|080f21ce|string_char_limit_count_and_continue|保留|
|080f20ac|77|080f21ce|string_char_limit_count_and_continue|保留|
|080f20b0|78|080f21ce|string_char_limit_count_and_continue|保留|
|080f20b4|79|080f21ce|string_char_limit_count_and_continue|保留|
|080f20b8|7a|080f21ce|string_char_limit_count_and_continue|保留|
|080f20bc|7b|080f21ce|string_char_limit_count_and_continue|保留|
|080f20c0|7c|080f21ce|string_char_limit_count_and_continue|保留|
|080f20c4|7d|080f21ce|string_char_limit_count_and_continue|保留|
|080f20c8|7e|080f21ce|string_char_limit_count_and_continue|保留|
|080f20cc|7f|080f21ce|string_char_limit_count_and_continue|保留|
|080f20d0|80|080f21ce|string_char_limit_count_and_continue|保留|
|080f20d4|81|080f21ce|string_char_limit_count_and_continue|保留|
|080f20d8|82|080f21ce|string_char_limit_count_and_continue|保留|
|080f20dc|83|080f21ce|string_char_limit_count_and_continue|保留|
|080f20e0|84|080f21ce|string_char_limit_count_and_continue|保留|
|080f20e4|85|080f21ce|string_char_limit_count_and_continue|保留|
|080f20e8|86|080f21ce|string_char_limit_count_and_continue|保留|
|080f20ec|87|080f21ce|string_char_limit_count_and_continue|保留|
|080f20f0|88|080f21ce|string_char_limit_count_and_continue|保留|
|080f20f4|89|080f21ce|string_char_limit_count_and_continue|保留|
|080f20f8|8a|080f21ce|string_char_limit_count_and_continue|保留|
|080f20fc|8b|080f21ce|string_char_limit_count_and_continue|保留|
|080f2100|8c|080f21ce|string_char_limit_count_and_continue|保留|
|080f2104|8d|080f21ce|string_char_limit_count_and_continue|保留|
|080f2108|8e|080f21ce|string_char_limit_count_and_continue|保留|
|080f210c|8f|080f21ce|string_char_limit_count_and_continue|保留|
|080f2110|90|080f21ce|string_char_limit_count_and_continue|保留|
|080f2114|91|080f21de|string_char_limit_stop|保留|
|080f2118|92|080f21de|string_char_limit_stop|保留|
|080f211c|93|080f21de|string_char_limit_stop|保留|
|080f2120|94|080f21de|string_char_limit_stop|保留|
|080f2124|95|080f21ce|string_char_limit_count_and_continue|保留|
|080f2128|96|080f21ce|string_char_limit_count_and_continue|保留|
|080f212c|97|080f21ce|string_char_limit_count_and_continue|保留|
|080f2130|98|080f21ce|string_char_limit_count_and_continue|保留|
|080f2134|99|080f21ce|string_char_limit_count_and_continue|保留|
|080f2138|9a|080f21ce|string_char_limit_count_and_continue|保留|
|080f213c|9b|080f21ce|string_char_limit_count_and_continue|保留|
|080f2140|9c|080f21ce|string_char_limit_count_and_continue|保留|
|080f2144|9d|080f21ce|string_char_limit_count_and_continue|保留|
|080f2148|9e|080f21ce|string_char_limit_count_and_continue|保留|
|080f214c|9f|080f21ce|string_char_limit_count_and_continue|保留|
|080f2150|a0|080f21ce|string_char_limit_count_and_continue|保留|
|080f2154|a1|080f21de|string_char_limit_stop|保留|
|080f2158|a2|080f21ce|string_char_limit_count_and_continue|保留|
|080f215c|a3|080f21ce|string_char_limit_count_and_continue|保留|
|080f2160|a4|080f21ce|string_char_limit_count_and_continue|保留|
|080f2164|a5|080f21ce|string_char_limit_count_and_continue|保留|
|080f2168|a6|080f21ce|string_char_limit_count_and_continue|保留|
|080f216c|a7|080f21ce|string_char_limit_count_and_continue|保留|
|080f2170|a8|080f21ce|string_char_limit_count_and_continue|保留|
|080f2174|a9|080f21ce|string_char_limit_count_and_continue|保留|
|080f2178|aa|080f21ce|string_char_limit_count_and_continue|保留|
|080f217c|ab|080f21de|string_char_limit_stop|保留|
|080f2180|ac|080f21ce|string_char_limit_count_and_continue|保留|
|080f2184|ad|080f21ce|string_char_limit_count_and_continue|保留|
|080f2188|ae|080f21ce|string_char_limit_count_and_continue|保留|
|080f218c|af|080f21ce|string_char_limit_count_and_continue|保留|
|080f2190|b0|080f21de|string_char_limit_stop|保留|
|080f2194|b1|080f21ce|string_char_limit_count_and_continue|保留|
|080f2198|b2|080f21ce|string_char_limit_count_and_continue|保留|
|080f219c|b3|080f21ce|string_char_limit_count_and_continue|保留|
|080f21a0|b4|080f21ce|string_char_limit_count_and_continue|保留|
|080f21a4|b5|080f21ce|string_char_limit_count_and_continue|保留|
|080f21a8|b6|080f21ce|string_char_limit_count_and_continue|保留|
|080f21ac|b7|080f21ce|string_char_limit_count_and_continue|保留|
|080f21b0|b8|080f21ce|string_char_limit_count_and_continue|保留|
|080f21b4|b9|080f21ce|string_char_limit_count_and_continue|保留|
|080f21b8|ba|080f21ce|string_char_limit_count_and_continue|保留|
|080f21bc|bb|080f21de|string_char_limit_stop|保留|
|080f2748|20|080f27c8|glyph_wrap_clear_pending|保留|
|080f274c|21|080f27c8|glyph_wrap_clear_pending|保留|
|080f2750|22|080f27c8|glyph_wrap_clear_pending|保留|
|080f2754|23|080f27cc|glyph_wrap_test_pending|保留|
|080f2758|24|080f27cc|glyph_wrap_test_pending|保留|
|080f275c|25|080f27cc|glyph_wrap_test_pending|保留|
|080f2760|26|080f27cc|glyph_wrap_test_pending|保留|
|080f2764|27|080f27cc|glyph_wrap_test_pending|保留|
|080f2768|28|080f27cc|glyph_wrap_test_pending|保留|
|080f276c|29|080f27c8|glyph_wrap_clear_pending|保留|
|080f2770|2a|080f27cc|glyph_wrap_test_pending|保留|
|080f2774|2b|080f27cc|glyph_wrap_test_pending|保留|
|080f2778|2c|080f27cc|glyph_wrap_test_pending|保留|
|080f277c|2d|080f27c8|glyph_wrap_clear_pending|与自动槽重叠|
|080f2780|2e|080f27c8|glyph_wrap_clear_pending|保留|
|080f2784|2f|080f27c8|glyph_wrap_clear_pending|保留|
|080f2788|30|080f27cc|glyph_wrap_test_pending|保留|
|080f278c|31|080f27cc|glyph_wrap_test_pending|保留|
|080f2790|32|080f27cc|glyph_wrap_test_pending|保留|
|080f2794|33|080f27cc|glyph_wrap_test_pending|保留|
|080f2798|34|080f27cc|glyph_wrap_test_pending|保留|
|080f279c|35|080f27cc|glyph_wrap_test_pending|保留|
|080f27a0|36|080f27cc|glyph_wrap_test_pending|保留|
|080f27a4|37|080f27cc|glyph_wrap_test_pending|保留|
|080f27a8|38|080f27cc|glyph_wrap_test_pending|保留|
|080f27ac|39|080f27cc|glyph_wrap_test_pending|保留|
|080f27b0|3a|080f27c8|glyph_wrap_clear_pending|保留|
|080f27b4|3b|080f27c8|glyph_wrap_clear_pending|保留|
|080f27b8|3c|080f27cc|glyph_wrap_test_pending|保留|
|080f27bc|3d|080f27cc|glyph_wrap_test_pending|保留|
|080f27c0|3e|080f27cc|glyph_wrap_test_pending|保留|
|080f27c4|3f|080f27c8|glyph_wrap_clear_pending|保留|

## 目标及常量

原生 02006ed0 USER_DEFINED primary gFontJpCtx ID 17930 与 173 条原有入边按基线保留。本段 23 个新增引用用 constants/ewram.inc:182 的同名定义。14 个本地表和桩用上表同址标签定义。无新增全局变量。

下表 EQ_NEW 均写 constants/card_info.inc 的字体常量组。0x000003ff 已有 FONT_JP_X_LIMIT_MASK 指 gFontJpCtx+0xa 所含的 X 限制，该处常量用于将 X、Y 及返回高度归入各自十位字段。其它同值 CARD_FRAME_TILE_INDEX_MASK、PACK_BANNER_LAST_HALFWORD_INDEX、SURVIVAL_SLIDE_COUNTER_VALUE_MASK 分别来自 tile、包图地址和状态计数。0xfffffc00 的 OAM_ATTR2_CHARNAME_CLEAR 属 OAM；本段该值清 +0xe 中的十位高度累计位。0x0000fff0 的 PACK_CARD_SAMPLE_ID_U16_MASK 属卡包抽样 ID；本段该值用来覆写字形样式低四位。0xffffc00f、0xff003fff、0x0000fff7 与 0xffff824f 无可复用的现成定义。

| EQ_NEW 名 | 值 |
|---|---:|
|FONT_JP_HEIGHT_EXTENT_CLEAR_MASK|0xfffffc00|
|FONT_JP_PACKED_COORD_MASK|0x000003ff|
|FONT_JP_CURRENT_Y_CLEAR_MASK|0xffffc00f|
|FONT_JP_LINE_START_X_CLEAR_MASK|0xff003fff|
|FONT_JP_GLYPH_STYLE_LOW_NIBBLE_CLEAR_MASK|0x0000fff0|
|FONT_JP_GLYPH_STYLE_BIT3_CLEAR_MASK|0x0000fff7|
|SJIS_FULLWIDTH_ZERO_S16|0xffff824f|

## R5 函数改名及调用随动

保存 15 个既有函数 ID、entry TMode、body 和签名约定。七处改名按本段命名台账同步现行 CSV。三处零扩展样式的包装器 opcode 序列相同，调用偏移由函数地址决定，保留三个独立原生函数。七处入口 raw / OR1 整 ROM 均零物理匹配，保留 24 条现有 direct BL。

| 地址 | 原名 | 新名 | direct BL / odd DATA | 证据 |
|---|---|---|---|---|
|080f2a44|render_jp_string_nowrap|render_jp_string_without_offset_pass|2 / 0|080f2a4c–080f2a50 传两个零。第五参数控制偏移 glyph pass，第六参数启用行高收尾检查。词级换行已在 080f240e–080f2438 执行。|
|080f2a60|render_jp_string_nowrap_with_offset|render_jp_string_with_height_check|1 / 0|080f2a64 读取调用者的栈参数，经 080f2a6e 作为第六参数传入。渲染器仅在 080f29c8 读取该值并按非零启用高度检查。|
|080f2c1c|render_text_with_u16_width_a|render_text_with_packed_glyph_style_a|14 / 0|080f2c1e–080f2c22 将 r2 低半字零扩展给字符串渲染包装器。字形路径在 080f23c6、080f2618 和 080f2908 从同一保存参数取样式位。|
|080f2c2c|render_text_with_u16_width|render_text_with_packed_glyph_style|7 / 0|080f2c2e–080f2c32 同样透传 16 位字形样式和被消费字节数。|
|080f2c3c|render_text_with_u16_width_b|render_text_with_packed_glyph_style_b|0 / 0|080f2c3e–080f2c42 的同体入口，单独保留。|
|080f2d2c|render_decimal_digits_jp_row_pair|render_decimal_digits_ascii_8x8|0 / 0|080f2d40 用 ASCII 0x30 偏移产生 digit，080f2d4c 调完整 8x8 glyph 绘制，080f2d50 退 8 像素。|
|080f2d68|pack_4bit_pairs_to_halfword|merge_low_nibble_flags_into_halfword|0 / 0|080f2d72–080f2d9c 将字节低四位 OR 折成一个 0/1。080f2d9e–080f2da6 以该位乘 15 清目的 nibble，再 OR 该位。剩余三个 byte 对应后三个 nibble，再统一回写。|

| BL PC | 旧操作数 | 新操作数 | 源码位置 |
|---|---|---|---|
|08024b7c|render_text_with_u16_width|render_text_with_packed_glyph_style|01_vija_scene_text.s:16377|
|080dbb0e|render_text_with_u16_width|render_text_with_packed_glyph_style|18_pack_card_info.s:12052|
|080dbb38|render_text_with_u16_width|render_text_with_packed_glyph_style|18_pack_card_info.s:12071|
|080dcf74|render_jp_string_nowrap_with_offset|render_jp_string_with_height_check|18_pack_card_info.s:14714|
|080dd11a|render_jp_string_nowrap|render_jp_string_without_offset_pass|18_pack_card_info.s:14926|
|080de36e|render_text_with_u16_width|render_text_with_packed_glyph_style|18_pack_card_info.s:17440|
|080de37a|render_text_with_u16_width|render_text_with_packed_glyph_style|18_pack_card_info.s:17445|
|080df49a|render_text_with_u16_width_a|render_text_with_packed_glyph_style_a|19_pack_eligibility_anim.s:158|
|080df4a6|render_text_with_u16_width_a|render_text_with_packed_glyph_style_a|19_pack_eligibility_anim.s:163|
|080df58c|render_text_with_u16_width_a|render_text_with_packed_glyph_style_a|19_pack_eligibility_anim.s:278|
|080df598|render_text_with_u16_width_a|render_text_with_packed_glyph_style_a|19_pack_eligibility_anim.s:283|
|080e1fb6|render_jp_string_nowrap|render_jp_string_without_offset_pass|19_pack_eligibility_anim.s:5724|
|080ec5c2|render_text_with_u16_width_a|render_text_with_packed_glyph_style_a|20_anim_jp_tileblit.s:6880|
|080ec60a|render_text_with_u16_width|render_text_with_packed_glyph_style|20_anim_jp_tileblit.s:6916|
|080ec712|render_text_with_u16_width_a|render_text_with_packed_glyph_style_a|20_anim_jp_tileblit.s:7050|
|080ec7fc|render_text_with_u16_width_a|render_text_with_packed_glyph_style_a|20_anim_jp_tileblit.s:7170|
|080ec8d4|render_text_with_u16_width_a|render_text_with_packed_glyph_style_a|20_anim_jp_tileblit.s:7283|
|080ec9b4|render_text_with_u16_width_a|render_text_with_packed_glyph_style_a|20_anim_jp_tileblit.s:7399|
|080eca98|render_text_with_u16_width_a|render_text_with_packed_glyph_style_a|20_anim_jp_tileblit.s:7516|
|080f9e78|render_text_with_u16_width_a|render_text_with_packed_glyph_style_a|21_font_title_scene.s:13813|
|080f9ea2|render_text_with_u16_width|render_text_with_packed_glyph_style|21_font_title_scene.s:13833|
|080fa66a|render_text_with_u16_width_a|render_text_with_packed_glyph_style_a|21_font_title_scene.s:14967|
|080fa77c|render_text_with_u16_width_a|render_text_with_packed_glyph_style_a|21_font_title_scene.s:15117|
|080fa788|render_text_with_u16_width_a|render_text_with_packed_glyph_style_a|21_font_title_scene.s:15122|

段外三处原生 plate 的旧名引用在下方给出完整替换文本。跟踪汇编随动包含本段 plate、这三处段外 plate、已列 direct BL 和同址新数据标签。历史 review/proposal 和历史 plates 台账保留。现有 doc/dev/eval/<地址>.plate.txt 在完整 plate 段有对应项时同步。现有完整段内投影文件为 080f1ed0、080f2a44、080f2a60、080f2c1c、080f2c2c、080f2c3c、080f2cd4、080f2d2c、080f2d68，段外完整同步文件为 08024a68、080f9e20、080fa638。另有六份仅 eval 文件需要按下表替换操作数 token，保留其它字句。位置对应 080dba64 第 1 行、080dced0 第 4 行、080dd070 第 2 行、080de2bc 第 3 行、080df3f0 第 2 行、080e1f00 第 4 行。

| 仅文本位置 | 旧 token | 新 token | 次数 |
|---|---|---|---:|
|doc/dev/eval/080dba64.plate.txt|render_text_with_u16_width|render_text_with_packed_glyph_style|1|
|doc/dev/eval/080dced0.plate.txt|render_jp_string_nowrap_with_offset|render_jp_string_with_height_check|1|
|doc/dev/eval/080dd070.plate.txt|render_jp_string_nowrap|render_jp_string_without_offset_pass|1|
|doc/dev/eval/080de2bc.plate.txt|render_text_with_u16_width|render_text_with_packed_glyph_style|1|
|doc/dev/eval/080df3f0.plate.txt|render_text_with_u16_width_a|render_text_with_packed_glyph_style_a|1|
|doc/dev/eval/080e1f00.plate.txt|render_jp_string_nowrap|render_jp_string_without_offset_pass|1|

## R5 ASCII plate

逐址写入 15 个段内 plate 和 3 个实际带旧名的段外原生 plate。以下 Ghidra 文本纯 ASCII。

### 080f1bbc count_word_charlen

```text
Count bytes in the next word-like prefix of the string at r0 under word_charlen_dispatch. Percent and at-sign prefixes skip the following byte without increasing the count. Selected punctuation adds one before stopping. Whitespace and hyphen finish at the current count, returning one when a boundary occurs before any byte has been counted. Count a dot before testing whether another dot follows. Return the count when the cursor reaches NUL.
```

### 080f1ed0 scan_string_to_char_limit

```text
Scan the string at r0 up to the signed count limit at r1. Return the current pointer on NUL, when the count reaches the limit, or when string_char_limit_dispatch selects a stop byte. Percent and at-sign prefixes advance by two bytes with no count increment. A dot increments the count and stops at that byte unless another dot follows. Ordinary input adds one to both the count and the pointer. This table shares the unsigned byte-minus-nine indexing of count_word_charlen.
```

### 080f21e8 render_jp_string_glyph_loop

```text
Render the string at r3 into the configured font buffer using starting X in r0 and Y in r1. Store both in the packed ten-bit current and starting coordinate fields. Use the low halfword of r2 as glyph style. Decode the input, select the glyph rendering path, and advance the cursor at gFontJpCtx+0x24. Apply word-prefix and line-head checks using the configured limits. A nonzero fifth argument permits an extra glyph pass at X+1, Y+1 when the style tests pass. A nonzero sixth argument enables the final height-limit correction. The return packs the measured extents as (height << 16) | width.
```

### 080f2a44 render_jp_string_without_offset_pass

```text
Forward the coordinates, low 16 bits of the glyph style and string to render_jp_string_glyph_loop. Pass zero for both the optional offset glyph pass and the final height check. Return the packed pixel extents.
```

### 080f2a60 render_jp_string_with_height_check

```text
Forward the coordinates, low 16 bits of the glyph style and string to render_jp_string_glyph_loop. Disable the optional offset glyph pass and forward the caller's fifth argument as the final height-check flag. Return the packed pixel extents. The overlay caller configures the output buffer and supplies a nonzero flag.
```

### 080f2a7c text_render_wrapper

```text
Pass the coordinates, low 16 bits of the glyph style and string to render_jp_string_glyph_loop. Enable the style-gated offset glyph pass and disable the extra final height check. Return the difference between the final string cursor at gFontJpCtx+0x24 and the input pointer in r3.
```

### 080f2aa8 render_string_to_line_buffer

```text
Draw single-byte characters into the configured font buffer through draw_ascii_8x8_glyph_to_buf. Start at X in r0 and Y in r1 with the low 16 bits of r2 as style and r3 as the input pointer. Handle tab and line-control bytes. Use the font context flags for horizontal wrap checks, leading-space handling and the vertical limit. Track the maximum rendered extents and return the byte offset from the original string to the current cursor.
```

### 080f2c1c render_text_with_packed_glyph_style_a

```text
Zero-extend the low 16 bits of the glyph style in r2 and forward the coordinates and string to text_render_wrapper. Return the consumed byte count. This entry is used by the Your Status page and pack text callers.
```

### 080f2c2c render_text_with_packed_glyph_style

```text
Zero-extend the low 16 bits of the glyph style in r2 and forward the coordinates and string to text_render_wrapper. Return the consumed byte count.
```

### 080f2c3c render_text_with_packed_glyph_style_b

```text
Zero-extend the low 16 bits of the glyph style in r2 and forward the coordinates and string to text_render_wrapper. Return the consumed byte count. This entry shares the body pattern of render_text_with_packed_glyph_style_a and render_text_with_packed_glyph_style.
```

### 080f2c4c render_decimal_digits_jp_signed

```text
Render the decimal value in r3 from right to left at X in r0 and Y in r1. Use the low 16 bits of r2 as style. The signed remainder is added to the Shift-JIS fullwidth-zero code and truncated to a halfword for render_glyph_jp_dual_layer. Move X left by the advance returned by the glyph renderer and repeat on the signed quotient until it is zero. Emit at least one glyph. The routine has no absolute-value or minus-sign step.
```

### 080f2c8c render_decimal_digits_jp

```text
Render the decimal value in r3 from right to left at X in r0 and Y in r1. Turn each signed remainder into a byte by adding ASCII zero and pass the low 16 bits of r2 as style to render_glyph_jp_single_layer. After drawing, move X left by 5 pixels plus bit 1 of the font flags at gFontJpCtx+8. Repeat on the signed quotient until it is zero, drawing at least one glyph.
```

### 080f2cd4 render_decimal_digits_jp_with_count

```text
Render exactly the supplied digit count from the caller's fifth argument, including leading zeros after the quotient reaches zero. A zero count draws no glyphs. Use X from r0, Y from r1, the low 16 bits of r2 as style and r3 as the initial decimal value. Draw through render_glyph_jp_single_layer and step left by 5 or 6 pixels according to the font flags.
```

### 080f2d2c render_decimal_digits_ascii_8x8

```text
Render the decimal value in r3 from right to left with draw_ascii_8x8_glyph_to_buf. Use X in r0, Y in r1 and the low 16 bits of r2 as glyph style. Add ASCII zero to each signed remainder and step X left by 8 pixels after each glyph. Emit at least one glyph and continue until the signed quotient is zero.
```

### 080f2d68 merge_low_nibble_flags_into_halfword

```text
Read four source bytes from r0 and one destination halfword from r1. For each byte, OR its low four bits into a single flag. When the flag is set, replace the corresponding destination nibble with 1. Keep that destination nibble when the flag is clear. Source byte zero controls bits 0 through 3, with later bytes controlling successively higher nibbles. Store the merged halfword and return its unsigned readback.
```

### 08024a68 render_text_with_font_type_select

```text
Select localized text with the low three bits of gSettings. Initialize a 0x16 by 2 tile buffer with setup_line_buf_pos_and_font. Build a NUL-terminated prefix of two digits and a colon on the stack. Pass it in r3 to render_text_with_packed_glyph_style with X=0, Y=2 and style=7. Draw the selected text through text_render_wrapper, then commit the line buffer to BG character VRAM.
```

### 080f9e20 render_pack_title_text_to_vram

```text
Initialize a 0x20 by 2 tile buffer with setup_line_buf_pos_and_font. Resolve the string ID 0x0fa0 (4000) + (gSettings & 7) through game_str_id_to_row and game_str_pointer_table, whose address comes from the literal at 0x080f9ec4. Add the resulting offset to game_str_ja and pass that string in r3 to render_text_with_packed_glyph_style_a with X=1, Y=1 and style=0x87. Reselect the font and draw the second text resource at X=0x50, Y=1 with style=0x15 through render_text_with_packed_glyph_style. Commit the line buffer to BG character VRAM at 0x06005a00.
```

### 080fa638 render_pack_label_text_to_vram

```text
Initialize a 0x20 by 4 tile buffer with setup_line_buf_pos_and_font. Select the font from font_jp_base_table using bit 1 of the updated gFontJpCtx flags. Pass the input string from r0 in r3 to render_text_with_packed_glyph_style_a with X=8, Y=0 and style=5. Commit the rendered line buffer to BG character VRAM at 0x06005c00.
```

## 消费者证据

| 对象 | 消费者与证据 | 置信度 |
|---|---|---|
|计数与限长扫描|asm/20_anim_jp_tileblit.s:18170–18421 和 :18608–18633 给出两张表的入口范围及返回差别。080f1ea8/080f21c0 的路径各推进两个字节，080f1eac 先加一，080f1eae 测计数为零。080f21cc 对独立点号不前推指针。080f21d8 用有符号比较进行限长。080f240e 消费计数用于词级换行。|high|
|字形后置分派|asm/20_anim_jp_tileblit.s:18921–18926 在按词循环入口把 sp+4 设为 1。:19332–19403 先推进输入，再用 32 项表决定清零或测试该标志。若 sp+4 与下一字节均非零，才续读当前词。|high|
|上下文字段和 10 位掩码|asm/20_anim_jp_tileblit.s:18661–18708 清高度累计位，按低十位写 current Y 和 line-start X。:18807–18843 在换行时复位 X 并前推 Y。080f26e8、080f28f4、080f29fc、080f2bea 写高度累计字段。080f2a22–080f2a2c 把高度和宽度放进同一个返回值。080f2b32、080f2b4a 消费独立的 X 限制字段。|high|
|字形样式低位|asm/20_anim_jp_tileblit.s:18644–18648 把低半字样式存于 r10。080f22fe–080f231c 检查 @ 后的 ASCII 数字与上下文 bit 6，080f23c4–080f23d6 以该数字字节的低四位覆写样式。080f2620–080f2644 以及 080f2910–080f2930 设 bit 3 后在 X/Y 各加一处分别调用单层和双层 glyph。三处包装器在 080f2c22/32/42 调入同一个字符串入口。|high|
|调用者控制与像素返回|第五参数的本地栈槽 sp+0x2c 只有 080f2604 和 080f28f6 两处读取，先于两种偏移 glyph 分支。第六参数 sp+0x30 只有 080f29c8 一处读取，门控 080f29d0–080f2a04 的高度收尾检查。asm/18_pack_card_info.s:14709–14714 将值 1 作为 080f2a60 的第五参数，asm/19_pack_eligibility_anim.s:5724–5725 把 080f2a44 的返回高半字作为高度。|high|
|数字字形和低 nibble 标志|080f2c5c–080f2c6e 加 sign-extended 0x824f 并截半字调用宽 glyph。080f2ca0、080f2cf2、080f2d40 都加 0x30，最后一例在 asm/20_anim_jp_tileblit.s:20174 调用既有 ASCII 8x8 绘制。080f2d78–080f2e3a 的四份 OR/BIC 合并中，任意非空低 nibble 使对应目的 nibble 写入值 1。|high|

## 验收与求助

自检覆盖 4,752 B 源指令与数据回拼、52 个槽的原值/消费者、390 项偶值/输入索引/原生边、三个分派 opcode、七个改名入口及 24 条 BL、24 个对齐与所有 ASCII EOL/plate。无未决语义。独立评审后按原生再导出与 ROM 逐字节验证验收。
