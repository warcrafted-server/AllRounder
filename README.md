# AllRounder

Addon para **World of Warcraft Forever** que reúne en una sola ventana lo necesario para subir de nivel y prepararse: qué hacer ahora, dónde conseguir lo que te falta, cómo subir tus profesiones, mazmorras y guía de tu clase. Sustituye a Lorewake y Farm Advisor. Español e inglés.

> **Estado: en desarrollo (0.14.0).** Ya hay una ventana con pestañas, estado del personaje, la pestaña Ahora completa (instructor, misiones de clase, objetivos con su fuente y ruta, entregas, bonificaciones y Legado), avisos y contadores en pantalla, tooltips de PNJ con objetivos, vendedores e instructores, y un panel de ajustes. El contador de alcance al objetivo indica un tramo aproximado, no la distancia exacta. El contenido de las demás pestañas llegará en próximas versiones. Probado en el juego hasta la 0.11.0. Lo previsto está en [TODO.md](TODO.md).

## Requisitos

- Cliente WoW Forever (Interface 16001).
- Opcionales: TomTom (rutas). No necesita Questie: los datos que usa ya van incluidos.

## Instalación

Aún sin publicar. Para generar el paquete:

```
python tools/empaquetar.py
```

Descomprime `dist/AllRounder-<versión>.zip` en `_forever_\Interface\AddOns\` y activa el addon en el juego.

## Uso

| Comando | Qué hace |
|---|---|
| `/ar` o `/allrounder` | Abre o cierra la ventana |
| `/ar help` | Muestra la ayuda |
| `/ar version` | Versión del addon y del cliente |
| `/ar log on\|off\|status\|clear` | Registro de depuración |
| `/ar diag` | Guarda un diagnóstico (se escribe al hacer `/reload`) |
| `/ar alcance <texto>` | Guarda lo que responde cada consulta de alcance con el objetivo actual, para calibrar el contador (se escribe al hacer `/reload`) |
| `/ar reset` | Devuelve la ventana, el botón del minimapa y los elementos en pantalla a su sitio |
| `/ar minimap` | Muestra u oculta el botón del minimapa |

En pantalla, fuera de la ventana: el **aviso de buffos** (comida, campamento y los buffos de tu clase que te faltan o caducan en menos de 2 minutos; se oculta en ciudades), los **huecos libres** sobre los botones de bolsa, con tu dinero en su tooltip, y un **contador de alcance al objetivo** para atacar a distancia. Este último deduce un tramo a partir de hechizos y objetos de alcance conocido; no mide la distancia exacta. Los tooltips de PNJ añaden objetivos de misión, objetos que sueltan o venden e instructores con hechizos nuevos; mantén Mayús para ver todas las líneas y puedes activarlos también en combate desde Ajustes → En pantalla. Se activan y desactivan en Ajustes → En pantalla; los elementos movibles se arrastran y «Recolocar» los devuelve a su sitio.

La ventana contiene cinco pestañas para consultar Ahora, dónde conseguir objetos, profesiones, mazmorras y la clase. El engranaje y el clic derecho del botón del minimapa abren los ajustes de escala, idioma y visibilidad del botón.

## Desarrollo

Requiere Python 3.10 o superior con `lupa` (`pip install lupa`).

| Orden | Qué hace |
|---|---|
| `python tests/run.py` | Pruebas fuera del juego |
| `python tools/toc_dev.py` | Regenera `AllRounderDev.toc` |
| `python tools/generar_datos.py` | Genera `Data/Generated/` desde wowdata (solo lectura) y `tools/fuentes/entrega/` (informe y huecos en `tools/salida/`). Esquema en [docs/DATOS.md](docs/DATOS.md) |
| `python tools/leer_log.py` | Muestra el registro guardado por el juego (`--diag` para el diagnóstico) |

La carpeta `AddOns\AllRounderDev` puede ser un enlace a este repositorio para convivir con la versión publicada. Activa solo una de las dos.

Notas de cada versión en `docs/notas/` y cola de publicación en [docs/PUBLICACIONES.md](docs/PUBLICACIONES.md).

## Créditos y licencia

**AllRounder** está desarrollado y mantenido por **WarCrafted**, su creador y único mantenedor.
Copyright (C) 2026 WarCrafted.

Licencia [GPL-3.0-or-later](LICENSE): puedes usarlo, estudiarlo, modificarlo y compartirlo, también con fines comerciales, siempre que las copias y las versiones modificadas se distribuyan con la misma licencia, con su código fuente y conservando los avisos de copyright. Se ofrece sin ninguna garantía.

Las copias deben conservar los avisos de copyright y de licencia. Repositorio original: https://github.com/warcrafted-server/AllRounder.

Datos de juego de World of Warcraft (c) Blizzard Entertainment; proyecto no afiliado.

### Material de terceros

| Componente | Autor | Licencia | Enlace |
| --- | --- | --- | --- |
| Datos de misiones, objetivos, PNJ, vendedores, recetas, botín, servicios y nodos (QuestieDB 1.1.6), en `Data/Generated/` | Equipo y colaboradores de Questie | GPL-3.0 (ver su `LICENSE.md`) | https://github.com/Questie/Questie |

El nombre y el logo de Questie no forman parte de este proyecto.
