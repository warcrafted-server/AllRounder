#!/usr/bin/env python3
"""Genera Learn/Data/*.lua de hechizos, monturas, mascotas, talentos y ventajas de Legado,
con sus fuentes y PNJ, desde wow.sqlite. La base se abre siempre en solo lectura.

  python tools/generar_aprender.py --salida <carpeta>   genera en <carpeta>/Learn/Data
  python tools/generar_aprender.py --check              falla si algún Learn/Data/*.lua cambiaría
"""
import argparse
import json
import math
import re
import sqlite3
import sys
from collections import Counter, defaultdict
from datetime import date, datetime
from pathlib import Path
from urllib.parse import quote

RAIZ = Path(__file__).resolve().parents[1]
BD_POR_DEFECTO = RAIZ.parents[1] / "wowdata" / "datos" / "wow.sqlite"
CABECERA = "-- Generado por tools/generar_aprender.py; no editar."
NOMBRES = ["Npcs.lua", "Quests.lua", "Objects.lua", "ItemSources.lua", "ClassSpells.lua",
           "OtherSpells.lua", "Collect.lua", "Talents.lua", "Events.lua", "Meta.lua"]
TIPOS_COMPANERO = {"mount": 1, "pet": 2}
PRIORIDAD_POSICION = {"juego": 0, "wowhead": 1, "questie": 2, "externa": 3}
CATEGORIAS_OTROS = ("weapon", "riding", "quest", "portal", "hunterPet", "warlockPet")


def avisar(mensaje):
    print(f"aviso: {mensaje}", file=sys.stderr)


def cadena(valor):
    """Cadena Lua entre comillas, con escapes válidos en Lua 5.1."""
    texto = "" if valor is None else str(valor)
    partes = []
    for caracter in texto:
        if caracter == "\\":
            partes.append("\\\\")
        elif caracter == '"':
            partes.append('\\"')
        elif caracter == "\n":
            partes.append("\\n")
        elif caracter == "\r":
            partes.append("\\r")
        elif caracter == "\t":
            partes.append("\\t")
        elif ord(caracter) < 32 or ord(caracter) == 127:
            partes.append("\\%03d" % ord(caracter))
        else:
            partes.append(caracter)
    return '"' + "".join(partes) + '"'


def entero(valor):
    if valor is None:
        return 0
    try:
        return int(valor)
    except (TypeError, ValueError):
        return 0


def real(valor):
    try:
        numero = float(valor)
    except (TypeError, ValueError):
        return None
    return numero if math.isfinite(numero) else None


def decimal(valor):
    return f"{float(valor):.1f}"


def fecha_mtime(ruta):
    return datetime.fromtimestamp(ruta.stat().st_mtime).date().isoformat()


def archivo_lua(cuerpo):
    return f"{CABECERA}\nlocal _, AR = ...\nlocal NS = AR.Learn\nNS.Data = NS.Data or {{}}\n\n{cuerpo}"


def tabla_lua(nombre, filas):
    lineas = [f"NS.Data.{nombre} = {{"]
    for clave, valor in filas:
        lineas.append(f"  [{clave}] = {valor},")
    lineas.append("}")
    return "\n".join(lineas) + "\n"


def tabla_otros_hechizos(entradas):
    lineas = ["NS.Data.otherSpells = {"]
    for categoria in CATEGORIAS_OTROS:
        lineas.append(f"  [{cadena(categoria)}] = {{")
        for spell, datos in sorted(entradas.get(categoria, {}).items()):
            valores = [str(entero(datos.get("nivel"))), str(entero(datos.get("coste"))),
                       str(entero(datos.get("clase")))]
            campos = []
            if datos.get("t"):
                campos.append("t = {" + ", ".join(str(npc) for npc in datos["t"]) + "}")
            if datos.get("r"):
                campos.append("r = {" + ", ".join(
                    f"[{raza}] = {entero(nivel)}"
                    for raza, nivel in sorted(datos["r"].items())) + "}")
            if datos.get("c"):
                campos.append("c = " + str(entero(datos["c"])))
            if datos.get("item"):
                campos.append("item = " + str(entero(datos["item"])))
            if datos.get("b"):
                campos.append("b = {" + ", ".join(str(npc) for npc in datos["b"]) + "}")
            lineas.append(f"    [{spell}] = {{{', '.join([', '.join(valores)] + campos)}}},")
        lineas.append("  },")
    lineas.append("}")
    return "\n".join(lineas) + "\n"


# Equitación que pide cada montura -> facción, para los objetos que no limitan la raza.
EQUITACION_FACCION = {824: "A", 826: "A", 828: "A", 10907: "A", 825: "H", 10861: "H", 10906: "H", 18995: "H"}


def requisitos_companeros(con, collect, fuentes):
    """Añade a cada montura o mascota quién puede tenerla: facción, clases y razas (si solo la dan misiones)."""
    try:
        razas = con.execute("SELECT ID, PlayableRaceBit, Alliance FROM ChrRaces").fetchall()
        clases = {entero(i) for (i,) in con.execute("SELECT ID FROM ChrClasses")}
        objetos = {entero(i): fila for i, *fila in con.execute(
            "SELECT ID, AllowableRace, AllowableClass, RequiredAbility FROM ItemSparse")}
    except sqlite3.Error:
        return
    bits = {"A": 0, "H": 0}
    for _, bit, bando in razas:
        if entero(bit) is not None and 0 <= entero(bit) < 32 and entero(bando) in (0, 1):
            bits["AH"[entero(bando)]] |= 1 << entero(bit)
    mision_razas = {entero(q): {int(r) for r in str(v).split(",")} for q, v in con.execute(
        "SELECT quest_id, razas FROM v_mision_requisito WHERE razas IS NOT NULL")}
    for datos in collect.values():
        mascara, clase, equitacion = objetos.get(datos["item"], ("[-1, -1]", -1, 0))
        baja = json.loads(mascara or "[-1, -1]")[0] & 0xFFFFFFFF
        alianza, horda = bool(baja & bits["A"]), bool(baja & bits["H"])
        if alianza != horda:
            datos["fac"] = "A" if alianza else "H"
        elif entero(equitacion) in EQUITACION_FACCION:
            datos["fac"] = EQUITACION_FACCION[entero(equitacion)]
        permitidas = sorted(c for c in clases if entero(clase or -1) >> (c - 1) & 1)
        if permitidas and len(permitidas) < len(clases):
            datos["cls"] = permitidas
        misiones = [mision_razas.get(q) for q in datos["q"]]
        otras = fuentes.get(datos["item"]) or {}
        if misiones and all(misiones) and not any(otras.get(k) for k in ("v", "d", "o")):
            datos["razas"] = sorted(set().union(*misiones))


def tabla_collect(collect):
    lineas = ["NS.Data.collect = {"]
    for spell, datos in sorted(collect.items()):
        campos = [str(datos["tipo"]), str(datos["item"]), str(datos["nivel"]),
                  str(datos["habilidad"])]
        if datos["q"]:
            campos.append("q = {" + ", ".join(str(quest) for quest in datos["q"]) + "}")
        if datos.get("fac"):
            campos.append(f'fac = "{datos["fac"]}"')
        for clave in ("cls", "razas"):
            if datos.get(clave):
                campos.append(f"{clave} = {{" + ", ".join(map(str, datos[clave])) + "}")
        lineas.append(f"  [{spell}] = {{{', '.join(campos)}}},")
    lineas.append("}")
    return "\n".join(lineas) + "\n"


