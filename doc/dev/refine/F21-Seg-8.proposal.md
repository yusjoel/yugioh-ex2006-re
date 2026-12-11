# Refine Proposal: F21-Seg-8 [080fb350..080fc2f4)

## 一、段测绘

按 doc/dev/refine/21_font_title_scene.md §五，基线 27d4c1e4。asm/21_font_title_scene.s:15537..17286 从 080fb350 到末词 080fc2f0，逐地址回拼 1285 条既有指令、126 个四字节单元、18 个双字节 .zero 和两处 ROM_INCBIN，共 4004 B，与 roms/2343.gba 相同。片段 SHA256 为 3bd037c9fbb71174f1cf000edf91f6c40be5d8d98691ed16acd4ed39c970a41c。末尾恰到右开边界。F21-Seg-9 不纳入本段。恢复代码内 080fb93a 的真实 BL 只触发 F20 已登记区前 40 B 的直接依赖。

|入口|原生基线名|落地名|直接 BL|
|---|---|---|---:|
|080fb350|tick_pack_scene_sio_and_controls|tick_user_support_controls|0|
|080fb614|tick_pack_fadein_with_stats|tick_user_support_fade_out|0|
|080fb638|dispatch_game_text_scene_step_by_table_fa38|dispatch_user_support_page|0|
|080fb6c0|init_pack_scene_step0|init_boot_splash_display|0|
|080fb6f0|dispatch_game_text_step_handler_jp|tick_boot_splash_jp|1|
|080fb890|dispatch_game_text_step_handler_us|tick_boot_splash_non_jp|1|
|080fba94|dispatch_game_text_step_by_region|tick_boot_splash_by_region|0|
|080fbab4|init_game_text_scene_page_handler|install_post_splash_page_handler|0|
|080fbad0|dispatch_game_text_scene_frame_handler|dispatch_boot_splash_frame|0|
|080fbb60|build_starter_deck_display_entry|build_starter_deck_display_entry|0|
|080fbc7c|load_bg_tileset_and_palette_to_vram|load_boot_bitmap_and_palette|0|
|080fbcac|render_starter_deck_cursor_oam_pair|render_save_choice_oam_strips|0|
|080fbd3c|render_deck_cursor_grid_oam|render_player_icon_cursor_oam|0|
|080fbd98|render_starter_deck_info_panel_oam|render_starter_deck_info_panel_oam|0|
|080fbe2c|init_puzzle_scene|init_save_choice_display|1|
|080fbea0|init_pack_vram_minimal|init_no_save_background|1|
|080fbf18|init_pack_scene_vram_full|init_icon_selection_display|0|

17 个原生函数无跨界函数体。126 个原生数据中，114 个有 DEFAULT 主符号，12 个 /undefined * 组成两张六项表，无主名。路线图统计的 116 个数据自动名还包括汇编在原始块首导出的 DAT_080fb734 和 DAT_080fb8d4。二者在 Ghidra 中是被表项引用的未定义字节上的动态符号，计入下列 11 个入口，不作为池槽重复写。原有 116 次 PC literal 读命中 114 个槽，两个双读为 080fbd0c 和 080fbe24。

只读核对材料位于 output/ghidra-runs/F21-Seg-8。native-before.json 的 SHA256 为 ee5f6f00ecb23bba6637ce22c4c0d99e1b35058123de971c2aea915b15526580，extra-before.json 为 0a10a0b592d8852eb1137b22dcf3162f113b6d2fc8e4689e2b7912cefcb96128。另以 native-target-incoming.json、function-context-before.json、eol-padding-before.json、all-plates-before.json、all-equates-before.json 和 elf-symbols-before.txt 校对全库引用、符号和类型。以下地址、槽、函数体与可回编数据的定义均直接列入本提案，不依赖保留运行目录。

### 全 ROM 与已识别指令

从 ROM 各字节位置读小端 u32，比较所查半开区间每一字节，覆盖偶址、偶址 OR 1、非对齐源和内部地址。独立解码 25 模块已识别的 421830 条 Thumb 指令和 375 条 ARM 指令，按 F00 起始 ARM、显式模式切换、排除 08000240 数据的口径，分别检查直接 B、BL、条件分支、PC LDR 及 ADR。未识别字节只由已证可达路径追加，再核算从新增代码到原区和填充的目标。

全段共 67 个物理窗口。有效 21 个为 080f4d7c、080f4e0c 两个启动回调，两个内联表基址与 12 个项，以及 09e5fa3c、09e5fa40、09e5fa48、09e5fa4c、09e5fa50 五个奇地址。其余 46 个为 37 个旧代码中的奇位置拼接、0856772c/085825a0/087cb450/08d754a8 四个卡图窗口、09e5cb53 的卡包条目拼接、09e937c0 和 09e937dc 的压缩流、09f31e38 和 09fd4325 的尾区填充。相同的 080fc0e8 窗口在 data/fs-payload.s:243 的 FID 235 shuen_obj.LZnanr 偏移 0x54、0x70，其 780 B 逐字节匹配 ROM。卡包归属见 asm/rom.s:2622..2624，尾区见 doc/dev/fs-tail-analysis.md 段 C。这些窗口无对应指令取址、原生边或分派表消费。

原 18 个对齐半字起点为 080fb37a、080fb3fa、080fb582、080fb636、080fb69e、080fb6e6、080fb712、080fb8b2、080fbaa6、080fbaca、080fbb3e、080fbc5a、080fbd8a、080fbe22、080fbe8a、080fbefe、080fc0a2、080fc166。36 B 全零，逐字节 raw 和奇值窗口、已识别控制流与 PC 读、Ghidra 单元及符号和引用均为空。保留 .zero，非独立原始块。

## 二、R4 与 §5.1

|块及字节数|raw 和奇值物理命中|判定|实际入口和边界|
|---|---|---|---|
|[080fb734,080fb884) 336 B|6 偶，0 奇|R4|080fb71c..080fb730 六项分别指向六个入口。先前无直接指令流或 PC 读入块，六项均有原生 DEFAULT DATA。|
|[080fb8d4,080fba88) 436 B|6 偶，0 奇|R4|080fb8bc..080fb8d0 六项指向五个入口，080fba38 复用两次。原生 DATA 六条，无旧直接指令入边。|
|[080f0220,080f0248) 40 B|偶值碰撞 2，0 奇|R4 必要依赖|新发现 080fb93a 的 f7f4 fc71 直接调用偶址 080f0220，回到 080fb93e 后用返回值居中。两个物理窗口与调用无关。|
|[080f0248,080f0274) 44 B|0 偶，0 奇|保留 F20 §5.1|独立起步，前面有 bx lr、对齐、字面量池。无旧或新增直接分支、调用或 PC 取址，原生无任何入边。|

两个原始块共 772 字节，基线均无已定义数据、指令、函数归属或出边。逐点保留表项原生入边，除 11 个落点均无入引用。以各入口为起点设置 Thumb TMode=1，仅在下表指令范围内解码，不跨池、对齐或尾界。第一块为 126 条指令共 262 B、17 个池槽 68 B、3 个对齐半字。第二块为 163 条指令共 346 B、21 个池槽 84 B、3 个对齐半字。合计 289 条指令 608 B、38 个池槽 152 B、12 B 对齐，无本段 §5.1 新项。

### 内联表与现有指针单元

asm/21_font_title_scene.s:16049..16078、16089..16118 的两条链分别是 080fb70a/080fb8aa 由 080fb718/080fb8b8 取表基址，080fb70e/080fb8ae 读取索引元素，080fb710/080fb8b0 执行 0x4687 MOV PC,r0。索引为 gPrng+0x204 的位 21:14，只有无符号值不大于 5 才移 2 位查表。高值在 080fb706/080fb8a6 跳至现有 080fb884/080fba88。MOV PC 保持 Thumb 状态，全部目标为偶址，GNU 不加 1。

|表项地址|原值|GNU 表达式|原生类型|
|---|---|---|---|
|080fb71c|0x080fb734|boot_jp_load_first_bitmap|/undefined *|
|080fb720|0x080fb75c|boot_jp_reveal_logo|/undefined *|
|080fb724|0x080fb778|boot_jp_wait_logo|/undefined *|
|080fb728|0x080fb7b8|boot_jp_load_title|/undefined *|
|080fb72c|0x080fb7dc|boot_jp_reveal_title|/undefined *|
|080fb730|0x080fb824|boot_jp_wait_title|/undefined *|
|080fb8bc|0x080fb8d4|boot_non_jp_draw_license|/undefined *|
|080fb8c0|0x080fb99c|boot_non_jp_reveal_license|/undefined *|
|080fb8c4|0x080fba38|boot_non_jp_wait_screen|/undefined *|
|080fb8c8|0x080fb9b8|boot_non_jp_load_logo|/undefined *|
|080fb8cc|0x080fb9f0|boot_non_jp_reveal_logo|/undefined *|
|080fb8d0|0x080fba38|boot_non_jp_wait_screen|/undefined *|

以上 12 个单元保持原类型、无 EOL、operand 0 primary DEFAULT DATA 和原目标。仅两张表首按原生目标表新增 USER_DEFINED 主名，其余 10 个不造主名。两个基址池按九栏表补 operand 0 primary USER_DEFINED DATA。另为 080fb70e 到 080fb71c、080fb8ae 到 080fb8bc 各新增一条 operand 1 primary USER_DEFINED DATA，表达索引读使用的基址。若原生导出仍为数字，GNU 逐址回填表项与基址符号，逐个比较链接值。

|MOV PC|case 入口|归属函数|新 USER 主名|
|---|---|---|---|
|080fb710|080fb734|080fb6f0|boot_jp_load_first_bitmap|
|080fb710|080fb75c|080fb6f0|boot_jp_reveal_logo|
|080fb710|080fb778|080fb6f0|boot_jp_wait_logo|
|080fb710|080fb7b8|080fb6f0|boot_jp_load_title|
|080fb710|080fb7dc|080fb6f0|boot_jp_reveal_title|
|080fb710|080fb824|080fb6f0|boot_jp_wait_title|
|080fb8b0|080fb8d4|080fb890|boot_non_jp_draw_license|
|080fb8b0|080fb99c|080fb890|boot_non_jp_reveal_license|
|080fb8b0|080fb9b8|080fb890|boot_non_jp_load_logo|
|080fb8b0|080fb9f0|080fb890|boot_non_jp_reveal_logo|
|080fb8b0|080fba38|080fb890|boot_non_jp_wait_screen|

对上表每行补一条 operand -1 USER_DEFINED COMPUTED_JUMP。每组首项 080fb734、080fb8d4 为 primary，其余非主。080fba38 仅一条 computed jump，保留两条表项 DATA。原动态 DAT 名由四栏目标表的主标签替代，11 处均是原函数内部跳转目标，不新增 11 个函数。080fba36 是 080fba34 数据高半字，不能与 080fba38 的 0x4a10 拼成一条长指令。后者是从 080fba7c 取址的 Thumb LDR。

### 逐段反汇编与函数体

下表所有结束地址不含。保留已有 080fb6f0 的 [080fb6f0,080fb712)、[080fb884,080fb890) 及 080fb890 的 [080fb890,080fb8b2)、[080fba88,080fba94)。各自并入下表按归属列出的六段和五段指令，恢复后的 body 分别为八段和七段。保留两 Function ID、入口与原签名类型，其它既有函数体无改变。新增的 080f0220 是独立叶函数。池和对齐不属于任何函数体。

|归属|起点|右开终点|指令数|调用 PC|
|---|---|---|---:|---|
|080f0220|080f0220|080f0242|17|-|
|080fb6f0|080fb734|080fb74c|11|080fb736|
|080fb6f0|080fb75c|080fb770|9|080fb75e|
|080fb6f0|080fb778|080fb7ae|27|-|
|080fb6f0|080fb7b8|080fb7d2|11|080fb7ba,080fb7c4|
|080fb6f0|080fb7dc|080fb812|26|080fb7de|
|080fb6f0|080fb824|080fb878|42|-|
|080fb890|080fb8d4|080fb97c|78|080fb8ea,080fb90e,080fb93a,080fb950,080fb95c,080fb964|
|080fb890|080fb99c|080fb9ae|8|080fb99e|
|080fb890|080fb9b8|080fb9e0|18|080fb9ba,080fb9c4|
|080fb890|080fb9f0|080fba26|26|080fb9f2|
|080fb890|080fba38|080fba7a|33|-|

新增 39 个 /dword 由九栏表旧主名为 - 的行唯一指定。每个有一条 operand 1 primary DEFAULT READ，先限制到所列 Thumb 区间，核实架构读边，再对数据施加 REF 或 EQ。080f0242、080fb7ae、080fb7d2、080fb812、080fb9ae、080fba26、080fba7a 是 7 处无指令、无引用和无符号的零半字，GNU 各发 .zero 0x2。三块累计 306 条指令、39 词、14 B 对齐，覆盖 812 B。新增 BL 保持 Thumb 解码产生的 operand 0 primary DEFAULT UNCONDITIONAL_CALL，目标均为偶入口。

|新 BL PC|目标|GNU 操作数|
|---|---|---|
|080fb736|080fbc7c|load_boot_bitmap_and_palette|
|080fb75e|080f59a0|advance_blend_evy_step|
|080fb7ba|080f5928|start_blend_fade_with_evy|
|080fb7c4|080fbc7c|load_boot_bitmap_and_palette|
|080fb7de|080f59a0|advance_blend_evy_step|
|080fb8ea|080f4ea4|copy_bytes_by_halfword|
|080fb90e|080f0bb4|setup_line_buf_pos_and_font|
|080fb93a|080f0220|measure_single_byte_text_width|
|080fb950|080f2c2c|render_text_with_packed_glyph_style|
|080fb95c|080f2c2c|render_text_with_packed_glyph_style|
|080fb964|080f2e4c|commit_font_tiles_to_vram|
|080fb99e|080f59a0|advance_blend_evy_step|
|080fb9ba|080f5928|start_blend_fade_with_evy|
|080fb9c4|080fbc7c|load_boot_bitmap_and_palette|
|080fb9f2|080f59a0|advance_blend_evy_step|

25 条新增直接分支在原生保留各指令生成的条件或无条件属性。内部跳转若有现有标签沿用，否则可用原生动态 LAB_ 标签。两个跳向旧尾声的目标为 080fb88a 和 080fba8e，均在原函数体内。下列每对为分支地址到目标地址。

```
080f0228->080f023e 080f023c->080f0230 080fb74a->080fb7f4 080fb764->080fb768
080fb766->080fb874 080fb76e->080fb7ec 080fb79a->080fb874 080fb7ac->080fb86a
080fb7c0->080fb874 080fb7d0->080fb7fa 080fb7e4->080fb874 080fb810->080fb874
080fb848->080fb85a 080fb858->080fb874 080fb876->080fb88a 080fb908->080fb8f8
080fb97a->080fba08 080fb9a4->080fba76 080fb9ac->080fba00 080fb9c0->080fba76
080fb9de->080fba0e 080fb9f8->080fba76 080fba24->080fba76 080fba5a->080fba76
080fba78->080fba8e
```

### 080f0220 跨段依赖

asm/20_anim_jp_tileblit.s:15072..15095 的窄字宽和宽字宽函数分别返回 5 加位 1、10 加位 1 的两倍。080f0220 对每个非零字节累加 5 或 6。080fb93a 是唯一直接调用，080fb93e..080fb946 对 240 减宽度后做向零截断的除 2。gFontJpCtx+8 的位 1 已在 080fb91a..080fb91e 置位，20 个字节的授权行量得 120 像素，文字起点 X=60。原始 F20 的两个物理碰撞 09d5591e→080f0226、09d51f4b→080f023e 在 09ce822c..09db9c10 字库区，不是入边。旧 25 模块控制流和 PC 取址对整个 84 B 为零，extra-before.json 对其 84 个地址均未见单元、符号或引用。追加本段实际解码的调用后，前 40 B 从旧登记中移出。后 44 B 逐步长 2 取首字节的另一段机器字未见入口，不根据相邻字节形态扩大恢复范围。

新增 USER_DEFINED Function 的 C 描述为 unsigned int measure_single_byte_text_width(const char *text)，参数 r0 指向只读输入，返回 r0。Ghidra 12 CParser 的标准化原生回查值为 uint measure_single_byte_text_width(char * text)，只读性由 plate 说明。doc/dev/naming-proposals.csv 在 080f0210 与 080f0274 之间添加一行 0x080f0220,measure_single_byte_text_width,,, 并新增 doc/dev/eval/080f0220.plate.txt。不得给 080f0248 建入口。原 0xf0220 长 0x54 的唯一替换区域如下，原生重导可调整局部分支标签、空格和指令等价拼写，字节和指令区间按上表核准。

