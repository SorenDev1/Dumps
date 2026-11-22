-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local tabListLayout = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tab-list", "tab-list-config").tabListLayout
local PlayerRow = RuntimeLib.import(script, script.Parent, "player-row", "player-row").PlayerRow
local TabListTeamHeader = RuntimeLib.import(script, script.Parent, "team-card-header").TabListTeamHeader

local function v1(p1, p2) -- line: 10
    -- upvalues: Empty (copy), src (copy), tabListLayout (copy), PlayerRow (copy), TabListTeamHeader (copy)
    local _, _ = p2.useState, p2.useEffect
    local CardDimensions = p1.CardDimensions
    local v2 = CardDimensions[1]
    local _ = CardDimensions[2]

    local function v3() -- line: 16
        -- upvalues: p1 (copy), v2 (copy), Empty (copy), src (copy), tabListLayout (copy), PlayerRow (copy)
        local t1 = {}
        local v4 = #t1

        for v5, v6 in p1.Team.members do
            v4 += 1
            t1[v4] = { v5, v6 }
        end

        local function v7(p3, p4) -- line: 23
            local _ = p3[1]
            local v8 = p3[2]
            local _ = p4[1]
            local v9 = p4[2]

            return string.lower(v8.displayName) < string.lower(v9.displayName)
        end

        table.sort(t1, v7)

        local function v10(p5, p6) -- line: 31
            -- upvalues: p1 (copy), v2 (copy), src (copy), tabListLayout (copy), PlayerRow (copy)
            local _ = p5[1]
            local v11 = p5[2]
            local t2 = {}
            local n1 = 0

            for _ in p1.Team.members do
                n1 += 1
            end

            t2.LastRow = p6 == n1 - 1
            t2.LayoutOrder = p6
            t2.Player = v11
            t2.Team = p1.Team
            t2.RowWidth = v2
            t2.RowHeight = tabListLayout.maxRowSizeY

            return src.createElement(PlayerRow, t2)
        end

        local v12 = table.create(#t1)

        for v13, v14 in t1 do
            v12[v13] = v10(v14, v13 - 1, t1)
        end

        local t3 = {
            AutomaticSize = "Y",
            Size = UDim2.fromScale(1, 0)
        }
        local t4 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 0)
            })
        }
        local v15 = #t4

        for v16, v17 in v12 do
            t4[v15 + v16] = v17
        end

        return src.createElement(Empty, t3, t4)
    end

    return src.createElement("Frame", {
        AutomaticSize = "Y",
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, tabListLayout.rows.cards.card.height, 0),
        LayoutOrder = p1.LayoutOrder
    }, {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 0)
        }),
        src.createElement(TabListTeamHeader, {
            Team = p1.Team,
            RowWidth = v2
        }),
        src.createElement(v3)
    })
end

local v18 = src2.new(src)(v1)

return {
    TeamCard = src3.connect(function(_, p8) -- line: 97
        local t5 = {}

        for v19, v20 in p8 do
            t5[v19] = v20
        end

        return t5
    end)(v18)
}
