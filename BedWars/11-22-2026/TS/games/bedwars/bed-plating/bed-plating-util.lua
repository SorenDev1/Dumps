-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local RankUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-util").RankUtil
local SharedSyncEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-sync-events").SharedSyncEvents
local t1 = {
    BED_INVULNERABILITY_DURATION = 0,
    BED_PLATING_DURATION = 300,
    BED_PLATING_AMOUNT = 20,
    PLATING_STAGES = 4,
    HEALTH_PER_PLATE_STAGE = 5,
    DIAMOND_REWARD = 3
}
local hasBedPlating

function t1.setupBedPlating() -- line: 30
    -- upvalues: BlockEngine (copy), SyncEventPriority (copy), ItemType (copy), SharedSyncEvents (copy), hasBedPlating (ref)
    BlockEngine:getBlockDamageHook():setPriority(SyncEventPriority.MONITOR + 100):connect(function(p1) -- line: 31
        -- upvalues: BlockEngine (copy), ItemType (copy), SharedSyncEvents (copy), hasBedPlating (ref)
        local blockRef = p1.blockRef
        local v1 = BlockEngine:getStore():getBlockAt(blockRef.blockPosition)
        local v2 = BlockEngine:getStore():getBlockData(blockRef.blockPosition)

        if not v1 or not v2 or v1.Name ~= ItemType.BED or not hasBedPlating(v1) then
            return nil
        end

        local BedPlatingTotal = v1:GetAttribute("BedPlatingTotal")
        local BedPlatingAmount, v3

        if BedPlatingTotal == 0 then
            v3 = true
        elseif BedPlatingTotal == BedPlatingTotal and BedPlatingTotal then
            BedPlatingAmount = v1:GetAttribute("BedPlatingAmount")

            if BedPlatingAmount == nil then
                BedPlatingAmount = BedPlatingTotal
            end

            v3 = false
        else
            v3 = true
        end

        if v3 then
            return nil
        end

        local v4 = BedPlatingAmount - p1.damage
        local v5 = v4 <= 0

        v1:SetAttribute("BedPlatingAmount", (math.max(0, v4)))

        if v5 then
            SharedSyncEvents.BedPlatingDestroyed:fire(p1.player, v1, v2, 3)
        end

        p1.damage = 0
    end)
end

function t1.getBedInvulnDuration(p2) -- line: 67
    -- upvalues: getQueueMeta (copy), t1 (copy)
    local bedInvulnerabilityDuration = getQueueMeta(p2).bedInvulnerabilityDuration

    if bedInvulnerabilityDuration == nil then
        bedInvulnerabilityDuration = t1.BED_INVULNERABILITY_DURATION
    end

    return bedInvulnerabilityDuration
end

function t1.getBedPlatingDuration(p3) -- line: 75
    -- upvalues: QueueType (copy), RankUtil (copy), t1 (copy)
    local BED_PLATING_DURATION = t1.BED_PLATING_DURATION
    local v6 = p3 == RankUtil.activeRankMeta.queueType

    if v6 or p3 == QueueType.BEDWARS_5v5 then
        v6 = true
    end

    if v6 or p3 == QueueType.BEDWARS_20v20_LB then
        v6 = true
    end

    if v6 or p3 == QueueType.BEDWARS_20v20 then
        v6 = true
    end

    if v6 or p3 == QueueType.BEDWARS_16v16 then
        return 360
    end

    local v7 = p3 == QueueType.BEDWARS_TO1 or v6

    if v7 or p3 == QueueType.BEDWARS_TO2 then
        v7 = true
    end

    if v7 or p3 == QueueType.BLITZ_RANKED_TO2 then
        return 120
    end

    local v8 = p3 == QueueType.BEDWARS_DISASTERS_TO4 or v7

    if v8 or p3 == QueueType.BEDWARS_VOICE_CHAT then
        v8 = true
    end

    if v8 or p3 == QueueType.BEDWARS_LUCKY_BLOCK_TO2 then
        v8 = true
    end

    if v8 or p3 == QueueType.BEDWARS_LUCKY_BLOCK then
        v8 = true
    end

    if v8 or p3 == QueueType.BEDWARS_TO4 then
        return 240
    end

    if p3 == QueueType.ROYALE or p3 == QueueType.LB_ONEBLOCK then
        return 120
    end

    return BED_PLATING_DURATION
end

function hasBedPlating(p4) -- line: 133
    local BedPlating = p4:GetAttribute("BedPlating")

    if BedPlating == nil then
        BedPlating = false
    end

    return BedPlating
end

t1.hasBedPlating = hasBedPlating

local t2 = {}
local self = setmetatable({}, {
    __index = t2
})

self.BED_PLATING_ACTIVE = "bed_plating_active"
t2.bed_plating_active = "BED_PLATING_ACTIVE"
self.BED_ALIVE = "bed_alive"
t2.bed_alive = "BED_ALIVE"
self.BED_BROKEN = "bed_broken"
t2.bed_broken = "BED_BROKEN"
t1.BedStatus = self

return {
    BedPlatingUtil = t1
}
