#!/usr/bin/env python3
"""在隔离副本导出、构建并比较整 ROM，验证通过后才允许更新 rom_data.inc。"""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import stat
import subprocess
import sys
import tempfile
import traceback

import rom_label_export as labels

ROOT = Path(__file__).resolve().parents[2]
FINAL_TABLES = labels.EXTRA_INPUTS[3:]


def read_candidate(root, candidate):
    """先核验完整快照和命名空间，失败时不启动构建、更不覆盖正式文件。"""
    candidate = Path(labels.candidate_path(str(root), str(candidate)))
    manifest_path = Path(str(candidate) + '.json')
    manifest = json.loads(manifest_path.read_bytes())
    if manifest['schema'] != 'ROM_LABEL_CANDIDATE_V1':
        raise ValueError('Unsupported ROM label candidate schema')
    if manifest['target_before']['path'] != labels.TARGET or manifest['rom']['path'] != 'roms/2343.gba':
        raise ValueError('Unexpected candidate target or original ROM')
    if manifest['candidate']['path'] != labels.relative_path(str(root), str(candidate)):
        raise ValueError('Candidate path does not match manifest')
    if manifest['Program_writes'] != 0 or manifest['primary_file_written'] is not False:
        raise ValueError('Candidate must come from the read-only exporter')
    if manifest['program_rom_sha256'] != manifest['rom']['sha256']:
        raise ValueError('Program ROM and original ROM differ')
    if [row['path'] for row in manifest['code_inputs']] != list(labels.CODE_INPUTS):
        raise ValueError('Missing or unexpected exporter/validator code bindings')
    for row in manifest['source_inputs'] + manifest['code_inputs'] + [
            manifest['candidate'], manifest['target_before'], manifest['rom']]:
        labels.check_record(str(root), row)
    source_names, definitions, inputs = labels.source_context(str(root))
    if inputs != manifest['source_inputs']:
        raise ValueError('Source file set or source bytes changed after export')
    rows = labels.parse_candidate(candidate.read_bytes())
    if len(rows) != manifest['filtering']['counts']['exported']:
        raise ValueError('Candidate row count differs from export manifest')
    duplicates = sorted(set(rows) & (source_names | set(definitions)))
    if duplicates:
        raise ValueError('Candidate redefines existing source symbols: ' + ', '.join(duplicates[:10]))
    return manifest, labels.record_file(str(root), str(manifest_path))


def command(run, name, args, cwd, env):
    with (run / (name + '.stdout.log')).open('xb') as out, (run / (name + '.stderr.log')).open('xb') as err:
        result = subprocess.run(args, cwd=cwd, env=env, stdout=out, stderr=err)
    if result.returncode:
        raise RuntimeError('%s failed with exit %d; see %s' % (name, result.returncode, run))


def clone_build_inputs(root, sandbox):
    raw = subprocess.check_output([
        'git', 'ls-files', '--cached', '--others', '--exclude-standard', '-z', '--',
        'asm', 'constants', 'include', 'tools', 'build.bat', 'ld_script.txt',
        'doc/um06-deck-modification-tool/data.md'], cwd=root)
    records = []
    for relative in sorted(set(raw.decode('utf-8').strip('\0').split('\0'))):
        source = root / relative
        if not source.is_file():
            continue
        row = labels.record_file(str(root), str(source))
        target = sandbox / relative
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(source, target)
        if target.read_bytes() != source.read_bytes():
            raise ValueError('Build input copy mismatch: ' + relative)
        records.append(row)
    (sandbox / 'roms').mkdir()
    shutil.copy2(root / 'roms/2343.gba', sandbox / 'roms/2343.gba')
    return records


def devkit_path(root):
    local = (root / 'LOCAL.md').read_text('utf-8')
    match = re.search(r'\|\s*devkitARM\s*\|\s*`([^`]+)`', local)
    if not match:
        raise ValueError('LOCAL.md must define the devkitARM tool path')
    return Path(match[1].rstrip('\\/'))


