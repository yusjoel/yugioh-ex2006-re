#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
初始卡组 (Starter Deck) 导出脚本

从 roms/2343.gba 导出 ROM 0x1E5F884 ~ 0x1E5F8EA 区域：
40 项卡牌、10 项按键历史比对值和一个尾随零半字，共 102 字节 (0x66)。

格式: 卡牌 SO 编码和按键掩码均为小端半字。

输出:
  data/starter-deck.s

来源文档: doc/um06-deck-modification-tool/starter-opponent-paste-tool.md
"""

import os
import re
import struct
import sys

ROM_PATH = 'roms/2343.gba'
ASM_OUT = 'data/starter-deck.s'

REGION_START = 0x1E5F884
DECK_ENTRIES = 40
KEY_SEQUENCE_LENGTH = 10
NAME_COL_WIDTH = 46


def load_card_info(project_root):
    """从 doc/um06-deck-modification-tool/data.md 读 slot_id → (name_en, passcode)。"""
    path = os.path.join(project_root, 'doc/um06-deck-modification-tool/data.md')
    mapping = {}
    pattern = re.compile(
        r'\|\s*(\d{7,9})\s*\|([^|]+)\|[^|]*\|\s*([0-9A-Fa-f]{4})\s*\|'
    )
    with open(path, encoding='utf-8') as f:
        for line in f:
            m = pattern.match(line)
            if m:
                pw      = m.group(1)
                name    = m.group(2).strip()
                slot_id = int(m.group(3), 16)
                mapping[slot_id] = (name, pw)
    return mapping


def fmt_card(so_code, card_info):
    info = card_info.get(so_code)
    if info:
        name, pw = info
        pw_str = pw.zfill(8) if pw else '?'
    else:
        name = f'SO=0x{so_code:04X}'
        pw_str = '?'
    return (f'    deck_card {so_code:>5d}    '
            f'@ {name:<{NAME_COL_WIDTH}s}(密码: {pw_str})')


def generate_asm(rom, card_info):
    entries = []
    for i in range(DECK_ENTRIES):
        so_code = struct.unpack_from('<H', rom, REGION_START + i * 2)[0]
        entries.append(so_code)
    sequence_offset = REGION_START + DECK_ENTRIES * 2
    keys = struct.unpack_from(f'<{KEY_SEQUENCE_LENGTH}H', rom, sequence_offset)
    tail_offset = sequence_offset + KEY_SEQUENCE_LENGTH * 2
    tail = struct.unpack_from('<H', rom, tail_offset)[0]
    if tail != 0:
        raise RuntimeError(f'Expected 0x0000 after the key sequence at 0x{tail_offset:X}, got 0x{tail:04X}')

    total_bytes = (DECK_ENTRIES + KEY_SEQUENCE_LENGTH + 1) * 2

    lines = []
    lines.append('@ =============================================================================')
    lines.append('@ 初始卡组和输入历史比对值')
    lines.append(f'@ ROM偏移: 0x{REGION_START:X} - 0x{REGION_START + total_bytes - 1:X}'
                 f'（共 {total_bytes} 字节）')
    lines.append('@')
    lines.append('@ 前 40 个半字为 SO 编码，后 10 个半字为按键掩码，末尾保留零半字')
    lines.append('@ 重复相同 so_code 表示多张副本')
    lines.append('@')
    lines.append('@ 来源文档: doc/um06-deck-modification-tool/starter-opponent-paste-tool.md')
    lines.append('@ 由 tools/rom-export/export_starter_deck.py 生成')
    lines.append('@ =============================================================================')
    lines.append('')
    lines.append('starter_deck:')
    for so_code in entries:
        lines.append(fmt_card(so_code, card_info))
    lines.append('')
    lines.append('input_history_secret_sequence:')
    for start in range(0, KEY_SEQUENCE_LENGTH, 5):
        lines.append('    .hword ' + ', '.join(f'0x{key:04x}' for key in keys[start:start + 5]))
    lines.append('    .hword 0')
    return '\n'.join(lines) + '\n'


def main():
    script_dir = os.path.dirname(os.path.abspath(__file__))
    project_root = os.path.dirname(os.path.dirname(script_dir))
    os.chdir(project_root)

    if not os.path.exists(ROM_PATH):
        print(f'ERROR: {ROM_PATH} not found', file=sys.stderr)
        sys.exit(1)

    rom = open(ROM_PATH, 'rb').read()
    card_info = load_card_info(project_root)
    print(f'卡名/密码映射: {len(card_info)} 条')

    asm = generate_asm(rom, card_info)
    with open(ASM_OUT, 'w', encoding='utf-8') as f:
        f.write(asm)
    print(f'汇编文件: {ASM_OUT}  ({len(asm)} bytes)')
    print('完成。')


if __name__ == '__main__':
    main()
