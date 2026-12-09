#!/usr/bin/env python3
"""
一键从 ROM 导出全部构建所需的 data/*.s 和 graphics/* 资产, 并刷新 text/ UTF-8 源.

用法:
    python tools/rom-export/export_all.py

流程:
- Step 1-3: ROM → data/*.s, graphics/*, fs/*, fs-decompressed/*
- Step 4:   data/<text-dataset>.s → text/<text-dataset>/*.txt (UTF-8 源, 刷新)
            ⚠ 覆盖 text/ 当前内容; 若已手编辑 text/ 文件, 跑前先备份.
- Step 5:   text/<text-dataset>/*.txt → data/<text-dataset>.s (重编码 = build 流程)
            验证 text/ ↔ data/ 闭环 (此步等价 build.bat 的 encoder 部分).

注意事项:
- export_card_data.py 必须最先跑（生成 card-names.s，其他 7 个脚本依赖它）。
- 其余脚本相互独立，按稳定顺序执行。
- Step 4/5 只读取已人工校对的 codetable.json 和三个 dataset 的 char_to_idx.json.
- 最终字符表是权威输入，禁止在导出/构建中重建或改写；OCR 和卡名参考 CSV 不参与构建.
- Step 5 跑完后 data/<text-dataset>.s 应与 Step 1-3 的输出 byte-identical.
"""

import importlib.util
import json
import os
import sys
import time

EXIT_FAILED = 1
EXIT_MISSING_INPUT = 2
EXIT_NOT_RUN = 3

FINAL_CHARACTER_TABLES = (
    'tools/jp-decode/codetable.json',
    'tools/card-desc/char_to_idx.json',
    'tools/card-names/char_to_idx.json',
    'tools/game-strings/char_to_idx.json',
)

