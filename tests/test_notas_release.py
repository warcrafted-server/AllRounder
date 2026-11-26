from pathlib import Path
import sys
import unittest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
from tools import notas_release


class NotasReleaseTests(unittest.TestCase):
    def test_reune_ambos_idiomas(self):
        contenido = notas_release.generar("0.1.0")
        self.assertIn("# English", contenido)
        self.assertIn("# Español", contenido)
        self.assertIn("- Esqueleto inicial", contenido)

    def test_falta_nota_da_error(self):
        with self.assertRaisesRegex(ValueError, "falta"):
            notas_release.generar("99.99.99")


if __name__ == "__main__":
    unittest.main()
