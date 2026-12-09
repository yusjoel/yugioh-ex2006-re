"""验证批处理入口的路径、只读标志和退出码，不启动 Ghidra。"""
import os
from pathlib import Path
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[3]
RUNNER = ROOT / 'tools/asm-regen/ghidra-run-script.bat'


@unittest.skipUnless(os.name == 'nt', 'Windows 批处理入口')
class RunnerTests(unittest.TestCase):
    def run_fake(self, script, *args, exit_code=0):
        with tempfile.TemporaryDirectory(prefix='ghidra runner ') as folder:
            folder = Path(folder)
            support = folder / 'support'
            support.mkdir()
            capture = folder / 'args.txt'
            (support / 'analyzeHeadless.bat').write_text(
                '@echo off\n> "%CAPTURE%" echo %*\nexit /b %FAKE_EXIT%\n', encoding='ascii')
            env = dict(os.environ, GHIDRA_HOME=str(folder), CAPTURE=str(capture),
                       FAKE_EXIT=str(exit_code))
            result = subprocess.run([str(RUNNER), *script, *args], cwd=folder,
                                    env=env, capture_output=True)
            return result.returncode, capture.read_text() if capture.exists() else ''

    def test_generic_basename(self):
        code, args = self.run_fake(['ExportFunctionInventory.py'])
        self.assertEqual(code, 0)
        self.assertIn('tools\\ghidra-labeling"', args)
        self.assertIn('-postScript "ExportFunctionInventory.py"', args)
        self.assertNotIn('-readOnly', args)

    def test_custom_path_and_readonly(self):
        with tempfile.TemporaryDirectory(prefix='ghidra script ') as folder:
            script = Path(folder) / 'check plan.py'
            script.write_text('#@runtime Jython\n', encoding='ascii')
            code, args = self.run_fake(['--read-only', str(script)], 'check', 'two words')
            self.assertEqual(code, 0)
            self.assertIn('-readOnly', args)
            self.assertIn('-scriptPath "' + folder + '"', args)
            self.assertRegex(args, r'-postScript "check plan.py"\s+"check" "two words"')

    def test_relative_repo_path_and_exit_code(self):
        code, args = self.run_fake(['tools/ghidra-labeling/ExportComments.py'], exit_code=17)
        self.assertEqual(code, 17)
        self.assertIn('-postScript "ExportComments.py"', args)

    def test_missing_script(self):
        code, args = self.run_fake(['missing-script.py'])
        self.assertEqual(code, 2)
        self.assertEqual(args, '')


if __name__ == '__main__':
    unittest.main()
