# Refine Proposal: F21-Seg-9 [080fc2f4..080fd2da)

## 一、段测绘

基线 e353162a。路线图 doc/dev/refine/21_font_title_scene.md §五。asm/21_font_title_scene.s:17619..17741 的 4,070 B 逐地址回拼到 ROM，SHA256 为 e62c0e16f6e25153813ea5b7cd761a0bf05894aa388d6b4d4a8dd5dc6889703b。入口 080fc2f4 的 23 条 Thumb 指令占 48 B，其后是两个池和 91 个连续表项，共 93 个 word、372 B。唯一原始块为 080fc498 起的 ROM_INCBIN 0xfc498, 0xe42，占 3,650 B。既有范围未见其它 .byte、裸 .incbin 或 .zero。

四个自动名为 080fc324 的 PTR_gPrng_080fc324、080fc328 的 DAT_080fc328、表首 080fc32c 的 PTR_DAT_080fc32c 和表后 080fc498 的 DAT_080fc498。后两项分别是内联表首和首个 Thumb 入口。原生库还有 19 个内部分派目标的动态 DAT 名，导出前被同一个原始块覆盖。九栏表与分派表各计一次，无重复槽。

|入口|原生基线名|落地名|直接 BL|
|---|---|---|---|
|080fc2f4|dispatch_pack_init_state_machine|dispatch_new_game_setup_frame|0|

本地复核材料在 output/ghidra-runs/F21-Seg-9/。原生证据为 native-before.json、extra-before.json、native-target-incoming.json、function-context-before.json、all-plates-before.json、all-equates-before.json 和 eol-padding-before.json。分析证据为 executor-scan.json、executor-graph.json、executor-listing.json、executor-evidence.json 和 executor-gas.json。本文逐项列出落地所需地址、表达式、文本和计数。

### 全 ROM 与已识别指令

对 33,554,432 B 原 ROM 所有字节窗口解码小端 u32，以每个半字地址和该地址 OR 1 检查目标，含原始块内部、未对齐窗口和段尾。另据 asm/00..24 的指令边界，F00 从 ARM 开始并随模式切换，排除 08000240 数据。检查 422,136 条 Thumb 与 375 条 ARM 的直接分支、BL、PC 相对读和 ADR，基线直接流及 PC 读进入原始块均为 0。基线 literal 只读 080fc324、080fc328。单看直接流不足以判断间接分派。

|块及字节数|raw 和奇值物理命中|判定|实际入口和边界|
|---|---|---|---|
|080fc498..080fd2da 3650 B|45 偶、22 奇|R4 主体，内嵌池按 R1/R3|91 项表的 20 个不同偶入口各有一个真实 DATA。逐入口沿 CFG 识别 2,902 B 代码、708 B 词池和 40 B 对齐。|
|080fd2ec..080fd2f0 4 B|0 偶、0 奇|R7，段外必需池|080fd2d4 的 0x4805 直接读本槽。080fd240、080fd25a 跳到这条指令。|
|09e13484..09e13f9c 2840 B|2 偶、4 奇|R7|080fc924 指向结构首。|
|09e14ad4..09e14b54 128 B|1 偶、0 奇|R7|080fd0c4 指向首色。|
|09e14b54..09e14cd4 384 B|0 偶、0 奇|保留同一 ROM 资源原字节|复制到第 64 色后结束。无证据将此间隔并入本次传输。|
|09e14cd4..09e18cd4 16384 B|25 偶、22 奇|R7|080fd0bc 指向唯一已证起点。|

主段共 69 个物理命中。除原始块 67 个外为 080fc328 指 080fc32c 和 080fdd94 指 080fc2f5。原始块的其余 47 处为 31 个代码区窗口、13 个图像区窗口、两处卡包数据和一处文件系统内容。代码区 0803bd1d..080f4e75 的 31 处来源均为奇址，包含 08065635 的跨半字拼接。081a2a3f..08bc9558 各来源为既有图像资产的内部字节。09e5ad3f 和 09e5cf67 均在 data/pack-card-lists.s 内容内，恰拼出 080fc900。09ea3b45 位于 data/fs-payload.s 的 FID 241 即 fs/demo/vija/BG2_all.LZ5bg，覆盖 [09ea21a8,09ea53a4)。无相应加载地址或控制流。下列为 47 个窗口的源址与拼接值，供独立复扫。

```text
0803bd1d->080fc943 080437f5->080fc904 08046127->080fc904 080473f9->080fc904
080480f9->080fc904 08048417->080fc904 080491c5->080fc904 0804a23f->080fc904
0804a41d->080fc904 08050693->080fc943 0805f31f->080fc943 0805f935->080fd107
08065635->080fd1da 0807866f->080fd007 0807dee9->080fc607 080834d3->080fd002
0809ba51->080fc8db 080a9181->080fc904 080a9dc7->080fc904 080aa561->080fc904
080ab33f->080fc904 080b1f7d->080fd023 080b9e77->080fd107 080c2ecb->080fc543
080e2735->080fc907 080e2755->080fc907 080e8c5d->080fc943 080ecd6b->080fc904
080ecdb7->080fc904 080ecde9->080fc904 080f4e75->080fc81c 081a2a3f->080fd20f
081a2a45->080fd207 081ab193->080fc812 081c1e6a->080fc808 081c6c08->080fc808
081c73b3->080fd207 081c73b8->080fd207 081c73e1->080fd207 081c73e6->080fd207
081c7416->080fd207 081c741b->080fd207 081c7420->080fd207 08bc9558->080fce2c
09e5ad3f->080fc900 09e5cf67->080fc900 09ea3b45->080fd106
```

## 二、R4 与 §5.1

### 内联表与现有指针单元

asm/21_font_title_scene.s:17626..17643 在 080fc300 取 gPrng，读 +0x204 的半字。左移 18 再右移 24 取位 13:6。080fc30e 减 10 后以无符号 BLS 判断不超过 90。080fc31a..080fc320 用索引乘四读取 080fc32c 的一个 u32。080fc322 执行 0x4687 即 MOV PC,r0，保持 Thumb 状态，91 项全为偶地址。保留现有 .hword 0x4687。20 个有效索引为 0..4、10..23、90，对应阶段 10..14、20..33、100。5..9 和 24..89 共 71 项直达既有 080fd2da。旧 plate 把索引 36 当作有效项且列到 91，均与原字不符。

|表项地址|原值|GNU 表达式|原生类型|
|---|---|---|---|
|080fc32c|0x080fc498|new_game_reveal_save_choice|/undefined *|
|080fc330|0x080fc4bc|new_game_draw_erase_warning|/undefined *|
|080fc334|0x080fc7c0|new_game_reveal_erase_warning|/undefined *|
|080fc338|0x080fc7f0|new_game_poll_erase_warning|/undefined *|
|080fc33c|0x080fc83c|new_game_cancel_erase_warning|/undefined *|
|080fc340|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc344|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc348|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc34c|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc350|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc354|0x080fc854|new_game_darken_before_name|/undefined *|
|080fc358|0x080fc87c|new_game_draw_name_prompt|/undefined *|
|080fc35c|0x080fcad0|new_game_reveal_name_prompt|/undefined *|
|080fc360|0x080fcafc|new_game_poll_name_prompt|/undefined *|
|080fc364|0x080fcb34|new_game_darken_before_editor|/undefined *|
|080fc368|0x080fcb58|new_game_edit_player_name|/undefined *|
|080fc36c|0x080fcbe4|new_game_init_icon_selection|/undefined *|
|080fc370|0x080fcbf8|new_game_reveal_icons|/undefined *|
|080fc374|0x080fcc28|new_game_select_icon|/undefined *|
|080fc378|0x080fcd44|new_game_confirm_icon|/undefined *|
|080fc37c|0x080fcdbc|new_game_draw_starter_decks|/undefined *|
|080fc380|0x080fd0f4|new_game_reveal_starter_decks|/undefined *|
|080fc384|0x080fd124|new_game_select_starter_deck|/undefined *|
|080fc388|0x080fd1ec|new_game_confirm_deck_and_save|/undefined *|
|080fc38c|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc390|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc394|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc398|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc39c|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc3a0|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc3a4|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc3a8|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc3ac|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc3b0|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc3b4|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc3b8|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc3bc|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc3c0|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc3c4|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc3c8|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc3cc|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc3d0|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc3d4|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc3d8|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc3dc|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc3e0|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc3e4|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc3e8|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc3ec|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc3f0|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc3f4|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc3f8|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc3fc|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc400|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc404|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc408|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc40c|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc410|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc414|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc418|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc41c|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc420|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc424|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc428|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc42c|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc430|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc434|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc438|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc43c|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc440|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc444|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc448|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc44c|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc450|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc454|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc458|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc45c|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc460|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc464|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc468|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc46c|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc470|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc474|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc478|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc47c|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc480|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc484|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc488|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc48c|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc490|0x080fd2da|exit_pack_init_with_failure|/undefined *|
|080fc494|0x080fd242|new_game_apply_save_choice|/undefined *|

上述单元的类型、长度、原 operand 0 primary DEFAULT DATA、逐项原值及空 EOL 都保留。仅表首按四栏目标计划加主名，其余 90 个表项不加主名。080fc320 到 080fc32c 已有 operand 1 primary ANALYSIS DATA，保持原边。080fc328 到表首另加 operand 0 primary USER_DEFINED DATA。若导出为数值，GNU 按本表逐项回填 .word 后的名称，核对偶值，不加 1。

|MOV PC|目标|归属入口|GNU 标签|
|---|---|---|---|
|080fc322|080fc498|080fc2f4|new_game_reveal_save_choice|
|080fc322|080fc4bc|080fc2f4|new_game_draw_erase_warning|
|080fc322|080fc7c0|080fc2f4|new_game_reveal_erase_warning|
|080fc322|080fc7f0|080fc2f4|new_game_poll_erase_warning|
|080fc322|080fc83c|080fc2f4|new_game_cancel_erase_warning|
|080fc322|080fc854|080fc2f4|new_game_darken_before_name|
|080fc322|080fc87c|080fc2f4|new_game_draw_name_prompt|
|080fc322|080fcad0|080fc2f4|new_game_reveal_name_prompt|
|080fc322|080fcafc|080fc2f4|new_game_poll_name_prompt|
|080fc322|080fcb34|080fc2f4|new_game_darken_before_editor|
|080fc322|080fcb58|080fc2f4|new_game_edit_player_name|
|080fc322|080fcbe4|080fc2f4|new_game_init_icon_selection|
|080fc322|080fcbf8|080fc2f4|new_game_reveal_icons|
|080fc322|080fcc28|080fc2f4|new_game_select_icon|
|080fc322|080fcd44|080fc2f4|new_game_confirm_icon|
|080fc322|080fcdbc|080fc2f4|new_game_draw_starter_decks|
|080fc322|080fd0f4|080fc2f4|new_game_reveal_starter_decks|
|080fc322|080fd124|080fc2f4|new_game_select_starter_deck|
|080fc322|080fd1ec|080fc2f4|new_game_confirm_deck_and_save|
|080fc322|080fd242|080fc2f4|new_game_apply_save_choice|
|080fc322|080fd2da|080fd2da|exit_pack_init_with_failure|

080fc322 增加 21 条 operand -1 USER_DEFINED COMPUTED_JUMP。以表序首目标 080fc498 为 primary，其余非主。71 个相同表值只建一条指令引用。20 个内部分派入口均为原函数代码，共用入口压栈帧。080fd2da 原名 exit_pack_init_with_failure、ID 7305、原签名与函数体 [080fd2da,080fd2ec) 完整保留，仅校正说明。其原生 72 条入边含 71 条旧 DATA 和既有 080fc316 BL。新增上述一条计算边、16 条短分支及 8 条共享尾 BL 的跳转语义。080fd2d6 的正常调用返回继续顺序落入 080fd2da，不能并入入口函数体。

### 逐段反汇编与函数体

从 20 处表目标按 Thumb 分支、回落、长指令两半及各条 literal 实际地址做闭包。所有待解区间原生均无代码、数据或 Function 占位。以 080fc2f4 的现有 ID 7311 保留 [080fc2f4,080fc324)，只把下列 75 个半开区间加入函数体。合计 76 个区间。表项、词池、填充不归入 body。恢复 1,345 条指令，其中 1,239 条 2 B、106 条 4 B。保留 080fc316 到 080fd2da 的现有 BL 和原边，不改其它已识别指令。

