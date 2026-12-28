local ADDON, AR = ...

-- Pestaña Biblioteca: los 40 libros, cuáles faltan, dónde están y a qué nivel, con su marca en el mapa
-- de uno en uno. Usa las piezas nativas de UI/Native.lua.
local N = AR.UI.Native
local LibraryTab = { native = true, collapsed = { done = true }, rows = {}, headers = {} }
local BOOK_ICON = "Interface\\Icons\\INV_Misc_Book_07"
local LIST_WIDTH = 330
local GROUPS = { "safe", "danger", "bags", "done" }

local function L(key, ...)
    local value = AR.L[key] or key
    if select("#", ...) > 0 then return string.format(value, ...) end
    return value
end

local function inCombat()
    if AR.State and AR.State.inCombat then return true end
    if type(InCombatLockdown) == "function" then
        local ok, value = pcall(InCombatLockdown)
        return ok and value == true
    end
    return false
end

local function zoneName(mapID)
    local zone = mapID and AR.Data.zones and AR.Data.zones[mapID]
    return zone and AR.Data:Name(zone) or nil
end

local function playerLevel()
    return tonumber(AR.State.char and AR.State.char.level) or 0
end

local function bookName(itemID)
    local book = AR.Data.books and AR.Data.books[itemID]
    return book and AR.Data:Name(book) or tostring(itemID)
end

local function destination(itemID)
    local book = AR.Data.books and AR.Data.books[itemID]
    local pos = book and book.pos
    if not pos or not pos.m then return nil end
    return { mapID = pos.m, x = pos.x, y = pos.y, title = bookName(itemID) }
end

-- Libros por grupo: los que faltan en el orden del motor (primero los de tu nivel y cercanos) y los
-- conseguidos por nombre.
local function collectGroups()
    local library = AR.State.library or {}
    local owned, bags = library.owned or {}, library.bags or {}
    local missing = AR.Engine.Providers.LibraryMissing(AR.Data, AR.State, owned)
    local groups = { safe = {}, danger = {}, bags = {}, done = {} }
    for _, entry in ipairs(missing) do
        table.insert(entry.safe and groups.safe or groups.danger, entry.itemID)
    end
    for itemID in pairs(AR.Data.books or {}) do
        if bags[itemID] and not (library.turnedIn or {})[itemID] then
            table.insert(groups.bags, itemID)
        elseif owned[itemID] then
            table.insert(groups.done, itemID)
        end
    end
    local byName = function(a, b) return bookName(a) < bookName(b) end
    table.sort(groups.bags, byName)
    table.sort(groups.done, byName)
    return groups
end

local function statusOf(itemID)
    local library = AR.State.library or {}
    if library.bags and library.bags[itemID] and not (library.turnedIn or {})[itemID] then return "bags" end
    if library.owned and library.owned[itemID] then return "done" end
    return "missing"
end

-- Recompensa siguiente: el primer hito de la biblioteca que aún no se ha completado.
local function nextReward()
    local turned = tonumber(AR.State.library and AR.State.library.turnedInCount) or 0
    local completed = AR.State.quests and AR.State.quests.isCompleted
    for _, entry in ipairs(AR.Engine.Providers.LibraryQuests(AR.Data)) do
        local quest = tonumber(entry.quest)
        if quest and not (completed and completed(quest)) then
            return entry, math.max(0, (tonumber(entry.books) or 0) - turned)
        end
    end
    return nil
end

local function librarian()
    local quests = AR.Engine.Providers.LibraryQuests(AR.Data)
    local first = quests[1] and AR.Data.quests and AR.Data.quests[tonumber(quests[1].quest)]
    if not first then return nil end
    local location = AR.Engine.Providers.NpcLocation(AR.Data, first.giver, AR.State)
    if not location then return nil end
    local npc = AR.Data.npcs and AR.Data.npcs[location.npc]
    location.title = npc and AR.Data:Name(npc) or nil
    return location
end

-- Siguiente libro para la flecha: el primero que falta para tu nivel; si no hay, el primero que falta.
local function nextBook()
    local groups = collectGroups()
    return groups.safe[1] or groups.danger[1]
end

function LibraryTab:Guide(itemID)
    local target = destination(itemID)
    if not target then
        self.guide = nil
        self.notice = L("LIB_NO_COORDS")
        return
    end
    self.guide = itemID
    AR.Waypoint:Mark(target, { openMap = true })
    self.notice = L("LIB_GUIDE_ON", target.title)
end

function LibraryTab:GuideNext()
    local itemID = nextBook()
    if itemID then self:Guide(itemID) else self.guide, self.notice = nil, L("LIB_ALL_FOUND") end
    self:Refresh()
end

