# Refine Proposal: F23-Seg-4b [0x0810b310..0x0810b3f4)

处理 F23-Seg-4 跟进中的 DMA1 混音中断槽。F23 的引擎初始化用作写入证据，F21 启动池提供该 RAM 地址，F00 中断分派是执行消费者。

## 原值与实际链路 (R6)

| 位点 | 原 ROM 字节 / 已读值 | 已验证作用 |
|---|---|---|
| `080f4c14` | `70 b5 81 b0` | `init_system_hardware_and_drivers` 的既有入口。 |
| `080f4c72` | `04 62` | 启动时写零到 `gIntrTable+0x20`。 |
| `080f4d16` | `1c 48` | PC 相对取 `080f4d88` 组件，放入 `r0`。 |
| `080f4d88` | `20 00 00 03` / `03000020` | 唯一真实绝对代码池，作为启动槽地址。 |
| `080f4d1c` | `16 f0 60 fb` | 调用 `init_sound_engine_with_large_buf`。 |
| `0810b310` | `f0 b5 06 1c` | `init_sound_engine_hardware` 保存传入的 `r0`。 |
| `0810b368/0810b36a` | `18 48` / `30 60` | 从 `0810b3cc` 取地址并以实参指针写出。 |
| `0810b3cc` | `0c 4c 00 03` / `03004c0c` | `gSoundMixerArmImage` 的偶数入口地址。 |
| `080001ec` | `00 00 91 e5` | IntrMain 读取已选择的中断表槽。 |
| `080001f8` | `10 ff 2f e1` | 用 `BX r0` 按目标 bit 0 选择指令状态。 |

1. F21 `080f4c60..080f4c80` 初始化中断表，`080f4c72` 写零到本槽。`080f4c84..080f4c9c` 让 DMA3 将 ROM `080000fc` 的 ARM `IntrMain` 复制到 `03000044`，`080f4cac` 更新 BIOS IRQ 向量（`asm/21_font_title_scene.s:1452-1492`）。`080f4d16..080f4d1c` 从 `080f4d88` 读本槽地址，并以 `r0` 传给声音初始化包装函数。调用侧另计算的 `03000024` 经下一层在 `0810b316` 覆盖，现有证据仅为 DMA1 槽。
2. `0810b3e4` 进入 `init_sound_engine_hardware`。`0810b312` 保存第一个参数，`0810b364` 测是否非空，`0810b368..0810b36a` 用地址 `03004c0c` **先写槽**，`0810b39c` 调用 `init_sound_hardware_full`。其 `0810b252` 进入 `reset_sound_engine_state`，继经 `0810b0e8` 到 `init_sound_dma_transfer_buffers`。该函数在 `0810af8c..0810af92` 让 DMA3 从 ROM `0810df38` 向 IWRAM `03004c0c` **复制 0x130 个 32 位字并等待完成**。随后 `0810b274` 设置 DMA1 FIFO A 控制，`0810b294` **再开放 IE 的 DMA1 位**（`asm/23_sound_cardlist_libc.s:7360-7379,7548,7742-7775,7880-7910,7944-7950`）。
3. F00 的 `IntrMain` 按优先级扫描 IRQ，`08000184` 匹配 DMA1 `0x200` 时偏移寄存器 `r12=0x20`。`080001e4..080001ec` 从 `gIntrTable+r12` 取地址，`080001f4` 给本次 IRQ 处理程序装入返回地址，`080001f8` 按地址最低位分派。`03004c0c` 为偶数，执行已复制的 ARM 混音器。公共桥接名称沿用现状（`asm/00_system_str_vija.s:47-110`）。
4. 用户原 ROM 冷启动并进入禁限卡表的跟踪记录中，槽地址 `03000020` 报告的写 PC `0810b36e` 对应 Thumb 指令 `0810b36a`。重定位后的 ARM 读指令位于 `03000044+(080001ec-080000fc)=03000134`，记录 PC `0300013c` 是其加 8 后的值。共记录 26,586 次读取，槽值 `03004c0c`。置信度 high。

全 ROM 任意源字节搜索 `20 00 00 03` 有九个命中。`080f4d88` 为上述唯一代码池。`082edd39/08b7ca81/09847d39/09849c01/0984a081/0990f439/09d63b69/09d67581` 均在现有资产位置并且源址模 4 为 1。中断分派实际用基址加偏移读取槽。原生的 `03004c0c` 相关 DATA 引用与运行时槽写证据各自保留。

## 精确操作 (R2/R3/R5)

