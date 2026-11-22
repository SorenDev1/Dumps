-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 8
        return "CloudEnchantUtil"
    end
})

self.__index = self

function self.new(...) -- line: 13
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 17
end

function self.isAboveVoid(_, p3, p4) -- line: 19
    -- upvalues: BlockEngine (copy), Players (copy)
    local v3 = if p4 == nil then 400 else p4

    if not Players:GetPlayerFromCharacter(p3) then
        return false
    end

    local v4 = RaycastParams.new()
    local PrimaryPart = p3.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart.Position
    end

    if not PrimaryPart then
        return false
    end

    v4.CollisionGroup = "Blocks"
    v4.FilterType = Enum.RaycastFilterType.Exclude

    local Players2 = Players:GetPlayers()

    local function v5(p5) -- line: 39
        return p5.Character
    end

    local t4 = {}
    local n1 = 0

    for v6, player in Players2 do
        local _ = v6 - 1
        local Character = player.Character

        if Character ~= nil then
            n1 += 1
            t4[n1] = Character
        end
    end

    v4.FilterDescendantsInstances = t4

    return not BlockEngine:serverRaycast(PrimaryPart, Vector3.new(0, -v3, 0), v4)
end

self.CLOUD_SPEED_MULT = 1.1
self.CLOUD_MAX_ENERGY = 60

return {
    CloudEnchantUtil = self
}
