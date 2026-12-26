# Refine Review: F18-Seg-9b

历史专项 `R5-F18-PASSWORD-ENTRY-DDDD4-01`，范围 `[0x080ddd3c,0x080ddde4)`。复核基线 `899bb63b`，冻结提案 SHA256 `30765b38e1a26fc1809a38a103b48ba024d46377dff9b062212e5ac5d67f1ef2`，执行计划 SHA256 `83524aee5cb579e1ee3bd6b8a24bf3b0ff8960030c783c6b6c615f520a931aff`。实际 Ghidra 前态清单 SHA256 `b6d6b0464bec0a61d084f2b615df33c5bb9d6efeafbea6efadbe61f6888af0f9`。

## 核验（C1–C13）

| # | 检查 | 结果 | 备注 |
|---|---|---|---|
| C1 | 地址与路线图 | ✅ | 两入口位于原 F18-Seg-9，依据 backlog 专项补录。两侧边界含原位函数和字面量池，主序覆盖沿用原验收。 |
| C2 | 区块归宿 | ✅ | 区间扫描 0 个 `ROM_INCBIN`/`.byte`。按地址复读 138 B 指令、24 B 六个池字和 6 B 对齐，共 168 B 与原 ROM 逐字节相符。右界之后 `080ddde4..080dddf0` 的原块在本次范围外。 |
| C3 | §5.1 引用 | ✅ | 本段新增登记 0。以两个函数体各自 `--block` 重跑，两个 `NEEDS_REVIEW` 各有一条明确的真数据入边，直接 B/BL 0。两条入边分别由序列表驱动、主菜单行分派确认。 |
| C4 | EQ 与池值 | ✅ | 无 EQ 动作。六池原字依次为 `03005850`、`03005850`、`09e495a8`、`09e49578`、`09e49588`、`09e49598`。 |
| C5 | 复用 | ✅ | 无新常量定义。继续引用 `pack_ui_state` 及既有四张回调表，三条专用数据符号原址订正。 |
| C6 | 符号命名 | ✅ | 新名全部符合小写命名规则，现有源定义中无同名碰撞。两函数分别对应一次初始化和逐次驱动，序列表和下游 `password_entry_step_callbacks` 各有独立用途。 |
| C7 | 既有符号和引用 | ✅ | 两函数 USER ID 5733、15900，两个池和表根 USER ID 42531、42536、42586。原址改名保留两个池的 `/undefined4`、`/dword`、两条 `DEFAULT READ` operand 1 和两条 `USER_DEFINED DATA` operand 0。两个原始 Thumb 表项在 Ghidra 保持已有的未定型、无外出引用状态，构建侧原有符号引用继续接正地址。 |
| C8 | 注释现名 | ✅ | 四条方案文本逐条与机器计划一致。直接消费者用 `tick_pack_page_step` 及新版 `password_entry_sequence_callbacks`。 |
| C9 | ASCII | ✅ | 两份 plate 与两条 EOL 四项均通过 ASCII 测试。 |
| C10 | Thumb 指针编码 | ✅ | 全 ROM 任意源字节位置搜索，两个偶值都是 0 命中，各自奇值仅一处，`09e49598 = 080ddd3d`、`09e5ed10 = 080dddd5`。两个生成表达式保留 Thumb 位，无新 carve。 |
| C11 | 旧名核对 | ✅ | 原包商店名称与实际 Get Cards 的 Password 行矛盾。两个新名分别覆盖选择页面 2 的转场初始化、通过共享驱动执行该专用序列。显示初始化仍由已命名的后续函数负责。 |
| C12 | 消费者证据 | ✅ | 原始行表、间接调用、页面状态写入和未修改 ROM 的运行记录相互印证。生成器和派生源的实际重生成也已单独复核。置信度 high。 |
| C13 | 自动名残留 | ✅ | 六个字面量槽均已有可解释符号，两处专用池纳入更名。正文内部 `LAB_` 控制流标签仍以已识别分支使用。 |

## 字节、消费者和投影复核