|归属|起点|右开终点|指令数|调用 PC|
|---|---|---|---|---|
|080fc2f4|080fc498|080fc4b6|11|080fc498,080fc49e,080fc4a6,080fc4b2|
|080fc2f4|080fc4bc|080fc580|90|080fc4bc,080fc4e0,080fc4e4,080fc4f0,080fc4fc,080fc504,080fc512,080fc51e|
|080fc2f4|080fc5b0|080fc5b4|2|-|
|080fc2f4|080fc5b8|080fc5bc|2|-|
|080fc2f4|080fc5c0|080fc5c4|2|-|
|080fc2f4|080fc5c8|080fc5fe|26|080fc5ca|
|080fc2f4|080fc614|080fc618|2|-|
|080fc2f4|080fc61c|080fc620|2|-|
|080fc2f4|080fc624|080fc628|2|-|
|080fc2f4|080fc62c|080fc660|25|080fc634|
|080fc2f4|080fc678|080fc67c|2|-|
|080fc2f4|080fc680|080fc684|2|-|
|080fc2f4|080fc688|080fc68c|2|-|
|080fc2f4|080fc690|080fc6c6|26|080fc692|
|080fc2f4|080fc6dc|080fc6e0|2|-|
|080fc2f4|080fc6e4|080fc6e8|2|-|
|080fc2f4|080fc6ec|080fc6f0|2|-|
|080fc2f4|080fc6f4|080fc732|30|080fc6fc|
|080fc2f4|080fc74c|080fc750|2|-|
|080fc2f4|080fc754|080fc758|2|-|
|080fc2f4|080fc75c|080fc760|2|-|
|080fc2f4|080fc764|080fc7b2|37|080fc76c,080fc774|
|080fc2f4|080fc7c0|080fc7ea|18|080fc7d2,080fc7da,080fc7e6|
|080fc2f4|080fc7f0|080fc838|33|080fc802,080fc826,080fc82c|
|080fc2f4|080fc83c|080fc850|7|080fc83e,080fc846,080fc84c|
|080fc2f4|080fc854|080fc876|14|080fc856,080fc85e,080fc872|
|080fc2f4|080fc87c|080fc91c|72|080fc87c,080fc880,080fc884,080fc890,080fc89c,080fc8a4,080fc8b2,080fc8ba|
|080fc2f4|080fc940|080fc944|2|-|
|080fc2f4|080fc948|080fc94c|2|-|
|080fc2f4|080fc950|080fc954|2|-|
|080fc2f4|080fc958|080fc98e|26|080fc95a|
|080fc2f4|080fc9a4|080fc9a8|2|-|
|080fc2f4|080fc9ac|080fc9b0|2|-|
|080fc2f4|080fc9b4|080fc9b8|2|-|
|080fc2f4|080fc9bc|080fc9f0|25|080fc9c4|
|080fc2f4|080fca04|080fca08|2|-|
|080fc2f4|080fca0c|080fca10|2|-|
|080fc2f4|080fca14|080fca18|2|-|
|080fc2f4|080fca1c|080fca52|26|080fca1e|
|080fc2f4|080fca68|080fca6c|2|-|
|080fc2f4|080fca70|080fca74|2|-|
|080fc2f4|080fca78|080fca7c|2|-|
|080fc2f4|080fca80|080fcac6|32|080fca88,080fca90,080fcac0|
|080fc2f4|080fcad0|080fcaf8|18|080fcae2,080fcaea|
|080fc2f4|080fcafc|080fcb30|24|080fcb0c,080fcb2c|
|080fc2f4|080fcb34|080fcb52|14|080fcb36|
|080fc2f4|080fcb58|080fcbb2|43|080fcb6e,080fcb90|
|080fc2f4|080fcbc8|080fcbde|10|080fcbca|
|080fc2f4|080fcbe4|080fcbf2|6|080fcbe4|
|080fc2f4|080fcbf8|080fcc22|19|080fcbf8,080fcc0e|
|080fc2f4|080fcc28|080fcd2e|122|080fcc28,080fcc40,080fcc54,080fcc74,080fcc88,080fcca8,080fccbc,080fccdc,080fcd12|
|080fc2f4|080fcd44|080fcd78|25|080fcd72|
|080fc2f4|080fcd7c|080fcdb4|26|080fcd7c,080fcd82|
|080fc2f4|080fcdbc|080fce34|59|080fcdd2|
|080fc2f4|080fce4c|080fce50|2|-|
|080fc2f4|080fce54|080fce58|2|-|
|080fc2f4|080fce5c|080fce60|2|-|
|080fc2f4|080fce64|080fce9a|26|080fce66|
|080fc2f4|080fceb0|080fceb4|2|-|
|080fc2f4|080fceb8|080fcebc|2|-|
|080fc2f4|080fcec0|080fcec4|2|-|
|080fc2f4|080fcec8|080fcefc|25|080fced0|
|080fc2f4|080fcf10|080fcf14|2|-|
|080fc2f4|080fcf18|080fcf1c|2|-|
|080fc2f4|080fcf20|080fcf24|2|-|
|080fc2f4|080fcf28|080fcf5e|26|080fcf2a|
|080fc2f4|080fcf74|080fcf78|2|-|
|080fc2f4|080fcf7c|080fcf80|2|-|
|080fc2f4|080fcf84|080fcf88|2|-|
|080fc2f4|080fcf8c|080fd0b0|133|080fcf94,080fcfa0,080fcfa8,080fcfb4,080fcfc4,080fcfce,080fcfd6,080fd030,080fd050,080fd05e,080fd084,080fd094,080fd09e|
|080fc2f4|080fd0f4|080fd120|20|080fd0f6,080fd10c|
|080fc2f4|080fd124|080fd1da|84|080fd126,080fd13e,080fd14e,080fd170,080fd180,080fd1a4,080fd1b0|
|080fc2f4|080fd1ec|080fd21a|22|080fd214|
|080fc2f4|080fd220|080fd2b8|65|080fd222,080fd228,080fd238,080fd23c,080fd242,080fd248,080fd27c,080fd280,080fd28c,080fd298,080fd2a0|
|080fc2f4|080fd2d4|080fd2da|2|080fd2d6|

下列为 177 个两字节直接分支，按 PC 到目标核对条件和无条件边。保留 Ghidra 默认的条件回落及自然流。普通局部跳转落点可沿用自动 LAB，不为无额外职责的目标造函数。

```text
080fc4a4->080fc4aa 080fc566->080fc5c8 080fc56a->080fc5c0 080fc56e->080fc5b8 080fc572->080fc5b0
080fc578->080fc5ca 080fc57e->080fc5ca 080fc5b2->080fc5ca 080fc5ba->080fc5ca 080fc5c2->080fc5ca
080fc5e4->080fc62c 080fc5e8->080fc624 080fc5ec->080fc61c 080fc5f0->080fc614 080fc5f6->080fc62e
080fc5fc->080fc62e 080fc616->080fc62e 080fc61e->080fc62e 080fc626->080fc62e 080fc646->080fc690
080fc64a->080fc688 080fc64e->080fc680 080fc652->080fc678 080fc658->080fc692 080fc65e->080fc692
080fc67a->080fc692 080fc682->080fc692 080fc68a->080fc692 080fc6ac->080fc6f4 080fc6b0->080fc6ec
080fc6b4->080fc6e4 080fc6b8->080fc6dc 080fc6be->080fc6f6 080fc6c4->080fc6f6 080fc6de->080fc6f6
080fc6e6->080fc6f6 080fc6ee->080fc6f6 080fc718->080fc764 080fc71c->080fc75c 080fc720->080fc754
080fc724->080fc74c 080fc72a->080fc766 080fc730->080fc766 080fc74e->080fc766 080fc756->080fc766
080fc75e->080fc766 080fc7a2->080fc792 080fc7a8->080fc782 080fc7b0->080fcb16 080fc7d8->080fc7de
080fc7fe->080fc81c 080fc824->080fc82a 080fc836->080fcb16 080fc844->080fc84a 080fc85c->080fc862
080fc902->080fc958 080fc906->080fc950 080fc90a->080fc948 080fc90e->080fc940 080fc914->080fc95a
080fc91a->080fc95a 080fc942->080fc95a 080fc94a->080fc95a 080fc952->080fc95a 080fc974->080fc9bc
080fc978->080fc9b4 080fc97c->080fc9ac 080fc980->080fc9a4 080fc986->080fc9be 080fc98c->080fc9be
080fc9a6->080fc9be 080fc9ae->080fc9be 080fc9b6->080fc9be 080fc9d6->080fca1c 080fc9da->080fca14
080fc9de->080fca0c 080fc9e2->080fca04 080fc9e8->080fca1e 080fc9ee->080fca1e 080fca06->080fca1e
080fca0e->080fca1e 080fca16->080fca1e 080fca38->080fca80 080fca3c->080fca78 080fca40->080fca70
080fca44->080fca68 080fca4a->080fca82 080fca50->080fca82 080fca6a->080fca82 080fca72->080fca82
080fca7a->080fca82 080fcab6->080fcaa6 080fcabc->080fca9c 080fcac4->080fc86a 080fcae8->080fcaee
080fcaf6->080fd1c2 080fcb0a->080fcb10 080fcb3c->080fcb40 080fcb3e->080fd2da 080fcb50->080fd1ba
080fcb68->080fcb6c 080fcb74->080fcb78 080fcb76->080fd2da 080fcb86->080fcbc8 080fcbb0->080fcb16
080fcbdc->080fd2da 080fcbf0->080fd1c2 080fcc14->080fcc18 080fcc16->080fd2da 080fcc20->080fd1c2
080fcc3c->080fcc68 080fcc70->080fcc9c 080fcca4->080fccd0 080fccd8->080fcd04 080fcd0c->080fcd10
080fcd0e->080fd2da 080fcd2c->080fd2da 080fcd52->080fcd7c 080fcd6e->080fcd72 080fcd70->080fd2da
080fcd76->080fd2da 080fcd88->080fcd8c 080fcd8a->080fd2da 080fcdb2->080fd2da 080fce1a->080fce64
080fce1e->080fce5c 080fce22->080fce54 080fce26->080fce4c 080fce2c->080fce66 080fce32->080fce66
080fce4e->080fce66 080fce56->080fce66 080fce5e->080fce66 080fce80->080fcec8 080fce84->080fcec0
080fce88->080fceb8 080fce8c->080fceb0 080fce92->080fceca 080fce98->080fceca 080fceb2->080fceca
080fceba->080fceca 080fcec2->080fceca 080fcee2->080fcf28 080fcee6->080fcf20 080fceea->080fcf18
080fceee->080fcf10 080fcef4->080fcf2a 080fcefa->080fcf2a 080fcf12->080fcf2a 080fcf1a->080fcf2a
080fcf22->080fcf2a 080fcf44->080fcf8c 080fcf48->080fcf84 080fcf4c->080fcf7c 080fcf50->080fcf74
080fcf56->080fcf8e 080fcf5c->080fcf8e 080fcf76->080fcf8e 080fcf7e->080fcf8e 080fcf86->080fcf8e
080fd08e->080fd02a 080fd0ae->080fcc18 080fd112->080fd116 080fd114->080fd2da 080fd11e->080fd1c2
080fd13a->080fd164 080fd16c->080fd196 080fd19e->080fd1a2 080fd1a0->080fd2da 080fd1d8->080fd2da
080fd1fa->080fd220 080fd218->080fd2da 080fd22e->080fd2da 080fd240->080fd2d4 080fd24e->080fd2da
080fd25a->080fd2d4 080fd2b6->080fd1d4
```

|新 BL PC|目标|GNU 操作数|
|---|---|---|
|080fc498|080fbcac|render_save_choice_oam_strips|
|080fc49e|080f58b8|tick_blend_step_by_delta|
|080fc4a6|080fd2da|exit_pack_init_with_failure|
|080fc4b2|080fd1c2|new_game_advance_stage|
|080fc4bc|080f9b24|invalidate_active_channel_id|
|080fc4e0|080f5a88|reset_all_bg_scroll_regs_and_shadows|
|080fc4e4|080f5a98|upload_pack_vram_and_palette|
|080fc4f0|080f4e74|zero_fill_by_halfword|
|080fc4fc|080f4e74|zero_fill_by_halfword|
|080fc504|080f4e74|zero_fill_by_halfword|
|080fc512|080ee010|load_bg_tiles_palette_and_tilemap_4bpp|
|080fc51e|080f0cc0|setup_line_buf_with_font_and_align|
|080fc5ca|080f54e0|count_bytes_until_null|
|080fc634|080f2a7c|text_render_wrapper|
|080fc692|080f54e0|count_bytes_until_null|
|080fc6fc|080f2a7c|text_render_wrapper|
|080fc76c|080f2a7c|text_render_wrapper|
|080fc774|080f2e4c|commit_font_tiles_to_vram|
|080fc7d2|080f58b8|tick_blend_step_by_delta|
|080fc7da|080fd2da|exit_pack_init_with_failure|
|080fc7e6|080fd1c2|new_game_advance_stage|
|080fc802|080f9ab4|request_sound_on_state_change|
|080fc826|080fd2da|exit_pack_init_with_failure|
|080fc82c|080f9ab4|request_sound_on_state_change|
|080fc83e|080f5840|advance_blend_darken_step|
|080fc846|080fd2da|exit_pack_init_with_failure|
|080fc84c|080fd2d6|new_game_install_handler|
|080fc856|080f5840|advance_blend_darken_step|
|080fc85e|080fd2da|exit_pack_init_with_failure|
|080fc872|080fd1c2|new_game_advance_stage|
|080fc87c|080f473c|init_puzzle_scene_with_charset|
|080fc880|080f5a88|reset_all_bg_scroll_regs_and_shadows|
|080fc884|080f5a98|upload_pack_vram_and_palette|
|080fc890|080f4e74|zero_fill_by_halfword|
|080fc89c|080f4e74|zero_fill_by_halfword|
|080fc8a4|080f4e74|zero_fill_by_halfword|
|080fc8b2|080ee010|load_bg_tiles_palette_and_tilemap_4bpp|
|080fc8ba|080f0bb4|setup_line_buf_pos_and_font|
|080fc95a|080f54e0|count_bytes_until_null|
|080fc9c4|080f2a7c|text_render_wrapper|
|080fca1e|080f54e0|count_bytes_until_null|
|080fca88|080f2a7c|text_render_wrapper|
|080fca90|080f2e4c|commit_font_tiles_to_vram|
|080fcac0|080f9adc|set_channel_if_changed|
|080fcae2|080f58b8|tick_blend_step_by_delta|
|080fcaea|080fd2da|exit_pack_init_with_failure|
|080fcb0c|080fd2da|exit_pack_init_with_failure|
|080fcb2c|080fd2da|exit_pack_init_with_failure|
|080fcb36|080f5840|advance_blend_darken_step|
|080fcb6e|08019574|page_state_dispatcher|
|080fcb90|080f4ea4|copy_bytes_by_halfword|
|080fcbca|080f9ab4|request_sound_on_state_change|
|080fcbe4|080fbf18|init_icon_selection_display|
|080fcbf8|080fbd3c|render_player_icon_cursor_oam|
|080fcc0e|080f58b8|tick_blend_step_by_delta|
|080fcc28|080fbd3c|render_player_icon_cursor_oam|
|080fcc40|080f9ab4|request_sound_on_state_change|
|080fcc54|0810e69c|__modsi3|
|080fcc74|080f9ab4|request_sound_on_state_change|
|080fcc88|0810e69c|__modsi3|
|080fcca8|080f9ab4|request_sound_on_state_change|
|080fccbc|0810e69c|__modsi3|
|080fccdc|080f9ab4|request_sound_on_state_change|
|080fcd12|080f9ab4|request_sound_on_state_change|
|080fcd72|080fbd3c|render_player_icon_cursor_oam|
|080fcd7c|080fbd3c|render_player_icon_cursor_oam|
|080fcd82|080f5840|advance_blend_darken_step|
|080fcdd2|080f0bb4|setup_line_buf_pos_and_font|
|080fce66|080f54e0|count_bytes_until_null|
|080fced0|080f2a7c|text_render_wrapper|
|080fcf2a|080f54e0|count_bytes_until_null|
|080fcf94|080f2a7c|text_render_wrapper|
|080fcfa0|080f4e74|zero_fill_by_halfword|
|080fcfa8|080f2e4c|commit_font_tiles_to_vram|
|080fcfb4|080f4e74|zero_fill_by_halfword|
|080fcfc4|080f7528|write_tile_rows_with_source_stride|
|080fcfce|080f4ea4|copy_bytes_by_halfword|
|080fcfd6|080f0bb4|setup_line_buf_pos_and_font|
|080fd030|080f4e18|game_str_id_to_row|
|080fd050|080f54e0|count_bytes_until_null|
|080fd05e|080f4e18|game_str_id_to_row|
|080fd084|080f2a7c|text_render_wrapper|
|080fd094|080f37d4|blit_font_tile_rectangle_to_vram|
|080fd09e|080f4ea4|copy_bytes_by_halfword|
|080fd0f6|080fbd98|render_starter_deck_info_panel_oam|
|080fd10c|080f58b8|tick_blend_step_by_delta|
|080fd126|080fbd98|render_starter_deck_info_panel_oam|
|080fd13e|080f9ab4|request_sound_on_state_change|
|080fd14e|0810e69c|__modsi3|
|080fd170|080f9ab4|request_sound_on_state_change|
|080fd180|0810e69c|__modsi3|
|080fd1a4|080f9ab4|request_sound_on_state_change|
|080fd1b0|080fbb60|build_starter_deck_display_entry|
|080fd214|080fbd98|render_starter_deck_info_panel_oam|
|080fd222|080fbd98|render_starter_deck_info_panel_oam|
|080fd228|080f5840|advance_blend_darken_step|
|080fd238|080f9c68|refresh_save_signature_and_checksum|
|080fd23c|080f9c88|write_save_image_to_sram|
|080fd242|080fbcac|render_save_choice_oam_strips|
|080fd248|080f5840|advance_blend_darken_step|
|080fd27c|080f5a88|reset_all_bg_scroll_regs_and_shadows|
|080fd280|080f5a98|upload_pack_vram_and_palette|
|080fd28c|080f4e74|zero_fill_by_halfword|
|080fd298|080f4e74|zero_fill_by_halfword|
|080fd2a0|080f4e74|zero_fill_by_halfword|
|080fd2d6|080f48f8|set_active_page_handler|

