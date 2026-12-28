#!/usr/bin/env python3
"""Genera Data/Generated/*.lua desde wowdata (solo lectura) y la entrega de tools/fuentes/entrega.

El esquema y las reglas están en docs/DATOS.md: cada campo se lee de fuentes
publicables y lo observado en el juego tiene prioridad.
"""
from __future__ import annotations

import argparse
import json
import re
import unicodedata
import sqlite3
from collections import defaultdict
from datetime import date
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
WOWDATA = Path(__file__).resolve().parents[3] / "wowdata"
ENTREGA = ROOT / "tools" / "fuentes" / "entrega"
# Consejos por jefe escritos para AllRounder (resumidos de las guías del corpus): {npc: {es, en, wing?}}.
ESTRATEGIAS = ROOT / "tools" / "fuentes" / "estrategias_jefes.json"
# Quién enseña cada rango de profesión, y libros y misiones de rango: hechos (ids) de las guías de Forever del corpus.
# Nombres de la guía de misiones de mazmorra de Wowhead que no coinciden con los del juego (normalizados).
ALIAS_MAZMORRA_WH = {"stockades": "stormwindstockade", "templeofatalhakkar": "sunkentemple", "diremauleast": "diremaul",
                     "diremaulnorth": "diremaul", "diremaulwestcapitalgardens": "diremaul",
                     "upperblackrockspire": "blackrockspire", "hallofthanes": "hallofthanes"}
MAX_BOTIN_JEFE = 30
# Jefes que comparten encuentro con otro y los datos no listan: mapa -> [(jefe, delante de quién sale)].
JEFES_COMPARTIDOS = {189: [(3976, 3977)]}
# Diario de jefes redactado para AllRounder a partir de las guías del corpus: táctica, habilidades (ids de
# hechizo de la guía) y enemigos a vigilar, en palabras propias.
DIARIO_JEFES = ROOT / "tools" / "fuentes" / "diario_jefes.json"
# Qué hay que hacer en cada misión de mazmorra, redactado para AllRounder a partir de las guías del corpus.
NOVEDADES_REVISADAS = ROOT / "tools" / "fuentes" / "novedades_revisadas.json"
MISIONES_MAZMORRA = ROOT / "tools" / "fuentes" / "misiones_mazmorra.json"
NIVELES_MAZMORRA = (("dificil", "hard"), ("medio", "medium"), ("a_nivel", "at"), ("facil", "easy"))
# En orden de prioridad. Sin "forever" ni "externa": las tablas man_* y ext_* de wowdata no tienen
# procedencia documentada. "questie" (GPL-3.0) entra con la licencia GPL del addon.
FUENTES_PUBLICABLES = ("db2", "juego", "questie", "wowhead", "deducido")
# Respaldo para huecos que las anteriores no cubren (decisión del usuario, 22-12-2026): el origen `forever`
# solo entra donde una tabla lo pide expresamente, nunca por la vía general de `publicable`.
FUENTES_RESPALDO = ("forever",)
TOPE_HUECOS = 1500
ORDEN_HUECOS = ("mision_dador", "npc_pos", "libro_pos", "zona_mapa")
CAIDA_MAXIMA = 0.20
BLOQUE = 500
MAX_POS = 5
FACCIONES = {"Alianza": "Alliance", "Horda": "Horde"}
# Zonas de Questie que no están en AreaTable -> map_id de su instancia (1585: Profundidades de Roca Negra).
ZONAS_QUESTIE_MAZMORRA = {1585: 230}
MAX_FUENTES = 5
MIN_HUECOS_BOLSA = 8
MAX_ARMAS = 4
GUIA_BOLSAS = "wowhead/bags-storage-bank"
SECCION_BOLSAS = "All Obtainable Standard Bags in WoW Forever"
# Subclase de arma (Item.SubclassID) -> línea de habilidad que hay que poder aprender para usarla.
PERICIA_ARMA = {0: 44, 1: 172, 2: 45, 3: 46, 4: 54, 5: 160, 6: 229, 7: 43, 8: 55, 10: 136, 13: 473, 15: 173,
                16: 176, 18: 226, 19: 228}
# Misión de entrega de un libro cuyo título no coincide con el del libro: Wowhead escribe «Luddite» y el juego «Ludite».
MISION_LIBRO = {215824: 79953}
TABLAS_LISTA = ("classSpells", "trainers", "services")
# quests no: los proveedores de hitos y misiones la recorren entera en cada refresco de experiencia.
TABLAS_PEREZOSAS = frozenset(("npcs", "objectives", "spots", "bossLoot", "classGuides", "classSpells", "bossTips"))
CLASES_GUIDA = ("DRUID", "HUNTER", "MAGE", "PALADIN", "PRIEST", "ROGUE", "SHAMAN", "WARLOCK", "WARRIOR")
# Guías escritas a mano: mandan sobre lo extraído de wowdata. «build» es un fragmento del título de la
# build de la que salen los talentos.
GUIAS_CURADAS = {
    ("PRIEST", "discipline"): {
        "name": {"es": "Disciplina (subida)", "en": "Discipline (leveling)"},
        "context": "subida",
        "stats": ["healing_power", "mana_regen", "intellect", "spirit", "crit"],
        "statsContext": "curacion",
        "build": "Leveling as Discipline",
        "rotation": [
            {"role": "dps", "target": "uno", "phase": "prioridad", "hasta": 40, "steps": [
                {"id": 17, "note": "antes_pull"},
                {"id": 402174},
                {"id": 589},
                {"id": 5019, "note": "remate"},
                {"id": 139, "note": "si_te_pegan"},
            ]},
            {"role": "dps", "target": "uno", "phase": "prioridad", "desde": 41, "steps": [
                {"id": 17, "note": "antes_pull"},
                {"id": 14914},
                {"id": 402174},
                {"id": 585},
                {"id": 8092},
                {"id": 589},
                {"id": 5019, "note": "remate"},
                {"id": 139, "note": "si_te_pegan"},
            ]},
            {"role": "curacion", "target": "uno", "phase": "prioridad", "steps": [
                {"id": 17, "note": "tanque"},
                {"id": 139},
                {"id": 402174, "note": "en_cd"},
                {"id": 2060, "alt": [2054, 2050], "note": "principal"},
                {"id": 2061, "note": "emergencia"},
            ]},
            {"role": "curacion", "target": "varios", "phase": "prioridad", "steps": [
                {"id": 139, "note": "tanque"},
                {"id": 402174, "note": "en_cd"},
                {"id": 596, "note": "grupo_bajo"},
                {"id": 2060, "alt": [2054, 2050], "note": "volver"},
            ]},
        ],
        "train": {
            "must": [2050, 2054, 2060, 2061, 139, 17, 596, 1243, 588, 586, 527, 528, 552, 14752, 6346],
            "optional": [2006, 8122, 453, 9484],
            "solo": [585, 589, 8092, 14914],
        },
        "tips": [
            {"lvl": 1,
             "text": {"es": "Remata con la varita: no gasta maná ni corta la regeneración.",
                      "en": "Finish mobs with your wand: it costs no mana and does not stop regeneration."}},
            {"lvl": 1,
             "text": {"es": "Regla de los cinco segundos: el Espíritu solo regenera maná tras 5 s sin lanzar.",
                      "en": "Five-second rule: Spirit only restores mana after 5 seconds without casting."}},
            {"lvl": 5,
             "text": {"es": "Haz «The Great Outdoors»: siéntate junto a la hoguera para desbloquear los campamentos.",
                      "en": "Do «The Great Outdoors»: sit at the campfire to unlock camping."}},
            {"lvl": 6, "spell": 17,
             "text": {"es": "Escudo antes de atacar: los golpes no retrasan tus lanzamientos y aguantas mucho más.",
                      "en": "Shield before you attack: hits will not push back your casts and you last much longer."}},
            {"lvl": 8, "spell": 139,
             "text": {"es": "En mazmorra, Renovar al tanque justo antes del pull.",
                      "en": "In dungeons, put Renew on the tank right before the pull."}},
            {"lvl": 8, "spell": 586,
             "text": {"es": "Si un enemigo va a por ti en grupo, Desvanecer y deja que el tanque lo recupere.",
                      "en": "If a mob comes for you in a group, use Fade and let the tank take it back."}},
            {"lvl": 10,
             "text": {"es": "Primeros talentos: Especialización con varita. Es tu daño principal hasta el nivel 40.",
                      "en": "First talents: Wand Specialization. It is your main damage until level 40."}},
            {"lvl": 10,
             "text": {"es": "Haz la misión de tu hechizo racial de sacerdote (niveles 10 y 20).",
                      "en": "Do the quest for your Priest racial spell (levels 10 and 20)."}},
            {"lvl": 13,
             "text": {"es": "En mazmorra, colócate a 30-40 m del tanque y no cures fuerte en el primer segundo del pull.",
                      "en": "In dungeons, stand 30-40 yards from the tank and do not heal hard in the first second of a pull."}},
            {"lvl": 14, "spell": 528,
             "text": {"es": "Quita enfermedades con Curar enfermedad; desde el 32, Suprimir enfermedad.",
                      "en": "Remove diseases with Cure Disease; from 32, Abolish Disease."}},
            {"lvl": 18, "spell": 527,
             "text": {"es": "Los perjuicios mágicos no se van solos: disipa sobre todo silencios y miedos en el tanque.",
                      "en": "Magic debuffs do not fall off on their own: dispel silences and fears on the tank first."}},
            {"lvl": 20, "spell": 2061,
             "text": {"es": "Destello curativo solo en emergencias: cura rápido pero sale caro.",
                      "en": "Flash Heal is for emergencies: fast but expensive."}},
            {"lvl": 23,
             "text": {"es": "Con Meditación regeneras maná también mientras lanzas: paras menos a beber.",
                      "en": "With Meditation you regain mana while casting too: less time drinking."}},
            {"lvl": 30, "spell": 402174,
             "text": {"es": "Penitencia hace daño o cura según el objetivo: es tu cura rápida principal y abre los combates.",
                      "en": "Penance damages or heals depending on the target: your main quick heal and your opener."}},
            {"lvl": 35,
             "text": {"es": "Un rango conserva todo su bonus 17 niveles; luego pierde un 5% por nivel (mínimo 10%).",
                      "en": "A rank keeps its full bonus for 17 levels; after that it loses 5% per level (10% floor)."}},
            {"lvl": 41,
             "text": {"es": "A partir de aquí ya compensa lanzar (Fuego Sagrado, Penitencia y Punición) en vez de vivir de la varita.",
                      "en": "From here casting (Holy Fire, Penance and Smite) beats living off your wand."}},
            {"lvl": 41,
             "text": {"es": "Si ya casi solo haces mazmorras, puedes pasarte a Sagrado desde ahora: con los talentos reiniciados llegas a Rezo de alivio.",
                      "en": "If you mostly run dungeons, you can switch to Holy from now: after a talent reset you reach Prayer of Mending."}},
            {"lvl": 60,
             "text": {"es": "Al 60 reinicia talentos a Sagrado y pulsa Cambiar en esta pestaña para seguir su guía.",
                      "en": "At 60 reset your talents into Holy and press Change on this tab to follow its guide."}},
        ],
    },
    ("PRIEST", "holy"): {
        "context": "subida",
        "stats": ["healing_power", "mana_regen", "spirit", "intellect", "crit"],
        "statsContext": "curacion",
        "build": "PvE Raid Build",
        "rotation": [
            {"role": "dps", "target": "uno", "phase": "prioridad", "steps": [
                {"id": 17, "note": "antes_pull"},
                {"id": 14914, "alt": [8092]},
                {"id": 589},
                {"id": 8092},
                {"id": 585},
                {"id": 5019, "note": "remate"},
                {"id": 139, "note": "si_te_pegan"},
            ]},
            {"role": "curacion", "target": "uno", "phase": "prioridad", "steps": [
                {"id": 139, "note": "antes_pull"},
                {"id": 1240827, "note": "en_cd"},
                {"id": 2060, "alt": [2054, 2050], "note": "principal"},
                {"id": 2061, "note": "emergencia"},
                {"id": 1240774, "note": "ambos_heridos"},
                {"id": 17, "note": "golpe_fuerte"},
            ]},
            {"role": "curacion", "target": "varios", "phase": "prioridad", "steps": [
                {"id": 139, "note": "tanque"},
                {"id": 1240827, "note": "en_cd"},
                {"id": 596, "note": "grupo_bajo"},
                {"id": 15237, "note": "pegados"},
                {"id": 2060, "alt": [2054, 2050], "note": "volver"},
            ]},
        ],
        "train": {
            "must": [2050, 2054, 2060, 2061, 139, 17, 596, 1240774, 1243, 588, 527, 528, 552, 6346, 586, 14752],
            "optional": [2006, 2944, 605, 1309636, 1706, 8129, 453, 2096],
            "solo": [585, 589, 8092, 14914],
        },
        "tips": [
            {"lvl": 1,
             "text": {"es": "Remata con la varita: no gasta maná ni corta la regeneración.",
                      "en": "Finish mobs with your wand: it costs no mana and does not stop regeneration."}},
            {"lvl": 1,
             "text": {"es": "Regla de los cinco segundos: el Espíritu solo regenera maná tras 5 s sin lanzar.",
                      "en": "Five-second rule: Spirit only restores mana after 5 seconds without casting."}},
            {"lvl": 5,
             "text": {"es": "Haz «The Great Outdoors»: siéntate junto a la hoguera para desbloquear los campamentos.",
                      "en": "Do «The Great Outdoors»: sit at the campfire to unlock camping."}},
            {"lvl": 6, "spell": 17,
             "text": {"es": "Escudo antes de tirar: evita que los golpes retrasen tus lanzamientos. Ya no impide al tanque generar ira.",
                      "en": "Shield before you pull: hits will not push back your casts. It no longer stops tanks from building rage."}},
            {"lvl": 8, "spell": 139,
             "text": {"es": "En mazmorra, Renovar al tanque justo antes del pull.",
                      "en": "In dungeons, put Renew on the tank right before the pull."}},
            {"lvl": 8, "spell": 586,
             "text": {"es": "Si un enemigo va a por ti, Desvanecer (10 s) y deja que el tanque lo recupere.",
                      "en": "If a mob comes for you, use Fade (10 s) and let the tank take it back."}},
            {"lvl": 10,
             "text": {"es": "Haz la misión de tu hechizo racial de sacerdote (niveles 10 y 20).",
                      "en": "Do the quest for your Priest racial spell (levels 10 and 20)."}},
            {"lvl": 10,
             "text": {"es": "Subir en solitario como Sagrado es lento: hasta el 60 usa la rama Disciplina (subida) y vuelve aquí al reiniciar talentos.",
                      "en": "Soloing as Holy is slow: use the Discipline (leveling) branch until 60 and come back after resetting talents."}},
            {"lvl": 13,
             "text": {"es": "No cures fuerte en el primer segundo del pull: tus curas dan amenaza contra todos los enemigos.",
                      "en": "Do not heal hard in the first second of a pull: your heals cause threat on every enemy."}},
            {"lvl": 13,
             "text": {"es": "Colócate a 30-40 m del tanque, lejos de los enemigos y con línea de visión.",
                      "en": "Stand 30-40 yards from the tank, away from the mobs and in line of sight."}},
            {"lvl": 14, "spell": 528,
             "text": {"es": "Quita enfermedades con Curar enfermedad; desde el 32, Suprimir enfermedad.",
                      "en": "Remove diseases with Cure Disease; from 32, Abolish Disease."}},
            {"lvl": 18, "spell": 527,
             "text": {"es": "Los perjuicios mágicos no se van solos: disipa sobre todo silencios y miedos en el tanque.",
                      "en": "Magic debuffs do not fall off on their own: dispel silences and fears on the tank first."}},
            {"lvl": 20, "spell": 2061,
             "text": {"es": "Destello curativo solo en emergencias: cura rápido pero sale caro.",
                      "en": "Flash Heal is for emergencies: fast but expensive."}},
            {"lvl": 20, "spell": 6346,
             "text": {"es": "Custodia de miedo al tanque antes de un jefe que tema.",
                      "en": "Put Fear Ward on the tank before a boss that fears."}},
            {"lvl": 25, "spell": 1240774,
             "text": {"es": "Sanación conjunta cuando tú y el tanque estáis heridos: una cura para los dos.",
                      "en": "Binding Heal when you and the tank are both hurt: one cast heals both."}},
            {"lvl": 30, "spell": 596,
             "text": {"es": "Rezo de curación se lanza sobre alguien del grupo y alcanza a quien esté a 40 m de él. Solo si tres o más están bajos.",
                      "en": "Prayer of Healing targets a party member and reaches anyone within 40 yards of them. Only when three or more are low."}},
            {"lvl": 30, "spell": 14752,
             "text": {"es": "Con Espíritu divino, el Estandarte de facción del campamento ya no te suma.",
                      "en": "With Divine Spirit, the camp Faction Banner no longer adds anything for you."}},
            {"lvl": 30,
             "text": {"es": "Si mueres, Espíritu de redención te da 15 s de curas gratis: úsalas en el tanque.",
                      "en": "If you die, Spirit of Redemption gives you 15 seconds of free heals: use them on the tank."}},
            {"lvl": 35,
             "text": {"es": "Un rango conserva todo su bonus 17 niveles; luego pierde un 5% por nivel (mínimo 10%).",
                      "en": "A rank keeps its full bonus for 17 levels; after that it loses 5% per level (10% floor)."}},
            {"lvl": 36,
             "text": {"es": "Alterna curas: Letanía de la Luz devuelve el 20% del coste si la anterior fue distinta.",
                      "en": "Alternate heals: Litany of Light refunds 20% of the cost when the previous heal was different."}},
            {"lvl": 40, "spell": 724,
             "text": {"es": "Pozo de Luz antes de un jefe largo: el grupo lo pulsa para curarse.",
                      "en": "Drop Lightwell before a long boss: the group clicks it to heal."}},
            {"lvl": 41, "spell": 1240827,
             "text": {"es": "Rezo de alivio al tanque cada vez que esté listo; salta solo entre heridos.",
                      "en": "Prayer of Mending on the tank whenever it is ready; it jumps between the wounded."}},
            {"lvl": 55, "spell": 14751,
             "text": {"es": "Enfoque interno en cada reutilización, con Curación superior o Rezo de curación en el pico de daño.",
                      "en": "Use Inner Focus on cooldown, with Greater Heal or Prayer of Healing during heavy damage."}},
            {"lvl": 60,
             "text": {"es": "A nivel 60, plantéate la build de banda o la de mazmorras (con Penitencia).",
                      "en": "At 60, consider the raid build or the dungeon build (with Penance)."}},
        ],
    },
}
MIN_MUERTES = 5
SERVICIOS = {"vuelo": "flight", "posadero": "inn", "banco": "bank", "subasta": "auction", "establo": "stable",
             "reparar": "repair", "armas": "weapons", "espiritu": "spirit"}
