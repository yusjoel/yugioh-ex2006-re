# F17-Seg-2 PLATE计划

15份均ASCII且长度<=500。14段内完整重写, 1段外只替换一个旧函数名。签名仅为文档说明; 现有native Function完整元数据、body、ABI均保持。完整before文本和Full Function DTO见机器原语plates。

## 080CCEB8 init_coin_side_choice_dialog

- scope: SEGMENT; length: 271; confidence: high。
- signature doc: `void init_coin_side_choice_dialog(void);`
- Heads/Tails语言字符串与1x1箭头证明coin; 清零byte_count由callee逐2字节递减。
- source: asm/17_duelfield_pack_frame.s:2092 @ 080cceb8

```text
Clear0x4000 bytes of OBJ text tiles and load the coin-choice arrow. When the master state is0, copy localized Heads and Tails to gFontState+0x201/+0x401 using gSettings low3 bits. Set display mode8. No inputs; text is staged in EWRAM and tiles at0x06014000 are OBJ tiles.
```

## 080CCFE4 render_coin_side_choice_text_tiles

- scope: SEGMENT; length: 307; confidence: high。
- signature doc: `void render_coin_side_choice_text_tiles(void);`
- 三段文本缓冲和+a04缓存Y; 目标为OBJ。
- source: asm/17_duelfield_pack_frame.s:2252 @ 080ccfe4

```text
Render the localized prompt and staged Heads/Tails options into the line buffer, using gSettings and font_jp_base_table. Cache option Y coordinates relative to gFontState+0xa04, update the dialog row count, and upload text tiles to OBJ VRAM0x06014000. No inputs; the string renderer returns the next line Y.
```

## 080CD0DC render_coin_side_choice_cursor

- scope: SEGMENT; length: 219; confidence: high。
- signature doc: `void render_coin_side_choice_cursor(void);`
- mode8和箭头图形、Y表索引证明光标。
- source: asm/17_duelfield_pack_frame.s:2378 @ 080cd0dc

```text
Draw the coin-choice arrow (OBJ tile0x60) at X52 and the cached Y for u16[gFontState+0xa14], adjusted for the centered dialog frame. Draw only while bits2:1 of gFontState+0xa1b are0 or1. No inputs; writes one OAM entry.
```

## 080CD138 tick_coin_side_choice_dialog

- scope: SEGMENT; length: 313; confidence: high。
- signature doc: `int tick_coin_side_choice_dialog(void);`
- UP/DOWN切0/1; A写1-ordinal; B不完成; timer比较旧值。
- source: asm/17_duelfield_pack_frame.s:2427 @ 080cd138

```text
Draw the centered dialog frame and tick the coin choice. In phase0, UP/DOWN toggles Heads/Tails; A writes1-selected_ordinal to gP1LifePoints+0x1d40 and enters confirmation phase1. B only requests feedback. Phase1 advances the packed timer and returns1 when its old value exceeds31; other paths return0. No inputs.
```

## 080CD250 init_dice_face_choice_dialog

- scope: SEGMENT; length: 312; confidence: high。
- signature doc: `void init_dice_face_choice_dialog(unsigned packed_choices);`
- r0高低16写enabled mask和required count; 六骰面图形核准。
- source: asm/17_duelfield_pack_frame.s:2572 @ 080cd250

```text
r0 low16 is the required dice-choice count; high16 supplies enabled face bits1..6. Clear0x4000 OBJ text bytes, load the dice palette into OBJ bank3, six face tiles, the saved-choice marker and the cursor tile. In master state0, store both arguments, count enabled faces in packed bits11:4, and set display mode9.
```

## 080CD33C render_dice_face_choice_text_tiles

- scope: SEGMENT; length: 304; confidence: high。
- signature doc: `void render_dice_face_choice_text_tiles(void);`
- 全局prompt及text base+1, 不是card_id参数。
- source: asm/17_duelfield_pack_frame.s:2691 @ 080cd33c

```text
Render the localized dice-choice prompt from gFontState+1 and upload the line buffer to OBJ text VRAM0x06014000. Cache the choice row Y, advance the selection nibble until its enabled face bit is set, and store the dialog row count. No inputs. Text-base offsets refer to gFontState fields one byte later.
```

## 080CD454 render_dice_face_choice_oam

- scope: SEGMENT; length: 291; confidence: high。
- signature doc: `void render_dice_face_choice_oam(void);`
- bits1..6和六骰面以及首选marker吻合。
- source: asm/17_duelfield_pack_frame.s:2835 @ 080cd454

```text
Draw enabled die faces1..6 with OBJ palette3, starting at tile0x29e. Space N faces across184 pixels using42+184/(2*N) and184/N. Draw four corner cursor tiles0x60 during the cursor phases; if a first choice is saved and more than one is required, draw marker tile0x35a. No inputs; writes OAM.
```

## 080CD5EC tick_dice_face_choice_dialog

- scope: SEGMENT; length: 377; confidence: high。
- signature doc: `int tick_dice_face_choice_dialog(void);`
- 原码比较saved_face与ordinal+1; 结果保留sentinel参与位运算。
- source: asm/17_duelfield_pack_frame.s:3037 @ 080cd5ec

```text
Tick the dice-choice dialog and draw its frame. LEFT/RIGHT cycles enabled faces and the visible ordinal. A adds a choice or undoes the stored one; B undoes an existing choice or requests feedback. At the required count, write (1<<saved_face)|(1<<current_face) to gP1LifePoints+0x1d40 and enter phase1. Return1 only after the old packed confirmation timer exceeds31; otherwise0.
```