保留 106 个原 BL 助记符、GNU bl 和机器字。94 个常规 BL 自然生成调用引用。其余 12 处用 FlowOverride.BRANCH，operand 0 primary DEFAULT UNCONDITIONAL_JUMP，无 fallthrough。隔离副本 fixer-api-12-output.json 证明覆盖不改变原字、助记符或目标。以下按目标分组。

- 080fc4a6、080fc7da、080fc826、080fc846、080fc85e、080fcaea、080fcb0c、080fcb2c 到 080fd2da。出口弹出入口保存的返回地址，直接返回调用帧上层，不返回各 BL 下一条。
- 080fc4b2、080fc7e6、080fc872 到 080fd1c2，经 r2 指向 +0x204 的半字更新阶段。080fc84c 到 080fd2d6，从 r0 安装回调后落入同一出口。四个 BL 的下一地址是对齐或 literal。两个落点仅记 USER 主标签，不建函数。
- 080fd2d6 到 set_active_page_handler 是有普通返回的 BL，需要保留。若工具尝试沿上述 12 个 BL 的编码回落，按白名单限制反汇编。不得把池、尾部对齐或段外已定义入口覆盖成新代码。

20 个两字节填充起址如下，各保留 .zero 0x2。全 ROM 只有 08065635 到 080fd1da 的物理窗口，asm/08_equip_oam_neodaed.s:2803..2805 的三条指令在该字节位置拼出这一值。基线原生与恢复 CFG 均无指令、指针或读取指向这些填充。无新增 §5.1 登记。现有十块 334 B 全部保留。

```text
080fc4b6 080fc5fe 080fc6c6 080fc732 080fc7b2
080fc7ea 080fc876 080fc98e 080fca52 080fcac6
080fcb52 080fcbb2 080fcbde 080fcbf2 080fcc22
080fcd2e 080fce9a 080fcf5e 080fd1da 080fd21a
```

### 080fd2ec 跨段依赖

080fd2d4 的 PC 取整后为 080fd2d8，加 5 * 4 得 080fd2ec。asm/21_font_title_scene.s:17755 的四字节 0d 7e 0e 08 恰为主菜单回调 080e7e0c 的 Thumb 指针。该处原生四字节均无定义，建一个 /dword 和九栏指定的槽、EOL、READ、DATA。替换原 .byte，保持 080fd2da 到 080fd2ea 的 18 B，后继 080fd2f0 不动。

```asm
lit_tick_main_menu_scene_d2ec:
    .word tick_main_menu_scene+1
```

上面为该槽的 GNU 定义，实际导出保留地址、原字和九栏 EOL。此项只按本段唯一 literal 的直接消费归属处理，路线图注明段外 4 B 已结。其它后段原始块都不进入本案。

## 三、R7 与 R8 外部数据

两段旧区间见 asm/rom.s:1087 和 1157，前后既有 no_save_bg_bundle、icon_selection_bg_bundle 和 icon_cursor_palette 的定义与数据保持原位。三处 USER 只在原生表列地址建主名，保留任何现有单位、边和属性，不重建资源区 Data，不生成额外单元、内指针或 EOL。GNU 内部两处标签用于关联结构，均不新建原生符号。对齐、尺寸和子段地址在输出回拼时核对。

|地址|实体|标签位置|
|---|---|---|
|09e13484|name_prompt_bg_bundle|USER|
|09e134b4|name_prompt_bg_bundle_tiles|GNU|
|09e13634|name_prompt_bg_bundle_map|GNU|
|09e14ad4|starter_deck_obj_palette|USER|
|09e14cd4|starter_deck_obj_tiles|USER|

1. 080fc8a8..080fc8b2 取槽 080fc924，调用 asm/20_anim_jp_tileblit.s:10344..10346 的 load_bg_tiles_palette_and_tilemap_4bpp，r0 = 0x400 为起始 map cell，r1 = 16 为调色板起始色，r2 = 2 为起始 tile，r3 为 09e13484。头四个半字均 16，接 16 个色值，字符头四个半字均 12。09e134b4 起 12 * 32 B 的 4bpp tile 原载荷。09e13634 的四个半字均 600，09e1363c 起每项两个半字，位置是 x + (y << 8)，x 0..29，y 0..19。每个 attr 低十位小于 12，翻转组合为无、水平或竖直，终点 09e13f9c。四个重复计数按原字段保留，不推断其余副本含义。除 080fc924 外的窗口分别为 0801ea15 拼接、0858092d、0880ce43、08bf1e9f 和 09ef49ce 的素材内部值。r8-09e13484.png 核实黄橙横纹与单个居中暗红框，提示文本由后续字体路径绘制。
2. 080fcfac..080fcfc4 先清 0x8000 B OBJ VRAM，再以 (06010000,09e14cd4,32,16,32) 调用 asm/21_font_title_scene.s:7084..7114 的 write_tile_rows_with_source_stride。每行 32 * 32 B，源步长为栈上 32 * 32 B，目的步长固定 0x400，16 行正到 09e18cd4。080fd0bc 是原载荷唯一证实的指针。其余 46 个值含八个指令窗口和 38 个素材或数据窗口。080a9062、080a9110、080aa874 是 ldrh 与 lsrs 拼接，见 asm/14_equip_ai_scoring.s:3177..3178、3264..3265、6352..6353。080c4576 是 ldrb 与 lsrs 拼接，见 asm/16_duelfield_zone.s:6515..6516。其余四个指令窗口来自 0802004b、08034fbd、080ada0b、080e356d。素材中的窗口不构成该资源的独立入口。
3. 080fcfc8..080fcfce 传 (05000200,09e14ad4,128) 给 asm/21_font_title_scene.s:1756..1778 的 copy_bytes_by_halfword，展开首 64 色。保留 09e14b54 到 09e14cd4 的原 0x180 B 间隔，不扩写为已传颜色。六个名字渲染并于 080fd094 提交后，080fd098..080fd09e 传 (050002e0,09ccd290,32)，写 OBJ bank 7 即半字索引 112..127。09ccd2a6 对应 050002f6 即 123。080fbd98 的使用见 asm/21_font_title_scene.s:16913..16985，六张卡面和选择框使用 8bpp，文字用 4bpp 属性 0x7100 + 64*k + 4*i，对应 06012000 和 bank 7。r8-09e14cd4.png 可见两排卡面和框，原始图共 16 * 16 个 8bpp tile，128 * 128 像素。r8-check.json 记录 59 个像素值为 235，目的色地址 050003d6。两批复制均未覆盖该色。阶段 26 的 080fcbe4 调用 init_icon_selection_display，见 asm/21_font_title_scene.s:17115、7267..7275、7288，080fbf2c 经 080f767e..080f7684 指定 05000200 和 0x200 B 清零，覆盖这一地址。这里只确认这条路径上的清零，不用未复制的颜色推导一般运行时显示。

下列两块分别按原区间回拼，长度 2,840 B 与 16,896 B。SHA256 分别为 3ee4eb087a192a1d7ca103aa5ea8ed192298129d535fbcea6ff60c3d7b1142d7 和 8ecc944cd4f774bed27b33848c611b76a8e8efcbc25b5541f210a7ccd8d4bdfe。

### asm/rom.s，旧 0x1E13484 长 0xB18

