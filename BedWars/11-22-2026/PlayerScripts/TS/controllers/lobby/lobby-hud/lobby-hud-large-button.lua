-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, DeviceUtil, Empty = out.AutoSizedText, out.ColorUtil, out.DeviceUtil, out.Empty
local Padding, AudioManager, TooltipContainer = out.Padding, out.AudioManager, out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 15
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), Padding (copy), AudioManager (copy), TooltipContainer (copy), src (copy), GameSound (copy), Theme (copy)
    local _ = p2.useState
    local FrameProps = p1.FrameProps

    if FrameProps ~= nil then
        FrameProps = FrameProps.BackgroundColor3
    end

    if FrameProps == nil then
        FrameProps = Theme.backgroundPrimary
    end

    local v2 = if DeviceUtil.isSmallScreen() then UDim2.fromOffset(70, 70) else UDim2.fromOffset(80, 80)
    local Vertical = Enum.FillDirection.Vertical
    local v3 = UDim.new(0.1, 0)
    local Center = Enum.HorizontalAlignment.Center
    local v4 = UDim2.fromScale(0.8, 0.5)
    local v5 = UDim2.fromScale(1, 0.2)
    local t1 = {
        BorderSizePixel = 0,
        Size = v2,
        BackgroundColor3 = ColorUtil.WHITE,
        Image = p1.BackgroundImage,
        ScaleType = Enum.ScaleType.Crop,
        BackgroundTransparency = p1.RemoveBackgroundColoring and 1 or 0
    }
    local FrameProps2 = p1.FrameProps

    if FrameProps2 then
        for v6, v7 in FrameProps2 do
            t1[v6] = v7
        end
    end

    t1[src.Event.Activated] = function() -- line: 47
        -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_CLICK_2)
        p1.OnClick()
    end

    local t2 = {
        src.createElement(TooltipContainer, {}, {
            src.createElement(AutoSizedText, {
                TextSize = 16,
                Text = p1.Text,
                Font = Enum.Font.SourceSansBold,
                Limits = Vector2.new(300, 60)
            })
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.1, 0)
        })
    }
    local v8 = #t2
    local v9 = not p1.RemoveBackgroundColoring

    v9 = v9 and src.createElement("UIGradient", {
        Rotation = 90,
        Color = p1.BackgroundGradient or ColorSequence.new(FrameProps, Color3.fromRGB(76, 78, 132))
    })

    if v9 then
        t2[v8 + 1] = v9
    end

    local v10 = #t2
    local t4 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1)
    }
    local t5 = {
        src.createElement("UIListLayout", {
            VerticalAlignment = "Center",
            FillDirection = Vertical,
            HorizontalAlignment = Center,
            Padding = v3
        })
    }
    local v11 = #t5
    local t6 = {
        SizeConstraint = "RelativeYY",
        ScaleType = "Fit",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Image = p1.Icon,
        Size = v4
    }
    local IconProps = p1.IconProps

    if IconProps then
        for v12, v13 in IconProps do
            t6[v12] = v13
        end
    end

    t5[v11 + 1] = src.createElement("ImageLabel", t6, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })

    local t7 = {
        RichText = true,
        Font = "GothamBold",
        BackgroundTransparency = 1,
        Text = "<b>" .. string.upper(p1.Text) .. "</b>",
        Size = v5,
        TextColor3 = ColorUtil.WHITE,
        TextSize = DeviceUtil.isSmallScreen() and 18 or 24
    }
    local TextLabelProps = p1.TextLabelProps

    if TextLabelProps then
        for v14, v15 in TextLabelProps do
            t7[v14] = v15
        end
    end

    t5[v11 + 2] = src.createElement("TextLabel", t7)

    local ButtonPadding = p1.ButtonPadding

    if ButtonPadding == nil then
        ButtonPadding = 8
    end

    local t8 = {
        Padding = UDim.new(0, ButtonPadding)
    }

    t5[v11 + 3] = src.createElement(Padding, t8)
    t2.Container = src.createElement(Empty, t4, t5)

    local v16 = p1[src.Children]

    if v16 then
        for v17, v18 in v16 do
            if type(v17) == "number" then
                t2[v10 + v17] = v18
            else
                t2[v17] = v18
            end
        end
    end

    return src.createFragment({
        ["LobbyHudSideButton_" .. p1.Text] = src.createElement("ImageButton", t1, t2)
    })
end

return {
    LobbyHudLargeButton = src2.new(src)(v1)
}
