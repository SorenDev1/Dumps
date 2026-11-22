-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local isUsingKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").isUsingKit
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsShopOverride = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop-types").BedwarsShopOverride
local BedwarsShopCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "shop-category", "bedwars-shop-category-types").BedwarsShopCategory
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "BerserkerShopOverride"
    end,
    __index = BedwarsShopOverride
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: BedwarsKit (copy), BedwarsShopOverride (copy)
    BedwarsShopOverride.constructor(p1, {
        kit = BedwarsKit.BERSERKER
    })
end

function self.shouldApply(p2, p3) -- line: 28
    -- upvalues: isUsingKit (copy)
    local v3 = isUsingKit(p3, p2.config.kit)

    if not v3 then
        return v3
    end

    local config = p2.config

    if config ~= nil then
        config = config.enabled
    end

    if config == nil then
        return true
    end

    return config
end

function self.getOverride(_) -- line: 44
    -- upvalues: QueueType (copy), ItemType (copy), BedwarsKit (copy), BedwarsShopCategory (copy)
    return {
        {
            amount = 1,
            price = 15,
            lockAfterPurchase = true,
            tiered = true,
            itemType = ItemType.STONE_AXE,
            currency = ItemType.IRON,
            prevTier = ItemType.WOOD_AXE,
            nextTier = ItemType.IRON_AXE,
            spawnWithItems = { ItemType.STONE_AXE },
            category = BedwarsShopCategory.Tools,
            ignoredByKit = { BedwarsKit.MINER },
            disabledInQueue = { QueueType.TNT_WARS }
        },
        {
            amount = 1,
            price = 20,
            lockAfterPurchase = true,
            tiered = true,
            itemType = ItemType.IRON_AXE,
            currency = ItemType.IRON,
            prevTier = ItemType.STONE_AXE,
            nextTier = ItemType.DIAMOND_AXE,
            spawnWithItems = { ItemType.IRON_AXE },
            category = BedwarsShopCategory.Tools,
            ignoredByKit = { BedwarsKit.MINER },
            disabledInQueue = { QueueType.TNT_WARS }
        },
        {
            amount = 1,
            price = 45,
            lockAfterPurchase = true,
            tiered = true,
            itemType = ItemType.DIAMOND_AXE,
            currency = ItemType.IRON,
            prevTier = ItemType.IRON_AXE,
            spawnWithItems = { ItemType.DIAMOND_AXE },
            category = BedwarsShopCategory.Tools,
            ignoredByKit = { BedwarsKit.MINER },
            disabledInQueue = { QueueType.TNT_WARS }
        },
        {
            amount = 1,
            price = 15,
            lockAfterPurchase = true,
            itemType = ItemType.STONE_PICKAXE,
            currency = ItemType.IRON,
            prevTier = ItemType.WOOD_PICKAXE,
            nextTier = ItemType.IRON_PICKAXE,
            spawnWithItems = { ItemType.STONE_PICKAXE },
            category = BedwarsShopCategory.Tools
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
            category = BedwarsShopCategory.Tools
        },
        {
            amount = 1,
            price = 45,
            lockAfterPurchase = true,
            tiered = true,
            itemType = ItemType.DIAMOND_PICKAXE,
            currency = ItemType.IRON,
            prevTier = ItemType.IRON_PICKAXE,
            spawnWithItems = { ItemType.DIAMOND_PICKAXE },
            category = BedwarsShopCategory.Tools
        }
    }
end

return {
    default = self.new()
}