```asm
name_prompt_bg_bundle:
    .hword 16, 16, 16, 16
    .hword 0x83e0, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000
    .hword 0x0012, 0x8118, 0x017f, 0x821c, 0x025f, 0x827f, 0x831f, 0x03ff
    .hword 12, 12, 12, 12
name_prompt_bg_bundle_tiles:
    .incbin "roms/2343.gba", 0x1E134B4, 0x180
name_prompt_bg_bundle_map:
    .hword 600, 600, 600, 600
    .hword 0x0000, 0x0000, 0x0001, 0x0000, 0x0002, 0x0000, 0x0003, 0x0000, 0x0004, 0x0000, 0x0005, 0x0000, 0x0006, 0x0000, 0x0007, 0x0000, 0x0008, 0x0000, 0x0009, 0x0000
    .hword 0x000a, 0x0000, 0x000b, 0x0000, 0x000c, 0x0000, 0x000d, 0x0000, 0x000e, 0x0000, 0x000f, 0x0000, 0x0010, 0x0000, 0x0011, 0x0000, 0x0012, 0x0000, 0x0013, 0x0000
    .hword 0x0014, 0x0000, 0x0015, 0x0000, 0x0016, 0x0000, 0x0017, 0x0000, 0x0018, 0x0000, 0x0019, 0x0000, 0x001a, 0x0000, 0x001b, 0x0000, 0x001c, 0x0000, 0x001d, 0x0000
    .hword 0x0100, 0x0001, 0x0101, 0x0001, 0x0102, 0x0001, 0x0103, 0x0001, 0x0104, 0x0001, 0x0105, 0x0001, 0x0106, 0x0001, 0x0107, 0x0001, 0x0108, 0x0001, 0x0109, 0x0001
    .hword 0x010a, 0x0001, 0x010b, 0x0001, 0x010c, 0x0001, 0x010d, 0x0001, 0x010e, 0x0001, 0x010f, 0x0001, 0x0110, 0x0001, 0x0111, 0x0001, 0x0112, 0x0001, 0x0113, 0x0001
    .hword 0x0114, 0x0001, 0x0115, 0x0001, 0x0116, 0x0001, 0x0117, 0x0001, 0x0118, 0x0001, 0x0119, 0x0001, 0x011a, 0x0001, 0x011b, 0x0001, 0x011c, 0x0001, 0x011d, 0x0001
    .hword 0x0200, 0x0002, 0x0201, 0x0002, 0x0202, 0x0002, 0x0203, 0x0002, 0x0204, 0x0002, 0x0205, 0x0002, 0x0206, 0x0002, 0x0207, 0x0002, 0x0208, 0x0002, 0x0209, 0x0002
    .hword 0x020a, 0x0002, 0x020b, 0x0002, 0x020c, 0x0002, 0x020d, 0x0002, 0x020e, 0x0002, 0x020f, 0x0002, 0x0210, 0x0002, 0x0211, 0x0002, 0x0212, 0x0002, 0x0213, 0x0002
    .hword 0x0214, 0x0002, 0x0215, 0x0002, 0x0216, 0x0002, 0x0217, 0x0002, 0x0218, 0x0002, 0x0219, 0x0002, 0x021a, 0x0002, 0x021b, 0x0002, 0x021c, 0x0002, 0x021d, 0x0002
    .hword 0x0300, 0x0003, 0x0301, 0x0003, 0x0302, 0x0003, 0x0303, 0x0003, 0x0304, 0x0003, 0x0305, 0x0003, 0x0306, 0x0003, 0x0307, 0x0003, 0x0308, 0x0003, 0x0309, 0x0003
    .hword 0x030a, 0x0003, 0x030b, 0x0003, 0x030c, 0x0003, 0x030d, 0x0003, 0x030e, 0x0003, 0x030f, 0x0003, 0x0310, 0x0003, 0x0311, 0x0003, 0x0312, 0x0003, 0x0313, 0x0003
    .hword 0x0314, 0x0003, 0x0315, 0x0003, 0x0316, 0x0003, 0x0317, 0x0003, 0x0318, 0x0003, 0x0319, 0x0003, 0x031a, 0x0003, 0x031b, 0x0003, 0x031c, 0x0003, 0x031d, 0x0003
    .hword 0x0400, 0x0000, 0x0401, 0x0000, 0x0402, 0x0000, 0x0403, 0x0000, 0x0404, 0x0000, 0x0405, 0x0000, 0x0406, 0x0000, 0x0407, 0x0000, 0x0408, 0x0000, 0x0409, 0x0000
    .hword 0x040a, 0x0000, 0x040b, 0x0000, 0x040c, 0x0000, 0x040d, 0x0000, 0x040e, 0x0000, 0x040f, 0x0000, 0x0410, 0x0000, 0x0411, 0x0000, 0x0412, 0x0000, 0x0413, 0x0000
    .hword 0x0414, 0x0000, 0x0415, 0x0000, 0x0416, 0x0000, 0x0417, 0x0000, 0x0418, 0x0000, 0x0419, 0x0000, 0x041a, 0x0000, 0x041b, 0x0000, 0x041c, 0x0000, 0x041d, 0x0000
    .hword 0x0500, 0x0001, 0x0501, 0x0001, 0x0502, 0x0001, 0x0503, 0x0001, 0x0504, 0x0001, 0x0505, 0x0001, 0x0506, 0x0001, 0x0507, 0x0001, 0x0508, 0x0001, 0x0509, 0x0001
    .hword 0x050a, 0x0001, 0x050b, 0x0001, 0x050c, 0x0001, 0x050d, 0x0001, 0x050e, 0x0001, 0x050f, 0x0001, 0x0510, 0x0001, 0x0511, 0x0001, 0x0512, 0x0001, 0x0513, 0x0001
    .hword 0x0514, 0x0001, 0x0515, 0x0001, 0x0516, 0x0001, 0x0517, 0x0001, 0x0518, 0x0001, 0x0519, 0x0001, 0x051a, 0x0001, 0x051b, 0x0001, 0x051c, 0x0001, 0x051d, 0x0001
    .hword 0x0600, 0x0002, 0x0601, 0x0002, 0x0602, 0x0002, 0x0603, 0x0002, 0x0604, 0x0002, 0x0605, 0x0002, 0x0606, 0x0002, 0x0607, 0x0002, 0x0608, 0x0002, 0x0609, 0x0002
    .hword 0x060a, 0x0002, 0x060b, 0x0002, 0x060c, 0x0002, 0x060d, 0x0002, 0x060e, 0x0002, 0x060f, 0x0002, 0x0610, 0x0002, 0x0611, 0x0002, 0x0612, 0x0002, 0x0613, 0x0002
    .hword 0x0614, 0x0002, 0x0615, 0x0002, 0x0616, 0x0002, 0x0617, 0x0002, 0x0618, 0x0002, 0x0619, 0x0002, 0x061a, 0x0002, 0x061b, 0x0002, 0x061c, 0x0002, 0x061d, 0x0002
    .hword 0x0700, 0x0003, 0x0701, 0x0003, 0x0702, 0x0003, 0x0703, 0x0003, 0x0704, 0x0003, 0x0705, 0x0003, 0x0706, 0x0003, 0x0707, 0x0003, 0x0708, 0x0003, 0x0709, 0x0003
    .hword 0x070a, 0x0003, 0x070b, 0x0003, 0x070c, 0x0003, 0x070d, 0x0003, 0x070e, 0x0003, 0x070f, 0x0003, 0x0710, 0x0003, 0x0711, 0x0003, 0x0712, 0x0003, 0x0713, 0x0003
    .hword 0x0714, 0x0003, 0x0715, 0x0003, 0x0716, 0x0003, 0x0717, 0x0003, 0x0718, 0x0003, 0x0719, 0x0003, 0x071a, 0x0003, 0x071b, 0x0003, 0x071c, 0x0003, 0x071d, 0x0003
    .hword 0x0800, 0x0000, 0x0801, 0x0004, 0x0802, 0x0005, 0x0803, 0x0006, 0x0804, 0x0006, 0x0805, 0x0006, 0x0806, 0x0006, 0x0807, 0x0006, 0x0808, 0x0006, 0x0809, 0x0006
    .hword 0x080a, 0x0006, 0x080b, 0x0006, 0x080c, 0x0006, 0x080d, 0x0006, 0x080e, 0x0006, 0x080f, 0x0006, 0x0810, 0x0006, 0x0811, 0x0006, 0x0812, 0x0006, 0x0813, 0x0006
    .hword 0x0814, 0x0006, 0x0815, 0x0006, 0x0816, 0x0006, 0x0817, 0x0006, 0x0818, 0x0006, 0x0819, 0x0006, 0x081a, 0x0006, 0x081b, 0x0405, 0x081c, 0x0404, 0x081d, 0x0000
    .hword 0x0900, 0x0001, 0x0901, 0x0007, 0x0902, 0x0008, 0x0903, 0x0008, 0x0904, 0x0008, 0x0905, 0x0008, 0x0906, 0x0008, 0x0907, 0x0008, 0x0908, 0x0008, 0x0909, 0x0008
    .hword 0x090a, 0x0008, 0x090b, 0x0008, 0x090c, 0x0008, 0x090d, 0x0008, 0x090e, 0x0008, 0x090f, 0x0008, 0x0910, 0x0008, 0x0911, 0x0008, 0x0912, 0x0008, 0x0913, 0x0008
    .hword 0x0914, 0x0008, 0x0915, 0x0008, 0x0916, 0x0008, 0x0917, 0x0008, 0x0918, 0x0008, 0x0919, 0x0008, 0x091a, 0x0008, 0x091b, 0x0008, 0x091c, 0x0407, 0x091d, 0x0001
    .hword 0x0a00, 0x0002, 0x0a01, 0x0009, 0x0a02, 0x0008, 0x0a03, 0x0008, 0x0a04, 0x0008, 0x0a05, 0x0008, 0x0a06, 0x0008, 0x0a07, 0x0008, 0x0a08, 0x0008, 0x0a09, 0x0008
    .hword 0x0a0a, 0x0008, 0x0a0b, 0x0008, 0x0a0c, 0x0008, 0x0a0d, 0x0008, 0x0a0e, 0x0008, 0x0a0f, 0x0008, 0x0a10, 0x0008, 0x0a11, 0x0008, 0x0a12, 0x0008, 0x0a13, 0x0008
    .hword 0x0a14, 0x0008, 0x0a15, 0x0008, 0x0a16, 0x0008, 0x0a17, 0x0008, 0x0a18, 0x0008, 0x0a19, 0x0008, 0x0a1a, 0x0008, 0x0a1b, 0x0008, 0x0a1c, 0x0409, 0x0a1d, 0x0002
    .hword 0x0b00, 0x0003, 0x0b01, 0x0804, 0x0b02, 0x0805, 0x0b03, 0x0806, 0x0b04, 0x0806, 0x0b05, 0x0806, 0x0b06, 0x0806, 0x0b07, 0x0806, 0x0b08, 0x0806, 0x0b09, 0x0806
    .hword 0x0b0a, 0x0806, 0x0b0b, 0x0806, 0x0b0c, 0x0806, 0x0b0d, 0x0806, 0x0b0e, 0x0806, 0x0b0f, 0x0806, 0x0b10, 0x0806, 0x0b11, 0x0806, 0x0b12, 0x0806, 0x0b13, 0x0806
    .hword 0x0b14, 0x0806, 0x0b15, 0x0806, 0x0b16, 0x0806, 0x0b17, 0x0806, 0x0b18, 0x0806, 0x0b19, 0x0806, 0x0b1a, 0x0806, 0x0b1b, 0x000a, 0x0b1c, 0x000b, 0x0b1d, 0x0003
    .hword 0x0c00, 0x0000, 0x0c01, 0x0000, 0x0c02, 0x0000, 0x0c03, 0x0000, 0x0c04, 0x0000, 0x0c05, 0x0000, 0x0c06, 0x0000, 0x0c07, 0x0000, 0x0c08, 0x0000, 0x0c09, 0x0000
    .hword 0x0c0a, 0x0000, 0x0c0b, 0x0000, 0x0c0c, 0x0000, 0x0c0d, 0x0000, 0x0c0e, 0x0000, 0x0c0f, 0x0000, 0x0c10, 0x0000, 0x0c11, 0x0000, 0x0c12, 0x0000, 0x0c13, 0x0000
    .hword 0x0c14, 0x0000, 0x0c15, 0x0000, 0x0c16, 0x0000, 0x0c17, 0x0000, 0x0c18, 0x0000, 0x0c19, 0x0000, 0x0c1a, 0x0000, 0x0c1b, 0x0000, 0x0c1c, 0x0000, 0x0c1d, 0x0000
    .hword 0x0d00, 0x0001, 0x0d01, 0x0001, 0x0d02, 0x0001, 0x0d03, 0x0001, 0x0d04, 0x0001, 0x0d05, 0x0001, 0x0d06, 0x0001, 0x0d07, 0x0001, 0x0d08, 0x0001, 0x0d09, 0x0001
    .hword 0x0d0a, 0x0001, 0x0d0b, 0x0001, 0x0d0c, 0x0001, 0x0d0d, 0x0001, 0x0d0e, 0x0001, 0x0d0f, 0x0001, 0x0d10, 0x0001, 0x0d11, 0x0001, 0x0d12, 0x0001, 0x0d13, 0x0001
    .hword 0x0d14, 0x0001, 0x0d15, 0x0001, 0x0d16, 0x0001, 0x0d17, 0x0001, 0x0d18, 0x0001, 0x0d19, 0x0001, 0x0d1a, 0x0001, 0x0d1b, 0x0001, 0x0d1c, 0x0001, 0x0d1d, 0x0001
    .hword 0x0e00, 0x0002, 0x0e01, 0x0002, 0x0e02, 0x0002, 0x0e03, 0x0002, 0x0e04, 0x0002, 0x0e05, 0x0002, 0x0e06, 0x0002, 0x0e07, 0x0002, 0x0e08, 0x0002, 0x0e09, 0x0002
    .hword 0x0e0a, 0x0002, 0x0e0b, 0x0002, 0x0e0c, 0x0002, 0x0e0d, 0x0002, 0x0e0e, 0x0002, 0x0e0f, 0x0002, 0x0e10, 0x0002, 0x0e11, 0x0002, 0x0e12, 0x0002, 0x0e13, 0x0002
    .hword 0x0e14, 0x0002, 0x0e15, 0x0002, 0x0e16, 0x0002, 0x0e17, 0x0002, 0x0e18, 0x0002, 0x0e19, 0x0002, 0x0e1a, 0x0002, 0x0e1b, 0x0002, 0x0e1c, 0x0002, 0x0e1d, 0x0002
    .hword 0x0f00, 0x0003, 0x0f01, 0x0003, 0x0f02, 0x0003, 0x0f03, 0x0003, 0x0f04, 0x0003, 0x0f05, 0x0003, 0x0f06, 0x0003, 0x0f07, 0x0003, 0x0f08, 0x0003, 0x0f09, 0x0003
    .hword 0x0f0a, 0x0003, 0x0f0b, 0x0003, 0x0f0c, 0x0003, 0x0f0d, 0x0003, 0x0f0e, 0x0003, 0x0f0f, 0x0003, 0x0f10, 0x0003, 0x0f11, 0x0003, 0x0f12, 0x0003, 0x0f13, 0x0003
    .hword 0x0f14, 0x0003, 0x0f15, 0x0003, 0x0f16, 0x0003, 0x0f17, 0x0003, 0x0f18, 0x0003, 0x0f19, 0x0003, 0x0f1a, 0x0003, 0x0f1b, 0x0003, 0x0f1c, 0x0003, 0x0f1d, 0x0003
    .hword 0x1000, 0x0000, 0x1001, 0x0000, 0x1002, 0x0000, 0x1003, 0x0000, 0x1004, 0x0000, 0x1005, 0x0000, 0x1006, 0x0000, 0x1007, 0x0000, 0x1008, 0x0000, 0x1009, 0x0000
    .hword 0x100a, 0x0000, 0x100b, 0x0000, 0x100c, 0x0000, 0x100d, 0x0000, 0x100e, 0x0000, 0x100f, 0x0000, 0x1010, 0x0000, 0x1011, 0x0000, 0x1012, 0x0000, 0x1013, 0x0000
    .hword 0x1014, 0x0000, 0x1015, 0x0000, 0x1016, 0x0000, 0x1017, 0x0000, 0x1018, 0x0000, 0x1019, 0x0000, 0x101a, 0x0000, 0x101b, 0x0000, 0x101c, 0x0000, 0x101d, 0x0000
    .hword 0x1100, 0x0001, 0x1101, 0x0001, 0x1102, 0x0001, 0x1103, 0x0001, 0x1104, 0x0001, 0x1105, 0x0001, 0x1106, 0x0001, 0x1107, 0x0001, 0x1108, 0x0001, 0x1109, 0x0001
    .hword 0x110a, 0x0001, 0x110b, 0x0001, 0x110c, 0x0001, 0x110d, 0x0001, 0x110e, 0x0001, 0x110f, 0x0001, 0x1110, 0x0001, 0x1111, 0x0001, 0x1112, 0x0001, 0x1113, 0x0001
    .hword 0x1114, 0x0001, 0x1115, 0x0001, 0x1116, 0x0001, 0x1117, 0x0001, 0x1118, 0x0001, 0x1119, 0x0001, 0x111a, 0x0001, 0x111b, 0x0001, 0x111c, 0x0001, 0x111d, 0x0001
    .hword 0x1200, 0x0002, 0x1201, 0x0002, 0x1202, 0x0002, 0x1203, 0x0002, 0x1204, 0x0002, 0x1205, 0x0002, 0x1206, 0x0002, 0x1207, 0x0002, 0x1208, 0x0002, 0x1209, 0x0002
    .hword 0x120a, 0x0002, 0x120b, 0x0002, 0x120c, 0x0002, 0x120d, 0x0002, 0x120e, 0x0002, 0x120f, 0x0002, 0x1210, 0x0002, 0x1211, 0x0002, 0x1212, 0x0002, 0x1213, 0x0002
    .hword 0x1214, 0x0002, 0x1215, 0x0002, 0x1216, 0x0002, 0x1217, 0x0002, 0x1218, 0x0002, 0x1219, 0x0002, 0x121a, 0x0002, 0x121b, 0x0002, 0x121c, 0x0002, 0x121d, 0x0002
    .hword 0x1300, 0x0003, 0x1301, 0x0003, 0x1302, 0x0003, 0x1303, 0x0003, 0x1304, 0x0003, 0x1305, 0x0003, 0x1306, 0x0003, 0x1307, 0x0003, 0x1308, 0x0003, 0x1309, 0x0003
    .hword 0x130a, 0x0003, 0x130b, 0x0003, 0x130c, 0x0003, 0x130d, 0x0003, 0x130e, 0x0003, 0x130f, 0x0003, 0x1310, 0x0003, 0x1311, 0x0003, 0x1312, 0x0003, 0x1313, 0x0003
    .hword 0x1314, 0x0003, 0x1315, 0x0003, 0x1316, 0x0003, 0x1317, 0x0003, 0x1318, 0x0003, 0x1319, 0x0003, 0x131a, 0x0003, 0x131b, 0x0003, 0x131c, 0x0003, 0x131d, 0x0003
```

### asm/rom.s，旧 0x1E14AD4 长 0x4200

```asm
starter_deck_obj_palette:
    .hword 0x83e0, 0x0400, 0x8403, 0xb000, 0x0c62, 0x1426, 0x1c0a, 0xa428
    .hword 0x806a, 0x18a6, 0xb0a4, 0x0d22, 0xa42e, 0x806e, 0x50a1, 0xbc4c
    .hword 0x04ea, 0x9453, 0x28e9, 0xb071, 0x3926, 0x9984, 0x890d, 0x3caf
    .hword 0x84d3, 0xb12b, 0x5964, 0x2911, 0x3cd4, 0x88ba, 0x25e6, 0x358b
    .hword 0x0d90, 0xcd12, 0x9137, 0xbcf7, 0x5cf6, 0x39ce, 0xe5c7, 0xc5eb
    .hword 0x39b1, 0x7dc6, 0x2e68, 0x857d, 0x99f4, 0xed1b, 0xd198, 0xaec9
    .hword 0x4e8c, 0xc613, 0x9e36, 0xe212, 0x09fe, 0xaa78, 0x0e5f, 0x563a
    .hword 0x62ee, 0x8ebf, 0x62d7, 0xbadb, 0x135f, 0x673e, 0x83ff, 0x67ff
    .incbin "roms/2343.gba", 0x1E14B54, 0x180
starter_deck_obj_tiles:
    .incbin "roms/2343.gba", 0x1E14CD4, 0x4000
```

