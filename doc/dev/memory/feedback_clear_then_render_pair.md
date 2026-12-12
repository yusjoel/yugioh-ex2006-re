---
name: clear-then-render 连续调用对是 GBA OBJ UI 渲染惯用法
description: 同一 caller 以相同 tile_idx 连续调用 zero/clear 函数再调用 render/draw 函数，构成"先清零后渲染"的 GBA OBJ tile 刷新惯用法，可作独立 L6 调用图证据
type: feedback
originSessionId: 88a4beba-8248-4a2b-b514-7a786b7dd45d
---
在 GBA OBJ VRAM 刷新场景中，反复出现以下调用序列：

```
caller:
  r0 = tile_idx
  r1 = tile_count
  bl zero_obj_vram_tiles        // 清零 OBJ VRAM 中对应 tile 段
  ...（设置渲染参数）...
  bl render_jp_text_to_vram_obj // 将新字形写入同一 tile 段
```

特征：
1. 两个 callee 被**同一 caller** 连续调用（中间最多夹几条参数准备指令）。
2. 两个 callee 的**首参（tile_idx）相同**，指向同一块 OBJ VRAM 瓦片区。
3. 第一个 callee 含 `zero_` / `clear_` / `init_` 语义；第二个含 `render_` / `draw_` / `write_` 语义。

语义解读：第一步清除旧字形残留，第二步写入新字形，两步合并为一次无撕裂的 OBJ tile 刷新。这是防止 OBJ VRAM 可见撕裂的标准 GBA UI 双步渲染惯用法。

**Why**: 两次独立复现，均在名字输入 / 假名选择界面的 OBJ tile 刷新路径上：

- **0x08018400** (`zero_obj_vram_tiles`)：首次观察到 clear-then-render 对（被未命名 caller 以相同 tile_idx 连续调用），识别出 clear 一侧的语义。
- **0x08018774** (`refresh_selected_char_obj_tile`)：函数体内部调用 `zero_obj_vram_tiles(tile_idx, 34)` 再调用 `render_jp_text_to_vram_obj(state_ptr, tile_idx, 17, 2)`，首参 tile_idx 相同，clear-then-render 对在单函数内部复现，确认此模式是通用 OBJ tile 刷新惯用法。

**How to apply**:
- reviewer: 若 proposal 的 plate comment 或副作用段描述了"清零 + 渲染"序列但未点名 clear-then-render 惯用法，可在 R5 或 R8 提示补充。该模式一旦命名即可简化 plate 叙述（无需重解释为什么要先清零）。
- fixer: 遇到 zero_/clear_ 与 render_/draw_ 成对调用且首参相同时，在 plate comment 中标注"clear-then-render OBJ tile 刷新惯用法"，并在 R8 置信度证据中引用本 feedback 作为 L6 调用图证据。
- executor: 分析 caller 调用序列时，若检测到以上三特征（同 caller + 相同 tile_idx + clear/render 语义对），直接将此模式归为 L6 证据，提升置信度；无需为"为什么要先清零"单独建模。

**First observed**: scope=0x08018400, date=2026-05-02
**Re-confirmed**: scope=0x08018774, date=2026-05-02
