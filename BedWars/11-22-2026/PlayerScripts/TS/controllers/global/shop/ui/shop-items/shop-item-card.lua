-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty, AudioManager = out.ColorUtil, out.DeviceUtil, out.Empty, out.AudioManager
local UIUtil = out.UIUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService, UserInputService = services.Players, services.TweenService, services.UserInputService
local ItemViewport = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "inventory", "ui", "item-viewport").ItemViewport
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "merchant", "merchant-types")
local discountColor, discountImage = v1.discountColor, v1.discountImage
local ShopItemLockCause = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shop", "shop-item-lock-cause").ShopItemLockCause
local TaxTheme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shop", "shop-tax-util").TaxTheme
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tutorial", "beginner-tutorial-shop")
local BEGINNER_TUTORIAL_SHOP_TARGET_ATTRIBUTE, getBeginnerTutorialPurchasedAttribute, isBeginnerTutorialShopItem = v2.BEGINNER_TUTORIAL_SHOP_TARGET_ATTRIBUTE, v2.getBeginnerTutorialPurchasedAttribute, v2.isBeginnerTutorialShopItem
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local BedwarsShopItemCard = src.Component:extend("BedwarsShopItemCard")

function BedwarsShopItemCard.init(p1, _) -- line: 35
    -- upvalues: Maid (copy), src (copy)
    p1.ref = src.createRef()
    p1.scaleRef = src.createRef()
    p1.maid = Maid.new()
    p1:setState({
        tutorialHighlighted = false,
        tutorialLocked = false,
        tutorialPurchased = false
    })
end

function BedwarsShopItemCard.didMount(p3) -- line: 45
    -- upvalues: AudioManager (copy), UIUtil (copy), Players (copy), UserInputService (copy), GameSound (copy), BEGINNER_TUTORIAL_SHOP_TARGET_ATTRIBUTE (copy), getBeginnerTutorialPurchasedAttribute (copy), isBeginnerTutorialShopItem (copy)
    if UserInputService.GamepadEnabled and not UserInputService.MouseEnabled then
        local v3 = p3.ref:getValue()

        if v3 then
            p3.maid:GiveTask(v3.SelectionGained:Connect(function() -- line: 49
                -- upvalues: p3 (copy), AudioManager (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.UI_CLICK)
                p3.props.OnClick()
            end))

            if p3.props.Selected then
                UIUtil:selectGui(v3)
            end
        end
    end

    if not isBeginnerTutorialShopItem(p3.props.ShopItem.itemType) then
        return
    end

    p3.maid:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal(BEGINNER_TUTORIAL_SHOP_TARGET_ATTRIBUTE):Connect(function() -- line: 59
        -- upvalues: p3 (copy)
        p3:updateTutorialState()
    end))

    local v4 = getBeginnerTutorialPurchasedAttribute(p3.props.ShopItem.itemType)

    if v4 ~= "" and v4 then
        p3.maid:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal(v4):Connect(function() -- line: 64
            -- upvalues: p3 (copy)
            p3:updateTutorialState()
        end))
    end

    p3:updateTutorialState()
end

function BedwarsShopItemCard.didUpdate(p4, p5, p6) -- line: 71
    -- upvalues: UIUtil (copy), UserInputService (copy)
    if p6.tutorialHighlighted ~= p4.state.tutorialHighlighted then
        p4:updateHighlightTween()
    end

    if not p5.Selected and p4.props.Selected and UserInputService.GamepadEnabled and not UserInputService.MouseEnabled then
        local v5 = p4.ref:getValue()

        if v5 then
            UIUtil:selectGui(v5)
        end
    end
end

function BedwarsShopItemCard.willUnmount(p7) -- line: 82
    p7:stopHighlightTween()
    p7.maid:DoCleaning()
end

