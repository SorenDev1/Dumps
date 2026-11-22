-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, AudioManager = out.ColorUtil, out.DeviceUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local RoundButton = RuntimeLib.import(script, script.Parent, "round-button").RoundButton

local function v1(p1, p2) -- line: 11
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), AudioManager (copy), src (copy), GameSound (copy), RoundButton (copy)
    local v2, v3 = p2.useState(false)
    local t1 = {}

    for v4, v5 in p1 do
        t1[v4] = v5
    end

    t1.Text = nil
    t1.Image = nil
    t1.OnClick = nil
    t1[src.Children] = nil

    local t2 = {}

    for v6, v7 in t1 do
        t2[v6] = v7
    end

    t2.AutomaticSize = p1.AutomaticSize or Enum.AutomaticSize.X
    t2.SizeConstraint = "RelativeYY"
    t2.BackgroundTransparency = 1

    t2[src.Event.MouseButton1Click] = function() -- line: 30
        -- upvalues: p1 (copy)
        if p1.OnClick then
            p1.OnClick()
        end
    end

    t2[src.Event.MouseEnter] = function() -- line: 35
        -- upvalues: v3 (copy), AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_HOVER)
        v3(true)
    end

    t2[src.Event.MouseLeave] = function() -- line: 39
        -- upvalues: v3 (copy)
        v3(false)
    end

    t2.Selectable = true

    local t3 = {}
    local v8 = #t3
    local v9 = p1[src.Children]

    if v9 then
        for v10, v11 in v9 do
            if type(v10) == "number" then
                t3[v8 + v10] = v11
            else
                t3[v10] = v11
            end
        end
    end

    local v12 = #t3

    t3[v12 + 1] = src.createElement("UIListLayout", {
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        FillDirection = Enum.FillDirection.Horizontal,
        Padding = UDim.new(0, 6)
    })
    t3[v12 + 2] = src.createElement(RoundButton, {
        Size = UDim2.fromScale(0.4, 1),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Image = p1.Image,
        Hovered = v2,
        OnClick = p1.OnClick,
        ZIndex = t1.ZIndex,
        LayoutOrder = p1.Text.TextMode == "LEFT" and 1 or 0,
        ImageButtonProps = {
            Selectable = false
        }
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1,
            DominantAxis = "Height",
            AspectType = DeviceUtil.isSmallScreen() and "FitWithinMaxSize" or "ScaleWithParentSize"
        })
    })
    t3[v12 + 3] = src.createElement("TextLabel", {
        AutomaticSize = "X",
        SizeConstraint = "RelativeYY",
        TextScaled = true,
        BackgroundTransparency = 1,
        TextTransparency = 0,
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Text = p1.Text.Text,
        TextColor3 = ColorUtil.WHITE,
        TextXAlignment = Enum.TextXAlignment.Left,
        FontFace = Font.fromName("Roboto", if p1.Text.Bold then Enum.FontWeight.Bold else Enum.FontWeight.Regular),
        LayoutOrder = p1.Text.TextMode == "LEFT" and 0 or 1,
        ZIndex = t1.ZIndex
    })

    return src.createElement("ImageButton", t2, t3)
end

return {
    RoundTextButton = src2.new(src)(v1)
}
