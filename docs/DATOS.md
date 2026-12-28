# Datos generados

`tools/generar_datos.py` escribe `Data/Generated/*.lua` a partir de tres fuentes:

- la base de wowdata (`../../wowdata/datos/wow.sqlite`, cambiable con `--db`), que se abre **en solo lectura**;
- el corpus de guías de wowdata (`corpus.sqlite`, en la misma carpeta que la base), también **en solo lectura**, del que solo se lee la tabla de bolsas de la guía `wowhead/bags-storage-bank`;
- la **entrega** de `tools/fuentes/entrega/*.json` (cambiable con `--entrega`).

El generador nunca hace commit. Este documento fija qué se genera; un cambio de esquema se anota aquí antes de tocar el código.

Aparte, `tools/generar_aprender.py` escribe `Learn/Data/*.lua` (hechizos, colección y talentos) y `docs/COBERTURA_APRENDER.md` desde la misma base.

## Reglas comunes

- **Fuentes publicables** (constante `FUENTES_PUBLICABLES`, en orden de prioridad): `db2`, `juego`, `questie`, `wowhead` (solo hechos) y `deducido`.
  - `questie` entra porque AllRounder es GPL-3.0-or-later desde la 0.6.0, igual que Questie.
  - `forever` (tablas `man_*` y vistas con `origen = 'forever'`) no tiene procedencia documentada, así que no entra por la vía general. Desde la 0.53.0 sirve de **respaldo** (constante `FUENTES_RESPALDO`, decisión del usuario) solo donde una tabla lo pide expresamente: botín de jefes (`v_jefe_botin`), peces por zona (`v_pesca_zona_pez`) y posiciones de PNJ que no tienen ninguna (`ar_v_npc_pos`). También se lee de `v_entrenador_hechizo` la habilidad que pide el instructor de profesión (ver `professionRecipes` y `professionSpells`).
  - Las tablas `ext_*` de wowdata son la exportación de QuestieDB (`fuentes.json`, fuente `questie_ext`) y cuentan como `questie`. Excepciones: `ext_wh_*` es Wowhead (solo hechos) y `ext_icy_*` (Icy Veins) no se usa. Las vistas con `origen = 'externa'` siguen fuera.
- **Lo observado manda.** Cada campo se toma primero de lo observado en el juego (tablas `obs_*` de wowdata) y la entrega solo rellena lo que falta. Las listas (dadores, posiciones) no se mezclan: si hay una lista observada, se usa solo esa.
- **Alcance de Questie.** Las misiones, PNJ y posiciones de Questie llegan solo por la entrega, que ya va limitada a lo que usa el addon. En las vistas de wowdata (`v_mision_npc`, `ar_v_npc_pos`) solo se leen las filas con origen `juego` o `wowhead`.
- **Vistas `ar_`**: si falta una, se usa su `v_` y se anota en el informe.
- **Coordenadas**: en el addon siempre son `{ m = uiMapID, x, y }`, con `x` e `y` en **0-1** redondeados a 3 decimales.
  - wowdata y la entrega dan `area_id` (AreaTable) con `x`, `y` en 0-100. El generador los convierte con `ext_area_to_uimap`, y si la zona no tiene correspondencia descarta el punto y anota un hueco.
  - `obs_wdc_npc_pos` ya trae el uiMapID con `x`, `y` en 0-1.
- **Nombres**: `{ es = "...", en = "..." }`, con cada idioma solo si existe. El addon usa el idioma activo y, si falta, el otro.
- **Origen por registro**: el campo `o` lleva la fuente de mayor prioridad entre los campos publicados.
- **Formato Lua**:
  - Cabecera con fecha y versión de wowdata, sin rutas locales, y `local ADDON, AR = ...`.
  - Cada archivo asigna `AR.Data.<tabla>`.
  - Las tablas grandes (`npcs`, `objectives`, `spots`, `classGuides` y `classSpells`) guardan cada registro como cadena Lua y asignan `AR.Data.<tabla> = AR.LazyTable(t)`; `Core/LazyData.lua` los convierte al pedirlos y `AR.DataPairs` recorre sus claves. `quests` sigue como tabla normal: los hitos y las misiones de clase la recorren entera en cada refresco.
  - Bloques de 500 entradas dentro de funciones, por el límite de constantes de Lua 5.1.
  - Orden estable por clave.
