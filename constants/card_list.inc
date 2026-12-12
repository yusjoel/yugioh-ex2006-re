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
