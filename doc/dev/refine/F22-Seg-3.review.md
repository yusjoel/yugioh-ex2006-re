# F22-Seg-3 独立评审

基线 `0a202d21`。评审对象：[提案](F22-Seg-3.proposal.md)（SHA256 `648a9a1e341f1732634eaf0e494e9ab45d0ac8ae8c10306f92deb3459bbd63d1`），`output/ghidra-runs/F22-Seg-3/plan.json`（SHA256 `a9aaddeefcd5c6e41ff7edfa3cbd96b517ddaedbbac2fab11a5b59e1a4e270be`），`carve.py`。提案非空，不含 `[降级]/[跳过]/[待补全]`，P0 通过。核对依据：`roms/2343.gba`、`native-before.json`（109 个数据项、8 个函数）、`all-equates.json`（3,261 项）、`check.log`（`[PASS] check slots=109 labels=9 renames=3 plates=8 Program_writes=0`，注释待替换 0 处）、`asm/22_cardlist_scene.s:4970..6826` 段内源码。段范围 `[08100238,08101068)`，3,632 B。

## 核验（C1–C13）

|项|结果|独立核验记录|
|---|---|---|
|C1 地址顺序|✅|`22_cardlist_scene.md:43` 路线图第 3 段为 `0x08100238..0x08101068`，与提案一致；起点即 Seg-2 终点，终点 `08101068` 是 `load_card_full_frame_tiles_and_palettes` 入口（Seg-4 起点）。段内 8 个函数入口与原生库存一一对应。|
|C2 原始块归属|✅|段内源码 `ROM_INCBIN`/`.byte` 为 0（grep 复核）。段外被读的 6 块 ROM 数据全部在 carve.py 中处理（见下文“段外数据切分”）。|
|C3 全 ROM 引用|✅|本段不新增 §5.1。`render_card_name_gfx_type_text`（08100ab0）0 入边复核：全 ROM 4 字节对齐 word 中 `08100ab0`/`08100ab1` 均 0 次；对 `0x08000000..0x09000000` 逐半字解码 BL，无一条以它为目标；原生 `incoming=[]`。`ref_scan.py scan --block 0x08100ab0:0xc0` 报 NEEDS_REVIEW 6 条，但命中值全部落在函数体中段（`08100af2..08100b2c`），来源位于 asm-gap/data-region，没有一条指向入口，不构成入口引用。该函数作为已解码代码保留，不进 §5.1，plate 写明无引用，处理正确。|
|C4 字值|✅|按 plan.json 逐个读 109 个池槽的 ROM 小端 4 字节，全部与 `value` 相符；段内 `.word` 共 109 个（`08100234` 属 Seg-2，不计），与 slots 集合完全相同，无跳表项。EQ 槽的常量值（新建 17 个、复用 6 个）与 ROM 值逐个一致；REF 槽目标地址与 `existing`/`target_labels` 逐个一致。|
|C5 常量复用|✅|6 个复用名在 Ghidra equate 中真实存在且同值（`GSETTINGS_OFFSET` 333 处、`CARD_LIST_DECK_COUNT_OFFSET`、`CARD_LIST_COUNT_SLOT5_OFFSET`、`PACK_TEXT_OUTLINE_PARAM` 0x8108、`PACK_TEXT_FOREGROUND_PARAM` 0x107、`CARD_STAT_VALUE_MISSING` 0xffff）。17 个新常量名在 Ghidra equate 与 `constants/*.inc` 中均不存在；同值检索只命中 0x202（`GPRNG_STEP_IDX_OFF`/`LP_DELTA_PREFIX_TILE_MODE0`/`SURVIVAL_OBJ_ATTR2_TILE202_PAL0`）与 0x6c2（`PACK_CARD_OUTLINE_FRAME_TOTAL_OFF`），均属其他模块/语义，新建理由成立。0xffffa000/0xffff9000/0xa000/0x9000 无同值常量。|
|C6 命名|✅|109 个槽名全部符合 `lit_<语义>_<低 4 位>`、`^[a-z][a-z0-9_]+$`，后缀与槽地址一致，无重复。9 个目标标签、3 个新函数名、17 个新常量名在 `asm/*.s`、`asm/*.inc`、`constants/*.inc`、`include/*.inc` 中整词检索均为 0。新函数名为 verb_object 形式。|
|C7 引用接通|✅|14 个 `existing` 在 `native-before.json` targets 中均为 `USER_DEFINED` 且地址相符。9 个 `target_labels` 现为 `DAT_/DWORD_` 自动名或无名，由 plan 建 USER 标签，并由 carve.py 在 `rom.s` 中定义同名标签（地址经链接核对，见下文）。16 个 VRAM 槽的 pins 值与 ROM 一致，指向的 `bg_character_block2_base`（`gba_mem.inc:189`）、`BG_SCREENBLOCK_28_BASE`（`:122`）、`OBJ_TILE_VRAM_BASE`（`:13`）、`OBJ_TILE_VRAM_BASE_PAGE2`（`:20`）均已定义。无 RAM 新全局。|
|C8 现名随动|✅|8 份 plate 与 109 条 EOL 不含 `FUN_/DAT_/PTR_/LAB_` 与 3 个旧名；check.log 报全库注释待替换 0 处。Seg-2 `080fffc4` plate 中 "visible slots and entry row" 为描述性文字，提案已登记建议后续订正，不阻塞。|
|C9 ASCII|✅|8 份 plate 与 109 条 EOL 全部为 ASCII（脚本逐字符检查）。carve.py 写入 `rom.s` 的中文注释属源码注释，不进 Ghidra。|
|C10 表与指针|✅|本段无函数指针/跳表，无 `+1` 需求。carve 结构化字节由 ROM 生成，见下文。|
|C11 函数语义|✅|3 个改名与代码一致：`08100238` 按 `+2/+4` 掩码重绘 4 行（复数、redraw 准确）；`08100ab0` 只画本地化名与编码名，无图形/类型；`08100b70` 把文字区间映射进屏幕块 28 tilemap。5 个保留名与行为一致。|
|C12 证据|❌|游戏串、表结构、掩码、环形槽等结论均经代码与 ROM 证实（见下文）。但 `08100238` 的 plate 中 "Mode 3 and spells or traps ... stop there" 与代码不符；槽 `081007c4` 的 EOL 与实际显示结果不符。见修改项 1、2。|
|C13 残留|✅|段内自动名定义 `DAT_`×97、`PTR_`×12，共 109 个，与 slots 一一对应；原生 109 个数据项与 slots 集合相同（plan.py:157 亦断言）。|

