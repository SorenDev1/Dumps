-- https://lua.expert

local GreedyBlockHandler = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").GreedyBlockHandler

local function getBlockRotationNormalsList() -- line: 4
    return {
        Enum.NormalId.Top,
        Enum.NormalId.Bottom,
        Enum.NormalId.Front,
        Enum.NormalId.Back,
        Enum.NormalId.Left,
        Enum.NormalId.Right
    }
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "RotatableGreedyBlockHandler"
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

function self.placeAtCFrame(p2, p3, p4, p5) -- line: 24
    -- upvalues: GreedyBlockHandler (copy), getBlockRotationNormalsList (copy)
    local v3 = getBlockRotationNormalsList()[p5 % 6 + 1]
    local v4 = CFrame.lookAt(Vector3.new(0, 0, 0), Vector3.FromNormalId(v3))
    local v5 = CFrame.new(p4.Position) * v4 * CFrame.Angles(-1.5707963267948966, 0, 0)

    GreedyBlockHandler.placeAtCFrame(p2, p3, v5, p5)
end

return {
    getBlockRotationNormalsList = getBlockRotationNormalsList,
    RotatableGreedyBlockHandler = self
}