- **Validación antes de escribir** (por tabla):
  - Tipos, `o` publicable, coordenadas en 0-1, niveles entre 1 y 63 en misiones y entre 1 y 60 en el resto, y hechizos sin repetir.
  - Si una tabla cae **más del 20 %** frente al archivo anterior, no se escribe sin `--forzar`.
  - Una tabla sin entradas y sin archivo previo (por ejemplo, si falta la entrega) no se crea, y eso no cuenta como error.
- **Salidas fuera del paquete** (`tools/salida/`, ignorada): `informe-datos.md` y `huecos.json`.
- **Huecos** (`huecos.json`, lo lee wowdata): lista de `{ "tipo", "id", "zona", "motivo" }`, con un máximo de 1500.
  - Prioridad: `mision_dador`, `npc_pos` (solo dadores y entregas de misiones), `libro_pos` y `zona_mapa`.
  - `zona` es el `area_id` o `null`.

## Novedades de wowdata

wowdata anota en `datos/novedades_addons.json` lo nuevo que puede servir a los addons y que sus generadores aún no leen. El informe del generador (`tools/salida/informe-datos.md`) lista, en «Novedades de wowdata sin aplicar», las de AllRounder posteriores a la versión de `tools/fuentes/novedades_revisadas.json`; al revisarlas, se sube esa versión.

## La entrega (`tools/fuentes/entrega/`)

Son JSON extraídos solo de las DB2 del cliente (build 1.60.1.71139) y de QuestieDB 1.1.6. El formato es el del pedido de datos:

- `{ "_fuente": {...}, "datos": [...] }`;
- cada entrada lleva `o` (`db2` o `questie`) y, si un campo viene de otra fuente, `o_campos`.

Se versionan en el repositorio, pero quedan fuera del paquete porque `.pkgmeta` ignora `tools`. `pendiente.json` resume lo que la entrega no pudo obtener.

Para actualizarla, se sustituyen los archivos y se ejecuta el generador. Las misiones van limitadas a una lista de unos 1160 `quest_id`: de clase (niveles 10-59, con sus previas), de mazmorra y con recompensa azul o épica.

## Tablas

### `quests` (`Quests.lua`)

Las misiones que dan una bolsa grande o un arma así y no están por otra vía entran desde QuestieDB (`ext_quests`, `ext_quest_l10n`, `ext_quest_starters`, `ext_quest_finishers` y `ext_quest_relations`, sin las de `ext_quest_blacklist`); sus PNJ y objetos toman nombre y posición de `ext_npc_l10n`, `ext_object_l10n` y `questie_spawn`.

Las bolsas de la guía de bolsas del corpus (`wowhead/bags-storage-bank`, sección «All Obtainable Standard Bags in WoW Forever») también cuentan como importantes: de cada fila «Reward from» se toman sus misiones (`quest=`), con los huecos de `ItemSparse.ContainerSlots` o, si el objeto no está en DB2, los de la propia tabla; se descartan las misiones de evento de `v_evento_mision`. Las misiones de Forever que no están en la exportación `ext_*` completan dador, entrega y cadena desde `questie_quest` y `questie_quest_giver`.

Clave: `questID`. Entran las misiones con título, clase, dador o entrega publicables, sean observadas o de la entrega.

