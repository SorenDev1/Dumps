-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 8
    -- upvalues: ColorUtil (copy), Empty (copy), src (copy)
    local _ = p2.useState
    local t1 = {}

    for v2, v3 in p1 do
        t1[v2] = v3
    end

    local Spacing = t1.Spacing
    local v4 = Spacing

    if Spacing == nil then
        v4 = 0.1
    end

    local Thickness = t1.Thickness
    local v5 = Thickness

    if Thickness == nil then
        v5 = 1
    end

    local Color = t1.Color
    local v6 = Color

    if Color == nil then
        v6 = ColorUtil.hexColor(2700097)
    end

    local function v7() -- line: 27
        -- upvalues: v4 (ref), v5 (ref), v6 (ref), Empty (copy), src (copy)
        return src.createElement(Empty, {
            ZIndex = 10,
            Size = UDim2.new(v4, 0, 1, 0)
        }, {
            src.createElement("Frame", {
                BorderSizePixel = 0,
                ZIndex = 10,
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, -v5, 0, 0),
                Size = UDim2.new(0, v5, 0.6, 0),
                BackgroundColor3 = v6
            })
        })
    end

    local t2 = {}
    local n1 = 0
    local v8 = false

    while true do
        if v8 then
            n1 += 1
        else
            v8 = true
        end

        if n1 < 9 then
            table.insert(t2, (src.createElement(v7)))
            continue
        end

        break
    end

    local t3 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 10,
        Size = UDim2.fromScale(1, 1)
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal"
        })
    }
    local v10 = #t4

    for v11, v12 in t2 do
        t4[v10 + v11] = v12
    end

    return src.createFragment({
        Dividers = src.createElement("Frame", t3, t4)
    })
end

return {
    HealthbarDividers = src2.new(src)(v1)
}
