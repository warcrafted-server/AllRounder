#!/usr/bin/env python3
"""Lee el registro y diagnóstico de SavedVariables de AllRounder."""
import argparse
from datetime import datetime
import os
from pathlib import Path
import sys

try:
    from lupa.lua51 import LuaRuntime
except ImportError as error:
    raise SystemExit("Falta lupa.lua51; instala el paquete lupa para leer SavedVariables.") from error


def guardar_entrada(lua, valor):
    if not hasattr(valor, "items"):
        return valor
    pares = list(valor.items())
    if all(isinstance(k, int) for k, _ in pares):
        return [guardar_entrada(lua, v) for _, v in sorted(pares)]
    return {str(k): guardar_entrada(lua, v) for k, v in pares}


def leer(ruta):
    lua = LuaRuntime(unpack_returned_tuples=True)
    ejecutar = lua.eval("function(source) local fn, err = loadstring(source); if not fn then error(err) end; local env = {}; setfenv(fn, env); fn(); return env.AllRounderDB end")
    contenido = ruta.read_text(encoding="utf-8-sig")
    tabla = ejecutar(contenido)
    return guardar_entrada(lua, tabla) if tabla is not None else None


def encontrar(ruta_sv=None):
    if ruta_sv:
        ruta = Path(ruta_sv)
        return [ruta] if ruta.is_file() else []
    base = Path(os.environ.get("ALLROUNDER_WTF", r"C:/Wow/World of Warcraft/_forever_/WTF"))
    directorio = base / "Account"
    return sorted((p for cuenta in directorio.glob("*")
                   for p in (cuenta / "SavedVariables").glob("AllRounder*.lua")
                   if p.name in ("AllRounder.lua", "AllRounderDev.lua")),
                  key=lambda p: p.stat().st_mtime, reverse=True)


def valor_legible(value, indent=0):
    if isinstance(value, dict):
        if not value:
            return "{}"
        lineas = []
        for clave in sorted(value, key=str):
            lineas.append(" " * (indent + 2) + f"{clave}: {valor_legible(value[clave], indent + 2)}")
        return "{\n" + "\n".join(lineas) + "\n" + " " * indent + "}"
    if isinstance(value, list):
        return "[" + ", ".join(valor_legible(v, indent) for v in value) + "]"
    return repr(value)


def main(argv=None):
    for salida in (sys.stdout, sys.stderr):
        salida.reconfigure(encoding="utf-8", errors="replace")
    parser = argparse.ArgumentParser(description="Muestra el registro guardado por AllRounder.")
    parser.add_argument("--ultimas", type=int, default=50)
    parser.add_argument("--nivel", choices=("debug", "info", "warn", "error"))
    parser.add_argument("--diag", action="store_true")
    parser.add_argument("--sv", metavar="RUTA")
    args = parser.parse_args(argv)
    if args.ultimas < 0:
        parser.error("--ultimas no puede ser negativo")
    rutas = encontrar(args.sv)
    if not rutas:
        print("No se encontró AllRounder.lua ni AllRounderDev.lua en SavedVariables.", file=sys.stderr)
        return 1
    ruta = rutas[0]
    try:
        db = leer(ruta)
    except Exception as error:
        print(f"No se pudo leer {ruta}: {error}", file=sys.stderr)
        return 1
    fecha = datetime.fromtimestamp(ruta.stat().st_mtime).astimezone().strftime("%Y-%m-%d %H:%M:%S %Z")
    print(f"Archivo: {ruta}\nModificado: {fecha}")
    if not isinstance(db, dict):
        print("El archivo no contiene datos AllRounderDB.", file=sys.stderr)
        return 1
    if args.diag:
        diag = db.get("diag")
        if not diag:
            print("No hay datos de diagnóstico.", file=sys.stderr)
            return 1
        print(valor_legible(diag))
        return 0
    entradas = db.get("log") or []
    if args.nivel:
        entradas = [entrada for entrada in entradas if entrada.get("lvl") == args.nivel]
    entradas = entradas[-args.ultimas:] if args.ultimas else []
    if not entradas:
        print("No hay entradas de registro que mostrar.", file=sys.stderr)
        return 1
    for entrada in entradas:
        try:
            momento = datetime.fromtimestamp(entrada.get("t", 0)).astimezone().strftime("%Y-%m-%d %H:%M:%S")
        except (ValueError, TypeError, OSError):
            momento = "fecha desconocida"
        print(f"{momento} {entrada.get('lvl', '?').upper():5} {entrada.get('mod', '?')}: {entrada.get('msg', '')}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
