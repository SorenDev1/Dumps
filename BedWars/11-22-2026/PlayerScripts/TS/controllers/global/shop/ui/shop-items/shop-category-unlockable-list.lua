-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local BedwarsShopCategoryMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "shop-category", "bedwars-shop-category-meta").BedwarsShopCategoryMeta
local BedwarsShopCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "shop-category", "bedwars-shop-category-types").BedwarsShopCategory
local ShopCategoryUnlockable = RuntimeLib.import(script, script.Parent, "shop-category-unlockable").ShopCategoryUnlockable

local function v2(p1, p2) -- line: 12
    -- upvalues: Empty (copy), v1 (copy), src (copy), ClientStore (copy), getQueueMeta (copy), BedwarsShopCategoryMeta (copy), BedwarsShopCategory (copy), ShopCategoryUnlockable (copy)
    local _ = p2.useState
    local v3 = v1.values(BedwarsShopCategory)

    local function v4(p3, _) -- line: 15
        -- upvalues: ClientStore (copy), BedwarsShopCategoryMeta (copy)
        local v5 = BedwarsShopCategoryMeta[p3]

        if v5.disabled or not v5.unlockable and v5.UIDisplayType ~= "purchase" then
            return nil
        end

        local unlockable = v5.unlockable

        if unlockable ~= nil then
            unlockable = unlockable.disableTillUnlocked
        end

        return if unlockable ~= true or ClientStore:getState().Game.unlockedShopCategories[p3] ~= nil then p3 else nil
    end

    local t1 = {}
    local n1 = 0

    for v6, v7 in v3 do
        local _ = v6 - 1
        local v8 = BedwarsShopCategoryMeta[v7]
        local v9

        if not v8.disabled and (v8.unlockable or v8.UIDisplayType == "purchase") then
            local unlockable = v8.unlockable

            if unlockable ~= nil then
                unlockable = unlockable.disableTillUnlocked
            end

            if unlockable ~= true or ClientStore:getState().Game.unlockedShopCategories[v7] ~= nil then
                v9 = v7
            end
        end

        if v9 ~= nil then
            n1 += 1
            t1[n1] = v9
        end
    end

    local v11 = math.ceil(#t1 / 2)

    local function v12() -- line: 53
        -- upvalues: p1 (copy), t1 (copy), v11 (copy), Empty (copy), src (copy), getQueueMeta (copy), BedwarsShopCategoryMeta (copy), ShopCategoryUnlockable (copy)
        local t2 = {}
        local n2 = 0
        local v13 = false

        while true do
            if v13 then
                n2 += 1
            else
                v13 = true
            end

            if n2 < v11 then
                local t3 = {}
                local n3 = 0
                local v14 = false

                while true do
                    if v14 then
                        n3 += 1
                    else
                        v14 = true
                    end

                    if not (n3 < 2) then
                        break
                    end

                    local v15 = #t1
                    local v16 = t1[v15]

                    t1[v15] = nil

                    if v16 then
                        table.insert(t3, v16)
                    end
                end

                if #t3 ~= 0 then
                    local function v17(p5, p6) -- line: 94
                        -- upvalues: p1 (copy), src (copy), getQueueMeta (copy), BedwarsShopCategoryMeta (copy), ShopCategoryUnlockable (copy)
                        local v18 = BedwarsShopCategoryMeta[p5]
                        local ShopItems = p1.ShopItems
                        local t4 = {}
                        local n4 = 0

                        for v19, v20 in ShopItems do
                            local _ = v19 - 1

                            if v20.category == p5 == true then
                                n4 += 1
                                t4[n4] = v20
                            end
                        end

                        local QueueType = p1.QueueType

                        if QueueType then
                            local v21 = false

                            for v22, v23 in t4 do
                                local _ = v22 - 1
                                local disabledInQueue = v23.disabledInQueue

                                if disabledInQueue ~= nil then
                                    disabledInQueue = table.find(disabledInQueue, QueueType) ~= nil
                                end

                                if not disabledInQueue and not v23.disabled then
                                    v21 = true
                                    break
                                end
                            end

                            if not v21 then
                                return nil
                            end

                            local v24 = getQueueMeta(QueueType)

                            if v24.rankCategory or v24.disableLimitedTimeItems then
                                local function v25(p7) -- line: 142
                                    return not p7.limitedTimeItem
                                end

                                local v26 = false

                                for v27, v28 in t4 do
                                    local _ = v27 - 1

                                    if not v28.limitedTimeItem then
                                        v26 = true
                                        break
                                    end
                                end

                                if not v26 then
                                    return nil
                                end
                            end
                        end

                        local t5 = {
                            AppId = "ShopCategoryUnlockable_" .. p5,
                            Size = UDim2.new(0.5, -6, 0, 0),
                            Category = p5,
                            ShopItems = t4,
                            SelectedItem = p1.SelectedItem,
                            SetSelectedShopItem = p1.SetSelectedShopItem,
                            ShopID = p1.ShopID
                        }
                        local layoutOrder = v18.layoutOrder

                        t5.LayoutOrder = if layoutOrder == nil then p6 else layoutOrder
                        t5.ObservedInventory = p1.ObservedInventory
                        t5.IsHomeBase = p1.IsHomeBase

                        return src.createElement(ShopCategoryUnlockable, t5)
                    end

                    local t6 = {}
                    local n5 = 0

                    for v29, v30 in t3 do
                        local v31 = v17(v30, v29 - 1, t3)

                        if v31 ~= nil then
                            n5 += 1
                            t6[n5] = v31
                        end
                    end

                    local t7 = {
                        AutomaticSize = "Y",
                        Size = UDim2.fromScale(1, 0),
                        LayoutOrder = n2
                    }
                    local t8 = {
                        src.createElement("UIListLayout", {
                            VerticalAlignment = "Top",
                            HorizontalAlignment = "Left",
                            FillDirection = "Horizontal",
                            SortOrder = "LayoutOrder",
                            Padding = UDim.new(0, 12)
                        })
                    }
                    local v32 = #t8

                    for v33, v34 in t6 do
                        t8[v32 + v33] = v34
                    end

                    table.insert(t2, (src.createElement(Empty, t7, t8)))
                end

                continue
            end

            break
        end

        return t2
    end

    local t9 = {
        AutomaticSize = "Y",
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0)
    }
    local t10 = {
        src.createElement("UIListLayout", {
            VerticalAlignment = "Top",
            HorizontalAlignment = "Left",
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 18)
        })
    }
    local v36 = #t10

    for v37, v38 in v12() do
        t10[v36 + v37] = v38
    end

    return src.createFragment({
        ShopCategoryUnlockableList = src.createElement(Empty, t9, t10)
    })
end

return {
    ShopCategoryUnlockableList = src2.new(src)(v2)
}
