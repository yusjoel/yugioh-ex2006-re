"""覆盖补登时的元数据保留与重复库存拒绝。"""
from contextlib import redirect_stdout
import csv
import importlib.util
import io
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

SCRIPT = Path(__file__).resolve().parents[1] / 'sync_ghidra_names_to_proposals.py'


class NamingSyncTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        spec = importlib.util.spec_from_file_location('tested_naming_sync', SCRIPT)
        self.module = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(self.module)
        self.module.GHIDRA_FUNCS = self.root / 'functions.csv'
        self.module.PROPOSALS = self.root / 'proposals.csv'
        self.module.GHIDRA_FUNCS.write_text(
            'address,name,source\n0x080000c0,existing,USER_DEFINED\n'
            '0x08000200,new_named,USER_DEFINED\n0x08000300,FUN_08000300,DEFAULT\n')
        self.original = (
            b'address,name,proposed_name,score,tags\r\n'
            b'0x080000c0,existing,,,keep_tag\r\n'
            b'0x08070900,historical_label,,,\r\n')
        self.module.PROPOSALS.write_bytes(self.original)

    def invoke(self, *args):
        with patch('sys.argv', [str(SCRIPT), *args]), redirect_stdout(io.StringIO()):
            self.module.main()

    def test_add_named_only_preserves_historical_row_tags_and_newlines(self):
        self.invoke('--include-missing')
        raw = self.module.PROPOSALS.read_bytes()
        rows = list(csv.DictReader(io.StringIO(raw.decode('ascii'))))
        self.assertEqual(len(rows), 3)
        by_address = {row['address']: row for row in rows}
        self.assertEqual(by_address['0x080000c0']['tags'], 'keep_tag')
        self.assertEqual(by_address['0x08070900']['name'], 'historical_label')
        self.assertEqual(by_address['0x08000200'], dict(address='0x08000200', name='new_named', proposed_name='', score='', tags=''))
        self.assertEqual(raw.count(b'\n'), raw.count(b'\r\n'))
        self.assertTrue(raw.startswith(self.original))

    def test_dry_run_does_not_write(self):
        self.invoke('--include-missing', '--dry-run')
        self.assertEqual(self.module.PROPOSALS.read_bytes(), self.original)

    def test_duplicate_inventory_does_not_overwrite_registry(self):
        with self.module.GHIDRA_FUNCS.open('a') as stream:
            stream.write('0x08000200,another_name,USER_DEFINED\n')
        with self.assertRaisesRegex(ValueError, 'Duplicate inventory address'):
            self.invoke('--include-missing')
        self.assertEqual(self.module.PROPOSALS.read_bytes(), self.original)


if __name__ == '__main__':
    unittest.main()
