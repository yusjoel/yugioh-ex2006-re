# Refine Proposal: F23-Seg-1b [0x080f469c..0x080f46dc)

处理 F23-Seg-1 跟进中的卡表保存选项。实际定义和调用位于 `asm/21_font_title_scene.s`。F22/F23 的卡表路径用于确认共享保存块语义。

## 测绘与原字节

| 地址 | 当前对象 | 原 ROM 字节 | 动作 |
|---|---|---|---|
| `080f469c` | `init_puzzle_cursor_state`，函数体 60 B | 入口 `10 b5 0e 4c` | 既有函数原址改名和更新 plate。 |
| `080f469e` | `ldr r4`，从 PC 相对池取值 | `0e 4c` | 导出操作数随池标签改名。 |
| `080f46d8` | `lit_gpuzzlecursorstate_46d8`，4 B `/dword` | `30 6c 00 02` | 原符号改名及更新 EOL，`.word` 用同址新 RAM 符号。 |
| `02006c30` | `gPuzzleCursorState`，1 B `/undefined1` | RAM | 原符号改名，继续使用原数据类型。 |
| `02006c34` | `gCardListField0Save`，1 B `/undefined1` | RAM | 相邻区段数组基址，仅作语义证据。 |
| `080f46dc` | `init_puzzle_scene_state`，68 B 现有函数体 | 入口 `00 b5 06 48` | 只替换 plate 中对子初始化的描述。 |
| `080f4712` | 父函数的直接 `BL`，到 `080f469c` | `ff f7 c3 ff` | 导出调用用新函数名。 |

`ref_scan.py scan --module asm/21_font_title_scene.s --range 0x080f469c 0x080f46dc` 返回 `blocks=0 REFERENCED=0 NEEDS_REVIEW=0 ZERO=0`。全原 ROM 任意源位置搜索中，u32 `02006c30` 仅在 `080f46d8`，`02006c34` 仅在 `0810211c`。函数 `080f469c` 的偶址与 Thumb 奇址均无绝对词匹配。独立解码 `080f4712` 的 BL 目的地址，以及 `080f469e` 的 PC 相对池地址。无新数据块、反汇编、carve 或 §5.1 项。

## 原指令与保存选项 (R6)

1. `080f46a2..080f46a4` 把 8 B 零写到从 `080f46d8` 载入的地址，半字循环的字节计数见 `asm/21_font_title_scene.s:1721-1752`。`080f46a8..080f46c4` 置 bit 2，清 bit 0、1、3、4。由于整块已清，首字节实际变为 `04`。`080f46ca..080f46d0` 自 `+7` 向下至 `+4` 每字节写 `03`，最终为 `04 00 00 00 03 03 03 03`（同文件 `730-761`）。`+1..+3` 的证据限定为初始清零。父函数在初始牌组与挑战解锁之后调用此子函数。直接上游 `080f474a` 和 `080fc87c` 将其连到新游戏输入名称的流程（同文件 `786-789,810-821,18238`）。
2. F23 的五个原有相对池 `081086e4/0810877c/08108c3c/08108cd0/0810aea4` 值均是 `CARD_LIST_OPTIONS_SAVE_OFFSET=0x6c30` 的小端 `30 6c 00 00`，与 `EWRAM_BASE` 组成同一绝对地址。`08108604/08108b78/0810adda` 读选项低五位到 `gCardListState+0x16`。`08108720/08108c74` 读原字节，`08108750/08108ca4` 写入所选低五位并保留原高三位。存档写入的长度是自 EWRAM 基址起的 `0x6ed0` B（`asm/21_font_title_scene.s:12569`）。
3. F22 `08102072` 由 `0x02001138+0x5afc` 读取 `02006c34+s`，其中 `s=0..3`，输入 1..5 保留，其余回退为 3。保存路径在 `081020f2` 取 `field(s,0)`，`081020f8` 把它的低字节写回此数组（`asm/22_cardlist_scene.s:8948-8974,9004-9019`）。这四个过滤字段的存档字节对应子初始化的 `+4..+7`。
4. 用户原 ROM 从 Forb/Ltd Card Lists 用 B 退出的跟踪中，`02006c30` 的 `08108608/08108724/08108754` 报告 PC 对应机器读 `08108604`、写前读 `08108720` 和回写 `08108750`。本次读到的字节为 `04`，回写仍为 `04`。初值、静态读写方与运行时地址一致，置信度 high。

