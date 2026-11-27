#!/usr/bin/env python3
"""Genera Data/Generated/*.lua desde la base de wowdata, en solo lectura.

El esquema y las reglas están en docs/DATOS.md: cada campo se lee de fuentes
publicables, nunca de Questie ni de su exportación.
"""
from __future__ import annotations

import argparse
import json
import re
import sqlite3
from collections import defaultdict
from datetime import date
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
WOWDATA = Path(r"C:\Users\msanc\Documents\Projectes\Wow\wowdata")
# Sin "forever": las tablas man_* de wowdata no tienen procedencia ni permiso de redistribución documentados.
FUENTES_PUBLICABLES = ("db2", "juego", "wowhead", "deducido")
TOPE_HUECOS = 1500
ORDEN_HUECOS = ("mision_dador", "npc_pos", "libro_pos", "zona_mapa")
CAIDA_MAXIMA = 0.20
BLOQUE = 500
MAX_POS = 5
FACCIONES = {"Alianza": "Alliance", "Horda": "Horde"}


# ---------------------------------------------------------------- Lua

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
        return "{ " + ", ".join(f"{k} = {lua(v)}" for k, v in value.items()) + " }"
    raise TypeError(f"Tipo no admitido en Lua: {type(value).__name__}")


def texto_lua(nombre, datos, version):
    lineas = [
        f"-- Generado por tools/generar_datos.py desde wowdata {version}. No editar a mano.",
        "-- Datos de juego de World of Warcraft (c) Blizzard Entertainment.",
        "local ADDON, AR = ...",
        "AR.Data = AR.Data or {}",
        f"AR.Data.{nombre} = {{}}",
        f"local t = AR.Data.{nombre}",
    ]
    claves = sorted(datos, key=lambda k: (isinstance(k, str), k))
    # Cada bloque va en su propia función: Lua 5.1 limita las constantes por función.
    for inicio in range(0, len(claves), BLOQUE):
        lineas.append("do local function bloque()")
        for clave in claves[inicio:inicio + BLOQUE]:
            lineas.append(f"  t{lua_key(clave)} = {lua(datos[clave])}")
        lineas.append("end bloque() end")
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


def entero(valor):
    try:
        numero = int(valor)
    except (TypeError, ValueError):
        return None
    return numero if numero > 0 else None


def origen_de(fuentes):
    for fuente in FUENTES_PUBLICABLES:
        if fuente in fuentes:
            return fuente
    return None


def publicable(origen):
    return origen in FUENTES_PUBLICABLES


# ---------------------------------------------------------------- generador

