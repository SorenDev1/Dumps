-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CircleProgressBar = RuntimeLib.import(script, script.Parent, "circle-progress-bar").CircleProgressBar
local PointStatusUI = src.Component:extend("PointStatusUI")

function PointStatusUI.init(_) -- line: 9
end

function PointStatusUI.render(p2) -- line: 11
    -- upvalues: ColorUtil (copy), src (copy), CircleProgressBar (copy)
    local t1 = {
        ResetOnSpawn = false
    }
    local t2 = {}
    local v1 = #t2
    local points = p2.props.points

    local function v2(p3, p4) -- line: 18
        -- upvalues: ColorUtil (copy), src (copy), CircleProgressBar (copy)
        return src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.fromScale(0.2 + p4 * 0.15, 0.5),
            Size = UDim2.fromScale(0.1, 0.5),
            AutomaticSize = Enum.AutomaticSize.None,
            AnchorPoint = Vector2.new(0.5, 0.5),
            SizeConstraint = Enum.SizeConstraint.RelativeYY
        }, {
            src.createElement(CircleProgressBar, {
                progress = 0,
                color = ColorUtil.WHITE,
                id = p3
            })
        })
    end

    local v4 = table.create(#points)

    for v5, v6 in points do
        v4[v5] = v2(v6, v5 - 1, points)
    end

    local t3 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromScale(0.5, 0.1),
        Size = UDim2.fromScale(0.2, 0.1),
        AutomaticSize = Enum.AutomaticSize.XY,
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t4 = {}
    local v7 = #t4

    for v8, v9 in v4 do
        t4[v7 + v8] = v9
    end

    t2[v1 + 1] = src.createElement("Frame", t3, t4)

    return src.createElement("ScreenGui", t1, t2)
end

return {
    PointStatusUI = PointStatusUI
}