# 按依赖顺序执行 — (路径前缀, 脚本名) 形式; 路径前缀以 tools/ 为根
# None = tools/rom-export/, 其他值 = tools/<dir>/
EXPORT_PIPELINE = [
    # Step 1: 前置依赖（card-names.s 是后续 7 个脚本的输入）
    (None, 'export_card_data.py'),              # data/card-names.s (名字池 + 指针表) + card-stats.s

    # Step 2: 独立脚本（只读 ROM）
    (None, 'export_gfx.py'),                    # graphics/{opponents,icons,duel-field}/*
    (None, 'export_card_passcodes.py'),         # data/card-passcodes.s（加密密码表, 2098×u32, LCG-XOR）
    (None, 'export_card_descriptions.py'),      # data/card-descriptions.s (merged: ET + special + offset table + anchors)
    (None, 'export_game_strings.py'),           # data/game-strings-{en,de,fr,it,es}.s
    (None, 'export_file_paths.py'),             # data/file-paths.s
    (None, 'export_demo_exodia_resources.py'),  # data/demo-exodia-resources.s (demo/exodia 资源块, 从 0x1E317B4 blob 切出)
    (None, 'export_fs_tables.py'),              # data/fs-tables.s
    (None, 'export_fs_files.py'),               # fs/<orig path> + data/fs-payload.s（338 个 FS 文件）
    (None, 'export_nns_unpacked.py'),           # fs-decompressed/**/*.{nanr,ncer,ncgr,nclr}（63 个解压 NNS）
    (None, 'export_lz5bg_unpacked.py'),         # fs-decompressed/**/*.gbtn（26 个解压 NTBG BG 容器）
    (None, 'render_gbtn.py'),                   # graphics/images/gbtn-previews/**/*.png（26 个 .gbtn BG 层预览）
    (None, 'export_nns_parsed.py'),             # graphics/fs-nns/*.{json,png} (NNS parser + palette/tile PNG)
    (None, 'export_fs_ui_name_pass.py'),        # graphics/images/fs-ui/name_*, pass_* (cell 合成)
    (None, 'export_fs_ui_demos.py'),            # graphics/images/fs-ui/demo_* (cutscene cells + NANR 关键帧)
    (None, 'export_fs_ui_titles.py'),           # graphics/images/fs-ui/title_<lang>_* (6 语言 OBJ 层)
    (None, 'export_duel_puzzles_v2.py'),        # data/duel-puzzles-v2.s（35 个决斗谜题，结构化 INI 文本）
    (None, 'export_ydc_structured.py'),         # data/ydc-all.s + ydc-index.json（215 个 .ydc 头部+体+尾结构化）
    (None, 'export_font.py'),                   # data/font.s + graphics/font/*
    (None, 'export_font_jp.py'),                # graphics/{bin,images}/font-jp/* (4 charset 变体)
    (None, 'export_pack_banners.py'),           # data/pack-banners.s + graphics/pack-banners/*
    (None, 'export_card_mini_frame.py'),        # data/card-mini-frame{,-palette}.s + graphics/{bin,images}/card-mini-frame/*
    (None, 'export_card_medium_frame.py'),      # data/card-medium-frame.s + graphics/{bin,images}/card-medium-frame/*
    (None, 'export_ui_sheets.py'),              # graphics/{bin,images}/ui-misc/* (HUD/state/switch sheets + aux palettes)
    (None, 'export_deck_strings.py'),           # data/game-strings-ja.s

    # Step 3: 依赖 card-names.s 的脚本
    (None, 'export_card_images.py'),            # data/card-image-* + cards-ids-array.s + graphics/card-images-rom/
    (None, 'export_pack_card_lists.py'),        # data/pack-card-lists.s
    (None, 'export_banlists.py'),               # data/banlists.s
    (None, 'export_main_menu.py'),              # data/main-menu.s (主菜单 page table + sub-rows)
    (None, 'export_post_banlists_tables.py'),   # data/post-banlists-tables.s (level_signature + font_jp_dim/base/stride)
    (None, 'export_starter_deck.py'),           # data/starter-deck.s
    (None, 'export_struct_decks.py'),           # data/struct-decks.s
    (None, 'export_opponent_card_values.py'),   # data/opponent-card-values.s
    (None, 'export_ui_tile_blocks.py'),         # data/lang-select-tiles.s + graphics/bin|images/lang-select/
    (None, 'export_boot_ui_gfx.py'),            # data/boot-ui-gfx.s + graphics/bin|images/boot-ui/ (0xDE30..0x13510 灰度)

    # Step 4: data/<text-dataset>.s → text/<text-dataset>/*.txt (UTF-8 源, 刷新)
    # ⚠ 覆盖 text/ 现内容; 编辑过 text/ 的话先备份再跑
    ('card-desc',    'decode_s_to_txt.py'),     # text/card-desc/{ja,en,de,fr,it,es}.txt
    ('card-desc',    'extract_pointer_table.py'),# text/card-desc/pointer-table.txt
    ('card-names',   'decode_s_to_txt.py'),     # text/card-names/{ja,en,de,fr,it,es}.txt + pointer-table.txt
    ('game-strings', 'decode_s_to_txt.py'),     # text/game-strings/ja.txt

    # Step 5: text/<text-dataset>/*.txt → data/<text-dataset>.s (重编码闭环, 等价 build.bat encoder)
    # 跑完后 data/*.s 与 Step 1-3 的输出应 byte-identical
    # 直接使用人工校对后的最终字符表，不运行历史建表/自动修正脚本。
    ('card-desc',    'encode_txt_to_s.py'),           # data/card-descriptions.s
    ('card-names',   'encode_txt_to_s.py'),           # data/card-names.s
    ('game-strings', 'encode_txt_to_s.py'),           # data/game-strings-ja.s
    ('game-strings', 'build_pointer_table.py'),       # data/game-strings-pointer-table.s (master 表 1651 行)
    ('game-strings', 'build_remap_table.py'),         # data/game-strings-remap-table.s (ID->row 表 1651 u16)
]


def read_final_character_tables(project_root):
    """只读检查最终字符表，并保存原始字节供导出结束时核对。"""
    tables = {}
    for relative_path in FINAL_CHARACTER_TABLES:
        try:
            with open(os.path.join(project_root, relative_path), 'rb') as stream:
                raw = stream.read()
            value = json.loads(raw)
            if not isinstance(value, dict) or not value:
                raise ValueError('字符表必须是非空 JSON 对象')
        except (OSError, ValueError) as exc:
            raise SystemExit(
                f'ERROR: 无法读取人工校对后的最终字符表 {relative_path}: {exc}\n'
                '请恢复已确认的最终文件；不要运行建表脚本。'
            ) from exc
        tables[relative_path] = raw
    return tables


