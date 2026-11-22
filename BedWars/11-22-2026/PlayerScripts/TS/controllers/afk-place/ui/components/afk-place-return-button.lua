-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, Padding, AudioManager = out.ColorUtil, out.Empty, out.Padding, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local AfkPlaceUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "afk-area", "afk-place", "afk-place-utils").AfkPlaceUtils
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 14
    -- upvalues: ColorUtil (copy), Empty (copy), Padding (copy), AudioManager (copy), src (copy), TweenService (copy), AfkPlaceUtils (copy), GameSound (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(true)
    local v4 = src.createRef()
    local v5 = src.createRef()

    useEffect(function() -- line: 20
        -- upvalues: p1 (copy), v3 (copy), v4 (copy), v5 (copy), TweenService (copy), AfkPlaceUtils (copy)
        local v6 = v4:getValue()
        local v7 = v5:getValue()

        if not (p1.ReturnButtonPressed and v6 and v7) then
            return
        end

        v3(false)
        TweenService:Create(v6, TweenInfo.new(AfkPlaceUtils.Tween.textTransitionTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            Transparency = 1
        }):Play()
        TweenService:Create(v7, TweenInfo.new(AfkPlaceUtils.Tween.textTransitionTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            TextTransparency = 1,
            TextStrokeTransparency = 1
        }):Play()
    end, {
        p1.ReturnButtonPressed,
        v2
    })

    local t1 = {
        [src.Ref] = v4,
        AnchorPoint = Vector2.new(0.5, 0),
        Size = UDim2.fromScale(0.2, 0.1),
        Position = UDim2.fromScale(0.85, 0.85),
        BackgroundColor3 = Theme.backgroundPrimary,
        BorderSizePixel = 0,
        Active = v2,
        [src.Event.Activated] = function() -- line: 44
            -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLICK_2)
            p1.OnClick()
        end,
        ZIndex = 2
    }
    local t2 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        })
    }
    local _ = #t2
    local t3 = {
        ZIndex = 2,
        Size = UDim2.fromScale(1, 1)
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0, 3)
        }),
        src.createElement(Padding, {
            Padding = {
                Vertical = 6,
                Horizontal = 4
            }
        })
    }
    local v8 = #t4
    local v9 = p1.Icon ~= nil and src.createElement("ImageLabel", {
        SizeConstraint = "RelativeYY",
        ScaleType = "Fit",
        BackgroundTransparency = 1,
        ZIndex = 2,
        Image = p1.Icon,
        Size = UDim2.fromScale(1, 0.8)
    })

    if v9 then
        t4[v8 + 1] = v9
    end

    t4[#t4 + 1] = src.createElement("TextLabel", {
        [src.Ref] = v5,
        Text = string.upper(p1.Text),
        Size = UDim2.fromScale(0.7, 0.7),
        FontFace = Font.fromName(AfkPlaceUtils.Theme.font.Name, Enum.FontWeight.Bold),
        TextColor3 = ColorUtil.WHITE,
        TextScaled = true,
        TextYAlignment = "Center",
        Font = AfkPlaceUtils.Theme.font,
        TextStrokeTransparency = 1,
        TextSize = 14,
        BackgroundTransparency = 1,
        ZIndex = 2
    })
    t2.Content = src.createElement(Empty, t3, t4)

    return src.createFragment({
        LobbyButton = src.createElement("ImageButton", t1, t2)
    })
end

return {
    AfkPlaceReturnButton = src2.new(src)(v1)
}
