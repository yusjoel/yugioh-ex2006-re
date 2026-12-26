@ constants/card_list.inc — 卡表场景 (asm/22_cardlist_scene.s) 常量；F22-Seg-1 起维护。

.equ CARD_LIST_BG0CNT,                  0x00001c0a  @ BG0CNT: priority 2, char block 2, screen block 28
.equ CARD_LIST_BG1CNT,                  0x00001d09  @ BG1CNT: priority 1, char block 2, screen block 29
.equ CARD_LIST_BG2CNT,                  0x00001e83  @ BG2CNT: priority 3, char block 0, 256 colors, screen block 30
.equ CARD_LIST_BG3CNT,                  0x00001f0b  @ BG3CNT: priority 3, char block 2, screen block 31
.equ CARD_LIST_BG2HOFS_INIT,            0x0000fffc  @ BG2HOFS = -4
.equ CARD_LIST_BG2VOFS_INIT,            0x0000ffd0  @ BG2VOFS = -48
.equ CARD_LIST_GPRNG_174_INIT,          0x00005001  @ gPrng+0x174 初值；该半字语义未证
.equ CARD_LIST_TITLE_TEXT_STYLE,        0x00000107  @ 标题串的 text_render_wrapper 字形样式
.equ BANLIST_NAME_GAME_STR_BASE,        0x00001069  @ 内建禁卡表 0 的名称 game string ID，索引 0..9 相加
.equ CUSTOM_BANLIST_TABLE_EWRAM_OFFSET, 0x00003fd0  @ EWRAM_BASE+0x3fd0+index*0x204；index>=10 为自定义禁卡表
.equ CARD_LIST_DECK_COUNT_OFFSET,       0x00001a16  @ gCardListState+0x1a16 卡组张数（0x1a14 起半字计数表第 1 项）
.equ CARD_LIST_COUNT_SLOT5_OFFSET,      0x00001a1e  @ gCardListState+0x1a14 计数表第 5 项
.equ CARD_LIST_PANEL_WIN0H,             0x000038b8  @ WIN0 X 56..184
.equ CARD_LIST_PANEL_WIN0V,             0x00001888  @ WIN0 Y 24..136
.equ CARD_LIST_BLDCNT_OBJ_DARKEN,       0x00002fd0  @ BLDCNT: OBJ 第一目标、变暗、BG0-3 与背景第二目标
.equ CARD_LIST_CURSOR_CACHE_NONE,           0x0000ffff  @ gCardListView+0x12 缓存的空区段值
.equ CARD_LIST_SECTION_COUNT_TABLE_OFFSET,  0x00001a14  @ gCardListState+0x1a14 每区段张数半字表；区段 1/2/3 上限 80/15/30（模式 1 为 256）
.equ CARD_LIST_SECTION0_COUNT_OFFSET,       0x00004ed4  @ gCardListState 区段 0 计数
.equ CARD_LIST_SECTION0_ENTRIES_OFFSET,     0x00002b9c  @ gCardListState 区段 0 条目数组
.equ CARD_LIST_SECTION1_GRID_COUNT_OFFSET,  0x00004ede  @ gCardListState 区段 1 网格视图计数
.equ CARD_LIST_SECTION1_COUNT_OFFSET,       0x00004ed6  @ gCardListState 区段 1 列表视图计数
.equ CARD_LIST_SECTION1_GRID_ENTRIES_OFFSET, 0x000040cc  @ gCardListState 区段 1 网格视图条目数组
.equ CARD_LIST_SECTION1_ENTRIES_OFFSET,     0x00003ecc  @ gCardListState 区段 1 列表视图条目数组
.equ CARD_LIST_SECTION2_GRID_COUNT_OFFSET,  0x00004ee0  @ gCardListState 区段 2 网格视图计数
.equ CARD_LIST_SECTION2_COUNT_OFFSET,       0x00004ed8  @ gCardListState 区段 2 列表视图计数
.equ CARD_LIST_SECTION2_GRID_ENTRIES_OFFSET, 0x000046cc  @ gCardListState 区段 2 网格视图条目数组
.equ CARD_LIST_SECTION2_ENTRIES_OFFSET,     0x000044cc  @ gCardListState 区段 2 列表视图条目数组
.equ CARD_LIST_SECTION3_GRID_COUNT_OFFSET,  0x00004ee2  @ gCardListState 区段 3 网格视图计数
.equ CARD_LIST_SECTION3_COUNT_OFFSET,       0x00004eda  @ gCardListState 区段 3 列表视图计数
.equ CARD_LIST_SECTION3_GRID_ENTRIES_OFFSET, 0x00004ccc  @ gCardListState 区段 3 网格视图条目数组
.equ CARD_LIST_SECTION3_ENTRIES_OFFSET,     0x00004acc  @ gCardListState 区段 3 列表视图条目数组
.equ CARD_LIST_TILEMAP_PAL10,               0xffffa000  @ BG tilemap 调色板组 10 位（符号扩展，strh 写入 0xa000）
.equ CARD_LIST_TILEMAP_PAL9,                0xffff9000  @ BG tilemap 调色板组 9 位（符号扩展，strh 写入 0x9000），文字区间 tilemap 用
.equ CARD_LIST_DIGIT_TILE_BASE,             0x00000202  @ 数字 0 的 BG tile；数字 n 为 0x202+n（与调色板位相或）
.equ CARD_LIST_GRID_MARK_TILE_RIGHT,        0x00000229  @ 网格视图标记右 tile 0x229+2*mark（左 tile 0x228+2*mark，mark=持有半字 byte1 bits1:0，<=2 才画）
.equ CARD_LIST_GRID_FLAG_TILE,              0x0000b227  @ 网格视图模式 0：持有半字 byte1 bit4 置位时第三格 tile 0x227 调色板 11
.equ CARD_LIST_ROW_FLAG_TILE_LEFT,          0x0000b22e  @ 列表视图模式 0：持有半字 byte1 bit4 置位时 x-2 的 tile 0x22e 调色板 11
.equ CARD_LIST_ROW_FLAG_TILE_RIGHT,         0x0000b22f  @ 列表视图模式 0：持有半字 byte1 bit4 置位时 x-1 的 tile 0x22f 调色板 11
.equ CARD_LIST_ROW_COUNT0_ICON_TILE,        0x0000a221  @ 列表行 y+2 第 0 个计数（search_card_list_subtable_by_key 键 0）前的图标 tile
.equ CARD_LIST_ROW_COUNT1_ICON_TILE,        0x0000a222  @ 列表行 y+2 第 1 个计数（键 1 与键 3 之和）前的图标 tile
.equ CARD_LIST_ROW_COUNT2_ICON_TILE,        0x0000a223  @ 列表行 y+2 第 2 个计数（键 2）前的图标 tile
.equ CARD_LIST_ROW_PIP_TILE,                0x0000a220  @ 列表行 y+2 x+20 起 5 格：k < 持有低字节 bits7:4 时画此 tile，否则空白 0xa000
.equ CARD_LIST_ROW_LEVEL_ICON_TILE,         0x0000a21f  @ 列表行等级数字前的图标 tile；减 2（0xa21d）为 ATK 图标
.equ CARD_LIST_ROW_DEF_ICON_TILE,           0x0000a21e  @ 列表行 DEF 数字前的图标 tile
.equ CARD_LIST_ROW_STAT_UNKNOWN_TILE,       0x0000a20f  @ ATK/DEF bit15 置位（0xffff）时末位显示的 tile，前三位清空
.equ CARD_LIST_SIDE_DECK_EXCHANGE_GAME_STR, 0x000006c1  @ game string 0x6c1 "Can exchange cards w/your Side Deck."（卡组张数差为 0）
.equ CARD_LIST_MOVE_TO_DECK_GAME_STR,       0x000006c2  @ game string 0x6c2 "Move %s cards to your Deck."（卡组张数少于计数表第 5 项）
.equ CARD_LIST_MOVE_TO_SIDE_DECK_GAME_STR,  0x000006c3  @ game string 0x6c3 "Move %s cards to your Side Deck."（卡组张数多于计数表第 5 项）
.equ CARD_LIST_BG_DIGIT_TILES_VRAM,         0x0600c040  @ BG 字符块 2 tile 0x202（CARD_LIST_DIGIT_TILE_BASE）：card_list_digit_tiles 14 tile
.equ CARD_LIST_OBJ_DIGIT_TILES_VRAM,        0x06016400  @ OBJ tile 0x320：card_list_digit_tiles 一行 14 tile（精灵数字 0x320+d）
.equ CARD_LIST_BG_SMALL_DIGIT_TILES_VRAM,   0x0600c200  @ BG tile 0x210：card_list_small_digit_tiles 前 13 tile（副本数 0x210+n）
.equ CARD_LIST_OBJ_SMALL_DIGIT_TILES_VRAM,  0x06016800  @ OBJ tile 0x340：card_list_small_digit_tiles 一行 16 tile（小数字 0x340+d、0x34e、0x34f）
.equ CARD_LIST_BG_STAT_ICON_TILES_VRAM,     0x0600c3a0  @ BG tile 0x21d..0x223：ATK/DEF/等级/点数与三个计数图标
.equ CARD_LIST_BG_ROW_MARK_TILES_VRAM,      0x0600c480  @ BG tile 0x224..0x227：列表行标记 0x224+m 与网格旗标 0x227
.equ CARD_LIST_BG_GRID_MARK_TILES_VRAM,     0x0600c500  @ BG tile 0x228..0x22f：网格标记 0x228+2m/0x229+2m 与列表行旗标 0x22e/0x22f
.equ CARD_LIST_OBJ_COUNT_GLYPH_TILES_VRAM,  0x06017800  @ OBJ tile 0x3c0：card_list_count_glyph_tiles 9 tile（区段字段 0 的 0x3bf+n、0x3c5、0x3c6）
.equ CARD_LIST_SCROLLBAR_OBJ_TILES_VRAM,    0x06017c00  @ OBJ tile 0x3e0：card_list_scrollbar_tiles 10 tile（render_card_list_scrollbar_oam 用 0x3e0..0x3e9）
.equ CARD_LIST_SCROLLBAR_COLUMN_VRAM,       0x06017260  @ OBJ tile 0x393：tile 0x3e2 复制到此及其下三行（+0x400）
.equ CARD_LIST_SCROLLBAR_TILE2_VRAM,        0x06017c40  @ OBJ tile 0x3e2（滚动条第 3 个 tile），复制源
.equ CARD_LIST_BG_PALETTE10_RAM,            0x05000140  @ BG 调色板 10（CARD_LIST_TILEMAP_PAL10 tile）：载入 card_mini_frame_pal_128
.equ CARD_LIST_OBJ_PALETTE8_RAM,            0x05000300  @ OBJ 调色板 8（数字精灵）：载入 card_mini_frame_pal_128
.equ CARD_LIST_OBJ_PALETTE9_RAM,            0x05000320  @ OBJ 调色板 9：载入 card_mini_frame_pal_144
.equ CARD_LIST_OBJ_PALETTE11_RAM,           0x05000360  @ OBJ 调色板 11：模式 1 为 card_mini_frame_pal_gap（每帧循环），模式 3 为 card_list_mode3_marker_palette
.equ CARD_LIST_THUMBNAIL_BG_TILES_VRAM,     0x06000040  @ BG2 字符块 0 的 8bpp tile 1：每张缩略图 0x240 B（9 tile），槽 i 在 +i*0x240
.equ CARD_LIST_BG2_TILEMAP_VRAM,            0x0600f000  @ BG2 屏幕块 30（CARD_LIST_BG2CNT）：缩略图 3x3 tile 块
.equ CARD_LIST_SECTION_ICON_OBJ_TILES_VRAM, 0x06010880  @ 区段图标 4x2 tile（类型 2），8bpp OBJ tile 0x22
.equ CARD_LIST_FIELD_ICON_OBJ_TILES_VRAM,   0x06010900  @ 区段字段 1..6 图标 4x2 tile，+i*0x80，8bpp OBJ tile 0x24+2i
.equ CARD_LIST_MODE_OBJ_TILES_VRAM,         0x06016a80  @ OBJ tile 0x354：模式 1 为 12x2 tile 标记，模式 3 为 6 个 2x2 tile 标记
.equ CARD_LIST_TIMER_DIGIT_OBJ_TILES_VRAM,  0x060162a0  @ OBJ tile 0x315：模式 1 计时器 11 个 1x2 tile 字形（0..9 与分隔符）
.equ CARD_LIST_SECTION_ICON_OAM_XY,         0x00140060  @ 模式 0 区段图标精灵坐标 X 0x60、Y 0x14（低半 X，高半 Y）
.equ CARD_LIST_SECTION_ICON_OAM_TILE,       0x00000c22  @ 区段图标精灵 attr2：8bpp tile 0x22，优先级位 0xc00
.equ CARD_LIST_FIELD0_PIP_OAM_TILE,         0x00009fc6  @ 区段字段 0 点数精灵：tile 0x3c6、调色板 9、优先级 3，画 n 个于 X 0x2a+6k、Y 0x15
.equ CARD_LIST_FIELD0_DIGIT_OAM_XY,         0x001c0031  @ 区段字段 0 数字精灵坐标 X 0x31（n=5 时 +4）、Y 0x1c
.equ CARD_LIST_FIELD0_DIGIT_TILE_BASE,      0x000003bf  @ 区段字段 0 数字 tile 基值：tile 0x3bf+n
.equ CARD_LIST_OAM_PAL9_PRIO3,              0xffff9c00  @ OBJ attr2 调色板 9、优先级 3（符号扩展，低半 0x9c00）
.equ CARD_LIST_FIELD0_SUFFIX_OAM_XY,        0x001c0039  @ 区段字段 0 后缀精灵坐标 X 0x39、Y 0x1c（n=5 时不画）
.equ CARD_LIST_FIELD0_SUFFIX_OAM_TILE,      0x00009fc5  @ 区段字段 0 后缀精灵：tile 0x3c5、调色板 9、优先级 3
.equ CARD_LIST_SECTION_ICON_OAM_XY_MODE1,   0x00020028  @ 模式 1 区段图标精灵坐标 X 0x28、Y 2
.equ CARD_LIST_GRID_COUNT_TABLE_OFFSET,     0x00004edc  @ gCardListState+0x4edc 每区段半字（build_section_grid_list_and_category_counts 写入；区段 1..3 即 SECTIONn_GRID_COUNT）
.equ CARD_LIST_DIGIT_PLACE_10000,           0x00002710  @ 五位数显示的最高位权 10000
.equ CARD_LIST_OAM_PAL8_PRIO3,              0xffff8c00  @ OBJ attr2 调色板 8、优先级 3（符号扩展，低半 0x8c00）
.equ CARD_LIST_GRID_COUNT_OAM_Y_OFFSET,     0xfffb0000  @ 打包坐标 Y-5（高半 0xfffb），小号网格计数用
.equ CARD_LIST_GRID_COUNT_SUFFIX_OAM_TILE,  0x00008f4e  @ 小号网格计数后的 tile 0x34e、调色板 8、优先级 3
.equ CARD_LIST_OAM_PAL8_PRIO0,              0xffff8000  @ OBJ attr2 调色板 8、优先级 0（符号扩展，低半 0x8000），模式 1 差值数字用
.equ CARD_LIST_OAM_PAL11_PRIO3,             0xffffbc00  @ OBJ attr2 调色板 11、优先级 3（符号扩展，低半 0xbc00）
.equ CARD_LIST_TIMER_DIGIT_OBJ_TILE_BASE,   0x00000315  @ 计时器字形 v 的 OBJ tile 0x315+v（v=10 为分隔符）
.equ CARD_LIST_DECK_TIMER_LIMIT_FRAMES,     0x00002a6b  @ 卡组计时总帧数 0x2a6b（剩余秒 = (0x2a6b-已过帧)/60）
.equ CARD_LIST_CATEGORY_COUNT_TABLE_OFFSET, 0x00001a24  @ gCardListState+0x1a24 每区段 9 个分类计数半字（+s*18+i*2，build_section_grid_list_and_category_counts 累加）
.equ CARD_LIST_CATEGORY_COUNT_HIDDEN_OAM_TILE, 0x00008f4f  @ 分类计数不显示时的 tile 0x34f、调色板 8、优先级 3
.equ CARD_LIST_SCROLLBAR_TRACK_OAM_TILE,    0x00009f93  @ 滚动条轨道：tile 0x393、调色板 9、优先级 3；X 0xec，按 4/4/2/1 tile 分段画于 Y 0x37/0x57/0x77/0x81
.equ CARD_LIST_SCROLLBAR_TOP_OAM_TILE,      0x00009be0  @ 滚动条顶端：tile 0x3e0、调色板 9、优先级 2，X 0xec Y 0x2f
.equ CARD_LIST_SCROLLBAR_BOTTOM_OAM_TILE,   0x00009be1  @ 滚动条底端：tile 0x3e1、调色板 9、优先级 2，X 0xec Y 0x89
.equ CARD_LIST_SCROLLBAR_THUMB_TOP_OAM_TILE, 0x00009be3  @ 滑块上帽：tile 0x3e3，画于滑块 Y-8
.equ CARD_LIST_SCROLLBAR_THUMB_BOTTOM_OAM_TILE, 0x00009be4  @ 滑块下帽：tile 0x3e4，画于滑块 Y+高度
.equ CARD_LIST_SCROLLBAR_THUMB_TILE_BASE,   0x000003e1  @ 滑块高 h=4..7 时用单个 8x8 tile 0x3e1+h（X 0xed）
.equ CARD_LIST_OAM_PAL9_PRIO2,              0xffff9800  @ OBJ attr2 调色板 9、优先级 2（符号扩展，低半 0x9800）
.equ CARD_LIST_SCROLLBAR_THUMB_FILL_OAM_TILE, 0x00009be9  @ 滑块高 h>7 时的填充 tile 0x3e9（(h+7)/8 个，间距 8）
.equ CARD_LIST_FIELD0_SAVE_FROM_DECK_BUF,   0x00005afc  @ gCardListField0Save 相对 gCurrentDeckRecord 的偏移 0x5afc
.equ CARD_LIST_INITIAL_COUNT_TABLE_OFFSET,  0x00001a1c  @ gCardListState+0x1a1c 每区段张数快照（载入 IWRAM 卡组时从 +0x1a14 复制；第 1 项即 CARD_LIST_COUNT_SLOT5_OFFSET）
.equ DECK_RECIPE_VALID_BITS_OFFSET,         0x000053f0  @ EWRAM_BASE+0x53f0 u32 位图：位 i 置位时种类 0 卡组记录 i（gDeckRecipeRecords+i*0x118）可载入
.equ CARD_LIST_ENTRY_CARD_MASK,             0x00000fff  @ 区段条目半字 bits 11:0 卡号
.equ CARD_LIST_ENTRY_CARD_CLEAR_MASK,       0xfffff000  @ 清条目卡号 bits 11:0、保留 bits 15:12 张数（符号扩展）
.equ CARD_LIST_ENTRY_COUNT_TABLE_OFFSET,    0x00001a0c  @ gCardListState+0x1a0c 每区段条目数半字表（区段 0..3）
.equ CARD_LIST_SECTION1_CARDS_OFFSET,       0x0000140c  @ gCardListState 区段 1 卡表（按卡号升序的条目半字）
.equ CARD_LIST_SECTION2_CARDS_OFFSET,       0x0000160c  @ gCardListState 区段 2 卡表（按卡号升序的条目半字）
.equ CARD_LIST_SECTION3_CARDS_OFFSET,       0x0000180c  @ gCardListState 区段 3 卡表（按卡号升序的条目半字）
.equ CARD_LIST_SECTION0_FILTERED_OFFSET,    0x00001a6c  @ gCardListState 区段 0 过滤列表（filter_section_cards_by_fields 由 +0x2dc 卡表按过滤字段筛出，0x1130 B）
.equ CARD_LIST_SECTION1_FILTERED_OFFSET,    0x00003ccc  @ gCardListState 区段 1 过滤列表（由 CARD_LIST_SECTION1_CARDS_OFFSET 筛出，0x200 B）
.equ CARD_LIST_SECTION2_FILTERED_OFFSET,    0x000042cc  @ gCardListState 区段 2 过滤列表（由 CARD_LIST_SECTION2_CARDS_OFFSET 筛出，0x200 B）
.equ CARD_LIST_SECTION3_FILTERED_OFFSET,    0x000048cc  @ gCardListState 区段 3 过滤列表（由 CARD_LIST_SECTION3_CARDS_OFFSET 筛出，0x200 B）
.equ CARD_LIST_FILTERED_COUNT_TABLE_OFFSET, 0x00004ecc  @ gCardListState+0x4ecc 每区段过滤列表条目数半字表（区段 0..3）
.equ CARD_LIST_SECTION0_TABLE_BYTES,        0x00001130  @ 区段 0 卡表/过滤列表/视图列表字节数 0x1130（0x898 个条目半字）
.equ CARD_LIST_SECTION1_ENTRY_COUNT_OFFSET, 0x00001a0e  @ gCardListState+0x1a0e 区段 1 条目数（CARD_LIST_ENTRY_COUNT_TABLE_OFFSET 第 1 项）
.equ CARD_LIST_SECTION2_ENTRY_COUNT_OFFSET, 0x00001a10  @ gCardListState+0x1a10 区段 2 条目数（CARD_LIST_ENTRY_COUNT_TABLE_OFFSET 第 2 项）
.equ CARD_LIST_SECTION3_ENTRY_COUNT_OFFSET, 0x00001a12  @ gCardListState+0x1a12 区段 3 条目数（CARD_LIST_ENTRY_COUNT_TABLE_OFFSET 第 3 项）
.equ CARD_LIST_OWNED_CARD_LAST_ID,          0x00000897  @ reset_sections_to_owned_cards 扫描的最大卡号 0x897（卡号 1..0x897）
.equ DECK_RECIPE_VALID_BITS_FROM_RECIPES,   0x000041a0  @ 卡组配方有效位图相对 gDeckRecipeRecords 的偏移 0x41a0（= EWRAM_BASE+DECK_RECIPE_VALID_BITS_OFFSET）
.equ CARD_LIST_CATEGORY_COUNT_ROW_LAST_OFFSET, 0x00001a34  @ gCardListState+0x1a34 = CARD_LIST_CATEGORY_COUNT_TABLE_OFFSET+8*2，区段 s 第 9 个分类计数（+s*18），清零循环起点
.equ CARD_LIST_FILTER_FIELD1_OFFSET,        0x000002a6  @ gCardListState+0x2a6 区段 s 过滤字段 1（分类；0xf0 = 分类 0..1，0xf1 = 分类 7..8），+s*14
.equ CARD_LIST_FILTER_FIELD3_OFFSET,        0x000002aa  @ gCardListState+0x2aa 区段 s 过滤字段 3（属性 card_stats_table 字段 7），+s*14
.equ CARD_LIST_FILTER_FIELD5_OFFSET,        0x000002ae  @ gCardListState+0x2ae 区段 s 过滤字段 5（魔法/陷阱细分 card_stats_table 字段 9），+s*14
.equ CARD_LIST_CURSOR_OBJ_TILES_VRAM,       0x06017380  @ OBJ tile 0x39c：光标 4x4 tile 块（card_list_cursor_sprite_tiles 第 0/1 块，tile_2d_row_copy 4 行）
.equ CARD_LIST_OBJ_PALETTE10_RAM,           0x05000340  @ OBJ 调色板 10：光标精灵调色板，pulse_card_list_cursor_palette 每帧写入混合后的 16 色
.equ CARD_LIST_SCENE_INIT_BG0CNT,           0x00001c02  @ init_card_list_scene_display_and_cursor 的 BG0CNT：优先级 2、字符块 0、屏幕块 28
.equ CARD_LIST_SCENE_INIT_BG2CNT,           0x00001e8f  @ init_card_list_scene_display_and_cursor 的 BG2CNT：优先级 3、字符块 3、256 色、屏幕块 30
.equ CARD_LIST_SCENE_INIT_BG3CNT,           0x00001f0f  @ init_card_list_scene_display_and_cursor 的 BG3CNT：优先级 3、字符块 3、屏幕块 31
.equ DECK_RECIPE_TABLE_OFFSET,              0x00001250  @ EWRAM_BASE+0x1250 = gDeckRecipeRecords：卡组配方数组（0x118 B/项，名称在 +0）
.equ DECK_RECIPE_NAME_LANG_OFFSET,          0x00001267  @ EWRAM_BASE+0x1267 + i*0x118：配方 i 名称的语言字节（+0x17，存 gSettings 位 2:0）
.equ CUSTOM_BANLIST_VALID_BITS_OFFSET,      0x00006c28  @ EWRAM_BASE+0x6c28 u32 位图：位 j 置位时自定义禁卡表槽 j（gRamBanlistTable+j*0x204）已保存
.equ CUSTOM_BANLIST_VALID_BITS_FROM_TABLE,  0x00001830  @ 自定义禁卡表有效位图相对 gRamBanlistTable 的偏移 0x1830（12 槽 x 0x204 之后，= EWRAM_BASE+0x6c28）
.equ GSETTINGS_FROM_RAM_BANLIST_TABLE,      0x00001834  @ gSettings 相对 gRamBanlistTable 的偏移 0x1834（= EWRAM_BASE+GSETTINGS_OFFSET）
.equ CARD_LIST_SCENE_BLDCNT_BG0_ALPHA,      0x00003e41  @ 卡表选择场景淡入完成后的 BLDCNT：BG0 第一目标、alpha 混合、BG1-BG3/OBJ/背景第二目标
.equ DECK_RULE_KEY_20038,                   0x00004e46  @ 挑战码 20038：check_builtin_banlist_unlocked 以 check_standard_challenge_unlock_condition 判定内建禁卡表 8 是否开放
.equ DECK_RULE_KEY_20040,                   0x00004e48  @ 挑战码 20040：内建禁卡表 6 的开放条件（check_standard_challenge_unlock_condition）
.equ DECK_RULE_KEY_20041,                   0x00004e49  @ 挑战码 20041：内建禁卡表 5 的开放条件（check_standard_challenge_unlock_condition）
.equ CARD_LIST_PICKER_4BPP_BUNDLE_DEST,     0x00001f03  @ 卡表选择场景 4bpp BG 资源包目标：低字节字符页 3，高字节首屏幕块 31（load_bg_bundle_to_screen_blocks_4bpp 第 5 参数）
.equ CARD_LIST_PICKER_8BPP_BUNDLE_DEST,     0x00001e03  @ 卡表选择场景 8bpp BG 资源包目标：低字节字符页 3，高字节首屏幕块 30（load_bg_bundle_to_screen_blocks_8bpp 第 5 参数）
.equ CARD_LIST_PICKER_TITLE_TILES_VRAM,     0x06000040  @ 卡表选择场景 BG0 tile 2：标题行文字 30x2 tile（tilemap 第 0..1 行）
.equ CARD_LIST_PICKER_ROW_TILES_VRAM,       0x06000800  @ 卡表选择场景 BG0 tile 0x40：8 个列表行槽，每槽 24x2 tile = 0x600 B（行底 + 文字）
.equ CARD_LIST_PICKER_HINT_TILES_VRAM,      0x06003800  @ 卡表选择场景 BG0 tile 0x1c0：START 提示行 24x2 tile（tilemap 第 18..19 行）
.equ CARD_LIST_SCROLL_ARROW_OBJ_TILES_VRAM, 0x06016300  @ OBJ tile 0x318：卡表滚动箭头 8x2 tile（card_list_scroll_arrow_tiles）
.equ CARD_LIST_TITLE_TEXT_COLORS,           0x00030001  @ render_text_dual_pass_with_shadow 打包色：位 23:16 阴影色 3，位 7:0 文字色 1（牌组菜单标题）
.equ CARD_LIST_ROW_TEXT_COLORS,             0x00010002  @ render_text_dual_pass_with_shadow 打包色：阴影色 1，文字色 2（牌组名、菜单项、START 提示）
.equ CARD_LIST_STR_DECK_MENU,               0x00000699  @ game string 0x699 "Deck Menu"（种类 0 标题）
.equ CARD_LIST_STR_UNUSED_SLOT,             0x0000069a  @ game string 0x69a "(not used)"（无效条目行）
.equ CARD_LIST_STR_START_VIEW_CONTENTS,     0x0000069b  @ game string 0x69b "START: View contents"（种类 1..6 提示行）
.equ CARD_LIST_MENU_ITEM_STR_BASE,          0x0000069c  @ 菜单条目 ID n 的 game string = 0x69c + n（0 Save Recipe .. 8 Card desc. display settings）
.equ CARD_LIST_STR_SAVE_RECIPE,             0x0000069c  @ game string 0x69c "Save Recipe"（种类 1 标题）
.equ CARD_LIST_STR_READ_RECIPE,             0x0000069d  @ game string 0x69d "Read Recipe"（种类 2、4 标题）
.equ CARD_LIST_STR_CHANGE_RECIPE_NAME,      0x0000069e  @ game string 0x69e "Change Recipe Name"（种类 3 标题）
.equ CARD_LIST_STR_CHANGE_BANLIST,          0x000006cc  @ game string 0x6cc "Change Forbidden/Limited Card List"（种类 6 标题）
.equ CARD_LIST_STR_SAVE_BANLIST,            0x000006cd  @ game string 0x6cd "Save Forbidden/Limited Card List"（种类 5 标题）
.equ CUSTOM_BANLIST_TABLE_OFFSET,           0x000053f8  @ EWRAM_BASE+0x53f8 = gRamBanlistTable：自定义禁卡表槽 j 在 +j*0x204
.equ CARD_LIST_UP_ARROW_ATTR2,              0x00008f18  @ 卡表上滚动箭头 OAM attr2：tile 0x318、优先级 3、调色板 8（计时器 +0x2e 非 0 时 +4 → tile 0x31c）
.equ CARD_LIST_DOWN_ARROW_ATTR2,            0x00008f1e  @ 卡表下滚动箭头 OAM attr2：tile 0x31e、优先级 3、调色板 8（计时器 +0x30 为 0 时 -4 → tile 0x31a）
.equ CARD_LIST_DESC_STRIP_NONE,             0x0000ffff  @ 卡片说明面板条带缓存 gCardListView+0x6e..+0x72 的空值（init_card_list_desc_panel 或入）
.equ CARD_LIST_MESSAGE_ANSWER_NONE,         0x0000ffff  @ 消息框回答 gCardListView+0x44 的取消值（B 键或自动关闭计时到期）
.equ CARD_LIST_BG1_PANEL_TILES_VRAM,        0x06009400  @ BG 字符块 2 tile 0xa0：卡片说明面板条带槽（3 槽 x cols*16 tile）与消息框 9 个框 tile
.equ CARD_LIST_MESSAGE_TEXT_TILES_VRAM,     0x06009800  @ BG 字符块 2 tile 0xc0：消息框内部 w x h tile（文字提交目标）
.equ CARD_LIST_MSG_FRAME_TL_ENTRY,          0x0000b0a0  @ 消息框左上角 tilemap 项：tile 0xa0、调色板 11
.equ CARD_LIST_MSG_FRAME_TOP_ENTRY,         0x0000b0a1  @ 消息框上边 tilemap 项：tile 0xa1、调色板 11
.equ CARD_LIST_MSG_FRAME_TR_ENTRY,          0x0000b0a2  @ 消息框右上角 tilemap 项：tile 0xa2、调色板 11
.equ CARD_LIST_MSG_FRAME_LEFT_ENTRY,        0x0000b0a3  @ 消息框左边 tilemap 项：tile 0xa3、调色板 11
.equ CARD_LIST_MSG_FRAME_RIGHT_ENTRY,       0x0000b0a5  @ 消息框右边 tilemap 项：tile 0xa5、调色板 11
.equ CARD_LIST_MSG_FRAME_BL_ENTRY,          0x0000b0a6  @ 消息框左下角 tilemap 项：tile 0xa6、调色板 11
.equ CARD_LIST_MSG_FRAME_BOTTOM_ENTRY,      0x0000b0a7  @ 消息框下边 tilemap 项：tile 0xa7、调色板 11
.equ CARD_LIST_MSG_FRAME_BR_ENTRY,          0x0000b0a8  @ 消息框右下角 tilemap 项：tile 0xa8、调色板 11
.equ CARD_LIST_TILEMAP_PAL11,               0xffffb000  @ BG tilemap 调色板组 11 位（符号扩展，strh 写入 0xb000），消息框内部 tile 用
.equ CARD_LIST_DESC_TEXT_STYLE,             0x00000107  @ 卡片说明面板首遍 text_render_wrapper 字形样式（小字重绘用立即数 7）
.equ CARD_LIST_MESSAGE_TEXT_STYLE,          0x0000010f  @ 消息框文字主遍 text_render_wrapper 样式（高亮减 7 得 0x108，阴影遍用 0x104 于 x+1/y+1）
.equ CARD_LIST_MESSAGE_SETTING_MARK_OAM_TILE, 0x000097c8  @ 消息框当前设定标记：OBJ tile 0x3c8、调色板 9、优先级 1（种类 2..4，各行 +0x3a+i*2 所指选项旁）
.equ CARD_LIST_OBJ_ALPHA_FLAGS_MASK,        0x00006002  @ u16 gCardListView+0x1e 位 1/13/14；与之相与等于 0x6000 且 r3 = 0 时卡表精灵走半透明写入
.equ CARD_LIST_OAM_PAL8_PRIO1,              0xffff8400  @ OBJ attr2 调色板 8、优先级 1（符号扩展，低半 0x8400），排序键浮窗数字用
.equ CARD_LIST_SORT_POPUP_LEVEL_OAM_TILE,   0x000097c7  @ 排序键浮窗键 6（等级）前置精灵：tile 0x3c7、调色板 9、优先级 1
.equ CARD_LIST_SORT_POPUP_PIP_OAM_TILE,     0x000097c6  @ 排序键浮窗键 10（库存字节 0 位 7:4）前置精灵：tile 0x3c6、调色板 9、优先级 1
.equ CARD_LIST_PACKED_XY_UP_1,              0xffff0000  @ 打包 XY（X 低半、Y 高半）的 Y-1 加数，排序键浮窗图标精灵用
.equ CARD_LIST_SORT_POPUP_ICON_OBJ_TILES_VRAM, 0x06011000  @ OBJ tile 0x80：排序键浮窗属性/种族/魔陷细分图标 4x2 tile（8bpp tile 0x40 画 16x16）
.equ CARD_LIST_SORT_POPUP_LEFT_OAM_TILE,    0x00009b94  @ 排序键浮窗左端 8x32 精灵：tile 0x394、调色板 9、优先级 2
.equ CARD_LIST_SORT_POPUP_RIGHT_OAM_TILE,   0x00009b96  @ 排序键浮窗右端 8x32 精灵：tile 0x396、调色板 9、优先级 2
.equ CARD_LIST_SORT_POPUP_FILL_OAM_TILE,    0x00009b98  @ 排序键浮窗中段精灵：tile 0x398、调色板 9、优先级 2（8/16/32 像素宽分段）
.equ CARD_LIST_STATE_SIZE,                  0x00004ee4  @ gCardListState 字节数（init_card_list_scene_state 清零长度）
.equ CARD_LIST_OPTIONS_SAVE_OFFSET,         0x00006c30  @ EWRAM_BASE+0x6c30 = gCardListDisplayOptionsSave 存档字节：位 0..4 = gCardListState+0x16 位 0..4（卡表显示选项），位 7:5 保留
.equ CARD_LIST_PREV_KIND_NONE,              0x0000ffff  @ gCardListState+0x1a 无前一列表种类：init_card_list_scene_display_and_cursor 不按 +0x1a 预置菜单行
.equ CARD_LIST_CUSTOM_BANLIST_SLOT_BIAS,    0x0000fff6  @ u16 -10：gSettings 位 9:4 的禁卡表号 b（10 起为自定义槽）换算为自定义槽 b-10，再加内建表数得选择列表行
.equ CARD_LIST_OPTION_GRID_ICON_OBJ_TILES_VRAM, 0x06011000  @ OBJ tile 0x80：选项格框各格 16x16 8bpp 图标（格 i 在 +(i/8)*0x800+(i%8)*0x80，4x2 tile）
.equ CARD_LIST_OPTION_GRID_TL_ENTRY,        0x0000b0a0  @ 选项格框左上角 BG1 tilemap 项：tile 0xa0、调色板 11（+1 为右上角 0xa1）
.equ CARD_LIST_OPTION_GRID_BL_ENTRY,        0x0000b0a2  @ 选项格框左下角 tilemap 项：tile 0xa2、调色板 11（+1 为右下角 0xa3）
.equ CARD_LIST_OPTION_GRID_TOP_ENTRY,       0x0000b0a4  @ 选项格框上边 tilemap 项：tile 0xa4、调色板 11
.equ CARD_LIST_OPTION_GRID_BOTTOM_ENTRY,    0x0000b0a5  @ 选项格框下边 tilemap 项：tile 0xa5、调色板 11
.equ CARD_LIST_OPTION_GRID_LEFT_ENTRY,      0x0000b0a6  @ 选项格框左边 tilemap 项：tile 0xa6、调色板 11
.equ CARD_LIST_OPTION_GRID_RIGHT_ENTRY,     0x0000b0a7  @ 选项格框右边 tilemap 项：tile 0xa7、调色板 11
.equ CARD_LIST_BG_PALETTE11_COLOR3_RAM,     0x05000166  @ BG 调色板 11 第 3 色：选项格框载入 13 色（card_mini_frame_pal_gap+0x66）到色 3..15
.equ CARD_LIST_POPUP_FRAME_OBJ_TILES_VRAM,  0x06017280  @ OBJ tile 0x394：浮窗框 4x4 tile 区（清零后放 card_list_window_frame_tiles 3x3；0x394 左端、0x396 右端，8x32 精灵）
.equ CARD_LIST_POPUP_FRAME_EDGE_OBJ_TILES_VRAM, 0x060172a0  @ OBJ tile 0x395：浮窗框中列（4 行），复制为中段填充 tile 的源
.equ CARD_LIST_POPUP_FILL_OBJ_TILES_VRAM,   0x06017300  @ OBJ tile 0x398..0x39b：浮窗中段填充 tile（tile 0x395 列的四份副本）
.equ CARD_LIST_OPTION_GRID_CAPTION_ABOVE_DY, 0x0000ffe7  @ u16 -25：选项格框说明框在上方（记录 +2 = 0）时相对格框 Y 的偏移
.equ CARD_LIST_OPTION_GRID_CAPTION_SIDE_DY, 0xfffc0000  @ 高半字 -4：(row<<20)+本值 再 >>16 得 row*16-4，说明框在左/右侧（+2 = 2/3）时的 Y 偏移
.equ CARD_LIST_OPTION_GRID_CAPTION_X_1FC_SUBST, 0x000001fd  @ 说明框左端精灵 X 回绕后为 0x1fc 时改写为 0x1fd

@ F23-Seg-4
.equ CARD_LIST_STATS_POPUP_Y_OFFSET, 0xffe3  @ 统计浮窗相对 Y 偏移（有符号半字 -29）。
