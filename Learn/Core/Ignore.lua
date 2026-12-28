local ADDON, AR = ...
local NS = AR.Learn

-- Hechizos (o rangos) que el jugador no quiere aprender. Por ID de hechizo, para toda la
-- cuenta: cada ID es de una sola clase. «Entrenar todo» y «solo lo que me falta» los saltan.
local Ignore = { listeners = {} }
NS.Ignore = Ignore

local function store(create)
    if type(NS.db) ~= "table" then
        if not create then return nil end
        NS.db = {}
    end
    if type(NS.db.ignored) ~= "table" then
        if not create then return nil end
        NS.db.ignored = {}
    end
    return NS.db.ignored
end

function Ignore:Is(spellID)
    local ignored = store(false)
    return ignored ~= nil and type(spellID) == "number" and ignored[spellID] == true
end

function Ignore:Set(spellID, value)
    if type(spellID) ~= "number" then return end
    local ignored = store(true)
    ignored[spellID] = value and true or nil
    for _, fn in ipairs(self.listeners) do fn(spellID, value and true or false) end
end

function Ignore:Toggle(spellID)
    self:Set(spellID, not self:Is(spellID))
end

function Ignore:Count()
    local count = 0
    for _ in pairs(store(false) or {}) do count = count + 1 end
    return count
end

function Ignore:OnChange(fn)
    self.listeners[#self.listeners + 1] = fn
end
