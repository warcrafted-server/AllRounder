-- Generado por tools/generar_datos.py desde wowdata 0.62.1. No editar a mano.
-- Datos de juego de World of Warcraft (c) Blizzard Entertainment.
local ADDON, AR = ...
AR.Data = AR.Data or {}
AR.Data.quests = {}
local t = AR.Data.quests
do local function bloque()
  t[1] = { name = { es = "Magia de las Sombras" }, lvl = 4, giver = { 382 }, o = "juego" }
  t[5] = { name = { es = "La hambruna de Gato" }, lvl = 20, xp = 402, giver = { 288 }, o = "juego" }
  t[6] = { name = { es = "La recompensa por Garrick Piesuaves" }, lvl = 5, xp = 340, giver = { 823 }, turnin = { 823 }, choice = { 60, 3070, 6076 }, o = "juego" }
  t[7] = { name = { es = "La limpieza del campamento kóbold" }, lvl = 2, xp = 170, giver = { 197 }, turnin = { 197 }, o = "juego" }
  t[9] = { name = { es = "Campos de la muerte" }, lvl = 15, xp = 1082, giver = { 233 }, turnin = { 233 }, choice = { 1561, 3578, 276695 }, o = "juego" }
  t[11] = { name = { es = "Recompensas por los gnolls Zarparrío" }, lvl = 10, xp = 850, giver = { 963 }, turnin = { 963 }, choice = { 2238, 2249, 287059 }, o = "juego" }
  t[12] = { name = { es = "Las Milicias del Pueblo" }, lvl = 12, xp = 900, giver = { 234 }, turnin = { 234 }, o = "juego" }
  t[13] = { name = { es = "Las Milicias del Pueblo" }, lvl = 14, xp = 1004, giver = { 234 }, turnin = { 234 }, o = "juego" }
  t[14] = { name = { es = "Las Milicias del Pueblo" }, lvl = 17, xp = 1648, giver = { 234 }, turnin = { 234 }, choice = { 1480, 1566, 12296, 270006 }, o = "juego" }
  t[15] = { name = { es = "Investigar la Mina del Eco" }, lvl = 3, xp = 250, giver = { 197 }, turnin = { 197 }, o = "juego" }
  t[17] = { name = { es = "Componentes de Uldaman", en = "Uldaman Reagent Run" }, giver = { 1470 }, lvl = 42, req = 38, races = { 1, 3, 4, 7, 95 }, prevAny = { 2500 }, turnin = { 1470 }, items = { 9030 }, o = "juego" }
  t[18] = { name = { es = "Hermandad de ladrones" }, lvl = 4, xp = 360, giver = { 823 }, turnin = { 823 }, choice = { 1159, 1161, 2224, 5579, 5580 }, o = "juego" }
  t[19] = { name = { es = "Tharil'zun" }, lvl = 25, xp = 2626, giver = { 382 }, o = "juego" }
  t[20] = { name = { es = "La amenaza de los Roca Negra" }, lvl = 21, xp = 1700, giver = { 382 }, turnin = { 382 }, o = "juego" }
  t[21] = { name = { es = "Escarmuza en la Mina del eco" }, lvl = 5, xp = 450, giver = { 197 }, turnin = { 197 }, choice = { 2186, 2691, 11192 }, o = "juego" }
  t[22] = { name = { es = "Pastel de hígado de dentosangre" }, lvl = 12, xp = 927, giver = { 235 }, turnin = { 235 }, rewards = { 724, 2697 }, o = "juego" }
  t[26] = { name = { es = "Una lección que aprender", en = "A Lesson to Learn" }, lvl = 16, req = 16, next = 29, classes = { "DRUID" }, races = { 4 }, giver = { 4217 }, turnin = { 11802 }, o = "juego" }
  t[27] = { name = { es = "Una lección que aprender", en = "A Lesson to Learn" }, lvl = 16, req = 16, next = 28, classes = { "DRUID" }, races = { 6 }, giver = { 3033 }, turnin = { 11802 }, o = "juego" }
  t[28] = { name = { es = "La prueba del lago", en = "Trial of the Lake" }, lvl = 16, req = 16, next = 30, classes = { "DRUID" }, races = { 6 }, prevAny = { 27 }, giver = { 11802 }, turnin = { 11799 }, o = "juego" }
  t[29] = { name = { es = "La prueba del lago", en = "Trial of the Lake" }, lvl = 16, req = 16, next = 272, classes = { "DRUID" }, races = { 4 }, prevAny = { 26 }, giver = { 11802 }, turnin = { 11799 }, o = "juego" }
  t[30] = { name = { es = "La prueba del león marino", en = "Trial of the Sea Lion" }, lvl = 16, req = 16, next = 31, classes = { "DRUID" }, races = { 6 }, prevAny = { 28 }, giver = { 11799 }, turnin = { 11802 }, o = "juego" }
  t[31] = { name = { es = "Forma acuática", en = "Aquatic Form" }, lvl = 16, req = 16, classes = { "DRUID" }, races = { 6 }, prevAny = { 30 }, giver = { 11802 }, turnin = { 3033 }, items = { 16608, 263411 }, o = "juego" }
  t[33] = { name = { es = "Los lobos cruzan la frontera" }, lvl = 2, xp = 170, giver = { 196 }, turnin = { 196 }, choice = { 80, 6070 }, o = "juego" }
  t[34] = { name = { es = "Una visita poco grata" }, lvl = 24, xp = 2008, giver = { 342 }, turnin = { 342 }, o = "juego" }
  t[35] = { name = { es = "Más preocupaciones" }, lvl = 10, xp = 420, giver = { 240 }, turnin = { 261 }, o = "juego" }
  t[36] = { name = { es = "Estofado de los Páramos de Poniente" }, lvl = 10, xp = 420, giver = { 238 }, turnin = { 235 }, o = "juego" }
  t[37] = { name = { es = "Encuentra a los guardias perdidos" }, lvl = 10, xp = 210, giver = { 261 }, o = "juego" }
  t[38] = { name = { es = "Estofado de los Páramos de Poniente" }, lvl = 13, xp = 927, giver = { 235 }, turnin = { 235 }, rewards = { 728, 733 }, o = "juego" }
  t[39] = { name = { es = "Entrega el informe de Thomas" }, lvl = 10, xp = 1050, giver = { 261 }, turnin = { 240 }, o = "juego" }
  t[40] = { name = { es = "Un peligro con olor a pescado" }, lvl = 10, xp = 85, giver = { 241 }, turnin = { 240 }, o = "juego" }
  t[45] = { name = { es = "Descubre el destino de Rolf" }, lvl = 10, xp = 420, o = "juego" }
  t[47] = { name = { es = "Intercambio de polvo de oro" }, lvl = 7, xp = 625, giver = { 241 }, turnin = { 241 }, o = "juego" }
  t[52] = { name = { es = "Proteger la frontera" }, lvl = 10, xp = 625, giver = { 261 }, turnin = { 261 }, rewards = { 858 }, o = "juego" }
  t[54] = { name = { es = "Informa en Villadorada" }, lvl = 5, xp = 230, giver = { 197 }, turnin = { 240 }, o = "juego" }
  t[55] = { name = { es = "Morbent Vil" }, o = "juego" }
  t[56] = { name = { es = "Vigilancia nocturna" }, lvl = 24, xp = 1494, giver = { 264 }, turnin = { 264 }, o = "juego" }
  t[57] = { name = { es = "Vigilancia nocturna" }, lvl = 26, xp = 2163, giver = { 264 }, o = "juego" }
  t[58] = { name = { es = "Vigilancia nocturna" }, req = 18, lvl = 30, races = { 1, 3, 4, 7, 95 }, giver = { 264 }, turnin = { 264 }, prevAny = { 57 }, bag = 10, o = "juego" }
  t[59] = { name = { es = "Armadura de tela y cuero" }, lvl = 10, xp = 210, giver = { 240 }, choice = { 1171, 2237 }, o = "juego" }
  t[60] = { name = { es = "Las velas de los kobolds" }, lvl = 7, xp = 480, giver = { 253 }, turnin = { 253 }, o = "juego" }
  t[61] = { name = { es = "Un envío para Ventormenta" }, lvl = 7, xp = 800, giver = { 253 }, turnin = { 279 }, choice = { 1177, 1178, 2454 }, o = "juego" }
  t[62] = { name = { es = "La Mina Abisal" }, lvl = 7, xp = 480, giver = { 240 }, turnin = { 240 }, o = "juego" }
  t[63] = { name = { es = "La llamada del agua", en = "Call of Water" }, lvl = 23, req = 20, next = 100, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 220 }, giver = { 5901 }, turninObj = { 113791 }, o = "juego" }
  t[64] = { name = { es = "La reliquia olvidada" }, lvl = 12, xp = 927, giver = { 237 }, turnin = { 237 }, rewards = { 1179, 4541 }, o = "juego" }
  t[65] = { name = { es = "La hermandad de los Defias", en = "The Defias Brotherhood" }, lvl = 18, xp = 1350, giver = { 234 }, turnin = { 266 }, req = 14, next = 132, races = { 1, 3, 4, 7, 95 }, o = "juego" }
  t[66] = { name = { es = "La leyenda de Stalvan" }, lvl = 28, xp = 230, giver = { 265 }, turnin = { 267 }, o = "juego" }
  t[67] = { name = { es = "La leyenda de Stalvan" }, lvl = 28, xp = 1150, giver = { 267 }, o = "juego" }
  t[68] = { name = { es = "La leyenda de Stalvan" }, o = "juego" }
  t[69] = { name = { es = "La leyenda de Stalvan" }, o = "juego" }
  t[71] = { name = { es = "Informa a Thomas" }, lvl = 10, xp = 210, turnin = { 261 }, o = "juego" }
  t[73] = { name = { es = "<TXT> No hay recompensa" }, lvl = 1, o = "juego" }
  t[76] = { name = { es = "La Cantera de Jaspe" }, lvl = 10, xp = 850, giver = { 240 }, turnin = { 240 }, o = "juego" }
  t[83] = { name = { es = "Pañuelos de lino rojo" }, lvl = 9, xp = 775, giver = { 278 }, turnin = { 278 }, rewards = { 983, 2575 }, o = "juego" }
  t[84] = { name = { es = "Vuelve con Billy" }, lvl = 6, xp = 140, giver = { 246 }, turnin = { 247 }, o = "juego" }
  t[85] = { name = { es = "El collar perdido" }, lvl = 6, xp = 140, giver = { 246 }, turnin = { 247 }, o = "juego" }
  t[86] = { name = { es = "Un pastel para Billy" }, lvl = 6, xp = 410, giver = { 247 }, turnin = { 246 }, o = "juego" }
  t[87] = { name = { es = "Dientes de oro" }, lvl = 8, xp = 875, giver = { 247 }, turnin = { 246 }, rewards = { 1359 }, o = "juego" }
  t[88] = { name = { es = "¡Princesa debe morir!" }, lvl = 9, xp = 775, giver = { 244 }, turnin = { 244 }, choice = { 1173, 1182, 11191 }, o = "juego" }
  t[89] = { name = { es = "La reconstrucción del puente" }, lvl = 20, xp = 1596, giver = { 341 }, turnin = { 341 }, choice = { 1303, 1304, 1310 }, o = "juego" }
  t[90] = { name = { es = "Kebab de lobo salpimentado" }, lvl = 25, xp = 2060, giver = { 272 }, turnin = { 272 }, rewards = { 1017 }, o = "juego" }
  t[91] = { name = { es = "Ley de Salomón" }, lvl = 23, xp = 1850, giver = { 900 }, turnin = { 900 }, o = "juego" }
  t[92] = { name = { es = "Estofado de Crestagrana" }, lvl = 18, xp = 1390, giver = { 343 }, turnin = { 343 }, rewards = { 1082, 2699 }, o = "juego" }
  t[95] = { name = { es = "La venganza de Sven" }, lvl = 25, xp = 1030, giver = { 311 }, o = "juego" }
  t[96] = { name = { es = "La llamada del agua", en = "Call of Water" }, lvl = 23, req = 20, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 100 }, giver = { 5895 }, turnin = { 5901 }, items = { 5177 }, o = "juego" }
  t[100] = { name = { es = "La llamada del agua", en = "Call of Water" }, lvl = 23, req = 20, next = 96, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 63 }, giverObj = { 113791 }, turnin = { 5895 }, o = "juego" }
  t[101] = { name = { es = "El Tótem de castigo" }, lvl = 25, xp = 2550, giver = { 265 }, o = "juego" }
  t[102] = { name = { es = "En patrulla por Páramos de Poniente" }, lvl = 14, xp = 1004, giver = { 821 }, turnin = { 821 }, choice = { 710, 1154 }, o = "juego" }
  t[106] = { name = { es = "Jóvenes enamorados" }, lvl = 6, xp = 140, giver = { 251 }, turnin = { 252 }, o = "juego" }
  t[107] = { name = { es = "Una nota para William" }, lvl = 6, xp = 140, giver = { 248 }, turnin = { 253 }, o = "juego" }
  t[109] = { name = { es = "Habla con Gryan Mantorrecio" }, lvl = 10, xp = 625, giver = { 237, 240 }, turnin = { 234 }, o = "juego" }
  t[111] = { name = { es = "Habla con la abuelita" }, lvl = 6, xp = 140, giver = { 252 }, turnin = { 248 }, o = "juego" }
  t[112] = { name = { es = "La recolección de Kelp" }, lvl = 7, xp = 320, giver = { 253 }, turnin = { 253 }, o = "juego" }
  t[114] = { name = { es = "La fuga" }, lvl = 7, xp = 800, giver = { 253 }, turnin = { 251 }, rewards = { 118 }, o = "juego" }
  t[115] = { name = { es = "Magia de las Sombras" }, lvl = 23, xp = 2369, giver = { 382 }, o = "juego" }
  t[116] = { name = { es = "Tiempos de sequía" }, lvl = 15, xp = 1082, giver = { 346 }, turnin = { 346 }, o = "juego" }
  t[117] = { name = { es = "Cebatruenos" }, lvl = 15, giver = { 239 }, turnin = { 239 }, rewards = { 1262 }, o = "juego" }
  t[118] = { name = { es = "El precio de unas herraduras" }, lvl = 18, xp = 350, giver = { 415 }, turnin = { 514 }, o = "juego" }
  t[119] = { name = { es = "Vuelve con Verner" }, lvl = 18, xp = 695, giver = { 514 }, turnin = { 415 }, o = "juego" }
  t[120] = { name = { es = "Mensajero a Páramos de Poniente" }, lvl = 14, xp = 505, giver = { 344 }, turnin = { 466 }, o = "juego" }
  t[121] = { name = { es = "Mensajero a Páramos de Poniente" }, lvl = 14, xp = 258, giver = { 466 }, turnin = { 344 }, o = "juego" }
  t[122] = { name = { es = "Escamas de barriga" }, lvl = 18, xp = 1751, giver = { 415 }, turnin = { 415 }, choice = { 1302, 6092 }, o = "juego" }
  t[123] = { name = { es = "El Coleccionista" }, lvl = 10, xp = 210, turnin = { 240 }, o = "juego" }
  t[124] = { name = { es = "El aullido de los gnolls" }, lvl = 20, xp = 1184, giver = { 415 }, turnin = { 415 }, o = "juego" }
  t[125] = { name = { es = "Las herramientas perdidas" }, lvl = 16, xp = 875, giver = { 341 }, turnin = { 341 }, rewards = { 2313 }, o = "juego" }
  t[126] = { name = { es = "El aullido de las colinas" }, lvl = 25, xp = 2060, giver = { 415 }, choice = { 1319, 2910 }, o = "juego" }
  t[127] = { name = { es = "Pescado a la venta" }, lvl = 21, xp = 1250, giver = { 381 }, turnin = { 381 }, rewards = { 3663, 3680 }, o = "juego" }
  t[128] = { name = { es = "La recompensa de Roca Negra" }, lvl = 25, xp = 2060, giver = { 903 }, o = "juego" }
  t[129] = { name = { es = "Una comida gratis" }, lvl = 15, xp = 566, giver = { 379 }, turnin = { 464 }, o = "juego" }
  t[130] = { name = { es = "Una visita al herborista" }, lvl = 15, xp = 278, giver = { 464 }, turnin = { 342 }, o = "juego" }
  t[131] = { name = { es = "Un ramo de narcisos" }, lvl = 15, xp = 278, giver = { 342 }, turnin = { 379 }, rewards = { 1326 }, o = "juego" }
  t[132] = { name = { es = "La hermandad de los Defias", en = "The Defias Brotherhood" }, lvl = 18, xp = 695, giver = { 266 }, turnin = { 234 }, req = 14, next = 135, races = { 1, 3, 4, 7, 95 }, prevAny = { 65 }, o = "juego" }
  t[135] = { name = { es = "La hermandad de los Defias", en = "The Defias Brotherhood" }, lvl = 18, xp = 695, giver = { 234 }, turnin = { 332 }, req = 14, next = 141, races = { 1, 3, 4, 7, 95 }, prevAny = { 132 }, o = "juego" }
  t[136] = { name = { es = "El tesoro escondido del capitán Sanders" }, o = "juego" }
  t[140] = { name = { en = "Captain Sander's Hidden Treasure", es = "El tesoro escondido del capitán Sanders" }, req = 10, lvl = 16, giverObj = { 34 }, turninObj = { 33 }, prevAny = { 139 }, bag = 8, o = "questie" }
  t[141] = { name = { es = "La hermandad de los Defias", en = "The Defias Brotherhood" }, lvl = 18, xp = 350, giver = { 332 }, turnin = { 234 }, req = 14, next = 142, races = { 1, 3, 4, 7, 95 }, prevAny = { 135 }, o = "juego" }
  t[142] = { name = { es = "La hermandad de los Defias", en = "The Defias Brotherhood" }, lvl = 18, xp = 1390, giver = { 234 }, turnin = { 234 }, req = 14, next = 155, races = { 1, 3, 4, 7, 95 }, prevAny = { 141 }, o = "juego" }
  t[143] = { name = { es = "Mensajero a Páramos de Poniente" }, lvl = 14, xp = 402, giver = { 344 }, turnin = { 234 }, o = "juego" }
  t[144] = { name = { es = "Mensajero a Villa Oscura" }, lvl = 14, xp = 206, giver = { 234 }, turnin = { 344 }, o = "juego" }
  t[145] = { name = { es = "Mensajero a Villa Oscura" }, lvl = 18, xp = 1030, giver = { 344 }, turnin = { 263 }, o = "juego" }
  t[146] = { name = { es = "Mensajero a Villa Oscura" }, lvl = 18, xp = 350, giver = { 263 }, turnin = { 344 }, o = "juego" }
  t[147] = { name = { es = "La persecución" }, lvl = 10, xp = 850, giver = { 240 }, turnin = { 240 }, choice = { 1183, 1360 }, o = "juego" }
  t[148] = { name = { es = "Suministros de Villa Oscura" }, lvl = 24, xp = 505, giver = { 289 }, turnin = { 265 }, o = "juego" }
  t[149] = { name = { es = "Hilo de pelo de fantasma" }, lvl = 24, xp = 505, giver = { 265 }, turnin = { 302 }, o = "juego" }
  t[150] = { name = { es = "Cazadores furtivos" }, lvl = 20, xp = 1596, giver = { 381 }, turnin = { 381 }, o = "juego" }
  t[151] = { name = { es = "La pobre y vieja Blanchy" }, lvl = 14, xp = 1288, giver = { 238 }, turnin = { 238 }, races = { 1, 3, 4, 7, 95 }, bag = 8, o = "juego" }
  t[153] = { name = { es = "Pañuelos rojos de cuero" }, lvl = 15, xp = 1050, giver = { 878 }, turnin = { 878 }, choice = { 3511, 5944, 12295 }, o = "juego" }
  t[154] = { name = { es = "Devuelve el peine" }, lvl = 24, xp = 206, giver = { 302 }, turnin = { 265 }, o = "juego" }
  t[155] = { name = { es = "La hermandad de los Defias", en = "The Defias Brotherhood" }, lvl = 18, xp = 1751, giver = { 467 }, turnin = { 234 }, req = 14, next = 166, races = { 1, 3, 4, 7, 95 }, prevAny = { 142 }, o = "juego" }
  t[157] = { name = { es = "Devolver el pelo" }, lvl = 24, xp = 1494, giver = { 265 }, turnin = { 289 }, o = "juego" }
  t[158] = { name = { es = "Zumo de zombi" }, lvl = 24, xp = 505, giver = { 289 }, o = "juego" }
  t[159] = { name = { es = "Entrega de zumo" }, o = "juego" }
  t[163] = { name = { es = "Cerro del Cuervo" }, lvl = 20, xp = 402, giver = { 633 }, turnin = { 288 }, o = "juego" }
  t[164] = { name = { es = "Entrega a Sven" }, lvl = 23, xp = 953, giver = { 633 }, turnin = { 311 }, o = "juego" }
  t[165] = { name = { es = "El ermitaño" }, lvl = 25, xp = 1030, giver = { 633 }, turnin = { 289 }, o = "juego" }
  t[166] = { name = { es = "La hermandad de los Defias", en = "The Defias Brotherhood" }, lvl = 22, xp = 6386, giver = { 234 }, choice = { 2041, 2042, 6087 }, req = 14, races = { 1, 3, 4, 7, 95 }, prevAny = { 155 }, turnin = { 234 }, o = "juego" }
  t[167] = { name = { es = "Oh, hermano...", en = "Oh Brother. . ." }, lvl = 20, req = 15, races = { 1, 3, 4, 7, 95 }, giver = { 656 }, turnin = { 656 }, items = { 1893, 270012, 270013 }, o = "juego" }
  t[168] = { name = { es = "La recolección de Tarjetas del Sindicato Minero", en = "Collecting Memories" }, giver = { 656 }, lvl = 18, req = 14, races = { 1, 3, 4, 7, 95 }, turnin = { 656 }, items = { 2036, 2037, 270007 }, o = "juego" }
  t[169] = { name = { es = "SE BUSCA: Gath'Ilzogg" }, lvl = 26, xp = 2730, o = "juego" }
  t[173] = { name = { es = "Ferocanis en el bosque" }, lvl = 28, xp = 1184, giver = { 663 }, o = "juego" }
  t[174] = { name = { es = "Mira las estrellas" }, lvl = 25, xp = 2060, giver = { 276 }, turnin = { 276 }, o = "juego" }
  t[175] = { name = { es = "Mira las estrellas" }, lvl = 25, xp = 1030, giver = { 276 }, o = "juego" }
  t[176] = { name = { es = "SE BUSCA: Hogger" }, lvl = 11, xp = 875, turnin = { 240 }, choice = { 6084, 6085, 6215, 270000 }, o = "juego" }
  t[177] = { name = { es = "Mira las estrellas" }, o = "juego" }
  t[178] = { name = { es = "Theocritus recupera el colgante" }, o = "juego" }
  t[180] = { name = { es = "SE BUSCA: Teniente Fangore" }, lvl = 26, xp = 2650, turnin = { 344 }, o = "juego" }
  t[184] = { name = { es = "La escritura de Furlbrow" }, o = "juego" }
  t[193] = { name = { es = "Domina la pantera" }, o = "juego" }
  t[199] = { name = { es = "Se aproxima una oscura amenaza" }, o = "juego" }
  t[202] = { name = { es = "Coronel Kurzen" }, o = "juego" }
  t[208] = { name = { es = "Caza mayor" }, o = "juego" }
  t[214] = { name = { es = "Pañuelos rojos de seda", en = "Red Silk Bandanas" }, lvl = 17, xp = 3038, giver = { 820 }, choice = { 2074, 2089, 6094, 270005 }, req = 14, races = { 1, 3, 4, 7, 95 }, prevAny = { 155 }, turnin = { 820 }, o = "juego" }
  t[219] = { name = { es = "Desaparecido en combate" }, o = "juego" }
  t[220] = { name = { es = "La llamada del agua", en = "Call of Water" }, lvl = 23, req = 20, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1534 }, giver = { 5899 }, turnin = { 5901 }, items = { 6637 }, o = "juego" }
  t[221] = { name = { es = "Ferocanis en el bosque" }, o = "juego" }
  t[224] = { name = { es = "En defensa de las tierras del rey" }, giver = { 1089 }, o = "juego" }
  t[226] = { name = { es = "Con los lobos en los talones" }, lvl = 21, xp = 1288, giver = { 893 }, turnin = { 893 }, o = "juego" }
  t[228] = { name = { es = "Mor'Ladim" }, o = "juego" }
  t[237] = { name = { es = "En defensa de las tierras del rey" }, giver = { 1091 }, o = "juego" }
  t[239] = { name = { es = "El Cuartel Arroyoeste necesita ayuda" }, lvl = 10, xp = 210, giver = { 240 }, turnin = { 963 }, o = "juego" }
  t[244] = { name = { es = "Gnolls invasores" }, lvl = 16, xp = 290, giver = { 464 }, turnin = { 1070 }, o = "juego" }
  t[246] = { name = { es = "Evaluar la amenaza" }, lvl = 17, xp = 950, giver = { 1070 }, turnin = { 1070 }, o = "juego" }
  t[248] = { name = { es = "Ver más allá" }, o = "juego" }
  t[249] = { name = { es = "Morganth" }, o = "juego" }
  t[253] = { name = { es = "La novia del embalsamador" }, o = "juego" }
  t[255] = { name = { es = "Mercenarios" }, lvl = 19, giver = { 1139 }, o = "juego" }
  t[256] = { name = { es = "SE BUSCAN: Chok'sul" }, o = "juego" }
  t[261] = { name = { es = "El sendero Escarlata", en = "Down the Scarlet Path" }, lvl = 39, req = 34, next = 1052, races = { 1, 3, 4, 7, 95 }, giver = { 1182 }, turnin = { 1182 }, o = "juego" }
  t[263] = { name = { es = "En defensa de las tierras del rey" }, lvl = 15, giver = { 1090 }, o = "juego" }
  t[267] = { name = { es = "La amenaza trogg" }, giver = { 1092 }, o = "juego" }
  t[271] = { name = { es = "La venganza de Vyrin" }, o = "juego" }
  t[272] = { name = { es = "La prueba del león marino", en = "Trial of the Sea Lion" }, lvl = 16, req = 16, next = 5061, classes = { "DRUID" }, races = { 4, 95 }, prevAny = { 29 }, giver = { 11799 }, turnin = { 11802 }, o = "juego" }
  t[276] = { name = { es = "Patas sucias" }, o = "juego" }
  t[287] = { name = { es = "Poblado Peloescarcha" }, o = "juego" }
  t[289] = { name = { es = "La tripulación maldita" }, o = "juego" }
  t[291] = { name = { es = "Los informes" }, giver = { 1252 }, o = "juego" }
  t[294] = { name = { es = "La venganza de Ormer" }, o = "juego" }
  t[299] = { name = { es = "Desvelando el pasado", en = "Uncovering the Past" }, lvl = 27, req = 22, next = 98216, races = { 1, 3, 4, 7, 95 }, giver = { 1077 }, turnin = { 1077 }, items = { 2913 }, o = "questie" }
  t[301] = { name = { es = "Informe a Forjaz" }, o = "juego" }
  t[302] = { name = { es = "Pólvora para Vetaferro" }, o = "juego" }
  t[303] = { name = { es = "La guerra contra los Hierro Negro", en = "The Dark Iron War" }, lvl = 30, req = 22, next = 378, races = { 1, 3, 4, 7, 95 }, giver = { 1074 }, turnin = { 1074 }, o = "juego" }
  t[304] = { name = { es = "Una misión hedionda" }, o = "juego" }
  t[305] = { name = { es = "La búsqueda del equipo de excavación" }, o = "juego" }
  t[307] = { name = { es = "Zarpas asquerosas" }, lvl = 15, xp = 1364, turnin = { 1343 }, giver = { 1343 }, choice = { 3160, 3161, 3166 }, o = "juego" }
  t[310] = { name = { es = "Cerveza rivales" }, giver = { 1375 }, o = "juego" }
  t[311] = { name = { es = "Vuleve con Marleth" }, o = "juego" }
  t[312] = { name = { es = "La reserva robada de Tundra MacGrann" }, giver = { 1266 }, o = "juego" }
  t[314] = { name = { es = "La protección del rebaño" }, o = "juego" }
  t[315] = { name = { es = "La cerveza perfecta" }, giver = { 1374 }, o = "juego" }
  t[319] = { name = { es = "Un favor a cambio de un barril de tajada" }, giver = { 1374 }, o = "juego" }
  t[320] = { name = { es = "Vuelve con Bramiz" }, giver = { 1374 }, o = "juego" }
  t[323] = { name = { es = "Prueba de valor" }, o = "juego" }
  t[325] = { name = { es = "Armado y listo" }, o = "juego" }
  t[333] = { name = { es = "Harlan necesita un nuevo suministro" }, lvl = 2, xp = 40, giver = { 1427 }, o = "juego" }
  t[335] = { name = { es = "Una noble cerveza", en = "A Noble Brew" }, lvl = 30, req = 25, next = 336, races = { 1, 3, 4, 7, 95 }, giver = { 1435 }, turnin = { 1435 }, o = "juego" }
  t[336] = { name = { es = "Una noble cerveza", en = "A Noble Brew" }, lvl = 30, req = 25, next = 397, races = { 1, 3, 4, 7, 95 }, prevAny = { 335 }, giver = { 1435 }, turnin = { 1439 }, o = "questie" }
  t[337] = { name = { es = "Un libro de Historia viejo" }, o = "juego" }
  t[343] = { name = { es = "Hablando de fortaleza" }, o = "juego" }
  t[347] = { name = { es = "Mineral de Rethban" }, o = "juego" }
  t[350] = { name = { es = "Mira por un viejo amigo", en = "Look to an Old Friend" }, lvl = 31, req = 16, next = 2745, races = { 1, 3, 4, 7, 95 }, prevAny = { 393 }, giver = { 332 }, turnin = { 482 }, o = "questie" }
  t[353] = { name = { es = "Una entrega a Pico Tormenta" }, lvl = 15, xp = 1050, giver = { 1416 }, turnin = { 1343 }, o = "juego" }
  t[356] = { name = { es = "Patrulla de la retaguardia", en = "Rear Guard Patrol" }, lvl = 11, req = 6, next = 99156, races = { 2, 5, 6, 8, 96 }, giver = { 1495 }, turnin = { 1495 }, o = "juego" }
  t[373] = { name = { es = "La carta sin enviar", en = "The Unsent Letter" }, giver = { 639 }, lvl = 22, req = 16, next = 389, races = { 1, 3, 4, 7, 95 }, turnin = { 1646 }, o = "juego" }
  t[377] = { name = { es = "Crimen y castigo", en = "Crime and Punishment" }, lvl = 26, xp = 4400, giver = { 270 }, choice = { 2033, 2906, 270029 }, req = 22, races = { 1, 3, 4, 7, 95 }, turnin = { 270 }, o = "juego" }
  t[378] = { name = { es = "La furia mora en las profundidades", en = "The Fury Runs Deep" }, giver = { 1074 }, lvl = 27, req = 22, races = { 1, 3, 4, 7, 95 }, prevAny = { 303 }, turnin = { 1074 }, items = { 1264, 3562, 270036 }, o = "juego" }
  t[386] = { name = { es = "Lo que sucece alrededor…", en = "What Comes Around..." }, lvl = 25, xp = 4200, giver = { 859 }, choice = { 1317, 3400, 270027 }, req = 22, races = { 1, 3, 4, 7, 95 }, turnin = { 859 }, o = "juego" }
  t[387] = { name = { es = "Detener el motín", en = "Quell The Uprising" }, giver = { 1719 }, lvl = 26, req = 22, races = { 1, 3, 4, 7, 95 }, turnin = { 1719 }, o = "juego" }
  t[388] = { name = { es = "El color de la sangre", en = "The Color of Blood" }, giver = { 1721 }, lvl = 26, req = 22, races = { 1, 3, 4, 7, 95 }, turnin = { 1721 }, o = "juego" }
  t[389] = { name = { es = "Bazil Thredd", en = "Bazil Thredd" }, lvl = 22, req = 16, next = 391, races = { 1, 3, 4, 7, 95 }, prevAny = { 373 }, giver = { 1646 }, turnin = { 1719 }, o = "juego" }
  t[391] = { name = { es = "El motín de las Mazmorras", en = "The Stockade Riots" }, giver = { 1719 }, lvl = 29, req = 16, next = 392, races = { 1, 3, 4, 7, 95 }, prevAny = { 389 }, turnin = { 1719 }, o = "juego" }
  t[392] = { name = { es = "Extraño visitante", en = "The Curious Visitor" }, lvl = 29, req = 16, next = 393, races = { 1, 3, 4, 7, 95 }, prevAny = { 391 }, giver = { 1719 }, turnin = { 1646 }, o = "questie" }
  t[393] = { name = { es = "Sombras del pasado", en = "Shadow of the Past" }, lvl = 29, req = 16, next = 350, races = { 1, 3, 4, 7, 95 }, prevAny = { 392 }, giver = { 1646 }, turnin = { 332 }, o = "questie" }
  t[394] = { name = { es = "La cabeza de la bestia", en = "The Head of the Beast" }, lvl = 31, req = 16, next = 395, races = { 1, 3, 4, 7, 95 }, prevAny = { 434 }, giver = { 482 }, turnin = { 332 }, o = "questie" }
  t[395] = { name = { es = "El fin de la Hermandad", en = "Brotherhood's End" }, lvl = 31, req = 16, next = 396, races = { 1, 3, 4, 7, 95 }, prevAny = { 394 }, giver = { 332 }, turnin = { 1646 }, o = "questie" }
  t[396] = { name = { es = "Una audiencia con el Rey", en = "An Audience with the King" }, lvl = 31, req = 16, races = { 1, 3, 4, 7, 95 }, prevAny = { 395 }, giver = { 1646 }, turnin = { 1749 }, items = { 2933 }, best = 3, o = "juego" }
  t[397] = { name = { es = "Nos has hecho un gran servicio", en = "You Have Served Us Well" }, lvl = 30, req = 25, classes = { "WARLOCK" }, races = { 1, 7 }, prevAny = { 336 }, giver = { 1435 }, turnin = { 1733 }, items = { 3556 }, o = "juego" }
  t[399] = { name = { es = "Principios humildes" }, lvl = 15, xp = 1082, giver = { 1646 }, turnin = { 1646 }, o = "juego" }
  t[408] = { name = { es = "La Cripta de la Familia" }, o = "juego" }
  t[412] = { name = { es = "Operación Recombobulador" }, o = "juego" }
  t[413] = { name = { es = "Cerveza negra Brillante" }, giver = { 1374 }, o = "juego" }
  t[414] = { name = { es = "Cerveza negra para Kadrell" }, giver = { 1959 }, o = "juego" }
  t[416] = { name = { es = "Mata ratas" }, lvl = 11, giver = { 1340 }, o = "juego" }
  t[418] = { name = { es = "Morcillas de Thelsamar" }, giver = { 1963 }, o = "juego" }
  t[434] = { name = { es = "El ataque", en = "The Attack!" }, lvl = 31, req = 16, next = 394, races = { 1, 3, 4, 7, 95 }, prevAny = { 2746 }, giver = { 7766 }, turnin = { 482 }, o = "questie" }
  t[436] = { name = { es = "La excavación de Vetaferro" }, lvl = 18, giver = { 1105 }, o = "juego" }
  t[447] = { name = { es = "Una fórmula mortal", en = "A Recipe For Death" }, lvl = 12, req = 9, next = 450, races = { 2, 5, 6, 8, 96 }, giver = { 1937 }, turnin = { 2055 }, items = { 3448 }, o = "juego" }
  t[450] = { name = { es = "Una fórmula mortal", en = "A Recipe For Death" }, lvl = 15, req = 9, next = 451, races = { 2, 5, 6, 8, 96 }, prevAny = { 447 }, giver = { 2055 }, turnin = { 1937 }, o = "juego" }
  t[451] = { name = { es = "Una fórmula mortal", en = "A Recipe For Death" }, lvl = 18, req = 9, races = { 2, 5, 6, 8, 96 }, prevAny = { 450 }, giver = { 1937 }, turnin = { 2055 }, items = { 2458, 2459, 3451, 3582, 276723 }, o = "juego" }
  t[456] = { name = { es = "El equilibrio de la naturaleza" }, lvl = 2, xp = 170, giver = { 2079 }, choice = { 5394, 11187 }, o = "juego" }
  t[457] = { name = { es = "El equilibrio de la naturaleza" }, giver = { 2079 }, o = "juego" }
  t[458] = { name = { es = "La protectora de los bosques" }, lvl = 1, giver = { 2077 }, o = "juego" }
  t[459] = { name = { es = "La protectora de los bosques" }, giver = { 1992 }, o = "juego" }
  t[464] = { name = { es = "Estandartes de batalla" }, o = "juego" }
  t[465] = { name = { es = "La estrategia de Nek'rosh" }, o = "juego" }
  t[466] = { name = { es = "Búsqueda de incendicita" }, o = "juego" }
  t[468] = { name = { es = "Preséntate ante el montaraz Rockgar" }, o = "juego" }
  t[470] = { name = { es = "Abriéndose paso entre los mocos" }, req = 19, lvl = 24, races = { 1, 3, 4, 7, 95 }, giver = { 2111 }, turnin = { 2111 }, bag = 10, o = "juego" }
  t[471] = { name = { es = "Deberes de aprendiz" }, o = "juego" }
  t[474] = { name = { es = "Derrota a Nek'rosh" }, o = "juego" }
  t[475] = { name = { es = "Una brisa problemática" }, giver = { 2078 }, o = "juego" }
  t[476] = { name = { es = "Corrupción en Tuercepinos" }, o = "juego" }
  t[483] = { name = { es = "Las Reliquias del Despertar" }, giver = { 2078 }, o = "juego" }
  t[486] = { name = { es = "Ursal el Violento" }, o = "juego" }
  t[487] = { name = { es = "El camino a Darnassus" }, giver = { 2151 }, o = "juego" }
  t[488] = { name = { es = "Las apuestas de Zenn" }, giver = { 2150 }, o = "juego" }
  t[489] = { name = { es = "¡Búsqueda de redención!" }, giver = { 2081 }, o = "juego" }
  t[490] = { name = { es = "Recompensa: Fúrbolg Tuercepino" }, lvl = 8, giver = { 2155 }, o = "juego" }
  t[500] = { name = { es = "La recompensa Aplastacresta" }, o = "juego" }
  t[512] = { name = { es = "Nobles muertes" }, o = "juego" }
  t[525] = { name = { es = "Más misterios" }, o = "juego" }
  t[531] = { name = { en = "Vyrin's Revenge", es = "La venganza de Vyrin" }, req = 15, lvl = 20, races = { 1, 3, 4, 7, 95 }, giver = { 1187 }, turnin = { 1156 }, prevAny = { 271 }, bag = 10, o = "questie" }
  t[538] = { name = { es = "Costasur" }, o = "juego" }
  t[540] = { name = { es = "Proteger el conocimiento" }, o = "juego" }
  t[542] = { name = { es = "Vuelve con Milton" }, o = "juego" }
  t[543] = { name = { es = "La Tiara Perenolde" }, o = "juego" }
  t[544] = { name = { es = "Colarse en la cárcel", en = "Prison Break In" }, lvl = 33, req = 30, races = { 2, 5, 6, 8, 96 }, giver = { 2410 }, turnin = { 2410 }, o = "questie" }
  t[545] = { name = { es = "Las patrullas de Dalaran", en = "Dalaran Patrols" }, lvl = 35, req = 30, next = 92434, races = { 2, 5, 6, 8, 96 }, prev = { 544, 93680 }, giver = { 2410 }, turnin = { 2410 }, o = "questie" }
  t[579] = { name = { es = "La biblioteca de Ventormenta" }, giver = { 2504 }, o = "juego" }
  t[620] = { name = { es = "La banda con monograma" }, lvl = 50, o = "juego" }
  t[626] = { name = { en = "Cortello's Riddle", es = "El enigma de Cortello" }, req = 35, lvl = 51, giverObj = { 2555 }, turninObj = { 2556 }, prevAny = { 625 }, bag = 14, o = "questie" }
  t[631] = { name = { es = "El puente Thandol" }, o = "juego" }
  t[633] = { name = { es = "El puente Thandol" }, o = "juego" }
  t[659] = { name = { es = "Sospechas de una nueva Peste" }, o = "juego" }
  t[681] = { name = { es = "Mansión Redilnorte" }, o = "juego" }
  t[691] = { name = { es = "Valer su peso en oro" }, o = "juego" }
  t[704] = { name = { es = "El sino de Agmond", en = "Agmond's Fate" }, giver = { 1344 }, lvl = 38, req = 30, races = { 1, 3, 4, 7, 95 }, prevAny = { 739 }, turnin = { 1344 }, items = { 4980, 270059, 270060 }, o = "juego" }
  t[707] = { name = { es = "¡Vetaferro te necesita!", en = "Ironband Wants You!" }, lvl = 37, req = 30, next = 738, races = { 1, 3, 4, 7, 95 }, giver = { 1356 }, turnin = { 1344 }, o = "questie" }
  t[709] = { name = { es = "La solución a la maldición", en = "Solution to Doom" }, giver = { 2785 }, lvl = 40, req = 30, turnin = { 2785 }, items = { 4746, 270074, 270075 }, o = "juego" }
  t[720] = { name = { es = "Un signo de esperanza", en = "A Sign of Hope" }, lvl = 35, req = 35, next = 721, races = { 1, 3, 4, 7, 95 }, giverObj = { 2868 }, turnin = { 2910 }, o = "juego" }
  t[721] = { name = { es = "Un signo de esperanza", en = "A Sign of Hope" }, lvl = 35, req = 35, next = 722, races = { 1, 3, 4, 7, 95 }, prevAny = { 720 }, giver = { 2910 }, turnin = { 2909 }, o = "juego" }
  t[722] = { name = { es = "El amuleto de los secretos", en = "Amulet of Secrets" }, lvl = 40, req = 35, next = 723, races = { 1, 3, 4, 7, 95 }, prevAny = { 721 }, giver = { 2909 }, turnin = { 2909 }, o = "juego" }
  t[723] = { name = { es = "Tener fe en el porvenir", en = "Prospect of Faith" }, lvl = 40, req = 35, next = 724, races = { 1, 3, 4, 7, 95 }, prevAny = { 722 }, giver = { 2909 }, turnin = { 2910 }, o = "juego" }
  t[724] = { name = { es = "Tener fe en el porvenir", en = "Prospect of Faith" }, lvl = 40, req = 35, next = 725, races = { 1, 3, 4, 7, 95 }, prevAny = { 723 }, giver = { 2910 }, turnin = { 2916 }, o = "juego" }
  t[725] = { name = { es = "Avertir de la amenaza", en = "Passing Word of a Threat" }, lvl = 40, req = 35, next = 726, races = { 1, 3, 4, 7, 95 }, prevAny = { 724 }, giver = { 2916 }, turnin = { 2918 }, o = "juego" }
  t[726] = { name = { es = "Avertir de la amenaza", en = "Passing Word of a Threat" }, lvl = 40, req = 35, next = 762, races = { 1, 3, 4, 7, 95 }, prevAny = { 725 }, giver = { 2918 }, turnin = { 2916 }, o = "juego" }
  t[738] = { name = { es = "Encontrar a Agmond", en = "Find Agmond" }, lvl = 38, req = 30, next = 739, races = { 1, 3, 4, 7, 95 }, giver = { 1344 }, turninObj = { 2875 }, items = { 1529, 2776, 4982 }, o = "juego" }
  t[739] = { name = { es = "Murdaloc", en = "Murdaloc" }, lvl = 42, req = 30, next = 704, races = { 1, 3, 4, 7, 95 }, prevAny = { 738 }, giverObj = { 2875 }, turnin = { 1344 }, items = { 4983 }, o = "juego" }
  t[743] = { name = { es = "Las Viento Furioso son un peligro" }, lvl = 8, xp = 700, giver = { 2985 }, o = "juego" }
  t[745] = { name = { es = "Compartir la tierra" }, lvl = 8, xp = 700, giver = { 2993 }, o = "juego" }
  t[746] = { name = { es = "Una excavación de los enanos" }, lvl = 8, xp = 700, giver = { 2993 }, choice = { 4969, 4970 }, o = "juego" }
  t[747] = { name = { es = "Empieza la caza" }, lvl = 2, xp = 170, giver = { 2980 }, turnin = { 2980 }, choice = { 4910, 4954 }, o = "juego" }
  t[748] = { name = { es = "Pozos envenenados" }, lvl = 5, xp = 450, giver = { 2948 }, o = "juego" }
  t[750] = { name = { es = "La caza sigue" }, lvl = 3, xp = 250, giver = { 2980 }, turnin = { 2980 }, choice = { 4908, 4913 }, o = "juego" }
  t[752] = { name = { es = "Una humilde contribución" }, lvl = 2, xp = 85, giver = { 2981 }, turnin = { 2991 }, choice = { 247840, 247841, 247846 }, o = "juego" }
  t[753] = { name = { es = "Una humilde contribución" }, lvl = 3, xp = 250, giver = { 2991 }, turnin = { 2981 }, o = "juego" }
  t[755] = { name = { es = "Ritos de la Madre Tierra" }, lvl = 3, xp = 250, giver = { 2981 }, turnin = { 2982 }, o = "juego" }
  t[757] = { name = { es = "Rito de la fuerza" }, lvl = 4, xp = 450, giver = { 2982 }, turnin = { 2981 }, choice = { 1382, 1383, 2137, 5776, 5777 }, o = "juego" }
  t[761] = { name = { es = "La caza de los aguilones" }, lvl = 6, xp = 675, giver = { 2947 }, o = "juego" }
  t[762] = { name = { es = "Un embajador de mal", en = "An Ambassador of Evil" }, lvl = 44, req = 35, next = 1139, races = { 1, 3, 4, 7, 95 }, prevAny = { 726 }, giver = { 2916 }, turnin = { 2918 }, items = { 4987 }, o = "juego" }
  t[763] = { name = { es = "Ritos de la Madre Tierra" }, lvl = 5, xp = 340, giver = { 2981 }, turnin = { 2993 }, o = "juego" }
  t[766] = { name = { es = "Mazzranache" }, lvl = 8, xp = 700, giver = { 3055 }, choice = { 4972, 4973 }, o = "juego" }
  t[767] = { name = { es = "Rito de la Visión" }, lvl = 6, xp = 55, giver = { 2993 }, turnin = { 3054 }, o = "juego" }
  t[770] = { name = { es = "La capa del demonio marcado" }, o = "juego" }
  t[771] = { name = { es = "Rito de la Visión" }, lvl = 7, xp = 625, giver = { 3054 }, o = "juego" }
  t[780] = { name = { es = "Los jabaguerreros" }, lvl = 4, xp = 450, giver = { 2980 }, turnin = { 2980 }, rewards = { 4540, 6059 }, o = "juego" }
  t[781] = { name = { es = "Ataque al Campamento Narache" }, lvl = 4, xp = 360, turnin = { 2981 }, rewards = { 4911 }, o = "juego" }
  t[783] = { name = { es = "Una amenaza del interior" }, lvl = 1, xp = 40, giver = { 823 }, turnin = { 197 }, o = "juego" }
  t[785] = { name = { es = "Una alianza estratégica" }, lvl = 8, o = "juego" }
  t[827] = { name = { es = "Roca del Cráneo" }, o = "juego" }
  t[838] = { name = { es = "Scholomance" }, o = "juego" }
  t[865] = { name = { es = "Los cuernos de raptor", en = "Raptor Horns" }, lvl = 18, req = 13, next = 1491, giver = { 3446 }, turnin = { 3446 }, items = { 5342, 5343 }, o = "juego" }
  t[870] = { name = { es = "Las Charcas del Olvido", en = "The Forgotten Pools" }, lvl = 13, req = 10, next = 877, races = { 2, 5, 6, 8, 96 }, giver = { 3448 }, turnin = { 3448 }, o = "juego" }
  t[877] = { name = { es = "El Oasis Estancado", en = "The Stagnant Oasis" }, lvl = 16, req = 10, next = 880, races = { 2, 5, 6, 8, 96 }, prevAny = { 870 }, giver = { 3448 }, turnin = { 3448 }, o = "juego" }
  t[880] = { name = { es = "Fuentes de vida", en = "Altered Beings" }, lvl = 16, req = 10, races = { 2, 5, 6, 8, 96 }, prevAny = { 877 }, giver = { 3448 }, turnin = { 3448 }, o = "juego" }
  t[886] = { name = { es = "El oasis de Los Baldíos", en = "The Barrens Oases" }, lvl = 10, req = 10, next = 870, races = { 2, 5, 6, 8, 96 }, giver = { 5769 }, turnin = { 3448 }, o = "questie" }
  t[887] = { name = { es = "Los filibusteros del Mar del Sur" }, lvl = 14, xp = 750, giver = { 3391 }, o = "juego" }
  t[894] = { name = { es = "El churumbele" }, o = "juego" }
  t[908] = { name = { es = "Entre ruinas" }, lvl = 27, o = "juego" }
  t[909] = { name = { es = "Barón Aquanis" }, lvl = 30, o = "juego" }
  t[914] = { name = { es = "Líderes del Colmillo", en = "Leaders of the Fang" }, giver = { 5770 }, lvl = 22, req = 11, races = { 2, 5, 6, 8, 96 }, prevAny = { 1490 }, turnin = { 5770 }, items = { 6504, 6505, 270018 }, o = "juego" }
  t[916] = { name = { es = "El veneno de la Tejemadera" }, giver = { 2082 }, o = "juego" }
  t[917] = { name = { es = "Huevo de Tejemadera" }, giver = { 2082 }, o = "juego" }
  t[918] = { name = { es = "Semillas de Brezomadera" }, giver = { 2080 }, o = "juego" }
  t[919] = { name = { es = "Brotes de Brezomadera" }, giver = { 2080 }, o = "juego" }
  t[920] = { name = { es = "Las invocaciones de Tenaron" }, giver = { 2082 }, o = "juego" }
  t[921] = { name = { es = "La corona de la Tierra" }, giver = { 3514 }, o = "juego" }
  t[922] = { name = { es = "Rellian Verdeguja" }, giver = { 2080 }, o = "juego" }
  t[923] = { name = { es = "Los tumores" }, giver = { 3517 }, o = "juego" }
  t[927] = { name = { es = "El corazón musgoso" }, o = "juego" }
  t[928] = { name = { es = "La corona de la Tierra" }, giver = { 3514 }, o = "juego" }
  t[929] = { name = { es = "La corona de la Tierra" }, giver = { 3515 }, o = "juego" }
  t[930] = { name = { es = "El fruto resplandeciente" }, o = "juego" }
  t[931] = { name = { es = "Flora luminosa" }, o = "juego" }
  t[932] = { name = { es = "Odio enraizado" }, giver = { 3567 }, o = "juego" }
  t[933] = { name = { es = "La corona de la Tierra" }, giver = { 3515 }, o = "juego" }
  t[937] = { name = { es = "El claro encantado" }, o = "juego" }
  t[945] = { name = { es = "La fuga de Therylune" }, o = "juego" }
  t[947] = { name = { es = "La cueva de los champiñones" }, lvl = 17, xp = 1250, giver = { 3583 }, o = "juego" }
  t[953] = { name = { es = "La caída de Ameth'Aran" }, lvl = 12, xp = 900, turnin = { 3639 }, giver = { 3639 }, o = "juego" }
  t[954] = { name = { es = "Bashal'Aran" }, lvl = 12, giver = { 3649 }, o = "juego" }
  t[958] = { name = { es = "Las herramientas de los altonatos" }, lvl = 12, xp = 900, turnin = { 3649 }, giver = { 3649 }, o = "juego" }
  t[959] = { name = { es = "¡A por la botella!", en = "Trouble at the Docks" }, giver = { 3665 }, lvl = 18, req = 14, turnin = { 3665 }, o = "juego" }
  t[962] = { name = { es = "Repitilia", en = "Serpentbloom" }, giver = { 3419 }, lvl = 18, req = 14, races = { 2, 5, 6, 8, 96 }, turnin = { 3419 }, items = { 10919, 270008, 270009 }, o = "juego" }
  t[963] = { name = { es = "Un amor eterno" }, lvl = 16, xp = 875, turnin = { 3644 }, o = "juego" }
  t[964] = { name = { es = "Fragmentos esqueléticos" }, o = "juego" }
  t[965] = { name = { es = "La torre de Althalaxx" }, lvl = 18, xp = 675, giver = { 3657 }, o = "juego" }
  t[968] = { name = { es = "Los Poderes Subyacentes" }, o = "juego" }
  t[971] = { name = { es = "El conocimiento de las profundidades", en = "Knowledge in the Deeps" }, giver = { 2786 }, lvl = 23, req = 18, races = { 1, 3, 4, 7, 95 }, turnin = { 2786 }, items = { 6743 }, o = "juego" }
  t[972] = { name = { es = "La sapta de agua", en = "Water Sapta" }, lvl = 20, req = 20, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 220 }, giver = { 5901 }, turnin = { 5901 }, items = { 6637 }, o = "juego" }
  t[982] = { name = { es = "Profundo océano, mar inmenso" }, lvl = 17, xp = 1250, giver = { 6301 }, choice = { 15401, 15402, 270004 }, o = "juego" }
  t[983] = { name = { es = "La caja mecánica 827" }, lvl = 10, xp = 850, giver = { 3666 }, o = "juego" }
  t[984] = { name = { es = "La extensión de la amenaza" }, lvl = 14, xp = 750, turnin = { 3693 }, giver = { 3693 }, o = "juego" }
  t[985] = { name = { es = "La extensión de la amenaza" }, lvl = 14, xp = 975, giver = { 3693 }, turnin = { 3693 }, o = "juego" }
  t[997] = { name = { es = "Las tierras de Denalan" }, giver = { 2083 }, o = "juego" }
  t[1001] = { name = { es = "La caja mecánica 411" }, lvl = 12, xp = 1150, o = "juego" }
  t[1003] = { name = { en = "Buzzbox 525", es = "La caja mecánica 525" }, req = 7, lvl = 16, races = { 1, 3, 4, 7, 95 }, giverObj = { 17184 }, turninObj = { 17185 }, prevAny = { 1002 }, bag = 8, o = "questie" }
  t[1008] = { name = { es = "La Ensenada de Zoram" }, o = "juego" }
  t[1013] = { name = { es = "El Libro de Ur", en = "The Book of Ur" }, giver = { 2934 }, lvl = 26, req = 16, races = { 2, 5, 6, 8, 96 }, turnin = { 2934 }, items = { 4534, 6335, 270030 }, o = "juego" }
  t[1014] = { name = { es = "Arugal debe morir", en = "Arugal Must Die" }, giver = { 1938 }, lvl = 27, req = 18, races = { 2, 5, 6, 8, 96 }, turnin = { 1938 }, items = { 6414 }, o = "juego" }
  t[1025] = { name = { es = "Una defensa agresiva" }, o = "juego" }
  t[1026] = { name = { es = "La limpieza de Raene" }, o = "juego" }
  t[1048] = { name = { es = "En el Monasterio Escarlata", en = "Into The Scarlet Monastery" }, giver = { 2425 }, lvl = 42, req = 33, races = { 2, 5, 6, 8, 96 }, turnin = { 2425 }, items = { 6802, 6803, 10711 }, o = "juego" }
  t[1049] = { name = { es = "El Compendio de los Caídos", en = "Compendium of the Fallen" }, giver = { 3978 }, lvl = 38, req = 28, races = { 2, 6, 8, 96 }, turnin = { 3978 }, items = { 7747, 7749, 17508 }, o = "juego" }
  t[1050] = { name = { es = "Mitología de los Titanes", en = "Mythology of the Titans" }, giver = { 3979 }, lvl = 38, req = 28, races = { 1, 3, 4, 7, 95 }, turnin = { 3979 }, items = { 7746 }, o = "juego" }
  t[1051] = { name = { es = "La venganza de Vorrel", en = "Vorrel's Revenge" }, giver = { 3981 }, lvl = 33, req = 25, races = { 2, 5, 6, 8, 96 }, turnin = { 3982 }, items = { 4643, 7750, 7751 }, o = "juego" }
  t[1052] = { name = { es = "El sendero Escarlata", en = "Down the Scarlet Path" }, lvl = 40, req = 34, next = 1053, races = { 1, 3, 4, 7, 95 }, prevAny = { 261 }, giver = { 1182 }, turnin = { 3980 }, o = "juego" }
  t[1053] = { name = { es = "En el nombre de la Luz", en = "In the Name of the Light" }, giver = { 3980 }, lvl = 40, req = 34, races = { 1, 3, 4, 7, 95 }, prevAny = { 1052 }, turnin = { 3980 }, items = { 6829, 6830, 6831, 11262 }, o = "juego" }
  t[1056] = { name = { es = "Viaje a Cima del Espolón" }, o = "juego" }
  t[1070] = { name = { es = "Estar de guardia en Espolón" }, o = "juego" }
  t[1074] = { name = { es = "Ineptitud + Productos químicos = Diversión" }, o = "juego" }
  t[1076] = { name = { es = "Demonios en Páramos de Poniente" }, o = "juego" }
  t[1078] = { name = { es = "Escamas cristalizadas para Mauren" }, o = "juego" }
  t[1097] = { name = { es = "La tarea de Elmore" }, lvl = 15, xp = 110, giver = { 514 }, turnin = { 1416 }, o = "juego" }
  t[1098] = { name = { es = "Mortacechadores en Colmillo Oscuro", en = "Deathstalkers in Shadowfang" }, giver = { 1952 }, lvl = 25, req = 18, races = { 2, 5, 6, 8, 96 }, turnin = { 4444 }, items = { 3324, 270023, 270024 }, o = "juego" }
  t[1100] = { name = { es = "El diario de Henrig Soliceja", en = "Lonebrow's Journal" }, lvl = 34, req = 29, next = 1101, races = { 1, 3, 4, 7, 95 }, giverItem = { 5791 }, turnin = { 4048 }, o = "juego" }
  t[1101] = { name = { es = "La bruja del Horado", en = "The Crone of the Kraul" }, giver = { 4048 }, lvl = 34, req = 29, races = { 1, 3, 4, 7, 95 }, prevAny = { 1100 }, turnin = { 4048 }, items = { 4197, 6725, 6742, 274084 }, o = "juego" }
  t[1102] = { name = { es = "Un destino vengador", en = "A Vengeful Fate" }, giver = { 4451 }, lvl = 34, req = 29, races = { 2, 5, 6, 8, 96 }, turnin = { 4451 }, items = { 4197, 6725, 6742, 274084 }, o = "juego" }
  t[1103] = { name = { es = "La llamada del agua", en = "Call of Water" }, lvl = 23, req = 20, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 63 }, giver = { 7007 }, turnin = { 7007 }, o = "juego" }
  t[1109] = { name = { es = "Guano del Horado", en = "Going, Going, Guano!" }, giver = { 2055 }, lvl = 33, req = 30, next = 1113, races = { 2, 5, 6, 8, 96 }, turnin = { 2055 }, o = "juego" }
  t[1113] = { name = { es = "Corazones de fervor", en = "Hearts of Zeal" }, giver = { 2055 }, lvl = 33, req = 30, races = { 2, 5, 6, 8, 96 }, prevAny = { 1109 }, turnin = { 2055 }, o = "juego" }
  t[1134] = { name = { es = "Alaorgullo del Esploón" }, o = "juego" }
  t[1138] = { name = { es = "Rico marisco" }, lvl = 17, giver = { 10216 }, o = "juego" }
  t[1139] = { name = { es = "Las tablillas perdidas de Voluntad", en = "The Lost Tablets of Will" }, giver = { 2918 }, lvl = 45, req = 35, races = { 1, 3, 4, 7, 95 }, prevAny = { 762 }, turnin = { 2918 }, items = { 6723, 270095 }, o = "juego" }
  t[1141] = { name = { es = "La familia y la caña de pescar" }, lvl = 14, giver = { 10216 }, o = "juego" }
  t[1142] = { name = { es = "Decaída mortal", en = "Mortality Wanes" }, giver = { 4510 }, lvl = 30, req = 25, races = { 1, 3, 4, 7, 95 }, turnin = { 4521 }, items = { 6751, 6752, 270047 }, o = "juego" }
  t[1143] = { name = { es = "La torre de Althalaxx" }, o = "juego" }
  t[1144] = { name = { es = "Willix el Importador", en = "Willix the Importer" }, giver = { 4508 }, lvl = 30, req = 23, turnin = { 4508 }, items = { 6748, 6749, 6750, 274078 }, o = "juego" }
  t[1149] = { name = { es = "Prueba de fe", en = "Test of Faith" }, lvl = 26, req = 25, next = 1150, races = { 2, 5, 6, 8, 96 }, giver = { 2986 }, turnin = { 2986 }, o = "juego" }
  t[1150] = { name = { es = "Prueba de resistencia", en = "Test of Endurance" }, lvl = 30, req = 25, next = 1151, races = { 2, 5, 6, 8, 96 }, prevAny = { 1149 }, giver = { 2986 }, turnin = { 2986 }, o = "juego" }
  t[1151] = { name = { es = "Prueba de fuerza", en = "Test of Strength" }, lvl = 30, req = 25, next = 1152, races = { 2, 5, 6, 8, 96 }, prevAny = { 1150 }, giver = { 2986 }, turnin = { 2986 }, o = "juego" }
  t[1152] = { name = { es = "Prueba de conocimiento", en = "Test of Lore" }, lvl = 30, req = 25, next = 1154, races = { 2, 5, 6, 8, 96 }, prevAny = { 1151 }, giver = { 2986 }, turnin = { 4489 }, o = "juego" }
  t[1154] = { name = { es = "Prueba de conocimiento", en = "Test of Lore" }, lvl = 30, req = 25, next = 6627, races = { 2, 5, 6, 8, 96 }, prevAny = { 1152 }, giver = { 4489 }, turnin = { 4489 }, o = "juego" }
  t[1159] = { name = { es = "Prueba de conocimiento", en = "Test of Lore" }, lvl = 30, req = 25, next = 1160, races = { 2, 5, 6, 8, 96 }, prevAny = { 6627 }, giver = { 4489 }, turnin = { 4488 }, o = "juego" }
  t[1160] = { name = { es = "Prueba de conocimiento", en = "Test of Lore" }, giver = { 4488 }, lvl = 36, req = 25, next = 6628, races = { 2, 5, 6, 8, 96 }, prevAny = { 1159 }, turnin = { 4488 }, o = "juego" }
  t[1179] = { name = { es = "Los hermanos Pernolatón" }, o = "juego" }
  t[1198] = { giver = { 4786 }, name = { es = "Buscando a Thaelrid", en = "In Search of Thaelrid" }, lvl = 24, req = 18, next = 1200, turnin = { 4787 }, o = "questie" }
  t[1199] = { name = { es = "Cascada del Crepúsculo", en = "Twilight Falls" }, giver = { 4784 }, lvl = 25, req = 20, races = { 1, 3, 4, 7, 95 }, turnin = { 4784 }, items = { 6998, 7000, 270025 }, o = "juego" }
  t[1200] = { name = { es = "La vileza de Brazanegra", en = "Blackfathom Villainy" }, giver = { 4887 }, lvl = 27, req = 18, races = { 1, 3, 4, 7, 95 }, turnin = { 4783 }, items = { 7001, 7002, 270031, 270032 }, o = "juego" }
  t[1221] = { name = { es = "Los tubérculos hojazul", en = "Blueleaf Tubers" }, giver = { 3446 }, lvl = 26, req = 20, turnin = { 3446 }, items = { 6755 }, o = "juego" }
  t[1238] = { name = { es = "El informe perdido", en = "The Lost Report" }, lvl = 35, req = 30, next = 1239, races = { 2, 5, 6, 8, 96 }, giverObj = { 20985 }, turnin = { 4791 }, o = "questie" }
  t[1239] = { name = { es = "La cabeza decapitada", en = "The Severed Head" }, lvl = 35, req = 30, next = 1240, races = { 2, 5, 6, 8, 96 }, prevAny = { 1238 }, giverObj = { 20985 }, turnin = { 4791 }, o = "questie" }
  t[1240] = { name = { es = "El trol médico brujo", en = "The Troll Witchdoctor" }, lvl = 35, req = 30, next = 1261, races = { 2, 5, 6, 8, 96 }, prevAny = { 1239 }, giver = { 4791 }, turnin = { 2519 }, o = "questie" }
  t[1243] = { name = { es = "El diplomático desaparecido" }, o = "juego" }
  t[1260] = { name = { es = "Morgan Stern" }, o = "juego" }
  t[1261] = { name = { es = "Las declaraciones de Marg", en = "Marg Speaks" }, lvl = 40, req = 30, next = 1262, races = { 2, 5, 6, 8, 96 }, prevAny = { 1240 }, giverObj = { 2076 }, turnin = { 4791 }, o = "questie" }
  t[1262] = { name = { es = "Informa a Zor", en = "Report to Zor" }, lvl = 40, req = 30, next = 7541, races = { 2, 5, 6, 8, 96 }, prevAny = { 1261 }, giver = { 4791 }, turnin = { 4047 }, o = "questie" }
  t[1275] = { name = { es = "Investigaciones acerca de la corrupción", en = "Researching the Corruption" }, giver = { 8997 }, lvl = 24, req = 18, races = { 1, 3, 4, 7, 95 }, turnin = { 8997 }, items = { 7003, 7004, 270021 }, o = "juego" }
  t[1288] = { name = { es = "El informe de Vimes" }, lvl = 38, o = "juego" }
  t[1302] = { name = { es = "James Hyal" }, o = "juego" }
  t[1318] = { name = { es = "Asunto Gordok sin finiquitar" }, o = "juego" }
  t[1338] = { name = { es = "Un pedido de Pico Tormenta" }, lvl = 14, giver = { 1343 }, o = "juego" }
  t[1339] = { name = { es = "El montaraz de Picos Tormenta" }, lvl = 15, giver = { 1340 }, o = "juego" }
  t[1360] = { name = { es = "Los tesoros reclamados", en = "Reclaimed Treasures" }, giver = { 6294 }, lvl = 43, req = 33, races = { 1, 3, 4, 7, 95 }, turnin = { 6294 }, o = "juego" }
  t[1372] = { name = { es = "El suero de la verdad", en = "Nothing But The Truth" }, lvl = 42, req = 37, next = 1383, races = { 2, 5, 6, 8, 96 }, giver = { 5418 }, turnin = { 5414 }, o = "questie" }
  t[1383] = { name = { es = "El suero de la verdad", en = "Nothing But The Truth" }, lvl = 42, req = 37, next = 1388, races = { 2, 5, 6, 8, 96 }, prevAny = { 1372 }, giver = { 5414 }, turnin = { 5414 }, items = { 6832, 11265 }, best = 3, weapons = { { id = 11265, classes = 1091, name = { es = "Gran maza de riscoleño", en = "Cragwood Maul" } } }, o = "questie" }
  t[1424] = { name = { es = "Charca de Lágrimas", en = "Pool of Tears" }, lvl = 43, req = 38, next = 1429, races = { 2, 5, 6, 8, 96 }, giver = { 1443 }, turnin = { 1443 }, o = "juego" }
  t[1429] = { name = { es = "El exiliado Atal'ai", en = "The Atal'ai Exile" }, lvl = 44, req = 38, next = 1444, races = { 2, 5, 6, 8, 96 }, prevAny = { 1424 }, giver = { 1443 }, turnin = { 5598 }, o = "juego" }
  t[1442] = { name = { es = "La búsqueda de la gema Kor", en = "Seeking the Kor Gem" }, lvl = 22, req = 20, classes = { "PALADIN" }, races = { 1, 3 }, giver = { 3649 }, turnin = { 3649 }, items = { 7083 }, o = "juego" }
  t[1444] = { name = { es = "Vuelve con Fel'Zerul", en = "Return to Fel'Zerul" }, lvl = 44, req = 38, next = 1445, races = { 2, 5, 6, 8, 96 }, prevAny = { 1429 }, giver = { 5598 }, turnin = { 1443 }, o = "juego" }
  t[1445] = { name = { es = "El Templo de Atal'Hakkar", en = "The Temple of Atal'Hakkar" }, giver = { 1443 }, lvl = 50, req = 38, races = { 2, 5, 6, 8, 96 }, prevAny = { 1444 }, turnin = { 1443 }, items = { 1490 }, o = "juego" }
  t[1446] = { name = { es = "El profeta Jammal'an", en = "Jammal'an the Prophet" }, giver = { 5598 }, lvl = 53, req = 38, turnin = { 5598 }, items = { 11123, 11124, 270115 }, o = "juego" }
  t[1448] = { name = { es = "En búsqueda del templo", en = "In Search of The Temple" }, lvl = 43, req = 38, next = 1449, races = { 1, 3, 4, 7, 95 }, giver = { 5384 }, turnin = { 5384 }, o = "juego" }
  t[1449] = { name = { es = "A las Tierras del Interior", en = "To The Hinterlands" }, lvl = 43, req = 38, next = 1450, races = { 1, 3, 4, 7, 95 }, prevAny = { 1448 }, giver = { 5384 }, turnin = { 5635 }, o = "juego" }
  t[1450] = { name = { es = "Maestro de grifos Garracha", en = "Gryphon Master Talonaxe" }, lvl = 43, req = 38, next = 1451, races = { 1, 3, 4, 7, 95 }, prevAny = { 1449 }, giver = { 5635 }, turnin = { 5636 }, o = "juego" }
  t[1451] = { name = { es = "Rapsodio Machacacanillas", en = "Rhapsody Shindigger" }, lvl = 43, req = 38, next = 1452, races = { 1, 3, 4, 7, 95 }, prevAny = { 1450 }, giver = { 5636 }, turnin = { 5634 }, o = "juego" }
  t[1452] = { name = { es = "El cubata de Kalimdor de Rapsodio", en = "Rhapsody's Kalimdor Kocktail" }, lvl = 43, req = 38, next = 1469, races = { 1, 3, 4, 7, 95 }, prevAny = { 1451 }, giver = { 5634 }, turnin = { 5634 }, o = "juego" }
  t[1462] = { name = { es = "Sapta de tierra" }, o = "juego" }
  t[1463] = { name = { es = "Sapta de tierra" }, o = "juego" }
  t[1464] = { name = { es = "La sapta de fuego", en = "Fire Sapta" }, lvl = 13, req = 10, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1525 }, giver = { 5900 }, turnin = { 5900 }, items = { 6636 }, o = "juego" }
  t[1469] = { name = { es = "El relato de Rapsodio", en = "Rhapsody's Tale" }, lvl = 43, req = 38, next = 1475, races = { 1, 3, 4, 7, 95 }, prevAny = { 1452 }, giver = { 5634 }, turnin = { 5384 }, o = "juego" }
  t[1470] = { name = { es = "Descubrir el misterio" }, o = "juego" }
  t[1471] = { name = { es = "El vínculo", en = "The Binding" }, lvl = 10, req = 10, classes = { "WARLOCK" }, races = { 5 }, prevAny = { 1473 }, giver = { 5675 }, turnin = { 5675 }, o = "juego" }
  t[1472] = { name = { es = "Devoradora de almas", en = "Devourer of Souls" }, req = 20, next = 1476, classes = { "WARLOCK" }, races = { 2, 5, 6, 8, 96 }, excl = { 1507 }, giver = { 5675 }, turnin = { 5693 }, o = "juego" }
  t[1473] = { name = { es = "Criatura abisal", en = "Creature of the Void" }, lvl = 10, req = 10, next = 1471, classes = { "WARLOCK" }, races = { 5 }, giver = { 5675 }, turnin = { 5675 }, o = "juego" }
  t[1474] = { name = { es = "El vínculo", en = "The Binding" }, lvl = 20, req = 20, classes = { "WARLOCK" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1476 }, excl = { 1507 }, giver = { 5675 }, turnin = { 5675 }, items = { 22243 }, bag = 14, o = "juego" }
  t[1475] = { name = { es = "En El Templo de Atal'Hakkar", en = "Into The Temple of Atal'Hakkar" }, giver = { 5384 }, lvl = 50, req = 41, races = { 1, 3, 4, 7, 95 }, prevAny = { 1469 }, turnin = { 5384 }, items = { 1490 }, o = "juego" }
  t[1476] = { name = { es = "Corazones puros", en = "Hearts of the Pure" }, req = 20, next = 1474, classes = { "WARLOCK" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1472 }, excl = { 1507 }, giver = { 5693 }, turnin = { 5675 }, o = "juego" }
  t[1478] = { name = { es = "Las invocaciones de Halgar", en = "Halgar's Summons" }, lvl = 10, req = 10, next = 1473, classes = { "WARLOCK" }, races = { 2, 5, 6, 8, 96 }, giver = { 5724 }, turnin = { 5675 }, o = "juego" }
  t[1485] = { name = { es = "Familiares viles" }, o = "juego" }
  t[1486] = { name = { es = "Pellejo de los descarriados", en = "Deviate Hides" }, giver = { 5767 }, lvl = 17, req = 13, turnin = { 5767 }, items = { 918, 6480 }, bag = 10, o = "juego" }
  t[1487] = { name = { es = "Erradicación de descarriados", en = "Deviate Eradication" }, giver = { 5768 }, lvl = 21, req = 15, turnin = { 5768 }, items = { 6476, 6481, 8071 }, o = "juego" }
  t[1489] = { name = { es = "Hamuul Runatótem", en = "Hamuul Runetotem" }, lvl = 16, req = 12, next = 1490, races = { 2, 5, 6, 8, 96 }, prevAny = { 880 }, giver = { 3448 }, turnin = { 5769 }, o = "juego" }
  t[1490] = { name = { es = "Nara Bravacrín", en = "Nara Wildmane" }, lvl = 16, req = 12, next = 914, races = { 2, 5, 6, 8, 96 }, prevAny = { 1489 }, giver = { 5769 }, turnin = { 5770 }, o = "juego" }
  t[1491] = { name = { es = "Las bebidas astutas", en = "Smart Drinks" }, giver = { 3446 }, lvl = 18, req = 13, prevAny = { 865 }, turnin = { 3446 }, o = "juego" }
  t[1498] = { name = { es = "Camino de defensa", en = "Path of Defense" }, lvl = 10, req = 10, next = 1502, classes = { "WARRIOR" }, races = { 2, 5, 6, 8, 96 }, excl = { 1819 }, giver = { 5810 }, turnin = { 5810 }, o = "juego" }
  t[1499] = { name = { es = "Familiares viles" }, o = "juego" }
  t[1501] = { name = { es = "Criatura abisal", en = "Creature of the Void" }, lvl = 11, req = 10, next = 1504, classes = { "WARLOCK" }, races = { 2 }, giver = { 5875 }, turnin = { 5875 }, o = "juego" }
  t[1502] = { name = { es = "Thun'grim Vistafuego", en = "Thun'grim Firegaze" }, lvl = 10, req = 10, next = 1503, classes = { "WARRIOR" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1498, 1819 }, giver = { 5810 }, turnin = { 5878 }, o = "juego" }
  t[1503] = { name = { es = "Acero fundido", en = "Forged Steel" }, lvl = 10, req = 10, classes = { "WARRIOR" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1502 }, giver = { 5878 }, turnin = { 5878 }, items = { 7326, 7327, 7328, 7329 }, o = "juego" }
  t[1504] = { name = { es = "El vínculo", en = "The Binding" }, lvl = 11, req = 10, classes = { "WARLOCK" }, races = { 2 }, prevAny = { 1501 }, giver = { 5875 }, turnin = { 5875 }, o = "juego" }
  t[1505] = { name = { es = "Uzzek, el veterano", en = "Veteran Uzzek" }, lvl = 10, req = 10, next = 1498, classes = { "WARRIOR" }, races = { 2, 5, 6, 8, 96 }, excl = { 1819 }, giver = { 3041, 3063, 3169, 3354 }, turnin = { 5810 }, o = "juego" }
  t[1506] = { name = { es = "Las invocaciones de Gan'rul", en = "Gan'rul's Summons" }, lvl = 10, req = 10, next = 1501, classes = { "WARLOCK" }, races = { 2, 5, 6, 8, 96 }, giver = { 3294 }, turnin = { 5875 }, o = "juego" }
  t[1507] = { name = { es = "Devoradora de almas", en = "Devourer of Souls" }, req = 20, next = 1508, classes = { "WARLOCK" }, races = { 2, 5, 6, 8, 96 }, excl = { 1472 }, giver = { 5875 }, turnin = { 5909 }, o = "juego" }
  t[1508] = { name = { es = "Cazul, el ciego", en = "Blind Cazul" }, req = 20, next = 1509, classes = { "WARLOCK" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1507 }, excl = { 1472 }, giver = { 5909 }, turnin = { 5910 }, o = "juego" }
  t[1509] = { name = { es = "Noticias de Dogran", en = "News of Dogran" }, lvl = 20, req = 20, next = 1510, classes = { "WARLOCK" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1508 }, excl = { 1472 }, giver = { 5910 }, turnin = { 3464 }, o = "juego" }
  t[1510] = { name = { es = "Noticias de Dogran", en = "News of Dogran" }, lvl = 20, req = 20, next = 1511, classes = { "WARLOCK" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1509 }, excl = { 1472 }, giver = { 3464 }, turnin = { 4197 }, o = "juego" }
  t[1511] = { name = { es = "Poción de Ken'zigla", en = "Ken'zigla's Draught" }, lvl = 20, req = 20, next = 1515, classes = { "WARLOCK" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1510 }, excl = { 1472 }, giver = { 4197 }, turnin = { 5911 }, o = "juego" }
  t[1512] = { name = { es = "Un regalo de amor", en = "Love's Gift" }, lvl = 20, req = 20, next = 1513, classes = { "WARLOCK" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1515 }, excl = { 1472 }, giver = { 5908 }, turnin = { 5875 }, o = "juego" }
  t[1513] = { name = { es = "El vínculo", en = "The Binding" }, lvl = 20, req = 20, classes = { "WARLOCK" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1512 }, excl = { 1472 }, giver = { 5875 }, turnin = { 5875 }, items = { 22243 }, bag = 14, o = "juego" }
  t[1515] = { name = { es = "El cautiverio de Dogran", en = "Dogran's Captivity" }, lvl = 20, req = 20, next = 1512, classes = { "WARLOCK" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1511 }, excl = { 1472 }, giver = { 5911 }, turnin = { 5908 }, o = "juego" }
  t[1516] = { name = { es = "Clamor de Tierra" }, o = "juego" }
  t[1517] = { name = { es = "Clamor de Tierra" }, o = "juego" }
  t[1518] = { name = { es = "Clamor de Tierra" }, o = "juego" }
  t[1519] = { name = { es = "La llamada de la tierra" }, o = "juego" }
  t[1520] = { name = { es = "La llamada de la tierra" }, o = "juego" }
  t[1521] = { name = { es = "La llamada de la tierra" }, o = "juego" }
  t[1522] = { name = { es = "La llamada del Fuego", en = "Call of Fire" }, lvl = 10, req = 10, next = 1524, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, excl = { 1523, 2983, 2984 }, giver = { 5892 }, turnin = { 5907 }, o = "juego" }
  t[1523] = { name = { es = "La llamada del Fuego", en = "Call of Fire" }, lvl = 10, req = 10, next = 1524, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, excl = { 1522, 2983, 2984 }, giver = { 5906 }, turnin = { 5907 }, o = "juego" }
  t[1524] = { name = { es = "La llamada del Fuego", en = "Call of Fire" }, lvl = 11, req = 10, next = 1525, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, excl = { 97243 }, giver = { 5907 }, turnin = { 5900 }, o = "juego" }
  t[1525] = { name = { es = "La llamada del Fuego", en = "Call of Fire" }, lvl = 12, req = 10, next = 1526, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1524 }, giver = { 5900 }, turnin = { 5900 }, items = { 6636 }, o = "juego" }
  t[1526] = { name = { es = "La llamada del Fuego", en = "Call of Fire" }, lvl = 13, req = 10, next = 1527, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1525 }, giver = { 5900 }, turninObj = { 61934 }, items = { 6654 }, o = "juego" }
  t[1527] = { name = { es = "La llamada del Fuego", en = "Call of Fire" }, lvl = 13, req = 10, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1526 }, giverObj = { 61934 }, turnin = { 5907 }, items = { 5176, 263412 }, o = "juego" }
  t[1528] = { name = { es = "La llamada del agua", en = "Call of Water" }, lvl = 20, req = 20, next = 1530, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, excl = { 1529, 2985, 2986 }, giver = { 5892 }, turnin = { 5901 }, o = "juego" }
  t[1529] = { name = { es = "La llamada del agua", en = "Call of Water" }, lvl = 20, req = 20, next = 1530, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, excl = { 1528, 2985, 2986 }, giver = { 5906 }, turnin = { 5901 }, o = "juego" }
  t[1530] = { name = { es = "La llamada del agua", en = "Call of Water" }, lvl = 22, req = 20, next = 1535, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, giver = { 5901 }, turnin = { 5899 }, o = "juego" }
  t[1531] = { name = { es = "La llamada del aire", en = "Call of Air" }, lvl = 30, req = 30, next = 79360, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, excl = { 1532, 96136 }, giver = { 5892 }, turnin = { 5905 }, items = { 5178 }, o = "juego" }
  t[1532] = { name = { es = "La llamada del aire", en = "Call of Air" }, lvl = 30, req = 30, next = 79360, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, excl = { 1531, 96136 }, giver = { 5906 }, turnin = { 5905 }, items = { 5178 }, o = "juego" }
  t[1534] = { name = { es = "La llamada del agua", en = "Call of Water" }, lvl = 23, req = 20, next = 220, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1536 }, giver = { 5899 }, turnin = { 5899 }, o = "juego" }
  t[1535] = { name = { es = "La llamada del agua", en = "Call of Water" }, lvl = 22, req = 20, next = 1536, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1530 }, giver = { 5899 }, turnin = { 5899 }, o = "juego" }
  t[1536] = { name = { es = "La llamada del agua", en = "Call of Water" }, lvl = 22, req = 20, next = 1534, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1535 }, giver = { 5899 }, turnin = { 5899 }, o = "juego" }
  t[1578] = { name = { es = "Abastecer al frente" }, o = "juego" }
  t[1579] = { name = { es = "Mecanismos eléctricos" }, lvl = 12, o = "juego" }
  t[1598] = { name = { es = "El libro robado" }, o = "juego" }
  t[1599] = { name = { es = "Novato" }, o = "juego" }
  t[1618] = { name = { es = "Equipar a los Crestagrana" }, o = "juego" }
  t[1638] = { name = { es = "Instrucción de guerrero", en = "A Warrior's Training" }, lvl = 10, req = 10, classes = { "WARRIOR" }, races = { 1, 3, 4, 7, 95 }, excl = { 1639, 1678, 1683 }, giver = { 913, 5480 }, turnin = { 6089 }, o = "juego" }
  t[1639] = { name = { es = "Bartleby, el borracho", en = "Bartleby the Drunk" }, lvl = 10, req = 10, next = 1640, classes = { "WARRIOR" }, races = { 1, 3, 4, 7, 95 }, excl = { 1678, 1683 }, giver = { 6089 }, turnin = { 6090 }, o = "questie" }
  t[1640] = { name = { es = "Vence a Bartleby", en = "Beat Bartleby" }, lvl = 10, req = 10, next = 1665, classes = { "WARRIOR" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 1639, 1678, 1683 }, giver = { 6090 }, turnin = { 6090 }, o = "juego" }
  t[1641] = { name = { es = "El Libro de la Divinidad", en = "The Tome of Divinity" }, lvl = 12, req = 12, next = 1642, classes = { "PALADIN" }, races = { 1 }, giver = { 6171 }, turnin = { 6171 }, items = { 6775 }, o = "juego" }
  t[1642] = { name = { es = "El Libro de la Divinidad", en = "The Tome of Divinity" }, lvl = 12, req = 12, next = 1643, classes = { "PALADIN" }, races = { 1 }, giverItem = { 6775 }, turnin = { 6171 }, o = "juego" }
  t[1643] = { name = { es = "El Libro de la Divinidad", en = "The Tome of Divinity" }, lvl = 12, req = 12, next = 1644, classes = { "PALADIN" }, races = { 1 }, prevAny = { 1642 }, giver = { 6171 }, turnin = { 6174 }, o = "juego" }
  t[1644] = { name = { es = "El Libro de la Divinidad", en = "The Tome of Divinity" }, lvl = 13, req = 12, next = 1780, classes = { "PALADIN" }, races = { 1 }, prevAny = { 1643 }, giver = { 6174 }, turnin = { 6174 }, o = "juego" }
  t[1645] = { name = { es = "El Libro de la Divinidad", en = "The Tome of Divinity" }, lvl = 12, req = 12, next = 1646, classes = { "PALADIN" }, races = { 3 }, giver = { 6179 }, turnin = { 6179 }, items = { 6916 }, o = "juego" }
  t[1646] = { name = { es = "El Libro de la Divinidad", en = "The Tome of Divinity" }, lvl = 12, req = 12, next = 1647, classes = { "PALADIN" }, races = { 3 }, giverItem = { 6916 }, turnin = { 6179 }, o = "juego" }
  t[1647] = { name = { es = "El Libro de la Divinidad", en = "The Tome of Divinity" }, lvl = 12, req = 12, next = 1648, classes = { "PALADIN" }, races = { 3 }, prevAny = { 1646 }, giver = { 6179 }, turnin = { 6175 }, o = "juego" }
  t[1648] = { name = { es = "El Libro de la Divinidad", en = "The Tome of Divinity" }, lvl = 13, req = 12, next = 1778, classes = { "PALADIN" }, races = { 3 }, prevAny = { 1647 }, giver = { 6175 }, turnin = { 6175 }, o = "juego" }
  t[1649] = { name = { es = "Libro del valor", en = "The Tome of Valor" }, lvl = 20, req = 20, next = 1650, classes = { "PALADIN" }, races = { 1, 3 }, giverItem = { 6776 }, turnin = { 6171 }, o = "juego" }
  t[1650] = { name = { es = "Libro del valor", en = "The Tome of Valor" }, lvl = 23, req = 20, next = 1651, classes = { "PALADIN" }, races = { 1, 3 }, prevAny = { 1649 }, giver = { 6171 }, turnin = { 6182 }, o = "juego" }
  t[1651] = { name = { es = "Libro del valor", en = "The Tome of Valor" }, lvl = 25, req = 20, next = 1652, classes = { "PALADIN" }, races = { 1, 3 }, prevAny = { 1650 }, giver = { 6182 }, turnin = { 6182 }, o = "juego" }
  t[1652] = { name = { es = "Libro del valor", en = "The Tome of Valor" }, lvl = 25, req = 20, next = 1653, classes = { "PALADIN" }, races = { 1, 3 }, prevAny = { 1651 }, giver = { 6182 }, turnin = { 6171 }, items = { 9607 }, o = "juego" }
  t[1653] = { name = { es = "La prueba de rectitud", en = "The Test of Righteousness" }, lvl = 21, req = 20, next = 1654, classes = { "PALADIN" }, races = { 1, 3 }, prevAny = { 1652 }, giver = { 6171 }, turnin = { 6181 }, o = "juego" }
  t[1654] = { giver = { 6181 }, name = { es = "La prueba de rectitud", en = "The Test of Righteousness" }, lvl = 22, req = 20, next = 1806, classes = { "PALADIN" }, races = { 1, 3 }, prevAny = { 1653 }, turnin = { 6181 }, o = "questie" }
  t[1655] = { name = { es = "Envío de minerales de Bailor", en = "Bailor's Ore Shipment" }, lvl = 22, req = 20, classes = { "PALADIN" }, races = { 1, 3 }, giver = { 6241 }, turnin = { 6241 }, items = { 6993 }, o = "juego" }
  t[1656] = { name = { es = "Una tarea por terminar" }, lvl = 5, xp = 110, giver = { 6775 }, turnin = { 6747 }, choice = { 159, 4540 }, o = "juego" }
  t[1661] = { name = { es = "Libro de la nobleza", en = "The Tome of Nobility" }, lvl = 40, req = 40, classes = { "PALADIN" }, races = { 1, 3 }, giver = { 6171 }, turnin = { 6171 }, o = "juego" }
  t[1665] = { name = { es = "La jarra de Bartleby", en = "Bartleby's Mug" }, lvl = 10, req = 10, next = 1666, classes = { "WARRIOR" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 1640 }, giver = { 6090 }, turnin = { 6089 }, o = "juego" }
  t[1666] = { name = { es = "El alguacil Haggard", en = "Marshal Haggard" }, lvl = 10, req = 10, next = 1667, classes = { "WARRIOR" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 1665 }, giver = { 6089 }, turnin = { 294 }, o = "juego" }
  t[1667] = { name = { es = "Jack Dentomuerto", en = "Dead-tooth Jack" }, lvl = 10, req = 10, classes = { "WARRIOR" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 1666 }, giver = { 294 }, turnin = { 294 }, items = { 6979, 6980, 6983, 6985 }, o = "juego" }
  t[1678] = { name = { es = "Vejrek", en = "Vejrek" }, lvl = 11, req = 10, next = 1680, classes = { "WARRIOR" }, races = { 1, 3, 4, 7, 95 }, excl = { 1639, 1683 }, giver = { 6114 }, turnin = { 6114 }, o = "juego" }
  t[1679] = { name = { es = "Muren Pico Tormenta", en = "Muren Stormpike" }, lvl = 10, req = 10, next = 1678, classes = { "WARRIOR" }, races = { 1, 3, 4, 7, 95 }, excl = { 1639, 1683 }, giver = { 1229 }, turnin = { 6114 }, o = "juego" }
  t[1680] = { name = { es = "Tormus Forjahonda", en = "Tormus Deepforge" }, lvl = 11, req = 10, next = 1681, classes = { "WARRIOR" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 1639, 1678, 1683 }, giver = { 6114 }, turnin = { 6031 }, o = "juego" }
  t[1681] = { name = { es = "Complejo Vetaferro", en = "Ironband's Compound" }, lvl = 11, req = 10, next = 1682, classes = { "WARRIOR" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 1639, 1678, 1683 }, giver = { 6031 }, turnin = { 6031 }, o = "juego" }
  t[1682] = { name = { es = "Armas de hierro gris", en = "Grey Iron Weapons" }, lvl = 10, req = 10, classes = { "WARRIOR" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 1681 }, giver = { 6031 }, turnin = { 6031 }, items = { 6978, 6981, 6982, 6984 }, o = "juego" }
  t[1683] = { name = { es = "Vorlus Pezuñavil", en = "Vorlus Vilehoof" }, lvl = 10, req = 10, next = 1686, classes = { "WARRIOR" }, races = { 1, 3, 4, 7, 95 }, excl = { 1639, 1678 }, giver = { 4088 }, turnin = { 4088 }, o = "juego" }
  t[1684] = { name = { es = "Elanaria", en = "Elanaria" }, lvl = 10, req = 10, classes = { "WARRIOR" }, races = { 1, 3, 4, 7, 95 }, excl = { 1639, 1678, 1683 }, giver = { 2151, 3598, 3657 }, turnin = { 4088 }, o = "juego" }
  t[1685] = { name = { es = "La invocación de Gakin", en = "Gakin's Summons" }, lvl = 10, req = 10, next = 1688, classes = { "WARLOCK" }, races = { 1, 3, 4, 7, 95 }, giver = { 6121 }, turnin = { 6122 }, o = "juego" }
  t[1686] = { name = { es = "La sombra de Elura", en = "The Shade of Elura" }, lvl = 10, req = 10, next = 1692, classes = { "WARRIOR" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 1639, 1678, 1683 }, giver = { 4088 }, turnin = { 4088 }, o = "juego" }
  t[1688] = { name = { es = "Surena Caledon", en = "Surena Caledon" }, lvl = 10, req = 10, next = 1689, classes = { "WARLOCK" }, races = { 1, 3, 4, 7, 95 }, giver = { 6122 }, turnin = { 6122 }, o = "juego" }
  t[1689] = { name = { es = "El vínculo", en = "The Binding" }, lvl = 10, req = 10, classes = { "WARLOCK" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 1688 }, giver = { 6122 }, turnin = { 6122 }, o = "juego" }
  t[1692] = { name = { es = "Mathiel, el herrero", en = "Smith Mathiel" }, lvl = 10, req = 10, next = 1693, classes = { "WARRIOR" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 1686 }, giver = { 4088 }, turnin = { 6142 }, o = "juego" }
  t[1693] = { name = { es = "Armas de Elunita", en = "Weapons of Elunite" }, lvl = 10, req = 10, classes = { "WARRIOR" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 1692 }, giver = { 6142 }, turnin = { 6142 }, items = { 6966, 6967, 6968, 6969 }, o = "juego" }
  t[1698] = { name = { es = "Yorus Cebadiz", en = "Yorus Barleybrew" }, lvl = 20, req = 20, next = 1699, classes = { "WARRIOR" }, races = { 1, 3, 4, 7, 95 }, giver = { 5113, 5479, 7315 }, turnin = { 6166 }, o = "juego" }
  t[1699] = { name = { es = "El guantelete de Rethban", en = "The Rethban Gauntlet" }, lvl = 22, req = 20, next = 1702, classes = { "WARRIOR" }, races = { 1, 3, 4, 7, 95 }, giver = { 6166 }, turnin = { 6166 }, o = "juego" }
  t[1700] = { name = { es = "Grimand Elmore", en = "Grimand Elmore" }, lvl = 28, req = 20, next = 1705, classes = { "WARRIOR" }, races = { 1 }, prevAny = { 1782 }, giver = { 5413 }, turnin = { 1416 }, o = "juego" }
  t[1701] = { name = { es = "Armadura de mallas endurecida con fuego", en = "Fire Hardened Mail" }, lvl = 28, req = 20, next = 1782, classes = { "WARRIOR" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 1702 }, giver = { 5413 }, turnin = { 5413 }, o = "juego" }
  t[1702] = { name = { es = "El forjador de escudos", en = "The Shieldsmith" }, lvl = 22, req = 20, next = 1701, classes = { "WARRIOR" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 1699 }, giver = { 6166 }, turnin = { 5413 }, items = { 6970 }, o = "juego" }
  t[1703] = { name = { es = "Mathiel", en = "Mathiel" }, lvl = 28, req = 20, next = 1710, classes = { "WARRIOR" }, races = { 4 }, prevAny = { 1782 }, giver = { 5413 }, turnin = { 6142 }, o = "juego" }
  t[1704] = { name = { es = "Klockmort Palmalicate", en = "Klockmort Spannerspan" }, lvl = 28, req = 20, next = 1708, classes = { "WARRIOR" }, races = { 3, 7 }, prevAny = { 1782 }, giver = { 5413 }, turnin = { 6169 }, o = "juego" }
  t[1705] = { name = { es = "Sangre ardiente", en = "Burning Blood" }, lvl = 28, req = 20, next = 1706, classes = { "WARRIOR" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 1782 }, giver = { 1416 }, turnin = { 1416 }, o = "juego" }
  t[1706] = { name = { es = "La armadura de Grimand", en = "Grimand's Armor" }, lvl = 30, req = 20, classes = { "WARRIOR" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 1705 }, giver = { 1416 }, turnin = { 1416 }, items = { 6971 }, o = "juego" }
  t[1708] = { name = { es = "Coral férreo", en = "Iron Coral" }, lvl = 29, req = 20, next = 1709, classes = { "WARRIOR" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 1782 }, giver = { 6169 }, turnin = { 6169 }, o = "juego" }
end bloque() end
do local function bloque()
  t[1709] = { name = { es = "La creación de Klockmort", en = "Klockmort's Creation" }, lvl = 30, req = 20, classes = { "WARRIOR" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 1708 }, giver = { 6169 }, turnin = { 6169 }, items = { 6974 }, o = "juego" }
  t[1710] = { name = { es = "Cáscaras asoladas", en = "Sunscorched Shells" }, lvl = 30, req = 20, next = 1711, classes = { "WARRIOR" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 1782 }, giver = { 6142 }, turnin = { 6142 }, o = "juego" }
  t[1711] = { name = { es = "La armadura de Mathiel", en = "Mathiel's Armor" }, lvl = 30, req = 20, classes = { "WARRIOR" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 1710 }, giver = { 6142 }, turnin = { 6142 }, items = { 6973 }, o = "juego" }
  t[1712] = { name = { es = "Cicloniano", en = "Cyclonian" }, lvl = 40, req = 30, next = 1713, classes = { "WARRIOR" }, prevAny = { 1791 }, giver = { 6176 }, turnin = { 6176 }, o = "juego" }
  t[1713] = { name = { es = "La invocación", en = "The Summoning" }, lvl = 40, req = 30, next = 1792, classes = { "WARRIOR" }, prevAny = { 1712 }, giver = { 6176 }, turnin = { 6176 }, o = "juego" }
  t[1714] = { name = { es = "Esencia del exilio", en = "Essence of the Exile" }, lvl = 37, req = 30, classes = { "WARRIOR" }, giverObj = { 89931 }, turninObj = { 89931 }, items = { 6851 }, o = "juego" }
  t[1715] = { name = { es = "El Cordero Degollado", en = "The Slaughtered Lamb" }, lvl = 10, req = 10, classes = { "WARLOCK" }, races = { 1, 3, 4, 7, 95 }, excl = { 1688 }, giver = { 6120 }, turnin = { 6122 }, o = "juego" }
  t[1716] = { name = { es = "Devoradora de almas", en = "Devourer of Souls" }, req = 20, next = 1738, classes = { "WARLOCK" }, races = { 1, 3, 4, 7, 95 }, giver = { 6122 }, turnin = { 6244 }, o = "juego" }
  t[1717] = { name = { es = "La invocación de Gakin", en = "Gakin's Summons" }, lvl = 20, req = 20, classes = { "WARLOCK" }, races = { 1, 3, 4, 7, 95 }, excl = { 1716 }, giver = { 6120 }, turnin = { 6122 }, o = "juego" }
  t[1718] = { name = { es = "El isleño", en = "The Islander" }, lvl = 30, req = 30, next = 1719, classes = { "WARRIOR" }, giver = { 3041, 3354, 4595, 5113, 5479 }, turnin = { 6236 }, o = "juego" }
  t[1719] = { name = { es = "La Reyerta", en = "The Affray" }, lvl = 30, req = 30, next = 1791, classes = { "WARRIOR" }, prevAny = { 1718 }, giver = { 6236 }, turnin = { 6236 }, o = "juego" }
  t[1738] = { name = { es = "Duramen", en = "Heartswood" }, lvl = 20, req = 20, next = 1739, classes = { "WARLOCK" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 1716 }, giver = { 6244 }, turnin = { 6122 }, o = "juego" }
  t[1739] = { name = { es = "El vínculo", en = "The Binding" }, lvl = 20, req = 20, classes = { "WARLOCK" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 1738 }, giver = { 6122 }, turnin = { 6122 }, items = { 22243 }, bag = 14, o = "juego" }
  t[1740] = { name = { es = "El orbe de Soran'ruk", en = "The Orb of Soran'ruk" }, giver = { 6247 }, lvl = 25, req = 20, classes = { "WARLOCK" }, turnin = { 6247 }, items = { 6898, 15109 }, best = 3, weapons = { { id = 15109, classes = 256, name = { es = "Bastón de Soran'ruk", en = "Staff of Soran'ruk" } } }, o = "juego" }
  t[1758] = { name = { es = "Libro del Conciliábulo", en = "Tome of the Cabal" }, lvl = 30, req = 30, next = 1802, classes = { "WARLOCK" }, races = { 1, 3, 4, 7, 95 }, giver = { 6251 }, turnin = { 6294 }, o = "juego" }
  t[1778] = { name = { es = "El Libro de la Divinidad", en = "The Tome of Divinity" }, lvl = 13, req = 12, next = 1779, classes = { "PALADIN" }, races = { 3 }, prevAny = { 1648 }, giver = { 6175 }, turnin = { 6179 }, o = "juego" }
  t[1779] = { name = { es = "El Libro de la Divinidad", en = "The Tome of Divinity" }, lvl = 13, req = 12, next = 1783, classes = { "PALADIN" }, races = { 3 }, prevAny = { 1778 }, giver = { 6179 }, turnin = { 6178 }, o = "juego" }
  t[1780] = { name = { es = "El Libro de la Divinidad", en = "The Tome of Divinity" }, lvl = 13, req = 12, next = 1781, classes = { "PALADIN" }, races = { 1 }, prevAny = { 1644 }, giver = { 6174 }, turnin = { 6171 }, o = "juego" }
  t[1781] = { name = { es = "El Libro de la Divinidad", en = "The Tome of Divinity" }, lvl = 13, req = 12, next = 1786, classes = { "PALADIN" }, races = { 1 }, prevAny = { 1780 }, giver = { 6171 }, turnin = { 6173 }, o = "juego" }
  t[1782] = { name = { es = "La armadura de Furen", en = "Furen's Armor" }, lvl = 28, req = 20, classes = { "WARRIOR" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 1701 }, giver = { 5413 }, turnin = { 5413 }, items = { 6972 }, best = 3, o = "questie" }
  t[1783] = { name = { es = "El Libro de la Divinidad", en = "The Tome of Divinity" }, lvl = 13, req = 12, next = 1784, classes = { "PALADIN" }, races = { 3 }, prevAny = { 1779 }, giver = { 6178 }, turnin = { 6177 }, o = "juego" }
  t[1784] = { name = { es = "El Libro de la Divinidad", en = "The Tome of Divinity" }, lvl = 13, req = 12, next = 1785, classes = { "PALADIN" }, races = { 3 }, prevAny = { 1783 }, giver = { 6177 }, turnin = { 6178 }, o = "juego" }
  t[1785] = { name = { es = "El Libro de la Divinidad", en = "The Tome of Divinity" }, lvl = 13, req = 12, classes = { "PALADIN" }, races = { 3 }, prevAny = { 1784 }, giver = { 6178 }, turnin = { 6179 }, o = "juego" }
  t[1786] = { name = { es = "Libro de la Divinidad", en = "The Tome of Divinity" }, lvl = 13, req = 12, next = 1787, classes = { "PALADIN" }, races = { 1 }, prevAny = { 1781 }, giver = { 6173 }, turnin = { 6172 }, o = "juego" }
  t[1787] = { name = { es = "Libro de la Divinidad", en = "The Tome of Divinity" }, lvl = 13, req = 12, next = 1788, classes = { "PALADIN" }, races = { 1 }, prevAny = { 1786 }, giver = { 6172 }, turnin = { 6173 }, o = "juego" }
  t[1788] = { name = { es = "Libro de la Divinidad", en = "The Tome of Divinity" }, lvl = 13, req = 12, classes = { "PALADIN" }, races = { 1 }, prevAny = { 1787 }, giver = { 6173 }, turnin = { 6171 }, o = "juego" }
  t[1789] = { name = { es = "El Símbolo de la Vida", en = "The Symbol of Life" }, lvl = 12, req = 12, classes = { "PALADIN" }, races = { 3 }, prevAny = { 1779 }, excl = { 1784 }, giver = { 6179 }, turnin = { 6179 }, items = { 6866 }, o = "juego" }
  t[1790] = { name = { es = "El Símbolo de la Vida", en = "The Symbol of Life" }, lvl = 12, req = 12, classes = { "PALADIN" }, races = { 1 }, prevAny = { 1781 }, excl = { 1787 }, giver = { 6171 }, turnin = { 6171 }, items = { 6866 }, o = "juego" }
  t[1791] = { name = { es = "El Cazavientos", en = "The Windwatcher" }, lvl = 30, req = 30, next = 1712, classes = { "WARRIOR" }, prevAny = { 1719 }, giver = { 6236 }, turnin = { 6176 }, o = "juego" }
  t[1792] = { name = { es = "Arma torbellino", en = "Whirlwind Weapon" }, lvl = 40, req = 30, classes = { "WARRIOR" }, prevAny = { 1713 }, giver = { 6176 }, turnin = { 6176 }, items = { 6975, 6976, 6977 }, best = 3, weapons = { { id = 6975, classes = 1, name = { es = "Hacha espirálica", en = "Whirlwind Axe" } }, { id = 6976, classes = 1, name = { es = "Martillo de guerra espirálico", en = "Whirlwind Warhammer" } }, { id = 6977, classes = 1, name = { es = "Espada espirálica", en = "Whirlwind Sword" } } }, o = "juego" }
  t[1793] = { name = { es = "Libro del valor", en = "The Tome of Valor" }, lvl = 20, req = 20, next = 1649, classes = { "PALADIN" }, races = { 1, 3 }, giver = { 6171 }, turnin = { 6171 }, items = { 6776 }, o = "juego" }
  t[1794] = { name = { es = "Libro del valor", en = "The Tome of Valor" }, lvl = 20, req = 20, next = 1649, classes = { "PALADIN" }, races = { 1, 3 }, giver = { 6179 }, turnin = { 6179 }, items = { 6776 }, o = "juego" }
  t[1795] = { name = { es = "El vínculo", en = "The Binding" }, lvl = 30, req = 30, classes = { "WARLOCK" }, prevAny = { 1804, 1805 }, giver = { 6251 }, turnin = { 6251 }, items = { 22244 }, bag = 16, o = "juego" }
  t[1796] = { name = { es = "Los componentes para la toga de sangre dorada encantada", en = "Components for the Enchanted Gold Bloodrobe" }, lvl = 31, req = 31, next = 4781, classes = { "WARLOCK" }, giver = { 6266 }, turnin = { 6266 }, o = "juego" }
  t[1798] = { name = { es = "Buscando a Strahad", en = "Seeking Strahad" }, lvl = 30, req = 30, next = 1758, classes = { "WARLOCK" }, races = { 1, 3, 4, 7, 95 }, giver = { 6120, 6122 }, turnin = { 6251 }, o = "juego" }
  t[1799] = { name = { es = "Los fragmentos del orbe de Orahil", en = "Fragments of the Orb of Orahil" }, lvl = 40, req = 35, classes = { "WARLOCK" }, giver = { 6266 }, turnin = { 6546 }, o = "juego" }
  t[1801] = { name = { es = "Libro del Conciliábulo", en = "Tome of the Cabal" }, lvl = 30, req = 30, next = 1803, classes = { "WARLOCK" }, races = { 2, 5, 6, 8, 96 }, giver = { 6251 }, turnin = { 6293 }, o = "juego" }
  t[1802] = { name = { es = "Libro del Conciliábulo", en = "Tome of the Cabal" }, lvl = 30, req = 30, next = 1804, classes = { "WARLOCK" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 1758 }, giver = { 6294 }, turnin = { 6294 }, o = "juego" }
  t[1803] = { name = { es = "Libro del Conciliábulo", en = "Tome of the Cabal" }, lvl = 30, req = 30, next = 1805, classes = { "WARLOCK" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1801 }, giver = { 6293 }, turnin = { 6293 }, o = "juego" }
  t[1804] = { name = { es = "Libro del Conciliábulo", en = "Tome of the Cabal" }, lvl = 30, req = 30, next = 1795, classes = { "WARLOCK" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 1802 }, giver = { 6294 }, turnin = { 6251 }, o = "juego" }
  t[1805] = { name = { es = "Libro del Conciliábulo", en = "Tome of the Cabal" }, lvl = 30, req = 30, next = 1795, classes = { "WARLOCK" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1803 }, giver = { 6293 }, turnin = { 6251 }, o = "juego" }
  t[1806] = { name = { es = "La prueba de rectitud", en = "The Test of Righteousness" }, lvl = 22, req = 20, classes = { "PALADIN" }, races = { 1, 3 }, prevAny = { 1654 }, giver = { 6181 }, turnin = { 6181 }, items = { 6953 }, best = 3, weapons = { { id = 6953, classes = 2, name = { es = "Puño de Verigan", en = "Verigan's Fist" } } }, o = "juego" }
  t[1818] = { name = { es = "Habla con Dillinger", en = "Speak with Dillinger" }, lvl = 10, req = 10, next = 1819, classes = { "WARRIOR" }, races = { 2, 5, 6, 8, 96 }, excl = { 1498 }, giver = { 2131, 4595 }, turnin = { 1496 }, o = "juego" }
  t[1819] = { name = { es = "Ulag, el cuchillero", en = "Ulag the Cleaver" }, lvl = 10, req = 10, next = 1820, classes = { "WARRIOR" }, races = { 2, 5, 6, 8, 96 }, excl = { 1498 }, giver = { 1496 }, turnin = { 1496 }, o = "juego" }
  t[1820] = { name = { es = "Habla con Coleman", en = "Speak with Coleman" }, lvl = 10, req = 10, next = 1821, classes = { "WARRIOR" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1498, 1819 }, giver = { 1496 }, turnin = { 1500 }, o = "juego" }
  t[1821] = { name = { es = "Reliquias Agamand", en = "Agamand Heirlooms" }, lvl = 11, req = 10, next = 1822, classes = { "WARRIOR" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1498, 1819 }, giver = { 1500 }, turnin = { 1500 }, o = "juego" }
  t[1822] = { name = { es = "Arma reliquia", en = "Heirloom Weapon" }, lvl = 11, req = 10, classes = { "WARRIOR" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1821 }, giver = { 1500 }, turnin = { 1500 }, items = { 7115, 7116, 7117, 7118 }, o = "juego" }
  t[1823] = { name = { es = "Habla con Ruga", en = "Speak with Ruga" }, lvl = 20, req = 20, next = 1824, classes = { "WARRIOR" }, races = { 2, 5, 6, 8, 96 }, giver = { 3041, 3354, 4595 }, turnin = { 6394 }, o = "juego" }
  t[1824] = { name = { es = "Prueba en Tierra de Gigantes", en = "Trial at the Field of Giants" }, lvl = 20, req = 20, next = 1825, classes = { "WARRIOR" }, races = { 2, 5, 6, 8, 96 }, giver = { 6394 }, turnin = { 6394 }, items = { 7120 }, o = "juego" }
  t[1825] = { name = { es = "Habla con Thun'grim", en = "Speak with Thun'grim" }, lvl = 20, req = 20, next = 1838, classes = { "WARRIOR" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1824 }, giver = { 6394 }, turnin = { 5878 }, o = "juego" }
  t[1838] = { name = { es = "Armadura brutal", en = "Brutal Armor" }, lvl = 30, req = 20, next = 1848, classes = { "WARRIOR" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1824 }, giver = { 5878 }, turnin = { 5878 }, o = "juego" }
  t[1839] = { name = { es = "Ula'elek y los guanteletes brutales", en = "Ula'elek and the Brutal Gauntlets" }, lvl = 30, req = 20, next = 1842, classes = { "WARRIOR" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1848 }, giver = { 5878 }, turnin = { 6408 }, o = "questie" }
  t[1840] = { name = { es = "Orm Pezuñapétrea y el yelmo brutal", en = "Orm Stonehoof and the Brutal Helm" }, lvl = 30, req = 20, next = 1844, classes = { "WARRIOR" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1848 }, giver = { 5878 }, turnin = { 6410 }, o = "juego" }
  t[1841] = { name = { es = "Velora Noctis y las musleras brutal", en = "Velora Nitely and the Brutal Legguards" }, lvl = 30, req = 20, next = 1846, classes = { "WARRIOR" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1848 }, giver = { 5878 }, turnin = { 6411 }, o = "questie" }
  t[1842] = { name = { es = "Pezuñas de sátiro", en = "Satyr Hooves" }, lvl = 30, req = 20, next = 1843, classes = { "WARRIOR" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1848 }, giver = { 6408 }, turnin = { 6408 }, o = "juego" }
  t[1843] = { name = { es = "Guanteletes brutales", en = "Brutal Gauntlets" }, lvl = 30, req = 20, classes = { "WARRIOR" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1842 }, giver = { 6408 }, turnin = { 6408 }, items = { 7129 }, o = "juego" }
  t[1844] = { name = { es = "Cuerno de quimera", en = "Chimaeric Horn" }, lvl = 30, req = 20, next = 1845, classes = { "WARRIOR" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1848 }, giver = { 6410 }, turnin = { 6410 }, o = "juego" }
  t[1845] = { name = { es = "Yelmo brutal", en = "Brutal Helm" }, lvl = 30, req = 20, classes = { "WARRIOR" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1844 }, giver = { 6410 }, turnin = { 6410 }, items = { 7130 }, o = "juego" }
  t[1846] = { name = { es = "Tibias de Faucedraco", en = "Dragonmaw Shinbones" }, lvl = 30, req = 20, next = 1847, classes = { "WARRIOR" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1848 }, giver = { 6411 }, turnin = { 6411 }, o = "juego" }
  t[1847] = { name = { es = "Musleras brutales", en = "Brutal Legguards" }, lvl = 30, req = 20, classes = { "WARRIOR" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1846 }, giver = { 6411 }, turnin = { 6411 }, items = { 7132 }, o = "questie" }
  t[1848] = { name = { es = "Camisote brutal", en = "Brutal Hauberk" }, lvl = 30, req = 20, classes = { "WARRIOR" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1838 }, giver = { 5878 }, turnin = { 5878 }, items = { 7133 }, best = 3, o = "juego" }
  t[1858] = { name = { es = "Mano Destrozada", en = "The Shattered Hand" }, lvl = 13, req = 10, classes = { "ROGUE" }, races = { 2, 8 }, prevAny = { 1963 }, giver = { 6446 }, turnin = { 6446 }, items = { 7298 }, o = "juego" }
  t[1859] = { name = { es = "Therzok", en = "Therzok" }, lvl = 10, req = 10, next = 1963, classes = { "ROGUE" }, races = { 2 }, excl = { 1885 }, giver = { 3170 }, turnin = { 6446 }, o = "juego" }
  t[1860] = { name = { es = "Habla con Jennea", en = "Speak with Jennea" }, lvl = 10, req = 10, next = 1861, classes = { "MAGE" }, races = { 1, 7 }, excl = { 1880 }, giver = { 328 }, turnin = { 5497 }, o = "juego" }
  t[1861] = { name = { es = "Lago Espejo", en = "Mirror Lake" }, lvl = 10, req = 10, classes = { "MAGE" }, races = { 1, 7, 95 }, excl = { 1880 }, giver = { 5497 }, turnin = { 5497 }, items = { 7508, 9513 }, o = "juego" }
  t[1878] = { name = { es = "Cazador de bolsas de agua" }, o = "juego" }
  t[1879] = { name = { es = "Habla con Bink", en = "Speak with Bink" }, lvl = 10, req = 10, next = 1880, classes = { "MAGE" }, races = { 1, 7 }, excl = { 1861 }, giver = { 1228 }, turnin = { 5144 }, o = "juego" }
  t[1880] = { name = { es = "Trastónitor maguitronic", en = "Mage-tastic Gizmonitor" }, lvl = 10, req = 10, classes = { "MAGE" }, races = { 1, 7 }, excl = { 1861 }, giver = { 5144 }, turnin = { 5144 }, items = { 7507, 9514 }, o = "juego" }
  t[1881] = { name = { es = "Habla con Anastasia", en = "Speak with Anastasia" }, lvl = 10, req = 10, next = 1882, classes = { "MAGE" }, races = { 5, 8 }, excl = { 1884 }, giver = { 2128 }, turnin = { 4568 }, o = "juego" }
  t[1882] = { name = { es = "La Hacienda Balnir", en = "The Balnir Farmstead" }, lvl = 10, req = 10, classes = { "MAGE" }, races = { 5, 8 }, excl = { 1884 }, giver = { 4568 }, turnin = { 4568 }, items = { 7507, 9514 }, o = "juego" }
  t[1883] = { name = { es = "Habla con Un'thuwa", en = "Speak with Un'thuwa" }, lvl = 10, req = 10, next = 1884, classes = { "MAGE" }, races = { 2, 5, 6, 8, 96 }, excl = { 1882 }, giver = { 3049, 7311 }, turnin = { 5880 }, o = "juego" }
  t[1884] = { name = { es = "Montones de Ju-Ju", en = "Ju-Ju Heaps" }, lvl = 10, req = 10, classes = { "MAGE" }, races = { 2, 5, 8 }, excl = { 1882 }, giver = { 5880 }, turnin = { 5880 }, items = { 7508, 9513 }, o = "juego" }
  t[1885] = { name = { es = "Mennet Carkad", en = "Mennet Carkad" }, lvl = 10, req = 10, next = 1886, classes = { "ROGUE" }, races = { 5 }, excl = { 1859 }, giver = { 2130 }, turnin = { 6467 }, o = "juego" }
  t[1886] = { name = { es = "Los Mortacechadores", en = "The Deathstalkers" }, lvl = 13, req = 10, next = 1898, classes = { "ROGUE" }, races = { 5 }, giver = { 6467 }, turnin = { 6467 }, o = "juego" }
  t[1898] = { name = { es = "Los Mortacechadores", en = "The Deathstalkers" }, lvl = 13, req = 10, next = 1899, classes = { "ROGUE" }, races = { 5 }, prevAny = { 1886 }, giver = { 6467 }, turnin = { 6522 }, o = "juego" }
  t[1899] = { name = { es = "Los Mortacechadores", en = "The Deathstalkers" }, lvl = 13, req = 10, next = 1978, classes = { "ROGUE" }, races = { 5 }, prevAny = { 1898 }, giver = { 6522 }, turnin = { 6467 }, o = "juego" }
  t[1919] = { name = { es = "Preséntate ante Jennea", en = "Report to Jennea" }, lvl = 15, req = 15, next = 1920, classes = { "MAGE" }, races = { 1, 7 }, giver = { 328, 1228, 7312 }, turnin = { 5497 }, o = "juego" }
  t[1920] = { name = { es = "Investiga lo que pasa en El Ermitaño Azul", en = "Investigate the Blue Recluse" }, lvl = 16, req = 15, next = 1921, classes = { "MAGE" }, races = { 1, 7, 95 }, giver = { 5497 }, turnin = { 5497 }, o = "juego" }
  t[1921] = { name = { es = "Recolección de materiales", en = "Gathering Materials" }, lvl = 15, req = 15, next = 1941, classes = { "MAGE" }, races = { 1, 7, 95 }, prevAny = { 1920 }, giver = { 5497 }, turnin = { 1309 }, o = "juego" }
  t[1938] = { name = { es = "Tratado de Ur sobre la Magia de las Sombras", en = "Ur's Treatise on Shadow Magic" }, lvl = 28, req = 26, next = 1940, classes = { "MAGE" }, races = { 1, 7, 95 }, giver = { 5694 }, turnin = { 5694 }, o = "juego" }
  t[1939] = { name = { es = "Alto Hechicero Andromath", en = "High Sorcerer Andromath" }, lvl = 26, req = 26, next = 1938, classes = { "MAGE" }, races = { 1, 7 }, giver = { 5144, 5497 }, turnin = { 5694 }, o = "juego" }
  t[1940] = { name = { es = "Seda prístina de araña", en = "Pristine Spider Silk" }, lvl = 26, req = 26, next = 1942, classes = { "MAGE" }, races = { 1, 7, 95 }, prevAny = { 1938 }, giver = { 5694 }, turnin = { 1309 }, o = "juego" }
  t[1941] = { name = { es = "Toga Tejemaná", en = "Manaweave Robe" }, lvl = 15, req = 15, classes = { "MAGE" }, races = { 1, 7 }, prevAny = { 1921 }, giver = { 1309 }, turnin = { 1309 }, items = { 7509 }, o = "juego" }
  t[1942] = { name = { es = "Prendas de nudo astral", en = "Astral Knot Garment" }, lvl = 26, req = 26, classes = { "MAGE" }, races = { 1, 7 }, prevAny = { 1940 }, giver = { 1309 }, turnin = { 1309 }, items = { 7511, 9516 }, o = "juego" }
  t[1943] = { name = { es = "Habla con Deino", en = "Speak with Deino" }, lvl = 26, req = 26, next = 1944, classes = { "MAGE" }, races = { 5, 8 }, giver = { 4568 }, turnin = { 5885 }, o = "juego" }
  t[1944] = { name = { es = "Aguas de Xavian", en = "Waters of Xavian" }, lvl = 26, req = 26, next = 1945, classes = { "MAGE" }, races = { 2, 5, 8 }, giver = { 5885 }, turnin = { 5885 }, o = "juego" }
  t[1945] = { name = { es = "Hermanas sonrientes", en = "Laughing Sisters" }, lvl = 26, req = 26, next = 1946, classes = { "MAGE" }, races = { 5, 8 }, prevAny = { 1944 }, giver = { 5885 }, turnin = { 3484 }, o = "juego" }
  t[1946] = { name = { es = "Prendas de encaje abisal", en = "Nether-lace Garment" }, lvl = 26, req = 26, classes = { "MAGE" }, races = { 5, 8 }, prevAny = { 1945 }, giver = { 3484 }, turnin = { 3484 }, items = { 7512, 9515 }, o = "juego" }
  t[1947] = { name = { es = "Viaje al pantano", en = "Journey to the Marsh" }, lvl = 38, req = 30, classes = { "MAGE" }, giver = { 3048, 4568, 5144, 5497, 5885 }, turnin = { 6546 }, o = "juego" }
  t[1948] = { name = { es = "Objetos de poder", en = "Items of Power" }, lvl = 40, req = 30, classes = { "MAGE" }, prevAny = { 1947 }, giver = { 6546 }, turnin = { 6546 }, o = "juego" }
  t[1949] = { name = { es = "Secretos escondidos", en = "Hidden Secrets" }, lvl = 38, req = 30, next = 1950, classes = { "MAGE" }, prevAny = { 1947 }, giver = { 6546 }, turnin = { 6548 }, o = "juego" }
  t[1950] = { name = { es = "Santo y seña", en = "Get the Scoop" }, lvl = 30, req = 30, next = 1951, classes = { "MAGE" }, prevAny = { 1949 }, giver = { 6548 }, turnin = { 6548 }, o = "juego" }
  t[1951] = { giver = { 6548 }, name = { es = "Rituales de poder", en = "Rituals of Power" }, lvl = 40, req = 30, classes = { "MAGE" }, prevAny = { 1950 }, turnin = { 6546 }, o = "questie" }
  t[1952] = { name = { es = "Varitas de mago", en = "Mage's Wand" }, lvl = 40, req = 30, classes = { "MAGE" }, prev = { 1948, 1951 }, giver = { 6546 }, turnin = { 6546 }, items = { 7513, 7514, 11263 }, best = 3, weapons = { { id = 7513, classes = 128, name = { es = "Varita Ira Ardiente", en = "Ragefire Wand" } }, { id = 7514, classes = 128, name = { es = "Varita Furia de Hielo", en = "Icefury Wand" } }, { id = 11263, classes = 128, name = { es = "Varita de potencia abisal", en = "Nether Force Wand" } } }, o = "juego" }
  t[1953] = { name = { es = "Regreso al pantano", en = "Return to the Marsh" }, lvl = 40, req = 35, next = 1954, classes = { "MAGE" }, giver = { 3048, 4568, 5144, 5497, 5885 }, turnin = { 6546 }, o = "juego" }
  t[1954] = { name = { es = "El orbe infernal", en = "The Infernal Orb" }, lvl = 40, req = 35, next = 1955, classes = { "MAGE" }, giver = { 6546 }, turnin = { 6546 }, o = "juego" }
  t[1955] = { name = { es = "El exorcismo", en = "The Exorcism" }, lvl = 40, req = 35, next = 1956, classes = { "MAGE" }, prevAny = { 1954 }, giver = { 6546 }, turnin = { 6546 }, o = "juego" }
  t[1956] = { giver = { 6546 }, name = { es = "Poder en Uldaman", en = "Power in Uldaman" }, lvl = 40, req = 35, next = 1957, classes = { "MAGE" }, prevAny = { 1955 }, turnin = { 6546 }, o = "questie" }
  t[1957] = { name = { es = "Oleadas de maná", en = "Mana Surges" }, lvl = 40, req = 35, next = 1958, classes = { "MAGE" }, prevAny = { 1956 }, giver = { 6546 }, turnin = { 6546 }, o = "juego" }
  t[1958] = { name = { es = "Poder celestial", en = "Celestial Power" }, lvl = 40, req = 35, classes = { "MAGE" }, prevAny = { 1957 }, giver = { 6546 }, turnin = { 6546 }, items = { 7515, 9517 }, best = 3, weapons = { { id = 9517, classes = 128, name = { es = "Bastón celestial", en = "Celestial Stave" } } }, o = "juego" }
  t[1959] = { name = { es = "Preséntate ante Anastasia", en = "Report to Anastasia" }, lvl = 15, req = 15, next = 1960, classes = { "MAGE" }, races = { 5, 8 }, giver = { 2128, 3049, 5880, 7311 }, turnin = { 4568 }, o = "juego" }
  t[1960] = { name = { es = "Investiga la tienda de alquimia", en = "Investigate the Alchemist Shop" }, lvl = 16, req = 15, next = 1961, classes = { "MAGE" }, races = { 2, 5, 8 }, giver = { 4568 }, turnin = { 4568 }, o = "juego" }
  t[1961] = { name = { es = "Recolección de materiales", en = "Gathering Materials" }, lvl = 15, req = 15, next = 1962, classes = { "MAGE" }, races = { 2, 5, 8 }, prevAny = { 1960 }, giver = { 4568 }, turnin = { 4576 }, o = "juego" }
  t[1962] = { name = { es = "Toga Fuegohechizo", en = "Spellfire Robes" }, lvl = 15, req = 15, classes = { "MAGE" }, races = { 5, 8 }, prevAny = { 1961 }, giver = { 4576, 11048, 11049 }, turnin = { 4576, 11048, 11049 }, items = { 7510 }, o = "juego" }
  t[1963] = { name = { es = "Mano Destrozada", en = "The Shattered Hand" }, lvl = 13, req = 10, next = 1858, classes = { "ROGUE" }, races = { 2, 8 }, giver = { 6446 }, turnin = { 6446 }, o = "juego" }
  t[1978] = { name = { es = "Los Mortacechadores", en = "The Deathstalkers" }, lvl = 13, req = 10, classes = { "ROGUE" }, races = { 5 }, prevAny = { 1899 }, giver = { 6467 }, turnin = { 2425 }, items = { 7298 }, o = "juego" }
  t[1998] = { name = { es = "Fenwick Thatros", en = "Fenwick Thatros" }, lvl = 16, req = 16, next = 1999, classes = { "ROGUE" }, races = { 5 }, giver = { 6467 }, turnin = { 6467 }, o = "juego" }
  t[1999] = { name = { es = "Herramientas de comercio", en = "Tools of the Trade" }, lvl = 20, req = 16, classes = { "ROGUE" }, races = { 5 }, prevAny = { 1998 }, giver = { 6467 }, turnin = { 6467 }, o = "juego" }
  t[2038] = { name = { es = "Suministros de Bingles" }, o = "juego" }
  t[2039] = { name = { es = "Encuentra a Bingles" }, o = "juego" }
  t[2040] = { name = { es = "Asalto subterráneo", en = "Underground Assault" }, giver = { 6579 }, lvl = 20, req = 15, races = { 1, 3, 4, 7, 95 }, turnin = { 6579 }, items = { 7606, 7607, 270015, 270016 }, o = "juego" }
  t[2041] = { name = { es = "Habla con Shoni", en = "Speak with Shoni" }, lvl = 15, req = 15, next = 2040, races = { 1, 3, 4, 7, 95 }, giver = { 6569 }, turnin = { 6579 }, o = "juego" }
  t[2098] = { name = { es = "La búsqueda de Gyromast" }, o = "juego" }
  t[2118] = { name = { es = "Tierras infestadas" }, lvl = 14, xp = 975, turnin = { 3701 }, giver = { 3701 }, o = "juego" }
  t[2138] = { name = { es = "La limpieza de la infección" }, lvl = 16, xp = 1150, giver = { 3701 }, o = "juego" }
  t[2158] = { name = { es = "Descanso y relajación" }, lvl = 5, xp = 110, giver = { 6774 }, turnin = { 295 }, choice = { 159, 4656 }, o = "juego" }
  t[2159] = { name = { es = "Envío desde Dolanaar" }, giver = { 6780 }, o = "juego" }
  t[2178] = { name = { es = "Guiso de zancudo" }, lvl = 12, xp = 900, turnin = { 3702 }, giver = { 3702 }, o = "juego" }
  t[2198] = { name = { es = "El collar hecho añicos", en = "The Shattered Necklace" }, lvl = 41, req = 37, next = 2199, races = { 1, 3, 4, 7, 95 }, giverItem = { 7666 }, turnin = { 6826 }, o = "juego" }
  t[2199] = { name = { es = "Esa información tiene un precio" }, o = "juego" }
  t[2200] = { name = { es = "El regreso a Uldaman" }, o = "juego" }
  t[2201] = { name = { es = "Encuentra las gemas" }, o = "juego" }
  t[2202] = { giver = { 6868 }, name = { es = "Componentes de Uldaman", en = "Uldaman Reagent Run" }, lvl = 42, req = 36, next = 2203, races = { 2, 5, 6, 8, 96 }, prevAny = { 2258 }, turnin = { 6868 }, items = { 9030 }, o = "questie" }
  t[2204] = { name = { es = "Restaurar el collar" }, o = "juego" }
  t[2205] = { name = { es = "Busca el SI: 7", en = "Seek out SI: 7" }, lvl = 10, req = 10, next = 2206, classes = { "ROGUE" }, races = { 1, 3, 4, 7, 95 }, giver = { 917 }, turnin = { 332 }, o = "juego" }
  t[2206] = { name = { es = "El robo", en = "Snatch and Grab" }, lvl = 10, req = 10, classes = { "ROGUE" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 2205 }, giver = { 332 }, turnin = { 332 }, items = { 7298 }, o = "juego" }
  t[2218] = { name = { es = "El camino hacia la salvación", en = "Road to Salvation" }, lvl = 10, req = 10, next = 2238, classes = { "ROGUE" }, races = { 1, 3, 4, 7, 95 }, giver = { 1234 }, turnin = { 5165 }, o = "juego" }
  t[2238] = { name = { es = "Un simple subterfugio", en = "Simple Subterfugin'" }, lvl = 10, req = 10, next = 2239, classes = { "ROGUE" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 2218 }, giver = { 5165 }, turnin = { 6886 }, o = "juego" }
  t[2239] = { name = { es = "El informe de Onin", en = "Onin's Report" }, lvl = 10, req = 10, classes = { "ROGUE" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 2238 }, giver = { 6886 }, turnin = { 5165 }, items = { 7298 }, o = "juego" }
  t[2240] = { name = { es = "La cámara oculta", en = "The Hidden Chamber" }, lvl = 40, req = 35, races = { 1, 3, 4, 7, 95 }, giver = { 6906 }, turnin = { 1356 }, items = { 9626, 9627, 270078 }, o = "juego" }
  t[2241] = { name = { es = "Cuando cae la manzana", en = "The Apple Falls" }, lvl = 10, req = 10, next = 2242, classes = { "ROGUE" }, races = { 1, 3, 4, 7, 95 }, giver = { 3599 }, turnin = { 4163 }, o = "juego" }
  t[2242] = { name = { es = "La llamada del destino", en = "Destiny Calls" }, lvl = 10, req = 10, classes = { "ROGUE" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 2241 }, giver = { 4163 }, turnin = { 4163 }, items = { 7298 }, o = "juego" }
  t[2258] = { name = { es = "Componentes de Tierras Inhóspitas", en = "Badlands Reagent Run" }, lvl = 39, req = 36, next = 2202, races = { 2, 5, 6, 8, 96 }, giver = { 6868 }, turnin = { 6868 }, o = "questie" }
  t[2259] = { name = { es = "Erion Sombrusurro", en = "Erion Shadewhisper" }, lvl = 16, req = 16, next = 2260, classes = { "ROGUE" }, races = { 1, 3, 4, 7, 95 }, giver = { 3599 }, turnin = { 4214 }, o = "juego" }
  t[2260] = { name = { es = "La orden de Erion", en = "Erion's Behest" }, lvl = 16, req = 16, classes = { "ROGUE" }, races = { 1, 3, 4, 7, 95 }, giver = { 4214 }, turnin = { 6946 }, o = "juego" }
  t[2278] = { name = { es = "Los discos de platino", en = "The Platinum Discs" }, giver = { 2748 }, lvl = 47, req = 40, turninObj = { 131474 }, o = "juego" }
  t[2279] = { name = { es = "Los discos de platino" }, o = "juego" }
  t[2280] = { name = { es = "Los discos de platino" }, o = "juego" }
  t[2281] = { name = { es = "Cita en Crestagrana", en = "Redridge Rendezvous" }, lvl = 16, req = 16, next = 2282, classes = { "ROGUE" }, races = { 1, 3, 4, 7, 95 }, giver = { 6946 }, turnin = { 6966 }, o = "juego" }
  t[2282] = { name = { es = "Molino de Alther", en = "Alther's Mill" }, lvl = 20, req = 16, classes = { "ROGUE" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 2281 }, giver = { 6966 }, turnin = { 6966 }, items = { 7907 }, o = "juego" }
  t[2283] = { name = { es = "La recuperación del collar", en = "Necklace Recovery" }, lvl = 41, req = 37, next = 2284, races = { 2, 5, 6, 8, 96 }, giver = { 6986 }, turnin = { 6986 }, o = "juego" }
  t[2284] = { name = { es = "La recuperación del collar, 2ª parte" }, o = "juego" }
  t[2298] = { name = { es = "Una regia sacudida", en = "Kingly Shakedown" }, lvl = 16, req = 16, classes = { "ROGUE" }, races = { 1, 3, 4, 7, 95 }, giver = { 5165 }, turnin = { 6946 }, o = "juego" }
  t[2299] = { name = { es = "¡Ve a hablar con Hulfdan!", en = "To Hulfdan!" }, lvl = 16, req = 16, next = 2298, classes = { "ROGUE" }, races = { 1, 3, 4, 7, 95 }, giver = { 1234 }, turnin = { 5165 }, o = "juego" }
  t[2300] = { name = { es = "SI:7", en = "SI:7" }, lvl = 16, req = 16, classes = { "ROGUE" }, races = { 1, 3, 4, 7, 95 }, giver = { 917 }, turnin = { 6946 }, o = "questie" }
  t[2318] = { name = { es = "La traducción del diario" }, o = "juego" }
  t[2338] = { name = { es = "La traducción del diario" }, o = "juego" }
  t[2339] = { name = { es = "Encuentra las gemas y la fuente de poder" }, o = "juego" }
  t[2340] = { name = { es = "Entregar las gemas" }, o = "juego" }
  t[2341] = { name = { es = "La recuperación del collar, 3ª parte" }, o = "juego" }
  t[2342] = { name = { es = "Los tesoros reclamados", en = "Reclaimed Treasures" }, giver = { 5651 }, lvl = 43, req = 33, races = { 2, 5, 6, 8, 96 }, turnin = { 5651 }, o = "juego" }
  t[2358] = { name = { es = "Cuernos de Nez'ra", en = "Horns of Nez'ra" }, lvl = 22, req = 16, classes = { "ROGUE" }, races = { 1, 3, 4, 7, 95 }, giver = { 7009 }, turnin = { 7009 }, items = { 7676 }, o = "questie" }
  t[2359] = { name = { es = "La torre de Klaven", en = "Klaven's Tower" }, lvl = 24, req = 20, next = 2607, classes = { "ROGUE" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 2360 }, giver = { 7024 }, turnin = { 332 }, items = { 18160 }, o = "juego" }
  t[2360] = { name = { es = "Mathias y los Defias", en = "Mathias and the Defias" }, lvl = 20, req = 20, next = 2359, classes = { "ROGUE" }, races = { 1, 3, 4, 7, 95 }, giver = { 332 }, turnin = { 7024 }, o = "juego" }
  t[2361] = { name = { es = "Restaurar el collar" }, o = "juego" }
  t[2378] = { name = { es = "Encuentra a los Mano Destrozada", en = "Find the Shattered Hand" }, lvl = 16, req = 16, classes = { "ROGUE" }, races = { 2, 5, 6, 8, 96 }, excl = { 2380 }, giver = { 6467 }, turnin = { 3401 }, o = "juego" }
  t[2379] = { name = { es = "Zando'zan", en = "Zando'zan" }, lvl = 16, req = 16, next = 2382, classes = { "ROGUE" }, races = { 2, 5, 6, 8, 96 }, giver = { 3401 }, turnin = { 3402 }, o = "juego" }
  t[2380] = { name = { es = "Ve a Orgrimmar", en = "To Orgrimmar!" }, lvl = 16, req = 16, classes = { "ROGUE" }, races = { 2, 5, 6, 8, 96 }, excl = { 2378 }, giver = { 3170 }, turnin = { 3401 }, o = "juego" }
  t[2381] = { name = { es = "Saquear a los saqueadores", en = "Plundering the Plunderers" }, lvl = 18, req = 16, classes = { "ROGUE" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 2382 }, giver = { 7161 }, turnin = { 7161 }, items = { 7676 }, o = "juego" }
  t[2382] = { name = { es = "Desdio de Trinquete", en = "Wrenix of Ratchet" }, lvl = 16, req = 16, next = 2381, classes = { "ROGUE" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 2379 }, giver = { 3402 }, turnin = { 7161 }, o = "juego" }
  t[2383] = { name = { es = "Pergamino sencillo" }, o = "juego" }
  t[2398] = { name = { es = "Los enanos desaparecidos", en = "The Lost Dwarves" }, giver = { 1356 }, lvl = 40, req = 35, next = 2240, races = { 1, 3, 4, 7, 95 }, turnin = { 6906 }, o = "juego" }
  t[2418] = { name = { es = "Las piedras de energía", en = "Power Stones" }, giver = { 2817 }, lvl = 36, req = 30, turnin = { 2817 }, items = { 9522, 10358, 10359, 270055 }, o = "juego" }
  t[2438] = { name = { es = "EL cazasueños esmeralda" }, giver = { 3567 }, o = "juego" }
  t[2439] = { name = { en = "The Platinum Discs", es = "Los discos de platino" }, req = 40, lvl = 47, races = { 1, 3, 4, 7, 95 }, giver = { 5387 }, turnin = { 7292 }, prevAny = { 2279 }, bag = 14, o = "questie" }
  t[2440] = { name = { en = "The Platinum Discs", es = "Los discos de platino" }, req = 40, lvl = 47, races = { 2, 5, 6, 8, 96 }, giver = { 3978 }, turnin = { 3009 }, prevAny = { 2280 }, bag = 14, o = "questie" }
  t[2458] = { name = { es = "Agente encubierto", en = "Deep Cover" }, lvl = 20, req = 20, next = 2478, classes = { "ROGUE" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 2460 }, giver = { 3401 }, turnin = { 7233 }, items = { 8066 }, o = "juego" }
  t[2459] = { name = { es = "Ferocitas el Comesueños" }, giver = { 3567 }, o = "juego" }
  t[2460] = { name = { es = "El saludo de los Mano Destrozada", en = "The Shattered Salute" }, lvl = 20, req = 20, next = 2458, classes = { "ROGUE" }, races = { 2, 5, 6, 8, 96 }, giver = { 3401 }, turnin = { 3401 }, o = "juego" }
  t[2478] = { name = { es = "Misión: posible, pero no probable", en = "Mission: Possible But Not Probable" }, lvl = 24, req = 20, next = 2479, classes = { "ROGUE" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 2458 }, giver = { 7233 }, turnin = { 3401 }, items = { 18160 }, o = "juego" }
  t[2479] = { name = { es = "La ayuda de Hinott", en = "Hinott's Assistance" }, lvl = 26, req = 20, next = 2480, classes = { "ROGUE" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 2478 }, giver = { 3401 }, turnin = { 2391 }, o = "juego" }
  t[2480] = { name = { es = "La ayuda de Hinott", en = "Hinott's Assistance" }, lvl = 20, req = 20, classes = { "ROGUE" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 2479 }, giver = { 2391 }, turnin = { 2391 }, items = { 8095 }, o = "juego" }
  t[2498] = { name = { es = "El regreso a Denalan" }, giver = { 3517 }, o = "juego" }
  t[2499] = { name = { es = "Roblegüello" }, giver = { 2080 }, o = "juego" }
  t[2500] = { name = { es = "Componentes de Tierras Inhóspitas", en = "Badlands Reagent Run" }, lvl = 39, req = 36, next = 17, races = { 1, 3, 4, 7, 95 }, giver = { 1470 }, turnin = { 1470 }, o = "juego" }
  t[2518] = { name = { es = "Las lagrimas de la Luna" }, giver = { 7313 }, o = "juego" }
  t[2519] = { name = { es = "El templo de la Luna" }, giver = { 7316 }, o = "juego" }
  t[2520] = { name = { es = "El Sacrificio de Sathrah" }, giver = { 7313 }, o = "juego" }
  t[2541] = { name = { es = "El druida durmiente" }, o = "juego" }
  t[2607] = { name = { es = "Toque de Zanzil", en = "The Touch of Zanzil" }, lvl = 20, req = 20, next = 2608, classes = { "ROGUE" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 2359 }, giver = { 332 }, turnin = { 7207 }, o = "juego" }
  t[2608] = { name = { es = "Toque de Zanzil", en = "The Touch of Zanzil" }, lvl = 20, req = 20, next = 2609, classes = { "ROGUE" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 2607 }, giver = { 7207 }, turnin = { 7207 }, o = "juego" }
  t[2609] = { name = { es = "Toque de Zanzil", en = "The Touch of Zanzil" }, lvl = 20, req = 20, classes = { "ROGUE" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 2608 }, giver = { 7207 }, turnin = { 7207 }, items = { 8432 }, o = "juego" }
  t[2745] = { name = { es = "Infíltrate en el castillo", en = "Infiltrating the Castle" }, lvl = 31, req = 16, next = 2746, races = { 1, 3, 4, 7, 95 }, prevAny = { 350 }, giver = { 482 }, turnin = { 7766 }, o = "questie" }
  t[2746] = { name = { es = "Objetos importantes", en = "Items of Some Consequence" }, lvl = 31, req = 16, next = 434, races = { 1, 3, 4, 7, 95 }, prevAny = { 2745 }, giver = { 7766 }, turnin = { 7766 }, o = "questie" }
  t[2754] = { name = { es = "Cuernos de frenesí" }, o = "juego" }
  t[2756] = { name = { es = "Los viejos hábitos" }, o = "juego" }
  t[2758] = { name = { es = "El origen de la herrería" }, o = "juego" }
  t[2759] = { name = { es = "Buscando a Galvan" }, o = "juego" }
  t[2762] = { name = { es = "La veraplata no es verídica" }, o = "juego" }
  t[2763] = { name = { es = "El arte de imbuir" }, o = "juego" }
  t[2765] = { name = { es = "¡Experto herrero!" }, o = "juego" }
  t[2768] = { name = { es = "Cetro Divinomático", en = "Divino-matic Rod" }, giver = { 7407 }, lvl = 47, req = 40, turnin = { 7407 }, items = { 9533, 9534, 270099 }, o = "juego" }
  t[2769] = { name = { es = "Los hermanos Pernolatón", en = "The Brassbolts Brothers" }, lvl = 46, req = 40, next = 2770, races = { 1, 3, 4, 7, 95 }, giver = { 6169 }, turnin = { 4453 }, o = "questie" }
  t[2770] = { name = { es = "Gahz'rilla", en = "Gahz'rilla" }, giver = { 4453 }, lvl = 50, req = 40, turnin = { 4453 }, items = { 11122 }, o = "juego" }
  t[2771] = { name = { es = "La cabeza sobre los hombros" }, o = "juego" }
  t[2841] = { name = { es = "Las guerras de la plataforma", en = "Rig Wars" }, giver = { 3412 }, lvl = 35, req = 25, races = { 2, 5, 6, 8, 96 }, turnin = { 3412 }, items = { 9623, 9624, 9625 }, o = "juego" }
  t[2842] = { name = { es = "Scooty, ingeniero jefe", en = "Chief Engineer Scooty" }, giver = { 3413 }, lvl = 35, req = 20, next = 2843, races = { 2, 5, 6, 8, 96 }, turnin = { 7853 }, o = "juego" }
  t[2843] = { name = { es = "¡Gnomer-yaaaaa!", en = "Gnomer-gooooone!" }, giver = { 7853 }, lvl = 35, req = 20, races = { 2, 5, 6, 8, 96 }, prevAny = { 2842 }, turnin = { 7853 }, items = { 9173 }, o = "juego" }
  t[2846] = { name = { es = "Tiara de la Profundidad", en = "Tiara of the Deep" }, giver = { 6546 }, lvl = 46, req = 40, turnin = { 6546 }, items = { 9527, 9531, 270098 }, o = "juego" }
  t[2861] = { name = { es = "La tarea de Tabetha", en = "Tabetha's Task" }, lvl = 46, req = 40, next = 2846, giver = { 4568, 5144, 5497, 5885 }, turnin = { 6546 }, o = "questie" }
  t[2864] = { name = { es = "Tran'rek", en = "Tran'rek" }, lvl = 45, req = 40, next = 2865, giver = { 773 }, turnin = { 7876 }, o = "questie" }
  t[2865] = { name = { es = "Caparazones de escarabajo", en = "Scarab Shells" }, giver = { 7876 }, lvl = 45, req = 40, turnin = { 7876 }, o = "juego" }
  t[2904] = { name = { es = "Un buen lío", en = "A Fine Mess" }, giver = { 7850 }, lvl = 30, req = 24, turnin = { 7853 }, items = { 9535, 9536, 270042 }, o = "juego" }
  t[2922] = { name = { es = "¡Salva el cerebro de Techrobot!", en = "Save Techbot's Brain!" }, giver = { 7944 }, lvl = 26, req = 20, races = { 1, 3, 4, 7, 95 }, turnin = { 7944 }, o = "juego" }
  t[2923] = { name = { es = "Maestro manitas Sobrechispa", en = "Tinkmaster Overspark" }, lvl = 26, req = 20, next = 2922, races = { 1, 3, 4, 7, 95 }, giver = { 7917 }, turnin = { 7944 }, o = "juego" }
  t[2924] = { name = { es = "Esencias artificiales", en = "Essential Artificials" }, giver = { 6169 }, lvl = 30, req = 24, races = { 1, 3, 4, 7, 95 }, turnin = { 6169 }, o = "juego" }
  t[2925] = { name = { es = "Klockmort Palmalicate", en = "Klockmort's Essentials" }, lvl = 30, req = 24, next = 2924, races = { 1, 3, 4, 7, 95 }, giver = { 6142 }, turnin = { 6169 }, o = "questie" }
  t[2926] = { name = { es = "Gnogaine", en = "Gnogaine" }, giver = { 1268 }, lvl = 27, req = 20, next = 2962, races = { 1, 3, 4, 7, 95 }, turnin = { 1268 }, o = "juego" }
  t[2927] = { name = { es = "Al día siguiente", en = "The Day After" }, lvl = 27, req = 20, next = 2926, races = { 1, 3, 4, 7, 95 }, giver = { 6569 }, turnin = { 1268 }, o = "questie" }
  t[2928] = { name = { es = "Gyrodrillmatic Excavationators", en = "Gyrodrillmatic Excavationators" }, giver = { 6579 }, lvl = 30, req = 20, races = { 1, 3, 4, 7, 95 }, turnin = { 6579 }, items = { 9608, 9609, 270045 }, o = "juego" }
  t[2929] = { name = { es = "La gran traición", en = "The Grand Betrayal" }, giver = { 7937 }, lvl = 35, req = 25, races = { 1, 3, 4, 7, 95 }, turnin = { 7937 }, items = { 9623, 9624, 9625 }, o = "juego" }
  t[2930] = { name = { es = "Rescatar los datos", en = "Data Rescue" }, giver = { 7950 }, lvl = 30, req = 25, races = { 1, 3, 4, 7, 95 }, turnin = { 7950 }, items = { 9604, 9605 }, o = "juego" }
  t[2931] = { name = { es = "Trabajar para Funditubo", en = "Castpipe's Task" }, lvl = 28, req = 25, next = 2930, races = { 1, 3, 4, 7, 95 }, giver = { 4077 }, turnin = { 7950 }, o = "questie" }
  t[2933] = { name = { es = "Botellas de veneno", en = "Venom Bottles" }, lvl = 43, req = 40, next = 2934, races = { 2, 5, 6, 8, 96 }, giverObj = { 142702 }, turnin = { 2216 }, o = "questie" }
  t[2934] = { name = { es = "Glándula de veneno intacta", en = "Undamaged Venom Sac" }, lvl = 45, req = 40, next = 2935, races = { 2, 5, 6, 8, 96 }, prevAny = { 2933 }, giver = { 2216 }, turnin = { 2216 }, o = "questie" }
  t[2935] = { name = { es = "Consulta al maestro Gadrin", en = "Consult Master Gadrin" }, lvl = 45, req = 40, next = 2936, races = { 2, 5, 6, 8, 96 }, prevAny = { 2934 }, giver = { 2216 }, turnin = { 3188 }, o = "questie" }
  t[2936] = { giver = { 3188 }, name = { es = "Diosa araña", en = "The Spider God" }, lvl = 45, req = 40, next = 2937, races = { 2, 5, 6, 8, 96 }, prevAny = { 2935 }, turnin = { 3188 }, o = "questie" }
  t[2945] = { name = { es = "Un anillo sucio", en = "Grime-Encrusted Ring" }, lvl = 34, req = 28, giverItem = { 9326 }, turninObj = { 142487 }, o = "juego" }
  t[2947] = { name = { es = "La devolución del anillo" }, o = "juego" }
  t[2949] = { name = { es = "La devolución del anillo" }, o = "juego" }
  t[2951] = { name = { es = "¡El Destellamatic 5200!", en = "The Sparklematic 5200!" }, lvl = 30, req = 25, excl = { 4601, 4602 }, giverObj = { 142487 }, turninObj = { 142487 }, o = "juego" }
  t[2952] = { name = { es = "¡El Destellamatic 5200!" }, o = "juego" }
  t[2962] = { name = { es = "Necesitamos más material verdoso", en = "The Only Cure is More Green Glow" }, giver = { 1268 }, lvl = 30, req = 20, races = { 1, 3, 4, 7, 95 }, prevAny = { 2926 }, turnin = { 1268 }, o = "juego" }
  t[2983] = { name = { es = "La llamada del Fuego", en = "Call of Fire" }, lvl = 10, req = 10, next = 1524, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, excl = { 1522, 1523, 2984 }, giver = { 3173 }, turnin = { 5907 }, o = "juego" }
  t[2984] = { name = { es = "La llamada del Fuego", en = "Call of Fire" }, lvl = 10, req = 10, next = 1524, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, excl = { 1522, 1523, 2983 }, giver = { 3066 }, turnin = { 5907 }, o = "juego" }
  t[2985] = { name = { es = "La llamada del agua", en = "Call of Water" }, lvl = 20, req = 20, next = 1530, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, excl = { 1528, 1529, 2986 }, giver = { 3173 }, turnin = { 5901 }, o = "juego" }
  t[2986] = { name = { es = "La llamada del agua", en = "Call of Water" }, lvl = 20, req = 20, next = 1530, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, excl = { 1528, 1529, 2985 }, giver = { 3066 }, turnin = { 5901 }, o = "juego" }
  t[2988] = { name = { es = "Las jaulas de Secacorteza", en = "Witherbark Cages" }, lvl = 45, req = 40, next = 2989, races = { 1, 3, 4, 7, 95 }, giver = { 5636 }, turnin = { 5636 }, o = "juego" }
  t[2989] = { name = { es = "El Altar de Zul", en = "The Altar of Zul" }, lvl = 48, req = 40, next = 2990, races = { 1, 3, 4, 7, 95 }, prevAny = { 2988 }, giver = { 5636 }, turnin = { 5636 }, o = "juego" }
  t[2990] = { name = { es = "Thadius Sombramacabra", en = "Thadius Grimshade" }, lvl = 47, req = 40, next = 2991, races = { 1, 3, 4, 7, 95 }, prevAny = { 2989 }, giver = { 5636 }, turnin = { 8022 }, o = "juego" }
  t[2991] = { name = { es = "Medallón de Nekrum", en = "Nekrum's Medallion" }, giver = { 8022 }, lvl = 47, req = 40, next = 2992, races = { 1, 3, 4, 7, 95 }, prevAny = { 2990 }, turnin = { 8022 }, o = "juego" }
  t[2996] = { name = { es = "Buscando a Strahad", en = "Seeking Strahad" }, lvl = 30, req = 30, next = 1801, classes = { "WARLOCK" }, races = { 2, 5, 6, 8, 96 }, giver = { 5875 }, turnin = { 6251 }, o = "juego" }
  t[2997] = { name = { es = "El Libro de la Divinidad", en = "Tome of Divinity" }, lvl = 12, req = 12, next = 1646, classes = { "PALADIN" }, races = { 3 }, excl = { 2999, 3000 }, giver = { 1232 }, turnin = { 6179 }, o = "juego" }
  t[2998] = { name = { es = "Libro de la Divinidad", en = "Tome of Divinity" }, lvl = 12, giver = { 927 }, req = 12, next = 1642, classes = { "PALADIN" }, races = { 1 }, excl = { 3681 }, turnin = { 6171 }, o = "juego" }
  t[2999] = { name = { es = "El Libro de la Divinidad", en = "Tome of Divinity" }, lvl = 12, req = 12, next = 1646, classes = { "PALADIN" }, races = { 3 }, excl = { 2997, 3000 }, giver = { 5149 }, turnin = { 6179 }, o = "juego" }
  t[3000] = { name = { es = "El Libro de la Divinidad", en = "Tome of Divinity" }, lvl = 12, req = 12, next = 1646, classes = { "PALADIN" }, races = { 3 }, excl = { 2997, 2999 }, giver = { 928 }, turnin = { 6179 }, o = "questie" }
  t[3001] = { name = { es = "Buscando a Strahad", en = "Seeking Strahad" }, lvl = 30, req = 30, next = 1801, classes = { "WARLOCK" }, races = { 2, 5, 6, 8, 96 }, giver = { 5675 }, turnin = { 6251 }, o = "juego" }
  t[3042] = { name = { es = "Temple trol", en = "Troll Temper" }, giver = { 7804 }, lvl = 45, req = 40, turnin = { 7804 }, o = "juego" }
  t[3065] = { name = { es = "Tablilla sencilla" }, o = "juego" }
  t[3082] = { name = { es = "Tablilla con grabados" }, o = "juego" }
  t[3083] = { name = { es = "Tablilla encriptada" }, o = "juego" }
  t[3085] = { name = { es = "Tablilla Sagrada" }, o = "juego" }
  t[3086] = { name = { es = "Tablilla con glifos" }, o = "juego" }
  t[3088] = { name = { es = "Pergamino encriptado" }, o = "juego" }
  t[3089] = { name = { es = "Pergamino inscrito con runas" }, o = "juego" }
  t[3090] = { name = { es = "Pergamino corrupto" }, o = "juego" }
  t[3091] = { name = { es = "La nota simple" }, o = "juego" }
  t[3092] = { name = { es = "La nota con grabados" }, lvl = 1, xp = 40, giver = { 2980 }, turnin = { 3061 }, o = "juego" }
  t[3093] = { name = { es = "La nota con runas" }, o = "juego" }
  t[3094] = { name = { es = "La nota verde" }, o = "juego" }
  t[3095] = { name = { es = "Un pergamino simple" }, o = "juego" }
  t[3096] = { name = { es = "Un pergamino encriptado" }, o = "juego" }
  t[3097] = { name = { es = "Un pergamino sagrado" }, o = "juego" }
  t[3098] = { name = { es = "Un pergamino con glifos" }, o = "juego" }
  t[3099] = { name = { es = "Un pergamino manchado" }, o = "juego" }
  t[3100] = { name = { es = "Una carta simple" }, o = "juego" }
  t[3101] = { name = { es = "Una carta consagrada" }, giver = { 197 }, o = "juego" }
  t[3102] = { name = { es = "Una carta cifrada" }, o = "juego" }
  t[3103] = { name = { es = "Una carta sagrada" }, o = "juego" }
  t[3104] = { name = { es = "Una carta con glifos" }, o = "juego" }
  t[3105] = { name = { es = "Una carta impía" }, o = "juego" }
  t[3106] = { name = { es = "Runa simple" }, o = "juego" }
  t[3107] = { name = { es = "Runa consagrada" }, o = "juego" }
  t[3108] = { name = { es = "Runa con grabados" }, o = "juego" }
  t[3109] = { name = { es = "Runa encriptada" }, o = "juego" }
  t[3110] = { name = { es = "Runa sagrada" }, o = "juego" }
  t[3112] = { name = { es = "Memorándum simple" }, o = "juego" }
  t[3113] = { name = { es = "Memorándum encriptado" }, o = "juego" }
  t[3114] = { name = { es = "Memorándum con inscripciones" }, o = "juego" }
  t[3115] = { name = { es = "Memorándum corrupto" }, o = "juego" }
  t[3116] = { name = { es = "El sigilo simple" }, o = "juego" }
  t[3117] = { name = { es = "El sigilo con grabados" }, o = "juego" }
  t[3118] = { name = { es = "El sigilo cifrado" }, o = "juego" }
  t[3119] = { name = { es = "El sigilo sagrado" }, o = "juego" }
  t[3120] = { name = { es = "El sigilo verde" }, giver = { 2079 }, o = "juego" }
  t[3129] = { name = { es = "Armas del espíritu" }, o = "juego" }
  t[3341] = { name = { es = "Acaba con la amenaza", en = "Bring the End" }, giver = { 2308 }, lvl = 42, req = 37, races = { 2, 5, 6, 8, 96 }, turnin = { 2308 }, items = { 10823, 10824, 270081 }, o = "juego" }
  t[3366] = { name = { es = "El fragmento brillante" }, lvl = 25, o = "juego" }
  t[3373] = { name = { es = "Esencia de Eranikus", en = "The Essence of Eranikus" }, giver = { 5709 }, lvl = 55, req = 48, next = 3374, turninObj = { 148512 }, items = { 10455 }, o = "juego" }
  t[3376] = { name = { es = "La cabeza de Cornapunta" }, lvl = 5, xp = 675, giver = { 3209 }, turnin = { 3209 }, choice = { 10635, 10636 }, o = "juego" }
  t[3380] = { name = { es = "El Templo Sumergido", en = "The Sunken Temple" }, lvl = 51, req = 46, next = 3444, races = { 2, 5, 6, 8, 96 }, giver = { 8115 }, turnin = { 7771 }, o = "juego" }
  t[3381] = { name = { es = "Un encuentro con el maestro" }, lvl = 48, o = "juego" }
  t[3441] = { name = { es = "Castigo divino", en = "Divine Retribution" }, lvl = 48, req = 40, next = 3442, giver = { 8479 }, turnin = { 8479 }, o = "juego" }
  t[3442] = { name = { es = "La llama pura", en = "The Flawless Flame" }, lvl = 48, req = 40, next = 3443, prevAny = { 3441 }, giver = { 8479 }, turnin = { 8479 }, o = "juego" }
  t[3443] = { name = { es = "Forjar el mango", en = "Forging the Shaft" }, lvl = 48, req = 40, next = 3452, prevAny = { 3442 }, giver = { 8479 }, turnin = { 8479 }, o = "juego" }
  t[3444] = { name = { es = "El Círculo de Piedras", en = "The Stone Circle" }, lvl = 51, req = 46, prevAny = { 3380, 3445 }, giver = { 7771 }, turnin = { 7771 }, o = "juego" }
  t[3445] = { name = { es = "El Templo Sumergido", en = "The Sunken Temple" }, lvl = 51, req = 46, next = 3444, races = { 1, 3, 4, 7, 95 }, giver = { 7900 }, turnin = { 7771 }, o = "questie" }
  t[3446] = { name = { es = "En las profundidades", en = "Into the Depths" }, giver = { 7771 }, lvl = 51, req = 46, prevAny = { 3444 }, turninObj = { 148836 }, o = "juego" }
  t[3447] = { name = { es = "El secreto del círculo", en = "Secret of the Circle" }, giver = { 7771 }, lvl = 51, req = 46, prevAny = { 3444 }, turninObj = { 148838 }, items = { 10773 }, o = "juego" }
  t[3452] = { name = { es = "El soporte para la llama", en = "The Flame's Casing" }, lvl = 50, req = 40, next = 3453, prevAny = { 3443 }, giver = { 8479 }, turnin = { 8479 }, o = "juego" }
  t[3453] = { name = { es = "La Antorcha de Reprensión", en = "The Torch of Retribution" }, lvl = 50, req = 40, next = 3454, prevAny = { 3452 }, giver = { 8479 }, turnin = { 8479 }, o = "juego" }
  t[3454] = { name = { es = "La Antorcha de Reprensión", en = "The Torch of Retribution" }, lvl = 50, req = 40, next = 3462, prevAny = { 3453 }, giver = { 8479 }, turninObj = { 149047 }, items = { 10515 }, o = "juego" }
  t[3462] = { name = { es = "Escudero Maltrake", en = "Squire Maltrake" }, lvl = 50, req = 40, next = 3463, prevAny = { 3454 }, giver = { 8479 }, turnin = { 8509 }, o = "juego" }
  t[3463] = { name = { es = "¡Préndelas fuego!", en = "Set Them Ablaze!" }, lvl = 52, req = 40, next = 3481, prevAny = { 3462 }, giver = { 8509 }, turnin = { 8509 }, items = { 10742, 10743, 10744 }, o = "juego" }
  t[3481] = { name = { es = "Abalorios...", en = "Trinkets..." }, lvl = 50, req = 40, next = 4022, prevAny = { 3463 }, giverObj = { 149502 }, turninObj = { 149502 }, items = { 10569 }, o = "juego" }
  t[3519] = { name = { es = "Un amigo en apuros" }, giver = { 8584 }, o = "juego" }
  t[3520] = { name = { es = "Los espíritus de los estriadores", en = "Screecher Spirits" }, lvl = 44, req = 40, next = 3527, giver = { 8579 }, turnin = { 8579 }, o = "juego" }
  t[3521] = { name = { es = "En antídoto de Iverron" }, giver = { 8583 }, o = "juego" }
  t[3522] = { name = { es = "En antídoto de Iverron" }, giver = { 8583 }, o = "juego" }
  t[3523] = { name = { es = "La plaga de la Zahúrda", en = "Scourge of the Downs" }, giver = { 8516 }, lvl = 37, req = 32, next = 3525, turnin = { 8516 }, o = "juego" }
  t[3524] = { name = { es = "Varado" }, lvl = 13, xp = 675, giver = { 10219 }, turnin = { 10219 }, o = "juego" }
  t[3525] = { name = { es = "Extinguir el ídolo", en = "Extinguishing the Idol" }, giver = { 8516 }, lvl = 37, req = 32, prevAny = { 3523 }, turninObj = { 152097 }, items = { 10710 }, o = "juego" }
  t[3527] = { name = { es = "La profecía de Mosh'aru", en = "The Prophecy of Mosh'aru" }, giver = { 8579 }, lvl = 47, req = 40, next = 4787, prevAny = { 3520 }, turnin = { 8579 }, o = "juego" }
  t[3528] = { name = { es = "El dios Hakkar", en = "The God Hakkar" }, giver = { 8579 }, lvl = 53, req = 40, next = 5065, prevAny = { 4787 }, turnin = { 8579 }, items = { 10749, 10750, 10751, 270117 }, o = "juego" }
  t[3628] = { name = { en = "You Are Rakh'likh, Demon", es = "Eres Rakh'likh, demonio" }, req = 45, lvl = 60, giver = { 7572 }, turnin = { 7572 }, prevAny = { 3627 }, bag = 16, o = "questie" }
  t[3631] = { name = { es = "Invoca un malignoecus", en = "Summon Felsteed" }, lvl = 40, req = 40, next = 4490, classes = { "WARLOCK" }, races = { 2, 5, 6, 8, 96 }, excl = { 4487, 4488, 4489 }, giver = { 3326 }, turnin = { 6251 }, o = "juego" }
  t[3636] = { name = { es = "Trae la Luz", en = "Bring the Light" }, giver = { 1284 }, lvl = 42, req = 39, races = { 1, 3, 4, 7, 95 }, turnin = { 1284 }, items = { 10823, 10824, 270081 }, o = "juego" }
  t[3681] = { name = { es = "Libro de la Divinidad", en = "Tome of Divinity" }, lvl = 12, req = 12, next = 1642, classes = { "PALADIN" }, races = { 1 }, excl = { 2998 }, giver = { 5149 }, turnin = { 6171 }, o = "juego" }
  t[3701] = { name = { es = "Las ruinas humeantes de Thaurissan", en = "The Smoldering Ruins of Thaurissan" }, lvl = 54, req = 50, next = 4341, races = { 1, 3, 4, 7, 95 }, prevAny = { 3702 }, giver = { 8879 }, turnin = { 8879 }, items = { 12102 }, o = "juego" }
  t[3702] = { name = { es = "Las ruinas humeantes de Thaurissan", en = "The Smoldering Ruins of Thaurissan" }, lvl = 54, req = 50, next = 3701, races = { 1, 3, 4, 7, 95 }, giver = { 8879 }, turnin = { 8879 }, o = "juego" }
  t[3741] = { name = { es = "El collar de Hilary" }, lvl = 15, xp = 1390, giver = { 8965 }, turnin = { 8962 }, o = "juego" }
  t[3765] = { name = { es = "Lejana corrupción", en = "The Corruption Abroad" }, lvl = 24, req = 18, next = 1275, races = { 1, 3, 4, 7, 95 }, giver = { 4984 }, turnin = { 8997 }, o = "juego" }
  t[3801] = { name = { es = "El legado de los Hierro Negro", en = "Dark Iron Legacy" }, lvl = 52, req = 48, next = 3802, giver = { 8888 }, turnin = { 8888 }, o = "juego" }
  t[3802] = { name = { es = "El legado de los Hierro Negro", en = "Dark Iron Legacy" }, giver = { 8888 }, lvl = 52, req = 48, prevAny = { 3801 }, turninObj = { 164689 }, items = { 11000 }, o = "juego" }
  t[3903] = { name = { es = "Milly Osworth" }, lvl = 4, xp = 35, giver = { 823 }, turnin = { 9296 }, o = "juego" }
  t[3904] = { name = { es = "La cosecha de Milly" }, lvl = 4, xp = 180, giver = { 9296 }, turnin = { 9296 }, o = "juego" }
  t[3905] = { name = { es = "Informe de la vendimia" }, lvl = 4, xp = 360, giver = { 9296 }, turnin = { 952 }, choice = { 2690, 11475 }, o = "juego" }
  t[3906] = { name = { es = "La discordia de las llamas", en = "Disharmony of Flame" }, giver = { 9084 }, lvl = 52, req = 48, next = 3907, races = { 2, 5, 6, 8, 96 }, turnin = { 9084 }, o = "juego" }
  t[3907] = { name = { es = "La discordia de las llamas", en = "Disharmony of Fire" }, giver = { 9084 }, lvl = 56, req = 48, races = { 2, 5, 6, 8, 96 }, prevAny = { 3906 }, turnin = { 9084 }, items = { 12112, 12113, 12114, 12115 }, o = "juego" }
  t[3911] = { name = { es = "El último elemento" }, lvl = 54, o = "juego" }
  t[3981] = { name = { es = "Comandante Gor'shak", en = "Commander Gor'shak" }, giver = { 9081 }, lvl = 52, req = 48, next = 3982, races = { 2, 5, 6, 8, 96 }, prevAny = { 3906 }, turnin = { 9020 }, o = "juego" }
  t[3982] = { name = { es = "¿Qué pasa?", en = "What Is Going On?" }, lvl = 54, req = 48, next = 4001, races = { 2, 5, 6, 8, 96 }, prevAny = { 3981 }, giver = { 9020 }, turnin = { 9020 }, o = "juego" }
  t[4001] = { name = { es = "¿Qué pasa?", en = "What Is Going On?" }, lvl = 54, req = 48, next = 4002, races = { 2, 5, 6, 8, 96 }, prevAny = { 3982 }, giver = { 9020 }, turnin = { 4949 }, o = "juego" }
  t[4002] = { name = { es = "Los Reinos del Este", en = "The Eastern Kingdom" }, lvl = 54, req = 48, next = 4003, races = { 2, 5, 6, 8, 96 }, prevAny = { 4001 }, giver = { 4949 }, turnin = { 4949 }, o = "juego" }
  t[4003] = { name = { es = "El rescate real", en = "The Royal Rescue" }, giver = { 4949 }, lvl = 59, req = 48, next = 4004, races = { 2, 5, 6, 8, 96 }, prevAny = { 4002 }, turnin = { 8929 }, o = "juego" }
  t[4004] = { name = { es = "¿Princesa salvada?" }, o = "juego" }
  t[4022] = { name = { es = "Un sabor a llamarada", en = "A Taste of Flame" }, lvl = 54, req = 52, next = 4024, prevAny = { 3481 }, excl = { 4023 }, giver = { 9459 }, turnin = { 9459 }, o = "juego" }
  t[4023] = { name = { es = "Un sabor a llamarada", en = "A Taste of Flame" }, lvl = 54, req = 52, next = 4024, excl = { 4022 }, giver = { 9459 }, turnin = { 9459 }, o = "questie" }
  t[4024] = { name = { es = "Un sabor a llamarada", en = "A Taste of Flame" }, giver = { 9459 }, lvl = 58, req = 52, prevAny = { 4022, 4023 }, turnin = { 9459 }, items = { 12066, 12082, 12083 }, o = "juego" }
  t[4061] = { name = { es = "La revuelta de las máquinas", en = "The Rise of the Machines" }, lvl = 54, req = 52, next = 4062, races = { 2, 5, 6, 8, 96 }, giver = { 9079 }, turnin = { 9079 }, o = "juego" }
  t[4062] = { name = { es = "La revuelta de las máquinas", en = "The Rise of the Machines" }, lvl = 54, req = 52, next = 4063, races = { 2, 5, 6, 8, 96 }, prevAny = { 4061 }, giver = { 9079 }, turnin = { 2921 }, o = "juego" }
  t[4063] = { name = { es = "La revuelta de las máquinas", en = "The Rise of the Machines" }, giver = { 2921 }, lvl = 58, req = 52, races = { 2, 5, 6, 8, 96 }, prevAny = { 4062 }, turnin = { 2921 }, items = { 12108, 12109, 12110, 12111 }, o = "juego" }
  t[4081] = { name = { es = "MATAR INMEDIATAMENTE: enanos Hierro Negro", en = "KILL ON SIGHT: Dark Iron Dwarves" }, lvl = 52, req = 48, next = 4082, races = { 2, 5, 6, 8, 96 }, giverObj = { 164867 }, turnin = { 9077 }, o = "juego" }
  t[4082] = { name = { es = "MATAR INMEDIATAMENTE: oficiales Hierro Negro de alto rango", en = "KILL ON SIGHT: High Ranking Dark Iron Officials" }, lvl = 54, req = 50, next = 4122, races = { 2, 5, 6, 8, 96 }, prevAny = { 4081 }, giverObj = { 164868 }, turnin = { 9077 }, o = "juego" }
  t[4083] = { name = { es = "El cáliz espectral" }, o = "juego" }
  t[4121] = { name = { es = "¡Estás en un aprieto!", en = "Precarious Predicament" }, lvl = 58, req = 52, next = 4132, races = { 2, 5, 6, 8, 96 }, prevAny = { 4122 }, giver = { 9520 }, turnin = { 9080 }, o = "juego" }
  t[4122] = { name = { es = "Grark Lorkrub", en = "Grark Lorkrub" }, lvl = 58, req = 52, next = 4121, races = { 2, 5, 6, 8, 96 }, prevAny = { 4082 }, giver = { 9080 }, turnin = { 9520 }, o = "juego" }
  t[4123] = { name = { es = "El Corazón de la Montaña", en = "The Heart of the Mountain" }, giver = { 9536 }, lvl = 55, req = 50, turnin = { 9536 }, o = "juego" }
  t[4126] = { name = { es = "Hurley Negrálito", en = "Hurley Blackbreath" }, giver = { 1267 }, lvl = 55, req = 50, races = { 1, 3, 4, 7, 95 }, turnin = { 1267 }, items = { 11964, 12000, 12003 }, o = "juego" }
  t[4128] = { name = { es = "Ragnar Cebatruenos", en = "Ragnar Thunderbrew" }, lvl = 55, req = 50, next = 4126, races = { 1, 3, 4, 7, 95 }, giver = { 9540 }, turnin = { 1267 }, o = "questie" }
  t[4132] = { giver = { 9077 }, name = { es = "Operación: muerte a Forjafuria", en = "Operation: Death to Angerforge" }, lvl = 58, req = 52, races = { 2, 5, 6, 8, 96 }, prevAny = { 4121 }, turnin = { 9077 }, items = { 12059 }, o = "questie" }
  t[4133] = { name = { es = "Vivian Latumba", en = "Vivian Lagrave" }, lvl = 55, req = 50, next = 4134, races = { 2, 5, 6, 8, 96 }, giver = { 5204 }, turnin = { 9078 }, o = "questie" }
  t[4134] = { name = { es = "La receta perdida de Cebatruenos", en = "Lost Thunderbrew Recipe" }, giver = { 9078 }, lvl = 55, req = 50, races = { 2, 5, 6, 8, 96 }, turnin = { 9078 }, items = { 3928, 6149, 11964, 12000 }, o = "juego" }
  t[4136] = { name = { es = "Ribbly Llavenrosca", en = "Ribbly Screwspigot" }, giver = { 9544 }, lvl = 53, req = 48, turnin = { 9544 }, items = { 11865, 11963, 12049 }, o = "juego" }
  t[4141] = { name = { es = "Muigin y Larion", en = "Muigin and Larion" }, lvl = 52, req = 47, next = 4142, races = { 1, 3, 4, 7, 95 }, giver = { 9119 }, turnin = { 9119 }, o = "questie" }
  t[4142] = { name = { es = "Visita a Gregan", en = "A Visit to Gregan" }, lvl = 52, req = 47, next = 4143, races = { 1, 3, 4, 7, 95 }, prevAny = { 4141 }, giver = { 9119 }, turnin = { 7775 }, o = "questie" }
  t[4143] = { giver = { 7775 }, name = { es = "Bruma del mal", en = "Haze of Evil" }, lvl = 52, req = 47, next = 4144, races = { 1, 3, 4, 7, 95 }, prevAny = { 4142 }, turnin = { 9119 }, o = "questie" }
  t[4145] = { name = { es = "Larion y Muigin", en = "Larion and Muigin" }, lvl = 52, req = 47, next = 4147, races = { 2, 5, 6, 8, 96 }, giver = { 9118 }, turnin = { 9118 }, o = "juego" }
  t[4146] = { name = { es = "Combustible de irradior", en = "Zapper Fuel" }, giver = { 8496 }, lvl = 52, req = 47, next = 4148, races = { 2, 5, 6, 8, 96 }, prevAny = { 4147 }, turnin = { 9118 }, o = "juego" }
  t[4147] = { name = { es = "El taller de Marvon", en = "Marvon's Workshop" }, lvl = 52, req = 47, next = 4146, races = { 2, 5, 6, 8, 96 }, prevAny = { 4145 }, giver = { 9118 }, turnin = { 8496 }, o = "juego" }
  t[4161] = { name = { es = "La receta de los Kaldorei" }, lvl = 7, giver = { 6286 }, o = "juego" }
  t[4182] = { name = { es = "La amenaza de los dragonantes", en = "Dragonkin Menace" }, lvl = 54, req = 48, next = 4183, races = { 1, 3, 4, 7, 95 }, giver = { 9562 }, turnin = { 9562 }, o = "juego" }
  t[4183] = { name = { es = "Los verdaderos maestros", en = "The True Masters" }, lvl = 54, req = 48, next = 4184, races = { 1, 3, 4, 7, 95 }, prevAny = { 4182 }, giver = { 9562 }, turnin = { 344 }, o = "juego" }
  t[4184] = { name = { es = "Los verdaderos maestros", en = "The True Masters" }, lvl = 54, req = 48, next = 4185, races = { 1, 3, 4, 7, 95 }, prevAny = { 4183 }, giver = { 344 }, turnin = { 1748 }, o = "juego" }
  t[4185] = { name = { es = "Los verdaderos maestros", en = "The True Masters" }, lvl = 54, req = 48, next = 4186, races = { 1, 3, 4, 7, 95 }, prevAny = { 4184 }, giver = { 1748 }, turnin = { 1748 }, o = "juego" }
  t[4186] = { name = { es = "Los verdaderos maestros", en = "The True Masters" }, lvl = 54, req = 48, next = 4223, races = { 1, 3, 4, 7, 95 }, prevAny = { 4185 }, giver = { 1748 }, turnin = { 344 }, o = "juego" }
  t[4201] = { name = { es = "La poción de enamoramiento", en = "The Love Potion" }, giver = { 9500 }, lvl = 54, req = 50, turnin = { 9500 }, items = { 11866, 11962, 270120, 270121 }, o = "juego" }
  t[4223] = { name = { es = "Los verdaderos maestros", en = "The True Masters" }, lvl = 54, req = 48, next = 4224, races = { 1, 3, 4, 7, 95 }, prevAny = { 4186 }, giver = { 344 }, turnin = { 9560 }, o = "juego" }
  t[4224] = { name = { es = "Los verdaderos maestros", en = "The True Masters" }, lvl = 54, req = 48, next = 4241, races = { 1, 3, 4, 7, 95 }, prevAny = { 4223 }, giver = { 9560 }, turnin = { 9560 }, o = "juego" }
  t[4241] = { name = { es = "El alguacil Windsor", en = "Marshal Windsor" }, giver = { 9560 }, lvl = 54, req = 48, next = 4242, races = { 1, 3, 4, 7, 95 }, prevAny = { 4224 }, turnin = { 9023 }, o = "juego" }
  t[4242] = { name = { es = "Esperanza perdida", en = "Abandoned Hope" }, lvl = 54, req = 48, next = 4264, races = { 1, 3, 4, 7, 95 }, prevAny = { 4241 }, giver = { 9023 }, turnin = { 9560 }, items = { 12018, 12021, 12041 }, best = 3, o = "juego" }
  t[4262] = { name = { es = "Gran maestro Pyron", en = "Overmaster Pyron" }, giver = { 9561 }, lvl = 52, req = 48, next = 4263, races = { 1, 3, 4, 7, 95 }, turnin = { 9561 }, o = "juego" }
  t[4263] = { name = { es = "¡Incendius!", en = "Incendius!" }, giver = { 9561 }, lvl = 56, req = 48, races = { 1, 3, 4, 7, 95 }, prevAny = { 4262 }, turnin = { 9561 }, items = { 12112, 12113, 12114, 12115 }, o = "juego" }
  t[4264] = { name = { es = "Una nota arrugada", en = "A Crumpled Up Note" }, lvl = 58, req = 50, next = 4282, races = { 1, 3, 4, 7, 95 }, prevAny = { 4242 }, giverItem = { 11446 }, turnin = { 9023 }, o = "juego" }
  t[4282] = { name = { es = "Una esperanza hecha trizas", en = "A Shred of Hope" }, lvl = 58, req = 50, next = 4322, races = { 1, 3, 4, 7, 95 }, prevAny = { 4264 }, giver = { 9023 }, turnin = { 9023 }, o = "juego" }
  t[4286] = { name = { es = "Buena mercancía", en = "The Good Stuff" }, giver = { 9177 }, lvl = 56, req = 50, races = { 1, 3, 4, 7, 95 }, turnin = { 9177 }, items = { 11883 }, o = "juego" }
  t[4301] = { name = { es = "El poderoso U'cha" }, o = "juego" }
  t[4322] = { name = { es = "La fuga de la prisión", en = "Jail Break!" }, giver = { 9023 }, lvl = 58, req = 50, next = 6402, races = { 1, 3, 4, 7, 95 }, prevAny = { 4282 }, turnin = { 9560 }, items = { 12061, 12062, 12065 }, o = "juego" }
  t[4324] = { name = { es = "Yuka Llavenrosca", en = "Yuka Screwspigot" }, lvl = 53, req = 48, next = 4136, giver = { 9706 }, turnin = { 9544 }, o = "questie" }
  t[4341] = { name = { es = "Kharan Martillazo", en = "Kharan Mighthammer" }, giver = { 2784 }, lvl = 59, req = 50, next = 4342, races = { 1, 3, 4, 7, 95 }, prevAny = { 3701 }, turnin = { 9021 }, o = "juego" }
  t[4342] = { name = { es = "La leyenda de Kharan", en = "Kharan's Tale" }, lvl = 59, req = 50, next = 4361, races = { 1, 3, 4, 7, 95 }, prevAny = { 4341 }, giver = { 9021 }, turnin = { 9021 }, o = "juego" }
  t[4361] = { name = { es = "Portador de malas noticias", en = "The Bearer of Bad News" }, lvl = 59, req = 50, next = 4362, races = { 1, 3, 4, 7, 95 }, prevAny = { 4342 }, giver = { 9021 }, turnin = { 2784 }, o = "juego" }
  t[4362] = { name = { es = "El destino del reino", en = "The Fate of the Kingdom" }, giver = { 2784 }, lvl = 59, req = 50, next = 4363, races = { 1, 3, 4, 7, 95 }, prevAny = { 4361 }, turnin = { 8929 }, o = "juego" }
  t[4363] = { name = { es = "La sorpresa de la princesa" }, o = "juego" }
  t[4451] = { name = { es = "La llave de la libertad" }, o = "juego" }
  t[4485] = { name = { es = "Libro de la nobleza", en = "The Tome of Nobility" }, lvl = 40, req = 40, next = 1661, classes = { "PALADIN" }, races = { 1, 3 }, excl = { 4486 }, giver = { 6179 }, turnin = { 6171 }, o = "juego" }
  t[4486] = { name = { es = "Libro de la nobleza", en = "The Tome of Nobility" }, lvl = 40, req = 40, next = 1661, classes = { "PALADIN" }, races = { 1, 3 }, excl = { 4485 }, giver = { 5149 }, turnin = { 6171 }, o = "juego" }
  t[4487] = { name = { es = "Invoca un malignoecus", en = "Summon Felsteed" }, lvl = 40, req = 40, next = 4490, classes = { "WARLOCK" }, races = { 1, 3, 4, 7, 95 }, excl = { 3631, 4488, 4489 }, giver = { 5172 }, turnin = { 6251 }, o = "juego" }
  t[4488] = { name = { es = "Invoca un malignoecus", en = "Summon Felsteed" }, lvl = 40, req = 40, next = 4490, classes = { "WARLOCK" }, races = { 1, 3, 4, 7, 95 }, excl = { 3631, 4487, 4489 }, giver = { 461 }, turnin = { 6251 }, o = "juego" }
  t[4489] = { name = { es = "Invoca un malignoecus", en = "Summon Felsteed" }, lvl = 40, req = 40, next = 4490, classes = { "WARLOCK" }, races = { 2, 5, 6, 8, 96 }, excl = { 3631, 4487, 4488 }, giver = { 4563 }, turnin = { 6251 }, o = "juego" }
  t[4490] = { name = { es = "Invoca un malignoecus", en = "Summon Felsteed" }, lvl = 40, req = 40, classes = { "WARLOCK" }, prevAny = { 3631, 4487, 4488, 4489 }, giver = { 6251 }, turnin = { 6251 }, o = "juego" }
  t[4495] = { name = { es = "Un buen amigo" }, giver = { 8583 }, o = "juego" }
  t[4681] = { name = { es = "Varado" }, lvl = 14, xp = 975, giver = { 10219 }, turnin = { 10219 }, choice = { 15398, 15399, 15400 }, o = "juego" }
  t[4701] = { name = { es = "Acaba con el origen de la amenaza", en = "Put Her Down" }, giver = { 9562 }, lvl = 59, req = 55, races = { 1, 3, 4, 7, 95 }, turnin = { 9562 }, items = { 15824, 15825, 15827 }, o = "juego" }
  t[4724] = { name = { es = "La maestra de la manada", en = "The Pack Mistress" }, giver = { 9081 }, lvl = 59, req = 55, races = { 2, 5, 6, 8, 96 }, turnin = { 9081 }, items = { 15824, 15825, 15827 }, o = "juego" }
  t[4726] = { name = { es = "Esencia de cría", en = "Broodling Essence" }, lvl = 52, req = 50, next = 4808, giver = { 10267 }, turnin = { 10267 }, o = "juego" }
  t[4729] = { name = { es = "Las mascotas exótica de Kibler", en = "Kibler's Exotic Pets" }, giver = { 10260 }, lvl = 59, req = 55, turnin = { 10260 }, items = { 12264 }, o = "juego" }
  t[4734] = { name = { es = "Un huevo congelado", en = "Egg Freezing" }, lvl = 60, req = 57, next = 4735, prevAny = { 4810 }, giver = { 10267 }, turnin = { 10267 }, items = { 12144 }, o = "juego" }
  t[4735] = { name = { es = "La colecta de huevos", en = "Egg Collection" }, giver = { 10267 }, lvl = 60, req = 57, next = 5522, prevAny = { 4734 }, turnin = { 10267 }, o = "juego" }
  t[4736] = { name = { es = "Buscando a Menara Nadiz", en = "In Search of Menara Voidrender" }, lvl = 31, req = 31, next = 1796, classes = { "WARLOCK" }, races = { 1, 3, 4, 7, 95 }, excl = { 4737, 4738, 4739 }, giver = { 5172 }, turnin = { 6266 }, o = "juego" }
  t[4737] = { name = { es = "Buscando a Menara Nadiz", en = "In Search of Menara Voidrender" }, lvl = 31, req = 31, next = 1796, classes = { "WARLOCK" }, races = { 2, 5, 6, 8, 96 }, excl = { 4736, 4738, 4739 }, giver = { 3326 }, turnin = { 6266 }, o = "juego" }
  t[4738] = { name = { es = "Buscando a Menara Nadiz", en = "In Search of Menara Voidrender" }, lvl = 31, req = 31, next = 1796, classes = { "WARLOCK" }, races = { 1, 3, 4, 7, 95 }, excl = { 4736, 4737, 4739 }, giver = { 461 }, turnin = { 6266 }, o = "juego" }
  t[4739] = { name = { es = "Buscando a Menara Nadiz", en = "In Search of Menara Voidrender" }, lvl = 31, req = 31, next = 1796, classes = { "WARLOCK" }, races = { 2, 5, 6, 8, 96 }, excl = { 4736, 4737, 4738 }, giver = { 4563 }, turnin = { 6266 }, o = "juego" }
  t[4740] = { name = { es = "SE BUSCA: ¡Viscoso!" }, o = "juego" }
  t[4742] = { name = { es = "El Sello de ascensión", en = "Seal of Ascension" }, lvl = 60, req = 57, next = 4743, giver = { 10299 }, turnin = { 10299 }, o = "juego" }
  t[4743] = { name = { es = "El Sello de ascensión" }, o = "juego" }
  t[4761] = { name = { es = "Thundris Tejevientos" }, lvl = 15, xp = 110, giver = { 3693 }, turnin = { 3649 }, o = "juego" }
  t[4762] = { name = { es = "El Río Fonroca" }, lvl = 15, xp = 800, giver = { 3649 }, o = "juego" }
  t[4764] = { name = { es = "El Broche de Equipasino", en = "Doomrigger's Clasp" }, giver = { 9565 }, lvl = 60, req = 57, next = 4765, races = { 1, 3, 4, 7, 95 }, turnin = { 9565 }, o = "juego" }
  t[4765] = { name = { es = "Entrega a Crestabuena" }, o = "juego" }
  t[4766] = { name = { es = "Mayara Alasol", en = "Mayara Brightwing" }, lvl = 60, req = 57, next = 4764, races = { 1, 3, 4, 7, 95 }, giver = { 2285 }, turnin = { 9565 }, o = "questie" }
  t[4768] = { name = { es = "La tablilla de Rocanegra", en = "The Darkstone Tablet" }, giver = { 9078 }, lvl = 60, req = 57, races = { 2, 5, 6, 8, 96 }, turnin = { 9078 }, items = { 15860, 15861 }, o = "juego" }
  t[4769] = { name = { es = "Vivian Latumba y la tablilla de Rocanegra", en = "Vivian Lagrave and the Darkstone Tablet" }, lvl = 60, req = 57, next = 4768, races = { 2, 5, 6, 8, 96 }, giver = { 5204 }, turnin = { 9078 }, o = "questie" }
  t[4771] = { giver = { 11035 }, name = { es = "Gambito del Alba", en = "Dawn's Gambit" }, lvl = 60, req = 57, prevAny = { 5531 }, turnin = { 11035 }, items = { 15853, 15854 }, o = "questie" }
  t[4781] = { name = { es = "Los componentes para la toga de sangre dorada encantada", en = "Components for the Enchanted Gold Bloodrobe" }, lvl = 34, req = 31, next = 4782, classes = { "WARLOCK" }, prevAny = { 1796 }, giver = { 6266 }, turnin = { 2670 }, o = "juego" }
  t[4782] = { name = { es = "Los componentes para la toga de sangre dorada encantada", en = "Components for the Enchanted Gold Bloodrobe" }, lvl = 34, req = 31, next = 4783, classes = { "WARLOCK" }, prevAny = { 4781 }, giver = { 2670 }, turnin = { 6266 }, o = "juego" }
  t[4783] = { name = { es = "Los componentes para la toga de sangre dorada encantada", en = "Components for the Enchanted Gold Bloodrobe" }, lvl = 37, req = 31, next = 4784, classes = { "WARLOCK" }, prevAny = { 4782 }, giver = { 6266 }, turnin = { 6266 }, o = "juego" }
  t[4784] = { name = { es = "Los componentes para la toga de sangre dorada encantada", en = "Components for the Enchanted Gold Bloodrobe" }, lvl = 37, req = 31, next = 4786, classes = { "WARLOCK" }, prevAny = { 4783 }, giver = { 6266 }, turnin = { 6266 }, o = "juego" }
  t[4785] = { name = { es = "Hilo fino de oro", en = "Fine Gold Thread" }, lvl = 37, req = 31, classes = { "WARLOCK" }, prevAny = { 4783 }, giver = { 2670 }, turnin = { 2670 }, items = { 12293 }, o = "juego" }
  t[4786] = { name = { es = "Toga terminada", en = "The Completed Robe" }, lvl = 38, req = 31, classes = { "WARLOCK" }, prevAny = { 4784 }, giver = { 6266 }, turnin = { 6266 }, items = { 6900 }, best = 3, o = "juego" }
  t[4787] = { name = { es = "El huevo antiguo", en = "The Ancient Egg" }, lvl = 50, req = 40, next = 3528, prevAny = { 3527 }, giver = { 8579 }, turnin = { 8579 }, o = "juego" }
  t[4788] = { name = { es = "Las últimas tablillas", en = "The Final Tablets" }, giver = { 10460 }, lvl = 58, req = 40, next = 8181, prevAny = { 5065 }, turnin = { 10460 }, o = "juego" }
  t[4808] = { name = { es = "Felnok Acerovera", en = "Felnok Steelspring" }, lvl = 54, req = 50, next = 4809, prevAny = { 4726 }, giver = { 10267 }, turnin = { 10468 }, o = "juego" }
  t[4809] = { name = { es = "Cuernos de quimera venfresco", en = "Chillwind Horns" }, lvl = 54, req = 50, next = 4810, prevAny = { 4808 }, giver = { 10468 }, turnin = { 10468 }, o = "juego" }
  t[4810] = { name = { es = "Vuelve con Tinkee", en = "Return to Tinkee" }, lvl = 54, req = 50, next = 4907, prevAny = { 4809 }, giver = { 10468 }, turnin = { 10267 }, items = { 15862, 15863 }, o = "juego" }
  t[4811] = { name = { es = "El cristal rojo" }, lvl = 14, xp = 490, giver = { 2930 }, turnin = { 2930 }, o = "juego" }
  t[4812] = { name = { es = "Agua en cascada" }, lvl = 14, xp = 490, giver = { 2930 }, o = "juego" }
  t[4813] = { name = { es = "Los fragmentos del interior" }, o = "juego" }
  t[4862] = { name = { es = "Bestia amaestrada", en = "En-Ay-Es-Tee-Why" }, giver = { 10260 }, lvl = 59, req = 55, turnin = { 10260 }, items = { 12529 }, o = "juego" }
  t[4866] = { name = { es = "La leche de la madre", en = "Mother's Milk" }, giver = { 9563 }, lvl = 60, req = 55, turnin = { 9563 }, items = { 15873 }, o = "juego" }
  t[4867] = { name = { es = "Urok Doomhowl", en = "Urok Doomhowl" }, giver = { 10799 }, lvl = 60, req = 55, turnin = { 10799 }, items = { 15867 }, o = "juego" }
  t[4903] = { name = { es = "La orden del Señor de la Guerra", en = "Warlord's Command" }, giver = { 9077 }, lvl = 60, req = 55, next = 4941, races = { 2, 5, 6, 8, 96 }, turnin = { 9077 }, items = { 13958, 13959, 13961, 13962, 13963 }, o = "juego" }
  t[4907] = { name = { es = "Tinkee Vaporino", en = "Tinkee Steamboil" }, lvl = 60, req = 57, next = 4734, prevAny = { 4810 }, giver = { 10468 }, turnin = { 10267 }, o = "questie" }
  t[4941] = { name = { es = "La sabiduría de Eitrigg", en = "Eitrigg's Wisdom" }, lvl = 60, req = 55, next = 4974, races = { 2, 5, 6, 8, 96 }, prevAny = { 4903 }, giver = { 9077 }, turnin = { 4949 }, o = "juego" }
  t[4961] = { name = { es = "La purificación del orbe de Orahil", en = "Cleansing of the Orb of Orahil" }, lvl = 40, req = 35, next = 4976, classes = { "WARLOCK" }, prev = { 1799, 4962 }, giver = { 6546 }, turnin = { 6546 }, items = { 12642 }, o = "juego" }
  t[4962] = { name = { es = "Fragmento de can manáfago", en = "Shard of a Felhound" }, lvl = 40, req = 35, classes = { "WARLOCK" }, excl = { 4963 }, giver = { 6254 }, turnin = { 6266 }, o = "juego" }
  t[4963] = { name = { es = "Fragmento de infernal", en = "Shard of an Infernal" }, lvl = 40, req = 35, classes = { "WARLOCK" }, excl = { 4962 }, giver = { 6252 }, turnin = { 6266 }, o = "juego" }
  t[4964] = { name = { es = "El orbe completo de Dar'Orahil", en = "The Completed Orb of Dar'Orahil" }, lvl = 40, req = 35, classes = { "WARLOCK" }, prev = { 4976 }, excl = { 4963 }, giver = { 6266 }, turnin = { 6266 }, items = { 15106, 15108 }, best = 3, o = "juego" }
  t[4965] = { name = { es = "El conocimiento del orbe de Orahil", en = "Knowledge of the Orb of Orahil" }, lvl = 35, req = 35, next = 1799, classes = { "WARLOCK" }, races = { 1, 3, 4, 7, 95 }, excl = { 4967, 4968, 4969 }, giver = { 5172 }, turnin = { 6266 }, o = "juego" }
  t[4967] = { name = { es = "El conocimiento del orbe de Orahil", en = "Knowledge of the Orb of Orahil" }, lvl = 35, req = 35, next = 1799, classes = { "WARLOCK" }, races = { 2, 5, 6, 8, 96 }, excl = { 4965, 4968, 4969 }, giver = { 3326 }, turnin = { 6266 }, o = "juego" }
  t[4968] = { name = { es = "El conocimiento del orbe de Orahil", en = "Knowledge of the Orb of Orahil" }, lvl = 35, req = 35, next = 1799, classes = { "WARLOCK" }, races = { 1, 3, 4, 7, 95 }, excl = { 4965, 4967, 4969 }, giver = { 461 }, turnin = { 6266 }, o = "juego" }
  t[4969] = { name = { es = "El conocimiento del Orbe de Orahil", en = "Knowledge of the Orb of Orahil" }, lvl = 35, req = 35, next = 1799, classes = { "WARLOCK" }, races = { 2, 5, 6, 8, 96 }, excl = { 4965, 4967, 4968 }, giver = { 4563 }, turnin = { 6266 }, o = "juego" }
  t[4974] = { name = { es = "¡Por la Horda!", en = "For The Horde!" }, giver = { 4949 }, lvl = 60, req = 55, next = 6566, races = { 2, 5, 6, 8, 96 }, prevAny = { 4941 }, turnin = { 4949 }, items = { 13965, 13966, 13968 }, o = "juego" }
  t[4975] = { name = { es = "El orbe completo de Noh'Orahil", en = "The Completed Orb of Noh'Orahil" }, lvl = 40, req = 35, classes = { "WARLOCK" }, prev = { 4976 }, excl = { 4962 }, giver = { 6266 }, turnin = { 6266 }, items = { 15105, 15107 }, best = 3, o = "juego" }
  t[4976] = { name = { es = "Devolver el orbe purificado", en = "Returning the Cleansed Orb" }, lvl = 40, req = 35, classes = { "WARLOCK" }, prevAny = { 4961 }, giver = { 6546 }, turnin = { 6266 }, o = "questie" }
  t[4981] = { name = { es = "La espía Bijou", en = "Operative Bijou" }, giver = { 9080 }, lvl = 59, req = 55, next = 4982, races = { 2, 5, 6, 8, 96 }, turnin = { 10257 }, o = "juego" }
  t[4982] = { name = { es = "Las pertenencias de Bijou" }, o = "juego" }
  t[4983] = { name = { es = "El informe de reconocimiento de Bijou" }, o = "juego" }
  t[5001] = { name = { es = "Las pertenencias de Bijou", en = "Bijou's Belongings" }, giver = { 10257 }, lvl = 59, req = 55, next = 5002, races = { 1, 3, 4, 7, 95 }, turnin = { 10257 }, o = "juego" }
  t[5002] = { name = { es = "Un mensaje para Maxwell" }, o = "juego" }
  t[5047] = { name = { es = "¡Pip Perspicaz, a su servicio!", en = "Pip Quickwit, At Your Service!" }, giver = { 10776 }, lvl = 60, req = 55, turnin = { 10637 }, o = "juego" }
  t[5061] = { name = { es = "Forma acuática", en = "Aquatic Form" }, lvl = 16, req = 16, classes = { "DRUID" }, races = { 4 }, prevAny = { 272 }, giver = { 11802 }, turnin = { 4217 }, items = { 16608, 263411 }, o = "juego" }
  t[5065] = { name = { es = "Las tablillas perdidas de Mosh'aru", en = "The Lost Tablets of Mosh'aru" }, lvl = 58, req = 40, next = 4788, prevAny = { 3528 }, giver = { 10460 }, turnin = { 10460 }, o = "juego" }
  t[5081] = { name = { es = "La misión de Maxwell" }, o = "juego" }
  t[5089] = { name = { es = "Orden del general Drakkisath", en = "General Drakkisath's Command" }, giver = { 9568 }, lvl = 60, req = 55, next = 5102, races = { 1, 3, 4, 7, 95 }, turnin = { 9560 }, o = "juego" }
  t[5092] = { name = { es = "Despejando el camino" }, o = "juego" }
  t[5096] = { name = { es = "Desvío Escarlata" }, o = "juego" }
  t[5097] = { name = { es = "Todas las torres" }, o = "juego" }
  t[5098] = { name = { es = "Todas las torres" }, o = "juego" }
  t[5102] = { name = { es = "Muerte al general Drakkisath", en = "General Drakkisath's Demise" }, giver = { 9560 }, lvl = 60, req = 55, races = { 1, 3, 4, 7, 95 }, prevAny = { 5089 }, turnin = { 9560 }, items = { 13965, 13966, 13968 }, o = "juego" }
  t[5103] = { name = { es = "Muerte abrasadora" }, o = "juego" }
  t[5122] = { name = { es = "El medallón de Fe", en = "The Medallion of Faith" }, giver = { 10917 }, lvl = 60, req = 55, next = 5125, turnin = { 10917 }, o = "juego" }
  t[5125] = { name = { es = "La estimación de Aurius", en = "Aurius' Reckoning" }, giver = { 10917 }, lvl = 60, req = 55, prevAny = { 5122 }, turnin = { 10917 }, items = { 17044, 17045 }, o = "juego" }
  t[5126] = { name = { es = "La historia de Lorax", en = "Lorax's Tale" }, lvl = 60, req = 55, next = 5127, classes = { "PALADIN", "SHAMAN", "WARRIOR" }, skill = { id = 164, min = 270 }, giver = { 10918 }, turnin = { 10918 }, o = "juego" }
  t[5127] = { giver = { 10918 }, name = { es = "La forja demoníaca", en = "The Demon Forge" }, lvl = 60, req = 55, prevAny = { 5126 }, skill = { id = 164, min = 270 }, turnin = { 10918 }, items = { 9224, 12696, 12849 }, best = 3, o = "questie" }
  t[5160] = { name = { es = "El Protectorado de la matrona", en = "The Matron Protectorate" }, giver = { 10740 }, lvl = 60, req = 57, next = 5161, turnin = { 10929 }, o = "juego" }
  t[5212] = { name = { es = "La carne no miente", en = "The Flesh Does Not Lie" }, giver = { 11035 }, lvl = 60, req = 55, next = 5213, turnin = { 11035 }, o = "juego" }
  t[5213] = { name = { es = "El agente activo", en = "The Active Agent" }, giver = { 11035 }, lvl = 60, req = 55, prevAny = { 5212 }, turnin = { 11035 }, items = { 13209, 19812 }, o = "juego" }
  t[5214] = { name = { es = "El gran Ezra Grimm", en = "The Great Ezra Grimm" }, giver = { 11033 }, lvl = 60, req = 55, turnin = { 11033 }, items = { 13171 }, o = "juego" }
  t[5243] = { name = { es = "Las casas de lo sagrado", en = "Houses of the Holy" }, giver = { 11036 }, lvl = 60, req = 55, turnin = { 11036 }, items = { 3928, 6149, 13216, 13217 }, o = "juego" }
  t[5251] = { name = { es = "El archivista", en = "The Archivist" }, giver = { 11039 }, lvl = 60, req = 55, next = 5262, turnin = { 11039 }, o = "juego" }
  t[5261] = { name = { es = "Eagan Desollapieles" }, lvl = 2, xp = 85, giver = { 823 }, turnin = { 196 }, o = "juego" }
  t[5262] = { name = { es = "La verdad cae del cielo", en = "The Truth Comes Crashing Down" }, giver = { 10813 }, lvl = 60, req = 55, next = 5263, prevAny = { 5251 }, turnin = { 11039 }, o = "juego" }
  t[5263] = { name = { es = "Por encima y más allá", en = "Above and Beyond" }, giver = { 11039 }, lvl = 60, req = 55, next = 5264, prevAny = { 5262 }, turnin = { 11039 }, o = "juego" }
  t[5281] = { name = { es = "Espíritus inquietos", en = "The Restless Souls" }, lvl = 60, req = 55, next = 5282, giver = { 11038 }, turnin = { 11140 }, o = "juego" }
  t[5282] = { name = { es = "Espíritus inquietos", en = "The Restless Souls" }, giver = { 11140 }, lvl = 60, req = 55, prevAny = { 5281 }, turnin = { 11140 }, items = { 13315 }, o = "juego" }
  t[5283] = { name = { es = "El arte del forjador de armaduras" }, o = "juego" }
  t[5301] = { name = { es = "El arte del forjador de armaduras" }, o = "juego" }
  t[5341] = { name = { es = "La fortuna de la familia Barov", en = "Barov Family Fortune" }, giver = { 11022 }, lvl = 60, req = 52, next = 5342, races = { 2, 5, 6, 8, 96 }, turnin = { 11022 }, o = "juego" }
  t[5343] = { name = { es = "La fortuna de la familia Barov", en = "Barov Family Fortune" }, giver = { 11023 }, lvl = 60, req = 52, next = 5344, races = { 1, 3, 4, 7, 95 }, turnin = { 11023 }, o = "juego" }
  t[5382] = { name = { es = "Doctor Theolen Krastinov, el Carnicero", en = "Doctor Theolen Krastinov, the Butcher" }, giver = { 11216 }, lvl = 60, req = 55, next = 5515, turnin = { 11216 }, o = "juego" }
  t[5384] = { name = { es = "Kirtonos el Heraldo", en = "Kirtonos the Herald" }, giver = { 11216 }, lvl = 60, req = 55, next = 5461, prevAny = { 5515 }, turnin = { 11216 }, items = { 13544, 15805, 15806 }, o = "juego" }
  t[5461] = { name = { es = "El humano, Ras Levescarcha", en = "The Human, Ras Frostwhisper" }, lvl = 60, req = 57, next = 5462, prevAny = { 5384 }, giver = { 11286 }, turnin = { 11286 }, o = "juego" }
  t[5462] = { name = { es = "El moribundo, Ras Levescarcha", en = "The Dying, Ras Frostwhisper" }, lvl = 60, req = 57, next = 5463, prevAny = { 5461 }, giver = { 11286 }, turnin = { 11036 }, o = "juego" }
  t[5463] = { name = { es = "El Obsequio de Menethil", en = "Menethil's Gift" }, giver = { 11036 }, lvl = 60, req = 57, next = 5464, prevAny = { 5462 }, turninObj = { 176631 }, o = "juego" }
  t[5464] = { name = { es = "El Obsequio de Menethil", en = "Menethil's Gift" }, lvl = 60, req = 57, next = 5465, prevAny = { 5463 }, giverObj = { 176631 }, turnin = { 11036 }, o = "juego" }
  t[5465] = { name = { es = "Memorias del Vínculo del Alma", en = "Soulbound Keepsake" }, lvl = 60, req = 57, next = 5466, prevAny = { 5464 }, giver = { 11036 }, turnin = { 11286 }, o = "juego" }
  t[5466] = { name = { es = "El Lich, Ras Levescarcha", en = "The Lich, Ras Frostwhisper" }, giver = { 11286 }, lvl = 60, req = 57, prevAny = { 5465 }, turnin = { 11286 }, items = { 13982, 13984, 13986, 14002 }, o = "juego" }
  t[5505] = { name = { es = "La llave de Scholomance" }, o = "juego" }
  t[5511] = { name = { es = "La llave de Scholomance" }, o = "juego" }
  t[5514] = { name = { es = "Molde rima con... ¿oro?" }, o = "juego" }
  t[5515] = { name = { es = "Bolsa de los horrores de Krastinov", en = "Krastinov's Bag of Horrors" }, giver = { 11216 }, lvl = 60, req = 55, next = 5384, prevAny = { 5382 }, turnin = { 11216 }, o = "juego" }
  t[5518] = { name = { es = "El traje de orgo Gordok", en = "The Gordok Ogre Suit" }, giver = { 14338 }, lvl = 60, req = 56, next = 5519, turnin = { 14338 }, items = { 18258 }, o = "juego" }
  t[5522] = { name = { es = "Leonid Barthalomew", en = "Leonid Barthalomew" }, lvl = 60, req = 57, next = 5531, prevAny = { 4735 }, giver = { 10267 }, turnin = { 11036 }, o = "questie" }
  t[5525] = { name = { es = "¡Libera a Knot!", en = "Free Knot!" }, giver = { 14338 }, lvl = 60, req = 57, next = 7429, turnin = { 14338 }, o = "juego" }
  t[5526] = { giver = { 11801 }, name = { es = "Fragmentos de gangrevid", en = "Shards of the Felvine" }, lvl = 60, req = 56, prevAny = { 5527 }, turnin = { 11801 }, items = { 18535, 18536 }, o = "questie" }
  t[5527] = { name = { es = "Un relicario de pureza", en = "A Reliquary of Purity" }, lvl = 60, req = 56, next = 5526, giver = { 11801 }, turnin = { 11801 }, o = "questie" }
  t[5528] = { name = { es = "La cata de los Gordok", en = "The Gordok Taste Test" }, giver = { 14322 }, lvl = 60, req = 57, turnin = { 14322 }, items = { 18269, 18284 }, o = "juego" }
  t[5529] = { name = { es = "Crías infestadas", en = "Plagued Hatchlings" }, giver = { 11035 }, lvl = 58, req = 55, next = 5582, turnin = { 11035 }, o = "juego" }
  t[5531] = { name = { es = "Betina Bigglezink", en = "Betina Bigglezink" }, lvl = 60, req = 57, next = 4771, prevAny = { 5522 }, giver = { 11036 }, turnin = { 11035 }, o = "juego" }
  t[5533] = { name = { es = "Scholomance" }, o = "juego" }
  t[5537] = { name = { es = "Fragmentos esqueléticos" }, o = "juego" }
  t[5538] = { name = { es = "Molde rima con... ¿oro?" }, o = "juego" }
  t[5542] = { name = { es = "Perros demoníacos", en = "Demon Dogs" }, lvl = 56, req = 52, giver = { 1855, 12126 }, turnin = { 1855 }, o = "juego" }
  t[5543] = { name = { es = "Cielos sangrientos", en = "Blood Tinged Skies" }, lvl = 56, req = 52, giver = { 1855, 12126 }, turnin = { 1855 }, o = "juego" }
  t[5544] = { name = { es = "Gusanos carroñeros", en = "Carrion Grubbage" }, lvl = 56, req = 52, giver = { 1855, 12126 }, turnin = { 1855 }, o = "juego" }
  t[5545] = { name = { es = "El cumplimiento del plazo" }, lvl = 9, xp = 775, giver = { 10616 }, turnin = { 10616 }, o = "juego" }
  t[5582] = { giver = { 10678 }, name = { es = "Escama sana de dragón", en = "Healthy Dragon Scale" }, lvl = 58, req = 55, prevAny = { 5529 }, turnin = { 11035 }, o = "questie" }
  t[5621] = { name = { es = "Prendas de la luna" }, o = "juego" }
  t[5622] = { name = { es = "Los caminos de Elune" }, o = "juego" }
end bloque() end
do local function bloque()
  t[5623] = { name = { es = "Al servicio de la Luz" }, o = "juego" }
  t[5624] = { name = { es = "Las prendas de la Luz" }, o = "juego" }
  t[5625] = { name = { es = "Las prendas de la Luz" }, o = "juego" }
  t[5626] = { name = { es = "Al servicio de la Luz" }, o = "juego" }
  t[5627] = { name = { es = "Estrellas de Elune", en = "Stars of Elune" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 4 }, prevAny = { 5628, 5629, 5630, 5631, 5632, 5633 }, excl = { 5628, 5629, 5630, 5631, 5632, 5633 }, giver = { 11401 }, turnin = { 11401 }, o = "juego" }
  t[5628] = { name = { es = "La vuelta a casa", en = "Returning Home" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 4 }, excl = { 5627, 5629, 5630, 5631, 5632, 5633 }, giver = { 377 }, turnin = { 11401 }, o = "juego" }
  t[5629] = { name = { es = "La vuelta a casa", en = "Returning Home" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 4 }, excl = { 5627, 5628, 5630, 5631, 5632, 5633 }, giver = { 3600 }, turnin = { 11401 }, o = "juego" }
  t[5630] = { name = { es = "La vuelta a casa", en = "Returning Home" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 4 }, excl = { 5627, 5628, 5629, 5631, 5632, 5633 }, giver = { 1226 }, turnin = { 11401 }, o = "juego" }
  t[5631] = { name = { es = "La vuelta a casa", en = "Returning Home" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 4 }, excl = { 5627, 5628, 5629, 5630, 5632, 5633 }, giver = { 376 }, turnin = { 11401 }, o = "juego" }
  t[5632] = { name = { es = "La vuelta a casa", en = "Returning Home" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 4 }, excl = { 5627, 5628, 5629, 5630, 5631, 5633 }, giver = { 11397 }, turnin = { 11401 }, o = "juego" }
  t[5633] = { name = { es = "La vuelta a casa", en = "Returning Home" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 4 }, excl = { 5627, 5628, 5629, 5630, 5631, 5632 }, giver = { 11406 }, turnin = { 11401 }, o = "juego" }
  t[5634] = { name = { es = "Oración desesperada", en = "Desperate Prayer" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 3 }, excl = { 5635, 5636, 5637, 5638, 5639, 5640 }, giver = { 376 }, turnin = { 376 }, o = "juego" }
  t[5635] = { name = { es = "Oración desesperada", en = "Desperate Prayer" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 3 }, excl = { 5634, 5636, 5637, 5638, 5639, 5640 }, giver = { 377 }, turnin = { 376 }, o = "juego" }
  t[5636] = { name = { es = "Oración desesperada", en = "Desperate Prayer" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 3 }, excl = { 5634, 5635, 5637, 5638, 5639, 5640 }, giver = { 3600 }, turnin = { 376 }, o = "juego" }
  t[5637] = { name = { es = "Oración desesperada", en = "Desperate Prayer" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 3 }, excl = { 5634, 5635, 5636, 5638, 5639, 5640 }, giver = { 1226 }, turnin = { 376 }, o = "juego" }
  t[5638] = { name = { es = "Oración desesperada", en = "Desperate Prayer" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 3 }, excl = { 5634, 5635, 5636, 5637, 5639, 5640 }, giver = { 11397 }, turnin = { 376 }, o = "juego" }
  t[5639] = { name = { es = "Oración desesperada", en = "Desperate Prayer" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 3 }, excl = { 5634, 5635, 5636, 5637, 5638, 5640 }, giver = { 11406 }, turnin = { 376 }, o = "juego" }
  t[5640] = { name = { es = "Oración desesperada", en = "Desperate Prayer" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 3 }, excl = { 5634, 5635, 5636, 5637, 5638, 5639 }, giver = { 11401 }, turnin = { 376 }, o = "juego" }
  t[5641] = { name = { es = "Castigar", en = "A Lack of Fear" }, lvl = 20, req = 20, classes = { "PRIEST" }, races = { 3 }, excl = { 5645, 5647 }, giver = { 11406 }, turnin = { 11406 }, o = "juego" }
  t[5642] = { name = { es = "Guardia de las Sombras", en = "Shadowguard" }, lvl = 20, req = 20, classes = { "PRIEST" }, races = { 8 }, excl = { 5643, 5680 }, giver = { 3044 }, turnin = { 6018 }, o = "juego" }
  t[5643] = { name = { es = "Guardia de las Sombras", en = "Shadowguard" }, lvl = 20, req = 20, classes = { "PRIEST" }, races = { 8 }, excl = { 5642, 5680 }, giver = { 4606 }, turnin = { 6018 }, o = "juego" }
  t[5644] = { name = { es = "Sacrificio oscuro", en = "Dark Sacrifice" }, lvl = 20, req = 20, classes = { "PRIEST" }, races = { 5 }, excl = { 5646, 5679 }, giver = { 3044 }, turnin = { 4606 }, o = "juego" }
  t[5645] = { name = { es = "Castigar", en = "A Lack of Fear" }, lvl = 20, req = 20, classes = { "PRIEST" }, races = { 3 }, excl = { 5641, 5647 }, giver = { 376 }, turnin = { 11406 }, o = "juego" }
  t[5646] = { name = { es = "Sacrificio oscuro", en = "Dark Sacrifice" }, lvl = 20, req = 20, classes = { "PRIEST" }, races = { 5 }, excl = { 5644, 5679 }, giver = { 6018 }, turnin = { 4606 }, o = "juego" }
  t[5647] = { name = { es = "Castigar", en = "A Lack of Fear" }, lvl = 20, req = 20, classes = { "PRIEST" }, races = { 3 }, excl = { 5641, 5645 }, giver = { 11401 }, turnin = { 11406 }, o = "juego" }
  t[5648] = { name = { es = "Prendas de espiritualidad" }, o = "juego" }
  t[5649] = { name = { es = "Al servicio de la espiritualidad" }, o = "juego" }
  t[5650] = { name = { es = "Las prendas de la Oscuridad" }, o = "juego" }
  t[5651] = { name = { es = "Al servicio de la Oscuridad" }, o = "juego" }
  t[5652] = { name = { es = "Maleficio de Debilidad", en = "Hex of Weakness" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 8 }, excl = { 5654, 5655, 5656, 5657 }, giver = { 6018 }, turnin = { 6018 }, o = "juego" }
  t[5654] = { name = { es = "Maleficio de Debilidad", en = "Hex of Weakness" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 8 }, excl = { 5652, 5655, 5656, 5657 }, giver = { 3706 }, turnin = { 6018 }, o = "juego" }
  t[5655] = { name = { es = "Maleficio de Debilidad", en = "Hex of Weakness" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 8 }, excl = { 5652, 5654, 5656, 5657 }, giver = { 11407 }, turnin = { 6018 }, o = "juego" }
  t[5656] = { name = { es = "Maleficio de Debilidad", en = "Hex of Weakness" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 8 }, excl = { 5652, 5654, 5655, 5657 }, giver = { 3044 }, turnin = { 6018 }, o = "juego" }
  t[5657] = { name = { es = "Maleficio de Debilidad", en = "Hex of Weakness" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 8 }, excl = { 5652, 5654, 5655, 5656 }, giver = { 4606 }, turnin = { 6018 }, o = "juego" }
  t[5658] = { name = { es = "Toque de debilidad", en = "Touch of Weakness" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 5 }, excl = { 5660, 5661, 5662, 5663 }, giver = { 4606 }, turnin = { 4606 }, o = "juego" }
  t[5660] = { name = { es = "Toque de debilidad", en = "Touch of Weakness" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 5 }, excl = { 5658, 5661, 5662, 5663 }, giver = { 3706 }, turnin = { 4606 }, o = "juego" }
  t[5661] = { name = { es = "Toque de debilidad", en = "Touch of Weakness" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 5 }, excl = { 5658, 5660, 5662, 5663 }, giver = { 11407 }, turnin = { 4606 }, o = "juego" }
  t[5662] = { name = { es = "Toque de debilidad", en = "Touch of Weakness" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 5 }, excl = { 5658, 5660, 5661, 5663 }, giver = { 6018 }, turnin = { 4606 }, o = "juego" }
  t[5663] = { name = { es = "Toque de debilidad", en = "Touch of Weakness" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 5 }, excl = { 5658, 5660, 5661, 5662 }, giver = { 3044 }, turnin = { 4606 }, o = "juego" }
  t[5669] = { lvl = 15, name = { en = "<NYI> A Blessing of Light" }, req = 15, classes = { "PRIEST" }, races = { 1, 3 }, o = "juego" }
  t[5670] = { lvl = 15, name = { en = "<NYI> A Blessing of Light" }, req = 15, classes = { "PRIEST" }, races = { 1, 3 }, o = "juego" }
  t[5671] = { lvl = 15, name = { en = "<NYI> A Blessing of Light" }, req = 15, classes = { "PRIEST" }, races = { 1, 3 }, o = "juego" }
  t[5672] = { name = { es = "Gracia de Elune", en = "Elune's Grace" }, lvl = 20, req = 20, classes = { "PRIEST" }, races = { 4 }, excl = { 5673, 5674, 5675 }, giver = { 11401 }, turnin = { 11401 }, o = "juego" }
  t[5673] = { name = { es = "Gracia de Elune", en = "Elune's Grace" }, lvl = 20, req = 20, classes = { "PRIEST" }, races = { 4 }, excl = { 5672, 5674, 5675 }, giver = { 376 }, turnin = { 11401 }, o = "juego" }
  t[5674] = { name = { es = "Gracia de Elune", en = "Elune's Grace" }, lvl = 20, req = 20, classes = { "PRIEST" }, races = { 4 }, excl = { 5672, 5673, 5675 }, giver = { 11397 }, turnin = { 11401 }, o = "juego" }
  t[5675] = { name = { es = "Gracia de Elune", en = "Elune's Grace" }, lvl = 20, req = 20, classes = { "PRIEST" }, races = { 4 }, excl = { 5672, 5673, 5674 }, giver = { 11406 }, turnin = { 11401 }, o = "juego" }
  t[5676] = { name = { es = "La reacción Arcana", en = "Arcane Feedback" }, lvl = 20, req = 20, classes = { "PRIEST" }, races = { 1 }, excl = { 5677, 5678 }, giver = { 376 }, turnin = { 376 }, o = "juego" }
  t[5677] = { name = { es = "La reacción Arcana", en = "Arcane Feedback" }, lvl = 20, req = 20, classes = { "PRIEST" }, races = { 1 }, excl = { 5676, 5678 }, giver = { 11406 }, turnin = { 376 }, o = "juego" }
  t[5678] = { name = { es = "La reacción Arcana", en = "Arcane Feedback" }, lvl = 20, req = 20, classes = { "PRIEST" }, races = { 1 }, excl = { 5676, 5677 }, giver = { 11401 }, turnin = { 376 }, o = "juego" }
  t[5679] = { name = { es = "Sacrificio oscuro", en = "Dark Sacrifice" }, lvl = 20, req = 20, classes = { "PRIEST" }, races = { 5 }, excl = { 5644, 5646 }, giver = { 4606 }, turnin = { 4606 }, o = "juego" }
  t[5680] = { name = { es = "Guardia de las Sombras", en = "Shadowguard" }, lvl = 20, req = 20, classes = { "PRIEST" }, races = { 8 }, excl = { 5642, 5643 }, giver = { 6018 }, turnin = { 6018 }, o = "juego" }
  t[5686] = { lvl = 25, name = { en = "<NYI> The Light Protects You" }, req = 25, classes = { "PRIEST" }, races = { 1, 3 }, o = "juego" }
  t[5687] = { lvl = 25, name = { en = "<NYI> The Light Protects You" }, req = 25, classes = { "PRIEST" }, races = { 1, 3 }, o = "juego" }
  t[5691] = { name = { en = "<NYI> <TXT> In the Dark it was Created" }, lvl = 15, req = 15, classes = { "PRIEST" }, races = { 5 }, o = "questie" }
  t[5692] = { name = { en = "<NYI> In the Dark It was Created" }, lvl = 15, req = 15, classes = { "PRIEST" }, races = { 5 }, o = "questie" }
  t[5693] = { name = { en = "<NYI> In the Dark It was Created" }, lvl = 15, req = 15, classes = { "PRIEST" }, races = { 5 }, o = "questie" }
  t[5704] = { name = { en = "<NYI> <TXT> Undead Priest Robe" }, lvl = 25, req = 25, classes = { "PRIEST" }, races = { 5 }, o = "questie" }
  t[5705] = { name = { en = "<NYI> No Longer a Shadow" }, lvl = 25, req = 25, classes = { "PRIEST" }, races = { 5 }, o = "questie" }
  t[5706] = { name = { en = "<NYI> No Longer a Shadow" }, lvl = 25, req = 25, classes = { "PRIEST" }, races = { 5 }, o = "questie" }
  t[5707] = { name = { en = "<NYI> <TXT> Flirting With Darkness" }, lvl = 35, req = 35, classes = { "PRIEST" }, races = { 5 }, o = "questie" }
  t[5708] = { name = { en = "<NYI> Flirting With Darkness" }, lvl = 35, req = 35, classes = { "PRIEST" }, races = { 5 }, o = "questie" }
  t[5709] = { name = { en = "<NYI> Flirting With Darkness" }, lvl = 35, req = 35, classes = { "PRIEST" }, races = { 5 }, o = "questie" }
  t[5722] = { name = { es = "Buscando la cartera perdida", en = "Searching for the Lost Satchel" }, giver = { 11833 }, lvl = 16, req = 9, next = 5724, races = { 2, 5, 6, 8, 96 }, turnin = { 11834 }, o = "juego" }
  t[5723] = { name = { es = "Midiendo fuerzas con el enemigo", en = "Testing an Enemy's Strength" }, giver = { 11833 }, lvl = 15, req = 9, races = { 2, 5, 6, 8, 96 }, turnin = { 11833 }, o = "juego" }
  t[5724] = { name = { es = "La vuelta de la cartera perdida" }, o = "juego" }
  t[5725] = { name = { es = "Poder destructivo", en = "The Power to Destroy..." }, giver = { 2425 }, lvl = 16, req = 9, races = { 2, 5, 6, 8, 96 }, turnin = { 2425 }, items = { 15449, 15450, 15451 }, o = "juego" }
  t[5726] = { name = { es = "Enemigos ocultos", en = "Hidden Enemies" }, lvl = 12, req = 9, next = 5727, races = { 2, 5, 6, 8, 96 }, giver = { 4949 }, turnin = { 4949 }, o = "juego" }
  t[5727] = { name = { es = "Enemigos ocultos", en = "Hidden Enemies" }, lvl = 12, req = 9, next = 5728, races = { 2, 5, 6, 8, 96 }, prevAny = { 5726 }, giver = { 4949 }, turnin = { 4949 }, o = "juego" }
  t[5728] = { name = { es = "Enemigos ocultos", en = "Hidden Enemies" }, giver = { 4949 }, lvl = 16, req = 9, next = 5729, races = { 2, 5, 6, 8, 96 }, prevAny = { 5727 }, turnin = { 4949 }, o = "juego" }
  t[5729] = { name = { es = "Enemigos ocultos" }, o = "juego" }
  t[5730] = { name = { es = "Enemigos ocultos" }, o = "juego" }
  t[5742] = { name = { es = "Redención", en = "Redemption" }, lvl = 56, req = 52, next = 5781, prev = { 5542, 5543, 5544 }, giver = { 1855 }, turnin = { 1855 }, o = "juego" }
  t[5761] = { name = { es = "Matar a la bestia", en = "Slaying the Beast" }, giver = { 3216 }, lvl = 16, req = 9, races = { 2, 5, 6, 8, 96 }, turnin = { 3216 }, o = "juego" }
  t[5781] = { name = { es = "De recuerdos olvidados", en = "Of Forgotten Memories" }, lvl = 57, req = 52, next = 5845, prevAny = { 5742 }, giver = { 1855 }, turnin = { 1855 }, o = "juego" }
  t[5801] = { name = { es = "La forja del Penacho en Llamas" }, o = "juego" }
  t[5802] = { name = { es = "La forja del Penacho en Llamas" }, o = "juego" }
  t[5803] = { name = { es = "El escarabajo de Araj" }, o = "juego" }
  t[5804] = { name = { es = "El escarabajo de Araj" }, o = "juego" }
  t[5845] = { name = { es = "Del honor perdido", en = "Of Lost Honor" }, lvl = 58, req = 52, next = 5846, prevAny = { 5781 }, giver = { 1855 }, turnin = { 1855 }, o = "juego" }
  t[5846] = { name = { es = "De amor y familia", en = "Of Love and Family" }, lvl = 58, req = 52, next = 5848, prevAny = { 5845 }, giver = { 1855 }, turnin = { 11936 }, o = "juego" }
  t[5848] = { name = { es = "De amor y familia", en = "Of Love and Family" }, giver = { 11936 }, lvl = 60, req = 52, next = 5861, prevAny = { 5846 }, turnin = { 1855 }, o = "juego" }
  t[5921] = { name = { es = "Claro de la Luna", en = "Moonglade" }, giver = { 4217 }, lvl = 10, req = 10, next = 5929, classes = { "DRUID" }, races = { 4 }, turnin = { 11802 }, o = "juego" }
  t[5922] = { name = { es = "Claro de la Luna", en = "Moonglade" }, lvl = 10, req = 10, next = 5930, classes = { "DRUID" }, races = { 6 }, giver = { 3033 }, turnin = { 11802 }, o = "juego" }
  t[5923] = { name = { es = "Escucha la llamada", en = "Heeding the Call" }, lvl = 10, req = 10, next = 5921, classes = { "DRUID" }, races = { 4 }, excl = { 5924, 5925 }, giver = { 4218 }, turnin = { 4217 }, o = "juego" }
  t[5924] = { name = { es = "Escucha la llamada", en = "Heeding the Call" }, lvl = 10, req = 10, next = 5921, classes = { "DRUID" }, races = { 4 }, excl = { 5923, 5925 }, giver = { 5505 }, turnin = { 4217 }, o = "juego" }
  t[5925] = { name = { es = "Atendiendo a la llamada", en = "Heeding the Call" }, lvl = 10, giver = { 3602 }, req = 10, next = 5921, classes = { "DRUID" }, races = { 4 }, excl = { 5923, 5924 }, turnin = { 4217 }, o = "juego" }
  t[5926] = { name = { es = "Escucha la llamada", en = "Heeding the Call" }, lvl = 10, req = 10, next = 5922, classes = { "DRUID" }, races = { 6 }, excl = { 5927, 5928 }, giver = { 6746 }, turnin = { 3033 }, o = "juego" }
  t[5927] = { name = { es = "Escucha la llamada", en = "Heeding the Call" }, lvl = 10, req = 10, next = 5922, classes = { "DRUID" }, races = { 6 }, excl = { 5926, 5928 }, giver = { 6929 }, turnin = { 3033 }, o = "juego" }
  t[5928] = { name = { es = "Escucha la llamada", en = "Heeding the Call" }, lvl = 10, req = 10, next = 5922, classes = { "DRUID" }, races = { 6 }, excl = { 5926, 5927 }, giver = { 3064 }, turnin = { 3033 }, o = "juego" }
  t[5929] = { name = { es = "Espíritu del gran oso", en = "Great Bear Spirit" }, giver = { 11802 }, lvl = 10, req = 10, next = 5931, classes = { "DRUID" }, races = { 4 }, prevAny = { 5921 }, turnin = { 11802 }, o = "juego" }
  t[5930] = { name = { es = "Espíritu del gran oso", en = "Great Bear Spirit" }, lvl = 10, req = 10, next = 5932, classes = { "DRUID" }, races = { 6 }, prevAny = { 5922 }, giver = { 11802 }, turnin = { 11802 }, o = "juego" }
  t[5931] = { name = { es = "El regreso a Darnassus", en = "Back to Darnassus" }, giver = { 11802 }, lvl = 10, req = 10, next = 6001, classes = { "DRUID" }, races = { 4 }, prevAny = { 5929 }, turnin = { 4217 }, o = "juego" }
  t[5932] = { name = { es = "Vuelve a Cima del Trueno", en = "Back to Thunder Bluff" }, lvl = 10, req = 10, next = 6002, classes = { "DRUID" }, races = { 6 }, prevAny = { 5930 }, giver = { 11802 }, turnin = { 3033 }, o = "juego" }
  t[6001] = { name = { es = "Cuerpo y corazón", en = "Body and Heart" }, giver = { 4217 }, lvl = 10, req = 10, classes = { "DRUID" }, races = { 4 }, prevAny = { 5931 }, turnin = { 4217 }, o = "juego" }
  t[6002] = { name = { es = "Cuerpo y corazón", en = "Body and Heart" }, lvl = 10, req = 10, classes = { "DRUID" }, races = { 6 }, prevAny = { 5932 }, giver = { 3033 }, turnin = { 3033 }, o = "juego" }
  t[6022] = { name = { es = "Matar con un propósito", en = "To Kill With Purpose" }, lvl = 58, req = 54, races = { 2, 5, 6, 8, 96 }, giver = { 11878 }, turnin = { 11878 }, o = "juego" }
  t[6042] = { name = { es = "Los pequeños problemas de la no-vida", en = "Un-Life's Little Annoyances" }, lvl = 58, req = 54, races = { 2, 5, 6, 8, 96 }, giver = { 11878 }, turnin = { 11878 }, o = "juego" }
  t[6061] = { name = { es = "Domesticar la bestia", en = "Taming the Beast" }, lvl = 10, req = 10, next = 6087, classes = { "HUNTER" }, races = { 6 }, giver = { 3065 }, turnin = { 3065 }, o = "juego" }
  t[6062] = { name = { es = "Domesticar la bestia", en = "Taming the Beast" }, lvl = 10, req = 10, next = 6083, classes = { "HUNTER" }, races = { 2, 8 }, giver = { 3171 }, turnin = { 3171 }, o = "juego" }
  t[6063] = { name = { es = "Domesticar la bestia", en = "Taming the Beast" }, lvl = 10, req = 10, next = 6101, classes = { "HUNTER" }, races = { 4 }, excl = { 94013 }, giver = { 3601 }, turnin = { 3601 }, o = "juego" }
  t[6064] = { name = { es = "Domesticar la bestia", en = "Taming the Beast" }, lvl = 10, req = 10, next = 6084, classes = { "HUNTER" }, races = { 3 }, giver = { 1231 }, turnin = { 1231 }, o = "juego" }
  t[6065] = { name = { es = "El camino del cazador", en = "The Hunter's Path" }, lvl = 10, req = 10, next = 6061, classes = { "HUNTER" }, races = { 6 }, excl = { 6066, 6067 }, giver = { 3038 }, turnin = { 3065 }, o = "juego" }
  t[6066] = { name = { es = "El camino del cazador", en = "The Hunter's Path" }, lvl = 10, req = 10, next = 6061, classes = { "HUNTER" }, races = { 6 }, excl = { 6065, 6067 }, giver = { 3407 }, turnin = { 3065 }, o = "juego" }
  t[6067] = { name = { es = "El camino del cazador", en = "The Hunter's Path" }, lvl = 10, req = 10, next = 6061, classes = { "HUNTER" }, races = { 6 }, excl = { 6065, 6066 }, giver = { 3171 }, turnin = { 3065 }, o = "juego" }
  t[6068] = { name = { es = "El camino del cazador", en = "The Hunter's Path" }, lvl = 10, req = 10, next = 6062, classes = { "HUNTER" }, races = { 2, 8 }, excl = { 6069, 6070 }, giver = { 3407 }, turnin = { 3171 }, o = "juego" }
  t[6069] = { name = { es = "El camino del cazador", en = "The Hunter's Path" }, lvl = 10, req = 10, next = 6062, classes = { "HUNTER" }, races = { 2, 8 }, excl = { 6068, 6070 }, giver = { 11814 }, turnin = { 3171 }, o = "juego" }
  t[6070] = { name = { es = "El camino del cazador", en = "The Hunter's Path" }, lvl = 10, req = 10, next = 6062, classes = { "HUNTER" }, races = { 2, 8 }, excl = { 6068, 6069 }, giver = { 3038 }, turnin = { 3171 }, o = "juego" }
  t[6071] = { name = { es = "El camino del cazador", en = "The Hunter's Path" }, lvl = 10, req = 10, next = 6063, classes = { "HUNTER" }, races = { 4 }, excl = { 6072, 6073, 6721, 6722 }, giver = { 4146 }, turnin = { 3601 }, o = "juego" }
  t[6072] = { name = { es = "El camino del cazador", en = "The Hunter's Path" }, lvl = 10, req = 10, next = 6063, classes = { "HUNTER" }, races = { 4 }, excl = { 6071, 6073, 6721, 6722 }, giver = { 3596 }, turnin = { 3601 }, o = "juego" }
  t[6073] = { name = { es = "El camino del cazador", en = "The Hunter's Path" }, lvl = 10, req = 10, next = 6063, classes = { "HUNTER" }, races = { 4 }, excl = { 6071, 6072, 6721, 6722 }, giver = { 5515 }, turnin = { 3601 }, o = "juego" }
  t[6074] = { name = { es = "El camino del cazador", en = "The Hunter's Path" }, lvl = 10, req = 10, next = 6064, classes = { "HUNTER" }, races = { 3 }, excl = { 6075, 6076 }, giver = { 5116 }, turnin = { 1231 }, o = "juego" }
  t[6075] = { name = { es = "El camino del cazador", en = "The Hunter's Path" }, lvl = 10, req = 10, next = 6064, classes = { "HUNTER" }, races = { 3 }, excl = { 6074, 6076 }, giver = { 11807 }, turnin = { 1231 }, o = "juego" }
  t[6076] = { name = { es = "El camino del cazador", en = "The Hunter's Path" }, lvl = 10, req = 10, next = 6064, classes = { "HUNTER" }, races = { 3 }, excl = { 6074, 6075 }, giver = { 5515 }, turnin = { 1231 }, o = "juego" }
  t[6081] = { name = { es = "Entrenar a la bestia", en = "Training the Beast" }, lvl = 10, req = 10, classes = { "HUNTER" }, races = { 2, 5, 8 }, prevAny = { 6082 }, giver = { 3171 }, turnin = { 3352 }, o = "juego" }
  t[6082] = { name = { es = "Domesticar la bestia", en = "Taming the Beast" }, lvl = 10, req = 10, next = 6081, classes = { "HUNTER" }, races = { 2, 8 }, prevAny = { 6083 }, giver = { 3171 }, turnin = { 3171 }, o = "juego" }
  t[6083] = { name = { es = "Domesticar la bestia", en = "Taming the Beast" }, lvl = 10, req = 10, next = 6082, classes = { "HUNTER" }, races = { 2, 8 }, prevAny = { 6062 }, giver = { 3171 }, turnin = { 3171 }, o = "juego" }
  t[6084] = { name = { es = "Domesticar la bestia", en = "Taming the Beast" }, lvl = 10, req = 10, next = 6085, classes = { "HUNTER" }, races = { 3 }, prevAny = { 6064 }, giver = { 1231 }, turnin = { 1231 }, o = "juego" }
  t[6085] = { name = { es = "Domesticar la bestia", en = "Taming the Beast" }, lvl = 10, req = 10, next = 6086, classes = { "HUNTER" }, races = { 3 }, prevAny = { 6084 }, giver = { 1231 }, turnin = { 1231 }, o = "juego" }
  t[6086] = { name = { es = "Entrenar a la bestia", en = "Training the Beast" }, lvl = 10, req = 10, classes = { "HUNTER" }, races = { 3 }, prevAny = { 6085 }, giver = { 1231 }, turnin = { 10090 }, o = "juego" }
  t[6087] = { name = { es = "Domesticar la bestia", en = "Taming the Beast" }, lvl = 10, req = 10, next = 6088, classes = { "HUNTER" }, races = { 6 }, prevAny = { 6061 }, giver = { 3065 }, turnin = { 3065 }, o = "juego" }
  t[6088] = { name = { es = "Domesticar la bestia", en = "Taming the Beast" }, lvl = 10, req = 10, next = 6089, classes = { "HUNTER" }, races = { 6 }, prevAny = { 6087 }, giver = { 3065 }, turnin = { 3065 }, o = "juego" }
  t[6089] = { name = { es = "Entrenar a la bestia", en = "Training the Beast" }, lvl = 10, req = 10, classes = { "HUNTER" }, races = { 6 }, prevAny = { 6088 }, giver = { 3065 }, turnin = { 3039 }, o = "juego" }
  t[6101] = { name = { es = "Domesticar la bestia", en = "Taming the Beast" }, lvl = 10, req = 10, next = 6102, classes = { "HUNTER" }, races = { 4 }, prevAny = { 6063 }, giver = { 3601 }, turnin = { 3601 }, o = "juego" }
  t[6102] = { name = { es = "Domesticar la bestia", en = "Taming the Beast" }, lvl = 10, req = 10, next = 6103, classes = { "HUNTER" }, races = { 4 }, prevAny = { 6101 }, giver = { 3601 }, turnin = { 3601 }, o = "juego" }
  t[6103] = { name = { es = "Domesticar la bestia", en = "Training the Beast" }, lvl = 10, req = 10, classes = { "HUNTER" }, races = { 4 }, prevAny = { 6102 }, giver = { 3601 }, turnin = { 4146 }, o = "juego" }
  t[6121] = { name = { es = "Nuevas lecciones", en = "Lessons Anew" }, lvl = 14, req = 14, next = 6122, classes = { "DRUID" }, races = { 4, 95 }, giver = { 4217, 270459 }, turnin = { 11802 }, o = "juego" }
  t[6122] = { name = { es = "La fuente del envenenamiento", en = "The Principal Source" }, lvl = 14, req = 14, next = 6123, classes = { "DRUID" }, races = { 4, 95 }, prevAny = { 6121 }, giver = { 11802 }, turnin = { 3702 }, o = "juego" }
  t[6123] = { name = { es = "Reunir los ingredientes del remedio", en = "Gathering the Cure" }, lvl = 14, req = 14, next = 6124, classes = { "DRUID" }, races = { 4, 95 }, prevAny = { 6122 }, giver = { 3702 }, turnin = { 3702 }, o = "juego" }
  t[6124] = { name = { es = "Curar la dolencia", en = "Curing the Sick" }, lvl = 14, req = 14, next = 6125, classes = { "DRUID" }, races = { 4, 95 }, prevAny = { 6123 }, giver = { 3702 }, turnin = { 11802 }, items = { 15866 }, o = "juego" }
  t[6125] = { name = { es = "Poder contra el veneno", en = "Power over Poison" }, lvl = 14, req = 14, classes = { "DRUID" }, races = { 4 }, prevAny = { 6124 }, giver = { 11802 }, turnin = { 4217 }, o = "juego" }
  t[6126] = { name = { es = "Nuevas lecciones", en = "Lessons Anew" }, lvl = 14, req = 14, next = 6127, classes = { "DRUID" }, races = { 6 }, giver = { 3033, 262560 }, turnin = { 11802 }, o = "juego" }
  t[6127] = { name = { es = "La fuente del envenenamiento", en = "The Principal Source" }, lvl = 14, req = 14, next = 6128, classes = { "DRUID" }, races = { 6 }, prevAny = { 6126 }, giver = { 11802 }, turnin = { 3448 }, o = "questie" }
  t[6128] = { name = { es = "Reunir los ingredientes del remedio", en = "Gathering the Cure" }, lvl = 14, req = 14, next = 6129, classes = { "DRUID" }, races = { 6 }, prevAny = { 6127 }, giver = { 3448 }, turnin = { 3448 }, o = "juego" }
  t[6129] = { name = { es = "Curar la dolencia", en = "Curing the Sick" }, lvl = 14, req = 14, next = 6130, classes = { "DRUID" }, races = { 6 }, prevAny = { 6128 }, giver = { 3448 }, turnin = { 11802 }, items = { 15866 }, o = "juego" }
  t[6130] = { name = { es = "Poder contra el veneno", en = "Power over Poison" }, lvl = 14, req = 14, classes = { "DRUID" }, races = { 6 }, prevAny = { 6129 }, giver = { 11802 }, turnin = { 3033 }, o = "juego" }
  t[6133] = { name = { es = "La orden del Señor de exploradores", en = "The Ranger Lord's Behest" }, lvl = 60, req = 54, races = { 2, 5, 6, 8, 96 }, giver = { 11878 }, turnin = { 11878 }, o = "juego" }
  t[6135] = { name = { es = "Alatardecer, cómo te odio…", en = "Duskwing, Oh How I Hate Thee..." }, lvl = 60, req = 56, races = { 2, 5, 6, 8, 96 }, prev = { 6022, 6042, 6133 }, giver = { 11878 }, turnin = { 11878 }, items = { 16994, 16995 }, o = "juego" }
  t[6136] = { name = { es = "El corpulento", en = "The Corpulent One" }, lvl = 60, req = 56, races = { 2, 5, 6, 8, 96 }, prev = { 6022, 6042, 6133 }, giver = { 11878 }, turnin = { 11878 }, items = { 17002, 17003, 17004 }, o = "juego" }
  t[6141] = { name = { es = "Hermano Antón", en = "Brother Anton" }, lvl = 39, req = 34, next = 261, races = { 1, 3, 4, 7, 95 }, giver = { 12336 }, turnin = { 1182 }, o = "questie" }
  t[6148] = { name = { en = "The Scarlet Oracle, Demetria", es = "El Oráculo Escarlata, Demetria" }, req = 56, lvl = 60, races = { 2, 5, 6, 8, 96 }, giver = { 11878 }, turnin = { 11878 }, prevAny = { 6147 }, weapons = { { id = 16996, classes = 13, name = { es = "Arco de madera gore", en = "Gorewood Bow" } }, { id = 16997, classes = 400, name = { es = "Habitante de Tempestira", en = "Stormrager" } } }, o = "questie" }
  t[6163] = { name = { es = "Ramstein", en = "Ramstein" }, giver = { 11878 }, lvl = 60, req = 56, races = { 2, 5, 6, 8, 96 }, prev = { 6135, 6136 }, turnin = { 11878 }, items = { 17001, 18022 }, o = "juego" }
  t[6181] = { name = { es = "Mensajero a toda prisa" }, lvl = 10, xp = 210, giver = { 491 }, turnin = { 523 }, o = "juego" }
  t[6187] = { name = { en = "Order Must Be Restored", es = "Restaurar el orden" }, req = 56, lvl = 60, races = { 1, 3, 4, 7, 95 }, giver = { 1748 }, turnin = { 1748 }, prevAny = { 6186 }, weapons = { { id = 16996, classes = 13, name = { es = "Arco de madera gore", en = "Gorewood Bow" } }, { id = 16997, classes = 400, name = { es = "Habitante de Tempestira", en = "Stormrager" } } }, o = "questie" }
  t[6261] = { name = { es = "Dungar Tragolargo" }, lvl = 10, xp = 210, giver = { 1323 }, turnin = { 352 }, o = "juego" }
  t[6281] = { name = { es = "Prosigue hasta Ventormenta" }, lvl = 10, xp = 420, giver = { 523 }, turnin = { 1323 }, o = "juego" }
  t[6285] = { name = { es = "Regresa con Lewis" }, lvl = 10, xp = 1050, giver = { 352 }, turnin = { 491 }, o = "juego" }
  t[6341] = { name = { es = "La prodigalidad de Teldrassil" }, lvl = 10, giver = { 10118 }, o = "juego" }
  t[6342] = { name = { es = "Vuela a Auberdine" }, giver = { 3838 }, o = "juego" }
  t[6343] = { name = { es = "Vuelve con Nessa" }, giver = { 4200 }, o = "juego" }
  t[6344] = { name = { es = "Nessa Cantosombrío" }, o = "juego" }
  t[6387] = { name = { es = "Estudiantes de honor" }, lvl = 10, giver = { 1681 }, o = "juego" }
  t[6388] = { name = { es = "Gryth Thurden" }, giver = { 4256 }, o = "juego" }
  t[6391] = { name = { es = "Vuela a Forjaz" }, giver = { 1572 }, o = "juego" }
  t[6392] = { name = { es = "Vuelve con Brock" }, giver = { 1573 }, o = "juego" }
  t[6402] = { name = { es = "Tienes un cita en Ventormenta", en = "Stormwind Rendezvous" }, lvl = 60, req = 50, next = 6403, races = { 1, 3, 4, 7, 95 }, prevAny = { 4322 }, giver = { 9560 }, turnin = { 12580 }, o = "juego" }
  t[6403] = { name = { es = "La gran farsa", en = "The Great Masquerade" }, lvl = 60, req = 50, next = 6501, races = { 1, 3, 4, 7, 95 }, prevAny = { 6402 }, excl = { 99435 }, giver = { 12580 }, turnin = { 1748 }, o = "juego" }
  t[6501] = { name = { es = "El Ojo del dragón", en = "The Dragon's Eye" }, lvl = 60, req = 50, next = 6502, races = { 1, 3, 4, 7, 95 }, prevAny = { 6403 }, giver = { 1748 }, turnin = { 10929 }, o = "juego" }
  t[6502] = { name = { es = "Amuleto Pirodraco", en = "Drakefire Amulet" }, giver = { 10929 }, lvl = 60, req = 50, races = { 1, 3, 4, 7, 95 }, prevAny = { 6501 }, turnin = { 10929 }, items = { 16309 }, best = 3, o = "juego" }
  t[6521] = { name = { es = "Una alianza nefasta", en = "An Unholy Alliance" }, giver = { 2425 }, lvl = 36, req = 28, races = { 2, 5, 6, 8, 96 }, prevAny = { 6522 }, turnin = { 2425 }, items = { 17039, 17042, 17043, 270054 }, o = "juego" }
  t[6522] = { name = { es = "Una alianza nefasta", en = "An Unholy Alliance" }, giver = { 4421 }, lvl = 36, req = 28, next = 6521, races = { 2, 5, 6, 8, 96 }, turnin = { 2425 }, o = "juego" }
  t[6561] = { name = { es = "La vileza de Brazanegra", en = "Blackfathom Villainy" }, giver = { 4887 }, lvl = 27, req = 18, races = { 2, 5, 6, 8, 96 }, turnin = { 9087 }, items = { 7001, 7002, 270031, 270032 }, o = "juego" }
  t[6562] = { name = { es = "Problemas en las profundidades", en = "Trouble in the Deeps" }, lvl = 22, req = 17, next = 6563, races = { 2, 5, 6, 8, 96 }, giver = { 11862 }, turnin = { 12736 }, o = "juego" }
  t[6563] = { name = { es = "La esencia de Aku'Mai", en = "The Essence of Aku'Mai" }, giver = { 12736 }, lvl = 22, req = 17, races = { 2, 5, 6, 8, 96 }, turnin = { 12736 }, o = "juego" }
  t[6564] = { name = { es = "Lealtad a los dioses antiguos", en = "Allegiance to the Old Gods" }, lvl = 22, req = 17, next = 6565, races = { 2, 5, 6, 8, 96 }, giverItem = { 16790 }, turnin = { 12736 }, o = "juego" }
  t[6565] = { name = { es = "Lealtad a los dioses antiguos", en = "Allegiance to the Old Gods" }, giver = { 4802 }, lvl = 26, req = 17, races = { 2, 5, 6, 8, 96 }, prevAny = { 6564 }, turnin = { 12736 }, items = { 17694, 17695 }, o = "juego" }
  t[6566] = { name = { es = "Lo que trae el viento", en = "What the Wind Carries" }, lvl = 60, req = 55, next = 6567, races = { 2, 5, 6, 8, 96 }, prevAny = { 4974 }, giver = { 4949 }, turnin = { 4949 }, o = "questie" }
  t[6567] = { name = { es = "El Campeón de la Horda", en = "The Champion of the Horde" }, lvl = 60, req = 55, next = 6568, races = { 2, 5, 6, 8, 96 }, prevAny = { 6566 }, giver = { 4949 }, turnin = { 10182 }, o = "juego" }
  t[6568] = { name = { es = "El testamento de Rexxar", en = "The Testament of Rexxar" }, lvl = 60, req = 55, next = 6569, races = { 2, 5, 6, 8, 96 }, prevAny = { 6567 }, giver = { 10182 }, turnin = { 11872 }, o = "questie" }
  t[6569] = { name = { es = "Ilusiones oculares", en = "Oculus Illusions" }, lvl = 60, req = 55, next = 6570, races = { 2, 5, 6, 8, 96 }, prevAny = { 6568 }, giver = { 11872 }, turnin = { 11872 }, o = "questie" }
  t[6570] = { name = { es = "Brasaliza", en = "Emberstrife" }, lvl = 60, req = 55, races = { 2, 5, 6, 8, 96 }, prevAny = { 6569 }, giver = { 11872 }, turnin = { 10321 }, o = "questie" }
  t[6571] = { name = { es = "Suministros Grito de Guerra", en = "Warsong Supplies" }, lvl = 27, req = 22, races = { 2, 5, 6, 8, 96 }, giver = { 11820 }, turnin = { 11820 }, items = { 16975, 16977, 16978 }, best = 3, o = "questie" }
  t[6582] = { name = { es = "La prueba de las calaveras, Arúspice", en = "The Test of Skulls, Scryer" }, lvl = 60, req = 55, races = { 2, 5, 6, 8, 96 }, prevAny = { 6570 }, giver = { 10321 }, turnin = { 10321 }, o = "questie" }
  t[6583] = { name = { es = "La prueba de las calaveras, Somnus", en = "The Test of Skulls, Somnus" }, lvl = 60, req = 55, races = { 2, 5, 6, 8, 96 }, prevAny = { 6570 }, giver = { 10321 }, turnin = { 10321 }, o = "questie" }
  t[6584] = { name = { es = "La prueba de los cráneos, Chronalis", en = "The Test of Skulls, Chronalis" }, lvl = 60, req = 55, races = { 2, 5, 6, 8, 96 }, prevAny = { 6570 }, giver = { 10321 }, turnin = { 10321 }, o = "questie" }
  t[6585] = { name = { es = "La prueba de las calaveras, Axtroz", en = "The Test of Skulls, Axtroz" }, lvl = 60, req = 55, next = 6601, races = { 2, 5, 6, 8, 96 }, prev = { 6582, 6583, 6584 }, giver = { 10321 }, turnin = { 10321 }, o = "questie" }
  t[6601] = { name = { es = "El ascenso", en = "Ascension..." }, lvl = 60, req = 55, next = 6602, races = { 2, 5, 6, 8, 96 }, prevAny = { 6585 }, giver = { 10321 }, turnin = { 10182 }, o = "questie" }
  t[6602] = { giver = { 10182 }, name = { es = "La sangre de dragón negro campeón", en = "Blood of the Black Dragon Champion" }, lvl = 60, req = 55, races = { 2, 5, 6, 8, 96 }, prevAny = { 6601 }, turnin = { 10182 }, items = { 16309 }, best = 3, o = "questie" }
  t[6626] = { name = { es = "Un anfitrión del mal", en = "A Host of Evil" }, giver = { 20735 }, lvl = 35, req = 28, turnin = { 12866 }, o = "juego" }
  t[6627] = { name = { es = "Prueba de conocimiento", en = "Test of Lore" }, lvl = 30, req = 25, next = 1159, races = { 2, 5, 6, 8, 96 }, prevAny = { 1154 }, giver = { 4489 }, turnin = { 4489 }, o = "juego" }
  t[6661] = { name = { es = "A por las ratas del tren subterráneo" }, lvl = 12, xp = 900, giver = { 12997 }, turnin = { 12997 }, o = "juego" }
  t[6662] = { name = { es = "Mi hermano Nipsy" }, lvl = 12, xp = 72, giver = { 12997 }, turnin = { 13018 }, o = "juego" }
  t[6681] = { name = { es = "Mansión Ravenholdt", en = "The Manor, Ravenholdt" }, lvl = 24, req = 24, next = 6701, classes = { "ROGUE" }, giverItem = { 17126 }, turnin = { 6707 }, o = "juego" }
  t[6701] = { name = { es = "Emblemas de la Hermandad" }, o = "juego" }
  t[6721] = { name = { es = "El camino del cazador", en = "The Hunter's Path" }, lvl = 10, req = 10, next = 6063, classes = { "HUNTER" }, races = { 4 }, excl = { 6071, 6072, 6073, 6722 }, giver = { 5116 }, turnin = { 3601 }, o = "questie" }
  t[6722] = { name = { es = "El camino del cazador", en = "The Hunter's Path" }, lvl = 10, req = 10, next = 6063, classes = { "HUNTER" }, races = { 4 }, excl = { 6071, 6072, 6073, 6721 }, giver = { 1231 }, turnin = { 3601 }, o = "questie" }
  t[6804] = { name = { es = "Agua envenenada", en = "Poisoned Water" }, lvl = 56, req = 55, giver = { 13278 }, turnin = { 13278 }, o = "questie" }
  t[6805] = { name = { es = "Sirocosos y reptarenas", en = "Stormers and Rumblers" }, lvl = 57, req = 55, giver = { 13278 }, turnin = { 13278 }, o = "questie" }
  t[6821] = { giver = { 13278 }, name = { es = "Ojo de brasadivino", en = "Eye of the Emberseer" }, lvl = 60, req = 56, next = 6822, prev = { 6804, 6805 }, turnin = { 13278 }, o = "questie" }
  t[6843] = { name = { es = "Da Foo" }, o = "juego" }
  t[6921] = { name = { es = "Entre ruinas", en = "Amongst the Ruins" }, giver = { 12736 }, lvl = 27, req = 21, races = { 2, 5, 6, 8, 96 }, turnin = { 12736 }, o = "juego" }
  t[6922] = { giver = { 12876 }, name = { es = "Barón Aquanis", en = "Baron Aquanis" }, lvl = 30, req = 21, races = { 2, 5, 6, 8, 96 }, turnin = { 12736 }, items = { 16886, 16887, 270043 }, o = "questie" }
  t[6981] = { name = { es = "El fragmento brillante", en = "The Glowing Shard" }, giver = { 3654 }, lvl = 26, req = 15, turnin = { 8418 }, o = "juego" }
  t[7028] = { name = { es = "Los males de Maraudón", en = "Twisted Evils" }, giver = { 13656 }, lvl = 47, req = 41, turnin = { 13656 }, items = { 17775, 17776, 17777, 17779 }, o = "juego" }
  t[7029] = { giver = { 11823 }, name = { es = "La corrupción de Lenguavil", en = "Vyletongue Corruption" }, lvl = 47, req = 41, races = { 2, 5, 6, 8, 96 }, excl = { 7041 }, turnin = { 11823 }, items = { 17768, 17770, 17778 }, o = "questie" }
  t[7041] = { name = { es = "La corrupción de Lenguavil", en = "Vyletongue Corruption" }, giver = { 11715 }, lvl = 47, req = 41, races = { 1, 3, 4, 7, 95 }, excl = { 7029 }, turnin = { 11715 }, items = { 17768, 17770, 17778 }, o = "juego" }
  t[7044] = { name = { es = "Leyendas de Maraudón", en = "Legends of Maraudon" }, giver = { 13697 }, lvl = 49, req = 41, next = 7046, turnin = { 13716 }, o = "juego" }
  t[7046] = { name = { es = "El Cetro de Celebras", en = "The Scepter of Celebras" }, giver = { 13716 }, lvl = 49, req = 41, prevAny = { 7044 }, turnin = { 13716 }, items = { 17191 }, best = 3, o = "juego" }
  t[7064] = { giver = { 13699 }, name = { es = "Corrupción de la tierra y de la semilla", en = "Corruption of Earth and Seed" }, lvl = 51, req = 45, races = { 2, 5, 6, 8, 96 }, excl = { 7065 }, turnin = { 13699 }, items = { 17705, 17743, 17753 }, o = "questie" }
  t[7065] = { name = { es = "Corrupción de la tierra y de la semilla", en = "Corruption of Earth and Seed" }, giver = { 13698 }, lvl = 51, req = 45, races = { 1, 3, 4, 7, 95 }, excl = { 7064 }, turnin = { 13698 }, items = { 17705, 17743, 17753 }, o = "juego" }
  t[7066] = { name = { es = "La semilla de la vida", en = "Seed of Life" }, giver = { 12238 }, lvl = 51, req = 45, turnin = { 11832 }, o = "juego" }
  t[7067] = { name = { es = "Las instrucciones del Paria", en = "The Pariah's Instructions" }, giver = { 13717 }, lvl = 48, req = 39, turnin = { 13717 }, items = { 17774 }, o = "juego" }
  t[7068] = { giver = { 7311 }, name = { es = "Fragmentos Oscuros", en = "Shadowshard Fragments" }, lvl = 42, req = 39, races = { 2, 5, 6, 8, 96 }, excl = { 7070 }, turnin = { 7311 }, items = { 17772, 17773 }, o = "questie" }
  t[7070] = { name = { es = "Fragmentos Oscuros", en = "Shadowshard Fragments" }, giver = { 4967 }, lvl = 42, req = 39, races = { 1, 3, 4, 7, 95 }, excl = { 7068 }, turnin = { 4967 }, items = { 17772, 17773 }, o = "juego" }
  t[7201] = { name = { es = "El último elemento", en = "The Last Element" }, giver = { 9078 }, lvl = 54, req = 48, races = { 2, 5, 6, 8, 96 }, prevAny = { 3906 }, turnin = { 9078 }, items = { 12038 }, o = "juego" }
  t[7383] = { name = { es = "La corona de la Tierra" }, giver = { 3515 }, o = "juego" }
  t[7441] = { name = { es = "Pusillín y el ancestro Azj'Tordin", en = "Pusillin and the Elder Azj'Tordin" }, giver = { 14355 }, lvl = 58, req = 54, turnin = { 14355 }, items = { 18410, 18411 }, o = "juego" }
  t[7461] = { name = { es = "Locura interior", en = "The Madness Within" }, giver = { 14358 }, lvl = 60, req = 56, next = 7877, turnin = { 14358 }, o = "juego" }
  t[7462] = { name = { es = "El tesoro de los Shen'dralar" }, o = "juego" }
  t[7463] = { name = { es = "El refresco arcano", en = "Arcane Refreshment" }, giver = { 14368 }, lvl = 60, req = 60, classes = { "MAGE" }, turnin = { 14368 }, o = "juego" }
  t[7481] = { giver = { 14373 }, name = { es = "Leyendas élficas", en = "Elven Legends" }, lvl = 60, req = 54, races = { 2, 5, 6, 8, 96 }, turnin = { 14373 }, o = "questie" }
  t[7482] = { giver = { 14374 }, name = { es = "Leyendas élficas", en = "Elven Legends" }, lvl = 60, req = 54, races = { 1, 3, 4, 7, 95 }, turnin = { 14374 }, o = "questie" }
  t[7488] = { name = { es = "La Membrana de Lethtendris", en = "Lethtendris's Web" }, giver = { 7877 }, lvl = 57, req = 54, races = { 1, 3, 4, 7, 95 }, turnin = { 7877 }, items = { 18491, 270124, 270125 }, o = "juego" }
  t[7489] = { giver = { 7776 }, name = { es = "La Membrana de Lethtendris", en = "Lethtendris's Web" }, lvl = 57, req = 54, races = { 2, 5, 6, 8, 96 }, turnin = { 7776 }, items = { 18491, 270124, 270125 }, o = "questie" }
  t[7492] = { name = { es = "Campamento Mojache", en = "Camp Mojache" }, lvl = 57, req = 54, next = 7489, races = { 2, 5, 6, 8, 96 }, giver = { 10879, 10880, 10881 }, turnin = { 7776 }, o = "questie" }
  t[7494] = { name = { es = "Bastión Plumaluna", en = "Feathermoon Stronghold" }, lvl = 57, req = 54, next = 7488, races = { 1, 3, 4, 7, 95 }, giver = { 2198, 10877, 10878 }, turnin = { 7877 }, o = "questie" }
  t[7498] = { name = { es = "Garona: un estudio acerca de la discreción y la traición" }, o = "juego" }
  t[7499] = { name = { es = "Códice de Defensa" }, o = "juego" }
  t[7500] = { name = { es = "El Recetario del Arcanista" }, o = "juego" }
  t[7501] = { name = { es = "La Luz y cómo alterarla" }, o = "juego" }
  t[7502] = { name = { es = "Controlar las Sombras" }, o = "juego" }
  t[7503] = { name = { es = "La mayor raza de cazadores" }, o = "juego" }
  t[7504] = { name = { es = "Sagrada Bologna: lo que la Luz nunca te dirá" }, o = "juego" }
  t[7505] = { name = { es = "El choque de Escarcha y tú" }, o = "juego" }
  t[7506] = { name = { es = "El Sueño Esmeralda" }, o = "juego" }
  t[7507] = { name = { es = "Compendio de Nostro", en = "Nostro's Compendium" }, lvl = 60, req = 60, next = 7508, classes = { "PALADIN", "WARRIOR" }, giverItem = { 18401 }, turnin = { 14368 }, o = "juego" }
  t[7509] = { name = { es = "Forjar Quel'Serrar" }, o = "juego" }
  t[7541] = { name = { es = "Un servicio para la Horda", en = "Service to the Horde" }, lvl = 40, req = 30, races = { 2, 5, 6, 8, 96 }, prevAny = { 1262 }, giver = { 4047 }, turnin = { 4047 }, items = { 18585, 18586 }, best = 3, o = "questie" }
  t[7562] = { name = { es = "Mor'zul Sangredoble", en = "Mor'zul Bloodbringer" }, lvl = 58, req = 60, next = 7563, classes = { "WARLOCK" }, giver = { 5520, 5815, 6382, 12807 }, turnin = { 14436 }, o = "juego" }
  t[7563] = { name = { es = "La ira de sangre", en = "Rage of Blood" }, lvl = 58, req = 60, next = 7564, classes = { "WARLOCK" }, giver = { 14436 }, turnin = { 14436 }, o = "juego" }
  t[7564] = { name = { es = "Ojosalvajes", en = "Wildeyes" }, lvl = 58, req = 60, classes = { "WARLOCK" }, prevAny = { 7563 }, giver = { 14436 }, turnin = { 14437 }, o = "juego" }
  t[7581] = { name = { es = "Las selladuras de la prisión" }, o = "juego" }
  t[7582] = { name = { es = "El revestimiento de la prisión" }, o = "juego" }
  t[7583] = { name = { es = "Supresión" }, o = "juego" }
  t[7601] = { name = { es = "La orden de Niby", en = "What Niby Commands" }, lvl = 50, req = 50, next = 7602, classes = { "WARLOCK" }, giver = { 14469 }, turnin = { 14470 }, o = "juego" }
  t[7602] = { name = { es = "Esencia inferi pura", en = "Flawless Fel Essence" }, lvl = 55, req = 50, next = 7603, classes = { "WARLOCK" }, prevAny = { 7601 }, giver = { 14470 }, turnin = { 14470 }, o = "juego" }
  t[7603] = { name = { es = "El núcleo infernal de Kroshius", en = "Kroshius' Infernal Core" }, lvl = 55, req = 50, classes = { "WARLOCK" }, prevAny = { 7602 }, giver = { 14470 }, turnin = { 14469 }, items = { 18762 }, best = 3, o = "juego" }
  t[7604] = { name = { es = "Un contrato vinculante" }, o = "juego" }
  t[7621] = { name = { es = "Un aviso" }, o = "juego" }
  t[7623] = { name = { es = "Lord Pesadilla", en = "Lord Banehollow" }, lvl = 58, req = 60, next = 7624, classes = { "WARLOCK" }, giver = { 14437 }, turnin = { 9516 }, o = "juego" }
  t[7624] = { name = { es = "Ulathek el Traidor", en = "Ulathek the Traitor" }, lvl = 58, req = 60, next = 7625, classes = { "WARLOCK" }, prevAny = { 7623 }, giver = { 9516 }, turnin = { 9516 }, o = "juego" }
  t[7625] = { name = { es = "Polvo estelar xorotiano" }, o = "juego" }
  t[7626] = { name = { es = "La Campana de Dethmoora" }, o = "juego" }
  t[7627] = { name = { es = "Rueda de la Marcha Negra" }, o = "juego" }
  t[7628] = { name = { es = "La Vela del Apocalipsis" }, o = "juego" }
  t[7629] = { name = { es = "Entrega de diablillo" }, o = "juego" }
  t[7630] = { name = { es = "La arcanita" }, o = "juego" }
  t[7631] = { name = { es = "Terrorecus de Xoroth" }, o = "juego" }
  t[7632] = { name = { es = "La hoja antigua" }, o = "juego" }
  t[7637] = { name = { es = "Énfasis en el sacrificio" }, o = "juego" }
  t[7638] = { name = { es = "Lord Grisillo Quiebrasombras" }, o = "juego" }
  t[7639] = { name = { es = "Mostrarse juicioso" }, o = "juego" }
  t[7640] = { name = { es = "Exorcismo en Valle del Terror" }, o = "juego" }
  t[7641] = { name = { es = "El trabajo de Grimand Elmore" }, o = "juego" }
  t[7642] = { name = { es = "Recopilación de artículos" }, o = "juego" }
  t[7643] = { name = { es = "El antiguo espíritu equino" }, o = "juego" }
  t[7644] = { name = { es = "La gualdrapa de arcanita bendecida" }, o = "juego" }
  t[7645] = { name = { es = "Alimento para caballo enriquecido con maná" }, o = "juego" }
  t[7646] = { name = { es = "Arúspice" }, o = "juego" }
  t[7647] = { name = { es = "Juzgar y redimir" }, o = "juego" }
  t[7648] = { name = { es = "Un trabajo bien hecho" }, o = "juego" }
  t[7666] = { name = { es = "El regreso a El Gran Osario" }, o = "juego" }
  t[7667] = { name = { es = "Asistencia material", en = "Material Assistance" }, lvl = 60, req = 58, next = 8258, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, giver = { 13417 }, turnin = { 13417 }, o = "juego" }
  t[7668] = { giver = { 13417 }, name = { es = "La amenaza de Atracoscuro", en = "The Darkreaver Menace" }, lvl = 60, req = 58, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 7667 }, excl = { 8258 }, turnin = { 13417 }, o = "questie" }
  t[7669] = { name = { es = "El regreso a El Gran Osario" }, o = "juego" }
  t[7670] = { name = { es = "Lord Grisillo Quiebrasombras" }, o = "juego" }
  t[7703] = { giver = { 14325 }, name = { es = "El aunto inacabado de Gordok", en = "Unfinished Gordok Business" }, lvl = 60, req = 56, turnin = { 14325 }, items = { 18366, 18367, 18368, 18369 }, o = "questie" }
  t[7761] = { name = { es = "La orden de Puño Negro", en = "Blackhand's Command" }, giver = { 9046 }, lvl = 60, req = 55, turninObj = { 179880 }, o = "juego" }
  t[7790] = { name = { es = "Una tragedia en el río" }, lvl = 57, o = "juego" }
  t[7791] = { name = { es = "Un donativo de lana" }, o = "juego" }
  t[7792] = { name = { es = "Un donativo de lana" }, o = "juego" }
  t[7802] = { name = { es = "Un donativo de lana" }, o = "juego" }
  t[7810] = { name = { es = "El maestro de la arena", en = "Arena Master" }, lvl = 55, req = 1, next = 7838, giverItem = { 18706 }, turnin = { 14508 }, o = "questie" }
  t[7838] = { name = { es = "El maestro mayor de la arena", en = "Arena Grandmaster" }, lvl = 55, req = 1, prevAny = { 7810 }, giver = { 14508 }, turnin = { 14508 }, items = { 19024 }, best = 3, o = "questie" }
  t[7848] = { giver = { 14387 }, name = { es = "Armonización con el Núcleo", en = "Attunement to the Core" }, lvl = 60, req = 55, turnin = { 14387 }, o = "questie" }
  t[7861] = { name = { es = "SE BUSCAN: Sacerdotisa Vil Hexx y sus esbirros", en = "Wanted: Vile Priestess Hexx and Her Minions" }, lvl = 51, req = 46, races = { 2, 5, 6, 8, 96 }, giverObj = { 179913 }, turnin = { 14736 }, items = { 19121, 19159 }, best = 3, o = "questie" }
  t[7881] = { name = { es = "Las botas de los feriantes" }, giver = { 14833 }, o = "juego" }
  t[7889] = { name = { es = "Contrapeso burdo" }, giver = { 14832 }, o = "juego" }
  t[7894] = { name = { es = "Modulatores de cobre" }, giver = { 14841 }, o = "juego" }
  t[7899] = { name = { es = "Patitas peludas" }, giver = { 14829 }, o = "juego" }
  t[7907] = { name = { es = "La baraja de las Bestias de la Luna Negra", en = "Darkmoon Beast Deck" }, lvl = 55, req = 1, giverItem = { 19228 }, turnin = { 14847 }, items = { 19288 }, best = 4, o = "questie" }
  t[7908] = { name = { es = "El maestro de la arena" }, lvl = 55, o = "juego" }
  t[7927] = { name = { es = "La baraja de los Portales de la Luna Negra", en = "Darkmoon Portals Deck" }, lvl = 55, req = 1, giverItem = { 19277 }, turnin = { 14847 }, items = { 19290 }, best = 4, o = "questie" }
  t[7928] = { name = { es = "La baraja de los Señores de la Guerra de la Luna Negra", en = "Darkmoon Warlords Deck" }, lvl = 55, req = 1, giverItem = { 19257 }, turnin = { 14847 }, items = { 19287 }, best = 4, o = "questie" }
  t[7929] = { name = { es = "La baraja de los Elementales de la Luna Negra", en = "Darkmoon Elementals Deck" }, lvl = 55, req = 1, giverItem = { 19267 }, turnin = { 14847 }, items = { 19289 }, best = 4, o = "questie" }
  t[7961] = { name = { es = "¡Estos conejos no paran!" }, lvl = 1, o = "juego" }
  t[7962] = { name = { es = "Pieles de conejo" }, lvl = 1, o = "juego" }
  t[8053] = { name = { es = "Dechados de Poder: los Guardabrazos de librepensador" }, o = "juego" }
  t[8054] = { name = { es = "Dechados de Poder: el Cinturón de librepensador" }, o = "juego" }
  t[8055] = { name = { es = "Dechados de Poder: el Peto de librepensador" }, o = "juego" }
  t[8056] = { name = { es = "Dechados de Poder: los Brazales de augur" }, o = "juego" }
  t[8057] = { name = { es = "Dechados de Poder: los Brazales de adivino" }, o = "juego" }
  t[8058] = { name = { es = "Dechados de Poder: los Guardabrazos de vindicador" }, o = "juego" }
  t[8059] = { name = { es = "Dechados de Poder: los Brazaletes de endemoniado" }, o = "juego" }
  t[8060] = { name = { es = "Dechados de Poder: los Brazaletes de ilusionista" }, o = "juego" }
  t[8061] = { name = { es = "Dechados de Poder: los Brazaletes de confesor" }, o = "juego" }
  t[8062] = { name = { es = "Dechados de Poder: los Brazales de predador" }, o = "juego" }
  t[8063] = { name = { es = "Dechados de Poder: los Brazales de sinconcierto" }, o = "juego" }
  t[8064] = { name = { es = "Dechados de Poder: el Cinturón de adivino" }, o = "juego" }
  t[8065] = { name = { es = "Dechados de Poder: la Túnica de adivino" }, o = "juego" }
  t[8066] = { name = { es = "Dechados de Poder: el Cinturón de predador" }, o = "juego" }
  t[8067] = { name = { es = "Dechados de Poder: el Manto de predador" }, o = "juego" }
  t[8068] = { name = { es = "Dechados de Poder: el Manto de ilusionista" }, o = "juego" }
  t[8069] = { name = { es = "Dechados de Poder: la Toga de ilusionista" }, o = "juego" }
  t[8071] = { name = { es = "Dechados de Poder: el Manto de confesor" }, o = "juego" }
  t[8072] = { name = { es = "Dechados de Poder: el Manto de sinconcierto" }, o = "juego" }
  t[8073] = { name = { es = "Dechados de Poder: la Túnica de sinconcierto" }, o = "juego" }
  t[8074] = { name = { es = "Dechados de Poder: el Cinturón de augur" }, o = "juego" }
  t[8075] = { name = { es = "Dechados de Poder: el Camisote de augur" }, o = "juego" }
  t[8076] = { name = { es = "Dechados de Poder: el Manto de endemoniado" }, o = "juego" }
  t[8077] = { name = { es = "Dechados de Poder: la Toga de endemoniado" }, o = "juego" }
  t[8078] = { name = { es = "Dechados de Poder: el Cinturón de vindicador" }, o = "juego" }
  t[8079] = { name = { es = "Dechados de Poder: el Peto de vindicador" }, o = "juego" }
  t[8151] = { name = { es = "El talismán del cazador", en = "The Hunter's Charm" }, lvl = 52, req = 50, next = 8153, classes = { "HUNTER" }, giver = { 3039, 3352, 4205, 5116, 5516 }, turnin = { 8405 }, o = "juego" }
  t[8152] = { name = { es = "Un escape rápido" }, lvl = 57, o = "juego" }
  t[8153] = { name = { es = "Cuernos de corcel", en = "Courser Antlers" }, lvl = 52, req = 50, next = 8231, classes = { "HUNTER" }, prevAny = { 8151 }, giver = { 8405 }, turnin = { 8405 }, o = "juego" }
  t[8181] = { name = { es = "La confrontación con Yeh'kinya", en = "Confront Yeh'kinya" }, lvl = 58, req = 40, next = 8182, prevAny = { 4788 }, giver = { 10460 }, turnin = { 8579 }, items = { 20218, 20219 }, best = 3, o = "questie" }
  t[8231] = { name = { es = "Los vándalos marinos", en = "Wavethrashing" }, lvl = 52, req = 50, next = 8232, classes = { "HUNTER" }, prevAny = { 8153 }, giver = { 8405 }, turnin = { 8405 }, o = "juego" }
  t[8232] = { name = { es = "El draco verde", en = "The Green Drake" }, lvl = 52, req = 50, classes = { "HUNTER" }, prevAny = { 8231 }, giver = { 8405 }, turnin = { 8405 }, items = { 19991, 19992, 20083 }, o = "juego" }
  t[8233] = { name = { es = "Un pedido sencillo", en = "A Simple Request" }, lvl = 52, req = 50, next = 8234, classes = { "ROGUE" }, giver = { 918, 3328, 4163, 4583, 5165, 5167 }, turnin = { 6768 }, o = "juego" }
  t[8234] = { name = { es = "Bolsa azur sellada", en = "Sealed Azure Bag" }, lvl = 52, req = 50, next = 8235, classes = { "ROGUE" }, giver = { 6768 }, turnin = { 8379 }, o = "juego" }
  t[8235] = { name = { es = "Los fragmentos codificados", en = "Encoded Fragments" }, lvl = 52, req = 50, next = 8236, classes = { "ROGUE" }, prevAny = { 8234 }, giver = { 8379 }, turnin = { 8379 }, o = "juego" }
  t[8236] = { name = { es = "La llave azur", en = "The Azure Key" }, lvl = 52, req = 50, classes = { "ROGUE" }, prevAny = { 8235 }, giver = { 8379 }, turnin = { 6768 }, items = { 19982, 19984, 20255 }, o = "juego" }
  t[8249] = { name = { es = "Se necesitan cajas de trastos" }, o = "juego" }
  t[8250] = { name = { es = "Pura magia", en = "Magecraft" }, lvl = 52, req = 50, classes = { "MAGE" }, giver = { 331, 3047, 4567, 7311, 7312 }, turnin = { 8395 }, o = "juego" }
  t[8251] = { name = { es = "El polvo mágico", en = "Magic Dust" }, lvl = 52, req = 50, next = 8252, classes = { "MAGE" }, giver = { 8379 }, turnin = { 8379 }, o = "juego" }
  t[8252] = { name = { es = "El coral de las sirenas", en = "The Siren's Coral" }, lvl = 52, req = 50, next = 8253, classes = { "MAGE" }, prevAny = { 8251 }, giver = { 8379 }, turnin = { 8379 }, o = "juego" }
  t[8253] = { name = { es = "Destruye a Morphaz", en = "Destroy Morphaz" }, lvl = 52, req = 50, classes = { "MAGE" }, prevAny = { 8252 }, giver = { 8379 }, turnin = { 8379 }, items = { 20035, 20036, 20037 }, o = "juego" }
  t[8254] = { name = { es = "Ayuda a Cenarion", en = "Cenarion Aid" }, lvl = 52, req = 50, next = 8255, classes = { "PRIEST" }, giver = { 3045, 5489, 6018, 11406 }, turnin = { 8405 }, o = "juego" }
  t[8255] = { name = { es = "Los corceles Pezuñamusgo", en = "Of Coursers We Know" }, lvl = 52, req = 50, next = 8256, classes = { "PRIEST" }, prevAny = { 8254 }, giver = { 8405 }, turnin = { 8405 }, o = "juego" }
  t[8256] = { name = { es = "El icor de los no-muertos", en = "The Ichor of Undeath" }, lvl = 52, req = 50, next = 8257, classes = { "PRIEST" }, prevAny = { 8255 }, giver = { 8405 }, turnin = { 8405 }, o = "juego" }
  t[8257] = { name = { es = "La sangre de Morphaz", en = "Blood of Morphaz" }, lvl = 52, req = 50, classes = { "PRIEST" }, prevAny = { 8256 }, giver = { 8405 }, turnin = { 10922 }, items = { 19990, 20006, 20082 }, o = "questie" }
  t[8258] = { name = { es = "La amenaza de Atracoscuro" }, o = "juego" }
  t[8259] = { name = { es = "Una digna recompensa" }, o = "juego" }
  t[8266] = { name = { es = "Galón de sacrificio" }, lvl = 60, o = "juego" }
  t[8268] = { name = { es = "Galón de sacrificio" }, lvl = 60, o = "juego" }
  t[8271] = { name = { en = "Hero of the Stormpike", es = "Héroe de Pico Tormenta" }, req = 51, lvl = 60, races = { 1, 3, 4, 7, 95 }, giver = { 13816 }, turnin = { 13816 }, prevAny = { 7141 }, weapons = { { id = 19106, classes = 1031, name = { es = "Lanza con punta de hielo", en = "Ice Barbed Spear" } }, { id = 19107, classes = 13, name = { es = "Buscasangre", en = "Bloodseeker" } }, { id = 19108, classes = 400, name = { es = "Varita de Frío cortante", en = "Wand of Biting Cold" } }, { id = 20648, classes = 1115, name = { es = "Martillo forjado en frío", en = "Cold Forged Hammer" } } }, o = "questie" }
  t[8272] = { name = { en = "Hero of the Frostwolf", es = "Héroe de los Lobo Gélido" }, req = 51, lvl = 60, races = { 2, 5, 6, 8, 96 }, giver = { 13817 }, turnin = { 13817 }, prevAny = { 7142 }, weapons = { { id = 19106, classes = 1031, name = { es = "Lanza con punta de hielo", en = "Ice Barbed Spear" } }, { id = 19107, classes = 13, name = { es = "Buscasangre", en = "Bloodseeker" } }, { id = 19108, classes = 400, name = { es = "Varita de Frío cortante", en = "Wand of Biting Cold" } }, { id = 20648, classes = 1115, name = { es = "Martillo forjado en frío", en = "Cold Forged Hammer" } } }, o = "questie" }
  t[8372] = { name = { es = "Lucha por Garganta Grito de Guerra" }, o = "juego" }
  t[8410] = { name = { es = "Maestría elemental", en = "Elemental Mastery" }, lvl = 50, req = 50, next = 8412, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, excl = { 8411 }, giver = { 3032, 13417 }, turnin = { 6176 }, o = "juego" }
  t[8411] = { name = { es = "Dominar los elementos", en = "Mastering the Elements" }, lvl = 50, req = 50, next = 8412, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, excl = { 8410 }, giver = { 6176 }, turnin = { 6176 }, o = "juego" }
  t[8412] = { name = { es = "Tótem espiritual", en = "Spirit Totem" }, lvl = 52, req = 50, next = 8413, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 8410, 8411 }, giver = { 6176 }, turnin = { 6176 }, o = "juego" }
  t[8413] = { name = { es = "Vudú", en = "Da Voodoo" }, lvl = 52, req = 50, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 8412 }, giver = { 6176 }, turnin = { 6176 }, items = { 20369, 20503, 20556 }, o = "juego" }
  t[8414] = { name = { es = "Expulsión de los demonios", en = "Dispelling Evil" }, lvl = 52, req = 50, next = 8416, classes = { "PALADIN" }, races = { 1, 3 }, giver = { 10838 }, turnin = { 1854 }, o = "juego" }
  t[8415] = { name = { es = "Alto del Orvallo", en = "Chillwind Point" }, lvl = 52, req = 50, next = 8414, classes = { "PALADIN" }, races = { 1, 3 }, giver = { 928, 5149 }, turnin = { 10838 }, o = "juego" }
  t[8416] = { name = { es = "Piedras inertes de la Plaga", en = "Inert Scourgestones" }, lvl = 52, req = 50, next = 8418, classes = { "PALADIN" }, races = { 1, 3 }, prevAny = { 8414 }, giver = { 1854 }, turnin = { 10838 }, o = "juego" }
  t[8417] = { name = { es = "Un espíritu afligido", en = "A Troubled Spirit" }, lvl = 50, req = 50, next = 8423, classes = { "WARRIOR" }, giver = { 3041, 3354, 4593, 5113, 5479, 7315 }, turnin = { 7572 }, o = "juego" }
  t[8418] = { name = { es = "La forja de la piedra del poderío", en = "Forging the Mightstone" }, lvl = 52, req = 50, classes = { "PALADIN" }, races = { 1, 3 }, prevAny = { 8416 }, giver = { 10838 }, turnin = { 10838 }, items = { 20504, 20505, 20512, 20620 }, o = "juego" }
  t[8419] = { name = { es = "Pedido de un diablillo", en = "An Imp's Request" }, lvl = 52, req = 50, next = 8421, classes = { "WARLOCK" }, excl = { 8420 }, giver = { 461, 3326, 4563, 5172 }, turnin = { 14470 }, o = "juego" }
  t[8420] = { name = { es = "Caliente y picante", en = "Hot and Itchy" }, lvl = 52, req = 50, next = 8421, classes = { "WARLOCK" }, excl = { 8419 }, giver = { 14470 }, turnin = { 14470 }, o = "juego" }
  t[8421] = { name = { es = "La mercancía equivocada", en = "The Wrong Stuff" }, lvl = 52, req = 50, next = 8422, classes = { "WARLOCK" }, prevAny = { 8419, 8420 }, giver = { 14470 }, turnin = { 14470 }, o = "juego" }
  t[8422] = { name = { es = "Plumas de trol", en = "Trolls of a Feather" }, lvl = 52, req = 50, classes = { "WARLOCK" }, prevAny = { 8421 }, giver = { 14470 }, turnin = { 14470 }, items = { 20530, 20534, 20536 }, o = "juego" }
  t[8423] = { name = { es = "Parentesco guerrero", en = "Warrior Kinship" }, lvl = 52, req = 50, next = 8424, classes = { "WARRIOR" }, giver = { 7572 }, turnin = { 7572 }, o = "juego" }
  t[8424] = { name = { es = "La guerra contra los Sombra Jurada", en = "War on the Shadowsworn" }, lvl = 52, req = 50, next = 8425, classes = { "WARRIOR" }, prevAny = { 8423 }, giver = { 7572 }, turnin = { 7572 }, o = "juego" }
  t[8425] = { name = { es = "Plumas Vudú", en = "Voodoo Feathers" }, lvl = 52, req = 50, classes = { "WARRIOR" }, prevAny = { 8424 }, giver = { 7572 }, turnin = { 7572 }, items = { 20130, 20517, 20521 }, o = "juego" }
  t[8530] = { name = { es = "¡La Alianza necesita piedras nuclearias abrasadas!" }, lvl = 60, o = "juego" }
  t[8558] = { name = { en = "Sickle of Unyielding Strength", es = "La hoz de fuerza implacable" }, req = 60, lvl = 60, classes = { "WARRIOR" }, giver = { 15499 }, turnin = { 15499 }, weapons = { { id = 21392, classes = 1, name = { es = "Hoz de fuerza implacable", en = "Sickle of Unyielding Strength" } } }, o = "questie" }
  t[8573] = { name = { en = "Champion's Battlegear", es = "Equipamiento de Campeón" }, req = 60, lvl = 60, giver = { 15176 }, turnin = { 15176 }, prevAny = { 8800 }, weapons = { { id = 21188, classes = 1091, name = { es = "Puño de Cenario", en = "Fist of Cenarius" } } }, o = "questie" }
  t[8617] = { name = { es = "¡La Horda necesita piedras nuclearias abrasadas!" }, lvl = 60, o = "juego" }
  t[8705] = { name = { en = "Gavel of Infinite Wisdom", es = "El mazo de infinita sabiduría" }, req = 60, lvl = 60, classes = { "PRIEST" }, giver = { 15499 }, turnin = { 15499 }, weapons = { { id = 21410, classes = 16, name = { es = "Mazo de Infinita Sabiduría", en = "Gavel of Infinite Wisdom" } } }, o = "questie" }
  t[8706] = { name = { en = "Hammer of the Gathering Storm", es = "El martillo de la tormenta inminente" }, req = 60, lvl = 60, races = { 2, 5, 6, 8, 96 }, classes = { "SHAMAN" }, giver = { 15499 }, turnin = { 15499 }, weapons = { { id = 21398, classes = 64, name = { es = "Martillo de la tormenta inminente", en = "Hammer of the Gathering Storm" } } }, o = "questie" }
  t[8707] = { name = { en = "Blade of Vaulted Secrets", es = "La espada de secretos oscuros" }, req = 60, lvl = 60, classes = { "MAGE" }, giver = { 15499 }, turnin = { 15499 }, weapons = { { id = 21413, classes = 128, name = { es = "Hoja de secretos oscuros", en = "Blade of Vaulted Secrets" } } }, o = "questie" }
  t[8708] = { name = { en = "Mace of Unending Life", es = "La maza de vida inagotable" }, req = 60, lvl = 60, classes = { "DRUID" }, giver = { 15499 }, turnin = { 15499 }, weapons = { { id = 21407, classes = 1024, name = { es = "Maza de vida inagotable", en = "Mace of Unending Life" } } }, o = "questie" }
  t[8709] = { name = { en = "Dagger of Veiled Shadows", es = "La daga de las sombras ocultas" }, req = 60, lvl = 60, classes = { "ROGUE" }, giver = { 15499 }, turnin = { 15499 }, weapons = { { id = 21404, classes = 8, name = { es = "Daga de las Sombras Ocultas", en = "Dagger of Veiled Shadows" } } }, o = "questie" }
  t[8710] = { name = { en = "Kris of Unspoken Names", es = "El kris de los nombres prohibidos" }, req = 60, lvl = 60, classes = { "WARLOCK" }, giver = { 15499 }, turnin = { 15499 }, weapons = { { id = 21416, classes = 256, name = { es = "Puñal hindú de nombres prohibidos", en = "Kris of Unspoken Names" } } }, o = "questie" }
  t[8711] = { name = { en = "Blade of Eternal Justice", es = "La espada de justicia eterna" }, req = 60, lvl = 60, races = { 1, 3, 4, 7, 95 }, classes = { "PALADIN" }, giver = { 15499 }, turnin = { 15499 }, weapons = { { id = 21395, classes = 2, name = { es = "Hoja de Justicia eterna", en = "Blade of Eternal Justice" } } }, o = "questie" }
  t[8712] = { name = { en = "Scythe of the Unseen Path", es = "La guadaña de la Senda Oculta" }, req = 60, lvl = 60, classes = { "HUNTER" }, giver = { 15499 }, turnin = { 15499 }, weapons = { { id = 21401, classes = 4, name = { es = "Hacha de la Senda Oculta", en = "Scythe of the Unseen Path" } } }, o = "questie" }
  t[8745] = { name = { en = "Treasure of the Timeless One", es = "El tesoro del Atemporal" }, req = 60, lvl = 60, giver = { 15693 }, turnin = { 15693 }, prevAny = { 8742 }, weapons = { { id = 21520, classes = 399, name = { es = "Legado de Cresta Cuervo", en = "Ravencrest's Legacy" } }, { id = 21521, classes = 399, name = { es = "Espada rúnica de los rojos", en = "Runesword of the Red" } }, { id = 21522, classes = 1501, name = { es = "Pena de Cantosombrío", en = "Shadowsong's Sorrow" } }, { id = 21523, classes = 1501, name = { es = "Colmillo de Korialstrasz", en = "Fang of Korialstrasz" } } }, o = "questie" }
  t[8789] = { name = { en = "Imperial Qiraji Armaments", es = "Armamentos imperiales qiraji" }, req = 60, lvl = 60, giver = { 15380 }, turnin = { 15380 }, weapons = { { id = 21242, classes = 79, name = { es = "Hacha de guerra Qiraji bendita", en = "Blessed Qiraji War Axe" } }, { id = 21244, classes = 1501, name = { es = "Pugio Qiraji bendito", en = "Blessed Qiraji Pugio" } }, { id = 21272, classes = 13, name = { es = "Mosquete Qiraji bendito", en = "Blessed Qiraji Musket" } } }, o = "questie" }
  t[8790] = { name = { en = "Imperial Qiraji Regalia", es = "Regalos imperiales Qiraji" }, req = 60, lvl = 60, giver = { 15378 }, turnin = { 15378 }, weapons = { { id = 21268, classes = 1115, name = { es = "Martillo de guerra Qiraji bendito", en = "Blessed Qiraji War Hammer" } }, { id = 21273, classes = 1493, name = { es = "Bastón de acólito Qiraji bendito", en = "Blessed Qiraji Acolyte Staff" } }, { id = 21275, classes = 1493, name = { es = "Bastón de augur Qiraji bendito", en = "Blessed Qiraji Augur Staff" } } }, o = "questie" }
  t[8905] = { name = { es = "Una propuesta seria", en = "An Earnest Proposition" }, lvl = 60, req = 58, next = 8922, classes = { "DRUID" }, races = { 1, 3, 4, 7, 95 }, giver = { 16013 }, turnin = { 16013 }, items = { 22108 }, best = 3, o = "juego" }
  t[8906] = { name = { es = "Una propuesta seria", en = "An Earnest Proposition" }, lvl = 60, req = 58, next = 8922, classes = { "HUNTER" }, races = { 1, 3, 4, 7, 95 }, giver = { 16013 }, turnin = { 16013 }, items = { 22011 }, best = 3, o = "juego" }
  t[8907] = { name = { es = "Una propuesta seria", en = "An Earnest Proposition" }, lvl = 60, req = 58, next = 8922, classes = { "MAGE" }, races = { 1, 3, 4, 7, 95 }, giver = { 16013 }, turnin = { 16013 }, items = { 22063 }, best = 3, o = "juego" }
  t[8908] = { name = { es = "Una propuesta seria", en = "An Earnest Proposition" }, lvl = 60, req = 58, next = 8922, classes = { "PALADIN" }, races = { 1, 3, 4, 7, 95 }, giver = { 16013 }, turnin = { 16013 }, items = { 22088 }, best = 3, o = "juego" }
  t[8909] = { name = { es = "Una propuesta seria", en = "An Earnest Proposition" }, lvl = 60, req = 58, next = 8922, classes = { "PRIEST" }, races = { 1, 3, 4, 7, 95 }, giver = { 16013 }, turnin = { 16013 }, items = { 22079 }, best = 3, o = "juego" }
  t[8910] = { name = { es = "Una propuesta seria", en = "An Earnest Proposition" }, lvl = 60, req = 58, next = 8922, classes = { "ROGUE" }, races = { 1, 3, 4, 7, 95 }, giver = { 16013 }, turnin = { 16013 }, items = { 22004 }, best = 3, o = "juego" }
  t[8911] = { name = { es = "Una propuesta seria", en = "An Earnest Proposition" }, lvl = 60, req = 58, next = 8922, classes = { "WARLOCK" }, races = { 1, 3, 4, 7, 95 }, giver = { 16013 }, turnin = { 16013 }, items = { 22071 }, best = 3, o = "juego" }
  t[8912] = { name = { es = "Una propuesta seria", en = "An Earnest Proposition" }, lvl = 60, req = 58, next = 8922, classes = { "WARRIOR" }, races = { 1, 3, 4, 7, 95 }, giver = { 16013 }, turnin = { 16013 }, items = { 21996 }, best = 3, o = "juego" }
  t[8913] = { name = { es = "Una propuesta seria", en = "An Earnest Proposition" }, lvl = 60, req = 58, next = 8923, classes = { "DRUID" }, races = { 2, 5, 6, 8, 96 }, giver = { 16012 }, turnin = { 16012 }, items = { 22108 }, best = 3, o = "juego" }
  t[8914] = { name = { es = "Una propuesta seria", en = "An Earnest Proposition" }, lvl = 60, req = 58, next = 8923, classes = { "HUNTER" }, races = { 2, 5, 6, 8, 96 }, giver = { 16012 }, turnin = { 16012 }, items = { 22011 }, best = 3, o = "juego" }
  t[8915] = { name = { es = "Una propuesta seria", en = "An Earnest Proposition" }, lvl = 60, req = 58, next = 8923, classes = { "MAGE" }, races = { 2, 5, 6, 8, 96 }, giver = { 16012 }, turnin = { 16012 }, items = { 22063 }, best = 3, o = "juego" }
  t[8916] = { name = { es = "Una propuesta seria", en = "An Earnest Proposition" }, lvl = 60, req = 58, next = 8923, classes = { "PRIEST" }, races = { 2, 5, 6, 8, 96 }, giver = { 16012 }, turnin = { 16012 }, items = { 22079 }, best = 3, o = "juego" }
  t[8917] = { name = { es = "Una propuesta seria", en = "An Earnest Proposition" }, lvl = 60, req = 58, next = 8923, classes = { "ROGUE" }, races = { 2, 5, 6, 8, 96 }, giver = { 16012 }, turnin = { 16012 }, items = { 22004 }, best = 3, o = "juego" }
  t[8918] = { name = { es = "Una propuesta seria", en = "An Earnest Proposition" }, lvl = 60, req = 58, next = 8923, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, giver = { 16012 }, turnin = { 16012 }, items = { 22095 }, best = 3, o = "juego" }
  t[8919] = { name = { es = "Una propuesta seria", en = "An Earnest Proposition" }, lvl = 60, req = 58, next = 8923, classes = { "WARLOCK" }, races = { 2, 5, 6, 8, 96 }, giver = { 16012 }, turnin = { 16012 }, items = { 22071 }, best = 3, o = "juego" }
  t[8920] = { name = { es = "Una propuesta seria", en = "An Earnest Proposition" }, lvl = 60, req = 58, next = 8923, classes = { "WARRIOR" }, races = { 2, 5, 6, 8, 96 }, giver = { 16012 }, turnin = { 16012 }, items = { 21996 }, best = 3, o = "juego" }
  t[8921] = { name = { es = "El destilador ectoplásmico", en = "The Ectoplasmic Distiller" }, lvl = 60, req = 58, next = 8924, prevAny = { 8922, 8923 }, giver = { 16014 }, turnin = { 16014 }, items = { 22320 }, o = "juego" }
  t[8922] = { name = { es = "Un artefacto sobrenatural", en = "A Supernatural Device" }, lvl = 60, req = 58, next = 8921, races = { 1, 3, 4, 7, 95 }, prevAny = { 8905, 8906, 8907, 8908, 8909, 8910, 8911, 8912 }, giver = { 16013, 230319 }, turnin = { 16014 }, o = "juego" }
  t[8923] = { name = { es = "Un artefacto sobrenatural", en = "A Supernatural Device" }, lvl = 60, req = 58, next = 8921, races = { 2, 5, 6, 8, 96 }, prevAny = { 8913, 8914, 8915, 8916, 8917, 8918, 8919, 8920 }, giver = { 16012, 230317 }, turnin = { 16014 }, o = "questie" }
  t[8924] = { name = { es = "Caza de ectoplasmas", en = "Hunting for Ectoplasm" }, lvl = 60, req = 58, next = 8925, prevAny = { 8921 }, giver = { 16014 }, turnin = { 16014 }, o = "juego" }
  t[8925] = { name = { es = "Fuente de energía portátil", en = "A Portable Power Source" }, lvl = 60, req = 58, next = 8928, prevAny = { 8924 }, giver = { 16014 }, turnin = { 16014 }, o = "questie" }
  t[8926] = { name = { es = "Una compensación justa", en = "Just Compensation" }, lvl = 60, req = 58, next = 8929, classes = { "DRUID" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 8977 }, giver = { 16013 }, turnin = { 16013 }, items = { 22106, 22110 }, best = 4, o = "questie" }
  t[8927] = { name = { es = "Una compensación justa", en = "Just Compensation" }, lvl = 60, req = 58, next = 8930, classes = { "DRUID" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 8978 }, giver = { 16012 }, turnin = { 16012 }, items = { 22106, 22110 }, best = 4, o = "questie" }
  t[8928] = { name = { es = "Un mercader sospechoso", en = "A Shifty Merchant" }, lvl = 60, req = 58, prevAny = { 8925 }, giver = { 16014 }, turnin = { 16014 }, o = "juego" }
  t[8929] = { name = { es = "Buscando a Anthion", en = "In Search of Anthion" }, lvl = 60, req = 58, next = 8945, races = { 1, 3, 4, 7, 95 }, prevAny = { 8926, 8931, 8932, 8933, 8934, 8935, 8936, 8937 }, giver = { 16013, 230319 }, turnin = { 16016 }, o = "questie" }
  t[8930] = { name = { es = "Buscando a Anthion", en = "In Search of Anthion" }, lvl = 60, req = 58, next = 8945, races = { 2, 5, 6, 8, 96 }, prevAny = { 8927, 8938, 8939, 8940, 8941, 8942, 8943, 8944 }, giver = { 16012, 230317 }, turnin = { 16016 }, o = "questie" }
  t[8931] = { name = { es = "Una compensación justa", en = "Just Compensation" }, lvl = 60, req = 58, next = 8929, classes = { "HUNTER" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 8977 }, giver = { 16013 }, turnin = { 16013 }, items = { 22010, 22015 }, best = 4, o = "questie" }
  t[8932] = { name = { es = "Una compensación justa", en = "Just Compensation" }, lvl = 60, req = 58, next = 8929, classes = { "MAGE" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 8977 }, giver = { 16013 }, turnin = { 16013 }, items = { 22062, 22066 }, best = 4, o = "questie" }
  t[8933] = { name = { es = "Una compensación justa", en = "Just Compensation" }, lvl = 60, req = 58, next = 8929, classes = { "PALADIN" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 8977 }, giver = { 16013 }, turnin = { 16013 }, items = { 22086, 22090 }, best = 4, o = "questie" }
  t[8934] = { name = { es = "Una compensación justa", en = "Just Compensation" }, lvl = 60, req = 58, next = 8929, classes = { "PRIEST" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 8977 }, giver = { 16013 }, turnin = { 16013 }, items = { 22078, 22081 }, best = 4, o = "questie" }
  t[8935] = { name = { es = "Una compensación justa", en = "Just Compensation" }, lvl = 60, req = 58, next = 8929, classes = { "ROGUE" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 8977 }, giver = { 16013 }, turnin = { 16013 }, items = { 22002, 22006 }, best = 4, o = "juego" }
  t[8936] = { name = { es = "Una compensación justa", en = "Just Compensation" }, lvl = 60, req = 58, next = 8929, classes = { "WARLOCK" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 8977 }, giver = { 16013 }, turnin = { 16013 }, items = { 22070, 22077 }, best = 4, o = "questie" }
  t[8937] = { name = { es = "Una compensación justa", en = "Just Compensation" }, lvl = 60, req = 58, next = 8929, classes = { "WARRIOR" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 8977 }, giver = { 16013 }, turnin = { 16013 }, items = { 21994, 21998 }, best = 4, o = "juego" }
  t[8938] = { name = { es = "Una compensación justa", en = "Just Compensation" }, lvl = 60, req = 58, next = 8930, classes = { "HUNTER" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 8978 }, giver = { 16012 }, turnin = { 16012 }, items = { 22010, 22015 }, best = 4, o = "questie" }
  t[8939] = { name = { es = "Una compensación justa", en = "Just Compensation" }, lvl = 60, req = 58, next = 8930, classes = { "MAGE" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 8978 }, giver = { 16012 }, turnin = { 16012 }, items = { 22062, 22066 }, best = 4, o = "questie" }
  t[8940] = { name = { es = "Una compensación justa", en = "Just Compensation" }, lvl = 60, req = 58, next = 8930, classes = { "PRIEST" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 8978 }, giver = { 16012 }, turnin = { 16012 }, items = { 22078, 22081 }, best = 4, o = "questie" }
  t[8941] = { name = { es = "Una compensación justa", en = "Just Compensation" }, lvl = 60, req = 58, next = 8930, classes = { "ROGUE" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 8978 }, giver = { 16012 }, turnin = { 16012 }, items = { 22002, 22006 }, best = 4, o = "juego" }
  t[8942] = { name = { es = "Una compensación justa", en = "Just Compensation" }, lvl = 60, req = 58, next = 8930, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 8978 }, giver = { 16012 }, turnin = { 16012 }, items = { 22098, 22099 }, best = 4, o = "questie" }
  t[8943] = { name = { es = "Una compensación justa", en = "Just Compensation" }, lvl = 60, req = 58, next = 8930, classes = { "WARLOCK" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 8978 }, giver = { 16012 }, turnin = { 16012 }, items = { 22070, 22077 }, best = 4, o = "questie" }
  t[8944] = { name = { es = "Una compensación justa", en = "Just Compensation" }, lvl = 60, req = 58, next = 8930, classes = { "WARRIOR" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 8978 }, giver = { 16012 }, turnin = { 16012 }, items = { 21994, 21998 }, best = 4, o = "questie" }
  t[8945] = { giver = { 16016 }, name = { es = "La súplica de un muerto", en = "Dead Man's Plea" }, lvl = 60, req = 58, next = 8946, prevAny = { 8929, 8930 }, turnin = { 16031 }, items = { 22137 }, o = "questie" }
  t[8962] = { name = { es = "Componentes importantes" }, o = "juego" }
  t[8963] = { name = { es = "Componentes importantes" }, o = "juego" }
  t[8964] = { name = { es = "Componentes importantes" }, o = "juego" }
  t[8968] = { name = { es = "La parte izquierda del amuleto de Lord Valthalak" }, o = "juego" }
  t[8977] = { name = { es = "Regresa junto a Deliana", en = "Return to Deliana" }, lvl = 60, req = 58, races = { 1, 3, 4, 7, 95 }, prevAny = { 8928 }, giver = { 16014 }, turnin = { 16013, 230319 }, o = "questie" }
  t[8978] = { name = { es = "Vuelve con Mokvar", en = "Return to Mokvar" }, lvl = 60, req = 58, races = { 2, 5, 6, 8, 96 }, prevAny = { 8928 }, giver = { 16014 }, turnin = { 16012, 230317 }, o = "questie" }
  t[8985] = { name = { es = "Más componentes importantes" }, o = "juego" }
  t[8990] = { name = { es = "La parte derecha del amuleto de Lord Valthalak" }, o = "juego" }
  t[9023] = { name = { en = "The Perfect Poison", es = "El veneno perfecto" }, req = 60, lvl = 60, giver = { 16091 }, turnin = { 16091 }, weapons = { { id = 22347, classes = 13, name = { es = "Repetidor de recarga de Fahrad", en = "Fahrad's Reloading Repeater" } }, { id = 22348, classes = 1091, name = { es = "Prima de Condemulus", en = "Doomulus Prime" } }, { id = 22377, classes = 1501, name = { es = "El atizador Truenedera", en = "The Thunderwood Poker" } }, { id = 22378, classes = 399, name = { es = "Rebanadora Ravenholdt", en = "Ravenholdt Slicer" } } }, o = "questie" }
  t[9051] = { name = { es = "Prueba de toxicidad", en = "Toxic Test" }, lvl = 52, req = 50, next = 9053, classes = { "DRUID" }, prevAny = { 9052 }, giver = { 9619 }, turnin = { 9619 }, o = "juego" }
  t[9052] = { name = { es = "Veneno de pétalo de sangre", en = "Bloodpetal Poison" }, lvl = 52, req = 50, next = 9051, classes = { "DRUID" }, giver = { 9619 }, turnin = { 9619 }, items = { 13446 }, o = "juego" }
  t[9053] = { name = { es = "Un ingrediente mejor", en = "A Better Ingredient" }, lvl = 52, req = 50, classes = { "DRUID" }, prevAny = { 9051 }, giver = { 9619 }, turnin = { 9619 }, items = { 22272, 22274, 22458 }, o = "juego" }
  t[9063] = { name = { es = "Torwa Abrecaminos", en = "Torwa Pathfinder" }, lvl = 52, req = 50, next = 9052, classes = { "DRUID" }, giver = { 3033, 4217, 5505, 12042 }, turnin = { 9619 }, o = "juego" }
  t[9065] = { name = { es = "La misión \"Chow\" (123)aa" }, lvl = 4, o = "juego" }
  t[9221] = { name = { en = "Superior Armaments of Battle - Friend of the Dawn", es = "Armamento superior de batalla: amistoso con El Alba" }, req = 55, lvl = 60, giver = { 11536 }, turnin = { 11536 }, bag = 18, weapons = { { id = 22688, classes = 1501, name = { es = "Último recurso de Verimonde", en = "Verimonde's Last Resort" } } }, o = "questie" }
  t[9222] = { name = { en = "Epic Armaments of Battle - Friend of the Dawn", es = "Armamento épico de batalla: amistoso con El Alba" }, req = 55, lvl = 60, giver = { 11536 }, turnin = { 11536 }, weapons = { { id = 22656, classes = 13, name = { es = "El purificador", en = "The Purifier" } } }, o = "questie" }
  t[9223] = { name = { en = "Superior Armaments of Battle - Honored Amongst the Dawn", es = "Armamento superior de batalla: honorable con El Alba" }, req = 55, lvl = 60, giver = { 11536 }, turnin = { 11536 }, bag = 18, weapons = { { id = 22688, classes = 1501, name = { es = "Último recurso de Verimonde", en = "Verimonde's Last Resort" } } }, o = "questie" }
  t[9224] = { name = { en = "Epic Armaments of Battle - Honored Amongst the Dawn", es = "Armamento épico de batalla: honorable con El Alba" }, req = 55, lvl = 60, giver = { 11536 }, turnin = { 11536 }, weapons = { { id = 22656, classes = 13, name = { es = "El purificador", en = "The Purifier" } } }, o = "questie" }
  t[9225] = { name = { en = "Epic Armaments of Battle - Revered Amongst the Dawn", es = "Armamento épico de batalla: venerado con El Alba" }, req = 55, lvl = 60, giver = { 11536 }, turnin = { 11536 }, weapons = { { id = 22656, classes = 13, name = { es = "El purificador", en = "The Purifier" } } }, o = "questie" }
  t[9226] = { name = { en = "Superior Armaments of Battle - Revered Amongst the Dawn", es = "Armamento superior de batalla: venerado con El Alba" }, req = 55, lvl = 60, giver = { 11536 }, turnin = { 11536 }, bag = 18, weapons = { { id = 22688, classes = 1501, name = { es = "Último recurso de Verimonde", en = "Verimonde's Last Resort" } } }, o = "questie" }
  t[9227] = { name = { en = "Superior Armaments of Battle - Exalted Amongst the Dawn", es = "Armamento superior de batalla: exaltado con El Alba" }, req = 55, lvl = 60, giver = { 11536 }, turnin = { 11536 }, bag = 18, weapons = { { id = 22688, classes = 1501, name = { es = "Último recurso de Verimonde", en = "Verimonde's Last Resort" } } }, o = "questie" }
  t[9228] = { name = { en = "Epic Armaments of Battle - Exalted Amongst the Dawn", es = "Armamento épico de batalla: exaltado con El Alba" }, req = 55, lvl = 60, giver = { 11536 }, turnin = { 11536 }, weapons = { { id = 22656, classes = 13, name = { es = "El purificador", en = "The Purifier" } } }, o = "questie" }
  t[9257] = { name = { en = "Atiesh, Greatstaff of the Guardian", es = "Atiesh, el gran báculo del guardián" }, req = 60, lvl = 60, classes = { "PRIEST" }, giver = { 15192 }, turnin = { 15192 }, prevAny = { 9251 }, excl = { 9269, 9270, 9271 }, weapons = { { id = 22631, classes = 1493, name = { es = "Atiesh, gran báculo del Guardián", en = "Atiesh, Greatstaff of the Guardian" } } }, o = "questie" }
  t[9269] = { name = { en = "Atiesh, Greatstaff of the Guardian" }, req = 60, lvl = 60, classes = { "DRUID" }, giver = { 15192 }, turnin = { 15192 }, prevAny = { 9251 }, excl = { 9257, 9270, 9271 }, weapons = { { id = 22632, classes = 1493, name = { es = "Atiesh, gran báculo del Guardián", en = "Atiesh, Greatstaff of the Guardian" } } }, o = "questie" }
  t[9270] = { name = { en = "Atiesh, Greatstaff of the Guardian" }, req = 60, lvl = 60, classes = { "MAGE" }, giver = { 15192 }, turnin = { 15192 }, prevAny = { 9251 }, excl = { 9257, 9269, 9271 }, weapons = { { id = 22589, classes = 1493, name = { es = "Atiesh, gran báculo del Guardián", en = "Atiesh, Greatstaff of the Guardian" } } }, o = "questie" }
  t[9271] = { name = { en = "Atiesh, Greatstaff of the Guardian" }, req = 60, lvl = 60, classes = { "WARLOCK" }, giver = { 15192 }, turnin = { 15192 }, prevAny = { 9251 }, excl = { 9257, 9269, 9270 }, weapons = { { id = 22630, classes = 1493, name = { es = "Atiesh, gran báculo del Guardián", en = "Atiesh, Greatstaff of the Guardian" } } }, o = "questie" }
  t[9364] = { name = { es = "Magia fragmentada" }, o = "juego" }
  t[9556] = { name = { es = "Al victori..." }, lvl = 60, o = "juego" }
  t[65593] = { name = { es = "Los corazones de los amantes", en = "Hearts of the Lovers" }, lvl = 20, req = 20, next = 65597, classes = { "WARLOCK" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1472 }, excl = { 1507 }, giver = { 5693 }, turnin = { 5675 }, o = "juego" }
  t[65597] = { name = { es = "El vínculo", en = "The Binding" }, lvl = 20, req = 20, classes = { "WARLOCK" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 65593 }, excl = { 1507 }, giver = { 5675 }, turnin = { 5675 }, o = "juego" }
  t[65601] = { name = { es = "El amor duele", en = "Love Hurts" }, lvl = 20, req = 20, next = 65610, classes = { "WARLOCK" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1507 }, excl = { 1472 }, giver = { 5909 }, turnin = { 3363 }, o = "juego" }
  t[65602] = { name = { es = "¿Qué es el amor?", en = "What Is Love?" }, lvl = 20, req = 20, next = 65603, classes = { "WARLOCK" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 1716 }, giver = { 6244 }, turnin = { 6122 }, o = "juego" }
  t[65603] = { name = { es = "El vínculo", en = "The Binding" }, lvl = 20, req = 20, classes = { "WARLOCK" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 65602 }, giver = { 6122 }, turnin = { 6122 }, o = "juego" }
  t[65604] = { name = { es = "El vínculo", en = "The Binding" }, lvl = 20, req = 20, classes = { "WARLOCK" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 65610 }, excl = { 1472 }, giver = { 5875 }, turnin = { 5875 }, o = "juego" }
  t[65610] = { name = { es = "Ojalá estuvieras aquí", en = "Wish You Were Here" }, lvl = 27, req = 20, next = 65604, classes = { "WARLOCK" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 65601 }, excl = { 1472 }, giver = { 3363 }, turnin = { 5875 }, o = "juego" }
  t[78088] = { name = { es = "Un artefacto extraño", en = "A Strange Artifact" }, lvl = 30, req = 22, next = 78089, classes = { "PALADIN" }, races = { 1, 3, 4, 7, 95 }, giverObj = { 409289 }, turnin = { 3663 }, o = "juego" }
  t[78089] = { name = { es = "Buscar consejo en Ventormenta", en = "Advice From Stormwind" }, lvl = 30, req = 22, next = 78090, classes = { "PALADIN" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 78088 }, giver = { 3663 }, turnin = { 5492 }, o = "juego" }
  t[78090] = { name = { es = "Una segunda opinión", en = "A Second Opinion" }, lvl = 30, req = 22, next = 78091, classes = { "PALADIN" }, races = { 1, 3 }, prevAny = { 78089 }, giver = { 5492 }, turnin = { 5495 }, o = "juego" }
  t[78091] = { name = { es = "Ganarse la sal", en = "Earning Your Salt" }, lvl = 30, req = 22, next = 78092, classes = { "PALADIN" }, races = { 1, 3 }, prevAny = { 78090 }, giver = { 5495 }, turnin = { 5495 }, o = "juego" }
  t[78092] = { name = { es = "Debe ser destruido", en = "It Must Be Destroyed" }, lvl = 30, req = 22, next = 78093, classes = { "PALADIN" }, races = { 1, 3 }, prevAny = { 78091 }, giver = { 5495 }, turninObj = { 409311 }, o = "juego" }
  t[78093] = { name = { es = "Volver con Delgren", en = "Return to Delgren" }, lvl = 30, req = 22, classes = { "PALADIN" }, races = { 1, 3 }, prevAny = { 78092 }, giverObj = { 409315 }, turnin = { 3663 }, items = { 277205 }, best = 3, o = "juego" }
  t[78124] = { name = { es = "El almanaque de Nar'thalas", en = "Nar'thalas Almanac" }, lvl = 20, req = 1, giver = { 211022, 211033 }, giverObj = { 409496 }, turnin = { 211022, 211033 }, items = { 211779 }, o = "juego" }
  t[78127] = { name = { es = "El compendio de Dalaran", en = "The Dalaran Digest" }, lvl = 20, req = 1, giver = { 211022, 211033 }, giverObj = { 409501 }, turnin = { 211022, 211033 }, items = { 211779 }, o = "juego" }
  t[78132] = { name = { es = "El yelmo de matadragones" }, lvl = 25, o = "juego" }
  t[78133] = { name = { es = "El escudo de matadragones" }, lvl = 25, o = "juego" }
  t[78134] = { name = { es = "La lanza de matadragones" }, lvl = 25, o = "juego" }
  t[78142] = { name = { es = "Encantamientos y embelesamientos", en = "Bewitchments and Glamours" }, lvl = 20, xp = 160, turnin = { 211033 }, req = 1, giver = { 211022, 211033 }, giverObj = { 409562 }, items = { 211779 }, o = "juego" }
  t[78143] = { name = { es = "Secretos de los soñadores", en = "Secrets of the Dreamers" }, lvl = 20, req = 1, giver = { 211022, 211033 }, giverObj = { 409692 }, turnin = { 211022, 211033 }, items = { 211779 }, o = "juego" }
  t[78145] = { name = { es = "El manual de sistemas arcánicos", en = "Arcanic Systems Manual" }, lvl = 20, req = 1, giver = { 211022, 211033 }, giverObj = { 409700 }, turnin = { 211022, 211033 }, items = { 211779 }, o = "juego" }
  t[78146] = { name = { es = "Los pergaminos de Goaz", en = "Goaz Scrolls" }, lvl = 20, req = 1, giver = { 211022, 211033 }, giverObj = { 409717 }, turnin = { 211022, 211033 }, items = { 211779 }, o = "juego" }
  t[78147] = { name = { es = "Crímenes contra la anatomía", en = "Crimes Against Anatomy" }, lvl = 20, req = 1, giver = { 211022, 211033 }, giverObj = { 409735 }, turnin = { 211022, 211033 }, items = { 211779 }, o = "juego" }
  t[78148] = { name = { es = "Runas de los reyes hechiceros", en = "Runes of the Sorcerer-Kings" }, lvl = 20, req = 1, giver = { 211022, 211033 }, giverObj = { 409731 }, turnin = { 211022, 211033 }, items = { 211779 }, o = "juego" }
  t[78149] = { name = { es = "La furia de la tierra", en = "Fury of the Land" }, lvl = 20, req = 1, giver = { 211022, 211033 }, giverObj = { 409711 }, turnin = { 211022, 211033 }, items = { 211779 }, o = "juego" }
  t[78150] = { name = { es = "Un amigo de la biblioteca", en = "Friend of the Library" }, lvl = 20, req = 1, giver = { 211022, 211033 }, turnin = { 211022, 211033 }, items = { 277203, 277204 }, o = "juego" }
  t[78261] = { name = { es = "El Cuerno de Xelthos", en = "The Horn of Xelthos" }, lvl = 23, req = 1, next = 78307, classes = { "ROGUE" }, giverObj = { 410369 }, turninObj = { 410369 }, o = "juego" }
  t[78270] = { name = { es = "Las ganzúas goblin", en = "Goblin Lockpicks" }, lvl = 23, req = 1, classes = { "ROGUE" }, giver = { 4086 }, turnin = { 4086 }, items = { 210186 }, o = "juego" }
  t[78307] = { name = { es = "El Cuerno de Xelthos", en = "The Horn of Xelthos" }, lvl = 23, req = 1, next = 78676, classes = { "ROGUE" }, prevAny = { 78261 }, giverObj = { 410369 }, turninObj = { 410369 }, items = { 203994, 277210 }, best = 3, o = "juego" }
  t[78676] = { name = { es = "El ojo de Bhossca", en = "The Eye of Bhossca" }, lvl = 35, req = 25, next = 78699, classes = { "ROGUE" }, prevAny = { 78307 }, giverObj = { 410369 }, turninObj = { 410369 }, o = "juego" }
  t[78699] = { name = { es = "El Ojo de Bhossca", en = "The Eye of Bhossca" }, lvl = 35, req = 25, classes = { "ROGUE" }, prevAny = { 78676 }, giverObj = { 410369 }, turninObj = { 410369 }, items = { 277246 }, best = 3, weapons = { { id = 277246, classes = 8, name = { es = "Hoja adornada con rubíes", en = "Ruby-Adorned Blade" } } }, o = "juego" }
  t[78823] = { name = { es = "El terror de los cielos del desierto" }, lvl = 40, o = "juego" }
  t[78830] = { name = { es = "El terror de los cielos del desierto" }, lvl = 40, o = "juego" }
  t[78916] = { name = { es = "El corazón del Vacío" }, lvl = 25, o = "juego" }
  t[78917] = { name = { es = "El corazón del Vacío" }, lvl = 25, o = "juego" }
  t[79007] = { name = { es = "y la nota que has encontrado...", en = "... and that note you found" }, lvl = 22, req = 14, next = 79192, races = { 2, 5, 6, 8, 96 }, giverObj = { 415106 }, turninObj = { 415107 }, o = "juego" }
  t[79008] = { name = { es = "y la nota que has encontrado...", en = "... and that note you found" }, lvl = 22, xp = 1750, rewards = { 2459 }, req = 14, next = 79192, races = { 1, 3, 4, 7, 95 }, giverObj = { 415107 }, turninObj = { 415106, 417072 }, o = "juego" }
  t[79090] = { name = { es = "Repeler a los invasores" }, lvl = 60, o = "juego" }
  t[79091] = { name = { es = "Archimago Antonidas: Autobiografía completa", en = "Archmage Antonidas: The Unabridged Autobiography" }, lvl = 20, req = 1, giver = { 211022, 211033 }, giverObj = { 386691 }, turnin = { 211022, 211033 }, items = { 211779 }, o = "questie" }
  t[79092] = { name = { es = "Diario de investigación del archimago Theocritus", en = "Archmage Theocritus' Research Journal" }, lvl = 20, xp = 160, turnin = { 211033 }, req = 1, giver = { 211022, 211033 }, giverObj = { 386759 }, items = { 211779 }, o = "juego" }
  t[79093] = { name = { es = "Rumi de Gnomeregan: Obras completas", en = "Rumi of Gnomeregan: The Collected Works" }, lvl = 20, xp = 160, turnin = { 211033 }, req = 1, giver = { 211022, 211033 }, giverObj = { 408014 }, items = { 211779 }, o = "juego" }
  t[79094] = { name = { es = "Lecciones de Ta'zo", en = "The Lessons of Ta'zo" }, lvl = 20, req = 1, giver = { 211022, 211033 }, giverObj = { 405149 }, turnin = { 211022, 211033 }, items = { 211779 }, o = "juego" }
  t[79095] = { name = { es = "Manual de metafísica del boticario", en = "The Apothecary's Metaphysical Primer" }, lvl = 20, req = 1, giver = { 211022, 211033 }, giverObj = { 405879 }, turnin = { 211022, 211033 }, items = { 211779 }, o = "questie" }
  t[79096] = { name = { es = "Ataeric: sobre curiosidades Arcanas", en = "Ataeric: On Arcane Curiosities" }, lvl = 20, req = 1, giver = { 211022, 211033 }, giverObj = { 410299 }, turnin = { 211022, 211033 }, o = "questie" }
  t[79097] = { name = { es = "Baxtan: Sobre la magia destructiva", en = "Baxtan: On Destructive Magics" }, lvl = 20, req = 1, giver = { 211022, 211033 }, giverObj = { 407566 }, turnin = { 211022, 211033 }, items = { 211779 }, o = "questie" }
  t[79098] = { name = { es = "¡Despejad el bosque!" }, lvl = 60, o = "juego" }
  t[79192] = { name = { es = "Peldaños", en = "Stepping Stones" }, lvl = 24, xp = 1950, rewards = { 4470, 4471 }, choice = { 2901, 3334 }, req = 14, next = 79980, prevAny = { 79007, 79008 }, giverObj = { 417072, 424010 }, turninObj = { 424005 }, bag = 12, o = "juego" }
  t[79229] = { name = { es = "Atraco a mano armada" }, lvl = 40, o = "juego" }
  t[79235] = { name = { es = "A la fuga" }, lvl = 40, o = "juego" }
  t[79236] = { name = { es = "Una jarra y te lo cuento" }, lvl = 40, o = "juego" }
  t[79242] = { name = { es = "No hay honor entre ladrones" }, lvl = 40, o = "juego" }
  t[79358] = { name = { es = "Tormenta, tierra y fuego", en = "Storm, Earth, and Fire" }, lvl = 43, req = 30, next = 96135, classes = { "SHAMAN" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 96264 }, giver = { 259023 }, turnin = { 4722, 259023 }, o = "juego" }
  t[79360] = { name = { es = "Ayuda elemental", en = "Elemental Aid" }, lvl = 33, req = 30, next = 79364, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 1531, 1532, 96136 }, giver = { 4722, 5905 }, turnin = { 4722, 6176 }, o = "juego" }
  t[79361] = { name = { es = "Tormenta, tierra y fuego", en = "Storm, Earth, and Fire" }, lvl = 43, req = 30, next = 79366, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 79364 }, giver = { 5905, 6176 }, turnin = { 5905, 6176 }, o = "juego" }
  t[79362] = { name = { es = "Escudo de Grant", en = "Grant's Shield" }, lvl = 25, req = 18, classes = { "SHAMAN" }, races = { 2, 6, 8 }, giver = { 6176 }, giverItem = { 281147 }, turnin = { 268, 6176 }, o = "juego" }
  t[79363] = { name = { es = "Espada de Silvia", en = "Silvia's Sword" }, lvl = 27, req = 18, classes = { "SHAMAN" }, races = { 2, 6, 8 }, giver = { 6176 }, giverItem = { 281145 }, turnin = { 268, 6176 }, o = "juego" }
  t[79364] = { name = { es = "Ojos en el cielo", en = "Eyes on the Sky" }, lvl = 33, req = 30, next = 79361, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 79360 }, excl = { 98338 }, giver = { 4722, 6176 }, turnin = { 5905, 6176 }, o = "juego" }
  t[79365] = { name = { es = "Con el viento bajo las alas", en = "With Wind Beneath Your Wings" }, lvl = 40, req = 30, classes = { "SHAMAN" }, races = { 2, 6 }, giver = { 6176 }, turnin = { 4722 }, o = "juego" }
  t[79366] = { name = { es = "Acudid a mi llamada", en = "Heed My Call" }, lvl = 40, req = 30, next = 79442, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 79361 }, excl = { 96135 }, giver = { 4722, 5905 }, turnin = { 4722 }, o = "juego" }
  t[79442] = { name = { es = "El azote de la tormenta", en = "The Tempest's Weapons" }, lvl = 40, req = 30, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 79366, 96135 }, excl = { 96016 }, giver = { 4722 }, turnin = { 6176 }, items = { 280604 }, best = 3, weapons = { { id = 280604, classes = 1091, name = { es = "Ira de la Tormenta", en = "Rage of the Storm" } } }, o = "juego" }
  t[79483] = { name = { es = "El robo de las golosinas del Festival de Invierno" }, lvl = 60, o = "juego" }
  t[79492] = { name = { es = "Metzen el Reno" }, lvl = 60, o = "juego" }
end bloque() end
do local function bloque()
  t[79495] = { name = { es = "Metzen el Reno" }, lvl = 60, o = "juego" }
  t[79535] = { name = { es = "Basiliscos: ¿hay que temer la petrificación?", en = "Basilisks: Should Petrification be Feared?" }, lvl = 35, req = 1, giver = { 211022, 211033 }, giverObj = { 421526 }, turnin = { 211022, 211033 }, items = { 211779 }, o = "juego" }
  t[79536] = { name = { es = "Un gran amigo de la biblioteca", en = "Greater Friend of the Library" }, lvl = 35, req = 20, prevAny = { 78150 }, giver = { 211022, 211033 }, turnin = { 211022, 211033 }, items = { 281634, 281635 }, best = 3, o = "juego" }
  t[79624] = { name = { es = "Cualquiera puede cocinar" }, lvl = 40, o = "juego" }
  t[79637] = { name = { es = "Obsequio que hace tic-tac" }, lvl = 40, o = "juego" }
  t[79677] = { name = { es = "Una compra rápida" }, lvl = 40, o = "juego" }
  t[79678] = { name = { es = "La cata" }, lvl = 40, o = "juego" }
  t[79731] = { name = { es = "El pergamino trol", en = "The Troll Scroll" }, lvl = 35, req = 1, classes = { "PRIEST" }, giverItem = { 216880 }, turnin = { 715 }, o = "juego" }
  t[79939] = { name = { es = "El martillo roto", en = "The Broken Hammer" }, lvl = 40, req = 35, next = 79940, classes = { "PALADIN" }, races = { 1, 3, 4, 7, 95 }, giverObj = { 423703 }, turnin = { 5492 }, o = "juego" }
  t[79940] = { name = { es = "Un hermano perdido", en = "A Lost Brother" }, lvl = 40, req = 35, classes = { "PALADIN" }, races = { 1, 3 }, prevAny = { 79939 }, giver = { 5492 }, turnin = { 5492 }, o = "juego" }
  t[79945] = { name = { es = "Las Órdenes del Gran Cruzado", en = "Orders from the Grand Crusader" }, lvl = 40, req = 35, next = 79946, classes = { "PALADIN" }, races = { 1, 3, 4, 7, 95 }, turnin = { 5492 }, o = "juego" }
  t[79946] = { name = { es = "Un hermano en apuros", en = "A Brother In Need" }, lvl = 40, req = 35, classes = { "PALADIN" }, races = { 1, 3 }, prevAny = { 79945 }, giver = { 5492 }, turnin = { 217996 }, o = "juego" }
  t[79947] = { name = { es = "Geomancia: la dura realidad", en = "Geomancy: The Stone-Cold Truth" }, lvl = 35, req = 1, giver = { 211022, 211033 }, giverObj = { 423895 }, turnin = { 211022, 211033 }, items = { 211779 }, o = "juego" }
  t[79948] = { name = { es = "Magias defensivas para novatos", en = "Defensive Magics 101" }, lvl = 35, req = 1, giver = { 211022, 211033 }, giverObj = { 423896 }, turnin = { 211022, 211033 }, items = { 211779 }, o = "juego" }
  t[79949] = { name = { es = "Una red de mentiras: desmontando mitos y leyendas", en = "A Web of Lies: Debunking Myths and Legends" }, lvl = 35, req = 1, giver = { 211022, 211033 }, giverObj = { 423897 }, turnin = { 211022, 211033 }, items = { 211779 }, o = "juego" }
  t[79950] = { name = { es = "Los demonios y tú", en = "Demons and You" }, lvl = 35, req = 1, giver = { 211022, 211033 }, giverObj = { 423898 }, turnin = { 211022, 211033 }, items = { 211779 }, o = "juego" }
  t[79951] = { name = { es = "Momias: guía para una no-muerte desagradable", en = "Mummies: A Guide to the Unsavory Undead" }, lvl = 35, req = 1, giver = { 211022, 211033 }, giverObj = { 423899 }, turnin = { 211022, 211033 }, items = { 211779 }, o = "juego" }
  t[79952] = { name = { es = "¡RwlRwlRwlRwl!", en = "RwlRwlRwlRwl!" }, lvl = 35, req = 1, giver = { 211022, 211033 }, giverObj = { 423900 }, turnin = { 211022, 211033 }, items = { 211779 }, o = "juego" }
  t[79953] = { name = { en = "A Ludite's Guide to Caring for Your Demonic Pet" }, lvl = 35, req = 1, giver = { 211022, 211033 }, giverObj = { 423901 }, turnin = { 211022, 211033 }, o = "questie" }
  t[79963] = { name = { es = "Por la gracia de la Luz", en = "By The Light's Grace" }, lvl = 40, req = 35, classes = { "PALADIN" }, races = { 1, 3 }, giver = { 217996 }, turnin = { 217996 }, o = "juego" }
  t[79970] = { name = { es = "Aeonas el Reivindicado", en = "Aeonas the Vindicated" }, lvl = 40, req = 35, classes = { "PALADIN" }, races = { 1, 3, 4, 7, 95 }, giver = { 217996 }, turnin = { 218160 }, o = "juego" }
  t[79974] = { name = { es = "Un trabajo sucio", en = "Wet Job" }, lvl = 32, xp = 2550, rewards = { 5432, 20709 }, req = 14, next = 79975, prevAny = { 79980 }, giverObj = { 424012 }, turninObj = { 424007 }, o = "juego" }
  t[79975] = { name = { es = "El puño del águila", en = "Eagle's Fist" }, lvl = 32, xp = 2550, req = 14, next = 79976, prevAny = { 79974 }, giverObj = { 424007 }, turninObj = { 406918 }, o = "juego" }
  t[79976] = { name = { es = "Este debe de ser el lugar", en = "This Must Be The Place" }, xp = 1950, rewards = { 211527, 216619 }, lvl = 32, req = 14, prevAny = { 79975 }, giverObj = { 406918 }, turninObj = { 424006 }, best = 3, o = "juego" }
  t[79980] = { name = { es = "Revolver", en = "Scramble" }, lvl = 24, xp = 200, choice = { 217314, 217315, 281660 }, req = 14, next = 79974, prevAny = { 79192 }, giverObj = { 424005 }, turninObj = { 424012 }, o = "juego" }
  t[80324] = { name = { es = "El rey loco" }, lvl = 40, o = "juego" }
  t[80325] = { name = { es = "El rey loco" }, lvl = 40, o = "juego" }
  t[80411] = { name = { es = "El dije de Kazdor", en = "The Talisman of Kazdor" }, lvl = 50, req = 45, classes = { "ROGUE" }, prevAny = { 80526 }, giver = { 6707 }, turnin = { 6707 }, o = "juego" }
  t[80453] = { name = { es = "Un plan sin fisuras", en = "Best Laid Plans" }, lvl = 50, req = 45, classes = { "ROGUE" }, giver = { 6707 }, turnin = { 6777 }, o = "juego" }
  t[80454] = { name = { es = "Una última entrega", en = "One Last Drop" }, lvl = 50, req = 45, classes = { "ROGUE" }, giver = { 6777 }, turninObj = { 410369 }, o = "juego" }
  t[80455] = { name = { es = "Esperando al momento oportuno", en = "Biding Our Time" }, lvl = 50, req = 45, classes = { "ROGUE" }, giverObj = { 410369 }, turnin = { 6707 }, items = { 219343 }, o = "juego" }
  t[80526] = { name = { es = "Se acabaron los engaños", en = "Fool Me Twice" }, lvl = 50, req = 45, next = 80411, classes = { "ROGUE" }, giver = { 6707 }, turnin = { 6707 }, o = "juego" }
  t[81570] = { name = { es = "Jarl necesita una hoja" }, lvl = 35, o = "juego" }
  t[81730] = { name = { es = "Misión I del Bosque del Ocaso: derrota a los huargen" }, lvl = 27, o = "juego" }
  t[81731] = { name = { es = "Misión II del Bosque del Ocaso: derrota a los ogros" }, lvl = 27, o = "juego" }
  t[81732] = { name = { es = "Misión III del Bosque del Ocaso: derrota a los dragonantes" }, lvl = 27, o = "juego" }
  t[81733] = { name = { es = "Misión IV del Bosque del Ocaso: información sobre los ogros" }, lvl = 27, o = "juego" }
  t[81734] = { name = { es = "Misión V del Bosque del Ocaso: información sobre los huargen" }, lvl = 27, o = "juego" }
  t[81735] = { name = { es = "Misión VI del Bosque del Ocaso: información sobre los dragones" }, lvl = 27, o = "juego" }
  t[81736] = { name = { es = "Misión VII del Bosque del Ocaso: recupera la guadañasombría" }, lvl = 27, o = "juego" }
  t[81737] = { name = { es = "Misión VIII del Bosque del Ocaso: recupera el manuscrito de magi ogro" }, lvl = 27, o = "juego" }
  t[81738] = { name = { es = "Misión IX del Bosque del Ocaso: recupera un huevo de dragón" }, lvl = 27, o = "juego" }
  t[81739] = { name = { es = "Misión X del Bosque del Ocaso: musgo de la Pesadilla" }, lvl = 27, o = "juego" }
  t[81740] = { name = { es = "Misión XI del Bosque del Ocaso: mena de hierro frío" }, lvl = 27, o = "juego" }
  t[81741] = { name = { es = "Misión XII del Bosque del Ocaso: escama de dragón tocada por el Sueño" }, lvl = 27, o = "juego" }
  t[81742] = { name = { es = "Misión XIII del Bosque del Ocaso: derrota a Ylanthrius" }, lvl = 27, o = "juego" }
  t[81743] = { name = { es = "Misión XIII del Bosque del Ocaso: derrota a Vvarc'zul" }, lvl = 27, o = "juego" }
  t[81744] = { name = { es = "Misión XV del Bosque del Ocaso: derrota a Amokarok" }, lvl = 27, o = "juego" }
  t[81745] = { name = { es = "Misión XVI del Bosque del Ocaso: rescata a Kroll Sombramontaña" }, lvl = 27, o = "juego" }
  t[81746] = { name = { es = "Misión XVII del Bosque del Ocaso: rescata a Alara Sanarboleda" }, lvl = 27, o = "juego" }
  t[81747] = { name = { es = "Misión XVIII del Bosque del Ocaso: rescata a Elenora Caminaciénagas" }, lvl = 27, o = "juego" }
  t[81762] = { name = { es = "Buenas noticias", en = "Some Good News" }, lvl = 50, req = 45, classes = { "PALADIN" }, races = { 1, 3, 4, 7, 95 }, giver = { 218160 }, turnin = { 5492 }, o = "juego" }
  t[81764] = { name = { es = "El comerciante misterioso", en = "The Mysterious Merchant" }, lvl = 50, req = 45, classes = { "PALADIN" }, races = { 1, 3, 4, 7, 95 }, giver = { 5492 }, turnin = { 221575 }, o = "juego" }
  t[81765] = { name = { es = "Paladín de la Mano de Plata Elrick", en = "Elrick, Paladin of the Silver Hand" }, lvl = 50, req = 45, classes = { "PALADIN" }, races = { 1, 3, 4, 7, 95 }, giver = { 221575 }, turnin = { 6272 }, o = "juego" }
  t[81766] = { name = { es = "La misiva sangrienta", en = "The Bloody Missive" }, lvl = 50, req = 45, classes = { "PALADIN" }, races = { 1, 3, 4, 7, 95 }, turnin = { 5492 }, o = "juego" }
  t[81790] = { name = { es = "Materiales esenciales", en = "Materials of Significance" }, lvl = 53, req = 45, classes = { "PALADIN" }, races = { 1, 3, 4, 7, 95 }, giver = { 221636 }, turnin = { 221636 }, o = "juego" }
  t[81885] = { name = { es = "El ritual", en = "The Ritual" }, lvl = 53, req = 45, classes = { "PALADIN" }, races = { 1, 3, 4, 7, 95 }, giver = { 221587 }, turnin = { 221587 }, o = "juego" }
  t[81900] = { name = { es = "La bestia ardiente" }, lvl = 54, o = "juego" }
  t[81917] = { name = { es = "Cadenas que someten" }, lvl = 54, o = "juego" }
  t[81919] = { name = { es = "La bestia domada" }, lvl = 54, o = "juego" }
  t[81924] = { name = { es = "La sabiduría de los guardianes", en = "Wisdom of the Guardians" }, lvl = 50, req = 40, classes = { "DRUID" }, races = { 4, 6 }, giver = { 221985 }, turnin = { 221985 }, o = "juego" }
  t[81944] = { name = { es = "Un nuevo propósito...", en = "A Newly Discovered Purpose..." }, lvl = 53, req = 45, classes = { "PALADIN" }, races = { 1, 3, 4, 7, 95 }, giver = { 214529 }, turnin = { 214529 }, o = "juego" }
  t[81947] = { name = { es = "Brujería sanguina", en = "Sanguine Sorcery" }, lvl = 45, req = 1, giver = { 211022, 211033 }, giverObj = { 441247 }, turnin = { 211022, 211033 }, items = { 211779 }, o = "juego" }
  t[81949] = { name = { es = "Leyendas de los Sabiomar", en = "Legends of the Tidesages" }, lvl = 45, req = 1, giver = { 211022, 211033 }, giverObj = { 441248 }, turnin = { 211022, 211033 }, items = { 211779 }, o = "juego" }
  t[81951] = { name = { en = "The Liminal and the Arcane" }, lvl = 45, req = 1, giver = { 211022, 211033 }, giverObj = { 441249 }, o = "questie" }
  t[81952] = { name = { es = "Etiqueta cotidiana", en = "Everyday Etiquette" }, lvl = 45, req = 1, giver = { 211022, 211033 }, giverObj = { 441250 }, turnin = { 211022, 211033 }, items = { 211779 }, o = "juego" }
  t[81953] = { name = { es = "Diseño de Fraguapiedra", en = "Stonewrought Design" }, lvl = 45, req = 1, giver = { 211022, 211033 }, giverObj = { 441251 }, turnin = { 211022, 211033 }, items = { 211779 }, o = "juego" }
  t[81954] = { name = { es = "Viajes venenosos", en = "Venomous Journeys" }, lvl = 45, req = 1, giver = { 211022, 211033 }, giverObj = { 441252 }, turnin = { 211022, 211033 }, items = { 211779 }, o = "juego" }
  t[81955] = { name = { es = "Mente metálica", en = "A Mind of Metal" }, lvl = 45, req = 1, giver = { 211022, 211033 }, giverObj = { 441253 }, turnin = { 211022, 211033 }, items = { 211779 }, o = "juego" }
  t[81956] = { name = { es = "Códice de conjurador", en = "Conjurer's Codex" }, lvl = 45, req = 1, giver = { 211022, 211033 }, giverObj = { 441254 }, turnin = { 211022, 211033 }, items = { 211779 }, o = "juego" }
  t[82062] = { name = { es = "Para siempre" }, lvl = 56, o = "juego" }
  t[82084] = { name = { es = "Una lección sobre escritura", en = "A Lesson in Literacy" }, lvl = 45, req = 42, classes = { "MAGE" }, giver = { 211022, 211033 }, turnin = { 211022, 211033 }, o = "juego" }
  t[82135] = { name = { es = "El precio de la esperanza", en = "The Price of Hope" }, lvl = 53, req = 44, classes = { "PALADIN" }, races = { 1, 3, 4, 7, 95 }, giver = { 221587 }, turnin = { 5492 }, o = "juego" }
  t[82208] = { name = { es = "Un gran amigo de la biblioteca", en = "Greater Friend of the Library" }, lvl = 45, req = 35, prevAny = { 79536 }, giver = { 211022, 211033 }, turnin = { 211022, 211033 }, items = { 277254, 277258, 277260 }, best = 3, weapons = { { id = 277254, classes = 13, name = { es = "Arco de buscaverdades", en = "Truthseeker's Bow" } } }, o = "juego" }
  t[83934] = { name = { es = "¡La pasta primero!" }, lvl = 60, o = "juego" }
  t[84135] = { name = { es = "El robot de la playa" }, lvl = 60, o = "juego" }
  t[84137] = { name = { es = "Romance mecánico" }, lvl = 60, o = "juego" }
  t[84138] = { name = { es = "Favores helados" }, lvl = 60, o = "juego" }
  t[84146] = { name = { es = "La bolsa roja extraviada" }, lvl = 60, req = 55, giver = { 228216 }, turnin = { 218236 }, bag = 16, o = "juego" }
  t[84147] = { name = { es = "Una propuesta seria" }, lvl = 60, o = "juego" }
  t[84148] = { name = { es = "Una propuesta seria" }, lvl = 60, o = "juego" }
  t[84149] = { name = { es = "Una propuesta seria" }, lvl = 60, o = "juego" }
  t[84150] = { name = { es = "Una propuesta seria" }, lvl = 60, o = "juego" }
  t[84151] = { name = { es = "Una propuesta seria" }, lvl = 60, o = "juego" }
  t[84152] = { name = { es = "Una propuesta seria" }, lvl = 60, o = "juego" }
  t[84153] = { name = { es = "Una propuesta seria" }, lvl = 60, o = "juego" }
  t[84154] = { name = { es = "Una propuesta seria" }, lvl = 60, o = "juego" }
  t[84155] = { name = { es = "Una propuesta seria" }, lvl = 60, o = "juego" }
  t[84156] = { name = { es = "Una propuesta seria" }, lvl = 60, o = "juego" }
  t[84157] = { name = { es = "Una propuesta seria" }, lvl = 60, o = "juego" }
  t[84158] = { name = { es = "Una propuesta seria" }, lvl = 60, o = "juego" }
  t[84159] = { name = { es = "Una propuesta seria" }, lvl = 60, o = "juego" }
  t[84160] = { name = { es = "Una propuesta seria" }, lvl = 60, o = "juego" }
  t[84161] = { name = { es = "Una propuesta seria" }, lvl = 60, o = "juego" }
  t[84162] = { name = { es = "Una propuesta seria" }, lvl = 60, o = "juego" }
  t[84163] = { name = { es = "Una compensación justa" }, lvl = 60, o = "juego" }
  t[84164] = { name = { es = "Una compensación justa" }, lvl = 60, o = "juego" }
  t[84168] = { name = { es = "Una compensación justa" }, lvl = 60, o = "juego" }
  t[84170] = { name = { es = "Una compensación justa" }, lvl = 60, o = "juego" }
  t[84171] = { name = { es = "Una compensación justa" }, lvl = 60, o = "juego" }
  t[84175] = { name = { es = "Una compensación justa" }, lvl = 60, o = "juego" }
  t[84176] = { name = { es = "Una compensación justa" }, lvl = 60, o = "juego" }
  t[84211] = { name = { es = "Guarida de furtivos" }, lvl = 60, o = "juego" }
  t[84212] = { name = { es = "Devolución de libros" }, lvl = 60, o = "juego" }
  t[84213] = { name = { es = "Falla allá" }, lvl = 62, o = "juego" }
  t[84318] = { name = { es = "¡Oye!", en = "Oi!" }, lvl = 57, req = 54, classes = { "PALADIN" }, races = { 1, 3 }, giver = { 228619 }, turnin = { 228619 }, o = "juego" }
  t[84319] = { name = { es = "¡Ay, no, tú no!" }, lvl = 58, o = "juego" }
  t[84330] = { name = { es = "Una pizca de nigromancia", en = "A Wee Bit O' Necromancy" }, lvl = 59, req = 54, classes = { "PALADIN" }, races = { 1, 3, 4, 7, 95 }, giver = { 228619 }, turnin = { 229018 }, o = "juego" }
  t[84332] = { name = { es = "La gratitud de un señor feudal", en = "A Thane's Gratitude" }, lvl = 59, req = 54, classes = { "PALADIN" }, giverObj = { 462236 }, turninObj = { 462236 }, o = "juego" }
  t[84377] = { name = { es = "El fin de la Horda Oscura" }, lvl = 60, o = "juego" }
  t[84394] = { name = { es = "Un gran amigo de la biblioteca" }, lvl = 58, o = "juego" }
  t[84395] = { name = { es = "Patatas no-muertas", en = "Undead Potatoes" }, lvl = 60, req = 1, giver = { 5497, 7825 }, giverObj = { 463213 }, turnin = { 5497, 7825 }, items = { 211779 }, o = "juego" }
  t[84396] = { name = { es = "¿Magma o lava?", en = "Magma or Lava?" }, lvl = 60, req = 1, giver = { 5497, 7825 }, giverObj = { 463206 }, turnin = { 5497, 7825 }, items = { 211779 }, o = "juego" }
  t[84397] = { name = { es = "Guía completa del norte de Kalimdor", en = "Northern Kalimdor - A Comprehensive Guide" }, lvl = 60, req = 1, giver = { 5497, 7825 }, giverObj = { 463209 }, turnin = { 5497, 7825 }, items = { 211779 }, o = "juego" }
  t[84398] = { name = { es = "Estudio de la Luz", en = "A Study of the Light" }, lvl = 60, req = 1, giver = { 5497, 7825 }, giverObj = { 463207 }, turnin = { 5497, 7825 }, items = { 211779 }, o = "juego" }
  t[84399] = { name = { es = "¡Ca-bum!", en = "Ka-Boom!" }, lvl = 60, req = 1, giver = { 5497, 7825 }, giverObj = { 463214 }, turnin = { 5497, 7825 }, items = { 211779 }, o = "juego" }
  t[84400] = { name = { es = "El caballero y la doncella", en = "The Knight and the Lady" }, lvl = 60, req = 1, giver = { 5497, 7825 }, giverObj = { 463208 }, turnin = { 5497, 7825 }, items = { 211779 }, o = "juego" }
  t[84401] = { name = { es = "La Plaga: ¿Amenaza no-muerta o incomprendida?", en = "Scourge: Undead Menace or Misunderstood?" }, lvl = 60, req = 1, giver = { 5497, 7825 }, giverObj = { 463212 }, turnin = { 5497, 7825 }, items = { 211779 }, o = "juego" }
  t[84402] = { name = { es = "Nigromancia para principiantes", en = "Necromancy 101" }, lvl = 60, req = 1, giver = { 5497, 7825 }, giverObj = { 463211 }, turnin = { 5497, 7825 }, items = { 211779 }, o = "juego" }
  t[84414] = { name = { es = "Hacia una nueva aventura", en = "Send Me On Me Way" }, lvl = 59, req = 54, classes = { "PALADIN" }, giver = { 229018 }, turninObj = { 462236 }, o = "juego" }
  t[86574] = { name = { es = "Reparto de suministros al Espolón" }, lvl = 24, o = "juego" }
  t[86576] = { name = { es = "Los dijes Furia sangrienta" }, lvl = 26, o = "juego" }
  t[86577] = { name = { es = "Una muestra de putrescencia" }, lvl = 55, o = "juego" }
  t[86585] = { name = { es = "Estandarte de los Caídos" }, lvl = 17, giver = { 269153 }, o = "juego" }
  t[86611] = { name = { es = "El adorno de señor de los venados" }, lvl = 55, o = "juego" }
  t[86612] = { name = { es = "El adorno de señor de los venados" }, lvl = 55, o = "juego" }
  t[86614] = { name = { es = "El plateado de las olas" }, o = "juego" }
  t[86615] = { name = { es = "Obligaciones del tratado" }, lvl = 51, o = "juego" }
  t[86616] = { name = { es = "Tótems reutilizados" }, lvl = 48, o = "juego" }
  t[86620] = { name = { es = "El rescate de un volantón" }, lvl = 51, o = "juego" }
  t[86667] = { name = { es = "Recogida de nieve" }, lvl = 10, giver = { 49808 }, o = "juego" }
  t[86746] = { name = { es = "La amenaza Legashi" }, lvl = 53, o = "juego" }
  t[86752] = { name = { es = "Informar a Gruñefuria" }, lvl = 53, o = "juego" }
  t[86757] = { name = { es = "Trabas al avance orco" }, lvl = 30, o = "juego" }
  t[86776] = { name = { es = "Ingredientes para la forja" }, o = "juego" }
  t[86777] = { name = { es = "El maestro Pavoria" }, lvl = 53, o = "juego" }
  t[86791] = { name = { es = "Los exploradores Faucenegra desaparecidos" }, lvl = 53, o = "juego" }
  t[86792] = { name = { es = "Diezmar sus filas" }, lvl = 54, o = "juego" }
  t[86796] = { name = { es = "Me doy el piro, sátiro" }, lvl = 54, o = "juego" }
  t[86797] = { name = { es = "Volver con Gruñefuria" }, lvl = 53, o = "juego" }
  t[86798] = { name = { es = "Los refuerzos Fauces de Madera" }, lvl = 55, o = "juego" }
  t[86799] = { name = { es = "Corrupción invasora" }, lvl = 53, o = "juego" }
  t[86804] = { name = { es = "Un origen poco probable" }, lvl = 53, o = "juego" }
  t[86812] = { name = { es = "Tintura transmutada" }, lvl = 53, o = "juego" }
  t[86813] = { name = { es = "Una posible panacea" }, lvl = 53, o = "juego" }
  t[86814] = { name = { es = "Contraataque Faucenegra" }, lvl = 55, o = "juego" }
  t[86925] = { name = { es = "Doble zozobra" }, lvl = 53, o = "juego" }
  t[86926] = { name = { es = "Fuego vil y una caldera burbujeante" }, lvl = 53, o = "juego" }
  t[86927] = { name = { es = "Piroagua potable" }, lvl = 53, o = "juego" }
  t[87288] = { name = { es = "Los pelambres de sable de la noche suaves" }, lvl = 7, giver = { 3608 }, o = "juego" }
  t[87295] = { name = { es = "Superficie reflectora" }, lvl = 52, o = "juego" }
  t[87346] = { name = { es = "El jefe Sangrefauce" }, lvl = 55, o = "juego" }
  t[87451] = { name = { es = "Recuerdos de Pedral" }, lvl = 55, o = "juego" }
  t[87491] = { name = { es = "La chispa de la libertad" }, lvl = 30, o = "juego" }
  t[87492] = { name = { es = "Un cristal asombroso" }, lvl = 55, o = "juego" }
  t[87494] = { name = { es = "Contaminación de microcristales" }, lvl = 55, o = "juego" }
  t[87760] = { name = { es = "Buceador sagrado" }, lvl = 20, o = "juego" }
  t[88756] = { name = { es = "Un encargo explosivo" }, lvl = 31, o = "juego" }
  t[88807] = { name = { es = "Muerte a los Látigo de Ira" }, lvl = 48, o = "juego" }
  t[88809] = { name = { es = "Proteger Eldarath" }, lvl = 52, o = "juego" }
  t[88812] = { name = { es = "Reclamar la casa Cresta Cuervo" }, lvl = 55, o = "juego" }
  t[88813] = { name = { es = "La cabeza de la serpiente" }, lvl = 55, o = "juego" }
  t[88821] = { name = { es = "Establecer contacto" }, lvl = 51, o = "juego" }
  t[88857] = { name = { es = "Salvar a la centinela" }, lvl = 47, o = "juego" }
  t[88884] = { name = { es = "Las tablillas de los Altonato" }, lvl = 52, o = "juego" }
  t[88917] = { name = { es = "Saqueadores serpenteantes" }, lvl = 52, o = "juego" }
  t[89001] = { name = { es = "Mi tienda es tu tienda" }, lvl = 48, o = "juego" }
  t[89013] = { name = { es = "Entrando en calor" }, lvl = 48, o = "juego" }
  t[89015] = { name = { es = "La captura más mortífera" }, lvl = 56, o = "juego" }
  t[89037] = { name = { es = "Múrlocs ladrones" }, lvl = 52, o = "juego" }
  t[89038] = { name = { es = "Una tarea monumental" }, lvl = 55, o = "juego" }
  t[89053] = { name = { es = "Tu recompensa final" }, lvl = 55, o = "juego" }
  t[89228] = { name = { es = "Caladero fronterizo de invierno" }, lvl = 48, o = "juego" }
  t[89470] = { name = { es = "Malas noticias" }, lvl = 55, o = "juego" }
  t[90487] = { name = { es = "Aliados ancianos" }, lvl = 56, o = "juego" }
  t[90647] = { name = { es = "El bastón de la montaña" }, lvl = 57, o = "juego" }
  t[90702] = { name = { es = "La tumba perturbada" }, lvl = 58, o = "juego" }
  t[90750] = { name = { es = "¿Más trabajo?" }, lvl = 55, o = "juego" }
  t[90789] = { name = { es = "Barbascamas" }, lvl = 60, o = "juego" }
  t[90813] = { name = { es = "Un auténtico filón" }, lvl = 53, o = "juego" }
  t[90854] = { name = { es = "Cuero para el tiempo inclemente" }, lvl = 57, o = "juego" }
  t[90865] = { name = { es = "Ojos de los vigías" }, lvl = 58, o = "juego" }
  t[90902] = { name = { es = "Redescubriendo la Luz" }, o = "juego" }
  t[91208] = { name = { es = "Momento de aceptación" }, o = "juego" }
  t[91209] = { name = { es = "Proseguir tu entrenamiento" }, o = "juego" }
  t[91282] = { name = { es = "Un segundo hogar", en = "A Second Home" }, lvl = 11, req = 8, classes = { "PALADIN" }, races = { 5 }, giver = { 246152 }, turnin = { 246349 }, o = "juego" }
  t[91285] = { name = { es = "Múrlocs a las puertas", en = "Murlocs at the Gates" }, lvl = 11, req = 7, next = 91294, classes = { "PALADIN" }, races = { 5 }, giver = { 246349 }, turnin = { 246349 }, items = { 246164, 246165 }, o = "juego" }
  t[91294] = { name = { es = "Una visita por el recinto", en = "Touring the Grounds" }, lvl = 11, req = 8, classes = { "PALADIN" }, races = { 5 }, prevAny = { 91285 }, giver = { 246349 }, turnin = { 246378 }, o = "juego" }
  t[91316] = { name = { es = "Trabajos de reparación", en = "Making Repairs" }, lvl = 11, req = 8, classes = { "PALADIN" }, races = { 5 }, prevAny = { 91294 }, giver = { 246393 }, turnin = { 246393 }, items = { 246265 }, o = "juego" }
  t[91317] = { name = { es = "Los mancillados", en = "The Tarnished" }, lvl = 12, req = 9, classes = { "PALADIN" }, races = { 5 }, prevAny = { 91294 }, giver = { 246378 }, turnin = { 246378 }, o = "juego" }
  t[91488] = { name = { es = "Mi tienda es tu tienda" }, lvl = 48, o = "juego" }
  t[91497] = { name = { es = "Sellos de los sin'dorei" }, lvl = 53, o = "juego" }
  t[91500] = { name = { es = "Una jugada explosiva" }, lvl = 55, o = "juego" }
  t[91531] = { name = { es = "Venganza cobrada" }, lvl = 55, o = "juego" }
  t[91538] = { name = { es = "El escrito de invocación sin'dorei" }, lvl = 55, o = "juego" }
  t[91547] = { name = { es = "El escrito de invocación sin'dorei" }, lvl = 55, o = "juego" }
  t[91548] = { name = { es = "Vek'zol" }, lvl = 55, o = "juego" }
  t[91564] = { name = { es = "Ganas de un apaño" }, lvl = 57, o = "juego" }
  t[91568] = { name = { es = "Largos paseos por la playa" }, lvl = 51, o = "juego" }
  t[91569] = { name = { es = "Oro azul" }, lvl = 53, o = "juego" }
  t[91607] = { name = { es = "Un auténtico filón" }, lvl = 53, o = "juego" }
  t[91608] = { name = { es = "Entrando en calor" }, lvl = 48, o = "juego" }
  t[91610] = { name = { es = "Caladero fronterizo de invierno" }, lvl = 48, o = "juego" }
  t[91611] = { name = { es = "La captura más mortífera" }, lvl = 56, o = "juego" }
  t[91685] = { name = { es = "La Ley del mercado" }, lvl = 54, o = "juego" }
  t[91688] = { name = { es = "A la Cima de la Eternidad" }, lvl = 59, o = "juego" }
  t[91696] = { name = { es = "Temporada de caza" }, lvl = 58, o = "juego" }
  t[91697] = { name = { es = "Reunión con los ancianos" }, lvl = 57, o = "juego" }
  t[91698] = { name = { es = "Fuga Pielcorteza" }, lvl = 58, o = "juego" }
  t[91723] = { name = { es = "Instrumental delicado" }, lvl = 8, xp = 525, giver = { 248242 }, turnin = { 248242 }, o = "juego" }
  t[91724] = { name = { es = "Instrumental delicado" }, lvl = 10, xp = 850, giver = { 248242 }, turnin = { 248242 }, o = "juego" }
  t[91725] = { name = { es = "Suministros de encantamiento robados" }, lvl = 10, xp = 625, giver = { 248248 }, turnin = { 248248 }, o = "juego" }
  t[91732] = { name = { es = "Acero del bueno" }, lvl = 7, xp = 320, giver = { 248266 }, turnin = { 248266 }, o = "juego" }
  t[91733] = { name = { es = "Aguas abajo" }, lvl = 10, xp = 625, giver = { 248265 }, turnin = { 248265 }, o = "juego" }
  t[91734] = { name = { es = "Contacto remoto" }, lvl = 52, o = "juego" }
  t[91735] = { name = { es = "Contacto remoto" }, lvl = 52, o = "juego" }
  t[91737] = { name = { es = "Contacto remoto" }, lvl = 52, o = "juego" }
  t[91738] = { name = { es = "Ambrosía amanzanada" }, o = "juego" }
  t[91740] = { name = { es = "Cabeza de Croador" }, o = "juego" }
  t[91741] = { name = { es = "El libro mordisqueado" }, lvl = 2, xp = 85, turnin = { 951 }, o = "juego" }
  t[91743] = { name = { es = "Roedores traviesos" }, lvl = 2, xp = 170, giver = { 951 }, turnin = { 951 }, choice = { 247840, 247841, 247846 }, o = "juego" }
  t[91745] = { name = { es = "Asesores de minería" }, lvl = 3, xp = 25, giver = { 951 }, turnin = { 247226 }, o = "juego" }
  t[91746] = { name = { es = "La cabeza de Zarpaolmo" }, o = "juego" }
  t[91751] = { name = { es = "Pelambres de lobo toscas" }, lvl = 8, xp = 700, giver = { 6306 }, turnin = { 6306 }, o = "juego" }
  t[91752] = { name = { es = "La situación en su conjunto" }, lvl = 3, xp = 320, giver = { 247226 }, turnin = { 197 }, o = "juego" }
  t[91754] = { name = { es = "Frota un poco de tierra" }, lvl = 56, o = "juego" }
  t[91755] = { name = { es = "Hojas para ligaduras" }, lvl = 56, o = "juego" }
  t[91758] = { name = { es = "¡Sigue a ese kóbold!" }, lvl = 4, xp = 35, giver = { 197 }, turnin = { 248415 }, o = "juego" }
  t[91770] = { name = { es = "Mordisco de corteza" }, lvl = 56, o = "juego" }
  t[91772] = { name = { es = "¡Shhh! Aquí se cazan kóbolds" }, lvl = 4, xp = 360, giver = { 248415 }, turnin = { 240 }, o = "juego" }
  t[91775] = { name = { es = "Devolución de libros" }, lvl = 6, xp = 675, giver = { 240 }, turnin = { 240 }, rewards = { 279936 }, o = "juego" }
  t[91777] = { name = { es = "Rarezas del bibliófilo" }, lvl = 7, xp = 800, giver = { 240 }, turnin = { 951 }, choice = { 248005, 248006, 248007, 248008, 276685 }, o = "juego" }
  t[91794] = { name = { es = "Las banderas de nuestros antepasados" }, lvl = 59, o = "juego" }
  t[91858] = { name = { es = "Incidente diplomático", en = "Diplomatic Incident" }, lvl = 22, req = 18, next = 91859, classes = { "PALADIN" }, races = { 5 }, giver = { 246378 }, turnin = { 248840 }, o = "juego" }
  t[91859] = { name = { es = "Una extraña pareja", en = "A Curious Pair" }, lvl = 22, req = 18, next = 91860, classes = { "PALADIN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 91858 }, giver = { 248840 }, turnin = { 259611 }, o = "juego" }
  t[91860] = { name = { es = "Un destino funesto", en = "A Grim Fate" }, lvl = 22, req = 18, next = 91861, classes = { "PALADIN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 91859 }, giver = { 259611 }, turninObj = { 566037 }, o = "juego" }
  t[91861] = { name = { es = "En el castillo de Fenris", en = "Into Fenris Keep" }, lvl = 22, req = 18, next = 91862, classes = { "PALADIN" }, races = { 5 }, prevAny = { 91860 }, giverObj = { 566037 }, turnin = { 248755 }, o = "juego" }
  t[91862] = { name = { es = "Lumina Vientocantor", en = "Lumina Windsinger" }, lvl = 22, req = 18, next = 96204, classes = { "PALADIN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 91861 }, giver = { 248755 }, turnin = { 248755 }, o = "juego" }
  t[91877] = { name = { es = "Caza de cazadores de demonios" }, lvl = 55, o = "juego" }
  t[91881] = { name = { es = "El puesto occidental" }, lvl = 57, o = "juego" }
  t[91882] = { name = { es = "La Gran Alianza" }, lvl = 55, o = "juego" }
  t[91883] = { name = { es = "La lanza del señor del cielo" }, lvl = 59, o = "juego" }
  t[91899] = { name = { es = "Un cajón sellado" }, lvl = 60, turnin = { 256390 }, giver = { 256390 }, o = "juego" }
  t[91904] = { name = { es = "Un cajón sellado" }, lvl = 60, turnin = { 256390 }, giver = { 256390 }, o = "juego" }
  t[91923] = { name = { es = "Celastrus el Amargado" }, lvl = 57, o = "juego" }
  t[91952] = { name = { es = "El origen de la corrupción" }, lvl = 55, o = "juego" }
  t[92008] = { name = { es = "Piezas de primera calidad" }, lvl = 56, o = "juego" }
  t[92009] = { name = { es = "Es de cajón" }, lvl = 56, o = "juego" }
  t[92011] = { name = { es = "Rebuscar entre escombros" }, lvl = 58, o = "juego" }
  t[92014] = { name = { es = "Pillería zorruna" }, lvl = 57, o = "juego" }
  t[92015] = { name = { es = "Control de pestes" }, lvl = 56, o = "juego" }
  t[92016] = { name = { es = "Trabajar las raíces" }, lvl = 60, o = "juego" }
  t[92017] = { name = { es = "Vientos purificadores" }, lvl = 59, o = "juego" }
  t[92020] = { name = { es = "El gran libro de grandes lagartos de Hol'anyee" }, lvl = 55, o = "juego" }
  t[92064] = { name = { es = "Libre del árbol" }, lvl = 56, o = "juego" }
  t[92065] = { name = { es = "Reclamación Faucenegra" }, lvl = 60, o = "juego" }
  t[92066] = { name = { es = "Los osos gemelos" }, lvl = 55, o = "juego" }
  t[92067] = { name = { es = "¡Hora de comer!" }, lvl = 55, o = "juego" }
  t[92069] = { name = { es = "Garras que desgarran, colmillos que perforan" }, lvl = 58, o = "juego" }
  t[92070] = { name = { es = "Un recuerdo perdido" }, lvl = 55, o = "juego" }
  t[92094] = { name = { es = "Gnomos cohete" }, lvl = 57, o = "juego" }
  t[92100] = { name = { es = "En cualquier lugar menos aquí" }, lvl = 58, o = "juego" }
  t[92101] = { name = { es = "Exaltado por el legado" }, lvl = 58, o = "juego" }
  t[92102] = { name = { es = "Alabanza" }, lvl = 58, o = "juego" }
  t[92111] = { name = { es = "Amigos peludos" }, lvl = 57, o = "juego" }
  t[92124] = { name = { es = "Inventario de libros" }, lvl = 2, xp = 15, giver = { 951 }, turnin = { 247229 }, o = "juego" }
  t[92147] = { name = { es = "Ayudante de Cimapluma" }, lvl = 58, o = "juego" }
  t[92169] = { name = { es = "El Pacto debe pagar" }, lvl = 59, o = "juego" }
  t[92171] = { name = { es = "Nuevas cotas" }, lvl = 58, o = "juego" }
  t[92189] = { name = { es = "De vuelta al tajo" }, lvl = 57, o = "juego" }
  t[92317] = { name = { es = "Vida robada" }, lvl = 58, o = "juego" }
  t[92328] = { name = { es = "Máquinas de asedio" }, lvl = 56, o = "juego" }
  t[92329] = { name = { es = "Montar un escándalo" }, lvl = 60, o = "juego" }
  t[92335] = { name = { es = "Ascenso de las Cenizas de la Legión" }, lvl = 59, o = "juego" }
  t[92343] = { name = { es = "La raíz de todo" }, lvl = 55, o = "juego" }
  t[92344] = { name = { es = "La raíz de todo" }, lvl = 55, o = "juego" }
  t[92345] = { name = { es = "Bajo Nordrassil" }, lvl = 55, o = "juego" }
  t[92346] = { name = { es = "Bajo Nordrassil" }, lvl = 55, o = "juego" }
  t[92401] = { name = { es = "Una petición aterradora", en = "A Frightened Request" }, giver = { 250686 }, lvl = 22, req = 15, races = { 2, 5, 6, 8, 96 }, turnin = { 250686 }, items = { 251485, 251486 }, o = "juego" }
  t[92415] = { name = { es = "Recuerda el amor que te tengo", en = "Remember That I Love You" }, giver = { 250657 }, lvl = 22, req = 15, next = 95161, races = { 1, 3, 4, 7, 95 }, turnin = { 14450 }, o = "juego" }
  t[92421] = { name = { es = "Justicia de la Luz", en = "Light's Justice" }, giver = { 266484 }, lvl = 22, req = 15, races = { 2, 5, 6, 8, 96 }, turnin = { 266484 }, items = { 279874, 279875 }, o = "juego" }
  t[92422] = { name = { es = "La cólera de Rath'mael", en = "The Wrath of Rath'mael" }, giver = { 1495 }, lvl = 22, req = 15, races = { 2, 5, 6, 8, 96 }, prevAny = { 99156 }, turnin = { 251001 }, items = { 251533, 251534 }, o = "juego" }
  t[92432] = { name = { es = "Una petición alarmante", en = "An Alarming Request" }, lvl = 33, req = 30, next = 92458, races = { 1, 3, 4, 7, 95 }, giver = { 247264 }, turnin = { 269127 }, o = "juego" }
  t[92433] = { name = { es = "Nos vamos a poner las botas" }, lvl = 57, o = "juego" }
  t[92434] = { name = { es = "Sangre en las calles", en = "Blood in the Streets" }, lvl = 34, req = 30, next = 96984, races = { 2, 5, 6, 8, 96 }, prevAny = { 545 }, giver = { 2410 }, turnin = { 269127 }, o = "juego" }
  t[92446] = { name = { es = "Rascacabezas" }, lvl = 60, o = "juego" }
  t[92449] = { name = { es = "Adiós a la Plaga" }, lvl = 58, o = "juego" }
  t[92454] = { name = { es = "¡Te damos la bienvenida!" }, lvl = 1, o = "juego" }
  t[92456] = { name = { es = "Una muestra verde", en = "A Green Sample" }, lvl = 33, giver = { 5502 }, req = 24, races = { 1, 3, 4, 7, 95 }, turnin = { 5502 }, items = { 279835, 279836 }, o = "juego" }
  t[92457] = { name = { es = "Arcana famélica", en = "Starving Arcane" }, lvl = 33, giver = { 247264 }, req = 24, races = { 1, 3, 4, 7, 95 }, prevAny = { 92432 }, turnin = { 269127 }, items = { 279837, 279838 }, o = "juego" }
  t[92458] = { name = { es = "El corazón de la perturbación", en = "Heart of Disruption" }, lvl = 33, giver = { 247264 }, req = 24, next = 92459, races = { 1, 3, 4, 7, 95 }, prevAny = { 92432 }, excl = { 96984 }, turnin = { 269127 }, items = { 279839, 279840, 279841 }, o = "juego" }
  t[92459] = { name = { es = "Amistad con el Kirin Tor" }, lvl = 33, o = "juego" }
  t[92466] = { name = { es = "La llamada de la tierra" }, lvl = 4, o = "juego" }
  t[92467] = { name = { es = "La llamada de la tierra" }, lvl = 4, o = "juego" }
  t[92468] = { name = { es = "La llamada de la tierra" }, lvl = 4, o = "juego" }
  t[92479] = { name = { es = "Una carta garabateada" }, lvl = 1, xp = 40, giver = { 197 }, turnin = { 248415 }, o = "juego" }
  t[92481] = { name = { es = "El estudio de lo Arcano" }, o = "juego" }
  t[92482] = { name = { es = "La senda del cazador" }, o = "juego" }
  t[92483] = { name = { es = "Un hogar entre las sombras" }, o = "juego" }
  t[92484] = { name = { es = "Uno con los elementos" }, lvl = 2, o = "juego" }
  t[92485] = { name = { es = "El estudio de la naturaleza" }, o = "juego" }
  t[92489] = { name = { es = "Poder sobrecogedor", en = "Power Overwhelming" }, lvl = 33, giver = { 5694 }, req = 24, races = { 1, 3, 4, 7, 95 }, turnin = { 5694 }, items = { 251962, 279849 }, o = "juego" }
  t[92500] = { name = { es = "Un trozo de cielo" }, lvl = 58, o = "juego" }
  t[92519] = { name = { es = "Suministros para la enfermería" }, lvl = 36, o = "juego" }
  t[92521] = { name = { es = "La torre demoníaca" }, o = "juego" }
  t[92532] = { name = { es = "La senda del guerrero" }, o = "juego" }
  t[92533] = { name = { es = "Herramientas retorcidas" }, lvl = 60, o = "juego" }
  t[92591] = { name = { es = "Muerte definitiva" }, lvl = 59, o = "juego" }
  t[92592] = { name = { es = "Muerte definitiva" }, lvl = 59, o = "juego" }
  t[92593] = { name = { es = "Avalancha de corrupción" }, lvl = 59, o = "juego" }
  t[92594] = { name = { es = "Reducido a astillas" }, lvl = 56, o = "juego" }
  t[92609] = { name = { es = "Por un puñado de plumas" }, lvl = 57, o = "juego" }
  t[92612] = { name = { es = "Ayuda de Claro de la Luna" }, lvl = 58, o = "juego" }
  t[92702] = { name = { es = "Ramificación" }, lvl = 56, o = "juego" }
  t[92707] = { name = { es = "Brazales colosales" }, lvl = 33, o = "juego" }
  t[92742] = { name = { es = "Probar los pozos", en = "Testing the Wells" }, lvl = 12, xp = 474, giver = { 253092 }, turnin = { 253092 }, req = 9, races = { 1, 3, 4, 7, 95 }, o = "juego" }
  t[92743] = { name = { es = "Una corona para un conquistador" }, lvl = 40, o = "juego" }
  t[92744] = { name = { es = "Branquias de múrloc", en = "Murloc Gills" }, lvl = 12, xp = 474, giver = { 253092 }, turnin = { 253092 }, req = 9, races = { 1, 3, 4, 7, 95 }, o = "juego" }
  t[92745] = { name = { es = "El estado de las minas", en = "The State of the Mines" }, lvl = 14, xp = 505, giver = { 253092 }, turnin = { 253092 }, req = 9, next = 92747, races = { 1, 3, 4, 7, 95 }, prev = { 92742, 92744 }, o = "juego" }
  t[92747] = { name = { es = "Espionaje en Arroyo de la Luna", en = "Moonbrook Espionage" }, lvl = 15, xp = 824, giver = { 253092 }, turnin = { 253092 }, req = 9, next = 92748, races = { 1, 3, 4, 7, 95 }, prevAny = { 92745 }, o = "juego" }
  t[92748] = { name = { es = "Consultoría explosiva", en = "Explosive Consultation" }, lvl = 16, xp = 592, giver = { 253092 }, turnin = { 11026 }, req = 9, races = { 1, 3, 4, 7, 95 }, prevAny = { 92747 }, o = "juego" }
  t[92749] = { name = { es = "Un plan explosivo", en = "A Dynamite Plan" }, lvl = 16, xp = 592, giver = { 11026 }, req = 9, races = { 1, 3, 4, 7, 95 }, prevAny = { 92748 }, turnin = { 11026 }, o = "juego" }
  t[92750] = { name = { es = "Detonación a distancia", en = "Detonation at a Distance" }, lvl = 16, xp = 124, giver = { 11026 }, req = 9, next = 92751, races = { 1, 3, 4, 7, 95 }, prevAny = { 92748 }, turnin = { 1325 }, o = "juego" }
  t[92751] = { name = { es = "Detonación a distancia", en = "Detonation at a Distance" }, lvl = 16, req = 9, races = { 1, 3, 4, 7, 95 }, prevAny = { 92750 }, giver = { 1325 }, turnin = { 11026 }, o = "juego" }
  t[92752] = { name = { es = "Consultoría explosiva", en = "Explosive Consultation" }, lvl = 16, req = 9, next = 92753, races = { 1, 3, 4, 7, 95 }, prev = { 92749, 92751 }, giver = { 11026 }, turnin = { 253092 }, o = "juego" }
  t[92753] = { name = { es = "Destrucción en las Minas de la Muerte", en = "Destruction in Deadmines" }, giver = { 253092 }, lvl = 18, req = 9, next = 92819, races = { 1, 3, 4, 7, 95 }, prevAny = { 92752 }, turnin = { 253279 }, o = "juego" }
  t[92754] = { name = { es = "Se necesita protección contra las Sombras" }, lvl = 35, o = "juego" }
  t[92755] = { name = { es = "Misticismo misterioso" }, lvl = 35, o = "juego" }
  t[92814] = { name = { es = "Necesito un sastre" }, lvl = 35, o = "juego" }
  t[92817] = { name = { es = "Maestría con el cuero" }, lvl = 35, o = "juego" }
  t[92818] = { name = { es = "Hachas de hierro grandes no, MASIVAS" }, lvl = 35, o = "juego" }
  t[92819] = { name = { es = "Destrucción en las Minas de la Muerte" }, lvl = 18, o = "juego" }
  t[92833] = { name = { es = "La caída de Ve'han" }, lvl = 60, o = "juego" }
  t[92841] = { name = { es = "El Valle de los Huesos" }, lvl = 40, o = "juego" }
  t[92842] = { name = { es = "Un primo lejano" }, lvl = 55, o = "juego" }
  t[92844] = { name = { es = "Montaña de huesos" }, lvl = 42, o = "juego" }
  t[92846] = { name = { es = "Nigromantes desterrados" }, lvl = 40, o = "juego" }
  t[92847] = { name = { es = "Lágrimas corruptoras" }, lvl = 42, o = "juego" }
  t[92858] = { name = { es = "SE BUSCA: Ohk'zi" }, lvl = 43, o = "juego" }
  t[92859] = { name = { es = "El velo de la naturaleza invernal" }, lvl = 60, o = "juego" }
  t[92867] = { name = { es = "Una tierra que proteger" }, lvl = 39, o = "juego" }
  t[92872] = { name = { es = "Pasos obedientes" }, lvl = 38, o = "juego" }
  t[92873] = { name = { es = "Prueba de valía" }, lvl = 41, o = "juego" }
  t[92878] = { name = { es = "Sin palabras" }, lvl = 43, o = "juego" }
  t[92880] = { name = { es = "Regreso a Valanaar" }, o = "juego" }
  t[92893] = { name = { es = "Sin piedad para los débiles" }, lvl = 42, o = "juego" }
  t[92894] = { name = { es = "Reanimación de huesos" }, lvl = 40, o = "juego" }
  t[92909] = { name = { es = "Cosechar a los cosechadores" }, lvl = 15, xp = 824, giver = { 253395 }, turnin = { 253395 }, o = "juego" }
  t[92910] = { name = { es = "Cosechar a los cosechadores" }, lvl = 15, o = "juego" }
  t[92911] = { name = { es = "Cosechar a los cosechadores" }, lvl = 15, o = "juego" }
  t[92914] = { name = { es = "Pilones extraños" }, lvl = 43, o = "juego" }
  t[92959] = { name = { es = "Los ancianos moribundos" }, lvl = 56, o = "juego" }
  t[92960] = { name = { es = "Esencia efímera extraída" }, lvl = 59, o = "juego" }
  t[93016] = { name = { es = "Una breve lección de historia" }, lvl = 43, o = "juego" }
  t[93030] = { name = { es = "El Caballero Doliente" }, lvl = 58, o = "juego" }
  t[93034] = { name = { es = "El Valle de los Huesos" }, lvl = 38, o = "juego" }
  t[93035] = { name = { es = "Devastación devastadora" }, lvl = 38, o = "juego" }
  t[93037] = { name = { es = "Desterrando a los desterrados" }, lvl = 40, o = "juego" }
  t[93041] = { name = { es = "Enfrentarse a la verdad" }, lvl = 38, o = "juego" }
  t[93044] = { name = { es = "Un llanto purificador" }, lvl = 38, o = "juego" }
  t[93045] = { name = { es = "Una teoría a prueba" }, lvl = 38, o = "juego" }
  t[93058] = { name = { es = "Salvar a los nuestros" }, lvl = 42, o = "juego" }
  t[93062] = { name = { es = "Entierro de huesos" }, lvl = 42, o = "juego" }
  t[93066] = { name = { es = "Retiro Erizapúas" }, lvl = 43, o = "juego" }
  t[93072] = { name = { es = "Soluciones a largo plazo" }, lvl = 43, o = "juego" }
  t[93122] = { name = { es = "Vigilancia de los Magram", en = "Checking Things Out" }, lvl = 43, req = 35, next = 93128, races = { 2, 5, 6, 8, 96 }, prev = { 93058, 93062 }, giver = { 253177 }, turnin = { 253177 }, o = "juego" }
  t[93125] = { name = { es = "Vuelta a casa" }, lvl = 43, o = "juego" }
  t[93127] = { name = { es = "Centinelas de la cima" }, lvl = 60, o = "juego" }
  t[93128] = { name = { es = "Khan Jehn", en = "Khan Jehn" }, lvl = 42, req = 35, prevAny = { 93122 }, giver = { 253177 }, turnin = { 5397 }, items = { 271802 }, races = { 2, 5, 6, 8, 96 }, best = 3, weapons = { { id = 271802, classes = 1115, name = { es = "Cachiporra de virtudes traicionadas", en = "Bludgeon of Betrayed Virtues" } } }, o = "juego" }
  t[93129] = { name = { es = "Amenaza de inanición" }, lvl = 43, o = "juego" }
  t[93160] = { name = { es = "La recompensa del bosque" }, o = "juego" }
  t[93161] = { name = { es = "La empuñadura ancestral" }, lvl = 16, o = "juego" }
  t[93162] = { name = { es = "Cabeza del Obliterador" }, lvl = 50, o = "juego" }
  t[93163] = { name = { es = "El corazón del obliterador" }, lvl = 50, o = "juego" }
  t[93172] = { name = { es = "Libera a los huecos" }, o = "juego" }
  t[93176] = { name = { es = "Amiguitos por doquier" }, lvl = 35, o = "juego" }
  t[93188] = { name = { es = "Volver con Orgrul", en = "Return to Orgrul" }, lvl = 43, req = 30, next = 93196, prev = { 93072, 93129 }, giver = { 253851 }, turnin = { 253136 }, o = "juego" }
  t[93196] = { name = { es = "Khan Jehn", en = "Khan Jehn" }, lvl = 42, req = 35, races = { 2, 5, 6, 8, 96 }, prevAny = { 93188 }, giver = { 253136 }, turnin = { 254357 }, items = { 271800, 271804 }, best = 3, weapons = { { id = 271800, classes = 1031, name = { es = "Armamento Magram saqueado", en = "Scavenged Magram Armament" } }, { id = 271804, classes = 1115, name = { es = "Maza machacalmas", en = "Soulsplatter Mace" } } }, o = "juego" }
  t[93197] = { name = { es = "Comunicación sanadora" }, lvl = 58, next = 93406, giver = { 243815 }, turnin = { 11118 }, o = "juego" }
  t[93224] = { name = { es = "Tótems de los centauros tallados" }, lvl = 40, o = "juego" }
  t[93225] = { name = { es = "Tótems de los centauros tallados" }, lvl = 40, o = "juego" }
  t[93226] = { name = { es = "Amistad comprada: Magram" }, lvl = 45, o = "juego" }
  t[93227] = { name = { es = "Amistad comprada: Gelkis" }, lvl = 45, o = "juego" }
  t[93269] = { name = { es = "Responder al correo" }, lvl = 58, prevAny = { 93406 }, giver = { 11118 }, turnin = { 243815 }, bag = 18, o = "juego" }
  t[93341] = { name = { es = "Jardines Desolados" }, lvl = 43, o = "juego" }
  t[93362] = { name = { es = "Flores de otro día" }, lvl = 43, o = "juego" }
  t[93383] = { name = { es = "Contenido bajo presión" }, lvl = 57, o = "juego" }
  t[93394] = { name = { es = "Conocer al magister" }, lvl = 43, o = "juego" }
  t[93404] = { name = { es = "Podredumbre y remordimiento", en = "Rot and Regret" }, lvl = 49, giver = { 254674 }, req = 35, next = 93601, prevAny = { 93594 }, turnin = { 254674 }, items = { 272187 }, best = 3, o = "juego" }
  t[93406] = { name = { es = "Entregas descongeladas" }, lvl = 56, req = 56, prevAny = { 93197 }, giver = { 11118 }, turnin = { 11118 }, o = "juego" }
  t[93407] = { name = { es = "Una espina en la pata" }, lvl = 60, o = "juego" }
  t[93422] = { name = { es = "Eliminación de Endrinos" }, lvl = 60, o = "juego" }
  t[93429] = { name = { es = "Sangre de mi sangre" }, lvl = 35, o = "juego" }
  t[93430] = { name = { es = "Recuperar el cebo" }, lvl = 35, o = "juego" }
  t[93443] = { name = { es = "El cajón de transporte perdido" }, lvl = 36, o = "juego" }
  t[93444] = { name = { es = "Un cebo para la bestia" }, lvl = 60, o = "juego" }
  t[93450] = { name = { es = "Problemas fantasmales" }, lvl = 42, o = "juego" }
  t[93464] = { name = { es = "El mago visitante" }, lvl = 38, o = "juego" }
  t[93465] = { name = { es = "Notas sobre la draenetista" }, lvl = 40, o = "juego" }
  t[93510] = { name = { es = "Despertar recuerdos" }, lvl = 58, o = "juego" }
  t[93521] = { name = { es = "Desafío a los dioses" }, lvl = 60, o = "juego" }
  t[93546] = { name = { es = "La mena de hierro espectral" }, lvl = 42, o = "juego" }
  t[93547] = { name = { es = "Una solución espinosa" }, lvl = 60, o = "juego" }
  t[93551] = { name = { es = "Alabanza" }, lvl = 58, o = "juego" }
  t[93567] = { name = { es = "Mantenerse a flote" }, lvl = 58, o = "juego" }
  t[93568] = { name = { es = "La collera parcialmente digerida" }, lvl = 45, o = "juego" }
  t[93572] = { name = { es = "Al servicio de los draenei" }, lvl = 55, o = "juego" }
  t[93574] = { name = { es = "El caparazón de Comecarroña" }, lvl = 45, o = "juego" }
  t[93584] = { name = { es = "El final del culto" }, lvl = 60, o = "juego" }
  t[93585] = { name = { es = "Esta es mi Luz" }, lvl = 34, o = "juego" }
  t[93594] = { name = { es = "El alma del bosque", en = "Word of the Woods" }, lvl = 43, req = 35, next = 93404, prevAny = { 93341 }, giver = { 254578 }, turnin = { 254674 }, o = "juego" }
  t[93601] = { name = { es = "La culpa, para otro" }, lvl = 45, o = "juego" }
  t[93604] = { name = { es = "La sangre de Agamaggan" }, lvl = 45, o = "juego" }
  t[93606] = { name = { es = "No se dirigen el gruñido" }, lvl = 45, o = "juego" }
  t[93609] = { name = { es = "Collar abandonado" }, lvl = 45, o = "juego" }
  t[93615] = { name = { es = "Gatitos traviesitos" }, lvl = 57, o = "juego" }
  t[93617] = { name = { es = "Presa y depredador" }, lvl = 57, o = "juego" }
  t[93644] = { name = { es = "El diario ajado" }, lvl = 45, o = "juego" }
  t[93663] = { name = { es = "Perdido en tránsito" }, lvl = 35, o = "juego" }
  t[93678] = { name = { es = "Notas resumidas sobre la draenetista" }, lvl = 40, o = "juego" }
  t[93679] = { name = { es = "Visiones de otro" }, lvl = 55, o = "juego" }
  t[93680] = { name = { es = "La llave de la ciudad" }, lvl = 33, o = "juego" }
  t[93684] = { name = { es = "El Encontrado" }, lvl = 55, o = "juego" }
  t[93685] = { name = { es = "Al servicio de Kum'isha" }, lvl = 55, o = "juego" }
  t[93689] = { name = { es = "Amistad con el Kirin Tor" }, lvl = 33, o = "juego" }
  t[93747] = { name = { es = "De la violencia al verdor" }, lvl = 56, o = "juego" }
  t[93759] = { name = { es = "La cosecha de la naturaleza" }, lvl = 56, o = "juego" }
  t[93773] = { name = { es = "El pacto" }, lvl = 58, o = "juego" }
  t[93786] = { name = { es = "Un mensaje sangriento" }, lvl = 36, o = "juego" }
  t[93787] = { name = { es = "Botín en la granja" }, lvl = 36, o = "juego" }
  t[93788] = { name = { es = "Hojas prestadas" }, lvl = 38, o = "juego" }
  t[93791] = { name = { es = "Hablar con Belann", en = "Speak with Belann" }, lvl = 10, req = 10, next = 93797, classes = { "MAGE" }, races = { 1, 3, 4, 7, 95 }, giver = { 252373, 256507 }, turnin = { 256507 }, o = "juego" }
  t[93797] = { name = { es = "Ramas en el viento", en = "Boughs in the Wind" }, lvl = 10, req = 10, classes = { "MAGE" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 93791 }, giver = { 256507 }, turnin = { 256507 }, items = { 250344, 263430 }, o = "juego" }
  t[93825] = { name = { es = "Bendiciones en la corteza" }, lvl = 57, o = "juego" }
  t[93826] = { name = { es = "Muerte a los Muertobosque" }, lvl = 57, o = "juego" }
  t[93827] = { name = { es = "Resguardos azotados por el viento" }, lvl = 58, o = "juego" }
  t[93828] = { name = { es = "Hierbas de las oquedades" }, lvl = 57, o = "juego" }
  t[93830] = { name = { es = "Agua de Hyjal" }, lvl = 57, o = "juego" }
  t[93831] = { name = { es = "Mermelada patadulce" }, lvl = 57, o = "juego" }
  t[93832] = { name = { es = "Pulverizar a los vigías de piedra" }, lvl = 58, o = "juego" }
  t[93833] = { name = { es = "Sabiduría sañosa" }, lvl = 57, o = "juego" }
  t[93834] = { name = { es = "Alfazaques excavadores" }, lvl = 57, o = "juego" }
  t[93848] = { name = { es = "Un trabajo bien hecho" }, lvl = 60, o = "juego" }
  t[93952] = { name = { es = "Equilibrio mediante la fuerza" }, lvl = 57, o = "juego" }
  t[93971] = { name = { es = "Informe de exploración de Farholde" }, lvl = 45, o = "juego" }
  t[93976] = { name = { es = "La comerciante goblin" }, lvl = 36, o = "juego" }
  t[94003] = { name = { es = "El baluarte Rompecielos", en = "The Skybreaker Bulwark" }, lvl = 10, req = 10, classes = { "WARRIOR" }, races = { 95, 96 }, giver = { 252377 }, turnin = { 252377 }, items = { 275290 }, o = "juego" }
  t[94004] = { name = { es = "Libranza del artesano: elixir de fuerza de ogro" }, lvl = 60, o = "juego" }
  t[94006] = { name = { es = "El gran espíritu de Ursera", en = "The Great Ursera Spirit" }, lvl = 10, req = 10, next = 94638, classes = { "DRUID" }, races = { 95, 96 }, giver = { 252359 }, turnin = { 255853 }, o = "juego" }
  t[94007] = { name = { es = "Domar a la bestia", en = "Taming the Beast" }, lvl = 10, req = 10, classes = { "HUNTER" }, races = { 95, 96 }, giver = { 254084 }, turnin = { 252389 }, o = "juego" }
  t[94013] = { name = { es = "Domar a la bestia", en = "Taming the Beast" }, lvl = 10, req = 10, next = 94050, classes = { "HUNTER" }, races = { 95 }, prevAny = { 94979 }, excl = { 6063 }, giver = { 252389 }, turnin = { 252389 }, o = "juego" }
  t[94050] = { name = { es = "Entrenar a la bestia", en = "Training the Beast" }, lvl = 10, req = 10, classes = { "HUNTER" }, races = { 95 }, prevAny = { 94013 }, giver = { 252389 }, turnin = { 254411 }, o = "juego" }
  t[94212] = { name = { es = "Libranza del artesano: elixir de sabiduría" }, lvl = 60, o = "juego" }
  t[94213] = { name = { es = "Libranza del artesano: poción de maná inferior" }, lvl = 60, o = "juego" }
  t[94214] = { name = { es = "Libranza del artesano: poción de Protección contra las Sombras" }, lvl = 60, o = "juego" }
  t[94215] = { name = { es = "Libranza del artesano: poción de acción libre" }, lvl = 60, o = "juego" }
  t[94216] = { name = { es = "Libranza del artesano: elixir de agilidad inferior" }, lvl = 60, o = "juego" }
  t[94217] = { name = { es = "Libranza del artesano: elixir de sangre de trol inferior" }, lvl = 60, o = "juego" }
  t[94218] = { name = { es = "Libranza del artesano: elixir de defensa" }, lvl = 60, o = "juego" }
  t[94219] = { name = { es = "Libranza del artesano: jarabe de respiración acuática" }, lvl = 60, o = "juego" }
  t[94220] = { name = { es = "Libranza del artesano: daga con empuñadura de perla" }, lvl = 60, o = "juego" }
  t[94221] = { name = { es = "Libranza del artesano: vara dorada" }, lvl = 60, o = "juego" }
  t[94222] = { name = { es = "Libranza del artesano: martillo iridiscente" }, lvl = 60, o = "juego" }
  t[94223] = { name = { es = "Libranza del artesano: llave maestra de plata" }, lvl = 60, o = "juego" }
  t[94224] = { name = { es = "Libranza del artesano: maza de bronce pesada" }, lvl = 60, o = "juego" }
  t[94225] = { name = { es = "Libranza del artesano: leotardos de bronce basto" }, lvl = 60, o = "juego" }
  t[94226] = { name = { es = "Libranza del artesano: guanteletes de hierro verdes" }, lvl = 60, o = "juego" }
  t[94227] = { name = { es = "Libranza del artesano: cuchillo de bronce grande" }, lvl = 60, o = "juego" }
  t[94228] = { name = { es = "Libranza del artesano: botas de hierro verdes" }, lvl = 60, o = "juego" }
  t[94229] = { name = { es = "Libranza del artesano: catalejo ornamentado" }, lvl = 60, o = "juego" }
  t[94230] = { name = { es = "Libranza del artesano: oveja explosiva" }, lvl = 60, o = "juego" }
  t[94231] = { name = { es = "Libranza del artesano: rifle de vista lunar" }, lvl = 60, o = "juego" }
  t[94232] = { name = { es = "Libranza del artesano: recombobulador menor" }, lvl = 60, o = "juego" }
  t[94233] = { name = { es = "Libranza del artesano: cerradura de prácticas" }, lvl = 60, o = "juego" }
  t[94234] = { name = { es = "Libranza del artesano: gafas de las Sombras" }, lvl = 60, o = "juego" }
  t[94235] = { name = { es = "Libranza del artesano: mando universal gnómico" }, lvl = 60, o = "juego" }
  t[94236] = { name = { es = "Libranza del artesano: bomba de bronce grande" }, lvl = 60, o = "juego" }
  t[94237] = { name = { es = "Libranza del artesano: proyectil artesanal sólido" }, lvl = 60, o = "juego" }
  t[94238] = { name = { es = "Libranza del artesano: bola de cuero pesado" }, lvl = 60, o = "juego" }
  t[94239] = { name = { es = "Libranza del artesano: pantalones de cuero refinado" }, lvl = 60, o = "juego" }
  t[94240] = { name = { es = "Libranza del artesano: guantes de herborista" }, lvl = 60, o = "juego" }
  t[94241] = { name = { es = "Libranza del artesano: túnica de cuero oscuro" }, lvl = 60, o = "juego" }
  t[94242] = { name = { es = "Libranza del artesano: guantes de ratero" }, lvl = 60, o = "juego" }
  t[94243] = { name = { es = "Libranza del artesano: carcaj pesado" }, lvl = 60, o = "juego" }
  t[94244] = { name = { es = "Libranza del artesano: hombreras de cuero oscuro" }, lvl = 60, o = "juego" }
  t[94245] = { name = { es = "Libranza del artesano: guantes barbáricos" }, lvl = 60, o = "juego" }
  t[94246] = { name = { es = "Libranza del artesano: guantes de cría de dragón rojo" }, lvl = 60, o = "juego" }
  t[94247] = { name = { es = "Libranza del artesano: toga de zahorí inferior" }, lvl = 60, o = "juego" }
  t[94248] = { name = { es = "Libranza del artesano: mono azul" }, lvl = 60, o = "juego" }
  t[94249] = { name = { es = "Libranza del artesano: caperuza de seda azur" }, lvl = 60, o = "juego" }
  t[94250] = { name = { es = "Libranza del artesano: talega de seda pequeña" }, lvl = 60, o = "juego" }
  t[94251] = { name = { es = "Libranza del artesano: pantalones de fénix" }, lvl = 60, o = "juego" }
  t[94252] = { name = { es = "Libranza del artesano: botas de lana roja" }, lvl = 60, o = "juego" }
  t[94253] = { name = { es = "Libranza del artesano: falda de colores" }, lvl = 60, o = "juego" }
  t[94254] = { name = { es = "Libranza del artesano: toga superior de adepto" }, lvl = 60, o = "juego" }
  t[94255] = { name = { es = "Libranza del artesano: zapatillas de seda de araña" }, lvl = 60, o = "juego" }
  t[94256] = { name = { es = "Libranza del artesano: poción de protección contra la Escarcha" }, lvl = 60, o = "juego" }
  t[94257] = { name = { es = "Libranza del artesano: poción de invisibilidad inferior" }, lvl = 60, o = "juego" }
  t[94258] = { name = { es = "Libranza del artesano: poción de escudo de piedra inferior" }, lvl = 60, o = "juego" }
  t[94259] = { name = { es = "Libranza del artesano: poción de protección contra la Naturaleza" }, lvl = 60, o = "juego" }
end bloque() end
do local function bloque()
  t[94260] = { name = { es = "Libranza del artesano: jarabe Ojo de gato" }, lvl = 60, o = "juego" }
  t[94261] = { name = { es = "Libranza del artesano: gran poción de cólera" }, lvl = 60, o = "juego" }
  t[94262] = { name = { es = "Libranza del artesano: poción de maná" }, lvl = 60, o = "juego" }
  t[94263] = { name = { es = "Libranza del artesano: poción de protección contra el Fuego" }, lvl = 60, o = "juego" }
  t[94264] = { name = { es = "Libranza del artesano: aceite de las Sombras" }, lvl = 60, o = "juego" }
  t[94265] = { name = { es = "Libranza del artesano: combustible de cohete goblin" }, lvl = 60, o = "juego" }
  t[94266] = { name = { es = "Libranza del artesano: elixir de agilidad" }, lvl = 60, o = "juego" }
  t[94267] = { name = { es = "Libranza del artesano: poción de atriplex salvaje" }, lvl = 60, o = "juego" }
  t[94268] = { name = { es = "Libranza del artesano: yelmo de placas de acero" }, lvl = 60, o = "juego" }
  t[94269] = { name = { es = "Libranza del artesano: cilindro de mitril taraceado" }, lvl = 60, o = "juego" }
  t[94270] = { name = { es = "Libranza del artesano: cadena de lucha de acero" }, lvl = 60, o = "juego" }
  t[94271] = { name = { es = "Libranza del artesano: hombreras de mitril ornamentado" }, lvl = 60, o = "juego" }
  t[94272] = { name = { es = "Libranza del artesano: hacha azul relumbrante" }, lvl = 60, o = "juego" }
  t[94273] = { name = { es = "Libranza del artesano: espada ancha de acero lunar" }, lvl = 60, o = "juego" }
  t[94274] = { name = { es = "Libranza del artesano: almófar de escamas doradas" }, lvl = 60, o = "juego" }
  t[94275] = { name = { es = "Libranza del artesano: piedra de afilar sólida" }, lvl = 60, o = "juego" }
  t[94276] = { name = { es = "Libranza del artesano: hoja de mitril maligna" }, lvl = 60, o = "juego" }
  t[94277] = { name = { es = "Libranza del artesano: vara de veraplata" }, lvl = 60, o = "juego" }
  t[94278] = { name = { es = "Libranza del artesano: guanteletes de escamas doradas" }, lvl = 60, o = "juego" }
  t[94279] = { name = { es = "Libranza del artesano: hacha de mitril pesado" }, lvl = 60, o = "juego" }
  t[94280] = { name = { es = "Libranza del artesano: dragonizo mecánico" }, lvl = 60, o = "juego" }
  t[94281] = { name = { es = "Libranza del artesano: muñeco-diana avanzado" }, lvl = 60, o = "juego" }
  t[94282] = { name = { es = "Libranza del artesano: monóculo de artesano" }, lvl = 60, o = "juego" }
  t[94283] = { name = { es = "Libranza del artesano: mina terrestre goblin" }, lvl = 60, o = "juego" }
  t[94284] = { name = { es = "Libranza del artesano: ultragafas Ojo de gato" }, lvl = 60, o = "juego" }
  t[94285] = { name = { es = "Libranza del artesano: activador inestable" }, lvl = 60, o = "juego" }
  t[94286] = { name = { es = "Libranza del artesano: bomba cegadora" }, lvl = 60, o = "juego" }
  t[94287] = { name = { es = "Libranza del artesano: gafas de Fuego" }, lvl = 60, o = "juego" }
  t[94288] = { name = { es = "Libranza del artesano: bomba de fragmentación de mitril" }, lvl = 60, o = "juego" }
  t[94289] = { name = { es = "Libranza del artesano: microajustador giromático" }, lvl = 60, o = "juego" }
  t[94290] = { name = { es = "Libranza del artesano: juego de reparación mecánico" }, lvl = 60, o = "juego" }
  t[94291] = { name = { es = "Libranza del artesano: bomba Hierro Negro" }, lvl = 60, o = "juego" }
  t[94292] = { name = { es = "Libranza del artesano: sombrero de cuero cómodo" }, lvl = 60, o = "juego" }
  t[94293] = { name = { es = "Libranza del artesano: capa de guardián" }, lvl = 60, o = "juego" }
  t[94294] = { name = { es = "Libranza del artesano: brazales oscurecidos" }, lvl = 60, o = "juego" }
  t[94295] = { name = { es = "Libranza del artesano: casco de cuero salvaje" }, lvl = 60, o = "juego" }
  t[94296] = { name = { es = "Libranza del artesano: hombreras de cuero salvaje" }, lvl = 60, o = "juego" }
  t[94297] = { name = { es = "Libranza del artesano: carcaj rápido" }, lvl = 60, o = "juego" }
  t[94298] = { name = { es = "Libranza del artesano: botas veloces" }, lvl = 60, o = "juego" }
  t[94299] = { name = { es = "Libranza del artesano: hombreras Nochefugaz" }, lvl = 60, o = "juego" }
  t[94300] = { name = { es = "Libranza del artesano: máscara de gran vudú" }, lvl = 60, o = "juego" }
  t[94301] = { name = { es = "Libranza del artesano: toga de gran vudú" }, lvl = 60, o = "juego" }
  t[94302] = { name = { es = "Libranza del artesano: coraza de caparazón de tortuga" }, lvl = 60, o = "juego" }
  t[94303] = { name = { es = "Libranza del artesano: faltriquera de munición de cuero grueso" }, lvl = 60, o = "juego" }
  t[94304] = { name = { es = "Libranza del artesano: bolsa de tejido mágico" }, lvl = 60, o = "juego" }
  t[94305] = { name = { es = "Libranza del artesano: guantes de tejido de sombra" }, lvl = 60, o = "juego" }
  t[94306] = { name = { es = "Libranza del artesano: toga de seda carmesí" }, lvl = 60, o = "juego" }
  t[94307] = { name = { es = "Libranza del artesano: toga de tejido de sombra" }, lvl = 60, o = "juego" }
  t[94308] = { name = { es = "Libranza del artesano: faltriquera de tejido mágico encantada" }, lvl = 60, o = "juego" }
  t[94309] = { name = { es = "Libranza del artesano: cinturón de estrella" }, lvl = 60, o = "juego" }
  t[94310] = { name = { es = "Libranza del artesano: jubón de tejido mágico negro" }, lvl = 60, o = "juego" }
  t[94311] = { name = { es = "Libranza del artesano: pantalones de tejido mágico rojos" }, lvl = 60, o = "juego" }
  t[94312] = { name = { es = "Libranza del artesano: camisa marcial naranja" }, lvl = 60, o = "juego" }
  t[94313] = { name = { es = "Libranza del artesano: máscara de bandido blanca" }, lvl = 60, o = "juego" }
  t[94314] = { name = { es = "Libranza del artesano: toga de paño cenizo" }, lvl = 60, o = "juego" }
  t[94315] = { name = { es = "Libranza del artesano: cinturón de seda terránea" }, lvl = 60, o = "juego" }
  t[94316] = { name = { es = "Libranza del artesano: poción de matanza de demonios" }, lvl = 60, o = "juego" }
  t[94317] = { name = { es = "Libranza del artesano: poción de letargo sin sueños" }, lvl = 60, o = "juego" }
  t[94318] = { name = { es = "Libranza del artesano: poción de Protección contra el Fuego superior" }, lvl = 60, o = "juego" }
  t[94319] = { name = { es = "Libranza del artesano: jarabe de detección de demonios" }, lvl = 60, o = "juego" }
  t[94320] = { name = { es = "Libranza del artesano: obsequio de Arthas" }, lvl = 60, o = "juego" }
  t[94321] = { name = { es = "Libranza del artesano: frasco de resistencia cromática" }, lvl = 60, o = "juego" }
  t[94322] = { name = { es = "Libranza del artesano: poción de invulnerabilidad limitada" }, lvl = 60, o = "juego" }
  t[94323] = { name = { es = "Libranza del artesano: poción rejuvenecedora sublime" }, lvl = 60, o = "juego" }
  t[94324] = { name = { es = "Libranza del artesano: piroagua destilada" }, lvl = 60, o = "juego" }
  t[94325] = { name = { es = "Libranza del artesano: diadema radiante" }, lvl = 60, o = "juego" }
  t[94326] = { name = { es = "Libranza del artesano: cinturón radiante" }, lvl = 60, o = "juego" }
  t[94327] = { name = { es = "Libranza del artesano: leotardos de guerra orcos" }, lvl = 60, o = "juego" }
  t[94328] = { name = { es = "Libranza del artesano: espuelas de mitril" }, lvl = 60, o = "juego" }
  t[94329] = { name = { es = "Libranza del artesano: torso de placas imperiales" }, lvl = 60, o = "juego" }
  t[94330] = { name = { es = "Libranza del artesano: guanteletes runa oscura" }, lvl = 60, o = "juego" }
  t[94331] = { name = { es = "Libranza del artesano: hacha de batalla de torio enorme" }, lvl = 60, o = "juego" }
  t[94332] = { name = { es = "Libranza del artesano: llave maestra de arcanita" }, lvl = 60, o = "juego" }
  t[94333] = { name = { es = "Libranza del artesano: chafarote de ébano" }, lvl = 60, o = "juego" }
  t[94334] = { name = { es = "Libranza del artesano: muñeco-diana obra maestra" }, lvl = 60, o = "juego" }
  t[94335] = { name = { es = "Libranza del artesano: lentes verdes" }, lvl = 60, o = "juego" }
  t[94336] = { name = { es = "Libranza del artesano: sapo mecánico casi vivo" }, lvl = 60, o = "juego" }
  t[94337] = { name = { es = "Libranza del artesano: Roboalarma gnómica" }, lvl = 60, o = "juego" }
  t[94338] = { name = { es = "Libranza del artesano: pinzas de batería goblin XL" }, lvl = 60, o = "juego" }
  t[94339] = { name = { es = "Libranza del artesano: robot de reparaciones de campo 74A" }, lvl = 60, o = "juego" }
  t[94340] = { name = { es = "Libranza del artesano: transformador de veraplata" }, lvl = 60, o = "juego" }
  t[94341] = { name = { es = "Libranza del artesano: mira de francotirador" }, lvl = 60, o = "juego" }
  t[94342] = { name = { es = "Libranza del artesano: yeti mecánico tranquilo" }, lvl = 60, o = "juego" }
  t[94343] = { name = { es = "Libranza del artesano: pantalones de cuero maligno" }, lvl = 60, o = "juego" }
  t[94344] = { name = { es = "Libranza del artesano: disfraz de ogro Gordok" }, lvl = 60, o = "juego" }
  t[94345] = { name = { es = "Libranza del artesano: coraza volcánica" }, lvl = 60, o = "juego" }
  t[94346] = { name = { es = "Libranza del artesano: cinta de cuero rúnico" }, lvl = 60, o = "juego" }
  t[94347] = { name = { es = "Libranza del artesano: brazales de cuero maligno" }, lvl = 60, o = "juego" }
  t[94348] = { name = { es = "Libranza del artesano: jubón quimérico" }, lvl = 60, o = "juego" }
  t[94349] = { name = { es = "Libranza del artesano: yelmo de escórpido pesado" }, lvl = 60, o = "juego" }
  t[94350] = { name = { es = "Libranza del artesano: brazales de cuero rúnico" }, lvl = 60, o = "juego" }
  t[94351] = { name = { es = "Libranza del artesano: botas sable de hielo" }, lvl = 60, o = "juego" }
  t[94352] = { name = { es = "Libranza del artesano: turbante de tejido zahorí" }, lvl = 60, o = "juego" }
  t[94353] = { name = { es = "Libranza del artesano: bolsa de paño rúnico" }, lvl = 60, o = "juego" }
  t[94354] = { name = { es = "Libranza del artesano: botas de paño rúnico" }, lvl = 60, o = "juego" }
  t[94355] = { name = { es = "Libranza del artesano: chaqueta de esmoquin" }, lvl = 60, o = "juego" }
  t[94356] = { name = { es = "Libranza del artesano: botas de tela vil" }, lvl = 60, o = "juego" }
  t[94357] = { name = { es = "Libranza del artesano: bolsa de hierbas Cenarion" }, lvl = 60, o = "juego" }
  t[94358] = { name = { es = "Libranza del artesano: máscara de tejido de sombra" }, lvl = 60, o = "juego" }
  t[94359] = { name = { es = "Libranza del artesano: jubón Telafantasma" }, lvl = 60, o = "juego" }
  t[94360] = { name = { es = "Libranza del artesano: faltriquera de almas" }, lvl = 60, o = "juego" }
  t[94373] = { name = { es = "La llamada de la tierra" }, o = "juego" }
  t[94374] = { name = { es = "La llamada de la tierra" }, o = "juego" }
  t[94375] = { name = { es = "La llamada de la tierra" }, o = "juego" }
  t[94427] = { name = { es = "Una lección de divinidad", en = "A Lesson in Divinity" }, lvl = 12, req = 12, next = 94434, classes = { "PALADIN" }, races = { 5 }, giver = { 246378 }, turnin = { 257648 }, o = "juego" }
  t[94434] = { name = { es = "Una lección de divinidad", en = "A Lesson in Divinity" }, lvl = 12, req = 12, next = 94435, classes = { "PALADIN" }, races = { 5 }, prevAny = { 94427 }, giver = { 257648 }, turnin = { 257648 }, o = "juego" }
  t[94435] = { name = { es = "Una lección de divinidad", en = "A Lesson in Divinity" }, lvl = 12, req = 12, next = 94436, classes = { "PALADIN" }, races = { 5 }, prevAny = { 94434 }, giver = { 257648 }, turnin = { 246378 }, items = { 6866 }, o = "juego" }
  t[94436] = { name = { es = "Una lección de divinidad", en = "A Lesson in Divinity" }, lvl = 12, req = 12, next = 94438, classes = { "PALADIN" }, races = { 5 }, prevAny = { 94435 }, giver = { 246378 }, turnin = { 257655 }, o = "questie" }
  t[94438] = { name = { es = "Una lección de divinidad", en = "A Lesson in Divinity" }, lvl = 12, req = 12, next = 94440, classes = { "PALADIN" }, races = { 5 }, prevAny = { 94436 }, giver = { 257655 }, turnin = { 257663 }, o = "questie" }
  t[94440] = { name = { es = "Una lección de divinidad", en = "A Lesson in Divinity" }, lvl = 12, req = 12, next = 94441, classes = { "PALADIN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 94438 }, giver = { 257663 }, turnin = { 257655 }, o = "juego" }
  t[94441] = { name = { es = "Una lección de divinidad", en = "A Lesson in Divinity" }, lvl = 12, req = 12, classes = { "PALADIN" }, races = { 5 }, prevAny = { 94440 }, giver = { 257655 }, turnin = { 246378 }, o = "juego" }
  t[94449] = { name = { es = "La llamada del fuego", en = "Call of Fire" }, lvl = 10, giver = { 258113 }, req = 10, classes = { "SHAMAN" }, races = { 3 }, turnin = { 257597 }, o = "juego" }
  t[94465] = { name = { es = "La llamada del fuego", en = "Call of Fire" }, lvl = 11, giver = { 257597 }, req = 10, next = 94466, classes = { "SHAMAN" }, races = { 1, 3, 4, 7, 95 }, turnin = { 257808 }, o = "juego" }
  t[94466] = { name = { es = "La llamada del fuego", en = "Call of Fire" }, giver = { 257808 }, lvl = 14, req = 10, next = 94467, classes = { "SHAMAN" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 94465 }, turnin = { 257808 }, items = { 6636 }, o = "juego" }
  t[94467] = { name = { es = "La llamada del fuego", en = "Call of Fire" }, giver = { 257808 }, lvl = 14, req = 10, next = 94468, classes = { "SHAMAN" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 94466 }, turninObj = { 61934 }, items = { 6654 }, o = "juego" }
  t[94468] = { name = { es = "La llamada del fuego", en = "Call of Fire" }, lvl = 14, req = 10, classes = { "SHAMAN" }, races = { 3 }, prevAny = { 94467 }, giverObj = { 61934 }, turnin = { 257597 }, items = { 5176, 263412 }, o = "juego" }
  t[94472] = { name = { es = "La sapta de tierra" }, o = "juego" }
  t[94473] = { name = { es = "Sapta de fuego", en = "Fire Sapta" }, lvl = 13, req = 10, classes = { "SHAMAN" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 94466 }, giver = { 257808 }, turnin = { 257808 }, items = { 6636 }, o = "juego" }
  t[94479] = { name = { es = "La basura de unos..." }, lvl = 56, o = "juego" }
  t[94480] = { name = { es = "Un regalo de nuestros enemigos" }, lvl = 36, o = "juego" }
  t[94481] = { name = { es = "Un chute de energía" }, lvl = 38, o = "juego" }
  t[94483] = { name = { es = "Que vean cómo se hace" }, lvl = 39, o = "juego" }
  t[94493] = { name = { es = "Un sacrificio en vano" }, lvl = 11, o = "juego" }
  t[94494] = { name = { es = "La llamada del agua", en = "Call of Water" }, lvl = 20, req = 20, next = 94495, classes = { "SHAMAN" }, races = { 1, 3, 4, 7, 95 }, giver = { 258098, 258113 }, turnin = { 258043 }, o = "juego" }
  t[94495] = { name = { es = "La llamada del agua", en = "Call of Water" }, lvl = 22, req = 20, next = 94497, classes = { "SHAMAN" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 94494 }, giver = { 258043 }, turnin = { 258203 }, o = "juego" }
  t[94497] = { name = { es = "La llamada del agua", en = "Call of Water" }, lvl = 22, req = 20, next = 94499, classes = { "SHAMAN" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 94495 }, giver = { 258203 }, turnin = { 258203 }, o = "juego" }
  t[94499] = { name = { es = "La llamada del agua", en = "Call of Water" }, lvl = 22, req = 20, next = 94500, classes = { "SHAMAN" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 94497 }, giver = { 258203 }, turnin = { 258203 }, o = "juego" }
  t[94500] = { name = { es = "La llamada del agua", en = "Call of Water" }, lvl = 23, req = 20, next = 94501, classes = { "SHAMAN" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 94499 }, giver = { 258203 }, turnin = { 258203 }, o = "juego" }
  t[94501] = { name = { es = "La llamada del agua", en = "Call of Water" }, lvl = 23, req = 20, next = 94502, classes = { "SHAMAN" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 94500 }, giver = { 258203 }, turnin = { 258043 }, items = { 6637 }, o = "juego" }
  t[94502] = { name = { es = "La llamada del agua", en = "Call of Water" }, lvl = 23, req = 20, next = 94503, classes = { "SHAMAN" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 94501 }, giver = { 258043 }, turninObj = { 619896 }, o = "juego" }
  t[94503] = { name = { es = "La llamada del agua", en = "Call of Water" }, lvl = 23, req = 20, next = 94505, classes = { "SHAMAN" }, races = { 3 }, prevAny = { 94502 }, giverObj = { 619896 }, turnin = { 5895 }, o = "juego" }
  t[94504] = { name = { es = "Principios Pielcorteza" }, lvl = 57, o = "juego" }
  t[94505] = { name = { es = "La llamada del agua", en = "Call of Water" }, lvl = 23, req = 20, classes = { "SHAMAN" }, races = { 3 }, prevAny = { 94503 }, giver = { 5895 }, turnin = { 258043 }, items = { 5177 }, o = "juego" }
  t[94532] = { name = { es = "Plaga de gnolls" }, lvl = 38, o = "juego" }
  t[94533] = { name = { es = "El hocico de Snargl" }, lvl = 40, o = "juego" }
  t[94535] = { name = { es = "Los bandidos de las Colinas Erizadas" }, lvl = 38, o = "juego" }
  t[94556] = { name = { es = "Jom-jom a la fuga" }, lvl = 42, o = "juego" }
  t[94613] = { name = { es = "Mi reino por un caballo" }, lvl = 38, o = "juego" }
  t[94614] = { name = { es = "Diablillos de agua dulce" }, lvl = 38, o = "juego" }
  t[94615] = { name = { es = "No tengo potra" }, lvl = 38, o = "juego" }
  t[94616] = { name = { es = "La sapta de agua", en = "Water Sapta" }, lvl = 20, req = 20, classes = { "SHAMAN" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 94501 }, giver = { 258043 }, turnin = { 258043 }, items = { 6637 }, o = "juego" }
  t[94617] = { name = { es = "A cazar coyotes" }, lvl = 38, o = "juego" }
  t[94618] = { name = { es = "Los corceles huidos de los Wheeler" }, lvl = 38, o = "juego" }
  t[94638] = { name = { es = "Fuerza y misericordia", en = "Strength and Mercy" }, lvl = 10, req = 10, classes = { "DRUID" }, races = { 95, 96 }, prevAny = { 94006 }, giver = { 255853 }, turnin = { 255853 }, o = "juego" }
  t[94668] = { name = { es = "El Ring del Maestro de Sangre" }, lvl = 41, o = "juego" }
  t[94669] = { name = { es = "Paga para jugar" }, lvl = 41, o = "juego" }
  t[94670] = { name = { es = "El Ring del Maestro de Sangre" }, lvl = 41, o = "juego" }
  t[94672] = { name = { es = "El Crepúsculo invasor" }, lvl = 41, o = "juego" }
  t[94678] = { name = { es = "Plaga de gnolls" }, lvl = 38, o = "juego" }
  t[94679] = { name = { es = "El hocico de Snargl" }, lvl = 40, o = "juego" }
  t[94680] = { name = { es = "Misivas Crepusculares" }, lvl = 41, o = "juego" }
  t[94727] = { name = { es = "Escarbar en busca de respuestas" }, lvl = 40, o = "juego" }
  t[94733] = { name = { es = "Nuestro amigo ogro" }, lvl = 41, o = "juego" }
  t[94734] = { name = { es = "La delicia de un jabalí" }, lvl = 41, o = "juego" }
  t[94737] = { name = { es = "Un aperitivo para una amiga" }, lvl = 41, o = "juego" }
  t[94739] = { name = { es = "El Ring del Maestro de Sangre" }, lvl = 42, o = "juego" }
  t[94744] = { name = { es = "El guerrero díscolo" }, lvl = 43, o = "juego" }
  t[94745] = { name = { es = "Labrarse un camino" }, lvl = 44, o = "juego" }
  t[94748] = { name = { es = "Romper sus cadenas" }, lvl = 44, o = "juego" }
  t[94768] = { name = { es = "Traedme su cabeza" }, lvl = 46, o = "juego" }
  t[94773] = { name = { es = "Gracia divina", en = "Divine Grace" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 1 }, excl = { 94774, 94775, 94776, 94777, 94778, 94779 }, giver = { 376 }, turnin = { 376 }, o = "juego" }
  t[94774] = { name = { es = "Gracia divina", en = "Divine Grace" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 1 }, excl = { 94773, 94775, 94776, 94777, 94778, 94779 }, giver = { 377 }, turnin = { 376 }, o = "juego" }
  t[94775] = { name = { es = "Gracia divina", en = "Divine Grace" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 1 }, excl = { 94773, 94774, 94776, 94777, 94778, 94779 }, giver = { 3600 }, turnin = { 376 }, o = "juego" }
  t[94776] = { name = { es = "Gracia divina", en = "Divine Grace" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 1 }, excl = { 94773, 94774, 94775, 94777, 94778, 94779 }, giver = { 1226 }, turnin = { 376 }, o = "juego" }
  t[94777] = { name = { es = "Gracia divina", en = "Divine Grace" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 1 }, excl = { 94773, 94774, 94775, 94776, 94778, 94779 }, giver = { 11397 }, turnin = { 376 }, o = "juego" }
  t[94778] = { name = { es = "Gracia divina", en = "Divine Grace" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 1 }, excl = { 94773, 94774, 94775, 94776, 94777, 94779 }, o = "juego" }
  t[94779] = { name = { es = "Gracia divina", en = "Divine Grace" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 1 }, excl = { 94773, 94774, 94775, 94776, 94777, 94778 }, o = "juego" }
  t[94782] = { name = { es = "El puesto occidental" }, lvl = 57, o = "juego" }
  t[94789] = { name = { es = "La llamada del aire", en = "Call of Air" }, lvl = 30, req = 30, next = 96264, classes = { "SHAMAN" }, races = { 1, 3, 4, 7, 95 }, giver = { 258098 }, turnin = { 259023 }, o = "juego" }
  t[94792] = { name = { es = "Domar a la bestia", en = "Taming the Beast" }, lvl = 10, xp = 850, giver = { 251507 }, turnin = { 251507 }, req = 10, next = 94863, classes = { "HUNTER" }, races = { 1, 3, 4, 7, 95 }, o = "juego" }
  t[94793] = { name = { es = "Entrenar a la bestia", en = "Training the Beast" }, lvl = 10, xp = 420, giver = { 251507 }, turnin = { 258930 }, req = 10, classes = { "HUNTER" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 94864 }, o = "juego" }
  t[94817] = { name = { es = "Destello desconcertante", en = "Confounding Flash" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 7 }, excl = { 94821, 94822, 94823, 94824, 94825, 94826 }, giver = { 258785 }, turnin = { 258785 }, o = "juego" }
  t[94818] = { name = { es = "Plan de contingencia", en = "Contingency Plan" }, lvl = 20, req = 20, classes = { "PRIEST" }, races = { 7 }, excl = { 94819, 94820 }, giver = { 258785 }, turnin = { 258785 }, o = "juego" }
  t[94819] = { name = { es = "Plan de contingencia", en = "Contingency Plan" }, lvl = 20, req = 20, classes = { "PRIEST" }, races = { 7 }, excl = { 94818, 94820 }, giver = { 376 }, turnin = { 258785 }, o = "juego" }
  t[94820] = { name = { es = "Plan de contingencia", en = "Contingency Plan" }, lvl = 20, req = 20, classes = { "PRIEST" }, races = { 7 }, excl = { 94818, 94819 }, giver = { 11401 }, turnin = { 258785 }, o = "juego" }
  t[94821] = { name = { es = "Destello desconcertante", en = "Confounding Flash" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 7 }, excl = { 94817, 94822, 94823, 94824, 94825, 94826 }, giver = { 376 }, turnin = { 258785 }, o = "juego" }
  t[94822] = { name = { es = "Destello desconcertante", en = "Confounding Flash" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 7 }, excl = { 94817, 94821, 94823, 94824, 94825, 94826 }, giver = { 377 }, turnin = { 258785 }, o = "juego" }
  t[94823] = { name = { es = "Destello desconcertante", en = "Confounding Flash" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 7 }, excl = { 94817, 94821, 94822, 94824, 94825, 94826 }, o = "juego" }
  t[94824] = { name = { es = "Destello desconcertante", en = "Confounding Flash" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 7 }, excl = { 94817, 94821, 94822, 94823, 94825, 94826 }, giver = { 1226 }, turnin = { 258785 }, o = "juego" }
  t[94825] = { name = { es = "Destello desconcertante", en = "Confounding Flash" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 7 }, excl = { 94817, 94821, 94822, 94823, 94824, 94826 }, o = "juego" }
  t[94826] = { name = { es = "Destello desconcertante", en = "Confounding Flash" }, lvl = 10, req = 10, classes = { "PRIEST" }, races = { 7 }, excl = { 94817, 94821, 94822, 94823, 94824, 94825 }, o = "juego" }
  t[94829] = { name = { es = "Lo perdido" }, lvl = 40, o = "juego" }
  t[94832] = { name = { es = "El anillo de Belle" }, lvl = 58, o = "juego" }
  t[94841] = { name = { es = "El cajón de transporte perdido" }, lvl = 38, o = "juego" }
  t[94842] = { name = { es = "Abono gourmet" }, lvl = 38, o = "juego" }
  t[94843] = { name = { es = "De la semilla al brote" }, lvl = 38, o = "juego" }
  t[94857] = { name = { es = "Si un árbol cae y nadie lo oye..." }, lvl = 39, o = "juego" }
  t[94858] = { name = { es = "Todo lo que queda" }, lvl = 40, o = "juego" }
  t[94861] = { name = { es = "Manos amigas" }, lvl = 39, o = "juego" }
  t[94863] = { name = { es = "Domar a la bestia", en = "Taming the Beast" }, lvl = 10, xp = 850, giver = { 251507 }, turnin = { 251507 }, req = 10, next = 94864, classes = { "HUNTER" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 94792 }, o = "juego" }
  t[94864] = { name = { es = "Domar a la bestia", en = "Taming the Beast" }, lvl = 10, xp = 850, giver = { 251507 }, turnin = { 251507 }, req = 10, next = 94793, classes = { "HUNTER" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 94863 }, o = "juego" }
  t[94872] = { name = { es = "Amistad comprada: Magram" }, lvl = 45, o = "juego" }
  t[94873] = { name = { es = "Amistad comprada: Gelkis" }, lvl = 45, o = "juego" }
  t[94877] = { name = { es = "Salvar Clarosol" }, lvl = 40, o = "juego" }
  t[94879] = { name = { es = "Retazos de conocimiento" }, lvl = 40, o = "juego" }
  t[94881] = { name = { es = "Abalorios curiosos" }, lvl = 38, o = "juego" }
  t[94884] = { name = { es = "Un descubrimiento perturbador" }, lvl = 41, o = "juego" }
  t[94885] = { name = { es = "El registro de Mariscal de campo" }, lvl = 40, o = "juego" }
  t[94886] = { name = { es = "El frente occidental" }, lvl = 44, o = "juego" }
  t[94887] = { name = { es = "Salvar al mariscal Ryan" }, lvl = 47, o = "juego" }
  t[94888] = { name = { es = "Ningún soldado se queda atrás" }, lvl = 44, o = "juego" }
  t[94889] = { name = { es = "Labrarse un camino" }, lvl = 44, o = "juego" }
  t[94890] = { name = { es = "Traedme su cabeza" }, lvl = 46, o = "juego" }
  t[94891] = { name = { es = "Noticias para Farholde" }, lvl = 46, o = "juego" }
  t[94892] = { name = { es = "Últimas voluntades" }, lvl = 47, o = "juego" }
  t[94893] = { name = { es = "Cerrando heridas" }, lvl = 47, o = "juego" }
  t[94894] = { name = { es = "La amenaza Crepuscular" }, lvl = 45, o = "juego" }
  t[94895] = { name = { es = "El cajón de transporte perdido" }, lvl = 38, o = "juego" }
  t[94898] = { name = { es = "Vientos violentos (desactivada temporalmente)" }, lvl = 11, o = "juego" }
  t[94901] = { name = { es = "Ayudantes saltarines" }, lvl = 11, o = "juego" }
  t[94902] = { name = { es = "Vendimia de Valanaar" }, lvl = 11, o = "juego" }
  t[94907] = { name = { es = "Un pequeño favor", en = "A Small Favor" }, lvl = 44, req = 36, next = 94984, races = { 1, 3, 4, 7, 95 }, prevAny = { 94881 }, giver = { 257591 }, turnin = { 257591 }, o = "juego" }
  t[94911] = { name = { es = "Descendiente de la naturaleza", en = "Child of Nature" }, lvl = 10, req = 10, classes = { "DRUID" }, races = { 96 }, giver = { 259118 }, turnin = { 3033 }, o = "questie" }
  t[94912] = { name = { es = "Descendiente de la naturaleza", en = "Child of Nature" }, lvl = 10, req = 10, classes = { "DRUID" }, races = { 95 }, giver = { 2543, 270459 }, turnin = { 5504 }, o = "juego" }
  t[94913] = { name = { es = "Claro de la Luna", en = "Moonglade" }, lvl = 10, req = 10, classes = { "DRUID" }, races = { 96 }, giver = { 3033 }, turnin = { 11802 }, o = "questie" }
  t[94914] = { name = { es = "Claro de la Luna", en = "Moonglade" }, lvl = 10, req = 10, classes = { "DRUID" }, races = { 95 }, giver = { 5504 }, turnin = { 11802 }, o = "juego" }
  t[94923] = { name = { es = "Me quito el sombrero" }, lvl = 38, o = "juego" }
  t[94924] = { name = { es = "Cazar a los cazadores" }, lvl = 39, o = "juego" }
  t[94925] = { name = { es = "Un trato peludo" }, lvl = 39, o = "juego" }
  t[94926] = { name = { es = "Abajo el martillo" }, lvl = 45, o = "juego" }
  t[94927] = { name = { es = "Dunston se despide" }, lvl = 44, o = "juego" }
  t[94928] = { name = { es = "Unas pieles para Friz" }, lvl = 39, o = "juego" }
  t[94929] = { name = { es = "Entrega del segundo envío" }, lvl = 38, o = "juego" }
  t[94930] = { name = { es = "El cajón de transporte perdido" }, lvl = 38, o = "juego" }
  t[94931] = { name = { es = "Sierras robadas" }, lvl = 38, o = "juego" }
  t[94961] = { name = { es = "Morder la mano" }, lvl = 40, o = "juego" }
  t[94962] = { name = { es = "El Ring del Maestro de Sangre" }, lvl = 42, o = "juego" }
  t[94963] = { name = { es = "Morder la mano" }, lvl = 40, o = "juego" }
  t[94964] = { name = { es = "El Ring del Maestro de Sangre" }, lvl = 43, o = "juego" }
  t[94965] = { name = { es = "El Ring del Maestro de Sangre" }, lvl = 44, o = "juego" }
  t[94968] = { name = { es = "El ojo de Mugg", en = "Eye of Mugg" }, lvl = 45, giver = { 256418 }, req = 40, races = { 2, 5, 6, 8, 96 }, prevAny = { 95278 }, turnin = { 256418 }, items = { 279480, 279852, 279853 }, o = "juego" }
  t[94969] = { name = { es = "¡El fin de Krol'dok!" }, lvl = 42, o = "juego" }
  t[94971] = { name = { es = "El corcel de un paladín", en = "A Paladin's Steed" }, lvl = 40, req = 40, classes = { "PALADIN" }, races = { 5, 6 }, giver = { 246378 }, turnin = { 246378 }, o = "juego" }
  t[94972] = { name = { es = "El escrito del Crepúsculo", en = "Tome of Twilight" }, lvl = 44, giver = { 256710 }, req = 39, races = { 2, 5, 6, 8, 96 }, prevAny = { 95278 }, turnin = { 256710 }, items = { 279859, 279860 }, o = "juego" }
  t[94973] = { name = { es = "La moldura Krol'Dok", en = "Krol'dok Moulding" }, lvl = 41, giver = { 259256 }, req = 38, next = 94974, races = { 2, 5, 6, 8, 96 }, turnin = { 256657 }, o = "juego" }
  t[94974] = { name = { es = "Los ingredientes de la llave" }, lvl = 41, o = "juego" }
  t[94975] = { name = { es = "Una prueba de venganza", en = "A Token of Vengeance" }, lvl = 42, giver = { 258570 }, req = 38, races = { 2, 5, 6, 8, 96 }, prevAny = { 94768 }, turnin = { 258570 }, items = { 267090 }, o = "juego" }
  t[94978] = { name = { es = "Domar a la bestia", en = "Taming the Beast" }, lvl = 10, req = 10, next = 94979, classes = { "HUNTER" }, races = { 95 }, giver = { 252389 }, turnin = { 252389 }, o = "juego" }
  t[94979] = { name = { es = "Domar a la bestia", en = "Taming the Beast" }, lvl = 10, req = 10, next = 94013, classes = { "HUNTER" }, races = { 95 }, prevAny = { 94978 }, giver = { 252389 }, turnin = { 252389 }, o = "juego" }
  t[94980] = { name = { es = "La moldura Krol'Dok", en = "Krol'dok Moulding" }, lvl = 41, giver = { 259256 }, req = 38, next = 94981, races = { 1, 3, 4, 7, 95 }, turnin = { 259250 }, o = "juego" }
  t[94981] = { name = { es = "Los ingredientes de la llave" }, lvl = 41, o = "juego" }
  t[94982] = { name = { es = "El ojo de Mugg", en = "Eye of Mugg" }, lvl = 45, giver = { 257558 }, req = 40, races = { 1, 3, 4, 7, 95 }, turnin = { 257558 }, items = { 279480, 279852, 279853 }, o = "juego" }
  t[94983] = { name = { es = "Recuerdos Crepusculares", en = "Twilight Mementos" }, lvl = 42, giver = { 258023 }, req = 38, next = 94997, races = { 1, 3, 4, 7, 95 }, prevAny = { 94890 }, turnin = { 258023 }, o = "juego" }
  t[94984] = { name = { es = "El escrito del Crepúsculo", en = "Tome of Twilight" }, lvl = 44, giver = { 257591 }, req = 39, races = { 1, 3, 4, 7, 95 }, prevAny = { 94907 }, turnin = { 257591 }, items = { 279854, 279855 }, o = "juego" }
  t[94992] = { name = { es = "Ronda de rescate" }, lvl = 38, o = "juego" }
  t[94997] = { name = { es = "Esencia persistente" }, lvl = 42, o = "juego" }
  t[94998] = { name = { es = "Curiosidad por los recuerdos" }, lvl = 42, o = "juego" }
  t[94999] = { name = { es = "Ojitos para el vigía" }, lvl = 36, o = "juego" }
  t[95006] = { name = { es = "Poder robado" }, lvl = 58, o = "juego" }
  t[95026] = { name = { es = "Adiós a la Plaga" }, lvl = 58, o = "juego" }
  t[95027] = { name = { es = "Por un puñado de plumas" }, lvl = 57, o = "juego" }
  t[95033] = { name = { es = "Al otro lado" }, lvl = 41, o = "juego" }
  t[95034] = { name = { es = "La deuda", en = "The Debt" }, lvl = 24, req = 18, next = 95036, classes = { "PALADIN" }, races = { 5 }, prevAny = { 96204 }, giver = { 259620 }, turnin = { 259620 }, o = "juego" }
  t[95036] = { name = { es = "Una hoja tocada por la luna", en = "A Moon-Kissed Blade" }, lvl = 25, giver = { 259620 }, req = 20, next = 95111, classes = { "PALADIN" }, races = { 5 }, prevAny = { 95034 }, turnin = { 248840 }, o = "juego" }
  t[95041] = { name = { es = "Acaparadores de datos" }, o = "juego" }
  t[95042] = { name = { es = "En busca de la gema Kor", en = "Seeking the Kor Gem" }, lvl = 25, req = 20, classes = { "PALADIN" }, races = { 2, 5, 6, 8, 96 }, giver = { 259649 }, turnin = { 259649 }, items = { 272448 }, o = "juego" }
  t[95056] = { name = { es = "¡El fin de Krol'dok!" }, lvl = 42, o = "juego" }
  t[95059] = { name = { es = "La caja de Friz Chispachás" }, lvl = 36, o = "juego" }
  t[95062] = { name = { es = "La caja de Friz Chispachás" }, lvl = 36, o = "juego" }
  t[95063] = { name = { es = "El Ring del Maestro de Sangre" }, lvl = 45, o = "juego" }
  t[95064] = { name = { es = "Medidas preventivas" }, lvl = 39, o = "juego" }
  t[95065] = { name = { es = "Jornada de pesca" }, lvl = 12, xp = 675, giver = { 267118 }, choice = { 5095, 6290 }, o = "juego" }
  t[95066] = { name = { es = "El problema de Rog'mar" }, lvl = 39, o = "juego" }
  t[95107] = { name = { es = "La muerte de Rugeprofundo" }, lvl = 58, o = "juego" }
  t[95108] = { name = { es = "Mezcla mística" }, lvl = 58, o = "juego" }
  t[95111] = { name = { es = "Un talento infravalorado", en = "An Underrated Talent" }, lvl = 25, req = 20, next = 95125, classes = { "PALADIN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 95036 }, giver = { 248840 }, turnin = { 3539 }, o = "juego" }
  t[95118] = { name = { es = "Salvajes de agua salada" }, lvl = 41, o = "juego" }
  t[95119] = { name = { es = "Una competencia poco amistosa" }, lvl = 43, o = "juego" }
  t[95120] = { name = { es = "SE BUSCA: Viejo Podrecarnada" }, lvl = 42, o = "juego" }
  t[95121] = { name = { es = "El sabor del mar" }, lvl = 40, o = "juego" }
  t[95122] = { name = { es = "Una expansión descontrolada" }, lvl = 44, o = "juego" }
  t[95123] = { name = { es = "¡A volar, mequetrefes!" }, lvl = 44, o = "juego" }
  t[95124] = { name = { es = "El almirante Lamora" }, lvl = 45, o = "juego" }
  t[95125] = { name = { es = "Obra maestra de Ott", en = "Ott's Masterwork" }, lvl = 25, req = 20, next = 95126, classes = { "PALADIN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 95111 }, giver = { 3539 }, turnin = { 3539 }, o = "juego" }
  t[95126] = { name = { es = "La hoja de plata lunar", en = "The Moonsilver Blade" }, lvl = 25, req = 20, next = 95140, classes = { "PALADIN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 95125 }, giver = { 3539 }, turnin = { 248840 }, items = { 268484 }, o = "juego" }
  t[95140] = { name = { es = "Viejo Ojofuego", en = "Old Fire-Eye" }, lvl = 26, req = 20, classes = { "PALADIN" }, races = { 5 }, prevAny = { 95126 }, giver = { 259620 }, turnin = { 259620 }, items = { 267369 }, o = "juego" }
  t[95141] = { name = { es = "Informar en Rog'mar" }, lvl = 38, o = "juego" }
  t[95143] = { name = { es = "La búsqueda de Tan'jani" }, lvl = 38, o = "juego" }
  t[95144] = { name = { es = "Entrega de ultramar" }, lvl = 38, o = "juego" }
  t[95147] = { name = { es = "El explorador perdido" }, lvl = 37, o = "juego" }
  t[95148] = { name = { es = "Informe sobre los gnolls de la guardia sureña" }, lvl = 37, o = "juego" }
  t[95156] = { name = { es = "Rellenar y plantar" }, lvl = 37, o = "juego" }
  t[95161] = { name = { es = "Recuerda el amor que te tengo" }, lvl = 22, o = "juego" }
  t[95162] = { name = { es = "Cosecha de colmipálidos" }, lvl = 41, o = "juego" }
  t[95163] = { name = { es = "Devolución" }, lvl = 40, o = "juego" }
  t[95165] = { name = { es = "¡Adiós, tunantes!" }, lvl = 44, o = "juego" }
  t[95181] = { name = { es = "Informe de exploración Crepuscular" }, lvl = 42, o = "juego" }
  t[95183] = { name = { es = "Primer paso: piedra" }, lvl = 41, o = "juego" }
  t[95184] = { name = { es = "La hoja más afilada" }, lvl = 38, o = "juego" }
  t[95189] = { name = { es = "El blasón de Lordaeron" }, o = "juego" }
  t[95194] = { name = { es = "Nuestro hombre en Theramore", en = "Our Man in Theramore" }, lvl = 53, req = 48, next = 95196, races = { 1, 3, 4, 7, 95 }, giver = { 332 }, turnin = { 260146 }, o = "juego" }
  t[95195] = { name = { es = "La insignia ensangrentada", en = "Bloodied Insignia" }, lvl = 22, req = 15, races = { 1, 3, 4, 7, 95 }, giverItem = { 268535 }, turnin = { 466 }, items = { 279868, 279869 }, o = "juego" }
  t[95196] = { name = { es = "Ándate con ojo", en = "Watch Yer Back" }, lvl = 53, req = 48, next = 95198, races = { 1, 3, 4, 7, 95 }, prevAny = { 95194 }, giver = { 260146 }, turnin = { 260271 }, o = "juego" }
  t[95198] = { name = { es = "¿El retorno del rey?", en = "The Return of the King?" }, lvl = 53, req = 48, next = 95262, races = { 1, 3, 4, 7, 95 }, prevAny = { 95196 }, giver = { 260271 }, turnin = { 260271 }, o = "juego" }
  t[95204] = { name = { es = "El blasón de Lordaeron", en = "Crest of Lordaeron" }, lvl = 22, req = 15, races = { 2, 5, 6, 8, 96 }, excl = { 95189 }, giverItem = { 275521 }, turnin = { 7825 }, items = { 280567 }, o = "juego" }
  t[95213] = { name = { es = "Pólvora robada" }, o = "juego" }
  t[95214] = { name = { es = "Pólvora robada" }, giver = { 1256 }, o = "juego" }
  t[95216] = { name = { es = "La nueva peste", en = "The New Plague" }, lvl = 22, giver = { 1937 }, req = 15, races = { 2, 5, 6, 8, 96 }, prevAny = { 451 }, turnin = { 11835 }, items = { 279876, 279877 }, o = "juego" }
  t[95218] = { name = { es = "Más de lo mismo" }, lvl = 56, o = "juego" }
  t[95219] = { name = { es = "De puerto a puerto" }, lvl = 41, o = "juego" }
  t[95248] = { name = { es = "A la Cima de la Eternidad" }, lvl = 59, o = "juego" }
  t[95250] = { name = { es = "Criaturas abominables", en = "Abominable Creatures" }, lvl = 21, giver = { 265701 }, req = 15, races = { 1, 3, 4, 7, 95 }, items = { 279864, 279865, 279867 }, o = "juego" }
  t[95254] = { name = { es = "SE BUSCA: Garratrampa" }, lvl = 42, o = "juego" }
  t[95260] = { name = { es = "Terror en las profundidades" }, lvl = 42, o = "juego" }
  t[95261] = { name = { es = "De tripas corazón" }, lvl = 42, o = "juego" }
  t[95262] = { name = { es = "La prisión secreta", en = "The Secret Prison" }, lvl = 53, giver = { 260271 }, req = 48, races = { 1, 3, 4, 7, 95 }, prevAny = { 95198 }, o = "juego" }
  t[95263] = { name = { es = "Noticias tristes" }, lvl = 53, o = "juego" }
  t[95264] = { name = { es = "Shaw tiene que saberlo" }, lvl = 53, o = "juego" }
  t[95267] = { name = { es = "La bestia asoma" }, lvl = 42, o = "juego" }
  t[95273] = { name = { es = "Agua de Hyjal" }, lvl = 59, o = "juego" }
  t[95278] = { name = { es = "Ya es hora, hermano...", en = "It Is Time, Brother..." }, lvl = 45, req = 38, next = 94968, races = { 2, 5, 6, 8, 96 }, prevAny = { 94768 }, giver = { 258570 }, turnin = { 256418 }, o = "juego" }
  t[95283] = { name = { es = "Los Kor'kron perdidos" }, lvl = 53, o = "juego" }
  t[95284] = { name = { es = "La élite de la élite", en = "The Elite of the Elite" }, lvl = 53, req = 48, next = 95285, races = { 2, 5, 6, 8, 96 }, giver = { 4791 }, turnin = { 260383 }, o = "juego" }
  t[95285] = { name = { es = "Lugar correcto, momento equivocado", en = "Right Place, Wrong Time" }, lvl = 53, req = 48, next = 95309, races = { 2, 5, 6, 8, 96 }, prevAny = { 95284 }, giver = { 260383 }, turnin = { 260383 }, o = "juego" }
  t[95288] = { name = { es = "El paraíso de los contrabandistas" }, lvl = 43, o = "juego" }
  t[95293] = { name = { es = "El especial de la contrabandista" }, lvl = 42, o = "juego" }
  t[95294] = { name = { es = "La negociación de la contrabandista" }, lvl = 42, o = "juego" }
  t[95295] = { name = { es = "Conozco a alguien que..." }, lvl = 40, o = "juego" }
  t[95296] = { name = { es = "Envíos y portes" }, lvl = 40, o = "juego" }
  t[95309] = { name = { es = "Ningún orco se queda atrás", en = "No Orc Left Behind" }, lvl = 53, giver = { 260383 }, req = 48, races = { 2, 5, 6, 8, 96 }, prevAny = { 95285 }, o = "juego" }
  t[95312] = { name = { es = "Ajuste de cuentas" }, lvl = 40, o = "juego" }
  t[95315] = { name = { es = "El informe de Clarofluvial" }, lvl = 38, o = "juego" }
  t[95316] = { name = { es = "El método experimental" }, lvl = 57, o = "juego" }
  t[95317] = { name = { es = "Anotación, anotación, anotación" }, lvl = 57, o = "juego" }
  t[95318] = { name = { es = "El sabor de la ceniza" }, lvl = 57, o = "juego" }
  t[95319] = { name = { es = "Recogida de cristales" }, lvl = 57, o = "juego" }
  t[95320] = { name = { es = "Una pregunta interesante" }, lvl = 57, o = "juego" }
  t[95321] = { name = { es = "La deuda de Tazzik" }, lvl = 40, o = "juego" }
  t[95322] = { name = { es = "Conseguir la mercancía" }, lvl = 40, o = "juego" }
  t[95325] = { name = { es = "¡Nos han robado!" }, lvl = 40, o = "juego" }
  t[95326] = { name = { es = "Venganza y Cía." }, lvl = 39, o = "juego" }
  t[95327] = { name = { es = "Bien está lo que bien acaba" }, lvl = 40, o = "juego" }
  t[95329] = { name = { es = "Trabajo de campo" }, lvl = 38, o = "juego" }
  t[95330] = { name = { es = "Cuida del prójimo" }, lvl = 37, o = "juego" }
  t[95378] = { name = { es = "La cabeza de la hidra" }, lvl = 58, o = "juego" }
  t[95379] = { name = { es = "Una venganza muy dulce" }, lvl = 58, o = "juego" }
  t[95380] = { name = { es = "Una fuente prolífica" }, lvl = 57, o = "juego" }
  t[95383] = { name = { es = "Envíos y portes" }, lvl = 40, o = "juego" }
  t[95384] = { name = { es = "Las notas místicas parciales" }, lvl = 40, o = "juego" }
  t[95385] = { name = { es = "El pergamino místico roto" }, lvl = 43, o = "juego" }
  t[95417] = { name = { es = "Los morados" }, lvl = 40, o = "juego" }
  t[95418] = { name = { es = "Que corra la voz" }, lvl = 40, o = "juego" }
  t[95420] = { name = { es = "Tierra de gigantes" }, lvl = 40, o = "juego" }
  t[95424] = { name = { es = "Más vale fuerza que maña" }, lvl = 41, o = "juego" }
  t[95425] = { name = { es = "Un campeón indigno" }, lvl = 42, o = "juego" }
  t[95426] = { name = { es = "Suministros de Rog'mar" }, lvl = 39, o = "juego" }
  t[95427] = { name = { es = "¡Adiós, Crepúsculo!" }, lvl = 41, o = "juego" }
  t[95428] = { name = { es = "Por decreto de Puñotorta" }, lvl = 41, o = "juego" }
  t[95431] = { name = { es = "Rumores de descontento" }, lvl = 41, o = "juego" }
  t[95432] = { name = { es = "¡A las armas!" }, lvl = 43, o = "juego" }
  t[95433] = { name = { es = "Muerte al verdugo" }, lvl = 46, o = "juego" }
  t[95454] = { name = { es = "El honor de los Kor'kron" }, lvl = 53, o = "juego" }
  t[95472] = { name = { es = "Premio de consolación" }, lvl = 40, o = "juego" }
  t[95483] = { name = { es = "Thrall debe saberlo" }, lvl = 53, o = "juego" }
  t[95511] = { name = { es = "Tu primer amigo felino" }, lvl = 40, o = "juego" }
  t[95534] = { name = { es = "Un misterio en Strahnbrad" }, lvl = 36, o = "juego" }
  t[95561] = { name = { es = "La niña de sus ojos" }, lvl = 38, o = "juego" }
  t[95562] = { name = { es = "Que les corten la cabeza" }, lvl = 41, o = "juego" }
  t[95568] = { name = { es = "Semillas para una nueva estación" }, lvl = 56, o = "juego" }
  t[95569] = { name = { es = "Esperanza para los polluelos" }, lvl = 56, o = "juego" }
  t[95599] = { name = { es = "La vieja llave" }, lvl = 42, o = "juego" }
  t[95601] = { name = { es = "Los morados" }, lvl = 40, o = "juego" }
  t[95602] = { name = { es = "Luces que marean" }, lvl = 40, o = "juego" }
  t[95603] = { name = { es = "Murciélagos en el campanario" }, lvl = 38, o = "juego" }
  t[95611] = { name = { es = "Ritos de respeto" }, lvl = 56, o = "juego" }
  t[95613] = { name = { es = "Que no se apague la Luz" }, lvl = 38, o = "juego" }
  t[95615] = { name = { es = "En memoria" }, lvl = 38, o = "juego" }
  t[95642] = { name = { es = "Magias abominables" }, lvl = 40, o = "juego" }
  t[95643] = { name = { es = "Purga indiscriminada" }, lvl = 40, o = "juego" }
  t[95646] = { name = { es = "Horrores en las Tierras Altas", en = "Horrors in the Highland" }, lvl = 31, giver = { 1244 }, req = 24, races = { 1, 3, 4, 7, 95 }, prevAny = { 275 }, turnin = { 1244 }, items = { 271664 }, o = "juego" }
  t[95647] = { name = { es = "Perdido en la espesura", en = "Lost in the Thicket Things" }, lvl = 31, giver = { 1480 }, req = 24, races = { 1, 3, 4, 7, 95 }, o = "juego" }
  t[95663] = { name = { es = "Rumores de los Faucedraco", en = "Dragonmaw Rumors" }, lvl = 31, req = 24, next = 95682, races = { 2, 5, 6, 8, 96 }, giver = { 2787 }, turnin = { 13155 }, o = "juego" }
  t[95664] = { name = { es = "Sabiduría ancestral", en = "Elder Knowledge" }, lvl = 31, giver = { 260326 }, req = 24, next = 98823, races = { 2, 5, 6, 8, 96 }, turnin = { 9087 }, o = "juego" }
  t[95682] = { name = { es = "Abre las Fauces", en = "Open the Maw" }, lvl = 31, giver = { 13155 }, req = 24, races = { 2, 5, 6, 8, 96 }, prevAny = { 95663 }, turnin = { 13155 }, items = { 271745 }, o = "juego" }
  t[95697] = { name = { es = "Cambio de paladar", en = "Changing Tastes" }, lvl = 31, giver = { 3368 }, req = 24, races = { 2, 5, 6, 8, 96 }, turnin = { 3368 }, items = { 280766, 280805 }, o = "juego" }
  t[95737] = { name = { es = "En busca de Caitlin" }, lvl = 31, o = "juego" }
  t[95748] = { name = { es = "Las leyendas ancestrales de los Gurubashi" }, lvl = 40, o = "juego" }
  t[95753] = { name = { es = "Desafío del lobo del desierto", en = "Challenge of the Desert Wolf" }, lvl = 45, req = 37, classes = { "SHAMAN" }, giver = { 222856 }, turnin = { 222857 }, o = "juego" }
  t[95766] = { name = { es = "Un refinado amigo emplumado" }, lvl = 56, o = "juego" }
  t[95769] = { name = { es = "Tejer la solución" }, lvl = 57, o = "juego" }
  t[95770] = { name = { es = "Localizar la ciudad perdida" }, lvl = 40, o = "juego" }
  t[95771] = { name = { es = "Una muestra de oscuridad" }, lvl = 10, o = "juego" }
  t[95772] = { name = { es = "En busca de Filosón", en = "Songblade Search" }, giver = { 956 }, lvl = 31, req = 24, races = { 1, 3, 4, 7, 95 }, o = "juego" }
  t[95773] = { name = { es = "Enemigos en el agua" }, o = "juego" }
  t[95775] = { name = { es = "La Ciudad Sumergida" }, lvl = 40, o = "juego" }
  t[95776] = { name = { es = "El único Escamasalada bueno..." }, lvl = 38, o = "juego" }
  t[95786] = { name = { es = "Alguien conocido en Costasur" }, lvl = 40, o = "juego" }
  t[95787] = { name = { es = "Segunda prueba con el agua" }, lvl = 40, o = "juego" }
  t[95788] = { name = { es = "La magia de la Ciudad Sumergida" }, lvl = 40, o = "juego" }
  t[95789] = { name = { es = "Videntesal sospechosos" }, lvl = 40, o = "juego" }
  t[95790] = { name = { es = "Investigación indigesta" }, lvl = 60, o = "juego" }
  t[95791] = { name = { es = "El capitán Videntesal" }, lvl = 40, o = "juego" }
  t[95792] = { name = { es = "Limpieza a fondo" }, lvl = 42, o = "juego" }
  t[95793] = { name = { es = "Frenar la marea demoníaca" }, lvl = 59, o = "juego" }
  t[95795] = { name = { es = "Muerte en el pantano" }, lvl = 31, o = "juego" }
  t[95798] = { name = { es = "Una red de magia" }, lvl = 40, o = "juego" }
  t[95799] = { name = { es = "Descubrimientos para la Liga de Expedicionarios" }, lvl = 40, o = "juego" }
  t[95803] = { name = { es = "Una muestra de buena fe", en = "A Token of Good Faith" }, lvl = 12, req = 9, classes = { "PALADIN" }, races = { 5 }, prevAny = { 91317 }, giver = { 246378 }, turnin = { 10181 }, o = "juego" }
  t[95805] = { name = { es = "La gracia de An'she y Mu'sha" }, lvl = 4, xp = 360, giver = { 2982 }, rewards = { 277200 }, o = "juego" }
  t[95809] = { name = { es = "Tejido en el corazón", en = "Heartwoven" }, lvl = 31, req = 24, races = { 1, 3, 4, 7, 95 }, turnin = { 1480 }, items = { 280766 }, o = "juego" }
  t[95810] = { name = { es = "Transporte de reliquia perdida", en = "Lost Relic Carry" }, lvl = 31, giver = { 260326 }, req = 24, next = 98824, races = { 1, 3, 4, 7, 95 }, turnin = { 1077 }, o = "juego" }
  t[95816] = { name = { es = "Al pie del letrero" }, lvl = 60, o = "juego" }
  t[95817] = { name = { es = "Rotgath Barbapétrea" }, lvl = 60, o = "juego" }
  t[95818] = { name = { es = "Cartelería exprés" }, lvl = 60, o = "juego" }
  t[95819] = { name = { es = "Al pie del letrero" }, lvl = 60, o = "juego" }
  t[95882] = { name = { es = "SE BUSCA: Maestro de exploradores Vargas" }, lvl = 43, o = "juego" }
  t[95883] = { name = { es = "El alma torturada" }, lvl = 23, o = "juego" }
  t[95884] = { name = { es = "La piedra de ofrendas" }, lvl = 23, o = "juego" }
  t[95885] = { name = { es = "La ofrenda de sangre" }, lvl = 23, o = "juego" }
  t[95912] = { name = { es = "SE BUSCA: Maestro del acero Kaijo" }, lvl = 42, o = "juego" }
  t[95913] = { name = { es = "Digno de una princesa" }, lvl = 38, o = "juego" }
  t[95924] = { name = { es = "Pánico en la excavación" }, lvl = 60, o = "juego" }
  t[95925] = { name = { es = "Cartografiar el camino" }, lvl = 60, o = "juego" }
  t[95926] = { name = { es = "El cristal oscuro" }, lvl = 60, o = "juego" }
  t[95928] = { name = { es = "Elementos cristalinos" }, lvl = 60, o = "juego" }
  t[95934] = { name = { es = "Prueba de beneficios" }, lvl = 42, o = "juego" }
  t[95935] = { name = { es = "Larga vida al matadragones" }, lvl = 43, o = "juego" }
  t[95936] = { name = { es = "Larga vida al matadragones" }, lvl = 43, o = "juego" }
  t[95943] = { name = { es = "La afición del supervisor" }, lvl = 38, o = "juego" }
  t[95951] = { name = { es = "Afila y afloja" }, lvl = 38, o = "juego" }
  t[95955] = { name = { es = "Pínchaloh" }, lvl = 39, o = "juego" }
  t[95957] = { name = { es = "¡A beber!" }, lvl = 38, o = "juego" }
  t[95961] = { name = { es = "Ausencia" }, lvl = 38, o = "juego" }
  t[95975] = { name = { es = "Su mundo" }, lvl = 41, o = "juego" }
  t[95982] = { name = { es = "No es mi circo ni son mis monos" }, lvl = 38, o = "juego" }
  t[95983] = { name = { es = "Un festín para los buitres" }, lvl = 38, o = "juego" }
  t[95984] = { name = { es = "La canción del zancaalta" }, lvl = 39, o = "juego" }
  t[95986] = { name = { es = "El rey de las Llanuras Salvajes" }, lvl = 41, o = "juego" }
  t[95988] = { name = { es = "Qué bien entra" }, lvl = 38, o = "juego" }
  t[95991] = { name = { es = "SE BUSCA: Faucespectral" }, lvl = 42, o = "juego" }
  t[95992] = { name = { es = "SE BUSCA: Faucespectral" }, lvl = 42, o = "juego" }
  t[95998] = { name = { es = "El gran mundo exterior" }, lvl = 6, xp = 410, giver = { 263399 }, turnin = { 263399 }, o = "juego" }
  t[95999] = { name = { es = "SE BUSCA: Incinerador Gar'im" }, lvl = 25, xp = 2626, turnin = { 344 }, choice = { 277218, 277226, 277234 }, o = "juego" }
  t[96003] = { name = { es = "Mermar la malevolencia" }, lvl = 60, o = "juego" }
  t[96009] = { name = { es = "Alto riesgo" }, lvl = 38, o = "juego" }
  t[96010] = { name = { es = "Fragmentos de los pilones" }, lvl = 41, o = "juego" }
  t[96015] = { name = { es = "Un problema minero" }, lvl = 43, o = "juego" }
  t[96016] = { name = { es = "El azote de la tormenta", en = "The Tempest's Weapons" }, lvl = 40, req = 30, classes = { "SHAMAN" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 79366, 96135 }, excl = { 79442 }, giver = { 259023 }, turnin = { 6176 }, items = { 280604 }, best = 3, weapons = { { id = 280604, classes = 1091, name = { es = "Ira de la Tormenta", en = "Rage of the Storm" } } }, o = "juego" }
  t[96018] = { name = { es = "Activar los pilones" }, lvl = 43, o = "juego" }
  t[96025] = { name = { es = "A vuelo de cuervo" }, lvl = 59, o = "juego" }
  t[96026] = { name = { es = "Segundo paso: más piedras" }, lvl = 41, o = "juego" }
  t[96031] = { name = { es = "Acampada para novatos: peletería" }, lvl = 6, o = "juego" }
  t[96045] = { name = { es = "Acampada para novatos: alquimia" }, lvl = 6, o = "juego" }
  t[96050] = { name = { es = "Acampada para novatos: pesca" }, lvl = 6, giver = { 265813 }, o = "juego" }
  t[96060] = { name = { es = "Expectativas templadas" }, lvl = 42, o = "juego" }
  t[96063] = { name = { es = "Oro gaseoso" }, lvl = 38, o = "juego" }
  t[96067] = { name = { es = "Prueba sobre el terreno" }, lvl = 40, o = "juego" }
  t[96076] = { name = { es = "Se buscan curiosidades élficas antiguas" }, lvl = 60, o = "juego" }
  t[96077] = { name = { es = "El anillo de Belle" }, lvl = 58, o = "juego" }
  t[96078] = { name = { es = "Un relato junto al fuego" }, lvl = 40, o = "juego" }
  t[96081] = { name = { es = "Vendas para heridas" }, lvl = 40, o = "juego" }
  t[96082] = { name = { es = "Auxiliar de medicina" }, lvl = 40, o = "juego" }
  t[96083] = { name = { es = "Cuarentena eclesiástica" }, lvl = 40, o = "juego" }
  t[96084] = { name = { es = "Algo en el agua" }, lvl = 40, o = "juego" }
  t[96085] = { name = { es = "Contaminación en el curso alto" }, lvl = 42, o = "juego" }
  t[96103] = { name = { es = "Un festín para los buitres" }, lvl = 38, o = "juego" }
  t[96104] = { name = { es = "La canción del zancaalta" }, lvl = 39, o = "juego" }
  t[96105] = { name = { es = "El rey de las Llanuras Salvajes" }, lvl = 41, o = "juego" }
  t[96107] = { name = { es = "Plumas letales" }, lvl = 40, o = "juego" }
  t[96108] = { name = { es = "Puntas envenenadas" }, lvl = 40, o = "juego" }
  t[96109] = { name = { es = "El carcaj de un cazador" }, lvl = 40, o = "juego" }
  t[96125] = { name = { es = "Un poquito de ayuda" }, lvl = 43, o = "juego" }
  t[96126] = { name = { es = "Prisionero de los ogros" }, lvl = 44, o = "juego" }
  t[96130] = { name = { es = "Chakuyak" }, lvl = 5, xp = 340, giver = { 3065 }, turnin = { 3065 }, o = "juego" }
  t[96131] = { name = { es = "Viejo aburrido, viejo amigo" }, lvl = 58, o = "juego" }
  t[96135] = { name = { es = "Acudid a mi llamada", en = "Heed My Call" }, lvl = 40, req = 30, next = 96016, classes = { "SHAMAN" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 79358 }, excl = { 79366 }, giver = { 259023 }, turnin = { 259023 }, o = "juego" }
  t[96136] = { name = { es = "Llamada del aire", en = "Call of Air" }, lvl = 35, req = 30, next = 79360, races = { 96 }, excl = { 1531, 1532 }, giver = { 259119 }, turnin = { 5905 }, o = "juego" }
  t[96137] = { name = { es = "Daga de Ira" }, lvl = 25, o = "juego" }
  t[96138] = { name = { es = "Arco de Merrick" }, lvl = 30, o = "juego" }
  t[96139] = { name = { es = "La familia Valor" }, lvl = 23, xp = 1400, giver = { 268 }, o = "juego" }
  t[96145] = { name = { es = "Con alas y garras" }, lvl = 58, o = "juego" }
  t[96204] = { name = { es = "La cólera de la Formavientos", en = "The Windshaper's Wrath" }, lvl = 22, req = 18, next = 95034, classes = { "PALADIN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 91862 }, giver = { 248755 }, turnin = { 259620 }, o = "juego" }
  t[96209] = { name = { es = "El anciano Orokai" }, lvl = 58, o = "juego" }
  t[96222] = { name = { es = "El khan Hratha" }, lvl = 42, o = "juego" }
  t[96241] = { name = { es = "Un veneno extraordinario" }, lvl = 29, o = "juego" }
  t[96243] = { name = { es = "La llamada de la tierra" }, lvl = 4, o = "juego" }
  t[96252] = { name = { es = "Tesoros deslustrados" }, lvl = 58, o = "juego" }
  t[96255] = { name = { es = "Amalgama de tuétano" }, lvl = 58, o = "juego" }
  t[96259] = { name = { es = "Defender a los muertos" }, lvl = 29, o = "juego" }
  t[96260] = { name = { es = "Más fuerte que el acero" }, lvl = 29, req = 23, races = { 2, 5, 6, 8, 96 }, giver = { 264072 }, turnin = { 264072 }, bag = 12, o = "juego" }
  t[96261] = { name = { es = "La madre de linaje" }, lvl = 30, o = "juego" }
  t[96262] = { name = { es = "Piñas con púas" }, lvl = 57, o = "juego" }
  t[96264] = { name = { es = "Ayuda elemental", en = "Elemental Aid" }, lvl = 33, req = 30, next = 79358, classes = { "SHAMAN" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 94789 }, giver = { 259023 }, turnin = { 259023 }, o = "juego" }
  t[96294] = { name = { es = "Una verdad más oscura" }, lvl = 30, o = "juego" }
  t[96296] = { name = { es = "Corrupción fétida" }, lvl = 58, o = "juego" }
  t[96301] = { name = { es = "Limpieza a fondo" }, lvl = 60, o = "juego" }
  t[96302] = { name = { es = "Archiabsolución" }, lvl = 60, o = "juego" }
  t[96303] = { name = { es = "Recuerdo borroso" }, lvl = 60, o = "juego" }
  t[96321] = { name = { es = "El dios moribundo" }, lvl = 58, o = "juego" }
  t[96322] = { name = { es = "Ahora, la venganza es amarga" }, lvl = 58, o = "juego" }
  t[96332] = { name = { es = "Corta venganza", en = "A Little Payback" }, lvl = 53, giver = { 260383 }, req = 48, races = { 2, 5, 6, 8, 96 }, prevAny = { 95285 }, turnin = { 260383 }, items = { 279824, 279826, 279829 }, o = "juego" }
  t[96334] = { name = { es = "Pañuelos rojo sangre", en = "Blood Red Bandanas" }, lvl = 53, giver = { 260383 }, req = 48, races = { 2, 5, 6, 8, 96 }, prevAny = { 95285 }, turnin = { 3144 }, items = { 279448, 279473 }, o = "juego" }
  t[96335] = { name = { es = "El hombre de las cadenas de hierro", en = "The Man in the Iron Chains" }, lvl = 53, giver = { 264770 }, o = "juego" }
  t[96337] = { name = { es = "Más valioso que el oro" }, lvl = 53, o = "juego" }
  t[96369] = { name = { es = "Malas noticias para Folkar" }, lvl = 53, o = "juego" }
  t[96376] = { name = { es = "Secretos de Estado" }, lvl = 53, o = "juego" }
  t[96377] = { name = { es = "Secretos de Estado" }, lvl = 53, o = "juego" }
  t[96379] = { name = { es = "Secretos de Estado" }, lvl = 53, o = "juego" }
  t[96381] = { name = { es = "Un poquito de trabajo sucio", en = "A Bit of Wet Work" }, lvl = 53, giver = { 260271 }, req = 48, races = { 1, 3, 4, 7, 95 }, prevAny = { 95198 }, turnin = { 260271 }, items = { 279825, 279826, 279829 }, o = "juego" }
  t[96390] = { name = { es = "Arráncalos de raíz" }, giver = { 264936 }, o = "juego" }
end bloque() end
do local function bloque()
  t[96391] = { name = { es = "Mapa subterráneo", en = "Underground Map" }, lvl = 15, req = 9, next = 96393, races = { 1, 3, 4, 7, 95 }, giverItem = { 274268 }, turnin = { 264936 }, o = "juego" }
  t[96392] = { name = { es = "La vigilancia de Farsen" }, giver = { 264936 }, o = "juego" }
  t[96393] = { name = { es = "Incursión en la Antigua Forjaz", en = "Old Ironforge Incursion" }, lvl = 16, giver = { 264936 }, req = 9, races = { 1, 3, 4, 7, 95 }, prevAny = { 96391 }, turnin = { 2784 }, items = { 279894, 279895, 279896 }, o = "juego" }
  t[96394] = { name = { es = "Los muertos sin descanso", en = "The Restless Dead" }, giver = { 264943 }, lvl = 15, req = 10, races = { 1, 3, 4, 7, 95 }, turnin = { 264943 }, items = { 279897, 280095 }, o = "juego" }
  t[96395] = { name = { es = "Un agravio antiguo", en = "An Ancient Grudge" }, giver = { 265002 }, lvl = 15, req = 10, turnin = { 265002 }, o = "juego" }
  t[96403] = { name = { es = "Reliquias importantes", en = "Important Heirlooms" }, giver = { 265003 }, lvl = 15, req = 10, races = { 1, 3, 4, 7, 95 }, turnin = { 265003 }, items = { 279898, 280096 }, o = "juego" }
  t[96408] = { name = { es = "Un visitante en Dun Morogh" }, giver = { 1376 }, o = "juego" }
  t[96435] = { name = { es = "Un final apropiado" }, lvl = 58, o = "juego" }
  t[96438] = { name = { es = "Batalla en el Aquelarre Mannoroc", en = "Battle at the Mannoroc Coven" }, lvl = 40, req = 35, classes = { "PALADIN" }, races = { 1, 3, 4, 7, 95 }, giver = { 5492 }, turninObj = { 423703 }, o = "juego" }
  t[96449] = { name = { es = "El refugio secreto de Aeonas", en = "Aeonas's Secret Refuge" }, lvl = 40, req = 35, classes = { "PALADIN" }, races = { 1, 3, 4, 7, 95 }, giver = { 3179 }, turnin = { 217957 }, o = "juego" }
  t[96476] = { name = { es = "En busca de Aeonas", en = "In Search of Aeonas" }, lvl = 53, req = 45, classes = { "PALADIN" }, races = { 1, 3, 4, 7, 95 }, giver = { 5492 }, turnin = { 221587 }, o = "juego" }
  t[96494] = { name = { es = "Tormenta inminente" }, lvl = 59, o = "juego" }
  t[96529] = { name = { es = "El impacto del pacto" }, lvl = 59, o = "juego" }
  t[96550] = { name = { es = "Recuerdos de batalla" }, lvl = 58, o = "juego" }
  t[96558] = { name = { es = "El consuelo del soldado" }, lvl = 60, o = "juego" }
  t[96559] = { name = { es = "Entrega de suministros" }, lvl = 57, o = "juego" }
  t[96561] = { name = { es = "Últimos deseos" }, lvl = 60, o = "juego" }
  t[96603] = { name = { es = "Magia inestable" }, lvl = 60, o = "juego" }
  t[96605] = { name = { es = "El gran mundo exterior" }, lvl = 6, xp = 410, giver = { 265810 }, turnin = { 265810 }, o = "juego" }
  t[96606] = { name = { es = "El gran mundo exterior" }, lvl = 6, giver = { 265811 }, o = "juego" }
  t[96609] = { name = { es = "El sabor del hogar" }, lvl = 52, o = "juego" }
  t[96616] = { name = { es = "Hierbas para los magullados y cansados" }, lvl = 57, o = "juego" }
  t[96622] = { name = { es = "Descanso sin dolor" }, lvl = 57, o = "juego" }
  t[96626] = { name = { es = "Acampada para novatos: cocinar" }, lvl = 6, xp = 270, giver = { 263399 }, turnin = { 1430 }, o = "juego" }
  t[96627] = { name = { es = "El aventurero" }, lvl = 6, xp = 410, giver = { 197 }, turnin = { 263399 }, o = "juego" }
  t[96630] = { name = { es = "El aventurero" }, o = "juego" }
  t[96634] = { name = { es = "Acampada para novatos: cocinar" }, giver = { 265811 }, o = "juego" }
  t[96659] = { name = { es = "La aventurera" }, lvl = 6, xp = 410, giver = { 2981 }, turnin = { 265810 }, o = "juego" }
  t[96661] = { name = { es = "Acampada para novatos: cocinar" }, lvl = 6, xp = 270, giver = { 265810 }, turnin = { 3067 }, o = "juego" }
  t[96666] = { name = { es = "Predilección Pielcorteza" }, lvl = 57, o = "juego" }
  t[96674] = { name = { es = "Borregos a la fuga" }, lvl = 56, o = "juego" }
  t[96676] = { name = { es = "Infiltración en el Pacto Endrino" }, lvl = 59, o = "juego" }
  t[96735] = { name = { es = "¡¿Un brindis?!" }, o = "juego" }
  t[96770] = { name = { es = "La cabeza del médico brujo" }, lvl = 46, o = "juego" }
  t[96771] = { name = { es = "La venganza del Altonato", en = "Vengeance of the Highborne" }, lvl = 45, giver = { 268425 }, req = 37, races = { 1, 3, 4, 7, 95 }, turnin = { 268425 }, o = "juego" }
  t[96772] = { name = { es = "El diario del dragón", en = "The Dragon's Journal" }, lvl = 53, giver = { 20735 }, req = 46, races = { 1, 3, 4, 7, 95 }, turnin = { 20735 }, o = "juego" }
  t[96773] = { name = { es = "El ojo del Gélido", en = "The Coldbringer's Eye" }, lvl = 41, giver = { 1284 }, req = 34, races = { 1, 3, 4, 7, 95 }, turnin = { 20735 }, o = "juego" }
  t[96774] = { name = { es = "Un antiguo ídolo Gurubashi" }, lvl = 40, o = "juego" }
  t[96775] = { name = { es = "La cabeza de Zum'Rah", en = "Zum'rah's Head" }, lvl = 46, giver = { 264074 }, req = 42, races = { 2, 5, 6, 8, 96 }, turnin = { 264074 }, o = "juego" }
  t[96776] = { name = { es = "Resplandor de An'she", en = "An'she's Radiance" }, lvl = 51, giver = { 268557 }, req = 43, races = { 2, 5, 6, 8, 96 }, turnin = { 268557 }, o = "juego" }
  t[96779] = { name = { es = "Sabotaje al Sindicato", en = "Syndicate Sabotage" }, lvl = 24, req = 24, classes = { "ROGUE" }, prevAny = { 6681 }, giver = { 13085 }, turnin = { 13085 }, o = "juego" }
  t[96781] = { name = { es = "Despejando incógnitas", en = "What's the Big Idea?" }, lvl = 36, req = 24, next = 96782, classes = { "ROGUE" }, prevAny = { 6681 }, giver = { 13085 }, turnin = { 13085 }, o = "juego" }
  t[96782] = { name = { es = "Extracción encubierta", en = "Covert Extraction" }, lvl = 36, req = 24, classes = { "ROGUE" }, races = { 1, 3, 4, 7, 95 }, prevAny = { 96781 }, giver = { 13085 }, turnin = { 13085 }, o = "juego" }
  t[96783] = { name = { es = "La entrada", en = "A Way In" }, lvl = 36, req = 24, next = 96784, classes = { "ROGUE" }, prevAny = { 6681 }, giver = { 13085 }, turninObj = { 656157 }, o = "juego" }
  t[96784] = { name = { es = "Maestro del disfraz", en = "Master of Disguise" }, lvl = 36, req = 24, next = 96785, classes = { "ROGUE" }, prevAny = { 96783 }, giverObj = { 656157 }, turnin = { 266847 }, o = "juego" }
  t[96785] = { name = { es = "No pienso irme de la lengua", en = "Ain't No Telling" }, lvl = 36, req = 24, next = 96786, classes = { "ROGUE" }, prevAny = { 96784 }, giver = { 266847 }, turnin = { 266847 }, o = "juego" }
  t[96786] = { name = { es = "El gran golpe de la Hermandad", en = "The Syndicate Sting" }, lvl = 36, req = 24, classes = { "ROGUE" }, prevAny = { 96785 }, giver = { 266847 }, turnin = { 13085 }, o = "juego" }
  t[96796] = { name = { es = "El taller de los bosques" }, lvl = 56, o = "juego" }
  t[96797] = { name = { es = "El huérfano" }, lvl = 54, o = "juego" }
  t[96798] = { name = { es = "Hacia la oscuridad" }, lvl = 54, o = "juego" }
  t[96799] = { name = { es = "Una seria responsabilidad" }, lvl = 54, o = "juego" }
  t[96800] = { name = { es = "Fuera de plazo" }, lvl = 38, o = "juego" }
  t[96811] = { name = { es = "Escapar de las sombras" }, lvl = 54, o = "juego" }
  t[96812] = { name = { es = "La sangre tira" }, lvl = 54, o = "juego" }
  t[96830] = { name = { es = "Visión lejana guiada" }, lvl = 57, o = "juego" }
  t[96833] = { name = { es = "Fauces venenosas" }, lvl = 56, o = "juego" }
  t[96874] = { name = { es = "Hacha de espinazo" }, o = "juego" }
  t[96912] = { name = { es = "Campo de honor: semana 1" }, lvl = 60, o = "juego" }
  t[96913] = { name = { es = "Campo de honor: semana 2" }, lvl = 60, o = "juego" }
  t[96930] = { name = { es = "El córvido caprichoso" }, lvl = 58, o = "juego" }
  t[96931] = { name = { es = "Montaña arriba" }, lvl = 58, o = "juego" }
  t[96939] = { name = { es = "El equilibrio entre la vida y la muerte" }, lvl = 58, o = "juego" }
  t[96957] = { name = { es = "Huesos, dulces huesos" }, lvl = 58, o = "juego" }
  t[96959] = { name = { es = "Las fogatas del maestro del acero" }, lvl = 59, o = "juego" }
  t[96964] = { name = { es = "Una astuta criatura" }, lvl = 59, o = "juego" }
  t[96971] = { name = { es = "Engañar a un demonio" }, lvl = 59, o = "juego" }
  t[96978] = { name = { es = "Venado violento" }, lvl = 57, o = "juego" }
  t[96979] = { name = { es = "Refresco sagrado" }, lvl = 57, o = "juego" }
  t[96982] = { name = { es = "Tu primer kodo de montar" }, lvl = 40, o = "juego" }
  t[96983] = { name = { es = "La senda del viento de Yashiro" }, lvl = 60, o = "juego" }
  t[96984] = { name = { es = "El corazón de la perturbación", en = "Heart of Disruption" }, lvl = 33, giver = { 2410 }, req = 24, next = 97287, races = { 2, 5, 6, 8, 96 }, prevAny = { 92434 }, excl = { 92458 }, turnin = { 2410 }, items = { 279842, 279843, 279844 }, o = "juego" }
  t[96986] = { name = { es = "El Caballero de la Tumba", en = "The Grave Knight" }, lvl = 33, giver = { 2278 }, req = 24, races = { 2, 5, 6, 8, 96 }, turnin = { 2278 }, items = { 251963, 251965 }, o = "juego" }
  t[96987] = { name = { es = "Educación oportunista", en = "Opportunistic Education" }, lvl = 33, giver = { 268743 }, req = 24, races = { 2, 5, 6, 8, 96 }, turnin = { 268743 }, items = { 279845, 279846 }, o = "juego" }
  t[96988] = { name = { es = "Fuente de poder", en = "Source of Power" }, lvl = 33, giver = { 11044 }, req = 24, races = { 2, 5, 6, 8, 96 }, turnin = { 11044 }, items = { 279847, 279848 }, o = "juego" }
  t[96989] = { name = { es = "Tu primer raptor de montar" }, lvl = 40, o = "juego" }
  t[96991] = { name = { es = "Ayuda de altas cumbres" }, lvl = 59, o = "juego" }
  t[96992] = { name = { es = "Reabastecimiento" }, lvl = 57, o = "juego" }
  t[96994] = { name = { es = "Tu primer lobo de montar" }, lvl = 40, o = "juego" }
  t[96996] = { name = { es = "Tu primer zancavendavales" }, lvl = 40, o = "juego" }
  t[96997] = { name = { es = "Un corcel en la muerte como lo fue en vida" }, lvl = 40, o = "juego" }
  t[96998] = { name = { es = "Colores tribales" }, lvl = 58, o = "juego" }
  t[96999] = { name = { es = "Devolución a domicilio" }, lvl = 58, o = "juego" }
  t[97000] = { name = { es = "Recuerdos en la sierra" }, lvl = 57, o = "juego" }
  t[97001] = { name = { es = "El legado de los Sierra" }, lvl = 57, o = "juego" }
  t[97005] = { name = { es = "Chol'aruk el Devorador" }, lvl = 21, o = "juego" }
  t[97006] = { name = { es = "Reivindicación ante notario" }, lvl = 60, o = "juego" }
  t[97007] = { name = { es = "Preservación de la madera" }, lvl = 57, o = "juego" }
  t[97009] = { name = { es = "La miseria de Maerion" }, lvl = 59, o = "juego" }
  t[97010] = { name = { es = "Revancha rúnica" }, lvl = 59, o = "juego" }
  t[97017] = { name = { es = "Tu primer carnero de montar" }, lvl = 40, o = "juego" }
  t[97018] = { name = { es = "Lecciones de monta" }, lvl = 40, o = "juego" }
  t[97022] = { name = { es = "Informar a Danitha", en = "Report to Danitha" }, lvl = 40, req = 40, next = 94971, classes = { "PALADIN" }, races = { 5 }, giver = { 246344, 260093 }, turnin = { 246378 }, o = "juego" }
  t[97029] = { name = { es = "Eluuvi'anaa" }, lvl = 16, o = "juego" }
  t[97045] = { name = { es = "Tu primer caballo" }, lvl = 40, o = "juego" }
  t[97046] = { name = { es = "Tu primer mecazancudo" }, lvl = 40, o = "juego" }
  t[97047] = { name = { es = "Cocinero entre rejas" }, lvl = 38, o = "juego" }
  t[97048] = { name = { es = "Vuelta al puerto" }, lvl = 38, o = "juego" }
  t[97049] = { name = { es = "Esencia de babosa rezumante" }, lvl = 60, o = "juego" }
  t[97074] = { name = { es = "Lecciones de monta" }, lvl = 40, o = "juego" }
  t[97119] = { name = { es = "Nos vamos a poner las botas" }, lvl = 57, o = "juego" }
  t[97130] = { name = { es = "Antiguos secretos Gurubashi" }, lvl = 40, o = "juego" }
  t[97168] = { name = { es = "Asistencia material" }, lvl = 60, o = "juego" }
  t[97169] = { name = { es = "La amenaza de Atracoscuro" }, lvl = 60, o = "juego" }
  t[97170] = { name = { es = "Lecciones de monta" }, lvl = 40, o = "juego" }
  t[97171] = { name = { es = "Tu primer caballo" }, lvl = 40, o = "juego" }
  t[97173] = { name = { es = "Magia Faucenegra" }, lvl = 59, o = "juego" }
  t[97174] = { name = { es = "Un esfuerzo digno" }, lvl = 60, o = "juego" }
  t[97175] = { name = { es = "Un sacrificio necesario" }, lvl = 60, o = "juego" }
  t[97176] = { name = { es = "Exorcismo en Valle del Terror" }, lvl = 60, o = "juego" }
  t[97177] = { name = { es = "Actos de piedad" }, lvl = 60, o = "juego" }
  t[97178] = { name = { es = "Ott de Molino Tarren" }, lvl = 60, o = "juego" }
  t[97179] = { name = { es = "Recopilación de artículos" }, lvl = 60, o = "juego" }
  t[97180] = { name = { es = "La obra maestra de Ott" }, lvl = 60, o = "juego" }
  t[97182] = { name = { es = "Una venganza como ofrenda" }, lvl = 60, o = "juego" }
  t[97183] = { name = { es = "La barda de arcanita bendita" }, lvl = 60, o = "juego" }
  t[97184] = { name = { es = "El cristal de adivinación" }, lvl = 60, o = "juego" }
  t[97185] = { name = { es = "Justicia y reprensión" }, lvl = 60, o = "juego" }
  t[97186] = { name = { es = "Alimento para caballos enriquecido con maná" }, lvl = 60, o = "juego" }
  t[97188] = { name = { es = "Lecciones de monta" }, lvl = 40, o = "juego" }
  t[97194] = { name = { es = "Lecciones de monta" }, lvl = 40, o = "juego" }
  t[97196] = { name = { es = "El ojo del Gélido", en = "The Coldbringer's Eye" }, lvl = 41, giver = { 264078 }, req = 34, races = { 2, 5, 6, 8, 96 }, turnin = { 264078 }, o = "juego" }
  t[97197] = { name = { es = "El fragmento de las Tierras de Fuego" }, lvl = 55, o = "juego" }
  t[97198] = { name = { es = "Magia Faucenegra" }, lvl = 59, o = "juego" }
  t[97200] = { name = { es = "Lecciones de monta" }, lvl = 40, o = "juego" }
  t[97203] = { name = { es = "Lecciones de monta" }, lvl = 40, o = "juego" }
  t[97204] = { name = { es = "Lecciones de monta" }, lvl = 40, o = "juego" }
  t[97205] = { name = { es = "Lecciones de monta" }, lvl = 40, o = "juego" }
  t[97234] = { name = { es = "Sala de lectura" }, o = "juego" }
  t[97236] = { name = { es = "Colmillo de Githyiss" }, o = "juego" }
  t[97237] = { name = { es = "Estanterías a tu disposición" }, o = "juego" }
  t[97243] = { name = { es = "La llamada del fuego", en = "Call of Fire" }, lvl = 10, req = 10, next = 97244, classes = { "SHAMAN" }, races = { 96 }, excl = { 1524 }, giver = { 252382, 254082 }, turnin = { 268592 }, o = "juego" }
  t[97244] = { name = { es = "La llamada del fuego", en = "Call of Fire" }, lvl = 10, req = 10, next = 97245, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 97243 }, giver = { 268592 }, turnin = { 268592 }, o = "juego" }
  t[97245] = { name = { es = "La llamada del fuego", en = "Call of Fire" }, lvl = 10, req = 10, next = 97257, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 97244 }, giver = { 268592 }, turnin = { 268592 }, o = "juego" }
  t[97253] = { name = { es = "Volver con piezas de una pieza" }, req = 9, lvl = 15, giver = { 7161 }, turnin = { 7161 }, bag = 8, o = "juego" }
  t[97257] = { name = { es = "La llamada del fuego", en = "Call of Fire" }, lvl = 10, req = 10, classes = { "SHAMAN" }, races = { 2, 5, 6, 8, 96 }, prevAny = { 97245 }, giver = { 268592 }, turnin = { 252382 }, items = { 5176, 263412 }, o = "juego" }
  t[97264] = { name = { es = "Control de los Dentoesquirla" }, lvl = 58, o = "juego" }
  t[97265] = { name = { es = "Odio al Odio Feroz" }, lvl = 33, o = "juego" }
  t[97270] = { name = { es = "Pelea en la Marra" }, lvl = 60, o = "juego" }
  t[97282] = { name = { es = "Potencial tormentoso" }, o = "juego" }
  t[97284] = { name = { es = "Venganza de Vahlarriel" }, lvl = 33, o = "juego" }
  t[97286] = { name = { es = "Acceso a la investigación", en = "Research Access" }, lvl = 20, req = 1, classes = { "MAGE" }, prevAny = { 78124, 78127, 78142, 78143, 78145, 78146, 78147, 78148, 78149, 79091, 79092, 79093, 79094, 79095, 79096, 79097, 79535, 79947, 79948, 79949, 79950, 79951, 79952, 79953, 81947, 81949, 81951, 81952, 81953, 81954, 81955, 81956, 84395, 84396, 84397, 84398, 84399, 84400, 84401, 84402 }, giver = { 211022, 211033 }, turnin = { 211022, 211033 }, o = "juego" }
  t[97287] = { name = { es = "Negociaciones astutas" }, lvl = 33, o = "juego" }
  t[97288] = { name = { es = "Tormento interminable", en = "Unending Torment" }, lvl = 21, giver = { 250660 }, req = 15, next = 97289, races = { 2, 5, 6, 8, 96 }, turnin = { 2055 }, o = "juego" }
  t[97289] = { name = { es = "Tormento interminable" }, lvl = 21, o = "juego" }
  t[97290] = { name = { es = "Tormento interminable" }, lvl = 21, o = "juego" }
  t[97291] = { name = { es = "Tormento interminable" }, lvl = 21, o = "juego" }
  t[97292] = { name = { es = "Tormento interminable" }, lvl = 21, o = "juego" }
  t[97319] = { name = { es = "Un primo lejano" }, lvl = 55, o = "juego" }
  t[97327] = { name = { es = "Faltriqueras de los Faucenegra" }, lvl = 60, o = "juego" }
  t[97328] = { name = { es = "Cualquier objeto de valor" }, lvl = 35, o = "juego" }
  t[97329] = { name = { es = "¿Dónde está la llave?" }, lvl = 35, o = "juego" }
  t[97331] = { name = { es = "La gran evasión de Zimmix" }, lvl = 35, o = "juego" }
  t[97332] = { name = { es = "Tropezar dos veces con la misma piedra" }, lvl = 41, o = "juego" }
  t[97378] = { name = { es = "Escamarreflejo" }, lvl = 50, o = "juego" }
  t[97386] = { name = { es = "La ofensa de Grom'gol" }, lvl = 44, o = "juego" }
  t[97403] = { name = { es = "Devastadores bicéfalos" }, lvl = 59, o = "juego" }
  t[97404] = { name = { es = "Un carácter horror-oso" }, lvl = 59, o = "juego" }
  t[97405] = { name = { es = "Quejas por ruidos" }, lvl = 44, o = "juego" }
  t[97411] = { name = { es = "Una propuesta seria" }, lvl = 60, o = "juego" }
  t[97412] = { name = { es = "Una compensación justa" }, lvl = 60, o = "juego" }
  t[97420] = { name = { es = "Reduce, reutiliza, reconcilia" }, lvl = 36, o = "juego" }
  t[97446] = { name = { es = "Tu primer kodo de montar", en = "Your First Riding Kodo" }, lvl = 40, req = 40, races = { 6 }, excl = { 95511, 96982, 96989, 96994, 96996, 96997, 97017, 97045, 97046, 97171, 98166, 99326 }, giver = { 269152 }, turnin = { 269152 }, items = { 277960 }, best = 3, o = "juego" }
  t[97447] = { name = { es = "Una propuesta seria" }, lvl = 60, o = "juego" }
  t[97453] = { name = { es = "Mala hierba segada" }, lvl = 38, o = "juego" }
  t[97485] = { name = { es = "Tradiciones de la cima" }, lvl = 10, xp = 420, giver = { 269068 }, o = "juego" }
  t[97490] = { name = { es = "Que escampe la granizada" }, lvl = 60, o = "juego" }
  t[97530] = { name = { es = "Machacadunas deudores" }, lvl = 47, o = "juego" }
  t[97534] = { name = { es = "Las arenas del trapicheo" }, lvl = 45, o = "juego" }
  t[97536] = { name = { es = "Basura gnómica" }, lvl = 45, o = "juego" }
  t[97538] = { name = { es = "Pigmentos para pinturas" }, lvl = 26, o = "juego" }
  t[97539] = { name = { es = "Suturas sedosas" }, lvl = 36, o = "juego" }
  t[97540] = { name = { es = "Oasis" }, lvl = 50, o = "juego" }
  t[97617] = { name = { es = "Comprobaciones de seguridad" }, lvl = 40, o = "juego" }
  t[97663] = { name = { es = "Suministros y estudios" }, lvl = 40, o = "juego" }
  t[97821] = { name = { es = "Reflejo de espejismo" }, lvl = 42, o = "juego" }
  t[97883] = { name = { es = "El fin de la Horda Oscura" }, lvl = 60, o = "juego" }
  t[97884] = { name = { es = "El arsenal de Clarosol" }, lvl = 40, o = "juego" }
  t[97894] = { name = { es = "Asuntos en Auberdine" }, lvl = 17, xp = 644, giver = { 7232 }, o = "juego" }
  t[97914] = { name = { es = "Expansión de horizontes" }, lvl = 17, xp = 625, giver = { 3649 }, o = "juego" }
  t[97915] = { name = { es = "Acampada para novatos: alquimia" }, lvl = 6, giver = { 263399 }, o = "juego" }
  t[97916] = { name = { es = "Acampada para novatos: herrería" }, o = "juego" }
  t[97917] = { name = { es = "Acampada para novatos: encantamiento" }, lvl = 6, o = "juego" }
  t[97918] = { name = { es = "Acampada para novatos: ingeniería" }, lvl = 6, o = "juego" }
  t[97919] = { name = { es = "Acampada para novatos: primeros auxilios" }, lvl = 6, xp = 270, giver = { 263399 }, turnin = { 2329 }, o = "juego" }
  t[97920] = { name = { es = "Acampada para novatos: pesca" }, lvl = 6, xp = 270, giver = { 263399 }, turnin = { 1651 }, o = "juego" }
  t[97921] = { name = { es = "Acampada para novatos: herboristería" }, giver = { 263399 }, o = "juego" }
  t[97922] = { name = { es = "Acampada para novatos: peletería" }, lvl = 6, xp = 270, giver = { 263399 }, turnin = { 1632 }, o = "juego" }
  t[97923] = { name = { es = "Acampada para novatos: minería" }, o = "juego" }
  t[97924] = { name = { es = "Acampada para novatos: desuello" }, lvl = 6, xp = 270, giver = { 263399 }, turnin = { 6306 }, o = "juego" }
  t[97925] = { name = { es = "Acampada para novatos: sastrería" }, o = "juego" }
  t[97928] = { name = { es = "Acampada para novatos: herrería" }, lvl = 6, o = "juego" }
  t[97930] = { name = { es = "Acampada para novatos: ingeniería" }, lvl = 6, o = "juego" }
  t[97934] = { name = { es = "Acampada para novatos: peletería" }, lvl = 6, o = "juego" }
  t[97936] = { name = { es = "Acampada para novatos: desuello" }, lvl = 6, xp = 270, giver = { 265810 }, turnin = { 6290 }, o = "juego" }
  t[97940] = { name = { es = "Acampada para novatos: encantamiento" }, lvl = 6, o = "juego" }
  t[97941] = { name = { es = "Acampada para novatos: ingeniería" }, lvl = 6, o = "juego" }
  t[97942] = { name = { es = "Acampada para novatos: primeros auxilios" }, lvl = 6, giver = { 265811 }, o = "juego" }
  t[97944] = { name = { es = "Acampada para novatos: herboristería" }, giver = { 265811 }, o = "juego" }
  t[97946] = { name = { es = "Acampada para novatos: peletería" }, o = "juego" }
  t[97949] = { name = { es = "Acampada para novatos: desuello" }, giver = { 265811 }, o = "juego" }
  t[97950] = { name = { es = "Acampada para novatos: sastrería" }, lvl = 6, o = "juego" }
  t[97952] = { name = { es = "Acampada para novatos: herrería" }, o = "juego" }
  t[97954] = { name = { es = "Acampada para novatos: ingeniería" }, lvl = 6, o = "juego" }
  t[97973] = { name = { es = "Acampada para novatos: sastrería" }, o = "juego" }
  t[97977] = { name = { es = "La llamada de la naturaleza" }, giver = { 1992 }, o = "juego" }
  t[97979] = { name = { es = "La diosa provee" }, lvl = 1, giver = { 3595 }, o = "juego" }
  t[97985] = { name = { es = "Corazones atronadores" }, lvl = 33, o = "juego" }
  t[97986] = { name = { es = "Enjuiciador Argenta" }, lvl = 57, o = "juego" }
  t[97987] = { name = { es = "Orden Eminente de Ventormenta" }, lvl = 57, o = "juego" }
  t[97988] = { name = { es = "Formavientos de Orgrimmar" }, lvl = 57, o = "juego" }
  t[98013] = { name = { es = "Fuerzas henchidas" }, lvl = 20, o = "juego" }
  t[98025] = { name = { es = "SE BUSCA: Jai'vhanel" }, lvl = 13, xp = 1150, turnin = { 2930 }, choice = { 281289, 287062 }, o = "juego" }
  t[98027] = { name = { es = "El collar de media luna resplandeciente" }, lvl = 26, o = "juego" }
  t[98028] = { name = { es = "Barón Marinous", en = "Baron Marinous" }, lvl = 21, req = 17, races = { 1, 3, 4, 7, 95 }, giverItem = { 279275 }, turnin = { 3616 }, items = { 281291, 281292 }, best = 3, o = "juego" }
  t[98042] = { name = { es = "Todo son risas hasta que..." }, lvl = 17, o = "juego" }
  t[98059] = { name = { es = "El tesoro de Trabalomas" }, lvl = 27, o = "juego" }
  t[98067] = { name = { es = "Ojos de los centinelas" }, giver = { 8396 }, o = "juego" }
  t[98069] = { name = { es = "Los suministros de Viento Libre robados" }, lvl = 30, o = "juego" }
  t[98070] = { name = { es = "Silenciar el chirrido" }, lvl = 30, o = "juego" }
  t[98071] = { name = { es = "El oficio de cervecero" }, lvl = 27, o = "juego" }
  t[98072] = { name = { es = "Crocos del cielo" }, lvl = 27, o = "juego" }
  t[98093] = { name = { es = "Un campo que despejar" }, lvl = 23, o = "juego" }
  t[98094] = { name = { es = "Asistencia a los exploradores" }, lvl = 25, o = "juego" }
  t[98095] = { name = { es = "Ventajas valiosas" }, lvl = 25, o = "juego" }
  t[98096] = { name = { es = "Hermanas en el deber" }, lvl = 47, o = "juego" }
  t[98109] = { name = { es = "Filo sangrante" }, lvl = 57, o = "juego" }
  t[98155] = { name = { es = "Las pelambres de pestillejo prístinas" }, lvl = 29, o = "juego" }
  t[98156] = { name = { es = "Pelambres prístinas empaquetadas" }, lvl = 29, o = "juego" }
  t[98166] = { name = { es = "Tu primer caballo" }, lvl = 40, o = "juego" }
  t[98189] = { name = { es = "Devolver la Estatuilla" }, lvl = 25, o = "juego" }
  t[98190] = { name = { es = "Un amigo de la familia" }, lvl = 25, o = "juego" }
  t[98191] = { name = { es = "Un amigo de la familia" }, lvl = 25, o = "juego" }
  t[98192] = { name = { es = "Despellejar con cuidado y con destreza" }, lvl = 43, o = "juego" }
  t[98197] = { name = { es = "Botín de guerra" }, lvl = 22, o = "juego" }
  t[98203] = { name = { es = "Médico brujo Ti'ik" }, lvl = 49, o = "juego" }
  t[98205] = { name = { es = "¡Las crías son lo peor!" }, lvl = 44, o = "juego" }
  t[98208] = { name = { es = "Flor de los cielos" }, lvl = 29, o = "juego" }
  t[98209] = { name = { es = "Flor de los cielos" }, lvl = 29, o = "juego" }
  t[98215] = { name = { es = "Escamas de dragón y colas chamuscadas" }, lvl = 44, o = "juego" }
  t[98216] = { name = { es = "Comprender el presente", en = "Understanding Our Present" }, lvl = 31, req = 23, next = 98310, races = { 1, 3, 4, 7, 95 }, prevAny = { 299 }, giver = { 1077 }, turnin = { 1077 }, o = "juego" }
  t[98219] = { name = { es = "Un teniente avergonzado" }, lvl = 30, o = "juego" }
  t[98221] = { name = { es = "Desde las cenizas" }, lvl = 28, o = "juego" }
  t[98223] = { name = { es = "Viejas costumbres" }, lvl = 31, o = "juego" }
  t[98230] = { name = { es = "Esta era su tierra" }, lvl = 29, o = "juego" }
  t[98231] = { name = { es = "Ingrediente activo" }, lvl = 44, o = "juego" }
  t[98233] = { name = { es = "La espada en el cieno" }, lvl = 42, o = "juego" }
  t[98240] = { name = { es = "Entrega de caja carmesí" }, lvl = 29, o = "juego" }
  t[98245] = { name = { es = "Agujas de tajobuche" }, lvl = 29, o = "juego" }
  t[98246] = { name = { es = "Tiempos difíciles" }, lvl = 29, o = "juego" }
  t[98247] = { name = { es = "Etiqueta de envíos" }, lvl = 60, xp = 670, turnin = { 256390 }, o = "juego" }
  t[98251] = { name = { es = "No pienso volver" }, lvl = 23, o = "juego" }
  t[98252] = { name = { es = "Un camino vacío" }, lvl = 23, o = "juego" }
  t[98282] = { name = { es = "Los peligros de la alquimia" }, lvl = 22, o = "juego" }
  t[98283] = { name = { es = "Carnicería" }, lvl = 30, o = "juego" }
  t[98285] = { name = { es = "Acampada para novatos: ingeniería" }, lvl = 6, o = "juego" }
  t[98286] = { name = { es = "Acampada para novatos: encantamiento" }, o = "juego" }
  t[98287] = { name = { es = "Acampada para novatos: ingeniería" }, lvl = 6, o = "juego" }
  t[98291] = { name = { es = "Muerte a los Faucedraco", en = "Death to the Dragonmaw" }, lvl = 30, req = 22, next = 98297, races = { 1, 3, 4, 7, 95 }, prev = { 98245, 98246 }, giver = { 270637 }, turnin = { 270637 }, o = "juego" }
  t[98293] = { name = { es = "Desarme forzado" }, lvl = 30, o = "juego" }
  t[98297] = { name = { es = "Detener el ciclo", en = "Stopping the Cycle" }, lvl = 34, req = 24, next = 98300, races = { 1, 3, 4, 7, 95 }, prevAny = { 98291 }, giver = { 270637 }, turnin = { 270637 }, items = { 281312, 281313, 281314 }, best = 3, weapons = { { id = 281312, classes = 1493, name = { es = "Cetro de dragón caído", en = "Fallen Dragon's Scepter" } }, { id = 281313, classes = 7, name = { es = "Espada fiable", en = "Trusty Sword" } }, { id = 281314, classes = 1501, name = { es = "Colmillo de dragón subyugado", en = "Subdued Dragon's Fang" } } }, o = "juego" }
  t[98298] = { name = { es = "La locura de Arugal" }, lvl = 16, o = "juego" }
  t[98299] = { name = { es = "Detener la propagación" }, lvl = 20, o = "juego" }
  t[98300] = { name = { es = "Mensaje a Forjaz" }, lvl = 34, o = "juego" }
  t[98310] = { name = { es = "La forja del futuro", en = "Gleaning Our Future" }, lvl = 32, req = 24, next = 98313, races = { 1, 3, 4, 7, 95 }, prevAny = { 98216 }, giver = { 1077 }, turnin = { 1077 }, items = { 281319 }, best = 3, o = "juego" }
  t[98313] = { name = { es = "Un estudio más exhaustivo" }, lvl = 32, o = "juego" }
  t[98319] = { name = { es = "Asegurar la montaña" }, giver = { 271546 }, o = "juego" }
  t[98323] = { name = { es = "Asegurar la montaña" }, giver = { 271546 }, o = "juego" }
  t[98325] = { name = { es = "Sangre y truenos" }, lvl = 60, o = "juego" }
  t[98326] = { name = { es = "Aúllaescarcha" }, lvl = 9, giver = { 8508 }, o = "juego" }
  t[98340] = { name = { es = "El gran espíritu felino", en = "The Great Cat Spirit" }, lvl = 20, req = 20, next = 98341, classes = { "DRUID" }, races = { 6, 96 }, excl = { 98393 }, giver = { 3033 }, turnin = { 11802 }, o = "juego" }
  t[98341] = { name = { es = "El espíritu del gran felino natoviento", en = "The Great Windborne Cat Spirit" }, lvl = 20, req = 20, next = 98404, races = { 95, 96 }, prevAny = { 98340, 98393 }, excl = { 98394, 98405 }, giver = { 11802 }, turnin = { 272054 }, o = "juego" }
  t[98342] = { name = { es = "El gran espíritu felino", en = "The Great Cat Spirit" }, lvl = 20, req = 20, next = 98739, classes = { "DRUID" }, races = { 6 }, prevAny = { 98405 }, excl = { 98396, 98404 }, giver = { 11957 }, turnin = { 11957 }, o = "juego" }
  t[98362] = { name = { es = "Viaje a Cima del Trueno", en = "To Thunder Bluff" }, lvl = 20, req = 20, classes = { "DRUID" }, races = { 6, 96 }, prevAny = { 98731, 98738, 98739 }, excl = { 98397 }, giver = { 11802 }, turnin = { 3033 }, o = "juego" }
  t[98372] = { name = { es = "Un final desafortunado" }, lvl = 60, turnin = { 271866 }, o = "juego" }
  t[98386] = { name = { es = "El Molino de Alther" }, lvl = 21, xp = 1650, giver = { 341 }, turnin = { 341 }, o = "juego" }
  t[98387] = { name = { es = "Bloqueo Roca Negra" }, lvl = 21, xp = 1700, giver = { 382 }, turnin = { 382 }, o = "juego" }
  t[98391] = { name = { es = "La Hermandad de Elune" }, lvl = 10, giver = { 3600 }, o = "juego" }
  t[98393] = { name = { es = "El gran espíritu felino", en = "The Great Cat Spirit" }, lvl = 20, req = 20, next = 98394, classes = { "DRUID" }, races = { 4, 95 }, excl = { 98340 }, giver = { 4217 }, turnin = { 11802 }, o = "juego" }
  t[98394] = { name = { es = "El gran espíritu felino", en = "The Great Cat Spirit" }, lvl = 20, req = 20, next = 98396, classes = { "DRUID" }, races = { 4 }, prevAny = { 98340, 98393 }, excl = { 98341, 98405 }, giver = { 11802 }, turnin = { 11957 }, o = "juego" }
  t[98396] = { name = { es = "El gran espíritu felino", en = "The Great Cat Spirit" }, lvl = 20, req = 20, next = 98731, classes = { "DRUID" }, races = { 4 }, prevAny = { 98394 }, excl = { 98342, 98404 }, giver = { 11957 }, turnin = { 11957 }, o = "juego" }
  t[98397] = { name = { es = "A Darnassus", en = "To Darnassus" }, lvl = 20, req = 20, classes = { "DRUID" }, races = { 4, 95 }, prevAny = { 98731, 98738, 98739 }, excl = { 98362 }, giver = { 11802 }, turnin = { 4217 }, o = "juego" }
  t[98403] = { name = { es = "Odio enraizado" }, giver = { 3567 }, o = "juego" }
  t[98404] = { name = { es = "El espíritu del gran felino natoviento", en = "The Great Windborne Cat Spirit" }, lvl = 20, req = 20, next = 98738, classes = { "DRUID" }, races = { 95, 96 }, prevAny = { 98341 }, excl = { 98342, 98396 }, giver = { 272054 }, turnin = { 272054 }, o = "juego" }
  t[98405] = { name = { es = "El gran espíritu felino", en = "The Great Cat Spirit" }, lvl = 20, req = 20, next = 98342, classes = { "DRUID" }, races = { 6 }, prevAny = { 98340, 98393 }, excl = { 98341, 98394 }, giver = { 11802 }, turnin = { 11957 }, o = "juego" }
  t[98407] = { name = { es = "Demostración de fuerza" }, lvl = 17, xp = 978, giver = { 1070 }, turnin = { 1070 }, o = "juego" }
  t[98417] = { name = { es = "La senda de la venganza" }, lvl = 28, o = "juego" }
  t[98418] = { name = { es = "Furia compartida" }, lvl = 30, o = "juego" }
  t[98423] = { name = { es = "El tratado de entendimiento", en = "The Treaty of Understanding" }, lvl = 16, req = 9, races = { 1, 3, 4, 7, 95 }, giverItem = { 281030 }, turnin = { 2784 }, o = "juego" }
  t[98427] = { name = { es = "Cese de operaciones" }, o = "juego" }
  t[98447] = { name = { es = "La familia Valor" }, lvl = 27, o = "juego" }
  t[98459] = { name = { es = "Falta de virtud" }, lvl = 21, o = "juego" }
  t[98463] = { name = { es = "En boca de todos" }, lvl = 33, o = "juego" }
  t[98471] = { name = { es = "Mensaje del magister supremo" }, lvl = 35, o = "juego" }
  t[98477] = { name = { es = "Magia inestable" }, lvl = 60, o = "juego" }
  t[98517] = { name = { es = "La llamada del fuego", en = "Call of Fire" }, lvl = 10, req = 10, next = 97243, classes = { "SHAMAN" }, races = { 96 }, giver = { 3344 }, turnin = { 252382 }, o = "juego" }
  t[98574] = { name = { es = "Memorándum santificado" }, o = "juego" }
  t[98575] = { name = { es = "Tablilla corrupta" }, lvl = 1, o = "juego" }
  t[98576] = { name = { es = "El papiro glífico" }, lvl = 1, o = "juego" }
  t[98581] = { name = { es = "Runa arcaica" }, o = "juego" }
  t[98601] = { name = { es = "Una senda complicada" }, o = "juego" }
  t[98731] = { name = { es = "Bendiciones del gran espíritu felino", en = "Blessings of the Great Cat Spirit" }, lvl = 20, req = 20, next = 98397, classes = { "DRUID" }, races = { 4 }, prevAny = { 98396 }, excl = { 98738, 98739 }, giver = { 11957 }, turnin = { 11802 }, o = "juego" }
  t[98738] = { name = { es = "Bendiciones del gran espíritu felino natoviento" }, lvl = 20, o = "juego" }
  t[98739] = { name = { es = "Bendiciones del gran espíritu felino", en = "Blessings of the Great Cat Spirit" }, lvl = 20, req = 20, next = 98362, classes = { "DRUID" }, races = { 6 }, prevAny = { 98342 }, excl = { 98731, 98738 }, giver = { 11957 }, turnin = { 11802 }, o = "juego" }
  t[98815] = { name = { es = "Pellejos de las Tierras Altas", en = "Highland Hides" }, lvl = 28, giver = { 2094 }, req = 24, races = { 1, 3, 4, 7, 95 }, prevAny = { 484 }, turnin = { 2094 }, o = "juego" }
  t[98823] = { name = { es = "Eco terráneo", en = "Earthen Echo" }, lvl = 31, req = 24, races = { 2, 5, 6, 8, 96 }, prevAny = { 95664 }, giver = { 9087 }, turnin = { 259118 }, items = { 271719, 271766, 271767 }, best = 3, weapons = { { id = 271766, classes = 1091, name = { es = "Martillo arrojadizo", en = "Heavehammer" } }, { id = 271767, classes = 1493, name = { es = "Bastón de sanador", en = "Healer's Staff" } } }, o = "juego" }
  t[98824] = { name = { es = "Prisma prehistórico", en = "Prehistoric Prism" }, lvl = 31, req = 24, races = { 1, 3, 4, 7, 95 }, prevAny = { 95810 }, giver = { 1077 }, turnin = { 5387 }, items = { 271716, 271766, 271767 }, best = 3, weapons = { { id = 271766, classes = 1091, name = { es = "Martillo arrojadizo", en = "Heavehammer" } }, { id = 271767, classes = 1493, name = { es = "Bastón de sanador", en = "Healer's Staff" } } }, o = "juego" }
  t[98830] = { name = { es = "La guja partida" }, lvl = 60, o = "juego" }
  t[98887] = { name = { es = "Conflicto en las Islas Lanza Negra" }, lvl = 39, o = "juego" }
  t[98889] = { name = { es = "Conflicto en las Islas Lanza Negra" }, lvl = 49, o = "juego" }
  t[98891] = { name = { es = "Conflicto en las Islas Lanza Negra" }, lvl = 59, o = "juego" }
  t[98893] = { name = { es = "Conflicto en las Islas Lanza Negra" }, lvl = 60, o = "juego" }
  t[98895] = { name = { es = "Enfrentamiento en las Islas Lanza Negra" }, lvl = 39, o = "juego" }
  t[98897] = { name = { es = "Enfrentamiento en las Islas Lanza Negra" }, lvl = 49, o = "juego" }
  t[98899] = { name = { es = "Enfrentamiento en las Islas Lanza Negra" }, lvl = 59, o = "juego" }
  t[98901] = { name = { es = "Enfrentamiento en las Islas Lanza Negra" }, lvl = 60, o = "juego" }
  t[98903] = { name = { es = "¡La batalla por las Islas Lanza Negra!" }, lvl = 39, o = "juego" }
  t[98904] = { name = { es = "¡La batalla por las Islas Lanza Negra!" }, lvl = 49, o = "juego" }
  t[98905] = { name = { es = "¡La batalla por las Islas Lanza Negra!" }, lvl = 60, o = "juego" }
  t[98906] = { name = { es = "¡La batalla por las Islas Lanza Negra!" }, lvl = 39, o = "juego" }
  t[98907] = { name = { es = "¡La batalla por las Islas Lanza Negra!" }, lvl = 49, o = "juego" }
  t[98908] = { name = { es = "¡La batalla por las Islas Lanza Negra!" }, lvl = 60, o = "juego" }
  t[98977] = { name = { es = "Muscorazón el Ancestro" }, lvl = 60, o = "juego" }
  t[98983] = { name = { es = "Hojaescarcha el Ancestro" }, lvl = 60, o = "juego" }
  t[99046] = { name = { es = "La mensajera perdida" }, giver = { 2081 }, o = "juego" }
  t[99053] = { name = { es = "Fuga de Ban'ethil" }, o = "juego" }
  t[99073] = { name = { es = "Aliviar el sufrimiento" }, o = "juego" }
  t[99079] = { name = { es = "Caminante Malah" }, lvl = 9, xp = 80, giver = { 3222 }, o = "juego" }
  t[99108] = { name = { es = "Combate de práctica" }, lvl = 6, xp = 270, giver = { 3063 }, rewards = { 118 }, o = "juego" }
  t[99127] = { name = { es = "Desastre pesquero" }, lvl = 7, xp = 480, giver = { 383 }, turnin = { 383 }, o = "juego" }
  t[99128] = { name = { es = "Amenaza babosa" }, lvl = 7, xp = 625, giver = { 383 }, turnin = { 383 }, o = "juego" }
  t[99129] = { name = { es = "Múrloc por liebre" }, lvl = 7, xp = 65, giver = { 383 }, turnin = { 241 }, o = "juego" }
  t[99130] = { name = { es = "Una oferta tentadora" }, lvl = 7, xp = 625, giver = { 241 }, turnin = { 241 }, o = "juego" }
  t[99131] = { name = { es = "El cebo del éxito" }, lvl = 7, xp = 65, giver = { 241 }, turnin = { 383 }, o = "juego" }
  t[99143] = { name = { es = "Botellas y baratijas" }, lvl = 7, xp = 480, giver = { 1651 }, turnin = { 1651 }, o = "juego" }
  t[99145] = { name = { es = "Un obsequio del Festival de Invierno" }, lvl = 1, o = "juego" }
  t[99156] = { name = { es = "Patrulla de la retaguardia", en = "Rear Guard Patrol" }, lvl = 13, req = 6, next = 92422, races = { 2, 5 }, prevAny = { 356 }, giver = { 1495 }, turnin = { 1495 }, items = { 286742, 286743, 286744 }, o = "juego" }
  t[99160] = { name = { es = "Cólera escarchada" }, giver = { 1253 }, o = "juego" }
  t[99161] = { name = { es = "Cólera escarchada" }, giver = { 1253 }, o = "juego" }
  t[99162] = { name = { es = "Frío traicionero" }, giver = { 1253 }, o = "juego" }
  t[99187] = { name = { es = "El relicario de Tyr", en = "The Reliquary of Tyr" }, lvl = 58, req = 50, classes = { "PALADIN" }, races = { 2, 5, 6, 8, 96 }, giver = { 276110 }, turnin = { 276110 }, o = "juego" }
  t[99191] = { name = { es = "Un donativo de lana" }, lvl = 60, o = "juego" }
  t[99192] = { name = { es = "Un donativo de seda" }, lvl = 60, o = "juego" }
  t[99193] = { name = { es = "Un donativo de paño mágico" }, lvl = 60, o = "juego" }
  t[99194] = { name = { es = "Un donativo de paño rúnico" }, lvl = 60, o = "juego" }
  t[99197] = { name = { es = "Un donativo de seda" }, lvl = 60, o = "juego" }
  t[99198] = { name = { es = "Un donativo de paño mágico" }, lvl = 60, o = "juego" }
  t[99199] = { name = { es = "Un donativo de paño rúnico" }, lvl = 60, o = "juego" }
  t[99201] = { name = { es = "Veloz como el viento" }, lvl = 60, o = "juego" }
  t[99202] = { name = { es = "Veloz como el viento" }, lvl = 60, o = "juego" }
  t[99203] = { name = { es = "Veloz como el viento" }, lvl = 60, o = "juego" }
  t[99204] = { name = { es = "Veloz como el viento" }, lvl = 60, o = "juego" }
  t[99205] = { name = { es = "Veloz como el viento" }, lvl = 60, o = "juego" }
  t[99206] = { name = { es = "Veloz como el viento" }, lvl = 60, o = "juego" }
  t[99207] = { name = { es = "Veloz como el viento" }, lvl = 60, o = "juego" }
  t[99208] = { name = { es = "Veloz como el viento" }, lvl = 60, o = "juego" }
  t[99209] = { name = { es = "Veloz como el viento" }, lvl = 60, o = "juego" }
  t[99211] = { name = { es = "Una montura épica" }, lvl = 60, o = "juego" }
  t[99214] = { name = { es = "Una montura épica" }, lvl = 60, o = "juego" }
  t[99215] = { name = { es = "Una montura épica" }, lvl = 60, o = "juego" }
  t[99217] = { name = { es = "Una montura épica" }, lvl = 60, o = "juego" }
  t[99233] = { name = { es = "Pelea en la Marra" }, lvl = 60, o = "juego" }
  t[99257] = { name = { es = "Un corazón de cristal" }, lvl = 43, o = "juego" }
  t[99258] = { name = { es = "Manamanía" }, lvl = 43, o = "juego" }
  t[99326] = { name = { es = "Tu primer caballo" }, lvl = 40, o = "juego" }
  t[99411] = { name = { es = "¡Kyle ha desaparecido!" }, lvl = 7, xp = 625, giver = { 277182 }, o = "juego" }
  t[99435] = { name = { es = "La gran farsa" }, lvl = 60, o = "juego" }
  t[99670] = { name = { es = "Vuelve con Jereman" }, lvl = 60, o = "juego" }
  t[100282] = { name = { es = "El regreso a El Gran Osario" }, o = "juego" }
end bloque() end
