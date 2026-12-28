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
CREATE TABLE v_entrenador_hechizo (npc_id INTEGER, npc_nombre TEXT, npc_nombre_en TEXT, tipo TEXT,
    clase_id INTEGER, clase TEXT, profesion_id INTEGER, etiqueta TEXT, spell_id INTEGER, hechizo TEXT,
    hechizo_en TEXT, rango TEXT, coste INTEGER, nivel_req INTEGER, habilidad_req INTEGER, origen TEXT);
CREATE TABLE ar_v_objeto (item_id INTEGER, nombre TEXT, origen TEXT);
CREATE TABLE obs_wdc_libro (item_id INTEGER, map_id INTEGER, x REAL, y REAL, completo INTEGER, fecha TEXT);
CREATE TABLE v_zona_niveles (area_id INTEGER, nombre TEXT, nombre_en TEXT, faccion TEXT, es_mazmorra INTEGER,
    nivel_min INTEGER, nivel_max INTEGER);
CREATE TABLE ext_wh_libro_mision (libros INTEGER, quest_id INTEGER, item_id INTEGER);
CREATE TABLE ext_wh_libro_ref (nombre TEXT, area_id INTEGER, item_id INTEGER, objeto_mundo_id INTEGER, x REAL, y REAL);
CREATE TABLE obs_instructor_hechizo (clase TEXT, spell_id INTEGER, nombre TEXT, coste INTEGER);
CREATE TABLE obs_wdc_vendedor (npc_id INTEGER, item_id INTEGER, precio INTEGER, cantidad INTEGER);
CREATE TABLE obs_wdc_botin (npc_id INTEGER, item_id INTEGER, veces INTEGER, muertes INTEGER);
CREATE TABLE v_receta (profesion_id INTEGER, spell_id INTEGER, habilidad_requerida INTEGER,
    habilidad_amarillo INTEGER, habilidad_gris INTEGER, objeto_id INTEGER, objeto_receta_id INTEGER,
    nombre TEXT, nombre_en TEXT);
CREATE TABLE v_receta_reactivo (receta_id INTEGER, item_id INTEGER, cantidad INTEGER, objeto TEXT, objeto_en TEXT);
CREATE TABLE questie_item_drop (item_id INTEGER, source TEXT, source_id INTEGER);
CREATE TABLE questie_drop_rate (item_id INTEGER, npc_id INTEGER, percent REAL);
CREATE TABLE obs_botin (npc_id INTEGER, item_id INTEGER, veces INTEGER, muertes INTEGER);
CREATE TABLE ext_quest_objective_items (quest_id INTEGER, position INTEGER, item_id INTEGER);
CREATE TABLE ext_wh_profesion_zona (profesion_id INTEGER, habilidad_desde INTEGER, habilidad_hasta INTEGER,
    area_id INTEGER, faccion TEXT);
CREATE TABLE v_pesca_zona (ui_map_id INTEGER, habilidad_minima_para_pescar INTEGER);
CREATE TABLE ff_pesca_zona (ui_map_id INTEGER, margen_sin_escape INTEGER);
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
INSERT INTO v_entrenador_hechizo (tipo, clase_id, profesion_id, spell_id, hechizo, hechizo_en, rango, coste,
    nivel_req, origen) VALUES
    ('class', 11, NULL, 774, 'Rejuvenecimiento', 'Rejuvenation', 'Rank 1', 100, 4, 'forever'),
    ('class', 11, NULL, 774, 'Rejuvenecimiento', 'Rejuvenation', 'Rank 1', 90, 4, 'forever'),
    ('class', 11, NULL, 5185, 'Toque curativo', 'Healing Touch', NULL, 10, 1, 'forever'),
    ('class', 8, NULL, 116, 'Descarga', 'Frostbolt', 'Rank 1', 100, 4, 'questie'),
    ('profession', NULL, 171, 2259, 'Alquimia', 'Alchemy', NULL, 10, 5, 'forever');
INSERT INTO ar_v_objeto VALUES (500, 'Libro uno', 'db2'), (501, 'Libro de Questie', 'questie');
INSERT INTO obs_wdc_libro VALUES (501, 1438, 0.5, 0.25, 1, '2026-11-20'), (501, 1438, 0.9, 0.9, 0, '2026-11-21');
INSERT INTO v_zona_niveles VALUES (12, 'Bosque de Elwynn', 'Elwynn Forest', 'Alianza', 0, 1, 10),
    (141, 'Teldrassil', 'Teldrassil', 'Disputada', 0, 1, 11), (777, 'Sin mapa', 'No map', 'Horda', 0, 5, 9);
