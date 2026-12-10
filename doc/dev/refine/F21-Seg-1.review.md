# Refine Review: F21-Seg-1

初评提案 SHA256 为 `18ea9a45c155144f4e0b0b6c352f73ff624eb88ccb1ec1fd568314b9a0e038f5`。独立核验区间为 `[0x080f413c,0x080f51ac)`，共 4,208 B。

复审通过的最终提案 SHA256 为 `91e1aac1deaacfb4cdba45ab666d5df10744c3e2eaf3fb028055725a6fcd6005`。

## 核验 C1–C13

| # | 检查 | 结果 | 备注 |
|---|---|---|---|
| C1 | 地址序与范围 | ✅ | 与 F21 路线图及总进度相符。区间起始于模块首个已定义函数，末端衔接下一个独立入口。 |
| C2 | 原始块归宿 | ✅ | 四块共 154 B。三个无真实引用区间共 150 B 列 §5.1，另外 4 B 拆为 2 B Thumb 自跳和 2 B 原填充。 |
| C3 | §5.1 零引用 | ✅ | 全 ROM 原值/OR1 滑窗检出两个素材偶合与一个 IRQ 真奇值。25 模块实际分支、PC 相对读/取址及原生库存均支持三个 §5.1 区间。 |
| C4 | EQ 值 | ✅ | 125 个源 word 对应同址 ROM。117 个自动槽的 u32、原生类型和全部 literal LDR 地址核对。 |
| C5 | 既有常量复用 | ✅ | `080f4560` 已复用 EWRAM 位图偏移，`080f4998` 已复用两个页状态字段现有清位掩码。 |
| C6 | 名称形式与冲突 | ✅ | 117 个新槽名无冲突。四个新分派桩名称由实码颜色和输入序号区分。 |
| C7 | USER 标签与 DATA | ✅ | 12 个内外部候选的地址和现有边已核。IRQ 恢复仅建立偶址 Function，保留奇址原 DATA 与动态符号，新增槽 DATA 指向原奇址。 |
| C8 | plate 现名 | ✅ | 35 份既有函数及一份 R4 plate，正文无遗留自动名。 |
| C9 | 注释 ASCII | ✅ | 117 份槽 EOL 和 36 份 plate 均为 ASCII。 |
| C10 | 指针和 carve 字节 | ✅ | 三组实际关系为八个 Thumb MOV PC 偶地址、五个 Thumb 函数指针奇地址和现有偶地址 ARM 复制源。两处外部切割的原跨度均逐字节回拼。 |
| C11 | 函数边和新增入口 | ✅ | 35 个旧入口保持。新 `080f4ad8` Function 只覆盖自跳半字，尾部零字节保持，IRQ 安装写入保留实际 DATA。 |
| C12 | 消费者语义 | ✅ | VBlank callback、音频状态指针槽及两个 LDRH 的说明与独立解码吻合。生成范围按半字核对。 |
| C13 | 自动名覆盖 | ✅ | 117 个原生 DEFAULT 槽与主表同集合，另八个 `/pointer` 单列。 |

## 独立复核记录

