# Refine Proposal: F23-Seg-2b [0x08108788..0x0810890c)

处理 F23-Seg-2 跟进中的禁限卡表退出标志。落地只改三处已有的池字 EOL，包括 F19 主菜单中的消费者说明。

## 三处原生对象 (R2/R3/R5)

| 地址 | 当前 USER 主标签 / ID | 原字节 / u32 | 真实 READ 来源 | 现有出边 |
|---|---|---|---|---|
| `081088d0` | `lit_gprng_88d0` / `47824` | `40 00 00 03` / `03000040` | `081088c0`，`03 4a` | `DEFAULT DATA` operand 0 到 `03000040` |
| `081088fc` | `lit_gprng_88fc` / `47825` | `40 00 00 03` / `03000040` | `081088d4`，`09 4a` | `DEFAULT DATA` operand 0 到 `03000040` |
| `080e8264` | `gprng_source_8264` / `44203` | `40 00 00 03` / `03000040` | `080e81a8`，`2e 4e` | `DEFAULT DATA` operand 0 到 `03000040` |

三处均为已存在的 4 B `/pointer`。三条读边均为 `DEFAULT READ` operand 1 主引用，三条出边均为主引用，均无 equate。独立解码 LDR 的 PC 相对取值并与原字节逐项核对。三个 u32 在源码仍写为 `.word gPrng`。两个函数入口、两段的现有 canonical plate、CSV、符号、位掩码和原生引用沿用当前定义。`ref_scan.py` 对主跨度 `[08108788,0810890c)` 和 F19 的 case 6 复核范围 `[080e816c,080e82d4)` 均返回 `blocks=0`。无新 §5.1、反汇编或 carve 项。

## 写入与真实消费者 (R6)

1. `tick_forb_ltd_lists_card_list_scene` 在前序逐帧处理返回非零后，于 `081087a6` 从 `gCardListState+2` 读有符号半字。出口码 1 由 `081087ac` 跳到 `081088c0`，将旧字节与 4 相或。普通退出的其余出口码走 `081088d4`，将旧字节与 `0xfb` 相与。清、置两路都在 `081088e4` 写回 `gPrng+0x244` 的一字节，继而按 `(old & 0xc03f)|0x80` 选步骤 2。代码 2 和 3 分别走 Change 选择列表与输入页路径（`asm/23_sound_cardlist_libc.s:1961-1989,2121-2159`）。同一标志字节 bit 0 控制卡表重入是否保留原状态。
2. `tick_main_menu_scene` 的 case 6 先等当前页回调完成，在 `080e81a0..080e81a6` 把页 `+8` 与 `enter_forb_ltd_lists_page+1` 比较。匹配后 `080e81b2` 读 `03000284`，`080e81b4` 测 bit 2。bit 2 清时 `080e81b8` 跳至 `080e8278`，恢复菜单 BG 初始化、BG/OBJ 资源和页面图块调色板。置位时从 `080e81ba` 执行清 DISPCNT、清 `gPrng+0x1f4/+0x1f8` 回调和复位帧控制，`080e8258` 跳往 `080e84b8` 的共用返回，返回 0。跳过资源重载的结论针对该次主菜单调用（`asm/19_pack_eligibility_anim.s:18550-18689,18970-18977`）。
3. 用户原 ROM 的 B 返回跟踪中，`03000284` 的报告 PC `081088e4` 是实际读 `081088e0` 的 PC+4，`081088e8` 对应实际字节写 `081088e4`，值为 0。报告 PC `080e81b6` 对应主菜单读 `080e81b2`，该读也返回 0。实测证实清位分支，置位路径由原码和分支目标证实。置信度 high。

## 最终 ASCII EOL

| 地址 | 完整文本 |
|---|---|
| `081088d0` | `Exit code 1 sets bit 2 at gPrng+0x244 and selects step 2. The main menu then skips its resource reload.` |
| `081088fc` | `The default exit path clears bit 2 at gPrng+0x244 and selects step 2. The main menu reloads its resources.` |
| `080e8264` | `After Forb/Ltd Lists, if bit 2 at gPrng+0x244 is set, skip this tick's menu resource reload and reset display and frame controls.` |

Ghidra 只设以上 EOL。重导后源差异限定在 `asm/23_sound_cardlist_libc.s:2131,2157` 与 `asm/19_pack_eligibility_anim.s:18676` 的三条说明。`doc/dev/eval/08108788.plate.txt` 与 `doc/dev/eval/080e7e0c.plate.txt` 的现行文字没有本次 EOL 的副本，沿用现有内容。

## 验证边界

原码已核 `[08108788,0810890c)` 388 B、`[080e816c,080e82d4)` 360 B 和共享返回 `[080e84b8,080e84c6)` 14 B，连同现有零对齐均与 ROM 一致。SHA256 分别为 `afb27238d0b14620a345d39bc10c7024ffdd25424f1648e0f1da55a184454048`、`5c0de48c1f090c933953fc894adb021b1af64efea504ad10dced6a09d4143e90`、`7791e4bf7b283469e909e48b68c2d619e42047a4e33a7827e682b9db5fdbfe87`。落地后重新读取三个既有标签、类型、字节与 READ/DATA 边并核对 EOL，复验两模块残留记录和全 ROM 33,554,432 B。原 ROM SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。