- 两入口指令原串分别为 `10b5064cfff7c0ff02206080217a08432072012010bc02bc0847`（26 B）和 `00b50248fff70eff02bc0847`（12 B）。独立解读 `080ddd3e` 的 PC 相对取址为 `080ddd58`，`080dddd6` 为 `080ddde0`。待落地的名称及文本动作保持此处编码和池字原值。
- `data/main-menu.s:76` 的原行表为 `00000bcc 080dddc5 00000bcd 080dddd5`，标准和替代布局均指向该表。`asm/19_pack_eligibility_anim.s:18879` 的菜单子项路径在 `080e841e` 读 `row+4`、`080e8420` 间接调用第二行回调。`asm/18_pack_card_info.s:16661` 以 `09e49598` 调用共享步进器，该表的四词为 `080ddd3d 080ddd5d 080dddb1 00000000`。
- `080ddd3c` 写 UI 半字 `+2 = 2`、置 UI 字节 `+8` 的 bit 1 并返回 1。共享分派从同一半字选 `09e495a8[2] = 080e0fb9`。下游 `09e495f4[0..1] = 080dfb51, 080dfc19` 对应动画、显示初始化，`080dfc34` 调用 `render_password_entry_screen`。运行记录在第 891 帧命中包装函数及一次初始化，第 900 帧进入共享分派，第 907 帧进入显示初始化。命名语义限于 Password 界面入口和转场。
- 独立调用 `tools/rom-export/export_main_menu.py` 并将生成目标重定向到隔离目录。基线产物与现行 `data/main-menu.s` 逐字节一致，SHA256 `8899091dcd7158385cfb4d8e3f4e5544176d732999d517f05b3364767afc61e0`。只替换地址 `080dddd4` 的映射后，生成结果仅第 82 行函数名变化，SHA256 `3e588e6709438980e452b2871c9113e7d70221587763a4c5e7ee328cb4cc4d76`。另一个 Thumb 项由 `asm/rom.s:2164` 的序列表根及第 0 项同步。
- 落地门覆盖五处符号原 ID、四处注释、两原函数体、两原池类型及引用、两个未定型 Thumb 表项和两处符号导出。两表 `+1` 原编码和整个 33,554,432 B ROM 必须在落地后逐字节通过。

## Reviewer Verdict: F18-Seg-9b = PASS

## F18-Seg-9b 评审附录 · CSV 回放的 plate

**PASS。** 更新 `doc/dev/eval/080ddd3c.plate.txt` 并新增 `doc/dev/eval/080dddd4.plate.txt`。这两份文件是 `RenameFromCSV.py` 的现行回放输入。两条文本逐字采用原冻结计划的 ASCII plate，与提案第 53、54 行一致。

`tools/ghidra-labeling/RenameFromCSV.py:88` 按地址读取 canonical plate，`104..121` 在函数仍用旧名时要求 plate 存在，`130..138` 在原址完成 USER_DEFINED 改名并写回 plate。旧 `080ddd3c.plate.txt` 会在恢复旧名工程时写回“card shop”描述。缺失 `080dddd4.plate.txt` 会在改名前报告 `fail`。新名和完整注释已在工程中时，脚本按设计跳过，旧备份场景才是关键。

独立提取原脚本的 `load_plate` 和 `apply_rename` 实现，用函数符号、代码单元替身在 output 下复现上述两种行为。换为两份冻结文本后，首次回放改名并写到文本逐字一致，第二次回放均返回 `skip`。去尾换行后的 ASCII 文本摘要如下。

| 地址 | 字节数 | SHA256 |
|---|---:|---|
| `080ddd3c` | 212 | `13709d01f58c07a309a5065a392ee659f33d54da7ccea66cfaa2e5c274d363d2` |
| `080dddd4` | 273 | `644d184817965dbc2d5f04d78a4c8db241f2e7219e8e67f999cbecf311db9055` |

正式落地时应将两份回放输入同实际重开工程读出的 plate 核对。初始冻结评审 `b9c6da340b7298b85d8cb440e2a41b43fc9b47113fff1b7578458f3fab5dbf41` 保持原字节直至验收结果落盘，以满足运行中驱动的指纹校验。只读验证过程未启动 Ghidra。

## 落地验收

- 保存并重开实际工程后，复核两个原生函数体、五个原 USER 符号 ID、两个字槽的类型和四条原引用。两张表的 Thumb 奇值及未定型状态均与前置一致。
- 两处名称和两字槽说明已同步。指针表达式保留 `+1`，`export_main_menu.py` 重新生成的菜单源与隔离预演一致。两份 canonical plate 与实际工程回读同文。
- 正式与隔离资源导出各 44/44 步，两个 33,554,432 B ROM 均与原版逐字节一致。SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。
- 残留门及差异范围复核通过。命名库存仅改两个原地址的名称，专项跟进已关闭。
