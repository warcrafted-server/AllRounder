# Comprobaciones manuales en juego

## 0.14.0

Pendiente de comprobar.

- [ ] Pasar el ratón por un enemigo que suelta un objeto de una misión, uno que cuenta para matar, un vendedor y el instructor de clase; revisar sus líneas y mantener Mayús para verlas todas.
- [ ] Probar los ajustes del tooltip activado/desactivado y su visibilidad en combate; comprobar que no aparecen errores.

## 0.13.1

Pendiente de comprobar (cazador, fuera y dentro de combate).

- [ ] Pegado y en la zona muerta: «Demasiado cerca». A distancia de disparo: «A tiro».
- [ ] Un paso fuera del alcance: «Acércate: menos de 5 m». Mucho más lejos: «Acércate: más de 5 m».
- [ ] Lo mismo en combate, sin avisos de «acción bloqueada».

## 0.13.0

Muestras tomadas el 2026-11-28 fuera de combate: los objetos de 5 a 40 m aciertan en las cinco posiciones; los dos rangos de Golpe de raptor responden «sí» siempre.

## 0.12.0

Probada el 2026-11-28: decía «Demasiado cerca» estando lejos y no mostraba metros (corregido en 0.13.0, pendiente de comprobar).

- [ ] Cazador: objetivo a más de 40 m, entre 35 y 40 m, a tiro y demasiado cerca; confirmar que el texto indica tramos aproximados.
- [ ] El contador se actualiza en combate y se puede arrastrar también durante el combate.
- [ ] Los ajustes permiten ocultarlo, ocultar «A tiro» y cambiar la escala.
- [ ] Con objetivo seleccionado, `/ar diag` y `/reload` guardan `range` en el diagnóstico.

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

Comprobado en parte el 2026-11-28 (druida de nivel 12).

- [x] Carga sin errores.
- [x] Ahora: con todo aprendido y la cadena de Forma de oso hecha, solo salen en «Más adelante» los hechizos del nivel 14 y «Nuevas lecciones» (Mathrengyl Garroso). Sin ruta hasta tener el nivel, como debe ser.
- [ ] Ahora: «Instructor: N hechizos nuevos» al subir de nivel y desaparece tras aprenderlos.
- [ ] Ahora: «Ruta» de una misión de clase disponible marca al PNJ.
- [ ] Ahora: una misión completada del registro aparece como «Completada: entrégala a…».

## 0.9.0

Comprobado en parte el 2026-11-28.

- [x] Ahora: «Te faltan N × objeto» para las misiones del registro con objetos por recoger.
- [ ] Ahora: misiones con recompensa azul cercanas a tu nivel, con su dador.

## 0.10.0

Comprobado en parte el 2026-11-28 (druida): carga sin errores y salen los objetivos de objeto y de «encontrar». «Mecanismos eléctricos» (1579) no tiene fuente en QuestieDB; se completará con lo que vea el colector.

- [ ] Ahora: cada objetivo pendiente (objetos, bichos que matar, objetos que usar) con «Lo sueltan…», «Lo vende…» u «Objetivo…»; «Ruta» lleva al sitio más cercano y el objetivo desaparece al cumplirlo.
- [ ] Ahora: «Beneficios de campamento disponibles» fuera de una ciudad sin el buff de campamento, y aviso cuando le quedan menos de 5 minutos.
- [ ] Carga sin errores ni tirón con las dos tablas nuevas.

## 0.10.1

Comprobado el 2026-11-28 con el cazador: la pestaña Ahora funciona en general (fuentes bajo cada objetivo, misiones de clase e instructor). Quedan matices sin concretar.

## 0.11.0

Visto en el juego el 2026-11-28: «se ve bien». Sin confirmar punto por punto.

- [ ] Fuera de una ciudad, encima del marco del personaje: iconos de comida, campamento y los buffos de tu clase que no llevas (druida: Marca de lo salvaje y Espinas). Desaparecen al ponértelos y vuelven con cuenta atrás cuando les quedan menos de 2 minutos.
- [ ] En ciudad o en una posada el aviso se oculta.
- [ ] Se puede arrastrar; tras `/reload` sigue donde lo dejaste; «Recolocar» lo devuelve encima del personaje.
- [ ] Número de huecos libres sobre la mochila (rojo a 0) y, en una bolsa especial, sobre su botón. Al pasar el ratón por una bolsa, el tooltip dice tu dinero.
- [ ] Ajustes → En pantalla: desactivar cada uno lo quita al momento.
