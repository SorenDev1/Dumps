-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local BedwarsShopOverride = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop-types").BedwarsShopOverride
local BedwarsShopCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "shop-category", "bedwars-shop-category-types").BedwarsShopCategory
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "CarrotCannonShopOverride"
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
    -- upvalues: InventoryUtil (copy), ItemType (copy)
    return InventoryUtil.hasEnough(p3, ItemType.CARROT_CANNON, 1)
end

function self.getOverride(_) -- line: 29
    -- upvalues: Workspace (copy), GameType (copy), ItemType (copy), BedwarsShopCategory (copy)
    local GameType2 = Workspace:GetAttribute("GameType")

    if not GameType2 or GameType2 ~= GameType.SURVIVAL then
        return {
            {
                customDisplayName = "Carrot Rocket",
                amount = 4,
                price = 35,
                itemType = ItemType.CARROT_ROCKET,
                currency = ItemType.IRON,
                category = BedwarsShopCategory.Combat
            }
        }
    end

    return {
        {
            customDisplayName = "Carrot Rocket",
            amount = 24,
            price = 2,
            itemType = ItemType.CARROT_ROCKET,
            currency = ItemType.EMERALD,
            category = BedwarsShopCategory.Combat
        }
    }
end

return {
    default = self.new()
}
