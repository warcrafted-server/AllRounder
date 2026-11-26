#!/usr/bin/env python3
"""Genera las notas de publicación a partir de docs/notas/X.Y.Z.md."""
import argparse
from pathlib import Path
import re
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
NOTAS = ROOT / "docs" / "notas"
IDIOMAS = ("English", "Español")


def clave(version):
    return tuple(int(parte) for parte in version.split("."))


def leer(version):
    ruta = NOTAS / f"{version}.md"
    if not ruta.is_file():
        raise ValueError(f"falta docs/notas/{version}.md")
    lineas = ruta.read_text(encoding="utf-8").splitlines()
    titulo = re.fullmatch(r"# (\d+\.\d+\.\d+) \((\d{4}-\d{2}-\d{2})\)", lineas[0] if lineas else "")
    if not titulo or titulo.group(1) != version:
        raise ValueError(f"docs/notas/{version}.md debe empezar por '# {version} (AAAA-MM-DD)'")
    secciones = {}
    actual = None
    for linea in lineas[1:]:
        if linea.startswith("## "):
            actual = linea[3:].strip()
            secciones[actual] = []
        elif actual:
            secciones[actual].append(linea)
    for idioma in IDIOMAS:
        if idioma not in secciones:
            raise ValueError(f"docs/notas/{version}.md no tiene la sección '## {idioma}'")
        secciones[idioma] = "\n".join(secciones[idioma]).strip()
    return titulo.group(2), secciones


def generar(version):
    leidas = {version: leer(version)}
    tags = subprocess.run(["git", "tag", "--list", "v*"], cwd=ROOT,
                          capture_output=True, text=True)
    if tags.returncode:
        raise ValueError("no se pudieron leer los tags de git")
    anteriores = [m.group(1) for t in tags.stdout.splitlines()
                  if (m := re.fullmatch(r"v(\d+\.\d+\.\d+)", t)) and clave(m.group(1)) < clave(version)]
    minimo = max(map(clave, anteriores)) if anteriores else None
    versiones = []
    for path in NOTAS.glob("*.md"):
        candidata = path.stem
        if re.fullmatch(r"\d+\.\d+\.\d+", candidata) and clave(candidata) <= clave(version) and (minimo is None or clave(candidata) > minimo):
            if candidata not in leidas:
                leidas[candidata] = leer(candidata)
            versiones.append(candidata)
    bloques = []
    for idioma in IDIOMAS:
        bloques.append(f"# {idioma}")
        for candidata in sorted(versiones, key=clave, reverse=True):
            fecha, secciones = leidas[candidata]
            bloques.append(f"## {candidata} ({fecha})\n\n{secciones[idioma]}")
    return "\n\n".join(bloques) + "\n"


def main(argv=None):
    parser = argparse.ArgumentParser(description="Genera las notas de publicación.")
    parser.add_argument("version", nargs="?", default=(ROOT / "VERSION").read_text(encoding="utf-8").strip())
    parser.add_argument("--salida", default=str(ROOT / "docs" / "RELEASE_NOTES.md"))
    args = parser.parse_args(argv)
    if not re.fullmatch(r"\d+\.\d+\.\d+", args.version):
        parser.error("la versión debe tener el formato X.Y.Z")
    try:
        contenido = generar(args.version)
    except (ValueError, OSError) as error:
        print(f"ERROR: {error}", file=sys.stderr)
        return 1
    salida = Path(args.salida)
    if not salida.is_absolute():
        salida = Path.cwd() / salida
    salida.write_text(contenido, encoding="utf-8", newline="\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
