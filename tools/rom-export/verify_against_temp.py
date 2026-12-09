#!/usr/bin/env python3
r"""比较 temp\ 与当前五目录；退出码 0=全通过，1=差异，2=缺失/损坏输入，3=未执行。

clean-all.bat 在移动前调用 --record-current，记录完整基线清单与 SHA256。
默认比较要求该清单及五个非空基线目录完整；不允许 SKIP 或空比较冒充通过。
"""
import argparse
import hashlib
import json
import os
from pathlib import Path, PurePosixPath
import re
import sys
import tempfile

DIRS = ['data', 'fs', 'fs-decompressed', 'graphics', 'text']
BASELINE = Path('temp/round-trip-baseline.json')
SHOW_LIMIT = 20


class InvalidInput(ValueError):
    pass


class NotRun(ValueError):
    pass


def hash_file(path):
    digest = hashlib.sha256()
    with open(path, 'rb') as stream:
        for chunk in iter(lambda: stream.read(65536), b''):
            digest.update(chunk)
    return digest.hexdigest()


def inventory(base):
    records = {}
    if not DIRS:
        raise NotRun('没有待比较目录')
    missing = [str(base / name) for name in DIRS if not (base / name).is_dir()]
    if missing:
        raise InvalidInput('缺少目录: ' + ', '.join(missing))
    for name in DIRS:
        paths = sorted(p for p in (base / name).rglob('*') if p.is_file())
        if not paths:
            raise NotRun('空目录，不能确认完成比较: ' + str(base / name))
        for path in paths:
            if not path.resolve().is_relative_to((base / name).resolve()):
                raise InvalidInput('文件指向目录外: ' + str(path))
            records[path.relative_to(base).as_posix()] = dict(size=path.stat().st_size, sha256=hash_file(path))
    return records


def load_baseline():
    if not BASELINE.is_file():
        raise InvalidInput('缺少基线清单；先通过 clean-all.bat 记录并移动完整五目录')
    try:
        data = json.loads(BASELINE.read_bytes())
        if data['schema'] != 'ROUND_TRIP_BASELINE_V1' or data['directories'] != DIRS:
            raise ValueError('schema/directories')
        records = data['files']
        if not isinstance(records, dict) or data['file_count'] != len(records) or not records:
            raise ValueError('file_count')
        for path, row in records.items():
            parsed = PurePosixPath(path)
            if parsed.is_absolute() or '..' in parsed.parts or len(parsed.parts) < 2 or parsed.parts[0] not in DIRS or str(parsed) != path:
                raise ValueError('path')
            if set(row) != {'size', 'sha256'} or type(row['size']) is not int or row['size'] < 0 or not re.fullmatch(r'[0-9a-f]{64}', row['sha256']):
                raise ValueError('file record')
        if {PurePosixPath(path).parts[0] for path in records} != set(DIRS):
            raise ValueError('missing directory inventory')
        return records
    except (ValueError, KeyError, TypeError, AttributeError) as exc:
        raise InvalidInput('基线清单损坏: ' + str(exc)) from exc


def record_current():
    files = inventory(Path('.'))
    data = dict(schema='ROUND_TRIP_BASELINE_V1', directories=DIRS, file_count=len(files), files=files)
    BASELINE.parent.mkdir(exist_ok=True)
    fd, temporary = tempfile.mkstemp(prefix='.round-trip-', suffix='.tmp', dir=BASELINE.parent)
    try:
        with os.fdopen(fd, 'w', encoding='ascii', newline='\n') as stream:
            json.dump(data, stream, ensure_ascii=True, sort_keys=True, indent=2)
            stream.write('\n')
            stream.flush()
            os.fsync(stream.fileno())
        os.replace(temporary, BASELINE)
    finally:
        if os.path.exists(temporary):
            os.unlink(temporary)
    print(f'[BASELINE_RECORDED] directories={len(DIRS)} files={len(files)}；等待 clean-all 移动，尚未比较')
    return 0


def compare():
    baseline = inventory(Path('temp'))
    current = inventory(Path('.'))
    expected = load_baseline()
    if baseline != expected:
        missing = sorted(set(expected) - set(baseline))
        extra = sorted(set(baseline) - set(expected))
        changed = sorted(p for p in set(expected) & set(baseline) if expected[p] != baseline[p])
        raise InvalidInput(f'基线不符合记录清单: missing={len(missing)} extra={len(extra)} changed={len(changed)}')
    ok = True
    compared = 0
    for name in DIRS:
        a = {p: row for p, row in baseline.items() if p.startswith(name + '/')}
        b = {p: row for p, row in current.items() if p.startswith(name + '/')}
        only_temp, only_cur = sorted(set(a) - set(b)), sorted(set(b) - set(a))
        common = set(a) & set(b)
        diffs = sorted(p for p in common if a[p] != b[p])
        compared += len(common)
        if not (only_temp or only_cur or diffs):
            print(f'[OK] {name}: {len(common)} files identical')
            continue
        ok = False
        print(f'[DIFF] {name}: +{len(only_cur)} -{len(only_temp)} ~{len(diffs)}')
        for label, paths in [('only in temp', only_temp), ('only in current', only_cur), ('differs', diffs)]:
            for path in paths[:SHOW_LIMIT]:
                print(f'  {label}: {path}')
            if len(paths) > SHOW_LIMIT:
                print(f'  ... {len(paths) - SHOW_LIMIT} more')
    if not ok:
        print(f'[DIFF] directories={len(DIRS)} compared_files={compared}')
        return 1
    if compared != len(expected) or not compared:
        raise NotRun('未完成清单中的全部文件比较')
    print(f'[PASS] directories={len(DIRS)} compared_files={compared}；全部 byte-identical')
    return 0


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--record-current', action='store_true', help='clean-all 移动前记录当前完整五目录')
    args = parser.parse_args()
    try:
        return record_current() if args.record_current else compare()
    except NotRun as exc:
        print('[NOT_RUN] ' + str(exc), file=sys.stderr)
        return 3
    except (InvalidInput, OSError) as exc:
        print('[INVALID_INPUT] ' + str(exc), file=sys.stderr)
        return 2


if __name__ == '__main__':
    sys.exit(main())