INSERT INTO ext_wh_libro_mision VALUES (10, 78150, 7), (10, 78150, 6), (20, 79536, 8);
INSERT INTO ext_wh_libro_ref VALUES ('Book one', 12, 500, 9000, 10, 20), ('Book two', 141, 501, NULL, 1, 1),
    ('Book three', 777, 502, NULL, 5, 5);
INSERT INTO obs_instructor_hechizo VALUES ('DRUID', NULL, 'Rejuvenecimiento', 90), ('DRUID', 5185, 'Toque', 10);
INSERT INTO obs_wdc_vendedor VALUES (110, 159, 25, NULL), (110, 4540, NULL, NULL);
INSERT INTO obs_wdc_botin VALUES (120, 3, 1, 4), (120, 4, 3, 10);
INSERT INTO v_receta VALUES
    (171, 2331, 25, 60, 90, 118, NULL, 'Poción menor de maná', 'Minor Mana Potion'),
    (171, 2330, 1, 25, 40, 117, NULL, NULL, NULL),
    (171, 2331, 25, 60, 90, 118, NULL, 'Repetida', NULL),
    (171, 2332, 50, 40, 60, 119, 666, 'Rangos al revés', 'Reversed'),
    (171, 2333, 1, 10, 20, 120, 667, 'Sin reactivos', 'No reagents'),
    (171, 2334, 1, 10, 20, 121, 668, 'Enseñada', 'Taught'),
    (164, 2661, 1, 25, 45, 122, NULL, 'Cinturón de cobre', 'Copper Belt');
INSERT INTO v_receta_reactivo VALUES
    (2330, 2447, 1, 'Flor de paz', 'Peacebloom'),
    (2331, 2447, 1, 'Flor de paz', 'Peacebloom'),
    (2331, 2449, 2, 'Raíz de tierra', 'Earthroot'),
    (2331, 2449, 2, 'Raíz de tierra', 'Earthroot'),
    (2334, 2447, 3, 'Flor de paz', 'Peacebloom'),
    (2334, 5555, 1, NULL, NULL),
    (2661, 2840, 6, 'Lingote de cobre', 'Copper Bar');
INSERT INTO ext_wh_profesion_zona VALUES
    (171, 1, 75, 12, 'Alianza'), (171, 1, 75, 12, 'Horda'), (171, 1, 75, 12, 'Alianza'),
    (171, 75, 150, 141, 'Horda'), (171, 150, 225, 777, NULL), (164, 1, 50, 12, 'Horda');