| 地址 | 原生前态 | 动作 |
|---|---|---|
| `03000020` | `gSoundEngineStatePtr`，USER ID `45427`，`/undefined4` | 原址改名为 `gSoundMixerDma1IrqHandler`。 |
| `080f4d88` | `lit_gsoundenginestateptr_4d88`，USER ID `45539`，`/undefined4` | 原址改名为 `lit_sound_mixer_dma1_irq_handler_4d88`，设下表 EOL。 |
| `080f4c14` | `init_system_hardware_and_drivers`，USER Function ID `3505` | 补充实际声音初始化传参说明。 |
| `080000fc` | `IntrMain`，USER Function ID `17035` | 订正保存与执行状态描述，指出 DMA1 的 ARM 混音入口。 |
| `080001ec` | 原 ARM 读取指令 | 订正其原生 EOL。 |
| `080001f0` | `dispatch_thumb_isr_from_arm`，USER Function ID `15686` | 订正桥接 plate 中的指针、BX 与返回说明。 |
| `080001fc` | `IntrMain_RetAddr`，USER ID `10208` | 订正 IRQ 返回入口 plate。 |
| `0810b310/0810b3cc` | F23 初始化器及池，ID `3517/48169` | 原生身份和注释仅作保存守卫。 |

两处改名保留原符号记录、类型、ID 和主次关系。RAM 表槽三条原生入边分别为 `080f4c72` 的 `ANALYSIS WRITE` operand 1、`080f4d16` 的 `ANALYSIS PARAM` operand 0、`080f4d88` 的 `USER_DEFINED DATA` operand 0。池 `080f4d88` 另有 `080f4d16` 的 `DEFAULT READ` operand 1 主入边。读、写和 DATA 的原引用属性逐项保留。`03004c0c` 的四条入边及 `0810b3cc` 的原有读和出边保持当前工程前态。

| 地址 / 类型 | 写入的完整 ASCII 文本 |
|---|---|
| `080f4d88` EOL | `DMA1 IRQ table slot. The sound initializer writes the entry address of the IWRAM ARM mixer here.` |
| `080001ec` EOL | `Load the selected IRQ handler pointer. DMA1 selects the IWRAM ARM mixer.` |
| `080000fc` plate | `ARM IRQ dispatcher installed at the BIOS IRQ vector. Save IE, IF, IME, SPSR and LR, select the pending interrupt in priority order, acknowledge it through IF and restrict IE for nesting. Switch to System mode and read the selected handler from gIntrTable. BX uses bit 0 of the handler address to select the instruction state. DMA1 uses the copied ARM mixer in IWRAM. The GamePak path disables sound and spins.` |
| `080001f0` plate | `Bridge from the ARM IRQ dispatcher to the handler in r0. Push the current LR and set LR to IntrMain_RetAddr. BX selects ARM or Thumb from bit 0 of the handler address. The handler returns through IntrMain_RetAddr, which restores the saved IRQ state and interrupt controls.` |
| `080001fc` plate | `Resume in ARM state after an IRQ handler returns through LR. Pop the saved System-mode LR, switch to IRQ mode with IRQ disabled, and restore the saved registers. Restore IE, IME and SPSR, then branch back to the BIOS IRQ caller.` |
| `080f4c14` plate | `Clear EWRAM and startup IWRAM through fixed-source DMA3 fills. Initialize the SRAM routines and the interrupt table, installing the VBlank and fallback Thumb callbacks. Copy the ARM interrupt image from IntrMain to gIwramIntrMain, then configure the BIOS vector, IE, DISPSTAT, IME and WAITCNT. Initialize the active page handler, clear key history, save BIOS checksum parity and initialize the audio engine with gSoundMixerDma1IrqHandler as its output IRQ slot.` |

同步既有 `doc/dev/eval/080001f0.plate.txt` 与 `doc/dev/eval/080f4c14.plate.txt`，其余两个 F00 plate 由本提案、Ghidra 和生成的 GAS 留痕。`constants/iwram.inc` 定义 `gSoundMixerDma1IrqHandler = gIntrTable + 0x20`，保持原值 `0x03000020`。导出中 LDR 指向 `lit_sound_mixer_dma1_irq_handler_4d88`，原字用 `.word gSoundMixerDma1IrqHandler`。修改范围为 `asm/00_system_str_vija.s`、`asm/21_font_title_scene.s`、该常量及 canonical plate。F23 音频初始化包装函数、原始 `sound_mixer_arm_image` 和所有函数名继续使用旧定义。命名 CSV 无新项。

## 验证边界

`ref_scan.py scan --module asm/23_sound_cardlist_libc.s --range 0x0810b310 0x0810b3f4` 返回 `blocks=0`。无新增原始块、反汇编、carve、§5.1 或 RAM 数据定义。将 F00 `[080000fc,08000224)`、F21 `[080f4c14,080f4d90)` 和 F23 对应写槽、复制与使能范围的已核原 ROM SHA256 逐段绑定到计划。回读两处原符号、指令和池字、原引用、两份 canonical plate 以及 F00 的中断分派和返回入口。全 ROM 逐字节验收 33,554,432 B，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。
