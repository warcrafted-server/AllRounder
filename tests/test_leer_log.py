from pathlib import Path
import subprocess
import sys
import shutil
import unittest
import uuid

ROOT = Path(__file__).resolve().parents[1]


class LeerLogTests(unittest.TestCase):
    def test_saved_variables_de_ejemplo(self):
        temporal = ROOT / "dist" / ("prueba-log-" + uuid.uuid4().hex)
        temporal.mkdir()
        archivo = temporal / "AllRounder.lua"
        archivo.write_text(
            'AllRounderDB = { log = {{t=1,lvl="info",mod="Core",msg="prueba"}}, diag={version="0.1.0"} }\n',
            encoding="utf-8")
        try:
            resultado = subprocess.run(
                [sys.executable, str(ROOT / "tools" / "leer_log.py"), "--sv", str(archivo)],
                capture_output=True, text=True, encoding="utf-8")
            self.assertEqual(resultado.returncode, 0, resultado.stderr)
            self.assertIn("Archivo:", resultado.stdout)
            self.assertIn("Core: prueba", resultado.stdout)
            diagnostico = subprocess.run(
                [sys.executable, str(ROOT / "tools" / "leer_log.py"), "--sv", str(archivo), "--diag"],
                capture_output=True, text=True, encoding="utf-8")
            self.assertEqual(diagnostico.returncode, 0, diagnostico.stderr)
            self.assertIn("version: '0.1.0'", diagnostico.stdout)
        finally:
            shutil.rmtree(temporal)


if __name__ == "__main__":
    unittest.main()
