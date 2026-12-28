-- Origen de monturas y mascotas que no salen en los datos del juego. Se edita a mano, por hechizo.
-- Montura antigua: misiones 7660-7678, que las cambian, y warcraft.wiki.gg (retiradas en la 1.4.0).
-- Packs: icy-veins.com/wow-forever/wow-forever-pre-orders. Tienda: warcraft.wiki.gg/wiki/Azurky.
-- Gustjumper y pergaminos: warcrafttavern.com. Ravasaurio: pcgames.de. Contenedores: wowdata.
local _, AR = ...
local NS = AR.Learn
NS.Data = NS.Data or {}

local old = { note = "OLD" }
NS.Data.collectNotes = {
  [16055] = old, [16056] = old, [16080] = old, [16081] = old, [16082] = old, [16083] = old, [16084] = old,
  [15779] = old, [17450] = old, [17459] = old, [17460] = old, [17461] = old, [18991] = old, [18992] = old,
  [1309208] = { note = "PACK" },
  [1309405] = { note = "EPICPACK" },
  [1318286] = { note = "SHOP" },
  [1281641] = { note = "SING", uiMap = 2521, x = 51.5, y = 72.1 },
  [64659] = { note = "RAVASAUR", uiMap = 1449, x = 71, y = 73 },
  [1296202] = { note = "SCROLLS", box = 277651 },
  [25162] = { box = 20768 },
  [26541] = { box = 21310 },
}
