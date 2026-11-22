-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local getMapMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "map", "map-meta").getMapMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local BedwarsShopOverride = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop-types").BedwarsShopOverride
local BedwarsShopCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "shop-category", "bedwars-shop-category-types").BedwarsShopCategory
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "GoldItemsShopOverride"
    end,
    __index = BedwarsShopOverride
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 22
    -- upvalues: BedwarsShopOverride (copy)
    BedwarsShopOverride.constructor(p1, ...)
end

function self.shouldApply(_, _) -- line: 25
    -- upvalues: Workspace (copy), getMapMeta (copy)
    local MapName = Workspace:GetAttribute("MapName")

    if MapName == nil then
        return false
    end

    local v3 = getMapMeta(MapName)

    if v3 ~= nil then
        v3 = v3.enableGoldShop
    end

    return v3 == true
end

function self.getOverride(_) -- line: 36
    -- upvalues: ItemType (copy), BedwarsShopCategory (copy)
    return {
        {
            amount = 1,
            price = 1,
            itemType = ItemType.ORANGE,
            currency = ItemType.GOLD,
            category = BedwarsShopCategory.Combat
        },
        {
            amount = 1,
            price = 2,
            itemType = ItemType.PIRATE_GUNPOWDER_BARREL,
            currency = ItemType.GOLD,
            category = BedwarsShopCategory.Combat
        },
        {
            amount = 1,
            price = 5,
            itemType = ItemType.TREASURE_CHEST,
            currency = ItemType.GOLD,
            category = BedwarsShopCategory.Combat
        }
    }
end

return {
    default = self.new()
}
