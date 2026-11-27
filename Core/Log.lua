local ADDON, AR = ...
AR.Log = { pending = {}, reported = {} }
local function now() return type(time) == "function" and time() or 0 end
local function join(...)
    local out = {}
    for i = 1, select("#", ...) do out[i] = tostring(select(i, ...)) end
    return table.concat(out, " ")
end
local function store(self, lvl, mod, msg)
    if lvl == "debug" and not (AR.Settings and AR.Settings:Get("general.debug")) then return end
    local entry = { t = now(), lvl = lvl, mod = tostring(mod or "Core"), msg = msg }
    local target = AllRounderDB and AllRounderDB.log or self.pending
    target[#target + 1] = entry
    if #target > 2000 then table.remove(target, 1) end
    if lvl == "error" and not self.reported[msg] then
        self.reported[msg] = true
        if type(print) == "function" then
            local firstLine = msg:match("^[^\n]*") or msg
            if #firstLine > 200 then firstLine = firstLine:sub(1, 200) end
            print("|cffff4040AllRounder: " .. firstLine .. "|r")
        end
    end
end
for _, level in ipairs({ "Debug", "Info", "Warn", "Error" }) do
    local lvl = string.lower(level)
    AR.Log[level] = function(self, mod, ...) store(self, lvl, mod, join(...)) end
end
function AR.Log:Flush()
    if not AllRounderDB then return end
    AllRounderDB.log = AllRounderDB.log or {}
    for _, entry in ipairs(self.pending) do
        AllRounderDB.log[#AllRounderDB.log + 1] = entry
        if #AllRounderDB.log > 2000 then table.remove(AllRounderDB.log, 1) end
    end
    self.pending = {}
end
function AR.Log:Wrap(mod, fn)
    return function(...)
        local result = { pcall(fn, ...) }
        if not result[1] then
            local detail = tostring(result[2])
            if type(debugstack) == "function" then detail = detail .. "\n" .. tostring(debugstack()) end
            AR.Log:Error(mod, detail)
            return nil
        end
        table.remove(result, 1)
        return unpack(result)
    end
end