### 逐函数核对（源码 `asm/22_cardlist_scene.s`）

- `08100238` 网格路径（`+0x16` bit0）：`+2` 位 i 清 `card_list_text_tile_ranges[i]`（`0810027c..0810028a`）；`+4` 位清 y、y+2 整行（各 0x40 B，`081002a4..081002c6`），k=0..9、列偏移 3k，下标 `(top+i)*10+k < view+0x78`；`player_card_inventory_base` byte1 bits1:0=m≤2 时写 `0x228+2m`、`0x229+2m`（`0x8a<<2`=0x228），模式 0 且 byte1 bit4 写第三格 0xb227；模式 0、区段 0、副本数 >1 时在 y+2 写 `0x210+copies`（`0x84<<2`）。与 plate 相符。
- `08100238` 列表路径：s=(top+i) mod 4（`08100400..0810040e`）；`+2` 位且 i<count：语言位、`setup_line_buf_pos_and_font(0x15,2)`、`dispatch_render_card_name_with_flags`、清区间 s 并 `commit_font_tiles_to_vram`；图标：race 0x15→`resolve(6,7)`+`resolve(7,0x15)`；race 0x16/0x17→属性行 8/9 + `resolve(8, field 9)`，field 9 为 0 时以源 0 调 `tile_2d_row_copy`，该函数 null 源即清零（`asm/21:7036` plate、`080f74e2`），plate 中 "clear the block" 成立。`+4` 位：x-3 写 `0x224+m`（`0x89<<2`），模式 0 写 0xb22e/0xb22f 于 x-2/x-1；非模式 3 时 y+2 写 0xa221/计数/0xa222/计数/0xa223/计数，x+20 起 5 格 pip（`read_card_list_type_hi_nibble` = 持有半字低字节 >>4，`asm/22:10162`）。
  - **不符点**：`08100730 beq LAB_081007e6` 在模式 3 时跳到 `081007e6`，那里正是种族判断（`mov r6,r8; cmp r6,#0x17`），且 r9=(row+2)*32+col 已在 `08100722` 设好。因此模式 3 只跳过计数与 pip，非魔陷卡仍画等级、ATK、DEF。plate 写 "Mode 3 and spells or traps ... stop there" 是错的（修改项 1）。
  - 统计：x+7 0xa21f、x+8 等级数字、x+10 0xa21d（`subs r6,#2`）；ATK 原值 bit15（`08100828..08100830`，读的是 `sp+0x10` 原始字段 3）→清 x+11..13、x+14 写 0xa20f；否则 4 位数字前导零写 0xa000。DEF 同理（x+15 0xa21e、x+16..19，`081008c0..08100942`）。收尾清 `+2/+4`、返回 1（`0810094e..08100956`）。
