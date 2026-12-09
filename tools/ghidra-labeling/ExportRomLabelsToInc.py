# -*- coding: utf-8 -*-
#@runtime Jython
#@category Ygo-ex2006
# 只读导出 ROM USER_DEFINED LABEL；始终写候选文件，不覆盖正式常量。
# 已有源码标签和 .equ/.set/赋值归原文件所有；不导出 foo+1 等表达式名。
# 用法: ExportRomLabelsToInc.py [dry | --output output/rom-labels/candidate.inc]
# 验证并覆盖: python tools/asm-regen/verify_rom_labels.py <candidate> --apply
import os
import sys
from java.security import MessageDigest
from jarray import zeros
from ghidra.program.model.symbol import SymbolType, SourceType


def repository_root():
    configured = os.environ.get('REPO_ROOT')
    if configured:
        return os.path.realpath(configured)
    return os.path.dirname(os.path.dirname(os.path.dirname(
        os.path.realpath(str(getSourceFile().getAbsolutePath())))))


def main():
    root = repository_root()
    exporter = os.path.join(root, 'tools', 'ghidra-labeling', 'ExportRomLabelsToInc.py')
    if os.path.normcase(os.path.realpath(str(getSourceFile().getAbsolutePath()))) != os.path.normcase(exporter):
        raise RuntimeError('Script source must match the bound repository exporter')
    helper_path = os.path.join(root, 'tools', 'asm-regen', 'rom_label_export.py')
    scope = {'__name__': 'rom_label_export', '__file__': helper_path}
    with open(helper_path, 'rb') as stream:
        exec(compile(stream.read(), helper_path, 'exec'), scope)
    args = [str(x) for x in getScriptArgs()]
    dry = len(args) == 1 and args[0].lower() in ('dry', '--dry', '1', 'true')
    if not args or dry:
        output = 'output/rom-labels/rom_data.inc.candidate'
    elif len(args) == 2 and args[0] in ('--output', '--out'):
        output = args[1]
    else:
        raise RuntimeError('Usage: ExportRomLabelsToInc.py [dry | --output output/<candidate>]')
    output = scope['candidate_path'](root, output)
    manifest_path = output + '.json'
    if not dry and (os.path.exists(output) or os.path.exists(manifest_path)):
        raise RuntimeError('Candidate already exists; choose a new --output path')

    labels, definitions, inputs = scope['source_context'](root)
    target_before = scope['record_file'](root, os.path.join(root, scope['TARGET']))
    code_inputs = [scope['record_file'](root, os.path.join(root, p)) for p in scope['CODE_INPUTS']]

    symbols = []
    for symbol in currentProgram.getSymbolTable().getAllSymbols(True):
        if symbol.getSymbolType() == SymbolType.LABEL and symbol.getSource() == SourceType.USER_DEFINED:
            symbols.append((long(symbol.getAddress().getOffset()), unicode(symbol.getName())))
    rows, filtering = scope['select_labels'](symbols, labels, definitions)
    candidate = scope['render_candidate'](rows)
    print('[scan] exported=%d source-defined=%d externally-defined=%d invalid=%d' % (
        len(rows), filtering['counts']['source_labels'],
        filtering['counts']['external_definitions'], filtering['counts']['invalid_names']))
    if dry:
        print('[dry] candidate only; no files or Program changes')
        return

    # 绑定工程内完整 ROM 字节与原始 ROM，防止从另一工程导出可构建但错误的地址表。
    rom = scope['record_file'](root, os.path.join(root, 'roms', '2343.gba'))
    digest = MessageDigest.getInstance('SHA-256')
    offset = 0
    memory = currentProgram.getMemory()
    while offset < rom['size']:
        amount = min(65536, rom['size'] - offset)
        buffer = zeros(amount, 'b')
        actual = memory.getBytes(toAddr(0x08000000 + offset), buffer)
        if actual != amount:
            raise RuntimeError('Incomplete ROM memory at 0x%08x' % (0x08000000 + offset))
        digest.update(buffer)
        offset += amount
    memory_sha256 = ''.join('%02x' % (x & 255) for x in digest.digest())
    if memory_sha256 != rom['sha256']:
        raise RuntimeError('Ghidra ROM memory does not match roms/2343.gba')
    for row in inputs + code_inputs + [target_before, rom]:
        scope['check_record'](root, row)

    parent = os.path.dirname(output)
    if not os.path.isdir(parent):
        os.makedirs(parent)
    scope['write_new'](output, candidate)
    manifest = dict(schema='ROM_LABEL_CANDIDATE_V1',
        candidate=scope['record_file'](root, output), target_before=target_before,
        source_inputs=inputs, code_inputs=code_inputs, rom=rom,
        program_name=unicode(currentProgram.getName()), program_rom_sha256=memory_sha256,
        filtering=filtering, Program_writes=0, primary_file_written=False)
    scope['write_json_new'](manifest_path, manifest)
    print('[done] candidate: ' + output)
    print('[done] manifest: ' + manifest_path)
    print('[next] python tools/asm-regen/verify_rom_labels.py <candidate> [--apply]')


main()
