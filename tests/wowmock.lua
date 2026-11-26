local mock = { frames = {} }
mock.prints = {}
function print(message) mock.prints[#mock.prints + 1] = tostring(message) end
function CreateFrame()
    local frame = { events = {} }
    function frame:SetScript(name, fn) self.script = fn end
    function frame:RegisterEvent(name) self.events[name] = true end
    mock.frames[#mock.frames + 1] = frame
    return frame
end
DEFAULT_CHAT_FRAME = { messages = {} }
function DEFAULT_CHAT_FRAME:AddMessage(message) self.messages[#self.messages + 1] = message end
SlashCmdList = {}
function time() return 123 end
function GetLocale() return "enUS" end
function GetBuildInfo() return "1.0", "build-1", "today", 16001 end
function GetAddOnMetadata(_, key) if key == "Version" then return "0.1.0" end end
function IsAddOnLoaded() return false end
C_AddOns = { IsAddOnLoaded = function() return false end }
SLASH_OTHER1 = "/ar"
function UnitClass() return "Mage", "MAGE" end
function UnitLevel() return 10 end
function UnitFactionGroup() return "Alliance" end
function mock.loadAddon(name)
    local AR = {}
    local files = { "Locales/Locale.lua", "Locales/enUS.lua", "Locales/esES.lua", "Core/Compat.lua", "Core/Log.lua", "Core/Diag.lua", "Core/Init.lua" }
    for _, path in ipairs(files) do assert(loadfile(path))(name, AR) end
    return AR
end
function mock.event(event, ...) for _, frame in ipairs(mock.frames) do if frame.events[event] then frame.script(frame, event, ...) end end end
return mock
