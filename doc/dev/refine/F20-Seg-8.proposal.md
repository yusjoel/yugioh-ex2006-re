# Refine Proposal: F20-Seg-8 [080f09e0..080f1bbc)

## 段测绘

按 HEAD 1924aefb、总进度和 F20 路线图 §五 核对 [0x080f09e0,0x080f1bbc)，4,572 B。既有 20 个原生函数、48 个 DEFAULT 主标签字槽、11 处双字节对齐及两处原始块共 308 B。按源码机器字节、零对齐及两原始块回拼整个地址窗，与原 ROM 逐字节一致。 [总进度](../refine-progress.md) [F20 路线图](20_anim_jp_tileblit.md)

原生只读快照位于 output/ghidra-runs/F20-Seg-8/。native-before.json SHA256 b0c8a1840c7389ed5bb6df4b335741a09a9780cdc95bcba02a54b50859cd3bb5。function-context-before.json SHA256 c344f968dc617081f7ca5604d48aed7bd20ab5e30644a45ca245ca9a8fcd4ee2。native-target-incoming.json SHA256 88438153a750a0cca2454b3eac96c8606451d970e7ad32d0215d0c778633e03e。

| 入口 | 既有函数名 | 入口汇编行 |
|---|---|---:|
|080f09e0|render_jp_string_to_bg_vram|15937|
|080f0bb4|setup_line_buf_pos_and_font|16026|
|080f0cc0|setup_line_buf_with_font_and_align|16164|
|080f0cf8|setup_line_buf_font_align_and_tile_fields|16194|
|080f0d50|setup_line_buf_font_with_align_and_slot|16249|
|080f0d8c|setup_line_buf_font_with_char_index|16281|
|080f0db4|init_line_buf_with_jp_font_flag|16303|
|080f0dcc|write_byte_to_glyph_tile_buf|16325|
|080f0e0c|render_glyph_bitmap_to_tile_buf|16367|
|080f0eec|render_four_glyphs_to_tile_buf|16509|
|080f0f70|blit_glyph_row_to_buffer|16571|
|080f1070|blit_glyph_col_to_buffer|16710|
|080f1180|blit_glyph_row_colored|16857|
|080f132c|clear_tile_buf_col_range|17087|
|080f1440|render_glyph_jp_4bpp_dual_layer|17232|
|080f1720|render_glyph_indexed_dual_layer|17610|
|080f1884|render_glyph_jp_dual_layer|17796|
|080f19a4|render_glyph_jp_single_layer|17948|
|080f1b0c|blit_glyph_columns_to_buf|18130|
|080f1b60|load_glyph_row_pair|18174|

## 数据块分类

| 区间 | 整 ROM raw / OR1 匹配 | 判定 | 证据 |
|---|---|---|---|
|[080f0a88,080f0bb4)|28 次原始物理匹配，仅指 080f0af3..080f0b1b，详见逐地址表|§5.1|无真实入口或数据读取。原生 300 B 无指令、数据、主次符号、函数归属或入边。|
|[080f0f68,080f0f70)|0|§5.1|两个 BX LR 各带 2 B 零对齐，中间原生无任何边或定义。|
|[09ccb490,09ccbe90)|3 次表首真引用、2 次内部偶合|R7|256 个直接索引字形，每项 10 个 1bpp 字节行。|
|[09ccbe90,09ccca90)|3 次表首真引用、1 次内部偶合|R7|256 个直接索引字形，每项 12 个 1bpp 字节行。|

原生裸块的 308 个地址均无指令、符号、数据或函数归属，所有入边和出边均空。独立扫描 25 个跟踪模块的现有 Thumb/ARM 直接分支、PC 相对 LDR 和 Thumb ADR，两处段内裸区、11 个对齐单元及两个字体 bank 内均无该类直接目标。长块入口 080f0a88、080f0b2c、080f0ba8 的 even/odd 原值全 ROM 为零。前两项可分别按十进制打印及逐半字 nibble 打印解释，第三项以立即数 7 开始循环递减后返回；两套数字代码仅有向外的已知除法和窄字形绘制调用。080f0b24/28 和 080f0b78/7c 为块内四个现成字面量，可在未采用的 Thumb 解码中与指令分开。上一函数 080f0a82 BX 回返，随后 080f0a84 为已知字面量，080f0bb4 是下一独立函数。短块前 080f0f66 回返，080f0f70 为下一独立入口。两块原样保留，R4 无。

对齐起址 080f0c9e, 080f0d42, 080f0dae, 080f101a, 080f112a, 080f15de, 080f174e, 080f175e, 080f1996, 080f1a1e, 080f1b5e。raw/OR1 只在 084650e9 命中 080f1a1e。源位于 asm/24_libc_runtime.s:10611 的原始素材段，地址非 32-bit 对齐，目标为现有双字节零对齐。其它对齐无 raw/OR1 命中，均维持原状。

### 长块 28 次物理扫证

