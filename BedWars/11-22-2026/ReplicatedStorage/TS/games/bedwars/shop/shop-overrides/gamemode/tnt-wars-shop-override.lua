-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local BedwarsShopOverride = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop-types").BedwarsShopOverride
local BedwarsShopCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "shop-category", "bedwars-shop-category-types").BedwarsShopCategory
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "TNTWarsShopOverride"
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

function self.shouldApply(_, _) -- line: 26
    -- upvalues: Workspace (copy), GameType (copy)
    local GameType2 = Workspace:GetAttribute("GameType")

    return GameType2 and GameType2 == GameType.TNT_WARS
end

function self.getOverride(_) -- line: 30
    -- upvalues: QueueType (copy), ItemType (copy), BedwarsShopCategory (copy)
    return {
        {
            price = 5,
            itemType = ItemType.WOOL_WHITE
        },
        {
            price = 5,
            itemType = ItemType.TNT
        },
        {
            price = 2,
            itemType = ItemType.WOOD_BOW,
            currency = ItemType.EMERALD
        },
        {
            price = 20,
            itemType = ItemType.ARROW,
            currency = ItemType.IRON
        },
        {
            price = 1,
            itemType = ItemType.FIREBALL,
            currency = ItemType.EMERALD
        },
        {
            amount = 1,
            price = 40,
            itemType = ItemType.MANUAL_CANNON,
            currency = ItemType.IRON,
            enabledOnlyInQueue = { QueueType.TNT_WARS },
            category = BedwarsShopCategory.Combat
        },
        {
            amount = 1,
            price = 1,
            itemType = ItemType.AUTO_CANNON,
            currency = ItemType.EMERALD,
            enabledOnlyInQueue = { QueueType.TNT_WARS },
            category = BedwarsShopCategory.Combat
        },
        {
            amount = 1,
            price = 5,
            itemType = ItemType.SPREAD_CANNON,
            currency = ItemType.EMERALD,
            enabledOnlyInQueue = { QueueType.TNT_WARS },
            category = BedwarsShopCategory.Combat
        },
        {
            amount = 1,
            price = 36,
            itemType = ItemType.WOOL_BUILDER,
            currency = ItemType.IRON,
            enabledOnlyInQueue = { QueueType.TNT_WARS },
            category = BedwarsShopCategory.Blocks
        },
        {
            amount = 1,
            price = 120,
            itemType = ItemType.STONE_BRICK_BUILDER,
            currency = ItemType.IRON,
            enabledOnlyInQueue = { QueueType.TNT_WARS },
            category = BedwarsShopCategory.Blocks
        },
        {
            amount = 1,
            price = 100,
            itemType = ItemType.WOOD_PLANK_OAK_BUILDER,
            currency = ItemType.IRON,
            enabledOnlyInQueue = { QueueType.TNT_WARS },
            category = BedwarsShopCategory.Blocks
        }
    }
end

return {
    default = self.new()
}