### Thumb 指针与已有依赖

|奇值槽|原 u32|偶入口|GNU 表达式|原生 DATA|
|---|---|---|---|---|
|080fc850|080fde9d|080fde9c|dispatch_game_text_scene_step_by_table+1|ADD|
|080fd2ec|080e7e0d|080e7e0c|tick_main_menu_scene+1|ADD|
|080fdd94|080fc2f5|080fc2f4|dispatch_new_game_setup_frame+1|ADD|

三项均以偶址函数名加 1 回编，原生 operand 0 primary USER_DEFINED DATA 指向实际奇值。前两项和九栏清单是同一动作。080fc84a 经 080fc850 送往 080fc84c 的共享安装路径，080fd2d4 经 080fd2ec 送往 080fd2d6。第三项是段外既有回调池，详见第五节。保留三处现有奇值动态身份和既有引用，严禁把动态 name+1 切为独立函数或新增 USER 奇址别名。

## 四、R1-R3 字槽

以下 180 行 = 段内两原槽 + 177 个恢复池 + 段外一个恢复池。187 条 literal 读含原两条。多次读取槽是 080fcd34、080fcd38、080fcd40、080fd1e0。每条 LDR 均核过 ((PC+4) & ~3) + imm8*4 和小端 u32。REF_REUSE 1，REF_ADD 132，EQ_REUSE 32，EQ_NEW 15。

新增池为四字节 /dword，原两槽 /pointer 与 /undefined4 的类型和已有引用保留。为每行设置 USER_DEFINED 主槽名和 ASCII EOL。REF_ADD 在槽 operand 0 建一条 primary USER_DEFINED DATA 到表列目标，REF_REUSE 保留同值原边。EQ 在数据 operand 0 绑定表列等值标识，保持原值，不造地址边。解码生成的 literal READ 为 operand 1 primary DEFAULT READ。GNU 导出值若仍为数字或别名，则按本表逐地址核对原 u32 后使用对应表达式，只写核准地址。