def _fila_nodo(nodo):
    campos = [f"node = {nodo['node']}", f"spell = {nodo['spell']}",
              f"tree = {nodo['tree']}", f"req = {nodo['req']}",
              f"max = {nodo['max']}"]
    if nodo.get("prev"):
        campos.append(f"prev = {nodo['prev']}")
    if nodo.get("cost"):
        campos.append(f"cost = {nodo['cost']}")
    if nodo.get("ch"):
        campos.append("ch = " + cadena(nodo["ch"]))
    # El cliente da el nombre del hechizo; estos dos son solo el respaldo.
    if nodo.get("es"):
        campos.append("es = " + cadena(nodo["es"]))
    if nodo.get("en"):
        campos.append("en = " + cadena(nodo["en"]))
    return "{" + ", ".join(campos) + "}"


def _tabla_nodos(nombre, por_clase):
    """Tabla de nodos agrupada: `nombre = { [clase] = { {campos}, ... }, ... }`."""
    lineas = [f"NS.Data.{nombre} = {{"]
    for clase, nodos in sorted(por_clase.items()):
        lineas.append(f"  [{clase}] = {{")
        lineas.extend(f"    {_fila_nodo(nodo)}," for nodo in nodos)
        lineas.append("  },")
    lineas.append("}")
    return "\n".join(lineas) + "\n"


def _tabla_lista_nodos(nombre, nodos):
    lineas = [f"NS.Data.{nombre} = {{"]
    lineas.extend(f"  {_fila_nodo(nodo)}," for nodo in nodos)
    lineas.append("}")
    return "\n".join(lineas) + "\n"


def tabla_arboles(nombre, arboles):
    return tabla_lua(nombre, [(clase, "{" + ", ".join(
        cadena(texto) for par in lista for texto in par) + "}")
        for clase, lista in sorted(arboles.items())])


def tabla_talentos(talentos):
    """Ramas y nodos de cada clase, más las ventajas de Legado con sus árboles."""
    lineas = ["NS.Data.legacyTrees = {"]
    texto = [cadena(valor) for par in talentos["legacyTrees"] for valor in par]
    lineas.append("  " + ", ".join(texto))
    lineas.append("}")
    partes = [
        tabla_arboles("talentTrees", talentos["trees"]),
        _tabla_nodos("talents", talentos["nodes"]),
        "\n".join(lineas),
        _tabla_lista_nodos("legacy", talentos["legacy"]),
    ]
    return "\n\n".join(parte.rstrip("\n") for parte in partes) + "\n"


def abrir_bd(ruta):
    uri = "file:" + quote(ruta.resolve().as_posix(), safe="/:") + "?mode=ro"
    return sqlite3.connect(uri, uri=True)


# ---------------------------------------------------------------------------
# Fuentes secundarias: Lua de terceros en un entorno vacío (sin io/os/require).

# ---------------------------------------------------------------------------
# Base de datos

def leer_recetas(con):
    rangos = {entero(spell) for fila in con.execute(
        "SELECT spell_id, spell_id_alternativo FROM v_profesion_rango") for spell in fila if spell}
    recetas = {}
    for prof, spell, req, item, craft in con.execute(
            "SELECT profesion_id, spell_id, habilidad_requerida, objeto_receta_id, objeto_id "
            "FROM v_receta ORDER BY profesion_id DESC"):
        spell = entero(spell)
        if spell not in rangos and entero(craft):
            recetas[spell] = {"prof": entero(prof), "req": entero(req), "item": entero(item), "craft": entero(craft)}
    return recetas


def leer_profesiones(con):
    salida = {}
    for profesion, nombre, nombre_en in con.execute(
            "SELECT profesion_id, nombre, nombre_en FROM v_profesion"):
        salida[entero(profesion)] = (nombre or nombre_en or "", nombre_en or nombre or "")
    return salida


def leer_instructores(con, recetas):
    filas = defaultdict(list)
    for npc, spell, coste, habilidad in con.execute(
            "SELECT npc_id, spell_id, coste, habilidad_req FROM v_entrenador_hechizo "
            "WHERE tipo = 'profession'"):
        spell = entero(spell)
        if spell in recetas:
            filas[spell].append((entero(npc), coste, habilidad))
    salida = {}
    for spell, valores in filas.items():
        salida[spell] = {
            "coste": moda([v[1] for v in valores]),
            "habReq": moda([v[2] for v in valores]),
            "npcs": sorted({v[0] for v in valores if v[0]}),
            "src": None,
        }
    return salida


def moda(valores):
    limpios = [entero(v) for v in valores if v is not None]
    if not limpios:
        return 0
    cuenta = Counter(limpios)
    maximo = max(cuenta.values())
    return min(valor for valor, veces in cuenta.items() if veces == maximo)


def clases_de_mascara(mascara):
    """Clases cuyo bit está puesto en ClassMask (la clase k es el bit 1<<(k-1))."""
    valor = entero(mascara)
    return [clase for clase in range(1, 12) if valor & (1 << (clase - 1))]


def leer_hechizos_clase(con):
    """Hechizos que enseñan los instructores de clase, sin los que son runas.

    Devuelve los hechizos por clase, los instructores por clase, los excluidos
    por runa y los niveles que difieren entre DB2 y nivel_req.
    """
    niveles = defaultdict(set)
    for mascara, spell, nivel in con.execute(
            "SELECT ClassMask, SpellID, Level FROM v_hechizos_instructor"):
        if nivel is None:
            continue
        for clase in clases_de_mascara(mascara):
            niveles[(clase, entero(spell))].add(entero(nivel))
    niveles = {clave: moda(valores) for clave, valores in niveles.items()}

    runas = set()
    for spell, filas, filas_runa in con.execute(
            "SELECT SpellID, COUNT(*), SUM(CASE WHEN AcquireMethod = 3 THEN 1 ELSE 0 END) "
            "FROM v_hechizos_clase GROUP BY SpellID"):
        if filas and filas == filas_runa:
            runas.add(entero(spell))

    filas = defaultdict(list)
    for npc, clase, spell, coste, nivel_req, nombre in con.execute(
            "SELECT npc_id, clase_id, spell_id, coste, nivel_req, hechizo "
            "FROM v_entrenador_hechizo WHERE tipo = 'class'"):
        clase, spell = entero(clase), entero(spell)
        if not clase or not spell:
            continue
        filas[(clase, spell)].append((entero(npc), coste, nivel_req, nombre))

    hechizos = defaultdict(dict)
    todos_instructores = defaultdict(set)
    excluidos = {}
    divergentes = []
    for (clase, spell), valores in sorted(filas.items()):
        todos_instructores[clase].update(v[0] for v in valores if v[0])
        if spell in runas:
            excluidos.setdefault(spell, str(valores[0][3] or ""))
            continue
        nivel_req = moda([v[2] for v in valores])
        nivel_db2 = niveles.get((clase, spell))
        nivel = nivel_db2 if nivel_db2 is not None else nivel_req
        if nivel_db2 is not None and any(v[2] is not None for v in valores) \
                and nivel_db2 != nivel_req:
            divergentes.append((clase, spell, str(valores[0][3] or ""), nivel_db2, nivel_req))
        hechizos[clase][spell] = (nivel, moda([v[1] for v in valores]))

    instructores = {clase: sorted(todos_instructores[clase])
                    for clase in sorted(hechizos)}
    return hechizos, instructores, excluidos, divergentes


def completar_habilidad(con, recetas, instructores):
    """Habilidad necesaria: la de `v_receta` es casi siempre 1, así que manda la del objeto
    de receta y después la del instructor. Si no se sabe, 0."""
    del_objeto = {entero(item): entero(rango) for item, rango in con.execute(
        "SELECT ID, RequiredSkillRank FROM ItemSparse")}
    for spell, datos in recetas.items():
        req = (del_objeto.get(datos["item"], 0)
               or instructores.get(spell, {}).get("habReq", 0)
               or (datos["req"] if datos["req"] > 1 else 0))
        datos["req"] = req


