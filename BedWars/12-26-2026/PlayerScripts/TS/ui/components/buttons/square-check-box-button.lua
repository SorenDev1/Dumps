-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 8
    -- upvalues: ColorUtil (copy), Empty (copy), src (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(false)

    useEffect(function() -- line: 12
        -- upvalues: p1 (copy), v3 (copy)
        if p1.Checked ~= nil then
            v3(p1.Checked)
        end
    end, { p1.Checked })

    local t1 = {}

    for v4, v5 in p1 do
        t1[v4] = v5
    end

    t1.OnChecked = nil
    t1.Checked = nil
    t1.CornerRadius = nil
    t1[src.Children] = nil

    local t2 = {}

    for v6, v7 in t1 do
        t2[v6] = v7
    end

    local t3 = {}
    local v8 = #t3
    local t4 = {
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        ImageTransparency = 1,
        BackgroundColor3 = ColorUtil.BLACK,
        BackgroundTransparency = 0.5,
        BorderSizePixel = 0,
        [src.Event.MouseButton1Click] = function() -- line: 40
            -- upvalues: p1 (copy), v2 (copy), v3 (copy)
            local OnChecked = p1.OnChecked

            if OnChecked ~= nil then
                OnChecked(v2)
            end

            v3(not v2)
        end
    }
    local t6 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        }),
        src.createElement("UICorner", {
            CornerRadius = p1.CornerRadius or UDim.new(0.1, 0)
        })
    }
    local v10 = #t6
    local v11 = p1[src.Children]

    if v11 then
        for v12, v13 in v11 do
            if type(v12) == "number" then
                t6[v10 + v12] = v13
            else
                t6[v12] = v13
            end
        end
    end

    local v14 = #t6
    local v15 = v2 and src.createElement("Frame", {
        BackgroundTransparency = 0.25,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.9, 0.9),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundColor3 = ColorUtil.WHITE
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.1, 0)
        })
    })

    if v15 then
        t6[v14 + 1] = v15
    end

    t3[v8 + 1] = src.createElement("ImageButton", t4, t6)

    return src.createElement(Empty, t2, t3)
end

return {
    SquareCheckBoxButton = src2.new(src)(v1)
}
