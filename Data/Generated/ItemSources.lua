-- Generado por tools/generar_datos.py desde wowdata 0.64.1. No editar a mano.
-- Datos de juego de World of Warcraft (c) Blizzard Entertainment.
local ADDON, AR = ...
AR.Data = AR.Data or {}
AR.Data.itemSources = {}
local t = AR.Data.itemSources
do local function bloque()
  t[118] = { name = { es = "Poción de curación menor", en = "Minor Healing Potion" }, drop = { 478, 1211, 475, 285, 40, 1116, 43, 46, 60, 61, 79, 94, 95, 97, 99 }, pct = { [478] = 7.1, [1211] = 5.3, [475] = 4.3, [285] = 3.7, [40] = 3.0 }, seen = { 478, 1211, 475, 285, 40, 1116 }, obj = { 2039, 2844, 2845, 2847, 106318, 106319 }, o = "questie" }
  t[159] = { name = { es = "Agua de manantial refrescante", en = "Refreshing Spring Water" }, drop = { 735, 2953, 6, 1123, 2152, 80, 116, 1121, 38, 476, 94, 103, 1211, 257, 285 }, pct = { [735] = 14.3, [2953] = 14.3, [6] = 13.6, [1123] = 11.1, [2152] = 8.3, [80] = 7.7, [116] = 6.7, [1121] = 6.0, [38] = 5.7, [476] = 5.7, [94] = 5.6, [103] = 5.6, [1211] = 5.3, [257] = 4.8, [285] = 3.7 }, seen = { 735, 2953, 6, 1123, 2152, 80, 116, 1121, 38, 476, 94, 103, 1211, 257, 285 }, vendor = { 151, 152, 227, 258, 274, 295, 465, 491, 734, 791, 829, 955, 982, 1149, 1237 }, o = "questie" }
  t[182] = { name = { es = "Cabeza de Garrick", en = "Garrick's Head" }, drop = { 103 }, pct = { [103] = 100.0 }, seen = { 103 }, o = "questie" }
  t[723] = { name = { es = "Hígado de Dentosangre", en = "Goretusk Liver" }, drop = { 547, 345, 157, 454 }, pct = { [547] = 31.4, [345] = 29.4, [157] = 25.0, [454] = 20.0 }, seen = { 547, 345, 157, 454 }, o = "questie" }
  t[725] = { name = { es = "Garra gnoll", en = "Gnoll Paw" }, drop = { 500, 117, 98, 123, 124, 125, 452, 453, 501, 506, 1065, 1426, 566, 567, 1067 }, pct = { [500] = 66.7, [117] = 25.0, [98] = 80.0, [123] = 80.0, [124] = 80.0, [125] = 80.0, [452] = 80.0, [453] = 80.0, [501] = 80.0, [506] = 80.0, [1065] = 80.0, [1426] = 80.0 }, seen = { 500, 117 }, o = "questie" }
  t[728] = { name = { es = "Receta: estofado de Páramos de Poniente", en = "Recipe: Westfall Stew" }, vendor = { 340 }, o = "questie" }
  t[729] = { name = { es = "Carne fibrosa de buitre", en = "Stringy Vulture Meat" }, drop = { 1109, 199, 4158, 4154, 154, 462, 1809 }, pct = { [1109] = 16.7, [199] = 9.1, [4158] = 49.8, [4154] = 48.7, [154] = 36.0, [462] = 35.8 }, seen = { 1109, 199 }, o = "questie" }
  t[730] = { name = { es = "Ojo de múrloc", en = "Murloc Eye" }, drop = { 2201, 548, 126, 1083, 422, 578, 515, 1418, 127, 517, 2206, 1958, 2207, 2203, 2204 }, pct = { [2201] = 47.6, [548] = 44.4, [126] = 40.0, [1083] = 36.4, [422] = 26.7, [578] = 26.3, [515] = 12.5, [1418] = 50.8, [127] = 50.0, [517] = 50.0, [2206] = 49.9, [1958] = 49.8, [2207] = 49.5, [2203] = 49.2, [2204] = 48.7 }, seen = { 2201, 548, 126, 1083, 422, 578, 515 }, o = "questie" }
  t[731] = { name = { es = "Morro de dentrosangre", en = "Goretusk Snout" }, drop = { 454, 157 }, pct = { [454] = 44.0, [157] = 25.0 }, seen = { 454, 157 }, o = "questie" }
  t[732] = { name = { es = "Okra", en = "Okra" }, drop = { 36, 114, 115, 573, 480, 276061 }, pct = { [36] = 83.3, [114] = 20.3, [115] = 43.2, [573] = 40.6, [480] = 36.8 }, seen = { 36, 114 }, o = "questie" }
  t[737] = { name = { es = "Agua de manantial sagrado", en = "Holy Spring Water" }, obj = { 759 }, o = "questie" }
  t[738] = { name = { es = "Saco de cebada", en = "Sack of Barley" }, obj = { 50936 }, o = "questie" }
  t[739] = { name = { es = "Saco de maíz", en = "Sack of Corn" }, obj = { 50935 }, o = "questie" }
  t[740] = { name = { es = "Saco de centeno", en = "Sack of Rye" }, obj = { 50937 }, o = "questie" }
  t[742] = { name = { es = "Una rama de sicomoro", en = "A Sycamore Branch" }, drop = { 5881 }, pct = { [5881] = 100.0 }, o = "questie" }
  t[743] = { name = { es = "Montón de roble carbonizado", en = "Bundle of Charred Oak" }, obj = { 50982 }, o = "questie" }
  t[750] = { name = { es = "Carne de lobo dura", en = "Tough Wolf Meat" }, drop = { 299, 69, 704, 705, 1979, 1980 }, pct = { [299] = 11.1, [69] = 5.0, [704] = 80.0, [705] = 80.0 }, seen = { 299, 69 }, o = "questie" }
  t[752] = { name = { es = "Arpillera roja", en = "Red Burlap Bandana" }, drop = { 38 }, pct = { [38] = 34.3 }, seen = { 38 }, o = "questie" }
  t[765] = { name = { es = "Hojaplata", en = "Silverleaf" }, drop = { 2022, 2025, 30, 36, 43, 46, 94, 95, 97, 98, 113, 114, 116, 117, 118 }, pct = { [2022] = 5.6 }, seen = { 2022, 2025 }, obj = { 1617, 2039, 2844, 2845, 2847, 3725, 106318, 106319, 626752, 657380 }, vendor = { 1313, 3490, 3548 }, o = "questie" }
  t[769] = { name = { es = "Trozo de carne de jabalí", en = "Chunk of Boar Meat" }, drop = { 119, 1190, 157, 1191, 454, 524, 1127, 547, 1126, 1125, 113, 3099, 1192, 3100, 390 }, pct = { [119] = 76.8, [1190] = 75.3, [157] = 75.0, [1191] = 74.1, [454] = 68.0, [524] = 40.0, [1127] = 40.0, [547] = 37.1, [1126] = 30.0, [1125] = 18.2, [113] = 17.8, [3099] = 98.7, [1192] = 74.3, [3100] = 73.9, [390] = 55.0 }, seen = { 119, 1190, 157, 1191, 454, 524, 1127, 547, 1126, 1125, 113 }, o = "questie" }
  t[772] = { name = { es = "Vela grande", en = "Large Candle" }, drop = { 327, 475, 40, 248464, 476, 248474 }, pct = { [327] = 20.0, [475] = 17.4, [40] = 12.1, [476] = 66.0 }, seen = { 327, 475, 40, 248464 }, o = "questie" }
  t[773] = { name = { es = "Polvo de oro", en = "Gold Dust" }, drop = { 327, 475, 40, 476, 248464, 248474 }, pct = { [327] = 50.0, [475] = 34.8, [40] = 3.0, [476] = 50.0 }, seen = { 327, 475, 40 }, o = "questie" }
  t[774] = { name = { es = "Malaquita", en = "Malachite" }, drop = { 1922, 524, 114, 30, 36, 40, 43, 46, 60, 94, 95, 97, 113, 116, 117 }, pct = { [1922] = 7.1, [524] = 4.5, [114] = 1.7 }, seen = { 1922, 524, 114 }, obj = { 1731, 2039, 2055, 2844, 2845, 2847, 3763, 103713, 106318, 106319, 181248 }, o = "questie" }
  t[780] = { name = { es = "Aletas de múrloc rotas", en = "Torn Murloc Fin" }, drop = { 46, 732, 248278, 276180 }, pct = { [46] = 50.0, [732] = 50.0 }, o = "questie" }
  t[782] = { name = { es = "Banda gnoll pintada", en = "Painted Gnoll Armband" }, drop = { 478, 97 }, pct = { [478] = 25.0, [97] = 11.1 }, seen = { 478, 97 }, o = "questie" }
  t[783] = { name = { es = "Pellejo ligero", en = "Light Hide" }, drop = { 2164, 157, 441, 454, 547, 565, 1186, 3239, 1017, 1892, 3236, 3241, 3257, 3653, 4013 }, pct = { [2164] = 11.1, [157] = 8.3, [441] = 5.6, [454] = 4.0, [547] = 2.9, [565] = 2.4 }, seen = { 2164, 157, 441, 454, 547, 565, 1186, 3239 }, obj = { 2844, 2847, 2849, 2850, 3714, 3715, 75293, 75295, 75298, 106319, 111095, 153462 }, o = "questie" }
  t[785] = { name = { es = "Marregal", en = "Mageroyal" }, drop = { 2022, 501, 764, 765, 766, 1030, 1031, 1032, 1033, 1039, 1040, 1041, 1081, 1812, 1813 }, pct = { [2022] = 11.1 }, seen = { 2022 }, obj = { 1620, 2844, 2847, 2849, 2850, 3714, 3715, 3727, 75293, 75295, 75298, 106319, 111095, 153462 }, vendor = { 844, 1313, 3490, 3548, 4878, 8305, 14846 }, o = "questie" }
  t[814] = { name = { es = "Botella de aceite", en = "Flask of Oil" }, drop = { 36, 114, 115, 480, 1030, 1032, 1031, 3993, 3992, 1033, 3286, 573, 1731, 14433, 5836 }, pct = { [36] = 33.3, [114] = 27.1, [115] = 48.1, [480] = 45.2, [1030] = 44.0, [1032] = 40.4, [1031] = 38.8, [3993] = 38.8, [3992] = 38.1, [1033] = 37.4, [3286] = 36.4, [573] = 35.9, [1731] = 29.2, [14433] = 28.3, [5836] = 21.9 }, seen = { 36, 114 }, o = "questie" }
  t[818] = { name = { es = "Ojo de tigre", en = "Tigerseye" }, drop = { 95, 40, 12138, 30, 36, 43, 46, 60, 94, 97, 98, 113, 114, 115, 116 }, pct = { [95] = 4.0, [40] = 1.4 }, seen = { 95, 40, 12138 }, obj = { 1731, 2039, 2055, 2845, 2847, 2849, 2850, 3642, 3714, 3715, 3763, 75293, 103713, 106318, 106319 }, o = "questie" }
  t[829] = { name = { es = "Pañuelo de cuero rojo", en = "Red Leather Bandana" }, drop = { 95, 504, 121, 122, 449, 450, 481, 502, 589, 590, 6180 }, pct = { [95] = 36.0, [504] = 30.4, [121] = 80.0, [122] = 80.0, [449] = 80.0, [450] = 80.0, [481] = 80.0, [502] = 80.0, [589] = 80.0, [590] = 80.0, [6180] = 80.0 }, seen = { 95, 504 }, o = "questie" }
  t[841] = { name = { es = "Reloj de bolsillo de Cejade", en = "Furlbrow's Pocket Watch" }, obj = { 290 }, o = "questie" }
  t[884] = { name = { es = "Costilla de necrófago", en = "Ghoul Rib" }, drop = { 3, 210, 570, 604, 948 }, pct = { [3] = 80.0, [210] = 80.0, [570] = 80.0, [604] = 80.0, [948] = 80.0 }, o = "questie" }
  t[910] = { name = { es = "Una carta sin entregar", en = "An Undelivered Letter" }, obj = { 1560 }, o = "questie" }
  t[915] = { name = { es = "Pañuelo de seda rojo", en = "Red Silk Bandana" }, drop = { 594, 598, 619, 634, 636, 657, 824, 1725, 1726, 1727, 1729, 1732, 4416, 4417, 4418 }, pct = { [594] = 80.0, [598] = 80.0, [619] = 80.0, [634] = 80.0, [636] = 80.0, [657] = 80.0, [824] = 80.0, [1725] = 80.0, [1726] = 80.0, [1727] = 80.0, [1729] = 80.0, [1732] = 80.0, [4416] = 80.0, [4417] = 80.0, [4418] = 80.0 }, o = "questie" }
  t[921] = { name = { es = "Una página de diario borrada", en = "A Faded Journal Page" }, obj = { 1562 }, o = "questie" }
  t[929] = { name = { es = "Poción de curación", en = "Healing Potion" }, drop = { 433, 15747, 4535, 11683, 14281, 15814, 15807, 15806, 15748, 898, 3783, 3789, 533, 3784, 1039 }, pct = { [433] = 11.1, [15747] = 109.5, [4535] = 100.0, [11683] = 100.0, [14281] = 50.0, [15814] = 49.1, [15807] = 37.2, [15806] = 30.1, [15748] = 21.8, [898] = 12.2, [3783] = 6.5, [3789] = 5.9, [533] = 5.7, [3784] = 5.7, [1039] = 5.6 }, seen = { 433 }, obj = { 4096, 4095, 3660, 2847, 2849, 2850, 2852, 2855, 3702, 3703, 3714, 3715, 74447, 74448, 75295 }, vendor = { 1307, 1453, 1457, 2481, 2805, 3134, 3534, 3956, 4083, 4878, 8305, 13476 }, o = "questie" }
  t[981] = { name = { es = "Collar de Bernice", en = "Bernice's Necklace" }, drop = { 327 }, pct = { [327] = 100.0 }, seen = { 327 }, o = "questie" }
  t[1006] = { name = { es = "Collar de latón", en = "Brass Collar" }, drop = { 330 }, pct = { [330] = 100.0 }, seen = { 330 }, o = "questie" }
  t[1013] = { name = { es = "Remache de hierro", en = "Iron Rivet" }, drop = { 430, 426, 446, 580 }, pct = { [430] = 17.6, [426] = 11.1, [446] = 65.0, [580] = 65.0 }, seen = { 430, 426 }, o = "questie" }
  t[1015] = { name = { es = "Costillar de lobo magro", en = "Lean Wolf Flank" }, drop = { 628, 565, 923, 213, 3825, 1258, 3824, 3823, 3863, 10644, 521, 3861, 3862, 4274 }, pct = { [628] = 33.3, [565] = 26.2, [923] = 22.2, [213] = 20.0, [3825] = 44.1, [1258] = 41.0, [3824] = 38.2, [3823] = 36.5, [3863] = 32.8, [10644] = 30.8, [521] = 29.4, [3861] = 28.5, [3862] = 27.5, [4274] = 19.1 }, seen = { 628, 565, 923, 213 }, o = "questie" }
  t[1019] = { name = { es = "Pañuelo de lino rojo", en = "Red Linen Bandana" }, drop = { 474, 116, 473, 583, 880, 881, 6846, 6866, 6927 }, pct = { [474] = 46.2, [116] = 8.9, [473] = 66.0, [583] = 66.0, [880] = 66.0, [881] = 66.0, [6846] = 66.0, [6866] = 66.0, [6927] = 66.0 }, seen = { 474, 116 }, o = "questie" }
  t[1075] = { name = { es = "Colgante Pellejo Negro", en = "Shadowhide Pendant" }, drop = { 429, 434, 568, 433, 432, 431, 579, 703, 947 }, pct = { [429] = 80.0, [434] = 80.0, [568] = 80.0, [433] = 44.4, [432] = 33.3, [431] = 80.0, [579] = 80.0, [703] = 80.0, [947] = 80.0 }, seen = { 429, 434, 568, 433, 432 }, o = "questie" }
  t[1080] = { name = { es = "Carne de cóndor dura", en = "Tough Condor Meat" }, drop = { 428 }, pct = { [428] = 60.0 }, seen = { 428 }, o = "questie" }
  t[1081] = { name = { es = "Carne de araña crujiente", en = "Crisp Spider Meat" }, drop = { 442, 505, 930, 539, 2349, 1195, 271898, 2565, 2563, 2348, 3821, 574, 4264, 949, 3820 }, pct = { [442] = 55.6, [505] = 46.2, [930] = 43.5, [539] = 40.0, [2349] = 40.0, [1195] = 26.0, [2565] = 51.6, [2563] = 48.2, [2348] = 43.3, [3821] = 43.0, [574] = 42.3, [4264] = 41.4, [949] = 40.8, [3820] = 39.1 }, seen = { 442, 505, 930, 539, 2349, 1195, 271898 }, o = "questie" }
  t[1129] = { name = { es = "Colmillo de necrófago", en = "Ghoul Fang" }, drop = { 210, 1270, 3, 570, 604, 948 }, pct = { [210] = 80.0, [1270] = 80.0, [3] = 80.0, [570] = 80.0, [604] = 80.0, [948] = 80.0 }, seen = { 210, 1270 }, o = "questie" }
  t[1130] = { name = { es = "Vial de veneno de araña", en = "Vial of Spider Venom" }, drop = { 930, 217, 539, 569, 574, 949 }, pct = { [930] = 21.7, [217] = 80.0, [539] = 80.0, [569] = 80.0, [574] = 80.0, [949] = 80.0 }, seen = { 930 }, o = "questie" }
  t[1179] = { name = { es = "Leche fría como el hielo", en = "Ice Cold Milk" }, drop = { 2177, 515, 2167, 2176, 1164, 1163, 712, 423, 426, 578, 590, 2201, 589, 550, 1770 }, pct = { [2177] = 14.3, [515] = 12.5, [2167] = 12.5, [2176] = 12.5, [1164] = 10.0, [1163] = 8.7, [712] = 7.1, [423] = 6.7, [426] = 5.6, [578] = 5.3, [590] = 5.0, [2201] = 4.1, [589] = 2.9, [1770] = 9.5 }, seen = { 2177, 515, 2167, 2176, 1164, 1163, 712, 423, 426, 578, 590, 2201, 589, 550 }, obj = { 2847, 2849, 2850, 3660, 3661, 3689, 3705, 3714, 3715, 75293, 106319, 111095 }, vendor = { 227, 258, 274, 295, 465, 491, 734, 791, 955, 982, 1237, 1247, 1285, 1328, 1448 }, o = "questie" }
  t[1205] = { name = { es = "Zumo de melón", en = "Melon Juice" }, drop = { 48, 1270, 3, 202, 203, 205, 206, 210, 212, 213, 215, 217, 218, 232, 288 }, pct = { [48] = 12.5 }, seen = { 48, 1270 }, obj = { 2847, 2849, 2850, 2852, 2855, 3659, 3660, 3661, 3689, 3702, 3703, 3704, 3714, 3715, 4095 }, vendor = { 227, 258, 274, 295, 465, 734, 791, 955, 982, 1149, 1237, 1247, 1285, 1328, 1448 }, o = "questie" }
  t[1206] = { name = { es = "Ágata musgosa", en = "Moss Agate" }, drop = { 335 }, pct = { [335] = 1.9 }, seen = { 335 }, obj = { 1732, 1733, 2054, 2847, 2849, 2850, 2852, 2855, 3642, 3714, 3715, 3764, 4095, 4096, 73940 }, o = "questie" }
  t[1210] = { name = { es = "Gema de las Sombras", en = "Shadowgem" }, drop = { 430, 213, 3, 30, 36, 48, 95, 98, 114, 115, 116, 117, 118, 121, 122 }, pct = { [430] = 5.9, [213] = 2.5 }, seen = { 430, 213 }, obj = { 1731, 1732, 1733, 2039, 2054, 2055, 2847, 2849, 2850, 2852, 2855, 3642, 3714, 3715, 3763 }, o = "questie" }
  t[1221] = { name = { es = "Escama de vientre de cría", en = "Underbelly Whelp Scale" }, drop = { 441, 14272 }, pct = { [441] = 16.7, [14272] = 80.0 }, seen = { 441 }, o = "questie" }
  t[1251] = { name = { es = "Venda de lino", en = "Linen Bandage" }, o = "questie" }
  t[1256] = { name = { es = "Hoja de kelp de cristal", en = "Crystal Kelp Frond" }, drop = { 735, 285 }, pct = { [735] = 15.8, [285] = 14.8 }, seen = { 735, 285 }, o = "questie" }
  t[1260] = { name = { es = "Cabeza de Tharil'zun", en = "Tharil'zun's Head" }, drop = { 486 }, pct = { [486] = 100.0 }, seen = { 486 }, o = "questie" }
  t[1261] = { name = { es = "Orbe de medianoche", en = "Midnight Orb" }, drop = { 436 }, pct = { [436] = 50.0 }, seen = { 436 }, o = "questie" }
  t[1262] = { name = { es = "Barril de Cebatruenos", en = "Keg of Thunderbrew" }, vendor = { 239 }, o = "questie" }
  t[1274] = { name = { es = "Lúpulos", en = "Hops" }, drop = { 114, 480, 36, 573, 115, 276061 }, pct = { [114] = 39.0, [480] = 36.8, [36] = 16.7, [573] = 43.7, [115] = 43.1 }, seen = { 114, 480, 36 }, o = "questie" }
  t[1288] = { name = { es = "Glándula de veneno grande", en = "Large Venom Sac" }, drop = { 930, 569, 574, 616, 949, 1111, 1112, 2348, 2349, 2350, 3819, 3820, 3821, 4040, 4139 }, pct = { [930] = 4.3 }, seen = { 930 }, o = "questie" }
  t[1309] = { name = { es = "Caja de herramientas de Oslow", en = "Oslow's Toolbox" }, obj = { 32 }, o = "questie" }
  t[1349] = { name = { es = "Cajón de Abercrombie", en = "Abercrombie's Crate" }, obj = { 119, 167 }, o = "questie" }
  t[1381] = { name = { es = "Un mensaje misterioso", en = "A Mysterious Message" }, drop = { 550 }, pct = { [550] = 100.0 }, seen = { 550 }, o = "questie" }
  t[1467] = { name = { es = "Pez luna moteado", en = "Spotted Sunfish" }, drop = { 14270, 578, 422, 544, 545, 548, 1083 }, pct = { [14270] = 45.0, [578] = 42.1, [422] = 6.7, [544] = 45.0, [545] = 45.0, [548] = 45.0, [1083] = 45.0 }, seen = { 14270, 578, 422 }, o = "questie" }
  t[1468] = { name = { es = "Aleta de múrloc", en = "Murloc Fin" }, drop = { 422, 578, 1083, 548, 1418, 1027, 1029, 1028, 1025, 1026, 3737, 3739, 544, 1024, 3740 }, pct = { [422] = 53.3, [578] = 31.6, [1083] = 27.3, [548] = 11.1, [1418] = 44.7, [1027] = 43.0, [1029] = 42.9, [1028] = 42.6, [1025] = 41.0, [1026] = 40.4, [3737] = 40.3, [3739] = 40.3, [544] = 40.1, [1024] = 40.0, [3740] = 38.7 }, seen = { 422, 578, 1083, 548 }, o = "questie" }
  t[1475] = { name = { es = "Glándula de veneno pequeña", en = "Small Venom Sac" }, drop = { 505, 217, 442, 539, 1184, 1185, 1195, 1555, 1780, 1781, 3226, 4005, 4006, 4007, 4263 }, pct = { [505] = 7.7 }, seen = { 505 }, o = "questie" }
  t[1519] = { name = { es = "Oreja Sangrapellejo", en = "Bloodscalp Ear" }, drop = { 587, 588, 595, 597, 660, 671, 694, 697, 699, 701, 702 }, pct = { [587] = 80.0, [588] = 80.0, [595] = 80.0, [597] = 80.0, [660] = 80.0, [671] = 80.0, [694] = 80.0, [697] = 80.0, [699] = 80.0, [701] = 80.0, [702] = 80.0 }, o = "questie" }
  t[1524] = { name = { es = "Colmillo Machacacráneos", en = "Skullsplitter Tusk" }, drop = { 667, 669, 670, 672, 696, 780, 781, 782, 783, 784, 1059, 1061, 1062 }, pct = { [667] = 21.0, [669] = 21.0, [670] = 21.0, [672] = 21.0, [696] = 21.0, [780] = 21.0, [781] = 21.0, [782] = 21.0, [783] = 21.0, [784] = 21.0, [1059] = 21.0, [1061] = 12.1, [1062] = 11.7 }, o = "questie" }
  t[1528] = { name = { es = "Un puñado de copos", en = "Handful of Oats" }, obj = { 2724, 74731 }, o = "questie" }
  t[1529] = { name = { es = "Jade", en = "Jade" }, obj = { 1732, 1734, 1735, 2054, 2714, 2852, 2855, 2857, 3703, 3764, 4095, 4096, 4149, 73939, 73941 }, o = "questie" }
  t[1532] = { name = { es = "Cabeza reducida", en = "Shrunken Head" }, drop = { 671 }, pct = { [671] = 80.0 }, o = "questie" }
  t[1598] = { name = { es = "Flor podrida", en = "Rot Blossom" }, drop = { 202, 531, 2454 }, pct = { [202] = 11.8, [531] = 80.0 }, seen = { 202 }, o = "questie" }
  t[1645] = { name = { es = "Zumo de baya lunar", en = "Moonberry Juice" }, drop = { 232, 359, 379, 422, 669, 670, 672, 674, 675, 676, 678, 679, 680, 687, 709 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 128308, 128403, 141596, 142191, 153123, 153451, 153453, 153462 }, vendor = { 258, 274, 295, 465, 734, 955, 982, 1149, 1237, 1247, 1285, 1328, 1464, 1697, 2084 }, o = "questie" }
  t[1705] = { name = { es = "Piedra lunar inferior", en = "Lesser Moonstone" }, drop = { 3, 48, 92, 115, 202, 203, 205, 206, 210, 212, 213, 215, 218, 232, 300 }, obj = { 1732, 1733, 1734, 1735, 2054, 2714, 2849, 2850, 2852, 2855, 2857, 3702, 3703, 3714, 3715 }, o = "questie" }
  t[1708] = { name = { es = "Néctar dulce", en = "Sweet Nectar" }, vendor = { 258, 274, 295, 465, 734, 955, 982, 1149, 1237, 1247, 1285, 1328, 1464, 1697, 2084 }, o = "questie" }
  t[1875] = { name = { es = "Tarjeta de Ortigacardo", en = "Thistlenettle's Badge" }, drop = { 626 }, pct = { [626] = 100.0 }, o = "questie" }
  t[1894] = { name = { es = "Tarjeta de sindicato de minero", en = "Miners' Union Card" }, drop = { 623, 624, 625 }, pct = { [623] = 100.0, [624] = 100.0, [625] = 100.0 }, o = "questie" }
  t[1931] = { name = { es = "Garra de gnoll enorme", en = "Huge Gnoll Claw" }, drop = { 448 }, pct = { [448] = 100.0 }, seen = { 448 }, o = "questie" }
  t[1939] = { name = { es = "Nata de ron dulce", en = "Skin of Sweet Rum" }, vendor = { 465 }, o = "questie" }
  t[1941] = { name = { es = "Tonel de vino dulce", en = "Cask of Merlot" }, vendor = { 277 }, o = "questie" }
  t[1942] = { name = { es = "Botella de licor de luna", en = "Bottle of Moonshine" }, vendor = { 274 }, o = "questie" }
  t[1946] = { name = { es = "Prismáticos de Mary", en = "Mary's Looking Glass" }, drop = { 511 }, pct = { [511] = 100.0 }, seen = { 511 }, o = "questie" }
  t[1968] = { name = { es = "Monóculo de ogro", en = "Ogre's Monocle" }, drop = { 300 }, pct = { [300] = 100.0 }, o = "questie" }
  t[2004] = { name = { es = "Diario de Grelin Barbablanca", en = "Grelin Whitebeard's Journal" }, drop = { 808 }, pct = { [808] = 100.0 }, o = "questie" }
  t[2005] = { name = { es = "La primera leyenda trol", en = "The First Troll Legend" }, obj = { 57 }, o = "questie" }
  t[2006] = { name = { es = "La segunda leyenda trol", en = "The Second Troll Legend" }, obj = { 58, 179426 }, o = "questie" }
  t[2007] = { name = { es = "La tercera leyenda trol", en = "The Third Troll Legend" }, obj = { 52 }, o = "questie" }
  t[2008] = { name = { es = "La cuarta leyenda trol", en = "The Fourth Troll Legend" }, obj = { 54 }, o = "questie" }
  t[2239] = { name = { es = "El anillo del coleccionista", en = "The Collector's Ring" }, drop = { 473 }, pct = { [473] = 100.0 }, seen = { 473 }, o = "questie" }
  t[2251] = { name = { es = "Pata de araña babosa", en = "Gooey Spider Leg" }, drop = { 217, 930, 539, 2349, 569, 2565, 2563, 3821, 2348, 3820, 949, 574, 2350, 14279, 3819 }, pct = { [217] = 83.3, [930] = 52.2, [539] = 40.0, [2349] = 35.6, [569] = 32.1, [2565] = 46.2, [2563] = 42.7, [3821] = 38.3, [2348] = 36.6, [3820] = 36.5, [949] = 34.6, [574] = 34.6, [2350] = 32.8, [14279] = 31.7, [3819] = 31.7 }, seen = { 217, 930, 539, 2349, 569 }, o = "questie" }
  t[2289] = { name = { es = "Pergamino de Fuerza II", en = "Scroll of Strength II" }, drop = { 2560 }, obj = { 2714 }, vendor = { 12246, 14847 }, o = "questie" }
  t[2296] = { name = { es = "Morro de gran Dentosangre", en = "Great Goretusk Snout" }, drop = { 547, 345, 258617 }, pct = { [547] = 14.3, [345] = 32.4 }, seen = { 547 }, o = "questie" }
  t[2312] = { name = { es = "Guantes de cuero refinado", en = "Fine Leather Gloves" }, o = "questie" }
  t[2313] = { name = { es = "Refuerzo para armadura medio", en = "Medium Armor Kit" }, drop = { 6908 }, o = "questie" }
  t[2318] = { name = { es = "Cuero ligero", en = "Light Leather" }, drop = { 2163, 565, 2070, 213, 1922, 547, 2185, 157, 525, 454, 118, 923, 2164, 834, 3244 }, pct = { [2163] = 100.0, [565] = 90.5, [2070] = 80.0, [213] = 72.5, [1922] = 71.4, [547] = 68.6, [2185] = 60.0, [157] = 58.3, [525] = 56.5, [454] = 56.0, [118] = 55.6, [923] = 55.6, [2164] = 55.6, [834] = 50.0, [3244] = 50.0 }, seen = { 2163, 565, 2070, 213, 1922, 547, 2185, 157, 525, 454, 118, 923, 2164, 834, 3244 }, o = "questie" }
  t[2319] = { name = { es = "Cuero medio", en = "Medium Leather" }, drop = { 533, 628, 898, 205, 923, 547, 213, 565, 277645, 2351, 3238, 3239, 3245, 3809, 4067 }, pct = { [533] = 85.7, [628] = 83.3, [898] = 80.0, [205] = 66.7, [923] = 44.4, [547] = 25.7, [213] = 22.5, [565] = 7.1 }, seen = { 533, 628, 898, 205, 923, 547, 213, 565, 277645 }, vendor = { 14846 }, o = "questie" }
  t[2320] = { name = { es = "Hilo burdo", en = "Coarse Thread" }, vendor = { 66, 777, 843, 960, 989, 1148, 1250, 1286, 1347, 1454, 1456, 1465, 1474, 1672, 1692 }, o = "questie" }
  t[2321] = { name = { es = "Hilo refinado", en = "Fine Thread" }, vendor = { 777, 843, 960, 989, 1148, 1286, 1347, 1454, 1456, 1465, 1474, 1672, 2225, 2381, 2393 }, o = "questie" }
  t[2324] = { name = { es = "Lejía", en = "Bleach" }, vendor = { 66, 777, 843, 960, 989, 1250, 1347, 1454, 1456, 1465, 1474, 1672, 1692, 2118, 2225 }, o = "questie" }
  t[2325] = { name = { es = "Tinte negro", en = "Black Dye" }, vendor = { 989, 1148, 1286, 1347, 1454, 1474, 1672, 2225, 2394, 2668, 2669, 2670, 2672, 2697, 2698 }, o = "questie" }
  t[2378] = { name = { es = "Dedo esquelético", en = "Skeleton Finger" }, drop = { 202, 48, 203, 531, 785, 787, 1110, 200, 201, 2454 }, pct = { [202] = 14.7, [48] = 80.0, [203] = 80.0, [531] = 80.0, [785] = 80.0, [787] = 80.0, [1110] = 80.0 }, seen = { 202 }, o = "questie" }
  t[2382] = { name = { es = "El corazón del embalsamador", en = "The Embalmer's Heart" }, drop = { 314 }, pct = { [314] = 100.0 }, o = "questie" }
  t[2406] = { name = { es = "Patrón: botas de cuero refinado", en = "Pattern: Fine Leather Boots" }, obj = { 2039, 2847, 2849, 2850, 3642, 3714, 3715, 75293, 106319, 111095, 152608, 152618 }, o = "questie" }
  t[2407] = { name = { es = "Patrón: chaleco de cuero blanco", en = "Pattern: White Leather Jerkin" }, obj = { 2039, 2847, 2849, 2850, 3642, 3714, 3715, 75293, 106319, 111095, 152608, 152618 }, o = "questie" }
  t[2408] = { name = { es = "Patrón: guantes de cuero refinado", en = "Pattern: Fine Leather Gloves" }, obj = { 2039, 2847, 2849, 2850, 3642, 3714, 3715, 75293, 106319, 111095, 152608, 152618 }, o = "questie" }
  t[2409] = { name = { es = "Patrón: túnica de cuero oscuro", en = "Pattern: Dark Leather Tunic" }, drop = { 3, 36, 48, 95, 98, 114, 115, 117, 121, 122, 124, 127, 154, 157, 171 }, obj = { 2847, 2849, 2850, 2852, 2855, 3642, 3714, 3715, 4095, 4096, 74447, 74448, 75293, 75295, 75296 }, o = "questie" }
  t[2447] = { name = { es = "Flor de paz", en = "Peacebloom" }, drop = { 275703, 275708, 276099 }, obj = { 1618, 3724, 626752, 657382 }, vendor = { 1313, 3490, 3548 }, o = "questie" }
  t[2449] = { name = { es = "Raíz de tierra", en = "Earthroot" }, drop = { 275703, 276099 }, obj = { 1619, 3726 }, vendor = { 844, 1313, 3490, 4083, 8305, 14846 }, o = "questie" }
  t[2450] = { name = { es = "Brezospina", en = "Briarthorn" }, drop = { 36, 48, 95, 98, 114, 115, 121, 122, 123, 124, 127, 154, 157, 199, 202 }, obj = { 1621, 2847, 2849, 2850, 3714, 3715, 3729, 74447, 74448, 75293, 75295, 75298, 106319, 111095, 153462 }, o = "questie" }
  t[2452] = { name = { es = "Cardoveloz", en = "Swiftthistle" }, drop = { 36, 48, 95, 98, 114, 117, 121, 122, 123, 124, 126, 127, 154, 157, 171 }, obj = { 1620, 1621, 2714, 2847, 2849, 2850, 3714, 3715, 74447, 74448, 75293, 75295, 75298, 106319, 111095 }, o = "questie" }
  t[2453] = { name = { es = "Hierba cardenal", en = "Bruiseweed" }, drop = { 3, 36, 48, 95, 98, 114, 117, 121, 122, 154, 157, 199, 202, 203, 205 }, obj = { 1622, 2847, 2849, 2850, 2852, 2855, 3660, 3702, 3703, 3714, 3715, 3730, 4095, 4096, 74447 }, vendor = { 844, 1313, 3490, 4083, 8305, 14846 }, o = "questie" }
  t[2454] = { name = { es = "Elixir de fuerza menor", en = "Elixir of Minor Strength" }, o = "questie" }
  t[2455] = { name = { es = "Poción de maná menor", en = "Minor Mana Potion" }, drop = { 1197, 426, 122, 440, 504, 2283, 15810, 15812, 15813, 15807, 6909, 3672, 15814, 15806, 11914 }, pct = { [1197] = 7.7, [426] = 5.6, [122] = 5.3, [440] = 4.3, [504] = 4.3, [2283] = 50.0, [15810] = 50.0, [15812] = 48.1, [15813] = 42.9, [15807] = 27.6, [6909] = 20.0, [3672] = 16.7, [15814] = 9.4, [15806] = 8.5, [11914] = 7.1 }, seen = { 1197, 426, 122, 440, 504 }, obj = { 2847, 2849, 2850, 3660, 3714, 3715, 74447, 74448, 75293, 75295, 75298, 106319, 111095, 153462 }, vendor = { 958 }, o = "questie" }
  t[2456] = { name = { es = "Poción de Rejuvenecimiento menor", en = "Minor Rejuvenation Potion" }, o = "questie" }
  t[2457] = { name = { es = "Elixir de agilidad menor", en = "Elixir of Minor Agility" }, o = "questie" }
  t[2458] = { name = { es = "Elixir de entereza menor", en = "Elixir of Minor Fortitude" }, o = "questie" }
  t[2459] = { name = { es = "Poción de velocidad", en = "Swiftness Potion" }, drop = { 6907 }, o = "questie" }
  t[2466] = { name = { es = "Fetiche Machacacráneos", en = "Skullsplitter Fetish" }, drop = { 670, 780 }, pct = { [670] = 80.0, [780] = 80.0 }, o = "questie" }
  t[2476] = { name = { es = "Anca de basilisco fría", en = "Chilled Basilisk Haunch" }, drop = { 690 }, pct = { [690] = 100.0 }, o = "questie" }
  t[2536] = { name = { es = "Diente de piedra trogg", en = "Trogg Stone Tooth" }, drop = { 1162, 1161, 1166, 1163, 1164, 1165, 1167, 1197, 1393 }, pct = { [1162] = 31.2, [1161] = 8.3, [1166] = 7.1, [1163] = 50.0, [1164] = 50.0, [1165] = 50.0, [1167] = 50.0, [1197] = 50.0, [1393] = 50.0 }, seen = { 1162, 1161, 1166 }, o = "questie" }
  t[2553] = { name = { es = "Receta: elixir de agilidad menor", en = "Recipe: Elixir of Minor Agility" }, obj = { 2847, 2849, 2850, 3642, 3714, 3715, 75293, 106319, 111095, 152608, 152618 }, o = "questie" }
  t[2555] = { name = { es = "Receta: poción de velocidad", en = "Recipe: Swiftness Potion" }, obj = { 2847, 2849, 2850, 3714, 3715, 75293, 106319, 111095 }, o = "questie" }
  t[2561] = { name = { es = "Cabeza de Chok'sul", en = "Chok'sul's Head" }, drop = { 1210 }, pct = { [1210] = 100.0 }, o = "questie" }
  t[2589] = { name = { es = "Paño de lino", en = "Linen Cloth" }, drop = { 2324, 1163, 1166, 2167, 481, 2004, 1177, 94, 2003, 2009, 2007, 2006, 1122, 500, 95 }, pct = { [2324] = 83.3, [1163] = 66.1, [1166] = 66.1, [2167] = 62.5, [481] = 57.8, [2004] = 56.9, [1177] = 55.8, [94] = 54.2, [2003] = 54.0, [2009] = 53.2, [2007] = 52.8, [2006] = 51.6, [1122] = 50.6, [500] = 50.0, [95] = 44.0 }, seen = { 2324, 1163, 1166, 2167, 481, 2004, 1177, 94, 2003, 2009, 2007, 2006, 1122, 500, 95 }, obj = { 2039, 2844, 2845, 2847, 3714, 106318, 106319, 153462, 403041, 626752 }, o = "questie" }
  t[2592] = { name = { es = "Paño de lana", en = "Wool Cloth" }, drop = { 214519, 434, 4462, 432, 433, 440, 203, 430, 423, 436, 449, 202, 712, 48, 485 }, pct = { [214519] = 40.0, [434] = 38.5, [4462] = 36.2, [432] = 33.3, [433] = 33.3, [440] = 30.4, [203] = 28.6, [430] = 23.5, [423] = 20.0, [436] = 16.7, [449] = 16.7, [202] = 14.7, [712] = 14.3, [48] = 12.5, [485] = 11.8 }, seen = { 214519, 434, 4462, 432, 433, 440, 203, 430, 423, 436, 449, 202, 712, 48, 485 }, obj = { 2714, 2847, 2849, 2850, 3660, 3714, 3715, 19021, 74447, 74448, 75293, 75295, 75298, 106319, 111095 }, o = "questie" }
  t[2594] = { name = { es = "Cántaro de hidromiel enana", en = "Flagon of Dwarven Honeymead" }, vendor = { 258, 277, 465, 955, 1301, 1305, 1311, 1328, 1464, 1697, 2832, 5111, 5112, 5140, 5570 }, o = "questie" }
  t[2596] = { name = { es = "Nata de cerveza enana", en = "Skin of Dwarven Stout" }, drop = { 5848 }, vendor = { 258, 277, 465, 955, 1301, 1305, 1311, 1328, 1697, 2832, 5111, 5112, 5140, 5570, 5611 }, o = "questie" }
  t[2598] = { name = { es = "Patrón: toga de lino rojo", en = "Pattern: Red Linen Robe" }, drop = { 476 }, pct = { [476] = 5.6 }, seen = { 476 }, obj = { 2844, 2847, 2849, 2850, 3714, 3715, 106319, 111095 }, o = "questie" }
  t[2601] = { name = { es = "Patrón: toga de lana gris", en = "Pattern: Gray Woolen Robe" }, drop = { 3, 48, 115, 121, 122, 127, 154, 171, 202, 203, 205, 206, 212, 213, 215 }, obj = { 2847, 2849, 2850, 2852, 2855, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297, 75298 }, o = "questie" }
  t[2604] = { name = { es = "Tinte rojo", en = "Red Dye" }, vendor = { 66, 843, 989, 1148, 1250, 1286, 1347, 1454, 1465, 1474, 1672, 1692, 2118, 2225, 2394 }, o = "questie" }
  t[2605] = { name = { es = "Tinte verde", en = "Green Dye" }, vendor = { 843, 1347, 1454, 1465, 1474, 1672, 2225, 2394, 2668, 2669, 2670, 2672, 2697, 2698, 2699 }, o = "questie" }
  t[2606] = { name = { es = "Veneno de rondador", en = "Lurker Venom" }, drop = { 1184, 1185, 1195, 14266 }, pct = { [1184] = 10.0, [1185] = 10.0, [1195] = 10.0, [14266] = 10.0 }, o = "questie" }
  t[2607] = { name = { es = "Cristal Mo'grosh", en = "Mo'grosh Crystal" }, drop = { 1178, 1179, 1180, 1181, 1183, 14267 }, pct = { [1178] = 5.0, [1179] = 5.0, [1180] = 5.0, [1181] = 5.0, [1183] = 5.0, [14267] = 5.0 }, o = "questie" }
  t[2611] = { name = { es = "Sílex rudimentario", en = "Crude Flint" }, drop = { 1009, 1010, 1011, 1012, 1013, 1014, 14425, 218235 }, pct = { [1009] = 80.0, [1010] = 80.0, [1011] = 80.0, [1012] = 80.0, [1013] = 80.0, [1014] = 80.0, [14425] = 80.0 }, o = "questie" }
  t[2629] = { name = { es = "Llave de caja fuerte de intrépido", en = "Intrepid Strongbox Key" }, drop = { 1160 }, pct = { [1160] = 100.0 }, o = "questie" }
  t[2633] = { name = { es = "Remedio de la selva", en = "Jungle Remedy" }, drop = { 942, 941, 940 }, pct = { [942] = 51.5, [941] = 51.1, [940] = 46.3 }, o = "questie" }
  t[2634] = { name = { es = "Extracto de helecho venenoso", en = "Venom Fern Extract" }, obj = { 263, 264 }, o = "questie" }
  t[2636] = { name = { es = "Ídolo de piedra grabado", en = "Carved Stone Idol" }, drop = { 1165, 1167, 1393 }, pct = { [1165] = 80.0, [1167] = 80.0, [1393] = 80.0 }, o = "questie" }
  t[2640] = { name = { es = "Equipamiento de minero", en = "Miners' Gear" }, obj = { 271 }, o = "questie" }
  t[2658] = { name = { es = "Fragmento Ados", en = "Ados Fragment" }, obj = { 35252 }, o = "questie" }
  t[2659] = { name = { es = "Fragmento Modr", en = "Modr Fragment" }, obj = { 334 }, o = "questie" }
  t[2660] = { name = { es = "Fragmento gólem", en = "Golm Fragment" }, obj = { 333 }, o = "questie" }
  t[2661] = { name = { es = "Fragmento Neru", en = "Neru Fragment" }, obj = { 331 }, o = "questie" }
  t[2665] = { vendor = { 1303 }, o = "questie" }
  t[2667] = { name = { es = "Carnes curadas de MacGrann", en = "MacGrann's Dried Meats" }, obj = { 272 }, o = "questie" }
  t[2671] = { name = { es = "Crin de Wendigo", en = "Wendigo Mane" }, drop = { 1134, 1135, 1137, 1271, 1388, 271486, 271530, 271587 }, pct = { [1134] = 60.0, [1135] = 60.0, [1137] = 60.0, [1271] = 60.0, [1388] = 60.0 }, o = "questie" }
  t[2672] = { name = { es = "Carne fibrosa de lobo", en = "Stringy Wolf Meat" }, drop = { 1922, 118, 1131, 525, 299, 69, 1132, 1133, 1138, 1547, 1548, 1549, 1765, 1766, 1923 }, pct = { [1922] = 57.1, [118] = 55.6, [1131] = 53.3, [525] = 43.5, [299] = 9.5, [69] = 5.0 }, seen = { 1922, 118, 1131, 525, 299, 69 }, o = "questie" }
  t[2673] = { name = { es = "Carne de coyote", en = "Coyote Meat" }, drop = { 834, 833 }, pct = { [834] = 16.7 }, seen = { 834 }, o = "questie" }
  t[2674] = { name = { es = "Carne de reptador", en = "Crawler Meat" }, drop = { 2234, 2231, 830, 831, 1216, 2232, 2233, 2235, 2236, 3812, 3814, 4821, 4822, 4823, 12347 }, pct = { [2234] = 40.0, [2231] = 33.3 }, seen = { 2234, 2231 }, o = "questie" }
  t[2675] = { name = { es = "Garra de reptador", en = "Crawler Claw" }, drop = { 2234, 2231, 830, 831, 1216, 2232, 2233, 2235, 2236, 3812, 3814, 4821, 4822, 4823, 12347 }, pct = { [2234] = 60.0, [2231] = 55.6 }, seen = { 2234, 2231 }, o = "questie" }
  t[2676] = { name = { es = "Cardaluz", en = "Shimmerweed" }, drop = { 1397 }, pct = { [1397] = 75.0 }, seen = { 1397 }, obj = { 276 }, o = "questie" }
  t[2677] = { name = { es = "Costillas de jabalí", en = "Boar Ribs" }, drop = { 157, 454, 547, 1190, 345, 1191, 1192, 4422, 4511, 4512, 4514, 7333, 7334 }, pct = { [157] = 41.7, [454] = 28.0, [547] = 17.1 }, seen = { 157, 454, 547, 1190 }, o = "questie" }
  t[2678] = { name = { es = "Especias suaves", en = "Mild Spices" }, vendor = { 66, 777, 843, 960, 989, 1148, 1250, 1286, 1456, 1465, 1692, 2118, 2225, 2381, 2393 }, o = "questie" }
  t[2686] = { name = { es = "Cerveza del Trueno", en = "Thunder Ale" }, drop = { 1247, 1682, 7744 }, vendor = { 1247, 1682, 7744 }, o = "questie" }
  t[2692] = { name = { es = "Especias picantes", en = "Hot Spices" }, vendor = { 777, 843, 960, 989, 1148, 1286, 1456, 1465, 2225, 2381, 2393, 2397, 2664, 2810, 2821 }, o = "questie" }
  t[2697] = { name = { es = "Receta: tarta de hígado de Dentosangre", en = "Recipe: Goretusk Liver Pie" }, vendor = { 340 }, o = "questie" }
  t[2698] = { name = { es = "Receta: pinza de cangrejo cocida", en = "Recipe: Cooked Crab Claw" }, drop = { 36, 95, 98, 114, 115, 117, 121, 122, 123, 124, 126, 127, 154, 157, 171 }, vendor = { 340 }, o = "questie" }
  t[2699] = { name = { es = "Receta: estofado Crestagrana", en = "Recipe: Redridge Goulash" }, vendor = { 340 }, o = "questie" }
  t[2700] = { name = { es = "Receta: costillas de cerdo suculentas", en = "Recipe: Succulent Pork Ribs" }, drop = { 334, 335, 345, 422, 423, 424, 426, 428, 429, 430, 432, 433, 434, 435, 436 }, vendor = { 340 }, o = "questie" }
  t[2701] = { name = { es = "Receta: kebab de lobo salpimentado", en = "Recipe: Seasoned Wolf Kabob" }, vendor = { 340 }, o = "questie" }
  t[2702] = { name = { es = "Lingote Forjaluz", en = "Lightforge Ingot" }, drop = { 1418 }, pct = { [1418] = 80.0 }, o = "questie" }
  t[2713] = { name = { es = "Cabeza del viejo Sooty", en = "Ol' Sooty's Head" }, drop = { 1225 }, pct = { [1225] = 100.0 }, o = "questie" }
  t[2723] = { name = { es = "Botella de Dalaran Noir", en = "Bottle of Dalaran Noir" }, drop = { 5848 }, vendor = { 258, 277, 465, 955, 1301, 1305, 1311, 1328, 1697, 2832, 5111, 5112, 5140, 5570, 5611 }, o = "questie" }
  t[2725] = { name = { es = "Las verdes colinas de Tuercespina: Página 1", en = "Green Hills of Stranglethorn - Page 1" }, drop = { 14487, 1494, 2548, 814, 14488, 4260, 14492, 2550, 1421, 4460, 1144, 978, 937, 4459, 710 }, pct = { [14487] = 50.0, [1494] = 9.1, [2548] = 2.9, [814] = 2.7, [14488] = 2.2, [4260] = 1.7, [14492] = 1.5, [2550] = 1.5, [1421] = 1.4, [4460] = 1.4, [1144] = 1.4, [978] = 1.4, [937] = 1.3, [4459] = 1.3, [710] = 1.3 }, o = "questie" }
  t[2728] = { name = { es = "Las verdes colinas de Tuercespina: Página 4", en = "Green Hills of Stranglethorn - Page 4" }, drop = { 14487, 815, 1095, 1144, 4260, 939, 979, 1142, 2550, 978, 937, 775, 4459, 1094, 938 }, pct = { [14487] = 7.7, [815] = 2.2, [1095] = 1.8, [1144] = 1.6, [4260] = 1.6, [939] = 1.5, [979] = 1.5, [1142] = 1.4, [2550] = 1.4, [978] = 1.4, [937] = 1.3, [775] = 1.3, [4459] = 1.3, [1094] = 1.3, [938] = 1.3 }, o = "questie" }
  t[2730] = { name = { es = "Las verdes colinas de Tuercespina: Página 6", en = "Green Hills of Stranglethorn - Page 6" }, drop = { 815, 4459, 775, 2548, 2547, 814, 921, 1142, 978, 4260, 1144, 4461, 943, 1097, 938 }, pct = { [815] = 50.0, [4459] = 2.1, [775] = 1.6, [2548] = 1.6, [2547] = 1.6, [814] = 1.6, [921] = 1.5, [1142] = 1.5, [978] = 1.4, [4260] = 1.4, [1144] = 1.4, [4461] = 1.3, [943] = 1.3, [1097] = 1.3, [938] = 1.3 }, o = "questie" }
  t[2732] = { name = { es = "Las verdes colinas de Tuercespina: Página 8", en = "Green Hills of Stranglethorn - Page 8" }, drop = { 2541, 1421, 2547, 2550, 678, 2548, 1094, 14487, 4458, 937, 939, 1144, 1142, 2534, 938 }, pct = { [2541] = 4.3, [1421] = 1.6, [2547] = 1.6, [2550] = 1.6, [678] = 1.5, [2548] = 1.5, [1094] = 1.5, [14487] = 1.3, [4458] = 1.3, [937] = 1.3, [939] = 1.3, [1144] = 1.3, [1142] = 1.3, [2534] = 1.2, [938] = 1.2 }, o = "questie" }
  t[2734] = { name = { es = "Las verdes colinas de Tuercespina: Página 10", en = "Green Hills of Stranglethorn - Page 10" }, drop = { 815, 2549, 1421, 710, 939, 1142, 1144, 921, 2534, 680, 2548, 979, 4461, 937, 2547 }, pct = { [815] = 3.3, [2549] = 1.9, [1421] = 1.6, [710] = 1.5, [939] = 1.5, [1142] = 1.5, [1144] = 1.4, [921] = 1.4, [2534] = 1.4, [680] = 1.4, [2548] = 1.3, [979] = 1.3, [4461] = 1.3, [937] = 1.3, [2547] = 1.3 }, o = "questie" }
  t[2735] = { name = { es = "Las verdes colinas de Tuercespina: Página 11", en = "Green Hills of Stranglethorn - Page 11" }, drop = { 815, 14488, 1095, 1094, 775, 979, 943, 921, 814, 1421, 1144, 4260, 937, 978, 710 }, pct = { [815] = 3.3, [14488] = 2.2, [1095] = 2.1, [1094] = 2.0, [775] = 1.6, [979] = 1.6, [943] = 1.6, [921] = 1.6, [814] = 1.6, [1421] = 1.4, [1144] = 1.4, [4260] = 1.4, [937] = 1.3, [978] = 1.3, [710] = 1.3 }, o = "questie" }
  t[2738] = { name = { es = "Las verdes colinas de Tuercespina: Página 14", en = "Green Hills of Stranglethorn - Page 14" }, drop = { 1494, 14492, 4460, 1144, 937, 1142, 2550, 1094, 4260, 814, 2549, 939, 921, 978, 2551 }, pct = { [1494] = 12.5, [14492] = 3.0, [4460] = 1.6, [1144] = 1.4, [937] = 1.4, [1142] = 1.4, [2550] = 1.3, [1094] = 1.3, [4260] = 1.3, [814] = 1.3, [2549] = 1.3, [939] = 1.3, [921] = 1.3, [978] = 1.3, [2551] = 1.2 }, o = "questie" }
  t[2740] = { name = { es = "Las verdes colinas de Tuercespina: Página 16", en = "Green Hills of Stranglethorn - Page 16" }, drop = { 815, 2551, 814, 1421, 775, 2548, 14492, 1095, 4460, 939, 1142, 937, 2546, 921, 978 }, pct = { [815] = 100.0, [2551] = 2.1, [814] = 1.9, [1421] = 1.8, [775] = 1.6, [2548] = 1.5, [14492] = 1.5, [1095] = 1.4, [4460] = 1.4, [939] = 1.4, [1142] = 1.4, [937] = 1.4, [2546] = 1.4, [921] = 1.3, [978] = 1.3 }, o = "questie" }
  t[2742] = { name = { es = "Las verdes colinas de Tuercespina: Página 18", en = "Green Hills of Stranglethorn - Page 18" }, drop = { 14488, 815, 680, 1421, 921, 4460, 775, 939, 979, 1142, 978, 938, 2530, 937, 814 }, pct = { [14488] = 11.1, [815] = 6.6, [680] = 2.0, [1421] = 1.8, [921] = 1.8, [4460] = 1.6, [775] = 1.5, [939] = 1.4, [979] = 1.4, [1142] = 1.4, [978] = 1.4, [938] = 1.3, [2530] = 1.3, [937] = 1.3, [814] = 1.3 }, o = "questie" }
  t[2744] = { name = { es = "Las verdes colinas de Tuercespina: Página 20", en = "Green Hills of Stranglethorn - Page 20" }, drop = { 815, 4457, 943, 814, 1142, 2549, 4260, 1094, 937, 775, 679, 938, 2550, 4506, 678 }, pct = { [815] = 4.4, [4457] = 1.9, [943] = 1.6, [814] = 1.6, [1142] = 1.5, [2549] = 1.5, [4260] = 1.4, [1094] = 1.4, [937] = 1.4, [775] = 1.4, [679] = 1.4, [938] = 1.3, [2550] = 1.3, [4506] = 1.3, [678] = 1.2 }, o = "questie" }
  t[2745] = { name = { es = "Las verdes colinas de Tuercespina: Página 21", en = "Green Hills of Stranglethorn - Page 21" }, drop = { 815, 814, 4459, 979, 943, 921, 4460, 1144, 939, 1142, 4458, 978, 2546, 937, 938 }, pct = { [815] = 2.2, [814] = 1.9, [4459] = 1.8, [979] = 1.8, [943] = 1.7, [921] = 1.4, [4460] = 1.4, [1144] = 1.4, [939] = 1.4, [1142] = 1.4, [4458] = 1.4, [978] = 1.4, [2546] = 1.3, [937] = 1.3, [938] = 1.3 }, o = "questie" }
  t[2748] = { name = { es = "Las verdes colinas de Tuercespina: Página 24", en = "Green Hills of Stranglethorn - Page 24" }, drop = { 14488, 814, 775, 1421, 978, 1142, 937, 2549, 1494, 4505, 979, 4460, 4506, 938, 1094 }, pct = { [14488] = 20.0, [814] = 2.3, [775] = 1.6, [1421] = 1.4, [978] = 1.4, [1142] = 1.4, [937] = 1.3, [2549] = 1.3, [1494] = 1.3, [4505] = 1.3, [979] = 1.3, [4460] = 1.3, [4506] = 1.3, [938] = 1.2, [1094] = 1.2 }, o = "questie" }
  t[2749] = { name = { es = "Las verdes colinas de Tuercespina: Página 25", en = "Green Hills of Stranglethorn - Page 25" }, drop = { 1494, 1095, 1421, 775, 938, 979, 1142, 2549, 937, 680, 678, 943, 1060, 710, 942 }, pct = { [1494] = 14.3, [1095] = 1.8, [1421] = 1.6, [775] = 1.6, [938] = 1.5, [979] = 1.4, [1142] = 1.4, [2549] = 1.4, [937] = 1.4, [680] = 1.4, [678] = 1.3, [943] = 1.3, [1060] = 1.3, [710] = 1.3, [942] = 1.2 }, o = "questie" }
  t[2750] = { name = { es = "Las verdes colinas de Tuercespina: Página 26", en = "Green Hills of Stranglethorn - Page 26" }, drop = { 14488, 4460, 709, 2548, 4260, 943, 1094, 14487, 978, 1142, 938, 937, 2550, 939, 680 }, pct = { [14488] = 33.3, [4460] = 1.6, [709] = 1.6, [2548] = 1.5, [4260] = 1.5, [943] = 1.4, [1094] = 1.4, [14487] = 1.3, [978] = 1.3, [1142] = 1.3, [938] = 1.3, [937] = 1.3, [2550] = 1.3, [939] = 1.3, [680] = 1.3 }, o = "questie" }
  t[2751] = { name = { es = "Las verdes colinas de Tuercespina: Página 27", en = "Green Hills of Stranglethorn - Page 27" }, drop = { 14488, 2541, 921, 1494, 2549, 814, 979, 1421, 2547, 938, 943, 937, 1142, 1094, 2548 }, pct = { [14488] = 33.3, [2541] = 4.3, [921] = 1.8, [1494] = 1.7, [2549] = 1.6, [814] = 1.6, [979] = 1.5, [1421] = 1.4, [2547] = 1.4, [938] = 1.4, [943] = 1.3, [937] = 1.3, [1142] = 1.3, [1094] = 1.3, [2548] = 1.3 }, o = "questie" }
  t[2770] = { name = { es = "Mineral de cobre", en = "Copper Ore" }, drop = { 475, 1426, 40, 248464, 248474, 3, 30, 36, 43, 46, 48, 60, 80, 94, 95 }, pct = { [475] = 13.0, [1426] = 11.1, [40] = 3.0 }, seen = { 475, 1426, 40, 248464, 248474 }, obj = { 1731, 2055, 2844, 2845, 2847, 2849, 2850, 3660, 3714, 3715, 3763, 75293, 75295, 75298, 103713 }, o = "questie" }
  t[2771] = { name = { es = "Mineral de estaño", en = "Tin Ore" }, drop = { 36, 48, 95, 98, 121, 122, 124, 125, 171, 202, 203, 205, 206, 212, 213 }, obj = { 1732, 2054, 2847, 2849, 2850, 2852, 2855, 3660, 3702, 3703, 3714, 3715, 3764, 4095, 4096 }, o = "questie" }
  t[2772] = { name = { es = "Hierro", en = "Iron Ore" }, drop = { 3, 6, 92, 205, 206, 210, 212, 300, 315, 533, 570, 587, 588, 598, 604 }, obj = { 1735, 2849, 2850, 2852, 2855, 2857, 3689, 3704, 3714, 3715, 4095, 4096, 4149, 73939, 74447 }, o = "questie" }
  t[2775] = { name = { es = "Mineral de plata", en = "Silver Ore" }, drop = { 3, 48, 92, 95, 122, 124, 127, 171, 203, 205, 206, 212, 213, 300, 315 }, obj = { 1733, 2844, 2847, 2849, 2850, 3714, 3715, 73940, 75293, 75295, 75298, 105569, 106319, 111095, 153462 }, o = "questie" }
  t[2776] = { name = { es = "Mineral de oro", en = "Gold Ore" }, drop = { 92, 193, 205, 206, 587, 678, 679, 680, 690, 697, 702, 751, 752, 762, 787 }, obj = { 1734, 2847, 2849, 2850, 2852, 2855, 3714, 3715, 4095, 4096, 73941, 74447, 74448, 75295, 75296 }, o = "questie" }
  t[2779] = { name = { es = "Lágrima de Tilloa", en = "Tear of Tilloa" }, obj = { 321 }, o = "questie" }
  t[2784] = { name = { es = "Zibética", en = "Musquash Root" }, obj = { 2084 }, o = "questie" }
  t[2797] = { name = { es = "Corazón de Mokk", en = "Heart of Mokk" }, drop = { 1514 }, pct = { [1514] = 100.0 }, o = "questie" }
  t[2798] = { name = { es = "Mineral de Rethban", en = "Rethban Ore" }, drop = { 580 }, pct = { [580] = 47.5 }, obj = { 2054, 2055 }, o = "questie" }
  t[2799] = { name = { es = "Colmillo de gorila", en = "Gorilla Fang" }, drop = { 1511, 1114, 1108, 2521, 1558, 5260, 5262, 1557, 6513, 6516, 6514, 9622, 6585, 14491, 1559 }, pct = { [1511] = 46.3, [1114] = 42.6, [1108] = 41.0, [2521] = 40.3, [1558] = 40.1, [5260] = 39.6, [5262] = 38.3, [1557] = 38.3, [6513] = 37.6, [6516] = 37.3, [6514] = 36.6, [9622] = 31.3, [6585] = 30.8, [14491] = 30.3, [1559] = 20.9 }, o = "questie" }
  t[2828] = { name = { es = "Restos de Nissa", en = "Nissa's Remains" }, drop = { 1655 }, pct = { [1655] = 100.0 }, o = "questie" }
  t[2829] = { name = { es = "Restos de Gregor", en = "Gregor's Remains" }, drop = { 1654 }, pct = { [1654] = 100.0 }, o = "questie" }
  t[2830] = { name = { es = "Restos de Thurman", en = "Thurman's Remains" }, drop = { 1656 }, pct = { [1656] = 100.0 }, o = "questie" }
  t[2831] = { name = { es = "Restos de Devlin", en = "Devlin's Remains" }, drop = { 1657 }, pct = { [1657] = 100.0 }, o = "questie" }
  t[2833] = { name = { es = "El libro de hechizos del Exánime", en = "The Lich's Spellbook" }, obj = { 1165 }, o = "questie" }
  t[2834] = { name = { es = "Icor embalsamante", en = "Embalming Ichor" }, drop = { 1674, 1675, 1941 }, pct = { [1674] = 40.0, [1675] = 40.0, [1941] = 40.0 }, o = "questie" }
  t[2835] = { name = { es = "Piedra basta", en = "Rough Stone" }, drop = { 1236, 40, 475, 248464, 3, 30, 36, 43, 46, 48, 60, 80, 94, 95, 97 }, pct = { [1236] = 33.3, [40] = 3.0, [475] = 2.4 }, seen = { 1236, 40, 475, 248464 }, obj = { 1731, 2055, 2844, 2845, 2847, 3763, 103713, 106318, 106319, 153462, 181248 }, o = "questie" }
  t[2836] = { name = { es = "Piedra burda", en = "Coarse Stone" }, drop = { 36, 48, 95, 98, 121, 122, 124, 125, 171, 202, 203, 205, 206, 212, 213 }, obj = { 1732, 2054, 2847, 2849, 2850, 3660, 3714, 3715, 3764, 74447, 74448, 75293, 75295, 75298, 103711 }, o = "questie" }
  t[2838] = { name = { es = "Piedra pesada", en = "Heavy Stone" }, drop = { 3, 6, 92, 193, 205, 206, 210, 212, 300, 315, 533, 570, 587, 588, 598 }, obj = { 1735, 2847, 2849, 2850, 2852, 2855, 3714, 3715, 4095, 4096, 73939, 74447, 74448, 75295, 75296 }, o = "questie" }
  t[2840] = { name = { es = "Lingote de cobre", en = "Copper Bar" }, o = "questie" }
  t[2841] = { name = { es = "Lingote de bronce", en = "Bronze Bar" }, o = "questie" }
  t[2842] = { name = { es = "Lingote de plata", en = "Silver Bar" }, obj = { 2844, 2845, 2847, 2849, 2850, 3714, 3715, 106318, 106319, 111095 }, o = "questie" }
  t[2843] = { name = { es = "Nudillos sucios", en = "Dirty Knucklebones" }, drop = { 2252, 2253, 2254, 2255, 2256, 2287, 2416 }, pct = { [2252] = 50.0, [2253] = 50.0, [2254] = 50.0, [2255] = 50.0, [2256] = 50.0, [2287] = 50.0, [2416] = 50.0 }, o = "questie" }
  t[2846] = { name = { es = "Calabaza de Tirisfal", en = "Tirisfal Pumpkin" }, obj = { 375 }, o = "questie" }
  t[2855] = { name = { es = "Garra podrida", en = "Putrid Claw" }, drop = { 1525, 1526 }, pct = { [1525] = 33.0, [1526] = 33.0 }, o = "questie" }
  t[2856] = { name = { es = "Pico de hierro", en = "Iron Pike" }, drop = { 14271, 426, 430, 446, 580 }, pct = { [14271] = 65.0, [426] = 16.7, [430] = 5.9, [446] = 65.0, [580] = 65.0 }, seen = { 14271, 426, 430 }, o = "questie" }
  t[2858] = { name = { es = "Sangre de can oscuro", en = "Darkhound Blood" }, drop = { 1547, 1548, 1549, 257615 }, pct = { [1547] = 35.0, [1548] = 35.0, [1549] = 35.0 }, o = "questie" }
  t[2859] = { name = { es = "Escama Anca Vil", en = "Vile Fin Scale" }, drop = { 1543, 1544, 1545, 1541, 250282, 250283 }, pct = { [1543] = 40.0, [1544] = 40.0, [1545] = 40.0 }, o = "questie" }
  t[2863] = { name = { es = "Piedra de afilar burda", en = "Coarse Sharpening Stone" }, o = "questie" }
  t[2870] = { name = { es = "Peto de plata lustrosa", en = "Shining Silver Breastplate" }, o = "questie" }
  t[2872] = { name = { es = "Veneno de nocturácnida sanguinaria", en = "Vicious Night Web Spider Venom" }, drop = { 1555 }, pct = { [1555] = 50.0 }, o = "questie" }
  t[2875] = { name = { es = "Anillo con la insignia Escarlata", en = "Scarlet Insignia Ring" }, drop = { 1535, 1536, 1537, 1538, 1539, 1540, 1660, 1662, 1664, 1665, 250287, 259433 }, pct = { [1535] = 40.0, [1536] = 40.0, [1537] = 40.0, [1538] = 40.0, [1539] = 40.0, [1540] = 40.0, [1660] = 40.0, [1662] = 40.0, [1664] = 40.0, [1665] = 40.0 }, o = "questie" }
  t[2876] = { name = { es = "Pelambre Murciumbrío", en = "Duskbat Pelt" }, drop = { 1553, 1554 }, pct = { [1553] = 33.0, [1554] = 33.0 }, o = "questie" }
  t[2880] = { name = { es = "Flujo débil", en = "Weak Flux" }, drop = { 3578, 9676, 11145 }, vendor = { 66, 372, 777, 790, 843, 960, 989, 1148, 1250, 1286, 1448, 1456, 1465, 1690, 1692 }, o = "questie" }
  t[2881] = { name = { es = "Diseño: peto de cobre con runas", en = "Plans: Runed Copper Breastplate" }, drop = { 3, 36, 48, 95, 98, 114, 115, 117, 121, 122, 123, 124, 126, 127, 154 }, obj = { 2847, 2849, 2850, 3642, 3714, 3715, 74447, 74448, 75293, 75295, 75298, 106319, 111095, 152608, 152618 }, o = "questie" }
  t[2882] = { name = { es = "Diseño: hombreras de bronce plateado", en = "Plans: Silvered Bronze Shoulders" }, drop = { 3, 48, 98, 121, 122, 154, 171, 202, 203, 205, 206, 213, 215, 217, 391 }, obj = { 2847, 2849, 2850, 2852, 2855, 3642, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297 }, o = "questie" }
  t[2883] = { name = { es = "Diseño: puñal de bronce mortal", en = "Plans: Deadly Bronze Poniard" }, drop = { 3, 48, 98, 121, 122, 202, 203, 205, 212, 213, 215, 217, 218, 232, 335 }, obj = { 2847, 2849, 2850, 2852, 2855, 3642, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297 }, o = "questie" }
  t[2885] = { name = { es = "Documentos de la Cruzada Escarlata", en = "Scarlet Crusade Documents" }, drop = { 1667 }, pct = { [1667] = 100.0 }, o = "questie" }
  t[2886] = { name = { es = "Costilla de jabalí del risco", en = "Crag Boar Rib" }, drop = { 1126, 1127, 1125, 1689 }, pct = { [1126] = 20.0, [1127] = 13.3, [1125] = 9.1, [1689] = 41.6 }, seen = { 1126, 1127, 1125 }, o = "questie" }
  t[2889] = { name = { es = "Receta: costillas de jabalí a la cerveza", en = "Recipe: Beer Basted Boar Ribs" }, vendor = { 340 }, o = "questie" }
  t[2894] = { name = { es = "Malta rapsódica", en = "Rhapsody Malt" }, drop = { 1247, 1682, 7744 }, vendor = { 1247, 1682, 7744 }, o = "questie" }
  t[2909] = { name = { es = "Pañuelo de lana roja", en = "Red Wool Bandana" }, drop = { 1706, 1707, 1708, 1711, 1715, 1716, 1720, 1663 }, pct = { [1706] = 80.0, [1707] = 80.0, [1708] = 80.0, [1711] = 80.0, [1715] = 80.0, [1716] = 80.0, [1720] = 80.0, [1663] = 40.0 }, o = "questie" }
  t[2924] = { name = { es = "Carne de crocolisco", en = "Crocolisk Meat" }, drop = { 1693, 2476, 5053, 1151, 1400, 1417, 2089, 2635, 3110, 3231, 270693 }, pct = { [1693] = 31.9, [2476] = 31.3, [5053] = 30.2 }, o = "questie" }
  t[2925] = { name = { es = "Piel de crocolisco", en = "Crocolisk Skin" }, drop = { 1151, 1400, 1417, 2089, 2635, 3110, 3231, 5053, 1693, 2476, 270693 }, pct = { [1151] = 80.0, [1400] = 80.0, [1417] = 80.0, [2089] = 80.0, [2635] = 80.0, [3110] = 80.0, [3231] = 80.0, [5053] = 80.0, [1693] = 50.0, [2476] = 50.0 }, o = "questie" }
  t[2926] = { name = { es = "Cabeza de Bazil Thredd", en = "Head of Bazil Thredd" }, drop = { 1716 }, pct = { [1716] = 100.0 }, o = "questie" }
  t[2928] = { name = { es = "Polvo de Decadencia", en = "Dust of Decay" }, drop = { 588, 595, 699, 941, 1565, 2431, 2573, 2600, 2733, 2743, 2817, 4295, 4302, 4461, 4647 }, vendor = { 777, 989, 1148, 1286, 1325, 1326, 1457, 2225, 2622, 2810, 2821, 3090, 3135, 3334, 3367 }, o = "questie" }
  t[2930] = { name = { es = "Esencia de dolor", en = "Essence of Pain" }, vendor = { 1325, 1326, 1457, 2622, 3090, 3135, 3334, 3490, 3542, 3551, 3561, 3969, 4585, 5169, 6779 }, o = "questie" }
  t[2934] = { name = { es = "Restos de cuero estropeado", en = "Ruined Leather Scraps" }, drop = { 2954, 2961, 2966, 12298, 69, 299, 2955, 113, 524, 1985, 822, 1984, 3244, 2042, 2031 }, pct = { [2954] = 100.0, [2961] = 100.0, [2966] = 100.0, [12298] = 100.0, [69] = 90.0, [299] = 87.3, [2955] = 79.5, [113] = 66.7, [524] = 60.0, [1985] = 55.6, [822] = 50.0, [1984] = 50.0, [3244] = 50.0, [2042] = 46.8, [2031] = 46.2 }, seen = { 2954, 2961, 2966, 12298, 69, 299, 2955, 113, 524, 1985, 822, 1984, 3244, 2042, 2031 }, o = "questie" }
  t[2939] = { name = { es = "Lágrima de crocolisco", en = "Crocolisk Tear" }, drop = { 1693, 2476, 270693 }, pct = { [1693] = 10.0, [2476] = 10.0 }, o = "questie" }
  t[2996] = { name = { es = "Madeja de paño de lino", en = "Bolt of Linen Cloth" }, drop = { 2850, 10559 }, obj = { 2844, 2847, 2849, 2850, 3660, 3714, 3715, 75293, 75295, 75298, 106319, 111095, 153462 }, o = "questie" }
  t[2997] = { name = { es = "Madeja de paño de lana", en = "Bolt of Woolen Cloth" }, obj = { 2847, 2849, 2850, 2852, 2855, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297, 75298 }, o = "questie" }
  t[2998] = { name = { es = "Una sencilla brújula", en = "A Simple Compass" }, obj = { 1166 }, o = "questie" }
  t[3013] = { name = { es = "Pergamino de Protección", en = "Scroll of Protection" }, drop = { 2008, 2022, 40, 2007, 5426, 5780 }, pct = { [2008] = 12.5, [2022] = 5.6, [40] = 3.0 }, seen = { 2008, 2022, 40, 2007 }, obj = { 2039 }, vendor = { 958, 1316, 4581, 14847 }, o = "questie" }
  t[3014] = { name = { es = "Hacha ajada por la batalla", en = "Battleworn Axe" }, drop = { 4463, 440, 485, 435, 436, 437, 615, 4064, 4065, 4462, 4464 }, pct = { [4463] = 50.0, [440] = 26.1, [485] = 17.6, [435] = 50.0, [436] = 50.0, [437] = 50.0, [615] = 50.0, [4064] = 50.0, [4065] = 50.0, [4462] = 50.0, [4464] = 50.0 }, seen = { 4463, 440, 485 }, o = "questie" }
  t[3030] = { name = { es = "Flecha cuchilla", en = "Razor Arrow" }, vendor = { 227, 228, 734, 789, 1149, 1285, 1287, 1297, 1298, 1448, 1452, 1459, 1462, 2084, 2401 }, o = "questie" }
  t[3080] = { name = { es = "Vela de señalización", en = "Candle of Beckoning" }, obj = { 1586 }, o = "questie" }
  t[3082] = { name = { es = "Calavera de Dargol", en = "Dargol's Skull" }, drop = { 1658 }, pct = { [1658] = 100.0 }, o = "questie" }
  t[3083] = { name = { es = "Leva estabilizadora", en = "Restabilization Cog" }, drop = { 1211, 8503 }, pct = { [1211] = 31.6, [8503] = 80.0 }, seen = { 1211 }, o = "questie" }
  t[3084] = { name = { es = "Engranaje giromecánico", en = "Gyromechanic Gear" }, drop = { 1211, 8503 }, pct = { [1211] = 26.3, [8503] = 80.0 }, seen = { 1211 }, o = "questie" }
  t[3110] = { name = { es = "Oreja de rata de túnel", en = "Tunnel Rat Ear" }, drop = { 1173, 1175, 1176, 1172, 1202, 1174, 1177 }, pct = { [1173] = 33.3, [1175] = 16.7, [1176] = 14.3, [1172] = 13.3, [1202] = 11.1, [1174] = 50.0, [1177] = 50.0 }, seen = { 1173, 1175, 1176, 1172, 1202 }, o = "questie" }
  t[3155] = { name = { es = "Remedio de Arugal", en = "Remedy of Arugal" }, obj = { 1571 }, o = "questie" }
  t[3156] = { name = { es = "Grillete de glotón", en = "Glutton Shackle" }, drop = { 1779 }, pct = { [1779] = 80.0 }, o = "questie" }
  t[3157] = { name = { es = "Grillete Almanegra", en = "Darksoul Shackle" }, drop = { 1782 }, pct = { [1782] = 80.0 }, o = "questie" }
  t[3162] = { name = { es = "Costilla con cortes", en = "Notched Rib" }, drop = { 1520, 1523 }, pct = { [1520] = 40.0, [1523] = 40.0 }, o = "questie" }
  t[3163] = { name = { es = "Calavera ennegrecida", en = "Blackened Skull" }, drop = { 1522, 260432 }, pct = { [1522] = 40.0 }, o = "questie" }
  t[3164] = { name = { es = "Corazón de lupo descolorido", en = "Discolored Worg Heart" }, drop = { 12431, 1766, 1765, 1923 }, pct = { [12431] = 38.6, [1766] = 38.4, [1765] = 36.5, [1923] = 32.8 }, o = "questie" }
  t[3172] = { name = { es = "Intestinos de jabalí", en = "Boar Intestines" }, drop = { 1127, 454, 1190, 547, 157, 7333, 7334, 4512, 4514, 4511, 1191, 1192, 345, 4422 }, pct = { [1127] = 46.7, [454] = 36.0, [1190] = 31.2, [547] = 28.6, [157] = 25.0, [7333] = 45.7, [7334] = 45.2, [4512] = 43.2, [4514] = 42.4, [4511] = 41.8, [1191] = 36.2, [1192] = 36.1, [345] = 29.8, [4422] = 18.8 }, seen = { 1127, 454, 1190, 547, 157 }, o = "questie" }
  t[3173] = { name = { es = "Carne de oso", en = "Bear Meat" }, drop = { 2163, 1188, 1186, 1130, 2164, 1189, 2165, 1778, 1797, 248299 }, pct = { [2163] = 50.0, [1188] = 37.3, [1186] = 34.9, [1130] = 22.5, [2164] = 22.2, [1189] = 39.2, [2165] = 38.0, [1778] = 34.9, [1797] = 34.8 }, seen = { 2163, 1188, 1186, 1130, 2164 }, o = "questie" }
  t[3174] = { name = { es = "Icor de araña", en = "Spider Ichor" }, drop = { 539, 442, 217, 505, 930, 569, 1195, 271898, 3821, 4264, 3820, 1112, 949, 574, 4006 }, pct = { [539] = 60.0, [442] = 55.6, [217] = 50.0, [505] = 46.2, [930] = 43.5, [569] = 42.1, [1195] = 33.3, [3821] = 47.3, [4264] = 46.1, [3820] = 43.6, [1112] = 43.2, [949] = 42.3, [574] = 42.0, [4006] = 41.3 }, seen = { 539, 442, 217, 505, 930, 569, 1195, 271898 }, o = "questie" }
  t[3182] = { name = { es = "Seda de araña", en = "Spider's Silk" }, drop = { 539, 930, 217, 505, 569, 574, 616, 949, 1111, 1112, 2348, 2349, 2350, 2563, 2565 }, pct = { [539] = 20.0, [930] = 8.7 }, seen = { 539, 930 }, o = "questie" }
  t[3183] = { name = { es = "Garra sarnosa", en = "Mangy Claw" }, drop = { 1961 }, pct = { [1961] = 100.0 }, o = "questie" }
  t[3218] = { name = { es = "Grillete de piromadera", en = "Pyrewood Shackle" }, drop = { 1891, 1892, 1893, 1894, 1895, 1896, 3528, 3529, 3530, 3531, 3532, 3533 }, pct = { [1891] = 80.0, [1892] = 80.0, [1893] = 80.0, [1894] = 80.0, [1895] = 80.0, [1896] = 80.0, [3528] = 80.0, [3529] = 80.0, [3530] = 80.0, [3531] = 80.0, [3532] = 80.0, [3533] = 80.0 }, o = "questie" }
  t[3236] = { name = { es = "Icor de pellejo podrido", en = "Rot Hide Ichor" }, drop = { 1939, 1940, 1942, 1943, 1944 }, pct = { [1939] = 30.0, [1940] = 30.0, [1942] = 30.0, [1943] = 30.0, [1944] = 30.0 }, o = "questie" }
  t[3253] = { name = { es = "Corazón de grisoso", en = "Grizzled Bear Heart" }, drop = { 1778, 1797, 12432, 248299 }, pct = { [1778] = 80.0, [1797] = 80.0, [12432] = 80.0 }, o = "questie" }
  t[3254] = { name = { es = "Sangre de celerácnida", en = "Skittering Blood" }, drop = { 1780, 1781, 12433 }, pct = { [1780] = 80.0, [1781] = 80.0, [12433] = 80.0 }, o = "questie" }
  t[3255] = { name = { es = "Diario de Berard", en = "Berard's Journal" }, obj = { 1594 }, o = "questie" }
  t[3256] = { name = { es = "Moho de Vigilante del Lago", en = "Lake Skulker Moss" }, drop = { 1953, 1954 }, pct = { [1953] = 60.0, [1954] = 60.0 }, o = "questie" }
  t[3257] = { name = { es = "Moho de Trepador del Lago", en = "Lake Creeper Moss" }, drop = { 1955, 1956 }, pct = { [1955] = 50.0, [1956] = 50.0 }, o = "questie" }
  t[3258] = { name = { es = "Tumor endurecido", en = "Hardened Tumor" }, drop = { 1767, 1768, 1908, 1909, 1957, 1958 }, pct = { [1767] = 5.0, [1768] = 5.0, [1908] = 5.0, [1909] = 5.0, [1957] = 5.0, [1958] = 5.0 }, o = "questie" }
  t[3264] = { name = { es = "Ala de Murciumbrío", en = "Duskbat Wing" }, drop = { 1512, 1513, 10716 }, pct = { [1512] = 75.0, [1513] = 75.0 }, o = "questie" }
  t[3265] = { name = { es = "Garra de carroñero", en = "Scavenger Paw" }, drop = { 1508, 1509 }, pct = { [1508] = 75.0, [1509] = 75.0 }, o = "questie" }
  t[3266] = { name = { es = "Banda Escarlata", en = "Scarlet Armband" }, drop = { 1506, 1507, 1667 }, pct = { [1506] = 80.0, [1507] = 80.0, [1667] = 80.0 }, o = "questie" }
  t[3297] = { name = { es = "Musgovil", en = "Fel Moss" }, drop = { 1989, 1988, 1990 }, pct = { [1989] = 80.0, [1988] = 80.0 }, seen = { 1989 }, o = "questie" }
  t[3337] = { name = { es = "Estandarte de guerra Faucedraco", en = "Dragonmaw War Banner" }, drop = { 1034, 1035, 1036, 1037, 1038, 1057, 2091, 271346, 271348, 271351, 275044, 275046 }, pct = { [1034] = 80.0, [1035] = 80.0, [1036] = 80.0, [1037] = 80.0, [1038] = 80.0, [1057] = 80.0, [2091] = 80.0 }, o = "questie" }
  t[3340] = { name = { es = "Mineral incendicita", en = "Incendicite Ore" }, obj = { 1610, 1667 }, o = "questie" }
  t[3348] = { name = { es = "Piel de crocolisco gigante", en = "Giant Crocolisk Skin" }, drop = { 2089 }, pct = { [2089] = 100.0 }, o = "questie" }
  t[3349] = { name = { es = "Bolsa de Shida", en = "Sida's Bag" }, drop = { 1031, 1032, 1033 }, pct = { [1031] = 15.0, [1032] = 15.0, [1033] = 15.0 }, o = "questie" }
  t[3354] = { name = { es = "Colgante Dalaran", en = "Dalaran Pendant" }, drop = { 1912, 1914, 1915 }, pct = { [1912] = 80.0, [1914] = 80.0, [1915] = 80.0 }, o = "questie" }
  t[3355] = { name = { es = "Acérita salvaje", en = "Wild Steelbloom" }, drop = { 92, 202, 203, 206, 212, 300, 315, 432, 433, 434, 435, 533, 539, 565, 570 }, obj = { 1623, 2847, 2849, 2850, 2852, 2855, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297 }, vendor = { 844, 1313, 8305, 14846 }, o = "questie" }
  t[3356] = { name = { es = "Sangrerregia", en = "Kingsblood" }, obj = { 1624 }, vendor = { 844, 1313, 4083, 4878, 8305, 14846 }, o = "questie" }
  t[3357] = { name = { es = "Vidarraíz", en = "Liferoot" }, obj = { 2041 }, vendor = { 844, 1313, 4878, 8305, 14846 }, o = "questie" }
  t[3358] = { name = { es = "Mostacho de Khadgar", en = "Khadgar's Whisker" }, drop = { 36, 587, 595, 667, 669, 671, 672, 674, 681, 682, 683, 684, 685, 686, 687 }, obj = { 2043, 2855, 2857, 4149, 105570, 105578, 105579, 105581, 131978, 131979, 153462 }, vendor = { 14846 }, o = "questie" }
  t[3369] = { name = { es = "Musgo de tumba", en = "Grave Moss" }, drop = { 3, 48, 202, 203, 210, 218, 511, 522, 531, 785, 787, 948, 949, 1011, 1031 }, obj = { 1628 }, o = "questie" }
  t[3371] = { name = { es = "Vial vacío", en = "Empty Vial" }, vendor = { 66, 777, 843, 844, 958, 960, 983, 989, 1148, 1250, 1257, 1286, 1313, 1325, 1326 }, o = "questie" }
  t[3372] = { name = { es = "Vial con plomo", en = "Leaded Vial" }, drop = { 1257, 1286, 1313, 1325, 1326, 5503 }, vendor = { 777, 844, 958, 960, 983, 989, 1148, 1257, 1286, 1313, 1325, 1326, 1453, 1456, 1457 }, o = "questie" }
  t[3383] = { name = { es = "Elixir de sabiduría", en = "Elixir of Wisdom" }, o = "questie" }
  t[3385] = { name = { es = "Poción de maná inferior", en = "Lesser Mana Potion" }, drop = { 436, 531, 3, 48, 202, 203, 205, 206, 210, 212, 213, 215, 218, 232, 300 }, pct = { [436] = 16.7 }, seen = { 436, 531 }, obj = { 2847, 2849, 2850, 2852, 2855, 3660, 3702, 3703, 3714, 3715, 4095, 4096, 74447, 74448, 75295 }, vendor = { 1307, 1453, 2380, 2480, 2481, 2805, 2812, 3134, 3956, 4083, 4226, 5178, 8157, 8177, 8178 }, o = "questie" }
  t[3389] = { name = { es = "Elixir de defensa inferior", en = "Elixir of Lesser Defense" }, o = "questie" }
  t[3390] = { name = { es = "Elixir de agilidad inferior", en = "Elixir of Lesser Agility" }, o = "questie" }
  t[3391] = { name = { es = "Elixir de fuerza de ogro", en = "Elixir of Ogre Strength" }, o = "questie" }
  t[3393] = { name = { es = "Receta: poción de resistencia a la magia menor", en = "Recipe: Minor Magic Resistance Potion" }, drop = { 3, 48, 98, 122, 154, 202, 203, 205, 206, 212, 215, 218, 232, 335, 391 }, obj = { 2847, 2849, 2850, 2852, 2855, 3642, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297 }, o = "questie" }
  t[3394] = { name = { es = "Receta: poción de purificación de veneno", en = "Recipe: Potion of Poison Cleansing" }, drop = { 3, 48, 98, 121, 122, 127, 154, 202, 203, 205, 206, 212, 213, 215, 217 }, obj = { 2847, 2849, 2850, 2852, 2855, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297, 75298 }, o = "questie" }
  t[3395] = { name = { es = "Receta: poción de invulnerabilidad limitada", en = "Recipe: Limited Invulnerability Potion" }, drop = { 193, 669, 672, 674, 679, 687, 745, 750, 766, 782, 1060, 1087, 1488, 1489, 1490 }, obj = { 4149, 142184, 153451, 153453, 153454, 153462, 153463, 153464, 153468, 153469, 179697, 181798 }, o = "questie" }
  t[3396] = { name = { es = "Receta: elixir de agilidad inferior", en = "Recipe: Elixir of Lesser Agility" }, drop = { 3, 48, 202, 203, 205, 206, 210, 212, 218, 335, 429, 431, 433, 435, 436 }, obj = { 2849, 2850, 2852, 2855, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297, 75298, 75299 }, o = "questie" }
  t[3397] = { name = { es = "Piel de crocolisco joven", en = "Young Crocolisk Skin" }, drop = { 1417 }, pct = { [1417] = 30.0 }, o = "questie" }
  t[3404] = { name = { es = "Ala de águila ratonera", en = "Buzzard Wing" }, drop = { 8207, 5430, 1809, 7376, 5982, 5429, 5428, 2931, 8299, 2831, 4694, 2580, 2830, 4693, 4695 }, pct = { [8207] = 50.4, [5430] = 40.4, [1809] = 40.1, [7376] = 40.0, [5982] = 39.4, [5429] = 38.2, [5428] = 37.8, [2931] = 35.9, [8299] = 35.5, [2831] = 34.5, [4694] = 34.0, [2580] = 33.5, [2830] = 32.9, [4693] = 32.4, [4695] = 31.8 }, o = "questie" }
  t[3405] = { name = { es = "Talismán de garra de cuervo", en = "Raven Claw Talisman" }, obj = { 2740 }, o = "questie" }
  t[3406] = { name = { es = "Cañón de pluma negra", en = "Black Feather Quill" }, obj = { 2739 }, o = "questie" }
  t[3407] = { name = { es = "Zafiro de cielo", en = "Sapphire of Sky" }, obj = { 2741 }, o = "questie" }
  t[3408] = { name = { es = "Runa de Nidal", en = "Rune of Nesting" }, obj = { 2742 }, o = "questie" }
  t[3409] = { name = { es = "Colmillo de Sable de Hielo", en = "Nightsaber Fang" }, drop = { 2042, 2033, 2034, 2043, 14430 }, pct = { [2042] = 4.3, [2033] = 21.0, [2034] = 21.0, [2043] = 21.0, [14430] = 21.0 }, seen = { 2042 }, o = "questie" }
  t[3411] = { name = { es = "Pluma de lechuza estrígida", en = "Strigid Owl Feather" }, drop = { 1995, 1996, 1997 }, pct = { [1995] = 17.6, [1996] = 35.0, [1997] = 35.0 }, seen = { 1995 }, o = "questie" }
  t[3412] = { name = { es = "Seda de araña Tejemadera", en = "Webwood Spider Silk" }, drop = { 1998, 1999, 2000, 2001, 266849, 272096 }, pct = { [1998] = 13.6, [1999] = 27.0, [2000] = 27.0, [2001] = 27.0 }, seen = { 1998 }, o = "questie" }
  t[3418] = { name = { es = "Cono inferi", en = "Fel Cone" }, obj = { 1673 }, o = "questie" }
  t[3421] = { name = { es = "Flores silvestres simples", en = "Simple Wildflowers" }, drop = { 1302, 1303 }, vendor = { 1302, 1303, 3014 }, o = "questie" }
  t[3466] = { name = { es = "Flujo fuerte", en = "Strong Flux" }, drop = { 3578, 9676, 11145 }, vendor = { 372, 790, 960, 989, 1148, 1286, 1448, 1456, 1690, 1694, 2225, 2381, 2393, 2682, 2683 }, o = "questie" }
  t[3470] = { name = { es = "Piedra de pulir férrea", en = "Rough Grinding Stone" }, o = "questie" }
  t[3476] = { name = { es = "Lengua de oso gris", en = "Gray Bear Tongue" }, drop = { 14280, 2351, 2354, 2356 }, pct = { [14280] = 100.0, [2351] = 80.0, [2354] = 80.0, [2356] = 80.0 }, o = "questie" }
  t[3477] = { name = { es = "Icor reptador", en = "Creeper Ichor" }, drop = { 2348, 2349, 2350, 14279 }, pct = { [2348] = 100.0, [2349] = 100.0, [2350] = 100.0, [14279] = 100.0 }, o = "questie" }
  t[3478] = { name = { es = "Piedra de pulir burda", en = "Coarse Grinding Stone" }, o = "questie" }
  t[3486] = { name = { es = "Piedra de pulir pesada", en = "Heavy Grinding Stone" }, o = "questie" }
  t[3496] = { name = { es = "Sangre de león montés", en = "Mountain Lion Blood" }, drop = { 2384, 2385, 2406, 2407 }, pct = { [2384] = 15.0, [2385] = 15.0, [2406] = 15.0, [2407] = 15.0 }, o = "questie" }
  t[3502] = { name = { es = "Flores de Morrobarro", en = "Mudsnout Blossoms" }, obj = { 1723 }, o = "questie" }
  t[3505] = { name = { es = "Sello de Alterac", en = "Alterac Signet Ring" }, drop = { 2242, 2243, 2245, 2246, 2247, 2319, 14221 }, pct = { [2242] = 80.0, [2243] = 80.0, [2245] = 80.0, [2246] = 80.0, [2247] = 80.0, [2319] = 80.0, [14221] = 80.0 }, o = "questie" }
  t[3509] = { name = { es = "Escama Dagaespinazo", en = "Daggerspine Scale" }, drop = { 2368, 2369, 2370, 2371, 14277 }, pct = { [2368] = 80.0, [2369] = 80.0, [2370] = 80.0, [2371] = 80.0, [14277] = 80.0 }, o = "questie" }
  t[3510] = { name = { es = "Ojo de aleta rasgado", en = "Torn Fin Eye" }, drop = { 2374, 2375, 2376, 2377, 14276 }, pct = { [2374] = 80.0, [2375] = 80.0, [2376] = 80.0, [2377] = 80.0, [14276] = 80.0 }, o = "questie" }
  t[3514] = { name = { es = "Calavera de Mor'Ladim", en = "Mor'Ladim's Skull" }, drop = { 522 }, pct = { [522] = 100.0 }, o = "questie" }
  t[3515] = { name = { es = "Bastón de Ataeric", en = "Ataeric's Staff" }, drop = { 2120 }, pct = { [2120] = 100.0 }, o = "questie" }
  t[3517] = { name = { es = "Barril de cerveza Machacacanillas", en = "Keg of Shindigger Stout" }, obj = { 1727 }, o = "questie" }
  t[3550] = { name = { es = "Cabeza de Targ", en = "Targ's Head" }, drop = { 2420 }, pct = { [2420] = 100.0 }, o = "questie" }
  t[3551] = { name = { es = "Cabeza de Muckrake", en = "Muckrake's Head" }, drop = { 2421 }, pct = { [2421] = 100.0 }, o = "questie" }
  t[3552] = { name = { es = "Cabeza de Glommus", en = "Glommus's Head" }, drop = { 2422 }, pct = { [2422] = 100.0 }, o = "questie" }
  t[3553] = { name = { es = "Cabeza de Jarra'thol", en = "Mug'thol's Head" }, drop = { 2257 }, pct = { [2257] = 100.0 }, o = "questie" }
  t[3554] = { name = { es = "Corona de Voluntad", en = "Crown of Will" }, drop = { 2257 }, pct = { [2257] = 100.0 }, o = "questie" }
  t[3564] = { name = { es = "Envío de hierro", en = "Shipment of Iron" }, obj = { 1736 }, o = "questie" }
  t[3575] = { name = { es = "Lingote de hierro", en = "Iron Bar" }, o = "questie" }
  t[3576] = { name = { es = "Lingote de estaño", en = "Tin Bar" }, o = "questie" }
  t[3577] = { name = { es = "Lingote de oro", en = "Gold Bar" }, obj = { 2849, 2850, 2852, 2855, 2857, 3714, 3715, 4095, 4096, 4149, 105570, 105578, 105579, 105581, 111095 }, o = "questie" }
  t[3601] = { name = { es = "Misiva de la Hermandad", en = "Syndicate Missive" }, drop = { 2240, 2241 }, pct = { [2240] = 33.0, [2241] = 33.0 }, o = "questie" }
  t[3608] = { name = { es = "Diseño: martillo de hierro poderoso", en = "Plans: Mighty Iron Hammer" }, drop = { 3, 48, 202, 203, 205, 206, 210, 212, 345, 429, 431, 433, 434, 435, 437 }, obj = { 2849, 2850, 2852, 2855, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297, 75298, 75299 }, o = "questie" }
  t[3609] = { name = { es = "Diseño: jubón de anillas de cobre", en = "Plans: Copper Chain Vest" }, obj = { 2039, 2844, 2847, 2849, 2850, 3714, 3715, 106319, 111095, 626752 }, o = "questie" }
  t[3610] = { name = { es = "Diseño: guanteletes de cobre con gemas", en = "Plans: Gemmed Copper Gauntlets" }, obj = { 2847, 2849, 2850, 3714, 3715, 75293, 106319, 111095 }, o = "questie" }
  t[3611] = { name = { es = "Diseño: botas de hierro verde", en = "Plans: Green Iron Boots" }, drop = { 3, 48, 202, 203, 205, 206, 210, 212, 215, 218, 315, 335, 345, 412, 429 }, obj = { 2849, 2850, 2852, 2855, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297, 75298, 75299 }, o = "questie" }
  t[3612] = { name = { es = "Diseño: guanteletes de hierro verde", en = "Plans: Green Iron Gauntlets" }, drop = { 3, 48, 202, 203, 205, 206, 210, 212, 345, 429, 431, 432, 433, 434, 435 }, obj = { 2849, 2850, 2852, 2855, 2857, 3714, 3715, 4095, 4096, 4149, 74447, 74448, 75295, 75296, 75297 }, o = "questie" }
  t[3613] = { name = { es = "Manos de Valdred", en = "Valdred's Hands" }, drop = { 2332 }, pct = { [2332] = 100.0 }, o = "questie" }
  t[3614] = { name = { es = "Pata de Yowler", en = "Yowler's Paw" }, drop = { 518 }, pct = { [518] = 100.0 }, o = "questie" }
  t[3615] = { name = { es = "Cabeza de Kurzen", en = "Kurzen's Head" }, drop = { 813 }, pct = { [813] = 100.0 }, o = "questie" }
  t[3616] = { name = { es = "Ojo de la mente", en = "Mind's Eye" }, drop = { 818 }, pct = { [818] = 100.0 }, o = "questie" }
  t[3617] = { name = { es = "Colgante de Sombras", en = "Pendant of Shadow" }, drop = { 397 }, pct = { [397] = 100.0 }, o = "questie" }
  t[3618] = { name = { es = "Cabeza de Engullidor", en = "Gobbler's Head" }, drop = { 1259 }, pct = { [1259] = 100.0 }, o = "questie" }
  t[3619] = { name = { es = "Tabaquera de Snellig", en = "Snellig's Snuffbox" }, drop = { 1159 }, pct = { [1159] = 100.0 }, o = "questie" }
  t[3621] = { name = { es = "Cabeza de Ivar", en = "Ivar's Head" }, drop = { 1971 }, pct = { [1971] = 100.0 }, o = "questie" }
  t[3622] = { name = { es = "Esencia de Latipesadilla", en = "Essence of Nightlash" }, drop = { 1983 }, pct = { [1983] = 100.0 }, o = "questie" }
  t[3623] = { name = { es = "Cabeza de Thule", en = "Thule's Head" }, drop = { 1947 }, pct = { [1947] = 100.0 }, o = "questie" }
  t[3625] = { name = { es = "Cabeza de Nek'rosh", en = "Nek'rosh's Head" }, drop = { 2091 }, pct = { [2091] = 100.0 }, o = "questie" }
  t[3626] = { name = { es = "Cabeza de Barón Vardus", en = "Head of Baron Vardus" }, drop = { 2306 }, pct = { [2306] = 100.0 }, o = "questie" }
  t[3627] = { name = { es = "Colmillo de Vagash", en = "Fang of Vagash" }, drop = { 1388 }, pct = { [1388] = 100.0 }, o = "questie" }
  t[3628] = { name = { es = "Mano de Dextren Tutor", en = "Hand of Dextren Ward" }, drop = { 1663 }, pct = { [1663] = 100.0 }, o = "questie" }
  t[3629] = { name = { es = "Anillo de la familia Mantoniebla", en = "Mistmantle Family Ring" }, drop = { 315 }, pct = { [315] = 100.0 }, o = "questie" }
  t[3630] = { name = { es = "Cabeza de Targorr", en = "Head of Targorr" }, drop = { 1696 }, pct = { [1696] = 100.0 }, o = "questie" }
  t[3631] = { name = { es = "Colmillo de Panzallena", en = "Bellygrub's Tusk" }, drop = { 345 }, pct = { [345] = 100.0 }, seen = { 345 }, o = "questie" }
  t[3632] = { name = { es = "Pata de Fangore", en = "Fangore's Paw" }, drop = { 703 }, pct = { [703] = 100.0 }, seen = { 703 }, o = "questie" }
  t[3633] = { name = { es = "Cabeza de Gath'Ilzogg", en = "Head of Gath'Ilzogg" }, drop = { 334 }, pct = { [334] = 100.0 }, seen = { 334 }, o = "questie" }
  t[3634] = { name = { es = "Cabeza de Grimson", en = "Head of Grimson" }, drop = { 1972 }, pct = { [1972] = 100.0 }, o = "questie" }
  t[3635] = { name = { es = "Garra de ojo de gusano", en = "Maggot Eye's Paw" }, drop = { 1753 }, pct = { [1753] = 100.0 }, o = "questie" }
  t[3636] = { name = { es = "Escama de Viejo Ojosombrío", en = "Scale of Old Murk-Eye" }, drop = { 391 }, pct = { [391] = 100.0 }, o = "questie" }
  t[3637] = { name = { es = "Cabeza de VanCleef", en = "Head of VanCleef" }, drop = { 639 }, pct = { [639] = 100.0 }, o = "questie" }
  t[3638] = { name = { es = "Espolón de Sarltooth", en = "Sarltooth's Talon" }, drop = { 1353 }, pct = { [1353] = 100.0 }, o = "questie" }
  t[3639] = { name = { es = "Oreja de Balgaras", en = "Ear of Balgaras" }, drop = { 1364 }, pct = { [1364] = 100.0 }, o = "questie" }
  t[3640] = { name = { es = "Cabeza de Furiahonda", en = "Head of Deepfury" }, drop = { 1666 }, pct = { [1666] = 100.0 }, o = "questie" }
  t[3657] = { name = { es = "Registro de Trabalomas", en = "Hillsbrad Town Registry" }, obj = { 1759 }, o = "questie" }
  t[3658] = { name = { es = "Escrito recuperado", en = "Recovered Tome" }, drop = { 2252, 2253, 2254, 2255, 2256, 2287, 2416 }, pct = { [2252] = 15.0, [2253] = 15.0, [2254] = 15.0, [2255] = 15.0, [2256] = 15.0, [2287] = 15.0, [2416] = 15.0 }, o = "questie" }
  t[3659] = { name = { es = "Libro de cuero desgastado", en = "Worn Leather Book" }, obj = { 1760, 556653 }, o = "questie" }
  t[3667] = { name = { es = "Carne de crocolisco tierna", en = "Tender Crocolisk Meat" }, drop = { 1082, 1084, 1087, 1150, 1151, 1152, 1400, 1417, 2089, 2635, 4341, 4342, 4343, 4344, 4345 }, o = "questie" }
  t[3672] = { name = { es = "Cabeza de Nagaz", en = "Head of Nagaz" }, drop = { 2320 }, pct = { [2320] = 100.0 }, o = "questie" }
  t[3678] = { name = { es = "Receta: chuleta de crocolisco", en = "Recipe: Crocolisk Steak" }, vendor = { 340 }, o = "questie" }
  t[3679] = { name = { es = "Receta: morcilla", en = "Recipe: Blood Sausage" }, vendor = { 340 }, o = "questie" }
  t[3680] = { name = { es = "Receta: sopa de aleta de múrloc", en = "Recipe: Murloc Fin Soup" }, vendor = { 340 }, o = "questie" }
  t[3681] = { name = { es = "Receta: potaje de crocolisco", en = "Recipe: Crocolisk Gumbo" }, vendor = { 340 }, o = "questie" }
  t[3682] = { name = { es = "Receta: tortilla con un sabor curioso", en = "Recipe: Curiously Tasty Omelet" }, vendor = { 340, 1148, 2821 }, o = "questie" }
  t[3683] = { name = { es = "Receta: pastel de araña pegajosa", en = "Recipe: Gooey Spider Cake" }, vendor = { 340 }, o = "questie" }
  t[3684] = { name = { es = "Tiara Perenolde", en = "Perenolde Tiara" }, drop = { 2417 }, pct = { [2417] = 100.0 }, o = "questie" }
  t[3685] = { name = { es = "Huevo de raptor", en = "Raptor Egg" }, drop = { 685, 686, 854, 855, 856, 1015, 1016, 1017, 1018, 1019, 1020, 1021, 1022, 1023, 1140 }, o = "questie" }
  t[3688] = { name = { es = "Óvalo de Petrosangre", en = "Bloodstone Oval" }, drop = { 2414 }, pct = { [2414] = 100.0 }, o = "questie" }
  t[3689] = { name = { es = "Canica de Petrosangre", en = "Bloodstone Marble" }, drop = { 2411 }, pct = { [2411] = 100.0 }, o = "questie" }
  t[3690] = { name = { es = "Fragmento de Petrosangre", en = "Bloodstone Shard" }, drop = { 2412 }, pct = { [2412] = 100.0 }, o = "questie" }
  t[3691] = { name = { es = "Cuña de Petrosangre", en = "Bloodstone Wedge" }, drop = { 2413 }, pct = { [2413] = 100.0 }, o = "questie" }
  t[3692] = { name = { es = "Calavera humana de Trabalomas", en = "Hillsbrad Human Skull" }, drop = { 232, 2244, 2260, 2261, 2264, 2265, 2266, 2267, 2268, 2269, 2270, 2305, 2335, 2360, 2387 }, pct = { [232] = 75.0, [2244] = 75.0, [2260] = 75.0, [2261] = 75.0, [2264] = 75.0, [2265] = 75.0, [2266] = 75.0, [2267] = 75.0, [2268] = 75.0, [2269] = 75.0, [2270] = 75.0, [2305] = 75.0, [2335] = 75.0, [2360] = 75.0, [2387] = 75.0 }, o = "questie" }
  t[3693] = { name = { es = "Espada de Humbert", en = "Humbert's Sword" }, drop = { 2344, 2345, 2346, 14275 }, pct = { [2344] = 8.0, [2345] = 8.0, [2346] = 8.0, [14275] = 8.0 }, o = "questie" }
  t[3703] = { name = { es = "Cerveza Costasur", en = "Southshore Stout" }, drop = { 2440 }, pct = { [2440] = 97.2 }, vendor = { 2366, 2388, 265346 }, o = "questie" }
  t[3704] = { name = { es = "Llave de hierro oxidada", en = "Rusted Iron Key" }, drop = { 2431 }, pct = { [2431] = 100.0 }, o = "questie" }
  t[3708] = { name = { es = "Vara de Helcular", en = "Helcular's Rod" }, drop = { 2248, 2249, 2250, 2251 }, pct = { [2248] = 6.0, [2249] = 6.0, [2250] = 6.0, [2251] = 6.0 }, o = "questie" }
  t[3712] = { name = { es = "Carne de tortuga", en = "Turtle Meat" }, drop = { 6369, 5432, 2505, 5431, 4399, 13599, 14123, 8213, 4398, 4400, 13896, 4396, 4397, 7977, 4143 }, pct = { [6369] = 42.8, [5432] = 41.6, [2505] = 41.2, [5431] = 41.1, [4399] = 40.9, [13599] = 40.6, [14123] = 38.9, [8213] = 38.1, [4398] = 36.8, [4400] = 36.8, [13896] = 35.5, [4396] = 34.5, [4397] = 34.1, [7977] = 32.6, [4143] = 31.6 }, o = "questie" }
  t[3713] = { name = { es = "Especias calmantes", en = "Soothing Spices" }, vendor = { 960, 989, 1148, 1286, 1456, 2225, 2381, 2393, 2397, 2664, 2810, 2821, 3027, 3085, 3367 }, o = "questie" }
  t[3714] = { name = { es = "Muestra de piedra desgastada", en = "Worn Stone Token" }, drop = { 2271, 2272, 2358, 2415, 2628 }, pct = { [2271] = 80.0, [2272] = 80.0, [2358] = 80.0, [2415] = 80.0, [2628] = 80.0 }, o = "questie" }
  t[3715] = { name = { es = "Brazales de Vínculo de Tierra", en = "Bracers of Earth Binding" }, drop = { 2359 }, pct = { [2359] = 80.0 }, o = "questie" }
  t[3716] = { name = { es = "Cabeza de múrloc", en = "Murloc Head" }, drop = { 2374, 2375, 2376, 2377, 14276 }, pct = { [2374] = 40.0, [2375] = 40.0, [2376] = 40.0, [2377] = 40.0, [14276] = 40.0 }, o = "questie" }
  t[3720] = { name = { es = "Piel de yeti", en = "Yeti Fur" }, drop = { 2248, 2249, 2251, 2452, 4504, 2250 }, pct = { [2248] = 30.0, [2249] = 30.0, [2251] = 30.0, [2452] = 30.0, [4504] = 30.0, [2250] = 25.0 }, o = "questie" }
  t[3730] = { name = { es = "Carne de oso grande", en = "Big Bear Meat" }, drop = { 2351, 2354, 2356, 3809, 3810, 3811, 7443, 7444, 7445, 10806, 12037, 12678, 14280, 271334 }, o = "questie" }
  t[3731] = { name = { es = "Carne de león", en = "Lion Meat" }, drop = { 2384, 2385, 2406, 2407, 3475, 5828, 12677 }, o = "questie" }
  t[3734] = { name = { es = "Receta: chuleta de oso grande", en = "Recipe: Big Bear Steak" }, vendor = { 3960, 12246 }, o = "questie" }
  t[3735] = { name = { es = "Receta: chuletas de león picantes", en = "Recipe: Hot Lion Chops" }, vendor = { 3489, 12245 }, o = "questie" }
  t[3818] = { name = { es = "Pálida", en = "Fadeleaf" }, drop = { 587, 588, 595, 678, 681, 682, 683, 684, 685, 686, 694, 698, 699, 701, 702 }, obj = { 2042, 2852, 2855, 2857, 4095, 4096, 4149, 75296, 75297, 75299, 75300, 105570, 105578, 105579, 105581 }, o = "questie" }
  t[3819] = { name = { es = "Invernalia", en = "Wintersbite" }, drop = { 764, 765, 766, 1081, 1812, 1813, 2250, 2251, 2252, 2253, 2254, 2256, 2287, 2655, 2656 }, obj = { 2044 }, o = "questie" }
  t[3820] = { name = { es = "Alga estranguladora", en = "Stranglekelp" }, obj = { 2045 }, o = "questie" }
  t[3821] = { name = { es = "Espina de oro", en = "Goldthorn" }, drop = { 92, 504, 588, 597, 660, 667, 669, 671, 672, 674, 675, 678, 679, 682, 684 }, obj = { 2046, 2852, 2855, 2857, 4095, 4096, 4149, 75296, 75297, 75299, 75300, 105570, 105578, 105579, 105581 }, o = "questie" }
  t[3823] = { name = { es = "Poción de invisibilidad inferior", en = "Lesser Invisibility Potion" }, o = "questie" }
  t[3824] = { name = { es = "Aceite de las Sombras", en = "Shadow Oil" }, o = "questie" }
  t[3827] = { name = { es = "Poción de maná", en = "Mana Potion" }, vendor = { 2380, 2480, 2812, 2848, 4899, 12245, 29537 }, o = "questie" }
  t[3829] = { name = { es = "Aceite escarchado", en = "Frost Oil" }, o = "questie" }
  t[3830] = { name = { es = "Receta: elixir de entereza inferior", en = "Recipe: Elixir of Lesser Fortitude" }, drop = { 92, 205, 212, 300, 314, 315, 429, 522, 533, 570, 587, 588, 597, 604, 671 }, obj = { 2852, 2855, 2857, 4095, 4096, 4149, 75296, 75297, 75299, 75300, 105570, 105578, 105579, 105581, 153462 }, o = "questie" }
  t[3831] = { name = { es = "Receta: elixir de sangre de trol", en = "Recipe: Troll's Blood Elixir" }, drop = { 92, 300, 314, 597, 660, 667, 669, 671, 674, 677, 679, 681, 684, 685, 686 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 153462 }, o = "questie" }
  t[3832] = { name = { es = "Receta: elixir de detección de invisibilidad inferior", en = "Recipe: Elixir of Detect Lesser Invisibility" }, drop = { 92, 315, 587, 588, 595, 597, 660, 667, 671, 672, 674, 678, 681, 684, 685 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 153462 }, o = "questie" }
  t[3838] = { name = { es = "Garra Faucesombrías", en = "Shadowmaw Claw" }, drop = { 684, 1713 }, pct = { [684] = 80.0, [1713] = 80.0 }, o = "questie" }
  t[3839] = { name = { es = "Colmillo de tigre prístino", en = "Pristine Tigress Fang" }, drop = { 772 }, pct = { [772] = 15.0 }, o = "questie" }
  t[3857] = { name = { es = "Carbón", en = "Coal" }, vendor = { 372, 790, 960, 989, 1148, 1286, 1456, 1690, 2225, 2381, 2393, 2810, 2821, 2844, 2847 }, o = "questie" }
  t[3858] = { name = { es = "Mineral de mitril", en = "Mithril Ore" }, drop = { 92, 193, 667, 672, 674, 676, 678, 679, 680, 687, 710, 730, 747, 750, 751 }, obj = { 2040, 2855, 2857, 4149, 105570, 105578, 105579, 105581, 123310, 131978, 131979, 150079, 153451, 153453, 153462 }, o = "questie" }
  t[3859] = { name = { es = "Lingote de acero", en = "Steel Bar" }, o = "questie" }
  t[3860] = { name = { es = "Lingote de mitril", en = "Mithril Bar" }, o = "questie" }
  t[3862] = { name = { es = "Tendón de gorila mayor", en = "Aged Gorilla Sinew" }, drop = { 1557 }, pct = { [1557] = 5.0 }, o = "questie" }
  t[3863] = { name = { es = "Pluma de acechador de la selva", en = "Jungle Stalker Feather" }, drop = { 687 }, pct = { [687] = 25.0 }, o = "questie" }
  t[3864] = { name = { es = "Citrino", en = "Citrine" }, obj = { 2714, 1734, 1735, 2040, 2047, 2855, 2857, 4149, 73939, 73941, 105570, 105578, 105579, 105581, 123309 }, o = "questie" }
  t[3866] = { name = { es = "Diseño: alfanje de jade", en = "Plans: Jade Serpentblade" }, drop = { 92, 205, 206, 210, 212, 412, 522, 533, 570, 587, 588, 595, 597, 604, 667 }, obj = { 2852, 2855, 2857, 4095, 4096, 4149, 75296, 75297, 75299, 75300, 105570, 105578, 105579, 105581, 153462 }, o = "questie" }
  t[3867] = { name = { es = "Diseño: destructor de hierro dorado", en = "Plans: Golden Iron Destroyer" }, drop = { 205, 206, 210, 300, 314, 412, 533, 587, 588, 597, 604, 660, 667, 671, 674 }, obj = { 2852, 2855, 2857, 4095, 4096, 4149, 75296, 75297, 75299, 75300, 105570, 105578, 105579, 105581, 153462 }, o = "questie" }
  t[3868] = { name = { es = "Diseño: hoja tigre de Escarcha", en = "Plans: Frost Tiger Blade" }, drop = { 92, 587, 588, 595, 597, 660, 667, 671, 672, 674, 678, 681, 682, 683, 684 }, obj = { 2714, 2855, 2857, 4149, 105570, 105578, 105579, 105581, 141979, 153451, 153462 }, o = "questie" }
  t[3869] = { name = { es = "Diseño: hacha creciente de las Sombras", en = "Plans: Shadow Crescent Axe" }, drop = { 92, 412, 595, 597, 660, 667, 671, 672, 674, 678, 681, 682, 683, 684, 685 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 141979, 142184, 153451, 153462 }, o = "questie" }
  t[3870] = { name = { es = "Diseño: hombreras de hierro verde", en = "Plans: Green Iron Shoulders" }, drop = { 92, 205, 206, 210, 212, 314, 315, 533, 570, 587, 595, 597, 660, 667, 677 }, obj = { 2852, 2855, 2857, 4095, 4096, 4149, 75296, 75297, 75299, 75300, 105570, 105578, 105579, 105581, 153462 }, o = "questie" }
  t[3871] = { name = { es = "Diseño: sobrehombros de escamas doradas", en = "Plans: Golden Scale Shoulders" }, drop = { 92, 334, 587, 595, 660, 667, 681, 682, 683, 685, 686, 702, 740, 767, 877 }, obj = { 2852, 2855, 2857, 4095, 4096, 4149, 74448, 75296, 75297, 75299, 75300, 105570, 105578, 105579, 105581 }, o = "questie" }
  t[3872] = { name = { es = "Diseño: leotardos de escamas de oro", en = "Plans: Golden Scale Leggings" }, drop = { 92, 205, 206, 210, 212, 429, 533, 570, 587, 588, 595, 597, 604, 667, 671 }, obj = { 2852, 2855, 2857, 4095, 4096, 4149, 75296, 75297, 75299, 75300, 105570, 105578, 105579, 105581, 153462 }, o = "questie" }
  t[3873] = { name = { es = "Diseño: coraza de escamas de oro", en = "Plans: Golden Scale Cuirass" }, drop = { 92, 315, 587, 588, 595, 597, 660, 667, 671, 674, 677, 681, 682, 683, 684 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 142184, 153462 }, o = "questie" }
  t[3874] = { name = { es = "Diseño: botas de acero pulido", en = "Plans: Polished Steel Boots" }, drop = { 92, 412, 587, 588, 595, 597, 660, 667, 671, 674, 680, 681, 682, 683, 684 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 153462 }, o = "questie" }
  t[3875] = { name = { es = "Diseño: botas de escamas de oro", en = "Plans: Golden Scale Boots" }, drop = { 597, 769, 1550, 1564, 2254, 2255, 2558, 2582, 2584, 2600, 2736, 4287, 4288, 4294, 4296 }, o = "questie" }
  t[3876] = { name = { es = "Colmillo de Bhag'thera", en = "Fang of Bhag'thera" }, drop = { 728 }, pct = { [728] = 100.0 }, o = "questie" }
  t[3877] = { name = { es = "Talón de Tethis", en = "Talon of Tethis" }, drop = { 730 }, pct = { [730] = 100.0 }, o = "questie" }
  t[3879] = { name = { es = "Garra de Sin'Dall", en = "Paw of Sin'Dall" }, drop = { 729 }, pct = { [729] = 100.0 }, o = "questie" }
  t[3880] = { name = { es = "Cabeza de Bangalash", en = "Head of Bangalash" }, drop = { 731 }, pct = { [731] = 100.0 }, o = "questie" }
  t[3897] = { name = { es = "Ojo de Dizzy", en = "Dizzy's Eye" }, drop = { 1561, 1562, 1563, 1564, 1565, 1653, 2546, 2548, 2549, 2550, 2551, 4505, 4506 }, pct = { [1561] = 10.0, [1562] = 10.0, [1563] = 10.0, [1564] = 10.0, [1565] = 10.0, [1653] = 10.0, [2546] = 10.0, [2548] = 10.0, [2549] = 10.0, [2550] = 10.0, [2551] = 10.0, [4505] = 10.0, [4506] = 10.0 }, o = "questie" }
  t[3900] = { name = { es = "Oporto Pupellyverbos", en = "Pupellyverbos Port" }, obj = { 2068 }, o = "questie" }
  t[3901] = { name = { es = "Colmillo Sangrapellejo", en = "Bloodscalp Tusk" }, drop = { 587, 588, 595, 597, 660, 671, 694, 697, 699, 701, 702 }, pct = { [587] = 37.0, [588] = 37.0, [595] = 37.0, [597] = 37.0, [660] = 37.0, [671] = 37.0, [694] = 37.0, [697] = 37.0, [699] = 37.0, [701] = 37.0, [702] = 37.0 }, o = "questie" }
  t[3904] = { name = { es = "Cabeza de Gan'zulah", en = "Gan'zulah's Head" }, drop = { 1061 }, pct = { [1061] = 100.0 }, o = "questie" }
  t[3905] = { name = { es = "Cabeza de Nezzliok", en = "Nezzliok's Head" }, drop = { 1062 }, pct = { [1062] = 100.0 }, o = "questie" }
  t[3906] = { name = { es = "Trofeo de Balia'mah", en = "Balia'mah Trophy" }, obj = { 2891 }, o = "questie" }
  t[3907] = { name = { es = "Trofeo Ziata'jai", en = "Ziata'jai Trophy" }, obj = { 2892 }, o = "questie" }
  t[3908] = { name = { es = "Trofeo Zul'Mamwe", en = "Zul'Mamwe Trophy" }, obj = { 2893 }, o = "questie" }
  t[3909] = { name = { es = "Armadura de Ana'thek rota", en = "Broken Armor of Ana'thek" }, drop = { 1059 }, pct = { [1059] = 100.0 }, o = "questie" }
  t[3910] = { name = { es = "Barril de tabaco", en = "Snuff" }, drop = { 1561, 1562, 1563, 1564, 2545, 1565, 1653, 2546, 2547, 2548, 2549, 2550, 2551, 4505, 4506 }, pct = { [1561] = 25.0, [1562] = 25.0, [1563] = 25.0, [1564] = 25.0, [2545] = 25.0, [1565] = 10.0, [1653] = 10.0, [2546] = 10.0, [2547] = 10.0, [2548] = 10.0, [2549] = 10.0, [2550] = 10.0, [2551] = 10.0, [4505] = 10.0, [4506] = 10.0 }, o = "questie" }
  t[3911] = { name = { es = "Fragmento azul pulsante", en = "Pulsing Blue Shard" }, drop = { 1551 }, pct = { [1551] = 80.0 }, o = "questie" }
  t[3913] = { name = { es = "Gema de almas llena", en = "Filled Soul Gem" }, drop = { 2530 }, o = "questie" }
  t[3915] = { name = { es = "Collar de huesos sangrientos", en = "Bloody Bone Necklace" }, drop = { 587, 588, 595, 597, 660, 671, 694, 697, 699, 701, 702 }, pct = { [587] = 17.0, [588] = 17.0, [595] = 17.0, [597] = 17.0, [660] = 17.0, [671] = 17.0, [694] = 17.0, [697] = 17.0, [699] = 17.0, [701] = 17.0, [702] = 17.0 }, o = "questie" }
  t[3916] = { name = { es = "Collar de hueso partido", en = "Split Bone Necklace" }, drop = { 667, 669, 670, 672, 696, 780, 781, 782, 783, 784, 1059 }, pct = { [667] = 10.0, [669] = 10.0, [670] = 10.0, [672] = 10.0, [696] = 10.0, [780] = 10.0, [781] = 10.0, [782] = 10.0, [783] = 10.0, [784] = 10.0, [1059] = 10.0 }, o = "questie" }
  t[3917] = { name = { es = "Cristal canto azul", en = "Singing Blue Crystal" }, drop = { 674, 675, 676, 677 }, pct = { [674] = 80.0, [675] = 80.0, [676] = 80.0, [677] = 80.0 }, o = "questie" }
  t[3918] = { name = { es = "Fragmento de cristal canto", en = "Singing Crystal Shard" }, drop = { 688, 689, 690, 1550, 1551 }, pct = { [688] = 80.0, [689] = 80.0, [690] = 80.0, [1550] = 80.0, [1551] = 80.0 }, o = "questie" }
  t[3919] = { name = { es = "Tripas de Velo de Bruma", en = "Mistvale Giblets" }, drop = { 1557 }, pct = { [1557] = 20.0 }, o = "questie" }
  t[3920] = { name = { es = "Cartas Velasangre", en = "Bloodsail Charts" }, obj = { 2086 }, o = "questie" }
  t[3921] = { name = { es = "Pedido Velasangre", en = "Bloodsail Orders" }, obj = { 2087 }, o = "questie" }
  t[3923] = { name = { es = "Brazales elementales de Agua", en = "Water Elemental Bracers" }, drop = { 691 }, pct = { [691] = 38.0 }, o = "questie" }
  t[3924] = { name = { es = "Pie deforme de Maury", en = "Maury's Clubbed Foot" }, drop = { 2535 }, pct = { [2535] = 100.0 }, o = "questie" }
  t[3925] = { name = { es = "Telescopio dorado de Jon-Jon", en = "Jon-Jon's Golden Spyglass" }, drop = { 2536 }, pct = { [2536] = 100.0 }, o = "questie" }
  t[3926] = { name = { es = "Anillo enorme de Chucky", en = "Chucky's Huge Ring" }, drop = { 2537 }, pct = { [2537] = 100.0 }, o = "questie" }
  t[3930] = { name = { es = "Llave de Maury", en = "Maury's Key" }, drop = { 680, 723, 679, 678, 710, 709 }, pct = { [680] = 40.0, [723] = 30.0, [679] = 24.0, [678] = 22.0, [710] = 20.0, [709] = 12.0 }, o = "questie" }
  t[3932] = { name = { es = "Cofre de Smotts", en = "Smotts' Chest" }, drop = { 1492 }, pct = { [1492] = 100.0 }, o = "questie" }
  t[3935] = { name = { es = "Alfanje de Smotts", en = "Smotts' Cutlass" }, drop = { 1494 }, pct = { [1494] = 100.0 }, o = "questie" }
  t[4016] = { name = { es = "Mezcla de Zanzil", en = "Zanzil's Mixture" }, drop = { 2530, 1488, 1489, 1490, 1491, 2534, 2536, 2537, 2535 }, pct = { [2530] = 43.0, [1488] = 33.0, [1489] = 33.0, [1490] = 33.0, [1491] = 33.0, [2534] = 33.0, [2536] = 33.0, [2537] = 33.0, [2535] = 25.6 }, o = "questie" }
  t[4027] = { name = { es = "Hoja de Catelyn", en = "Catelyn's Blade" }, drop = { 2545 }, pct = { [2545] = 100.0 }, o = "questie" }
  t[4029] = { name = { es = "Junco akiris", en = "Akiris Reed" }, drop = { 1907 }, pct = { [1907] = 30.0 }, o = "questie" }
  t[4034] = { name = { es = "Piedra de las Mareas", en = "Stone of the Tides" }, drop = { 2624 }, pct = { [2624] = 100.0 }, o = "questie" }
  t[4053] = { name = { es = "Piel de crocolisco de río grande", en = "Large River Crocolisk Skin" }, drop = { 1150 }, pct = { [1150] = 34.0 }, o = "questie" }
  t[4094] = { name = { es = "Fragmento de tablilla", en = "Tablet Shard" }, obj = { 58, 179426 }, o = "questie" }
  t[4096] = { name = { es = "Pelo de gorila burdo", en = "Coarse Gorilla Hair" }, drop = { 1108, 1114, 1557, 1558, 2521, 5260, 5262, 6514, 14491 }, o = "questie" }
  t[4103] = { name = { es = "Llave de grillete", en = "Shackle Key" }, drop = { 1559 }, pct = { [1559] = 100.0 }, o = "questie" }
  t[4104] = { name = { es = "Piel de crocolisco Quijaforte", en = "Snapjaw Crocolisk Skin" }, drop = { 1152 }, pct = { [1152] = 30.0 }, o = "questie" }
  t[4105] = { name = { es = "Piel de crocolisco viejo", en = "Elder Crocolisk Skin" }, drop = { 2635 }, pct = { [2635] = 100.0 }, o = "questie" }
  t[4106] = { name = { es = "Cristal caído", en = "Tumbled Crystal" }, drop = { 1096 }, pct = { [1096] = 52.0 }, o = "questie" }
  t[4231] = { name = { es = "Pellejo ligero curado", en = "Cured Light Hide" }, o = "questie" }
  t[4232] = { name = { es = "Pellejo fino", en = "Medium Hide" }, drop = { 898, 205, 213, 3247, 5834 }, pct = { [898] = 20.0, [205] = 16.7, [213] = 5.0 }, seen = { 898, 205, 213 }, obj = { 2847, 2849, 2850, 2852, 2855, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297, 75298 }, o = "questie" }
  t[4233] = { name = { es = "Pellejo medio curado", en = "Cured Medium Hide" }, o = "questie" }
  t[4234] = { name = { es = "Cuero pesado", en = "Heavy Leather" }, drop = { 205, 533 }, pct = { [205] = 16.7, [533] = 14.3 }, seen = { 205, 533 }, vendor = { 14846 }, o = "questie" }
  t[4235] = { name = { es = "Pellejo pesado", en = "Heavy Hide" }, obj = { 2849, 2850, 2852, 2855, 2857, 3714, 3715, 4095, 4096, 4149, 74447, 74448, 75295, 75296, 75297 }, o = "questie" }
  t[4236] = { name = { es = "Pellejo pesado curado", en = "Cured Heavy Hide" }, o = "questie" }
  t[4243] = { name = { es = "Túnica de cuero refinado", en = "Fine Leather Tunic" }, o = "questie" }
  t[4246] = { name = { es = "Cinturón de cuero refinado", en = "Fine Leather Belt" }, o = "questie" }
  t[4253] = { name = { es = "Guantes de cuero fortalecido", en = "Toughened Leather Gloves" }, o = "questie" }
  t[4255] = { name = { es = "Armadura de cuero verde", en = "Green Leather Armor" }, o = "questie" }
  t[4265] = { name = { es = "Complemento pesado para armadura", en = "Heavy Armor Kit" }, drop = { 6908 }, pct = { [6908] = 13.7 }, o = "questie" }
  t[4278] = { name = { es = "Mineral de Petrosangre inferior", en = "Lesser Bloodstone Ore" }, obj = { 2653 }, o = "questie" }
  t[4289] = { name = { es = "Sal", en = "Salt" }, vendor = { 66, 777, 843, 960, 989, 1148, 1250, 1286, 1456, 1465, 1692, 2118, 2225, 2381, 2393 }, o = "questie" }
  t[4291] = { name = { es = "Hilo de seda", en = "Silken Thread" }, vendor = { 960, 989, 1148, 1286, 1347, 1454, 1456, 1474, 1672, 2225, 2381, 2393, 2394, 2668, 2669 }, o = "questie" }
  t[4293] = { name = { es = "Patrón: jubón de cuero de montañero", en = "Pattern: Hillman's Leather Vest" }, drop = { 36, 48, 95, 98, 114, 115, 121, 122, 123, 124, 126, 127, 154, 157, 171 }, obj = { 2039, 2847, 2849, 2850, 2852, 2855, 3642, 3714, 3715, 4095, 4096, 74447, 74448, 75293, 75295 }, o = "questie" }
  t[4294] = { name = { es = "Patrón: cinturón de montañero", en = "Pattern: Hillman's Belt" }, drop = { 3, 48, 122, 124, 127, 202, 203, 205, 206, 212, 213, 215, 217, 218, 422 }, obj = { 2847, 2849, 2850, 2852, 2855, 3642, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297 }, o = "questie" }
  t[4296] = { name = { es = "Patrón: hombreras de cuero oscuro", en = "Pattern: Dark Leather Shoulders" }, drop = { 3, 48, 202, 203, 205, 206, 210, 212, 215, 429, 432, 433, 434, 435, 436 }, obj = { 2714, 2849, 2850, 2852, 2855, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297, 75298 }, o = "questie" }
  t[4297] = { name = { es = "Patrón: guantes barbáricos", en = "Pattern: Barbaric Gloves" }, drop = { 48, 202, 203, 205, 206, 210, 212, 215, 218, 429, 436, 437, 522, 531, 533 }, obj = { 2849, 2850, 2852, 2855, 2857, 3714, 3715, 4095, 4096, 4149, 74447, 74448, 75295, 75296, 75297 }, o = "questie" }
  t[4298] = { name = { es = "Patrón: cinturón de guardián", en = "Pattern: Guardian Belt" }, drop = { 210, 587, 604, 667, 681, 694, 697, 702, 787, 937, 938, 940, 941, 942, 1023 }, obj = { 2852, 2855, 2857, 4095, 4096, 4149, 75296, 75297, 75299, 75300, 105570, 105578, 105579, 105581, 153462 }, o = "questie" }
  t[4299] = { name = { es = "Patrón: armadura de guardián", en = "Pattern: Guardian Armor" }, drop = { 92, 205, 206, 210, 212, 314, 534, 570, 587, 588, 595, 604, 660, 667, 671 }, obj = { 2852, 2855, 2857, 4095, 4096, 4149, 75296, 75297, 75299, 75300, 105570, 105578, 105579, 105581, 153462 }, o = "questie" }
  t[4300] = { name = { es = "Patrón: brazales de cuero de guardián", en = "Pattern: Guardian Leather Bracers" }, drop = { 92, 587, 588, 597, 660, 667, 671, 674, 679, 681, 682, 683, 684, 685, 686 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 141979, 153462 }, o = "questie" }
  t[4301] = { name = { es = "Patrón: cinturón barbárico", en = "Pattern: Barbaric Belt" }, drop = { 684, 689, 1490, 1562, 2246, 2255, 2256, 2562, 2566, 2569, 2591, 2651, 2739, 2850, 2852 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 141979, 153451, 153462 }, o = "questie" }
  t[4304] = { name = { es = "Cuero grueso", en = "Thick Leather" }, vendor = { 14846 }, o = "questie" }
  t[4305] = { name = { es = "Madeja de paño de seda", en = "Bolt of Silk Cloth" }, drop = { 2604, 2850 }, obj = { 2852, 2855, 2857, 4095, 4096, 4149, 75296, 75297, 75299, 75300, 105570, 105578, 105579, 105581, 131978 }, o = "questie" }
  t[4306] = { name = { es = "Paño de seda", en = "Silk Cloth" }, drop = { 433, 202, 1270 }, pct = { [433] = 11.1, [202] = 1.5 }, seen = { 433, 202, 1270 }, obj = { 2714, 2849, 2850, 2852, 2855, 2857, 3702, 3703, 3714, 3715, 4095, 4096, 4149, 19021, 74447 }, o = "questie" }
  t[4320] = { name = { es = "Botas de seda de araña", en = "Spidersilk Boots" }, o = "questie" }
  t[4337] = { name = { es = "Seda de araña espesa", en = "Thick Spider's Silk" }, drop = { 769, 858, 1821, 1822, 1824, 2563, 2565, 2686, 2707, 4376, 4377, 4378, 4379, 4380, 4411 }, o = "questie" }
  t[4338] = { name = { es = "Tela de paño mágico", en = "Mageweave Cloth" }, obj = { 2714, 2855, 2857, 4149, 105570, 105578, 105579, 105581, 128308, 128403, 131978, 131979, 141596, 153451, 153453 }, o = "questie" }
  t[4339] = { name = { es = "Madeja de tejido mágico", en = "Bolt of Mageweave" }, drop = { 2850, 14479 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 153451, 153453, 153464, 153469 }, o = "questie" }
  t[4340] = { name = { es = "Tinte gris", en = "Gray Dye" }, vendor = { 989, 1148, 1286, 1347, 1454, 1474, 1672, 2225, 2394, 2668, 2669, 2670, 2672, 2697, 2698 }, o = "questie" }
  t[4341] = { name = { es = "Tinte amarillo", en = "Yellow Dye" }, vendor = { 989, 1148, 1286, 1347, 1454, 1474, 1672, 2225, 2394, 2668, 2669, 2670, 2672, 2697, 2698 }, o = "questie" }
  t[4342] = { name = { es = "Tinte morado", en = "Purple Dye" }, vendor = { 989, 1148, 1286, 1347, 1454, 1474, 1672, 2225, 2394, 2668, 2669, 2670, 2672, 2697, 2698 }, o = "questie" }
  t[4345] = { name = { es = "Patrón: botas de lana roja", en = "Pattern: Red Woolen Boots" }, drop = { 3, 36, 48, 95, 98, 114, 115, 121, 122, 123, 124, 126, 127, 154, 157 }, obj = { 2847, 2849, 2850, 3642, 3714, 3715, 74447, 74448, 75293, 75295, 75298, 106319, 111095, 152608, 152618 }, o = "questie" }
  t[4346] = { name = { es = "Patrón: capa de lana pesada", en = "Pattern: Heavy Woolen Cloak" }, drop = { 3, 36, 48, 95, 98, 114, 115, 121, 122, 123, 124, 126, 127, 154, 157 }, obj = { 2039, 2847, 2849, 2850, 2852, 2855, 3642, 3660, 3702, 3703, 3714, 3715, 4095, 4096, 74447 }, o = "questie" }
  t[4347] = { name = { es = "Patrón: hombreras de lana reforzada", en = "Pattern: Reinforced Woolen Shoulders" }, drop = { 3, 48, 121, 122, 154, 171, 202, 203, 205, 206, 212, 213, 215, 217, 218 }, obj = { 2847, 2849, 2850, 2852, 2855, 3642, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297 }, o = "questie" }
  t[4348] = { name = { es = "Patrón: guantes Fénix", en = "Pattern: Phoenix Gloves" }, drop = { 3, 48, 115, 121, 122, 124, 127, 154, 171, 202, 203, 205, 206, 210, 212 }, obj = { 2847, 2849, 2850, 2852, 2855, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297, 75298 }, o = "questie" }
  t[4349] = { name = { es = "Patrón: pantalones Fénix", en = "Pattern: Phoenix Pants" }, drop = { 3, 48, 98, 122, 127, 154, 202, 203, 205, 206, 210, 212, 213, 215, 217 }, obj = { 2847, 2849, 2850, 2852, 2855, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297, 75298 }, o = "questie" }
  t[4350] = { name = { es = "Patrón: zapatillas de seda de araña", en = "Pattern: Spider Silk Slippers" }, drop = { 3, 48, 202, 203, 205, 206, 210, 212, 314, 315, 397, 429, 432, 433, 434 }, obj = { 2849, 2850, 2852, 2855, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297, 75298, 75299 }, o = "questie" }
  t[4351] = { name = { es = "Patrón: caperuza de las Sombras", en = "Pattern: Shadow Hood" }, drop = { 92, 533, 671, 682, 685, 689, 694, 702, 741, 760, 772, 856, 858, 898, 939 }, obj = { 2852, 2855, 2857, 4095, 4096, 4149, 75296, 75297, 75299, 75300, 105570, 105578, 105579, 105581, 153462 }, o = "questie" }
  t[4352] = { name = { es = "Patrón: botas del Encantador", en = "Pattern: Boots of the Enchanter" }, drop = { 92, 205, 206, 210, 212, 300, 314, 429, 533, 570, 587, 588, 595, 597, 604 }, obj = { 2852, 2855, 2857, 4095, 4096, 4149, 75296, 75297, 75299, 75300, 105570, 105578, 105579, 105581, 153462 }, o = "questie" }
  t[4353] = { name = { es = "Patrón: cinturón de araña", en = "Pattern: Spider Belt" }, drop = { 92, 412, 587, 597, 660, 667, 669, 671, 672, 674, 679, 681, 682, 683, 684 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 153462 }, o = "questie" }
  t[4354] = { name = { es = "Patrón: camisa de seda morada viva", en = "Pattern: Rich Purple Silk Shirt" }, drop = { 92, 674, 686, 691, 736, 766, 877, 1490, 2555, 2557, 2561, 2578, 2588, 2595, 2726 }, obj = { 153462 }, o = "questie" }
  t[4355] = { name = { es = "Patrón: capa helada", en = "Pattern: Icy Cloak" }, vendor = { 2381, 6567 }, o = "questie" }
  t[4356] = { name = { es = "Patrón: cinturón de estrella", en = "Pattern: Star Belt" }, drop = { 667, 685, 710, 767, 1082, 2541, 2556, 2893, 4287, 4291, 4292, 4295, 4296, 4299, 4300 }, o = "questie" }
  t[4357] = { name = { es = "Pólvora férrea", en = "Rough Blasting Powder" }, drop = { 9676 }, vendor = { 4453, 14337, 242498, 254695, 260565 }, o = "questie" }
  t[4359] = { name = { es = "Un puñado de tornillos de cobre", en = "Handful of Copper Bolts" }, drop = { 114, 36, 115, 171, 458, 480, 517, 573, 589, 590, 622, 641, 642, 1731, 2520 }, pct = { [114] = 3.4 }, seen = { 114 }, obj = { 19019, 19020 }, o = "questie" }
  t[4360] = { name = { es = "Bomba de cobre férrea", en = "Rough Copper Bomb" }, o = "questie" }
  t[4361] = { name = { es = "Tubo de cobre", en = "Copper Tube" }, drop = { 36, 114, 115, 127, 171, 458, 480, 573, 589, 590, 622, 641, 657, 2520, 3283 }, obj = { 19019, 19020 }, vendor = { 4453, 260565 }, o = "questie" }
  t[4363] = { name = { es = "Modulador de cobre", en = "Copper Modulator" }, drop = { 114, 6230, 6227, 4074, 4073, 3993, 6226, 6234, 573, 6233, 115, 6232, 6225, 3992, 4070 }, pct = { [114] = 1.7, [6230] = 3.3, [6227] = 3.1, [4074] = 3.1, [4073] = 3.0, [3993] = 2.9, [6226] = 2.7, [6234] = 2.6, [573] = 2.6, [6233] = 2.6, [115] = 2.4, [6232] = 2.4, [6225] = 2.2, [3992] = 2.1, [4070] = 1.8 }, seen = { 114 }, obj = { 19019, 19020 }, vendor = { 4453, 260565 }, o = "questie" }
  t[4364] = { name = { es = "Pólvora burda", en = "Coarse Blasting Powder" }, drop = { 127, 171, 458, 517, 550, 589, 590, 622, 641, 642, 657, 1731, 2520, 3283, 3286 }, obj = { 19019, 19020 }, vendor = { 4453, 14337, 242498, 254695, 260565 }, o = "questie" }
  t[4368] = { name = { es = "Gafas de tigre volador", en = "Flying Tiger Goggles" }, o = "questie" }
end bloque() end
do local function bloque()
  t[4371] = { name = { es = "Tubo de bronce", en = "Bronze Tube" }, drop = { 6229 }, obj = { 19019, 19020 }, vendor = { 1448, 1694, 2682, 2683, 2684, 2685, 2687, 2688, 3133, 3413, 3495, 4587, 5175, 5519, 6730 }, o = "questie" }
  t[4375] = { name = { es = "Cacharros zumbones de bronce", en = "Whirring Bronze Gizmo" }, drop = { 615, 1834, 2447, 2595, 4855 }, o = "questie" }
  t[4377] = { name = { es = "Pólvora pesada", en = "Heavy Blasting Powder" }, drop = { 677, 1097, 2369, 3374, 3375, 3376, 3377, 3378, 3392, 3713, 3721, 3993, 4073, 4074, 4260 }, obj = { 19019, 19020 }, o = "questie" }
  t[4380] = { name = { es = "Bomba de bronce grande", en = "Big Bronze Bomb" }, o = "questie" }
  t[4382] = { name = { es = "Marco de bronce", en = "Bronze Framework" }, drop = { 677, 1097, 1492, 2674, 2676, 3374, 3375, 3376, 3377, 3378, 3392, 3993, 4073, 4074, 4260 }, obj = { 19019, 19020 }, vendor = { 4453, 260565 }, o = "questie" }
  t[4384] = { name = { es = "Oveja explosiva", en = "Explosive Sheep" }, vendor = { 789 }, o = "questie" }
  t[4385] = { name = { es = "Gafas tintadas de verde", en = "Green Tinted Goggles" }, o = "questie" }
  t[4387] = { name = { es = "Tornapunta de hierro", en = "Iron Strut" }, drop = { 677, 1097, 2674, 2676, 4260 }, o = "questie" }
  t[4389] = { name = { es = "Girocronátomo", en = "Gyrochronatom" }, vendor = { 1448, 1694, 2682, 2683, 2684, 2685, 2687, 3133, 3413, 3495, 4587, 5175, 5519, 6730, 6777 }, o = "questie" }
  t[4394] = { name = { es = "Bomba de hierro grande", en = "Big Iron Bomb" }, o = "questie" }
  t[4397] = { name = { es = "Aparato de invisibilidad gnómico", en = "Gnomish Cloaking Device" }, o = "questie" }
  t[4399] = { name = { es = "Pila de madera", en = "Wooden Stock" }, drop = { 9676 }, vendor = { 960, 989, 1148, 1286, 1448, 1456, 1694, 2225, 2381, 2393, 2682, 2683, 2684, 2685, 2687 }, o = "questie" }
  t[4400] = { name = { es = "Surtido pesado", en = "Heavy Stock" }, drop = { 9676 }, vendor = { 960, 989, 1148, 1286, 1448, 1456, 1694, 2225, 2381, 2393, 2682, 2683, 2684, 2685, 2687 }, o = "questie" }
  t[4402] = { name = { es = "Glándula de llamas pequeña", en = "Small Flame Sac" }, drop = { 335, 740, 741, 1042, 1043, 1044, 1063, 1069, 2447, 2725, 2726, 3815, 4016, 4017, 4066 }, o = "questie" }
  t[4404] = { name = { es = "Contacto de plata", en = "Silver Contact" }, drop = { 9676 }, vendor = { 4453, 260565 }, o = "questie" }
  t[4405] = { name = { es = "Mira rudimentaria", en = "Crude Scope" }, drop = { 458, 513, 589, 590, 622, 1731, 3374, 3375, 3947, 4418, 6206, 6222, 6329, 7603, 7849 }, obj = { 19019, 19020 }, o = "questie" }
  t[4407] = { name = { es = "Mira de precisión", en = "Accurate Scope" }, o = "questie" }
  t[4408] = { name = { es = "Esquema: ardilla mecánica", en = "Schematic: Mechanical Squirrel" }, obj = { 2847, 2849, 2850, 3714, 3715, 75293, 106319, 111095 }, o = "questie" }
  t[4409] = { name = { es = "Esquema: carga de seforio pequeña", en = "Schematic: Small Seaforium Charge" }, drop = { 441, 3, 36, 48, 95, 98, 114, 115, 121, 122, 123, 124, 127, 154, 157 }, pct = { [441] = 2.8 }, seen = { 441 }, obj = { 2847, 2849, 2850, 2852, 2855, 3714, 3715, 4095, 4096, 74447, 74448, 75293, 75295, 75296, 75297 }, o = "questie" }
  t[4410] = { name = { es = "Esquema: gafas de las Sombras", en = "Schematic: Shadow Goggles" }, drop = { 3, 48, 98, 115, 121, 122, 124, 154, 202, 203, 205, 206, 210, 212, 213 }, obj = { 2847, 2849, 2850, 2852, 2855, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297, 75298 }, o = "questie" }
  t[4411] = { name = { es = "Esquema: deflector de llamas", en = "Schematic: Flame Deflector" }, drop = { 7800 }, o = "questie" }
  t[4412] = { name = { es = "Esquema: rifle de vista lunar", en = "Schematic: Moonsight Rifle" }, drop = { 3, 48, 202, 203, 205, 206, 210, 212, 314, 345, 429, 431, 433, 434, 435 }, obj = { 2849, 2850, 2852, 2855, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297, 75298, 75299 }, o = "questie" }
  t[4413] = { name = { es = "Esquema: rayo descombolulador", en = "Schematic: Discombobulator Ray" }, drop = { 7800 }, o = "questie" }
  t[4414] = { name = { es = "Esquema: mortero de bronce portátil", en = "Schematic: Portable Bronze Mortar" }, drop = { 92, 205, 206, 210, 212, 412, 533, 587, 588, 595, 597, 604, 667, 671, 674 }, obj = { 2852, 2855, 2857, 4095, 4096, 4149, 75296, 75297, 75299, 75300, 105570, 105578, 105579, 105581, 153462 }, o = "questie" }
  t[4415] = { name = { es = "Esquema: monóculo de artesano", en = "Schematic: Craftsman's Monocle" }, drop = { 772, 861, 1907, 2243, 2253, 2287, 2408, 2558, 2562, 2570, 2571, 2585, 2589, 2657, 2740 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 141979, 153462 }, o = "questie" }
  t[4416] = { name = { es = "Esquema: mina terrestre goblin", en = "Schematic: Goblin Land Mine" }, drop = { 92, 587, 588, 595, 597, 660, 667, 671, 674, 677, 678, 679, 682, 683, 684 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 153462 }, o = "questie" }
  t[4417] = { name = { es = "Esquema: carga de seforio grande", en = "Schematic: Large Seaforium Charge" }, drop = { 92, 587, 595, 597, 660, 667, 671, 674, 676, 678, 681, 682, 683, 684, 686 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 153451, 153462 }, o = "questie" }
  t[4435] = { name = { es = "Mota de Myzrael", en = "Mote of Myzrael" }, drop = { 2572, 2573, 2574 }, pct = { [2572] = 50.0, [2573] = 50.0, [2574] = 50.0 }, o = "questie" }
  t[4440] = { name = { es = "Sigilo de Strom", en = "Sigil of Strom" }, drop = { 2590, 2588, 2591 }, pct = { [2590] = 3.0, [2588] = 2.0, [2591] = 2.0 }, o = "questie" }
  t[4450] = { name = { es = "Fragmento de sigilo", en = "Sigil Fragment" }, drop = { 2583, 2584, 2585 }, pct = { [2583] = 80.0, [2584] = 80.0, [2585] = 80.0 }, o = "questie" }
  t[4458] = { name = { es = "Sigilo de Arathor", en = "Sigil of Arathor" }, drop = { 2612 }, pct = { [2612] = 100.0 }, o = "questie" }
  t[4461] = { name = { es = "Pellejo de raptor", en = "Raptor Hide" }, drop = { 685, 686, 687, 730, 854, 855, 856, 1140, 1353, 2559, 2560, 2561, 4351, 4352, 4355 }, o = "questie" }
  t[4466] = { name = { es = "Sigilo de Aterratrols", en = "Sigil of Trollbane" }, drop = { 2607 }, pct = { [2607] = 100.0 }, o = "questie" }
  t[4469] = { name = { es = "Vara de Orden", en = "Rod of Order" }, drop = { 2611 }, pct = { [2611] = 100.0 }, o = "questie" }
  t[4470] = { name = { es = "Madera simple", en = "Simple Wood" }, obj = { 3076 }, vendor = { 151, 227, 491, 734, 791, 1149, 1250, 1285, 1318, 1448, 1452, 1650, 1682, 1685, 1691 }, o = "questie" }
  t[4471] = { name = { es = "Sílex y Yesca", en = "Flint and Tinder" }, drop = { 8386 }, obj = { 3076 }, vendor = { 151, 227, 491, 734, 791, 1149, 1250, 1285, 1448, 1452, 1682, 1685, 1691, 2084, 2134 }, o = "questie" }
  t[4473] = { name = { es = "Grilletes de Eldritch", en = "Eldritch Shackles" }, drop = { 2755 }, pct = { [2755] = 100.0 }, o = "questie" }
  t[4479] = { name = { es = "Talismán ardiente", en = "Burning Charm" }, drop = { 2760, 2574, 2573, 2572 }, pct = { [2760] = 34.3, [2574] = 0.6, [2573] = 0.6, [2572] = 0.6 }, o = "questie" }
  t[4480] = { name = { es = "Talismán del trueno", en = "Thundering Charm" }, drop = { 2762, 2573, 2572, 2574 }, pct = { [2762] = 39.0, [2573] = 0.6, [2572] = 0.5, [2574] = 0.5 }, o = "questie" }
  t[4481] = { name = { es = "Talismán blasonado", en = "Cresting Charm" }, drop = { 2761, 2574, 2573, 2572 }, pct = { [2761] = 32.1, [2574] = 0.6, [2573] = 0.6, [2572] = 0.5 }, o = "questie" }
  t[4482] = { name = { es = "Carpeta sellada", en = "Sealed Folder" }, drop = { 2714 }, pct = { [2714] = 100.0 }, obj = { 2714 }, o = "questie" }
  t[4483] = { name = { es = "Llave ardiente", en = "Burning Key" }, obj = { 2689 }, o = "questie" }
  t[4484] = { name = { es = "Llave emblemática", en = "Cresting Key" }, obj = { 2691 }, o = "questie" }
  t[4485] = { name = { es = "Llave del trueno", en = "Thundering Key" }, obj = { 2690 }, o = "questie" }
  t[4487] = { name = { es = "Cartas de navegación de la doncella", en = "Maiden's Folly Charts" }, obj = { 2707 }, o = "questie" }
  t[4488] = { name = { es = "Carta de navegación del Espíritu de Argénteos", en = "Spirit of Silverpine Charts" }, obj = { 2708 }, o = "questie" }
  t[4489] = { name = { es = "Cuaderno de bitácora de la doncella", en = "Maiden's Folly Log" }, obj = { 2709 }, o = "questie" }
  t[4490] = { name = { es = "Bitácora del Espíritu de Argénteos", en = "Spirit of Silverpine Log" }, obj = { 2710 }, o = "questie" }
  t[4492] = { name = { es = "Gema élfica", en = "Elven Gem" }, obj = { 2712 }, o = "questie" }
  t[4495] = { name = { es = "Amuleto de Petrosangre", en = "Bloodstone Amulet" }, drop = { 2587, 2589, 2586, 267065 }, pct = { [2587] = 38.0, [2589] = 38.0, [2586] = 28.0 }, o = "questie" }
  t[4503] = { name = { es = "Colmillo Secacorteza", en = "Witherbark Tusk" }, drop = { 2552, 2554, 2556, 2555, 2553, 2557, 2558, 2605 }, pct = { [2552] = 37.0, [2554] = 37.0, [2556] = 28.0, [2555] = 25.0, [2553] = 13.0, [2557] = 13.0, [2558] = 13.0, [2605] = 13.0 }, o = "questie" }
  t[4506] = { name = { es = "Insignia de Stromgarde", en = "Stromgarde Badge" }, drop = { 2588, 2590, 2591 }, pct = { [2588] = 80.0, [2590] = 80.0, [2591] = 80.0 }, o = "questie" }
  t[4510] = { name = { es = "Orbe de Petrosangre contaminado", en = "Befouled Bloodstone Orb" }, drop = { 2783 }, pct = { [2783] = 100.0 }, o = "questie" }
  t[4512] = { name = { es = "Ojo de raptor de tierra alta", en = "Highland Raptor Eye" }, drop = { 2559, 2560 }, pct = { [2559] = 33.0, [2560] = 33.0 }, o = "questie" }
  t[4513] = { name = { es = "Corazón de raptor", en = "Raptor Heart" }, drop = { 2561 }, pct = { [2561] = 33.0 }, o = "questie" }
  t[4515] = { name = { es = "Cabeza de Marez", en = "Marez's Head" }, drop = { 2783 }, pct = { [2783] = 100.0 }, o = "questie" }
  t[4516] = { name = { es = "Cabeza de Otto", en = "Otto's Head" }, drop = { 2599 }, pct = { [2599] = 100.0 }, o = "questie" }
  t[4517] = { name = { es = "Cabeza de Cresta de Halcón", en = "Falconcrest's Head" }, drop = { 2597 }, pct = { [2597] = 100.0 }, o = "questie" }
  t[4518] = { name = { es = "Fragmento de pergamino roto", en = "Torn Scroll Fragment" }, drop = { 2791 }, pct = { [2791] = 33.0 }, o = "questie" }
  t[4519] = { name = { es = "Fragmento de pergamino arrugado", en = "Crumpled Scroll Fragment" }, drop = { 2791 }, pct = { [2791] = 33.0 }, o = "questie" }
  t[4520] = { name = { es = "Fragmento de pergamino torrado", en = "Singed Scroll Fragment" }, drop = { 2791 }, pct = { [2791] = 33.0 }, o = "questie" }
  t[4521] = { name = { es = "Granito de Alterac", en = "Alterac Granite" }, obj = { 2714 }, o = "questie" }
  t[4522] = { name = { es = "Faltriquera de medicinas secacorteza", en = "Witherbark Medicine Pouch" }, drop = { 2555 }, pct = { [2555] = 33.0 }, o = "questie" }
  t[4525] = { name = { es = "Varita de invocación de Trelane", en = "Trelane's Wand of Invocation" }, drop = { 2793 }, pct = { [2793] = 100.0 }, o = "questie" }
  t[4527] = { name = { es = "Ágata azur", en = "Azure Agate" }, drop = { 2570 }, pct = { [2570] = 20.0 }, o = "questie" }
  t[4530] = { name = { es = "Filacteria de Trelane", en = "Trelane's Phylactery" }, obj = { 2717 }, o = "questie" }
  t[4531] = { name = { es = "Orbe de Trelane", en = "Trelane's Orb" }, obj = { 2716 }, o = "questie" }
  t[4532] = { name = { es = "Ágata de brasa de Trelane", en = "Trelane's Ember Agate" }, obj = { 2718 }, o = "questie" }
  t[4536] = { name = { es = "Manzana roja lustrosa", en = "Shiny Red Apple" }, drop = { 257, 475, 7235, 80, 2952, 6, 2152, 40, 2006, 248474, 38, 43, 46, 60, 94 }, pct = { [257] = 23.8, [475] = 17.4, [7235] = 16.7, [80] = 13.3, [2952] = 10.0, [6] = 9.1, [2152] = 8.3, [40] = 6.1 }, seen = { 257, 475, 7235, 80, 2952, 6, 2152, 40, 2006, 248474 }, obj = { 2039, 2843, 2844, 2845, 2847, 3719, 106318, 106319 }, vendor = { 66, 734, 894, 1250, 1286, 1671, 1692, 2118, 2381, 2397, 2664, 3017, 3027, 3081, 3085 }, o = "questie" }
  t[4551] = { name = { es = "Cabeza de Or'Kalar", en = "Or'Kalar's Head" }, drop = { 2773 }, pct = { [2773] = 100.0 }, o = "questie" }
  t[4582] = { name = { es = "Cola tupida suave", en = "Soft Bushy Tail" }, drop = { 4660, 4662, 2729, 2728, 4690, 4681, 4685, 4678, 2727, 4689, 4688, 4304, 14228, 4950 }, pct = { [4660] = 44.6, [4662] = 24.3, [2729] = 23.9, [2728] = 22.0, [4690] = 21.6, [4681] = 20.9, [4685] = 19.7, [4678] = 19.3, [2727] = 19.0, [4689] = 11.6, [4688] = 11.6, [4304] = 10.6, [14228] = 9.1 }, o = "questie" }
  t[4589] = { name = { es = "Pluma elegante larga", en = "Long Elegant Feather" }, drop = { 2659, 2657, 6375, 2474, 2658, 2347, 2473, 5300, 2651 }, pct = { [2659] = 35.8, [2657] = 31.5, [6375] = 30.6, [2474] = 30.3, [2658] = 29.5, [2347] = 28.9, [2473] = 26.4, [5300] = 25.4, [2651] = 11.2 }, o = "questie" }
  t[4595] = { name = { es = "Vino de vid de la selva", en = "Junglevine Wine" }, drop = { 14322 }, pct = { [14322] = 14.0 }, vendor = { 2832, 32337, 265346 }, o = "questie" }
  t[4600] = { name = { es = "Grog de cereza", en = "Cherry Grog" }, vendor = { 2366, 2832, 4782, 5570 }, o = "questie" }
  t[4603] = { name = { es = "Serviola moteada cruda", en = "Raw Spotted Yellowtail" }, drop = { 747, 750, 751, 752, 1491, 1492, 1493, 1494, 1907, 2505, 2541, 4399, 4400, 4403, 4404 }, o = "questie" }
  t[4605] = { name = { es = "Champiñón con motas rojas", en = "Red-speckled Mushroom" }, drop = { 95, 98, 114, 117, 121, 122, 123, 124, 126, 154, 199, 422, 423, 424, 426 }, obj = { 2847, 2849, 2850, 3660, 3714, 3715, 75293, 106319, 111095 }, vendor = { 2803, 3138, 3329, 3544, 3547, 4554, 4571, 5688, 5886, 6739, 6741, 8150, 8152, 10367, 11038 }, o = "questie" }
  t[4609] = { name = { es = "Receta: ala de águila ratonera a la parrilla", en = "Recipe: Barbecued Buzzard Wing" }, vendor = { 2814, 12246 }, o = "questie" }
  t[4610] = { name = { es = "Urna de piedra grabada", en = "Carved Stone Urn" }, obj = { 2743 }, o = "questie" }
  t[4611] = { name = { es = "Perla azul", en = "Blue Pearl" }, obj = { 2744 }, o = "questie" }
  t[4612] = { name = { es = "Corazón de draco negro", en = "Black Drake's Heart" }, drop = { 2725, 2726 }, pct = { [2725] = 2.0, [2726] = 2.0 }, o = "questie" }
  t[4615] = { name = { es = "Ataduras de cinchoscura", en = "Blacklash's Bindings" }, drop = { 2757 }, pct = { [2757] = 100.0 }, o = "questie" }
  t[4616] = { name = { es = "Pico de la suerte de Ryedol", en = "Ryedol's Lucky Pick" }, drop = { 2739, 2740, 2742, 2743, 2741 }, pct = { [2739] = 15.0, [2740] = 15.0, [2742] = 5.0, [2743] = 5.0 }, o = "questie" }
  t[4621] = { name = { es = "Brazal del Embajador Infernus", en = "Ambassador Infernus' Bracer" }, drop = { 2745 }, pct = { [2745] = 100.0 }, o = "questie" }
  t[4623] = { name = { es = "Poción de escudo de piedra inferior", en = "Lesser Stoneshield Potion" }, drop = { 2640, 4851, 5988, 9240, 10200 }, o = "questie" }
  t[4625] = { name = { es = "Flor de Fuego", en = "Firebloom" }, obj = { 2866 }, o = "questie" }
  t[4626] = { name = { es = "Fragmento de piedra pequeño", en = "Small Stone Shard" }, drop = { 2735, 232422 }, pct = { [2735] = 40.0 }, o = "questie" }
  t[4627] = { name = { es = "Losa de piedra grande", en = "Large Stone Slab" }, drop = { 92 }, pct = { [92] = 100.0 }, o = "questie" }
  t[4628] = { name = { es = "Brazales de Brazal de roca", en = "Bracers of Rock Binding" }, drop = { 2736 }, pct = { [2736] = 20.0 }, o = "questie" }
  t[4629] = { name = { es = "Cajón de suministro", en = "Supply Crate" }, obj = { 2867 }, o = "questie" }
  t[4630] = { name = { es = "Viruta de metal", en = "Scrap Metal" }, drop = { 2715, 2906, 2907, 2701, 2719, 2716, 2718, 2720, 2717 }, pct = { [2715] = 50.0, [2906] = 50.0, [2907] = 50.0, [2701] = 38.0, [2719] = 38.0, [2716] = 29.0, [2718] = 29.0, [2720] = 29.0, [2717] = 25.0 }, o = "questie" }
  t[4631] = { name = { es = "Tablilla de Ryun'eh", en = "Tablet of Ryun'eh" }, obj = { 126260 }, o = "questie" }
  t[4635] = { name = { es = "Amuleto de Piemartillo", en = "Hammertoe's Amulet" }, drop = { 2932 }, pct = { [2932] = 100.0 }, o = "questie" }
  t[4640] = { name = { es = "Signo de la Tierra", en = "Sign of the Earth" }, drop = { 2944 }, pct = { [2944] = 100.0 }, o = "questie" }
  t[4641] = { name = { es = "Mano de Dagun", en = "Hand of Dagun" }, drop = { 2937 }, pct = { [2937] = 100.0 }, o = "questie" }
  t[4644] = { name = { es = "El corazón del legado", en = "The Legacy Heart" }, drop = { 1060 }, pct = { [1060] = 100.0 }, o = "questie" }
  t[4645] = { name = { es = "Cadenas de Hematus", en = "Chains of Hematus" }, drop = { 2759 }, pct = { [2759] = 100.0 }, o = "questie" }
  t[4646] = { name = { es = "Estrella de Xil'yeh", en = "Star of Xil'yeh" }, drop = { 2417 }, pct = { [2417] = 100.0 }, o = "questie" }
  t[4655] = { name = { es = "Carne de almeja gigante", en = "Giant Clam Meat" }, drop = { 871, 873, 877, 879, 2744 }, obj = { 2744 }, o = "questie" }
  t[4703] = { name = { es = "Herramientas rotas", en = "Broken Tools" }, obj = { 17190 }, o = "questie" }
  t[4739] = { name = { es = "Carne de zancudo de llanura", en = "Plainstrider Meat" }, drop = { 2955 }, pct = { [2955] = 17.9 }, seen = { 2955 }, o = "questie" }
  t[4740] = { name = { es = "Pluma de zancudo de llanura", en = "Plainstrider Feather" }, drop = { 2955 }, pct = { [2955] = 17.9 }, seen = { 2955 }, o = "questie" }
  t[4742] = { name = { es = "Pelambre de puma de las montañas", en = "Mountain Cougar Pelt" }, drop = { 2961 }, pct = { [2961] = 58.8 }, seen = { 2961 }, o = "questie" }
  t[4751] = { name = { es = "Talón de Furia del viento", en = "Windfury Talon" }, drop = { 2962, 2963 }, pct = { [2962] = 80.0, [2963] = 80.0 }, o = "questie" }
  t[4752] = { name = { es = "Pluma azur", en = "Azure Feather" }, drop = { 2964 }, pct = { [2964] = 80.0 }, o = "questie" }
  t[4753] = { name = { es = "Pluma de bronce", en = "Bronze Feather" }, drop = { 2965 }, pct = { [2965] = 80.0 }, o = "questie" }
  t[4755] = { name = { es = "Jarra de agua", en = "Water Pitcher" }, obj = { 337, 2907 }, o = "questie" }
  t[4758] = { name = { es = "Garra de lobo de pradera", en = "Prairie Wolf Paw" }, drop = { 2958, 2959, 2960, 268558 }, pct = { [2958] = 40.0, [2959] = 15.0, [2960] = 15.0 }, o = "questie" }
  t[4759] = { name = { es = "Garra de zancudo de llanura", en = "Plainstrider Talon" }, drop = { 2955, 2956, 2957, 3068, 3244, 3245, 3246 }, pct = { [2955] = 50.0, [2956] = 50.0, [2957] = 50.0, [3068] = 50.0, [3244] = 50.0, [3245] = 50.0, [3246] = 50.0 }, o = "questie" }
  t[4769] = { name = { es = "Péñola trofeo de aguilón", en = "Trophy Swoop Quill" }, drop = { 2969, 2970, 2971 }, pct = { [2969] = 70.0, [2970] = 70.0, [2971] = 70.0 }, o = "questie" }
  t[4770] = { name = { es = "Cinturón Lomopelo", en = "Bristleback Belt" }, drop = { 2953, 2952 }, pct = { [2953] = 85.7, [2952] = 60.0 }, seen = { 2953, 2952 }, o = "questie" }
  t[4801] = { name = { es = "Garras de acechador", en = "Stalker Claws" }, drop = { 2959 }, pct = { [2959] = 44.0 }, o = "questie" }
  t[4802] = { name = { es = "Garras de puma", en = "Cougar Claws" }, drop = { 3035 }, pct = { [3035] = 44.0 }, o = "questie" }
  t[4803] = { name = { es = "Colmillo alfa de pradera", en = "Prairie Alpha Tooth" }, drop = { 2960 }, pct = { [2960] = 36.0 }, o = "questie" }
  t[4804] = { name = { es = "Corazón de lobo de pradera", en = "Prairie Wolf Heart" }, drop = { 2960, 2959, 2958, 268558 }, pct = { [2960] = 10.0, [2959] = 9.0, [2958] = 7.0 }, o = "questie" }
  t[4805] = { name = { es = "Fémur de puma de las estepas", en = "Flatland Cougar Femur" }, drop = { 3035 }, pct = { [3035] = 7.0 }, o = "questie" }
  t[4806] = { name = { es = "Escama de zancudo de llanura", en = "Plainstrider Scale" }, drop = { 3068, 2957, 2956 }, pct = { [3068] = 9.0, [2957] = 8.0, [2956] = 6.0 }, o = "questie" }
  t[4807] = { name = { es = "Molleja de aguilón", en = "Swoop Gizzard" }, drop = { 2971, 2970, 2969 }, pct = { [2971] = 8.0, [2970] = 7.0, [2969] = 5.0 }, o = "questie" }
  t[4808] = { name = { es = "Piedra de pozo", en = "Well Stone" }, drop = { 12258 }, obj = { 2910 }, o = "questie" }
  t[4809] = { name = { es = "Bellota ámbar", en = "Ambercorn" }, obj = { 2912 }, o = "questie" }
  t[4819] = { name = { es = "Sujetapapeles de Fizsprocket", en = "Fizsprocket's Clipboard" }, drop = { 3051 }, pct = { [3051] = 100.0 }, o = "questie" }
  t[4841] = { name = { es = "Cuerno de Arra'chea", en = "Horn of Arra'chea" }, drop = { 3058 }, pct = { [3058] = 100.0 }, o = "questie" }
  t[4843] = { name = { es = "Runa ámbar", en = "Amethyst Runestone" }, obj = { 2858 }, o = "questie" }
  t[4844] = { name = { es = "Piedra rúnica ópalo", en = "Opal Runestone" }, obj = { 2848 }, o = "questie" }
  t[4845] = { name = { es = "Piedra rúnica de diamante", en = "Diamond Runestone" }, obj = { 2842 }, o = "questie" }
  t[4847] = { name = { es = "Grilletes de vínculo elemental de Lotwil", en = "Lotwil's Shackles of Elemental Binding" }, drop = { 2919 }, pct = { [2919] = 100.0 }, o = "questie" }
  t[4848] = { name = { es = "Hocico de jabaguerrero", en = "Battleboar Snout" }, drop = { 2966, 2954 }, pct = { [2966] = 42.1, [2954] = 80.0 }, seen = { 2966 }, o = "questie" }
  t[4849] = { name = { es = "Costillar de jabaguerrero", en = "Battleboar Flank" }, drop = { 2966, 2954 }, pct = { [2966] = 42.1, [2954] = 80.0 }, seen = { 2966 }, o = "questie" }
  t[4859] = { name = { es = "Medallón de hoja ardiente", en = "Burning Blade Medallion" }, drop = { 3183 }, pct = { [3183] = 100.0 }, o = "questie" }
  t[4862] = { name = { es = "Cola de escórpido obrero", en = "Scorpid Worker Tail" }, drop = { 3124, 3281 }, pct = { [3124] = 80.0, [3281] = 80.0 }, o = "questie" }
  t[4863] = { name = { es = "Herramientas gnómicas", en = "Gnomish Tools" }, obj = { 3236 }, o = "questie" }
  t[4864] = { name = { es = "Calavera de Minshina", en = "Minshina's Skull" }, obj = { 3237 }, o = "questie" }
  t[4866] = { name = { es = "Cabeza de Zalazane", en = "Zalazane's Head" }, drop = { 3205 }, pct = { [3205] = 100.0 }, o = "questie" }
  t[4869] = { name = { es = "Garra de Fizzle", en = "Fizzle's Claw" }, drop = { 3203 }, pct = { [3203] = 100.0 }, o = "questie" }
  t[4870] = { name = { es = "Retales de retal", en = "Canvas Scraps" }, drop = { 3119, 3120, 3128, 3129, 3192, 5808, 5809 }, pct = { [3119] = 30.0, [3120] = 30.0, [3128] = 30.0, [3129] = 30.0, [3192] = 30.0, [5808] = 30.0, [5809] = 30.0 }, o = "questie" }
  t[4871] = { name = { es = "Collar abrasador", en = "Searing Collar" }, drop = { 3195, 3196, 3197, 3198, 3199 }, pct = { [3195] = 100.0, [3196] = 100.0, [3197] = 100.0, [3198] = 100.0, [3199] = 100.0 }, o = "questie" }
  t[4886] = { name = { es = "Glándula de veneno de Venocola", en = "Venomtail Poison Sac" }, drop = { 3127, 3226, 5823 }, pct = { [3127] = 40.0, [3226] = 40.0, [5823] = 40.0 }, o = "questie" }
  t[4887] = { name = { es = "Ojo de makrura intacto", en = "Intact Makrura Eye" }, drop = { 3103, 3104, 3105, 3141, 6020 }, pct = { [3103] = 65.0, [3104] = 65.0, [3105] = 65.0, [3141] = 65.0, [6020] = 65.0 }, o = "questie" }
  t[4888] = { name = { es = "Mucosidad de reptador", en = "Crawler Mucus" }, drop = { 3106, 3107, 3108, 3228 }, pct = { [3106] = 50.0, [3107] = 50.0, [3108] = 50.0, [3228] = 50.0 }, o = "questie" }
  t[4890] = { name = { es = "Huevo de Colazote", en = "Taillasher Egg" }, obj = { 3240 }, o = "questie" }
  t[4891] = { name = { es = "Amuleto de Kron", en = "Kron's Amulet" }, drop = { 3110, 3231 }, pct = { [3110] = 10.0, [3231] = 10.0 }, o = "questie" }
  t[4892] = { name = { es = "Pelaje de tigre de Durotar", en = "Durotar Tiger Fur" }, drop = { 3121, 276198 }, pct = { [3121] = 35.0 }, o = "questie" }
  t[4893] = { name = { es = "Colmillo de león de sabana", en = "Savannah Lion Tusk" }, drop = { 3241, 3243, 3415, 3416, 3425, 5828, 5865 }, pct = { [3241] = 55.0, [3243] = 55.0, [3415] = 55.0, [3416] = 55.0, [3425] = 55.0, [5828] = 55.0, [5865] = 55.0 }, o = "questie" }
  t[4894] = { name = { es = "Riñón de zancudo de llanura", en = "Plainstrider Kidney" }, drop = { 3244, 3245, 3246 }, pct = { [3244] = 40.0, [3245] = 40.0, [3246] = 40.0 }, o = "questie" }
  t[4895] = { name = { es = "Cuerno de truenagarto", en = "Thunder Lizard Horn" }, drop = { 3238, 3239, 3240, 3473 }, pct = { [3238] = 20.0, [3239] = 20.0, [3240] = 20.0, [3473] = 20.0 }, o = "questie" }
  t[4896] = { name = { es = "Hígado de kodo", en = "Kodo Liver" }, drop = { 3234, 3235, 3236, 3237, 3474, 5827 }, pct = { [3234] = 80.0, [3235] = 80.0, [3236] = 80.0, [3237] = 80.0, [3474] = 80.0, [5827] = 80.0 }, o = "questie" }
  t[4897] = { name = { es = "Glándula salivaria de halcón trueno", en = "Thunderhawk Saliva Gland" }, drop = { 3249 }, pct = { [3249] = 80.0 }, o = "questie" }
  t[4898] = { name = { es = "Glándula relampagueante", en = "Lightning Gland" }, drop = { 3238 }, pct = { [3238] = 50.0 }, o = "questie" }
  t[4904] = { name = { es = "Antídoto Venocola", en = "Venomtail Antidote" }, drop = { 3189 }, o = "questie" }
  t[4905] = { name = { es = "Garra destrozada de Sarkoth", en = "Sarkoth's Mangled Claw" }, drop = { 3281 }, pct = { [3281] = 100.0 }, o = "questie" }
  t[4918] = { name = { es = "Saco de suministros", en = "Sack of Supplies" }, obj = { 3290 }, o = "questie" }
  t[5006] = { name = { es = "Diario de Khazgorm", en = "Khazgorm's Journal" }, drop = { 3392 }, pct = { [3392] = 100.0 }, o = "questie" }
  t[5012] = { name = { es = "Esporas fungales", en = "Fungal Spores" }, obj = { 3640 }, o = "questie" }
  t[5017] = { name = { es = "Nitroglicerina", en = "Nitroglycerin" }, drop = { 3376, 3377, 3378, 6668 }, pct = { [3376] = 40.0, [3377] = 40.0, [3378] = 40.0, [6668] = 40.0 }, o = "questie" }
  t[5018] = { name = { es = "Pulpa de madera", en = "Wood Pulp" }, drop = { 3376, 3377, 3378, 6668 }, pct = { [3376] = 40.0, [3377] = 40.0, [3378] = 40.0, [6668] = 40.0 }, o = "questie" }
  t[5019] = { name = { es = "Nitrato sódico", en = "Sodium Nitrate" }, drop = { 3376, 3377, 3378, 6668 }, pct = { [3376] = 40.0, [3377] = 40.0, [3378] = 40.0, [6668] = 40.0 }, o = "questie" }
  t[5022] = { name = { es = "Cabeza de Aterrakodos", en = "Kodobane's Head" }, drop = { 3394 }, pct = { [3394] = 100.0 }, o = "questie" }
  t[5023] = { name = { es = "Cabeza de Verog", en = "Verog's Head" }, drop = { 3395 }, pct = { [3395] = 100.0 }, o = "questie" }
  t[5025] = { name = { es = "Cabeza de Hezrul", en = "Hezrul's Head" }, drop = { 3396 }, pct = { [3396] = 100.0 }, o = "questie" }
  t[5026] = { name = { es = "Alquitrán", en = "Fire Tar" }, drop = { 3267, 3268, 3269, 3271, 1174, 3458 }, pct = { [3267] = 75.0, [3268] = 75.0, [3269] = 75.0, [3271] = 75.0 }, o = "questie" }
  t[5030] = { name = { es = "Brazales centauro", en = "Centaur Bracers" }, drop = { 3395, 3272, 3273, 3274, 3275, 3394, 3396, 3397, 5837, 5838, 5841, 9456, 9523, 9524 }, pct = { [3395] = 100.0, [3272] = 80.0, [3273] = 80.0, [3274] = 80.0, [3275] = 80.0, [3394] = 80.0, [3396] = 80.0, [3397] = 80.0, [5837] = 80.0, [5838] = 80.0, [5841] = 80.0, [9456] = 80.0, [9523] = 80.0, [9524] = 80.0 }, o = "questie" }
  t[5038] = { name = { es = "Lágrima de las lunas", en = "Tear of the Moons" }, obj = { 3646 }, o = "questie" }
  t[5040] = { name = { es = "Cuchillo de cazador de las Sombras", en = "Shadow Hunter Knife" }, drop = { 2557 }, pct = { [2557] = 20.0 }, o = "questie" }
  t[5050] = { name = { es = "Llave de ignición", en = "Ignition Key" }, drop = { 3445 }, pct = { [3445] = 100.0 }, o = "questie" }
  t[5051] = { name = { es = "Rata de excavación", en = "Dig Rat" }, drop = { 3444 }, pct = { [3444] = 97.3 }, o = "questie" }
  t[5055] = { name = { es = "Cuerno de raptor intacto", en = "Intact Raptor Horn" }, drop = { 3256, 3257, 5842 }, pct = { [3256] = 80.0, [3257] = 80.0, [5842] = 80.0 }, o = "questie" }
  t[5056] = { name = { es = "Muestra de raíz", en = "Root Sample" }, obj = { 3724, 3725, 3726, 3727, 3729, 3730 }, o = "questie" }
  t[5058] = { name = { es = "Huevo de silítido", en = "Silithid Egg" }, obj = { 3685 }, o = "questie" }
  t[5061] = { name = { es = "Plata robada", en = "Stolen Silver" }, obj = { 147557 }, o = "questie" }
  t[5062] = { name = { es = "Cabeza de raptor", en = "Raptor Head" }, drop = { 3257, 3254, 3255, 3256, 5842 }, pct = { [3257] = 100.0, [3254] = 80.0, [3255] = 80.0, [3256] = 80.0, [5842] = 80.0 }, o = "questie" }
  t[5063] = { name = { es = "Cuerno de Gruñucico kreenig", en = "Kreenig Snarlsnout's Tusk" }, drop = { 3438 }, pct = { [3438] = 100.0 }, o = "questie" }
  t[5064] = { name = { es = "Talón ala de bruja", en = "Witchwing Talon" }, drop = { 3276, 3277, 3278, 3279, 3280, 3452 }, pct = { [3276] = 39.0, [3277] = 39.0, [3278] = 39.0, [3279] = 39.0, [3280] = 39.0, [3452] = 39.0 }, o = "questie" }
  t[5065] = { name = { es = "Anillo de teniente arpía", en = "Harpy Lieutenant Ring" }, drop = { 3278 }, pct = { [3278] = 80.0 }, o = "questie" }
  t[5067] = { name = { es = "Cabeza de Serena", en = "Serena's Head" }, drop = { 3452 }, pct = { [3452] = 100.0 }, o = "questie" }
  t[5072] = { name = { es = "Calavera de Lok", en = "Lok's Skull" }, drop = { 3435 }, pct = { [3435] = 100.0 }, o = "questie" }
  t[5073] = { name = { es = "Calavera de Nak", en = "Nak's Skull" }, drop = { 3434 }, pct = { [3434] = 100.0 }, o = "questie" }
  t[5074] = { name = { es = "Calavera de Kuz", en = "Kuz's Skull" }, drop = { 3436 }, pct = { [3436] = 100.0 }, o = "questie" }
  t[5075] = { name = { es = "Fragmento de sangre", en = "Blood Shard" }, drop = { 3263, 3261, 3260, 3258, 3266, 3280, 3286, 3458, 3459, 3461 }, pct = { [3263] = 54.2, [3261] = 54.2, [3260] = 52.9, [3258] = 38.2 }, obj = { 1731, 1732, 2055, 3763, 3764, 103711, 103713, 181248, 181249 }, o = "questie" }
  t[5076] = { name = { es = "Envío de botas", en = "Shipment of Boots" }, obj = { 3767 }, o = "questie" }
  t[5077] = { name = { es = "Lentes telescópicas", en = "Telescopic Lens" }, obj = { 3768 }, o = "questie" }
  t[5078] = { name = { es = "Medalla de Theramore", en = "Theramore Medal" }, drop = { 3385, 3386, 3393, 3454, 3455 }, pct = { [3385] = 100.0, [3386] = 100.0, [3393] = 100.0, [3454] = 100.0, [3455] = 100.0 }, o = "questie" }
  t[5082] = { name = { es = "Cuero fino de kodo", en = "Thin Kodo Leather" }, drop = { 2972, 2973, 2974, 3058, 3234, 3235, 3236, 3237, 3474, 5827 }, o = "questie" }
  t[5084] = { name = { es = "Cabeza del barón Longavera", en = "Baron Longshore's Head" }, drop = { 3467 }, pct = { [3467] = 100.0 }, o = "questie" }
  t[5085] = { name = { es = "Colmillo de jabaespín Lomopelo", en = "Bristleback Quilboar Tusk" }, drop = { 3258, 3260, 3261, 3263, 3259, 3262 }, pct = { [3258] = 100.0, [3260] = 100.0, [3261] = 100.0, [3263] = 100.0 }, o = "questie" }
  t[5086] = { name = { es = "Pezuñas de astacebra", en = "Zhevra Hooves" }, drop = { 3242, 3426, 3466 }, pct = { [3242] = 80.0, [3426] = 80.0, [3466] = 80.0 }, o = "questie" }
  t[5087] = { name = { es = "Pico de zancudo de llanura", en = "Plainstrider Beak" }, drop = { 3244, 3245, 3246 }, pct = { [3244] = 80.0, [3245] = 80.0, [3246] = 80.0 }, o = "questie" }
  t[5089] = { name = { es = "Llave de la consola", en = "Console Key" }, drop = { 3471 }, pct = { [3471] = 100.0 }, o = "questie" }
  t[5092] = { name = { es = "Varita Crines de Acero carbonizada", en = "Charred Razormane Wand" }, drop = { 3458 }, pct = { [3458] = 25.6 }, o = "questie" }
  t[5093] = { name = { es = "Puñal Crines de Acero", en = "Razormane Backstabber" }, drop = { 3456, 3457 }, pct = { [3456] = 27.5, [3457] = 27.0 }, o = "questie" }
  t[5094] = { name = { es = "Escudo de guerra Crines de Acero", en = "Razormane War Shield" }, drop = { 3459 }, pct = { [3459] = 25.3 }, o = "questie" }
  t[5096] = { name = { es = "Garras de merodeador", en = "Prowler Claws" }, drop = { 3425 }, pct = { [3425] = 80.0 }, o = "questie" }
  t[5097] = { name = { es = "Esmeralda ojo de gato", en = "Cats Eye Emerald" }, drop = { 3283, 3286, 9336 }, pct = { [3283] = 10.0, [3286] = 10.0, [9336] = 10.0 }, o = "questie" }
  t[5098] = { name = { es = "Caparazón de quijaforte alterado", en = "Altered Snapjaw Shell" }, drop = { 3461, 209511 }, pct = { [3461] = 80.0 }, o = "questie" }
  t[5100] = { name = { es = "Pellejo de Echeyakee", en = "Echeyakee's Hide" }, drop = { 3475 }, pct = { [3475] = 100.0 }, o = "questie" }
  t[5101] = { name = { es = "Colmillo de Ishamuhale", en = "Ishamuhale's Fang" }, drop = { 3257 }, pct = { [3257] = 100.0 }, o = "questie" }
  t[5104] = { name = { es = "Corazón de Isha Awak", en = "Heart of Isha Awak" }, drop = { 3476 }, pct = { [3476] = 100.0 }, o = "questie" }
  t[5116] = { name = { es = "Pluma de cola larga", en = "Long Tail Feather" }, drop = { 462, 2578, 2579, 2580, 2829, 2830, 2831, 4022, 4023, 4024, 4025, 4026, 4027, 4100, 4101 }, o = "questie" }
  t[5117] = { name = { es = "Pluma vibrante", en = "Vibrant Plume" }, drop = { 7376, 2931, 1809, 5362, 5363, 8299, 5364, 5366, 5930, 12579, 7456, 4104, 7098, 7455, 14283 }, pct = { [7376] = 30.2, [2931] = 30.0, [1809] = 29.8, [5362] = 29.2, [5363] = 29.0, [8299] = 28.4, [5364] = 28.4, [5366] = 28.0, [5930] = 26.1, [12579] = 24.5, [7456] = 24.1, [4104] = 23.2, [7098] = 23.1, [7455] = 22.5, [14283] = 20.7 }, o = "questie" }
  t[5134] = { name = { es = "Garra peluda pequeña", en = "Small Furry Paw" }, drop = { 2069, 2070, 3241, 2175, 3415, 3425, 3243, 5865, 2071, 3416, 2237, 3475, 3619 }, pct = { [2069] = 32.0, [2070] = 20.0, [3241] = 33.2, [2175] = 24.7, [3415] = 21.5, [3425] = 20.9, [3243] = 20.2, [5865] = 18.1, [2071] = 11.7, [3416] = 9.9, [2237] = 8.9, [3475] = 5.7, [3619] = 4.4 }, seen = { 2069, 2070 }, o = "questie" }
  t[5143] = { name = { es = "Sangre de truenagarto", en = "Thunder Lizard Blood" }, drop = { 3238, 3239, 3240 }, pct = { [3238] = 80.0, [3239] = 80.0, [3240] = 80.0 }, o = "questie" }
  t[5164] = { name = { es = "Alas de halcón trueno", en = "Thunderhawk Wings" }, drop = { 3247, 3249, 3424 }, pct = { [3247] = 100.0, [3249] = 100.0, [3424] = 100.0 }, o = "questie" }
  t[5166] = { name = { es = "Glándula venenosa de Tejemadera", en = "Webwood Venom Sac" }, drop = { 1986, 1987 }, pct = { [1986] = 52.6 }, seen = { 1986 }, o = "questie" }
  t[5167] = { name = { es = "Huevo de Tejemadera", en = "Webwood Egg" }, obj = { 4406 }, o = "questie" }
  t[5168] = { name = { es = "Semilla de Brezomadera", en = "Timberling Seed" }, drop = { 2022, 2030, 2025, 2027, 2029, 2166, 3535 }, pct = { [2022] = 38.9, [2030] = 100.0, [2025] = 20.0, [2027] = 20.0, [2029] = 20.0, [2166] = 20.0 }, seen = { 2022 }, o = "questie" }
  t[5169] = { name = { es = "Brote de Brezomadera", en = "Timberling Sprout" }, obj = { 4608 }, o = "questie" }
  t[5170] = { name = { es = "Tumor musgoso", en = "Mossy Tumor" }, drop = { 2027, 2029, 2030 }, pct = { [2027] = 50.0, [2029] = 42.0, [2030] = 42.0 }, seen = { 2027, 2029 }, o = "questie" }
  t[5173] = { name = { es = "Muerteflor", en = "Deathweed" }, drop = { 1883, 2571, 2817, 4700, 4844, 5648, 5650, 7108, 8402, 8909, 9044, 10262, 10487, 10637, 11053 }, vendor = { 1325, 1326, 1457, 2622, 3090, 3135, 3334, 3490, 3542, 3551, 3561, 3969, 4585, 5169, 6779 }, o = "questie" }
  t[5184] = { name = { es = "Ampolla de cristal llena", en = "Filled Crystal Phial" }, obj = { 19549 }, o = "questie" }
  t[5203] = { name = { es = "Garra de merodeador de las estepas", en = "Flatland Prowler Claw" }, drop = { 3566 }, pct = { [3566] = 41.0 }, o = "questie" }
  t[5204] = { name = { es = "Cinturón Sangrepluma", en = "Bloodfeather Belt" }, drop = { 2015, 2017, 2018, 2019, 2020, 2021, 14431, 272034, 272044, 272046 }, pct = { [2015] = 33.0, [2017] = 33.0, [2018] = 33.0, [2019] = 33.0, [2020] = 33.0, [2021] = 33.0, [14431] = 33.0 }, o = "questie" }
  t[5220] = { name = { es = "Colmillo Tuercepinos", en = "Gnarlpine Fang" }, drop = { 2152, 2008, 2006, 2007, 2009, 2010, 2011, 2012, 2013, 2014, 7235, 14428, 14429 }, pct = { [2152] = 37.5, [2008] = 25.0 }, seen = { 2152, 2008 }, o = "questie" }
  t[5221] = { name = { es = "Cabeza de Melenas", en = "Melenas' Head" }, drop = { 2038 }, pct = { [2038] = 100.0 }, seen = { 2038 }, o = "questie" }
  t[5233] = { name = { es = "Piedra de Relu", en = "Stone of Relu" }, drop = { 1020, 1021, 1022, 1023, 1066 }, pct = { [1020] = 1.5, [1021] = 1.5, [1022] = 1.5, [1023] = 1.5 }, o = "questie" }
  t[5234] = { name = { es = "Fósil de Gargavino", en = "Flagongut's Fossil" }, obj = { 9630 }, o = "questie" }
  t[5270] = { name = { es = "Almete de la Muerte", en = "Death Cap" }, obj = { 11713 }, o = "questie" }
  t[5271] = { name = { es = "Níscalo", en = "Scaber Stalk" }, obj = { 11714 }, o = "questie" }
  t[5273] = { name = { es = "Reliquia de Mathystra", en = "Mathystra Relic" }, obj = { 12654, 13360, 13872 }, o = "questie" }
  t[5334] = { name = { es = "Puerto con 99 años de antigüedad", en = "99-Year-Old Port" }, drop = { 3655 }, pct = { [3655] = 100.0 }, o = "questie" }
  t[5336] = { name = { es = "Pendiente grell", en = "Grell Earring" }, drop = { 2189, 2190 }, pct = { [2189] = 48.0, [2190] = 48.0 }, o = "questie" }
  t[5338] = { name = { es = "Lacre de piedra lunar antiguo", en = "Ancient Moonstone Seal" }, drop = { 2212 }, pct = { [2212] = 36.0 }, o = "questie" }
  t[5339] = { name = { es = "Reptilia", en = "Serpentbloom" }, obj = { 13891 }, o = "questie" }
  t[5348] = { name = { es = "Pliego desgastado", en = "Worn Parchment" }, drop = { 2336 }, pct = { [2336] = 45.0 }, o = "questie" }
  t[5359] = { name = { es = "Manuscrito de Lorgalis", en = "Lorgalis Manuscript" }, obj = { 13949 }, o = "questie" }
  t[5360] = { name = { es = "Reliquia de Altonato", en = "Highborne Relic" }, drop = { 2176, 2178, 2177, 210528 }, pct = { [2176] = 50.0, [2178] = 22.2, [2177] = 14.3 }, seen = { 2176, 2178, 2177 }, o = "questie" }
  t[5366] = { name = { es = "Gema de alma resplandeciente", en = "Glowing Soul Gem" }, drop = { 3725, 3727, 3728, 3730, 3879 }, pct = { [3725] = 2.0, [3727] = 2.0, [3728] = 2.0, [3730] = 2.0, [3879] = 2.0 }, o = "questie" }
  t[5373] = { name = { es = "Talismán de la suerte", en = "Lucky Charm" }, drop = { 646, 1035, 4832, 7307, 11858, 267307, 271346, 271348, 271351, 275046 }, o = "questie" }
  t[5382] = { name = { es = "Colgante de Anaia", en = "Anaya's Pendant" }, drop = { 3667 }, pct = { [3667] = 100.0 }, seen = { 3667 }, o = "questie" }
  t[5383] = { name = { es = "Cabeza de Athrikus Narassin", en = "Athrikus Narassin's Head" }, drop = { 3660, 267109 }, pct = { [3660] = 100.0 }, o = "questie" }
  t[5385] = { name = { es = "Pata de reptador", en = "Crawler Leg" }, drop = { 2234, 2231, 2236, 2232, 2233, 2235 }, pct = { [2234] = 80.0, [2231] = 22.2, [2236] = 100.0, [2232] = 80.0, [2233] = 80.0, [2235] = 80.0 }, seen = { 2234, 2231 }, o = "questie" }
  t[5386] = { name = { es = "Pelambre de Acechalunas refinado", en = "Fine Moonstalker Pelt" }, drop = { 2071, 2237 }, pct = { [2071] = 40.0, [2237] = 40.0 }, o = "questie" }
  t[5388] = { name = { es = "Calavera de Ran Sangradientes", en = "Ran Bloodtooth's Skull" }, drop = { 3696 }, pct = { [3696] = 100.0 }, o = "questie" }
  t[5412] = { name = { es = "Ojo de trillador", en = "Thresher Eye" }, drop = { 2185, 2187 }, pct = { [2185] = 30.0, [2187] = 40.0 }, seen = { 2185 }, o = "questie" }
  t[5413] = { name = { es = "Colmillo de Acechalunas", en = "Moonstalker Fang" }, drop = { 2069, 2070, 2071, 2237 }, pct = { [2069] = 20.0, [2070] = 20.0, [2071] = 20.0, [2237] = 20.0 }, o = "questie" }
  t[5414] = { name = { es = "Cuero cabelludo canoso", en = "Grizzled Scalp" }, drop = { 2165, 6788 }, pct = { [2165] = 40.0, [6788] = 40.0 }, o = "questie" }
  t[5424] = { name = { es = "Estatuilla antigua", en = "Ancient Statuette" }, obj = { 17783 }, o = "questie" }
  t[5437] = { name = { es = "Pelo de Bathran", en = "Bathran's Hair" }, obj = { 17282 }, o = "questie" }
  t[5440] = { name = { es = "Botella de enfermedad", en = "Bottle of Disease" }, obj = { 18036 }, o = "questie" }
  t[5442] = { name = { es = "Cabeza de Arugal", en = "Head of Arugal" }, drop = { 4275, 10000 }, pct = { [4275] = 100.0 }, o = "questie" }
  t[5445] = { name = { es = "Anillo de Zoram", en = "Ring of Zoram" }, drop = { 3943 }, pct = { [3943] = 100.0 }, o = "questie" }
  t[5461] = { name = { es = "Rama de Cenario", en = "Branch of Cenarius" }, drop = { 4619 }, pct = { [4619] = 100.0 }, o = "questie" }
  t[5463] = { name = { es = "Gema resplandeciente", en = "Glowing Gem" }, drop = { 3737, 3739, 3740, 3742 }, pct = { [3737] = 10.0, [3739] = 10.0, [3740] = 10.0, [3742] = 10.0 }, o = "questie" }
  t[5464] = { name = { es = "Asta de hierro", en = "Iron Shaft" }, obj = { 19022 }, o = "questie" }
  t[5465] = { name = { es = "Pata de araña pequeña", en = "Small Spider Leg" }, drop = { 43, 1195, 1999, 30, 1998, 471, 1184, 1781, 1780, 1185, 2001, 14266, 2000, 4263, 12433 }, pct = { [43] = 54.7, [1195] = 53.0, [1999] = 50.0, [30] = 44.3, [1998] = 36.4, [471] = 96.9, [1184] = 67.1, [1781] = 66.4, [1780] = 65.9, [1185] = 64.6, [2001] = 63.1, [14266] = 56.8, [2000] = 53.8, [4263] = 41.6, [12433] = 36.3 }, seen = { 43, 1195, 1999, 30, 1998 }, o = "questie" }
  t[5466] = { name = { es = "Aguijón de escórpido", en = "Scorpid Stinger" }, drop = { 3125, 3126, 3127, 3226, 5823 }, o = "questie" }
  t[5467] = { name = { es = "Carne de kodo", en = "Kodo Meat" }, drop = { 2972, 2973, 2974, 3058, 3234, 3235, 3236, 3237, 3474, 5827 }, o = "questie" }
  t[5468] = { name = { es = "Carne de frenesí tierna", en = "Soft Frenzy Flesh" }, drop = { 2173, 2174, 6033, 8236 }, o = "questie" }
  t[5469] = { name = { es = "Carne de zancudo", en = "Strider Meat" }, drop = { 2321, 2322, 3245, 2323, 3244, 3246, 2172, 251661 }, pct = { [2321] = 50.0, [2322] = 36.2, [3245] = 36.1, [2323] = 35.1, [3244] = 32.7, [3246] = 32.3, [2172] = 31.1 }, seen = { 2321 }, o = "questie" }
  t[5470] = { name = { es = "Cola de truenagarto", en = "Thunder Lizard Tail" }, drop = { 3238, 3239, 3240, 3473, 3674, 4008, 4009, 5832 }, o = "questie" }
  t[5471] = { name = { es = "Carne de ciervo", en = "Stag Meat" }, drop = { 3816, 3817, 3818, 4018, 4019, 8759, 8760, 8761 }, o = "questie" }
  t[5481] = { name = { es = "Cuernos de sátiro", en = "Satyr Horns" }, drop = { 3752, 3754, 3755, 3757, 3758, 3759, 3762, 3763, 3765, 3767, 3770, 3771, 3898, 3899, 3900 }, pct = { [3752] = 50.0, [3754] = 50.0, [3755] = 50.0, [3757] = 50.0, [3758] = 50.0, [3759] = 50.0, [3762] = 50.0, [3763] = 50.0, [3765] = 50.0, [3767] = 50.0, [3770] = 50.0, [3771] = 50.0, [3898] = 50.0, [3899] = 50.0, [3900] = 50.0 }, o = "questie" }
  t[5483] = { name = { es = "Receta: sorpresa de escórpido", en = "Recipe: Scorpid Surprise" }, vendor = { 3881, 261313 }, o = "questie" }
  t[5484] = { name = { es = "Receta: carne de kodo asado", en = "Recipe: Roasted Kodo Meat" }, vendor = { 3081 }, o = "questie" }
  t[5485] = { name = { es = "Receta: filete de furia", en = "Recipe: Fillet of Frenzy" }, vendor = { 4200 }, o = "questie" }
  t[5486] = { name = { es = "Receta: estofado de zancudo", en = "Recipe: Strider Stew" }, vendor = { 3482 }, o = "questie" }
  t[5488] = { name = { es = "Receta: cola de lagarto crujiente", en = "Recipe: Crispy Lizard Tail" }, vendor = { 3482 }, o = "questie" }
  t[5489] = { name = { es = "Receta: venado magro", en = "Recipe: Lean Venison" }, vendor = { 3960, 12245 }, o = "questie" }
  t[5490] = { name = { es = "Cabeza Colafuria", en = "Wrathtail Head" }, drop = { 3711, 3712, 3713, 3715, 3717, 3944 }, pct = { [3711] = 100.0, [3712] = 100.0, [3713] = 100.0, [3715] = 100.0, [3717] = 100.0, [3944] = 100.0 }, o = "questie" }
  t[5493] = { name = { es = "Lágrima de Elune", en = "Elune's Tear" }, obj = { 19015 }, o = "questie" }
  t[5494] = { name = { es = "Un puñado de polvo estelar", en = "Handful of Stardust" }, obj = { 19016 }, o = "questie" }
  t[5498] = { name = { es = "Perla lustrosa pequeña", en = "Small Lustrous Pearl" }, drop = { 43, 48, 69, 95, 98, 114, 117, 121, 123, 126, 127, 171, 199, 205, 313 }, obj = { 2845, 2847, 2849, 2850, 3714, 3715, 11713, 12654, 13360, 13872, 19017, 19018, 106318, 106319, 111095 }, o = "questie" }
  t[5500] = { name = { es = "Perla iridiscente", en = "Iridescent Pearl" }, drop = { 206, 315, 431, 568, 685, 741, 747, 750, 751, 752, 767, 768, 824, 892, 922 }, obj = { 2847, 2849, 2850, 2852, 2855, 3714, 3715, 4095, 4096, 19018, 105570, 105578, 105579, 106319, 111095 }, o = "questie" }
  t[5503] = { name = { es = "Carne de almeja", en = "Clam Meat" }, drop = { 313, 345, 441, 454, 544, 830, 831, 832, 949, 1020, 1138, 1184, 1185, 1188, 1189 }, obj = { 2847, 2849, 2850, 3660, 3661, 3689, 3714, 3715, 11713, 12654, 13360, 13872, 19017, 106319, 111095 }, o = "questie" }
  t[5504] = { name = { es = "Carne de almeja ácida", en = "Tangy Clam Meat" }, drop = { 3, 48, 94, 114, 202, 203, 205, 210, 212, 217, 423, 428, 441, 454, 531 }, obj = { 2847, 2849, 2850, 2852, 2855, 3660, 3661, 3689, 3702, 3703, 3704, 3714, 3715, 4095, 4096 }, o = "questie" }
  t[5507] = { name = { es = "Catalejo ornamentado", en = "Ornate Spyglass" }, o = "questie" }
  t[5508] = { name = { es = "Piedra lunar caída", en = "Fallen Moonstone" }, drop = { 3931 }, pct = { [3931] = 100.0 }, o = "questie" }
  t[5519] = { name = { es = "Pomo de hierro", en = "Iron Pommel" }, obj = { 19021 }, o = "questie" }
  t[5520] = { name = { es = "Diario de Velinde", en = "Velinde's Journal" }, obj = { 19877 }, o = "questie" }
  t[5528] = { name = { es = "Receta: sopa de almejas", en = "Recipe: Clam Chowder" }, vendor = { 4305, 4307 }, o = "questie" }
  t[5533] = { name = { es = "Escrito de Ilkrud Magthrull", en = "Ilkrud Magthrull's Tome" }, drop = { 3664 }, pct = { [3664] = 100.0 }, o = "questie" }
  t[5535] = { name = { es = "Compendio de los Caídos", en = "Compendium of the Fallen" }, obj = { 19283 }, o = "questie" }
  t[5536] = { name = { es = "Mitología de los titanes", en = "Mythology of the Titans" }, obj = { 19284 }, o = "questie" }
  t[5537] = { name = { es = "Cabeza de Sarilus Foulborne", en = "Sarilus Foulborne's Head" }, drop = { 3986 }, pct = { [3986] = 100.0 }, o = "questie" }
  t[5538] = { name = { es = "Alianza de Vorrel", en = "Vorrel's Wedding Ring" }, drop = { 3984 }, pct = { [3984] = 100.0 }, o = "questie" }
  t[5543] = { name = { es = "Diseño: martillo iridiscente", en = "Plans: Iridescent Hammer" }, drop = { 3, 48, 202, 203, 205, 206, 210, 212, 334, 345, 429, 431, 432, 433, 434 }, obj = { 2849, 2850, 2852, 2855, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297, 75298, 75299 }, o = "questie" }
  t[5544] = { name = { es = "Calavera de Dal Zarpasangrante", en = "Dal Bloodclaw's Skull" }, drop = { 3987 }, pct = { [3987] = 100.0 }, o = "questie" }
  t[5570] = { name = { es = "Huevo Musgondo", en = "Deepmoss Egg" }, obj = { 19541 }, o = "questie" }
  t[5578] = { name = { es = "Diseño: peto de bronce plateado", en = "Plans: Silvered Bronze Breastplate" }, drop = { 3, 48, 98, 115, 121, 122, 124, 154, 202, 203, 205, 206, 212, 213, 215 }, obj = { 2849, 2850, 2852, 2855, 3642, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297, 75298 }, o = "questie" }
  t[5582] = { name = { es = "Salvia de Espolón", en = "Stonetalon Sap" }, drop = { 4020 }, pct = { [4020] = 80.0 }, o = "questie" }
  t[5583] = { name = { es = "Escama de dragón Fey", en = "Fey Dragon Scale" }, drop = { 4016, 4017, 4066 }, pct = { [4016] = 80.0, [4017] = 80.0, [4066] = 80.0 }, o = "questie" }
  t[5584] = { name = { es = "Mostacho del Crepúsculo", en = "Twilight Whisker" }, drop = { 4067 }, pct = { [4067] = 80.0 }, o = "questie" }
  t[5585] = { name = { es = "Ojo de corcel", en = "Courser Eye" }, drop = { 4018, 4019 }, pct = { [4018] = 80.0, [4019] = 80.0 }, o = "questie" }
  t[5620] = { name = { es = "Vial de sangre inocente", en = "Vial of Innocent Blood" }, drop = { 2244 }, pct = { [2244] = 80.0 }, o = "questie" }
  t[5633] = { name = { es = "Gran poción de ira", en = "Great Rage Potion" }, o = "questie" }
  t[5635] = { name = { es = "Garra afilada", en = "Sharp Claw" }, drop = { 923, 213, 441, 565, 3791, 3789, 205, 533, 6170, 1044, 3815, 920, 206, 898, 1069 }, pct = { [923] = 11.1, [213] = 7.5, [441] = 2.8, [565] = 2.4, [3791] = 21.2, [3789] = 20.4, [205] = 20.0, [533] = 19.7, [6170] = 19.7, [1044] = 18.4, [3815] = 18.1, [920] = 17.5, [206] = 17.0, [898] = 14.2, [1069] = 13.2 }, seen = { 923, 213, 441, 565 }, o = "questie" }
  t[5637] = { name = { es = "Colmillo grande", en = "Large Fang" }, drop = { 205, 206, 507, 533, 534, 574, 681, 682, 683, 684, 685, 686, 687, 688, 689 }, o = "questie" }
  t[5639] = { name = { es = "Ampolla de jade llena", en = "Filled Jade Phial" }, obj = { 19550 }, o = "questie" }
  t[5640] = { name = { es = "Receta: poción de ira", en = "Recipe: Rage Potion" }, vendor = { 1669, 1685, 3335, 3499 }, o = "questie" }
  t[5642] = { name = { es = "Receta: poción de acción libre", en = "Recipe: Free Action Potion" }, vendor = { 3348, 4226, 5178 }, o = "questie" }
  t[5643] = { name = { es = "Receta: gran poción de ira", en = "Recipe: Great Rage Potion" }, vendor = { 3335, 4226 }, o = "questie" }
  t[5645] = { name = { es = "Ampolla de turmalina llena", en = "Filled Tourmaline Phial" }, obj = { 19551 }, o = "questie" }
  t[5646] = { name = { es = "Vial de agua bendita", en = "Vial of Blessed Water" }, obj = { 138498 }, o = "questie" }
  t[5659] = { name = { es = "Ascuas humeantes", en = "Smoldering Embers" }, drop = { 4036, 4037, 4038 }, pct = { [4036] = 10.0, [4037] = 10.0, [4038] = 10.0 }, o = "questie" }
  t[5664] = { name = { es = "Lanzatralla corroída", en = "Corroded Shrapnel" }, drop = { 4028, 4029, 4030 }, pct = { [4028] = 20.0, [4029] = 20.0, [4030] = 20.0 }, o = "questie" }
  t[5669] = { name = { es = "Restos de polvo de diablo", en = "Dust Devil Debris" }, drop = { 832 }, pct = { [832] = 50.0 }, o = "questie" }
  t[5675] = { name = { es = "Escamas cristalizadas", en = "Crystalized Scales" }, drop = { 4041, 4042, 4044, 4147 }, pct = { [4041] = 20.0, [4042] = 20.0, [4044] = 20.0, [4147] = 20.0 }, o = "questie" }
  t[5686] = { name = { es = "Cabeza de Ordanus", en = "Ordanus' Head" }, drop = { 4273 }, pct = { [4273] = 100.0 }, o = "questie" }
  t[5689] = { name = { es = "Llave de durmiente", en = "Sleepers' Key" }, obj = { 19596 }, o = "questie" }
  t[5690] = { name = { es = "Llave garra", en = "Claw Key" }, obj = { 19597 }, o = "questie" }
  t[5691] = { name = { es = "Llave de la carretilla", en = "Barrow Key" }, obj = { 19598 }, o = "questie" }
  t[5717] = { name = { es = "Cartas de Ventura y Cía.", en = "Venture Co. Letters" }, obj = { 19603 }, o = "questie" }
  t[5718] = { name = { es = "Diseños de ingeniería de Ventura y Cía.", en = "Venture Co. Engineering Plans" }, obj = { 19602 }, o = "questie" }
  t[5734] = { name = { es = "Planos de la Súper Segadora 6000", en = "Super Reaper 6000 Blueprints" }, drop = { 3988 }, pct = { [3988] = 100.0 }, o = "questie" }
  t[5736] = { name = { es = "Brazo mecánico de Gerenzo", en = "Gerenzo's Mechanical Arm" }, drop = { 4202 }, pct = { [4202] = 100.0 }, o = "questie" }
  t[5771] = { name = { es = "Patrón: bolsa de lino rojo", en = "Pattern: Red Linen Bag" }, drop = { 590, 3530, 3531 }, vendor = { 843, 3005, 3556, 4189 }, o = "questie" }
  t[5773] = { name = { es = "Patrón: togas de Arcana", en = "Pattern: Robes of Arcana" }, drop = { 910, 2337, 10760 }, o = "questie" }
  t[5784] = { name = { es = "Escama de múrloc babosa", en = "Slimy Murloc Scale" }, drop = { 548, 422, 578, 127, 171, 391, 458, 517, 520, 544, 545, 645, 1024, 1025, 1026 }, pct = { [548] = 33.3, [422] = 13.3, [578] = 5.3 }, seen = { 548, 422, 578 }, o = "questie" }
  t[5785] = { name = { es = "Escama múrloc gruesa", en = "Thick Murloc Scale" }, drop = { 871, 873, 875, 877, 879, 2374, 2375, 2376, 2377, 4358, 4359, 4360, 4361, 4362, 4363 }, o = "questie" }
  t[5786] = { name = { es = "Patrón: cinturón de escama de múrloc", en = "Pattern: Murloc Scale Belt" }, drop = { 1732, 3385 }, vendor = { 843, 3556, 4186 }, o = "questie" }
  t[5787] = { name = { es = "Patrón: peto de escama de múrloc", en = "Pattern: Murloc Scale Breastplate" }, drop = { 657, 3386 }, vendor = { 843, 3556, 4186 }, o = "questie" }
  t[5788] = { name = { es = "Patrón: armadura múrloc gruesa", en = "Pattern: Thick Murloc Armor" }, drop = { 938, 1160 }, vendor = { 2381, 2393, 2846 }, o = "questie" }
  t[5789] = { name = { es = "Patrón: brazales de escama de múrloc", en = "Pattern: Murloc Scale Bracers" }, drop = { 1561, 2636 }, vendor = { 2846, 4897 }, o = "questie" }
  t[5792] = { name = { es = "Medallón de Filonavaja", en = "Razorflank's Medallion" }, drop = { 4421 }, pct = { [4421] = 100.0 }, o = "questie" }
  t[5793] = { name = { es = "Corazón de Filonavaja", en = "Razorflank's Heart" }, drop = { 4421 }, pct = { [4421] = 100.0 }, o = "questie" }
  t[5794] = { name = { es = "Veneno de escórpido salado", en = "Salty Scorpid Venom" }, drop = { 4140, 4139, 5937 }, pct = { [4140] = 29.0, [4139] = 27.0, [5937] = 16.0 }, o = "questie" }
  t[5795] = { name = { es = "Caparazón de tortuga endurecido", en = "Hardened Tortoise Shell" }, drop = { 4142, 4143, 4144 }, pct = { [4142] = 30.0, [4143] = 30.0, [4144] = 30.0 }, o = "questie" }
  t[5796] = { name = { es = "Aleta dorsal taraceada", en = "Encrusted Tail Fin" }, drop = { 871, 873, 875, 877, 879 }, pct = { [871] = 80.0, [873] = 80.0, [875] = 80.0, [877] = 80.0, [879] = 80.0 }, o = "questie" }
  t[5797] = { name = { es = "Lámina de indurio", en = "Indurium Flake" }, drop = { 2892, 2893, 2894, 6733, 2889, 2890, 2891, 5868 }, pct = { [2892] = 60.0, [2893] = 60.0, [2894] = 60.0, [6733] = 60.0 }, o = "questie" }
  t[5798] = { name = { es = "Partes de coche cohete", en = "Rocket Car Parts" }, obj = { 19868, 19869, 19870, 19871, 19872, 19873 }, o = "questie" }
  t[5801] = { name = { es = "Kraul Guano", en = "Kraul Guano" }, drop = { 4538, 4539, 4425 }, pct = { [4538] = 100.0, [4539] = 100.0 }, o = "questie" }
  t[5803] = { name = { es = "Pizca de polvo onírico", en = "Speck of Dream Dust" }, drop = { 740, 741, 742, 744, 745, 746, 14445 }, pct = { [740] = 20.0, [741] = 20.0, [742] = 20.0, [744] = 20.0, [745] = 20.0, [746] = 20.0, [14445] = 20.0 }, o = "questie" }
  t[5805] = { name = { es = "Corazón de Zeal", en = "Heart of Zeal" }, drop = { 4280, 4281, 4282, 4283, 4284, 4285, 4286, 4287, 4288, 4289, 4290, 4291, 4292, 4293, 4294 }, pct = { [4280] = 80.0, [4281] = 80.0, [4282] = 80.0, [4283] = 80.0, [4284] = 80.0, [4285] = 80.0, [4286] = 80.0, [4287] = 80.0, [4288] = 80.0, [4289] = 80.0, [4290] = 80.0, [4291] = 80.0, [4292] = 80.0, [4293] = 80.0, [4294] = 80.0 }, o = "questie" }
  t[5808] = { name = { es = "Glándula de veneno de Alaorgullo", en = "Pridewing Venom Sac" }, drop = { 4011, 4012, 4013, 4014, 4015, 5928, 210887, 216854 }, pct = { [4011] = 40.0, [4012] = 40.0, [4013] = 40.0, [4014] = 40.0, [4015] = 40.0, [5928] = 40.0 }, o = "questie" }
  t[5809] = { name = { es = "Glándula de veneno de Pico Alto", en = "Highperch Venom Sac" }, drop = { 4107, 4109, 4110, 5934 }, pct = { [4107] = 80.0, [4109] = 80.0, [4110] = 80.0, [5934] = 80.0 }, o = "questie" }
  t[5811] = { name = { es = "Crin de Faucehielo", en = "Frostmaw's Mane" }, drop = { 4504 }, pct = { [4504] = 100.0 }, o = "questie" }
  t[5824] = { name = { es = "Tablilla de Voluntad", en = "Tablet of Will" }, obj = { 142088 }, o = "questie" }
  t[5825] = { name = { es = "Colgante de Treshala", en = "Treshala's Pendant" }, drop = { 4420, 4421, 4424, 4427, 4428, 4435, 4436, 4437, 4438, 4440, 4442, 4515, 4516, 4517, 4518 }, pct = { [4420] = 10.0, [4421] = 10.0, [4424] = 10.0, [4427] = 10.0, [4428] = 10.0, [4435] = 10.0, [4436] = 10.0, [4437] = 10.0, [4438] = 10.0, [4440] = 10.0, [4442] = 10.0, [4515] = 10.0, [4516] = 10.0, [4517] = 10.0, [4518] = 10.0 }, o = "questie" }
  t[5830] = { name = { es = "Cabeza de Kenata", en = "Kenata's Head" }, drop = { 4480 }, pct = { [4480] = 100.0 }, o = "questie" }
  t[5831] = { name = { es = "Cabeza de Fardel", en = "Fardel's Head" }, drop = { 4479 }, pct = { [4479] = 100.0 }, o = "questie" }
  t[5832] = { name = { es = "Cabeza de Marcel", en = "Marcel's Head" }, drop = { 4481 }, pct = { [4481] = 100.0 }, o = "questie" }
  t[5833] = { name = { es = "Mineral indurio", en = "Indurium Ore" }, drop = { 4847, 4850, 4852, 4855, 4860, 4861, 4863, 7011, 7012, 7022, 7023, 7030, 7078, 7175, 7290 }, obj = { 19903 }, o = "questie" }
  t[5834] = { name = { es = "Barril de tabaco de Mok'Morokk", en = "Mok'Morokk's Snuff" }, obj = { 19904 }, o = "questie" }
  t[5835] = { name = { es = "Grog de Mok'Morokk", en = "Mok'Morokk's Grog" }, obj = { 19905 }, o = "questie" }
  t[5836] = { name = { es = "Caja fuerte de Mok'Morokk", en = "Mok'Morokk's Strongbox" }, obj = { 19906 }, o = "questie" }
  t[5837] = { name = { es = "Costilla de Metaleador", en = "Steelsnap's Rib" }, drop = { 4548 }, pct = { [4548] = 100.0 }, o = "questie" }
  t[5840] = { name = { es = "Lengua abrasadora", en = "Searing Tongue" }, drop = { 4323, 4324 }, pct = { [4323] = 25.0, [4324] = 25.0 }, o = "questie" }
  t[5841] = { name = { es = "Corazón abrasador", en = "Searing Heart" }, drop = { 4323, 4324 }, pct = { [4323] = 25.0, [4324] = 25.0 }, o = "questie" }
  t[5842] = { name = { es = "Muestra de mineral bruta", en = "Unrefined Ore Sample" }, drop = { 4113, 4116, 14427 }, pct = { [4113] = 20.0, [4116] = 20.0, [14427] = 20.0 }, o = "questie" }
  t[5843] = { name = { es = "Garra de Grenka", en = "Grenka's Claw" }, drop = { 4490 }, pct = { [4490] = 100.0 }, o = "questie" }
  t[5844] = { name = { es = "Fragmentos de Rok'Alim", en = "Fragments of Rok'Alim" }, drop = { 4499 }, pct = { [4499] = 100.0 }, o = "questie" }
  t[5847] = { name = { es = "Cabeza de Ancalodo", en = "Mirefin Head" }, drop = { 4358, 4359, 4360, 4361, 4362, 4363 }, pct = { [4358] = 33.0, [4359] = 33.0, [4360] = 33.0, [4361] = 33.0, [4362] = 33.0, [4363] = 33.0 }, o = "questie" }
  t[5848] = { name = { es = "Hueso hueco de buitre", en = "Hollow Vulture Bone" }, drop = { 4154, 4158 }, pct = { [4154] = 100.0, [4158] = 100.0 }, o = "questie" }
  t[5852] = { name = { es = "Planos de regulador de combustible", en = "Fuel Regulator Blueprints" }, obj = { 20691 }, o = "questie" }
  t[5853] = { name = { es = "Caparazón de silítido intacto", en = "Intact Silithid Carapace" }, drop = { 4130, 4131, 4132, 4133 }, pct = { [4130] = 80.0, [4131] = 80.0, [4132] = 80.0, [4133] = 80.0 }, o = "questie" }
  t[5854] = { name = { es = "Espolón de silítido", en = "Silithid Talon" }, drop = { 4130, 4131, 4132, 4133 }, pct = { [4130] = 80.0, [4131] = 80.0, [4132] = 80.0, [4133] = 80.0 }, o = "questie" }
  t[5855] = { name = { es = "Corazón de silítido", en = "Silithid Heart" }, drop = { 4130, 4131, 4132, 4133 }, pct = { [4130] = 30.0, [4131] = 30.0, [4132] = 30.0, [4133] = 30.0 }, o = "questie" }
  t[5860] = { name = { es = "Legado de los Aspectos", en = "Legacy of the Aspects" }, obj = { 20725 }, o = "questie" }
  t[5861] = { name = { es = "Comienzos de la amenaza de los no-muertos", en = "Beginnings of the Undead Threat" }, obj = { 20726 }, o = "questie" }
  t[5862] = { name = { es = "Propulsor de seforio", en = "Seaforium Booster" }, obj = { 20727 }, o = "questie" }
  t[5868] = { name = { es = "Ampolla grabada llena", en = "Filled Etched Phial" }, obj = { 20806 }, o = "questie" }
  t[5869] = { name = { es = "Pezuña Partida", en = "Cloven Hoof" }, obj = { 20807 }, o = "questie" }
  t[5876] = { name = { es = "Tubérculo hojazul", en = "Blueleaf Tuber" }, obj = { 20920 }, o = "questie" }
  t[5879] = { name = { es = "Colgante del Crepúsculo", en = "Twilight Pendant" }, drop = { 4809, 4810, 4811, 4812, 4813, 4814 }, pct = { [4809] = 80.0, [4810] = 80.0, [4811] = 80.0, [4812] = 80.0, [4813] = 80.0, [4814] = 80.0 }, o = "questie" }
  t[5880] = { name = { es = "Cajón con agujeros", en = "Crate With Holes" }, obj = { 21277 }, o = "questie" }
  t[5881] = { name = { es = "Cabeza de Kelris", en = "Head of Kelris" }, drop = { 4832 }, pct = { [4832] = 100.0 }, o = "questie" }
  t[5882] = { name = { es = "Documentos de capitán", en = "Captain's Documents" }, obj = { 20925 }, o = "questie" }
  t[5883] = { name = { es = "Lengua Fangorroca bípeda", en = "Forked Mudrock Tongue" }, drop = { 4396, 4397, 4398, 4399, 4400 }, pct = { [4396] = 25.0, [4397] = 25.0, [4398] = 25.0, [4399] = 25.0, [4400] = 25.0 }, o = "questie" }
  t[5884] = { name = { es = "Ojo Niebla Negra sin reventar", en = "Unpopped Darkmist Eye" }, drop = { 4376, 4377, 4378, 4379, 4380 }, pct = { [4376] = 100.0, [4377] = 100.0, [4378] = 100.0, [4379] = 100.0, [4380] = 100.0 }, o = "questie" }
  t[5897] = { name = { es = "Manual de propietario del Husmeador", en = "Snufflenose Owner's Manual" }, obj = { 21530 }, o = "questie" }
  t[5938] = { name = { es = "Pata de reptador prístina", en = "Pristine Crawler Leg" }, drop = { 922, 1088 }, pct = { [922] = 80.0, [1088] = 80.0 }, o = "questie" }
  t[5942] = { name = { es = "Colgante enjoyado", en = "Jeweled Pendant" }, drop = { 4401, 4402, 4403, 4404, 4405, 14236 }, pct = { [4401] = 5.0, [4402] = 5.0, [4403] = 5.0, [4404] = 5.0, [4405] = 5.0, [14236] = 5.0 }, o = "questie" }
  t[5945] = { name = { es = "Diente de Lodomuerto", en = "Deadmire's Tooth" }, drop = { 4841 }, pct = { [4841] = 100.0 }, o = "questie" }
  t[5947] = { name = { es = "Certificado Defias", en = "Defias Docket" }, obj = { 21052 }, o = "questie" }
  t[5952] = { name = { es = "Bulbo raquídeo corrupto", en = "Corrupted Brain Stem" }, drop = { 4788, 4789, 4798, 4799, 4802, 4803, 4805, 4807, 4831, 235325 }, pct = { [4788] = 80.0, [4789] = 80.0, [4798] = 80.0, [4799] = 80.0, [4802] = 80.0, [4803] = 80.0, [4805] = 80.0, [4807] = 80.0, [4831] = 80.0 }, o = "questie" }
  t[5959] = { name = { es = "Glándula de veneno ácido", en = "Acidic Venom Sac" }, drop = { 4411, 4413, 4414, 4415, 4412 }, pct = { [4411] = 25.0, [4413] = 25.0, [4414] = 25.0, [4415] = 25.0, [4412] = 10.0 }, o = "questie" }
  t[5966] = { name = { es = "Guantes de guardián", en = "Guardian Gloves" }, o = "questie" }
  t[5972] = { name = { es = "Patrón: pantalones de cuero refinado", en = "Pattern: Fine Leather Pants" }, drop = { 3, 48, 115, 121, 122, 124, 202, 203, 205, 210, 212, 213, 215, 217, 218 }, obj = { 2847, 2849, 2850, 2852, 2855, 3642, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297 }, o = "questie" }
  t[5973] = { name = { es = "Patrón: leotardos barbáricos", en = "Pattern: Barbaric Leggings" }, vendor = { 2810, 2821, 3958, 4877 }, o = "questie" }
  t[6037] = { name = { es = "Lingote de veraplata", en = "Truesilver Bar" }, obj = { 4149, 153451, 153453, 153454, 181798, 181800, 181802, 181804 }, o = "questie" }
  t[6039] = { name = { es = "Receta: almeja gigante chamuscada", en = "Recipe: Giant Clam Scorcho" }, vendor = { 2664 }, o = "questie" }
  t[6044] = { name = { es = "Diseño: escudo con punta de hierro", en = "Plans: Iron Shield Spike" }, drop = { 3, 48, 202, 203, 205, 206, 210, 212, 215, 217, 429, 431, 432, 433, 434 }, obj = { 2849, 2850, 2852, 2855, 2857, 3714, 3715, 4095, 4096, 4149, 74447, 74448, 75295, 75296, 75297 }, o = "questie" }
  t[6045] = { name = { es = "Diseño: contrapeso de hierro", en = "Plans: Iron Counterweight" }, drop = { 92, 205, 206, 210, 212, 314, 522, 587, 588, 595, 597, 604, 667, 671, 674 }, obj = { 2852, 2855, 2857, 3703, 4095, 4096, 4149, 75296, 75297, 75299, 75300, 105570, 105578, 105579, 105581 }, o = "questie" }
  t[6046] = { name = { es = "Diseño: cadena de acero", en = "Plans: Steel Weapon Chain" }, drop = { 741, 2556, 2572, 2590, 2692, 2717, 4289, 4291, 4292, 4295, 4299, 4300, 4302, 4308, 4540 }, o = "questie" }
  t[6047] = { name = { es = "Diseño: almófar de escamas de oro", en = "Plans: Golden Scale Coif" }, vendor = { 5411 }, o = "questie" }
  t[6048] = { name = { es = "Poción de protección de las Sombras", en = "Shadow Protection Potion" }, o = "questie" }
  t[6053] = { name = { es = "Receta: poción de protección Sagrada", en = "Recipe: Holy Protection Potion" }, vendor = { 1685, 3134, 3490 }, o = "questie" }
  t[6054] = { name = { es = "Receta: poción de protección de las Sombras", en = "Recipe: Shadow Protection Potion" }, vendor = { 2393, 3956 }, o = "questie" }
  t[6055] = { name = { es = "Receta: poción de protección de Fuego", en = "Recipe: Fire Protection Potion" }, vendor = { 2380, 4083 }, o = "questie" }
  t[6056] = { name = { es = "Receta: poción de Protección de Escarcha", en = "Recipe: Frost Protection Potion" }, vendor = { 2812, 2848 }, o = "questie" }
  t[6057] = { name = { es = "Receta: poción de protección de Naturaleza", en = "Recipe: Nature Protection Potion" }, vendor = { 2848, 5594, 8157, 8158 }, o = "questie" }
  t[6065] = { name = { es = "Ensayos sobre convergencia dimensional de Khadgar", en = "Khadgar's Essays on Dimensional Convergence" }, drop = { 764, 765, 766, 1081 }, pct = { [764] = 5.0, [765] = 5.0, [766] = 5.0, [1081] = 5.0 }, o = "questie" }
  t[6066] = { name = { es = "Cabeza de kan Dez'hepah", en = "Khan Dez'hepah's Head" }, drop = { 5600 }, pct = { [5600] = 100.0 }, o = "questie" }
  t[6067] = { name = { es = "Oreja centauro", en = "Centaur Ear" }, drop = { 4632, 4633, 4634, 4635, 4636, 4637, 4638, 4639, 4640, 4641, 4642, 4643, 4644, 4645, 4646 }, pct = { [4632] = 20.0, [4633] = 20.0, [4634] = 20.0, [4635] = 20.0, [4636] = 20.0, [4637] = 20.0, [4638] = 20.0, [4639] = 20.0, [4640] = 20.0, [4641] = 20.0, [4642] = 20.0, [4643] = 20.0, [4644] = 20.0, [4645] = 20.0, [4646] = 20.0 }, o = "questie" }
  t[6068] = { name = { es = "Receta: aceite de las Sombras", en = "Recipe: Shadow Oil" }, vendor = { 2481, 4878 }, o = "questie" }
  t[6069] = { name = { es = "Carne secada de forma rudimentaria", en = "Crudely Dried Meat" }, obj = { 22245 }, o = "questie" }
  t[6071] = { name = { es = "Cristal draenetista", en = "Draenethyst Crystal" }, obj = { 22550 }, o = "questie" }
  t[6072] = { name = { es = "Cabeza de kan Jehn", en = "Khan Jehn's Head" }, drop = { 5601 }, pct = { [5601] = 100.0 }, o = "questie" }
  t[6073] = { name = { es = "Cabeza de kan Shaka", en = "Khan Shaka's Head" }, drop = { 5602 }, pct = { [5602] = 100.0 }, o = "questie" }
  t[6074] = { name = { es = "Boquilla de cuerno de guerra", en = "War Horn Mouthpiece" }, drop = { 4654, 4655, 4656, 4657, 4658, 4659, 6069, 6070, 4704 }, pct = { [4654] = 8.0, [4655] = 8.0, [4656] = 8.0, [4657] = 8.0, [4658] = 8.0, [4659] = 8.0, [6069] = 8.0, [6070] = 8.0 }, o = "questie" }
  t[6077] = { name = { es = "Fragmento de llave Maraudine", en = "Maraudine Key Fragment" }, drop = { 5402 }, pct = { [5402] = 100.0 }, o = "questie" }
  t[6079] = { name = { es = "Talismán rudimentario", en = "Crude Charm" }, drop = { 4633, 4635, 4632, 4634, 4636, 4637, 12976, 12977 }, pct = { [4633] = 30.0, [4635] = 30.0, [4632] = 20.0, [4634] = 20.0, [4636] = 20.0, [4637] = 20.0, [12976] = 20.0, [12977] = 20.0 }, o = "questie" }
  t[6080] = { name = { es = "Corazón de pantera de las Sombras", en = "Shadow Panther Heart" }, drop = { 768, 229984 }, pct = { [768] = 35.0 }, o = "questie" }
  t[6081] = { name = { es = "Hongos de lodazal", en = "Mire Lord Fungus" }, drop = { 1081 }, pct = { [1081] = 100.0 }, o = "questie" }
  t[6082] = { name = { es = "Tumor de zancudo de las profundidades", en = "Deepstrider Tumor" }, drop = { 4686, 4687 }, pct = { [4686] = 100.0, [4687] = 100.0 }, o = "questie" }
  t[6083] = { name = { es = "Lágrimas rotas", en = "Broken Tears" }, obj = { 22246 }, o = "questie" }
  t[6146] = { name = { es = "Madera a la deriva desecada", en = "Sundried Driftwood" }, obj = { 24798 }, o = "questie" }
  t[6166] = { name = { es = "Mandíbula de coyote", en = "Coyote Jawbone" }, drop = { 2727, 2728, 2729, 2730 }, pct = { [2727] = 80.0, [2728] = 80.0, [2729] = 80.0, [2730] = 80.0 }, o = "questie" }
  t[6168] = { name = { es = "Garra de pargos denteserra", en = "Sawtooth Snapper Claw" }, drop = { 1087 }, pct = { [1087] = 80.0 }, o = "questie" }
  t[6169] = { name = { es = "Costillar de Denteserra sin preparar", en = "Unprepared Sawtooth Flank" }, drop = { 1082, 1087 }, pct = { [1082] = 25.0, [1087] = 25.0 }, o = "questie" }
  t[6170] = { name = { es = "Componentes de zahorí", en = "Wizards' Reagents" }, obj = { 28024 }, o = "questie" }
  t[6175] = { name = { es = "Artefacto Atal'ai", en = "Atal'ai Artifact" }, obj = { 30854, 30855, 30856 }, o = "questie" }
  t[6181] = { name = { es = "Fetiche de Hakkar", en = "Fetish of Hakkar" }, drop = { 5243, 5256, 5259, 5261, 5263, 5267, 5269, 5270, 5271, 5273, 5399, 5400, 5401, 5710, 5711 }, pct = { [5243] = 40.0, [5256] = 40.0, [5259] = 40.0, [5261] = 40.0, [5263] = 40.0, [5267] = 40.0, [5269] = 40.0, [5270] = 40.0, [5271] = 40.0, [5273] = 40.0, [5399] = 40.0, [5400] = 40.0, [5401] = 40.0, [5710] = 40.0, [5711] = 40.0 }, o = "questie" }
  t[6184] = { name = { es = "Pata de reptador monstruoso", en = "Monstrous Crawler Leg" }, drop = { 1088 }, pct = { [1088] = 12.0 }, o = "questie" }
  t[6190] = { name = { es = "Fragmento draenetista", en = "Draenethyst Shard" }, drop = { 5622 }, pct = { [5622] = 100.0 }, o = "questie" }
  t[6211] = { name = { es = "Receta: elixir de fuerza de ogro", en = "Recipe: Elixir of Ogre's Strength" }, drop = { 3, 48, 202, 203, 205, 206, 210, 212, 429, 431, 432, 433, 435, 436, 437 }, obj = { 2849, 2850, 2852, 2855, 2857, 3714, 3715, 4095, 4096, 4149, 74447, 74448, 75295, 75296, 75297 }, o = "questie" }
  t[6212] = { name = { es = "Cabeza de Jammal'an", en = "Head of Jammal'an" }, drop = { 5710 }, pct = { [5710] = 100.0 }, o = "questie" }
  t[6217] = { name = { es = "Vara de cobre", en = "Copper Rod" }, vendor = { 66, 777, 843, 960, 989, 1148, 1250, 1286, 1318, 1456, 1465, 1692, 2118, 2225, 2381 }, o = "questie" }
  t[6245] = { name = { es = "Cartera de Karnitol", en = "Karnitol's Satchel" }, drop = { 4716, 4719 }, pct = { [4716] = 20.0, [4719] = 20.0 }, o = "questie" }
  t[6246] = { name = { es = "Garra de Odio Feroz", en = "Hatefury Claw" }, drop = { 4670, 4671, 4672, 4673, 4674, 4675, 14225 }, pct = { [4670] = 30.0, [4671] = 30.0, [4672] = 30.0, [4673] = 30.0, [4674] = 30.0, [4675] = 30.0, [14225] = 30.0 }, o = "questie" }
  t[6247] = { name = { es = "Cuerno de Odio Feroz", en = "Hatefury Horn" }, drop = { 4670, 4671, 4672, 4673, 4674, 4675, 14225 }, pct = { [4670] = 30.0, [4671] = 30.0, [4672] = 30.0, [4673] = 30.0, [4674] = 30.0, [4675] = 30.0, [14225] = 30.0 }, o = "questie" }
  t[6248] = { name = { es = "Veneno Scorpashi", en = "Scorpashi Venom" }, drop = { 4696, 4697, 4699 }, pct = { [4696] = 50.0, [4697] = 50.0, [4699] = 50.0 }, o = "questie" }
  t[6249] = { name = { es = "Pellejo de kodo mayor", en = "Aged Kodo Hide" }, drop = { 4700, 11597 }, pct = { [4700] = 100.0 }, o = "questie" }
  t[6250] = { name = { es = "Cerebro de can manáfago", en = "Felhound Brain" }, drop = { 4678, 4681, 4685 }, pct = { [4678] = 100.0, [4681] = 100.0, [4685] = 100.0 }, o = "questie" }
  t[6251] = { name = { es = "Ala abisal", en = "Nether Wing" }, drop = { 4679, 4682, 4684 }, pct = { [4679] = 100.0, [4682] = 100.0, [4684] = 100.0 }, o = "questie" }
  t[6252] = { name = { es = "Sangre de Guardiavil", en = "Doomwarder Blood" }, drop = { 4680, 5760, 14226, 4683 }, pct = { [4680] = 100.0, [5760] = 100.0, [14226] = 100.0 }, o = "questie" }
  t[6257] = { name = { es = "Mollejas de Roc", en = "Roc Gizzard" }, drop = { 5428, 5429, 5430 }, pct = { [5428] = 75.0, [5429] = 75.0, [5430] = 75.0 }, o = "questie" }
  t[6258] = { name = { es = "Hígado de Cueracero", en = "Ironfur Liver" }, drop = { 5272, 5274, 5268 }, pct = { [5272] = 75.0, [5274] = 75.0, [5268] = 15.0 }, o = "questie" }
  t[6259] = { name = { es = "Hígado Groddoc", en = "Groddoc Liver" }, drop = { 5260, 5262, 5264 }, pct = { [5260] = 30.0, [5262] = 30.0 }, o = "questie" }
  t[6260] = { name = { es = "Tinte azul", en = "Blue Dye" }, vendor = { 66, 843, 1250, 1347, 1454, 1465, 1474, 1672, 1692, 2118, 2225, 2394, 2668, 2669, 2670 }, o = "questie" }
  t[6261] = { name = { es = "Tinte naranja", en = "Orange Dye" }, vendor = { 1347, 1454, 1474, 1672, 2394, 2668, 2669, 2670, 2672, 2697, 2698, 2699, 2816, 2819, 2846 }, o = "questie" }
  t[6270] = { name = { es = "Patrón: jubón de lino azul", en = "Pattern: Blue Linen Vest" }, vendor = { 66, 3364, 3522, 4189 }, o = "questie" }
  t[6271] = { name = { es = "Patrón: jubón de lino rojo", en = "Pattern: Red Linen Vest" }, drop = { 285 }, pct = { [285] = 3.7 }, seen = { 285 }, obj = { 2847, 2849, 2850, 3714, 3715, 75293, 106319, 111095 }, o = "questie" }
  t[6272] = { name = { es = "Patrón: toga de lino azul", en = "Pattern: Blue Linen Robe" }, vendor = { 1250, 3485, 3499, 3556, 4168 }, o = "questie" }
  t[6274] = { name = { es = "Patrón: mono azul", en = "Pattern: Blue Overalls" }, vendor = { 843, 1347, 2394, 3364 }, o = "questie" }
  t[6275] = { name = { es = "Patrón: toga de fiel superior", en = "Pattern: Greater Adept's Robe" }, vendor = { 1454, 1474, 2669, 4168, 4577 }, o = "questie" }
  t[6281] = { name = { es = "Calavera armadósea", en = "Rattlecage Skull" }, drop = { 1890 }, pct = { [1890] = 80.0 }, o = "questie" }
  t[6283] = { name = { es = "El libro de Ur", en = "The Book of Ur" }, obj = { 36738 }, o = "questie" }
  t[6285] = { name = { es = "Grimorio de Egalin", en = "Egalin's Grimoire" }, obj = { 37098 }, o = "questie" }
  t[6288] = { name = { es = "Tablilla Atal'ai", en = "Atal'ai Tablet" }, obj = { 37099 }, o = "questie" }
  t[6289] = { name = { es = "Pargo de loco boquilargo crudo", en = "Raw Longjaw Mud Snapper" }, drop = { 422, 126, 127, 171, 391, 456, 458, 513, 515, 517, 519, 520, 545, 548, 578 }, pct = { [422] = 13.3, [126] = 10.0 }, seen = { 422, 126 }, o = "questie" }
  t[6291] = { name = { es = "Pececito luminoso crudo", en = "Raw Brilliant Smallfish" }, o = "questie" }
  t[6303] = { name = { es = "Caballa suave cruda", en = "Raw Slitherskin Mackerel" }, drop = { 285, 732, 46, 735, 1543, 1544, 1545, 1910, 1911, 3103, 3104, 3105, 3141, 248278, 250282 }, pct = { [285] = 7.4 }, seen = { 285, 732 }, o = "questie" }
  t[6308] = { name = { es = "Siluro mostacherizo crudo", en = "Raw Bristle Whisker Catfish" }, drop = { 544, 905, 1024, 1025, 1026, 1027, 1028, 1029, 1259, 1418, 2188, 2369, 2370, 2371, 2374 }, o = "questie" }
  t[6312] = { name = { es = "Corazón de Dalin", en = "Dalin's Heart" }, drop = { 5682 }, pct = { [5682] = 100.0 }, o = "questie" }
  t[6313] = { name = { es = "Corazón de Corma", en = "Corma's Heart" }, drop = { 5683 }, pct = { [5683] = 100.0 }, o = "questie" }
  t[6317] = { name = { es = "Frenesí del lago crudo", en = "Raw Loch Frenzy" }, drop = { 1193 }, o = "questie" }
  t[6325] = { name = { es = "Receta: pececito luminoso", en = "Recipe: Brilliant Smallfish" }, vendor = { 66, 1684, 3029, 3550, 4265, 4574, 5494, 5940, 8508 }, o = "questie" }
  t[6326] = { name = { es = "Receta: caballa suave", en = "Recipe: Slitherskin Mackerel" }, vendor = { 3550, 4305, 5162, 5942, 10118, 257006 }, o = "questie" }
  t[6328] = { name = { es = "Receta: pargo de lodo boquilargo", en = "Recipe: Longjaw Mud Snapper" }, vendor = { 66, 1684, 3027, 4265, 4574, 5162, 5748, 5940, 257006 }, o = "questie" }
  t[6329] = { name = { es = "Receta: delicia de furia de Loch Modan", en = "Recipe: Loch Frenzy Delight" }, vendor = { 1684 }, o = "questie" }
  t[6330] = { name = { es = "Receta: siluro mostacherizo", en = "Recipe: Bristle Whisker Catfish" }, vendor = { 2383, 2397, 3027, 3029, 3497, 4553, 5494, 260487 }, o = "questie" }
  t[6338] = { name = { es = "Vara de plata", en = "Silver Rod" }, o = "questie" }
  t[6342] = { name = { es = "Fórmula: Encantar torso: intelecto menor", en = "Formula: Enchant Chest - Minor Intellect" }, drop = { 2186 }, obj = { 2039, 2847, 2849, 2850, 3642, 3714, 3715, 75293, 106319, 111095, 152608, 152618 }, vendor = { 1318, 3012, 3346, 4228, 4617, 5158, 5757, 5758, 15419, 257004, 257020 }, o = "questie" }
  t[6344] = { name = { es = "Fórmula: encantar brazal: espíritu menor", en = "Formula: Enchant Bracer - Minor Spirit" }, drop = { 3, 36, 48, 95, 98, 114, 115, 117, 121, 122, 123, 124, 126, 127, 154 }, obj = { 2847, 2849, 2850, 3642, 3714, 3715, 74447, 74448, 75293, 75295, 75298, 106319, 111095, 152608, 152618 }, o = "questie" }
  t[6346] = { name = { es = "Fórmula: Encantar torso: intelecto inferior", en = "Formula: Enchant Chest - Lesser Intellect" }, vendor = { 3346, 5757 }, o = "questie" }
  t[6347] = { name = { es = "Fórmula: encantar brazal: fuerza menor", en = "Formula: Enchant Bracer - Minor Strength" }, drop = { 3, 48, 95, 98, 114, 115, 117, 121, 122, 123, 124, 126, 127, 154, 157 }, obj = { 2847, 2849, 2850, 3642, 3714, 3715, 74447, 74448, 75293, 75295, 75298, 106319, 111095, 152608, 152618 }, o = "questie" }
  t[6348] = { name = { es = "Fórmula: encantar arma: bestiacida menor", en = "Formula: Enchant Weapon - Minor Beastslayer" }, drop = { 114, 3, 36, 48, 95, 98, 115, 117, 121, 122, 123, 124, 126, 127, 154 }, pct = { [114] = 1.7 }, seen = { 114 }, obj = { 2847, 2849, 2850, 2852, 2855, 3642, 3714, 3715, 4095, 4096, 74447, 74448, 75293, 75295, 75296 }, o = "questie" }
  t[6349] = { name = { es = "Fórmula: encantar arma de 2M: intelecto inferior", en = "Formula: Enchant 2H Weapon - Lesser Intellect" }, vendor = { 3012, 3346, 5158 }, o = "questie" }
  t[6358] = { name = { es = "Bocanegra graso", en = "Oily Blackmouth" }, o = "questie" }
  t[6359] = { name = { es = "Pargo de Fuego", en = "Firefin Snapper" }, o = "questie" }
  t[6361] = { name = { es = "Atún blanco arco iris crudo", en = "Raw Rainbow Fin Albacore" }, drop = { 1193, 1224, 2173, 2174, 2185, 2187, 3461, 3641, 3653, 5435, 6033, 8236, 12123 }, o = "questie" }
  t[6362] = { name = { es = "Bacalao Piedrescama crudo", en = "Raw Rockscale Cod" }, drop = { 871, 873, 875, 877, 879, 2595, 2596, 2779, 4143, 4144, 4358, 4359, 4360, 4361, 4362 }, o = "questie" }
  t[6368] = { name = { es = "Receta: atún blanco arco iris", en = "Recipe: Rainbow Fin Albacore" }, vendor = { 3178, 3333, 3497, 4305, 4307, 4553, 5494, 5748, 5942, 10118, 260487 }, o = "questie" }
  t[6369] = { name = { es = "Receta: bacalao Piedrescama", en = "Recipe: Rockscale Cod" }, vendor = { 2383, 2664, 3178, 3333, 4307, 4574, 5162, 12033, 12962 }, o = "questie" }
  t[6370] = { name = { es = "Aceite bocanegra", en = "Blackmouth Oil" }, o = "questie" }
  t[6371] = { name = { es = "Aceite de fuego", en = "Fire Oil" }, o = "questie" }
  t[6375] = { name = { es = "Fórmula: encantar brazal: espíritu inferior", en = "Formula: Enchant Bracer - Lesser Spirit" }, drop = { 3, 48, 115, 122, 124, 127, 154, 202, 203, 205, 206, 210, 212, 213, 215 }, obj = { 2847, 2849, 2850, 2852, 2855, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297, 75298 }, o = "questie" }
  t[6377] = { name = { es = "Fórmula: encantar botas: agilidad menor", en = "Formula: Enchant Boots - Minor Agility" }, vendor = { 3012, 3537 }, o = "questie" }
  t[6390] = { name = { es = "Patrón: camisa azul con estilo", en = "Pattern: Stylish Blue Shirt" }, drop = { 3, 48, 98, 115, 122, 127, 154, 202, 203, 206, 210, 212, 213, 215, 217 }, obj = { 2847, 2849, 2850, 2852, 2855, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297, 75298 }, o = "questie" }
  t[6391] = { name = { es = "Patrón: camisa verde con estilo", en = "Pattern: Stylish Green Shirt" }, drop = { 1191, 3, 48, 115, 121, 122, 124, 127, 202, 203, 206, 210, 213, 215, 217 }, seen = { 1191 }, obj = { 2847, 2849, 2850, 2852, 2855, 3642, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297 }, o = "questie" }
  t[6401] = { name = { es = "Patrón: camisa de seda oscura", en = "Pattern: Dark Silk Shirt" }, vendor = { 2394, 2669 }, o = "questie" }
  t[6435] = { name = { es = "Gema ardiente imbuida", en = "Infused Burning Gem" }, drop = { 4663, 4664, 4665, 4666, 4667, 4668, 4705, 13019 }, o = "questie" }
  t[6441] = { name = { es = "Cabellera Acechasombras", en = "Shadowstalker Scalp" }, drop = { 4674 }, pct = { [4674] = 33.0 }, o = "questie" }
  t[6442] = { name = { es = "Cristal del oráculo", en = "Oracle Crystal" }, drop = { 4718 }, pct = { [4718] = 100.0 }, o = "questie" }
  t[6443] = { name = { es = "Pellejo descarriado", en = "Deviate Hide" }, drop = { 3630, 3631, 3632, 3633, 3634, 3636, 3637, 3641, 3653, 3654, 3674, 5048, 5053, 5056, 5755 }, pct = { [3630] = 80.0, [3631] = 80.0, [3632] = 80.0, [3633] = 80.0, [3634] = 80.0, [3636] = 80.0, [3637] = 80.0, [3641] = 80.0, [3653] = 80.0, [3654] = 80.0, [3674] = 80.0, [5048] = 80.0, [5053] = 80.0, [5056] = 80.0, [5755] = 80.0 }, o = "questie" }
  t[6452] = { name = { es = "Antídoto", en = "Anti-Venom" }, o = "questie" }
  t[6453] = { name = { es = "Antídoto fuerte", en = "Strong Anti-Venom" }, o = "questie" }
  t[6454] = { name = { es = "Manual: antídoto fuerte", en = "Manual: Strong Anti-Venom" }, drop = { 3, 48, 202, 203, 205, 206, 210, 212, 215, 232, 334, 429, 432, 434, 435 }, obj = { 2849, 2850, 2852, 2855, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297, 75298, 75299 }, o = "questie" }
  t[6464] = { name = { es = "Esencia de lamentos", en = "Wailing Essence" }, drop = { 3638, 3640, 5763, 5776, 5777, 5778 }, pct = { [3638] = 100.0, [3640] = 100.0, [5763] = 100.0 }, o = "questie" }
  t[6470] = { name = { es = "Escama desviada", en = "Deviate Scale" }, drop = { 3630, 3631, 3632, 3633, 3634, 3636, 3637, 3641, 3653, 3654, 3674, 5048, 5053, 5056, 5755 }, o = "questie" }
  t[6471] = { name = { es = "Escama desviada perfecta", en = "Perfect Deviate Scale" }, drop = { 3630, 3631, 3632, 3633, 3634, 3636, 3637, 3641, 3653, 3654, 3674, 5048, 5053, 5056, 5755 }, o = "questie" }
  t[6474] = { name = { es = "Patrón: capa de escamas desviadas", en = "Pattern: Deviate Scale Cloak" }, vendor = { 5783 }, o = "questie" }
  t[6475] = { name = { es = "Patrón: guantes de escamas desviadas", en = "Pattern: Deviate Scale Gloves" }, vendor = { 5783 }, o = "questie" }
  t[6486] = { name = { es = "Escama chamuscada", en = "Singed Scale" }, drop = { 3130, 3131 }, pct = { [3130] = 80.0, [3131] = 80.0 }, o = "questie" }
  t[6487] = { name = { es = "Cabeza vil familiar", en = "Vile Familiar Head" }, drop = { 3101 }, pct = { [3101] = 80.0 }, o = "questie" }
  t[6522] = { name = { es = "Pez descarriado", en = "Deviate Fish" }, o = "questie" }
  t[6529] = { name = { es = "Adorno lustroso", en = "Shiny Bauble" }, obj = { 612092 }, vendor = { 66, 777, 843, 1250, 1465, 1678, 1684, 1692, 2118, 2225, 2383, 2626, 3029, 3081, 3168 }, o = "questie" }
  t[6530] = { name = { es = "Reptadores nocturnos", en = "Nightcrawlers" }, obj = { 612092 }, vendor = { 777, 843, 960, 989, 1148, 1286, 1456, 1465, 1678, 1684, 2225, 2381, 2383, 2393, 2626 }, o = "questie" }
  t[6534] = { name = { es = "Lingotes de acero forjado", en = "Forged Steel Bars" }, obj = { 58369 }, o = "questie" }
  t[6535] = { name = { es = "Tablilla de Verga", en = "Tablet of Verga" }, obj = { 58595 }, o = "questie" }
  t[6634] = { name = { es = "Ungüento de ritual", en = "Ritual Salve" }, drop = { 2953 }, pct = { [2953] = 80.0 }, o = "questie" }
  t[6637] = { name = { es = "Sapta de agua", en = "Water Sapta" }, vendor = { 5901 }, o = "questie" }
  t[6640] = { name = { es = "Capucha de acechador vil", en = "Felstalker Hoof" }, drop = { 3102 }, pct = { [3102] = 80.0 }, o = "questie" }
  t[6652] = { name = { es = "Faltriquera de componentes", en = "Reagent Pouch" }, drop = { 1166, 3199 }, pct = { [1166] = 7.1, [3199] = 75.0 }, seen = { 1166 }, o = "questie" }
  t[6655] = { name = { es = "Ascua resplandeciente", en = "Glowing Ember" }, drop = { 5893, 268763 }, pct = { [5893] = 100.0 }, seen = { 5893 }, o = "questie" }
  t[6661] = { name = { es = "Receta: delicia desviada sabrosa", en = "Recipe: Savory Deviate Delight" }, drop = { 3234, 3235, 3236, 3237, 3238, 3239, 3240, 3241, 3242, 3243, 3244, 3245, 3246, 3247, 3248 }, o = "questie" }
  t[6662] = { name = { es = "Elixir de crecimiento gigante", en = "Elixir of Giant Growth" }, o = "questie" }
  t[6663] = { name = { es = "Receta: elixir de crecimiento gigante", en = "Recipe: Elixir of Giant Growth" }, drop = { 3234, 3236, 3238, 3239, 3240, 3241, 3242, 3243, 3244, 3245, 3246, 3247, 3248, 3249, 3250 }, o = "questie" }
  t[6672] = { name = { es = "Esquema: bomba cegadora", en = "Schematic: Flash Bomb" }, drop = { 7800 }, o = "questie" }
  t[6684] = { name = { es = "Vara de mando de Husmeador", en = "Snufflenose Command Stick" }, obj = { 68865 }, o = "questie" }
  t[6712] = { name = { es = "Cerradura de prácticas", en = "Practice Lock" }, drop = { 3928, 11656, 12856 }, obj = { 19021 }, o = "questie" }
  t[6716] = { name = { es = "Esquema: dinamita EZ-Thro", en = "Schematic: EZ-Thro Dynamite" }, drop = { 114, 3, 36, 95, 98, 115, 121, 122, 124, 126, 127, 154, 157, 171, 199 }, pct = { [114] = 1.7 }, seen = { 114 }, obj = { 2847, 2849, 2850, 2852, 2855, 3642, 3714, 3715, 4095, 4096, 74447, 74448, 75293, 75295, 75296 }, o = "questie" }
  t[6753] = { name = { es = "Talismán de plumas", en = "Feather Charm" }, drop = { 946 }, pct = { [946] = 80.0 }, o = "questie" }
  t[6767] = { name = { es = "Colgante de Tyranis", en = "Tyranis' Pendant" }, drop = { 5643, 5825 }, pct = { [5643] = 100.0 }, o = "questie" }
  t[6782] = { name = { es = "Placa del alguacil Haggard", en = "Marshal Haggard's Badge" }, obj = { 85563 }, o = "questie" }
  t[6785] = { name = { es = "Poderes del vacío", en = "Powers of the Void" }, obj = { 83763 }, o = "questie" }
  t[6799] = { name = { es = "Cabeza de Vejrek", en = "Vejrek's Head" }, drop = { 6113 }, pct = { [6113] = 100.0 }, o = "questie" }
  t[6800] = { name = { es = "Mineral umbrío", en = "Umbral Ore" }, obj = { 85562 }, o = "questie" }
  t[6805] = { name = { es = "Cuerno de Vorlus", en = "Horn of Vorlus" }, drop = { 6128 }, pct = { [6128] = 100.0 }, o = "questie" }
  t[6808] = { name = { es = "Mineral de elunita", en = "Elunite Ore" }, obj = { 86492 }, o = "questie" }
  t[6809] = { name = { es = "Medallón de Elura", en = "Elura's Medallion" }, drop = { 6133 }, pct = { [6133] = 100.0 }, o = "questie" }
  t[6810] = { name = { es = "Gargantilla de Surena", en = "Surena's Choker" }, drop = { 881 }, pct = { [881] = 100.0 }, o = "questie" }
end bloque() end
do local function bloque()
  t[6838] = { name = { es = "Colmillo de araña abrasado", en = "Scorched Spider Fang" }, drop = { 1111, 4040, 211967 }, pct = { [1111] = 100.0, [4040] = 100.0 }, o = "questie" }
  t[6839] = { name = { es = "Cuerno carbonizado", en = "Charred Horn" }, drop = { 4031, 4032 }, pct = { [4031] = 80.0, [4032] = 80.0 }, o = "questie" }
  t[6840] = { name = { es = "Cuerno galvanizado", en = "Galvanized Horn" }, drop = { 6167 }, pct = { [6167] = 80.0 }, o = "questie" }
  t[6841] = { name = { es = "Vial de flogisto", en = "Vial of Phlogiston" }, drop = { 6168 }, pct = { [6168] = 100.0 }, o = "questie" }
  t[6844] = { name = { es = "Sangre ardiente", en = "Burning Blood" }, drop = { 205, 206, 533, 898, 920 }, pct = { [205] = 80.0, [206] = 80.0, [533] = 80.0, [898] = 80.0, [920] = 80.0 }, o = "questie" }
  t[6845] = { name = { es = "Roca ardiente", en = "Burning Rock" }, drop = { 6170, 259897 }, pct = { [6170] = 80.0 }, o = "questie" }
  t[6846] = { name = { es = "Pergamino Defias", en = "Defias Script" }, drop = { 474, 6866 }, pct = { [474] = 50.0 }, o = "questie" }
  t[6847] = { name = { es = "Guión Hierro Negro", en = "Dark Iron Script" }, drop = { 6123 }, pct = { [6123] = 50.0 }, o = "questie" }
  t[6848] = { name = { es = "Coral abrasador", en = "Searing Coral" }, obj = { 89634 }, o = "questie" }
  t[6849] = { name = { es = "Concha asolada", en = "Sunscorched Shell" }, obj = { 89635 }, o = "questie" }
  t[6887] = { name = { es = "Serviola moteada", en = "Spotted Yellowtail" }, drop = { 379, 2651, 2652, 2655, 2656, 2691, 2693, 2926, 3662, 3691, 3692, 3693, 3694, 3695, 4466 }, obj = { 153470 }, vendor = { 1678, 1684, 2834, 3086, 3178, 3497, 3540, 4200, 4221, 4305, 4307, 6727, 7943, 8931 }, o = "questie" }
  t[6889] = { name = { es = "Huevo pequeño", en = "Small Egg" }, drop = { 1109, 428, 1995, 199, 10158, 10159, 12138, 154, 1194, 1996, 1997, 2969, 2970, 2971, 10157 }, pct = { [1109] = 66.7, [428] = 60.0, [1995] = 58.8, [199] = 27.3 }, seen = { 1109, 428, 1995, 199, 10158, 10159, 12138 }, o = "questie" }
  t[6892] = { name = { es = "Receta: carne de oso ahumado", en = "Recipe: Smoked Bear Meat" }, vendor = { 1465, 3556 }, o = "questie" }
  t[6894] = { name = { es = "Corazón espirálico", en = "Whirlwind Heart" }, drop = { 6239 }, pct = { [6239] = 100.0 }, o = "questie" }
  t[6895] = { name = { es = "Martillo de herrería de Jordan", en = "Jordan's Smithing Hammer" }, obj = { 91138 }, o = "questie" }
  t[6912] = { name = { es = "Duramen", en = "Heartswood" }, obj = { 93192 }, o = "questie" }
  t[6914] = { name = { es = "Fragmento Soran'ruk", en = "Soran'ruk Fragment" }, drop = { 4809 }, pct = { [4809] = 100.0 }, o = "questie" }
  t[6915] = { name = { es = "Fragmento de Soran'ruk grande", en = "Large Soran'ruk Fragment" }, drop = { 3855 }, pct = { [3855] = 20.0 }, o = "questie" }
  t[6930] = { name = { es = "Vara de Mediación", en = "Rod of Channeling" }, drop = { 1038, 1057, 275046 }, pct = { [1038] = 80.0, [1057] = 80.0 }, o = "questie" }
  t[6931] = { name = { es = "Escrito mohoso", en = "Moldy Tome" }, obj = { 92013 }, o = "questie" }
  t[6952] = { name = { es = "Pelaje de oso grueso", en = "Thick Bear Fur" }, drop = { 1128, 1196, 1129, 246589 }, pct = { [1128] = 80.0, [1196] = 80.0 }, o = "questie" }
  t[6989] = { name = { es = "Vial de sangre de odio feroz", en = "Vial of Hatefury Blood" }, drop = { 4670, 4671, 4672, 4673, 4674, 4675, 14225 }, pct = { [4670] = 40.0, [4671] = 40.0, [4672] = 40.0, [4673] = 40.0, [4674] = 40.0, [4675] = 40.0, [14225] = 40.0 }, o = "questie" }
  t[6990] = { name = { es = "Piedra infernal inferior", en = "Lesser Infernal Stone" }, drop = { 4676, 11937 }, pct = { [4676] = 50.0, [11937] = 50.0 }, o = "questie" }
  t[6991] = { name = { es = "Carbón humeante", en = "Smoldering Coal" }, drop = { 2760 }, pct = { [2760] = 30.0 }, o = "questie" }
  t[6992] = { name = { es = "Envío de mineral de Jordan", en = "Jordan's Ore Shipment" }, obj = { 92420 }, o = "questie" }
  t[6993] = { name = { es = "Envío de mineral refinado de Jordan", en = "Jordan's Refined Ore Shipment" }, drop = { 6241 }, o = "questie" }
  t[6994] = { name = { es = "Madera de roble de Piedrablanca", en = "Whitestone Oak Lumber" }, drop = { 641 }, pct = { [641] = 100.0 }, o = "questie" }
  t[6995] = { name = { es = "Gema kor corrupta", en = "Corrupted Kor Gem" }, drop = { 4802, 4803, 4805, 235325 }, pct = { [4802] = 50.0, [4803] = 50.0, [4805] = 50.0 }, o = "questie" }
  t[6997] = { name = { es = "Manuscrito andrajoso", en = "Tattered Manuscript" }, obj = { 92423 }, o = "questie" }
  t[7067] = { name = { es = "Elemental de tierra", en = "Elemental Earth" }, drop = { 14464, 2592, 92, 2735, 2258, 2359, 11747, 7136, 7137, 15208, 7031, 4120, 2791, 11746, 7032 }, pct = { [14464] = 66.0, [2592] = 9.9, [92] = 9.6, [2735] = 8.8, [2258] = 8.4, [2359] = 7.1, [11747] = 6.0, [7136] = 5.7, [7137] = 5.6, [15208] = 5.4, [7031] = 5.3, [4120] = 5.0, [2791] = 4.9, [11746] = 4.9, [7032] = 4.9 }, o = "questie" }
  t[7068] = { name = { es = "Elemental de Fuego", en = "Elemental Fire" }, drop = { 14461, 9779, 2760, 9777, 9776, 15203, 12056, 9376, 8281, 9879, 12264, 12259, 12098, 9878, 12118 }, pct = { [14461] = 72.7, [9779] = 14.0, [2760] = 11.1, [9777] = 9.9, [9776] = 9.1, [15203] = 9.0, [12056] = 7.4, [9376] = 6.5, [8281] = 6.5, [9879] = 6.3, [12264] = 6.2, [12259] = 5.9, [12098] = 5.9, [9878] = 5.9, [12118] = 5.9 }, o = "questie" }
  t[7069] = { name = { es = "Elemental de aire", en = "Elemental Air" }, drop = { 14454, 2762, 9377, 11576, 11577, 11578, 6239, 8667, 15220, 9397, 11744, 14478, 14455, 11745, 15212 }, pct = { [14454] = 64.5, [2762] = 12.9, [9377] = 12.5, [11576] = 12.4, [11577] = 12.0, [11578] = 10.8, [6239] = 8.2, [8667] = 7.3, [15220] = 6.5, [9397] = 6.2, [11744] = 6.2, [14478] = 5.4, [14455] = 4.5, [11745] = 4.3, [15212] = 4.2 }, o = "questie" }
  t[7070] = { name = { es = "Elemental de agua", en = "Elemental Water" }, drop = { 14457, 14269, 13280, 2794, 691, 15305, 5461, 8837, 10756, 5462, 8519, 8520, 8522, 8521, 7132 }, pct = { [14457] = 65.6, [14269] = 36.7, [13280] = 22.0, [2794] = 13.6, [691] = 9.1, [15305] = 7.4, [5461] = 7.1, [8837] = 6.6, [10756] = 6.4, [5462] = 6.2, [8519] = 6.0, [8520] = 5.9, [8522] = 5.8, [8521] = 5.8, [7132] = 5.5 }, o = "questie" }
  t[7071] = { name = { es = "Hebilla de hierro", en = "Iron Buckle" }, o = "questie" }
  t[7072] = { name = { es = "Escama Naga", en = "Naga Scale" }, drop = { 2368, 2369, 2370, 2371, 2595, 2596, 2779, 4711, 4712, 4713, 4714, 4715, 4716, 4718, 4719 }, o = "questie" }
  t[7075] = { name = { es = "Núcleo de tierra", en = "Core of Earth" }, drop = { 14464, 15208, 15205, 11988, 12057, 7031, 7032, 7135, 11746, 14462, 7136, 2919, 11747, 7137, 15307 }, pct = { [14464] = 65.0, [15208] = 8.9, [15205] = 8.4, [11988] = 6.4, [12057] = 6.1, [7031] = 5.2, [7032] = 5.2, [7135] = 5.0, [11746] = 4.9, [14462] = 4.8, [7136] = 4.7, [2919] = 4.5, [11747] = 4.2, [7137] = 4.2, [15307] = 4.1 }, o = "questie" }
  t[7076] = { name = { es = "Esencia de tierra", en = "Essence of Earth" }, drop = { 2755, 6560, 7031, 7032, 7135, 7136, 7137, 8278, 10119, 11658, 11659, 11665, 11746, 11747, 11988 }, obj = { 181068, 181069 }, o = "questie" }
  t[7077] = { name = { es = "Corazón de fuego", en = "Heart of Fire" }, drop = { 14461, 15206, 12056, 11988, 9879, 9878, 12264, 12098, 12259, 12118, 9376, 8281, 6521, 6520, 8909 }, pct = { [14461] = 73.9, [15206] = 10.5, [12056] = 7.5, [11988] = 6.5, [9879] = 6.5, [9878] = 6.5, [12264] = 6.4, [12098] = 6.2, [12259] = 6.2, [12118] = 6.2, [9376] = 6.0, [8281] = 5.8, [6521] = 5.7, [6520] = 5.7, [8909] = 5.1 }, o = "questie" }
  t[7078] = { name = { es = "Esencia de Fuego", en = "Essence of Fire" }, drop = { 15203, 12098, 14461, 12259, 12264, 11988, 12118, 12056, 11502, 11663, 11662, 11664, 12119, 11661, 11658 }, pct = { [15203] = 84.0, [12098] = 83.8, [14461] = 83.0, [12259] = 79.4, [12264] = 76.7, [11988] = 76.6, [12118] = 74.6, [12056] = 73.7, [11502] = 50.4, [11663] = 39.6, [11662] = 36.8, [11664] = 36.5, [12119] = 36.4, [11661] = 35.5, [11658] = 16.6 }, o = "questie" }
  t[7079] = { name = { es = "Globo de agua", en = "Globe of Water" }, drop = { 14457, 13280, 15207, 8837, 7132, 13696, 15305, 5461, 8519, 5462, 8520, 8521, 8522, 14458, 15211 }, pct = { [14457] = 66.9, [13280] = 14.3, [15207] = 7.9, [8837] = 7.7, [7132] = 7.7, [13696] = 7.7, [15305] = 7.6, [5461] = 6.1, [8519] = 6.1, [5462] = 5.9, [8520] = 5.8, [8521] = 5.6, [8522] = 5.4, [14458] = 5.0, [15211] = 3.8 }, o = "questie" }
  t[7080] = { name = { es = "Esencia de agua", en = "Essence of Water" }, drop = { 15305, 14457, 13280, 15207, 7132, 15211, 8521, 14458, 8522, 8519, 8520, 13279 }, pct = { [15305] = 80.6, [14457] = 79.1, [13280] = 13.1, [15207] = 6.9, [7132] = 5.6, [15211] = 4.5, [8521] = 3.1, [14458] = 3.0, [8522] = 2.8, [8519] = 2.4, [8520] = 2.3 }, o = "questie" }
  t[7081] = { name = { es = "Aliento del Viento", en = "Breath of Wind" }, drop = { 14454, 8667, 9397, 6239, 15220, 15204, 11744, 11745, 14455, 14478, 15212, 11739, 11804 }, pct = { [14454] = 62.0, [8667] = 33.6, [9397] = 24.4, [6239] = 17.8, [15220] = 9.6, [15204] = 7.8, [11744] = 6.3, [11745] = 5.0, [14455] = 4.7, [14478] = 4.0, [15212] = 3.6 }, o = "questie" }
  t[7082] = { name = { es = "Esencia de aire", en = "Essence of Air" }, drop = { 11744, 11745, 14454, 14455, 14478, 15204, 15212, 15220, 269756 }, o = "questie" }
  t[7083] = { name = { es = "Gema kor purificada", en = "Purified Kor Gem" }, drop = { 3649 }, o = "questie" }
  t[7084] = { name = { es = "Patrón: sobrehombros de seda carmesíes", en = "Pattern: Crimson Silk Shoulders" }, drop = { 92, 314, 587, 588, 595, 597, 660, 667, 671, 678, 682, 684, 686, 687, 689 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 131978, 131979, 141979, 142184, 153462 }, o = "questie" }
  t[7085] = { name = { es = "Patrón: hombreras azur", en = "Pattern: Azure Shoulders" }, drop = { 92, 587, 588, 597, 660, 667, 669, 671, 672, 674, 682, 683, 684, 685, 686 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 153462 }, o = "questie" }
  t[7086] = { name = { es = "Patrón: cinturón de seda terránea", en = "Pattern: Earthen Silk Belt" }, drop = { 92, 232, 412, 587, 597, 660, 667, 671, 679, 680, 681, 684, 686, 687, 690 }, obj = { 2714, 2855, 2857, 4149, 105570, 105578, 105579, 105581, 141979, 153462 }, o = "questie" }
  t[7087] = { name = { es = "Patrón: capa de seda carmesí", en = "Pattern: Crimson Silk Cloak" }, vendor = { 2670, 251997 }, o = "questie" }
  t[7088] = { name = { es = "Patrón: toga de seda carmesí", en = "Pattern: Crimson Silk Robe" }, vendor = { 6568, 260570 }, o = "questie" }
  t[7089] = { name = { es = "Patrón: capa de seda azur", en = "Pattern: Azure Silk Cloak" }, vendor = { 6574, 6576, 251997 }, o = "questie" }
  t[7090] = { name = { es = "Patrón: armadura de seda verde", en = "Pattern: Green Silk Armor" }, drop = { 92, 205, 206, 210, 212, 314, 412, 431, 522, 533, 570, 587, 588, 595, 597 }, obj = { 2852, 2855, 2857, 4095, 4096, 4149, 75296, 75297, 75299, 75300, 105570, 105578, 105579, 105581, 153462 }, o = "questie" }
  t[7091] = { name = { es = "Patrón: guantes de fe verdadera", en = "Pattern: Truefaith Gloves" }, drop = { 3, 48, 202, 203, 205, 206, 210, 212, 218, 429, 431, 432, 433, 435, 436 }, obj = { 2849, 2850, 2852, 2855, 2857, 3714, 3715, 4095, 4096, 4149, 74447, 74448, 75295, 75296, 75297 }, o = "questie" }
  t[7092] = { name = { es = "Patrón: manos de Oscuridad", en = "Pattern: Hands of Darkness" }, drop = { 48, 202, 203, 205, 206, 210, 212, 300, 334, 429, 432, 433, 434, 435, 436 }, obj = { 2849, 2850, 2852, 2855, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297, 75298, 75299 }, o = "questie" }
  t[7114] = { name = { es = "Patrón: guantes de seda azur", en = "Pattern: Azure Silk Gloves" }, vendor = { 2679, 9636 }, o = "questie" }
  t[7119] = { name = { es = "Antena retorcida", en = "Twitching Antenna" }, drop = { 3250, 3251, 3252, 3253, 3503, 232921 }, pct = { [3250] = 100.0, [3251] = 100.0, [3252] = 100.0, [3253] = 100.0, [3503] = 100.0 }, o = "questie" }
  t[7126] = { name = { es = "Lingote de hierro humeante", en = "Smoky Iron Ingot" }, drop = { 3998, 3999, 4001, 4002, 4003, 4004 }, pct = { [3998] = 80.0, [3999] = 80.0, [4001] = 80.0, [4002] = 80.0, [4003] = 80.0, [4004] = 80.0 }, o = "questie" }
  t[7127] = { name = { es = "Azurita en polvo", en = "Powdered Azurite" }, drop = { 2269 }, pct = { [2269] = 80.0 }, o = "questie" }
  t[7128] = { name = { es = "Capucha de sátiro sin rajar", en = "Uncloven Satyr Hoof" }, drop = { 3752, 3754, 3755, 3757, 3758, 3759, 3762, 3763, 3765, 3767, 3770, 3771, 228920 }, pct = { [3752] = 80.0, [3754] = 80.0, [3755] = 80.0, [3757] = 80.0, [3758] = 80.0, [3759] = 80.0, [3762] = 80.0, [3763] = 80.0, [3765] = 80.0, [3767] = 80.0, [3770] = 80.0, [3771] = 80.0 }, o = "questie" }
  t[7134] = { name = { es = "Tibia de Faucedraco robusta", en = "Sturdy Dragonmaw Shinbone" }, drop = { 1034, 1035, 1036, 1038, 1057 }, o = "questie" }
  t[7191] = { name = { es = "Cableado fusionado", en = "Fused Wiring" }, drop = { 2447, 2674, 2676, 4260, 6226, 6227, 6230, 6232, 6234, 8447, 9096, 10319, 10371, 10398, 10419 }, o = "questie" }
  t[7192] = { name = { es = "Esquema: botas cohete goblin", en = "Schematic: Goblin Rocket Boots" }, drop = { 7800 }, o = "questie" }
  t[7206] = { name = { es = "Muestra de agua del Lago Espejo", en = "Mirror Lake Water Sample" }, obj = { 174794 }, o = "questie" }
  t[7209] = { name = { es = "Cartera de Tazan", en = "Tazan's Satchel" }, drop = { 6494 }, pct = { [6494] = 100.0 }, o = "questie" }
  t[7226] = { name = { es = "Trastónitor maguitronic", en = "Mage-tastic Gizmonitor" }, obj = { 102984 }, o = "questie" }
  t[7227] = { name = { es = "Bocas de dragón de Balnir", en = "Balnir Snapdragons" }, obj = { 102985 }, o = "questie" }
  t[7228] = { name = { es = "Helado de frambuesa de Tigule.", en = "Tigule's Strawberry Ice Cream" }, vendor = { 6496, 14480, 14481, 15353, 15354 }, o = "questie" }
  t[7231] = { name = { es = "Carta de presentación de Astor", en = "Astor's Letter of Introduction" }, drop = { 6497 }, pct = { [6497] = 100.0 }, o = "questie" }
  t[7247] = { name = { es = "Cofre de arcas de contención", en = "Chest of Containment Coffers" }, obj = { 105174 }, o = "questie" }
  t[7249] = { name = { es = "Gema cargada de la falla", en = "Charged Rift Gem" }, obj = { 271 }, o = "questie" }
  t[7266] = { name = { es = "Tratado de Ur sobre la magia de las Sombras", en = "Ur's Treatise on Shadow Magic" }, obj = { 103628 }, o = "questie" }
  t[7267] = { name = { es = "Seda de araña prístina", en = "Pristine Spider Silk" }, drop = { 949, 930 }, pct = { [949] = 100.0, [930] = 18.0 }, o = "questie" }
  t[7268] = { name = { es = "Muestra de agua Xavian", en = "Xavian Water Sample" }, obj = { 174797 }, o = "questie" }
  t[7270] = { name = { es = "Cabello de la Hermana sonriente", en = "Laughing Sister's Hair" }, drop = { 4054 }, pct = { [4054] = 100.0 }, o = "questie" }
  t[7272] = { name = { es = "Zarza electrificada", en = "Bolt Charged Bramble" }, obj = { 103662 }, o = "questie" }
  t[7274] = { name = { es = "Rituales de Poder", en = "Rituals of Power" }, obj = { 103664 }, o = "questie" }
  t[7286] = { name = { es = "Escama de cría negra", en = "Black Whelp Scale" }, drop = { 441 }, pct = { [441] = 44.4 }, seen = { 441 }, o = "questie" }
  t[7287] = { name = { es = "Escama de cachorro rojo", en = "Red Whelp Scale" }, o = "questie" }
  t[7288] = { name = { es = "Patrón: pantalones de cuero basto", en = "Pattern: Rugged Leather Pants" }, obj = { 2847, 2849, 2850, 3642, 3714, 3715, 75293, 106319, 111095, 152608, 152618 }, o = "questie" }
  t[7289] = { name = { es = "Patrón: capa de cría negra", en = "Pattern: Black Whelp Cloak" }, vendor = { 2697 }, o = "questie" }
  t[7290] = { name = { es = "Patrón: guantes de cría de dragón roja", en = "Pattern: Red Whelp Gloves" }, vendor = { 2679 }, o = "questie" }
  t[7291] = { name = { es = "Orbe infernal", en = "Infernal Orb" }, drop = { 4668 }, pct = { [4668] = 100.0 }, o = "questie" }
  t[7292] = { name = { es = "Arca de contención llena", en = "Filled Containment Coffer" }, obj = { 103574 }, o = "questie" }
  t[7293] = { name = { es = "Gema de maná Dalaran", en = "Dalaran Mana Gem" }, drop = { 1867, 1888, 1889, 1912, 1913, 1914, 1915, 3577, 3578, 246668, 246692, 246694, 246695, 246699, 246700 }, pct = { [1867] = 80.0, [1888] = 80.0, [1889] = 80.0, [1912] = 80.0, [1913] = 80.0, [1914] = 80.0, [1915] = 80.0, [3577] = 80.0, [3578] = 80.0 }, o = "questie" }
  t[7294] = { name = { es = "Libro de contabilidad de Andron", en = "Andron's Ledger" }, obj = { 103600 }, o = "questie" }
  t[7306] = { name = { es = "Cabeza de Fenwick", en = "Fenwick's Head" }, drop = { 6570 }, pct = { [6570] = 100.0 }, o = "questie" }
  t[7308] = { name = { es = "Canto de Manifestación", en = "Cantation of Manifestation" }, obj = { 105175 }, o = "questie" }
  t[7309] = { name = { es = "Informe de estado Dalaran", en = "Dalaran Status Report" }, obj = { 103815 }, o = "questie" }
  t[7343] = { name = { es = "Llave inglesa de Bingles", en = "Bingles' Wrench" }, obj = { 104564 }, o = "questie" }
  t[7345] = { name = { es = "Destornillador de Bingles", en = "Bingles' Screwdriver" }, obj = { 104569 }, o = "questie" }
  t[7346] = { name = { es = "Martillo de Bingles", en = "Bingles' Hammer" }, obj = { 104574 }, o = "questie" }
  t[7360] = { name = { es = "Patrón: guantes de cuero oscuro", en = "Pattern: Dark Leather Gloves" }, drop = { 3, 202, 203, 205, 206, 210, 212, 215, 335, 412, 429, 431, 432, 433, 434 }, obj = { 2847, 2849, 2850, 2852, 2855, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297, 75298 }, o = "questie" }
  t[7361] = { name = { es = "Patrón: guantes de herborista", en = "Pattern: Herbalist's Gloves" }, vendor = { 6731 }, o = "questie" }
  t[7362] = { name = { es = "Patrón: hombreras de cuero terráneo", en = "Pattern: Earthen Leather Shoulders" }, vendor = { 3537 }, o = "questie" }
  t[7363] = { name = { es = "Patrón: guantes de ratero", en = "Pattern: Pilferer's Gloves" }, drop = { 3, 48, 202, 203, 205, 206, 210, 212, 215, 300, 314, 345, 397, 431, 432 }, obj = { 2849, 2850, 2852, 2855, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297, 75298, 75299 }, o = "questie" }
  t[7364] = { name = { es = "Patrón: guantes terráneos pesados", en = "Pattern: Heavy Earthen Gloves" }, drop = { 3, 48, 202, 203, 205, 206, 210, 212, 215, 300, 345, 429, 431, 433, 434 }, obj = { 2714, 2849, 2850, 2852, 2855, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297, 75298 }, o = "questie" }
  t[7365] = { name = { es = "Dentrituradora goblin", en = "Gnoam Sprecklesprocket" }, drop = { 642 }, pct = { [642] = 100.0 }, o = "questie" }
  t[7371] = { name = { es = "Carcaj pesado", en = "Heavy Quiver" }, vendor = { 1287, 4602, 7976 }, o = "questie" }
  t[7376] = { name = { es = "Cartucho de Bingles", en = "Bingles' Blastencapper" }, obj = { 104575 }, o = "questie" }
  t[7387] = { name = { es = "Cinturón oscurecido", en = "Dusky Belt" }, o = "questie" }
  t[7392] = { name = { es = "Escama de cría verde", en = "Green Whelp Scale" }, o = "questie" }
  t[7428] = { name = { es = "Pellejo de gato de las Sombras", en = "Shadowcat Hide" }, o = "questie" }
  t[7449] = { name = { es = "Patrón: leotardos de cuero oscurecido", en = "Pattern: Dusky Leather Leggings" }, drop = { 92, 205, 206, 210, 212, 334, 412, 522, 533, 570, 587, 588, 595, 597, 604 }, obj = { 2852, 2855, 2857, 3703, 4095, 4096, 4149, 75296, 75297, 75299, 75300, 105570, 105578, 105579, 105581 }, o = "questie" }
  t[7450] = { name = { es = "Patrón: armadura de cría verde", en = "Pattern: Green Whelp Armor" }, drop = { 92, 205, 206, 210, 212, 314, 412, 522, 533, 587, 588, 595, 597, 660, 667 }, obj = { 2714, 2852, 2855, 2857, 3703, 4095, 4096, 4149, 75296, 75297, 75299, 75300, 105570, 105578, 105579 }, o = "questie" }
  t[7451] = { name = { es = "Patrón: brazales de cría verde", en = "Pattern: Green Whelp Bracers" }, vendor = { 4225, 7852, 7854 }, o = "questie" }
  t[7452] = { name = { es = "Patrón: botas oscurecidas", en = "Pattern: Dusky Boots" }, drop = { 92, 684, 728, 772, 1096, 1114, 1144, 1561, 2242, 2246, 2248, 2251, 2574, 2590, 2591 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 153451, 153462 }, o = "questie" }
  t[7453] = { name = { es = "Patrón: botas veloces", en = "Pattern: Swift Boots" }, drop = { 92, 587, 595, 597, 660, 667, 671, 674, 681, 682, 684, 686, 687, 689, 690 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 141979, 153451, 153462 }, o = "questie" }
  t[7498] = { name = { es = "Parte superior de la llave de Gelkak", en = "Top of Gelkak's Key" }, drop = { 2323 }, pct = { [2323] = 20.0 }, o = "questie" }
  t[7499] = { name = { es = "Mitad de la llave de Gelkak", en = "Middle of Gelkak's Key" }, drop = { 2207, 2208, 2201, 2202, 2203, 2204, 2205, 2206, 10323 }, pct = { [2207] = 10.0, [2208] = 10.0, [2201] = 1.0, [2202] = 1.0, [2203] = 1.0, [2204] = 1.0, [2205] = 1.0, [2206] = 1.0, [10323] = 1.0 }, o = "questie" }
  t[7500] = { name = { es = "Parte inferior de la llave de Gelkak", en = "Bottom of Gelkak's Key" }, drop = { 2236, 2233 }, pct = { [2236] = 20.0, [2233] = 5.0 }, o = "questie" }
  t[7560] = { name = { es = "Esquema: mando universal gnómico", en = "Schematic: Gnomish Universal Remote" }, drop = { 7800 }, vendor = { 5175, 6730 }, o = "questie" }
  t[7566] = { name = { es = "Espada de la familia de Agamand", en = "Agamand Family Sword" }, obj = { 105169 }, o = "questie" }
  t[7567] = { name = { es = "Hacha de la familia de Agamand", en = "Agamand Family Axe" }, obj = { 105170 }, o = "questie" }
  t[7568] = { name = { es = "Daga de la familia de Agamand", en = "Agamand Family Dagger" }, obj = { 105171 }, o = "questie" }
  t[7569] = { name = { es = "Maza de la familia de Agamand", en = "Agamand Family Mace" }, obj = { 105172 }, o = "questie" }
  t[7613] = { name = { es = "Patrón: armadura de cuero verde", en = "Pattern: Green Leather Armor" }, vendor = { 2679, 2698 }, o = "questie" }
  t[7666] = { name = { es = "Collar destrozado", en = "Shattered Necklace" }, drop = { 4852, 4851, 4856, 4845, 4846, 4844 }, pct = { [4852] = 14.3, [4851] = 13.2, [4856] = 10.3, [4845] = 7.7, [4846] = 7.1, [4844] = 6.7 }, o = "questie" }
  t[7669] = { name = { es = "Rubí del collar destrozado", en = "Shattered Necklace Ruby" }, obj = { 113757 }, o = "questie" }
  t[7670] = { name = { es = "Zafiro del collar destrozado", en = "Shattered Necklace Sapphire" }, drop = { 4854 }, pct = { [4854] = 100.0 }, o = "questie" }
  t[7671] = { name = { es = "Topacio del collar destrozado", en = "Shattered Necklace Topaz" }, obj = { 125477 }, o = "questie" }
  t[7672] = { name = { es = "Fuente de poder del collar destrozado", en = "Shattered Necklace Power Source" }, drop = { 2748 }, pct = { [2748] = 100.0 }, o = "questie" }
  t[7675] = { name = { es = "Calendario de envíos Defias", en = "Defias Shipping Schedule" }, drop = { 6846 }, pct = { [6846] = 100.0 }, o = "questie" }
  t[7737] = { name = { es = "Diario de Sethir", en = "Sethir's Journal" }, drop = { 6909 }, o = "questie" }
  t[7742] = { name = { es = "Esquema: aparato de invisibilidad gnómico", en = "Schematic: Gnomish Cloaking Device" }, drop = { 7800 }, vendor = { 6777 }, o = "questie" }
  t[7769] = { name = { es = "Bota marrón llena", en = "Filled Brown Waterskin" }, obj = { 107046 }, o = "questie" }
  t[7770] = { name = { es = "Bota azul llena", en = "Filled Blue Waterskin" }, obj = { 107047 }, o = "questie" }
  t[7771] = { name = { es = "Bota roja llena", en = "Filled Red Waterskin" }, obj = { 107045 }, o = "questie" }
  t[7812] = { name = { es = "Brazales de manifestaciones corruptas", en = "Corrupt Manifestation's Bracers" }, drop = { 5894 }, pct = { [5894] = 100.0 }, o = "questie" }
  t[7846] = { name = { es = "Colmillo de coyote de risco", en = "Crag Coyote Fang" }, drop = { 2727, 2728, 2729, 2730 }, pct = { [2727] = 80.0, [2728] = 80.0, [2729] = 80.0, [2730] = 80.0 }, o = "questie" }
  t[7847] = { name = { es = "Molleja de águila ratonera", en = "Buzzard Gizzard" }, drop = { 2831, 2829, 2830, 6013 }, pct = { [2831] = 20.0, [2829] = 15.0, [2830] = 5.0 }, o = "questie" }
  t[7848] = { name = { es = "Fragmento de roca elemental", en = "Rock Elemental Shard" }, drop = { 2735, 2736, 2791, 92, 2745, 2752, 2919, 8278, 232422 }, pct = { [2735] = 20.0, [2736] = 20.0, [2791] = 20.0, [92] = 15.0, [2745] = 15.0, [2752] = 15.0, [2919] = 15.0, [8278] = 15.0 }, o = "questie" }
  t[7867] = { name = { es = "Vasija de sangre de dragón", en = "Vessel of Dragon's Blood" }, drop = { 2726 }, o = "questie" }
  t[7871] = { name = { es = "Muestra de robo", en = "Token of Thievery" }, obj = { 121264 }, o = "questie" }
  t[7906] = { name = { es = "Cuernos de Nez'ra", en = "Horns of Nez'ra" }, drop = { 334, 435, 436, 437, 440, 485, 486, 615, 4064, 4065, 4462, 4463, 4464, 214519 }, pct = { [334] = 100.0, [435] = 100.0, [436] = 100.0, [437] = 100.0, [440] = 100.0, [485] = 100.0, [486] = 100.0, [615] = 100.0, [4064] = 100.0, [4065] = 100.0, [4462] = 100.0, [4463] = 100.0, [4464] = 100.0 }, o = "questie" }
  t[7908] = { name = { es = "Diario de Klaven Mortwake", en = "Klaven Mortwake's Journal" }, obj = { 123214 }, o = "questie" }
  t[7909] = { name = { es = "Aguamarina", en = "Aquamarine" }, drop = { 92, 193, 429, 597, 660, 667, 669, 670, 671, 672, 674, 675, 676, 677, 678 }, obj = { 1735, 2040, 2047, 2855, 2857, 4149, 73939, 105570, 105578, 105579, 105581, 123309, 123310, 141979, 142184 }, o = "questie" }
  t[7910] = { name = { es = "Rubí estrella", en = "Star Ruby" }, obj = { 324, 2040, 2047, 4149, 123309, 123310, 123848, 141979, 142184, 150079, 150081, 150082, 153451, 153453, 153454 }, o = "questie" }
  t[7911] = { name = { es = "Veraplata", en = "Truesilver Ore" }, drop = { 92, 678, 680, 750, 751, 756, 767, 978, 1551, 1559, 1561, 1563, 1564, 1784, 1787 }, obj = { 2047, 2855, 2857, 4149, 105570, 105578, 105579, 105581, 123309, 131978, 131979, 150081, 153451, 153453, 153462 }, o = "questie" }
  t[7912] = { name = { es = "Piedra sólida", en = "Solid Stone" }, drop = { 92, 667, 674, 678, 679, 680, 687, 710, 730, 747, 750, 751, 752, 756, 767 }, obj = { 2040, 2852, 2855, 2857, 4095, 4096, 4149, 75296, 75297, 75299, 75300, 105570, 105578, 105579, 105581 }, o = "questie" }
  t[7923] = { name = { es = "Llave de la torre Defias", en = "Defias Tower Key" }, drop = { 7051 }, pct = { [7051] = 100.0 }, o = "questie" }
  t[7966] = { name = { es = "Piedra de pulir sólida", en = "Solid Grinding Stone" }, o = "questie" }
  t[7968] = { name = { es = "Tesoro de los Mares del Sur", en = "Southsea Treasure" }, drop = { 7168 }, pct = { [7168] = 97.5 }, o = "questie" }
  t[7971] = { name = { es = "Perla negra", en = "Black Pearl" }, drop = { 922, 1087, 1088, 1791, 1809, 2043, 2408, 2505, 2544, 2659, 2680, 2791, 2817, 2852, 4374 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 153451 }, o = "questie" }
  t[7972] = { name = { es = "Icor de no-muerto", en = "Ichor of Undeath" }, drop = { 7524, 12378, 7523, 7370, 12380, 12377, 12379, 3094, 12263, 8540, 8523, 8524, 7864, 8545, 8539 }, pct = { [7524] = 13.4, [12378] = 13.3, [7523] = 13.2, [7370] = 13.1, [12380] = 12.9, [12377] = 12.0, [12379] = 11.1, [3094] = 11.1, [12263] = 11.0, [8540] = 10.8, [8523] = 10.7, [8524] = 10.3, [7864] = 10.2, [8545] = 10.0, [8539] = 9.6 }, o = "questie" }
  t[7974] = { name = { es = "Carne de almeja sabrosa", en = "Zesty Clam Meat" }, o = "questie" }
  t[7975] = { name = { es = "Diseño: pantalones de mitril pesado", en = "Plans: Heavy Mithril Pants" }, drop = { 92, 597, 667, 669, 671, 674, 677, 678, 680, 686, 687, 690, 691, 696, 709 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 141979, 153451, 153462 }, o = "questie" }
  t[7976] = { name = { es = "Diseño: escudo con punta de mitril", en = "Plans: Mithril Shield Spike" }, drop = { 193, 672, 684, 687, 709, 710, 742, 751, 871, 1088, 1551, 1557, 1561, 1563, 1783 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 141979, 142184, 153451, 153462 }, o = "questie" }
  t[7989] = { name = { es = "Diseño: aguijones de mitril", en = "Plans: Mithril Spurs" }, drop = { 193, 669, 677, 679, 687, 710, 745, 747, 750, 751, 783, 784, 818, 1087, 1088 }, obj = { 4149, 141979, 153451, 153453, 153462, 179697 }, o = "questie" }
  t[7990] = { name = { es = "Diseño: yelmo de mitril pesado", en = "Plans: Heavy Mithril Helm" }, drop = { 193, 679, 687, 709, 730, 750, 782, 818, 1060, 1491, 1493, 1550, 1557, 1558, 1561 }, obj = { 4149, 141979, 153451, 153453, 153462, 153464, 153469, 179697 }, o = "questie" }
  t[7991] = { name = { es = "Diseño: hombreras de placas de mitril", en = "Plans: Mithril Plate Shoulders" }, drop = { 1061, 1783, 1791, 1793, 1827, 2648, 2649, 2725, 2852, 2929, 4853, 5224, 5254, 5259, 5267 }, obj = { 4149, 153451, 153453, 153462, 179697 }, o = "questie" }
  t[7992] = { name = { es = "Diseño: hacha azul relumbrante", en = "Plans: Blue Glittering Axe" }, drop = { 92, 193, 597, 660, 667, 669, 671, 674, 679, 680, 684, 687, 690, 696, 709 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 141979, 142184, 153451, 153462 }, o = "questie" }
  t[7993] = { name = { es = "Diseño: estoque de mitril deslumbrante", en = "Plans: Dazzling Mithril Rapier" }, drop = { 193, 676, 680, 687, 710, 742, 744, 746, 752, 1488, 1489, 1492, 1561, 1562, 1564 }, obj = { 4149, 141979, 153451, 153453, 153462, 179697 }, o = "questie" }
  t[7995] = { name = { es = "Diseño: brazales de placas de mitril", en = "Plans: Mithril Plate Bracers" }, vendor = { 8161, 8176 }, o = "questie" }
  t[8009] = { name = { es = "Piedra de energía de dentrio", en = "Dentrium Power Stone" }, drop = { 4844, 4845, 4846, 4847, 4848, 4849, 7030, 7091, 7290 }, pct = { [4844] = 40.0, [4845] = 40.0, [4846] = 40.0, [4847] = 40.0, [4848] = 40.0, [4849] = 40.0, [7030] = 40.0, [7091] = 40.0, [7290] = 40.0 }, o = "questie" }
  t[8026] = { name = { es = "Tesoro de la familia Garrett", en = "Garrett Family Treasure" }, obj = { 124388 }, o = "questie" }
  t[8027] = { name = { es = "Tesoro de Krom Brazorrecio", en = "Krom Stoutarm's Treasure" }, obj = { 124389 }, o = "questie" }
  t[8028] = { name = { es = "Diseño: martillo de mitril con runas", en = "Plans: Runed Mithril Hammer" }, drop = { 1783, 1791, 1795, 1834, 1884, 1907, 2641, 2645, 2647, 2655, 2680, 2725, 2726, 2852, 2924 }, obj = { 4149, 153451, 153453, 153462, 179697 }, o = "questie" }
  t[8029] = { name = { es = "Diseño: hoja de mitril maligna", en = "Plans: Wicked Mithril Blade" }, drop = { 92, 193, 597, 667, 669, 670, 671, 672, 674, 676, 677, 678, 679, 680, 684 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 141979, 142184, 153451, 153453, 153462, 153464, 153469 }, o = "questie" }
  t[8030] = { name = { es = "Diseño: shiv de ébano", en = "Plans: Ebon Shiv" }, vendor = { 11278 }, o = "questie" }
  t[8047] = { name = { es = "Seta magenta", en = "Magenta Fungus Cap" }, obj = { 126049, 128293 }, o = "questie" }
  t[8048] = { name = { es = "Cazasueños Esmeralda", en = "Emerald Dreamcatcher" }, obj = { 126158 }, o = "questie" }
  t[8052] = { name = { es = "Piedra de energía An'Alleum", en = "An'Alleum Power Stone" }, drop = { 4844, 4845, 4846, 4847, 4848, 4849, 7030, 7091, 7290 }, pct = { [4844] = 55.0, [4845] = 55.0, [4846] = 55.0, [4847] = 55.0, [4848] = 55.0, [4849] = 55.0, [7030] = 55.0, [7091] = 55.0, [7290] = 55.0 }, o = "questie" }
  t[8053] = { name = { es = "Fuente de poder obsidiano", en = "Obsidian Power Source" }, drop = { 7023 }, pct = { [7023] = 100.0 }, o = "questie" }
  t[8072] = { name = { es = "Llave de la torre de Silixiz", en = "Silixiz's Tower Key" }, drop = { 7287 }, pct = { [7287] = 100.0 }, o = "questie" }
  t[8073] = { name = { es = "Carretilla de mezcla modificada de Zanzil", en = "Cache of Zanzil's Altered Mixture" }, obj = { 129127 }, o = "questie" }
  t[8074] = { name = { es = "Cabeza de Gallywix", en = "Gallywix's Head" }, drop = { 7288 }, pct = { [7288] = 100.0 }, o = "questie" }
  t[8136] = { name = { es = "Tumor gigantesco", en = "Gargantuan Tumor" }, drop = { 2166 }, pct = { [2166] = 100.0 }, seen = { 2166 }, o = "questie" }
  t[8146] = { name = { es = "Garra maligna", en = "Wicked Claw" }, drop = { 682, 684, 685, 686, 687, 689, 690, 728, 729, 730, 731, 736, 740, 741, 767 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 153451, 153453 }, o = "questie" }
  t[8150] = { name = { es = "Sal de roca", en = "Deeprock Salt" }, drop = { 5470, 5469, 2723, 10120, 5853, 2763, 5854, 4872, 2551, 4857, 4860, 12206, 7039, 6147, 6560 }, pct = { [5470] = 40.4, [5469] = 40.2, [2723] = 37.3, [10120] = 32.7, [5853] = 28.7, [2763] = 28.6, [5854] = 28.1, [4872] = 27.8, [2551] = 27.0, [4857] = 26.9, [4860] = 26.2, [12206] = 26.0, [7039] = 25.3, [6147] = 23.5, [6560] = 23.1 }, o = "questie" }
  t[8151] = { name = { es = "Frasco de mojo", en = "Flask of Mojo" }, drop = { 667, 669, 670, 672, 696, 780, 781, 782, 783, 784, 1061, 1062, 2530, 2558, 2605 }, obj = { 141596 }, o = "questie" }
  t[8152] = { name = { es = "Frasco de gran mojo", en = "Flask of Big Mojo" }, drop = { 5401, 2534, 1490, 5273, 5270, 5256, 5243, 5271, 2642, 8636, 5259, 5263, 5261, 5267, 5269 }, pct = { [5401] = 16.2, [2534] = 13.7, [1490] = 13.5, [5273] = 13.2, [5270] = 12.9, [5256] = 12.7, [5243] = 12.7, [5271] = 12.6, [2642] = 12.4, [8636] = 12.4, [5259] = 12.3, [5263] = 12.3, [5261] = 12.1, [5267] = 12.0, [5269] = 11.8 }, o = "questie" }
  t[8153] = { name = { es = "Atriplex salvaje", en = "Wildvine" }, drop = { 8216, 8219, 8636, 2534, 2648, 2647, 2642, 7809, 2646, 2645, 2643, 4466, 4467, 2639, 2644 }, pct = { [8216] = 76.3, [8219] = 71.9, [8636] = 12.1, [2534] = 11.0, [2648] = 10.8, [2647] = 10.8, [2642] = 10.8, [7809] = 10.7, [2646] = 10.6, [2645] = 10.4, [2643] = 10.3, [4466] = 10.0, [4467] = 10.0, [2639] = 9.7, [2644] = 9.6 }, obj = { 142140 }, o = "questie" }
  t[8154] = { name = { es = "Escama de escórpido", en = "Scorpid Scale" }, o = "questie" }
  t[8165] = { name = { es = "Escamas de dragón desgastadas", en = "Worn Dragonscale" }, drop = { 743, 744, 746, 1756, 4324, 4331, 5278, 5283, 5317, 7047, 8319, 8497, 10264, 10678, 12477 }, o = "questie" }
  t[8167] = { name = { es = "Escama de tortuga", en = "Turtle Scale" }, drop = { 2505, 5431, 5432, 6352, 6369, 7977, 8213, 13599, 13896, 14123, 14223 }, o = "questie" }
  t[8168] = { name = { es = "Pluma negro azabache", en = "Jet Black Feather" }, drop = { 5982, 5983, 8299 }, o = "questie" }
  t[8169] = { name = { es = "Pellejo grueso", en = "Thick Hide" }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 131978, 131979, 153451, 153453, 153462, 181800, 181802, 181804 }, o = "questie" }
  t[8170] = { name = { es = "Cuero basto", en = "Rugged Leather" }, vendor = { 14846 }, o = "questie" }
  t[8171] = { name = { es = "Pellejo basto", en = "Rugged Hide" }, o = "questie" }
  t[8172] = { name = { es = "Pellejo grueso curado", en = "Cured Thick Hide" }, o = "questie" }
  t[8173] = { name = { es = "Complemento grueso para armadura", en = "Thick Armor Kit" }, drop = { 6908 }, pct = { [6908] = 10.6 }, o = "questie" }
  t[8244] = { name = { es = "Esfera draenetista impecable", en = "Flawless Draenethyst Sphere" }, drop = { 7846, 5974, 5975, 5976, 5977, 5978, 5979, 5981, 5982, 5983, 5984, 5985, 5988, 5990, 5991 }, pct = { [7846] = 96.2 }, o = "questie" }
  t[8343] = { name = { es = "Hilo de seda pesada", en = "Heavy Silken Thread" }, vendor = { 989, 1148, 1286, 1347, 1454, 1474, 1672, 2225, 2394, 2668, 2669, 2670, 2672, 2697, 2698 }, o = "questie" }
  t[8344] = { name = { es = "Espineretas de plata", en = "Silvery Spinnerets" }, drop = { 7319 }, pct = { [7319] = 100.0 }, seen = { 7319 }, o = "questie" }
  t[8363] = { name = { es = "Talismán de vudú chamán", en = "Shaman Voodoo Charm" }, drop = { 2009 }, pct = { [2009] = 15.0 }, o = "questie" }
  t[8365] = { name = { es = "Trucha cabeza de mitril cruda", en = "Raw Mithril Head Trout" }, o = "questie" }
  t[8368] = { name = { es = "Pellejo de lobo grueso", en = "Thick Wolfhide" }, o = "questie" }
  t[8384] = { name = { es = "Patrón: sombrero de cuero cómodo", en = "Pattern: Comfortable Leather Hat" }, drop = { 767, 979, 1653, 2247, 2253, 2359, 2577, 2691, 2727, 4295, 4297, 4298, 4299, 4300, 4302 }, o = "questie" }
  t[8385] = { name = { es = "Patrón: guantes de escamas de tortuga", en = "Pattern: Turtle Scale Gloves" }, drop = { 92, 193, 597, 660, 667, 670, 671, 674, 678, 679, 684, 686, 687, 690, 691 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 141979, 153451, 153462 }, vendor = { 7852, 7854 }, o = "questie" }
  t[8386] = { name = { es = "Patrón: toga de gran vudú", en = "Pattern: Big Voodoo Robe" }, drop = { 92, 597, 660, 667, 669, 672, 674, 678, 679, 684, 686, 687, 690, 691, 696 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 141979, 142184, 153451, 153462 }, o = "questie" }
  t[8387] = { name = { es = "Patrón: máscara de gran vudú", en = "Pattern: Big Voodoo Mask" }, drop = { 92, 193, 660, 667, 672, 674, 676, 678, 679, 684, 687, 691, 709, 710, 743 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 141979, 153451, 153462 }, o = "questie" }
  t[8389] = { name = { es = "Patrón: pantalones de gran vudú", en = "Pattern: Big Voodoo Pants" }, drop = { 669, 672, 678, 680, 687, 709, 710, 742, 745, 746, 750, 818, 1060, 1087, 1488 }, obj = { 4149, 141979, 142184, 153451, 153453, 153462, 179697 }, o = "questie" }
  t[8390] = { name = { es = "Patrón: capa de gran vudú", en = "Pattern: Big Voodoo Cloak" }, drop = { 193, 669, 674, 678, 687, 710, 731, 744, 752, 769, 922, 1087, 1488, 1490, 1491 }, obj = { 4149, 141979, 153451, 153453, 153462, 179697 }, o = "questie" }
  t[8391] = { name = { es = "Papada de hiena risitas", en = "Snickerfang Jowl" }, drop = { 8300, 5984, 5985 }, pct = { [8300] = 36.9, [5984] = 35.6, [5985] = 35.4 }, o = "questie" }
  t[8392] = { name = { es = "Pulmón aplastado de jabalí", en = "Blasted Boar Lung" }, drop = { 5993, 5992, 8303 }, pct = { [5993] = 39.2, [5992] = 38.8, [8303] = 27.7 }, o = "questie" }
  t[8393] = { name = { es = "Pinza de scorpok", en = "Scorpok Pincer" }, drop = { 5988, 8301 }, pct = { [5988] = 37.0, [8301] = 30.7 }, o = "questie" }
  t[8394] = { name = { es = "Cerebro de basilisco", en = "Basilisk Brain" }, drop = { 5990, 5991, 8302 }, pct = { [5990] = 38.1, [5991] = 37.8, [8302] = 34.4 }, o = "questie" }
  t[8395] = { name = { es = "Patrón: peto escórpido resistente", en = "Pattern: Tough Scorpid Breastplate" }, drop = { 5618 }, o = "questie" }
  t[8396] = { name = { es = "Molleja de buitre", en = "Vulture Gizzard" }, drop = { 5982, 5983 }, pct = { [5982] = 33.7 }, o = "questie" }
  t[8397] = { name = { es = "Patrón: brazales escórpidos resistentes", en = "Pattern: Tough Scorpid Bracers" }, drop = { 5617 }, o = "questie" }
  t[8398] = { name = { es = "Patrón: guantes escórpidos resistentes", en = "Pattern: Tough Scorpid Gloves" }, drop = { 5616 }, o = "questie" }
  t[8399] = { name = { es = "Patrón: botas escórpidas resistentes", en = "Pattern: Tough Scorpid Boots" }, drop = { 5615 }, o = "questie" }
  t[8400] = { name = { es = "Patrón: hombreras escórpidos resistentes", en = "Pattern: Tough Scorpid Shoulders" }, drop = { 5623, 7805, 7883 }, o = "questie" }
  t[8401] = { name = { es = "Patrón: leotardos escórpidos resistentes", en = "Pattern: Tough Scorpid Leggings" }, drop = { 5615 }, o = "questie" }
  t[8402] = { name = { es = "Patrón: yelmo escórpido resistente", en = "Pattern: Tough Scorpid Helm" }, drop = { 5623, 7805, 7883 }, o = "questie" }
  t[8409] = { name = { es = "Patrón: hombreras Nochefugaz", en = "Pattern: Nightscape Shoulders" }, vendor = { 7854, 8160 }, o = "questie" }
  t[8428] = { name = { es = "Glándula cargada de rocío", en = "Laden Dew Gland" }, drop = { 5481 }, pct = { [5481] = 10.0 }, o = "questie" }
  t[8431] = { name = { es = "Bobina de hilo de seda chartreuse", en = "Spool of Light Chartreuse Silk Thread" }, obj = { 140911 }, o = "questie" }
  t[8443] = { name = { es = "Adorno de Gahz'rilo", en = "Gahz'ridian Ornament" }, obj = { 140971 }, o = "questie" }
  t[8463] = { name = { es = "Pedido del Jefe de Guerra", en = "Warchief's Orders" }, drop = { 950 }, pct = { [950] = 100.0 }, o = "questie" }
  t[8483] = { name = { es = "Faltriquera de agua de Deambulador", en = "Wastewander Water Pouch" }, drop = { 5617, 5616, 5618, 5615, 5623, 7805, 7883 }, pct = { [5617] = 53.1, [5616] = 51.8, [5618] = 51.7, [5615] = 50.3, [5623] = 49.8, [7805] = 49.3 }, o = "questie" }
  t[8523] = { name = { es = "Equipo de prueba de campo", en = "Field Testing Kit" }, drop = { 7683 }, vendor = { 7683 }, o = "questie" }
  t[8526] = { name = { es = "Tragano violeta", en = "Violet Tragan" }, obj = { 141853 }, o = "questie" }
  t[8544] = { name = { es = "Venda de tejido mágico", en = "Mageweave Bandage" }, o = "questie" }
  t[8548] = { name = { es = "Vara Divinomática", en = "Divino-matic Rod" }, drop = { 7604 }, pct = { [7604] = 100.0 }, o = "questie" }
  t[8564] = { name = { es = "Huevo de hipogrifo", en = "Hippogryph Egg" }, obj = { 141931 }, o = "questie" }
  t[8585] = { name = { es = "Pipeta de muestras cerrada", en = "Tapped Dowsing Widget" }, obj = { 144052 }, o = "questie" }
  t[8587] = { name = { es = "Trozos de insecto centipaar", en = "Centipaar Insect Parts" }, drop = { 5458, 5459, 5460, 5455, 5456, 5457 }, pct = { [5458] = 50.0, [5459] = 50.0, [5460] = 50.0, [5455] = 20.0, [5456] = 20.0, [5457] = 20.0 }, o = "questie" }
  t[8593] = { name = { es = "Equipo de análisis de Patagolpe", en = "Scrimshank's Surveying Gear" }, obj = { 144053 }, o = "questie" }
  t[8683] = { name = { es = "Manzana fresca de Clara", en = "Clara's Fresh Apple" }, obj = { 142076 }, o = "questie" }
  t[8684] = { name = { es = "Calimocho dulce de las Tierras del Interior", en = "Hinterlands Honey Ripple" }, obj = { 142191 }, o = "questie" }
  t[8707] = { name = { es = "Escama electrificada de Gahz'rilla", en = "Gahz'rilla's Electrified Scale" }, drop = { 7273 }, pct = { [7273] = 100.0 }, o = "questie" }
  t[8723] = { name = { es = "Cabeza del Califa Escorpijón", en = "Caliph Scorpidsting's Head" }, drop = { 7847 }, pct = { [7847] = 100.0 }, o = "questie" }
  t[8766] = { name = { es = "Rocío de gloria matinal", en = "Morning Glory Dew" }, drop = { 193, 379, 603, 743, 950, 1045, 1046, 1047, 1048, 1049, 1050, 1783, 1784, 1785, 1787 }, obj = { 153451, 153453, 153454, 153462, 153463, 153464, 153468, 153469, 176224, 179498, 179564, 181798, 181800, 181802, 181804 }, vendor = { 258, 274, 295, 465, 734, 955, 982, 1237, 1247, 1328, 1464, 1697, 2303, 2352, 2364 }, o = "questie" }
  t[8831] = { name = { es = "Loto morado", en = "Purple Lotus" }, drop = { 12258 }, obj = { 142140, 180165 }, o = "questie" }
  t[8836] = { name = { es = "Lágrimas de Arthas", en = "Arthas' Tears" }, obj = { 142141, 176642 }, o = "questie" }
  t[8838] = { name = { es = "Solea", en = "Sungrass" }, drop = { 193, 1784, 1785, 1787, 1789, 1791, 1794, 1795, 1796, 1802, 1809, 1812, 1813, 1815, 1817 }, obj = { 4149, 153451, 153453, 153462, 153464, 153469, 181800, 181802, 181804 }, o = "questie" }
  t[8839] = { name = { es = "Carolina", en = "Blindweed" }, drop = { 740, 741, 743, 744, 745, 755, 757, 759, 760, 764, 765, 766, 767, 768, 769 }, obj = { 4149, 153451, 153453, 153462, 153464, 153469, 181800, 181802, 181804 }, o = "questie" }
  t[8845] = { name = { es = "Champiñón fantasma", en = "Ghost Mushroom" }, drop = { 1812, 1813, 2644, 2645, 2648, 2655, 2656, 4655, 5481, 5485, 5490, 6509, 6510, 6511, 6512 }, obj = { 142144 }, vendor = { 14846 }, o = "questie" }
  t[8846] = { name = { es = "Gromsanguina", en = "Gromsblood" }, drop = { 12258 }, obj = { 142145, 176637 }, vendor = { 16015 }, o = "questie" }
  t[8923] = { name = { es = "Esencia de agonía", en = "Essence of Agony" }, vendor = { 1325, 1326, 1457, 2622, 3090, 3135, 3334, 3490, 3542, 3551, 3561, 3969, 4585, 5169, 6779 }, o = "questie" }
  t[8924] = { name = { es = "Polvo de Deterioro", en = "Dust of Deterioration" }, vendor = { 1325, 1326, 1457, 2622, 3090, 3135, 3334, 3490, 3542, 3551, 3561, 3969, 4585, 5169, 6779 }, o = "questie" }
  t[8925] = { name = { es = "Vial de cristal", en = "Crystal Vial" }, vendor = { 844, 958, 983, 989, 1148, 1257, 1286, 1313, 1325, 1326, 1453, 1457, 2225, 2380, 2480 }, o = "questie" }
  t[8932] = { name = { es = "Queso suizo de Alterac", en = "Alterac Swiss" }, drop = { 7075, 7851, 1842, 12339, 1835, 1831, 1833, 1883, 1884, 11613, 1845, 11611, 4494, 11898, 7072 }, pct = { [7075] = 23.8, [7851] = 16.7, [1842] = 14.3, [12339] = 13.2, [1835] = 13.0, [1831] = 12.6, [1833] = 12.4, [1883] = 12.3, [1884] = 11.8, [11613] = 11.0, [1845] = 10.6, [11611] = 10.4, [4494] = 10.3, [11898] = 10.2, [7072] = 10.1 }, obj = { 153451, 153453, 153454, 153462, 153463, 153464, 153468, 153469, 153471, 176224, 179498, 181798, 181800, 181802, 181804 }, vendor = { 295, 465, 483, 1237, 2352, 2364, 3298, 3546, 4255, 4782, 4891, 4894, 4981, 5620, 6746 }, o = "questie" }
  t[8949] = { name = { es = "Elixir de agilidad", en = "Elixir of Agility" }, o = "questie" }
  t[8951] = { name = { es = "Elixir de defensa", en = "Elixir of Defense" }, o = "questie" }
  t[8956] = { name = { es = "Aceite de inmolación", en = "Oil of Immolation" }, drop = { 6510, 7108, 7856, 8598, 11659, 11738 }, o = "questie" }
  t[8959] = { name = { es = "Mero espinoso crudo", en = "Raw Spinefin Halibut" }, drop = { 950, 4364, 4366, 4368, 4370, 4371, 4374, 6135, 6136, 6137, 6138, 6140, 6143, 6144, 6195 }, o = "questie" }
  t[8973] = { name = { es = "Pellejo de yeti grueso", en = "Thick Yeti Hide" }, drop = { 5292, 5293, 5295, 5346, 7848 }, pct = { [5292] = 60.0, [5293] = 60.0, [5295] = 60.0, [5346] = 60.0, [7848] = 60.0 }, o = "questie" }
  t[9060] = { name = { es = "Cilindro de mitril taraceado", en = "Inlaid Mithril Cylinder" }, drop = { 8447, 14224 }, o = "questie" }
  t[9061] = { name = { es = "Combustible de cohete goblin", en = "Goblin Rocket Fuel" }, drop = { 14224, 8447, 9201, 12178, 13136, 13416 }, pct = { [14224] = 2.0 }, o = "questie" }
  t[9144] = { name = { es = "Poción de atriplex salvaje", en = "Wildvine Potion" }, drop = { 2287, 5988, 8956, 11659 }, o = "questie" }
  t[9153] = { name = { es = "Planos de torre", en = "Rig Blueprints" }, obj = { 142477 }, o = "questie" }
  t[9189] = { name = { es = "Campana de Shay", en = "Shay's Bell" }, obj = { 144054 }, o = "questie" }
  t[9206] = { name = { es = "Elixir de fuerza superior", en = "Elixir of Greater Strength" }, drop = { 5988, 7154, 7856, 9240, 10986 }, o = "questie" }
  t[9210] = { name = { es = "Tinte de fantasma", en = "Ghost Dye" }, o = "questie" }
  t[9224] = { name = { es = "Poción de matanza de demonios", en = "Potion of Demon Slaying" }, drop = { 2647, 5988, 8598, 8912, 9240, 10469, 11738 }, o = "questie" }
  t[9234] = { name = { es = "Tiara de las profundidades", en = "Tiara of the Deep" }, drop = { 7795 }, pct = { [7795] = 100.0 }, o = "questie" }
  t[9237] = { name = { es = "Crin de gnoll Zarpaleña", en = "Woodpaw Gnoll Mane" }, drop = { 5249, 5251, 5253, 5254, 5255, 5258 }, pct = { [5249] = 60.0, [5251] = 60.0, [5253] = 60.0, [5254] = 60.0, [5255] = 60.0, [5258] = 60.0 }, o = "questie" }
  t[9238] = { name = { es = "Caparazón de escarabajo sin rajar", en = "Uncracked Scarab Shell" }, drop = { 7269 }, pct = { [7269] = 80.0 }, o = "questie" }
  t[9244] = { name = { es = "Envío de Stoley", en = "Stoley's Shipment" }, obj = { 142181 }, o = "questie" }
  t[9246] = { name = { es = "Cabeza de Barbafuego", en = "Firebeard's Head" }, drop = { 7883 }, pct = { [7883] = 100.0 }, o = "questie" }
  t[9247] = { name = { es = "Escama naga Crestafuria", en = "Hatecrest Naga Scale" }, drop = { 5331, 5335, 5332, 5333, 5334, 5336, 5337, 5343, 8136 }, pct = { [5331] = 55.0, [5335] = 55.0, [5332] = 40.0, [5333] = 40.0, [5334] = 40.0, [5336] = 40.0, [5337] = 40.0, [5343] = 40.0, [8136] = 40.0 }, o = "questie" }
  t[9248] = { name = { es = "Reliquia misteriosa", en = "Mysterious Relic" }, drop = { 8136 }, pct = { [8136] = 100.0 }, o = "questie" }
  t[9259] = { name = { es = "Collar tribal trol", en = "Troll Tribal Necklace" }, drop = { 2639, 2640, 2641, 2642, 2643, 2644, 2645, 2646, 2647, 2648, 2649, 2650, 2651, 2652, 2653 }, pct = { [2639] = 20.0, [2640] = 20.0, [2641] = 20.0, [2642] = 20.0, [2643] = 20.0, [2644] = 20.0, [2645] = 20.0, [2646] = 20.0, [2647] = 20.0, [2648] = 20.0, [2649] = 20.0, [2650] = 20.0, [2651] = 20.0, [2652] = 20.0, [2653] = 20.0 }, o = "questie" }
  t[9260] = { name = { es = "Ron volátil", en = "Volatile Rum" }, drop = { 1561, 1562, 1563, 1564, 1565, 1653, 2546, 4505, 4506, 7855, 7856, 7857, 7858, 7899, 7901 }, vendor = { 14322 }, o = "questie" }
  t[9262] = { name = { es = "Vitriolo negro", en = "Black Vitriol" }, drop = { 2253, 2720, 5295, 5336, 5451, 5452, 6554, 7432, 8897, 8905, 11665, 11667, 12100, 12101, 13142 }, obj = { 324, 2040, 123310, 123848, 150079, 150082, 165658, 176643, 176645 }, o = "questie" }
  t[9275] = { name = { es = "Llave de Cuergo", en = "Cuergo's Key" }, drop = { 7899, 7901, 7902 }, pct = { [7899] = 100.0, [7901] = 100.0, [7902] = 100.0 }, o = "questie" }
  t[9277] = { name = { es = "Memoria de Tecnobot", en = "Techbot's Memory Core" }, drop = { 6231 }, pct = { [6231] = 100.0 }, o = "questie" }
  t[9278] = { name = { es = "Esencia artificial", en = "Essential Artificial" }, obj = { 142344 }, o = "questie" }
  t[9284] = { name = { es = "Ampolla de plomo llena", en = "Full Leaden Collection Phial" }, drop = { 6213, 6329 }, o = "questie" }
  t[9293] = { name = { es = "Receta: poción de resistencia a la magia", en = "Recipe: Magic Resistance Potion" }, drop = { 92, 193, 597, 660, 667, 669, 670, 674, 677, 678, 679, 684, 686, 687, 696 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 142184, 153451, 153462 }, o = "questie" }
  t[9294] = { name = { es = "Receta: poción de atriplex salvaje", en = "Recipe: Wildvine Potion" }, drop = { 597, 660, 667, 669, 670, 671, 672, 696, 780, 781, 782, 783, 784, 1059, 1060 }, o = "questie" }
  t[9295] = { name = { es = "Receta: poción de invisibilidad", en = "Recipe: Invisibility Potion" }, drop = { 193, 670, 678, 679, 680, 687, 710, 742, 744, 747, 750, 751, 781, 782, 783 }, obj = { 4149, 142184, 153451, 153453, 153462, 179697 }, o = "questie" }
  t[9296] = { name = { es = "Receta: obsequio de Arthas", en = "Recipe: Gift of Arthas" }, drop = { 1783, 1791 }, o = "questie" }
  t[9297] = { name = { es = "Receta: jarabe de visión onírica", en = "Recipe: Draught of Dream Vision" }, drop = { 1489, 1491, 1783, 1789, 1791, 2505, 2643, 2647, 2655, 2720, 2852, 2926, 4465, 4474, 5224 }, obj = { 4149, 153451, 153453, 179697 }, o = "questie" }
  t[9298] = { name = { es = "Receta: elixir de gigantes", en = "Recipe: Elixir of Giants" }, drop = { 193, 672, 679, 680, 709, 710, 744, 747, 750, 752, 766, 784, 950, 1088, 1491 }, obj = { 4149, 141979, 142184, 153451, 153453, 153462, 179697 }, o = "questie" }
  t[9299] = { name = { es = "Combinación de la caja fuerte de Termochufe", en = "Thermaplugg's Safe Combination" }, drop = { 7800 }, pct = { [7800] = 100.0 }, o = "questie" }
  t[9300] = { name = { es = "Receta: poción de matanza de demonios", en = "Recipe: Potion of Demon Slaying" }, vendor = { 8177, 8178 }, o = "questie" }
  t[9301] = { name = { es = "Receta: elixir de poder de las Sombras", en = "Recipe: Elixir of Shadow Power" }, vendor = { 1313, 4610 }, o = "questie" }
  t[9302] = { name = { es = "Receta: tinte fantasmal", en = "Recipe: Ghost Dye" }, vendor = { 8157, 8158 }, o = "questie" }
  t[9303] = { name = { es = "Receta: piedra de filósofo", en = "Recipe: Philosopher's Stone" }, vendor = { 5594 }, o = "questie" }
  t[9304] = { name = { es = "Receta: transmutar hierro a oro", en = "Recipe: Transmute Iron to Gold" }, vendor = { 5594 }, o = "questie" }
  t[9305] = { name = { es = "Receta: transmutar mitril a veraplata", en = "Recipe: Transmute Mithril to Truesilver" }, vendor = { 5594 }, o = "questie" }
  t[9306] = { name = { es = "Bastón de Equinex", en = "Stave of Equinex" }, obj = { 144063 }, o = "questie" }
  t[9308] = { name = { es = "Objeto con mugre incrustada", en = "Grime-Encrusted Object" }, drop = { 6224, 6407, 6392, 6222, 6391, 6211, 6206, 6210, 6329, 6207, 6223, 6212, 6208, 6213, 6209 }, pct = { [6224] = 49.0, [6407] = 46.7, [6392] = 46.1, [6222] = 45.2, [6391] = 44.2, [6211] = 41.7, [6206] = 41.1, [6210] = 41.0, [6329] = 40.8, [6207] = 40.8, [6223] = 40.2, [6212] = 38.6, [6208] = 38.1, [6213] = 34.6, [6209] = 21.7 }, o = "questie" }
  t[9309] = { name = { es = "Entrañas robomecánicas", en = "Robo-mechanical Guts" }, drop = { 6231, 6206, 6207, 6208, 6211, 6212, 6213, 6218, 6219, 6220, 6222, 6223, 6224, 6225, 6226 }, pct = { [6231] = 100.0, [6206] = 80.0, [6207] = 80.0, [6208] = 80.0, [6211] = 80.0, [6212] = 80.0, [6213] = 80.0, [6218] = 80.0, [6219] = 80.0, [6220] = 80.0, [6222] = 80.0, [6223] = 80.0, [6224] = 80.0, [6225] = 80.0, [6226] = 80.0 }, o = "questie" }
  t[9313] = { name = { es = "Fuego artificial verde", en = "Green Firework" }, vendor = { 8116, 8117, 8118, 8121, 8122, 15011, 15012 }, o = "questie" }
  t[9316] = { name = { es = "Tarjeta perforada prismática", en = "Prismatic Punch Card" }, obj = { 142696 }, o = "questie" }
  t[9322] = { name = { es = "Glándula de veneno no dañada", en = "Undamaged Venom Sac" }, drop = { 2686 }, pct = { [2686] = 10.0 }, o = "questie" }
  t[9324] = { name = { es = "Veneno de Shadra", en = "Shadra's Venom" }, drop = { 2707, 231980, 231982, 231990, 231991, 231992, 231996 }, pct = { [2707] = 100.0 }, o = "questie" }
  t[9330] = { name = { es = "Instantánea de Gammerita", en = "Snapshot of Gammerita" }, drop = { 7977 }, o = "questie" }
  t[9365] = { name = { es = "Restos radiactivos de gran potencia", en = "High Potency Radioactive Fallout" }, drop = { 6218, 6219, 6220 }, o = "questie" }
  t[9369] = { name = { es = "Ala de duende dardo iridiscente", en = "Iridescent Sprite Darter Wing" }, drop = { 5278, 7997 }, pct = { [5278] = 95.0, [7997] = 95.0 }, o = "questie" }
  t[9371] = { name = { es = "Orbe Gordunni", en = "Gordunni Orb" }, drop = { 5239 }, pct = { [5239] = 100.0 }, o = "questie" }
  t[9460] = { name = { es = "Cuerno de Tótem Siniestro", en = "Grimtotem Horn" }, drop = { 7725, 7726, 7727 }, pct = { [7725] = 80.0, [7726] = 80.0, [7727] = 80.0 }, o = "questie" }
  t[9463] = { name = { es = "Cobalto Gordunni", en = "Gordunni Cobalt" }, obj = { 144064 }, o = "questie" }
  t[9471] = { name = { es = "Medallón de Nekrum", en = "Nekrum's Medallion" }, drop = { 7796 }, pct = { [7796] = 100.0 }, o = "questie" }
  t[9523] = { name = { es = "Temple trol", en = "Troll Temper" }, drop = { 5648, 5649, 5650, 7246, 7247, 7267, 7272, 7274, 7276, 7286, 7791, 7796, 7797, 8127, 10080 }, pct = { [5648] = 55.0, [5649] = 55.0, [5650] = 55.0, [7246] = 55.0, [7247] = 55.0, [7267] = 55.0, [7272] = 55.0, [7274] = 55.0, [7276] = 55.0, [7286] = 55.0, [7791] = 55.0, [7796] = 55.0, [7797] = 55.0, [8127] = 55.0, [10080] = 55.0 }, o = "questie" }
  t[9528] = { name = { es = "Corazón oscuro de Edana", en = "Edana's Dark Heart" }, drop = { 8075 }, pct = { [8075] = 100.0 }, o = "questie" }
  t[9589] = { name = { es = "Minerales taraceados", en = "Encrusted Minerals" }, drop = { 5276, 5278, 5357, 5358, 7997, 14604, 14640 }, pct = { [5276] = 80.0, [5278] = 80.0, [5357] = 80.0, [5358] = 80.0, [7997] = 80.0, [14604] = 80.0, [14640] = 80.0 }, o = "questie" }
  t[9590] = { name = { es = "Tronco astillado", en = "Splintered Log" }, drop = { 7584 }, pct = { [7584] = 80.0 }, o = "questie" }
  t[9591] = { name = { es = "Tendón resistente", en = "Resilient Sinew" }, drop = { 2927, 2928, 2929, 5300, 5304, 5305, 5306, 5347, 7808 }, pct = { [2927] = 80.0, [2928] = 80.0, [2929] = 80.0, [5300] = 80.0, [5304] = 80.0, [5305] = 80.0, [5306] = 80.0, [5347] = 80.0, [7808] = 80.0 }, o = "questie" }
  t[9592] = { name = { es = "Fragmentos metálicos", en = "Metallic Fragments" }, drop = { 2927, 2928, 2929, 5300, 5304, 5305, 5306, 5347, 5357, 5358, 7584, 7808, 14604, 14640, 222789 }, pct = { [2927] = 80.0, [2928] = 80.0, [2929] = 80.0, [5300] = 80.0, [5304] = 80.0, [5305] = 80.0, [5306] = 80.0, [5347] = 80.0, [5357] = 80.0, [5358] = 80.0, [7584] = 80.0, [7808] = 80.0, [14604] = 80.0, [14640] = 80.0 }, o = "questie" }
  t[9593] = { name = { es = "Miniatura treant", en = "Treant Muisek" }, drop = { 7584 }, o = "questie" }
  t[9594] = { name = { es = "Lechúcico muisek", en = "Wildkin Muisek" }, drop = { 2927, 2928, 2929 }, o = "questie" }
  t[9595] = { name = { es = "Muisek hipogrifo", en = "Hippogryph Muisek" }, drop = { 5300, 5304, 5305, 5306 }, o = "questie" }
  t[9596] = { name = { es = "Dragón feérico muisek", en = "Faerie Dragon Muisek" }, drop = { 5276, 5278 }, o = "questie" }
  t[9597] = { name = { es = "Muisek gigante de montaña", en = "Mountain Giant Muisek" }, drop = { 5357, 5358, 14604, 14640 }, o = "questie" }
  t[9738] = { name = { es = "Gema de Cobrah", en = "Gem of Cobrahn" }, drop = { 3669, 5791 }, pct = { [3669] = 100.0 }, o = "questie" }
  t[9739] = { name = { es = "Gema de Anacondra", en = "Gem of Anacondra" }, drop = { 3671 }, pct = { [3671] = 100.0 }, o = "questie" }
  t[9740] = { name = { es = "Gema de Pythas", en = "Gem of Pythas" }, drop = { 3670 }, pct = { [3670] = 100.0 }, o = "questie" }
  t[9741] = { name = { es = "Gema de Serpentis", en = "Gem of Serpentis" }, drop = { 3673 }, pct = { [3673] = 100.0 }, o = "questie" }
  t[10026] = { name = { es = "Botas de tejido mágico negras", en = "Black Mageweave Boots" }, o = "questie" }
  t[10284] = { name = { es = "Harina estándar", en = "Simple Flour" }, vendor = { 2381, 2397, 2664, 3027, 3085, 3400, 4223, 4265, 4553, 5160, 5483, 8307, 12033, 14738, 242498 }, o = "questie" }
  t[10285] = { name = { es = "Seda de las Sombras", en = "Shadow Silk" }, drop = { 769, 858, 1821, 1822, 1824, 2686, 2707, 4376, 4377, 4378, 4379, 4380, 4411, 4412, 4413 }, o = "questie" }
  t[10286] = { name = { es = "Corazón del Salvaje", en = "Heart of the Wild" }, drop = { 764, 765, 766, 1081, 1812, 1813, 1851, 2937, 5354, 5481, 5485, 5490, 5881, 6509, 6510 }, o = "questie" }
  t[10290] = { name = { es = "Tinte rosa", en = "Pink Dye" }, vendor = { 1347, 1454, 1474, 1672, 2394, 2668, 2669, 2670, 2672, 2697, 2698, 2699, 2816, 2819, 2846 }, o = "questie" }
  t[10300] = { name = { es = "Patrón: jubón de paño mágico rojo", en = "Pattern: Red Mageweave Vest" }, drop = { 92, 193, 597, 660, 667, 670, 671, 672, 674, 679, 680, 684, 686, 687, 691 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 153451, 153462 }, o = "questie" }
  t[10301] = { name = { es = "Patrón: máscara de bandido blanca", en = "Pattern: White Bandit Mask" }, drop = { 92, 193, 232, 597, 667, 669, 670, 672, 674, 677, 678, 679, 680, 684, 686 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 141979, 153451, 153462 }, o = "questie" }
  t[10302] = { name = { es = "Patrón: pantalones de paño mágico rojo", en = "Pattern: Red Mageweave Pants" }, drop = { 92, 232, 597, 669, 671, 672, 674, 678, 679, 684, 686, 687, 709, 710, 741 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 141979, 142184, 153451, 153462 }, o = "questie" }
  t[10308] = { name = { es = "Pergamino de Intelecto IV", en = "Scroll of Intellect IV" }, drop = { 11338, 11339, 11340, 11350, 11351, 11352, 11353, 11356, 11387, 11388, 11390, 11391, 11831, 12457, 12459 }, obj = { 176224 }, vendor = { 14847 }, o = "questie" }
  t[10311] = { name = { es = "Patrón: camisa marcial naranja", en = "Pattern: Orange Martial Shirt" }, vendor = { 3005, 4168 }, o = "questie" }
  t[10312] = { name = { es = "Patrón: guantes de paño mágico rojo", en = "Pattern: Red Mageweave Gloves" }, drop = { 92, 232, 597, 660, 667, 669, 672, 674, 678, 679, 680, 684, 686, 687, 709 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 141979, 153451, 153453, 153462 }, o = "questie" }
  t[10314] = { name = { es = "Patrón: camisa de paño mágico lavanda", en = "Pattern: Lavender Mageweave Shirt" }, vendor = { 3364, 8681 }, o = "questie" }
  t[10315] = { name = { es = "Patrón: hombreras de paño mágico rojo", en = "Pattern: Red Mageweave Shoulders" }, drop = { 193, 674, 687, 709, 745, 751, 1060, 1087, 1088, 1488, 1490, 1550, 1551, 1557, 1561 }, obj = { 4149, 153451, 153453, 153462, 179697 }, o = "questie" }
  t[10316] = { name = { es = "Patrón: falda escocesa colorida", en = "Pattern: Colorful Kilt" }, drop = { 3, 48, 98, 115, 121, 122, 124, 127, 171, 202, 203, 205, 206, 210, 212 }, obj = { 2847, 2849, 2850, 2852, 2855, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297, 75298 }, o = "questie" }
  t[10317] = { name = { es = "Patrón: camisa de paño mágico rosa", en = "Pattern: Pink Mageweave Shirt" }, vendor = { 3364, 8681 }, o = "questie" }
  t[10318] = { name = { es = "Patrón: sombrero de almirante", en = "Pattern: Admiral's Hat" }, vendor = { 2672 }, o = "questie" }
  t[10320] = { name = { es = "Patrón: cinta de paño mágico rojo", en = "Pattern: Red Mageweave Headband" }, drop = { 193, 669, 670, 678, 679, 687, 710, 744, 745, 750, 752, 781, 1060, 1087, 1488 }, obj = { 4149, 141979, 153451, 153453, 153462, 179697 }, o = "questie" }
  t[10321] = { name = { es = "Patrón: camisa de esmoquin", en = "Pattern: Tuxedo Shirt" }, vendor = { 4577, 8681 }, o = "questie" }
  t[10323] = { name = { es = "Patrón: pantalones de esmoquin", en = "Pattern: Tuxedo Pants" }, vendor = { 4577, 8681 }, o = "questie" }
  t[10325] = { name = { es = "Patrón: vestido de boda blanco", en = "Pattern: White Wedding Dress" }, vendor = { 1347, 3005 }, o = "questie" }
  t[10326] = { name = { es = "Patrón: chaqueta de esmoquin", en = "Pattern: Tuxedo Jacket" }, vendor = { 4577, 8681 }, o = "questie" }
  t[10420] = { name = { es = "Cráneo del Gélido", en = "Skull of the Coldbringer" }, drop = { 7358 }, pct = { [7358] = 100.0 }, o = "questie" }
  t[10424] = { name = { es = "Diseño: leotardos de bronce plateado", en = "Plans: Silvered Bronze Leggings" }, drop = { 3, 48, 202, 203, 205, 206, 210, 212, 218, 232, 335, 345, 429, 432, 435 }, obj = { 2852, 2855, 2857, 3703, 4095, 4096, 4149, 75296, 75297, 75299, 75300, 105570, 105578, 105579, 105581 }, o = "questie" }
  t[10438] = { name = { es = "Caja de Felix", en = "Felix's Box" }, obj = { 148499 }, o = "questie" }
  t[10442] = { name = { es = "Artefacto misterioso", en = "Mysterious Artifact" }, obj = { 148506 }, o = "questie" }
  t[10446] = { name = { es = "Corazón de Obsidion", en = "Heart of Obsidion" }, drop = { 8400 }, pct = { [8400] = 100.0 }, o = "questie" }
  t[10447] = { name = { es = "Cabeza de Lathoric el Negro", en = "Head of Lathoric the Black" }, drop = { 8391 }, pct = { [8391] = 100.0 }, o = "questie" }
  t[10458] = { name = { es = "Oración a Elune", en = "Prayer to Elune" }, drop = { 5860, 5861, 5862, 8419 }, pct = { [5860] = 20.0, [5861] = 20.0, [5862] = 20.0, [8419] = 20.0 }, o = "questie" }
  t[10459] = { name = { es = "Cabeza del jefe Cornapunta Mantospina", en = "Chief Sharptusk Thornmantle's Head" }, drop = { 8554 }, pct = { [8554] = 100.0 }, seen = { 8554 }, o = "questie" }
  t[10467] = { name = { es = "Cartera de comerciante", en = "Trader's Satchel" }, drop = { 8444 }, pct = { [8444] = 100.0 }, o = "questie" }
  t[10500] = { name = { es = "Gafas de Fuego", en = "Fire Goggles" }, o = "questie" }
  t[10502] = { name = { es = "Gafas extremas de hechizo de poder", en = "Spellpower Goggles Xtreme" }, o = "questie" }
  t[10505] = { name = { es = "Pólvora", en = "Solid Blasting Powder" }, drop = { 8447, 10447, 13378, 13416, 13896, 14123, 14224 }, o = "questie" }
  t[10507] = { name = { es = "Dinamita sólida", en = "Solid Dynamite" }, o = "questie" }
  t[10509] = { name = { es = "Corazón de llama", en = "Heart of Flame" }, drop = { 5852, 5850, 5855 }, pct = { [5852] = 31.0, [5850] = 29.0, [5855] = 26.0 }, o = "questie" }
  t[10511] = { name = { es = "Aceite gólem", en = "Golem Oil" }, drop = { 5855, 5853, 5854 }, pct = { [5855] = 30.0, [5853] = 28.0, [5854] = 27.0 }, o = "questie" }
  t[10518] = { name = { es = "Capa de paracaidista", en = "Parachute Cloak" }, o = "questie" }
  t[10538] = { name = { es = "Tablilla de Beth'Amara", en = "Tablet of Beth'Amara" }, obj = { 148516 }, o = "questie" }
  t[10539] = { name = { es = "Tablilla de Jin'yael", en = "Tablet of Jin'yael" }, obj = { 148513 }, o = "questie" }
  t[10540] = { name = { es = "Tablilla de Markri", en = "Tablet of Markri" }, obj = { 148514 }, o = "questie" }
  t[10541] = { name = { es = "Tablilla de Sael'hai", en = "Tablet of Sael'hai" }, obj = { 148515 }, o = "questie" }
  t[10543] = { name = { es = "Casco de albañil goblin", en = "Goblin Construction Helmet" }, o = "questie" }
  t[10546] = { name = { es = "Mira mortal", en = "Deadly Scope" }, o = "questie" }
  t[10551] = { name = { es = "Daga bañada en torio", en = "Thorium Plated Dagger" }, drop = { 5839, 5840, 5843, 5844, 5846, 8337, 8504, 8566, 8637, 8338 }, pct = { [5839] = 50.0, [5840] = 50.0, [5843] = 50.0, [5844] = 50.0, [5846] = 50.0, [8337] = 50.0, [8504] = 50.0, [8566] = 50.0, [8637] = 50.0 }, o = "questie" }
  t[10552] = { name = { es = "Símbolo de Ragnaros", en = "Symbol of Ragnaros" }, drop = { 5860, 5861, 5862, 8419 }, pct = { [5860] = 100.0, [5861] = 100.0, [5862] = 100.0, [8419] = 100.0 }, o = "questie" }
  t[10556] = { name = { es = "Círculo de Piedras", en = "Stone Circle" }, obj = { 149036 }, o = "questie" }
  t[10558] = { name = { es = "Núcleo de energía de oro", en = "Gold Power Core" }, o = "questie" }
  t[10559] = { name = { es = "Tubo de mitril", en = "Mithril Tube" }, o = "questie" }
  t[10560] = { name = { es = "Disparador inestable", en = "Unstable Trigger" }, o = "questie" }
  t[10561] = { name = { es = "Envoltura de mitril", en = "Mithril Casing" }, drop = { 8447, 14224, 13378, 13416 }, pct = { [8447] = 4.5, [14224] = 3.0 }, o = "questie" }
  t[10563] = { name = { es = "Calco: Runa de Beth'Amara", en = "Rubbing: Rune of Beth'Amara" }, obj = { 149481 }, o = "questie" }
  t[10564] = { name = { es = "Calco: Runa de Jin'yael", en = "Rubbing: Rune of Jin'yael" }, obj = { 149480 }, o = "questie" }
  t[10565] = { name = { es = "Calco: Runa de Markri", en = "Rubbing: Rune of Markri" }, obj = { 149482 }, o = "questie" }
  t[10566] = { name = { es = "Calco: Runa de Sael'hai", en = "Rubbing: Rune of Sael'hai" }, obj = { 149483 }, o = "questie" }
  t[10575] = { name = { es = "Muda de piel de vuelo negro", en = "Black Dragonflight Molt" }, drop = { 9461 }, o = "questie" }
  t[10576] = { name = { es = "Dragonizo mecánico de mitril", en = "Mithril Mechanical Dragonling" }, o = "questie" }
  t[10586] = { name = { es = "El grande", en = "The Big One" }, o = "questie" }
  t[10588] = { name = { es = "Casco de cohete goblin", en = "Goblin Rocket Helmet" }, o = "questie" }
  t[10592] = { name = { es = "Jarabe Ojo de gato", en = "Catseye Draught" }, drop = { 7856, 8299, 9240, 10390, 10419, 11738 }, o = "questie" }
  t[10593] = { name = { es = "Fragmento draenetista imperfecto", en = "Imperfect Draenethyst Fragment" }, drop = { 6001, 7735, 7664, 7734, 5975, 6009, 6000, 6005, 7728, 7670, 6004, 5977, 6006, 5978, 6008 }, pct = { [6001] = 100.0, [7735] = 100.0, [7664] = 7.2, [7734] = 4.3, [5975] = 3.8, [6009] = 3.5, [6000] = 3.4, [6005] = 3.3, [7728] = 3.1, [7670] = 3.1, [6004] = 3.0, [5977] = 3.0, [6006] = 3.0, [5978] = 2.8, [6008] = 2.8 }, o = "questie" }
  t[10597] = { name = { es = "Cabeza de Maga Rimtori", en = "Head of Magus Rimtori" }, drop = { 8578 }, pct = { [8578] = 100.0 }, o = "questie" }
  t[10598] = { name = { es = "Cabeza ensangrentada de Hetaera", en = "Hetaera's Bloodied Head" }, drop = { 6140 }, pct = { [6140] = 100.0 }, o = "questie" }
  t[10599] = { name = { es = "Cabeza golpeada de Hetaera", en = "Hetaera's Beaten Head" }, drop = { 6140 }, pct = { [6140] = 100.0 }, o = "questie" }
  t[10600] = { name = { es = "Cabeza amoratada de Hetaera", en = "Hetaera's Bruised Head" }, drop = { 6140 }, pct = { [6140] = 100.0 }, o = "questie" }
  t[10601] = { name = { es = "Esquema: gafas Ojo brillante", en = "Schematic: Bright-Eye Goggles" }, drop = { 92, 206, 212, 431, 533, 570, 587, 588, 595, 597, 604, 667, 671, 681, 682 }, obj = { 2852, 2855, 2857, 4095, 4096, 4149, 75296, 75297, 75299, 75300, 105570, 105578, 105579, 105581, 153462 }, o = "questie" }
  t[10602] = { name = { es = "Esquema: mira mortal", en = "Schematic: Deadly Scope" }, vendor = { 8679, 9544 }, o = "questie" }
  t[10603] = { name = { es = "Esquema: ultragafas Ojo de gato", en = "Schematic: Catseye Ultra Goggles" }, drop = { 92, 597, 660, 667, 669, 671, 672, 674, 678, 679, 684, 686, 687, 690, 691 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 141979, 153451, 153462 }, o = "questie" }
  t[10604] = { name = { es = "Esquema: rifle de gran calibre de mitril", en = "Schematic: Mithril Heavy-bore Rifle" }, drop = { 92, 193, 597, 660, 669, 670, 671, 674, 675, 678, 679, 684, 687, 690, 691 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 141979, 142184, 153451, 153462 }, o = "questie" }
  t[10605] = { name = { es = "Esquema: gafas extremas de hechizo de poder", en = "Schematic: Spellpower Goggles Xtreme" }, drop = { 671, 678, 686, 687, 709, 743, 745, 750, 751, 767, 1061, 1087, 1488, 1557, 1561 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 141979, 153451, 153453, 153462 }, o = "questie" }
  t[10606] = { name = { es = "Esquema: capa de paracaidista", en = "Schematic: Parachute Cloak" }, drop = { 92, 193, 597, 660, 667, 669, 671, 674, 675, 676, 678, 679, 684, 686, 687 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 141979, 153451, 153453, 153462 }, o = "questie" }
  t[10607] = { name = { es = "Esquema: casco de inmersión", en = "Schematic: Deepdive Helmet" }, vendor = { 8678 }, o = "questie" }
  t[10608] = { name = { es = "Esquema: mira de francotirador", en = "Schematic: Sniper Scope" }, drop = { 766, 1557, 1783, 1784, 1787, 1822, 1834, 2505, 2548, 2639, 2646, 2648, 2736, 2791, 2852 }, obj = { 4149, 141979, 153451, 153453, 153462, 179697 }, o = "questie" }
  t[10609] = { name = { es = "Esquema: dragonizo mecánico de mitril", en = "Schematic: Mithril Mechanical Dragonling" }, vendor = { 2688 }, o = "questie" }
  t[10620] = { name = { es = "Torio", en = "Thorium Ore" }, drop = { 1802, 1804, 1806, 1808, 1812, 1813, 1817, 1821, 1824, 1826, 1827, 1833, 1834, 1837, 1843 }, obj = { 324, 123848, 150082, 175404, 176643, 177388, 180215 }, o = "questie" }
  t[10639] = { name = { es = "Champiñón jacinto", en = "Hyacinth Mushroom" }, drop = { 1988, 1989 }, pct = { [1988] = 80.0, [1989] = 80.0 }, obj = { 152094 }, o = "questie" }
  t[10640] = { name = { es = "Icor Tejemadera", en = "Webwood Ichor" }, drop = { 1986 }, pct = { [1986] = 5.3 }, seen = { 1986 }, o = "questie" }
  t[10641] = { name = { es = "Lirio alunado", en = "Moonpetal Lily" }, obj = { 152095 }, o = "questie" }
  t[10647] = { name = { es = "Tinta de ingeniero", en = "Engineer's Ink" }, drop = { 9676 }, vendor = { 1316, 1448, 1694, 2682, 2683, 2684, 2685, 2687, 2688, 3133, 3413, 3495, 4453, 4581, 4587 }, o = "questie" }
  t[10648] = { name = { es = "Pliego negro", en = "Blank Parchment" }, drop = { 9676 }, vendor = { 1316, 1448, 1694, 2682, 2683, 2684, 2685, 2687, 2688, 3133, 3413, 3495, 4453, 4581, 4587 }, o = "questie" }
  t[10660] = { name = { es = "Primera tablilla Mosh'aru", en = "First Mosh'aru Tablet" }, drop = { 7272, 7791 }, pct = { [7272] = 100.0, [7791] = 100.0 }, o = "questie" }
  t[10661] = { name = { es = "Segunda tablilla Mosh'aru", en = "Second Mosh'aru Tablet" }, drop = { 7795 }, pct = { [7795] = 100.0 }, o = "questie" }
  t[10691] = { name = { es = "Vial lleno marcado como Núm. 1", en = "Filled Vial Labeled #1" }, obj = { 152598 }, o = "questie" }
  t[10692] = { name = { es = "Vial lleno marcado como Núm. 1", en = "Filled Vial Labeled #2" }, obj = { 152604 }, o = "questie" }
  t[10693] = { name = { es = "Vial lleno marcado como Núm. 1", en = "Filled Vial Labeled #3" }, obj = { 152605 }, o = "questie" }
  t[10694] = { name = { es = "Vial lleno marcado como Núm. 1", en = "Filled Vial Labeled #4" }, obj = { 152606 }, o = "questie" }
  t[10714] = { name = { es = "Azsharita cristalina", en = "Crystallized Azsharite" }, obj = { 152620, 152621, 152622, 152631 }, o = "questie" }
  t[10715] = { name = { es = "Mira de Kim'Jael", en = "Kim'Jael's Scope" }, obj = { 153123 }, o = "questie" }
  t[10717] = { name = { es = "Brújula de Kim'Jael", en = "Kim'Jael's Compass" }, obj = { 153123 }, o = "questie" }
  t[10718] = { name = { es = "Cachivache de Kim'Jael", en = "Kim'Jael's Wizzlegoober" }, obj = { 153123 }, o = "questie" }
  t[10722] = { name = { es = "Pollo relleno de Kim'Jael", en = "Kim'Jael's Stuffed Chicken" }, obj = { 153123 }, o = "questie" }
  t[10728] = { name = { es = "Patrón: camisa negra de aventurero", en = "Pattern: Black Swashbuckler's Shirt" }, vendor = { 2663 }, o = "questie" }
  t[10753] = { name = { es = "Amuleto de Grol", en = "Amulet of Grol" }, drop = { 7665 }, pct = { [7665] = 100.0 }, o = "questie" }
  t[10754] = { name = { es = "Amuleto de Sevine", en = "Amulet of Sevine" }, drop = { 7667 }, pct = { [7667] = 100.0 }, o = "questie" }
  t[10755] = { name = { es = "Amuleto de Allistarj", en = "Amulet of Allistarj" }, drop = { 7666 }, pct = { [7666] = 100.0 }, o = "questie" }
  t[10759] = { name = { es = "Cuerno de Rapiñador cortado", en = "Severed Horn of the Defiler" }, drop = { 7664 }, pct = { [7664] = 100.0 }, o = "questie" }
  t[10819] = { name = { es = "Pluma de lechúcico", en = "Wildkin Feather" }, obj = { 153239 }, o = "questie" }
  t[10858] = { name = { es = "Diseño: gran maza de hierro sólido", en = "Plans: Solid Iron Maul" }, vendor = { 1471, 8878, 9179 }, o = "questie" }
  t[10938] = { name = { es = "Esencia mágica inferior", en = "Lesser Magic Essence" }, vendor = { 1318, 3012, 3346, 4228, 4617, 5158, 5695, 5757, 5758, 15419, 257004, 257020 }, o = "questie" }
  t[10939] = { name = { es = "Esencia mágica superior", en = "Greater Magic Essence" }, o = "questie" }
  t[10940] = { name = { es = "Polvo extraño", en = "Strange Dust" }, vendor = { 1318, 3012, 3346, 4228, 4617, 5158, 5757, 5758, 15419, 257004, 257020 }, o = "questie" }
  t[10958] = { name = { es = "Collar de Hilary", en = "Hilary's Necklace" }, obj = { 154357 }, o = "questie" }
  t[10978] = { name = { es = "Fragmento de luz trémula pequeño", en = "Small Glimmering Shard" }, o = "questie" }
  t[10998] = { name = { es = "Esencia astral inferior", en = "Lesser Astral Essence" }, o = "questie" }
  t[10999] = { name = { es = "Ferrovil", en = "Ironfel" }, drop = { 9056 }, pct = { [9056] = 100.0 }, o = "questie" }
  t[11018] = { name = { es = "Tierra de Un'Goro", en = "Un'Goro Soil" }, obj = { 157936 }, o = "questie" }
  t[11038] = { name = { es = "Fórmula: encantar arma de 2M: espíritu inferior", en = "Formula: Enchant 2H Weapon - Lesser Spirit" }, drop = { 3, 48, 98, 115, 122, 154, 202, 203, 205, 206, 212, 213, 217, 218, 335 }, obj = { 2847, 2849, 2850, 2852, 2855, 3642, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297 }, o = "questie" }
  t[11039] = { name = { es = "Fórmula: encantar capa: agilidad menor", en = "Formula: Enchant Cloak - Minor Agility" }, drop = { 3, 48, 98, 121, 122, 124, 154, 202, 203, 205, 206, 210, 212, 213, 217 }, obj = { 2847, 2849, 2850, 2852, 2855, 3642, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297 }, vendor = { 3954, 12043 }, o = "questie" }
  t[11040] = { name = { es = "Mañagrana", en = "Morrowgrain" }, o = "questie" }
  t[11058] = { name = { es = "Aro de Sha'ni", en = "Sha'ni's Nose-Ring" }, drop = { 8977 }, pct = { [8977] = 100.0 }, o = "questie" }
  t[11080] = { name = { es = "Cabeza cortada Gor'tesh", en = "Gor'tesh's Lopped Off Head" }, drop = { 9176, 260466 }, pct = { [9176] = 100.0 }, o = "questie" }
  t[11081] = { name = { es = "Fórmula: encantar escudo: protección inferior", en = "Formula: Enchant Shield - Lesser Protection" }, drop = { 3, 48, 98, 122, 124, 154, 202, 203, 205, 206, 210, 212, 213, 217, 335 }, obj = { 2847, 2849, 2850, 2852, 2855, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297, 75298 }, o = "questie" }
  t[11082] = { name = { es = "Esencia astral superior", en = "Greater Astral Essence" }, o = "questie" }
  t[11083] = { name = { es = "Polvo de alma", en = "Soul Dust" }, o = "questie" }
  t[11084] = { name = { es = "Fragmento con luz trémula grande", en = "Large Glimmering Shard" }, o = "questie" }
  t[11098] = { name = { es = "Fórmula: encantar capa: resistencia inferior a las Sombras", en = "Formula: Enchant Cloak - Lesser Shadow Resistance" }, drop = { 48, 202, 203, 205, 206, 210, 212, 215, 314, 412, 431, 432, 433, 434, 435 }, obj = { 2849, 2850, 2852, 2855, 3714, 3715, 4095, 4096, 74447, 74448, 75295, 75296, 75297, 75298, 75299 }, o = "questie" }
  t[11101] = { name = { es = "Fórmula: encantar brazal: fuerza inferior", en = "Formula: Enchant Bracer - Lesser Strength" }, vendor = { 3954, 12043 }, o = "questie" }
  t[11109] = { name = { es = "Comida para pollos especial", en = "Special Chicken Feed" }, vendor = { 233 }, o = "questie" }
  t[11112] = { name = { es = "Equipo de investigación", en = "Research Equipment" }, obj = { 161521 }, o = "questie" }
  t[11113] = { name = { es = "Cajón de alimentos", en = "Crate of Foodstuffs" }, obj = { 161526 }, o = "questie" }
  t[11114] = { name = { es = "Hueso de dinosaurio", en = "Dinosaur Bone" }, drop = { 6501, 6502, 6503, 6504, 9162, 9163, 9164 }, pct = { [6501] = 28.0, [6502] = 28.0, [6503] = 28.0, [6504] = 28.0, [9162] = 28.0, [9163] = 28.0, [9164] = 28.0 }, obj = { 161527 }, o = "questie" }
  t[11119] = { name = { es = "Cosecha de Milly", en = "Milly's Harvest" }, obj = { 161557 }, o = "questie" }
  t[11126] = { name = { es = "Tablilla de Kurniya", en = "Tablet of Kurniya" }, drop = { 9017 }, pct = { [9017] = 100.0 }, o = "questie" }
  t[11127] = { name = { es = "Mercancías desperdiciadas", en = "Scavenged Goods" }, obj = { 164662 }, o = "questie" }
  t[11128] = { name = { es = "Vara de oro", en = "Golden Rod" }, o = "questie" }
  t[11129] = { name = { es = "Esencia de los elementos", en = "Essence of the Elements" }, drop = { 8905, 8906, 8908, 8909, 8910, 8911, 8923, 9017, 9025, 9026, 9156 }, pct = { [8905] = 33.0, [8906] = 33.0, [8908] = 33.0, [8909] = 33.0, [8910] = 33.0, [8911] = 33.0, [8923] = 33.0, [9017] = 33.0, [9025] = 33.0, [9026] = 33.0, [9156] = 33.0 }, o = "questie" }
  t[11131] = { name = { es = "Muestra de pared de colmena", en = "Hive Wall Sample" }, obj = { 174793 }, o = "questie" }
  t[11134] = { name = { es = "Esencia mística inferior", en = "Lesser Mystic Essence" }, o = "questie" }
  t[11135] = { name = { es = "Esencia mística superior", en = "Greater Mystic Essence" }, o = "questie" }
  t[11137] = { name = { es = "Polvo de visión", en = "Vision Dust" }, o = "questie" }
  t[11138] = { name = { es = "Fragmento resplandeciente pequeño", en = "Small Glowing Shard" }, o = "questie" }
  t[11139] = { name = { es = "Fragmento resplandeciente grande", en = "Large Glowing Shard" }, o = "questie" }
  t[11143] = { name = { es = "Engranaje", en = "Nugget Slug" }, obj = { 161752 }, o = "questie" }
  t[11144] = { name = { es = "Vara de veraplata", en = "Truesilver Rod" }, o = "questie" }
  t[11150] = { name = { es = "Fórmula: encantar guantes: minería", en = "Formula: Enchant Gloves - Mining" }, drop = { 1051, 1052, 1053, 1054, 1364 }, o = "questie" }
  t[11151] = { name = { es = "Fórmula: encantar guantes: herboristería", en = "Formula: Enchant Gloves - Herbalism" }, drop = { 3834, 3919, 4028, 4029, 4030 }, o = "questie" }
  t[11152] = { name = { es = "Fórmula: encantar guantes: pesca", en = "Formula: Enchant Gloves - Fishing" }, drop = { 2374, 2375, 2376, 2377, 14276 }, o = "questie" }
  t[11163] = { name = { es = "Fórmula: encantar brazal: desvío inferior", en = "Formula: Enchant Bracer - Lesser Deflection" }, vendor = { 2381, 2821 }, o = "questie" }
  t[11164] = { name = { es = "Fórmula: encantar arma: bestiacida inferior", en = "Formula: Enchant Weapon - Lesser Beastslayer" }, drop = { 92, 205, 206, 210, 212, 314, 412, 431, 511, 522, 533, 570, 587, 588, 595 }, obj = { 2852, 2855, 2857, 4095, 4096, 4149, 75296, 75297, 75299, 75300, 105570, 105578, 105579, 105581, 153462 }, o = "questie" }
  t[11165] = { name = { es = "Fórmula: encantar arma: mataelementales inferior", en = "Formula: Enchant Weapon - Lesser Elemental Slayer" }, drop = { 92, 206, 210, 300, 314, 315, 334, 412, 533, 570, 587, 595, 604, 660, 667 }, obj = { 2852, 2855, 2857, 4095, 4096, 4149, 75296, 75297, 75299, 75300, 105570, 105578, 105579, 105581, 153462 }, o = "questie" }
  t[11166] = { name = { es = "Fórmula: encantar guantes: desuello", en = "Formula: Enchant Gloves - Skinning" }, drop = { 2556, 2557, 2558, 2605, 2606 }, o = "questie" }
  t[11167] = { name = { es = "Fórmula: encantar botas: espíritu inferior", en = "Formula: Enchant Boots - Lesser Spirit" }, drop = { 92, 522, 588, 595, 597, 660, 667, 671, 674, 675, 679, 681, 683, 684, 685 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 153462 }, o = "questie" }
  t[11168] = { name = { es = "Fórmula: encantar escudo: bloqueo inferior", en = "Formula: Enchant Shield - Lesser Block" }, drop = { 595, 684, 765, 937, 1557, 2254, 2565, 2570, 2588, 2595, 2850, 2852, 4140, 4286, 4287 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 141979, 153462 }, o = "questie" }
  t[11172] = { name = { es = "Garras de plata", en = "Silvery Claws" }, drop = { 8956, 8957, 8958, 8959, 8960, 8961, 14339, 14344 }, pct = { [8956] = 45.0, [8957] = 45.0, [8958] = 45.0, [8959] = 45.0, [8960] = 45.0, [8961] = 45.0, [14339] = 45.0, [14344] = 45.0 }, o = "questie" }
  t[11173] = { name = { es = "Corazón Troncoferro", en = "Irontree Heart" }, drop = { 7138, 7139 }, pct = { [7138] = 45.0, [7139] = 45.0 }, o = "questie" }
  t[11174] = { name = { es = "Esencia abisal inferior", en = "Lesser Nether Essence" }, o = "questie" }
  t[11175] = { name = { es = "Esencia abisal superior", en = "Greater Nether Essence" }, o = "questie" }
  t[11176] = { name = { es = "Polvo onírico", en = "Dream Dust" }, o = "questie" }
  t[11177] = { name = { es = "Fragmento radiante pequeño", en = "Small Radiant Shard" }, o = "questie" }
  t[11178] = { name = { es = "Fragmento radiante grande", en = "Large Radiant Shard" }, o = "questie" }
  t[11179] = { name = { es = "Llama dorada", en = "Golden Flame" }, obj = { 164910 }, o = "questie" }
  t[11184] = { name = { es = "Cristal de poder azul", en = "Blue Power Crystal" }, obj = { 164658, 164778 }, o = "questie" }
  t[11185] = { name = { es = "Cristal de poder verde", en = "Green Power Crystal" }, obj = { 164659, 164779 }, o = "questie" }
  t[11186] = { name = { es = "Cristal de poder rojo", en = "Red Power Crystal" }, obj = { 164660, 164780 }, o = "questie" }
  t[11188] = { name = { es = "Cristal de poder amarillo", en = "Yellow Power Crystal" }, obj = { 164661, 164781 }, o = "questie" }
  t[11202] = { name = { es = "Fórmula: encantar escudo: aguante", en = "Formula: Enchant Shield - Stamina" }, drop = { 92, 193, 670, 671, 674, 679, 680, 687, 690, 696, 709, 710, 730, 731, 741 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 141979, 142184, 153451, 153462 }, o = "questie" }
  t[11203] = { name = { es = "Fórmula: encantar guantes: minería avanzada", en = "Formula: Enchant Gloves - Advanced Mining" }, drop = { 674 }, o = "questie" }
  t[11204] = { name = { es = "Fórmula: encantar brazal: espíritu superior", en = "Formula: Enchant Bracer - Greater Spirit" }, drop = { 92, 193, 597, 660, 667, 674, 678, 679, 680, 684, 686, 687, 690, 691, 696 }, obj = { 2855, 2857, 4149, 105570, 105578, 105579, 105581, 141979, 153451, 153462 }, o = "questie" }
  t[11205] = { name = { es = "Fórmula: encantar guantes: herboristería avanzada", en = "Formula: Enchant Gloves - Advanced Herbalism" }, drop = { 764, 765, 766, 1081, 14448 }, o = "questie" }
  t[11206] = { name = { es = "Fórmula: encantar capa: agilidad inferior", en = "Formula: Enchant Cloak - Lesser Agility" }, drop = { 2246, 5623, 7805 }, o = "questie" }
  t[11207] = { name = { es = "Fórmula: encantar arma: arma ígnea", en = "Formula: Enchant Weapon - Fiery Weapon" }, drop = { 9024 }, o = "questie" }
  t[11208] = { name = { es = "Fórmula: encantar arma: matanza de demonios", en = "Formula: Enchant Weapon - Demonslaying" }, drop = { 193, 669, 679, 687, 709, 710, 743, 750, 769, 1081, 1087, 1088, 1488, 1489, 1490 }, obj = { 4149, 141979, 142184, 153451, 153453, 153462, 153464, 153469, 179697 }, o = "questie" }
  t[11223] = { name = { es = "Fórmula: encantar brazal: desvío", en = "Formula: Enchant Bracer - Deflection" }, vendor = { 989, 4229 }, o = "questie" }
  t[11224] = { name = { es = "Fórmula: encantar escudo: resistencia a Escarcha", en = "Formula: Enchant Shield - Frost Resistance" }, drop = { 193, 751, 1783, 1784, 1787, 1791, 1796, 1835, 1883, 2639, 2642, 2643, 2647, 2648, 2680 }, obj = { 4149, 153451, 153453, 153462, 179697 }, o = "questie" }
  t[11225] = { name = { es = "Fórmula: encantar brazal: aguante superior", en = "Formula: Enchant Bracer - Greater Stamina" }, drop = { 193, 674, 709, 743, 744, 747, 750, 781, 784, 922, 1060, 1087, 1088, 1488, 1489 }, obj = { 4149, 141979, 142184, 153451, 153453, 153462, 153464, 153469, 179697 }, o = "questie" }
  t[11226] = { name = { es = "Fórmula: encantar guantes: equitación", en = "Formula: Enchant Gloves - Riding Skill" }, drop = { 1783, 1791, 2505, 2645, 2656, 2657, 2852, 4465, 4506, 5225, 5228, 5259, 5267, 5270, 5336 }, obj = { 4149, 153451, 153453, 153454, 153462, 179697, 181798 }, o = "questie" }
  t[11227] = { name = { es = "Trozo del estandarte de Krom'zar", en = "Piece of Krom'zar's Banner" }, obj = { 164690 }, o = "questie" }
  t[11230] = { name = { es = "Esencia ígnea encerrada", en = "Encased Fiery Essence" }, drop = { 9016 }, o = "questie" }
  t[11242] = { name = { es = "Raíz del mal", en = "Evoroot" }, obj = { 164798 }, o = "questie" }
  t[11243] = { name = { es = "Elixir de Videre", en = "Videre Elixir" }, drop = { 7775 }, o = "questie" }
  t[11266] = { name = { es = "Fragmento elemental fracturado", en = "Fractured Elemental Shard" }, drop = { 7032, 7039, 8981, 228973, 229549 }, pct = { [7032] = 50.0, [7039] = 50.0, [8981] = 50.0 }, o = "questie" }
  t[11268] = { name = { es = "Cabeza de Argelmach", en = "Head of Argelmach" }, drop = { 8983 }, pct = { [8983] = 100.0 }, o = "questie" }
  t[11269] = { name = { es = "Núcleo elemental intacto", en = "Intact Elemental Core" }, drop = { 8905, 8906, 8907, 8908, 278644 }, pct = { [8905] = 80.0, [8906] = 80.0, [8907] = 80.0, [8908] = 80.0 }, o = "questie" }
  t[11291] = { name = { es = "Madera de estrella", en = "Star Wood" }, vendor = { 227, 734, 791, 1149, 1285, 1318, 1448, 1452, 1650, 2084, 2381, 2397, 2401, 2664, 2803 }, o = "questie" }
  t[11309] = { name = { es = "El corazón de la montaña", en = "The Heart of the Mountain" }, obj = { 165554 }, o = "questie" }
  t[11312] = { name = { es = "Receta de Cebatruenos perdida", en = "Lost Thunderbrew Recipe" }, drop = { 9537, 9541 }, pct = { [9537] = 100.0, [9541] = 100.0 }, o = "questie" }
  t[11313] = { name = { es = "Cabeza de Ribbly", en = "Ribbly's Head" }, drop = { 9543 }, pct = { [9543] = 100.0 }, o = "questie" }
  t[11315] = { name = { es = "Brote pétalo de sangre", en = "Bloodpetal Sprout" }, drop = { 6498, 6499, 6500, 6501, 6502, 6503, 6505, 6506, 6507, 6508, 6509, 6510, 6511, 6512, 6513 }, pct = { [6498] = 100.0, [6499] = 100.0, [6500] = 100.0, [6501] = 100.0, [6502] = 100.0, [6503] = 100.0, [6505] = 100.0, [6506] = 100.0, [6507] = 100.0, [6508] = 100.0, [6509] = 100.0, [6510] = 100.0, [6511] = 100.0, [6512] = 100.0, [6513] = 100.0 }, obj = { 164958 }, o = "questie" }
  t[11316] = { name = { es = "Pétalo de sangre", en = "Bloodpetal" }, drop = { 6509, 6510, 6511, 6512 }, pct = { [6509] = 80.0, [6510] = 80.0, [6511] = 80.0, [6512] = 80.0 }, o = "questie" }
  t[11318] = { name = { es = "Calima Atal'ai", en = "Atal'ai Haze" }, drop = { 8384, 5226, 5228 }, pct = { [8384] = 80.0, [5226] = 40.0, [5228] = 40.0 }, o = "questie" }
  t[11325] = { name = { es = "Jarra de cerveza tradicional Hierro Negro", en = "Dark Iron Ale Mug" }, drop = { 275, 8895, 9545, 9547, 9554, 10043 }, obj = { 165738, 165739 }, vendor = { 9499 }, o = "questie" }
  t[11370] = { name = { es = "Hierro Negro", en = "Dark Iron Ore" }, obj = { 165658 }, o = "questie" }
  t[11371] = { name = { es = "Lingote Hierro Negro", en = "Dark Iron Bar" }, o = "questie" }
  t[11382] = { name = { es = "Sangre de la Montaña", en = "Blood of the Mountain" }, drop = { 11659, 7035, 7039, 7048, 8892, 8905, 8911, 8912, 8921, 8977, 11658, 11665, 11666, 11668, 11673 }, pct = { [11659] = 12.7 }, obj = { 165658 }, o = "questie" }
  t[11404] = { name = { es = "Ojo de murciélago malvado", en = "Evil Bat Eye" }, drop = { 11368, 8602, 8601, 8600, 11897, 8927, 14750 }, pct = { [11368] = 21.4, [8602] = 20.3, [8601] = 18.3, [8600] = 17.9, [11897] = 14.2, [8927] = 13.1, [14750] = 4.2 }, o = "questie" }
  t[11405] = { name = { es = "Veta gigante de plata", en = "Giant Silver Vein" }, drop = { 6146, 6147, 6148 }, pct = { [6146] = 100.0, [6147] = 100.0, [6148] = 100.0 }, o = "questie" }
  t[11407] = { name = { es = "Pelambre de oso rasgado", en = "Torn Bear Pelt" }, drop = { 3811, 12037, 3810, 2356, 12678, 14280, 3809, 2354, 2351 }, pct = { [3811] = 25.1, [12037] = 22.1, [3810] = 16.5, [2356] = 15.5, [12678] = 13.6, [14280] = 12.0, [3809] = 8.3, [2354] = 8.0, [2351] = 8.0 }, o = "questie" }
  t[11413] = { name = { es = "Vial de Nagmara lleno", en = "Nagmara's Filled Vial" }, obj = { 165678 }, o = "questie" }
  t[11464] = { name = { es = "Información perdida del alguacil Windsor", en = "Marshal Windsor's Lost Information" }, drop = { 9033 }, pct = { [9033] = 100.0 }, o = "questie" }
  t[11465] = { name = { es = "Información perdida del alguacil Windsor", en = "Marshal Windsor's Lost Information" }, drop = { 8983 }, pct = { [8983] = 100.0 }, o = "questie" }
  t[11467] = { name = { es = "Medallón Roca Negra", en = "Blackrock Medallion" }, drop = { 7055, 9690, 9694, 9697, 7025, 7026, 7027, 7028, 7029, 10077, 9522, 9605 }, pct = { [7055] = 45.0, [9690] = 45.0, [9694] = 45.0, [9697] = 45.0, [7025] = 33.0, [7026] = 33.0, [7027] = 33.0, [7028] = 33.0, [7029] = 33.0, [10077] = 33.0 }, o = "questie" }
  t[11468] = { name = { es = "Talega extraña Hierro Negro", en = "Dark Iron Fanny Pack" }, drop = { 8889, 8890, 8891, 8892, 8893, 8894, 8895, 8896, 8897, 8898, 8899, 8900, 8902, 8903, 8904 }, pct = { [8889] = 80.0, [8890] = 80.0, [8891] = 80.0, [8892] = 80.0, [8893] = 80.0, [8894] = 80.0, [8895] = 80.0, [8896] = 80.0, [8897] = 80.0, [8898] = 80.0, [8899] = 80.0, [8900] = 80.0, [8902] = 80.0, [8903] = 80.0, [8904] = 80.0 }, o = "questie" }
  t[11470] = { name = { es = "Trascripción de tablilla", en = "Tablet Transcript" }, obj = { 169294 }, o = "questie" }
  t[11472] = { name = { es = "Costillas de acechador Melenargenta", en = "Silvermane Stalker Flank" }, drop = { 2926 }, pct = { [2926] = 35.0 }, o = "questie" }
  t[11476] = { name = { es = "Pelambre de U'cha", en = "U'cha's Pelt" }, drop = { 9622 }, pct = { [9622] = 100.0 }, o = "questie" }
  t[11477] = { name = { es = "Garra de ravasaurio blanco", en = "White Ravasaur Claw" }, drop = { 6505, 6506, 6507, 6508, 6581, 9683, 9684 }, pct = { [6505] = 20.0, [6506] = 20.0, [6507] = 20.0, [6508] = 20.0, [6581] = 20.0, [9683] = 20.0, [9684] = 20.0 }, o = "questie" }
  t[11478] = { name = { es = "Pelambre de gorila de Un'Goro", en = "Un'Goro Gorilla Pelt" }, drop = { 6514, 242137 }, pct = { [6514] = 100.0 }, o = "questie" }
  t[11479] = { name = { es = "Pelambre de vapuleador de Un'Goro", en = "Un'Goro Stomper Pelt" }, drop = { 6513 }, pct = { [6513] = 100.0 }, o = "questie" }
  t[11480] = { name = { es = "Pelambre de Tronador de Un'Goro", en = "Un'Goro Thunderer Pelt" }, drop = { 6516 }, pct = { [6516] = 100.0 }, o = "questie" }
end bloque() end
do local function bloque()
  t[11503] = { name = { es = "Sangre de ámbar", en = "Blood Amber" }, drop = { 7100, 7101, 7104 }, pct = { [7100] = 100.0, [7101] = 100.0, [7104] = 100.0 }, o = "questie" }
  t[11504] = { name = { es = "Trozo de trillanodonte muerto", en = "Piece of Threshadon Carcass" }, obj = { 166863 }, o = "questie" }
  t[11509] = { name = { es = "Glándula de feromonas de ravasaurio", en = "Ravasaur Pheromone Gland" }, drop = { 9683 }, pct = { [9683] = 100.0 }, o = "questie" }
  t[11510] = { name = { es = "Cabeza de Lar'korwi", en = "Lar'korwi's Head" }, drop = { 9684 }, pct = { [9684] = 100.0 }, o = "questie" }
  t[11513] = { name = { es = "Vitriolo corrupto", en = "Tainted Vitriol" }, obj = { 324, 1734, 2040, 2047, 73941, 123309, 123310, 123848, 150079, 150080, 150081, 150082, 176643, 176645, 181108 }, o = "questie" }
  t[11514] = { name = { es = "Agente máculo", en = "Fel Creep" }, obj = { 142141, 142145, 176587, 176636, 176637, 176638, 176639, 176640, 176641, 176642 }, o = "questie" }
  t[11515] = { name = { es = "Fragmento de alma corrupto", en = "Corrupted Soul Shard" }, drop = { 7120, 7118, 7114, 9861, 9860, 9518, 7093, 9862, 9877, 9601, 14343, 7138, 7097, 7139, 7108 }, pct = { [7120] = 35.1, [7118] = 34.4, [7114] = 34.0, [9861] = 33.9, [9860] = 32.8, [9518] = 29.9, [7093] = 29.7, [9862] = 29.0, [9877] = 25.6, [9601] = 25.0, [14343] = 25.0, [7138] = 24.2, [7097] = 23.8, [7139] = 22.5, [7108] = 22.0 }, o = "questie" }
  t[11522] = { name = { es = "Tótem de plata de Aquementas", en = "Silver Totem of Aquementas" }, drop = { 9453 }, o = "questie" }
  t[11583] = { name = { es = "Manzana de cactus", en = "Cactus Apple" }, obj = { 171938 }, o = "questie" }
  t[11610] = { name = { es = "Diseño: pulverizador Hierro Negro", en = "Plans: Dark Iron Pulverizer" }, drop = { 9028 }, o = "questie" }
  t[11611] = { name = { es = "Diseño: taladora Hierro Negro", en = "Plans: Dark Iron Sunderer" }, drop = { 9554, 10043 }, o = "questie" }
  t[11612] = { name = { es = "Diseño: placas Hierro Negro", en = "Plans: Dark Iron Plate" }, drop = { 9543 }, o = "questie" }
  t[11614] = { name = { es = "Diseño: malla Hierro Negro", en = "Plans: Dark Iron Mail" }, drop = { 8898, 8899, 8900, 8906, 8907, 8908, 8911, 8920 }, obj = { 173232 }, o = "questie" }
  t[11615] = { name = { es = "Diseño: hombreras Hierro Negro", en = "Plans: Dark Iron Shoulders" }, drop = { 8889, 8890, 8891, 8892, 8894, 8895, 8896, 8898, 8899, 8909, 8912, 8913, 9438, 9445 }, obj = { 173234 }, o = "questie" }
  t[11674] = { name = { es = "Lazo maldito de fuego de jade", en = "Jadefire Felbind" }, drop = { 7105, 7106, 7107, 7108, 7109, 7110, 7111 }, pct = { [7105] = 23.0, [7106] = 23.0, [7107] = 23.0, [7108] = 23.0, [7109] = 23.0, [7110] = 23.0, [7111] = 23.0 }, o = "questie" }
  t[11723] = { name = { es = "Flameberge equilibrado de Buenacero", en = "Goodsteel's Balanced Flameberge" }, drop = { 9916 }, pct = { [9916] = 100.0 }, o = "questie" }
  t[11724] = { name = { es = "Paquete con retraso", en = "Overdue Package" }, obj = { 174728 }, o = "questie" }
  t[11725] = { name = { es = "Pata de cristal sólido", en = "Solid Crystal Leg Shaft" }, drop = { 5856 }, pct = { [5856] = 80.0 }, o = "questie" }
  t[11727] = { name = { es = "Libro de contabilidad de Buenacero", en = "Goodsteel Ledger" }, obj = { 173266 }, o = "questie" }
  t[11732] = { name = { es = "Tratado sobre Reflexión", en = "Libram of Rumination" }, drop = { 8551, 11887, 10608, 7668, 9451, 11454, 9044, 9199, 8891, 8914, 6006, 8892, 8893, 11442, 9545 }, pct = { [8551] = 9.1, [11887] = 5.6, [10608] = 2.5, [7668] = 1.8, [9451] = 1.8, [11454] = 1.6, [9044] = 0.6, [9199] = 0.1, [8891] = 0.1, [8914] = 0.1, [6006] = 0.0, [8892] = 0.0, [8893] = 0.0, [11442] = 0.0, [9545] = 0.0 }, o = "questie" }
  t[11733] = { name = { es = "Tratado sobre Constitución", en = "Libram of Constitution" }, drop = { 11440, 5977, 11454, 7037, 10605, 9450, 11355, 5978, 7523, 9258, 8525, 8524, 7669, 11451, 9239 }, pct = { [11440] = 7.1, [5977] = 4.3, [11454] = 3.8, [7037] = 2.9, [10605] = 1.7, [9450] = 1.2, [11355] = 0.6, [5978] = 0.4, [7523] = 0.4, [9258] = 0.4, [8525] = 0.4, [8524] = 0.2, [7669] = 0.2, [11451] = 0.1, [9239] = 0.1 }, o = "questie" }
  t[11734] = { name = { es = "Tratado sobre Tenacidad", en = "Libram of Tenacity" }, drop = { 9044, 8525, 1827, 8524, 8523, 6005, 9464, 7036, 9445, 1834, 11440, 9199, 8895, 9677, 9239 }, pct = { [9044] = 1.8, [8525] = 0.6, [1827] = 0.5, [8524] = 0.5, [8523] = 0.4, [6005] = 0.2, [9464] = 0.2, [7036] = 0.2, [9445] = 0.2, [1834] = 0.2, [11440] = 0.2, [9199] = 0.1, [8895] = 0.1, [9677] = 0.1, [9239] = 0.1 }, o = "questie" }
  t[11736] = { name = { es = "Tratado sobre Recuperación", en = "Libram of Resilience" }, drop = { 9046, 11887, 7036, 8551, 6144, 6008, 1835, 9680, 9451, 9258, 9199, 11516, 11440, 9267, 9200 }, pct = { [9046] = 9.1, [11887] = 5.3, [7036] = 3.3, [8551] = 1.4, [6144] = 1.0, [6008] = 0.6, [1835] = 0.4, [9680] = 0.2, [9451] = 0.1, [9258] = 0.1, [9199] = 0.1, [11516] = 0.1, [11440] = 0.1, [9267] = 0.1, [9200] = 0.1 }, o = "questie" }
  t[11737] = { name = { es = "Tratado sobre Voracidad", en = "Libram of Voracity" }, drop = { 10605, 8914, 10801, 10580, 8523, 7036, 11454, 8541, 7038, 9677, 9445, 10411, 9200, 11440, 9258 }, pct = { [10605] = 3.8, [8914] = 2.4, [10801] = 2.0, [10580] = 1.6, [8523] = 0.7, [7036] = 0.6, [11454] = 0.3, [8541] = 0.3, [7038] = 0.2, [9677] = 0.2, [9445] = 0.2, [10411] = 0.2, [9200] = 0.2, [11440] = 0.2, [9258] = 0.2 }, o = "questie" }
  t[11751] = { name = { es = "Esencia ardiente", en = "Burning Essence" }, drop = { 7370 }, obj = { 160845 }, o = "questie" }
  t[11752] = { name = { es = "Sangre negra de los Atormentados", en = "Black Blood of the Tormented" }, drop = { 7370 }, obj = { 160845 }, o = "questie" }
  t[11753] = { name = { es = "Ojo de Kajal", en = "Eye of Kajal" }, drop = { 7370 }, obj = { 160845 }, o = "questie" }
  t[11754] = { name = { es = "Diamante negro", en = "Black Diamond" }, drop = { 9677, 9678, 8904, 8915, 8897, 8913, 8902, 8900, 8916, 8896, 8920, 9680, 8903, 9545, 8914 }, pct = { [9677] = 10.1, [9678] = 8.3, [8904] = 8.2, [8915] = 8.1, [8897] = 8.0, [8913] = 7.9, [8902] = 7.9, [8900] = 7.8, [8916] = 7.8, [8896] = 7.6, [8920] = 7.5, [9680] = 7.4, [8903] = 6.9, [9545] = 6.6, [8914] = 6.4 }, obj = { 165658 }, o = "questie" }
  t[11813] = { name = { es = "Fórmula: corazón humeante de la montaña", en = "Formula: Smoking Heart of the Mountain" }, drop = { 9025 }, o = "questie" }
  t[11827] = { name = { es = "Esquema: Lil' Humillo", en = "Schematic: Lil' Smoky" }, drop = { 6229 }, o = "questie" }
  t[11828] = { name = { es = "Esquema: bomba mascota", en = "Schematic: Pet Bombling" }, drop = { 7800 }, o = "questie" }
  t[11829] = { name = { es = "Cenizas de Un'Goro", en = "Un'Goro Ash" }, drop = { 6520, 6521, 14460, 9376, 14461 }, pct = { [6520] = 100.0, [6521] = 100.0, [14460] = 100.0, [9376] = 10.0, [14461] = 10.0 }, o = "questie" }
  t[11830] = { name = { es = "Escama diemetradón de telaraña", en = "Webbed Diemetradon Scale" }, drop = { 9162, 9163, 9164 }, pct = { [9162] = 20.0, [9163] = 20.0, [9164] = 20.0 }, o = "questie" }
  t[11831] = { name = { es = "Escama de pterrordax de telaraña", en = "Webbed Pterrordax Scale" }, drop = { 9165, 9166, 9167 }, pct = { [9165] = 20.0, [9166] = 20.0, [9167] = 20.0 }, o = "questie" }
  t[11834] = { name = { es = "Alquitrán muy pegajoso", en = "Super Sticky Tar" }, drop = { 6517, 6518, 6519, 6527 }, pct = { [6517] = 33.0, [6518] = 33.0, [6519] = 33.0, [6527] = 33.0 }, o = "questie" }
  t[11835] = { name = { es = "Cerebro de reina Gorishi", en = "Gorishi Queen Brain" }, drop = { 10041 }, pct = { [10041] = 100.0 }, o = "questie" }
  t[11837] = { name = { es = "Glándula secretora de olor Gorishi", en = "Gorishi Scent Gland" }, drop = { 6551, 6552, 6553, 6554, 6555, 10040, 10041 }, pct = { [6551] = 8.0, [6552] = 8.0, [6553] = 8.0, [6554] = 8.0, [6555] = 8.0, [10040] = 8.0 }, o = "questie" }
  t[11947] = { name = { es = "Jarra llena de moco maldito", en = "Filled Cursed Ooze Jar" }, drop = { 7086 }, o = "questie" }
  t[11949] = { name = { es = "Jarra de moco manchado llena", en = "Filled Tainted Ooze Jar" }, drop = { 7092 }, o = "questie" }
  t[11954] = { name = { es = "Jarra de muestra pura llena", en = "Filled Pure Sample Jar" }, drop = { 6556, 6557, 6559 }, o = "questie" }
  t[12037] = { name = { es = "Carne misteriosa", en = "Mystery Meat" }, drop = { 1082, 1084, 1150, 1151, 1152, 1809, 2578, 2579, 2580, 2635, 2829, 2830, 2831, 2931, 4139 }, o = "questie" }
  t[12162] = { name = { es = "Diseño: espada corta de hierro endurecido", en = "Plans: Hardened Iron Shortsword" }, vendor = { 2843, 3356, 5512 }, o = "questie" }
  t[12163] = { name = { es = "Diseño: espada ancha de acero lunar", en = "Plans: Moonsteel Broadsword" }, vendor = { 2482 }, o = "questie" }
  t[12164] = { name = { es = "Diseño: hacha de hierro macizo", en = "Plans: Massive Iron Axe" }, vendor = { 1146, 2483 }, o = "questie" }
  t[12184] = { name = { es = "Carne de raptor", en = "Raptor Flesh" }, drop = { 685, 686, 687, 730, 854, 855, 856, 1140, 2559, 2560, 2561, 4351, 4352, 4355, 4356 }, o = "questie" }
  t[12191] = { name = { es = "Arcón de Amanecer de plata", en = "Silver Dawning's Lockbox" }, obj = { 175165 }, o = "questie" }
  t[12192] = { name = { es = "Arcón del Halo de bruma", en = "Mist Veil's Lockbox" }, obj = { 175166 }, o = "questie" }
  t[12202] = { name = { es = "Carne de tigre", en = "Tiger Meat" }, drop = { 681, 682, 698, 728, 729, 731, 772, 976, 1085, 2731, 2732, 2734, 7430, 7431, 7432 }, o = "questie" }
  t[12203] = { name = { es = "Carne de lobo rojo", en = "Red Wolf Meat" }, drop = { 1817, 2680, 2681, 2727, 2728, 2729, 2730, 2753, 2923, 2924, 2925, 2926, 4304, 4548, 4660 }, o = "questie" }
  t[12204] = { name = { es = "Carne de kodo pesada", en = "Heavy Kodo Meat" }, drop = { 4700, 4701, 4702 }, o = "questie" }
  t[12205] = { name = { es = "Carne de araña blanca", en = "White Spider Meat" }, drop = { 769, 858, 1821, 1822, 1824, 2686, 2707, 4376, 4377, 4378, 4379, 4380, 4411, 4412, 4413 }, o = "questie" }
  t[12206] = { name = { es = "Carne de cangrejo tierna", en = "Tender Crab Meat" }, drop = { 922, 1088, 2544, 255901, 256807, 260235 }, o = "questie" }
  t[12207] = { name = { es = "Huevo gigante", en = "Giant Egg" }, drop = { 7808, 2929, 7450, 2928, 7451, 2927, 7452, 7453, 7454, 1809, 7456, 7099, 7376, 7097, 2931 }, pct = { [7808] = 57.4, [2929] = 53.8, [7450] = 51.0, [2928] = 50.1, [7451] = 49.6, [2927] = 48.1, [7452] = 47.6, [7453] = 47.3, [7454] = 46.3, [1809] = 41.1, [7456] = 40.8, [7099] = 40.4, [7376] = 40.3, [7097] = 40.0, [2931] = 39.9 }, o = "questie" }
  t[12208] = { name = { es = "Carne de lobo tierna", en = "Tender Wolf Meat" }, drop = { 1817, 2680, 2681, 2730, 2753, 2923, 2924, 2925, 2926, 5286, 5287, 5288, 5356, 5425, 5426 }, o = "questie" }
  t[12219] = { name = { es = "Lacre de ascensión sin adornar", en = "Unadorned Seal of Ascension" }, drop = { 9692, 9268, 9262, 9258, 9264, 9717, 9716, 9269, 9044, 9693, 9263, 9583, 9261, 9266, 9197 }, pct = { [9692] = 22.6, [9268] = 19.5, [9262] = 18.0, [9258] = 15.2, [9264] = 14.3, [9717] = 13.5, [9716] = 13.3, [9269] = 12.9, [9044] = 12.9, [9693] = 12.8, [9263] = 12.5, [9583] = 12.5, [9261] = 12.5, [9266] = 12.4, [9197] = 12.1 }, o = "questie" }
  t[12223] = { name = { es = "Ala de murciélago carnosa", en = "Meaty Bat Wing" }, drop = { 1553, 1554, 3866, 3868, 10357 }, o = "questie" }
  t[12226] = { name = { es = "Receta: ala de murciélago crujiente", en = "Recipe: Crispy Bat Wing" }, vendor = { 2118 }, o = "questie" }
  t[12227] = { name = { es = "Receta: chuleta de lobo magro", en = "Recipe: Lean Wolf Steak" }, vendor = { 12246 }, o = "questie" }
  t[12228] = { name = { es = "Receta: raptor asado", en = "Recipe: Roast Raptor" }, vendor = { 734, 1148, 2810, 2821, 4879, 4897, 12245 }, o = "questie" }
  t[12229] = { name = { es = "Receta: costillas de lobo picantes", en = "Recipe: Hot Wolf Ribs" }, vendor = { 7947, 8145, 12246 }, o = "questie" }
  t[12230] = { name = { es = "Muestra de babosa de Frondavil", en = "Felwood Slime Sample" }, drop = { 7086, 7092, 14345, 260975 }, pct = { [7086] = 100.0, [7092] = 100.0, [14345] = 100.0 }, o = "questie" }
  t[12231] = { name = { es = "Receta: estofado de la selva", en = "Recipe: Jungle Stew" }, vendor = { 734, 1148, 12245 }, o = "questie" }
  t[12232] = { name = { es = "Receta: sorpresa de carroñero", en = "Recipe: Carrion Surprise" }, vendor = { 989, 4879, 9636, 12245 }, o = "questie" }
  t[12233] = { name = { es = "Receta: estofado misterioso", en = "Recipe: Mystery Stew" }, vendor = { 4897, 8150, 12246 }, o = "questie" }
  t[12234] = { name = { es = "Muestra de Frondavil corrupta", en = "Corrupted Felwood Sample" }, obj = { 174848 }, o = "questie" }
  t[12235] = { name = { es = "Muestra de babosa de Un'Goro", en = "Un'Goro Slime Sample" }, drop = { 6556, 6557, 6559 }, pct = { [6556] = 100.0, [6557] = 100.0, [6559] = 100.0 }, o = "questie" }
  t[12236] = { name = { es = "Muestra de Un'Goro pura", en = "Pure Un'Goro Sample" }, obj = { 175265 }, o = "questie" }
  t[12237] = { name = { es = "Trozos de cangrejo bueno", en = "Fine Crab Chunks" }, drop = { 2233, 2235 }, pct = { [2233] = 40.0, [2235] = 40.0 }, o = "questie" }
  t[12239] = { name = { es = "Receta: ají aliento de dragón", en = "Recipe: Dragonbreath Chili" }, vendor = { 4879, 4897, 12246 }, o = "questie" }
  t[12240] = { name = { es = "Receta: estofado de kodo pesado", en = "Recipe: Heavy Kodo Stew" }, vendor = { 8150, 9636, 12245 }, o = "questie" }
  t[12242] = { name = { es = "Huesos de criatura marina", en = "Sea Creature Bones" }, obj = { 175207 }, o = "questie" }
  t[12261] = { name = { es = "Diseño: hoja dorada abrasadora", en = "Plans: Searing Golden Blade" }, drop = { 667, 740, 2377, 2567, 2763, 2783, 4292, 4295, 4300, 4302, 4641, 4670, 4728, 4851, 4852 }, obj = { 179697 }, o = "questie" }
  t[12283] = { name = { es = "Esencia de cría", en = "Broodling Essence" }, obj = { 175264 }, o = "questie" }
  t[12289] = { name = { es = "Restos de tortuga marina", en = "Sea Turtle Remains" }, obj = { 176189 }, o = "questie" }
  t[12291] = { name = { es = "Muestra de moco fusionado", en = "Merged Ooze Sample" }, drop = { 9621, 6557 }, pct = { [9621] = 100.0, [6557] = 3.8 }, o = "questie" }
  t[12293] = { name = { es = "Hilo de oro refinado", en = "Fine Gold Thread" }, drop = { 2670 }, o = "questie" }
  t[12324] = { name = { es = "Sello de ascensión forjado", en = "Forged Seal of Ascension" }, obj = { 175322 }, o = "questie" }
  t[12334] = { name = { es = "Esquirlas de Machacahielo", en = "Frostmaul Shards" }, drop = { 10198, 7428, 7429, 269213 }, pct = { [10198] = 100.0, [7428] = 20.0, [7429] = 20.0 }, obj = { 175324 }, o = "questie" }
  t[12335] = { name = { es = "Gema de Espina Ahumada", en = "Gemstone of Smolderthorn" }, drop = { 9237 }, pct = { [9237] = 10.0 }, o = "questie" }
  t[12336] = { name = { es = "Gema de Cumbrerroca", en = "Gemstone of Spirestone" }, drop = { 9196 }, pct = { [9196] = 10.0 }, o = "questie" }
  t[12337] = { name = { es = "Gema de Hacha de Sangre", en = "Gemstone of Bloodaxe" }, drop = { 9568 }, pct = { [9568] = 10.0 }, o = "questie" }
  t[12345] = { name = { es = "Pertenencias de Bijou", en = "Bijou's Belongings" }, obj = { 175334 }, o = "questie" }
  t[12349] = { name = { es = "Muestra del Río Fonroca", en = "Cliffspring River Sample" }, obj = { 175371 }, o = "questie" }
  t[12352] = { name = { es = "Broche de Equipasino", en = "Doomrigger's Clasp" }, obj = { 175382 }, o = "questie" }
  t[12355] = { name = { es = "Talismán de Corrupción", en = "Talisman of Corruption" }, obj = { 177624 }, o = "questie" }
  t[12356] = { name = { es = "Huevo de dracoleón de Nido Alto", en = "Highperch Wyvern Egg" }, obj = { 175384 }, o = "questie" }
  t[12358] = { name = { es = "Tablilla Rocanegra", en = "Darkstone Tablet" }, obj = { 175385 }, o = "questie" }
  t[12359] = { name = { es = "Lingote de torio", en = "Thorium Bar" }, o = "questie" }
  t[12360] = { name = { es = "Lingote de arcanita", en = "Arcanite Bar" }, o = "questie" }
  t[12361] = { name = { es = "Zafiro azul", en = "Blue Sapphire" }, drop = { 1785, 1883, 2640, 2646, 2647, 2852, 4475, 4493, 5247, 5472, 5617, 5976, 5988, 6006, 6010 }, obj = { 324, 123848, 150082, 153451, 153453, 153454, 175404, 176643, 177388, 180215, 181798, 181800, 181802, 181804 }, o = "questie" }
  t[12363] = { name = { es = "Cristal Arcano", en = "Arcane Crystal" }, obj = { 324, 123848, 150082, 175404, 176643, 177388, 180215, 181068, 181069 }, o = "questie" }
  t[12364] = { name = { es = "Esmeralda enorme", en = "Huge Emerald" }, obj = { 324, 123848, 150082, 153453, 153454, 175404, 176643, 177388, 180215, 181068, 181069, 181798, 181800, 181802 }, o = "questie" }
  t[12365] = { name = { es = "Piedra densa", en = "Dense Stone" }, drop = { 1802, 1804, 1806, 1808, 1812, 1813, 1817, 1821, 1824, 1827, 1833, 1834, 1837, 1843, 1883 }, obj = { 324, 123848, 150082, 175404, 176643, 177388, 180215 }, o = "questie" }
  t[12366] = { name = { es = "Pelaje de yeti grueso", en = "Thick Yeti Fur" }, drop = { 7457, 7458 }, pct = { [7457] = 33.0, [7458] = 33.0 }, o = "questie" }
  t[12367] = { name = { es = "Cuerno de yeti prístino", en = "Pristine Yeti Horn" }, drop = { 7459, 7460 }, pct = { [7459] = 10.0, [7460] = 10.0 }, o = "questie" }
  t[12383] = { name = { es = "Pluma Lunadón", en = "Moontouched Feather" }, obj = { 175407 }, o = "questie" }
  t[12402] = { name = { es = "Huevo antiguo", en = "Ancient Egg" }, obj = { 175889 }, o = "questie" }
  t[12411] = { name = { es = "Tercera tablilla Mosh'aru", en = "Third Mosh'aru Tablet" }, obj = { 175487 }, o = "questie" }
  t[12412] = { name = { es = "Cuarta tablilla Mosh'aru", en = "Fourth Mosh'aru Tablet" }, obj = { 175488 }, o = "questie" }
  t[12430] = { name = { es = "E'ko Sable de Hielo", en = "Frostsaber E'ko" }, drop = { 7430, 7433, 7434, 7432, 7431 }, pct = { [7430] = 7.7, [7433] = 7.6, [7434] = 7.5, [7432] = 7.0, [7431] = 6.2 }, o = "questie" }
  t[12431] = { name = { es = "E'ko Nevada", en = "Winterfall E'ko" }, drop = { 7439, 7438, 7440, 7442, 7441, 10916, 10738 }, pct = { [7439] = 14.1, [7438] = 13.7, [7440] = 12.6, [7442] = 10.9, [7441] = 10.4, [10916] = 9.8, [10738] = 8.9 }, o = "questie" }
  t[12432] = { name = { es = "Dentoesquirla E'ko", en = "Shardtooth E'ko" }, drop = { 7446, 7445, 7443, 7444 }, pct = { [7446] = 15.1, [7445] = 8.0, [7443] = 7.1, [7444] = 3.8 }, o = "questie" }
  t[12433] = { name = { es = "E'ko de lechúcico", en = "Wildkin E'ko" }, drop = { 7454, 7453, 7452, 7451, 7450 }, pct = { [7454] = 4.2, [7453] = 4.1, [7452] = 4.0, [7451] = 1.9, [7450] = 1.7 }, o = "questie" }
  t[12434] = { name = { es = "E'ko Orvallo", en = "Chillwind E'ko" }, drop = { 7449, 7448, 7447 }, pct = { [7449] = 8.8, [7448] = 5.4, [7447] = 3.1 }, o = "questie" }
  t[12435] = { name = { es = "E'ko Cardo Nevado", en = "Ice Thistle E'ko" }, drop = { 7460, 7459, 7458, 7457 }, pct = { [7460] = 9.5, [7459] = 8.8, [7458] = 4.8, [7457] = 2.5 }, o = "questie" }
  t[12436] = { name = { es = "E'ko Machacahielo", en = "Frostmaul E'ko" }, drop = { 7429, 7428 }, pct = { [7429] = 40.6, [7428] = 39.7 }, o = "questie" }
  t[12444] = { name = { es = "Cuerno de quimera Orvallo", en = "Uncracked Chillwind Horn" }, drop = { 7447, 7448, 7449 }, pct = { [7447] = 20.0, [7448] = 20.0, [7449] = 20.0 }, o = "questie" }
  t[12467] = { name = { es = "Huevo extraño", en = "Alien Egg" }, obj = { 175565 }, o = "questie" }
  t[12524] = { name = { es = "Amuleto con plumas azules", en = "Blue-feathered Amulet" }, drop = { 7452, 7453, 7454, 12140 }, pct = { [7452] = 50.0, [7453] = 50.0, [7454] = 50.0 }, o = "questie" }
  t[12525] = { name = { es = "Provisiones de Jaron", en = "Jaron's Supplies" }, obj = { 175628, 175629 }, o = "questie" }
  t[12530] = { name = { es = "Huevo de araña de la cumbre", en = "Spire Spider Egg" }, obj = { 175588, 175606 }, o = "questie" }
  t[12562] = { name = { es = "Importantes documentos de Roca Negra", en = "Important Blackrock Documents" }, obj = { 175785 }, o = "questie" }
  t[12567] = { name = { es = "Frasquito lleno", en = "Filled Flasket" }, obj = { 148501 }, o = "questie" }
  t[12607] = { name = { es = "Escamas cromáticas luminosas", en = "Brilliant Chromatic Scale" }, drop = { 10814, 10447, 10442 }, pct = { [10814] = 35.4, [10447] = 33.3, [10442] = 15.4 }, o = "questie" }
  t[12622] = { name = { es = "Carne Dentoesquirla", en = "Shardtooth Meat" }, drop = { 7446, 7445, 7444, 7443, 269275, 269276 }, pct = { [7446] = 62.0, [7445] = 52.0, [7444] = 42.0, [7443] = 32.0 }, o = "questie" }
  t[12623] = { name = { es = "Carne Orvallo", en = "Chillwind Meat" }, drop = { 7447, 7448, 7449 }, pct = { [7447] = 50.0, [7448] = 50.0, [7449] = 50.0 }, o = "questie" }
  t[12630] = { name = { es = "Cabeza de Rend Puño Negro", en = "Head of Rend Blackhand" }, drop = { 10429 }, pct = { [10429] = 100.0 }, o = "questie" }
  t[12638] = { name = { es = "Reloj de Andorhal", en = "Andorhal Watch" }, obj = { 175802 }, o = "questie" }
  t[12644] = { name = { es = "Piedra de pulir densa", en = "Dense Grinding Stone" }, o = "questie" }
  t[12648] = { name = { es = "Espíritu de manáfago encarcelado", en = "Imprisoned Felhound Spirit" }, drop = { 4678 }, o = "questie" }
  t[12649] = { name = { es = "Espíritu infernal encarcelado", en = "Imprisoned Infernal Spirit" }, drop = { 4676 }, o = "questie" }
  t[12655] = { name = { es = "Lingote de torio encantado", en = "Enchanted Thorium Bar" }, o = "questie" }
  t[12662] = { name = { es = "Runa demoníaca", en = "Demonic Rune" }, drop = { 6011, 6200, 6201, 6202, 6652, 7105, 7106, 7107, 7108, 7109, 7110, 7111, 7135, 7136, 7137 }, o = "questie" }
  t[12682] = { name = { es = "Diseño: armadura de torio", en = "Plans: Thorium Armor" }, drop = { 193, 1045, 1046, 1493, 1783, 1784, 1787, 1789, 1791, 1793, 1794, 1795, 1796, 1800, 1801 }, obj = { 4149, 153451, 153453, 153454, 153462, 160845, 179697, 181798 }, o = "questie" }
  t[12683] = { name = { es = "Diseño: cinturón de torio", en = "Plans: Thorium Belt" }, drop = { 193, 1783, 1784, 1785, 1787, 1788, 1789, 1791, 1793, 1794, 1795, 1796, 1800, 1802, 1804 }, obj = { 4149, 153451, 153453, 153454, 153462, 153463, 153464, 153468, 153469, 179697, 181798 }, o = "questie" }
  t[12684] = { name = { es = "Diseño: brazales de torio", en = "Plans: Thorium Bracers" }, drop = { 193, 1047, 1783, 1784, 1785, 1787, 1789, 1791, 1793, 1794, 1795, 1796, 1801, 1802, 1804 }, obj = { 153451, 153453, 153454, 153462, 179697, 181798 }, o = "questie" }
  t[12685] = { name = { es = "Diseño: cinturón radiante", en = "Plans: Radiant Belt" }, drop = { 193, 1783, 1785, 1822, 2521, 2852, 4472, 4475, 5271, 5280, 5288, 5363, 5420, 5456, 5462 }, obj = { 153451, 153453, 153454, 153462, 179697, 181798 }, o = "questie" }
  t[12689] = { name = { es = "Diseño: peto radiante", en = "Plans: Radiant Breastplate" }, drop = { 193, 1559, 1783, 1784, 1785, 1787, 1789, 1791, 1793, 1794, 1795, 1796, 1800, 1802, 1804 }, obj = { 153451, 153453, 153454, 153462, 179697, 181798 }, o = "questie" }
  t[12691] = { name = { es = "Patrón: malla Espina Salvaje", en = "Pattern: Wildthorn Mail" }, drop = { 1046, 1047, 1783, 1784, 1785, 1787, 1789, 1791, 1793, 1794, 1795, 1796, 1802, 1804, 1805 }, obj = { 153451, 153453, 153454, 153462, 160845, 179697, 181798 }, o = "questie" }
  t[12692] = { name = { es = "Diseño: escudo con punta de torio", en = "Plans: Thorium Shield Spike" }, drop = { 1783, 1787, 1791, 2646, 2852, 4472, 4474, 5259, 5472, 6131, 6200, 6202, 6371, 6378, 6513 }, obj = { 153451, 153453, 153454, 153462, 179697, 181798 }, o = "questie" }
  t[12693] = { name = { es = "Diseño: botas de torio", en = "Plans: Thorium Boots" }, drop = { 1045, 1046, 1047, 1784, 1785, 1788, 1789, 1791, 1793, 1794, 1795, 1796, 1802, 1804, 1806 }, obj = { 153453, 153454, 153462, 153463, 153464, 153468, 153469, 160845, 179697, 181798, 181804 }, o = "questie" }
  t[12694] = { name = { es = "Diseño: yelmo de torio", en = "Plans: Thorium Helm" }, drop = { 1048, 1049, 1783, 1784, 1787, 1788, 1789, 1791, 1793, 1794, 1795, 1802, 1804, 1805, 1806 }, obj = { 153453, 153454, 153462, 153463, 153464, 153468, 153469, 160845, 179697, 181798 }, o = "questie" }
  t[12695] = { name = { es = "Diseño: guantes radiantes", en = "Plans: Radiant Gloves" }, drop = { 193, 1046, 1048, 1049, 1050, 1783, 1784, 1785, 1787, 1788, 1791, 1794, 1795, 1796, 1802 }, obj = { 153453, 153454, 153462, 160845, 176224, 179697, 181798, 181800, 181802 }, o = "questie" }
  t[12697] = { name = { es = "Diseño: botas radiantes", en = "Plans: Radiant Boots" }, drop = { 193, 1045, 1046, 1047, 1050, 1783, 1784, 1787, 1788, 1789, 1791, 1794, 1795, 1796, 1802 }, obj = { 153453, 153454, 153462, 153463, 153464, 153468, 153469, 160845, 179697, 181798 }, o = "questie" }
  t[12698] = { name = { es = "Diseño: sobrehombros Albar", en = "Plans: Dawnbringer Shoulders" }, drop = { 11726 }, obj = { 179697 }, o = "questie" }
  t[12702] = { name = { es = "Diseño: aro radiante", en = "Plans: Radiant Circlet" }, drop = { 1787, 1793, 1816, 1834, 2852, 4475, 4493, 4494, 6519, 7027, 7035, 7040, 7092, 7108, 7109 }, obj = { 153453, 153454, 153462, 179697, 181798 }, o = "questie" }
  t[12703] = { name = { es = "Patrón: guanteletes de tormenta", en = "Pattern: Storm Gauntlets" }, drop = { 1789, 2852, 4472, 6500, 6519, 6520, 7025, 7026, 7035, 7036, 7042, 7044, 7107, 7158, 7428 }, obj = { 153453, 153454, 153462, 179697, 181798 }, vendor = { 11278 }, o = "questie" }
  t[12704] = { name = { es = "Diseño: leotardos de torio", en = "Plans: Thorium Leggings" }, drop = { 193, 1045, 1046, 1047, 1048, 1783, 1784, 1787, 1788, 1789, 1791, 1793, 1794, 1795, 1796 }, obj = { 153453, 153454, 153462, 153463, 153464, 153468, 153469, 160845, 179697, 181798 }, o = "questie" }
  t[12706] = { name = { es = "Diseño: hombreras de placas rúnicas", en = "Plans: Runic Plate Shoulders" }, drop = { 4366 }, o = "questie" }
  t[12707] = { name = { es = "Diseño: botas de placas rúnicas", en = "Plans: Runic Plate Boots" }, drop = { 1836 }, o = "questie" }
  t[12708] = { name = { es = "Cajones de suministros del cruce", en = "Crossroads' Supply Crates" }, obj = { 175708 }, o = "questie" }
  t[12711] = { name = { es = "Diseño: yelmo de alma blanca", en = "Plans: Whitesoul Helm" }, drop = { 1784, 1804, 1808, 1821, 1827, 1883, 2648, 2852, 4493, 4494, 6196, 6519, 7032, 7043, 7132 }, obj = { 153453, 153454, 153462, 179697, 181798 }, o = "questie" }
  t[12712] = { name = { es = "Mojo de Warosh", en = "Warosh's Mojo" }, drop = { 10584 }, pct = { [10584] = 100.0 }, o = "questie" }
  t[12713] = { name = { es = "Diseño: leotardos radiantes", en = "Plans: Radiant Leggings" }, drop = { 1046, 1047, 1048, 1049, 1050, 1788, 1789, 1795, 1796, 1801, 1802, 1804, 1805, 1808, 1813 }, obj = { 153454, 153462, 179697, 181798, 181804 }, o = "questie" }
  t[12714] = { name = { es = "Diseño: yelmo de placas rúnicas", en = "Plans: Runic Plate Helm" }, drop = { 4364 }, o = "questie" }
  t[12716] = { name = { es = "Patrón: yelmo del Gran Jefe", en = "Pattern: Helm of the Great Chief" }, drop = { 10417, 11659, 11668, 11673, 12468, 15229, 15335, 15355 }, obj = { 179697 }, o = "questie" }
  t[12717] = { name = { es = "Diseño: yelmo corazón de león", en = "Plans: Lionheart Helm" }, drop = { 10317, 10319, 10371, 10400, 11339, 11352, 11668, 15325 }, obj = { 179697 }, o = "questie" }
  t[12718] = { name = { es = "Diseño: peto rúnico", en = "Plans: Runic Breastplate" }, drop = { 4368 }, o = "questie" }
  t[12719] = { name = { es = "Diseño: leotardos de placas rúnicas", en = "Plans: Runic Plate Leggings" }, drop = { 1885 }, o = "questie" }
  t[12720] = { name = { es = "Diseño: guanteletes bastión", en = "Plans: Stronghold Gauntlets" }, drop = { 1852, 8716, 10317, 10366, 10400, 10417, 11658, 11665, 11667, 11668, 12468, 13140, 13320, 15111, 15229 }, o = "questie" }
  t[12728] = { name = { es = "Patrón: malla invulnerable", en = "Pattern: Invulnerable Mail" }, drop = { 10317, 10318, 10366, 10371, 10372, 10486, 10488, 10899, 11359, 11658, 11665, 11668, 12129, 12457, 12459 }, o = "questie" }
  t[12732] = { name = { es = "Pita incendiaria", en = "Incendia Agave" }, obj = { 175928 }, o = "questie" }
  t[12734] = { name = { es = "Hilo escarlata encantado", en = "Enchanted Scarlet Thread" }, obj = { 175966 }, o = "questie" }
  t[12735] = { name = { es = "Punto de abominación deshilachado", en = "Frayed Abomination Stitching" }, drop = { 10439, 10414, 10417, 10416 }, pct = { [10439] = 48.6, [10414] = 28.6, [10417] = 27.6, [10416] = 23.6 }, o = "questie" }
  t[12736] = { name = { en = "Frostwhisper's Embalming Fluid" }, obj = { 175965 }, o = "questie" }
  t[12737] = { name = { es = "Hierba luminiscente", en = "Gloom Weed" }, obj = { 175566 }, o = "questie" }
  t[12738] = { name = { es = "Llave del excusado de Dalson", en = "Dalson Outhouse Key" }, drop = { 10816 }, pct = { [10816] = 65.9 }, o = "questie" }
  t[12739] = { name = { es = "Llave del armario de Dalson", en = "Dalson Cabinet Key" }, drop = { 10836 }, pct = { [10836] = 97.4 }, o = "questie" }
  t[12740] = { name = { es = "Quinta tablilla Mosh'aru", en = "Fifth Mosh'aru Tablet" }, obj = { 175949 }, o = "questie" }
  t[12741] = { name = { es = "Sexta tablilla Mosh'aru", en = "Sixth Mosh'aru Tablet" }, obj = { 175950 }, o = "questie" }
  t[12753] = { name = { es = "Piel de las Sombras", en = "Skin of Shadow" }, drop = { 10491, 10488, 10502, 10901, 10505, 10507 }, pct = { [10491] = 25.5, [10488] = 24.3, [10502] = 4.6, [10901] = 4.4, [10505] = 4.3, [10507] = 4.3 }, obj = { 175964 }, o = "questie" }
  t[12765] = { name = { es = "Nota secreta #1", en = "Secret Note #1" }, obj = { 176344 }, o = "questie" }
  t[12766] = { name = { es = "Nota secreta #2", en = "Secret Note #2" }, obj = { 190483 }, o = "questie" }
  t[12768] = { name = { es = "Nota secreta #3", en = "Secret Note #3" }, obj = { 190484 }, o = "questie" }
  t[12784] = { name = { es = "Segadora de arcanita", en = "Arcanite Reaper" }, o = "questie" }
  t[12790] = { name = { es = "Campeón de arcanita", en = "Arcanite Champion" }, o = "questie" }
  t[12794] = { name = { es = "Martillo de tormenta de obra maestra", en = "Masterwork Stormhammer" }, o = "questie" }
  t[12796] = { name = { es = "Martillo de los Titanes", en = "Hammer of the Titans" }, o = "questie" }
  t[12797] = { name = { es = "Guardia de Escarcha", en = "Frostguard" }, o = "questie" }
  t[12799] = { name = { es = "Ópalo grande", en = "Large Opal" }, obj = { 324, 123848, 150082, 153451, 153453, 153454, 175404, 176643, 177388, 180215, 181798, 181800, 181802, 181804 }, o = "questie" }
  t[12800] = { name = { es = "Diamante de Azeroth", en = "Azerothian Diamond" }, drop = { 6146, 15355 }, obj = { 324, 123848, 150082, 153453, 153454, 175404, 176643, 177388, 180215, 181068, 181798, 181800, 181802, 181804 }, o = "questie" }
  t[12803] = { name = { es = "Esencia viva", en = "Living Essence" }, drop = { 1812, 1813, 1851, 6517, 6518, 6519, 6527, 7100, 7101, 7104, 7138, 7139, 7149, 9601, 11458 }, o = "questie" }
  t[12804] = { name = { es = "Mojo potente", en = "Powerful Mojo" }, drop = { 8561, 8562, 8560, 14834, 14509, 14515, 11382, 14517, 11355, 11380, 9266, 9268, 14507, 14510, 11346 }, pct = { [8561] = 11.1, [8562] = 10.4, [8560] = 10.2, [14834] = 7.3, [14509] = 7.2, [14515] = 7.1, [11382] = 7.1, [14517] = 6.8, [11355] = 6.7, [11380] = 6.7, [9266] = 6.6, [9268] = 6.6, [14507] = 6.5, [14510] = 6.5, [11346] = 6.2 }, o = "questie" }
  t[12806] = { name = { es = "Peto cubierto de runas sin forjar", en = "Unforged Rune Covered Breastplate" }, obj = { 175970 }, o = "questie" }
  t[12808] = { name = { es = "Esencia de no-muerto", en = "Essence of Undeath" }, drop = { 1788, 1852, 8525, 8529, 10381, 10382, 10384, 10385, 10390, 10391, 10394, 10405, 10406, 10407, 10463 }, o = "questie" }
  t[12809] = { name = { es = "Piedra guardián", en = "Guardian Stone" }, drop = { 6560 }, o = "questie" }
  t[12810] = { name = { es = "Cuero encantado", en = "Enchanted Leather" }, vendor = { 14846 }, o = "questie" }
  t[12811] = { name = { es = "Orbe de rectitud", en = "Righteous Orb" }, drop = { 10811, 12339, 10418, 10421, 10420, 11043, 10424, 10419, 10422, 10423, 10426, 10425, 12128, 11120, 12337 }, pct = { [10811] = 14.3, [12339] = 13.2, [10418] = 8.8, [10421] = 8.0, [10420] = 7.9, [11043] = 7.9, [10424] = 7.7, [10419] = 7.3, [10422] = 7.1, [10423] = 6.8, [10426] = 6.6, [10425] = 6.5, [12128] = 5.3, [11120] = 3.7, [12337] = 2.0 }, o = "questie" }
  t[12812] = { name = { es = "Guanteletes de placas sin templar", en = "Unfired Plate Gauntlets" }, obj = { 176089 }, o = "questie" }
  t[12819] = { name = { es = "Diseño: hacha de mano de torio ornamentado", en = "Plans: Ornate Thorium Handaxe" }, vendor = { 11278 }, o = "questie" }
  t[12822] = { name = { es = "Gotita de horror tóxico", en = "Toxic Horror Droplet" }, drop = { 7132 }, pct = { [7132] = 80.0 }, o = "questie" }
  t[12823] = { name = { es = "Diseño: hacha de batalla de torio enorme", en = "Plans: Huge Thorium Battleaxe" }, vendor = { 11278 }, o = "questie" }
  t[12827] = { name = { es = "Diseño: serenidad", en = "Plans: Serenity" }, drop = { 10390, 10391, 10421, 10422, 10423, 10424 }, obj = { 176325 }, o = "questie" }
  t[12828] = { name = { es = "Diseño: martillo volcánico", en = "Plans: Volcanic Hammer" }, drop = { 10119 }, o = "questie" }
  t[12829] = { name = { es = "Cajón Nevada", en = "Winterfall Crate" }, drop = { 10916 }, pct = { [10916] = 100.0 }, o = "questie" }
  t[12830] = { name = { es = "Diseño: corrupción", en = "Plans: Corruption" }, drop = { 10398, 10399, 10400, 10406, 10407, 10408, 10409, 10412, 10413, 10463, 10464 }, obj = { 176327 }, o = "questie" }
  t[12833] = { name = { es = "Diseño: martillo de los Titanes", en = "Plans: Hammer of the Titans" }, drop = { 10438 }, o = "questie" }
  t[12834] = { name = { es = "Diseño: campeón de arcanita", en = "Plans: Arcanite Champion" }, drop = { 10899 }, o = "questie" }
  t[12837] = { name = { es = "Diseño: martillo Tormenta de obra maestra", en = "Plans: Masterwork Stormhammer" }, drop = { 10899 }, o = "questie" }
  t[12838] = { name = { es = "Diseño: segadora de arcanita", en = "Plans: Arcanite Reaper" }, drop = { 9596 }, o = "questie" }
  t[12839] = { name = { es = "Diseño: buscalmas", en = "Plans: Heartseeker" }, drop = { 10997 }, o = "questie" }
  t[12840] = { name = { es = "Piedra de la Plaga de esbirro", en = "Minion's Scourgestone" }, drop = { 10411, 10485, 10678, 8551, 10391, 10390, 1785, 1784, 8540, 8547, 1783, 8524, 8523, 1804, 8548 }, pct = { [10411] = 48.3, [10485] = 47.9, [10678] = 47.5, [8551] = 45.1, [10391] = 44.5, [10390] = 44.2, [1785] = 43.7, [1784] = 43.4, [8540] = 42.8, [8547] = 42.3, [1783] = 42.1, [8524] = 42.0, [8523] = 41.7, [1804] = 40.8, [8548] = 40.4 }, o = "questie" }
  t[12841] = { name = { es = "Piedra de la Plaga de un invasor", en = "Invader's Scourgestone" }, drop = { 12263, 10472, 10400, 10398, 11257, 8544, 10470, 10469, 10399, 10476, 10471, 8528, 8550, 10500, 11873 }, pct = { [12263] = 44.5, [10472] = 43.7, [10400] = 43.4, [10398] = 43.2, [11257] = 43.1, [8544] = 42.9, [10470] = 42.1, [10469] = 41.8, [10399] = 41.5, [10476] = 41.5, [10471] = 41.4, [8528] = 41.4, [8550] = 40.8, [10500] = 40.6, [11873] = 40.1 }, o = "questie" }
  t[12843] = { name = { es = "Piedra de la Plaga de un corruptor", en = "Corruptor's Scourgestone" }, drop = { 10432, 10433, 10507, 10505, 10502, 1853, 10508, 10506, 10809, 10504, 10438, 10437, 10439, 14516, 11261 }, pct = { [10432] = 94.1, [10433] = 93.8, [10507] = 92.2, [10505] = 92.0, [10502] = 90.0, [1853] = 89.1, [10508] = 88.9, [10506] = 88.9, [10809] = 88.3, [10504] = 88.0, [10438] = 86.4, [10437] = 86.1, [10439] = 86.0, [14516] = 86.0, [11261] = 85.7 }, o = "questie" }
  t[12845] = { name = { es = "Medallón de Fe", en = "Medallion of Faith" }, obj = { 176112 }, o = "questie" }
  t[12847] = { name = { es = "Pica manchada de alma", en = "Soul Stained Pike" }, drop = { 10899 }, o = "questie" }
  t[12871] = { drop = { 10339 }, pct = { [10339] = 4.5 }, o = "questie" }
  t[12884] = { name = { es = "Pezuña de Arnak", en = "Arnak's Hoof" }, drop = { 10896 }, pct = { [10896] = 100.0 }, o = "questie" }
  t[12894] = { name = { es = "Alianza de Joseph", en = "Joseph's Wedding Ring" }, obj = { 176145 }, o = "questie" }
  t[12896] = { name = { es = "Primer fragmento de reliquia", en = "First Relic Fragment" }, obj = { 175888 }, o = "questie" }
  t[12897] = { name = { es = "Segundo fragmento de reliquia", en = "Second Relic Fragment" }, obj = { 175891 }, o = "questie" }
  t[12898] = { name = { es = "Tercer fragmento de reliquia", en = "Third Relic Fragment" }, obj = { 175892 }, o = "questie" }
  t[12899] = { name = { es = "Cuarto fragmento de la reliquia", en = "Fourth Relic Fragment" }, obj = { 175893 }, o = "questie" }
  t[12900] = { name = { es = "Anales de Villa Darrow", en = "Annals of Darrowshire" }, obj = { 176150 }, o = "questie" }
  t[12907] = { name = { es = "Agua de poza de la Luna corrupta", en = "Corrupt Moonwell Water" }, obj = { 176184 }, o = "questie" }
  t[12925] = { name = { es = "Piel de serpiente de Arikara", en = "Arikara Serpent Skin" }, drop = { 10882 }, pct = { [10882] = 100.0 }, o = "questie" }
  t[12938] = { name = { es = "Sangre de héroes", en = "Blood of Heroes" }, obj = { 176213 }, o = "questie" }
  t[12946] = { name = { es = "Hipercondensador Gizmo", en = "Hypercapacitor Gizmo" }, drop = { 10992 }, pct = { [10992] = 100.0 }, o = "questie" }
  t[12954] = { name = { es = "Tratado de Davil", en = "Davil's Libram" }, obj = { 176206 }, o = "questie" }
  t[12955] = { name = { es = "Escudo de Rutagrana", en = "Redpath's Shield" }, obj = { 176207 }, o = "questie" }
  t[12956] = { name = { es = "Cráneo de Horgus", en = "Skull of Horgus" }, obj = { 176208 }, o = "questie" }
  t[12957] = { name = { es = "Espada destrozada de Marduk", en = "Shattered Sword of Marduk" }, obj = { 176209 }, o = "questie" }
  t[12958] = { name = { es = "Receta: transmutar arcanita", en = "Recipe: Transmute Arcanite" }, vendor = { 5594 }, o = "questie" }
  t[13172] = { name = { es = "Tabaco de calidad de Grimm", en = "Grimm's Premium Tobacco" }, drop = { 11058 }, pct = { [11058] = 100.0 }, o = "questie" }
  t[13174] = { name = { es = "Muestra de carne con peste", en = "Plagued Flesh Sample" }, drop = { 10381, 10382, 10405, 10406, 10407, 10412, 10413, 10414, 10416, 10417, 10435, 10436, 10437, 10439, 10440 }, pct = { [10381] = 80.0, [10382] = 80.0, [10405] = 80.0, [10406] = 80.0, [10407] = 80.0, [10412] = 80.0, [10413] = 80.0, [10414] = 80.0, [10416] = 80.0, [10417] = 80.0, [10435] = 80.0, [10436] = 80.0, [10437] = 80.0, [10439] = 80.0, [10440] = 80.0 }, o = "questie" }
  t[13176] = { name = { es = "Datos de la Plaga", en = "Scourge Data" }, obj = { 176249 }, o = "questie" }
  t[13180] = { name = { es = "Agua bendita de Stratholme", en = "Stratholme Holy Water" }, obj = { 176224, 181085 }, o = "questie" }
  t[13194] = { name = { es = "Llave del caldero del campo de piedras máculas", en = "Felstone Field Cauldron Key" }, drop = { 11075 }, pct = { [11075] = 100.0 }, o = "questie" }
  t[13195] = { name = { es = "Llave del caldero de las lágrimas de Dalson", en = "Dalson's Tears Cauldron Key" }, drop = { 11077 }, pct = { [11077] = 100.0 }, o = "questie" }
  t[13196] = { name = { es = "Llave de la caldera de la Gangrena de Gahrron", en = "Gahrron's Withering Cauldron Key" }, drop = { 11078 }, pct = { [11078] = 100.0 }, o = "questie" }
  t[13197] = { name = { es = "Llave de caldero rondado del Tormento", en = "Writhing Haunt Cauldron Key" }, drop = { 11076 }, pct = { [11076] = 100.0 }, o = "questie" }
  t[13207] = { name = { es = "Cabeza de Lord Fel'dan de las Sombras", en = "Shadow Lord Fel'dan's Head" }, drop = { 9517 }, pct = { [9517] = 100.0 }, o = "questie" }
  t[13251] = { name = { es = "Cabeza de Barón Osahendido", en = "Head of Baron Rivendare" }, drop = { 10440 }, pct = { [10440] = 100.0 }, o = "questie" }
  t[13287] = { name = { es = "Patrón: arnés de pellejo de raptor", en = "Pattern: Raptor Hide Harness" }, vendor = { 2819 }, o = "questie" }
  t[13288] = { name = { es = "Patrón: cinturón de pellejo de raptor", en = "Pattern: Raptor Hide Belt" }, vendor = { 2816 }, o = "questie" }
  t[13308] = { name = { es = "Esquema: deflector de hielo", en = "Schematic: Ice Deflector" }, vendor = { 2684, 12246 }, o = "questie" }
  t[13309] = { name = { es = "Esquema: trabuco fabricado con amor", en = "Schematic: Lovingly Crafted Boomstick" }, vendor = { 2682, 6730 }, o = "questie" }
  t[13310] = { name = { es = "Esquema: mira de precisión", en = "Schematic: Accurate Scope" }, vendor = { 2685 }, o = "questie" }
  t[13311] = { name = { es = "Esquema: dragonizo mecánico", en = "Schematic: Mechanical Dragonling" }, vendor = { 2687 }, o = "questie" }
  t[13313] = { name = { es = "Escrituras sacras del Altonato", en = "Sacred Highborne Writings" }, obj = { 176356 }, o = "questie" }
  t[13320] = { name = { es = "Acelerador arcano", en = "Arcane Quickener" }, vendor = { 11056, 11057 }, o = "questie" }
  t[13350] = { name = { es = "Insignia de la Guarda Negra", en = "Insignia of the Black Guard" }, drop = { 11121 }, pct = { [11121] = 100.0 }, o = "questie" }
  t[13351] = { name = { es = "Delantal de herrero de martillos carmesí", en = "Crimson Hammersmith's Apron" }, drop = { 11120 }, pct = { [11120] = 100.0 }, o = "questie" }
  t[13352] = { name = { es = "Piedra serpiente de Vosh'gajin", en = "Vosh'gajin's Snakestone" }, drop = { 9236 }, pct = { [9236] = 100.0 }, o = "questie" }
  t[13354] = { name = { es = "Resonador ectoplásmico", en = "Ectoplasmic Resonator" }, drop = { 1804, 4472, 1802, 11873, 10411, 11078, 1800, 1801, 1852, 4476 }, pct = { [1804] = 27.9, [4472] = 26.5, [1802] = 24.9, [11873] = 10.8, [10411] = 8.9, [11078] = 1.9 }, o = "questie" }
  t[13356] = { name = { es = "Intensificador somático", en = "Somatic Intensifier" }, drop = { 1850, 10580, 1793, 1796, 1852, 1794, 1795, 1805, 4474, 4475, 1791, 10801, 1847, 10836, 11075 }, pct = { [1850] = 27.6, [10580] = 14.5, [1793] = 10.8, [1796] = 9.9, [1852] = 7.3, [1794] = 6.4, [1795] = 6.3, [1805] = 6.2, [4474] = 5.5, [4475] = 5.5, [1791] = 4.1, [10801] = 3.8, [1847] = 2.7, [10836] = 1.6, [11075] = 1.2 }, o = "questie" }
  t[13357] = { name = { es = "Agitador óseo", en = "Osseous Agitator" }, drop = { 1852, 1784, 1788, 1785, 1783, 1789, 1787, 10816, 11076, 11077 }, pct = { [1852] = 8.6, [1784] = 7.6, [1788] = 7.1, [1785] = 5.7, [1783] = 5.6, [1789] = 5.5, [1787] = 5.4, [10816] = 3.4, [11076] = 2.9, [11077] = 2.0 }, o = "questie" }
  t[13422] = { name = { es = "Anguila Escama Tormentosa", en = "Stonescale Eel" }, o = "questie" }
  t[13423] = { name = { es = "Aceite de Escama Tormentosa", en = "Stonescale Oil" }, o = "questie" }
  t[13444] = { name = { es = "Poción de maná sublime", en = "Major Mana Potion" }, drop = { 7734, 9736, 7068, 13428, 15744, 15743, 9520, 15758, 15757, 1047, 7043, 1048, 12478, 1050, 7436 }, pct = { [7734] = 50.0, [9736] = 28.6, [7068] = 25.6, [13428] = 22.2, [15744] = 18.9, [15743] = 18.9, [9520] = 12.5, [15758] = 7.5, [15757] = 5.4, [1047] = 4.1, [7043] = 3.8, [1048] = 3.6, [12478] = 3.5, [1050] = 3.2, [7436] = 3.0 }, obj = { 181804, 184930, 184933, 184935 }, o = "questie" }
  t[13446] = { name = { es = "Poción de curación sublime", en = "Major Healing Potion" }, drop = { 7070, 6652, 1844, 9736, 7665, 9601, 15744, 15743, 1045, 15758, 15818, 9777, 9776, 1048, 1050 }, pct = { [7070] = 100.0, [6652] = 50.0, [1844] = 33.3, [9736] = 28.0, [7665] = 20.0, [9601] = 20.0, [15744] = 18.9, [15743] = 17.6, [1045] = 9.2, [15758] = 8.6, [15818] = 7.9, [9777] = 7.5, [9776] = 7.4, [1048] = 7.1, [1050] = 7.1 }, obj = { 179494, 179496, 179497, 181804, 184930, 184933, 184935 }, o = "questie" }
  t[13448] = { name = { es = "Las escrituras de Castel Darrow", en = "The Deed to Caer Darrow" }, obj = { 176485 }, o = "questie" }
  t[13450] = { name = { es = "Las escrituras de Costasur", en = "The Deed to Southshore" }, obj = { 176486 }, o = "questie" }
  t[13451] = { name = { es = "Las escrituras de Molino Tarren", en = "The Deed to Tarren Mill" }, obj = { 176487 }, o = "questie" }
  t[13458] = { name = { es = "Poción de protección de Naturaleza superior", en = "Greater Nature Protection Potion" }, o = "questie" }
  t[13463] = { name = { es = "Hojasueño", en = "Dreamfoil" }, drop = { 1804, 1806, 1809, 1812, 1813, 1815, 1817, 1821, 1822, 1824, 1827, 1833, 1834, 1851, 1883 }, obj = { 153451, 153453, 153454, 153463, 153464, 153468, 153469, 181798, 181800, 181802, 181804 }, vendor = { 14846 }, o = "questie" }
  t[13464] = { name = { es = "Sansam dorado", en = "Golden Sansam" }, drop = { 1812, 1813, 2639, 2649, 2653, 2655, 2656, 2659, 2680, 2686, 2924, 2925, 2926, 2927, 2928 }, obj = { 153451, 153453, 153454, 153463, 153464, 153468, 153469, 181798, 181800, 181802, 181804 }, vendor = { 14846 }, o = "questie" }
  t[13465] = { name = { es = "Salviargenta de montaña", en = "Mountain Silversage" }, drop = { 659, 1802, 1806, 1813, 1817, 1824, 1826, 1827, 1833, 1834, 6129, 6131, 6146, 6147, 6148 }, obj = { 153453, 153454, 153463, 153464, 153468, 153469, 181798, 181800, 181802, 181804 }, o = "questie" }
  t[13466] = { name = { es = "Flor de peste", en = "Plaguebloom" }, drop = { 1784, 1785, 1791, 1793, 1796, 1802, 1804, 1806, 1812, 1813, 1821, 1822, 1824, 1833, 1884 }, obj = { 176587, 176641 }, o = "questie" }
  t[13467] = { name = { es = "Setelo", en = "Icecap" }, drop = { 1813, 1851, 7104, 7428, 7429, 7430, 7431, 7432, 7433, 7434, 7435, 7436, 7437, 7438, 7439 }, obj = { 176588 }, o = "questie" }
  t[13468] = { name = { es = "Loto negro", en = "Black Lotus" }, drop = { 11447 }, obj = { 176589 }, o = "questie" }
  t[13469] = { name = { es = "Cabeza de Weldon Barov", en = "Head of Weldon Barov" }, drop = { 11023 }, pct = { [11023] = 100.0 }, o = "questie" }
  t[13470] = { name = { es = "Cabeza de Alexi Barov", en = "Head of Alexi Barov" }, drop = { 11022 }, pct = { [11022] = 100.0 }, o = "questie" }
  t[13471] = { name = { es = "Las escrituras de Rémol", en = "The Deed to Brill" }, obj = { 176484 }, o = "questie" }
  t[13476] = { name = { es = "Receta: poción de ira poderosa", en = "Recipe: Mighty Rage Potion" }, drop = { 7027 }, o = "questie" }
  t[13477] = { name = { es = "Receta: poción de maná excelente", en = "Recipe: Superior Mana Potion" }, vendor = { 4226, 4610 }, o = "questie" }
  t[13478] = { name = { es = "Receta: elixir de defensa excelente", en = "Recipe: Elixir of Superior Defense" }, vendor = { 3348, 5178 }, o = "questie" }
  t[13479] = { name = { es = "Receta: elixir de los sabios", en = "Recipe: Elixir of the Sages" }, drop = { 9449, 9450, 9451, 9452 }, o = "questie" }
  t[13482] = { name = { es = "Receta: transmutar aire a fuego", en = "Recipe: Transmute Air to Fire" }, vendor = { 10856, 10857, 11536 }, o = "questie" }
  t[13483] = { name = { es = "Receta: transmutar fuego a tierra", en = "Recipe: Transmute Fire to Earth" }, vendor = { 9499 }, o = "questie" }
  t[13484] = { name = { es = "Receta: transmutar tierra a agua", en = "Recipe: Transmute Earth to Water" }, vendor = { 11557 }, o = "questie" }
  t[13485] = { name = { es = "Receta: transmutar agua a aire", en = "Recipe: Transmute Water to Air" }, vendor = { 11278 }, o = "questie" }
  t[13486] = { name = { es = "Receta: transmutar inerte a agua", en = "Recipe: Transmute Undeath to Water" }, drop = { 193, 1783, 1784, 1791, 1793, 1795, 2681, 2757, 2852, 4472, 5277, 5280, 5363, 6130, 6137 }, obj = { 153451, 153453, 153454, 153462, 179697, 181798 }, o = "questie" }
  t[13487] = { name = { es = "Receta: transmutar agua a inerte", en = "Recipe: Transmute Water to Undeath" }, drop = { 1783, 1788, 1791, 1821, 1832, 2852, 4474, 5461, 5855, 6010, 6126, 6196, 6198, 6201, 6380 }, obj = { 153451, 153453, 153454, 153462, 179697, 181798 }, o = "questie" }
  t[13488] = { name = { es = "Receta: transmutar vida a tierra", en = "Recipe: Transmute Life to Earth" }, drop = { 1783, 1791, 1793, 1801, 1805, 1808, 1812, 1815, 1817, 1834, 2505, 2852, 4465, 4475, 5277 }, obj = { 153451, 153453, 153454, 179697, 181798 }, o = "questie" }
  t[13489] = { name = { es = "Receta: transmutar tierra a vida", en = "Recipe: Transmute Earth to Life" }, drop = { 1783, 1784, 1785, 1791, 1795, 1821, 1884, 2852, 4468, 4475, 5271, 5432, 5988, 6006, 6199 }, obj = { 153451, 153453, 153454, 179697, 181798 }, o = "questie" }
  t[13490] = { name = { es = "Receta: poción de escudo de piedra superior", en = "Recipe: Greater Stoneshield Potion" }, drop = { 193, 1046, 1047, 1559, 1783, 1784, 1787, 1788, 1789, 1791, 1793, 1794, 1795, 1796, 1801 }, obj = { 153453, 153454, 153462, 160845, 179697, 181798, 181804 }, o = "questie" }
  t[13491] = { name = { es = "Receta: elixir de la mangosta", en = "Recipe: Elixir of the Mongoose" }, drop = { 6201, 7106 }, o = "questie" }
  t[13492] = { name = { es = "Receta: poción de purificación", en = "Recipe: Purification Potion" }, drop = { 1046, 1048, 1783, 1784, 1785, 1787, 1788, 1789, 1791, 1794, 1795, 1796, 1801, 1802, 1804 }, obj = { 153453, 153454, 153462, 179697, 181798 }, o = "questie" }
  t[13493] = { name = { es = "Receta: elixir arcano superior", en = "Recipe: Greater Arcane Elixir" }, drop = { 1788, 1795, 1796, 1826, 1831, 1883, 2852, 4472, 4474, 4475, 5978, 5991, 7033, 7156, 7157 }, obj = { 153453, 153454, 153462, 160845, 179697, 181798 }, o = "questie" }
  t[13494] = { name = { es = "Receta: poción de protección de Fuego superior", en = "Recipe: Greater Fire Protection Potion" }, drop = { 9262, 9264 }, o = "questie" }
  t[13495] = { name = { es = "Receta: poción de protección de Escarcha superior", en = "Recipe: Greater Frost Protection Potion" }, drop = { 7428 }, o = "questie" }
  t[13496] = { name = { es = "Receta: poción de protección de Naturaleza superior", en = "Recipe: Greater Nature Protection Potion" }, drop = { 1812, 1813 }, o = "questie" }
  t[13497] = { name = { es = "Receta: poción de protección Arcana superior", en = "Recipe: Greater Arcane Protection Potion" }, drop = { 7437 }, o = "questie" }
  t[13499] = { name = { es = "Receta: poción de protección de las Sombras superior", en = "Recipe: Greater Shadow Protection Potion" }, drop = { 8546, 8550 }, o = "questie" }
  t[13501] = { name = { es = "Receta: poción de maná sublime", en = "Recipe: Major Mana Potion" }, drop = { 1853 }, vendor = { 11278 }, o = "questie" }
  t[13510] = { name = { es = "Frasco de los Titanes", en = "Flask of the Titans" }, o = "questie" }
  t[13511] = { name = { es = "Frasco de sabiduría destilada", en = "Flask of Distilled Wisdom" }, o = "questie" }
  t[13512] = { name = { es = "Frasco de poder supremo", en = "Flask of Supreme Power" }, o = "questie" }
  t[13513] = { name = { es = "Frasco de resistencia cromática", en = "Flask of Chromatic Resistance" }, o = "questie" }
  t[13518] = { name = { es = "Receta: frasco de petrificación", en = "Recipe: Flask of Petrification" }, drop = { 1795, 1802, 1804, 1883, 1884, 2852, 4494, 5993, 6201, 7108, 7369, 7428, 7430, 7436, 7438 }, obj = { 153453, 153454, 153462, 153463, 153464, 153468, 153469, 179697, 181798 }, o = "questie" }
  t[13519] = { name = { es = "Receta: frasco de los Titanes", en = "Recipe: Flask of the Titans" }, drop = { 10363 }, o = "questie" }
  t[13520] = { name = { es = "Receta: frasco de sabiduría destilada", en = "Recipe: Flask of Distilled Wisdom" }, drop = { 10813 }, o = "questie" }
  t[13521] = { name = { es = "Receta: frasco de poder supremo", en = "Recipe: Flask of Supreme Power" }, drop = { 10508 }, o = "questie" }
  t[13522] = { name = { es = "Receta: frasco de resistencia cromática", en = "Recipe: Flask of Chromatic Resistance" }, drop = { 10339 }, o = "questie" }
  t[13542] = { name = { es = "Caja de demonio", en = "Demon Box" }, drop = { 11876 }, pct = { [11876] = 100.0 }, o = "questie" }
  t[13545] = { name = { es = "Marisco", en = "Shellfish" }, drop = { 11562, 11563 }, obj = { 176582 }, o = "questie" }
  t[13546] = { name = { es = "Panzasangre", en = "Bloodbelly Fish" }, drop = { 11317 }, o = "questie" }
  t[13585] = { name = { es = "Recuerdo de Evocación", en = "Keepsake of Remembrance" }, obj = { 176630 }, o = "questie" }
  t[13626] = { name = { es = "Cabeza humana de Ras Levescarcha", en = "Human Head of Ras Frostwhisper" }, drop = { 10508 }, pct = { [10508] = 100.0 }, o = "questie" }
  t[13702] = { name = { es = "Apocalíseas", en = "Doom Weed" }, obj = { 176753 }, o = "questie" }
  t[13703] = { name = { es = "Hueso de kodo", en = "Kodo Bone" }, obj = { 176751, 176752 }, o = "questie" }
  t[13724] = { name = { es = "Galleta de maná enriquecido", en = "Enriched Manna Biscuit" }, vendor = { 10856, 10857, 11536 }, o = "questie" }
  t[13725] = { name = { es = "Bolsa de Horrores de Krastinov", en = "Krastinov's Bag of Horrors" }, drop = { 10503 }, pct = { [10503] = 100.0 }, o = "questie" }
  t[13754] = { name = { es = "Vigorpez lustroso crudo", en = "Raw Glossy Mightfish" }, o = "questie" }
  t[13755] = { name = { es = "Calamar de invierno crudo", en = "Raw Winter Squid" }, o = "questie" }
  t[13756] = { name = { es = "Lubina cruda", en = "Raw Summer Bass" }, o = "questie" }
  t[13758] = { name = { es = "Branquirrojo crudo", en = "Raw Redgill" }, o = "questie" }
  t[13759] = { name = { es = "Pargo nocturno crudo", en = "Raw Nightfin Snapper" }, o = "questie" }
  t[13760] = { name = { es = "Salmón escama de sol crudo", en = "Raw Sunscale Salmon" }, o = "questie" }
  t[13815] = { name = { es = "Algunas runas", en = "Some Rune" }, drop = { 6195, 6196, 7885, 7886 }, pct = { [6195] = 8.0, [6196] = 8.0, [7885] = 8.0, [7886] = 8.0 }, o = "questie" }
  t[13850] = { name = { es = "Munición de Estruendo", en = "Rumbleshot's Ammo" }, obj = { 176785 }, o = "questie" }
  t[13853] = { name = { es = "Trozo de carne de gusano carroñero", en = "Slab of Carrion Worm Meat" }, drop = { 8603, 8605, 222412 }, pct = { [8603] = 80.0, [8605] = 80.0 }, o = "questie" }
  t[13872] = { name = { es = "Fardo de madera", en = "Bundle of Wood" }, obj = { 176793 }, o = "questie" }
  t[13888] = { name = { es = "Langosta pinza oscura", en = "Darkclaw Lobster" }, o = "questie" }
  t[13889] = { name = { es = "Salmón escama blanca crudo", en = "Raw Whitescale Salmon" }, o = "questie" }
  t[13890] = { name = { es = "Pez coraza de placas crudo", en = "Raw Plated Armorfish" }, o = "questie" }
  t[13893] = { name = { es = "Vigorpez crudo grande", en = "Large Raw Mightfish" }, o = "questie" }
  t[13926] = { name = { es = "Perla de oro", en = "Golden Pearl" }, o = "questie" }
  t[13939] = { name = { es = "Receta: serviola moteada", en = "Recipe: Spotted Yellowtail" }, vendor = { 8137 }, o = "questie" }
  t[13940] = { name = { es = "Receta: vigorpez lustroso cocido", en = "Recipe: Cooked Glossy Mightfish" }, vendor = { 2664 }, o = "questie" }
  t[13941] = { name = { es = "Receta: filete de branquirrojo", en = "Recipe: Filet of Redgill" }, vendor = { 2664 }, o = "questie" }
  t[13942] = { name = { es = "Receta: calamar a la parrilla", en = "Recipe: Grilled Squid" }, vendor = { 8137 }, o = "questie" }
  t[13943] = { name = { es = "Receta: lubina ahumada caliente", en = "Recipe: Hot Smoked Bass" }, vendor = { 2664 }, o = "questie" }
  t[13945] = { name = { es = "Receta: sopa de aleta nocturna", en = "Recipe: Nightfin Soup" }, vendor = { 8137 }, o = "questie" }
  t[13946] = { name = { es = "Receta: salmón escama de sol pochado", en = "Recipe: Poached Sunscale Salmon" }, vendor = { 8137 }, o = "questie" }
  t[13947] = { name = { es = "Receta: estofado de langosta", en = "Recipe: Lobster Stew" }, vendor = { 7947, 8145 }, o = "questie" }
  t[13948] = { name = { es = "Receta: filete de vigorpez", en = "Recipe: Mightfish Steak" }, vendor = { 7947, 8145 }, o = "questie" }
  t[13949] = { name = { es = "Receta: salmón al horno", en = "Recipe: Baked Salmon" }, vendor = { 7947, 8145 }, o = "questie" }
  t[14044] = { name = { es = "Capa de paño cenizo", en = "Cindercloth Cloak" }, o = "questie" }
  t[14047] = { name = { es = "Paño rúnico", en = "Runecloth" }, obj = { 181800, 181802, 181804 }, o = "questie" }
  t[14048] = { name = { es = "Madeja de paño rúnico", en = "Bolt of Runecloth" }, obj = { 181804 }, o = "questie" }
  t[14227] = { name = { es = "Seda de araña Tejehierro", en = "Ironweb Spider Silk" }, drop = { 10596, 10376, 15979, 16453, 15978, 15974, 15975, 15976, 14880, 10374, 14472, 1824, 8277, 11738, 11739 }, pct = { [10596] = 39.3, [10376] = 36.8, [15979] = 19.4, [16453] = 17.9, [15978] = 17.9, [15974] = 17.2, [15975] = 17.0, [15976] = 16.8, [14880] = 13.2, [10374] = 13.1, [14472] = 13.0, [1824] = 12.9, [8277] = 12.6, [11738] = 12.0, [11739] = 11.9 }, o = "questie" }
  t[14256] = { name = { es = "Tela de inferi", en = "Felcloth" }, drop = { 14502, 11455, 11457, 11456, 7735, 11454, 9454, 6011, 11453, 11452, 9860, 6200, 6202, 9518, 9877 }, pct = { [14502] = 40.2, [11455] = 12.3, [11457] = 12.3, [11456] = 12.1, [7735] = 10.9, [11454] = 10.8, [9454] = 10.5, [6011] = 10.3, [11453] = 10.0, [11452] = 9.8, [9860] = 9.7, [6200] = 9.6, [6202] = 9.6, [9518] = 9.4, [9877] = 9.1 }, vendor = { 16015 }, o = "questie" }
  t[14339] = { name = { es = "Tubo de agua de poza de la luna", en = "Moonwell Water Tube" }, obj = { 174795 }, o = "questie" }
  t[14341] = { name = { es = "Hilo rúnico", en = "Rune Thread" }, vendor = { 989, 1148, 1286, 1347, 1454, 1474, 1672, 2225, 2394, 2668, 2669, 2670, 2672, 2697, 2698 }, o = "questie" }
  t[14342] = { name = { es = "Tela lunar", en = "Mooncloth" }, o = "questie" }
  t[14343] = { name = { es = "Fragmento luminoso pequeño", en = "Small Brilliant Shard" }, o = "questie" }
  t[14344] = { name = { es = "Fragmento luminoso grande", en = "Large Brilliant Shard" }, o = "questie" }
  t[14395] = { name = { es = "Hechizos de las Sombras", en = "Spells of Shadow" }, drop = { 11322, 11324 }, pct = { [11322] = 5.0, [11324] = 5.0 }, o = "questie" }
  t[14396] = { name = { es = "Encantamientos desde el infierno", en = "Incantations from the Nether" }, drop = { 11322, 11324 }, pct = { [11322] = 5.0, [11324] = 5.0 }, o = "questie" }
  t[14466] = { name = { es = "Patrón: túnica Tejescarcha", en = "Pattern: Frostweave Tunic" }, drop = { 193, 1047, 1492, 1783, 1784, 1785, 1787, 1788, 1789, 1791, 1793, 1794, 1795, 1796, 1800 }, obj = { 153451, 153453, 153454, 153462, 153463, 153464, 153468, 153469, 160845, 179697, 181798 }, o = "questie" }
  t[14467] = { name = { es = "Patrón: toga Tejescarcha", en = "Pattern: Frostweave Robe" }, drop = { 193, 1559, 1783, 1784, 1785, 1787, 1788, 1789, 1791, 1793, 1794, 1795, 1796, 1800, 1802 }, obj = { 153451, 153453, 153454, 153462, 160845, 179697, 181798 }, o = "questie" }
  t[14468] = { name = { es = "Patrón: bolsa de paño rúnico", en = "Pattern: Runecloth Bag" }, vendor = { 11189 }, o = "questie" }
  t[14469] = { name = { es = "Patrón: toga de paño rúnico", en = "Pattern: Runecloth Robe" }, vendor = { 7940 }, o = "questie" }
  t[14470] = { name = { es = "Patrón: túnica de paño rúnico", en = "Pattern: Runecloth Tunic" }, drop = { 193, 1783, 1784, 1785, 1787, 1789, 1791, 1793, 1794, 1795, 1796, 1800, 1801, 1802, 1804 }, obj = { 153451, 153453, 153454, 153462, 179697, 181798 }, o = "questie" }
  t[14471] = { name = { es = "Patrón: jubón de paño ceniza", en = "Pattern: Cindercloth Vest" }, drop = { 5861 }, o = "questie" }
  t[14472] = { name = { es = "Patrón: capa de paño rúnico", en = "Pattern: Runecloth Cloak" }, vendor = { 7940 }, o = "questie" }
  t[14473] = { name = { es = "Patrón: cinturón Telafantasma", en = "Pattern: Ghostweave Belt" }, drop = { 7864 }, o = "questie" }
  t[14474] = { name = { es = "Patrón: guantes Tejescarcha", en = "Pattern: Frostweave Gloves" }, drop = { 193, 1046, 1783, 1784, 1785, 1787, 1788, 1789, 1791, 1793, 1794, 1795, 1796, 1800, 1801 }, obj = { 153451, 153453, 153454, 153462, 179697, 181798 }, o = "questie" }
  t[14476] = { name = { es = "Patrón: guantes de paño ceniza", en = "Pattern: Cindercloth Gloves" }, drop = { 5861 }, o = "questie" }
  t[14477] = { name = { es = "Patrón: guantes Telafantasma", en = "Pattern: Ghostweave Gloves" }, drop = { 7864, 8538 }, o = "questie" }
  t[14478] = { name = { es = "Patrón: toga de paño brillante", en = "Pattern: Brightcloth Robe" }, drop = { 193, 1783, 1784, 1785, 1787, 1788, 1789, 1791, 1793, 1794, 1795, 1800, 1801, 1802, 1804 }, obj = { 153451, 153453, 153454, 153462, 179697, 181798 }, o = "questie" }
  t[14479] = { name = { es = "Patrón: guantes de paño brillante", en = "Pattern: Brightcloth Gloves" }, drop = { 193, 950, 1046, 1047, 1559, 1783, 1784, 1785, 1787, 1788, 1789, 1791, 1793, 1794, 1795 }, obj = { 153451, 153453, 153454, 153462, 179697, 181798 }, o = "questie" }
  t[14480] = { name = { es = "Patrón: jubón Telafantasma", en = "Pattern: Ghostweave Vest" }, drop = { 8538 }, o = "questie" }
  t[14481] = { name = { es = "Patrón: guantes de paño rúnico", en = "Pattern: Runecloth Gloves" }, vendor = { 11189 }, o = "questie" }
  t[14482] = { name = { es = "Patrón: capa de paño ceniza", en = "Pattern: Cindercloth Cloak" }, drop = { 7037 }, o = "questie" }
  t[14483] = { name = { es = "Patrón: pantalones de tela de inferi", en = "Pattern: Felcloth Pants" }, vendor = { 12022 }, o = "questie" }
  t[14484] = { name = { es = "Patrón: capa de paño brillante", en = "Pattern: Brightcloth Cloak" }, drop = { 193, 1783, 1784, 1785, 1787, 1789, 1791, 1793, 1794, 1795, 1796, 1801, 1802, 1804, 1805 }, obj = { 153451, 153453, 153454, 153462, 153463, 153464, 153468, 153469, 179697, 181798 }, o = "questie" }
  t[14485] = { name = { es = "Patrón: leotardos de tejido zahorí", en = "Pattern: Wizardweave Leggings" }, drop = { 8551 }, o = "questie" }
  t[14486] = { name = { es = "Patrón: capa de Fuego", en = "Pattern: Cloak of Fire" }, drop = { 9026 }, o = "questie" }
  t[14488] = { name = { es = "Patrón: botas de paño rúnico", en = "Pattern: Runecloth Boots" }, vendor = { 7940 }, o = "questie" }
  t[14489] = { name = { es = "Patrón: pantalones Tejescarcha", en = "Pattern: Frostweave Pants" }, drop = { 1046, 1048, 1783, 1784, 1785, 1787, 1788, 1789, 1791, 1794, 1795, 1801, 1802, 1804, 1805 }, obj = { 153453, 153454, 153462, 153463, 153464, 153468, 153469, 160845, 179697, 181798 }, o = "questie" }
  t[14490] = { name = { es = "Patrón: pantalones de paño ceniza", en = "Pattern: Cindercloth Pants" }, drop = { 7037 }, o = "questie" }
  t[14491] = { name = { es = "Patrón: pantalones de paño rúnico", en = "Pattern: Runecloth Pants" }, drop = { 193, 1045, 1046, 1047, 1048, 1783, 1784, 1787, 1788, 1789, 1791, 1794, 1795, 1796, 1800 }, obj = { 153453, 153454, 153462, 179697, 181798 }, o = "questie" }
  t[14492] = { name = { es = "Patrón: botas de tela de inferi", en = "Pattern: Felcloth Boots" }, drop = { 193, 1045, 1783, 1784, 1785, 1787, 1789, 1791, 1793, 1794, 1795, 1796, 1802, 1804, 1812 }, obj = { 153453, 153454, 153462, 179697, 181798 }, o = "questie" }
  t[14493] = { name = { es = "Patrón: toga de Noche invernal", en = "Pattern: Robe of Winter Night" }, drop = { 7437 }, o = "questie" }
  t[14494] = { name = { es = "Patrón: pantalones de paño brillante", en = "Pattern: Brightcloth Pants" }, drop = { 193, 603, 1046, 1050, 1783, 1784, 1785, 1788, 1789, 1791, 1793, 1795, 1796, 1802, 1804 }, obj = { 153453, 153454, 153462, 153463, 153464, 153468, 153469, 179697, 181798 }, o = "questie" }
  t[14495] = { name = { es = "Patrón: pantalones Telafantasma", en = "Pattern: Ghostweave Pants" }, drop = { 10384 }, o = "questie" }
  t[14496] = { name = { es = "Patrón: caperuza de tela de inferi", en = "Pattern: Felcloth Hood" }, drop = { 193, 1045, 1046, 1047, 1050, 1783, 1784, 1788, 1789, 1791, 1793, 1795, 1796, 1801, 1802 }, obj = { 153453, 153454, 153462, 179697, 181798 }, o = "questie" }
  t[14497] = { name = { es = "Patrón: leotardos de tela lunar", en = "Pattern: Mooncloth Leggings" }, drop = { 1784, 1791, 1796, 1804, 1832, 1833, 1834, 2852, 6144, 6513, 7027, 7028, 7041, 7099, 7110 }, obj = { 153453, 153454, 153462, 179697, 181798 }, o = "questie" }
  t[14498] = { name = { es = "Patrón: cinta de paño rúnico", en = "Pattern: Runecloth Headband" }, drop = { 193, 1045, 1046, 1047, 1049, 1783, 1784, 1787, 1788, 1789, 1791, 1795, 1796, 1802, 1804 }, obj = { 153453, 153454, 153462, 153463, 153464, 153468, 153469, 160845, 179697, 181798 }, o = "questie" }
  t[14499] = { name = { es = "Patrón: bolsa de tela lunar", en = "Pattern: Mooncloth Bag" }, drop = { 193, 1046, 1048, 1050, 1783, 1784, 1785, 1788, 1789, 1791, 1794, 1795, 1796, 1800, 1802 }, obj = { 153453, 153454, 153462, 153463, 153464, 153468, 153469, 160845, 179697, 181798, 181800, 181802, 181804 }, o = "questie" }
  t[14500] = { name = { es = "Patrón: toga de tejido zahorí", en = "Pattern: Wizardweave Robe" }, drop = { 8526 }, o = "questie" }
  t[14501] = { name = { es = "Patrón: jubón de tela lunar", en = "Pattern: Mooncloth Vest" }, drop = { 1795, 1802, 1883, 2852, 4472, 4494, 6195, 6199, 6201, 7028, 7040, 7132, 7371, 7433, 7438 }, obj = { 153453, 153454, 153462, 179697, 181798 }, o = "questie" }
  t[14504] = { name = { es = "Patrón: hombreras de paño rúnico", en = "Pattern: Runecloth Shoulders" }, drop = { 1046, 1047, 1048, 1049, 1050, 1788, 1789, 1795, 1796, 1801, 1802, 1804, 1805, 1808, 1812 }, obj = { 153454, 153462, 179697, 181798 }, o = "questie" }
  t[14505] = { name = { es = "Patrón: turbante de tejido zahorí", en = "Pattern: Wizardweave Turban" }, drop = { 8526 }, o = "questie" }
  t[14506] = { name = { es = "Patrón: toga de tela de inferi", en = "Pattern: Felcloth Robe" }, drop = { 1046, 1047, 1048, 1049, 1050, 1788, 1789, 1795, 1796, 1802, 1804, 1808, 1812, 1813, 1816 }, obj = { 153454, 153462, 160845, 179697, 181798 }, o = "questie" }
  t[14507] = { name = { es = "Patrón: hombreras de tela lunar", en = "Pattern: Mooncloth Shoulders" }, drop = { 1783, 1784, 1804, 2852, 4494, 6195, 6199, 6520, 6552, 7032, 7113, 7115, 7139, 7379, 7431 }, obj = { 153454, 153462, 179697, 181798 }, o = "questie" }
  t[14508] = { name = { es = "Patrón: hombreras de tela de inferi", en = "Pattern: Felcloth Shoulders" }, drop = { 1045, 1046, 1047, 1048, 1049, 1050, 1788, 1789, 1795, 1796, 1801, 1802, 1804, 1805, 1808 }, obj = { 153454, 153462, 160845, 181798 }, o = "questie" }
  t[14509] = { name = { es = "Patrón: aro de tela lunar", en = "Pattern: Mooncloth Circlet" }, drop = { 10317, 10319, 10400, 11359, 11391, 11658, 11659, 11665, 11673, 12461, 12465, 15327, 16167 }, o = "questie" }
  t[14510] = { name = { es = "Patrón: bolsa sin fondo", en = "Pattern: Bottomless Bag" }, drop = { 10319, 11352, 11665, 11666, 11668, 11734, 12468, 12497, 15246, 15250, 15325 }, o = "questie" }
  t[14511] = { name = { es = "Patrón: guantes de maestría de hechizos", en = "Pattern: Gloves of Spell Mastery" }, drop = { 10318, 10319, 11659, 11668, 12101, 12459, 14750, 15979 }, o = "questie" }
  t[14512] = { name = { es = "Patrón: vestimentas de fe verdadera", en = "Pattern: Truefaith Vestments" }, drop = { 10813 }, o = "questie" }
  t[14513] = { name = { es = "Patrón: toga del Archimago", en = "Pattern: Robe of the Archmage" }, drop = { 9264 }, o = "questie" }
  t[14514] = { name = { es = "Patrón: toga del Vacío", en = "Pattern: Robe of the Void" }, drop = { 1853 }, o = "questie" }
  t[14526] = { name = { es = "Patrón: tela lunar", en = "Pattern: Mooncloth" }, vendor = { 11189 }, o = "questie" }
  t[14530] = { name = { es = "Venda de paño rúnico pesada", en = "Heavy Runecloth Bandage" }, o = "questie" }
  t[14540] = { name = { es = "Corazón de Taragaman el Hambriento", en = "Taragaman the Hungerer's Heart" }, drop = { 11520 }, pct = { [11520] = 100.0 }, o = "questie" }
  t[14544] = { name = { es = "Insignia de Teniente", en = "Lieutenant's Insignia" }, drop = { 3197, 3198 }, pct = { [3197] = 20.0, [3198] = 20.0 }, o = "questie" }
  t[14610] = { name = { es = "Escarabajo de Araj", en = "Araj's Scarab" }, obj = { 177241 }, o = "questie" }
  t[14613] = { name = { es = "Martillo de Taelan", en = "Taelan's Hammer" }, drop = { 11886 }, pct = { [11886] = 100.0 }, o = "questie" }
  t[14619] = { name = { es = "Fragmentos esqueléticos", en = "Skeletal Fragments" }, drop = { 1783, 1784, 1785, 1787, 1788, 1789, 15121 }, pct = { [1783] = 80.0, [1784] = 80.0, [1785] = 80.0, [1787] = 80.0, [1788] = 80.0, [1789] = 80.0 }, o = "questie" }
  t[14625] = { name = { es = "Símbolo de Honor perdido", en = "Symbol of Lost Honor" }, obj = { 177264 }, o = "questie" }
  t[14627] = { name = { es = "Patrón: camisa amarillo brillante", en = "Pattern: Bright Yellow Shirt" }, vendor = { 2668 }, o = "questie" }
  t[14630] = { name = { es = "Patrón: capucha de encantador", en = "Pattern: Enchanter's Cowl" }, vendor = { 2670 }, o = "questie" }
  t[14634] = { name = { es = "Receta: aceite escarchado", en = "Recipe: Frost Oil" }, vendor = { 2480 }, o = "questie" }
  t[14635] = { name = { es = "Patrón: cinturón de cuero con gemas incrustadas", en = "Pattern: Gem-studded Leather Belt" }, vendor = { 2699 }, o = "questie" }
  t[14639] = { name = { es = "Esquema: recombobulador menor", en = "Schematic: Minor Recombobulator" }, vendor = { 2682, 2683, 3495 }, o = "questie" }
  t[14645] = { name = { es = "Llave de esqueleto sin terminar", en = "Unfinished Skeleton Key" }, obj = { 4004 }, o = "questie" }
  t[14679] = { name = { es = "Del amor y la familia", en = "Of Love and Family" }, obj = { 177287 }, o = "questie" }
  t[15043] = { name = { es = "Termitas de las Tierras de la Peste", en = "Plagueland Termites" }, obj = { 177464 }, o = "questie" }
  t[15407] = { name = { es = "Pellejo basto curado", en = "Cured Rugged Hide" }, o = "questie" }
  t[15408] = { name = { es = "Escama de escórpido pesado", en = "Heavy Scorpid Scale" }, o = "questie" }
  t[15409] = { name = { es = "Sal de roca refinada", en = "Refined Deeprock Salt" }, o = "questie" }
  t[15410] = { name = { es = "Escama de Onyxia", en = "Scale of Onyxia" }, o = "questie" }
  t[15412] = { name = { es = "Escamas de dragón verde", en = "Green Dragonscale" }, o = "questie" }
  t[15414] = { name = { es = "Escamas de dragón rojo", en = "Red Dragonscale" }, o = "questie" }
  t[15415] = { name = { es = "Escamas de dragón azul", en = "Blue Dragonscale" }, o = "questie" }
  t[15416] = { name = { es = "Escamas de dragón negro", en = "Black Dragonscale" }, drop = { 7043, 7042, 7040, 7041, 9096, 7044, 12468, 12460, 10371, 12461, 10372, 12739, 10683, 10083, 10366 }, pct = { [7043] = 7.4, [7042] = 6.7, [7040] = 5.8, [7041] = 4.7, [9096] = 4.5, [7044] = 3.9, [12468] = 3.2, [12460] = 3.0, [10371] = 2.8, [12461] = 2.4, [10372] = 2.3, [12739] = 1.8, [10683] = 1.7, [10083] = 1.1, [10366] = 1.1 }, o = "questie" }
  t[15417] = { name = { es = "Cuero de demosaurio", en = "Devilsaur Leather" }, o = "questie" }
  t[15419] = { name = { es = "Cuero de oso de guerra", en = "Warbear Leather" }, o = "questie" }
  t[15420] = { name = { es = "Plumahierro", en = "Ironfeather" }, drop = { 1809, 2931, 6378, 6379, 6380, 6648, 7098, 7099, 7376, 7450, 7451, 7452, 7453, 7454, 7455 }, o = "questie" }
  t[15422] = { name = { es = "Cuero Sable de Hielo", en = "Frostsaber Leather" }, o = "questie" }
  t[15423] = { name = { es = "Cuero quimérico", en = "Chimera Leather" }, o = "questie" }
  t[15564] = { name = { es = "Complemento basto para armadura", en = "Rugged Armor Kit" }, drop = { 5427, 6520, 9118 }, o = "questie" }
  t[15725] = { name = { es = "Patrón: guanteletes de cuero maligno", en = "Pattern: Wicked Leather Gauntlets" }, vendor = { 12942, 12943 }, o = "questie" }
  t[15726] = { name = { es = "Patrón: peto de escamas de dragón verde", en = "Pattern: Green Dragonscale Breastplate" }, vendor = { 11874 }, o = "questie" }
  t[15727] = { name = { es = "Patrón: jubón de escórpido pesado", en = "Pattern: Heavy Scorpid Vest" }, drop = { 5981, 6005 }, o = "questie" }
  t[15728] = { name = { es = "Patrón: brazales de cuero maligno", en = "Pattern: Wicked Leather Bracers" }, drop = { 6201 }, o = "questie" }
  t[15729] = { name = { es = "Patrón: guantes quiméricos", en = "Pattern: Chimeric Gloves" }, vendor = { 12957 }, o = "questie" }
  t[15730] = { name = { es = "Patrón: peto de escamas de dragón rojo", en = "Pattern: Red Dragonscale Breastplate" }, drop = { 10363 }, o = "questie" }
  t[15731] = { name = { es = "Patrón: guanteletes de cuero rúnico", en = "Pattern: Runic Leather Gauntlets" }, drop = { 193, 1046, 1047, 1783, 1784, 1785, 1787, 1788, 1789, 1791, 1793, 1794, 1795, 1800, 1801 }, obj = { 153451, 153453, 153454, 153462, 179697, 181798 }, o = "questie" }
  t[15732] = { name = { es = "Patrón: leotardos volcánicos", en = "Pattern: Volcanic Leggings" }, drop = { 7035 }, o = "questie" }
  t[15733] = { name = { es = "Patrón: leotardos de escamas de dragón verde", en = "Pattern: Green Dragonscale Leggings" }, drop = { 5226 }, o = "questie" }
  t[15734] = { name = { es = "Patrón: hombreras vivas", en = "Pattern: Living Shoulders" }, vendor = { 7852, 7854 }, o = "questie" }
  t[15735] = { name = { es = "Patrón: hombreras Plumahierro", en = "Pattern: Ironfeather Shoulders" }, vendor = { 12958 }, o = "questie" }
  t[15737] = { name = { es = "Patrón: botas quiméricas", en = "Pattern: Chimeric Boots" }, drop = { 193, 1046, 1783, 1784, 1785, 1787, 1788, 1789, 1791, 1793, 1794, 1795, 1796, 1801, 1802 }, obj = { 153451, 153453, 153454, 153462, 160845, 179697, 181798 }, o = "questie" }
  t[15738] = { name = { es = "Patrón: guanteletes de escórpido pesado", en = "Pattern: Heavy Scorpid Gauntlets" }, drop = { 7025 }, o = "questie" }
  t[15739] = { name = { es = "Patrón: brazales de cuero rúnico", en = "Pattern: Runic Leather Bracers" }, drop = { 7112 }, o = "questie" }
  t[15740] = { name = { es = "Patrón: botas Sable de Hielo", en = "Pattern: Frostsaber Boots" }, vendor = { 11189 }, o = "questie" }
  t[15741] = { name = { es = "Patrón: pantalones Velotormenta", en = "Pattern: Stormshroud Pants" }, vendor = { 12942, 12943 }, o = "questie" }
  t[15742] = { name = { es = "Patrón: arnés de oso de guerra", en = "Pattern: Warbear Harness" }, drop = { 1783, 1787, 1791, 1816, 1817, 2505, 2852, 4474, 5256, 5474, 5855, 5982, 5983, 5988, 5993 }, obj = { 153451, 153453, 153454, 153462, 179697, 181798 }, o = "questie" }
  t[15743] = { name = { es = "Patrón: cinturón de escórpido pesado", en = "Pattern: Heavy Scorpid Belt" }, drop = { 1048, 1049, 1783, 1784, 1787, 1788, 1789, 1791, 1795, 1796, 1802, 1804, 1805, 1806, 1808 }, obj = { 153453, 153454, 153462, 160845, 179697, 181798 }, o = "questie" }
  t[15744] = { name = { es = "Patrón: cinta de cuero maligno", en = "Pattern: Wicked Leather Headband" }, drop = { 7107 }, o = "questie" }
  t[15745] = { name = { es = "Patrón: cinturón de cuero rúnico", en = "Pattern: Runic Leather Belt" }, drop = { 1048, 1783, 1784, 1785, 1787, 1788, 1789, 1791, 1793, 1794, 1795, 1796, 1800, 1802, 1804 }, obj = { 153453, 153454, 153462, 153463, 153464, 153468, 153469, 160845, 179697, 181798 }, o = "questie" }
  t[15746] = { name = { es = "Patrón: leotardos quiméricos", en = "Pattern: Chimeric Leggings" }, drop = { 1045, 1049, 1783, 1784, 1787, 1788, 1789, 1791, 1793, 1794, 1795, 1796, 1800, 1802, 1804 }, obj = { 153453, 153454, 153462, 160845, 179697, 181798, 181804 }, o = "questie" }
  t[15747] = { name = { es = "Patrón: leotardos Sable de Hielo", en = "Pattern: Frostsaber Leggings" }, drop = { 7440 }, o = "questie" }
  t[15748] = { name = { es = "Patrón: leotardos de escórpido pesado", en = "Pattern: Heavy Scorpid Leggings" }, drop = { 7027 }, o = "questie" }
  t[15749] = { name = { es = "Patrón: peto volcánico", en = "Pattern: Volcanic Breastplate" }, drop = { 9259 }, o = "questie" }
  t[15750] = { name = { es = "Cetro de Luz", en = "Sceptre of Light" }, drop = { 13019 }, pct = { [13019] = 100.0 }, o = "questie" }
  t[15751] = { name = { es = "Patrón: peto de escamas de dragón azul", en = "Pattern: Blue Dragonscale Breastplate" }, vendor = { 12957 }, o = "questie" }
  t[15752] = { name = { es = "Patrón: leotardos vivos", en = "Pattern: Living Leggings" }, drop = { 7158 }, o = "questie" }
  t[15753] = { name = { es = "Patrón: armadura Velotormenta", en = "Pattern: Stormshroud Armor" }, drop = { 6138 }, o = "questie" }
  t[15755] = { name = { es = "Patrón: jubón quimérico", en = "Pattern: Chimeric Vest" }, drop = { 193, 1783, 1784, 1787, 1788, 1789, 1791, 1794, 1795, 1796, 1802, 1804, 1805, 1806, 1808 }, obj = { 153453, 153454, 153462, 153463, 153464, 153468, 153469, 160845, 179697, 181798, 181804 }, o = "questie" }
  t[15756] = { name = { es = "Patrón: cinta de cuero rúnico", en = "Pattern: Runic Leather Headband" }, vendor = { 12941 }, o = "questie" }
  t[15757] = { name = { es = "Patrón: pantalones de cuero maligno", en = "Pattern: Wicked Leather Pants" }, drop = { 1046, 1047, 1048, 1783, 1784, 1787, 1788, 1789, 1791, 1794, 1795, 1796, 1802, 1804, 1805 }, obj = { 153453, 153454, 153462, 153463, 153464, 153468, 153469, 179697, 181798 }, o = "questie" }
  t[15758] = { name = { es = "Patrón: guanteletes de demosaurio", en = "Pattern: Devilsaur Gauntlets" }, vendor = { 12959 }, o = "questie" }
  t[15759] = { name = { es = "Patrón: peto de escamas de dragón negro", en = "Pattern: Black Dragonscale Breastplate" }, vendor = { 9499 }, o = "questie" }
  t[15760] = { name = { es = "Patrón: peto Plumahierro", en = "Pattern: Ironfeather Breastplate" }, drop = { 2644 }, o = "questie" }
  t[15761] = { name = { es = "Patrón: guantes Sable de Hielo", en = "Pattern: Frostsaber Gloves" }, drop = { 7441 }, o = "questie" }
  t[15762] = { name = { es = "Patrón: yelmo de escórpido pesado", en = "Pattern: Heavy Scorpid Helm" }, vendor = { 12956 }, o = "questie" }
  t[15763] = { name = { es = "Patrón: hombreras de escamas de dragón azul", en = "Pattern: Blue Dragonscale Shoulders" }, drop = { 6146 }, o = "questie" }
  t[15764] = { name = { es = "Patrón: hombreras Velotormenta", en = "Pattern: Stormshroud Shoulders" }, drop = { 6144 }, o = "questie" }
  t[15765] = { name = { es = "Patrón: pantalones de cuero rúnico", en = "Pattern: Runic Leather Pants" }, drop = { 1045, 1046, 1047, 1048, 1049, 1050, 1788, 1789, 1795, 1796, 1802, 1804, 1805, 1813, 1826 }, obj = { 153453, 153454, 153462, 153463, 153464, 153468, 153469, 160845, 179697, 181798 }, o = "questie" }
  t[15767] = { name = { es = "Llave de Hameya", en = "Hameya's Key" }, drop = { 12248 }, pct = { [12248] = 100.0 }, o = "questie" }
  t[15768] = { name = { es = "Patrón: cinturón de cuero maligno", en = "Pattern: Wicked Leather Belt" }, drop = { 10406 }, o = "questie" }
  t[15770] = { name = { es = "Patrón: hombreras de escamas de dragón negro", en = "Pattern: Black Dragonscale Shoulders" }, drop = { 8898 }, o = "questie" }
  t[15771] = { name = { es = "Patrón: peto vivo", en = "Pattern: Living Breastplate" }, drop = { 1813 }, o = "questie" }
  t[15772] = { name = { es = "Patrón: leotardos de demosaurio", en = "Pattern: Devilsaur Leggings" }, drop = { 6556, 6557, 6559, 9477 }, o = "questie" }
  t[15773] = { name = { es = "Patrón: armadura de cuero maligno", en = "Pattern: Wicked Leather Armor" }, drop = { 10499 }, o = "questie" }
  t[15774] = { name = { es = "Patrón: hombreras de escórpido pesado", en = "Pattern: Heavy Scorpid Shoulders" }, drop = { 7029 }, o = "questie" }
  t[15775] = { name = { es = "Patrón: hombreras volcánicas", en = "Pattern: Volcanic Shoulders" }, drop = { 9260 }, o = "questie" }
  t[15776] = { name = { es = "Patrón: armadura de cuero rúnico", en = "Pattern: Runic Leather Armor" }, drop = { 11582 }, o = "questie" }
  t[15777] = { name = { es = "Patrón: hombreras de cuero rúnico", en = "Pattern: Runic Leather Shoulders" }, drop = { 10425 }, o = "questie" }
  t[15779] = { name = { es = "Patrón: túnica Sable de Hielo", en = "Pattern: Frostsaber Tunic" }, drop = { 7438 }, o = "questie" }
  t[15781] = { name = { es = "Patrón: leotardos de escamas de dragón negro", en = "Pattern: Black Dragonscale Leggings" }, drop = { 8903 }, o = "questie" }
  t[15785] = { name = { es = "Cabeza de Zaeldarr", en = "Zaeldarr's Head" }, drop = { 12250 }, pct = { [12250] = 100.0 }, o = "questie" }
  t[15803] = { name = { es = "Libro sobre los Antiguos", en = "Book of the Ancients" }, drop = { 12369 }, pct = { [12369] = 100.0 }, o = "questie" }
  t[15843] = { name = { es = "Muestrario de Cima Calígine lleno", en = "Filled Dreadmist Peak Sampler" }, obj = { 19464 }, o = "questie" }
  t[15845] = { name = { es = "Muestrario del Salto de Fonroca lleno", en = "Filled Cliffspring Falls Sampler" }, obj = { 19463 }, o = "questie" }
  t[15847] = { name = { es = "Registro de Quel'Thalas", en = "Quel'Thalas Registry" }, obj = { 177747 }, o = "questie" }
  t[15849] = { name = { es = "Ectoplasma", en = "Ghost-o-plasm" }, drop = { 11560 }, pct = { [11560] = 100.0 }, o = "questie" }
  t[15850] = { name = { es = "Parche de pelaje de alatardecer", en = "Patch of Duskwing's Fur" }, drop = { 11897 }, pct = { [11897] = 100.0 }, o = "questie" }
  t[15851] = { name = { es = "Seta lunar", en = "Lunar Fungus" }, obj = { 177750 }, o = "questie" }
  t[15852] = { name = { es = "Cuerno de kodo", en = "Kodo Horn" }, drop = { 3234, 3236 }, pct = { [3234] = 100.0, [3236] = 100.0 }, o = "questie" }
  t[15868] = { name = { es = "Orden del Gran Cruzado", en = "The Grand Crusader's Command" }, drop = { 12337 }, pct = { [12337] = 100.0 }, o = "questie" }
  t[15878] = { name = { es = "Llave de plata Rackmore", en = "Rackmore's Silver Key" }, drop = { 11562, 11563 }, pct = { [11562] = 15.0, [11563] = 15.0 }, o = "questie" }
  t[15879] = { name = { es = "Garra de Señor Supremo Ror", en = "Overlord Ror's Claw" }, drop = { 9464 }, pct = { [9464] = 100.0 }, o = "questie" }
  t[15880] = { name = { es = "Cabeza de Ramstein el Glotón", en = "Head of Ramstein the Gorger" }, drop = { 10439 }, pct = { [10439] = 100.0 }, o = "questie" }
  t[15881] = { name = { es = "Llave de oro de Rackmore", en = "Rackmore's Golden Key" }, drop = { 4711, 4712, 4713, 4714, 4715, 4716, 4718, 4719, 4717 }, pct = { [4711] = 55.0, [4712] = 55.0, [4713] = 55.0, [4714] = 55.0, [4715] = 55.0, [4716] = 55.0, [4718] = 55.0, [4719] = 55.0 }, o = "questie" }
  t[15884] = { name = { es = "Libro de entradas de Augustus", en = "Augustus' Receipt Book" }, obj = { 177789 }, o = "questie" }
  t[15885] = { name = { es = "Colgante del León Marino", en = "Pendant of the Sea Lion" }, obj = { 15885 }, o = "questie" }
  t[15924] = { name = { es = "Carne de almeja ovalada", en = "Soft-shelled Clam Meat" }, drop = { 12347 }, pct = { [12347] = 100.0 }, obj = { 177784 }, o = "questie" }
  t[15992] = { name = { es = "Pólvora densa", en = "Dense Blasting Powder" }, o = "questie" }
  t[15994] = { name = { es = "Trastos wow de torio", en = "Thorium Widget" }, drop = { 8898, 9096, 10319, 10398, 11448, 11456 }, o = "questie" }
  t[16000] = { name = { es = "Tubo de torio", en = "Thorium Tube" }, o = "questie" }
  t[16001] = { name = { es = "Insignia IS:7 (Fredo)", en = "SI:7 Insignia (Fredo)" }, obj = { 177804 }, o = "questie" }
  t[16002] = { name = { es = "Insignia IS:7 (Tucentenon)", en = "SI:7 Insignia (Turyen)" }, obj = { 177805 }, o = "questie" }
  t[16003] = { name = { es = "Insignia IS:7 (Rutger)", en = "SI:7 Insignia (Rutger)" }, obj = { 177806 }, o = "questie" }
  t[16005] = { name = { es = "Bomba Hierro Negro", en = "Dark Iron Bomb" }, o = "questie" }
  t[16006] = { name = { es = "Conversor de arcanita delicado", en = "Delicate Arcanite Converter" }, o = "questie" }
  t[16041] = { name = { es = "Esquema: granada de torio", en = "Schematic: Thorium Grenade" }, vendor = { 5175 }, o = "questie" }
  t[16042] = { name = { es = "Esquema: trastos wow de torio", en = "Schematic: Thorium Widget" }, vendor = { 5175 }, o = "questie" }
  t[16043] = { name = { es = "Esquema: rifle de torio", en = "Schematic: Thorium Rifle" }, drop = { 193, 818, 1046, 1492, 1559, 1783, 1784, 1785, 1787, 1789, 1791, 1793, 1794, 1795, 1801 }, obj = { 153451, 153453, 153454, 153462, 153463, 153464, 153468, 153469, 160845, 179697, 181798 }, o = "questie" }
  t[16044] = { name = { es = "Esquema: sapo mecánico casi vivo", en = "Schematic: Lifelike Mechanical Toad" }, drop = { 1783, 1789, 1791, 1795, 1802, 1804, 1835, 4475, 5259, 5293, 5431, 5481, 5981, 6009, 6131 }, obj = { 153462, 179697 }, o = "questie" }
  t[16045] = { name = { es = "Esquema: gafas extremas de hechizo de poder plus", en = "Schematic: Spellpower Goggles Xtreme Plus" }, drop = { 6195 }, o = "questie" }
  t[16046] = { name = { es = "Esquema: muñeco-diana magistral", en = "Schematic: Masterwork Target Dummy" }, vendor = { 11185, 260565 }, o = "questie" }
  t[16047] = { name = { es = "Esquema: tubo de torio", en = "Schematic: Thorium Tube" }, vendor = { 11185, 260565 }, o = "questie" }
  t[16048] = { name = { es = "Esquema: rifle Hierro Negro", en = "Schematic: Dark Iron Rifle" }, drop = { 8897 }, o = "questie" }
  t[16049] = { name = { es = "Esquema: bomba Hierro Negro", en = "Schematic: Dark Iron Bomb" }, drop = { 8920 }, o = "questie" }
  t[16050] = { name = { es = "Esquema: conversor de arcanita delicado", en = "Schematic: Delicate Arcanite Converter" }, vendor = { 11185 }, o = "questie" }
  t[16051] = { name = { es = "Esquema: proyectiles de torio", en = "Schematic: Thorium Shells" }, drop = { 1046, 1047, 1048, 1783, 1787, 1788, 1789, 1791, 1794, 1795, 1796, 1801, 1802, 1804, 1805 }, obj = { 153453, 153454, 153462, 179697, 181798 }, o = "questie" }
  t[16052] = { name = { es = "Esquema: modulador de amplificación de voz", en = "Schematic: Voice Amplification Modulator" }, drop = { 10426 }, o = "questie" }
  t[16053] = { name = { es = "Esquema: gafas de maestro ingeniero", en = "Schematic: Master Engineer's Goggles" }, drop = { 8900 }, o = "questie" }
  t[16054] = { name = { es = "Esquema: dragonizo de arcanita", en = "Schematic: Arcanite Dragonling" }, drop = { 7437 }, o = "questie" }
  t[16055] = { name = { es = "Esquema: bomba Arcana", en = "Schematic: Arcane Bomb" }, drop = { 1802, 1804, 1806, 1834, 2852, 4472, 5277, 6196, 6202, 6553, 7027, 7034, 7038, 7139, 7156 }, obj = { 153453, 153454, 153462, 153463, 153464, 153468, 153469, 179697, 181798, 181804 }, o = "questie" }
  t[16056] = { name = { es = "Esquema: rifle de arcanita impecable", en = "Schematic: Flawless Arcanite Rifle" }, drop = { 8561 }, o = "questie" }
  t[16110] = { name = { es = "Receta: tortilla de monstruo", en = "Recipe: Monster Omelet" }, vendor = { 2803, 2806, 11187 }, o = "questie" }
  t[16111] = { name = { es = "Receta: chili de cangrejo especiado", en = "Recipe: Spiced Chili Crab" }, vendor = { 989, 1149, 4305 }, o = "questie" }
end bloque() end
do local function bloque()
  t[16112] = { name = { es = "Manual: venda de seda pesada", en = "Manual: Heavy Silk Bandage" }, vendor = { 2805, 13476 }, o = "questie" }
  t[16113] = { name = { es = "Manual: venda de paño mágico", en = "Manual: Mageweave Bandage" }, vendor = { 2805, 13476 }, o = "questie" }
  t[16190] = { name = { es = "Restos de desgarrador Furia Sangrienta", en = "Bloodfury Ripper's Remains" }, drop = { 12579 }, pct = { [12579] = 100.0 }, o = "questie" }
  t[16192] = { name = { es = "Colmillo de Besseleth", en = "Besseleth's Fang" }, drop = { 11921 }, pct = { [11921] = 100.0 }, o = "questie" }
  t[16202] = { name = { es = "Esencia eterna inferior", en = "Lesser Eternal Essence" }, o = "questie" }
  t[16203] = { name = { es = "Esencia eterna superior", en = "Greater Eternal Essence" }, o = "questie" }
  t[16204] = { name = { es = "Polvo de ilusión", en = "Illusion Dust" }, o = "questie" }
  t[16205] = { name = { es = "Semilla de Gaia", en = "Gaea Seed" }, obj = { 177926 }, o = "questie" }
  t[16206] = { name = { es = "Vara de arcanita", en = "Arcanite Rod" }, o = "questie" }
  t[16214] = { name = { es = "Fórmula: encantar brazal: intelecto superior", en = "Formula: Enchant Bracer - Greater Intellect" }, drop = { 2642 }, o = "questie" }
  t[16215] = { name = { es = "Fórmula: encantar botas: aguante superior", en = "Formula: Enchant Boots - Greater Stamina" }, drop = { 193, 1046, 1048, 1783, 1784, 1785, 1787, 1789, 1791, 1793, 1794, 1795, 1796, 1800, 1802 }, obj = { 153451, 153453, 153454, 153462, 160845, 179697, 181798 }, o = "questie" }
  t[16216] = { name = { es = "Fórmula: encantar capa: resistencia superior", en = "Formula: Enchant Cloak - Greater Resistance" }, drop = { 5259 }, o = "questie" }
  t[16217] = { name = { es = "Fórmula: encantar escudo: aguante superior", en = "Formula: Enchant Shield - Greater Stamina" }, vendor = { 4229, 4561 }, o = "questie" }
  t[16218] = { name = { es = "Fórmula: encantar brazal: espíritu excelente", en = "Formula: Enchant Bracer - Superior Spirit" }, drop = { 193, 1046, 1047, 1492, 1783, 1784, 1785, 1787, 1789, 1791, 1793, 1794, 1795, 1796, 1801 }, obj = { 153451, 153453, 153454, 153462, 160845, 179697, 181798 }, o = "questie" }
  t[16219] = { name = { es = "Fórmula: encantar guantes: agilidad superior", en = "Formula: Enchant Gloves - Greater Agility" }, drop = { 6201 }, o = "questie" }
  t[16220] = { name = { es = "Fórmula: encantar botas: espíritu", en = "Formula: Enchant Boots - Spirit" }, drop = { 193, 1046, 1559, 1783, 1784, 1787, 1789, 1791, 1793, 1794, 1795, 1796, 1800, 1801, 1804 }, obj = { 153451, 153453, 153454, 153462, 179697, 181798 }, o = "questie" }
  t[16221] = { name = { es = "Fórmula: Encantar torso: aguante sublime", en = "Formula: Enchant Chest - Major Stamina" }, vendor = { 11189 }, o = "questie" }
  t[16222] = { name = { es = "Fórmula: encantar escudo: espíritu excelente", en = "Formula: Enchant Shield - Superior Spirit" }, drop = { 9447 }, o = "questie" }
  t[16223] = { name = { es = "Fórmula: encantar arma: escalofrío gélido", en = "Formula: Enchant Weapon - Icy Chill" }, drop = { 7524 }, o = "questie" }
  t[16224] = { name = { es = "Fórmula: encantar capa: defensa excelente", en = "Formula: Enchant Cloak - Superior Defense" }, vendor = { 12022 }, o = "questie" }
  t[16242] = { name = { es = "Fórmula: Encantar torso: intelecto sublime", en = "Formula: Enchant Chest - Major Intellect" }, drop = { 9452 }, o = "questie" }
  t[16243] = { name = { es = "Fórmula: vara arcanita con runas", en = "Formula: Runed Arcanite Rod" }, vendor = { 12022 }, o = "questie" }
  t[16244] = { name = { es = "Fórmula: encantar guantes: fuerza superior", en = "Formula: Enchant Gloves - Greater Strength" }, drop = { 9198 }, o = "questie" }
  t[16245] = { name = { es = "Fórmula: encantar botas: agilidad superior", en = "Formula: Enchant Boots - Greater Agility" }, drop = { 193, 950, 1045, 1048, 1783, 1784, 1788, 1789, 1791, 1793, 1795, 1796, 1801, 1802, 1804 }, obj = { 153453, 153454, 153462, 153463, 153464, 153468, 153469, 179697, 181798 }, o = "questie" }
  t[16246] = { name = { es = "Fórmula: encantar brazal: fuerza excelente", en = "Formula: Enchant Bracer - Superior Strength" }, drop = { 7372 }, o = "questie" }
  t[16247] = { name = { es = "Fórmula: encantar arma de 2M: impacto excelente", en = "Formula: Enchant 2H Weapon - Superior Impact" }, drop = { 10317 }, o = "questie" }
  t[16248] = { name = { es = "Fórmula: Encantar arma: arma profana", en = "Formula: Enchant Weapon - Unholy Weapon" }, drop = { 10398 }, o = "questie" }
  t[16249] = { name = { es = "Fórmula: encantar arma de 2M: intelecto sublime", en = "Formula: Enchant 2H Weapon - Major Intellect" }, drop = { 10422 }, o = "questie" }
  t[16250] = { name = { es = "Fórmula: encantar arma: golpes excelentes", en = "Formula: Enchant Weapon - Superior Striking" }, drop = { 9045, 9096, 9097, 9098, 9196, 9197, 9198, 9199, 9200, 9216, 9217, 9219, 9236, 9237, 9239 }, o = "questie" }
  t[16251] = { name = { es = "Fórmula: encantar brazal: aguante excelente", en = "Formula: Enchant Bracer - Superior Stamina" }, drop = { 1046, 1047, 1048, 1049, 1050, 1788, 1789, 1795, 1796, 1802, 1804, 1805, 1808, 1816, 1827 }, obj = { 153453, 153454, 153462, 160845, 179697, 181798, 181804 }, o = "questie" }
  t[16252] = { name = { es = "Fórmula: encantar arma: cruzado", en = "Formula: Enchant Weapon - Crusader" }, drop = { 4494, 9451 }, o = "questie" }
  t[16253] = { name = { es = "Fórmula: encantar pechera: estadística superior", en = "Formula: Enchant Chest - Greater Stats" }, drop = { 10318, 10319, 10366, 11352, 11665, 11666, 11668, 11734, 12468, 15277, 15335, 15343, 15974 }, o = "questie" }
  t[16254] = { name = { es = "Fórmula: encantar arma: robo de vida", en = "Formula: Enchant Weapon - Lifestealing" }, drop = { 10499 }, o = "questie" }
  t[16255] = { name = { es = "Fórmula: encantar arma de 2M: espíritu sublime", en = "Formula: Enchant 2H Weapon - Major Spirit" }, drop = { 10469 }, o = "questie" }
  t[16312] = { name = { es = "Incendritas", en = "Incendrites" }, drop = { 4036, 4037, 4038 }, pct = { [4036] = 80.0, [4037] = 80.0, [4038] = 80.0 }, o = "questie" }
  t[16313] = { name = { es = "Cofre de Felix", en = "Felix's Chest" }, obj = { 178084 }, o = "questie" }
  t[16314] = { name = { es = "Cubo de tornillos de Felix", en = "Felix's Bucket of Bolts" }, obj = { 178085 }, o = "questie" }
  t[16332] = { name = { es = "Pico de Thazz'ril", en = "Thazz'ril's Pick" }, obj = { 178087 }, o = "questie" }
  t[16581] = { name = { es = "Cristal de resonita", en = "Resonite Crystal" }, obj = { 178104, 178105, 178106 }, o = "questie" }
  t[16583] = { name = { es = "Figura demoníaca", en = "Demonic Figurine" }, vendor = { 958, 983, 1257, 1275, 1307, 1308, 1351, 1463, 1673, 2805, 3323, 3335, 3351, 3490, 3500 }, o = "questie" }
  t[16602] = { name = { es = "Talismán trol", en = "Troll Charm" }, obj = { 178144 }, o = "questie" }
  t[16663] = { name = { es = "Sangre de dragón Negro Campeón", en = "Blood of the Black Dragon Champion" }, drop = { 10363 }, pct = { [10363] = 100.0 }, o = "questie" }
  t[16666] = { drop = { 10363 }, pct = { [10363] = 5.1 }, o = "questie" }
  t[16667] = { drop = { 1853 }, pct = { [1853] = 4.8 }, o = "questie" }
  t[16668] = { drop = { 10440 }, pct = { [10440] = 4.6 }, o = "questie" }
  t[16669] = { drop = { 10339 }, pct = { [10339] = 19.1 }, o = "questie" }
  t[16670] = { drop = { 9196 }, pct = { [9196] = 10.7 }, o = "questie" }
  t[16671] = { drop = { 11043, 10413, 10412, 10478 }, pct = { [11043] = 4.2, [10413] = 2.1, [10412] = 2.1, [10478] = 0.6 }, o = "questie" }
  t[16672] = { drop = { 9816 }, pct = { [9816] = 18.4 }, o = "questie" }
  t[16673] = { drop = { 10083, 9266, 9264, 9693, 9262, 9257, 9046 }, pct = { [10083] = 7.0, [9266] = 3.3, [9264] = 2.4, [9693] = 1.9, [9262] = 1.7, [9257] = 1.7 }, o = "questie" }
  t[16674] = { drop = { 10363 }, pct = { [10363] = 11.5 }, o = "questie" }
  t[16675] = { drop = { 10437 }, pct = { [10437] = 17.9 }, o = "questie" }
  t[16676] = { drop = { 9237 }, pct = { [9237] = 18.2 }, o = "questie" }
  t[16677] = { drop = { 1853 }, pct = { [1853] = 12.8 }, o = "questie" }
  t[16678] = { drop = { 10440 }, pct = { [10440] = 10.5 }, o = "questie" }
  t[16679] = { drop = { 9568 }, pct = { [9568] = 17.4 }, o = "questie" }
  t[16680] = { drop = { 10366, 9241, 9260, 9692, 9258, 9259 }, pct = { [10366] = 9.3, [9241] = 3.9, [9260] = 2.3, [9692] = 1.9, [9258] = 1.6, [9259] = 1.1 }, o = "questie" }
  t[16681] = { drop = { 9096, 10407, 10406, 10421 }, pct = { [9096] = 5.9, [10407] = 2.5, [10406] = 2.5, [10421] = 2.1 }, o = "questie" }
  t[16682] = { drop = { 10558 }, pct = { [10558] = 14.1 }, o = "questie" }
  t[16683] = { drop = { 10372, 9264, 9098, 9693, 9262 }, pct = { [10372] = 7.9, [9264] = 3.7, [9098] = 1.9, [9693] = 1.8, [9262] = 1.3 }, o = "questie" }
  t[16684] = { drop = { 11261, 10469 }, pct = { [11261] = 7.5, [10469] = 2.0 }, o = "questie" }
  t[16685] = { drop = { 10425, 9239, 10398, 10400, 10469, 10422, 10419 }, pct = { [10425] = 4.2, [9239] = 3.7, [10398] = 1.2, [10400] = 1.2, [10469] = 0.8, [10422] = 0.7, [10419] = 0.4 }, o = "questie" }
  t[16686] = { drop = { 1853 }, pct = { [1853] = 12.8 }, o = "questie" }
  t[16687] = { drop = { 10440 }, pct = { [10440] = 10.9 }, o = "questie" }
  t[16688] = { drop = { 10363 }, pct = { [10363] = 11.2 }, o = "questie" }
  t[16690] = { drop = { 10363 }, pct = { [10363] = 10.8 }, o = "questie" }
  t[16691] = { drop = { 10438 }, pct = { [10438] = 18.2 }, o = "questie" }
  t[16692] = { drop = { 10811 }, pct = { [10811] = 18.0 }, o = "questie" }
  t[16693] = { drop = { 1853 }, pct = { [1853] = 11.5 }, o = "questie" }
  t[16694] = { drop = { 10440 }, pct = { [10440] = 10.4 }, o = "questie" }
  t[16695] = { drop = { 10264 }, pct = { [10264] = 18.4 }, o = "questie" }
  t[16696] = { drop = { 9818, 9240, 9263, 9098, 9261, 9717 }, pct = { [9818] = 5.4, [9240] = 3.7, [9263] = 3.4, [9098] = 1.9, [9261] = 1.7, [9717] = 1.6 }, o = "questie" }
  t[16697] = { drop = { 10423, 10400, 10398, 10420, 10419 }, pct = { [10423] = 3.1, [10400] = 1.1, [10398] = 1.1, [10420] = 0.7, [10419] = 0.3 }, o = "questie" }
  t[16698] = { drop = { 1853 }, pct = { [1853] = 11.7 }, o = "questie" }
  t[16699] = { drop = { 10440 }, pct = { [10440] = 10.4 }, o = "questie" }
  t[16700] = { drop = { 10363 }, pct = { [10363] = 12.4 }, o = "questie" }
  t[16701] = { drop = { 10503 }, pct = { [10503] = 16.8 }, o = "questie" }
  t[16702] = { drop = { 10422, 10400, 10398, 10477, 10419 }, pct = { [10422] = 3.2, [10400] = 1.1, [10398] = 1.1, [10477] = 0.5, [10419] = 0.3 }, o = "questie" }
  t[16703] = { drop = { 9817, 10680, 9269, 9263, 9261, 9717, 9257 }, pct = { [9817] = 5.7, [10680] = 3.8, [9269] = 3.6, [9263] = 3.2, [9261] = 1.8, [9717] = 1.8, [9257] = 1.6 }, o = "questie" }
  t[16704] = { drop = { 10436 }, pct = { [10436] = 17.6 }, o = "questie" }
  t[16705] = { drop = { 10901, 10477 }, pct = { [10901] = 7.7, [10477] = 1.4 }, o = "questie" }
  t[16706] = { drop = { 10363 }, pct = { [10363] = 11.8 }, o = "questie" }
  t[16707] = { drop = { 1853 }, pct = { [1853] = 11.1 }, o = "questie" }
  t[16708] = { drop = { 10997 }, pct = { [10997] = 16.5 }, o = "questie" }
  t[16709] = { drop = { 10440 }, pct = { [10440] = 10.9 }, o = "questie" }
  t[16710] = { drop = { 10505, 10472, 10488, 10405, 9265, 11284 }, pct = { [10505] = 4.5, [10472] = 3.0, [10488] = 2.4, [10405] = 0.6 }, o = "questie" }
  t[16711] = { drop = { 11622 }, pct = { [11622] = 18.3 }, o = "questie" }
  t[16712] = { drop = { 9236 }, pct = { [9236] = 17.5 }, o = "questie" }
  t[16713] = { drop = { 10318, 9265, 9097, 9260, 9716, 9259, 9046 }, pct = { [10318] = 5.4, [9265] = 4.3, [9097] = 2.1, [9260] = 2.1, [9716] = 1.8, [9259] = 1.1 }, o = "questie" }
  t[16714] = { drop = { 10426, 10464, 10463, 10495 }, pct = { [10426] = 3.6, [10464] = 2.8, [10463] = 2.4, [10495] = 0.5 }, o = "questie" }
  t[16715] = { drop = { 10596 }, pct = { [10596] = 15.7 }, o = "questie" }
  t[16716] = { drop = { 10507, 11257, 10500, 9258, 9692, 10499, 10416, 10417 }, pct = { [10507] = 4.6, [11257] = 3.0, [10500] = 2.5, [9258] = 1.6, [9692] = 1.1, [10499] = 0.6 }, o = "questie" }
  t[16717] = { drop = { 10516, 9692, 9264, 9262, 9096, 9258, 9268, 9269 }, pct = { [10516] = 12.2, [9692] = 0.5, [9264] = 0.4, [9262] = 0.1 }, o = "questie" }
  t[16718] = { drop = { 10268 }, pct = { [10268] = 18.2 }, o = "questie" }
  t[16719] = { drop = { 10440 }, pct = { [10440] = 10.2 }, o = "questie" }
  t[16720] = { drop = { 1853 }, pct = { [1853] = 11.4 }, o = "questie" }
  t[16721] = { drop = { 10363 }, pct = { [10363] = 10.4 }, o = "questie" }
  t[16722] = { drop = { 10504, 10487, 10486, 10408, 10409 }, pct = { [10504] = 4.3, [10487] = 2.9, [10486] = 2.8 }, o = "questie" }
  t[16723] = { drop = { 10424, 10408, 10409, 12128, 10418 }, pct = { [10424] = 3.7, [10408] = 2.4, [10409] = 2.1, [12128] = 0.9, [10418] = 0.7 }, o = "questie" }
  t[16724] = { drop = { 10808 }, pct = { [10808] = 12.6 }, o = "questie" }
  t[16725] = { drop = { 10813 }, o = "questie" }
  t[16726] = { drop = { 10363 }, pct = { [10363] = 6.8 }, o = "questie" }
  t[16727] = { drop = { 1853 }, pct = { [1853] = 6.3 }, o = "questie" }
  t[16728] = { drop = { 10440 }, pct = { [10440] = 6.4 }, o = "questie" }
  t[16729] = { drop = { 10430 }, pct = { [10430] = 18.4 }, o = "questie" }
  t[16730] = { drop = { 10363 }, pct = { [10363] = 12.1 }, o = "questie" }
  t[16731] = { drop = { 1853 }, pct = { [1853] = 11.8 }, o = "questie" }
  t[16732] = { drop = { 10440 }, pct = { [10440] = 10.9 }, o = "questie" }
  t[16733] = { drop = { 10429 }, pct = { [10429] = 18.8 }, o = "questie" }
  t[16734] = { drop = { 10506 }, pct = { [10506] = 18.6 }, o = "questie" }
  t[16735] = { drop = { 10319, 9267, 9260, 9097, 9716, 9259 }, pct = { [10319] = 5.8, [9267] = 3.7, [9260] = 2.4, [9097] = 2.0, [9716] = 1.9, [9259] = 1.1 }, o = "questie" }
  t[16736] = { drop = { 10414, 9268, 10417, 10416 }, pct = { [10414] = 2.9, [9268] = 2.5, [10417] = 1.1, [10416] = 0.9 }, o = "questie" }
  t[16737] = { drop = { 10439 }, pct = { [10439] = 17.4 }, o = "questie" }
  t[16742] = { name = { es = "Espadas dentadas Grito de Guerra", en = "Warsong Saw Blades" }, drop = { 12724 }, o = "questie" }
  t[16743] = { name = { es = "Cuerda", en = "Logging Rope" }, drop = { 3743, 3745, 3746, 3748, 3749, 3750, 3921, 3922, 3923, 3924, 3925, 3926, 235327, 235328, 238324 }, pct = { [3743] = 10.0, [3745] = 10.0, [3746] = 10.0, [3748] = 10.0, [3749] = 10.0, [3750] = 10.0, [3921] = 10.0, [3922] = 10.0, [3923] = 10.0, [3924] = 10.0, [3925] = 10.0, [3926] = 10.0 }, o = "questie" }
  t[16744] = { name = { es = "Aceite Grito de Guerra", en = "Warsong Oil" }, obj = { 178195 }, o = "questie" }
  t[16745] = { name = { es = "Envío de hachas Grito de Guerra", en = "Warsong Axe Shipment" }, obj = { 178204 }, o = "questie" }
  t[16762] = { name = { es = "Núcleo de las profundidades", en = "Fathom Core" }, obj = { 177964 }, o = "questie" }
  t[16763] = { name = { es = "Novedades del corredor Grito de Guerra", en = "Warsong Runner Update" }, vendor = { 12863 }, o = "questie" }
  t[16764] = { name = { es = "Novedades del explorador Grito de Guerra", en = "Warsong Scout Update" }, vendor = { 12862 }, o = "questie" }
  t[16765] = { name = { es = "Actualización de escolta Grito de Guerra", en = "Warsong Outrider Update" }, vendor = { 12864 }, o = "questie" }
  t[16767] = { name = { es = "Receta: sopa de almejas de Villabajo", en = "Recipe: Undermine Clam Chowder" }, vendor = { 8139, 255895 }, o = "questie" }
  t[16784] = { name = { es = "Zafiro de Aku'Mai", en = "Sapphire of Aku'Mai" }, obj = { 178184, 178185, 178186 }, o = "questie" }
  t[16786] = { name = { es = "Ojo de dragauro negro", en = "Black Dragonspawn Eye" }, drop = { 9096, 9568, 10083, 10258, 10264, 10366, 10371, 10372, 10683, 12463, 12464, 12465, 12467, 12468, 12739 }, pct = { [9096] = 80.0, [9568] = 80.0, [10083] = 80.0, [10258] = 80.0, [10264] = 80.0, [10366] = 80.0, [10371] = 80.0, [10372] = 80.0, [10683] = 80.0, [12463] = 80.0, [12464] = 80.0, [12465] = 80.0, [12467] = 80.0, [12468] = 80.0 }, o = "questie" }
  t[16869] = { name = { es = "El cráneo de Sccentenor", en = "The Skull of Scryer" }, drop = { 10664, 269004 }, pct = { [10664] = 100.0 }, o = "questie" }
  t[16870] = { name = { es = "El cráneo de Somnus", en = "The Skull of Somnus" }, drop = { 12900 }, pct = { [12900] = 100.0 }, o = "questie" }
  t[16871] = { name = { es = "El cráneo de Chronalis", en = "The Skull of Chronalis" }, drop = { 8197 }, pct = { [8197] = 100.0 }, o = "questie" }
  t[16872] = { name = { es = "El cráneo de Axtroz", en = "The Skull of Axtroz" }, drop = { 12899 }, pct = { [12899] = 100.0 }, o = "questie" }
  t[16885] = { name = { es = "Caja de trastos pesada", en = "Heavy Junkbox" }, drop = { 4979, 10987, 11602, 11677 }, o = "questie" }
  t[16967] = { name = { es = "Ahi de Feralas", en = "Feralas Ahi" }, obj = { 400006 }, o = "questie" }
  t[16968] = { name = { es = "Golpeador Sar'theris", en = "Sar'theris Striker" }, obj = { 400008 }, o = "questie" }
  t[16969] = { name = { es = "Latipinia azul de La Costa Salvaje", en = "Savage Coast Blue Sailfin" }, obj = { 400009 }, o = "questie" }
  t[16970] = { name = { es = "Mahi mahi de Juncobruma", en = "Misty Reed Mahi Mahi" }, obj = { 400007 }, o = "questie" }
  t[16973] = { name = { es = "Vial de agua nefasta", en = "Vial of Dire Water" }, obj = { 178224 }, o = "questie" }
  t[16976] = { name = { es = "Tótem de Murgut", en = "Murgut's Totem" }, obj = { 178227 }, o = "questie" }
  t[17009] = { name = { es = "Cabeza del Embajador Malcin", en = "Ambassador Malcin's Head" }, drop = { 12865 }, pct = { [12865] = 100.0 }, o = "questie" }
  t[17010] = { name = { es = "Núcleo ígneo", en = "Fiery Core" }, drop = { 12056, 11666, 11667, 11668, 11659 }, pct = { [12056] = 78.4, [11666] = 63.8, [11667] = 63.5, [11668] = 44.3, [11659] = 26.8 }, o = "questie" }
  t[17011] = { name = { es = "Núcleo de lava", en = "Lava Core" }, drop = { 11988, 12057, 12076, 12100, 11665, 11659, 12101 }, pct = { [11988] = 87.5, [12057] = 72.9, [12076] = 56.2, [12100] = 55.7, [11665] = 38.3, [11659] = 26.5, [12101] = 10.3 }, o = "questie" }
  t[17012] = { name = { es = "Cuero del Núcleo", en = "Core Leather" }, o = "questie" }
  t[17017] = { name = { es = "Patrón: manto Bengala del Núcleo", en = "Pattern: Flarecore Mantle" }, vendor = { 12944 }, o = "questie" }
  t[17018] = { name = { es = "Patrón: guantes Bengala del Núcleo", en = "Pattern: Flarecore Gloves" }, vendor = { 12944 }, o = "questie" }
  t[17022] = { name = { es = "Patrón: botas del can del Núcleo", en = "Pattern: Corehound Boots" }, vendor = { 12944 }, o = "questie" }
  t[17023] = { name = { es = "Patrón: yelmo de arrabio", en = "Pattern: Molten Helm" }, vendor = { 12944 }, o = "questie" }
  t[17025] = { name = { es = "Patrón: botas de escamas de dragón negro", en = "Pattern: Black Dragonscale Boots" }, vendor = { 12944 }, o = "questie" }
  t[17028] = { name = { es = "Vela sagrada", en = "Holy Candle" }, vendor = { 958, 983, 1257, 1275, 1307, 1308, 1351, 1463, 1673, 2805, 3323, 3335, 3351, 3490, 3500 }, o = "questie" }
  t[17034] = { name = { es = "Semillas de arce", en = "Maple Seed" }, vendor = { 958, 983, 1257, 1275, 1307, 1308, 1351, 1463, 1673, 2805, 3323, 3335, 3351, 3490, 3500 }, o = "questie" }
  t[17035] = { name = { es = "Semilla Tuercespina", en = "Stranglethorn Seed" }, vendor = { 958, 983, 1257, 1275, 1307, 1308, 1351, 1463, 1673, 2805, 3323, 3335, 3351, 3490, 3500 }, o = "questie" }
  t[17049] = { name = { es = "Diseño: faja de anillas ígneas", en = "Plans: Fiery Chain Girdle" }, vendor = { 12944 }, o = "questie" }
  t[17051] = { name = { es = "Diseño: brazales Hierro Negro", en = "Plans: Dark Iron Bracers" }, vendor = { 12944 }, o = "questie" }
  t[17052] = { name = { es = "Diseño: leotardos Hierro Negro", en = "Plans: Dark Iron Leggings" }, vendor = { 12944 }, o = "questie" }
  t[17053] = { name = { es = "Diseño: hombreras de anillas ígneas", en = "Plans: Fiery Chain Shoulders" }, vendor = { 12944 }, o = "questie" }
  t[17056] = { name = { es = "Pluma ligera", en = "Light Feather" }, drop = { 428, 2321, 199, 1109, 10158, 154, 462, 1194, 2021, 2172, 2322, 2323, 2965, 3118, 3244 }, pct = { [428] = 40.0, [2321] = 20.0, [199] = 18.2, [1109] = 16.7 }, seen = { 428, 2321, 199, 1109, 10158 }, o = "questie" }
  t[17059] = { name = { es = "Diseño: atracador Hierro Negro", en = "Plans: Dark Iron Reaver" }, vendor = { 12944 }, o = "questie" }
  t[17060] = { name = { es = "Diseño: destructor Hierro Negro", en = "Plans: Dark Iron Destroyer" }, vendor = { 12944 }, o = "questie" }
  t[17062] = { name = { es = "Receta: trucha de cabeza de mitril", en = "Recipe: Mithril Head Trout" }, vendor = { 2383, 2664, 3178, 3333, 4307, 4574, 5162, 12033, 12962 }, o = "questie" }
  t[17114] = { name = { es = "Fragmento de filacteria de Araj", en = "Araj's Phylactery Shard" }, obj = { 177241 }, o = "questie" }
  t[17124] = { name = { es = "Emblema de la Hermandad", en = "Syndicate Emblem" }, drop = { 2590, 2588, 2246, 2319, 2586, 2587, 2260, 2589, 2242, 2261, 2241, 2240, 2244 }, pct = { [2590] = 0.3, [2588] = 0.3, [2246] = 0.2, [2319] = 0.2, [2586] = 0.1, [2587] = 0.1, [2260] = 0.1, [2589] = 0.1, [2242] = 0.1, [2261] = 0.1, [2241] = 0.1, [2240] = 0.1, [2244] = 0.1 }, o = "questie" }
  t[17194] = { name = { es = "Especias de vacaciones", en = "Holiday Spices" }, vendor = { 13420, 13429, 13432, 13433, 13435 }, o = "questie" }
  t[17196] = { name = { es = "Espíritus de vacaciones", en = "Holiday Spirits" }, vendor = { 13420, 13429, 13432, 13433, 13435 }, o = "questie" }
  t[17200] = { name = { es = "Receta: galleta de jengibre", en = "Recipe: Gingerbread Cookie" }, vendor = { 13420, 13429, 13432, 13433, 13435 }, o = "questie" }
  t[17201] = { name = { es = "Receta: ponche de huevo", en = "Recipe: Egg Nog" }, vendor = { 13420, 13429, 13432, 13433, 13435 }, o = "questie" }
  t[17202] = { name = { es = "Bola de nieve", en = "Snowball" }, drop = { 2250, 2251, 2252, 2253, 2255, 2256, 2287, 2420 }, obj = { 178609 }, vendor = { 13420, 13429, 13432, 13433, 13435 }, o = "questie" }
  t[17203] = { name = { es = "Lingote de sulfuron", en = "Sulfuron Ingot" }, drop = { 11988 }, pct = { [11988] = 33.1 }, o = "questie" }
  t[17306] = { name = { es = "Sangre de soldado de Pico Tormenta", en = "Stormpike Soldier's Blood" }, drop = { 10981, 10983, 10984, 10990, 11602, 11679, 11840, 11947, 11949, 12047, 12048, 12050, 12051, 12052, 12053 }, pct = { [10981] = 100.0, [10983] = 100.0, [10984] = 100.0, [10990] = 100.0, [11602] = 100.0, [11679] = 100.0, [11840] = 100.0, [11947] = 100.0, [11949] = 100.0, [12047] = 100.0, [12048] = 100.0, [12050] = 100.0, [12051] = 100.0, [12052] = 100.0, [12053] = 100.0 }, o = "questie" }
  t[17309] = { name = { es = "Brazales que no van a juego", en = "Discordant Bracers" }, drop = { 8519, 8520, 8521, 8522, 13279 }, pct = { [8519] = 100.0, [8520] = 100.0, [8521] = 100.0, [8522] = 100.0, [13279] = 100.0 }, o = "questie" }
  t[17322] = { name = { es = "Ojo del Brasadivino", en = "Eye of the Emberseer" }, drop = { 9816 }, pct = { [9816] = 100.0 }, o = "questie" }
  t[17326] = { name = { es = "Carne de soldado de Pico Tormenta", en = "Stormpike Soldier's Flesh" }, drop = { 10981, 10983, 10986, 10990, 11603, 11678, 11679, 11947, 11949, 12047, 12048, 12050, 12051, 12052, 12053 }, pct = { [10981] = 100.0, [10983] = 100.0, [10986] = 100.0, [10990] = 100.0, [11603] = 100.0, [11678] = 100.0, [11679] = 100.0, [11947] = 100.0, [11949] = 100.0, [12047] = 100.0, [12048] = 100.0, [12050] = 100.0, [12051] = 100.0, [12052] = 100.0, [12053] = 100.0 }, o = "questie" }
  t[17327] = { name = { es = "Carne de teniente de Pico Tormenta", en = "Stormpike Lieutenant's Flesh" }, drop = { 10981, 10983, 10984, 10990, 11602, 11679, 11840, 11949, 12047, 12048, 12050, 12051, 12052, 12053, 12121 }, pct = { [10981] = 100.0, [10983] = 100.0, [10984] = 100.0, [10990] = 100.0, [11602] = 100.0, [11679] = 100.0, [11840] = 100.0, [11949] = 100.0, [12047] = 100.0, [12048] = 100.0, [12050] = 100.0, [12051] = 100.0, [12052] = 100.0, [12053] = 100.0, [12121] = 100.0 }, o = "questie" }
  t[17328] = { name = { es = "Carne de comandante de Pico Tormenta", en = "Stormpike Commander's Flesh" }, drop = { 10981, 10987, 10990, 11600, 11679, 11949, 12047, 12048, 12050, 12051, 12052, 12053, 12127, 12157, 12159 }, pct = { [10981] = 100.0, [10987] = 100.0, [10990] = 100.0, [11600] = 100.0, [11679] = 100.0, [11949] = 100.0, [12047] = 100.0, [12048] = 100.0, [12050] = 100.0, [12051] = 100.0, [12052] = 100.0, [12053] = 100.0, [12127] = 100.0, [12157] = 100.0, [12159] = 100.0 }, o = "questie" }
  t[17329] = { name = { es = "Mano de Lucifron", en = "Hand of Lucifron" }, drop = { 12118, 228353 }, pct = { [12118] = 100.0 }, o = "questie" }
  t[17330] = { name = { es = "Mano de Sulfuron", en = "Hand of Sulfuron" }, drop = { 12098 }, pct = { [12098] = 100.0 }, o = "questie" }
  t[17331] = { name = { es = "Mano de Gehennas", en = "Hand of Gehennas" }, drop = { 12259 }, pct = { [12259] = 100.0 }, o = "questie" }
  t[17332] = { name = { es = "Mano de Shazzrah", en = "Hand of Shazzrah" }, drop = { 12264 }, pct = { [12264] = 100.0 }, o = "questie" }
  t[17346] = { name = { es = "Objeto silítido taraceado", en = "Encrusted Silithid Object" }, drop = { 13301 }, pct = { [13301] = 100.0 }, o = "questie" }
  t[17411] = { name = { es = "Sierra de vapor", en = "Steamsaw" }, drop = { 10990, 12052, 12127, 13320, 13424 }, pct = { [10990] = 100.0, [12052] = 100.0, [12127] = 100.0, [13320] = 100.0, [13424] = 100.0 }, o = "questie" }
  t[17422] = { name = { es = "Trocitos de armadura", en = "Armor Scraps" }, drop = { 14763, 12159, 13440, 13359, 13358, 14188, 14187, 13446, 13798, 14185, 13437, 13330, 13329, 13797, 13331 }, pct = { [14763] = 200.0, [12159] = 91.5, [13440] = 89.8, [13359] = 89.1, [13358] = 88.7, [14188] = 88.2, [14187] = 87.0, [13446] = 85.7, [13798] = 85.3, [14185] = 85.0, [13437] = 84.8, [13330] = 84.6, [13329] = 82.3, [13797] = 81.4, [13331] = 81.0 }, o = "questie" }
  t[17423] = { name = { es = "Cristal de tormenta", en = "Storm Crystal" }, drop = { 13448, 13337, 13147, 13144, 12159, 13152, 13180, 13143, 13154, 13140, 13181, 13153, 13218, 13179, 13145 }, pct = { [13448] = 51.8, [13337] = 40.0, [13147] = 38.2, [13144] = 36.7, [12159] = 36.4, [13152] = 35.5, [13180] = 35.3, [13143] = 35.2, [13154] = 34.9, [13140] = 34.8, [13181] = 33.9, [13153] = 33.2, [13218] = 33.2, [13179] = 33.0, [13145] = 32.8 }, o = "questie" }
  t[17502] = { name = { es = "Medalla de soldado Lobo Gélido", en = "Frostwolf Soldier's Medal" }, drop = { 10981, 10982, 10984, 10987, 10990, 11602, 11605, 11679, 11839, 11947, 11949, 12047, 12048, 12050, 12051 }, pct = { [10981] = 100.0, [10982] = 100.0, [10984] = 100.0, [10987] = 100.0, [10990] = 100.0, [11602] = 100.0, [11605] = 100.0, [11679] = 100.0, [11839] = 100.0, [11947] = 100.0, [11949] = 100.0, [12047] = 100.0, [12048] = 100.0, [12050] = 100.0, [12051] = 100.0 }, o = "questie" }
  t[17503] = { name = { es = "Medalla de teniente Lobo Gélido", en = "Frostwolf Lieutenant's Medal" }, drop = { 10981, 10982, 10983, 10984, 10990, 11600, 11602, 11679, 11838, 11947, 11949, 12047, 12048, 12050, 12051 }, pct = { [10981] = 100.0, [10982] = 100.0, [10983] = 100.0, [10984] = 100.0, [10990] = 100.0, [11600] = 100.0, [11602] = 100.0, [11679] = 100.0, [11838] = 100.0, [11947] = 100.0, [11949] = 100.0, [12047] = 100.0, [12048] = 100.0, [12050] = 100.0, [12051] = 100.0 }, o = "questie" }
  t[17504] = { name = { es = "Medalla de comandante Lobo Gélido", en = "Frostwolf Commander's Medal" }, drop = { 10981, 10987, 10990, 11605, 11678, 11679, 11839, 11947, 11949, 12047, 12048, 12050, 12051, 12052, 12053 }, pct = { [10981] = 100.0, [10987] = 100.0, [10990] = 100.0, [11605] = 100.0, [11678] = 100.0, [11679] = 100.0, [11839] = 100.0, [11947] = 100.0, [11949] = 100.0, [12047] = 100.0, [12048] = 100.0, [12050] = 100.0, [12051] = 100.0, [12052] = 100.0, [12053] = 100.0 }, o = "questie" }
  t[17522] = { name = { es = "Suministros de Ferrohondo", en = "Irondeep Supplies" }, obj = { 178785 }, o = "questie" }
  t[17542] = { name = { es = "Suministros Dentefrío", en = "Coldtooth Supplies" }, obj = { 178784 }, o = "questie" }
  t[17642] = { name = { es = "Pellejo de carnero de Alterac", en = "Alterac Ram Hide" }, drop = { 10990, 13676 }, pct = { [10990] = 89.8, [13676] = 76.6 }, o = "questie" }
  t[17643] = { name = { es = "Pellejo Lobo Gélido", en = "Frostwolf Hide" }, drop = { 10981, 14282, 13618 }, pct = { [10981] = 90.2, [14282] = 76.1 }, o = "questie" }
  t[17662] = { name = { es = "Golosinas robadas", en = "Stolen Treats" }, drop = { 13602 }, pct = { [13602] = 100.0 }, o = "questie" }
  t[17684] = { name = { es = "Tallas de cristal terádrico", en = "Theradric Crystal Carving" }, drop = { 11688, 11790, 11791, 11792, 11793, 11794, 12201, 12203, 12206, 12207, 12216, 12218, 12219, 12220, 12221 }, pct = { [11688] = 80.0, [11790] = 80.0, [11791] = 80.0, [11792] = 80.0, [11793] = 80.0, [11794] = 80.0, [12201] = 80.0, [12203] = 80.0, [12206] = 80.0, [12207] = 80.0, [12216] = 80.0, [12218] = 80.0, [12219] = 80.0, [12220] = 80.0, [12221] = 80.0 }, o = "questie" }
  t[17696] = { name = { es = "Vial cerúlea llena", en = "Filled Cerulean Vial" }, obj = { 178907 }, o = "questie" }
  t[17702] = { name = { es = "Vara de Celebras", en = "Celebrian Rod" }, drop = { 13282, 13456 }, pct = { [13282] = 100.0 }, o = "questie" }
  t[17703] = { name = { es = "Diamante de Celebras", en = "Celebrian Diamond" }, drop = { 12236 }, pct = { [12236] = 100.0 }, o = "questie" }
  t[17706] = { name = { es = "Diseño: filo de invierno", en = "Plans: Edge of Winter" }, drop = { 445 }, o = "questie" }
  t[17709] = { name = { es = "Receta: elixir de poder de Escarcha", en = "Recipe: Elixir of Frost Power" }, drop = { 8598 }, o = "questie" }
  t[17722] = { name = { es = "Patrón: guantes del Padre Invierno", en = "Pattern: Gloves of the Greatfather" }, drop = { 7856 }, o = "questie" }
  t[17756] = { name = { es = "Trozo de fragmento oscuro", en = "Shadowshard Fragment" }, drop = { 11777, 11778, 11779 }, pct = { [11777] = 80.0, [11778] = 80.0 }, o = "questie" }
  t[17849] = { name = { es = "Insignia de Pico Tormenta", en = "Stormpike Banner" }, obj = { 179024 }, o = "questie" }
  t[17850] = { name = { es = "Estandarte Lobo Gélido", en = "Frostwolf Banner" }, obj = { 179025 }, o = "questie" }
  t[18046] = { name = { es = "Receta: chuleta de lobo tierno", en = "Recipe: Tender Wolf Steak" }, vendor = { 4782, 7733, 8125, 255894 }, o = "questie" }
  t[18143] = { name = { es = "Mechón de pelo de gnomo", en = "Tuft of Gnome Hair" }, drop = { 10981, 10990, 11679, 11949, 12047, 12048, 12050, 12051, 12052, 12053, 12127, 12158, 12159, 13139, 13176 }, pct = { [10981] = 100.0, [10990] = 100.0, [11679] = 100.0, [11949] = 100.0, [12047] = 100.0, [12048] = 100.0, [12050] = 100.0, [12051] = 100.0, [12052] = 100.0, [12053] = 100.0, [12127] = 100.0, [12158] = 100.0, [12159] = 100.0, [13139] = 100.0, [13176] = 100.0 }, o = "questie" }
  t[18144] = { name = { es = "Astilla de hueso humano", en = "Human Bone Chip" }, drop = { 10981, 10983, 10990, 11600, 11679, 11947, 11949, 12047, 12048, 12050, 12051, 12052, 12053, 12127, 12156 }, pct = { [10981] = 100.0, [10983] = 100.0, [10990] = 100.0, [11600] = 100.0, [11679] = 100.0, [11947] = 100.0, [11949] = 100.0, [12047] = 100.0, [12048] = 100.0, [12050] = 100.0, [12051] = 100.0, [12052] = 100.0, [12053] = 100.0, [12127] = 100.0, [12156] = 100.0 }, o = "questie" }
  t[18145] = { name = { es = "Pezuña tauren", en = "Tauren Hoof" }, drop = { 10981, 10982, 10984, 10987, 10990, 11602, 11679, 11839, 11947, 12047, 12048, 12050, 12051, 12052, 12053 }, pct = { [10981] = 100.0, [10982] = 100.0, [10984] = 100.0, [10987] = 100.0, [10990] = 100.0, [11602] = 100.0, [11679] = 100.0, [11839] = 100.0, [11947] = 100.0, [12047] = 100.0, [12048] = 100.0, [12050] = 100.0, [12051] = 100.0, [12052] = 100.0, [12053] = 100.0 }, o = "questie" }
  t[18146] = { name = { es = "Mojo de trol Lanza Negra", en = "Darkspear Troll Mojo" }, drop = { 10981, 10990, 11602, 11605, 11678, 11679, 11839, 11947, 11949, 12047, 12048, 12050, 12051, 12052, 12053 }, pct = { [10981] = 100.0, [10990] = 100.0, [11602] = 100.0, [11605] = 100.0, [11678] = 100.0, [11679] = 100.0, [11839] = 100.0, [11947] = 100.0, [11949] = 100.0, [12047] = 100.0, [12048] = 100.0, [12050] = 100.0, [12051] = 100.0, [12052] = 100.0, [12053] = 100.0 }, o = "questie" }
  t[18147] = { name = { es = "Corazón de los Renegados", en = "Forsaken Heart" }, drop = { 10981, 10982, 10983, 10990, 11600, 11602, 11679, 11838, 11839, 11947, 11949, 12047, 12048, 12050, 12051 }, pct = { [10981] = 100.0, [10982] = 100.0, [10983] = 100.0, [10990] = 100.0, [11600] = 100.0, [11602] = 100.0, [11679] = 100.0, [11838] = 100.0, [11839] = 100.0, [11947] = 100.0, [11949] = 100.0, [12047] = 100.0, [12048] = 100.0, [12050] = 100.0, [12051] = 100.0 }, o = "questie" }
  t[18148] = { name = { es = "Cráneo de Korrak", en = "Skull of Korrak" }, drop = { 12159 }, pct = { [12159] = 100.0 }, o = "questie" }
  t[18151] = { name = { es = "Ampolla de amatista llena", en = "Filled Amethyst Phial" }, obj = { 19552 }, o = "questie" }
  t[18168] = { name = { es = "Disco reactivo a la fuerza", en = "Force Reactive Disk" }, o = "questie" }
  t[18206] = { name = { es = "Espinazo de enano", en = "Dwarf Spine" }, drop = { 10981, 10986, 10987, 10990, 11679, 11949, 12047, 12048, 12050, 12051, 12052, 12053, 12121, 12127, 13138 }, pct = { [10981] = 100.0, [10986] = 100.0, [10987] = 100.0, [10990] = 100.0, [11679] = 100.0, [11949] = 100.0, [12047] = 100.0, [12048] = 100.0, [12050] = 100.0, [12051] = 100.0, [12052] = 100.0, [12053] = 100.0, [12121] = 100.0, [12127] = 100.0, [13138] = 100.0 }, o = "questie" }
  t[18207] = { name = { es = "Diente orco", en = "Orc Tooth" }, drop = { 10981, 10984, 10990, 11600, 11679, 11839, 11947, 12047, 12048, 12050, 12051, 12052, 12053, 12122, 12127 }, pct = { [10981] = 100.0, [10984] = 100.0, [10990] = 100.0, [11600] = 100.0, [11679] = 100.0, [11839] = 100.0, [11947] = 100.0, [12047] = 100.0, [12048] = 100.0, [12050] = 100.0, [12051] = 100.0, [12052] = 100.0, [12053] = 100.0, [12122] = 100.0, [12127] = 100.0 }, o = "questie" }
  t[18239] = { name = { es = "Patrón: guantes sombradermos", en = "Pattern: Shadowskin Gloves" }, vendor = { 2699 }, o = "questie" }
  t[18240] = { name = { es = "Tanino ogro", en = "Ogre Tannin" }, obj = { 179499, 179501 }, o = "questie" }
  t[18250] = { name = { es = "Llave de los grilletes de Gordok", en = "Gordok Shackle Key" }, drop = { 14351, 14325, 14326, 14321, 14323, 11448, 11450, 11441, 11445, 11444 }, pct = { [14351] = 46.6, [14325] = 14.7, [14326] = 14.2, [14321] = 13.5, [14323] = 13.4, [11448] = 7.0, [11450] = 6.7, [11441] = 6.6, [11445] = 6.5, [11444] = 6.3 }, o = "questie" }
  t[18251] = { name = { es = "Complemento para armadura del Núcleo", en = "Core Armor Kit" }, o = "questie" }
  t[18255] = { name = { es = "Tubérculo runtún", en = "Runn Tum Tuber" }, drop = { 7549, 11441, 11444, 11448, 11451, 11452, 11453, 11454, 11455, 11456, 11457, 11461, 11462, 11464, 13021 }, obj = { 179528 }, o = "questie" }
  t[18256] = { name = { es = "Vial imbuida", en = "Imbued Vial" }, vendor = { 844, 958, 983, 989, 1148, 1257, 1286, 1313, 1453, 2225, 2380, 2480, 2481, 2810, 2812 }, o = "questie" }
  t[18261] = { name = { es = "Libro sobre Conjuros", en = "Book of Incantations" }, drop = { 14354 }, pct = { [14354] = 100.0 }, o = "questie" }
  t[18262] = { name = { es = "Piedra de afilar elemental", en = "Elemental Sharpening Stone" }, o = "questie" }
  t[18267] = { name = { es = "Receta: sorpresa de tubérculo runtún", en = "Recipe: Runn Tum Tuber Surprise" }, drop = { 14354 }, o = "questie" }
  t[18299] = { name = { es = "Esencia de Hidromilecio", en = "Hydrospawn Essence" }, drop = { 13280 }, pct = { [13280] = 100.0 }, o = "questie" }
  t[18332] = { name = { es = "Tratado sobre Rapidez", en = "Libram of Rapidity" }, drop = { 13021, 11461, 11465, 11462, 11464, 11451, 11455, 11454, 13196, 11469, 11456, 13285, 13197, 11457, 11452 }, pct = { [13021] = 3.4, [11461] = 3.2, [11465] = 3.1, [11462] = 3.1, [11464] = 2.9, [11451] = 2.2, [11455] = 2.0, [11454] = 2.0, [13196] = 1.9, [11469] = 1.9, [11456] = 1.9, [13285] = 1.8, [13197] = 1.6, [11457] = 1.5, [11452] = 1.3 }, o = "questie" }
  t[18333] = { name = { es = "Tratado sobre Enfoque", en = "Libram of Focus" }, drop = { 11459, 11469, 11470, 11475, 11473, 11471, 11484, 14399, 11472, 13021, 11483, 11480, 14351, 14303, 11458 }, pct = { [11459] = 2.8, [11469] = 2.1, [11470] = 2.1, [11475] = 2.1, [11473] = 2.0, [11471] = 1.9, [11484] = 1.7, [14399] = 1.6, [11472] = 1.6, [13021] = 1.6, [11483] = 1.5, [11480] = 1.5, [14351] = 1.5, [14303] = 1.4, [11458] = 1.4 }, o = "questie" }
  t[18334] = { name = { es = "Tratado sobre Protección", en = "Libram of Protection" }, drop = { 11450, 11448, 11445, 14351, 11441, 11444, 11459, 11470, 11473, 11475, 11469, 11471, 11472, 14322, 14399 }, pct = { [11450] = 2.2, [11448] = 2.2, [11445] = 2.2, [14351] = 2.0, [11441] = 2.0, [11444] = 1.7, [11459] = 1.3, [11470] = 1.2, [11473] = 1.2, [11475] = 1.0, [11469] = 1.0, [11471] = 0.8, [11472] = 0.8, [14322] = 0.8, [14399] = 0.8 }, o = "questie" }
  t[18335] = { name = { es = "Diamante negro prístino", en = "Pristine Black Diamond" }, drop = { 14690, 13146, 12457, 12459, 14695, 12396, 1836, 11388, 10762, 13996, 10316, 12157, 9819, 8716, 10319 }, pct = { [14690] = 11.1, [13146] = 8.3, [12457] = 1.3, [12459] = 1.0, [14695] = 0.8, [12396] = 0.8, [1836] = 0.8, [11388] = 0.8, [10762] = 0.8, [13996] = 0.8, [10316] = 0.7, [12157] = 0.7, [9819] = 0.6, [8716] = 0.6, [10319] = 0.6 }, o = "questie" }
  t[18336] = { name = { es = "Guante del Poderío de Gordok", en = "Gauntlet of Gordok Might" }, obj = { 179545 }, o = "questie" }
  t[18412] = { name = { es = "Fragmento del Núcleo", en = "Core Fragment" }, obj = { 179553 }, o = "questie" }
  t[18414] = { name = { es = "Patrón: cinturón del archimago", en = "Pattern: Belt of the Archmage" }, drop = { 417, 11448, 11450 }, obj = { 179501 }, o = "questie" }
  t[18415] = { name = { es = "Patrón: guantes de tela de inferi", en = "Pattern: Felcloth Gloves" }, drop = { 11450 }, obj = { 179501 }, o = "questie" }
  t[18416] = { name = { es = "Patrón: guantes inferno", en = "Pattern: Inferno Gloves" }, drop = { 417, 11448, 11450 }, obj = { 179501 }, o = "questie" }
  t[18417] = { name = { es = "Patrón: guantes de tela lunar", en = "Pattern: Mooncloth Gloves" }, drop = { 14351 }, obj = { 179501 }, o = "questie" }
  t[18418] = { name = { es = "Patrón: capa de Protección", en = "Pattern: Cloak of Warding" }, drop = { 417, 11448, 11450 }, obj = { 179501 }, o = "questie" }
  t[18426] = { name = { es = "Tela de araña de Lethtendris", en = "Lethtendris's Web" }, drop = { 14327 }, pct = { [14327] = 100.0 }, o = "questie" }
  t[18487] = { name = { es = "Patrón: toga de tela lunar", en = "Pattern: Mooncloth Robe" }, vendor = { 14371 }, o = "questie" }
  t[18512] = { name = { es = "Ácido de larval", en = "Larval Acid" }, drop = { 8603, 8605, 15333 }, o = "questie" }
  t[18514] = { name = { es = "Patrón: faja de Perspicacia", en = "Pattern: Girdle of Insight" }, drop = { 417, 11448 }, obj = { 179501 }, o = "questie" }
  t[18515] = { name = { es = "Patrón: botas de mangosta", en = "Pattern: Mongoose Boots" }, obj = { 179501 }, o = "questie" }
  t[18516] = { name = { es = "Patrón: brazales de Vuelo veloz", en = "Pattern: Swift Flight Bracers" }, drop = { 417, 11448, 11450, 14351 }, obj = { 179501 }, o = "questie" }
  t[18517] = { name = { es = "Patrón: capa cromática", en = "Pattern: Chromatic Cloak" }, drop = { 417 }, obj = { 179501 }, o = "questie" }
  t[18518] = { name = { es = "Patrón: pellejo de las fieras", en = "Pattern: Hide of the Wild" }, drop = { 417, 11448 }, obj = { 179501 }, o = "questie" }
  t[18519] = { name = { es = "Patrón: capa ondeante", en = "Pattern: Shifting Cloak" }, drop = { 417 }, obj = { 179501 }, o = "questie" }
  t[18562] = { name = { es = "Mena de elementium", en = "Elementium Ore" }, drop = { 13996 }, pct = { [13996] = 33.4 }, o = "questie" }
  t[18563] = { name = { es = "Brazales del Hijo del Viento", en = "Bindings of the Windseeker" }, drop = { 12056 }, pct = { [12056] = 4.3 }, o = "questie" }
  t[18564] = { name = { es = "Ataduras del Hijo del Viento", en = "Bindings of the Windseeker" }, drop = { 12057 }, pct = { [12057] = 4.1 }, o = "questie" }
  t[18567] = { name = { es = "Flujo elemental", en = "Elemental Flux" }, vendor = { 790, 1690, 2844, 2847, 2999, 3343, 3356, 3477, 4257, 4259, 4597, 5411, 5512, 6300, 8161 }, o = "questie" }
  t[18590] = { name = { es = "Sangre de bestia enfurecida", en = "Raging Beast's Blood" }, drop = { 7450, 7451, 7452, 7453, 7454 }, pct = { [7450] = 35.0, [7451] = 35.0, [7452] = 35.0, [7453] = 35.0, [7454] = 35.0 }, o = "questie" }
  t[18603] = { name = { es = "Sangre de sátiro", en = "Satyr Blood" }, drop = { 11451, 11452, 11453, 11454, 11455, 11456, 11457 }, pct = { [11451] = 80.0, [11452] = 80.0, [11453] = 80.0, [11454] = 80.0, [11455] = 80.0, [11456] = 80.0, [11457] = 80.0 }, o = "questie" }
  t[18604] = { name = { es = "Lágrimas de los Hederine", en = "Tears of the Hederine" }, drop = { 7461, 7462, 7463, 232075, 238126 }, pct = { [7461] = 80.0, [7462] = 80.0, [7463] = 80.0 }, o = "questie" }
  t[18605] = { name = { es = "Guardia apocalíptico encarcelado", en = "Imprisoned Doomguard" }, obj = { 179644 }, o = "questie" }
  t[18622] = { name = { es = "Esencia de inferi impecable (Jaedenar)", en = "Flawless Fel Essence (Jaedenar)" }, drop = { 9862, 232959 }, pct = { [9862] = 75.0 }, o = "questie" }
  t[18623] = { name = { es = "Esencia de inferi impecable (Portal oscuro)", en = "Flawless Fel Essence (Dark Portal)" }, drop = { 6011 }, pct = { [6011] = 75.0 }, o = "questie" }
  t[18624] = { name = { es = "Esencia de inferi impecable (Azshara)", en = "Flawless Fel Essence (Azshara)" }, drop = { 6200, 6201, 6202, 236867, 236874, 236876, 244129 }, pct = { [6200] = 75.0, [6201] = 75.0, [6202] = 75.0 }, o = "questie" }
  t[18625] = { name = { es = "Núcleo infernal de Kroshius", en = "Kroshius' Infernal Core" }, drop = { 14467 }, pct = { [14467] = 100.0 }, o = "questie" }
  t[18631] = { name = { es = "Transformador de veraplata", en = "Truesilver Transformer" }, drop = { 8898, 9096, 10319, 10398, 10419, 11448, 11456 }, o = "questie" }
  t[18642] = { name = { es = "Autógrafo de Jaina", en = "Jaina's Autograph" }, drop = { 4968 }, o = "questie" }
  t[18643] = { name = { es = "Marca de la pezuña de Cairne", en = "Cairne's Hoofprint" }, drop = { 3057 }, o = "questie" }
  t[18647] = { name = { es = "Esquema: fuego artificial rojo", en = "Schematic: Red Firework" }, vendor = { 3413 }, o = "questie" }
  t[18648] = { name = { es = "Esquema: fuego artificial verde", en = "Schematic: Green Firework" }, vendor = { 2838, 3495 }, o = "questie" }
  t[18649] = { name = { es = "Esquema: fuego artificial azul", en = "Schematic: Blue Firework" }, vendor = { 1304, 5175 }, o = "questie" }
  t[18650] = { name = { es = "Esquema: dinamita EZ-Thro 2", en = "Schematic: EZ-Thro Dynamite II" }, vendor = { 8131, 260566 }, o = "questie" }
  t[18651] = { name = { es = "Esquema: transformador de veraplata", en = "Schematic: Truesilver Transformer" }, vendor = { 2685 }, o = "questie" }
  t[18652] = { name = { es = "Esquema: refractor de hielo Girohielo", en = "Schematic: Gyrofreeze Ice Reflector" }, vendor = { 11185 }, o = "questie" }
  t[18653] = { name = { es = "Esquema: pinzas de batería goblin XL", en = "Schematic: Goblin Jumper Cables XL" }, drop = { 9499 }, o = "questie" }
  t[18654] = { name = { es = "Esquema: Roboalarma gnómico", en = "Schematic: Gnomish Alarm-O-Bot" }, drop = { 8920 }, o = "questie" }
  t[18656] = { name = { es = "Esquema: carga de seforio potente", en = "Schematic: Powerful Seaforium Charge" }, vendor = { 11185 }, o = "questie" }
  t[18657] = { name = { es = "Esquema: refractor de llamas hiperradiante", en = "Schematic: Hyper-Radiant Flame Reflector" }, drop = { 10264 }, o = "questie" }
  t[18658] = { name = { es = "Esquema: reflector de sombras ultra-flash", en = "Schematic: Ultra-Flash Shadow Reflector" }, drop = { 10426 }, o = "questie" }
  t[18661] = { name = { es = "Esquema: amplificador de mundo", en = "Schematic: World Enlarger" }, drop = { 8920 }, o = "questie" }
  t[18662] = { name = { es = "Bola de cuero pesado", en = "Heavy Leather Ball" }, vendor = { 14860 }, o = "questie" }
  t[18687] = { name = { es = "Polvo estelar xorotiano", en = "Xorothian Stardust" }, vendor = { 14522 }, o = "questie" }
  t[18704] = { name = { es = "Tendón de dragón azul maduro", en = "Mature Blue Dragon Sinew" }, drop = { 6109, 10663, 7437, 7435, 7436, 10664, 10196 }, pct = { [6109] = 86.5, [10663] = 0.7, [7437] = 0.5, [7435] = 0.5, [7436] = 0.4, [10664] = 0.1 }, o = "questie" }
  t[18705] = { name = { es = "Tendón de dragón negro maduro", en = "Mature Black Dragon Sinew" }, drop = { 10184 }, pct = { [10184] = 43.6 }, o = "questie" }
  t[18706] = { name = { es = "Maestro de arena", en = "Arena Master" }, obj = { 179697 }, o = "questie" }
  t[18719] = { name = { es = "El corazón del traidor", en = "The Traitor's Heart" }, drop = { 14523 }, pct = { [14523] = 100.0 }, o = "questie" }
  t[18731] = { name = { es = "Patrón: bola de cuero pesado", en = "Pattern: Heavy Leather Ball" }, vendor = { 3366, 5128 }, o = "questie" }
  t[18792] = { name = { es = "Gualdrapa de arcanita bendita", en = "Blessed Arcanite Barding" }, drop = { 10488, 11458 }, pct = { [10488] = 100.0, [11458] = 100.0 }, o = "questie" }
  t[18880] = { name = { es = "Cabeza de Atracoscuro", en = "Darkreaver's Head" }, drop = { 14516 }, pct = { [14516] = 100.0 }, o = "questie" }
  t[18922] = { name = { es = "Diseños secretos: flujo ígneo", en = "Secret Plans: Fiery Flux" }, obj = { 179826 }, o = "questie" }
  t[18944] = { name = { es = "Escama de incendosaurio", en = "Incendosaur Scale" }, drop = { 9318 }, pct = { [9318] = 97.8 }, o = "questie" }
  t[18945] = { name = { es = "Residuo Hierro Negro", en = "Dark Iron Residue" }, drop = { 9547, 9545, 8915, 8913, 8916, 8902, 8904, 8900, 8897, 8896, 8920, 9398, 8912, 8914, 9445 }, pct = { [9547] = 38.7, [9545] = 38.2, [8915] = 36.2, [8913] = 36.2, [8916] = 35.6, [8902] = 35.5, [8904] = 35.1, [8900] = 34.7, [8897] = 34.1, [8896] = 33.6, [8920] = 33.3, [9398] = 31.5, [8912] = 28.1, [8914] = 27.6, [9445] = 26.8 }, o = "questie" }
  t[18946] = { name = { es = "Cabeza del sobrestante Maltorius", en = "Head of Overseer Maltorius" }, drop = { 14621 }, pct = { [14621] = 100.0 }, o = "questie" }
  t[18947] = { name = { es = "Pellejo de yeti de Cicatriz de ira", en = "Rage Scar Yeti Hide" }, drop = { 7848, 5296, 5297, 5299 }, pct = { [7848] = 100.0, [5296] = 70.0, [5297] = 70.0, [5299] = 70.0 }, o = "questie" }
  t[18949] = { name = { es = "Patrón: brazales barbáricos", en = "Pattern: Barbaric Bracers" }, vendor = { 4225, 4589 }, o = "questie" }
  t[18952] = { name = { es = "Cabeza de Simone", en = "Simone's Head" }, drop = { 14533, 14527 }, pct = { [14533] = 100.0, [14527] = 89.8 }, o = "questie" }
  t[18953] = { name = { es = "Cabeza de Klinfran", en = "Klinfran's Head" }, drop = { 14534, 14529 }, pct = { [14534] = 100.0, [14529] = 88.9 }, o = "questie" }
  t[18954] = { name = { es = "Cabeza de Solenor", en = "Solenor's Head" }, drop = { 14530, 14536 }, pct = { [14530] = 100.0, [14536] = 84.9 }, o = "questie" }
  t[18955] = { name = { es = "Cabeza de Artorius", en = "Artorius's Head" }, drop = { 14535, 14531 }, pct = { [14535] = 100.0, [14531] = 90.9 }, o = "questie" }
  t[18956] = { name = { es = "Resíduo de reducción", en = "Miniaturization Residue" }, drop = { 5357, 5358, 5359, 5360, 5361, 14603, 14604, 14638, 14639, 14640 }, pct = { [5357] = 100.0, [5358] = 100.0, [5359] = 100.0, [5360] = 100.0, [5361] = 100.0, [14603] = 100.0, [14604] = 100.0, [14638] = 100.0, [14639] = 100.0, [14640] = 100.0 }, o = "questie" }
  t[18958] = { name = { es = "Núcleo elemental de Agua", en = "Water Elemental Core" }, drop = { 5461, 5462 }, pct = { [5461] = 50.0, [5462] = 50.0 }, o = "questie" }
  t[18959] = { name = { es = "Tobera de herrería", en = "Smithing Tuyere" }, drop = { 5840 }, pct = { [5840] = 10.0 }, o = "questie" }
  t[18960] = { name = { es = "Telescopio de vigía", en = "Lookout's Spyglass" }, drop = { 8566 }, pct = { [8566] = 10.0 }, o = "questie" }
  t[18961] = { name = { es = "Caparazón Zukk'ash", en = "Zukk'ash Carapace" }, drop = { 5244, 5245, 5246, 5247, 14661 }, pct = { [5244] = 100.0, [5245] = 100.0, [5246] = 100.0, [5247] = 100.0, [14661] = 100.0 }, o = "questie" }
  t[18962] = { name = { es = "Glándulas de Aguijolatigador", en = "Stinglasher's Glands" }, drop = { 14661 }, pct = { [14661] = 100.0 }, o = "questie" }
  t[18984] = { name = { es = "Desgarrador dimensional: Vista Eterna", en = "Dimensional Ripper - Everlook" }, o = "questie" }
  t[18986] = { name = { es = "Transportador ultraseguro: Gadgetzan", en = "Ultrasafe Transporter: Gadgetzan" }, o = "questie" }
  t[19017] = { name = { es = "Esencia del Señor del Fuego", en = "Essence of the Firelord" }, drop = { 11502, 229840, 230949 }, pct = { [11502] = 100.0 }, o = "questie" }
  t[19023] = { name = { es = "Cebo más preciado de Katoom", en = "Katoom's Best Lure" }, drop = { 7977 }, pct = { [7977] = 100.0 }, o = "questie" }
  t[19025] = { name = { es = "Penacho de Señor del Cielo", en = "Skylord Plume" }, drop = { 2659 }, pct = { [2659] = 100.0 }, o = "questie" }
  t[19027] = { name = { es = "Esquema: fuego artificial con forma de serpiente", en = "Schematic: Snake Burst Firework" }, vendor = { 14637 }, o = "questie" }
  t[19033] = { name = { es = "Herramientas perdidas de Esco", en = "Slagtree's Lost Tools" }, obj = { 179908 }, o = "questie" }
  t[19034] = { name = { es = "Almuerzo de Lard", en = "Lard's Lunch" }, drop = { 14748 }, pct = { [14748] = 100.0 }, obj = { 179910 }, o = "questie" }
  t[19064] = { name = { es = "Llave de grillete", en = "Shackle Key" }, drop = { 10802 }, pct = { [10802] = 100.0 }, o = "questie" }
  t[19069] = { name = { es = "Calavera del cazador Malkhor", en = "Huntsman Malkhor's Skull" }, obj = { 179915 }, o = "questie" }
  t[19070] = { name = { es = "Huesos del cazador Malkhor", en = "Huntsman Malkhor's Bones" }, obj = { 179914 }, o = "questie" }
  t[19071] = { name = { es = "Vasija de sangre corrupta", en = "Vessel of Tainted Blood" }, obj = { 179922 }, o = "questie" }
  t[19202] = { name = { es = "Patrón: cinturón Fauces de Madera pesado", en = "Pattern: Heavy Timbermaw Belt" }, vendor = { 11557 }, o = "questie" }
  t[19203] = { name = { es = "Diseño: faja del Alba", en = "Plans: Girdle of the Dawn" }, vendor = { 10856, 10857, 11536 }, o = "questie" }
  t[19204] = { name = { es = "Patrón: botas Fauces de Madera pesadas", en = "Pattern: Heavy Timbermaw Boots" }, vendor = { 11557 }, o = "questie" }
  t[19205] = { name = { es = "Diseño: guantes del Alba", en = "Plans: Gloves of the Dawn" }, vendor = { 10856, 10857, 11536 }, o = "questie" }
  t[19206] = { name = { es = "Diseño: yelmo Hierro Negro", en = "Plans: Dark Iron Helm" }, vendor = { 12944 }, o = "questie" }
  t[19207] = { name = { es = "Diseño: guanteletes Hierro Negro", en = "Plans: Dark Iron Gauntlets" }, vendor = { 12944 }, o = "questie" }
  t[19208] = { name = { es = "Diseño: amnistía negra", en = "Plans: Black Amnesty" }, vendor = { 12944 }, o = "questie" }
  t[19209] = { name = { es = "Diseño: Furianegra", en = "Plans: Blackfury" }, vendor = { 12944 }, o = "questie" }
  t[19215] = { name = { es = "Patrón: sabiduría de los Fauces de Madera", en = "Pattern: Wisdom of the Timbermaw" }, vendor = { 11557 }, o = "questie" }
  t[19216] = { name = { es = "Patrón: botas Argenta", en = "Pattern: Argent Boots" }, vendor = { 10856, 10857, 11536 }, o = "questie" }
  t[19217] = { name = { es = "Patrón: sobrehombros Argenta", en = "Pattern: Argent Shoulders" }, vendor = { 10856, 10857, 11536 }, o = "questie" }
  t[19218] = { name = { es = "Patrón: manto de los Fauces de Madera", en = "Pattern: Mantle of the Timbermaw" }, vendor = { 11557 }, o = "questie" }
  t[19219] = { name = { es = "Patrón: toga Bengala del Núcleo", en = "Pattern: Flarecore Robe" }, vendor = { 12944 }, o = "questie" }
  t[19220] = { name = { es = "Patrón: leotardos Bengala del Núcleo", en = "Pattern: Flarecore Leggings" }, vendor = { 12944 }, o = "questie" }
  t[19326] = { name = { es = "Patrón: poderío de los Fauces de Madera", en = "Pattern: Might of the Timbermaw" }, vendor = { 11557 }, o = "questie" }
  t[19327] = { name = { es = "Patrón: camorristas Fauces de Madera", en = "Pattern: Timbermaw Brawlers" }, vendor = { 11557 }, o = "questie" }
  t[19328] = { name = { es = "Patrón: botines del Alba", en = "Pattern: Dawn Treaders" }, vendor = { 10856, 10857, 11536 }, o = "questie" }
  t[19329] = { name = { es = "Patrón: manto del Alba dorado", en = "Pattern: Golden Mantle of the Dawn" }, vendor = { 10856, 10857, 11536 }, o = "questie" }
  t[19330] = { name = { es = "Patrón: cinturón de lava", en = "Pattern: Lava Belt" }, vendor = { 12944 }, o = "questie" }
  t[19331] = { name = { es = "Patrón: guanteletes cromáticos", en = "Pattern: Chromatic Gauntlets" }, vendor = { 12944 }, o = "questie" }
  t[19332] = { name = { es = "Patrón: cinturón del can del Núcleo", en = "Pattern: Corehound Belt" }, vendor = { 12944 }, o = "questie" }
  t[19333] = { name = { es = "Patrón: cinturón de arrabio", en = "Pattern: Molten Belt" }, vendor = { 12944 }, o = "questie" }
  t[19441] = { name = { es = "Glándula de veneno enorme", en = "Huge Venom Sac" }, drop = { 1821, 1824, 5988, 8301, 8555, 8556, 8557, 8558, 8926, 9691, 9695, 9698, 9701, 10374, 10412 }, o = "questie" }
  t[19442] = { name = { es = "Fórmula: antídoto potente", en = "Formula: Powerful Anti-Venom" }, vendor = { 10856, 10857, 11536 }, o = "questie" }
  t[19444] = { name = { es = "Fórmula: encantar arma: fuerza", en = "Formula: Enchant Weapon - Strength" }, vendor = { 12944 }, o = "questie" }
  t[19445] = { name = { es = "Fórmula: encantar arma: agilidad", en = "Formula: Enchant Weapon - Agility" }, vendor = { 11557 }, o = "questie" }
  t[19446] = { name = { es = "Fórmula: encantar brazal: regeneración de maná", en = "Formula: Enchant Bracer - Mana Regeneration" }, vendor = { 10856, 10857, 11536 }, o = "questie" }
  t[19447] = { name = { es = "Fórmula: encantar brazal: curación", en = "Formula: Enchant Bracer - Healing" }, vendor = { 10856, 10857, 11536 }, o = "questie" }
  t[19448] = { name = { es = "Fórmula: encantar arma: espíritu poderoso", en = "Formula: Enchant Weapon - Mighty Spirit" }, vendor = { 12944 }, o = "questie" }
  t[19449] = { name = { es = "Fórmula: encantar arma: intelecto poderoso", en = "Formula: Enchant Weapon - Mighty Intellect" }, vendor = { 12944 }, o = "questie" }
  t[19698] = { name = { es = "Moneda Zulian", en = "Zulian Coin" }, drop = { 11388, 11352, 11338, 11391, 14883, 11350, 11353, 11339, 11831, 11830, 11340, 14882, 11356, 14750, 11351 }, pct = { [11388] = 5.8, [11352] = 5.8, [11338] = 5.7, [11391] = 5.7, [14883] = 5.4, [11350] = 5.4, [11353] = 5.3, [11339] = 5.3, [11831] = 5.2, [11830] = 5.2, [11340] = 5.2, [14882] = 5.2, [11356] = 5.2, [14750] = 5.1, [11351] = 5.1 }, o = "questie" }
  t[19699] = { name = { es = "Moneda Razzashi", en = "Razzashi Coin" }, drop = { 11352, 11391, 11388, 11339, 14883, 11351, 11353, 11340, 11350, 11830, 11356, 14750, 11831, 14825, 11338 }, pct = { [11352] = 5.8, [11391] = 5.7, [11388] = 5.6, [11339] = 5.4, [14883] = 5.3, [11351] = 5.3, [11353] = 5.3, [11340] = 5.3, [11350] = 5.3, [11830] = 5.2, [11356] = 5.1, [14750] = 5.0, [11831] = 5.0, [14825] = 5.0, [11338] = 5.0 }, o = "questie" }
  t[19700] = { name = { es = "Moneda Hakkari", en = "Hakkari Coin" }, drop = { 11388, 11831, 11391, 11352, 11350, 11351, 14883, 14882, 11353, 14750, 11830, 11338, 11387, 11356, 14825 }, pct = { [11388] = 6.6, [11831] = 5.8, [11391] = 5.7, [11352] = 5.6, [11350] = 5.4, [11351] = 5.3, [14883] = 5.3, [14882] = 5.3, [11353] = 5.3, [14750] = 5.2, [11830] = 5.1, [11338] = 5.1, [11387] = 5.1, [11356] = 5.0, [14825] = 4.9 }, o = "questie" }
  t[19701] = { name = { es = "Moneda Gurubashi", en = "Gurubashi Coin" }, drop = { 11352, 11388, 11391, 11351, 11353, 11387, 14883, 11356, 11350, 11338, 11339, 11830, 14882, 14750, 11372 }, pct = { [11352] = 5.9, [11388] = 5.7, [11391] = 5.5, [11351] = 5.5, [11353] = 5.5, [11387] = 5.4, [14883] = 5.3, [11356] = 5.3, [11350] = 5.3, [11338] = 5.3, [11339] = 5.2, [11830] = 5.1, [14882] = 5.0, [14750] = 5.0, [11372] = 4.9 }, o = "questie" }
  t[19702] = { name = { es = "Moneda Vilrama", en = "Vilebranch Coin" }, drop = { 11388, 11391, 11352, 11350, 11353, 11830, 11339, 11356, 11340, 11387, 14883, 14882, 14750, 11338, 14825 }, pct = { [11388] = 6.3, [11391] = 6.0, [11352] = 5.7, [11350] = 5.4, [11353] = 5.4, [11830] = 5.2, [11339] = 5.2, [11356] = 5.2, [11340] = 5.1, [11387] = 5.1, [14883] = 5.1, [14882] = 5.0, [14750] = 5.0, [11338] = 5.0, [14825] = 4.9 }, o = "questie" }
  t[19703] = { name = { es = "Moneda Secacorteza", en = "Witherbark Coin" }, drop = { 11391, 11352, 11350, 11387, 11830, 14883, 11356, 11831, 11353, 11338, 11388, 11339, 11351, 14750, 14882 }, pct = { [11391] = 6.4, [11352] = 6.0, [11350] = 5.4, [11387] = 5.3, [11830] = 5.3, [14883] = 5.2, [11356] = 5.1, [11831] = 5.1, [11353] = 5.1, [11338] = 5.1, [11388] = 5.1, [11339] = 5.1, [11351] = 5.0, [14750] = 4.9, [14882] = 4.9 }, o = "questie" }
  t[19704] = { name = { es = "Moneda Furiarena", en = "Sandfury Coin" }, drop = { 11391, 11350, 11338, 11388, 11352, 11387, 14883, 11351, 11339, 11830, 11353, 14750, 11831, 11340, 14882 }, pct = { [11391] = 5.8, [11350] = 5.8, [11338] = 5.7, [11388] = 5.7, [11352] = 5.5, [11387] = 5.4, [14883] = 5.4, [11351] = 5.3, [11339] = 5.3, [11830] = 5.3, [11353] = 5.2, [14750] = 5.2, [11831] = 5.2, [11340] = 5.2, [14882] = 5.1 }, o = "questie" }
  t[19705] = { name = { es = "Moneda Machacacráneos", en = "Skullsplitter Coin" }, drop = { 11391, 11352, 11351, 11339, 11350, 11353, 11340, 11356, 11831, 11830, 14883, 11388, 11338, 14750, 14882 }, pct = { [11391] = 6.3, [11352] = 5.6, [11351] = 5.5, [11339] = 5.4, [11350] = 5.4, [11353] = 5.3, [11340] = 5.3, [11356] = 5.2, [11831] = 5.2, [11830] = 5.2, [14883] = 5.1, [11388] = 5.0, [11338] = 5.0, [14750] = 5.0, [14882] = 4.9 }, o = "questie" }
  t[19706] = { name = { es = "Moneda Sangrapellejo", en = "Bloodscalp Coin" }, drop = { 11388, 11352, 11350, 11338, 11356, 11831, 11339, 11353, 11351, 11830, 14882, 11391, 14883, 11340, 11357 }, pct = { [11388] = 7.6, [11352] = 5.6, [11350] = 5.5, [11338] = 5.5, [11356] = 5.3, [11831] = 5.3, [11339] = 5.3, [11353] = 5.3, [11351] = 5.2, [11830] = 5.2, [14882] = 5.1, [11391] = 5.1, [14883] = 5.1, [11340] = 5.0, [11357] = 5.0 }, o = "questie" }
  t[19716] = { name = { es = "Ataduras Hakkari primigenias", en = "Primal Hakkari Bindings" }, drop = { 14517, 14507, 14509, 14515, 14510, 11382, 11380 }, pct = { [14517] = 18.9, [14507] = 18.5, [14509] = 9.7, [14515] = 9.2, [14510] = 9.1, [11382] = 3.9, [11380] = 3.6 }, o = "questie" }
  t[19717] = { name = { es = "Cabestrillo Hakkari primigenio", en = "Primal Hakkari Armsplint" }, drop = { 14517, 14507, 14509, 14510, 14515, 11380, 11382 }, pct = { [14517] = 19.3, [14507] = 18.8, [14509] = 9.5, [14510] = 9.5, [14515] = 9.3, [11380] = 4.2, [11382] = 3.8 }, o = "questie" }
  t[19718] = { name = { es = "Puntal Hakkari primigenio", en = "Primal Hakkari Stanchion" }, drop = { 14507, 14517, 14510, 14509, 14515, 11382, 11380 }, pct = { [14507] = 19.1, [14517] = 18.3, [14510] = 9.4, [14509] = 9.0, [14515] = 8.8, [11382] = 4.0, [11380] = 3.7 }, o = "questie" }
  t[19719] = { name = { es = "Faja Hakkari primigenia", en = "Primal Hakkari Girdle" }, drop = { 14515, 14510, 14509, 14517, 11380, 11382, 14507 }, pct = { [14515] = 18.7, [14510] = 18.7, [14509] = 18.4, [14517] = 9.8, [11380] = 9.6, [11382] = 9.5, [14507] = 9.4 }, o = "questie" }
  t[19720] = { name = { es = "Fajín Hakkari primigenio", en = "Primal Hakkari Sash" }, drop = { 14509, 14515, 14510, 11380, 14517, 11382, 14507 }, pct = { [14509] = 18.7, [14515] = 18.6, [14510] = 18.5, [11380] = 9.9, [14517] = 9.6, [11382] = 9.4, [14507] = 9.1 }, o = "questie" }
  t[19721] = { name = { es = "Chal Hakkari primigenio", en = "Primal Hakkari Shawl" }, drop = { 14510, 14509, 14515, 11380, 11382, 14517, 14507 }, pct = { [14510] = 19.4, [14509] = 19.2, [14515] = 18.8, [11380] = 9.7, [11382] = 9.6, [14517] = 9.0, [14507] = 8.9 }, o = "questie" }
  t[19722] = { name = { es = "Tabardo Hakkari primigenio", en = "Primal Hakkari Tabard" }, drop = { 11382, 11380, 14507, 14510, 14517, 14509, 14515 }, pct = { [11382] = 18.6, [11380] = 18.5, [14507] = 3.9, [14510] = 3.9, [14517] = 3.9, [14509] = 3.9, [14515] = 3.5 }, o = "questie" }
  t[19723] = { name = { es = "Casaca Hakkari primigenia", en = "Primal Hakkari Kossack" }, drop = { 11380, 11382, 14517, 14510, 14507, 14515, 14509 }, pct = { [11380] = 18.6, [11382] = 18.6, [14517] = 4.0, [14510] = 3.9, [14507] = 3.8, [14515] = 3.8, [14509] = 3.8 }, o = "questie" }
  t[19724] = { name = { es = "Égida Hakkari primigenia", en = "Primal Hakkari Aegis" }, drop = { 11380, 11382, 14510, 14515, 14509, 14507, 14517 }, pct = { [11380] = 19.3, [11382] = 18.4, [14510] = 3.9, [14515] = 3.9, [14509] = 3.8, [14507] = 3.6, [14517] = 3.5 }, o = "questie" }
  t[19726] = { name = { es = "Vid de sangre", en = "Bloodvine" }, drop = { 11338, 11339, 11340, 11350, 11351, 11352, 11353, 11356, 11360, 11361, 11368, 11370, 11371, 11372, 11387 }, obj = { 180164, 180165, 180166, 180167, 180168 }, o = "questie" }
  t[19764] = { name = { es = "Patrón: jubón Vid de sangre", en = "Pattern: Bloodvine Vest" }, vendor = { 14921 }, o = "questie" }
  t[19765] = { name = { es = "Patrón: leotardos Vid de sangre", en = "Pattern: Bloodvine Leggings" }, vendor = { 14921 }, o = "questie" }
  t[19766] = { name = { es = "Patrón: botas Vid de sangre", en = "Pattern: Bloodvine Boots" }, vendor = { 14921 }, o = "questie" }
  t[19767] = { name = { es = "Cuero de murciélago primigenio", en = "Primal Bat Leather" }, drop = { 14517 }, o = "questie" }
  t[19768] = { name = { es = "Cuero de tigre primigenio", en = "Primal Tiger Leather" }, drop = { 14509 }, o = "questie" }
  t[19769] = { name = { es = "Patrón: chaleco de piel de murciélago primigenio", en = "Pattern: Primal Batskin Jerkin" }, vendor = { 14921 }, o = "questie" }
  t[19770] = { name = { es = "Patrón: guantes de piel de murciélago primigenio", en = "Pattern: Primal Batskin Gloves" }, vendor = { 14921 }, o = "questie" }
  t[19771] = { name = { es = "Patrón: brazales de piel de murciélago primigenio", en = "Pattern: Primal Batskin Bracers" }, vendor = { 14921 }, o = "questie" }
  t[19772] = { name = { es = "Patrón: peto de tigre de sangre", en = "Pattern: Blood Tiger Breastplate" }, vendor = { 14921 }, o = "questie" }
  t[19773] = { name = { es = "Patrón: hombreras de tigre de sangre", en = "Pattern: Blood Tiger Shoulders" }, vendor = { 14921 }, o = "questie" }
  t[19774] = { name = { es = "Almarita", en = "Souldarite" }, drop = { 11339, 11350, 11351, 11352, 11353, 11356, 11360, 11361, 11368, 11372, 11831, 14750, 14821, 14825, 14882 }, obj = { 180215 }, o = "questie" }
  t[19775] = { name = { es = "Bolsa azur sellada", en = "Sealed Azure Bag" }, drop = { 6188, 237736 }, pct = { [6188] = 3.7 }, o = "questie" }
  t[19776] = { name = { es = "Diseño: peto alma de sangre", en = "Plans: Bloodsoul Breastplate" }, vendor = { 14921 }, o = "questie" }
  t[19777] = { name = { es = "Diseño: hombreras alma de sangre", en = "Plans: Bloodsoul Shoulders" }, vendor = { 14921 }, o = "questie" }
  t[19778] = { name = { es = "Diseño: guanteletes alma de sangre", en = "Plans: Bloodsoul Gauntlets" }, vendor = { 14921 }, o = "questie" }
  t[19779] = { name = { es = "Diseño: peto Almanegra", en = "Plans: Darksoul Breastplate" }, vendor = { 14921 }, o = "questie" }
  t[19780] = { name = { es = "Diseño: leotardos Almanegra", en = "Plans: Darksoul Leggings" }, vendor = { 14921 }, o = "questie" }
  t[19781] = { name = { es = "Diseño: hombreras Almanegra", en = "Plans: Darksoul Shoulders" }, vendor = { 14921 }, o = "questie" }
  t[19813] = { name = { es = "Muñeco de vudú perforado", en = "Punctured Voodoo Doll" }, drop = { 11338, 11350, 11351, 11352, 11353, 11360, 11361, 11368, 11831, 14532, 14821, 14825, 14880 }, o = "questie" }
  t[19814] = { name = { es = "Muñeco de vudú perforado", en = "Punctured Voodoo Doll" }, drop = { 11350, 11351, 11352, 11353, 11360, 11361, 11368, 11370, 11831, 14532, 14750, 14821, 14825, 14880, 14882 }, o = "questie" }
  t[19815] = { name = { es = "Muñeco de vudú perforado", en = "Punctured Voodoo Doll" }, drop = { 11338, 11339, 11347, 11350, 11351, 11353, 11361, 11374, 11831, 14122, 14532, 14750, 14821, 14825, 14826 }, o = "questie" }
  t[19816] = { name = { es = "Muñeco de vudú perforado", en = "Punctured Voodoo Doll" }, drop = { 11338, 11350, 11351, 11353, 11360, 11361, 11370, 11831, 14532, 14821, 14825, 14880, 14882, 14883 }, o = "questie" }
  t[19817] = { name = { es = "Muñeco de vudú perforado", en = "Punctured Voodoo Doll" }, drop = { 11338, 11350, 11353, 11360, 11361, 11831, 14750, 14821, 14883 }, o = "questie" }
  t[19818] = { name = { es = "Muñeco de vudú perforado", en = "Punctured Voodoo Doll" }, drop = { 11338, 11339, 11350, 11351, 11352, 11353, 11360, 11361, 11370, 11371, 14750, 14821, 14880, 14882, 14883 }, o = "questie" }
  t[19819] = { name = { es = "Muñeco de vudú perforado", en = "Punctured Voodoo Doll" }, drop = { 11338, 11350, 11352, 11353, 11360, 11361, 11365, 11368, 11830, 14532, 14750, 14825, 14880, 14882, 14883 }, o = "questie" }
  t[19820] = { name = { es = "Muñeco de vudú perforado", en = "Punctured Voodoo Doll" }, drop = { 11338, 11339, 11350, 11351, 11352, 11353, 11360, 11361, 11368, 11370, 11831, 14532, 14750, 14821, 14825 }, o = "questie" }
  t[19821] = { name = { es = "Muñeco de vudú perforado", en = "Punctured Voodoo Doll" }, drop = { 11338, 11350, 11351, 11352, 11353, 11357, 11360, 11361, 11368, 11830, 11831, 14750, 14825, 14880, 14882 }, o = "questie" }
  t[19933] = { name = { es = "Sangre de escórpido resplandeciente", en = "Glowing Scorpid Blood" }, drop = { 14476, 9698, 11737, 11736, 9695, 9701, 11735, 8301, 9691, 5988, 8926 }, pct = { [14476] = 24.9, [9698] = 24.1, [11737] = 22.8, [11736] = 22.2, [9695] = 14.9, [9701] = 14.5, [11735] = 14.0, [8301] = 13.7, [9691] = 8.0, [5988] = 7.5, [8926] = 7.3 }, o = "questie" }
  t[19943] = { name = { es = "Mojo macizo", en = "Massive Mojo" }, drop = { 11380, 11382, 14507, 14509, 14510, 14515, 14517, 14834 }, o = "questie" }
  t[20000] = { name = { es = "Esquema: gafas Vid de sangre", en = "Schematic: Bloodvine Goggles" }, vendor = { 14921 }, o = "questie" }
  t[20001] = { name = { es = "Esquema: lentes Vid de sangre", en = "Schematic: Bloodvine Lens" }, vendor = { 14921 }, o = "questie" }
  t[20011] = { name = { es = "Receta: elixir de sangre de mago", en = "Recipe: Mageblood Elixir" }, vendor = { 14921 }, o = "questie" }
  t[20012] = { name = { es = "Receta: letargo sin sueños superior", en = "Recipe: Greater Dreamless Sleep" }, vendor = { 14921 }, o = "questie" }
  t[20013] = { name = { es = "Receta: poción de acción viva", en = "Recipe: Living Action Potion" }, vendor = { 14921 }, o = "questie" }
  t[20014] = { name = { es = "Receta: elixir de sangre de trol sublime", en = "Recipe: Major Troll's Blood Elixir" }, vendor = { 14921 }, o = "questie" }
  t[20017] = { name = { es = "Cuernos perfectos", en = "Perfect Courser Antler" }, drop = { 8761 }, pct = { [8761] = 8.0 }, o = "questie" }
  t[20019] = { name = { es = "Diente de Morphaz", en = "Tooth of Morphaz" }, drop = { 5719 }, pct = { [5719] = 100.0 }, o = "questie" }
  t[20022] = { name = { es = "Llave azur", en = "Azure Key" }, drop = { 5719 }, pct = { [5719] = 100.0 }, o = "questie" }
  t[20023] = { name = { es = "Fragmento codificado", en = "Encoded Fragment" }, drop = { 8766 }, pct = { [8766] = 80.0 }, o = "questie" }
  t[20025] = { name = { es = "Sangre de Morphaz", en = "Blood of Morphaz" }, drop = { 5719 }, pct = { [5719] = 100.0 }, o = "questie" }
  t[20027] = { name = { es = "Glándula de corcel sano", en = "Healthy Courser Gland" }, drop = { 8761 }, pct = { [8761] = 33.0 }, o = "questie" }
  t[20028] = { name = { es = "Polvo relumbrante", en = "Glittering Dust" }, drop = { 6198, 6199, 8581, 246920, 250448, 259620 }, pct = { [6198] = 25.0, [6199] = 25.0 }, o = "questie" }
  t[20029] = { name = { es = "Coral encantado", en = "Enchanted Coral" }, drop = { 6195 }, pct = { [6195] = 25.0 }, o = "questie" }
  t[20040] = { name = { es = "Diseño: botas Hierro Negro", en = "Plans: Dark Iron Boots" }, vendor = { 12944 }, o = "questie" }
  t[20075] = { name = { es = "Receta: estofado de crocolisco pesado", en = "Recipe: Heavy Crocolisk Stew" }, vendor = { 4879 }, o = "questie" }
  t[20085] = { name = { es = "Fragmento Arcano", en = "Arcane Shard" }, drop = { 5719 }, pct = { [5719] = 100.0 }, o = "questie" }
  t[20087] = { name = { es = "Escamas de vándalo marino", en = "Wavethrasher Scales" }, drop = { 6347, 6348, 6349 }, pct = { [6347] = 31.8, [6348] = 29.0, [6349] = 15.2 }, o = "questie" }
  t[20254] = { name = { es = "Patrón: prendas de lana de oso de guerra", en = "Pattern: Warbear Woolies" }, vendor = { 11557 }, o = "questie" }
  t[20373] = { name = { es = "Aguijoneros escórpidos Latigosólido", en = "Stonelash Scorpid Stinger" }, drop = { 11735 }, pct = { [11735] = 80.0 }, o = "questie" }
  t[20374] = { name = { es = "Aguijoneros tenazarios Latigosólido", en = "Stonelash Pincer Stinger" }, drop = { 11736 }, pct = { [11736] = 80.0 }, o = "questie" }
  t[20375] = { name = { es = "Aguijonero de Cazador Latigosólido", en = "Stonelash Flayer Stinger" }, drop = { 11737 }, pct = { [11737] = 80.0 }, o = "questie" }
  t[20376] = { name = { es = "Colmillo de arácnido de arena", en = "Sand Skitterer Fang" }, drop = { 11738 }, pct = { [11738] = 80.0 }, o = "questie" }
  t[20377] = { name = { es = "Colmillo de Acecharrocas", en = "Rock Stalker Fang" }, drop = { 11739 }, pct = { [11739] = 80.0 }, o = "questie" }
  t[20378] = { name = { en = "Twilight Tablet Fragment" }, obj = { 180436, 180501 }, o = "questie" }
  t[20379] = { name = { es = "Cartera de Noggle", en = "Noggle's Satchel" }, obj = { 180435 }, o = "questie" }
  t[20381] = { name = { es = "Escama onírica", en = "Dreamscale" }, o = "questie" }
  t[20382] = { vendor = { 15293 }, o = "questie" }
  t[20383] = { name = { es = "Cabeza de Señor de prole Capazote", en = "Head of the Broodlord Lashlayer" }, drop = { 12017 }, pct = { [12017] = 100.0 }, o = "questie" }
  t[20384] = { name = { es = "Fragmento de caparazón de silítido", en = "Silithid Carapace Fragment" }, drop = { 11731, 11734, 11732, 11733, 11721, 11698, 11730, 11724, 15759, 11726, 11723, 11722, 11729, 11728, 11725 }, pct = { [11731] = 77.1, [11734] = 74.2, [11732] = 71.7, [11733] = 71.6, [11721] = 71.1, [11698] = 70.2, [11730] = 69.7, [11724] = 68.8, [15759] = 68.2, [11726] = 65.3, [11723] = 62.5, [11722] = 62.5, [11729] = 60.5, [11728] = 58.5, [11725] = 58.4 }, o = "questie" }
  t[20385] = { name = { es = "Pinza de Pinzamorten", en = "Deathclasp's Pincer" }, drop = { 15196 }, pct = { [15196] = 100.0 }, o = "questie" }
  t[20394] = { name = { es = "Lexicón del Crepúsculo: Capítulo 1", en = "Twilight Lexicon - Chapter 1" }, drop = { 15200 }, pct = { [15200] = 100.0 }, o = "questie" }
  t[20395] = { name = { es = "Lexicón del Crepúsculo: Capítulo 2", en = "Twilight Lexicon - Chapter 2" }, drop = { 11803 }, pct = { [11803] = 100.0 }, o = "questie" }
  t[20396] = { name = { es = "Lexicón del Crepúsculo: Capítulo 3", en = "Twilight Lexicon - Chapter 3" }, drop = { 11804 }, pct = { [11804] = 100.0 }, o = "questie" }
  t[20404] = { name = { es = "Texto crepuscular codificado", en = "Encrypted Twilight Text" }, drop = { 15308, 15213, 11882, 15201, 11880, 11881, 11883, 15542, 15541, 14479, 11804 }, pct = { [15308] = 87.5, [15213] = 34.5, [11882] = 34.1, [15201] = 33.6, [11880] = 33.6, [11881] = 33.1, [11883] = 33.0, [15542] = 32.8, [15541] = 32.3, [14479] = 22.9 }, o = "questie" }
  t[20407] = { name = { es = "Toga de fiel del Crepúsculo", en = "Twilight Cultist Robe" }, drop = { 15542, 11882, 15541, 11881, 11880, 15213, 15201, 11883, 14479 }, pct = { [15542] = 7.8, [11882] = 6.5, [15541] = 6.3, [11881] = 6.2, [11880] = 6.0, [15213] = 5.8, [15201] = 5.7, [11883] = 5.7, [14479] = 5.0 }, o = "questie" }
  t[20424] = { name = { es = "Carne de gusano de arena", en = "Sandworm Meat" }, drop = { 11740, 11741 }, pct = { [11740] = 27.9, [11741] = 27.8 }, o = "questie" }
  t[20454] = { name = { es = "Calco de Colmen'Zora", en = "Hive'Zora Rubbing" }, obj = { 180455 }, o = "questie" }
  t[20455] = { name = { es = "Calco de Colmen'Ashi", en = "Hive'Ashi Rubbing" }, obj = { 180454 }, o = "questie" }
  t[20456] = { name = { es = "Calco Colmen'Regal", en = "Hive'Regal Rubbing" }, obj = { 180453 }, o = "questie" }
  t[20457] = { name = { es = "Cerebro silítido de Colmen'Ashi", en = "Hive'Ashi Silithid Brain" }, drop = { 11698, 11721, 11722, 11723, 11724, 13136, 13301 }, pct = { [11698] = 20.0, [11721] = 20.0, [11722] = 20.0, [11723] = 20.0, [11724] = 20.0, [13136] = 20.0, [13301] = 20.0 }, o = "questie" }
  t[20458] = { name = { es = "Colmillo silítido Colmen'Zora", en = "Hive'Zora Silithid Brain" }, drop = { 11725, 11726, 11727, 11728, 11729, 232799 }, pct = { [11725] = 20.0, [11726] = 20.0, [11727] = 20.0, [11728] = 20.0, [11729] = 20.0 }, o = "questie" }
  t[20459] = { name = { es = "Cerebro silítido de Colmen'Regal", en = "Hive'Regal Silithid Brain" }, drop = { 11730, 11731, 11732, 11733, 11734 }, pct = { [11730] = 20.0, [11731] = 20.0, [11732] = 20.0, [11733] = 20.0, [11734] = 20.0 }, o = "questie" }
  t[20465] = { name = { es = "Mecanismo de liberación de cristal", en = "Crystal Unlocking Mechanism" }, drop = { 14862 }, pct = { [14862] = 100.0 }, o = "questie" }
  t[20466] = { name = { es = "Sello de Vyral", en = "Vyral's Signet Ring" }, drop = { 15202 }, pct = { [15202] = 100.0 }, o = "questie" }
  t[20490] = { name = { es = "Menta de Forjaz", en = "Ironforge Mint" }, drop = { 5111 }, o = "questie" }
  t[20491] = { name = { es = "Menta de Entrañas", en = "Undercity Mint" }, drop = { 6741 }, o = "questie" }
  t[20492] = { name = { es = "Turrón de Ventormenta", en = "Stormwind Nougat" }, drop = { 6740 }, o = "questie" }
  t[20493] = { name = { es = "Turrón de Orgrimmar", en = "Orgrimmar Nougat" }, drop = { 6929 }, o = "questie" }
  t[20494] = { name = { es = "Gominola de Gnomeregan", en = "Gnomeregan Gumdrop" }, drop = { 6826 }, o = "questie" }
  t[20495] = { name = { es = "Pastilla de goma Lanza Negra", en = "Darkspear Gumdrop" }, drop = { 11814 }, o = "questie" }
  t[20496] = { name = { es = "Mazapán de Darnassus", en = "Darnassus Marzipan" }, drop = { 6735 }, o = "questie" }
  t[20497] = { name = { es = "Mazapanes de Cima del Trueno", en = "Thunder Bluff Marzipan" }, drop = { 6746 }, o = "questie" }
  t[20498] = { name = { es = "Quitina de silítido", en = "Silithid Chitin" }, o = "questie" }
  t[20500] = { name = { es = "Caparazón de silítido ligero", en = "Light Silithid Carapace" }, o = "questie" }
  t[20501] = { name = { es = "Caparazón de silítido pesado", en = "Heavy Silithid Carapace" }, o = "questie" }
  t[20506] = { vendor = { 15293 }, o = "questie" }
  t[20507] = { vendor = { 15293 }, o = "questie" }
  t[20508] = { vendor = { 15293 }, o = "questie" }
  t[20509] = { vendor = { 15293 }, o = "questie" }
  t[20510] = { vendor = { 15293 }, o = "questie" }
  t[20511] = { vendor = { 15293 }, o = "questie" }
  t[20513] = { name = { es = "Emblema abisal", en = "Abyssal Crest" }, drop = { 15209, 15307, 15212, 15211 }, pct = { [15209] = 93.9, [15307] = 93.6, [15212] = 93.0, [15211] = 92.4 }, o = "questie" }
  t[20514] = { name = { es = "Sello abisal", en = "Abyssal Signet" }, drop = { 15206, 15208, 15207, 15220 }, pct = { [15206] = 85.1, [15208] = 84.6, [15207] = 84.5, [15220] = 83.4 }, o = "questie" }
  t[20515] = { name = { es = "Cetro abisal", en = "Abyssal Scepter" }, drop = { 15305, 15205, 15203, 15204 }, pct = { [15305] = 86.3, [15205] = 86.1, [15203] = 86.1, [15204] = 84.5 }, o = "questie" }
  t[20519] = { name = { es = "Sombrero pirata de los Mares del Sur", en = "Southsea Pirate Hat" }, drop = { 7855, 7856, 7857, 7858, 7883, 8203 }, pct = { [7855] = 10.0, [7856] = 10.0, [7857] = 10.0, [7858] = 10.0, [7883] = 10.0, [8203] = 10.0 }, o = "questie" }
  t[20520] = { name = { es = "Runa oscura", en = "Dark Rune" }, drop = { 10477, 11582, 10502, 10507, 10505, 10901 }, pct = { [10477] = 39.4, [11582] = 33.9, [10502] = 12.9, [10507] = 12.4, [10505] = 11.8, [10901] = 10.9 }, o = "questie" }
  t[20546] = { name = { es = "Patrón: leotardos estigios rúnicos", en = "Pattern: Runed Stygian Leggings" }, drop = { 11881 }, o = "questie" }
  t[20576] = { name = { es = "Patrón: túnica de cría negra", en = "Pattern: Black Whelp Tunic" }, vendor = { 777 }, o = "questie" }
  t[20606] = { name = { es = "Pluma vudú ámbar", en = "Amber Voodoo Feather" }, drop = { 5713, 5716, 221759, 221837, 223588 }, pct = { [5713] = 100.0, [5716] = 100.0 }, o = "questie" }
  t[20607] = { name = { es = "Pluma de vudú azul", en = "Blue Voodoo Feather" }, drop = { 5715, 5717, 221833, 221835, 223586, 223587 }, pct = { [5715] = 100.0, [5717] = 100.0 }, o = "questie" }
  t[20608] = { name = { es = "Pluma de vudú verde", en = "Green Voodoo Feather" }, drop = { 5712, 5714, 221834, 221836 }, pct = { [5712] = 100.0, [5714] = 100.0 }, o = "questie" }
  t[20610] = { name = { es = "Ojo de araña tiro de sangre", en = "Bloodshot Spider Eye" }, drop = { 1809, 1822, 1821, 1824, 1810, 1811, 250488 }, pct = { [1809] = 20.0, [1822] = 20.0, [1821] = 2.0, [1824] = 2.0 }, o = "questie" }
  t[20611] = { name = { es = "Garra negra gruesa", en = "Thick Black Claw" }, drop = { 1809, 1815, 1816, 1810, 1811 }, pct = { [1809] = 20.0, [1815] = 20.0, [1816] = 2.0 }, o = "questie" }
  t[20613] = { name = { es = "Madera putrefacta", en = "Rotting Wood" }, drop = { 7149, 7138, 7139 }, pct = { [7149] = 26.0, [7138] = 25.0, [7139] = 25.0 }, o = "questie" }
  t[20614] = { name = { es = "Esencia de veneno de sangre", en = "Bloodvenom Essence" }, drop = { 7092, 260975 }, pct = { [7092] = 20.0 }, o = "questie" }
  t[20725] = { name = { es = "Cristal Nexus", en = "Nexus Crystal" }, o = "questie" }
  t[20726] = { name = { es = "Fórmula: encantar guantes: amenaza", en = "Formula: Enchant Gloves - Threat" }, drop = { 15275 }, o = "questie" }
  t[20732] = { name = { es = "Fórmula: encantar capa: resistencia superior a Fuego", en = "Formula: Enchant Cloak - Greater Fire Resistance" }, vendor = { 15419 }, o = "questie" }
  t[20733] = { name = { es = "Fórmula: encantar capa: resistencia superior a Naturaleza", en = "Formula: Enchant Cloak - Greater Nature Resistance" }, vendor = { 15419 }, o = "questie" }
  t[20735] = { name = { es = "Fórmula: encantar capa: sutileza", en = "Formula: Enchant Cloak - Subtlety" }, drop = { 15276 }, o = "questie" }
  t[20752] = { name = { es = "Fórmula: aceite de maná menor", en = "Formula: Minor Mana Oil" }, vendor = { 1318, 3012, 3346, 4228, 4617, 5158, 5757, 5758, 15419, 257020 }, o = "questie" }
  t[20753] = { name = { es = "Fórmula: aceite de zahorí inferior", en = "Formula: Lesser Wizard Oil" }, vendor = { 1318, 3012, 3346, 4228, 4617, 5158, 5757, 5758, 15419, 257020 }, o = "questie" }
  t[20754] = { name = { es = "Fórmula: aceite de maná inferior", en = "Formula: Lesser Mana Oil" }, vendor = { 15419 }, o = "questie" }
  t[20755] = { name = { es = "Fórmula: aceite de zahorí", en = "Formula: Wizard Oil" }, vendor = { 15419 }, o = "questie" }
  t[20756] = { name = { es = "Fórmula: aceite de zahorí luminoso", en = "Formula: Brilliant Wizard Oil" }, vendor = { 14921 }, o = "questie" }
  t[20757] = { name = { es = "Fórmula: aceite de maná luminoso", en = "Formula: Brilliant Mana Oil" }, vendor = { 14921 }, o = "questie" }
  t[20761] = { name = { es = "Receta: transmutar Fuego elemental", en = "Recipe: Transmute Elemental Fire" }, vendor = { 12944 }, o = "questie" }
  t[20803] = { name = { es = "Instrucciones de batalla del Crepúsculo", en = "Twilight Battle Orders" }, drop = { 15308 }, pct = { [15308] = 100.0 }, o = "questie" }
  t[20858] = { name = { es = "Escarabajo de piedra", en = "Stone Scarab" }, drop = { 15229, 15319, 15233, 15235, 15236, 15320, 15389, 15323, 15230, 15318, 15335, 15391, 15325, 15327, 15324 }, pct = { [15229] = 7.1, [15319] = 7.0, [15233] = 6.8, [15235] = 6.8, [15236] = 6.7, [15320] = 6.4, [15389] = 6.3, [15323] = 6.3, [15230] = 6.2, [15318] = 5.9, [15335] = 5.7, [15391] = 5.7, [15325] = 5.6, [15327] = 5.6, [15324] = 5.5 }, o = "questie" }
  t[20859] = { name = { es = "Escarabajo de oro", en = "Gold Scarab" }, drop = { 15233, 15230, 15236, 15335, 15235, 15323, 15392, 15320, 15388, 15327, 15325, 15319, 15324, 15355, 15336 }, pct = { [15233] = 6.9, [15230] = 6.9, [15236] = 6.7, [15335] = 6.6, [15235] = 6.2, [15323] = 6.1, [15392] = 6.0, [15320] = 5.9, [15388] = 5.8, [15327] = 5.7, [15325] = 5.7, [15319] = 5.6, [15324] = 5.6, [15355] = 5.6, [15336] = 5.5 }, o = "questie" }
  t[20860] = { name = { es = "Escarabajo de plata", en = "Silver Scarab" }, drop = { 15388, 15233, 15236, 15235, 15230, 15318, 15320, 15386, 15336, 15335, 15325, 15392, 15391, 15323, 15324 }, pct = { [15388] = 7.1, [15233] = 6.8, [15236] = 6.7, [15235] = 6.5, [15230] = 6.4, [15318] = 6.2, [15320] = 6.0, [15386] = 5.9, [15336] = 5.8, [15335] = 5.8, [15325] = 5.7, [15392] = 5.7, [15391] = 5.7, [15323] = 5.7, [15324] = 5.6 }, o = "questie" }
  t[20861] = { name = { es = "Escarabajo de bronce", en = "Bronze Scarab" }, drop = { 15230, 15235, 15233, 15236, 15323, 15335, 15391, 15324, 15319, 15386, 15320, 15325, 15336, 15388, 15355 }, pct = { [15230] = 7.2, [15235] = 6.6, [15233] = 6.6, [15236] = 6.5, [15323] = 6.1, [15335] = 6.1, [15391] = 6.1, [15324] = 6.0, [15319] = 6.0, [15386] = 5.9, [15320] = 5.8, [15325] = 5.7, [15336] = 5.7, [15388] = 5.6, [15355] = 5.6 }, o = "questie" }
  t[20862] = { name = { es = "Escarabajo de cristal", en = "Crystal Scarab" }, drop = { 15236, 15229, 15230, 15235, 15233, 15392, 15320, 15335, 15324, 15318, 15391, 15323, 15390, 15327, 15389 }, pct = { [15236] = 7.3, [15229] = 7.1, [15230] = 7.1, [15235] = 6.8, [15233] = 6.8, [15392] = 6.5, [15320] = 6.1, [15335] = 6.1, [15324] = 6.0, [15318] = 5.9, [15391] = 5.9, [15323] = 5.9, [15390] = 5.7, [15327] = 5.6, [15389] = 5.5 }, o = "questie" }
  t[20863] = { name = { es = "Escarabajo de terracota", en = "Clay Scarab" }, drop = { 15318, 15229, 15236, 15235, 15233, 15230, 15323, 15335, 15355, 15320, 15324, 15343, 15390, 15325, 15327 }, pct = { [15318] = 7.5, [15229] = 7.4, [15236] = 7.1, [15235] = 7.0, [15233] = 6.5, [15230] = 6.4, [15323] = 6.2, [15335] = 6.1, [15355] = 6.0, [15320] = 5.9, [15324] = 5.8, [15343] = 5.7, [15390] = 5.7, [15325] = 5.6, [15327] = 5.6 }, o = "questie" }
  t[20864] = { name = { es = "Escarabajo de hueso", en = "Bone Scarab" }, drop = { 15233, 15230, 15235, 15236, 15323, 15335, 15318, 15320, 15324, 15355, 15325, 15327, 15319, 15386, 15388 }, pct = { [15233] = 7.0, [15230] = 6.7, [15235] = 6.7, [15236] = 6.7, [15323] = 6.6, [15335] = 6.6, [15318] = 6.2, [15320] = 5.9, [15324] = 5.7, [15355] = 5.6, [15325] = 5.6, [15327] = 5.6, [15319] = 5.6, [15386] = 5.6, [15388] = 5.4 }, o = "questie" }
  t[20865] = { name = { es = "Escarabajo de marfil", en = "Ivory Scarab" }, drop = { 15233, 15323, 15229, 15236, 15343, 15318, 15235, 15230, 15335, 15319, 15324, 15388, 15336, 15355, 15325 }, pct = { [15233] = 7.0, [15323] = 6.7, [15229] = 6.5, [15236] = 6.4, [15343] = 6.4, [15318] = 6.3, [15235] = 6.2, [15230] = 6.1, [15335] = 6.0, [15319] = 5.8, [15324] = 5.8, [15388] = 5.8, [15336] = 5.7, [15355] = 5.6, [15325] = 5.5 }, o = "questie" }
  t[20866] = { name = { es = "Ídolo azur", en = "Azure Idol" }, drop = { 15391, 15320, 15319, 15318, 15323, 15324, 15385, 15327, 15392, 15335, 15325, 15336, 15343, 15386, 15388 }, pct = { [15391] = 2.0, [15320] = 1.9, [15319] = 1.7, [15318] = 1.7, [15323] = 1.6, [15324] = 1.6, [15385] = 1.4, [15327] = 1.4, [15392] = 1.3, [15335] = 1.3, [15325] = 1.3, [15336] = 1.3, [15343] = 1.2, [15386] = 1.2, [15388] = 1.2 }, obj = { 180691 }, o = "questie" }
  t[20867] = { name = { es = "Ídolo de ónice", en = "Onyx Idol" }, drop = { 15390, 15323, 15324, 15386, 15325, 15320, 15327, 15388, 15355, 15319, 15389, 15336, 15392, 15338, 15343 }, pct = { [15390] = 1.9, [15323] = 1.6, [15324] = 1.5, [15386] = 1.5, [15325] = 1.5, [15320] = 1.4, [15327] = 1.4, [15388] = 1.4, [15355] = 1.3, [15319] = 1.3, [15389] = 1.3, [15336] = 1.3, [15392] = 1.2, [15338] = 1.2, [15343] = 1.1 }, obj = { 180691 }, o = "questie" }
  t[20868] = { name = { es = "Ídolo luminiscente", en = "Lambent Idol" }, drop = { 15336, 15319, 15323, 15320, 15327, 15324, 15325, 15385, 15355, 15343, 15335, 15389, 15338, 15333, 15318 }, pct = { [15336] = 2.9, [15319] = 1.9, [15323] = 1.4, [15320] = 1.4, [15327] = 1.4, [15324] = 1.3, [15325] = 1.3, [15385] = 1.3, [15355] = 1.2, [15343] = 1.2, [15335] = 1.1, [15389] = 1.1, [15338] = 1.0, [15333] = 0.9 }, obj = { 180691 }, o = "questie" }
  t[20869] = { name = { es = "Ídolo de ámbar", en = "Amber Idol" }, drop = { 15391, 15318, 15319, 15323, 15335, 15320, 15327, 15324, 15355, 15325, 15343, 15389, 15333, 15338, 15462 }, pct = { [15391] = 2.8, [15318] = 2.0, [15319] = 1.7, [15323] = 1.6, [15335] = 1.4, [15320] = 1.4, [15327] = 1.4, [15324] = 1.3, [15355] = 1.3, [15325] = 1.3, [15343] = 1.1, [15389] = 1.1, [15333] = 0.9, [15338] = 0.9, [15462] = 0.6 }, obj = { 180691 }, o = "questie" }
  t[20870] = { name = { es = "Ídolo de jaspe", en = "Jasper Idol" }, drop = { 15319, 15336, 15324, 15386, 15327, 15325, 15335, 15320, 15391, 15392, 15355, 15323, 15338, 15343, 15333 }, pct = { [15319] = 2.1, [15336] = 1.5, [15324] = 1.5, [15386] = 1.5, [15327] = 1.4, [15325] = 1.4, [15335] = 1.3, [15320] = 1.3, [15391] = 1.3, [15392] = 1.2, [15355] = 1.2, [15323] = 1.2, [15338] = 1.2, [15343] = 1.2, [15333] = 0.8 }, obj = { 180691 }, o = "questie" }
  t[20871] = { name = { es = "Ídolo obsidiano", en = "Obsidian Idol" }, drop = { 15390, 15323, 15327, 15320, 15318, 15335, 15325, 15392, 15355, 15389, 15391, 15343, 15324, 15338, 15385 }, pct = { [15390] = 1.5, [15323] = 1.5, [15327] = 1.5, [15320] = 1.4, [15318] = 1.4, [15335] = 1.4, [15325] = 1.3, [15392] = 1.3, [15355] = 1.3, [15389] = 1.3, [15391] = 1.3, [15343] = 1.3, [15324] = 1.2, [15338] = 1.2, [15385] = 1.0 }, obj = { 180691 }, o = "questie" }
  t[20872] = { name = { es = "Ídolo bermellón", en = "Vermillion Idol" }, drop = { 15336, 15323, 15335, 15320, 15327, 15324, 15355, 15385, 15325, 15319, 15343, 15390, 15338, 15318, 15391 }, pct = { [15336] = 2.7, [15323] = 1.6, [15335] = 1.5, [15320] = 1.5, [15327] = 1.5, [15324] = 1.5, [15355] = 1.4, [15385] = 1.4, [15325] = 1.4, [15319] = 1.3, [15343] = 1.2, [15390] = 1.2, [15338] = 1.1, [15318] = 1.0, [15391] = 1.0 }, obj = { 180691 }, o = "questie" }
  t[20873] = { name = { es = "Ídolo de alabastro", en = "Alabaster Idol" }, drop = { 15336, 15385, 15323, 15324, 15355, 15319, 15327, 15335, 15390, 15392, 15325, 15320, 15386, 15343, 15318 }, pct = { [15336] = 2.0, [15385] = 1.6, [15323] = 1.6, [15324] = 1.5, [15355] = 1.5, [15319] = 1.4, [15327] = 1.4, [15335] = 1.4, [15390] = 1.4, [15392] = 1.3, [15325] = 1.3, [15320] = 1.3, [15386] = 1.3, [15343] = 1.2, [15318] = 1.0 }, obj = { 180691 }, o = "questie" }
  t[20874] = { name = { es = "Ídolo del Sol", en = "Idol of the Sun" }, drop = { 15229, 15249, 15235, 15230, 15233, 15236, 15240, 15252, 15247, 15311, 15264, 15277, 15250, 15246, 15262 }, pct = { [15229] = 2.4, [15249] = 1.7, [15235] = 1.5, [15230] = 1.4, [15233] = 1.4, [15236] = 1.3, [15240] = 1.1, [15252] = 0.7, [15247] = 0.7, [15311] = 0.7, [15264] = 0.7, [15277] = 0.6, [15250] = 0.6, [15246] = 0.6, [15262] = 0.5 }, obj = { 180690 }, o = "questie" }
  t[20875] = { name = { es = "Ídolo de la Noche", en = "Idol of Night" }, drop = { 15229, 15249, 15233, 15235, 15236, 15230, 15240, 15252, 15264, 15247, 15262, 15246, 15250, 15311, 15277 }, pct = { [15229] = 2.4, [15249] = 1.8, [15233] = 1.4, [15235] = 1.3, [15236] = 1.2, [15230] = 1.1, [15240] = 1.0, [15252] = 0.8, [15264] = 0.7, [15247] = 0.6, [15262] = 0.6, [15246] = 0.6, [15250] = 0.6, [15311] = 0.6, [15277] = 0.6 }, obj = { 180690 }, o = "questie" }
  t[20876] = { name = { es = "Ídolo de Muerte", en = "Idol of Death" }, drop = { 15229, 15249, 15233, 15230, 15236, 15235, 15240, 15311, 15277, 15264, 15247, 15252, 15246, 15262, 15312 }, pct = { [15229] = 1.9, [15249] = 1.8, [15233] = 1.4, [15230] = 1.4, [15236] = 1.3, [15235] = 1.2, [15240] = 1.2, [15311] = 0.8, [15277] = 0.7, [15264] = 0.7, [15247] = 0.7, [15252] = 0.6, [15246] = 0.6, [15262] = 0.6, [15312] = 0.5 }, obj = { 180690 }, o = "questie" }
  t[20877] = { name = { es = "Ídolo del Sabio", en = "Idol of the Sage" }, drop = { 15229, 15249, 15230, 15233, 15235, 15236, 15240, 15252, 15246, 15264, 15277, 15247, 15311, 15262, 15312 }, pct = { [15229] = 2.5, [15249] = 1.6, [15230] = 1.5, [15233] = 1.4, [15235] = 1.4, [15236] = 1.3, [15240] = 1.0, [15252] = 0.7, [15246] = 0.7, [15264] = 0.7, [15277] = 0.7, [15247] = 0.7, [15311] = 0.7, [15262] = 0.7, [15312] = 0.5 }, obj = { 180690 }, o = "questie" }
  t[20878] = { name = { es = "Ídolo de Renacimiento", en = "Idol of Rebirth" }, drop = { 15229, 15249, 15236, 15233, 15230, 15235, 15240, 15277, 15247, 15264, 15262, 15311, 15246, 15252, 15250 }, pct = { [15229] = 1.7, [15249] = 1.6, [15236] = 1.5, [15233] = 1.4, [15230] = 1.3, [15235] = 1.2, [15240] = 1.1, [15277] = 0.8, [15247] = 0.7, [15264] = 0.7, [15262] = 0.7, [15311] = 0.7, [15246] = 0.7, [15252] = 0.6, [15250] = 0.6 }, obj = { 180690 }, o = "questie" }
  t[20879] = { name = { es = "Ídolo de la Vida", en = "Idol of Life" }, drop = { 15229, 15249, 15233, 15235, 15230, 15236, 15240, 15311, 15264, 15247, 15277, 15262, 15252, 15246, 15250 }, pct = { [15229] = 2.7, [15249] = 1.6, [15233] = 1.5, [15235] = 1.5, [15230] = 1.3, [15236] = 1.3, [15240] = 1.0, [15311] = 0.7, [15264] = 0.7, [15247] = 0.7, [15277] = 0.6, [15262] = 0.6, [15252] = 0.6, [15246] = 0.6, [15250] = 0.6 }, obj = { 180690 }, o = "questie" }
  t[20881] = { name = { es = "Ídolo de la Disputa", en = "Idol of Strife" }, drop = { 15229, 15249, 15233, 15230, 15235, 15236, 15240, 15311, 15264, 15277, 15252, 15262, 15246, 15250, 15247 }, pct = { [15229] = 2.2, [15249] = 1.6, [15233] = 1.5, [15230] = 1.4, [15235] = 1.3, [15236] = 1.3, [15240] = 1.1, [15311] = 0.7, [15264] = 0.7, [15277] = 0.7, [15252] = 0.7, [15262] = 0.6, [15246] = 0.6, [15250] = 0.6, [15247] = 0.6 }, obj = { 180690 }, o = "questie" }
  t[20882] = { name = { es = "Ídolo de la Guerra", en = "Idol of War" }, drop = { 15229, 15230, 15249, 15235, 15233, 15236, 15240, 15311, 15264, 15252, 15277, 15246, 15247, 15250, 15262 }, pct = { [15229] = 2.5, [15230] = 1.8, [15249] = 1.8, [15235] = 1.7, [15233] = 1.4, [15236] = 1.4, [15240] = 1.1, [15311] = 0.8, [15264] = 0.7, [15252] = 0.6, [15277] = 0.6, [15246] = 0.6, [15247] = 0.6, [15250] = 0.6, [15262] = 0.6 }, obj = { 180690 }, o = "questie" }
  t[20884] = { name = { es = "Anillo Qiraji de magíster", en = "Qiraji Magisterial Ring" }, drop = { 15369, 15370, 15341, 15348, 15339, 15340 }, pct = { [15369] = 29.1, [15370] = 28.2, [15341] = 9.7, [15348] = 9.7, [15339] = 9.6, [15340] = 9.5 }, o = "questie" }
  t[20885] = { name = { es = "Mantón Qiraji marcial", en = "Qiraji Martial Drape" }, drop = { 15341, 15348, 15370, 15369 }, pct = { [15341] = 38.4, [15348] = 38.0, [15370] = 10.6, [15369] = 9.8 }, o = "questie" }
  t[20886] = { name = { es = "Puño con pinchos Qiraji", en = "Qiraji Spiked Hilt" }, drop = { 15340, 15339, 15369, 15370 }, pct = { [15340] = 40.0, [15339] = 39.4, [15369] = 9.5, [15370] = 9.5 }, o = "questie" }
  t[20888] = { name = { es = "Anillo ceremonial Qiraji", en = "Qiraji Ceremonial Ring" }, drop = { 15370, 15369, 15348, 15340, 15339, 15341 }, pct = { [15370] = 29.1, [15369] = 28.7, [15348] = 10.5, [15340] = 10.4, [15339] = 9.5, [15341] = 9.3 }, o = "questie" }
  t[20889] = { name = { es = "Mantón Qiraji real", en = "Qiraji Regal Drape" }, drop = { 15341, 15348, 15369, 15370 }, pct = { [15341] = 39.0, [15348] = 38.3, [15369] = 9.9, [15370] = 9.3 }, o = "questie" }
  t[20890] = { name = { es = "Empuñadura Qiraji ornamentada", en = "Qiraji Ornate Hilt" }, drop = { 15339, 15340, 15370, 15369 }, pct = { [15339] = 38.2, [15340] = 38.0, [15370] = 10.3, [15369] = 10.1 }, o = "questie" }
  t[20926] = { name = { es = "Aro de Vek'nilash", en = "Vek'nilash's Circlet" }, drop = { 15275 }, pct = { [15275] = 83.7 }, o = "questie" }
  t[20927] = { name = { es = "Pellejo intacto de Ouro", en = "Ouro's Intact Hide" }, drop = { 15517 }, pct = { [15517] = 79.1 }, o = "questie" }
  t[20928] = { name = { es = "Ataduras de mando Qiraji", en = "Qiraji Bindings of Command" }, drop = { 15299, 15509 }, pct = { [15299] = 88.6, [15509] = 87.3 }, o = "questie" }
end bloque() end
do local function bloque()
  t[20929] = { name = { es = "Caparazón del dios antiguo", en = "Carapace of the Old God" }, drop = { 15727 }, pct = { [15727] = 91.4 }, o = "questie" }
  t[20930] = { name = { es = "Diadema de Vek'lor", en = "Vek'lor's Diadem" }, drop = { 15276 }, pct = { [15276] = 82.0 }, o = "questie" }
  t[20931] = { name = { es = "Piel del Gran gusano de arena", en = "Skin of the Great Sandworm" }, drop = { 15517 }, pct = { [15517] = 81.6 }, o = "questie" }
  t[20932] = { name = { es = "Ataduras de dominio Qiraji", en = "Qiraji Bindings of Dominance" }, drop = { 15299, 15509 }, pct = { [15299] = 89.7, [15509] = 89.0 }, o = "questie" }
  t[20933] = { name = { es = "Colmillo del dios antiguo", en = "Husk of the Old God" }, drop = { 15727 }, pct = { [15727] = 93.3 }, o = "questie" }
  t[20951] = { name = { es = "Gafas de visión de Narain", en = "Narain's Scrying Goggles" }, drop = { 11502, 11661, 11982, 11988, 12056, 12057, 12098, 12118, 12259, 12264, 228353, 228441, 228833, 228836, 228837 }, pct = { [11502] = 1.0, [11661] = 1.0, [11982] = 1.0, [11988] = 1.0, [12056] = 1.0, [12057] = 1.0, [12098] = 1.0, [12118] = 1.0, [12259] = 1.0, [12264] = 1.0 }, o = "questie" }
  t[21024] = { name = { es = "Solomillo de Quimerok", en = "Chimaerok Tenderloin" }, drop = { 12801, 12800, 12802, 12803 }, pct = { [12801] = 24.5, [12800] = 24.3, [12802] = 24.0, [12803] = 14.5 }, o = "questie" }
  t[21027] = { name = { es = "Cadáver de Lakmaeran", en = "Lakmaeran's Carcass" }, drop = { 12803 }, pct = { [12803] = 100.0 }, o = "questie" }
  t[21071] = { name = { es = "Sabiola cruda", en = "Raw Sagefish" }, o = "questie" }
  t[21099] = { name = { es = "Receta: sabiola ahumada", en = "Recipe: Smoked Sagefish" }, vendor = { 2381, 2397, 2664, 3027, 3085, 3400, 4223, 4265, 4553, 5160, 5483, 8307, 12033, 14738, 242498 }, o = "questie" }
  t[21137] = { name = { es = "Fragmento de cetro azul", en = "Blue Scepter Shard" }, drop = { 15571 }, pct = { [15571] = 49.0 }, o = "questie" }
  t[21138] = { name = { es = "Fragmento de cetro rojo", en = "Red Scepter Shard" }, drop = { 11583 }, pct = { [11583] = 15.6 }, o = "questie" }
  t[21145] = { name = { es = "Esencia de Xandivious", en = "Essence of Xandivious" }, obj = { 180671 }, o = "questie" }
  t[21146] = { name = { es = "Fragmento de Corrupción de Pesadilla", en = "Fragment of the Nightmare's Corruption" }, drop = { 12477, 12478, 12479 }, pct = { [12477] = 5.0, [12478] = 5.0, [12479] = 5.0 }, o = "questie" }
  t[21147] = { name = { es = "Fragmento de Corrupción de Pesadilla", en = "Fragment of the Nightmare's Corruption" }, drop = { 12474, 12475, 12476 }, pct = { [12474] = 5.0, [12475] = 5.0, [12476] = 5.0 }, o = "questie" }
  t[21148] = { name = { es = "Fragmento de Corrupción de Pesadilla", en = "Fragment of the Nightmare's Corruption" }, drop = { 5317, 5319, 5320, 5315 }, pct = { [5317] = 5.0, [5319] = 5.0, [5320] = 5.0 }, o = "questie" }
  t[21149] = { name = { es = "Fragmento de Corrupción de Pesadilla", en = "Fragment of the Nightmare's Corruption" }, drop = { 15625 }, pct = { [15625] = 100.0 }, o = "questie" }
  t[21153] = { name = { es = "Sabiola cruda superior", en = "Raw Greater Sagefish" }, o = "questie" }
  t[21158] = { name = { es = "Informe de explorador de Colmen'Zora", en = "Hive'Zora Scout Report" }, drop = { 15610 }, o = "questie" }
  t[21160] = { name = { es = "Informe de explorador de Colmen'Regal", en = "Hive'Regal Scout Report" }, drop = { 15609 }, o = "questie" }
  t[21161] = { name = { es = "Informe de explorador de Colmen'Ashi", en = "Hive'Ashi Scout Report" }, drop = { 15611 }, o = "questie" }
  t[21211] = { name = { es = "Faltriquera de polvo de reno", en = "Pouch of Reindeer Dust" }, drop = { 2251, 4846, 5856, 7855, 11472 }, pct = { [2251] = 100.0, [4846] = 100.0, [5856] = 100.0, [7855] = 100.0, [11472] = 100.0 }, o = "questie" }
  t[21219] = { name = { es = "Receta: delicia de sabiolas", en = "Recipe: Sagefish Delight" }, vendor = { 2381, 2397, 2664, 3027, 3085, 3400, 4223, 4265, 4553, 5160, 5483, 8307, 12033, 14738, 242498 }, o = "questie" }
  t[21229] = { name = { es = "Insignia Qiraji de Lord", en = "Qiraji Lord's Insignia" }, drop = { 15544, 15516, 15510, 15299, 15509, 15543, 15263, 15275, 15276, 15511, 15517 }, pct = { [15544] = 94.6, [15516] = 94.3, [15510] = 93.1, [15299] = 93.1, [15509] = 92.9, [15543] = 92.9, [15263] = 92.0, [15275] = 91.6, [15276] = 90.8, [15511] = 89.2, [15517] = 83.1 }, o = "questie" }
  t[21232] = { name = { es = "Armamento imperial Qiraji", en = "Imperial Qiraji Armaments" }, drop = { 15543, 15299, 15511, 15509, 15516, 15510, 15275, 15544, 15276, 15517 }, pct = { [15543] = 6.2, [15299] = 5.7, [15511] = 5.5, [15509] = 5.5, [15516] = 5.4, [15510] = 5.3, [15275] = 5.3, [15544] = 5.1, [15276] = 5.0, [15517] = 4.8 }, o = "questie" }
  t[21237] = { name = { es = "Atavío imperial Qiraji", en = "Imperial Qiraji Regalia" }, drop = { 15544, 15510, 15516, 15276, 15509, 15511, 15299, 15517, 15275, 15543 }, pct = { [15544] = 5.8, [15510] = 5.5, [15516] = 5.4, [15276] = 5.3, [15509] = 5.3, [15511] = 5.3, [15299] = 5.2, [15517] = 5.1, [15275] = 4.9, [15543] = 4.7 }, o = "questie" }
  t[21358] = { name = { es = "Patrón: faltriquera de almas", en = "Pattern: Soul Pouch" }, vendor = { 6568, 260570 }, o = "questie" }
  t[21377] = { name = { es = "Pluma de penacho Muertobosque", en = "Deadwood Headdress Feather" }, drop = { 7158, 7156, 7157, 9462, 7153, 7154, 9464, 7155, 14342 }, pct = { [7158] = 48.7, [7156] = 48.6, [7157] = 47.8, [9462] = 39.1, [7153] = 30.0, [7154] = 28.4, [9464] = 28.0, [7155] = 27.0, [14342] = 17.9 }, o = "questie" }
  t[21383] = { name = { es = "Cuentas de Espíritu Nevada", en = "Winterfall Spirit Beads" }, drop = { 7442, 7440, 7441, 7438, 7439, 10916, 10738 }, pct = { [7442] = 42.1, [7440] = 41.5, [7441] = 39.4, [7438] = 39.1, [7439] = 38.3, [10916] = 36.4, [10738] = 24.1 }, o = "questie" }
  t[21547] = { name = { es = "Receta: elixir de poder Sagrado", en = "Recipe: Elixir of Holy Power" }, drop = { 5844, 5846, 8637 }, o = "questie" }
  t[21548] = { name = { es = "Patrón: guantes Velotormenta", en = "Pattern: Stormshroud Gloves" }, drop = { 14454, 14457 }, o = "questie" }
  t[21829] = { name = { es = "Botella de perfume", en = "Perfume Bottle" }, vendor = { 295, 1247, 1464, 2352, 2388, 3934, 5111, 5688, 5814, 6272, 6727, 6734, 6735, 6736, 6737 }, o = "questie" }
  t[21833] = { name = { es = "Botella de colonia", en = "Cologne Bottle" }, vendor = { 295, 1247, 1464, 2352, 2388, 3934, 5111, 5688, 5814, 6272, 6727, 6734, 6735, 6736, 6737 }, o = "questie" }
  t[21928] = { name = { es = "Muestra de sangre de Cuna del Invierno", en = "Winterspring Blood Sample" }, drop = { 7430, 7431, 7432, 7433, 7434, 7443, 7444, 7445, 7446, 269275, 269276 }, pct = { [7430] = 30.0, [7431] = 30.0, [7432] = 30.0, [7433] = 30.0, [7434] = 30.0, [7443] = 30.0, [7444] = 30.0, [7445] = 30.0, [7446] = 30.0 }, o = "questie" }
  t[21935] = { name = { es = "Ectoplasma de establo", en = "Stable Ectoplasm" }, drop = { 8541, 8539, 8538, 8542, 8540 }, pct = { [8541] = 8.7, [8539] = 8.2, [8538] = 8.1, [8542] = 6.1, [8540] = 2.1 }, o = "questie" }
  t[21936] = { name = { es = "Ectoplasma congelado", en = "Frozen Ectoplasm" }, drop = { 7523, 7524 }, pct = { [7523] = 20.3, [7524] = 16.6 }, o = "questie" }
  t[21937] = { name = { es = "Ectoplasma abrasado", en = "Scorched Ectoplasm" }, drop = { 12179, 12178 }, pct = { [12179] = 15.3, [12178] = 12.6 }, o = "questie" }
  t[21938] = { name = { es = "Núcleo de magma", en = "Magma Core" }, drop = { 16043 }, pct = { [16043] = 100.0 }, o = "questie" }
  t[21939] = { name = { es = "Biela de inferi elemental", en = "Fel Elemental Rod" }, vendor = { 16015 }, o = "questie" }
  t[21982] = { name = { es = "Abalorios de guerra de ogro", en = "Ogre Warbeads" }, drop = { 9196, 9197, 9198, 9199, 9200, 9201, 9216, 9217, 9218, 10584, 11441, 11444, 11445, 11448, 11450 }, pct = { [9196] = 40.0, [9197] = 40.0, [9198] = 40.0, [9199] = 40.0, [9200] = 40.0, [9201] = 40.0, [9216] = 40.0, [9217] = 40.0, [9218] = 40.0, [10584] = 40.0, [11441] = 40.0, [11444] = 40.0, [11445] = 40.0, [11448] = 40.0, [11450] = 40.0 }, o = "questie" }
  t[21984] = { name = { es = "Parte izquierda del amuleto de Lord Valthalak", en = "Left Piece of Lord Valthalak's Amulet" }, drop = { 16080, 16097, 16101, 16102, 16118 }, pct = { [16080] = 100.0, [16097] = 100.0, [16101] = 100.0, [16102] = 100.0, [16118] = 100.0 }, o = "questie" }
  t[21987] = { name = { es = "Incendicita de Lord Incendius", en = "Incendicite of Incendius" }, drop = { 9017 }, pct = { [9017] = 100.0 }, o = "questie" }
  t[21988] = { name = { es = "Ascua de la Llama", en = "Ember of Emberseer" }, drop = { 9816 }, pct = { [9816] = 100.0 }, o = "questie" }
  t[21989] = { name = { es = "Rescoldo de las brasas", en = "Cinder of Cynders" }, drop = { 15206 }, pct = { [15206] = 100.0 }, o = "questie" }
  t[22014] = { name = { es = "Brazal Sagrado", en = "Hallowed Brazier" }, vendor = { 10856, 10857, 11536 }, o = "questie" }
  t[22047] = { name = { es = "Parte superior del amuleto de Lord Valthalak", en = "Top Piece of Lord Valthalak's Amulet" }, drop = { 16059 }, pct = { [16059] = 100.0 }, o = "questie" }
  t[22094] = { name = { es = "Kelp de sangre", en = "Bloodkelp" }, drop = { 4364, 4366, 4368, 4370, 16072, 4371 }, pct = { [4364] = 20.0, [4366] = 20.0, [4368] = 20.0, [4370] = 20.0, [16072] = 20.0, [4371] = 15.0 }, obj = { 181053 }, o = "questie" }
  t[22138] = { name = { es = "Brazal Roca Negra", en = "Blackrock Bracer" }, drop = { 9044, 9045, 9097, 9098, 9257, 9258, 9259, 9260, 9261, 9262, 9263, 9264, 9583, 9596, 9692 }, pct = { [9044] = 5.0, [9045] = 5.0, [9097] = 5.0, [9098] = 5.0, [9257] = 5.0, [9258] = 5.0, [9259] = 5.0, [9260] = 5.0, [9261] = 5.0, [9262] = 5.0, [9263] = 5.0, [9264] = 5.0, [9583] = 5.0, [9596] = 5.0, [9692] = 5.0 }, o = "questie" }
  t[22201] = { name = { es = "Relicario de Pureza", en = "Reliquary of Purity" }, obj = { 179565 }, o = "questie" }
  t[22202] = { name = { es = "Fragmento obsidiano pequeño", en = "Small Obsidian Shard" }, drop = { 15168, 15262, 15264, 15277, 15311, 15335, 15338, 15355, 15462 }, obj = { 181068, 181069 }, o = "questie" }
  t[22203] = { name = { es = "Fragmento obsidiano grande", en = "Large Obsidian Shard" }, drop = { 15262, 15264, 15277, 15311, 15338, 15355 }, obj = { 181068, 181069 }, o = "questie" }
  t[22209] = { vendor = { 15176 }, o = "questie" }
  t[22214] = { vendor = { 15176 }, o = "questie" }
  t[22216] = { name = { es = "Glándula de veneno de Venoxis", en = "Venoxis's Venom Sac" }, drop = { 14507 }, pct = { [14507] = 100.0 }, o = "questie" }
  t[22217] = { name = { es = "Glándula de veneno de Kurinnaxx", en = "Kurinnaxx's Venom Sac" }, drop = { 15348 }, pct = { [15348] = 100.0 }, o = "questie" }
  t[22220] = { name = { es = "Diseño: garra negra del Destructor", en = "Plans: Black Grasp of the Destroyer" }, drop = { 15340 }, o = "questie" }
  t[22222] = { name = { es = "Diseño: peto obsidiano grueso", en = "Plans: Thick Obsidian Breastplate" }, drop = { 15263 }, o = "questie" }
  t[22224] = { name = { es = "Esencia de espectro irrisorio", en = "Jeering Spectre's Essence" }, drop = { 14690, 11470, 11471, 11472, 11473, 11475, 208842 }, pct = { [14690] = 10.0, [11470] = 1.0, [11471] = 1.0, [11472] = 1.0, [11473] = 1.0, [11475] = 1.0 }, o = "questie" }
  t[22226] = { name = { es = "Restos druidas", en = "Druidical Remains" }, drop = { 11730, 11731, 11732, 11733, 11734 }, pct = { [11730] = 100.0, [11731] = 100.0, [11732] = 100.0, [11733] = 100.0, [11734] = 100.0 }, o = "questie" }
  t[22227] = { name = { es = "Reliquia de Aldea Brisaestelar", en = "Starbreeze Village Relic" }, drop = { 7428, 7429, 269213 }, pct = { [7428] = 100.0, [7429] = 100.0 }, o = "questie" }
  t[22228] = { name = { es = "Espada de integrismo luminosa", en = "Brilliant Sword of Zealotry" }, drop = { 9448, 242547 }, pct = { [9448] = 100.0 }, o = "questie" }
  t[22229] = { name = { es = "Cenizas de alma del Desterrado", en = "Soul Ashes of the Banished" }, drop = { 7068, 7069, 7071, 7072, 7075 }, pct = { [7068] = 100.0, [7069] = 100.0, [7071] = 100.0, [7072] = 100.0, [7075] = 100.0 }, o = "questie" }
  t[22307] = { name = { es = "Patrón: faltriquera de paño mágico encantado", en = "Pattern: Enchanted Mageweave Pouch" }, vendor = { 1318, 3012, 3346, 4228, 4617, 5158, 5757, 5758, 15419, 257020 }, o = "questie" }
  t[22308] = { name = { es = "Patrón: bolsa de paño rúnico encantado", en = "Pattern: Enchanted Runecloth Bag" }, vendor = { 15419 }, o = "questie" }
  t[22309] = { name = { es = "Patrón: bolsa de encantamiento grande", en = "Pattern: Big Bag of Enchantment" }, drop = { 11487 }, o = "questie" }
  t[22310] = { name = { es = "Patrón: bolsa de hierbas Cenarion", en = "Pattern: Cenarion Herb Bag" }, vendor = { 15179 }, o = "questie" }
  t[22312] = { name = { es = "Patrón: cartera de Cenarius", en = "Pattern: Satchel of Cenarius" }, vendor = { 15179 }, o = "questie" }
  t[22338] = { name = { es = "Ceniza volcánica", en = "Volcanic Ash" }, obj = { 181098 }, o = "questie" }
  t[22354] = { name = { es = "Espaldares profanados", en = "Desecrated Pauldrons" }, drop = { 16028, 15931, 15932 }, pct = { [16028] = 32.5, [15931] = 31.2, [15932] = 8.3 }, o = "questie" }
  t[22355] = { name = { es = "Brazales profanados", en = "Desecrated Bracers" }, drop = { 15953, 15956, 15932 }, pct = { [15953] = 33.3, [15956] = 33.0, [15932] = 8.7 }, o = "questie" }
  t[22356] = { name = { es = "Guardarrenes profanados", en = "Desecrated Waistguard" }, drop = { 15936, 15954, 15932 }, pct = { [15936] = 33.0, [15954] = 31.9, [15932] = 8.0 }, o = "questie" }
  t[22358] = { name = { es = "Escarpes profanados", en = "Desecrated Sabatons" }, drop = { 16061, 16060, 15932 }, pct = { [16061] = 31.3, [16060] = 31.1, [15932] = 7.8 }, o = "questie" }
  t[22361] = { name = { es = "Bufas profanadas", en = "Desecrated Spaulders" }, drop = { 16028, 15931, 15932 }, pct = { [16028] = 32.6, [15931] = 31.9, [15932] = 7.2 }, o = "questie" }
  t[22362] = { name = { es = "Muñequeras profanadas", en = "Desecrated Wristguards" }, drop = { 15956, 15953, 15932 }, pct = { [15956] = 32.5, [15953] = 32.3, [15932] = 8.5 }, o = "questie" }
  t[22363] = { name = { es = "Faja profanada", en = "Desecrated Girdle" }, drop = { 15954, 15936, 15932 }, pct = { [15954] = 32.9, [15936] = 32.8, [15932] = 8.0 }, o = "questie" }
  t[22365] = { name = { es = "Botas profanadas", en = "Desecrated Boots" }, drop = { 16060, 16061, 15932 }, pct = { [16060] = 33.4, [16061] = 32.3, [15932] = 8.2 }, o = "questie" }
  t[22368] = { name = { es = "Hombreras profanadas", en = "Desecrated Shoulderpads" }, drop = { 15931, 16028, 15932 }, pct = { [15931] = 33.9, [16028] = 30.9, [15932] = 7.5 }, o = "questie" }
  t[22369] = { name = { es = "Ataduras profanadas", en = "Desecrated Bindings" }, drop = { 15956, 15953, 15932 }, pct = { [15956] = 31.8, [15953] = 31.2, [15932] = 7.6 }, o = "questie" }
  t[22370] = { name = { es = "Cinturón profanado", en = "Desecrated Belt" }, drop = { 15936, 15954, 15932 }, pct = { [15936] = 31.7, [15954] = 31.1, [15932] = 8.9 }, o = "questie" }
  t[22372] = { name = { es = "Sandalias profanadas", en = "Desecrated Sandals" }, drop = { 16061, 16060, 15932 }, pct = { [16061] = 32.7, [16060] = 32.2, [15932] = 8.4 }, o = "questie" }
  t[22373] = { name = { es = "Restos de cuero", en = "Wartorn Leather Scrap" }, drop = { 16168, 16021, 16452, 16025, 16018, 16017, 16448, 16447, 16446, 16449, 16020, 16022, 16167, 16215, 16164 }, pct = { [16168] = 24.3, [16021] = 24.1, [16452] = 23.8, [16025] = 23.1, [16018] = 23.0, [16017] = 22.6, [16448] = 22.6, [16447] = 22.3, [16446] = 22.1, [16449] = 21.6, [16020] = 21.4, [16022] = 20.9, [16167] = 20.6, [16215] = 19.6, [16164] = 19.5 }, o = "questie" }
  t[22374] = { name = { es = "Restos de malla", en = "Wartorn Chain Scrap" }, drop = { 16168, 16018, 16446, 16017, 16447, 16025, 16449, 16021, 16452, 16215, 16022, 16020, 16194, 16164, 15978 }, pct = { [16168] = 15.4, [16018] = 14.9, [16446] = 14.6, [16017] = 14.3, [16447] = 13.9, [16025] = 13.8, [16449] = 13.7, [16021] = 13.6, [16452] = 13.3, [16215] = 13.3, [16022] = 12.9, [16020] = 12.8, [16194] = 12.7, [16164] = 12.6, [15978] = 12.3 }, o = "questie" }
  t[22375] = { name = { es = "Restos de coraza", en = "Wartorn Plate Scrap" }, drop = { 16168, 16018, 16017, 16025, 16021, 16449, 16447, 16446, 16020, 16022, 16194, 16452, 16167, 16164, 16448 }, pct = { [16168] = 24.9, [16018] = 24.8, [16017] = 24.4, [16025] = 24.3, [16021] = 23.5, [16449] = 23.5, [16447] = 23.2, [16446] = 23.2, [16020] = 22.1, [16022] = 22.1, [16194] = 21.4, [16452] = 21.1, [16167] = 20.5, [16164] = 19.7, [16448] = 19.6 }, o = "questie" }
  t[22376] = { name = { es = "Restos de ropa", en = "Wartorn Cloth Scrap" }, drop = { 16168, 16021, 16025, 16018, 16017, 16449, 16446, 16452, 16216, 16447, 16022, 16020, 16167, 16164, 16215 }, pct = { [16168] = 32.8, [16021] = 31.9, [16025] = 31.2, [16018] = 30.8, [16017] = 30.6, [16449] = 29.9, [16446] = 29.8, [16452] = 29.5, [16216] = 29.4, [16447] = 29.4, [16022] = 28.5, [16020] = 27.6, [16167] = 26.7, [16164] = 26.2, [16215] = 25.7 }, o = "questie" }
  t[22381] = { name = { es = "Muestra de veneno de Silithus", en = "Silithus Venom Sample" }, drop = { 11735, 11736, 11737, 11738, 11739 }, pct = { [11735] = 30.0, [11736] = 30.0, [11737] = 30.0, [11738] = 30.0, [11739] = 30.0 }, o = "questie" }
  t[22388] = { name = { es = "Diseño: leotardos titánicos", en = "Plans: Titanic Leggings" }, drop = { 8920, 10489, 10499, 10678, 10717, 11728, 15325, 16453 }, obj = { 179697 }, o = "questie" }
  t[22389] = { name = { es = "Diseño: hoja sabia", en = "Plans: Sageblade" }, drop = { 11370, 11668, 11673, 12076, 15264, 15277, 15325, 16154 }, o = "questie" }
  t[22390] = { name = { es = "Diseño: persuasor", en = "Plans: Persuader" }, drop = { 11352, 11673, 15111, 15233, 15277, 15325, 15975, 16167 }, o = "questie" }
  t[22392] = { name = { es = "Fórmula: encantar arma de 2M: agilidad", en = "Formula: Enchant 2H Weapon - Agility" }, vendor = { 11557 }, o = "questie" }
  t[22434] = { name = { es = "Champiñón de sangre", en = "Bloodcap" }, obj = { 164958 }, o = "questie" }
  t[22435] = { name = { es = "Aguijón Gorishi", en = "Gorishi Sting" }, drop = { 6551, 6554 }, pct = { [6551] = 15.0, [6554] = 15.0 }, o = "questie" }
  t[22444] = { name = { es = "Viña podrida", en = "Putrid Vine" }, drop = { 8580 }, pct = { [8580] = 100.0 }, o = "questie" }
  t[22484] = { name = { es = "Runa necrótica", en = "Necrotic Rune" }, drop = { 14697, 16379, 16143, 16380, 16383, 16141, 16299, 16298 }, pct = { [14697] = 92.7, [16379] = 92.5, [16143] = 90.3, [16380] = 89.1, [16383] = 81.4, [16141] = 67.2, [16299] = 66.8, [16298] = 66.3 }, o = "questie" }
  t[22525] = { name = { es = "Trozos de demonio de cripta", en = "Crypt Fiend Parts" }, drop = { 16184, 8557, 8555, 8556, 8558, 11551, 9031, 10412, 10413, 10437 }, pct = { [16184] = 54.8, [8557] = 19.1, [8555] = 12.5, [8556] = 12.1, [8558] = 6.3, [11551] = 5.8, [9031] = 5.6, [10412] = 5.4, [10413] = 5.0, [10437] = 1.7 }, o = "questie" }
  t[22526] = { name = { es = "Fragmentos de huesos", en = "Bone Fragments" }, drop = { 14695, 10826, 1784, 8524, 8523, 1783, 8527, 1788, 8528, 8525, 1789, 1787, 8529, 1785, 8526 }, pct = { [14695] = 34.0, [10826] = 20.0, [1784] = 8.7, [8524] = 8.3, [8523] = 8.0, [1783] = 7.8, [8527] = 7.7, [1788] = 6.9, [8528] = 6.3, [8525] = 5.3, [1789] = 5.2, [1787] = 5.2, [8529] = 4.6, [1785] = 4.0, [8526] = 3.4 }, o = "questie" }
  t[22527] = { name = { es = "Núcleo de elementos", en = "Core of Elements" }, drop = { 9025, 14455, 14460, 14462, 8520, 8519, 11745, 11747, 14458, 11744, 7132, 13280, 11746, 8522, 8521 }, pct = { [9025] = 8.0, [14455] = 7.4, [14460] = 7.2, [14462] = 5.4, [8520] = 5.1, [8519] = 5.1, [11745] = 4.8, [11747] = 3.9, [14458] = 3.8, [11744] = 3.6, [7132] = 3.6, [13280] = 3.3, [11746] = 2.7, [8522] = 2.7, [8521] = 2.6 }, o = "questie" }
  t[22528] = { name = { es = "Sobras Hierro Negro", en = "Dark Iron Scraps" }, drop = { 9219, 9439, 9024, 7033, 9438, 7034, 7035, 5846, 5844, 7026, 9017, 7025, 7029, 9268, 9692 }, pct = { [9219] = 20.0, [9439] = 16.4, [9024] = 14.0, [7033] = 10.0, [9438] = 9.4, [7034] = 9.3, [7035] = 8.5, [5846] = 7.8, [5844] = 7.6, [7026] = 7.5, [9017] = 7.2, [7025] = 6.8, [7029] = 6.5, [9268] = 6.4, [9692] = 6.1 }, o = "questie" }
  t[22529] = { name = { es = "Fronda indómita", en = "Savage Frond" }, drop = { 14303, 11458, 7139, 7138, 6509, 6511, 11464, 6510, 6512, 11462, 13021, 11459, 5881, 12220, 11461 }, pct = { [14303] = 28.0, [11458] = 23.9, [7139] = 18.3, [7138] = 17.1, [6509] = 11.3, [6511] = 11.0, [11464] = 8.4, [6510] = 6.5, [6512] = 6.4, [11462] = 6.3, [13021] = 4.2, [11459] = 3.6, [5881] = 3.4, [12220] = 3.0, [11461] = 2.7 }, o = "questie" }
  t[22637] = { name = { es = "Ídolo Hakkari primigenio", en = "Primal Hakkari Idol" }, drop = { 11380, 11382 }, pct = { [11380] = 92.3, [11382] = 89.5 }, o = "questie" }
  t[22682] = { name = { es = "Runa congelada", en = "Frozen Rune" }, obj = { 181287 }, o = "questie" }
  t[22683] = { name = { es = "Patrón: abrazo de Gaea", en = "Pattern: Gaea's Embrace" }, vendor = { 15179 }, o = "questie" }
  t[22708] = { name = { es = "Destino de Ramaladni", en = "Fate of Ramaladni" }, drop = { 15974, 15975, 15976, 15978, 15980, 15981, 16017, 16020, 16022, 16067, 16145, 16154, 16163, 16165, 16167 }, pct = { [15974] = 100.0, [15975] = 100.0, [15976] = 100.0, [15978] = 100.0, [15980] = 100.0, [15981] = 100.0, [16017] = 100.0, [16020] = 100.0, [16022] = 100.0, [16067] = 100.0, [16145] = 100.0, [16154] = 100.0, [16163] = 100.0, [16165] = 100.0, [16167] = 100.0 }, o = "questie" }
  t[22733] = { name = { es = "Cabeza del báculo Atiesh", en = "Staff Head of Atiesh" }, drop = { 15990 }, pct = { [15990] = 100.0 }, o = "questie" }
  t[22734] = { name = { es = "Base de Atiesh", en = "Base of Atiesh" }, drop = { 15727 }, pct = { [15727] = 100.0 }, o = "questie" }
  t[22766] = { vendor = { 15176 }, o = "questie" }
  t[22767] = { vendor = { 15176 }, o = "questie" }
  t[22768] = { vendor = { 15176 }, o = "questie" }
  t[22769] = { vendor = { 15293 }, o = "questie" }
  t[22770] = { vendor = { 15293 }, o = "questie" }
  t[22771] = { vendor = { 15293 }, o = "questie" }
  t[22772] = { name = { es = "Patrón: hombreras nemorosas", en = "Pattern: Sylvan Shoulders" }, vendor = { 15179 }, o = "questie" }
  t[22773] = { name = { es = "Patrón: corona nemorosa", en = "Pattern: Sylvan Crown" }, vendor = { 15179 }, o = "questie" }
  t[22774] = { name = { es = "Patrón: jubón nemoroso", en = "Pattern: Sylvan Vest" }, vendor = { 15179 }, o = "questie" }
  t[22892] = { name = { es = "Piedra necrótica oscura", en = "Dim Necrotic Stone" }, drop = { 16422, 16423, 16437, 16438 }, pct = { [16422] = 35.0, [16423] = 35.0, [16437] = 31.0, [16438] = 31.0 }, o = "questie" }
  t[23250] = { name = { es = "Concha prismática", en = "Prismatic Shell" }, drop = { 8408, 13896, 244188 }, pct = { [8408] = 100.0 }, o = "questie" }
  t[23567] = { name = { es = "DEPRECATED ITEM", en = "DEPRECATED ITEM" }, o = "questie" }
  t[190179] = { name = { es = "Corazón de Avelina", en = "Avelina's Heart" }, drop = { 185333 }, o = "questie" }
  t[190180] = { name = { es = "Corazón de Isaac", en = "Isaac's Heart" }, drop = { 185334 }, o = "questie" }
  t[190232] = { name = { es = "Pañuelo deshilachado", en = "Withered Scarf" }, drop = { 3782, 3784, 3931 }, pct = { [3782] = 5.0, [3784] = 5.0 }, o = "questie" }
  t[190309] = { name = { es = "Figurilla de madera", en = "Wooden Figurine" }, obj = { 375544 }, o = "questie" }
  t[203754] = { name = { es = "Archimago Antonidas: Autobiografía completa", en = "Archmage Antonidas: The Unabridged Autobiography" }, obj = { 386691 }, o = "questie" }
  t[203755] = { name = { es = "Diario de investigación del archimago Theocritus", en = "Archmage Theocritus' Research Journal" }, obj = { 386759 }, o = "questie" }
  t[206157] = { name = { es = "Carga de seforio de minería", en = "Seaforium Mining Charge" }, obj = { 403041 }, o = "questie" }
  t[207972] = { name = { es = "Lecciones de Ta'zo", en = "The Lessons of Ta'zo" }, obj = { 405149 }, o = "questie" }
  t[208185] = { name = { es = "Manual de metafísica del boticario", en = "The Apothecary's Metaphysical Primer" }, obj = { 405879 }, o = "questie" }
  t[208800] = { name = { es = "Baxtan: Sobre la magia destructiva", en = "Baxtan: On Destructive Magics" }, obj = { 407566 }, o = "questie" }
  t[208860] = { name = { es = "Rumi de Gnomeregan: Obras completas", en = "Rumi of Gnomeregan: The Collected Works" }, obj = { 408014 }, o = "questie" }
  t[209778] = { name = { es = "Sal de invocador", en = "Summoner's Salt" }, drop = { 334, 435, 436, 615, 4065, 4462, 4463, 4464, 214519 }, o = "questie" }
  t[209779] = { name = { es = "Mota de Mannoroth", en = "Mote of Mannoroth" }, drop = { 6071, 6073, 6115, 11697, 228906, 228909, 228911 }, o = "questie" }
  t[209843] = { name = { es = "Almanaque de Nar'thalas, vol. 74", en = "Nar'thalas Almanac, Vol. 74" }, obj = { 409496 }, o = "questie" }
  t[209844] = { name = { es = "Compendio de Dalaran, vol. 23", en = "The Dalaran Digest, Vol. 23" }, obj = { 409501 }, o = "questie" }
  t[209845] = { name = { es = "Encantamientos y embelesamientos", en = "Bewitchments and Glamours" }, obj = { 409562 }, o = "questie" }
  t[209846] = { name = { es = "Secretos de los soñadores", en = "Secrets of the Dreamers" }, obj = { 409692 }, o = "questie" }
  t[209847] = { name = { es = "Manual de sistemas arcánicos", en = "Arcanic Systems Manual" }, obj = { 409700 }, o = "questie" }
  t[209848] = { name = { es = "Pergaminos de Goaz", en = "Goaz Scrolls" }, obj = { 409717 }, o = "questie" }
  t[209849] = { name = { es = "Crímenes contra la anatomía", en = "Crimes Against Anatomy" }, obj = { 409735 }, o = "questie" }
  t[209850] = { name = { es = "Runas de los reyes hechiceros", en = "Runes of the Sorcerer-Kings" }, obj = { 409731 }, o = "questie" }
  t[209851] = { name = { es = "La furia de la tierra", en = "Fury of the Land" }, obj = { 409711 }, o = "questie" }
  t[209872] = { name = { es = "Yelmo de matadragones", en = "Dragonslayer's Helm" }, obj = { 409758 }, o = "questie" }
  t[209873] = { name = { es = "Escudo de matadragones", en = "Dragonslayer's Shield" }, obj = { 409754 }, o = "questie" }
  t[209874] = { name = { es = "Lanza de matadragones", en = "Dragonslayer's Lance" }, vendor = { 3180 }, o = "questie" }
  t[210177] = { name = { es = "Ataeric: sobre curiosidades Arcanas", en = "Ataeric: On Arcane Curiosities" }, obj = { 410299 }, o = "questie" }
  t[210178] = { name = { es = "Esquema: unidad de autorreciclaje de la trituradora", en = "Schematic: Shredder Autosalvage Unit" }, drop = { 643 }, o = "questie" }
  t[210187] = { name = { es = "Pedido de Ventura y Cía.", en = "Venture Co. Work Order" }, drop = { 3988, 3989, 3991, 3992, 3993, 5931 }, o = "questie" }
  t[210709] = { name = { es = "Receta: elixir de arrepentimiento fusionado", en = "Recipe: Elixir of Coalesced Regret" }, vendor = { 3134, 3537 }, o = "questie" }
  t[210953] = { name = { es = "Ojo de Bhossca", en = "Eye of Bhossca" }, obj = { 412261 }, o = "questie" }
  t[211247] = { name = { es = "Patrón: ataduras de Fénix", en = "Pattern: Phoenix Bindings" }, drop = { 4663 }, vendor = { 213077, 214070, 214096, 214098, 214099, 214101 }, o = "questie" }
  t[211269] = { name = { es = "Dibujo primitivo", en = "Primitive Drawing" }, drop = { 2701, 2715, 2716, 2717, 2718, 2719, 2720, 2892, 2893, 2894, 2906, 2907, 6733 }, o = "questie" }
  t[211293] = { drop = { 213795 }, o = "questie" }
  t[212230] = { name = { es = "Esquema: receptáculo de almas", en = "Schematic: Soul Vessel" }, vendor = { 213077, 214070, 214096, 214098, 214099, 214101 }, o = "questie" }
  t[212792] = { name = { es = "Ojo de la tormenta", en = "Eye of the Tempest" }, drop = { 216474 }, o = "questie" }
  t[213127] = { name = { es = "Notas místicas parciales", en = "Partial Mystical Notes" }, drop = { 780 }, o = "questie" }
  t[213165] = { name = { es = "Basiliscos: ¿hay que temer la petrificación?", en = "Basilisks: Should Petrification be Feared?" }, obj = { 421526 }, o = "questie" }
  t[213369] = { name = { es = "Cuero de tenue resplandor", en = "Faintly Glowing Leather" }, o = "questie" }
  t[213370] = { name = { es = "Restos de cuero irradiado", en = "Irradiated Leather Scraps" }, o = "questie" }
  t[213371] = { name = { es = "Caja de solución de gniodina contaminada", en = "Crate of Tainted Gniodine Solution" }, o = "questie" }
  t[213373] = { name = { es = "Chatarra reflectante", en = "Reflective Scrapmetal" }, o = "questie" }
  t[213376] = { name = { es = "Placas de veraplata de fondo bajo", en = "Low-Background Truesilver Plates" }, o = "questie" }
  t[213378] = { name = { es = "Microfilamento inestable", en = "Unstable Microfilament" }, o = "questie" }
  t[213379] = { name = { es = "Filamento Arcano hiperconductor", en = "Hyperconductive Arcano-Filament" }, o = "questie" }
  t[213381] = { name = { es = "Montón de engranajes manchados", en = "Pile of Tarnished Gears" }, o = "questie" }
  t[213383] = { name = { es = "Engranajes de veraplata pulidos", en = "Polished Truesilver Gears" }, o = "questie" }
  t[213422] = { drop = { 2562, 2564, 2566, 2567, 2569, 2570, 2571 }, o = "questie" }
  t[213526] = { name = { es = "Anca híbrida", en = "Hybrid Haunch" }, drop = { 2347, 2473, 2474 }, o = "questie" }
  t[213527] = { name = { es = "Mezcla de especias de contrabandista", en = "Smuggler's Spice Blend" }, obj = { 422911 }, o = "questie" }
  t[213566] = { drop = { 217588 }, o = "questie" }
  t[213567] = { drop = { 217590 }, o = "questie" }
  t[213568] = { drop = { 217589 }, o = "questie" }
  t[215141] = { name = { es = "Sigilo encantado: Innovación", en = "Enchanted Sigil: Innovation" }, vendor = { 217689 }, o = "questie" }
  t[215149] = { name = { es = "Patrón: monóculo de filamento Arcano gneurovinculado", en = "Pattern: Gneuro-Linked Arcano-Filament Monocle" }, vendor = { 217689 }, o = "questie" }
  t[215152] = { name = { es = "Patrón: capucha gneurovinculada brillante", en = "Pattern: Glowing Gneuro-Linked Cowl" }, vendor = { 217689 }, o = "questie" }
  t[215153] = { name = { es = "Esquema: bastión de veraplata giratorio", en = "Schematic: Whirling Truesilver Gearwall" }, vendor = { 217689 }, o = "questie" }
  t[215155] = { name = { es = "Diseño: casco antiinterferencias templado", en = "Plans: Tempered Interference-Negating Helmet" }, vendor = { 217689 }, o = "questie" }
  t[215156] = { name = { es = "Esquema: cinturón dorado hiperconductor", en = "Schematic: Hyperconductive Goldwrap" }, vendor = { 217689 }, o = "questie" }
  t[215163] = { name = { es = "Receta: poción de rejuvenecimiento ligeramente irradiada", en = "Recipe: Mildly-Irradiated Rejuvenation Potion" }, vendor = { 217689 }, o = "questie" }
  t[215367] = { name = { es = "Patrón: cuero de tenue resplandor", en = "Pattern: Faintly Glowing Leather" }, vendor = { 217689 }, o = "questie" }
  t[215368] = { name = { es = "Patrón: filamento Arcano hiperconductor", en = "Pattern: Hyperconductive Arcano-Filament" }, vendor = { 217689 }, o = "questie" }
  t[215369] = { name = { es = "Patrón: cordón de invocador", en = "Pattern: Invoker's Cord" }, drop = { 531 }, vendor = { 3364, 4168 }, o = "questie" }
  t[215370] = { name = { es = "Patrón: manto de invocador", en = "Pattern: Invoker's Mantle" }, drop = { 429 }, vendor = { 3364, 4168 }, o = "questie" }
  t[215383] = { name = { es = "Diseño: jaula cerebral de veraplata reflectante", en = "Plans: Reflective Truesilver Braincage" }, vendor = { 217689 }, o = "questie" }
  t[215384] = { name = { es = "Diseño: placas de veraplata de fondo bajo", en = "Plans: Low-Background Truesilver Plates" }, vendor = { 217689 }, o = "questie" }
  t[215422] = { name = { es = "Patrón: almófar de escamas hiperconductoras brillante", en = "Pattern: Glowing Hyperconductive Scale Coif" }, vendor = { 217689 }, o = "questie" }
  t[215423] = { name = { es = "Patrón: caperuza de canalizador gneuroconductora", en = "Pattern: Gneuro-Conductive Channeler's Hood" }, vendor = { 217689 }, o = "questie" }
  t[215424] = { name = { es = "Patrón: caperuza de escamas resistente a la radiación", en = "Pattern: Rad-Resistant Scale Hood" }, vendor = { 217689 }, o = "questie" }
  t[215429] = { name = { es = "Esquema: engranajes de veraplata pulidos", en = "Schematic: Polished Truesilver Gears" }, vendor = { 217689 }, o = "questie" }
  t[215430] = { name = { es = "Restos radiactivos de Gnomeregan", en = "Gnomeregan Fallout" }, drop = { 6206, 6207, 6211, 6220, 6226, 6227, 6230, 6232, 6233, 6234, 6329, 215728, 216668, 217280, 218242 }, o = "questie" }
  t[215431] = { name = { es = "Esquema: bomba de radiación de alto rendimiento", en = "Schematic: High-Yield Radiation Bomb" }, vendor = { 217689 }, o = "questie" }
  t[215432] = { name = { es = "Esquema: bomba de radiación para tontos", en = "Schematic: Ez-Thro Radiation Bomb" }, vendor = { 217689 }, o = "questie" }
  t[215433] = { name = { es = "Receta: gniodina aislante", en = "Recipe: Insulating Gniodine" }, vendor = { 217689 }, o = "questie" }
  t[215683] = { name = { es = "Geomancia: la dura realidad", en = "Geomancy: The Stone-Cold Truth" }, obj = { 423895 }, o = "questie" }
  t[215815] = { name = { es = "Magias defensivas para novatos", en = "Defensive Magics 101" }, obj = { 423896 }, o = "questie" }
  t[215816] = { name = { es = "Una red de mentiras: desmontando mitos y leyendas", en = "A Web of Lies: Debunking Myths and Legends" }, obj = { 423897 }, o = "questie" }
  t[215817] = { name = { es = "Los demonios y tú", en = "Demons and You" }, obj = { 423898 }, o = "questie" }
  t[215820] = { name = { es = "Momias: guía para una no-muerte desagradable", en = "Mummies: A Guide to the Unsavory Undead" }, obj = { 423899 }, o = "questie" }
  t[215822] = { name = { es = "¡RwlRwlRwlRwl!", en = "RwlRwlRwlRwl!" }, obj = { 423900 }, o = "questie" }
  t[216616] = { name = { es = "Llave de la jaula del complejo", en = "Compound Cage Key" }, drop = { 813, 939, 978 }, o = "questie" }
  t[216617] = { name = { es = "Uniforme de luchador Kurzen", en = "Kurzen Fighter's Uniform" }, obj = { 424002 }, o = "questie" }
  t[217244] = { name = { es = "Patrón: toga de seda carmesí", en = "Pattern: Crimson Silk Robe" }, vendor = { 6568 }, o = "questie" }
  t[217249] = { name = { es = "Patrón: cinturón de seda terránea", en = "Pattern: Earthen Silk Belt" }, drop = { 92, 587, 684, 690, 697, 766, 780, 1096, 2242, 2254, 2287, 2566, 2570, 2588, 2726 }, obj = { 2857, 75296, 75300 }, o = "questie" }
  t[217251] = { name = { es = "Patrón: sobrehombros de seda carmesíes", en = "Pattern: Crimson Silk Shoulders" }, drop = { 978, 1152, 1557, 2246, 2253, 2256, 2287, 2588, 2735, 2740, 2742, 3983, 4286, 4287, 4288 }, obj = { 2857, 75299, 75300, 141596 }, o = "questie" }
  t[217254] = { name = { es = "Patrón: botas del encantador", en = "Pattern: Boots of the Enchanter" }, drop = { 686, 938, 2371, 2377, 2589, 2743, 3752, 4097, 4133, 4143, 4286, 4287, 4288, 4290, 4291 }, obj = { 2855, 74448, 75296, 75299, 75300 }, o = "questie" }
  t[217258] = { name = { es = "Patrón: capucha de encantador", en = "Pattern: Enchanter's Cowl" }, vendor = { 2670, 12246 }, o = "questie" }
  t[217260] = { name = { es = "Patrón: máscara de gran vudú", en = "Pattern: Big Voodoo Mask" }, drop = { 709, 2569, 2783, 4295, 4298, 4299, 4300, 4301, 4357, 4399, 4540, 4846, 4860, 5226, 5278 }, obj = { 4149, 141979 }, o = "questie" }
  t[217262] = { name = { es = "Patrón: toga de gran vudú", en = "Pattern: Big Voodoo Robe" }, drop = { 597, 687, 1490, 1558, 2640, 2725, 2926, 4289, 4295, 4300, 4301, 4363, 4379, 4399, 4540 }, obj = { 2560 }, o = "questie" }
  t[217264] = { name = { es = "Patrón: brazales de cuero de guardián", en = "Pattern: Guardian Leather Bracers" }, drop = { 660, 687, 690, 691, 696, 2241, 2256, 2287, 2588, 2723, 2726, 3975, 4286, 4287, 4289 }, obj = { 2857, 75296, 75299 }, o = "questie" }
  t[217266] = { name = { es = "Patrón: cinturón de guardián", en = "Pattern: Guardian Belt" }, obj = { 75299 }, o = "questie" }
  t[217271] = { name = { es = "Patrón: guantes de escamas de tortuga", en = "Pattern: Turtle Scale Gloves" }, drop = { 772, 2545, 2907, 4286, 4289, 4292, 4295, 4298, 4299, 4301, 4302, 4324, 4362, 4468, 4540 }, obj = { 2560, 4149, 75300, 141596, 141979 }, vendor = { 7852, 7854 }, o = "questie" }
  t[217276] = { name = { es = "Diseño: botas de escamas doradas", en = "Plans: Golden Scale Boots" }, drop = { 4292 }, o = "questie" }
  t[217278] = { name = { es = "Diseño: loriga de escamas doradas", en = "Plans: Golden Scale Cuirass" }, drop = { 769, 772, 1907, 2240, 2408, 2566, 2569, 2571, 2585, 2588, 2761, 2928, 4151, 4286, 4287 }, obj = { 2857, 75299, 75300 }, o = "questie" }
  t[217280] = { name = { es = "Diseño: almófar de escamas doradas", en = "Plans: Golden Scale Coif" }, vendor = { 5411 }, o = "questie" }
  t[217282] = { name = { es = "Diseño: espada ancha de acero lunar", en = "Plans: Moonsteel Broadsword" }, vendor = { 2482 }, o = "questie" }
  t[217284] = { name = { es = "Diseño: sobrehombros de escamas doradas", en = "Plans: Golden Scale Shoulders" }, drop = { 2358, 2565, 4286, 4287, 4288, 4291, 4292, 4295, 4298, 4299, 4304, 4308, 4540, 6206, 6426 }, obj = { 74448, 75296, 75299, 75300 }, o = "questie" }
  t[217286] = { name = { es = "Diseño: leotardos de escamas doradas", en = "Plans: Golden Scale Leggings" }, drop = { 702, 879, 920, 938, 1085, 2241, 2249, 2407, 2628, 2762, 4101, 4283, 4286, 4287, 4288 }, obj = { 2852, 2855, 75296, 75299, 75300 }, o = "questie" }
  t[217399] = { name = { es = "Receta: elixir Arcano inferior", en = "Recipe: Lesser Arcane Elixir" }, vendor = { 213077, 214070, 214096, 214098, 214099, 214101 }, o = "questie" }
  t[217609] = { name = { es = "Dije de Kazdor", en = "Talisman of Kazdor" }, obj = { 433596 }, o = "questie" }
  t[219402] = { name = { es = "Escama de dragón tocada por el Sueño", en = "Dream-Touched Dragonscale" }, drop = { 221176, 221200, 221204 }, o = "questie" }
  t[219404] = { name = { es = "Guadañasombría", en = "Shadowscythe" }, obj = { 441114 }, o = "questie" }
  t[219405] = { name = { es = "Manuscrito de magi ogro", en = "Ogre Magi Text" }, obj = { 441113 }, o = "questie" }
  t[219406] = { name = { es = "Huevo de dragón verde sin eclosionar", en = "Unhatched Green Dragon Egg" }, obj = { 441119 }, o = "questie" }
  t[220166] = { name = { es = "Núcleo infernal ígneo", en = "Fiery Infernal Core" }, drop = { 7135, 7136 }, o = "questie" }
  t[220167] = { name = { es = "Polvo de sepultura fulgurante", en = "Shimmering Grave Dust" }, obj = { 441222 }, o = "questie" }
  t[220168] = { name = { es = "Cerveza fundida de triple elaboración", en = "Triple-Brewed Molten Lager" }, vendor = { 9499 }, o = "questie" }
  t[220213] = { name = { es = "Sangre de vida vil", en = "Fel Lifeblood" }, drop = { 221740 }, o = "questie" }
  t[220214] = { name = { es = "Eslabón de cadena infernal", en = "Infernal Chain Link" }, drop = { 6004, 6005, 6006, 6007, 6008, 6009 }, o = "questie" }
  t[220345] = { name = { es = "Brujería sanguina", en = "Sanguine Sorcery" }, obj = { 441247 }, o = "questie" }
  t[220346] = { name = { es = "Leyendas de los Sabiomar", en = "Legends of the Tidesages" }, obj = { 441248 }, o = "questie" }
  t[220347] = { name = { es = "Lo liminal y lo arcano", en = "The Liminal and the Arcane" }, obj = { 441249 }, o = "questie" }
  t[220348] = { name = { es = "Etiqueta cotidiana", en = "Everyday Etiquette" }, obj = { 441250 }, o = "questie" }
  t[220349] = { name = { es = "Diseño de Fraguapiedra", en = "Stonewrought Design" }, obj = { 441251 }, o = "questie" }
  t[220350] = { name = { es = "Viajes venenosos", en = "Venomous Journeys" }, obj = { 441252 }, o = "questie" }
  t[220352] = { name = { es = "Mente metálica", en = "A Mind of Metal" }, obj = { 441253 }, o = "questie" }
  t[220353] = { name = { es = "Códice de conjurador", en = "Conjurer's Codex" }, obj = { 441254 }, o = "questie" }
  t[221336] = { name = { es = "Esquema: casco de minero goblin", en = "Schematic: Goblin Mining Helmet" }, vendor = { 222261 }, o = "questie" }
  t[221359] = { name = { es = "Pluma de lechubestia prístina", en = "Pristine Owlbeast Quill" }, drop = { 2927, 2928, 2929 }, o = "questie" }
  t[221360] = { name = { es = "Papiro farraki", en = "Farraki Papyrus" }, drop = { 7286 }, obj = { 128308, 128403 }, o = "questie" }
  t[221361] = { name = { es = "Resina de Zukk'ash", en = "Zukk'ash Resin" }, drop = { 5244, 5245, 5246, 5247 }, o = "questie" }
  t[223163] = { name = { es = "Fórmula: pergamino de alivio espacial", en = "Formula: Scroll of Spatial Mending" }, drop = { 223340, 223543, 223544, 230146 }, o = "questie" }
  t[227686] = { name = { es = "Martillo de guerra ornamentado", en = "Ornate Warhammer" }, obj = { 461639 }, o = "questie" }
  t[227687] = { name = { es = "Diente de oro favorito de Orthas", en = "Orthas' Favorite Gold Tooth" }, vendor = { 214954 }, o = "questie" }
  t[227690] = { name = { es = "Piedra rúnica necrótica", en = "Necrotic Runestone" }, drop = { 10438 }, o = "questie" }
  t[227898] = { name = { es = "Patrón: coraza de escamas de dragón azul pulida", en = "Pattern: Honed Blue Dragonscale Breastplate" }, vendor = { 12957 }, o = "questie" }
  t[227899] = { name = { es = "Patrón: sobrehombros de escamas de dragón azul pulidos", en = "Pattern: Honed Blue Dragonscale Shoulders" }, drop = { 6146 }, o = "questie" }
  t[227901] = { name = { es = "Diseño: placa Hierro Negro templada", en = "Plans: Tempered Dark Iron Plate" }, drop = { 9543 }, o = "questie" }
  t[227902] = { name = { es = "Patrón: coraza de escamas de dragón negro endurecida", en = "Pattern: Hardened Black Dragonscale Breastplate" }, vendor = { 9499 }, o = "questie" }
  t[227903] = { name = { es = "Patrón: leotardos de escamas de dragón negro endurecidos", en = "Pattern: Hardened Black Dragonscale Leggings" }, drop = { 8903 }, o = "questie" }
  t[227904] = { name = { es = "Patrón: sobrehombros de escamas de dragón negro endurecidos", en = "Pattern: Hardened Black Dragonscale Shoulders" }, drop = { 8898 }, o = "questie" }
  t[227905] = { name = { es = "Diseño: martillo de tormenta magistral de jinete celeste", en = "Plans: Skyrider's Masterwork Stormhammer" }, drop = { 1853, 6109, 10184, 10363, 10440, 230302 }, o = "questie" }
  t[227906] = { name = { es = "Patrón: coraza volcánica magistral", en = "Pattern: Masterwork Volcanic Breastplate" }, drop = { 9259 }, o = "questie" }
  t[227907] = { name = { es = "Patrón: sobrehombros volcánicos magistrales", en = "Pattern: Masterwork Volcanic Shoulders" }, drop = { 9260 }, o = "questie" }
  t[227908] = { name = { es = "Patrón: leotardos volcánicos magistrales", en = "Pattern: Masterwork Volcanic Leggings" }, drop = { 7035 }, o = "questie" }
  t[227910] = { name = { es = "Patrón: capa cromática brillante", en = "Pattern: Brilliant Chromatic Cloak" }, obj = { 179501 }, o = "questie" }
  t[228114] = { name = { es = "Diseño: segadora de arcanita refinada", en = "Plans: Refined Arcanite Reaper" }, drop = { 1853, 6109, 10184, 10363, 10440, 230302 }, o = "questie" }
  t[228117] = { name = { es = "Diseño: campeona de arcanita refinada", en = "Plans: Refined Arcanite Champion" }, drop = { 1853, 6109, 10184, 10363, 10440, 230302 }, o = "questie" }
  t[228119] = { name = { es = "Patrón: guanteletes de núcleo demoníaco", en = "Pattern: Devilcore Gauntlets" }, drop = { 6584 }, o = "questie" }
  t[228120] = { name = { es = "Patrón: leotardos de núcleo demoníaco", en = "Pattern: Devilcore Leggings" }, drop = { 6584 }, o = "questie" }
  t[228121] = { name = { es = "Patrón: bolsa de paño rúnico reforzada de cuero", en = "Pattern: Leather-Reinforced Runecloth Bag" }, vendor = { 227853 }, o = "questie" }
  t[228132] = { name = { es = "Patatas no-muertas", en = "Undead Potatoes" }, obj = { 463213 }, o = "questie" }
  t[228133] = { name = { es = "¿Magma o lava?", en = "Magma or Lava?" }, obj = { 463206 }, o = "questie" }
  t[228134] = { name = { es = "Guía completa del norte de Kalimdor", en = "Northern Kalimdor - A Comprehensive Guide" }, obj = { 463209 }, o = "questie" }
  t[228135] = { name = { es = "Estudio de la Luz", en = "A Study of the Light" }, obj = { 463207 }, o = "questie" }
  t[228136] = { name = { es = "¡Ca-bum!", en = "Ka-Boom!" }, obj = { 463214 }, o = "questie" }
  t[228138] = { name = { es = "El caballero y la doncella", en = "The Knight and the Lady" }, obj = { 463208 }, o = "questie" }
  t[228140] = { name = { es = "La Plaga: ¿Amenaza no-muerta o incomprendida?", en = "Scourge: Undead Menace or Misunderstood?" }, obj = { 463212 }, o = "questie" }
  t[228141] = { name = { es = "Nigromancia para principiantes", en = "Necromancy 101" }, obj = { 463211 }, o = "questie" }
  t[228250] = { name = { es = "Diseño: guanteletes de bastión recios", en = "Plans: Stronger-hold Gauntlets" }, drop = { 6109, 8717, 10184, 11583, 12474, 15264, 15325, 15327, 15981, 16449, 16453, 228721, 228969, 228970, 230302 }, o = "questie" }
  t[228276] = { name = { es = "Patrón: capa cambiante magistral", en = "Pattern: Mastercrafted Shifting Cloak" }, obj = { 179501 }, o = "questie" }
  t[228301] = { name = { es = "Patrón: avambrazos de Vuelo presto", en = "Pattern: Swift Flight Vambraces" }, obj = { 179501 }, o = "questie" }
  t[228303] = { name = { es = "Patrón: toga de tela lunar incandescente", en = "Pattern: Incandescent Mooncloth Robe" }, vendor = { 14371 }, o = "questie" }
  t[228309] = { name = { es = "Patrón: coraza de escamas de dragón verde viviente", en = "Pattern: Living Green Dragonscale Breastplate" }, vendor = { 11874 }, o = "questie" }
  t[228310] = { name = { es = "Diseño: guardia de Escarcha endurecida", en = "Plans: Hardened Frostguard" }, drop = { 1853, 6109, 10184, 10363, 10440, 230302 }, o = "questie" }
  t[228312] = { name = { es = "Diseño: malla invencible", en = "Plans: Invincible Mail" }, drop = { 10899 }, o = "questie" }
  t[228313] = { name = { es = "Diseño: guanteletes de tempestad", en = "Plans: Tempest Gauntlets" }, drop = { 6109, 7040, 7429, 9819, 10184, 10471, 11372, 11583, 14303, 14825, 15233, 15325, 228721, 228969, 230302 }, obj = { 153464 }, vendor = { 11278 }, o = "questie" }
  t[228314] = { name = { es = "Diseño: cimera del gran jefe", en = "Plans: Warcrest of the Great Chief" }, drop = { 6109, 10184, 10400, 10417, 11583, 12474, 15230, 15233, 15240, 15324, 16193, 228721, 228969, 230302, 234880 }, o = "questie" }
  t[228315] = { name = { es = "Diseño: hoja sabia del archimago", en = "Plans: Sageblade of the Archmagus" }, drop = { 6109, 10318, 10417, 11583, 11666, 12101, 12464, 15247, 15264, 15323, 15355, 16021, 228721, 228728, 228969 }, o = "questie" }
  t[228316] = { name = { es = "Patrón: jubón de tela lunar incandescente", en = "Pattern: Incandescent Mooncloth Vest" }, drop = { 6109, 9819, 10184, 10382, 10408, 10422, 10488, 10742, 11361, 11464, 11583, 11741, 12076, 13036, 13996 }, obj = { 153464 }, o = "questie" }
  t[228317] = { name = { es = "Patrón: aro de tela lunar incandescente", en = "Pattern: Incandescent Mooncloth Circlet" }, drop = { 6109, 8717, 10184, 11356, 11667, 12467, 15264, 15978, 16193, 228721, 228969, 228970, 230302, 234880, 235180 }, o = "questie" }
  t[228318] = { name = { es = "Patrón: leotardos de tela lunar incandescente", en = "Pattern: Incandescent Mooncloth Leggings" }, drop = { 6109, 8903, 8904, 9717, 10184, 10423, 10430, 11043, 11357, 11583, 11658, 11721, 11733, 14825, 14880 }, o = "questie" }
  t[228319] = { name = { es = "Patrón: faja de perspicacia Arcana", en = "Pattern: Girdle of Arcane Insight" }, obj = { 179501 }, o = "questie" }
  t[228477] = { name = { es = "Patrón: cinturón bordado del archimago", en = "Pattern: Embroidered Belt of the Archmage" }, obj = { 179501 }, o = "questie" }
  t[228979] = { name = { es = "Sigilo encantado: Agua corriente", en = "Enchanted Sigil: Flowing Waters" }, vendor = { 13278 }, o = "questie" }
  t[228982] = { name = { es = "Fórmula: encantar escudo: ley de la naturaleza", en = "Formula: Enchant Shield - Law of Nature" }, vendor = { 11557 }, o = "questie" }
  t[228993] = { name = { es = "Patrón: bolsa sin fondo", en = "Pattern: Bottomless Bag" }, drop = { 6109, 10184, 10371, 11583, 11658, 12467, 15233, 15264, 16020, 228721, 228969, 228970, 230302, 234762, 234880 }, o = "questie" }
  t[232434] = { name = { es = "Manual: venda de paño rúnico densa", en = "Manual: Dense Runecloth Bandage" }, vendor = { 17068, 17070 }, o = "questie" }
  t[232437] = { name = { es = "Receta: sopa de Garranegra", en = "Recipe: Darkclaw Bisque" }, vendor = { 17068, 17070 }, o = "questie" }
  t[232443] = { name = { es = "Receta: branquirrojo ahumado", en = "Recipe: Smoked Redgill" }, vendor = { 17068, 17070 }, o = "questie" }
  t[232610] = { name = { es = "Fórmula: abrillantador trol magnífico", en = "Formula: Magnificent Trollshine" }, vendor = { 14921 }, o = "questie" }
  t[234012] = { name = { es = "Cardo de la colmena", en = "Hive Thistle" }, o = "questie" }
  t[234271] = { drop = { 234193 }, vendor = { 15419 }, o = "questie" }
  t[234272] = { vendor = { 15419 }, o = "questie" }
  t[238057] = { name = { es = "Cabeza de Krellian", en = "Krellian's Head" }, drop = { 8408 }, o = "questie" }
  t[238244] = { name = { es = "Tablilla de creación", en = "Tablet of Creation" }, obj = { 524260 }, o = "questie" }
  t[238245] = { name = { es = "Tablilla de manipulación", en = "Tablet of Manipulation" }, obj = { 524284 }, o = "questie" }
  t[238246] = { name = { es = "Tablilla de poder", en = "Tablet of Power" }, obj = { 524298 }, o = "questie" }
  t[238298] = { name = { es = "Patrón: caperuza de augur Escarlata", en = "Pattern: Scarlet Augur's Hood" }, drop = { 241006 }, o = "questie" }
  t[238299] = { name = { es = "Patrón: manto de augur Escarlata", en = "Pattern: Scarlet Augur's Mantle" }, drop = { 240794, 241006 }, o = "questie" }
  t[238300] = { name = { es = "Patrón: vestimentas de augur Escarlata", en = "Pattern: Scarlet Augur's Vestments" }, drop = { 240812, 241006 }, o = "questie" }
  t[238301] = { name = { es = "Patrón: puños de augur Escarlata", en = "Pattern: Scarlet Augur's Cuffs" }, drop = { 9452, 240779, 240781, 240782, 240783, 240785, 240787, 240788, 240789, 240793, 240797, 240798, 240799, 240801, 240802 }, o = "questie" }
  t[238302] = { name = { es = "Patrón: mitones de augur Escarlata", en = "Pattern: Scarlet Augur's Mitts" }, drop = { 9447, 240779, 240781, 240785, 240787, 240788, 240793, 240796, 240797, 240798, 240799, 240801, 240802, 241119, 241120 }, o = "questie" }
  t[238303] = { name = { es = "Patrón: correa de augur Escarlata", en = "Pattern: Scarlet Augur's Strap" }, drop = { 9447, 240779, 240781, 240785, 240786, 240787, 240793, 240798, 240801, 240802, 241119, 241120, 241121, 241122, 241123 }, o = "questie" }
  t[238304] = { name = { es = "Patrón: leotardos de augur Escarlata", en = "Pattern: Scarlet Augur's Leggings" }, drop = { 240779, 240781, 240785, 240786, 240789, 240793, 240797, 240798, 240801, 240802, 241048, 241119, 241120, 241121, 241122 }, o = "questie" }
  t[238305] = { name = { es = "Patrón: suelas de augur Escarlata", en = "Pattern: Scarlet Augur's Soles" }, drop = { 9448, 240779, 240781, 240782, 240785, 240786, 240787, 240788, 240789, 240793, 240796, 240798, 240799, 240800, 240801 }, o = "questie" }
  t[238306] = { name = { es = "Patrón: bandana de infiltrado Escarlata", en = "Pattern: Scarlet Infiltrator's Bandana" }, drop = { 241006 }, o = "questie" }
  t[238307] = { name = { es = "Patrón: hombreras de infiltrado Escarlata", en = "Pattern: Scarlet Infiltrator's Shoulderpads" }, drop = { 240794, 241006 }, o = "questie" }
  t[238308] = { name = { es = "Patrón: jubón de infiltrado Escarlata", en = "Pattern: Scarlet Infiltrator's Vest" }, drop = { 240812, 241006 }, o = "questie" }
  t[238309] = { name = { es = "Patrón: brazales de infiltrado Escarlata", en = "Pattern: Scarlet Infiltrator's Bracers" }, drop = { 9452, 240781, 240782, 240783, 240785, 240787, 240788, 240789, 240793, 240797, 240798, 240801, 240802, 241119, 241120 }, o = "questie" }
  t[238310] = { name = { es = "Patrón: guantes de infiltrado Escarlata", en = "Pattern: Scarlet Infiltrator's Gloves" }, drop = { 240779, 240781, 240785, 240789, 240793, 240798, 240800, 240801, 240802, 241119, 241120, 241121, 241122, 241123, 241406 }, o = "questie" }
  t[238311] = { name = { es = "Patrón: cinturón de infiltrado Escarlata", en = "Pattern: Scarlet Infiltrator's Belt" }, drop = { 240779, 240781, 240782, 240785, 240786, 240787, 240789, 240793, 240796, 240798, 240799, 240801, 240802, 241048, 241119 }, o = "questie" }
  t[238312] = { name = { es = "Patrón: pantalones de infiltrado Escarlata", en = "Pattern: Scarlet Infiltrator's Trousers" }, drop = { 240779, 240781, 240782, 240783, 240789, 240793, 240796, 240798, 240801, 240802, 241119, 241120, 241121, 241122, 241123 }, o = "questie" }
  t[238313] = { name = { es = "Patrón: zapatos de infiltrado Escarlata", en = "Pattern: Scarlet Infiltrator's Shoes" }, drop = { 240781, 240782, 240783, 240785, 240786, 240787, 240793, 240797, 240798, 240799, 240802, 241048, 241119, 241120, 241121 }, o = "questie" }
  t[238314] = { name = { es = "Patrón: almófar de cazador Escarlata", en = "Pattern: Scarlet Huntsman's Coif" }, drop = { 241006 }, o = "questie" }
  t[238315] = { name = { es = "Patrón: espaldares de cazador Escarlata", en = "Pattern: Scarlet Huntsman's Pauldrons" }, drop = { 240794, 241006 }, o = "questie" }
  t[238316] = { name = { es = "Patrón: cadena de cazador Escarlata", en = "Pattern: Scarlet Huntsman's Chain" }, drop = { 240812, 241006 }, o = "questie" }
  t[238317] = { name = { es = "Patrón: guardamuñecas de cazador Escarlata", en = "Pattern: Scarlet Huntsman's Wristguards" }, drop = { 240781, 240784, 240785, 240786, 240787, 240788, 240793, 240796, 240797, 240798, 240802, 241048, 241119, 241120, 241121 }, o = "questie" }
  t[238318] = { name = { es = "Patrón: manoplas de cazador Escarlata", en = "Pattern: Scarlet Huntsman's Handguards" }, drop = { 240779, 240781, 240783, 240785, 240787, 240793, 240797, 240798, 240799, 240800, 240801, 240802, 241119, 241120, 241121 }, o = "questie" }
  t[238319] = { name = { es = "Patrón: cinto de cazador Escarlata", en = "Pattern: Scarlet Huntsman's Clasp" }, drop = { 9449, 240781, 240782, 240785, 240787, 240788, 240789, 240793, 240797, 240798, 240800, 240801, 240802, 241119, 241120 }, o = "questie" }
  t[238320] = { name = { es = "Patrón: musleras de cazador Escarlata", en = "Pattern: Scarlet Huntsman's Legguards" }, drop = { 9450, 240779, 240781, 240785, 240786, 240788, 240793, 240798, 240800, 240801, 240802, 241119, 241120, 241121, 241122 }, o = "questie" }
  t[238321] = { name = { es = "Patrón: botas de cazador Escarlata", en = "Pattern: Scarlet Huntsman's Boots" }, drop = { 240781, 240782, 240783, 240785, 240786, 240787, 240793, 240798, 240802, 241119, 241120, 241121, 241122, 241123, 241406 }, o = "questie" }
  t[238322] = { name = { es = "Diseño: casco de soldado Escarlata", en = "Plans: Scarlet Soldier's Helmet" }, drop = { 241006 }, o = "questie" }
  t[238323] = { name = { es = "Diseño: bufas de soldado Escarlata", en = "Plans: Scarlet Soldier's Spaulders" }, drop = { 240794, 241006 }, o = "questie" }
  t[238324] = { name = { es = "Diseño: peto de soldado Escarlata", en = "Plans: Scarlet Soldier's Chestplate" }, drop = { 240812, 241006 }, o = "questie" }
  t[238325] = { name = { es = "Diseño: protectores de soldado Escarlata", en = "Plans: Scarlet Soldier's Protectors" }, drop = { 9448, 240779, 240781, 240782, 240785, 240789, 240793, 240798, 240799, 240800, 240801, 240802, 241120, 241121, 241122 }, o = "questie" }
  t[238326] = { name = { es = "Diseño: mandiletes de soldado Escarlata", en = "Plans: Scarlet Soldier's Grips" }, drop = { 9448, 240779, 240781, 240782, 240785, 240787, 240788, 240793, 240797, 240798, 240800, 240801, 240802, 241119, 241120 }, o = "questie" }
  t[238327] = { name = { es = "Diseño: guardarrenes de soldado Escarlata", en = "Plans: Scarlet Soldier's Waistguard" }, drop = { 9447, 240779, 240781, 240782, 240783, 240784, 240785, 240787, 240796, 240797, 240798, 240800, 240801, 240802, 241119 }, o = "questie" }
  t[238328] = { name = { es = "Diseño: quijotes de soldado Escarlata", en = "Plans: Scarlet Soldier's Legplates" }, drop = { 240781, 240783, 240785, 240789, 240793, 240798, 240799, 240801, 240802, 241119, 241120, 241121, 241122, 241123, 241406 }, o = "questie" }
  t[238329] = { name = { es = "Diseño: apisonadoras de soldado Escarlata", en = "Plans: Scarlet Soldier's Stompers" }, drop = { 9447, 240781, 240785, 240786, 240789, 240793, 240797, 240798, 240801, 240802, 241119, 241120, 241121, 241122, 241123 }, o = "questie" }
  t[238345] = { name = { es = "Llave de lady Sesspira", en = "Lady Sesspira's Key" }, drop = { 239942 }, o = "questie" }
  t[238347] = { name = { es = "Bastón de la archimaga Selwyn", en = "Staff of Archmage Selwyn" }, obj = { 524759 }, o = "questie" }
  t[238385] = { name = { es = "Cristal de memoria", en = "Memory Crystal" }, drop = { 239971 }, o = "questie" }
  t[238463] = { name = { es = "Pellejo de Pezuñamusgo", en = "Mosshoof Hide" }, drop = { 8759, 8760, 8761 }, o = "questie" }
  t[238503] = { name = { es = "Miel silvestre", en = "Wild Honey" }, drop = { 236028 }, o = "questie" }
  t[238507] = { name = { es = "Filete de tiburón mamut", en = "Mammoth Shark Steak" }, drop = { 12125, 267072 }, o = "questie" }
  t[238517] = { name = { es = "Marca de la reina", en = "Mark of the Queen" }, obj = { 525677 }, o = "questie" }
  t[239016] = { name = { es = "Sales sagradas", en = "Holy Salts" }, drop = { 240998, 241119, 241120, 241121, 241122, 241123, 241877, 242367, 242757 }, o = "questie" }
  t[239017] = { name = { es = "Especias exquisitas", en = "Exquisite Spices" }, o = "questie" }
  t[243203] = { name = { es = "Cristal enorme", en = "Humongous Crystal" }, drop = { 6146, 6147, 6148 }, o = "questie" }
  t[246213] = { name = { es = "Madera recia", en = "Sturdy Lumber" }, obj = { 554626 }, o = "questie" }
  t[246680] = { name = { es = "Varita succionadora de maná", en = "Mana-Siphoning Wand" }, drop = { 246920, 250448, 259620 }, o = "questie" }
  t[246684] = { name = { es = "Fragmento de tesoro de los Altonato", en = "Highborne Treasure Fragment" }, drop = { 247470 }, obj = { 556367 }, o = "questie" }
  t[246721] = { name = { es = "Sello del guerrero", en = "Seal of the Warrior" }, drop = { 246991 }, o = "questie" }
  t[246722] = { name = { es = "Sello del forestal", en = "Seal of the Ranger" }, drop = { 247013, 252865 }, o = "questie" }
  t[246725] = { name = { es = "Sello del celador", en = "Seal of the Warden" }, drop = { 247006 }, o = "questie" }
  t[246780] = { name = { es = "Corazón de Vek'zol", en = "Heart of Vek'zol" }, drop = { 247015 }, o = "questie" }
  t[246888] = { name = { es = "Cristal enorme", en = "Humongous Crystal" }, drop = { 6146, 6147, 6148 }, o = "questie" }
  t[246938] = { name = { es = "Lágrima de Mennar", en = "Tear of Mennar" }, drop = { 247972 }, o = "questie" }
  t[247786] = { name = { es = "Mota de magia", en = "Mote of Magic" }, vendor = { 1318, 3012, 3346, 4228, 4617, 5158, 5757, 5758, 15419, 257004, 257020 }, o = "questie" }
  t[247805] = { name = { es = "Suministros de encantamiento robados", en = "Stolen Enchanting Supplies" }, obj = { 561159 }, o = "questie" }
  t[247813] = { name = { es = "Sierra empapada", en = "Waterlogged Saw" }, obj = { 562103 }, o = "questie" }
  t[247816] = { name = { es = "Herramientas de minería", en = "Mining Tools" }, obj = { 562114 }, o = "questie" }
  t[247817] = { name = { es = "Hacha empapada", en = "Waterlogged Axe" }, obj = { 562105 }, o = "questie" }
  t[247818] = { name = { es = "Caja de herramientas empapada", en = "Waterlogged Toolbox" }, obj = { 562106 }, o = "questie" }
  t[247839] = { name = { es = "Libro robado", en = "Stolen Book" }, drop = { 257, 6, 80, 246249, 246252, 246258 }, pct = { [257] = 19.0, [6] = 18.2 }, seen = { 257, 6 }, o = "questie" }
  t[247877] = { name = { es = "Pelambre de lobo tosca", en = "Rough Wolf Pelt" }, drop = { 1922, 118 }, pct = { [1922] = 35.7 }, seen = { 1922 }, o = "questie" }
  t[247886] = { name = { es = "Saco de libros con \"imágenes\"", en = "Sack of \"Picture\" Books" }, drop = { 248362 }, seen = { 248362 }, o = "questie" }
  t[248001] = { name = { es = "Libro perdido", en = "Lost Book" }, drop = { 475, 40 }, pct = { [475] = 17.4, [40] = 6.1 }, seen = { 475, 40 }, o = "questie" }
  t[248002] = { name = { es = "Álbum de fotos: diversión con elementales", en = "Picture Book: Fun with Elementals" }, drop = { 248464 }, seen = { 248464 }, o = "questie" }
  t[248003] = { name = { es = "Geomancia para zahoríes curiosos y jóvenes", en = "Geomancy for Curious Young Wizards" }, drop = { 248474, 476 }, seen = { 248474 }, o = "questie" }
  t[248004] = { name = { es = "Explicación Arcana: la magia en pocas palabras", en = "Arcane Explainer: Magical Stuff in Simple Words" }, drop = { 471, 476 }, seen = { 471 }, o = "questie" }
  t[248815] = { name = { es = "Mena de torio pesado", en = "Heavy Thorium Ore" }, obj = { 566779 }, o = "questie" }
  t[248819] = { name = { es = "Cristal vil", en = "Fel Crystal" }, obj = { 566779 }, o = "questie" }
  t[248820] = { name = { es = "Torbernita", en = "Torbernite" }, obj = { 566779 }, vendor = { 263384 }, o = "questie" }
  t[248821] = { name = { es = "Salvia demoníaca", en = "Demonsage" }, obj = { 566786, 657410 }, o = "questie" }
  t[248822] = { name = { es = "Loto mortal", en = "Death Lotus" }, obj = { 176584, 176586, 566786, 566788, 657410 }, vendor = { 263384 }, o = "questie" }
  t[248823] = { name = { es = "Hojapesadilla", en = "Marefoil" }, obj = { 566788, 657411 }, o = "questie" }
  t[248824] = { name = { es = "Pellejo vil", en = "Fel Hide" }, drop = { 244525, 244530, 248041, 248042, 249224, 249225, 249474, 249490, 249491, 249493, 249974, 251199, 256809 }, o = "questie" }
  t[248825] = { name = { es = "Cuero vil", en = "Fel Leather" }, drop = { 244525, 244530, 248041, 248042, 249224, 249225, 249474, 249490, 249491, 249493, 249974, 251199, 256809, 256830, 268231 }, o = "questie" }
  t[249274] = { name = { es = "Estranguladora", en = "Stranglevine" }, obj = { 142142, 142143, 142144, 142145, 176583, 176584, 176586, 176587, 176588, 176589, 176636, 176637, 176638, 176639, 176640 }, o = "questie" }
  t[249391] = { name = { es = "Pirita", en = "Pyrite" }, obj = { 1610, 1667, 1731, 1732, 1733, 1735, 2054, 2055, 3763, 3764, 73940, 103711, 103713, 105569, 656333 }, o = "questie" }
  t[249399] = { name = { es = "Liquen con volantes", en = "Frilled Lichen" }, obj = { 1619, 1620, 1621, 1622, 1623, 1624, 1628, 2045, 3726, 3727, 3729, 3730, 657383, 657384, 657385 }, vendor = { 263384 }, o = "questie" }
  t[249409] = { name = { es = "Tinte cerúleo", en = "Cerulean Dye" }, o = "questie" }
  t[249410] = { name = { es = "Ácido sulfúrico", en = "Sulfuric Acid" }, o = "questie" }
  t[249424] = { name = { es = "Sombrerrosa", en = "Rosecap" }, obj = { 2041, 2042, 2043, 2044, 2046, 2866, 142140, 142141, 176642, 657390, 657391, 657392, 657393, 657395, 657396 }, o = "questie" }
  t[249425] = { name = { es = "Bauxita", en = "Bauxite" }, obj = { 1734, 2040, 19903, 73941, 123310, 150079, 176645, 181109 }, o = "questie" }
  t[249426] = { name = { es = "Uraninita", en = "Pitchblende" }, obj = { 324, 2047, 123309, 123848, 150081, 150082, 165658, 175404, 176643, 177388, 181108, 566779 }, o = "questie" }
  t[249427] = { name = { es = "Cuero prístino", en = "Pristine Leather" }, drop = { 157, 213, 441, 454, 547, 565, 923, 1020, 1021, 1022, 1043, 1069, 1186, 1400, 1766 }, vendor = { 263384 }, o = "questie" }
  t[249428] = { name = { es = "Pellejo prístino", en = "Pristine Hide" }, drop = { 920, 4538, 4539, 4825 }, o = "questie" }
  t[249429] = { name = { es = "Escama prístina", en = "Pristine Scale" }, drop = { 193, 1047, 1756, 2505, 5276, 5277, 5280, 5283, 5424, 5431, 5709, 5719, 5720, 5721, 5722 }, o = "questie" }
  t[249430] = { name = { es = "Tinte magenta", en = "Magenta Dye" }, o = "questie" }
  t[249431] = { name = { es = "Tinte viridiano", en = "Viridian Dye" }, o = "questie" }
  t[249432] = { name = { es = "Papel de lija", en = "Sandpaper" }, o = "questie" }
  t[249474] = { name = { es = "Fórmula: Encantar brazales: intelecto menor", en = "Formula: Enchant Bracer - Minor Intellect" }, drop = { 1768, 2174 }, o = "questie" }
  t[249475] = { name = { es = "Fórmula: Encantar brazales: poder de sanación menor", en = "Formula: Enchant Bracer - Minor Healing Power" }, drop = { 3725 }, o = "questie" }
  t[249476] = { name = { es = "Fórmula: champiñón místico", en = "Formula: Mystic Mushroom" }, vendor = { 248199, 256732 }, o = "questie" }
  t[249477] = { name = { es = "Fórmula: principios de la Mano de Plata", en = "Formula: Tenets of the Silver Hand" }, vendor = { 248199, 256732 }, o = "questie" }
  t[249478] = { name = { es = "Fórmula: icono de madera a la deriva pulido", en = "Formula: Polished Driftwood Icon" }, vendor = { 248199, 256732 }, o = "questie" }
  t[249479] = { name = { es = "Fórmula: Encantar arma: perspicacia", en = "Formula: Enchant Weapon - Insight" }, vendor = { 248199, 256732 }, o = "questie" }
  t[249480] = { name = { es = "Fórmula: Encantar arma: recuperación", en = "Formula: Enchant Weapon - Recovery" }, vendor = { 248199, 256732 }, o = "questie" }
  t[249481] = { name = { es = "Fórmula: Encantar arma: revelación", en = "Formula: Enchant Weapon - Revelation" }, vendor = { 248199, 256732 }, o = "questie" }
  t[249482] = { name = { es = "Fórmula: bastón de luz trémula", en = "Formula: Glimmering Staff" }, vendor = { 248199, 256732 }, o = "questie" }
  t[249483] = { name = { es = "Fórmula: bastón de las almas", en = "Formula: Soulstaff" }, vendor = { 248199, 256732 }, o = "questie" }
  t[249484] = { name = { es = "Fórmula: orbe de perspicacia mística", en = "Formula: Orb of Mystic Insight" }, vendor = { 248199, 256732 }, o = "questie" }
  t[249485] = { name = { es = "Fórmula: orbe de almas", en = "Formula: Orb of Souls" }, vendor = { 248199, 256732 }, o = "questie" }
  t[249486] = { name = { es = "Fórmula: Encantar brazales: agilidad inferior", en = "Formula: Enchant Bracer - Lesser Agility" }, vendor = { 253139 }, o = "questie" }
  t[249487] = { name = { es = "Fórmula: varita del Vacío Abisal", en = "Formula: Twisted Nether Wand" }, drop = { 2567 }, o = "questie" }
  t[249488] = { name = { es = "Fórmula: Encantar brazales: agilidad", en = "Formula: Enchant Bracer - Agility" }, drop = { 4681 }, o = "questie" }
  t[249489] = { name = { es = "Fórmula: Encantar brazales: poder de sanación inferior", en = "Formula: Enchant Bracer - Lesser Healing Power" }, vendor = { 253139, 253140 }, o = "questie" }
  t[249493] = { name = { es = "Fórmula: garfas de Cólera", en = "Formula: Talons of Wrath" }, vendor = { 248199, 256732 }, o = "questie" }
  t[249494] = { name = { es = "Fórmula: tratado sobre invocación", en = "Formula: Libram of Invocation" }, vendor = { 248199, 256732 }, o = "questie" }
  t[249495] = { name = { es = "Fórmula: Tótem de protección ancestral", en = "Formula: Totem of Ancestral Protection" }, vendor = { 248199, 256732 }, o = "questie" }
  t[249496] = { name = { es = "Fórmula: Encantar collar: fuerza", en = "Formula: Enchant Necklace - Strength" }, vendor = { 248199, 256732 }, o = "questie" }
  t[249502] = { name = { es = "Fórmula: Encantar collar: poder con hechizos", en = "Formula: Enchant Necklace - Spell Power" }, vendor = { 248199, 256732 }, o = "questie" }
  t[249503] = { name = { es = "Fórmula: Encantar collar: poder de sanación", en = "Formula: Enchant Necklace - Healing Power" }, vendor = { 248199, 256732 }, o = "questie" }
  t[249504] = { name = { es = "Fórmula: Encantar collar: agilidad", en = "Formula: Enchant Necklace - Agility" }, vendor = { 248199, 256732 }, o = "questie" }
  t[249505] = { name = { es = "Fórmula: Encantar collar: desvío", en = "Formula: Enchant Necklace - Deflection" }, vendor = { 248199, 256732 }, o = "questie" }
  t[249506] = { name = { es = "Fórmula: bastón radiante", en = "Formula: Radiant Staff" }, vendor = { 248199, 256732 }, o = "questie" }
  t[249507] = { name = { es = "Fórmula: bastonsueño", en = "Formula: Dreamstaff" }, vendor = { 248199, 256732 }, o = "questie" }
  t[249508] = { name = { es = "Fórmula: conducto de veraplata", en = "Formula: Truesilver Conduit" }, vendor = { 248199, 256732 }, o = "questie" }
  t[249509] = { name = { es = "Fórmula: tarro de esencia sinuosa", en = "Formula: Twisting Essence Jar" }, vendor = { 248199, 256732 }, o = "questie" }
  t[249510] = { name = { es = "Fórmula: Encantar torso: absorción", en = "Formula: Enchant Chest - Absorption" }, vendor = { 248199, 256732 }, o = "questie" }
  t[249511] = { name = { es = "Formula: Enchant 2H Weapon - Lesser Agility", en = "Formula: Enchant 2H Weapon - Lesser Agility" }, drop = { 4329 }, o = "questie" }
  t[249512] = { name = { es = "Fórmula: varita de Ramaoniria", en = "Formula: Dreambough Wand" }, drop = { 2720 }, o = "questie" }
  t[249513] = { name = { es = "Formula: Enchant 2H Weapon - Lesser Strength", en = "Formula: Enchant 2H Weapon - Lesser Strength" }, drop = { 5336 }, o = "questie" }
  t[249514] = { name = { es = "Fórmula: Encantar brazales: agilidad superior", en = "Formula: Enchant Bracer - Greater Agility" }, drop = { 7154 }, o = "questie" }
  t[249515] = { name = { es = "Fórmula: varita eterna inferior", en = "Formula: Lesser Eternal Wand" }, drop = { 6556 }, o = "questie" }
  t[249516] = { name = { es = "Fórmula: Encantar guantes: desuello avanzado", en = "Formula: Enchant Gloves - Advanced Skinning" }, drop = { 6196 }, o = "questie" }
  t[249519] = { name = { es = "Fórmula: corazón de la montaña congelado", en = "Formula: Frozen Heart of the Mountain" }, drop = { 16080 }, o = "questie" }
  t[249520] = { name = { es = "Fórmula: corazón de la montaña fundido", en = "Formula: Molten Heart of the Mountain" }, drop = { 9816 }, o = "questie" }
  t[249521] = { name = { es = "Fórmula: corazón de la montaña durmiente", en = "Formula: Dormant Heart of the Mountain" }, drop = { 10596 }, o = "questie" }
  t[249522] = { name = { es = "Fórmula: varita eterna superior", en = "Formula: Greater Eternal Wand" }, drop = { 9778 }, o = "questie" }
  t[249523] = { name = { es = "Formula: Enchant 2H Weapon - Strength", en = "Formula: Enchant 2H Weapon - Strength" }, drop = { 10498 }, o = "questie" }
  t[249524] = { name = { es = "Fórmula: Encantar brazales: agilidad excelente", en = "Formula: Enchant Bracer - Superior Agility" }, drop = { 10399 }, o = "questie" }
  t[249525] = { name = { es = "Formula: Enchant 2H Weapon - Mighty Spell Power", en = "Formula: Enchant 2H Weapon - Mighty Spell Power" }, vendor = { 248199, 256732 }, o = "questie" }
  t[249526] = { name = { es = "Formula: Enchant 2H Weapon - Mighty Healing Power", en = "Formula: Enchant 2H Weapon - Mighty Healing Power" }, vendor = { 248199, 256732 }, o = "questie" }
  t[249529] = { name = { es = "Fórmula: ídolo del Sueño", en = "Formula: Idol of the Dream" }, vendor = { 248199, 256732 }, o = "questie" }
  t[249530] = { name = { es = "Fórmula: tratado sobre prontitud sagrada", en = "Formula: Libram of Holy Alacrity" }, vendor = { 248199, 256732 }, o = "questie" }
  t[249532] = { name = { es = "Fórmula: tótem de trueno", en = "Formula: Totem of Thunder" }, vendor = { 248199, 256732 }, o = "questie" }
  t[249535] = { name = { es = "Fórmula: Encantar guantes: poder de la Naturaleza", en = "Formula: Enchant Gloves - Natural Power" }, vendor = { 248199, 256732 }, o = "questie" }
  t[249537] = { name = { es = "Fórmula: varita brillante", en = "Formula: Brilliant Wand" }, vendor = { 248199, 256732 }, o = "questie" }
  t[249538] = { name = { es = "Fórmula: Encantar brazales: intelecto excelente", en = "Formula: Enchant Bracer - Superior Intellect" }, vendor = { 248199, 256732 }, o = "questie" }
  t[249539] = { name = { es = "Fórmula: Encantar brazal: desvío excelente", en = "Formula: Enchant Bracer - Superior Deflection" }, vendor = { 248199, 256732 }, o = "questie" }
  t[249726] = { name = { es = "Barra de azerothium", en = "Azerothium Bar" }, o = "questie" }
  t[249796] = { name = { es = "Bayas de Hyjal", en = "Hyjal Berries" }, o = "questie" }
  t[249879] = { name = { es = "Receta: té de paz", en = "Recipe: Peace Tea" }, drop = { 1397 }, o = "questie" }
  t[249880] = { name = { es = "Receta: té regio", en = "Recipe: Royal Tea" }, drop = { 4003 }, o = "questie" }
  t[249881] = { name = { es = "Receta: té de raíz", en = "Recipe: Root Tea" }, drop = { 2376 }, o = "questie" }
  t[249882] = { name = { es = "Receta: té reconstituyente", en = "Recipe: Triage Tea" }, drop = { 5254 }, o = "questie" }
  t[249883] = { name = { es = "Receta: té soleado", en = "Recipe: Sunny Tea" }, drop = { 752 }, o = "questie" }
  t[249884] = { name = { es = "Receta: té de salvia", en = "Recipe: Sage's Tea" }, drop = { 7379 }, o = "questie" }
  t[249885] = { name = { es = "Receta: batido venenoso", en = "Recipe: Venomous Smoothie" }, vendor = { 248198, 256731 }, o = "questie" }
  t[249886] = { name = { es = "Receta: batido baboso", en = "Recipe: Slimy Smoothie" }, vendor = { 248198, 256731 }, o = "questie" }
  t[249887] = { name = { es = "Receta: mrrgltido", en = "Recipe: Mrrggl Smrrthle" }, vendor = { 248198, 256731 }, o = "questie" }
  t[249888] = { name = { es = "Receta: batido calcificado", en = "Recipe: Calcified Smoothie" }, vendor = { 248198, 256731 }, o = "questie" }
  t[249889] = { name = { es = "Receta: batido picante", en = "Recipe: Spicy Smoothie" }, vendor = { 248198, 256731 }, o = "questie" }
  t[249890] = { name = { es = "Receta: batido perverso", en = "Recipe: Wicked Smoothie" }, vendor = { 248198, 256731 }, o = "questie" }
  t[250175] = { name = { es = "Receta: hachee de murciélago", en = "Recipe: Bat Hachee" }, drop = { 8602 }, o = "questie" }
  t[250176] = { name = { es = "Receta: estofado de tortuga sabroso", en = "Recipe: Savory Turtle Stew" }, drop = { 249224 }, o = "questie" }
  t[250177] = { name = { es = "Receta: carne de falda au Poivre", en = "Recipe: Flank au Poivre" }, drop = { 249225 }, o = "questie" }
  t[250178] = { name = { es = "Receta: bruscitti de oso", en = "Recipe: Bear Bruscitti" }, drop = { 7446 }, o = "questie" }
  t[250180] = { name = { es = "Receta: filete Golpeveloz", en = "Recipe: Swiftstrike Steak" }, drop = { 7434 }, o = "questie" }
  t[250181] = { name = { es = "Receta: costillas de raptor picantes", en = "Recipe: Raging Raptor Ribs" }, drop = { 6508 }, o = "questie" }
  t[250182] = { name = { es = "Receta: costilla de oso", en = "Recipe: Bear Brisket" }, drop = { 3809 }, o = "questie" }
  t[250183] = { name = { es = "Receta: carne mechada de raptor prehistórico", en = "Recipe: Prehistoric Pulled Raptor" }, drop = { 253214, 253215, 261786, 261898, 261934, 262115, 262685, 262689, 262696 }, o = "questie" }
  t[250184] = { name = { es = "Receta: rollo de carne de raptor", en = "Recipe: Raptor Rouladen" }, drop = { 4357 }, o = "questie" }
  t[250185] = { name = { es = "Receta: filete de raptor con dos especias", en = "Recipe: Twice-Spiced Raptor Slice" }, drop = { 855 }, o = "questie" }
  t[250186] = { name = { es = "Receta: huevos gigantes revueltos", en = "Recipe: Giant Scrambled Eggs" }, drop = { 1106 }, o = "questie" }
  t[250187] = { name = { es = "Receta: pinchitos de raptor sabrosos", en = "Recipe: Tasty Raptor Bites" }, drop = { 1020, 3255 }, o = "questie" }
  t[250188] = { name = { es = "Receta: tortilla de desayuno", en = "Recipe: Breakfast Omelette" }, drop = { 428 }, o = "questie" }
  t[250189] = { name = { es = "Receta: linguini de almejas", en = "Recipe: Clam Linguine" }, drop = { 7886 }, o = "questie" }
  t[250363] = { name = { es = "Receta: poción de instintos depredadores", en = "Recipe: Potion of Predatory Senses" }, drop = { 4684 }, o = "questie" }
  t[250364] = { name = { es = "Receta: elixir de astucia", en = "Recipe: Elixir of Cunning" }, vendor = { 248196, 256729 }, o = "questie" }
  t[250365] = { name = { es = "Receta: elixir de la falange", en = "Recipe: Elixir of the Phalanx" }, vendor = { 248196, 256729 }, o = "questie" }
  t[250366] = { name = { es = "Receta: elixir de clérigo menor", en = "Recipe: Minor Cleric's Elixir" }, drop = { 46, 1545, 250283, 276180 }, o = "questie" }
  t[250367] = { name = { es = "Receta: elixir de clérigo inferior", en = "Recipe: Lesser Cleric's Elixir" }, vendor = { 248196, 256729 }, o = "questie" }
  t[250368] = { name = { es = "Receta: elixir de clérigo", en = "Recipe: Cleric's Elixir" }, drop = { 3757 }, o = "questie" }
  t[250369] = { name = { es = "Receta: elixir de clérigo superior", en = "Recipe: Greater Cleric's Elixir" }, vendor = { 248196, 256729 }, o = "questie" }
  t[250370] = { name = { es = "Receta: elixir de entereza", en = "Recipe: Elixir of Fortitude" }, drop = { 4632 }, o = "questie" }
  t[250371] = { name = { es = "Receta: elixir de entereza superior", en = "Recipe: Elixir of Greater Fortitude" }, vendor = { 248196, 256729 }, o = "questie" }
  t[250372] = { name = { es = "Receta: elixir de regeneración perversa", en = "Recipe: Elixir of Wicked Regeneration" }, vendor = { 248196, 256729 }, o = "questie" }
  t[250373] = { name = { es = "Receta: elixir del búho", en = "Recipe: Elixir of the Owl" }, vendor = { 248196, 256729 }, o = "questie" }
  t[250374] = { name = { es = "Receta: elixir de los sabios", en = "Recipe: Elixir of Sages" }, vendor = { 248196, 256729 }, o = "questie" }
  t[250375] = { name = { es = "Receta: elixir de sangre de mago menor", en = "Recipe: Minor Mageblood Elixir" }, drop = { 1134, 2975 }, o = "questie" }
  t[250376] = { name = { es = "Receta: elixir de sangre de mago inferior", en = "Recipe: Lesser Mageblood Elixir" }, vendor = { 248196, 256729 }, o = "questie" }
  t[250377] = { name = { es = "Receta: elixir de sangre de mago superior", en = "Recipe: Greater Mageblood Elixir" }, vendor = { 248196, 256729 }, o = "questie" }
  t[250378] = { name = { es = "Receta: elixir Arcano inferior", en = "Recipe: Lesser Arcane Elixir" }, vendor = { 248196, 256729 }, o = "questie" }
  t[250379] = { name = { es = "Receta: elixir de poder de la Naturaleza", en = "Recipe: Elixir of Nature Power" }, vendor = { 248196, 256729 }, o = "questie" }
  t[250380] = { name = { es = "Receta: elixir de espíritu menor", en = "Recipe: Elixir of Minor Spirit" }, drop = { 2007, 3128 }, o = "questie" }
  t[250381] = { name = { es = "Receta: elixir de espíritu inferior", en = "Recipe: Elixir of Lesser Spirit" }, vendor = { 248196, 256729 }, o = "questie" }
  t[250382] = { name = { es = "Receta: elixir de espíritu", en = "Recipe: Elixir of Spirit" }, drop = { 4022 }, o = "questie" }
  t[250383] = { name = { es = "Receta: elixir de espíritu superior", en = "Recipe: Elixir of Greater Spirit" }, vendor = { 248196, 256729 }, o = "questie" }
  t[250384] = { name = { es = "Receta: elixir de la ballena", en = "Recipe: Elixir of the Whale" }, vendor = { 248196, 256729 }, o = "questie" }
  t[250385] = { name = { es = "Receta: elixir de fuerza", en = "Recipe: Elixir of Strength" }, drop = { 3931 }, o = "questie" }
  t[250386] = { name = { es = "Receta: elixir de ferocidad", en = "Recipe: Elixir of Ferocity" }, vendor = { 248196, 256729 }, o = "questie" }
  t[250387] = { name = { es = "Receta: elixir de los pardos", en = "Recipe: Elixir of the Grizzly" }, vendor = { 248196, 256729 }, o = "questie" }
  t[250388] = { name = { es = "Receta: elixir de intelecto inferior", en = "Recipe: Elixir of Lesser Intellect" }, vendor = { 248196, 256729 }, o = "questie" }
  t[250389] = { name = { es = "Receta: elixir de intelecto", en = "Recipe: Elixir of Intellect" }, drop = { 4095 }, o = "questie" }
  t[250773] = { name = { es = "Seta de raíz de Nordrassil", en = "Nordrassil Root Cap" }, obj = { 571511 }, o = "questie" }
  t[250976] = { name = { es = "Receta: poción de explosión de hechizos menor", en = "Recipe: Minor Spellblasting Potion" }, drop = { 476, 3115 }, o = "questie" }
  t[250977] = { name = { es = "Receta: poción de explosión de hechizos inferior", en = "Recipe: Lesser Spellblasting Potion" }, drop = { 2169, 3280 }, o = "questie" }
  t[250978] = { name = { es = "Receta: poción de explosión de hechizos", en = "Recipe: Spellblasting Potion" }, vendor = { 248196, 256729 }, o = "questie" }
  t[250979] = { name = { es = "Receta: poción de explosión de hechizos superior", en = "Recipe: Greater Spellblasting Potion" }, vendor = { 253139 }, o = "questie" }
  t[250980] = { name = { es = "Receta: poción de explosión de hechizos excelente", en = "Recipe: Superior Spellblasting Potion" }, drop = { 6193 }, o = "questie" }
  t[250981] = { name = { es = "Receta: poción de explosión de hechizos sublime", en = "Recipe: Major Spellblasting Potion" }, vendor = { 248196, 256729 }, o = "questie" }
  t[250982] = { name = { es = "Receta: poción de frenesí menor", en = "Recipe: Minor Frenzy Potion" }, drop = { 2015, 2963, 272034, 272044 }, o = "questie" }
  t[250983] = { name = { es = "Receta: poción de frenesí inferior", en = "Recipe: Lesser Frenzy Potion" }, drop = { 1943 }, o = "questie" }
  t[250984] = { name = { es = "Receta: poción de frenesí", en = "Recipe: Frenzy Potion" }, vendor = { 248196, 256729 }, o = "questie" }
  t[250985] = { name = { es = "Receta: poción de frenesí superior", en = "Recipe: Greater Frenzy Potion" }, vendor = { 253139 }, o = "questie" }
  t[250986] = { name = { es = "Receta: poción de frenesí excelente", en = "Recipe: Superior Frenzy Potion" }, drop = { 5363 }, o = "questie" }
  t[250987] = { name = { es = "Receta: poción de frenesí sublime", en = "Recipe: Major Frenzy Potion" }, vendor = { 248196, 256729 }, o = "questie" }
  t[250988] = { name = { es = "Receta: poción de ensalmador menor", en = "Recipe: Minor Mender's Potion" }, drop = { 7235, 1934 }, pct = { [7235] = 16.7 }, seen = { 7235 }, o = "questie" }
  t[250989] = { name = { es = "Receta: poción de ensalmador inferior", en = "Recipe: Lesser Mender's Potion" }, drop = { 2180, 3386 }, o = "questie" }
  t[250990] = { name = { es = "Receta: poción de ensalmador", en = "Recipe: Mender's Potion" }, vendor = { 248196, 256729 }, o = "questie" }
end bloque() end
do local function bloque()
  t[250992] = { name = { es = "Receta: poción de ensalmador excelente", en = "Recipe: Superior Mender's Potion" }, drop = { 2640 }, o = "questie" }
  t[250993] = { name = { es = "Receta: poción de ensalmador sublime", en = "Recipe: Major Mender's Potion" }, vendor = { 248196, 256729 }, o = "questie" }
  t[250994] = { name = { es = "Receta: poción de sangre venenosa", en = "Recipe: Potion of Venomous Blood" }, vendor = { 248196, 256729 }, o = "questie" }
  t[250995] = { name = { es = "Receta: poción de humo cáustico", en = "Recipe: Caustic Smog Potion" }, vendor = { 248196, 256729 }, o = "questie" }
  t[250997] = { name = { es = "Receta: poción de fuego de dragón", en = "Recipe: Dragonfire Potion" }, vendor = { 248196, 256729 }, o = "questie" }
  t[250998] = { name = { es = "Receta: poción de purga elemental", en = "Recipe: Potion of Elemental Purging" }, vendor = { 248196, 256729 }, o = "questie" }
  t[251290] = { name = { es = "Barra de legionita", en = "Legionite Bar" }, o = "questie" }
  t[251291] = { name = { es = "Barra de torio pesado", en = "Heavy Thorium Bar" }, o = "questie" }
  t[251335] = { name = { es = "Diseño: botas de plata de ley", en = "Plans: Sterling Silver Boots" }, drop = { 2261 }, o = "questie" }
  t[251336] = { name = { es = "Diseño: leotardos de plata de ley", en = "Plans: Sterling Silver Leggings" }, drop = { 48 }, o = "questie" }
  t[251337] = { name = { es = "Diseño: guanteletes de plata de ley", en = "Plans: Sterling Silver Gauntlet" }, drop = { 3711 }, o = "questie" }
  t[251338] = { name = { es = "Diseño: hombreras de plata de ley", en = "Plans: Sterling Silver Shoulders" }, drop = { 433 }, o = "questie" }
  t[251339] = { name = { es = "Diseño: coraza de plata de ley", en = "Plans: Sterling Silver Breastplate" }, drop = { 10758 }, o = "questie" }
  t[251340] = { name = { es = "Diseño: camisa de anillas de veterano", en = "Plans: Veteran's Chain Shirt" }, drop = { 643, 644, 645, 646, 647, 1763, 3586, 3653, 3669, 3671, 3864, 3865, 3914, 5912, 11517 }, o = "questie" }
  t[251341] = { name = { es = "Diseño: camisa de anillas de guardia", en = "Plans: Guard's Chain Shirt" }, drop = { 643, 644, 645, 646, 647, 1763, 3586, 3653, 3669, 3671, 3864, 3865, 3914, 5912, 11517 }, o = "questie" }
  t[251342] = { name = { es = "Diseño: camisa de anillas de protector", en = "Plans: Protector's Chain Shirt" }, drop = { 643, 644, 645, 646, 647, 1763, 3586, 3653, 3669, 3671, 3864, 3865, 3914, 5912, 11517 }, o = "questie" }
  t[251343] = { name = { es = "Diseño: camisa de anillas de acólito", en = "Plans: Acolyte's Chain Shirt" }, drop = { 643, 644, 645, 646, 647, 1763, 3586, 3653, 3669, 3671, 3864, 3865, 3914, 5912, 11517 }, o = "questie" }
  t[251344] = { name = { es = "Diseño: camisa de anillas de cruzado", en = "Plans: Crusader's Chain Shirt" }, drop = { 643, 644, 645, 646, 647, 1763, 3586, 3653, 3669, 3671, 3864, 3865, 3914, 5912, 11517 }, o = "questie" }
  t[251345] = { name = { es = "Diseño: leotardos de anillas de veterano", en = "Plans: Veteran's Chain Leggings" }, drop = { 639, 1696, 3654, 3670, 3673, 3674, 3865, 3872, 3886, 3887, 3927, 4274, 4275, 4278, 4279 }, o = "questie" }
  t[251346] = { name = { es = "Diseño: leotardos de anillas de guardia", en = "Plans: Guard's Chain Leggings" }, drop = { 639, 1696, 3654, 3670, 3673, 3674, 3865, 3872, 3886, 3887, 3927, 4274, 4275, 4278, 4279 }, o = "questie" }
  t[251347] = { name = { es = "Diseño: leotardos de anillas de protector", en = "Plans: Protector's Chain Leggings" }, drop = { 639, 645, 1696, 3654, 3670, 3673, 3674, 3865, 3872, 3886, 3887, 3927, 4274, 4275, 4278 }, o = "questie" }
  t[251348] = { name = { es = "Diseño: leotardos de anillas de acólito", en = "Plans: Acolyte's Chain Leggings" }, drop = { 639, 1696, 3654, 3670, 3673, 3674, 3864, 3865, 3872, 3886, 3887, 3927, 4274, 4275, 4278 }, o = "questie" }
  t[251349] = { name = { es = "Diseño: leotardos de anillas de cruzado", en = "Plans: Crusader's Chain Leggings" }, drop = { 639, 1696, 3654, 3670, 3673, 3674, 3865, 3872, 3886, 3887, 3927, 4274, 4275, 4278, 4279 }, o = "questie" }
  t[251350] = { name = { es = "Diseño: yelmo de anillas de veterano", en = "Plans: Veteran's Chain Helm" }, drop = { 1663, 1666, 1716, 1717, 1720, 3974, 3983, 4420, 4421, 4422, 4424, 4425, 4428, 4543, 4829 }, o = "questie" }
  t[251351] = { name = { es = "Diseño: yelmo de anillas de guardia", en = "Plans: Guard's Chain Helm" }, drop = { 1663, 1666, 1716, 1717, 1720, 3974, 3983, 4420, 4421, 4422, 4424, 4425, 4428, 4543, 4829 }, o = "questie" }
  t[251352] = { name = { es = "Diseño: yelmo de anillas de protector", en = "Plans: Protector's Chain Helm" }, drop = { 1663, 1666, 1716, 1717, 1720, 3974, 3983, 4420, 4421, 4422, 4424, 4425, 4428, 4543, 4829 }, o = "questie" }
  t[251353] = { name = { es = "Diseño: yelmo de anillas de acólito", en = "Plans: Acolyte's Chain Helm" }, drop = { 1663, 1666, 1716, 1717, 1720, 3974, 3983, 4420, 4421, 4422, 4424, 4425, 4428, 4543, 4829 }, o = "questie" }
  t[251354] = { name = { es = "Diseño: yelmo de anillas de cruzado", en = "Plans: Crusader's Chain Helm" }, drop = { 1663, 1666, 1716, 1717, 1720, 3974, 3983, 4420, 4421, 4422, 4424, 4425, 4428, 4543, 4829 }, o = "questie" }
  t[251355] = { name = { es = "Diseño: botas de veterano", en = "Plans: Veteran's Boots" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251356] = { name = { es = "Diseño: botas de guardia", en = "Plans: Guard's Boots" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251357] = { name = { es = "Diseño: botas de protector", en = "Plans: Protector's Boots" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251358] = { name = { es = "Diseño: botas de acólito", en = "Plans: Acolyte's Boots" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251359] = { name = { es = "Diseño: botas de cruzado", en = "Plans: Crusader's Boots" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251360] = { name = { es = "Diseño: guantes de veterano", en = "Plans: Veteran's Gloves" }, drop = { 643, 644, 3653, 3669 }, vendor = { 248197, 256730 }, o = "questie" }
  t[251361] = { name = { es = "Diseño: guantes de guardia", en = "Plans: Guard's Gloves" }, drop = { 3653, 3864 }, vendor = { 248197, 256730 }, o = "questie" }
  t[251362] = { name = { es = "Diseño: guantes de protector", en = "Plans: Protector's Gloves" }, drop = { 3669, 3865, 11517 }, vendor = { 248197, 256730 }, o = "questie" }
  t[251363] = { name = { es = "Diseño: guantes de acólito", en = "Plans: Acolyte's Gloves" }, drop = { 646 }, vendor = { 248197, 256730 }, o = "questie" }
  t[251364] = { name = { es = "Diseño: guantes de cruzado", en = "Plans: Crusader's Gloves" }, drop = { 645, 3669, 11520 }, vendor = { 248197, 256730 }, o = "questie" }
  t[251365] = { name = { es = "Diseño: cinturón de anillas de veterano", en = "Plans: Veteran's Chain Belt" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251366] = { name = { es = "Diseño: cinturón de anillas de guardia", en = "Plans: Guard's Chain Belt" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251367] = { name = { es = "Diseño: cinturón de anillas de protector", en = "Plans: Protector's Chain Belt" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251368] = { name = { es = "Diseño: cinturón de anillas de acólito", en = "Plans: Acolyte's Chain Belt" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251369] = { name = { es = "Diseño: cinturón de anillas de cruzado", en = "Plans: Crusader's Chain Belt" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251370] = { name = { es = "Diseño: camisa de anillas bañada en plata de veterano", en = "Plans: Veteran's Silvered Chain Shirt" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251371] = { name = { es = "Diseño: camisa de anillas bañada en plata de guardia", en = "Plans: Guard's Silvered Chain Shirt" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251372] = { name = { es = "Diseño: camisa de anillas bañada en plata de protector", en = "Plans: Protector's Silvered Chain Shirt" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251373] = { name = { es = "Diseño: camisa de anillas bañada en plata de acólito", en = "Plans: Acolyte's Silvered Chain Shirt" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251374] = { name = { es = "Diseño: camisa de anillas bañada en plata de cruzado", en = "Plans: Crusader's Silvered Chain Shirt" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251375] = { name = { es = "Diseño: leotardos de anillas bañados en plata de veterano", en = "Plans: Veteran's Silvered Chain Leggings" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251376] = { name = { es = "Diseño: leotardos de anillas bañados en plata de guardia", en = "Plans: Guard's Silvered Chain Leggings" }, drop = { 4424, 12902 }, vendor = { 248197, 256730 }, o = "questie" }
  t[251377] = { name = { es = "Diseño: leotardos de anillas bañados en plata de protector", en = "Plans: Protector's Silvered Chain Leggings" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251378] = { name = { es = "Diseño: leotardos de anillas bañados en plata de acólito", en = "Plans: Acolyte's Silvered Chain Leggings" }, drop = { 4829, 4830 }, vendor = { 248197, 256730 }, o = "questie" }
  t[251379] = { name = { es = "Diseño: leotardos de anillas bañados en plata de cruzado", en = "Plans: Crusader's Silvered Chain Leggings" }, drop = { 4832 }, vendor = { 248197, 256730 }, o = "questie" }
  t[251380] = { name = { es = "Diseño: yelmo de anillas bañado en plata de veterano", en = "Plans: Veteran's Silvered Chain Helm" }, drop = { 1696, 3673, 4831 }, vendor = { 248197, 256730 }, o = "questie" }
  t[251381] = { name = { es = "Diseño: yelmo de anillas bañado en plata de guardia", en = "Plans: Guard's Silvered Chain Helm" }, drop = { 3887, 4274, 4831 }, vendor = { 248197, 256730 }, o = "questie" }
  t[251382] = { name = { es = "Diseño: yelmo de anillas bañado en plata de protector", en = "Plans: Protector's Silvered Chain Helm" }, drop = { 3927, 4274 }, vendor = { 248197, 256730 }, o = "questie" }
  t[251383] = { name = { es = "Diseño: yelmo de anillas bañado en plata de acólito", en = "Plans: Acolyte's Silvered Chain Helm" }, drop = { 4278 }, vendor = { 248197, 256730 }, o = "questie" }
  t[251384] = { name = { es = "Diseño: yelmo de anillas bañado en plata de cruzado", en = "Plans: Crusader's Silvered Chain Helm" }, drop = { 5775 }, vendor = { 248197, 256730 }, o = "questie" }
  t[251385] = { name = { es = "Diseño: loriga de oro dura", en = "Plans: Hard Gold Cuirass" }, drop = { 4101 }, o = "questie" }
  t[251386] = { name = { es = "Diseño: botas de oro duras", en = "Plans: Hard Gold Boots" }, drop = { 2586, 267065 }, o = "questie" }
  t[251387] = { name = { es = "Diseño: brazales de oro duros", en = "Plans: Hard Gold Bracers" }, drop = { 4711 }, o = "questie" }
  t[251388] = { name = { es = "Diseño: leotardos de oro duros", en = "Plans: Hard Gold Leggings" }, drop = { 937 }, o = "questie" }
  t[251389] = { name = { es = "Diseño: almófar de oro duro", en = "Plans: Hard Gold Coif" }, drop = { 2906 }, o = "questie" }
  t[251390] = { name = { es = "Diseño: guanteletes de oro duros", en = "Plans: Hard Gold Gauntlet" }, vendor = { 253139 }, o = "questie" }
  t[251391] = { name = { es = "Diseño: espaldares de oro duros", en = "Plans: Hard Gold Pauldrons" }, drop = { 2252 }, o = "questie" }
  t[251392] = { name = { es = "Diseño: coraza de mitril brillante", en = "Plans: Shining Mithril Breastplate" }, drop = { 11559, 253272 }, o = "questie" }
  t[251393] = { name = { es = "Diseño: espaldares de mitril brillantes", en = "Plans: Shining Mithril Pauldrons" }, drop = { 2596 }, o = "questie" }
  t[251394] = { name = { es = "Diseño: botas de mitril brillantes", en = "Plans: Shining Mithril Boots" }, drop = { 2894 }, o = "questie" }
  t[251395] = { name = { es = "Diseño: yelmo de mitril brillante", en = "Plans: Shining Mithril Helm" }, drop = { 1907 }, o = "questie" }
  t[251396] = { name = { es = "Diseño: pantalones de mitril brillantes", en = "Plans: Shining Mithril Pants" }, drop = { 2653 }, o = "questie" }
  t[251397] = { name = { es = "Diseño: guanteletes de mitril brillantes", en = "Plans: Shining Mithril Gauntlet" }, drop = { 7855 }, o = "questie" }
  t[251398] = { name = { es = "Diseño: botas de oficial", en = "Plans: Officer's Boots" }, drop = { 3975, 3976, 3977, 4542, 4854, 6487, 6906, 6907, 6910, 7023, 7206, 7228, 7272, 7291, 7354 }, o = "questie" }
  t[251399] = { name = { es = "Diseño: botas de centinela", en = "Plans: Sentinel's Boots" }, drop = { 3975, 3976, 3977, 4542, 4854, 6487, 6906, 6907, 6910, 7023, 7206, 7228, 7272, 7291, 7354 }, o = "questie" }
  t[251400] = { name = { es = "Diseño: botas de guardián", en = "Plans: Warder's Boots" }, drop = { 3975, 3976, 3977, 4542, 4854, 6487, 6906, 6907, 6910, 7023, 7206, 7228, 7272, 7291, 7354 }, o = "questie" }
  t[251401] = { name = { es = "Diseño: botas de prefecto", en = "Plans: Prefect's Boots" }, drop = { 3975, 3976, 3977, 4421, 4542, 4854, 6487, 6906, 6907, 6910, 7023, 7206, 7228, 7272, 7291 }, o = "questie" }
  t[251402] = { name = { es = "Diseño: botas de justicar", en = "Plans: Justicar's Boots" }, drop = { 3975, 3976, 3977, 4542, 4854, 6487, 6906, 6907, 6910, 7023, 7206, 7228, 7272, 7291, 7354 }, o = "questie" }
  t[251403] = { name = { es = "Diseño: guantes de oficial", en = "Plans: Officer's Gloves" }, drop = { 2748, 5709, 5710, 5715, 5719, 5721, 7267, 7271, 7272, 7273, 7275, 7796, 7797, 8127, 8440 }, o = "questie" }
  t[251404] = { name = { es = "Diseño: guantes de centinela", en = "Plans: Sentinel's Gloves" }, drop = { 2748, 5709, 5710, 5715, 5719, 5721, 7267, 7271, 7272, 7273, 7275, 7796, 7797, 8127, 8440 }, o = "questie" }
  t[251405] = { name = { es = "Diseño: guantes de guardián", en = "Plans: Warder's Gloves" }, drop = { 2748, 5709, 5710, 5715, 5719, 5721, 7267, 7271, 7272, 7273, 7275, 7796, 7797, 8127, 8440 }, o = "questie" }
  t[251406] = { name = { es = "Diseño: guantes de prefecto", en = "Plans: Prefect's Gloves" }, drop = { 2748, 5709, 5710, 5715, 5719, 5721, 7267, 7271, 7272, 7273, 7275, 7796, 7797, 8127, 8440 }, o = "questie" }
  t[251407] = { name = { es = "Diseño: guantes de justicar", en = "Plans: Justicar's Gloves" }, drop = { 2748, 5709, 5710, 5715, 5719, 5721, 7267, 7271, 7272, 7273, 7275, 7796, 7797, 8127, 8440 }, o = "questie" }
  t[251413] = { name = { es = "Diseño: escarpes de oficial", en = "Plans: Officer's Sabatons" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251414] = { name = { es = "Diseño: escarpes de centinela", en = "Plans: Sentinel's Sabatons" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251415] = { name = { es = "Diseño: escarpes de guardián", en = "Plans: Warder's Sabatons" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251416] = { name = { es = "Diseño: escarpes de prefecto", en = "Plans: Prefect's Sabatons" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251417] = { name = { es = "Diseño: escarpes de justicar", en = "Plans: Justicar's Sabatons" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251418] = { name = { es = "Diseño: guanteletes de oficial", en = "Plans: Officer's Gauntlet" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251419] = { name = { es = "Diseño: guanteletes de centinela", en = "Plans: Sentinel's Gauntlet" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251420] = { name = { es = "Diseño: guanteletes de guardián", en = "Plans: Warder's Gauntlet" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251421] = { name = { es = "Diseño: guanteletes de prefecto", en = "Plans: Prefect's Gauntlet" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251422] = { name = { es = "Diseño: guanteletes de justicar", en = "Plans: Justicar's Gauntlet" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251423] = { name = { es = "Diseño: guardarrenes de oficial", en = "Plans: Officer's Waistguard" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251424] = { name = { es = "Diseño: guardarrenes de centinela", en = "Plans: Sentinel's Waistguard" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251425] = { name = { es = "Diseño: guardarrenes de guardián", en = "Plans: Warder's Waistguard" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251426] = { name = { es = "Diseño: guardarrenes de prefecto", en = "Plans: Prefect's Waistguard" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251427] = { name = { es = "Diseño: guardarrenes de justicar", en = "Plans: Justicar's Waistguard" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251428] = { name = { es = "Diseño: espaldares de oficial", en = "Plans: Officer's Pauldrons" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251429] = { name = { es = "Diseño: espaldares de centinela", en = "Plans: Sentinel's Pauldrons" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251430] = { name = { es = "Diseño: espaldares de guardián", en = "Plans: Warder's Pauldrons" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251431] = { name = { es = "Diseño: espaldares de prefecto", en = "Plans: Prefect's Pauldrons" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251432] = { name = { es = "Diseño: espaldares de justicar", en = "Plans: Justicar's Pauldrons" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251433] = { name = { es = "Diseño: guardamuñecas de oficial", en = "Plans: Officer's Wristguard" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251434] = { name = { es = "Diseño: guardamuñecas de centinela", en = "Plans: Sentinel's Wristguard" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251435] = { name = { es = "Diseño: guardamuñecas de guardián", en = "Plans: Warder's Wristguard" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251436] = { name = { es = "Diseño: guardamuñecas de prefecto", en = "Plans: Prefect's Wristguard" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251437] = { name = { es = "Diseño: guardamuñecas de justicar", en = "Plans: Justicar's Wristguards" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251438] = { name = { es = "Diseño: espaldares de placas benditos", en = "Plans: Blessed Plate Pauldrons" }, drop = { 6116, 6117 }, o = "questie" }
  t[251439] = { name = { es = "Diseño: botas de placas benditas", en = "Plans: Blessed Plate Boots" }, drop = { 5846, 8504, 8566 }, o = "questie" }
  t[251440] = { name = { es = "Diseño: guanteletes de placas benditos", en = "Plans: Blessed Plate Gauntlet" }, drop = { 7153, 7154, 7155 }, o = "questie" }
  t[251441] = { name = { es = "Diseño: guanteletes de placas imperiales", en = "Plans: Imperial Plate Gauntlets" }, drop = { 6199 }, o = "questie" }
  t[251442] = { name = { es = "Diseño: brazales de placas benditos", en = "Plans: Blessed Plate Bracers" }, drop = { 7107, 7108 }, o = "questie" }
  t[251443] = { name = { es = "Diseño: leotardos de placas benditos", en = "Plans: Blessed Plate Leggings" }, drop = { 7451, 7452, 7453, 7454 }, o = "questie" }
  t[251444] = { name = { es = "Diseño: cinturón de placas bendito", en = "Plans: Blessed Plate Belt" }, drop = { 8596, 8597, 8600, 8601 }, o = "questie" }
  t[251445] = { name = { es = "Diseño: yelmo de placas bendito", en = "Plans: Blessed Plate Helm" }, drop = { 1834 }, o = "questie" }
  t[251446] = { name = { es = "Diseño: torso de placas bendito", en = "Plans: Blessed Plate Chest" }, drop = { 249220, 249221, 249222, 260826 }, o = "questie" }
  t[251447] = { name = { es = "Diseño: coraza de torio enriquecido", en = "Plans: Enriched Thorium Breastplate" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251448] = { name = { es = "Diseño: leotardos de torio enriquecido", en = "Plans: Enriched Thorium Leggings" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251449] = { name = { es = "Diseño: yelmo de torio enriquecido", en = "Plans: Enriched Thorium Helm" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251451] = { name = { es = "Diseño: yelmo incondicional", en = "Plans: Stalwart Helm" }, drop = { 9583 }, o = "questie" }
  t[251452] = { name = { es = "Diseño: quijotes de mártir", en = "Plans: Martyr's Legplates" }, drop = { 11441 }, o = "questie" }
  t[251453] = { name = { es = "Diseño: coraza de salvación", en = "Plans: Breastplate of Salvation" }, drop = { 247248 }, o = "questie" }
  t[251454] = { name = { es = "Diseño: nudillos de latón", en = "Plans: Brass Knuckles" }, drop = { 11915 }, o = "questie" }
  t[251455] = { name = { es = "Diseño: doru de bronce", en = "Plans: Bronze Dory" }, drop = { 3727 }, o = "questie" }
  t[251456] = { name = { es = "Diseño: puños de hierro", en = "Plans: Iron Fists" }, drop = { 3771 }, o = "questie" }
  t[251457] = { name = { es = "Diseño: lanza de acero", en = "Plans: Steel Spear" }, drop = { 4151 }, o = "questie" }
  t[251458] = { name = { es = "Diseño: lucero del alba de hierro", en = "Plans: Iron Morningstar" }, vendor = { 253139 }, o = "questie" }
  t[251459] = { name = { es = "Diseño: espada corta de mitril", en = "Plans: Mithril Shortsword" }, drop = { 4362 }, o = "questie" }
  t[251460] = { name = { es = "Diseño: martillo de guerra de mitril", en = "Plans: Mithril Warhammer" }, vendor = { 259860 }, o = "questie" }
  t[251461] = { name = { es = "Diseño: garras de mitril", en = "Plans: Mithril Claws" }, drop = { 2893 }, o = "questie" }
  t[251462] = { name = { es = "Diseño: mandoble de mitril", en = "Plans: Mithril Claymore" }, drop = { 5249 }, o = "questie" }
  t[251463] = { name = { es = "Diseño: estilete de mitril", en = "Plans: Mithril Stiletto" }, drop = { 759 }, o = "questie" }
  t[251464] = { name = { es = "Diseño: hacha de batalla de mitril cargada", en = "Plans: Charged Mithril Battleaxe" }, drop = { 5232 }, o = "questie" }
  t[251465] = { name = { es = "Diseño: maza suprema de torio", en = "Plans: Thorium Greatmace" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251466] = { name = { es = "Diseño: cestus de torio", en = "Plans: Thorium Cestus" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251467] = { name = { es = "Diseño: arma de asta de torio", en = "Plans: Thorium Poleaxe" }, drop = { 8893 }, o = "questie" }
  t[251468] = { name = { es = "Diseño: puntilla llamativa", en = "Plans: Bold Dirk" }, vendor = { 266901 }, o = "questie" }
  t[251471] = { name = { es = "Diseño: guja de legionita", en = "Plans: Legionite Glaive" }, vendor = { 248197, 256730 }, o = "questie" }
  t[251524] = { name = { es = "Aletantojo", en = "Whimsyfin" }, obj = { 35591 }, o = "questie" }
  t[251526] = { name = { es = "Receta: delicia de aletantojo sabrosa", en = "Recipe: Savory Whimsyfin Delight" }, drop = { 334, 335, 345, 422, 423, 424, 426, 428, 430, 431, 432, 433, 434, 435, 436 }, o = "questie" }
  t[251781] = { name = { es = "Rascadores de rascador supremo", en = "Head Scratcher's Scratchers" }, drop = { 251199 }, o = "questie" }
  t[251918] = { name = { es = "Zarpa de ursera escuálido", en = "Scrawny Ursera Claw" }, drop = { 250926 }, o = "questie" }
  t[251924] = { name = { es = "Sello de Akir", en = "Signet of Akir" }, drop = { 251145, 251160, 251448, 252076, 252077, 252157, 252666, 264712 }, o = "questie" }
  t[251961] = { name = { es = "Mota Arcana", en = "Arcane Mote" }, drop = { 246020 }, o = "questie" }
  t[251983] = { name = { es = "Flor imbuida de vileza", en = "Fel Infused Blossom" }, obj = { 553757 }, o = "questie" }
  t[252661] = { name = { es = "Cabeza del comandante Cyclas", en = "Commander Cyclas's Head" }, drop = { 251966 }, o = "questie" }
  t[252665] = { name = { es = "Cabeza de Urs'anah", en = "Head of Urs'anah" }, drop = { 251115 }, o = "questie" }
  t[252670] = { name = { es = "Pelambre de garramanada", en = "Prideclaw Pelt" }, drop = { 251245 }, o = "questie" }
  t[252760] = { name = { es = "Suministros de Shen'dar robados", en = "Stolen Shen'dar Supplies" }, drop = { 252068, 254596, 259385, 259398 }, obj = { 576179 }, o = "questie" }
  t[252761] = { name = { es = "Patrón: zapatillas de cría negra", en = "Pattern: Black Whelp Slippers" }, vendor = { 258306 }, o = "questie" }
  t[252762] = { name = { es = "Patrón: botas de cuero oscuro", en = "Pattern: Dark Leather Boots" }, vendor = { 258306 }, o = "questie" }
  t[252763] = { name = { es = "Patrón: zapatos de escamas de múrloc", en = "Pattern: Murloc Scale Shoes" }, vendor = { 258306 }, o = "questie" }
  t[252764] = { name = { es = "Patrón: botas de resplandor lunar", en = "Pattern: Moonglow Boots" }, vendor = { 258306 }, o = "questie" }
  t[252765] = { name = { es = "Patrón: cinturón de cuero de camorrista", en = "Pattern: Brawler's Leather Belt" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252766] = { name = { es = "Patrón: cinturón de cuero de trampero", en = "Pattern: Trapper's Leather Belt" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252767] = { name = { es = "Patrón: cinturón de cuero de defensor", en = "Pattern: Defender's Leather Belt" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252768] = { name = { es = "Patrón: cinturón de cuero totémico", en = "Pattern: Totemic Leather Belt" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252769] = { name = { es = "Patrón: cinturón de cuero de jinete de la tormenta", en = "Pattern: Stormrider's Leather Belt" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252770] = { name = { es = "Patrón: cinturón de cuero de la sabiduría", en = "Pattern: Wisdom's Leather Belt" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252771] = { name = { es = "Patrón: armadura de cuero de camorrista", en = "Pattern: Brawler's Leather Armor" }, drop = { 643, 644, 645, 646, 647, 1763, 3586, 3653, 3669, 3671, 3864, 3865, 3914, 5912, 11517 }, o = "questie" }
  t[252772] = { name = { es = "Patrón: armadura de cuero de trampero", en = "Pattern: Trapper's Leather Armor" }, drop = { 643, 644, 645, 646, 647, 1763, 3586, 3653, 3669, 3671, 3864, 3865, 3914, 5912, 11517 }, o = "questie" }
  t[252773] = { name = { es = "Patrón: armadura de cuero de defensor", en = "Pattern: Defender's Leather Armor" }, drop = { 643, 644, 645, 646, 647, 1763, 3586, 3653, 3669, 3671, 3864, 3865, 3914, 5912, 11517 }, o = "questie" }
  t[252774] = { name = { es = "Patrón: armadura de cuero totémica", en = "Pattern: Totemic Leather Armor" }, drop = { 643, 644, 645, 646, 647, 1763, 3586, 3653, 3669, 3671, 3864, 3865, 3914, 5912, 11517 }, o = "questie" }
  t[252775] = { name = { es = "Patrón: armadura de cuero de jinete de la tormenta", en = "Pattern: Stormrider's Leather Armor" }, drop = { 643, 644, 645, 646, 647, 1763, 3586, 3653, 3669, 3671, 3864, 3865, 3914, 5912, 11517 }, o = "questie" }
  t[252776] = { name = { es = "Patrón: armadura de cuero de la sabiduría", en = "Pattern: Wisdom's Leather Armor" }, drop = { 643, 644, 645, 646, 647, 1763, 3586, 3653, 3669, 3671, 3864, 3865, 3914, 5912, 11517 }, o = "questie" }
  t[252777] = { name = { es = "Patrón: guantes de cuero de camorrista", en = "Pattern: Brawler's Leather Gloves" }, drop = { 647, 11517 }, vendor = { 248201, 256734 }, o = "questie" }
  t[252778] = { name = { es = "Patrón: guantes de cuero de trampero", en = "Pattern: Trapper's Leather Gloves" }, drop = { 645, 647 }, vendor = { 248201, 256734 }, o = "questie" }
  t[252779] = { name = { es = "Patrón: guantes de cuero de defensor", en = "Pattern: Defender's Leather Gloves" }, drop = { 643, 646, 3653 }, vendor = { 248201, 256734 }, o = "questie" }
  t[252780] = { name = { es = "Patrón: guantes de cuero totémicos", en = "Pattern: Totemic Leather Gloves" }, drop = { 644, 11519 }, vendor = { 248201, 256734 }, o = "questie" }
  t[252781] = { name = { es = "Patrón: guantes de cuero de jinete de la tormenta", en = "Pattern: Stormrider's Leather Gloves" }, drop = { 645, 3864 }, vendor = { 248201, 256734 }, o = "questie" }
  t[252782] = { name = { es = "Patrón: guantes de cuero de la sabiduría", en = "Pattern: Wisdom's Leather Gloves" }, drop = { 3669, 3671 }, vendor = { 248201, 256734 }, o = "questie" }
  t[252783] = { name = { es = "Patrón: complemento medio para armadura místico", en = "Pattern: Mystic Medium Armor Kit" }, vendor = { 3005, 3366, 4225, 4589, 5128, 5565, 7854 }, o = "questie" }
  t[252784] = { name = { es = "Patrón: complemento medio para armadura fuerte", en = "Pattern: Forceful Medium Armor Kit" }, vendor = { 3005, 3366, 4225, 4589, 5128, 5565, 7854, 8160 }, o = "questie" }
  t[252786] = { name = { es = "Patrón: botas de cuero de camorrista", en = "Pattern: Brawler's Leather Boots" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252787] = { name = { es = "Patrón: botas de cuero de trampero", en = "Pattern: Trapper's Leather Boots" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252788] = { name = { es = "Patrón: botas de cuero de defensor", en = "Pattern: Defender's Leather Boots" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252789] = { name = { es = "Patrón: botas de cuero totémicas", en = "Pattern: Totemic Leather Boots" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252790] = { name = { es = "Patrón: botas de cuero de jinete de la tormenta", en = "Pattern: Stormrider's Leather Boots" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252791] = { name = { es = "Patrón: botas de cuero de la sabiduría", en = "Pattern: Wisdom's Leather Boots" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252792] = { name = { es = "Patrón: pantalones de cuero de camorrista", en = "Pattern: Brawler's Leather Pants" }, drop = { 639, 1696, 3654, 3670, 3673, 3674, 3865, 3872, 3886, 3887, 3927, 4274, 4275, 4278, 4279 }, o = "questie" }
  t[252793] = { name = { es = "Patrón: pantalones de cuero de trampero", en = "Pattern: Trapper's Leather Pants" }, drop = { 639, 1696, 3654, 3670, 3673, 3674, 3865, 3872, 3886, 3887, 3927, 4274, 4275, 4278, 4279 }, o = "questie" }
  t[252794] = { name = { es = "Patrón: pantalones de cuero de defensor", en = "Pattern: Defender's Leather Pants" }, drop = { 639, 1696, 3654, 3670, 3673, 3674, 3865, 3872, 3886, 3887, 3927, 4274, 4275, 4278, 4279 }, o = "questie" }
  t[252795] = { name = { es = "Patrón: pantalones de cuero totémicos", en = "Pattern: Totemic Leather Pants" }, drop = { 639, 1696, 3654, 3670, 3671, 3673, 3674, 3865, 3872, 3886, 3887, 3927, 4274, 4275, 4278 }, o = "questie" }
  t[252796] = { name = { es = "Patrón: pantalones de cuero de jinete de la tormenta", en = "Pattern: Stormrider's Leather Pants" }, drop = { 639, 1696, 3654, 3670, 3673, 3674, 3865, 3872, 3886, 3887, 3927, 4274, 4275, 4278, 4279 }, o = "questie" }
  t[252797] = { name = { es = "Patrón: pantalones de cuero de la sabiduría", en = "Pattern: Wisdom's Leather Pants" }, drop = { 639, 1696, 3654, 3670, 3673, 3674, 3865, 3872, 3886, 3887, 3927, 4274, 4275, 4278, 4279 }, o = "questie" }
  t[252798] = { name = { es = "Patrón: caperuza de cuero de camorrista", en = "Pattern: Brawler's Leather Hood" }, drop = { 3670, 3674 }, vendor = { 248201, 256734 }, o = "questie" }
  t[252799] = { name = { es = "Patrón: caperuza de cuero de trampero", en = "Pattern: Trapper's Leather Hood" }, drop = { 639, 3670, 3865, 3887, 4831 }, vendor = { 248201, 256734 }, o = "questie" }
  t[252800] = { name = { es = "Patrón: caperuza de cuero de defensor", en = "Pattern: Defender's Leather Hood" }, drop = { 4887, 5775 }, vendor = { 248201, 256734 }, o = "questie" }
  t[252801] = { name = { es = "Patrón: caperuza de cuero totémica", en = "Pattern: Totemic Leather Hood" }, drop = { 3670, 3872, 3927, 5775 }, vendor = { 248201, 256734 }, o = "questie" }
  t[252802] = { name = { es = "Patrón: caperuza de cuero de jinete de la tormenta", en = "Pattern: Stormrider's Leather Hood" }, drop = { 4887 }, vendor = { 248201, 256734 }, o = "questie" }
  t[252803] = { name = { es = "Patrón: caperuza de cuero de la sabiduría", en = "Pattern: Wisdom's Leather Hood" }, drop = { 639, 1696, 3865, 4275, 4278, 4831, 4887, 5775 }, vendor = { 248201, 256734 }, o = "questie" }
  t[252804] = { name = { es = "Patrón: botas de cuero de montañero", en = "Pattern: Hillman's Leather Boots" }, drop = { 3817 }, o = "questie" }
  t[252805] = { name = { es = "Patrón: guerrera de cuero de camorrista", en = "Pattern: Brawler's Leather Tunic" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252806] = { name = { es = "Patrón: guerrera de cuero de trampero", en = "Pattern: Trapper's Leather Tunic" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252807] = { name = { es = "Patrón: guerrera de cuero de defensor", en = "Pattern: Defender's Leather Tunic" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252808] = { name = { es = "Patrón: guerrera de cuero de totémica", en = "Pattern: Totemic Leather Tunic" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252809] = { name = { es = "Patrón: guerrera de cuero de jinete de la tormenta", en = "Pattern: Stormrider's Leather Tunic" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252810] = { name = { es = "Patrón: guerrera de cuero de la sabiduría", en = "Pattern: Wisdom's Leather Tunic" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252811] = { name = { es = "Patrón: complemento pesado para armadura místico", en = "Pattern: Mystic Heavy Armor Kit" }, vendor = { 3005, 4225, 7854 }, o = "questie" }
  t[252812] = { name = { es = "Patrón: complemento pesado para armadura fuerte", en = "Pattern: Forceful Heavy Armor Kit" }, vendor = { 3005, 4225, 7854 }, o = "questie" }
  t[252814] = { name = { es = "Patrón: yelmo de cuero de camorrista", en = "Pattern: Brawler's Leather Helm" }, drop = { 1663, 1666, 1716, 1717, 1720, 3974, 3983, 4420, 4421, 4422, 4424, 4425, 4428, 4543, 4829 }, o = "questie" }
  t[252815] = { name = { es = "Patrón: yelmo de cuero de trampero", en = "Pattern: Trapper's Leather Helm" }, drop = { 1663, 1666, 1716, 1717, 1720, 3974, 3983, 4420, 4421, 4422, 4424, 4425, 4428, 4543, 4829 }, o = "questie" }
  t[252816] = { name = { es = "Patrón: yelmo de cuero de defensor", en = "Pattern: Defender's Leather Helm" }, drop = { 1663, 1666, 1716, 1717, 1720, 3974, 3983, 4420, 4421, 4422, 4424, 4425, 4428, 4543, 4829 }, o = "questie" }
  t[252817] = { name = { es = "Patrón: yelmo de cuero totémico", en = "Pattern: Totemic Leather Helm" }, drop = { 1663, 1666, 1716, 1717, 1720, 3974, 3983, 4420, 4421, 4422, 4424, 4425, 4428, 4543, 4829 }, o = "questie" }
  t[252818] = { name = { es = "Patrón: yelmo de cuero de jinete de la tormenta", en = "Pattern: Stormrider's Leather Helm" }, drop = { 1663, 1666, 1716, 1717, 1720, 3974, 3983, 4420, 4421, 4422, 4424, 4425, 4428, 4543, 4829 }, o = "questie" }
  t[252819] = { name = { es = "Patrón: yelmo de cuero de la sabiduría", en = "Pattern: Wisdom's Leather Helm" }, drop = { 1663, 1666, 1716, 1717, 1720, 3974, 3983, 4420, 4421, 4422, 4424, 4425, 4428, 4543, 4829 }, o = "questie" }
  t[252820] = { name = { es = "Patrón: musleras de cuero de camorrista", en = "Pattern: Brawler's Leather Legguards" }, drop = { 1716, 4830, 4832, 6243 }, vendor = { 248201, 256734 }, o = "questie" }
  t[252821] = { name = { es = "Patrón: musleras de cuero de trampero", en = "Pattern: Trapper's Leather Legguards" }, drop = { 4832, 12902 }, vendor = { 248201, 256734 }, o = "questie" }
  t[252822] = { name = { es = "Patrón: falda de cuero de defensor", en = "Pattern: Defender's Leather Kilt" }, drop = { 1716 }, vendor = { 248201, 256734 }, o = "questie" }
  t[252823] = { name = { es = "Patrón: leotardos de cuero totémicos", en = "Pattern: Totemic Leather Leggings" }, drop = { 4829, 6243 }, vendor = { 248201, 256734 }, o = "questie" }
  t[252824] = { name = { es = "Patrón: falda de cuero de jinete de la tormenta", en = "Pattern: Stormrider's Leather Kilt" }, drop = { 4428, 4832 }, vendor = { 248201, 256734 }, o = "questie" }
  t[252825] = { name = { es = "Patrón: leotardos de cuero de la sabiduría", en = "Pattern: Wisdom's Leather Leggings" }, drop = { 1716, 6243 }, vendor = { 248201, 256734 }, o = "questie" }
  t[252826] = { name = { es = "Patrón: cinturón de cuero de merodeador", en = "Pattern: Prowler's Leather Belt" }, vendor = { 258306 }, o = "questie" }
  t[252827] = { name = { es = "Patrón: cinturón de cuero de vagador", en = "Pattern: Skulker's Leather Belt" }, vendor = { 258306 }, o = "questie" }
  t[252828] = { name = { es = "Patrón: cinturón de cuero de acechador", en = "Pattern: Stalker's Leather Belt" }, vendor = { 258306 }, o = "questie" }
  t[252829] = { name = { es = "Patrón: cinturón de cuero de celador", en = "Pattern: Warden's Leather Belt" }, vendor = { 258306 }, o = "questie" }
  t[252830] = { name = { es = "Patrón: cinturón de cuero de hostigador", en = "Pattern: Skirmisher's Leather Belt" }, vendor = { 258306 }, o = "questie" }
  t[252831] = { name = { es = "Patrón: cinturón de cuero de clamacielos", en = "Pattern: Skycaller's Leather Belt" }, vendor = { 258306 }, o = "questie" }
  t[252832] = { name = { es = "Patrón: cinturón de cuero de ensalmador", en = "Pattern: Mender's Leather Belt" }, vendor = { 258306 }, o = "questie" }
  t[252833] = { name = { es = "Patrón: complemento grueso para armadura místico", en = "Pattern: Mystic Thick Armor Kit" }, vendor = { 253139 }, o = "questie" }
  t[252834] = { name = { es = "Patrón: complemento grueso para armadura fuerte", en = "Pattern: Forceful Thick Armor Kit" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252836] = { name = { es = "Patrón: guantes de cuero de merodeador", en = "Pattern: Prowler's Leather Gloves" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252837] = { name = { es = "Patrón: guantes de cuero de vagador", en = "Pattern: Skulker's Leather Gloves" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252838] = { name = { es = "Patrón: guantes de cuero de acechador", en = "Pattern: Stalker's Leather Gloves" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252839] = { name = { es = "Patrón: guantes de cuero de celador", en = "Pattern: Warden's Leather Gloves" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252840] = { name = { es = "Patrón: guantes de cuero de hostigador", en = "Pattern: Skirmisher's Leather Gloves" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252841] = { name = { es = "Patrón: guantes de cuero de clamacielos", en = "Pattern: Skycaller's Leather Gloves" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252842] = { name = { es = "Patrón: guantes de cuero de ensalmador", en = "Pattern: Mender's Leather Gloves" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252843] = { name = { es = "Patrón: zapatos de cuero de merodeador", en = "Pattern: Prowler's Leather Shoes" }, drop = { 3975, 3976, 3977, 4542, 4854, 6487, 6906, 6907, 6910, 7023, 7206, 7228, 7272, 7291, 7354 }, o = "questie" }
  t[252844] = { name = { es = "Patrón: zapatos de cuero de vagador", en = "Pattern: Skulker's Leather Shoes" }, drop = { 3975, 3976, 3977, 4542, 4854, 6487, 6906, 6907, 6910, 7023, 7206, 7228, 7272, 7291, 7354 }, o = "questie" }
  t[252845] = { name = { es = "Patrón: zapatos de cuero de celador", en = "Pattern: Warden's Leather Shoes" }, drop = { 3975, 3976, 3977, 4542, 4854, 6487, 6906, 6907, 6910, 7023, 7206, 7228, 7272, 7291, 7354 }, o = "questie" }
  t[252846] = { name = { es = "Patrón: zapatos de cuero de clamacielos", en = "Pattern: Skycaller's Leather Shoes" }, drop = { 3975, 3976, 3977, 4542, 4854, 6487, 6906, 6907, 6910, 7023, 7206, 7228, 7272, 7291, 7354 }, o = "questie" }
  t[252847] = { name = { es = "Patrón: zapatos de cuero de ensalmador", en = "Pattern: Mender's Leather Shoes" }, drop = { 3975, 3976, 3977, 4542, 4854, 6487, 6906, 6907, 6910, 7023, 7206, 7228, 7272, 7291, 7354 }, o = "questie" }
  t[252848] = { name = { es = "Patrón: hombreras de cuero de merodeador", en = "Pattern: Prowler's Leather Shoulders" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252849] = { name = { es = "Patrón: hombreras de cuero de vagador", en = "Pattern: Skulker's Leather Shoulder" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252850] = { name = { es = "Patrón: hombreras de cuero de alcaide", en = "Pattern: Warden's Leather Shoulders" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252851] = { name = { es = "Patrón: hombreras de cuero de Llamacielo", en = "Pattern: Skycaller's Leather Shoulders" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252852] = { name = { es = "Patrón: hombreras de cuero de ensalmador", en = "Pattern: Mender's Leather Shoulders" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252853] = { name = { es = "Patrón: brazales de cuero de merodeador", en = "Pattern: Prowler's Leather Bracers" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252854] = { name = { es = "Patrón: brazales de cuero de vagador", en = "Pattern: Skulker's Leather Bracers" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252855] = { name = { es = "Patrón: brazales de cuero de celador", en = "Pattern: Warden's Leather Bracers" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252856] = { name = { es = "Patrón: brazales de cuero de clamacielos", en = "Pattern: Skycaller's Leather Bracers" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252857] = { name = { es = "Patrón: brazales de cuero de ensalmador", en = "Pattern: Mender's Leather Bracers" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252858] = { name = { es = "Patrón: cinturón de cuero trabajado", en = "Pattern: Tooled Leather Belt" }, drop = { 6116 }, o = "questie" }
  t[252859] = { name = { es = "Patrón: zapatos de gamuza azul", en = "Pattern: Blue Suede Shoes" }, drop = { 5846 }, o = "questie" }
  t[252860] = { name = { es = "Patrón: botas de cuero de merodeador", en = "Pattern: Prowler's Leather Boots" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252861] = { name = { es = "Patrón: botas de cuero de vagador", en = "Pattern: Skulker's Leather Boots" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252862] = { name = { es = "Patrón: botas de cuero de celador", en = "Pattern: Warden's Leather Boots" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252863] = { name = { es = "Patrón: botas de cuero de clamacielos", en = "Pattern: Skycaller's Leather Boots" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252864] = { name = { es = "Patrón: botas de cuero de ensalmador", en = "Pattern: Mender's Leather Boots" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252865] = { name = { es = "Patrón: botas de cuero trabajado", en = "Pattern: Tooled Leather Boots" }, drop = { 7158 }, o = "questie" }
  t[252866] = { name = { es = "Patrón: guantes de gamuza azul", en = "Pattern: Blue Suede Gloves" }, drop = { 7153 }, o = "questie" }
  t[252867] = { name = { es = "Patrón: guanteletes de cuero de merodeador", en = "Pattern: Prowler's Leather Gauntlets" }, drop = { 2748, 5709, 5710, 5715, 5719, 5721, 7267, 7271, 7272, 7273, 7275, 7796, 7797, 8127, 8440 }, o = "questie" }
  t[252868] = { name = { es = "Patrón: guanteletes de cuero de vagador", en = "Pattern: Skulker's Leather Gauntlets" }, drop = { 2748, 5709, 5710, 5715, 5719, 5721, 7267, 7271, 7272, 7273, 7275, 7796, 7797, 8127, 8440 }, o = "questie" }
  t[252869] = { name = { es = "Patrón: guanteletes de cuero de celador", en = "Pattern: Warden's Leather Gauntlets" }, drop = { 2748, 5709, 5710, 5715, 5719, 5721, 7267, 7271, 7272, 7273, 7275, 7796, 7797, 8127, 8440 }, o = "questie" }
  t[252870] = { name = { es = "Patrón: guanteletes de cuero de clamacielos", en = "Pattern: Skycaller's Leather Gauntlets" }, drop = { 2748, 5709, 5710, 5715, 5719, 5721, 7267, 7271, 7272, 7273, 7275, 7796, 7797, 8127, 8440 }, o = "questie" }
  t[252871] = { name = { es = "Patrón: guanteletes de cuero de ensalmador", en = "Pattern: Mender's Leather Gauntlets" }, drop = { 2748, 5709, 5710, 5715, 5719, 5721, 7267, 7271, 7272, 7273, 7275, 7796, 7797, 8127, 8440 }, o = "questie" }
  t[252872] = { name = { es = "Patrón: guardarrenes de cuero de merodeador", en = "Pattern: Prowler's Leather Waistguard" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252873] = { name = { es = "Patrón: guardarrenes de cuero de vagador", en = "Pattern: Skulker's Leather Waistguard" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252874] = { name = { es = "Patrón: guardarrenes de cuero de celador", en = "Pattern: Warden's Leather Waistguard" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252875] = { name = { es = "Patrón: guardarrenes de cuero de clamacielos", en = "Pattern: Skycaller's Leather Waistguard" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252876] = { name = { es = "Patrón: guardarrenes de cuero de ensalmador", en = "Pattern: Mender's Leather Waistguard" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252877] = { name = { es = "Patrón: armadura de cuero trabajado", en = "Pattern: Tooled Leather Armor" }, vendor = { 266901 }, o = "questie" }
  t[252878] = { name = { es = "Patrón: pantalones de gamuza azul", en = "Pattern: Blue Suede Pants" }, drop = { 6557 }, o = "questie" }
  t[252879] = { name = { es = "Patrón: botas de cuero maligno", en = "Pattern: Wicked Leather Boots" }, drop = { 9878 }, o = "questie" }
  t[252880] = { name = { es = "Patrón: guanteletes de cuero trabajado", en = "Pattern: Tooled Leather Gauntlets" }, drop = { 1809 }, o = "questie" }
  t[252881] = { name = { es = "Patrón: hombreras de gamuza azul", en = "Pattern: Blue Suede Shoulders" }, drop = { 1831 }, o = "questie" }
  t[252882] = { name = { es = "Patrón: corona de cuero trabajado", en = "Pattern: Tooled Leather Crown" }, drop = { 6520, 272319 }, o = "questie" }
  t[252883] = { name = { es = "Patrón: armadura de gamuza azul", en = "Pattern: Blue Suede Armor" }, drop = { 6005 }, o = "questie" }
  t[252884] = { name = { es = "Patrón: hombreras de cuero infame", en = "Pattern: Wicked Leather Shoulders" }, drop = { 8523 }, o = "questie" }
  t[252885] = { name = { es = "Patrón: brazales de cuero trabajado", en = "Pattern: Tooled Leather Bracers" }, drop = { 8534 }, o = "questie" }
  t[252886] = { name = { es = "Patrón: cinturón de gamuza azul", en = "Pattern: Blue Suede Belt" }, drop = { 7885 }, o = "questie" }
  t[252887] = { name = { es = "Patrón: cubrehombros de cuero trabajado", en = "Pattern: Tooled Leather Epaulets" }, drop = { 9777 }, o = "questie" }
  t[252888] = { name = { es = "Patrón: brazales de gamuza azul", en = "Pattern: Blue Suede Bracers" }, drop = { 7025 }, o = "questie" }
  t[252889] = { name = { es = "Patrón: pantalones de cuero trabajado", en = "Pattern: Tooled Leather Pants" }, drop = { 7376 }, o = "questie" }
  t[252890] = { name = { es = "Patrón: sombrero de gamuza azul", en = "Pattern: Blue Suede Hat" }, drop = { 7440 }, o = "questie" }
  t[252891] = { name = { es = "Patrón: corona viva", en = "Pattern: Living Crown" }, drop = { 11462 }, o = "questie" }
  t[252892] = { name = { es = "Patrón: armadura del Alba", en = "Pattern: Dawn Armor" }, drop = { 11443 }, o = "questie" }
  t[252893] = { name = { es = "Patrón: guerrera de los Fauces de Madera", en = "Pattern: Timbermaw Tunic" }, drop = { 258516 }, o = "questie" }
  t[252894] = { name = { es = "Patrón: yelmo de oso de guerra", en = "Pattern: Warbear Helm" }, drop = { 11469 }, o = "questie" }
  t[252895] = { name = { es = "Patrón: leotardos Plumahierro", en = "Pattern: Ironfeather Leggings" }, drop = { 9262 }, o = "questie" }
  t[252896] = { name = { es = "Patrón: botas de malla de acechador", en = "Pattern: Stalker's Mail Boots" }, drop = { 3975, 3976, 3977, 4542, 4854, 6487, 6906, 6907, 6910, 7023, 7206, 7228, 7272, 7291, 7354 }, o = "questie" }
  t[252897] = { name = { es = "Patrón: botas de malla de clamacielos", en = "Pattern: Skycaller's Mail Boots" }, drop = { 3975, 3976, 3977, 4542, 4854, 6487, 6906, 6907, 6910, 7023, 7206, 7228, 7272, 7291, 7354 }, o = "questie" }
  t[252898] = { name = { es = "Patrón: botas de malla de hostigador", en = "Pattern: Skirmisher's Mail Boots" }, drop = { 3975, 3976, 3977, 4542, 4854, 6487, 6906, 6907, 6910, 7023, 7206, 7228, 7272, 7291, 7354 }, o = "questie" }
  t[252899] = { name = { es = "Patrón: botas de malla de ensalmador", en = "Pattern: Mender's Mail Boots" }, drop = { 3975, 3976, 3977, 4542, 4854, 6487, 6906, 6907, 6910, 7023, 7206, 7228, 7272, 7291, 7354 }, o = "questie" }
  t[252900] = { name = { es = "Patrón: hombreras de malla de acechador", en = "Pattern: Stalker's Mail Shoulders" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252901] = { name = { es = "Patrón: hombreras de malla de Llamacielo", en = "Pattern: Skycaller's Mail Shoulders" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252902] = { name = { es = "Patrón: hombreras de malla de tramador", en = "Pattern: Skirmisher's Mail Shoulders" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252903] = { name = { es = "Patrón: hombreras de malla de ensalmador", en = "Pattern: Mender's Mail Shoulders" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252908] = { name = { es = "Patrón: botas de escórpido flexibles", en = "Pattern: Supple Scorpid Boots" }, drop = { 5471 }, o = "questie" }
  t[252909] = { name = { es = "Patrón: cinturón de escórpido cargado", en = "Pattern: Charged Scorpid Belt" }, drop = { 5296 }, o = "questie" }
  t[252910] = { name = { es = "Patrón: escarpes de malla de acechador", en = "Pattern: Stalker's Mail Sabatons" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252911] = { name = { es = "Patrón: escarpes de malla de clamacielos", en = "Pattern: Skycaller's Mail Sabatons" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252912] = { name = { es = "Patrón: escarpes de malla de hostigador", en = "Pattern: Skirmisher's Mail Sabatons" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252913] = { name = { es = "Patrón: escarpes de malla de ensalmador", en = "Pattern: Mender's Mail Sabatons" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252914] = { name = { es = "Patrón: leotardos de escórpido flexibles", en = "Pattern: Supple Scorpid Leggings" }, drop = { 6505 }, o = "questie" }
  t[252915] = { name = { es = "Patrón: yelmo de escórpido cargado", en = "Pattern: Charged Scorpid Helm" }, drop = { 9318 }, o = "questie" }
  t[252916] = { name = { es = "Patrón: brazales de escórpido flexibles", en = "Pattern: Supple Scorpid Bracers" }, drop = { 5262 }, o = "questie" }
  t[252917] = { name = { es = "Patrón: hombreras de escórpido electrificadas", en = "Pattern: Charged Scorpid Shoulders" }, drop = { 950 }, o = "questie" }
  t[252918] = { name = { es = "Patrón: guanteletes de malla de acechador", en = "Pattern: Stalker's Mail Gauntlets" }, drop = { 2748, 5709, 5710, 5715, 5719, 5721, 7267, 7271, 7272, 7273, 7275, 7796, 7797, 8127, 8440 }, o = "questie" }
  t[252919] = { name = { es = "Patrón: guanteletes de malla de clamacielos", en = "Pattern: Skycaller's Mail Gauntlets" }, drop = { 2748, 5709, 5710, 5715, 5719, 5721, 7267, 7271, 7272, 7273, 7275, 7796, 7797, 8127, 8440 }, o = "questie" }
  t[252920] = { name = { es = "Patrón: guanteletes de malla de hostigador", en = "Pattern: Skirmisher's Mail Gauntlets" }, drop = { 2748, 5709, 5710, 5715, 5719, 5721, 7267, 7271, 7272, 7273, 7275, 7796, 7797, 8127, 8440 }, o = "questie" }
  t[252921] = { name = { es = "Patrón: guanteletes de malla de ensalmador", en = "Pattern: Mender's Mail Gauntlets" }, drop = { 2748, 5709, 5710, 5715, 5719, 5721, 7267, 7271, 7272, 7273, 7275, 7796, 7797, 8127, 8440 }, o = "questie" }
  t[252922] = { name = { es = "Patrón: cinturón de malla de acechador", en = "Pattern: Stalker's Mail Belt" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252923] = { name = { es = "Patrón: cinturón de malla de clamacielos", en = "Pattern: Skycaller's Mail Belt" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252924] = { name = { es = "Patrón: cinturón de malla de hostigador", en = "Pattern: Skirmisher's Mail Belt" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252925] = { name = { es = "Patrón: cinturón de malla de ensalmador", en = "Pattern: Mender's Mail Belt" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252926] = { name = { es = "Patrón: hombreras de escórpido flexibles", en = "Pattern: Supple Scorpid Shoulders" }, drop = { 7115 }, o = "questie" }
  t[252927] = { name = { es = "Patrón: brazales de escórpido cargados", en = "Pattern: Charged Scorpid Bracers" }, drop = { 6527 }, o = "questie" }
  t[252928] = { name = { es = "Patrón: botas de escórpido pesadas", en = "Pattern: Heavy Scorpid Boots" }, drop = { 6004 }, o = "questie" }
  t[252929] = { name = { es = "Patrón: cinturón de escórpido flexible", en = "Pattern: Supple Scorpid Belt" }, drop = { 6198, 8581 }, o = "questie" }
  t[252930] = { name = { es = "Patrón: guanteletes de escórpido cargados", en = "Pattern: Charged Scorpid Gauntlets" }, drop = { 1784 }, o = "questie" }
  t[252931] = { name = { es = "Patrón: yelmo de escórpido flexible", en = "Pattern: Supple Scorpid Helm" }, drop = { 6006 }, o = "questie" }
  t[252932] = { name = { es = "Patrón: jubón de escórpido cargado", en = "Pattern: Charged Scorpid Vest" }, drop = { 6195 }, o = "questie" }
  t[252933] = { name = { es = "Patrón: jubón de escórpido flexible", en = "Pattern: Supple Scorpid Vest" }, vendor = { 266901 }, o = "questie" }
  t[252934] = { name = { es = "Patrón: leotardos de escórpido cargados", en = "Pattern: Charged Scorpid Leggings" }, drop = { 11291 }, o = "questie" }
  t[252935] = { name = { es = "Patrón: escarpes de escórpido flexibles", en = "Pattern: Supple Scorpid Sabatons" }, drop = { 8597 }, o = "questie" }
  t[252936] = { name = { es = "Patrón: botas de escórpido cargadas", en = "Pattern: Charged Scorpid Boots" }, drop = { 7379 }, o = "questie" }
  t[252937] = { name = { es = "Patrón: leotardos de escamas de dragón rojo", en = "Pattern: Red Dragonscale Leggings" }, drop = { 10425 }, o = "questie" }
  t[252938] = { name = { es = "Patrón: yelmo de escamas de dragón azul", en = "Pattern: Blue Dragonscale Helm" }, drop = { 261770, 261774, 261780, 261968, 262164, 262167, 262197 }, o = "questie" }
  t[252939] = { name = { es = "Patrón: yelmo de escamas de dragón negro", en = "Pattern: Black Dragonscale Helm" }, drop = { 10318 }, o = "questie" }
  t[252940] = { name = { es = "Patrón: leotardos de escórpido prístinos", en = "Pattern: Pristine Scorpid Leggings" }, drop = { 10499 }, o = "questie" }
  t[252941] = { name = { es = "Patrón: complemento basto para armadura místico", en = "Pattern: Mystic Rugged Armor Kit" }, vendor = { 248201, 256734 }, o = "questie" }
  t[252942] = { name = { es = "Patrón: complemento basto para armadura fuerte", en = "Pattern: Forceful Rugged Armor Kit" }, vendor = { 7854 }, o = "questie" }
  t[253249] = { name = { es = "Bandera de la Horda", en = "Horde Flag" }, obj = { 577731 }, o = "questie" }
  t[253341] = { name = { es = "Pluma de búho de Hyjal", en = "Hyjal Owl Feather" }, drop = { 249053, 261914 }, obj = { 577746 }, o = "questie" }
  t[253591] = { name = { es = "Manzana tempestuosa madura", en = "Ripe Stormapple" }, obj = { 578937 }, o = "questie" }
  t[253595] = { name = { es = "Polvo de alabatiente", en = "Flutterfly Dust" }, obj = { 578959 }, o = "questie" }
  t[253596] = { name = { es = "Máscara de bandido manchada de sangre", en = "Blood-Stained Bandit Mask" }, drop = { 252820 }, o = "questie" }
  t[253597] = { name = { es = "Solomillo de zancavendavales de las Tierras Bajas", en = "Lowlands Galestrider Tenderloin" }, drop = { 251707 }, o = "questie" }
  t[253665] = { name = { es = "Patrón: bolsa de componentes de lino", en = "Pattern: Linen Reagent Bag" }, vendor = { 1347, 1454, 1474, 1672, 2394, 2668, 2669, 2670, 3005, 3091, 3096, 3364, 3485, 4168, 4189 }, o = "questie" }
  t[253668] = { name = { es = "Patrón: bolsa de componentes de lana", en = "Pattern: Woolen Reagent Bag" }, vendor = { 1347, 1454, 1474, 1672, 2394, 2668, 2669, 2670, 3005, 3091, 3096, 3364, 3485, 4168, 4189 }, o = "questie" }
  t[253710] = { name = { es = "Aleta dorsal de Bruuz", en = "Bruuz's Dorsal Fin" }, drop = { 209797 }, o = "questie" }
  t[253711] = { name = { es = "Guardamuñecas de goliat", en = "Goliath's Wristguards" }, drop = { 218032 }, o = "questie" }
  t[253890] = { name = { es = "Patrón: botas prístinas", en = "Pattern: Pristine Boots" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253892] = { name = { es = "Patrón: botas sedosas", en = "Pattern: Silky Boots" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253894] = { name = { es = "Patrón: botas de llamas", en = "Pattern: Flame Boots" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253896] = { name = { es = "Patrón: botas de las Sombras", en = "Pattern: Shadow Boots" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253898] = { name = { es = "Patrón: botas nacaradas", en = "Pattern: Pearly Boots" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253900] = { name = { es = "Patrón: botas brillantes", en = "Pattern: Shining Boots" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253902] = { name = { es = "Patrón: gonela prístina de filigrana", en = "Pattern: Filigreed Pristine Gown" }, drop = { 643, 644, 645, 646, 647, 1763, 3586, 3653, 3669, 3671, 3864, 3865, 3914, 5912, 11517 }, o = "questie" }
  t[253904] = { name = { es = "Patrón: gonela sedosa de filigrana", en = "Pattern: Filigreed Silky Gown" }, drop = { 643, 644, 645, 646, 647, 1763, 3586, 3653, 3669, 3671, 3864, 3865, 3914, 5912, 11517 }, o = "questie" }
  t[253906] = { name = { es = "Patrón: gonela de llamas de filigrana", en = "Pattern: Filigreed Flame Gown" }, drop = { 643, 644, 645, 646, 647, 1763, 3586, 3653, 3669, 3671, 3864, 3865, 3914, 5912, 11517 }, o = "questie" }
  t[253908] = { name = { es = "Patrón: gonela de las Sombras de filigrana", en = "Pattern: Filigreed Shadow Gown" }, drop = { 643, 644, 645, 646, 647, 1763, 3586, 3653, 3669, 3671, 3864, 3865, 3914, 5912, 11517 }, o = "questie" }
  t[253910] = { name = { es = "Patrón: gonela nacarada de filigrana", en = "Pattern: Filigreed Pearly Gown" }, drop = { 643, 644, 645, 646, 647, 1763, 3586, 3653, 3669, 3671, 3864, 3865, 3914, 5912, 11517 }, o = "questie" }
  t[253912] = { name = { es = "Patrón: gonela brillante de filigrana", en = "Pattern: Filigreed Shining Gown" }, drop = { 643, 644, 645, 646, 647, 1763, 3586, 3653, 3669, 3671, 3864, 3865, 3914, 5912, 11517 }, o = "questie" }
  t[253914] = { name = { es = "Patrón: guantes prístinos", en = "Pattern: Pristine Gloves" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253916] = { name = { es = "Patrón: guantes sedosos", en = "Pattern: Silky Gloves" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253918] = { name = { es = "Patrón: guantes de llamas", en = "Pattern: Flame Gloves" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253920] = { name = { es = "Patrón: guantes de las Sombras", en = "Pattern: Shadow Gloves" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253922] = { name = { es = "Patrón: guantes nacarados", en = "Pattern: Pearly Gloves" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253924] = { name = { es = "Patrón: guantes brillantes", en = "Pattern: Shining Gloves" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253926] = { name = { es = "Patrón: fajín prístino", en = "Pattern: Pristine Sash" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253928] = { name = { es = "Patrón: fajín sedoso", en = "Pattern: Silky Sash" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253930] = { name = { es = "Patrón: fajín de llamas", en = "Pattern: Flame Sash" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253932] = { name = { es = "Patrón: fajín de las Sombras", en = "Pattern: Shadow Sash" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253934] = { name = { es = "Patrón: fajín nacarado", en = "Pattern: Pearly Sash" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253936] = { name = { es = "Patrón: fajín brillante", en = "Pattern: Shining Sash" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253938] = { name = { es = "Patrón: leotardos prístinos de filigrana", en = "Pattern: Filigreed Pristine Leggings" }, drop = { 639, 1696, 3654, 3670, 3673, 3674, 3865, 3872, 3886, 3887, 3927, 4274, 4275, 4278, 4279 }, o = "questie" }
  t[253940] = { name = { es = "Patrón: leotardos sedosos de filigrana", en = "Pattern: Filigreed Silky Leggings" }, drop = { 639, 1696, 3654, 3670, 3673, 3674, 3865, 3872, 3886, 3887, 3927, 4274, 4275, 4278, 4279 }, o = "questie" }
  t[253942] = { name = { es = "Patrón: leotardos de llamas de filigrana", en = "Pattern: Filigreed Flame Leggings" }, drop = { 639, 1696, 3654, 3670, 3673, 3674, 3865, 3872, 3886, 3887, 3927, 4274, 4275, 4278, 4279 }, o = "questie" }
  t[253944] = { name = { es = "Patrón: leotardos de las Sombras de filigrana", en = "Pattern: Filigreed Shadow Leggings" }, drop = { 639, 1696, 3654, 3670, 3673, 3674, 3864, 3865, 3872, 3886, 3887, 3927, 4274, 4275, 4278 }, o = "questie" }
  t[253946] = { name = { es = "Patrón: leotardos nacarados de filigrana", en = "Pattern: Filigreed Pearly Leggings" }, drop = { 639, 1696, 3654, 3670, 3673, 3674, 3865, 3872, 3886, 3887, 3927, 4274, 4275, 4278, 4279 }, o = "questie" }
  t[253948] = { name = { es = "Patrón: leotardos brillantes de filigrana", en = "Pattern: Filigreed Shining Leggings" }, drop = { 639, 1696, 3654, 3670, 3673, 3674, 3865, 3872, 3886, 3887, 3927, 4274, 4275, 4278, 4279 }, o = "questie" }
  t[253950] = { name = { es = "Patrón: diadema prístina", en = "Pattern: Pristine Circlet" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253952] = { name = { es = "Patrón: diadema sedosa", en = "Pattern: Silky Circlet" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253954] = { name = { es = "Patrón: diadema de llamas", en = "Pattern: Flame Circlet" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253956] = { name = { es = "Patrón: diadema de las Sombras", en = "Pattern: Shadow Circlet" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253958] = { name = { es = "Patrón: diadema nacarada", en = "Pattern: Pearly Circlet" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253960] = { name = { es = "Patrón: diadema brillante", en = "Pattern: Shining Circlet" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253962] = { name = { es = "Patrón: gonela prístina", en = "Pattern: Pristine Gown" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253964] = { name = { es = "Patrón: gonela sedosa", en = "Pattern: Silky Gown" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253966] = { name = { es = "Patrón: gonela de llamas", en = "Pattern: Flame Gown" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253968] = { name = { es = "Patrón: gonela de las Sombras", en = "Pattern: Shadow Gown" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253970] = { name = { es = "Patrón: gonela nacarada", en = "Pattern: Pearly Gown" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253972] = { name = { es = "Patrón: gonela brillante", en = "Pattern: Shining Gown" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253974] = { name = { es = "Patrón: bolsa de componentes de seda", en = "Pattern: Silk Reagent Bag" }, vendor = { 253139 }, o = "questie" }
  t[253976] = { name = { es = "Patrón: diadema prístina de filigrana", en = "Pattern: Filigreed Pristine Circlet" }, drop = { 1663, 1666, 1716, 1717, 1720, 3974, 3983, 4420, 4421, 4422, 4424, 4425, 4428, 4543, 4829 }, o = "questie" }
  t[253978] = { name = { es = "Patrón: diadema sedosa de filigrana", en = "Pattern: Filigreed Silky Circlet" }, drop = { 1663, 1666, 1716, 1717, 1720, 3974, 3983, 4420, 4421, 4422, 4424, 4425, 4428, 4543, 4829 }, o = "questie" }
  t[253980] = { name = { es = "Patrón: diadema de llamas de filigrana", en = "Pattern: Filigreed Flame Circlet" }, drop = { 1663, 1666, 1716, 1717, 1720, 3974, 3983, 4420, 4421, 4422, 4424, 4425, 4428, 4543, 4829 }, o = "questie" }
  t[253982] = { name = { es = "Patrón: diadema de las Sombras de filigrana", en = "Pattern: Filigreed Shadow Circlet" }, drop = { 1663, 1666, 1716, 1717, 1720, 3974, 3983, 4420, 4421, 4422, 4424, 4425, 4428, 4543, 4829 }, o = "questie" }
  t[253984] = { name = { es = "Patrón: diadema nacarada de filigrana", en = "Pattern: Filigreed Pearly Circlet" }, drop = { 1663, 1666, 1716, 1717, 1720, 3974, 3983, 4420, 4421, 4422, 4424, 4425, 4428, 4543, 4829 }, o = "questie" }
  t[253986] = { name = { es = "Patrón: diadema brillante de filigrana", en = "Pattern: Filigreed Shining Circlet" }, drop = { 1663, 1666, 1716, 1717, 1720, 3974, 3983, 4420, 4421, 4422, 4424, 4425, 4428, 4543, 4829 }, o = "questie" }
  t[253988] = { name = { es = "Patrón: leotardos prístinos", en = "Pattern: Pristine Leggings" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253990] = { name = { es = "Patrón: leotardos sedosos", en = "Pattern: Silky Leggings" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253992] = { name = { es = "Patrón: leotardos de llamas", en = "Pattern: Flame Leggings" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253994] = { name = { es = "Patrón: leotardos de las Sombras", en = "Pattern: Shadow Leggings" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253996] = { name = { es = "Patrón: leotardos nacarados", en = "Pattern: Pearly Leggings" }, vendor = { 248202, 256735 }, o = "questie" }
  t[253998] = { name = { es = "Patrón: leotardos brillantes", en = "Pattern: Shining Leggings" }, vendor = { 248202, 256735 }, o = "questie" }
  t[254000] = { name = { es = "Patrón: leotardos terráneos", en = "Pattern: Earthen Leggings" }, drop = { 4116 }, o = "questie" }
  t[254014] = { name = { es = "Patrón: zapatillas de seda terránea", en = "Pattern: Earthen Silk Slippers" }, drop = { 2552 }, o = "questie" }
  t[254016] = { name = { es = "Patrón: caperuza de seda terránea", en = "Pattern: Earthen Silk Hood" }, drop = { 4719 }, o = "questie" }
  t[254018] = { name = { es = "Patrón: guantes de seda terránea", en = "Pattern: Earthen Silk Gloves" }, drop = { 701 }, o = "questie" }
  t[254020] = { name = { es = "Patrón: puños de seda terránea", en = "Pattern: Earthen Silk Cuffs" }, drop = { 4359 }, o = "questie" }
  t[254022] = { name = { es = "Patrón: manijas áureas", en = "Pattern: Gilded Handwraps" }, drop = { 873 }, o = "questie" }
  t[254024] = { name = { es = "Patrón: manijas rabiosas", en = "Pattern: Frothing Handwraps" }, vendor = { 248202, 256735 }, o = "questie" }
  t[254026] = { name = { es = "Patrón: manijas ígneas", en = "Pattern: Fiery Handwraps" }, vendor = { 248202, 256735 }, o = "questie" }
  t[254028] = { name = { es = "Patrón: manijas negras", en = "Pattern: Black Handwraps" }, vendor = { 248202, 256735 }, o = "questie" }
  t[254030] = { name = { es = "Patrón: manijas doradas", en = "Pattern: Golden Handwraps" }, vendor = { 248202, 256735 }, o = "questie" }
  t[254032] = { name = { es = "Patrón: manijas radiantes", en = "Pattern: Radiant Handwraps" }, vendor = { 248202, 256735 }, o = "questie" }
  t[254034] = { name = { es = "Patrón: hombreras de seda terránea", en = "Pattern: Earthen Silk Shoulders" }, drop = { 2907 }, o = "questie" }
  t[254036] = { name = { es = "Patrón: bolsa de componentes de tejido mágico", en = "Pattern: Mageweave Reagent Bag" }, vendor = { 248202, 256735 }, o = "questie" }
  t[254038] = { name = { es = "Patrón: cordón áureo", en = "Pattern: Gilded Cord" }, drop = { 3975, 3976, 3977, 4542, 4854, 6487, 6906, 6907, 6910, 7023, 7206, 7228, 7272, 7291, 7354 }, o = "questie" }
  t[254040] = { name = { es = "Patrón: cordón rabioso", en = "Pattern: Frothing Cord" }, drop = { 3975, 3976, 3977, 4542, 4854, 6487, 6906, 6907, 6910, 7023, 7206, 7228, 7272, 7291, 7354 }, o = "questie" }
  t[254042] = { name = { es = "Patrón: cordón ígneo", en = "Pattern: Fiery Cord" }, drop = { 3975, 3976, 3977, 4542, 4854, 6487, 6906, 6907, 6910, 7023, 7206, 7228, 7272, 7291, 7354 }, o = "questie" }
  t[254044] = { name = { es = "Patrón: cordón negro", en = "Pattern: Black Cord" }, drop = { 3975, 3976, 3977, 4542, 4854, 6487, 6906, 6907, 6910, 7023, 7206, 7228, 7272, 7291, 7354 }, o = "questie" }
  t[254046] = { name = { es = "Patrón: cordón dorado", en = "Pattern: Golden Cord" }, drop = { 3975, 3976, 3977, 4542, 4854, 6487, 6906, 6907, 6910, 7023, 7206, 7228, 7272, 7291, 7354 }, o = "questie" }
  t[254048] = { name = { es = "Patrón: cordón radiante", en = "Pattern: Radiant Cord" }, drop = { 3975, 3976, 3977, 4542, 4854, 6487, 6906, 6907, 6910, 7023, 7206, 7228, 7272, 7291, 7354 }, o = "questie" }
  t[254050] = { name = { es = "Patrón: hombreras de diezmo abisal", en = "Pattern: Nethergeld Shoulders" }, vendor = { 248202, 256735 }, o = "questie" }
  t[254052] = { name = { es = "Patrón: hombreras de rabia abisal", en = "Pattern: Netherfroth Shoulders" }, vendor = { 248202, 256735 }, o = "questie" }
  t[254054] = { name = { es = "Patrón: hombreras de llama abisal", en = "Pattern: Netherflame Shoulders" }, vendor = { 248202, 256735 }, o = "questie" }
  t[254056] = { name = { es = "Patrón: hombreras de perla abisal", en = "Pattern: Netherpearl Shoulders" }, vendor = { 248202, 256735 }, o = "questie" }
  t[254058] = { name = { es = "Patrón: hombreras de brillo abisal", en = "Pattern: Nethershine Shoulders" }, vendor = { 248202, 256735 }, o = "questie" }
  t[254060] = { name = { es = "Patrón: hombreras de Luz Abisal", en = "Pattern: Netherlight Shoulders" }, vendor = { 248202, 256735 }, o = "questie" }
  t[254062] = { name = { es = "Patrón: puños de diezmo abisal", en = "Pattern: Nethergeld Cuffs" }, vendor = { 248202, 256735 }, o = "questie" }
  t[254064] = { name = { es = "Patrón: puños de rabia abisal", en = "Pattern: Netherfroth Cuffs" }, vendor = { 248202, 256735 }, o = "questie" }
  t[254066] = { name = { es = "Patrón: puños de llama abisal", en = "Pattern: Netherflame Cuffs" }, vendor = { 248202, 256735 }, o = "questie" }
  t[254068] = { name = { es = "Patrón: puños de perla abisal", en = "Pattern: Netherpearl Cuffs" }, vendor = { 248202, 256735 }, o = "questie" }
  t[254070] = { name = { es = "Patrón: puños de brillo abisal", en = "Pattern: Nethershine Cuffs" }, vendor = { 248202, 256735 }, o = "questie" }
  t[254072] = { name = { es = "Patrón: puños de Luz Abisal", en = "Pattern: Netherlight Cuffs" }, vendor = { 248202, 256735 }, o = "questie" }
  t[254074] = { name = { es = "Patrón: cordón Telafantasma", en = "Pattern: Ghostweave Cord" }, drop = { 6126 }, o = "questie" }
  t[254076] = { name = { es = "Patrón: guantes de tejido terráneo", en = "Pattern: Earthenweave Gloves" }, drop = { 5852 }, o = "questie" }
  t[254078] = { name = { es = "Patrón: cordón de tejido terráneo", en = "Pattern: Earthenweave Cord" }, drop = { 4467 }, o = "questie" }
  t[254080] = { name = { es = "Patrón: bolsa de componentes de paño rúnico", en = "Pattern: Runecloth Reagent Bag" }, vendor = { 248202, 256735 }, o = "questie" }
  t[254082] = { name = { es = "Patrón: ceñidor áureo", en = "Pattern: Gilded Waistcord" }, vendor = { 248202, 256735 }, o = "questie" }
  t[254084] = { name = { es = "Patrón: ceñidor rabioso", en = "Pattern: Frothing Waistcord" }, vendor = { 248202, 256735 }, o = "questie" }
  t[254086] = { name = { es = "Patrón: ceñidor ígneo", en = "Pattern: Fiery Waistcord" }, vendor = { 248202, 256735 }, o = "questie" }
  t[254088] = { name = { es = "Patrón: ceñidor negro", en = "Pattern: Black Waistcord" }, vendor = { 248202, 256735 }, o = "questie" }
  t[254090] = { name = { es = "Patrón: ceñidor dorado", en = "Pattern: Golden Waistcord" }, vendor = { 248202, 256735 }, o = "questie" }
  t[254092] = { name = { es = "Patrón: ceñidor radiante", en = "Pattern: Radiant Waistcord" }, vendor = { 248202, 256735 }, o = "questie" }
  t[254094] = { name = { es = "Patrón: botas de tejido terráneo", en = "Pattern: Earthenweave Boots" }, drop = { 5297 }, o = "questie" }
  t[254096] = { name = { es = "Patrón: guantes áureos", en = "Pattern: Gilded Gloves" }, drop = { 2748, 5709, 5710, 5715, 5719, 5721, 7267, 7271, 7272, 7273, 7275, 7796, 7797, 8127, 8440 }, o = "questie" }
  t[254098] = { name = { es = "Patrón: guantes rabiosos", en = "Pattern: Frothing Gloves" }, drop = { 2748, 5709, 5710, 5715, 5719, 5721, 7267, 7271, 7272, 7273, 7275, 7796, 7797, 8127, 8440 }, o = "questie" }
  t[254100] = { name = { es = "Patrón: guantes ígneos", en = "Pattern: Fiery Gloves" }, drop = { 2748, 5709, 5710, 5715, 5719, 5721, 7267, 7271, 7272, 7273, 7275, 7796, 7797, 8127, 8440 }, o = "questie" }
  t[254102] = { name = { es = "Patrón: guantes negros", en = "Pattern: Black Gloves" }, drop = { 2748, 5709, 5710, 5715, 5719, 5721, 7267, 7271, 7272, 7273, 7275, 7796, 7797, 8127, 8440 }, o = "questie" }
  t[254104] = { name = { es = "Patrón: guantes dorados", en = "Pattern: Golden Gloves" }, drop = { 2748, 5709, 5710, 5715, 5719, 5721, 7267, 7271, 7272, 7273, 7275, 7796, 7797, 8127, 8440 }, o = "questie" }
  t[254106] = { name = { es = "Patrón: guantes radiantes", en = "Pattern: Radiant Gloves" }, drop = { 2748, 5709, 5710, 5715, 5719, 5721, 7267, 7271, 7272, 7273, 7275, 7796, 7797, 8127, 8440 }, o = "questie" }
  t[254108] = { name = { es = "Patrón: sandalias áureas", en = "Pattern: Gilded Sandals" }, vendor = { 248202, 256735 }, o = "questie" }
  t[254110] = { name = { es = "Patrón: sandalias rabiosas", en = "Pattern: Frothing Sandals" }, vendor = { 248202, 256735 }, o = "questie" }
  t[254112] = { name = { es = "Patrón: sandalias ígneas", en = "Pattern: Fiery Sandals" }, vendor = { 248202, 256735 }, o = "questie" }
  t[254114] = { name = { es = "Patrón: sandalias negras", en = "Pattern: Black Sandals" }, vendor = { 248202, 256735 }, o = "questie" }
  t[254116] = { name = { es = "Patrón: sandalias doradas", en = "Pattern: Golden Sandals" }, vendor = { 248202, 256735 }, o = "questie" }
  t[254118] = { name = { es = "Patrón: sandalias radiantes", en = "Pattern: Radiant Sandals" }, vendor = { 248202, 256735 }, o = "questie" }
  t[254120] = { name = { es = "Patrón: manto de tejido terráneo", en = "Pattern: Earthenweave Mantle" }, drop = { 1785 }, o = "questie" }
  t[254122] = { name = { es = "Patrón: jubón de tejido terráneo", en = "Pattern: Earthenweave Vest" }, drop = { 7523 }, o = "questie" }
  t[254124] = { name = { es = "Patrón: puños de paño rúnico", en = "Pattern: Runecloth Cuffs" }, vendor = { 266901 }, o = "questie" }
  t[254126] = { name = { es = "Patrón: leotardos de tejido terráneo", en = "Pattern: Earthenweave Leggings" }, drop = { 7139 }, o = "questie" }
  t[254128] = { name = { es = "Patrón: manto Telafantasma", en = "Pattern: Ghostweave Mantle" }, drop = { 5978 }, o = "questie" }
  t[254130] = { name = { es = "Patrón: botas Telafantasma", en = "Pattern: Ghostweave Boots" }, drop = { 8520 }, o = "questie" }
  t[254132] = { name = { es = "Patrón: puños de tejido terráneo", en = "Pattern: Earthenweave Cuffs" }, drop = { 12178 }, o = "questie" }
  t[254136] = { name = { es = "Patrón: caperuza Telafantasma", en = "Pattern: Ghostweave Hood" }, drop = { 7149 }, o = "questie" }
  t[254138] = { name = { es = "Patrón: corona de tejido terráneo", en = "Pattern: Earthenweave Crown" }, drop = { 1795 }, o = "questie" }
  t[254140] = { name = { es = "Patrón: bolsa de componentes sin fondo", en = "Pattern: Bottomless Reagent Bag" }, drop = { 10417 }, o = "questie" }
  t[254378] = { name = { es = "Garfas de chilladora", en = "Shriekling Talons" }, drop = { 251247, 256092 }, o = "questie" }
  t[254432] = { name = { es = "Tótem de los centauros tallado", en = "Carved Centaur Totem" }, drop = { 4632, 4633, 4634, 4635, 4636, 4637, 4638, 4639, 4640, 4641, 4642, 4643, 4644, 4645, 4646 }, o = "questie" }
  t[254546] = { name = { es = "Muestra de agua de la Finca de Jansen", en = "Jansen Stead Water Sample" }, obj = { 460005 }, o = "questie" }
  t[254547] = { name = { es = "Muestra de agua de la Granja de Molsen", en = "Molsen Farm Water Sample" }, obj = { 460006 }, o = "questie" }
  t[254548] = { name = { es = "Branquia de múrloc de Playa Larga", en = "Longshore Murloc Gill" }, drop = { 126, 515, 127, 171, 456, 458, 513, 517 }, pct = { [126] = 40.0, [515] = 37.5 }, seen = { 126, 515 }, o = "questie" }
  t[254676] = { name = { es = "Suministros industriales sospechosos", en = "Suspicious Industrial Supplies" }, obj = { 581777 }, o = "questie" }
  t[254692] = { name = { es = "Bastón de Ohk'zi", en = "Staff of Ohk'zi" }, drop = { 222233 }, o = "questie" }
  t[254871] = { name = { es = "Nota ensangrentada", en = "Bloody Note" }, obj = { 617704 }, o = "questie" }
  t[254877] = { name = { es = "Pezuña de Namida", en = "Namida's Hoof" }, drop = { 222286 }, o = "questie" }
  t[255007] = { name = { es = "Isomuelle de gólem", en = "Golem Isospring" }, drop = { 114, 36, 115, 480, 276061 }, pct = { [114] = 35.6, [36] = 16.7 }, seen = { 114, 36 }, o = "questie" }
  t[255010] = { name = { es = "Giroestabilizador de cosechador", en = "Harvester Gyrostabilizer" }, drop = { 114, 36, 115, 211953, 211954 }, pct = { [114] = 8.5 }, seen = { 114 }, o = "questie" }
  t[255645] = { name = { es = "Glándula de veneno inflamada", en = "Swollen Venom Sac" }, drop = { 5422, 5423, 5424, 5988, 7405, 7803, 8926, 9691 }, o = "questie" }
  t[255658] = { name = { es = "Talismán de piedra de viento de Al'Aketh", en = "Al'Aketh Windstone Charm" }, drop = { 252664, 252665, 252762, 252763, 252764, 252765, 252767, 253195, 253511, 256966, 270201 }, o = "questie" }
  t[255723] = { name = { es = "Manual: poción de sanación superior", en = "Manual: Greater Healing Potion" }, drop = { 2589 }, o = "questie" }
  t[255724] = { name = { es = "Manual: cataplasma ingeniosa", en = "Manual: Clever Poultice" }, drop = { 910 }, o = "questie" }
  t[255725] = { name = { es = "Manual: poción de sanación excelente", en = "Manual: Superior Healing Potion" }, drop = { 5236 }, o = "questie" }
  t[255726] = { name = { es = "Manual: torniquete de cuero", en = "Manual: Leather Tourniquet" }, drop = { 2739 }, o = "questie" }
  t[255727] = { name = { es = "Manual: cataplasma excelente", en = "Manual: Superior Poultice" }, drop = { 2243 }, o = "questie" }
  t[255728] = { name = { es = "Manual: antídoto potente", en = "Manual: Potent Anti-Venom" }, drop = { 760 }, o = "questie" }
  t[255729] = { name = { es = "Manual: poción de sanación sublime", en = "Manual: Major Healing Potion" }, vendor = { 266901 }, o = "questie" }
  t[255730] = { name = { es = "Manual: torniquete quirúrgico", en = "Manual: Surgical Tourniquet" }, drop = { 6575 }, o = "questie" }
  t[257107] = { name = { es = "Cabeza de matriarca chilladora", en = "Shriekling Matriarch's Head" }, drop = { 253283 }, o = "questie" }
  t[257128] = { name = { es = "Semilla de céfiro", en = "Zephyrseed" }, obj = { 613238 }, o = "questie" }
  t[257941] = { name = { es = "Carne de reptador Canzalvaje", en = "Windsong Crawler Meat" }, drop = { 254588 }, o = "questie" }
  t[257942] = { name = { es = "Cabeza de Vulgara", en = "Vulgara's Head" }, drop = { 254589 }, o = "questie" }
  t[257945] = { name = { es = "Piedra de viento birlada", en = "Pilfered Windstone" }, drop = { 251918, 255534 }, o = "questie" }
  t[258530] = { name = { es = "Cebo de la suerte", en = "Lucky Lure" }, drop = { 757 }, o = "questie" }
  t[258771] = { name = { es = "Oreja de cultor Al'Aketh", en = "Al'Aketh Cultist's Ear" }, drop = { 252664, 252665, 252762, 252763, 252764, 252765, 252767, 253195, 253511, 253622, 256966, 257196, 270201 }, o = "questie" }
  t[258772] = { name = { es = "Cúmulo de piedras de viento", en = "Windstone Cluster" }, obj = { 613286 }, o = "questie" }
  t[258774] = { name = { es = "Hallazgos de Gimashi", en = "Gimashi's Findings" }, drop = { 255003 }, o = "questie" }
  t[260794] = { name = { es = "Envoltura Ez-Thro", en = "EZ-Thro Wrap" }, o = "questie" }
  t[260796] = { name = { es = "SECUR-relleno antideslizante", en = "No Slip SAF-T Padding" }, o = "questie" }
  t[260799] = { name = { es = "SECUR-campana", en = "SAF-T Bell" }, o = "questie" }
  t[260801] = { name = { es = "Mecha a prueba de fuego EZ-Thro", en = "EZ-Thro Fireproof Fuse" }, o = "questie" }
  t[260804] = { name = { es = "SECUR-carcasa", en = "SAF-T Casing" }, o = "questie" }
  t[260808] = { name = { es = "EZ-Thro Tru-Trigger", en = "EZ-Thro Tru-Trigger" }, o = "questie" }
  t[260813] = { name = { es = "SECUR-tubo", en = "SAF-T Tube" }, o = "questie" }
  t[260815] = { name = { es = "Casquillo EZ-Thro", en = "EZ-Thro Shell" }, o = "questie" }
  t[260823] = { name = { es = "Transportador dimensional: Monte Hyjal", en = "Dimensional Transporter - Mt. Hyjal" }, o = "questie" }
  t[260880] = { name = { es = "Núcleo de ensamblaje de aire", en = "Air Construct Core" }, obj = { 616467 }, o = "questie" }
  t[260881] = { name = { es = "Relámpago cristalizado", en = "Crystallized Lightning" }, obj = { 616468 }, o = "questie" }
  t[260883] = { name = { es = "Girocéfiro encantado", en = "Enchanted Gyrozephyr" }, obj = { 616466 }, o = "questie" }
  t[262357] = { name = { es = "Esencia de hueco ventoso", en = "Wind Hollow Essence" }, drop = { 251676 }, o = "questie" }
  t[262640] = { name = { es = "Bolsa para pienso", en = "Feed Satchel" }, obj = { 616740 }, o = "questie" }
  t[262668] = { name = { es = "Rama imbuida de viento", en = "Wind-Infused Bough" }, obj = { 616860 }, o = "questie" }
  t[263415] = { name = { es = "Pluma de la suerte de Raani", en = "Raani's Lucky Feather" }, obj = { 617675 }, o = "questie" }
  t[263418] = { name = { es = "Sello de la familia Cantosombrío", en = "Shadowsong Family Signet" }, obj = { 617674 }, o = "questie" }
  t[263493] = { name = { es = "Hipogrifo caído", en = "Hippogryph Down" }, obj = { 617839 }, o = "questie" }
end bloque() end
do local function bloque()
  t[263972] = { name = { es = "Hacha de leñador", en = "Woodworker's Axe" }, drop = { 256434 }, o = "questie" }
  t[263993] = { name = { es = "Baluarte Rompecielos", en = "Skybreaker Bulwark" }, drop = { 257196 }, o = "questie" }
  t[264202] = { name = { es = "Esquema: SECUR-dinamita", en = "Schematic: SAF-T Dynamite" }, vendor = { 248200, 256733 }, o = "questie" }
  t[264204] = { name = { es = "Esquema: envoltura EZ-Thro", en = "Schematic: EZ-Thro Wrap" }, vendor = { 248200, 256733 }, o = "questie" }
  t[264205] = { name = { es = "Esquema: bomba de cobre EZ-Thro XL", en = "Schematic: EZ-Thro Copper Bomb XL" }, vendor = { 248200, 256733 }, o = "questie" }
  t[264206] = { name = { es = "Esquema: SECUR-relleno antideslizante", en = "Schematic: No Slip SAF-T Padding" }, vendor = { 248200, 256733 }, o = "questie" }
  t[264207] = { name = { es = "Esquema: SECUR-bomba de bronce", en = "Schematic: SAF-T Bronze Bomb" }, drop = { 4281 }, o = "questie" }
  t[264208] = { name = { es = "Esquema: SECUR-dinamita gigante", en = "Schematic: SAF-T Jumbo Dynamite" }, drop = { 1054, 275045 }, o = "questie" }
  t[264209] = { name = { es = "Esquema: SECUR-campana", en = "Schematic: SAF-T Bell" }, vendor = { 248200, 256733 }, o = "questie" }
  t[264210] = { name = { es = "Esquema: oveja de seguridad", en = "Schematic: Shafety Sheep" }, drop = { 1094 }, o = "questie" }
  t[264211] = { name = { es = "Esquema: mecha a prueba de fuego EZ-Thro", en = "Schematic: EZ-Thro Fireproof Fuse" }, vendor = { 248200, 256733 }, o = "questie" }
  t[264212] = { name = { es = "Esquema: mortero de bronce EZ-Thro", en = "Schematic: EZ-Thro Bronze Mortar" }, drop = { 2570 }, o = "questie" }
  t[264213] = { name = { es = "Esquema: granada EZ-Thro", en = "Schematic: EZ-Thro Grenade" }, drop = { 7030 }, o = "questie" }
  t[264214] = { name = { es = "Esquema: SECUR-carcasa", en = "Schematic: SAF-T Casing" }, drop = { 5839 }, o = "questie" }
  t[264215] = { name = { es = "Esquema: SECUR-bomba", en = "Schematic: SAF-T Bomb" }, drop = { 5616 }, o = "questie" }
  t[264216] = { name = { es = "Esquema: capa de campo de emergencia", en = "Schematic: Emergency Field Cloak" }, vendor = { 248200, 256733 }, o = "questie" }
  t[264217] = { name = { es = "Esquema: transportador de alimañas compacto", en = "Schematic: Compact Critter Carrier" }, vendor = { 248200, 256733 }, o = "questie" }
  t[264218] = { name = { es = "Schematic: EZ-Thro Tru-Trigger", en = "Schematic: EZ-Thro Tru-Trigger" }, drop = { 2656 }, o = "questie" }
  t[264219] = { name = { es = "Schematic: Tru-Trigger Frag Bomb", en = "Schematic: Tru-Trigger Frag Bomb" }, drop = { 5474 }, o = "questie" }
  t[264220] = { name = { es = "Esquema: SECUR-paracaídas desechable", en = "Schematic: SAF-T Disposable Parachute" }, vendor = { 248200, 256733 }, o = "questie" }
  t[264221] = { name = { es = "Esquema: navaja gnómica", en = "Schematic: Gnomish Army Knife" }, vendor = { 248200, 256733 }, o = "questie" }
  t[264222] = { name = { es = "Esquema: despojador a distancia", en = "Schematic: Loot-A-Rang" }, vendor = { 248200, 256733 }, o = "questie" }
  t[264223] = { name = { es = "Esquema: SECUR-tubo", en = "Schematic: SAF-T Tube" }, drop = { 7037 }, o = "questie" }
  t[264224] = { name = { es = "Esquema: SECUR-dinamita ingeniosa", en = "Schematic: SAF-T Clever Dynamite" }, drop = { 7033 }, o = "questie" }
  t[264225] = { name = { es = "Esquema: casquillo EZ-Thro", en = "Schematic: EZ-Thro Shell" }, drop = { 7372 }, o = "questie" }
  t[264226] = { name = { es = "Esquema: granada de torio EZ-Thro", en = "Schematic: EZ-Thro Thorium Grenade" }, drop = { 8527 }, o = "questie" }
  t[264227] = { name = { es = "Esquema: bomba oscura EZ-Thro", en = "Schematic: EZ-Thro Dark Bomb" }, drop = { 8545 }, o = "questie" }
  t[264228] = { name = { es = "Esquema: bomba de maná EZ-Thro", en = "Schematic: EZ-Thro Mana Bomb" }, drop = { 9862 }, o = "questie" }
  t[264229] = { name = { es = "Esquema: transportador de campo EZ-Thro: Gadgetzan", en = "Schematic: EZ-Thro Field Transporter: Gadgetzan" }, drop = { 10498 }, o = "questie" }
  t[264230] = { name = { es = "Esquema: SECUR-desgarrador de emergencia: Vista Eterna", en = "Schematic: SAF-T Emergency Ripper: Everlook" }, drop = { 10426 }, o = "questie" }
  t[264231] = { name = { es = "Esquema: SECUR-transportador de campo EZ-Thro: Monte Hyjal", en = "Schematic: EZ and SAF Field Transporter: Mt. Hyjal" }, drop = { 250027 }, o = "questie" }
  t[264232] = { name = { es = "Esquema: batería recargable ultrasegura", en = "Schematic: Ultrasafe Rechargeable Battery" }, vendor = { 248200, 256733 }, o = "questie" }
  t[264233] = { name = { es = "Esquema: transportador dimensional: Monte Hyjal", en = "Schematic: Dimensional Transporter: Mt. Hyjal" }, vendor = { 266901 }, o = "questie" }
  t[264234] = { name = { es = "Esquema: pollotizador gnómico", en = "Schematic: Gnomish Poultryizer" }, vendor = { 248200, 256733 }, o = "questie" }
  t[264235] = { name = { es = "Esquema: parapente goblin ultraligero", en = "Schematic: Ultralight Goblin Glider" }, vendor = { 248200, 256733 }, o = "questie" }
  t[264237] = { name = { es = "Esquema: Sigilador 52", en = "Schematic: Stealthman 52" }, vendor = { 248200, 256733 }, o = "questie" }
  t[264356] = { name = { es = "Colgante de oso garrahielo", en = "Iceclaw Bear Pendant" }, drop = { 706, 946 }, o = "questie" }
  t[264360] = { name = { es = "Carne de diemetradón", en = "Diemetradon Meat" }, drop = { 9162, 9163, 9164 }, o = "questie" }
  t[264361] = { name = { es = "Carne de pterrordáctilo", en = "Pterrordax Meat" }, drop = { 9165, 9166, 9167 }, o = "questie" }
  t[264693] = { name = { es = "Planes de ataque de la Cruzada Escarlata", en = "Scarlet Crusade Attack Plans" }, drop = { 1537, 1538, 250287, 259433 }, o = "questie" }
  t[265105] = { name = { es = "Musgo de lágrima de doncella", en = "Lady's Tear Moss" }, obj = { 619450 }, o = "questie" }
  t[265140] = { name = { es = "Pluma de chilladora prístina", en = "Pristine Shriekling Feather" }, drop = { 256092 }, o = "questie" }
  t[265141] = { name = { es = "Reliquia sangrienta", en = "Bloody Heirloom" }, drop = { 252664, 252665 }, o = "questie" }
  t[265357] = { name = { es = "Hocico de Snargl", en = "Snargl's Snout" }, drop = { 255906 }, o = "questie" }
  t[265358] = { name = { es = "Mena robada", en = "Stolen Ore" }, drop = { 255769, 255770, 255772, 255774, 255906 }, o = "questie" }
  t[265475] = { name = { es = "Cabeza cercenada del comandante Haalien", en = "Commander Haalien's Severed Head" }, drop = { 253622 }, o = "questie" }
  t[265738] = { name = { es = "Pelambre de piel tiznada", en = "Sootfur's Pelt" }, drop = { 258522 }, o = "questie" }
  t[265745] = { name = { es = "Misiva Crepuscular", en = "Twilight Missive" }, drop = { 254560 }, o = "questie" }
  t[265750] = { name = { es = "Cabeza de Chogg", en = "Chogg's Head" }, drop = { 256899 }, o = "questie" }
  t[265751] = { name = { es = "Cabeza de Zac", en = "Zac's Head" }, drop = { 256899 }, o = "questie" }
  t[265806] = { name = { es = "Alga de río", en = "Riverweed" }, obj = { 620422 }, o = "questie" }
  t[265808] = { name = { es = "Bayadulce", en = "Sweetberry" }, obj = { 620424 }, o = "questie" }
  t[265837] = { name = { es = "Cabeza de Kilgar", en = "Kilgar's Head" }, drop = { 256881 }, o = "questie" }
  t[266156] = { name = { es = "Estiércol fresco", en = "Fresh Manure" }, obj = { 626594 }, o = "questie" }
  t[266157] = { name = { es = "Caparazón de centollo gigante", en = "Jumbo Crawfish Shell" }, drop = { 258588 }, o = "questie" }
  t[266251] = { name = { es = "Muñeca abandonada", en = "Discarded Doll" }, obj = { 622001 }, o = "questie" }
  t[266252] = { name = { es = "Guardapelo dañado", en = "Damaged Locket" }, drop = { 259258 }, o = "questie" }
  t[266424] = { name = { es = "Página Crepuscular", en = "Twilight Page" }, obj = { 623246 }, o = "questie" }
  t[266425] = { name = { es = "Talismán Crepuscular", en = "Twilight Charm" }, drop = { 254560, 256798 }, o = "questie" }
  t[266427] = { name = { es = "Registro de Mariscal de campo", en = "Field Marshal's Log" }, drop = { 254560, 256798, 256952, 260969, 260996 }, o = "questie" }
  t[266433] = { name = { es = "Pertenencias abandonadas", en = "Abandoned Belongings" }, obj = { 623295 }, o = "questie" }
  t[266434] = { name = { es = "Reliquia de Resaan", en = "Resaan's Heirloom" }, drop = { 259013 }, o = "questie" }
  t[266884] = { name = { es = "Sombrero de Robbie", en = "Robbie's Hat" }, obj = { 624202 }, o = "questie" }
  t[266888] = { name = { es = "Piel de león preciada", en = "Prized Lion Hide" }, drop = { 259054, 259055 }, o = "questie" }
  t[266889] = { name = { es = "Mazo de guerra de Komuk", en = "Komuk's Warmaul" }, drop = { 259056 }, o = "questie" }
  t[266897] = { name = { es = "Hoja serrada", en = "Saw Blade" }, obj = { 624265 }, o = "questie" }
  t[267086] = { name = { es = "Ojo de Mugg", en = "Eye of Mugg" }, drop = { 258968 }, o = "questie" }
  t[267091] = { name = { es = "Oreja de cultor", en = "Cultist Ear" }, drop = { 258042, 258100, 258102, 258104, 258972, 268423 }, o = "questie" }
  t[267104] = { name = { es = "Escrito del Crepúsculo", en = "Tome of Twilight" }, drop = { 258964 }, o = "questie" }
  t[267223] = { name = { es = "Rastro de huellas", en = "Pawprint Tracing" }, obj = { 625779 }, o = "questie" }
  t[267234] = { name = { es = "Broche Crepuscular", en = "Twilight Bangle" }, drop = { 258042, 258100, 258102, 258104, 258972, 268423 }, o = "questie" }
  t[267266] = { name = { es = "Cabeza de múrloc Aletalodo", en = "Mudfin Murloc Head" }, drop = { 255899, 258573, 258574 }, o = "questie" }
  t[267361] = { name = { es = "Lingote de plata encantado", en = "Enchanted Silver Ingot" }, obj = { 629065 }, o = "questie" }
  t[267412] = { name = { es = "Llave de la Isla de Fenris", en = "Fenris Isle Key" }, drop = { 1942, 1943, 1944, 1948 }, o = "questie" }
  t[267413] = { name = { es = "Datos de los archivos de Gnomeregan", en = "Gnomeregan Archival Data" }, obj = { 629596 }, o = "questie" }
  t[267414] = { name = { es = "Pelambre de leopardo prístino", en = "Pristine Leopard Pelt" }, drop = { 260157 }, pct = { [260157] = 33.3 }, seen = { 260157 }, o = "questie" }
  t[267415] = { name = { es = "Pólvora robada", en = "Stolen Blasting Powder" }, drop = { 1116, 1118 }, o = "questie" }
  t[267416] = { name = { es = "Pellejo de jabalí endurecido", en = "Toughened Boar Hide" }, drop = { 1689 }, o = "questie" }
  t[268344] = { name = { es = "Ojo de múrloc Aguasalada", en = "Saltwater Murloc Eye" }, drop = { 255898, 255899, 255900, 255903, 255904, 256801 }, o = "questie" }
  t[268345] = { name = { es = "Carne de reptador de la arena", en = "Sand Crawler Meat" }, drop = { 255901, 256807 }, o = "questie" }
  t[268518] = { name = { es = "Cabeza del barón", en = "Head of the Baron" }, drop = { 250660 }, o = "questie" }
  t[268536] = { name = { es = "Fardo de heno", en = "Bundle of Hay" }, obj = { 629484 }, o = "questie" }
  t[268540] = { name = { es = "Insignia ensangrentada", en = "Bloodied Insignia" }, drop = { 250618, 250621, 250622, 250623, 250624, 250626, 250627, 250630, 250656, 250689, 255109, 255964 }, o = "questie" }
  t[268548] = { name = { es = "Tonel de pólvora vacío", en = "Empty Powder Keg" }, drop = { 1115, 1116, 1117, 1118 }, o = "questie" }
  t[268573] = { name = { es = "Amuleto de reanimador", en = "Reanimator's Amulet" }, drop = { 260148 }, o = "questie" }
  t[268580] = { name = { es = "Extremidades intactas", en = "Intact Limbs" }, drop = { 250618, 250621, 250622, 250623, 250624, 250626, 250627, 250630, 250656, 250689, 255109, 255964 }, o = "questie" }
  t[268581] = { name = { es = "Ojo de maestro de exploradores", en = "Scoutmaster's Eye" }, drop = { 260211, 260215 }, o = "questie" }
  t[268586] = { name = { es = "Pinza de Garratrampa", en = "Trapclaw's Pincer" }, drop = { 260235 }, o = "questie" }
  t[268633] = { name = { es = "Cabeza de monstruo marino", en = "Sea Monster's Head" }, drop = { 260244 }, o = "questie" }
  t[268801] = { name = { es = "Botella de elixir susurrante", en = "Bottle of Whispering Elixir" }, obj = { 630871, 630885 }, o = "questie" }
  t[268812] = { name = { es = "Residuo de horror susurrante", en = "Whispering Horror Residue" }, drop = { 260396 }, o = "questie" }
  t[269257] = { name = { es = "Partecráneos", en = "Skullbasher" }, drop = { 260973 }, o = "questie" }
  t[269351] = { name = { es = "Maza de verdugo", en = "Executioner's Mace" }, drop = { 256891 }, o = "questie" }
  t[269715] = { name = { es = "Pellejo de león de la sabana", en = "Savannah Lion Hide" }, drop = { 3241, 3416 }, pct = { [3241] = 31.4, [3416] = 4.1 }, o = "questie" }
  t[269719] = { name = { es = "Presa de caza atrapada", en = "Trapped Game" }, obj = { 640104 }, o = "questie" }
  t[269901] = { name = { es = "Esquema: dispositivo de despliegue de estandarte centauro", en = "Schematic: Centaur Banner Deployment Device" }, vendor = { 253139 }, o = "questie" }
  t[269903] = { name = { es = "Esquema: pedal de pie con forma de pezuña", en = "Schematic: Hoof-Shaped Foot Pedal" }, vendor = { 253139, 253140 }, o = "questie" }
  t[270151] = { name = { es = "Órdenes de Benedict", en = "Benedict's Orders" }, drop = { 262119 }, o = "questie" }
  t[270180] = { name = { es = "Núcleo raigal horrible", en = "Horrible Rootcore" }, drop = { 260808 }, o = "questie" }
  t[270302] = { name = { es = "Pelambre de Chakuyak", en = "Chakuyak's Pelt" }, drop = { 268558 }, o = "questie" }
  t[270305] = { name = { es = "Tridente Escamasalada", en = "Brinescale Trident" }, drop = { 262397 }, o = "questie" }
  t[270308] = { name = { es = "La primera tablilla de I'lalai", en = "The First Tablet of I'lalai" }, obj = { 642943 }, o = "questie" }
  t[270309] = { name = { es = "La segunda tablilla de I'lalai", en = "The Second Tablet of I'lalai" }, obj = { 642944 }, o = "questie" }
  t[270310] = { name = { es = "La tercera tablilla de I'lalai", en = "The Third Tablet of I'lalai" }, obj = { 642945 }, o = "questie" }
  t[270311] = { name = { es = "La cuarta tablilla de I'lalai", en = "The Fourth Tablet of I'lalai" }, obj = { 642946 }, o = "questie" }
  t[270333] = { name = { es = "Artefacto imbuido de vudú", en = "Voodoo-Infused Artifact" }, drop = { 259979, 259981, 259987, 260353, 270912 }, o = "questie" }
  t[270343] = { name = { es = "Fetiche de I'lalai", en = "I'lalai Fetish" }, drop = { 258792, 263196, 263899 }, o = "questie" }
  t[270435] = { name = { es = "Cabeza de Rudolph Gelhardt", en = "Rudolph Gelhardt's Head" }, drop = { 259431 }, o = "questie" }
  t[270865] = { name = { es = "Reliquia titánica", en = "Titan Relic" }, drop = { 260326 }, o = "questie" }
  t[270866] = { name = { es = "Reliquia titánica", en = "Titan Relic" }, drop = { 260326 }, o = "questie" }
  t[271100] = { name = { es = "Carne de raptor de la espesura", en = "Thicket Raptor Meat" }, drop = { 260325, 260800, 260801, 271732 }, o = "questie" }
  t[271343] = { name = { es = "Trozo de nota", en = "Note Scrap" }, drop = { 1973, 1974 }, o = "questie" }
  t[271350] = { name = { es = "Alma torturada", en = "Tortured Soul" }, drop = { 1973, 1974 }, o = "questie" }
  t[271425] = { name = { es = "Estandarte de maestro del acero", en = "Blademaster's Banner" }, drop = { 263071 }, o = "questie" }
  t[271431] = { name = { es = "Manzana fresca", en = "Fresh Apple" }, obj = { 645233 }, o = "questie" }
  t[271432] = { name = { es = "Pelambre de coyote", en = "Coyote Pelt" }, drop = { 259267 }, o = "questie" }
  t[271612] = { name = { es = "Cabeza de Escaldaron", en = "Head of Scaldaron" }, drop = { 263141 }, o = "questie" }
  t[271613] = { name = { es = "Cabeza de Escaldaron", en = "Head of Scaldaron" }, drop = { 263141 }, o = "questie" }
  t[271620] = { name = { es = "Cajón de supervisor", en = "Foreman's Crate" }, obj = { 645449 }, o = "questie" }
  t[271650] = { name = { es = "Gapo de reptador", en = "Crawler Spittle" }, drop = { 256807 }, o = "questie" }
  t[271653] = { name = { es = "Desengrasante goblin", en = "Goblin Degreaser" }, vendor = { 260565 }, o = "questie" }
  t[271654] = { name = { es = "Veneno caducado", en = "Expired Poison" }, vendor = { 260560 }, o = "questie" }
  t[271657] = { name = { es = "Carnaza fresca", en = "Fresh Chum" }, vendor = { 260487 }, o = "questie" }
  t[271771] = { name = { es = "Fragmento de cristal drenado", en = "Drained Crystal Fragment" }, obj = { 648579 }, o = "questie" }
  t[271776] = { name = { es = "Veneno de víbora del claro", en = "Glade Viper Venom" }, drop = { 263307 }, o = "questie" }
  t[271778] = { name = { es = "Pico de zancudo intacto", en = "Intact Tallstrider Beak" }, drop = { 263348 }, o = "questie" }
  t[271793] = { name = { es = "Pluma de águila ratonera de las llanuras", en = "Plains Buzzard Feather" }, drop = { 263343 }, o = "questie" }
  t[271823] = { name = { es = "Flor silvestre", en = "Wildflower" }, obj = { 648994 }, o = "questie" }
  t[271828] = { name = { es = "Colmillo de faucespectral", en = "Ghostmaw's Fang" }, drop = { 263380 }, o = "questie" }
  t[271872] = { name = { es = "Bastón roto del incinerador Gar'im", en = "Broken Staff of Incinerator Gar'im" }, drop = { 214519 }, seen = { 214519 }, o = "questie" }
  t[271877] = { name = { es = "Montón de madera", en = "Wood Bundle" }, obj = { 645516 }, o = "questie" }
  t[271892] = { name = { es = "Piedra buena", en = "Good Rock" }, obj = { 649094 }, o = "questie" }
  t[271894] = { name = { es = "Cristal ígneo", en = "Fiery Crystal" }, obj = { 649099 }, o = "questie" }
  t[271898] = { name = { es = "Cristal cargado", en = "Charged Crystal" }, obj = { 649097 }, o = "questie" }
  t[271902] = { name = { es = "Cristal nocivo", en = "Noxious Crystal" }, obj = { 649100 }, o = "questie" }
  t[271912] = { name = { es = "Cristal húmedo", en = "Moist Crystal" }, obj = { 649103 }, o = "questie" }
  t[271972] = { name = { es = "Página de diario parcialmente digerido", en = "Partially Digested Journal Page" }, drop = { 253214, 253215, 261786, 262685, 262696, 262697 }, o = "questie" }
  t[272190] = { name = { es = "Llave de Gronok", en = "Gronok's Key" }, drop = { 263749 }, o = "questie" }
  t[272941] = { name = { es = "Troncos gruesos", en = "Thick Logs" }, vendor = { 1650, 2381, 2397, 2664, 3027, 3085, 3400, 4223, 4265, 4553, 5160, 5483, 8307, 12033, 14738 }, o = "questie" }
  t[273001] = { name = { es = "Muestra de toxina de altopenumbra", en = "Gloomrise Toxin Sample" }, drop = { 264096 }, o = "questie" }
  t[273085] = { name = { es = "Plano: fermentador", en = "Blueprint: Fermenter" }, drop = { 250657 }, o = "questie" }
  t[273086] = { name = { es = "Plano: yunque", en = "Blueprint: Anvil" }, drop = { 1763 }, o = "questie" }
  t[273087] = { name = { es = "Plano: hoguera de oficial", en = "Blueprint: Journeyman Campfire" }, drop = { 3673 }, o = "questie" }
  t[273092] = { name = { es = "Plano: robot de reparaciones", en = "Blueprint: Repair Bot" }, drop = { 643 }, o = "questie" }
  t[273096] = { name = { es = "Plano: bastidor para pieles", en = "Blueprint: Tanning Rack" }, drop = { 3886 }, o = "questie" }
  t[273097] = { name = { es = "Plano: jardín de piedra", en = "Blueprint: Rock Garden" }, drop = { 260326 }, o = "questie" }
  t[273098] = { name = { es = "Plano: guía de campo", en = "Blueprint: Field Guide" }, drop = { 3671 }, o = "questie" }
  t[273099] = { name = { es = "Plano: rueca", en = "Blueprint: Spinning Wheel" }, drop = { 246017 }, o = "questie" }
  t[273101] = { name = { es = "Plano: hoguera de experto", en = "Blueprint: Expert Campfire" }, drop = { 258966 }, o = "questie" }
  t[273102] = { name = { es = "Plano: festín de Cocinitas", en = "Blueprint: Cookie's Feast" }, drop = { 645 }, o = "questie" }
  t[273103] = { name = { es = "Plano: recuperador Arcano", en = "Blueprint: Arcane Salvager" }, drop = { 4421, 246020, 250657 }, o = "questie" }
  t[273105] = { name = { es = "Plano: estudio sobre toxinas", en = "Blueprint: Toxin Study" }, drop = { 4278 }, o = "questie" }
  t[273106] = { name = { es = "Plano: invernadero", en = "Blueprint: Greenhouse" }, drop = { 260325 }, o = "questie" }
  t[273109] = { name = { es = "Plano: banco de trabajo de trampero", en = "Blueprint: Trapper's Workbench" }, drop = { 3974, 10430 }, o = "questie" }
  t[273112] = { name = { es = "Plano: laboratorio de alquimia", en = "Blueprint: Alchemy Laboratory" }, drop = { 10508 }, o = "questie" }
  t[273113] = { name = { es = "Plano: forja de maestro", en = "Blueprint: Master Forge" }, drop = { 8983 }, o = "questie" }
  t[273115] = { name = { es = "Plano: horno de hierro", en = "Blueprint: Iron Oven" }, drop = { 9736 }, o = "questie" }
  t[273116] = { name = { es = "Plano: forja Arcana", en = "Blueprint: Arcane Forge" }, drop = { 261809 }, o = "questie" }
  t[273117] = { name = { es = "Plano: banco de trabajo de anarquista", en = "Blueprint: Anarchist's Workbench" }, drop = { 11058 }, o = "questie" }
  t[273118] = { name = { es = "Plano: laboratorio de doctor de peste", en = "Blueprint: Plague Doctor's Laboratory" }, drop = { 11261 }, o = "questie" }
  t[273119] = { name = { es = "Plano: cabaña de pesca", en = "Blueprint: Fishing Hut" }, drop = { 5710 }, o = "questie" }
  t[273120] = { name = { es = "Plano: hibridador de semillas", en = "Blueprint: Seed Hybridizer" }, drop = { 11489 }, o = "questie" }
  t[273121] = { name = { es = "Plano: máquina de costura", en = "Blueprint: Sewing Machine" }, drop = { 10432 }, o = "questie" }
  t[273122] = { name = { es = "Plano: fundición de magma", en = "Blueprint: Molten Foundry" }, drop = { 9156 }, o = "questie" }
  t[273124] = { name = { es = "Plano: telar", en = "Blueprint: Loom" }, drop = { 10436 }, o = "questie" }
  t[273125] = { name = { es = "Dedo índice de exánime", en = "Lich's Index Finger" }, drop = { 10508 }, o = "questie" }
  t[273127] = { name = { es = "Corazón de gólem", en = "Golem Heart" }, drop = { 8983 }, o = "questie" }
  t[273128] = { name = { es = "Chispa de hacedor", en = "Maker's Spark" }, drop = { 261809 }, o = "questie" }
  t[273129] = { name = { es = "Esencia de la anarquía", en = "Essence of Anarchy" }, drop = { 11058 }, o = "questie" }
  t[273130] = { name = { es = "Motor de no-muerte", en = "Undeath Engine" }, drop = { 10432 }, o = "questie" }
  t[273131] = { name = { es = "Gritos embotellados", en = "Bottled Screams" }, drop = { 10436 }, o = "questie" }
  t[273141] = { name = { es = "Plano: expositor de pesca", en = "Blueprint: Fishing Rack" }, drop = { 6243 }, o = "questie" }
  t[273169] = { name = { es = "La magia perdida de los maestros de runas", en = "The Lost Magic of the Runemasters" }, obj = { 650929 }, o = "questie" }
  t[273181] = { name = { es = "Seda cristalina", en = "Crystalline Silk" }, drop = { 264081 }, o = "questie" }
  t[273295] = { name = { es = "Filetes de pescado de temporada", en = "Seasonal Fish Steaks" }, o = "questie" }
  t[273642] = { name = { es = "Anillo del soldado caído", en = "Ring of the Fallen Soldier" }, drop = { 249228, 267125 }, o = "questie" }
  t[273952] = { name = { es = "Patrón: calzas de guardia de la arboleda", en = "Pattern: Grovekeeper Trousers" }, vendor = { 264797 }, o = "questie" }
  t[273953] = { name = { es = "Patrón: mandiletes de guardia de la arboleda", en = "Pattern: Grovekeeper Grips" }, vendor = { 264797 }, o = "questie" }
  t[273954] = { name = { es = "Patrón: hombreras de guardia de la arboleda", en = "Pattern: Grovekeeper Shoulderpads" }, vendor = { 264797 }, o = "questie" }
  t[273955] = { name = { es = "Patrón: apisonadoras de guardia de la arboleda", en = "Pattern: Grovekeeper Stompers" }, vendor = { 264797 }, o = "questie" }
  t[273956] = { name = { es = "Patrón: falda de guardia de la arboleda", en = "Pattern: Grovekeeper Kilt" }, vendor = { 264797 }, o = "questie" }
  t[273957] = { name = { es = "Patrón: mitones de guardia de la arboleda", en = "Pattern: Grovekeeper Mitts" }, vendor = { 264797 }, o = "questie" }
  t[273958] = { name = { es = "Patrón: manto de guardia de la arboleda", en = "Pattern: Grovekeeper Mantle" }, vendor = { 264797 }, o = "questie" }
  t[273959] = { name = { es = "Patrón: sandalias de guardia de la arboleda", en = "Pattern: Grovekeeper Sandals" }, vendor = { 264797 }, o = "questie" }
  t[273960] = { name = { es = "Patrón: musleras de guardia de la arboleda", en = "Pattern: Grovekeeper Legguards" }, vendor = { 264797 }, o = "questie" }
  t[273961] = { name = { es = "Patrón: manoplas de guardia de la arboleda", en = "Pattern: Grovekeeper Handguards" }, vendor = { 264797 }, o = "questie" }
  t[273962] = { name = { es = "Patrón: espaldares de guardia de la arboleda", en = "Pattern: Grovekeeper Pauldrons" }, vendor = { 264797 }, o = "questie" }
  t[273963] = { name = { es = "Patrón: botas de guardia de la arboleda", en = "Pattern: Grovekeeper Boots" }, vendor = { 264797 }, o = "questie" }
  t[273964] = { name = { es = "Patrón: leotardos de guardia de la arboleda", en = "Pattern: Grovekeeper Leggings" }, vendor = { 264797 }, o = "questie" }
  t[273965] = { name = { es = "Patrón: guanteletes de guardia de la arboleda", en = "Pattern: Grovekeeper Gauntlets" }, vendor = { 264797 }, o = "questie" }
  t[273966] = { name = { es = "Patrón: bufas de guardia de la arboleda", en = "Pattern: Grovekeeper Spaulders" }, vendor = { 264797 }, o = "questie" }
  t[273967] = { name = { es = "Patrón: botines de guardia de la arboleda", en = "Pattern: Grovekeeper Treads" }, vendor = { 264797 }, o = "questie" }
  t[273968] = { name = { es = "Patrón: musleras de acechador salvaje", en = "Pattern: Wildstalker's Legguards" }, vendor = { 264797 }, o = "questie" }
  t[273969] = { name = { es = "Patrón: guanteletes de acechador salvaje", en = "Pattern: Wildstalker's Gauntlets" }, vendor = { 264797 }, o = "questie" }
  t[273970] = { name = { es = "Patrón: bufas de acechador salvaje", en = "Pattern: Wildstalker's Spaulders" }, vendor = { 264797 }, o = "questie" }
  t[273971] = { name = { es = "Patrón: grebas de acechador salvaje", en = "Pattern: Wildstalker's Greaves" }, vendor = { 264797 }, o = "questie" }
  t[273972] = { name = { es = "Patrón: pantalones de bengala de maná", en = "Pattern: Manaflare Pants" }, vendor = { 264797 }, o = "questie" }
  t[273973] = { name = { es = "Patrón: guantes de bengala de maná", en = "Pattern: Manaflare Gloves" }, vendor = { 264797 }, o = "questie" }
  t[273974] = { name = { es = "Patrón: manto de bengala de maná", en = "Pattern: Manaflare Mantle" }, vendor = { 264797 }, o = "questie" }
  t[273975] = { name = { es = "Patrón: botas de bengala de maná", en = "Pattern: Manaflare Boots" }, vendor = { 264797 }, o = "questie" }
  t[273976] = { name = { es = "Diseño: leotardos de justicia", en = "Plans: Justice Leggings" }, vendor = { 264797 }, o = "questie" }
  t[273977] = { name = { es = "Diseño: guanteletes de justicia", en = "Plans: Justice Gauntlets" }, vendor = { 264797 }, o = "questie" }
  t[273978] = { name = { es = "Diseño: bufas de justicia", en = "Plans: Justice Spaulders" }, vendor = { 264797 }, o = "questie" }
  t[273979] = { name = { es = "Diseño: grebas de justicia", en = "Plans: Justice Greaves" }, vendor = { 264797 }, o = "questie" }
  t[273980] = { name = { es = "Diseño: quijotes de justicia", en = "Plans: Justice Legplates" }, vendor = { 264797 }, o = "questie" }
  t[273981] = { name = { es = "Diseño: guantes de justicia", en = "Plans: Justice Gloves" }, vendor = { 264797 }, o = "questie" }
  t[273982] = { name = { es = "Diseño: cubrehombros de justicia", en = "Plans: Justice Epaulets" }, vendor = { 264797 }, o = "questie" }
  t[273983] = { name = { es = "Diseño: botines de justicia", en = "Plans: Justice Treads" }, vendor = { 264797 }, o = "questie" }
  t[273984] = { name = { es = "Diseño: musleras de justicia", en = "Plans: Justice Legguards" }, vendor = { 264797 }, o = "questie" }
  t[273985] = { name = { es = "Diseño: manoplas de justicia", en = "Plans: Justice Handguards" }, vendor = { 264797 }, o = "questie" }
  t[273986] = { name = { es = "Diseño: espaldares de justicia", en = "Plans: Justice Pauldrons" }, vendor = { 264797 }, o = "questie" }
  t[273987] = { name = { es = "Diseño: escarpes de justicia", en = "Plans: Justice Sabatons" }, vendor = { 264797 }, o = "questie" }
  t[273988] = { name = { es = "Patrón: pantalones de convicción", en = "Pattern: Pants of Conviction" }, vendor = { 264797 }, o = "questie" }
  t[273989] = { name = { es = "Patrón: guantes de convicción", en = "Pattern: Gloves of Conviction" }, vendor = { 264797 }, o = "questie" }
  t[273990] = { name = { es = "Patrón: manto de convicción", en = "Pattern: Mantle of Conviction" }, vendor = { 264797 }, o = "questie" }
  t[273991] = { name = { es = "Patrón: botines de convicción", en = "Pattern: Treads of Conviction" }, vendor = { 264797 }, o = "questie" }
  t[273992] = { name = { es = "Patrón: leotardos de convicción", en = "Pattern: Leggings of Conviction" }, vendor = { 264797 }, o = "questie" }
  t[273993] = { name = { es = "Patrón: manoplas de convicción", en = "Pattern: Handguards of Conviction" }, vendor = { 264797 }, o = "questie" }
  t[273994] = { name = { es = "Patrón: espaldares de convicción", en = "Pattern: Pauldrons of Conviction" }, vendor = { 264797 }, o = "questie" }
  t[273995] = { name = { es = "Patrón: botas de convicción", en = "Pattern: Boots of Conviction" }, vendor = { 264797 }, o = "questie" }
  t[273996] = { name = { es = "Patrón: pantalones de costura nefasta", en = "Pattern: Grimstitch Pants" }, vendor = { 264797 }, o = "questie" }
  t[273997] = { name = { es = "Patrón: guantes de costura nefasta", en = "Pattern: Grimstitch Gloves" }, vendor = { 264797 }, o = "questie" }
  t[273998] = { name = { es = "Patrón: bufas de costura nefasta", en = "Pattern: Grimstitch Spaulders" }, vendor = { 264797 }, o = "questie" }
  t[273999] = { name = { es = "Patrón: botas de costura nefasta", en = "Pattern: Grimstitch Boots" }, vendor = { 264797 }, o = "questie" }
  t[274000] = { name = { es = "Patrón: leotardos de clamaespíritus", en = "Pattern: Spiritcaller Leggings" }, vendor = { 264797 }, o = "questie" }
  t[274001] = { name = { es = "Patrón: mandiletes de clamaespíritus", en = "Pattern: Spiritcaller Grips" }, vendor = { 264797 }, o = "questie" }
  t[274002] = { name = { es = "Patrón: bufas de clamaespíritus", en = "Pattern: Spiritcaller Spaulders" }, vendor = { 264797 }, o = "questie" }
  t[274003] = { name = { es = "Patrón: botines de clamaespíritus", en = "Pattern: Spiritcaller Treads" }, vendor = { 264797 }, o = "questie" }
  t[274004] = { name = { es = "Patrón: pantalones de clamaespíritus", en = "Pattern: Spiritcaller Pants" }, vendor = { 264797 }, o = "questie" }
  t[274005] = { name = { es = "Patrón: guanteletes de clamaespíritus", en = "Pattern: Spiritcaller Gauntlets" }, vendor = { 264797 }, o = "questie" }
  t[274006] = { name = { es = "Patrón: cubrehombros de clamaespíritus", en = "Pattern: Spiritcaller Epaulets" }, vendor = { 264797 }, o = "questie" }
  t[274007] = { name = { es = "Patrón: grebas de clamaespíritus", en = "Pattern: Spiritcaller Greaves" }, vendor = { 264797 }, o = "questie" }
  t[274008] = { name = { es = "Patrón: leotardos de corazón demoníaco", en = "Pattern: Demonheart Leggings" }, vendor = { 264797 }, o = "questie" }
  t[274009] = { name = { es = "Patrón: guantes de corazón demoníaco", en = "Pattern: Demonheart Gloves" }, vendor = { 264797 }, o = "questie" }
  t[274010] = { name = { es = "Patrón: bufas de corazón demoníaco", en = "Pattern: Demonheart Spaulders" }, vendor = { 264797 }, o = "questie" }
  t[274011] = { name = { es = "Patrón: botas de corazón demoníaco", en = "Pattern: Demonheart Boots" }, vendor = { 264797 }, o = "questie" }
  t[274012] = { name = { es = "Diseño: quijotes de gloria", en = "Plans: Legplates of Glory" }, vendor = { 264797 }, o = "questie" }
  t[274013] = { name = { es = "Diseño: guanteletes de gloria", en = "Plans: Gauntlets of Glory" }, vendor = { 264797 }, o = "questie" }
  t[274014] = { name = { es = "Diseño: sobrehombros de gloria", en = "Plans: Shoulders of Glory" }, vendor = { 264797 }, o = "questie" }
  t[274015] = { name = { es = "Diseño: grebas de gloria", en = "Plans: Greaves of Glory" }, vendor = { 264797 }, o = "questie" }
  t[274016] = { name = { es = "Diseño: musleras de gloria", en = "Plans: Legguards of Glory" }, vendor = { 264797 }, o = "questie" }
  t[274017] = { name = { es = "Diseño: manoplas de gloria", en = "Plans: Handguards of Glory" }, vendor = { 264797 }, o = "questie" }
  t[274018] = { name = { es = "Diseño: espaldares de gloria", en = "Plans: Pauldrons of Glory" }, vendor = { 264797 }, o = "questie" }
  t[274019] = { name = { es = "Diseño: escarpes de gloria", en = "Plans: Sabatons of Glory" }, vendor = { 264797 }, o = "questie" }
  t[274028] = { name = { es = "Pañuelo rojo sangre", en = "Blood Red Bandana" }, drop = { 255262, 255271, 255276, 255309, 255364, 255377, 255391, 256236, 257016, 271780, 271784 }, o = "questie" }
  t[274030] = { name = { es = "Esencia maleable de la Naturaleza", en = "Malleable Essence of Nature" }, o = "questie" }
  t[274044] = { name = { es = "Tótem de fuego retorcido", en = "Twisted Fire Totem" }, drop = { 2701, 2715, 2716, 2717, 2718, 2719, 2720, 2891, 2892, 2893, 2894, 2906, 2907, 2944, 2945 }, o = "questie" }
  t[274045] = { name = { es = "Tótem de tierra retorcida", en = "Twisted Earth Totem" }, drop = { 755, 757, 759, 760, 761, 762, 763, 1106, 5622 }, o = "questie" }
  t[274046] = { name = { es = "Tótem de agua retorcida", en = "Twisted Water Totem" }, drop = { 4358, 4359, 4360, 4361, 4362, 4363 }, o = "questie" }
  t[274047] = { name = { es = "Tótem de aire retorcido", en = "Twisted Air Totem" }, drop = { 4654, 4655, 4656, 4657, 4658, 4659, 4704 }, o = "questie" }
  t[274049] = { drop = { 6229 }, o = "questie" }
  t[274286] = { name = { es = "Cabeza de Durgen Martillo Funesto", en = "Durgen Dirgehammer's Head" }, drop = { 261319 }, o = "questie" }
  t[274289] = { name = { es = "Reliquia enana", en = "Dwarven Heirloom" }, obj = { 652227, 652228 }, o = "questie" }
  t[274393] = { name = { es = "Fórmula: Encantar mano secundaria - Sabiduría", en = "Formula: Enchant Off Hand - Wisdom" }, vendor = { 248199, 256732 }, o = "questie" }
  t[274394] = { name = { es = "Formula: Enchant 2H Weapon - Spellblasting", en = "Formula: Enchant 2H Weapon - Spellblasting" }, vendor = { 248199, 256732 }, o = "questie" }
  t[274399] = { name = { es = "Fórmula: Encantar capa: agilidad", en = "Formula: Enchant Cloak - Agility" }, vendor = { 248199, 256732 }, o = "questie" }
  t[274401] = { name = { es = "Fórmula: Encantar brazales: poder con hechizos superior", en = "Formula: Enchant Bracer - Greater Spellpower" }, vendor = { 248199, 256732 }, o = "questie" }
  t[274463] = { name = { es = "Nota ajada", en = "Tattered Note" }, drop = { 4421 }, o = "questie" }
  t[274491] = { name = { es = "Patrón: calientapezuñas de centauro", en = "Pattern: Centaur Hoofwarmers" }, vendor = { 253139, 253140 }, o = "questie" }
  t[274586] = { name = { es = "Cola de zorro hojalatón", en = "Rustleaf Fox Tail" }, drop = { 249474 }, o = "questie" }
  t[274617] = { name = { es = "Rama de árbol recia", en = "Sturdy Tree Branch" }, obj = { 653120 }, o = "questie" }
  t[274949] = { name = { es = "Pieza de heráldica de la Horda", en = "Scrap of Horde Heraldry" }, drop = { 249229, 249236, 252457, 255183, 263394, 267439 }, o = "questie" }
  t[274966] = { name = { es = "Fulgorvino de Lunargenta", en = "Silvermoon Shimmerwine" }, drop = { 6198, 6199, 8581, 246920, 246991, 247006, 247013, 252865 }, o = "questie" }
  t[274972] = { name = { es = "Receta: estofado de marisco salobre", en = "Recipe: Briny Seafood Stew" }, vendor = { 259962 }, o = "questie" }
  t[274975] = { name = { es = "Cajón de suministros de Rog'mar", en = "Rog'mar Supply Crate" }, obj = { 654618 }, o = "questie" }
  t[274977] = { name = { es = "Receta: colmillopálido sencillo", en = "Recipe: Plain Ol' Paletusk" }, vendor = { 259860 }, o = "questie" }
  t[274979] = { name = { es = "Silfio de Hyjal", en = "Hyjal Silphium" }, obj = { 654624 }, o = "questie" }
  t[275443] = { name = { es = "Cepa muy tóxica", en = "Highly Toxic Strain" }, drop = { 250483 }, o = "questie" }
  t[275482] = { name = { es = "Informe de exploración de Barton", en = "Barton's Scouting Report" }, drop = { 266357 }, o = "questie" }
  t[275580] = { name = { es = "Patrón: guantes de vómito venenoso", en = "Pattern: Venomspew Gloves" }, vendor = { 15179 }, o = "questie" }
  t[275581] = { name = { es = "Patrón: cordón de vómito venenoso", en = "Pattern: Venomspew Cord" }, vendor = { 15179 }, o = "questie" }
  t[275582] = { name = { es = "Patrón: escarpines de vómito venenoso", en = "Pattern: Venomspew Footpads" }, vendor = { 15179 }, o = "questie" }
  t[275583] = { name = { es = "Patrón: guantes de cuidaenjambres", en = "Pattern: Swarmtender's Gloves" }, vendor = { 15179 }, o = "questie" }
  t[275584] = { name = { es = "Patrón: cordón de cuidaenjambres", en = "Pattern: Swarmtender's Cord" }, vendor = { 15179 }, o = "questie" }
  t[275585] = { name = { es = "Patrón: escarpines de cuidaenjambres", en = "Pattern: Swarmtender's Footpads" }, vendor = { 15179 }, o = "questie" }
  t[275598] = { name = { es = "Diseño: mandiletes acuchillavísceras", en = "Plans: Goregasher Grips" }, vendor = { 15176 }, o = "questie" }
  t[275599] = { name = { es = "Diseño: ajustador acuchillavísceras", en = "Plans: Goregasher Support" }, vendor = { 15176 }, o = "questie" }
  t[275600] = { name = { es = "Diseño: apisonadoras acuchillavísceras", en = "Plans: Goregasher Stompers" }, vendor = { 15176 }, o = "questie" }
  t[275601] = { name = { es = "Diseño: mandiletes de señor del nido", en = "Plans: Clutchlord's Grips" }, vendor = { 15176 }, o = "questie" }
  t[275602] = { name = { es = "Diseño: ajustador de señor del nido", en = "Plans: Clutchlord's Support" }, vendor = { 15176 }, o = "questie" }
  t[275603] = { name = { es = "Diseño: apisonadoras de señor del nido", en = "Plans: Clutchlord's Stompers" }, vendor = { 15176 }, o = "questie" }
  t[275635] = { name = { es = "Hoja de la Casa Perenolde", en = "Blade of House Perenolde" }, obj = { 656100 }, o = "questie" }
  t[275636] = { name = { es = "Égida real de Perenolde", en = "Royal Aegis of Perenolde" }, obj = { 656101 }, o = "questie" }
  t[275709] = { name = { es = "Fondos robados", en = "Stolen Funds" }, obj = { 656405 }, o = "questie" }
  t[275713] = { name = { es = "Arco de asaltante", en = "Raider's Bow" }, obj = { 656180 }, o = "questie" }
  t[275716] = { name = { es = "Hacha de batalla de asaltante", en = "Raider's Battleaxe" }, obj = { 656181 }, o = "questie" }
  t[275717] = { name = { es = "Escudo de asaltante", en = "Raider's Shield" }, obj = { 656182 }, o = "questie" }
  t[275718] = { name = { es = "Fruto pera espinosa", en = "Prickly Pear Fruit" }, obj = { 656177 }, o = "questie" }
  t[275719] = { name = { es = "Espinazo deteriorado", en = "Weathered Spine" }, drop = { 3130, 3131, 266852 }, o = "questie" }
  t[275720] = { name = { es = "Pellejo de lagarto resistente", en = "Rough Lizard Hide" }, drop = { 3130, 3131, 266852 }, o = "questie" }
  t[275851] = { name = { es = "Fragmento de cristal necrótico", en = "Necrotic Crystal Fragment" }, drop = { 267006, 275437 }, obj = { 656366 }, o = "questie" }
  t[275882] = { name = { es = "Envío interceptado", en = "Intercepted Shipment" }, obj = { 656398 }, o = "questie" }
  t[275996] = { name = { es = "La fundación de Dalaran", en = "The Founding of Dalaran" }, obj = { 656681 }, o = "questie" }
  t[275997] = { name = { es = "Núcleo de centinela agrietado", en = "Cracked Sentry Core" }, drop = { 246017, 246664 }, obj = { 708078 }, o = "questie" }
  t[276070] = { name = { es = "Cabeza de Chol'aruk", en = "Chol'aruk's Head" }, drop = { 267307 }, o = "questie" }
  t[276087] = { name = { es = "Clavo", en = "Nail" }, obj = { 656809 }, o = "questie" }
  t[276088] = { name = { es = "Ménsula metálica", en = "Metal Bracket" }, obj = { 656812 }, o = "questie" }
  t[276235] = { name = { es = "Esencia de babosa rezumante", en = "Seeping Slime Essence" }, drop = { 262684 }, o = "questie" }
  t[276542] = { name = { es = "Patrón: falda de clamaespíritus", en = "Pattern: Spiritcaller Kilt" }, vendor = { 264797 }, o = "questie" }
  t[276543] = { name = { es = "Patrón: guantes de clamaespíritus", en = "Pattern: Spiritcaller Gloves" }, vendor = { 264797 }, o = "questie" }
  t[276544] = { name = { es = "Patrón: manto de clamaespíritus", en = "Pattern: Spiritcaller Mantle" }, vendor = { 264797 }, o = "questie" }
  t[276545] = { name = { es = "Patrón: botas de clamaespíritus", en = "Pattern: Spiritcaller Boots" }, vendor = { 264797 }, o = "questie" }
  t[276890] = { name = { es = "Diario de Zarla", en = "Zarla's Journal" }, drop = { 255702 }, o = "questie" }
  t[276893] = { name = { es = "Tótem de ritual Faucenegra", en = "Blackmaw Ritual Totem" }, drop = { 247209 }, o = "questie" }
  t[276894] = { name = { es = "Antiguo ídolo Gurubashi", en = "Ancient Gurubashi Idol" }, drop = { 260202 }, o = "questie" }
  t[276916] = { name = { es = "El ojo del Gélido", en = "The Coldbringer's Eye" }, obj = { 660624 }, o = "questie" }
  t[276976] = { name = { es = "Diseño: yelmo nublado cieloforjado", en = "Plans: Cloudy Skyforged Helm" }, vendor = { 264078 }, o = "questie" }
  t[276977] = { name = { es = "Diseño: espaldares nublados cieloforjados", en = "Plans: Cloudy Skyforged Pauldrons" }, vendor = { 264078 }, o = "questie" }
  t[276978] = { name = { es = "Patrón: caperuza nublada tejida por el viento", en = "Pattern: Cloudy Gustwoven Hood" }, vendor = { 264078 }, o = "questie" }
  t[276979] = { name = { es = "Patrón: bufas nubladas tejidas por el viento", en = "Pattern: Cloudy Gustwoven Spaulders" }, vendor = { 264078 }, o = "questie" }
  t[276980] = { name = { es = "Patrón: cobertura nublada hilada por el viento", en = "Pattern: Cloudy Windraveled Cover" }, vendor = { 264078 }, o = "questie" }
  t[276981] = { name = { es = "Patrón: mantones nublados hilados por el viento", en = "Pattern: Cloudy Windraveled Drapes" }, vendor = { 264078 }, o = "questie" }
  t[276982] = { name = { es = "Patrón: capucha nublada cosida por la tormenta", en = "Pattern: Cloudy Stormsewn Cowl" }, vendor = { 264078 }, o = "questie" }
  t[276983] = { name = { es = "Patrón: cubrehombros nublados cosidos por la tormenta", en = "Pattern: Cloudy Stormsewn Epaulets" }, vendor = { 264078 }, o = "questie" }
  t[276984] = { name = { es = "Diseño: yelmo azur cieloforjado", en = "Plans: Azure Skyforged Helm" }, vendor = { 32287 }, o = "questie" }
  t[276985] = { name = { es = "Diseño: espaldares azures cieloforjados", en = "Plans: Azure Skyforged Pauldrons" }, vendor = { 32287 }, o = "questie" }
  t[276986] = { name = { es = "Patrón: caperuza azur tejida por el viento", en = "Pattern: Azure Gustwoven Hood" }, vendor = { 32287 }, o = "questie" }
  t[276987] = { name = { es = "Patrón: bufas azures tejidas por el viento", en = "Pattern: Azure Gustwoven Spaulders" }, vendor = { 32287 }, o = "questie" }
  t[276988] = { name = { es = "Patrón: cobertura azur hilada por el viento", en = "Pattern: Azure Windraveled Cover" }, vendor = { 32287 }, o = "questie" }
  t[276989] = { name = { es = "Patrón: mantones azures hilados por el viento", en = "Pattern: Azure Windraveled Drapes" }, vendor = { 32287 }, o = "questie" }
  t[276990] = { name = { es = "Patrón: capucha azur cosida por la tormenta", en = "Pattern: Azure Stormsewn Cowl" }, vendor = { 32287 }, o = "questie" }
  t[276991] = { name = { es = "Patrón: cubrehombros azures cosidos por la tormenta", en = "Pattern: Azure Stormsewn Epaulets" }, vendor = { 32287 }, o = "questie" }
  t[277112] = { name = { es = "Cabeza de Zum'Rah", en = "Zum'rah's Head" }, drop = { 7271, 220076 }, o = "questie" }
  t[277128] = { name = { es = "Huevos de matriarca Garrasangre", en = "Bloodtalon Matriarch Eggs" }, drop = { 268530 }, o = "questie" }
  t[277129] = { name = { es = "Fragmento de las Tierras de Fuego", en = "Fragment of the Firelands" }, drop = { 9938 }, o = "questie" }
  t[277135] = { name = { es = "Ídolo loa olvidado", en = "Forgotten Loa Idol" }, obj = { 660647 }, o = "questie" }
  t[277140] = { name = { es = "Resplandor de An'she", en = "An'she's Radiance" }, obj = { 660652 }, o = "questie" }
  t[277194] = { name = { es = "Conquistas de Aterratrols", en = "Trollbane Conquests" }, obj = { 660730 }, o = "questie" }
  t[277195] = { name = { es = "El aliado renegado", en = "The Forsaken Ally" }, obj = { 660729 }, o = "questie" }
  t[277196] = { name = { es = "Informes de campaña sobre los saqueos de la Horda", en = "Field Accounts of Horde Razings" }, obj = { 660731 }, o = "questie" }
  t[277197] = { name = { es = "Ciclos de la moral", en = "Cycles of Morality" }, obj = { 660732 }, o = "questie" }
  t[277267] = { name = { es = "Corazón de Faladiel", en = "Faladiel's Heart" }, drop = { 268602 }, o = "questie" }
  t[277269] = { name = { es = "Máscara de Kuramaa", en = "Kuramaa's Mask" }, drop = { 268605 }, o = "questie" }
  t[277277] = { name = { es = "Adornos de Olgra", en = "Olgra's Adornments" }, drop = { 268624 }, o = "questie" }
  t[277278] = { name = { es = "Puñado de eneas", en = "Handful of Cattails" }, obj = { 661093 }, o = "questie" }
  t[277279] = { name = { es = "Cortes de apiáceas", en = "Speargrass Cuttings" }, obj = { 661092 }, o = "questie" }
  t[277331] = { name = { es = "Puñado de piezas complicadas", en = "Handful of Complicated Parts" }, obj = { 660930 }, o = "questie" }
  t[277470] = { name = { es = "Esquema: emisor de anulación de cosechador", en = "Schematic: Harvester Override Signalcaster" }, drop = { 276061 }, o = "questie" }
  t[277653] = { name = { es = "Arma de entrenamiento abandonada", en = "Abandoned Training Weapon" }, obj = { 673476 }, o = "questie" }
  t[277665] = { name = { es = "Órgano de truenagarto cargado", en = "Charged Thunder Lizard Organ" }, drop = { 3130, 3131, 266852 }, o = "questie" }
  t[277716] = { name = { es = "Patrón: bolsa de componentes de cuero ligero", en = "Pattern: Light Leather Reagent Bag" }, vendor = { 3168, 4225 }, o = "questie" }
  t[277917] = { name = { es = "Fardo de suministros del Espolón", en = "Stonetalon Supply Bundle" }, drop = { 4011, 4012, 4013, 4014, 4015, 216854 }, o = "questie" }
  t[277936] = { name = { es = "Piedrasol relumbrante", en = "Glittering Sunstone" }, drop = { 4022, 4023, 4024, 4025, 4026, 4027, 5930, 12579 }, o = "questie" }
  t[277952] = { name = { es = "Roca suave", en = "Smooth Boulder" }, obj = { 661446, 661448, 661449 }, o = "questie" }
  t[277953] = { name = { es = "Envío robado", en = "Stolen Shipment" }, obj = { 661518 }, o = "questie" }
  t[277957] = { name = { es = "Llave primitiva", en = "Primitive Key" }, drop = { 588, 595, 597, 660, 671, 699, 701 }, o = "questie" }
  t[277976] = { name = { es = "Registro de mecánico de Gozwin", en = "Gozwin's Mechanic's Log" }, obj = { 664122 }, o = "questie" }
  t[277986] = { name = { es = "Bidón de petróleo", en = "Drum of Crude Oil" }, drop = { 1097 }, obj = { 665153 }, o = "questie" }
  t[278097] = { name = { es = "Cabeza de Kuroma", en = "Kuroma's Head" }, drop = { 269275 }, o = "questie" }
  t[278098] = { name = { es = "Cabeza de Kamuro", en = "Kamuro's Head" }, drop = { 269276 }, o = "questie" }
  t[278186] = { name = { es = "Broche pulido reluciente", en = "Brilliantly Polished Bangle" }, drop = { 5471, 5472, 5473, 5474, 5475 }, o = "questie" }
  t[278191] = { name = { es = "Escombros del desierto", en = "Desert Debris" }, obj = { 666694 }, o = "questie" }
  t[278201] = { name = { es = "Vainas de hierbaoscura", en = "Mirkweed Pods" }, obj = { 667362, 667364 }, o = "questie" }
  t[278225] = { name = { es = "Seda de araña quirúrgica", en = "Surgical Spidersilk" }, drop = { 2563, 2565 }, o = "questie" }
  t[278242] = { name = { es = "Membrana de ala de murciumbrío", en = "Duskbat Wing Membrane" }, drop = { 1553, 1554 }, o = "questie" }
  t[278243] = { name = { es = "Pellejo de can oscuro", en = "Darkhound Hide" }, drop = { 1547, 1548 }, o = "questie" }
  t[278244] = { name = { es = "Piel de múrloc Anca Vil", en = "Vile Fin Murloc Skin" }, drop = { 1544, 1545 }, o = "questie" }
  t[278265] = { name = { es = "Fango de babosa nutritivo", en = "Nutritious Slime Sludge" }, vendor = { 4612 }, o = "questie" }
  t[278398] = { name = { es = "Herramientas de excavación", en = "Excavation Tools" }, obj = { 665282 }, o = "questie" }
  t[278402] = { name = { es = "Artefacto sin estudiar", en = "Unstudied Artifact" }, drop = { 2739, 2740, 2893, 2894 }, o = "questie" }
  t[278403] = { name = { es = "Casco de minería de la Liga de Expedicionarios", en = "Explorers' League Mining Helmet" }, obj = { 667674 }, o = "questie" }
  t[278404] = { name = { es = "Azadón prístino", en = "Pristine Mattock" }, obj = { 667676 }, o = "questie" }
  t[278462] = { name = { es = "Tónicos empaquetados", en = "Packaged Tonics" }, obj = { 667686 }, o = "questie" }
  t[278868] = { name = { es = "Técnicas de herrería de la familia Tremayne", en = "Tremayne Family Blacksmithing Techniques" }, obj = { 668295 }, o = "questie" }
  t[279082] = { name = { es = "Tótem Tuercepinos", en = "Gnarlpine Totem" }, obj = { 668482, 668493 }, o = "questie" }
  t[279171] = { name = { es = "Bolsa diplomática", en = "Diplomatic Satchel" }, obj = { 668515 }, o = "questie" }
  t[279186] = { name = { es = "Corazón latiente de Corazón tormentoso", en = "Stormheart's Still-beating Heart" }, drop = { 270094 }, o = "questie" }
  t[279225] = { name = { es = "Tótem Vilrama", en = "Vilebranch Totem" }, drop = { 4467 }, obj = { 669105 }, o = "questie" }
  t[279279] = { name = { es = "Ojo incomparable", en = "Peerless Eye" }, drop = { 2338, 2339 }, o = "questie" }
  t[279383] = { name = { es = "Suministros de Viento Libre robados", en = "Stolen Freewind Supplies" }, obj = { 670338 }, o = "questie" }
  t[279385] = { name = { es = "Escama prístina carmesí", en = "Pristine Crimson Scale" }, drop = { 1042, 1043, 1044, 1069 }, o = "questie" }
  t[279469] = { name = { es = "Llave pringosa", en = "Grimy Key" }, obj = { 670427 }, o = "questie" }
  t[279472] = { name = { es = "Pelambre de pestillejo prístina", en = "Pristine Pesterhide Pelt" }, drop = { 4249 }, o = "questie" }
  t[279505] = { name = { es = "Espada dentada de orco", en = "Jagged Orcish Sword" }, drop = { 11682 }, o = "questie" }
  t[279507] = { name = { es = "Daga curva de orco", en = "Curved Orcish Dagger" }, drop = { 11680 }, o = "questie" }
  t[279591] = { name = { es = "Cuchillo para cazar crocoliscos de Marek", en = "Marek's Croc-Hunting Knife" }, drop = { 270693 }, o = "questie" }
  t[279601] = { name = { es = "Pellejo de raptor intacto", en = "Intact Raptor Hide" }, drop = { 4356, 4357 }, o = "questie" }
  t[279821] = { name = { es = "Madera de Khaz Modan", en = "Khaz Modan Timber" }, obj = { 670771, 670773 }, o = "questie" }
  t[279822] = { name = { es = "Hierro de Khaz Modan", en = "Khaz Modan Iron" }, obj = { 670774 }, o = "questie" }
  t[279913] = { name = { es = "Cabeza de Ti'ik", en = "Ti'ik's Head" }, drop = { 270772 }, o = "questie" }
  t[279915] = { name = { es = "Nord'el", en = "Nord'el" }, obj = { 670962 }, o = "questie" }
  t[279991] = { name = { es = "Rama seca", en = "Dry Branch" }, obj = { 671154 }, o = "questie" }
  t[279993] = { name = { es = "Piedra angular titánica", en = "Titanic Keystone" }, drop = { 270892 }, o = "questie" }
  t[280087] = { name = { es = "Pelambre de sable de la noche suave", en = "Soft Nightsaber Pelt" }, drop = { 2042 }, pct = { [2042] = 12.8 }, seen = { 2042 }, o = "questie" }
  t[280103] = { name = { es = "Incisivo de Tajobuche", en = "Razormaw Incisor" }, drop = { 1018, 1019 }, o = "questie" }
  t[280132] = { name = { es = "Huevo de tajobuche perfecto", en = "Perfect Razormaw Egg" }, obj = { 671892, 671931 }, o = "questie" }
  t[280203] = { name = { es = "Espada de entrenamiento de Jameson", en = "Jameson's Training Sword" }, drop = { 4392 }, o = "questie" }
  t[280319] = { name = { es = "Glándula de acechador sin grietas", en = "Unruptured Stalker Gland" }, drop = { 1111, 4040, 211967 }, o = "questie" }
  t[280321] = { name = { es = "Esquema: ajustador caprichoso", en = "Schematic: Whimsical Waistwrap" }, vendor = { 248200, 256733 }, o = "questie" }
  t[280322] = { name = { es = "Esquema: faja de cacharros", en = "Schematic: Gizmo Girdle" }, vendor = { 248200, 256733 }, o = "questie" }
  t[280323] = { name = { es = "Esquema: cordón ruidoso", en = "Schematic: Clanking Cord" }, vendor = { 248200, 256733 }, o = "questie" }
  t[280325] = { name = { es = "Esquema: gafas moldeables", en = "Schematic: Floppy Goggles" }, vendor = { 248200, 256733 }, o = "questie" }
  t[280326] = { name = { es = "Esquema: gafas dobladas", en = "Schematic: Bent Goggles" }, vendor = { 248200, 256733 }, o = "questie" }
  t[280327] = { name = { es = "Esquema: gafas con un botón atascado", en = "Schematic: Stuckbutton Goggles" }, vendor = { 248200, 256733 }, o = "questie" }
  t[280328] = { name = { es = "Esquema: gafas abolladas", en = "Schematic: Dented Goggles" }, vendor = { 248200, 256733 }, o = "questie" }
  t[280330] = { name = { es = "Cabeza de Carnicería", en = "Carnage's Head" }, drop = { 271336 }, o = "questie" }
  t[280331] = { name = { es = "Carne de garrapútrea maligno", en = "Malignant Rotclaw Flesh" }, drop = { 271334 }, o = "questie" }
  t[280369] = { name = { es = "Armamento Faucedraco", en = "Dragonmaw Armaments" }, obj = { 672334, 672336, 672337 }, o = "questie" }
  t[280375] = { name = { es = "Tapitas de huargen", en = "Worgen Bits" }, drop = { 1924 }, o = "questie" }
  t[280395] = { name = { es = "Corazón de Ados", en = "Heart of Ados" }, drop = { 271338 }, o = "questie" }
  t[280396] = { name = { es = "Corazón de Modr", en = "Heart of Modr" }, drop = { 271460 }, o = "questie" }
  t[280397] = { name = { es = "Corazón de Golm", en = "Heart of Golm" }, drop = { 271462 }, o = "questie" }
  t[280398] = { name = { es = "Corazón de Neru", en = "Heart of Neru" }, drop = { 271458 }, o = "questie" }
  t[280413] = { name = { es = "Envío de Fuegosílex", en = "Flintfire's Shipment" }, obj = { 672508, 7983211 }, o = "questie" }
  t[280417] = { name = { es = "Cristal azul con daños", en = "Damaged Blue Crystal" }, obj = { 672518 }, o = "questie" }
  t[280426] = { name = { es = "Saco de peces", en = "Sack of Fish" }, drop = { 271587 }, o = "questie" }
  t[280502] = { name = { es = "Reliquia del colmillo", en = "Relic of the Fang" }, obj = { 672821 }, o = "questie" }
  t[280608] = { name = { es = "Reliquia de Eldarath", en = "Eldarath Relic" }, drop = { 6194, 6195, 6196 }, o = "questie" }
  t[280610] = { name = { es = "Cabeza de lord Sarthiss", en = "Lord Sarthiss' Head" }, drop = { 239939 }, o = "questie" }
  t[280679] = { name = { es = "Reliquia de la garra", en = "Relic of the Claw" }, obj = { 673093 }, o = "questie" }
  t[280680] = { name = { es = "Reliquia de la sombra silenciosa", en = "Relic of the Silent Shadow" }, obj = { 673094 }, o = "questie" }
  t[280686] = { name = { es = "Vara de dominio profundo", en = "Rod of Deep Dominion" }, drop = { 271903 }, o = "questie" }
  t[280806] = { name = { es = "Explosivos robados", en = "Stolen Explosives" }, obj = { 673206 }, o = "questie" }
  t[280831] = { name = { es = "Amuleto de Chillaodio", en = "Hatescreech's Amulet" }, drop = { 272034 }, o = "questie" }
  t[280832] = { name = { es = "Amuleto de la señora del viento Gaedress", en = "Windmistress Gaedress' Amulet" }, drop = { 272044 }, o = "questie" }
  t[280834] = { name = { es = "Amuleto de la bruja madre Arysa", en = "Witchmother Arysa's Amulet" }, drop = { 272046 }, o = "questie" }
  t[280839] = { name = { es = "Suministros de Roca Negra", en = "Blackrock Supplies" }, obj = { 673376, 673384, 673385 }, o = "questie" }
  t[280841] = { name = { es = "Arma robada", en = "Stolen Weapon" }, obj = { 673390, 673399 }, o = "questie" }
  t[280911] = { name = { es = "Collera con pinchos", en = "Spiked Collar" }, drop = { 712 }, pct = { [712] = 35.7 }, seen = { 712 }, o = "questie" }
  t[281014] = { obj = { 673431 }, o = "questie" }
  t[281023] = { name = { es = "Musgovil maduro", en = "Mature Fel Moss" }, drop = { 272116 }, o = "questie" }
  t[281035] = { name = { es = "Instrucciones de manejo de trituradora", en = "Shredder Operation Instructions" }, obj = { 673494 }, o = "questie" }
  t[281036] = { name = { es = "Manual de buenas prácticas de las operaciones en Los Baldíos", en = "Barrens Operations Best Practices" }, obj = { 673496 }, o = "questie" }
  t[281037] = { name = { es = "Un tal \"Gerenzo\" de Sierra Espolón", en = "One \"Gerenzo\", of Stonetalon" }, obj = { 673497 }, o = "questie" }
  t[281038] = { name = { es = "Pluma de Jai'vhanel", en = "Feather of Jai'vhanel" }, drop = { 270196 }, seen = { 270196 }, o = "questie" }
  t[281046] = { name = { es = "Escrito del Cerro del Cuervo", en = "Raven Hill Tome" }, obj = { 673515 }, o = "questie" }
  t[281048] = { name = { es = "Llave de cortador", en = "Clearcutter Key" }, drop = { 272173 }, o = "questie" }
  t[281052] = { name = { es = "Pellejo de Ombassa", en = "Ombassa's Hide" }, drop = { 263315 }, o = "questie" }
  t[281146] = { drop = { 202, 531, 787 }, o = "questie" }
  t[281246] = { vendor = { 4554 }, o = "questie" }
  t[281300] = { obj = { 673933 }, o = "questie" }
  t[284146] = { name = { es = "Bota de Essene", en = "Essene's Waterskin" }, obj = { 678585 }, o = "questie" }
  t[284150] = { name = { es = "Libro de hechizos de Essene", en = "Essene's Spellbook" }, obj = { 678590 }, o = "questie" }
  t[284705] = { name = { es = "Collar de Essene", en = "Essene's Necklace" }, obj = { 687845 }, o = "questie" }
  t[284845] = { name = { es = "Pellejo de raptor de la espesura", en = "Thicket Raptor Hide" }, drop = { 260325, 260800, 260801, 260802 }, o = "questie" }
  t[284870] = { name = { es = "Esquema: granada sin santificar", en = "Schematic: Unsanctified Grenade" }, drop = { 2287 }, o = "questie" }
  t[284871] = { name = { es = "Receta: transmutar legionita", en = "Recipe: Transmute Legionite" }, drop = { 249229, 252457 }, o = "questie" }
  t[285285] = { name = { es = "Esquema: bolsa de bombas de cobre", en = "Schematic: Satchel of Copper Bombs" }, vendor = { 248200, 256733 }, o = "questie" }
  t[285286] = { name = { es = "Esquema: bolsa de bombas de bronce", en = "Schematic: Satchel of Bronze Bombs" }, vendor = { 248200, 256733 }, o = "questie" }
  t[285287] = { name = { es = "Esquema: bolsa de bombas de hierro", en = "Schematic: Satchel of Iron Bombs" }, vendor = { 248200, 256733 }, o = "questie" }
  t[285288] = { name = { es = "Esquema: bolsa de bombas Hierro Negro", en = "Schematic: Satchel of Dark Iron Bombs" }, vendor = { 248200, 256733 }, o = "questie" }
  t[285289] = { name = { es = "Diseño: martillo de herrería resquebrajado", en = "Plans: Cracked Blacksmith Hammer" }, vendor = { 248197, 256730 }, o = "questie" }
  t[286008] = { name = { es = "Aleta espinosa de naga", en = "Naga Spinefin" }, drop = { 275662, 275663 }, o = "questie" }
  t[286009] = { name = { es = "Cinturón de Aggor", en = "Aggor's Belt" }, drop = { 275666 }, o = "questie" }
  t[286010] = { name = { es = "Tridente de hueso roto", en = "Broken Bone Trident" }, obj = { 693669 }, o = "questie" }
  t[286011] = { name = { es = "Restos de estandarte", en = "Banner Scrap" }, obj = { 693670 }, o = "questie" }
  t[286012] = { name = { es = "Daga de orco", en = "Orcish Dagger" }, obj = { 693674 }, o = "questie" }
  t[286017] = { name = { es = "Fronda húmeda de azotadora", en = "Dewy Lasher Frond" }, drop = { 275703, 275708, 276099 }, o = "questie" }
  t[286075] = { name = { es = "Cabeza de Herak", en = "Herak's Head" }, drop = { 275767 }, o = "questie" }
  t[286153] = { name = { es = "Receta: pez coraza de placas", en = "Recipe: Plated Armorfish" }, obj = { 694054 }, o = "questie" }
  t[286200] = { name = { es = "Informe de Dillinger", en = "Dillinger's Report" }, drop = { 1496 }, o = "questie" }
  t[286201] = { name = { es = "Informe de Kristof", en = "Kristof's Report" }, drop = { 251001 }, o = "questie" }
  t[286202] = { name = { es = "Informe de Gordo", en = "Gordo's Report" }, drop = { 10666 }, o = "questie" }
  t[286204] = { name = { es = "Tumbalíseas", en = "Tomb Weed" }, obj = { 694732 }, o = "questie" }
  t[286205] = { name = { es = "Pescado a medio comer", en = "Half-Eaten Fish" }, obj = { 694772 }, o = "questie" }
  t[286209] = { name = { es = "Chatarra brillante", en = "Shiny Junk" }, obj = { 694785 }, o = "questie" }
  t[286214] = { name = { es = "Pétalo de floraocaso", en = "Duskweed Petal" }, obj = { 694855 }, o = "questie" }
  t[286215] = { name = { es = "Vial de sangre animal", en = "Vial of Animal Blood" }, drop = { 822, 113 }, pct = { [822] = 22.2, [113] = 4.4 }, seen = { 822, 113 }, o = "questie" }
  t[286259] = { name = { es = "Hueso con resplandor tenue", en = "Faintly Glowing Bone" }, drop = { 260428, 260430, 260432 }, o = "questie" }
  t[286269] = { name = { es = "Fragmento de cristal resplandeciente", en = "Glowing Crystal Fragment" }, obj = { 694895 }, o = "questie" }
  t[286325] = { name = { es = "Núcleo de Avala", en = "Avala's Core" }, drop = { 276009 }, o = "questie" }
  t[286326] = { name = { es = "Corazón de Rasgallanto", en = "Riptear's Heart" }, drop = { 276020 }, o = "questie" }
  t[286339] = { name = { es = "Leña casi seca", en = "Mostly Dry Firewood" }, obj = { 694934 }, o = "questie" }
  t[286358] = { name = { es = "Rifle de Barbacarbón", en = "Coalbeard's Rifle" }, obj = { 695222 }, o = "questie" }
  t[286359] = { name = { es = "Rifle de Martisol", en = "Sunhammer's Rifle" }, obj = { 695223 }, o = "questie" }
  t[286360] = { name = { es = "Rifle de Yunquepiedra", en = "Stoneanvil's Rifle" }, obj = { 695277 }, o = "questie" }
  t[286415] = { name = { es = "Relicario de Tyr", en = "Reliquary of Tyr" }, drop = { 247209 }, o = "questie" }
  t[288206] = { obj = { 35591 }, o = "questie" }
end bloque() end
