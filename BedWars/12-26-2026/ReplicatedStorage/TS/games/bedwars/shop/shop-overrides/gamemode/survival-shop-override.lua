-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local anvil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "survival", "anvil")
local ammoUnlock, anvilAmmo, ANVIL_OFFER = anvil.ammoUnlock, anvil.anvilAmmo, anvil.ANVIL_OFFER
local BedwarsShopOverride = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop-types").BedwarsShopOverride
local BedwarsShopCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "shop-category", "bedwars-shop-category-types").BedwarsShopCategory
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "SurvivalShopOverride"
    end,
    __index = BedwarsShopOverride
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 27
    -- upvalues: BedwarsShopOverride (copy)
    BedwarsShopOverride.constructor(p1, ...)
end

function self.shouldApply(_, _) -- line: 30
    -- upvalues: Workspace (copy), GameType (copy)
    local GameType2 = Workspace:GetAttribute("GameType")

    return GameType2 and GameType2 == GameType.SURVIVAL
end

function self.getOverride(_) -- line: 37
    -- upvalues: QueueType (copy), ItemType (copy), ammoUnlock (copy), anvilAmmo (copy), ANVIL_OFFER (copy), BedwarsShopCategory (copy)
    local t4 = {}

    for _, v3 in anvilAmmo do
        table.insert(t4, {
            fullObjectOverride = true,
            itemType = v3.item,
            price = v3.price,
            amount = v3.bundle,
            currency = ItemType.IRON,
            category = BedwarsShopCategory.Combat,
            requireAttribute = ammoUnlock(v3.item),
            enabledOnlyInQueue = { QueueType.SURVIVAL }
        })
    end

    local t6 = {
        {
            amount = 1,
            price = 50,
            dontGiveItem = true,
            itemType = ItemType.SURVIVAL_IRON_ANVIL,
            currency = ItemType.IRON,
            category = BedwarsShopCategory.Combat,
            lockIfAttribute = ANVIL_OFFER,
            enabledOnlyInQueue = { QueueType.SURVIVAL }
        },
        {
            amount = 1,
            price = 2,
            dontGiveItem = true,
            itemType = ItemType.SURVIVAL_EMERALD_ANVIL,
            currency = ItemType.EMERALD,
            category = BedwarsShopCategory.Combat,
            lockIfAttribute = ANVIL_OFFER,
            enabledOnlyInQueue = { QueueType.SURVIVAL }
        }
    }
    local v4 = #t6
    local v5 = #t4

    table.move(t4, 1, v5, v4 + 1, t6)

    local v6 = v4 + v5

    t6[v6 + 1] = {
        price = 3,
        itemType = ItemType.WOOL_WHITE
    }
    t6[v6 + 2] = {
        price = 15,
        itemType = ItemType.STONE_BRICK
    }
    t6[v6 + 3] = {
        price = 10,
        itemType = ItemType.WOOD_PLANK_OAK
    }
    t6[v6 + 4] = {
        amount = 1,
        price = 20,
        itemType = ItemType.TEAM_DOOR,
        currency = ItemType.IRON,
        category = BedwarsShopCategory.Blocks,
        enabledOnlyInQueue = { QueueType.SURVIVAL }
    }
    t6[v6 + 5] = {
        amount = 8,
        price = 40,
        itemType = ItemType.SPIKE_TRAP,
        currency = ItemType.IRON,
        category = BedwarsShopCategory.Blocks,
        enabledOnlyInQueue = {
            QueueType.SURVIVAL,
            QueueType.INFECTED
        }
    }
    t6[v6 + 6] = {
        amount = 1,
        price = 2,
        itemType = ItemType.AUTO_TURRET,
        currency = ItemType.EMERALD,
        category = BedwarsShopCategory.Blocks,
        enabledOnlyInQueue = { QueueType.SURVIVAL }
    }
    t6[v6 + 7] = {
        amount = 1,
        price = 2,
        itemType = ItemType.SHOCK_WAVE_TURRET,
        currency = ItemType.EMERALD,
        category = BedwarsShopCategory.Blocks,
        enabledOnlyInQueue = { QueueType.SURVIVAL }
    }
    t6[v6 + 8] = {
        amount = 1,
        price = 2,
        itemType = ItemType.HEALING_TURRET,
        currency = ItemType.EMERALD,
        category = BedwarsShopCategory.Blocks,
        enabledOnlyInQueue = { QueueType.SURVIVAL }
    }
    t6[v6 + 9] = {
        amount = 1,
        price = 90,
        itemType = ItemType.FIREBALL,
        currency = ItemType.IRON,
        category = BedwarsShopCategory.Combat,
        enabledOnlyInQueue = { QueueType.SURVIVAL }
    }

    return t6
end

return {
    default = self.new()
}
