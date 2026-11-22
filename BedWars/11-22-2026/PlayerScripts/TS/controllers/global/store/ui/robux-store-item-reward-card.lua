-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Empty, AudioManager = out.Empty, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService = services.Players, services.TweenService
local BasePurchaseButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "base-purchase-button").BasePurchaseButton
local BedcoinPurchaseButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "buttons", "bedcoin-purchase-button").BedcoinPurchaseButton
local GiftPurchaseButton = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "buttons", "gift-purchase-button").GiftPurchaseButton
local Gradient = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "gradient").Gradient
local RewardTile = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "reward-tile").RewardTile
local RewardUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward", "reward-utils").RewardUtils
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "store", "store-consts")
local RobuxProductType, StoreCurrency = v1.RobuxProductType, v1.StoreCurrency
local MarketplaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "marketplace-util").MarketplaceUtil

local function v2(p1, p2) -- line: 22
    -- upvalues: RuntimeLib (copy), Empty (copy), AudioManager (copy), src (copy), Players (copy), TweenService (copy), BasePurchaseButton (copy), BedcoinPurchaseButton (copy), GiftPurchaseButton (copy), Gradient (copy), RewardTile (copy), RewardUtils (copy), GameSound (copy), RobuxProductType (copy), StoreCurrency (copy), MarketplaceUtil (copy)
    local useState, useValue, useEffect = p2.useState, p2.useValue, p2.useEffect
    local v3, v4 = useState(0)
    local v5, v6 = useState(false)
    local v7, v8 = useState(false)
    local v9 = useValue(src.createRef())
    local AspectRatio = p1.AspectRatio

    if AspectRatio == nil then
        AspectRatio = 0.8043478260869565
    end

    local v10 = UDim2.fromScale(1.45, 1.45)

    useEffect(function() -- line: 37
        -- upvalues: v5 (copy), v9 (copy), v10 (copy), AudioManager (copy), TweenService (copy), GameSound (copy)
        local v11 = v9.value:getValue()

        if not v11 then
            return nil
        end

        if v5 then
            TweenService:Create(v11, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
                Size = UDim2.fromScale(1.6, 1.6)
            }):Play()
            AudioManager:playAudio(GameSound.UI_HOVER)
        else
            TweenService:Create(v11, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
                Size = v10
            }):Play()
        end
    end, { v5 })
    useEffect(function() -- line: 53
        -- upvalues: p1 (copy), v8 (copy)
        local IsOwned = p1.IsOwned

        if IsOwned == nil then
            IsOwned = false
        end

        v8(IsOwned)

        return function() -- line: 59
        end
    end, { p1.IsOwned })
    useEffect(function() -- line: 62
        -- upvalues: p1 (copy), v4 (copy), v8 (copy), RuntimeLib (copy), Players (copy), RewardUtils (copy), RobuxProductType (copy), MarketplaceUtil (copy)
        local RobuxProduct = p1.RobuxProduct

        if RobuxProduct ~= nil then
            RobuxProduct = RobuxProduct.ProductType
        end

        if RobuxProduct == RobuxProductType.DevProduct then
            MarketplaceUtil.getDevProductInfoAsync(p1.RobuxProduct.ProductId):andThen(function(p3) -- line: 69
                -- upvalues: v4 (copy)
                local v12 = if p3 == nil then p3 else p3.PriceInRobux

                if v12 ~= 0 and v12 == v12 and v12 then
                    v4(p3.PriceInRobux)
                end
            end)
        else
            local RobuxProduct = p1.RobuxProduct

            if RobuxProduct ~= nil then
                RobuxProduct = RobuxProduct.ProductType
            end

            if RobuxProduct == RobuxProductType.GamePass then
                MarketplaceUtil.getGamePassProductInfoAsync(p1.RobuxProduct.ProductId):andThen(function(p4) -- line: 86
                    -- upvalues: v4 (copy)
                    local v13 = if p4 == nil then p4 else p4.PriceInRobux

                    if v13 ~= 0 and v13 == v13 and v13 then
                        v4(p4.PriceInRobux)
                    end
                end)
            end
        end

        local v14 = RuntimeLib.Promise.new(function(p5, p6) -- line: 98
            -- upvalues: p1 (copy), Players (copy), RewardUtils (copy)
            if p1.IsOwned then
                p6()

                return nil
            end

            p5((RewardUtils.playerOwnsReward(Players.LocalPlayer, p1.Reward)))
        end):andThen(function(p7) -- line: 106
            -- upvalues: v8 (copy)
            v8(p7)
        end):catch(function(p8) -- line: 109
            print(p8)
        end)

        return function() -- line: 112
            -- upvalues: v14 (copy)
            v14:cancel()
        end
    end, { p1.Reward })

    local t1 = {
        Size = p1.Size or UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
        ClipsDescendants = true,
        [src.Event.MouseEnter] = function() -- line: 121
            -- upvalues: v6 (copy)
            v6(true)
        end,
        [src.Event.MouseLeave] = function() -- line: 124
            -- upvalues: v6 (copy)
            v6(false)
        end,
        LayoutOrder = p1.LayoutOrder,
        Selectable = false
    }
    local t2 = {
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
                ColorSequenceKeypoint.new(1, if p1.Highlight then RewardUtils.getRewardColors(p1.Reward).borderColor else Color3.fromRGB(41, 44, 59))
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
                    ColorSequenceKeypoint.new(1, if v7 then Color3.fromRGB(33, 33, 33) else RewardUtils.getRewardColors(p1.Reward).backgroundColor)
                }),
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, v7 and 0.75 or 1),
                    NumberSequenceKeypoint.new(0.6, v7 and 0.75 or 1),
                    NumberSequenceKeypoint.new(1, 0.75)
                })
            })
        })
    }
    local v19 = #t2
    local v20 = p1.Reward ~= nil and src.createFragment({
        RewardType = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextXAlignment = "Right",
            TextScaled = true,
            LayoutOrder = 1,
            TextTransparency = 0.3,
            ZIndex = 2,
            Size = UDim2.fromScale(0.88, 0.085),
            Position = UDim2.fromScale(0.5, 0.05),
            AnchorPoint = Vector2.new(0.5, 0),
            Text = RewardUtils.getRewardType(p1.Reward),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        }, {
            src.createElement("UIStroke", {
                Transparency = 0.2,
                Color = Color3.fromRGB(25, 25, 25)
            })
        })
    })

    if v20 then
        t2[v19 + 1] = v20
    end

    t2[#t2 + 1] = src.createElement(RewardTile, {
        ZIndex = 3,
        Reward = p1.Reward,
        ImageButtonProps = {
            Size = UDim2.new(0.85, 0, 0.45, 0),
            Position = UDim2.fromScale(0.5, 0.44),
            AnchorPoint = Vector2.new(0.5, 0.5)
        }
    })

    local t6 = {
        LayoutOrder = 10,
        ZIndex = 3,
        Size = UDim2.fromScale(0.85, v7 and 0.145 or 0.18),
        Position = UDim2.fromScale(0.5, v7 and 0.94 or 0.94),
        AnchorPoint = Vector2.new(0.5, 1)
    }
    local t7 = {}
    local v21 = #t7
    local t8 = {
        FillDirection = "Horizontal",
        SortOrder = "LayoutOrder",
        VerticalFlex = "Fill"
    }
    local RobuxProduct = p1.RobuxProduct

    if RobuxProduct ~= nil then
        RobuxProduct = RobuxProduct.GiftType
    end

    t8.HorizontalFlex = RobuxProduct and "Fill" or "SpaceEvenly"
    t8.Padding = UDim.new(0, AspectRatio / 2.5 * 16)
    t7[v21 + 1] = src.createElement("UIListLayout", t8)

    local RobuxProduct2 = p1.RobuxProduct

    if RobuxProduct2 ~= nil then
        RobuxProduct2 = RobuxProduct2.GiftType
    end

    local v22 = RobuxProduct2 and src.createElement(GiftPurchaseButton, {
        ZIndex = 3,
        GiftType = p1.RobuxProduct.GiftType,
        GamepadShouldAutoSelect = p1.GamepadShouldAutoSelect and v7
    })

    if v22 then
        t7[v21 + 2] = v22
    end

    local v23 = #t7
    local v24 = v7 and src.createElement("TextLabel", {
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

    if v24 then
        t7[v23 + 1] = v24
    end

    local v25 = #t7
    local v26 = not v7 and (p1.RobuxProduct or p1.IsFree)

    if v26 then
        local _UDim2 = UDim2
        local RobuxProduct = p1.RobuxProduct

        if RobuxProduct ~= nil then
            RobuxProduct = RobuxProduct.GiftType
        end

        local t9 = {}

        t9.Size = _UDim2.fromScale(RobuxProduct and 0.6 or 1, 1)

        if p1.IsFree then
            v3 = -1
        end

        t9.Price = v3

        t9.OnClick = function() -- line: 254
            -- upvalues: p1 (copy), StoreCurrency (copy)
            p1.OnAttemptPuchase(StoreCurrency.Robux)
        end

        local t10

        if p1.Discount then
            t10 = {}

            local Discount = p1.Discount

            if Discount ~= nil then
                Discount = Discount.OriginalPrice
            end

            t10.OriginalPrice = Discount
        end

        t9.Discount = t10
        t9.Effects = {
            Shine = p1.IsFree
        }
        t9.ZIndex = 3

        local BedcoinProductId = p1.BedcoinProductId

        t9.AspectRatio = BedcoinProductId ~= 0 and BedcoinProductId == BedcoinProductId and not not BedcoinProductId and 2.8333333333333335 or 3.1666666666666665
        t9.GamepadShouldAutoSelect = p1.GamepadShouldAutoSelect
        v26 = src.createElement(BasePurchaseButton, t9)
    end

    if v26 then
        t7[v25 + 1] = v26
    end

    local v27 = #t7
    local v28 = not v7 and p1.BedcoinProductId ~= nil

    if v28 then
        local t11 = {
            BedcoinProductId = p1.BedcoinProductId
        }
        local t12 = {
            ZIndex = 3,
            OnClick = function() -- OnClick | line: 290
                -- upvalues: p1 (copy), StoreCurrency (copy)
                p1.OnAttemptPuchase(StoreCurrency.BedCoin)
            end,
            Size = UDim2.fromScale(p1.RobuxProduct and 0.45 or 0.6, 1)
        }
        local RobuxProduct = p1.RobuxProduct

        if RobuxProduct ~= nil then
            RobuxProduct = RobuxProduct.ProductId
        end

        t12.AspectRatio = RobuxProduct ~= 0 and RobuxProduct == RobuxProduct and not not RobuxProduct and 2.8333333333333335 or 3.1666666666666665
        t11.PurchaseButtonProps = t12

        local GamepadShouldAutoSelect = p1.GamepadShouldAutoSelect

        if GamepadShouldAutoSelect then
            local RobuxProduct = p1.RobuxProduct

            if RobuxProduct ~= nil then
                RobuxProduct = RobuxProduct.ProductId
            end

            t11.GamepadShouldAutoSelect = RobuxProduct == nil
        else
            t11.GamepadShouldAutoSelect = GamepadShouldAutoSelect
        end

        v28 = src.createElement(BedcoinPurchaseButton, t11)
    end

    if v28 then
        t7[v27 + 1] = v28
    end

    t2.PurchaseButtons = src.createElement(Empty, t6, t7)

    return src.createFragment({
        Card = src.createElement("ImageButton", t1, t2)
    })
end

return {
    RobuxStoreItemRewardCard = src2.new(src)(v2)
}
