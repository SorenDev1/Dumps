-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, Empty, TooltipContainer = out.AutoSizedText, out.ColorUtil, out.Empty, out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ItemSkinViewport = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lobby", "collection", "item-skins", "item-skin-viewport").ItemSkinViewport
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getCrateItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-item-meta").getCrateItemMeta
local getCrateItemRarityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-item-rarity-meta").getCrateItemRarityMeta
local CrateStarTierColors = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-item-tier-types").CrateStarTierColors

local function v1(p1, p2) -- line: 15
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), Empty (copy), TooltipContainer (copy), src (copy), ItemSkinViewport (copy), BedwarsImageId (copy), getCrateItemMeta (copy), getCrateItemRarityMeta (copy), CrateStarTierColors (copy)
    local _ = p2.useState
    local v2 = getCrateItemMeta(p1.CrateEntry.itemType)
    local v3 = getCrateItemRarityMeta(p1.CrateEntry.rarity)
    local t1 = {}
    local v4 = CrateStarTierColors[v3.tier]
    local n1 = 0
    local v5 = false

    while true do
        if v5 then
            n1 += 1
        else
            v5 = true
        end

        if n1 < v3.stars then
            table.insert(t1, (src.createElement("ImageLabel", {
                SizeConstraint = "RelativeYY",
                BackgroundTransparency = 1,
                ZIndex = 11,
                Size = UDim2.fromScale(1, 1),
                Image = BedwarsImageId.STAR_SOLID,
                ImageColor3 = v4
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            })))
            continue
        end

        break
    end

    local t2 = {
        BorderSizePixel = 0,
        BackgroundColor3 = ColorUtil.WHITE,
        LayoutOrder = p1.LayoutOrder
    }
    local t3 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement("UIGradient", {
            Rotation = 90,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, v3.gradient.colorTop),
                ColorSequenceKeypoint.new(1, v3.gradient.colorBottom)
            })
        })
    }
    local v7 = #t3
    local t4 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t5 = {}
    local v8 = #t5
    local t6 = {
        src.createElement(AutoSizedText, {
            TextSize = 16,
            Text = v2.displayName,
            Font = Enum.Font.SourceSansBold,
            Limits = Vector2.new(300, 60)
        }),
        src.createElement(AutoSizedText, {
            TextSize = 14,
            Text = string.upper(v3.id),
            Font = Enum.Font.SourceSans,
            TextColor3 = v3.gradient.colorTop,
            Limits = Vector2.new(300, 60)
        })
    }
    local v9 = #t6
    local v10 = v2.description ~= nil and src.createElement(AutoSizedText, {
        TextSize = 14,
        Text = v2.description,
        Font = Enum.Font.SourceSans,
        TextColor3 = Color3.fromRGB(191, 191, 191),
        Limits = Vector2.new(300, 60)
    })

    if v10 then
        t6[v9 + 1] = v10
    end

    t5[v8 + 1] = src.createElement(TooltipContainer, {}, t6)

    local v11 = v2.itemDisplay.image ~= nil and src.createFragment({
        RewardImage = src.createElement("ImageLabel", {
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            ZIndex = 10,
            Size = UDim2.fromScale(0.8, 0.6),
            Position = UDim2.fromScale(0.5, 0.4),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Image = v2.itemDisplay.image
        })
    })

    if v11 then
        t5[v8 + 2] = v11
    end

    local v12 = #t5
    local v13 = v2.itemDisplay.itemSkin ~= nil and src.createFragment({
        RewardItemSkin = src.createElement(Empty, {
            ZIndex = 10,
            Size = UDim2.fromScale(0.8, 0.6),
            Position = UDim2.fromScale(0.5, 0.4),
            AnchorPoint = Vector2.new(0.5, 0.5)
        }, {
            src.createElement(ItemSkinViewport, {
                ItemSkin = v2.itemDisplay.itemSkin
            })
        })
    })

    if v13 then
        t5[v12 + 1] = v13
    end

    local v14 = #t5
    local v15 = v2.itemDisplay.text ~= nil and src.createFragment({
        RewardText = src.createElement("TextLabel", {
            RichText = true,
            TextScaled = true,
            BackgroundTransparency = 1,
            ZIndex = 10,
            Size = UDim2.fromScale(0.8, 0.4),
            Position = UDim2.fromScale(0.5, 0.4),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Text = "<b>" .. v2.itemDisplay.text.richText .. "</b>",
            TextColor3 = v2.itemDisplay.text.color or Color3.fromRGB(255, 255, 255)
        })
    })

    if v15 then
        t5[v14 + 1] = v15
    end

    local _ = #t5
    local t9 = {
        Size = UDim2.fromScale(0.9, 0.2),
        Position = UDim2.fromScale(0.5, 0.73),
        AnchorPoint = Vector2.new(0.5, 1)
    }
    local t10 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0, 1)
        })
    }
    local v16 = #t10

    for v17, v18 in t1 do
        t10[v16 + v17] = v18
    end

    t5.Stars = src.createElement(Empty, t9, t10)
    t5.RewardNameContainer = src.createElement("Frame", {
        BorderSizePixel = 0,
        ZIndex = 12,
        Size = UDim2.fromScale(1, 0.25),
        Position = UDim2.fromScale(0.5, 1),
        AnchorPoint = Vector2.new(0.5, 1),
        BackgroundColor3 = ColorUtil.WHITE
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement("TextLabel", {
            TextScaled = true,
            BackgroundTransparency = 1,
            ZIndex = 12,
            Size = UDim2.fromScale(0.95, 0.9),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Text = v2.displayName,
            TextColor3 = Color3.fromRGB(39, 39, 39),
            Font = Enum.Font.GothamBold
        })
    })
    t3[v7 + 1] = src.createElement(Empty, t4, t5)

    return src.createFragment({
        RewardFrame = src.createElement("Frame", t2, t3)
    })
end

return {
    CratePickerRewardTile = src2.new(src)(v1)
}
