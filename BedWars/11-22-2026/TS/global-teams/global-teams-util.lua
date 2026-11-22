-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local EventUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-utils").EventUtil
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local GlobalTeamEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "global-teams", "global-teams-event-meta").GlobalTeamEvents
local GlobalTeamEventKey = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "global-teams", "global-teams-types").GlobalTeamEventKey
local t1 = {}

function t1.getGlobalTeamMissionsForTeam(p1, p2) -- line: 12
    -- upvalues: GlobalTeamEvents (copy)
    local v2 = GlobalTeamEvents[p1]
    local v3 = v2.sharedTeamRewards or {}
    local v4

    for v5, v6 in v2.globalTeams do
        local _ = v5 - 1

        if v6.key == p2 == true then
            v4 = v6
            break
        end

        v4 = nil
    end

    if v4 ~= nil then
        v4 = v4.rewards
    end

    if v4 == nil then
        v4 = {}
    end

    local t2 = {}
    local v7 = #t2
    local v8 = #v3

    table.move(v3, 1, v8, v7 + 1, t2)

    local v9 = v7 + v8

    table.move(v4, 1, #v4, v9 + 1, t2)

    local function v10(p3, p4) -- line: 48
        return p3.globalTeamScoreRequired < p4.globalTeamScoreRequired
    end

    table.sort(t2, v10)

    return t2
end

local function getGlobalTeamEventKeyFromEventType(p5) -- line: 56
    -- upvalues: v1 (copy), GlobalTeamEvents (copy), GlobalTeamEventKey (copy)
    local v11

    for v12, v13 in (v1.values(GlobalTeamEventKey)) do
        local _ = v12 - 1

        if GlobalTeamEvents[v13].bedwarsEventType == p5 == true then
            v11 = v13
            break
        end

        v11 = nil
    end

    return v11 or nil
end

t1.getGlobalTeamEventKeyFromEventType = getGlobalTeamEventKeyFromEventType

function t1.getGlobalTeamEventMetaFromEventType(p6) -- line: 77
    -- upvalues: GlobalTeamEvents (copy), getGlobalTeamEventKeyFromEventType (copy)
    local v14 = getGlobalTeamEventKeyFromEventType(p6)

    return if v14 then GlobalTeamEvents[v14] else nil
end

function t1.getGlobalTeamEventMeta(p7) -- line: 85
    -- upvalues: GlobalTeamEvents (copy)
    return GlobalTeamEvents[p7]
end

local function getActiveEventsWithGlobalTeamEvent() -- line: 89
    -- upvalues: EventUtil (copy), getGlobalTeamEventKeyFromEventType (copy)
    local v15 = EventUtil.getActiveEvents()

    local function v16(p8) -- line: 91
        -- upvalues: EventUtil (copy), getGlobalTeamEventKeyFromEventType (copy)
        if getGlobalTeamEventKeyFromEventType(p8) then
            return EventUtil.isEventRunning(p8) ~= false
        end

        return false
    end

    local t3 = {}
    local n1 = 0

    for v17, v18 in v15 do
        local _ = v17 - 1

        if not not (getGlobalTeamEventKeyFromEventType(v18) and EventUtil.isEventRunning(v18) ~= false) == true then
            n1 += 1
            t3[n1] = v18
        end
    end

    return t3
end

t1.getActiveEventsWithGlobalTeamEvent = getActiveEventsWithGlobalTeamEvent

local function getActiveEventsWithAnyTimedGoals() -- line: 114
    -- upvalues: GlobalTeamEvents (copy), getGlobalTeamEventKeyFromEventType (copy), getActiveEventsWithGlobalTeamEvent (copy)
    local v19 = getActiveEventsWithGlobalTeamEvent()

    local function v20(p9) -- line: 116
        -- upvalues: GlobalTeamEvents (copy), getGlobalTeamEventKeyFromEventType (copy)
        local v21 = getGlobalTeamEventKeyFromEventType(p9)
        local v22 = if v21 then GlobalTeamEvents[v21] else nil

        if not v22 or v22.timedGoals == nil then
            return false
        end

        local n2 = 0

        for _ in v22.timedGoals do
            n2 += 1
        end

        return not (n2 < 1)
    end

    local t4 = {}
    local n3 = 0

    for v23, v24 in v19 do
        local _ = v23 - 1
        local v25 = getGlobalTeamEventKeyFromEventType(v24)
        local v26 = if v25 then GlobalTeamEvents[v25] else nil
        local v27

        if not v26 or v26.timedGoals == nil then
            v27 = false
        else
            local n4 = 0

            for _ in v26.timedGoals do
                n4 += 1
            end

            v27 = not (n4 < 1)
        end

        if v27 == true then
            n3 += 1
            t4[n3] = v24
        end
    end

    return t4
end

t1.getActiveEventsWithAnyTimedGoals = getActiveEventsWithAnyTimedGoals

local isTimedGoalActive

function t1.getActiveEventsWithActiveTimedGoals() -- line: 149
    -- upvalues: v1 (copy), GlobalTeamEvents (copy), getGlobalTeamEventKeyFromEventType (copy), getActiveEventsWithAnyTimedGoals (copy), isTimedGoalActive (ref)
    local v28 = getActiveEventsWithAnyTimedGoals()

    local function v29(p10) -- line: 151
        -- upvalues: v1 (copy), GlobalTeamEvents (copy), getGlobalTeamEventKeyFromEventType (copy), isTimedGoalActive (ref)
        local v30 = getGlobalTeamEventKeyFromEventType(p10)
        local v31 = if v30 then GlobalTeamEvents[v30] else nil

        if v31 and v31.timedGoals then
            local n5 = 0

            for _ in v31.timedGoals do
                n5 += 1
            end

            if not (n5 < 1) then
                for _, v32 in (v1.values(v31.timedGoals)) do
                    for _, v33 in v32 do
                        if isTimedGoalActive(v33) then
                            return true
                        end
                    end
                end
            end
        end

        return false
    end

    local t5 = {}
    local n6 = 0

    for v34, v35 in v28 do
        if v29(v35, v34 - 1, v28) == true then
            n6 += 1
            t5[n6] = v35
        end
    end

    return t5
end

function isTimedGoalActive(p11) -- line: 192
    -- upvalues: RunService (copy), PlaceUtil (copy)
    if PlaceUtil.isStaging() or RunService:IsStudio() then
        return true
    end

    if os.time() >= p11.startTime then
        return os.time() <= p11.endTime
    end

    return false
end

t1.isTimedGoalActive = isTimedGoalActive

function t1.getTimedGoalsForTeam(p12, p13) -- line: 199
    -- upvalues: GlobalTeamEvents (copy), getGlobalTeamEventKeyFromEventType (copy)
    local v36 = getGlobalTeamEventKeyFromEventType(p12)
    local v37 = if v36 then GlobalTeamEvents[v36] else nil

    if not v37 then
        return nil
    end

    local timedGoals = v37.timedGoals

    if timedGoals ~= nil then
        timedGoals = timedGoals[p13]
    end

    return timedGoals or nil
end

return {
    GlobalTeamsUtil = t1
}