| Campo | Contenido | Fuentes, en orden |
|---|---|---|
| `name` | `{ es, en }` | es: `obs_wdc_quest`, `obs_quest_titulo`, `obs_quest`, `obs_wdb_mision` (`esES`) y después la entrega; en: la entrega |
| `lvl` | nivel de la misión | `obs_wdc_quest.nivel`, `obs_quest.nivel`, entrega `nivel` |
| `req` | nivel requerido | entrega `req` |
| `xp` | XP al entregarla | `obs_wdc_quest.xp` |
| `classes` | tokens (`"DRUID"`) | entrega `clases` |
| `races` | ids de ChrRaces | entrega `razas` |
| `prev`, `prevAny`, `excl`, `next` | ids de misión | entrega `previas`, `previas_alguna`, `excluyentes` y `siguiente` |
| `skill` | `{ id = skill_id, min }` | entrega `habilidad` |
| `giver`, `turnin` | ids de PNJ | `obs_wdc_quest_npc`, `v_mision_npc` (`juego`, `wowhead`) y, si no hay ninguno, la entrega |
| `giverObj`, `turninObj`, `giverItem` | objetos de mundo o de inventario | entrega (`tipo` `objeto` y `objeto_inventario`) |
| `rewards`, `choice` | objetos fijos y a elegir | `obs_wdc_quest_recompensa` |
| `best` | calidad de la mejor recompensa si es azul (3) o mejor | `ItemSparse.OverallQualityID` (DB2) |
| `bag` | huecos de la mayor bolsa de recompensa, si tiene 8 o más (no en misiones que piden reputación) | DB2 `Item` e `ItemSparse.ContainerSlots`, con recompensas de la misión, de `ext_item_quest_rewards` y de la guía de bolsas del corpus |
| `weapons` | hasta 4 armas azules o mejores `{ id, name, classes }`; `classes` es la máscara de clases que pueden usarla | DB2 `ItemSparse` y `SkillRaceClassInfo` |
| `items` | objetos de recompensa sin clasificar | entrega `recompensas_sin_clasificar`, solo si no hay `rewards` ni `choice` observados |

### `npcs` (`Npcs.lua`) y `objects` (`Objects.lua`)

Clave: id. Solo entran los PNJ que cita otra tabla (misiones, instructores, vendedores, servicios y jefes de mazmorra) y los objetos de mundo que dan o reciben misiones.

| Campo | Contenido | Fuentes, en orden |
|---|---|---|
| `name` | `{ es, en }` | es: `obs_wdc_npc`, `obs_wdb_criatura` (`esES`), entrega; en: entrega |
| `pos` | hasta 5 `{ m, x, y }` | `obs_wdc_npc_pos`; si no hay, `ar_v_npc_pos` (`juego`, `wowhead`); si no hay, la entrega; si no, `ar_v_npc_pos` `forever`; y si el PNJ está dentro de una mazmorra (`questie_npc.zoneID` -> `AreaTable.ContinentID`, o `ZONAS_QUESTIE_MAZMORRA`), la entrada de esa mazmorra |
| `side` | `A`, `H` o `AH` | entrega `faccion` |

### `classSpells` (`ClassSpells.lua`)

Clave: token de clase. Es una lista ordenada por nivel e id de `{ id, lvl, rank, name, cost, races }`.

- Sale de las DB2 de wowdata, como en Lorewake: `SkillLineAbility` de las líneas de clase (`SkillLine.CategoryID = 7`) con `AcquireMethod = 0` y nivel en `SpellLevels`; clase por `ClassMask` o por `SkillRaceClassInfo`; rango de `Spell.NameSubtext`; `races` es la máscara de `RaceMasks` (bit `raceID - 1`).
- Se quitan los talentos (`Talent` y `TraitDefinition`, también los demás rangos con su nombre), lo que disparan los talentos (`SpellEffect`), los pasivos (atributo `0x40`) y las líneas de mascota, grabados y runas. Puede colarse algún efecto suelto.
- Si faltan esas tablas, se usa la entrega (`instructores.json`, `tipo` `clase`, `adquisicion_db2 = 0`), a la que le faltan rangos intermedios.
- `cost` (en cobre) solo existe si se ha visto en el juego: `obs_instructor_hechizo` por `spell_id` o, si falta, por nombre, pero solo cuando la clase tiene un único hechizo con ese nombre. También se mira `obs_instructor_servicio`.

### `campFeatures` (`CampFeatures.lua`)

