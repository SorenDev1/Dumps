-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out")
local BlockEngine, GreedyBlockHandler = out.BlockEngine, out.GreedyBlockHandler
local CollectionService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").CollectionService
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "MagicGlassHandler"
    end,
    __index = GreedyBlockHandler
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 21
    -- upvalues: GreedyBlockHandler (copy)
    GreedyBlockHandler.constructor(p1, ...)
end

function self.place(p2, p3, p4, _) -- line: 24
    -- upvalues: BlockEngine (copy), GreedyBlockHandler (copy), CollectionService (copy)
    local v3 = GreedyBlockHandler.createNewInstance(p2, p4)

    v3.CFrame = CFrame.new(BlockEngine:getWorldPosition(p3))
    v3:SetAttribute("IgnoreProjectileCollision", true)
    CollectionService:AddTag(v3, "DontBlockSwordRaycast")
    CollectionService:AddTag(v3, "DontBlockAbilityRaycast")
    CollectionService:AddTag(v3, "DontBlockProjectileRaycast")
    v3.Transparency = 0.62

    return v3
end

return {
    MagicGlassHandler = self
}
