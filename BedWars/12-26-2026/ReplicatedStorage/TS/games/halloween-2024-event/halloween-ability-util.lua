-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitServer = src.KnitClient, src.KnitServer
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local HalloweenAbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2024-event", "halloween-ability-meta").HalloweenAbilityMeta
local HalloweenAbilityType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2024-event", "halloween-ability-type").HalloweenAbilityType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "HalloweenAbilityUtil"
    end
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 24
end

function self.getAttributeName(_, p3) -- line: 26
    return "HalloweenAbility_" .. p3
end

function self.getAbilityStacks(p4, p5, p6) -- line: 29
    local Attribute = p5:GetAttribute(p4:getAttributeName(p6))

    if Attribute == nil then
        Attribute = 0
    end

    return Attribute
end

function self.getActiveAbilities(p7, p8) -- line: 37
    -- upvalues: v1 (copy), HalloweenAbilityType (copy)
    local t4 = {}

    for _, v4 in v1.values(HalloweenAbilityType) do
        local Attribute = p8:GetAttribute(p7:getAttributeName(v4))

        if Attribute ~= 0 and Attribute == Attribute and Attribute ~= "" and Attribute then
            table.insert(t4, v4)
        end
    end

    return t4
end

function self.isActive(p9, p10, p11) -- line: 47
    return p10:GetAttribute(p9:getAttributeName(p11)) ~= nil
end

function self.getAbilityPoolByKitAndTier(_, p13, p14, p15) -- line: 50
    -- upvalues: v1 (copy), BedwarsKit (copy), HalloweenAbilityMeta (copy), self (copy)
    local v5 = v1.entries(HalloweenAbilityMeta)

    local function v6(p16) -- line: 52
        -- upvalues: p13 (copy), p14 (copy), p15 (copy), BedwarsKit (copy), self (copy)
        local v7 = p16[1]
        local v8 = p16[2]

        if v8.disabled then
            return false
        end

        local v9 = (v8.bedwarsKit == BedwarsKit.NONE or v8.bedwarsKit == p14) and v8.upgradeTier == p15
        local v10 = v8.unique and p13:GetAttribute(self:getAttributeName(v7))

        if v8.maxStacks ~= nil and self:getAbilityStacks(p13, v7) >= v8.maxStacks then
            return false
        end

        if not v9 then
            return v9
        end

        return not (v10 ~= 0 and v10 == v10 and v10 ~= "" and v10)
    end

    local t5 = {}
    local n1 = 0

    for v11, v12 in v5 do
        if v6(v12, v11 - 1, v5) == true then
            n1 += 1
            t5[n1] = v12
        end
    end

    local function v13(p17) -- line: 79
        return p17[1]
    end

    local v15 = table.create(#t5)

    for v16, v17 in t5 do
        local _ = v16 - 1

        v15[v16] = v17[1]
    end

    return v15
end

function self.getStarterKit(_, p19) -- line: 92
    -- upvalues: HalloweenAbilityType (copy), self (copy)
    local v18 = self:getActiveAbilities(p19)

    local function v19(p20) -- line: 94
        -- upvalues: HalloweenAbilityType (copy)
        if p20 == HalloweenAbilityType.DEATH_ADDER_STARTER or p20 == HalloweenAbilityType.SILAS_STARTER or p20 == HalloweenAbilityType.KAIDA_STARTER then
            return true
        end

        return p20 == HalloweenAbilityType.NAZAR_STARTER
    end

    local t6 = {}
    local n2 = 0

    for v20, v21 in v18 do
        local _ = v20 - 1

        if (v21 == HalloweenAbilityType.DEATH_ADDER_STARTER or v21 == HalloweenAbilityType.SILAS_STARTER or v21 == HalloweenAbilityType.KAIDA_STARTER or v21 == HalloweenAbilityType.NAZAR_STARTER) == true then
            n2 += 1
            t6[n2] = v21
        end
    end

    if #t6 > 0 then
        local v22 = t6[1]

        for v23, v24 in self.halloweenStarterAbilityMap do
            if v24 == v22 then
                return v23
            end
        end
    end

    return nil
end

function self.matchIsHalloweenEvent(_) -- line: 118
    -- upvalues: KnitClient (copy), KnitServer (copy), RunService (copy), QueueType (copy)
    if RunService:IsServer() then
        if KnitServer.Services.MatchService:getQueueType() == QueueType.HALLOWEEN_2024_EVENT or KnitServer.Services.MatchService:getQueueType() == QueueType.HALLOWEEN_EVENT then
            return true
        end

        return KnitServer.Services.MatchService:getQueueType() == QueueType.HALLOWEEN_2025_EVENT_PVE
    end

    if KnitClient.Controllers.MatchController:getQueueType() == QueueType.HALLOWEEN_2024_EVENT or KnitClient.Controllers.MatchController:getQueueType() == QueueType.HALLOWEEN_EVENT then
        return true
    end

    return KnitServer.Services.MatchService:getQueueType() == QueueType.HALLOWEEN_2025_EVENT_PVE
end

self.halloweenStarterAbilityMap = {
    [BedwarsKit.SORCERER] = HalloweenAbilityType.DEATH_ADDER_STARTER,
    [BedwarsKit.REBELLION_LEADER] = HalloweenAbilityType.SILAS_STARTER,
    [BedwarsKit.SUMMONER] = HalloweenAbilityType.KAIDA_STARTER,
    [BedwarsKit.NAZAR] = HalloweenAbilityType.NAZAR_STARTER
}

return {
    HalloweenAbilityUtil = self
}