|槽地址|原生旧主名|u32|动作|目标|GNU 表达式|新槽名|LDR PC|ASCII EOL|
|---|---|---|---|---|---|---|---|---|
|080fc324|PTR_gPrng_080fc324|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_c324|080fc300|Read bits 13:6 at gPrng+0x204 to select the new game setup stage.|
|080fc328|DAT_080fc328|0x080fc32c|REF_ADD|080fc32c|new_game_step_targets|lit_new_game_step_targets_c328|080fc31c|Even Thumb case addresses indexed by the unsigned stage minus ten.|
|080fc4b8|-|0x03000040|REF_ADD|03000040|gPrng|lit_gprng_c4b8|080fc4aa|Read or update the setup stage at offset 0x204.|
|080fc580|-|0x03000040|REF_ADD|03000040|gPrng|lit_gprng_c580|080fc4c0|Clear the halfword at gPrng+0x174 before setting up the warning display.|
|080fc584|-|0x04000008|REF_ADD|04000008|BG0CNT|lit_bg0cnt_c584|080fc4d2|Write BG0CNT = 4, then configure BG1CNT at the next halfword.|
|080fc588|-|0x00000105|EQ_REUSE|-|DISPLAY_INIT_BG1CNT|lit_display_init_bg1cnt_c588|080fc4da|Set BG1CNT to 0x0105 after setting BG0CNT to 4.|
|080fc58c|-|0x06004000|REF_ADD|06004000|BG_CHAR_VRAM_CB2|lit_bg_char_vram_cb2_c58c|080fc4e8|Clear 0x8000 bytes of BG VRAM starting at 0x06004000.|
|080fc590|-|0x06010000|REF_ADD|06010000|OBJ_TILE_VRAM_BASE|lit_obj_tile_vram_base_c590|080fc500|Clear 0x8000 bytes of OBJ tile memory.|
|080fc594|-|0x09e1270c|REF_ADD|09e1270c|no_save_bg_bundle|lit_no_save_bg_bundle_c594|080fc50c|Load the warning background with the shared no-save tile and map bundle.|
|080fc598|-|0x02006ed0|REF_ADD|02006ed0|gFontJpCtx|lit_gfontjpctx_c598|080fc522|Select the text font from the language and update its flags and glyph base.|
|080fc59c|-|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_c59c|080fc524|Use the EWRAM base to read the settings language at offset 0x6c2c.|
|080fc5a0|-|0x00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|lit_gsettings_offset_c5a0|080fc526|Add this EWRAM offset to read the language in bits 2:0.|
|080fc5a4|-|0x09e5f854|REF_ADD|09e5f854|font_jp_base_table|lit_font_jp_base_table_c5a4|080fc544|Index the font base table with the low two font flags.|
|080fc5a8|-|0x09dbef8e|REF_ADD|09dbef8e|game_str_ja_0650|lit_game_str_ja_0650_c5a8|080fc574|JA caution heading text, row 0650.|
|080fc5ac|-|0x0003aa48|EQ_NEW|-|GAME_STR_JA_TO_ES_0650_DELTA|lit_game_str_ja_to_es_0650_delta_c5ac|080fc57a|Add the offset from the JA caution heading to its ES translation.|
|080fc5b4|-|0x09dedde8|REF_ADD|09dedde8|game_str_it_0650|lit_game_str_it_0650_c5b4|080fc5b0|IT caution heading text, row 0650.|
|080fc5bc|-|0x09de1926|REF_ADD|09de1926|game_str_fr_0650|lit_game_str_fr_0650_c5bc|080fc5b8|FR caution heading text, row 0650.|
|080fc5c4|-|0x09dd55f6|REF_ADD|09dd55f6|game_str_de_0650|lit_game_str_de_0650_c5c4|080fc5c0|DE caution heading text, row 0650.|
|080fc600|-|0x09dc9ed6|REF_ADD|09dc9ed6|game_str_en_0650|lit_game_str_en_0650_c600|080fc5c8|EN caution heading text, row 0650.|
|080fc604|-|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_c604|080fc5d6|Use the EWRAM base to read the settings language at offset 0x6c2c.|
|080fc608|-|0x00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|lit_gsettings_offset_c608|080fc5d8|Add this EWRAM offset to read the language in bits 2:0.|
|080fc60c|-|0x09dbef8e|REF_ADD|09dbef8e|game_str_ja_0650|lit_game_str_ja_0650_c60c|080fc5f2|JA caution heading text, row 0650.|
|080fc610|-|0x0003aa48|EQ_NEW|-|GAME_STR_JA_TO_ES_0650_DELTA|lit_game_str_ja_to_es_0650_delta_c610|080fc5f8|Add the offset from the JA caution heading to its ES translation.|
|080fc618|-|0x09dedde8|REF_ADD|09dedde8|game_str_it_0650|lit_game_str_it_0650_c618|080fc614|IT caution heading text, row 0650.|
|080fc620|-|0x09de1926|REF_ADD|09de1926|game_str_fr_0650|lit_game_str_fr_0650_c620|080fc61c|FR caution heading text, row 0650.|
|080fc628|-|0x09dd55f6|REF_ADD|09dd55f6|game_str_de_0650|lit_game_str_de_0650_c628|080fc624|DE caution heading text, row 0650.|
|080fc660|-|0x09dc9ed6|REF_ADD|09dc9ed6|game_str_en_0650|lit_game_str_en_0650_c660|080fc62c|EN caution heading text, row 0650.|
|080fc664|-|0x00008002|EQ_REUSE|-|TEXT_RENDER_FLAG_LAYER2|lit_text_render_flag_layer2_c664|080fc632|Pass style 0x8002 to the erase warning heading renderer.|
|080fc668|-|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_c668|080fc638|Use the EWRAM base to read the settings language at offset 0x6c2c.|
|080fc66c|-|0x00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|lit_gsettings_offset_c66c|080fc63a|Add this EWRAM offset to read the language in bits 2:0.|
|080fc670|-|0x09dbef8e|REF_ADD|09dbef8e|game_str_ja_0650|lit_game_str_ja_0650_c670|080fc654|JA caution heading text, row 0650.|
|080fc674|-|0x0003aa48|EQ_NEW|-|GAME_STR_JA_TO_ES_0650_DELTA|lit_game_str_ja_to_es_0650_delta_c674|080fc65a|Add the offset from the JA caution heading to its ES translation.|
|080fc67c|-|0x09dedde8|REF_ADD|09dedde8|game_str_it_0650|lit_game_str_it_0650_c67c|080fc678|IT caution heading text, row 0650.|
|080fc684|-|0x09de1926|REF_ADD|09de1926|game_str_fr_0650|lit_game_str_fr_0650_c684|080fc680|FR caution heading text, row 0650.|
|080fc68c|-|0x09dd55f6|REF_ADD|09dd55f6|game_str_de_0650|lit_game_str_de_0650_c68c|080fc688|DE caution heading text, row 0650.|
|080fc6c8|-|0x09dc9ed6|REF_ADD|09dc9ed6|game_str_en_0650|lit_game_str_en_0650_c6c8|080fc690|EN caution heading text, row 0650.|
|080fc6cc|-|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_c6cc|080fc69e|Use the EWRAM base to read the settings language at offset 0x6c2c.|
|080fc6d0|-|0x00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|lit_gsettings_offset_c6d0|080fc6a0|Add this EWRAM offset to read the language in bits 2:0.|
|080fc6d4|-|0x09dbef8e|REF_ADD|09dbef8e|game_str_ja_0650|lit_game_str_ja_0650_c6d4|080fc6ba|JA caution heading text, row 0650.|
|080fc6d8|-|0x0003aa48|EQ_NEW|-|GAME_STR_JA_TO_ES_0650_DELTA|lit_game_str_ja_to_es_0650_delta_c6d8|080fc6c0|Add the offset from the JA caution heading to its ES translation.|
|080fc6e0|-|0x09dedde8|REF_ADD|09dedde8|game_str_it_0650|lit_game_str_it_0650_c6e0|080fc6dc|IT caution heading text, row 0650.|
|080fc6e8|-|0x09de1926|REF_ADD|09de1926|game_str_fr_0650|lit_game_str_fr_0650_c6e8|080fc6e4|FR caution heading text, row 0650.|
|080fc6f0|-|0x09dd55f6|REF_ADD|09dd55f6|game_str_de_0650|lit_game_str_de_0650_c6f0|080fc6ec|DE caution heading text, row 0650.|
|080fc734|-|0x09dc9ed6|REF_ADD|09dc9ed6|game_str_en_0650|lit_game_str_en_0650_c734|080fc6f4|EN caution heading text, row 0650.|
|080fc738|-|0x02006ed0|REF_ADD|02006ed0|gFontJpCtx|lit_gfontjpctx_c738|080fc700|Set bit 6 at gFontJpCtx+0x15 before rendering the erase warning body.|
|080fc73c|-|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_c73c|080fc70a|Use the EWRAM base to read the settings language at offset 0x6c2c.|
|080fc740|-|0x00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|lit_gsettings_offset_c740|080fc70c|Add this EWRAM offset to read the language in bits 2:0.|
|080fc744|-|0x09dbeeea|REF_ADD|09dbeeea|game_str_ja_0649|lit_game_str_ja_0649_c744|080fc726|JA erase warning body text, row 0649.|
|080fc748|-|0x0003aa0a|EQ_NEW|-|GAME_STR_JA_TO_ES_0649_DELTA|lit_game_str_ja_to_es_0649_delta_c748|080fc72c|Add the offset from the JA erase warning body to its ES translation.|
|080fc750|-|0x09dedd04|REF_ADD|09dedd04|game_str_it_0649|lit_game_str_it_0649_c750|080fc74c|IT erase warning body text, row 0649.|
|080fc758|-|0x09de182a|REF_ADD|09de182a|game_str_fr_0649|lit_game_str_fr_0649_c758|080fc754|FR erase warning body text, row 0649.|
|080fc760|-|0x09dd5508|REF_ADD|09dd5508|game_str_de_0649|lit_game_str_de_0649_c760|080fc75c|DE erase warning body text, row 0649.|
|080fc7b4|-|0x09dc9e1c|REF_ADD|09dc9e1c|game_str_en_0649|lit_game_str_en_0649_c7b4|080fc764|EN erase warning body text, row 0649.|
|080fc7b8|-|0x06004440|REF_ADD|06004440|ERASE_WARNING_BG_TILES|lit_erase_warning_bg_tiles_c7b8|080fc770|Commit the erase warning text to BG tile 34 at 0x06004440.|
|080fc7bc|-|0x03000040|REF_ADD|03000040|gPrng|lit_gprng_c7bc|080fc780|Read or update the setup stage at offset 0x204.|
|080fc7ec|-|0x03000040|REF_ADD|03000040|gPrng|lit_gprng_c7ec|080fc7de|Read or update the setup stage at offset 0x204.|
|080fc838|-|0xffffc03f|EQ_REUSE|-|LANG_SELECT_STAGE_CLEAR_MASK|lit_lang_select_stage_clear_mask_c838|080fc80c|Clear bits 13:6 at gPrng+0x204 before setting the setup stage.|
|080fc850|-|0x080fde9d|REF_ADD|080fde9d|dispatch_game_text_scene_step_by_table+1|lit_dispatch_game_text_scene_step_by_table_c850|080fc84a|Install the Thumb game text handler when leaving the erase warning.|
|080fc878|-|0x03000040|REF_ADD|03000040|gPrng|lit_gprng_c878|080fc86a|Read or update the setup stage at offset 0x204.|
|080fc91c|-|0x06004000|REF_ADD|06004000|BG_CHAR_VRAM_CB2|lit_bg_char_vram_cb2_c91c|080fc888|Clear 0x8000 bytes of BG VRAM starting at 0x06004000.|
|080fc920|-|0x06010000|REF_ADD|06010000|OBJ_TILE_VRAM_BASE|lit_obj_tile_vram_base_c920|080fc8a0|Clear 0x8000 bytes of OBJ tile memory.|
|080fc924|-|0x09e13484|REF_ADD|09e13484|name_prompt_bg_bundle|lit_name_prompt_bg_bundle_c924|080fc8ac|Load the name prompt background with 12 tiles and a 30 by 20 map.|
|080fc928|-|0x02006ed0|REF_ADD|02006ed0|gFontJpCtx|lit_gfontjpctx_c928|080fc8be|Select the text font from the language and update its flags and glyph base.|
|080fc92c|-|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_c92c|080fc8c0|Use the EWRAM base to read the settings language at offset 0x6c2c.|
|080fc930|-|0x00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|lit_gsettings_offset_c930|080fc8c2|Add this EWRAM offset to read the language in bits 2:0.|
|080fc934|-|0x09e5f854|REF_ADD|09e5f854|font_jp_base_table|lit_font_jp_base_table_c934|080fc8e0|Index the font base table with the low two font flags.|
|080fc938|-|0x09dbefc8|REF_ADD|09dbefc8|game_str_ja_0652|lit_game_str_ja_0652_c938|080fc910|JA name prompt text, row 0652.|
|080fc93c|-|0x0003aa52|EQ_NEW|-|GAME_STR_JA_TO_ES_0652_DELTA|lit_game_str_ja_to_es_0652_delta_c93c|080fc916|Add the offset from the JA name prompt to its ES translation.|
|080fc944|-|0x09dede26|REF_ADD|09dede26|game_str_it_0652|lit_game_str_it_0652_c944|080fc940|IT name prompt text, row 0652.|
|080fc94c|-|0x09de1964|REF_ADD|09de1964|game_str_fr_0652|lit_game_str_fr_0652_c94c|080fc948|FR name prompt text, row 0652.|
|080fc954|-|0x09dd5638|REF_ADD|09dd5638|game_str_de_0652|lit_game_str_de_0652_c954|080fc950|DE name prompt text, row 0652.|
|080fc990|-|0x09dc9f12|REF_ADD|09dc9f12|game_str_en_0652|lit_game_str_en_0652_c990|080fc958|EN name prompt text, row 0652.|
|080fc994|-|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_c994|080fc966|Use the EWRAM base to read the settings language at offset 0x6c2c.|
|080fc998|-|0x00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|lit_gsettings_offset_c998|080fc968|Add this EWRAM offset to read the language in bits 2:0.|
|080fc99c|-|0x09dbefc8|REF_ADD|09dbefc8|game_str_ja_0652|lit_game_str_ja_0652_c99c|080fc982|JA name prompt text, row 0652.|
|080fc9a0|-|0x0003aa52|EQ_NEW|-|GAME_STR_JA_TO_ES_0652_DELTA|lit_game_str_ja_to_es_0652_delta_c9a0|080fc988|Add the offset from the JA name prompt to its ES translation.|
|080fc9a8|-|0x09dede26|REF_ADD|09dede26|game_str_it_0652|lit_game_str_it_0652_c9a8|080fc9a4|IT name prompt text, row 0652.|
|080fc9b0|-|0x09de1964|REF_ADD|09de1964|game_str_fr_0652|lit_game_str_fr_0652_c9b0|080fc9ac|FR name prompt text, row 0652.|
|080fc9b8|-|0x09dd5638|REF_ADD|09dd5638|game_str_de_0652|lit_game_str_de_0652_c9b8|080fc9b4|DE name prompt text, row 0652.|
|080fc9f0|-|0x09dc9f12|REF_ADD|09dc9f12|game_str_en_0652|lit_game_str_en_0652_c9f0|080fc9bc|EN name prompt text, row 0652.|
|080fc9f4|-|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_c9f4|080fc9c8|Use the EWRAM base to read the settings language at offset 0x6c2c.|
|080fc9f8|-|0x00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|lit_gsettings_offset_c9f8|080fc9ca|Add this EWRAM offset to read the language in bits 2:0.|
|080fc9fc|-|0x09dbefc8|REF_ADD|09dbefc8|game_str_ja_0652|lit_game_str_ja_0652_c9fc|080fc9e4|JA name prompt text, row 0652.|
|080fca00|-|0x0003aa52|EQ_NEW|-|GAME_STR_JA_TO_ES_0652_DELTA|lit_game_str_ja_to_es_0652_delta_ca00|080fc9ea|Add the offset from the JA name prompt to its ES translation.|
|080fca08|-|0x09dede26|REF_ADD|09dede26|game_str_it_0652|lit_game_str_it_0652_ca08|080fca04|IT name prompt text, row 0652.|
|080fca10|-|0x09de1964|REF_ADD|09de1964|game_str_fr_0652|lit_game_str_fr_0652_ca10|080fca0c|FR name prompt text, row 0652.|
|080fca18|-|0x09dd5638|REF_ADD|09dd5638|game_str_de_0652|lit_game_str_de_0652_ca18|080fca14|DE name prompt text, row 0652.|
|080fca54|-|0x09dc9f12|REF_ADD|09dc9f12|game_str_en_0652|lit_game_str_en_0652_ca54|080fca1c|EN name prompt text, row 0652.|
|080fca58|-|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_ca58|080fca2a|Use the EWRAM base to read the settings language at offset 0x6c2c.|
|080fca5c|-|0x00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|lit_gsettings_offset_ca5c|080fca2c|Add this EWRAM offset to read the language in bits 2:0.|
|080fca60|-|0x09dbefc8|REF_ADD|09dbefc8|game_str_ja_0652|lit_game_str_ja_0652_ca60|080fca46|JA name prompt text, row 0652.|
|080fca64|-|0x0003aa52|EQ_NEW|-|GAME_STR_JA_TO_ES_0652_DELTA|lit_game_str_ja_to_es_0652_delta_ca64|080fca4c|Add the offset from the JA name prompt to its ES translation.|
|080fca6c|-|0x09dede26|REF_ADD|09dede26|game_str_it_0652|lit_game_str_it_0652_ca6c|080fca68|IT name prompt text, row 0652.|
|080fca74|-|0x09de1964|REF_ADD|09de1964|game_str_fr_0652|lit_game_str_fr_0652_ca74|080fca70|FR name prompt text, row 0652.|
|080fca7c|-|0x09dd5638|REF_ADD|09dd5638|game_str_de_0652|lit_game_str_de_0652_ca7c|080fca78|DE name prompt text, row 0652.|
|080fcac8|-|0x09dc9f12|REF_ADD|09dc9f12|game_str_en_0652|lit_game_str_en_0652_cac8|080fca80|EN name prompt text, row 0652.|
|080fcacc|-|0x06004200|REF_ADD|06004200|CARD_BROWSER_DETAIL_BG_TILES|lit_card_browser_detail_bg_tiles_cacc|080fca8c|Commit the name prompt to BG tile 16 at 0x06004200.|
|080fcaf8|-|0x03000040|REF_ADD|03000040|gPrng|lit_gprng_caf8|080fcaee|Read or update the setup stage at offset 0x204.|
|080fcb30|-|0xffffc03f|EQ_REUSE|-|LANG_SELECT_STAGE_CLEAR_MASK|lit_lang_select_stage_clear_mask_cb30|080fcb24|Clear bits 13:6 at gPrng+0x204 before setting the setup stage.|
|080fcb54|-|0x03000040|REF_ADD|03000040|gPrng|lit_gprng_cb54|080fcb48|Read or update the setup stage at offset 0x204.|
|080fcbb4|-|0x02006e48|REF_ADD|02006e48|gPlayerName|lit_gplayername_cbb4|080fcb58|Name editor destination and base of the player name and icon fields.|
|080fcbb8|-|0xfffffde4|EQ_NEW|-|PLAYER_NAME_TO_SETTINGS_DELTA|lit_player_name_to_settings_delta_cbb8|080fcb5a|Subtract 0x21c from gPlayerName to read the saved language byte.|
|080fcbbc|-|0x03000040|REF_ADD|03000040|gPrng|lit_gprng_cbbc|080fcb78|Read the editor status and name buffer, then update the setup state.|
|080fcbc0|-|0x0000023a|EQ_REUSE|-|GPRNG_MAIN_MENU_LAYOUT_FLAGS_OFFSET|lit_gprng_main_menu_layout_flags_offset_cbc0|080fcb7a|Test bit 0 at gPrng+0x23a after the name editor returns nonzero.|
|080fcbc4|-|0x0000021a|EQ_NEW|-|GPRNG_NAME_EDIT_BUFFER_OFFSET|lit_gprng_name_edit_buffer_offset_cbc4|080fcb88|Copy 14 bytes from the name editor buffer at gPrng+0x21a.|
|080fcbe0|-|0xffc03fff|EQ_REUSE|-|NAME_INPUT_PAGE_STATE_CLEAR|lit_name_input_page_state_clear_cbe0|080fcbd6|Clear bits 21:14 at gPrng+0x204 for the nested page or blink counter.|
|080fcbf4|-|0x03000040|REF_ADD|03000040|gPrng|lit_gprng_cbf4|080fcbe8|Read or update the setup stage at offset 0x204.|
|080fcc24|-|0x03000040|REF_ADD|03000040|gPrng|lit_gprng_cc24|080fcc18|Read or update the setup stage at offset 0x204.|
|080fcd30|-|0x03000040|REF_ADD|03000040|gPrng|lit_gprng_cd30|080fcc2c|Read the icon selection buttons and update the stage or blink counter.|
|080fcd34|-|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_cd34|080fcc44,080fcc78,080fccac|Use the EWRAM base to access the player icon byte at offset 0x6e57.|
|080fcd38|-|0x00006e57|EQ_REUSE|-|PLAYER_ICON_NAME_MODE_EWRAM_OFFSET|lit_player_icon_name_mode_ewram_offset_cd38|080fcc46,080fcc7a,080fccae|Update the selected icon in bits 6:3 of the player name mode byte.|
|080fcd3c|-|0xffc03fff|EQ_REUSE|-|NAME_INPUT_PAGE_STATE_CLEAR|lit_name_input_page_state_clear_cd3c|080fcce8|Clear bits 21:14 at gPrng+0x204 for the nested page or blink counter.|
|080fcd40|-|0xffffc03f|EQ_REUSE|-|LANG_SELECT_STAGE_CLEAR_MASK|lit_lang_select_stage_clear_mask_cd40|080fccfc,080fcd1c|Clear bits 13:6 at gPrng+0x204 before setting the setup stage.|
|080fcd78|-|0xffc03fff|EQ_REUSE|-|NAME_INPUT_PAGE_STATE_CLEAR|lit_name_input_page_state_clear_cd78|080fcd5c|Mask bits 21:14 at gPrng+0x204 before inserting the incremented icon blink counter.|
|080fcdb4|-|0xffc03fff|EQ_REUSE|-|NAME_INPUT_PAGE_STATE_CLEAR|lit_name_input_page_state_clear_cdb4|080fcd96|Clear bits 21:14 at gPrng+0x204 for the nested page or blink counter.|
|080fcdb8|-|0xffffc03f|EQ_REUSE|-|LANG_SELECT_STAGE_CLEAR_MASK|lit_lang_select_stage_clear_mask_cdb8|080fcdaa|Clear bits 13:6 at gPrng+0x204 before setting the setup stage.|
|080fce34|-|0x02006ed0|REF_ADD|02006ed0|gFontJpCtx|lit_gfontjpctx_ce34|080fcdd6|Select the text font from the language and update its flags and glyph base.|
|080fce38|-|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_ce38|080fcdd8|Use the EWRAM base to read the settings language at offset 0x6c2c.|
|080fce3c|-|0x00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|lit_gsettings_offset_ce3c|080fcdda|Add this EWRAM offset to read the language in bits 2:0.|
|080fce40|-|0x09e5f854|REF_ADD|09e5f854|font_jp_base_table|lit_font_jp_base_table_ce40|080fcdf8|Index the font base table with the low two font flags.|
|080fce44|-|0x09dbeffc|REF_ADD|09dbeffc|game_str_ja_0654|lit_game_str_ja_0654_ce44|080fce28|JA starter deck prompt text, row 0654.|
|080fce48|-|0x0003aa4a|EQ_NEW|-|GAME_STR_JA_TO_ES_0654_DELTA|lit_game_str_ja_to_es_0654_delta_ce48|080fce2e|Add the offset from the JA starter deck prompt to its ES translation.|
|080fce50|-|0x09dede50|REF_ADD|09dede50|game_str_it_0654|lit_game_str_it_0654_ce50|080fce4c|IT starter deck prompt text, row 0654.|
|080fce58|-|0x09de198e|REF_ADD|09de198e|game_str_fr_0654|lit_game_str_fr_0654_ce58|080fce54|FR starter deck prompt text, row 0654.|
|080fce60|-|0x09dd5660|REF_ADD|09dd5660|game_str_de_0654|lit_game_str_de_0654_ce60|080fce5c|DE starter deck prompt text, row 0654.|
|080fce9c|-|0x09dc9f34|REF_ADD|09dc9f34|game_str_en_0654|lit_game_str_en_0654_ce9c|080fce64|EN starter deck prompt text, row 0654.|
|080fcea0|-|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_cea0|080fce72|Use the EWRAM base to read the settings language at offset 0x6c2c.|
|080fcea4|-|0x00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|lit_gsettings_offset_cea4|080fce74|Add this EWRAM offset to read the language in bits 2:0.|
|080fcea8|-|0x09dbeffc|REF_ADD|09dbeffc|game_str_ja_0654|lit_game_str_ja_0654_cea8|080fce8e|JA starter deck prompt text, row 0654.|
|080fceac|-|0x0003aa4a|EQ_NEW|-|GAME_STR_JA_TO_ES_0654_DELTA|lit_game_str_ja_to_es_0654_delta_ceac|080fce94|Add the offset from the JA starter deck prompt to its ES translation.|
|080fceb4|-|0x09dede50|REF_ADD|09dede50|game_str_it_0654|lit_game_str_it_0654_ceb4|080fceb0|IT starter deck prompt text, row 0654.|
|080fcebc|-|0x09de198e|REF_ADD|09de198e|game_str_fr_0654|lit_game_str_fr_0654_cebc|080fceb8|FR starter deck prompt text, row 0654.|
|080fcec4|-|0x09dd5660|REF_ADD|09dd5660|game_str_de_0654|lit_game_str_de_0654_cec4|080fcec0|DE starter deck prompt text, row 0654.|
|080fcefc|-|0x09dc9f34|REF_ADD|09dc9f34|game_str_en_0654|lit_game_str_en_0654_cefc|080fcec8|EN starter deck prompt text, row 0654.|
|080fcf00|-|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_cf00|080fced4|Use the EWRAM base to read the settings language at offset 0x6c2c.|
|080fcf04|-|0x00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|lit_gsettings_offset_cf04|080fced6|Add this EWRAM offset to read the language in bits 2:0.|
|080fcf08|-|0x09dbeffc|REF_ADD|09dbeffc|game_str_ja_0654|lit_game_str_ja_0654_cf08|080fcef0|JA starter deck prompt text, row 0654.|
|080fcf0c|-|0x0003aa4a|EQ_NEW|-|GAME_STR_JA_TO_ES_0654_DELTA|lit_game_str_ja_to_es_0654_delta_cf0c|080fcef6|Add the offset from the JA starter deck prompt to its ES translation.|
|080fcf14|-|0x09dede50|REF_ADD|09dede50|game_str_it_0654|lit_game_str_it_0654_cf14|080fcf10|IT starter deck prompt text, row 0654.|
|080fcf1c|-|0x09de198e|REF_ADD|09de198e|game_str_fr_0654|lit_game_str_fr_0654_cf1c|080fcf18|FR starter deck prompt text, row 0654.|
|080fcf24|-|0x09dd5660|REF_ADD|09dd5660|game_str_de_0654|lit_game_str_de_0654_cf24|080fcf20|DE starter deck prompt text, row 0654.|
|080fcf60|-|0x09dc9f34|REF_ADD|09dc9f34|game_str_en_0654|lit_game_str_en_0654_cf60|080fcf28|EN starter deck prompt text, row 0654.|
|080fcf64|-|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_cf64|080fcf36|Use the EWRAM base to read the settings language at offset 0x6c2c.|
|080fcf68|-|0x00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|lit_gsettings_offset_cf68|080fcf38|Add this EWRAM offset to read the language in bits 2:0.|
|080fcf6c|-|0x09dbeffc|REF_ADD|09dbeffc|game_str_ja_0654|lit_game_str_ja_0654_cf6c|080fcf52|JA starter deck prompt text, row 0654.|
|080fcf70|-|0x0003aa4a|EQ_NEW|-|GAME_STR_JA_TO_ES_0654_DELTA|lit_game_str_ja_to_es_0654_delta_cf70|080fcf58|Add the offset from the JA starter deck prompt to its ES translation.|
|080fcf78|-|0x09dede50|REF_ADD|09dede50|game_str_it_0654|lit_game_str_it_0654_cf78|080fcf74|IT starter deck prompt text, row 0654.|
|080fcf80|-|0x09de198e|REF_ADD|09de198e|game_str_fr_0654|lit_game_str_fr_0654_cf80|080fcf7c|FR starter deck prompt text, row 0654.|
|080fcf88|-|0x09dd5660|REF_ADD|09dd5660|game_str_de_0654|lit_game_str_de_0654_cf88|080fcf84|DE starter deck prompt text, row 0654.|
|080fd0b0|-|0x09dc9f34|REF_ADD|09dc9f34|game_str_en_0654|lit_game_str_en_0654_d0b0|080fcf8c|EN starter deck prompt text, row 0654.|
|080fd0b4|-|0x06004200|REF_ADD|06004200|CARD_BROWSER_DETAIL_BG_TILES|lit_card_browser_detail_bg_tiles_d0b4|080fcf98|Clear 0x4b00 bytes and commit the starter deck prompt at BG tile 16.|
|080fd0b8|-|0x06010000|REF_ADD|06010000|OBJ_TILE_VRAM_BASE|lit_obj_tile_vram_base_d0b8|080fcfac|Clear OBJ VRAM, then write the starter deck art in 16 rows.|
|080fd0bc|-|0x09e14cd4|REF_ADD|09e14cd4|starter_deck_obj_tiles|lit_starter_deck_obj_tiles_d0bc|080fcfb8|Copy 16 rows of 0x400 bytes of starter deck OBJ graphics.|
|080fd0c0|-|0x05000200|REF_ADD|05000200|OBJ_PALRAM_BASE|lit_obj_palram_base_d0c0|080fcfc8|Copy 64 colors for the starter deck tiles to OBJ palette entries 0 through 63.|
|080fd0c4|-|0x09e14ad4|REF_ADD|09e14ad4|starter_deck_obj_palette|lit_starter_deck_obj_palette_d0c4|080fcfca|Copy the first 64 colors to the OBJ palette.|
|080fd0c8|-|0x02006ed0|REF_ADD|02006ed0|gFontJpCtx|lit_gfontjpctx_d0c8|080fcfda|Select the text font from the language and update its flags and glyph base.|
|080fd0cc|-|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_d0cc|080fcfdc|Use the EWRAM base to read the settings language at offset 0x6c2c.|
|080fd0d0|-|0x00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|lit_gsettings_offset_d0d0|080fcfde|Add this EWRAM offset to read the language in bits 2:0.|
|080fd0d4|-|0x09e5f854|REF_ADD|09e5f854|font_jp_base_table|lit_font_jp_base_table_d0d4|080fcffc|Index the font base table with the low two font flags.|
|080fd0d8|-|0x08000f40|REF_ADD|08000f40|game_str_pointer_table|lit_game_str_pointer_table_d0d8|080fd01e|Use six language offsets per row to look up the preset names.|
|080fd0dc|-|0x09db9c10|REF_ADD|09db9c10|game_str_ja|lit_game_str_ja_d0dc|080fd024|Add this base to each language offset when reading the six preset names.|
|080fd0e0|-|0x000005e7|EQ_REUSE|-|STARTER_DECK_FIRST_PRESET_TEXT_ID|lit_starter_deck_first_preset_text_id_d0e0|080fd02a|Add the preset index to the first of six starter deck text IDs.|
|080fd0e4|-|0x06012000|REF_ADD|06012000|vram_obj_tile_base_12000|lit_vram_obj_tile_base_12000_d0e4|080fd090|Blit the six starter deck names to OBJ tile 0x100 for palette bank 7.|
|080fd0e8|-|0x050002e0|REF_ADD|050002e0|duel_field_panel_obj_palette_ram|lit_duel_field_panel_obj_palette_ram_d0e8|080fd098|Copy the text palette to OBJ bank 7, entries 112 through 127.|
|080fd0ec|-|0x09ccd290|REF_ADD|09ccd290|name_o_palette_data|lit_name_o_palette_data_d0ec|080fd09a|Copy 16 colors for the starter deck names to OBJ palette bank 7.|
|080fd0f0|-|0x020297e4|REF_ADD|020297e4|gSaveChoiceState|lit_gsavechoicestate_d0f0|080fd0a2|Clear starter deck selection bits 4:2 after drawing the six names.|
|080fd120|-|0x03000040|REF_ADD|03000040|gPrng|lit_gprng_d120|080fd116|Read or update the setup stage at offset 0x204.|
|080fd1dc|-|0x03000040|REF_ADD|03000040|gPrng|lit_gprng_d1dc|080fd12a|Read the deck selection buttons, then clear the blink counter on acceptance.|
|080fd1e0|-|0x020297e4|REF_ADD|020297e4|gSaveChoiceState|lit_gsavechoicestate_d1e0|080fd142,080fd174,080fd1a8|Change or read the selected starter deck in bits 4:2.|
|080fd1e4|-|0xffc03fff|EQ_REUSE|-|NAME_INPUT_PAGE_STATE_CLEAR|lit_name_input_page_state_clear_d1e4|080fd1bc|Clear bits 21:14 at gPrng+0x204 for the nested page or blink counter.|
|080fd1e8|-|0xffffc03f|EQ_REUSE|-|LANG_SELECT_STAGE_CLEAR_MASK|lit_lang_select_stage_clear_mask_d1e8|080fd1d0|Clear bits 13:6 at gPrng+0x204 before setting the setup stage.|
|080fd21c|-|0xffc03fff|EQ_REUSE|-|NAME_INPUT_PAGE_STATE_CLEAR|lit_name_input_page_state_clear_d21c|080fd204|Mask bits 21:14 at gPrng+0x204 before inserting the incremented deck blink counter.|
|080fd2b8|-|0x020297e4|REF_ADD|020297e4|gSaveChoiceState|lit_gsavechoicestate_d2b8|080fd250|Test bit 1 of the save choice to choose setup or the main menu.|
|080fd2bc|-|0x03000040|REF_ADD|03000040|gPrng|lit_gprng_d2bc|080fd25c|Clear gPrng+0x174 and set the new game setup stage to 20.|
|080fd2c0|-|0x04000008|REF_ADD|04000008|BG0CNT|lit_bg0cnt_d2c0|080fd26e|Write BG0CNT = 4, then configure BG1CNT at the next halfword.|
|080fd2c4|-|0x00000105|EQ_REUSE|-|DISPLAY_INIT_BG1CNT|lit_display_init_bg1cnt_d2c4|080fd276|Set BG1CNT to 0x0105 after setting BG0CNT to 4.|
|080fd2c8|-|0x06004000|REF_ADD|06004000|BG_CHAR_VRAM_CB2|lit_bg_char_vram_cb2_d2c8|080fd284|Clear 0x8000 bytes of BG VRAM starting at 0x06004000.|
|080fd2cc|-|0x06010000|REF_ADD|06010000|OBJ_TILE_VRAM_BASE|lit_obj_tile_vram_base_d2cc|080fd29c|Clear 0x8000 bytes of OBJ tile memory.|
|080fd2d0|-|0xffffc03f|EQ_REUSE|-|LANG_SELECT_STAGE_CLEAR_MASK|lit_lang_select_stage_clear_mask_d2d0|080fd2aa|Clear bits 13:6 at gPrng+0x204 before setting the setup stage.|
|080fd2ec|-|0x080e7e0d|REF_ADD|080e7e0d|tick_main_menu_scene+1|lit_tick_main_menu_scene_d2ec|080fd2d4|Thumb main menu handler installed after setup or an existing save choice.|

