-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local BedwarsArmorSet = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bedwars-armor-set").BedwarsArmorSet
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop")
local customArmorKits, customDiamondEmeraldMelee, customMeleeKits = v1.customArmorKits, v1.customDiamondEmeraldMelee, v1.customMeleeKits
local BedwarsShopOverride = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop-types").BedwarsShopOverride
local BedwarsShopCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "shop-category", "bedwars-shop-category-types").BedwarsShopCategory
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "MinewarsShopOverride"
    end,
    __index = BedwarsShopOverride
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 27
    -- upvalues: BedwarsShopOverride (copy)
    BedwarsShopOverride.constructor(p1, ...)
end

function self.shouldApply(_, _) -- line: 30
    -- upvalues: Workspace (copy), QueueType (copy)
    local QueueType2 = Workspace:GetAttribute("QueueType")

    return QueueType2 and QueueType2 == QueueType.MINE_WARS
end

function self.getOverride(_) -- line: 34
    -- upvalues: BedwarsArmorSet (copy), ItemType (copy), customArmorKits (copy), customDiamondEmeraldMelee (copy), customMeleeKits (copy), BedwarsShopCategory (copy)
    return {
        {
            amount = 1,
            price = 80,
            lockAfterPurchase = true,
            fullObjectOverride = true,
            itemType = ItemType.IRON_PICKAXE,
            currency = ItemType.IRON,
            prevTier = ItemType.STONE_PICKAXE,
            nextTier = ItemType.DIAMOND_PICKAXE,
            spawnWithItems = { ItemType.IRON_PICKAXE },
            category = BedwarsShopCategory.Tools
        },
        {
            amount = 1,
            price = 7,
            lockAfterPurchase = true,
            tiered = true,
            fullObjectOverride = true,
            itemType = ItemType.DIAMOND_PICKAXE,
            currency = ItemType.EMERALD,
            prevTier = ItemType.IRON_PICKAXE,
            nextTier = ItemType.LASER_PICKAXE,
            spawnWithItems = { ItemType.DIAMOND_PICKAXE },
            category = BedwarsShopCategory.Tools
        },
        {
            amount = 1,
            price = 16,
            lockAfterPurchase = true,
            tiered = true,
            fullObjectOverride = true,
            itemType = ItemType.LASER_PICKAXE,
            currency = ItemType.EMERALD,
            prevTier = ItemType.DIAMOND_PICKAXE,
            spawnWithItems = { ItemType.LASER_PICKAXE },
            category = BedwarsShopCategory.Tools
        },
        {
            amount = 1,
            price = 50,
            fullObjectOverride = true,
            itemType = ItemType.TNT,
            currency = ItemType.IRON,
            category = BedwarsShopCategory.Blocks
        },
        {
            amount = 5,
            price = 10,
            itemType = ItemType.IRON,
            currency = ItemType.STONE,
            category = BedwarsShopCategory.Resources
        },
        {
            amount = 1,
            price = 5,
            itemType = ItemType.DIAMOND,
            currency = ItemType.BLASTPROOF_CERAMIC,
            category = BedwarsShopCategory.Resources
        },
        {
            amount = 1,
            price = 4,
            itemType = ItemType.EMERALD,
            currency = ItemType.OBSIDIAN,
            category = BedwarsShopCategory.Resources
        },
        {
            amount = 1,
            price = 1,
            itemType = ItemType.WORMHOLE,
            currency = ItemType.EMERALD,
            category = BedwarsShopCategory.Tools
        },
        {
            amount = 1,
            price = 50,
            lockAfterPurchase = true,
            fullObjectOverride = true,
            itemType = ItemType.STONE_SWORD,
            currency = ItemType.IRON,
            ignoredByKit = customMeleeKits,
            category = BedwarsShopCategory.Combat,
            nextTier = ItemType.IRON_SWORD,
            superiorItems = { ItemType.IRON_SWORD },
            spawnWithItems = { ItemType.STONE_SWORD }
        },
        {
            amount = 1,
            price = 100,
            lockAfterPurchase = true,
            fullObjectOverride = true,
            itemType = ItemType.IRON_SWORD,
            currency = ItemType.IRON,
            ignoredByKit = customMeleeKits,
            category = BedwarsShopCategory.Combat,
            superiorItems = {
                ItemType.DIAMOND_SWORD,
                ItemType.HEAVENLY_SWORD,
                ItemType.INFERNAL_SABER,
                ItemType.ICE_SWORD
            },
            nextTier = ItemType.DIAMOND_SWORD,
            spawnWithItems = { ItemType.IRON_SWORD }
        },
        {
            amount = 1,
            price = 10,
            lockAfterPurchase = true,
            fullObjectOverride = true,
            itemType = ItemType.DIAMOND_SWORD,
            currency = ItemType.EMERALD,
            ignoredByKit = customDiamondEmeraldMelee,
            category = BedwarsShopCategory.Combat,
            superiorItems = { ItemType.EMERALD_SWORD },
            nextTier = ItemType.EMERALD_SWORD,
            spawnWithItems = { ItemType.IRON_SWORD }
        },
        {
            amount = 1,
            price = 30,
            lockAfterPurchase = true,
            fullObjectOverride = true,
            itemType = ItemType.EMERALD_SWORD,
            currency = ItemType.EMERALD,
            ignoredByKit = customDiamondEmeraldMelee,
            category = BedwarsShopCategory.Combat,
            spawnWithItems = { ItemType.DIAMOND_SWORD }
        },
        {
            customDisplayName = "Leather Armor",
            amount = 1,
            price = 70,
            lockAfterPurchase = true,
            fullObjectOverride = true,
            itemType = ItemType.LEATHER_CHESTPLATE,
            currency = ItemType.IRON,
            spawnWithItems = BedwarsArmorSet.LEATHER,
            nextTier = ItemType.IRON_CHESTPLATE,
            ignoredByKit = customArmorKits,
            category = BedwarsShopCategory.Combat,
            superiorItems = { ItemType.IRON_CHESTPLATE }
        },
        {
            customDisplayName = "Iron Armor",
            amount = 1,
            price = 150,
            lockAfterPurchase = true,
            tiered = true,
            fullObjectOverride = true,
            itemType = ItemType.IRON_CHESTPLATE,
            currency = ItemType.IRON,
            spawnWithItems = BedwarsArmorSet.IRON,
            category = BedwarsShopCategory.Combat,
            prevTier = ItemType.LEATHER_CHESTPLATE,
            nextTier = ItemType.DIAMOND_CHESTPLATE,
            ignoredByKit = customArmorKits
        },
        {
            customDisplayName = "Diamond Armor",
            amount = 1,
            price = 15,
            lockAfterPurchase = true,
            tiered = true,
            fullObjectOverride = true,
            itemType = ItemType.DIAMOND_CHESTPLATE,
            currency = ItemType.EMERALD,
            spawnWithItems = BedwarsArmorSet.DIAMOND,
            category = BedwarsShopCategory.Combat,
            prevTier = ItemType.IRON_CHESTPLATE,
            nextTier = ItemType.EMERALD_CHESTPLATE,
            ignoredByKit = customArmorKits
        },
        {
            customDisplayName = "Emerald Armor",
            amount = 1,
            price = 30,
            lockAfterPurchase = true,
            tiered = true,
            fullObjectOverride = true,
            itemType = ItemType.EMERALD_CHESTPLATE,
            currency = ItemType.EMERALD,
            spawnWithItems = BedwarsArmorSet.EMERALD,
            prevTier = ItemType.DIAMOND_CHESTPLATE,
            ignoredByKit = customArmorKits,
            category = BedwarsShopCategory.Combat
        }
    }
end

return {
    default = self.new()
}
