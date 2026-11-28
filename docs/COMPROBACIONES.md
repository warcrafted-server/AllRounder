# Comprobaciones manuales en juego

## 0.1.0

Comprobado el 2026-11-27.

Con AllRounderDev activado:

- [x] Carga sin errores.
- [x] `/ar` muestra la ayuda.
- [x] `/ar version` muestra 0.1.0.
- [x] `/ar diag` y `/reload` escriben el diagnóstico.
- [x] El icono aparece en la lista de addons.

## 0.2.0

Comprobado el 2026-11-27: profesiones, recetas y pieza de pecho correctas, sin errores.

Con AllRounderDev activado:

- [x] Carga sin errores.
- [x] Tras abrir una profesión, `/ar diag` y `/reload` guardan las profesiones con su nivel, las recetas leídas y la pieza de pecho equipada.
- [x] Un combate no produce errores.

## 0.2.1

Comprobado el 2026-11-27.

- [x] El registro no muestra avisos nuevos.
- [x] Con el segundo personaje, al abrir Cocina se leen sus recetas.

## 0.3.0

Comprobado el 2026-11-27.

Con AllRounderDev activado:

- [x] Carga sin errores.
- [x] El botón del minimapa aparece abajo a la izquierda sin tapar otros botones.
- [x] Se arrastra alrededor del minimapa y conserva el sitio tras `/reload`.
- [x] Al pasar el ratón muestra el nombre y qué hace cada clic.
- [x] Clic izquierdo y derecho muestran la ayuda (la ventana aún no existe).
- [x] `/ar minimap` lo oculta y lo muestra; `/ar reset` lo recoloca.

## 0.4.0

Comprobado el 2026-11-27; solo falló el engranaje (corregido en 0.4.1).

- [x] Carga sin errores.
- [x] `/ar` y clic izquierdo del minimapa abren y cierran la ventana.
- [x] Se ven el retrato, el título, un solo botón de cerrar y el engranaje.
- [x] Las cinco pestañas aparecen bajo la ventana, la activa se distingue y se recuerda tras `/reload`.
- [x] Los estados vacíos se leen correctamente.
- [x] La línea de estado muestra clase, nivel, XP y descansado.
- [x] La ventana se arrastra y conserva el sitio.
- [x] `Esc` cierra la ventana.
- [ ] El engranaje y el clic derecho del minimapa abren los ajustes (el clic derecho sí).
- [x] Se pueden cambiar la escala, el idioma y el botón del minimapa, y usar Recolocar.
- [x] En combate no aparecen errores.

Capturas:

- ![Pestaña Ahora](img/0.4.0-ahora.png)
- ![Pestaña vacía](img/0.4.0-vacia.png)
- ![Ajustes](img/0.4.0-ajustes.png)

## 0.4.1

Comprobado el 2026-11-27.

- [x] El engranaje abre y cierra los ajustes.

## 0.5.1

Comprobado el 2026-11-27.

- [x] Carga sin errores.
- [x] `/ar diag` y `/reload`: el diagnóstico cuenta misiones, PNJ, libros y zonas.

## 0.8.0

Pendiente de comprobar (con AllRounderDev).

- [ ] Carga sin errores y sin tirón apreciable; `/ar diag` cuenta todas las tablas nuevas.
- [ ] Ahora: «Instructor: N hechizos nuevos» solo con hechizos que de verdad faltan; tras aprenderlos, desaparece.
- [ ] Ahora: las misiones de clase que salen son las que te puede dar el PNJ indicado; «Ruta» marca su posición.
- [ ] Ahora: una misión completada del registro aparece como «Completada: entrégala a…».
