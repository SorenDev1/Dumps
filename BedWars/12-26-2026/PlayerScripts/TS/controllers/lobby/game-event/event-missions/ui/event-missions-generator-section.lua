-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, ResetTime = out.ColorUtil, out.Empty, out.ResetTime
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local CountdownComponent = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "clan", "ui", "profile", "shop-tab", "countdown-component").CountdownComponent
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local EventMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-meta").EventMeta
local EventMissionsCard = RuntimeLib.import(script, script.Parent, "event-missions-card").EventMissionsCard

local function v2(p1, p2) -- line: 14
    -- upvalues: ColorUtil (copy), Empty (copy), ResetTime (copy), v1 (copy), src (copy), CountdownComponent (copy), ClientStore (copy), EventMeta (copy), EventMissionsCard (copy)
    local _ = p2.useState
    local v3 = EventMeta[p1.EventType]
    local v4

    for v5, v6 in v3.missionGenerators do
        local _ = v5 - 1

        if v6.id == p1.GeneratorId == true then
            v4 = v6
            break
        end

        v4 = nil
    end

    local v7 = if v4 == nil then v4 else v4.resetTime
    local Missions = p1.Missions

    if not v3.disableMissionsSort then
        local function v8(p3, p4) -- line: 39
            return p3.name > p4.name
        end

        table.sort(Missions, v8)

        local function v9(p5, p6) -- line: 43
            return p5.rewardAmount < p6.rewardAmount
        end

        table.sort(Missions, v9)
    end

    local t1 = {
        AutomaticSize = "Y",
        Size = UDim2.fromScale(1, 0)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v10, v11 in FrameProps do
            t1[v10] = v11
        end
    end

    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 6)
        })
    }
    local v12 = #t2
    local t3 = {
        LayoutOrder = 1,
        Size = UDim2.new(0.98, 0, 0, 20)
    }
    local t4 = {}
    local v13 = #t4
    local t5 = {
        Size = UDim2.fromScale(0.6, 1)
    }

    if v4 ~= nil then
        v4 = v4.name
    end

    t5.Text = "<b>" .. tostring(v4) .. " Missions</b>"
    t5.TextColor3 = ColorUtil.WHITE
    t5.Font = "Roboto"
    t5.TextScaled = true
    t5.RichText = true
    t5.BackgroundTransparency = 1
    t5.TextXAlignment = "Left"
    t4.MissionSectionName = src.createElement("TextLabel", t5)

    if v7 then
        local firstResetTime = v7.firstResetTime

        if firstResetTime == nil then
            firstResetTime = v3.startDate
        end

        local t6 = {
            EndTime = ResetTime.new(firstResetTime):getNextResetTime(v7.intervalSeconds),
            PreText = "Missions reset in: ",
            AutomaticSize = "None",
            SizeConstraint = "RelativeXY",
            Size = UDim2.fromScale(0.4, 1),
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.fromScale(1, 0),
            TextXAlignment = "Right"
        }

        v7 = src.createElement(CountdownComponent, t6)
    end

    if v7 then
        t4[v13 + 1] = v7
    end

    t2[v12 + 1] = src.createElement(Empty, t3, t4)

    local function v14(p7, p8) -- line: 110
        -- upvalues: p1 (copy), v3 (copy), v1 (copy), src (copy), ClientStore (copy), EventMissionsCard (copy)
        local PlayerMissionData = p1.PlayerMissionData

        if PlayerMissionData ~= nil then
            PlayerMissionData = PlayerMissionData.stages[p7.id]
        end

        if PlayerMissionData == nil then
            PlayerMissionData = 0
        end

        local v15 = #p7.stages <= PlayerMissionData
        local v16 = if v15 then p7.stages[#p7.stages - 1 + 1] else p7.stages[PlayerMissionData + 1]
        local PlayerMissionData2 = p1.PlayerMissionData

        if PlayerMissionData2 ~= nil then
            PlayerMissionData2 = PlayerMissionData2.progress[p7.id]

            if PlayerMissionData2 ~= nil then
                PlayerMissionData2 = PlayerMissionData2[v16.type]
            end
        end

        if PlayerMissionData2 == nil then
            PlayerMissionData2 = 0
        end

        local globalTeamConfig = p7.globalTeamConfig

        if globalTeamConfig then
            local globalTeamEventKey = v3.globalTeamEventKey
            local globalTeamConfig2 = p7.globalTeamConfig

            if globalTeamConfig2 ~= nil then
                globalTeamConfig2 = globalTeamConfig2.eventKey
            end

            globalTeamConfig = globalTeamEventKey == globalTeamConfig2
        end

        if globalTeamConfig then
            local v17 = ClientStore:getState().Event.globalTeamEventDataMap[v3.globalTeamEventKey]

            if v17 then
                local v18 = v1.entries(v17.globalTeams)

                local function v19(p9, p10) -- line: 155
                    return p9[2].score < p10[2].score
                end

                table.sort(v18, v19)

                local v20 = v18[#v18 - 1 + 1]
                local v21 = v18[1]
                local v22 = ClientStore:getState().Event.globalTeamEventTeamKey[v3.globalTeamEventKey]

                if not v22 then
                    return nil
                end

                if p7.globalTeamConfig.activeIf == "WINNING" then
                    if v20[1] ~= v22 then
                        return nil
                    end
                elseif p7.globalTeamConfig.activeIf == "LOSING" and v21[1] ~= v22 then
                    return nil
                end
            end
        end

        local t7 = {
            Mission = p7,
            EventType = p1.EventType,
            StageId = PlayerMissionData,
            Stage = v16,
            Progress = if v15 then v16.progress else PlayerMissionData2
        }
        local v23

        for v24, v25 in p1.ClaimedMissions do
            local _ = v24 - 1

            if v25.missionId == p7.id == true then
                v23 = v25
                break
            end

            v23 = nil
        end

        t7.Claimed = v23 ~= nil

        local layoutOrder = p7.layoutOrder

        t7.LayoutOrder = if layoutOrder == nil then p8 else layoutOrder

        return src.createElement(EventMissionsCard, t7)
    end

    local t8 = {}
    local n1 = 0

    for v26, v27 in Missions do
        local v28 = v14(v27, v26 - 1, Missions)

        if v28 ~= nil then
            n1 += 1
            t8[n1] = v28
        end
    end

    local t9 = {
        AutomaticSize = "Y",
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0)
    }
    local t10 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 4)
        })
    }
    local v29 = #t10

    for v30, v31 in t8 do
        t10[v29 + v30] = v31
    end

    t2.MissionsList = src.createElement(Empty, t9, t10)

    return src.createFragment({
        EventMissionsGeneratorSection = src.createElement(Empty, t1, t2)
    })
end

return {
    EventMissionsGeneratorSection = src2.new(src)(v2)
}
