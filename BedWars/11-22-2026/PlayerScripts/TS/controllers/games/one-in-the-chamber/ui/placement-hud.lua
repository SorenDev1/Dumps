-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, Empty = out.DeviceUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local PlacementScores = RuntimeLib.import(script, script.Parent, "placement-scores").PlacementScores

local function v1(p1, p2) -- line: 10
    -- upvalues: DeviceUtil (copy), Empty (copy), src (copy), PlacementScores (copy)
    local _ = p2.useState

    return src.createFragment({
        PlacementScoreHud = src.createElement("ScreenGui", {
            ResetOnSpawn = false
        }, {
            PlacementScoreHud = src.createElement(Empty, {
                Size = UDim2.fromScale(0.19, DeviceUtil.isSmallScreen() and 0.17 or 0.14),
                AnchorPoint = Vector2.new(0.5, 0),
                Position = UDim2.fromScale(0.5, 0.02)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Vertical",
                    HorizontalAlignment = "Center",
                    VerticalAlignment = "Center",
                    SortOrder = "LayoutOrder",
                    Padding = UDim.new(0.05, 0)
                }),
                src.createElement(PlacementScores, {
                    AppId = "PlacementScores",
                    Size = UDim2.fromScale(1, 0),
                    showMaxScore = p1.showMaxScore
                })
            })
        })
    })
end

local v2 = src2.new(src)(v1)

return {
    PlacementHud = src3.connect(function(_, p4) -- line: 38
        local t5 = {}

        for v3, v4 in p4 do
            t5[v3] = v4
        end

        return t5
    end)(v2)
}
