-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local BedwarsShopOverride = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop-types").BedwarsShopOverride
local BedwarsShopCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "shop-category", "bedwars-shop-category-types").BedwarsShopCategory
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "StunGrenadeShopOverride"
    end,
    __index = BedwarsShopOverride
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 21
    -- upvalues: BedwarsShopOverride (copy)
    BedwarsShopOverride.constructor(p1, ...)
end

function self.shouldApply(_, p3) -- line: 24
    -- upvalues: InventoryUtil (copy), ItemType (copy)
    return InventoryUtil.hasEnough(p3, ItemType.GRENADE_LAUNCHER, 1)
end

function self.getOverride(_) -- line: 27
    -- upvalues: ItemType (copy), BedwarsShopCategory (copy)
    return {
        {
            customDisplayName = "Stun Grenade",
            amount = 4,
            price = 35,
            itemType = ItemType.STUN_GRENADE,
            currency = ItemType.IRON,
            category = BedwarsShopCategory.Combat
        }
    }
end

return {
    default = self.new()
}
