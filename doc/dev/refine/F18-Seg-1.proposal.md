# Refine Proposal: F18-Seg-1 [080d5e84..080d6d30)

日期: 2026-11-28. 状态: 等待独立semantic review. 仅静态proposal, 未执行Program/JVM/生产源码/Git.

## 段测绘

- 范围 `[0x080d5e84,0x080d6d30)`, 3756B, 13个既有Function, 100word.
- 100个源primary均为实际DEFAULT. 自动名100个, raw0; 118条literal LDR、109条BL及33个直接callee已核对ROM编码.
- 65个普通LAB、100个高寄存器.hword指令及24B零对齐保持. 无Function/body/ABI/type/flow变化.
- Root fresh完整before: 522Fn/2580word/24781state/384target/139EQ, Properties55157行, Tiny41174行/2221typed边. 当前F18全模块990word及前F17完整范围同时保护, 旧17四字段现场视图单独守卫.
- before门禁: `root-seg1-full-before-final-v1.json`, SHA256 `62fb7163949becb45c91ddc90a073211e59b1eddffc6cd9f7a71e0a139b6dd0d`.

- `080d5e84` `render_pack_card_info_frame_row` (before `render_pack_card_info_frame_row`), body 158B.
- `080d5f38` `tick_pack_card_reveal_frame` (before `tick_pack_card_reveal_frame`), body 796B.
- `080d6290` `show_pack_all_opened_dialog` (before `pack_ui_show_all_opened_done`), body 86B.
- `080d6304` `tick_pack_card_overlay_intro` (before `tick_pack_card_overlay_intro`), body 90B.
- `080d6374` `tick_pack_card_reveal_fade_in` (before `tick_pack_card_reveal_fade_in`), body 344B.
- `080d64e4` `tick_pack_card_bldy_fade_out` (before `tick_pack_card_bldy_fade_out`), body 88B.
- `080d6548` `tick_pack_card_alpha_crossfade` (before `tick_pack_card_bldalpha_fade_in_with_spin`), body 190B.
- `080d6628` `tick_pack_card_scroll_label_with_aob` (before `tick_pack_card_scroll_label_with_aob`), body 284B.
- `080d6774` `init_pack_card_overview_return_scroll` (before `open_pack_next_card_with_scroll`), body 44B.
- `080d67a8` `tick_pack_card_scroll_by_nav_input` (before `tick_pack_card_scroll_by_nav_input`), body 694B.
- `080d6a90` `tick_pack_card_scroll_final_step` (before `tick_pack_card_scroll_final_step`), body 170B.
- `080d6b50` `tick_pack_card_scroll_slot_fill_with_aob` (before `tick_pack_card_scroll_slot_fill_with_aob`), body 310B.
- `080d6cc4` `enter_pack_card_info_page` (before `enter_pack_card_info_page`), body 78B.

## 数据块分类 (Rule 2/3)

段内无ROM_INCBIN/.byte, 不新增§5.1登记. 仍完成全部13个入口的全ROM raw/THUMB+1扫描: raw全0, 12个odd各1命中, D6774无raw/odd命中. 12odd均为已结构化88B `pack_card_display_step_callbacks` 中当前回调; 不重复carve. 函数内既有body、数据类型、控制流和零对齐严格保持.

## 符号化计划 (R1/R2/R3)

100槽为44EQ/7REF_ADD/49REF_PRESERVE. 100源槽和4个RAM目标共104个新USER; 3个Function仅改名并保持旧ID. 全部逐槽ROM值、完整before DTO、literal消费者PC和ASCII EOL见slots文档与primitive1. 新建GNU12个, card_info7/gba_mem5; gba_io/ewram/iwram均不改.

### EQ_SLOTS

先核全constants 6733定义(6720equ+13set), 0未解析. 11个既有numeric alias复用, 8个numeric新定义. 同值CID/结构偏移不混用硬件或string域.

