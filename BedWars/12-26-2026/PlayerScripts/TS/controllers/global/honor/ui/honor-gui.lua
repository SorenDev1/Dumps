-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local HonorTeamGUI = RuntimeLib.import(script, script.Parent, "honor-team-gui").HonorTeamGUI

local function v1(p1, p2) -- line: 9
    -- upvalues: DeviceUtil (copy), src (copy), Players (copy), HonorTeamGUI (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = if DeviceUtil.isSmallScreen() then 50 else 65
    local v3, v4 = useState(0)
    local v5, v6 = useState(0)

    local function v7() -- line: 15
        -- upvalues: Players (copy)
        local HonorPointsLeftToGiveToAllies = Players.LocalPlayer:GetAttribute("HonorPointsLeftToGiveToAllies")

        if HonorPointsLeftToGiveToAllies == nil then
            HonorPointsLeftToGiveToAllies = 0
        end

        return HonorPointsLeftToGiveToAllies
    end

    local function v8() -- line: 22
        -- upvalues: Players (copy)
        local HonorPointsLeftToGiveToOpponents = Players.LocalPlayer:GetAttribute("HonorPointsLeftToGiveToOpponents")

        if HonorPointsLeftToGiveToOpponents == nil then
            HonorPointsLeftToGiveToOpponents = 0
        end

        return HonorPointsLeftToGiveToOpponents
    end

    useEffect(function() -- line: 29
        -- upvalues: v4 (copy), v6 (copy), DeviceUtil (copy), Players (copy)
        if DeviceUtil.isHoarceKat() then
            v4(1)

            return nil
        end

        local connection = Players.LocalPlayer:GetAttributeChangedSignal("HonorPointsLeftToGiveToAllies"):Connect(function() -- line: 35
            -- upvalues: v4 (copy), Players (copy)
            local HonorPointsLeftToGiveToAllies = Players.LocalPlayer:GetAttribute("HonorPointsLeftToGiveToAllies")

            if HonorPointsLeftToGiveToAllies == nil then
                HonorPointsLeftToGiveToAllies = 0
            end

            v4(HonorPointsLeftToGiveToAllies)
        end)
        local connection2 = Players.LocalPlayer:GetAttributeChangedSignal("HonorPointsLeftToGiveToOpponents"):Connect(function() -- line: 38
            -- upvalues: v6 (copy), Players (copy)
            local HonorPointsLeftToGiveToOpponents = Players.LocalPlayer:GetAttribute("HonorPointsLeftToGiveToOpponents")

            if HonorPointsLeftToGiveToOpponents == nil then
                HonorPointsLeftToGiveToOpponents = 0
            end

            v6(HonorPointsLeftToGiveToOpponents)
        end)
        local HonorPointsLeftToGiveToAllies = Players.LocalPlayer:GetAttribute("HonorPointsLeftToGiveToAllies")

        if HonorPointsLeftToGiveToAllies == nil then
            HonorPointsLeftToGiveToAllies = 0
        end

        v4(HonorPointsLeftToGiveToAllies)

        local HonorPointsLeftToGiveToOpponents = Players.LocalPlayer:GetAttribute("HonorPointsLeftToGiveToOpponents")

        if HonorPointsLeftToGiveToOpponents == nil then
            HonorPointsLeftToGiveToOpponents = 0
        end

        v6(HonorPointsLeftToGiveToOpponents)

        return function() -- line: 44
            -- upvalues: connection (copy), connection2 (copy)
            if connection ~= nil then
                connection:Disconnect()
            end

            if connection2 ~= nil then
                connection2:Disconnect()
            end
        end
    end, {})

    local t1 = {
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 1000
    }
    local t2 = {}
    local _ = #t2
    local t3 = {
        Size = UDim2.fromScale(1, 1) - UDim2.fromOffset(0, v2),
        Position = UDim2.fromScale(0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0),
        BackgroundTransparency = 0.2,
        BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    }
    local t6 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 10)
        }),
        src.createElement("Frame", {
            BorderSizePixel = 4,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0.1),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5)
        }, {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0, 10),
                PaddingBottom = UDim.new(0, 10),
                PaddingLeft = UDim.new(0, 10),
                PaddingRight = UDim.new(0, 10)
            }),
            MainHonorHeader = src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextSize = 28,
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 1),
                Text = tostring(v3) .. " Honor Points Remaining for Allies, " .. tostring(v5) .. " for Opponents",
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = Color3.fromRGB(255, 255, 255)
            })
        })
    }
    local v10 = #t6
    local t7 = {}
    local v11 = #t7
    local Teams = p1.Teams

    table.move(Teams, 1, #Teams, v11 + 1, t7)

    local function v12(p3, _) -- line: 107
        -- upvalues: p1 (copy)
        local id = p3.id
        local MyTeam = p1.MyTeam

        if MyTeam ~= nil then
            MyTeam = MyTeam.id
        end

        return id == MyTeam
    end

    table.sort(t7, v12)

    local function v13(p5, p6) -- line: 116
        -- upvalues: p1 (copy), v3 (copy), v5 (copy), src (copy), HonorTeamGUI (copy)
        local id = p5.id
        local MyTeam = p1.MyTeam

        if MyTeam ~= nil then
            MyTeam = MyTeam.id
        end

        local v14 = if id == MyTeam then v3 == 0 else v5 == 0
        local t8 = {
            Team = p5,
            LayoutOrder = p6
        }
        local PlayerDatas = p1.PlayerDatas
        local t9 = {}
        local n1 = 0

        for v15, v16 in PlayerDatas do
            local _ = v15 - 1

            if v16.teamId == p5.id == true then
                n1 += 1
                t9[n1] = v16
            end
        end

        local function v17(p7) -- line: 151
            return p7.playerInfo
        end

        local v19 = table.create(#t9)

        for v20, v21 in t9 do
            local _ = v20 - 1

            v19[v20] = v21.playerInfo
        end

        t8.Players = v19
        t8.HonoredPlayers = p1.HonoredPlayers
        t8.Disabled = v14

        return src.createElement(HonorTeamGUI, t8)
    end

    local v23 = table.create(#t7)

    for v24, v25 in t7 do
        v23[v24] = v13(v25, v24 - 1, t7)
    end

    local t10 = {
        AutomaticCanvasSize = "Y",
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        ScrollBarThickness = 0,
        LayoutOrder = 3,
        Size = UDim2.fromScale(0.8, 0.8),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        ScrollingDirection = Enum.ScrollingDirection.Y
    }
    local t11 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 16)
        })
    }
    local v26 = #t11

    for v27, v28 in v23 do
        t11[v26 + v27] = v28
    end

    t6[v10 + 1] = src.createElement("ScrollingFrame", t10, t11)
    t2.HonorMatchEndGUI = src.createElement("Frame", t3, t6)

    return src.createElement("ScreenGui", t1, t2)
end

local v29 = src2.new(src)(v1)

return {
    HonorGUI = src3.connect(function(p8, p9) -- line: 200
        local t12 = {}

        for v30, v31 in p9 do
            t12[v30] = v31
        end

        t12.HonoredPlayers = p8.Game.honoredPlayers
        t12.Teams = p8.Game.teams
        t12.MyTeam = p8.Game.myTeam

        return t12
    end)(v29)
}
