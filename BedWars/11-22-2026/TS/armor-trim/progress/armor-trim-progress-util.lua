-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local WeeklyEventMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "weekly-event", "weekly-event-meta").WeeklyEventMeta
local WeeklyTimedEvent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "weekly-event", "weekly-timed-event").WeeklyTimedEvent
local ArmorTrimEffectRank = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-rank").ArmorTrimEffectRank
local v2 = nil
local t1 = {}

function t1.getTierProgress(p1) -- line: 16
    return math.pow(p1, 0.5) / 52.5
end

function t1.getXpAtTier(p2) -- line: 20
    return (math.pow(52.5 * p2, 2))
end

local getMaxTier

function t1.getTier(p3) -- line: 34
    -- upvalues: getMaxTier (ref)
    return (math.min(getMaxTier(), (math.floor(math.pow(p3, 0.5) / 52.5))))
end

function t1.isMaxTier(p4) -- line: 44
    -- upvalues: getMaxTier (ref)
    return math.min(getMaxTier(), (math.floor(math.pow(p4, 0.5) / 52.5))) >= getMaxTier()
end

local T5 = ArmorTrimEffectRank.T5

t1.NEXT_ARMOR_TRIM_TIER_UNLOCK = T5

function t1.isNextArmorTrimUnlockable(p5) -- line: 56
    -- upvalues: getMaxTier (ref), T5 (copy)
    return math.min(getMaxTier(), (math.floor(math.pow(p5, 0.5) / 52.5))) >= T5
end

function getMaxTier() -- line: 65
    -- upvalues: v1 (copy), ArmorTrimEffectRank (copy), v2 (ref)
    local v13 = v2 ~= 0

    v13 = v13 and v2 == v2 and v2

    if not v13 then
        v2 = #v1.keys(ArmorTrimEffectRank) - 1
    end

    return v2
end

t1.getMaxTier = getMaxTier

function t1.getArmorTrimXpPotential(p6, p7) -- line: 72
    return (math.clamp(p6 + p7, 0, 44100))
end

function t1.isDoubleExp() -- line: 77
    -- upvalues: WeeklyEventMeta (copy), WeeklyTimedEvent (copy)
    local v16 = WeeklyEventMeta[WeeklyTimedEvent.ARMOR_TRIM_BOOST]
    local endTime = v16.endTime

    if endTime == 0 or endTime ~= endTime then
        endTime = false
    end

    local v17 = not not endTime

    if not v17 then
        return v17
    end

    local startTime = v16.startTime

    if startTime == 0 or startTime ~= startTime then
        startTime = false
    end

    local v18 = not not startTime

    if not v18 then
        return v18
    end

    if os.time() < v16.endTime then
        return os.time() > v16.startTime
    end

    return false
end

return {
    ArmorTrimProgressUtil = t1
}
