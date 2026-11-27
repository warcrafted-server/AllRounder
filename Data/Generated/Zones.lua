-- Generado por tools/generar_datos.py desde wowdata 0.62.1. No editar a mano.
-- Datos de juego de World of Warcraft (c) Blizzard Entertainment.
local ADDON, AR = ...
AR.Data = AR.Data or {}
AR.Data.zones = {}
local t = AR.Data.zones
do local function bloque()
  t[213] = { min = 14, max = 16, faction = "Horde", dungeon = true, name = { es = "Sima Ígnea", en = "Ragefire Chasm" }, o = "deducido" }
  t[219] = { min = 44, max = 47, dungeon = true, name = { es = "Zul'Farrak", en = "Zul'Farrak" }, o = "deducido" }
  t[220] = { min = 46, max = 53, dungeon = true, name = { es = "El Templo de Atal'Hakkar", en = "The Temple of Atal'Hakkar" }, o = "deducido" }
  t[221] = { min = 23, max = 27, dungeon = true, name = { es = "Cavernas de Brazanegra", en = "Blackfathom Deeps" }, o = "deducido" }
  t[225] = { min = 23, max = 28, faction = "Alliance", dungeon = true, name = { es = "Las Mazmorras", en = "The Stockade" }, o = "deducido" }
  t[226] = { min = 25, max = 33, faction = "Alliance", dungeon = true, name = { es = "Gnomeregan", en = "Gnomeregan" }, o = "deducido" }
  t[230] = { min = 36, max = 45, dungeon = true, name = { es = "Uldaman", en = "Uldaman" }, o = "deducido" }
  t[233] = { min = 60, max = 60, dungeon = true, name = { es = "Zul'Gurub", en = "Zul'Gurub" }, o = "deducido" }
  t[235] = { min = 58, max = 60, dungeon = true, o = "deducido" }
  t[238] = { min = 58, max = 60, dungeon = true, o = "deducido" }
  t[240] = { min = 55, max = 59, dungeon = true, o = "deducido" }
  t[242] = { min = 52, max = 56, dungeon = true, name = { es = "Profundidades de Roca Negra", en = "Blackrock Depths" }, o = "deducido" }
  t[243] = { min = 50, max = 57, o = "deducido" }
  t[253] = { min = 55, max = 60, dungeon = true, name = { es = "Cumbre de Roca Negra", en = "Blackrock Spire" }, o = "deducido" }
  t[279] = { min = 19, max = 21, faction = "Horde", dungeon = true, name = { es = "Cuevas de los Lamentos", en = "Wailing Caverns" }, o = "deducido" }
  t[280] = { min = 43, max = 50, dungeon = true, name = { es = "Maraudon", en = "Maraudon" }, o = "deducido" }
  t[291] = { min = 18, max = 20, faction = "Alliance", dungeon = true, name = { es = "Las Minas de la Muerte", en = "The Deadmines" }, o = "deducido" }
  t[300] = { min = 35, max = 40, faction = "Horde", dungeon = true, name = { es = "Zahúrda Rajacieno", en = "Razorfen Downs" }, o = "deducido" }
  t[301] = { min = 25, max = 32, faction = "Horde", dungeon = true, name = { es = "Horado Rajacieno", en = "Razorfen Kraul" }, o = "deducido" }
  t[302] = { min = 31, max = 40, faction = "Horde", dungeon = true, name = { es = "Monasterio Escarlata", en = "Scarlet Monastery" }, o = "deducido" }
  t[306] = { min = 58, max = 60, dungeon = true, name = { es = "Scholomance", en = "Scholomance" }, o = "deducido" }
  t[310] = { min = 19, max = 25, faction = "Horde", dungeon = true, name = { es = "Castillo de Colmillo Oscuro", en = "Shadowfang Keep" }, o = "deducido" }
  t[317] = { min = 56, max = 60, dungeon = true, name = { es = "Stratholme", en = "Stratholme" }, o = "deducido" }
  t[1411] = { min = 4, max = 30, faction = "Horde", name = { es = "Durotar", en = "Durotar" }, o = "deducido" }
  t[1412] = { min = 4, max = 29, faction = "Horde", name = { es = "Mulgore", en = "Mulgore" }, o = "deducido" }
  t[1413] = { min = 12, max = 34, faction = "Horde", name = { es = "Los Baldíos", en = "The Barrens" }, o = "deducido" }
  t[1416] = { min = 5, max = 40, name = { es = "Montañas de Alterac", en = "Alterac Mountains" }, o = "deducido" }
  t[1417] = { min = 31, max = 40, name = { es = "Tierras Altas de Arathi", en = "Arathi Highlands" }, o = "deducido" }
  t[1418] = { min = 36, max = 44, name = { es = "Tierras Inhóspitas", en = "Badlands" }, o = "deducido" }
  t[1419] = { min = 48, max = 60, name = { es = "Las Tierras Devastadas", en = "Blasted Lands" }, o = "deducido" }
  t[1420] = { min = 4, max = 30, faction = "Horde", name = { es = "Claros de Tirisfal", en = "Tirisfal Glades" }, o = "deducido" }
  t[1421] = { min = 12, max = 25, faction = "Horde", name = { es = "Bosque de Argénteos", en = "Silverpine Forest" }, o = "deducido" }
  t[1422] = { min = 51, max = 59, name = { es = "Tierras de la Peste del Oeste", en = "Western Plaguelands" }, o = "deducido" }
  t[1423] = { min = 54, max = 60, name = { es = "Tierras de la Peste del Este", en = "Eastern Plaguelands" }, o = "deducido" }
  t[1424] = { min = 21, max = 32, name = { es = "Laderas de Trabalomas", en = "Hillsbrad Foothills" }, o = "deducido" }
  t[1425] = { min = 43, max = 51, name = { es = "Tierras del Interior", en = "The Hinterlands" }, o = "deducido" }
  t[1426] = { min = 1, max = 8, faction = "Alliance", name = { es = "Dun Morogh", en = "Dun Morogh" }, o = "deducido" }
  t[1427] = { min = 46, max = 60, name = { es = "La Garganta de Fuego", en = "Searing Gorge" }, o = "deducido" }
  t[1428] = { min = 52, max = 60, name = { es = "Las Estepas Ardientes", en = "Burning Steppes" }, o = "deducido" }
  t[1429] = { min = 3, max = 15, faction = "Alliance", name = { es = "Bosque de Elwynn", en = "Elwynn Forest" }, o = "deducido" }
  t[1430] = { min = 41, max = 60, name = { es = "Paso de la Muerte", en = "Deadwind Pass" }, o = "deducido" }
  t[1431] = { min = 21, max = 30, name = { es = "Bosque del Ocaso", en = "Duskwood" }, o = "deducido" }
  t[1432] = { min = 11, max = 20, faction = "Alliance", name = { es = "Loch Modan", en = "Loch Modan" }, o = "deducido" }
  t[1433] = { min = 16, max = 26, name = { es = "Montañas Crestagrana", en = "Redridge Mountains" }, o = "deducido" }
  t[1434] = { min = 31, max = 45, name = { es = "Vega de Tuercespina", en = "Stranglethorn Vale" }, o = "deducido" }
  t[1435] = { min = 36, max = 60, name = { es = "Pantano de las Penas", en = "Swamp of Sorrows" }, o = "deducido" }
  t[1436] = { min = 11, max = 60, faction = "Alliance", name = { es = "Páramos de Poniente", en = "Westfall" }, o = "deducido" }
  t[1437] = { min = 22, max = 32, name = { es = "Los Humedales", en = "Wetlands" }, o = "deducido" }
  t[1438] = { min = 4, max = 11, faction = "Alliance", name = { es = "Teldrassil", en = "Teldrassil" }, o = "deducido" }
  t[1439] = { min = 12, max = 21, faction = "Alliance", name = { es = "Costa Oscura", en = "Darkshore" }, o = "deducido" }
  t[1440] = { min = 20, max = 41, name = { es = "Vallefresno", en = "Ashenvale" }, o = "deducido" }
  t[1441] = { min = 25, max = 40, name = { es = "Las Mil Agujas", en = "Thousand Needles" }, o = "deducido" }
  t[1442] = { min = 15, max = 27, name = { es = "Sierra Espolón", en = "Stonetalon Mountains" }, o = "deducido" }
  t[1443] = { min = 31, max = 41, name = { es = "Desolace", en = "Desolace" }, o = "deducido" }
  t[1444] = { min = 41, max = 60, name = { es = "Feralas", en = "Feralas" }, o = "deducido" }
  t[1445] = { min = 36, max = 44, name = { es = "Marjal Revolcafango", en = "Dustwallow Marsh" }, o = "deducido" }
  t[1446] = { min = 41, max = 50, name = { es = "Tanaris", en = "Tanaris" }, o = "deducido" }
  t[1447] = { min = 47, max = 55, name = { es = "Azshara", en = "Azshara" }, o = "deducido" }
  t[1448] = { min = 48, max = 56, name = { es = "Frondavil", en = "Felwood" }, o = "deducido" }
  t[1449] = { min = 50, max = 55, name = { es = "Cráter de Un'Goro", en = "Un'Goro Crater" }, o = "deducido" }
  t[1450] = { min = 23, max = 60, name = { es = "Claro de la Luna", en = "Moonglade" }, o = "deducido" }
  t[1451] = { min = 56, max = 60, name = { es = "Silithus", en = "Silithus" }, o = "deducido" }
  t[1452] = { min = 54, max = 60, name = { es = "Cuna del Invierno", en = "Winterspring" }, o = "deducido" }
  t[1453] = { min = 1, max = 60, faction = "Alliance", name = { es = "Ciudad de Ventormenta", en = "Stormwind City" }, o = "deducido" }
  t[1454] = { min = 1, max = 55, faction = "Horde", name = { es = "Orgrimmar", en = "Orgrimmar" }, o = "deducido" }
  t[1455] = { min = 23, max = 53, faction = "Alliance", name = { es = "Forjaz", en = "Ironforge" }, o = "deducido" }
  t[1456] = { min = 8, max = 47, faction = "Horde", name = { es = "Cima del Trueno", en = "Thunder Bluff" }, o = "deducido" }
  t[1457] = { min = 20, max = 40, faction = "Alliance", name = { es = "Darnassus", en = "Darnassus" }, o = "deducido" }
  t[1458] = { min = 7, max = 52, faction = "Horde", name = { es = "Entrañas", en = "Undercity" }, o = "deducido" }
  t[1459] = { min = 53, max = 58, dungeon = true, name = { es = "Valle de Alterac", en = "Alterac Valley" }, o = "deducido" }
  t[2482] = { min = 56, max = 60, name = { es = "Monte Hyjal", en = "Mount Hyjal" }, o = "deducido" }
  t[2521] = { min = 4, max = 11, name = { es = "Isla de Zephras", en = "Zephras Isle" }, o = "deducido" }
  t[2548] = { min = 37, max = 45, name = { es = "Clarofluvial", en = "Riverglades" }, o = "deducido" }
  t[2652] = { min = 41, max = 45, name = { es = "Shen'dralas", en = "Shen'dralas" }, o = "deducido" }
end bloque() end