| 值 | 物理来源 |
|---|---|
|080f0af3|083d9b37|
|080f0afa|083e9f7d|
|080f0aff|0817fea6, 0846ccac|
|080f0b00|0821fb06, 0833b961, 0837d1d6, 09b95187|
|080f0b01|08117aec, 08283ba2, 082e6f7a|
|080f0b02|08186d40, 08304e08|
|080f0b04|08470b5f|
|080f0b05|0849306f|
|080f0b07|081dcd1f, 081e3d29|
|080f0b09|08171c72, 08404190, 08475085|
|080f0b0c|08150572, 083db169|
|080f0b0e|0817d866, 083583c4|
|080f0b0f|09d202ca|
|080f0b10|09d91552|
|080f0b18|09d68a23|
|080f0b1b|0835639d|

24 次位于 asm/24_libc_runtime.s 既有原始素材片段，均无已知指令消费或原生边。其内 6 个对齐来源为 0846ccac、08117aec、08186d40、08304e08、08404190、083583c4，前后为紧邻的 8-bit 流值窗口，未见相邻成组指针，且均指第一流程内的指令或中间字节。其余 4 次中 09b95187 位于已命名的结果画面 tile 区，09d202ca、09d91552、09d68a23 位于 09ce822c..09db9c10 字库后段素材窗口；这 4 处非 32-bit 对齐。没有确认的代码地址引用，§5.1 两条。

## R1–R3 槽计划

按表设 USER_DEFINED primary 槽标签，维持原字槽数据类型及全部 Thumb 读槽边。REF_ADD 补 operation 0 primary USER_DEFINED DATA，REF_REUSE 保持既有目标、类型、来源及操作数。总数为 7 个 REF_REUSE、28 个 REF_ADD、8 个 EQ_NEW、5 个 EQ_REUSE。

