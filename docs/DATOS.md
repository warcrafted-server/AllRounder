# Datos generados

`tools/generar_datos.py` lee la base de wowdata (`C:\Users\msanc\Documents\Projectes\Wow\wowdata\datos\wow.sqlite`, ruta cambiable con `--db`) **en solo lectura** y escribe `Data/Generated/*.lua`. Nunca hace commit. Este documento fija qué se genera; un cambio de esquema se anota aquí antes de tocar el código.

## Reglas comunes

- **Fuentes publicables** (constante `FUENTES_PUBLICABLES` del generador): `db2`, `juego`, `wowhead` (solo hechos) y `deducido`. **Nunca** `questie` ni `externa`: lo que falte lo consulta el addon en vivo al Questie instalado. **Tampoco `forever`** (tablas `man_*` de wowdata): según la consulta del 2026-11-27 no tienen procedencia ni permiso de redistribución documentados. Las filas de abajo que citan `man_*` quedan vacías mientras sea así.
- **Campo a campo.** Las vistas de wowdata rellenan un campo con una fuente inferior aunque la fila diga `origen = 'juego'`. Por eso cada campo se lee de las tablas o vistas indicadas abajo, en ese orden, y solo de fuentes publicables. Si la tabla indicada no existe, el campo queda vacío y se anota en el informe; el generador no busca otra fuente por su cuenta.
- **Vistas `ar_`**: si falta una, se usa su `v_` y se anota en el informe; si tampoco existe, la tabla no se genera y se conserva el archivo anterior.
- **Coordenadas**: wowdata da `zona_id` (AreaTable) y `x`, `y` en 0-100. Se publican como `{ m = uiMapID, x, y }` con `x`, `y` en **0-1** redondeados a 3 decimales. `uiMapID` sale de `ext_area_to_uimap` (`area_id` → `ui_map_id`; es una correspondencia de identificadores, no se publica). Una zona sin correspondencia descarta el punto y genera un hueco.
- **Nombres**: `{ es = "...", en = "..." }`, cada idioma solo si existe; el addon usa el activo y, si falta, el otro.
- **Origen por registro**: campo `o` con la fuente de mayor peso de los campos publicados (`db2` > `juego` > `forever` > `wowhead` > `deducido`).
- **Formato Lua**: `local ADDON, AR = ...` y cabecera con fecha y versión de wowdata (`VERSION` de su repo) sin rutas locales. Cada archivo asigna `AR.Data.<tabla>`. Para no superar el límite de constantes de Lua 5.1, las entradas se escriben en bloques de 500 dentro de funciones anónimas que se llaman al cargar. Orden estable (por id) para que los diff sean legibles.
- **Validación antes de escribir** (por tabla): tipos, ids únicos, coordenadas en 0-1, niveles 1-63 en misiones (hay misiones de nivel 62) y 1-60 en el resto. Si una tabla cae **más del 20 %** en número de entradas frente al archivo anterior, no se escribe esa tabla y se anota. Cualquier fallo de validación deja la tabla anterior intacta.
- **Salidas fuera del paquete** (`tools/salida/`, ignorada): `informe-datos.md` (por tabla: entradas antes y después, altas, bajas, campos vacíos, vistas sustituidas o ausentes, tablas no escritas y por qué) y `huecos.json`.
- **Huecos** (`huecos.json`, lo lee wowdata): lista de `{ "tipo", "id", "zona", "motivo" }`, `tipo` en minúsculas con `_`, máximo 1500 entradas (prioridad: `mision_dador`, `npc_pos`, `libro_pos`, `zona_mapa`). `zona` es el `area_id` o `null`. En `libro_pos` el id es el `item_id`.

## Tablas de la versión 1 (paso 1.3)

Lo que necesita la pestaña Ahora (2.1) y los libros (2.6). Las demás tablas se añaden en su paso: botín (2.3), fuentes de objetos (2.4), recetas y nodos (2.5), mazmorras (2.7), talentos, builds y BiS (2.8).

### `AR.Data.quests` (`Data/Generated/Quests.lua`)

Clave: `questID`. Se incluye una misión si tiene título publicable **o** es de clase **o** tiene dador o entrega publicable.