def leer_fabricacion(con, items):
    """Qué profesión fabrica cada montura o mascota. Entre varias recetas, la que tiene habilidad conocida
    y, si empatan, la de menor id."""
    recetas = leer_recetas(con)
    completar_habilidad(con, recetas, leer_instructores(con, recetas))
    salida = {}
    for spell, datos in sorted(recetas.items(), key=lambda par: (par[1]["req"] <= 0, par[0])):
        if datos["craft"] in items:
            salida.setdefault(datos["craft"], (datos["prof"], datos["req"]))
    return salida


def construir_fuentes(con, items, companeros=()):
    """Vendedores, botín, misiones y objetos del mundo de cada objeto que enseña algo."""
    items = {entero(item) for item in items if item}
    por_item = {item: {"v": {}, "d": {}, "q": set(), "o": set()} for item in sorted(items)}

    con.execute("DROP TABLE IF EXISTS temp.items_pedidos")
    con.execute("CREATE TEMP TABLE items_pedidos (item_id INTEGER PRIMARY KEY)")
    con.executemany("INSERT INTO items_pedidos (item_id) VALUES (?)", [(i,) for i in sorted(items)])

    def vendedor(datos, npc, precio):
        if datos["v"].get(entero(npc)) is None:
            datos["v"][entero(npc)] = None if precio is None else entero(precio)

    facciones_objeto = defaultdict(set)
    for item, tipo, npc, precio, mision, objeto, faccion in con.execute(
            "SELECT f.item_id, f.tipo, f.npc_id, f.precio, f.quest_id, f.objeto_id, f.faccion "
            "FROM v_objeto_fuente f JOIN items_pedidos i ON i.item_id = f.item_id"):
        datos = por_item[entero(item)]
        if npc and faccion:
            facciones_objeto[entero(npc)].add(faccion)
        if tipo == "vendedor" and npc:
            vendedor(datos, npc, precio)
        elif tipo == "botin" and npc:
            datos["d"].setdefault(entero(npc), None)
        elif tipo == "mision" and mision:
            datos["q"].add(entero(mision))
        elif tipo == "objeto" and objeto:
            datos["o"].add(entero(objeto))

    for npc, item, porcentaje in con.execute("SELECT npc_id, item_id, porcentaje FROM v_botin"):
        datos = por_item.get(entero(item))
        if datos:
            npc, valor = entero(npc), real(porcentaje)
            if datos["d"].setdefault(npc, None) is None and valor is not None:
                datos["d"][npc] = valor

    for npc, item, precio in con.execute("SELECT npc_id, item_id, precio FROM v_vendedor_objeto"):
        if entero(item) in por_item:
            vendedor(por_item[entero(item)], npc, precio)

    # Monturas y mascotas: v_companero trae el vendedor, la misión y el botín de cada objeto.
    for item, tipo, npc, mision, precio in companeros:
        datos = por_item.get(entero(item))
        if not datos:
            continue
        if tipo == "vendor" and npc:
            vendedor(datos, npc, precio)
        elif tipo == "drop" and npc:
            datos["d"].setdefault(entero(npc), None)
        elif tipo == "quest" and mision:
            datos["q"].add(entero(mision))

    salida = {}
    for item, datos in por_item.items():
        registro = {}
        if datos["v"]:
            registro["v"] = [valor for npc, precio in sorted(datos["v"].items()) for valor in (npc, precio or 0)]
        if datos["d"]:
            valores = []
            for npc, porcentaje in datos["d"].items():
                pct = -1 if porcentaje is None else int(math.floor(porcentaje * 10 + 0.5))
                if porcentaje and pct == 0:
                    pct = 1
                valores.append((pct, npc))
            valores.sort(key=lambda par: (-par[0], par[1]))
            registro["d"] = [valor for pct, npc in valores[:10] for valor in (npc, pct)]
            registro["dn"] = len(valores)
        if datos["q"]:
            registro["q"] = sorted(datos["q"])
        if datos["o"]:
            registro["o"] = sorted(datos["o"])
        if registro:
            salida[item] = registro
    return salida, facciones_objeto


def pct10(porcentaje):
    valor = real(porcentaje)
    if valor is None:
        return -1
    recortado = int(math.floor(valor * 10 + 0.5))
    if valor > 0 and recortado == 0:
        return 1
    return recortado


def leer_nombres(con, npcs, facciones_objeto):
    v_npc = {}
    for npc, nombre, idioma, nombre_en in con.execute(
            "SELECT npc_id, nombre, nombre_idioma, nombre_en FROM v_npc"):
        v_npc[entero(npc)] = (nombre, idioma, nombre_en)
    questie = {}
    for npc, faccion, nombre in con.execute(
            "SELECT ID, friendlyToFaction, name FROM questie_npc"):
        questie[entero(npc)] = (faccion, nombre)
    faccion_instructor = defaultdict(set)
    for npc, faccion in con.execute(
            "SELECT npc_id, faccion FROM v_profesion_instructor"):
        if faccion:
            faccion_instructor[entero(npc)].add(faccion)

    salida = {}
    for npc in sorted(npcs):
        nombre, idioma, nombre_en = v_npc.get(npc, (None, None, None))
        alterno = None
        if npc in questie and questie[npc][1]:
            alterno = str(questie[npc][1])

        if idioma == "en":
            es, en = nombre_en, nombre
        else:
            es, en = nombre, nombre_en
        es = es or nombre or nombre_en or alterno or ""
        en = en or nombre or nombre_en or alterno or ""

        faccion = None
        usar_fallback = True
        if npc in questie:
            valor = questie[npc][0]
            if valor in ("A", "H"):
                faccion, usar_fallback = valor, False
            elif valor == "AH":
                usar_fallback = False
        if usar_fallback:
            valores = set()
            fuentes_faccion = [faccion_instructor.get(npc, set()),
                               facciones_objeto.get(npc, set())]
            for origen in fuentes_faccion:
                for valor in origen:
                    if valor in ("A", "H"):
                        valores.add(valor)
                    elif valor == "Alianza":
                        valores.add("A")
                    elif valor == "Horda":
                        valores.add("H")
            if len(valores) == 1:
                faccion = next(iter(valores))

        salida[npc] = {"es": str(es), "en": str(en), "fac": faccion}
    return salida


def leer_posiciones(con, npcs):
    mapa = {}
    for area, ui_map, override in con.execute(
            "SELECT area_id, ui_map_id, is_override FROM ext_area_to_uimap"):
        area, ui_map = entero(area), entero(ui_map)
        if not area or not ui_map:
            continue
        if override or area not in mapa:
            mapa[area] = ui_map

    candidatas = defaultdict(list)
    for npc, zona, x, y, origen in con.execute(
            "SELECT npc_id, zona_id, x, y, origen FROM v_npc_pos"):
        npc = entero(npc)
        if npc not in npcs:
            continue
        zona = entero(zona)
        x, y = real(x), real(y)
        if zona not in mapa or x is None or y is None:
            continue
        candidatas[npc].append((PRIORIDAD_POSICION.get(origen, 9), zona, x, y))

    salida = {}
    for npc, valores in candidatas.items():
        valores.sort()
        _, _, x, y = valores[0]
        salida[npc] = (mapa[valores[0][1]], x, y)
    return salida


def leer_misiones(con, quests):
    misiones = {}
    for quest, titulo, idioma, nivel in con.execute(
            "SELECT quest_id, titulo, titulo_idioma, nivel FROM v_mision"):
        misiones[entero(quest)] = (titulo, idioma, entero(nivel))
    traducciones = defaultdict(dict)
    for quest, locale, nombre in con.execute(
            "SELECT quest_id, locale, name FROM ext_quest_l10n"):
        traducciones[entero(quest)][locale] = nombre
    questie = {}
    for quest, nombre in con.execute("SELECT ID, name FROM questie_quest"):
        if nombre:
            questie[entero(quest)] = str(nombre)

    if {"quest_id", "titulo"} <= _columnas(con, "ext_bnet_mision"):
        for quest, nombre in con.execute("SELECT quest_id, titulo FROM ext_bnet_mision"):
            if nombre:
                questie.setdefault(entero(quest), str(nombre))

    salida = {}
    for quest in sorted(quests):
        titulo, idioma, nivel = misiones.get(quest, (None, None, 0))
        es = None
        en = None
        if idioma == "en":
            en = titulo
            es = traducciones.get(quest, {}).get("esES")
        else:
            es = titulo
            en = traducciones.get(quest, {}).get("enUS")
        en = en or questie.get(quest)
        es = es or traducciones.get(quest, {}).get("esES")
        en = en or titulo
        es = es or titulo or en or ""
        salida[quest] = (str(es), str(en or ""), nivel)
    return salida


