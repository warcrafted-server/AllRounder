local ADDON, AR = ...

-- Temporizador del saco de dormir: cuenta atrás de la siguiente carga de «Bien descansado».
-- La sesión empieza al desenrollar el saco y termina al levantarse, entrar en combate o completar las 3 cargas.
local Nap = { session = nil }
AR.Nap = Nap

local SPELL = 429961
local AURA = 429959
local MAX_STACKS = 3
local STACK_SECONDS = 63 -- en el juego la carga llega entre 59,9 y 62 s
local NAP_SECONDS = 1200
local COMPLETE_SECONDS = 10
local GIVE_UP_SECONDS = STACK_SECONDS + 5
local REST_GRACE = 20

local frame

local function now()
    local get = rawget(_G, "GetTime")
    if type(get) == "function" then
        local ok, value = pcall(get)
        if ok and type(value) == "number" then return value end
    end
    return tonumber(AR.State and AR.State.now) or 0
end

local function secret(value)
    local fn = rawget(_G, "issecretvalue")
    if type(fn) ~= "function" then return false end
    local ok, result = pcall(fn, value)
    return ok and result == true
end

local function stacks()
    local count = 0
    for _, aura in ipairs(AR.State.auras or {}) do
        if aura.spellId == AURA then
            local applications = tonumber(aura.applications)
            if not applications or applications < 1 then applications = 1 end
            if applications > count then count = applications end
        end
    end
    return math.min(count, MAX_STACKS)
end

local function format(seconds)
    seconds = math.max(0, math.floor(seconds))
    return string.format("%d:%02d", math.floor(seconds / 60), seconds % 60)
end

-- Estado en 'at', sin tocar la sesión: { remaining, stacks, done, elapsed }.
function Nap:Status(at)
    local session = self.session
    if not session then return nil end
    at = at or now()
    local complete = session.complete
    local since = complete or session.last
    return {
        remaining = math.max(0, since + (complete and COMPLETE_SECONDS or STACK_SECONDS) - at),
        stacks = stacks(),
        done = complete ~= nil,
        elapsed = at - session.start,
    }
end

local function finished(session, at)
    if AR.State.inCombat then return true end
    if session.complete then return at - session.complete >= COMPLETE_SECONDS end
    if at - session.last >= GIVE_UP_SECONDS then return true end
    return at - session.start >= NAP_SECONDS
end

local function defaultPosition(target) target:SetPoint("CENTER", UIParent, "CENTER", 0, 140) end

function Nap:Build()
    if frame or AR.Screen.InCombat() then return frame end
    frame = AR.UI.Widgets.TryCreateFrame("Frame", nil, UIParent, "BackdropTemplate") or CreateFrame("Frame", nil, UIParent)
    frame:SetSize(240, 22)
    frame:SetFrameStrata("MEDIUM")
    AR.UI.Widgets.SetBackdrop(frame, { 0, 0, 0, 0.55 }, AR.UI.Theme.colors.border)
    frame.text = AR.UI.Widgets.CreateText(frame, "small", AR.UI.Theme.colors.text)
    frame.text:SetPoint("CENTER", frame, "CENTER", 0, 0)
    -- La sesión puede acabar sin que haya un evento: se revisa una vez por segundo.
    local elapsed = 0
    frame:SetScript("OnUpdate", function(_, delta)
        elapsed = elapsed + (delta or 0)
        if elapsed >= 1 then
            elapsed = 0
            Nap:Update(now())
        end
    end)
    AR.Screen:Register("nap", frame, defaultPosition)
    frame:Hide()
    self.frame = frame
    return frame
end

function Nap:Render(at)
    at = at or now()
    local status = self:Status(at)
    if not status then
        if frame then frame:Hide() end
        return
    end
    if not frame and not self:Build() then return end
    if status.done then
        frame.text:SetText(AR.L.NAP_COMPLETE)
    else
        frame.text:SetText(string.format(AR.L.NAP_STATUS, format(status.remaining), status.stacks, MAX_STACKS))
    end
    frame:Show()
end

function Nap:Stop()
    self.session = nil
    if frame then frame:Hide() end
end

-- Avanza la sesión: apunta las cargas nuevas y la termina cuando toca.
function Nap:Update(at)
    at = at or now()
    local session = self.session
    if not session then return end
    local count = stacks()
    if count > session.stacks then
        session.stacks = count
        session.last = at
        if count >= MAX_STACKS then session.complete = at end
    elseif count < session.stacks then
        session.stacks = count
    end
    if finished(session, at) then
        self:Stop()
        return
    end
    self:Render(at)
end

function Nap:Start(at)
    if AR.Settings:Get("screen.nap") == false then return false end
    at = at or now()
    local count = stacks()
    -- Con las 3 cargas ya puestas no queda nada que esperar: solo se avisa de que está completa.
    self.session = { start = at, last = at, stacks = count, complete = count >= MAX_STACKS and at or nil }
    self:Update(at)
    return true
end

AR.Events:On("UNIT_SPELLCAST_SUCCEEDED", function(_, unit, _, spellID)
    if unit ~= "player" or secret(spellID) then return end
    if spellID ~= SPELL then return end
    Nap:Start(now())
end)

AR.Events:On("PLAYER_UPDATE_RESTING", function()
    local session = Nap.session
    if not session then return end
    local at = now()
    if at - session.start < REST_GRACE then return end
    local resting = rawget(_G, "IsResting")
    if type(resting) ~= "function" then return end
    local ok, value = pcall(resting)
    if not ok or value ~= true then Nap:Stop() end
end)

AR.Events:On("PLAYER_REGEN_DISABLED", function()
    if Nap.session then Nap:Stop() end
end)

AR.StateManager:OnChange(function()
    if Nap.session then Nap:Update(now()) end
end)

AR.Settings:Define({ key = "screen.nap", type = "toggle", default = true, section = "screen", label = "SCREEN_NAP", order = 3 })

AR.Modules:Register("nap", {
    setting = "screen.nap",
    OnEnable = function()
        if Nap.session then Nap:Update(now()) end
    end,
    OnDisable = function() Nap:Stop() end,
})
