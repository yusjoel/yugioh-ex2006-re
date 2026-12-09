"""验证器参数不能泄漏到资产流水线内部的命令行解析器。"""
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest

VALIDATOR = Path(__file__).resolve().parents[1] / 'verify_rom_labels.py'


class IsolatedExportTests(unittest.TestCase):
    def test_asset_export_does_not_receive_validator_arguments(self):
        with tempfile.TemporaryDirectory() as directory:
            sandbox = Path(directory)
            exporter = sandbox / 'tools/rom-export/export_all.py'
            exporter.parent.mkdir(parents=True)
            exporter.write_text(
                "import json, sys\nfrom pathlib import Path\n"
                "Path('received-args.json').write_text(json.dumps(sys.argv))\n",
                encoding='ascii')
            receipt = sandbox / 'receipt.json'
            result = subprocess.run([
                sys.executable, '-X', 'utf8', str(VALIDATOR),
                '--_readonly-export', str(sandbox), str(receipt)],
                capture_output=True)
            self.assertEqual(result.returncode, 0, result.stderr.decode('utf-8'))
            self.assertEqual(json.loads((sandbox / 'received-args.json').read_bytes()), [str(exporter)])
            audit = json.loads(receipt.read_bytes())
            self.assertEqual(audit['mutations'], [])
            self.assertEqual(audit['table_builders'], [])


if __name__ == '__main__':
    unittest.main()
