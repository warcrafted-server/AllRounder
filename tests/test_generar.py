"""Pruebas del generador de datos con una base mínima sembrada."""
import json
import sqlite3
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "tools"))
import generar_datos  # noqa: E402

ESQUEMA = """
CREATE TABLE ChrClasses (ID INTEGER, Filename TEXT);
CREATE TABLE ext_area_to_uimap (area_id INTEGER, ui_map_id INTEGER, is_override INTEGER);
CREATE TABLE obs_wdc_quest (quest_id INTEGER, titulo TEXT, nivel INTEGER, xp INTEGER);
CREATE TABLE obs_quest (quest_id INTEGER, titulo TEXT, nivel INTEGER);
CREATE TABLE obs_quest_titulo (quest_id INTEGER, titulo TEXT);
CREATE TABLE obs_wdb_mision (quest_id INTEGER, idioma TEXT, titulo TEXT);
CREATE TABLE man_mision_es (quest_id INTEGER, titulo TEXT);
CREATE TABLE man_mision_req (quest_id INTEGER, nivel_req INTEGER, siguiente INTEGER);
CREATE TABLE man_mision_clase (quest_id INTEGER, clase_id INTEGER);
CREATE TABLE man_mision_raza (quest_id INTEGER, raza_id INTEGER);
CREATE TABLE man_mision_relacion (quest_id INTEGER, tipo TEXT, otra_quest_id INTEGER);
CREATE TABLE obs_wdc_quest_npc (quest_id INTEGER, npc_id INTEGER, rol TEXT);
CREATE TABLE v_mision_npc (quest_id INTEGER, npc_id INTEGER, rol TEXT, origen TEXT);
CREATE TABLE obs_wdc_quest_recompensa (quest_id INTEGER, tipo TEXT, item_id INTEGER);
CREATE TABLE questie_xp (quest_id INTEGER, xp INTEGER);
CREATE TABLE obs_wdc_npc (npc_id INTEGER, nombre TEXT);
CREATE TABLE ar_v_npc_pos (npc_id INTEGER, zona_id INTEGER, x REAL, y REAL, origen TEXT);
CREATE TABLE v_entrenador_hechizo (tipo TEXT, clase_id INTEGER, spell_id INTEGER, hechizo TEXT, hechizo_en TEXT,
    rango TEXT, coste INTEGER, nivel_req INTEGER, origen TEXT);
CREATE TABLE ar_v_objeto (item_id INTEGER, nombre TEXT, origen TEXT);
CREATE TABLE obs_wdc_libro (item_id INTEGER, map_id INTEGER, x REAL, y REAL, completo INTEGER, fecha TEXT);
CREATE TABLE v_zona_niveles (area_id INTEGER, nombre TEXT, nombre_en TEXT, faccion TEXT, es_mazmorra INTEGER,
    nivel_min INTEGER, nivel_max INTEGER);
CREATE TABLE ext_wh_libro_mision (libros INTEGER, quest_id INTEGER, item_id INTEGER);
CREATE TABLE ext_wh_libro_ref (nombre TEXT, area_id INTEGER, item_id INTEGER, objeto_mundo_id INTEGER, x REAL, y REAL);
"""

