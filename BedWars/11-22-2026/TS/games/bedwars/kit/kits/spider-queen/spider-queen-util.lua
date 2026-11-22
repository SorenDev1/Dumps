-- https://lua.expert

local AbilityId = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 7
        return "SpiderQueenUtil"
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

self.Abilities = {
    AbilityId.SPIDER_QUEEN_SUMMON_SPIDERS,
    AbilityId.SPIDER_QUEEN_WEB_BRIDGE_FIRE,
    AbilityId.SPIDER_QUEEN_WEB_BRIDGE_CANCEL,
    AbilityId.SPIDER_QUEEN_WEB_BRIDGE_AIM
}
self.AlliedWebColor = Color3.fromRGB(255, 220, 255)
self.EnemyWebColor = Color3.fromRGB(255, 150, 150)
self.AimLineIndicatorColor = Color3.fromRGB(255, 118, 255)
self.AlliedSpiderlingColor = Color3.fromRGB(180, 128, 255)
self.EnemySpiderlingColor = Color3.fromRGB(196, 40, 28)

return {
    SpiderQueenUtil = self
}
