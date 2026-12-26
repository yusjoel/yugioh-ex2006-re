# Refine Proposal: F22-Seg-5b 跨模块 RAM 命名补录

处理 `R5-F22-CROSS-MODULE-GLOBALS` 的四个 RAM 对象。F22 为语义证据起点，实际池字位于 F01、F20、F21、F22 和 F23。F22-Seg-5 的原段边界和 §5.1 沿用既有记录。本补录单独核对 F01 的 `[0x080292a4,0x080292ac)` 两个误定型字。

## 全量测绘与命名

| RAM 地址 | 现行名 | 建议统一名 | 经代码确认的对象 |
|---|---|---|---|
| `02001138` | `run_campaign_card_select_handler_10_proto_row`、`gCardListDisplayBuf` | `gCurrentDeckRecord` | 当前 0x118 B 卡组记录，包含名称、语言、三个组的计数和卡号列表。 |
| `02001250` | `gCampaignSpriteCtxBase` | `gDeckRecipeRecords` | 紧随当前记录的配方数组，每条 0x118 B。配方索引 0..59 的末端为 `020053f0`。 |
| `03000288` | `IWRAM_OBJ_SCRATCH_BUF` | `gLinkDeckRecord` | 0x118 B 链路卡组记录，F22 的双向卡表转换和 F01 的链路传送共用。 |
| `0202a2c0` | `gMenuTextTileBuffer` | `gSharedMenuWorkBuffer` | F20 传给字体上下文，同址在 F22/F23 作为禁限卡表流程的 0x204 B 工作块。 |

在用户原 ROM 中对四个小端 u32 值作任意源字节位置的穷举，以独立读取每条 Thumb LDR 的 `((PC+4)&~3)+imm8*4` 复算槽地址。下表覆盖全部 30 个命中，每组括号内为实际读取指令。F01 两个误定型 u32 也由这一批 LDR 证据确认。

| 目标 | 模块 | 原址槽 `槽(消费者)` |
|---|---|---|
| `02001138` | F01 | `0801e980(0801e976)`，`0802829c(08028282)`，`080292a8(0802925e)` |
| `02001138` | F21 | `080f4544(080f449c)`，`080faeb8(080faea8)`，`080fbc5c(080fbb6e)` |
| `02001138` | F22 | `081020d8(0810203a)`，`08102120(08102104)`，`08102308(0810226e)`，`08102368(08102340)`，`081027b0(0810278e)`，`081030c0(081030a6)` |
| `02001250` | F01 | `080276c0(08027668)` |
| `02001250` | F21 | `080faea4(080fae9e)` |
| `02001250` | F22 | `0810225c(0810224a)`，`08102778(08102766)`，`08103018(08102fde)`，`08103094(08103082)`，`08104974(0810496c)` |
| `03000288` | F01 | `08027db4(08027d9e)`，`080292a4(0802925c)` |
| `03000288` | F22 | `081021a0(0810212c)`，`081021d8(081021be)` |
| `0202a2c0` | F20 | `080ebbc8(080ebb54)`，`080ec278(080ec21c)` |
| `0202a2c0` | F22 | `08104bf4(08104b6e)`，`081074a4(0810748e)`，`08107600(081075ae)` |
| `0202a2c0` | F23 | `081089c8(0810899e)`，`08108a1c(081089da)` |

## 消费者证据 (R6)