DATOS = """
INSERT INTO ChrClasses VALUES (11, 'DRUID'), (8, 'MAGE');
INSERT INTO ext_area_to_uimap VALUES (12, 1429, 0), (141, 1438, 0);
INSERT INTO obs_wdc_quest VALUES (10, 'Misión', 12, 450), (20, 'Sin XP', 5, 0);
INSERT INTO obs_quest VALUES (10, 'Otro título', 99);
INSERT INTO man_mision_es VALUES (30, 'Manual');
INSERT INTO man_mision_req VALUES (10, 8, 11), (40, 10, NULL);
INSERT INTO man_mision_clase VALUES (40, 11);
INSERT INTO man_mision_raza VALUES (40, 4);
INSERT INTO man_mision_relacion VALUES (10, 'previa', 9), (10, 'excluyente', 12);
INSERT INTO obs_wdc_quest_npc VALUES (10, 100, 'dador'), (10, 101, 'entrega');
INSERT INTO v_mision_npc VALUES (30, 102, 'dador', 'wowhead'), (30, 103, 'entrega', 'questie'),
    (50, 104, 'dador', 'externa');
INSERT INTO obs_wdc_quest_recompensa VALUES (10, 'choice', 2), (10, 'choice', 1), (10, 'reward', 3);
INSERT INTO questie_xp VALUES (20, 999);
INSERT INTO obs_wdc_npc VALUES (100, 'Dador'), (101, 'Entrega'), (103, 'De Questie');
INSERT INTO ar_v_npc_pos VALUES (100, 12, 42.5, 65.3, 'juego'), (100, 12, 10, 10, 'questie'),
    (101, 999, 50, 50, 'juego'), (102, 141, 30, 40, 'wowhead');
INSERT INTO v_entrenador_hechizo VALUES ('class', 11, 774, 'Rejuvenecimiento', 'Rejuvenation', 'Rank 1', 100, 4, 'forever'),
    ('class', 11, 774, 'Rejuvenecimiento', 'Rejuvenation', 'Rank 1', 90, 4, 'forever'),
    ('class', 11, 5185, 'Toque curativo', 'Healing Touch', NULL, 10, 1, 'forever'),
    ('class', 8, 116, 'Descarga', 'Frostbolt', 'Rank 1', 100, 4, 'questie'),
    ('profession', NULL, 2259, 'Alquimia', 'Alchemy', NULL, 10, 5, 'forever');
INSERT INTO ar_v_objeto VALUES (500, 'Libro uno', 'db2'), (501, 'Libro de Questie', 'questie');
INSERT INTO obs_wdc_libro VALUES (501, 1438, 0.5, 0.25, 1, '2026-11-20'), (501, 1438, 0.9, 0.9, 0, '2026-11-21');
INSERT INTO v_zona_niveles VALUES (12, 'Bosque de Elwynn', 'Elwynn Forest', 'Alianza', 0, 1, 10),
    (141, 'Teldrassil', 'Teldrassil', 'Disputada', 0, 1, 11), (777, 'Sin mapa', 'No map', 'Horda', 0, 5, 9);
INSERT INTO ext_wh_libro_mision VALUES (10, 78150, 7), (10, 78150, 6), (20, 79536, 8);
INSERT INTO ext_wh_libro_ref VALUES ('Book one', 12, 500, 9000, 10, 20), ('Book two', 141, 501, NULL, 1, 1),
    ('Book three', 777, 502, NULL, 5, 5);
"""

CARGAR = """function(s)
  local f, e = loadstring(s)
  if not f then error(e) end
  local AR = {}
  f("AllRounder", AR)
  return AR
end"""


