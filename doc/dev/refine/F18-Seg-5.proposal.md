# Refine Proposal: F18-Seg-5 [0x080d9a00..0x080da924)

日期: 2026-11-28. 第一版, 等待独立语义审查. Root独占全部实施与Git.

## 段测绘

- 3876B, 11 Function, 81 word, 81 DEFAULT源码定义, raw0.
- 3832B带地址单元与44B对齐字节全部与ROM一致. 83 literal LDR, 122 BL, 27 direct callee完整可读.
- 124直接分支, 94普通LAB和74高寄存器编码均保持.
- 唯一初态采用已接受Seg4保存后Java5实际三树. Root复核source315/物理DB15后封闭BEFORE, 新增查询0, 不拼造DTO.

| 入口 | 当前名称 | body字节 |
|---|---|---|
| 0x080d9a00 | render_pack_card_detail_full_screen | 194 |
| 0x080d9ae8 | tick_pack_list_scroll_fadein | 258 |
| 0x080d9c10 | init_pack_slot_scroll_to_center | 36 |
| 0x080d9c38 | tick_pack_list_navigation | 872 |
| 0x080d9ffc | layout_pack_slots_scroll_collapsed | 388 |
| 0x080da198 | advance_pack_entry_with_slot_highlight | 58 |
| 0x080da1d8 | layout_pack_slots_scroll_fanned | 414 |
| 0x080da388 | tick_pack_list_scroll_interp | 120 |
| 0x080da410 | tick_pack_list_banner_tiles | 86 |
| 0x080da46c | layout_pack_slots_scroll_centered | 526 |
| 0x080da6b8 | layout_pack_slots_scroll_out | 556 |

## 数据块分类 (Rule 2/3)

本段没有ROM_INCBIN或.byte块, 无新R4/carve/type/body/§5.1动作. 全11入口偶地址值全ROM命中0. 10个odd值各唯一命中Seg4已结构化21回调表; D9C11没有ROM引用或动态符号身份, 不创建odd标签.

| 既有范围 | 分类/证据 | 计划 |
|---|---|---|
| [0x09e494a8,0x09e4951c), 116B | 21fn+1与NULL DWORD及相邻半字/对齐/计时数据已结构化 | 原值/type/refs全保. 8个批准改名回调的既有.word表达式传播并保留+1, 不重复carve |

## 符号化计划 (R1/R2/R3)

41 EQ + 1 REF_ADD + 39 REF_PRESERVE. 81个DEFAULT源逐一换为小写语义USER名. 8个既有USER目标保留ID/name/namespace. 23个DEFAULT DATA与16个USER DATA的type/source/operand/primary均保持. 唯0x080d9ac8补到既有pack_dp_balance_bg_map的DATA引用.

### EQ_SLOTS

| 值 | 常量 | 定义策略 | 槽数 |
|---|---|---|---|
| 0x0000ffe0 | PACK_LIST_OFFSCREEN_LEFT_X_U16 | 新建 constants/card_info.inc | 2 |
| 0x00000724 | PACK_SCENE_FLAGS_OFF | 复用 constants/card_info.inc | 22 |
| 0x00001010 | BLEND_ALPHA_BOTH_FULL | 复用 constants/gba_mem.inc | 3 |
| 0x00001748 | PACK_OPENING_BLEND_CONTROL | 复用 constants/card_info.inc | 3 |
| 0x00003f3f | PACK_ALL_LAYER_BLEND_CONTROL | 复用 constants/card_info.inc | 2 |
| 0x0000fffc | BG_CONTROL_PRIORITY_CLEAR_U16_MASK | 复用 constants/gba_mem.inc | 6 |
| 0x0000ffff | PACK_LIST_TEXT_CLEAR_SENTINEL | 复用 constants/card_info.inc | 3 |

PACK_LIST_OFFSCREEN_LEFT_X_U16=0x0000ffe0表示u16 X=-32. DA078经DA040/DA060写离场记录targetX, DA248经DA220/DA24C写入场记录startX. 后续有符号插值写currentX并进入OAM. 当前6792个.equ/.set全求值后没有同域既有定义. 复用的六个常量按BG优先级/BLDCNT/BLDALPHA/scene flags/clear sentinel实际域选择, 完整同值候选和文件行见常量证据.

### REF_SLOTS / RENAME_SLOTS

逐81槽的地址、ROM值、完整before、83个literal消费者、新槽名及ASCII EOL见F18-Seg-5.slots.md和机器原语. 不改变dtype, 不制造PTR源标签, 不新增全局USER target.

### FUNC_RENAME

