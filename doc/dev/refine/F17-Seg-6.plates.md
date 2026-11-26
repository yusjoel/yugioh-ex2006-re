# Refine Plates: F17-Seg-6

6PLATE, 0instruction EOL; 82word EOL见slots. 每条registry现有tuple精确替换, append0. ASCII after文本最多500字符, ABI只保留.

## 080d1088 render_zone_card_list_cursor_oam

- scope: SEGMENT; before name: render_zone_card_anim_oam_frame
- evidence: asm/17_duelfield_pack_frame.s:10749; confidence high
- doc signature only: void render_zone_card_list_cursor_oam(void);
- registry existing tuple line: 6239; exact before/native text在原语before_full_function

```text
Draw zone-card-list selection decorations from packed DuelCtx state. Clamp the effective count to5 and select style from u16+0x2f54 bits12:5. Styles0..3 add an animated selection marker, move either arrow pair by one pixel, or draw the fixed marker at(124,128). Always submit four row-edge arrows at Y52/Y36; there is no zero-control early return. Animation reads gPrng+0x20c. No incoming arguments.
```

## 080d136c render_zone_card_list_entries_oam

- scope: SEGMENT; before name: render_zone_card_anim_oam_with_base
- evidence: asm/17_duelfield_pack_frame.s:11122; confidence high
- doc signature only: void render_zone_card_list_entries_oam(void);
- registry existing tuple line: 6340; exact before/native text在原语before_full_function

```text
Draw two header-icon rows using u16 palette-bank tables, then up to five visible zone-card entries. Refresh selected small images/icons on state bit2. Resolve card visibility and auxiliary membership, draw the zone badge, and cycle enabled effect badges through five ring-cache selections. Even-address mov-pc tables select zone badges and record-marker styles. Draw the readiness marker when check_field_scroll_phase_ready succeeds. No incoming arguments.
```

## 080d1b2c render_zone_card_list_oam

- scope: SEGMENT; before name: render_zone_card_anim_dual_pass
- evidence: asm/17_duelfield_pack_frame.s:11959; confidence high
- doc signature only: void render_zone_card_list_oam(void);
- registry existing tuple line: 6342; exact before/native text在原语before_full_function

```text
Render zone-card-list OAM unless DuelCtx+0x2f51 bit4 is set. Call render_zone_card_list_cursor_oam and render_zone_card_list_entries_oam. Resolve the controlled count from u16+0x2f58 bits12:5 or the packed entry count; when it exceeds5, also call render_zone_card_list_scrollbar_oam. No incoming arguments.
```

## 08094398 dispatch_effect_ctx_slot_by_zone_type

- scope: EXTERNAL_R5; before name: dispatch_effect_ctx_slot_by_zone_type
- evidence: asm/12_equip_activation_scan.s:272; confidence high
- doc signature only: u32 dispatch_effect_ctx_slot_by_zone_type(u32 record_index);
- registry existing tuple line: 6330; exact before/native text在原语before_full_function

```text
Return decoration flags for a zone-record index. Read its word at gEquipLpZoneEntryBase+4*index and zone type from the u16 table at base+0x400. Types0xb..0xf select the initial low flag through an even-address mov-pc table; other types start with bit0. Add flags from card properties and player/zone eligibility tests. Called by render_zone_card_list_entries_oam. No external stores.
```

## 080d25e0 check_field_scroll_phase_ready

- scope: EXTERNAL_R5; before name: check_field_scroll_phase_ready
- evidence: asm/17_duelfield_pack_frame.s:12627; confidence high
- doc signature only: u32 check_field_scroll_phase_ready(void);
- registry existing tuple line: 6149; exact before/native text在原语before_full_function

```text
Return list-scroll readiness from phase=u32[gEquipEffectZoneBase+4]. Phase0 or phase>71 returns1; phases1..5 return0. Phases6..38 return whether the u8 auxiliary count at DuelCtx+0x2e40 is at least get_clamped_tile_row_count(); phases39..71 return whether that count is nonzero. Used by render_zone_card_list_entries_oam for its fixed readiness marker. Read-only.
```

## 080d2ef4 tick_zone_card_list_view

- scope: EXTERNAL_R5; before name: tick_zone_card_list_view
- evidence: asm/17_duelfield_pack_frame.s:13218; confidence high
- doc signature only: u32 tick_zone_card_list_view(void);
- registry existing tuple line: 6458; exact before/native text在原语before_full_function

```text
Advance the zone-card-list view using packed DuelCtx selectors and effective entry count. Dispatch animation/detail subroutines, clear completed selector bits, and signal completed transitions. The rendering path calls render_zone_card_list_oam; style1 also invokes advance_zone_card_anim. Remaining branches handle list interaction and state-machine work through shared frame exits. No incoming arguments. Return frame-completion status through shared exits.
```
