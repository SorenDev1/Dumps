-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out")
local BlockEngine, GreedyBlockHandler = out.BlockEngine, out.GreedyBlockHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "SmokeBlockHandler"
    end,
    __index = GreedyBlockHandler
})

self.__index = self

function self.new(...) -- line: 16
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 20
    -- upvalues: GreedyBlockHandler (copy)
    GreedyBlockHandler.constructor(p1, ...)
end

function self.place(p2, p3, p4, _) -- line: 23
    -- upvalues: BlockEngine (copy), GreedyBlockHandler (copy)
    local v3 = GreedyBlockHandler.createNewInstance(p2, p4)

    v3.CanCollide = false
    v3.CFrame = CFrame.new(BlockEngine:getWorldPosition(p3))
    v3:SetAttribute("IgnoreProjectileCollision", true)

    return v3
end

function self.createFace(p6, p7, p8, p9) -- line: 30
    -- upvalues: GreedyBlockHandler (copy)
    local v4 = GreedyBlockHandler.createFace(p6, p7, p8, p9)

    if not v4 then
        return nil
    end

    v4.Color = Color3.fromRGB(63, 63, 63)

    return v4
end

function self.checkCulling(_) -- line: 38
end

return {
    SmokeBlockHandler = self
}