class GenerarTests(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        base = Path(self.tmp.name)
        self.db = base / "wow.sqlite"
        conexion = sqlite3.connect(self.db)
        conexion.executescript(ESQUEMA + DATOS)
        conexion.commit()
        conexion.close()
        self.salida, self.informe = base / "Data", base / "salida"

    def tearDown(self):
        self.tmp.cleanup()

    def generar(self, forzar=False):
        return generar_datos.generar(self.db, self.salida, self.informe, forzar=forzar, version="9.9.9")

    def cargar(self, archivo):
        from lupa.lua51 import LuaRuntime
        lua = LuaRuntime()
        return lua.eval(CARGAR)((self.salida / archivo).read_text(encoding="utf-8"))["Data"]

    def test_tablas_y_fuentes_publicables(self):
        antes = self.db.read_bytes()
        self.assertEqual(self.generar(), 0)
        self.assertEqual(self.db.read_bytes(), antes, "la base debe abrirse en solo lectura")

        quests = self.cargar("Quests.lua")["quests"]
        q10 = quests[10]
        self.assertEqual(q10["name"]["es"], "Misión")
        self.assertEqual((q10["lvl"], q10["req"], q10["xp"], q10["next"]), (12, 8, 450, 11))
        self.assertEqual(list(q10["prev"].values()), [9])
        self.assertEqual(list(q10["excl"].values()), [12])
        self.assertEqual(list(q10["choice"].values()), [1, 2])
        self.assertEqual(q10["o"], "juego")
        self.assertIsNone(quests[20]["xp"], "la XP de Questie no se publica")
        self.assertEqual(list(quests[30]["giver"].values()), [102])
        self.assertIsNone(quests[30]["turnin"], "la entrega de Questie no se publica")
        self.assertEqual(quests[30]["o"], "forever")
        self.assertEqual(list(quests[40]["classes"].values()), ["DRUID"])
        self.assertIsNone(quests[50], "una misión solo con datos externos no entra")

        npcs = self.cargar("Npcs.lua")["npcs"]
        punto = npcs[100]["pos"][1]
        self.assertEqual((punto["m"], punto["x"], punto["y"]), (1429, 0.425, 0.653))
        self.assertIsNone(npcs[100]["pos"][2], "la posición de Questie no se publica")
        self.assertIsNone(npcs[101]["pos"], "zona sin mapa: punto descartado")
        self.assertIsNone(npcs[103], "PNJ citado solo por Questie")

        spells = self.cargar("ClassSpells.lua")["classSpells"]
        druida = spells["DRUID"]
        self.assertEqual((druida[1]["id"], druida[2]["id"]), (5185, 774))
        self.assertEqual((druida[2]["cost"], druida[2]["rank"]), (90, 1))
        self.assertIsNone(spells["MAGE"], "hechizos de origen Questie")

        books = self.cargar("Books.lua")["books"]
        self.assertEqual(books[500]["name"]["es"], "Libro uno")
        self.assertEqual((books[500]["pos"]["m"], books[500]["pos"]["x"]), (1429, 0.1))
        self.assertEqual(books[500]["zoneLvl"]["max"], 10)
        self.assertIsNone(books[501]["name"]["es"], "nombre de Questie")
        self.assertEqual((books[501]["pos"]["x"], books[501]["pos"]["y"]), (0.5, 0.25))
        self.assertEqual(books[500]["quests"][1]["books"], 10)
        self.assertEqual(list(books[500]["quests"][1]["rewards"].values()), [6, 7])

        zones = self.cargar("Zones.lua")["zones"]
        self.assertEqual((zones[1429]["faction"], zones[1429]["max"]), ("Alliance", 10))
        self.assertIsNone(zones[1438]["faction"])

        huecos = json.loads((self.informe / "huecos.json").read_text(encoding="utf-8"))
        tipos = {(h["tipo"], h["id"]) for h in huecos}
        self.assertIn(("mision_dador", 40), tipos)
        self.assertIn(("npc_pos", 101), tipos)
        self.assertIn(("libro_pos", 502), tipos)
        self.assertIn(("zona_mapa", 777), tipos)
        self.assertEqual(huecos[0]["tipo"], "mision_dador")
        for hueco in huecos:
            self.assertEqual(set(hueco), {"tipo", "id", "zona", "motivo"})
        self.assertTrue((self.informe / "informe-datos.md").exists())

    def test_estable_y_caida(self):
        self.assertEqual(self.generar(), 0)
        primero = (self.salida / "Quests.lua").read_text(encoding="utf-8")
        self.assertEqual(self.generar(), 0)
        self.assertEqual((self.salida / "Quests.lua").read_text(encoding="utf-8"), primero)

        conexion = sqlite3.connect(self.db)
        conexion.executescript("DELETE FROM obs_wdc_quest; DELETE FROM obs_quest; DELETE FROM man_mision_es;")
        conexion.commit()
        conexion.close()
        self.assertEqual(self.generar(), 1)
        self.assertEqual((self.salida / "Quests.lua").read_text(encoding="utf-8"), primero)
        self.assertIn("usa --forzar", (self.informe / "informe-datos.md").read_text(encoding="utf-8"))
        self.assertEqual(self.generar(forzar=True), 0)
        self.assertNotEqual((self.salida / "Quests.lua").read_text(encoding="utf-8"), primero)

    def test_bloques_y_validacion(self):
        datos = {i: {"name": {"es": f"M{i}"}, "o": "juego"} for i in range(1, 1202)}
        texto = generar_datos.texto_lua("quests", datos, "x")
        self.assertEqual(texto.count("do local function bloque()"), 3)
        self.assertEqual(generar_datos.validar("quests", datos), [])
        malos = {1: {"o": "questie"}, 2: {"lvl": 99, "o": "juego"}, 3: {"pos": [{"m": 1, "x": 2, "y": 0}], "o": "juego"}}
        self.assertEqual(len(generar_datos.validar("npcs", malos)), 3)

    def test_vista_ar_ausente_usa_v(self):
        conexion = sqlite3.connect(self.db)
        conexion.executescript("ALTER TABLE ar_v_npc_pos RENAME TO v_npc_pos;")
        conexion.commit()
        conexion.close()
        self.assertEqual(self.generar(), 0)
        self.assertIn("ar_v_npc_pos", (self.informe / "informe-datos.md").read_text(encoding="utf-8"))
        self.assertEqual(self.cargar("Npcs.lua")["npcs"][100]["pos"][1]["m"], 1429)

    def test_sin_base(self):
        self.assertEqual(generar_datos.generar(Path(self.tmp.name) / "no.sqlite", self.salida, self.informe), 2)


if __name__ == "__main__":
    unittest.main()
