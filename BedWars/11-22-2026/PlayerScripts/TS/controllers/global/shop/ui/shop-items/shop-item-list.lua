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

    local v18 = table.create(#items)

    for v19, v20 in items do
        local _ = v19 - 1

        v18[v19] = v20.itemType
    end

    local v21 = #v18

    table.move(v18, 1, v21, v16 + 1, t4)

    local v22 = v16 + v21
    local armor = p1.ObservedInventory.inventory.armor

    local function v23(p9) -- line: 141
        return if p9 ~= "empty" then p9.itemType else nil
    end

    local t5 = {}
    local n3 = 0

    for v24, v25 in armor do
        local _ = v24 - 1
        local itemType = if v25 == "empty" then nil else v25.itemType

        if itemType ~= nil then
            n3 += 1
            t5[n3] = itemType
        end
    end

    local v26 = #t5

    table.move(t5, 1, v26, v22 + 1, t4)

    local v27 = v22 + v26

    table.move(itemTiersPurchased, 1, #itemTiersPurchased, v27 + 1, t4)

    local function v28(p10) -- line: 159
        -- upvalues: getItemMeta (copy)
        return getItemMeta(p10).armor ~= nil
    end

    local t6 = {}
    local n4 = 0

    for v29, v30 in t4 do
        local _ = v29 - 1

        if getItemMeta(v30).armor ~= nil == true then
            n4 += 1
            t6[n4] = v30
        end
    end

    local function v31(p11) -- line: 174
        -- upvalues: p1 (copy), itemTiersPurchased (copy), t6 (copy), Players (copy), BedwarsShop (copy), InventoryUtil (copy), ArmorUtil (copy), ShopUtil (copy)
        while p11 do
            local v33, v34, v35

            if p11.nextTier then
                v33 = BedwarsShop.getShopItem(p11.nextTier, Players.LocalPlayer, {
                    shopId = p1.ShopID
                })

                if v33 then
                    local itemType = p11.itemType

                    v34 = table.find(itemTiersPurchased, itemType) ~= nil
                    v35 = false
                else
                    v35 = true
                end
            else
                v35 = true
            end

            if v35 then
                break
            end

            local v36

            if v34 then
                v36 = v34
            else
                v36 = false

                for v37, v38 in t6 do
                    local _ = v37 - 1

                    if v38 == p11.itemType or ArmorUtil.isBetterArmor(v38, p11.itemType) then
                        v36 = true
                        break
                    end

                    v36 = false
                end
            end

            if not v36 or p11.canDowngrade and not InventoryUtil.hasEnough(Players.LocalPlayer, p11.itemType, 1) and not ShopUtil:ownsSuperiorItem(Players.LocalPlayer, p11) then
                break
            end

            p11 = v33
        end

        return p11
    end

    local t7 = {}
    local n5 = 0

    for v39, v40 in t3 do
        local v41 = v31(v40, v39 - 1, t3)

        if v41 ~= nil then
            n5 += 1
            t7[n5] = v41
        end
    end

    local t8 = {}

    local function v42(p12) -- line: 228
        return p12.itemType
    end

    local v43 = table.create(#t7)

    for v44, v45 in t7 do
        local _ = v44 - 1

        v43[v44] = v45.itemType
    end

    for _, v46 in v43 do
        t8[v46] = true
    end

    local t9 = {}

    local function v47(p13) -- line: 244
        -- upvalues: t1 (copy), t8 (copy), t9 (copy), ClientStore (copy), ItemType (copy)
        if t9[p13.itemType] ~= nil then
            return false
        end

        t9[p13.itemType] = true

        local v48 = p13

        while true do
            local v49 = false

            if v48.nextTier then
                if v48.itemType == ItemType.VOID_CHESTPLATE then
                    local itemTiersPurchased = ClientStore:getState().Bedwars.itemTiersPurchased
                    local itemType = v48.itemType

                    v49 = table.find(itemTiersPurchased, itemType) ~= nil
                else
                    v49 = true
                end
            end

            if not v49 then
                return true
            end

            v48 = t1[v48.nextTier]

            if v48 then
                if t8[v48.itemType] ~= nil then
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

    for v50, v51 in t7 do
        if v47(v51, v50 - 1, t7) == true then
            n6 += 1
            t10[n6] = v51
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
    local v52 = #t13
    local v53 = v1.values(BedwarsShopCategory)

    local function v54(p14) -- line: 311
        -- upvalues: p1 (copy), v5 (copy), t10 (copy), DeviceUtil (copy), KnitClient (copy), src (copy), getQueueMeta (copy), QueueType (copy), BedwarsShopCategoryMeta (copy), BedwarsShopCategory (copy), ItemType (copy), ShopCategoryDefault (copy)
        local v55 = BedwarsShopCategoryMeta[p14]

        if v55.disabled or v55.unlockable or p1.QueueType == QueueType.BEGINNER_TUTORIAL and p14 == BedwarsShopCategory.Recommended then
            return nil
        end

        local v56 = {}
        local n7 = 0

        for v57, v58 in t10 do
            local _ = v57 - 1

            if v58.category == p14 == true then
                n7 += 1
                v56[n7] = v58
            end
        end

        local QueueType2 = p1.QueueType

        if QueueType2 then
            if p14 == BedwarsShopCategory.Recommended then
                if not v5 then
                    return nil
                end

                local v59 = if DeviceUtil.isHoarceKat() then {
                    ItemType.LEATHER_CHESTPLATE,
                    ItemType.STONE_SWORD
                } else KnitClient.Controllers.BedwarsShopController:getRecommendedItems()

                v56 = {}

                local n8 = 0

                for v60, v61 in t10 do
                    local _ = v60 - 1
                    local v62

                    if v61.requiresKit then
                        v62 = true
                    else
                        local itemType = v61.itemType

                        v62 = table.find(v59, itemType) ~= nil and v61.category ~= BedwarsShopCategory.Recommended
                    end

                    if v62 == true then
                        n8 += 1
                        v56[n8] = v61
                    end
                end
            end

            if not DeviceUtil.isHoarceKat() then
                if p14 == BedwarsShopCategory.Random then
                    v56 = KnitClient.Controllers.BedwarsShopController:getRandomlySelectedItemsAsShopItems()
                else
                    local function v63(p15) -- line: 372
                        -- upvalues: KnitClient (copy)
                        local v64 = KnitClient.Controllers.BedwarsShopController:getRandomlySelectedItems()
                        local itemType = p15.itemType

                        return table.find(v64, itemType) == nil
                    end

                    local t16 = {}
                    local n9 = 0

                    for v65, v66 in v56 do
                        local _ = v65 - 1
                        local v67 = KnitClient.Controllers.BedwarsShopController:getRandomlySelectedItems()
                        local itemType = v66.itemType

                        if table.find(v67, itemType) == nil == true then
                            n9 += 1
                            t16[n9] = v66
                        end
                    end

                    v56 = t16
                end

                if p14 ~= BedwarsShopCategory.Random then
                    local v68 = false

                    for v69, v70 in v56 do
                        local _ = v69 - 1
                        local disabledInQueue = v70.disabledInQueue

                        if disabledInQueue ~= nil then
                            disabledInQueue = table.find(disabledInQueue, QueueType2) ~= nil
                        end

                        local disabled = v70.disabled

                        if not DeviceUtil.isHoarceKat() and not disabledInQueue and not disabled then
                            v68 = true
                            break
                        end
                    end

                    if not v68 then
                        return nil
                    end
                end
            end

            local v71 = getQueueMeta(QueueType2)

            if v71.rankCategory or v71.disableLimitedTimeItems then
                local function v72(p16) -- line: 424
                    return not p16.limitedTimeItem
                end

                local v73 = false

                for v74, v75 in v56 do
                    local _ = v74 - 1

                    if not v75.limitedTimeItem then
                        v73 = true
                        break
                    end
                end

                if not v73 then
                    return nil
                end
            end
        end

        if #v56 == 0 then
            return src.createFragment()
        end

        return src.createElement(ShopCategoryDefault, {
            LayoutOrder = 1,
            Category = p14,
            ShopItems = v56,
            SelectedItem = p1.SelectedItem,
            SetSelectedShopItem = p1.SetSelectedShopItem,
            ShopID = p1.ShopID
        })
    end

    local t17 = {}
    local n10 = 0

    for v76, v77 in v53 do
        local v78 = v54(v77, v76 - 1, v53)

        if v78 ~= nil then
            n10 += 1
            t17[n10] = v78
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
    local v79 = #t19

    for v80, v81 in t17 do
        t19[v79 + v80] = v81
    end

    t13[v52 + 1] = src.createElement(Empty, t18, t19)
    t13[v52 + 2] = src.createElement(ShopCategoryUnlockableList, {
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
