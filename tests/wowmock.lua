local mock = { frames = {} }
mock.prints = {}
function print(message) mock.prints[#mock.prints + 1] = tostring(message) end
function CreateFrame()
    local frame = { events = {} }
    function frame:SetScript(name, fn) self.script = fn end
    function frame:RegisterEvent(name) self.events[name] = true end
    function frame:UnregisterEvent(name) self.events[name] = nil end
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
C_QuestLog = {}
C_Timer = { queue = {} }
function C_Timer.After(seconds, fn) C_Timer.queue[#C_Timer.queue + 1] = { seconds = seconds, fn = fn } end
SLASH_OTHER1 = "/ar"
function UnitClass() return "Mage", "MAGE" end
function UnitLevel() return 10 end
function UnitFactionGroup() return "Alliance" end
function InCombatLockdown() return false end
function UnitXP() return 0 end
function UnitXPMax() return 100 end
function GetXPExhaustion() return 0 end
function IsResting() return false end
function UnitRace() return "Human", "Human" end
function GetMoney() return 0 end
function GetTime() return 123 end
function GetRealZoneText() return "Unknown" end
C_Map = { GetBestMapForUnit = function() return nil end }
C_UnitAuras = { GetAuraDataByIndex = function() return nil end }
function issecretvalue() return false end
function mock.loadAddon(name)
    local AR = {}
    local files = {}
    for line in io.lines("AllRounder.toc") do if line:match("%.lua$") then files[#files + 1] = line end end
    for _, path in ipairs(files) do assert(loadfile(path))(name, AR) end
    return AR
end
function mock.event(event, ...) for _, frame in ipairs(mock.frames) do if frame.events[event] then frame.script(frame, event, ...) end end end
function mock.flushTimers()
    while #C_Timer.queue > 0 do
        local timer = table.remove(C_Timer.queue, 1)
        timer.fn()
    end
end
return mock
