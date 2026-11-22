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
        return "SurvivalShopOverride"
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

    return GameType2 and GameType2 == GameType.SURVIVAL
end

function self.getOverride(_) -- line: 33
    -- upvalues: QueueType (copy), ItemType (copy), BedwarsShopCategory (copy)
    return {
        {
            price = 3,
            itemType = ItemType.WOOL_WHITE
        },
        {
            price = 15,
            itemType = ItemType.STONE_BRICK
        },
        {
            price = 10,
            itemType = ItemType.WOOD_PLANK_OAK
        },
        {
            amount = 1,
            price = 20,
            itemType = ItemType.TEAM_DOOR,
            currency = ItemType.IRON,
            category = BedwarsShopCategory.Blocks,
            enabledOnlyInQueue = { QueueType.SURVIVAL }
        },
        {
            amount = 8,
            price = 40,
            itemType = ItemType.SPIKE_TRAP,
            currency = ItemType.IRON,
            category = BedwarsShopCategory.Blocks,
            enabledOnlyInQueue = {
                QueueType.SURVIVAL,
                QueueType.INFECTED
            }
        },
        {
            amount = 1,
            price = 2,
            itemType = ItemType.AUTO_TURRET,
            currency = ItemType.EMERALD,
            category = BedwarsShopCategory.Blocks,
            enabledOnlyInQueue = { QueueType.SURVIVAL }
        },
        {
            amount = 1,
            price = 2,
            itemType = ItemType.SHOCK_WAVE_TURRET,
            currency = ItemType.EMERALD,
            category = BedwarsShopCategory.Blocks,
            enabledOnlyInQueue = { QueueType.SURVIVAL }
        },
        {
            amount = 1,
            price = 2,
            itemType = ItemType.HEALING_TURRET,
            currency = ItemType.EMERALD,
            category = BedwarsShopCategory.Blocks,
            enabledOnlyInQueue = { QueueType.SURVIVAL }
        },
        {
            amount = 1,
            price = 90,
            itemType = ItemType.FIREBALL,
            currency = ItemType.IRON,
            category = BedwarsShopCategory.Combat,
            enabledOnlyInQueue = { QueueType.SURVIVAL }
        }
    }
end

return {
    default = self.new()
}
