local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounder")
mock.event("ADDON_LOADED", "AllRounder")
local Data = AR.Data
assert(Data:Info().quests > 1000 and Data:Info().books == 40)
Data.quests = { [10] = { name = { es = "Misión", en = "Quest" } }, [11] = { name = { es = "Solo español" } } }
assert(Data:Info().quests == 2)
assert(Data:Name(Data.quests[10]) == "Quest")
assert(Data:Name(Data.quests[11]) == "Solo español")
AR.Settings:Set("general.language", "esES")
assert(Data:Name(Data.quests[10]) == "Misión")
assert(Data:Name({}) == nil and Data:Name("texto") == "texto")
assert(AR.Diag:Run().data.quests == 2)
