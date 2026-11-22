-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, ScaleComponent = out.ColorUtil, out.ScaleComponent
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 8
    -- upvalues: ColorUtil (copy), ScaleComponent (copy), src (copy)
    local _ = p2.useState
    local v2 = p1.Size or UDim2.new(0, 16, 0, 16)
    local t1 = {
        BorderSizePixel = 0,
        ZIndex = 4,
        Size = v2,
        AnchorPoint = Vector2.new(0.4, 0.4),
        BackgroundColor3 = p1.BackgroundColor or Color3.fromRGB(237, 56, 79),
        AutomaticSize = Enum.AutomaticSize.XY
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v3, v4 in FrameProps do
            t1[v3] = v4
        end
    end

    local t2 = {}
    local v5 = #t2
    local v6 = v2.X.Offset > 0 and v2.Y.Offset > 0 and src.createElement(ScaleComponent, {
        MaximumSize = Vector2.new(v2.X.Offset * 1.5, v2.Y.Offset * 1.5)
    })

    if v6 then
        t2[v5 + 1] = v6
    end

    local v7 = #t2

    t2[v7 + 1] = src.createElement("UICorner", {
        CornerRadius = UDim.new(1, 0)
    })
    t2[v7 + 2] = src.createElement("UIAspectRatioConstraint", {
        AspectRatio = 1
    })

    local Text = p1.Text

    if Text == nil then
        Text = "NEW"
    end

    local t3 = {
        Text = Text,
        Size = UDim2.fromScale(0.85, 0.85),
        Position = UDim2.fromScale(0.48, 0.48),
        AnchorPoint = Vector2.new(0.5, 0.5),
        FontFace = Font.new(Font.fromEnum(Enum.Font.Gotham).Family, Enum.FontWeight.Bold),
        TextStrokeTransparency = 1,
        TextScaled = true,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextColor3 = ColorUtil.WHITE,
        ZIndex = 4,
        BackgroundTransparency = 1
    }
    local TextLabelProps = p1.TextLabelProps

    if TextLabelProps then
        for v8, v9 in TextLabelProps do
            t3[v8] = v9
        end
    end

    t2[v7 + 3] = src.createElement("TextLabel", t3)

    return src.createElement("Frame", t1, t2)
end

return {
    Badge = src2.new(src)(v1)
}
