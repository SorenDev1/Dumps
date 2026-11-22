-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local MissionCard = RuntimeLib.import(script, script.Parent, "mission-card").MissionCard
local MissionsListTimer = RuntimeLib.import(script, script.Parent, "missions-list-timer").MissionsListTimer

local function v1(p1, _) -- line: 8
    -- upvalues: ColorUtil (copy), src (copy), MissionCard (copy), MissionsListTimer (copy)
    local t1 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = p1.LayoutOrder
    }
    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            Padding = UDim.new(0, 12)
        })
    }
    local v2 = #t2
    local t3 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 18)
    }
    local t4 = {}
    local v3 = #t4
    local v4 = p1.Title ~= nil and src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        RichText = true,
        TextSize = 24,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1),
        Size = UDim2.fromScale(0, 1),
        AutomaticSize = Enum.AutomaticSize.X,
        Text = "<b>" .. p1.Title .. "</b>",
        TextXAlignment = Enum.TextXAlignment.Left,
        TextColor3 = ColorUtil.WHITE,
        Font = Enum.Font.Roboto
    })

    if v4 then
        t4[v3 + 1] = v4
    end

    t4[#t4 + 1] = src.createElement(MissionsListTimer, {
        EndTime = p1.EndTime,
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.fromScale(1, 1)
    })
    t2[v2 + 1] = src.createElement("Frame", t3, t4)

    local Missions = p1.Missions
    local t5 = {}
    local n1 = 0

    for v5, v6 in Missions do
        local _ = v5 - 1
        local PlayerLevel = p1.PlayerLevel
        local playerLevelReq = v6.playerLevelReq

        if playerLevelReq == nil then
            playerLevelReq = 0
        end

        local v7 = if PlayerLevel < playerLevelReq then nil else src.createElement(MissionCard, {
            AppId = "Mission",
            Mission = v6,
            TicketView = p1.TicketView
        })

        if v7 ~= nil then
            n1 += 1
            t5[n1] = v7
        end
    end

    local t6 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0),
        AutomaticSize = Enum.AutomaticSize.Y
    }
    local t7 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            Padding = UDim.new(0, 8)
        })
    }
    local v8 = #t7

    for v9, v10 in t5 do
        t7[v8 + v9] = v10
    end

    t2[v2 + 2] = src.createElement("Frame", t6, t7)

    return src.createFragment({
        PassMissionLists = src.createElement("Frame", t1, t2)
    })
end

return {
    MissionsList = src2.new(src)(v1)
}
