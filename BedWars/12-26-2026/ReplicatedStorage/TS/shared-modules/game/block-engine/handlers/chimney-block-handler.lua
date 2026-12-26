-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out")
local BlockEngine, PrefabBlockHandler = out.BlockEngine, out.PrefabBlockHandler
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "ChimneyBlockHandler"
    end,
    __index = PrefabBlockHandler
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 22
    -- upvalues: PrefabBlockHandler (copy)
    PrefabBlockHandler.constructor(p1, ...)
end

function self.createNewInstance(p2, p3) -- line: 25
    -- upvalues: PrefabBlockHandler (copy)
    return (PrefabBlockHandler.createNewInstance(p2, p3))
end

function self.getContainedPositions(_, p5) -- line: 29
    -- upvalues: BlockEngine (copy)
    return { (BlockEngine:getBlockPosition(p5.Position)) }
end

function self.getBlockMeta(_) -- line: 33
    -- upvalues: getItemMeta (copy), ItemType (copy)
    return getItemMeta(ItemType.SANTA_CHIMNEY).block
end

return {
    ChimneyBlockHandler = self
}
