-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local GreedyBlockHandler = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").GreedyBlockHandler
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local TeamColorHex = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "team", "team-color-hex").TeamColorHex
local t2 = {
    TeamColorHex.orange,
    TeamColorHex.purple,
    TeamColorHex.lightBlue,
    TeamColorHex.yellow,
    TeamColorHex.green,
    TeamColorHex.pink
}
local t1 = {}

t1[7] = BrickColor.DarkGray().Color
t1[8] = BrickColor.Gray().Color
t2[9] = TeamColorHex.cyan
t2[10] = TeamColorHex.purple
t2[11] = TeamColorHex.lightBlue
t1[12] = Color3.fromRGB(139, 69, 19)
t2[13] = TeamColorHex.green
t2[14] = TeamColorHex.red
t1[15] = Color3.fromRGB(45, 45, 45)

local function v1(p1, p2) -- line: 40
    -- upvalues: ColorUtil (copy), t1 (copy)
    t1[p2] = ColorUtil.hexColor(p1)
end

for v3, v4 in t2 do
    t1[v3] = ColorUtil.hexColor(v4)
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 52
        return "GlassBlockHandler"
    end,
    __index = GreedyBlockHandler
})

self.__index = self

function self.new(...) -- line: 58
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p3, ...) -- line: 62
    -- upvalues: GreedyBlockHandler (copy)
    GreedyBlockHandler.constructor(p3, ...)
end

function self.checkCulling(_) -- line: 65
end

function self.createNewInstance(p5, p6) -- line: 67
    -- upvalues: make (copy), BLOCK_SIZE (copy), t1 (copy)
    local v7 = Color3.fromRGB(161, 161, 163)

    if t1[p6] ~= nil then
        v7 = t1[p6]
    end

    return (make("Part", {
        Anchored = true,
        CanCollide = true,
        CastShadow = false,
        Name = p5:getBlockType(),
        Size = Vector3.new(BLOCK_SIZE, BLOCK_SIZE, BLOCK_SIZE),
        Material = Enum.Material.Glass,
        Transparency = p6 == 15 and 0.35 or 0.25,
        Color = v7
    }))
end

return {
    GlassBlockHandler = self
}
