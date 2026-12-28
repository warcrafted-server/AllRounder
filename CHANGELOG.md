# Changelog

Formato basado en [Keep a Changelog](https://keepachangelog.com/es-ES/1.1.0/) y versionado [SemVer](https://semver.org/lang/es/).

## [0.69.0] - 2026-12-28

Menor: diario del explorador, el mismo módulo que llevan otros addons de Campfire (el original, en `addon-kit`).

### Añadido
- **Diario del explorador.** Misiones, instructores, vendedores, hierbas, vetas, cofres y botín se apuntan solos mientras juegas y te dan medallas de bronce, plata y oro: una por cada oficio y otra por cada zona. Tiene su propia pestaña, debajo de las demás, a la derecha de la ventana.
- **Rangos,** de Explorador a Leyenda de Azeroth. Los de tu hermandad y tu grupo que tengan el diario ven el tuyo al señalarte.
- **Zonas de la semana.** Cada miércoles, dos zonas de las que sabemos poco valen el doble.
- **Compártelo y sella tus medallas.** Copia el enlace, mira los datos en tu navegador, pulsa Enviar y pega en el diario el código que te da. En la web tienes tu puesto en el ranking y los sitios que encontraste antes que nadie.

Nada sale de tu ordenador hasta que tú lo envías. Solo se apuntan sitios, misiones, precios y botín, nunca tu cuenta, reino, hermandad, chat ni otros jugadores. Se apaga en Opciones > AddOns > AllRounder.

## [0.68.0] - 2026-12-28

Menor: AllRounder se queda con tu personaje. Reúne también lo preparado en las versiones 0.33.0 a 0.67.4, que no se publicaron.

### Añadido
- **Colección:** todas las monturas y mascotas, cómo se consigue cada una, cuáles puede tener aún tu personaje, y los 40 libros de la biblioteca con su marca en el mapa.
- **Hechizos:** todo lo que enseña tu instructor, con su precio, separado en lo que toca ahora, lo que puedes saltarte y lo que viene. El botón «Entrenar todo» deja fuera lo que la guía de tu rama no pide.
- **Talentos:** el catálogo completo de cada clase y los puntos que deberías llevar a tu nivel.
- **Mazmorras como un diario:** los jefes en orden, cómo se luchan, sus habilidades, los enemigos peligrosos, cada misión con sus pasos y el botín que te conviene.
- **Plan de oro y consumibles recomendados** en Clase.
- **Colocar los elementos en pantalla:** los enseña todos con datos de muestra para que los arrastres a su sitio.

### Cambiado
- **Ventana nueva**, con el aspecto de la ventana de profesiones del juego y pestañas laterales.
- **Ahora** enseña una fila por tema: hasta cinco cosas que hacer ya y el resto debajo. Lo que ocultes se recupera desde las opciones.
- Las opciones están en las del juego: Esc → Opciones → AddOns → AllRounder.
- Usa mucha menos memoria.

### Eliminado
- Profesiones, recetas y materiales: ahora tienen su propio addon, ProfessionWise. Un aviso lo explica la primera vez que entras y deja copiar el nombre para buscarlo. También se van los objetivos de farmeo y la pestaña «Dónde conseguirlo».

### Corregido
- Tirones al pasar el ratón por objetos y criaturas.
- Misiones, instructores y criaturas que salían sin nombre o en otro idioma.
- Misiones que nunca llegaron al juego y hechizos que solo aprenden otras razas.
- Faltaba el botín más conocido de los jefes, como el Devastador de Herod.
- Hechizos que piden un talento que no tienes ya no salen como disponibles.

## [0.32.0] - 2026-12-02

### Añadido
- Tooltip de objeto: para qué misión, objetivo o material de tu ruta lo necesitas, si es reactivo de tus recetas o un libro de la biblioteca (con dónde se entrega), y la mejor fuente si te hace falta.

## [0.31.0] - 2026-12-02

### Añadido
- Registro de tus muertes y botín por PNJ (compartido por la cuenta; importa el de FarmAdvisor una vez) y comando `/ar loot` con lo registrado del objetivo.
- El tooltip de un PNJ muestra también tus objetivos de farmeo y los materiales que te faltan para la ruta de tus profesiones.
- La probabilidad del tooltip mezcla los datos con lo que has visto tú; «~» marca la no observada.

### Cambiado
- Los ajustes del tooltip pasan a la sección «Tooltip y botín».

## [0.30.0] - 2026-12-01

### Añadido
- Botón «Dónde» en los objetos de misión de Ahora y en los materiales de Profesiones.
- Mayús+clic en un enlace de objeto con la pestaña Dónde abierta lo consulta.

## [0.29.0] - 2026-12-01

### Añadido
- Pestaña Dónde: el objeto que consultas con quién lo suelta, quién lo vende, dónde recogerlo y qué receta lo fabrica, con botones para marcar el sitio; tus objetivos de farmeo y lo que te falta para tus misiones.

### Cambiado
- `/ar where` abre la pestaña Dónde.

## [0.28.0] - 2026-12-01

### Añadido
- `/ar where <objeto>`: de dónde sale un objeto (quién lo suelta y con qué probabilidad, quién lo vende, dónde recogerlo y qué receta lo fabrica), con las fuentes de tu zona primero.
- Objetivos de farmeo: `/ar goal <objeto> [cantidad]`, `/ar goal remove <objeto>` y `/ar goals`, con progreso y aviso al completarlos.
- Datos de las fuentes de reactivos, recetas y objetos de misión.

### Cambiado
- Datos actualizados con nuevas observaciones del juego.

## [0.27.0] - 2026-12-01

### Añadido
- Clase: mejoras del campamento en orden de prioridad para tu rama, con las que puedes poner tú y las que no se acumulan con tus buffos.
- Datos de las mejoras del campamento y su prioridad por rama, de las guías de Wowhead.

## [0.26.0] - 2026-12-01

### Añadido
- En pantalla: aviso de «Bien descansado» si llevas el saco de dormir y no tienes el beneficio o caduca en menos de 10 minutos.
- En pantalla: temporizador de la siesta del saco de dormir, con la cuenta atrás de la siguiente carga y aviso al completar las 3.

### Cambiado
- Datos actualizados desde wowdata 0.64.1: niveles de zona más ajustados (por ejemplo, Durotar 4-11 en lugar de 4-30).

## [0.25.0] - 2026-12-01

### Añadido
- Destello sobre menas, plantas, tesoros y objetos de misión cercanos, con brillo y tipos en Ajustes. No toca las placas del juego, para evitar el error de acción bloqueada del destello de FarmAdvisor.

### Corregido
- La ventana y los ajustes se pueden cerrar en combate.

## [0.24.0] - 2026-11-30

### Añadido
- Hitos: bolsas de Forever que faltaban: Cartera postal de Hyjal (18 huecos, cadena de Sebelia) y Bolsa roja (16, Nami en Vista Eterna).
- Hitos: Cartera Pielcorteza (18 huecos), con tu reputación con la Madriguera Pielcorteza, el coste y dónde comprarla.

### Cambiado
- Hitos: las bolsas que se ganan al final de una cadena avisan desde el primer paso y te llevan al paso que toca.

### Corregido
- Hitos: ya no se proponen como bolsa o arma las misiones que piden reputación (Armamento del Alba Argenta, Tesoro del Atemporal).

## [0.23.1] - 2026-11-30

### Corregido
- Profesiones: el instructor ya no cuenta como nuevas recetas que aprendiste ni las que piden más habilidad de la que tienes.
- Ahora: los objetos sin nombre en español muestran su zona en lugar del nombre en inglés.
- Mazmorras: el botín de los jefes aparece al cargar los objetos e incluye los verdes.
- Ajustes: el texto del tooltip ya no se sale del panel.

## [0.23.0] - 2026-11-29

### Añadido
- Pestaña Mazmorras: las de tu nivel y las siguientes, con ruta a la entrada, sus misiones (hechas, en curso, disponibles o qué te falta) y los jefes con su mejor botín.

### Cambiado
- Los datos incluyen las misiones de cada mazmorra y el nombre de sus jefes.

## [0.22.0] - 2026-11-29

### Añadido
- Ahora: libros de la biblioteca, con el libro más cercano y seguro para tu nivel, el próximo premio y la entrega al bibliotecario.

## [0.21.0] - 2026-11-29

### Añadido
- Profesiones: recetas que te convienen, con dónde comprarlas o conseguirlas y ruta al vendedor.

### Corregido
- Las recetas que se aprenden con un objeto muestran la habilidad que piden de verdad.
- Los precios ya no muestran partes a cero (por ejemplo, «15p» en vez de «15p 0c»).

## [0.20.1] - 2026-11-29

### Cambiado
- La Pesca recomienda zonas según lo observado en el juego: dónde ya no se escapan los peces y qué zonas se abren después.

## [0.20.0] - 2026-11-29

### Añadido
- Pestaña Profesiones: ruta de subida con el mínimo de materiales y dónde comprarlos, recetas nuevas del instructor, aviso de tope y zonas de recolección.
- Datos de recetas, reactivos y zonas de profesión.

## [0.19.0] - 2026-11-28

### Añadido
- Marcador de amenaza: tu porcentaje en grande sobre el retrato del objetivo, movible, con un ajuste para elegir barras, número o las dos formas.

## [0.18.0] - 2026-11-28

### Añadido
- Marcador de amenaza en pantalla con el porcentaje tuyo, de la mascota y del grupo sobre el enemigo actual, con aviso y ajustes propios.

## [0.17.1] - 2026-11-28

### Corregido
- La pestaña Clase distingue en Próximos niveles los hechizos del instructor, los talentos y los demás avisos.

## [0.17.0] - 2026-11-28

### Añadido
- Avisos de saco de dormir, bolsas, armas y mazmorras en Ahora y en los próximos niveles de Clase.
- Datos de misiones con bolsa grande o arma azul.

## [0.16.1] - 2026-11-28

### Corregido
- La pestaña Clase muestra solo hechizos conocidos, los talentos correspondientes al nivel actual y permite cambiar de rama desde sus detalles.

## [0.16.0] - 2026-11-28

### Añadido
- Pestaña Clase: rama, rotación, talentos, estadísticas, instructor, misiones de clase y próximos niveles.
- Datos de las guías de clase.
- El registro guarda la pila de las acciones bloqueadas.

## [0.15.0] - 2026-11-28

### Eliminado
- Contador de alcance al objetivo y `/ar alcance`: el juego solo permite dar tramos y desde lejos no resultaba útil.

## [0.14.0] - 2026-11-28

### Añadido
- Tooltip de PNJ con objetivos de misión, objetos que suelta o vende e instructores con hechizos nuevos; configurable y disponible también en combate.
- El tooltip muestra tres líneas como máximo y permite verlas todas al mantener Mayús.

## [0.13.1] - 2026-11-28

### Corregido
- El contador seguía diciendo «Demasiado cerca» estando lejos: los hechizos de cuerpo a cuerpo (Golpe de raptor) responden a cualquier distancia y ya no se consultan.
- Estando muy lejos dice «Acércate: más de N m» en lugar de un tramo demasiado amplio.

## [0.13.0] - 2026-11-28

### Añadido
- `/ar alcance <texto>`: guarda lo que responde cada consulta de alcance al objetivo, para calibrar el contador.

### Corregido
- El contador decía «Demasiado cerca» estando lejos porque contaba los hechizos de mascota y otros que no son de ataque.

## [0.12.0] - 2026-11-28

### Añadido
- En pantalla: contador de alcance aproximado al objetivo para atacar a distancia, con avisos de alcance, demasiado cerca y tramos para acercarse.
- Ajustes: activar el contador, mostrar «A tiro» y cambiar su escala.

## [0.11.0] - 2026-11-28

### Añadido
- En pantalla: aviso de buffos encima del marco del personaje con la comida, el campamento y los buffos de tu clase que conoces y no llevas, o que caducan en menos de 2 minutos; se oculta en ciudades y se arrastra.
- En pantalla: huecos libres sobre los botones de bolsa (y por separado en bolsas especiales y de componentes) y tu dinero en su tooltip.
- Ajustes: sección «En pantalla» para activar o desactivar cada elemento; «Recolocar» y `/ar reset` también los devuelven a su sitio.

## [0.10.1] - 2026-11-28

### Cambiado
- Ahora: bajo cada objetivo se ve de dónde sale (quién lo suelta, quién lo vende) en lugar de repetir la misión; si no se sabe, lo dice.
- Las fuentes de los objetivos incluyen lo que el colector ha visto caer al jugar, delante de las de QuestieDB.

## [0.10.0] - 2026-11-28

### Añadido
- Ahora: cada objetivo pendiente de las misiones del registro (objetos, bichos y objetos de mundo) con quién lo suelta y con qué probabilidad, quién lo vende o dónde está, y ruta al sitio más cercano.
- Ahora: beneficios de campamento disponibles o a punto de caducar, descanso al máximo e hitos del Legado (niveles 25, 45 y 60; 150, 225 y 300 en profesiones de fabricación).
- Datos de objetivos de misión y de dónde están sus PNJ y objetos (QuestieDB).

## [0.9.0] - 2026-11-28

### Añadido
- Ahora: misiones con recompensa azul o mejor a tu alcance y objetos que te faltan para las misiones del registro.

## [0.8.0] - 2026-11-28

### Añadido
- Pestaña Ahora con recomendaciones reales: hechizos nuevos en el instructor (y los de los próximos niveles), misiones de clase disponibles según nivel, raza, previas y cadenas, y misiones listas para entregar, con el PNJ más cercano de tu facción y la ruta.

### Cambiado
- Los hechizos de instructor se sacan de las tablas del cliente con sus rangos y sin talentos, pasivos ni hechizos raciales de otras razas.

## [0.7.0] - 2026-11-28

### Añadido
- Datos de instructores (hechizos de clase y de profesión, e instructores por clase y profesión), vendedores, recetas, mazmorras, botín de jefes, servicios, nodos de recolección y objetos de misión, extraídos de las DB2 del cliente y de QuestieDB.
- Misiones de clase, de mazmorra y con recompensas importantes con sus requisitos, cadenas, dadores y entregas; PNJ con nombre en inglés, facción y posición.

### Cambiado
- Lo observado en el juego sigue teniendo prioridad; los costes de instructor y la probabilidad de botín solo se publican si se han visto.

## [0.6.0] - 2026-11-27

### Cambiado
- La licencia pasa de WNCL-TP-1.0 a GPL-3.0-or-later, para poder incluir datos de misiones de Questie (GPL-3.0). Las versiones anteriores conservan su licencia.

## [0.5.1] - 2026-11-27

### Añadido
- Datos generados desde wowdata incluidos en el addon: misiones, PNJ, libros de la biblioteca y niveles de zona.

### Cambiado
- El generador ya no publica los datos manuales de wowdata, cuya procedencia no está documentada; los hechizos de instructor se rehacen más adelante desde los datos del cliente.

## [0.5.0] - 2026-11-27

### Añadido
- Generador de datos desde wowdata (misiones, PNJ, hechizos de instructor, libros de la biblioteca y niveles de zona) con validación, informe y lista de huecos. Solo publica datos de fuentes propias, del juego o de Wowhead; lo que falte se consultará en vivo a Questie.
- Base de datos del addon: nombres en el idioma elegido y recuento de datos en el diagnóstico.

## [0.4.1] - 2026-11-27

### Corregido
- El engranaje de la ventana no abría los ajustes.

## [0.4.0] - 2026-11-27

### Añadido
- Ventana principal con pestañas, estado del personaje y tema visual de Lorewake.
- Lista con detalle reutilizable y pestaña Ahora con recomendaciones del motor.
- Panel de ajustes: idioma, escala de la ventana, botón del minimapa y recolocar.

## [0.3.0] - 2026-11-27

### Añadido
- Motor de recomendaciones que ordena lo que merece la pena hacer.
- Marcar destinos en el mapa del juego, con cómo llegar a otras zonas.
- Botón del minimapa con las tres recomendaciones principales y los comandos /ar minimap y /ar reset.

## [0.2.1] - 2026-11-27

### Corregido
- Una lista de recetas aún sin cargar ya no se guarda como escaneo ni sustituye a uno anterior.
- Avisos en el registro por un evento de hechizos que no existe en Forever.

## [0.2.0] - 2026-11-27

### Añadido
- Núcleo: eventos agrupados, módulos que se activan según el cliente y ajustes declarativos.
- Lectura del personaje, la ubicación, las misiones y las auras.
- Lectura de profesiones y recetas, equipo, hechizos conocidos y talentos.

## [0.1.2] - 2026-11-27

### Corregido
- Las pruebas fallaban en una copia limpia del repositorio.

## [0.1.1] - 2026-11-27

### Añadido
- Licencia WNCL-TP-1.0.
- Identificador del proyecto de CurseForge.

## [0.1.0] - 2026-11-26

### Añadido
- Esqueleto del addon: comandos /ar y /allrounder, registro a disco y diagnóstico.
- Herramientas de empaquetado, publicación y lectura del registro.

## [0.0.1] - 2026-11-26

### Añadido
- Planificación de la fusión de Lorewake y Farm Advisor.
- README, CHANGELOG, TODO y VERSION.
