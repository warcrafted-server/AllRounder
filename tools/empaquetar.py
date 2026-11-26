#!/usr/bin/env python3
"""Crea el ZIP instalable de AllRounder."""
from pathlib import Path
import re
import sys
import zipfile

ROOT = Path(__file__).resolve().parents[1]
ADDON_DIRS = ("Core", "Locales", "Data", "State", "Engine", "UI", "Modules", "Media")
ADDON_FILES = ("AllRounder.toc", "LICENSE", "README.md", "CHANGELOG.md")


def main():
    version = (ROOT / "VERSION").read_text(encoding="utf-8").strip()
    toc = (ROOT / "AllRounder.toc").read_text(encoding="utf-8")
    match = re.search(r"^## Version:\s*(.+)$", toc, re.M)
    if not match or match.group(1).strip() != version:
        print("VERSION no coincide con el TOC", file=sys.stderr)
        return 1
    target_dir = ROOT / "dist"
    target_dir.mkdir(exist_ok=True)
    target = target_dir / f"AllRounder-{version}.zip"
    with zipfile.ZipFile(target, "w", zipfile.ZIP_DEFLATED) as archive:
        for name in ADDON_FILES:
            path = ROOT / name
            if path.is_file():
                archive.write(path, f"AllRounder/{name}")
        for folder in ADDON_DIRS:
            base = ROOT / folder
            if base.is_dir():
                for path in sorted(p for p in base.rglob("*") if p.is_file()):
                    archive.write(path, f"AllRounder/{path.relative_to(ROOT).as_posix()}")
    print(f"Creado {target.relative_to(ROOT).as_posix()}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
