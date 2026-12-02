# English

## 0.32.0 (2026-12-02)

Item tooltips now tell you what the item is for: the quest, farming goal or profession route material it covers and how much is missing, whether it is a reagent for your recipes (in grey) or a library book (with how many you have and where to hand it in). If you still need it, the tooltip also shows the best NPC to get it from, with the drop chance mixed with your own loot record. You can turn item tooltips off under **Tooltip and loot**.

## 0.31.0 (2026-12-02)

AllRounder now records the NPCs you kill and what they drop (shared by the account, and it imports FarmAdvisor's record once), so `/ar loot` shows what the NPC you are targeting has dropped. The tooltip of an NPC also lists the items you still need for your quests, your farming goals and the materials missing for your professions' levelling routes. Its drop chances mix the collected data with what you have seen yourself, and a «~» marks the chances you have not observed. The tooltip settings now live under **Tooltip and loot**, where you can turn profession materials off.

## 0.30.0 (2026-12-01)

The **Now** tab adds a **Where** button to quest objectives that are items: it opens the **Where to get it** tab with that item looked up. **Professions** does the same for the materials of a levelling route: each missing material gets a **Where: <name>** button (up to three, the ones you lack the most first). You can also **Shift+click** any item link (bags, chat, tooltips) while the **Where to get it** tab is open to look that item up; if the chat edit box is active, the click still inserts the link as usual.

## 0.29.0 (2026-12-01)

The **Where to get it** tab now shows the item you look up with its sources: which NPCs drop it and how often, who sells it and for how much, where to gather it and which recipe crafts it. Each source tells you its zone, marks your zone with a badge and adds Mark and Route buttons to send the spot to TomTom. Below, **Your goals** shows the progress of your farming goals and **Missing for your quests** lists the items you still need for the quests in your log; **Show where** switches the item you are looking up. `/ar where <item>` now opens this tab.

## 0.28.0 (2026-12-01)

`/ar where <item>` tells you where to get an item: which NPCs drop it and how often, who sells it and for how much, where to gather it and which recipe crafts it, with your zone's sources first. You can also set farming goals with `/ar goal <item> [amount]`, check their progress against what you carry in your bags with `/ar goals` and remove them with `/ar goal remove <item>`; when you reach the amount you asked for, AllRounder warns you once, which can be turned off in Settings.

## 0.27.0 (2026-12-01)

The Class tab adds a "Camp upgrades" section between your branch guide and the trainer. It lists the camp upgrades in the priority order of your branch's guide, marks the ones you can place yourself with a learned profession and warns when a class buff you already have doesn't stack with an upgrade. The ones the guide recommends avoiding go last, without a number. The section only appears from level 5, when camping unlocks, and changes with your branch.

## 0.26.0 (2026-12-01)

If you carry the sleeping bag, a "Well Rested" reminder appears on screen when you don't have its benefit yet or it expires in less than 10 minutes; it only shows up while the bag is off cooldown. While you nap, a timer tells you how long until the next stack of the benefit and how many you have, warns you when you reach all 3 and reminds you that you can get up. The timer goes away when you stand up, enter combat or stop resting. It can be turned off in Settings → On screen.

## 0.25.0 (2026-12-01)

A glow marks the nearest ore, herb, treasure and quest object using the client's soft target. Brightness, range and the kinds that glow are set in Settings. It only reads the game's nameplate, so it does not touch it and does not cause the blocked action error of FarmAdvisor's glow. If FarmAdvisor's glow is active, AllRounder warns and leaves its own off.

## 0.24.0 (2026-11-30)

Bag milestones now warn from the first step of the chain and take you to the step that is due, and there is a new milestone for the Barkskin Satchel with your Barkskin Burrow reputation, its cost and where to buy it. Also added the Forever bags that were missing from the milestones: the Hyjal postal satchel (18 slots, Sebelia's chain) and the red bag (16 slots, Nami in Everlook). Quests that require reputation (Argent Dawn armaments) are no longer suggested as bag or weapon milestones.

## 0.23.1 (2026-11-30)

Fixed four issues: the trainer no longer counts recipes you already know or recipes that need more skill than you have, world objects without a Spanish name show their zone instead of the English name, dungeon bosses show their loot once item data loads and include green items, and the tooltip text in Settings no longer overflows.

# Español

## 0.32.0 (2026-12-02)

El tooltip de un objeto dice ahora para qué te sirve: la misión, el objetivo de farmeo o el material de la ruta de tu profesión al que corresponde y cuánto te falta, si es un reactivo de tus recetas (en gris) o un libro de la biblioteca (con cuántos llevas y dónde se entrega). Si aún te hace falta, el tooltip muestra también el mejor PNJ del que conseguirlo, con la probabilidad mezclada con tu registro de botín. Puedes desactivar el tooltip de objeto en **Tooltip y botín**.

## 0.31.0 (2026-12-02)

AllRounder registra ahora los PNJ que matas y lo que sueltan (por cuenta, e importa una vez el registro de FarmAdvisor), así que `/ar loot` muestra lo que ha soltado el PNJ que tienes como objetivo. El tooltip de un PNJ muestra además los objetos que te faltan para tus misiones, tus objetivos de farmeo y los materiales que te faltan para la ruta de tus profesiones. Sus probabilidades mezclan los datos recogidos con lo que has visto tú, y «~» marca las que no has observado. Los ajustes del tooltip están ahora en **Tooltip y botín**, donde puedes desactivar los materiales de profesión.

## 0.30.0 (2026-12-01)

La pestaña **Ahora** añade un botón **Dónde** a los objetivos de misión de tipo objeto: abre la pestaña **Dónde conseguirlo** con ese objeto consultado. **Profesiones** hace lo mismo con los materiales de la ruta de subida: cada material que falte lleva un botón **Dónde: <nombre>** (hasta tres, primero los que más te faltan). Además, con **Mayús+clic** en un enlace de objeto (bolsas, chat, tooltips) y la pestaña **Dónde conseguirlo** abierta se consulta ese objeto; si estás escribiendo en el chat, el clic sigue pegando el enlace como siempre.

## 0.29.0 (2026-12-01)

La pestaña **Dónde conseguirlo** muestra ahora el objeto que consultas con sus fuentes: qué PNJ lo sueltan y con qué probabilidad, quién lo vende y a qué precio, dónde recogerlo y qué receta lo fabrica. Cada fuente indica su zona, marca la tuya con una insignia y añade los botones Marcar y Ruta para enviar el sitio a TomTom. Debajo, **Tus objetivos** muestra el progreso de tus objetivos de farmeo y **Te falta para tus misiones** lista los objetos que aún necesitas para las misiones de tu registro; **Ver dónde** cambia el objeto consultado. `/ar where <objeto>` abre ahora esta pestaña.

## 0.28.0 (2026-12-01)

`/ar where <objeto>` dice de dónde sale un objeto: qué PNJ lo sueltan y con qué probabilidad, quién lo vende y a qué precio, dónde recogerlo y qué receta lo fabrica, con las fuentes de tu zona primero. También puedes fijar objetivos de farmeo con `/ar goal <objeto> [cantidad]`, ver su progreso con lo que llevas en las bolsas con `/ar goals` y quitarlos con `/ar goal remove <objeto>`; al conseguir la cantidad pedida, AllRounder avisa una vez, algo que se puede desactivar en Ajustes.

## 0.27.0 (2026-12-01)

La pestaña Clase añade una sección «Mejoras del campamento» entre la guía de tu rama y el instructor. Muestra las mejoras en el orden de prioridad de la guía de tu rama, marca las que puedes poner tú con una profesión aprendida y avisa cuando un buffo de clase que ya llevas no se acumula con una mejora. Las que la guía recomienda evitar van al final, sin número. La sección solo sale a partir del nivel 5, cuando se desbloquea el campamento, y cambia con tu rama.

## 0.26.0 (2026-12-01)

Si llevas el saco de dormir, en pantalla aparece un aviso de «Bien descansado» cuando todavía no tienes su beneficio o caduca en menos de 10 minutos; solo sale si el saco no está en reutilización. Mientras duermes, un temporizador indica cuánto falta para la siguiente carga del beneficio y cuántas llevas, avisa al llegar a las 3 y recuerda que ya puedes levantarte. El temporizador desaparece al levantarte, al entrar en combate o al dejar de descansar. Se puede desactivar en Ajustes → En pantalla.

## 0.25.0 (2026-12-01)

Un destello marca la mena, planta, tesoro y objeto de misión más cercanos usando el objetivo suave del cliente. El brillo y los tipos que destellan se ajustan en Ajustes; el alcance lo fija el juego (unas 15-20 yardas). Solo lee la placa del juego, así que no la toca ni provoca el error de acción bloqueada del destello de FarmAdvisor. Si el de FarmAdvisor está activo, AllRounder avisa y deja el suyo apagado.

## 0.24.0 (2026-11-30)

Los hitos de bolsa ahora avisan desde el primer paso de la cadena y te llevan al paso que toca, y hay un hito nuevo para la Cartera Pielcorteza con tu reputación con la Madriguera Pielcorteza, su coste y dónde comprarla. Además, se añaden las bolsas de Forever que faltaban en los hitos: la Cartera postal de Hyjal (18 huecos, cadena de Sebelia) y la Bolsa roja (16 huecos, Nami en Vista Eterna). Las misiones que piden reputación (armamento del Alba Argenta) ya no se proponen como hito de bolsa o arma.

## 0.23.1 (2026-11-30)

Corregidos cuatro fallos: el instructor ya no cuenta como nuevas las recetas que ya sabes ni las que piden más habilidad de la que tienes, los objetos del mundo sin nombre en español muestran su zona en lugar del nombre en inglés, los jefes de las mazmorras muestran su botín cuando cargan los objetos e incluyen los verdes, y el texto del tooltip en Ajustes ya no se sale del panel.