```asm
measure_single_byte_text_width:
    adds r2,r0,#0
    movs r1,#0
    ldrb r0,[r2,#0]
    cmp r0,#0
    beq LAB_080f023e
    ldr r0, lit_gfontjpctx_0244
    ldrb r0,[r0,#8]
    lsls r3,r0,#30
LAB_080f0230:
    adds r0,r1,#5
    lsrs r1,r3,#31
    adds r1,r0,r1
    adds r2,#1
    ldrb r0,[r2,#0]
    cmp r0,#0
    bne LAB_080f0230
LAB_080f023e:
    adds r0,r1,#0
    bx lr
    .zero 0x2
lit_gfontjpctx_0244:
    .word gFontJpCtx
    ROM_INCBIN 0xf0248, 0x2c
```

doc/dev/refine/20_anim_jp_tileblit.md §三的现有量更新为 211 函数、2129 word。§四 Seg-7 保留当时验收结论，追加本段发现调用的更正及本提案链接。§五 Seg-7 更新为 19 函数、275 word、0 自动名、1 块 44 B。§5.1 改记 [080f0248,080f0274)，合计七处 396 B。§5.2 将原 84 B 拆为已恢复 40 B 和仍登记的 44 B。历史提案和评审不改。

## 三、R7 与 R8 外部数据

asm/rom.s:980 的原“剩余未知”整行改为下行，989、2379、2741 三处旧 .incbin 按随后三个代码块分别等长替换。

```
@   - 0x1DFF9E4..0x1E246D4 (0x24CF0 B): 启动位图、存档与图标选择背景、光标图块及保留区间
```

两张 8bpp 图由 080fb734、080fb7c2、080fb9c2 传给 080fbc7c。按 asm/21_font_title_scene.s:16417..16443，计数在 +0，+2 是未读取的零半字，RGB555 从 +4 开始。调色板后为两项 u16 宽高，像素长度是两者的乘积。先复制到 06000000，后向 05000000 复制 2N B。第一张 N=15，宽高在 09dffa06，像素 [09dffa0a,09e0900a)，后有 2 B 零对齐。第二张 N=124，宽高在 09e09108，像素 [09e0910c,09e1270c)。两图均为 240×160，像素索引各覆盖全调色板且无越界。

两套 4bpp 资源在 080fbef4、080fbfa2 交给 asm/20_anim_jp_tileblit.s:10344..10374 的 load_bg_tiles_palette_and_tilemap_4bpp。每段 8 B 头包含四个相同半字，计数取首项，调色板均为 16 色。09e1270c 的图块头 09e12734，31 个 32 B 图块在 [09e1273c,09e12b1c)，地图头 09e12b1c，地图 [09e12b24,09e13484)。09e13f9c 的图块头 09e13fc4，13 个图块在 [09e13fcc,09e1416c)，地图头 09e1416c，地图 [09e14174,09e14ad4)。两表均 600 个四字节记录，每个记录为 u16 的 (y<<8)+x 和 u16 属性，x=0..29、y=0..19，全部行优先，低十位图块索引不越界。两组保留原翻转位。光标 09e18cd4 的 32 B 调色板至 09e18cf4，后有九个 32 B 图块至 09e18e14。080fbf8a 的 tile_2d_row_copy 以 3×3 复制，每行取 96 B，OBJ 目标行步长 0x400。

全 ROM 对上列两图、两背景、光标色板和图块逐字节 raw/奇值检索分别得 530、162、5、7、1、1 个物理窗口。8 个精确基址按顺序为 080fb74c/080fb9e0，080fb7d4，080fbf14/080fc594，080fc038，080fc034，080fc02c。080fc594 位于后续未解码区域，仅记录原值，不添加边或改写其区间。其余 698 个内点窗口未发现原生入引用或已识别指令消费。其中两字节对齐的早期程序窗口 080d6a6c、080d6aba 和 080d6b26 是 ldrb 与 lsrs 的机器字拼接，见 asm/18_pack_card_info.s:1534..1535、1574..1575、1622..1623。0811cd5c 在 asm/24_libc_runtime.s:7675 的原始载荷。保留 09e0e3ce..09e101d0 一带的原生 /string 单元和全部既有原生状态。两背景和光标的四个首地址保留原 /dword 和原指令入边。两个位图只建基址 USER 主符号，不把像素转成原生单元。子段标记 GNU 的标签只在 asm/rom.s 中出现。未证消费的 [09e13484,09e13f9c)、[09e14ad4,09e18cd4)、[09e18e14,09e246d4) 保留原始载荷和所有原生对象，尤其 09e13b70..09e13bcc 的既有指针和 09e209dd 的引用。

R8 目视核对见运行目录的 r8-check.json 和 r8-*.png。两位图为白底红 KONAMI 标识和白底日文原作署名及红色标题。第一组背景为黄黑斜纹顶栏、深紫单框，含水平翻转。第二组为黄橙横纹和红色上下双框，含水平或垂直翻转。九个图块形成 24×24 亮边蓝色方片。仅原样保留已具名的两块 38400 B 像素载荷和 992/416 B 字符载荷，显式展开调色板、元数据、地图和光标图块。不引入新生成文件、生成器或图形变换。

|地址|实体|标签位置|
|---|---|---|
|09dff9e4|boot_konami_bitmap|USER|
|09dffa0a|boot_konami_bitmap_pixels|GNU|
|09e0900c|boot_jp_title_bitmap|USER|
|09e0910c|boot_jp_title_bitmap_pixels|GNU|
|09e1270c|no_save_bg_bundle|USER|
|09e1273c|no_save_bg_bundle_tiles|GNU|
|09e12b1c|no_save_bg_bundle_map|GNU|
|09e13f9c|icon_selection_bg_bundle|USER|
|09e13fcc|icon_selection_bg_bundle_tiles|GNU|
|09e1416c|icon_selection_bg_bundle_map|GNU|
|09e18cd4|icon_cursor_palette|USER|
|09e18cf4|icon_cursor_tiles|USER|
|09e4fe78|boot_license_text|USER|
|09e5fa48|boot_splash_frame_handlers|USER|

### asm/rom.s，旧 0x1DFF9E4 长 0x24CF0

