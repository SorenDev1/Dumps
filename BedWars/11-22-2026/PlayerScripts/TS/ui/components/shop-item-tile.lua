-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, DeviceUtil, Empty = out.AutoSizedText, out.ColorUtil, out.DeviceUtil, out.Empty
local Padding, PlayerViewport, StringUtil, UIUtil = out.Padding, out.PlayerViewport, out.StringUtil, out.UIUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local TweenService, UserInputService = services.TweenService, services.UserInputService

local function v1(p1, p2) -- line: 17
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), Padding (copy), PlayerViewport (copy), StringUtil (copy), UIUtil (copy), src (copy), TweenService (copy), UserInputService (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(false)
    local TimesPurchased = p1.TimesPurchased

    if TimesPurchased == nil then
        TimesPurchased = 0
    end

    local v4 = p1.MaxPurchases <= TimesPurchased
    local v5 = src.createRef()
    local v6 = src.createRef()

    useEffect(function() -- line: 29
        -- upvalues: p1 (copy), v2 (copy), v5 (copy), v6 (copy), ColorUtil (copy), TweenService (copy)
        local v7 = v5:getValue()
        local v8 = v6:getValue()

        if not v7 or not v8 then
            return nil
        end

        if v2 then
            TweenService:Create(v7, TweenInfo.new(0.3), {
                Size = v7.Size - UDim2.fromScale(0.05, 0.05)
            }):Play()
            TweenService:Create(v8, TweenInfo.new(0.4), {
                BackgroundColor3 = ColorUtil.darken(Color3.fromHex("#6B6EB5"), 0.8)
            }):Play()
        else
            TweenService:Create(v7, TweenInfo.new(0.3), {
                Size = UDim2.new(p1.Item.TextImage == nil and 0.65 or 0.8, 0, 0.65, 0)
            }):Play()
            TweenService:Create(v8, TweenInfo.new(0.4), {
                BackgroundColor3 = Color3.fromHex("#6B6EB5")
            }):Play()
        end
    end, { v2 })
    useEffect(function() -- line: 57
        -- upvalues: v6 (copy), UIUtil (copy), UserInputService (copy)
        if UserInputService.GamepadEnabled then
            UIUtil:selectGui(v6:getValue())
        end
    end, {})

    local t3 = {
        [src.Event.Activated] = function() -- line: 63
            -- upvalues: p1 (copy)
            p1.OnClick()
        end,
        [src.Event.MouseEnter] = function() -- line: 66
            -- upvalues: v3 (copy)
            v3(true)
        end,
        [src.Event.MouseLeave] = function() -- line: 69
            -- upvalues: v3 (copy)
            v3(false)
        end,
        BackgroundColor3 = Color3.fromHex("#6B6EB5"),
        AutoButtonColor = false,
        Selectable = true,
        BorderSizePixel = 0,
        LayoutOrder = p1.LayoutOrder,
        Size = UDim2.fromScale(1, 1)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v11, v12 in FrameProps do
            t3[v11] = v12
        end
    end

    t3[src.Ref] = v6

    local t4 = {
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
                    ColorSequenceKeypoint.new(1, p1.RarityColor or ColorUtil.WHITE)
                }),
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(1, 0.65)
                })
            })
        })
    }
    local v13 = #t4
    local t7 = {
        Size = UDim2.new(p1.Item.TextImage == nil and 0.65 or 0.8, 0, 0.65, 0),
        Position = UDim2.fromScale(0.5, 0.325),
        AnchorPoint = Vector2.new(0.5, 0.5),
        [src.Ref] = v5,
        ZIndex = 1
    }
    local t8 = {}
    local v14 = #t8
    local v15 = p1.Item.Image ~= nil and src.createFragment({
        ItemImage = src.createElement("ImageLabel", {
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 1,
            Image = p1.Item.Image,
            Size = UDim2.new(1, 0, 1, 0)
        })
    })

    if v15 then
        t8[v14 + 1] = v15
    end

    local v16 = #t8
    local v17 = p1.Item.TextImage ~= nil and src.createFragment({
        ItemTextImage = src.createElement("TextLabel", {
            RichText = true,
            TextScaled = true,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 1, 0),
            Text = p1.Item.TextImage,
            Font = Enum.Font.LuckiestGuy,
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = DeviceUtil.isSmallScreen() and 14 or 30
            })
        })
    })

    if v17 then
        t8[v16 + 1] = v17
    end

    local v18 = #t8
    local v19 = p1.Item.Animation ~= nil and src.createFragment({
        RewardShowcase = src.createElement(PlayerViewport, {
            ImageTransparency = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Animation = p1.Item.Animation,
            Size = UDim2.new(1, 0, 1, 0),
            LayoutOrder = p1.LayoutOrder
        })
    })

    if v19 then
        t8[v18 + 1] = v19
    end

    t4.ItemFrame = src.createElement(Empty, t7, t8)
    t4.Content = src.createElement(Empty, {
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
            Text = "<b>" .. string.upper(p1.Item.Name) .. "</b>",
            TextColor3 = p1.RarityColor,
            Font = Enum.Font.Roboto
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 20
            })
        }),
        if v4 then src.createElement(AutoSizedText, {
            Text = "PURCHASED",
            TextSize = 12,
            ZIndex = 2,
            LayoutOrder = 2,
            Font = Enum.Font.SourceSansBold,
            TextColor3 = ColorUtil.WHITE,
            Limits = Vector2.new(220, 32),
            TextYAlignment = Enum.TextYAlignment.Top
        }) else src.createFragment({
            CostContainer = src.createElement("Frame", {
                AutomaticSize = "X",
                ClipsDescendants = false,
                BackgroundTransparency = 0.6,
                BorderSizePixel = 0,
                LayoutOrder = 2,
                Size = UDim2.new(0, 0, 0, 22),
                BackgroundColor3 = p1.RarityColor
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
                    Padding = UDim.new(0, 4)
                }),
                CurrencyIcon = src.createElement("ImageLabel", {
                    SizeConstraint = "RelativeYY",
                    ScaleType = "Fit",
                    BackgroundTransparency = 1,
                    LayoutOrder = -1,
                    ZIndex = 2,
                    Size = UDim2.new(1, 0, 1, 0),
                    Image = p1.Currency.Icon
                }, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    })
                }),
                PriceText = src.createElement("TextLabel", {
                    TextSize = 11,
                    TextWrapped = false,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    LayoutOrder = 2,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    Text = StringUtil.formatNumberWithCommas(p1.Currency.Price),
                    Font = Enum.Font.SourceSansBold,
                    TextColor3 = ColorUtil.WHITE,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center
                })
            })
        })
    })
    t4.BottomBorder = src.createElement("Frame", {
        BorderSizePixel = 0,
        ZIndex = 3,
        Size = UDim2.fromScale(1, 0.02),
        Position = UDim2.fromScale(0, 1),
        AnchorPoint = Vector2.new(0, 1),
        BackgroundColor3 = p1.RarityColor
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 10)
        })
    })

    local v20 = not v4 and p1.MaxPurchases >= 1

    if v20 then
        local t17 = {
            AnchorPoint = Vector2.new(0, 0),
            Position = UDim2.fromScale(0.06, 0.04),
            Size = UDim2.new(1, 0, 0.07, 0)
        }
        local MaxPurchases, TimesPurchased = p1.MaxPurchases, p1.TimesPurchased

        if TimesPurchased == nil then
            TimesPurchased = 0
        end

        t17.Text = "<b>" .. tostring(MaxPurchases - TimesPurchased) .. "/" .. tostring(p1.MaxPurchases) .. " Left</b>"
        t17.Font = Enum.Font.Roboto
        t17.RichText = true
        t17.TextScaled = true
        t17.TextXAlignment = Enum.TextXAlignment.Left
        t17.BackgroundTransparency = 1
        t17.BorderSizePixel = 0
        t17.TextTransparency = 0.3
        t17.TextColor3 = ColorUtil.WHITE
        t17.ZIndex = 15
        v20 = src.createFragment({
            PurchasesLeft = src.createElement("TextLabel", t17, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = DeviceUtil.isSmallScreen() and 14 or 30
                })
            })
        })
    end

    if v20 then
        t4[v13 + 1] = v20
    end

    return src.createElement("ImageButton", t3, t4)
end

return {
    ShopItemTile = src2.new(src)(v1)
}
