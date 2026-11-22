-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local CircularSpinner, DeviceUtil, Empty, Padding = out.CircularSpinner, out.DeviceUtil, out.Empty, out.Padding
local UIUtil = out.UIUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local UserInputService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").UserInputService
local RewardShowcase = RuntimeLib.import(script, script.Parent.Parent.Parent, "global", "reward", "ui", "reward-showcase").RewardShowcase
local getItemSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-meta").getItemSkinMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local BadgeType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "badge", "badge-type").BadgeType
local LockerItemCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "locker-item-types").LockerItemCategory
local CrateItemRarity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-item-rarity").CrateItemRarity
local getCrateItemRarityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-item-rarity-meta").getCrateItemRarityMeta
local LockerUtil = RuntimeLib.import(script, script.Parent.Parent, "locker", "ui", "locker-util").LockerUtil

local function v1(p1, p2) -- line: 22
    -- upvalues: CircularSpinner (copy), DeviceUtil (copy), Empty (copy), Padding (copy), UIUtil (copy), src (copy), UserInputService (copy), RewardShowcase (copy), getItemSkinMeta (copy), BedwarsImageId (copy), getItemMeta (copy), BadgeType (copy), LockerItemCategory (copy), CrateItemRarity (copy), getCrateItemRarityMeta (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()
    local v3, v4 = useState("")

    useEffect(function() -- line: 27
        -- upvalues: p1 (copy), v4 (copy), getItemSkinMeta (copy), BedwarsImageId (copy), getItemMeta (copy)
        if p1.Randomized then
            v4(BedwarsImageId.MULTIPLE_DICE_SOLID)
        elseif p1.BaseItemSkinType then
            local renderImage = if p1.ItemSkinType then getItemSkinMeta(p1.ItemSkinType).renderImage else getItemMeta(p1.BaseItemSkinType).image

            if renderImage == nil then
                renderImage = ""
            end

            v4(renderImage)
        elseif p1.LockerCategory then
            v4(if p1.SelectedLockerItem then p1.SelectedLockerItem.imageId else "")
        end
    end, {
        p1.ItemSkinType,
        p1.SelectedLockerItem,
        p1.Randomized
    })
    useEffect(function() -- line: 50
        -- upvalues: p1 (copy), v2 (copy), UIUtil (copy), UserInputService (copy)
        if p1.GamepadShouldAutoSelect and UserInputService.GamepadEnabled then
            UIUtil:selectGui(v2:getValue())
        end
    end, {})

    local function v6(p3) -- line: 55
        -- upvalues: src (copy), RewardShowcase (copy)
        return src.createElement(RewardShowcase, {
            Reward = p3.Reward,
            Size = p3.Size or UDim2.fromScale(1, 1),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5)
        })
    end

    local ItemSkinType = p1.ItemSkinType and not p1.Randomized and not p1.Loading

    if ItemSkinType then
        local t2 = {
            Size = UDim2.fromScale(1, 0.04),
            Position = UDim2.fromScale(0, 1),
            AnchorPoint = Vector2.new(0, 1)
        }
        local rarity = getItemSkinMeta(p1.ItemSkinType).rarity

        if rarity == nil then
            rarity = CrateItemRarity.ONE_STAR
        end

        t2.BackgroundColor3 = getCrateItemRarityMeta(rarity).gradient.colorTop
        t2.BorderSizePixel = 0
        ItemSkinType = src.createFragment({
            RarityIndicator = src.createElement("Frame", t2, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 12)
                })
            })
        })
    end

    local t3 = {
        Size = p1.Size or UDim2.fromScale(0.25, 1),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = 0.85,
        BorderSizePixel = 0,
        [src.Event.Activated] = function() -- line: 98
            -- upvalues: p1 (copy)
            if not p1.Loading then
                local OnClick = p1.OnClick

                if OnClick ~= nil then
                    OnClick()
                end
            end
        end,
        [src.Ref] = v2
    }
    local t4 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement("UIGradient", {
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
    }
    local v7 = #t4

    if ItemSkinType then
        t4[v7 + 1] = ItemSkinType
    end

    local v8 = #t4
    local v9 = p1.Loading and src.createFragment({
        Loading = src.createElement(CircularSpinner, {
            Size = UDim2.fromScale(0.35, 0.35),
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5)
        })
    })

    if v9 then
        t4[v8 + 1] = v9
    end

    local v10 = #t4
    local t5 = {
        Size = UDim2.fromScale(1, 1),
        Visible = not p1.Loading
    }
    local t6 = {
        src.createElement(Padding, {
            Padding = UDim.new(0.1, 0)
        })
    }
    local v11 = #t6
    local v12 = p1.Randomized and src.createFragment({
        RandomLockerItem = src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.75, 0.75),
            Image = BedwarsImageId.MULTIPLE_DICE_SOLID,
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            ScaleType = Enum.ScaleType.Fit
        })
    })

    if v12 then
        t6[v11 + 1] = v12
    end

    local v13 = #t6
    local v14 = not p1.Randomized and p1.LockerCategory == LockerItemCategory.TITLE
    local v15

    if v14 then
        local SelectedLockerItem = p1.SelectedLockerItem

        if SelectedLockerItem ~= nil then
            SelectedLockerItem = SelectedLockerItem.itemEnum
        end

        if SelectedLockerItem then
            local SelectedLockerItem = p1.SelectedLockerItem

            if SelectedLockerItem ~= nil then
                SelectedLockerItem = SelectedLockerItem.itemEnum
            end

            local t7 = {
                Reward = {
                    title = SelectedLockerItem
                }
            }

            v15 = src.createElement(v6, t7)
        else
            v15 = SelectedLockerItem
        end
    else
        v15 = v14
    end

    if v15 then
        t6[v13 + 1] = v15
    end

    local v16 = #t6
    local v17 = not p1.Randomized and p1.LockerCategory == LockerItemCategory.KILL_EFFECT
    local v18

    if v17 then
        local SelectedLockerItem = p1.SelectedLockerItem

        if SelectedLockerItem ~= nil then
            SelectedLockerItem = SelectedLockerItem.itemEnum
        end

        if SelectedLockerItem then
            local SelectedLockerItem = p1.SelectedLockerItem

            if SelectedLockerItem ~= nil then
                SelectedLockerItem = SelectedLockerItem.itemEnum
            end

            local t9 = {
                Reward = {
                    killEffect = SelectedLockerItem
                },
                Size = UDim2.fromScale(1.35, 1.35)
            }

            v18 = src.createElement(v6, t9)
        else
            v18 = SelectedLockerItem
        end
    else
        v18 = v17
    end

    if v18 then
        t6[v16 + 1] = v18
    end

    local v19 = #t6
    local v20 = not p1.Randomized and p1.LockerCategory == LockerItemCategory.WIN_EFFECT
    local v21

    if v20 then
        local SelectedLockerItem = p1.SelectedLockerItem

        if SelectedLockerItem ~= nil then
            SelectedLockerItem = SelectedLockerItem.itemEnum
        end

        if SelectedLockerItem then
            local SelectedLockerItem = p1.SelectedLockerItem

            if SelectedLockerItem ~= nil then
                SelectedLockerItem = SelectedLockerItem.itemEnum
            end

            local t11 = {
                Reward = {
                    winEffect = SelectedLockerItem
                },
                Size = UDim2.fromScale(1.35, 1.35)
            }

            v21 = src.createElement(v6, t11)
        else
            v21 = SelectedLockerItem
        end
    else
        v21 = v20
    end

    if v21 then
        t6[v19 + 1] = v21
    end

    local v22 = #t6
    local v23 = not p1.Randomized and p1.LockerCategory == LockerItemCategory.BED_SKIN
    local v24

    if v23 then
        local SelectedLockerItem = p1.SelectedLockerItem

        if SelectedLockerItem ~= nil then
            SelectedLockerItem = SelectedLockerItem.itemEnum
        end

        if SelectedLockerItem then
            local SelectedLockerItem = p1.SelectedLockerItem

            if SelectedLockerItem ~= nil then
                SelectedLockerItem = SelectedLockerItem.itemEnum
            end

            local t13 = {
                Reward = {
                    bedSkin = SelectedLockerItem
                },
                Size = UDim2.fromScale(1.35, 1.35)
            }

            v24 = src.createElement(v6, t13)
        else
            v24 = SelectedLockerItem
        end
    else
        v24 = v23
    end

    if v24 then
        t6[v22 + 1] = v24
    end

    local v25 = #t6
    local v26 = not p1.Randomized and p1.LockerCategory == LockerItemCategory.BED_BREAK_EFFECT
    local v27

    if v26 then
        local SelectedLockerItem = p1.SelectedLockerItem

        if SelectedLockerItem ~= nil then
            SelectedLockerItem = SelectedLockerItem.itemEnum
        end

        if SelectedLockerItem then
            local SelectedLockerItem = p1.SelectedLockerItem

            if SelectedLockerItem ~= nil then
                SelectedLockerItem = SelectedLockerItem.itemEnum
            end

            local t15 = {
                Reward = {
                    bedBreakEffect = SelectedLockerItem
                },
                Size = UDim2.fromScale(1.35, 1.35)
            }

            v27 = src.createElement(v6, t15)
        else
            v27 = SelectedLockerItem
        end
    else
        v27 = v26
    end

    if v27 then
        t6[v25 + 1] = v27
    end

    local v28 = #t6
    local v29 = not p1.Randomized and (p1.LockerCategory == LockerItemCategory.LOBBY_GADGET or p1.LockerCategory == LockerItemCategory.PET)
    local v30

    if v29 then
        local SelectedLockerItem = p1.SelectedLockerItem

        if SelectedLockerItem ~= nil then
            SelectedLockerItem = SelectedLockerItem.itemEnum
        end

        if SelectedLockerItem then
            local SelectedLockerItem = p1.SelectedLockerItem

            if SelectedLockerItem ~= nil then
                SelectedLockerItem = SelectedLockerItem.itemEnum
            end

            local t17 = {
                Reward = {
                    lobbyGadget = SelectedLockerItem
                },
                Size = UDim2.fromScale(1.3, 1.3)
            }

            v30 = src.createElement(v6, t17)
        else
            v30 = SelectedLockerItem
        end
    else
        v30 = v29
    end

    if v30 then
        t6[v28 + 1] = v30
    end

    local v31 = #t6
    local v32 = not p1.Randomized and p1.LockerCategory == LockerItemCategory.BADGE
    local v33

    if v32 then
        local SelectedLockerItem = p1.SelectedLockerItem

        if SelectedLockerItem ~= nil then
            SelectedLockerItem = SelectedLockerItem.itemEnum
        end

        local v34 = SelectedLockerItem ~= BadgeType.NONE

        if v34 then
            local SelectedLockerItem = p1.SelectedLockerItem

            if SelectedLockerItem ~= nil then
                SelectedLockerItem = SelectedLockerItem.itemEnum
            end

            local t19 = {
                Reward = {
                    achievement = SelectedLockerItem
                },
                Size = UDim2.fromScale(1.1, 1.1)
            }

            v33 = src.createElement(v6, t19)
        else
            v33 = v34
        end
    else
        v33 = v32
    end

    if v33 then
        t6[v31 + 1] = v33
    end

    local v35 = #t6
    local v36 = not p1.Randomized
    local v37

    if v36 then
        local SelectedLockerItem = p1.SelectedLockerItem

        if SelectedLockerItem ~= nil then
            SelectedLockerItem = SelectedLockerItem.itemEnum
        end

        local v38 = SelectedLockerItem == nil

        v37 = v38 and p1.BaseItemSkinType == nil and src.createFragment({
            DefaultLockerItem = src.createElement("TextLabel", {
                Text = "NONE",
                TextScaled = true,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.75, 0.75),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5)
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            })
        })
    else
        v37 = v36
    end

    if v37 then
        t6[v35 + 1] = v37
    end

    local v39 = #t6 + 1

    if not p1.Randomized and p1.ItemSkinType and p1.BaseItemSkinType then
        t6[v39] = src.createElement(v6, {
            Reward = {
                itemSkin = if DeviceUtil.isHoarceKat() then nil else p1.ItemSkinType
            }
        })
    elseif not p1.Randomized and p1.ItemSkinType == nil and p1.BaseItemSkinType then
        t6[v39] = src.createFragment({
            DefaultItemFrame = src.createElement("ImageLabel", {
                ScaleType = "Fit",
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Image = v3,
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5)
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            })
        })
    else
        t6[v39] = src.createFragment()
    end

    t4.Content = src.createElement(Empty, t5, t6)

    local v40 = p1[src.Children]

    if v40 then
        for v41, v42 in v40 do
            if type(v41) == "number" then
                t4[v10 + v41] = v42
            else
                t4[v41] = v42
            end
        end
    end

    return src.createFragment({
        CollectionItemFrame = src.createElement("ImageButton", t3, t4)
    })
