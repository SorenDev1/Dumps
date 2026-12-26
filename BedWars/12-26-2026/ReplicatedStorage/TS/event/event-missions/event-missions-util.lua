-- https://lua.expert

local v1 = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-missions", "base-event-missions")
local Base_Event_DailyMissions, Base_Event_WeeklyMissions = v1.Base_Event_DailyMissions, v1.Base_Event_WeeklyMissions
local t1 = {}

function t1.convertMissionsToDataStore(p1, p2, p3, p4) -- line: 10
    local v2 = p4

    if p4 == nil then
        v2 = "0"
    end

    if #p2 == 0 then
        return {}
    end

    local function v3(p5) -- line: 19
        -- upvalues: v2 (ref), p1 (copy), p3 (copy)
        local v4 = "EVENT_" .. p1 .. "_" .. string.upper(p3) .. "_" .. v2 .. "_MISSION_" .. p5.metaId
        local t2 = {}

        for v5, v6 in p5 do
            t2[v5] = v6
        end

        t2.id = v4
        t2.generator = p1

        return t2
    end

    local v8 = table.create(#p2)

    for v9, v10 in p2 do
        v8[v9] = v3(v10, v9 - 1, p2)
    end

    return v8
end

function t1.generateMissions(p6, p7) -- line: 42
    local v12 = table.create(#p6)

    for v13, v14 in p6 do
        local t3 = {
            metaId = tostring(v13 - 1 + 1),
            currencyReward = p7
        }

        for v16, v17 in v14 do
            t3[v16] = v17
        end

        v12[v13] = t3
    end

    return v12
end

function t1.generateBaseDailyMissions(p8, p9, p10) -- line: 65
    -- upvalues: Base_Event_DailyMissions (copy)
    local v19 = table.create(#Base_Event_DailyMissions)

    for v20, v21 in Base_Event_DailyMissions do
        local v22 = v20 - 1
        local t4 = {}

        for v23, v24 in v21 do
            t4[v23] = v24
        end

        t4.metaId = tostring(v22 + 1)
        t4.currencyReward = p8
        t4.rewardAmount = if p10 == nil then v21.rewardAmount else p10
        v19[v20] = t4
    end

    if p9 then
        local function v26(p11, p12) -- line: 91
            -- upvalues: p8 (copy), p10 (copy), v19 (copy)
            local t5 = {}

            for v27, v28 in p11 do
                t5[v27] = v28
            end

            t5.metaId = tostring(p12 + 1 + #v19)
            t5.currencyReward = p8

            local v30 = p10

            t5.rewardAmount = if p10 == nil then p11.rewardAmount else v30
            table.insert(v19, t5)
        end

        for v31, v32 in p9 do
            v26(v32, v31 - 1, p9)
        end
    end

    return v19
end

function t1.generateBaseWeeklyMissions(p13) -- line: 115
    -- upvalues: Base_Event_WeeklyMissions (copy)
    local v34 = table.create(#Base_Event_WeeklyMissions)

    for v35, v36 in Base_Event_WeeklyMissions do
        local t6 = {
            metaId = tostring(v35 - 1 + 1),
            currencyReward = p13
        }

        for v38, v39 in v36 do
            t6[v38] = v39
        end

        v34[v35] = t6
    end

    return v34
end

return {
    EventMissionsUtil = t1
}
