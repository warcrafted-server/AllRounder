# TODO

## Alta
- Costes de instructor: solo se conocen los vistos en el juego (unos 60 de clase). Ronda por los instructores con el colector para el resto.
- Pesca por zona: la entrega no trae datos; se completará con lo que observe el colector.
- Regenerar los datos tras cada `/reload`: hoy el sniffer solo lo hace tras una actualización completa de wowdata.
- Fase 2: primera versión publicable en CurseForge que sustituya a Lorewake y Farm Advisor.
- Preparar en wowdata y en el sniffer los datos que necesita el addon.
- Antes de publicar, revisar con el proceso de licencias el uso de hechos de guías de Wowhead (rotaciones, talentos, estadísticas) y su crédito.

## Media
- Saco de dormir: temporizador de la siesta y aviso del beneficio.
- Refinar el estilo del panel de ajustes (funciona, pero se ve poco cuidado).
- Pestaña Clase: equipo recomendado.
- Fase 3: mazmorras al nivel de DungeonJournal, clase completa (rotaciones, estadísticas, equipo), Legado y bucle de huecos de datos.

## Descartado
- Contador de alcance al objetivo (0.12.0-0.14.0): el juego no da la distancia y las consultas solo permiten tramos; desde lejos no resultaba útil.
- Registro de misiones, PNJ y auras, aprendizaje en segundo plano y correcciones automáticas dentro del addon: los hace WowdataCollector.
- Modificar wowdata, el sniffer o WowdataCollector desde este proyecto: cada cambio se hace en su propio proyecto para no romper nada.