def leer_objetos(con, objetos):
    datos = {}
    for objeto, nombre, idioma, nombre_en in con.execute(
            "SELECT objeto_id, nombre, nombre_idioma, nombre_en FROM v_objeto_mundo"):
        datos[entero(objeto)] = (nombre, idioma, nombre_en)
    salida = {}
    for objeto in sorted(objetos):
        nombre, idioma, nombre_en = datos.get(objeto, (None, None, None))
        if idioma == "en":
            es, en = nombre_en, nombre
        else:
            es, en = nombre, nombre_en
        es = es or nombre or nombre_en or ""
        en = en or nombre or nombre_en or ""
        if es or en:
            salida[objeto] = (str(es), str(en))
    return salida


def dadores_de_misiones(con, misiones):
    if not misiones:
        return []
    marcas = ",".join("?" * len(misiones))
    return sorted({entero(npc) for npc, in con.execute(
        f"SELECT DISTINCT npc_id FROM v_mision_npc WHERE rol = 'dador' "
        f"AND quest_id IN ({marcas})", sorted(misiones)) if npc})


def es_portal(nombre, nombre_en):
    for texto in (nombre, nombre_en):
        texto = str(texto or "").lower()
        if "portal" in texto or "teleport" in texto or "teletransporte" in texto:
            return True
    return False


def mascaras_de_armas(con):
    """Máscara de clases de cada hechizo de arma según las tablas DB2."""
    mascaras = {}
    for spell, mascara in con.execute(
            "SELECT Mia.Spell, Mci.ClassMask FROM SkillLineAbility Mia "
            "JOIN SkillRaceClassInfo Mci ON Mci.SkillID = Mia.SkillLine"):
        spell, mascara = entero(spell), entero(mascara)
        if spell and mascara not in (0, -1):
            mascaras[spell] = mascaras.get(spell, 0) | mascara
    return mascaras


def leer_otros_hechizos(con):
    """Hechizos que no son de clase, por categoría, con sus datos de la base."""
    entradas = {categoria: {} for categoria in CATEGORIAS_OTROS}

    def filas_tipo(tipo):
        filas = defaultdict(list)
        for npc, spell, coste, nivel in con.execute(
                "SELECT npc_id, spell_id, coste, nivel_req FROM v_entrenador_hechizo "
                "WHERE tipo = ?", (tipo,)):
            filas[entero(spell)].append((entero(npc), entero(coste), entero(nivel)))
        return filas

    # Armas: clases según SkillLineAbility y SkillRaceClassInfo.
    mascaras_armas = mascaras_de_armas(con)
    for spell, valores in filas_tipo("weapon").items():
        entradas["weapon"][spell] = {
            "nivel": moda([v[2] for v in valores]),
            "coste": moda([v[1] for v in valores]),
            "c": mascaras_armas.get(spell, 0),
            "t": sorted({v[0] for v in valores if v[0]}),
        }

    # Equitación: solo lo que trae v_entrenador_hechizo.
    for spell, valores in filas_tipo("riding").items():
        entradas["riding"][spell] = {
            "nivel": moda([v[2] for v in valores]),
            "coste": moda([v[1] for v in valores]),
            "t": sorted({v[0] for v in valores if v[0]}),
        }

    # Hechizos de misión: nivel, clase y dadores de la misión.
    por_hechizo = defaultdict(lambda: {"misiones": set(), "niveles": [], "clases": []})
    for quest, spell, aprendido, nivel, nivel_req, clases in con.execute(
            "SELECT h.quest_id, h.spell_id, h.spell_id_aprendido, m.nivel, "
            "r.nivel_requerido, r.clases FROM v_mision_hechizo h "
            "LEFT JOIN v_mision m ON m.quest_id = h.quest_id "
            "LEFT JOIN v_mision_requisito r ON r.quest_id = h.quest_id "
            "WHERE h.origen = 'blizzard'"):
        spell = entero(aprendido) or entero(spell)
        if not spell:
            continue
        datos = por_hechizo[spell]
        if quest:
            datos["misiones"].add(entero(quest))
        nivel = entero(nivel_req) or entero(nivel)
        if nivel:
            datos["niveles"].append(nivel)
        for clase in str(clases or "").split(","):
            clase = entero(clase)
            if clase:
                datos["clases"].append(clase)
    for spell, datos in por_hechizo.items():
        entradas["quest"][spell] = {
            "nivel": moda(datos["niveles"]),
            "coste": 0,
            "clase": moda(datos["clases"]),
            "t": dadores_de_misiones(con, datos["misiones"]),
        }

    # Portales: todos los hechizos de portal/teletransporte que enseñan los PNJ.
    filas_portal = defaultdict(list)
    for npc, spell, coste, nivel, clase, nombre, nombre_en in con.execute(
            "SELECT npc_id, spell_id, coste, nivel_req, clase_id, hechizo, hechizo_en "
            "FROM v_entrenador_hechizo WHERE tipo = 'class'"):
        spell = entero(spell)
        if spell and es_portal(nombre, nombre_en):
            filas_portal[spell].append(
                (entero(npc), entero(coste), entero(nivel), entero(clase)))
    for spell, valores in filas_portal.items():
        entradas["portal"][spell] = {
            "nivel": moda([v[2] for v in valores]),
            "coste": moda([v[1] for v in valores]),
            "clase": moda([v[3] for v in valores]),
            "t": sorted({v[0] for v in valores if v[0]}),
        }

    # Mascota de cazador: la base manda y las bestias salen de lo observado.
    bestias_por_hechizo = defaultdict(list)
    for spell, npc, _ in con.execute(
            "SELECT h.spell_id, h.npc_id, d.nivel FROM obs_wdc_doma_habilidad h "
            "JOIN obs_wdc_doma d ON d.npc_id = h.npc_id "
            "ORDER BY d.nivel, h.npc_id, h.spell_id"):
        spell, npc = entero(spell), entero(npc)
        if not spell or not npc:
            continue
        if npc not in bestias_por_hechizo[spell]:
            bestias_por_hechizo[spell].append(npc)
    for spell, valores in filas_tipo("pet").items():
        entradas["hunterPet"][spell] = {
            "nivel": moda([v[2] for v in valores]),
            "coste": moda([v[1] for v in valores]),
            "t": sorted({v[0] for v in valores if v[0]}),
            "b": bestias_por_hechizo.get(spell, [])[:10],
        }

    # Grimorios de brujo: hechizo, objeto, nivel y precio directos.
    items_grimorio = set()
    for spell, item, nivel, precio in con.execute(
            "SELECT spell_id, item_id, nivel_requerido, precio FROM v_grimorio"):
        spell, item = entero(spell), entero(item)
        if not spell or not item:
            continue
        entradas["warlockPet"][spell] = {
            "nivel": entero(nivel),
            "coste": entero(precio),
            "item": item,
        }
        items_grimorio.add(item)

    npcs = set()
    for hechizos in entradas.values():
        for datos in hechizos.values():
            npcs.update(datos.get("t", []))
            npcs.update(datos.get("b", []))
    return {"entradas": entradas, "npcs": npcs, "items": items_grimorio}


