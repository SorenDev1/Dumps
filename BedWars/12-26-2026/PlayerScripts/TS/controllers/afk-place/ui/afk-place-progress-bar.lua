-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService = services.Players, services.TweenService
local AfkShopUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "afk-area", "afk-lobby", "afk-shop-utils").AfkShopUtils
local AfkPlaceUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "afk-area", "afk-place", "afk-place-utils").AfkPlaceUtils
local BattlePassUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-utils").BattlePassUtils
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ProgressBarUI = RuntimeLib.import(script, script.Parent, "components", "progress-bar-ui").ProgressBarUI

local function v1(p1, p2) -- line: 17
    -- upvalues: ColorUtil (copy), Maid (copy), src (copy), Players (copy), TweenService (copy), AfkShopUtils (copy), AfkPlaceUtils (copy), BattlePassUtils (copy), BedwarsImageId (copy), default (copy), Theme (copy), ProgressBarUI (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local _, v2 = useState(0)
    local _, v3 = useState(0)

    useState(1E-04)
    useEffect(function() -- line: 23
        -- upvalues: p1 (copy), v2 (copy), v3 (copy), BattlePassUtils (copy)
        if p1.BattlePassDto then
            local BattlePassDto = p1.BattlePassDto

            if BattlePassDto ~= nil then
                BattlePassDto = BattlePassDto.experience
            end

            v2(BattlePassUtils.getLevelFromExperience(BattlePassDto))

            local BattlePassDto2 = p1.BattlePassDto

            if BattlePassDto2 ~= nil then
                BattlePassDto2 = BattlePassDto2.experience
            end

            local BattlePassDto3 = p1.BattlePassDto

            if BattlePassDto3 ~= nil then
                BattlePassDto3 = BattlePassDto3.experience
            end

            v3(BattlePassUtils.getCurrExperienceProgression(BattlePassDto2, BattlePassUtils.getLevelFromExperience(BattlePassDto3)))
        end
    end, { p1.BattlePassDto })

    local _, v4 = useState(function() -- line: 44
        -- upvalues: p1 (copy)
        return (math.floor(p1.AfkStartTime * 900 / 3600))
    end)
    local _, v6 = useState(p1.AfkCoinStart)
    local _, v7 = useState(p1.BedCoinStart)

    useState(0)

    local v8 = src.createRef()
    local v9 = src.createRef()
    local v10 = src.createRef()
    local v11 = src.createRef()
    local v12 = src.createRef()
    local v13 = src.createRef()
    local v14 = src.createRef()
    local v15 = src.createRef()
    local v16 = src.createRef()
    local v17 = src.createRef()
    local v18 = src.createRef()
    local v19 = src.createRef()
    local v20 = src.createRef()
    local v21 = src.createRef()
    local v22 = src.createRef()

    src.createRef()

    local v23 = src.createRef()
    local v24 = src.createRef()
    local v25 = src.createRef()
    local v26 = src.createRef()
    local v27 = src.createRef()
    local v28 = src.createRef()
    local v29 = src.createRef()
    local v30 = src.createRef()
    local n1 = 1

    os.time()

    local v31 = default.Client:Get("IsVip"):CallServer()

    if v31 == nil then
        v31 = false
    end

    local v32

    if v31 then
        v32 = 1 + AfkPlaceUtils.vipMultiplier
        n1 = v32
    else
        v32 = 1
    end

    local v33

    if Players.LocalPlayer.MembershipType == Enum.MembershipType.Premium then
        n1 = v32 + AfkPlaceUtils.premiumMultiplier
        v33 = true
    end

    local function v34(p3) -- line: 93
        -- upvalues: TweenService (copy), AfkPlaceUtils (copy)
        if p3 == nil then
            return nil
        end

        TweenService:Create(p3, TweenInfo.new(AfkPlaceUtils.Tween.textTransitionTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            ImageTransparency = 1
        }):Play()
    end

    local function v35(p4, p5) -- line: 102
        -- upvalues: TweenService (copy)
        print(p4)

        if not p4 then
            return nil
        end

        TweenService:Create(p4, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            Size = UDim2.fromScale(p5, 1)
        }):Play()
    end

    local function v36(p6) -- line: 112
        -- upvalues: TweenService (copy), AfkPlaceUtils (copy)
        if p6 == nil then
            return nil
        end

        TweenService:Create(p6, TweenInfo.new(AfkPlaceUtils.Tween.textTransitionTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            TextTransparency = 1,
            TextStrokeTransparency = 1
        }):Play()
    end

    local function v37(p7) -- line: 122
        -- upvalues: TweenService (copy), AfkPlaceUtils (copy)
        if p7 == nil then
            return nil
        end

        TweenService:Create(p7, TweenInfo.new(AfkPlaceUtils.Tween.textTransitionTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            BackgroundTransparency = 1
        }):Play()
    end

    useEffect(function() -- line: 131
        -- upvalues: p1 (copy), v4 (copy), v6 (copy), v7 (copy), n1 (ref), Maid (copy), AfkPlaceUtils (copy)
        local v38 = nil
        local v39, v40
        local v41 = os.time()
        local v42 = os.time() - p1.MountStartTime + p1.AfkStartTime
        local v43 = Maid.new()
        local v44

        v44 = function() -- line: 139
            -- upvalues: v44 (ref), v38 (ref), v39 (ref), v40 (ref), v41 (copy), v42 (ref), p1 (copy), v4 (copy), v6 (copy), v7 (copy), n1 (ref), AfkPlaceUtils (copy)
            v38 = os.time() - v41

            local v46 = v38

            v39 = math.floor(v46 * AfkPlaceUtils.baseExperiencePerHour / 3600)
            v42 = os.time() - p1.MountStartTime + p1.AfkStartTime

            local v48 = v42

            v4((math.floor(v48 * AfkPlaceUtils.baseExperiencePerHour * n1 / 3600)))

            local v50 = v42

            v6((math.floor(v50 * AfkPlaceUtils.baseAfkCoinsPerHour * n1 / 3600)))

            local v52 = v42

            v7((math.floor(v52 * AfkPlaceUtils.baseAfkBedCoinsPerHour * n1 / 3600)))
            v40 = task.delay(1, v44)
        end

        v44()

        return function() -- line: 151
            -- upvalues: v40 (ref), v43 (copy)
            if v40 then
                task.cancel(v40)
            end

            v43:DoCleaning()
        end
    end, {})
    useEffect(function() -- line: 159
        -- upvalues: p1 (copy), v8 (copy), v9 (copy), v10 (copy), v11 (copy), v12 (copy), v13 (copy), v14 (copy), v15 (copy), v16 (copy), v17 (copy), v18 (copy), v19 (copy), v20 (copy), v21 (copy), v22 (copy), v23 (copy), v24 (copy), v25 (copy), v26 (copy), v27 (copy), v28 (copy), v29 (copy), v30 (copy), v34 (copy), v36 (copy), v37 (copy)
        local v53 = v8:getValue()
        local v54 = v9:getValue()
        local v55 = v21:getValue()
        local v56 = v22:getValue()
        local v57 = v12:getValue()
        local v58 = v13:getValue()
        local v59 = v14:getValue()
        local v60 = v16:getValue()
        local v61 = v15:getValue()
        local v62 = v18:getValue()
        local v63 = v17:getValue()
        local v64 = v19:getValue()
        local v65 = v20:getValue()
        local v66 = v23:getValue()
        local v67 = v24:getValue()
        local v68 = v25:getValue()
        local v69 = v28:getValue()
        local v70 = v26:getValue()
        local v71 = v29:getValue()
        local v72 = v30:getValue()
        local v73 = v27:getValue()
        local v74 = v11:getValue()
        local v75 = v10:getValue()

        if p1.ReturnButtonPressed then
            v36(v74)
            v36(v75)
            v37(v55)
            v37(v56)
            v37(v57)
            v36(v58)
            v34(v59)
            v36(v60)
            v36(v61)
            v37(v63)
            v36(v62)
            v34(v64)
            v36(v65)
            v37(v53)
            v37(v54)
            v37(v66)
            v36(v67)
            v36(v68)
            v36(v70)
            v36(v73)
            v37(v69)
            v37(v71)
            v37(v72)
        end

        return function() -- line: 208
        end
    end, { p1.ReturnButtonPressed })

    local t1 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        LayoutOrder = 5,
        Size = UDim2.fromScale(0.6, 0.3),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = ColorUtil.WHITE,
        Position = UDim2.fromScale(0.5, 0.4),
        AnchorPoint = Vector2.new(0.5, 0)
    }
    local t2 = {
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Vertical
        })
    }
    local _ = #t2
    local t3 = {
        [src.Ref] = v23,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0),
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BackgroundColor3 = Theme.backgroundPrimary,
        BorderSizePixel = 0,
        LayoutOrder = 1
    }
    local t4 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        })
    }
    local _ = #t4
    local t5 = {
        [src.Ref] = v23,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0),
        Size = UDim2.fromScale(1, 0.6),
        BackgroundTransparency = 1,
        BackgroundColor3 = Theme.backgroundPrimary,
        BorderSizePixel = 0,
        LayoutOrder = 5
    }
    local t6 = {
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Vertical,
            Padding = UDim.new(0, 6)
        })
    }
    local _ = #t6
    local t7 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 0,
        LayoutOrder = 5,
        Size = UDim2.fromScale(0.5, 0.6),
        Position = UDim2.fromScale(0, 0.25),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = Color3.fromRGB(58, 54, 112)
    }
    local t8 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Horizontal
        }),
        src.createElement("ImageLabel", {
            Size = UDim2.fromScale(0.12, 1),
            SizeConstraint = "RelativeXY",
            ScaleType = "Fit",
            Image = AfkShopUtils.currencyIcon,
            BackgroundTransparency = 0.7,
            BackgroundColor3 = ColorUtil.BLACK,
            [src.Ref] = v14,
            LayoutOrder = 0
        })
    }
    local _ = #t8
    local t9 = {
        LayoutOrder = 1,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.6, 1)
    }
    local t10 = {
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Vertical
        }),
        CurrencyName = src.createElement("Frame", {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0.5)
        }, {
            src.createElement("TextLabel", {
                Text = AfkShopUtils.currencyName,
                AnchorPoint = Vector2.new(0, 0),
                Size = UDim2.fromScale(0.25, 0.75),
                FontFace = Font.fromName("GothamBold", Enum.FontWeight.Bold),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                AutomaticSize = Enum.AutomaticSize.X,
                Font = AfkPlaceUtils.Theme.font,
                TextStrokeTransparency = 1,
                TextSize = 42,
                TextScaled = true,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = ColorUtil.WHITE,
                [src.Ref] = v15,
                LayoutOrder = 0,
                Position = UDim2.fromScale(0.05, 0)
            }),
            src.createElement("TextLabel", {
                Text = "(Base + 1000/hr)",
                AnchorPoint = Vector2.new(0, 0),
                Size = UDim2.fromScale(0.25, 0.5),
                FontFace = Font.fromName("GothamBold", Enum.FontWeight.Thin),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                AutomaticSize = Enum.AutomaticSize.X,
                Font = AfkPlaceUtils.Theme.font,
                TextStrokeTransparency = 1,
                TextSize = 42,
                TextScaled = true,
                TextXAlignment = Enum.TextXAlignment.Right,
                TextColor3 = Color3.fromRGB(120, 120, 120),
                [src.Ref] = v15,
                LayoutOrder = 1,
                Position = UDim2.fromScale(0.37, 0.15)
            })
        })
    }
    local _ = #t10
    local t11 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0.5)
    }
    local t13 = {
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Horizontal
        }),
        src.createElement("Frame", {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.05, 1)
        }),
        src.createElement("TextLabel", {
            [src.Ref] = v13,
            Text = "+" .. tostring((math.round(AfkPlaceUtils.baseAfkCoinsPerHour * n1))) .. "/Hour",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.8),
            Size = UDim2.fromScale(0.3, 0.5),
            FontFace = Font.fromName("GothamBold", Enum.FontWeight.Regular),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.X,
            TextSize = 28,
            TextStrokeTransparency = 1,
            TextTransparency = 0.2,
            TextScaled = true,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextColor3 = ColorUtil.WHITE,
            SizeConstraint = "RelativeYY",
            LayoutOrder = 1
        })
    }
    local v80 = #t13
    local v81 = v31 and src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        TextSize = 28,
        TextStrokeTransparency = 1,
        TextTransparency = 0.2,
        TextScaled = true,
        SizeConstraint = "RelativeYY",
        LayoutOrder = 2,
        Text = "(+" .. tostring((math.round(AfkPlaceUtils.baseAfkCoinsPerHour * AfkPlaceUtils.vipMultiplier))) .. " VIP)",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.8),
        Size = UDim2.fromScale(0.3, 0.5),
        FontFace = Font.fromName("GothamBold", Enum.FontWeight.Regular),
        AutomaticSize = Enum.AutomaticSize.X,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextColor3 = Color3.fromRGB(48, 255, 8)
    })

    if v81 then
        t13[v80 + 1] = v81
    end

    local v84 = #t13
    local v85 = v33 and src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        TextSize = 28,
        TextStrokeTransparency = 1,
        TextTransparency = 0.2,
        TextScaled = true,
        SizeConstraint = "RelativeYY",
        LayoutOrder = 2,
        Text = "(+" .. tostring((math.round(AfkPlaceUtils.baseAfkCoinsPerHour * AfkPlaceUtils.vipMultiplier))) .. " Roblox Plus)",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.8),
        Size = UDim2.fromScale(0.3, 0.5),
        FontFace = Font.fromName("GothamBold", Enum.FontWeight.Regular),
        AutomaticSize = Enum.AutomaticSize.X,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextColor3 = Color3.fromRGB(230, 255, 8)
    })

    if v85 then
        t13[v84 + 1] = v85
    end

    t10.ActualRate = src.createElement("Frame", t11, t13)
    t8.MiddleComponent = src.createElement("Frame", t9, t10)
    t8.AfkAmountPill = src.createElement("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(0.28, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundColor3 = ColorUtil.BLACK,
        BackgroundTransparency = 0.55,
        BorderSizePixel = 0,
        [src.Ref] = v12,
        LayoutOrder = 2
    }, {
        src.createElement(ProgressBarUI, {
            isVip = false,
            isPremium = false,
            startTime = p1.AfkStartTime,
            mountStartTime = p1.MountStartTime,
            multiplier = n1,
            image = AfkShopUtils.currencyIcon,
            rate = AfkPlaceUtils.baseAfkCoinsPerHour,
            startAmount = p1.AfkCoinStart
        })
    })
    t6.AfkCurrencyContainer = src.createElement("Frame", t7, t8)

    local t16 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 0,
        LayoutOrder = 5,
        Size = UDim2.fromScale(0.5, 0.6),
        Position = UDim2.fromScale(0, 0.25),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = Color3.fromRGB(58, 54, 112)
    }
    local t17 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Horizontal
        }),
        src.createElement("ImageLabel", {
            SizeConstraint = "RelativeXY",
            ScaleType = "Fit",
            BackgroundTransparency = 0.7,
            LayoutOrder = 0,
            Size = UDim2.fromScale(0.12, 1),
            Image = BedwarsImageId.BED_COIN_ICON,
            BackgroundColor3 = ColorUtil.BLACK
        })
    }
    local _ = #t17
    local t18 = {
        LayoutOrder = 1,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.6, 1)
    }
    local t19 = {
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Vertical
        }),
        BedcoinCurrencyName = src.createElement("Frame", {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0.5)
        }, {
            src.createElement("TextLabel", {
                Text = "Bed Coins",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                TextStrokeTransparency = 1,
                TextSize = 42,
                TextScaled = true,
                LayoutOrder = 0,
                AnchorPoint = Vector2.new(0, 0),
                Size = UDim2.fromScale(0.25, 0.75),
                FontFace = Font.fromName("GothamBold", Enum.FontWeight.Bold),
                AutomaticSize = Enum.AutomaticSize.X,
                Font = AfkPlaceUtils.Theme.font,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = ColorUtil.WHITE,
                Position = UDim2.fromScale(0.05, 0)
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                TextStrokeTransparency = 1,
                TextSize = 42,
                TextScaled = true,
                LayoutOrder = 1,
                Text = "(Base + " .. tostring(AfkPlaceUtils.baseAfkBedCoinsPerHour) .. "/hr)",
                AnchorPoint = Vector2.new(0, 0),
                Size = UDim2.fromScale(0.25, 0.5),
                FontFace = Font.fromName("GothamBold", Enum.FontWeight.Thin),
                AutomaticSize = Enum.AutomaticSize.X,
                Font = AfkPlaceUtils.Theme.font,
                TextXAlignment = Enum.TextXAlignment.Right,
                TextColor3 = Color3.fromRGB(120, 120, 120),
                Position = UDim2.fromScale(0.37, 0.15)
            })
        })
    }
    local _ = #t19
    local t22 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0.5)
    }
    local t24 = {
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Horizontal
        }),
        src.createElement("Frame", {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.05, 1)
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextSize = 28,
            TextStrokeTransparency = 1,
            TextTransparency = 0.2,
            TextScaled = true,
            SizeConstraint = "RelativeYY",
            LayoutOrder = 1,
            Text = "+" .. tostring((math.round(AfkPlaceUtils.baseAfkBedCoinsPerHour * n1))) .. "/Hour",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.8),
            Size = UDim2.fromScale(0.3, 0.5),
            FontFace = Font.fromName("GothamBold", Enum.FontWeight.Regular),
            AutomaticSize = Enum.AutomaticSize.X,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextColor3 = ColorUtil.WHITE
        })
    }
    local v93 = #t24
    local v94 = v31 and src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        TextSize = 28,
        TextStrokeTransparency = 1,
        TextTransparency = 0.2,
        TextScaled = true,
        SizeConstraint = "RelativeYY",
        LayoutOrder = 2,
        Text = "(+" .. tostring((math.round(AfkPlaceUtils.baseAfkBedCoinsPerHour * AfkPlaceUtils.vipMultiplier))) .. " VIP)",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.8),
        Size = UDim2.fromScale(0.3, 0.5),
        FontFace = Font.fromName("GothamBold", Enum.FontWeight.Regular),
        AutomaticSize = Enum.AutomaticSize.X,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextColor3 = Color3.fromRGB(48, 255, 8)
    })

    if v94 then
        t24[v93 + 1] = v94
    end

    local v97 = #t24
    local v98 = v33 and src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        TextSize = 28,
        TextStrokeTransparency = 1,
        TextTransparency = 0.2,
        TextScaled = true,
        SizeConstraint = "RelativeYY",
        LayoutOrder = 2,
        Text = "(+" .. tostring((math.round(AfkPlaceUtils.baseAfkBedCoinsPerHour * AfkPlaceUtils.vipMultiplier))) .. " Roblox Plus)",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.8),
        Size = UDim2.fromScale(0.3, 0.5),
        FontFace = Font.fromName("GothamBold", Enum.FontWeight.Regular),
        AutomaticSize = Enum.AutomaticSize.X,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextColor3 = Color3.fromRGB(230, 255, 8)
    })

    if v98 then
        t24[v97 + 1] = v98
    end

    t19.BedcoinActualRate = src.createElement("Frame", t22, t24)
    t17.BedcoinMiddleComponent = src.createElement("Frame", t18, t19)

    local t27 = {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(0.28, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        BackgroundColor3 = ColorUtil.BLACK,
        BackgroundTransparency = 0.55,
        BorderSizePixel = 0,
        [src.Ref] = v12,
        LayoutOrder = 2
    }
    local t28 = {}
    local v101 = #t28
    local t29 = {
        startTime = p1.AfkStartTime,
        mountStartTime = p1.MountStartTime,
        multiplier = n1,
        image = BedwarsImageId.BED_COIN_ICON,
        rate = AfkPlaceUtils.baseAfkBedCoinsPerHour,
        startAmount = p1.BedCoinStart,
        isVip = v31,
        isPremium = v33 ~= nil and v33
    }

    t28[v101 + 1] = src.createElement(ProgressBarUI, t29)
    t17.BedCoinAmountPill = src.createElement("Frame", t27, t28)
    t6.AfkBedcoinContainer = src.createElement("Frame", t16, t17)
    t4.UpperFrame = src.createElement("Frame", t5, t6)
    t2.BattlepassProgress = src.createElement("Frame", t3, t4)
    t2.BattlePassTopHalfBackground = src.createElement("Frame", {
        [src.Ref] = v28,
        Size = UDim2.fromScale(1, 0.15),
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.X,
        BorderSizePixel = 0,
        LayoutOrder = 0,
        BackgroundColor3 = ColorUtil.BLACK,
        Position = UDim2.fromScale(0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0),
        ZIndex = 2
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement("TextLabel", {
            [src.Ref] = v26,
            Size = UDim2.fromScale(1, 0.8),
            FontFace = Font.fromName("GothamBold", Enum.FontWeight.Bold),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Text = "Rewards",
            TextColor3 = ColorUtil.WHITE,
            TextScaled = true,
            TextSize = 25,
            TextStrokeTransparency = 1,
            BackgroundTransparency = 1,
            TextXAlignment = Enum.TextXAlignment.Left,
            LayoutOrder = 7,
            ZIndex = 3
        })
    })

    return src.createFragment({
        ProgressBarContainer = src.createElement("Frame", t1, t2)
    })
end

return {
    AfkPlaceProgressBar = src2.new(src)(v1)
}
