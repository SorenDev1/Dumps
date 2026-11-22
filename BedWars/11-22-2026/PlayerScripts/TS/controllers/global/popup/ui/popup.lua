-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, ColorUtil, Countdown, DarkBackground = out.Button, out.ColorUtil, out.Countdown, out.DarkBackground
local DeviceUtil, Padding, ScaleComponent, SlideIn = out.DeviceUtil, out.Padding, out.ScaleComponent, out.SlideIn
local AudioManager = out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local RewardList = RuntimeLib.import(script, script.Parent.Parent.Parent, "reward", "ui", "reward-list").RewardList

local function v1(p1, p2) -- line: 20
    -- upvalues: Flamework (copy), Button (copy), ColorUtil (copy), Countdown (copy), DarkBackground (copy), DeviceUtil (copy), Padding (copy), ScaleComponent (copy), SlideIn (copy), AudioManager (copy), src (copy), GameSound (copy), Theme (copy), RewardList (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = UDim2.fromOffset(620, 300)

    useEffect(function() -- line: 24
        -- upvalues: AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_OPEN_2)

        return function() -- line: 26
            -- upvalues: AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLOSE_2)
        end
    end, {})

    local t1 = {
        DisplayOrder = 20,
        ResetOnSpawn = false,
        IgnoreGuiInset = DeviceUtil.isSmallScreen()
    }
    local t2 = {
        src.createElement(DarkBackground, {
            AppId = p1.AppId,
            ImageButtonProps = {
                ZIndex = 0
            }
        })
    }
    local v3 = #t2
    local t3 = {}
    local _ = #t3
    local t4 = {
        AutomaticSize = "Y",
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Modal = true,
        Size = UDim2.new(0, v2.X.Offset, 0, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundColor3 = Color3.fromHex("#333333")
    }
    local t5 = {
        src.createElement(ScaleComponent, {
            PowerRelationshipPastMaximum = 0.6,
            MaximumSize = Vector2.new(v2.X.Offset * 1.2, v2.Y.Offset * 1.2),
            ScreenPadding = Vector2.new(30, 30)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 10)
        }),
        src.createElement(Padding, {
            Padding = UDim.new(0, 28)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 16)
        }),
        Title = src.createElement("TextLabel", {
            TextSize = 22,
            Font = "Roboto",
            RichText = true,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.2),
            Text = "<b>" .. string.upper(p1.title) .. "</b>",
            TextColor3 = ColorUtil.WHITE
        }),
        Message = src.createElement("TextLabel", {
            AutomaticSize = "Y",
            TextSize = 18,
            Font = "Roboto",
            TextWrap = true,
            RichText = true,
            TextTransparency = 0.2,
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0),
            Text = p1.message,
            TextColor3 = ColorUtil.WHITE
        })
    }
    local v4 = #t5
    local v5 = p1.reward and src.createElement(RewardList, {
        Rewards = p1.reward,
        FrameProps = {
            LayoutOrder = 3,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y
        }
    })

    if v5 then
        t5[v4 + 1] = v5
    end

    local v6 = #t5
    local v7 = p1.countdown and src.createElement(Countdown, {
        EndTime = p1.countdown.endTime,
        PreText = p1.countdown.preText,
        PostText = p1.countdown.postText,
        CountdownConfig = {
            days = true,
            hours = true,
            minutes = true,
            seconds = true
        },
        TextLabel = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            RichText = true,
            TextScaled = true,
            LayoutOrder = 3,
            Size = UDim2.new(1, 0, 0, 22),
            TextXAlignment = Enum.TextXAlignment.Center,
            Font = Enum.Font.RobotoMono,
            TextColor3 = Color3.fromRGB(255, 255, 255)
        }
    })

    if v7 then
        t5[v6 + 1] = v7
    end

    local _ = #t5
    local t6 = {
        Size = UDim2.new(0.8, 0, 0, 45)
    }
    local buttonText = p1.buttonText

    if buttonText ~= nil then
        buttonText = string.upper(buttonText)
    end

    if buttonText == nil then
        buttonText = "OK"
    end

    t6.Text = "<b>" .. buttonText .. "</b>"

    t6.OnClick = function() -- line: 150
        -- upvalues: p1 (copy), Flamework (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p1.AppId)
    end

    t6.BackgroundColor3 = Theme.mcGreen
    t6.AutoButtonColor = true
    t6.LayoutOrder = 3
    t5.Confirmation = src.createElement(Button, t6)
    t3.Popup = src.createElement("ImageButton", t4, t5)
    t2[v3 + 1] = src.createElement(SlideIn, {}, t3)

    return src.createFragment({
        PopupGui = src.createElement("ScreenGui", t1, t2)
    })
end

local v8 = src2.new(src)(v1)

return {
    Popup = src3.connect(function(_, p4) -- line: 164
        local t7 = {}

        for v9, v10 in p4 do
            t7[v9] = v10
        end

        return t7
    end)(v8)
}