def estadisticas_otros(entradas, posiciones, fuentes):
    datos = {"total": {}, "sin_profesor": {}, "sin_posicion": {}, "sin_nivel": {}}
    for categoria, hechizos in entradas.items():
        datos["total"][categoria] = len(hechizos)
        datos["sin_profesor"][categoria] = sum(
            1 for entrada in hechizos.values()
            if not entrada.get("t") and not entrada.get("b"))
        datos["sin_nivel"][categoria] = sum(
            1 for entrada in hechizos.values()
            if not entrada.get("nivel") and not entrada.get("r"))
        sin_posicion = 0
        for entrada in hechizos.values():
            npcs = set(entrada.get("t", [])) | set(entrada.get("b", []))
            item = entrada.get("item")
            if item:
                npcs.update(fuentes.get(item, {}).get("v", [])[0::2])
            if not any(npc in posiciones for npc in npcs):
                sin_posicion += 1
        datos["sin_posicion"][categoria] = sin_posicion
    grimorios = entradas["warlockPet"]
    datos["grimorios"] = len(grimorios)
    datos["grimorios_con"] = sum(1 for entrada in grimorios.values() if entrada.get("item"))
    mascota = entradas["hunterPet"]
    datos["mascota"] = len(mascota)
    datos["bestias_con"] = sum(1 for entrada in mascota.values() if entrada.get("b"))
    datos["total_global"] = sum(datos["total"].values())
    return datos


def es_objeto_obsoleto(nombre):
    """Objetos antiguos o de prueba que no deben enseñarse."""
    texto = str(nombre or "").lower()
    return "deprecated" in texto or "deptecated" in texto or "test" in texto \
        or bool(re.search(r"\bold\b", texto))


def leer_companeros(con):
    """Monturas y mascotas de v_companero, agrupadas por (tipo, hechizo).

    Devuelve las filas válidas y las descartadas: sin hechizo (no se pueden indexar)
    y con objeto obsoleto o de prueba.
    """
    filas = con.execute(
        "SELECT c.item_id, c.objeto, c.spell_id, c.tipo, c.nivel, c.habilidad, "
        "c.origen_tipo, c.npc_id, c.quest_id, c.precio, s.Display_lang "
        "FROM v_companero c LEFT JOIN ItemSparse s ON s.ID = c.item_id").fetchall()
    entradas = {}
    descartadas = {"sin_hechizo": [], "obsoletas": []}
    for (item, objeto, spell, tipo, nivel, habilidad, origen, npc, quest, precio,
         objeto_en) in filas:
        item, spell = entero(item), entero(spell)
        nombre = str(objeto or "")
        if not spell:
            descartadas["sin_hechizo"].append((item, nombre))
            continue
        if es_objeto_obsoleto(nombre) or es_objeto_obsoleto(objeto_en):
            descartadas["obsoletas"].append((item, nombre))
            continue
        if tipo not in TIPOS_COMPANERO:
            continue
        entradas.setdefault((tipo, spell), []).append(
            (item, nivel, habilidad, origen, npc, quest, precio))
    return entradas, descartadas


def datos_companeros(entradas, fuentes):
    """Una entrada de NS.Data.collect por hechizo, con el objeto que tenga fuentes."""
    collect = {}
    for (tipo, spell), filas in entradas.items():
        items = sorted({fila[0] for fila in filas})
        con_fuentes = [item for item in items if item in fuentes]
        item = con_fuentes[0] if con_fuentes else items[0]
        del_item = [fila for fila in filas if fila[0] == item]
        collect[spell] = {
            "tipo": TIPOS_COMPANERO[tipo],
            "item": item,
            "nivel": moda([fila[1] for fila in del_item]),
            "habilidad": moda([fila[2] for fila in del_item]),
            "q": sorted({entero(fila[5]) for fila in filas if fila[5]}),
        }
    return collect


def estadisticas_companeros(collect, descartadas, fuentes):
    def bloque(tipo):
        entradas = [datos for datos in collect.values() if datos["tipo"] == tipo]
        con = sum(1 for datos in entradas if datos["item"] in fuentes)
        return {"total": len(entradas), "con_origen": con,
                "sin_origen": len(entradas) - con}

    return {
        "monturas": bloque(1),
        "mascotas": bloque(2),
        "sin_hechizo": descartadas["sin_hechizo"],
        "obsoletas": descartadas["obsoletas"],
    }


def nombres_arboles_legado(con):
    """Nombre es/en de los árboles de Legado con que el cliente rotula las categorías."""
    nombres = {}
    for texto_en, texto_es in con.execute(
            "SELECT TagText_lang, TagText_lang_esES FROM GlobalStrings WHERE BaseTag IN "
            "('LEGACY_TREE_PROFESSIONS', 'LEGACY_TREE_ADVENTURE', 'LEGACY_TREE_PROGRESSION')"):
        etiqueta = str(texto_es or texto_en or "")
        if etiqueta:
            nombres[etiqueta.lower()] = (etiqueta, str(texto_en or etiqueta))
    return nombres


def orden_ramas_talento(con):
    """Orden de las ramas de cada clase según `TalentTab` (`OrderIndex`)."""
    orden = defaultdict(list)
    for nombre, classmask in con.execute(
            "SELECT Name_lang, ClassMask FROM TalentTab ORDER BY OrderIndex, ID"):
        for clase in clases_de_mascara(classmask):
            orden[clase].append(str(nombre or ""))
    return orden


def leer_talentos(con):
    """Talentos de Forever por clase y ventajas de Legado, con sus ramas.

    El nombre del talento es solo respaldo: el del hechizo y su descripción los da el cliente.
    """
    ramas = defaultdict(dict)
    nodos = defaultdict(list)
    descartados = 0
    for node, spell, clase, rama_es, rama_en, puntos, previo, maxr, cambio, es, en \
            in con.execute(
                "SELECT NodeID, SpellID, class_id, rama_es, rama_en, puntos_requeridos, "
                "talento_previo_node_id, max_rank, cambio, nombre_es, nombre_en "
                "FROM v_talentos_forever"):
        clase, node, spell = entero(clase), entero(node), entero(spell)
        if not clase or not node or not spell:
            descartados += 1
            continue
        # La rama se identifica por su nombre en inglés: TreeID es solo el árbol de la clase.
        clave = str(rama_en or rama_es or "")
        if not clave:
            descartados += 1
            continue
        ramas[clase][clave] = (str(rama_es or rama_en or ""), str(rama_en or rama_es or ""))
        nodos[clase].append({
            "node": node, "spell": spell, "rama": clave,
            "req": entero(puntos), "prev": entero(previo), "max": entero(maxr),
            "ch": str(cambio) if cambio in ("new", "changed") else "",
            "es": str(es or ""), "en": str(en or ""),
        })

    orden_tabs = orden_ramas_talento(con)
    arboles, ordenados = {}, {}
    for clase, por_rama in ramas.items():
        def posicion(par):
            nombre = par[1][1]
            for indice, tab in enumerate(orden_tabs.get(clase, [])):
                if nombre == tab or nombre.startswith(tab + " "):
                    return (indice, nombre)
            return (len(orden_tabs.get(clase, [])) + 1, nombre)

        lista = [clave for clave, datos in sorted(por_rama.items(), key=posicion)]
        indice = {clave: posicion + 1 for posicion, clave in enumerate(lista)}
        arboles[clase] = [por_rama[clave] for clave in lista]
        filas = nodos[clase]
        for fila in filas:
            fila["tree"] = indice[fila.pop("rama")]
        # Dentro de cada rama, por puntos requeridos y después por hechizo.
        filas.sort(key=lambda fila: (fila["tree"], fila["req"], fila["spell"], fila["node"]))
        ordenados[clase] = filas

    nombres = nombres_arboles_legado(con)
    ramas_legado = {}
    nodos_legado = []
    for tree, arbol, node, spell, es, en, maxr, coste, previo, puntos in con.execute(
            "SELECT tree_id, arbol, node_id, spell_id, nombre_es, nombre_en, rangos_max, "
            "coste_por_rango, previo_node_id, puntos_previos_requeridos FROM legado_ventaja"):
        tree, node, spell = entero(tree), entero(node), entero(spell)
        if not node or not spell:
            descartados += 1
            continue
        etiqueta = str(arbol or "")
        ramas_legado[tree] = nombres.get(etiqueta.lower(), (etiqueta, etiqueta))
        nodos_legado.append({
            "node": node, "spell": spell, "tree": tree,
            "req": entero(puntos), "prev": entero(previo), "max": entero(maxr),
            "cost": entero(coste), "es": str(es or ""), "en": str(en or ""),
        })
    lista = sorted(ramas_legado)
    indice = {tree: posicion for posicion, tree in enumerate(lista, 1)}
    for fila in nodos_legado:
        fila["tree"] = indice[fila["tree"]]
    nodos_legado.sort(key=lambda fila: (fila["tree"], fila["req"], fila["node"]))

    return {
        "trees": arboles, "nodes": ordenados,
        "legacyTrees": [ramas_legado[tree] for tree in lista],
        "legacy": nodos_legado, "descartados": descartados,
    }


