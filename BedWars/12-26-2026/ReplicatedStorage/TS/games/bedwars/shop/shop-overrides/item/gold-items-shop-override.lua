-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "map", "map-meta")
local getMapMeta, getMapType = v1.getMapMeta, v1.getMapType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local BedwarsShopOverride = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop-types").BedwarsShopOverride
local BedwarsShopCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "shop-category", "bedwars-shop-category-types").BedwarsShopCategory
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "GoldItemsShopOverride"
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
    -- upvalues: Workspace (copy), getMapMeta (copy), getMapType (copy)
    local MapName = Workspace:GetAttribute("MapName")

    if MapName == nil then
        return false
    end

    local v4 = getMapMeta(MapName)
    local v5 = getMapType(MapName)

    if v5 then
        local enableGoldShopByMapType

        if v4 ~= nil then
            enableGoldShopByMapType = v4.enableGoldShopByMapType

            if enableGoldShopByMapType ~= nil then
                enableGoldShopByMapType = enableGoldShopByMapType[v5]
            end
        else
            enableGoldShopByMapType = v4
        end

        v5 = enableGoldShopByMapType
    end

    if v5 then
        return true
    end

    if v4 ~= nil then
        v4 = v4.enableGoldShop
    end

    return v4 == true
end

function self.getOverride(_) -- line: 54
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
