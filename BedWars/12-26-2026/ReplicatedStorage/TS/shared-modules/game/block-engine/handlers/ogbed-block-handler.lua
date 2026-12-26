-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out")
local BlockEngine, PrefabBlockHandler = out.BlockEngine, out.PrefabBlockHandler
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "OgBedBlockHandler"
    end,
    __index = PrefabBlockHandler
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 21
    -- upvalues: PrefabBlockHandler (copy)
    PrefabBlockHandler.constructor(p1, ...)
end

function self.place(p2, p3, p4) -- line: 24
    -- upvalues: PrefabBlockHandler (copy), ColorUtil (copy)
    local v3 = PrefabBlockHandler.place(p2, p3, p4)

    v3:FindFirstChild("Bed").Color = ColorUtil.hexColor(p4)

    return v3
end

function self.getContainedPositions(_, p6) -- line: 30
    -- upvalues: BlockEngine (copy)
    local v4 = BlockEngine:getBlockPosition(p6.Position)

    return {
        v4,
        v4 + Vector3.new(0, 0, 1)
    }
end

return {
    OgBedBlockHandler = self
}
