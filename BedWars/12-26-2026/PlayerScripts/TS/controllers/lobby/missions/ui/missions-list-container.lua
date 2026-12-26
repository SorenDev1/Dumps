-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, DeviceUtil, DividerComponent = out.AutoCanvasScrollingFrame, out.DeviceUtil, out.DividerComponent
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local MissionIntervalType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mission", "mission").MissionIntervalType
local BattlepassMissionsStore = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mission", "missions-generator", "battlepass-missions-generator").BattlepassMissionsStore
local BedCoinMissionsStore = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mission", "missions-generator", "bed-coin-missions-generator").BedCoinMissionsStore
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local MissionAppTab = RuntimeLib.import(script, script.Parent, "mission-app-consts").MissionAppTab
local MissionsList = RuntimeLib.import(script, script.Parent, "mission", "missions-list").MissionsList

local function v1(p1, p2) -- line: 17
    -- upvalues: AutoCanvasScrollingFrame (copy), DeviceUtil (copy), DividerComponent (copy), KnitClient (copy), src (copy), ClientStore (copy), MissionIntervalType (copy), BattlepassMissionsStore (copy), BedCoinMissionsStore (copy), Theme (copy), MissionAppTab (copy), MissionsList (copy)
    local useState, useEffect, useValue = p2.useState, p2.useEffect, p2.useValue
    local v2, v3 = useState(nil)
    local v4, v5 = useState(nil)
    local v6 = useValue(src.createRef())

    useEffect(function() -- line: 24
        -- upvalues: v3 (copy), DeviceUtil (copy), KnitClient (copy)
        if not DeviceUtil.isHoarceKat() then
            KnitClient.Controllers.MissionsController:getMissionData():andThen(function(p3) -- line: 27
                -- upvalues: v3 (copy)
                v3(p3)
            end)
        end
    end, {})
    useEffect(function() -- line: 33
        -- upvalues: p1 (copy), v6 (copy), MissionAppTab (copy)
        local v7 = v6.value:getValue()

        if v7 then
            if p1.Tab == MissionAppTab.DAILY then
                v7.CanvasPosition = Vector2.new(0, 0)
            elseif p1.Tab == MissionAppTab.WEEKLY then
                v7.CanvasPosition = Vector2.new(0, v7.AbsoluteSize.Y)
            end
        end
    end, { p1.Tab })
    useEffect(function() -- line: 43
        -- upvalues: v2 (copy), v5 (copy), ClientStore (copy), MissionIntervalType (copy), BattlepassMissionsStore (copy), BedCoinMissionsStore (copy), Theme (copy)
        local function v8(p4, p5) -- line: 44
            -- upvalues: v2 (copy), Theme (copy)
            local id = p4.id
            local v9 = v2

            if v2 ~= nil then
                v9 = v2.stages[id]
            end

            if v9 == nil then
                v9 = 0
            end

            local v10 = #p4.stages <= v9
            local v11 = if v10 then p4.stages[#p4.stages - 1 + 1] else p4.stages[v9 + 1]
            local v12 = v2

            if v2 ~= nil then
                v12 = v2.progress[id]

                if v12 ~= nil then
                    v12 = v12[v11.type]
                end
            end

            if v12 == nil then
                v12 = 0
            end

            local t1 = {}

            for v13, v14 in p4 do
                t1[v13] = v14
            end

            local name = p4.name
            local v15 = "<font color=\"" .. Theme.textPrimaryRichText .. "\">" .. tostring(v11.progress) .. "</font>"

            t1.description = string.format(name, v15)
            t1.currProgress = if v10 then v11.progress else v12
            t1.goalProgress = v11.progress
            t1.intervalType = p5

            return t1
        end

        local v16 = os.time()
        local profileData = ClientStore:getState().Lobby.profileData

        if profileData ~= nil then
            profileData = profileData.globalStats.firstPlayTime
        end

        if profileData == nil then
            profileData = 0
        end

        local v17 = v16 - profileData
        local t2 = {}
        local v18 = #t2
        local v19 = BattlepassMissionsStore:getDailyMissions()
        local v21 = table.create(#v19)

        for v22, v23 in v19 do
            local _ = v22 - 1

            v21[v22] = v8(v23, MissionIntervalType.DAILY)
        end

        local v24 = #v21

        table.move(v21, 1, v24, v18 + 1, t2)

        local v25 = v18 + v24
        local v26 = BedCoinMissionsStore:getDailyMissions()
        local v28 = table.create(#v26)

        for v29, v30 in v26 do
            local _ = v29 - 1

            v28[v29] = v8(v30, MissionIntervalType.DAILY)
        end

        table.move(v28, 1, #v28, v25 + 1, t2)

        local t3 = {}
        local n1 = 0

        for v31, v32 in t2 do
            local _ = v31 - 1
            local maximumAccountAge = v32.maximumAccountAge

            if maximumAccountAge == 0 or maximumAccountAge ~= maximumAccountAge then
                maximumAccountAge = false
            end

            if (not maximumAccountAge or v17 < v32.maximumAccountAge) == true then
                n1 += 1
                t3[n1] = v32
            end
        end

        local t4 = {}
        local v33 = #t4
        local v34 = BattlepassMissionsStore:getWeeklyMissions()
        local v36 = table.create(#v34)

        for v37, v38 in v34 do
            local _ = v37 - 1

            v36[v37] = v8(v38, MissionIntervalType.WEEKLY)
        end

        local v39 = #v36

        table.move(v36, 1, v39, v33 + 1, t4)

        local v40 = v33 + v39
        local v41 = BedCoinMissionsStore:getWeeklyMissions()
        local v43 = table.create(#v41)

        for v44, v45 in v41 do
            local _ = v44 - 1

            v43[v44] = v8(v45, MissionIntervalType.WEEKLY)
        end

        table.move(v43, 1, #v43, v40 + 1, t4)

        local t5 = {}
        local n2 = 0

        for v46, v47 in t4 do
            local _ = v46 - 1
            local maximumAccountAge = v47.maximumAccountAge

            if maximumAccountAge == 0 or maximumAccountAge ~= maximumAccountAge then
                maximumAccountAge = false
            end

            if (not maximumAccountAge or v17 < v47.maximumAccountAge) == true then
                n2 += 1
                t5[n2] = v47
            end
        end

        v5({
            dailyMissions = t3,
            weeklyMissions = t5
        })
    end, { v2 })

    local v48 = BattlepassMissionsStore.startingResetTime.UnixTimestamp + BattlepassMissionsStore:getDay() * 86400
    local v49 = BattlepassMissionsStore.startingResetTime.UnixTimestamp + BattlepassMissionsStore:getWeek() * 604800
    local v50 = if v4 == nil then v4 else v4.dailyMissions

    if v50 then
        local t6 = {
            Missions = if v4 == nil then v4 else v4.dailyMissions,
            TicketView = p1.TicketView,
            Title = "Daily Missions",
            EndTime = v48,
            PlayerLevel = p1.PlayerLevel,
            LayoutOrder = 1
        }

        v50 = src.createElement(MissionsList, t6)
    end

    local t7 = {
        ScrollingFrameProps = {
            LayoutOrder = 1,
            Size = p1.Size
        },
        ScrollingFrameRef = v6.value
    }
    local t8 = {
        src.createElement("UIPadding", {
            PaddingRight = UDim.new(0.04, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            Padding = UDim.new(0, 10),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v51 = #t8

    if v50 then
        t8[v51 + 1] = v50
    end

    local v52 = #t8

    t8[v52 + 1] = src.createElement(DividerComponent, {
        LengthScale = 1,
        LayoutOrder = 2,
        BarPosition = {
            AnchorPoint = Vector2.new(0, 0),
            Position = UDim2.new(0, 0, 0, 0)
        }
    })

    local v53 = if v4 == nil then v4 else v4.dailyMissions

    if v53 then
        local t9 = {
            Missions = if v4 == nil then v4 else v4.weeklyMissions,
            TicketView = p1.TicketView,
            Title = "Weekly Missions",
            EndTime = v49,
            PlayerLevel = p1.PlayerLevel,
            LayoutOrder = 3
        }

        v53 = src.createElement(MissionsList, t9)
    end

    if v53 then
        t8[v52 + 2] = v53
    end

    return src.createFragment({
        MissionsList = src.createElement(AutoCanvasScrollingFrame, t7, t8)
    })
end

return {
    MissionsListContainer = src2.new(src)(v1)
}
