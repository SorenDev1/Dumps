-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out")
local BlockEngine, PrefabBlockHandler = out.BlockEngine, out.PrefabBlockHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "PinataBlockHandler"
    end,
    __index = PrefabBlockHandler
})

self.__index = self

function self.new(...) -- line: 16
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 20
    -- upvalues: PrefabBlockHandler (copy)
    PrefabBlockHandler.constructor(p1, ...)
end

function self.getPlacementPositions(_, p3, _) -- line: 23
    return { p3 }
end

function self.getContainedPositions(_, p6) -- line: 26
    -- upvalues: BlockEngine (copy)
    return { (BlockEngine:getBlockPosition(p6.Position)) }
end

return {
    PinataBlockHandler = self
}
