-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local PlayMenuCard = RuntimeLib.import(script, script.Parent, "play-menu-card").PlayMenuCard

local function v1(p1) -- line: 7
    -- upvalues: Empty (copy), src (copy), PlayMenuCard (copy)
    local Cards = p1.Cards

    local function v2(p2, _) -- line: 9
        -- upvalues: p1 (copy), src (copy), PlayMenuCard (copy)
        local v3 = #p1.Cards
        local t1 = {}

        for v4, v5 in p2.props do
            t1[v4] = v5
        end

        t1.Page = p1.Page
        t1.Index = p2.Index
        t1.QueueVariant = p2.QueueVariant
        t1.Size = UDim2.fromScale(1, (1 - (v3 - 1) * 0.05) / v3)
        t1.GamepadShouldAutoSelect = p2.Index == 0

        return src.createElement(PlayMenuCard, t1)
    end

    local v7 = table.create(#Cards)

    for v8, v9 in Cards do
        v7[v8] = v2(v9, v8 - 1, Cards)
    end

    local t2 = {
        Size = UDim2.fromScale(1, 0.7)
    }
    local t3 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalFlex = Enum.UIFlexAlignment.SpaceBetween
        })
    }
    local v10 = #t3

    for v11, v12 in v7 do
        t3[v10 + v11] = v12
    end

    return src.createFragment({
        CardContainer = src.createElement(Empty, t2, t3)
    })
end

return {
    PlayMenuCardContainer = src2.new(src)(v1)
}