class Generador:
    def __init__(self, conexion):
        self.f = Fuente(conexion)
        self.huecos = []
        self._vistos = set()
        self._mapas = None
        self._clases = None
        self.npcs_usados = set()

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
            if fila["rol"] in roles and publicable(fila["origen"]):
                agregar(fila["quest_id"], roles[fila["rol"]], fila["npc_id"], fila["origen"])
        for fila in self.f.filas("obs_wdc_quest_recompensa", ["quest_id", "tipo", "item_id"]):
            campo = {"reward": "rewards", "choice": "choice"}.get(fila["tipo"])
            if campo:
                agregar(fila["quest_id"], campo, fila["item_id"], "juego")

        resultado = {}
        for quest, entrada in datos.items():
            if not any(c in entrada for c in ("name", "classes", "giver", "turnin")):
                continue
            for campo, valor in entrada.items():
                if isinstance(valor, list):
                    valor.sort()
            if "classes" in entrada and "giver" not in entrada:
                self.hueco("mision_dador", quest, None, "misión de clase sin dador conocido")
            self.npcs_usados.update(entrada.get("giver", []) + entrada.get("turnin", []))
            entrada["o"] = origen_de(fuentes[quest])
            resultado[quest] = entrada
        return resultado

    # -- PNJ

    def npcs(self):
        nombres = {}
        for fila in self.f.filas("obs_wdc_npc", ["npc_id", "nombre"]):
            if entero(fila["npc_id"]) and fila["nombre"]:
                nombres[entero(fila["npc_id"])] = str(fila["nombre"])
        posiciones = defaultdict(list)
        filas = self.f.filas("ar_v_npc_pos", ["npc_id", "zona_id", "x", "y", "origen"])
        filas.sort(key=lambda r: (FUENTES_PUBLICABLES.index(r["origen"]) if publicable(r["origen"]) else 99,
                                  entero(r["zona_id"]) or 0, r["x"] or 0, r["y"] or 0))
        for fila in filas:
            npc = entero(fila["npc_id"])
            if npc not in self.npcs_usados or not publicable(fila["origen"]) or len(posiciones[npc]) >= MAX_POS:
                continue
            punto = self.punto(fila["zona_id"], fila["x"], fila["y"])
            if punto and punto not in posiciones[npc]:
                posiciones[npc].append(punto)
        resultado = {}
        for npc in self.npcs_usados:
            entrada = {}
            if npc in nombres:
                entrada["name"] = {"es": nombres[npc]}
            if posiciones[npc]:
                entrada["pos"] = posiciones[npc]
            else:
                self.hueco("npc_pos", npc, None, "dador o entrega sin posición")
            if entrada:
                entrada["o"] = "juego" if npc in nombres else "wowhead"
                resultado[npc] = entrada
        return resultado

    # -- hechizos de instructor

    def class_spells(self):
        mejores = {}
        filas = self.f.filas("v_entrenador_hechizo", ["tipo", "clase_id", "spell_id", "hechizo", "hechizo_en",
                                                      "rango", "coste", "nivel_req", "origen"], "tipo = 'class'")
        for fila in filas:
            token = self.clases().get(entero(fila["clase_id"]))
            hechizo = entero(fila["spell_id"])
            if not token or not hechizo or not publicable(fila["origen"]):
                continue
            coste = int(fila["coste"] or 0)
            previo = mejores.get((token, hechizo))
            if previo and previo["cost"] <= coste:
                continue
            rango = re.match(r"Rank (\d+)$", str(fila["rango"] or ""))
            nombre = {k: str(v) for k, v in (("es", fila["hechizo"]), ("en", fila["hechizo_en"])) if v}
            entrada = {"id": hechizo, "lvl": entero(fila["nivel_req"]) or 1, "cost": coste}
            if rango:
                entrada["rank"] = int(rango.group(1))
            if nombre:
                entrada["name"] = nombre
            mejores[(token, hechizo)] = entrada
        resultado = defaultdict(list)
        for (token, _), entrada in mejores.items():
            resultado[token].append(entrada)
        for lista in resultado.values():
            lista.sort(key=lambda e: (e["lvl"], e["id"]))
        return dict(resultado)

    # -- libros

    def books(self):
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
        # El orden importa: npcs usa los PNJ que citan las misiones.
        # class_spells queda fuera: su única fuente es manual; el paso 2.1 la sustituye por una de DB2.
        return (("quests", "Quests.lua", self.quests), ("npcs", "Npcs.lua", self.npcs),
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
        if nombre == "classSpells":
            if not isinstance(clave, str) or not isinstance(entrada, list):
                errores.append(f"{donde}: se esperaba una lista por clase")
                continue
            ids = [e.get("id") for e in entrada]
            if len(ids) != len(set(ids)):
                errores.append(f"{donde}: hechizos repetidos")
            for e in entrada:
                nivel(e.get("lvl"), donde, 60)
            continue
        if not isinstance(clave, int) or not isinstance(entrada, dict) or not entrada.get("o"):
            errores.append(f"{donde}: clave o entrada no válida")
            continue
        if entrada["o"] not in FUENTES_PUBLICABLES:
            errores.append(f"{donde}: origen no publicable {entrada['o']!r}")
        nivel(entrada.get("lvl"), donde)
        nivel(entrada.get("req"), donde, 60)
        for punto in entrada.get("pos", []) if isinstance(entrada.get("pos"), list) else (
                [entrada["pos"]] if "pos" in entrada else []):
            coordenadas(punto, donde)
        if nombre == "zones":
            nivel(entrada.get("min"), donde, 60)
            nivel(entrada.get("max"), donde, 60)
    return errores


# ---------------------------------------------------------------- principal

def generar(db, salida, informe, forzar=False, version=None):
    if not db.exists():
        print(f"No existe la base de wowdata: {db}")
        return 2
    if version is None:
        archivo_version = db.parent.parent / "VERSION"
        version = archivo_version.read_text(encoding="utf-8").strip() if archivo_version.exists() else "desconocida"
    conexion = sqlite3.connect(db.resolve().as_uri() + "?mode=ro", uri=True)
    try:
        generador = Generador(conexion)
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
            elif despues == 0:
                motivo = "sin entradas"
            if motivo:
                todo_bien = False
                estado = f"**no escrita**: {motivo}"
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


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--db", type=Path, default=WOWDATA / "datos" / "wow.sqlite")
    parser.add_argument("--salida", type=Path, default=ROOT / "Data" / "Generated")
    parser.add_argument("--informe", type=Path, default=ROOT / "tools" / "salida")
    parser.add_argument("--forzar", action="store_true", help="escribe aunque una tabla caiga más del 20 %%")
    args = parser.parse_args(argv)
    return generar(args.db, args.salida, args.informe, args.forzar)


if __name__ == "__main__":
    raise SystemExit(main())
