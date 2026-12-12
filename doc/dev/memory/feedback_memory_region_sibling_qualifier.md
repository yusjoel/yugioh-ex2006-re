---
name: Sibling 函数仅 memory region 基址常量不同时 qualifier 用区域语义名
description: 两个结构完全对称的 sibling 函数，唯一差异是单个 GBA 内存区域基址（VRAM/EWRAM list/OAM 等）时，qualifier 直接用该区域的语义名，不得用序号后缀
type: feedback
originSessionId: 143fa6ef-2082-438c-b8f7-9c93d842bbc2
---
当一对（或多个）sibling 函数在结构、算法、参数数量上完全对称，唯一区别是内部操作的目标内存区域（由一个硬编码基址常量区分）时，qualifier 应反映各自操作的区域语义名称：

- GBA VRAM 区域：`_obj_vram` / `_bg_vram` / `_palette` / `_oam`
- EWRAM 列表：`_main_list` / `_secondary_list`（或列表的语义名）
- 具体结构体：从 DAT label 或 EWRAM offset 推导语义名

**两次复现**：

1. `setup_font_jp_render_ctx_obj_vram` (0x080177dc) vs `setup_font_jp_render_ctx_bg_vram` (0x08017798)：唯一差异 `0x06010000`（OBJ VRAM）vs `0x06000020`（BG VRAM），qualifier 直接用内存区域名。

2. `find_next_occupied_slot_in_main_list` (0x080cdf6c) vs `find_next_occupied_slot_in_secondary_list` (0x080cdff4)：同为 `__modsi3` mod-N 环形搜索，唯一差异是 EWRAM list 基址 `0x0a06`（主列表）vs `0x0a0e`（次列表），qualifier `_main_list` / `_secondary_list` 直接取列表语义名。

**Why**: 使用 `_a/_b` 等位置后缀无法传递"哪个区域"的信息，且与 numbered-index-sibling-cluster（唯一差异为整数索引 0..N-1）的规则形成混淆。区域语义名使 caller 代码可读性更高，且与 OAM/VRAM/EWRAM layout 文档直接对应。

**How to apply**:
- executor: 命名 sibling 时先检查两者的唯一差异是否为内存基址常量；若是，对照 GBA memory map 确定该基址对应的区域语义名后用作 qualifier；EWRAM 地址需从 callgraph/data label 推导列表名
- reviewer: 见 sibling pair 使用序号后缀（_a/_b）时，检查两者是否仅在基址常量上不同；若是，要求以语义区域名替换
- fixer: 从 Ghidra 或 asm 中找到两函数的基址常量 `ldr rN,[pc,#offset]` → DAT label → 对照 GBA IO/VRAM/EWRAM map 确定语义名

**First observed**: scope=0x080177dc (OBJ VRAM vs BG VRAM init wrappers), date=2026-05-02
**Re-confirmed**: scope=0x080cdf6c + 0x080cdff4 (main_list vs secondary_list mod-N search), date=2026-05-10
