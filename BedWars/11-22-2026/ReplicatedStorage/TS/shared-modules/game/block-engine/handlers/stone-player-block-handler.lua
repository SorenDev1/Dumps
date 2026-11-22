-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local GreedyBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").GreedyBlockHandler
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "StonePlayerBlockHandler"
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

function self.checkCulling(_) -- line: 23
end

function self.createNewInstance(p3, _) -- line: 25
    -- upvalues: make (copy), BLOCK_SIZE (copy)
    local v3 = Color3.fromRGB(161, 161, 163)

    return (make("Part", {
        Anchored = true,
        CanCollide = false,
        Transparency = 1,
        CastShadow = false,
        Name = p3:getBlockType(),
        Size = Vector3.new(BLOCK_SIZE, BLOCK_SIZE, BLOCK_SIZE),
        Material = Enum.Material.Glass,
        Color = v3
    }))
end

return {
    StonePlayerBlockHandler = self
}
