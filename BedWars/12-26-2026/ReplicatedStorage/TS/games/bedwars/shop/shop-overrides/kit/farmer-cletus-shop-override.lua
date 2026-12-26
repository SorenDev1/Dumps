-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local FarmerCletusUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "farmer-cletus", "farmer-cletus-util").FarmerCletusUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local isUsingKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").isUsingKit
local BedwarsShopOverride = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop-types").BedwarsShopOverride
local BedwarsShopCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "shop-category", "bedwars-shop-category-types").BedwarsShopCategory
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "FarmerCletusShopOverride"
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
        kit = BedwarsKit.FARMER_CLETUS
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

function self.getOverride(_, p5) -- line: 44
    -- upvalues: BedwarsKit (copy), FarmerCletusUtil (copy), ItemType (copy), BedwarsShopCategory (copy)
    return {
        {
            amount = 1,
            price = 70,
            itemType = ItemType.CARROT_SEEDS,
            currency = ItemType.IRON,
            requiresKit = { BedwarsKit.FARMER_CLETUS },
            category = BedwarsShopCategory.Combat
        },
        {
            amount = 1,
            itemType = ItemType.MELON_SEEDS,
            price = FarmerCletusUtil:getMelonSeedPrice(p5),
            currency = ItemType.EMERALD,
            requiresKit = { BedwarsKit.FARMER_CLETUS },
            category = BedwarsShopCategory.Combat
        },
        {
            customDisplayName = "Pumpkin Seeds",
            amount = 1,
            price = 60,
            itemType = ItemType.PUMPKIN_SEEDS,
            currency = ItemType.IRON,
            requiresKit = { BedwarsKit.FARMER_CLETUS },
            category = BedwarsShopCategory.Combat
        }
    }
end

return {
    default = self.new()
}