Clave: `item_id`. Es la mejora de nivel 1 de cada profesión del campamento, con `{ name, skill, buff, conflicts, o }`: `name` y `buff` en `{ es, en }` y `conflicts` el hechizo de clase con el que no se acumula. La tabla es fija en el generador y sale de la guía de Wowhead `wowhead/camping-overview-unlock-rewards`; los nombres se toman de `ItemSparse` del cliente (el inglés si falta el español) y el origen es `wowhead`.

### `classGuides` (`ClassGuides.lua`)

Clave: token de clase. Cada entrada lleva `o = "wowhead"`, las especializaciones (`key`, `name`, `context`, `rotation`, `talents`, `stats`, `statsContext`) ordenadas como en `TalentTab.OrderIndex` y, si existe, `spells` con nombres DB2 de los hechizos citados.

- Incluye solo especializaciones con rotaciones, talentos o prioridades de estadisticas. El nombre localizado procede de `TalentTab`; `Feral Combat` se publica como `feral`.
- Las rotaciones usan el primer contexto disponible entre subida, mazmorra, tanque y curacion. Se agrupan por lista, papel, objetivo, fase, situacion y niveles; los pasos conservan su orden de mencion y los ids alternativos van en `also`.
- Los talentos vienen de una sola build cuyo titulo indica `level`, preferida por este orden: que no sea de tanque (salvo en Protection), que su titulo diga `talent build`, y despues el orden de seccion y el id. Los nombres salen de `v_talentos` o de los nombres de talento extraidos.
- Las estadisticas usan el primer contexto disponible entre mazmorra, tanque y curacion; se prefiere la variante sin nombre y la lista menor.
- `train` dice qué entrenar al subir: `must` (imprescindibles) y `optional`, con id de hechizo, de las tablas «Mandatory/Must-Have Abilities to Train» y «Optional Abilities to Train» de las guías de Wowhead del corpus (`guide_key` `wowhead/classes/<clase>/<espec>/<contexto>-leveling-tips`; si hay varias, la de dps). Solo se toman las filas de tabla; las de demonio del brujo no cuentan. Las guías curadas a mano llevan además `solo`. La pestaña Clase lo empareja por nombre con los rangos del instructor: lo que no sale en la lista se puede saltar.
- `consumables` son los consumibles que citan las guías de Wowhead de la rama (apartados cuyo título lleva «consumable» en `<contexto>-leveling-tips` y `enchants-consumables-pve-<contexto>`; si hay varias, la de dps): `{ i = objeto, c = tipo, l = nivel, r = true? }`. El tipo sale de la subclase del objeto (`food`, `potion`, `elixir`, `flask`, `scroll`, `kit` y `other` para aceites, piedras, venenos y explosivos; las vendas no se publican). `l` es el nivel requerido o, si no pide, el del objeto (tope 60). `r` marca los que solo salen en apartados de banda. Sus nombres van en `items` de la clase, como `spells`.
- `camp` es la prioridad de mejoras del campamento de la especialización, sacada del corpus de Wowhead (`sections` con `heading` «Best Leveling Camping Buffs…» y `guide_key` `wowhead/classes/<clase>/<espec>/<contexto>-leveling-tips`; si hay varias, la de dps). Se anotan las menciones (nombre inglés, `item=<id>` o la profesión en negrita o enlazada) en orden de aparición; lo que la frase «top N … are …» o «best two/three options … are …» recomienda va primero y lo que la guía dice «avoid» al final, y se ignora la tabla genérica que empieza por `**Profession**`. No se copia texto editorial.
- De las guias de Wowhead se publican solo hechos estructurados (ids, orden, niveles y etiquetas de rol/contexto). No se copian titulos, frases ni notas.

### `trainers` (`Trainers.lua`)

Clave: token de clase, `skill_id` de profesión, `PET`, `PORTAL`, `WEAPON` o `RIDING`. El valor es la lista de ids de PNJ, tomada de la entrega (`entrenadores_conocidos.por_titulo`, origen `questie`) según el título del PNJ.

### `bagVendors` (`BagVendors.lua`)

