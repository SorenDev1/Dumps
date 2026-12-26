-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ComponentUtil, DeviceUtil = out.ComponentUtil, out.DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitServer = src.KnitClient, src.KnitServer
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, Workspace = services.RunService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "components", "shop-component").default
local Summer2025Constants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "events", "summer-2025", "summer-2025-constants").Summer2025Constants
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta")
local getQueueMeta, QueueMeta = v2.getQueueMeta, v2.QueueMeta
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local TeamColorHex = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "team", "team-color-hex").TeamColorHex
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local WeaponType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weapon-util").WeaponType
local BedwarsArmorSet = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bedwars-armor-set").BedwarsArmorSet
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local SpiritSummonerBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-summoner", "spirit-summoner-constants").SpiritSummonerBalance
local v3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "trapper", "trapper-constants")
local TrapperTrapMeta, TrapperTraps = v3.TrapperTrapMeta, v3.TrapperTraps
local applyBedwarsShopFilters = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop-filter").applyBedwarsShopFilters
local getBedwarsShopOverrides = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop-override").getBedwarsShopOverrides
local BedwarsShopCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "shop-category", "bedwars-shop-category-types").BedwarsShopCategory
local t1 = {
    BedwarsKit.BARBARIAN,
    BedwarsKit.DASHER,
    BedwarsKit.FROSTY_HAMMER,
    BedwarsKit.TINKER,
    BedwarsKit.SUMMONER,
    BedwarsKit.VOID_KNIGHT,
    BedwarsKit.GUN_BLADE
}
local t2 = {}
local v4 = #t2
local v5 = #t1

table.move(t1, 1, v5, v4 + 1, t2)

local v6 = v4 + v5

t2[v6 + 1] = BedwarsKit.ICE_QUEEN
t2[v6 + 2] = BedwarsKit.EMBER
t2[v6 + 3] = BedwarsKit.LUMEN

local t3 = {
    BedwarsKit.BIGMAN,
    BedwarsKit.TINKER,
    BedwarsKit.VOID_KNIGHT
}
local t4 = {
    BedwarsKit.WIZARD
}
local v7 = #t4

