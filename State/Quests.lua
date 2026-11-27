local ADDON, AR = ...

local function apiCall(name, ...)
    local fn = C_QuestLog and C_QuestLog[name]
    if type(fn) ~= "function" then return false end
    return AR.Compat:call(fn, ...)
end

local function collect(state)
    local inLog, items = {}, {}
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
                local okObjectives, objectives = apiCall("GetQuestObjectives", questID)
                if okObjectives and type(objectives) == "table" then
                    for _, objective in ipairs(objectives) do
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
end

AR.StateManager:Register("quests", collect, {
    "QUEST_LOG_UPDATE", "QUEST_ACCEPTED", "QUEST_REMOVED", "QUEST_TURNED_IN",
})
