# Refine Proposal: F21-Seg-7 [080fa3a8..080fb350)

## 一、段测绘

基线 e2ee6748，按 doc/dev/refine/21_font_title_scene.md §五，覆盖 asm/21_font_title_scene.s:13504..15598。按地址重拼 1547 条指令、162 个字槽、27 处双字节 .zero 和 3 处 .byte，共 4008 B，与原 ROM 逐字节相同，SHA256 为 17776547f68b55a09f75f30f4b90f005a2b6e31dbce5008d0a9cf9deadb61225。22 个原生函数原址、ID、body 和签名保持。每个入口的直接 BL 均由指令独立解码，并同原生入边对齐。

|入口|原生基线名|落地名|直接 BL|
|---|---|---|---:|
|080fa3a8|advance_pack_fadein_to_card_info|open_selected_card_info_after_darken|0|
|080fa418|tick_pack_state_fadein_done|tick_card_browser_fade_out|0|
|080fa438|dispatch_pack_state_handler_a|dispatch_card_browser_page|0|
|080fa4c0|return_void_stub_a|return_void_stub_a|1|
|080fa4cc|suppress_display_output|suppress_display_output|11|
|080fa4d4|return_void_handler|return_void_handler|9|
|080fa4d8|return_void_noop|return_void_noop|4|
|080fa4dc|suppress_assert_report|suppress_assert_report|364|
|080fa4e4|render_decimal_oam_digit_pair|render_three_decimal_oam_digits|4|
|080fa530|render_nibble_pair_oam_from_table|render_nibble_pair_oam_from_table|2|
|080fa570|tick_puzzle_prng_anim_entry|receive_sio_test_payload|0|
|080fa638|render_pack_label_text_to_vram|render_sio_test_status_text|4|
|080fa688|return_pack_state_ready|return_sio_test_page_ready|0|
|080fa68c|tick_pack_scene_init_sequence|init_sio_test_display|0|
|080fa7e4|dispatch_pack_scene_frame|tick_sio_test_frame|0|
|080fac2c|tick_pack_state_fadein_done_b|tick_sio_test_fade_out|0|
|080fac4c|dispatch_pack_state_handler_b|dispatch_sio_test_page|0|
|080facd8|write_decimal_oam_by_digit_count|write_decimal_oam_by_digit_count|8|
|080fad10|render_card_oam_stats_panel|render_user_support_oam_panel|3|
|080fae24|tick_pack_prng_anim_frame|receive_user_support_reply|2|
|080faf18|tick_sio_link_state|tick_sio_link_state|1|
|080fb134|init_pack_card_info_page|init_user_support_page|0|

### 全 ROM 与已识别指令

逐字节扫描 32 MiB ROM 内所有小端 u32 窗口，对段内每个 raw 地址及其 OR1 值去重。共 33 个物理命中。21 个来自两张内嵌分派表及各自基址，1 个来自 080fa890 的回调，6 个来自 09e5f9fc、09e5fa24/28/2c/30/38 的回调。余下 5 个属于已有结构内部的数值重合。0881fee4→080fb2f9、0889affa→080faeb6、08921ff7→080faf74 均在 asm/rom.s:146 的 card_image_tiles 内。09e5ad3b 与 09e5c77f 同为 080fa700，分别跨越 pack_00_card_list 和 pack_21_card_list 内的非对齐字段，见 asm/rom.s:2455..2457。无相应原生代码或指针边，目标也无入口信息。

逐模块按实际模式重算 Thumb B、条件 B、BL、LDR literal、ADR 与 ARM 分支、PC 读和加减偏移。F00 从 ARM 起步并排除 08000240 的已知数据，合计检查 421830 个 Thumb 单元及 375 个 ARM 单元。对以下三块和 54 B 零对齐，均无已识别流或相对读取命中。对应未定义区的每个字节在 native-before.json 与 eol-padding-before.json 也全无指令、定义、owner、符号和出入边。分析证据见 output/ghidra-runs/F21-Seg-7/executor-scan.json。

27 处 .zero 首址为 080fa3fa、080fa436、080fa49e、080fa4d2、080fa4d6、080fa4da、080fa52e、080fa5ba、080fa5ea、080fa62e、080fa6ba、080fa712、080fa80a、080fa882、080fa8ba、080fa8fa、080faa36、080fabe2、080fac4a、080facb2、080fae8e、080faeb6、080faef2、080fb046、080fb076、080fb096、080fb116。唯一物理命中为前述 0889affa 的图像字节。按已知填充保留，不计入 §5.1。

## 二、R4、§5.1 与内联分派

|裸块|字节|全 ROM raw / OR1|分类及可复查证据|
|---|---|---|---|
|080fa4c2..080fa4cc，10 B|00 00 70 47 00 00 70 47 00 00|0 / 0|§5.1。080fa4c0 已 BX LR，候选 080fa4c4 和 080fa4c8 各是独立 BX LR，前后有零填充。080fa4cc 另起函数。|
|080fa4de..080fa4e4，6 B|00 00 01 20 70 47|0 / 0|§5.1。080fa4dc 已 BX LR，080fa4e0 可解为 MOVS r0,1 与 BX LR。080fa4e4 独立入口。|
|080facd4..080facd8，4 B|01 20 70 47|0 / 0|§5.1。080facd2 已 BX r1，块内是同形返回 1 的候选短桩。080facd8 另起函数。|

三个独立记录合计 20 B。保留原 .byte，不新建 Function 或代码单元。若出现可达入口或表边，按原地址重新判定。段内无 R4 或外移数据。

### 19 个既有表项

两处调度都用实码 87 46，即 Thumb MOV PC,r0。表项全为偶地址。080fa7fa 限 0..11，经 080fa802 取基址、080fa806 索引，080fa808 调度，3..9 共用 080faa40。超界从 080fa7fe 直跳同一桩。080faffe 限 0..6，经 080fb004 取基址、080fb008 索引，080fb00a 调度，超界从 080fb000 跳到 080fb0b2。保留两个表首的 ANALYSIS 作用域符号、原 indexed DATA、全部 13 个 COMPUTED_JUMP 和各 case 标签的主次关系。080faa40 以 caseD_3 为主，caseD_4..9 为次标签。

下列已有单元只有表首带原生符号，其余以索引定位。19 个 /pointer 的 operand 0、primary DEFAULT DATA 与原值逐一相同，全部保留。GNU 导出为数字时按表中地址和值换成已在 ELF 解析到目标偶址的表达式。表首两个字面量另列在 143 槽账本。19 项不另加 USER、EOL 或 equate。

|表槽|u32|GNU 表达式|原生类型|
|---|---|---|---|
|080fa818|0x080fa848|switchD_080fa808__caseD_0|/pointer|
|080fa81c|0x080fa8a4|switchD_080fa808__caseD_1|/pointer|
|080fa820|0x080fa8c8|switchD_080fa808__caseD_2|/pointer|
|080fa824|0x080faa40|switchD_080fa808__caseD_3|/pointer|
|080fa828|0x080faa40|switchD_080fa808__caseD_3|/pointer|
|080fa82c|0x080faa40|switchD_080fa808__caseD_3|/pointer|
|080fa830|0x080faa40|switchD_080fa808__caseD_3|/pointer|
|080fa834|0x080faa40|switchD_080fa808__caseD_3|/pointer|
|080fa838|0x080faa40|switchD_080fa808__caseD_3|/pointer|
|080fa83c|0x080faa40|switchD_080fa808__caseD_3|/pointer|
|080fa840|0x080fa9b4|switchD_080fa808__caseD_a|/pointer|
|080fa844|0x080faa28|switchD_080fa808__caseD_b|/pointer|
|080fb010|0x080fb02c|switchD_080fb00a__caseD_0|/pointer|
|080fb014|0x080fb050|switchD_080fb00a__caseD_1|/pointer|
|080fb018|0x080fb056|switchD_080fb00a__caseD_2|/pointer|
|080fb01c|0x080fb068|switchD_080fb00a__caseD_3|/pointer|
|080fb020|0x080fb07c|switchD_080fb00a__caseD_4|/pointer|
|080fb024|0x080fb080|switchD_080fb00a__caseD_5|/pointer|
|080fb028|0x080fb09c|switchD_080fb00a__caseD_6|/pointer|

## 三、R7 外部资源

### asm/rom.s，旧 0x1CCD330 长 0x1630

asm/rom.s:835 已有 name_o_shared_tiles 和前 4 个 .word 图块。保留原基址和四行内容，原注释替换为下行，后接下方 124 个 tile，图块编号从 4 续至 127。

`@ 共 128 个 4bpp 图块，按 16 列、8 行排列。前 4 个也供独立的 0x80 字节复制使用。`