PROFESIONES = {"Alchem": 171, "Blacksmith": 164, "Enchant": 333, "Engineer": 202, "Herbalism": 182,
               "Leatherwork": 165, "Mining": 186, "Skinning": 393, "Tailor": 197, "Shadoweave": 197,
               "Cooking": 185, "First Aid": 129, "Fishing": 356}
CLASES_EN = ("Warrior", "Paladin", "Hunter", "Rogue", "Priest", "Shaman", "Mage", "Warlock", "Druid")
OTROS_INSTRUCTORES = {"Pet Trainer": "PET", "Portal Trainer": "PORTAL", "Weapon Master": "WEAPON", "Riding": "RIDING"}
GUIA_CAMPAMENTO = "Best Leveling Camping Buffs"
# Tablas «Mandatory/Must-Have Abilities to Train» y «Optional Abilities to Train» de las guías de subida de Wowhead.
GUIA_ENTRENAR = {"Mandatory": "must", "Must-Have": "must", "Optional": "optional"}
# Consumibles (ClassID 0) de las guías de Wowhead por subclase; las vendas son de todos y no se publican.
CONSUMIBLE_SUBCLASE = {0: "other", 1: "potion", 2: "elixir", 3: "flask", 4: "scroll", 5: "food", 6: "kit", 8: "other"}
# Mejora de nivel 1 de cada profesión del campamento (item, skill, nombre inglés, beneficio {es, en} y
# hechizo de clase con el que no se acumula), según la guía «wowhead/camping-overview-unlock-rewards».
MEJORAS_CAMPAMENTO = (
    (279956, 171, "Mana Well", ("Regeneración de maná", "Mana regeneration"), 19742),
    (279944, 164, "Sharpening Wheel", ("Fuerza", "Strength"), 8075),
    (279976, 333, "Enchanted Lute", ("Armadura, todas las estadísticas y resistencias",
                                     "Armor, all stats and resistances"), 1126),
    (279962, 182, "Incense Candle", ("Intelecto", "Intellect"), 1459),
    (279978, 165, "Camp Tent", ("Experiencia en descanso hasta el 5 % de un nivel",
                                "Rested XP up to 5% of a level"), None),
    (279960, 186, "Lodestone", ("Poder de ataque cuerpo a cuerpo", "Melee attack power"), 19740),
    (279979, 393, "Camp Chair", ("2 % de crítico", "2% critical strike"), 17007),
    (279972, 197, "Faction Banner", ("Espíritu", "Spirit"), None),
    (279968, 129, "First Aid Kit", ("Aguante", "Stamina"), 1243),
    (279967, 356, "Fish Bowl", ("8 % a todas las estadísticas", "8% to all stats"), 20217),
    (279950, 202, "Reagent Bot", ("Vende componentes", "Sells reagents"), None),
)
NOMBRES_CAMPAMENTO = {item: nombre for item, _, nombre, _, _ in MEJORAS_CAMPAMENTO}
# Profesión (nombre inglés) -> mejora del campamento que desbloquea.
PROFESIONES_CAMPAMENTO = {"Alchemy": 279956, "Blacksmithing": 279944, "Enchanting": 279976,
                          "Herbalism": 279962, "Leatherworking": 279978, "Mining": 279960,
                          "Skinning": 279979, "Tailoring": 279972, "First Aid": 279968,
                          "Fishing": 279967, "Engineering": 279950}
# Mejoras de nivel 2/3 de las guías: solo Greenhouse cuenta, como Herboristería.
OTRAS_MEJORAS_CAMPAMENTO = {"Greenhouse": 279962}
PATRON_PRIORIDAD_CAMPAMENTO = re.compile(
    r"\btop \d+\b[^.]*\bare\b|\bbest (?:two|three|four|\d+)\b[^.]*\boptions\b[^.]*\bare\b", re.IGNORECASE)


# ---------------------------------------------------------------- Lua

def titulo_libro(valor):
    """Título comparable entre libro y misión: sin tildes, artículo inicial, «vol. N» ni signos."""
    texto = unicodedata.normalize("NFKD", str(valor or "")).encode("ascii", "ignore").decode().lower()
    texto = re.sub(r",?\s*vol\.?\s*\d+\s*$", "", texto)
    texto = re.sub(r"^(el|la|los|las|the|a)\s+", "", texto)
    return re.sub(r"[^a-z0-9]", "", texto)


def lua_string(value):
    texto = str(value).replace("\\", "\\\\").replace('"', '\\"')
    return '"' + texto.replace("\r", "").replace("\n", "\\n") + '"'


def lua_key(key):
    return f"[{key}]" if isinstance(key, int) else f"[{lua_string(key)}]"


def lua(value):
    if value is None:
        return "nil"
    if isinstance(value, bool):
        return "true" if value else "false"
    if isinstance(value, int):
        return str(value)
    if isinstance(value, float):
        return repr(round(value, 3))
    if isinstance(value, str):
        return lua_string(value)
    if isinstance(value, list):
        return "{ " + ", ".join(lua(v) for v in value) + " }" if value else "{}"
    if isinstance(value, dict):
        partes = (f"{k} = {lua(v)}" if isinstance(k, str) and re.fullmatch(r"[A-Za-z_]\w*", k)
                  else f"{lua_key(k)} = {lua(v)}" for k, v in value.items())
        return "{ " + ", ".join(partes) + " }"
    raise TypeError(f"Tipo no admitido en Lua: {type(value).__name__}")


def texto_lua(nombre, datos, version):
    perezosa = nombre in TABLAS_PEREZOSAS
    lineas = [
        f"-- Generado por tools/generar_datos.py desde wowdata {version}. No editar a mano.",
        "-- Datos de juego de World of Warcraft (c) Blizzard Entertainment.",
        "local ADDON, AR = ...",
        "AR.Data = AR.Data or {}",
    ]
    if perezosa:
        lineas.append("local t = {}")
    else:
        lineas += [f"AR.Data.{nombre} = {{}}", f"local t = AR.Data.{nombre}"]
    claves = sorted(datos, key=lambda k: (isinstance(k, str), k))
    # Cada bloque va en su propia función: Lua 5.1 limita las constantes por función.
    for inicio in range(0, len(claves), BLOQUE):
        lineas.append("do local function bloque()")
        for clave in claves[inicio:inicio + BLOQUE]:
            valor = lua(datos[clave])
            if perezosa:
                valor = lua_string(valor)
            lineas.append(f"  t{lua_key(clave)} = {valor}")
        lineas.append("end bloque() end")
    if perezosa:
        lineas.append(f"AR.Data.{nombre} = AR.LazyTable(t)")
    return "\n".join(lineas) + "\n"


def entradas_previas(ruta, nombre):
    if not ruta.exists():
        return None
    patron = re.compile(r"^  t\[")
    return sum(1 for linea in ruta.read_text(encoding="utf-8").splitlines() if patron.match(linea))


# ---------------------------------------------------------------- lectura

class Fuente:
    """Acceso de solo lectura que anota en el informe lo que falta en vez de fallar."""

    def __init__(self, conexion):
        self.db = conexion
        self.notas = []
        self._columnas = {}

    def columnas(self, tabla):
        if tabla not in self._columnas:
            existe = self.db.execute(
                "SELECT 1 FROM sqlite_master WHERE type IN ('table', 'view') AND name = ?", (tabla,)).fetchone()
            self._columnas[tabla] = (
                {fila[1] for fila in self.db.execute(f'PRAGMA table_info("{tabla}")')} if existe else set())
        return self._columnas[tabla]

    def resolver(self, tabla):
        if self.columnas(tabla) or not tabla.startswith("ar_"):
            return tabla
        respaldo = tabla[3:]
        nota = f"Vista `{tabla}` ausente: se usa `{respaldo}`."
        if nota not in self.notas:
            self.notas.append(nota)
        return respaldo

    def filas(self, tabla, columnas, donde="", parametros=()):
        tabla = self.resolver(tabla)
        disponibles = self.columnas(tabla)
        if not disponibles:
            self._nota(f"`{tabla}` no existe: sus campos quedan vacíos.")
            return []
        faltan = [c for c in columnas if c not in disponibles]
        if faltan:
            self._nota(f"`{tabla}` no tiene {', '.join(faltan)}: sus campos quedan vacíos.")
            return []
        lista = ", ".join(f'"{c}"' for c in columnas)
        sql = f'SELECT {lista} FROM "{tabla}"' + (f" WHERE {donde}" if donde else "")
        try:
            return [dict(zip(columnas, fila)) for fila in self.db.execute(sql, parametros)]
        except sqlite3.Error as error:
            self._nota(f"`{tabla}` no se pudo leer ({error}): sus campos quedan vacíos.")
            return []

    def _nota(self, texto):
        if texto not in self.notas:
            self.notas.append(texto)


class Entrega:
    """JSON de tools/fuentes/entrega (formato en docs/DATOS.md); si falta un archivo, lista vacía y nota."""

    def __init__(self, carpeta, notas):
        self.carpeta = Path(carpeta) if carpeta else None
        self.notas = notas
        self._cache = {}

    def archivo(self, nombre):
        if nombre not in self._cache:
            ruta = self.carpeta / f"{nombre}.json" if self.carpeta else None
            if ruta and ruta.exists():
                self._cache[nombre] = json.loads(ruta.read_text(encoding="utf-8"))
            else:
                self._cache[nombre] = {}
                if self.carpeta:
                    self.notas.append(f"Entrega sin `{nombre}.json`: sus datos quedan vacíos.")
        return self._cache[nombre]

    def datos(self, nombre):
        return [d for d in self.archivo(nombre).get("datos", []) if isinstance(d, dict) and publicable(d.get("o"))]


def normalizar(texto):
    """Nombre sin mayúsculas ni signos, para cruzar los PNJ con los encuentros del juego."""
    return re.sub(r"[^a-z0-9]", "", str(texto or "").lower())


def nombre_de(valor):
    if not isinstance(valor, dict):
        return {}
    return {k: str(valor[k]) for k in ("es", "en") if valor.get(k)}


# Restos de desarrollo que el cliente y las webs aún conservan: nadie las ofrece en el juego.
SIN_TERMINAR = re.compile(r"<(?:NYI|TXT|UNUSED|TEST)>|\bUNUSED\b|\bDEPRECATED\b|zzOLD|\(Temp Disabled\)|\(123\)", re.IGNORECASE)


def mision_sin_terminar(nombre):
    """Dice si el nombre de una misión, en cualquier idioma, delata que nunca llegó al juego."""
    return any(SIN_TERMINAR.search(str(texto)) for texto in (nombre or {}).values())


def mascara_razas(valor):
    """RaceMasks de DB2 llega como texto "[bajo, alto]"; solo se usa la parte baja (razas 1-32)."""
    try:
        return int(json.loads(valor)[0]) or None
    except (TypeError, ValueError, IndexError, json.JSONDecodeError):
        return None


def razas_de(mascara):
    """Máscara de razas de QuestieDB -> ids de ChrRaces; los bits 32 y 33 son las razas de Forever (95 y 96)."""
    try:
        mascara = int(mascara or 0)
    except (TypeError, ValueError):
        return []
    if mascara <= 0:
        return []
    razas = [bit + 1 for bit in range(32) if mascara >> bit & 1]
    return razas + [raza for bit, raza in ((32, 95), (33, 96)) if mascara >> bit & 1]


def identificadores(valor):
    """Campo JSON de QuestieDB con una lista de ids ("[93406]"); vacía si no se puede leer."""
    try:
        dato = json.loads(valor) if isinstance(valor, str) else valor
    except json.JSONDecodeError:
        return []
    return [entero(v) for v in dato if entero(v)] if isinstance(dato, list) else []


def clave_instructor(titulo):
    """Título del PNJ -> token de clase, skill_id de profesión u otra clave; None si no es un instructor conocido."""
    titulo = str(titulo or "").rstrip("?")
    for texto, clave in OTROS_INSTRUCTORES.items():
        if texto in titulo:
            return clave
    for texto, habilidad in PROFESIONES.items():
        if texto in titulo:
            return habilidad
    for clase in CLASES_EN:
        if clase in titulo:
            return clase.upper()
    return None


def entero(valor):
    try:
        numero = int(valor)
    except (TypeError, ValueError):
        return None
    return numero if numero > 0 else None


def origen_de(fuentes):
    for fuente in FUENTES_PUBLICABLES + FUENTES_RESPALDO:
        if fuente in fuentes:
            return fuente
    return None


def publicable(origen):
    return origen in FUENTES_PUBLICABLES


# ---------------------------------------------------------------- campamento

def _sin_tabla_generica(texto):
    """Recorta desde la tabla genérica de profesiones: su encabezado lleva `**Profession**`."""
    lineas = texto.splitlines()
    for indice, linea in enumerate(lineas):
        if linea.lstrip().startswith("|") and "**Profession**" in linea:
            return "\n".join(lineas[:indice])
    return texto


def _menciones_campamento(texto):
    """(posición, item) de cada mención de una mejora del campamento, en orden de aparición."""
    menciones = []
    for coincidencia in re.finditer(r"item=(\d+)", texto):
        item = int(coincidencia.group(1))
        if item in NOMBRES_CAMPAMENTO:
            menciones.append((coincidencia.start(), item))
    nombres = {nombre: item for item, nombre in NOMBRES_CAMPAMENTO.items()}
    nombres.update(OTRAS_MEJORAS_CAMPAMENTO)
    for nombre, item in nombres.items():
        patron = re.compile(r"\b" + re.escape(nombre) + r"\b", re.IGNORECASE)
        menciones.extend((c.start(), item) for c in patron.finditer(texto))
    # Profesiones en negrita («**Blacksmithing**», «**First Aid's Kit**») o enlazadas con su skill.
    for coincidencia in re.finditer(r"\*\*(.+?)\*\*", texto):
        for nombre, item in PROFESIONES_CAMPAMENTO.items():
            if re.search(r"\b" + re.escape(nombre) + r"\b", coincidencia.group(1), re.IGNORECASE):
                menciones.append((coincidencia.start(), item))
    for coincidencia in re.finditer(r"\[([^\]]+)\]\(([^)]*)\)", texto):
        if "skill=" not in coincidencia.group(2):
            continue
        profesion = coincidencia.group(1).strip().lower()
        for nombre, item in PROFESIONES_CAMPAMENTO.items():
            if profesion == nombre.lower():
                menciones.append((coincidencia.start(), item))
    return sorted(menciones)


def _frase_campamento(texto, inicio):
    """Frase que contiene la mención: el elemento de lista entero o, si no es una viñeta, su párrafo."""
    fin_linea = texto.find("\n", inicio)
    fin_linea = len(texto) if fin_linea < 0 else fin_linea
    linea = texto[texto.rfind("\n", 0, inicio) + 1:fin_linea]
    if linea.lstrip().startswith("-"):
        return linea
    inicio_parrafo = texto.rfind("\n\n", 0, inicio)
    inicio_parrafo = 0 if inicio_parrafo < 0 else inicio_parrafo + 2
    fin_parrafo = texto.find("\n\n", inicio)
    fin_parrafo = len(texto) if fin_parrafo < 0 else fin_parrafo
    return texto[inicio_parrafo:fin_parrafo]


