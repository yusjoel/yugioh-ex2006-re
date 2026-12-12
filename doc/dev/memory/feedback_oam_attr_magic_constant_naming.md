---
name: GBA OAM attr / DISPCNT / IO 寄存器魔数必须在 plate comment 中命名
description: OAM attr0/attr1/attr2 字段、DISPCNT bits、VRAM stride 等 GBA IO 魔数必须在 plate comment Constants: 块中给出符号名，否则 R6 扣分
type: feedback
originSessionId: 27279668-4298-4028-8cf8-003e76f8374d
---
GBA OAM entry 三个属性字节的每个 bit-field 都有确定含义，executor 写 plate comment 时必须在 `Constants:` 块中列出所有裸字面量对应的符号名。常见字段速查：

**OAM Attr0（低16位）**
- bits[1:0]   — OBJ mode：`ATTR0_MODE_NORMAL=0`, `ATTR0_MODE_SEMI=0x400`, `ATTR0_MODE_WINDOW=0x800`（`0xC00` 是 mode mask，不是 priority）
- bit8        — rotation/scaling flag
- bit9        — disable / double-size
- bits[13:12] — color mode：`ATTR0_PALETTE_16=0`, `ATTR0_PALETTE_256=0x2000`
- bits[15:14] — OBJ shape：`ATTR0_SHAPE_SQUARE=0`, `ATTR0_SHAPE_WIDE=0x4000`, `ATTR0_SHAPE_TALL=0x8000`

**OAM Attr1（次16位）**
- bits[13:14] — flip：`ATTR1_HFLIP=0x1000`, `ATTR1_VFLIP=0x2000`
- bits[15:14] — OBJ size（与 shape 联合解码）

**OAM Attr2（高16位）**
- bits[9:8]   — render priority（0=最高），这才是 priority 字段（`ATTR2_PRIORITY_SHIFT=10`）
- bits[15:12] — palette bank（16色模式）

**DISPCNT**
- bit4=`DISPCNT_OBJ_1D_MAPPING=0x40`（OBJ 1D tile 映射）
- bits[2:0]   — 显示模式（mode 0–5）

**通用规则**：任何写入 OAM / DISPCNT / BLDCNT / BG*CNT 的裸 16-bit 或 32-bit 常量，都应在 `Constants:` 块列出其字段级符号名。Tile index 的偏移量（如 stride×N）需注明 stride 单位（字节 / 32-byte tile）。

**Why**: batch #9 中 7/7 个 NEEDS_FIX 函数全因 R6 OAM/DISPCNT 字段魔数未命名被扣分：

- **0x081016a4** (`write_fixed_card_list_cursor_oam`)：OAM attr 字段未拆解为命名常数
- **0x08101e2c** (`render_card_list_scrollbar_oam`)：scrollbar geometry constants 未命名
- **0x0810ab90** (`render_card_type_icon_oam`)：stride/offset 物理含义未注
- **0x0810a944** (`render_card_name_text_to_vram`)：DISPCNT mode bit 未命名
- **0x08100cc4** (`render_card_list_row_sprites_oam`)：`0xC00` 误标为 priority，实为 ATTR0 mode bits mask
- **0x08107ec4** (`render_card_attribute_badge_oam`)：tile offset 枚举起点常量未命名
- **0x081083b0** (`render_card_type_badge_oam`)：ceil(width/8) tile 换算常量 + switch case width 值未命名

先前相关 pool 条目：`bldcnt-offset-confusion`（0x080f55d4，BLDCNT+4 写为 BLDALPHA 误判）同为 GBA IO 字段命名错误，pattern 复现确认。

**How to apply**:
- executor：每当 plate comment 中出现 16-bit 裸整数常量且函数涉及 OAM 写入或 IO 寄存器写入时，立即在 `Constants:` 块补充符号名。检查清单：① attr0 `0xC00` 是 mode mask 非 priority；② DISPCNT bit 用命名宏；③ tile stride 乘数注明单位（tile=32 bytes）；④ ceil(w/8) 的 8 = TILE_W_PX。
- reviewer：R6 检查时，OAM/IO 写函数中任何裸 16/32-bit 常量如无 Constants: 行 → 直接扣分；`0xC00` 出现且未注明为 mode mask → 额外扣 R6（可能同时误导 R5 side-effect 描述）。
- fixer：修复时统一添加 `Constants:` 块；`0xC00` = `ATTR0_OBJ_MODE_MASK`；priority bits 在 attr2 bits[9:8] 而非 attr0。

**First observed**: scope=batch-9-bulk (0x081016a4 ~ 0x081083b0), date=2026-05-02
**Re-confirmed**: via bldcnt-offset-confusion pool entry scope=0x080f55d4, date=2026-05-02
**Re-confirmed**: scope=0x0804394c, date=2026-05-13 — batch #43 (enqueue_zone_card_sprite_attr_by_slot); OAM attr0 constant 0x8035 submitted without bit-field decomposition in v1; fix required full breakdown: `Y_pos[7:0]=0x35 (53), bit15=1 (OBJ disable), bit14-13=00 (normal OBJ mode), bit12=0 (non-mosaic), bit11-10=00 (4bpp), bit9-8=00 (square shape)`; NEEDS_FIX->PASSED after single iteration. Confirms the full-bit-decomposition requirement applies to any composite attr0 constant, not just `0xC00` mode mask.
**Re-confirmed**: scope=0x0804a5a0 + 0x0804a4cc, date=2026-05-14 — batch #47; both functions submitted raw attr0 literals (0x58, 0x51, 0x8051) without Constants: block decomposition; R6=0 in v1; fix required per-bit decomposition for each literal (Y_pos, OBJ mode, mosaic, color depth, shape bits). Third batch after #9 and #43 where OAM raw-immediate R6=0 required iter1 fix; pattern is systemic across all OAM enqueue functions.
**Re-confirmed (sub-rule)**: scope=0x08044b5c, date=2026-05-15 — batch #60 iter1; attr0=0x41 misread as semi-transparent; root cause: executor read the low byte hex value (0x41) and mapped it to a semantic without checking which bit field it occupies. Sub-rule: **bit-position must be verified before semantic inference** — 0x41 sets bits[7:0]=65 (Y_pos), bits[9:8]=00 (normal mode); semi-transparent requires bits[9:8]=01, i.e. value ≥ 0x200 with the 0x100 bit set. When attr0 < 0x100, bits[9:8] are always 00 (normal OBJ mode). Executor self-check: if the raw attr0 constant < 0x200, it cannot be semi-transparent or windowed mode.
**Re-confirmed (extension to BIOS_CPUSET control word, batch #107)**: scope=0x080e85c0, date=2026-05-20 — function invokes `bios_cpu_set` with a 32-bit control word literal. The Constants: block omitted the bit-field decomposition of the control word (bit24=fill_mode, bits[20:0]=transfer_count). The existing bios_cpuset_fill_pattern feedback covers recognizing the fill-vs-copy pattern, but the **Constants: block requirement** extends to the control word itself: every non-trivial BIOS call control word must be decomposed field-by-field in the Constants: block (e.g. `CPUSET_FILL_MODE = bit24 = 0x1000000`, `CPUSET_COUNT = 0xNN words`). This mirrors the OAM attr rule: any magic integer passed to a system primitive (OAM write, BIOS SWI, IO register) must have all its bit-fields named. Executor self-check: after writing Constants for any `bios_cpu_set` callsite, verify the control word has both the fill/copy bit and the word-count field named explicitly.