| 槽 | 原原生主标签 | ROM u32 | 动作 | REF 目标 | GAS 值表达式 | 新槽名 | Thumb 读槽 PC | ASCII EOL |
|---|---|---:|---|---|---|---|---|---|
|080f0a34|DWORD_080f0a34|09e5f834|REF_REUSE|09e5f834|font_jp_dim_table|jp_string_draw_font_jp_dim_table_0a34|080f0a04|Existing font width table used for wide glyph advances.|
|080f0a38|DWORD_080f0a38|02006ed0|REF_ADD|02006ed0|gFontJpCtx|jp_string_draw_font_ctx_0a38|080f0a1e|Font rendering context holding the tile buffer and packed geometry.|
|080f0a3c|DWORD_080f0a3c|09e5f83c|REF_ADD|09e5f83c|font_jp_narrow_width_table|jp_string_draw_font_jp_narrow_width_table_0a3c|080f0a28|Width pair 5 and 6 at font_jp_dim_table plus 8.|
|080f0a84|DWORD_080f0a84|02006ed0|REF_ADD|02006ed0|gFontJpCtx|jp_string_draw_font_ctx_0a84|080f0a5e|Font rendering context holding the tile buffer and packed geometry.|
|080f0ca0|DAT_080f0ca0|02006ed0|REF_ADD|02006ed0|gFontJpCtx|line_setup_font_ctx_0ca0|080f0bba,080f0c64|Font rendering context holding the tile buffer and packed geometry.|
|080f0ca4|DAT_080f0ca4|fffffc03|EQ_NEW|-|FONT_JP_BUF_WIDTH_CLEAR_MASK|line_setup_font_jp_buf_width_clear_mask_0ca4|080f0bc4|Clear line-buffer width bits 2 through 9 at gFontJpCtx plus 8.|
|080f0ca8|DAT_080f0ca8|fffc03ff|EQ_NEW|-|FONT_JP_BUF_HEIGHT_CLEAR_MASK|line_setup_font_jp_buf_height_clear_mask_0ca8|080f0bda|Clear line-buffer height bits 10 through 17 at gFontJpCtx plus 8.|
|080f0cac|DAT_080f0cac|000003ff|EQ_REUSE|-|FONT_JP_X_LIMIT_MASK|line_setup_font_jp_x_limit_mask_0cac|080f0c0c|Keep the ten-bit horizontal position or limit stored in the packed font bounds.|
|080f0cb0|DAT_080f0cb0|fffff003|EQ_REUSE|-|FONT_JP_X_LIMIT_CLEAR_MASK|line_setup_font_jp_x_limit_clear_mask_0cb0|080f0c14|Clear the ten horizontal limit bits in the font halfword at offset 0xA.|
|080f0cb4|DAT_080f0cb4|02000000|REF_ADD|02000000|EWRAM_BASE|line_setup_ewram_base_0cb4|080f0c66|EWRAM base used to locate the language settings byte.|
|080f0cb8|DAT_080f0cb8|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|line_setup_settings_offset_0cb8|080f0c68|Offset of the settings byte from EWRAM_BASE.|
|080f0cbc|PTR_font_jp_base_table_080f0cbc|09e5f854|REF_REUSE|09e5f854|font_jp_base_table|line_setup_font_jp_base_table_0cbc|080f0c82|Eight glyph raster bases used by line-buffer setup.|
|080f0cf4|DAT_080f0cf4|02006ed0|REF_ADD|02006ed0|gFontJpCtx|line_setup_mode_font_ctx_0cf4|080f0cca|Font rendering context holding the tile buffer and packed geometry.|
|080f0d44|DAT_080f0d44|02006ed0|REF_ADD|02006ed0|gFontJpCtx|line_setup_tiles_font_ctx_0d44|080f0d06|Font rendering context holding the tile buffer and packed geometry.|
|080f0d48|DAT_080f0d48|000003ff|EQ_REUSE|-|FONT_JP_X_LIMIT_MASK|line_setup_tiles_font_jp_x_limit_mask_0d48|080f0d08|Keep the ten-bit horizontal position or limit stored in the packed font bounds.|
|080f0d4c|DAT_080f0d4c|fffff003|EQ_REUSE|-|FONT_JP_X_LIMIT_CLEAR_MASK|line_setup_tiles_font_jp_x_limit_clear_mask_0d4c|080f0d10|Clear the ten horizontal limit bits in the font halfword at offset 0xA.|
|080f0d88|DAT_080f0d88|02006ed0|REF_ADD|02006ed0|gFontJpCtx|line_setup_mode_slot_font_ctx_0d88|080f0d5a|Font rendering context holding the tile buffer and packed geometry.|
|080f0db0|DAT_080f0db0|02006ed0|REF_ADD|02006ed0|gFontJpCtx|line_setup_tile_slot_font_ctx_0db0|080f0d94|Font rendering context holding the tile buffer and packed geometry.|
|080f0dc8|DAT_080f0dc8|02006ed0|REF_ADD|02006ed0|gFontJpCtx|line_setup_jp_flag_font_ctx_0dc8|080f0dba|Font rendering context holding the tile buffer and packed geometry.|
|080f0e08|DAT_080f0e08|02006ed0|REF_ADD|02006ed0|gFontJpCtx|glyph_pixel_write_font_ctx_0e08|080f0dd2|Font rendering context holding the tile buffer and packed geometry.|
|080f0ee8|DAT_080f0ee8|02006ed0|REF_ADD|02006ed0|gFontJpCtx|tile_bitmap_blit_font_ctx_0ee8|080f0e80,080f0e9a|Font rendering context holding the tile buffer and packed geometry.|
|080f101c|DAT_080f101c|02006ed0|REF_ADD|02006ed0|gFontJpCtx|glyph_row_blit_font_ctx_101c|080f0f98,080f0fc4,080f0fd6|Font rendering context holding the tile buffer and packed geometry.|
|080f112c|DAT_080f112c|02006ed0|REF_ADD|02006ed0|gFontJpCtx|expanded_glyph_row_font_ctx_112c|080f10a8,080f10d6,080f10e6|Font rendering context holding the tile buffer and packed geometry.|
|080f1290|DAT_080f1290|02006ed0|REF_ADD|02006ed0|gFontJpCtx|glyph_row_color_blit_font_ctx_1290|080f11a4|Font rendering context holding the tile buffer and packed geometry.|
|080f13d8|DAT_080f13d8|02006ed0|REF_ADD|02006ed0|gFontJpCtx|glyph_col_clear_font_ctx_13d8|080f133a,080f139a|Font rendering context holding the tile buffer and packed geometry.|
|080f143c|DAT_080f143c|02006ed0|REF_ADD|02006ed0|gFontJpCtx|glyph_col_clear_font_ctx_143c|080f13fc|Font rendering context holding the tile buffer and packed geometry.|
|080f15e0|DAT_080f15e0|02006ed0|REF_ADD|02006ed0|gFontJpCtx|jp_glyph_4bpp_font_ctx_15e0|080f145e,080f152e|Font rendering context holding the tile buffer and packed geometry.|
|080f15e4|PTR_font_jp_charset_table_080f15e4|09e5f864|REF_REUSE|09e5f864|font_jp_charset_table|jp_glyph_4bpp_font_jp_charset_table_15e4|080f1468|Existing base pointer for the four unpacked Japanese glyph bitmap banks.|
|080f15e8|PTR_font_jp_stride_table_080f15e8|09e5f874|REF_REUSE|09e5f874|font_jp_stride_table|jp_glyph_4bpp_font_jp_stride_table_15e8|080f1470|Existing per-glyph byte strides of the four unpacked Japanese bitmap banks.|
|080f15ec|DAT_080f15ec|77777777|EQ_NEW|-|FONT_4BPP_PIXEL_CARRY_BIAS|jp_glyph_4bpp_font_4bpp_pixel_carry_bias_15ec|080f14b6,080f155a,080f1566,080f158c,080f15b2|Per-pixel value 7 used to produce a nibble high-bit carry from a set pixel.|
|080f15f0|DAT_080f15f0|88888888|EQ_NEW|-|FONT_4BPP_PIXEL_HIGH_BITS_MASK|jp_glyph_4bpp_font_4bpp_pixel_high_bits_mask_15f0|080f1560,080f1592,080f15b8|Select the high bit of each 4bpp pixel lane for the coverage calculation.|
|080f1714|DAT_080f1714|77777777|EQ_NEW|-|FONT_4BPP_PIXEL_CARRY_BIAS|jp_glyph_4bpp_font_4bpp_pixel_carry_bias_1714|080f1608,080f16aa,080f16b6,080f16da|Per-pixel value 7 used to produce a nibble high-bit carry from a set pixel.|
|080f1718|DAT_080f1718|02006ed0|REF_ADD|02006ed0|gFontJpCtx|jp_glyph_4bpp_font_ctx_1718|080f167e|Font rendering context holding the tile buffer and packed geometry.|
|080f171c|DAT_080f171c|88888888|EQ_NEW|-|FONT_4BPP_PIXEL_HIGH_BITS_MASK|jp_glyph_4bpp_font_4bpp_pixel_high_bits_mask_171c|080f16b0,080f16e0|Select the high bit of each 4bpp pixel lane for the coverage calculation.|
|080f1750|DAT_080f1750|02006ed0|REF_ADD|02006ed0|gFontJpCtx|indexed_glyph_dual_font_ctx_1750|080f1738|Font rendering context holding the tile buffer and packed geometry.|
|080f1760|DAT_080f1760|09ccb490|REF_ADD|09ccb490|font_jp_indexed_glyph_rows_10|indexed_glyph_dual_font_jp_indexed_glyph_rows_10_1760|080f175a|Start of the 256 indexed glyphs with ten 1bpp rows per glyph.|
|080f1874|DAT_080f1874|09ccbe90|REF_ADD|09ccbe90|font_jp_indexed_glyph_rows_12|indexed_glyph_dual_font_jp_indexed_glyph_rows_12_1874|080f176a|Start of the 256 indexed glyphs with twelve 1bpp rows per glyph.|
|080f1878|DAT_080f1878|02006ed0|REF_ADD|02006ed0|gFontJpCtx|indexed_glyph_dual_font_ctx_1878|080f1774,080f17e6|Font rendering context holding the tile buffer and packed geometry.|
|080f187c|DAT_080f187c|88888888|EQ_NEW|-|FONT_4BPP_PIXEL_HIGH_BITS_MASK|indexed_glyph_dual_font_4bpp_pixel_high_bits_mask_187c|080f178a|Select the high bit of each 4bpp pixel lane for the coverage calculation.|
|080f1880|DAT_080f1880|77777777|EQ_NEW|-|FONT_4BPP_PIXEL_CARRY_BIAS|indexed_glyph_dual_font_4bpp_pixel_carry_bias_1880|080f1792,080f17d6,080f1814,080f183c|Per-pixel value 7 used to produce a nibble high-bit carry from a set pixel.|
|080f1998|DAT_080f1998|02006ed0|REF_ADD|02006ed0|gFontJpCtx|jp_glyph_8bpp_font_ctx_1998|080f18ac,080f1904,080f1916,080f193e,080f1950|Font rendering context holding the tile buffer and packed geometry.|
|080f199c|PTR_font_jp_charset_table_080f199c|09e5f864|REF_REUSE|09e5f864|font_jp_charset_table|jp_glyph_8bpp_font_jp_charset_table_199c|080f18ce|Existing base pointer for the four unpacked Japanese glyph bitmap banks.|
|080f19a0|PTR_font_jp_stride_table_080f19a0|09e5f874|REF_REUSE|09e5f874|font_jp_stride_table|jp_glyph_8bpp_font_jp_stride_table_19a0|080f18d8|Existing per-glyph byte strides of the four unpacked Japanese bitmap banks.|
|080f1a0c|DAT_080f1a0c|09e5f844|REF_ADD|09e5f844|font_jp_glyph_height_table|indexed_glyph_single_font_jp_glyph_height_table_1a0c|080f19ba|Existing glyph raster height lookup bank.|
|080f1a10|DAT_080f1a10|02006ed0|REF_ADD|02006ed0|gFontJpCtx|indexed_glyph_single_font_ctx_1a10|080f19bc|Font rendering context holding the tile buffer and packed geometry.|
|080f1a20|DAT_080f1a20|09ccb490|REF_ADD|09ccb490|font_jp_indexed_glyph_rows_10|indexed_glyph_single_font_jp_indexed_glyph_rows_10_1a20|080f1a1a|Start of the 256 indexed glyphs with ten 1bpp rows per glyph.|
|080f1aa8|DAT_080f1aa8|09ccbe90|REF_ADD|09ccbe90|font_jp_indexed_glyph_rows_12|indexed_glyph_single_font_jp_indexed_glyph_rows_12_1aa8|080f1a2a|Start of the 256 indexed glyphs with twelve 1bpp rows per glyph.|
|080f1bb8|PTR_font_ascii_8x8_080f1bb8|09ccca90|REF_REUSE|09ccca90|font_ascii_8x8|glyph_ascii_8x8_font_ascii_8x8_1bb8|080f1b74|Existing 8-byte ASCII core font glyph table.|

