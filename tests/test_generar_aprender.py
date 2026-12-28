#!/usr/bin/env python3
"""Pruebas de tools/generar_aprender.py sobre una base SQLite mínima."""
from pathlib import Path
import re
import sqlite3
import subprocess
import sys
import tempfile

try:
    from lupa.lua51 import LuaRuntime
except ImportError as exc:
    raise SystemExit("Falta lupa.lua51; instala el paquete lupa para ejecutar las pruebas.") from exc

RAIZ = Path(__file__).resolve().parents[1]
GENERADOR = RAIZ / "tools" / "generar_aprender.py"


def crear_base(ruta):
    con = sqlite3.connect(ruta)
    cur = con.cursor()
    cur.executescript("""
        CREATE TABLE v_receta (profesion_id, spell_id, nombre, habilidad_requerida,
            habilidad_naranja, habilidad_amarillo, habilidad_verde, habilidad_gris,
            como_se_aprende, objeto_receta_id, objeto_id);
        CREATE TABLE v_profesion_rango (spell_id, spell_id_alternativo);
        CREATE TABLE ItemSparse (ID, RequiredSkillRank, RequiredLevel, Display_lang, RequiredHoliday);
        CREATE TABLE ItemEffect (ID, TriggerType, SpellID);
        CREATE TABLE itemxitemeffect (ID, ItemEffectID, ItemID);
        CREATE TABLE v_receta_reactivo (receta_id, item_id, cantidad);
        CREATE TABLE obs_wdc_receta_reactivo (receta, item_id, cantidad, ultima_vez);
        CREATE TABLE v_profesion (profesion_id, nombre, nombre_en);
        CREATE TABLE v_entrenador_hechizo (npc_id, spell_id, coste, habilidad_req, tipo,
            clase_id, nivel_req, hechizo, hechizo_en);
        CREATE TABLE v_hechizos_instructor (ClassMask, SpellID, Level);
        CREATE TABLE v_hechizos_clase (ClassMask, SpellID, AcquireMethod);
        CREATE TABLE v_objeto_fuente (item_id, tipo, npc_id, precio, quest_id, objeto_id, faccion);
        CREATE TABLE man_receta_fuente (item_id, tipo, npc_id, objeto_id, quest_id, porcentaje, precio);
        CREATE TABLE v_vendedor_objeto (npc_id, item_id, precio);
        CREATE TABLE v_botin (npc_id, item_id, porcentaje);
        CREATE TABLE v_npc (npc_id, nombre, nombre_idioma, nombre_en);
        CREATE TABLE ext_npcs (npc_id, min_level, max_level);
        CREATE TABLE questie_npc (ID, friendlyToFaction, name, subName, questStarts, questEnds);
        CREATE TABLE ext_npc_l10n (npc_id, locale, name, sub_name);
        CREATE TABLE man_evento_mision (holiday_id, quest_id, rol);
        CREATE TABLE man_evento (holiday_id, nombre_en);
        CREATE TABLE Holidays (ID, HolidayNameID);
        CREATE TABLE HolidayNames (ID, Name_lang, Name_lang_esES);
        CREATE TABLE v_profesion_instructor (npc_id, faccion);
        CREATE TABLE v_npc_pos (npc_id, zona_id, x, y, origen);
        CREATE TABLE ext_area_to_uimap (area_id, ui_map_id, is_override);
        CREATE TABLE v_mision (quest_id, titulo, titulo_idioma, nivel);
        CREATE TABLE v_mision_requisito (quest_id, nivel_requerido, razas, clases);
        CREATE TABLE v_mision_hechizo (quest_id, spell_id, spell_id_aprendido, origen, prioridad);
        CREATE TABLE v_mision_npc (quest_id, npc_id, rol, origen);
        CREATE TABLE v_grimorio (spell_id, item_id, nivel_requerido, precio);
        CREATE TABLE SkillLineAbility (Spell, SkillLine);
        CREATE TABLE SkillRaceClassInfo (SkillID, ClassMask);
        CREATE TABLE obs_wdc_doma_habilidad (npc_id, spell_id);
        CREATE TABLE obs_wdc_doma (npc_id, nivel);
        CREATE TABLE ext_quest_l10n (quest_id, locale, name);
        CREATE TABLE questie_quest (ID, name);
        CREATE TABLE v_objeto_mundo (objeto_id, nombre, nombre_idioma, nombre_en);
        CREATE TABLE v_companero (item_id, objeto, spell_id, hechizo, tipo, nivel, habilidad,
            origen_tipo, npc_id, quest_id, precio);
        CREATE TABLE v_nodo_zona (tipo, objeto_id, nombre, nombre_en, item_id,
            objeto_obtenido, zona_id, zona, puntos, veces_vistos_en_juego,
            habilidad_minima_vista, habilidad_minima, origen_habilidad, origen);
        CREATE TABLE v_pesca_zona_pez (zone_id, zona, zona_en, item_id, pez, pez_en, origen);
        CREATE TABLE obs_desuello_objeto (npc_id, item_id, veces, fuente,
            primera_vez, ultima_vez);
        CREATE TABLE obs_wdc_nodo_botin (entry_id, item_id, veces, fuente,
            primera_vez, ultima_vez);
        CREATE TABLE obs_wdc_nodo_zona (entry_id, map_id, veces, fuente,
            primera_vez, ultima_vez);
        CREATE TABLE v_talentos_forever (NodeID, TreeID, SpellID, nombre_es, nombre_en,
            class_id, clase_es, clase_en, class_slug, rama_es, rama_en, tree_slug,
            puntos_requeridos, talento_previo_node_id, talento_previo_es, talento_previo_en,
            max_rank, max_rank_cliente, cambio, descripcion_es, descripcion_en_cliente,
            PosX, PosY, version, build);
        CREATE TABLE TalentTab (ID, Name_lang, Name_lang_esES, ClassMask, OrderIndex);
        CREATE TABLE legado_ventaja (tree_id, arbol, node_id, spell_id, nombre_es, nombre_en,
            rangos_max, coste_por_rango, previo_node_id, puntos_previos_requeridos,
            maximo_puntos, en_guia, pos_x, pos_y, origen);
        CREATE TABLE GlobalStrings (ID, BaseTag, TagText_lang, TagText_lang_esES);
    """)
    cur.executemany("INSERT INTO v_profesion VALUES (?, ?, ?)",
                    [(171, "Alquimia", "Alchemy"), (164, "Herrería", "Blacksmithing")])
    cur.executemany("INSERT INTO v_profesion_rango VALUES (?, ?)",
                    [(9999, None), (None, 9998)])
    cur.executemany("INSERT INTO v_receta VALUES (?,?,?,?,?,?,?,?,?,?,?)", [
        (171, 100, "Poción de prueba", 1, 1, 10, 20, 30, "objeto", 5000, 1000),
        (171, 101, "Receta de instructor", 1, 5, 10, 20, 30, "instructor", None, 1001),
        (171, 102, "Sin materiales ni objeto", 1, 1, 1, 1, 1, "db2", None, None),
        (171, 103, None, 1, 1, 1, 1, 1, "db2", None, 1003),
        (171, 9999, "Rango principal", 1, 1, 1, 1, 1, "db2", None, 1003),
        (171, 9998, "Rango alternativo", 1, 1, 1, 1, 1, "db2", None, 1004),
        (171, 104, "Duplicada alta", 9, 1, 1, 1, 1, "db2", 5004, 1004),
        (164, 104, "Duplicada baja", 2, 3, 4, 5, 6, "db2", 5004, 1004),
        (171, 105, "Solo observado", 1, 1, 1, 1, 1, "db2", 5005, 1005),
        (171, 106, "Ambas fuentes", 1, 1, 1, 1, 1, "db2", 5006, 1006),
        (171, 107, "Observado duplicado", 1, 1, 1, 1, 1, "db2", 5007, 1007),
        (171, 108, "Sin fuente forever", 1, 1, 1, 1, 1, "db2", 5008, 1008),
        (171, 109, "Botín sin porcentaje", 1, 1, 1, 1, 1, "db2", 5009, 1009),
        (171, 110, "Muchos botines", 1, 1, 1, 1, 1, "db2", 5010, 1010),
        (171, 111, "Instructor forever", 1, 1, 1, 1, 1, "instructor", 5011, 1011),
        (171, 112, "Instructor whatstraining", 1, 1, 1, 1, 1, "instructor", 5012, 1012),
        (171, 113, "Vendedor y misión", 1, 1, 1, 1, 1, "db2", 5013, 1013),
        (171, 114, "Sin fuente whatstraining", 1, 1, 1, 1, 1, "db2", 5014, 1014),
        (171, 115, "Instructor con coste", 1, 1, 1, 1, 1, "instructor", 5015, 1015),
        (164, 116, "Materiales sin objeto", 1, 1, 1, 1, 1, "db2", None, None),
        (171, 117, "Porcentajes raros", 1, 1, 1, 1, 1, "db2", 5017, 1017),
        (171, 118, "Solo objeto de mundo", 1, 1, 1, 1, 1, "db2", None, 1018),
    ])
    cur.executemany("INSERT INTO ItemSparse (ID, RequiredSkillRank) VALUES (?, ?)",
                    [(5004, 125), (5000, 0)])
    cur.execute("INSERT INTO ItemSparse (ID, RequiredLevel) VALUES (?, ?)", (16000, 20))
    cur.executemany("INSERT INTO ItemSparse (ID, RequiredHoliday) VALUES (?, ?)", [
        (5000, 264), (5013, 324), (59999, 141),
    ])
    cur.executemany("INSERT INTO man_evento_mision (holiday_id, quest_id, rol) VALUES (?, ?, ?)", [
        (141, 7000, None), (264, 7001, None),
    ])
    cur.executemany("INSERT INTO Holidays (ID, HolidayNameID) VALUES (?, ?)", [
        (141, 14), (263, 1), (324, 16),
    ])
    cur.executemany("INSERT INTO HolidayNames (ID, Name_lang, Name_lang_esES) VALUES (?, ?, ?)", [
        (14, "Feast of Winter Veil", "El festín del Festival de Invierno"),
        (1, "Darkmoon Faire", "Feria de la Luna Negra"),
        (16, "Hallow's End", "Halloween"),
    ])
    cur.execute("INSERT INTO ItemEffect (ID, TriggerType, SpellID) VALUES (?, ?, ?)",
                (1, 0, 600))
    cur.execute("INSERT INTO itemxitemeffect VALUES (?, ?, ?)", (1, 1, 16000))
    cur.executemany("INSERT INTO v_receta_reactivo VALUES (?, ?, ?)",
                    [(100, 2000, 2), (100, 2001, 1), (106, 2000, 3),
                     (116, 2002, 4), (117, 2003, 1)])
    cur.executemany("INSERT INTO obs_wdc_receta_reactivo VALUES (?, ?, ?, ?)",
                    [("105", 3000, 4, "2026-01-01 00:00:00"),
                     ("105", 3000, 1, "2026-02-01 00:00:00"),
                     ("105", 3001, 2, "2026-01-01 00:00:00"),
                     ("106", 3999, 9, "2026-01-01 00:00:00"),
                     ("107", 3002, 3, "2026-01-01 00:00:00"),
                     ("107", 3002, 5, "2026-02-01 00:00:00"),
                     ("107", 3002, 5, "2026-02-01 00:00:00"),
                     ("107", 3002, 8, "2026-02-01 00:00:00"),
                     ("100", 3998, 7, "2026-01-01 00:00:00"),
                     ("no-numerica", 1, 1, "2026-01-01 00:00:00")])
    cur.executemany("INSERT INTO v_entrenador_hechizo (npc_id, spell_id, coste, "
                    "habilidad_req, tipo, clase_id, nivel_req, hechizo) "
                    "VALUES (?, ?, ?, ?, ?, ?, ?, ?)",
                    [(3001, 115, 100, 50, "profession", None, None, None),
                     (3002, 115, 200, 75, "profession", None, None, None),
                     (3002, 115, 100, 50, "profession", None, None, None),
                     (3003, 999, 10, 10, "profession", None, None, None),
                     (3004, 200, 100, 0, "class", 8, 6, "Bola de fuego"),
                     (3005, 200, 100, 0, "class", 8, 6, "Bola de fuego"),
                     (3004, 201, 200, 0, "class", 8, 5, "Escarcha"),
                     (3005, 202, 300, 0, "class", 8, 10, "Runa de escarcha"),
                     (3007, 202, 300, 0, "class", 8, 10, "Runa de escarcha"),
                     (3004, 203, 0, 0, "class", 8, 8, "Sin nivel DB2"),
                     (3006, 204, 400, 0, "class", 2, 12, "Runa de guerra"),
                     (3010, 300, 250, 0, "class", 1, 1, "Embestir"),
                     (2704, 196, 0, 0, "weapon", None, None, None),
                     (2704, 197, 0, 0, "weapon", None, None, None),
                     (4732, 33388, 1052631, 0, "riding", None, None, None),
                     (4732, 33391, 10526315, 0, "riding", None, None, None),
                     (4753, 33388, 1052631, 0, "riding", None, None, None),
                     (4753, 33391, 10526315, 0, "riding", None, None, None),
                     (4753, 828, 200000, 0, "riding", None, 1, None),
                     (3001, 500, 0, 0, "pet", None, 5, None),
                     (3002, 500, 0, 0, "pet", None, 5, None),
                     (3001, 501, 440, 0, "pet", None, 20, None),
                     (9100, 3561, 2000, 20, "class", 8, 20,
                      "Teletransporte a: Ventormenta"),
                     (9100, 3562, 15000, 40, "class", 8, 40, "Portal: Forjar")])
    cur.executemany("INSERT INTO v_hechizos_instructor VALUES (?, ?, ?)",
                    [(128, 200, 4), (128, 201, None), (128, 202, 3),
                     (2, 204, 5), (1, 300, 2)])
    cur.executemany("INSERT INTO v_hechizos_clase VALUES (?, ?, ?)",
                    [(128, 200, 0), (128, 201, 0), (128, 202, 3),
                     (2, 204, 3), (1, 300, 0)])
    filas = [
        (5000, "vendedor", 4000, 250, None, None, "Alianza"),
        (5000, "vendedor", 4050, None, None, None, None),
        (5000, "botin", 4001, None, None, None, "Horda"),
        (5000, "mision", None, None, 7000, None, None),
        (5000, "objeto", None, None, None, 8000, None),
        (5009, "botin", 2000, None, None, None, None),
        (5013, "vendedor", 4100, 100, None, None, "Alianza"),
        (5013, "mision", None, None, 7001, None, None),
        (5013, "objeto", None, None, None, 8001, None),
        (5017, "botin", 3100, None, None, None, None),
        (5017, "botin", 3101, None, None, None, "Alianza"),
        (5017, "botin", 3102, None, None, None, None),
        (99999, "vendedor", 9999, 1, None, None, None),
        (16000, "vendedor", 4000, 250, None, None, "Alianza"),
        (16000, "vendedor", 4050, None, None, None, None),
    ]
    for i in range(1, 13):
        filas.append((5010, "botin", 5000 + i, None, None, None, None))
    cur.executemany("INSERT INTO v_objeto_fuente VALUES (?,?,?,?,?,?,?)", filas)
    cur.executemany("INSERT INTO man_receta_fuente VALUES (?,?,?,?,?,?,?)", [
        (5000, "vendor", 4050, None, None, None, 77),
        (5013, "vendor", 4100, None, None, None, 100),
        (5017, "drop", 3100, None, None, None, None),
        (5017, "drop", 3102, None, None, 12.34, None),
        (99999, "vendor", 9999, None, None, None, 1),
    ])
    cur.executemany("INSERT INTO v_vendedor_objeto VALUES (?, ?, ?)",
                    [(4200, 5013, 150), (4300, 99999, 1)])
    botin = [(4001, 5000, 2.5), (2000, 5009, None),
             (3100, 5017, 0.04), (3101, 5017, 0.06), (3102, 5017, 99.9),
             (99999, 99999, 50)]
    for i in range(1, 13):
        botin.append((5000 + i, 5010, float(i)))
    cur.executemany("INSERT INTO v_botin VALUES (?, ?, ?)", botin)
    cur.executemany("INSERT INTO v_npc VALUES (?, ?, ?, ?)", [
        (4000, "Vendedor Alianza", "es", "Alliance Vendor"),
        (4001, "Jefe de botín", "es", "Loot Chief"),
        (2000, "Bicho", "es", "Critter"),
        (3100, "Rata", "es", None),
        (3101, "Rata dos", "es", "Rat Two"),
        (3102, "Rata tres", "es", "Rat Three"),
        (3001, "Instructor Uno", "es", "Trainer One"),
        (3004, "Instructor de clase", "es", "Class Trainer"),
        (3005, "Instructora de clase", "es", "Class Trainer Two"),
        (3006, "Instructor de runas", "es", "Rune Trainer"),
        (3007, "Instructor de escarcha", "es", "Frost Trainer"),
        (3010, "Instructor de guerra", "es", "War Trainer"),
        (4200, "Comerciante", "es", "Trader"),
        (4050, "Vendedor sin precio", "es", "Priceless Vendor"),
        (6003, "Instructor Forever", "es", "Forever Trainer"),
        (2704, "Hanashi", "es", "Hanashi"),
        (4732, "Randal Predatio", "es", "Randal Hunter"),
        (4753, "Jartsam", "es", "Jartsam"),
        (9001, "Bestia uno", "es", "Beast One"),
        (9002, "Bestia dos", "es", "Beast Two"),
        (9100, "Instructor de portales", "es", "Portal Trainer"),
        (4600, "Vendedor de monturas", "es", "Mount Vendor"),
        (4601, "Bestia de mascota", "es", "Pet Beast"),
    ] + [(5000 + i, f"PNJ {i}", "es", f"NPC {i}") for i in range(1, 13)])
    cur.executemany("INSERT INTO ext_npcs (npc_id, min_level, max_level) VALUES (?, ?, ?)", [
        (4000, 12, 14),
        (3001, 8, 10),
        (3004, 55, 56),
        (4200, 0, 0),
    ])
    cur.executemany("INSERT INTO questie_npc (ID, friendlyToFaction, name) VALUES (?, ?, ?)", [
        (4000, "A", "Vendedor Alianza"),
        (4001, "H", "Loot Chief"),
        (2000, None, "Critter"),
        (4200, "AH", "Comerciante"),
        (3002, "H", "Trainer Two"),
        (6002, "A", "WT Drop"),
    ])
    cur.execute("UPDATE questie_npc SET subName = 'Smokywood Pastures' WHERE ID = 4000")
    cur.execute("UPDATE questie_npc SET subName = 'Darkmoon Faire Drink Vendor' WHERE ID = 4200")
    cur.execute("INSERT INTO questie_npc (ID, friendlyToFaction, name, subName, "
                "questStarts, questEnds) VALUES (?, ?, ?, ?, ?, ?)",
                (3001, None, "Trainer One", None, "[7000]", None))
    cur.executemany("INSERT INTO v_profesion_instructor VALUES (?, ?)",
                    [(2000, "Horda"), (3001, "Ambas")])
    cur.executemany("INSERT INTO v_npc_pos VALUES (?, ?, ?, ?, ?)", [
        (4000, 10, 90, 90, "externa"),
        (4000, 10, 50, 50, "questie"),
        (4000, 11, 20, 20, "wowhead"),
        (4000, 10, 30.04, 40.06, "juego"),
        (3100, 99, 10, 10, "questie"),
        (3100, 10, 12.34, 56.78, "externa"),
        (2000, 11, 10, 10, "juego"),
        (2000, 10, 20, 30, "juego"),
        (3004, 10, 55, 66, "juego"),
        (2704, 10, 50, 50, "juego"),
        (4732, 10, 40, 40, "juego"),
        (9001, 10, 20, 20, "juego"),
        (9002, 10, 30, 30, "juego"),
        (9100, 10, 60, 60, "juego"),
    ])
    cur.executemany("INSERT INTO ext_area_to_uimap VALUES (?, ?, ?)",
                    [(10, 1420, 0), (11, 1421, 0), (10, 1499, 1)])
    cur.executemany("INSERT INTO v_mision VALUES (?, ?, ?, ?)", [
        (7000, "Misión de prueba", "es", 10),
        (7001, "English Only", "en", 20),
        (7100, "Misión forever", "es", 5),
        (7400, "Misión de la montura", "es", 40),
    ])
    cur.executemany("INSERT INTO v_mision_requisito VALUES (?, ?, ?, ?)", [
        (7000, 20, "1,3", "8"),
        (7001, 12, "1,3", "8"),
    ])
    cur.executemany("INSERT INTO v_mision_hechizo VALUES (?, ?, ?, ?, ?)", [
        (7000, 400, None, "blizzard", 2),
        (7001, 499, 401, "blizzard", 2),
        (7000, 999, None, "wowhead", 5),
    ])
    cur.executemany("INSERT INTO v_grimorio VALUES (?, ?, ?, ?)", [
        (600, 16000, 20, 250),
    ])
    cur.executemany("INSERT INTO SkillLineAbility VALUES (?, ?)", [
        (196, 44), (197, 172),
    ])
    cur.executemany("INSERT INTO SkillRaceClassInfo VALUES (?, ?)", [
        (44, 1), (172, 0),
    ])
    cur.executemany("INSERT INTO obs_wdc_doma VALUES (?, ?)", [
        (9001, 8), (9002, 3),
    ])
    cur.executemany("INSERT INTO obs_wdc_doma_habilidad VALUES (?, ?)", [
        (9001, 500), (9002, 500),
    ])
    cur.executemany("INSERT INTO ext_quest_l10n VALUES (?, ?, ?)", [
        (7000, "enUS", "Test Quest"),
        (7001, "esES", "Misión inglesa"),
        (7100, "enUS", "Forever Quest"),
        (7400, "enUS", "Mount Quest"),
    ])
    cur.executemany("INSERT INTO v_mision_npc VALUES (?, ?, ?, ?)", [
        (7000, 3004, "dador", "juego"),
        (7001, 3005, "dador", "juego"),
    ])
    cur.executemany("INSERT INTO questie_quest VALUES (?, ?)", [
        (7000, "Test Quest"), (7001, "English Only")])
    cur.executemany("INSERT INTO v_objeto_mundo VALUES (?, ?, ?, ?)", [
        (8000, "Old Chest", "en", "Old Chest"),
        (8001, "Cofre de prueba", "es", "Test Chest"),
    ] + [(8100 + i, f"Cofre {i}", "es", f"Chest {i}") for i in range(1, 7)])

    # Monturas y mascotas: con vendedor, misión, botín, sin fuente y descartables.
    cur.executemany("INSERT INTO v_companero VALUES (?,?,?,?,?,?,?,?,?,?,?)", [
        (1700, "Brida de prueba", 700, "Caballo de prueba", "mount", 40, 75,
         "vendor", 4600, None, 1000),
        (1700, "Brida de prueba", 700, "Caballo de prueba", "mount", 40, 75,
         "quest", None, 7400, None),
        (1701, "Brida de prueba Deptecated", 700, "Caballo de prueba", "mount", 40, 75,
         "other", None, None, None),
        (1702, "Montura sin fuente", 701, "Montura sin fuente", "mount", 20, 75,
         "other", None, None, None),
        (1705, "Montura de prueba TEST", 703, "Montura de prueba", "mount", 20, 75,
         "other", None, None, None),
        (1710, "Silbato antiguo", 706, "Raptor antiguo", "mount", 40, 75,
         "other", None, None, None),
        (1706, "Jaula de mascota", 704, "Mascota", "pet", 1, None,
         "drop", 4601, None, None),
        (1707, "Cachorro sin fuente", 705, "Cachorro", "pet", 5, None,
         "other", None, None, None),
        (1708, "Cachorro de vendedor", 705, "Cachorro", "pet", 10, None,
         "vendor", 4600, None, 500),
        (1709, "Mascota sin hechizo", None, None, "pet", 1, None,
         "other", None, None, None),
        (1711, "Otra sin hechizo", 0, None, "pet", 1, None,
         "other", None, None, None),
    ])
    cur.executemany("INSERT INTO ItemSparse (ID, Display_lang) VALUES (?, ?)", [
        (1700, "Trial Bridle"), (1701, "Deptecated Trial Bridle"),
        (1702, "Sourceless Mount"), (1705, "Test Mount"), (1706, "Pet Cage"),
        (1707, "Sourceless Cub"), (1708, "Vendor Cub"), (1710, "Old Whistle"),
    ])

    # Materiales: 5 vendedores por facción, botín, misiones, cofres, nodos, pesca y desuello.
    filas_materiales = []
    for base, faccion in ((7100, "Alianza"), (7110, "Horda"), (7120, "Ambas")):
        for i in range(1, 8):
            filas_materiales.append((2000, "vendedor", base + i, 1000 + base % 1000 + i,
                                     None, None, faccion))
    filas_materiales.extend((2002, "mision", None, None, 7300 + i, None, None)
                            for i in range(1, 5))
    filas_materiales.extend((2003, "objeto", None, None, None, 8100 + i, None)
                            for i in range(1, 7))
    cur.executemany("INSERT INTO v_objeto_fuente VALUES (?,?,?,?,?,?,?)", filas_materiales)
    cur.executemany("INSERT INTO v_vendedor_objeto VALUES (?, ?, ?)",
                    [(7501, 2001, None)])
    cur.executemany("INSERT INTO v_botin VALUES (?, ?, ?)",
                    [(7200 + i, 2001, float(i)) for i in range(1, 8)])
    cur.executemany("INSERT INTO v_nodo_zona VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?)", [
        ("mineral", 9000, "Filón", "Vein", 3000, None, 10, "Zona diez", 5,
         None, None, None, None, "forever"),
        ("mineral", 9000, "Filón", "Vein", 3000, None, 11, "Zona once", 20,
         None, None, None, None, "forever"),
        ("hierba", 9002, "Hierba", "Herb", 3001, None, 11, "Zona once", 4,
         None, None, None, None, "forever"),
        ("mineral", 9001, "Filón raro", "Rare Vein", 3002, None, 11, "Zona once", 1,
         None, None, None, None, "forever"),
    ])
    cur.executemany("INSERT INTO obs_wdc_nodo_botin VALUES (?, ?, ?, ?, ?, ?)",
                    [(9001, 3002, 4, "WowdataCollector", None, None)])
    cur.executemany("INSERT INTO obs_wdc_nodo_zona VALUES (?, ?, ?, ?, ?, ?)",
                    [(9001, 1421, 4, "WowdataCollector", None, None)])
    cur.executemany("INSERT INTO v_pesca_zona_pez VALUES (?, ?, ?, ?, ?, ?, ?)", [
        (zona, "Zona", "Zone", 3001, "Pez", "Fish", "forever")
        for zona in (10, 11)
    ] + [
        (zona, "Zona", "Zone", 3002, "Pez", "Fish", "forever")
        for zona in range(10, 17)
    ])
    cur.executemany("INSERT INTO obs_desuello_objeto VALUES (?, ?, ?, ?, ?, ?)",
                    [(7400 + i, 3002, i, "WowdataCollector", None, None)
                     for i in range(1, 8)])
    cur.executemany("INSERT INTO ext_area_to_uimap VALUES (?, ?, ?)",
                    [(zona, 1420 + zona, 0) for zona in range(12, 17)])

    nuevos_npcs = [(base + i, f"Vendedor {base + i}", "es", f"Vendor {i}")
                   for base in (7100, 7110, 7120) for i in range(1, 8)]
    nuevos_npcs.append((7501, "Vendedor sin precio", "es", "Priceless Vendor"))
    nuevos_npcs.extend((7200 + i, f"Botín {i}", "es", f"Loot {i}") for i in range(1, 8))
    nuevos_npcs.extend((7400 + i, f"Bestia {i}", "es", f"Beast {i}") for i in range(1, 8))
    cur.executemany("INSERT INTO v_npc VALUES (?, ?, ?, ?)", nuevos_npcs)
    cur.executemany("INSERT INTO questie_npc (ID, friendlyToFaction, name) VALUES (?, ?, ?)",
                    [(7100 + i, "A", None) for i in range(1, 8)]
                    + [(7110 + i, "H", None) for i in range(1, 8)]
                    + [(7120 + i, "AH", None) for i in range(1, 8)]
                    + [(7501, "A", None)])
    cur.executemany("INSERT INTO v_mision VALUES (?, ?, ?, ?)",
                    [(7300 + i, f"Misión {i}", "es", 10 + i) for i in range(1, 5)])

    # Talentos: tres ramas ordenadas por TalentTab, una clase sin pestañas y un nodo sin clase.
    cur.executemany("INSERT INTO TalentTab (ID, Name_lang, Name_lang_esES, ClassMask, "
                    "OrderIndex) VALUES (?, ?, ?, ?, ?)",
                    [(81, "Arcane", "Arcano", 128, 0), (82, "Fire", "Fuego", 128, 1),
                     (83, "Frost", "Escarcha", 128, 2)])
    cur.executemany(
        "INSERT INTO v_talentos_forever (NodeID, TreeID, SpellID, class_id, rama_es, rama_en, "
        "puntos_requeridos, talento_previo_node_id, max_rank, cambio, nombre_es, nombre_en) "
        "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)", [
            (2001, 1112, 501, 8, "Escarcha", "Frost", 0, None, 5, "new",
             "Escarcha menor", "Minor Frost"),
            (2002, 1112, 502, 8, "Fuego", "Fire", 5, 2001, 3, "changed",
             "Bola de fuego mejorada", "Improved Fireball"),
            (2003, 1112, 503, 8, "Arcano", "Arcane", 0, None, 1, None,
             "Arcano menor", "Minor Arcane"),
            (2004, 1112, 504, 8, "Escarcha", "Frost", 10, 2001, 2, "changed",
             "Escarcha profunda", "Deep Frost"),
            (2005, 1112, 505, 8, "Fuego", "Fire", 0, None, 5, "new",
             "Bola de fuego", "Fireball"),
            (2006, 1112, 506, None, "Fuego", "Fire", 0, None, 1, None, None, None),
            (2010, 1117, 507, 1, "Furia", "Fury", 5, None, 3, None, "Furia", "Fury"),
            (2011, 1117, 508, 1, "Armas", "Arms", 0, None, 2, None, "Armas", "Arms"),
        ])
    cur.executemany("INSERT INTO legado_ventaja VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)", [
        (1187, "profesiones", 3001, 601, "Estudio", "Study", 2, 3, None, 0, 16, 1,
         3300, 1750, "db2"),
        (1187, "profesiones", 3002, 602, "Regateo", "Bartering", 1, 3, 3001, 5, 16, 1,
         3300, 850, "db2"),
        (1188, "aventura", 3003, 603, "Alerta", "High Alert", 2, 1, None, 5, 16, 1,
         2400, 2650, "db2"),
        (1189, "ingenio", 3004, 604, "Ahorro", "Resourcefulness", 5, 1, None, 0, 16, 1,
         2400, 3550, "db2"),
        (1189, "ingenio", None, 605, "Sin nodo", "No node", 1, 1, None, 0, 16, 1,
         2400, 3550, "db2"),
    ])
    cur.executemany("INSERT INTO GlobalStrings (ID, BaseTag, TagText_lang, TagText_lang_esES) "
                    "VALUES (?, ?, ?, ?)", [
                        (57443, "LEGACY_TREE_PROFESSIONS", "Professions", "Profesiones"),
                        (57444, "LEGACY_TREE_ADVENTURE", "Adventure", "Aventura"),
                        (57445, "LEGACY_TREE_PROGRESSION", "Resourcefulness", "Ingenio"),
                        (57446, "UNIT_NAMEPLATES_TUTORIAL_TOOLTIP", "About Nameplates",
                         "Sobre las placas"),
                    ])
    con.commit()
    con.close()


