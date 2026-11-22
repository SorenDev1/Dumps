-- https://lua.expert

local ItemType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 7
        return "VoidWorldUtil"
    end
})

self.__index = self

function self.new(...) -- line: 12
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 16
end

self.VOID_ENABLED = false
self.VOID_ENTRY_COST = 30
self.VOID_ENTRY_MATERIAL = ItemType.IRON
self.VOID_WORLD_DURATION = 180

return {
    VoidWorldUtil = self
}