-- Al coger el libro que señala la flecha, pasa sola al siguiente, aunque la ventana esté cerrada.
AR.StateManager:OnChange(function(state)
    local guide = LibraryTab.guide
    if not guide or inCombat() then return end
    local owned = state.library and state.library.owned or {}
    if owned[guide] then
        local itemID = nextBook()
        if itemID then LibraryTab:Guide(itemID) else LibraryTab.guide, LibraryTab.notice = nil, L("LIB_ALL_FOUND") end
        if LibraryTab.root and LibraryTab.root:IsShown() then LibraryTab:Refresh() end
    end
end)

local function buildSummary(self, parent)
    local summary = N.Panel(parent, "list")
    summary:SetPoint("TOPLEFT", parent, "TOPLEFT", 0, 0)
    summary:SetPoint("TOPRIGHT", parent, "TOPRIGHT", 0, 0)
    summary:SetHeight(76)
    local icon = summary:CreateTexture(nil, "ARTWORK")
    icon:SetSize(40, 40)
    icon:SetPoint("TOPLEFT", summary, "TOPLEFT", 14, -14)
    icon:SetTexture(BOOK_ICON)
    summary.title = N.Text(summary, "GameFontNormalLarge")
    summary.title:SetPoint("TOPLEFT", icon, "TOPRIGHT", 10, 0)
    summary.bar = N.ProgressBar(summary, 250, 14)
    summary.bar:SetPoint("TOPLEFT", summary.title, "BOTTOMLEFT", 2, -8)
    summary.counts = N.Text(summary, "GameFontHighlightSmall")
    summary.counts:SetPoint("LEFT", summary.bar, "RIGHT", 14, 0)

    summary.next = N.Button(summary, L("LIB_BTN_NEXT"), 160, function() self:GuideNext() end)
    summary.next:SetPoint("TOPRIGHT", summary, "TOPRIGHT", -12, -12)

    summary.rewardLabel = N.Text(summary, "GameFontNormalSmall")
    summary.rewardLabel:SetPoint("TOPRIGHT", summary.next, "TOPLEFT", -96, -2)
    summary.rewardLabel:SetJustifyH("RIGHT")
    summary.rewards = {}
    for index = 1, 2 do
        local slot = N.ItemSlot(summary, 34)
        slot:SetPoint("TOPRIGHT", summary.next, "TOPLEFT", -14 - (index - 1) * 40, 0)
        summary.rewards[index] = slot
    end
    summary.rewardLabel:ClearAllPoints()
    summary.rewardLabel:SetPoint("RIGHT", summary.rewards[2], "LEFT", -10, 0)
    return summary
end

local function buildList(self, parent, top)
    local list = N.Panel(parent, "list")
    list:SetPoint("TOPLEFT", top, "BOTTOMLEFT", 0, -6)
    list:SetPoint("BOTTOMLEFT", parent, "BOTTOMLEFT", 0, 0)
    list:SetWidth(LIST_WIDTH)
    local scroll = AR.UI.Widgets.CreateScroll(list)
    scroll:ClearAllPoints()
    scroll:SetPoint("TOPLEFT", list, "TOPLEFT", 8, -8)
    scroll:SetPoint("BOTTOMRIGHT", list, "BOTTOMRIGHT", -28, 8)
    list.scroll = scroll
    return list
end

local function sectionText(parent, anchor)
    local label = N.Text(parent, "GameFontNormal")
    label:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", 0, -14)
    label:SetPoint("RIGHT", parent, "RIGHT", -16, 0)
    local body = N.Text(parent, "GameFontHighlight")
    body:SetPoint("TOPLEFT", label, "BOTTOMLEFT", 0, -4)
    body:SetPoint("RIGHT", parent, "RIGHT", -16, 0)
    if body.SetSpacing then body:SetSpacing(2) end
    return label, body
end