def generar(base, salida, *extra):
    return subprocess.run(
        [sys.executable, str(GENERADOR), "--db", str(base),
         "--salida", str(salida), *extra],
        cwd=RAIZ, capture_output=True, text=True)


_RUNTIME = LuaRuntime(unpack_returned_tuples=True)
_RUNTIME.execute("""
function cargar_datos(codigo)
  local funcion, error = loadstring(codigo)
  if not funcion then return nil, error end
  setfenv(funcion, {})
  local NS = {}
  funcion('AllRounder', { Learn = NS })
  return NS, nil
end
""")


def a_python(valor):
    try:
        elementos = valor.items()
    except AttributeError:
        return valor
    return {a_python(clave): a_python(dato) for clave, dato in elementos}


def leer(salida, nombre):
    codigo = (salida / "Learn" / "Data" / nombre).read_text(encoding="utf-8")
    resultado, error = _RUNTIME.eval("cargar_datos")(codigo)
    assert error is None, f"{nombre}: {error}"
    return a_python(resultado["Data"])


def lista(tabla):
    enteros = [clave for clave in tabla if isinstance(clave, int)]
    if not enteros:
        return []
    return [tabla.get(indice) for indice in range(1, max(enteros) + 1)]


def comprobar_datos(salida):
    for nombre in ("Npcs", "Quests", "Objects",
                   "ItemSources", "ClassSpells", "OtherSpells", "Collect", "Talents",
                   "Events", "Meta"):
        ruta = salida / "Learn" / "Data" / f"{nombre}.lua"
        assert ruta.is_file(), f"falta {ruta.name}"
        texto = ruta.read_text(encoding="utf-8")
        assert "\r" not in texto, f"{ruta.name} no usa LF"
        lineas = texto.splitlines()
        assert lineas[0] == "-- Generado por tools/generar_aprender.py; no editar.", ruta.name
        assert lineas[1:3] == ["local _, AR = ...", "local NS = AR.Learn"], ruta.name
        assert lineas[3] == "NS.Data = NS.Data or {}", ruta.name

    items = leer(salida, "ItemSources.lua")["itemSources"]
    assert set(items) == {16000, 1700, 1706, 1708}, "solo grimorios, monturas y mascotas"
    assert lista(items[16000]["v"]) == [4000, 250, 4050, 0]
    assert "src" not in items[16000]
    # Monturas y mascotas: vendedores y botines de v_companero en itemSources.
    assert lista(items[1700]["v"]) == [4600, 1000]
    assert lista(items[1700]["q"]) == [7400]
    assert lista(items[1706]["d"]) == [4601, -1] and items[1706]["dn"] == 1
    assert lista(items[1708]["v"]) == [4600, 500]
    for item in (1701, 1702, 1705, 1710):
        assert item not in items

    clases = leer(salida, "ClassSpells.lua")
    hechizos_clase = clases["classSpells"]
    assert set(hechizos_clase) == {1, 8}
    # Orden por (nivel, hechizo): 200 (DB2 4), 201 (manual 5), 203 (manual 8) y los portales.
    assert lista(hechizos_clase[8]) == [200, 4, 100, 201, 5, 200, 203, 8, 0,
                                        3561, 20, 2000, 3562, 40, 15000]
    assert lista(hechizos_clase[1]) == [300, 2, 250]
    assert 202 not in hechizos_clase[8] and 204 not in hechizos_clase
    instructores_clase = clases["classTrainers"]
    assert lista(instructores_clase[8]) == [3004, 3005, 3007, 9100]
    assert lista(instructores_clase[1]) == [3010]
    assert 2 not in instructores_clase

    otros = leer(salida, "OtherSpells.lua")["otherSpells"]
    assert set(otros) == {"weapon", "riding", "quest", "portal", "hunterPet", "warlockPet"}
    armas = otros["weapon"]
    assert lista(armas[196]) == [0, 0, 0]
    assert armas[196]["c"] == 1
    assert lista(armas[196]["t"]) == [2704]
    assert lista(armas[197]) == [0, 0, 0]
    assert "c" not in armas[197]
    monturas = otros["riding"]
    assert lista(monturas[33388])[:2] == [0, 1052631]
    assert lista(monturas[33388]["t"]) == [4732, 4753]
    assert lista(monturas[33391])[:2] == [0, 10526315]
    assert lista(monturas[828])[:2] == [1, 200000]
    misiones_hechizo = otros["quest"]
    assert lista(misiones_hechizo[400]) == [20, 0, 8]
    assert lista(misiones_hechizo[400]["t"]) == [3004]
    assert lista(misiones_hechizo[401]) == [12, 0, 8]
    assert "r" not in misiones_hechizo[401]
    assert lista(misiones_hechizo[401]["t"]) == [3005]
    assert 999 not in misiones_hechizo
    portales = otros["portal"]
    assert lista(portales[3561]) == [20, 2000, 8]
    assert lista(portales[3561]["t"]) == [9100]
    assert lista(portales[3562]) == [40, 15000, 8]
    mascota = otros["hunterPet"]
    assert lista(mascota[500]) == [5, 0, 0]
    assert lista(mascota[500]["t"]) == [3001, 3002]
    assert lista(mascota[500]["b"]) == [9002, 9001]
    assert lista(mascota[501]) == [20, 440, 0]
    assert "b" not in mascota[501]
    assert 502 not in mascota and 503 not in mascota
    brujo = otros["warlockPet"]
    assert lista(brujo[600]) == [20, 250, 0]
    assert brujo[600]["item"] == 16000 and "t" not in brujo[600]

    collect = leer(salida, "Collect.lua")["collect"]
    assert set(collect) == {700, 701, 704, 705}
    assert lista(collect[700]) == [1, 1700, 40, 75]
    assert lista(collect[700]["q"]) == [7400]
    assert lista(collect[701]) == [1, 1702, 20, 75] and "q" not in collect[701]
    assert lista(collect[704]) == [2, 1706, 1, 0]
    # Con dos objetos válidos se queda el que tiene vendedor, no el de menor ID.
    assert lista(collect[705]) == [2, 1708, 10, 0]
    for spell in (703, 706):
        assert spell not in collect

    talentos = leer(salida, "Talents.lua")
    arboles = talentos["talentTrees"]
    # Ramas ordenadas por TalentTab, no por nombre; sin pestañas, por nombre.
    assert lista(arboles[8]) == ["Arcano", "Arcane", "Fuego", "Fire", "Escarcha", "Frost"]
    assert lista(arboles[1]) == ["Armas", "Arms", "Furia", "Fury"]
    filas_clase = lista(talentos["talents"][8])
    assert [fila["node"] for fila in filas_clase] == [2003, 2005, 2002, 2001, 2004]
    assert [fila["tree"] for fila in filas_clase] == [1, 2, 2, 3, 3]
    assert filas_clase[0]["max"] == 1 and "prev" not in filas_clase[0]
    assert filas_clase[1]["ch"] == "new" and filas_clase[1]["es"] == "Bola de fuego"
    assert filas_clase[2]["ch"] == "changed" and filas_clase[2]["prev"] == 2001
    assert filas_clase[4]["req"] == 10
    assert [fila["node"] for fila in lista(talentos["talents"][1])] == [2011, 2010]
    assert 2006 not in [fila["node"] for fila in lista(talentos["talents"][8])] + \
        [fila["node"] for fila in lista(talentos["talents"][1])]
    assert lista(talentos["legacyTrees"]) == [
        "Profesiones", "Professions", "Aventura", "Adventure", "Ingenio", "Resourcefulness"]
    legado = lista(talentos["legacy"])
    assert [fila["node"] for fila in legado] == [3001, 3002, 3003, 3004]
    assert legado[0]["cost"] == 3 and legado[0]["max"] == 2
    assert legado[1]["prev"] == 3001 and legado[1]["req"] == 5
    assert legado[2]["tree"] == 2 and legado[3]["tree"] == 3

    npcs = leer(salida, "Npcs.lua")["npcs"]
    assert lista(npcs[4000]) == ["Vendedor Alianza", "Alliance Vendor", "A", 1499, 30.0, 40.1]
    assert 6003 not in npcs
    assert lista(npcs[3002])[:3] == ["Trainer Two", "Trainer Two", "H"]
    assert lista(npcs[3004]) == ["Instructor de clase", "Class Trainer", None, 1499, 55.0, 66.0]
    assert 3005 in npcs and 3007 in npcs
    assert 3006 not in npcs
    assert lista(npcs[2704]) == ["Hanashi", "Hanashi", None, 1499, 50.0, 50.0]
    assert lista(npcs[9100]) == ["Instructor de portales", "Portal Trainer", None,
                                 1499, 60.0, 60.0]
    assert lista(npcs[9002])[:2] == ["Bestia dos", "Beast Two"]
    assert 7106 not in npcs and 7126 not in npcs
    assert lista(npcs[4600])[:2] == ["Vendedor de monturas", "Mount Vendor"]
    assert lista(npcs[4601])[:2] == ["Bestia de mascota", "Pet Beast"]

    misiones = leer(salida, "Quests.lua")["quests"]
    assert 7100 not in misiones
    assert lista(misiones[7400]) == ["Misión de la montura", "Mount Quest", 40]

    objetos = leer(salida, "Objects.lua")["objects"]

    eventos = leer(salida, "Events.lua")
    assert lista(eventos["events"][141]) == [
        "El festín del Festival de Invierno", "Feast of Winter Veil"]
    assert eventos["eventNpcLevels"] == {4000: 12, 3001: 8}

    assert eventos["eventNpcs"] == {4000: 141, 3001: 141}, "solo los PNJ que se publican"

    meta = leer(salida, "Meta.lua")["meta"]
    assert meta["hechizos"] == 6
    assert meta["talentos"] == 7 and meta["legado"] == 4
    assert re.fullmatch(r"\d{4}-\d{2}-\d{2}", meta["generado"])
    assert re.fullmatch(r"\d{4}-\d{2}-\d{2}", meta["base"])

    cobertura = (salida / "docs" / "COBERTURA_APRENDER.md").read_text(encoding="utf-8")
    assert "Pares (clase, hechizo) conservados: 6." in cobertura
    assert "| 8 | 5 | 4 |" in cobertura and "| 1 | 1 | 1 |" in cobertura
    assert "8/200: Bola de fuego (DB2 4, manual 6)" in cobertura
    assert "1/300: Embestir (DB2 2, manual 1)" in cobertura
    assert "- Hechizos en total: 12." in cobertura
    assert "Grimorios de brujo con objeto conocido: 1 de 1." in cobertura
    assert "Habilidades de mascota con bestia que las enseña: 1 de 2." in cobertura
    assert "Monturas: 2 (con origen conocido 1, sin origen 1)." in cobertura
    assert "Mascotas: 2 (con origen conocido 2, sin origen 0)." in cobertura
    assert "Filas descartadas por no tener hechizo: 2." in cobertura
    assert "Filas descartadas por objeto obsoleto o de prueba: 3." in cobertura
    assert "1710: Silbato antiguo" in cobertura
    assert "- Talentos de Forever: 7 en 5 ramas." in cobertura
    assert "- Con talento previo: 2." in cobertura
    assert "- Marcados como nuevos: 2." in cobertura
    assert "- Marcados como cambiados: 2." in cobertura
    assert "- Ventajas de Legado: 4 en 3 árboles (sin nombre 0)." in cobertura
    assert "- Nodos descartados por no tener id: 2." in cobertura
    assert "| 8 | 5 |" in cobertura and "| 1 | 2 |" in cobertura
    assert "| weapon | 2 | 0 | 0 | 2 |" in cobertura
    assert "| riding | 3 | 0 | 1 | 2 |" in cobertura
    assert "| quest | 2 | 0 | 1 | 0 |" in cobertura
    assert "| portal | 2 | 0 | 0 | 0 |" in cobertura
    assert "| hunterPet | 2 | 0 | 1 | 0 |" in cobertura
    assert "| warlockPet | 1 | 1 | 0 | 0 |" in cobertura
    assert "202: Runa de escarcha" in cobertura
    assert "204: Runa de guerra" in cobertura