1. `02001138` 当前记录。F22 `asm/22_cardlist_scene.s:8926-9037` 从该址复制 0x118 B 到 `gCardListState+0x6c`，并从 `+0x184` 构建后写回。其余四处取记录用于指定种类载入、恢复、限卡检查和重建，见同文件 `9201-9332,9903-9934,11178-11201`。F21 `asm/21_font_title_scene.s:468-484,14915-14945,16620-16747` 依次为初始化前两条相邻记录、按链路答复索引 `0xffff` 写当前记录，以及构建初始牌组。F01 `asm/01_vija_scene_text.s:23814-23838` 在 `08028282` 取当前记录，复制 0x118 B 到发送缓冲的第 6 字节，提交总长 0x11e B。以上读取和写回方向均为 high。
2. `02001250` 配方数组。F01 `asm/01_vija_scene_text.s:22119-22131` 中 `((i*9)*4-i)*8` 即 `i*0x118`，`08027668` 取此基址后传记录作为 `0801e850` 的 `r1`。F21 `asm/21_font_title_scene.s:14915-14945` 将答复中索引 0..59 对应的 0x118 B 写到此数组。F22 `asm/22_cardlist_scene.s:9192-9210,9894-9915,11067-11113,11169-11187,14599-14604` 用于载入、限卡检查、写回/置配方有效位、再次载入及读取名称。`02001250+60*0x118=020053f0` 对上配方有效位图，`02001138+0x118=02001250` 对上当前记录的排布。`gStarterDeckSavedRow=02001368` 为既有首发副本目的地，也处在数组范围内，保留该相对位置的独立语义名。置信度 high。
3. `03000288` 链路记录。F01 `asm/01_vija_scene_text.s:23119-23135` 中 `08027d9e` 取它为 `r1`，`08027da4` 将 0x118 B 从该址复制到含 2 B 头的 SIO 缓冲，然后提交 0x11a B。`0802925c-08029266` 从当前记录复制 0x118 B 到该址，随后 `0802926e` 初始化链路。`080293f2` 从 `080294a0` 取 `03000040`，`0802942a-08029430` 以 `r5+(0x92<<2)=03000288` 作为 `0801e850` 的记录参数。F22 `asm/22_cardlist_scene.s:9039-9131` 从同址取记录并写回新构建的记录。`copy_bytes_by_halfword` 由 `asm/21_font_title_scene.s:1755-1776` 亲证 `r0=dst, r1=src, r2=bytes`。置信度 high。
4. `0202a2c0` 共享区。F20 `asm/20_anim_jp_tileblit.s:5537-5540,6405-6408` 的两个初始化器交给 `store_ewram_ctx_ptr_and_clear_mode_flags`。其 `080f42a2` 将该值写到 `gFontJpCtx+0`（`asm/21_font_title_scene.s:199-210`）。F22 `asm/22_cardlist_scene.s:14828-14835,20362-20377,20507-20516` 从该址复制 0x204 B 禁限卡表块，并两次解析所选块的名称。F23 `asm/23_sound_cardlist_libc.s:2243-2249,2278-2287` 清 0x204 B、把该址传菜单帧函数，随后将字体指针安装到另一缓冲。0x204 是这一工作块的大小，字体用途按已证的上下文安装表述。置信度 high。

### F01 记录读写方向和 plate

`asm/01_vija_scene_text.s:3907-4058` 中 `0801e85e` 将传入 `r1` 保存在 `r6`。目的地址为 `0x0201e2b4 + r0*0x108`，`0801e876-0801e87a` 清其三个 count word。记录本身的计数从 `[r6+0x18..0x1a]` 读取。三个组从 `[r6+0x1c]`、`[r6+0xbc]`、`[r6+0xda]` 取卡号，对照 `card_stats_table` 写目的槽半字并推进计数。相应循环另有 `gCardIdCache` 写入。固定当前记录的 wrapper 在 `0801e976` 取址后于 `0801e978` 调用核心。wrapper 的静态直接来点是 `0801fa90/08020ab8/080234ba/080275d6/08027626`，核心的直接来点为 `0801e978/0802766e/0802806e/08029430`。

- `0801e850` `Build the card FS lists for slot r0 from the deck record in r1. Read three counts at record offsets 0x18 through 0x1a and halfword card IDs at 0x1c, 0xbc and 0xda. Clear the destination slot counts, look up card statistics, and write the resulting entries and counts to gCardFsDataBlock plus r0 times 0x108. Some list paths also store card IDs in gCardIdCache.`
- `0801e974` `Build the card FS lists for slot r0 using gCurrentDeckRecord as the input record. Forward r0 to fill_card_fs_display_entries and supply the fixed record address in r1.`
- `0801e980` EOL `Input deck record for the fixed-source wrapper.`
- `0802829c` EOL `Current 0x118-byte deck record copied into the link reply payload.`
- `080276c0` EOL `Deck recipe array. The caller adds the selected record index times 0x118.`
- `08027db4` EOL `Source of the 0x118-byte deck record copied into the link payload.`

两处现名仍指向填充 card FS 的功能。仅订正读写方向、实参及旧描述，名称、函数体、直接调用及命名 CSV 沿用现有记录。其余含旧 RAM 名的现行 Ghidra plate、EOL 与 GAS 说明用确定的名字映射同步，并更新 `RenameFromCSV.py` 实际读取的既有 `doc/dev/eval/<addr>.plate.txt`。现有匹配的 15 份主 plate 为 `080ebb38/080ec200/080fbb60/08102034/081020e0/08102124/081021ac/081021dc/0810230c/081026f4/08102fc4/08103020/08107198/0810899c/081089d8`。`0801e850/0801e974` 当前无该文件，新正文由本提案、Ghidra 和生成的 GAS 留痕。历史 proposal、review 和旧版正文可经 Git 追溯。

