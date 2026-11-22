-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local BedwarsShopOverride = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop-types").BedwarsShopOverride
local t1 = {
    ItemType.BEEHIVE,
    ItemType.SNAP_TRAP,
    ItemType.VENOM_TRAP,
    ItemType.EXPLOSIVE_TRAP,
    ItemType.PINATA,
    ItemType.SMOKE_BLOCK,
    ItemType.HEAL_BANNER,
    ItemType.DAMAGE_BANNER,
    ItemType.DEFENSE_BANNER,
    ItemType.ALCHEMIST_FLASK
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "NoBuildShopOverride"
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
    -- upvalues: Workspace (copy), QueueType (copy)
    local QueueType2 = Workspace:GetAttribute("QueueType")

    return QueueType2 and QueueType2 == QueueType.BEDWARS_NB4
end

function self.getOverride(_, _, p6) -- line: 30
    -- upvalues: getItemMeta (copy), t1 (copy)
    local t5 = {}

    for v3, _ in p6 do
        if getItemMeta(v3).block and table.find(t1, v3) == nil then
            table.insert(t5, {
                disabled = true,
                itemType = v3
            })
        end
    end

    return t5
end

return {
    default = self.new()
}