table.move(t2, 1, #t2, v7 + 1, t4)

local t5 = {}
local t6

local function getShopItemBase(p1, p2, p3) -- line: 56
    -- upvalues: ComponentUtil (copy), v1 (copy), default (copy), getBedwarsShopOverrides (copy), t6 (ref)
    local v8

    for v9, v10 in (ComponentUtil:getAllComponents(default)) do
        local _ = v9 - 1

        if v10.attributes.Id == (if p3 == nil then p3 else p3.shopId) == true then
            v8 = v10
            break
        end

        v8 = nil
    end

    local t7 = {}
    local v11 = if v8 == nil then v8 else v8:getShopItems()

    if v11 == nil then
        v11 = t6
    end

    for v12, v13 in v11 do
        local _ = v12 - 1

        t7[v13.itemType] = v13
    end

    local v14 = t7[p1]
    local v15 = v14 and v1.deepCopy(v14)

    if p2 and not (if v8 == nil then v8 else v8.attributes.DisableShopOverrides) then
        local v16 = v15

        for _, v17 in getBedwarsShopOverrides() do
            if v17:shouldApply(p2) then
                local v18

                for v19, v20 in (v17:getOverride(p2, t7)) do
                    local _ = v19 - 1

                    if v20.itemType == p1 == true then
                        v18 = v20
                        break
                    end

                    v18 = nil
                end

                if v18 then
                    if not v16 or v18.fullObjectOverride then
                        v16 = v1.deepCopy(v18)
                    else
                        for _, v21 in v1.keys(v18) do
                            if v21 ~= "fullObjectOverride" then
                                v16[v21] = v18[v21]
                            end
                        end
                    end
                end
            end

            v15 = v16
        end
    end

    return v15
end

t5.getShopItemBase = getShopItemBase

local getAdjustedShopPrice

local function getShopItem(p4, p5, p6) -- line: 145
    -- upvalues: v1 (copy), getShopItemBase (copy), getAdjustedShopPrice (ref)
    local v22 = getShopItemBase(p4, p5, {
        shopId = if p6 == nil then p6 else p6.shopId
    })
    local v23 = v22

    if v22 and p5 then
        local v24 = getAdjustedShopPrice(v22, p5)

        if v24 ~= v22.price then
            v23 = v1.deepCopy(v22)
            v23.price = v24
        end
    end

    return v23
end

t5.getShopItem = getShopItem

function t5.getShop(p7, p8, p9, p10) -- line: 168
    -- upvalues: ComponentUtil (copy), DeviceUtil (copy), KnitClient (copy), KnitServer (copy), v1 (copy), RunService (copy), Workspace (copy), default (copy), QueueMeta (copy), applyBedwarsShopFilters (copy), getBedwarsShopOverrides (copy), t6 (ref), getAdjustedShopPrice (ref), getShopItem (copy)
    local v25

    for v26, v27 in (ComponentUtil:getAllComponents(default)) do
        local _ = v26 - 1

        if v27.attributes.Id == p8 == true then
            v25 = v27
            break
        end

        v25 = nil
    end

    local v28 = if p10 ~= nil then p10 elseif v25 == nil then v25 else v25:getShopItems()
    local v29 = if v28 then v1.deepCopy(v28) else v1.deepCopy(t6)

    if p7 and not (if v25 == nil then v25 else v25.attributes.DisableShopOverrides) then
        local t9 = {}

        for _, v30 in v29 do
            t9[v30.itemType] = v30
        end

        for _, v31 in getBedwarsShopOverrides() do
            if v31:shouldApply(p7) then
                for _, v32 in v31:getOverride(p7, t9) do
                    ({})[1] = v32

                    local v33

                    for v34, v35 in v29 do
                        local _ = v34 - 1

                        if v35.itemType == v32.itemType == true then
                            v33 = v35
                            break
                        end

                        v33 = nil
                    end

                    if not v33 or v32.fullObjectOverride then
                        local n2 = -1

                        for v40, v41 in v29 do
                            local _ = v40 - 1

                            if v41.itemType == v32.itemType == true then
                                n2 = v40 - 1
                                break
                            end
                        end

                        if n2 == -1 then
                            table.insert(v29, (v1.deepCopy(v32)))
                        else
                            v29[n2 + 1] = v1.deepCopy(v32)
                        end
                    else
                        for _, v39 in v1.keys(v32) do
                            if v39 ~= "fullObjectOverride" then
                                v33[v39] = v32[v39]
                            end
                        end
                    end

                    if v32.replaceItem then
                        local v43

                        for v44, v45 in v29 do
                            local _ = v44 - 1

                            if v45.itemType == v32.replaceItem == true then
                                v43 = v45
                                break
                            end

                            v43 = nil
                        end

                        if v43 then
                            local v46 = (table.find(v29, v43) or 0) - 1

                            table.remove(v29, v46 + 1)
                        end
                    end
                end
            end
        end
    end

    if v29 ~= nil then
        local function v47(p11) -- line: 298
            local v48 = p11 ~= nil
            local v49 = p11.price ~= nil

            return v48 and v49
        end

        local t10 = {}
        local n3 = 0

        for v50, v51 in v29 do
            local _ = v50 - 1
            local v52 = v51 ~= nil
            local v53 = v51.price ~= nil

            if (v52 and v53) == true then
                n3 += 1
                t10[n3] = v51
            end
        end

        v29 = t10
    end

    if p9 and p7 then
        v29 = v29 and applyBedwarsShopFilters(p7, v29)
    end

    local function v54(p12) -- line: 325
        local v55 = p12 ~= nil
        local v56 = p12.price ~= nil

        return v55 and v56
    end

    local t11 = {}
    local n4 = 0

    for v57, v58 in v29 do
        local _ = v57 - 1
        local v59 = v58 ~= nil
        local v60 = v58.price ~= nil

        if (v59 and v60) == true then
            n4 += 1
            t11[n4] = v58
        end
    end

    local t12 = t11

    if p7 then
        for _, v61 in t11 do
            v61.price = getAdjustedShopPrice(v61, p7)
        end
    end

    local QueueType = Workspace:GetAttribute("QueueType")

    if QueueType then
        local function v62(p13) -- line: 354
            -- upvalues: QueueType (copy), QueueMeta (copy)
            if p13.limitedTimeItem and (QueueMeta[QueueType].rankCategory or QueueMeta[QueueType].disableLimitedTimeItems) or p13.disabled then
                return false
            end

            local disabledInQueue = p13.disabledInQueue

            if disabledInQueue ~= nil then
                disabledInQueue = table.find(disabledInQueue, QueueType) ~= nil
            end

            if disabledInQueue then
                return false
            end

            return not (p13.enabledOnlyInQueue and table.find(p13.enabledOnlyInQueue, QueueType) == nil)
        end

        local t13 = {}
        local n5 = 0

        for v63, v64 in t11 do
            if v62(v64, v63 - 1, t11) == true then
                n5 += 1
                t13[n5] = v64
            end
        end

        t12 = t13
    end

    local v65 = {}

    if not DeviceUtil.isHoarceKat() then
        v65 = if RunService:IsServer() then KnitServer.Services.BedwarsShopService:getRandomlySelectedItems() else KnitClient.Controllers.BedwarsShopController:getRandomlySelectedItems()
    end

    local function v66(p14) -- line: 399
        -- upvalues: p7 (copy), p8 (copy), t12 (ref), getShopItem (copy)
        local v67 = getShopItem(p14, p7, {
            shopId = p8
        })

        if v67 == nil then
            return nil
        end

        local t14 = t12
        local v68

        for v69, v70 in t14 do
            local _ = v69 - 1

            if v70.itemType == p14 == true then
                v68 = v70
                break
            end

            v68 = nil
        end

        if v68 then
            return nil
        end

        table.insert(t14, v67)
    end

    for v71, v72 in v65 do
        v66(v72, v71 - 1, v65)
    end

    return t12
end

function t5.getTeamWoolById(p15) -- line: 430
    -- upvalues: ItemType (copy)
    if p15 == "1" then
        return ItemType.WOOL_BLUE
    end

    if p15 == "2" then
        return ItemType.WOOL_ORANGE
    end

    if p15 == "3" then
        return ItemType.WOOL_PINK
    end

    if p15 == "4" then
        return ItemType.WOOL_YELLOW
    end

    if p15 == "5" then
        return ItemType.WOOL_BROWN
    end

    if p15 ~= "6" then
        if p15 == "7" then
            return ItemType.WOOL_CYAN
        end

        if p15 == "8" then
            return ItemType.WOOL_PURPLE
        end
    end

    return ItemType.WOOL_WHITE
end

function t5.getTeamWoolByColorHex(p16) -- line: 460
    -- upvalues: TeamColorHex (copy), ItemType (copy)
    if p16 == TeamColorHex.lightBlue then
        return ItemType.WOOL_BLUE
    end

    if p16 == TeamColorHex.orange then
        return ItemType.WOOL_ORANGE
    end

    if p16 == TeamColorHex.pink then
        return ItemType.WOOL_PINK
    end

    if p16 == TeamColorHex.yellow then
        return ItemType.WOOL_YELLOW
    end

    if p16 == TeamColorHex.brown then
        return ItemType.WOOL_BROWN
    end

    if p16 ~= TeamColorHex.white then
        if p16 == TeamColorHex.cyan then
            return ItemType.WOOL_CYAN
        end

        if p16 == TeamColorHex.purple then
            return ItemType.WOOL_PURPLE
        end

        if p16 == TeamColorHex.red then
            return ItemType.WOOL_RED
        end

        if p16 == TeamColorHex.green then
            return ItemType.WOOL_GREEN
        end
    end

    return ItemType.WOOL_WHITE
end

t5.Pickaxes = {
    ItemType.WOOD_PICKAXE,
    ItemType.STONE_PICKAXE,
    ItemType.IRON_PICKAXE,
    ItemType.DIAMOND_PICKAXE
}
t5.Axes = {
    ItemType.WOOD_AXE,
    ItemType.STONE_AXE,
    ItemType.IRON_AXE,
    ItemType.DIAMOND_AXE
}

local t15 = {
    {
        amount = 16,
        price = 8,
        itemType = ItemType.WOOL_WHITE,
        currency = ItemType.IRON,
        category = BedwarsShopCategory.Blocks,
        disabledInQueue = { QueueType.MINE_WARS }
    },
    {
        amount = 16,
        price = 40,
        itemType = ItemType.STONE_BRICK,
        currency = ItemType.IRON,
        category = BedwarsShopCategory.Blocks,
        disabledInQueue = { QueueType.MINE_WARS }
    },
    {
        amount = 8,
        price = 14,
        itemType = ItemType.WOOD_PLANK_OAK,
        currency = ItemType.IRON,
        category = BedwarsShopCategory.Blocks,
        disabledInQueue = { QueueType.MINE_WARS }
    },
    {
        amount = 4,
        price = 16,
        itemType = ItemType.BLASTPROOF_CERAMIC,
        currency = ItemType.IRON,
        category = BedwarsShopCategory.Blocks,
        disabledInQueue = {
            QueueType.TNT_WARS,
            QueueType.MINE_WARS
        }
    },
    {
        amount = 4,
        price = 1,
        itemType = ItemType.OBSIDIAN,
        currency = ItemType.EMERALD,
        category = BedwarsShopCategory.Blocks,
        disabledInQueue = {
            QueueType.TNT_WARS,
            QueueType.MINE_WARS
        }
    },
    {
        amount = 4,
        price = 16,
        limitedTimeItem = true,
        disabled = true,
        itemType = ItemType.MAGIC_GLASS,
        currency = ItemType.IRON,
        category = BedwarsShopCategory.Random,
        disabledInQueue = { QueueType.TNT_WARS }
    },
    {
        amount = 1,
        price = 0,
        lockAfterPurchase = true,
        ignoreAttribute = "DisableSword",
        itemType = ItemType.WOOD_SWORD,
        currency = ItemType.IRON,
        ignoredByKit = t4,
        category = BedwarsShopCategory.Combat,
        disabledInQueue = { QueueType.TNT_WARS },
        spawnWithItems = { ItemType.WOOD_SWORD },
        superiorItems = { ItemType.STONE_SWORD }
    },
    {
        amount = 1,
        price = 20,
        lockAfterPurchase = true,
        skipRequireInInventoryToTierUp = true,
        ignoreAttribute = "DisableSword",
        itemType = ItemType.STONE_SWORD,
        currency = ItemType.IRON,
        ignoredByKit = t1,
        category = BedwarsShopCategory.Combat,
        disabledInQueue = { QueueType.TNT_WARS },
        prevTier = ItemType.WOOD_SWORD,
        nextTier = ItemType.IRON_SWORD,
        superiorItems = { ItemType.IRON_SWORD },
        spawnWithItems = { ItemType.STONE_SWORD }
    },
    {
        amount = 1,
        price = 70,
        lockAfterPurchase = true,
        ignoreAttribute = "DisableSword",
        itemType = ItemType.IRON_SWORD,
        currency = ItemType.IRON,
        ignoredByKit = t1,
        category = BedwarsShopCategory.Combat,
        disabledInQueue = { QueueType.TNT_WARS },
        superiorItems = {
            ItemType.DIAMOND_SWORD,
            ItemType.HEAVENLY_SWORD,
            ItemType.INFERNAL_SABER,
            ItemType.ICE_SWORD
        },
        prevTier = ItemType.STONE_SWORD,
        nextTier = ItemType.DIAMOND_SWORD,
        spawnWithItems = { ItemType.IRON_SWORD }
    },
    {
        amount = 1,
        price = 4,
        lockAfterPurchase = true,
        canDowngrade = true,
        ignoreAttribute = "DisableSword",
        itemType = ItemType.DIAMOND_SWORD,
        currency = ItemType.EMERALD,
        ignoredByKit = t2,
        category = BedwarsShopCategory.Combat,
        disabledInQueue = {
            QueueType.TNT_WARS,
            QueueType.BEDWARS_OG_TO4
        },
        superiorItems = { ItemType.EMERALD_SWORD },
        prevTier = ItemType.IRON_SWORD,
        nextTier = ItemType.EMERALD_SWORD,
        spawnWithItems = { ItemType.IRON_SWORD }
    },
    {
        amount = 1,
        price = 20,
        lockAfterPurchase = true,
        ignoreAttribute = "DisableSword",
        canDowngrade = true,
        itemType = ItemType.EMERALD_SWORD,
        currency = ItemType.EMERALD,
        ignoredByKit = t2,
        category = BedwarsShopCategory.Combat,
        disabledInQueue = {
            QueueType.TNT_WARS,
            QueueType.BEDWARS_OG_TO4
        },
        spawnWithItems = { ItemType.DIAMOND_SWORD },
        prevTier = ItemType.DIAMOND_SWORD
    },
    {
        amount = 0,
        price = 0,
        lockAfterPurchase = true,
        disabled = true,
        itemType = ItemType.WOOD_DAO,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.DASHER },
        category = BedwarsShopCategory.Combat,
        spawnWithItems = { ItemType.WOOD_DAO },
        superiorItems = { ItemType.STONE_DAO }
    },
    {
        amount = 1,
        price = 28,
        lockAfterPurchase = true,
        itemType = ItemType.STONE_DAO,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.DASHER },
        category = BedwarsShopCategory.Combat,
        superiorItems = { ItemType.IRON_DAO },
        nextTier = ItemType.IRON_DAO,
        spawnWithItems = { ItemType.STONE_DAO }
    },
    {
        amount = 1,
        price = 85,
        lockAfterPurchase = true,
        itemType = ItemType.IRON_DAO,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.DASHER },
        prevTier = ItemType.STONE_DAO,
        category = BedwarsShopCategory.Combat,
        superiorItems = { ItemType.DIAMOND_DAO },
        nextTier = ItemType.DIAMOND_DAO,
        spawnWithItems = { ItemType.IRON_DAO }
    },
    {
        amount = 1,
        price = 6,
        lockAfterPurchase = true,
        canDowngrade = true,
        itemType = ItemType.DIAMOND_DAO,
        currency = ItemType.EMERALD,
        requiresKit = { BedwarsKit.DASHER },
        prevTier = ItemType.IRON_DAO,
        category = BedwarsShopCategory.Combat,
        superiorItems = { ItemType.EMERALD_DAO },
        nextTier = ItemType.EMERALD_DAO,
        spawnWithItems = { ItemType.IRON_DAO }
    },
    {
        amount = 1,
        price = 24,
        lockAfterPurchase = true,
        canDowngrade = true,
        itemType = ItemType.EMERALD_DAO,
        currency = ItemType.EMERALD,
        requiresKit = { BedwarsKit.DASHER },
        prevTier = ItemType.DIAMOND_DAO,
        category = BedwarsShopCategory.Combat,
        spawnWithItems = { ItemType.DIAMOND_DAO }
    },
    {
        amount = 1,
        price = 10,
        lockAfterPurchase = true,
        itemType = ItemType.VOID_SWORD,
        currency = ItemType.VOID_CRYSTAL,
        ignoredByKit = {
            BedwarsKit.BARBARIAN,
            BedwarsKit.DASHER,
            BedwarsKit.GUN_BLADE
        },
        category = BedwarsShopCategory.Void
    },
    {
        amount = 0,
        price = 0,
        lockAfterPurchase = true,
        disabled = true,
        itemType = ItemType.WOOD_GUN_BLADE,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.GUN_BLADE },
        category = BedwarsShopCategory.Combat,
        superiorItems = { ItemType.STONE_GUN_BLADE }
    },
    {
        amount = 1,
        price = 28,
        lockAfterPurchase = true,
        itemType = ItemType.STONE_GUN_BLADE,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.GUN_BLADE },
        category = BedwarsShopCategory.Combat,
        superiorItems = { ItemType.IRON_GUN_BLADE },
        nextTier = ItemType.IRON_GUN_BLADE,
        spawnWithItems = { ItemType.STONE_GUN_BLADE }
    },
    {
        amount = 1,
        price = 85,
        lockAfterPurchase = true,
        itemType = ItemType.IRON_GUN_BLADE,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.GUN_BLADE },
        category = BedwarsShopCategory.Combat,
        superiorItems = { ItemType.DIAMOND_GUN_BLADE },
        nextTier = ItemType.DIAMOND_GUN_BLADE,
        spawnWithItems = { ItemType.IRON_GUN_BLADE }
    },
    {
        amount = 1,
        price = 5,
        lockAfterPurchase = true,
        canDowngrade = true,
        itemType = ItemType.DIAMOND_GUN_BLADE,
        currency = ItemType.EMERALD,
        requiresKit = { BedwarsKit.GUN_BLADE },
        category = BedwarsShopCategory.Combat,
        superiorItems = { ItemType.EMERALD_GUN_BLADE },
        nextTier = ItemType.EMERALD_GUN_BLADE,
        spawnWithItems = { ItemType.IRON_GUN_BLADE }
    },
    {
        amount = 1,
        price = 22,
        lockAfterPurchase = true,
        canDowngrade = true,
        itemType = ItemType.EMERALD_GUN_BLADE,
        currency = ItemType.EMERALD,
        requiresKit = { BedwarsKit.GUN_BLADE },
        category = BedwarsShopCategory.Combat,
        spawnWithItems = { ItemType.DIAMOND_GUN_BLADE }
    },
    {
        amount = 1,
        price = 0,
        lockAfterPurchase = true,
        itemType = ItemType.WOOD_SCYTHE,
        currency = ItemType.IRON,
        ignoredByKit = t4,
        category = BedwarsShopCategory.Combat,
        disabledInQueue = { QueueType.TNT_WARS },
        spawnWithItems = { ItemType.WOOD_SCYTHE },
        superiorItems = { ItemType.STONE_SCYTHE },
        requireAttribute = WeaponType.SCYTHE
    },
    {
        amount = 1,
        price = 20,
        lockAfterPurchase = true,
        itemType = ItemType.STONE_SCYTHE,
        currency = ItemType.IRON,
        ignoredByKit = t1,
        category = BedwarsShopCategory.Combat,
        disabledInQueue = { QueueType.TNT_WARS },
        nextTier = ItemType.IRON_SCYTHE,
        superiorItems = { ItemType.IRON_SCYTHE },
        spawnWithItems = { ItemType.STONE_SCYTHE },
        requireAttribute = WeaponType.SCYTHE
    },
    {
        amount = 1,
        price = 70,
        lockAfterPurchase = true,
        itemType = ItemType.IRON_SCYTHE,
        currency = ItemType.IRON,
        ignoredByKit = t1,
        prevTier = ItemType.STONE_SCYTHE,
        category = BedwarsShopCategory.Combat,
        disabledInQueue = { QueueType.TNT_WARS },
        superiorItems = { ItemType.DIAMOND_SCYTHE },
        nextTier = ItemType.DIAMOND_SCYTHE,
        spawnWithItems = { ItemType.IRON_SCYTHE },
        requireAttribute = WeaponType.SCYTHE
    },
    {
        amount = 1,
        price = 4,
        lockAfterPurchase = true,
        canDowngrade = true,
        itemType = ItemType.DIAMOND_SCYTHE,
        currency = ItemType.EMERALD,
        ignoredByKit = t2,
        prevTier = ItemType.IRON_SCYTHE,
        category = BedwarsShopCategory.Combat,
        disabledInQueue = {
            QueueType.TNT_WARS,
            QueueType.BEDWARS_OG_TO4
        },
        superiorItems = { ItemType.MYTHIC_SCYTHE },
        nextTier = ItemType.MYTHIC_SCYTHE,
        spawnWithItems = { ItemType.IRON_SCYTHE },
        requireAttribute = WeaponType.SCYTHE
    },
    {
        amount = 1,
        price = 20,
        lockAfterPurchase = true,
        canDowngrade = true,
        itemType = ItemType.MYTHIC_SCYTHE,
        currency = ItemType.EMERALD,
        ignoredByKit = t2,
        prevTier = ItemType.DIAMOND_SCYTHE,
        category = BedwarsShopCategory.Combat,
        disabledInQueue = {
            QueueType.TNT_WARS,
            QueueType.BEDWARS_OG_TO4
        },
        requireAttribute = WeaponType.SCYTHE
    },
    {
        amount = 1,
        price = 0,
        lockAfterPurchase = true,
        itemType = ItemType.WOOD_GREAT_HAMMER,
        currency = ItemType.IRON,
        ignoredByKit = t4,
        category = BedwarsShopCategory.Combat,
        disabledInQueue = { QueueType.TNT_WARS },
        spawnWithItems = { ItemType.WOOD_GREAT_HAMMER },
        superiorItems = { ItemType.STONE_GREAT_HAMMER },
        requireAttribute = WeaponType.GREAT_HAMMER
    },
    {
        amount = 1,
        price = 20,
        lockAfterPurchase = true,
        itemType = ItemType.STONE_GREAT_HAMMER,
        currency = ItemType.IRON,
        ignoredByKit = t1,
        category = BedwarsShopCategory.Combat,
        disabledInQueue = { QueueType.TNT_WARS },
        nextTier = ItemType.IRON_GREAT_HAMMER,
        superiorItems = { ItemType.IRON_GREAT_HAMMER },
        spawnWithItems = { ItemType.STONE_GREAT_HAMMER },
        requireAttribute = WeaponType.GREAT_HAMMER
    },
    {
        amount = 1,
        price = 70,
        lockAfterPurchase = true,
        itemType = ItemType.IRON_GREAT_HAMMER,
        currency = ItemType.IRON,
        ignoredByKit = t1,
        prevTier = ItemType.STONE_GREAT_HAMMER,
        category = BedwarsShopCategory.Combat,
        disabledInQueue = { QueueType.TNT_WARS },
        superiorItems = { ItemType.DIAMOND_GREAT_HAMMER },
        nextTier = ItemType.DIAMOND_GREAT_HAMMER,
        spawnWithItems = { ItemType.IRON_GREAT_HAMMER },
        requireAttribute = WeaponType.GREAT_HAMMER
    },
    {
        amount = 1,
        price = 4,
        lockAfterPurchase = true,
        canDowngrade = true,
        itemType = ItemType.DIAMOND_GREAT_HAMMER,
        currency = ItemType.EMERALD,
        ignoredByKit = t2,
        prevTier = ItemType.IRON_GREAT_HAMMER,
        category = BedwarsShopCategory.Combat,
        disabledInQueue = {
            QueueType.TNT_WARS,
            QueueType.BEDWARS_OG_TO4
        },
        superiorItems = { ItemType.MYTHIC_GREAT_HAMMER },
        nextTier = ItemType.MYTHIC_GREAT_HAMMER,
        spawnWithItems = { ItemType.IRON_GREAT_HAMMER },
        requireAttribute = WeaponType.GREAT_HAMMER
    },
    {
        amount = 1,
        price = 20,
        lockAfterPurchase = true,
        canDowngrade = true,
        itemType = ItemType.MYTHIC_GREAT_HAMMER,
        currency = ItemType.EMERALD,
        ignoredByKit = t2,
        prevTier = ItemType.DIAMOND_GREAT_HAMMER,
        category = BedwarsShopCategory.Combat,
        disabledInQueue = {
            QueueType.TNT_WARS,
            QueueType.BEDWARS_OG_TO4
        },
        requireAttribute = WeaponType.GREAT_HAMMER
    },
    {
        amount = 1,
        price = 0,
        lockAfterPurchase = true,
        itemType = ItemType.WOOD_DAGGER,
        currency = ItemType.IRON,
        ignoredByKit = t4,
        category = BedwarsShopCategory.Combat,
        disabledInQueue = { QueueType.TNT_WARS },
        spawnWithItems = { ItemType.WOOD_DAGGER },
        superiorItems = { ItemType.STONE_DAGGER },
        requireAttribute = WeaponType.DAGGER
    },
    {
        amount = 1,
        price = 20,
        lockAfterPurchase = true,
        itemType = ItemType.STONE_DAGGER,
        currency = ItemType.IRON,
        ignoredByKit = t1,
        category = BedwarsShopCategory.Combat,
        disabledInQueue = { QueueType.TNT_WARS },
        nextTier = ItemType.IRON_DAGGER,
        superiorItems = { ItemType.IRON_DAGGER },
        spawnWithItems = { ItemType.STONE_DAGGER },
        requireAttribute = WeaponType.DAGGER
    },
    {
        amount = 1,
        price = 70,
        lockAfterPurchase = true,
        itemType = ItemType.IRON_DAGGER,
        currency = ItemType.IRON,
        ignoredByKit = t1,
        prevTier = ItemType.STONE_DAGGER,
        category = BedwarsShopCategory.Combat,
        disabledInQueue = { QueueType.TNT_WARS },
        superiorItems = { ItemType.DIAMOND_DAGGER },
        nextTier = ItemType.DIAMOND_DAGGER,
        spawnWithItems = { ItemType.IRON_DAGGER },
        requireAttribute = WeaponType.DAGGER
    },
    {
        amount = 1,
        price = 4,
        lockAfterPurchase = true,
        canDowngrade = true,
        itemType = ItemType.DIAMOND_DAGGER,
        currency = ItemType.EMERALD,
        ignoredByKit = t2,
        prevTier = ItemType.IRON_DAGGER,
        category = BedwarsShopCategory.Combat,
        disabledInQueue = {
            QueueType.TNT_WARS,
            QueueType.BEDWARS_OG_TO4
        },
        superiorItems = { ItemType.MYTHIC_DAGGER },
        nextTier = ItemType.MYTHIC_DAGGER,
        spawnWithItems = { ItemType.IRON_DAGGER },
        requireAttribute = WeaponType.DAGGER
    },
    {
        amount = 1,
        price = 20,
        lockAfterPurchase = true,
        canDowngrade = true,
        itemType = ItemType.MYTHIC_DAGGER,
        currency = ItemType.EMERALD,
        ignoredByKit = t2,
        prevTier = ItemType.DIAMOND_DAGGER,
        category = BedwarsShopCategory.Combat,
        disabledInQueue = {
            QueueType.TNT_WARS,
            QueueType.BEDWARS_OG_TO4
        },
        requireAttribute = WeaponType.DAGGER
    },
    {
        amount = 1,
        price = 0,
        lockAfterPurchase = true,
        itemType = ItemType.WOOD_GAUNTLETS,
        currency = ItemType.IRON,
        ignoredByKit = t4,
        category = BedwarsShopCategory.Combat,
        disabledInQueue = { QueueType.TNT_WARS },
        spawnWithItems = { ItemType.WOOD_GAUNTLETS },
        superiorItems = { ItemType.STONE_GAUNTLETS },
        requireAttribute = WeaponType.GAUNTLETS
    },
    {
        amount = 1,
        price = 20,
        lockAfterPurchase = true,
        itemType = ItemType.STONE_GAUNTLETS,
        currency = ItemType.IRON,
        ignoredByKit = t1,
        category = BedwarsShopCategory.Combat,
        disabledInQueue = { QueueType.TNT_WARS },
        nextTier = ItemType.IRON_GAUNTLETS,
        superiorItems = { ItemType.IRON_GAUNTLETS },
        spawnWithItems = { ItemType.STONE_GAUNTLETS },
        requireAttribute = WeaponType.GAUNTLETS
    },
    {
        amount = 1,
        price = 70,
        lockAfterPurchase = true,
        itemType = ItemType.IRON_GAUNTLETS,
        currency = ItemType.IRON,
        ignoredByKit = t1,
        prevTier = ItemType.STONE_GAUNTLETS,
        category = BedwarsShopCategory.Combat,
        disabledInQueue = { QueueType.TNT_WARS },
        superiorItems = { ItemType.DIAMOND_GAUNTLETS },
        nextTier = ItemType.DIAMOND_GAUNTLETS,
        spawnWithItems = { ItemType.IRON_GAUNTLETS },
        requireAttribute = WeaponType.GAUNTLETS
    },
    {
        amount = 1,
        price = 4,
        lockAfterPurchase = true,
        canDowngrade = true,
        itemType = ItemType.DIAMOND_GAUNTLETS,
        currency = ItemType.EMERALD,
        ignoredByKit = t2,
        prevTier = ItemType.IRON_GAUNTLETS,
        category = BedwarsShopCategory.Combat,
        disabledInQueue = {
            QueueType.TNT_WARS,
            QueueType.BEDWARS_OG_TO4
        },
        superiorItems = { ItemType.MYTHIC_GAUNTLETS_PLAIN },
        nextTier = ItemType.MYTHIC_GAUNTLETS_PLAIN,
        spawnWithItems = { ItemType.IRON_GAUNTLETS },
        requireAttribute = WeaponType.GAUNTLETS
    },
    {
        amount = 1,
        price = 20,
        lockAfterPurchase = true,
        canDowngrade = true,
        itemType = ItemType.MYTHIC_GAUNTLETS_PLAIN,
        currency = ItemType.EMERALD,
        ignoredByKit = t2,
        prevTier = ItemType.DIAMOND_GAUNTLETS,
        category = BedwarsShopCategory.Combat,
        disabledInQueue = {
            QueueType.TNT_WARS,
            QueueType.BEDWARS_OG_TO4
        },
        requireAttribute = WeaponType.GAUNTLETS
    },
    {
        customDisplayName = "Leather Armor",
        amount = 1,
        price = 50,
        lockAfterPurchase = true,
        itemType = ItemType.LEATHER_CHESTPLATE,
        currency = ItemType.IRON,
        spawnWithItems = BedwarsArmorSet.LEATHER,
        nextTier = ItemType.IRON_CHESTPLATE,
        ignoredByKit = t3,
        category = BedwarsShopCategory.Combat,
        superiorItems = { ItemType.IRON_CHESTPLATE }
    },
    {
        customDisplayName = "Iron Armor",
        amount = 1,
        price = 120,
        lockAfterPurchase = true,
        tiered = true,
        itemType = ItemType.IRON_CHESTPLATE,
        currency = ItemType.IRON,
        spawnWithItems = BedwarsArmorSet.IRON,
        category = BedwarsShopCategory.Combat,
        prevTier = ItemType.LEATHER_CHESTPLATE,
        nextTier = ItemType.DIAMOND_CHESTPLATE,
        ignoredByKit = t3
    },
    {
        customDisplayName = "Diamond Armor",
        amount = 1,
        price = 8,
        lockAfterPurchase = true,
        tiered = true,
        itemType = ItemType.DIAMOND_CHESTPLATE,
        currency = ItemType.EMERALD,
        spawnWithItems = BedwarsArmorSet.DIAMOND,
        category = BedwarsShopCategory.Combat,
        prevTier = ItemType.IRON_CHESTPLATE,
        nextTier = ItemType.EMERALD_CHESTPLATE,
        ignoredByKit = t3
    },
    {
        customDisplayName = "Emerald Armor",
        amount = 1,
        price = 40,
        lockAfterPurchase = true,
        tiered = true,
        itemType = ItemType.EMERALD_CHESTPLATE,
        currency = ItemType.EMERALD,
        spawnWithItems = BedwarsArmorSet.EMERALD,
        prevTier = ItemType.DIAMOND_CHESTPLATE,
        ignoredByKit = t3,
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 40,
        lockAfterPurchase = true,
        itemType = ItemType.VOID_AXE,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.REGENT },
        spawnWithItems = { ItemType.VOID_AXE },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 2,
        lockAfterPurchase = true,
        itemType = ItemType.OIL_SPITTER,
        currency = ItemType.EMERALD,
        requiresKit = { BedwarsKit.OIL_MAN },
        spawnWithItems = { ItemType.OIL_SPITTER },
        category = BedwarsShopCategory.Combat
    },
    {
        customDisplayName = "Void Armor",
        amount = 1,
        price = 18,
        lockAfterPurchase = true,
        itemType = ItemType.VOID_CHESTPLATE,
        currency = ItemType.VOID_CRYSTAL,
        spawnWithItems = BedwarsArmorSet.VOID,
        category = BedwarsShopCategory.Void,
        nextTier = ItemType.EMERALD_CHESTPLATE,
        ignoredByKit = t3
    },
    {
        customDisplayName = "Void Turret",
        amount = 1,
        price = 3,
        itemType = ItemType.VOID_TURRET,
        currency = ItemType.VOID_CRYSTAL,
        category = BedwarsShopCategory.Void,
        spawnWithItems = { ItemType.VOID_TURRET_TABLET }
    },
    {
        amount = 1,
        price = 24,
        lockAfterPurchase = true,
        itemType = ItemType.WOOD_BOW,
        currency = ItemType.IRON,
        spawnWithItems = { ItemType.WOOD_BOW },
        category = BedwarsShopCategory.Combat,
        superiorItems = {
            ItemType.WOOD_CROSSBOW,
            ItemType.TACTICAL_CROSSBOW
        },
        ignoredByKit = {
            BedwarsKit.LYLA,
            BedwarsKit.FALCONER,
            BedwarsKit.NAZAR
        }
    },
    {
        amount = 1,
        price = 7,
        lockAfterPurchase = true,
        itemType = ItemType.WOOD_CROSSBOW,
        currency = ItemType.EMERALD,
        spawnWithItems = { ItemType.WOOD_CROSSBOW },
        category = BedwarsShopCategory.Combat,
        ignoredByKit = {
            BedwarsKit.ARCHER,
            BedwarsKit.LYLA,
            BedwarsKit.FALCONER,
            BedwarsKit.NAZAR
        },
        disabledInQueue = {
            QueueType.TNT_WARS,
            QueueType.BEDWARS_OG_TO4
        },
        superiorItems = { ItemType.HEADHUNTER }
    },
    {
        amount = 1,
        price = 24,
        lockAfterPurchase = true,
        itemType = ItemType.HEADHUNTER,
        currency = ItemType.EMERALD,
        spawnWithItems = { ItemType.HEADHUNTER },
        category = BedwarsShopCategory.Combat,
        disabledInQueue = {
            QueueType.TNT_WARS,
            QueueType.BEDWARS_OG_TO4
        },
        ignoredByKit = {
            BedwarsKit.ARCHER,
            BedwarsKit.LYLA,
            BedwarsKit.FALCONER,
            BedwarsKit.NAZAR
        }
    },
    {
        amount = 1,
        price = 6,
        lockAfterPurchase = true,
        itemType = ItemType.TACTICAL_CROSSBOW,
        currency = ItemType.EMERALD,
        spawnWithItems = { ItemType.TACTICAL_CROSSBOW },
        requiresKit = { BedwarsKit.ARCHER },
        category = BedwarsShopCategory.Combat,
        disabledInQueue = { QueueType.TNT_WARS },
        superiorItems = { ItemType.TACTICAL_HEADHUNTER }
    },
    {
        amount = 1,
        price = 21,
        lockAfterPurchase = true,
        itemType = ItemType.TACTICAL_HEADHUNTER,
        currency = ItemType.EMERALD,
        spawnWithItems = { ItemType.TACTICAL_HEADHUNTER },
        category = BedwarsShopCategory.Combat,
        disabledInQueue = { QueueType.TNT_WARS },
        requiresKit = { BedwarsKit.ARCHER }
    },
    {
        amount = 1,
        price = 24,
        lockAfterPurchase = true,
        itemType = ItemType.FLOWER_BOW,
        currency = ItemType.IRON,
        spawnWithItems = { ItemType.FLOWER_BOW },
        category = BedwarsShopCategory.Combat,
        requiresKit = { BedwarsKit.LYLA },
        superiorItems = { ItemType.FLOWER_CROSSBOW }
    },
    {
        amount = 1,
        price = 7,
        lockAfterPurchase = true,
        itemType = ItemType.FLOWER_CROSSBOW,
        currency = ItemType.EMERALD,
        spawnWithItems = { ItemType.FLOWER_CROSSBOW },
        requiresKit = { BedwarsKit.LYLA },
        category = BedwarsShopCategory.Combat,
        disabledInQueue = { QueueType.TNT_WARS },
        superiorItems = { ItemType.FLOWER_HEADHUNTER }
    },
    {
        amount = 1,
        price = 24,
        lockAfterPurchase = true,
        itemType = ItemType.FLOWER_HEADHUNTER,
        currency = ItemType.EMERALD,
        spawnWithItems = { ItemType.FLOWER_HEADHUNTER },
        category = BedwarsShopCategory.Combat,
        disabledInQueue = { QueueType.TNT_WARS },
        requiresKit = { BedwarsKit.LYLA }
    },
    {
        amount = 1,
        price = 32,
        lockAfterPurchase = true,
        itemType = ItemType.FALCONER_BOW,
        currency = ItemType.IRON,
        spawnWithItems = { ItemType.FALCONER_BOW },
        category = BedwarsShopCategory.Combat,
        requiresKit = { BedwarsKit.FALCONER },
        superiorItems = { ItemType.FALCONER_CROSSBOW }
    },
    {
        amount = 1,
        price = 8,
        lockAfterPurchase = true,
        itemType = ItemType.FALCONER_CROSSBOW,
        currency = ItemType.EMERALD,
        spawnWithItems = { ItemType.FALCONER_CROSSBOW },
        requiresKit = { BedwarsKit.FALCONER },
        category = BedwarsShopCategory.Combat,
        disabledInQueue = { QueueType.TNT_WARS },
        superiorItems = { ItemType.FALCONER_HEADHUNTER }
    },
    {
        amount = 1,
        price = 25,
        lockAfterPurchase = true,
        itemType = ItemType.FALCONER_HEADHUNTER,
        currency = ItemType.EMERALD,
        spawnWithItems = { ItemType.FALCONER_HEADHUNTER },
        category = BedwarsShopCategory.Combat,
        disabledInQueue = { QueueType.TNT_WARS },
        requiresKit = { BedwarsKit.FALCONER }
    },
    {
        amount = 1,
        lockAfterPurchase = true,
        price = 24,
        itemType = ItemType.LIFE_BOW,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.NAZAR },
        superiorItems = { ItemType.LIFE_CROSSBOW },
        category = BedwarsShopCategory.Combat,
        spawnWithItems = { ItemType.LIFE_BOW }
    },
    {
        amount = 1,
        lockAfterPurchase = true,
        price = 7,
        itemType = ItemType.LIFE_CROSSBOW,
        currency = ItemType.EMERALD,
        requiresKit = { BedwarsKit.NAZAR },
        superiorItems = { ItemType.LIFE_HEADHUNTER },
        category = BedwarsShopCategory.Combat,
        spawnWithItems = { ItemType.LIFE_CROSSBOW }
    },
    {
        amount = 1,
        lockAfterPurchase = true,
        price = 24,
        itemType = ItemType.LIFE_HEADHUNTER,
        currency = ItemType.EMERALD,
        requiresKit = { BedwarsKit.NAZAR },
        category = BedwarsShopCategory.Combat,
        spawnWithItems = { ItemType.LIFE_HEADHUNTER }
    },
    {
        amount = 8,
        price = 16,
        itemType = ItemType.ARROW,
        currency = ItemType.IRON,
        category = BedwarsShopCategory.Combat,
        ignoredByKit = { BedwarsKit.NAZAR }
    },
    {
        amount = 1,
        price = 75,
        itemType = ItemType.FIREBALL,
        currency = ItemType.IRON,
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 2,
        itemType = ItemType.TELEPEARL,
        currency = ItemType.EMERALD,
        category = BedwarsShopCategory.Combat,
        disabledInQueue = {
            QueueType.TNT_WARS,
            QueueType.INFECTED,
            QueueType.MINE_WARS
        }
    },
    {
        amount = 1,
        price = 35,
        itemType = ItemType.GLUE_PROJECTILE,
        currency = ItemType.IRON,
        category = BedwarsShopCategory.Combat,
        disabledInQueue = {
            QueueType.TNT_WARS,
            QueueType.BEDWARS_OG_TO4
        }
    },
    {
        amount = 1,
        price = 1,
        limitedTimeItem = true,
        disabled = true,
        itemType = ItemType.UNSTABLE_PORTAL,
        currency = ItemType.EMERALD,
        category = BedwarsShopCategory.Random,
        disabledInQueue = {
            QueueType.TNT_WARS,
            QueueType.INFECTED
        }
    },
    {
        amount = 1,
        price = 1,
        limitedTimeItem = true,
        disabled = true,
        itemType = ItemType.INVISIBLE_CLOAK,
        currency = ItemType.EMERALD,
        category = BedwarsShopCategory.Random,
        disabledInQueue = {
            QueueType.TNT_WARS,
            QueueType.INFECTED
        }
    },
    {
        amount = 1,
        price = 55,
        limitedTimeItem = true,
        disabled = true,
        itemType = ItemType.GUARDS_SPEAR,
        currency = ItemType.IRON,
        category = BedwarsShopCategory.Random,
        disabledInQueue = {
            QueueType.TNT_WARS,
            QueueType.INFECTED
        }
    },
    {
        amount = 4,
        price = 50,
        limitedTimeItem = true,
        disabled = true,
        itemType = ItemType.WATERMELON,
        currency = ItemType.IRON,
        category = BedwarsShopCategory.Random,
        disabledInQueue = {
            QueueType.TNT_WARS,
            QueueType.INFECTED
        }
    },
    {
        amount = 1,
        price = 2,
        limitedTimeItem = true,
        lockAfterPurchase = true,
        disabled = true,
        itemType = ItemType.WATER_GUN,
        currency = ItemType.EMERALD,
        category = BedwarsShopCategory.Random,
        disabledInQueue = {
            QueueType.TNT_WARS,
            QueueType.INFECTED
        },
        spawnWithItems = { ItemType.WATER_GUN }
    },
    {
        amount = 1,
        price = 20,
        lockAfterPurchase = true,
        itemType = ItemType.STONE_PICKAXE,
        currency = ItemType.IRON,
        prevTier = ItemType.WOOD_PICKAXE,
        nextTier = ItemType.IRON_PICKAXE,
        spawnWithItems = { ItemType.STONE_PICKAXE },
        category = BedwarsShopCategory.Tools,
        disabledInQueue = {
            QueueType.MINE_WARS,
            QueueType.FAST_CASUAL,
            QueueType.OVERPOWERED
        }
    },
    {
        amount = 1,
        price = 20,
        lockAfterPurchase = true,
        tiered = true,
        itemType = ItemType.IRON_PICKAXE,
        currency = ItemType.IRON,
        prevTier = ItemType.STONE_PICKAXE,
        nextTier = ItemType.DIAMOND_PICKAXE,
        spawnWithItems = { ItemType.IRON_PICKAXE },
        category = BedwarsShopCategory.Tools,
        disabledInQueue = {
            QueueType.FAST_CASUAL,
            QueueType.OVERPOWERED
        }
    },
    {
        amount = 1,
        price = 60,
        lockAfterPurchase = true,
        tiered = true,
        itemType = ItemType.DIAMOND_PICKAXE,
        currency = ItemType.IRON,
        prevTier = ItemType.IRON_PICKAXE,
        spawnWithItems = { ItemType.DIAMOND_PICKAXE },
        category = BedwarsShopCategory.Tools,
        disabledInQueue = {
            QueueType.FAST_CASUAL,
            QueueType.OVERPOWERED
        }
    },
    {
        amount = 1,
        price = 20,
        lockAfterPurchase = true,
        itemType = ItemType.WOOD_AXE,
        currency = ItemType.IRON,
        nextTier = ItemType.STONE_AXE,
        spawnWithItems = { ItemType.WOOD_AXE },
        category = BedwarsShopCategory.Tools,
        ignoredByKit = { BedwarsKit.MINER },
        disabledInQueue = {
            QueueType.TNT_WARS,
            QueueType.FAST_CASUAL,
            QueueType.MINE_WARS,
            QueueType.OVERPOWERED
        }
    },
    {
        amount = 1,
        price = 20,
        lockAfterPurchase = true,
        tiered = true,
        itemType = ItemType.STONE_AXE,
        currency = ItemType.IRON,
        prevTier = ItemType.WOOD_AXE,
        nextTier = ItemType.IRON_AXE,
        spawnWithItems = { ItemType.STONE_AXE },
        category = BedwarsShopCategory.Tools,
        ignoredByKit = { BedwarsKit.MINER },
        disabledInQueue = {
            QueueType.TNT_WARS,
            QueueType.FAST_CASUAL,
            QueueType.MINE_WARS,
            QueueType.OVERPOWERED
        }
    },
    {
        amount = 1,
        price = 30,
        lockAfterPurchase = true,
        tiered = true,
        itemType = ItemType.IRON_AXE,
        currency = ItemType.IRON,
        prevTier = ItemType.STONE_AXE,
        nextTier = ItemType.DIAMOND_AXE,
        spawnWithItems = { ItemType.IRON_AXE },
        category = BedwarsShopCategory.Tools,
        ignoredByKit = { BedwarsKit.MINER },
        disabledInQueue = {
            QueueType.TNT_WARS,
            QueueType.FAST_CASUAL,
            QueueType.MINE_WARS,
            QueueType.OVERPOWERED
        }
    },
    {
        amount = 1,
        price = 60,
        lockAfterPurchase = true,
        tiered = true,
        itemType = ItemType.DIAMOND_AXE,
        currency = ItemType.IRON,
        prevTier = ItemType.IRON_AXE,
        spawnWithItems = { ItemType.DIAMOND_AXE },
        category = BedwarsShopCategory.Tools,
        ignoredByKit = { BedwarsKit.MINER },
        disabledInQueue = {
            QueueType.TNT_WARS,
            QueueType.FAST_CASUAL,
            QueueType.MINE_WARS,
            QueueType.OVERPOWERED
        }
    },
    {
        amount = 1,
        price = 20,
        lockAfterPurchase = true,
        itemType = ItemType.SHEARS,
        currency = ItemType.IRON,
        spawnWithItems = { ItemType.SHEARS },
        category = BedwarsShopCategory.Tools,
        disabledInQueue = {
            QueueType.TNT_WARS,
            QueueType.FAST_CASUAL,
            QueueType.MINE_WARS,
            QueueType.OVERPOWERED
        }
    },
    {
        amount = 1,
        price = 20,
        lockAfterPurchase = true,
        disabled = true,
        itemType = ItemType.BLOCK_REPAIR_TOOL,
        currency = ItemType.IRON,
        spawnWithItems = { ItemType.BLOCK_REPAIR_TOOL },
        category = BedwarsShopCategory.Tools,
        disabledInQueue = { QueueType.TNT_WARS }
    },
    {
        amount = 1,
        price = 35,
        itemType = ItemType.TNT,
        currency = ItemType.IRON,
        category = BedwarsShopCategory.Blocks
    },
    {
        amount = 1,
        price = 350,
        itemType = ItemType.SIEGE_TNT,
        currency = ItemType.IRON,
        category = BedwarsShopCategory.Blocks,
        disabledInQueue = { QueueType.BEDWARS_OG_TO4 }
    },
    {
        amount = 16,
        price = 1,
        itemType = ItemType.VOID_BLOCK,
        currency = ItemType.VOID_CRYSTAL,
        category = BedwarsShopCategory.Void
    },
    {
        amount = 1,
        price = 65,
        itemType = ItemType.TESLA_TRAP,
        currency = ItemType.IRON,
        category = BedwarsShopCategory.Blocks,
        disabledInQueue = {
            QueueType.SURVIVAL,
            QueueType.TNT_WARS,
            QueueType.BEDWARS_OG_TO4
        }
    },
    {
        amount = 1,
        price = 4,
        lockAfterPurchase = true,
        itemType = ItemType.MENDING_CANOPY_STAFF_TIER_2,
        currency = ItemType.EMERALD,
        nextTier = ItemType.MENDING_CANOPY_STAFF_TIER_3,
        requiresKit = { BedwarsKit.NYOKA },
        spawnWithItems = { ItemType.MENDING_CANOPY_STAFF_TIER_2 },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 8,
        lockAfterPurchase = true,
        tiered = true,
        itemType = ItemType.MENDING_CANOPY_STAFF_TIER_3,
        currency = ItemType.EMERALD,
        prevTier = ItemType.MENDING_CANOPY_STAFF_TIER_2,
        requiresKit = { BedwarsKit.NYOKA },
        spawnWithItems = { ItemType.MENDING_CANOPY_STAFF_TIER_3 },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 10,
        itemType = ItemType.ALCHEMIST_FLASK,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.ALCHEMIST },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 40,
        itemType = ItemType.SPEAR,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.SPEARMAN },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 40,
        lockAfterPurchase = true,
        dontGiveItem = true,
        itemType = ItemType.SHIELD_AXOLOTL,
        currency = ItemType.IRON,
        nextTier = ItemType.DAMAGE_AXOLOTL,
        requiresKit = { BedwarsKit.AXOLOTL },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 90,
        lockAfterPurchase = true,
        tiered = true,
        skipRequireInInventoryToTierUp = true,
        dontGiveItem = true,
        itemType = ItemType.DAMAGE_AXOLOTL,
        currency = ItemType.IRON,
        prevTier = ItemType.SHIELD_AXOLOTL,
        nextTier = ItemType.BREAK_SPEED_AXOLOTL,
        requiresKit = { BedwarsKit.AXOLOTL },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 2,
        lockAfterPurchase = true,
        tiered = true,
        skipRequireInInventoryToTierUp = true,
        dontGiveItem = true,
        itemType = ItemType.BREAK_SPEED_AXOLOTL,
        currency = ItemType.EMERALD,
        prevTier = ItemType.DAMAGE_AXOLOTL,
        nextTier = ItemType.HEALTH_REGEN_AXOLOTL,
        requiresKit = { BedwarsKit.AXOLOTL },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 5,
        lockAfterPurchase = true,
        tiered = true,
        skipRequireInInventoryToTierUp = true,
        dontGiveItem = true,
        itemType = ItemType.HEALTH_REGEN_AXOLOTL,
        currency = ItemType.EMERALD,
        prevTier = ItemType.BREAK_SPEED_AXOLOTL,
        requiresKit = { BedwarsKit.AXOLOTL },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 40,
        itemType = ItemType.APPLE,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.BAKER },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 3,
        itemType = ItemType.GOLDEN_APPLE,
        currency = ItemType.EMERALD,
        requiresKit = { BedwarsKit.BAKER },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 2,
        itemType = ItemType.PIE,
        currency = ItemType.EMERALD,
        requiresKit = { BedwarsKit.BAKER },
        disabledInQueue = { QueueType.SURVIVAL },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 60,
        itemType = ItemType.BEEHIVE,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.BEEKEEPER },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 1,
        itemType = ItemType.GARGOYLE_STATUE_FIGHTER,
        currency = ItemType.EMERALD,
        requiresKit = { BedwarsKit.GARGOYLE },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 50,
        itemType = ItemType.GARGOYLE_STATUE_SWIFT,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.GARGOYLE },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 2,
        itemType = ItemType.GARGOYLE_STATUE_BREAKER,
        currency = ItemType.EMERALD,
        requiresKit = { BedwarsKit.GARGOYLE },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 4,
        lockAfterPurchase = true,
        itemType = ItemType.OASIS_VESSEL_2,
        currency = ItemType.EMERALD,
        nextTier = ItemType.OASIS_VESSEL_3,
        requiresKit = { BedwarsKit.OASIS },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 8,
        lockAfterPurchase = true,
        tiered = true,
        itemType = ItemType.OASIS_VESSEL_3,
        currency = ItemType.EMERALD,
        prevTier = ItemType.OASIS_VESSEL_2,
        requiresKit = { BedwarsKit.OASIS },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 18,
        itemType = ItemType.DRAWBRIDGE,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.BUILDER },
        category = BedwarsShopCategory.Blocks
    },
    {
        amount = 1,
        price = 60,
        itemType = ItemType.DAMAGE_BANNER,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.CONQUEROR },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 60,
        itemType = ItemType.DEFENSE_BANNER,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.CONQUEROR },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 60,
        itemType = ItemType.HEAL_BANNER,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.CONQUEROR },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 30,
        lockAfterPurchase = true,
        itemType = ItemType.LASSO,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.COWGIRL },
        spawnWithItems = { ItemType.LASSO },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 40,
        itemType = ItemType.DRONE,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.CYBER },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 35,
        lockAfterPurchase = true,
        itemType = ItemType.TELEPORT_HAT,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.HATTER },
        category = BedwarsShopCategory.Combat,
        spawnWithItems = { ItemType.TELEPORT_HAT }
    },
    {
        amount = 0,
        price = 0,
        lockAfterPurchase = true,
        disabled = true,
        itemType = ItemType.SUMMONER_CLAW_1,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.SUMMONER },
        category = BedwarsShopCategory.Combat,
        spawnWithItems = { ItemType.SUMMONER_CLAW_1 },
        superiorItems = { ItemType.SUMMONER_CLAW_2 }
    },
    {
        amount = 1,
        price = 60,
        itemType = ItemType.DINO_DEPLOY,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.DINO_TAMER },
        disabledInQueue = { QueueType.SURVIVAL },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 2,
        lockIfAttribute = "SatelliteDishPurchased",
        itemType = ItemType.SATELLITE_DISH,
        currency = ItemType.EMERALD,
        requiresKit = { BedwarsKit.DISRUPTOR },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 4,
        lockAfterPurchase = true,
        dontGiveItem = true,
        itemType = ItemType.ZENITH_SATELLITE_UPGRADE_2,
        currency = ItemType.EMERALD,
        requiresKit = { BedwarsKit.DISRUPTOR },
        category = BedwarsShopCategory.Combat,
        nextTier = ItemType.ZENITH_SATELLITE_UPGRADE_3
    },
    {
        amount = 1,
        price = 8,
        lockAfterPurchase = true,
        dontGiveItem = true,
        skipRequireInInventoryToTierUp = true,
        tiered = true,
        itemType = ItemType.ZENITH_SATELLITE_UPGRADE_3,
        currency = ItemType.EMERALD,
        requiresKit = { BedwarsKit.DISRUPTOR },
        category = BedwarsShopCategory.Combat,
        prevTier = ItemType.ZENITH_SATELLITE_UPGRADE_2
    },
    {
        amount = 1,
        price = 3,
        itemType = ItemType.DRILL,
        currency = ItemType.EMERALD,
        requiresKit = { BedwarsKit.DRILL },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 3,
        lockAfterPurchase = true,
        itemType = ItemType.INFERNAL_SABER,
        currency = ItemType.EMERALD,
        requiresKit = { BedwarsKit.EMBER },
        category = BedwarsShopCategory.Combat,
        spawnWithItems = { ItemType.IRON_SWORD }
    },
    {
        amount = 1,
        price = 15,
        lockAfterPurchase = true,
        itemType = ItemType.FISHING_ROD_2,
        currency = ItemType.FISH_COIN,
        nextTier = ItemType.FISHING_ROD_3,
        requiresKit = { BedwarsKit.FISHERMAN },
        spawnWithItems = { ItemType.FISHING_ROD_2 },
        replaceItem = ItemType.FISHING_ROD_1,
        category = BedwarsShopCategory.Tools
    },
    {
        amount = 1,
        price = 35,
        lockAfterPurchase = true,
        tiered = true,
        itemType = ItemType.FISHING_ROD_3,
        currency = ItemType.FISH_COIN,
        prevTier = ItemType.FISHING_ROD_2,
        requiresKit = { BedwarsKit.FISHERMAN },
        spawnWithItems = { ItemType.FISHING_ROD_3 },
        replaceItem = ItemType.FISHING_ROD_2,
        category = BedwarsShopCategory.Tools
    },
    {
        amount = 1,
        price = 5,
        lockAfterPurchase = true,
        itemType = ItemType.ICE_SWORD,
        currency = ItemType.EMERALD,
        requiresKit = { BedwarsKit.ICE_QUEEN },
        category = BedwarsShopCategory.Combat,
        spawnWithItems = { ItemType.IRON_SWORD }
    },
    {
        amount = 1,
        price = 50,
        lockAfterPurchase = true,
        itemType = ItemType.VACUUM,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.GHOST_CATCHER },
        spawnWithItems = { ItemType.VACUUM },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 40,
        itemType = ItemType.GUMDROP_BOUNCE_PAD,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.GINGERBREAD_MAN },
        category = BedwarsShopCategory.Blocks
    },
    {
        amount = 1,
        price = 35,
        itemType = ItemType.SPIRIT_BRIDGE,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.IGNIS },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        disabled = true,
        price = 40,
        lockAfterPurchase = true,
        itemType = ItemType.JADE_HAMMER,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.JADE },
        spawnWithItems = { ItemType.JADE_HAMMER },
        category = BedwarsShopCategory.Combat,
        nextTier = ItemType.JADE_HAMMER_2,
        superiorItems = {
            ItemType.JADE_HAMMER_2,
            ItemType.JADE_HAMMER_3
        }
    },
    {
        amount = 1,
        price = 80,
        lockAfterPurchase = true,
        itemType = ItemType.JADE_HAMMER_2,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.JADE },
        spawnWithItems = { ItemType.JADE_HAMMER_2 },
        category = BedwarsShopCategory.Combat,
        prevTier = ItemType.JADE_HAMMER,
        nextTier = ItemType.JADE_HAMMER_3,
        superiorItems = { ItemType.JADE_HAMMER_3 }
    },
    {
        amount = 1,
        price = 4,
        lockAfterPurchase = true,
        tiered = true,
        itemType = ItemType.JADE_HAMMER_3,
        currency = ItemType.EMERALD,
        requiresKit = { BedwarsKit.JADE },
        spawnWithItems = { ItemType.JADE_HAMMER_3 },
        category = BedwarsShopCategory.Combat,
        prevTier = ItemType.JADE_HAMMER_2
    },
    {
        amount = 1,
        price = 3,
        lockAfterPurchase = true,
        itemType = ItemType.HEAVENLY_SWORD,
        currency = ItemType.EMERALD,
        requiresKit = { BedwarsKit.LUMEN },
        category = BedwarsShopCategory.Combat,
        spawnWithItems = { ItemType.IRON_SWORD }
    },
    {
        amount = 1,
        price = 40,
        lockAfterPurchase = true,
        itemType = ItemType.HARPOON,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.HARPOON },
        spawnWithItems = { ItemType.HARPOON },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 16,
        lockAfterPurchase = true,
        itemType = ItemType.GUITAR,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.MELODY },
        spawnWithItems = { ItemType.GUITAR },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 20,
        lockAfterPurchase = true,
        itemType = ItemType.NINJA_CHAKRAM_1,
        currency = ItemType.IRON,
        spawnWithItems = { ItemType.NINJA_CHAKRAM_1 },
        requiresKit = { BedwarsKit.NINJA },
        category = BedwarsShopCategory.Combat,
        nextTier = ItemType.NINJA_CHAKRAM_2,
        superiorItems = {
            ItemType.NINJA_CHAKRAM_2,
            ItemType.NINJA_CHAKRAM_3,
            ItemType.NINJA_CHAKRAM_4
        }
    },
    {
        amount = 1,
        price = 70,
        lockAfterPurchase = true,
        tiered = true,
        itemType = ItemType.NINJA_CHAKRAM_2,
        currency = ItemType.IRON,
        spawnWithItems = { ItemType.NINJA_CHAKRAM_2 },
        requiresKit = { BedwarsKit.NINJA },
        category = BedwarsShopCategory.Combat,
        prevTier = ItemType.NINJA_CHAKRAM_1,
        nextTier = ItemType.NINJA_CHAKRAM_3,
        superiorItems = {
            ItemType.NINJA_CHAKRAM_3,
            ItemType.NINJA_CHAKRAM_4
        }
    },
    {
        amount = 1,
        price = 4,
        lockAfterPurchase = true,
        tiered = true,
        itemType = ItemType.NINJA_CHAKRAM_3,
        currency = ItemType.EMERALD,
        spawnWithItems = { ItemType.NINJA_CHAKRAM_3 },
        requiresKit = { BedwarsKit.NINJA },
        category = BedwarsShopCategory.Combat,
        prevTier = ItemType.NINJA_CHAKRAM_2,
        nextTier = ItemType.NINJA_CHAKRAM_4,
        superiorItems = { ItemType.NINJA_CHAKRAM_4 }
    },
    {
        amount = 1,
        price = 20,
        lockAfterPurchase = true,
        tiered = true,
        itemType = ItemType.NINJA_CHAKRAM_4,
        currency = ItemType.EMERALD,
        spawnWithItems = { ItemType.NINJA_CHAKRAM_4 },
        requiresKit = { BedwarsKit.NINJA },
        category = BedwarsShopCategory.Combat,
        prevTier = ItemType.NINJA_CHAKRAM_3
    },
    {
        amount = 1,
        price = 8,
        itemType = ItemType.FIRE_MATCH,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.OIL_MAN },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 55,
        lockAfterPurchase = true,
        itemType = ItemType.SCEPTER,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.PALADIN },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 35,
        lockAfterPurchase = true,
        itemType = ItemType.PINATA,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.PINATA },
        category = BedwarsShopCategory.Blocks
    },
    {
        amount = 1,
        price = 3,
        lockAfterPurchase = true,
        itemType = ItemType.FLAMETHROWER,
        currency = ItemType.EMERALD,
        requiresKit = { BedwarsKit.PYRO },
        spawnWithItems = { ItemType.FLAMETHROWER },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 40,
        itemType = ItemType.BEEHIVE_GRENADE,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.QUEEN_BEE },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 50,
        itemType = ItemType.RAVEN,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.RAVEN },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 20,
        itemType = ItemType.RED_PRESENT,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.SANTA },
        category = BedwarsShopCategory.Resources
    },
    {
        amount = 1,
        price = 20,
        itemType = ItemType.SILVER_PRESENT,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.SANTA },
        category = BedwarsShopCategory.Resources
    },
    {
        amount = 1,
        price = 20,
        itemType = ItemType.GREEN_PRESENT,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.SANTA },
        category = BedwarsShopCategory.Resources
    },
    {
        amount = 1,
        price = 3,
        lockIfAttribute = "purchased_healing_slime",
        dontGiveItem = true,
        itemType = ItemType.HEALING_SLIME,
        currency = ItemType.EMERALD,
        requiresKit = { BedwarsKit.SLIME_TAMER },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 3,
        lockIfAttribute = "purchased_void_slime",
        dontGiveItem = true,
        itemType = ItemType.VOID_SLIME,
        currency = ItemType.EMERALD,
        requiresKit = { BedwarsKit.SLIME_TAMER },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 2,
        lockIfAttribute = "purchased_sticky_slime",
        dontGiveItem = true,
        itemType = ItemType.STICKY_SLIME,
        currency = ItemType.EMERALD,
        requiresKit = { BedwarsKit.SLIME_TAMER },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 2,
        lockIfAttribute = "purchased_frosty_slime",
        dontGiveItem = true,
        itemType = ItemType.FROSTY_SLIME,
        currency = ItemType.EMERALD,
        requiresKit = { BedwarsKit.SLIME_TAMER },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 25,
        itemType = ItemType.SMOKE_BOMB,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.SMOKE },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 8,
        price = 15,
        itemType = ItemType.SMOKE_BLOCK,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.SMOKE },
        category = BedwarsShopCategory.Blocks
    },
    {
        amount = 1,
        price = 50,
        itemType = ItemType.GATHER_BOT_BASIC,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.STEAM_ENGINEER },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 1,
        itemType = ItemType.GATHER_BOT_PRO,
        currency = ItemType.EMERALD,
        requiresKit = { BedwarsKit.STEAM_ENGINEER },
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 40,
        lockAfterPurchase = true,
        dontGiveItem = true,
        itemType = ItemType.SCARAB_UPGRADE_1,
        currency = ItemType.IRON,
        nextTier = ItemType.SCARAB_UPGRADE_2,
        category = BedwarsShopCategory.Combat,
        requiresKit = { BedwarsKit.SCARAB }
    },
    {
        amount = 1,
        price = 2,
        lockAfterPurchase = true,
        skipRequireInInventoryToTierUp = true,
        dontGiveItem = true,
        tiered = true,
        itemType = ItemType.SCARAB_UPGRADE_2,
        currency = ItemType.EMERALD,
        prevTier = ItemType.SCARAB_UPGRADE_1,
        nextTier = ItemType.SCARAB_UPGRADE_3,
        category = BedwarsShopCategory.Combat,
        requiresKit = { BedwarsKit.SCARAB }
    },
    {
        amount = 1,
        price = 4,
        lockAfterPurchase = true,
        skipRequireInInventoryToTierUp = true,
        dontGiveItem = true,
        tiered = true,
        itemType = ItemType.SCARAB_UPGRADE_3,
        currency = ItemType.EMERALD,
        category = BedwarsShopCategory.Combat,
        prevTier = ItemType.SCARAB_UPGRADE_2,
        requiresKit = { BedwarsKit.SCARAB }
    },
    {
        amount = 1,
        price = 40,
        lockAfterPurchase = true,
        dontGiveItem = true,
        itemType = ItemType.HIVE_UPGRADE_1,
        currency = ItemType.IRON,
        nextTier = ItemType.HIVE_UPGRADE_2,
        category = BedwarsShopCategory.Combat,
        requiresKit = { BedwarsKit.SCARAB }
    },
    {
        amount = 1,
        price = 2,
        lockAfterPurchase = true,
        skipRequireInInventoryToTierUp = true,
        dontGiveItem = true,
        tiered = true,
        itemType = ItemType.HIVE_UPGRADE_2,
        currency = ItemType.EMERALD,
        prevTier = ItemType.HIVE_UPGRADE_1,
        nextTier = ItemType.HIVE_UPGRADE_3,
        category = BedwarsShopCategory.Combat,
        requiresKit = { BedwarsKit.SCARAB }
    },
    {
        amount = 1,
        price = 4,
        lockAfterPurchase = true,
        skipRequireInInventoryToTierUp = true,
        dontGiveItem = true,
        tiered = true,
        itemType = ItemType.HIVE_UPGRADE_3,
        currency = ItemType.EMERALD,
        category = BedwarsShopCategory.Combat,
        prevTier = ItemType.HIVE_UPGRADE_2,
        requiresKit = { BedwarsKit.SCARAB }
    },
    {
        amount = 1,
        price = 120,
        lockAfterPurchase = true,
        dontGiveItem = true,
        itemType = ItemType.TINKER_IRON_MECH_UPGRADE,
        currency = ItemType.IRON,
        nextTier = ItemType.TINKER_DIAMOND_MECH_UPGRADE,
        category = BedwarsShopCategory.Combat,
        requiresKit = { BedwarsKit.TINKER }
    },
    {
        amount = 1,
        price = 7,
        lockAfterPurchase = true,
        dontGiveItem = true,
        tiered = true,
        skipRequireInInventoryToTierUp = true,
        itemType = ItemType.TINKER_DIAMOND_MECH_UPGRADE,
        currency = ItemType.EMERALD,
        prevTier = ItemType.TINKER_IRON_MECH_UPGRADE,
        nextTier = ItemType.TINKER_EMERALD_MECH_UPGRADE,
        category = BedwarsShopCategory.Combat,
        requiresKit = { BedwarsKit.TINKER }
    },
    {
        amount = 1,
        price = 18,
        lockAfterPurchase = true,
        dontGiveItem = true,
        tiered = true,
        skipRequireInInventoryToTierUp = true,
        itemType = ItemType.TINKER_EMERALD_MECH_UPGRADE,
        currency = ItemType.EMERALD,
        prevTier = ItemType.TINKER_DIAMOND_MECH_UPGRADE,
        nextTier = ItemType.TINKER_VOID_MECH_UPGRADE,
        category = BedwarsShopCategory.Combat,
        requiresKit = { BedwarsKit.TINKER }
    },
    {
        amount = 1,
        price = 40,
        lockAfterPurchase = true,
        dontGiveItem = true,
        tiered = true,
        skipRequireInInventoryToTierUp = true,
        itemType = ItemType.TINKER_VOID_MECH_UPGRADE,
        currency = ItemType.EMERALD,
        prevTier = ItemType.TINKER_EMERALD_MECH_UPGRADE,
        category = BedwarsShopCategory.Combat,
        requiresKit = { BedwarsKit.TINKER }
    }
}
local v73 = #t15

