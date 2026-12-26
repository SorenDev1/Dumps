-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local isUsingKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").isUsingKit
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsShopOverride = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop-types").BedwarsShopOverride
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "WizardShopOverride"
    end,
    __index = BedwarsShopOverride
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 21
    -- upvalues: BedwarsKit (copy), BedwarsShopOverride (copy)
    BedwarsShopOverride.constructor(p1, {
        kit = BedwarsKit.WIZARD
    })
end

function self.shouldApply(p2, p3) -- line: 26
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

function self.getOverride(_) -- line: 42
    -- upvalues: ItemType (copy)
    return {
        {
            price = 40,
            itemType = ItemType.STONE_SWORD
        },
        {
            price = 40,
            itemType = ItemType.STONE_DAGGER
        },
        {
            price = 40,
            itemType = ItemType.STONE_SCYTHE
        },
        {
            price = 40,
            itemType = ItemType.STONE_GREAT_HAMMER
        },
        {
            price = 40,
            itemType = ItemType.STONE_GAUNTLETS
        }
    }
end

return {
    default = self.new()
}
