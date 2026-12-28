# AllRounder

La guía de tu personaje en WoW Forever, en una sola ventana: qué hacer ahora, qué aprender y qué saltarte en tu clase, las mazmorras jefe a jefe y todas las monturas y mascotas.

Addon exclusivo para **WoW Forever**. Autor: WarCrafted. [English version](README.en.md) · [Guía ilustrada](https://campfire.techmarc.es/es/allrounder)

## Qué hace

- **Ahora:** hasta cinco cosas que merece la pena hacer ya (misiones de tu zona, tu instructor, misiones de clase, mazmorras, campamento, biblioteca) y, debajo, el resto.
- **Clase:** la guía de tu rama con la rotación, los talentos y las estadísticas; qué hechizos aprender y cuáles saltarte, con su precio; misiones de clase y plan de oro.
- **Mazmorras:** los jefes con cómo se luchan, sus habilidades y el botín que te conviene; los enemigos peligrosos y todas las misiones.
- **Colección:** todas las monturas y mascotas y cómo se consiguen, y los 40 libros de la biblioteca.
- **En pantalla:** amenaza, beneficios que te faltan, huecos en las bolsas, cuenta atrás del saco de dormir y un destello en lo que puedes recoger cerca.

![Qué hacer ahora](docs/img/capturas/AllRounder-0.68.0-ahora.webp)

![Qué aprender en el instructor y qué saltarse](docs/img/capturas/AllRounder-0.68.0-instructor.webp)

![Cómo se lucha cada jefe](docs/img/capturas/AllRounder-0.68.0-jefe.webp)

![El botín que te conviene](docs/img/capturas/AllRounder-0.68.0-botin.webp)

![Monturas y cómo se consiguen](docs/img/capturas/AllRounder-0.68.0-monturas.webp)

## Instalación

Instálalo desde CurseForge, o copia la carpeta `AllRounder` de la última versión de [Releases](https://github.com/warcrafted-server/AllRounder/releases) en `World of Warcraft/_forever_/Interface/AddOns/`. No necesita ningún otro addon.

## Uso

1. Haz clic en su icono del minimapa para abrir la ventana.
2. Elige una pestaña a la derecha y haz clic en una fila para ver el detalle.
3. Los botones de abajo marcan el sitio en el mapa del juego.

Las opciones están en Esc → Opciones → AddOns → AllRounder: ahí se eligen los elementos en pantalla y, con «Colocar los elementos», se arrastran a su sitio. En español e inglés.

## Diario del explorador

Lo que descubres mientras juegas se apunta solo y te da medallas y un rango. Se abre con la última pestaña de la ventana. Si quieres, lo compartes desde el navegador y sellas tus medallas en la [web](https://campfire.techmarc.es/es/ranking). Se guarda en tu ordenador, en los ajustes del addon:

- Los vendedores y los instructores, con lo que venden o enseñan y su precio; dónde están las hierbas, las vetas, los cofres y los objetos que abres; quién da y recoge cada misión y dónde se hace; y qué botín lleva cada enemigo.
- Un número al azar para no contar dos veces lo tuyo.

Nunca se apunta tu cuenta, el reino, la hermandad, el chat ni nada de otros jugadores. Nada sale del ordenador hasta que copias el enlace y pulsas «Enviar» en la web, donde antes ves los datos y eliges si aparece el nombre de tu personaje. A los de tu hermandad y tu grupo que lleven el diario les llegan tu rango y el último resumen de la web, con los mensajes ocultos del juego.

Se apaga en las opciones, «Apuntar lo que descubro». Vale para todos los addons de Campfire que tengan el diario: comparten lo apuntado y solo trabaja uno.

## Desarrollo

`Core/Campfire.lua`, `Core/CampfireDiary.lua` y `Media/CampfireMedals.blp` son iguales en todos los addons que llevan el diario; el original está en `addon-kit`. `Core/CampfireNews.lua` lo genera `tools/diario.py` de Uniframe.

Requiere Python 3.10 o superior con `lupa` (`pip install lupa`).

| Orden | Qué hace |
|---|---|
| `python tests/run.py` | Pruebas fuera del juego; con `py`, `lua` o `learn`, solo esa parte |
| `luacheck .` | Revisión del código |
| `python tools/toc_dev.py` | Regenera `AllRounderDev.toc` |
| `python tools/enlazar.py dev` | Enlaza el repositorio en el juego como «AllRounder (dev)» |
| `python tools/empaquetar.py` | Crea `dist/AllRounder-X.Y.Z.zip` |
| `python tools/generar_datos.py` | Genera `Data/Generated/` desde wowdata. Esquema en [docs/DATOS.md](docs/DATOS.md) |
| `python tools/generar_aprender.py` | Genera `Learn/Data/` desde wowdata |

## Cambios

Consulta el [CHANGELOG](CHANGELOG.md).

## Créditos y licencia

**AllRounder** está desarrollado y mantenido por **WarCrafted**, su creador y único mantenedor.
Copyright (C) 2026 WarCrafted.

Licencia [GPL-3.0-or-later](LICENSE): puedes usarlo, estudiarlo, modificarlo y compartirlo, también con fines comerciales, siempre que las copias y las versiones modificadas se distribuyan con la misma licencia, con su código fuente y conservando los avisos de copyright. Se ofrece sin ninguna garantía.

Las copias deben conservar los avisos de copyright y de licencia. Repositorio original: https://github.com/warcrafted-server/AllRounder.

Datos de juego de World of Warcraft (c) Blizzard Entertainment; proyecto no afiliado.

### Material de terceros

| Componente | Autor | Licencia | Enlace |
| --- | --- | --- | --- |
| Datos de misiones, objetivos, PNJ, vendedores, botín y servicios (QuestieDB 1.1.6), en `Data/Generated/` y `Learn/Data/` | Equipo y colaboradores de Questie | GPL-3.0 (ver su `LICENSE.md`) | https://github.com/Questie/Questie |

El nombre y el logo de Questie no forman parte de este proyecto.
