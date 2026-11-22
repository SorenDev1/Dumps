-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local DefenderKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "defender", "defender-kit-balance").DefenderKitBalance
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local isUsingKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").isUsingKit
local BedwarsShopOverride = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop-types").BedwarsShopOverride
local BedwarsShopCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "shop-category", "bedwars-shop-category-types").BedwarsShopCategory
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "DefenderShopOverride"
    end,
    __index = BedwarsShopOverride
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: BedwarsKit (copy), BedwarsShopOverride (copy)
    BedwarsShopOverride.constructor(p1, {
        kit = BedwarsKit.DEFENDER
    })
end

function self.shouldApply(p2, p3) -- line: 29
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

function self.getPrice(_, p5) -- line: 45
    -- upvalues: DefenderKitBalance (copy)
    return (math.ceil(p5 * (1 - DefenderKitBalance.DefenseBlockDiscount)))
end

function self.getOverride(p6) -- line: 48
    -- upvalues: QueueType (copy), ItemType (copy), BedwarsShopCategory (copy)
    return {
        {
            amount = 16,
            itemType = ItemType.WOOL_WHITE,
            price = p6:getPrice(8),
            currency = ItemType.IRON,
            category = BedwarsShopCategory.Blocks
        },
        {
            amount = 16,
            itemType = ItemType.STONE_BRICK,
            price = p6:getPrice(40),
            currency = ItemType.IRON,
            category = BedwarsShopCategory.Blocks
        },
        {
            amount = 8,
            itemType = ItemType.WOOD_PLANK_OAK,
            price = p6:getPrice(14),
            currency = ItemType.IRON,
            category = BedwarsShopCategory.Blocks
        },
        {
            amount = 4,
            itemType = ItemType.BLASTPROOF_CERAMIC,
            price = p6:getPrice(16),
            currency = ItemType.IRON,
            category = BedwarsShopCategory.Blocks,
            disabledInQueue = { QueueType.TNT_WARS }
        },
        {
            amount = 4,
            itemType = ItemType.OBSIDIAN,
            price = p6:getPrice(1),
            currency = ItemType.EMERALD,
            category = BedwarsShopCategory.Blocks,
            disabledInQueue = { QueueType.TNT_WARS }
        },
        {
            amount = 1,
            price = 50,
            itemType = ItemType.TESLA_TRAP,
            currency = ItemType.IRON,
            category = BedwarsShopCategory.Blocks,
            disabledInQueue = {
                QueueType.SURVIVAL,
                QueueType.TNT_WARS,
                QueueType.BEDWARS_OG_TO4
            }
        }
    }
end

return {
    default = self.new()
}
