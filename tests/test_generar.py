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
        return lua.eval(CARGAR)((self.salida / archivo).read_text(encoding="utf-8"))["Data"]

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
        self.assertEqual([(e["id"], e["cost"]) for e in druida.values()], [(5185, 10), (774, 90)],
                         "coste por spell_id y por nombre único; sin hechizos que no enseña un instructor")
        alquimia = self.cargar("ProfessionSpells.lua")["professionSpells"][171][1]
        self.assertEqual((alquimia["id"], alquimia["tier"]), (2259, 1))
        trainers = self.cargar("Trainers.lua")["trainers"]
        self.assertEqual((trainers["DRUID"][1], trainers[171][1], trainers["PET"][1]), (105, 106, 107))
        self.assertEqual(len(list(trainers)), 3, "títulos que no son de instructor fuera")
        vendedor = self.cargar("Vendors.lua")["vendors"][110]["items"]
        self.assertEqual([(a["i"], a["p"], a["n"]) for a in vendedor.values()],
                         [(159, 25, None), (2678, 10, 5), (4540, None, None)], "precio observado y artículo visto")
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
        self.assertEqual(generar_datos.validar("quests", datos), [])
        malos = {1: {"o": "forever"}, 2: {"lvl": 99, "o": "juego"}, 3: {"pos": [{"m": 1, "x": 2, "y": 0}], "o": "juego"}}
        self.assertEqual(len(generar_datos.validar("npcs", malos)), 3)
        self.assertEqual(len(generar_datos.validar("classGuides", {"HUNTER": {
            "o": "wowhead", "specs": [{"talents": [{"lvl": 61}]}]}})), 1)
        self.assertEqual(generar_datos.validar("professionRecipes", {
            171: [{"id": 1, "min": 1, "y": 25, "g": 40, "r": [[2, 1]]}]}), [])
        self.assertEqual(len(generar_datos.validar("professionRecipes", {
            171: [{"id": 1, "min": 30, "y": 25, "g": 40}, {"id": 1, "min": 1, "y": 2, "g": 3},
                  {"id": 2, "min": 1, "y": 2, "g": 3, "r": [[0, 1]]}]})), 3)
        self.assertEqual(generar_datos.validar("professionZones", {171: [{"from": 1, "to": 75, "m": 1429}]}), [])
        self.assertEqual(len(generar_datos.validar("professionZones", {
            171: [{"from": 1, "to": 75, "m": 0}, {"from": 1, "to": 2, "m": 3, "side": "X"}]})), 2)
        self.assertEqual(generar_datos.validar("fishingZones", {
            1429: {"o": "juego", "min": 1, "safe": 96}}), [])
        self.assertEqual(len(generar_datos.validar("fishingZones", {
            1429: {"o": "juego", "min": 0, "safe": 96},
            1438: {"o": "juego", "min": 55, "safe": 55},
            1440: {"o": "juego", "min": 55, "safe": 150}})), 2)

    def test_guias_de_clase(self):
        conexion = sqlite3.connect(self.db)
        conexion.executescript("""
        CREATE TABLE ext_wh_rotacion (clase TEXT, espec TEXT, contexto TEXT, papel TEXT, objetivo TEXT,
            fase TEXT, situacion TEXT, nivel_min INTEGER, nivel_max INTEGER, lista INTEGER, orden INTEGER,
            mencion INTEGER, spell_id INTEGER);
        CREATE TABLE ext_wh_build (build_id TEXT, clase TEXT, espec TEXT, titulo TEXT,
            orden_en_seccion INTEGER);
        CREATE TABLE ext_wh_talento_orden (build_id TEXT, nivel INTEGER, talento_en TEXT, talento_es TEXT,
            node_id INTEGER, rango INTEGER);
        CREATE TABLE ext_wh_stat_prioridad (clase TEXT, espec TEXT, contexto TEXT, variante TEXT,
            lista INTEGER, orden INTEGER, estadistica TEXT);
        CREATE TABLE TalentTab (Name_lang TEXT, Name_lang_esES TEXT, OrderIndex INTEGER, ClassMask INTEGER);
        CREATE TABLE SpellName (ID INTEGER, Name_lang TEXT, Name_lang_esES TEXT);
        CREATE TABLE v_talentos (NodeID INTEGER, Name_enUS TEXT, Name_esES TEXT);
        INSERT INTO TalentTab VALUES ('Balance', 'Equilibrio', 2, 1024), ('Feral Combat', 'Combate feral', 0, 1024);
        INSERT INTO SpellName VALUES (2001, 'Spell One', 'Hechizo Uno'), (2002, 'Spell Two', 'Hechizo Dos');
        INSERT INTO ext_wh_rotacion VALUES
            ('druid', 'balance', 'tanque', 'dps', NULL, 'prioridad', NULL, 10, 20, 1, 1, 1, 1999),
            ('druid', 'balance', 'mazmorra', 'dps', 'boss', 'prioridad', NULL, 20, 60, 1, 1, 1, 2001),
            ('druid', 'balance', 'mazmorra', 'dps', 'boss', 'prioridad', NULL, 20, 60, 1, 1, 2, 2002),
            ('druid', 'balance', 'mazmorra', 'dps', 'boss', 'prioridad', NULL, 20, 60, 1, 1, 3, 2001),
            ('druid', 'balance', 'mazmorra', 'dps', 'boss', 'prioridad', NULL, 20, 60, 1, 2, 1, 2002),
            ('druid', 'balance', 'mazmorra', 'tank', 'boss', 'prioridad', NULL, 20, 60, 1, 1, 1, 2001),
            ('druid', 'feral', 'mazmorra', 'dps', NULL, 'prioridad', NULL, NULL, NULL, 1, 1, 1, 2002);
        INSERT INTO ext_wh_build VALUES
            ('raid', 'druid', 'balance', 'Balance Talent Build Raid', 1),
            ('level', 'druid', 'balance', 'Best Leveling Talent Build', 5),
            ('tank-level', 'druid', 'balance', 'Tank leveling guide', 9);
        INSERT INTO ext_wh_talento_orden VALUES ('level', 10, 'Raw talent title', 'Titulo crudo', 111, 1);
        INSERT INTO ext_wh_talento_orden VALUES ('tank-level', 10, 'Raw tank title', 'Titulo tanque', 112, 1);
        INSERT INTO v_talentos VALUES (111, 'Talent Name', NULL), (112, 'Tank Pick', NULL);
        INSERT INTO ext_wh_stat_prioridad VALUES
            ('druid', 'balance', 'tanque', NULL, 1, 1, 'stamina'),
            ('druid', 'balance', 'mazmorra', 'melee', 1, 1, 'crit'),
            ('druid', 'balance', 'mazmorra', NULL, 1, 1, 'spell_power'),
            ('druid', 'balance', 'mazmorra', NULL, 1, 2, 'hit'),
            ('druid', 'balance', 'mazmorra', NULL, 1, 3, 'hit');
        """)
        conexion.commit()
        conexion.close()

        self.assertEqual(self.generar(), 0)
        tabla = self.cargar("ClassGuides.lua")["classGuides"]
        druida = tabla["DRUID"]
        self.assertEqual(druida["o"], "wowhead")
        specs = list(druida["specs"].values())
        self.assertEqual([s["name"]["en"] for s in specs], ["Feral Combat", "Balance"], "OrderIndex 0 va primero")
        self.assertEqual([s["key"] for s in specs], ["feral", "balance"])
        balance = specs[1]
        self.assertEqual((balance["context"], balance["rotation"][1]["role"],
                          balance["rotation"][1]["steps"][1]["id"]), ("mazmorra", "dps", 2001))
        self.assertEqual(list(balance["rotation"][1]["steps"][1]["also"].values()), [2002])
        self.assertEqual(balance["rotation"][2]["role"], "tank", "diferente papel produce otra lista")
        self.assertEqual(balance["talents"][1]["name"]["en"], "Talent Name", "la build de tanque no gana")
        self.assertEqual(balance["talents"][1]["name"]["es"], "Titulo crudo", "completa idioma desde la tabla fuente")
        self.assertEqual((balance["statsContext"], list(balance["stats"].values())),
                         ("mazmorra", ["spell_power", "hit"]))
        self.assertEqual(druida["spells"][2001]["es"], "Hechizo Uno")
        self.assertIsNone(druida["spells"][1999], "se excluyen hechizos de contextos no elegidos")
        contenido = (self.salida / "ClassGuides.lua").read_text(encoding="utf-8")
        self.assertIn("[2001]", contenido, "ids enteros de spells usan claves Lua numéricas")
        self.assertNotIn("Best Leveling Talent Build", contenido)
        self.assertNotIn("Tank leveling guide", contenido)

    def test_campamento(self):
        extraer = generar_datos.extraer_campamento
        self.assertEqual([m["item"] for m in extraer(
            "- [Sharpening Wheel](https://x/item=279944) - Fuerza.\n"
            "- [Camp Chair](https://x/item=279979) - Crítico.\n")], [279944, 279979],
            "lista: orden de aparición")
        self.assertEqual([m["item"] for m in extraer(
            "- [Sharpening Wheel](https://x/item=279944)\n"
            "- [Camp Chair](https://x/item=279979)\n"
            "- [Lodestone](https://x/item=279960)\n\n"
            "The top 3 recommended camping buffs are [Lodestone](https://x/item=279960), "
            "[Camp Chair](https://x/item=279979) and [Sharpening Wheel](https://x/item=279944).\n")],
            [279960, 279979, 279944], "la frase «top N» manda")
        self.assertEqual([m["item"] for m in extraer(
            "- **Blacksmithing** (Strength): el mejor.\n"
            "- **Skinning** (Critical Strike Chance).\n")], [279944, 279979],
            "profesión en negrita")
        self.assertEqual([(m["item"], m.get("avoid")) for m in extraer(
            "- [Camp Tent](https://x/item=279978) - Rested XP.\n"
            "- [Fish Bowl](https://x/item=279967) - Stats.\n\n"
            "The campfire addition [Enchanted Lute](https://x/item=279976) conflicts with Mark of the Wild. "
            "Avoid adding this to your campfire when possible.\n")],
            [(279978, None), (279967, None), (279976, True)], "avoid va al final")
        self.assertEqual([m["item"] for m in extraer(
            "- [Camp Tent](https://x/item=279978)\n\n"
            "| **Profession** | **Camp Feature** |\n| --- | --- |\n"
            "| [Alchemy](https://x/skill=171) | [Mana Well](https://x/item=279956) |\n")],
            [279978], "la tabla genérica se ignora")
        self.assertEqual([m["item"] for m in extraer("[Greenhouse](https://x/item=279964)")], [279962],
                         "Greenhouse cuenta como Herboristería")
        self.assertEqual(extraer("Sin ninguna mejora del campamento."), [])
        self.assertEqual(len(generar_datos.validar("classGuides", {"HUNTER": {
            "o": "wowhead", "specs": [{"camp": [{"item": 279979}, {"item": 1, "avoid": "sí"}]}]}})), 1,
            "solo se admite una mejora conocida con avoid booleano")

    def test_recompensas_importantes(self):
        conexion = sqlite3.connect(self.db)
        conexion.executescript("""
            CREATE TABLE Item (ID INTEGER, ClassID INTEGER, SubclassID INTEGER);
            CREATE TABLE ItemSparse (ID INTEGER, Display_lang TEXT, Display_lang_esES TEXT,
                OverallQualityID INTEGER, ContainerSlots INTEGER, AllowableClass INTEGER);
            CREATE TABLE SkillRaceClassInfo (SkillID INTEGER, ClassMask INTEGER);
            CREATE TABLE ext_item_quest_rewards (item_id INTEGER, quest_id INTEGER);
            CREATE TABLE ext_quests (quest_id INTEGER, required_level INTEGER, quest_level INTEGER,
                required_races INTEGER, required_classes INTEGER);
            CREATE TABLE ext_quest_l10n (quest_id INTEGER, locale TEXT, name TEXT);
            CREATE TABLE ext_quest_starters (quest_id INTEGER, entity_type TEXT, entity_id INTEGER);
            CREATE TABLE ext_quest_relations (quest_id INTEGER, relation TEXT, related_quest_id INTEGER);
            CREATE TABLE ext_quest_blacklist (quest_id INTEGER);
            CREATE TABLE ext_npc_l10n (npc_id INTEGER, locale TEXT, name TEXT);
            CREATE TABLE questie_spawn (kind TEXT, entity_id INTEGER, zone_id INTEGER, x REAL, y REAL);
            INSERT INTO Item VALUES (900, 1, 0), (901, 1, 0), (902, 2, 7), (903, 2, 10);
            INSERT INTO ItemSparse VALUES (900, 'Bag', 'Bolsa', 1, 10, -1), (901, 'Pouch', 'Saquito', 1, 6, -1),
                (902, 'Sword', 'Espada', 3, 0, -1), (903, 'Staff', 'Vara', 2, 0, -1);
            INSERT INTO SkillRaceClassInfo VALUES (43, 1), (43, 8), (136, 1024);
            INSERT INTO ext_item_quest_rewards VALUES (900, 800), (901, 801), (902, 800), (903, 802), (900, 803),
                (900, 804);
            INSERT INTO ext_quests VALUES (800, 12, 14, 4294967373, NULL), (803, 5, 6, NULL, NULL),
                (804, 5, 6, NULL, NULL);
            INSERT INTO ext_quest_l10n VALUES (800, 'enUS', 'Bag quest'), (803, 'enUS', 'Hidden'),
                (804, 'enUS', 'No giver');
            INSERT INTO ext_quest_starters VALUES (800, 'npc', 7777), (803, 'npc', 7777);
            INSERT INTO ext_quest_relations VALUES (800, 'pre_quest_single', 799);
            INSERT INTO ext_quest_blacklist VALUES (803);
            INSERT INTO ext_npc_l10n VALUES (7777, 'enUS', 'Bag giver');
            CREATE TABLE ext_npcs (npc_id INTEGER, friendly_to_faction TEXT);
            INSERT INTO ext_npcs VALUES (7777, 'A');
            INSERT INTO questie_spawn VALUES ('npc', 7777, 12, 40, 60);
        """)
        conexion.commit()
        conexion.close()
        self.assertEqual(self.generar(), 0)
        quests = self.cargar("Quests.lua")["quests"]
        q = quests[800]
        self.assertEqual((q["bag"], q["req"], q["o"], list(q["giver"].values()), list(q["prevAny"].values())),
                         (10, 12, "questie", [7777], [799]))
        self.assertEqual(list(q["races"].values()), [1, 3, 4, 7, 95])
        self.assertEqual((q["weapons"][1]["id"], q["weapons"][1]["classes"]), (902, 9), "espada: quien la aprende")
        self.assertIsNone(quests[801], "bolsa pequeña")
        self.assertIsNone(quests[802], "arma que no es azul")
        self.assertIsNone(quests[803], "misión oculta en QuestieDB")
        self.assertIsNone(quests[804], "sin quién la dé")
        npc = self.cargar("Npcs.lua")["npcs"][7777]
        self.assertEqual((npc["name"]["en"], npc["pos"][1]["m"], npc["pos"][1]["x"]), ("Bag giver", 1429, 0.4))
        self.assertEqual(npc["side"], "A")

    def test_recetas_y_zonas_de_profesion(self):
        self.assertEqual(self.generar(), 0)
        recetas = self.cargar("ProfessionRecipes.lua")["professionRecipes"]
        alquimia = recetas[171]
        self.assertEqual([e["id"] for e in alquimia.values()], [2330, 2334, 2331],
                         "orden por min e id; fuera duplicadas, sin reactivos y con rangos invertidos")
        pocion = alquimia[2]
        self.assertEqual((pocion["min"], pocion["y"], pocion["g"], pocion["item"], pocion["learn"]),
                         (1, 10, 20, 121, 668))
        self.assertEqual([[r[1], r[2]] for r in pocion["r"].values()], [[2447, 3], [5555, 1]])
        self.assertEqual((pocion["name"]["es"], pocion["name"]["en"]), ("Enseñada", "Taught"))
        self.assertIsNone(alquimia[1]["name"], "receta sin nombre")
        menor = alquimia[3]
        self.assertEqual((menor["min"], menor["item"], menor["learn"]), (25, 118, None))
        self.assertEqual([[r[1], r[2]] for r in menor["r"].values()], [[2447, 1], [2449, 2]],
                         "reactivos sin repetir y ordenados")
        self.assertEqual([e["id"] for e in recetas[164].values()], [2661])

        reactivos = self.cargar("Reagents.lua")["reagents"]
        self.assertEqual((reactivos[2447]["name"]["es"], reactivos[2447]["name"]["en"], reactivos[2447]["o"]),
                         ("Flor de paz", "Peacebloom", "db2"))
        self.assertEqual(sorted(reactivos), [2447, 2449, 2840], "solo reactivos de recetas publicadas y con nombre")

        zonas = self.cargar("ProfessionZones.lua")["professionZones"]
        tramos = [(e["from"], e["to"], e["m"], e["side"]) for e in zonas[171].values()]
        self.assertEqual(tramos, [(1, 75, 1429, None), (75, 150, 1438, "H")],
                         "tramo de las dos facciones sin bando; zona sin mapa descartada")
        self.assertEqual([(e["from"], e["m"], e["side"]) for e in zonas[164].values()], [(1, 1429, "H")])
        huecos = json.loads((self.informe / "huecos.json").read_text(encoding="utf-8"))
        self.assertIn(("zona_mapa", 777), {(h["tipo"], h["id"]) for h in huecos})

    def test_habilidad_de_instructor(self):
        conexion = sqlite3.connect(self.db)
        conexion.executescript("""
            CREATE TABLE obs_instructor_servicio (spell_id INTEGER, nombre TEXT, coste INTEGER,
                habilidad_req INTEGER);
            INSERT INTO obs_instructor_servicio VALUES (9003, 'Observada', NULL, 75);
            INSERT INTO v_receta VALUES
                (171, 9001, 1, 100, 120, 130, NULL, 'Del instructor', 'Trainer'),
                (171, 9002, 1, 30, 100, 131, NULL, 'Amarilla baja', 'Low yellow'),
                (171, 9003, 1, 100, 120, 132, NULL, 'Observada', 'Observed');
            INSERT INTO v_receta_reactivo VALUES
                (9001, 2447, 1, 'Flor de paz', 'Peacebloom'),
                (9002, 2447, 1, 'Flor de paz', 'Peacebloom'),
                (9003, 2447, 1, 'Flor de paz', 'Peacebloom');
            INSERT INTO v_entrenador_hechizo (tipo, profesion_id, spell_id, habilidad_req, origen) VALUES
                ('profession', 171, 9001, 85, 'forever'),
                ('profession', 171, 9002, 85, 'forever'),
                ('profession', 171, 9003, 20, 'forever'),
                ('profession', 171, 2334, 90, 'forever'),
                ('profession', 171, 2330, 85, 'forever'),
                ('profession', 171, 2259, 125, 'forever');
        """)
        conexion.commit()
        conexion.close()
        self.assertEqual(self.generar(), 0)
        recetas = {e["id"]: e for e in
                   self.cargar("ProfessionRecipes.lua")["professionRecipes"][171].values()}
        self.assertEqual((recetas[9001]["min"], recetas[9001]["y"]), (85, 100),
                         "la habilidad del instructor sustituye a la de DB2")
        self.assertEqual((recetas[9002]["min"], recetas[9002]["y"]), (85, 85),
                         "si el nuevo mínimo supera la amarilla, la sube")
        self.assertEqual(recetas[9003]["min"], 75, "lo observado en el instructor manda sobre la vista")
        self.assertEqual((recetas[2334]["min"], recetas[2334]["y"]), (1, 10),
                         "las recetas que se aprenden con un objeto no cambian")
        self.assertEqual(recetas[2330]["min"], 1, "si supera la gris se deja la habilidad original")
        informe = (self.informe / "informe-datos.md").read_text(encoding="utf-8")
        self.assertIn("Recetas de instructor", informe, "las que no se pueden subir se cuentan en el informe")
        hechizos = self.cargar("ProfessionSpells.lua")["professionSpells"][171]
        self.assertEqual(hechizos[1]["skill"], 125, "el hechizo de instructor lleva su habilidad")

        conexion = sqlite3.connect(self.db)
        conexion.executescript("DROP TABLE v_entrenador_hechizo; DROP TABLE obs_instructor_servicio;")
        conexion.commit()
        conexion.close()
        self.assertEqual(self.generar(), 0)
        recetas = {e["id"]: e for e in
                   self.cargar("ProfessionRecipes.lua")["professionRecipes"][171].values()}
        self.assertEqual(recetas[9001]["min"], 1, "sin fuentes se queda la habilidad de DB2")
        hechizos = self.cargar("ProfessionSpells.lua")["professionSpells"][171]
        self.assertEqual(hechizos[1]["skill"], 1, "sin fuentes se queda la habilidad de la entrega")
        self.assertIn("v_entrenador_hechizo", (self.informe / "informe-datos.md").read_text(encoding="utf-8"))

    def test_fuentes_de_objetos(self):
        conexion = sqlite3.connect(self.db)
        conexion.executescript("""
            CREATE TABLE ItemSparse (ID INTEGER, Display_lang TEXT, Display_lang_esES TEXT);
            CREATE TABLE questie_spawn (kind TEXT, entity_id INTEGER, zone_id INTEGER, x REAL, y REAL);
            CREATE TABLE ext_npc_l10n (npc_id INTEGER, locale TEXT, name TEXT);
            CREATE TABLE ext_object_l10n (object_id INTEGER, locale TEXT, name TEXT);
            INSERT INTO ItemSparse VALUES (668, 'Pattern: Taught', 'Patrón: Enseñada'),
                (5000, 'Linen Cloth', 'Lino'), (5001, 'Quest thing', 'Cosa'),
                (5002, 'Nameless source', 'Sin fuente');
            INSERT INTO questie_item_drop VALUES
                (5000, 'npc', 10), (5000, 'npc', 11), (5000, 'npc', 12), (5000, 'npc', 13),
                (5000, 'npc', 14), (5000, 'npc', 15), (5000, 'npc', 16),
                (5001, 'object', 900), (5001, 'vendor', 200),
                (668, 'npc', 30), (2447, 'object', 2039);
            INSERT INTO questie_drop_rate VALUES
                (5000, 10, 10), (5000, 11, 90), (5000, 12, 80), (5000, 13, 70),
                (5000, 14, 100), (5000, 15, 60), (5000, 16, 20);
            INSERT INTO obs_botin VALUES (14, 5000, 5, 10), (17, 5000, 1, 2);
            INSERT INTO ext_quest_objective_items VALUES (300, 1, 5000), (300, 2, 5001), (300, 3, 5555),
                (300, 4, 5002);
            INSERT INTO questie_spawn VALUES ('npc', 30, 12, 40, 60);
            INSERT INTO ext_npc_l10n VALUES (30, 'enUS', 'Recipe keeper');
        """)
        conexion.commit()

        generador = generar_datos.Generador(conexion)
        fuentes = generador._fuentes_objetos([5000, 5001])
        conexion.close()
        self.assertEqual(fuentes[5000]["drop"], [14, 17, 11, 12, 13],
                         "lo observado va delante, después por probabilidad y se recorta a 5")
        self.assertEqual(fuentes[5000]["pct"], {14: 50.0, 11: 90.0, 12: 80.0, 13: 70.0},
                         "probabilidad observada con muertes suficientes; sin ellas queda fuera de pct")
        self.assertEqual(fuentes[5000]["seen"], [14, 17], "seen lista solo los PNJ observados")
        self.assertEqual((fuentes[5001]["obj"], fuentes[5001]["vendor"]), ([900], [200]))
        self.assertEqual(fuentes[5001]["drop"], [])

        self.assertEqual(self.generar(), 0)
        sales = self.cargar("ItemSources.lua")["itemSources"]
        self.assertEqual(sorted(sales), [668, 2447, 2449, 2840, 5000, 5001],
                         "reactivos con nombre, objetos learn y objetos de objetivos")
        self.assertIsNone(sales[5555], "un objetivo sin nombre ni fuentes no entra")
        self.assertIsNone(sales[5002], "un objeto con nombre pero sin fuentes tampoco entra")
        self.assertEqual((sales[5000]["name"]["es"], sales[5000]["name"]["en"]), ("Lino", "Linen Cloth"))
        self.assertEqual(list(sales[5000]["seen"].values()), [14, 17])
        self.assertEqual([sales[5000]["pct"][n] for n in (14, 11, 12, 13)], [50.0, 90.0, 80.0, 70.0])
        self.assertEqual(sales[2447]["name"]["es"], "Flor de paz", "el reactivo reutiliza el nombre de Reagents")
        self.assertIsNone(sales[2447]["drop"])
        self.assertEqual(list(sales[2447]["obj"].values()), [2039])
        self.assertEqual(list(sales[668]["drop"].values()), [30], "los objetos learn llevan sus fuentes")
        self.assertIsNone(sales[668]["seen"])
        self.assertEqual((list(sales[5001]["obj"].values()), sales[5001]["o"]), ([900], "questie"))

        objetivos = self.cargar("Objectives.lua")["objectives"][300]["i"]
        self.assertEqual([e["id"] for e in objetivos.values()], [5000, 5001, 5555, 5002])
        self.assertEqual(list(objetivos[1]["drop"].values()), [14, 17, 11, 12, 13])
        self.assertIsNone(objetivos[1]["seen"], "objectives no publica seen")

        spots = self.cargar("Spots.lua")["spots"]
        self.assertEqual((spots[30]["name"]["en"], spots[30]["pos"][1]["m"], spots[30]["pos"][1]["x"]),
                         ("Recipe keeper", 1429, 0.4), "spots incluye las fuentes nuevas")

    def test_zonas_de_pesca(self):
        self.assertEqual(self.generar(), 0)
        pesca = self.cargar("FishingZones.lua")["fishingZones"]
        self.assertEqual((pesca[1429]["min"], pesca[1429]["safe"], pesca[1429]["o"]), (55, 135, "juego"),
                         "margen propio de la zona")
        self.assertEqual((pesca[1438]["min"], pesca[1438]["safe"]), (1, 96), "sin margen propio se usa 95")
        self.assertIsNone(pesca[1440], "una zona sin habilidad mínima no entra")

        conexion = sqlite3.connect(self.db)
        conexion.executescript("DROP TABLE v_pesca_zona;")
        conexion.commit()
        conexion.close()
        (self.salida / "FishingZones.lua").unlink()
        self.assertEqual(self.generar(), 0)
        self.assertFalse((self.salida / "FishingZones.lua").exists(), "sin la vista no se genera la tabla")
        self.assertIn("v_pesca_zona", (self.informe / "informe-datos.md").read_text(encoding="utf-8"))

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

    def test_sin_entrega(self):
        self.entrega = Path(self.tmp.name) / "no-existe"
        self.assertEqual(self.generar(), 0)
        self.assertFalse((self.salida / "ClassSpells.lua").exists(), "sin entrega no se crea la tabla")
        self.assertTrue((self.salida / "Quests.lua").exists())

    def test_sin_base(self):
        self.assertEqual(generar_datos.generar(Path(self.tmp.name) / "no.sqlite", self.salida, self.informe), 2)


if __name__ == "__main__":
    unittest.main()