def main():
    with tempfile.TemporaryDirectory() as temporal:
        carpeta = Path(temporal)
        base = carpeta / "base.sqlite"
        crear_base(base)

        salida_a = carpeta / "salida a"
        salida_b = carpeta / "salida b"
        resultado = generar(base, salida_a)
        assert resultado.returncode == 0, resultado.stdout + resultado.stderr
        assert generar(base, salida_b).returncode == 0
        comprobar_datos(salida_a)

        for nombre in ("Npcs", "Quests", "Objects",
                       "ItemSources", "ClassSpells", "OtherSpells", "Collect", "Talents",
                       "Events", "Meta"):
            a = (salida_a / "Learn" / "Data" / f"{nombre}.lua").read_bytes()
            b = (salida_b / "Learn" / "Data" / f"{nombre}.lua").read_bytes()
            assert a == b, f"{nombre}.lua cambia entre dos generaciones"
        assert (salida_a / "docs" / "COBERTURA_APRENDER.md").read_bytes() == \
            (salida_b / "docs" / "COBERTURA_APRENDER.md").read_bytes()

        antes = (salida_a / "Learn" / "Data" / "ClassSpells.lua").read_bytes()
        resultado = generar(base, salida_a, "--check")
        assert resultado.returncode == 0, resultado.stdout + resultado.stderr
        assert (salida_a / "Learn" / "Data" / "ClassSpells.lua").read_bytes() == antes

        # La línea `generado` de Meta.lua no cuenta como cambio.
        meta_ruta = salida_a / "Learn" / "Data" / "Meta.lua"
        texto_meta = meta_ruta.read_text(encoding="utf-8")
        meta_ruta.write_text(re.sub(r'generado = "[^"]*"', 'generado = "2000-01-01"', texto_meta),
                             encoding="utf-8", newline="\n")
        resultado = generar(base, salida_a, "--check")
        assert resultado.returncode == 0, resultado.stdout + resultado.stderr

        con = sqlite3.connect(base)
        con.execute("DELETE FROM v_companero")
        con.commit()
        con.close()
        resultado = generar(base, salida_a, "--check")
        assert resultado.returncode == 1, resultado.stdout + resultado.stderr

        total = sum(ruta.stat().st_size for ruta in (salida_a / "Data").glob("*.lua"))
        assert total < 2 * 1024 * 1024, f"Data ocupa {total} bytes"

    print("generar_aprender: correcto")


if __name__ == "__main__":
    main()