```asm
    .word 0x00000000, 0x00000000, 0x00000000, 0x08777770, 0x08888800, 0x00000000, 0x00000000, 0x00000000  @ tile 4
    .word 0x00088800, 0x00877780, 0x08777778, 0x00877780, 0x00087800, 0x00008000, 0x00000000, 0x00000000  @ tile 5
    .word 0x00000000, 0x00088800, 0x00877780, 0x08777778, 0x00877780, 0x00087800, 0x00008000, 0x00000000  @ tile 6
    .word 0x00000000, 0x00000000, 0x00088800, 0x00877780, 0x08777778, 0x00877780, 0x00087800, 0x00008000  @ tile 7
    .word 0x00000000, 0x00088800, 0x00877780, 0x08777778, 0x00877780, 0x00087800, 0x00008000, 0x00000000  @ tile 8
    .word 0x77777777, 0x91111117, 0x91111117, 0x91111117, 0x91111117, 0x91111117, 0x91111117, 0x99999991  @ tile 9
    .word 0x77777777, 0xa2222227, 0xa2222227, 0xa2222227, 0xa2222227, 0xa2222227, 0xa2222227, 0xaaaaaaa2  @ tile 10
    .word 0x77777777, 0xb3333337, 0xb3333337, 0xb3333337, 0xb3333337, 0xb3333337, 0xb3333337, 0xbbbbbbb3  @ tile 11
    .word 0x77777777, 0xc4444447, 0xc4444447, 0xc4444447, 0xc4444447, 0xc4444447, 0xc4444447, 0xccccccc4  @ tile 12
    .word 0x77777777, 0xd5555557, 0xd5555557, 0xd5555557, 0xd5555557, 0xd5555557, 0xd5555557, 0xddddddd5  @ tile 13
    .word 0x77777777, 0xe6666667, 0xe6666667, 0xe6666667, 0xe6666667, 0xe6666667, 0xe6666667, 0xeeeeeee6  @ tile 14
    .word 0x77777777, 0x88888887, 0xffffff87, 0xffffff87, 0x77777777, 0x88878888, 0xff87ffff, 0xff87ffff  @ tile 15
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 16
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 17
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 18
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 19
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 20
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 21
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 22
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 23
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 24
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 25
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 26
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 27
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 28
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 29
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 30
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 31
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 32
    .word 0x00077000, 0x00077000, 0x00077000, 0x00077000, 0x00000000, 0x00077000, 0x00077000, 0x00000000  @ tile 33
    .word 0x00077077, 0x00077077, 0x00070070, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 34
    .word 0x00700700, 0x07777700, 0x00700770, 0x00700700, 0x07777700, 0x00700770, 0x00700700, 0x00000000  @ tile 35
    .word 0x00777770, 0x07707077, 0x00007077, 0x00777770, 0x07707000, 0x07707077, 0x00777770, 0x00000000  @ tile 36
    .word 0x00000000, 0x07007770, 0x00707070, 0x00077770, 0x07777000, 0x07070700, 0x07770070, 0x00000000  @ tile 37
    .word 0x00077700, 0x00770770, 0x00077700, 0x00007770, 0x07077077, 0x00770077, 0x07077770, 0x00000000  @ tile 38
    .word 0x00000077, 0x00000077, 0x00000070, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 39
    .word 0x00000770, 0x00000077, 0x00000077, 0x00000077, 0x00000077, 0x00000077, 0x00000770, 0x00000000  @ tile 40
    .word 0x00770000, 0x07700000, 0x07700000, 0x07700000, 0x07700000, 0x07700000, 0x00770000, 0x00000000  @ tile 41
    .word 0x00000000, 0x00000000, 0x00007000, 0x00707070, 0x00077700, 0x00707070, 0x00007000, 0x00000000  @ tile 42
    .word 0x00000000, 0x00000000, 0x00007000, 0x00007000, 0x00777770, 0x00007000, 0x00007000, 0x00000000  @ tile 43
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000077, 0x00000077, 0x00000070  @ tile 44
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00777770, 0x00000000, 0x00000000, 0x00000000  @ tile 45
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000077, 0x00000077, 0x00000000  @ tile 46
    .word 0x07000000, 0x07700000, 0x00770000, 0x00077000, 0x00007700, 0x00000770, 0x00000077, 0x00000000  @ tile 47
    .word 0x00777770, 0x07700077, 0x07700077, 0x07700077, 0x07700077, 0x07700077, 0x00777770, 0x00000000  @ tile 48
    .word 0x00077000, 0x00077700, 0x00077770, 0x00077000, 0x00077000, 0x00077000, 0x00077000, 0x00000000  @ tile 49
    .word 0x00777770, 0x07700077, 0x07700077, 0x00777000, 0x00007770, 0x00000077, 0x07777777, 0x00000000  @ tile 50
    .word 0x00777770, 0x07700077, 0x07700000, 0x00777000, 0x07700000, 0x07700077, 0x00777770, 0x00000000  @ tile 51
    .word 0x00770000, 0x00777000, 0x00777700, 0x00770770, 0x00770077, 0x07777777, 0x00770000, 0x00000000  @ tile 52
    .word 0x07777777, 0x00000077, 0x00000077, 0x00777777, 0x07700000, 0x07700077, 0x00777770, 0x00000000  @ tile 53
    .word 0x00777770, 0x07700077, 0x00000077, 0x00777777, 0x07700077, 0x07700077, 0x00777770, 0x00000000  @ tile 54
    .word 0x07777777, 0x07770000, 0x00777000, 0x00077700, 0x00007700, 0x00007700, 0x00007700, 0x00000000  @ tile 55
    .word 0x00777770, 0x07700077, 0x07700077, 0x00777770, 0x07700077, 0x07700077, 0x00777770, 0x00000000  @ tile 56
    .word 0x00777770, 0x07700077, 0x07700077, 0x07777770, 0x07700000, 0x07700077, 0x00777770, 0x00000000  @ tile 57
    .word 0x00000000, 0x00000000, 0x00077000, 0x00077000, 0x00000000, 0x00077000, 0x00077000, 0x00000000  @ tile 58
    .word 0x00000000, 0x00000000, 0x00077000, 0x00077000, 0x00000000, 0x00077000, 0x00077000, 0x00070000  @ tile 59
    .word 0x00000000, 0x00770000, 0x00007700, 0x00000077, 0x00000077, 0x00007700, 0x00770000, 0x00000000  @ tile 60
    .word 0x00000000, 0x00000000, 0x00777770, 0x00000000, 0x00000000, 0x00777770, 0x00000000, 0x00000000  @ tile 61
    .word 0x00000000, 0x00000077, 0x00007700, 0x00770000, 0x00770000, 0x00007700, 0x00000077, 0x00000000  @ tile 62
    .word 0x00777770, 0x07700077, 0x07700000, 0x00777000, 0x00077000, 0x00000000, 0x00077000, 0x00000000  @ tile 63
    .word 0x00777770, 0x07700077, 0x07077007, 0x07070707, 0x07077707, 0x00770077, 0x00007770, 0x00000000  @ tile 64
    .word 0x00777770, 0x07700077, 0x07700077, 0x07777777, 0x07700077, 0x07700077, 0x07700077, 0x00000000  @ tile 65
    .word 0x00777777, 0x07700077, 0x07700077, 0x00777777, 0x07700077, 0x07700077, 0x00777777, 0x00000000  @ tile 66
    .word 0x00777770, 0x07700077, 0x07700077, 0x00000077, 0x07700077, 0x07700077, 0x00777770, 0x00000000  @ tile 67
    .word 0x00777777, 0x07700077, 0x07700077, 0x07700077, 0x07700077, 0x07700077, 0x00777777, 0x00000000  @ tile 68
    .word 0x07777777, 0x00000077, 0x00000077, 0x00777777, 0x00000077, 0x00000077, 0x07777777, 0x00000000  @ tile 69
    .word 0x07777777, 0x00000077, 0x00000077, 0x00777777, 0x00000077, 0x00000077, 0x00000077, 0x00000000  @ tile 70
    .word 0x00777770, 0x07700077, 0x00000077, 0x07777077, 0x07700077, 0x07700077, 0x00777770, 0x00000000  @ tile 71
    .word 0x07700077, 0x07700077, 0x07700077, 0x07777777, 0x07700077, 0x07700077, 0x07700077, 0x00000000  @ tile 72
    .word 0x00077000, 0x00077000, 0x00077000, 0x00077000, 0x00077000, 0x00077000, 0x00077000, 0x00000000  @ tile 73
    .word 0x07700000, 0x07700000, 0x07700000, 0x07700000, 0x07700000, 0x07700077, 0x00777770, 0x00000000  @ tile 74
    .word 0x07700077, 0x07770077, 0x00777077, 0x00077777, 0x00777077, 0x07770077, 0x07700077, 0x00000000  @ tile 75
    .word 0x00000077, 0x00000077, 0x00000077, 0x00000077, 0x00000077, 0x00000077, 0x07777777, 0x00000000  @ tile 76
    .word 0x07700077, 0x07700077, 0x07770777, 0x07770777, 0x07777777, 0x07707077, 0x07707077, 0x00000000  @ tile 77
    .word 0x07700077, 0x07700777, 0x07707777, 0x07777777, 0x07777077, 0x07770077, 0x07700077, 0x00000000  @ tile 78
    .word 0x00777770, 0x07700077, 0x07700077, 0x07700077, 0x07700077, 0x07700077, 0x00777770, 0x00000000  @ tile 79
    .word 0x00777777, 0x07700077, 0x07700077, 0x00777777, 0x00000077, 0x00000077, 0x00000077, 0x00000000  @ tile 80
    .word 0x00777770, 0x07700077, 0x07700077, 0x07700077, 0x07700077, 0x00777770, 0x07770000, 0x00000000  @ tile 81
    .word 0x00777777, 0x07700077, 0x07700077, 0x00777777, 0x07700077, 0x07700077, 0x07700077, 0x00000000  @ tile 82
    .word 0x00777770, 0x07700077, 0x00000077, 0x00777770, 0x07700000, 0x07700077, 0x00777770, 0x00000000  @ tile 83
    .word 0x07777770, 0x00077000, 0x00077000, 0x00077000, 0x00077000, 0x00077000, 0x00077000, 0x00000000  @ tile 84
    .word 0x00770077, 0x00770077, 0x00770077, 0x00770077, 0x00770077, 0x00770077, 0x00077770, 0x00000000  @ tile 85
    .word 0x07700077, 0x07700077, 0x00770770, 0x00770770, 0x00077700, 0x00077700, 0x00007000, 0x00000000  @ tile 86
    .word 0x07707077, 0x07707077, 0x07707077, 0x07707077, 0x07707077, 0x00777770, 0x00770770, 0x00000000  @ tile 87
    .word 0x07000007, 0x07700077, 0x00770770, 0x00077700, 0x00077700, 0x00770770, 0x07700077, 0x00000000  @ tile 88
    .word 0x07700770, 0x07700770, 0x07700770, 0x00777700, 0x00077000, 0x00077000, 0x00077000, 0x00000000  @ tile 89
    .word 0x07777777, 0x00770000, 0x00077000, 0x00007700, 0x00000770, 0x00000077, 0x07777777, 0x00000000  @ tile 90
    .word 0x00007777, 0x00000077, 0x00000077, 0x00000077, 0x00000077, 0x00000077, 0x00007777, 0x00000000  @ tile 91
    .word 0x07700770, 0x07700770, 0x77777777, 0x00077000, 0x77777777, 0x00077000, 0x00077000, 0x00000000  @ tile 92
    .word 0x07777000, 0x07700000, 0x07700000, 0x07700000, 0x07700000, 0x07700000, 0x07777000, 0x00000000  @ tile 93
    .word 0x00077700, 0x00770770, 0x00700070, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 94
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x07777777, 0x00000000  @ tile 95
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 96
    .word 0x00000000, 0x00000000, 0x07777700, 0x07700770, 0x07700770, 0x07770770, 0x07707700, 0x00000000  @ tile 97
    .word 0x00000770, 0x00000770, 0x00777770, 0x07700770, 0x07700770, 0x07700770, 0x00777770, 0x00000000  @ tile 98
    .word 0x00000000, 0x00000000, 0x00777700, 0x07700770, 0x00000770, 0x07700770, 0x00777700, 0x00000000  @ tile 99
    .word 0x07700000, 0x07700000, 0x07777700, 0x07700770, 0x07700770, 0x07700770, 0x07777700, 0x00000000  @ tile 100
    .word 0x00000000, 0x00000000, 0x00777700, 0x07700770, 0x07777770, 0x00000770, 0x00777700, 0x00000000  @ tile 101
    .word 0x07770000, 0x00077000, 0x07777770, 0x00077000, 0x00077000, 0x00077000, 0x00077000, 0x00000000  @ tile 102
    .word 0x00000000, 0x00000000, 0x00777700, 0x07700770, 0x07700770, 0x07777700, 0x07700000, 0x00777770  @ tile 103
    .word 0x00000770, 0x00000770, 0x00000770, 0x00777770, 0x07700770, 0x07700770, 0x07700770, 0x00000000  @ tile 104
    .word 0x00077000, 0x00077000, 0x00000000, 0x00077000, 0x00077000, 0x00077000, 0x00077000, 0x00000000  @ tile 105
    .word 0x00770000, 0x00770000, 0x00000000, 0x00770000, 0x00770000, 0x00770000, 0x00770077, 0x00077770  @ tile 106
    .word 0x00000077, 0x07700077, 0x00770077, 0x00077777, 0x00077777, 0x00770077, 0x07700077, 0x00000000  @ tile 107
    .word 0x00077000, 0x00077000, 0x00077000, 0x00077000, 0x00077000, 0x00077000, 0x00077000, 0x00000000  @ tile 108
    .word 0x00000000, 0x00000000, 0x00777777, 0x07707077, 0x07707077, 0x07707077, 0x07707077, 0x00000000  @ tile 109
    .word 0x00000000, 0x00000000, 0x00777770, 0x07700770, 0x07700770, 0x07700770, 0x07700770, 0x00000000  @ tile 110
    .word 0x00000000, 0x00000000, 0x00777700, 0x07700770, 0x07700770, 0x07700770, 0x00777700, 0x00000000  @ tile 111
    .word 0x00000000, 0x00000000, 0x00777770, 0x07700770, 0x07700770, 0x00777770, 0x00000770, 0x00000770  @ tile 112
    .word 0x00000000, 0x00000000, 0x07777700, 0x07700770, 0x07700770, 0x07777700, 0x07700000, 0x07700000  @ tile 113
    .word 0x00000000, 0x00000000, 0x00707700, 0x00077700, 0x00007700, 0x00007700, 0x00007700, 0x00000000  @ tile 114
    .word 0x00000000, 0x00000000, 0x00777700, 0x00000770, 0x00777700, 0x07700000, 0x00777700, 0x00000000  @ tile 115
    .word 0x00000000, 0x00077000, 0x00777700, 0x00077000, 0x00077000, 0x00077000, 0x00770000, 0x00000000  @ tile 116
    .word 0x00000000, 0x00000000, 0x07700770, 0x07700770, 0x07700770, 0x07700770, 0x07777700, 0x00000000  @ tile 117
    .word 0x00000000, 0x00000000, 0x07700770, 0x07700770, 0x07700770, 0x00777700, 0x00077000, 0x00000000  @ tile 118
    .word 0x00000000, 0x00000000, 0x77077077, 0x77077077, 0x77077077, 0x77077077, 0x07777770, 0x00000000  @ tile 119
    .word 0x00000000, 0x00000000, 0x07700770, 0x00777700, 0x00077000, 0x00777700, 0x07700770, 0x00000000  @ tile 120
    .word 0x00000000, 0x00000000, 0x07700770, 0x07700770, 0x07700770, 0x07777700, 0x07700000, 0x00777770  @ tile 121
    .word 0x00000000, 0x00000000, 0x07777770, 0x00770000, 0x00077000, 0x00007700, 0x07777770, 0x00000000  @ tile 122
    .word 0x00077700, 0x00000770, 0x00000770, 0x00000777, 0x00000770, 0x00000770, 0x00077700, 0x00000000  @ tile 123
    .word 0x00007000, 0x00007000, 0x00007000, 0x00007000, 0x00007000, 0x00007000, 0x00007000, 0x00000000  @ tile 124
    .word 0x00077700, 0x00770000, 0x00770000, 0x07770000, 0x00770000, 0x00770000, 0x00077700, 0x00000000  @ tile 125
    .word 0x07707700, 0x00777770, 0x00077077, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 126
    .word 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000  @ tile 127
    .incbin "roms/2343.gba", 0x1CCE2B0, 0x6B0
```