def estadisticas_talentos(talentos):
    nodos = [fila for filas in talentos["nodes"].values() for fila in filas]
    return {
        "total": len(nodos),
        "por_clase": {clase: len(filas) for clase, filas in talentos["nodes"].items()},
        "ramas": sum(len(lista) for lista in talentos["trees"].values()),
        "con_previo": sum(1 for fila in nodos if fila["prev"]),
        "sin_nombre": sum(1 for fila in nodos if not (fila["es"] or fila["en"])),
        "nuevos": sum(1 for fila in nodos if fila["ch"] == "new"),
        "cambiados": sum(1 for fila in nodos if fila["ch"] == "changed"),
        "descartados": talentos["descartados"],
        "legado": len(talentos["legacy"]),
        "legado_ramas": len(talentos["legacyTrees"]),
        "legado_sin_nombre": sum(1 for fila in talentos["legacy"]
                                 if not (fila["es"] or fila["en"])),
    }


# ---------------------------------------------------------------------------
# Generación de archivos

EVENTOS_PNJS_FIJOS = {
    141: (13418, 13420, 13429, 13430, 13431, 13432, 13433, 13434, 13435, 13436,
          14961, 14962, 14963, 14964, 15124, 15125, 15732, 216902),
    324: (15353, 15354),
    201: (14480, 14481),
    263: (14844,),
}


def _columnas(con, tabla):
    try:
        return {str(fila[1]) for fila in con.execute(f"PRAGMA table_info({tabla})")}
    except sqlite3.Error:
        return set()


def _normalizar_evento(valor):
    numero = entero(valor)
    if numero == 264:
        numero = 263
    return numero or None


def _ids_de_lista(valor):
    if valor is None:
        return []
    if isinstance(valor, (list, tuple)):
        return [entero(v) for v in valor if entero(v)]
    return [int(texto) for texto in re.findall(r"\d+", str(valor)) if int(texto)]


def leer_eventos(con, npcs_usados, quests_usados, items_usados):
    """Fiestas del juego, PNJ, misiones y objetos ligados a cada una."""
    misiones_evento = defaultdict(set)
    columnas_mision = _columnas(con, "man_evento_mision")
    if {"holiday_id", "quest_id"} <= columnas_mision:
        for holiday, quest in con.execute("SELECT holiday_id, quest_id FROM man_evento_mision"):
            holiday, quest = _normalizar_evento(holiday), entero(quest)
            if holiday and quest:
                misiones_evento[quest].add(holiday)

    columnas_questie = _columnas(con, "questie_npc")
    candidatos = {}
    if "ID" in columnas_questie and ("questStarts" in columnas_questie or "questEnds" in columnas_questie):
        campos = ["ID"] + [campo for campo in ("questStarts", "questEnds") if campo in columnas_questie]
        for fila in con.execute(f"SELECT {', '.join(campos)} FROM questie_npc"):
            npc = entero(fila[0])
            if not npc:
                continue
            misiones = []
            for valor in fila[1:]:
                misiones.extend(_ids_de_lista(valor))
            if not misiones:
                continue
            holidays, valido = set(), True
            for quest in misiones:
                if quest not in misiones_evento:
                    valido = False
                    break
                holidays |= misiones_evento[quest]
            if valido and len(holidays) == 1:
                candidatos[npc] = next(iter(holidays))

    def apuntar_subnombre(npc, subnombre):
        if not subnombre:
            return
        texto = str(subnombre).replace("\xa0", " ").strip()
        bajo = texto.lower()
        if bajo == "smokywood pastures":
            candidatos[entero(npc)] = 141
        elif bajo.startswith("darkmoon faire"):
            candidatos[entero(npc)] = 263

    columnas_l10n = _columnas(con, "ext_npc_l10n")
    if {"npc_id", "sub_name"} <= columnas_l10n:
        for npc, subnombre in con.execute("SELECT npc_id, sub_name FROM ext_npc_l10n"):
            apuntar_subnombre(npc, subnombre)
    if "ID" in columnas_questie and "subName" in columnas_questie:
        for npc, subnombre in con.execute("SELECT ID, subName FROM questie_npc"):
            apuntar_subnombre(npc, subnombre)

    for holiday, npcs in EVENTOS_PNJS_FIJOS.items():
        for npc in npcs:
            candidatos[npc] = holiday

    event_npcs = {npc: holiday for npc, holiday in sorted(candidatos.items())
                  if npc in npcs_usados and holiday}

    event_npc_levels = {}
    columnas_ext_npcs = _columnas(con, "ext_npcs")
    if {"npc_id", "min_level"} <= columnas_ext_npcs:
        for npc, nivel in con.execute("SELECT npc_id, min_level FROM ext_npcs"):
            npc, nivel = entero(npc), entero(nivel)
            if npc in event_npcs and nivel > 0:
                event_npc_levels[npc] = nivel

    event_quests = {}
    for quest in sorted(quests_usados):
        holidays = misiones_evento.get(quest)
        if holidays:
            event_quests[quest] = min(holidays)

    event_items = {}
    columnas_item = _columnas(con, "ItemSparse")
    if "ID" in columnas_item and "RequiredHoliday" in columnas_item:
        for item, holiday in con.execute(
                "SELECT ID, RequiredHoliday FROM ItemSparse "
                "WHERE RequiredHoliday IS NOT NULL AND RequiredHoliday <> 0"):
            item, holiday = entero(item), _normalizar_evento(holiday)
            if item in items_usados and holiday:
                event_items[item] = holiday

    usados = set(event_npcs.values()) | set(event_quests.values()) | set(event_items.values())

    nombres_por_id = {}
    columnas_nombres = _columnas(con, "HolidayNames")
    if "ID" in columnas_nombres:
        idioma_en = "Name_lang" if "Name_lang" in columnas_nombres else "NULL"
        idioma_es = "Name_lang_esES" if "Name_lang_esES" in columnas_nombres else "NULL"
        for name_id, en, es in con.execute(
                f"SELECT ID, {idioma_en}, {idioma_es} FROM HolidayNames"):
            nombres_por_id[entero(name_id)] = (str(es or "") or str(en or ""), str(en or "") or str(es or ""))
    nombre_de_holiday = {}
    columnas_holidays = _columnas(con, "Holidays")
    if {"ID", "HolidayNameID"} <= columnas_holidays:
        for holiday, name_id in con.execute("SELECT ID, HolidayNameID FROM Holidays"):
            nombre_de_holiday[entero(holiday)] = entero(name_id)
    nombres_man = {}
    columnas_man = _columnas(con, "man_evento")
    if "holiday_id" in columnas_man and "nombre_en" in columnas_man:
        for holiday, nombre in con.execute("SELECT holiday_id, nombre_en FROM man_evento"):
            if nombre:
                nombres_man[_normalizar_evento(holiday)] = str(nombre)

    events = {}
    for holiday in sorted(usados):
        name_id = nombre_de_holiday.get(holiday, holiday)
        es, en = nombres_por_id.get(name_id, ("", ""))
        if not es and not en:
            en = nombres_man.get(holiday, "")
            es = en
        elif not es:
            es = en
        elif not en:
            en = es
        events[holiday] = (es, en)

    return {"events": events, "eventNpcs": event_npcs,
            "eventNpcLevels": event_npc_levels,
            "eventQuests": event_quests, "eventItems": event_items}


