-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, Empty = out.DeviceUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local SkullDropEventTimer = RuntimeLib.import(script, script.Parent, "skull-drop-event-timer").SkullDropEventTimer
local SkullDropScores = RuntimeLib.import(script, script.Parent, "skull-drop-scores").SkullDropScores

local function v1(_, p2) -- line: 11
    -- upvalues: DeviceUtil (copy), Empty (copy), src (copy), SkullDropEventTimer (copy), SkullDropScores (copy)
    local _ = p2.useState

    return src.createFragment({
        HunterLTMScoreHud = src.createElement("ScreenGui", {
            ResetOnSpawn = false
        }, {
            HunterLTMScoreHud = src.createElement(Empty, {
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
                src.createElement(SkullDropScores, {
                    AppId = "SkullDropScores",
                    Size = UDim2.fromScale(1, 0)
                }),
                src.createElement(SkullDropEventTimer, {
                    Size = UDim2.fromScale(0.5, 0.22)
                })
            })
        })
    })
end

local v2 = src2.new(src)(v1)

return {
    SkullDropHud = src3.connect(function(_, p4) -- line: 41
        local t5 = {}

        for v3, v4 in p4 do
            t5[v3] = v4
        end

        return t5
    end)(v2)
}