| Campo | Contenido | Fuentes, en orden |
|---|---|---|
| `name` | `{ es, en }` | es: `obs_wdc_quest.titulo`, `obs_quest_titulo.titulo`, `obs_quest.titulo`, `obs_wdb_mision.titulo` (`idioma='esES'`), `man_mision_es.titulo`; en: no hay fuente publicable hoy (vacío) |
| `lvl` | nivel de la misión | `obs_wdc_quest.nivel`, `obs_quest.nivel` (0 = vacío) |
| `req` | nivel requerido | `man_mision_req.nivel_req` |
| `xp` | XP al entregarla | `obs_wdc_quest.xp` (0 = vacío) |
| `classes` | tokens (`"DRUID"`) | `man_mision_clase.clase_id` → `ChrClasses.Filename` |
| `races` | ids de raza | `man_mision_raza.raza_id` |
| `prev`, `prevAny`, `excl`, `next` | ids de misión | `man_mision_relacion.otra_quest_id` según `tipo` (`previa`, `previa_alguna`, `excluyente`); `next` de `man_mision_req.siguiente` |
| `giver`, `turnin` | ids de PNJ | `obs_wdc_quest_npc` (`rol`: `dador` y `ofrece` → `giver`, `entrega` → `turnin`), luego `v_mision_npc` con `origen` en (`juego`, `wowhead`) |
| `rewards`, `choice` | ids de objeto fijos y a elegir | `obs_wdc_quest_recompensa` (`tipo` `reward` y `choice`) |
| `o` | origen | ver reglas comunes |

### `AR.Data.npcs` (`Data/Generated/Npcs.lua`)

Clave: `npcID`. Solo los PNJ que usa otra tabla generada (dadores, entregas).

| Campo | Contenido | Fuentes |
|---|---|---|
| `name` | `{ es, en }` | es: `obs_wdc_npc.nombre`; en: no hay fuente publicable (se deja vacío) |
| `pos` | lista de `{ m, x, y }`, máximo 5 por PNJ | `ar_v_npc_pos` con `origen` en (`juego`, `wowhead`); dentro de cada zona, la fuente que da la vista |

### `AR.Data.classSpells` (`Data/Generated/ClassSpells.lua`) — aplazada

No se genera: su única fuente es manual (`forever`). El paso 2.1 la rehace desde DB2 (`SkillLineAbility`, como hacía Lorewake), sin coste. Diseño previsto:


Clave: token de clase. Lista ordenada por nivel e id de hechizos del instructor, sin repetir `spell_id` (si varios instructores difieren en coste, el menor).

`{ id = spellID, lvl = nivel_req, cost = coste en cobre, rank = rango o nil, name = { es = hechizo, en = hechizo_en } }`. Fuente: `v_entrenador_hechizo` con `tipo = 'class'` (origen `forever`), clase por `clase_id` → `ChrClasses.Filename`.

### `AR.Data.books` (`Data/Generated/Books.lua`)

Clave: `item_id` del libro. `pos` es un solo punto.

| Campo | Contenido | Fuentes |
|---|---|---|
| `item` | id de objeto | `ext_wh_libro_ref.item_id` (si falta, el libro no entra y es hueco `libro_pos`) |
| `object` | id de objeto de mundo | `ext_wh_libro_ref.objeto_mundo_id` |
| `name` | `{ es, en }` | es: `ar_v_objeto.nombre` solo con `origen` `db2` o `juego`; en: `ext_wh_libro_ref.nombre` |
| `pos` | `{ m, x, y }` | `obs_wdc_libro` con `completo = 1` (la más reciente), si no `ext_wh_libro_ref` (`area_id`, `x`, `y`) |
| `zoneLvl` | `{ min, max }` | `v_zona_niveles` por `area_id` |
| `quests` | lista de `{ quest, books, rewards }` | `ext_wh_libro_mision` agrupado por `quest_id`: `libros` necesarios y los `item_id` de recompensa; es la misma lista en todos los libros |

### `AR.Data.zones` (`Data/Generated/Zones.lua`)

Clave: `uiMapID`. `{ min, max, faction = "Alliance"|"Horde"|nil, dungeon = true|nil, name = { es, en } }` desde `v_zona_niveles` (origen `deducido`: estadística del nivel de los PNJ, no datos copiados) y `AreaTable` para el nombre. Zonas sin `uiMapID` → hueco `zona_mapa`.

## En el addon

- `Data/Data.lua` crea `AR.Data = AR.Data or {}` y ofrece `AR.Data:Name(entry)` (nombre en el idioma activo con respaldo al otro) y `AR.Data:Info()` (entradas cargadas de cada tabla, para `/ar diag`).
- En el TOC: `Data/Data.lua` tras `Core/` y antes de `State/`, y a continuación los `Data/Generated/*.lua`.
- Sin archivos generados, el addon carga igual (tablas vacías) y lo dice en `/ar diag`.