```asm
boot_konami_bitmap:
    .hword 15, 0
    .hword 0x7fff, 0x0c59, 0x155b, 0x29db, 0x3a3c, 0x5afd, 0x739f, 0x111b
    .hword 0x4a7c, 0x6b7e, 0x0c99, 0x52bd, 0x1d9b, 0x10da, 0x633e
    .hword 240, 160
boot_konami_bitmap_pixels:
    .incbin "roms/2343.gba", 0x1DFFA0A, 0x9600
    .zero 2
boot_jp_title_bitmap:
    .hword 124, 0
    .hword 0x7fff, 0x77bd, 0x6739, 0x2108, 0x0000, 0x18c6, 0x4631, 0x39ce
    .hword 0x318c, 0x4e73, 0x0842, 0x5ef7, 0x1084, 0x6f7b, 0x739e, 0x56bc
    .hword 0x4a5b, 0x3599, 0x3179, 0x671d, 0x1496, 0x2938, 0x20f7, 0x7bdf
    .hword 0x3dda, 0x461a, 0x5efd, 0x673d, 0x5abc, 0x4a5b, 0x1cb7, 0x6b5e
    .hword 0x7fff, 0x527b, 0x1496, 0x4612, 0x0006, 0x148a, 0x292e, 0x6b5a
    .hword 0x7bdf, 0x0429, 0x2952, 0x77bd, 0x739e, 0x5294, 0x1cef, 0x0407
    .hword 0x56b5, 0x779f, 0x3599, 0x6739, 0x294a, 0x3178, 0x18ae, 0x0408
    .hword 0x4615, 0x631a, 0x7fff, 0x5efc, 0x7bde, 0x0c4b, 0x6f7b, 0x20f1
    .hword 0x042a, 0x77df, 0x39b4, 0x5278, 0x4638, 0x082b, 0x106d, 0x082b
    .hword 0x7fff, 0x082d, 0x39d7, 0x1490, 0x082d, 0x2533, 0x0c4e, 0x529a
    .hword 0x2d55, 0x5abc, 0x0c4e, 0x18b2, 0x0c4f, 0x0c4f, 0x0c50, 0x3dd8
    .hword 0x739e, 0x671c, 0x0c51, 0x1071, 0x0c51, 0x1cd4, 0x2d57, 0x35b6
    .hword 0x1072, 0x4a39, 0x1073, 0x18b4, 0x1073, 0x35b7, 0x3dd9, 0x2935
    .hword 0x671d, 0x2937, 0x20f7, 0x1074, 0x421a, 0x4a3a, 0x1074, 0x1475
    .hword 0x671d, 0x1cb7, 0x1475, 0x2d58, 0x1475, 0x1496, 0x4a5b, 0x2938
    .hword 0x1496, 0x20f7, 0x1496, 0x1496
    .hword 240, 160
boot_jp_title_bitmap_pixels:
    .incbin "roms/2343.gba", 0x1E0910C, 0x9600
no_save_bg_bundle:
    .hword 16, 16, 16, 16
    .hword 0x83e0, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x1465
    .hword 0x14a5, 0x18a7, 0x9c88, 0x0cc8, 0x827f, 0x831f, 0x5afa, 0x83df
    .hword 31, 31, 31, 31
no_save_bg_bundle_tiles:
    .incbin "roms/2343.gba", 0x1E1273C, 0x3E0
no_save_bg_bundle_map:
    .hword 600, 600, 600, 600
    .hword 0x0000, 0x0000, 0x0001, 0x0000, 0x0002, 0x0000, 0x0003, 0x0000, 0x0004, 0x0000, 0x0005, 0x0000, 0x0006, 0x0000, 0x0007, 0x0000, 0x0008, 0x0000, 0x0009, 0x0000
    .hword 0x000a, 0x0000, 0x000b, 0x0000, 0x000c, 0x0000, 0x000d, 0x0000, 0x000e, 0x0000, 0x000f, 0x0000, 0x0010, 0x0000, 0x0011, 0x0000, 0x0012, 0x0000, 0x0013, 0x0000
    .hword 0x0014, 0x0000, 0x0015, 0x0000, 0x0016, 0x0000, 0x0017, 0x0000, 0x0018, 0x0000, 0x0019, 0x0000, 0x001a, 0x0000, 0x001b, 0x0000, 0x001c, 0x0000, 0x001d, 0x0000
    .hword 0x0100, 0x0001, 0x0101, 0x0002, 0x0102, 0x0001, 0x0103, 0x0002, 0x0104, 0x0001, 0x0105, 0x0002, 0x0106, 0x0001, 0x0107, 0x0002, 0x0108, 0x0003, 0x0109, 0x0003
    .hword 0x010a, 0x0003, 0x010b, 0x0003, 0x010c, 0x0003, 0x010d, 0x0003, 0x010e, 0x0003, 0x010f, 0x0003, 0x0110, 0x0003, 0x0111, 0x0003, 0x0112, 0x0003, 0x0113, 0x0003
    .hword 0x0114, 0x0003, 0x0115, 0x0003, 0x0116, 0x0003, 0x0117, 0x0004, 0x0118, 0x0005, 0x0119, 0x0006, 0x011a, 0x0005, 0x011b, 0x0006, 0x011c, 0x0005, 0x011d, 0x0006
    .hword 0x0200, 0x0007, 0x0201, 0x0008, 0x0202, 0x0007, 0x0203, 0x0008, 0x0204, 0x0007, 0x0205, 0x0008, 0x0206, 0x0007, 0x0207, 0x0009, 0x0208, 0x0003, 0x0209, 0x0003
    .hword 0x020a, 0x0003, 0x020b, 0x0003, 0x020c, 0x0003, 0x020d, 0x0003, 0x020e, 0x0003, 0x020f, 0x0003, 0x0210, 0x0003, 0x0211, 0x0003, 0x0212, 0x0003, 0x0213, 0x0003
    .hword 0x0214, 0x0003, 0x0215, 0x0003, 0x0216, 0x0004, 0x0217, 0x000a, 0x0218, 0x000b, 0x0219, 0x000a, 0x021a, 0x000b, 0x021b, 0x000a, 0x021c, 0x000b, 0x021d, 0x000a
    .hword 0x0300, 0x000c, 0x0301, 0x000d, 0x0302, 0x000c, 0x0303, 0x000d, 0x0304, 0x000c, 0x0305, 0x000d, 0x0306, 0x000e, 0x0307, 0x000f, 0x0308, 0x000f, 0x0309, 0x000f
    .hword 0x030a, 0x000f, 0x030b, 0x000f, 0x030c, 0x000f, 0x030d, 0x000f, 0x030e, 0x000f, 0x030f, 0x000f, 0x0310, 0x000f, 0x0311, 0x000f, 0x0312, 0x000f, 0x0313, 0x000f
    .hword 0x0314, 0x000f, 0x0315, 0x000f, 0x0316, 0x0010, 0x0317, 0x0011, 0x0318, 0x0010, 0x0319, 0x0011, 0x031a, 0x0010, 0x031b, 0x0011, 0x031c, 0x0010, 0x031d, 0x0011
    .hword 0x0400, 0x0012, 0x0401, 0x0013, 0x0402, 0x0014, 0x0403, 0x0014, 0x0404, 0x0014, 0x0405, 0x0014, 0x0406, 0x0014, 0x0407, 0x0014, 0x0408, 0x0014, 0x0409, 0x0014
    .hword 0x040a, 0x0014, 0x040b, 0x0014, 0x040c, 0x0014, 0x040d, 0x0014, 0x040e, 0x0014, 0x040f, 0x0014, 0x0410, 0x0014, 0x0411, 0x0014, 0x0412, 0x0014, 0x0413, 0x0014
    .hword 0x0414, 0x0014, 0x0415, 0x0014, 0x0416, 0x0014, 0x0417, 0x0014, 0x0418, 0x0014, 0x0419, 0x0014, 0x041a, 0x0014, 0x041b, 0x0014, 0x041c, 0x0413, 0x041d, 0x0012
    .hword 0x0500, 0x0015, 0x0501, 0x0016, 0x0502, 0x0017, 0x0503, 0x0017, 0x0504, 0x0017, 0x0505, 0x0017, 0x0506, 0x0017, 0x0507, 0x0017, 0x0508, 0x0017, 0x0509, 0x0017
    .hword 0x050a, 0x0017, 0x050b, 0x0017, 0x050c, 0x0017, 0x050d, 0x0017, 0x050e, 0x0017, 0x050f, 0x0017, 0x0510, 0x0017, 0x0511, 0x0017, 0x0512, 0x0017, 0x0513, 0x0017
    .hword 0x0514, 0x0017, 0x0515, 0x0017, 0x0516, 0x0017, 0x0517, 0x0017, 0x0518, 0x0017, 0x0519, 0x0017, 0x051a, 0x0017, 0x051b, 0x0017, 0x051c, 0x0416, 0x051d, 0x0015
    .hword 0x0600, 0x0018, 0x0601, 0x0019, 0x0602, 0x0017, 0x0603, 0x0017, 0x0604, 0x0017, 0x0605, 0x0017, 0x0606, 0x0017, 0x0607, 0x0017, 0x0608, 0x0017, 0x0609, 0x0017
    .hword 0x060a, 0x0017, 0x060b, 0x0017, 0x060c, 0x0017, 0x060d, 0x0017, 0x060e, 0x0017, 0x060f, 0x0017, 0x0610, 0x0017, 0x0611, 0x0017, 0x0612, 0x0017, 0x0613, 0x0017
    .hword 0x0614, 0x0017, 0x0615, 0x0017, 0x0616, 0x0017, 0x0617, 0x0017, 0x0618, 0x0017, 0x0619, 0x0017, 0x061a, 0x0017, 0x061b, 0x0017, 0x061c, 0x0419, 0x061d, 0x0018
    .hword 0x0700, 0x0018, 0x0701, 0x0019, 0x0702, 0x0017, 0x0703, 0x0017, 0x0704, 0x0017, 0x0705, 0x0017, 0x0706, 0x0017, 0x0707, 0x0017, 0x0708, 0x0017, 0x0709, 0x0017
    .hword 0x070a, 0x0017, 0x070b, 0x0017, 0x070c, 0x0017, 0x070d, 0x0017, 0x070e, 0x0017, 0x070f, 0x0017, 0x0710, 0x0017, 0x0711, 0x0017, 0x0712, 0x0017, 0x0713, 0x0017
    .hword 0x0714, 0x0017, 0x0715, 0x0017, 0x0716, 0x0017, 0x0717, 0x0017, 0x0718, 0x0017, 0x0719, 0x0017, 0x071a, 0x0017, 0x071b, 0x0017, 0x071c, 0x0419, 0x071d, 0x0018
    .hword 0x0800, 0x0018, 0x0801, 0x0019, 0x0802, 0x0017, 0x0803, 0x0017, 0x0804, 0x0017, 0x0805, 0x0017, 0x0806, 0x0017, 0x0807, 0x0017, 0x0808, 0x0017, 0x0809, 0x0017
    .hword 0x080a, 0x0017, 0x080b, 0x0017, 0x080c, 0x0017, 0x080d, 0x0017, 0x080e, 0x0017, 0x080f, 0x0017, 0x0810, 0x0017, 0x0811, 0x0017, 0x0812, 0x0017, 0x0813, 0x0017
    .hword 0x0814, 0x0017, 0x0815, 0x0017, 0x0816, 0x0017, 0x0817, 0x0017, 0x0818, 0x0017, 0x0819, 0x0017, 0x081a, 0x0017, 0x081b, 0x0017, 0x081c, 0x0419, 0x081d, 0x0018
    .hword 0x0900, 0x0018, 0x0901, 0x0019, 0x0902, 0x0017, 0x0903, 0x0017, 0x0904, 0x0017, 0x0905, 0x0017, 0x0906, 0x0017, 0x0907, 0x0017, 0x0908, 0x0017, 0x0909, 0x0017
    .hword 0x090a, 0x0017, 0x090b, 0x0017, 0x090c, 0x0017, 0x090d, 0x0017, 0x090e, 0x0017, 0x090f, 0x0017, 0x0910, 0x0017, 0x0911, 0x0017, 0x0912, 0x0017, 0x0913, 0x0017
    .hword 0x0914, 0x0017, 0x0915, 0x0017, 0x0916, 0x0017, 0x0917, 0x0017, 0x0918, 0x0017, 0x0919, 0x0017, 0x091a, 0x0017, 0x091b, 0x0017, 0x091c, 0x0419, 0x091d, 0x0018
    .hword 0x0a00, 0x0018, 0x0a01, 0x001a, 0x0a02, 0x0017, 0x0a03, 0x0017, 0x0a04, 0x0017, 0x0a05, 0x0017, 0x0a06, 0x0017, 0x0a07, 0x0017, 0x0a08, 0x0017, 0x0a09, 0x0017
    .hword 0x0a0a, 0x0017, 0x0a0b, 0x0017, 0x0a0c, 0x0017, 0x0a0d, 0x0017, 0x0a0e, 0x0017, 0x0a0f, 0x0017, 0x0a10, 0x0017, 0x0a11, 0x0017, 0x0a12, 0x0017, 0x0a13, 0x0017
    .hword 0x0a14, 0x0017, 0x0a15, 0x0017, 0x0a16, 0x0017, 0x0a17, 0x0017, 0x0a18, 0x0017, 0x0a19, 0x0017, 0x0a1a, 0x0017, 0x0a1b, 0x0017, 0x0a1c, 0x0419, 0x0a1d, 0x0018
    .hword 0x0b00, 0x0018, 0x0b01, 0x0019, 0x0b02, 0x0017, 0x0b03, 0x0017, 0x0b04, 0x0017, 0x0b05, 0x0017, 0x0b06, 0x0017, 0x0b07, 0x0017, 0x0b08, 0x0017, 0x0b09, 0x0017
    .hword 0x0b0a, 0x0017, 0x0b0b, 0x0017, 0x0b0c, 0x0017, 0x0b0d, 0x0017, 0x0b0e, 0x0017, 0x0b0f, 0x0017, 0x0b10, 0x0017, 0x0b11, 0x0017, 0x0b12, 0x0017, 0x0b13, 0x0017
    .hword 0x0b14, 0x0017, 0x0b15, 0x0017, 0x0b16, 0x0017, 0x0b17, 0x0017, 0x0b18, 0x0017, 0x0b19, 0x0017, 0x0b1a, 0x0017, 0x0b1b, 0x0017, 0x0b1c, 0x0419, 0x0b1d, 0x0018
    .hword 0x0c00, 0x0018, 0x0c01, 0x0019, 0x0c02, 0x0017, 0x0c03, 0x0017, 0x0c04, 0x0017, 0x0c05, 0x0017, 0x0c06, 0x0017, 0x0c07, 0x0017, 0x0c08, 0x0017, 0x0c09, 0x0017
    .hword 0x0c0a, 0x0017, 0x0c0b, 0x0017, 0x0c0c, 0x0017, 0x0c0d, 0x0017, 0x0c0e, 0x0017, 0x0c0f, 0x0017, 0x0c10, 0x0017, 0x0c11, 0x0017, 0x0c12, 0x0017, 0x0c13, 0x0017
    .hword 0x0c14, 0x0017, 0x0c15, 0x0017, 0x0c16, 0x0017, 0x0c17, 0x0017, 0x0c18, 0x0017, 0x0c19, 0x0017, 0x0c1a, 0x0017, 0x0c1b, 0x0017, 0x0c1c, 0x0419, 0x0c1d, 0x0018
    .hword 0x0d00, 0x0018, 0x0d01, 0x0019, 0x0d02, 0x0017, 0x0d03, 0x0017, 0x0d04, 0x0017, 0x0d05, 0x0017, 0x0d06, 0x0017, 0x0d07, 0x0017, 0x0d08, 0x0017, 0x0d09, 0x0017
    .hword 0x0d0a, 0x0017, 0x0d0b, 0x0017, 0x0d0c, 0x0017, 0x0d0d, 0x0017, 0x0d0e, 0x0017, 0x0d0f, 0x0017, 0x0d10, 0x0017, 0x0d11, 0x0017, 0x0d12, 0x0017, 0x0d13, 0x0017
    .hword 0x0d14, 0x0017, 0x0d15, 0x0017, 0x0d16, 0x0017, 0x0d17, 0x0017, 0x0d18, 0x0017, 0x0d19, 0x0017, 0x0d1a, 0x0017, 0x0d1b, 0x0017, 0x0d1c, 0x0419, 0x0d1d, 0x0018
    .hword 0x0e00, 0x0018, 0x0e01, 0x0019, 0x0e02, 0x0017, 0x0e03, 0x0017, 0x0e04, 0x0017, 0x0e05, 0x0017, 0x0e06, 0x0017, 0x0e07, 0x0017, 0x0e08, 0x0017, 0x0e09, 0x0017
    .hword 0x0e0a, 0x0017, 0x0e0b, 0x0017, 0x0e0c, 0x0017, 0x0e0d, 0x0017, 0x0e0e, 0x0017, 0x0e0f, 0x0017, 0x0e10, 0x0017, 0x0e11, 0x0017, 0x0e12, 0x0017, 0x0e13, 0x0017
    .hword 0x0e14, 0x0017, 0x0e15, 0x0017, 0x0e16, 0x0017, 0x0e17, 0x0017, 0x0e18, 0x0017, 0x0e19, 0x0017, 0x0e1a, 0x0017, 0x0e1b, 0x0017, 0x0e1c, 0x0419, 0x0e1d, 0x0018
    .hword 0x0f00, 0x0018, 0x0f01, 0x0019, 0x0f02, 0x0017, 0x0f03, 0x0017, 0x0f04, 0x0017, 0x0f05, 0x0017, 0x0f06, 0x0017, 0x0f07, 0x0017, 0x0f08, 0x0017, 0x0f09, 0x0017
    .hword 0x0f0a, 0x0017, 0x0f0b, 0x0017, 0x0f0c, 0x0017, 0x0f0d, 0x0017, 0x0f0e, 0x0017, 0x0f0f, 0x0017, 0x0f10, 0x0017, 0x0f11, 0x0017, 0x0f12, 0x0017, 0x0f13, 0x0017
    .hword 0x0f14, 0x0017, 0x0f15, 0x0017, 0x0f16, 0x0017, 0x0f17, 0x0017, 0x0f18, 0x0017, 0x0f19, 0x0017, 0x0f1a, 0x0017, 0x0f1b, 0x0017, 0x0f1c, 0x0419, 0x0f1d, 0x0018
    .hword 0x1000, 0x0018, 0x1001, 0x0019, 0x1002, 0x0017, 0x1003, 0x0017, 0x1004, 0x0017, 0x1005, 0x0017, 0x1006, 0x0017, 0x1007, 0x0017, 0x1008, 0x0017, 0x1009, 0x0017
    .hword 0x100a, 0x0017, 0x100b, 0x0017, 0x100c, 0x0017, 0x100d, 0x0017, 0x100e, 0x0017, 0x100f, 0x0017, 0x1010, 0x0017, 0x1011, 0x0017, 0x1012, 0x0017, 0x1013, 0x0017
    .hword 0x1014, 0x0017, 0x1015, 0x0017, 0x1016, 0x0017, 0x1017, 0x0017, 0x1018, 0x0017, 0x1019, 0x0017, 0x101a, 0x0017, 0x101b, 0x0017, 0x101c, 0x0419, 0x101d, 0x0018
    .hword 0x1100, 0x0018, 0x1101, 0x0019, 0x1102, 0x0017, 0x1103, 0x0017, 0x1104, 0x0017, 0x1105, 0x0017, 0x1106, 0x0017, 0x1107, 0x0017, 0x1108, 0x0017, 0x1109, 0x0017
    .hword 0x110a, 0x0017, 0x110b, 0x0017, 0x110c, 0x0017, 0x110d, 0x0017, 0x110e, 0x0017, 0x110f, 0x0017, 0x1110, 0x0017, 0x1111, 0x0017, 0x1112, 0x0017, 0x1113, 0x0017
    .hword 0x1114, 0x0017, 0x1115, 0x0017, 0x1116, 0x0017, 0x1117, 0x0017, 0x1118, 0x0017, 0x1119, 0x0017, 0x111a, 0x0017, 0x111b, 0x0017, 0x111c, 0x0419, 0x111d, 0x0018
    .hword 0x1200, 0x001b, 0x1201, 0x001c, 0x1202, 0x001d, 0x1203, 0x001d, 0x1204, 0x001d, 0x1205, 0x001d, 0x1206, 0x001d, 0x1207, 0x001d, 0x1208, 0x001d, 0x1209, 0x001d
    .hword 0x120a, 0x001d, 0x120b, 0x001d, 0x120c, 0x001d, 0x120d, 0x001d, 0x120e, 0x001d, 0x120f, 0x001d, 0x1210, 0x001d, 0x1211, 0x001d, 0x1212, 0x001d, 0x1213, 0x001d
    .hword 0x1214, 0x001d, 0x1215, 0x001d, 0x1216, 0x001d, 0x1217, 0x001d, 0x1218, 0x001d, 0x1219, 0x001d, 0x121a, 0x001d, 0x121b, 0x001d, 0x121c, 0x041c, 0x121d, 0x001b
    .hword 0x1300, 0x001e, 0x1301, 0x001e, 0x1302, 0x001e, 0x1303, 0x001e, 0x1304, 0x001e, 0x1305, 0x001e, 0x1306, 0x001e, 0x1307, 0x001e, 0x1308, 0x001e, 0x1309, 0x001e
    .hword 0x130a, 0x001e, 0x130b, 0x001e, 0x130c, 0x001e, 0x130d, 0x001e, 0x130e, 0x001e, 0x130f, 0x001e, 0x1310, 0x001e, 0x1311, 0x001e, 0x1312, 0x001e, 0x1313, 0x001e
    .hword 0x1314, 0x001e, 0x1315, 0x001e, 0x1316, 0x001e, 0x1317, 0x001e, 0x1318, 0x001e, 0x1319, 0x001e, 0x131a, 0x001e, 0x131b, 0x001e, 0x131c, 0x001e, 0x131d, 0x001e
    .incbin "roms/2343.gba", 0x1E13484, 0xB18
icon_selection_bg_bundle:
    .hword 16, 16, 16, 16
    .hword 0x83e0, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000
    .hword 0x0012, 0x8118, 0x017f, 0x821c, 0x025f, 0x827f, 0x831f, 0x03ff
    .hword 13, 13, 13, 13
icon_selection_bg_bundle_tiles:
    .incbin "roms/2343.gba", 0x1E13FCC, 0x1A0
icon_selection_bg_bundle_map:
    .hword 600, 600, 600, 600
    .hword 0x0000, 0x0000, 0x0001, 0x0000, 0x0002, 0x0000, 0x0003, 0x0000, 0x0004, 0x0000, 0x0005, 0x0000, 0x0006, 0x0000, 0x0007, 0x0000, 0x0008, 0x0000, 0x0009, 0x0000
    .hword 0x000a, 0x0000, 0x000b, 0x0000, 0x000c, 0x0000, 0x000d, 0x0000, 0x000e, 0x0000, 0x000f, 0x0000, 0x0010, 0x0000, 0x0011, 0x0000, 0x0012, 0x0000, 0x0013, 0x0000
    .hword 0x0014, 0x0000, 0x0015, 0x0000, 0x0016, 0x0000, 0x0017, 0x0000, 0x0018, 0x0000, 0x0019, 0x0000, 0x001a, 0x0000, 0x001b, 0x0000, 0x001c, 0x0000, 0x001d, 0x0000
    .hword 0x0100, 0x0001, 0x0101, 0x0001, 0x0102, 0x0002, 0x0103, 0x0003, 0x0104, 0x0004, 0x0105, 0x0004, 0x0106, 0x0004, 0x0107, 0x0004, 0x0108, 0x0004, 0x0109, 0x0004
    .hword 0x010a, 0x0004, 0x010b, 0x0004, 0x010c, 0x0004, 0x010d, 0x0004, 0x010e, 0x0004, 0x010f, 0x0004, 0x0110, 0x0004, 0x0111, 0x0004, 0x0112, 0x0004, 0x0113, 0x0004
    .hword 0x0114, 0x0004, 0x0115, 0x0004, 0x0116, 0x0004, 0x0117, 0x0004, 0x0118, 0x0004, 0x0119, 0x0004, 0x011a, 0x0403, 0x011b, 0x0402, 0x011c, 0x0001, 0x011d, 0x0001
    .hword 0x0200, 0x0005, 0x0201, 0x0005, 0x0202, 0x0006, 0x0203, 0x0007, 0x0204, 0x0007, 0x0205, 0x0007, 0x0206, 0x0007, 0x0207, 0x0007, 0x0208, 0x0007, 0x0209, 0x0007
    .hword 0x020a, 0x0007, 0x020b, 0x0007, 0x020c, 0x0007, 0x020d, 0x0007, 0x020e, 0x0007, 0x020f, 0x0007, 0x0210, 0x0007, 0x0211, 0x0007, 0x0212, 0x0007, 0x0213, 0x0007
    .hword 0x0214, 0x0007, 0x0215, 0x0007, 0x0216, 0x0007, 0x0217, 0x0007, 0x0218, 0x0007, 0x0219, 0x0007, 0x021a, 0x0007, 0x021b, 0x0406, 0x021c, 0x0005, 0x021d, 0x0005
    .hword 0x0300, 0x0008, 0x0301, 0x0008, 0x0302, 0x0806, 0x0303, 0x0007, 0x0304, 0x0007, 0x0305, 0x0007, 0x0306, 0x0007, 0x0307, 0x0007, 0x0308, 0x0007, 0x0309, 0x0007
    .hword 0x030a, 0x0007, 0x030b, 0x0007, 0x030c, 0x0007, 0x030d, 0x0007, 0x030e, 0x0007, 0x030f, 0x0007, 0x0310, 0x0007, 0x0311, 0x0007, 0x0312, 0x0007, 0x0313, 0x0007
    .hword 0x0314, 0x0007, 0x0315, 0x0007, 0x0316, 0x0007, 0x0317, 0x0007, 0x0318, 0x0007, 0x0319, 0x0007, 0x031a, 0x0007, 0x031b, 0x0009, 0x031c, 0x0008, 0x031d, 0x0008
    .hword 0x0400, 0x0000, 0x0401, 0x0000, 0x0402, 0x0802, 0x0403, 0x0803, 0x0404, 0x0804, 0x0405, 0x0804, 0x0406, 0x0804, 0x0407, 0x0804, 0x0408, 0x0804, 0x0409, 0x0804
    .hword 0x040a, 0x0804, 0x040b, 0x0804, 0x040c, 0x0804, 0x040d, 0x0804, 0x040e, 0x0804, 0x040f, 0x0804, 0x0410, 0x0804, 0x0411, 0x0804, 0x0412, 0x0804, 0x0413, 0x0804
    .hword 0x0414, 0x0804, 0x0415, 0x0804, 0x0416, 0x0804, 0x0417, 0x0804, 0x0418, 0x0804, 0x0419, 0x0804, 0x041a, 0x000a, 0x041b, 0x000b, 0x041c, 0x0000, 0x041d, 0x0000
    .hword 0x0500, 0x0001, 0x0501, 0x0001, 0x0502, 0x0001, 0x0503, 0x0001, 0x0504, 0x0001, 0x0505, 0x0001, 0x0506, 0x0001, 0x0507, 0x0001, 0x0508, 0x0001, 0x0509, 0x0001
    .hword 0x050a, 0x0001, 0x050b, 0x0001, 0x050c, 0x0001, 0x050d, 0x0001, 0x050e, 0x0001, 0x050f, 0x0001, 0x0510, 0x0001, 0x0511, 0x0001, 0x0512, 0x0001, 0x0513, 0x0001
    .hword 0x0514, 0x0001, 0x0515, 0x0001, 0x0516, 0x0001, 0x0517, 0x0001, 0x0518, 0x0001, 0x0519, 0x0001, 0x051a, 0x0001, 0x051b, 0x0001, 0x051c, 0x0001, 0x051d, 0x0001
    .hword 0x0600, 0x0005, 0x0601, 0x0005, 0x0602, 0x0005, 0x0603, 0x0005, 0x0604, 0x0005, 0x0605, 0x0005, 0x0606, 0x0005, 0x0607, 0x0005, 0x0608, 0x0005, 0x0609, 0x0005
    .hword 0x060a, 0x0005, 0x060b, 0x0005, 0x060c, 0x0005, 0x060d, 0x0005, 0x060e, 0x0005, 0x060f, 0x0005, 0x0610, 0x0005, 0x0611, 0x0005, 0x0612, 0x0005, 0x0613, 0x0005
    .hword 0x0614, 0x0005, 0x0615, 0x0005, 0x0616, 0x0005, 0x0617, 0x0005, 0x0618, 0x0005, 0x0619, 0x0005, 0x061a, 0x0005, 0x061b, 0x0005, 0x061c, 0x0005, 0x061d, 0x0005
    .hword 0x0700, 0x0008, 0x0701, 0x0002, 0x0702, 0x0003, 0x0703, 0x0004, 0x0704, 0x0004, 0x0705, 0x0004, 0x0706, 0x0004, 0x0707, 0x0004, 0x0708, 0x0004, 0x0709, 0x0004
    .hword 0x070a, 0x0004, 0x070b, 0x0004, 0x070c, 0x0004, 0x070d, 0x0004, 0x070e, 0x0004, 0x070f, 0x0004, 0x0710, 0x0004, 0x0711, 0x0004, 0x0712, 0x0004, 0x0713, 0x0004
    .hword 0x0714, 0x0004, 0x0715, 0x0004, 0x0716, 0x0004, 0x0717, 0x0004, 0x0718, 0x0004, 0x0719, 0x0004, 0x071a, 0x0004, 0x071b, 0x0403, 0x071c, 0x0402, 0x071d, 0x0008
    .hword 0x0800, 0x0000, 0x0801, 0x0006, 0x0802, 0x0007, 0x0803, 0x0007, 0x0804, 0x0007, 0x0805, 0x0007, 0x0806, 0x0007, 0x0807, 0x0007, 0x0808, 0x0007, 0x0809, 0x0007
    .hword 0x080a, 0x0007, 0x080b, 0x0007, 0x080c, 0x0007, 0x080d, 0x0007, 0x080e, 0x0007, 0x080f, 0x0007, 0x0810, 0x0007, 0x0811, 0x0007, 0x0812, 0x0007, 0x0813, 0x0007
    .hword 0x0814, 0x0007, 0x0815, 0x0007, 0x0816, 0x0007, 0x0817, 0x0007, 0x0818, 0x0007, 0x0819, 0x0007, 0x081a, 0x0007, 0x081b, 0x0007, 0x081c, 0x0406, 0x081d, 0x0000
    .hword 0x0900, 0x0001, 0x0901, 0x000c, 0x0902, 0x0007, 0x0903, 0x0007, 0x0904, 0x0007, 0x0905, 0x0007, 0x0906, 0x0007, 0x0907, 0x0007, 0x0908, 0x0007, 0x0909, 0x0007
    .hword 0x090a, 0x0007, 0x090b, 0x0007, 0x090c, 0x0007, 0x090d, 0x0007, 0x090e, 0x0007, 0x090f, 0x0007, 0x0910, 0x0007, 0x0911, 0x0007, 0x0912, 0x0007, 0x0913, 0x0007
    .hword 0x0914, 0x0007, 0x0915, 0x0007, 0x0916, 0x0007, 0x0917, 0x0007, 0x0918, 0x0007, 0x0919, 0x0007, 0x091a, 0x0007, 0x091b, 0x0007, 0x091c, 0x040c, 0x091d, 0x0001
    .hword 0x0a00, 0x0005, 0x0a01, 0x000c, 0x0a02, 0x0007, 0x0a03, 0x0007, 0x0a04, 0x0007, 0x0a05, 0x0007, 0x0a06, 0x0007, 0x0a07, 0x0007, 0x0a08, 0x0007, 0x0a09, 0x0007
    .hword 0x0a0a, 0x0007, 0x0a0b, 0x0007, 0x0a0c, 0x0007, 0x0a0d, 0x0007, 0x0a0e, 0x0007, 0x0a0f, 0x0007, 0x0a10, 0x0007, 0x0a11, 0x0007, 0x0a12, 0x0007, 0x0a13, 0x0007
    .hword 0x0a14, 0x0007, 0x0a15, 0x0007, 0x0a16, 0x0007, 0x0a17, 0x0007, 0x0a18, 0x0007, 0x0a19, 0x0007, 0x0a1a, 0x0007, 0x0a1b, 0x0007, 0x0a1c, 0x040c, 0x0a1d, 0x0005
    .hword 0x0b00, 0x0008, 0x0b01, 0x000c, 0x0b02, 0x0007, 0x0b03, 0x0007, 0x0b04, 0x0007, 0x0b05, 0x0007, 0x0b06, 0x0007, 0x0b07, 0x0007, 0x0b08, 0x0007, 0x0b09, 0x0007
    .hword 0x0b0a, 0x0007, 0x0b0b, 0x0007, 0x0b0c, 0x0007, 0x0b0d, 0x0007, 0x0b0e, 0x0007, 0x0b0f, 0x0007, 0x0b10, 0x0007, 0x0b11, 0x0007, 0x0b12, 0x0007, 0x0b13, 0x0007
    .hword 0x0b14, 0x0007, 0x0b15, 0x0007, 0x0b16, 0x0007, 0x0b17, 0x0007, 0x0b18, 0x0007, 0x0b19, 0x0007, 0x0b1a, 0x0007, 0x0b1b, 0x0007, 0x0b1c, 0x040c, 0x0b1d, 0x0008
    .hword 0x0c00, 0x0000, 0x0c01, 0x000c, 0x0c02, 0x0007, 0x0c03, 0x0007, 0x0c04, 0x0007, 0x0c05, 0x0007, 0x0c06, 0x0007, 0x0c07, 0x0007, 0x0c08, 0x0007, 0x0c09, 0x0007
    .hword 0x0c0a, 0x0007, 0x0c0b, 0x0007, 0x0c0c, 0x0007, 0x0c0d, 0x0007, 0x0c0e, 0x0007, 0x0c0f, 0x0007, 0x0c10, 0x0007, 0x0c11, 0x0007, 0x0c12, 0x0007, 0x0c13, 0x0007
    .hword 0x0c14, 0x0007, 0x0c15, 0x0007, 0x0c16, 0x0007, 0x0c17, 0x0007, 0x0c18, 0x0007, 0x0c19, 0x0007, 0x0c1a, 0x0007, 0x0c1b, 0x0007, 0x0c1c, 0x040c, 0x0c1d, 0x0000
    .hword 0x0d00, 0x0001, 0x0d01, 0x000c, 0x0d02, 0x0007, 0x0d03, 0x0007, 0x0d04, 0x0007, 0x0d05, 0x0007, 0x0d06, 0x0007, 0x0d07, 0x0007, 0x0d08, 0x0007, 0x0d09, 0x0007
    .hword 0x0d0a, 0x0007, 0x0d0b, 0x0007, 0x0d0c, 0x0007, 0x0d0d, 0x0007, 0x0d0e, 0x0007, 0x0d0f, 0x0007, 0x0d10, 0x0007, 0x0d11, 0x0007, 0x0d12, 0x0007, 0x0d13, 0x0007
    .hword 0x0d14, 0x0007, 0x0d15, 0x0007, 0x0d16, 0x0007, 0x0d17, 0x0007, 0x0d18, 0x0007, 0x0d19, 0x0007, 0x0d1a, 0x0007, 0x0d1b, 0x0007, 0x0d1c, 0x040c, 0x0d1d, 0x0001
    .hword 0x0e00, 0x0005, 0x0e01, 0x000c, 0x0e02, 0x0007, 0x0e03, 0x0007, 0x0e04, 0x0007, 0x0e05, 0x0007, 0x0e06, 0x0007, 0x0e07, 0x0007, 0x0e08, 0x0007, 0x0e09, 0x0007
    .hword 0x0e0a, 0x0007, 0x0e0b, 0x0007, 0x0e0c, 0x0007, 0x0e0d, 0x0007, 0x0e0e, 0x0007, 0x0e0f, 0x0007, 0x0e10, 0x0007, 0x0e11, 0x0007, 0x0e12, 0x0007, 0x0e13, 0x0007
    .hword 0x0e14, 0x0007, 0x0e15, 0x0007, 0x0e16, 0x0007, 0x0e17, 0x0007, 0x0e18, 0x0007, 0x0e19, 0x0007, 0x0e1a, 0x0007, 0x0e1b, 0x0007, 0x0e1c, 0x040c, 0x0e1d, 0x0005
    .hword 0x0f00, 0x0008, 0x0f01, 0x000c, 0x0f02, 0x0007, 0x0f03, 0x0007, 0x0f04, 0x0007, 0x0f05, 0x0007, 0x0f06, 0x0007, 0x0f07, 0x0007, 0x0f08, 0x0007, 0x0f09, 0x0007
    .hword 0x0f0a, 0x0007, 0x0f0b, 0x0007, 0x0f0c, 0x0007, 0x0f0d, 0x0007, 0x0f0e, 0x0007, 0x0f0f, 0x0007, 0x0f10, 0x0007, 0x0f11, 0x0007, 0x0f12, 0x0007, 0x0f13, 0x0007
    .hword 0x0f14, 0x0007, 0x0f15, 0x0007, 0x0f16, 0x0007, 0x0f17, 0x0007, 0x0f18, 0x0007, 0x0f19, 0x0007, 0x0f1a, 0x0007, 0x0f1b, 0x0007, 0x0f1c, 0x040c, 0x0f1d, 0x0008
    .hword 0x1000, 0x0000, 0x1001, 0x000c, 0x1002, 0x0007, 0x1003, 0x0007, 0x1004, 0x0007, 0x1005, 0x0007, 0x1006, 0x0007, 0x1007, 0x0007, 0x1008, 0x0007, 0x1009, 0x0007
    .hword 0x100a, 0x0007, 0x100b, 0x0007, 0x100c, 0x0007, 0x100d, 0x0007, 0x100e, 0x0007, 0x100f, 0x0007, 0x1010, 0x0007, 0x1011, 0x0007, 0x1012, 0x0007, 0x1013, 0x0007
    .hword 0x1014, 0x0007, 0x1015, 0x0007, 0x1016, 0x0007, 0x1017, 0x0007, 0x1018, 0x0007, 0x1019, 0x0007, 0x101a, 0x0007, 0x101b, 0x0007, 0x101c, 0x040c, 0x101d, 0x0000
    .hword 0x1100, 0x0001, 0x1101, 0x0806, 0x1102, 0x0007, 0x1103, 0x0007, 0x1104, 0x0007, 0x1105, 0x0007, 0x1106, 0x0007, 0x1107, 0x0007, 0x1108, 0x0007, 0x1109, 0x0007
    .hword 0x110a, 0x0007, 0x110b, 0x0007, 0x110c, 0x0007, 0x110d, 0x0007, 0x110e, 0x0007, 0x110f, 0x0007, 0x1110, 0x0007, 0x1111, 0x0007, 0x1112, 0x0007, 0x1113, 0x0007
    .hword 0x1114, 0x0007, 0x1115, 0x0007, 0x1116, 0x0007, 0x1117, 0x0007, 0x1118, 0x0007, 0x1119, 0x0007, 0x111a, 0x0007, 0x111b, 0x0007, 0x111c, 0x0009, 0x111d, 0x0001
    .hword 0x1200, 0x0005, 0x1201, 0x0802, 0x1202, 0x0803, 0x1203, 0x0804, 0x1204, 0x0804, 0x1205, 0x0804, 0x1206, 0x0804, 0x1207, 0x0804, 0x1208, 0x0804, 0x1209, 0x0804
    .hword 0x120a, 0x0804, 0x120b, 0x0804, 0x120c, 0x0804, 0x120d, 0x0804, 0x120e, 0x0804, 0x120f, 0x0804, 0x1210, 0x0804, 0x1211, 0x0804, 0x1212, 0x0804, 0x1213, 0x0804
    .hword 0x1214, 0x0804, 0x1215, 0x0804, 0x1216, 0x0804, 0x1217, 0x0804, 0x1218, 0x0804, 0x1219, 0x0804, 0x121a, 0x0804, 0x121b, 0x000a, 0x121c, 0x000b, 0x121d, 0x0005
    .hword 0x1300, 0x0008, 0x1301, 0x0008, 0x1302, 0x0008, 0x1303, 0x0008, 0x1304, 0x0008, 0x1305, 0x0008, 0x1306, 0x0008, 0x1307, 0x0008, 0x1308, 0x0008, 0x1309, 0x0008
    .hword 0x130a, 0x0008, 0x130b, 0x0008, 0x130c, 0x0008, 0x130d, 0x0008, 0x130e, 0x0008, 0x130f, 0x0008, 0x1310, 0x0008, 0x1311, 0x0008, 0x1312, 0x0008, 0x1313, 0x0008
    .hword 0x1314, 0x0008, 0x1315, 0x0008, 0x1316, 0x0008, 0x1317, 0x0008, 0x1318, 0x0008, 0x1319, 0x0008, 0x131a, 0x0008, 0x131b, 0x0008, 0x131c, 0x0008, 0x131d, 0x0008
    .incbin "roms/2343.gba", 0x1E14AD4, 0x4200
icon_cursor_palette:
    .hword 0x83e0, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000
    .hword 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x7dc6, 0x83ff
icon_cursor_tiles:
    .word 0xffffffff, 0xeeeeeeef, 0xeeeeeeef, 0xeeeeeeef, 0xeeeeeeef, 0xeeeeeeef, 0xeeeeeeef, 0xeeeeeeef
    .word 0xffffffff, 0xeeeeeeee, 0xeeeeeeee, 0xeeeeeeee, 0xeeeeeeee, 0xeeeeeeee, 0xeeeeeeee, 0xeeeeeeee
    .word 0xffffffff, 0xfeeeeeee, 0xfeeeeeee, 0xfeeeeeee, 0xfeeeeeee, 0xfeeeeeee, 0xfeeeeeee, 0xfeeeeeee
    .word 0xeeeeeeef, 0xeeeeeeef, 0xeeeeeeef, 0xeeeeeeef, 0xeeeeeeef, 0xeeeeeeef, 0xeeeeeeef, 0xeeeeeeef
    .word 0xeeeeeeee, 0xeeeeeeee, 0xeeeeeeee, 0xeeeeeeee, 0xeeeeeeee, 0xeeeeeeee, 0xeeeeeeee, 0xeeeeeeee
    .word 0xfeeeeeee, 0xfeeeeeee, 0xfeeeeeee, 0xfeeeeeee, 0xfeeeeeee, 0xfeeeeeee, 0xfeeeeeee, 0xfeeeeeee
    .word 0xeeeeeeef, 0xeeeeeeef, 0xeeeeeeef, 0xeeeeeeef, 0xeeeeeeef, 0xeeeeeeef, 0xeeeeeeef, 0xffffffff
    .word 0xeeeeeeee, 0xeeeeeeee, 0xeeeeeeee, 0xeeeeeeee, 0xeeeeeeee, 0xeeeeeeee, 0xeeeeeeee, 0xffffffff
    .word 0xfeeeeeee, 0xfeeeeeee, 0xfeeeeeee, 0xfeeeeeee, 0xfeeeeeee, 0xfeeeeeee, 0xfeeeeeee, 0xffffffff
    .incbin "roms/2343.gba", 0x1E18E14, 0xB8C0
```

