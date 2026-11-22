-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, DeviceUtil, Empty = out.AutoSizedText, out.ColorUtil, out.DeviceUtil, out.Empty
local Padding, PlayerViewport, StringUtil, UIUtil = out.Padding, out.PlayerViewport, out.StringUtil, out.UIUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local TweenService, UserInputService = services.TweenService, services.UserInputService
local AfkShopItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "afk-area", "afk-lobby", "afk-shop-item-meta").AfkShopItemMeta
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "afk-area", "afk-lobby", "afk-shop-utils")
local AfkShopUtils, getItemColorRarity = v1.AfkShopUtils, v1.getItemColorRarity
local EventShopItemTierMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-shop", "event-shop-item-tier-meta").EventShopItemTierMeta

local function v2(p1, p2) -- line: 23
    -- upvalues: Flamework (copy), AutoSizedText (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), Padding (copy), PlayerViewport (copy), StringUtil (copy), UIUtil (copy), src (copy), TweenService (copy), UserInputService (copy), AfkShopItemMeta (copy), AfkShopUtils (copy), getItemColorRarity (copy), EventShopItemTierMeta (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v3, v4 = useState(false)
    local v5 = AfkShopItemMeta[p1.Item]
    local v6 = if v5.tier then EventShopItemTierMeta[v5.tier].color else getItemColorRarity(v5.price)
    local v7 = src.createRef()
    local v8 = src.createRef()
    local v9 = p1.MaxPurchases == 1e999

    useEffect(function() -- line: 33
        -- upvalues: v3 (copy), v5 (copy), v7 (copy), v8 (copy), ColorUtil (copy), TweenService (copy)
        local v10 = v7:getValue()
        local v11 = v8:getValue()

        if not v10 or not v11 then
            return nil
        end

        if v3 then
            TweenService:Create(v10, TweenInfo.new(0.3), {
                Size = v10.Size - UDim2.fromScale(0.05, 0.05)
            }):Play()
            TweenService:Create(v11, TweenInfo.new(0.4), {
                BackgroundColor3 = ColorUtil.darken(Color3.fromHex("#6B6EB5"), 0.8)
            }):Play()
        else
            TweenService:Create(v10, TweenInfo.new(0.3), {
                Size = UDim2.new(v5.textImage == nil and 0.65 or 0.8, 0, 0.65, 0)
            }):Play()
            TweenService:Create(v11, TweenInfo.new(0.4), {
                BackgroundColor3 = Color3.fromHex("#6B6EB5")
            }):Play()
        end
    end, { v3 })
    useEffect(function() -- line: 61
        -- upvalues: v8 (copy), UIUtil (copy), UserInputService (copy)
        if UserInputService.GamepadEnabled then
            UIUtil:selectGui(v8:getValue())
        end
    end, {})

    local v14 = not p1.SoldOut and p1.MaxPurchases > 1 and not v9

    if v14 then
        local t3 = {
            AnchorPoint = Vector2.new(0, 0),
            Position = UDim2.fromScale(0.06, 0.04),
            Size = UDim2.new(1, 0, 0.07, 0)
        }
        local MaxPurchases, TimesPurchased = p1.MaxPurchases, p1.TimesPurchased

        if TimesPurchased == nil then
            TimesPurchased = 0
        end

        t3.Text = "<b>" .. tostring(MaxPurchases - TimesPurchased) .. "/" .. tostring(p1.MaxPurchases) .. " Left</b>"
        t3.Font = Enum.Font.Roboto
        t3.RichText = true
        t3.TextScaled = true
        t3.TextXAlignment = Enum.TextXAlignment.Left
        t3.BackgroundTransparency = 1
        t3.BorderSizePixel = 0
        t3.TextTransparency = 0.3
        t3.TextColor3 = ColorUtil.WHITE
        v14 = src.createFragment({
            PurchasesLeft = src.createElement("TextLabel", t3, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = DeviceUtil.isSmallScreen() and 14 or 30
                })
            })
        })
    end

    local t6 = {
        [src.Event.Activated] = function() -- line: 96
            -- upvalues: p1 (copy), v5 (copy), Flamework (copy)
            if p1.SoldOut then
                return nil
            end

            if v5.comingSoon then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                    message = "Can't purchase at this time. Coming Soon"
                })

                return nil
            end

            p1.PromptPurchase(p1.Item)
        end,
        [src.Event.MouseEnter] = function() -- line: 108
            -- upvalues: v4 (copy)
            v4(true)
        end,
        [src.Event.MouseLeave] = function() -- line: 111
            -- upvalues: v4 (copy)
            v4(false)
        end,
        BackgroundColor3 = Color3.fromHex("#6B6EB5"),
        AutoButtonColor = false,
        Selectable = true,
        BorderSizePixel = 0,
        LayoutOrder = if v5.tier then 1 else p1.LayoutOrder,
        [src.Ref] = v8
    }
    local t7 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 10)
        }),
        GradientGlow = src.createElement("Frame", {
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1)
        }, {
            src.createElement("UIGradient", {
                Rotation = 90,
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, ColorUtil.BLACK),
                    ColorSequenceKeypoint.new(1, v6)
                }),
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(1, 0.65)
                })
            })
        })
    }
    local v17 = #t7

    if v14 then
        t7[v17 + 1] = v14
    end

    local _ = #t7
    local t8 = {
        Size = UDim2.new(v5.textImage == nil and 0.65 or 0.8, 0, 0.65, 0),
        Position = UDim2.fromScale(0.5, 0.325),
        AnchorPoint = Vector2.new(0.5, 0.5),
        [src.Ref] = v7
    }
    local t9 = {}
    local v18 = #t9
    local comingSoon = v5.comingSoon

    comingSoon = comingSoon and src.createFragment({
        ItemTextImage = src.createElement("TextLabel", {
            Text = "COMING SOON...",
            RichText = true,
            TextScaled = true,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 1, 0),
            Font = Enum.Font.LuckiestGuy,
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = DeviceUtil.isSmallScreen() and 14 or 30
            })
        })
    })

    if comingSoon then
        t9[v18 + 1] = comingSoon
    end

    local v19 = #t9
    local v20 = v5.image ~= nil and src.createFragment({
        ItemImage = src.createElement("ImageLabel", {
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Image = v5.image,
            Size = UDim2.new(1, 0, 1, 0)
        })
    })

    if v20 then
        t9[v19 + 1] = v20
    end

    local v21 = #t9
    local v22 = v5.textImage ~= nil and src.createFragment({
        ItemTextImage = src.createElement("TextLabel", {
            RichText = true,
            TextScaled = true,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 1, 0),
            Text = v5.textImage,
            Font = Enum.Font.LuckiestGuy,
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = DeviceUtil.isSmallScreen() and 14 or 30
            })
        })
    })

    if v22 then
        t9[v21 + 1] = v22
    end

    local v23 = #t9
    local v24 = v5.animation ~= nil and src.createFragment({
        RewardShowcase = src.createElement(PlayerViewport, {
            ImageTransparency = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Animation = v5.animation,
            Size = UDim2.new(1, 0, 1, 0),
            LayoutOrder = p1.LayoutOrder
        })
    })

    if v24 then
        t9[v23 + 1] = v24
    end

    t7.ItemFrame = src.createElement(Empty, t8, t9)
    t7.Content = src.createElement(Empty, {
        ZIndex = 2,
        Size = UDim2.fromScale(1, 1)
    }, {
        src.createElement(Padding, {
            Padding = {
                Horizontal = 6,
                Vertical = 14
            }
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Bottom",
            HorizontalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 0.1)
        }),
        Name = src.createElement("TextLabel", {
            TextScaled = true,
            RichText = true,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            ZIndex = 2,
            Size = UDim2.new(1, 0, 0, 30),
            Text = "<b>" .. string.upper(v5.name) .. "</b>",
            TextColor3 = v6,
            Font = Enum.Font.Roboto
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 20
            })
        }),
        if p1.SoldOut then src.createElement(AutoSizedText, {
            Text = "PURCHASED",
            TextSize = 12,
            ZIndex = 2,
            LayoutOrder = 2,
            Font = Enum.Font.SourceSansBold,
            TextColor3 = ColorUtil.WHITE,
            Limits = Vector2.new(100, 24),
            TextYAlignment = Enum.TextYAlignment.Top
        }) else src.createFragment({
            CostContainer = src.createElement("Frame", {
                AutomaticSize = "X",
                BackgroundTransparency = 0.6,
                BorderSizePixel = 0,
                LayoutOrder = 2,
                Size = UDim2.new(0, 0, 0, 20),
                BackgroundColor3 = v6
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(1, 0)
                }),
                src.createElement(Padding, {
                    Padding = {
                        Vertical = 4,
                        Horizontal = 6
                    }
                }),
                src.createElement("UIListLayout", {
                    FillDirection = "Horizontal",
                    HorizontalAlignment = "Center",
                    SortOrder = "LayoutOrder",
                    Padding = UDim.new(0, 6)
                }),
                CurrencyIcon = src.createElement("ImageLabel", {
                    SizeConstraint = "RelativeYY",
                    ScaleType = "Fit",
                    BackgroundTransparency = 1,
                    LayoutOrder = -1,
                    ZIndex = 2,
                    Size = UDim2.new(1, 0, 1, 0),
                    Image = AfkShopUtils.currencyIcon
                }),
                src.createElement(AutoSizedText, {
                    TextSize = 11,
                    ZIndex = 2,
                    LayoutOrder = 2,
                    Text = StringUtil.formatNumberWithCommas((tonumber(StringUtil.roundNumber(v5.price, 0)))),
                    Font = Enum.Font.SourceSansBold,
                    TextColor3 = ColorUtil.WHITE,
                    Limits = Vector2.new(100, 12),
                    TextYAlignment = Enum.TextYAlignment.Center
                })
            })
        })
    })
    t7.BottomBorder = src.createElement("Frame", {
        BorderSizePixel = 0,
        ZIndex = 3,
        Size = UDim2.fromScale(1, 0.02),
        Position = UDim2.fromScale(0, 1),
        AnchorPoint = Vector2.new(0, 1),
        BackgroundColor3 = v6
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 10)
        })
    })

    return src.createElement("ImageButton", t6, t7)
end

return {
    AfkShopItemTile = src2.new(src)(v2)
}