def extraer_campamento(texto):
    """Mejoras del campamento recomendadas en una sección: { item, avoid } en orden de prioridad.

    La frase «top N … are …» o «best two/three options … are …» pasa delante, en su orden, y las
    mejoras que la guía dice «avoid» van al final. Sin menciones devuelve una lista vacía.
    """
    texto = _sin_tabla_generica(str(texto or ""))
    menciones = _menciones_campamento(texto)
    if not menciones:
        return []
    aparicion = {}
    for posicion, item in menciones:
        aparicion.setdefault(item, posicion)
    primero = []
    for coincidencia in PATRON_PRIORIDAD_CAMPAMENTO.finditer(texto):
        frase = re.split(r"(?<=[.!?])\s+", texto[coincidencia.start():], maxsplit=1)[0]
        for _, item in _menciones_campamento(frase):
            if item not in primero:
                primero.append(item)
    orden = primero + [item for item in sorted(aparicion, key=aparicion.get) if item not in primero]
    resultado = []
    for item in orden:
        entrada = {"item": item}
        if "avoid" in _frase_campamento(texto, aparicion[item]).lower():
            entrada["avoid"] = True
        resultado.append(entrada)
    return ([e for e in resultado if not e.get("avoid")] + [e for e in resultado if e.get("avoid")])


# ---------------------------------------------------------------- generador