## 080CD870 render_message_dialog_text_tiles

- scope: SEGMENT; length: 303; confidence: high。
- signature doc: `void render_message_dialog_text_tiles(void);`
- 缓存endY-1每次写入text+0xa03=font+0xa04; 只有rowcount受master0门控。
- source: asm/17_duelfield_pack_frame.s:3379 @ 080cd870

```text
Render a localized message from gFontState+1 using gSettings and font_jp_base_table. Cache its end Y minus1 at font+0xa04 and upload the line buffer to OBJ text VRAM0x06014000. In master state0 initialize the row count. No inputs. Text-relative offsets0xa16/0xa17 read master bytes at font+0xa17/+0xa18.
```

## 080CD94C tick_message_dialog_acknowledgement

- scope: SEGMENT; length: 227; confidence: high。
- signature doc: `int tick_message_dialog_acknowledgement(void);`
- A/B任一即时确认; 无卡片flag筛选。
- source: asm/17_duelfield_pack_frame.s:3492 @ 080cd94c

```text
Draw the centered message frame from the global row count. Read key bits A/B at gPrng+0x148; if either is pressed, call sync_state_and_init_sprite(0x24) and return1. Otherwise return0. No inputs; no selection result is written.
```

## 080CD9A0 init_duel_phase_choice_dialog

- scope: SEGMENT; length: 286; confidence: high。
- signature doc: `void init_duel_phase_choice_dialog(unsigned enabled_phase_bits);`
- 六阶段图形、18x3上传、r0低8 bits0..5吻合。
- source: asm/17_duelfield_pack_frame.s:3538 @ 080cd9a0

```text
r0 low8 supplies enabled DP/SP/M1/BP/M2/EP bits0..5. Clear0x4000 OBJ text bytes, copy the18x3 phase-icon tiles to0x06013000, load their32-byte palette into OBJ bank6, and copy one cursor tile. In master state0 store the enabled bits and count them in packed bits11:4. Set display mode4.
```

## 080CDA6C render_duel_phase_choice_text_tiles

- scope: SEGMENT; length: 294; confidence: high。
- signature doc: `void render_duel_phase_choice_text_tiles(void);`
- master0初始化selection和rowcount; 返回nextY。
- source: asm/17_duelfield_pack_frame.s:3642 @ 080cda6c

```text
Render the localized phase-choice prompt from gFontState+1 into OBJ text VRAM0x06014000. In master state0 cache the option row Y, find the first enabled phase in the selection nibble, and initialize the row count. No inputs. Text-buffer-relative state offsets differ by1 from font-base offsets.
```

## 080CDBA8 render_duel_phase_choice_oam

- scope: SEGMENT; length: 298; confidence: high。
- signature doc: `void render_duel_phase_choice_oam(void);`
- 阶段图形、bits0..5和4piece几何吻合。
- source: asm/17_duelfield_pack_frame.s:3805 @ 080cdba8

```text
Draw enabled DP/SP/M1/BP/M2/EP icons with OBJ palette6. Space N enabled phases across200 pixels using28+200/(2*N) and200/N. Each24x24 icon uses four OAM pieces from the18x3 tile sheet. Draw four corner cursor tiles0x60 during the cursor phases, with a pulse offset from gPrng+0x20c bit4. No inputs.
```

## 080CDD70 tick_duel_phase_choice_dialog

- scope: SEGMENT; length: 347; confidence: high。
- signature doc: `int tick_duel_phase_choice_dialog(void);`
- 0..5环形选择及B读取当前phase; +1d40为选择结果。
- source: asm/17_duelfield_pack_frame.s:4028 @ 080cdd70

```text
Tick the phase-choice dialog and draw its frame. LEFT/RIGHT cycles enabled phases and the visible ordinal. A writes the selected phase to gP1LifePoints+0x1d40 and enters phase1; return1 after the old packed timer exceeds31. B accepts the current phase from+0x1cf4 only if enabled, writes it to+0x1d40 and returns1 immediately; other paths return0.
```

## 080D03B0 init_choice_label_vram_case1

- scope: R5_EXTERNAL_SUBSTRING_ONLY; length: 331; confidence: high。
- signature doc: `PRESERVE_NATIVE_SIGNATURE; NO_OUT_OF_SEGMENT_SEMANTIC_REWRITE`
- 只替换旧函数名, 后段语义按地址序处理。
- source: tools/ghidra-labeling/RenameKnownFunctions.py:4467, tools/ghidra-labeling/RenameKnownFunctions.py:4472

```text
Initialize BG tile VRAM for choice label display variant case 1 (first option). Writes tile map entries for the first choice label position in the card choice UI. No APCS params; reads choice_display_state from globals. Returns void. Side effects: BG map VRAM written for choice label case 1. Sibling: init_coin_side_choice_dialog.
```

## R5 caller instruction EOL

### 080C7B68

```text
Display modes0,12,13: call render_message_dialog_text_tiles.
```

### 080C7B80

```text
Display modes4: call render_duel_phase_choice_text_tiles.
```

### 080C7B92

```text
Display modes8: call render_coin_side_choice_text_tiles.
```

### 080C7B98

```text
Display modes9: call render_dice_face_choice_text_tiles.
```

