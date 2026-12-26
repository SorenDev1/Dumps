-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DarkBackground, ImageId, SlideIn = out.ColorUtil, out.DarkBackground, out.ImageId, out.SlideIn
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local AfkPlaceUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "afk-area", "afk-place", "afk-place-utils").AfkPlaceUtils
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(_, p2) -- line: 14
    -- upvalues: ColorUtil (copy), DarkBackground (copy), ImageId (copy), SlideIn (copy), src (copy), TweenService (copy), AfkPlaceUtils (copy), Theme (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()
    local v3 = src.createRef()
    local v4, v5, v6

    useEffect(function() -- line: 22
        -- upvalues: v2 (copy), v3 (copy), v4 (ref), v5 (ref), v6 (ref)
        local v7 = false
        local v8 = v2:getValue()
        local v9 = v3:getValue()

        task.delay(0.9, function() -- line: 27
            -- upvalues: v7 (ref), v8 (copy), v9 (copy), v4 (ref), v5 (ref), v6 (ref)
            if v7 then
                return
            end

            v4(v8)
            v5(v8)
            v6(v9)
        end)

        return function() -- line: 34
            -- upvalues: v7 (ref)
            v7 = true
        end
    end, {})

    v4 = function(p3) -- line: 38
        -- upvalues: TweenService (copy), AfkPlaceUtils (copy)
        if not p3 then
            return nil
        end

        TweenService:Create(p3, TweenInfo.new(AfkPlaceUtils.Tween.textFadeInTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            ImageTransparency = 0
        }):Play()
    end

    v6 = function(p4) -- line: 47
        -- upvalues: TweenService (copy), AfkPlaceUtils (copy)
        if not p4 then
            return nil
        end

        TweenService:Create(p4, TweenInfo.new(AfkPlaceUtils.Tween.textFadeInTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            TextTransparency = 0
        }):Play()
    end

    v5 = function(p5) -- line: 56
        -- upvalues: TweenService (copy)
        if not p5 then
            return nil
        end

        TweenService:Create(p5, TweenInfo.new(4, Enum.EasingStyle.Linear, Enum.EasingDirection.In, -1), {
            Rotation = 360
        }):Play()
    end

    return src.createElement("ScreenGui", {
        DisplayOrder = 100,
        IgnoreGuiInset = true
    }, {
        src.createElement(DarkBackground, {
            AppId = "LoadingPlaceDarkBackground",
            DisableCloseOnClick = true,
            BackgroundTransparency = 1
        }),
        src.createElement(SlideIn, {
            TweenInfo = TweenInfo.new(0.4, Enum.EasingStyle.Sine, Enum.EasingDirection.In),
            StartPosition = UDim2.fromScale(0, 1)
        }, {
            LoadingScreenBackground = src.createElement("ImageLabel", {
                ImageTransparency = 0,
                BorderSizePixel = 0,
                BackgroundTransparency = 0,
                LayoutOrder = 5,
                ZIndex = 2,
                Position = UDim2.fromScale(0, 0),
                Size = UDim2.fromScale(1, 1),
                ScaleType = Enum.ScaleType.Fit,
                BackgroundColor3 = Theme.backgroundSecondary
            })
        }),
        src.createElement("TextLabel", {
            [src.Ref] = v3,
            Text = "<b>Teleporting to BedWars Tutorial</b>",
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.fromScale(0.5, 0.62),
            Size = AfkPlaceUtils.Theme.headingThreeSize,
            TextColor3 = ColorUtil.WHITE,
            RichText = true,
            TextScaled = true,
            TextStrokeTransparency = 1,
            TextTransparency = 1,
            TextYAlignment = "Center",
            Font = AfkPlaceUtils.Theme.font,
            BackgroundTransparency = 1,
            ZIndex = 7
        }),
        src.createElement("ImageLabel", {
            [src.Ref] = v2,
            Image = ImageId.LOADING_SPINNER,
            BackgroundTransparency = 1,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromScale(0.15, 0.15),
            ImageTransparency = 1,
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
            ZIndex = 8
        })
    })
end

local v10 = src3.new(src)(v1)

return {
    TutorialLoadingScreen = src2.connect(function(_, p7) -- line: 120
        local t1 = {}

        for v11, v12 in p7 do
            t1[v11] = v12
        end

        return t1
    end)(v10)
}