class Generador:
    def __init__(self, conexion, entrega=None, corpus=None):
        self.f = Fuente(conexion)
        self.e = Entrega(entrega, self.f.notas)
        self.corpus = corpus
        self.huecos = []
        self._vistos = set()
        self._mapas = None
        self._clases = None
        self._bolsas_guia = None
        self._secciones_camp = None
        self._entrenar = None
        self._consumibles = None
        self.npcs_usados = set()
        self._entradas_mazmorra = {}
        self.quests_publicadas = set()
        self.objetos_usados = set()
        self.lugares_usados = set()
        self.dadores = set()
        self.reactivos_usados = set()
        self._fuentes = None
        self._pnj = None
        self._habilidades = None

    def hueco(self, tipo, ident, zona, motivo):
        clave = (tipo, ident)
        if clave not in self._vistos:
            self._vistos.add(clave)
            self.huecos.append({"tipo": tipo, "id": ident, "zona": zona, "motivo": motivo})

    def mapas(self):
        if self._mapas is None:
            self._mapas = {}
            for fila in self.f.filas("ext_area_to_uimap", ["area_id", "ui_map_id"]):
                area, mapa = entero(fila["area_id"]), entero(fila["ui_map_id"])
                if area and mapa:
                    self._mapas.setdefault(area, mapa)
        return self._mapas

    def punto(self, area, x, y):
        """Pasa (AreaTable, 0-100) a { m = uiMapID, x, y en 0-1 }; None si no hay mapa."""
        mapa = self.mapas().get(entero(area))
        if not mapa:
            if entero(area):
                self.hueco("zona_mapa", entero(area), entero(area), "zona sin mapa de interfaz")
            return None
        try:
            return {"m": mapa, "x": round(float(x) / 100, 3), "y": round(float(y) / 100, 3)}
        except (TypeError, ValueError):
            return None

    def clases(self):
        if self._clases is None:
            self._clases = {}
            for fila in self.f.filas("ChrClasses", ["ID", "Filename"]):
                if entero(fila["ID"]) and fila["Filename"]:
                    self._clases[entero(fila["ID"])] = str(fila["Filename"])
        return self._clases

    # -- misiones

    def _guia_bolsas(self):
        """Filas `(item, huecos, fuente)` de la tabla de bolsas de la guía de Wowhead del corpus."""
        if self._bolsas_guia is not None:
            return self._bolsas_guia
        self._bolsas_guia = []
        if self.corpus is None:
            self.f._nota("Sin `corpus.sqlite`: la guía de bolsas de Wowhead no se usa.")
            return self._bolsas_guia
        try:
            fila = self.corpus.execute(
                "SELECT text FROM sections WHERE guide_key = ? AND heading = ?",
                (GUIA_BOLSAS, SECCION_BOLSAS)).fetchone()
        except sqlite3.Error as error:
            self.f._nota(f"`corpus.sqlite` no se pudo leer ({error}): la guía de bolsas queda sin usar.")
            return self._bolsas_guia
        if not fila:
            self.f._nota(f"`corpus.sqlite` no tiene la sección «{SECCION_BOLSAS}»: la guía de bolsas queda sin usar.")
            return self._bolsas_guia
        for linea in str(fila[0]).splitlines():
            linea = linea.strip()
            if not linea.startswith("|") or "item=" not in linea:
                continue
            celdas = [celda.strip() for celda in linea.strip("|").split("|")]
            if len(celdas) < 3:
                continue
            item = re.search(r"item=(\d+)", celdas[0])
            huecos = re.search(r"\d+", celdas[1])
            if item and huecos:
                self._bolsas_guia.append((int(item.group(1)), int(huecos.group(0)), celdas[2]))
        return self._bolsas_guia

    def quests(self):
        datos = defaultdict(dict)
        fuentes = defaultdict(set)

        def poner(quest, campo, valor, fuente):
            quest = entero(quest)
            if quest and publicable(fuente) and valor not in (None, "") and campo not in datos[quest]:
                datos[quest][campo] = valor
                fuentes[quest].add(fuente)

        def agregar(quest, campo, valor, fuente):
            quest, valor = entero(quest), entero(valor)
            if quest and valor and publicable(fuente):
                lista = datos[quest].setdefault(campo, [])
                if valor not in lista:
                    lista.append(valor)
                fuentes[quest].add(fuente)

        titulos = (("obs_wdc_quest", "", "juego"), ("obs_quest_titulo", "", "juego"), ("obs_quest", "", "juego"),
                   ("obs_wdb_mision", "idioma = 'esES'", "juego"), ("man_mision_es", "", "forever"))
        for tabla, donde, fuente in titulos:
            for fila in self.f.filas(tabla, ["quest_id", "titulo"], donde):
                if fila["titulo"]:
                    poner(fila["quest_id"], "name", {"es": str(fila["titulo"])}, fuente)
        for tabla in ("obs_wdc_quest", "obs_quest"):
            for fila in self.f.filas(tabla, ["quest_id", "nivel"]):
                poner(fila["quest_id"], "lvl", entero(fila["nivel"]), "juego")
        for fila in self.f.filas("man_mision_req", ["quest_id", "nivel_req", "siguiente"]):
            poner(fila["quest_id"], "req", entero(fila["nivel_req"]), "forever")
            poner(fila["quest_id"], "next", entero(fila["siguiente"]), "forever")
        for fila in self.f.filas("obs_wdc_quest", ["quest_id", "xp"]):
            poner(fila["quest_id"], "xp", entero(fila["xp"]), "juego")
        for fila in self.f.filas("man_mision_clase", ["quest_id", "clase_id"]):
            token = self.clases().get(entero(fila["clase_id"]))
            if token and entero(fila["quest_id"]) and publicable("forever"):
                lista = datos[entero(fila["quest_id"])].setdefault("classes", [])
                if token not in lista:
                    lista.append(token)
                fuentes[entero(fila["quest_id"])].add("forever")
        for fila in self.f.filas("man_mision_raza", ["quest_id", "raza_id"]):
            agregar(fila["quest_id"], "races", fila["raza_id"], "forever")
        relaciones = {"previa": "prev", "previa_alguna": "prevAny", "excluyente": "excl"}
        for fila in self.f.filas("man_mision_relacion", ["quest_id", "tipo", "otra_quest_id"]):
            campo = relaciones.get(fila["tipo"])
            if campo:
                agregar(fila["quest_id"], campo, fila["otra_quest_id"], "forever")
        roles = {"dador": "giver", "ofrece": "giver", "entrega": "turnin"}
        for fila in self.f.filas("obs_wdc_quest_npc", ["quest_id", "npc_id", "rol"]):
            if fila["rol"] in roles:
                agregar(fila["quest_id"], roles[fila["rol"]], fila["npc_id"], "juego")
        for fila in self.f.filas("v_mision_npc", ["quest_id", "npc_id", "rol", "origen"]):
            # Solo juego y wowhead: los dadores de Questie entran por la entrega, limitados a sus misiones.
            if fila["rol"] in roles and fila["origen"] in ("juego", "wowhead"):
                agregar(fila["quest_id"], roles[fila["rol"]], fila["npc_id"], fila["origen"])
        for fila in self.f.filas("obs_wdc_quest_recompensa", ["quest_id", "tipo", "item_id"]):
            campo = {"reward": "rewards", "choice": "choice"}.get(fila["tipo"])
            if campo:
                agregar(fila["quest_id"], campo, fila["item_id"], "juego")

        self._misiones_entrega(datos, fuentes)
        self._nombres_ingleses(datos)
        bolsas, armas = self._recompensas_importantes(datos, fuentes)

        calidad = {}
        for fila in self.f.filas("ItemSparse", ["ID", "OverallQualityID"]):
            if entero(fila["ID"]) and entero(fila["OverallQualityID"]):
                calidad[entero(fila["ID"])] = entero(fila["OverallQualityID"])

        resultado = {}
        for quest, entrada in datos.items():
            if not any(c in entrada for c in ("name", "classes", "giver", "turnin")):
                continue
            if mision_sin_terminar(entrada.get("name")):
                continue
            for campo, valor in entrada.items():
                if isinstance(valor, list):
                    valor.sort()
            if "classes" in entrada and "giver" not in entrada:
                self.hueco("mision_dador", quest, None, "misión de clase sin dador conocido")
            self.npcs_usados.update(entrada.get("giver", []) + entrada.get("turnin", []))
            self.dadores.update(entrada.get("giver", []) + entrada.get("turnin", []))
            self.objetos_usados.update(entrada.get("giverObj", []) + entrada.get("turninObj", []))
            mejor = max((calidad.get(i, 0) for c in ("rewards", "choice", "items") for i in entrada.get(c, [])),
                        default=0)
            if mejor >= 3:
                entrada["best"] = mejor
            if quest in bolsas:
                entrada["bag"] = bolsas[quest]
            if quest in armas:
                entrada["weapons"] = armas[quest]
            entrada["o"] = origen_de(fuentes[quest])
            resultado[quest] = entrada
        self.quests_publicadas = set(resultado)
        return resultado

    def _recompensas_importantes(self, datos, fuentes):
        """Misiones que dan una bolsa grande o un arma azul o mejor; las que faltan entran desde QuestieDB.

        Devuelve {misión: huecos} y {misión: armas}, cada arma con la máscara de las clases que pueden usarla.
        """
        guia = self._guia_bolsas()
        premios = defaultdict(set)
        for fila in self.f.filas("ext_item_quest_rewards", ["item_id", "quest_id"]):
            if entero(fila["item_id"]) and entero(fila["quest_id"]):
                premios[entero(fila["quest_id"])].add(entero(fila["item_id"]))
        for quest, entrada in datos.items():
            premios[quest].update(i for c in ("rewards", "choice", "items") for i in entrada.get(c, []))
        items_guia = {item for item, _, _ in guia}
        usados = {i for items in premios.values() for i in items} | items_guia
        if not usados:
            return {}, {}
        tipos = {entero(f["ID"]): (f["ClassID"], f["SubclassID"])
                 for f in self.f.filas("Item", ["ID", "ClassID", "SubclassID"]) if entero(f["ID"]) in usados}
        fichas = {entero(f["ID"]): f for f in self.f.filas(
            "ItemSparse", ["ID", "Display_lang", "Display_lang_esES", "OverallQualityID", "ContainerSlots",
                           "AllowableClass"]) if entero(f["ID"]) in usados}
        # Quién puede aprender cada tipo de arma sale de su línea de habilidad en el cliente.
        pericias = defaultdict(int)
        for fila in self.f.filas("SkillRaceClassInfo", ["SkillID", "ClassMask"]):
            if entero(fila["ClassMask"]):
                pericias[entero(fila["SkillID"])] |= entero(fila["ClassMask"])
        bolsas, armas = {}, {}
        for quest, items in premios.items():
            for item in sorted(items):
                clase, subclase = tipos.get(item, (None, None))
                ficha = fichas.get(item)
                if not ficha:
                    continue
                if clase == 1 and (entero(ficha["ContainerSlots"]) or 0) >= MIN_HUECOS_BOLSA:
                    bolsas[quest] = max(bolsas.get(quest, 0), entero(ficha["ContainerSlots"]))
                elif clase == 2 and (entero(ficha["OverallQualityID"]) or 0) >= 3:
                    mascara = pericias.get(PERICIA_ARMA.get(subclase), 0)
                    permitidas = entero(ficha["AllowableClass"])
                    if permitidas:
                        mascara &= permitidas
                    if mascara and len(armas.get(quest, [])) < MAX_ARMAS:
                        nombre = nombre_de({"en": ficha["Display_lang"], "es": ficha["Display_lang_esES"]})
                        armas.setdefault(quest, []).append({"id": item, "classes": mascara, "name": nombre})
        if guia:
            eventos = {entero(f["quest_id"]) for f in self.f.filas("v_evento_mision", ["quest_id"])}
            for item, huecos, fuente in guia:
                if "Reward from" not in fuente:
                    continue
                huecos = entero(fichas.get(item, {}).get("ContainerSlots")) or huecos
                if huecos < MIN_HUECOS_BOLSA:
                    continue
                for quest in (entero(q) for q in re.findall(r"quest=(\d+)", fuente)):
                    if quest and quest not in eventos:
                        bolsas[quest] = max(bolsas.get(quest, 0), huecos)
        # Las que piden reputación (Armamento superior del Alba) no se pueden proponer solo por nivel.
        for fila in self.f.filas("ext_quests", ["quest_id", "required_min_rep_faction_id"]):
            if entero(fila["required_min_rep_faction_id"]):
                bolsas.pop(entero(fila["quest_id"]), None)
                armas.pop(entero(fila["quest_id"]), None)
        importantes = set(bolsas) | set(armas)
        self._misiones_questie(datos, fuentes, importantes)
        # Las que ya estaban (observadas, sin requisitos) toman la raza de QuestieDB para no ofrecerlas al bando contrario.
        for fila in self.f.filas("ext_quests", ["quest_id", "required_races"]):
            quest = entero(fila["quest_id"])
            if quest in importantes and quest in datos and "races" not in datos[quest] and razas_de(fila["required_races"]):
                datos[quest]["races"] = razas_de(fila["required_races"])
                fuentes[quest].add("questie")
        return bolsas, armas

    def _nombres_ingleses(self, datos):
        """El juego se registra en español: sin esto, quien juega en inglés vería esas misiones en español."""
        for tabla, columna, donde in (("ext_bnet_mision", "titulo", ""), ("ext_quest_l10n", "name", "locale = 'enUS'"),
                                      ("questie_quest", "name", "")):
            ident = "ID" if tabla == "questie_quest" else "quest_id"
            for fila in self.f.filas(tabla, [ident, columna], donde):
                nombre = datos.get(entero(fila[ident]), {}).get("name")
                if nombre and fila[columna]:
                    nombre.setdefault("en", str(fila[columna]))

    def _misiones_questie(self, datos, fuentes, misiones):
        """Añade desde QuestieDB las misiones indicadas que no están, solo si se sabe nombre, nivel y quién la da."""
        faltan = {q for q in misiones if q not in datos or "giver" not in datos[q] and "giverObj" not in datos[q]}
        faltan -= {entero(f["quest_id"]) for f in self.f.filas("ext_quest_blacklist", ["quest_id"])}
        if not faltan:
            return
        base = {entero(f["quest_id"]): f for f in self.f.filas(
            "ext_quests", ["quest_id", "required_level", "quest_level", "required_races", "required_classes"])
            if entero(f["quest_id"]) in faltan}
        nombres = defaultdict(dict)
        for fila in self.f.filas("ext_quest_l10n", ["quest_id", "locale", "name"]):
            idioma = {"enUS": "en", "esES": "es"}.get(fila["locale"])
            if idioma and fila["name"] and entero(fila["quest_id"]) in faltan:
                nombres[entero(fila["quest_id"])][idioma] = str(fila["name"])
        personas = defaultdict(lambda: defaultdict(set))
        for tabla, campo in (("ext_quest_starters", "giver"), ("ext_quest_finishers", "turnin")):
            for fila in self.f.filas(tabla, ["quest_id", "entity_type", "entity_id"]):
                sufijo = {"npc": "", "creature": "", "object": "Obj"}.get(fila["entity_type"])
                if sufijo is not None and entero(fila["quest_id"]) in faltan and entero(fila["entity_id"]):
                    personas[entero(fila["quest_id"])][campo + sufijo].add(entero(fila["entity_id"]))
        relaciones = defaultdict(lambda: defaultdict(set))
        tipos = {"pre_quest_single": "prevAny", "pre_quest_group": "prev", "exclusive_to": "excl"}
        for fila in self.f.filas("ext_quest_relations", ["quest_id", "relation", "related_quest_id"]):
            campo, quest, otra = tipos.get(fila["relation"]), entero(fila["quest_id"]), entero(
                fila["related_quest_id"])
            if campo and quest in faltan and otra:
                relaciones[quest][campo].add(otra)
        for quest in sorted(faltan):
            ficha, quien = base.get(quest), personas.get(quest, {})
            if not ficha or not nombres.get(quest) or not (quien.get("giver") or quien.get("giverObj")):
                continue
            entrada = datos[quest]
            entrada.setdefault("name", dict(nombres[quest]))
            for campo, valor in (("req", entero(ficha["required_level"])), ("lvl", entero(ficha["quest_level"]))):
                if valor and valor <= (60 if campo == "req" else 63):
                    entrada.setdefault(campo, valor)
            if razas_de(ficha["required_races"]):
                entrada.setdefault("races", razas_de(ficha["required_races"]))
            mascara = entero(ficha["required_classes"]) or 0
            clases = [token for ident, token in sorted(self.clases().items()) if mascara >> (ident - 1) & 1]
            if clases:
                entrada.setdefault("classes", clases)
            for grupo in (quien, relaciones.get(quest, {})):
                for campo, valores in grupo.items():
                    entrada.setdefault(campo, sorted(valores))
            fuentes[quest].add("questie")
        self._misiones_questie_propias(datos, fuentes, faltan)

    def _misiones_questie_propias(self, datos, fuentes, misiones):
        """Completa desde las tablas `questie_*` las misiones de Forever que no están en la exportación `ext_*`.

        Solo se amplía a misiones ya publicadas y a su cadena, para no abrir el alcance de Questie.
        """
        pendientes = {q for q in misiones if q in datos and "giver" not in datos[q] and "giverObj" not in datos[q]}
        if not pendientes:
            return
        fichas = {}
        for fila in self.f.filas("questie_quest", ["ID", "questLevel", "requiredLevel", "requiredRaces",
                                                   "requiredClasses", "preQuestSingle", "nextQuestInChain"]):
            quest = entero(fila["ID"])
            if quest:
                fichas[quest] = fila
        personas = defaultdict(lambda: defaultdict(set))
        for fila in self.f.filas("questie_quest_giver", ["quest_id", "source", "entity_id", "role"]):
            quest = entero(fila["quest_id"])
            campo = {"start": "giver", "end": "turnin"}.get(fila["role"])
            sufijo = {"npc": "", "creature": ""}.get(fila["source"])
            if quest and campo and sufijo is not None and entero(fila["entity_id"]):
                personas[quest][campo + sufijo].add(entero(fila["entity_id"]))
        cola, vistos = sorted(pendientes), set()
        while cola:
            quest = cola.pop(0)
            if quest in vistos:
                continue
            vistos.add(quest)
            ficha, entrada = fichas.get(quest) or {}, datos[quest]
            for campo, valor in (("req", entero(ficha.get("requiredLevel"))),
                                 ("lvl", entero(ficha.get("questLevel")))):
                if valor and valor <= (60 if campo == "req" else 63):
                    entrada.setdefault(campo, valor)
            if razas_de(ficha.get("requiredRaces")):
                entrada.setdefault("races", razas_de(ficha.get("requiredRaces")))
            mascara = entero(ficha.get("requiredClasses")) or 0
            clases = [token for ident, token in sorted(self.clases().items()) if mascara >> (ident - 1) & 1]
            if clases:
                entrada.setdefault("classes", clases)
            relacionadas = set(identificadores(ficha.get("preQuestSingle")))
            if relacionadas:
                entrada.setdefault("prevAny", sorted(relacionadas))
            siguiente = entero(ficha.get("nextQuestInChain"))
            if siguiente:
                entrada.setdefault("next", siguiente)
                relacionadas.add(siguiente)
            for campo, valores in personas.get(quest, {}).items():
                if valores:
                    entrada.setdefault(campo, sorted(valores))
            fuentes[quest].add("questie")
            # La cadena también necesita su dador aunque no sea una de las misiones importantes.
            for otra in sorted(relacionadas):
                if (otra in datos and otra not in vistos and "giver" not in datos[otra]
                        and "giverObj" not in datos[otra]):
                    cola.append(otra)

    def _apariciones(self, tipo, ids):
        """Nombre y hasta MAX_POS puntos (uno por mapa) de QuestieDB para lo que no trae la entrega."""
        ids = set(ids)
        if not ids:
            return {}
        columna = "npc_id" if tipo == "npc" else "object_id"
        resultado = defaultdict(lambda: {"o": "questie"})
        for fila in self.f.filas("ext_npc_l10n" if tipo == "npc" else "ext_object_l10n", [columna, "locale", "name"]):
            idioma = {"enUS": "en", "esES": "es"}.get(fila["locale"])
            if idioma and fila["name"] and entero(fila[columna]) in ids:
                resultado[entero(fila[columna])].setdefault("nombre", {})[idioma] = str(fila["name"])
        if tipo == "npc":
            for fila in self.f.filas("ext_npcs", ["npc_id", "friendly_to_faction"]):
                if entero(fila["npc_id"]) in ids and fila["friendly_to_faction"] in ("A", "H", "AH"):
                    resultado[entero(fila["npc_id"])]["faccion"] = fila["friendly_to_faction"]
        for fila in self.f.filas("questie_spawn", ["kind", "entity_id", "zone_id", "x", "y"]):
            ident = entero(fila["entity_id"])
            if fila["kind"] != tipo or ident not in ids or fila["x"] is None or fila["y"] is None:
                continue
            if not (0 <= float(fila["x"]) <= 100 and 0 <= float(fila["y"]) <= 100):
                continue
            puntos = resultado[ident].setdefault("puntos", [])
            if len(puntos) < MAX_POS and all(p["area"] != fila["zone_id"] for p in puntos):
                puntos.append({"area": fila["zone_id"], "x": float(fila["x"]), "y": float(fila["y"])})
        return resultado

    def _misiones_entrega(self, datos, fuentes):
        """Completa con la entrega lo que no se observó en el juego, campo a campo."""
        listas = {"clases": "classes", "razas": "races", "previas": "prev", "previas_alguna": "prevAny",
                  "excluyentes": "excl"}
        for m in self.e.datos("misiones"):
            quest = entero(m.get("id"))
            if not quest:
                continue
            entrada, o = datos[quest], m["o"]
            nombre = nombre_de(m.get("nombre"))
            if nombre:
                previo = entrada.setdefault("name", {})
                for idioma, texto in nombre.items():
                    previo.setdefault(idioma, texto)
                fuentes[quest].add(o)
            for campo, destino in (("nivel", "lvl"), ("req", "req"), ("siguiente", "next")):
                if entero(m.get(campo)) and destino not in entrada:
                    entrada[destino] = entero(m[campo])
                    fuentes[quest].add(o)
            for campo, destino in listas.items():
                valores = [v for v in m.get(campo) or [] if v]
                if valores and destino not in entrada:
                    entrada[destino] = sorted(set(valores))
                    fuentes[quest].add(o)
            habilidad = m.get("habilidad") or {}
            if entero(habilidad.get("skill_id")) and "skill" not in entrada:
                entrada["skill"] = {"id": entero(habilidad["skill_id"]), "min": entero(habilidad.get("min")) or 1}
            for rol, campo in (("dador", "giver"), ("entrega", "turnin")):
                if campo in entrada:
                    continue
                personas = m.get(rol + "es") or m.get(rol + "s") or ([m[rol]] if m.get(rol) else [])
                por_tipo = {"npc": campo, "objeto": campo + "Obj", "objeto_inventario": campo + "Item"}
                for p in personas:
                    destino = por_tipo.get(p.get("tipo")) if isinstance(p, dict) else None
                    if destino and entero(p.get("id")):
                        lista = entrada.setdefault(destino, [])
                        if entero(p["id"]) not in lista:
                            lista.append(entero(p["id"]))
                        fuentes[quest].add(o)
            sueltas = [entero(i) for i in m.get("recompensas_sin_clasificar") or [] if entero(i)]
            if sueltas and "rewards" not in entrada and "choice" not in entrada:
                entrada["items"] = sorted(set(sueltas))
                fuentes[quest].add(o)

    # -- PNJ

    def pnj_entrega(self):
        if self._pnj is None:
            self._pnj = {}
            for p in self.e.datos("pnj"):
                if entero(p.get("id")):
                    self._pnj[(p.get("tipo") or "npc", entero(p["id"]))] = p
        return self._pnj

    def npcs(self):
        nombres = {}
        for tabla, donde in (("obs_wdc_npc", ""), ("obs_wdb_criatura", "idioma = 'esES'")):
            for fila in self.f.filas(tabla, ["npc_id", "nombre"], donde):
                if entero(fila["npc_id"]) and fila["nombre"]:
                    nombres.setdefault(entero(fila["npc_id"]), str(fila["nombre"]))
        posiciones = defaultdict(list)
        # obs_wdc_npc_pos ya trae uiMapID y x, y en 0-1.
        for fila in self.f.filas("obs_wdc_npc_pos", ["npc_id", "map_id", "x", "y"]):
            npc = entero(fila["npc_id"])
            if npc in self.npcs_usados and entero(fila["map_id"]) and len(posiciones[npc]) < MAX_POS:
                punto = {"m": entero(fila["map_id"]), "x": round(float(fila["x"]), 3), "y": round(float(fila["y"]), 3)}
                if punto not in posiciones[npc]:
                    posiciones[npc].append(punto)
        observados = {npc for npc, lista in posiciones.items() if lista}
        filas = self.f.filas("ar_v_npc_pos", ["npc_id", "zona_id", "x", "y", "origen"])
        filas.sort(key=lambda r: (FUENTES_PUBLICABLES.index(r["origen"]) if publicable(r["origen"]) else 99,
                                  entero(r["zona_id"]) or 0, r["x"] or 0, r["y"] or 0))
        for fila in filas:
            npc = entero(fila["npc_id"])
            # Como en los dadores: las posiciones de Questie llegan por la entrega.
            if (npc not in self.npcs_usados or npc in observados or fila["origen"] not in ("juego", "wowhead")
                    or len(posiciones[npc]) >= MAX_POS):
                continue
            punto = self.punto(fila["zona_id"], fila["x"], fila["y"])
            if punto and punto not in posiciones[npc]:
                posiciones[npc].append(punto)
        # Respaldo: posiciones del servidor (forever) para los PNJ que no tienen ninguna.
        respaldo = defaultdict(list)
        for fila in filas:
            npc = entero(fila["npc_id"])
            if npc in self.npcs_usados and fila["origen"] == "forever" and len(respaldo[npc]) < MAX_POS:
                punto = self.punto(fila["zona_id"], fila["x"], fila["y"])
                if punto and punto not in respaldo[npc]:
                    respaldo[npc].append(punto)
        # Nombre de Questie para los PNJ que no lo traen de la entrega ni de lo observado.
        l10n = defaultdict(dict)
        for fila in self.f.filas("ext_npc_l10n", ["npc_id", "locale", "name"]):
            idioma = {"enUS": "en", "esES": "es"}.get(fila["locale"])
            if idioma and fila["name"] and entero(fila["npc_id"]) in self.npcs_usados:
                l10n[entero(fila["npc_id"])][idioma] = str(fila["name"])
        continente = {entero(f["ID"]): entero(f["ContinentID"]) for f in self.f.filas("AreaTable", ["ID", "ContinentID"])}
        dentro = {}
        for fila in self.f.filas("questie_npc", ["ID", "zoneID"]):
            npc = entero(fila["ID"])
            zona = entero(fila["zoneID"])
            entrada_mazmorra = self._entradas_mazmorra.get(ZONAS_QUESTIE_MAZMORRA.get(zona) or continente.get(zona))
            if npc in self.npcs_usados and entrada_mazmorra:
                dentro[npc] = entrada_mazmorra
        sin_entrega = [n for n in self.dadores if not posiciones[n] and ("npc", n) not in self.pnj_entrega()]
        questie = self._apariciones("npc", sin_entrega)
        resultado = {}
        for npc in self.npcs_usados:
            entrada, fuentes = {}, set()
            p = self.pnj_entrega().get(("npc", npc)) or questie.get(npc, {})
            if "puntos" in p:
                p = {**p, "pos": p["puntos"]}
            nombre = nombre_de(p.get("nombre"))
            if nombre:
                fuentes.add(p["o"])
            if npc in nombres:
                nombre["es"] = nombres[npc]
                fuentes.add("juego")
            if not nombre.get("en") and l10n.get(npc):
                nombre = {**l10n[npc], **nombre}
                fuentes.add("questie")
            if nombre:
                entrada["name"] = nombre
            if posiciones[npc]:
                fuentes.add("juego" if npc in observados else "wowhead")
            else:
                for q in p.get("pos") or []:
                    punto = self.punto(q.get("area"), q.get("x"), q.get("y"))
                    if punto and punto not in posiciones[npc] and len(posiciones[npc]) < MAX_POS:
                        posiciones[npc].append(punto)
                        fuentes.add(p["o"])
            if not posiciones[npc] and respaldo.get(npc):
                posiciones[npc] = respaldo[npc]
                fuentes.add("forever")
            # Dentro de una mazmorra sin posición: la entrada de esa mazmorra, que es adonde hay que ir.
            if not posiciones[npc] and dentro.get(npc):
                posiciones[npc] = [dentro[npc]]
                fuentes.add("deducido")
            if posiciones[npc]:
                entrada["pos"] = posiciones[npc]
            elif npc in self.dadores:
                self.hueco("npc_pos", npc, None, "dador o entrega sin posición")
            if p.get("faccion") in ("A", "H", "AH"):
                entrada["side"] = p["faccion"]
                fuentes.add(p["o"])
            if entrada:
                entrada["o"] = origen_de(fuentes)
                resultado[npc] = entrada
        return resultado

    def objects(self):
        resultado = {}
        questie = self._apariciones(
            "object", [o for o in self.objetos_usados if ("objeto", o) not in self.pnj_entrega()])
        for obj in sorted(self.objetos_usados):
            p = self.pnj_entrega().get(("objeto", obj))
            if not p:
                p = questie.get(obj)
                if p:
                    p = {**p, "pos": p.get("puntos", [])}
            if not p:
                continue
            entrada = {"o": p["o"]}
            if nombre_de(p.get("nombre")):
                entrada["name"] = nombre_de(p["nombre"])
            puntos = [self.punto(q.get("area"), q.get("x"), q.get("y")) for q in p.get("pos") or []]
            puntos = [q for q in puntos if q][:MAX_POS]
            if puntos:
                entrada["pos"] = puntos
            resultado[obj] = entrada
        return resultado

    # -- instructores

    def _costes_observados(self):
        """Coste visto en la ventana del instructor: por spell_id y, si falta, por (clave, nombre) sin ambigüedad."""
        por_id, por_nombre = {}, defaultdict(set)
        for fila in self.f.filas("obs_instructor_hechizo", ["clase", "spell_id", "nombre", "coste"]):
            coste = entero(fila["coste"])
            if coste and entero(fila["spell_id"]):
                por_id[entero(fila["spell_id"])] = coste
            elif coste and fila["nombre"]:
                por_nombre[(str(fila["clase"]), str(fila["nombre"]))].add(coste)
        for fila in self.f.filas("obs_instructor_servicio", ["spell_id", "nombre", "coste"]):
            if entero(fila["coste"]) and entero(fila["spell_id"]):
                por_id.setdefault(entero(fila["spell_id"]), entero(fila["coste"]))
        return por_id, por_nombre

    def _hechizos_db2(self):
        """Hechizos de instructor por clase desde las DB2, como hacía Lorewake.

        Solo los que se aprenden en el instructor (AcquireMethod 0) con nivel en SpellLevels. Fuera: talentos
        (Talent y TraitDefinition, también por nombre para sus otros rangos), lo que disparan los talentos,
        pasivos, líneas de mascota, grabados y runas.
        """
        db = self.f.db
        necesarias = ("SkillLineAbility", "SkillLine", "SkillRaceClassInfo", "SpellLevels", "SpellName", "Spell",
                      "SpellMisc", "Talent", "TraitDefinition", "SpellEffect")
        if any(not self.f.columnas(t) for t in necesarias):
            self.f._nota("Faltan tablas DB2 de hechizos: los hechizos de clase salen de la entrega.")
            return None
        try:
            nombres = {fila[0]: (fila[1], fila[2]) for fila in db.execute(
                "SELECT ID, Name_lang, Name_lang_esES FROM SpellName")}
            rangos = {}
            for ident, texto in db.execute("SELECT ID, NameSubtext_lang FROM Spell"):
                rango = re.match(r"Rank (\d+)$", str(texto or ""))
                if rango:
                    rangos[ident] = int(rango.group(1))
            niveles = dict(db.execute(
                "SELECT SpellID, MIN(SpellLevel) FROM SpellLevels WHERE SpellLevel > 0 GROUP BY SpellID"))
            talentos = {f[0] for f in db.execute(
                "SELECT SpellID FROM Talent WHERE SpellID > 0 UNION SELECT SpellID FROM TraitDefinition WHERE SpellID > 0")}
            nombres_talento = {nombres.get(t, ("",))[0] for t in talentos} - {"", None}
            disparados = {f[0] for f in db.execute(
                "SELECT EffectTriggerSpell FROM SpellEffect WHERE EffectTriggerSpell > 0 AND SpellID IN "
                "(SELECT SpellID FROM Talent UNION SELECT SpellID FROM TraitDefinition)")}
            otros = {f[0] for f in db.execute(
                "SELECT Spell FROM SkillLineAbility WHERE SkillLine IN (SELECT ID FROM SkillLine WHERE ID IN "
                "(261, 2851, 2853) OR DisplayName_lang LIKE 'Pet %')")}
            pasivos = set()
            for ident, atributos in db.execute("SELECT SpellID, Attributes FROM SpellMisc"):
                try:
                    if int(json.loads(atributos)[0]) & 0x40:
                        pasivos.add(ident)
                except (TypeError, ValueError, IndexError, json.JSONDecodeError):
                    pass
            # Muchas filas no llevan clase y la heredan de su línea en SkillRaceClassInfo (solo líneas de una clase).
            filas = db.execute(
                "SELECT sba.Spell, COALESCE(NULLIF(sba.ClassMask, 0), (SELECT r.ClassMask FROM SkillRaceClassInfo r "
                "WHERE r.SkillID = sba.SkillLine AND r.ClassMask > 0 AND (r.ClassMask & (r.ClassMask - 1)) = 0 "
                "LIMIT 1), 0), sba.RaceMasks FROM SkillLineAbility sba JOIN SkillLine sl ON sl.ID = sba.SkillLine "
                "WHERE sl.CategoryID = 7 AND sba.AcquireMethod = 0").fetchall()
        except sqlite3.Error as error:
            self.f._nota(f"Hechizos DB2 ilegibles ({error}): salen de la entrega.")
            return None
        resultado = []
        for hechizo, mascara, razas in filas:
            if (not hechizo or hechizo in talentos or hechizo in disparados or hechizo in otros or hechizo in pasivos
                    or hechizo not in niveles or nombres.get(hechizo, ("",))[0] in nombres_talento):
                continue
            for clase_id, token in self.clases().items():
                if int(mascara or 0) & (1 << (clase_id - 1)):
                    en, es = nombres.get(hechizo, (None, None))
                    resultado.append({"tipo": "clase", "clase": token, "spell_id": hechizo, "o": "db2",
                                      "nombre": {k: v for k, v in (("en", en), ("es", es)) if v},
                                      "rango": rangos.get(hechizo), "nivel": niveles[hechizo],
                                      "razas": mascara_razas(razas)})
        return resultado

    def _hechizos_ofrecidos(self):
        """spell_id que ofrece algún instructor; vacío si no hay tabla."""
        try:
            return {fila[0] for fila in self.f.db.execute("SELECT spell_id FROM v_entrenador_hechizo")}
        except sqlite3.Error:
            return set()

    def _costes_base(self):
        """Precio del instructor sin descuento de reputación; el observado depende de quién lo miró."""
        vistos = defaultdict(list)
        for fila in self.f.filas("v_entrenador_hechizo", ["spell_id", "coste"], "tipo = 'class'"):
            if entero(fila["coste"]):
                vistos[entero(fila["spell_id"])].append(entero(fila["coste"]))
        return {hechizo: max(set(costes), key=lambda c: (costes.count(c), c)) for hechizo, costes in vistos.items()}

    def class_spells(self):
        por_id, por_nombre = self._costes_observados()
        por_id.update(self._costes_base())
        candidatos = self._hechizos_db2()
        if candidatos is None:
            candidatos = [h for h in self.e.datos("instructores")
                          if h.get("tipo") == "clase" and h.get("clase") and entero(h.get("spell_id"))
                          and entero(h.get("nivel")) and (h.get("adquisicion_db2") or 0) == 0]
        # El cliente conserva runas de otras versiones del juego (id >= 400000) que nadie enseña. Los raciales, que
        # salen de misiones, se conservan.
        ofrecidos = self._hechizos_ofrecidos()
        if ofrecidos:
            candidatos = [h for h in candidatos if entero(h["spell_id"]) < 400000
                          or entero(h["spell_id"]) in ofrecidos or entero(h["spell_id"]) in por_id or entero(h.get("razas"))]
        vistos = set()
        candidatos = [h for h in candidatos if (h["clase"], h["spell_id"]) not in vistos
                      and not vistos.add((h["clase"], h["spell_id"]))]
        # Un nombre observado sin spell_id solo vale si en esa clase hay un único rango con ese nombre.
        rangos = defaultdict(int)
        for h in candidatos:
            rangos[(h["clase"], nombre_de(h.get("nombre")).get("es"))] += 1
        resultado = defaultdict(list)
        for h in candidatos:
            nombre = nombre_de(h.get("nombre"))
            entrada = {"id": entero(h["spell_id"]), "lvl": min(entero(h["nivel"]), 60)}
            if entero(h.get("rango")):
                entrada["rank"] = entero(h["rango"])
            if entero(h.get("razas")):
                entrada["races"] = entero(h["razas"])
            if nombre:
                entrada["name"] = nombre
            coste = por_id.get(entrada["id"])
            clave = (h["clase"], nombre.get("es"))
            if coste is None and rangos[clave] == 1 and len(por_nombre.get(clave, ())) == 1:
                coste = next(iter(por_nombre[clave]))
            if coste is not None:
                entrada["cost"] = coste
            resultado[h["clase"]].append(entrada)
        for lista in resultado.values():
            lista.sort(key=lambda e: (e["lvl"], e["id"]))
        return dict(resultado)

    def _secciones_campamento(self):
        """{(clase, espec): (contexto, texto)} de las guías de campamento del corpus; si hay varias, manda dps."""
        if self._secciones_camp is not None:
            return self._secciones_camp
        self._secciones_camp = {}
        if self.corpus is None:
            self.f._nota("Sin `corpus.sqlite`: las mejoras del campamento no se publican.")
            return self._secciones_camp
        try:
            filas = self.corpus.execute("SELECT guide_key, text FROM sections WHERE heading LIKE ?",
                                        (GUIA_CAMPAMENTO + "%",)).fetchall()
        except sqlite3.Error as error:
            self.f._nota(f"`corpus.sqlite` no se pudo leer ({error}): las mejoras del campamento no se publican.")
            return self._secciones_camp
        prioridad = {"dps": 0, "tank": 1, "healer": 2}
        for clave, texto in filas:
            partes = str(clave or "").split("/")
            if len(partes) < 5 or not str(partes[4]).endswith("-leveling-tips"):
                continue
            clase, espec = partes[2].upper(), partes[3]
            contexto = str(partes[4])[:-len("-leveling-tips")]
            guardada = self._secciones_camp.get((clase, espec))
            if guardada is None or prioridad.get(contexto, 9) < prioridad.get(guardada[0], 9):
                self._secciones_camp[(clase, espec)] = (contexto, str(texto or ""))
        if not self._secciones_camp:
            self.f._nota(f"`corpus.sqlite` no tiene secciones «{GUIA_CAMPAMENTO}»: "
                         "las mejoras del campamento no se publican.")
        return self._secciones_camp

    def _guia_entrenar(self):
        """{(clase, espec): {"must": [ids], "optional": [ids]}} de las tablas de qué entrenar al subir; si hay varias
        guías de la rama, manda la de dps, como en el campamento."""
        if self._entrenar is not None:
            return self._entrenar
        self._entrenar = {}
        if self.corpus is None:
            self.f._nota("Sin `corpus.sqlite`: las listas de qué entrenar no se publican.")
            return self._entrenar
        try:
            filas = self.corpus.execute(
                "SELECT guide_key, heading, text FROM sections WHERE heading LIKE '%Abilities to Train%' ORDER BY guide_key, ord"
            ).fetchall()
        except sqlite3.Error as error:
            self.f._nota(f"`corpus.sqlite` no se pudo leer ({error}): las listas de qué entrenar no se publican.")
            return self._entrenar
        prioridad = {"dps": 0, "tank": 1, "healer": 2}
        por_guia = {}
        for clave, titulo, texto in filas:
            partes = str(clave or "").split("/")
            grupo = next((g for prefijo, g in GUIA_ENTRENAR.items() if str(titulo or "").startswith(prefijo)), None)
            if len(partes) < 5 or not str(partes[4]).endswith("-leveling-tips") or not grupo:
                continue
            listas = por_guia.setdefault((partes[2].upper(), partes[3], str(partes[4])[:-len("-leveling-tips")]),
                                         {"must": [], "optional": []})
            for linea in str(texto or "").splitlines():
                if linea.lstrip().startswith("|"):
                    hechizo = re.search(r"\]\([^)]*spell=(\d+)", linea)
                    if hechizo and int(hechizo.group(1)) not in listas[grupo]:
                        listas[grupo].append(int(hechizo.group(1)))
        elegida = {}
        for (clase, espec, contexto), listas in por_guia.items():
            if not listas["must"]:
                continue
            if (clase, espec) not in elegida or prioridad.get(contexto, 9) < prioridad.get(elegida[(clase, espec)], 9):
                elegida[(clase, espec)] = contexto
                self._entrenar[(clase, espec)] = {g: ids for g, ids in listas.items() if ids}
        if not self._entrenar:
            self.f._nota("`corpus.sqlite` no tiene tablas «Abilities to Train»: las listas de qué entrenar no se publican.")
        return self._entrenar

    def _guia_consumibles(self):
        """{(clase, espec): [{"i", "c", "l", "r"?}]} con los consumibles que citan las guías de Wowhead de la rama:
        «r» marca los de banda (guías de encantamientos y consumibles salvo sus apartados de subida). Manda la guía
        de dps, como en las listas de entrenar. «l» es el nivel requerido o, si el objeto no pide nivel, su nivel."""
        if self._consumibles is not None:
            return self._consumibles
        self._consumibles = {}
        if self.corpus is None:
            return self._consumibles
        try:
            filas = self.corpus.execute(
                "SELECT guide_key, heading, text FROM sections WHERE lower(heading) LIKE '%consumable%'"
                " AND guide_key LIKE 'wowhead/classes/%' ORDER BY guide_key, ord"
            ).fetchall()
        except sqlite3.Error as error:
            self.f._nota(f"`corpus.sqlite` no se pudo leer ({error}): los consumibles no se publican.")
            return self._consumibles
        por_guia = {}
        for clave, titulo, texto in filas:
            partes = str(clave or "").split("/")
            if len(partes) < 5:
                continue
            guia = str(partes[4])
            if guia.endswith("-leveling-tips"):
                contexto, banda = guia[:-len("-leveling-tips")], False
            elif guia.startswith("enchants-consumables-pve-"):
                contexto = guia[len("enchants-consumables-pve-"):]
                banda = "leveling" not in str(titulo or "").lower()
            else:
                continue
            lista = por_guia.setdefault((partes[2].upper(), partes[3], contexto), {})
            for ident in re.findall(r"forever/item=(\d+)", str(texto or "")):
                ident = int(ident)
                lista[ident] = lista.get(ident, True) and banda
        ids = {i for lista in por_guia.values() for i in lista}
        objetos = {entero(f["ID"]): f for f in self.f.filas("Item", ["ID", "ClassID", "SubclassID"]) if entero(f["ID"]) in ids}
        fichas = {entero(f["ID"]): f for f in self.f.filas(
            "ItemSparse", ["ID", "RequiredLevel", "ItemLevel"]) if entero(f["ID"]) in ids}
        prioridad = {"dps": 0, "tank": 1, "healer": 2}
        elegida = {}
        for (clase, espec, contexto), lista in sorted(por_guia.items()):
            consumibles = []
            for ident, banda in lista.items():
                objeto, ficha = objetos.get(ident), fichas.get(ident)
                if not objeto or not ficha or (entero(objeto["ClassID"]) or 0) != 0:
                    continue
                categoria = CONSUMIBLE_SUBCLASE.get(entero(objeto["SubclassID"]) or 0)
                nivel = entero(ficha["RequiredLevel"]) or min(60, entero(ficha["ItemLevel"]) or 1)
                if categoria:
                    consumible = {"i": ident, "c": categoria, "l": nivel}
                    if banda:
                        consumible["r"] = True
                    consumibles.append(consumible)
            if not consumibles:
                continue
            if (clase, espec) not in elegida or prioridad.get(contexto, 9) < prioridad.get(elegida[(clase, espec)], 9):
                elegida[(clase, espec)] = contexto
                self._consumibles[(clase, espec)] = sorted(consumibles, key=lambda c: (c["c"], c["l"], c["i"]))
        return self._consumibles

    def camp_features(self):
        """Mejoras de nivel 1 del campamento: nombre del cliente, profesión, beneficio y buffo incompatible."""
        ids = [item for item, _, _, _, _ in MEJORAS_CAMPAMENTO]
        fichas = {entero(f["ID"]): f for f in self.f.filas(
            "ItemSparse", ["ID", "Display_lang", "Display_lang_esES"]) if entero(f["ID"]) in ids}
        resultado = {}
        for item, skill, ingles, (beneficio_es, beneficio_en), conflicts in MEJORAS_CAMPAMENTO:
            ficha = fichas.get(item) or {}
            nombre_en = str(ficha.get("Display_lang") or ingles)
            resultado[item] = {
                "name": {"es": str(ficha.get("Display_lang_esES") or nombre_en), "en": nombre_en},
                "skill": skill,
                "buff": {"es": beneficio_es, "en": beneficio_en},
                "conflicts": conflicts,
                "o": "wowhead",
            }
        return resultado

    def class_guides(self):
        """Publica hechos estructurados de las guias de Wowhead, nunca sus textos editoriales."""
        contextos_rotacion = ("subida", "mazmorra", "tanque", "curacion")
        contextos_stats = ("mazmorra", "tanque", "curacion")
        rotaciones = self.f.filas("ext_wh_rotacion", ["clase", "espec", "contexto", "papel", "objetivo",
            "fase", "situacion", "nivel_min", "nivel_max", "lista", "orden", "mencion", "spell_id"])
        builds = self.f.filas("ext_wh_build", ["build_id", "clase", "espec", "titulo", "orden_en_seccion"])
        talentos = self.f.filas("ext_wh_talento_orden", ["build_id", "nivel", "talento_en", "talento_es",
            "node_id", "rango"])
        prioridades = self.f.filas("ext_wh_stat_prioridad", ["clase", "espec", "contexto", "variante", "lista",
            "orden", "estadistica"])

        por_clase = defaultdict(set)
        for fila in rotaciones + builds + prioridades:
            clase, espec = str(fila.get("clase") or "").upper(), str(fila.get("espec") or "")
            if clase in CLASES_GUIDA and espec:
                por_clase[clase].add(espec)

        clases = {token.lower(): (ident, token) for ident, token in self.clases().items()}
        pestanas = defaultdict(list)
        for fila in self.f.filas("TalentTab", ["Name_lang", "Name_lang_esES", "OrderIndex", "ClassMask"]):
            try:
                mascara = int(fila["ClassMask"] or 0)
            except (TypeError, ValueError):
                continue
            ingles = str(fila["Name_lang"] or "")
            if not ingles:
                continue
            espec = ingles.lower().replace(" ", "-")
            if espec == "feral-combat":
                espec = "feral"
            for clave, (ident, _) in clases.items():
                if mascara & (1 << (ident - 1)):
                    # OrderIndex empieza en 0: no vale «entero», que descarta el cero.
                    orden = fila["OrderIndex"]
                    pestanas[clave].append((999 if orden is None else int(orden), espec,
                        nombre_de({"en": fila["Name_lang"], "es": fila["Name_lang_esES"]})))
        for filas in pestanas.values():
            filas.sort(key=lambda f: (f[0], f[1]))
        nombres_pestana = {clase: {espec: nombre for _, espec, nombre in filas}
                           for clase, filas in pestanas.items()}
        orden_pestana = {clase: {espec: i for i, (_, espec, _) in enumerate(filas)}
                         for clase, filas in pestanas.items()}

        nombres_talento = {}
        for fila in self.f.filas("v_talentos", ["NodeID", "Name_enUS", "Name_esES"]):
            node = entero(fila["NodeID"])
            if node:
                nombres_talento[node] = nombre_de({"en": fila["Name_enUS"], "es": fila["Name_esES"]})

        rot_por_clase_espec = defaultdict(list)
        for fila in rotaciones:
            if fila["contexto"] in contextos_rotacion:
                rot_por_clase_espec[(str(fila["clase"] or "").upper(), fila["espec"])].append(fila)
        build_por_clase_espec = defaultdict(list)
        builds_todas = defaultdict(list)
        for fila in builds:
            builds_todas[(str(fila["clase"] or "").upper(), fila["espec"])].append(fila)
            if "level" in str(fila["titulo"] or "").lower():
                build_por_clase_espec[(str(fila["clase"] or "").upper(), fila["espec"])].append(fila)
        talentos_por_build = defaultdict(list)
        for fila in talentos:
            talentos_por_build[fila["build_id"]].append(fila)
        stats_por_clase_espec = defaultdict(list)
        for fila in prioridades:
            if fila["contexto"] in contextos_stats:
                stats_por_clase_espec[(str(fila["clase"] or "").upper(), fila["espec"])].append(fila)

        resultado, ids_hechizo, ids_objeto = {}, defaultdict(set), defaultdict(set)
        for clase in CLASES_GUIDA:
            specs = []
            especs = set(por_clase.get(clase, ()))
            if especs:
                especs.update(espec for c, espec in GUIAS_CURADAS if c == clase)
            for espec in sorted(especs):
                clave = (clase, espec)
                curada = GUIAS_CURADAS.get(clave)
                seccion = self._secciones_campamento().get(clave)
                camp = extraer_campamento(seccion[1]) if seccion else []
                rot = [] if curada else rot_por_clase_espec.get(clave, [])
                contexto = next((c for c in contextos_rotacion if any(f["contexto"] == c for f in rot)), None)
                listas = []
                if contexto:
                    grupos = defaultdict(list)
                    for fila in rot:
                        if fila["contexto"] == contexto and entero(fila["spell_id"]):
                            grupo = (fila["lista"], fila["papel"], fila["objetivo"], fila["fase"],
                                     fila["situacion"], fila["nivel_min"], fila["nivel_max"])
                            grupos[grupo].append(fila)
                    for (lista, papel, objetivo, fase, situacion, minimo, maximo), filas in sorted(
                            grupos.items(), key=lambda item: (item[0][0] is None, item[0][0] or 0,
                                tuple(str(v or "") for v in item[0][1:]))):
                        pasos = []
                        por_orden = defaultdict(list)
                        for fila in filas:
                            por_orden[fila["orden"]].append(fila)
                        for orden in sorted(por_orden, key=lambda v: (v is None, v or 0)):
                            menciones = sorted(por_orden[orden], key=lambda f: (f["mencion"] is None,
                                f["mencion"] or 0, entero(f["spell_id"]) or 0))
                            ids = list(dict.fromkeys(entero(f["spell_id"]) for f in menciones if entero(f["spell_id"])))
                            if ids:
                                ids_hechizo[clase].update(ids)
                                paso = {"id": ids[0]}
                                if len(ids) > 1:
                                    paso["also"] = ids[1:]
                                pasos.append(paso)
                        if not pasos:
                            continue
                        entrada = {"steps": pasos}
                        for campo, valor in (("role", papel), ("target", objetivo), ("phase", fase),
                                             ("situation", situacion), ("min", entero(minimo)),
                                             ("max", entero(maximo))):
                            if valor not in (None, ""):
                                entrada[campo] = valor
                        listas.append((lista if lista is not None else 999999, entrada))
                listas = [entrada for _, entrada in sorted(listas, key=lambda item: item[0])]

                candidatos = build_por_clase_espec.get(clave, [])
                build = min(candidatos, key=lambda f: (
                    "tank" in str(f["titulo"] or "").lower() and espec != "protection",
                    "talent build" not in str(f["titulo"] or "").lower(),
                    f["orden_en_seccion"] if f["orden_en_seccion"] is not None else 999999,
                    str(f["build_id"]))) if candidatos else None
                if curada and curada.get("build"):
                    elegidas = [f for f in builds_todas.get(clave, [])
                                if curada["build"].lower() in str(f["titulo"] or "").lower()]
                    if elegidas:
                        build = min(elegidas, key=lambda f: str(f["build_id"]))
                    else:
                        self.f._nota(f"{clase}/{espec}: no hay build «{curada['build']}»; se usa la de subida.")
                build_talentos = []
                if build:
                    for fila in sorted(talentos_por_build.get(build["build_id"], []),
                                       key=lambda f: (f["nivel"] is None, f["nivel"] or 0,
                                                      f["rango"] is None, f["rango"] or 0)):
                        nivel, node, rango = entero(fila["nivel"]), entero(fila["node_id"]), entero(fila["rango"])
                        if not (nivel and node and rango):
                            continue
                        nombre = nombres_talento.get(node, {})
                        respaldo = nombre_de({"en": fila["talento_en"], "es": fila["talento_es"]})
                        nombre = {idioma: nombre.get(idioma) or respaldo.get(idioma)
                                  for idioma in ("es", "en") if nombre.get(idioma) or respaldo.get(idioma)}
                        talento = {"lvl": nivel, "node": node, "rank": rango}
                        if nombre:
                            talento["name"] = nombre
                        build_talentos.append(talento)

                filas_stats = stats_por_clase_espec.get(clave, [])
                contexto_stats = next((c for c in contextos_stats if any(f["contexto"] == c for f in filas_stats)), None)
                stats = []
                if contexto_stats:
                    filas_stats = [f for f in filas_stats if f["contexto"] == contexto_stats]
                    variante = min({f["variante"] for f in filas_stats},
                                   key=lambda v: (v is not None, str(v or "").lower()))
                    filas_stats = [f for f in filas_stats if f["variante"] == variante]
                    lista_stats = min((f["lista"] for f in filas_stats if f["lista"] is not None), default=None)
                    filas_stats = [f for f in filas_stats if f["lista"] == lista_stats]
                    stats = list(dict.fromkeys(f["estadistica"] for f in sorted(filas_stats,
                        key=lambda f: (f["orden"] is None, f["orden"] or 0, str(f["estadistica"] or "")))
                        if f["estadistica"]))

                if curada:
                    contexto, contexto_stats = curada["context"], curada["statsContext"]
                    listas, stats = curada["rotation"], curada["stats"]
                    for lista in listas:
                        for paso in lista["steps"]:
                            ids_hechizo[clase].add(paso["id"])
                            ids_hechizo[clase].update(paso.get("alt", []))
                    ids_hechizo[clase].update(t["spell"] for t in curada["tips"] if "spell" in t)
                    for ids in curada["train"].values():
                        ids_hechizo[clase].update(ids)
                if not listas and not build_talentos and not stats:
                    continue
                spec = {"key": espec}
                nombre = (curada or {}).get("name") or nombres_pestana.get(clase.lower(), {}).get(espec)
                if nombre:
                    spec["name"] = nombre
                if contexto:
                    spec["context"] = contexto
                if listas:
                    spec["rotation"] = listas
                if build_talentos:
                    spec["talents"] = build_talentos
                if stats:
                    spec["stats"] = stats
                    spec["statsContext"] = contexto_stats
                if camp:
                    spec["camp"] = camp
                if curada:
                    spec["tips"], spec["train"] = curada["tips"], curada["train"]
                elif clave in self._guia_entrenar():
                    spec["train"] = self._guia_entrenar()[clave]
                    for ids in spec["train"].values():
                        ids_hechizo[clase].update(ids)
                if clave in self._guia_consumibles():
                    spec["consumables"] = self._guia_consumibles()[clave]
                    ids_objeto[clase].update(c["i"] for c in spec["consumables"])
                specs.append((orden_pestana.get(clase.lower(), {}).get(espec, 999), espec, spec))
            if specs:
                specs.sort(key=lambda item: (item[0], item[1]))
                resultado[clase] = {"o": "wowhead", "specs": [spec for _, _, spec in specs]}

        if ids_objeto:
            for fila in self.f.filas("ItemSparse", ["ID", "Display_lang", "Display_lang_esES"]):
                ident = entero(fila["ID"])
                nombre = nombre_de({"en": fila["Display_lang"], "es": fila["Display_lang_esES"]}) if ident else None
                for clase, ids in ids_objeto.items():
                    if nombre and ident in ids and clase in resultado:
                        resultado[clase].setdefault("items", {})[ident] = nombre
        if ids_hechizo:
            for fila in self.f.filas("SpellName", ["ID", "Name_lang", "Name_lang_esES"]):
                ident = entero(fila["ID"])
                if ident:
                    nombre = nombre_de({"en": fila["Name_lang"], "es": fila["Name_lang_esES"]})
                    if nombre:
                        for clase, ids in ids_hechizo.items():
                            if ident in ids and clase in resultado:
                                resultado[clase].setdefault("spells", {})[ident] = nombre
        return resultado

    def trainers(self):
        titulos = (self.e.archivo("instructores").get("entrenadores_conocidos") or {})
        if not publicable(titulos.get("o")):
            return {}
        resultado = defaultdict(set)
        for titulo, npcs in (titulos.get("por_titulo") or {}).items():
            clave = clave_instructor(titulo)
            if clave:
                resultado[clave].update(n for n in (entero(x) for x in npcs) if n)
        self.npcs_usados.update(n for lista in resultado.values() for n in lista)
        return {k: sorted(v) for k, v in resultado.items()}

    # -- vendedores y recetas

    def bag_vendors(self):
        """Bolsas de vendedor con reputación confirmadas en la guía de bolsas de Wowhead."""
        items_guia = {item for item, _, _ in self._guia_bolsas()}
        if not items_guia:
            return {}
        tipos = {}
        for fila in self.f.filas("Item", ["ID", "ClassID", "SubclassID"]):
            item = entero(fila["ID"])
            if item in items_guia:
                tipos[item] = (fila["ClassID"], fila["SubclassID"])
        fichas = {entero(f["ID"]): f for f in self.f.filas(
            "ItemSparse", ["ID", "Display_lang", "Display_lang_esES", "ContainerSlots", "RequiredLevel"])
            if entero(f["ID"]) in items_guia}
        facciones = {}
        for fila in self.f.filas("Faction", ["ID", "Name_lang", "Name_lang_esES"]):
            faccion = entero(fila["ID"])
            if faccion:
                facciones[faccion] = nombre_de({"en": fila["Name_lang"], "es": fila["Name_lang_esES"]})
        posiciones = defaultdict(list)
        for fila in self.f.filas("ar_v_npc_pos", ["npc_id", "zona_id", "x", "y", "origen"]):
            if entero(fila["npc_id"]) and entero(fila["zona_id"]):
                posiciones[entero(fila["npc_id"])].append(fila)
        zonas = None
        resultado = {}
        for fila in self.f.filas("v_vendedor_objeto", ["npc_id", "item_id", "coste_extra", "faccion_id",
                                                       "faccion", "reputacion_minima", "origen"]):
            npc, item = entero(fila["npc_id"]), entero(fila["item_id"])
            rep = entero(fila["reputacion_minima"])
            if not npc or not rep or item not in items_guia or tipos.get(item) != (1, 0):
                continue
            ficha = fichas.get(item) or {}
            slots = entero(ficha.get("ContainerSlots"))
            if not slots or slots < 14:
                continue
            if zonas is None:
                zonas = self.zones()
            lvl = None
            for pos in sorted(posiciones.get(npc, []), key=lambda r: (
                    FUENTES_PUBLICABLES.index(r["origen"]) if publicable(r["origen"]) else 99,
                    entero(r["zona_id"]) or 0)):
                mapa = self.mapas().get(entero(pos["zona_id"]))
                if mapa in zonas and zonas[mapa].get("min"):
                    lvl = zonas[mapa]["min"]
                    break
            lvl = lvl or entero(ficha.get("RequiredLevel"))
            coste = None
            for parte in str(fila["coste_extra"] or "").split(","):
                coincidencia = re.search(r"objeto:(\d+)x(\d+)", parte)
                if coincidencia:
                    coste = {"item": int(coincidencia.group(1)), "n": int(coincidencia.group(2))}
                    break
            faccion = entero(fila["faccion_id"])
            entrada = {"slots": slots, "npc": npc, "faction": faccion,
                       "factionName": facciones.get(faccion) or nombre_de({"es": fila["faccion"]}),
                       "rep": rep, "cost": coste, "lvl": lvl,
                       "name": nombre_de({"en": ficha.get("Display_lang"), "es": ficha.get("Display_lang_esES")}),
                       "o": "wowhead"}
            resultado.setdefault(item, entrada)
            self.npcs_usados.add(npc)
        return resultado

    # -- mazmorras y botín

    def _quests_de_mazmorra(self):
        """{map_id: [quest...]} de ext_quests cruzado con AreaTable; None si faltan esas tablas."""
        if (not {"quest_id", "zone_or_sort", "quest_level"} <= self.f.columnas("ext_quests")
                or not {"ID", "ContinentID"} <= self.f.columnas("AreaTable")):
            self.f._nota("Sin `ext_quests` o `AreaTable`: las mazmorras no llevan su lista de misiones.")
            return None
        continente = {}
        for fila in self.f.filas("AreaTable", ["ID", "ContinentID"]):
            area, mapa = entero(fila["ID"]), entero(fila["ContinentID"])
            if area and mapa:
                continente[area] = mapa
        misiones = defaultdict(list)
        for fila in self.f.filas("ext_quests", ["quest_id", "zone_or_sort", "quest_level"]):
            quest = entero(fila["quest_id"])
            mapa = continente.get(entero(fila["zone_or_sort"]))
            # Solo las misiones que ya están publicadas: las demás no tienen nombre ni dador.
            if quest and mapa and quest in self.quests_publicadas:
                misiones[mapa].append((entero(fila["quest_level"]) or 0, quest))
        return {mapa: [quest for _, quest in sorted(lista)] for mapa, lista in misiones.items()}

    def _misiones_mazmorra(self):
        if not hasattr(self, "_misiones_cache"):
            self._misiones_cache = (json.loads(MISIONES_MAZMORRA.read_text(encoding="utf-8"))
                                    if MISIONES_MAZMORRA.exists() else {})
        return self._misiones_cache

    def _objetivos_juego(self):
        """Objetivo oficial de cada misión (primer párrafo), respaldo de «qué hacer»."""
        if hasattr(self, "_objetivos_cache"):
            return self._objetivos_cache

        def limpio(texto):
            texto = re.sub(r"\$\d*[a-zA-Z]*\s*", "", (texto or "").split("\n")[0]).strip()
            return texto or None

        objetivos = {}
        for fila in self.f.filas("ar_v_mision", ["quest_id", "objetivo", "objetivo_idioma"]):
            if fila["objetivo_idioma"] == "es" and limpio(fila["objetivo"]):
                objetivos.setdefault(entero(fila["quest_id"]), {})["es"] = limpio(fila["objetivo"])
        for fila in self.f.filas("questie_quest", ["ID", "objectivesText"]):
            try:
                lineas = json.loads(fila["objectivesText"] or "[]")
            except ValueError:
                continue
            if lineas and limpio(lineas[0]):
                objetivos.setdefault(entero(fila["ID"]), {})["en"] = limpio(lineas[0])
        self._objetivos_cache = objetivos
        return objetivos

    def _trash_de(self, jefes, mapa=None):
        """Enemigos a vigilar de la guía cuyo diario tiene a alguno de estos jefes, y los de `map:<mapa>`."""
        diario = self._diario()
        guias = {v.get("guide") for k, v in diario.get("bosses", {}).items() if entero(k) in set(jefes)}
        lista = []
        for guia in sorted(g for g in guias if g) + ([f"map:{mapa}"] if mapa else []):
            for t in diario.get("trash", {}).get(guia, []):
                npc = entero(t.get("npc"))
                if npc and npc not in [x["npc"] for x in lista] and nombre_de(t):
                    lista.append({"npc": npc, "t": nombre_de(t)})
        return lista

    def _quests_wowhead_mazmorra(self, nombre_en):
        """Misiones de la mazmorra según la guía de Wowhead de todas las misiones de mazmorra
        (`ext_wh_mision_mazmorra`), cruzadas por nombre; solo las ya publicadas."""
        if not hasattr(self, "_wh_mazmorra"):
            self._wh_mazmorra = defaultdict(list)
            for fila in self.f.filas("ext_wh_mision_mazmorra", ["quest_id", "mazmorra", "nivel"]):
                quest = entero(fila["quest_id"])
                if quest and fila["mazmorra"]:
                    clave = re.sub(r"^the", "", normalizar(re.split(r" - | BRD| UBRS|:", str(fila["mazmorra"]))[0]))
                    clave = ALIAS_MAZMORRA_WH.get(clave, clave)
                    self._wh_mazmorra[clave].append((entero(fila["nivel"]) or 0, quest))
        if not nombre_en:
            return []
        clave = re.sub(r"^the", "", normalizar(re.split(r" - |:", nombre_en)[0]))
        lista = self._wh_mazmorra.get(clave) or self._wh_mazmorra.get(clave.rstrip("s")) or []
        return [q for _, q in sorted(lista) if q in self.quests_publicadas]

    def _jefes_wowdata(self):
        """Orden de los encuentros por mapa ({map_id: {nombre normalizado: orden}}), nivel de cada PNJ y
        nombre inglés de cada PNJ."""
        orden = defaultdict(dict)
        for fila in self.f.filas("DungeonEncounter", ["MapID", "OrderIndex", "Name_lang"]):
            mapa = entero(fila["MapID"])
            if mapa and fila["Name_lang"]:
                orden[mapa].setdefault(normalizar(fila["Name_lang"]), entero(fila["OrderIndex"]) or 0)
        nivel = {}
        for fila in self.f.filas("ext_npcs", ["npc_id", "max_level"]):
            npc = entero(fila["npc_id"])
            if npc:
                nivel[npc] = entero(fila["max_level"])
        ingles = {}
        for fila in self.f.filas("ext_npc_l10n", ["npc_id", "locale", "name"], "locale = 'enUS'"):
            if entero(fila["npc_id"]) and fila["name"]:
                ingles[entero(fila["npc_id"])] = fila["name"]
        return orden, nivel, ingles

    def _niveles_mazmorra(self):
        """{map_id: {hard, medium, at, easy}}: niveles de la guía de misiones de mazmorra de Wowhead."""
        guia = {}
        for fila in self.f.filas("mazmorra_clave", ["map_id", "guia_nombre"]):
            if entero(fila["map_id"]) and fila["guia_nombre"]:
                guia.setdefault(fila["guia_nombre"], entero(fila["map_id"]))
        resultado = {}
        for fila in self.f.filas("ext_wh_mazmorra_nivel", ["mazmorra"] + [c for c, _ in NIVELES_MAZMORRA]):
            mapa = guia.get(fila["mazmorra"])
            niveles = {clave: entero(fila[c]) for c, clave in NIVELES_MAZMORRA if entero(fila[c])}
            if mapa and len(niveles) == len(NIVELES_MAZMORRA) and mapa not in resultado:
                resultado[mapa] = niveles
        return resultado

    def _diario(self):
        if not hasattr(self, "_diario_cache"):
            self._diario_cache = (json.loads(DIARIO_JEFES.read_text(encoding="utf-8"))
                                  if DIARIO_JEFES.exists() else {"bosses": {}, "trash": {}})
        return self._diario_cache

    def _nombres_hechizo(self, ids):
        return {entero(f["ID"]): nombre_de({"en": f["Name_lang"], "es": f["Name_lang_esES"]})
                for f in self.f.filas("SpellName", ["ID", "Name_lang", "Name_lang_esES"]) if entero(f["ID"]) in ids}

    def boss_tips(self):
        datos = json.loads(ESTRATEGIAS.read_text(encoding="utf-8")) if ESTRATEGIAS.exists() else {}
        diario = self._diario().get("bosses", {})
        if not datos and not diario:
            self.f._nota("Sin estrategias ni diario de jefes: los jefes no llevan consejo.")
            return {}
        hechizos = self._nombres_hechizo({entero(a.get("spell")) for j in diario.values() for a in j.get("abilities", [])})
        resultado = {}
        for clave, valor in datos.items():
            npc = entero(clave)
            texto = nombre_de(valor)
            if npc and texto:
                resultado[npc] = {"tip": texto, "o": "deducido"}
                if valor.get("wing"):
                    resultado[npc]["wing"] = str(valor["wing"])
        for clave, valor in diario.items():
            npc = entero(clave)
            if not npc:
                continue
            entrada = resultado.setdefault(npc, {"o": "deducido"})
            if nombre_de(valor.get("tactic")):
                entrada["tactic"] = nombre_de(valor["tactic"])
            if valor.get("rare"):
                entrada["rare"] = True
            habilidades = []
            for a in valor.get("abilities", []):
                spell = entero(a.get("spell"))
                if spell and hechizos.get(spell) and spell not in [h["s"] for h in habilidades]:
                    habilidad = {"s": spell, "n": hechizos[spell]}
                    if nombre_de(a):
                        habilidad["t"] = nombre_de(a)
                    habilidades.append(habilidad)
            if habilidades:
                entrada["ab"] = habilidades
        # Los que comparten encuentro (Sneed y su trituradora, Moira con Dagran…) toman la misma ficha.
        for clave, valor in diario.items():
            principal = resultado.get(entero(clave))
            for otro in valor.get("also", []):
                otro = entero(otro)
                if principal and otro and "tactic" not in resultado.get(otro, {}):
                    resultado.setdefault(otro, {"o": "deducido"})["same"] = entero(clave)
        return resultado

    def dungeons(self):
        por_mapa = self._quests_de_mazmorra()
        orden, nivel, ingles = self._jefes_wowdata()
        niveles_guia = self._niveles_mazmorra()
        resultado = {}
        for d in self.e.datos("mazmorras"):
            mapa = entero(d.get("map_id"))
            if not mapa:
                continue
            entrada = {"o": d["o"], "kind": "raid" if d.get("tipo") == "banda" else "dungeon"}
            if nombre_de(d.get("nombre")):
                entrada["name"] = nombre_de(d["nombre"])
            if entero(d.get("nivel_min")):
                entrada["min"] = entero(d["nivel_min"])
            jefes = [n for n in (entero(x) for x in d.get("nivel_jefes") or []) if n]
            contenido = [n for n in (entero(x) for x in d.get("niveles_contenido_db2") or []) if n]
            niveles = jefes or contenido
            if niveles:
                entrada["range"] = {"min": min(min(niveles), 60), "max": min(max(niveles), 63)}
            e = d.get("entrada") or {}
            punto = self.punto(e.get("area"), e.get("x"), e.get("y")) if e else None
            if punto:
                entrada["entry"] = punto
                self._entradas_mazmorra[mapa] = punto
            jefes_lista = [n for n in (entero(x) for x in d.get("jefes") or []) if n]
            # En el orden de los encuentros del juego; los que no están (raros) van detrás, como venían.
            posicion = orden.get(mapa, {})
            jefes_lista.sort(key=lambda n: posicion.get(normalizar(ingles.get(n, "")), 10 ** 9))
            for jefe, siguiente in JEFES_COMPARTIDOS.get(mapa, []):
                if jefe not in jefes_lista and siguiente in jefes_lista:
                    jefes_lista.insert(jefes_lista.index(siguiente), jefe)
                    nivel.setdefault(jefe, nivel.get(siguiente))
            entrada["bosses"] = jefes_lista
            if any(nivel.get(n) for n in jefes_lista):
                entrada["blv"] = {n: nivel[n] for n in jefes_lista if nivel.get(n)}
            if mapa in niveles_guia:
                entrada["levels"] = niveles_guia[mapa]
            # Los jefes también van a npcs, para que tengan nombre.
            # Los raros del diario de la misma guía también son jefes (no siempre salen).
            diario = self._diario().get("bosses", {})
            guias = {diario[str(n)].get("guide") for n in entrada["bosses"] if str(n) in diario}
            for clave in sorted(diario, key=int):
                valor = diario[clave]
                if valor.get("rare") and valor.get("guide") in guias and int(clave) not in entrada["bosses"]:
                    entrada["bosses"].append(int(clave))
            self.npcs_usados.update(entrada["bosses"])
            trash = self._trash_de(entrada["bosses"], mapa)
            if trash:
                entrada["trash"] = trash
                self.npcs_usados.update(t["npc"] for t in trash)
            lista = list(por_mapa.get(mapa, [])) if por_mapa else []
            for quest in self._quests_wowhead_mazmorra(entrada.get("name", {}).get("en")):
                if quest not in lista:
                    lista.append(quest)
            if lista:
                entrada["quests"] = lista
                # «Qué hacer» es el objetivo oficial; la nota redactada (cómo cogerla, dónde está) va aparte.
                hacer, notas = {}, {}
                for q in lista:
                    objetivo = nombre_de(self._objetivos_juego().get(q))
                    nota = nombre_de(self._misiones_mazmorra().get(str(q)))
                    if objetivo.get("es") and objetivo.get("en"):
                        hacer[q] = objetivo
                        if nota:
                            notas[q] = nota
                    elif nota or objetivo:
                        hacer[q] = nota or objetivo
                if hacer:
                    entrada["qdo"] = hacer
                if notas:
                    entrada["qtip"] = notas
            resultado[mapa] = entrada
        return resultado

    def boss_loot(self):
        observado = defaultdict(dict)
        for tabla in ("obs_wdc_botin", "obs_botin"):
            for fila in self.f.filas(tabla, ["npc_id", "item_id", "veces", "muertes"]):
                npc, item = entero(fila["npc_id"]), entero(fila["item_id"])
                veces, muertes = entero(fila["veces"]), entero(fila["muertes"])
                if npc and item and veces and muertes and muertes >= MIN_MUERTES and item not in observado[npc]:
                    observado[npc][item] = round(100.0 * veces / muertes, 1)
        resultado = {}
        for j in self.e.datos("jefes_botin"):
            jefe = entero(j.get("jefe"))
            if not jefe:
                continue
            entrada = {"o": j["o"], "items": []}
            if entero(j.get("map_id")):
                entrada["map"] = entero(j["map_id"])
            pct = {}
            for b in j.get("botin") or []:
                item = entero(b.get("item_id"))
                if not item:
                    continue
                entrada["items"].append(item)
                if item in observado.get(jefe, {}):
                    pct[item] = observado[jefe][item]
                elif isinstance(b.get("prob"), (int, float)) and b["prob"] > 0:
                    pct[item] = round(float(b["prob"]), 1)
            entrada["items"].sort()
            if pct:
                entrada["pct"] = pct
            resultado[jefe] = entrada
        # Tabla de botín del servidor (origen forever): completa objetos y probabilidades. Solo lo que
        # merece la pena enseñar: verdes o mejores con un 1 % o más, y azules o mejores desde el 0,3 %.
        # De los objetos que manda el servidor no se sabe la calidad: valen las armas y armaduras con un 5 % o más.
        equipo = {entero(f["ID"]) for f in self.f.filas("Item", ["ID", "ClassID"]) if entero(f["ClassID"]) in (2, 4)}
        extra = defaultdict(list)
        for fila in self.f.filas("v_jefe_botin", ["npc_id", "item_id", "calidad", "probabilidad", "map_id"]):
            jefe, item = entero(fila["npc_id"]), entero(fila["item_id"])
            calidad, prob = entero(fila["calidad"]) or 0, fila["probabilidad"]
            if not (jefe and item and isinstance(prob, (int, float))):
                continue
            if fila["calidad"] is None and prob >= 5 and item in equipo:
                calidad = 2
            if (calidad >= 2 and prob >= 1) or (calidad >= 3 and prob >= 0.3):
                extra[jefe].append((-prob, item, entero(fila["map_id"])))
        for jefe, filas in extra.items():
            entrada = resultado.setdefault(jefe, {"o": "forever", "items": []})
            pct = entrada.setdefault("pct", {})
            for prob, item, mapa in sorted(filas)[:MAX_BOTIN_JEFE]:
                if item not in entrada["items"]:
                    entrada["items"].append(item)
                pct.setdefault(item, round(-prob, 1))
                if mapa and "map" not in entrada:
                    entrada["map"] = mapa
            entrada["items"].sort()
        # Último recurso: las tablas «jefe | botín» de las guías de mazmorra del corpus, para jefes sin nada.
        for jefe, items in self._botin_guias().items():
            if jefe not in resultado:
                resultado[jefe] = {"o": "wowhead", "items": sorted(items)[:MAX_BOTIN_JEFE]}
        return resultado

    def _botin_guias(self):
        """`{npc: {item}}` de las filas de tabla cuya primera celda es un solo PNJ y que citan objetos."""
        botin = defaultdict(set)
        if self.corpus is None:
            return botin
        try:
            filas = self.corpus.execute(
                "SELECT s.text FROM sections s WHERE s.guide_key LIKE 'icy-veins/mazmorras/%-guide' "
                "OR s.guide_key LIKE 'wowhead/%-dungeon-overview-location-rewards'").fetchall()
        except sqlite3.Error as error:
            self.f._nota(f"`corpus.sqlite` no se pudo leer ({error}): sin botín de las guías.")
            return botin
        for (texto,) in filas:
            for linea in str(texto).splitlines():
                celdas = [c for c in linea.strip().strip("|").split("|")] if linea.lstrip().startswith("|") else []
                if len(celdas) < 2:
                    continue
                npcs = set(re.findall(r"npcs?[=/](\d+)", celdas[0]))
                items = {int(i) for c in celdas[1:] for i in re.findall(r"items?[=/](\d+)", c)}
                if len(npcs) == 1 and items and not re.search(r"items?[=/]", celdas[0]):
                    botin[int(npcs.pop())].update(items)
        return botin

    # -- objetivos de misión

    def _fuentes_objetos(self, items, maximo=MAX_FUENTES):
        """Por objeto, de dónde sale: `{ drop, pct, seen, obj, vendor }`, con lo observado delante.

        `drop`, `obj` y `vendor` son listas de ids recortadas a MAX_FUENTES; `pct` es la
        probabilidad de cada PNJ de `drop` y `seen` los PNJ que ha visto soltar el colector.
        """
        if self._fuentes is None:
            tasas = {}
            for fila in self.f.filas("questie_drop_rate", ["item_id", "npc_id", "percent"]):
                if entero(fila["item_id"]) and entero(fila["npc_id"]):
                    tasas[(entero(fila["item_id"]), entero(fila["npc_id"]))] = float(fila["percent"] or 0)
            fuentes = defaultdict(lambda: defaultdict(list))
            for fila in self.f.filas("questie_item_drop", ["item_id", "source", "source_id"]):
                item, ident = entero(fila["item_id"]), entero(fila["source_id"])
                tipo = {"npc": "drop", "object": "obj", "vendor": "vendor"}.get(fila["source"])
                if item and ident and tipo:
                    fuentes[item][tipo].append(ident)
            observados = defaultdict(set)
            # Lo que el colector ha visto caer va delante, con su probabilidad si hay muertes suficientes.
            for tabla in ("obs_wdc_botin", "obs_botin"):
                for fila in self.f.filas(tabla, ["npc_id", "item_id", "veces", "muertes"]):
                    item, npc = entero(fila["item_id"]), entero(fila["npc_id"])
                    if not item or not npc or npc in observados[item]:
                        continue
                    observados[item].add(npc)
                    veces, muertes = entero(fila["veces"]) or 0, entero(fila["muertes"]) or 0
                    if muertes >= MIN_MUERTES:
                        tasas[(item, npc)] = round(100.0 * veces / muertes, 1)
                    else:
                        tasas.setdefault((item, npc), 0)
                    fuentes[item]["drop"].append(npc)
            self._fuentes = (tasas, fuentes, observados)
        tasas, fuentes, observados = self._fuentes
        resultado = {}
        for item in items:
            entrada = {}
            for tipo, ids in fuentes[item].items():
                ids = sorted(set(ids), key=lambda n: (n not in observados[item], -tasas.get((item, n), 0), n))[:maximo]
                entrada[tipo] = ids
                if tipo == "drop":
                    entrada["pct"] = {n: round(tasas[(item, n)], 1) for n in ids if tasas.get((item, n))}
                    entrada["seen"] = [n for n in ids if n in observados[item]]
            for campo, vacio in (("drop", []), ("pct", {}), ("seen", []), ("obj", []), ("vendor", [])):
                entrada.setdefault(campo, vacio)
            resultado[item] = entrada
        return resultado

    def _marcar_fuentes(self, fuente):
        for tipo in ("drop", "obj", "vendor"):
            self.lugares_usados.update((("object" if tipo == "obj" else "npc"), n) for n in fuente[tipo])

    def objectives(self):
        """Por misión, qué hay que conseguir o matar y de quién sale (QuestieDB: tablas questie_* y ext_*).

        `i` es la lista de objetos en el orden del juego, cada uno `{ id, drop = {npc}, obj = {objeto}, vendor }`
        con un máximo de MAX_FUENTES fuentes; `k` los PNJ a matar y `o` los objetos de mundo a usar.
        """
        orden = lambda r: (entero(r["quest_id"]) or 0, entero(r["position"]) or 0)
        filas = sorted(self.f.filas("ext_quest_objective_items", ["quest_id", "position", "item_id"]), key=orden)
        fuentes = self._fuentes_objetos({entero(f["item_id"]) for f in filas if entero(f["item_id"])})
        resultado = defaultdict(dict)
        for fila in filas:
            quest, item = entero(fila["quest_id"]), entero(fila["item_id"])
            if not quest or not item:
                continue
            entrada = {"id": item}
            for campo, valor in fuentes[item].items():
                if campo != "seen" and valor:
                    entrada[campo] = valor
            self._marcar_fuentes(fuentes[item])
            resultado[quest].setdefault("i", []).append(entrada)
        for tabla, columna, clave, tipo in (("ext_quest_objective_creatures", "npc_id", "k", "npc"),
                                            ("ext_quest_objective_objects", "object_id", "o", "object")):
            for fila in sorted(self.f.filas(tabla, ["quest_id", "position", columna]), key=orden):
                quest, ident = entero(fila["quest_id"]), entero(fila[columna])
                if quest and ident:
                    resultado[quest].setdefault(clave, []).append(ident)
                    self.lugares_usados.add((tipo, ident))
        return {q: {**v, "o": "questie"} for q, v in resultado.items()}

    def spots(self):
        """Dónde están los PNJ y objetos de los objetivos: un punto por mapa, en los 3 mapas con más apariciones."""
        nombres = {}
        for tabla, columna in (("ext_npc_l10n", "npc_id"), ("ext_object_l10n", "object_id")):
            tipo = "npc" if columna == "npc_id" else "object"
            for fila in self.f.filas(tabla, [columna, "locale", "name"]):
                ident = entero(fila[columna])
                idioma = {"enUS": "en", "esES": "es"}.get(fila["locale"])
                if ident and idioma and fila["name"] and (tipo, ident) in self.lugares_usados:
                    nombres.setdefault((tipo, ident), {})[idioma] = str(fila["name"])
        grupos = defaultdict(lambda: defaultdict(list))
        for fila in self.f.filas("questie_spawn", ["kind", "entity_id", "zone_id", "x", "y"]):
            clave = (fila["kind"], entero(fila["entity_id"]))
            # Las apariciones dentro de instancias llegan con coordenadas negativas: no sirven para el mapa.
            if (clave in self.lugares_usados and fila["x"] is not None and fila["y"] is not None
                    and 0 <= float(fila["x"]) <= 100 and 0 <= float(fila["y"]) <= 100):
                mapa = self.mapas().get(entero(fila["zone_id"]))
                if mapa:
                    grupos[clave][mapa].append((float(fila["x"]), float(fila["y"])))
        resultado = {}
        for (tipo, ident) in sorted(self.lugares_usados, key=lambda c: (c[0], c[1] or 0)):
            puntos = []
            for mapa, lista in sorted(grupos.get((tipo, ident), {}).items(), key=lambda kv: (-len(kv[1]), kv[0]))[:3]:
                cx = sum(p[0] for p in lista) / len(lista)
                cy = sum(p[1] for p in lista) / len(lista)
                # La aparición real más cercana al centro: el centro solo puede caer donde no hay ninguno.
                x, y = min(lista, key=lambda p: ((p[0] - cx) ** 2 + (p[1] - cy) ** 2, p))
                puntos.append({"m": mapa, "x": round(x / 100, 3), "y": round(y / 100, 3)})
            nombre = nombres.get((tipo, ident))
            if not puntos and not nombre:
                continue
            entrada = {"o": "questie"}
            if nombre:
                entrada["name"] = nombre
            if puntos:
                entrada["pos"] = puntos
            # Los objetos de mundo llevan la clave en negativo para no chocar con los PNJ.
            resultado[ident if tipo == "npc" else -ident] = entrada
        return resultado

    # -- servicios y nodos

    def services(self):
        resultado = defaultdict(list)
        for v in self.e.datos("servicios"):
            npc, servicio = entero(v.get("npc")), SERVICIOS.get(v.get("servicio"))
            if npc and servicio and servicio not in resultado[npc]:
                resultado[npc].append(servicio)
        self.npcs_usados.update(resultado)
        return {npc: sorted(lista) for npc, lista in resultado.items()}

    # -- libros

    def misiones_de_libro(self):
        """Título normalizado -> misiones de entrega en la biblioteca (una por libro, desde la 78000)."""
        titulos = {}
        for fila in self.f.filas("ar_v_mision", ["quest_id", "titulo"], "quest_id >= 78000"):
            titulos.setdefault(titulo_libro(fila["titulo"]), set()).add(entero(fila["quest_id"]))
        for fila in self.f.filas("questie_quest", ["ID", "name"], "ID >= 78000"):
            titulos.setdefault(titulo_libro(fila["name"]), set()).add(entero(fila["ID"]))
        return titulos

    def books(self):
        titulos = self.misiones_de_libro()
        nombres_es = {}
        for fila in self.f.filas("ar_v_objeto", ["item_id", "nombre", "origen"]):
            if fila["origen"] in ("db2", "juego") and fila["nombre"]:
                nombres_es[entero(fila["item_id"])] = str(fila["nombre"])
        vistos = {}
        for fila in self.f.filas("obs_wdc_libro", ["item_id", "map_id", "x", "y", "completo", "fecha"],
                                 "completo = 1"):
            libro = entero(fila["item_id"])
            if libro and entero(fila["map_id"]) and (libro not in vistos or str(fila["fecha"]) > vistos[libro][0]):
                vistos[libro] = (str(fila["fecha"]), {"m": entero(fila["map_id"]),
                                                     "x": round(float(fila["x"]), 3), "y": round(float(fila["y"]), 3)})
        niveles = {}
        for fila in self.f.filas("v_zona_niveles", ["area_id", "nivel_min", "nivel_max"]):
            if entero(fila["area_id"]) and entero(fila["nivel_min"]) and entero(fila["nivel_max"]):
                niveles[entero(fila["area_id"])] = {"min": entero(fila["nivel_min"]), "max": entero(fila["nivel_max"])}
        misiones = {}
        for fila in self.f.filas("ext_wh_libro_mision", ["libros", "quest_id", "item_id"]):
            quest = entero(fila["quest_id"])
            if quest:
                entrada = misiones.setdefault(quest, {"quest": quest, "books": entero(fila["libros"]), "rewards": []})
                if entero(fila["item_id"]) and entero(fila["item_id"]) not in entrada["rewards"]:
                    entrada["rewards"].append(entero(fila["item_id"]))
        lista_misiones = [misiones[q] for q in sorted(misiones)]
        for entrada in lista_misiones:
            entrada["rewards"].sort()
        resultado = {}
        for fila in self.f.filas("ext_wh_libro_ref", ["nombre", "area_id", "item_id", "objeto_mundo_id", "x", "y"]):
            libro = entero(fila["item_id"])
            if not libro:
                continue
            fuentes = {"wowhead"}
            entrada = {"name": {k: v for k, v in (("es", nombres_es.get(libro)), ("en", fila["nombre"])) if v}}
            if entero(fila["objeto_mundo_id"]):
                entrada["object"] = entero(fila["objeto_mundo_id"])
            if libro in vistos:
                entrada["pos"] = vistos[libro][1]
                fuentes.add("juego")
            else:
                punto = self.punto(fila["area_id"], fila["x"], fila["y"])
                if punto:
                    entrada["pos"] = punto
            if "pos" not in entrada:
                self.hueco("libro_pos", libro, entero(fila["area_id"]), "libro sin posición")
            if entero(fila["area_id"]) in niveles:
                entrada["zoneLvl"] = niveles[entero(fila["area_id"])]
            if lista_misiones:
                entrada["quests"] = lista_misiones
            if libro in nombres_es:
                fuentes.add("db2")
            entrega = MISION_LIBRO.get(libro)
            if not entrega:
                candidatas = (titulos.get(titulo_libro(nombres_es.get(libro)), set())
                              | titulos.get(titulo_libro(fila["nombre"]), set()))
                entrega = next(iter(candidatas)) if len(candidatas) == 1 else None
            if entrega:
                entrada["turnin"] = entrega
            entrada["o"] = origen_de(fuentes)
            resultado[libro] = entrada
        return resultado

    # -- zonas

    def zones(self):
        resultado = {}
        filas = self.f.filas("v_zona_niveles", ["area_id", "nombre", "nombre_en", "faccion", "es_mazmorra",
                                                "nivel_min", "nivel_max"])
        for fila in sorted(filas, key=lambda r: entero(r["area_id"]) or 0):
            area = entero(fila["area_id"])
            mapa = self.mapas().get(area)
            if not mapa:
                if area:
                    self.hueco("zona_mapa", area, area, "zona sin mapa de interfaz")
                continue
            if mapa in resultado or not entero(fila["nivel_min"]) or not entero(fila["nivel_max"]):
                continue
            entrada = {"min": entero(fila["nivel_min"]), "max": entero(fila["nivel_max"])}
            if fila["faccion"] in FACCIONES:
                entrada["faction"] = FACCIONES[fila["faccion"]]
            if entero(fila["es_mazmorra"]):
                entrada["dungeon"] = True
            nombre = {k: str(v) for k, v in (("es", fila["nombre"]), ("en", fila["nombre_en"])) if v}
            if nombre:
                entrada["name"] = nombre
            entrada["o"] = "deducido"
            resultado[mapa] = entrada
        return resultado

    def tablas(self):
        # El orden importa: npcs va después de todas las tablas que citan PNJ, y objects después de quests.
        return (("quests", "Quests.lua", self.quests),
                ("classSpells", "ClassSpells.lua", self.class_spells),
                ("campFeatures", "CampFeatures.lua", self.camp_features),
                ("classGuides", "ClassGuides.lua", self.class_guides),
                ("trainers", "Trainers.lua", self.trainers),
                ("dungeons", "Dungeons.lua", self.dungeons),
                ("bossLoot", "BossLoot.lua", self.boss_loot),
                ("bossTips", "BossTips.lua", self.boss_tips),
                ("services", "Services.lua", self.services),
                ("objectives", "Objectives.lua", self.objectives),
                ("spots", "Spots.lua", self.spots),
                ("objects", "Objects.lua", self.objects),
                ("bagVendors", "BagVendors.lua", self.bag_vendors),
                ("npcs", "Npcs.lua", self.npcs),
                ("books", "Books.lua", self.books),
                ("zones", "Zones.lua", self.zones))