- `08100968`：`gCardListState+0x16` bit1 作 r1 调 `render_card_name_label`。正确。
- `08100980`：r1≠0 且语言=0 用编码名，否则本地化名；≤26 strcpy，否则拷 26 B + NUL；置 bit1，(1,2) 两种样式；超长时置 bit0、取 `font_jp_base_table[3]`，在 X 157(0x9d)/162(0xa2)、Y 3 画 "." 两遍，再清 bit0、按 bit1 重载字库。正确。
- `08100ab0`：本地化名 ≤30 B，清 bit1（`~2`），(3,6) 样式 8、(2,6) 样式 0xe；编码名 (1,1) 样式 8、(0,1) 样式 7。正确。
- `08100b70`：bit4 先清 0x800 B；n=0..5，网格视图跳过 n≤3；n≤3 用环形槽，否则区间 n；模式 0/1+bit5/2/3 选表，模式 1 无 bit5 落到 mode3 表（`08100c12 beq LAB_08100c2c`）；两行 count/2 个 `(first + j*count/2 + k) | 0x9000`；清 `+0`。正确。
- `08100cc4`：列表视图、行 r<count，`write_oam_entry_priority_aware(X|Y<<16, 0x40, 2s|0xc00 / (2s+8)|0xc00, 0)`，X=(col+0x17)*8 / (col+0x15)*8，Y=row*8。正确。
- `08100d70`：模式 1；d=[+0x1a16]-[+0x1a1e]；bit0=语言≠0、清 bit1；`setup(0x19,2)`；d=0→0x6c1，d<0→0x6c2，d>0→0x6c3，日文用 `_neg` 格式化；X=0x60-strlen*5/2+2（日文 +3），下限 1；(X-1/X+1,1,8)、(X,1,0xe)；区间 5 清零并提交。正确。
- `08100f38`：模式 3；bit1 置位；串 `0xd9<<3`=0x6c8+区段；X=0x60-strlen*3 下限 1；(X±1,0,0x108)、(X,0,0x100|colors[section]&0xff)。正确。
- 游戏串独立解码：从 ROM 0x240 取计数、0x250 二分表查行，经 `0x08000f40` 指针表（行*6+1）+ `0x09db9c10` 读英文：0x6c1→行 792 "Can exchange cards w/your Side Deck."、0x6c2→793 "Move %s cards to your Deck."、0x6c3→794 "Move %s cards to your Side Deck."、0x6c8..0x6cb→799..802 "All Forbidden/Limited Cards"/"Forbidden Cards"/"Limited Cards"/"Semi-Limited Cards"。与提案一致。
- `card_stats_table` 字段：`081004c4..081004dc` 读 7/6/9，`081006c0..08100704` 读 6/3/4/5，与提案 §三 一致。

### 段外数据切分