### asm/rom.s，旧 0x1E4FE78 长 0x8AC

```asm
boot_license_text:
    .asciz "LICENSED BY NINTENDO"
    .zero 3
    .incbin "roms/2343.gba", 0x1E4FE90, 0x894
```

080fb936 从池 080fb988 取得 09e4fe78，整段 [09e4fe78,09e4fe90) 仅此物理命中。ASCII 内容 20 B，加 NUL 和 3 个填充零。原 /string 整体覆盖 24 B，保留原生类型和边界，仅新增首地址 USER 主名和来自池槽的 DATA。09e4fe90 起余 0x894 B 不更改。

### asm/rom.s，旧 0x1E5FA48 长 0x10

```asm
boot_splash_frame_handlers:
    .word init_boot_splash_display+1
    .word tick_boot_splash_by_region+1
    .word install_post_splash_page_handler+1
    .word 0
```

[09e5fa48,09e5fa58) 仅 080fbb40 一个基址物理命中。080fbad2 取表，080fbae2..080fbae6 索引，080fbae8..080fbaea 检测 NULL。保留 09e5fa48 的 /dword、080fbad2 的 ANALYSIS PARAM 和 080fbae6 的 ANALYSIS DATA。表首建 boot_splash_frame_handlers 的 USER 主名。09e5fa4c、09e5fa50、09e5fa54 各建 /dword，四词均无 EOL。三个非空词逐个加 operand 0 primary USER_DEFINED DATA 到原奇值，末词 0 无边。前段 user_support_page_handlers 的 09e5fa3c 和 09e5fa40 仅随动 asm/rom.s:2738..2739 的函数名，保留原 /dword 和既有 DATA。09e5fa44 的空词和 09e5fa58 起 data/struct-decks.s 保持。