# ---------------------------------------------------------------- validación

def validar(nombre, datos):
    errores = []

    def coordenadas(punto, donde):
        if not (isinstance(punto, dict) and isinstance(punto.get("m"), int)
                and 0 <= punto.get("x", -1) <= 1 and 0 <= punto.get("y", -1) <= 1):
            errores.append(f"{donde}: coordenadas fuera de 0-1 o sin mapa")

    def nivel(valor, donde, maximo=63):
        if valor is not None and not (isinstance(valor, int) and 1 <= valor <= maximo):
            errores.append(f"{donde}: nivel {valor!r} fuera de rango")

    for clave, entrada in datos.items():
        donde = f"{nombre}[{clave}]"
        if nombre == "classGuides":
            if (not isinstance(clave, str) or clave not in CLASES_GUIDA or not isinstance(entrada, dict)
                    or not publicable(entrada.get("o")) or not isinstance(entrada.get("specs"), list)):
                errores.append(f"{donde}: clave o entrada de guia no valida")
            for spec in entrada.get("specs", []) if isinstance(entrada, dict) else []:
                if not isinstance(spec, dict):
                    errores.append(f"{donde}: especializacion no valida")
                    continue
                for talento in spec.get("talents", []):
                    if (not isinstance(talento, dict) or not isinstance(talento.get("lvl"), int)
                            or isinstance(talento.get("lvl"), bool) or not 1 <= talento["lvl"] <= 60):
                        errores.append(f"{donde}: nivel de talento fuera de rango")
                for lista in spec.get("rotation", []):
                    for paso in lista.get("steps", []):
                        if not (isinstance(paso.get("note", ""), str) and isinstance(paso.get("alt", []), list)
                                and all(isinstance(i, int) for i in paso.get("alt", []))):
                            errores.append(f"{donde}: paso de rotación no válido")
                for consejo in spec.get("tips", []):
                    texto = consejo.get("text") if isinstance(consejo, dict) else None
                    if not (isinstance(texto, dict) and all(isinstance(texto.get(i), str) and texto[i]
                                                            for i in ("es", "en"))
                            and isinstance(consejo.get("lvl"), int) and 1 <= consejo["lvl"] <= 60
                            and isinstance(consejo.get("spell", 1), int)):
                        errores.append(f"{donde}: consejo no válido")
                for grupo, ids in spec.get("train", {}).items():
                    if grupo not in ("must", "optional", "solo") or not all(isinstance(i, int) for i in ids):
                        errores.append(f"{donde}: lista de instructor no válida")
                for mejora in spec.get("camp", []):
                    item = mejora.get("item") if isinstance(mejora, dict) else None
                    if (not isinstance(item, int) or isinstance(item, bool) or item not in NOMBRES_CAMPAMENTO
                            or ("avoid" in mejora and not isinstance(mejora["avoid"], bool))):
                        errores.append(f"{donde}: mejora de campamento no valida")
            continue
        if nombre in TABLAS_LISTA:
            if not isinstance(entrada, list):
                errores.append(f"{donde}: se esperaba una lista")
                continue
            if nombre == "classSpells":
                ids = [e.get("id") for e in entrada]
                if len(ids) != len(set(ids)):
                    errores.append(f"{donde}: hechizos repetidos")
                for e in entrada:
                    nivel(e.get("lvl"), donde, 60)
            continue
        if not isinstance(clave, int) or not isinstance(entrada, dict) or not entrada.get("o"):
            errores.append(f"{donde}: clave o entrada no válida")
            continue
        if entrada["o"] not in FUENTES_PUBLICABLES + FUENTES_RESPALDO:
            errores.append(f"{donde}: origen no publicable {entrada['o']!r}")
        nivel(entrada.get("lvl"), donde)
        nivel(entrada.get("req"), donde, 60)
        for punto in entrada.get("pos", []) if isinstance(entrada.get("pos"), list) else (
                [entrada["pos"]] if "pos" in entrada else []):
            coordenadas(punto, donde)
        if "entry" in entrada:
            coordenadas(entrada["entry"], donde)
        if nombre == "zones":
            nivel(entrada.get("min"), donde, 60)
            nivel(entrada.get("max"), donde, 60)
    return errores