## F01 两个误定型池字 (R2/R3/R4)

| 原址字 | 原 ROM u32 / 小端字节 | 实际取值指令 | 计划 |
|---|---|---|---|
| `[080292a4,080292a8)` | `03000288` / `88 02 00 03` | `0802925c`，`0x4c11`，`align4(08029260)+0x11*4=080292a4` | `.word gLinkDeckRecord`，槽 `lit_link_deck_record_080292a4`。 |
| `[080292a8,080292ac)` | `02001138` / `38 11 00 02` | `0802925e`，`0x4912`，`align4(08029262)+0x12*4=080292a8` | `.word gCurrentDeckRecord`，槽 `lit_current_deck_record_080292a8`。 |

这里的 `align4` 表示向下按字对齐。两条 `ldr` 分别装入 `r4` 和 `r1`，`08029264` 将 `r4` 移到目的参数 `r0`，`08029266` 调用 0x118 B 复制。原 F01 导出把两条池词表示为 `lsls/lsls` 和 `asrs/lsls`（`asm/01_vija_scene_text.s:25720-25725,25753-25767`）。此前 `08029292` 经 `0802b3e6 → 08029bb2 → 0802b46e` 进入共用尾部，`0802b46e-0802b47c` 确认恢复父帧并 `bx r1`。取值与尾部证据均指向池数据。相邻两个原 u32 为 `080292a0=02023360`、`080292ac=0201eb00`，分别受 `0802924e` 与 `0802926a` 读取。两处相邻槽和 `080292b4` 下一 case 原样保留。

`ref_scan.py scan --block 0x080292a4:0x8` 返回 `ZERO`，其检查项为绝对 raw/odd 词和分支入点。全 ROM 任意源字节也无指向这 8 B 的绝对指针。`0802925c/0802925e` 两条 PC 相对 LDR 是可复算的正数据入边，源码 `LAB_080292a4/a8` 各由其消费，因此两词作原位数据定型。范围只到 `080292ac`，原始块、§5.1、carve 和新增函数均为空。

EOL `080292a4` 为 `Link deck record destination for the 0x118-byte copy.`，`080292a8` 为 `Current deck record source for the 0x118-byte copy.`。工程只读基线显示四处为 2 B Thumb 指令，属于 `campaign_scene_handler_08029170`（ID 19836）的末体区间 `[08029238,080292b4)`。两槽首址当前只有动态 `LAB_` 主名，各恰有一条实际 `DEFAULT READ` operand 1 主入边。内部地址 `080292a6/080292aa` 无符号或入边，四原代码单元均无外出引用或注释。计划只移除这 8 B 在原函数体中的覆盖，末体区间相应分为 `[08029238,080292a4)` 和 `[080292ac,080292b4)`。本区立为两个 u32，以 USER 槽符号和 DATA 边接通对应 RAM 主名。两条实际 READ 边逐属性保留或恢复，邻区和另外八个既有体区间逐项保持。

## 同址别名、相对偏移和源码钉住

`constants/ewram.inc` 对 `02001138` 收敛到一个 `gCurrentDeckRecord`，同址旧 GAS 别名由源引用统一改写。配方、链路和菜单 RAM 的 `.equ` 订正原名并保留原值。`constants/card_list.inc` 的 `CARD_LIST_FIELD0_SAVE_FROM_DECK_BUF`、`DECK_RECIPE_VALID_BITS_FROM_RECIPES` 和 `DECK_RECIPE_TABLE_OFFSET` 的说明统一基址。已定用途的偏移和相交对象继续按各自地址表达，例如 `02001138+0x5afc=02006c34`、`02001250+0x41a0=020053f0`。`asm/rom.s:3992` 仅同步菜单工作块说明。

| F01 同对象间接用址 | 槽与读取位置 | 原 u32 | 等值 GNU 表达式 |
|---|---|---|---|
| 当前记录基址，`EWRAM_BASE` 加偏移传显示参数 | `08020444(080203c0)`、`08022fbc(08022eea)`、`08026d68(08026ce0)` | `0x1138` | `CURRENT_DECK_RECORD_OFFSET` |
| 当前记录 +0x17 字节，显示用语言字段 | `0801f5cc(0801f4fa)`、`08020440(080203b6)`、`08022fb8(08022ee2)`、`08026d64(08026cd6)` | `0x114f` | `CURRENT_DECK_RECORD_NAME_LANG_OFFSET` |
| 配方基址，显示或链路发送用 `EWRAM_BASE+0x118*i+offset` | `08020514(080204c4)`、`08024c78(08024bae)`、`08026e50(08026de8)`、`08028260(0802823c)` | `0x1250` | `DECK_RECIPE_TABLE_OFFSET` |
| 配方 +0x17 字节，名称显示或选字体 | `08020510(080204b0)`、`08024c7c(08024bb8)`、`08026e4c(08026dd4)` | `0x1267` | `DECK_RECIPE_NAME_LANG_OFFSET` |

