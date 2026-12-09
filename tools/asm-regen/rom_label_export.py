# -*- coding: utf-8 -*-
"""ROM 标签候选文件的纯读取、过滤及哈希约束；兼容 CPython 3 和 Jython 2.7。"""
import hashlib
import json
import os
import re

TARGET = 'constants/rom_data.inc'
RANGE_LO = 0x080000c0
RANGE_HI = 0x09ffffff
AUTO_PREFIXES = ('DAT_', 'LAB_', 'FUN_', 'PTR_', 'SUB_', 'UNK_', 'SWITCH_')
EXTRA_INPUTS = (
    'build.bat', 'ld_script.txt', 'tools/rom-export/export_all.py',
    'tools/jp-decode/codetable.json', 'tools/card-desc/char_to_idx.json',
    'tools/card-names/char_to_idx.json', 'tools/game-strings/char_to_idx.json',
)
CODE_INPUTS = (
    'tools/ghidra-labeling/ExportRomLabelsToInc.py',
    'tools/asm-regen/rom_label_export.py', 'tools/asm-regen/verify_rom_labels.py',
)
IDENTIFIER = re.compile(r'^[A-Za-z_.$][A-Za-z0-9_.$]*\Z')
LABEL = re.compile(r'^\s*([A-Za-z_.$][A-Za-z0-9_.$]*)\s*:')
DEFINITION = re.compile(r'^\s*\.(?:equ|equiv|set)\s+([A-Za-z_.$][A-Za-z0-9_.$]*)\s*,\s*(.+)$')
ASSIGNMENT = re.compile(r'^\s*([A-Za-z_.$][A-Za-z0-9_.$]*)\s*=\s*(.+)$')
try:
    integer = long
except NameError:
    integer = int


def valid_identifier(name):
    return name not in ('.', '$') and IDENTIFIER.match(name) is not None


def relative_path(root, path):
    root = os.path.realpath(root)
    path = os.path.realpath(path)
    rel = os.path.relpath(path, root)
    if rel == os.pardir or rel.startswith(os.pardir + os.sep) or os.path.isabs(rel):
        raise ValueError('Path outside repository: ' + path)
    return rel.replace(os.sep, '/')


def record_file(root, path):
    with open(path, 'rb') as stream:
        raw = stream.read()
    return dict(path=relative_path(root, path), size=len(raw), sha256=hashlib.sha256(raw).hexdigest())


def check_record(root, row):
    if set(row) != set(('path', 'size', 'sha256')):
        raise ValueError('Expected exact path/size/SHA256 record')
    path = os.path.realpath(os.path.join(root, row['path']))
    if record_file(root, path) != row:
        raise ValueError('Input changed: ' + row['path'])
    return path


def uncomment(line):
    quote = None
    escaped = False
    for i, char in enumerate(line):
        if escaped:
            escaped = False
        elif char == '\\':
            escaped = True
        elif quote:
            if char == quote:
                quote = None
        elif char in ('"', "'"):
            quote = char
        elif char == '@':
            return line[:i]
    return line


def scan_project(root):
    """扫描实际源码，忽略 all.s 中间产物及待生成的 rom_data.inc。"""
    labels = set()
    definitions = {}
    inputs = []
    for directory in ('asm', 'data', 'constants', 'include'):
        base = os.path.join(root, directory)
        if not os.path.isdir(base):
            raise ValueError('Required source directory missing: ' + directory)
        for current, dirs, files in os.walk(base):
            dirs.sort()
            for name in sorted(files):
                if not name.endswith(('.s', '.inc')):
                    continue
                path = os.path.join(current, name)
                rel = relative_path(root, path)
                if rel in (TARGET, 'asm/all.s'):
                    continue
                with open(path, 'rb') as stream:
                    raw = stream.read()
                inputs.append(dict(path=rel, size=len(raw), sha256=hashlib.sha256(raw).hexdigest()))
                try:
                    text = raw.decode('utf-8')
                except UnicodeDecodeError:
                    text = raw.decode('latin-1')
                for number, line in enumerate(text.splitlines(), 1):
                    code = uncomment(line)
                    match = LABEL.match(code)
                    if match:
                        labels.add(match.group(1))
                    match = DEFINITION.match(code) or ASSIGNMENT.match(code)
                    if not match:
                        continue
                    expression = match.group(2).strip()
                    try:
                        literal = integer(expression, 0)
                    except ValueError:
                        literal = None
                    definitions.setdefault(match.group(1), []).append(dict(
                        path=rel, line=number, expression=expression, literal_value=literal))
    inputs.sort(key=lambda row: row['path'])
    return labels, definitions, inputs