| 名称 | 值 | 动作 | 槽 |
|---|---|---|---|
| `PACK_REVEAL_BLEND_CONTROL` | `0x0000023f` | 新建 `constants/card_info.inc` | `080d5f34`,`080d6cac` |
| `PACK_OVERLAY_BRIGHTEN_BLEND_CONTROL` | `0x00003fbf` | 新建 `constants/card_info.inc` | `080d636c` |
| `PACK_OPENED_ALL_DIALOG_DIMENSIONS` | `0x000a001e` | 新建 `constants/card_info.inc` | `080d62e8` |
| `GAME_STR_OPENED_ALL_PACKS_ID` | `0x000013f7` | 新建 `constants/card_info.inc` | `080d62ec` |
| `PACK_REVEAL_COUNTER_FROM_SCENE_OFF` | `0x000006fc` | 新建 `constants/card_info.inc` | `080d6004`,`080d617c` |
| `PACK_CARD_NAME_WIN0_VERTICAL_BOUNDS` | `0x00001030` | 新建 `constants/card_info.inc` | `080d6760` |
| `PACK_CARD_NAME_WIN1_VERTICAL_BOUNDS` | `0x00007090` | 新建 `constants/card_info.inc` | `080d6764` |
| `DISPCNT_WIN1_CLEAR_U16_MASK` | `0x0000bfff` | 新建 `constants/gba_mem.inc` | `080d6cbc`,`080d6d24` |

| 名称 | 值 | 动作 |
|---|---|---|
| `BG_CONTROL_PRIORITY_CLEAR_U16_MASK` | `0x0000fffc` | 复用 `constants/gba_mem.inc:173` |
| `BLEND_ALPHA_BOTH_FULL` | `0x00001010` | 复用 `constants/gba_mem.inc:174` |
| `DISPCNT_WIN0_CLEAR_MASK` | `0x0000dfff` | 复用 `constants/gba_io.inc:132` |
| `GSETTINGS_OFFSET` | `0x00006c2c` | 复用 `constants/name_input.inc:18` |
| `PACK_CARD_ENTRY_LIST_PTR_OFF` | `0x00000704` | 复用 `constants/card_info.inc:2332` |
| `PACK_CURRENT_RECORD_INDEX_OFF` | `0x000006fa` | 复用 `constants/card_info.inc:2330` |
| `PACK_DESCRIPTOR_TABLE_PTR_OFF` | `0x000006fc` | 复用 `constants/card_info.inc:2331` |
| `PACK_SCENE_FLAGS_OFF` | `0x00000724` | 复用 `constants/card_info.inc:2333` |
| `PACK_SCENE_RECORD_INDEX_REL_OFF` | `0x000006ee` | 复用 `constants/card_info.inc:2329` |
| `PACK_SCENE_TEXT_FLAGS_FROM_SCROLL_OFF` | `0x00000719` | 复用 `constants/card_info.inc:2354` |
| `PACK_SCROLL_WINDOW_IN_FLAGS` | `0x00003f3f` | 复用 `constants/gba_mem.inc:175` |

6FC有两种基址: 普通槽为pack_ui_state+6FC描述符表指针; 6004/617C从pack_scene_state=pack+0C访问pack+708 reveal counter, 新建独立relative alias. 5F28/5F88同时承担初始table角色和派生counter角色, EOL显式描述双用. 1010仅在本段BLDALPHA域复用BLEND_ALPHA_BOTH_FULL, 不套同值WIN0边界别名. 3F3F用于WININ/WINOUT时复用PACK_SCROLL_WINDOW_IN_FLAGS, 不称BLDCNT.

### REF_SLOTS / RENAME_SLOTS

20个address targets为16既有USER和4DEFAULT. 既有USER的name/ID/source/type/namespace保持; 4DEFAULT替换USER并为RAM地址补gba_mem GNU. 7个空outgoing槽仅加USER DATA(op0,primaryTrue), 49个旧DATA refs全字段保持, 不升级source或改datatype. 每个源槽仅改USER主标签和EOL; 100个标签唯一且完整global静态集合无碰撞.

| 地址 | 新USER名称 | 消费者语义 |
|---|---|---|
| `02035fb0` | `pack_scene_obj_list_buffer` | Pack-scene OBJ-list storage: reset_display_and_obj_vram installs this pointer at gPrng+0x1bc; card-info entry saves it for restoration. |
| `0300585c` | `pack_scene_state` | Shared pack scene substructure at pack_ui_state+0xc: display step+4, signed frame counter+6, card selection+0x18 and descriptor selection+0x1a. |
| `03005f4a` | `pack_current_record_index` | Current descriptor index halfword at pack_ui_state+0x6fa. |
| `03005f4c` | `pack_descriptor_table_ptr` | Pointer field at pack_ui_state+0x6fc to4-byte pack descriptor records. |

### FUNC_RENAME

