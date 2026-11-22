-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local isUsingKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").isUsingKit
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsShopOverride = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop-types").BedwarsShopOverride
local BedwarsShopCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "shop-category", "bedwars-shop-category-types").BedwarsShopCategory
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "DaveyShopOverride"
    end,
    __index = BedwarsShopOverride
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 22
    -- upvalues: BedwarsKit (copy), BedwarsShopOverride (copy)
    BedwarsShopOverride.constructor(p1, {
        kit = BedwarsKit.DAVEY
    })
end

function self.shouldApply(p2, p3) -- line: 27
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

function self.getOverride(_) -- line: 43
    -- upvalues: ItemType (copy), BedwarsKit (copy), BedwarsShopCategory (copy)
    return {
        {
            price = 30,
            itemType = ItemType.TNT
        },
        {
            amount = 1,
            price = 50,
            itemType = ItemType.CANNON,
            currency = ItemType.IRON,
            requiresKit = { BedwarsKit.DAVEY },
            category = BedwarsShopCategory.Combat
        }
    }
end

return {
    default = self.new()
}
