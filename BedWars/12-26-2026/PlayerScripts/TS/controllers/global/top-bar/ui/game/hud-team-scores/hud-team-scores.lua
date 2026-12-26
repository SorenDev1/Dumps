-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local TopBarCard = RuntimeLib.import(script, script.Parent.Parent.Parent, "top-bar-card").TopBarCard
local TopBarTheme = RuntimeLib.import(script, script.Parent.Parent.Parent, "top-bar-theme").TopBarTheme

local function v1(p1, p2) -- line: 9
    -- upvalues: ColorUtil (copy), src (copy), TopBarCard (copy), TopBarTheme (copy)
    local _ = p2.useState
    local TeamScores = p1.TeamScores

    local function v2(p3, _) -- line: 12
        -- upvalues: p1 (copy), ColorUtil (copy), src (copy), TopBarCard (copy), TopBarTheme (copy)
        local v3

        for v4, v5 in p1.Teams do
            local _ = v4 - 1

            if v5.id == p3.teamId == true then
                v3 = v5
                break
            end

            v3 = nil
        end

        local v6 = if v3 == nil then v3 else v3.color

        if v6 == nil then
            v6 = ColorUtil.BLACK
        end

        local t1 = {
            BackgroundColor3 = v6,
            LayoutOrder = p1.LayoutOrder
        }
        local t2 = {}
        local _ = #t2
        local t3 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(0, 0, 1, 0),
            AutomaticSize = Enum.AutomaticSize.X
        }
        local t4 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 8)
            })
        }
        local v7 = #t4

        if v3 ~= nil then
            v3 = v3.name
        end

        local t5 = {
            Text = tostring(v3) .. ": " .. tostring(p3.score),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.X,
            FontFace = TopBarTheme.fontFace,
            TextSize = 16,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = ColorUtil.WHITE
        }

        t4[v7 + 1] = src.createElement("TextLabel", t5)
        t2.HudTeaScoreWrapper = src.createElement("Frame", t3, t4)

        return src.createElement(TopBarCard, t1, t2)
    end

    local v10 = table.create(#TeamScores)

    for v11, v12 in TeamScores do
        v10[v11] = v2(v12, v11 - 1, TeamScores)
    end

    local t6 = {}
    local v13 = #t6

    for v14, v15 in v10 do
        t6[v13 + v14] = v15
    end

    return src.createFragment(t6)
end

local v16 = src2.new(src)(v1)

return {
    HudTeamScores = src3.connect(function(p5, p6) -- line: 87
        local t7 = {}

        for v17, v18 in p6 do
            t7[v17] = v18
        end

        t7.Teams = p5.Game.teams
        t7.TeamScores = p5.Game.teamScores

        return t7
    end)(v16)
}
