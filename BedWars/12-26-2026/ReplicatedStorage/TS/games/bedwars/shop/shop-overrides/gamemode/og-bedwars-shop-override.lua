-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local customMeleeKits = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop").customMeleeKits
local BedwarsShopOverride = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop-types").BedwarsShopOverride
local BedwarsShopCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "shop-category", "bedwars-shop-category-types").BedwarsShopCategory
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "OgBedwarsShopOverride"
    end,
    __index = BedwarsShopOverride
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 24
    -- upvalues: BedwarsShopOverride (copy)
    BedwarsShopOverride.constructor(p1, ...)
end

function self.shouldApply(_, _) -- line: 27
    -- upvalues: Workspace (copy), QueueType (copy)
    local QueueType2 = Workspace:GetAttribute("QueueType")

    return QueueType2 and QueueType2 == QueueType.BEDWARS_OG_TO4
end

function self.getOverride(_, _, _) -- line: 31
    -- upvalues: QueueType (copy), BedwarsKit (copy), ItemType (copy), customMeleeKits (copy), BedwarsShopCategory (copy)
    return {
        {
            amount = 1,
            price = 20,
            lockAfterPurchase = true,
            fullObjectOverride = true,
            itemType = ItemType.STONE_SWORD,
            currency = ItemType.IRON,
            ignoredByKit = customMeleeKits,
            category = BedwarsShopCategory.Combat,
            superiorItems = { ItemType.IRON_SWORD },
            spawnWithItems = { ItemType.WOOD_SWORD }
        },
        {
            amount = 1,
            price = 70,
            lockAfterPurchase = true,
            fullObjectOverride = true,
            itemType = ItemType.IRON_SWORD,
            currency = ItemType.IRON,
            ignoredByKit = customMeleeKits,
            category = BedwarsShopCategory.Combat,
            disabledInQueue = { QueueType.TNT_WARS },
            superiorItems = {
                ItemType.OG_DIAMOND_SWORD,
                ItemType.HEAVENLY_SWORD,
                ItemType.INFERNAL_SABER,
                ItemType.ICE_SWORD
            },
            spawnWithItems = { ItemType.WOOD_SWORD }
        },
        {
            amount = 1,
            price = 4,
            lockAfterPurchase = true,
            nextTier = nil,
            skipRequireInInventoryToTierUp = true,
            itemType = ItemType.OG_DIAMOND_SWORD,
            currency = ItemType.EMERALD,
            ignoredByKit = customMeleeKits,
            category = BedwarsShopCategory.Combat,
            superiorItems = {
                ItemType.OG_EMERALD_SWORD,
                ItemType.VOID_SWORD
            },
            spawnWithItems = { ItemType.WOOD_SWORD }
        },
        {
            amount = 1,
            price = 20,
            lockAfterPurchase = true,
            nextTier = nil,
            skipRequireInInventoryToTierUp = true,
            itemType = ItemType.OG_EMERALD_SWORD,
            currency = ItemType.EMERALD,
            ignoredByKit = customMeleeKits,
            category = BedwarsShopCategory.Combat,
            spawnWithItems = { ItemType.WOOD_SWORD }
        },
        {
            amount = 1,
            price = 7,
            lockAfterPurchase = true,
            itemType = ItemType.OG_WOOD_CROSSBOW,
            currency = ItemType.EMERALD,
            spawnWithItems = { ItemType.OG_WOOD_CROSSBOW },
            category = BedwarsShopCategory.Combat,
            ignoredByKit = {
                BedwarsKit.ARCHER,
                BedwarsKit.LYLA
            }
        }
    }
end

return {
    default = self.new()
}