local function buildDetail(self, parent, top, list)
    local detail = N.Panel(parent, "detail")
    detail:SetCard("library")
    detail:SetPoint("TOPLEFT", list, "TOPRIGHT", 6, 0)
    detail:SetPoint("BOTTOMRIGHT", parent, "BOTTOMRIGHT", 0, 0)
    detail.icon = detail:CreateTexture(nil, "ARTWORK")
    detail.icon:SetSize(36, 36)
    detail.icon:SetPoint("TOPLEFT", detail, "TOPLEFT", 16, -16)
    detail.icon:SetTexture(BOOK_ICON)
    detail.title = N.Text(detail, "GameFontNormalLarge")
    detail.title:SetPoint("TOPLEFT", detail.icon, "TOPRIGHT", 10, -1)
    detail.title:SetPoint("RIGHT", detail, "RIGHT", -16, 0)
    detail.status = N.Text(detail, "GameFontHighlight")
    detail.status:SetPoint("TOPLEFT", detail.title, "BOTTOMLEFT", 0, -4)
    detail.status:SetPoint("RIGHT", detail, "RIGHT", -16, 0)
    detail.whereLabel, detail.where = sectionText(detail, detail.icon)
    detail.levelLabel, detail.level = sectionText(detail, detail.where)
    detail.turninLabel, detail.turnin = sectionText(detail, detail.level)

    detail.mark = N.Button(detail, L("LIB_BTN_MARK"), 150, function()
        if self.selected then self:Guide(self.selected); self:Refresh() end
    end)
    detail.mark:SetPoint("BOTTOMRIGHT", detail, "BOTTOMRIGHT", -12, 12)
    detail.librarian = N.Button(detail, L("LIB_BTN_LIBRARIAN"), 150, function()
        local location = librarian()
        if location then
            self.guide = nil
            AR.Waypoint:Mark(location, { openMap = true })
            self.notice = L("LIB_GUIDE_ON", location.title or L("LIB_SEC_TURNIN"))
            self:Refresh()
        end
    end)
    detail.librarian:SetPoint("RIGHT", detail.mark, "LEFT", -8, 0)
    detail.notice = N.Text(detail, "GameFontHighlightSmall")
    detail.notice:SetPoint("BOTTOMLEFT", detail, "BOTTOMLEFT", 16, 18)
    detail.notice:SetPoint("RIGHT", detail.librarian, "LEFT", -10, 0)
    detail.empty = N.Text(detail, "GameFontDisable")
    detail.empty:SetPoint("CENTER", detail, "CENTER", 0, 0)
    return detail
end

function LibraryTab:Build(panel)
    self.root = panel
    self.summary = buildSummary(self, panel)
    self.list = buildList(self, panel, self.summary)
    self.detail = buildDetail(self, panel, self.summary, self.list)
end

local function acquire(pool, create)
    pool.used = (pool.used or 0) + 1
    local item = pool[pool.used]
    if not item then
        item = create()
        pool[pool.used] = item
    end
    item:Show()
    return item
end

local function releaseAll(pool)
    for index = 1, #pool do pool[index]:Hide() end
    pool.used = 0
end

