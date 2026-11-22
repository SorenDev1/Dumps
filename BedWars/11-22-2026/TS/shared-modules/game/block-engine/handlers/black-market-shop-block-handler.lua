-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out")
local BlockEngine, PrefabBlockHandler = out.BlockEngine, out.PrefabBlockHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "BlackMarketShopBlockHandler"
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

function self.getContainedPositions(_, p3) -- line: 23
    -- upvalues: BlockEngine (copy)
    local v3 = BlockEngine:getBlockPosition(p3.Position)

    return {
        v3,
        v3 + Vector3.new(0, 0, 1)
    }
end

return {
    BlackMarketShopBlockHandler = self
}
