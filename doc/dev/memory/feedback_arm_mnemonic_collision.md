---
name: 函数名中 ARM 助记符冲突（_str_ / _ldr_ 等）
description: 函数名含 3-4 字母对象词若与常见 ARM 指令助记符完全匹配（str/ldr/mov/bx/bl/pop/push/add/sub/cmp），reviewer R1 扣 0 分；executor 应替换为无歧义同义词
type: feedback
originSessionId: 88a4beba-8248-4a2b-b514-7a786b7dd45d
---
命名函数时，若对象词（名词段）与常见 ARM/Thumb 指令助记符拼写完全相同，则在逆向工程上下文中会造成视觉混淆：读者看到 `dispatch_str_render_mode` 中的 `_str_` 时，不能立即判断这是 STR（store register）指令还是 "string" 的缩写。

常见危险词对照表：

| 缩写 | ARM 助记符含义 | 替换选项 |
|------|--------------|---------|
| `_str_` | STR (store register) | `_text_` / `_string_buf_` / `_jp_text_` |
| `_ldr_` | LDR (load register) | `_fetch_` / `_read_` / `_load_src_` |
| `_mov_` | MOV (move) | `_copy_` / `_transfer_` |
| `_cmp_` | CMP (compare) | `_test_` / `_check_` |
| `_sub_` | SUB (subtract) | `_minus_` / `_reduce_` |
| `_add_` | ADD (add) | `_plus_` / `_accum_` |
| `_bl_` | BL (branch and link) | `_call_` / `_invoke_` |
| `_bx_` | BX (branch exchange) | 极少单独用于命名 |

**Why**: 此错误在命名循环中连续复现：

- **0x080175f4** (`dispatch_text_render_by_mode`, 2026-05-02): executor 初稿写 `dispatch_str_render_mode`，reviewer 在 R1 以"_str_ 与 ARM STR 助记符冲突"扣 0 分，fixer 改为 `dispatch_text_render_by_mode`（`_str_` → `_text_`）。添加首次 pool 观察。
- **0x080183d0** (`render_jp_text_to_vram_obj`, 2026-05-02): executor 在 v1 再次写出含 `_str_` 的 `render_str_jp_to_vram_obj`，reviewer 以同一理由 R1 扣分（v1 = 35/45），fixer 改为 `render_jp_text_to_vram_obj`。pool 条目晋升为本 feedback。

同一错误在 pool 中存在记录（scope=0x080175f4）后，executor 在下一个函数仍重复此误，说明仅写入 pool 不足以传达，需晋升为 feedback（executor 在 Phase 0 会主动 Read 所有 feedback_*.md）。

**How to apply**:
- **reviewer**: 检查 `proposed_name` 中每个 `_<word>_` / `_<word>` 段，若与以下列表之一匹配（str/ldr/mov/cmp/sub/add/bl/bx/pop/push）且确为缩写而非助记符本意 → R1 扣 0 分，清单项给出对应替换词。
- **fixer**: 替换时优先选语义明确的完整词（`text` 比 `str` 明确，`fetch` 比 `ldr` 明确）；禁止仅改大小写（`Str` 依然混淆）。
- **executor**: 在 Phase 3 命名阶段，写完 `proposed_name` 后逐段检查：将每个 `_` 分隔词与上表比对；若匹配，立即换词，不等 reviewer 指出。特别警惕 `_str_`（最高频误用）。

**First observed**: scope=0x080175f4, date=2026-05-02
**Re-confirmed**: scope=0x080183d0, date=2026-05-02
**Re-confirmed**: scope=0x08105d94, date=2026-05-02 (batch #13; executor wrote `render_game_str_line_to_sprite_vram`; fixer replaced `_str_` → `_string_`)
**Re-confirmed**: scope=0x0801f238+0x0801f25c, date=2026-05-14 (batch #44; sibling pair `copy_game_str_if_raw` + `append_game_str_if_raw`, both `_str_` → `_text_`; notable: sibling pair triggered same collision in same batch — executor must check ALL siblings in a cluster before submission)
**Re-confirmed (extended — `_and_` = ARM AND mnemonic)**: scope=0x0803217c, date=2026-05-16 (batch #70) — executor proposed `reset_zone_slot_and_refs`; `_and_` conflicts with ARM AND instruction mnemonic; reviewer scored R1=0 (dual-verb + ARM mnemonic dual trigger); fix: `clear_zone_slot_chain_refs` (removes `and` entirely). Extension: the word `and` itself is an ARM AND instruction — any function name containing `_and_` (even when connecting a verb and a noun rather than two verbs) is flagged by both the ARM mnemonic collision check and potentially the dual-verb check. The safe policy is to always eliminate `_and_` from function names unless it connects two noun objects (feedback_r1_dual_verb_in_name nuance confirmed); in ambiguous cases (verb + noun) the ARM mnemonic collision alone is sufficient grounds for R1=0.
