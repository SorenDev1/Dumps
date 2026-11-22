-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local BedwarsShopOverride = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop-types").BedwarsShopOverride
local BedwarsShopCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "shop-category", "bedwars-shop-category-types").BedwarsShopCategory
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "CTPShopOverride"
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
    -- upvalues: Workspace (copy), GameType (copy)
    local GameType2 = Workspace:GetAttribute("GameType")

    return GameType2 and GameType2 == GameType.CAPTURE_THE_POINTS
end

function self.getOverride(_) -- line: 32
    -- upvalues: ItemType (copy), BedwarsShopCategory (copy)
    return {
        {
            amount = 1,
            price = 3,
            itemType = ItemType.TELEPEARL,
            currency = ItemType.EMERALD,
            category = BedwarsShopCategory.Combat
        }
    }
end

return {
    default = self.new()
}