## 目标及常量

| REF 地址 | 既有主符号 | 计划主符号 | 既有原生入边数量 |
|---|---|---|---:|
|02000000|EWRAM_BASE|EWRAM_BASE|302|
|02006ed0|gFontJpCtx|gFontJpCtx|152|
|09ccb490|DWORD_09ccb490|font_jp_indexed_glyph_rows_10|1|
|09ccbe90|DWORD_09ccbe90|font_jp_indexed_glyph_rows_12|2|
|09ccca90|font_ascii_8x8|font_ascii_8x8|2|
|09e5f834|font_jp_dim_table|font_jp_dim_table|2|
|09e5f83c|-|font_jp_narrow_width_table|0|
|09e5f844|font_jp_glyph_height_table|font_jp_glyph_height_table|2|
|09e5f854|font_jp_base_table|font_jp_base_table|262|
|09e5f864|font_jp_charset_table|font_jp_charset_table|4|
|09e5f874|font_jp_stride_table|font_jp_stride_table|4|

三处新增 USER_DEFINED 目标为两份 R7 字形 payload 及 09e5f83c。后者指 font_jp_dim_table+8 的两个 u32 宽度 5、6，GNU 用 constants/rom_data.inc 中新绝对同址别名 font_jp_narrow_width_table=0x09e5f83c，不修改生成的 dims 表。保持原生所有已有数据和指令入边。既有 USER 目标不改名，包括 09e5f844 的 height view 及 09e5f864 的四个 unpacked 字形地址 view。

