---
name: GBA bios_cpu_set fill 模式函数语义识别
description: bios_cpu_set 控制字 bit24=fill + len*4 与目标区域字节数匹配时，直接推出函数语义（init/zero），无需 runtime 验证
type: feedback
originSessionId: 88a4beba-8248-4a2b-b514-7a786b7dd45d
---
GBA BIOS `CpuSet`（SWI 0x0B）控制字格式：`bit26=word_mode, bit24=fill_mode, bits[20:0]=word_count`。当函数体中出现以下组合时，函数语义可静态确定：

1. **fill 模式（bit24=1）+ 零源（栈上 0 或 DAT 零字）+ VRAM/内存目标** → 函数是"批量清零"工具，命名为 `zero_<region>_<unit>` 或 `clear_<region>`。
2. **fill 模式 + 控制字 len 字段 × 4 精确等于后续逐字段写入所覆盖的字节数** → 函数是对应结构体的 init 函数，命名为 `init_<struct>` 或 `setup_<struct>_<role>`。

常见控制字速查：
- `0x05000000` = bit24|bit26（fill + word）；与 `count & 0x001fffff` 组合后向 VRAM 批量填零
- `0x0100xxxx` = bit24 fill；低 21 位 = word count；len × 4 = 结构体字节数

**Why**: 两次独立复现，模式完全可预测：

- **0x080f42b4** (`init_font_jp_render_context`)：控制字 `0x0100001a`（fill, len=0x1a=26 words=104 bytes），精确匹配 font_jp 渲染上下文 104 字节；fill 后紧跟逐字段 str 写入 = 标准 "零初始化 + 填充字段" idiom。
- **0x08018400** (`zero_obj_vram_tiles`)：控制字由 `0x05000000 | (num_tiles*8 & 0x001fffff)` 动态计算；bit24=fill + bit26=word + 目标 `0x06010000 + tile_idx*32` = GBA OBJ VRAM，零源为栈上压入的 0；函数语义为清零 OBJ sprite tile 像素数据。

两个函数 bit24 相同（均为 fill 模式），bit26 相同（均为 word 模式），但控制字低位一个静态（init 用固定 len）一个动态（zero 用参数算 len）。

**How to apply**:
- reviewer: 若 proposal 行级注释中出现 `bios_cpu_set` 调用但未解释控制字各 bit 的含义 → 在 R6 检查裸字面量；若控制字拆解缺失则扣分。
- fixer: 遇到 `.hword 0x05000000` 或 `0x01xxxxxx` 类常量时，先计算 len 字段是否匹配目标结构体/区域大小，再决定函数名动词（`zero_` vs `init_` vs `fill_`）。
- executor: 在 L2（IO 寄存器/魔数）层激活本规则：看到 `bios_cpu_set` 调用后立即检查控制字 —— bit24 fill? bit26 word? len 字段 × 4 = 多少字节? 目标地址在哪个 GBA 内存区域？四项确认后命名置信度可升 high。

**First observed**: scope=0x080f42b4, date=2026-05-02
**Re-confirmed**: scope=0x08018400, date=2026-05-02
**Re-confirmed**: scope=0x08015194 (`fill_gl_palram_buf_0xf0`)，date=2026-05-05 — fill 0xf0 到 GL palram buf；控制字 0x05000100 (bit24=fill, len=0x100 halfwords=0x200 bytes)；命名 one-shot 非零填充变体
**Re-confirmed**: scope=0x08015fc8 (`zero_struct_36bytes`)，date=2026-05-05 — fill 0 到 36 字节结构体；控制字 0x01000012 (bit24=fill, halfword mode, len=0x12=18 halfwords=36 bytes)
**Re-confirmed (bit24 polarity sub-rule)**: scope=0x08015384, date=2026-05-16 (batch #82) — executor read bit24=1 as "copy mode" (inverted polarity); correct decode: bit24=1 = fill mode, bit24=0 = copy mode; fill mode with zero source = clear/zero function; inversion caused R6=0 (wrong function semantic label in Constants: block and plate). Sub-rule: bit24 in BIOS CpuSet control word — 1=fill, 0=copy; the mnemonic is "fill overrides the source pointer with a single repeated value"; when executor sees bit24=1, the function clears/initializes rather than copies distinct bytes.
