-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local getPvPArenaAugmentMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "augments", "pvp-arena-augment-meta").getPvPArenaAugmentMeta
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "augments", "pvp-arena-augment-type")
local PVP_ARENA_SHOP_DISCOUNT_STACKS_ATTRIBUTE, PvPArenaAugmentType = v1.PVP_ARENA_SHOP_DISCOUNT_STACKS_ATTRIBUTE, v1.PvPArenaAugmentType
local BedwarsShopOverride = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop-types").BedwarsShopOverride
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "PvPArenaShoppingSpreeShopOverride"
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

function self.shouldApply(_, p3) -- line: 27
    -- upvalues: Workspace (copy), GameType (copy), PvPArenaAugmentType (copy)
    if Workspace:GetAttribute("GameType") == GameType.PVP_ARENA then
        return p3:GetAttribute(PvPArenaAugmentType.SHOPPING_SPREE) == true
    end

    return false
end

function self.getOverride(_, p5, p6) -- line: 34
    -- upvalues: getPvPArenaAugmentMeta (copy), PVP_ARENA_SHOP_DISCOUNT_STACKS_ATTRIBUTE (copy), PvPArenaAugmentType (copy)
    local Attribute = p5:GetAttribute(PVP_ARENA_SHOP_DISCOUNT_STACKS_ATTRIBUTE)

    if Attribute == nil then
        Attribute = 1
    end

    local v4 = getPvPArenaAugmentMeta(PvPArenaAugmentType.SHOPPING_SPREE).config()
    local v5 = v4.shopDiscountPercentPerStack / 100
    local v7 = math.max(v4.minimumPriceMultiplier, 1 - Attribute * v5)
    local t4 = {}

    for _, v8 in p6 do
        if not (v8.price <= 0) then
            table.insert(t4, {
                itemType = v8.itemType,
                priceMultiplier = v7
            })
        end
    end

    return t4
end

return {
    default = self.new()
}
