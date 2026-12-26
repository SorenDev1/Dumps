-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, Empty = out.DeviceUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 8
    -- upvalues: DeviceUtil (copy), Empty (copy), src (copy)
    local _ = p2.useState
    local v2 = UDim2.fromScale(0.98, 0.03)
    local v3 = UDim2.fromScale(0.99, 0.01)
    local t1 = {
        Size = UDim2.fromScale(0.2, 1),
        Position = if not DeviceUtil.isMobileControls() then v3 else v2,
        AnchorPoint = Vector2.new(1, 0)
    }
    local t3 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Right",
            Padding = UDim.new(0, DeviceUtil.isSmallScreen() and 2 or 5)
        })
    }
    local v4 = #t3
    local v5 = p1[src.Children]

    if v5 then
        for v6, v7 in v5 do
            if type(v6) == "number" then
                t3[v4 + v6] = v7
            else
                t3[v6] = v7
            end
        end
    end

    return src.createFragment({
        KillFeedContainer = src.createElement(Empty, t1, t3)
    })
end

local v8 = src2.new(src)(v1)

return {
    KillFeedWrapper = function(_) -- KillFeedWrapper | line: 40
        -- upvalues: src (copy), v8 (copy)
        return src.createFragment({
            KillFeedGui = src.createElement("ScreenGui", {
                ResetOnSpawn = false,
                DisplayOrder = 20
            }, { src.createElement(v8) })
        })
    end,
    KillFeed = v8
}