def _tabla_eventos(eventos):
    filas = [(holiday, "{" + cadena(nombres[0]) + ", " + cadena(nombres[1]) + "}")
             for holiday, nombres in sorted(eventos["events"].items())]
    partes = [tabla_lua("events", filas)]
    for nombre in ("eventNpcs", "eventNpcLevels", "eventQuests", "eventItems"):
        partes.append(tabla_lua(nombre, sorted(eventos[nombre].items())))
    return "\n".join(partes)


def campos_fuente(datos):
    campos = []
    for clave in ("v", "d", "q", "o"):
        if clave in datos:
            campos.append(f"{clave} = {{" + ", ".join(str(v) for v in datos[clave]) + "}")
            if clave == "d":
                campos.append(f"dn = {datos['dn']}")
    return "{" + ", ".join(campos) + "}"


def generar_contenidos(args):
    con = abrir_bd(args.db)
    try:
        profesiones = leer_profesiones(con)
        otros = leer_otros_hechizos(con)
        companeros, descartadas_companeros = leer_companeros(con)
        talentos = leer_talentos(con)

        filas_companeros = [(fila[0], fila[3], fila[4], fila[5], fila[6])
                            for filas in companeros.values() for fila in filas]
        items_companeros = {fila[0] for fila in filas_companeros}
        fuentes, facciones_objeto = construir_fuentes(
            con, set(otros["items"]) | items_companeros, filas_companeros)
        collect = datos_companeros(companeros, fuentes)
        requisitos_companeros(con, collect, fuentes)
        fabricacion = leer_fabricacion(con, {datos["item"] for datos in collect.values() if datos["item"]})
        hechizos_clase, instructores_clase, excluidos_runa, divergentes = leer_hechizos_clase(con)

        npcs = set(otros["npcs"])
        for datos in fuentes.values():
            npcs.update(datos.get("v", [])[0::2])
            npcs.update(datos.get("d", [])[0::2])
        for npcs_clase in instructores_clase.values():
            npcs.update(npcs_clase)
        nombres = leer_nombres(con, npcs, facciones_objeto)
        posiciones = leer_posiciones(con, npcs)

        quests, objetos = set(), set()
        for datos in fuentes.values():
            quests.update(datos.get("q", []))
            objetos.update(datos.get("o", []))
        for datos in collect.values():
            quests.update(datos["q"])
        misiones = leer_misiones(con, quests)
        objetos_datos = leer_objetos(con, objetos)
        items_usados = set(fuentes) | {datos["item"] for datos in collect.values() if datos["item"]}
        for hechizos in otros["entradas"].values():
            items_usados.update(datos["item"] for datos in hechizos.values() if datos.get("item"))
        eventos = leer_eventos(con, set(nombres), set(misiones), items_usados)
    finally:
        con.close()

    archivos = {}

    filas_npcs = []
    npcs_sin_posicion = 0
    for npc in sorted(nombres):
        datos = nombres[npc]
        valores = [cadena(datos["es"]), cadena(datos["en"])]
        posicion = posiciones.get(npc)
        if posicion:
            valores.append(cadena(datos["fac"]) if datos["fac"] else "nil")
            valores.extend([str(posicion[0]), decimal(posicion[1]), decimal(posicion[2])])
        else:
            npcs_sin_posicion += 1
            if datos["fac"]:
                valores.append(cadena(datos["fac"]))
        filas_npcs.append((npc, "{" + ", ".join(valores) + "}"))
    archivos["Npcs.lua"] = archivo_lua(tabla_lua("npcs", filas_npcs))

    archivos["Quests.lua"] = archivo_lua(tabla_lua("quests", [
        (quest, "{" + ", ".join([cadena(datos[0]), cadena(datos[1]), str(datos[2])]) + "}")
        for quest, datos in sorted(misiones.items())]))
    archivos["Objects.lua"] = archivo_lua(tabla_lua("objects", [
        (objeto, "{" + ", ".join([cadena(datos[0]), cadena(datos[1])]) + "}")
        for objeto, datos in sorted(objetos_datos.items())]))
    archivos["ItemSources.lua"] = archivo_lua(tabla_lua("itemSources", [
        (item, campos_fuente(datos)) for item, datos in sorted(fuentes.items())]))

    filas_hechizos = []
    for clase, hechizos in sorted(hechizos_clase.items()):
        valores = []
        for spell, (nivel, coste) in sorted(hechizos.items(),
                                            key=lambda par: (par[1][0], par[0])):
            valores.extend([str(spell), str(nivel), str(coste)])
        filas_hechizos.append((clase, "{" + ", ".join(valores) + "}"))
    filas_instructores_clase = [
        (clase, "{" + ", ".join(str(npc) for npc in npcs) + "}")
        for clase, npcs in sorted(instructores_clase.items())]
    archivos["ClassSpells.lua"] = archivo_lua(
        tabla_lua("classSpells", filas_hechizos) + "\n"
        + tabla_lua("classTrainers", filas_instructores_clase))

    archivos["OtherSpells.lua"] = archivo_lua(tabla_otros_hechizos(otros["entradas"]))
    archivos["Collect.lua"] = archivo_lua(
        tabla_collect(collect) + "\n"
        + tabla_lua("collectCraft", [(item, f"{{{prof}, {req}}}")
                                     for item, (prof, req) in sorted(fabricacion.items())]))
    archivos["Talents.lua"] = archivo_lua(tabla_talentos(talentos))
    archivos["Events.lua"] = archivo_lua(_tabla_eventos(eventos))

    profesiones_meta = ",\n".join(
        f"    [{prof}] = {{{cadena(profesiones[prof][0])}, {cadena(profesiones[prof][1])}}}"
        for prof in sorted({prof for prof, _ in fabricacion.values()}) if prof in profesiones)
    meta = (f"NS.Data.meta = {{\n"
            f"  generado = {cadena(date.today().isoformat())},\n"
            f"  base = {cadena(fecha_mtime(args.db))},\n"
            f"  hechizos = {sum(len(hechizos) for hechizos in hechizos_clase.values())},\n"
            f"  talentos = {estadisticas_talentos(talentos)['total']},\n"
            f"  legado = {len(talentos['legacy'])},\n"
            f"  profesiones = {{\n{profesiones_meta}\n  }},\n"
            f"}}\n")
    archivos["Meta.lua"] = archivo_lua(meta)

    tamanos = {nombre: len(contenido.encode("utf-8")) for nombre, contenido in archivos.items()}
    cobertura = escribir_cobertura(
        nombres, npcs_sin_posicion, len(objetos - set(objetos_datos)), hechizos_clase,
        instructores_clase, excluidos_runa, divergentes, tamanos,
        estadisticas_otros(otros["entradas"], posiciones, fuentes),
        estadisticas_companeros(collect, descartadas_companeros, fuentes),
        estadisticas_talentos(talentos))
    return archivos, cobertura


