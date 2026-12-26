-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players = services.CollectionService, services.Players
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local SpiderQueenBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "spider-queen-balance").SpiderQueenBalance
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "SpiderQueenUtil"
    end
})

self.__index = self

function self.new(...) -- line: 16
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 20
end

function self.canSummonFromWeb(_, p3, p4, p5) -- line: 22
    -- upvalues: SpiderQueenBalance (copy)
    return p3:GetAttribute("PlacedByUserId") == p4.UserId and (p3:GetPivot().Position - p5).Magnitude < SpiderQueenBalance.SPIDERLING_MAX_SPAWN_RANGE
end

function self.hasNearbyWeb(_, p7) -- line: 31
    -- upvalues: CollectionService (copy), Players (copy), self (copy)
    local PlayerFromCharacter = Players:GetPlayerFromCharacter(p7)

    if PlayerFromCharacter then
        local Position = p7:GetPivot().Position

        for v3, v4 in (CollectionService:GetTagged("spider-queen-web-block")) do
            local _ = v3 - 1

            if self:canSummonFromWeb(v4, PlayerFromCharacter, Position) then
                return true
            end
        end
    end

    return false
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