Clave: id del objeto (bolsa). Solo entran las bolsas de 14 huecos o más que vende un PNJ con reputación y que aparecen en la guía de bolsas del corpus (`wowhead/bags-storage-bank`).

`{ slots, npc, faction, factionName = { es, en }, rep, cost = { item, n }, lvl, name = { es, en }, o = "wowhead" }`.

- `slots` sale de `ItemSparse.ContainerSlots`; la bolsa se reconoce por `Item.ClassID = 1` y `SubclassID = 0`.
- `npc`, `faction` y `rep` salen de `v_vendedor_objeto` (solo con `reputacion_minima`); `factionName` de `Faction` (`Name_lang`, `Name_lang_esES`).
- `cost` es el primer `objeto:IxN` de `coste_extra`; se omite si no hay.
- `lvl` es el `min` de `zones` para la zona de la primera posición del PNJ en `ar_v_npc_pos`; si no hay, `ItemSparse.RequiredLevel`.
- El PNJ entra en `npcs`, así que esta tabla se genera antes que `Npcs.lua`.

### `dungeons` (`Dungeons.lua`)

Clave: `map_id` de la instancia. `{ name, kind = "dungeon"|"raid", min (nivel para entrar), range = { min, max }, entry = { m, x, y }, bosses = { npc… }, blv = { [npc] = nivel }, levels = { hard, medium, at, easy }, quests = { questID… }, qdo = { [questID] = { es, en } }, qtip = { [questID] = { es, en } }, trash = { { npc, t = { es, en } } } }`.

`qdo` es qué hay que hacer en cada misión: el objetivo oficial (`ar_v_mision` en español, `questie_quest.objectivesText` en inglés, primer párrafo y sin marcadores `$`); `qtip` es la nota redactada de `tools/fuentes/misiones_mazmorra.json` (cómo se coge), que pasa a `qdo` si falta el objetivo, y `trash`, los enemigos a vigilar (`tools/fuentes/diario_jefes.json`, por la guía de sus jefes y por la clave `map:<map_id>` de la mazmorra): textos escritos para AllRounder a partir de las guías del corpus, sin copiar su texto. Los jefes raros del diario de la misma guía se añaden al final de `bosses`.

`bosses` va en el orden de los encuentros del juego (DB2 `DungeonEncounter.OrderIndex`, cruzado por el nombre inglés de `ext_npc_l10n`); los que no tienen encuentro, detrás. `blv` es el nivel máximo de cada jefe (`ext_npcs.max_level`). `levels` son los niveles difícil, medio, a nivel y fácil de la guía de misiones de mazmorra de Wowhead (`ext_wh_mazmorra_nivel`, por `mazmorra_clave.guia_nombre`).

`range` sale del nivel de los jefes (`questie`) o, si falta, del de LFGDungeons (`db2`).

`quests` son las misiones de la mazmorra, ordenadas por nivel de misión y después id: `ext_quests` (`quest_id`, `zone_or_sort`, `quest_level`) cruzado con DB2 `AreaTable`, donde una misión es de la mazmorra `map_id` si `AreaTable.ID = ext_quests.zone_or_sort` y `AreaTable.ContinentID = map_id`. Se añaden detrás las de la guía de misiones de mazmorra de Wowhead (`ext_wh_mision_mazmorra`, cruzada por nombre con `ALIAS_MAZMORRA_WH`). Solo entran las que ya están en `quests`. Si falta `ext_quests` o `AreaTable`, el campo no se pone y queda anotado en el informe.

Los `bosses` también entran en `npcs`, para que tengan nombre.

### `bossTips` (`BossTips.lua`)

Clave: id del jefe. `{ tip = { es, en }, wing?, tactic = { es, en }, rare?, ab = { { s = spell, n = { es, en }, t = { es, en } } }, o = "deducido" }`. `tactic` (cómo se lucha, 2-3 frases), `rare` y `ab` (habilidades: el id de hechizo de la tabla de habilidades de la guía de Wowhead, su nombre de DB2 `SpellName` y una línea de qué hace) salen de `tools/fuentes/diario_jefes.json`. `same` apunta al jefe principal del mismo encuentro (los de su lista `also`), cuya táctica y habilidades se usan sin repetirlas. Consejo de 1-2 frases escrito para AllRounder a partir de las guías de mazmorra del corpus (Wowhead e Icy Veins), sin copiar su texto; está en `tools/fuentes/estrategias_jefes.json`. `wing` es el ala del Monasterio Escarlata (`graveyard`, `library`, `armory`, `cathedral`). Tabla perezosa.

