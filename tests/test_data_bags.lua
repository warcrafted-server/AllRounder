local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounder")
mock.event("ADDON_LOADED", "AllRounder")
local Data = AR.Data
local bolsa = Data.bagVendors[262801]
assert(bolsa and bolsa.slots == 18)
assert(Data.quests[93269].bag == 18)
assert(Data.quests[84146].bag == 16)