| 地址 | 旧名 | 新名 | 证据结论 |
|---|---|---|---|
| 0x080d9a00 | render_pack_card_detail_full_screen | init_pack_list_detail_display | Initializes BG/text/list detail display; no full-screen card detail rendering. |
| 0x080d9ae8 | tick_pack_list_scroll_fadein | tick_pack_list_entry_fade_in | Alpha entry fade; no per-slot scrolling interpolation. |
| 0x080d9c10 | init_pack_slot_scroll_to_center | init_pack_list_control_row_focus | Targets the control row at X120,Y152 rather than a centered pack slot. |
| 0x080d9ffc | layout_pack_slots_scroll_collapsed | tick_pack_list_page_slide_out | Slides the departing page offscreen rather than a collapsed arrangement. |
| 0x080da198 | advance_pack_entry_with_slot_highlight | init_next_pack_list_visible_entry | Initializes the next visible entry; no highlighted-slot rendering. |
| 0x080da1d8 | layout_pack_slots_scroll_fanned | tick_pack_list_page_slide_in | Incoming page slide from an offscreen X rather than a fanned layout. |
| 0x080da410 | tick_pack_list_banner_tiles | refresh_pack_list_selection_display | One-shot selection display refresh rather than a repeating banner-tile tick. |
| 0x080da46c | layout_pack_slots_scroll_centered | tick_pack_list_selected_pack_focus | Selected-pack focus with other slots leaving; no centered page layout. |
| 0x080da6b8 | layout_pack_slots_scroll_out | tick_pack_list_exit_collapse | Staggered list exit collapse and blend rather than static out-layout. |

9个Function保持原USER ID/ABI/body. 8个既有DEFAULT odd名自动更新且保原ID/type/namespace/refs; D9C11不创建. 9个Function namespace静态/动态descendants均0. 81源名和9新Fn名在39149全局static行中零碰撞.

### PLATE (R5)

11 owned和3必要external共14PLATE. 532个完整Function的PLATE/EOL没有额外九旧名/FUN命中. 全after ASCII且<=500字符.

外部DBA64订正为EWRAM当前DP余额和caller-supplied destination; DBB80订正为2x9 tile-map半字/64B row stride; DC82C订正为localized pack name与packed width30,height16. 三者Function名/ABI/body/R2均不改.

D9AE8 priority条件使用scene+6的clamped fade counter>1, 其它为1, 不使用entry数. 对应PLATE/registry/本文档同步采用唯一修正后的parts2. 14条全文与DOC_ONLY签名见F18-Seg-5.plates.md.

## carve / disasm / 新增 constants / 全局

- 新carve0, disasm0, type0, 全局USER target0.
- 新GNU数值常量1, 复用6; 仅card_info.inc增加PACK_LIST_OFFSCREEN_LEFT_X_U16.
- 新source USER81, 81 DEFAULT替换. 非连续新ID由Root实际getter核验, 不预测.

## §5.1 登记

新增0. 后续段5raw/2574B本段只保护, 不分类. 历史F17条目保持.

## 消费者证据 (R6/R8)

- asm/18_pack_card_info.s:7726 起完整11body与ROM一致. 每槽file:line和83个LDR PC在inventory/slots中列明. confidence=high.
- DBA64: asm18:12107..12118, 读取EWRAM02006c38/钳制99,999,999/9x2 line buffer; D9A10传入BG06000000. deduct_money_clamped完整body交叉验证当前DP余额域. confidence=high.
- DBB80: asm18:12245..12266, BB94半字写/BB9C九列/BBA0加46B, 两行stride64. confidence=high.
- DC82C: asm18:14045..14070, packID到localized pointer; DC85E载0010001e; DD556/DD558/DD55A存width30/height16. confidence=high.
- logical138F remap/master1073六语言原始文本均445000即DP加NUL. 已用NEW/箭头/BG资源hash重核并沿用已复核图像, 没有新运行时截图声明. confidence=high.
- dispatcher080dae44在回调返回非零后递增当前step. 本段PLATE的step数是回调实际写入值, 与下一次分发索引分开. confidence=high.

## 保护范围与后续SourcePlan

BEFORE: 532Fn/2708word/25472Main slots/25526allstates/440target, Props55477/3213nullable, Tiny42120/2273edges/21659incoming. 全nullable仍None, prior17四字段与已完成Seg1..4严格保护. 新DATA仅1, 不增typed edge.

registry实际11 REPLACE+3 APPEND, 1983->1986; 原1983行顺序/未批准字段/3nonFUN keys保留, append按完整entry升序. 待语义PASS后SourcePlan独核425实际pins前缀、旧CAMP两槽机械恢复、现有116B及全部manual原值. rom.s只有批准8个既有表达式的名字传播, 不能把new-carve0解释为整文件不变.

## 求助

none. 本阶段不执行模型/Ghidra/源码落地/构建/Git.
