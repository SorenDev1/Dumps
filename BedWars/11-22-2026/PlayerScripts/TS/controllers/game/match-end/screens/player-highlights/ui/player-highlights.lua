-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local StatCardComponent = RuntimeLib.import(script, script.Parent, "stat-card").StatCardComponent
local PlayerHighlights = src.Component:extend("PlayerHighlights")

function PlayerHighlights.init(_) -- line: 8
end

function PlayerHighlights.render(p2) -- line: 10
    -- upvalues: src (copy), StatCardComponent (copy)
    if not p2.props.cards then
        return nil
    end

    local cards = p2.props.cards
    local v1 = table.create(#cards)

    for v2, v3 in cards do
        local v4 = v2 - 1

        v1[v2] = src.createElement(StatCardComponent, {
            card = v3,
            index = v4 + 1,
            DisableAnimation = p2.props.DisableAnimation
        })
    end

    local t1 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Visible = p2.props.Visible
    }
    local t2 = {
        src.createElement("UIListLayout", {
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 0),
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center
        })
    }
    local v5 = #t2

    for v6, v7 in v1 do
        t2[v5 + v6] = v7
    end

    return src.createFragment({
        PlayerHighlights = src.createElement("Frame", t1, t2)
    })
end

return {
    PlayerHighlightsWrapper = function(p3) -- PlayerHighlightsWrapper | line: 53
        -- upvalues: src (copy), PlayerHighlights (copy)
        return src.createElement("ScreenGui", {
            ResetOnSpawn = false,
            DisplayOrder = 101
        }, {
            src.createElement(PlayerHighlights, {
                cards = p3.cards,
                Visible = p3.Visible,
                DisableAnimation = p3.DisableAnimation
            })
        })
    end,
    PlayerHighlights = PlayerHighlights
}
