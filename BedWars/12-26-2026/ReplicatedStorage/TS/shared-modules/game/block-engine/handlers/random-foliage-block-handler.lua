-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local PrefabBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").PrefabBlockHandler
local RandomUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").RandomUtil
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "RandomFoliageBlockHandler"
    end,
    __index = PrefabBlockHandler
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3, p4, p5) -- line: 21
    -- upvalues: PrefabBlockHandler (copy)
    PrefabBlockHandler.constructor(p1, p2, p3, p4, nil)
    p1.blockOptions = p5
end

function self.createNewInstance(p6, _) -- line: 25
    -- upvalues: default (copy), RandomUtil (copy), ReplicatedStorage (copy)
    local v3 = RandomUtil.fromList(unpack(p6.blockOptions))
    local v4 = ReplicatedStorage.Assets.Blocks:WaitForChild(v3, 5)

    if v4 ~= nil then
        v4 = v4:WaitForChild("Root", 5)
    end

    if v4 then
        local clone = v4:Clone()

        clone.Name = p6:getBlockType()

        return clone
    end

    default.Warn("[RandomFoliageBlockHandler] Timed out waiting for " .. v3 .. ".Root; using fallback part")

    local Part = Instance.new("Part")

    Part.Name = p6:getBlockType()

    return Part
end

function self.place(p8, p9, p10, _) -- line: 43
    -- upvalues: PrefabBlockHandler (copy)
    return (PrefabBlockHandler.place(p8, p9, p10, {
        yRot = math.random() * 2 * 3.141592653589793
    }))
end

return {
    RandomFoliageBlockHandler = self
}
