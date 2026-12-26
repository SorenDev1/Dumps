-- https://lua.expert

local RunService = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 7
        return "HalloweenLevelConfig"
    end
})

self.__index = self

function self.new(...) -- line: 12
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 16
end

self.MAX_LEVEL = 15
self.LEVELS_PER_TIER = 5
self.EXPERIENCE_NEEDED_PER_LEVEL = RunService:IsStudio() and 50 or 100
self.EXPERIENCE_PER_CRYSTAL = 30
self.EXPERIENCE_PER_SPIDER = 10
self.EXPERIENCE_PER_GUARD = 20

return {
    HalloweenLevelConfig = self
}
