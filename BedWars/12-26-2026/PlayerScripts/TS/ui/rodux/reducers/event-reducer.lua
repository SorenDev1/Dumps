-- https://lua.expert

local t1 = {
    profileData = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-utils").EventUtil.makeStarterEventData(),
    activeMissions = {},
    currencyGuiLocations = {},
    globalTeamEventDataMap = {},
    globalTeamEventTeamKey = {}
}

return {
    EventReducer = function(p1, p2) -- EventReducer | line: 11
        -- upvalues: t1 (copy)
        local v1 = if p1 == nil then t1 else p1

        if p2.type == "SetEventDataAll" then
            local t2 = {}

            for v2, v3 in v1 do
                t2[v2] = v3
            end

            t2.profileData = p2.eventData

            return t2
        end

        if p2.type == "SetSpecificEventData" then
            local t3 = {}

            for v4, v5 in v1 do
                t3[v4] = v5
            end

            local t4 = {}

            for v6, v7 in v1.profileData do
                t4[v6] = v7
            end

            local t5 = {}

            for v8, v9 in v1.profileData.events do
                t5[v8] = v9
            end

            t5[p2.eventType] = p2.data
            t4.events = t5
            t3.profileData = t4

            return t3
        end

        if p2.type == "SetSpecificEventCurrency" then
            local t6 = {}

            for v10, v11 in v1 do
                t6[v10] = v11
            end

            local t7 = {}

            for v12, v13 in v1.profileData do
                t7[v12] = v13
            end

            local t8 = {}

            for v14, v15 in v1.profileData.currencies do
                t8[v14] = v15
            end

            t8[p2.currencyType] = p2.data
            t7.currencies = t8
            t6.profileData = t7

            return t6
        end

        if p2.type == "SetEventPartial" then
            local t9 = {}

            for v16, v17 in v1 do
                t9[v16] = v17
            end

            for v18, v19 in p2.data do
                t9[v18] = v19
            end

            return t9
        end

        if p2.type == "SetEventGlobalTeamDataAll" then
            v1.globalTeamEventDataMap = p2.data

            local t10 = {}

            for v20, v21 in v1 do
                t10[v20] = v21
            end

            return t10
        end

        if p2.type == "SetEventGlobalTeamDataSingle" then
            v1.globalTeamEventDataMap[p2.key] = p2.data

            local t11 = {}

            for v22, v23 in v1 do
                t11[v22] = v23
            end

            return t11
        end

        if p2.type == "SetEventGlobalTeamKeyAll" then
            v1.globalTeamEventTeamKey = p2.data

            local t12 = {}

            for v24, v25 in v1 do
                t12[v24] = v25
            end

            return t12
        end

        if p2.type == "SetEventGlobalTeamKeySingle" then
            v1.globalTeamEventTeamKey[p2.key] = p2.data

            local t13 = {}

            for v26, v27 in v1 do
                t13[v26] = v27
            end

            return t13
        end

        if p2.type ~= "SetSummer2025EventRiddleCompleted" then
            return v1
        end

        local summer_2025 = v1.profileData.events.summer_2025

        if if summer_2025 == nil then summer_2025 else summer_2025.riddlesCompleted then
            local summer_2025 = v1.profileData.events.summer_2025

            if summer_2025 ~= nil then
                local riddlesCompleted = summer_2025.riddlesCompleted

                if riddlesCompleted ~= nil then
                    riddlesCompleted[p2.riddle] = true
                end
            end
        elseif summer_2025 then
            summer_2025.riddlesCompleted = {
                [p2.riddle] = true
            }
        end

        local t14 = {}

        for v28, v29 in v1 do
            t14[v28] = v29
        end

        return t14
    end
}