# ---------------------------------------------------------------- principal

def version_tupla(texto):
    return tuple(int(n) for n in re.findall(r"\d+", str(texto or ""))[:3]) or (0,)


def novedades_pendientes(db):
    """Entradas de `novedades_addons.json` de wowdata para AllRounder posteriores a la última revisada."""
    ruta = Path(db).parent / "novedades_addons.json"
    if not ruta.exists():
        return []
    try:
        lista = json.loads(ruta.read_text(encoding="utf-8"))
        revisada = json.loads(NOVEDADES_REVISADAS.read_text(encoding="utf-8")).get("version") \
            if NOVEDADES_REVISADAS.exists() else None
    except ValueError:
        return [{"que": f"`{ruta.name}` no se puede leer"}]
    return [n for n in lista if isinstance(n, dict) and "AllRounder" in (n.get("addons") or [])
            and version_tupla(n.get("version")) > version_tupla(revisada)]


def generar(db, salida, informe, forzar=False, version=None, entrega=ENTREGA):
    if not db.exists():
        print(f"No existe la base de wowdata: {db}")
        return 2
    if version is None:
        archivo_version = db.parent.parent / "VERSION"
        version = archivo_version.read_text(encoding="utf-8").strip() if archivo_version.exists() else "desconocida"
    conexion = sqlite3.connect(db.resolve().as_uri() + "?mode=ro", uri=True)
    ruta_corpus = Path(db).parent / "corpus.sqlite"
    conexion_corpus = (sqlite3.connect(ruta_corpus.resolve().as_uri() + "?mode=ro", uri=True)
                       if ruta_corpus.exists() else None)
    try:
        generador = Generador(conexion, entrega, conexion_corpus)
        salida.mkdir(parents=True, exist_ok=True)
        informe.mkdir(parents=True, exist_ok=True)
        lineas = [f"# Informe de datos ({date.today().isoformat()}, wowdata {version})", ""]
        todo_bien = True
        for nombre, archivo, funcion in generador.tablas():
            datos = funcion()
            ruta = salida / archivo
            antes = entradas_previas(ruta, nombre)
            despues = len(datos)
            errores = validar(nombre, datos)
            motivo = None
            if errores:
                motivo = f"{len(errores)} errores de validación: " + "; ".join(errores[:5])
            elif antes and despues < antes * (1 - CAIDA_MAXIMA) and not forzar:
                motivo = f"cae de {antes} a {despues} entradas (más del {int(CAIDA_MAXIMA * 100)} %); usa --forzar"
            if motivo:
                todo_bien = False
                estado = f"**no escrita**: {motivo}"
            elif despues == 0:
                # Sin entradas y sin archivo previo (p. ej. falta la entrega): no se crea, pero no es un error.
                estado = "sin entradas; no se escribe"
            else:
                contenido = texto_lua(nombre, datos, version)
                cuerpo_previo = ruta.read_text(encoding="utf-8").split("\n", 1)[-1] if ruta.exists() else None
                # Solo se reescribe si cambian los datos, para no ensuciar el historial con la cabecera.
                if cuerpo_previo != contenido.split("\n", 1)[-1]:
                    ruta.write_text(contenido, encoding="utf-8", newline="\n")
                    estado = "escrita"
                else:
                    estado = "sin cambios"
            lineas.append(f"- `{nombre}` ({archivo}): {antes if antes is not None else 'nueva'} -> {despues}; {estado}.")
        lineas += ["", "## Avisos de lectura", ""] + [f"- {n}" for n in generador.f.notas or ["Ninguno."]]
        novedades = novedades_pendientes(db)
        if novedades:
            # Revisadas: se apunta la versión en tools/fuentes/novedades_revisadas.json.
            lineas += ["", f"## Novedades de wowdata sin aplicar ({len(novedades)})", ""] + [
                f"- {n.get('version', '?')} · {n.get('tipo', '?')} · `{n.get('tabla', '?')}`: {n.get('que', '')}"
                + (f" ({n['uso']})" if n.get("uso") else "") for n in novedades]
        orden = {tipo: i for i, tipo in enumerate(ORDEN_HUECOS)}
        huecos = sorted(generador.huecos, key=lambda h: (orden.get(h["tipo"], 99), str(h["id"])))[:TOPE_HUECOS]
        por_tipo = defaultdict(int)
        for h in generador.huecos:
            por_tipo[h["tipo"]] += 1
        lineas += ["", "## Huecos", ""] + [f"- {t}: {n}" for t, n in sorted(por_tipo.items())] + [
            f"- Enviados a huecos.json: {len(huecos)} (tope {TOPE_HUECOS})."]
        (informe / "informe-datos.md").write_text("\n".join(lineas) + "\n", encoding="utf-8", newline="\n")
        (informe / "huecos.json").write_text(json.dumps(huecos, ensure_ascii=False, indent=1) + "\n",
                                             encoding="utf-8", newline="\n")
        print("\n".join(lineas))
        return 0 if todo_bien else 1
    finally:
        conexion.close()
        if conexion_corpus:
            conexion_corpus.close()


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--db", type=Path, default=WOWDATA / "datos" / "wow.sqlite")
    parser.add_argument("--salida", type=Path, default=ROOT / "Data" / "Generated")
    parser.add_argument("--informe", type=Path, default=ROOT / "tools" / "salida")
    parser.add_argument("--entrega", type=Path, default=ENTREGA)
    parser.add_argument("--forzar", action="store_true", help="escribe aunque una tabla caiga más del 20 %%")
    args = parser.parse_args(argv)
    return generar(args.db, args.salida, args.informe, args.forzar, entrega=args.entrega)


if __name__ == "__main__":
    raise SystemExit(main())