080fa724..080fa72c 和 080fb198..080fb1a0 传 06010000、09ccd2b0、16、8。tile_2d_row_copy 在 asm/21_font_title_scene.s:7037..7067 每行读 16×32 B，源加 0x200，目标加 0x400，八行源范围恰为 [09ccd2b0,09cce2b0)。原有 0x80 B 加 0xf80 B 共 4096 B，尾部 0x6b0 仍从既有 pack_scene_bg_tile_ptrs 开始。全 ROM 对该图块范围只命中基址三处 080f5aec、080fa7bc、080fb2ec，第二 tile 的既有 CARD_OVERLAY_TILE_SRC 五处 0801dab8、080c075c、080c7940、080cca2c、080df070，另有三个素材窗口。08826146→09ccd318 位于卡图，08211331→09ccdd19 位于 asm/24_libc_runtime.s:10077 数据，09eeda07→09cce26a 位于尾部。tile-before.json 核实后三者的目标没有原生入边，也无独立单位。仅更新本段两处基址池和 GNU 实体行，保留所有内部原生定义、USER ID 和旧边。

R8 证据为 080fa6d4 与 080fb194 调用的调色板上传路径，080f5aa2 与 080f5ac4 指定 name_o_palette_data。项目 export_ui_sheets.render_sheet_4bpp 解码的 r8-tiles.png 显示符号、色块、标点、十进制数字及大小写拉丁字母。源 4096 B SHA256 为 f4c929124e1ac4d4ba7d8285b62a8ade0cc29429ce77b4f7d730fab69d77564f。OBJ 每行有 32 个 tile 号，映射 0x60..69 对应源行 3 的数字，0x81..86 对应源行 4 的 A..F，行列均从零开始。

### asm/rom.s，旧 0x1E4F588 长 0x119C

```asm
sio_test_title:
    .byte 0x81, 0x79, 0x92, 0xca, 0x90, 0x4d, 0x83, 0x65, 0x83, 0x58, 0x83, 0x67, 0x81, 0x7a
    .zero 2
sio_test_initializing:
    .byte 0x92, 0xca, 0x90, 0x4d, 0x8f, 0x89, 0x8a, 0xfa, 0x89, 0xbb, 0x92, 0x86, 0x81, 0x63
    .zero 2
sio_test_init_received:
    .byte 0x8f, 0x89, 0x8a, 0xfa, 0x89, 0xbb, 0x8e, 0xf3, 0x90, 0x4d, 0x81, 0x49
    .zero 4
sio_test_peer_not_found:
    .byte 0x91, 0x8a, 0x8e, 0xe8, 0x82, 0xaa, 0x8c, 0xa9, 0x82, 0xc2, 0x82, 0xa9, 0x82, 0xe8, 0x82, 0xdc, 0x82, 0xb9, 0x82, 0xf1, 0x81, 0x63
    .zero 2
sio_test_timeout:
    .byte 0x83, 0x5e, 0x83, 0x43, 0x83, 0x80, 0x83, 0x41, 0x83, 0x45, 0x83, 0x67, 0x81, 0x49
    .zero 2
    .incbin "roms/2343.gba", 0x1E4F5E0, 0x804
user_support_title:
    .byte 0x83, 0x86, 0x81, 0x5b, 0x83, 0x55, 0x81, 0x5b, 0x83, 0x54, 0x83, 0x7c, 0x81, 0x5b, 0x83, 0x67, 0x81, 0x99, 0x83, 0x7e
    .zero 4
user_support_receive_recipes:
    .byte 0x91, 0x53, 0x83, 0x8c, 0x83, 0x56, 0x83, 0x73, 0x8e, 0xf3, 0x90, 0x4d
    .zero 4
user_support_receive_current_deck:
    .byte 0x8c, 0xbb, 0x83, 0x66, 0x83, 0x62, 0x83, 0x4c, 0x8e, 0xf3, 0x90, 0x4d
    .zero 4
user_support_give_card:
    .byte 0x8e, 0x77, 0x92, 0xe8, 0x83, 0x4a, 0x81, 0x5b, 0x83, 0x68, 0x91, 0xa1, 0x92, 0xe6
    .zero 2
user_support_take_card:
    .byte 0x8e, 0x77, 0x92, 0xe8, 0x83, 0x4a, 0x81, 0x5b, 0x83, 0x68, 0x8b, 0xad, 0x92, 0x44
    .zero 2
user_support_give_all_cards:
    .byte 0x91, 0x53, 0x83, 0x4a, 0x81, 0x5b, 0x83, 0x68, 0x91, 0xa1, 0x92, 0xe6
    .zero 4
user_support_unlock_challenges:
    .byte 0x83, 0x60, 0x83, 0x83, 0x83, 0x8c, 0x83, 0x93, 0x83, 0x57, 0x91, 0x53, 0x95, 0x94, 0x8f, 0x6f, 0x82, 0xb7
    .zero 2
user_support_give_dp:
    .byte 0x82, 0x63, 0x82, 0x6f, 0x91, 0xa1, 0x92, 0xe6
    .zero 4
user_support_communicating:
    .byte 0x92, 0xca, 0x90, 0x4d, 0x92, 0x86, 0x81, 0x63
    .zero 4
    .incbin "roms/2343.gba", 0x1E4FE78, 0x8AC
```

保留每串原始 Shift-JIS 数据及含结尾 NUL 的实际零字节数。首组 [09e4f588,09e4f5e0) 为 88 B，第二组 [09e4fde4,09e4fe78) 为 148 B，保留中间 0x804 和尾部 0x8ac。09e4f5e0 是既有 inc/nitro/g2_oam.h，09e4fe78 是下一个独立字符串，指针 080fb988。14 个首址各有且仅有下表一条直接 ROM 指针。另两处窗口 081472f3→09e4fe20 和 0833ff32→09e4fdf6 位于 asm/24_libc_runtime.s:7838 和 10479 的原始数据，分别落在日文串内部。二者均无目标原生边、定义或消费，逐字节保留。

|首址|指针槽|原文|终止与对齐零字节数|
|---|---|---|---:|
|09e4f588|080fa7cc|【通信テスト】|2|
|09e4f598|080fa894|通信初期化中…|2|
|09e4f5a8|080fa900|初期化受信！|4|
|09e4f5b8|080fa98c|相手が見つかりません…|2|
|09e4f5d0|080fabf8|タイムアウト！|2|
|09e4fde4|080fb2f8|ユーザーサポート☆ミ|4|
|09e4fdfc|080fb2fc|全レシピ受信|4|
|09e4fe0c|080fb300|現デッキ受信|4|
|09e4fe1c|080fb304|指定カード贈呈|2|
|09e4fe2c|080fb308|指定カード強奪|2|
|09e4fe3c|080fb30c|全カード贈呈|4|
|09e4fe4c|080fb310|チャレンジ全部出す|2|
|09e4fe60|080fb314|ＤＰ贈呈|4|
|09e4fe6c|080fb31c|通信中…|4|

09e4f588 原生未定义，另 13 个开头各有原生 /dword。只增加 14 个 USER 主标签，保留既有类型、边和未定义间隙。原有 14 条 PARAM 包括 09e4fde4 的两个，新增指针只来自槽账本。文本的正式定义仅在 asm/rom.s。

### asm/rom.s，旧 0x1E5FA04 长 0x54

```asm
sio_test_hex_digit_tiles:
    .hword 0x0060, 0x0061, 0x0062, 0x0063, 0x0064, 0x0065, 0x0066, 0x0067
    .hword 0x0068, 0x0069, 0x0081, 0x0082, 0x0083, 0x0084, 0x0085, 0x0086
sio_test_page_handlers:
    .word return_sio_test_page_ready+1
    .word init_sio_test_display+1
    .word tick_sio_test_frame+1
    .word tick_sio_test_fade_out+1
    .word 0
user_support_page_handlers:
    .word init_user_support_page+1
    .word tick_pack_scene_sio_and_controls+1
    .word tick_pack_fadein_with_stats+1
    .word 0
    .incbin "roms/2343.gba", 0x1E5FA48, 0x10
```

09e5fa04..09e5fa23 恰 16 个 u16。080fa53e 取基址，080fa548..080fa550 将低四位乘二再读半字，080fa558 右移四位后再走一次。唯一物理基址来自 080fa56c。保留原生首 /dword 与 080fa550 的 ANALYSIS DATA，其余字节保持现状。新增首 USER 主名 sio_test_hex_digit_tiles。09e5fa24 的唯一物理基址来自 080facb4。09e5fa38 的唯一物理基址来自 080fb6a0，080fb63a..080fb654 按页号×4 查表并测试 NULL，首项指到本段 080fb134。按同一已证结构切到下一独立表 09e5fa48 为止，后两函数沿用既有入口。按 asm/21_font_title_scene.s:16031,16041–16044,16083 和 extra-before.json，段外取址槽 080fb6a0 原无出边，仅新增 080fb6a0→09e5fa38 的 operand 0、primary、USER_DEFINED DATA，GNU 写 .word user_support_page_handlers。保留 DEFAULT 动态主名 DWORD_080fb6a0、ID 4611686018562635424、/dword、原值 0x09e5fa38、来自 080fb63a 的 operand 1 主 DEFAULT READ 和其余原有属性。该外部边单列，段内 143 槽不变。09e5fa48 已是独立 /dword，有 080fbae6 DATA 与 080fbad2 PARAM，ROM 基址指针来自 080fbb40。其后 09e5fa58 已为预组数据。

在全空的 [09e5fa24,09e5fa48) 建 9 个 /dword。首址 09e5fa24、09e5fa38 各增同名 USER 主标签 sio_test_page_handlers、user_support_page_handlers。前表 4 个、后表 3 个非空槽逐项增加 operand 0 primary USER_DEFINED DATA 至原奇值。两零槽无边。9 单元均无 EOL。不新增 CALL、偶址 label 或函数。下表首行是既有 card_browser_page_handlers 第四项，asm/rom.s:2558 仅同步函数名，原生 09e5f9fc→080fa419 的 USER DATA 不动。

|表槽|原始 u32|偶入口|GNU 表达式|原生动作|
|---|---|---|---|---|
|09e5f9fc|080fa419|080fa418|tick_card_browser_fade_out+1|原 DATA 保留|
|09e5fa24|080fa689|080fa688|return_sio_test_page_ready+1|DATA 到奇址|
|09e5fa28|080fa68d|080fa68c|init_sio_test_display+1|DATA 到奇址|
|09e5fa2c|080fa7e5|080fa7e4|tick_sio_test_frame+1|DATA 到奇址|
|09e5fa30|080fac2d|080fac2c|tick_sio_test_fade_out+1|DATA 到奇址|
|09e5fa34|00000000|-|0|零哨兵|
|09e5fa38|080fb135|080fb134|init_user_support_page+1|DATA 到奇址|
|09e5fa3c|080fb351|080fb350|tick_pack_scene_sio_and_controls+1|DATA 到奇址|
|09e5fa40|080fb615|080fb614|tick_pack_fadein_with_stats+1|DATA 到奇址|
|09e5fa44|00000000|-|0|零哨兵|

其他 ROM 目标 098169b8、09e5f854、09e5f9f0 对应现有 card_stats_table、font_jp_base_table、card_browser_page_handlers，保持实体和定义。080fa571 是现有函数 080fa570 的 Thumb 回调，080fa852 的 ANALYSIS PARAM 保留。080fa890 补一条 DATA 至奇值，GNU 为 receive_sio_test_payload+1。

## 四、R1-R3 字槽

