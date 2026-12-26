-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ConfettiGroup, Countdown, Empty, Padding = out.ConfettiGroup, out.Countdown, out.Empty, out.Padding
local ShineEffect = out.ShineEffect
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local MarketplaceService, Players = services.MarketplaceService, services.Players
local Ripple = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "ripple").Ripple
local GiftUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "gift", "gift-utils").GiftUtils
local RobuxProductType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "store", "store-consts").RobuxProductType
local MarketplaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "marketplace-util").MarketplaceUtil
local BasePurchaseButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "base-purchase-button").BasePurchaseButton
local GiftPurchaseButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "buttons", "gift-purchase-button").GiftPurchaseButton
local gradient = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "gradient")
local Gradient, GradientAnimationType = gradient.Gradient, gradient.GradientAnimationType
local RewardTile = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "reward-tile").RewardTile
local confirmBundlePurchase = RuntimeLib.import(script, script.Parent.Parent, "bundle-confirmation").confirmBundlePurchase

local function v1(p1, p2) -- line: 25
    -- upvalues: ConfettiGroup (copy), Countdown (copy), Empty (copy), Padding (copy), ShineEffect (copy), src (copy), MarketplaceService (copy), Players (copy), Ripple (copy), GiftUtils (copy), RobuxProductType (copy), MarketplaceUtil (copy), BasePurchaseButton (copy), GiftPurchaseButton (copy), Gradient (copy), GradientAnimationType (copy), RewardTile (copy), confirmBundlePurchase (copy)
    local v2, v3 = p2.useState, p2.useEffect
    local Contents = p1.Contents

    if Contents ~= nil then
        Contents = Contents.UIGridLayout

        if Contents ~= nil then
            Contents = Contents.FillDirectionMaxCells
        end
    end

    if Contents == nil then
        Contents = p1.Contents

        if Contents ~= nil then
            Contents = Contents.Description
        end

        Contents = if Contents then 3 else 6
    end

    local Contents2 = p1.Contents

    if Contents2 ~= nil then
        Contents2 = Contents2.Rewards

        if Contents2 ~= nil then
            Contents2 = #Contents2
        end
    end

    if Contents2 == nil then
        Contents2 = 0
    end

    local Contents3 = p1.Contents

    if Contents3 ~= nil then
        Contents3 = Contents3.Description

        if Contents3 ~= nil then
            Contents3 = #Contents3
        end
    end

    if Contents3 == nil then
        Contents3 = 0
    end

    local v5
    local v7, v8
    local v4 = UDim2.new(1 / Contents, -10 * (Contents - 1) / Contents, if Contents < Contents2 then 0 else 1, if Contents < Contents2 then 76 else 0)
    local v9

    v5, v9 = v2(nil)
    v7 = if Contents < Contents2 then 0.75 else 1
    v2 = v7 * 0.2
    v8 = if Contents < Contents2 then 0.75 else 1
    v7 = v8 * 0.1

    local v10 = if Contents < Contents2 then 0.75 else 1

    v8 = v10 * 0.22

    local v11 = if Contents < Contents2 then 2.2884615384615383 else 2.975
    local v13 = (if Contents < Contents2 then 1.33 else 1) * 0.41

    local v12 = function() -- line: 76
        -- upvalues: p1 (copy), MarketplaceService (copy), Players (copy), GiftUtils (copy), RobuxProductType (copy), confirmBundlePurchase (copy)
        if p1.IsOwned or p1.EndTime ~= nil and os.time() > p1.EndTime then
            return nil
        end

        if p1.OnPurchase then
            p1.OnPurchase()

            return nil
        end

        local function v14() -- line: 88
            -- upvalues: p1 (copy), MarketplaceService (copy), Players (copy), RobuxProductType (copy)
            if p1.Product.ProductType == RobuxProductType.GamePass then
                MarketplaceService:PromptGamePassPurchase(Players.LocalPlayer, p1.Product.ProductId)
            elseif p1.Product.ProductType == RobuxProductType.DevProduct then
                MarketplaceService:PromptProductPurchase(Players.LocalPlayer, p1.Product.ProductId)
            end
        end

        local GiftType = p1.Product.GiftType

        if GiftType and GiftUtils.isBundleGift(GiftType) then
            confirmBundlePurchase(GiftType, v14)
        elseif p1.Product.ProductType == RobuxProductType.GamePass then
            MarketplaceService:PromptGamePassPurchase(Players.LocalPlayer, p1.Product.ProductId)
        elseif p1.Product.ProductType == RobuxProductType.DevProduct then
            MarketplaceService:PromptProductPurchase(Players.LocalPlayer, p1.Product.ProductId)
        end
    end

    if v5 == nil then
        v5 = p1.Product.Price
    end

    v3(function() -- line: 107
        -- upvalues: p1 (copy), v9 (ref), RobuxProductType (copy), MarketplaceUtil (copy)
        v9(nil)

        if p1.Product.ProductType == RobuxProductType.DevProduct then
            MarketplaceUtil.getDevProductInfoAsync(p1.Product.ProductId):andThen(function(p3) -- line: 111
                -- upvalues: v9 (ref)
                if (if p3 == nil then p3 else p3.PriceInRobux) ~= nil then
                    v9(p3.PriceInRobux)
                end
            end):catch(function() -- line: 120
            end)
        elseif p1.Product.ProductType == RobuxProductType.GamePass then
            MarketplaceUtil.getGamePassProductInfoAsync(p1.Product.ProductId):andThen(function(p4) -- line: 123
                -- upvalues: v9 (ref)
                if (if p4 == nil then p4 else p4.PriceInRobux) ~= nil then
                    v9(p4.PriceInRobux)
                end
            end):catch(function() -- line: 132
            end)
        end
    end, {
        p1.Product.ProductId,
        p1.Product.ProductType
    })

    local t1 = {
        Size = p1.Size or UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
        LayoutOrder = p1.LayoutOrder,
        ClipsDescendants = true,
        [src.Event.Activated] = function() -- line: 141
            -- upvalues: p1 (copy)
            local OnClick = p1.OnClick

            if OnClick ~= nil then
                OnClick()
            end
        end,
        Selectable = false
    }

    v3 = {}

    local v15 = #v3
    local AspectRatio = p1.AspectRatio

    if AspectRatio ~= nil then
        v11 = AspectRatio
    end

    local v16 = {
        AspectRatio = v11
    }

    v3[v15 + 1] = src.createElement("UIAspectRatioConstraint", v16)
    v3[v15 + 2] = src.createElement("UICorner", {
        CornerRadius = UDim.new(0, 3)
    })
    v11 = {}
    v11.Color = p1.BackgroundGradient or ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(33, 33, 33)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(41, 44, 59))
    })
    v16 = p1.Effects

    if v16 ~= nil then
        v16 = v16.DisableBGGradientAnim
    end

    if v16 then
        v11.Animation = nil
    else
        v11.Animation = GradientAnimationType.ROTATE
    end

    v11.Rotation = 90
    v3[v15 + 3] = src.createElement(Gradient, v11)
    v11 = p1[src.Children]

    if v11 then
        for v17, v18 in v11 do
            if type(v17) == "number" then
                v3[v15 + 3 + v17] = v18
            else
                v3[v17] = v18
            end
        end
    end

    v15 = #v3
    v11 = p1.BackgroundImage

    if v11 then
        v16 = {
            Size = UDim2.fromScale(1, 1),
            Image = p1.BackgroundImage.Image
        }
        v10 = p1.BackgroundImage.Transparency

        if v10 == nil then
            v10 = 0.95
        end

        v16.ImageTransparency = v10
        v16.BackgroundTransparency = 1
        v16.ScaleType = Enum.ScaleType.Crop
        v11 = src.createFragment({
            BackgroundImage = src.createElement("ImageLabel", v16, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 3)
                })
            })
        })
    end

    if v11 then
        v3[v15 + 1] = v11
    end

    v15 = #v3
    v11 = p1.Effects

    if v11 ~= nil then
        v11 = v11.Ripple
    end

    local BackgroundGradient = v11 and src.createElement(Ripple)

    if BackgroundGradient then
        v3[v15 + 1] = BackgroundGradient
    end

    v15 = #v3
    BackgroundGradient = p1.Effects

    if BackgroundGradient ~= nil then
        BackgroundGradient = BackgroundGradient.ShineEffect
    end

    v11 = BackgroundGradient and src.createElement(ShineEffect)

    if v11 then
        v3[v15 + 1] = v11
    end

    v15 = #v3
    BackgroundGradient = p1.Effects

    if BackgroundGradient ~= nil then
        BackgroundGradient = BackgroundGradient.Confetti
    end

    v11 = BackgroundGradient and src.createElement(ConfettiGroup, {
        Lifetime = 10,
        ConfettiSizeScale = 0.01,
        Direction = UDim2.new(0, 0, 0.6, 0)
    })

    if v11 then
        v3[v15 + 1] = v11
    end

    v15 = #v3
    BackgroundGradient = p1.Discount

    if BackgroundGradient ~= nil then
        BackgroundGradient = BackgroundGradient.OriginalPrice
    end

    v11 = BackgroundGradient ~= nil

    local v19, createElement, v20, v21, v22, v23, v24

    if v11 then
        v11 = v5 ~= nil

        if v11 then
            local t2 = {
                BorderSizePixel = 0,
                Size = UDim2.fromScale(0.25, 0.18),
                Position = UDim2.fromScale(0.95, 0),
                AnchorPoint = Vector2.new(1, 0),
                BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            }

            v23 = {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 2.193548387096774
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 2)
                }),
                (src.createElement(Padding, {
                    Padding = {
                        Horizontal = 8,
                        Vertical = 4
                    }
                }))
            }
            v23.UIGradientTest = src.createElement(Gradient, {
                Rotation = 90,
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 34, 34)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(191, 28, 28))
                })
            })
            v19 = #v23

            if p1.Discount.OriginalPrice ~= nil then
                v21 = src.createFragment
                createElement = src.createElement
                v24 = {
                    BackgroundTransparency = 1,
                    TextXAlignment = "Center",
                    TextScaled = true,
                    Size = UDim2.fromScale(0.95, 0.95),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5)
                }
                v20 = math.round((p1.Discount.OriginalPrice - v5) / p1.Discount.OriginalPrice * 100)
                v24.Text = "-" .. tostring(v20) .. "%"
                v24.TextColor3 = Color3.fromRGB(255, 255, 255)
                v24.FontFace = Font.fromName("Roboto", Enum.FontWeight.ExtraBold)
                v21 = v21({
                    createElement("TextLabel", v24, {
                        src.createElement("UIStroke", {
                            Transparency = 0.45,
                            Thickness = 1.5,
                            Color = Color3.fromRGB(0, 0, 0)
                        })
                    })
                })
            else
                v21 = false
            end

            if v21 then
                v23[v19 + 1] = v21
            end

            v22 = src.createFragment({
                DiscountContainer = src.createElement("Frame", t2, v23)
            })
        else
            v22 = v11
        end
    else
        v22 = v11
    end

    if v22 then
        v3[v15 + 1] = v22
    end

    v15 = #v3
    v22 = {
        Size = UDim2.new(1, 0, 1, 0)
    }
    v23 = src.createElement
    v21 = {
        PaddingLeft = UDim.new(0.055, 0),
        PaddingRight = UDim.new(0.055, 0)
    }
    v21.PaddingBottom = UDim.new(Contents < Contents2 and 0.06 or 0.08, 0)
    v21.PaddingTop = UDim.new(Contents < Contents2 and 0.06 or 0.08, 0)
    v15 = {
        v23("UIPadding", v21),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Bottom",
            SortOrder = "LayoutOrder",
            VerticalFlex = Enum.UIFlexAlignment.SpaceAround
        })
    }
    Contents2 = #v15
    v23 = p1.Title ~= nil and src.createFragment({
        Title = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextXAlignment = "Left",
            TextScaled = true,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, v2),
            Text = p1.Title,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        }, {
            UIGradientTest = src.createElement(Gradient, {
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 231, 159)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 200, 63))
                })
            })
        })
    })

    if v23 then
        v15[Contents2 + 1] = v23
    end

    Contents2 = #v15
    v23 = p1.EndTime ~= nil and src.createElement(Countdown, {
        EndTime = p1.EndTime,
        PreText = "<font transparency=\"" .. tostring(0.2) .. "\">⌛ Expires In: </font>",
        TextLabel = {
            LayoutOrder = 2,
            Size = UDim2.fromScale(0, v7),
            AutomaticSize = Enum.AutomaticSize.X,
            TextXAlignment = Enum.TextXAlignment.Left,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        }
    })

    if v23 then
        v15[Contents2 + 1] = v23
    end

    Contents2 = #v15
    v23 = {
        LayoutOrder = 4
    }
    v19 = UDim2.fromScale

    if p1.EndTime ~= nil then
        v7 = 0
    end

    v23.Size = v19(1, v13 + v7)

    local v26 = {}

    v7 = #v26
    v2 = {}
    v19 = p1.Contents

    if v19 ~= nil then
        v19 = v19.Description
    end

    v2.FillDirection = v19 and "Horizontal" or "Vertical"
    v2.SortOrder = "LayoutOrder"
    v2.Padding = UDim.new(0, 12)
    v26[v7 + 1] = src.createElement("UIListLayout", v2)
    v19 = p1.Contents

    if v19 ~= nil then
        v19 = v19.Description
    end

    local new, v27

    if v19 then
        local Contents = p1.Contents

        if Contents ~= nil then
            Contents = Contents.Rewards
        end

        local t3 = {
            Size = UDim2.new(Contents and 0.45 or 1, 0, 1, 0),
            LayoutOrder = 2
        }

        Contents = p1.Contents

        if Contents ~= nil then
            Contents = Contents.Description

            if Contents ~= nil then
                local Contents2 = Contents3

                new = function(p5, p6) -- line: 397
                    -- upvalues: Contents2 (copy), src (copy)
                    return src.createElement("TextLabel", {
                        BackgroundTransparency = 1,
                        TextXAlignment = "Left",
                        RichText = true,
                        TextScaled = true,
                        LineHeight = 1.25,
                        Size = UDim2.new(1, 0, 1 / Contents2, -8 * (Contents2 - 1) / Contents2),
                        Text = p5,
                        TextColor3 = Color3.fromRGB(255, 255, 255),
                        FontFace = Font.fromName("Roboto", Enum.FontWeight.Medium),
                        LayoutOrder = p6
                    }, {
                        src.createElement("UITextSizeConstraint", {
                            MaxTextSize = 24
                        })
                    })
                end

                createElement = table.create(#Contents)

                for v29, v30 in Contents do
                    createElement[v29] = new(v30, v29 - 1, Contents)
                end

                Contents = createElement
            end
        end

        new = {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0, 8)
            })
        }
        createElement = #new

        for v31, v32 in Contents do
            new[createElement + v31] = v32
        end

        v27 = src.createElement(Empty, t3, new)
    else
        v27 = v19
    end

    if v27 then
        v26[v7 + 2] = v27
    end

    v7 = #v26
    v27 = p1.Contents

    if v27 ~= nil then
        v27 = v27.Rewards
    end

    local Contents4, v33

    if v27 then
        local Contents2 = p1.Contents

        if Contents2 ~= nil then
            Contents2 = #Contents2.Rewards
        end

        if Contents < Contents2 then
            Contents4 = p1.Contents

            if Contents4 ~= nil then
                Contents4 = Contents4.Description
            end

            v24 = if Contents4 then 0.55 else 1
            Contents4 = p1.Contents

            if Contents4 ~= nil then
                Contents4 = Contents4.Description
            end

            local t4 = {
                Size = UDim2.new(v24, 0, 1, Contents4 and -6 or 0),
                LayoutOrder = 2,
                BorderSizePixel = 0,
                BackgroundTransparency = 1,
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                CanvasSize = UDim2.fromScale(1, 1),
                ScrollBarThickness = 3,
                ScrollBarImageTransparency = 0.3,
                ScrollingDirection = Enum.ScrollingDirection.Y
            }
            local t5 = {}

            Contents4 = #t5

            local AspectRatio = p1.AspectRatio
            local new2 = UDim.new

            v20 = if AspectRatio ~= 0 and AspectRatio == AspectRatio and AspectRatio then p1.AspectRatio / 2.5 * 16 else 16

            local v34 = {
                PaddingRight = new2(0, v20),
                PaddingLeft = UDim.new(0, 2),
                PaddingTop = UDim.new(0, 6)
            }

            t5[Contents4 + 1] = src.createElement("UIPadding", v34)
            AspectRatio = {
                FillDirection = "Horizontal",
                VerticalAlignment = "Top",
                SortOrder = "LayoutOrder",
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                FillDirectionMaxCells = Contents,
                CellSize = v4,
                CellPadding = UDim2.new(0, 10, 0, 10)
            }
            v34 = p1.Contents.UIGridLayout

            if v34 then
                for v35, v36 in v34 do
                    AspectRatio[v35] = v36
                end
            end

            t5[Contents4 + 2] = src.createElement("UIGridLayout", AspectRatio)
            AspectRatio = p1.Contents

            if AspectRatio ~= nil then
                AspectRatio = AspectRatio.Rewards

                if AspectRatio ~= nil then
                    v34 = function(p7) -- line: 500
                        -- upvalues: src (copy), RewardTile (copy)
                        return src.createElement(RewardTile, {
                            Reward = p7
                        })
                    end

                    new2 = table.create(#AspectRatio)

                    for v38, v39 in AspectRatio do
                        local _ = v38 - 1

                        new2[v38] = src.createElement(RewardTile, {
                            Reward = v39
                        })
                    end

                    AspectRatio = new2
                end
            end

            for v40, v41 in AspectRatio do
                t5[Contents4 + 2 + v40] = v41
            end

            new = src.createElement("ScrollingFrame", t4, t5)
        else
            Contents4 = p1.Contents

            if Contents4 ~= nil then
                Contents4 = Contents4.Description
            end

            v24 = if Contents4 then 0.55 else 1
            Contents4 = p1.Contents

            if Contents4 ~= nil then
                Contents4 = Contents4.Description
            end

            local t6 = {
                Size = UDim2.new(v24, 0, 1, Contents4 and -6 or 0),
                LayoutOrder = 2
            }
            local t7 = {}

            Contents4 = #t7

            local AspectRatio = p1.AspectRatio
            local new2 = UDim.new

            v20 = if AspectRatio ~= 0 and AspectRatio == AspectRatio and AspectRatio then p1.AspectRatio / 2.5 * 16 else 16

            local v42 = {
                PaddingRight = new2(0, v20)
            }

            t7[Contents4 + 1] = src.createElement("UIPadding", v42)
            AspectRatio = {
                FillDirection = "Horizontal",
                VerticalAlignment = "Top",
                SortOrder = "LayoutOrder",
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                FillDirectionMaxCells = Contents,
                CellSize = v4,
                CellPadding = UDim2.new(0, 10, 0, 10)
            }
            v42 = p1.Contents.UIGridLayout

            if v42 then
                for v43, v44 in v42 do
                    AspectRatio[v43] = v44
                end
            end

            t7[Contents4 + 2] = src.createElement("UIGridLayout", AspectRatio)
            AspectRatio = p1.Contents

            if AspectRatio ~= nil then
                AspectRatio = AspectRatio.Rewards

                if AspectRatio ~= nil then
                    v42 = function(p8) -- line: 557
                        -- upvalues: src (copy), RewardTile (copy)
                        return src.createElement(RewardTile, {
                            Reward = p8
                        })
                    end

                    new2 = table.create(#AspectRatio)

                    for v46, v47 in AspectRatio do
                        local _ = v46 - 1

                        new2[v46] = src.createElement(RewardTile, {
                            Reward = v47
                        })
                    end

                    AspectRatio = new2
                end
            end

            for v48, v49 in AspectRatio do
                t7[Contents4 + 2 + v48] = v49
            end

            new = src.createElement(Empty, t6, t7)
        end

        local t8 = {}

        t8[#t8 + 1] = new
        v33 = src.createFragment(t8)
    else
        v33 = v27
    end

    if v33 then
        v26[v7 + 1] = v33
    end

    v15[Contents2 + 1] = src.createElement(Empty, v23, v26)
    v15[Contents2 + 2] = src.createElement(Empty, {
        LayoutOrder = 5,
        Size = UDim2.fromScale(1, 0.01)
    })
    v33 = {
        LayoutOrder = 10,
        Size = UDim2.fromScale(1, v8)
    }

    local t9 = {}

    v26 = #t9
    v8 = {
        FillDirection = "Horizontal",
        HorizontalAlignment = "Right",
        SortOrder = "LayoutOrder"
    }
    v7 = p1.AspectRatio
    new = UDim.new
    Contents4 = if v7 ~= 0 and v7 == v7 and v7 then p1.AspectRatio / 2.5 * 16 else 16
    v8.Padding = new(0, Contents4)
    t9[v26 + 1] = src.createElement("UIListLayout", v8)
    v8 = p1.Product.GiftType

    if v8 then
        new = src.createElement
        Contents4 = {
            ZIndex = 2,
            GiftType = p1.Product.GiftType
        }
        Contents4.GamepadShouldAutoSelect = p1.IsOwned and p1.GamepadShouldAutoSelect
        v8 = new(GiftPurchaseButton, Contents4)
    end

    if v8 then
        t9[v26 + 2] = v8
    end

    v26 = #t9

    local v50

    if p1.IsOwned then
        v50 = src.createElement("TextLabel", {
            Text = "OWNED",
            TextXAlignment = "Center",
            TextScaled = true,
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            ZIndex = 3,
            Size = UDim2.fromScale(0.3, 1),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        })
    elseif v5 ~= nil then
        v8 = {
            Price = v5,
            OnClick = v12
        }

        if p1.Discount then
            v7 = {}
            v4 = p1.Discount

            if v4 ~= nil then
                v4 = v4.OriginalPrice
            end

            v7.OriginalPrice = v4
        else
            v7 = nil
        end

        v8.Discount = v7
        v8.ZIndex = 2
        v8.TextPositionScaleShift = 0.05
        v8.Effects = {
            Shine = true
        }
        v8.GamepadShouldAutoSelect = p1.GamepadShouldAutoSelect
        v50 = src.createElement(BasePurchaseButton, v8)
    end

    if v50 then
        t9[v26 + 1] = v50
    end

    v15.PurchaseButtons = src.createElement(Empty, v33, t9)
    v3.Content = src.createElement(Empty, v22, v15)

    return src.createFragment({
        Card = src.createElement("ImageButton", t1, v3)
    })
end

return {
    RobuxStoreBannerCard = src2.new(src)(v1)
}
