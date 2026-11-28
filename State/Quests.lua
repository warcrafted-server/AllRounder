local ADDON, AR = ...

local function apiCall(name, ...)
    local fn = C_QuestLog and C_QuestLog[name]
    if type(fn) ~= "function" then return false end
    return AR.Compat:call(fn, ...)
end

local function collect(state)
    local inLog, items, objectives = {}, {}, {}
    local okCount, count = apiCall("GetNumQuestLogEntries")
    if okCount and type(count) == "number" then
        for index = 1, count do
            local okInfo, info = apiCall("GetInfo", index)
            if okInfo and type(info) == "table" and type(info.questID) == "number" and info.questID > 0 and info.isHeader ~= true then
                local questID = info.questID
                local title = info.title
                if type(title) ~= "string" or title == "" then
                    local okTitle, fallback = apiCall("GetTitleForQuestID", questID)
                    if okTitle then title = fallback end
                end
                inLog[questID] = {
                    title = title,
                    level = info.level,
                    isComplete = info.isComplete == true,
                }
                local okObjectives, list = apiCall("GetQuestObjectives", questID)
                if okObjectives and type(list) == "table" then
                    local byType = {}
                    for _, objective in ipairs(list) do
                        local kind = type(objective) == "table" and objective.type or nil
                        if kind then
                            -- Posición entre los objetivos del mismo tipo: así se cruza con AR.Data.objectives.
                            byType[kind] = (byType[kind] or 0) + 1
                            local need = tonumber(objective.numRequired)
                            local have = tonumber(objective.numFulfilled) or 0
                            if objective.finished ~= true and not (need and have >= need) then
                                objectives[#objectives + 1] = {
                                    questID = questID, questTitle = title, type = kind, index = byType[kind],
                                    text = objective.text, have = have, need = need,
                                    itemName = kind == "item" and AR.Parse.ObjectiveItemName(objective.text) or nil,
                                }
                            end
                        end
                        if type(objective) == "table" and objective.type == "item" then
                            local name = AR.Parse.ObjectiveItemName(objective.text)
                            local need = tonumber(objective.numRequired)
                            local have = tonumber(objective.numFulfilled) or 0
                            if name and need and need > have then
                                items[#items + 1] = {
                                    name = name,
                                    have = have,
                                    need = need,
                                    missing = need - have,
                                    questID = questID,
                                    questTitle = title,
                                }
                            end
                        end
                    end
                end
            end
        end
    end
    state.quests.inLog = inLog
    state.quests.items = items
    state.quests.objectives = objectives
end

AR.StateManager:Register("quests", collect, {
    "QUEST_LOG_UPDATE", "QUEST_ACCEPTED", "QUEST_REMOVED", "QUEST_TURNED_IN",
})
