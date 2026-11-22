-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, ColorUtil, DeviceUtil, Empty = out.Button, out.ColorUtil, out.DeviceUtil, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local BedwarsShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop").BedwarsShop
local BedwarsShopCategoryMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "shop-category", "bedwars-shop-category-meta").BedwarsShopCategoryMeta
local items = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").items
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local shopPurchaseItem = RuntimeLib.import(script, script.Parent.Parent.Parent, "api", "purchase-item").shopPurchaseItem
local BedwarsShopItemCard = RuntimeLib.import(script, script.Parent, "shop-item-card").BedwarsShopItemCard

local function v1(p1, p2) -- line: 20
    -- upvalues: Button (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), KnitClient (copy), src (copy), Players (copy), BedwarsShop (copy), BedwarsShopCategoryMeta (copy), items (copy), ItemType (copy), Theme (copy), shopPurchaseItem (copy), BedwarsShopItemCard (copy)
    local v2, v3 = p2.useState(Vector2.new(347, 261))
    local v4 = BedwarsShopCategoryMeta[p1.Category]
    local v5 = if DeviceUtil.isSmallScreen() then 8 else 14
    local v6 = true
    local unlockable = v4.unlockable

    if unlockable ~= nil then
        unlockable = unlockable.purchaseReq
    end

    local v7 = true

    if unlockable and not DeviceUtil.isHoarceKat() then
        local v8

        for v9, v10 in p1.ObservedInventory.inventory.items do
            local _ = v9 - 1
            local itemType = v10.itemType
            local unlockable = v4.unlockable

            if unlockable ~= nil then
                unlockable = unlockable.purchaseReq

                if unlockable ~= nil then
                    unlockable = unlockable.currency
                end
            end

            if itemType == unlockable == true then
                v8 = v10
                break
            end

            v8 = nil
        end

        if v8 ~= nil then
            v8 = v8.amount
        end

        if v8 == nil then
            v8 = 0
        end

        local unlockable = v4.unlockable

        if unlockable ~= nil then
            unlockable = unlockable.purchaseReq

            if unlockable ~= nil then
                unlockable = unlockable.currency
            end
        end

        local observedChest

        if unlockable == ItemType.DIAMOND and p1.IsHomeBase then
            observedChest = p1.ObservedInventory.observedChest

            if observedChest ~= nil then
                observedChest = observedChest.items

                if observedChest ~= nil then
                    local v11

                    for v12, v13 in observedChest do
                        local _ = v12 - 1
                        local v14

                        if v13 == "empty" then
                            v14 = false
                        else
                            local itemType = v13.itemType
                            local unlockable = v4.unlockable

                            if unlockable ~= nil then
                                unlockable = unlockable.purchaseReq

                                if unlockable ~= nil then
                                    unlockable = unlockable.currency
                                end
                            end

                            v14 = itemType == unlockable
                        end

                        if v14 == true then
                            v11 = v13
                            break
                        end

                        v11 = nil
                    end

                    observedChest = v11
                end
            end

            if observedChest ~= nil then
                observedChest = observedChest.amount
            end

            if observedChest == nil then
                observedChest = 0
            end
        else
            observedChest = 0
        end

        local v15 = v8 + observedChest
        local unlockable2 = v4.unlockable

        if unlockable2 ~= nil then
            unlockable2 = unlockable2.purchaseReq

            if unlockable2 ~= nil then
                unlockable2 = unlockable2.price
            end
        end

        if unlockable2 <= v15 then
            v6 = true
        else
            v6 = false
            v7 = false
        end
    end

    local v16 = (if DeviceUtil.isSmallScreen() then 79 else 69) / 347
    local v18 = math.floor(v2.X * v16)
    local v20 = math.floor(v2.X * 0.01488095238095238)
    local v21 = not not (v4.unlockable and p1.UnlockedShopCategories[p1.Category] == nil)
    local t1 = {
        Size = p1.Size or UDim2.new(0.5, -0.02, 0, 0),
        AutomaticSize = "Y",
        LayoutOrder = p1.LayoutOrder,
        [src.Change.AbsoluteSize] = function(p3) -- line: 150
            -- upvalues: v3 (copy)
            v3(p3.AbsoluteSize)
        end
    }
    local t2 = {
        TitleLayout = src.createElement("UIListLayout", {
            VerticalAlignment = "Top",
            HorizontalAlignment = "Left",
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, DeviceUtil.isSmallScreen() and 4 or 8)
        })
    }
    local v22 = #t2
    local t4 = {
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, DeviceUtil.isSmallScreen() and 35 or 50),
        BackgroundColor3 = Theme.backgroundSecondary
    }
    local t5 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 5)
        }),
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0.03, 0),
            PaddingRight = UDim.new(0.03, 0)
        })
    }
    local v23 = #t5
    local t6 = {
        Size = UDim2.fromScale(0.57, 0.8),
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.fromScale(0, 0.5)
    }
    local t7 = {
        src.createElement("UIListLayout", {
            VerticalAlignment = "Center",
            HorizontalAlignment = "Left",
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.07, 0)
        })
    }
    local v24 = #t7
    local v25 = v4.icon ~= nil and src.createElement("ImageLabel", {
        ScaleType = "Fit",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.15, 1),
        Image = v4.icon
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.1, 0)
        })
    })

    if v25 then
        t7[v24 + 1] = v25
    end

    local v26 = #t7
    local t8 = {
        Size = UDim2.fromScale(0.78, 1)
    }
    local t9 = {
        src.createElement("UIListLayout", {
            VerticalAlignment = "Center",
            HorizontalAlignment = "Left",
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 0)
        }),
        src.createElement("TextLabel", {
            TextXAlignment = "Left",
            TextScaled = true,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.55),
            TextColor3 = ColorUtil.WHITE,
            Text = v4.name,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = v5
            })
        })
    }
    local v27 = #t9
    local t10 = {
        TextXAlignment = "Left",
        Size = UDim2.fromScale(1, 0.45),
        TextColor3 = ColorUtil.WHITE
    }
    local unlockable2 = v4.unlockable

    if unlockable2 ~= nil then
        unlockable2 = unlockable2.teamUnlock
    end

    t10.Text = unlockable2 and "TEAM" or "PERSONAL"
    t10.FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    t10.TextScaled = true
    t10.TextTransparency = 0.5
    t10.BackgroundTransparency = 1
    t10.LayoutOrder = 2
    t9[v27 + 1] = src.createElement("TextLabel", t10, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = v5 - 2
        })
    })
    t7[v26 + 1] = src.createElement(Empty, t8, t9)
    t5[v23 + 1] = src.createElement(Empty, t6, t7)

    local v28

    if v21 then
        local unlockable = v4.unlockable

        if unlockable ~= nil then
            unlockable = unlockable.purchaseReq
        end

        if unlockable then
            v28 = src.createElement(Button, {
                Size = UDim2.fromScale(0.38, 0.8),
                Position = UDim2.fromScale(1, 0.5),
                AnchorPoint = Vector2.new(1, 0.5),
                Text = "<b>" .. tostring(v4.unlockable.purchaseReq.price) .. " " .. items[v4.unlockable.purchaseReq.currency].displayName .. "</b>",
                CornerRadius = UDim.new(0, 3),
                BackgroundColor3 = if v7 then Theme.backgroundSuccess else Theme.backgroundError,
                OnClick = function() -- OnClick | line: 272
                    -- upvalues: p1 (copy), v6 (ref), KnitClient (copy)
                    if not v6 then
                        return nil
                    end

                    KnitClient.Controllers.BedwarsShopController:purchaseShopCategory(p1.Category)
                end
            })
        else
            v28 = unlockable
        end
    else
        v28 = v21
    end

    if v28 then
        t5[v23 + 2] = v28
    end

    t2[v22 + 1] = src.createElement("Frame", t4, t5)

    local ShopItems = p1.ShopItems

    local function v29(p4, p5) -- line: 286
        -- upvalues: p1 (copy), v21 (copy), KnitClient (copy), src (copy), Players (copy), BedwarsShop (copy), shopPurchaseItem (copy), BedwarsShopItemCard (copy)
        local t12 = {
            ShopItem = p4,
            LayoutOrder = p5
        }
        local SelectedItem = p1.SelectedItem

        if SelectedItem ~= nil then
            SelectedItem = SelectedItem.itemType
        end

        t12.Selected = SelectedItem == p4.itemType

        t12.OnClick = function() -- line: 296
            -- upvalues: p4 (copy), p1 (copy)
            p1.SetSelectedShopItem(p4)
        end

        t12.OnRightClick = function() -- line: 299
            -- upvalues: p4 (copy), p1 (copy), KnitClient (copy), Players (copy), BedwarsShop (copy), shopPurchaseItem (copy)
            shopPurchaseItem(p4, p1.ShopID):andThen(function(p6) -- line: 301
                -- upvalues: p4 (copy), p1 (copy), KnitClient (copy), Players (copy), BedwarsShop (copy)
                if not p6 then
                    p1.SetSelectedShopItem(p4)

                    return
                end

                if p4.nextTier then
                    p1.SetSelectedShopItem(BedwarsShop.getShopItem(p4.nextTier, Players.LocalPlayer, {
                        shopId = p1.ShopID
                    }))
                elseif p4.tiered then
                    KnitClient.Controllers.BedwarsShopController.alreadyPurchasedMap[p4.itemType] = true
                end

                local v30 = if p4.nextTier then BedwarsShop.getShopItem(p4.nextTier, Players.LocalPlayer) else p4

                p1.SetSelectedShopItem(v30)
            end)
        end

        t12.Locked = v21

        return src.createElement(BedwarsShopItemCard, t12)
    end

    local v31 = table.create(#ShopItems)

    for v32, v33 in ShopItems do
        v31[v32] = v29(v33, v32 - 1, ShopItems)
    end

    local t13 = {
        AutomaticSize = "Y",
        LayoutOrder = 2,
        Size = UDim2.new(1, 0, 0, 0)
    }
    local t14 = {
        src.createElement("UIGridLayout", {
            HorizontalAlignment = "Left",
            VerticalAlignment = "Top",
            SortOrder = "LayoutOrder",
            FillDirectionMaxCells = 4,
            CellSize = UDim2.fromOffset(v18, v18),
            CellPadding = UDim2.fromOffset(v20, v20)
        })
    }
    local v34 = #t14

    for v35, v36 in v31 do
        t14[v34 + v35] = v36
    end

    t2[v22 + 2] = src.createElement(Empty, t13, t14)

    return src.createElement(Empty, t1, t2)
end

local v37 = src2.new(src)(v1)

return {
    ShopCategoryUnlockable = src3.connect(function(p7, p8) -- line: 352
        local t15 = {}

        for v38, v39 in p8 do
            t15[v38] = v39
        end

        t15.UnlockedShopCategories = p7.Game.unlockedShopCategories

        return t15
    end)(v37)
}
