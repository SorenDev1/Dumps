-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty = out.ColorUtil, out.DeviceUtil, out.Empty
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local AfkShopUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "afk-area", "afk-lobby", "afk-shop-utils").AfkShopUtils
local AfkPlaceUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "afk-area", "afk-place", "afk-place-utils").AfkPlaceUtils
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ProgressBarUI = RuntimeLib.import(script, script.Parent, "progress-bar-ui").ProgressBarUI

local function v1(p1, p2) -- line: 15
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), Maid (copy), src (copy), TweenService (copy), AfkShopUtils (copy), AfkPlaceUtils (copy), BedwarsImageId (copy), ProgressBarUI (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local _, v2 = useState(function() -- line: 28
        -- upvalues: p1 (copy)
        return (math.floor(p1.AfkStartTime * 900 / 3600))
    end)
    local _, v4 = useState(p1.AfkCoinStart)
    local _, v5 = useState(p1.BedCoinStart)

    useState(0)
    src.createRef()
    src.createRef()
    src.createRef()
    src.createRef()

    local v6 = src.createRef()
    local v7 = src.createRef()
    local v8 = src.createRef()
    local v9 = src.createRef()

    src.createRef()
    src.createRef()
    src.createRef()
    src.createRef()
    src.createRef()
    src.createRef()
    src.createRef()
    src.createRef()
    src.createRef()
    src.createRef()
    src.createRef()
    src.createRef()
    src.createRef()
    src.createRef()
    src.createRef()
    src.createRef()

    local n1 = 1
    local v10

    if p1.isVip then
        v10 = 1 + AfkPlaceUtils.vipMultiplier
        n1 = v10
    else
        v10 = 1
    end

    if p1.isPremium then
        n1 = v10 + AfkPlaceUtils.premiumMultiplier
    end

    local function v11(p3) -- line: 66
        -- upvalues: TweenService (copy), AfkPlaceUtils (copy)
        if p3 == nil then
            return nil
        end

        TweenService:Create(p3, TweenInfo.new(AfkPlaceUtils.Tween.textTransitionTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            ImageTransparency = 1
        }):Play()
    end

    local function v12(p4, p5) -- line: 75
        -- upvalues: TweenService (copy)
        print(p4)

        if not p4 then
            return nil
        end

        TweenService:Create(p4, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            Size = UDim2.fromScale(p5, 1)
        }):Play()
    end

    local function v13(p6) -- line: 85
        -- upvalues: TweenService (copy), AfkPlaceUtils (copy)
        if p6 == nil then
            return nil
        end

        TweenService:Create(p6, TweenInfo.new(AfkPlaceUtils.Tween.textTransitionTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            TextTransparency = 1,
            TextStrokeTransparency = 1
        }):Play()
    end

    local function v14(p7) -- line: 95
        -- upvalues: TweenService (copy), AfkPlaceUtils (copy)
        if p7 == nil then
            return nil
        end

        TweenService:Create(p7, TweenInfo.new(AfkPlaceUtils.Tween.textTransitionTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            BackgroundTransparency = 1
        }):Play()
    end

    useEffect(function() -- line: 104
        -- upvalues: p1 (copy), v2 (copy), v4 (copy), v5 (copy), n1 (ref), Maid (copy), AfkPlaceUtils (copy)
        local v15 = nil
        local v16, v17
        local v18 = os.time()
        local v19 = os.time() - p1.MountStartTime + p1.AfkStartTime
        local v20 = Maid.new()
        local v21

        v21 = function() -- line: 112
            -- upvalues: v21 (ref), v15 (ref), v16 (ref), v17 (ref), v18 (copy), v19 (ref), p1 (copy), v2 (copy), v4 (copy), v5 (copy), n1 (ref), AfkPlaceUtils (copy)
            v15 = os.time() - v18

            local v23 = v15

            v16 = math.floor(v23 * AfkPlaceUtils.baseExperiencePerHour / 3600)
            v19 = os.time() - p1.MountStartTime + p1.AfkStartTime

            local v25 = v19

            v2((math.floor(v25 * AfkPlaceUtils.baseExperiencePerHour * n1 / 3600)))

            local v27 = v19

            v4((math.floor(v27 * AfkPlaceUtils.baseAfkCoinsPerHour * n1 / 3600)))

            local v29 = v19

            v5((math.floor(v29 * AfkPlaceUtils.baseAfkBedCoinsPerHour * n1 / 3600)))
            v17 = task.delay(1, v21)
        end

        v21()

        return function() -- line: 124
            -- upvalues: v17 (ref), v20 (copy)
            if v17 then
                task.cancel(v17)
            end

            v20:DoCleaning()
        end
    end, {})
    useEffect(function() -- line: 132
        return nil
    end, { p1.ReturnButtonPressed })

    local t1 = {
        Size = p1.Size or UDim2.fromScale(0.8, 0.6)
    }
    local LayoutOrder = p1.LayoutOrder

    t1.LayoutOrder = if LayoutOrder == nil then 5 else LayoutOrder

    local t3 = {
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Vertical,
            Padding = UDim.new(0, DeviceUtil.isSmallScreen() and 4 or 12)
        })
    }
    local _ = #t3
    local t4 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 0,
        LayoutOrder = 5,
        Size = UDim2.fromScale(0.75, 0.45),
        Position = UDim2.fromScale(0, 0.25),
        BackgroundColor3 = Color3.fromRGB(49, 50, 84)
    }
    local t5 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Horizontal
        }),
        src.createElement("Frame", {
            BorderSizePixel = 0,
            LayoutOrder = 0,
            Size = UDim2.fromScale(0.12, 1),
            BackgroundColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 6)
            }),
            src.createElement("UIGradient", {
                Rotation = 90,
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(175, 96, 255))
                }),
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.85),
                    NumberSequenceKeypoint.new(1, 0.6)
                })
            }),
            src.createElement("ImageLabel", {
                Size = UDim2.fromScale(0.7, 0.7),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                SizeConstraint = "RelativeXY",
                ScaleType = "Fit",
                Image = AfkShopUtils.currencyIcon,
                [src.Ref] = v8,
                BackgroundTransparency = 1
            })
        })
    }
    local _ = #t5
    local t6 = {
        LayoutOrder = 1,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.6, 1)
    }
    local t7 = {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0.05, 0),
            PaddingRight = UDim.new(0.05, 0),
            PaddingTop = UDim.new(0.1, 0),
            PaddingBottom = UDim.new(0.1, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalFlex = Enum.UIFlexAlignment.SpaceEvenly,
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        CurrencyName = src.createElement(Empty, {
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.425)
        }, {
            src.createElement("TextLabel", {
                Text = AfkShopUtils.currencyName,
                Size = UDim2.fromScale(0, 1),
                AutomaticSize = Enum.AutomaticSize.X,
                AnchorPoint = Vector2.new(0, 0),
                Position = UDim2.fromScale(0, 0),
                FontFace = Font.fromName(AfkPlaceUtils.Theme.font.Name, Enum.FontWeight.Bold),
                TextScaled = true,
                TextColor3 = ColorUtil.WHITE,
                TextXAlignment = Enum.TextXAlignment.Left,
                LayoutOrder = 0,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                [src.Ref] = v9
            }),
            src.createElement("TextLabel", {
                Text = "(Base: +" .. tostring(AfkPlaceUtils.baseAfkCoinsPerHour) .. "/hr)",
                AnchorPoint = Vector2.new(0, 0),
                Size = UDim2.fromScale(0.25, 0.75),
                Position = UDim2.fromScale(0.37, 0.15),
                FontFace = Font.fromName(AfkPlaceUtils.Theme.font.Name, Enum.FontWeight.Medium),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                AutomaticSize = Enum.AutomaticSize.X,
                TextScaled = true,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextTransparency = 0.5,
                LayoutOrder = 1,
                [src.Ref] = v9
            })
        })
    }
    local _ = #t7
    local t10 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.35)
    }
    local t12 = {
        src.createElement("UIListLayout", {
            VerticalAlignment = "Center",
            HorizontalAlignment = "Left",
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Horizontal
        }),
        src.createElement("TextLabel", {
            [src.Ref] = v7,
            Text = "+" .. tostring((math.round(AfkPlaceUtils.baseAfkCoinsPerHour * n1))) .. "/Hour",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.8),
            Size = UDim2.fromScale(0, 1),
            FontFace = Font.fromName(AfkPlaceUtils.Theme.font.Name, Enum.FontWeight.Bold),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.X,
            TextStrokeTransparency = 1,
            TextScaled = true,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = ColorUtil.WHITE,
            TextTransparency = 0.3,
            LayoutOrder = 1
        })
    }
    local v34 = #t12
    local isVip = p1.isVip

    isVip = isVip and src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        TextSize = 28,
        TextStrokeTransparency = 1,
        TextTransparency = 0.2,
        TextScaled = true,
        SizeConstraint = "RelativeYY",
        LayoutOrder = 2,
        Text = "(+" .. tostring((math.round(AfkPlaceUtils.baseAfkCoinsPerHour * AfkPlaceUtils.vipMultiplier))) .. " VIP)",
        Size = UDim2.fromScale(0, 0.75),
        FontFace = Font.fromName(AfkPlaceUtils.Theme.font.Name, Enum.FontWeight.Regular),
        AutomaticSize = Enum.AutomaticSize.X,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Bottom,
        TextColor3 = Color3.fromRGB(48, 255, 8)
    })

    if isVip then
        t12[v34 + 1] = isVip
    end

    local v37 = #t12
    local isPremium = p1.isPremium

    isPremium = isPremium and src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        TextSize = 28,
        TextStrokeTransparency = 1,
        TextTransparency = 0.2,
        TextScaled = true,
        SizeConstraint = "RelativeYY",
        LayoutOrder = 2,
        Text = "(+" .. tostring((math.round(AfkPlaceUtils.baseAfkCoinsPerHour * AfkPlaceUtils.vipMultiplier))) .. " Roblox Plus)",
        Size = UDim2.fromScale(0, 0.75),
        FontFace = Font.fromName(AfkPlaceUtils.Theme.font.Name, Enum.FontWeight.Regular),
        AutomaticSize = Enum.AutomaticSize.X,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Bottom,
        TextColor3 = Color3.fromRGB(255, 247, 100)
    })

    if isPremium then
        t12[v37 + 1] = isPremium
    end

    t7.ActualRate = src.createElement("Frame", t10, t12)
    t5.MiddleComponent = src.createElement("Frame", t6, t7)
    t5.AfkAmountPill = src.createElement("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(0.28, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundColor3 = ColorUtil.BLACK,
        BackgroundTransparency = 0.55,
        BorderSizePixel = 0,
        [src.Ref] = v6,
        LayoutOrder = 2
    }, {
        src.createElement(ProgressBarUI, {
            startTime = p1.AfkStartTime,
            mountStartTime = p1.MountStartTime,
            multiplier = n1,
            image = AfkShopUtils.currencyIcon,
            rate = AfkPlaceUtils.baseAfkCoinsPerHour,
            isVip = p1.isVip,
            isPremium = p1.isPremium,
            startAmount = p1.AfkCoinStart
        })
    })
    t3.AfkCurrencyContainer = src.createElement("Frame", t4, t5)

    local t15 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 0,
        LayoutOrder = 5,
        Size = UDim2.fromScale(0.75, 0.45),
        Position = UDim2.fromScale(0, 0.25),
        BackgroundColor3 = Color3.fromRGB(49, 50, 84)
    }
    local t16 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Horizontal
        }),
        src.createElement("Frame", {
            BorderSizePixel = 0,
            LayoutOrder = 0,
            Size = UDim2.fromScale(0.12, 1),
            BackgroundColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 6)
            }),
            src.createElement("UIGradient", {
                Rotation = 90,
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 104))
                }),
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.85),
                    NumberSequenceKeypoint.new(1, 0.6)
                })
            }),
            src.createElement("ImageLabel", {
                Size = UDim2.fromScale(0.6, 0.6),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                SizeConstraint = "RelativeXY",
                ScaleType = "Fit",
                Image = BedwarsImageId.BED_COIN_ICON,
                [src.Ref] = v8,
                BackgroundTransparency = 1
            })
        })
    }
    local _ = #t16
    local t17 = {
        LayoutOrder = 1,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.6, 1)
    }
    local t18 = {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0.05, 0),
            PaddingRight = UDim.new(0.05, 0),
            PaddingTop = UDim.new(0.1, 0),
            PaddingBottom = UDim.new(0.1, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalFlex = Enum.UIFlexAlignment.SpaceEvenly,
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        BedcoinCurrencyName = src.createElement("Frame", {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0.425)
        }, {
            src.createElement("TextLabel", {
                Text = "Bed Coins",
                TextScaled = true,
                LayoutOrder = 0,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(0, 1),
                AutomaticSize = Enum.AutomaticSize.X,
                AnchorPoint = Vector2.new(0, 0),
                Position = UDim2.fromScale(0, 0),
                FontFace = Font.fromName(AfkPlaceUtils.Theme.font.Name, Enum.FontWeight.Bold),
                TextColor3 = ColorUtil.WHITE,
                TextXAlignment = Enum.TextXAlignment.Left
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                TextScaled = true,
                TextTransparency = 0.5,
                LayoutOrder = 1,
                Text = "(Base: +" .. tostring(AfkPlaceUtils.baseAfkBedCoinsPerHour) .. "/hr)",
                AnchorPoint = Vector2.new(0, 0),
                Size = UDim2.fromScale(0.25, 0.75),
                FontFace = Font.fromName(AfkPlaceUtils.Theme.font.Name, Enum.FontWeight.Medium),
                AutomaticSize = Enum.AutomaticSize.X,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                Position = UDim2.fromScale(0.37, 0.15)
            })
        })
    }
    local _ = #t18
    local t21 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0.35)
    }
    local t23 = {
        src.createElement("UIListLayout", {
            VerticalAlignment = "Center",
            HorizontalAlignment = "Left",
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Horizontal
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextStrokeTransparency = 1,
            TextScaled = true,
            TextTransparency = 0.3,
            LayoutOrder = 1,
            Text = "+" .. tostring((math.round(AfkPlaceUtils.baseAfkBedCoinsPerHour * n1))) .. "/Hour",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.8),
            Size = UDim2.fromScale(0, 1),
            FontFace = Font.fromName(AfkPlaceUtils.Theme.font.Name, Enum.FontWeight.Bold),
            AutomaticSize = Enum.AutomaticSize.X,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = ColorUtil.WHITE
        })
    }
    local v44 = #t23
    local isVip2 = p1.isVip

    isVip2 = isVip2 and src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        TextSize = 28,
        TextStrokeTransparency = 1,
        TextTransparency = 0.2,
        TextScaled = true,
        SizeConstraint = "RelativeYY",
        LayoutOrder = 2,
        Text = "(+" .. tostring((math.round(AfkPlaceUtils.baseAfkBedCoinsPerHour * AfkPlaceUtils.vipMultiplier))) .. " VIP)",
        Size = UDim2.fromScale(0, 0.75),
        FontFace = Font.fromName(AfkPlaceUtils.Theme.font.Name, Enum.FontWeight.Regular),
        AutomaticSize = Enum.AutomaticSize.X,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Bottom,
        TextColor3 = Color3.fromRGB(48, 255, 8)
    })

    if isVip2 then
        t23[v44 + 1] = isVip2
    end

    local v47 = #t23
    local isPremium2 = p1.isPremium

    isPremium2 = isPremium2 and src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        TextSize = 28,
        TextStrokeTransparency = 1,
        TextTransparency = 0.2,
        TextScaled = true,
        SizeConstraint = "RelativeYY",
        LayoutOrder = 2,
        Text = "(+" .. tostring((math.round(AfkPlaceUtils.baseAfkBedCoinsPerHour * AfkPlaceUtils.vipMultiplier))) .. " Roblox Plus)",
        Size = UDim2.fromScale(0, 0.75),
        FontFace = Font.fromName(AfkPlaceUtils.Theme.font.Name, Enum.FontWeight.Regular),
        AutomaticSize = Enum.AutomaticSize.X,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Bottom,
        TextColor3 = Color3.fromRGB(255, 247, 100)
    })

    if isPremium2 then
        t23[v47 + 1] = isPremium2
    end

    t18.BedcoinActualRate = src.createElement("Frame", t21, t23)
    t16.BedcoinMiddleComponent = src.createElement("Frame", t17, t18)
    t16.BedCoinAmountPill = src.createElement("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(0.28, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundColor3 = ColorUtil.BLACK,
        BackgroundTransparency = 0.55,
        BorderSizePixel = 0,
        [src.Ref] = v6,
        LayoutOrder = 2
    }, {
        src.createElement(ProgressBarUI, {
            startTime = p1.AfkStartTime,
            mountStartTime = p1.MountStartTime,
            multiplier = n1,
            image = BedwarsImageId.BED_COIN_ICON,
            rate = AfkPlaceUtils.baseAfkBedCoinsPerHour,
            isVip = p1.isVip,
            isPremium = p1.isPremium,
            startAmount = p1.BedCoinStart
        })
    })
    t3.AfkBedcoinContainer = src.createElement("Frame", t15, t16)

    return src.createFragment({
        ProgressBarContainer = src.createElement(Empty, t1, t3)
    })
end

return {
    AfkPlaceProgressBar = src2.new(src)(v1)
}
