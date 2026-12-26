-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty, AudioManager = out.ColorUtil, out.DeviceUtil, out.Empty, out.AudioManager
local UIUtil = out.UIUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local MarketplaceService, Players, TweenService = services.MarketplaceService, services.Players, services.TweenService
local Badge = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "badge").Badge
local BasePurchaseButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "base-purchase-button").BasePurchaseButton
local GiftPurchaseButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "buttons", "gift-purchase-button").GiftPurchaseButton
local Gradient = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "gradient").Gradient
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local RobuxProductType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "store", "store-consts").RobuxProductType
local UgcMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ugc", "ugc-meta").UgcMeta
local MarketplaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "marketplace-util").MarketplaceUtil

local function v1(p1, p2) -- line: 25
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), AudioManager (copy), UIUtil (copy), src (copy), MarketplaceService (copy), Players (copy), TweenService (copy), Badge (copy), BasePurchaseButton (copy), GiftPurchaseButton (copy), Gradient (copy), BedwarsImageId (copy), default (copy), GameSound (copy), RobuxProductType (copy), UgcMeta (copy), MarketplaceUtil (copy)
    local useState, useValue, useEffect = p2.useState, p2.useValue, p2.useEffect
    local v2 = src.createRef()
    local v3, v4 = useState(false)
    local v5, v6 = useState(nil)
    local v7 = useValue(src.createRef())
    local v8 = src.createRef()
    local AspectRatio = p1.AspectRatio

    if AspectRatio == nil then
        AspectRatio = 0.8043478260869565
    end

    local v9 = UDim2.fromScale(1.45, 1.45)

    local function v10() -- line: 41
        -- upvalues: p1 (copy), MarketplaceService (copy), Players (copy), default (copy), RobuxProductType (copy)
        if p1.Product.ProductType == RobuxProductType.GamePass then
            MarketplaceService:PromptGamePassPurchase(Players.LocalPlayer, p1.Product.ProductId)
        elseif p1.Product.ProductType == RobuxProductType.DevProduct then
            MarketplaceService:PromptProductPurchase(Players.LocalPlayer, p1.Product.ProductId)
        elseif p1.Product.ProductType == RobuxProductType.BedwarsUGC then
            default.Client:Get("PurchaseUGCRequest"):SendToServer({
                ugcType = p1.Product.UgcType
            })
        end
    end

    useEffect(function() -- line: 68
        -- upvalues: p1 (copy), v6 (copy), RobuxProductType (copy), MarketplaceUtil (copy)
        v6(nil)

        if p1.Product.ProductType == RobuxProductType.DevProduct then
            MarketplaceUtil.getDevProductInfoAsync(p1.Product.ProductId):andThen(function(p3) -- line: 72
                -- upvalues: v6 (copy)
                if (if p3 == nil then p3 else p3.PriceInRobux) ~= nil then
                    v6(p3.PriceInRobux)
                end
            end):catch(function() -- line: 81
            end)
        elseif p1.Product.ProductType == RobuxProductType.GamePass then
            MarketplaceUtil.getGamePassProductInfoAsync(p1.Product.ProductId):andThen(function(p4) -- line: 84
                -- upvalues: v6 (copy)
                if (if p4 == nil then p4 else p4.PriceInRobux) ~= nil then
                    v6(p4.PriceInRobux)
                end
            end):catch(function() -- line: 93
            end)
        end
    end, { p1.Product })
    useEffect(function() -- line: 96
        -- upvalues: v3 (copy), v7 (copy), v8 (copy), v9 (copy), AudioManager (copy), TweenService (copy), GameSound (copy)
        local v11 = v7.value:getValue()

        if not v11 then
            return nil
        end

        local v12 = v8:getValue()

        if not v12 then
            return nil
        end

        if not v3 then
            TweenService:Create(v11, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
                ImageTransparency = 0,
                Size = v9
            }):Play()
            TweenService:Create(v12, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
                ImageTransparency = 1
            }):Play()

            return
        end

        TweenService:Create(v11, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
            ImageTransparency = 0.4,
            Size = UDim2.fromScale(1.6, 1.6)
        }):Play()
        TweenService:Create(v12, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
            ImageTransparency = 0.2
        }):Play()
        AudioManager:playAudio(GameSound.UI_HOVER)
    end, { v3 })
    useEffect(function() -- line: 124
        -- upvalues: p1 (copy), v2 (copy), DeviceUtil (copy), UIUtil (copy)
        if p1.GamepadShouldAutoSelect and DeviceUtil.isGamepadControls() and not DeviceUtil.isHoarceKat() then
            UIUtil:selectGui((v2:getValue()))
        end
    end, {})

    local t1 = {
        Size = p1.Size or UDim2.fromScale(1, 1)
    }
    local t2 = {}
    local v14 = #t2
    local v15 = p1.New and src.createElement(Badge, {
        Text = "NEW",
        Size = UDim2.fromScale(0.2, 0.2),
        FrameProps = {
            Position = UDim2.fromScale(0, 0),
            AnchorPoint = Vector2.new(0.4, 0.25)
        }
    })

    if v15 then
        t2[v14 + 1] = v15
    end

    local v16 = #t2
    local v17 = p1.OnClick and src.createFragment({
        PreviewIndicator = src.createElement("ImageLabel", {
            [src.Ref] = v8,
            Size = UDim2.fromScale(0.4, 0.4),
            ScaleType = Enum.ScaleType.Fit,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Image = BedwarsImageId.EYE_SOLID,
            ImageColor3 = ColorUtil.WHITE,
            ImageTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            ZIndex = 10
        })
    })

    if v17 then
        t2[v16 + 1] = v17
    end

    local _ = #t2
    local t3 = {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
        ClipsDescendants = true,
        [src.Event.Activated] = function() -- line: 171
            -- upvalues: p1 (copy)
            local OnClick = p1.OnClick

            if OnClick ~= nil then
                OnClick()
            end
        end,
        [src.Event.MouseEnter] = function() -- line: 177
            -- upvalues: v4 (copy)
            v4(true)
        end,
        [src.Event.MouseLeave] = function() -- line: 180
            -- upvalues: v4 (copy)
            v4(false)
        end,
        Selectable = false
    }
    local t4 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = AspectRatio
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement(Gradient, {
            Rotation = 90,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(33, 33, 33)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(41, 44, 59))
            })
        }),
        BottomGlow = src.createElement("Frame", {
            BorderSizePixel = 0,
            ZIndex = 2,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 6)
            }),
            src.createElement(Gradient, {
                Rotation = 90,
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(33, 33, 33)),
                    ColorSequenceKeypoint.new(1, if p1.IsOwned then Color3.fromRGB(33, 33, 33) else Color3.fromRGB(176, 160, 84))
                }),
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, p1.IsOwned and 0.75 or 1),
                    NumberSequenceKeypoint.new(0.6, p1.IsOwned and 0.75 or 1),
                    NumberSequenceKeypoint.new(1, 0.75)
                })
            })
        })
    }
    local v19 = #t4
    local v20 = p1.Title ~= nil and src.createFragment({
        Title = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextXAlignment = "Center",
            TextScaled = true,
            LayoutOrder = 1,
            ZIndex = 2,
            Size = UDim2.fromScale(0.88, 0.18),
            Position = UDim2.fromScale(0.5, 0.05),
            AnchorPoint = Vector2.new(0.5, 0),
            Text = p1.Title,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        }, {
            UIGradientTest = src.createElement(Gradient, {
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 231, 159)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 200, 63))
                })
            }),
            src.createElement("UIStroke", {
                Transparency = 0.2,
                Color = Color3.fromRGB(25, 25, 25)
            })
        })
    })

    if v20 then
        t4[v19 + 1] = v20
    end

    local v21 = #t4
    local t7 = {
        Image = p1.Image,
        Size = v9,
        Position = UDim2.fromScale(0.5, 0.58),
        AnchorPoint = Vector2.new(0.5, 0.5),
        ScaleType = Enum.ScaleType.Fit,
        BackgroundTransparency = 1,
        [src.Ref] = v7.value
    }
    local ProductImageProps = p1.ProductImageProps

    if ProductImageProps then
        for v22, v23 in ProductImageProps do
            t7[v22] = v23
        end
    end

    t7.ZIndex = 1
    t4.ProductImage = src.createElement("ImageLabel", t7)

    local v24 = not p1.DisablePurchase

    if v24 then
        local t8 = {
            LayoutOrder = 10,
            ZIndex = 3,
            Size = UDim2.fromScale(0.85, p1.IsOwned and 0.145 or 0.18),
            Position = UDim2.fromScale(0.5, p1.IsOwned and 0.95 or 0.98),
            AnchorPoint = Vector2.new(0.5, 1)
        }
        local t9 = {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                HorizontalAlignment = "Right",
                VerticalAlignment = "Bottom",
                SortOrder = "LayoutOrder",
                VerticalFlex = "Fill",
                HorizontalFlex = "Fill",
                Padding = UDim.new(0, AspectRatio / 2.5 * 16)
            })
        }
        local v25 = #t9
        local createElement, GiftPurchaseButton2, t10, v26, v27

        if p1.Product.ProductType == RobuxProductType.BedwarsUGC then
            v27 = false
        else
            local GiftType = p1.Product.GiftType

            if GiftType then
                createElement = src.createElement
                GiftPurchaseButton2 = GiftPurchaseButton
                t10 = {
                    ZIndex = 3,
                    GiftType = p1.Product.GiftType
                }
                v26 = if p1.IsOwned then p1.GamepadShouldAutoSelect else false
                t10.GamepadShouldAutoSelect = v26
                v27 = createElement(GiftPurchaseButton2, t10)
            else
                v27 = GiftType
            end
        end

        if v27 then
            t9[v25 + 1] = v27
        end

        local v28 = #t9
        local v29

        if p1.IsOwned then
            v29 = src.createElement("TextLabel", {
                Text = "OWNED",
                TextXAlignment = "Center",
                TextScaled = true,
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                ZIndex = 3,
                Size = UDim2.fromScale(0.3, 0.3),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
            })
        else
            local t11 = {
                Size = UDim2.fromScale(0.6, 1)
            }
            local Price

            if p1.Product.ProductType == RobuxProductType.GamePass or p1.Product.ProductType == RobuxProductType.DevProduct then
                Price = if v5 ~= nil then v5 else p1.Product.Price
            elseif p1.Product.ProductType == RobuxProductType.BedwarsUGC then
                Price = p1.Product.Price

                if Price == nil then
                    Price = UgcMeta[p1.Product.UgcType].basePrice
                end
            else
                Price = 0
            end

            t11.Price = Price
            t11.OnClick = v10

            local t12

            if p1.Discount then
                t12 = {}

                local Discount = p1.Discount

                if Discount ~= nil then
                    Discount = Discount.OriginalPrice
                end

                t12.OriginalPrice = Discount
            end

            t11.Discount = t12
            t11.GamepadShouldAutoSelect = p1.GamepadShouldAutoSelect
            t11.ZIndex = 3
            v29 = src.createElement(BasePurchaseButton, t11)
        end

        t9[v28 + 1] = v29
        v24 = src.createFragment({
            PurchaseButtons = src.createElement(Empty, t8, t9)
        })
    end

    if v24 then
        t4[v21 + 1] = v24
    end

    t2.Card = src.createElement("ImageButton", t3, t4)

    return src.createFragment({
        RobuxStoreItemCard = src.createElement(Empty, t1, t2)
    })
end

return {
    RobuxStoreItemShowcaseCard = src2.new(src)(v1)
}
