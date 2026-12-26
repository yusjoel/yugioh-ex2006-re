# Refine Proposal: F05-Seg-4b 正引用补漏 [0x0804becc..0x0804bf20)

模块 `asm/05_equip_eligibility_a.s` L6564..6565。总进度进入 `doc/dev/refine/backlog.md` 的历史正引用补漏。机器计划在 `output/ghidra-runs/F05-Seg-4b/plan.json`。

## 段测绘

现有 `SUB_0804becc` 为一处 84 B 的 `ROM_INCBIN`。前函数在 `0x0804beca` 的 `bx lr` 结束，下一既有函数 `check_card_id_is_equip_set_b` 从 `0x0804bf20` 开始。实际 Ghidra 只读确认当前块无定义代码单元、无函数，入口只有动态 DEFAULT 名。原址字节可完整分为 33 条 Thumb 指令、4 个 u32 池字以及 2 B 对齐。

## 数据块分类 (Rule 2/3)

| 原始块 | 当前 ref-scan 结果 | 归宿 |
|---|---|---|
| `[0x0804becc,0x0804bf20)` 84 B | `REFERENCED`。`BL 0x0804d374 -> 0x0804becc`（`05_equip_eligibility_a.s:9397`）、`BL 0x080b9e0a -> 0x0804becc`（`15_equip_target_summon_zoom.s:10336`），两处有 `bl SUB_0804becc` 按名命中。 | 对入口函数体执行 R4，并在确定字面量池位置单独定型。 |

执行 `python tools/asm-regen/ref_scan.py scan --block 0x0804becc:0x54`，总结 `blocks=1 REFERENCED=1 NEEDS_REVIEW=0 ZERO=0`。两个真实调用在工程中各为一条主 `DEFAULT UNCONDITIONAL_CALL operand 0`。完整 ROM 的 4 B / 2 B 源对齐窗口未发现任何目标落于本块的 raw 或奇地址 word。历史 §5.1 仅凭 word 入边的零结果登记了整个块，现按明确的两条执行入边重新分类，并由落地阶段同步历史 backlog。

## 精确 R4 与函数入口

| Thumb 区间 `[首,尾)` | 指令数 | 首末控制流 |
|---|---:|---|
| `[0x0804becc,0x0804bee8)` | 14 | 唯一入口。低区比较后分流，最后 `b` 跳往 `0x0804bef8`。 |
| `[0x0804beec,0x0804befe)` | 9 | 由首区大于分支进入。末条 `b` 前往假值出口。 |
| `[0x0804bf04,0x0804bf14)` | 8 | 高区继续比较两项，真值出口置 `r0=1` 后分支。 |
| `[0x0804bf1c,0x0804bf20)` | 2 | 先置假值 `r0=0`；真值分支直接到同一 `0x0804bf1e bx lr`。 |

已逐项复算入口和分支目标。段外调用仅落 `0x0804becc`。段内目标为 `0x0804beec`、`0x0804bef8`、`0x0804bf04`、`0x0804bf10`、`0x0804bf1c`、`0x0804bf1e`，均是上述范围内的指令首地址。

唯一 USER 函数 `check_card_id_gains_spell_counter_on_spell_activation` 从 `0x0804becc` 创建，函数体由上述四个区间组成。`r0` 输入 13 位内部 CID，返回 `0/1`。入口下的池与空隙均在函数体之外。`0x0804befe..0x0804bf00` 原值两个零，前一指令无条件跳至假值出口，后面为池字。计划用 `inline_blobs` 的 `kind=zero` 明确绑定这两字节，Ghidra 保持原未定义状态，源码投影验证为紧接前一 `b` 的 `.zero 0x2`。

重导时两条 `BL` 改用新符号，两个原机器字 `fef7aafd`、`92f75ff8` 及其确切调用目标在写后读回。相邻 `0x0804bf20` 原有五段函数体与原名逐项读回。命名 CSV 在原地址序插入 `0x0804becc,check_card_id_gains_spell_counter_on_spell_activation,,,`。

## 字面量符号化 (R1/R2/R3)

