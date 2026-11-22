-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, SlideIn, AudioManager = out.ColorUtil, out.Empty, out.SlideIn, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local FullScreenMenu = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "full-screen-menu", "full-screen-menu").FullScreenMenu
local FullScreenMenuBackgroundPresets = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "full-screen-menu", "full-screen-menu-background-presets").FullScreenMenuBackgroundPresets
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound

local function v1(p1, p2) -- line: 14
    -- upvalues: ColorUtil (copy), Empty (copy), SlideIn (copy), AudioManager (copy), src (copy), FullScreenMenu (copy), FullScreenMenuBackgroundPresets (copy), GameSound (copy)
    local _ = p2.useState

    p2.useEffect(function() -- line: 17
        -- upvalues: AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_OPEN_2)

        return function() -- line: 19
            -- upvalues: AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLOSE_2)
        end
    end, {})

    local t1 = {}
    local t2 = {}
    local t3 = if p1.OnBack then {
        OnClick = p1.OnBack
    } else {}

    for v2, v3 in t3 do
        t2[v2] = v3
    end

    for v4, v5 in FullScreenMenuBackgroundPresets.BACKGROUND_BLUR_PRESET do
        t2[v4] = v5
    end

    t1.Background = t2
    t1.ExitButton = if p1.OnExit then {
        OnClick = p1.OnExit
    } else nil
    t1.BackButton = if p1.OnBack then {
        OnClick = p1.OnBack
    } else nil
    t1.EnableButtonBackgroundPanel = true

    local t4 = {}
    local v6 = #t4
    local t5 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.025, 0)
        })
    }
    local v7 = #t5
    local t6 = {
        BackgroundTransparency = 0.5,
        Size = UDim2.fromScale(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = ColorUtil.BLACK
    }
    local t7 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.05, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v8 = #t7
    local v9 = p1.Image ~= nil and src.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.3, 0.3),
        Image = p1.Image,
        ScaleType = Enum.ScaleType.Fit
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })

    if v9 then
        t7[v8 + 1] = v9
    end

    local v10 = #t7

    t7[v10 + 1] = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextScaled = true,
        TextTransparency = 0,
        Size = UDim2.fromScale(1, 0.1),
        Text = p1.Title,
        TextColor3 = ColorUtil.WHITE,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 40,
            MinTextSize = 12
        })
    })
    t7[v10 + 2] = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextScaled = true,
        TextTransparency = 0.5,
        Size = UDim2.fromScale(1, 0.2),
        Text = p1.Description,
        TextColor3 = ColorUtil.WHITE,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Top
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 28,
            MinTextSize = 8
        })
    })

    local t8 = {
        Size = UDim2.fromScale(1, 0.1)
    }
    local t9 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.05, 0)
        })
    }
    local v11 = #t9

    for v12, v13 in p1.Buttons do
        t9[v11 + v12] = v13
    end

    t7[v10 + 3] = src.createElement(Empty, t8, t9)
    t5[v7 + 1] = src.createElement("Frame", t6, t7)
    t4[v6 + 1] = src.createElement(SlideIn, {}, t5)

    return src.createElement(FullScreenMenu, t1, t4)
end

local v14 = src2.new(src)(v1)

return {
    PurchaseOptionsScreenApp = src3.connect(function(p3, p4) -- line: 136
        local t10 = {
            store = p3
        }

        for v15, v16 in p4 do
            t10[v15] = v16
        end

        return t10
    end)(v14)
}
