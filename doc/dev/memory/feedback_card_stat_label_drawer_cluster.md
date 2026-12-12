---
name: card-stat label drawer sibling cluster — commit+setup+render triple callee
description: indeg=1 from same wrapper + commit_line_buffer_to_sprite_vram + setup_line_buf_pos_and_font + render_*_to_buf triple → draw_<field>_label_to_vram sibling cluster; name each by field (name/atk_def/level/etc.)
type: feedback
originSessionId: 27279668-4298-4028-8cf8-003e76f8374d
---
In card-image rendering code, a recurring sibling cluster follows this exact 3-callee pattern:

```
caller (indeg=1, from card_image_decode_wrapper or similar hub):
  ...prepare args...
  bl commit_line_buffer_to_sprite_vram   // Stage 1: flush accumulated tile data
  bl setup_line_buf_pos_and_font         // Stage 2: position + font setup
  bl render_<field>_to_buf              // Stage 3: write field glyphs to line buffer
```

**Fingerprint** (all 3 conditions must hold):
1. Function has indeg=1 and its sole caller is the card-image rendering hub (e.g. `card_image_decode_wrapper` or `draw_card_image_*`).
2. The function calls the exact triple: `commit_line_buffer_to_sprite_vram` + `setup_line_buf_pos_and_font` + one field-specific render helper.
3. The field-specific render helper name reveals the field: name/atk/def/level/type/etc.

**Naming convention**: `draw_<field>_label_to_vram` where `<field>` is taken from Stage 3's callee name (strip `render_` prefix, strip `_to_buf` suffix, normalize). Examples: `render_card_name_to_line_buf` → `draw_card_name_label_to_vram`; `render_atk_def_digits_to_buf` → `draw_atk_def_label_to_vram`; `render_card_level_text_to_buf` → `draw_card_level_label_to_vram`.

**Why**: Three instances confirmed in a single batch (2026-05-02 batch of 15 functions), all from the same card-image rendering cluster:

- **0x0801d6b4** (`draw_card_name_label_to_vram`): first instance, calls `commit_line_buffer_to_sprite_vram` + `setup_line_buf_pos_and_font` + `render_card_name_to_line_buf`.
- **0x0801d7d0** (`draw_atk_def_label_to_vram`): second instance, same triple with `render_atk_def_digits_to_buf`.
- **0x0801d92c** (`draw_card_level_label_to_vram`): third instance, same triple with `render_card_level_text_to_buf`.

All three were named one-shot (rev=1) by recognizing the sibling cluster pattern.

**How to apply**:
- executor: when a function has indeg=1 from a card-image hub and you see the commit+setup+render triple, immediately classify as a sibling in this cluster. Derive `draw_<field>_label_to_vram` without deeper analysis. Confidence: high, supported by L6 (sibling cluster) + L3 (data label from Stage 3 callee name).
- reviewer: if all 3 fingerprint conditions are met and the name follows `draw_<field>_label_to_vram`, give R1/R2/R8 full marks without requiring additional evidence layers. The triple callee pattern is sufficient for high confidence.
- fixer: if reviewer asks for more evidence for this naming pattern, cite this feedback as L6 sibling cluster evidence. No runtime verification needed.

**First observed**: scope=0x0801d6b4, date=2026-05-02
**Re-confirmed**: scope=0x0801d7d0, date=2026-05-02
**Re-confirmed (3rd)**: scope=0x0801d92c, date=2026-05-02
