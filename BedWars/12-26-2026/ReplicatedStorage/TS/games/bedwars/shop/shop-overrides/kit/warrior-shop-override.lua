-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local isUsingKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").isUsingKit
local BedwarsArmorSet = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bedwars-armor-set").BedwarsArmorSet
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsShopOverride = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop-types").BedwarsShopOverride
local BedwarsShopCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "shop-category", "bedwars-shop-category-types").BedwarsShopCategory
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "WarriorShopOverride"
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
        kit = BedwarsKit.WARRIOR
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
    -- upvalues: ItemType (copy), BedwarsArmorSet (copy), BedwarsShopCategory (copy)
    return {
        {
            itemType = ItemType.IRON_CHESTPLATE,
            nextTier = ItemType.WARRIOR_CHESTPLATE
        },
        {
            customDisplayName = "Warrior Armor",
            amount = 1,
            price = 8,
            tiered = true,
            itemType = ItemType.WARRIOR_CHESTPLATE,
            currency = ItemType.EMERALD,
            spawnWithItems = BedwarsArmorSet.WARRIOR,
            category = BedwarsShopCategory.Combat,
            nextTier = ItemType.EMERALD_CHESTPLATE
        }
    }
end

return {
    default = self.new()
}