INSERT INTO v_pesca_zona VALUES (1429, 55), (1438, 1), (1440, NULL);
INSERT INTO ff_pesca_zona VALUES (1429, 80);
"""

ENTREGA = {
    "misiones": {"_fuente": {"questie": "1.1.6"}, "datos": [
        {"id": 10, "o": "questie", "nombre": {"en": "Quest", "es": "De Questie"}, "nivel": 50, "req": 8,
         "siguiente": 11, "dador": {"tipo": "npc", "id": 999}},
        {"id": 60, "o": "questie", "nombre": {"en": "Class quest"}, "nivel": 10, "req": 10, "clases": ["DRUID"],
         "razas": [4], "previas_alguna": [61, 62], "excluyentes": [63],
         "dadores": [{"tipo": "npc", "id": 105}, {"tipo": "objeto", "id": 7000}],
         "entrega": {"tipo": "npc", "id": 105}, "recompensas_sin_clasificar": [9, 8]},
        {"id": 70, "o": "forever", "nombre": {"en": "No"}},
    ]},
    "pnj": {"datos": [
        {"id": 105, "o": "questie", "nombre": {"en": "Trainer"}, "faccion": "A", "pos": [{"area": 12, "x": 50, "y": 20}]},
        {"id": 100, "o": "questie", "nombre": {"en": "Giver"}, "pos": [{"area": 12, "x": 1, "y": 1}]},
        {"id": 7000, "tipo": "objeto", "o": "questie", "nombre": {"en": "Chest"}, "pos": [{"area": 141, "x": 10, "y": 10}]},
    ]},
    "instructores": {"datos": [
        {"tipo": "clase", "clase": "DRUID", "spell_id": 774, "o": "db2", "nombre": {"es": "Rejuvenecimiento"},
         "rango": 1, "nivel": 4, "adquisicion_db2": 0},
        {"tipo": "clase", "clase": "DRUID", "spell_id": 5185, "o": "db2", "nombre": {"es": "Toque curativo"},
         "rango": 1, "nivel": 1, "adquisicion_db2": 0},
        {"tipo": "clase", "clase": "DRUID", "spell_id": 1, "o": "db2", "nivel": 1, "adquisicion_db2": 3},
        {"tipo": "profesion", "skill_id": 171, "spell_id": 2259, "o": "db2", "habilidad_min": 1, "escalon": 1},
    ], "entrenadores_conocidos": {"o": "questie", "por_titulo": {
        "Druid Trainer": [105], "Master Alchemist": [106], "Pet Trainer": [107], "Innkeeper": [108]}}},
    "vendedores": {"datos": [{"npc": 110, "o": "questie", "articulos": [
        {"item_id": 2678, "precio": 10, "cantidad": 5}, {"item_id": 159}]}]},
    "servicios": {"datos": [{"npc": 108, "servicio": "posadero", "o": "questie"},
                            {"npc": 108, "servicio": "desconocido", "o": "questie"}]},
    "jefes_botin": {"datos": [{"jefe": 120, "map_id": 389, "o": "questie", "botin": [{"item_id": 3}, {"item_id": 4}]}]},
    "mazmorras": {"datos": [{"map_id": 389, "o": "db2", "nombre": {"en": "Chasm"}, "tipo": "mazmorra", "nivel_min": 8,
                             "nivel_jefes": [13, 18], "entrada": {"area": 12, "x": 50, "y": 50}, "jefes": [120]}]},
}


CARGAR = """function(s, lazy)
  local f, e = loadstring(s)
  if not f then error(e) end
  local AR = {}
  if lazy then
    local lf, le = loadstring(lazy)
    if not lf then error(le) end
    lf("AllRounder", AR)
  end
  f("AllRounder", AR)
  for nombre, tabla in pairs(AR.Data) do
    if type(tabla) == "table" then
      local copia = {}
      for clave, valor in AR.DataPairs(tabla) do copia[clave] = valor end
      AR.Data[nombre] = copia
    end
  end
  return AR
