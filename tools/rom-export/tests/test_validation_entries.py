"""防止缺输入、提前退出和不完整基线再次被当成验证成功。"""
from contextlib import redirect_stdout, redirect_stderr
import importlib.util
import io
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import unittest

TOOLS = Path(__file__).resolve().parents[1]


class ExportEntryTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        self.previous = Path.cwd()
        self.addCleanup(os.chdir, self.previous)
        spec = importlib.util.spec_from_file_location('tested_export_all', TOOLS / 'export_all.py')
        self.module = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(self.module)
        self.scripts = self.root / 'tools/rom-export'
        self.scripts.mkdir(parents=True)
        self.module.__file__ = str(self.scripts / 'export_all.py')
        (self.root / 'roms').mkdir()
        (self.root / 'roms/2343.gba').write_bytes(b'fixture ROM')
        for name in self.module.FINAL_CHARACTER_TABLES:
            path = self.root / name
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(json.dumps({'fixture': 1}), encoding='ascii')

    def execute(self):
        output = io.StringIO()
        with redirect_stdout(output), redirect_stderr(output):
            code = self.module.main()
        return code, output.getvalue()

    def test_missing_script_refuses_before_any_export(self):
        self.module.EXPORT_PIPELINE = [(None, 'one.py'), (None, 'missing.py')]
        (self.scripts / 'one.py').write_text("from pathlib import Path\nPath('executed').touch()\n")
        code, text = self.execute()
        self.assertEqual(code, 2)
        self.assertIn('executed=0/2', text)
        self.assertFalse((self.root / 'executed').exists())
        self.assertFalse((self.root / 'data').exists())

    def test_empty_pipeline_is_not_run(self):
        self.module.EXPORT_PIPELINE = []
        code, text = self.execute()
        self.assertEqual(code, 3)
        self.assertIn('[NOT_RUN]', text)

    def test_child_exit_zero_cannot_pass_the_pipeline(self):
        self.module.EXPORT_PIPELINE = [(None, 'one.py'), (None, 'two.py')]
        (self.scripts / 'one.py').write_text('def main():\n    raise SystemExit(0)\n')
        (self.scripts / 'two.py').write_text("from pathlib import Path\nPath('executed').touch()\n")
        code, text = self.execute()
        self.assertEqual(code, 1)
        self.assertIn('executed=0/2', text)
        self.assertNotIn('[PASS]', text)
        self.assertFalse((self.root / 'executed').exists())

    def test_success_requires_all_actual_steps(self):
        self.module.EXPORT_PIPELINE = [(None, 'one.py'), (None, 'two.py')]
        for name in ['one.py', 'two.py']:
            (self.scripts / name).write_text('def main():\n    return None\n')
        code, text = self.execute()
        self.assertEqual(code, 0)
        self.assertIn('[PASS] executed=2/2', text)


class BaselineEntryTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        self.directories = ['data', 'fs', 'fs-decompressed', 'graphics', 'text']

    def execute(self, *args):
        return subprocess.run([sys.executable, '-X', 'utf8', str(TOOLS / 'verify_against_temp.py'), *args],
                              cwd=self.root, capture_output=True, text=True, encoding='utf-8')

    def prepare(self):
        for name in self.directories:
            path = self.root / name
            path.mkdir()
            (path / 'fixture.bin').write_bytes(b'unchanged')
            (path / 'second.bin').write_bytes(b'also unchanged')
        result = self.execute('--record-current')
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn('[BASELINE_RECORDED]', result.stdout)
        self.assertNotIn('[PASS]', result.stdout)
        for name in self.directories:
            shutil.copytree(self.root / name, self.root / 'temp' / name)

    def test_missing_directories_are_invalid_input(self):
        result = self.execute()
        self.assertEqual(result.returncode, 2)
        self.assertNotIn('[PASS]', result.stdout)

    def test_empty_directories_are_not_run(self):
        for base in [self.root, self.root / 'temp']:
            for name in self.directories:
                (base / name).mkdir(parents=True)
        result = self.execute()
        self.assertEqual(result.returncode, 3)
        self.assertIn('[NOT_RUN]', result.stderr)

    def test_baseline_manifest_is_required(self):
        self.prepare()
        (self.root / 'temp/round-trip-baseline.json').unlink()
        result = self.execute()
        self.assertEqual(result.returncode, 2)

    def test_matching_missing_files_cannot_hide_incomplete_baseline(self):
        self.prepare()
        for base in [self.root, self.root / 'temp']:
            (base / 'data/fixture.bin').unlink()
        result = self.execute()
        self.assertEqual(result.returncode, 2)
        self.assertIn('missing=1', result.stderr)

    def test_complete_baseline_passes_and_current_difference_fails(self):
        self.prepare()
        result = self.execute()
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn('[PASS] directories=5 compared_files=10', result.stdout)
        (self.root / 'data/fixture.bin').write_bytes(b'changed')
        result = self.execute()
        self.assertEqual(result.returncode, 1)
        self.assertNotIn('[PASS]', result.stdout)


if __name__ == '__main__':
    unittest.main()
