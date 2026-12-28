from pathlib import Path
import re
import sys
import subprocess

try:
    from lupa.lua51 import LuaRuntime
except ImportError as exc:
    raise SystemExit("Falta lupa.lua51; instala el paquete lupa para ejecutar las pruebas.") from exc

root = Path(__file__).resolve().parents[1]
# Sin argumentos, todo; con «py», «lua» o «learn», solo esa parte, para lanzarlas a la vez.
partes_pedidas = set(sys.argv[1:]) or {"py", "lua", "learn"}
for test_file in sorted((root / "tests").glob("test_*.py")) if "py" in partes_pedidas else ():
    subprocess.run([sys.executable, str(test_file)], cwd=root, check=True)
toc = (root / "AllRounder.toc").read_text(encoding="utf-8")
version = (root / "VERSION").read_text(encoding="utf-8").strip()
toc_version = re.search(r"^## Version: (.+)$", toc, re.M).group(1)
assert version == toc_version, (version, toc_version)
dev_toc = subprocess.run([sys.executable, str(root / "tools" / "toc_dev.py"), "--check"],
                         cwd=root, capture_output=True, text=True)
assert dev_toc.returncode == 0, dev_toc.stderr or dev_toc.stdout
listed = set(line.strip() for line in toc.splitlines() if line.strip().endswith(".lua"))
dirs = ["Core", "Locales", "Data", "State", "Engine", "UI", "Modules", "Learn"]
sources = {str(path.relative_to(root)).replace("\\", "/") for folder in dirs
           if (root / folder).exists() for path in (root / folder).rglob("*.lua")}
assert sources <= listed, f"Lua no listado en TOC: {sorted(sources-listed)}"
for source in sources:
    code = (root / source).read_text(encoding="utf-8")
    lua = LuaRuntime(unpack_returned_tuples=True)
    compiled, error = lua.eval("function(s) local fn, err = loadstring(s); return fn ~= nil, err end")(code)
    assert compiled, f"Error de sintaxis en {source}: {error}"
en = re.search(r"AR\.L\._enUS\s*=\s*\{(.*?)\n\}", (root / "Locales/enUS.lua").read_text(encoding="utf-8"), re.S).group(1)
es = re.search(r"AR\.L\._esES\s*=\s*\{(.*?)\n\}", (root / "Locales/esES.lua").read_text(encoding="utf-8"), re.S).group(1)
keys = lambda body: set(re.findall(r"\b([A-Z][A-Z0-9_]*)\s*=", body))
assert keys(en) == keys(es), (keys(en) - keys(es), keys(es) - keys(en))
for path in list(root.rglob("*.lua")) + list(root.rglob("*.md")):
    partes = path.relative_to(root).parts
    if partes[0] == "dist" or any(parte.startswith(".") for parte in partes):
        continue
    texto = path.read_text(encoding="utf-8")
    assert "Ã" not in texto and "�" not in texto, f"Acentos mal codificados en {path.relative_to(root).as_posix()}"
allowed = {"AllRounder", "AllRounderFrame", "AllRounderMovedFrame", "AllRounderMinimapButton", "AllRounderFrameTab1", "AllRounderFrameTab2", "AllRounderFrameTab3", "AllRounderFrameTab4", "AllRounderFrameTab5", "CampfireData", "CampfireDiaryFrame", "CampfireAsked", "StaticPopupDialogs", "AllRounderTrainAllDialog", "AllRounderTrainAllButton", "AllRounderDB", "AllRounderCharDB", "AllRounder_OnCompartmentClick", "SLASH_ALLROUNDER1", "SLASH_ALLROUNDER2", "SLASH_ALLROUNDER3", "SLASH_ALLROUNDER4", "SlashCmdList"}
test_files = sorted((root / "tests").glob("test_*.lua"))
assert test_files, "No hay tests/test_*.lua"
for test_file in test_files if "lua" in partes_pedidas else ():
    lua = LuaRuntime(unpack_returned_tuples=True)
    lua.execute("package.path = './?.lua;' .. package.path")
    lua.execute("dofile('tests/wowmock.lua')")
    before = set(lua.globals().keys())
    lua.execute(f"dofile({test_file.relative_to(root).as_posix()!r})")
    after = set(lua.globals().keys())
    created = after - before
    assert created <= allowed, f"Globales no permitidas en {test_file.name}: {sorted(created-allowed)}"
# Las pruebas de Learn/ tienen su propio cliente simulado.
extra = {linea.strip() for linea in (root / "tests" / "learn" / "globals.txt").read_text(encoding="utf-8").splitlines() if linea.strip()}
for test_file in sorted((root / "tests" / "learn").glob("test_*.lua")) if "learn" in partes_pedidas else ():
    lua = LuaRuntime(unpack_returned_tuples=True)
    lua.execute("dofile('tests/learn/wowmock.lua')")
    before = set(lua.globals().keys())
    lua.execute(f"dofile({test_file.relative_to(root).as_posix()!r})")
    created = set(lua.globals().keys()) - before
    assert created <= allowed | extra, f"Globales no permitidas en {test_file.name}: {sorted(created - allowed - extra)}"
en, es = (set(re.findall(r"\b([A-Z][A-Z0-9_]*)\s*=", (root / f"Learn/Locales/{idioma}.lua").read_text(encoding="utf-8"))) for idioma in ("enUS", "esES"))
assert en == es, (en - es, es - en)
print("AllRounder: todas las comprobaciones pasaron.")