def run_script(tools_dir, subdir, name):
    """动态导入并执行脚本的 main(). 若脚本无 main(), 则按顶层模块直接 exec_module
    (适用于 decode_s_to_txt 等顶层语句脚本)."""
    if subdir is None:
        path = os.path.join(tools_dir, 'rom-export', name)
    else:
        path = os.path.join(tools_dir, subdir, name)
    if not os.path.exists(path):
        raise FileNotFoundError(path)

    spec = importlib.util.spec_from_file_location(name.replace('.py', ''), path)
    mod = importlib.util.module_from_spec(spec)
    try:
        spec.loader.exec_module(mod)
        if hasattr(mod, 'main'):
            result = mod.main()
            if result is False or (isinstance(result, int) and not isinstance(result, bool) and result != 0):
                raise RuntimeError(f'{name} returned failure: {result!r}')
    except SystemExit as exc:
        # 子脚本即使 exit(0)，也不能中断总入口并冒充全部执行完成。
        raise RuntimeError(f'{name} exited before pipeline completion: {exc.code!r}') from exc
    # 顶层语句脚本 (如 decode_s_to_txt.py) 在 exec_module 时已运行
    return True


def main():
    script_dir = os.path.dirname(os.path.abspath(__file__))  # tools/rom-export
    tools_dir = os.path.dirname(script_dir)                  # tools
    project_root = os.path.dirname(tools_dir)                # 项目根
    os.chdir(project_root)

    rom_path = 'roms/2343.gba'
    if not os.path.exists(rom_path):
        print(f'[MISSING_INPUT] {rom_path}; executed=0/{len(EXPORT_PIPELINE)}', file=sys.stderr)
        return EXIT_MISSING_INPUT

    if not EXPORT_PIPELINE:
        print('[NOT_RUN] 导出流水线为空; executed=0/0', file=sys.stderr)
        return EXIT_NOT_RUN
    paths = [os.path.join(tools_dir, subdir or 'rom-export', name)
             for subdir, name in EXPORT_PIPELINE]
    missing = [path for path in paths if not os.path.isfile(path) or os.path.getsize(path) == 0]
    if missing or len(set(paths)) != len(paths):
        print(f'[MISSING_INPUT] 子脚本缺失、为空或重复; executed=0/{len(paths)}', file=sys.stderr)
        for path in missing:
            print('  ' + path, file=sys.stderr)
        return EXIT_MISSING_INPUT
    try:
        final_tables = read_final_character_tables(project_root)
    except SystemExit as exc:
        print(f'[MISSING_INPUT] {exc}; executed=0/{len(paths)}', file=sys.stderr)
        return EXIT_MISSING_INPUT

    os.makedirs('data', exist_ok=True)
    os.makedirs('graphics', exist_ok=True)
    os.makedirs('text', exist_ok=True)

    print('=' * 60)
    print('  ROM 资产全量导出')
    print('=' * 60)

    t0 = time.time()
    ok = 0
    for index, (subdir, name) in enumerate(EXPORT_PIPELINE, 1):
        label = f'{subdir}/{name}' if subdir else name
        print(f'\n{"─" * 60}')
        print(f'  [{index}/{len(EXPORT_PIPELINE)}] {label}')
        print(f'{"─" * 60}')
        os.chdir(project_root)  # 保险：每个脚本前 chdir 回根
        try:
            if run_script(tools_dir, subdir, name) is not True:
                raise RuntimeError(f'{label} 未完成')
            ok += 1
        except Exception as exc:
            print(f'[FAILED] {label}: {exc}; executed={ok}/{len(paths)}', file=sys.stderr)
            return EXIT_FAILED

    if ok != len(EXPORT_PIPELINE):
        print(f'[NOT_RUN] 执行数量不足; executed={ok}/{len(paths)}', file=sys.stderr)
        return EXIT_NOT_RUN

    current_tables = read_final_character_tables(project_root)
    changed_tables = [path for path in final_tables
                      if current_tables[path] != final_tables[path]]
    if changed_tables:
        raise RuntimeError('导出流程改写了最终字符表: ' + ', '.join(changed_tables))

    elapsed = time.time() - t0
    print(f'\n{"=" * 60}')
    print(f'  完成: {ok}/{len(EXPORT_PIPELINE)} 个脚本, 耗时 {elapsed:.1f}s')
    print('  人工校对后的最终字符表保持不变')
    print(f'  [PASS] executed={ok}/{len(EXPORT_PIPELINE)}')
    print(f'{"=" * 60}')
    return 0


if __name__ == '__main__':
    result = main()
    if result:
        sys.exit(result)
