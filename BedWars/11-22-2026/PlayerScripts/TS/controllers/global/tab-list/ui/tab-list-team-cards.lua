-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local tabListLayout = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tab-list", "tab-list-config").tabListLayout
local TeamCard = RuntimeLib.import(script, script.Parent, "tab-list-card", "team-card").TeamCard
local TabListColumnLayout = RuntimeLib.import(script, script.Parent, "tab-list-column-layout", "tab-list-column-layout").TabListColumnLayout

local function v1(p1, p2) -- line: 9
    -- upvalues: src (copy), tabListLayout (copy), TeamCard (copy), TabListColumnLayout (copy)
    local _, _ = p2.useState, p2.useEffect
    local teamCards = tabListLayout.visible.teamCards

    if teamCards then
        local Teams = p1.Teams

        local function v2(p3, p4) -- line: 15
            -- upvalues: p1 (copy), src (copy), TeamCard (copy)
            local id = p3.id
            local MyTeam = p1.MyTeam

            if MyTeam ~= nil then
                MyTeam = MyTeam.id
            end

            local t1 = {
                LayoutOrder = if id == MyTeam then -1 else p4,
                Team = p3,
                CardDimensions = p1.CardDimensions
            }

            return src.createElement(TeamCard, t1)
        end

        local v3 = table.create(#Teams)

        for v4, v5 in Teams do
            v3[v4] = v2(v5, v4 - 1, Teams)
        end

        local t2 = {
            Columns = 2,
            Size = UDim2.fromScale(1, 1)
        }
        local t3 = {}
        local v6 = #t3

        for v7, v8 in v3 do
            t3[v6 + v7] = v8
        end

        teamCards = src.createElement(TabListColumnLayout, t2, t3)
    end

    local t4 = {
        AutomaticCanvasSize = "Y",
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        ScrollBarThickness = 0,
        Size = UDim2.fromScale(1, tabListLayout.rows.cards.height),
        CanvasSize = UDim2.fromScale(1, tabListLayout.rows.cards.height),
        ScrollingDirection = Enum.ScrollingDirection.Y
    }
    local t5 = {}
    local v9 = #t5

    if teamCards then
        t5[v9 + 1] = teamCards
    end

    return src.createElement("ScrollingFrame", t4, t5)
end

local v10 = src2.new(src)(v1)

return {
    TabListTeamCards = src3.connect(function(p5, p6) -- line: 61
        local t6 = {}

        for v11, v12 in p6 do
            t6[v11] = v12
        end

        t6.Teams = p5.Game.teams
        t6.MyTeam = p5.Game.myTeam

        return t6
    end)(v10)
}