|奇值槽|原 u32|偶入口|GNU 表达式|原生 DATA|
|---|---|---|---|---|
|080f4d7c|080fbad1|080fbad0|dispatch_boot_splash_frame+1|KEEP|
|080f4e0c|080fbad1|080fbad0|dispatch_boot_splash_frame+1|KEEP|
|080fbacc|080fde9d|080fde9c|dispatch_game_text_scene_step_by_table+1|ADD|
|09e5fa3c|080fb351|080fb350|tick_user_support_controls+1|KEEP|
|09e5fa40|080fb615|080fb614|tick_user_support_fade_out+1|KEEP|
|09e5fa48|080fb6c1|080fb6c0|init_boot_splash_display+1|ADD|
|09e5fa4c|080fba95|080fba94|tick_boot_splash_by_region+1|ADD|
|09e5fa50|080fbab5|080fbab4|install_post_splash_page_handler+1|ADD|

KEEP 表示原边和源类型不变，ADD 仅建对应原奇址的 DATA。既有奇值动态符号随偶入口更名，不在函数第二字节添加实体标签或新的函数。080fbacc 已包含在九栏表的 REF_ADD。两处段外旧启动池的精确改名见第五节。所有函数指针按表使用 +1，内联的 MOV PC 表按第二节使用偶值。

## 四、R1-R3 字槽

以下 153 行由 114 个 DEFAULT 池与 39 个新 /dword 组成，含单独标明的 080f0244，另 12 个原生表项见第二节。共 155 条 PC LDR，按 ((PC+4) & ~3)+imm8*4 从机器字重算，旧 116 条均与原生 READ 一致。旧槽保留类型、入边及已有边属性，新旧槽按地址设唯一 USER 主名和所列 ASCII EOL。原始主名为 - 表示新单元。REF_ADD 76 个新增 operand 0 primary USER_DEFINED DATA 到原值，REF_REUSE 25 个原位保留其中 7 条 USER_DEFINED、18 条 DEFAULT DATA。EQ_REUSE 36 个绑定 10 个既有 equate，EQ_NEW 16 个绑定 12 个新增 equate，均为数据操作数 0。GNU 按原值和地址精确匹配表中表达式，LDR 操作数同步槽名。