def select_labels(symbols, labels, definitions):
    """已有定义归原文件所有；不改名、不截断地址、不选取冲突名称的首项。"""
    selected = {}
    counts = dict(source_labels=0, auto_names=0, invalid_names=0, external_definitions=0,
                  duplicate_same_address=0, out_of_range=0)
    invalid = []
    external = []
    for address, name in symbols:
        address = integer(address)
        if not RANGE_LO <= address <= RANGE_HI:
            counts['out_of_range'] += 1
            continue
        if name.startswith(AUTO_PREFIXES):
            counts['auto_names'] += 1
            continue
        if not valid_identifier(name):
            counts['invalid_names'] += 1
            invalid.append(dict(name=name, address=address))
            continue
        if name in labels:
            counts['source_labels'] += 1
            continue
        if name in definitions:
            counts['external_definitions'] += 1
            external.append(dict(name=name, address=address, definitions=definitions[name]))
            continue
        if name in selected:
            if selected[name] != address:
                raise ValueError('Conflicting ROM addresses for %s: 0x%08x / 0x%08x' %
                                 (name, selected[name], address))
            counts['duplicate_same_address'] += 1
            continue
        selected[name] = address
    rows = sorted((address, name) for name, address in selected.items())
    if not rows:
        raise ValueError('Refusing empty ROM label candidate')
    counts['exported'] = len(rows)
    return rows, dict(counts=counts,
        invalid_names=sorted(invalid, key=lambda row: (row['address'], row['name'])),
        existing_definitions=sorted(external, key=lambda row: (row['address'], row['name'])))


def source_context(root):
    labels, definitions, inputs = scan_project(root)
    inputs.extend(record_file(root, os.path.join(root, path)) for path in EXTRA_INPUTS)
    inputs.sort(key=lambda row: row['path'])
    return labels, definitions, inputs


def render_candidate(rows):
    width = max(len(name) for address, name in rows) + 1
    lines = [
        '@ ROM USER_DEFINED labels; candidate generated from the current Ghidra program.',
        '@ Generator: tools/ghidra-labeling/ExportRomLabelsToInc.py',
        '@ Existing source labels and constants are owned by their original files.',
        '@ Apply only through tools/asm-regen/verify_rom_labels.py after ROM verification.',
        '',
    ]
    lines.extend('.equ %-*s 0x%08x' % (width, name + ',', address) for address, name in rows)
    return ('\r\n'.join(lines) + '\r\n').encode('ascii')


def parse_candidate(raw):
    result = {}
    pattern = re.compile(r'^\.equ\s+([A-Za-z_.$][A-Za-z0-9_.$]*)\s*,\s*(0x[0-9a-fA-F]{8})$')
    for line in raw.decode('ascii').splitlines():
        code = uncomment(line).strip()
        if not code:
            continue
        match = pattern.match(code)
        if not match or not valid_identifier(match.group(1)):
            raise ValueError('Invalid candidate definition: ' + code)
        name = match.group(1)
        address = integer(match.group(2), 16)
        if name in result or not RANGE_LO <= address <= RANGE_HI:
            raise ValueError('Duplicate name or non-ROM value: ' + name)
        result[name] = address
    if not result:
        raise ValueError('Empty candidate')
    return result


def candidate_path(root, path):
    path = os.path.realpath(os.path.join(root, path))
    rel = relative_path(root, path)
    if not rel.startswith('output/'):
        raise ValueError('Candidate must be under output/, never constants/rom_data.inc')
    return path


def write_new(path, raw):
    flags = os.O_WRONLY | os.O_CREAT | os.O_EXCL
    if hasattr(os, 'O_BINARY'):
        flags |= os.O_BINARY
    fd = os.open(path, flags, 0o666)
    with os.fdopen(fd, 'wb') as stream:
        stream.write(raw)
        stream.flush()
        os.fsync(stream.fileno())


def write_json_new(path, value):
    write_new(path, (json.dumps(value, ensure_ascii=True, indent=2, sort_keys=True) + '\n').encode('ascii'))
