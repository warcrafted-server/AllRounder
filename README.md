# AllRounder

Addon para **World of Warcraft Forever** que reúne en una sola ventana lo necesario para subir de nivel y prepararse: qué hacer ahora, dónde conseguir lo que te falta, cómo subir tus profesiones, mazmorras y guía de tu clase. Sustituye a Lorewake y Farm Advisor. Español e inglés.

> **Estado: en desarrollo (0.5.0).** Ya hay una ventana con pestañas, estado del personaje, recomendaciones en Ahora y un panel de ajustes. El contenido de las demás pestañas llegará en próximas versiones. Probado en el juego hasta la 0.4.1. Lo previsto está en [TODO.md](TODO.md).

## Requisitos

- Cliente WoW Forever (Interface 16001).
- Opcionales: TomTom (rutas) y Questie (datos adicionales en vivo).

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
| `/ar minimap` | Muestra u oculta el botón del minimapa |
| `/ar reset` | Restablece las posiciones de la ventana y del botón del minimapa |

La ventana contiene cinco pestañas para consultar Ahora, dónde conseguir objetos, profesiones, mazmorras y la clase. El engranaje y el clic derecho del botón del minimapa abren los ajustes de escala, idioma y visibilidad del botón.

## Desarrollo

Requiere Python 3.10 o superior con `lupa` (`pip install lupa`).

| Orden | Qué hace |
|---|---|
| `python tests/run.py` | Pruebas fuera del juego |
| `python tools/toc_dev.py` | Regenera `AllRounderDev.toc` |
| `python tools/generar_datos.py` | Genera `Data/Generated/` desde wowdata (solo lectura; informe y huecos en `tools/salida/`). Esquema en [docs/DATOS.md](docs/DATOS.md) |
| `python tools/leer_log.py` | Muestra el registro guardado por el juego (`--diag` para el diagnóstico) |

La carpeta `AddOns\AllRounderDev` puede ser un enlace a este repositorio para convivir con la versión publicada. Activa solo una de las dos.

Notas de cada versión en `docs/notas/` y cola de publicación en [docs/PUBLICACIONES.md](docs/PUBLICACIONES.md).

## Créditos y licencia

**AllRounder** está desarrollado y mantenido por **WarCrafted**, su creador y único mantenedor.
Copyright (C) 2026 WarCrafted.

Licencia [WNCL-TP-1.0](LICENSE): puedes usarlo, estudiarlo, modificarlo y compartirlo gratis con fines no comerciales. Venderlo o cualquier uso comercial requiere permiso por escrito. Solo cubre el material propio; los componentes de terceros conservan su licencia. Es una licencia propia, no una licencia open source aprobada por la OSI.

Las copias y los forks deben conservar esta atribución y enlazar a https://github.com/warcrafted-server/AllRounder.

Datos de juego de World of Warcraft (c) Blizzard Entertainment; proyecto no afiliado.

### Material de terceros

Este proyecto no contiene material de terceros.
