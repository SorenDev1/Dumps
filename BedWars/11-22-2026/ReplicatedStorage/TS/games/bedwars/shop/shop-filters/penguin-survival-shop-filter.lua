-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local BedwarsShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop").BedwarsShop
local BedwarsShopFilter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop-types").BedwarsShopFilter
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "PenguinSurvivalShopFilter"
    end,
    __index = BedwarsShopFilter
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 22
    -- upvalues: BedwarsShopFilter (copy)
    BedwarsShopFilter.constructor(p1, ...)
end

function self.apply(p2, p3, p4) -- line: 25
    -- upvalues: Workspace (copy), GameType (copy)
    local GameType2 = Workspace:GetAttribute("GameType")

    if not GameType2 or GameType2 ~= GameType.SURVIVAL then
        return p4
    end

    local v3 = p2:getInvalidItems(p3, p4)
    local t4 = {}
    local n1 = 0

    for v4, v5 in p4 do
        local _ = v4 - 1
        local itemType = v5.itemType

        if table.find(v3, itemType) == nil == true then
            n1 += 1
            t4[n1] = v5
        end
    end

    return t4
end

function self.getInvalidItems(_, _, _) -- line: 48
    -- upvalues: ItemType (copy), BedwarsShop (copy)
    local t5 = {
        ItemType.TELEPEARL,
        ItemType.TNT,
        ItemType.SIEGE_TNT,
        ItemType.GLUE_PROJECTILE,
        ItemType.SHEARS
    }
    local v6 = #t5
    local Pickaxes = BedwarsShop.Pickaxes
    local v7 = #Pickaxes

    table.move(Pickaxes, 1, v7, v6 + 1, t5)

    local v8 = v6 + v7
    local Axes = BedwarsShop.Axes

    table.move(Axes, 1, #Axes, v8 + 1, t5)

    return t5
end

return {
    PenguinSurvivalShopFilter = self,
    default = self.new()
}
