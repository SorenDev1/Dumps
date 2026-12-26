-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local BedwarsShopOverride = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop-types").BedwarsShopOverride
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "InfectedShopOverride"
    end,
    __index = BedwarsShopOverride
})

self.__index = self

function self.new(...) -- line: 16
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 20
    -- upvalues: BedwarsShopOverride (copy)
    BedwarsShopOverride.constructor(p1, ...)
end

function self.shouldApply(_, _) -- line: 23
    -- upvalues: Workspace (copy), QueueType (copy)
    local QueueType2 = Workspace:GetAttribute("QueueType")

    return QueueType2 and QueueType2 == QueueType.INFECTED
end

function self.getOverride(_) -- line: 27
    return {}
end

return {
    default = self.new()
}