end"""

LAZY_DATA = (ROOT / "Core" / "LazyData.lua").read_text(encoding="utf-8")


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
        self.entrega = base / "entrega"
        self.entrega.mkdir()
        for nombre, contenido in ENTREGA.items():
            (self.entrega / f"{nombre}.json").write_text(json.dumps(contenido), encoding="utf-8")

    def tearDown(self):
        self.tmp.cleanup()

    def generar(self, forzar=False):
        return generar_datos.generar(self.db, self.salida, self.informe, forzar=forzar, version="9.9.9",
                                     entrega=self.entrega)

    def cargar(self, archivo):
        from lupa.lua51 import LuaRuntime
        lua = LuaRuntime()
        return lua.eval(CARGAR)((self.salida / archivo).read_text(encoding="utf-8"), LAZY_DATA)["Data"]

    def test_tablas_y_fuentes_publicables(self):
        antes = self.db.read_bytes()
        self.assertEqual(self.generar(), 0)
        self.assertEqual(self.db.read_bytes(), antes, "la base debe abrirse en solo lectura")

        quests = self.cargar("Quests.lua")["quests"]
        q10 = quests[10]
        self.assertEqual((q10["name"]["es"], q10["name"]["en"]), ("Misión", "Quest"), "lo observado manda")
        self.assertEqual((q10["lvl"], q10["xp"]), (12, 450))
        self.assertEqual((q10["req"], q10["next"]), (8, 11), "requisitos de la entrega (Questie)")
        self.assertEqual(list(q10["giver"].values()), [100], "el dador observado no se mezcla con el de Questie")
        for campo in ("prev", "excl"):
            self.assertIsNone(q10[campo], f"{campo} es manual y no se publica")
        self.assertEqual(list(q10["choice"].values()), [1, 2])
        self.assertEqual(q10["o"], "juego")
        self.assertIsNone(quests[20]["xp"], "la XP de Questie no se publica")
        self.assertEqual(list(quests[30]["giver"].values()), [102])
        self.assertIsNone(quests[30]["name"], "título manual")
        self.assertIsNone(quests[30]["turnin"], "la entrega de Questie no se publica")
        self.assertEqual(quests[30]["o"], "wowhead")
        self.assertIsNone(quests[40], "misión solo con datos manuales")
        self.assertIsNone(quests[50], "una misión solo con datos externos no entra")
        q60 = quests[60]
        self.assertEqual((q60["o"], list(q60["classes"].values()), list(q60["prevAny"].values())),
                         ("questie", ["DRUID"], [61, 62]))
        self.assertEqual((list(q60["giver"].values()), list(q60["giverObj"].values())), ([105], [7000]))
        self.assertEqual(list(q60["items"].values()), [8, 9], "recompensas sin clasificar")
        self.assertIsNone(quests[70], "fuente de la entrega no publicable")
        objeto = self.cargar("Objects.lua")["objects"][7000]
        self.assertEqual((objeto["name"]["en"], objeto["pos"][1]["m"]), ("Chest", 1438))

        npcs = self.cargar("Npcs.lua")["npcs"]
        punto = npcs[100]["pos"][1]
        self.assertEqual((punto["m"], punto["x"], punto["y"]), (1429, 0.425, 0.653))
        self.assertIsNone(npcs[100]["pos"][2], "la posición de Questie no se publica")
        self.assertIsNone(npcs[101]["pos"], "zona sin mapa: punto descartado")
        self.assertIsNone(npcs[103], "PNJ citado solo por la vista con origen Questie")
        self.assertEqual(npcs[100]["name"]["en"], "Giver")
        self.assertIsNone(npcs[100]["pos"][2], "con posición observada no se añade la de la entrega")
        self.assertEqual((npcs[105]["side"], npcs[105]["pos"][1]["y"], npcs[105]["o"]), ("A", 0.2, "questie"))

        druida = self.cargar("ClassSpells.lua")["classSpells"]["DRUID"]
        self.assertEqual([(e["id"], e["cost"]) for e in druida.values()], [(5185, 10), (774, 100)],
                         "manda el coste base sobre el observado; sin hechizos que no enseña un instructor")
        trainers = self.cargar("Trainers.lua")["trainers"]
        self.assertEqual((trainers["DRUID"][1], trainers[171][1], trainers["PET"][1]), (105, 106, 107))
        self.assertEqual(len(list(trainers)), 3, "títulos que no son de instructor fuera")
        self.assertEqual(list(self.cargar("Services.lua")["services"][108].values()), ["inn"])
        jefe = self.cargar("BossLoot.lua")["bossLoot"][120]
        self.assertEqual((jefe["map"], jefe["pct"][4], jefe["pct"][3]), (389, 30.0, None),
                         "probabilidad observada solo con 5 muertes o más")
        mazmorra = self.cargar("Dungeons.lua")["dungeons"][389]
        self.assertEqual((mazmorra["min"], mazmorra["range"]["max"], mazmorra["entry"]["m"]), (8, 18, 1429))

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
        self.assertIn(("npc_pos", 101), tipos)
        self.assertIn(("libro_pos", 502), tipos)
        self.assertIn(("zona_mapa", 777), tipos)
        self.assertEqual(huecos[0]["tipo"], "npc_pos")
        for hueco in huecos:
            self.assertEqual(set(hueco), {"tipo", "id", "zona", "motivo"})
        self.assertTrue((self.informe / "informe-datos.md").exists())

    def test_hechizos_que_nadie_ensena(self):
        conexion = sqlite3.connect(self.db)
        conexion.execute("INSERT INTO v_entrenador_hechizo (tipo, clase_id, spell_id) VALUES ('class', 11, 437138)")
        conexion.commit()
        conexion.close()
        datos = [{"tipo": "clase", "clase": "DRUID", "spell_id": ident, "o": "db2", "nivel": 1,
                  "adquisicion_db2": 0, "nombre": {"es": f"H{ident}"}} for ident in (774, 401977, 437138)]
        (self.entrega / "instructores.json").write_text(
            json.dumps({"datos": datos, "entrenadores_conocidos": {"o": "questie", "por_titulo": {}}}),
            encoding="utf-8")
        self.generar(forzar=True)
        druida = self.cargar("ClassSpells.lua")["classSpells"]["DRUID"]
        self.assertEqual([e["id"] for e in druida.values()], [774, 437138])

    def test_misiones_sin_terminar_y_precio_base(self):
        self.assertTrue(generar_datos.mision_sin_terminar({"es": "Coqueteo", "en": "<NYI> <TXT> Flirting"}))
        self.assertTrue(generar_datos.mision_sin_terminar({"es": 'La misión "Chow" (123)aa'}))
        self.assertTrue(generar_datos.mision_sin_terminar({"en": "Violent Winds (Temp Disabled)"}))
        for bueno in ("Test of Lore", "Old Ironforge Incursion", "Prueba de conocimiento"):
            self.assertFalse(generar_datos.mision_sin_terminar({"en": bueno}))
        self.assertFalse(generar_datos.mision_sin_terminar(None))

    def test_estable_y_caida(self):
        self.assertEqual(self.generar(), 0)
        primero = (self.salida / "Quests.lua").read_text(encoding="utf-8")
        self.assertEqual(self.generar(), 0)
        self.assertEqual((self.salida / "Quests.lua").read_text(encoding="utf-8"), primero)

        conexion = sqlite3.connect(self.db)
        conexion.executescript("DELETE FROM obs_wdc_quest; DELETE FROM obs_quest; DELETE FROM v_mision_npc;")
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
        self.assertIn('  t[1] = { name = { es = "M1" }, o = "juego" }', texto)
        self.assertNotIn("LazyTable", texto)
        perezosa = generar_datos.texto_lua("npcs", {1: {"o": "juego"}}, "x")
        self.assertIn('  t[1] = "{ o = \\"juego\\" }"', perezosa)
        self.assertIn("AR.Data.npcs = AR.LazyTable(t)", perezosa)
        normal = generar_datos.texto_lua("zones", {1: {"o": "juego"}}, "x")
        self.assertIn("AR.Data.zones = {}", normal)
        self.assertNotIn("LazyTable", normal)
        self.assertEqual(generar_datos.validar("quests", datos), [])
        malos = {1: {"o": "inventado"}, 2: {"lvl": 99, "o": "juego"}, 3: {"pos": [{"m": 1, "x": 2, "y": 0}], "o": "juego"}}
        self.assertEqual(len(generar_datos.validar("npcs", malos)), 3)
        self.assertEqual(len(generar_datos.validar("classGuides", {"HUNTER": {
            "o": "wowhead", "specs": [{"talents": [{"lvl": 61}]}]}})), 1)

    def test_vista_ar_ausente_usa_v(self):
        conexion = sqlite3.connect(self.db)
        conexion.executescript("ALTER TABLE ar_v_npc_pos RENAME TO v_npc_pos;")
        conexion.commit()
        conexion.close()
        self.assertEqual(self.generar(), 0)
        self.assertIn("ar_v_npc_pos", (self.informe / "informe-datos.md").read_text(encoding="utf-8"))
        self.assertEqual(self.cargar("Npcs.lua")["npcs"][100]["pos"][1]["m"], 1429)

    def test_misiones_de_mazmorra_y_jefes(self):
        self.assertEqual(self.generar(), 0)
        mazmorra = self.cargar("Dungeons.lua")["dungeons"][389]
        self.assertIsNone(mazmorra["quests"], "sin ext_quests no se pone la lista de misiones")
        self.assertIn("Sin `ext_quests` o `AreaTable`",
                      (self.informe / "informe-datos.md").read_text(encoding="utf-8"))

        conexion = sqlite3.connect(self.db)
        conexion.executescript("""
        CREATE TABLE ext_quests (quest_id INTEGER, zone_or_sort INTEGER, quest_level INTEGER);
        CREATE TABLE AreaTable (ID INTEGER, ContinentID INTEGER);
        INSERT INTO AreaTable VALUES (100, 389), (101, 389), (102, 200), (103, NULL);
        INSERT INTO ext_quests VALUES (30, 101, 12), (10, 100, 12), (20, 100, 5), (999, 100, 3),
            (300, 102, 7), (301, 103, 1);
        INSERT INTO obs_wdc_npc VALUES (120, 'Jefe de la sima');
        """)
        conexion.commit()
        conexion.close()

        self.assertEqual(self.generar(), 0)
        mazmorra = self.cargar("Dungeons.lua")["dungeons"][389]
        self.assertEqual(list(mazmorra["quests"].values()), [20, 10, 30],
                         "por nivel y después id; fuera las que no están en quests")
        self.assertEqual(list(mazmorra["bosses"].values()), [120])
        self.assertEqual(self.cargar("Npcs.lua")["npcs"][120]["name"]["es"], "Jefe de la sima",
                         "los jefes de mazmorra entran en npcs")

    def test_journal_de_mazmorras(self):
        datos = json.loads((self.entrega / "mazmorras.json").read_text(encoding="utf-8"))
        datos["datos"][0]["jefes"] = [121, 122, 120]
        (self.entrega / "mazmorras.json").write_text(json.dumps(datos), encoding="utf-8")
        conexion = sqlite3.connect(self.db)
        conexion.executescript("""
        CREATE TABLE DungeonEncounter (MapID INTEGER, OrderIndex INTEGER, Name_lang TEXT);
        CREATE TABLE ext_npcs (npc_id INTEGER, max_level INTEGER, rank INTEGER);
        CREATE TABLE ext_npc_l10n (npc_id INTEGER, locale TEXT, name TEXT);
        CREATE TABLE mazmorra_clave (map_id INTEGER, guia_nombre TEXT);
        CREATE TABLE ext_wh_mazmorra_nivel (mazmorra TEXT, dificil INTEGER, medio INTEGER, a_nivel INTEGER, facil INTEGER);
        INSERT INTO DungeonEncounter VALUES (389, 0, 'First Boss'), (389, 1000, 'Last Boss');
        INSERT INTO ext_npcs VALUES (120, 16, 1), (121, 18, 1), (122, 15, 2);
        INSERT INTO ext_npc_l10n VALUES (120, 'enUS', 'First Boss'), (121, 'enUS', 'Last Boss'), (122, 'enUS', 'Rare One'),
            (120, 'esES', 'Primer jefe');
        INSERT INTO mazmorra_clave VALUES (389, 'Ragefire Chasm');
        INSERT INTO ext_wh_mazmorra_nivel VALUES ('Ragefire Chasm', 9, 12, 14, 19);
        """)
        conexion.commit()
        conexion.close()
        tips = Path(self.tmp.name) / "estrategias.json"
        tips.write_text(json.dumps({"120": {"es": "Interrumpe la bola de fuego.", "en": "Interrupt the fireball.",
                                            "wing": "graveyard"}, "121": {"es": None, "en": None}}), encoding="utf-8")
        original = generar_datos.ESTRATEGIAS
        generar_datos.ESTRATEGIAS = tips
        try:
            self.assertEqual(self.generar(), 0)
        finally:
            generar_datos.ESTRATEGIAS = original
        mazmorra = self.cargar("Dungeons.lua")["dungeons"][389]
        self.assertEqual(list(mazmorra["bosses"].values()), [120, 121, 122],
                         "en el orden de los encuentros; el raro, sin encuentro, al final")
        self.assertEqual(mazmorra["blv"][121], 18)
        self.assertEqual(dict(mazmorra["levels"]), {"hard": 9, "medium": 12, "at": 14, "easy": 19})
        consejos = self.cargar("BossTips.lua")["bossTips"]
        self.assertEqual(consejos[120]["tip"]["es"], "Interrumpe la bola de fuego.")
        self.assertEqual(consejos[120]["wing"], "graveyard")
        self.assertIsNone(consejos[121], "sin texto no hay consejo")

    def test_sin_entrega(self):
        self.entrega = Path(self.tmp.name) / "no-existe"
        self.assertEqual(self.generar(), 0)
        self.assertFalse((self.salida / "ClassSpells.lua").exists(), "sin entrega no se crea la tabla")
        self.assertTrue((self.salida / "Quests.lua").exists())

    def test_novedades_de_wowdata(self):
        base = Path(self.tmp.name) / "datos"
        base.mkdir()
        (base / "novedades_addons.json").write_text(json.dumps([
            {"version": "0.81.0", "addons": ["AllRounder"], "tabla": "v_a", "que": "nueva"},
            {"version": "0.80.0", "addons": ["AllRounder"], "tabla": "v_b", "que": "vieja"},
            {"version": "0.82.0", "addons": ["AllLearn"], "tabla": "v_c", "que": "de otro"},
        ]), encoding="utf-8")
        revisadas = Path(self.tmp.name) / "revisadas.json"
        revisadas.write_text('{"version": "0.80.0"}', encoding="utf-8")
        original = generar_datos.NOVEDADES_REVISADAS
        generar_datos.NOVEDADES_REVISADAS = revisadas
        try:
            pendientes = generar_datos.novedades_pendientes(base / "wow.sqlite")
        finally:
            generar_datos.NOVEDADES_REVISADAS = original
        self.assertEqual([n["tabla"] for n in pendientes], ["v_a"])
        self.assertEqual(generar_datos.novedades_pendientes(Path(self.tmp.name) / "otra" / "wow.sqlite"), [])

    def test_sin_base(self):
        self.assertEqual(generar_datos.generar(Path(self.tmp.name) / "no.sqlite", self.salida, self.informe), 2)


if __name__ == "__main__":
    unittest.main()