| EQ_NEW 名 | 值 |
|---|---:|
|FONT_4BPP_PIXEL_CARRY_BIAS|0x77777777|
|FONT_4BPP_PIXEL_HIGH_BITS_MASK|0x88888888|
|FONT_JP_BUF_HEIGHT_CLEAR_MASK|0xfffc03ff|
|FONT_JP_BUF_WIDTH_CLEAR_MASK|0xfffffc03|

四个新 EQ 放入 constants/card_info.inc 的本段小节。0xFFFFFC03 与 0xFFFC03FF 与现有 blend 步进或菜单行选择掩码值相同，gFontJpCtx 的不同数据字段由本段新名表达。复用 constants/card_info.inc:2439–2440 的 FONT_JP_X_LIMIT_MASK / CLEAR_MASK 和 constants/name_input.inc:18 的 GSETTINGS_OFFSET。

## R7 字体 bank 切割

### asm/rom.s:822，旧 0x1CCB490 长 0x1600

```asm
font_jp_indexed_glyph_rows_10:
    .incbin "roms/2343.gba", 0x1CCB490, 0xA00
font_jp_indexed_glyph_rows_12:
    .incbin "roms/2343.gba", 0x1CCBE90, 0xC00
```

首 bank [09ccb490,09ccbe90) = 256 × 10 B，次 bank [09ccbe90,09ccca90) = 256 × 12 B。下一 8×8 ASCII font 仍起 09ccca90，两个 bank 前后无余量。按各跨度回拼等同原 0x1600 B。字形源码用具名原始负载保留当前资产布局，现有导出器及生成文件无修改计划。080f1730–1732 和 080f19b4–19b6 均截取低 8 位，080f1754–175a 和 080f1a14–1a1a 使用乘 10，080f1764–176a 和 080f1a24–1a2a 使用乘 12。080f179c 按 byte 读一条 1bpp 行，080f1a3e 取两个相邻 byte 再分开写。本段四个字槽值及产生的指令消费者见表。

| bank 起址 | 有效 ROM 入指针槽 | 区间内物理偶合 |
|---|---|---|
|09ccb490|080f1760、080f1a20、09e5f85c|09f03c2f → 09ccb723、086c48ab → 09ccb872|
|09ccbe90|080f1874、080f1aa8、09e5f860|09f9dc57 → 09ccc6d2|

三个内部偶合的源均 mod4=3，前后为素材字节。09e5f85c/09e5f860 是既有生成表 font_jp_base_table 的第 2、3 索引，源 .word 数值保持。两 bank 的原生入边库存只录得 080f1a3e 至首 bank 和 080f1a3e/080f179c 至次 bank 的 ANALYSIS DATA，既有两个表字的原生 DATA 边为空，保留原生表元素状态。仅本段四个字槽增 REF_ADD，R7 外部已有数据保持，仅新增主标签。

R8 只读 raster 对照在 ignored executor-raster-samples.txt。两 bank 的 0x20 都为空，0x31、0x41、0x67 分别呈现 1、A、g，且 10 行与 12 行版本可分辨。样本验证已证的 ASCII 子集与像素读法，无须猜测其余 code point。


同步 asm/rom.s 的字体源注释。821 行替换为下面第一行，日文字库顺序说明中旧 tail gap 用下面第二行更新，ASCII 8×8 区接下来的旧 FUN_080f1b60 加载器说明用下面第三行更新。现有文本说明和工具链接保持。

```asm
@ 索引单字节字形（1bpp）：256 × 10 行，再接 256 × 12 行。每行 1 字节。
@ ROM 顺序：main_small + outline_small（紧邻配对）→ gap1 → main_large + outline_large → 两个 indexed 1bpp 字形 bank
@ 加载函数 draw_ascii_8x8_glyph_to_buf @ 0x080f1b60；详见 doc/dev/p2-font-location-findings.md
```

## R5 函数改名及调用随动