def escribir_cobertura(nombres, npcs_sin_posicion, objetos_sin_nombre, hechizos_clase,
                       instructores_clase, excluidos_runa, divergentes, tamanos,
                       estadisticas_otras, estadisticas_collect, estadisticas_tal):
    total = sum(tamanos.values())
    lineas = [
        "# Cobertura de los datos",
        "",
        "Generado por `tools/generar_aprender.py`. No editar a mano.",
        "",
    ]
    lineas.extend([
        "## Hechizos de clase",
        "",
        f"- Pares (clase, hechizo) conservados: {sum(len(hechizos) for hechizos in hechizos_clase.values())}.",
        f"- Excluidos por ser runas: {len(excluidos_runa)}.",
        "",
        "| Clase | Hechizos | Instructores |",
        "|---|---|---|",
    ])
    for clase in sorted(hechizos_clase):
        lineas.append(f"| {clase} | {len(hechizos_clase[clase])} | "
                      f"{len(instructores_clase.get(clase, []))} |")
    lineas.extend([
        "",
        "Hechizos cuyo nivel difiere entre `v_hechizos_instructor` y `nivel_req`:",
        "",
    ])
    if divergentes:
        for clase, spell, nombre, nivel_db2, nivel_req in sorted(divergentes):
            lineas.append(f"- {clase}/{spell}: {nombre} (DB2 {nivel_db2}, manual {nivel_req})")
    else:
        lineas.append("- No hay ninguno.")
    lineas.extend([
        "",
        "Excluidos por runa:",
        "",
    ])
    if excluidos_runa:
        for spell, nombre in sorted(excluidos_runa.items()):
            lineas.append(f"- {spell}: {nombre}")
    else:
        lineas.append("- No hay ninguno.")
    lineas.extend([
        "",
        "## Otros hechizos",
        "",
        f"- Hechizos en total: {estadisticas_otras['total_global']}.",
        f"- Grimorios de brujo con objeto conocido: {estadisticas_otras['grimorios_con']} "
        f"de {estadisticas_otras['grimorios']}.",
        f"- Habilidades de mascota con bestia que las enseña: "
        f"{estadisticas_otras['bestias_con']} de {estadisticas_otras['mascota']}.",
        "",
        "| Categoría | Hechizos | Sin profesor | Sin posición | Sin nivel |",
        "|---|---|---|---|---|",
    ])
    for categoria in CATEGORIAS_OTROS:
        lineas.append(f"| {categoria} | {estadisticas_otras['total'].get(categoria, 0)} | "
                      f"{estadisticas_otras['sin_profesor'].get(categoria, 0)} | "
                      f"{estadisticas_otras['sin_posicion'].get(categoria, 0)} | "
                      f"{estadisticas_otras['sin_nivel'].get(categoria, 0)} |")
    monturas = estadisticas_collect["monturas"]
    mascotas = estadisticas_collect["mascotas"]
    lineas.extend([
        "",
        "## Colección",
        "",
        f"- Monturas: {monturas['total']} (con origen conocido {monturas['con_origen']}, "
        f"sin origen {monturas['sin_origen']}).",
        f"- Mascotas: {mascotas['total']} (con origen conocido {mascotas['con_origen']}, "
        f"sin origen {mascotas['sin_origen']}).",
        f"- Filas descartadas por no tener hechizo: "
        f"{len(estadisticas_collect['sin_hechizo'])}.",
        f"- Filas descartadas por objeto obsoleto o de prueba: "
        f"{len(estadisticas_collect['obsoletas'])}.",
        "",
        "Objetos obsoletos o de prueba descartados:",
        "",
    ])
    if estadisticas_collect["obsoletas"]:
        for item, nombre in sorted(estadisticas_collect["obsoletas"]):
            lineas.append(f"- {item}: {nombre}")
    else:
        lineas.append("- No hay ninguno.")
    lineas.extend([
        "",
        "Filas sin hechizo descartadas (no se pueden indexar por hechizo):",
        "",
    ])
    if estadisticas_collect["sin_hechizo"]:
        for item, nombre in sorted(estadisticas_collect["sin_hechizo"]):
            lineas.append(f"- {item}: {nombre}")
    else:
        lineas.append("- No hay ninguna.")
    lineas.extend([
        "",
        "## Talentos",
        "",
        f"- Talentos de Forever: {estadisticas_tal['total']} en "
        f"{estadisticas_tal['ramas']} ramas.",
        f"- Con talento previo: {estadisticas_tal['con_previo']}.",
        f"- Marcados como nuevos: {estadisticas_tal['nuevos']}.",
        f"- Marcados como cambiados: {estadisticas_tal['cambiados']}.",
        f"- Sin nombre es/en de respaldo: {estadisticas_tal['sin_nombre']}.",
        f"- Ventajas de Legado: {estadisticas_tal['legado']} en "
        f"{estadisticas_tal['legado_ramas']} árboles "
        f"(sin nombre {estadisticas_tal['legado_sin_nombre']}).",
        f"- Nodos descartados por no tener id: {estadisticas_tal['descartados']}.",
        "",
        "| Clase | Talentos |",
        "|---|---|",
    ])
    for clase, total in sorted(estadisticas_tal["por_clase"].items()):
        lineas.append(f"| {clase} | {total} |")
    lineas.extend([
        "",
        "## PNJ",
        "",
        f"- PNJ referenciados: {len(nombres)}.",
        f"- PNJ sin posición: {npcs_sin_posicion}.",
        f"- Objetos de mundo sin nombre (fuera de `Objects.lua`): {objetos_sin_nombre}.",
        "",
        "## Tamaño de Data/",
        "",
    ])
    for nombre, tamano in sorted(tamanos.items()):
        lineas.append(f"- `{nombre}`: {tamano / 1024:.1f} KB")
    lineas.extend([
        f"- Total: {total / 1024:.1f} KB ({total} bytes).",
        f"- Por debajo de 2 MB: {'sí' if total < 2 * 1024 * 1024 else 'no'}.",
        "",
    ])
    return "\n".join(lineas)


def normalizar_para_comparar(nombre, contenido):
    if nombre != "Meta.lua":
        return contenido
    return "\n".join(linea for linea in contenido.splitlines()
                     if not linea.strip().startswith("generado ="))


def main():
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--db", type=Path, default=BD_POR_DEFECTO,
                        help=f"base SQLite (por defecto {BD_POR_DEFECTO})")
    parser.add_argument("--salida", type=Path, default=RAIZ,
                        help="carpeta donde escribir Learn/Data/ y docs/COBERTURA_APRENDER.md")
    parser.add_argument("--check", action="store_true",
                        help="no escribe; sale 1 si algún Learn/Data/*.lua cambiaría")
    args = parser.parse_args()

    if not args.db.is_file():
        print(f"No existe la base de datos: {args.db}", file=sys.stderr)
        return 2
    try:
        archivos, cobertura = generar_contenidos(args)
    except sqlite3.Error as exc:
        print(f"Error leyendo la base de datos: {exc}", file=sys.stderr)
        return 2

    salida = Path(args.salida)
    if args.check:
        cambios = []
        for nombre in NOMBRES:
            ruta = salida / "Learn" / "Data" / nombre
            if not ruta.is_file():
                cambios.append(nombre)
                continue
            existente = ruta.read_text(encoding="utf-8", errors="replace")
            if normalizar_para_comparar(nombre, existente) != \
                    normalizar_para_comparar(nombre, archivos[nombre]):
                cambios.append(nombre)
        if cambios:
            print("Cambiarían: " + ", ".join(cambios), file=sys.stderr)
            return 1
        print("Sin cambios.")
        return 0

    carpeta_datos = salida / "Learn" / "Data"
    carpeta_datos.mkdir(parents=True, exist_ok=True)
    for nombre in NOMBRES:
        (carpeta_datos / nombre).write_text(archivos[nombre], encoding="utf-8", newline="\n")
    (salida / "docs").mkdir(parents=True, exist_ok=True)
    (salida / "docs" / "COBERTURA_APRENDER.md").write_text(cobertura, encoding="utf-8", newline="\n")
    total = sum(len(contenido.encode("utf-8")) for contenido in archivos.values())
    print(f"Generados {len(archivos)} archivos en {carpeta_datos} ({total / 1024:.1f} KB).")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
