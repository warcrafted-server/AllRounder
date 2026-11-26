# AllRounder

Addon para **World of Warcraft Forever** que reúne en una sola ventana lo necesario para subir de nivel y prepararse: qué hacer ahora, dónde conseguir lo que te falta, cómo subir tus profesiones, mazmorras y guía de tu clase. Sustituye a Lorewake y Farm Advisor. Español e inglés.

> **Estado: en desarrollo (0.1.0).** El addon carga con sus comandos, el registro y el diagnóstico; todavía no tiene ventana. Aún no se ha probado en el juego. Lo previsto está en [TODO.md](TODO.md).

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
| `/ar` o `/allrounder` | Muestra la ayuda |
| `/ar version` | Versión del addon y del cliente |
| `/ar log on\|off\|status\|clear` | Registro de depuración |
| `/ar diag` | Guarda un diagnóstico (se escribe al hacer `/reload`) |

## Desarrollo

Requiere Python 3.10 o superior con `lupa` (`pip install lupa`).

| Orden | Qué hace |
|---|---|
| `python tests/run.py` | Pruebas fuera del juego |
| `python tools/toc_dev.py` | Regenera `AllRounderDev.toc` |
| `python tools/leer_log.py` | Muestra el registro guardado por el juego (`--diag` para el diagnóstico) |

La carpeta `AddOns\AllRounderDev` puede ser un enlace a este repositorio para convivir con la versión publicada. Activa solo una de las dos.

Notas de cada versión en `docs/notas/` y cola de publicación en [docs/PUBLICACIONES.md](docs/PUBLICACIONES.md).

## Autoría

WarCrafted: creador y único mantenedor.

## Licencia

Pendiente de decidir (paso 0.2 de la hoja de ruta). Mientras tanto, todos los derechos reservados.