def run_readonly_export(sandbox, receipt):
    """阻止四份最终字符表写入、历史参考读取及历史建表脚本执行。"""
    os.chdir(sandbox)
    protected = {os.path.normcase(str((sandbox / p).resolve())) for p in FINAL_TABLES}
    observations = dict(final_table_reads=0, mutations=[], historical_reference_reads=[], table_builders=[])

    def key(value):
        return os.path.normcase(os.path.abspath(os.fsdecode(value))) if isinstance(value, (str, bytes, os.PathLike)) else None

    def audit(event, args):
        if event == 'open':
            path = key(args[0])
            if path and os.path.basename(path) in {'ocr_paddle.json', 'card_master.csv'}:
                observations['historical_reference_reads'].append(path)
                raise RuntimeError('Historical character-table reference read')
            if path in protected:
                if any(c in (args[1] or '') for c in 'wax+') or args[2] & (os.O_WRONLY | os.O_RDWR | os.O_CREAT | os.O_TRUNC | os.O_APPEND):
                    observations['mutations'].append(path)
                    raise RuntimeError('Final character-table write')
                observations['final_table_reads'] += 1
        elif event == 'exec' and os.path.basename(args[0].co_filename) in {
                'iterate_codetable.py', 'fix_halfwidth_to_fullwidth.py', 'build_char_to_idx.py'}:
            observations['table_builders'].append(args[0].co_filename)
            raise RuntimeError('Historical character-table builder execution')
        elif event in {'os.rename', 'os.remove'}:
            if any(key(value) in protected for value in args[:2]):
                observations['mutations'].append(str(args[:2]))
                raise RuntimeError('Final character-table mutation')

    sys.addaudithook(audit)
    import runpy
    exporter = str(sandbox / 'tools/rom-export/export_all.py')
    previous_args = sys.argv
    sys.argv = [exporter]
    try:
        runpy.run_path(exporter, run_name='__main__')
    finally:
        sys.argv = previous_args
    if observations['mutations'] or observations['historical_reference_reads'] or observations['table_builders']:
        raise ValueError('Character-table read-only audit failed')
    labels.write_json_new(str(receipt), observations)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('candidate', help='Ghidra 导出的 output/ 下候选文件，旁边须有 .json 快照')
    parser.add_argument('--apply', action='store_true', help='整 ROM 验证通过后原子更新正式文件')
    args = parser.parse_args()
    root = ROOT
    output = root / 'output'
    output.mkdir(exist_ok=True)
    run = Path(tempfile.mkdtemp(prefix='verify-rom-labels-', dir=output)).resolve()
    if not run.is_relative_to(output.resolve()):
        raise ValueError('Validation workspace must be under output/')
    result = dict(status='FAILED', applied=False, workspace=labels.relative_path(str(root), str(run)))
    try:
        manifest, manifest_record = read_candidate(root, args.candidate)
        candidate = Path(labels.check_record(str(root), manifest['candidate']))
        candidate_bytes = candidate.read_bytes()
        target = root / labels.TARGET
        original = target.read_bytes()
        sandbox = run / 'sandbox'
        sandbox.mkdir()
        copies = clone_build_inputs(root, sandbox)
        tables = {p: (root / p).read_bytes() for p in FINAL_TABLES}
        env = dict(os.environ, PYTHONUTF8='1', NOPAUSE='1')
        command(run, 'export', [sys.executable, '-X', 'utf8', str(Path(__file__).resolve()),
                '--_readonly-export', str(sandbox), str(run / 'character-table-access.json')], sandbox, env)
        export_log = (run / 'export.stdout.log').read_text('utf-8-sig')
        steps = re.findall(r'^\s*\[(\d+)/(\d+)\]', export_log, re.M)
        if not steps or any(int(total) != len(steps) or int(index) != i for i, (index, total) in enumerate(steps, 1)):
            raise ValueError('Not all asset exporters ran successfully')
        for p, before in tables.items():
            if (root / p).read_bytes() != before or (sandbox / p).read_bytes() != before:
                raise ValueError('Final character table changed: ' + p)
        (sandbox / labels.TARGET).write_bytes(candidate_bytes)
        devkit = devkit_path(root)
        aliases = run / 'bin'
        aliases.mkdir()
        for tool in ('as', 'ld', 'objcopy'):
            shutil.copy2(devkit / 'bin' / ('arm-none-eabi-' + tool + '.exe'), aliases / (tool + '.exe'))
        env['PATH'] = str(aliases) + ';' + str(devkit / 'bin') + ';' + env.get('PATH', '')
        command(run, 'build', ['cmd.exe', '/d', '/c', 'build.bat'], sandbox, env)
        command(run, 'ROM-fc', ['fc.exe', '/b', str(root / 'roms/2343.gba'), str(sandbox / 'output/2343.gba')], sandbox, env)
        rom = (root / 'roms/2343.gba').read_bytes()
        built = (sandbox / 'output/2343.gba').read_bytes()
        if rom != built:
            raise ValueError('ROM byte-identical verification failed')
        # 再次检查原文件、候选、源码和构建输入，避免验证期间的改动混入覆盖。
        read_candidate(root, args.candidate)
        labels.check_record(str(root), manifest_record)
        for row in copies:
            labels.check_record(str(root), row)
        if target.read_bytes() != original:
            raise ValueError('Primary constants changed during validation')
        result.update(status='PASS', candidate=manifest['candidate'], manifest=manifest_record,
            target_before=manifest['target_before'], pipeline_steps=len(steps), ROM_bytes=len(built),
            ROM_sha1=hashlib.sha1(built).hexdigest(), ROM_byte_identical=True, final_character_tables_unchanged=True)
        if args.apply:
            labels.write_new(str(run / 'rom_data.before.inc'), original)
            fd, temporary = tempfile.mkstemp(prefix='.rom_data-', suffix='.tmp', dir=target.parent)
            try:
                with os.fdopen(fd, 'wb') as stream:
                    stream.write(candidate_bytes)
                    stream.flush()
                    os.fsync(stream.fileno())
                os.chmod(temporary, stat.S_IMODE(target.stat().st_mode))
                if target.read_bytes() != original:
                    raise ValueError('Primary constants changed before atomic replacement')
                os.replace(temporary, target)
            finally:
                if os.path.exists(temporary):
                    os.unlink(temporary)
            result['applied'] = True
            result['target_after'] = labels.record_file(str(root), str(target))
        labels.write_json_new(str(run / 'verification.json'), result)
        print(json.dumps(result, ensure_ascii=False))
    except BaseException:
        result.update(status='FAILED', error=traceback.format_exc())
        labels.write_json_new(str(run / 'failure.json'), result)
        raise


if __name__ == '__main__':
    if len(sys.argv) == 4 and sys.argv[1] == '--_readonly-export':
        run_readonly_export(Path(sys.argv[2]).resolve(), Path(sys.argv[3]).resolve())
    else:
        main()