### 原生目标

|目标地址|现主标签|落地主标签|原生入边数|
|---|---|---|---|
|02000000|EWRAM_BASE|EWRAM_BASE|346|
|02006e48|gPlayerName|gPlayerName|5|
|02006ed0|gFontJpCtx|gFontJpCtx|219|
|020297e4|gSaveChoiceState|gSaveChoiceState|8|
|03000040|gPrng|gPrng|483|
|04000008|BG0CNT|BG0CNT|169|
|05000200|OBJ_PALRAM_BASE|OBJ_PALRAM_BASE|39|
|050002e0|duel_field_panel_obj_palette_ram|duel_field_panel_obj_palette_ram|3|
|06004000|BG_CHAR_VRAM_CB2|BG_CHAR_VRAM_CB2|25|
|06004200|CARD_BROWSER_DETAIL_BG_TILES|CARD_BROWSER_DETAIL_BG_TILES|4|
|06004440|-|ERASE_WARNING_BG_TILES|0|
|06010000|OBJ_TILE_VRAM_BASE|OBJ_TILE_VRAM_BASE|78|
|06012000|vram_obj_tile_base_12000|vram_obj_tile_base_12000|3|
|08000f40|game_str_pointer_table|game_str_pointer_table|233|
|080e7e0d|tick_main_menu_scene+1|tick_main_menu_scene+1|5|
|080fc2f5|dispatch_pack_init_state_machine+1|dispatch_new_game_setup_frame+1|1|
|080fc32c|PTR_DAT_080fc32c|new_game_step_targets|1|
|080fc498|DAT_080fc498|new_game_reveal_save_choice|1|
|080fc4bc|DAT_080fc4bc|new_game_draw_erase_warning|1|
|080fc7c0|DAT_080fc7c0|new_game_reveal_erase_warning|1|
|080fc7f0|DAT_080fc7f0|new_game_poll_erase_warning|1|
|080fc83c|DAT_080fc83c|new_game_cancel_erase_warning|1|
|080fc854|DAT_080fc854|new_game_darken_before_name|1|
|080fc87c|DAT_080fc87c|new_game_draw_name_prompt|1|
|080fcad0|DAT_080fcad0|new_game_reveal_name_prompt|1|
|080fcafc|DAT_080fcafc|new_game_poll_name_prompt|1|
|080fcb34|DAT_080fcb34|new_game_darken_before_editor|1|
|080fcb58|DAT_080fcb58|new_game_edit_player_name|1|
|080fcbe4|DAT_080fcbe4|new_game_init_icon_selection|1|
|080fcbf8|DAT_080fcbf8|new_game_reveal_icons|1|
|080fcc28|DAT_080fcc28|new_game_select_icon|1|
|080fcd44|DAT_080fcd44|new_game_confirm_icon|1|
|080fcdbc|DAT_080fcdbc|new_game_draw_starter_decks|1|
|080fd0f4|DAT_080fd0f4|new_game_reveal_starter_decks|1|
|080fd124|DAT_080fd124|new_game_select_starter_deck|1|
|080fd1c2|-|new_game_advance_stage|0|
|080fd1ec|DAT_080fd1ec|new_game_confirm_deck_and_save|1|
|080fd242|DAT_080fd242|new_game_apply_save_choice|1|
|080fd2d6|-|new_game_install_handler|0|
|080fd2da|exit_pack_init_with_failure|exit_pack_init_with_failure|72|
|080fde9d|dispatch_game_text_scene_step_by_table+1|dispatch_game_text_scene_step_by_table+1|1|
|09ccd290|name_o_palette_data|name_o_palette_data|28|
|09db9c10|game_str_ja|game_str_ja|97|
|09dbeeea|-|game_str_ja_0649|0|
|09dbef8e|-|game_str_ja_0650|0|
|09dbefc8|-|game_str_ja_0652|0|
|09dbeffc|-|game_str_ja_0654|0|
|09dc9e1c|-|game_str_en_0649|0|
|09dc9ed6|-|game_str_en_0650|0|
|09dc9f12|-|game_str_en_0652|0|
|09dc9f34|-|game_str_en_0654|0|
|09dd5508|-|game_str_de_0649|0|
|09dd55f6|-|game_str_de_0650|0|
|09dd5638|-|game_str_de_0652|0|
|09dd5660|-|game_str_de_0654|0|
|09de182a|-|game_str_fr_0649|0|
|09de1926|-|game_str_fr_0650|0|
|09de1964|-|game_str_fr_0652|0|
|09de198e|-|game_str_fr_0654|0|
|09dedd04|-|game_str_it_0649|0|
|09dedde8|-|game_str_it_0650|0|
|09dede26|-|game_str_it_0652|0|
|09dede50|-|game_str_it_0654|0|
|09e1270c|no_save_bg_bundle|no_save_bg_bundle|2|
|09e13484|-|name_prompt_bg_bundle|0|
|09e14ad4|-|starter_deck_obj_palette|0|
|09e14cd4|-|starter_deck_obj_tiles|0|
|09e5f854|font_jp_base_table|font_jp_base_table|263|