- 全 ROM 对齐 word 扫描复核：`09e5ff98` 命中 4 处、`09e5ffb0/c8/e0` 各 1 处（均本段池槽）；`09e6012c` 1 处；`09e50ff4` 1 处；三张图标表起点命中与提案 §二 完全一致（含 F23 `08109808/18/28`），块内其余命中均非起点。表项数由消费者证实：位置表 n=0..5（6 项）×4 模式；标题色按区段 0..3（4 项）。
- carve.py 在临时副本上运行：第一次 6 处修改，第二次 0 处（幂等）。用 devkitARM `as/ld/objcopy` 完整汇编临时 `rom.s`，输出 SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`，与原 ROM 一致；`nm` 显示 9 个标签地址恰为 `09e5ff98/b0/c8/e0`、`09e6012c`、`09e50ff4`、`09e28db4`、`09e2a1b4`、`09e2cdb4`，与 `target_labels` 一致。LF 换行保持。

## 状态: NEEDS_FIX

## 修改清单

### #1 — C12 — `08100238` plate 中模式 3 的描述与代码不符

依据：`08100730 beq LAB_081007e6` 跳到种族判断而非函数尾，r9 已在 `08100722` 设为 y+2 行；模式 3 只跳过计数与 pip，非魔陷卡照常画等级/ATK/DEF。

在 plan.py `PLATES["0x08100238"]`（plan.py:252 附近）中，把
"Mode 3 and spells or traps (race 0x16/0x17, which clear x+7..x+19) stop there; other cards show the level icon and digit, then ATK and DEF ..."
改为
"Spells or traps (race 0x16/0x17) then clear x+7..x+19 of row y+2 and stop; other cards, in every mode, show the level icon and digit, then ATK and DEF ..."
（其余文字不变，保持 ASCII）。重跑 plan.py，并同步提案 §四 的该份 plate（若用 write_proposal.py 生成则重新生成）。

### #2 — C12 — 槽 `081007c4` 的 EOL 与显示结果不符

依据：`081006ce..081006ee` 把 0xffff 换成 0 存入 `sp+8/sp+0xc`，但位 15 判断读的是原始字段（ATK `sp+0x10`，`08100828..08100830`；DEF `sp+0x14`，`081008ca..081008ce`），0xffff 必走 `CARD_LIST_ROW_STAT_UNKNOWN_TILE` 分支，不会显示为 0。

plan.py:67 的 EOL "ATK or DEF 0xffff is printed as 0 digits." 改为
"ATK or DEF 0xffff is zeroed for the digits, but its raw bit 15 shows CARD_LIST_ROW_STAT_UNKNOWN_TILE."
重跑 plan.py，同步提案 §五 槽表该行，再跑一次只读 `ApplyPlan.py check F22-Seg-3` 确认 `[PASS]`。

## Reviewer Verdict: F22-Seg-3 = NEEDS_FIX(2 items)

## Mode A 复审

复审对象：fixer Mode A 修订后的 `plan.json`（SHA256 `ea65af0d76c9e45b8802db165561c98d339e0b5c90760a654c66bd5210dd1e01`）与提案（SHA256 `d370745390fcae724271ee38956893047268e42c710a2f16062864dc2b417fec`）；v1 评审存档为 `output/ghidra-runs/F22-Seg-3/review-v1.md`。

|项|结果|核验|
|---|---|---|
|#1 `08100238` plate|✅|旧句 "Mode 3 and spells or traps ... stop there" 已从 plan.json 与提案中消失；新文字为 "Spells or traps (race 0x16/0x17) then clear x+7..x+19 of row y+2 and stop; other cards, in every mode, show the level icon and digit, then ATK and DEF ..."，与 `08100730 beq LAB_081007e6`（跳到种族判断）、`081007e6..08100800`（魔陷清 x+7 起 13 格后结束）一致。|
|#2 槽 `081007c4` EOL|✅|现为 "ATK or DEF 0xffff is zeroed for the digits, but its raw bit 15 shows CARD_LIST_ROW_STAT_UNKNOWN_TILE."，与 `081006ce..081006ee`（0xffff 置 0）和 `08100828..08100830`、`081008ca..081008ce`（读原值测位 15）一致。提案中旧句 "printed as 0 digits" 已不存在。|
|回归|✅|slots 仍为 109 个，逐个重读 ROM 全部相符；renames 3、target_labels 9、pins 16、new_equates 17，与 v1 相同；8 份 plate 与 109 条 EOL 全部为 ASCII；提案 §四 plate 与 §五 槽表逐条与 plan.json 一致；提案无零容忍词；`check.log` 为 `[PASS] check slots=109 labels=9 renames=3 plates=8 Program_writes=0`，注释待替换 0 处。carve.py 未改动，v1 的临时副本汇编结果仍然有效（SHA1 与原 ROM 一致）。|

## 状态: PASS

## Reviewer Verdict: F22-Seg-3 = PASS

## 落地验收（2026-12-12）

- 写入前完整备份工程（`.rep.bak-20261212-f22-seg3-db15`、`.gpr.bak-20261212-f22-seg3`，逐文件一致），`ref_scan.py snapshot` 记录段内 0 个原始块。`ApplyPlan.py` 只读检查通过后 `apply`，回读一致。
- Ghidra：109 个池槽改名并写 ASCII EOL；37 个 equate 绑定（17 个新常量）、60 条 USER DATA 引用、9 个新标签；3 个函数改名；8 份 plate。全库注释无旧名命中。
- 源码：重导出后按地址投影，仅模块 22 变化，冲突为零；16 项 VRAM 槽按原值钉为符号。`carve.py` 对 `asm/rom.s` 做 6 处改动（两段 `.incbin` 结构化、一段拆出 "." 串、三张图标表加标签）。
- ROM 标签候选经 `verify_rom_labels.py --apply` 隔离构建 44 步 PASS；`export_all.py` 44/44，`build.bat` 后 `fc /b` 无差异，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。`ref_scan.py diff` 无新增或起止变化的原始块。
- CSV 同步 3 行；`doc/dev/eval/` 写入 8 份段内 plate。
- 遗留：Seg-2 `080fffc4` plate 中 "redraw the visible slots and entry row" 为普通措辞，随本段改名需改写为新函数名，转入 Seg-4 处理。`ref_scan.py` 只索引 0x08200000 以下的 word，本段 0x09e… 目标改用全 ROM word 扫描核对。

本地验收记录位于 `output/ghidra-runs/F22-Seg-3/`。
