-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsShopCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "shop-category", "bedwars-shop-category-types").BedwarsShopCategory
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local PvPArenaAugmentType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "augments", "pvp-arena-augment-type").PvPArenaAugmentType
local t1 = {
    {
        amount = 16,
        price = 300,
        itemType = ItemType.WOOL_WHITE,
        currency = ItemType.GOLD,
        category = BedwarsShopCategory.Blocks
    },
    {
        amount = 1,
        price = 0,
        lockAfterPurchase = true,
        skipRequireInInventoryToTierUp = true,
        itemType = ItemType.WOOD_SWORD,
        currency = ItemType.GOLD,
        category = BedwarsShopCategory.Combat,
        nextTier = ItemType.STONE_SWORD,
        superiorItems = { ItemType.STONE_SWORD },
        ignoreByPlayerAugment = { PvPArenaAugmentType.BARBARIAN }
    },
    {
        amount = 1,
        price = 800,
        lockAfterPurchase = true,
        skipRequireInInventoryToTierUp = true,
        itemType = ItemType.STONE_SWORD,
        currency = ItemType.GOLD,
        prevTier = ItemType.WOOD_SWORD,
        nextTier = ItemType.IRON_SWORD,
        category = BedwarsShopCategory.Combat,
        superiorItems = { ItemType.STONE_SWORD },
        ignoreByPlayerAugment = { PvPArenaAugmentType.BARBARIAN }
    },
    {
        amount = 1,
        price = 2200,
        lockAfterPurchase = true,
        skipRequireInInventoryToTierUp = true,
        itemType = ItemType.IRON_SWORD,
        currency = ItemType.GOLD,
        prevTier = ItemType.STONE_SWORD,
        nextTier = ItemType.DIAMOND_SWORD,
        category = BedwarsShopCategory.Combat,
        superiorItems = { ItemType.DIAMOND_SWORD },
        ignoreByPlayerAugment = { PvPArenaAugmentType.BARBARIAN }
    },
    {
        amount = 1,
        price = 3000,
        lockAfterPurchase = true,
        skipRequireInInventoryToTierUp = true,
        itemType = ItemType.DIAMOND_SWORD,
        currency = ItemType.GOLD,
        prevTier = ItemType.IRON_SWORD,
        nextTier = ItemType.EMERALD_SWORD,
        category = BedwarsShopCategory.Combat,
        superiorItems = { ItemType.EMERALD_SWORD },
        ignoreByPlayerAugment = { PvPArenaAugmentType.BARBARIAN }
    },
    {
        amount = 1,
        price = 4500,
        lockAfterPurchase = true,
        skipRequireInInventoryToTierUp = true,
        itemType = ItemType.EMERALD_SWORD,
        currency = ItemType.GOLD,
        prevTier = ItemType.DIAMOND_SWORD,
        category = BedwarsShopCategory.Combat,
        ignoreByPlayerAugment = { PvPArenaAugmentType.BARBARIAN }
    },
    {
        customDisplayName = "Leather Armor",
        amount = 1,
        price = 2000,
        lockAfterPurchase = true,
        itemType = ItemType.LEATHER_CHESTPLATE,
        currency = ItemType.GOLD,
        nextTier = ItemType.IRON_CHESTPLATE,
        category = BedwarsShopCategory.Combat,
        superiorItems = { ItemType.IRON_CHESTPLATE }
    },
    {
        customDisplayName = "Iron Armor",
        amount = 1,
        price = 4000,
        lockAfterPurchase = true,
        tiered = true,
        itemType = ItemType.IRON_CHESTPLATE,
        currency = ItemType.GOLD,
        category = BedwarsShopCategory.Combat,
        prevTier = ItemType.LEATHER_CHESTPLATE,
        nextTier = ItemType.DIAMOND_CHESTPLATE
    },
    {
        customDisplayName = "Diamond Armor",
        amount = 1,
        price = 6000,
        lockAfterPurchase = true,
        tiered = true,
        itemType = ItemType.DIAMOND_CHESTPLATE,
        currency = ItemType.GOLD,
        category = BedwarsShopCategory.Combat,
        prevTier = ItemType.IRON_CHESTPLATE,
        nextTier = ItemType.EMERALD_CHESTPLATE
    },
    {
        customDisplayName = "Emerald Armor",
        amount = 1,
        price = 8000,
        lockAfterPurchase = true,
        tiered = true,
        itemType = ItemType.EMERALD_CHESTPLATE,
        currency = ItemType.GOLD,
        prevTier = ItemType.DIAMOND_CHESTPLATE,
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 5000,
        lockAfterPurchase = true,
        itemType = ItemType.WOOD_CROSSBOW,
        currency = ItemType.GOLD,
        category = BedwarsShopCategory.Combat,
        prevTier = ItemType.WOOD_BOW,
        nextTier = ItemType.HEADHUNTER
    },
    {
        amount = 1,
        price = 8000,
        lockAfterPurchase = true,
        tiered = true,
        itemType = ItemType.HEADHUNTER,
        currency = ItemType.GOLD,
        category = BedwarsShopCategory.Combat,
        prevTier = ItemType.WOOD_CROSSBOW
    },
    {
        amount = 8,
        price = 250,
        itemType = ItemType.ARROW,
        currency = ItemType.GOLD,
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 500,
        itemType = ItemType.FIREBALL,
        currency = ItemType.GOLD,
        category = BedwarsShopCategory.Combat
    },
    {
        amount = 1,
        price = 500,
        itemType = ItemType.GLUE_PROJECTILE,
        currency = ItemType.GOLD,
        category = BedwarsShopCategory.Combat
    }
}

local function v1(p1) -- line: 149
    -- upvalues: getItemMeta (copy)
    return getItemMeta(p1.itemType).sword ~= nil
end

local v2 = {}
local n1 = 0

for v3, v4 in t1 do
    local _ = v3 - 1

    if getItemMeta(v4.itemType).sword ~= nil == true then
        n1 += 1
        v2[n1] = v4
    end
end

if v2 ~= nil then
    local function v5(p2) -- line: 164
        return p2.itemType
    end

    local v6 = table.create(#v2)

    for v7, v8 in v2 do
        local _ = v7 - 1

        v6[v7] = v8.itemType
    end

    v2 = v6
end

if v2 == nil then
    v2 = {}
end

return {
    PvPArenaShopItems = t1,
    PvPArenaSwords = v2
}
