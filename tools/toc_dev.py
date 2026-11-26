#!/usr/bin/env python3
"""Genera AllRounderDev.toc a partir del TOC principal."""
import argparse
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def generar():
    lineas = (ROOT / "AllRounder.toc").read_text(encoding="utf-8").splitlines()
    salida = []
    for linea in lineas:
        # Sin identificador de CurseForge para que su aplicación no actualice encima del repositorio.
        if linea.startswith("## X-Curse-Project-ID:"):
            continue
        if linea.startswith("## Title:"):
            linea = "## Title: AllRounder (dev)"
        elif linea.startswith("## Version:"):
            linea = linea.rstrip() + "-dev"
        elif linea.startswith("## IconTexture:"):
            linea = linea.replace("AddOns/AllRounder/", "AddOns/AllRounderDev/")
        salida.append(linea)
    return "\n".join(salida) + "\n"


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    destino = ROOT / "AllRounderDev.toc"
    esperado = generar()
    if args.check:
        if not destino.exists() or destino.read_text(encoding="utf-8") != esperado:
            print("AllRounderDev.toc no está actualizado")
            return 1
        return 0
    destino.write_text(esperado, encoding="utf-8", newline="\n")
    print("Generado AllRounderDev.toc")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
