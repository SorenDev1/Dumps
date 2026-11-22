-- https://lua.expert

local getItemMeta = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 7
        return "ConsumeUtil"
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

function self.isConsumable(_, p3) -- line: 18
    -- upvalues: getItemMeta (copy)
    local v3 = getItemMeta(p3)

    if v3 ~= nil then
        v3 = v3.consumable
    end

    return not not v3
end

return {
    ConsumeUtil = self
}