### `bossLoot` (`BossLoot.lua`)

Clave: id del jefe. `{ map, items = { item… }, pct = { [item] = % } }`.

- `items` sale de la entrega.
- `pct` sale de lo observado (`obs_wdc_botin` y `obs_botin`, con 5 muertes o más) o, si no, de la entrega.
- Respaldo `forever`: `v_jefe_botin` añade objetos y probabilidades, solo verdes o mejores con un 1 % o más y azules o mejores desde el 0,3 %, hasta `MAX_BOTIN_JEFE` (30) por jefe. Tabla perezosa.
- Último recurso, para jefes sin nada: las filas de tabla de las guías de mazmorra del corpus (`icy-veins/mazmorras/*-guide`, `wowhead/*-dungeon-overview-location-rewards`) cuya primera celda es un solo PNJ y que citan objetos (`o = "wowhead"`, sin probabilidades).

### `objectives` (`Objectives.lua`)

Clave: `questID` (todas las misiones de QuestieDB con objetivos). `{ i = { { id = item, drop = {npc}, pct = { [npc] = % }, obj = {objeto}, vendor = {npc} } }, k = {npc a matar}, o = {objeto de mundo} }`, cada lista en el orden de los objetivos del juego y con un máximo de 5 fuentes por objeto, ordenadas por probabilidad.

Fuentes: `ext_quest_objective_items`, `ext_quest_objective_creatures`, `ext_quest_objective_objects`, `questie_item_drop` y `questie_drop_rate` (origen `questie`). Delante van los PNJ que el colector ha visto soltar el objeto (`obs_wdc_botin` y `obs_botin`, con probabilidad propia a partir de 5 muertes). El addon cruza cada objetivo del registro por su tipo y su posición entre los de ese tipo.

### `spots` (`Spots.lua`)

Clave: id de PNJ, o id de objeto de mundo en negativo. Son los PNJ y objetos que citan los objetivos: `{ name = { es, en }, pos = hasta 3 { m, x, y } }`, un punto por mapa en los 3 mapas con más apariciones. Ese punto es la aparición real más cercana al centro de las del mapa. Fuentes: `questie_spawn` (se descartan las coordenadas de instancia, que son negativas), `ext_npc_l10n` y `ext_object_l10n`.

### `services` (`Services.lua`)

Clave: id de PNJ. Lista con `flight`, `inn`, `bank`, `auction`, `stable`, `repair`, `weapons` y `spirit`, sacada de la entrega.

### `books` (`Books.lua`) y `zones` (`Zones.lua`)

No cambian respecto a la 0.5.1:

- **books**: libros de la biblioteca, de `ext_wh_libro_ref`, `ext_wh_libro_mision` y `obs_wdc_libro`, con `zoneLvl` de `v_zona_niveles`.
- **zones**: niveles por uiMapID, de `v_zona_niveles` (origen `deducido`).

## En el addon

- `Data/Data.lua` crea `AR.Data` y ofrece dos funciones:
  - `AR.Data:Name(entry)`: el nombre en el idioma activo, con respaldo al otro.
  - `AR.Data:Info()`: cuántas entradas tiene cada tabla, para `/ar diag`.
- En el TOC, `Data/Data.lua` va detrás de `Core/` y delante de `State/`, y a continuación todos los `Data/Generated/*.lua`. `Core/LazyData.lua` va en `Core/` antes de `Data/Data.lua`.
- Sin archivos generados, el addon carga igual (con tablas vacías).
- Con todas las tablas, los datos ocupan 8,0 MB de memoria de Lua (medidos con lupa Lua 5.1; antes del formato perezoso, 21,9 MB).
