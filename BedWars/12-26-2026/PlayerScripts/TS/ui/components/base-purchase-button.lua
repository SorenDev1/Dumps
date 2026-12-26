-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, ColorUtil, DeviceUtil, Empty = out.Button, out.ColorUtil, out.DeviceUtil, out.Empty
local GetUIScaleAncestors, ImageId, ShineEffect = out.GetUIScaleAncestors, out.ImageId, out.ShineEffect
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 13
    -- upvalues: Button (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), GetUIScaleAncestors (copy), ImageId (copy), ShineEffect (copy), src (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(0)
    local TextPositionScaleShift = p1.TextPositionScaleShift

    if TextPositionScaleShift == nil then
        TextPositionScaleShift = 0
    end

    local v4, v5 = useState(TextPositionScaleShift)
    local v6 = src.createRef()

    useEffect(function() -- line: 23
        -- upvalues: v5 (copy), v6 (copy), GetUIScaleAncestors (copy)
        local v7 = v6:getValue()

        if v7 and #GetUIScaleAncestors(v7) ~= 0 then
            v5(0.05)
        end
    end, {})
    useEffect(function() -- line: 32
        -- upvalues: p1 (copy), v3 (copy)
        v3(p1.Price)
    end, { p1.Price })

    local t1 = {
        Selectable = true,
        AutoButtonColor = true,
        AnchorPoint = p1.AnchorPoint or Vector2.new(0, 0),
        Position = p1.Position or UDim2.fromScale(0, 0),
        Size = p1.Size or UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        OnClick = function() -- OnClick | line: 40
            -- upvalues: p1 (copy)
            p1.OnClick()
        end
    }
    local LayoutOrder = p1.LayoutOrder

    t1.LayoutOrder = if LayoutOrder == nil then 4 else LayoutOrder
    t1.CornerRadius = UDim.new(0, 3)

    local ZIndex = p1.ZIndex

    if ZIndex == nil then
        ZIndex = 1
    end

    t1.ZIndex = ZIndex + 1

    local ButtonProps = p1.ButtonProps

    if ButtonProps then
        for v8, v9 in ButtonProps do
            t1[v8] = v9
        end
    end

    t1.GamepadShouldAutoSelect = p1.GamepadShouldAutoSelect
    t1[src.Ref] = v6

    local v10 = not p1.IgnoreAspectRatio

    if v10 then
        local AspectRatio = p1.AspectRatio

        if AspectRatio == nil then
            AspectRatio = 3.1666666666666665
        end

        local t2 = {
            AspectRatio = AspectRatio
        }

        v10 = src.createElement("UIAspectRatioConstraint", t2)
    end

    local t3 = {}
    local v11 = #t3

    if v10 then
        t3[v11 + 1] = v10
    end

    local v12 = #t3

    t3[v12 + 1] = src.createElement("UIGradient", {
        Rotation = 90,
        Color = p1.ButtonGradient or ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(48, 206, 92)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(41, 166, 76))
        })
    })

    local t5 = {}
    local ButtonGradient = p1.ButtonGradient

    if ButtonGradient ~= nil then
        ButtonGradient = ButtonGradient.Keypoints[1]
    end

    if ButtonGradient then
        local ButtonGradient = p1.ButtonGradient

        if ButtonGradient ~= nil then
            ButtonGradient = ButtonGradient.Keypoints[1].Value
        end

        t5.Color = ColorUtil.brighten(ButtonGradient, 0.2)
    else
        t5.Color = Color3.fromRGB(105, 242, 143)
    end

    t5.Thickness = DeviceUtil.isSmallScreen() and 1 or 2
    t5.Transparency = 0.7
    t3[v12 + 2] = src.createElement("UIStroke", t5)

    local Effects = p1.Effects

    if Effects ~= nil then
        Effects = Effects.Shine
    end

    if Effects == nil then
        Effects = src.createElement(ShineEffect, {
            Speed = 1
        })
    end

    if type(Effects) == "table" then
        t3[v12 + 3] = Effects
    end

    local v14 = #t3
    local t6 = {
        Size = UDim2.fromScale(1, p1.Discount == nil and 1 or 0.75),
        Position = UDim2.fromScale(v4, 0)
    }
    local ZIndex2 = p1.ZIndex

    if ZIndex2 == nil then
        ZIndex2 = 1
    end

    t6.ZIndex = ZIndex2 + 1

    local v15 = v2 ~= -1

    if v15 then
        local Icon = p1.Icon

        if Icon == nil then
            Icon = ImageId.ROBUX
        end

        local t7 = {}

        t7.Image = Icon
        t7.ImageColor3 = Color3.fromRGB(255, 255, 255)
        t7.BackgroundTransparency = 1
        t7.BorderSizePixel = 0
        t7.Size = UDim2.fromScale(0.6, 0.6)
        t7.ScaleType = "Fit"
        t7.SizeConstraint = "RelativeYY"
        t7.LayoutOrder = 1

        local ZIndex = p1.ZIndex

        if ZIndex == nil then
            ZIndex = 1
        end

        t7.ZIndex = ZIndex + 1
        v15 = src.createElement("ImageLabel", t7)
    end

    local t8 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            Padding = UDim.new(0.04, 0)
        })
    }
    local v16 = #t8

    if v15 then
        t8[v16 + 1] = v15
    end

    local v17 = #t8
    local t9 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        TextScaled = true,
        AutoLocalize = false,
        LayoutOrder = 2,
        Text = tostring(if v2 == -1 then "FREE" else v2),
        Size = if v2 == -1 then UDim2.fromScale(1, 0.65) else UDim2.fromScale(0, 0.65),
        AutomaticSize = if v2 == -1 then Enum.AutomaticSize.None else Enum.AutomaticSize.X,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextXAlignment = if v2 == -1 then Enum.TextXAlignment.Center else Enum.TextXAlignment.Left,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    }
    local ZIndex3 = p1.ZIndex

    if ZIndex3 == nil then
        ZIndex3 = 1
    end

    t9.ZIndex = ZIndex3 + 1
    t8[v17 + 1] = src.createElement("TextLabel", t9)

    local v19 = p1[src.Children]

    if v19 then
        for v20, v21 in v19 do
            if type(v20) == "number" then
                t8[v17 + 1 + v20] = v21
            else
                t8[v20] = v21
            end
        end
    end

    t3.Content = src.createElement(Empty, t6, t8)

    local Discount = p1.Discount

    if Discount then
        local t10 = {
            Size = UDim2.fromScale(1, 0.3),
            Position = UDim2.fromScale(0.05 + v4, 0.9),
            AnchorPoint = Vector2.new(0, 1)
        }
        local ZIndex = p1.ZIndex

        if ZIndex == nil then
            ZIndex = 1
        end

        t10.ZIndex = ZIndex + 1

        local t11 = {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                HorizontalAlignment = "Center",
                VerticalAlignment = "Center",
                Padding = UDim.new(0.04, 0)
            })
        }
        local v22 = #t11
        local Icon = p1.Icon

        if Icon == nil then
            Icon = ImageId.ROBUX
        end

        local t12 = {}

        t12.Image = Icon
        t12.ImageColor3 = Color3.fromRGB(255, 71, 71)
        t12.BackgroundTransparency = 1
        t12.BorderSizePixel = 0
        t12.Size = UDim2.fromScale(0.95, 0.95)
        t12.ScaleType = "Fit"
        t12.SizeConstraint = "RelativeYY"
        t12.LayoutOrder = 1

        local ZIndex2 = p1.ZIndex

        if ZIndex2 == nil then
            ZIndex2 = 1
        end

        t12.ZIndex = ZIndex2 + 1
        t11[v22 + 1] = src.createElement("ImageLabel", t12)

        local t13 = {
            AutomaticSize = "X",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextScaled = true,
            RichText = true,
            AutoLocalize = false,
            TextXAlignment = "Left",
            LayoutOrder = 2,
            Text = "<s>" .. tostring(p1.Discount.OriginalPrice) .. "</s>",
            Size = UDim2.fromScale(0, 1),
            TextColor3 = Color3.fromRGB(255, 71, 71),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        }
        local ZIndex3 = p1.ZIndex

        if ZIndex3 == nil then
            ZIndex3 = 1
        end

        t13.ZIndex = ZIndex3 + 1
        t11[v22 + 2] = src.createElement("TextLabel", t13)
        Discount = src.createFragment({
            Discount = src.createElement(Empty, t10, t11)
        })
    end

    if Discount then
        t3[v14 + 1] = Discount
    end

    return src.createElement(Button, t1, t3)
end

return {
    BasePurchaseButton = src2.new(src)(v1)
}