function BedwarsShopItemCard.updateTutorialState(p8) -- line: 86
    -- upvalues: Players (copy), BEGINNER_TUTORIAL_SHOP_TARGET_ATTRIBUTE (copy), getBeginnerTutorialPurchasedAttribute (copy), isBeginnerTutorialShopItem (copy)
    local Attribute = Players.LocalPlayer:GetAttribute(BEGINNER_TUTORIAL_SHOP_TARGET_ATTRIBUTE)
    local v6 = getBeginnerTutorialPurchasedAttribute(p8.props.ShopItem.itemType)
    local v7 = Attribute == p8.props.ShopItem.itemType
    local v8 = v6 ~= nil and Players.LocalPlayer:GetAttribute(v6) == true
    local v9 = Attribute ~= nil and isBeginnerTutorialShopItem(p8.props.ShopItem.itemType) and not v7

    if v7 ~= p8.state.tutorialHighlighted or v9 ~= p8.state.tutorialLocked or v8 ~= p8.state.tutorialPurchased then
        p8:setState({
            tutorialHighlighted = v7,
            tutorialLocked = v9,
            tutorialPurchased = v8
        })
    end
end

function BedwarsShopItemCard.updateHighlightTween(p9) -- line: 100
    -- upvalues: TweenService (copy)
    p9:stopHighlightTween()

    if not p9.state.tutorialHighlighted then
        return nil
    end

    local v10 = p9.scaleRef:getValue()

    if not v10 then
        return nil
    end

    p9.highlightTween = TweenService:Create(v10, TweenInfo.new(0.55, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        Scale = 1.08
    })
    p9.highlightTween:Play()
end

function BedwarsShopItemCard.stopHighlightTween(p10) -- line: 114
    local highlightTween = p10.highlightTween

    if highlightTween ~= nil then
        highlightTween:Cancel()
    end

    local highlightTween2 = p10.highlightTween

    if highlightTween2 ~= nil then
        highlightTween2:Destroy()
    end

    p10.highlightTween = nil

    local v11 = p10.scaleRef:getValue()

    if v11 then
        v11.Scale = 1
    end
end

function BedwarsShopItemCard.getMerchantKitDiscountedItems(_) -- line: 129
    -- upvalues: DeviceUtil (copy), KnitClient (copy), PlaceUtil (copy)
    if DeviceUtil.isHoarceKat() or not PlaceUtil.isGameServer() then
        return {}
    end

    return KnitClient.Controllers.MerchantKitController.discountedItems
end