143 个 DEFAULT 槽逐址改为唯一 USER 主名，ASCII EOL 逐行列出。147 个直接 LDR 均由 ROM 重新计算并与原生 READ 一致。REF_ADD 54 个新增 operand 0、primary USER_DEFINED DATA 到原值，REF_REUSE 27 个保留原 DATA 的全部属性。EQ_REUSE 43 个复用 10 个已有 equate，EQ_NEW 19 个绑定 11 个新增数值 equate。所有 equate 引用都在 operand 0。各原单元类型、全部已有边和既有实体标签保持。GNU 数字回填限按表逐址匹配原值与已审表达式，直接 LDR 操作数只同步新槽名。

|槽地址|原生旧主名|u32|动作|目标|GNU 表达式|新槽名|LDR PC|ASCII EOL|
|---|---|---|---|---|---|---|---|---|
|080fa3fc|DWORD_080fa3fc|0x02029eb0|REF_ADD|02029eb0|gVijaState|lit_gvijastate_a3fc|080fa3b2|Take the selected u16 card index from the shared scene area.|
|080fa400|DWORD_080fa400|0x03005850|REF_REUSE|03005850|pack_ui_state|lit_pack_ui_state_a400|080fa3b6|Pass the existing UI workspace as argument r2 to the card information page.|
|080fa404|DWORD_080fa404|0x02029ec0|REF_REUSE|02029ec0|gDemoState|lit_gdemostate_a404|080fa3b8|Pass the shared display workspace as argument r3 to the card information page.|
|080fa408|DWORD_080fa408|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_a408|080fa3c8|Shared state base for the parent page and embedded step fields.|
|080fa40c|DWORD_080fa40c|0xffc03fff|EQ_REUSE|-|NAME_INPUT_PAGE_STATE_CLEAR|lit_name_input_page_state_clear_a40c|080fa3de|Clear bits 21:14 in the parent page word at gPrng+0x204.|
|080fa410|DWORD_080fa410|0x00000206|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|lit_gprng_pack_page_high_u16_offset_a410|080fa3e6|Halfword at gPrng+0x206 holding the page step in bits 13:6.|
|080fa414|DWORD_080fa414|0xffffc03f|EQ_REUSE|-|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_a414|080fa3ea|Clear bits 13:6 in the shared step halfword at gPrng+0x206.|
|080fa4a0|DWORD_080fa4a0|0x09e5f9f0|REF_REUSE|09e5f9f0|card_browser_page_handlers|lit_card_browser_page_handlers_a4a0|080fa43a|Four card browser Thumb callbacks followed by a null sentinel.|
|080fa4a4|DWORD_080fa4a4|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_a4a4|080fa43c|Shared IWRAM base for page state and input.|
|080fa4a8|DWORD_080fa4a8|0xffc03fff|EQ_REUSE|-|NAME_INPUT_PAGE_STATE_CLEAR|lit_name_input_page_state_clear_a4a8|080fa46a|Clear bits 21:14 in the parent page word at gPrng+0x204.|
|080fa4ac|DWORD_080fa4ac|0x00000206|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|lit_gprng_pack_page_high_u16_offset_a4ac|080fa472|Halfword at gPrng+0x206 holding the page step in bits 13:6.|
|080fa4b0|DWORD_080fa4b0|0xffffc03f|EQ_REUSE|-|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_a4b0|080fa476|Clear bits 13:6 in the shared step halfword at gPrng+0x206.|
|080fa4b4|DWORD_080fa4b4|0x00000207|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U8_OFFSET|lit_gprng_pack_page_high_u8_offset_a4b4|080fa47e|Low two counter bits in byte +0x207 bits 7:6. Byte +0x208 holds the high six.|
|080fa56c|DAT_080fa56c|0x09e5fa04|REF_ADD|09e5fa04|sio_test_hex_digit_tiles|lit_sio_test_hex_digit_tiles_a56c|080fa53e|Sixteen halfword tile numbers indexed by each of the two low nibbles.|
|080fa5bc|DAT_080fa5bc|0x02029eb0|REF_ADD|02029eb0|gVijaState|lit_gvijastate_a5bc|080fa572|Communication test context with the reentry flag at +0xe and the receive buffer at +0x12.|
|080fa5c0|PTR_gPrng_080fa5c0|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_a5c0|080fa596|Read the SIO session pointer at gPrng+0x1c0.|
|080fa5c4|DAT_080fa5c4|0x00000584|EQ_REUSE|-|SIO_QUEUE_STATUS_FLAGS_OFFSET|lit_sio_queue_status_flags_offset_a5c4|080fa5a0|Session status byte offset. Test bit 0 of the link flags.|
|080fa5ec|DAT_080fa5ec|0x00005731|EQ_NEW|-|SIO_TEST_INIT_MESSAGE|lit_sio_test_init_message_a5ec|080fa5dc|Compare the received opcode with 0x5731 and then with 0x5733.|
|080fa630|DAT_080fa630|0x00000914|EQ_NEW|-|SIO_TEST_WRITE_INDEX_OFFSET|lit_sio_test_write_index_offset_a630|080fa5fe|Byte offset of the producer index for 256 eight-byte peer records.|
|080fa634|DAT_080fa634|0x02029eb0|REF_ADD|02029eb0|gVijaState|lit_gvijastate_a634|080fa61c|Clear the reentry bit at communication test context offset 0xe.|
|080fa67c|DAT_080fa67c|0x02006ed0|REF_ADD|02006ed0|gFontJpCtx|lit_gfontjpctx_a67c|080fa644|Font context for drawing the message with font_jp_base_table entry 1.|
|080fa680|PTR_font_jp_base_table_080fa680|0x09e5f854|REF_REUSE|09e5f854|font_jp_base_table|lit_font_jp_base_table_a680|080fa654|Select the second font pointer using bit 1 of the updated context flags.|
|080fa684|DAT_080fa684|0x06005c00|REF_ADD|06005c00|SIO_TEST_STATUS_BG_TILES|lit_sio_test_status_bg_tiles_a684|080fa66e|BG character VRAM for the communication test status line buffer.|
|080fa6bc|DWORD_080fa6bc|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_a6bc|080fa68e|Shared IWRAM base for page state and input.|
|080fa6c0|DWORD_080fa6c0|0x00000206|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|lit_gprng_pack_page_high_u16_offset_a6c0|080fa690|Halfword at gPrng+0x206 holding the page step in bits 13:6.|
|080fa714|DWORD_080fa714|0x02029ec0|REF_REUSE|02029ec0|gDemoState|lit_gdemostate_a714|080fa6c8|Shared display workspace passed to the display-context installer.|
|080fa718|DWORD_080fa718|0x03005850|REF_REUSE|03005850|pack_ui_state|lit_pack_ui_state_a718|080fa6ce|OBJ shadow workspace passed to reset_obj_palette_vram_and_list.|
|080fa71c|DWORD_080fa71c|0x04000008|REF_REUSE|04000008|BG0CNT|lit_bg0cnt_a71c|080fa6f4|Write BG0 control value 5 during display setup.|
|080fa720|DWORD_080fa720|0xffffc03f|EQ_REUSE|-|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_a720|080fa708|Clear bits 13:6 in the shared step halfword at gPrng+0x206.|
|080fa7b8|DWORD_080fa7b8|0x06010000|REF_ADD|06010000|OBJ_TILE_VRAM_BASE|lit_obj_tile_vram_base_a7b8|080fa724|First OBJ tile row. Each of the eight rows starts 0x400 bytes after the last.|
|080fa7bc|DWORD_080fa7bc|0x09ccd2b0|REF_ADD|09ccd2b0|name_o_shared_tiles|lit_name_o_shared_tiles_a7bc|080fa726|Copy 16 tiles per source row for eight rows into OBJ VRAM.|
|080fa7c0|DWORD_080fa7c0|0x02006ed0|REF_ADD|02006ed0|gFontJpCtx|lit_gfontjpctx_a7c0|080fa754|Font context for drawing the message with font_jp_base_table entry 1.|
|080fa7c4|DWORD_080fa7c4|0x09e5f854|REF_REUSE|09e5f854|font_jp_base_table|lit_font_jp_base_table_a7c4|080fa764|Select the second font pointer using bit 1 of the updated context flags.|
|080fa7c8|DWORD_080fa7c8|0x00008406|EQ_NEW|-|SIO_TEST_TITLE_STYLE_FIRST|lit_sio_test_title_style_first_a7c8|080fa772|First packed glyph style for the communication test heading.|
|080fa7cc|DWORD_080fa7cc|0x09e4f588|REF_ADD|09e4f588|sio_test_title|lit_sio_test_title_a7cc|080fa774|Communication test heading drawn twice with different packed styles.|
|080fa7d0|DWORD_080fa7d0|0x00000401|EQ_NEW|-|SIO_TEST_TITLE_STYLE_SECOND|lit_sio_test_title_style_second_a7d0|080fa780|Second packed glyph style for the communication test heading.|
|080fa7d4|DWORD_080fa7d4|0x06004400|REF_ADD|06004400|SIO_MENU_BG_TEXT_TILES|lit_sio_menu_bg_text_tiles_a7d4|080fa78c|BG character VRAM for text mapped from tile 0x20 in character block 1.|
|080fa7d8|DWORD_080fa7d8|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_a7d8|080fa794|Shared IWRAM base for page state and input.|
|080fa7dc|DWORD_080fa7dc|0x00000206|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|lit_gprng_pack_page_high_u16_offset_a7dc|080fa796|Halfword at gPrng+0x206 holding the page step in bits 13:6.|
|080fa7e0|DWORD_080fa7e0|0xffffc03f|EQ_REUSE|-|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_a7e0|080fa7a8|Clear bits 13:6 in the shared step halfword at gPrng+0x206.|
|080fa80c|PTR_gPrng_080fa80c|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_a80c|080fa7ec|Shared IWRAM base for page state and input.|
|080fa810|DAT_080fa810|0x00000206|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|lit_gprng_pack_page_high_u16_offset_a810|080fa7ee|Halfword at gPrng+0x206 holding the page step in bits 13:6.|
|080fa814|DAT_080fa814|0x080fa818|REF_ADD|080fa818|switchD_080fa808__switchdataD_080fa818|lit_switchd_080fa808__switchdatad_080fa818_a814|080fa802|Twelve even case targets indexed by the communication test step before MOV PC.|
|080fa884|DAT_080fa884|0x02029eb0|REF_ADD|02029eb0|gVijaState|lit_gvijastate_a884|080fa848|Start of the communication test context cleared before link setup.|
|080fa888|DAT_080fa888|0x00000918|EQ_NEW|-|SIO_TEST_WORK_BYTES|lit_sio_test_work_bytes_a888|080fa84a|Clear the 0x918-byte communication test area before session setup.|
|080fa88c|DAT_080fa88c|0x0202a7d0|REF_ADD|0202a7d0|gSioTestSession|lit_gsiotestsession_a88c|080fa850|Install the communication test session with its receive callback.|
|080fa890|DAT_080fa890|0x080fa571|REF_ADD|080fa571|receive_sio_test_payload+1|lit_receive_sio_test_payload_a890|080fa852|Thumb callback passed in r1 to setup_sio_link_session.|
|080fa894|DAT_080fa894|0x09e4f598|REF_ADD|09e4f598|sio_test_initializing|lit_sio_test_initializing_a894|080fa858|Show that link initialization is in progress.|
|080fa898|PTR_gPrng_080fa898|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_a898|080fa85e|Shared IWRAM base for page state and input.|
|080fa89c|DAT_080fa89c|0x00000207|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U8_OFFSET|lit_gprng_pack_page_high_u8_offset_a89c|080fa860|Low two counter bits in byte +0x207 bits 7:6. Byte +0x208 holds the high six.|
|080fa8a0|DAT_080fa8a0|0x00000206|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|lit_gprng_pack_page_high_u16_offset_a8a0|080fa87c|Halfword at gPrng+0x206 holding the page step in bits 13:6.|
|080fa8bc|DAT_080fa8bc|0x00005731|EQ_NEW|-|SIO_TEST_INIT_MESSAGE|lit_sio_test_init_message_a8bc|080fa8a6|Communication test handshake opcode.|
|080fa8c0|PTR_gPrng_080fa8c0|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_a8c0|080fa8b2|Shared IWRAM base for page state and input.|
|080fa8c4|DAT_080fa8c4|0x00000206|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|lit_gprng_pack_page_high_u16_offset_a8c4|080fa8b4|Halfword at gPrng+0x206 holding the page step in bits 13:6.|
|080fa8fc|DAT_080fa8fc|0x02029eb0|REF_ADD|02029eb0|gVijaState|lit_gvijastate_a8fc|080fa8c8|Test bit 0 of the context to detect an initialization or input message.|
|080fa900|DAT_080fa900|0x09e4f5a8|REF_ADD|09e4f5a8|sio_test_init_received|lit_sio_test_init_received_a900|080fa8d4|Show that initialization data arrived.|
|080fa904|PTR_gPrng_080fa904|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_a904|080fa8da|Shared IWRAM base for page state and input.|
|080fa908|DAT_080fa908|0x00000206|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|lit_gprng_pack_page_high_u16_offset_a908|080fa8dc|Halfword at gPrng+0x206 holding the page step in bits 13:6.|
|080fa90c|DAT_080fa90c|0xffffc03f|EQ_REUSE|-|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_a90c|080fa8ee|Clear bits 13:6 in the shared step halfword at gPrng+0x206.|
|080fa988|DAT_080fa988|0x00000207|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U8_OFFSET|lit_gprng_pack_page_high_u8_offset_a988|080fa910|Low two counter bits in byte +0x207 bits 7:6. Byte +0x208 holds the high six.|
|080fa98c|DAT_080fa98c|0x09e4f5b8|REF_ADD|09e4f5b8|sio_test_peer_not_found|lit_sio_test_peer_not_found_a98c|080fa95e|Show that no peer was found after the retry counter exceeded 240.|
|080fa990|DAT_080fa990|0x00000206|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|lit_gprng_pack_page_high_u16_offset_a990|080fa964|Halfword at gPrng+0x206 holding the page step in bits 13:6.|
|080fa994|DAT_080fa994|0xffffc03f|EQ_REUSE|-|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_a994|080fa968|Clear bits 13:6 in the shared step halfword at gPrng+0x206.|
|080fa9b0|DAT_080fa9b0|0x00005731|EQ_NEW|-|SIO_TEST_INIT_MESSAGE|lit_sio_test_init_message_a9b0|080fa9a2|Communication test handshake opcode.|
|080faa1c|DAT_080faa1c|0x00000207|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U8_OFFSET|lit_gprng_pack_page_high_u8_offset_aa1c|080fa9b4|Low two counter bits in byte +0x207 bits 7:6. Byte +0x208 holds the high six.|
|080faa20|DAT_080faa20|0x00000206|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|lit_gprng_pack_page_high_u16_offset_aa20|080faa00|Halfword at gPrng+0x206 holding the page step in bits 13:6.|
|080faa24|DAT_080faa24|0xffffc03f|EQ_REUSE|-|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_aa24|080faa12|Clear bits 13:6 in the shared step halfword at gPrng+0x206.|
|080faa38|DAT_080faa38|0x00000206|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|lit_gprng_pack_page_high_u16_offset_aa38|080faa28|Halfword at gPrng+0x206 holding the page step in bits 13:6.|
|080faa3c|DAT_080faa3c|0xffffc03f|EQ_REUSE|-|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_aa3c|080faa2c|Clear bits 13:6 in the shared step halfword at gPrng+0x206.|
|080fabe4|DAT_080fabe4|0x02029eb0|REF_ADD|02029eb0|gVijaState|lit_gvijastate_abe4|080faa40|Consume queued peer positions and input from the communication test context.|
|080fabe8|DAT_080fabe8|0x00000914|EQ_NEW|-|SIO_TEST_WRITE_INDEX_OFFSET|lit_sio_test_write_index_offset_abe8|080faa42|Byte offset of the producer index for 256 eight-byte peer records.|
|080fabec|DAT_080fabec|0x00000915|EQ_NEW|-|SIO_TEST_READ_INDEX_OFFSET|lit_sio_test_read_index_offset_abec|080faa46|Byte offset of the consumer index for 256 eight-byte peer records.|
|080fabf0|DAT_080fabf0|0x00005733|EQ_NEW|-|SIO_TEST_INPUT_MESSAGE|lit_sio_test_input_message_abf0|080fab22|Eight-byte input message with X, Y and the key mask after the opcode.|
|080fabf4|DAT_080fabf4|0x00000584|EQ_REUSE|-|SIO_QUEUE_STATUS_FLAGS_OFFSET|lit_sio_queue_status_flags_offset_abf4|080fab9e|Session status byte offset. Test bit 0 of the link flags.|
|080fabf8|DAT_080fabf8|0x09e4f5d0|REF_ADD|09e4f5d0|sio_test_timeout|lit_sio_test_timeout_abf8|080fabac|Show the timeout message when session status bit 0 is set.|
|080fabfc|DAT_080fabfc|0x00000206|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|lit_gprng_pack_page_high_u16_offset_abfc|080fabb2|Halfword at gPrng+0x206 holding the page step in bits 13:6.|
|080fac00|DAT_080fac00|0xffffc03f|EQ_REUSE|-|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_ac00|080fabb6|Clear bits 13:6 in the shared step halfword at gPrng+0x206.|
|080fac04|DAT_080fac04|0x00000207|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U8_OFFSET|lit_gprng_pack_page_high_u8_offset_ac04|080fabc6|Low two counter bits in byte +0x207 bits 7:6. Byte +0x208 holds the high six.|
|080facb4|DWORD_080facb4|0x09e5fa24|REF_ADD|09e5fa24|sio_test_page_handlers|lit_sio_test_page_handlers_acb4|080fac4e|Four communication test Thumb callbacks followed by a null sentinel.|
|080facb8|DWORD_080facb8|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_acb8|080fac50|Shared IWRAM base for page state and input.|
|080facbc|DWORD_080facbc|0xffc03fff|EQ_REUSE|-|NAME_INPUT_PAGE_STATE_CLEAR|lit_name_input_page_state_clear_acbc|080fac7e|Clear bits 21:14 in the parent page word at gPrng+0x204.|
|080facc0|DWORD_080facc0|0x00000206|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|lit_gprng_pack_page_high_u16_offset_acc0|080fac86|Halfword at gPrng+0x206 holding the page step in bits 13:6.|
|080facc4|DWORD_080facc4|0xffffc03f|EQ_REUSE|-|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_acc4|080fac8a|Clear bits 13:6 in the shared step halfword at gPrng+0x206.|
|080facc8|DWORD_080facc8|0x00000207|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U8_OFFSET|lit_gprng_pack_page_high_u8_offset_acc8|080fac92|Low two counter bits in byte +0x207 bits 7:6. Byte +0x208 holds the high six.|
|080fad78|DAT_080fad78|0x02039eb0|REF_ADD|02039eb0|gSceneWorkArea|lit_gsceneworkarea_ad78|080fad16|User support context containing menu selection, link step, progress and action parameters.|
|080fad7c|DAT_080fad7c|0x000040c0|EQ_REUSE|-|OAM_PACKED_WIDE_64X32_ATTR|lit_oam_packed_wide_64x32_attr_ad7c|080fad22|Packed shape and size passed in r1 for a 64 by 32 OBJ.|
|080fad80|PTR_gPrng_080fad80|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_ad80|080fad3e|Use bits 5:4 of the halfword at gPrng+0x20c to select a cursor tile.|
|080fae1c|DAT_080fae1c|0x02039eb0|REF_ADD|02039eb0|gSceneWorkArea|lit_gsceneworkarea_ae1c|080fad9a|User support context containing menu selection, link step, progress and action parameters.|
|080fae20|PTR_card_stats_table_080fae20|0x098169b8|REF_REUSE|098169b8|card_stats_table|lit_card_stats_table_ae20|080fada6|Read the first two halfwords of each selected 22-byte card record.|
|080fae44|PTR_gPrng_080fae44|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_ae44|080fae28|Read the SIO session pointer at gPrng+0x1c0 before receiving a reply.|
|080fae48|DAT_080fae48|0x00000584|EQ_REUSE|-|SIO_QUEUE_STATUS_FLAGS_OFFSET|lit_sio_queue_status_flags_offset_ae48|080fae32|Session status byte offset. Test bit 0 of the link flags.|
|080fae70|DAT_080fae70|0x02039ebc|REF_ADD|02039ebc|gUserSupportReply|lit_gusersupportreply_ae70|080fae4c|Receive buffer at gSceneWorkArea+0xc. The first u16 is the reply opcode.|
|080fae90|DAT_080fae90|0x0000ffff|EQ_NEW|-|USER_SUPPORT_CURRENT_DECK_INDEX|lit_user_support_current_deck_index_ae90|080fae86|Special index for the current deck following a type 4 reply.|
|080faea4|DAT_080faea4|0x02001250|REF_ADD|02001250|gCampaignSpriteCtxBase|lit_gcampaignspritectxbase_aea4|080fae9e|First saved deck recipe. Add 0x118 times the received index in 0..59.|
|080faeb8|DAT_080faeb8|0x02001138|REF_ADD|02001138|gCardListDisplayBuf|lit_gcardlistdisplaybuf_aeb8|080faea8|Current-deck destination for the special reply index 0xffff.|
|080faef4|DAT_080faef4|0xffc03fff|EQ_NEW|-|USER_SUPPORT_RECIPE_INDEX_CLEAR_MASK|lit_user_support_recipe_index_clear_mask_aef4|080faec2|Replace the progress byte in gSceneWorkArea bits 21:14 with the reply index.|
|080faef8|DAT_080faef8|0x02039eb0|REF_ADD|02039eb0|gSceneWorkArea|lit_gsceneworkarea_aef8|080faeca|User support context containing menu selection, link step, progress and action parameters.|
|080faf14|DAT_080faf14|0x0000ffff|EQ_NEW|-|USER_SUPPORT_CURRENT_DECK_INDEX|lit_user_support_current_deck_index_af14|080faefc|Special index for the current deck following a type 4 reply.|
|080faf34|DAT_080faf34|0x02039eb0|REF_ADD|02039eb0|gSceneWorkArea|lit_gsceneworkarea_af34|080faf1c|User support context containing menu selection, link step, progress and action parameters.|
|080faf7c|DAT_080faf7c|0x0201eb00|REF_ADD|0201eb00|gUserSupportSioSession|lit_gusersupportsiosession_af7c|080faf44|Session workspace for the user support link.|
|080faf80|PTR_gPrng_080faf80|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_af80|080faf4c|Shared IWRAM base for page state and input.|
|080faf84|DAT_080faf84|0x00000202|EQ_REUSE|-|GPRNG_STEP_IDX_OFF|lit_gprng_step_idx_off_af84|080faf4e|Offset of the shared step halfword reset when starting the link.|
|080faf88|DAT_080faf88|0xffffc03f|EQ_REUSE|-|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_af88|080faf52|Clear step bits 13:6 at gPrng+0x202 and reuse the mask for the user support link step.|
|080fafa8|PTR_gPrng_080fafa8|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_afa8|080faf8c|Shared IWRAM base for page state and input.|
|080fafac|DAT_080fafac|0xffffc03f|EQ_NEW|-|USER_SUPPORT_LINK_STEP_CLEAR_MASK|lit_user_support_link_step_clear_mask_afac|080fafa2|Clear bits 13:6 in the user support link step halfword at gSceneWorkArea.|
|080fafdc|DAT_080fafdc|0x0201eb00|REF_ADD|0201eb00|gUserSupportSioSession|lit_gusersupportsiosession_afdc|080fafb0|Base of the user support link session for clearing its receive timeout.|
|080fafe0|DAT_080fafe0|0x00000582|EQ_REUSE|-|SIO_RX_TIMEOUT_TICK_OFFSET|lit_sio_rx_timeout_tick_offset_afe0|080fafb2|Reset the receive timeout halfword while waiting for the link to become ready.|
|080fafe4|DAT_080fafe4|0x030003a0|REF_ADD|030003a0|gSioLinkWork|lit_gsiolinkwork_afe4|080fafb8|Read the low nibble of the link poll result in the existing SIO work area.|
|080fafe8|DAT_080fafe8|0x00000434|EQ_REUSE|-|SIO_LINK_POLL_RESULT_OFFSET|lit_sio_link_poll_result_offset_afe8|080fafba|Poll result offset in gSioLinkWork. Compare its low nibble with 3.|
|080fafec|DAT_080fafec|0xffffc03f|EQ_NEW|-|USER_SUPPORT_LINK_STEP_CLEAR_MASK|lit_user_support_link_step_clear_mask_afec|080fafd2|Clear bits 13:6 in the user support link step halfword at gSceneWorkArea.|
|080fb00c|DAT_080fb00c|0x080fb010|REF_ADD|080fb010|switchD_080fb00a__switchdataD_080fb010|lit_switchd_080fb00a__switchdatad_080fb010_b00c|080fb004|Seven even case targets indexed by the user support menu selection before MOV PC.|
|080fb048|DAT_080fb048|0x02039eb0|REF_ADD|02039eb0|gSceneWorkArea|lit_gsceneworkarea_b048|080fb038|User support context containing menu selection, link step, progress and action parameters.|
|080fb04c|DAT_080fb04c|0xffc03fff|EQ_NEW|-|USER_SUPPORT_RECIPE_INDEX_CLEAR_MASK|lit_user_support_recipe_index_clear_mask_b04c|080fb03c|Clear the progress byte in gSceneWorkArea bits 21:14 before requesting recipe zero.|
|080fb064|DAT_080fb064|0x02039eb0|REF_ADD|02039eb0|gSceneWorkArea|lit_gsceneworkarea_b064|080fb05c|Read the first card ID at offset 4 for the give-card request.|
|080fb078|DAT_080fb078|0x02039eb0|REF_ADD|02039eb0|gSceneWorkArea|lit_gsceneworkarea_b078|080fb06e|Read the first card ID at offset 4 for the take-card request.|
|080fb098|DAT_080fb098|0x02039eb0|REF_ADD|02039eb0|gSceneWorkArea|lit_gsceneworkarea_b098|080fb082|Read the selected row from the low nibble to form opcode 13 or 14.|
|080fb0e8|DAT_080fb0e8|0x02039eb0|REF_ADD|02039eb0|gSceneWorkArea|lit_gsceneworkarea_b0e8|080fb0b2,080fb0a2|Read the DP amount at offset 8 on row 6 and advance the shared link step after dispatch.|
|080fb0ec|DAT_080fb0ec|0xffffc03f|EQ_NEW|-|USER_SUPPORT_LINK_STEP_CLEAR_MASK|lit_user_support_link_step_clear_mask_b0ec|080fb0c2|Clear bits 13:6 in the user support link step halfword at gSceneWorkArea.|
|080fb118|DAT_080fb118|0xffffc03f|EQ_NEW|-|USER_SUPPORT_LINK_STEP_CLEAR_MASK|lit_user_support_link_step_clear_mask_b118|080fb104|Clear bits 13:6 in the user support link step halfword at gSceneWorkArea.|
|080fb2c8|PTR_gPrng_080fb2c8|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_b2c8|080fb13e,080fb2a8|Shared IWRAM base for page state and input.|
|080fb2cc|DAT_080fb2cc|0x00000206|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|lit_gprng_pack_page_high_u16_offset_b2cc|080fb140,080fb2aa|Halfword at gPrng+0x206 holding the page step in bits 13:6.|
|080fb2d0|DAT_080fb2d0|0x02039eb0|REF_ADD|02039eb0|gSceneWorkArea|lit_gsceneworkarea_b2d0|080fb156,080fb29a|User support context containing menu selection, link step, progress and action parameters.|
|080fb2d4|DAT_080fb2d4|0x0000040c|EQ_NEW|-|USER_SUPPORT_WORK_BYTES|lit_user_support_work_bytes_b2d4|080fb158|Clear the 0x40c-byte user support area including the receive buffer.|
|080fb2d8|PTR_BG0CNT_080fb2d8|0x04000008|REF_REUSE|04000008|BG0CNT|lit_bg0cnt_b2d8|080fb16e|Write BG0 control value 5 during display setup.|
|080fb2dc|DAT_080fb2dc|0x01006000|EQ_REUSE|-|GL_CLEAR_VRAM_FILL_CTRL|lit_gl_clear_vram_fill_ctrl_b2dc|080fb17a|CpuFastSet fill control for 0x6000 words of VRAM.|
|080fb2e0|DAT_080fb2e0|0x02029eb0|REF_ADD|02029eb0|gVijaState|lit_gvijastate_b2e0|080fb188|Reused display workspace passed to store_ewram_ctx_ptr_and_clear_mode_flags.|
|080fb2e4|DAT_080fb2e4|0x03005850|REF_REUSE|03005850|pack_ui_state|lit_pack_ui_state_b2e4|080fb18e|OBJ shadow workspace passed to reset_obj_palette_vram_and_list.|
|080fb2e8|DAT_080fb2e8|0x06010000|REF_ADD|06010000|OBJ_TILE_VRAM_BASE|lit_obj_tile_vram_base_b2e8|080fb198|First OBJ tile row. Each of the eight rows starts 0x400 bytes after the last.|
|080fb2ec|DAT_080fb2ec|0x09ccd2b0|REF_ADD|09ccd2b0|name_o_shared_tiles|lit_name_o_shared_tiles_b2ec|080fb19a|Copy 16 tiles per source row for eight rows into OBJ VRAM.|
|080fb2f0|DAT_080fb2f0|0x02006ed0|REF_ADD|02006ed0|gFontJpCtx|lit_gfontjpctx_b2f0|080fb1cc|Font context for drawing the message with font_jp_base_table entry 1.|
|080fb2f4|PTR_font_jp_base_table_080fb2f4|0x09e5f854|REF_REUSE|09e5f854|font_jp_base_table|lit_font_jp_base_table_b2f4|080fb1e2|Select the second font pointer using bit 1 of the updated context flags.|
|080fb2f8|DAT_080fb2f8|0x09e4fde4|REF_ADD|09e4fde4|user_support_title|lit_user_support_title_b2f8|080fb1f2|User support heading drawn at (2,2) and (1,1).|
|080fb2fc|DAT_080fb2fc|0x09e4fdfc|REF_ADD|09e4fdfc|user_support_receive_recipes|lit_user_support_receive_recipes_b2fc|080fb20c|Menu row 0 requests all deck recipes.|
|080fb300|DAT_080fb300|0x09e4fe0c|REF_ADD|09e4fe0c|user_support_receive_current_deck|lit_user_support_receive_current_deck_b300|080fb218|Menu row 1 requests the current deck.|
|080fb304|DAT_080fb304|0x09e4fe1c|REF_ADD|09e4fe1c|user_support_give_card|lit_user_support_give_card_b304|080fb224|Menu row 2 offers the specified card.|
|080fb308|DAT_080fb308|0x09e4fe2c|REF_ADD|09e4fe2c|user_support_take_card|lit_user_support_take_card_b308|080fb230|Menu row 3 takes the specified card.|
|080fb30c|DAT_080fb30c|0x09e4fe3c|REF_ADD|09e4fe3c|user_support_give_all_cards|lit_user_support_give_all_cards_b30c|080fb23c|Menu row 4 offers all cards.|
|080fb310|DAT_080fb310|0x09e4fe4c|REF_ADD|09e4fe4c|user_support_unlock_challenges|lit_user_support_unlock_challenges_b310|080fb248|Menu row 5 selects all challenges.|
|080fb314|DAT_080fb314|0x09e4fe60|REF_ADD|09e4fe60|user_support_give_dp|lit_user_support_give_dp_b314|080fb254|Menu row 6 offers the DP amount.|
|080fb318|DAT_080fb318|0x06004400|REF_ADD|06004400|SIO_MENU_BG_TEXT_TILES|lit_sio_menu_bg_text_tiles_b318|080fb260|BG character VRAM for text mapped from tile 0x20 in character block 1.|
|080fb31c|DAT_080fb31c|0x09e4fe6c|REF_ADD|09e4fe6c|user_support_communicating|lit_user_support_communicating_b31c|080fb286|Communication notice drawn into the OBJ text rectangle.|
|080fb320|DAT_080fb320|0x06014000|REF_ADD|06014000|AOB_CARD_TILE_VRAM|lit_aob_card_tile_vram_b320|080fb292|OBJ VRAM at tile 0x200 for the user support communication notice.|
|080fb324|DAT_080fb324|0xffffc03f|EQ_REUSE|-|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_b324|080fb2bc|Clear bits 13:6 in the shared step halfword at gPrng+0x206.|