保存 20 个既有 Function ID、入口状态、body 和 ABI。四个入口按下表原生改名并按地址同步现行 CSV。

| 地址 | 原名 | 新名 | direct BL / odd DATA | 证据 |
|---|---|---|---|---|
|080f0eec|render_four_glyphs_to_tile_buf|render_16x16_bitmap_to_tile_buf|0 / 0|四个连续源 tile 写一个 16×16 位图的四象限，偏移为 (0,0)、(8,0)、(0,8)、(8,8)|
|080f1070|blit_glyph_col_to_buffer|blit_expanded_glyph_row_to_buffer|6 / 0|同一像素行对输入作 mask OR 左移1/2，x 偏左1后横向渲染扩张|
|080f1b0c|blit_glyph_columns_to_buf|blit_8x8_glyph_rows_to_buf|20 / 0|四组半字拆成八个 row masks，固定 x 并递增 y|
|080f1b60|load_glyph_row_pair|draw_ascii_8x8_glyph_to_buf|2 / 0|按 ASCII 编码索引 8 B 字形，在四次循环内画完整八行|

| BL PC | 旧操作数 | 新操作数 | 源码位置 |
|---|---|---|---|
|0801d720|blit_glyph_columns_to_buf|blit_8x8_glyph_rows_to_buf|01_vija_scene_text.s:1571|
|0801d72e|blit_glyph_columns_to_buf|blit_8x8_glyph_rows_to_buf|01_vija_scene_text.s:1577|
|0801d73c|blit_glyph_columns_to_buf|blit_8x8_glyph_rows_to_buf|01_vija_scene_text.s:1583|
|0801d74a|blit_glyph_columns_to_buf|blit_8x8_glyph_rows_to_buf|01_vija_scene_text.s:1589|
|0801d772|blit_glyph_columns_to_buf|blit_8x8_glyph_rows_to_buf|01_vija_scene_text.s:1609|
|0801d7ac|blit_glyph_columns_to_buf|blit_8x8_glyph_rows_to_buf|01_vija_scene_text.s:1638|
|0801d83e|blit_glyph_columns_to_buf|blit_8x8_glyph_rows_to_buf|01_vija_scene_text.s:1715|
|0801d84c|blit_glyph_columns_to_buf|blit_8x8_glyph_rows_to_buf|01_vija_scene_text.s:1721|
|0801d85a|blit_glyph_columns_to_buf|blit_8x8_glyph_rows_to_buf|01_vija_scene_text.s:1727|
|0801d868|blit_glyph_columns_to_buf|blit_8x8_glyph_rows_to_buf|01_vija_scene_text.s:1733|
|0801d8ba|blit_glyph_columns_to_buf|blit_8x8_glyph_rows_to_buf|01_vija_scene_text.s:1775|
|0801d916|blit_glyph_columns_to_buf|blit_8x8_glyph_rows_to_buf|01_vija_scene_text.s:1823|
|080df0dc|blit_glyph_columns_to_buf|blit_8x8_glyph_rows_to_buf|18_pack_card_info.s:19186|
|080df0ea|blit_glyph_columns_to_buf|blit_8x8_glyph_rows_to_buf|18_pack_card_info.s:19192|
|080df0f8|blit_glyph_columns_to_buf|blit_8x8_glyph_rows_to_buf|18_pack_card_info.s:19198|
|080df106|blit_glyph_columns_to_buf|blit_8x8_glyph_rows_to_buf|18_pack_card_info.s:19204|
|080df172|blit_glyph_columns_to_buf|blit_8x8_glyph_rows_to_buf|18_pack_card_info.s:19259|
|080df1a8|blit_glyph_columns_to_buf|blit_8x8_glyph_rows_to_buf|18_pack_card_info.s:19286|
|080df226|blit_glyph_columns_to_buf|blit_8x8_glyph_rows_to_buf|18_pack_card_info.s:19351|
|080df282|blit_glyph_columns_to_buf|blit_8x8_glyph_rows_to_buf|18_pack_card_info.s:19399|
|080f1a5c|blit_glyph_col_to_buffer|blit_expanded_glyph_row_to_buffer|20_anim_jp_tileblit.s:18045|
|080f1a68|blit_glyph_col_to_buffer|blit_expanded_glyph_row_to_buffer|20_anim_jp_tileblit.s:18050|
|080f1a76|blit_glyph_col_to_buffer|blit_expanded_glyph_row_to_buffer|20_anim_jp_tileblit.s:18056|
|080f1a86|blit_glyph_col_to_buffer|blit_expanded_glyph_row_to_buffer|20_anim_jp_tileblit.s:18063|
|080f1a92|blit_glyph_col_to_buffer|blit_expanded_glyph_row_to_buffer|20_anim_jp_tileblit.s:18068|
|080f1aa0|blit_glyph_col_to_buffer|blit_expanded_glyph_row_to_buffer|20_anim_jp_tileblit.s:18074|
|080f2bb8|load_glyph_row_pair|draw_ascii_8x8_glyph_to_buf|20_anim_jp_tileblit.s:19979|
|080f2d4c|load_glyph_row_pair|draw_ascii_8x8_glyph_to_buf|20_anim_jp_tileblit.s:20237|