local function v74(p17) -- line: 2115
    -- upvalues: ItemType (copy), BedwarsKit (copy), TrapperTrapMeta (copy), BedwarsShopCategory (copy)
    return {
        amount = 1,
        itemType = p17,
        price = TrapperTrapMeta[p17].price,
        currency = ItemType.IRON,
        requiresKit = { BedwarsKit.TRAPPER },
        category = BedwarsShopCategory.Combat
    }
end

local v76 = table.create(#TrapperTraps)

for v77, v78 in TrapperTraps do
    v76[v77] = v74(v78, v77 - 1, TrapperTraps)
end

local v79 = #v76

table.move(v76, 1, v79, v73 + 1, t15)

local v80 = v73 + v79

t15[v80 + 1] = {
    amount = 1,
    price = 1,
    itemType = ItemType.CAMERA_TURRET,
    currency = ItemType.EMERALD,
    requiresKit = { BedwarsKit.VULCAN },
    category = BedwarsShopCategory.Combat
}
t15[v80 + 2] = {
    amount = 1,
    price = 45,
    itemType = ItemType.CLUSTER_BOMB,
    currency = ItemType.IRON,
    requiresKit = { BedwarsKit.AGNI },
    category = BedwarsShopCategory.Combat
}
t15[v80 + 3] = {
    amount = 1,
    price = 4,
    lockAfterPurchase = true,
    itemType = ItemType.WIZARD_STAFF_2,
    currency = ItemType.EMERALD,
    requiresKit = { BedwarsKit.WIZARD },
    spawnWithItems = { ItemType.WIZARD_STAFF_2 },
    category = BedwarsShopCategory.Combat,
    nextTier = ItemType.WIZARD_STAFF_3
}
t15[v80 + 4] = {
    amount = 1,
    price = 6,
    lockAfterPurchase = true,
    tiered = true,
    itemType = ItemType.WIZARD_STAFF_3,
    currency = ItemType.EMERALD,
    requiresKit = { BedwarsKit.WIZARD },
    spawnWithItems = { ItemType.WIZARD_STAFF_3 },
    category = BedwarsShopCategory.Combat,
    prevTier = ItemType.WIZARD_STAFF_2
}
t15[v80 + 5] = {
    amount = 1,
    price = 4,
    lockAfterPurchase = true,
    itemType = ItemType.FROST_STAFF_2,
    currency = ItemType.EMERALD,
    requiresKit = { BedwarsKit.ICE_MAGE },
    spawnWithItems = { ItemType.FROST_STAFF_2 },
    category = BedwarsShopCategory.Combat,
    nextTier = ItemType.FROST_STAFF_3,
    prevTier = ItemType.FROST_STAFF_1
}
t15[v80 + 6] = {
    amount = 1,
    price = 8,
    lockAfterPurchase = true,
    tiered = true,
    itemType = ItemType.FROST_STAFF_3,
    currency = ItemType.EMERALD,
    requiresKit = { BedwarsKit.ICE_MAGE },
    spawnWithItems = { ItemType.FROST_STAFF_3 },
    category = BedwarsShopCategory.Combat,
    prevTier = ItemType.FROST_STAFF_2
}
t15[v80 + 7] = {
    amount = 1,
    price = 70,
    limitedTimeItem = true,
    disabled = true,
    itemType = ItemType.KNIGHT_SHIELD,
    currency = ItemType.IRON,
    category = BedwarsShopCategory.Random,
    disabledInQueue = {
        QueueType.TNT_WARS,
        QueueType.INFECTED
    }
}
t15[v80 + 8] = {
    amount = 3,
    price = 2,
    limitedTimeItem = true,
    disabled = true,
    itemType = ItemType.ANNIVERSARY_BALLOON,
    currency = ItemType.EMERALD,
    category = BedwarsShopCategory.Combat,
    disabledInQueue = {
        QueueType.TNT_WARS,
        QueueType.INFECTED
    }
}
t15[v80 + 9] = {
    amount = 2,
    price = 16,
    limitedTimeItem = true,
    disabled = true,
    itemType = ItemType.SLIME_BLOCK,
    currency = ItemType.IRON,
    category = BedwarsShopCategory.Random,
    disabledInQueue = {
        QueueType.TNT_WARS,
        QueueType.INFECTED
    }
}
t15[v80 + 10] = {
    amount = 8,
    price = 8,
    limitedTimeItem = true,
    disabled = true,
    itemType = ItemType.SNOWBALL,
    currency = ItemType.IRON,
    category = BedwarsShopCategory.Combat,
    disabledInQueue = {
        QueueType.TNT_WARS,
        QueueType.INFECTED
    }
}
t15[v80 + 11] = {
    amount = 1,
    price = 2,
    limitedTimeItem = true,
    disabled = true,
    itemType = ItemType.DUCK_SPAWN_EGG,
    currency = ItemType.EMERALD,
    category = BedwarsShopCategory.Random,
    disabledInQueue = {
        QueueType.TNT_WARS,
        QueueType.INFECTED
    }
}
t15[v80 + 12] = {
    amount = 1,
    price = 60,
    limitedTimeItem = true,
    disabled = true,
    lockAfterPurchase = true,
    itemType = ItemType.SUMMER_2025_TREASURE_MAP,
    currency = ItemType.IRON,
    category = BedwarsShopCategory.Tools,
    disabledInQueue = {
        QueueType.TNT_WARS,
        QueueType.INFECTED
    },
    lockIfAttribute = Summer2025Constants.disableBuyingTreasureMapAttribute
}
t15[v80 + 13] = {
    amount = 1,
    price = 4,
    limitedTimeItem = true,
    disabled = true,
    itemType = ItemType.FIREWORK_BACKPACK,
    currency = ItemType.EMERALD,
    category = BedwarsShopCategory.Combat,
    disabledInQueue = {
        QueueType.TNT_WARS,
        QueueType.INFECTED
    }
}
t15[v80 + 14] = {
    amount = 4,
    price = 48,
    limitedTimeItem = true,
    disabled = true,
    itemType = ItemType.FIREWORK_ARROW,
    currency = ItemType.IRON,
    category = BedwarsShopCategory.Combat,
    disabledInQueue = {
        QueueType.TNT_WARS,
        QueueType.INFECTED
    }
}
t15[v80 + 15] = {
    amount = 1,
    price = 35,
    limitedTimeItem = true,
    disabled = true,
    itemType = ItemType.EXPLODING_TANK_BLOCK,
    currency = ItemType.IRON,
    category = BedwarsShopCategory.Random
}
t15[v80 + 16] = {
    amount = 1,
    price = 1,
    limitedTimeItem = true,
    disabled = true,
    itemType = ItemType.STOPWATCH,
    currency = ItemType.EMERALD,
    category = BedwarsShopCategory.Combat,
    disabledInQueue = {
        QueueType.TNT_WARS,
        QueueType.INFECTED
    }
}
t15[v80 + 17] = {
    amount = 1,
    price = 7,
    limitedTimeItem = true,
    disabled = true,
    itemType = ItemType.GRAPPLING_HOOK,
    currency = ItemType.EMERALD,
    category = BedwarsShopCategory.Combat,
    disabledInQueue = {
        QueueType.TNT_WARS,
        QueueType.INFECTED
    }
}
t15[v80 + 18] = {
    amount = 1,
    lockIfAttribute = "DisableSummonStonePurchase",
    itemType = ItemType.SUMMON_STONE,
    price = SpiritSummonerBalance.SUMMON_STONE_COST,
    currency = SpiritSummonerBalance.SUMMON_STONE_CURRENCY,
    requiresKit = { BedwarsKit.SPIRIT_SUMMONER },
    category = BedwarsShopCategory.Combat
}
t15[v80 + 19] = {
    amount = 1,
    lockAfterPurchase = true,
    dontGiveItem = true,
    itemType = ItemType.SPIRIT_TIER_2,
    price = SpiritSummonerBalance.SUMMON_TIER_2_COST,
    currency = SpiritSummonerBalance.SUMMON_TIER_CURRENCY,
    nextTier = ItemType.SPIRIT_TIER_3,
    requiresKit = { BedwarsKit.SPIRIT_SUMMONER },
    category = BedwarsShopCategory.Combat
}
t15[v80 + 20] = {
    amount = 1,
    lockAfterPurchase = true,
    tiered = true,
    skipRequireInInventoryToTierUp = true,
    dontGiveItem = true,
    itemType = ItemType.SPIRIT_TIER_3,
    price = SpiritSummonerBalance.SUMMON_TIER_3_COST,
    currency = SpiritSummonerBalance.SUMMON_TIER_CURRENCY,
    prevTier = ItemType.SPIRIT_TIER_2,
    requiresKit = { BedwarsKit.SPIRIT_SUMMONER },
    category = BedwarsShopCategory.Combat
}
t15[v80 + 21] = {
    amount = 1,
    price = 1,
    itemType = ItemType.CRYSTALHEART_SEED,
    currency = ItemType.EMERALD,
    requiresKit = { BedwarsKit.SPIRIT_GARDENER },
    category = BedwarsShopCategory.Combat
}
t15[v80 + 22] = {
    amount = 1,
    price = 50,
    itemType = ItemType.SOULVINE_SEED,
    currency = ItemType.IRON,
    requiresKit = { BedwarsKit.SPIRIT_GARDENER },
    category = BedwarsShopCategory.Combat
}
t15[v80 + 23] = {
    amount = 1,
    price = 50,
    itemType = ItemType.TEARBLOOM_SEED,
    currency = ItemType.IRON,
    requiresKit = { BedwarsKit.SPIRIT_GARDENER },
    category = BedwarsShopCategory.Combat
}
t15[v80 + 24] = {
    amount = 1,
    price = 30,
    lockAfterPurchase = true,
    itemType = ItemType.STYX_ENTRANCE_PORTAL,
    currency = ItemType.IRON,
    requiresKit = { BedwarsKit.STYX },
    category = BedwarsShopCategory.Combat
}
t15[v80 + 25] = {
    amount = 1,
    price = 75,
    limitedTimeItem = true,
    disabled = true,
    itemType = ItemType.DRAGON_MORTAR,
    currency = ItemType.IRON,
    category = BedwarsShopCategory.Combat
}
t15[v80 + 26] = {
    amount = 1,
    price = 1,
    limitedTimeItem = true,
    disabled = true,
    itemType = ItemType.FIRECRACKERS,
    currency = ItemType.EMERALD,
    category = BedwarsShopCategory.Combat
}
t6 = t15
t5.ShopItems = t6

function getAdjustedShopPrice(p18, p19) -- line: 2395
    -- upvalues: KnitClient (copy), KnitServer (copy), RunService (copy), Workspace (copy), getQueueMeta (copy), QueueType (copy), ItemType (copy), PlaceUtil (copy)
    if p18.disabled then
        return p18.price
    end

    local price = p18.price

    if p18.priceMultiplier ~= nil then
        price = math.clamp(math.round(p18.price * p18.priceMultiplier), 1, p18.price)
    end

    local _math = math
    local price2 = p18.price
    local DisruptionPriceIncrease = p19:GetAttribute("DisruptionPriceIncrease")

    if DisruptionPriceIncrease == nil then
        DisruptionPriceIncrease = 0
    end

    local v83 = price2 * DisruptionPriceIncrease
    local v84 = _math.ceil(v83)
    local QueueType2 = Workspace:GetAttribute("QueueType")
    local v85 = if QueueType2 == QueueType.BEDWARS_20v20_LB or QueueType2 == QueueType.BEDWARS_16v16 or QueueType2 == QueueType.BEDWARS_20v20 then 0 else v84
    local v86 = if p18.currency ~= ItemType.IRON or not PlaceUtil.isGameServer() then 0
        elseif RunService:IsServer() then KnitServer.Services.ShopTaxService:getAddedTax(p19, p18.itemType)
        elseif RunService:IsClient() then KnitClient.Controllers.ShopTaxController:getAddedTax(p18.itemType)
        else 0
    local v87 = price + v85 + v86
    local v88

    if QueueType2 ~= nil then
        local v89 = getQueueMeta(QueueType2)

        if v89 ~= nil then
            v89 = v89.shopPriceModifiers
        end

        if v89 ~= nil then
            local currency = p18.currency
            local v90 = if currency == ItemType.IRON then if v89.ironMultiplier == nil then v87 else v87 * v89.ironMultiplier
                elseif currency == ItemType.DIAMOND then if v89.diamondMultiplier == nil then v87 else v87 * v89.diamondMultiplier
                elseif currency ~= ItemType.EMERALD then v87
                elseif v89.emeraldMultiplier == nil then v87
                else v87 * v89.emeraldMultiplier
            local roundingMethod = v89.roundingMethod

            v88 = if roundingMethod == "up" then math.ceil(v90) elseif roundingMethod == "down" then math.floor(v90) else math.round(v90)

            if v89.canGoToZero then
                return (math.max(v88, 0))
            end

            if v88 < 1 then
                v88 = 1
            end
        else
            v88 = v87
        end
    else
        v88 = v87
    end

    return v88
end

t5.getAdjustedShopPrice = getAdjustedShopPrice

function t5.doesItemRequireKit(p20, p21) -- line: 2492
    -- upvalues: getShopItemBase (copy)
    local v91 = getShopItemBase(p20, nil)

    if v91 == nil or v91.requiresKit == nil then
        return false
    end

    local requiresKit = v91.requiresKit

    return table.find(requiresKit, p21) ~= nil
end

return {
    customMeleeKits = t1,
    customDiamondEmeraldMelee = t2,
    customArmorKits = t3,
    woodWeaponDisabled = t4,
    BedwarsShop = t5
}