function BedwarsShopItemCard.render(p12) -- line: 135
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), AudioManager (copy), KnitClient (copy), src (copy), ItemViewport (copy), BedwarsImageId (copy), getItemMeta (copy), discountColor (copy), discountImage (copy), ShopItemLockCause (copy), TaxTheme (copy), GameSound (copy), Theme (copy), images (copy)
    local textPrimary = Theme.textPrimary
    local v12

    for v13, v14 in (p12:getMerchantKitDiscountedItems()) do
        local _ = v13 - 1

        if v14.item.itemType == p12.props.ShopItem.itemType == true then
            v12 = v14
            break
        end

        v12 = nil
    end

    local v15 = if v12 == nil then v12 else v12.tier
    local v16 = if v15 == nil then nil else discountImage[v15]
    local priceMultiplier = p12.props.ShopItem.priceMultiplier

    if priceMultiplier ~= nil then
        if priceMultiplier > 1 then
            textPrimary = Color3.fromRGB(212, 56, 56)
        elseif priceMultiplier < 1 then
            textPrimary = Color3.fromRGB(212, 175, 55)
        end
    end

    local v17 = if DeviceUtil.isHoarceKat() then {} else KnitClient.Controllers.ShopTaxController:getTaxedItems()
    local itemType = p12.props.ShopItem.itemType
    local v18 = table.find(v17, itemType) ~= nil

    if v18 then
        textPrimary = TaxTheme.Outline
    else
        local v19 = v12 and v12.tier

        if v19 ~= 0 and v19 == v19 and v19 then
            textPrimary = discountColor[v12.tier]
        end
    end

    local v20 = if v12 then 2 else 1
    local v21 = if DeviceUtil.isHoarceKat() and math.random() > 0.5 then {
        reason = "",
        buttonColor = Color3.fromRGB(255, 255, 255),
        disabledIcon = BedwarsImageId.LOCK_ART,
        lockCause = ShopItemLockCause.LOCKED
    } else nil

    if p12.props.ShopItem and not DeviceUtil.isHoarceKat() then
        v21 = KnitClient.Controllers.BedwarsShopController:getDisabledStatus(p12.props.ShopItem)
    end

    if if v21 == nil then v21 else v21.lockCause then
        v18 = false
    end

    local v22 = if v21 == nil then v21 else v21.disabledIcon
    local v23, v24

    if v21 then
        textPrimary = Color3.fromRGB(217, 217, 217)
        v23 = 0.5
        v24 = 0.7
    end

    if p12.state.tutorialHighlighted then
        textPrimary = Color3.fromRGB(255, 211, 77)
        v20 = 3
        v23 = 0
        v24 = 0
    end

    local t1 = {
        [src.Ref] = p12.ref,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = if v18 then TaxTheme.Background else ColorUtil.BLACK,
        BackgroundTransparency = 0.6
    }

    t1.LayoutOrder = p12.props.LayoutOrder

    t1[src.Event.Activated] = function() -- line: 244
        -- upvalues: p12 (copy), AudioManager (copy), GameSound (copy)
        if p12.state.tutorialLocked or p12.state.tutorialPurchased then
            return nil
        end

        if p12.props.Selected then
            p12.props.OnRightClick()

            return nil
        end

        AudioManager:playAudio(GameSound.UI_CLICK)
        p12.props.OnClick()
    end

    t1[src.Event.MouseButton2Click] = function() -- line: 255
        -- upvalues: p12 (copy)
        if p12.props.Locked or p12.state.tutorialLocked or p12.state.tutorialPurchased then
            return nil
        end

        p12.props.OnRightClick()
    end

    t1[src.Event.MouseEnter] = function() -- line: 261
    end

    t1[src.Event.MouseLeave] = function() -- line: 262
    end

    local t2 = {
        src.createElement("UIScale", {
            [src.Ref] = p12.scaleRef,
            Scale = 1
        })
    }
    local v25 = #t2
    local t3 = {
        Color = textPrimary,
        Thickness = v20
    }
    local _math = math

    if v23 == nil then
        v23 = 0
    end

    local v26 = p12.props.Locked and 0.6 or 0

    t3.Transparency = _math.max(v23, v26)
    t2[v25 + 1] = src.createElement("UIStroke", t3)

    local v27 = p12.props.ShopItem ~= nil

    if v27 then
        local t4 = {
            ItemType = p12.props.ShopItem.itemType
        }
        local _math = math
        local v28 = if v24 == nil then 0 else v24
        local v29 = p12.props.Locked and 0.6 or 0

        t4.ImageTransparency = _math.max(v28, v29)
        t4.Amount = 1
        t4.Size = UDim2.fromScale(0.8, 0.8)
        t4.Position = UDim2.fromScale(0.5, 0.5)
        t4.AnchorPoint = Vector2.new(0.5, 0.5)
        t4.IgnoreInitialPop = true
        t4.ShowCooldownBar = false
        t4.ZIndex = 2
        v27 = src.createElement(ItemViewport, t4)
    end

    if v27 then
        t2[v25 + 2] = v27
    end

    local _ = #t2
    local t5 = {
        ZIndex = 2,
        Size = UDim2.fromScale(1, 0.35),
        Position = UDim2.fromScale(-0.08, 1.08),
        AnchorPoint = Vector2.new(0, 1)
    }
    local t6 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal"
        })
    }
    local v30 = #t6
    local v31 = v22 ~= nil and src.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 2,
        Size = UDim2.fromScale(0.35, 1),
        Image = v22
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })

    if v31 then
        t6[v30 + 1] = v31
    end

    local v32 = #t6
    local v33 = p12.props.ShopItem ~= nil and p12.props.ShopItem.mechanicItem

    if v33 then
        local t7 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.35, 1)
        }
        local mechanicItemIconOverride = p12.props.ShopItem.mechanicItemIconOverride

        t7.Image = if mechanicItemIconOverride == nil then images.ui.shop.shop_item_placeholder_icon else mechanicItemIconOverride
        t7.BorderSizePixel = 0
        t7.ZIndex = 2
        v33 = src.createElement("ImageLabel", t7, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 0.7517241379310344
            })
        })
    end

    if v33 then
        t6[v32 + 1] = v33
    end

    local v34 = #t6
    local v35 = p12.props.ShopItem ~= nil and p12.props.ShopItem.limitedTimeItem

    if v35 then
        local t8 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.35, 1)
        }
        local limitedTimeItemIconOverride = p12.props.ShopItem.limitedTimeItemIconOverride

        t8.Image = if limitedTimeItemIconOverride == nil then images.ui.shop.shop_item_placeholder_icon else limitedTimeItemIconOverride
        t8.BorderSizePixel = 0
        t8.ZIndex = 2
        v35 = src.createElement("ImageLabel", t8, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 0.7517241379310344
            })
        })
    end

    if v35 then
        t6[v34 + 1] = v35
    end

    local v36 = #t6

    if v12 then
        v12 = v16 ~= nil and src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 2,
            Size = UDim2.fromScale(0.35, 1),
            Image = v16
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 0.7517241379310344
            })
        })
    end

    if v12 then
        t6[v36 + 1] = v12
    end

    t2.ShopIcons = src.createElement(Empty, t5, t6)
    t2.BackgroundGradient = src.createElement("Frame", {
        BorderSizePixel = 0,
        ZIndex = 1,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = ColorUtil.WHITE
    }, {
        src.createElement("UIGradient", {
            Rotation = -90,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(23, 23, 23)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(23, 23, 23))
            }),
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.45),
                NumberSequenceKeypoint.new(0.3, 1),
                NumberSequenceKeypoint.new(1, 1)
            })
        })
    })
    t2.Price = src.createElement(Empty, {
        ZIndex = 2,
        Size = UDim2.fromScale(0.925, 0.25),
        Position = UDim2.fromScale(0.5, 1),
        AnchorPoint = Vector2.new(0.5, 1)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Right",
            Padding = UDim.new(0, 4)
        }),
        src.createElement(Empty, {
            SizeConstraint = "RelativeYY",
            ZIndex = 2,
            Size = UDim2.fromScale(1, 1)
        }, {
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                SizeConstraint = "RelativeYY",
                BorderSizePixel = 0,
                LayoutOrder = 1,
                ZIndex = 2,
                Size = UDim2.fromScale(1.5, 1.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.45),
                ImageTransparency = v24,
                Image = getItemMeta(p12.props.ShopItem.currency).image
            })
        }),
        src.createElement("TextLabel", {
            AutomaticSize = "X",
            TextScaled = true,
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            ZIndex = 2,
            Size = UDim2.fromScale(0, 0.9),
            Text = tostring(p12.props.ShopItem.price),
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextTransparency = v24
        })
    })

    local ShopItem = p12.props.ShopItem

    if ShopItem ~= nil then
        ShopItem = ShopItem.itemType
    end

    if ShopItem == nil then
        ShopItem = ""
    end

    return src.createFragment({
        [ShopItem .. "_ShopItemCard"] = src.createElement("ImageButton", t1, t2)
    })
end

return {
    BedwarsShopItemCard = BedwarsShopItemCard
}
