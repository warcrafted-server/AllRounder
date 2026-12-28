local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounderDev")
assert(AR.Log and AR.Diag and AR.Compat)
assert(AR.L.MISSING_KEY == "[MISSING_KEY]")
AR.Log:Info("test", "before load")
mock.event("ADDON_LOADED", "AllRounderDev")
assert(AllRounderDB and #AllRounderDB.log == 2)
local function localeHelp(locale)
    GetLocale = function() return locale end
    local localized = mock.loadAddon("AllRounderDev")
    mock.event("ADDON_LOADED", "AllRounderDev")
    return localized.L.HELP
end
local esES = localeHelp("esES")
assert(esES ~= AR.L._enUS.HELP)
assert(localeHelp("esMX") == esES)
GetLocale = function() return "enUS" end
for i = 1, 2100 do AR.Log:Info("test", i) end
assert(#AllRounderDB.log == 2000)
AR.Settings:Set("general.debug", false)
AR.Log:Debug("test", "hidden")
assert(#AllRounderDB.log == 2000)
AR.Settings:Set("general.debug", true)
AR.Log:Debug("test", "shown")
assert(#AllRounderDB.log == 2000 and AllRounderDB.log[#AllRounderDB.log].msg == "shown")
local wrapped = AR.Log:Wrap("test", function() error("wrapped boom") end); wrapped()
assert(AllRounderDB.log[#AllRounderDB.log].lvl == "error")
assert(#mock.prints[#mock.prints] <= 224)
assert(not mock.prints[#mock.prints]:find("stack traceback", 1, true))
local longError = string.rep("x", 240) .. "\nsecond line"
AR.Log:Error("test", longError)
assert(AllRounderDB.log[#AllRounderDB.log].msg == longError)
assert(#mock.prints[#mock.prints] == 224 and not mock.prints[#mock.prints]:find("second line", 1, true))
mock.event("ADDON_ACTION_BLOCKED", "AllRounderDev", "ProtectedAction")
assert(AllRounderDB.log[#AllRounderDB.log].lvl == "error")
local saved = AllRounderDB; AllRounderDB = nil
AR.Diag:Run()
AllRounderDB = saved
local diag = AR.Diag:Run()
assert(diag.addon == "AllRounderDev" and #diag.conflicts == 1)
C_AddOns.IsAddOnLoaded = function(name) return name == "Trailwise" end
diag = AR.Diag:Run()
assert(diag.addons.Trailwise and not diag.addons.Uniframe)
C_AddOns = nil
assert(not AR.Diag:Run().addons.Trailwise)
SlashCmdList.ALLROUNDER("log off")
assert(not AR.Settings:Get("general.debug"))
SlashCmdList.ALLROUNDER("log on")
assert(AR.Settings:Get("general.debug"))
SlashCmdList.ALLROUNDER("diag"); assert(AllRounderDB.diag)
SlashCmdList.ALLROUNDER("bogus")
