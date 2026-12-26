-- https://lua.expert

local ClientStatusEffectHandler = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, script.Parent, "client-status-effect-handler").ClientStatusEffectHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 8
        return "EmptyStatusEffectHandler"
    end,
    __index = ClientStatusEffectHandler
})

self.__index = self

function self.new(...) -- line: 14
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 18
    -- upvalues: ClientStatusEffectHandler (copy)
    ClientStatusEffectHandler.constructor(p1, ...)
end

function self.onApply(_, _, _) -- line: 21
end

function self.onRemove(_, _, _) -- line: 23
end

return {
    EmptyStatusEffectHandler = self
}
