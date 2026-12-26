-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, DeviceUtil, TooltipContainer, UIUtil = out.AutoSizedText, out.DeviceUtil, out.TooltipContainer, out.UIUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local UserInputService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").UserInputService
local LockerEquippedOverlay = RuntimeLib.import(script, script.Parent.Parent.Parent, "locker", "ui", "locker-equipped-overlay").LockerEquippedOverlay
local LockerUnownedOverlay = RuntimeLib.import(script, script.Parent.Parent.Parent, "locker", "ui", "locker-unowned-overlay").LockerUnownedOverlay
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-meta")
local getItemSkinDisplayName, getItemSkinMeta = v1.getItemSkinDisplayName, v1.getItemSkinMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local CrateItemRarity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-item-rarity").CrateItemRarity
local getCrateItemRarityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-item-rarity-meta").getCrateItemRarityMeta
local ItemSkinViewport = RuntimeLib.import(script, script.Parent, "item-skin-viewport").ItemSkinViewport

local function v2(p1, p2) -- line: 21
    -- upvalues: AutoSizedText (copy), DeviceUtil (copy), TooltipContainer (copy), UIUtil (copy), src (copy), UserInputService (copy), LockerEquippedOverlay (copy), LockerUnownedOverlay (copy), getItemSkinDisplayName (copy), getItemSkinMeta (copy), BedwarsImageId (copy), getItemMeta (copy), CrateItemRarity (copy), getCrateItemRarityMeta (copy), ItemSkinViewport (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v3 = src.createRef()
    local v4 = p1.SelectedItemSkin == p1.ItemSkinType
    local v5 = p1.ItemSkinType == "random"
    local v6 = if v5 then p1.IsRandomized else not p1.IsRandomized and p1.EquipedItemSkin == p1.ItemSkinType
    local ItemSkinType = if p1.ItemSkinType == nil or p1.ItemSkinType == "random" then nil else p1.ItemSkinType
    local v7 = if ItemSkinType == nil then nil else getItemSkinMeta(ItemSkinType)
    local v8 = if ItemSkinType == nil then "" else getItemSkinDisplayName(ItemSkinType)

    useEffect(function() -- line: 31
        -- upvalues: p1 (copy), v3 (copy), UIUtil (copy), UserInputService (copy)
        if p1.GamepadShouldAutoSelect and UserInputService.GamepadEnabled then
            local v9 = v3:getValue()
            local v10 = task.delay(0, function() -- line: 36
                -- upvalues: v9 (copy), UIUtil (copy)
                return UIUtil:selectGui(v9)
            end)

            return function() -- line: 39
                -- upvalues: v10 (copy)
                return task.cancel(v10)
            end
        end

        return nil
    end, {})

    local t1 = {
        Size = UDim2.fromScale(0.25, 1),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = (v4 or v6) and 0.7 or 0.85,
        BorderSizePixel = 0,
        [src.Event.Activated] = function() -- line: 48
            -- upvalues: p1 (copy)
            p1.SetSelectedItemSkin(p1.ItemSkinType)
        end
    }
    local ImageButtonProps = p1.ImageButtonProps

    if ImageButtonProps then
        for v11, v12 in ImageButtonProps do
            t1[v11] = v12
        end
    end

    t1[src.Ref] = v3

    local t2 = {}
    local v13 = #t2
    local v14 = v7 ~= nil and p1.UnobtainableDescription == nil and src.createElement(TooltipContainer, {}, {
        src.createElement(AutoSizedText, {
            TextSize = 16,
            Text = v8,
            Font = Enum.Font.SourceSansBold,
            Limits = Vector2.new(300, 60)
        })
    })

    if v14 then
        t2[v13 + 1] = v14
    end

    local v15 = #t2
    local v16 = v4 and not v6 and src.createElement("UIStroke", {
        Thickness = 2,
        ZIndex = 10,
        Color = Color3.fromRGB(255, 255, 255),
        BorderStrokePosition = Enum.BorderStrokePosition.Inner
    })

    if v16 then
        t2[v15 + 1] = v16
    end

    local v17 = #t2

    t2[v17 + 1] = src.createElement("UICorner", {
        CornerRadius = UDim.new(0, 6)
    })
    t2[v17 + 2] = src.createElement("UIGradient", {
        Rotation = -90,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(96, 96, 96)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))
        }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(1, 1)
        })
    })

    local v18 = v6 and src.createElement(LockerEquippedOverlay)

    if v18 then
        t2[v17 + 3] = v18
    end

    local v19 = #t2
    local v20

    if v7 then
        local t3 = {
            Size = UDim2.fromScale(1, 0.03),
            Position = UDim2.fromScale(0, 1),
            AnchorPoint = Vector2.new(0, 1)
        }
        local rarity = v7.rarity

        if rarity == nil then
            rarity = CrateItemRarity.ONE_STAR
        end

        t3.BackgroundColor3 = getCrateItemRarityMeta(rarity).gradient.colorTop
        t3.BorderSizePixel = 0
        t3.ZIndex = 1
        v20 = src.createFragment({
            RarityIndicator = src.createElement("Frame", t3, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 12)
                })
            })
        })
    else
        v20 = v7
    end

    if v20 then
        t2[v19 + 1] = v20
    end

    local v21 = #t2
    local v22

    if v5 then
        v22 = src.createFragment({
            RandomSkin = src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Image = BedwarsImageId.MULTIPLE_DICE_SOLID,
                ImageColor3 = Color3.fromRGB(255, 255, 255),
                Size = UDim2.fromScale(0.55, 0.55),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                ScaleType = Enum.ScaleType.Fit
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            })
        })
    elseif ItemSkinType ~= nil then
        if DeviceUtil.isHoarceKat() then
            if v7 ~= nil then
                v7 = v7.renderImage
            end

            if v7 == nil then
                v7 = BedwarsImageId.RANDOM_KIT_RENDER
            end

            local t4 = {
                Image = v7,
                Size = UDim2.fromScale(0.7, 0.7),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundTransparency = 1,
                ImageTransparency = p1.IsOwned and 0 or 0.3
            }

            v22 = src.createFragment({
                StudioTestImage = src.createElement("ImageLabel", t4, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    })
                })
            })
        else
            v22 = src.createElement(ItemSkinViewport, {
                ItemSkin = ItemSkinType,
                ViewportTransparency = p1.IsOwned and 0 or 0.4
            })
        end
    else
        v22 = src.createFragment({
            DefaultSkin = src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Image = getItemMeta(p1.BaseItemSkinType).image,
                Size = UDim2.fromScale(0.7, 0.7),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5)
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            })
        })
    end

    t2[v21 + 1] = v22

    local v23 = #t2
    local v24 = not p1.IsOwned and src.createElement(LockerUnownedOverlay, {
        UnobtainableDescription = p1.UnobtainableDescription
    })

    if v24 then
        t2[v23 + 1] = v24
    end

    local v25 = #t2

    v4 = v4 and not v6 and src.createElement("ImageLabel", {
        SizeConstraint = "RelativeYY",
        BackgroundTransparency = 1,
        ZIndex = 5,
        Size = UDim2.fromScale(0.125, 0.125),
        Image = BedwarsImageId.CIRCLE_CHECK_SOLID,
        ImageColor3 = Color3.fromRGB(255, 255, 255),
        Position = UDim2.fromScale(0.925, 0.925),
        AnchorPoint = Vector2.new(1, 1)
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })

    if v4 then
        t2[v25 + 1] = v4
    end

    return src.createFragment({
        ItemSkinFrame = src.createElement("ImageButton", t1, t2)
    })
end

return {
    ItemSkinSelectorFrame = src2.new(src)(v2)
}