| 地址 | 原名 | 新名 | 入引用 |
|---|---|---|---|
| `080d6290` | `pack_ui_show_all_opened_done` | `show_pack_all_opened_dialog` | 0 direct + 1 odd refs |
| `080d6548` | `tick_pack_card_bldalpha_fade_in_with_spin` | `tick_pack_card_alpha_crossfade` | 0 direct + 1 odd refs |
| `080d6774` | `open_pack_next_card_with_scroll` | `init_pack_card_overview_return_scroll` | 2 direct + 0 odd refs |

6290真实创建13F7本地化完成对话框并写step8/return1; 6548执行互补BLDALPHA与BG优先级切换, 无旋转且负counter才完成; 6774只初始化targetXY=(20,80)/8frames并清名字buffer, 不推进索引. D7014在callback return1后自增其写回的step, 所有PLATE明确描述callback自身写值.

### PLATE / 指令EOL (R5)

13PLATE完整ASCII重写, 每条<=500字符. 6条必要指令EOL订正旧函数名/CJK/旧flags说法; 9条已准确英文EOL保持. 100条word EOL+13PLATE+6instruction EOL共119comments. 完整扫描522Fn中所有旧source/target/Function名及FUN别名, 仅6290入口EOL与67A8 PLATE命中, 均覆盖. Registry实际AST为10REPLACE+3地址序APPEND, 1914->1917; 保留原顺序及nonFUN键.

## carve计划 / disasm计划

当前无新R4/R7/type/body操作. 已有 `[09e493e0,09e49438)` 88B表为21odd pointer+NULL DWORD, 全部结构/字节/21DEFAULT DATA保持. 仅09E49400/09E49410的fn+1表达式随两Fn改名投影. 其source primary实际None/symbols=[], 不制造PTR或setter. D6291/D6549仅自动DEFAULT派生名更新, 原ID/source/namespace/type保持; D6774没有odd符号变化.

## §5.1登记

当前新增0. F18未来段5raw/2574B仅完整观测保护, 本段不实施或提前分类. 前F17两块56B保持旧§5.1和现场四字段不变.

## 消费者证据 (R6/R8)

- `asm/18_pack_card_info.s:5`起D5E84: 当前descriptor数量及packed entries, counter初始化和屏幕绘制. confidence high.
- 同文件97行起D5F38: signed counter、四帧stagger、X Q8 scale、AOB/bitmap/owned-count各阶段. 118个真实LDR逐槽PC见slots. confidence high.
- 同文件532行起D6290: logical13F7->master1086->六语言offset->overlay. 当前ROM英文raw为`Opened all packs.`; game_str_id_remap_table和六指针已重读. confidence high.
- 同文件879行起D6548: counter>0 alpha, counter<=0寄存器终值, counter<0才step19/return1. confidence high.
- 同文件1152行D6774与D67EA/D68DC两个调用: targetX20/Y80/duration8, 索引不变, B或左边界返回overview. sharedD4988完整入口证明三个参数分别为targetXY与duration. confidence high.
- 同文件1833行D6CC4: BLDCNT+4实际BLDY而非旧PLATE的BLDALPHA. card_list_on_select_to_info_page完整120B和E0B8A共享consumer及23实际owner PC已额外采集. confidence high.
- `asm/21_font_title_scene.s:7885` D F7674: OBJ-list buffer写gPrng+1BC, 02035FB0角色由真实共享消费者确定. confidence high.
- R8已实际view既有NEW/outline/card/AOB图, 当前ROM tile/palette逐SHA重核. NEW count0调用只更新palette, 不称发出badge OAM; reveal图像使用X缩放而非旋转. 证据`f18-seg1-r8-evidence-partial-v2.json`. confidence high.

## 自检与实施门槛

逐100word ROM4B一致; 全119after注释ASCII; 107primary地址和新名去重; Typed边2221拓扑保持, 31source primary/2target primary/2odd名字仅metadata投影. 预期static38717->38821,dynamic45744->45640,total84461, 104个新ID以distinct/disjoint实际映射验收, 不假设连续分配. 无ABI/body/native参数setter. 必须独立semantic PASS、完整POST模型、真实回滚、唯一保存、保存后新进程/Java、SourcePlan和32MiB全ROM逐字节门禁全部通过后才可提交.

## 求助

none.

## Executor Report: F18-Seg-1

- EQ=44 REF_ADD=7 REF_PRESERVE=49; USER=104; FUNC_RENAME=3; PLATE=13; EOL=106.
- carve=0 disasm=0 section5.1=0; 新GNU=12(8numeric+4RAM), 11numeric复用.
- 正式原语: `output/refine-run-20261128-f18/f18-seg1-semantic-primitives-v1.json`.
