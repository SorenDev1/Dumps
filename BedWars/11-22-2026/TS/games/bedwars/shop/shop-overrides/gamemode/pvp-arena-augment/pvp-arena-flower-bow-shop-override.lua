-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local PvPArenaAugmentType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "pvp-arena", "augments", "pvp-arena-augment-type").PvPArenaAugmentType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local BedwarsShopOverride = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop-types").BedwarsShopOverride
local BedwarsShopCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "shop-category", "bedwars-shop-category-types").BedwarsShopCategory
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "PvPArenaFlowerBowShopOverride"
    end,
    __index = BedwarsShopOverride
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 23
    -- upvalues: BedwarsShopOverride (copy)
    BedwarsShopOverride.constructor(p1, ...)
end

function self.shouldApply(_, p3) -- line: 26
    -- upvalues: Workspace (copy), GameType (copy), PvPArenaAugmentType (copy)
    if Workspace:GetAttribute("GameType") == GameType.PVP_ARENA then
        local Attribute = p3:GetAttribute(PvPArenaAugmentType.FLOWER_BOW)

        if Attribute ~= 0 and Attribute == Attribute and Attribute ~= "" and Attribute then
            return true
        end
    end

    return false
end

function self.getOverride(_, _, _) -- line: 37
    -- upvalues: ItemType (copy), BedwarsShopCategory (copy)
    return {
        {
            amount = 1,
            price = 5000,
            itemType = ItemType.FLOWER_CROSSBOW,
            currency = ItemType.GOLD,
            category = BedwarsShopCategory.Combat,
            nextTier = ItemType.FLOWER_HEADHUNTER,
            replaceItem = ItemType.WOOD_CROSSBOW
        },
        {
            amount = 1,
            price = 5000,
            tiered = true,
            itemType = ItemType.FLOWER_HEADHUNTER,
            currency = ItemType.GOLD,
            category = BedwarsShopCategory.Combat,
            prevTier = ItemType.FLOWER_CROSSBOW,
            replaceItem = ItemType.HEADHUNTER
        }
    }
end

return {
    default = self.new()
}