68 行中 20 行同名保留原身份。080fc2f5 的动态符号由 080fc2f4 的函数改名自动随动。其余 47 行新建 USER_DEFINED 主标签，包括表首、20 个分派目标、两个共享尾、20 条既有文字、一个 VRAM 地址和三处新结构实体。原有非主标签和既有入边保留。既有 06012000 的 USER vram_obj_tile_base_12000 保留，补 GNU 同名绝对别名。保留不同用途的 OPP_CARD_NAME_TILE_VRAM、050002e0 的 duel_field_panel_obj_palette_ram、06004200 的 CARD_BROWSER_DETAIL_BG_TILES 和 06004000 的 BG_CHAR_VRAM_CB2，不从别的界面名称推断当前界面用途。09db..09de 区间文本均沿用生成源码精确地址和 ELF 名字，保留既有 /string 或原始单位。09db9c10 选择现原生主名 game_str_ja，09ccd290 选择 name_o_palette_data。08000f40、09e1270c、09e5f854 已结构化。无须改生成文件、改已有源表或为已有实体再设 .equ。

### 正式常量和绝对地址

|新增名称|原值|权威路径|
|---|---|---|
|GPRNG_NAME_EDIT_BUFFER_OFFSET|0x0000021a|constants/card_info.inc|
|PLAYER_NAME_TO_SETTINGS_DELTA|0xfffffde4|constants/card_info.inc|
|GAME_STR_JA_TO_ES_0649_DELTA|0x0003aa0a|constants/card_info.inc|
|GAME_STR_JA_TO_ES_0650_DELTA|0x0003aa48|constants/card_info.inc|
|GAME_STR_JA_TO_ES_0652_DELTA|0x0003aa52|constants/card_info.inc|
|GAME_STR_JA_TO_ES_0654_DELTA|0x0003aa4a|constants/card_info.inc|
|ERASE_WARNING_BG_TILES|0x06004440|constants/gba_mem.inc|
|vram_obj_tile_base_12000|0x06012000|constants/gba_mem.inc|

前六项为新增原生 equate，在 15 个槽使用。后两项只建 GNU 绝对定义，对应原生地址引用。既有 ELF、constants 与原生 equate 清单中未找到前六项的等值定义。080fcbb8 的 0xfffffde4 是补码差值 -0x21c，080fcb5c 将其加到 02006e48 得 02006c2c。080fcbc4 的 0x21a 由 080fcb8a 加 gPrng，作为 14 B 名字来源。其它四项由 JA、ES 行标签实差推得，见第六节。06004440 = 06004000 + 34*32，06012000 = 06010000 + 0x100*32。后二者按原生主名使用，不重复建 RAM 或 ROM 类型的绑定。

### 复用 equate

|既有名|原值|原绑定数|
|---|---|---|
|DISPLAY_INIT_BG1CNT|0x00000105|4|
|GPRNG_MAIN_MENU_LAYOUT_FLAGS_OFFSET|0x0000023a|2|
|GSETTINGS_OFFSET|0x00006c2c|317|
|LANG_SELECT_STAGE_CLEAR_MASK|0xffffc03f|16|
|NAME_INPUT_PAGE_STATE_CLEAR|0xffc03fff|19|
|PLAYER_ICON_NAME_MODE_EWRAM_OFFSET|0x00006e57|7|
|STARTER_DECK_FIRST_PRESET_TEXT_ID|0x000005e7|1|
|TEXT_RENDER_FLAG_LAYER2|0x00008002|3|

逐值查 ELF 和原生 getValue，保留全部旧绑定。DISPLAY_INIT_BG1CNT 用于 0400000a。GPRNG_MAIN_MENU_LAYOUT_FLAGS_OFFSET 在 080fcb7a 和 080fdd4e 对应同一 +0x23a 字节。LANG_SELECT_STAGE_CLEAR_MASK 清除 +0x204 半字位 13:6，沿用同位域既有定义，避免借用 +0x202 的 GPRNG_STEP_CTR_MASK。NAME_INPUT_PAGE_STATE_CLEAR 处理 +0x204 整字位 21:14，在本路径用于编辑子页和两类确认闪烁计数。0x6e57 命中已证实姓名图标字节。0x8002 是文本参数，0x5e7 是首个预设文字 ID。

## 五、误名订正和依赖

|入口|原生旧名|新名|直接 BL / 实际奇值|理由|
|---|---|---|---|---|
|080fc2f4|dispatch_pack_init_state_machine|dispatch_new_game_setup_frame|0 BL / 1 odd ROM|080fdd62 installs this callback. Cases 25, 28, 32 and 33 edit the name, choose the icon and starter deck, and save.|

- 保留 080fc2f4 的 Function、签名类型、参数、命名空间和既有调用约定。仅改函数名、body、plate。doc/dev/naming-proposals.csv 仅将 0x080fc2f4 行第二列改为 dispatch_new_game_setup_frame，保留 prng_080fc2f4,3,prng。其他函数与 CSV 无增删。原入口没有直接 BL，已有装载点由 asm/22_cardlist_scene.s:24..28 和 47..48 证明。
- 080fdd62 原 READ 和 ANALYSIS PARAM 到 080fc2f5 均保留。asm/22_cardlist_scene.s:48 的 080fdd94 原 /undefined4、DAT_080fdd94、空 EOL 和既有 READ 保留，只新增 DATA，GNU 改 .word dispatch_new_game_setup_frame+1。080fdd3c 的原 plate 仅把 install the Thumb handler at 0x080fc2f4 改为 install dispatch_new_game_setup_frame。保留其函数名、body、签名和其余正文。
- 080fd2da 原注把零当作失败并称为 pack 初始化，和成功写存档后同样经过此处的指令链冲突。本段仅更正与本入口的关系及返回语义。独立原生函数、名称、CSV 和调用保持。全部 5,421 个原生函数说明及 eval 的旧名和入口地址依赖只需下列三份 native 与 doc/dev/eval/对应地址.plate.txt 同步。无纯 eval 改动，无段外旧 EOL 替换。历史提案和评审保持原样。

## 六、R6 消费者证据

下列按阶段与真实分派入口排列。原始证据为 asm/21_font_title_scene.s:17649..17741 的表值和该块内 ROM 指令，调用 PC 详见第二节。以下静态关系置信度 high。只陈述分派可选路径，不把每个可选阶段当成已从新游戏入口实机走过的分支。

|阶段|入口及关键消费者|静态职责|
|---|---|---|
|10|080fc498，080fc49e|绘制存档选择条，以 8 作为混合步长，完成后进入共享阶段递增路径。|
|11|080fc4bc，080fc512，080fc51e，080fc634，080fc6fc，080fc76c，080fc774|清显示状态，装入已有 no_save_bg_bundle。26 * 17 的文字区中两次绘制 0650，x = 104 - 3*n，y = 5，style 为 0x8002 和 7。0649 正文置于 (0,33)，从 tile 34 写 26 列、17 行。|
|12|080fc7c0，080fc7d2|DISPCNT 置 0x0300 所指位，步长 8 渐显。|
|13|080fc7f0，080fc7f8..080fc836|检查 +0x148。START 位命中将阶段改为 20。随后独立检查 B 位，命中递增当前阶段。此处不写 SRAM。|
|14|080fc83c，080fc84a|变暗完成后用 080fc850 的 Thumb 值安装文字场景回调。|
|20|080fc854，080fc856|以 8 变暗，完成后清 DISPCNT 并递增阶段。|
|21|080fc87c，080fc8b2，080fc9c4，080fca88，080fca90|经 080f473c 保存并还原语言，装入第三节的提示背景。绘制 0652，坐标分别为 (121-3*n,75) 和 (120-3*n,74)，从 tile 16 提交 30 * 20 文字。|
|22|080fcad0，080fcae2|以 4 渐显提示。|
|23|080fcafc，080fcb02|按 0x0b 检验 A、B 或 START，命中才递增。|
|24|080fcb34，080fcb50|变暗完成后清 DISPCNT，跳 080fd1ba 清位 21:14 并递增阶段。|
|25|080fcb58，080fcb6e，080fcb90|调用 asm/00_system_str_vija.s:13073 的 page_state_dispatcher，r0 = gPlayerName，r1 为语言 0 时 7、其余 14。返回零直接退出。非零且 +0x23a 位 0 清时将 gPrng+0x21a 的 14 B 复制到姓名，并将语言低三位写入姓名 +15 的位 2:0。位置位则请求音效 2，清嵌套页并留在当前阶段。|
|26|080fcbe4|初始化图标选择显示并递增阶段。|
|27|080fcbf8，080fcc0e|绘制图标光标，以 4 渐显。|
|28|080fcc28，080fcc44..080fccce|方向输入控制 02006e57 位 6:3。右、左、上下分别加 1、9、5 后取模 10。A 清计数并推进，随后仍检查 B，B 设置阶段 20。|
|29|080fcd44，080fcd72，080fcd82|位 21:14 小于 60 时先递增，按新计数 bit 2 绘制光标。达到阈值后绘制并变暗，完成后清屏、清计数、递增阶段。|
|30|080fcdbc，080fced0，080fcf94，080fcfc4，080fd02a..080fd0ac|绘制 0654 和第三节的 OBJ。按 0x5e7..0x5ec 六个 ID 查行号、语言偏移、字符串长度，在 (96-3*n,2+16*i) 绘制名字，提交后清 020297e4 的位 4:2。|
|31|080fd0f4，080fd10c|绘制起始牌组面板并以 4 渐显。|
|32|080fd124，080fd14e，080fd180，080fd1b0|左、右令位 4:2 的牌组号分别加 5、7 后取模 6。A 将索引交给 asm/21_font_title_scene.s:16621..16622 的 build_starter_deck_display_entry，清计数并推进。|
|33|080fd1ec，080fd214，080fd238，080fd23c|计数小于 60 时递增，按新计数 bit 2 传入面板绘制开关。达到阈值后变暗，完成后清 DISPCNT，刷新存档签名和校验，再写 SRAM，经 080fd2d4 安装主菜单回调。|
|100|080fd242，080fd250..080fd25a，080fd2aa..080fd2b6|绘制选择条并变暗。gSaveChoiceState 位 1 清时经 080fd2d4 安装主菜单，置位时重置显示、清显存并写阶段 20。|

n 为 count_bytes_until_null 的返回值。ROM 逐行读取 09dc9e1c 的英文正文明确写到 START 可删除存档并开始新游戏，B 返回。另三行 09dc9ed6、09dc9f12、09dc9f34 分别是 CAUTION、Enter your name. 和 Select First Deck.。本段证实的 SRAM 写入调用在阶段 33。输入提示与实际写入点分开记录。

080fc564..080fc5ca 等语言分支中 1、2、3、4 直选 EN、DE、FR、IT 标签。其余先取 JA，只有 5 加差值。各行的起点、加法和终点按原字及生成 ELF 双核。ES 通过加法形成，未在 ROM 的 literal 内保存 ES 指针，无需增设相应 USER 或 DATA。

|行|JA|差值|ES|首次加法对应的 LDR|
|---|---|---|---|---|
|0649|09dbeeea|0003aa0a|09df98f4|080fc72c|
|0650|09dbef8e|0003aa48|09df99d6|080fc57a|
|0652|09dbefc8|0003aa52|09df9a1a|080fc916|
|0654|09dbeffc|0003aa4a|09df9a46|080fce2e|

## 七、ASCII plate

### 080fc2f4 dispatch_new_game_setup_frame

```text
Dispatch one frame of new game setup. Extract bits 13:6 at gPrng+0x204 and subtract 10. If the unsigned result is at most 90, load an even Thumb code address from new_game_step_targets and execute MOV PC,R0. Stages 10 through 14 handle the save choice display and erase warning. Stages 20 through 25 prompt for and edit the name, 26 through 29 select the player icon, and 30 through 33 choose a starter deck and write the save. Stage 100 tests bit 1 at gSaveChoiceState after darkening the display. A clear bit selects the main menu, and a set bit starts stage 20. Table indices 5 through 9 and 24 through 89, out-of-range values and completed frame paths share the zero-return epilogue at 0x080fd2da. The callback is installed at 0x080fdd64 with an initial stage of 11 or 20 selected by the save integrity check.
```

### 080fd2da exit_pack_init_with_failure

```text
Shared zero-return epilogue of dispatch_new_game_setup_frame. Table indices 5 through 9 and 24 through 89, the out-of-range BL at 0x080fc316 and ordinary frame exits all reach this code. Set r0 to zero, discard the local word, restore r8 through r10 via r3 through r5, restore r4 through r7 and branch to the saved return address via r1. This code consumes the dispatcher stack frame. Zero also occurs on normal paths.
```

### 080fdd3c init_puzzle_scene_or_pack_by_ewram_flag

```text
Copy bit 2 of the byte at gVijaState+0x390 to bit 0 at gPrng+0x23a. If set, install tick_main_menu_scene. Otherwise install dispatch_new_game_setup_frame and check save image integrity. On success, call init_save_choice_display and set bits 13:6 at gPrng+0x204 to 11. On failure, call init_no_save_background and set that field to 20. Return zero.
```

## 八、验收

- R1-R3 按 180 个槽、187 条读取、91 个分派槽和 68 个原生目标复核。核 47 处数据 equate 与 133 个指针槽，另核段外 080fdd94。新增显式 USER_DEFINED DATA 为 132 + 1 = 133 条，已有 080fc320 的 ANALYSIS、080fc324 及原表项的 DEFAULT DATA 都保留。21 条 computed jump，106 个 BL 含 12 处 FlowOverride.BRANCH，177 个短分支，20 处各 2 B 对齐。复核三份 ASCII plate、全量九栏槽 EOL 和原生函数身份。
- R4 恢复 75 个代码区间。原段 93 个 word 加 177 个内部新池为 270。全段 48 + 2902 + 270*4 + 40 = 4070 B。段内原始块和自动数据名均清零。仅段外 080fd2ec 增 1 word。F21 模块 224 个函数、1002 + 178 = 1180 个 word、60 - 4 = 56 个数据自动名。全库函数维持 5421。后段基线只随动为 70 个 word 与两块 64 B。历史 §5.1 无变动。
- R5-R8 逐址比对更名、CSV、三个含 Thumb 位的回调、两个资产区间与原字节。确认基线已有数据单位与边未被替换，新增常量与八个复用值准确，其他段仅限本文授权依赖。图形静态预览和调色板传输分开核验。
- R9 落地前原生库双备份，审核 Ghidra 重导与源码投影，隔离构建和正式构建分别与 roms/2343.gba 的 33,554,432 B 全量逐字节比较。预期 SHA1 为 9689337d6aac1ce9699ab60aac73fc2cfdccad9b。本提案未执行写库或构建。