|槽地址|原生旧主名|u32|动作|目标|GNU 表达式|新槽名|LDR PC|ASCII EOL|
|---|---|---|---|---|---|---|---|---|
|080f0244|-|0x02006ed0|REF_ADD|02006ed0|gFontJpCtx|lit_gfontjpctx_0244|080f022a|Read font flag bit 1 at offset 8 to select a five- or six-pixel advance.|
|080fb37c|DWORD_080fb37c|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_b37c|080fb356|Shared IWRAM base for the current page and display state.|
|080fb380|DWORD_080fb380|0x00000206|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|lit_gprng_pack_page_high_u16_offset_b380|080fb358|Offset of the shared step halfword at gPrng+0x206.|
|080fb384|DWORD_080fb384|0xffffc03f|EQ_REUSE|-|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_b384|080fb370|Clear bits 13:6 of the shared step halfword at gPrng+0x206.|
|080fb3fc|DWORD_080fb3fc|0x02039eb0|REF_ADD|02039eb0|gSceneWorkArea|lit_gsceneworkarea_b3fc|080fb394|User support selection byte, two u16 card parameters and the DP amount.|
|080fb400|DWORD_080fb400|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_b400|080fb3b8|Read directional and button input at gPrng+0x148 and held modifiers at +0x146.|
|080fb4c8|DWORD_080fb4c8|0x095b7cca|REF_ADD|095b7cca|card_catalog_last_id_u16|lit_card_catalog_last_id_u16_b4c8|080fb41e|Read 2080 as the exclusive upper bound for selectable card IDs.|
|080fb584|DWORD_080fb584|0x095b7cca|REF_ADD|095b7cca|card_catalog_last_id_u16|lit_card_catalog_last_id_u16_b584|080fb4de|Read 2080 as the exclusive upper bound for selectable card IDs.|
|080fb5dc|DWORD_080fb5dc|0x000f423f|EQ_NEW|-|USER_SUPPORT_DP_ADD_LIMIT|lit_user_support_dp_add_limit_b5dc|080fb59a|Allow a 1000 DP increase when the current unsigned amount is at most 999999.|
|080fb5e0|DWORD_080fb5e0|0xfffffc18|EQ_NEW|-|USER_SUPPORT_DP_NEG_STEP|lit_user_support_dp_neg_step_b5e0|080fb5c2|Subtract 1000 DP only when the current unsigned amount exceeds 1000.|
|080fb60c|DWORD_080fb60c|0xffffc03f|EQ_REUSE|-|USER_SUPPORT_LINK_STEP_CLEAR_MASK|lit_user_support_link_step_clear_mask_b60c|080fb5ec|Clear the link step in gSceneWorkArea and reuse this mask before setting gPrng+0x206 to step 1.|
|080fb610|DWORD_080fb610|0x00000206|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|lit_gprng_pack_page_high_u16_offset_b610|080fb5f6|Offset of the shared step halfword at gPrng+0x206.|
|080fb6a0|DWORD_080fb6a0|0x09e5fa38|REF_REUSE|09e5fa38|user_support_page_handlers|lit_user_support_page_handlers_b6a0|080fb63a|Three user support Thumb handlers followed by the null sentinel.|
|080fb6a4|DWORD_080fb6a4|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_b6a4|080fb63c|Shared IWRAM base for the current page and display state.|
|080fb6a8|DWORD_080fb6a8|0xffc03fff|EQ_REUSE|-|NAME_INPUT_PAGE_STATE_CLEAR|lit_name_input_page_state_clear_b6a8|080fb66a|Clear bits 21:14 of the page word at gPrng+0x204 before inserting the new page.|
|080fb6ac|DWORD_080fb6ac|0x00000206|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|lit_gprng_pack_page_high_u16_offset_b6ac|080fb672|Offset of the shared step halfword at gPrng+0x206.|
|080fb6b0|DWORD_080fb6b0|0xffffc03f|EQ_REUSE|-|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_b6b0|080fb676|Clear bits 13:6 of the shared step halfword at gPrng+0x206.|
|080fb6b4|DWORD_080fb6b4|0x00000207|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U8_OFFSET|lit_gprng_pack_page_high_u8_offset_b6b4|080fb67e|Offset of the byte holding the low two counter bits in bits 7:6.|
|080fb6e8|DWORD_080fb6e8|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_b6e8|080fb6c2|Shared IWRAM base for the current page and display state.|
|080fb6ec|DWORD_080fb6ec|0x02029eb0|REF_ADD|02029eb0|gVijaState|lit_gvijastate_b6ec|080fb6d2|Shared display workspace passed to store_ewram_ctx_ptr_and_clear_mode_flags.|
|080fb714|DWORD_080fb714|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_b714|080fb6f2|Shared IWRAM base for the current page and display state.|
|080fb718|DWORD_080fb718|0x080fb71c|REF_ADD|080fb71c|boot_jp_step_targets|lit_boot_jp_step_targets_b718|080fb70a|Six even MOV PC targets indexed by the Japanese splash step.|
|080fb74c|-|0x09dff9e4|REF_ADD|09dff9e4|boot_konami_bitmap|lit_boot_konami_bitmap_b74c|080fb734|Indexed 240 by 160 logo bitmap with 15 palette entries.|
|080fb750|-|0x0400000c|REF_ADD|0400000c|BG2CNT|lit_bg2cnt_b750|080fb73a|Set BG2CNT to 1 and address DISPCNT by subtracting 12.|
|080fb754|-|0x00000404|EQ_NEW|-|BOOT_BITMAP_DISPCNT|lit_boot_bitmap_dispcnt_b754|080fb742|Mode 4 with BG2 enabled in DISPCNT.|
|080fb758|-|0x03000040|REF_ADD|03000040|gPrng|lit_gprng_b758|080fb748|Shared IWRAM base for the current page and display state.|
|080fb770|-|0x03000040|REF_ADD|03000040|gPrng|lit_gprng_b770|080fb768|Shared IWRAM base for the current page and display state.|
|080fb774|-|0x00000206|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|lit_gprng_pack_page_high_u16_offset_b774|080fb76a|Offset of the shared step halfword at gPrng+0x206.|
|080fb7b0|-|0x00000206|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|lit_gprng_pack_page_high_u16_offset_b7b0|080fb778|Offset of the shared step halfword at gPrng+0x206.|
|080fb7b4|-|0xffffc03f|EQ_REUSE|-|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_b7b4|080fb78c|Clear bits 13:6 of the shared step halfword at gPrng+0x206.|
|080fb7d4|-|0x09e0900c|REF_ADD|09e0900c|boot_jp_title_bitmap|lit_boot_jp_title_bitmap_b7d4|080fb7c2|Indexed 240 by 160 Japanese title bitmap with 124 palette entries.|
|080fb7d8|-|0x03000040|REF_ADD|03000040|gPrng|lit_gprng_b7d8|080fb7c8|Shared IWRAM base for the current page and display state.|
|080fb814|-|0x03000040|REF_ADD|03000040|gPrng|lit_gprng_b814|080fb7e6|Shared IWRAM base for the current page and display state.|
|080fb818|-|0x00000206|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|lit_gprng_pack_page_high_u16_offset_b818|080fb7e8|Offset of the shared step halfword at gPrng+0x206.|
|080fb81c|-|0xffffc03f|EQ_REUSE|-|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_b81c|080fb7ec|Clear bits 13:6 of the shared step halfword at gPrng+0x206.|
|080fb820|-|0xffc03fff|EQ_REUSE|-|NAME_INPUT_PAGE_STATE_CLEAR|lit_name_input_page_state_clear_b820|080fb808|Clear bits 21:14 of the page word at gPrng+0x204 before inserting the new page.|
|080fb878|-|0x00000206|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|lit_gprng_pack_page_high_u16_offset_b878|080fb826|Offset of the shared step halfword at gPrng+0x206.|
|080fb87c|-|0xffffc03f|EQ_REUSE|-|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_b87c|080fb83a|Clear bits 13:6 of the shared step halfword at gPrng+0x206.|
|080fb880|-|0xffc03fff|EQ_REUSE|-|NAME_INPUT_PAGE_STATE_CLEAR|lit_name_input_page_state_clear_b880|080fb86c|Clear bits 21:14 of the page word at gPrng+0x204 before inserting the new page.|
|080fb8b4|DWORD_080fb8b4|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_b8b4|080fb892|Shared IWRAM base for the current page and display state.|
|080fb8b8|DWORD_080fb8b8|0x080fb8bc|REF_ADD|080fb8bc|boot_non_jp_step_targets|lit_boot_non_jp_step_targets_b8b8|080fb8aa|Six even MOV PC targets. Steps 2 and 5 share one timed wait.|
|080fb97c|-|0x09ccd290|REF_ADD|09ccd290|name_o_palette_data|lit_name_o_palette_data_b97c|080fb8e6|Copy the shared 16-color palette into BG palette RAM for the license line.|
|080fb980|-|0x02006ed0|REF_ADD|02006ed0|gFontJpCtx|lit_gfontjpctx_b980|080fb912|Set font context flag bits 0 and 1 for the single-byte license text.|
|080fb984|-|0x09e5f854|REF_ADD|09e5f854|font_jp_base_table|lit_font_jp_base_table_b984|080fb920|Select font table entry 3 for the license line.|
|080fb988|-|0x09e4fe78|REF_ADD|09e4fe78|boot_license_text|lit_boot_license_text_b988|080fb936|Null-terminated ASCII line measured and drawn twice on the non-Japanese boot screen.|
|080fb98c|-|0x00000c0f|EQ_NEW|-|BOOT_LICENSE_SHADOW_STYLE|lit_boot_license_shadow_style_b98c|080fb94a|First glyph style for the license line at the one-pixel offset.|
|080fb990|-|0x00000c08|EQ_NEW|-|BOOT_LICENSE_TEXT_STYLE|lit_boot_license_text_style_b990|080fb954|Second glyph style for the centered license line.|
|080fb994|-|0x06004400|REF_ADD|06004400|SIO_MENU_BG_TEXT_TILES|lit_sio_menu_bg_text_tiles_b994|080fb960|BG character VRAM at tile 0x20 in block 1 for the license line.|
|080fb998|-|0x03000040|REF_ADD|03000040|gPrng|lit_gprng_b998|080fb978|Shared IWRAM base for the current page and display state.|
|080fb9b0|-|0x03000040|REF_ADD|03000040|gPrng|lit_gprng_b9b0|080fb9a6|Shared IWRAM base for the current page and display state.|
|080fb9b4|-|0x00000206|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|lit_gprng_pack_page_high_u16_offset_b9b4|080fb9a8|Offset of the shared step halfword at gPrng+0x206.|
|080fb9e0|-|0x09dff9e4|REF_ADD|09dff9e4|boot_konami_bitmap|lit_boot_konami_bitmap_b9e0|080fb9c2|Indexed 240 by 160 logo bitmap with 15 palette entries.|
|080fb9e4|-|0x0400000c|REF_ADD|0400000c|BG2CNT|lit_bg2cnt_b9e4|080fb9c8|Set BG2CNT to 1 and address DISPCNT by subtracting 12.|
|080fb9e8|-|0x00000404|EQ_NEW|-|BOOT_BITMAP_DISPCNT|lit_boot_bitmap_dispcnt_b9e8|080fb9d0|Mode 4 with BG2 enabled in DISPCNT.|
|080fb9ec|-|0x03000040|REF_ADD|03000040|gPrng|lit_gprng_b9ec|080fb9d6|Shared IWRAM base for the current page and display state.|
|080fba28|-|0x03000040|REF_ADD|03000040|gPrng|lit_gprng_ba28|080fb9fa|Shared IWRAM base for the current page and display state.|
|080fba2c|-|0x00000206|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|lit_gprng_pack_page_high_u16_offset_ba2c|080fb9fc|Offset of the shared step halfword at gPrng+0x206.|
|080fba30|-|0xffffc03f|EQ_REUSE|-|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_ba30|080fba00|Clear bits 13:6 of the shared step halfword at gPrng+0x206.|
|080fba34|-|0xffc03fff|EQ_REUSE|-|NAME_INPUT_PAGE_STATE_CLEAR|lit_name_input_page_state_clear_ba34|080fba1c|Clear bits 21:14 of the page word at gPrng+0x204 before inserting the new page.|
|080fba7c|-|0x00000206|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|lit_gprng_pack_page_high_u16_offset_ba7c|080fba38|Offset of the shared step halfword at gPrng+0x206.|
|080fba80|-|0xffffc03f|EQ_REUSE|-|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_ba80|080fba4c|Clear bits 13:6 of the shared step halfword at gPrng+0x206.|
|080fba84|-|0xffc03fff|EQ_REUSE|-|NAME_INPUT_PAGE_STATE_CLEAR|lit_name_input_page_state_clear_ba84|080fba6e|Clear bits 21:14 of the page word at gPrng+0x204 before inserting the new page.|
|080fbaa8|DWORD_080fbaa8|0x080000ae|REF_ADD|080000ae|ROM_REGION_CODE_ADDR|lit_rom_region_code_addr_baa8|080fba96|The high byte of this halfword is compared with 0x4a.|
|080fbacc|DWORD_080fbacc|0x080fde9d|REF_ADD|080fde9d|dispatch_game_text_scene_step_by_table+1|lit_dispatch_game_text_scene_step_by_table_bacc|080fbabe|Thumb page handler installed after the splash sequence.|
|080fbb40|DAT_080fbb40|0x09e5fa48|REF_ADD|09e5fa48|boot_splash_frame_handlers|lit_boot_splash_frame_handlers_bb40|080fbad2|Three boot Thumb callbacks followed by a null sentinel.|
|080fbb44|PTR_gPrng_080fbb44|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_bb44|080fbad4|Shared IWRAM base for the current page and display state.|
|080fbb48|DAT_080fbb48|0xffffc03f|EQ_REUSE|-|LANG_SELECT_STAGE_CLEAR_MASK|lit_lang_select_stage_clear_mask_bb48|080fbb02|Clear bits 13:6 for the outer stage at +0x204 and reuse the mask for the step at +0x206.|
|080fbb4c|DAT_080fbb4c|0xffc03fff|EQ_REUSE|-|NAME_INPUT_PAGE_STATE_CLEAR|lit_name_input_page_state_clear_bb4c|080fbb0e|Clear the nested page in bits 21:14 of gPrng+0x204 after the outer handler advances.|
|080fbb50|DAT_080fbb50|0x00000206|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|lit_gprng_pack_page_high_u16_offset_bb50|080fbb14|Offset of the shared step halfword at gPrng+0x206.|
|080fbb54|DAT_080fbb54|0x00000207|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U8_OFFSET|lit_gprng_pack_page_high_u8_offset_bb54|080fbb1e|Offset of the byte holding the low two counter bits in bits 7:6.|
|080fbc5c|DAT_080fbc5c|0x02001138|REF_ADD|02001138|gCardListDisplayBuf|lit_gcardlistdisplaybuf_bc5c|080fbb6e|Build the current 0x118-byte starter deck row in this buffer.|
|080fbc60|PTR_struct_deck_table_080fbc60|0x09e5fd54|REF_REUSE|09e5fd54|struct_deck_table|lit_struct_deck_table_bc60|080fbb72|Six preset rows, each containing a deck pointer and a u32 entry count.|
|080fbc64|DAT_080fbc64|0x00005af4|EQ_NEW|-|CURRENT_DECK_TO_SETTINGS_OFFSET|lit_current_deck_to_settings_offset_bc64|080fbb90|Offset from the current deck buffer to the saved language byte at 0x02006c2c.|
|080fbc68|DAT_080fbc68|0x000005e7|EQ_NEW|-|STARTER_DECK_FIRST_PRESET_TEXT_ID|lit_starter_deck_first_preset_text_id_bc68|080fbb9e|Add the preset index to this first deck name ID before resolving the string row.|
|080fbc6c|PTR_game_str_pointer_table_080fbc6c|0x08000f40|REF_REUSE|08000f40|game_str_pointer_table|lit_game_str_pointer_table_bc6c|080fbba8|Select the language column of the localized starter deck name row.|
|080fbc70|PTR_game_str_ja_080fbc70|0x09db9c10|REF_REUSE|09db9c10|game_str_ja|lit_game_str_ja_bc70|080fbbc2|Add the language-specific offset to the base of the game string data.|
|080fbc74|DAT_080fbc74|0x02001368|REF_ADD|02001368|gStarterDeckSavedRow|lit_gstarterdecksavedrow_bc74|080fbc32|Destination of the completed 0x118-byte starter deck row.|
|080fbc78|DAT_080fbc78|0x00004088|EQ_NEW|-|STARTER_DECK_SAVED_ROW_FLAG_OFFSET|lit_starter_deck_saved_row_flag_offset_bc78|080fbc3e|Offset from the destination deck row to the word whose bit 1 is set at 0x020053f0.|
|080fbd0c|DWORD_080fbd0c|0x020297e4|REF_ADD|020297e4|gSaveChoiceState|lit_gsavechoicestate_bd0c|080fbcae,080fbcca|Save and selection flags. Bit 0 reflects save validity and bit 1 selects a strip.|
|080fbd38|DWORD_080fbd38|0x020f0000|EQ_NEW|-|SAVE_CHOICE_SINGLE_ATTR2_BASE_SHIFTED|lit_save_choice_single_attr2_base_shifted_bd38|080fbd1c|Shifted attr2 base. Extract 0x20f plus four per OBJ after the high-halfword addition.|
|080fbd8c|DWORD_080fbd8c|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_bd8c|080fbd3e|Save image base for the player icon field at offset 0x6e57.|
|080fbd90|DWORD_080fbd90|0x00006e57|EQ_REUSE|-|PLAYER_ICON_NAME_MODE_EWRAM_OFFSET|lit_player_icon_name_mode_ewram_offset_bd90|080fbd40|Read the four-bit player icon index at EWRAM+0x6e57 bits 6:3.|
|080fbd94|DWORD_080fbd94|0x00001804|EQ_NEW|-|PLAYER_ICON_CURSOR_ATTR2|lit_player_icon_cursor_attr2_bd94|080fbd7c|Cursor attr2 with tile 4, priority 2 and palette bank 1.|
|080fbe24|DWORD_080fbe24|0x020297e4|REF_ADD|020297e4|gSaveChoiceState|lit_gsavechoicestate_be24|080fbd9e,080fbdf6|Read the selected starter deck index from bits 4:2 of the shared state.|
|080fbe28|DWORD_080fbe28|0x0060001c|EQ_NEW|-|STARTER_DECK_MARKER_XY|lit_starter_deck_marker_xy_be28|080fbda8|Packed base X = 28 and Y = 96 for the selected starter deck marker.|
|080fbe8c|PTR_gPrng_080fbe8c|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_be8c|080fbe2e|Shared IWRAM base for the current page and display state.|
|080fbe90|DAT_080fbe90|0x020297e4|REF_ADD|020297e4|gSaveChoiceState|lit_gsavechoicestate_be90|080fbe3a|Save and selection flags. Bit 0 reflects save validity and bit 1 selects a strip.|
|080fbe94|DAT_080fbe94|0x02029eb0|REF_ADD|02029eb0|gVijaState|lit_gvijastate_be94|080fbe6c|Shared display workspace passed to store_ewram_ctx_ptr_and_clear_mode_flags.|
|080fbe98|DAT_080fbe98|0x02039eb0|REF_ADD|02039eb0|gSceneWorkArea|lit_gsceneworkarea_be98|080fbe72|Shared scene storage passed to reset_obj_palette_vram_and_list.|
|080fbe9c|PTR_BG2CNT_080fbe9c|0x0400000c|REF_REUSE|0400000c|BG2CNT|lit_bg2cnt_be9c|080fbe80|Write 1 to BG2CNT after resetting the display.|
|080fbf00|PTR_gPrng_080fbf00|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_bf00|080fbea2|Shared IWRAM base for the current page and display state.|
|080fbf04|PTR_BG0CNT_080fbf04|0x04000008|REF_REUSE|04000008|BG0CNT|lit_bg0cnt_bf04|080fbeb4|Write 4 to BG0CNT and 0x0105 to the next halfword, BG1CNT.|
|080fbf08|DAT_080fbf08|0x00000105|EQ_REUSE|-|DISPLAY_INIT_BG1CNT|lit_display_init_bg1cnt_bf08|080fbebc|BG1 control with priority 1, character block 1 and screenblock 1.|
|080fbf0c|DAT_080fbf0c|0x06004000|REF_ADD|06004000|BG_CHAR_VRAM_CB2|lit_bg_char_vram_cb2_bf0c|080fbeca|Start of the 0x8000-byte BG character VRAM clear at VRAM+0x4000.|
|080fbf10|DAT_080fbf10|0x06010000|REF_ADD|06010000|OBJ_TILE_VRAM_BASE|lit_obj_tile_vram_base_bf10|080fbee2|Start of the 0x8000-byte OBJ character VRAM clear.|
|080fbf14|DAT_080fbf14|0x09e1270c|REF_ADD|09e1270c|no_save_bg_bundle|lit_no_save_bg_bundle_bf14|080fbeee|Load 16 colors, 31 tiles and 600 entries for the single-frame background.|
|080fc00c|DAT_080fc00c|0x02029eb0|REF_ADD|02029eb0|gVijaState|lit_gvijastate_c00c|080fbf24|Shared display workspace passed to store_ewram_ctx_ptr_and_clear_mode_flags.|
|080fc010|DAT_080fc010|0x02039eb0|REF_ADD|02039eb0|gSceneWorkArea|lit_gsceneworkarea_c010|080fbf2a|Shared scene storage passed to reset_obj_palette_vram_and_list.|
|080fc014|DAT_080fc014|0x00000105|EQ_REUSE|-|DISPLAY_INIT_BG1CNT|lit_display_init_bg1cnt_c014|080fbf40|BG1 control with priority 1, character block 1 and screenblock 1.|
|080fc018|DAT_080fc018|0x00000206|EQ_REUSE|-|DISPLAY_INIT_BG2CNT|lit_display_init_bg2cnt_c018|080fbf48|BG2 control with priority 2, character block 1 and screenblock 2.|
|080fc01c|PTR_gPrng_080fc01c|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_c01c|080fbf4e|Shared IWRAM base for the current page and display state.|
|080fc020|DAT_080fc020|0x06004000|REF_ADD|06004000|BG_CHAR_VRAM_CB2|lit_bg_char_vram_cb2_c020|080fbf62|Start of the 0x8000-byte BG character VRAM clear at VRAM+0x4000.|
|080fc024|DAT_080fc024|0x06010000|REF_ADD|06010000|OBJ_TILE_VRAM_BASE|lit_obj_tile_vram_base_c024|080fbf7a|Start of the 0x8000-byte OBJ character VRAM clear.|
|080fc028|DAT_080fc028|0x06010080|REF_ADD|06010080|ICON_CURSOR_OBJ_TILES|lit_icon_cursor_obj_tiles_c028|080fbf82|Upload a 3 by 3 block of cursor tiles beginning at OBJ tile 4.|
|080fc02c|DAT_080fc02c|0x09e18cf4|REF_ADD|09e18cf4|icon_cursor_tiles|lit_icon_cursor_tiles_c02c|080fbf84|Nine 4bpp tiles forming the 24 by 24 cursor graphic.|
|080fc030|DAT_080fc030|0x05000220|REF_ADD|05000220|OBJ_PAL_SLOT_1|lit_obj_pal_slot_1_c030|080fbf8e|OBJ palette bank 1 for the icon cursor.|
|080fc034|DAT_080fc034|0x09e18cd4|REF_ADD|09e18cd4|icon_cursor_palette|lit_icon_cursor_palette_c034|080fbf90|Sixteen colors for OBJ palette bank 1.|
|080fc038|DAT_080fc038|0x09e13f9c|REF_ADD|09e13f9c|icon_selection_bg_bundle|lit_icon_selection_bg_bundle_c038|080fbf9c|Load 16 colors, 13 tiles and 600 entries for the icon selection background.|
|080fc03c|DAT_080fc03c|0x02006ed0|REF_ADD|02006ed0|gFontJpCtx|lit_gfontjpctx_c03c|080fbfae|Font renderer context. Select the font through the low two flag bits at offset 8.|
|080fc040|DAT_080fc040|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_c040|080fbfb0|Base of the save image containing the selected language at offset 0x6c2c.|
|080fc044|DAT_080fc044|0x00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|lit_gsettings_offset_c044|080fbfb2|Offset of the three-bit saved language selector for the icon prompt.|
|080fc048|PTR_font_jp_base_table_080fc048|0x09e5f854|REF_REUSE|09e5f854|font_jp_base_table|lit_font_jp_base_table_c048|080fbfd0|Select a font base using the low two rendering flags.|
|080fc04c|DAT_080fc04c|0x09dbefe0|REF_ADD|09dbefe0|game_str_ja_0653|lit_game_str_ja_0653_c04c|080fc000|Japanese icon prompt and base for the Spanish offset in language 5.|
|080fc050|DAT_080fc050|0x0003aa50|EQ_NEW|-|ICON_PROMPT_JA_TO_ES_OFFSET|lit_icon_prompt_ja_to_es_offset_c050|080fc006|Add this byte offset to game_str_ja_0653 to reach game_str_es_0653.|
|080fc058|DAT_080fc058|0x09dede3e|REF_ADD|09dede3e|game_str_it_0653|lit_game_str_it_0653_c058|080fc054|Localized icon selection prompt, IT variant of row 0653.|
|080fc060|DAT_080fc060|0x09de1976|REF_ADD|09de1976|game_str_fr_0653|lit_game_str_fr_0653_c060|080fc05c|Localized icon selection prompt, FR variant of row 0653.|
|080fc068|DAT_080fc068|0x09dd564e|REF_ADD|09dd564e|game_str_de_0653|lit_game_str_de_0653_c068|080fc064|Localized icon selection prompt, DE variant of row 0653.|
|080fc0a4|DAT_080fc0a4|0x09dc9f24|REF_ADD|09dc9f24|game_str_en_0653|lit_game_str_en_0653_c0a4|080fc06c|Localized icon selection prompt, EN variant of row 0653.|
|080fc0a8|DAT_080fc0a8|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_c0a8|080fc07a|Base of the save image containing the selected language at offset 0x6c2c.|
|080fc0ac|DAT_080fc0ac|0x00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|lit_gsettings_offset_c0ac|080fc07c|Offset of the three-bit saved language selector for the icon prompt.|
|080fc0b0|DAT_080fc0b0|0x09dbefe0|REF_ADD|09dbefe0|game_str_ja_0653|lit_game_str_ja_0653_c0b0|080fc096|Japanese icon prompt and base for the Spanish offset in language 5.|
|080fc0b4|DAT_080fc0b4|0x0003aa50|EQ_NEW|-|ICON_PROMPT_JA_TO_ES_OFFSET|lit_icon_prompt_ja_to_es_offset_c0b4|080fc09c|Add this byte offset to game_str_ja_0653 to reach game_str_es_0653.|
|080fc0bc|DAT_080fc0bc|0x09dede3e|REF_ADD|09dede3e|game_str_it_0653|lit_game_str_it_0653_c0bc|080fc0b8|Localized icon selection prompt, IT variant of row 0653.|
|080fc0c4|DAT_080fc0c4|0x09de1976|REF_ADD|09de1976|game_str_fr_0653|lit_game_str_fr_0653_c0c4|080fc0c0|Localized icon selection prompt, FR variant of row 0653.|
|080fc0cc|DAT_080fc0cc|0x09dd564e|REF_ADD|09dd564e|game_str_de_0653|lit_game_str_de_0653_c0cc|080fc0c8|Localized icon selection prompt, DE variant of row 0653.|
|080fc104|DAT_080fc104|0x09dc9f24|REF_ADD|09dc9f24|game_str_en_0653|lit_game_str_en_0653_c104|080fc0d0|Localized icon selection prompt, EN variant of row 0653.|
|080fc108|DAT_080fc108|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_c108|080fc0dc|Base of the save image containing the selected language at offset 0x6c2c.|
|080fc10c|DAT_080fc10c|0x00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|lit_gsettings_offset_c10c|080fc0de|Offset of the three-bit saved language selector for the icon prompt.|
|080fc110|DAT_080fc110|0x09dbefe0|REF_ADD|09dbefe0|game_str_ja_0653|lit_game_str_ja_0653_c110|080fc0f8|Japanese icon prompt and base for the Spanish offset in language 5.|
|080fc114|DAT_080fc114|0x0003aa50|EQ_NEW|-|ICON_PROMPT_JA_TO_ES_OFFSET|lit_icon_prompt_ja_to_es_offset_c114|080fc0fe|Add this byte offset to game_str_ja_0653 to reach game_str_es_0653.|
|080fc11c|DAT_080fc11c|0x09dede3e|REF_ADD|09dede3e|game_str_it_0653|lit_game_str_it_0653_c11c|080fc118|Localized icon selection prompt, IT variant of row 0653.|
|080fc124|DAT_080fc124|0x09de1976|REF_ADD|09de1976|game_str_fr_0653|lit_game_str_fr_0653_c124|080fc120|Localized icon selection prompt, FR variant of row 0653.|
|080fc12c|DAT_080fc12c|0x09dd564e|REF_ADD|09dd564e|game_str_de_0653|lit_game_str_de_0653_c12c|080fc128|Localized icon selection prompt, DE variant of row 0653.|
|080fc168|DAT_080fc168|0x09dc9f24|REF_ADD|09dc9f24|game_str_en_0653|lit_game_str_en_0653_c168|080fc130|Localized icon selection prompt, EN variant of row 0653.|
|080fc16c|DAT_080fc16c|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_c16c|080fc13e|Base of the save image containing the selected language at offset 0x6c2c.|
|080fc170|DAT_080fc170|0x00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|lit_gsettings_offset_c170|080fc140|Offset of the three-bit saved language selector for the icon prompt.|
|080fc174|DAT_080fc174|0x09dbefe0|REF_ADD|09dbefe0|game_str_ja_0653|lit_game_str_ja_0653_c174|080fc15a|Japanese icon prompt and base for the Spanish offset in language 5.|
|080fc178|DAT_080fc178|0x0003aa50|EQ_NEW|-|ICON_PROMPT_JA_TO_ES_OFFSET|lit_icon_prompt_ja_to_es_offset_c178|080fc160|Add this byte offset to game_str_ja_0653 to reach game_str_es_0653.|
|080fc180|DAT_080fc180|0x09dede3e|REF_ADD|09dede3e|game_str_it_0653|lit_game_str_it_0653_c180|080fc17c|Localized icon selection prompt, IT variant of row 0653.|
|080fc188|DAT_080fc188|0x09de1976|REF_ADD|09de1976|game_str_fr_0653|lit_game_str_fr_0653_c188|080fc184|Localized icon selection prompt, FR variant of row 0653.|
|080fc190|DAT_080fc190|0x09dd564e|REF_ADD|09dd564e|game_str_de_0653|lit_game_str_de_0653_c190|080fc18c|Localized icon selection prompt, DE variant of row 0653.|
|080fc2c4|DAT_080fc2c4|0x09dc9f24|REF_ADD|09dc9f24|game_str_en_0653|lit_game_str_en_0653_c2c4|080fc194|Localized icon selection prompt, EN variant of row 0653.|
|080fc2c8|DAT_080fc2c8|0x06004200|REF_ADD|06004200|CARD_BROWSER_DETAIL_BG_TILES|lit_card_browser_detail_bg_tiles_c2c8|080fc1a0|BG character VRAM at tile 0x10 in block 1 for the icon selection prompt.|
|080fc2cc|PTR_icon_palettes_base_080fc2cc|0x09896290|REF_REUSE|09896290|icon_palettes_base|lit_icon_palettes_base_c2cc|080fc216|One 32-byte palette per icon. Use entries 0 through 9.|
|080fc2d0|DAT_080fc2d0|0x06004000|REF_ADD|06004000|BG_CHAR_VRAM_CB2|lit_bg_char_vram_cb2_c2d0|080fc226|Add the sequential icon tile number times 32 to VRAM+0x4000.|
|080fc2d4|PTR_icon_tiles_base_080fc2d4|0x0988cf30|REF_REUSE|0988cf30|icon_tiles_base|lit_icon_tiles_base_c2d4|080fc22a|Nine 4bpp tiles per icon. Use the first ten consecutive 0x120-byte records.|
|080fc2d8|DAT_080fc2d8|0x06000800|REF_ADD|06000800|BG_SCREENBLOCK_1_BASE|lit_bg_screenblock_1_base_c2d8|080fc23a|Top-left cell offset within a 3 by 3 icon tilemap in screenblock 1.|
|080fc2dc|PTR_DAT_080fc2dc|0x06000802|REF_REUSE|06000802|ICON_MAP_R0_C1_BASE|lit_icon_map_r0_c1_base_c2dc|080fc244|Screenblock 1 base plus row 0, column 1 of the 3 by 3 icon tilemap.|
|080fc2e0|PTR_DAT_080fc2e0|0x06000840|REF_REUSE|06000840|ICON_MAP_R1_C0_BASE|lit_icon_map_r1_c0_base_c2e0|080fc254|Screenblock 1 base plus row 1, column 0 of the 3 by 3 icon tilemap.|
|080fc2e4|PTR_DAT_080fc2e4|0x06000844|REF_REUSE|06000844|ICON_MAP_R1_C2_BASE|lit_icon_map_r1_c2_base_c2e4|080fc264|Screenblock 1 base plus row 1, column 2 of the 3 by 3 icon tilemap.|
|080fc2e8|PTR_DAT_080fc2e8|0x06000882|REF_REUSE|06000882|ICON_MAP_R2_C1_BASE|lit_icon_map_r2_c1_base_c2e8|080fc274|Screenblock 1 base plus row 2, column 1 of the 3 by 3 icon tilemap.|
|080fc2ec|PTR_DAT_080fc2ec|0x06000884|REF_REUSE|06000884|ICON_MAP_R2_C2_BASE|lit_icon_map_r2_c2_base_c2ec|080fc27c|Screenblock 1 base plus row 2, column 2 of the 3 by 3 icon tilemap.|
|080fc2f0|PTR_gPrng_080fc2f0|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_c2f0|080fc2a8|Shared IWRAM base for the current page and display state.|