### 原生目标

53 个候选目标按现有主标签短名列出。080fa571 的动态主名随函数变化，不固化符号。15 个 switch 目标沿用 ANALYSIS 作用域，GNU 拼写在表项和基址账本中给出。02001138 原生仍为 run_campaign_card_select_handler_10_proto_row，GNU 本段 080faeb8 使用同值 gCardListDisplayBuf，参考 asm/21_font_title_scene.s:548。02001250 添加既有同值 gCampaignSpriteCtxBase 的 USER 主名，EOL 明确本处为卡组配方。其余新增 RAM 和 VRAM 主标签 5 个，字串 14 个、十六进制 tile 表及通信测试回调表各 1 个。另有表外 09e5fa38 的独立 USER 主名。旧 USER 对象原位保持 ID、主次关系和类型。

|目标地址|现主标签|落地主标签|原生入边数|
|---|---|---|---:|
|02001138|run_campaign_card_select_handler_10_proto_row|run_campaign_card_select_handler_10_proto_row|15|
|02001250|DAT_02001250|gCampaignSpriteCtxBase|3|
|02006ed0|gFontJpCtx|gFontJpCtx|213|
|0201eb00|DAT_0201eb00|gUserSupportSioSession|1|
|02029eb0|gVijaState|gVijaState|69|
|02029ec0|gDemoState|gDemoState|26|
|0202a7d0|DAT_0202a7d0|gSioTestSession|1|
|02039eb0|gSceneWorkArea|gSceneWorkArea|43|
|02039ebc|DAT_02039ebc|gUserSupportReply|2|
|03000040|gPrng|gPrng|475|
|030003a0|gSioLinkWork|gSioLinkWork|20|
|03005850|pack_ui_state|pack_ui_state|248|
|04000008|BG0CNT|BG0CNT|169|
|06004400|DAT_06004400|SIO_MENU_BG_TEXT_TILES|1|
|06005c00|DAT_06005c00|SIO_TEST_STATUS_BG_TILES|1|
|06010000|OBJ_TILE_VRAM_BASE|OBJ_TILE_VRAM_BASE|74|
|06014000|AOB_CARD_TILE_VRAM|AOB_CARD_TILE_VRAM|102|
|080fa571|tick_puzzle_prng_anim_entry+1|receive_sio_test_payload+1|1|
|080fa818|switchdataD_080fa818|switchdataD_080fa818|1|
|080fa848|caseD_0|caseD_0|2|
|080fa8a4|caseD_1|caseD_1|2|
|080fa8c8|caseD_2|caseD_2|2|
|080fa9b4|caseD_a|caseD_a|2|
|080faa28|caseD_b|caseD_b|2|
|080faa40|caseD_3|caseD_3|9|
|080fb010|switchdataD_080fb010|switchdataD_080fb010|1|
|080fb02c|caseD_0|caseD_0|2|
|080fb050|caseD_1|caseD_1|2|
|080fb056|caseD_2|caseD_2|2|
|080fb068|caseD_3|caseD_3|2|
|080fb07c|caseD_4|caseD_4|2|
|080fb080|caseD_5|caseD_5|2|
|080fb09c|caseD_6|caseD_6|2|
|098169b8|card_stats_table|card_stats_table|310|
|09ccd2b0|name_o_shared_tiles|name_o_shared_tiles|4|
|09e4f588|-|sio_test_title|0|
|09e4f598|DWORD_09e4f598|sio_test_initializing|1|
|09e4f5a8|DWORD_09e4f5a8|sio_test_init_received|1|
|09e4f5b8|DWORD_09e4f5b8|sio_test_peer_not_found|1|
|09e4f5d0|DWORD_09e4f5d0|sio_test_timeout|1|
|09e4fde4|DWORD_09e4fde4|user_support_title|2|
|09e4fdfc|DWORD_09e4fdfc|user_support_receive_recipes|1|
|09e4fe0c|DWORD_09e4fe0c|user_support_receive_current_deck|1|
|09e4fe1c|DWORD_09e4fe1c|user_support_give_card|1|
|09e4fe2c|DWORD_09e4fe2c|user_support_take_card|1|
|09e4fe3c|DWORD_09e4fe3c|user_support_give_all_cards|1|
|09e4fe4c|DWORD_09e4fe4c|user_support_unlock_challenges|1|
|09e4fe60|DWORD_09e4fe60|user_support_give_dp|1|
|09e4fe6c|DWORD_09e4fe6c|user_support_communicating|1|
|09e5f854|font_jp_base_table|font_jp_base_table|262|
|09e5f9f0|card_browser_page_handlers|card_browser_page_handlers|1|
|09e5fa04|DWORD_09e5fa04|sio_test_hex_digit_tiles|1|
|09e5fa24|-|sio_test_page_handlers|0|

