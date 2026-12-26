-- https://lua.expert

local EmoteHandler = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 8
        return "BaseEmoteHandler"
    end,
    __index = EmoteHandler
})

self.__index = self

function self.new(...) -- line: 14
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 18
    -- upvalues: EmoteHandler (copy)
    EmoteHandler.constructor(p1, ...)
end

function self.onEnable(_, _, _, _) -- line: 21
end

function self.onDisable(_, _, _, _) -- line: 23
end

return {
    BaseEmoteHandler = self
}