### 原生目标

55 个原目标剔除 020f0000 的伪指针候选，补入新池使用的 06004400、09ccd290、09dff9e4、09e0900c、09e4fe78，共 59 项。表中基线无主名记 -。37 个主名拼写变化中，080fde9d 只随原奇地址 DATA 动态显示为偶函数名加 1，其余 36 个各在原址建一个 USER_DEFINED 主名。所有既有 USER 符号原 ID、主次关系不动。02001138 的 GNU 取同地址 gCardListDisplayBuf，原生仍保留 run_campaign_card_select_handler_10_proto_row，见 constants/ewram.inc:223..225。表内 11 个内部 code 标签即第二节入口，不能重复创建。原 080fb6a0 是前段建立的 USER_DEFINED DATA，保留 080fb63a 的 DEFAULT READ、本槽原生 /dword 和 09e5fa38 身份。

|目标地址|现主标签|落地主标签|原生入边数|
|---|---|---|---:|
|02000000|EWRAM_BASE|EWRAM_BASE|341|
|02001138|run_campaign_card_select_handler_10_proto_row|run_campaign_card_select_handler_10_proto_row|16|
|02001368|DAT_02001368|gStarterDeckSavedRow|1|
|02006ed0|gFontJpCtx|gFontJpCtx|216|
|020297e4|DAT_020297e4|gSaveChoiceState|5|
|02029eb0|gVijaState|gVijaState|76|
|02039eb0|gSceneWorkArea|gSceneWorkArea|53|
|03000040|gPrng|gPrng|475|
|04000008|BG0CNT|BG0CNT|169|
|0400000c|BG2CNT|BG2CNT|107|
|05000220|DAT_05000220|OBJ_PAL_SLOT_1|7|
|06000800|DAT_06000800|BG_SCREENBLOCK_1_BASE|5|
|06000802|DAT_06000802|ICON_MAP_R0_C1_BASE|2|
|06000840|DAT_06000840|ICON_MAP_R1_C0_BASE|2|
|06000844|DAT_06000844|ICON_MAP_R1_C2_BASE|1|
|06000882|DAT_06000882|ICON_MAP_R2_C1_BASE|1|
|06000884|DAT_06000884|ICON_MAP_R2_C2_BASE|1|
|06004000|BG_CHAR_VRAM_CB2|BG_CHAR_VRAM_CB2|22|
|06004200|CARD_BROWSER_DETAIL_BG_TILES|CARD_BROWSER_DETAIL_BG_TILES|3|
|06004400|SIO_MENU_BG_TEXT_TILES|SIO_MENU_BG_TEXT_TILES|3|
|06010000|OBJ_TILE_VRAM_BASE|OBJ_TILE_VRAM_BASE|76|
|06010080|DAT_06010080|ICON_CURSOR_OBJ_TILES|1|
|080000ae|ROM_REGION_CODE_ADDR|ROM_REGION_CODE_ADDR|43|
|08000f40|game_str_pointer_table|game_str_pointer_table|233|
|080fb71c|-|boot_jp_step_targets|0|
|080fb734|DAT_080fb734|boot_jp_load_first_bitmap|1|
|080fb75c|DAT_080fb75c|boot_jp_reveal_logo|1|
|080fb778|DAT_080fb778|boot_jp_wait_logo|1|
|080fb7b8|DAT_080fb7b8|boot_jp_load_title|1|
|080fb7dc|DAT_080fb7dc|boot_jp_reveal_title|1|
|080fb824|DAT_080fb824|boot_jp_wait_title|1|
|080fb8bc|-|boot_non_jp_step_targets|0|
|080fb8d4|DAT_080fb8d4|boot_non_jp_draw_license|1|
|080fb99c|DAT_080fb99c|boot_non_jp_reveal_license|1|
|080fb9b8|DAT_080fb9b8|boot_non_jp_load_logo|1|
|080fb9f0|DAT_080fb9f0|boot_non_jp_reveal_logo|1|
|080fba38|DAT_080fba38|boot_non_jp_wait_screen|2|
|080fde9d|-|dispatch_game_text_scene_step_by_table+1|0|
|095b7cca|card_catalog_last_id_u16|card_catalog_last_id_u16|48|
|0988cf30|icon_tiles_base|icon_tiles_base|11|
|09896290|icon_palettes_base|icon_palettes_base|8|
|09ccd290|name_o_palette_data|name_o_palette_data|27|
|09db9c10|game_str_ja|game_str_ja|97|
|09dbefe0|DWORD_09dbefe0|game_str_ja_0653|4|
|09dc9f24|s_Select_an_icon._09dc9f24|game_str_en_0653|4|
|09dd564e|DAT_09dd564e|game_str_de_0653|4|
|09de1976|DAT_09de1976|game_str_fr_0653|4|
|09dede3e|s_Scegli_un'_icona._09dede3e|game_str_it_0653|4|
|09dff9e4|-|boot_konami_bitmap|0|
|09e0900c|-|boot_jp_title_bitmap|0|
|09e1270c|DWORD_09e1270c|no_save_bg_bundle|1|
|09e13f9c|DWORD_09e13f9c|icon_selection_bg_bundle|1|
|09e18cd4|DWORD_09e18cd4|icon_cursor_palette|1|
|09e18cf4|DWORD_09e18cf4|icon_cursor_tiles|1|
|09e4fe78|-|boot_license_text|0|
|09e5f854|font_jp_base_table|font_jp_base_table|262|
|09e5fa38|user_support_page_handlers|user_support_page_handlers|1|
|09e5fa48|DWORD_09e5fa48|boot_splash_frame_handlers|2|
|09e5fd54|struct_deck_table|struct_deck_table|2|

### 正式常量和绝对地址