### 正式常量和绝对地址

新增 3 个 EWRAM 地址、2 个 VRAM 地址、11 个数值 equate。先核对现有 inc、ELF、原生名值再添加。对 constants/rom_data.inc 导出候选，同名同址的实体只在 asm/rom.s 定义，按精确名称和值去重。已存在的正式声明保留。完整重导时段外共用地址的新拼写只在中间产物保留，源投影需对目标地址、u32 和已审标签逐项验证，不扩展其他段的槽名或语义。

|新增名称|原值|权威路径|
|---|---|---|
|gUserSupportSioSession|0x0201eb00|constants/ewram.inc|
|gSioTestSession|0x0202a7d0|constants/ewram.inc|
|gUserSupportReply|0x02039ebc|constants/ewram.inc|
|SIO_MENU_BG_TEXT_TILES|0x06004400|constants/gba_mem.inc|
|SIO_TEST_STATUS_BG_TILES|0x06005c00|constants/gba_mem.inc|
|SIO_TEST_TITLE_STYLE_SECOND|0x00000401|constants/card_info.inc|
|SIO_TEST_TITLE_STYLE_FIRST|0x00008406|constants/card_info.inc|
|USER_SUPPORT_WORK_BYTES|0x0000040c|constants/card_info.inc|
|SIO_TEST_WRITE_INDEX_OFFSET|0x00000914|constants/card_info.inc|
|SIO_TEST_READ_INDEX_OFFSET|0x00000915|constants/card_info.inc|
|SIO_TEST_WORK_BYTES|0x00000918|constants/card_info.inc|
|SIO_TEST_INIT_MESSAGE|0x00005731|constants/card_info.inc|
|SIO_TEST_INPUT_MESSAGE|0x00005733|constants/card_info.inc|
|USER_SUPPORT_CURRENT_DECK_INDEX|0x0000ffff|constants/card_info.inc|
|USER_SUPPORT_RECIPE_INDEX_CLEAR_MASK|0xffc03fff|constants/card_info.inc|
|USER_SUPPORT_LINK_STEP_CLEAR_MASK|0xffffc03f|constants/card_info.inc|