- 重建整个 4,208 B 与 ROM 逐字节相等。26 处对齐共 52 B，在全 ROM 原值/OR1 与 443,540 个已识别 Thumb 半字、375 条 ARM 指令的直接分支和 PC 相对访问中均无入边。原始区的三个物理匹配为 `09f475e8→080f49c7`、`080f4d50→080f4ad9` 和 `0882fc49→080f5196`。首尾两项分别落在区域查询叶片内部 BEQ 及字节复制叶片内部 LDRB，两个源窗口均为素材旁的未建模原始字节。`[080f4e10,080f4e18)` 两个 BX LR 桩无 raw/OR1 或真实控制流目标。 [区域原始块边界](../../../asm/21_font_title_scene.s#L1287) [字节复制原始块](../../../asm/21_font_title_scene.s#L2404)
- `080f4ad8` 的机器半字 `0xe7fe` 为 PC+4−4 自跳，`080f4ada` 起原两字节为零。`080f4c7a` 的 literal 地址为 `080f4d50`，原 u32 `0x080f4ad9` 经 `080f4c7c` 写至 `gIntrTable+0x30`。原生此前唯一入边为 `080f4c7c` 操作数 0 的主 ANALYSIS DATA，奇址为 DEFAULT 动态 ID `4611686018562607833`。ARM `080001ec` 取函数指针，`080001f8` 通过 BX 进入该 Thumb 状态。`08000228` 与前一条 `08000224` 均为 `0xe1a00000` 的 ARM NOP，`08000228` 原生无符号与入边，加入复制锚标签不涉及改指令。`080f4d54` 存偶地址 `080000fc`，与 `08000228` 作差后加 16 得 `0x13c` B，`080f4c94` 换成半字数交 DMA3。 [奇址安装与 DMA](../../../asm/21_font_title_scene.s#L1663) [ARM 指针调用](../../../asm/00_system_str_vija.s#L97) [第二个 ARM NOP](../../../asm/00_system_str_vija.s#L124)
- `080f43d2..080f43e0` 对 u16 输入减一、无符号上限为 7，按四倍偏移取八个偶地址，最终 `0x4687` 向 PC 装入表地址对应的目标。八条现有 operand 0 DEFAULT 主 DATA、六条 COMPUTED_JUMP 和原基址 ANALYSIS DATA 的地址、来源、主边与类型逐项匹配。七个旧主符号 ID 按地址为 `4256/4247/4248/4249/4250/4252/4253`，计划保留它们及其 namespace 和次标签。 [分派与颜色实际值](../../../asm/21_font_title_scene.s#L423)
- `0x1e4f442/0x76` 的 R7 计划使用现有 `BG0..3HOFS`、`BG0..3VOFS`，八个实录 `<IHH>` 的掩码为 `0x10..0x800` 逐位递增，第三字段均为零。`080f4b50` 读掩码，`080f4b58..080f4b5c` 取真实寄存器地址并写入对应半字，尾部每次表地址 +8。独立回拼 118 B 完全相等。真实引用分别为 `080f4b74→09e4f444`、`080f4d44→09e4f484` 和 `080f77b4→09e4f498`。后者指向 `OBJANIME_LoadANO:Use %d - %d\n`，按地址留在原锚点的余段。 [素材锚点](../../../asm/rom.s#L2161) [寄存器写入](../../../asm/21_font_title_scene.s#L1497) [余段消费者](../../../asm/21_font_title_scene.s#L8032)
- 生成文件的原 50 条 `deck_card` 都以 `.hword` 发射。拆为原首 40 项、十个 ROM 键掩码 `0040,0040,0080,0080,0020,0010,0020,0010,0002,0001` 与原零尾，回拼恰为 `[09e5f884,09e5f8ea)` 的 102 B。区域仅有 `080f4558→09e5f884` 和 `080f48d8→09e5f8d4` 两个物理指针。`080f48cc` 固定传 10，`080f48aa/ac` 分别读取环形缓冲与 ROM 序列的半字。计划以 ROM 动态读出，保留首 40 项的名称与内容，生成资产变化限定为 `data/starter-deck.s`。 [发射宏](../../../include/macros.inc#L127) [真实键比较](../../../asm/21_font_title_scene.s#L1132) [生成器](../../../tools/rom-export/export_starter_deck.py)

## 状态

**PASS**

## 初评修改清单

### #1 — C5 — 复用两个同域常量

- `080f4560` 改为 EQ_REUSE 的 `GSETTINGS_FONT_TABLE_OFF`。`080f4524..080f4530` 向 `EWRAM_BASE+0x53f0` 首字置位 0。现有 `08024b88..08024b9e` 以同一个 EWRAM_BASE 加同一偏移并按 entry 编号读位，编号 0 读取同字同位。去掉新 `STARTER_DECK_INIT_FLAG_OFFSET` 和“其他域”解释。EOL 说明 EWRAM 位图首字 bit 0，相关既有常量注释如需同步，依据已证实的 bitmap 语义。 [位图现有实读](../../../asm/01_vija_scene_text.s#L16351) [本段写入](../../../asm/21_font_title_scene.s#L621)
- `080f4998` 改为 EQ_REUSE 的 `CHALLENGE_PAGE_STEP_CLEAR_MASK`，去掉新 `GPRNG_PAGE_UPPER_STEP_CLEAR_MASK`。同一个已有槽 `080e3050` 已由 `080e2f96` 用于 `gPrng+0x204` reset、`080e301e` 用于 `gPrng+0x200` 的页步进。两处均清位 14–21，本段 `080f4922` 一次载入后执行相同两处清位。 [已有掩码两用途](../../../asm/19_pack_eligibility_anim.s#L7782) [本段共享掩码应用](../../../asm/21_font_title_scene.s#L1236)

### #2 — C6、C12 — 按证实颜色和输入索引命名分派桩

- `080f4408/080f4410/080f4416/080f441c` 的 `monster/spell/trap` 语义缺少消费者。已命名代码、全 ROM 函数偶/奇入口和原生 CALL/DATA 均没有 `080f43c4` 的上游用例。使用分支编号或输出颜色消歧。例如 `card_type_color_amber_case_1`、`card_type_color_cyan_case_2`、`card_type_color_cyan_case_3`、`card_type_color_red_cases_4_5`。同步八项 GNU 槽表达式，保留现有地址和边。 [实际颜色及索引](../../../asm/21_font_title_scene.s#L451)

### #3 — C7 — 明确 IRQ 奇地址接通与导出约束

- 在 `080f4ad8` 仅创建已计划的偶址 Function。保留 `080f4c7c→080f4ad9` 原主 ANALYSIS DATA，并按原槽计划仅添加 `080f4d50→080f4ad9` 的 USER_DEFINED DATA。去掉另造 `irq_fallback_spin_thumb` 奇地址 USER label 的动作，避免正式 ROM label 候选多出一个没有 GNU 定义的地址名。五个 Thumb 槽仍逐条 pin 到已列的偶入口名 `+1`。三个既有 Thumb 函数的派生奇标签和实际边按现状保留。`08000228` 仍按独立外部 R3 锚点执行。 [现有 IRQ 间接调用](../../../asm/00_system_str_vija.s#L97) [Ghidra 对 USER ROM 标签的导出规则](../../../tools/asm-regen/rom_label_export.py#L121)

### #4 — C12 — 修正 VBlank、音频指针槽和按键证据

- `080f4a18` plate 开头改为 `Handle VBlank as the callback installed in interrupt table slot 2.`。`080f4c66` 将该函数自己的奇地址写 slot 2，ARM `08000138..08000140` 将 VBlank 选入该槽。函数内另一个可选调用实为 `gPrng+0x1f4`，后续说明可以保留。 [VBlank 选择](../../../asm/00_system_str_vija.s#L51) [安装](../../../asm/21_font_title_scene.s#L1651)
- `080f4d88` 的 `03000020` 是指向音频工作状态的指针槽。`0810b312` 保存传入地址，`0810b368..0810b36a` 将 `03004c0c` 写到该地址，实际工作结构为指针值所指的内存。选 `gSoundEngineStatePtr` 或同等明确的名字，同步 EOL、外部定义和证据。 [指针写入和工作地址](../../../asm/23_sound_cardlist_libc.s#L8022)
- R7 starter-deck 段将 50、40、10 项的宽度明确为 16 位半字。`080f48aa` 和 `080f48ac` 是实际的两条 LDRH，`080f48b2` 为序列指针 `+2`。102 B 界线、10 键顺序和零尾保持原案。 [半字读及递进](../../../asm/21_font_title_scene.s#L1133)

## 复审证据

- 复算 `080f4524/080f4526` 与 `08024b8c/08024b8e` 的 PC literal 地址，两组均得到 `0x02000000+0x53f0`。按实际 opcode，前者经 `080f4530` 写首字位 0，后者经 `08024b9c/9e` 读 entry 0 对应的同一位。`080f4922` 与旧 `080e2f96/080e301e` 分别取到同值 `0xffc03fff`，用途均包括页状态位 14–21。复审稿现为 28 个 EQ_REUSE、25 个 EQ_NEW 用点、36 个 REF_ADD、23 个 REF_REUSE 和 5 个 REF_THUMB，合计 117 槽。 [位图写入](../../../asm/21_font_title_scene.s#L621) [已有位图读取](../../../asm/01_vija_scene_text.s#L16353) [既有页字段掩码](../../../asm/19_pack_eligibility_anim.s#L7782)
- 四个改正的新桩名按原指令输出和输入编号分别为 amber case 1、cyan case 2、cyan case 3、red cases 4/5。重读八个四字节项，均指同样的偶地址。六个原生 computed jump、八条表项 DATA、七个旧主符号及基址 DATA 的保护与初评相同。 [实际色值和分派](../../../asm/21_font_title_scene.s#L423)
- 五个奇槽 `080f4c10/080f4d4c/080f4d50/080f4d7c/080f4e0c` 的 GNU 表达式均解析为对应函数偶址加一，等于原 ROM。R4 仅建立 `080f4ad8` 的单指令 Thumb Function。奇址动态符号身份及 `080f4c7c` 的原边受保，`080f4d50` 添加奇址 DATA。两字节零填充和外部 ARM NOP `08000228` 的机器状态保持原值。 [三条 IRQ 安装相关指令](../../../asm/21_font_title_scene.s#L1651) [ARM 复制锚点](../../../asm/00_system_str_vija.s#L124)
- `080f4c64/66` 将 `080f4a19` 写入 slot 2，ARM `0800013c` 检查 VBlank 位。`080f4d16` 传入 `03000020`，`0810b368/6a` 从 literal 取 `03004c0c` 并把该指针存入传入的槽。`080f48aa/ac` 的原机器半字为 `0x8800/0x8816`，`080f48b2` 为 `0x3202`。这三处修订均与原始 ROM 指令一致。 [VBlank 选择](../../../asm/00_system_str_vija.s#L51) [音频指针写入](../../../asm/23_sound_cardlist_libc.s#L8022) [半字读及递进](../../../asm/21_font_title_scene.s#L1139)
- 重跑全 ROM 原值/OR1 与 25 模块控制流扫描，原始四块和 26 处对齐的判定通过。两处 R7 计划在内存中分别回拼 118 B 和 102 B，均与 ROM 完全相等。最终稿的 117 份 EOL 和 36 份 plate 全部为 ASCII，正文无旧自动名。35 个既有 Function 加一个明确的 IRQ 入口，CSV 按地址登记新入口。

## Reviewer Verdict: F21-Seg-1 = PASS

## 落地验收（2026-12-10）

- 写入前校验两份 Ghidra 完整备份。保存后只读重开核对 117 个语义槽、八项原生分派引用、一个新增 Thumb 自旋入口和既有存储回调的原生引用。函数总库存从 5,418 增到 5,419，已同步命名 CSV。
- 全库重导、模式注入和拆分后，核对段内 125 个 word、三处合计 150 B 的原始块及 27 处对齐。新入口的字面量使用偶地址标签加 1。外部 IRQ 复制锚点保持既有 ARM 指令的原字节。
- 全部 44 个资源导出步骤通过。18,199 个资源文件 SHA256 一致，初始卡组和按键表的生成汇编按评审切分，其 102 B ROM 原字节一致。标签隔离构建与原 ROM 逐字节一致。正式构建通过 `fc /b` 和独立的整文件比较，33,554,432 B ROM 的 SHA1 为 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。

本地证据位于 `output/ghidra-runs/F21-Seg-1/`。只读回查 `native-after.json` 的 SHA256 为 `478774783b00b39a620de4a05e9eefa96d853fb16aab2bd3b3686a0c3f80ca74`。
