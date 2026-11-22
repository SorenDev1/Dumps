-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, DeviceUtil, Empty = out.AutoSizedText, out.ColorUtil, out.DeviceUtil, out.Empty
local Padding, StringUtil, UIUtil = out.Padding, out.StringUtil, out.UIUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local TweenService, UserInputService = services.TweenService, services.UserInputService
local PlayerViewport = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "global", "kit-shop", "ui", "misc", "player-viewport").PlayerViewport
local RewardShowcase = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "global", "reward", "ui", "reward-showcase").RewardShowcase
local EventCurrencyMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-currency", "event-currency-metadata").EventCurrencyMeta
local EventMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-meta").EventMeta
local EventShopItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-shop", "event-shop-item-meta").EventShopItemMeta
local EventShopItemTierMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-shop", "event-shop-item-tier-meta").EventShopItemTierMeta
local EventUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-utils").EventUtil
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta

local function v1(p1, p2) -- line: 25
    -- upvalues: Flamework (copy), AutoSizedText (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), Padding (copy), StringUtil (copy), UIUtil (copy), src (copy), TweenService (copy), UserInputService (copy), PlayerViewport (copy), RewardShowcase (copy), EventCurrencyMeta (copy), EventMeta (copy), EventShopItemMeta (copy), EventShopItemTierMeta (copy), EventUtil (copy), EmoteMeta (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(false)
    local v4 = EventShopItemMeta[p1.Item]
    local items = v4.items

    local function v5(p3) -- line: 31
        return p3.emote ~= nil
    end

    local v6

    for v7, v8 in items do
        local _ = v7 - 1

        if v8.emote ~= nil == true then
            v6 = v8
            break
        end

        v6 = nil
    end

    if v6 ~= nil then
        v6 = v6.emote
    end

    local animation = v4.animation
    local animation2 = if animation ~= "" and animation and v6 then EmoteMeta[v6] else nil
    local v9 = EventCurrencyMeta[v4.currency or EventMeta[p1.EventType].currencies[1]]
    local v10 = if v4.tier then EventShopItemTierMeta[v4.tier].color else EventUtil.getItemColorRarity(v4.price)
    local v11 = src.createRef()
    local v12 = src.createRef()

    useEffect(function() -- line: 60
        -- upvalues: v2 (copy), v4 (copy), v11 (copy), v12 (copy), ColorUtil (copy), TweenService (copy)
        local v13 = v11:getValue()
        local v14 = v12:getValue()

        if not v13 or not v14 then
            return nil
        end

        if v2 then
            TweenService:Create(v13, TweenInfo.new(0.3), {
                Size = v13.Size - UDim2.fromScale(0.05, 0.05)
            }):Play()
            TweenService:Create(v14, TweenInfo.new(0.4), {
                BackgroundColor3 = ColorUtil.darken(Color3.fromHex("#6B6EB5"), 0.8)
            }):Play()
        else
            TweenService:Create(v13, TweenInfo.new(0.3), {
                Size = UDim2.new(v4.textImage == nil and 0.65 or 0.8, 0, 0.65, 0)
            }):Play()
            TweenService:Create(v14, TweenInfo.new(0.4), {
                BackgroundColor3 = Color3.fromHex("#6B6EB5")
            }):Play()
        end
    end, { v2 })
    useEffect(function() -- line: 88
        -- upvalues: v12 (copy), UIUtil (copy), UserInputService (copy)
        if UserInputService.GamepadEnabled then
            UIUtil:selectGui(v12:getValue())
        end
    end, {})

    local t3 = {
        [src.Event.Activated] = function() -- line: 94
            -- upvalues: p1 (copy), v4 (copy), Flamework (copy)
            if p1.SoldOut then
                return nil
            end

            if v4.comingSoon then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                    message = "Can't purchase at this time. Coming Soon"
                })

                return nil
            end

            p1.PromptPurchase(p1.Item)
        end,
        [src.Event.MouseEnter] = function() -- line: 106
            -- upvalues: v3 (copy)
            v3(true)
        end,
        [src.Event.MouseLeave] = function() -- line: 109
            -- upvalues: v3 (copy)
            v3(false)
        end,
        BackgroundColor3 = Color3.fromHex("#6B6EB5"),
        AutoButtonColor = false,
        Selectable = true,
        BorderSizePixel = 0
    }

    if v4.tier then
        t3.LayoutOrder = 1
    else
        local LayoutOrder = p1.LayoutOrder

        if LayoutOrder == nil then
            LayoutOrder = 0
        end

        t3.LayoutOrder = LayoutOrder + 2
    end

    t3[src.Ref] = v12

    local v17 = not p1.SoldOut and p1.MaxPurchases > 1

    if v17 then
        local t4 = {
            AnchorPoint = Vector2.new(0, 0),
            Position = UDim2.fromScale(0.06, 0.04),
            Size = UDim2.new(1, 0, 0.07, 0)
        }
        local MaxPurchases, TimesPurchased = p1.MaxPurchases, p1.TimesPurchased

        if TimesPurchased == nil then
            TimesPurchased = 0
        end

        t4.Text = "<b>" .. tostring(MaxPurchases - TimesPurchased) .. "/" .. tostring(p1.MaxPurchases) .. " Left</b>"
        t4.Font = Enum.Font.Roboto
        t4.RichText = true
        t4.TextScaled = true
        t4.TextXAlignment = Enum.TextXAlignment.Left
        t4.BackgroundTransparency = 1
        t4.BorderSizePixel = 0
        t4.TextTransparency = 0.3
        t4.TextColor3 = ColorUtil.WHITE
        v17 = src.createFragment({
            PurchasesLeft = src.createElement("TextLabel", t4, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = DeviceUtil.isSmallScreen() and 14 or 30
                })
            })
        })
    end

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
                    ColorSequenceKeypoint.new(1, v10)
                }),
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(1, 0.65)
                })
            })
        })
    }
    local v20 = #t7

    if v17 then
        t7[v20 + 1] = v17
    end

    local _ = #t7
    local t8 = {
        Size = UDim2.new(v4.textImage == nil and 0.65 or 0.8, 0, 0.65, 0),
        Position = UDim2.fromScale(0.5, 0.325),
        AnchorPoint = Vector2.new(0.5, 0.5),
        [src.Ref] = v11
    }
    local t9 = {}
    local v21 = #t9
    local comingSoon = v4.comingSoon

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
        t9[v21 + 1] = comingSoon
    end

    local v22 = #t9
    local v23 = v4.image ~= nil and src.createFragment({
        ItemImage = src.createElement("ImageLabel", {
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Image = v4.image,
            Size = UDim2.new(1, 0, 1, 0)
        })
    })

    if v23 then
        t9[v22 + 1] = v23
    end

    local v24 = #t9
    local v25 = v4.textImage ~= nil and src.createFragment({
        ItemTextImage = src.createElement("TextLabel", {
            RichText = true,
            TextScaled = true,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 1, 0),
            Text = v4.textImage,
            Font = Enum.Font.LuckiestGuy,
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = DeviceUtil.isSmallScreen() and 14 or 30
            })
        })
    })

    if v25 then
        t9[v24 + 1] = v25
    end

    local v26 = #t9
    local image = v4.image

    if image == "" then
        image = false
    end

    local v27 = not image

    if v27 then
        local textImage = v4.textImage

        if textImage == "" then
            textImage = false
        end

        v27 = not textImage and v4.items[1] and src.createElement(RewardShowcase, {
            Reward = v4.items[1]
        })
    end

    if v27 then
        t9[v26 + 1] = v27
    end

    local v28 = #t9
    local v29 = v4.animation ~= nil

    if v29 then
        local t16 = {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Animation = v4.animation
        }
        local animation

        if animation2 ~= nil then
            animation = animation2.animation

            if animation ~= nil then
                animation = animation.speed
            end
        else
            animation = animation2
        end

        t16.AnimationSpeed = animation
        t16.PreviewEmote = v6
        t16.Size = UDim2.new(1, 0, 1, 0)
        t16.LayoutOrder = p1.LayoutOrder
        t16.ImageTransparency = 0

        local animation3

        if animation2 ~= nil then
            animation3 = animation2.animation

            if animation3 ~= nil then
                animation3 = animation3.previewItems
            end
        else
            animation3 = animation2
        end

        t16.PreviewItemTypes = animation3

        if animation2 ~= nil then
            animation2 = animation2.animation

            if animation2 ~= nil then
                animation2 = animation2.previewReplicatedStorageAssets
            end
        end

        t16.PreviewAssets = animation2
        v29 = src.createFragment({
            RewardShowcase = src.createElement(PlayerViewport, t16)
        })
    end

    if v29 then
        t9[v28 + 1] = v29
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
            Text = "<b>" .. string.upper(v4.name) .. "</b>",
            TextColor3 = v10,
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
            Limits = Vector2.new(100, 12),
            TextYAlignment = Enum.TextYAlignment.Top
        }) else src.createFragment({
            CostContainer = src.createElement("Frame", {
                AutomaticSize = "X",
                BackgroundTransparency = 0.6,
                BorderSizePixel = 0,
                LayoutOrder = 2,
                Size = UDim2.new(0, 0, 0, 20),
                BackgroundColor3 = v10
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
                    VerticalAlignment = "Center",
                    SortOrder = "LayoutOrder",
                    Padding = UDim.new(0, 3)
                }),
                CurrencyIcon = src.createElement("ImageLabel", {
                    SizeConstraint = "RelativeYY",
                    ScaleType = "Fit",
                    BackgroundTransparency = 1,
                    LayoutOrder = -1,
                    ZIndex = 2,
                    Size = UDim2.new(1.2, 0, 1.2, 0),
                    Image = v9.icon
                }),
                src.createElement(AutoSizedText, {
                    TextSize = 11,
                    ZIndex = 2,
                    LayoutOrder = 2,
                    Text = StringUtil.formatNumberWithCommas((tonumber(StringUtil.roundNumber(v4.price, 0)))),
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
        BackgroundColor3 = v10
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 10)
        })
    })

    return src.createElement("ImageButton", t3, t7)
end

return {
    EventShopItemTile = src2.new(src)(v1)
}