### 复用 equate

|名称|u32|历史绑定数|
|---|---|---:|
|NAME_INPUT_PAGE_STATE_CLEAR|0xffc03fff|10|
|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|0x00000206|8|
|GPRNG_STEP_CTR_MASK|0xffffc03f|65|
|GPRNG_PACK_PAGE_HIGH_U8_OFFSET|0x00000207|4|
|SIO_QUEUE_STATUS_FLAGS_OFFSET|0x00000584|3|
|OAM_PACKED_WIDE_64X32_ATTR|0x000040c0|2|
|GPRNG_STEP_IDX_OFF|0x00000202|44|
|SIO_RX_TIMEOUT_TICK_OFFSET|0x00000582|2|
|SIO_LINK_POLL_RESULT_OFFSET|0x00000434|1|
|GL_CLEAR_VRAM_FILL_CTRL|0x01006000|1|

同域复用见 constants/card_info.inc:2448..2449 的页状态偏移、2881..2884 和 2942 的链路状态偏移、2677 的布局参数。0x40c0 在 080fad22 读到 r1 并由 080f6176..080f618e 拆成 attr0 高位和 attr1 高位，0x200 才是 r2 的 tile 号。0x0401 为 080fa788 的文字样式，与 OBJ_SHADOW_RESET_MARKER_OFFSET 及 PACK_INFO_DISPCNT_SHADOW_INIT 地址域不同。0x40c 是整个用户支持工作区清零大小。0xffff 是当前卡组的协议编号。0x584 是 gPrng+0x1c0 所指会话的状态字节，按 SIO 原生定义复用。

gPrng+0x204 父页沿用 NAME_INPUT_PAGE_STATE_CLEAR，+0x206 及 080faf88 同时应用于 +0x202 和局部步进的掩码沿用 GPRNG_STEP_CTR_MASK，参考 asm/21_font_title_scene.s 中上段对应页处理及 constants/duel_field.inc:7、34。用户支持上下文 gSceneWorkArea 的 21:14 进度和 13:6 会话步进分别使用两个新掩码。0x5731、0x5733 是包首半字。状态标志和偏移不转换为伪地址。

## 五、误名订正和依赖

以下 14 个入口按地址原位更名并同步 doc/dev/naming-proposals.csv。表中的 odd ROM 是物理奇值数，原生边按 R7 和槽账本区分。080fa3a8 没有直接入调用，名称只取其已证实的等待、读取所选索引和打开详情三个动作。

|入口|原生旧名|新名|直接 BL / 实际奇值|理由|
|---|---|---|---|---|
|080fa3a8|advance_pack_fadein_to_card_info|open_selected_card_info_after_darken|0 BL / 0 odd DATA|080fa3aa..080fa3bc waits for darkening and passes the selected u16 card index to the information page.|
|080fa418|tick_pack_state_fadein_done|tick_card_browser_fade_out|0 BL / 1 odd ROM|09e5f9fc is the last card browser callback. 080fa41c advances the darkening step.|
|080fa438|dispatch_pack_state_handler_a|dispatch_card_browser_page|0 BL / 0 odd DATA|080fa43a..080fa454 indexes card_browser_page_handlers by the parent page byte.|
|080fa4e4|render_decimal_oam_digit_pair|render_three_decimal_oam_digits|4 BL / 0 odd DATA|080fa4f2 sets the counter to 2 and 080fa522 repeats through zero.|
|080fa570|tick_puzzle_prng_anim_entry|receive_sio_test_payload|0 BL / 1 odd ROM|080fa852 passes this callback to SIO setup. 080fa58e..080fa61a dequeues a message and records the handshake or the peer data.|
|080fa638|render_pack_label_text_to_vram|render_sio_test_status_text|4 BL / 0 odd DATA|All four callers load the communication test status strings at 09e4f598, 09e4f5a8, 09e4f5b8 and 09e4f5d0.|
|080fa688|return_pack_state_ready|return_sio_test_page_ready|0 BL / 1 odd ROM|09e5fa24 selects this immediate-success entry before the communication test display setup.|
|080fa68c|tick_pack_scene_init_sequence|init_sio_test_display|0 BL / 1 odd ROM|080fa774..080fa790 draws the communication test heading at 09e4f588 in two passes.|
|080fa7e4|dispatch_pack_scene_frame|tick_sio_test_frame|0 BL / 1 odd ROM|080fa854 initializes the session and 080fab22..080fab92 sends and displays two sets of coordinates and input.|
|080fac2c|tick_pack_state_fadein_done_b|tick_sio_test_fade_out|0 BL / 1 odd ROM|09e5fa30 selects the final test callback. 080fac30 darkens the display by four per step.|
|080fac4c|dispatch_pack_state_handler_b|dispatch_sio_test_page|0 BL / 0 odd DATA|080fac4e..080fac68 indexes the four communication test handlers at 09e5fa24.|
|080fad10|render_card_oam_stats_panel|render_user_support_oam_panel|3 BL / 0 odd DATA|080fad9a..080fae0e renders both card identifiers, the first two u16 fields of each 22-byte record and the DP amount.|
|080fae24|tick_pack_prng_anim_frame|receive_user_support_reply|2 BL / 0 odd DATA|080fae50..080faeec handles a type 8 completion or a type 4 deck transfer and can request the next recipe.|
|080fb134|init_pack_card_info_page|init_user_support_page|0 BL / 1 odd ROM|080fb1f2..080fb296 draws the user support heading, seven action labels and the communication notice.|

### 13 处 GNU 直接调用

413 条直接 BL 中只有以下 13 条随动，含段外 080fb352 和 080fb616。原生各调用点的类型、目标和操作数保留。另有 09e5f9fc 随动见 R7。

|BL PC|旧 GNU 操作数|新 GNU 操作数|源文件基线行|
|---|---|---|---|
|080fa85a|render_pack_label_text_to_vram|render_sio_test_status_text|asm/21_font_title_scene.s:14151|
|080fa8d6|render_pack_label_text_to_vram|render_sio_test_status_text|asm/21_font_title_scene.s:14213|
|080fa960|render_pack_label_text_to_vram|render_sio_test_status_text|asm/21_font_title_scene.s:14284|
|080fab50|render_decimal_oam_digit_pair|render_three_decimal_oam_digits|asm/21_font_title_scene.s:14540|
|080fab5a|render_decimal_oam_digit_pair|render_three_decimal_oam_digits|asm/21_font_title_scene.s:14544|
|080fab7e|render_decimal_oam_digit_pair|render_three_decimal_oam_digits|asm/21_font_title_scene.s:14559|
|080fab88|render_decimal_oam_digit_pair|render_three_decimal_oam_digits|asm/21_font_title_scene.s:14563|
|080fabae|render_pack_label_text_to_vram|render_sio_test_status_text|asm/21_font_title_scene.s:14580|
|080fb0cc|tick_pack_prng_anim_frame|receive_user_support_reply|asm/21_font_title_scene.s:15293|
|080fb0f0|tick_pack_prng_anim_frame|receive_user_support_reply|asm/21_font_title_scene.s:15312|
|080fb328|render_card_oam_stats_panel|render_user_support_oam_panel|asm/21_font_title_scene.s:15580|
|080fb352|render_card_oam_stats_panel|render_user_support_oam_panel|asm/21_font_title_scene.s:15619|
|080fb616|render_card_oam_stats_panel|render_user_support_oam_panel|asm/21_font_title_scene.s:16001|

### 段外 EOL 与 plate

全库 EOL 仅命中 080f88fc 和 080f8c14，其文本使用本段保留名 suppress_assert_report，源行号与调用相符，无 EOL 随动。全库 5420 份原生函数文本中仅 0801e344、080fb350、080fb614 三份段外 plate 命中改名前的完整 token，前者同步等待函数名，后两者只校准本段显示调用和对应表项语义。两处外部入口保留原名、签名及函数体，不提前细化。纯 eval-only 无命中。按下文同步 20 份已有同址 doc/dev/eval/地址.plate.txt。0801e344、080fa4cc、080fa4d4、080fa4d8、080fa4dc 无该文件。

## 六、R6 消费者证据

