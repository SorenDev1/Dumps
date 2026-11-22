-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local CollectionService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").CollectionService
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local SpiritSummonerBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-summoner", "spirit-summoner-constants").SpiritSummonerBalance
local SummonedSpiritType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-summoner", "summoned-spirit-type").SummonedSpiritType
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.READY = 0
t1[0] = "READY"
self.THROWN = 1
t1[1] = "THROWN"
self.WAITING = 2
t1[2] = "WAITING"
self.TRAVELING = 3
t1[3] = "TRAVELING"
self.ACTIVE = 4
t1[4] = "ACTIVE"
self.RETURNING = 5
t1[5] = "RETURNING"

local t4 = {
    DEFAULT_SUMMONER_DATA = {
        summonTier = 1,
        targetType = nil,
        affinity = SummonedSpiritType.ATTACK
    }
}

function t4.getClosestEntity(p1, p2, p3) -- line: 35
    -- upvalues: EntityUtil (copy), SpiritSummonerBalance (copy)
    local v2 = EntityUtil:getEntitiesNearPosition(p1, SpiritSummonerBalance.DEPLOY_RADIUS, false)

    local function v3(p4) -- line: 38
        -- upvalues: p2 (copy), p3 (copy), EntityUtil (copy)
        local v4 = EntityUtil:getEntity(p4)

        if not v4 or EntityUtil:getPlayerFromEntityInstance(p4) == p2 then
            return false
        end

        if p3 == "attack" then
            local v5 = EntityUtil:getEntity(p2)

            if v5 ~= nil then
                v5 = v5:canAttack(v4)
            end

            return v5
        end

        local v6 = EntityUtil:getEntity(p2)

        if v6 ~= nil then
            v6 = v6:canAttack(v4)
        end

        return not v6
    end

    local t5 = {}
    local n1 = 0

    for v7, v8 in v2 do
        if v3(v8, v7 - 1, v2) == true then
            n1 += 1
            t5[n1] = v8
        end
    end

    local function v9(p5, p6) -- line: 72
        -- upvalues: p1 (copy)
        return (p5:GetPivot().Position - p1).Magnitude < (p6:GetPivot().Position - p1).Magnitude
    end

    table.sort(t5, v9)

    if #t5 == 0 then
        return
    end

    return t5[1]
end

function t4.getClosestItemDrop(p7) -- line: 88
    -- upvalues: CollectionService (copy), SpiritSummonerBalance (copy)
    local ItemDrop = CollectionService:GetTagged("ItemDrop")
    local t6 = {}
    local n2 = 0

    for v10, v11 in ItemDrop do
        local _ = v10 - 1
        local SpiritTargetted = v11:GetAttribute("SpiritTargetted")

        if SpiritTargetted == 0 then
            SpiritTargetted = false
        elseif SpiritTargetted ~= SpiritTargetted or SpiritTargetted == "" then
            SpiritTargetted = false
        end

        if (not SpiritTargetted and (v11:GetPivot().Position - p7).Magnitude <= SpiritSummonerBalance.DEPLOY_RADIUS) == true then
            n2 += 1
            t6[n2] = v11
        end
    end

    if #t6 == 0 then
        return nil
    end

    local function v12(p8, p9) -- line: 116
        -- upvalues: p7 (copy)
        return (p8:GetPivot().Position - p7).Magnitude < (p9:GetPivot().Position - p7).Magnitude
    end

    table.sort(t6, v12)

    return t6[1]
end

return {
    SummonedSpiritState = self,
    SpiritSummonerUtil = t4
}