end

local v43 = src2.new(src)(v1)

return {
    CollectionItemFrame = src3.connect(function(p4, p5) -- line: 392
        -- upvalues: getItemSkinMeta (copy), LockerUtil (copy)
        if p5.BaseItemSkinType then
            local v44 = false

            for v45, v46 in p4.Locker.itemSkins do
                local _ = v45 - 1
                local v47 = getItemSkinMeta(v46)

                if v47 ~= nil and not v47.kitSkinOnly and v47.itemType == p5.BaseItemSkinType then
                    v44 = true
                    break
                end
            end

            local t23 = {}

            for v48, v49 in p5 do
                t23[v48] = v49
            end

            t23.ItemSkinType = p4.Locker.selectedItemSkins[p5.BaseItemSkinType]
            t23.Randomized = v44 and p4.Locker.randomSelections.itemSkins[p5.BaseItemSkinType] ~= nil

            return t23
        end

        if p5.LockerCategory then
            local v50 = LockerUtil.getEquippedLockerCosmeticDisplay(p5.LockerCategory, p4.Locker)
            local t24 = {}

            for v51, v52 in p5 do
                t24[v51] = v52
            end

            t24.SelectedLockerItem = v50
            t24.Randomized = LockerUtil.isRandomLockerItem(v50)

            return t24
        end

        local t25 = {}

        for v53, v54 in p5 do
            t25[v53] = v54
        end

        return t25
    end)(v43)
}
