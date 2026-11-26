# F17-Seg-8 PLATE与签名文档

11条PLATE全部ASCII且不超过500字符。签名为DOC_ONLY, 不改变任何native ABI、参数存储、返回类型、Function body或no-return标记。三个共享出口的父栈约定必须保留。

## 080d2ef4 tick_zone_card_list_view

- Before name: `tick_zone_card_list_view`.
- Signature documentation: `u32 tick_zone_card_list_view(void);`.
- After text: 478 ASCII characters.

```text
Tick the zone-card list using up to five effective entries. Packed mode4/5/6 delegates field-view/info-page/description transitions; mode1 invokes tick_zone_card_list_filter_and_exit_frame, mode2 ticks the list state machine, and mode3 confirms auxiliary selections. Mode0 handles input, scrolls original/filtered lists, opens card views and edits auxiliary membership. Busy exits return0; normal shared exits return1. No incoming arguments; shared exit stubs unwind this frame.
```

## 080d3820 tick_zone_card_list_filter_and_exit_frame

- Before name: `advance_zone_card_anim`.
- Signature documentation: `DOC_ONLY shared parent-frame exit; native ABI unchanged.`.
- After text: 312 ASCII characters.

```text
Call tick_zone_card_list_filter_input, then branch to exit_zone_tick_frame with r0 unchanged. Uses the existing tick_zone_card_list_view stack frame and does not create a local frame. The exit returns directly to the parent function caller; it does not resume at the local BL continuation. No incoming arguments.
```

## 080d3826 signal_zone_tick_done

- Before name: `signal_zone_tick_done`.
- Signature documentation: `DOC_ONLY shared parent-frame exit; native ABI unchanged.`.
- After text: 288 ASCII characters.

```text
Set r0=1 and fall through to exit_zone_tick_frame. Both B and BL sites in tick_zone_card_list_view enter this shared exit with the parent saved r4-r7 and LR on the stack. Return directly to the parent function caller; a BL entry does not resume at its next instruction. No local prologue.
```

## 080d3828 exit_zone_tick_frame

- Before name: `exit_zone_tick_frame`.
- Signature documentation: `DOC_ONLY shared parent-frame exit; native ABI unchanged.`.
- After text: 332 ASCII characters.

```text
Pop the parent tick_zone_card_list_view saved r4-r7, pop its saved return address into r1, then bx r1 with r0 unchanged. This shared frame exit is entered by B/BL in the parent, by fallthrough from signal_zone_tick_done, and by the filter wrapper tail branch. It has no local prologue and does not return to a local BL continuation.
```

## 080d3830 render_zone_card_list_entry_name_or_icon

- Before name: `render_zone_slot_card_icon_tile`.
- Signature documentation: `void render_zone_card_list_entry_name_or_icon(s32 entry_index);`.
- After text: 453 ASCII characters.

```text
Render one list entry from the original/filtered index arrays. Use entry_index mod5 as the cache row and clear4x2 OBJ tiles. Style0/1 draws a localized name within32px, shortening long names to2JP or4nonJP glyphs. Style6 draws an attribute icon; style7 draws a race or nonzero Spell/Trap subtype icon. Copy icon palettes to OBJbank3+row and icon tiles into the right2x2 area. Other styles leave the cleared row. No visibility check or meaningful return.
```

## 080d3b6c compare_zone_slot_visibility_pair

- Before name: `compare_zone_slot_visibility_pair`.
- Signature documentation: `s32 compare_zone_slot_visibility_pair(u16 first_record_index, u16 second_record_index);`.
- After text: 343 ASCII characters.

```text
Compare two u16 zone-record indices. A hidden first card according to should_hide_zone_list_card returns1 immediately, including when both are hidden. A hidden second card returns-1. Otherwise read each record first word as cardID and use current language to select one of six u16 card_name_sort_keys; return first key minus second. Read-only.
```

## 080d3bf0 compare_zone_slot_stat_with_type_alt

- Before name: `compare_zone_slot_stat_with_type_alt`.
- Signature documentation: `s32 compare_zone_slot_stat_with_type_alt(u16 first_record_index, u16 second_record_index);`.
- After text: 240 ASCII characters.

```text
Compare two u16 zone-record indices by signed record+0x14 ATK keys. A hidden card uses key-4; otherwise race0x16/0x17 replaces its key with-2/-3. Return second key minus first. Record copies and key arrays are stack-local; no global writes.
```

## 080d3c8c compare_zone_slot_card_stat_pair

- Before name: `compare_zone_slot_card_stat_pair`.
- Signature documentation: `s32 compare_zone_slot_card_stat_pair(u16 first_record_index, u16 second_record_index);`.
- After text: 240 ASCII characters.

```text
Compare two u16 zone-record indices by signed record+0x18 DEF keys. A hidden card uses key-4; otherwise race0x16/0x17 replaces its key with-2/-3. Return second key minus first. Record copies and key arrays are stack-local; no global writes.
```

## 080d3d28 compare_zone_slot_card_stat_pair_alt

- Before name: `compare_zone_slot_card_stat_pair_alt`.
- Signature documentation: `s32 compare_zone_slot_card_stat_pair_alt(u16 first_record_index, u16 second_record_index);`.
- After text: 235 ASCII characters.

```text
Compare two u16 zone-record indices by record+0x10 level keys. A hidden card uses key-4; otherwise race0x16/0x17 replaces its key with-1/-2. Return second key minus first. Record copies and key arrays are stack-local; no global writes.
```

## 080d3dc4 compare_zone_list_card_categories

- Before name: `compare_zone_slot_card_stat_pair_win`.
- Signature documentation: `s32 compare_zone_list_card_categories(u16 first_record_index, u16 second_record_index);`.
- After text: 280 ASCII characters.

```text
Compare two u16 zone-record indices by category. Hidden records use key9; visible records use card_subtype_category_table indexed by the u16 subtype at card_stats_table+22*record.cardID+16. Return first category key minus second. Both key values are stack-local; no global writes.
```

## 080f37d4 write_line_buf_to_bg_tile_vram

- Before name: `write_line_buf_to_bg_tile_vram`.
- Signature documentation: `void write_line_buf_to_bg_tile_vram(void *tile_destination, u32 color_parameter);`.
- After text: 448 ASCII characters.

```text
Write gFontJpCtx tile data to destination r0 using context width/height and destination row stride0x400. Normal mode packs nonzero source pixels into4bpp; u16(r1)&15 fills each halfword when nonzero, while zero leaves background pixels intact. Context flagbit7 at+0x14 selects the alternate writer: each nonzero source byte replaces the corresponding destination byte using the low/high bytes ofu16(r1), even when zero. Incoming r2 is not consumed.
```

