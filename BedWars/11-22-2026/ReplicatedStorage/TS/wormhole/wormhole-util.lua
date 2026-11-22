-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local OverpoweredGameBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "overpowered", "overpowered-game-balance").OverpoweredGameBalance
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "golem-boss", "golem-boss-constants")
local GOLEM_BUFF_TYPES, TITAN_BLESSING_RECALL_REDUCTION = v1.GOLEM_BUFF_TYPES, v1.TITAN_BLESSING_RECALL_REDUCTION
local getCurrentQueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-util").getCurrentQueueType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local t1 = {
    WORMHOLE_CHANNEL_TIME = 6,
    WORMHOLE_STUDS_FROM_CAST = 2,
    WORMHOLE_COOLDOWN = 2
}
local v2 = 6 * (TITAN_BLESSING_RECALL_REDUCTION / 100)

function t1.getWormholeChannelTime(p1) -- line: 23
    -- upvalues: QueueType (copy), OverpoweredGameBalance (copy), GOLEM_BUFF_TYPES (copy), getCurrentQueueType (copy), StatusEffectUtil (copy), v2 (copy)
    if not (p1 and StatusEffectUtil:hasAnyActive(p1, GOLEM_BUFF_TYPES)) then
        if getCurrentQueueType() == QueueType.OVERPOWERED then
            return 6 * OverpoweredGameBalance.RecallTimeMultiplier
        end

        return 6
    end

    if getCurrentQueueType() == QueueType.OVERPOWERED then
        return v2 * OverpoweredGameBalance.RecallTimeMultiplier
    end

    return v2
end

function t1.getWormholeRecallEffect(p2) -- line: 40
    -- upvalues: ReplicatedStorage (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    if StatusEffectUtil:isActive(p2, StatusEffectType.TITANS_BLESSING) then
        return ReplicatedStorage.Assets.Effects.RecallTitan
    end

    if StatusEffectUtil:isActive(p2, StatusEffectType.SPIRIT_TITANS_BLESSING) then
        return ReplicatedStorage.Assets.Effects.RecallTitanSpirit
    end

    if StatusEffectUtil:isActive(p2, StatusEffectType.VOID_TITANS_BLESSING) then
        return ReplicatedStorage.Assets.Effects.RecallTitanVoid
    end

    return ReplicatedStorage.Assets.Effects.Recall
end

function t1.getWormholeSound(p3) -- line: 52
    -- upvalues: GameSound (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    if StatusEffectUtil:isActive(p3, StatusEffectType.SPIRIT_TITANS_BLESSING) then
        return GameSound.SPIRIT_TITAN_RECALL
    end

    if StatusEffectUtil:isActive(p3, StatusEffectType.VOID_TITANS_BLESSING) then
        return GameSound.VOID_TITAN_RECALL
    end

    return GameSound.WORMHOLE_TELEPORT
end

function t1.getWormholeLoopSound(p4) -- line: 61
    -- upvalues: GameSound (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    if StatusEffectUtil:isActive(p4, StatusEffectType.SPIRIT_TITANS_BLESSING) then
        return GameSound.SPIRIT_TITAN_RECALL_LOOP
    end

    if StatusEffectUtil:isActive(p4, StatusEffectType.VOID_TITANS_BLESSING) then
        return GameSound.VOID_TITAN_RECALL_LOOP
    end

    return GameSound.WORMHOLE_USE
end

return {
    WormholeUtil = t1
}
