-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, ShineEffect, ShineEffectVariation = out.ColorUtil, out.DeviceUtil, out.ShineEffect, out.ShineEffectVariation
local UIUtil = out.UIUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local AchievementUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-util").AchievementUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local AchievementIcon = RuntimeLib.import(script, script.Parent, "achievement-icon").AchievementIcon

local function v1(p1, p2) -- line: 15
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), ShineEffect (copy), ShineEffectVariation (copy), UIUtil (copy), src (copy), TweenService (copy), AchievementUtil (copy), BedwarsImageId (copy), AchievementIcon (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = AchievementUtil.getMeta(p1.Id)
    local v3 = src.createRef()
    local v4 = src.createRef()
    local v5 = src.createRef()
    local v6 = src.createRef()

    useEffect(function() -- line: 23
        -- upvalues: v3 (copy), v4 (copy), v5 (copy), v6 (copy), DeviceUtil (copy), UIUtil (copy), TweenService (copy)
        local v7 = v3:getValue()
        local v8 = v4:getValue()
        local v9 = v5:getValue()
        local v10 = v6:getValue()

        local function v11() -- line: 30
            -- upvalues: v7 (copy), v8 (copy), v9 (copy), v10 (copy), DeviceUtil (copy), UIUtil (copy), TweenService (copy)
            UIUtil:setContainerTransparency(v7, 1, {
                durationTillCleanUp = 0.01,
                onSetTweenInfo = TweenInfo.new(0),
                onCleanUpTweenInfo = TweenInfo.new(0.1)
            })
            TweenService:Create(v7, TweenInfo.new(0.1), {
                Position = UDim2.new(0.5, 0, 0, DeviceUtil.isSmallScreen() and 15 or 30)
            }):Play()
            TweenService:Create(v8, TweenInfo.new(0.6, Enum.EasingStyle.Back), {
                Size = UDim2.fromScale(1, 1)
            }):Play()
            TweenService:Create(v9, TweenInfo.new(1.2, Enum.EasingStyle.Exponential), {
                Rotation = 420,
                Size = UDim2.fromScale(3, 3)
            }):Play()
            task.delay(0.9, function() -- line: 47
                -- upvalues: v9 (copy), TweenService (copy)
                TweenService:Create(v9, TweenInfo.new(1.5), {
                    ImageTransparency = 1
                }):Play()
            end)
            task.delay(3, function() -- line: 53
                -- upvalues: v7 (copy), UIUtil (copy), TweenService (copy)
                UIUtil:setContainerTransparency(v7, 1, {
                    onSetTweenInfo = TweenInfo.new(0.1)
                })
                TweenService:Create(v7, TweenInfo.new(0.1), {
                    Position = UDim2.new(0.5, 0, 0, 0)
                }):Play()
            end)
            UIUtil:setContainerTransparency(v10, 1, {
                durationTillCleanUp = 0.01,
                onSetTweenInfo = TweenInfo.new(0),
                onCleanUpTweenInfo = TweenInfo.new(0.1)
            })
            task.delay(0.5, function() -- line: 67
                -- upvalues: v10 (copy), UIUtil (copy)
                UIUtil:setContainerTransparency(v10, 1, {
                    onSetTweenInfo = TweenInfo.new(0.1, Enum.EasingStyle.Sine)
                })
            end)
            task.delay(2, function() -- line: 72
                -- upvalues: v10 (copy)
                v10:Destroy()
            end)
        end

        if DeviceUtil.isHoarceKat() then
            task.delay(0, function() -- line: 77
                -- upvalues: v11 (copy)
                return v11()
            end)
        else
            v11()
        end
    end)

    local t2 = {
        DisplayOrder = 9999,
        ResetOnSpawn = false,
        IgnoreGuiInset = true
    }
    local t3 = {}
    local v13 = #t3
    local t4 = {
        [src.Ref] = v3,
        Size = UDim2.fromScale(1, 0.2),
        Position = UDim2.new(0.5, 0, 0, 0),
        AnchorPoint = Vector2.new(0.5, 0),
        BackgroundColor3 = ColorUtil.WHITE,
        BorderSizePixel = 0
    }
    local t5 = {
        src.createElement("UIGradient", {
            Rotation = 0,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 150, 105)),
                ColorSequenceKeypoint.new(0.2, Color3.fromRGB(255, 150, 105)),
                ColorSequenceKeypoint.new(0.5, Color3.fromRGB(228, 175, 0)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 119, 91))
            })
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 20)
        }),
        src.createElement("UIStroke", {
            Thickness = 2,
            Color = ColorUtil.WHITE
        })
    }
    local v14 = #t5
    local _math = math
    local goal = v2.goal

    if goal ~= nil then
        goal = goal.value
    end

    if goal == nil then
        goal = 0
    end

    local v15 = #v2.description(goal) * 10 + 100
    local t6 = {
        AspectRatio = _math.max(v15, 340) / 70
    }

    t5[v14 + 1] = src.createElement("UIAspectRatioConstraint", t6)
    t5[v14 + 2] = src.createElement("UISizeConstraint", {
        MaxSize = Vector2.new(1e999, DeviceUtil.isSmallScreen() and 35 or 70)
    })
    t5[v14 + 3] = src.createElement("Frame", {
        [src.Ref] = v6,
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundTransparency = 1,
        ClipsDescendants = true
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 20)
        }),
        src.createElement(ShineEffect, {
            Speed = 2,
            Loop = false,
            DelayTime = DeviceUtil.isHoarceKat() and 1 or 0,
            Variation = ShineEffectVariation.solid
        })
    })

    local t10 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1)
    }
    local t11 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        AchievementImage = src.createElement("Frame", {
            LayoutOrder = 0,
            BackgroundTransparency = 1,
            Size = UDim2.new(0, DeviceUtil.isSmallScreen() and 40 or 80, 1, 0)
        }, {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0, 2),
                PaddingBottom = UDim.new(0, 2),
                PaddingLeft = UDim.new(0, 5),
                PaddingRight = UDim.new(0, 0)
            }),
            AchievementIconWrapper = src.createElement("Frame", {
                [src.Ref] = v4,
                Size = UDim2.fromScale(2.5, 2.5),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundTransparency = 1,
                ZIndex = 2
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                }),
                src.createElement(AchievementIcon, {
                    Simple = true,
                    Darkened = false,
                    Id = p1.Id
                })
            }),
            AchievementGlow = src.createElement("ImageLabel", {
                [src.Ref] = v5,
                Size = UDim2.fromScale(0, 0),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Image = BedwarsImageId.ACHIEVEMENT_GLOW,
                ScaleType = Enum.ScaleType.Fit,
                BackgroundTransparency = 1,
                ZIndex = 1
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            })
        })
    }
    local _ = #t11
    local t14 = {
        Size = UDim2.fromScale(1, 1) - UDim2.fromOffset(DeviceUtil.isSmallScreen() and 35 or 70, 0),
        LayoutOrder = 1,
        BackgroundTransparency = 1
    }
    local t15 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, DeviceUtil.isSmallScreen() and 5 or 10)
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, DeviceUtil.isSmallScreen() and 5 or 15),
            PaddingBottom = UDim.new(0, DeviceUtil.isSmallScreen() and 5 or 15),
            PaddingLeft = UDim.new(0, 0),
            PaddingRight = UDim.new(0, DeviceUtil.isSmallScreen() and 10 or 15)
        }),
        AchievementUnlocked = src.createElement("TextLabel", {
            Text = "ACHIEVEMENT UNLOCKED!",
            TextScaled = true,
            LayoutOrder = 0,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0.45),
            FontFace = Font.fromName("RobotoMono", Enum.FontWeight.Bold),
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UIStroke", {
                Transparency = 0.8,
                Thickness = 1,
                Color = Color3.fromRGB(64, 220, 255)
            })
        })
    }
    local _ = #t15
    local t18 = {
        Size = UDim2.fromScale(1, 0.55)
    }
    local goal2 = v2.goal

    if goal2 ~= nil then
        goal2 = goal2.value
    end

    if goal2 == nil then
        goal2 = 0
    end

    t18.Text = v2.description(goal2)
    t18.Font = Enum.Font.LuckiestGuy
    t18.TextScaled = true
    t18.TextColor3 = ColorUtil.WHITE
    t18.LayoutOrder = 1
    t18.BackgroundTransparency = 1
    t15.AchievementDesc = src.createElement("TextLabel", t18, {
        src.createElement("UIStroke", {
            Thickness = 1,
            Color = Color3.fromRGB(0, 151, 138)
        })
    })
    t11.AchievementText = src.createElement("Frame", t14, t15)
    t5.AchievementContainer = src.createElement("Frame", t10, t11)
    t3[v13 + 1] = src.createElement("Frame", t4, t5)

    return src.createFragment({
        AchievementNotification = src.createElement("ScreenGui", t2, t3)
    })
end

return {
    AchievementNotification = src2.new(src)(v1)
}
