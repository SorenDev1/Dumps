-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, Padding = out.ColorUtil, out.Empty, out.Padding
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 11
    -- upvalues: ColorUtil (copy), Empty (copy), Padding (copy), src (copy), TweenService (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(false)
    local v4, v5 = useState(false)
    local v6 = useState(src.createRef())
    local v7, v8 = useState(true)

    useEffect(function() -- line: 18
        -- upvalues: p1 (copy), v4 (copy), v5 (copy)
        if v4 ~= (string.lower(p1.ActivePage) == string.lower(p1.Page)) then
            v5(string.lower(p1.ActivePage) == string.lower(p1.Page))
        end
    end, { p1.ActivePage })
    useEffect(function() -- line: 24
        -- upvalues: v2 (copy), v4 (copy), v6 (copy), v7 (copy), v8 (copy), TweenService (copy)
        if v7 then
            return nil
        end

        local v11 = v6:getValue()

        if not v11 or v4 then
            return nil
        end

        if v2 then
            TweenService:Create(v11, TweenInfo.new(0.25), {
                BackgroundTransparency = 0.75
            }):Play()
        else
            TweenService:Create(v11, TweenInfo.new(0.25), {
                BackgroundTransparency = v4 and 0.5 or 1
            }):Play()
        end

        v8(false)
    end, { v2 })

    local t2 = {
        Selectable = true,
        AutoButtonColor = false,
        Size = UDim2.new(0, 70, 1, 0),
        BackgroundColor3 = ColorUtil.BLACK
    }
    local InActiveBackgroundTransparency

    if v4 then
        InActiveBackgroundTransparency = 0.5
    else
        InActiveBackgroundTransparency = p1.InActiveBackgroundTransparency

        if InActiveBackgroundTransparency == nil then
            InActiveBackgroundTransparency = 1
        end
    end

    t2.BackgroundTransparency = InActiveBackgroundTransparency
    t2.BorderSizePixel = 0

    t2[src.Event.Activated] = function() -- line: 64
        -- upvalues: p1 (copy)
        p1.OnClick()
    end

    t2[src.Event.MouseEnter] = function() -- line: 67
        -- upvalues: v3 (copy)
        v3(true)
    end

    t2[src.Event.MouseLeave] = function() -- line: 70
        -- upvalues: v3 (copy)
        v3(false)
    end

    t2[src.Ref] = v6

    local ImageButtonProps = p1.ImageButtonProps

    if ImageButtonProps then
        for v13, v14 in ImageButtonProps do
            t2[v13] = v14
        end
    end

    local t3 = {}
    local _ = #t3
    local t4 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t5 = {
        src.createElement(Padding, {
            Padding = {
                Top = 8,
                Bottom = 6,
                Left = 4,
                Right = 4
            }
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0, 0.1)
        })
    }
    local v15 = #t5
    local v16 = p1.Icon ~= nil and src.createElement("ImageLabel", {
        ScaleType = "Fit",
        SizeConstraint = "RelativeYY",
        ImageTransparency = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0.4),
        Image = p1.Icon,
        ImageColor3 = p1.ThemeColor or Theme.textPrimary
    })

    if v16 then
        t5[v15 + 1] = v16
    end

    local v17 = #t5
    local _UDim2 = UDim2
    local Icon = p1.Icon
    local t7 = {
        Size = _UDim2.fromScale(0.9, (Icon == "" or not Icon) and 0.55 or 0.5),
        Text = p1.Text,
        TextColor3 = p1.ThemeColor or Theme.textPrimary,
        TextScaled = true,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        TextTransparency = 0,
        TextXAlignment = "Center",
        BackgroundTransparency = 1
    }

    t5[v17 + 1] = src.createElement("TextLabel", t7, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 18
        })
    })

    local v18 = p1.SubText ~= nil

    if v18 then
        local _UDim2 = UDim2
        local Icon = p1.Icon
        local t8 = {
            Size = _UDim2.fromScale(0.9, if Icon == "" then 0.45 elseif Icon then 0.3 else 0.45),
            Text = p1.SubText,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextScaled = true,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.SemiBold),
            TextTransparency = 0.3,
            TextXAlignment = "Center",
            BackgroundTransparency = 1
        }

        v18 = src.createElement("TextLabel", t8, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 18
            })
        })
    end

    if v18 then
        t5[v17 + 2] = v18
    end

    t3.ButtonContent = src.createElement(Empty, t4, t5)
    t3.BottomBorder = src.createElement("Frame", {
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 2),
        Position = UDim2.fromScale(0, 1),
        AnchorPoint = Vector2.new(0, 1),
        BackgroundColor3 = p1.ThemeColor or Theme.textPrimary,
        Transparency = v4 and 0 or 1
    })

    return src.createElement("ImageButton", t2, t3)
end

return {
    EventAppNavlink = src2.new(src)(v1)
}