新增两个 EWRAM 别名、六个 VRAM 地址、十二个数值 equate。地址用 REF，不给八个地址另建 equate reference。原生全库 3205 个 equate、全部 constants/*.inc 和基线 ELF 按值比对。0xfffffc18 的现有名称分别属于装备 LP、谜题 LP 和分数变化。0x0404 现有定义均为偏移或大小，0x0c08 是卡包价格缓存偏移，0x1804 是卡号。此处依次为 DP 负步进、DISPCNT、字形样式和光标 attr2，均由实际使用区分。其他新名在上述库存无同域定义。

|新增名称|原值|权威路径|
|---|---|---|
|gStarterDeckSavedRow|0x02001368|constants/ewram.inc|
|gSaveChoiceState|0x020297e4|constants/ewram.inc|
|ICON_MAP_R0_C1_BASE|0x06000802|constants/gba_mem.inc|
|ICON_MAP_R1_C0_BASE|0x06000840|constants/gba_mem.inc|
|ICON_MAP_R1_C2_BASE|0x06000844|constants/gba_mem.inc|
|ICON_MAP_R2_C1_BASE|0x06000882|constants/gba_mem.inc|
|ICON_MAP_R2_C2_BASE|0x06000884|constants/gba_mem.inc|
|ICON_CURSOR_OBJ_TILES|0x06010080|constants/gba_mem.inc|
|USER_SUPPORT_DP_ADD_LIMIT|0x000f423f|constants/card_info.inc|
|USER_SUPPORT_DP_NEG_STEP|0xfffffc18|constants/card_info.inc|
|BOOT_BITMAP_DISPCNT|0x00000404|constants/card_info.inc|
|BOOT_LICENSE_SHADOW_STYLE|0x00000c0f|constants/card_info.inc|
|BOOT_LICENSE_TEXT_STYLE|0x00000c08|constants/card_info.inc|
|CURRENT_DECK_TO_SETTINGS_OFFSET|0x00005af4|constants/card_info.inc|
|STARTER_DECK_FIRST_PRESET_TEXT_ID|0x000005e7|constants/card_info.inc|
|STARTER_DECK_SAVED_ROW_FLAG_OFFSET|0x00004088|constants/card_info.inc|
|SAVE_CHOICE_SINGLE_ATTR2_BASE_SHIFTED|0x020f0000|constants/card_info.inc|
|PLAYER_ICON_CURSOR_ATTR2|0x00001804|constants/card_info.inc|
|STARTER_DECK_MARKER_XY|0x0060001c|constants/card_info.inc|
|ICON_PROMPT_JA_TO_ES_OFFSET|0x0003aa50|constants/card_info.inc|

### 复用 equate

|既有名|原值|原绑定数|
|---|---|---:|
|DISPLAY_INIT_BG1CNT|0x00000105|2|
|DISPLAY_INIT_BG2CNT|0x00000206|2|
|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|0x00000206|22|
|GPRNG_PACK_PAGE_HIGH_U8_OFFSET|0x00000207|10|
|GPRNG_STEP_CTR_MASK|0xffffc03f|77|
|GSETTINGS_OFFSET|0x00006c2c|313|
|LANG_SELECT_STAGE_CLEAR_MASK|0xffffc03f|15|
|NAME_INPUT_PAGE_STATE_CLEAR|0xffc03fff|13|
|PLAYER_ICON_NAME_MODE_EWRAM_OFFSET|0x00006e57|6|
|USER_SUPPORT_LINK_STEP_CLEAR_MASK|0xffffc03f|4|

0x206 在 080fc018 写 BG2CNT，其他 0x206 均为从 gPrng 取半字的偏移。0xffffc03f 在 080fb60c 先清用户支持局部链路步进，080fbb48 先清外层阶段再用于 +0x206，分别复用 USER_SUPPORT_LINK_STEP_CLEAR_MASK 和 LANG_SELECT_STAGE_CLEAR_MASK。其余清 +0x206 半字的位 13:6，沿用 asm/21_font_title_scene.s:13549 及上一段已证实的 GPRNG_STEP_CTR_MASK 实例。0xffc03fff 操作 +0x204 字的位 21:14，见 constants/name_input.inc:28。06004000 使用既有 BG_CHAR_VRAM_CB2 的地址，实际物理位置是 VRAM 加 0x4000。06004200、06004400 保留现有同值主名，槽注释分别说明图标提示与启动授权行。新增 ROM 名在实体源码定义，导出 constants/rom_data.inc 候选按同名同值与正式已有实体去重。共享目标在其它段的等值拼写漂移仅保留于中间全量导出，段外投影只限本提案逐址列出的依赖。

## 五、误名订正和依赖

15 个既有函数原位更名，保留 Function ID、调用约定和签名类型。直接 BL 数为旧原生基线，实际奇值按 ROM 非指令表项计。新增的三次 080fbc7c 调用见第二节。按地址改 doc/dev/naming-proposals.csv 对应 15 行第二列，保留其余历史来源元数据。新增 F20 行按第二节执行。

|入口|原生旧名|新名|直接 BL / 实际奇值|理由|
|---|---|---|---|---|
|080fb350|tick_pack_scene_sio_and_controls|tick_user_support_controls|0 BL / 1 odd ROM|09e5fa3c selects this second user support callback. The menu edits two card parameters and the DP amount.|
|080fb614|tick_pack_fadein_with_stats|tick_user_support_fade_out|0 BL / 1 odd ROM|09e5fa40 selects the last user support callback. 080fb61c darkens the display by eight.|
|080fb638|dispatch_game_text_scene_step_by_table_fa38|dispatch_user_support_page|0 BL / 0 odd ROM|080fb63a..080fb654 indexes the three Thumb callbacks at user_support_page_handlers.|
|080fb6c0|init_pack_scene_step0|init_boot_splash_display|0 BL / 1 odd ROM|09e5fa48 and 080fb6ce..080fb6dc establish the opening display and blend state.|
|080fb6f0|dispatch_game_text_step_handler_jp|tick_boot_splash_jp|1 BL / 0 odd ROM|The six MOV PC entries load the logo and Japanese title and wait for their display intervals.|
|080fb890|dispatch_game_text_step_handler_us|tick_boot_splash_non_jp|1 BL / 0 odd ROM|080fba9c selects this path for every marker other than 0x4a. It presents the license line before the logo.|
|080fba94|dispatch_game_text_step_by_region|tick_boot_splash_by_region|0 BL / 1 odd ROM|080fba96..080fbaac checks the high ROM header byte against 0x4a and selects one of the two splash handlers.|
|080fbab4|init_game_text_scene_page_handler|install_post_splash_page_handler|0 BL / 1 odd ROM|080fbabc..080fbac0 clears DISPCNT and installs the Thumb entry at 080fde9c.|
|080fbad0|dispatch_game_text_scene_frame_handler|dispatch_boot_splash_frame|0 BL / 2 odd ROM|080f4cd4 and 080f4dfa load this frame dispatcher. It selects the opening sequence from 09e5fa48.|
|080fbc7c|load_bg_tileset_and_palette_to_vram|load_boot_bitmap_and_palette|0 BL / 0 odd ROM|The three recovered callers pass indexed 240 by 160 bitmaps. 080fbc96 transfers pixels directly into mode 4 VRAM.|
|080fbcac|render_starter_deck_cursor_oam_pair|render_save_choice_oam_strips|0 BL / 0 odd ROM|080fbcba..080fbd32 draws one or two groups of four OBJs, with their tile bases selected by the save flags.|
|080fbd3c|render_deck_cursor_grid_oam|render_player_icon_cursor_oam|0 BL / 0 odd ROM|080fbd44..080fbd80 reads gPlayerIcon bits 6:3, then places one OBJ on the five-column icon grid.|
|080fbe2c|init_puzzle_scene|init_save_choice_display|1 BL / 0 odd ROM|080fbe46..080fbe66 sets the low two display flags from the save integrity result before configuring the display.|
|080fbea0|init_pack_vram_minimal|init_no_save_background|1 BL / 0 odd ROM|080fdd68..080fdd9c selects this background setup after a failed save integrity check.|
|080fbf18|init_pack_scene_vram_full|init_icon_selection_display|0 BL / 0 odd ROM|The six localized strings share row 0653. The English prompt requests icon selection and the display contains ten icons.|

### 4 处 GNU 直接调用

|BL PC|旧 GNU 操作数|新 GNU 操作数|源文件基线行|
|---|---|---|---|
|080fbaa0|dispatch_game_text_step_handler_us|tick_boot_splash_non_jp|asm/21_font_title_scene.s:16142|
|080fbaac|dispatch_game_text_step_handler_jp|tick_boot_splash_jp|asm/21_font_title_scene.s:16148|
|080fdd70|init_puzzle_scene|init_save_choice_display|asm/22_cardlist_scene.s:30|
|080fdd9c|init_pack_vram_minimal|init_no_save_background|asm/22_cardlist_scene.s:52|

对应原生 DEFAULT UNCONDITIONAL_CALL 不改。恢复区内 15 条真实调用直接使用新名。原有 ROM 回调两处及两个历史 USER 槽的 +1 随动见第三节。

### 历史 USER 槽

|地址|旧槽名|新槽名|
|---|---|---|
|080f4d7c|lit_dispatch_game_text_scene_frame_handler_4d7c|lit_dispatch_boot_splash_frame_4d7c|
|080f4e0c|lit_dispatch_game_text_scene_frame_handler_4e0c|lit_dispatch_boot_splash_frame_4e0c|

asm/21_font_title_scene.s:1512,1594,1657,1665 仅随动两次 LDR 的槽名、两池标签与 .word dispatch_boot_splash_frame+1。原生 080f4d7c、080f4e0c 的 ID 45536、45547 和 /undefined4 原位保留，分别保留 080f4cd4、080f4dfa 的 operand 1 primary DEFAULT READ，两条池的 operand 0 primary USER_DEFINED DATA 至 080fbad1，以及 EOL 原文 Thumb page handler registered during initialization. 两条 LDR 到奇值的 ANALYSIS PARAM 和 080f4cd6 到同址的 ANALYSIS DATA 不动。

### 段外 EOL 与 plate

全库无其它受影响的原生 EOL。5420 份原生 plate 中仅段外 080f4d90、080fde9c 命中更名前完整 token。另同步 080fdd3c 的两个实际调用和陈述错误。asm/22_cardlist_scene.s:6..77 中 080fdd4a..080fdd5c 将 gVijaState+0x390 的位 2 复制到 gPrng+0x23a 的位 0。080fdd80..080fdd84 生成 0x2c0，080fddac..080fddae 生成 0x500，在 080fddb4 写 +0x204 半字，位 13:6 分别为 11、20。080fde9c 的安装由第三个启动回调执行，见 asm/22_cardlist_scene.s:206..250。080f4d90 在 asm/21_font_title_scene.s:1606..1665 通过 verify_save_checksum 校验 SRAM 读入数据。三者保留原有函数身份。3048 份现有 eval plate 搜索命中 080f4d90、080fba94、080fbea0、080fde9c，均包含在原生同步范围。纯 eval-only 依赖为零。同步本段 17 份和段外 3 份已有 doc/dev/eval/地址.plate.txt，新增 080f0220 一份。历史提案与评审不回写。

## 六、R6 消费者证据

- high，asm/21_font_title_scene.s:15537..15916、15171、15182。第二个用户支持回调先绘面板。共享步进为 1 时轮询 SIO，结束后只清该步进。其他步进读 +0x148 的方向和 A/B。向上、向下改 0..6 的选择低四位。第 2、3 行分别编辑 +4、+6，起始均为 1。095b7cca 见 data/card-image-index.s:2117，原半字 0x0820。右增时分别要求当前值小于 2080 减 1、10、100 再加 1、9、99，左减分别要求大于 1、9、99。后两级分别用 +0x146 的 0x100、0x200 独立判断。两种发送分支实际都取 +4，不能从 +6 的编辑推出发送字段。第 6 行 080fb59c 使用无符号当前值不超过 999999 才加 1000，080fb5be 要求当前值大于 1000 才减 1000，均为操作门槛，无饱和钳制。
- high，asm/21_font_title_scene.s:15919..16042、16136..16261。09e5fa38 是用户支持页三个回调，09e5fa48 是启动帧三个回调。前者按页号，后者按外层阶段，两者在回调成功后均清 +0x207 高两位和 +0x208 低六位。080fbab4 安装 080fde9d 后返回 0。080fba9c 只判断 0x4a，不给其他地区字节附加语言解释。
- high，两个原始块以第二节代码地址为证。日版按装载标识、减亮显现、计时、增亮并装载标题、显现、计时的次序执行。080fb798 和 080fb846 比较增加后截为八位的计数与 120，后者可由 080fb850..080fb858 的 0x0b 提前结束。非日版 080fb8d4..080fb97a 清 DISPCNT，设 BG0CNT=5，复制 32 B 调色板，向 06000000 写从 0x20 递增的 1024 个半字。配置 32×20 缓冲、字体表索引 3，用 (61,75)、(60,74) 和 0xc0f/0xc08 画同一行，提交到 06004400 并启用 BG0。步骤 2、5 共用 080fba38 的 120 计时。亮度增减见 asm/21_font_title_scene.s:3203、3269。两版超出步骤 5 后返回暗化结果，表内各路径经各自现有尾声返回 0。
- high，asm/21_font_title_scene.s:16266..16404、asm/rom.s:2743..2745、data/struct-decks.s:254。六行 8 B 预组记录的计数为 28、28、31、32、36、36，各自低两位数量和均为 40。未见入口范围检查。02001138+0x5af4=02006c2c，按语言列取得 game_str_ja 相对偏移。字符串限 0x16 B，显式结尾，+0x17 放语言，+0x18 记录总数，+0x1c 起连续写半字 ID。拷贝 0x118 B 到 02001368，02001368+0x4088=020053f0，置位 1。各既有表和生成资源无二次拆分。
- high，asm/21_font_title_scene.s:4331..4378、16455..16664。write_oam_entry_from_packed_args 的 r0 低半字为 X、高半字为 Y，r1 携带形状与尺寸，r2 低半字写 attr2。080fbd1a..080fbd20 对 0x020f0000 加 i 左移 18，右移 16 得 0x20f+4i，全程无指针解引用，禁止设置伪 DATA。另一分支从 0x200+15j 起算，j 不同于选择位时加 0x40。图标索引来自 02006e57 位 6:3，按 5 分列，未限制到 0..14。080fbd98 使用另一个字段 020297e4 位 4:2，保留预组面板名称。
- high，asm/21_font_title_scene.s:16669..16846、17144..17286。保存检查结果控制 020297e4 低两位。无有效保存路径用单框背景，图标页用双框背景。四轮语言选择同时用于两次长度统计和两次渲染，1..5 依次为 EN、DE、FR、IT、ES，默认 JA。西语按 09dbefe0+0x3aa50=09df9a30，命中已有 game_str_es_0653，分别保留基址和数值偏移。英文行是 `Select an icon.`。asm/rom.s:397、530 的既有 131 组资源只使用前十项，每项 0x120 B 图块和 0x20 B 调色板。索引 i=5*row+col，起始 tile 为 0x268+9i，色板为 i+2，地图左上角字节地址是 06000800+2*((9+5*row)*32+4+5*col)。相邻 3×3 九格的字节偏移为 0、2、4、0x40、0x42、0x44、0x80、0x82、0x84。五个额外偏移基址以指针单元保留原 DATA，三格由寄存器相加得到。光标 tile_2d_row_copy 的行距见同文件:7038。

## 七、ASCII plate

### 080f0220 measure_single_byte_text_width

```text
Measure the NUL-terminated single-byte text at r0 without modifying it. Return zero for an empty string. Otherwise add five pixels plus bit 1 of the flags at gFontJpCtx+8 for each nonzero byte. The non-Japanese splash path uses the result to center its license line.
```

### 080fb350 tick_user_support_controls

```text
Draw the user support panel. When bits 13:6 of gPrng+0x206 equal 1, tick the SIO link and clear that step on completion. Otherwise handle rows 0 through 6 in the low nibble of gSceneWorkArea. Rows 2 and 3 edit the card parameters at offsets 4 and 6. Row 6 adds 1000 DP if the amount at offset 8 is at most 999999, or subtracts 1000 if it exceeds 1000. B returns one. A clears the local link step and sets the shared step to 1. Other paths return zero.
```

### 080fb614 tick_user_support_fade_out

```text
Draw the user support panel and call advance_blend_darken_step with a delta of 8. Return zero while darkening. Clear DISPCNT and return one on completion. This is the third callback in user_support_page_handlers.
```

### 080fb638 dispatch_user_support_page

```text
Index user_support_page_handlers by bits 21:14 of the word at gPrng+0x204 and call the selected Thumb handler. On a nonzero result, increment that field modulo 256 and clear bits 13:6 at +0x206, bits 7:6 at +0x207 and bits 5:0 at +0x208. Return one only for the null table entry.
```

### 080fb6c0 init_boot_splash_display

```text
Initialize the boot splash display. Clear the halfword at gPrng+0x174, reset the affine BG transform and scroll state, select gVijaState as the display workspace, reset all BG scroll registers and shadows and initialize the fade. Return one to advance boot_splash_frame_handlers.
```

### 080fb6f0 tick_boot_splash_jp

```text
Dispatch Japanese splash steps 0 through 5 through boot_jp_step_targets using MOV PC. Load the logo, reveal it, wait 120 ticks, brighten and load the Japanese title, reveal it and wait up to 120 ticks. A, B or Start can end the title wait. The step occupies bits 21:14 at gPrng+0x204 and the counter occupies bits 13:6 at +0x206. These cases return zero. Other steps return advance_blend_darken_step(2).
```

### 080fb890 tick_boot_splash_non_jp

```text
Dispatch non-Japanese splash steps 0 through 5 through boot_non_jp_step_targets using MOV PC. Center the single-byte license line on BG0, reveal it, wait 120 ticks, brighten and load the logo in mode 4, reveal it and wait another 120 ticks. Steps 2 and 5 share the counter update at 0x080fba38. These cases return zero. Other steps return advance_blend_darken_step(2).
```

### 080fba94 tick_boot_splash_by_region

```text
Read the high byte of the ROM header halfword at 0x080000ae. Return tick_boot_splash_jp() for 0x4a and tick_boot_splash_non_jp() for every other value. This is the second callback in boot_splash_frame_handlers.
```

### 080fbab4 install_post_splash_page_handler

```text
Clear DISPCNT and install dispatch_game_text_scene_step_by_table via the Thumb pointer at 0x080fbacc. Return zero. This is the final non-null callback in boot_splash_frame_handlers.
```

### 080fbad0 dispatch_boot_splash_frame

```text
Index boot_splash_frame_handlers by bits 13:6 of the halfword at gPrng+0x204. A nonzero callback result advances that field modulo 256, clears bits 21:14 of the word at +0x204 and resets bits 13:6 at +0x206, bits 7:6 at +0x207 and bits 5:0 at +0x208. Return one for a null entry and zero after a callback.
```

### 080fbb60 build_starter_deck_display_entry

```text
Build the starter deck row for preset r0 using the pointer and count in struct_deck_table. The table has six records. Clear 0x118 bytes at gCardListDisplayBuf, store the saved language at offset 0x17 and copy up to 0x16 bytes of the localized name for ID 0x5e7 plus the preset. Terminate the name at offset 0x16. Convert each packed internal card ID, add its two-bit quantity to the inventory and append one halfword ID per copy from offset 0x1c. Store the total at offset 0x18, copy the row to gStarterDeckSavedRow and set bit 1 of the word at destination plus 0x4088.
```

### 080fbc7c load_boot_bitmap_and_palette

```text
Load the indexed boot bitmap at r0. Read the palette count as a halfword at offset 0 and take the palette from offset 4. Read the width and height immediately after the palette. Copy width times height bytes from the following pixels to 0x06000000, then copy twice the color count in bytes to 0x05000000. The splash callers use 240 by 160 pixels and enable BG2 in mode 4.
```

### 080fbcac render_save_choice_oam_strips

```text
Draw save choice strips using flags at gSaveChoiceState. Each strip contains four OBJs at Y = 128, spaced 32 pixels apart, with packed flags 0x4080 and an attr2 increment of 4. With bit 0 clear, start at X = 56 and attr2 = 0x20f. With bit 0 set, draw strips j = 0 and 1 at X = 120*j and start attr2 at 0x200 + 15*j plus 0x40 when j differs from bit 1.
```

### 080fbd3c render_player_icon_cursor_oam

```text
Read the player icon index from bits 6:3 at 0x02006e57 without clamping. Draw one cursor OBJ at X = 28 + 40*(index mod 5) and Y = 72 + 40*(index div 5). Pass packed flags 0x80 and attr2 = 0x1804 for tile 4, priority 2 and OBJ palette bank 1.
```

### 080fbd98 render_starter_deck_info_panel_oam

```text
Draw the starter deck panel. Let k be bits 4:2 at gSaveChoiceState. If r0 is nonzero, call append_8bpp_obj at (28 + 32*k, 96) with tile argument 0x4c. Draw six more 8bpp OBJs at (28 + 32*i, 96) for i = 0 through 5. Draw six entries at (24 + 32*i, 68) with packed flags 0x4080 and attr2 = 0x7100 + 64*k + 4*i.
```

### 080fbe2c init_save_choice_display

```text
Set the halfword at gPrng+0x174 to 1. Clear bit 1 at gSaveChoiceState and replace bit 0 with the low bit of verify_save_image_integrity(). If that bit is zero, set bit 1. Reset the affine transform, select gVijaState, reset the OBJ workspace at gSceneWorkArea, reset BG scroll and apply the flat fade state. Write 1 to BG2CNT.
```

### 080fbea0 init_no_save_background

```text
Set up the background used when the save integrity check fails. Clear gPrng+0x174 and DISPCNT. Set BG0CNT to 4 and BG1CNT to 0x0105, reset scroll and upload the shared graphics. Clear 0x8000 bytes at 0x06004000, 0x2000 bytes at 0x06000000 and 0x8000 bytes at 0x06010000. Load no_save_bg_bundle with map cell base 0x400, palette color base 16 and tile base 2.
```

### 080fbf18 init_icon_selection_display

```text
Initialize icon selection. Reset the display and OBJ workspaces, set BG0CNT, BG1CNT and BG2CNT to 4, 0x0105 and 0x0206, and write 0x21 to gPrng+0x174. Upload the cursor tiles and OBJ palette, then load icon_selection_bg_bundle. Select the localized icon prompt from the low three settings bits. For byte length n, render it at (121 - 3*n, 20) with style 2 and (120 - 3*n, 19) with style 7. Commit the text tiles at 0x06004200. Fill a 30 by 20 map and draw two rows of five icons using nine tiles and one palette per icon. Set the halfword at gPrng+0x1e2 to 4.
```

### 080f4d90 run_game_main

```text
Initialize system hardware and invalidate the active sound-channel ID. Read 0x6ed0 bytes from SRAM into low EWRAM and call verify_save_checksum. On failure, clear the leading eight bytes and set the saved language index to zero for region byte 0x4a or one otherwise. Install dispatch_boot_splash_frame and enter the main dispatch loop.
```

### 080fdd3c init_puzzle_scene_or_pack_by_ewram_flag

```text
Copy bit 2 of the byte at gVijaState+0x390 to bit 0 at gPrng+0x23a. If set, install tick_main_menu_scene. Otherwise install the Thumb handler at 0x080fc2f4 and check save image integrity. On success, call init_save_choice_display and set bits 13:6 at gPrng+0x204 to 11. On failure, call init_no_save_background and set that field to 20. Return zero.
```

### 080fde9c dispatch_game_text_scene_step_by_table

```text
Dispatch the step in bits 21:14 of the word at gPrng+0x204 through the Thumb table at 0x09e5fd84. A null entry returns one. Otherwise call the handler through invoke_r0 and increment the field modulo 256 on a nonzero result. Call return_void_handler and return zero. The final boot callback install_post_splash_page_handler installs this dispatcher via the pointer at 0x080fbacc.
```

## 八、验收

复核现有 126 词及 39 个新增池，九栏 153 行另加 12 个 switch，155 条 literal 读和全部分支。显式新增 USER_DEFINED DATA 为 76 个池、两条索引基址和三条 ROM 回调，共 81 条。另有 11 条 COMPUTED_JUMP，306 条新指令含 15 条 BL、25 条直接分支，核实两原有函数体扩展及一个新增函数。其它原单元 ID、属性和引用保留。GNU 的两个 switch、四处旧 BL、段外两个历史池及两处旧回调均按地址核对。R7 三个旧区间按显式指令及保留载荷回拼分别为 150768、2220、16 B，与原片段逐字节相同。核对新增常量、目标拼写、21 份原生与文件 plate、153 条 EOL、F20 残余 44 B。F21 现有函数仍为 224，word 按 964+38=1002，数据自动名按 176-116=60。新原生函数全库按 5420+1=5421 核对。R9 落地前备份原生库，重导核准、隔离构建与正式构建后要求完整 33554432 B ROM 逐字节相同，预期 SHA1 9689337d6aac1ce9699ab60aac73fc2cfdccad9b。
