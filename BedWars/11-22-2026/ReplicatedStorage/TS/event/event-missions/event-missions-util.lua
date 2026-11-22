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

    local v7 = table.create(#p2)

    for v8, v9 in p2 do
        v7[v8] = v3(v9, v8 - 1, p2)
    end

    return v7
end

function t1.generateMissions(p6, p7) -- line: 42
    local v10 = table.create(#p6)

    for v11, v12 in p6 do
        local t3 = {
            metaId = tostring(v11 - 1 + 1),
            currencyReward = p7
        }

        for v14, v15 in v12 do
            t3[v14] = v15
        end

        v10[v11] = t3
    end

    return v10
end

function t1.generateBaseDailyMissions(p8, p9, p10) -- line: 65
    -- upvalues: Base_Event_DailyMissions (copy)
    local v16 = table.create(#Base_Event_DailyMissions)

    for v17, v18 in Base_Event_DailyMissions do
        local v19 = v17 - 1
        local t4 = {}

        for v20, v21 in v18 do
            t4[v20] = v21
        end

        t4.metaId = tostring(v19 + 1)
        t4.currencyReward = p8
        t4.rewardAmount = if p10 == nil then v18.rewardAmount else p10
        v16[v17] = t4
    end

    if p9 then
        local function v23(p11, p12) -- line: 91
            -- upvalues: p8 (copy), p10 (copy), v16 (copy)
            local t5 = {}

            for v24, v25 in p11 do
                t5[v24] = v25
            end

            t5.metaId = tostring(p12 + 1 + #v16)
            t5.currencyReward = p8

            local v27 = p10

            t5.rewardAmount = if p10 == nil then p11.rewardAmount else v27
            table.insert(v16, t5)
        end

        for v28, v29 in p9 do
            v23(v29, v28 - 1, p9)
        end
    end

    return v16
end

function t1.generateBaseWeeklyMissions(p13) -- line: 115
    -- upvalues: Base_Event_WeeklyMissions (copy)
    local v30 = table.create(#Base_Event_WeeklyMissions)

    for v31, v32 in Base_Event_WeeklyMissions do
        local t6 = {
            metaId = tostring(v31 - 1 + 1),
            currencyReward = p13
        }

        for v34, v35 in v32 do
            t6[v34] = v35
        end

        v30[v31] = t6
    end

    return v30
end

return {
    EventMissionsUtil = t1
}
