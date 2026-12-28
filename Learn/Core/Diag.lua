local ADDON, AR = ...
local NS = AR.Learn
NS.Diag = { extras = {} }

local function metadata(key)
    if C_AddOns and C_AddOns.GetAddOnMetadata then return C_AddOns.GetAddOnMetadata(ADDON, key) end
    if type(GetAddOnMetadata) == "function" then return GetAddOnMetadata(ADDON, key) end
    return "unknown"
end

-- Un módulo añade datos propios al diagnóstico con NS.Diag:Extend("nombre", function() return { ... } end).
function NS.Diag:Extend(name, fn)
    self.extras[name] = fn
end

-- Otros addons que interesa saber si están cargados al diagnosticar un fallo.
NS.Diag.watch = {}

function NS.Diag:Run()
    local version = metadata("Version") or "unknown"
    local clientVersion, build, interface = "unknown", "unknown", "unknown"
    if type(GetBuildInfo) == "function" then
        local _
        clientVersion, build, _, interface = GetBuildInfo()
    end
    local locale = type(GetLocale) == "function" and GetLocale() or "unknown"
    local class, classFile = "unknown", "unknown"
    if type(UnitClass) == "function" then class, classFile = UnitClass("player") end
    local level = type(UnitLevel) == "function" and UnitLevel("player") or nil
    local caps = {}
    for _, name in ipairs(NS.Compat.capabilities) do caps[name] = NS.Compat:has(name) end
    local addons = {}
    for _, name in ipairs(self.watch) do
        local loaded = false
        if C_AddOns and type(C_AddOns.IsAddOnLoaded) == "function" then loaded = C_AddOns.IsAddOnLoaded(name)
        elseif type(IsAddOnLoaded) == "function" then loaded = IsAddOnLoaded(name) end
        addons[name] = not not loaded
    end
    local conflicts = {}
    for name, value in pairs(_G) do
        if type(name) == "string" and name:match("^SLASH_") and name ~= "SLASH_ALLLEARN1" and name ~= "SLASH_ALLLEARN2" then
            for _, slash in ipairs(NS.Slashes or {}) do
                if value == slash then conflicts[#conflicts + 1] = name end
            end
        end
    end
    table.sort(conflicts)
    local errors = {}
    for _, entry in ipairs(NS.db and NS.db.log or {}) do
        if entry.lvl == "error" then errors[#errors + 1] = entry end
    end
    while #errors > 20 do table.remove(errors, 1) end
    local saved = {
        t = type(time) == "function" and time() or 0, version = version, addon = ADDON,
        client = { version = clientVersion or "unknown", build = build or "unknown", interface = interface or "unknown" },
        locale = locale, character = { class = class or classFile or "unknown", level = level },
        capabilities = caps, addons = addons, conflicts = conflicts, errors = errors, modules = NS.Modules:Status(),
        extra = {},
    }
    for name, fn in pairs(self.extras) do
        local ok, value = pcall(fn)
        if ok then saved.extra[name] = value end
    end
    if NS.db then NS.db.diag = saved end
    return saved
end

-- Texturas y atlas de la ventana de profesiones del juego, para igualar su aspecto.
-- Se guardan en NS.db.uidump y salen al archivo de datos con /reload.
function NS.Diag:UIDump(maxDepth)
    maxDepth = tonumber(maxDepth) or 5
    local out = {}
    local function walk(frame, depth, path)
        local regions = { frame:GetRegions() }
        local children = { frame:GetChildren() }
        out[#out + 1] = string.format("%s|%s|regiones=%d|hijos=%d", path, frame:GetObjectType(), #regions, #children)
        for _, region in ipairs(regions) do
            local ok, atlas = pcall(function() return region.GetAtlas and region:GetAtlas() end)
            local ok2, texture = pcall(function() return region.GetTexture and region:GetTexture() end)
            local layer = region.GetDrawLayer and region:GetDrawLayer() or "?"
            local size = ""
            if region.GetSize then
                local okSize, w, h = pcall(region.GetSize, region)
                if okSize then size = string.format("%dx%d", math.floor((w or 0) + 0.5), math.floor((h or 0) + 0.5)) end
            end
            -- Letra, tamaño y color de los textos: para copiar la tipografía de la ventana original.
            local font = ""
            if region:GetObjectType() == "FontString" then
                local okFont, file, height, flags = pcall(region.GetFont, region)
                local r, g, b = region:GetTextColor()
                local objectName = region.GetFontObject and region:GetFontObject() and region:GetFontObject():GetName() or ""
                font = string.format("font=%s;%s;%s;%s;color=%.2f,%.2f,%.2f;text=%s", tostring(objectName),
                    tostring(okFont and file or ""), tostring(okFont and height or ""), tostring(okFont and flags or ""),
                    r or 0, g or 0, b or 0, tostring(region:GetText() or ""):sub(1, 30))
            end
            out[#out + 1] = table.concat({ path, "R", region:GetObjectType(), tostring(ok and atlas or ""),
                tostring(ok2 and texture or ""), tostring(layer), size, font }, "|")
        end
        if depth < maxDepth then
            for _, child in ipairs(children) do
                -- GetDebugName da la clave del padre (CraftingPage, RecipeList…) aunque el marco no tenga nombre.
                local name = child:GetName()
                if not name and child.GetDebugName then
                    local okName, debugName = pcall(child.GetDebugName, child)
                    name = okName and type(debugName) == "string" and debugName:match("([^%.]+)$") or nil
                end
                walk(child, depth + 1, path .. "/" .. (name or child:GetObjectType()))
            end
        end
    end
    local host = _G.ProfessionsFrame or _G.TradeSkillFrame
    if host then walk(host, 0, host:GetName() or "H") end
    if type(C_Texture) == "table" and type(C_Texture.GetAtlasInfo) == "function" then
        for _, name in ipairs({ "UI-Frame-Metal-CornerTopLeft", "UI-Frame-Metal-CornerTopRight", "_UI-Frame-Metal-EdgeTop", "!UI-Frame-Metal-EdgeLeft" }) do
            local ok, info = pcall(C_Texture.GetAtlasInfo, name)
            if ok and type(info) == "table" then
                out[#out + 1] = string.format("SKIN|atlas|%s|%sx%s", name, tostring(info.width), tostring(info.height))
            end
        end
    end
    -- Fondo de la ficha de cada pestaña de la ventana principal.
    local modules = NS.UI and NS.UI.Main and NS.UI.Main.modules or {}
    for key, module in pairs(modules) do
        local d = type(module) == "table" and module.list and module.list.detail
        if d then
            local bg = d.bg
            local function get(obj, method)
                if not obj or type(obj[method]) ~= "function" then return "?" end
                local ok, a, b, c, e = pcall(obj[method], obj)
                if not ok then return "error" end
                return table.concat({ tostring(a), tostring(b), tostring(c), tostring(e) }, ",")
            end
            out[#out + 1] = string.format("SKIN|ficha|%s|card=%s|file=%s|lista=%s|tex=%s|atlas=%s|visible=%s|alpha=%s|capa=%s|tam=%sx%s|coords=%s|nivel=%s",
                key, tostring(d.card), tostring(d.cardFile), tostring(module.list.card), get(bg, "GetTexture"), get(bg, "GetAtlas"),
                get(bg, "IsVisible"), get(bg, "GetAlpha"), get(bg, "GetDrawLayer"), get(bg, "GetWidth"), get(bg, "GetHeight"),
                get(bg, "GetTexCoord"), get(d, "GetFrameLevel"))
            if d.art then
                out[#out + 1] = string.format("SKIN|ilustracion|%s|atlas=%s|visible=%s|tam=%sx%s|proporcion=%s|pagina=%s|coords=%s",
                    key, get(d.art, "GetTexture"), get(d.art, "IsVisible"), get(d.art, "GetWidth"), get(d.art, "GetHeight"),
                    tostring(d.cardRatio), get(d.page, "IsVisible"), get(d.art, "GetTexCoord"))
            end
        end
    end
    NS.db = NS.db or {}
    NS.db.uidump = out
    return #out, host and (host:GetName() or "sin nombre") or "ninguno"
end
