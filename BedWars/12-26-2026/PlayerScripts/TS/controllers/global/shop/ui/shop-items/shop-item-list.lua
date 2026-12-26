-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, DeviceUtil, Empty = out.AutoCanvasScrollingFrame, out.DeviceUtil, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local FarmerCletusUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "farmer-cletus", "farmer-cletus-util").FarmerCletusUtil
local BedwarsShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop").BedwarsShop
local BedwarsShopCategoryMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "shop-category", "bedwars-shop-category-meta").BedwarsShopCategoryMeta
local BedwarsShopCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "shop-category", "bedwars-shop-category-types").BedwarsShopCategory
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ArmorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "armor-util").ArmorUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Setting = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "settings", "settings-types").Setting
local ShopUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shop", "shop-util").ShopUtil
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ShopCategoryDefault = RuntimeLib.import(script, script.Parent, "shop-category-default").ShopCategoryDefault
local ShopCategoryUnlockableList = RuntimeLib.import(script, script.Parent, "shop-category-unlockable-list").ShopCategoryUnlockableList

local function v2(p1, p2) -- line: 29
    -- upvalues: AutoCanvasScrollingFrame (copy), DeviceUtil (copy), Empty (copy), KnitClient (copy), v1 (copy), src (copy), Players (copy), ClientStore (copy), getQueueMeta (copy), QueueType (copy), FarmerCletusUtil (copy), BedwarsShop (copy), BedwarsShopCategoryMeta (copy), BedwarsShopCategory (copy), InventoryUtil (copy), ArmorUtil (copy), getItemMeta (copy), ItemType (copy), default (copy), Setting (copy), ShopUtil (copy), Theme (copy), ShopCategoryDefault (copy), ShopCategoryUnlockableList (copy)
    local useEffect, useState = p2.useEffect, p2.useState
    local v3, v4 = useState(nil)
    local v5, v6 = useState(ClientStore:getState().Settings[Setting.SHOW_RECOMMENDED_SHOP])

    useEffect(function() -- line: 34
        -- upvalues: p1 (copy), v4 (copy), DeviceUtil (copy), Players (copy), BedwarsShop (copy)
        v4(BedwarsShop.getShop(if DeviceUtil.isHoarceKat() then nil else Players.LocalPlayer, p1.ShopID, true))
    end, { p1.TaxState })
    useEffect(function() -- line: 37
        -- upvalues: p1 (copy), v4 (copy), v6 (copy), DeviceUtil (copy), Players (copy), ClientStore (copy), FarmerCletusUtil (copy), BedwarsShop (copy), default (copy), Setting (copy)
        if DeviceUtil.isHoarceKat() then
            return nil
        end

        local connection = default.Client:Get("BedwarsShopItemsUpdate"):Connect(function(p3) -- line: 41
            -- upvalues: p1 (copy), v4 (copy), Players (copy), BedwarsShop (copy)
            if p3.shopId ~= p1.ShopID then
                return nil
            end

            v4(BedwarsShop.getShop(Players.LocalPlayer, p1.ShopID, true, p3.shopItems))
        end)
        local connection2 = Players.LocalPlayer.AttributeChanged:Connect(function(p4) -- line: 47
            -- upvalues: p1 (copy), v4 (copy), Players (copy), FarmerCletusUtil (copy), BedwarsShop (copy)
            if p4 ~= FarmerCletusUtil.MelonSeedsPurchasedAttribute then
                return nil
            end

            v4(BedwarsShop.getShop(Players.LocalPlayer, p1.ShopID, true))
        end)
        local v7 = ClientStore.changed:connect(function(p5, p6) -- line: 53
            -- upvalues: v6 (copy), Setting (copy)
            if p5.Settings[Setting.SHOW_RECOMMENDED_SHOP] ~= p6.Settings[Setting.SHOW_RECOMMENDED_SHOP] then
                v6(p5.Settings[Setting.SHOW_RECOMMENDED_SHOP])
            end
        end)

        return function() -- line: 58
            -- upvalues: connection (copy), connection2 (copy), v7 (copy)
            connection:Disconnect()
            connection2:Disconnect()
            v7:disconnect()
        end
    end, {})

    if not v3 then
        return src.createFragment()
    end

    local t1 = {}

    for v8, v9 in v3 do
        local _ = v8 - 1

        t1[v9.itemType] = v9
    end

    local function v10(p7) -- line: 77
        return not p7.tiered
    end

    local t2 = {}
    local n1 = 0

    for v11, v12 in v3 do
        local _ = v11 - 1

        if not v12.tiered == true then
            n1 += 1
            t2[n1] = v12
        end
    end

    local t3 = t2

    if p1.ShopID ~= nil and not DeviceUtil.isHoarceKat() then
        local v13 = KnitClient.Controllers.BedwarsShopController:getShopComponent(p1.ShopID)

        if (if v13 == nil then v13 else v13.attributes.ShopOwner) ~= nil then
            t3 = {}

            local n2 = 0

            for v14, v15 in t2 do
                local _ = v14 - 1

                if (not v15.onlyShowForOwner or (if v13 == nil then v13 else v13.attributes.ShopOwner) == Players.LocalPlayer.UserId) == true then
                    n2 += 1
                    t3[n2] = v15
                end
            end
        end
    end

    local itemTiersPurchased = ClientStore:getState().Bedwars.itemTiersPurchased
    local t4 = {}
    local v16 = #t4
    local items = p1.ObservedInventory.inventory.items

    local function v17(p8) -- line: 128
        return p8.itemType
    end

    local v19 = table.create(#items)

    for v20, v21 in items do
        local _ = v20 - 1

        v19[v20] = v21.itemType
    end

    local v22 = #v19

    table.move(v19, 1, v22, v16 + 1, t4)

    local v23 = v16 + v22
    local armor = p1.ObservedInventory.inventory.armor

    local function v24(p9) -- line: 141
        return if p9 ~= "empty" then p9.itemType else nil
    end

    local t5 = {}
    local n3 = 0

    for v25, v26 in armor do
        local _ = v25 - 1
        local itemType = if v26 == "empty" then nil else v26.itemType

        if itemType ~= nil then
            n3 += 1
            t5[n3] = itemType
        end
    end

    local v27 = #t5

    table.move(t5, 1, v27, v23 + 1, t4)

    local v28 = v23 + v27

    table.move(itemTiersPurchased, 1, #itemTiersPurchased, v28 + 1, t4)

    local function v29(p10) -- line: 159
        -- upvalues: getItemMeta (copy)
        return getItemMeta(p10).armor ~= nil
    end

    local t6 = {}
    local n4 = 0

    for v30, v31 in t4 do
        local _ = v30 - 1

        if getItemMeta(v31).armor ~= nil == true then
            n4 += 1
            t6[n4] = v31
        end
    end

    local function v32(p11) -- line: 174
        -- upvalues: p1 (copy), itemTiersPurchased (copy), t6 (copy), Players (copy), BedwarsShop (copy), InventoryUtil (copy), ArmorUtil (copy), ShopUtil (copy)
        while p11 do
            local v34, v35, v36

            if p11.nextTier then
                v34 = BedwarsShop.getShopItem(p11.nextTier, Players.LocalPlayer, {
                    shopId = p1.ShopID
                })

                if v34 then
                    local itemType = p11.itemType

                    v35 = table.find(itemTiersPurchased, itemType) ~= nil
                    v36 = false
                else
                    v36 = true
                end
            else
                v36 = true
            end

            if v36 then
                break
            end

            local v37

            if v35 then
                v37 = v35
            else
                v37 = false

                for v38, v39 in t6 do
                    local _ = v38 - 1

                    if v39 == p11.itemType or ArmorUtil.isBetterArmor(v39, p11.itemType) then
                        v37 = true
                        break
                    end

                    v37 = false
                end
            end

            if not v37 or p11.canDowngrade and not InventoryUtil.hasEnough(Players.LocalPlayer, p11.itemType, 1) and not ShopUtil:ownsSuperiorItem(Players.LocalPlayer, p11) then
                break
            end

            p11 = v34
        end

        return p11
    end

    local t7 = {}
    local n5 = 0

    for v40, v41 in t3 do
        local v42 = v32(v41, v40 - 1, t3)

        if v42 ~= nil then
            n5 += 1
            t7[n5] = v42
        end
    end

    local t8 = {}

    local function v43(p12) -- line: 228
        return p12.itemType
    end

    local v45 = table.create(#t7)

    for v46, v47 in t7 do
        local _ = v46 - 1

        v45[v46] = v47.itemType
    end

    for _, v48 in v45 do
        t8[v48] = true
    end

    local t9 = {}

    local function v49(p13) -- line: 244
        -- upvalues: t1 (copy), t8 (copy), t9 (copy), ClientStore (copy), ItemType (copy)
        if t9[p13.itemType] ~= nil then
            return false
        end

        t9[p13.itemType] = true

        local v50 = p13

        while true do
            local v51 = false

            if v50.nextTier then
                if v50.itemType == ItemType.VOID_CHESTPLATE then
                    local itemTiersPurchased = ClientStore:getState().Bedwars.itemTiersPurchased
                    local itemType = v50.itemType

                    v51 = table.find(itemTiersPurchased, itemType) ~= nil
                else
                    v51 = true
                end
            end

            if not v51 then
                return true
            end

            v50 = t1[v50.nextTier]

            if v50 then
                if t8[v50.itemType] ~= nil then
                    return false
                end

                continue
            end

            break
        end

        return true
    end

    local t10 = {}
    local n6 = 0

    for v52, v53 in t7 do
        if v49(v53, v52 - 1, t7) == true then
            n6 += 1
            t10[n6] = v53
        end
    end

    local t11 = {
        WaitForAbsoluteSize = true,
        AdditionalSpace = DeviceUtil.isSmallScreen() and 10 or 20,
        ScrollingFrameProps = {
            BackgroundTransparency = 0,
            BorderSizePixel = 0,
            Size = p1.Size or UDim2.fromScale(1, 1),
            Position = p1.Position,
            BackgroundColor3 = Theme.backgroundPrimary
        }
    }
    local t13 = {
        ScrollingFramePadding = src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, DeviceUtil.isSmallScreen() and 10 or 20),
            PaddingLeft = UDim.new(0.03, 0),
            PaddingRight = UDim.new(0.03, 0)
        }),
        ScrollingFrameListLayout = src.createElement("UIListLayout", {
            VerticalAlignment = "Top",
            HorizontalAlignment = "Left",
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, DeviceUtil.isSmallScreen() and 9 or 18)
        })
    }
    local v54 = #t13
    local v55 = v1.values(BedwarsShopCategory)

    local function v56(p14) -- line: 311
        -- upvalues: p1 (copy), v5 (copy), t10 (copy), DeviceUtil (copy), KnitClient (copy), src (copy), getQueueMeta (copy), QueueType (copy), BedwarsShopCategoryMeta (copy), BedwarsShopCategory (copy), ItemType (copy), ShopCategoryDefault (copy)
        local v57 = BedwarsShopCategoryMeta[p14]

        if v57.disabled or v57.unlockable or p1.QueueType == QueueType.BEGINNER_TUTORIAL and p14 == BedwarsShopCategory.Recommended then
            return nil
        end

        local v58 = {}
        local n7 = 0

        for v59, v60 in t10 do
            local _ = v59 - 1

            if v60.category == p14 == true then
                n7 += 1
                v58[n7] = v60
            end
        end

        local QueueType2 = p1.QueueType

        if QueueType2 then
            if p14 == BedwarsShopCategory.Recommended then
                if not v5 then
                    return nil
                end

                local v61 = if DeviceUtil.isHoarceKat() then {
                    ItemType.LEATHER_CHESTPLATE,
                    ItemType.STONE_SWORD
                } else KnitClient.Controllers.BedwarsShopController:getRecommendedItems()

                v58 = {}

                local n8 = 0

                for v62, v63 in t10 do
                    local _ = v62 - 1
                    local v64

                    if v63.requiresKit then
                        v64 = true
                    else
                        local itemType = v63.itemType

                        v64 = table.find(v61, itemType) ~= nil and v63.category ~= BedwarsShopCategory.Recommended
                    end

                    if v64 == true then
                        n8 += 1
                        v58[n8] = v63
                    end
                end
            end

            if not DeviceUtil.isHoarceKat() then
                if p14 == BedwarsShopCategory.Random then
                    v58 = KnitClient.Controllers.BedwarsShopController:getRandomlySelectedItemsAsShopItems()
                else
                    local function v65(p15) -- line: 372
                        -- upvalues: KnitClient (copy)
                        local v66 = KnitClient.Controllers.BedwarsShopController:getRandomlySelectedItems()
                        local itemType = p15.itemType

                        return table.find(v66, itemType) == nil
                    end

                    local t16 = {}
                    local n9 = 0

                    for v67, v68 in v58 do
                        local _ = v67 - 1
                        local v69 = KnitClient.Controllers.BedwarsShopController:getRandomlySelectedItems()
                        local itemType = v68.itemType

                        if table.find(v69, itemType) == nil == true then
                            n9 += 1
                            t16[n9] = v68
                        end
                    end

                    v58 = t16
                end

                if p14 ~= BedwarsShopCategory.Random then
                    local v70 = false

                    for v71, v72 in v58 do
                        local _ = v71 - 1
                        local disabledInQueue = v72.disabledInQueue

                        if disabledInQueue ~= nil then
                            disabledInQueue = table.find(disabledInQueue, QueueType2) ~= nil
                        end

                        local disabled = v72.disabled

                        if not DeviceUtil.isHoarceKat() and not disabledInQueue and not disabled then
                            v70 = true
                            break
                        end
                    end

                    if not v70 then
                        return nil
                    end
                end
            end

            local v73 = getQueueMeta(QueueType2)

            if v73.rankCategory or v73.disableLimitedTimeItems then
                local function v74(p16) -- line: 424
                    return not p16.limitedTimeItem
                end

                local v75 = false

                for v76, v77 in v58 do
                    local _ = v76 - 1

                    if not v77.limitedTimeItem then
                        v75 = true
                        break
                    end
                end

                if not v75 then
                    return nil
                end
            end
        end

        if #v58 == 0 then
            return src.createFragment()
        end

        return src.createElement(ShopCategoryDefault, {
            LayoutOrder = 1,
            Category = p14,
            ShopItems = v58,
            SelectedItem = p1.SelectedItem,
            SetSelectedShopItem = p1.SetSelectedShopItem,
            ShopID = p1.ShopID
        })
    end

    local t17 = {}
    local n10 = 0

    for v78, v79 in v55 do
        local v80 = v56(v79, v78 - 1, v55)

        if v80 ~= nil then
            n10 += 1
            t17[n10] = v80
        end
    end

    local t18 = {
        AutomaticSize = "Y",
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0)
    }
    local t19 = {
        src.createElement("UIListLayout", {
            VerticalAlignment = "Top",
            HorizontalAlignment = "Left",
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 18)
        })
    }
    local v81 = #t19

    for v82, v83 in t17 do
        t19[v81 + v82] = v83
    end

    t13[v54 + 1] = src.createElement(Empty, t18, t19)
    t13[v54 + 2] = src.createElement(ShopCategoryUnlockableList, {
        LayoutOrder = 2,
        ShopItems = t10,
        SelectedItem = p1.SelectedItem,
        SetSelectedShopItem = p1.SetSelectedShopItem,
        ShopID = p1.ShopID,
        ObservedInventory = p1.ObservedInventory,
        IsHomeBase = p1.IsHomeBase,
        QueueType = p1.QueueType
    })

    return src.createElement(AutoCanvasScrollingFrame, t11, t13)
end

return {
    ShopItemList = src2.new(src)(v2)
}
