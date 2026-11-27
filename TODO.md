# TODO

## Alta
- Aclarar la procedencia de los datos manuales de wowdata (`manual/*`, origen `forever`); sin eso no se publican (hechizos de instructor, requisitos y misiones de clase).
- Regenerar los datos tras cada `/reload`: hoy el sniffer solo lo hace tras una actualización completa de wowdata.
- Fase 2: primera versión publicable en CurseForge que sustituya a Lorewake y Farm Advisor.
- Preparar en wowdata y en el sniffer los datos que necesita el addon.

## Media
- Refinar el estilo del panel de ajustes (funciona, pero se ve poco cuidado).
- Fase 3: mazmorras al nivel de DungeonJournal, clase completa (rotaciones, estadísticas, equipo), Legado y bucle de huecos de datos.

## Descartado
- Registro de misiones, PNJ y auras, aprendizaje en segundo plano y correcciones automáticas dentro del addon: los hace WowdataCollector.
- Modificar wowdata, el sniffer o WowdataCollector desde este proyecto: cada cambio se hace en su propio proyecto para no romper nada.