四个更名入口的 even 地址及 THUMB OR1 值整 ROM 无物理指针命中。既有直连边按表保留。段外仅同步列出的 BL 表达式及下列三个包含旧名的 plate。

## R5 ASCII plate

20 处段内及三处段外必要说明。已存在的 doc/dev/eval/<地址>.plate.txt 同步相同 ASCII 文本。历史 proposal/review 保留旧名。

### 0801d70c render_atk_def_digits_to_buf

```text
Render ATK and DEF labels and values into the font buffer. Take ATK in r0 and DEF in r1. Draw the fixed 8x8 label masks with blit_8x8_glyph_rows_to_buf and extract decimal digits using division and remainder by ten. Draw the selected digit glyph rows at the existing ATK and DEF columns.
```

### 0801d830 render_card_level_text_to_buf

```text
Render the fixed ATK and DEF caption glyphs and the custom stat strings for row index r0. Read the two eight-byte text fields from level_signature_table. Map question mark, X and decimal digits to glyph bitmaps, then draw each bitmap with blit_8x8_glyph_rows_to_buf at the corresponding ATK or DEF position.
```

### 080f09e0 render_jp_string_to_bg_vram

```text
Draw the string in r3 into BG character tiles. r0 is the base tile index, the low halfword of r1 holds the pixel coordinates, and r2 is the ink color. Single-byte input uses draw_narrow_jp_glyph_to_bg_tiles and advances by 5 or 6 pixels. Double-byte input resolves a glyph index and uses draw_wide_jp_glyph_to_bg_tiles, then advances by 10 or 12 pixels.
```

### 080f0bb4 setup_line_buf_pos_and_font

```text
Set the line-buffer width and height from r0 and r1 in gFontJpCtx. Reset the packed bounds and rendering flags. If the tile-buffer pointer is set and height is positive, clear height rows of width times 64 bytes. Read the language from gSettings and select the active glyph raster pointer using the context flags and font_jp_base_table.
```

### 080f0cc0 setup_line_buf_with_font_and_align

```text
Initialize the line buffer with width r0 and height r1. Copy r2 bit 0 into context byte 0x15 bit 0 and copy the low five bits of r3 into context byte 0x14 bits 2 through 6.
```

### 080f0cf8 setup_line_buf_font_align_and_tile_fields

```text
Initialize the font buffer with width r0 and height r1 using fixed mode arguments 1 and 2. Set the ten-bit horizontal limit from r2 in the packed halfword at context+0xA. Set the high nibble of context+0xB from r3 bits 0 through 3 and the low six bits of context+0xC from r3 bits 4 through 9.
```

### 080f0d50 setup_line_buf_font_with_align_and_slot

```text
Initialize the font buffer with width r0 and height r1. Set context byte 0x15 bit 0 and replace its bit 1 with r2 bit 0. Put the low five bits of r3 into context byte 0x14 bits 2 through 6.
```

### 080f0d8c setup_line_buf_font_with_char_index

```text
Run setup_line_buf_font_align_and_tile_fields with r0 through r3. Replace context byte 0x14 bits 2 through 6 with the low five bits of the fifth argument.
```

### 080f0db4 init_line_buf_with_jp_font_flag

```text
Initialize the line buffer with width and height in r0 and r1, then set the rendering flag at gFontJpCtx+0x14 bit 7.
```

### 080f0dcc write_byte_to_glyph_tile_buf

```text
Write palette index r2 as one byte at pixel x=r0, y=r1 in the 8bpp tile buffer. Use an 8-by-8 pixel grid, 64 bytes per tile and the context's tile pitch. The intra-tile byte offset is (y&7)*8+(x&7).
```

### 080f0e0c render_glyph_bitmap_to_tile_buf

```text
Draw one 8x8 4bpp tile into the context's 8bpp tile buffer. r0 packs x and y as low and high halfwords, r1 supplies the palette bank, r2 points to the 32-byte bitmap and r3 to the palette data. Copy the 32-byte palette to its bank and expand each nonzero source nibble to a byte index, leaving transparent source pixels untouched.
```

### 080f0eec render_four_glyphs_to_tile_buf

```text
Draw a 16x16 4bpp bitmap by rendering four 32-byte source tiles at x/y offsets (0,0), (8,0), (0,8) and (8,8). Use packed coordinates r0 and palette information r1 and r3 for all four calls to render_glyph_bitmap_to_tile_buf. The destination is the configured 8bpp tile buffer.
```

### 080f0f70 blit_glyph_row_to_buffer

```text
Draw one byte of glyph row bits from r0 at horizontal position r1 and row r2. Read the pixel format and destination pitch from gFontJpCtx. Use the ink index from r3 when writing the selected pixels.
```

### 080f1070 blit_glyph_col_to_buffer

```text
Blit the expanded form of a glyph row. OR the input mask in r0 with copies shifted by one and two bits, and begin drawing one pixel to the left of r1 to center the wider row. Use r2 as y and r3 as the ink selector. The font context controls the destination format and pitch.
```

### 080f1180 blit_glyph_row_colored