## 原生操作与导出同步 (R2/R3/R5)

| 地址 | 原生基线 | 新名 |
|---|---|---|
| `080f469c` | USER Function ID `16832` | `init_card_list_saved_options` |
| `080f46d8` | USER 主标签 ID `45481` | `lit_card_list_display_options_save_46d8` |
| `02006c30` | USER 主标签 ID `45423` | `gCardListDisplayOptionsSave` |

三处原址改名保留 ID、主次和属性。`080f4712` 到子函数的唯一原生入口是 `DEFAULT UNCONDITIONAL_CALL` operand 0 主引用。池只有 `080f469e` 的 `DEFAULT READ` operand 1 主入边和到 `02006c30` 的 `USER_DEFINED DATA` operand 0 主出边。RAM 根还持有上表相关的五条 `ANALYSIS READ` 和两条 `ANALYSIS WRITE`，均为 operand 1 主引用。原生 DATA、READ、WRITE、CALL 及其元数据按地址保留。RAM 的 `02006c34`、父函数 ID `16833` 和父函数的 `080f474a` 传入调用均按原审计保留。

| 地址 / 类型 | 写入的完整 ASCII 文本 |
|---|---|
| `080f469c` plate | `Initialize the saved card list options. Clear the eight-byte block at gCardListDisplayOptionsSave, set its display options byte to 4, then set the four section field 0 defaults at gCardListField0Save to 3.` |
| `080f46d8` EOL | `Saved card list display options byte. Starts the eight-byte defaults block, with four section field 0 bytes at +4.` |
| `080f46dc` plate | `Clear the low EWRAM puzzle-state region and select the initial puzzle language flag from the ROM region byte. Initialize the starter-deck display, challenge unlocks and saved card list options, then set the Duel Points counter to 3000 and the unlocked-duelist field to 7.` |

父 plate 的 `puzzle cursor state` 替换为 `saved card list options`，其余文本沿用原生前态。将两份本地正式 plate 同步至 `doc/dev/eval/080f469c.plate.txt` 与 `doc/dev/eval/080f46dc.plate.txt`。修改 `doc/dev/naming-proposals.csv` 中 `080f469c` 行的 name 列，父函数名沿用。

`constants/ewram.inc:782` 把原 `.equ` 统一写为 `gCardListDisplayOptionsSave=0x02006c30`，说明为保存选项首字节，后接默认值所在块。`constants/card_list.inc:184` 补充 `EWRAM_BASE+CARD_LIST_OPTIONS_SAVE_OFFSET=gCardListDisplayOptionsSave` 的关系，保留等价的数字和算法。GAS 钉住 `080f46d8` 为 `.word gCardListDisplayOptionsSave`，从 LDR、BL 到对应定义节均按址对接。F22 的记录相对取址和五个 F23 相对池继续使用现有表达式。旧活跃符号无兼容别名。

## 验证边界

- `[080f469c,080f46dc)` 的 64 B 与 `[080f46dc,080f473c)` 的 96 B 都已从现行导出地址和编码注释对原 ROM 逐字核对。两段原字节 SHA256 分别为 `adce906cf7578defa67654c99cd16f0eb2c49fa64367e10d851fc48b247337e5` 和 `0aab0e794b3e5fd41c805d5ea51684d9ee169b0c1353d7aad60b2c526c9040de`。
- 落地后重开工程，复核两个已有函数体、符号 ID、全部 READ/WRITE/DATA/CALL 和两个槽 / RAM 的数据类型。F21 机器编码、F22/F23 的消费者和现有 §5.1 数据保持原值。全 ROM 逐字节比较 33,554,432 B，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。
