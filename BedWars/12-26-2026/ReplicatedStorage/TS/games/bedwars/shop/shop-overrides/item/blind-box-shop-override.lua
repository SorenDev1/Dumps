-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local BedwarsShopOverride = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop-types").BedwarsShopOverride
local BedwarsShopCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "shop-category", "bedwars-shop-category-types").BedwarsShopCategory
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "BobaBlasterShopOverride"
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
    local v3 = InventoryUtil.getBackpackItem(p3)

    if v3 ~= nil then
        v3 = v3.itemType
    end

    return v3 == ItemType.PORTABLE_VENDING_MACHINE
end

function self.getOverride(_) -- line: 31
    -- upvalues: ItemType (copy), BedwarsShopCategory (copy)
    return {
        {
            customDisplayName = "Blind Box",
            amount = 1,
            price = 60,
            dontGiveItem = true,
            itemType = ItemType.BLIND_BOX,
            currency = ItemType.IRON,
            category = BedwarsShopCategory.Combat
        }
    }
end

return {
    default = self.new()
}