```text
Draw a colored 1bpp row mask from r0 at the position specified in r1 and r2. Split the low byte of r3 into two color nibbles. Use the font context's format flag and tile pitch to select the pixel write path.
```

### 080f132c clear_tile_buf_col_range

```text
Clear the 4bpp pixel lanes of a glyph-sized rectangle beginning at r0 and r1. Use the 10- or 12-pixel font mode from gFontJpCtx and select the mask geometry by whether the rectangle extends into a third horizontal tile. Keep neighboring pixels.
```

### 080f1440 render_glyph_jp_4bpp_dual_layer

```text
Render a Japanese glyph into the context's 4bpp tile buffer. Convert the character code to a glyph index and use font_jp_charset_table and font_jp_stride_table to select the unpacked bitmap. Pack the pixels as 4bpp nibbles, build per-pixel coverage and update the affected horizontal tile row words without clearing unrelated pixels.
```

### 080f1720 render_glyph_indexed_dual_layer

```text
Draw an indexed 1bpp glyph into packed 4bpp tile rows. Use the low byte of r0 as the glyph index. Select the ten-row or twelve-row indexed bank using context flag bit 1. Expand one source byte per raster row and update the horizontal tile row words using the ink selector and pixel coverage.
```

### 080f1884 render_glyph_jp_dual_layer

```text
Draw the Japanese glyph for the character code in r0 into the context's 8bpp tile buffer. Select the unpacked font bank with the context size flag and style bit 7 from r3, and use its per-glyph stride. Use r1 and r2 as the pixel origin, adjusting the origin for the larger style. Copy nonzero bitmap pixels to the tiled byte buffer.
```

### 080f19a4 render_glyph_jp_single_layer

```text
Draw a glyph indexed by the low byte of r0 from the ten-row or twelve-row 1bpp bank. r1 and r2 give the destination position, and packed r3 controls the ink and drawing style. Read two raster rows per halfword and use the common row blitters, including their expanded form when required by the style flags.
```

### 080f1b0c blit_glyph_columns_to_buf

```text
Draw the eight 1bpp bitmap rows at r0 into the font buffer. Read four little-endian halfwords and send both bytes of each halfword to blit_glyph_row_to_buffer. Keep x at r1 and advance y from r2 once per row. The low byte of r3 supplies the ink selector.
```

### 080f1b60 load_glyph_row_pair

```text
Draw one full 8x8 glyph from font_ascii_8x8, indexed by the low byte of r0. Read eight source row bytes as four halfwords. For each row call blit_glyph_row_to_buffer at x=r1 and successive y positions from r2, using the ink selector in the low byte of r3.
```

### 080f2d2c render_decimal_digits_jp_row_pair

```text
Render a decimal integer right to left using the fixed 8x8 ASCII font. Extract a digit by remainder modulo 10, add 0x30 and call draw_ascii_8x8_glyph_to_buf to draw all eight rows. Move left by eight pixels and divide the value by ten for the next digit. Continue until the quotient is zero.
```

## 消费者证据

| 事项 | 可复核 PC 与原始数据 | 置信度 |
|---|---|---|
|原始块边界|080f0a82/080f0f66 均已 BX 返回。全真实控制流中无向两裸区的 branch、literal 或 ADR。原生 308 地址没有入口和 body。28 个物理窗已列，均落第一疑似程序的中间地址。|high|
|字宽、字高和源 bank|080f0a28–080f0a2c 读取窄字宽度 5/6，080f0a68–080f0a6c 读取宽字宽度 10/12。080f19ba–080f19ca 查独立 glyph height 表。080f1754–080f176a 与 080f1a14–080f1a2a 读 10/12 B stride bank，080f179c/080f1a3e 解包位行。|high|
|初始化与尺寸|080f0bc4–080f0bcc 和 080f0bda–080f0be0 写 buffer width/height。080f0c58 清 height×width×64 B。080f0c82–080f0c96 从字体表选择 active raster。080f0d10/080f0d18 及 080f0c14/080f0c1c 操作同址水平限制字段。|high|
|8bpp 输入转换|080f0e44–080f0e46 拷贝 BG 调色板，080f0e72–080f0eb6 提取非零 4bpp nibble 后逐像素 STRB 写 8bpp tile，tile 间距 64 B。080f0f14/2c/42/56 遍历四源 tile 和四个 8 像素象限。|high|
|扩展 1bpp 行|080f1084 递减 x，080f109a–080f10a6 OR 三个位移的同一 row mask，后续按同一 y 展开。080f1a5c–080f1aa0 为现有六条直接调用。|high|
|完整 8×8 glyph|080f1b22–080f1b4e 与 080f1b7c–080f1baa 均把四次 halfword 读取拆成八字节，逐次增加 y。后一入口 080f1b74 先将 ASCII code 乘 8 加 font_ascii_8x8。|high|

## 验收与求助

保持两处原始块及对齐。独立评审核对 48 槽及四个更名与既有调用。两字体具名切割按 0x1600 B 回拼。新原生 EOL / plate 均使用 ASCII。落地后重导、构建并验证整 ROM 逐字节。无未决语义。