当前记录已有 `CAMPAIGN_DUELIST_NAME_ROW_A`（语言字节）和 `CAMPAIGN_DUELIST_NAME_ROW_B`（首址）两个相对偏移。原 `constants/duel_field.inc:63-64` 的两定义按 `gCurrentDeckRecord-EWRAM_BASE+0x17` 和 `gCurrentDeckRecord-EWRAM_BASE` 的等值关系订正为上述常量。`constants/ewram.inc:272-273` 的旧 `GSETTINGS_TEXT_FIELD_A/B_OFF` 所有五个现行代码操作数均加 EWRAM 基址与配方索引，统一复用已有两个配方字段常量。F22 既有同义偏移池 `0810495c/08104a24/08104a28/081064a8/081064b0` 沿用原 equate。其他同数的卡号词和独立命名对象维持各自用途。Ghidra 旧 EQ 按这两组实际操作数逐点核对和替换。

原生只读 EQ 盘点确认 `08026d64/08026d68` 各只有对应的旧 `CAMPAIGN_DUELIST_NAME_ROW_A/B` operand 0 绑定。原 `GSETTINGS_TEXT_FIELD_A_OFF` 只绑定 `08024c78/08026e50/08028260`，原 `_B_OFF` 只绑定 `08024c7c/08026e4c`。这些旧绑定按上表各自替换，同值卡号 `MONSTER_EYE_CID`、`THUNDER_DRAGON_CID` 和 F22 已有正确的 `DECK_RECIPE_*` 绑定原样复核。IWRAM 旧 `IWRAM_OBJ_SCRATCH_BUF` 的三个原生 EQ 分别在 `08027db4/081021a0/081021d8` operand 0，三池均为 `/undefined4`、无原生 DATA 出边。逐地址把这些 EQ 同步为 `gLinkDeckRecord`，保留槽类型和既有引用。`0801e980` 另有独立 EQ `gCardListDisplayBuf`，`080276c0` 有独立 EQ `gCampaignSpriteCtxBase`，两个池均无原生出边，从各自 EQ 绑定处同步为对应的新名。后一个同名旧 EQ 和 RAM USER 主符号是两个实际记录，各按自己的类型改名。`080ebbc8` 现为 `/undefined *`，原 `DEFAULT DATA` 出边保存。四 RAM 的 GAS pin 与 EQ 词和数据词统一处理，对原生无 EQ 的相对值显式给等值 pin。

## 原生前态与验收边界

正式工程只读结果与工作副本一致，四根均无已定义 RAM 数据。三个持久主名原址改名并保存 ID。`gCardListDisplayBuf` 是 GNU 同址显示名，无同名原生别名。`03000288` 的动态标签由新 USER 主名承接。原有所有 RAM DATA/PARAM 边逐项保存，新增两条边仅出自 `080292a4/a8`。槽宽、当前活动注释及特定原生 EQ 绑定按已列的操作数范围逐项保全或订正。

| RAM 根 | 现行主符号及 ID | 既有原生入边 |
|---|---|---|
| `02001138` | `run_campaign_card_select_handler_10_proto_row`，USER 19816 | 10 USER DATA，13 ANALYSIS PARAM |
| `02001250` | `gCampaignSpriteCtxBase`，USER 45949 | 6 USER DATA，3 ANALYSIS PARAM |
| `03000288` | `DAT_03000288`，动态 DEFAULT | 3 ANALYSIS PARAM |
| `0202a2c0` | `gMenuTextTileBuffer`，USER 44334 | 6 USER DATA，1 DEFAULT DATA，5 ANALYSIS PARAM |

对 28 个原有 u32 保留槽、读指令、值和现有引用属性。已有槽标签含退役别名且用于显示名时按原址随对应名更新，真实局部上下文名称继续保留，例如两个 F20 字体缓冲池标签。两新定型池设置四字节宽度，验收以段外相邻旧对象等址等值与 ref 保护，以及这两个 u32 在导出中精确回读为准。Ghidra 生成的文本需逐地址和既有 GAS pin 合并，临时导出、脚本与盘点均放在本段 output。构建后对原 ROM 的全部 `33,554,432` B 执行比较并校验指定 SHA1，一并核对 30 个原值、相对值、原生元数据和新等值表达式。无新增原始块或函数命名项。