function LibraryTab:RenderList(groups)
    local content = self.list.scroll.content
    local width = self.list.scroll:SyncWidth(LIST_WIDTH - 36)
    releaseAll(self.headers)
    releaseAll(self.rows)
    local y, level = 0, playerLevel()
    for _, key in ipairs(GROUPS) do
        local items = groups[key]
        if #items > 0 then
            local header = acquire(self.headers, function()
                return N.Header(content, function(h)
                    self.collapsed[h.group] = not self.collapsed[h.group]
                    self:Refresh()
                end)
            end)
            header.group = key
            header:SetPoint("TOPLEFT", content, "TOPLEFT", 0, -y)
            header:SetWidth(width)
            header:SetData(L("LIB_GROUP_" .. string.upper(key)), #items, self.collapsed[key])
            y = y + N.ROW_HEIGHT + 2
            if not self.collapsed[key] then
                for _, itemID in ipairs(items) do
                    local row = acquire(self.rows, function()
                        return N.Row(content, function(r) self.selected = r.itemID; self:Refresh() end)
                    end)
                    local book = AR.Data.books[itemID] or {}
                    local zl = book.zoneLvl or {}
                    row.itemID = itemID
                    row:SetPoint("TOPLEFT", content, "TOPLEFT", 0, -y)
                    row:SetWidth(width)
                    row.icon:SetTexture(BOOK_ICON)
                    row.label:SetText(bookName(itemID))
                    row.meta:SetText(zl.min and L("LIB_LEVEL_RANGE", zl.min, zl.max or zl.min) or "")
                    if key == "done" then
                        row.icon:SetDesaturated(true)
                        row.label:SetTextColor(0.5, 0.5, 0.5)
                        row.meta:SetTextColor(0.5, 0.5, 0.5)
                    else
                        row.icon:SetDesaturated(false)
                        local r, g, b = N.DifficultyColor(zl.min or level)
                        if key == "bags" then r, g, b = 0.1, 1, 0.1 end
                        row.label:SetTextColor(r, g, b)
                        row.meta:SetTextColor(r, g, b)
                    end
                    row:SetSelected(itemID == self.selected)
                    y = y + N.ROW_HEIGHT
                end
                y = y + 4
            end
        end
    end
    self.list.scroll:SetContentHeight(y)
end

function LibraryTab:RenderSummary(groups)
    local library = AR.State.library or {}
    local total = tonumber(library.total) or 0
    local turned = #groups.done
    local s = self.summary
    s.bar:SetMinMaxValues(0, math.max(1, total))
    s.bar:SetValue(turned)
    s.bar.text:SetText(L("LIB_BAR", turned, total))
    s.counts:SetText(L("LIB_COUNTS", #groups.bags, #groups.safe + #groups.danger))
    local reward, left = nextReward()
    if reward then
        s.rewardLabel:SetText(left > 0 and L("LIB_NEXT_REWARD", tonumber(reward.books) or 0, left)
            or L("LIB_REWARD_READY", tonumber(reward.books) or 0))
        for index, slot in ipairs(s.rewards) do
            local itemID = reward.rewards and reward.rewards[index]
            if itemID then slot:SetItem(itemID); slot:Show() else slot:Hide() end
        end
    else
        s.rewardLabel:SetText(L("LIB_ALL_REWARDS"))
        for _, slot in ipairs(s.rewards) do slot:Hide() end
    end
end

-- Los rótulos se ponen al pintar y no al crear la vista: así cambian con el idioma elegido en las opciones.
function LibraryTab:RenderLabels()
    local s, d = self.summary, self.detail
    s.title:SetText(L("LIB_SUMMARY_TITLE"))
    s.next:SetText(L("LIB_BTN_NEXT"))
    d.whereLabel:SetText(L("LIB_SEC_WHERE"))
    d.levelLabel:SetText(L("LIB_SEC_LEVEL"))
    d.turninLabel:SetText(L("LIB_SEC_TURNIN"))
    d.mark:SetText(L("LIB_BTN_MARK"))
    d.librarian:SetText(L("LIB_BTN_LIBRARIAN"))
    d.empty:SetText(L("LIB_EMPTY_DETAIL"))
end

function LibraryTab:RenderDetail()
    local d = self.detail
    d.notice:SetText(self.notice or "")
    local itemID = self.selected
    local book = itemID and AR.Data.books and AR.Data.books[itemID]
    local shown = book ~= nil
    for _, key in ipairs({ "icon", "title", "status", "whereLabel", "where", "levelLabel", "level", "turninLabel", "turnin", "mark" }) do
        if shown then d[key]:Show() else d[key]:Hide() end
    end
    if shown then d.empty:Hide() else d.empty:Show(); return end

    d.title:SetText(bookName(itemID))
    local status = statusOf(itemID)
    if status == "done" then
        d.status:SetText(L("LIB_STATUS_DONE")); d.status:SetTextColor(0.5, 0.5, 0.5)
        d.icon:SetDesaturated(true)
    elseif status == "bags" then
        d.status:SetText(L("LIB_STATUS_BAGS")); d.status:SetTextColor(0.1, 1, 0.1)
        d.icon:SetDesaturated(false)
    else
        d.status:SetText(L("LIB_STATUS_MISSING")); d.status:SetTextColor(1, 0.3, 0.3)
        d.icon:SetDesaturated(false)
    end

    local pos = book.pos
    if pos and pos.m then
        local text = L("LIB_WHERE", zoneName(pos.m) or "?", (pos.x or 0) * 100, (pos.y or 0) * 100)
        if AR.State.loc and AR.State.loc.mapID == pos.m then text = text .. "\n" .. L("LIB_HERE") end
        d.where:SetText(text)
        d.mark:Enable()
    else
        d.where:SetText(L("LIB_NO_COORDS"))
        d.mark:Disable()
    end

    local zl = book.zoneLvl
    if zl and zl.min then
        local r, g, b = N.DifficultyColor(zl.min)
        local text = string.format("|cff%02x%02x%02x%s|r", r * 255, g * 255, b * 255, L("LIB_LEVEL", zl.min, zl.max or zl.min))
        if zl.min > playerLevel() + 2 then text = text .. "\n" .. L("LIB_DANGER", playerLevel()) end
        d.level:SetText(text)
    else
        d.level:SetText(L("LIB_LEVEL_UNKNOWN"))
    end

    local location = librarian()
    if location then
        d.turnin:SetText(L("LIB_TURNIN", location.title or "?", zoneName(location.mapID) or "?"))
        d.librarian:Enable()
    else
        d.turnin:SetText(L("LIB_TURNIN_UNKNOWN"))
        d.librarian:Disable()
    end
end

function LibraryTab:Refresh()
    if not self.root or inCombat() then return end
    local groups = collectGroups()
    if not self.selected then self.selected = groups.safe[1] or groups.danger[1] or groups.bags[1] or groups.done[1] end
    self:RenderLabels()
    self:RenderSummary(groups)
    self:RenderList(groups)
    self:RenderDetail()
end

AR.UI.LibraryTab = LibraryTab
AR.UI.Main:RegisterView("collect", "library", LibraryTab)
