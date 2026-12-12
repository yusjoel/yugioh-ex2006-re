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