在原址定义 4 个 u32 数据，再设置现有常量的 equate 和新池槽标签。写前池无现存数据名。

| 池槽 | 原值 | 复用 `constants/card_info.inc` | 新槽名 | 消费点 / ASCII EOL |
|---|---|---|---|---|
| `0x0804bee8` | `0x0000161a` | `ROYAL_MAGICAL_LIBRARY_CID` | `lit_spell_counter_royal_magical_library_cid` | `0x0804bece`。Compare Royal Magical Library directly and use its ID as the pivot for the lower comparisons. |
| `0x0804bf00` | `0x000016de` | `TOWER_OF_BABEL_CID` | `lit_spell_counter_tower_of_babel_cid` | `0x0804beec`。Compare Tower of Babel directly and subtract 0x49 for the Legendary Flame Lord comparison. |
| `0x0804bf14` | `0x0000186a` | `BLAST_MAGICIAN_CID` | `lit_spell_counter_blast_magician_cid` | `0x0804bf04`。Compare the Blast Magician card ID. |
| `0x0804bf18` | `0x00001983` | `MYTHICAL_BEAST_CERBERUS_CID` | `lit_spell_counter_mythical_beast_cerberus_cid` | `0x0804bf0a`。Compare the Mythical Beast Cerberus card ID. |

上述四个原 `ldr` 均为 PC 相对读取。使用 `(PC+4)&~3` 作为字面量基址逐条复算所得目标与板上原槽一致。4 个复用常量的整数值逐项对过原 ROM 小端 word。此处无额外 REF 数据、carve、新常量或 §5.1 登记。

## ASCII 函数注释 (R5)

```text
Check the card ID in r0 against the eight cards in the spell-activation Spell Counter group. Return 1 for a member and 0 otherwise. Leaf predicate.
```

## 消费者证据 (R6)

- high。`asm/05_equip_eligibility_a.s` 的 `dispatch_sprite_row_anim_case_1` 中，`0x0804d368..0x0804d37c` 在来源卡 `field6 == 0x16` 时传入目标槽卡的 `word & 0x1fff`，检查为真后置 `r7=1`。`0x0804d3e0..0x0804d3f4` 在适用路径提交对应的显示精灵。当前工程的 `0x0804d374` 调用点无所属 Function，本次只保留调用元数据及指令。
- high。`asm/15_equip_target_summon_zoom.s` 的 `check_toon_table_contents_search_response_eligible` 中，`0x080b9ddc..0x080b9e12` 跳过 CID 为零或槽 +8 半字为零的候选，将余下的低 13 位 CID 传入该谓词。非零结果回到共同成功出口 `0x080b9db8`，失败则查下一槽。
- high。逐指令读出 `0x0804bed8..0x0804bee6` 是 `0x161a` 减 `0xa` 得 `0x1610`，再加 `1` 得 `0x1611`，再加 `4` 得 `0x1615`。`0x0804bef6` 以 `0x16de-0x49` 得 `0x1695`。按实际 PC 相对读池、条件跳转及 `bx lr` 模拟原指令，对全部 `0..0x1fff` 的 8,192 个输入验证，接受集恰为下表八项，33 条指令和 4 个池槽全被测试覆盖。

| 内部 CID | 卡 | `data/card-image-index.s` 行 | `text/card-desc/en.txt` 行 |
|---|---|---:|---:|
| `0x1610` | Skilled White Magician | 1288 | 3686 |
| `0x1611` | Skilled Dark Magician | 1289 | 3689 |
| `0x1615` | Magical Marionette | 1293 | 3701 |
| `0x161a` | Royal Magical Library | 1297 | 3713 |
| `0x1695` | Legendary Flame Lord | 1396 | 4010 |
| `0x16de` | Tower of Babel | 1458 | 4196 |
| `0x186a` | Blast Magician | 1790 | 5189 |
| `0x1983` | Mythical Beast Cerberus | 2017 | 5867 |

八项本地描述均证明魔法卡发动时产生 Spell Counter 的共同效果。函数名以此接受集为界。

## 求助

无。
