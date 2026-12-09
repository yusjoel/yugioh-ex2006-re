"""覆盖非法 +1、常量所有权、同名地址冲突及候选文件保护。"""
import importlib.util
from pathlib import Path
import tempfile
import unittest

HELPER = Path(__file__).resolve().parents[1] / 'rom_label_export.py'
spec = importlib.util.spec_from_file_location('rom_label_export_tested', HELPER)
labels = importlib.util.module_from_spec(spec)
spec.loader.exec_module(labels)


class RomLabelExportTests(unittest.TestCase):
    def test_derived_names_are_not_definitions_and_odd_values_remain_odd(self):
        aliases = {'callback_1': [dict(expression='callback+1', literal_value=None)]}
        rows, report = labels.select_labels([
            (0x080671bd, 'callback+1'), (0x080671bd, 'callback_1'),
            (0x08012345, 'independent_thumb_pointer')], set(), aliases)
        self.assertEqual(rows, [(0x08012345, 'independent_thumb_pointer')])
        self.assertEqual(report['counts']['invalid_names'], 1)
        self.assertEqual(report['counts']['external_definitions'], 1)
        self.assertEqual(labels.parse_candidate(labels.render_candidate(rows)),
                         {'independent_thumb_pointer': 0x08012345})

    def test_numeric_constant_is_not_replaced_by_its_literal_slot_address(self):
        existing = {'NAME_INPUT_BG0_SCREEN_CLEAR_CTRL': [
            dict(expression='0x01000200', literal_value=0x01000200)]}
        rows, report = labels.select_labels([
            (0x08017e40, 'NAME_INPUT_BG0_SCREEN_CLEAR_CTRL'),
            (0x09e50000, 'new_rom_table')], set(), existing)
        self.assertEqual(rows, [(0x09e50000, 'new_rom_table')])
        skipped = report['existing_definitions'][0]
        self.assertEqual(skipped['address'], 0x08017e40)
        self.assertEqual(skipped['definitions'][0]['literal_value'], 0x01000200)

    def test_all_existing_definitions_keep_their_original_owner(self):
        definitions = {'same_value': [dict(expression='0x09e50000', literal_value=0x09e50000)],
                       'expression_alias': [dict(expression='base+0x28a', literal_value=None)]}
        rows, _ = labels.select_labels([
            (0x09e50000, 'same_value'), (0x09e5028a, 'expression_alias'),
            (0x09e50000, 'source_label'), (0x09e60000, 'remaining')], {'source_label'}, definitions)
        self.assertEqual(rows, [(0x09e60000, 'remaining')])

    def test_duplicate_address_is_deduplicated_but_different_addresses_fail(self):
        rows, report = labels.select_labels([(0x09e50000, 'table'), (0x09e50000, 'table')], set(), {})
        self.assertEqual(rows, [(0x09e50000, 'table')])
        self.assertEqual(report['counts']['duplicate_same_address'], 1)
        with self.assertRaisesRegex(ValueError, 'Conflicting ROM addresses'):
            labels.select_labels([(0x09e50000, 'table'), (0x09e50004, 'table')], set(), {})

    def test_candidate_rejects_expressions_duplicate_names_and_non_rom_values(self):
        for raw in [b'.equ callback+1, 0x080671bd\n',
                    b'.equ value, 0x01000200\n',
                    b'.equ table, 0x09e50000\n.equ table, 0x09e50000\n']:
            with self.subTest(raw=raw), self.assertRaises(ValueError):
                labels.parse_candidate(raw)
        self.assertFalse(labels.valid_identifier('label\n'))
        self.assertFalse(labels.valid_identifier('label; .byte 0'))

    def test_source_scan_handles_other_definition_forms_and_ignores_stale_all_s(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            for name in ('asm', 'data', 'constants', 'include'):
                (root / name).mkdir()
            (root / 'asm/rom.s').write_text('defined_label:\n.equ callback_1, callback+1\n', encoding='ascii')
            (root / 'asm/all.s').write_text('stale_label:\n.equ stale_constant, 7\n', encoding='ascii')
            (root / 'constants/other.inc').write_text(
                '.equ CONTROL, 0x01000200 @ control word\n.set OFFSET, 4\n'
                '.equiv FIXED, 8\nASSIGNED = 16\n.equ AT_CHAR, \'@\' @ char literal\n', encoding='ascii')
            (root / labels.TARGET).write_text('.equ previously_generated, 0x09e50000\n', encoding='ascii')
            (root / 'data/encoded.s').write_bytes(b'@ CP1252 comment: \xf7\nencoded_data:\n')
            names, definitions, records = labels.scan_project(str(root))
            self.assertEqual(names, {'defined_label', 'encoded_data'})
            self.assertEqual(set(definitions), {'callback_1', 'CONTROL', 'OFFSET', 'FIXED', 'ASSIGNED', 'AT_CHAR'})
            self.assertEqual(definitions['AT_CHAR'][0]['expression'], "'@'")
            self.assertNotIn('asm/all.s', [row['path'] for row in records])
            self.assertNotIn(labels.TARGET, [row['path'] for row in records])
            for row in records:
                labels.check_record(str(root), row)
            (root / 'asm/rom.s').write_text('changed:\n', encoding='ascii')
            row = next(row for row in records if row['path'] == 'asm/rom.s')
            with self.assertRaisesRegex(ValueError, 'Input changed'):
                labels.check_record(str(root), row)

    def test_output_cannot_be_primary_or_escape_repository_and_is_exclusive(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            for path in (root / labels.TARGET, root.parent / 'other.inc'):
                with self.assertRaises(ValueError):
                    labels.candidate_path(str(root), str(path))
            output = root / 'output/candidate.inc'
            output.parent.mkdir()
            self.assertEqual(labels.candidate_path(str(root), str(output)), str(output.resolve()))
            labels.write_new(str(output), b'first\n')
            with self.assertRaises(OSError):
                labels.write_new(str(output), b'second\n')
            self.assertEqual(output.read_bytes(), b'first\n')


if __name__ == '__main__':
    unittest.main()