|范围|源码和行为|置信度|
|---|---|---|
|080fa3a8..080fa4bf|asm/21_font_title_scene.s:13503..13663，080fa3aa 的目标在 asm/01_vija_scene_text.s:3187..3201 实际调用 advance_blend_darken_step。080fa3bc 传选择号、0、两个工作指针。080fa3d6 将父页减 2。080fa454 的表调用返回非零才推进字段，遇空指针时直接返回 1。|high|
|080fa4c0..080fa4e3|asm/21_font_title_scene.s:13668..13692 和 1447..1451。五个现有空实现有 1、11、9、4、364 处直接调用。080fa4cc 保存 r0..r3 后加回 16，另四项只有 BX LR。080fa4d8 的四个调用点 080c1ee4、080edd14、080f4c5a、080f779c 均在输出空实现之后。|high|
|080fa4e4..080fa56f|同文件 13707..13729 的计数为 2、1、0，共三位。13759 读取 16 个十六进制 tile 中的一项，该函数只循环两次。两函数都先写低位，X 每次减 8，Y 保持，见 080f617a、080f61b6 和 080f61be。|high|
|080fa570..080fa687|同文件 13776..13920，回调检查 +0xe 的重入位，收至 +0x12 并把长度保存到 +0x10。+0x114 到 +0x914 共 256×8 B，写读标记分别为 +0x914/+0x915。0x5733 才复制 8 B，程序只检查长度低半字非零。080fa638 使用 (8,0)、style 5、32×4 tile 文本缓冲。|high|
|080fa688..080fa7e3|13924..14094，显示初始状态清 DISPCNT、写 BG0CNT=5。第二步建立起始 tile 0x20、共 1024 项的地图，文字缓冲 32×20，标题两遍均为 (64,12)。080fa6ac..080fa6b4 置显示位 0x1100，混合步长 4。|high|
|080fa7e4..080fac2b|14101..14643，setup_sio_link_session 在 asm/20_anim_jp_tileblit.s:10006..10030 安装会话。080fa8a8 和 080fa9a4 在 8 B 请求中仅显式写 0x5731 首半字。080fa95a 与 080fa9f6 的两个条件分别为超过 240、超过 60，前者设置步进 10，后者才执行 teardown。080faa56..080faa92 追平队列读写字节。080fab22..080fab36 的完整报文是 0x5733、X、Y、按键四个半字，080fab46..080fab92 渲染本地与对端，080fac08..080fac1e 检测 B 键后结束。|high|
|080fac2c..080fad0f|14646..14781，最终变暗使用步长 4。080fac68 为通信测试的间接调用。080face4、080facfe 对 10 作有符号余除，080fad04 更新 X，080fad08 按商非零继续。|high|
|080fad10..080fae23|14794..14923，首字低四位控制游标行。080fad2a 使用 tile 0x200，080fad46..080fad52 用 gPrng+0x20c 的位 5:4 选择 tile 4..7。080fadac..080fae04 的行地址分别是 base+22×ID 与 base+2×(11×ID+1)，读前两个半字。080fae08 读 32 位 DP，和菜单第 6 项、发送路径 080fb0a4 及初值 1000 相互印证。|high|
|080fae24..080faf17|14926..15057，先查会话 +0x584 位 0。类型 8 设完成位，类型 4 按 +0x10 决定写记录或仅更新进度。080fae94..080fae9c 得 ((9×n)×4−n)×8，即 280×n，目的 02001250+n×0x118，索引 0..59，特殊值 0xffff 对应 02001138。080faeaa..080faeb0 从 +0x12 复制 0x118 字节。02001138 与 02001250 相差一记录，和同文件 468..530 的初始牌组布局一致。|high|
|080faf18..080fb133|15064..15346，菜单行 0..6 产生 9..15 的报文。行 0 写 9、0。行 2 和 3 都从 +4 取参数，见 080fb05e 和 080fb070。行 6 用 +8 的两个半字传 6 B。行 1、4、5 的 4 B 包只明写首半字，不推断其余 2 B。步骤 1 检测取消和轮询结果，步骤 2/3 接收，0xc8 是待结束步骤。|high|
|080fb134..080fb34f|15350..15598，选择语言 0，清上下文 0x40c B，CpuFastSet 填充整个 VRAM。080fb1fc..080fb25c 绘制标题及七行日文动作，080fb264 将 BG 文字传至 06004400，080fb296 将通信状态传至 OBJ 的 06014000。080fb29e..080fb2a6 置两张卡号为 1、DP 为 1000。非零步骤调用面板并启动步长 8 的混合。|high|

## 七、ASCII plate

### 080fa3a8 open_selected_card_info_after_darken

```text
Wait for tick_blend_fadein_and_poll_done to finish darkening the display. Pass the selected u16 card index at gVijaState, zero, pack_ui_state and gDemoState to card_list_on_select_to_info_page. Clear DISPCNT, subtract two modulo 256 from bits 21:14 of gPrng+0x204 and clear the step at gPrng+0x206 bits 13:6. Return zero on either path.
```

### 080fa418 tick_card_browser_fade_out

```text
Final callback in card_browser_page_handlers. Call advance_blend_darken_step with delta 4. Return zero while it is busy. On completion clear DISPCNT and return one.
```

### 080fa438 dispatch_card_browser_page

```text
Index card_browser_page_handlers with bits 21:14 of gPrng+0x204. Return one on the null entry. Otherwise call the selected Thumb handler via invoke_r0. A nonzero result advances the parent page modulo 256 and clears the step and counter fields spanning gPrng+0x206 through +0x208. Return zero after a handler call.
```

### 080fa4c0 return_void_stub_a

```text
Return immediately via BX LR. init_system_hardware_and_drivers calls this no-op before suppress_display_output and return_void_noop.
```

### 080fa4cc suppress_display_output

```text
Push r0 through r3, release the 16 bytes of stack space and return via BX LR. The output arguments are unused and no display output is produced.
```

### 080fa4d4 return_void_handler

```text
Return immediately via BX LR. Nine direct calls use this no-op, including the calls at 0x080195ca and 0x080ee74e.
```

### 080fa4d8 return_void_noop

```text
Return immediately via BX LR. The four direct calls follow calls to suppress_display_output.
```

### 080fa4dc suppress_assert_report

```text
Return immediately via BX LR without reporting the assertion. The 364 direct calls include checks that pass the source file, line number and expression to this release-build stub.
```

### 080fa4e4 render_three_decimal_oam_digits

```text
Draw three decimal OAM digits for the nonnegative coordinate in r2. Emit the least significant digit first at X = r0 + 24, then at r0 + 16 and r0 + 8, keeping Y = r1. Use tile 0x60 plus each remainder modulo ten and divide by ten between digits. The loop counter runs through 2, 1 and 0.
```

### 080fa530 render_nibble_pair_oam_from_table

```text
Render the low byte of r2 as two hexadecimal OBJ digits using the 16 halfwords at sio_test_hex_digit_tiles. Place the low nibble at X = r0 + 16 and the next nibble at X = r0 + 8. Keep Y = r1 for both entries.
```

### 080fa570 receive_sio_test_payload

```text
Communication test receive callback. Use bit 0 at gVijaState+0xe as a reentry guard. Dequeue into +0x12 and save the byte count at +0x10. Ignore messages if session status bit 0 is set or the saved count is zero. Opcodes 0x5731 and 0x5733 set context bit 0. For 0x5733 copy eight bytes to +0x114 plus eight times the byte at +0x914 and increment that byte. Release the guard on each acquired path.
```

### 080fa638 render_sio_test_status_text

```text
Draw the communication test status string from r0 at (8,0) with style 5 in a 32 by 4 tile buffer. Clear font flag bit 0, set bit 1 and select font_jp_base_table entry 1. Commit the result to BG character VRAM at 0x06005c00.
```

### 080fa688 return_sio_test_page_ready

```text
First callback in sio_test_page_handlers. Return one immediately to advance to the display setup page.
```

### 080fa68c init_sio_test_display

```text
Initialize the communication test display by the step in gPrng+0x206 bits 13:6. Step 0 resets the display and OBJ state, loads the shared graphics and palette, sets DISPCNT to zero and writes BG0CNT = 5. Step 1 copies eight rows of 16 tiles into OBJ VRAM, writes 1024 BG map entries starting with tile 0x20 and draws the title twice at (64,12). Both steps advance and return zero. Later calls enable BG0 and OBJ and return the blend step result for delta 4.
```

### 080fa7e4 tick_sio_test_frame

```text
Run a communication test frame using the step at gPrng+0x206 bits 13:6. Step 0 clears 0x918 bytes and sets up SIO with receive_sio_test_payload. Step 1 sends the 0x5731 handshake. Step 2 advances on reception, retries when counter bit 1 is set, or reports a missing peer above 240. The common path consumes peer records, moves the local cursor, sends changed coordinates and keys with opcode 0x5733 and renders both peers. Session status bit 0 starts the timeout path. B tears down the active link and returns one. Step 10 waits for the counter to exceed 60 before teardown. Step 11 clears the step. Other paths return zero.
```

### 080fac2c tick_sio_test_fade_out

```text
Final callback in sio_test_page_handlers. Advance display darkening by four per call. Return zero until complete, then clear DISPCNT and return one.
```

### 080fac4c dispatch_sio_test_page

```text
Dispatch the communication test page selected by bits 21:14 of gPrng+0x204 through sio_test_page_handlers. Return one on the null sentinel. Call the selected Thumb handler via invoke_r0 and return zero. A nonzero handler result advances the parent page and clears the step and counter fields spanning gPrng+0x206 through +0x208.
```

### 080facd8 write_decimal_oam_by_digit_count

```text
Render at least one decimal OBJ digit for the nonnegative value in r2. Add 0x60 to the signed remainder modulo ten to obtain each tile number. Start at X = r0 and Y = r1. Move X left by eight for each digit and stop when the signed quotient reaches zero.
```

### 080fad10 render_user_support_oam_panel

```text
Render the user support cursor at X = 4 and Y = 34 + 16 times the low nibble of gSceneWorkArea. When bit 4 is set, also draw the communication notice with tile 0x200 and use an animated cursor. Show the progress byte when the link step is 3 and row zero is selected. Draw the card IDs at +4 and +6 with the first two halfwords of their respective 22-byte card records. Draw the DP amount from +8 at (160,130).
```

### 080fae24 receive_user_support_reply

```text
Return zero for session status bit 0. Otherwise dequeue a user support reply at gSceneWorkArea+0xc. Type 8 sets completion bit 5. Type 4 with a nonzero halfword at +0x10 copies 0x118 bytes from +0x12 to recipe 0..59 or the current deck for index 0xffff. Reject other destination indexes. With a zero halfword, insert the low index byte into progress bits 21:14 instead. Mark completion for index 59 or 0xffff and request the next recipe with opcode 9 for indexes 0..58. Return one on the remaining paths, including an empty queue.
```

### 080faf18 tick_sio_link_state

```text
Tick the user support SIO protocol using bits 13:6 of the first halfword at gSceneWorkArea. Step 0 opens a session without a callback. Step 1 checks B for cancellation or waits for link poll result 3. Step 2 maps menu rows 0..6 to commands 9..15 and polls receive_user_support_reply. Step 3 waits for failure or completion bit 5. Cancellation, failure or completion selects step 200. The default path clears bit 4, tears down the link and returns one. Other paths return zero.
```

### 080fb134 init_user_support_page

```text
First callback in user_support_page_handlers. On step zero select language index zero, clear 0x40c bytes at gSceneWorkArea and initialize VRAM, BG0 and OBJ state. Draw the user support title and seven menu actions into BG tiles at 0x06004400. Draw the communication notice into OBJ tiles at 0x06014000. Initialize both card IDs to 1 and the DP amount to 1000. Advance the step and return zero. On later calls render_user_support_oam_panel, enable BG0 and OBJ and return the blend step result for delta 8.
```

### 0801e344 tick_blend_fadein_and_poll_done

```text
Call advance_blend_darken_step with a delta of 4 each frame. When it returns 1, clear DISPCNT bits 8 through 12 with DISPCNT_BG_OBJ_CLEAR_MASK (0xe0ff) and return 1. Return 0 while the step is in progress. Called by tick_card_info_page_by_state and open_selected_card_info_after_darken.
```

### 080fb350 tick_pack_scene_sio_and_controls

```text
Second callback in user_support_page_handlers. Call render_user_support_oam_panel before testing the step field in bits 13:6 of gPrng+0x206. Step 1 calls tick_sio_link_state. The control path uses the menu selection in the low nibble of gSceneWorkArea and the card parameters at offsets 4 and 6.
```

### 080fb614 tick_pack_fadein_with_stats

```text
Update the user support display with render_user_support_oam_panel and call advance_blend_darken_step with a delta of 8. Return 0 while the step is in progress. When it completes, clear DISPCNT for the subsequent page switch and return 1. Entered through a frame driver table slot.
```

## 八、验收

独立复核 162 个 u32 与原始槽、147 条 LDR、19 个偶表项和 13 个不同的 case 目标。三个外部替换块分别回拼 5680、4508、84 B，含原位保留的间隔和后缀，均与原始 incbin 逐字节一致。对照 14 个函数名、13 处直接调用、原 09e5f9fc 指针、7 个新增奇值回调和两个零槽。核对新增 DATA 共 54+7+1=62 条。段内 143 槽中 54 条已含 080fa890 的奇值 DATA，另计 7 条回调表 DATA 及 1 条段外取址边。逐项核对 080fb6a0→09e5fa38 的 operand 0、primary、USER_DEFINED DATA 和 GNU .word user_support_page_handlers，保留该槽原动态主名、ID、类型、原值与 080fb63a 的 operand 1 主 DEFAULT READ，维持 09e5fa48 后表边界。核对 25 个原生 ASCII plate、20 个已有文件、全部槽 EOL、三处 §5.1 原样及零填充。R9 落地前备份原生库，重导核准后构建并逐字节核验完整 33554432 B ROM，预期 SHA1 9689337d6aac1ce9699ab60aac73fc2cfdccad9b。
