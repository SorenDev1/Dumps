-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, Empty, Padding = out.AutoCanvasScrollingFrame, out.Empty, out.Padding
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local SectionTitle = RuntimeLib.import(script, script.Parent.Parent.Parent, "stats-board", "ui", "section-title").SectionTitle
local FavoriteKitCell = RuntimeLib.import(script, script.Parent, "favorite-kit-cell").FavoriteKitCell

local function v2(p1, p2) -- line: 13
    -- upvalues: AutoCanvasScrollingFrame (copy), Empty (copy), Padding (copy), v1 (copy), src (copy), getBedwarsKitMeta (copy), SectionTitle (copy), FavoriteKitCell (copy)
    local _ = p2.useState
    local t1 = {
        Size = p1.Size or UDim2.fromScale(1, 1),
        LayoutOrder = p1.LayoutOrder
    }
    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 5)
        }),
        src.createElement(Padding, {
            Padding = UDim.new(0, 10)
        }),
        src.createElement(SectionTitle, {
            title = "Favorite Kit(s)",
            SectionDivider = true
        })
    }
    local v3 = #t2
    local v4 = v1.keys(p1.ProfileData.favoriteKitData)

    local function v5(p3, p4) -- line: 38
        -- upvalues: p1 (copy), src (copy), getBedwarsKitMeta (copy), FavoriteKitCell (copy)
        local v6 = getBedwarsKitMeta(p3)
        local v7 = p1.ProfileData.favoriteKitData[p3]

        if v7 == nil then
            v7 = 0
        end

        return src.createElement(FavoriteKitCell, {
            KitMeta = v6,
            Plays = v7,
            LayoutOrder = p4
        })
    end

    local v9 = table.create(#v4)

    for v10, v11 in v4 do
        v9[v10] = v5(v11, v10 - 1, v4)
    end

    local t3 = {
        ScrollingFrameProps = {
            Size = UDim2.fromScale(1, 0.93)
        }
    }
    local t4 = {
        src.createElement("UIGridLayout", {
            FillDirectionMaxCells = 2,
            CellSize = UDim2.fromOffset(110, 110),
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center
        })
    }
    local v12 = #t4

    for v13, v14 in v9 do
        t4[v12 + v13] = v14
    end

    t2[v3 + 1] = src.createElement(AutoCanvasScrollingFrame, t3, t4)

    return src.createElement(Empty, t1, t2)
end

return {
    FavoriteKits = src2.new(src)(v2)
}
