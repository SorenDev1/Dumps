-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local TaliyahUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "taliyah", "taliyah-util").TaliyahUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local isUsingKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").isUsingKit
local BedwarsShopOverride = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop-types").BedwarsShopOverride
local BedwarsShopCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "shop-category", "bedwars-shop-category-types").BedwarsShopCategory
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "TaliyahShopOverride"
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
        kit = BedwarsKit.TALIYAH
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
    -- upvalues: BedwarsKit (copy), TaliyahUtil (copy), ItemType (copy), BedwarsShopCategory (copy)
    return {
        {
            customDisplayName = "Egg",
            amount = 1,
            itemType = ItemType.CHICKEN_EGG,
            category = BedwarsShopCategory.Combat,
            currency = TaliyahUtil:getPrice().currency,
            price = TaliyahUtil:getPrice().price,
            requiresKit = { BedwarsKit.TALIYAH }
        },
        {
            amount = 1,
            price = 1,
            sell = true,
            dontGiveItem = true,
            itemType = ItemType.CHICKEN_SHOP_ITEM,
            customDisplayName = "Sell chicken for " .. tostring(TaliyahUtil:getPrice().price) .. " " .. TaliyahUtil:getPrice().currency,
            category = BedwarsShopCategory.Combat,
            currency = ItemType.CHICKEN_DEPLOY,
            requiresKit = { BedwarsKit.TALIYAH }
        },
        {
            customDisplayName = "Iron Nest",
            amount = 1,
            price = 60,
            dontGiveItem = true,
            lockAfterPurchase = true,
            itemType = ItemType.IRON_CHICKEN_NEST,
            category = BedwarsShopCategory.Combat,
            currency = ItemType.IRON,
            nextTier = ItemType.DIAMOND_CHICKEN_NEST,
            requiresKit = { BedwarsKit.TALIYAH }
        },
        {
            customDisplayName = "Diamond Nest",
            amount = 1,
            price = 2,
            dontGiveItem = true,
            lockAfterPurchase = true,
            tiered = true,
            skipRequireInInventoryToTierUp = true,
            itemType = ItemType.DIAMOND_CHICKEN_NEST,
            category = BedwarsShopCategory.Combat,
            currency = ItemType.EMERALD,
            prevTier = ItemType.IRON_CHICKEN_NEST,
            nextTier = ItemType.EMERALD_CHICKEN_NEST,
            requiresKit = { BedwarsKit.TALIYAH }
        },
        {
            customDisplayName = "Emerald Nest",
            amount = 1,
            price = 4,
            dontGiveItem = true,
            lockAfterPurchase = true,
            tiered = true,
            skipRequireInInventoryToTierUp = true,
            itemType = ItemType.EMERALD_CHICKEN_NEST,
            category = BedwarsShopCategory.Combat,
            currency = ItemType.EMERALD,
            prevTier = ItemType.DIAMOND_CHICKEN_NEST,
            nextTier = ItemType.VOID_CHICKEN_INCUBATOR,
            requiresKit = { BedwarsKit.TALIYAH }
        },
        {
            customDisplayName = "Void Incubator",
            amount = 1,
            price = 6,
            dontGiveItem = true,
            lockAfterPurchase = true,
            tiered = true,
            skipRequireInInventoryToTierUp = true,
            itemType = ItemType.VOID_CHICKEN_INCUBATOR,
            category = BedwarsShopCategory.Combat,
            currency = ItemType.EMERALD,
            prevTier = ItemType.EMERALD_CHICKEN_NEST,
            requiresKit = { BedwarsKit.TALIYAH }
        }
    }
end

return {
    default = self.new()
}
