-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local SummonerKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "summoner", "summoner-kit-balance").SummonerKitBalance
local t1 = {
    ItemType.SUMMONER_CLAW_1,
    ItemType.SUMMONER_CLAW_2,
    ItemType.SUMMONER_CLAW_3,
    ItemType.SUMMONER_CLAW_4
}
local summoner_getTotalCastTimeRequired

local function summoner_getSpellTierFromCastTime(p1, p2) -- line: 7
    -- upvalues: summoner_getTotalCastTimeRequired (ref)
    local v1 = if p2 == nil then summoner_getTotalCastTimeRequired else p2

    if p1 < v1(1) then
        return 1
    end

    if p1 < v1(2) then
        return 2
    end

    if p1 < v1(3) then
        return 3
    end

    if p1 < v1(4) then
    end

    return 4
end

function summoner_getTotalCastTimeRequired(p3) -- line: 25
    -- upvalues: SummonerKitBalance (copy)
    if p3 == 1 then
        return SummonerKitBalance.SPELL_TIER_1_DATA.castTime
    end

    if p3 == 2 then
        return SummonerKitBalance.SPELL_TIER_1_DATA.castTime + SummonerKitBalance.SPELL_TIER_2_DATA.castTime
    end

    if p3 == 3 then
        return SummonerKitBalance.SPELL_TIER_1_DATA.castTime + SummonerKitBalance.SPELL_TIER_2_DATA.castTime + SummonerKitBalance.SPELL_TIER_3_DATA.castTime
    end

    if p3 == 4 then
        return SummonerKitBalance.SPELL_TIER_1_DATA.castTime + SummonerKitBalance.SPELL_TIER_2_DATA.castTime + SummonerKitBalance.SPELL_TIER_3_DATA.castTime + SummonerKitBalance.SPELL_TIER_4_DATA.castTime
    end

    return 0
end

local function summoner_getSpellRadius(p4, p5, p6) -- line: 40
    -- upvalues: SummonerKitBalance (copy)
    local v2 = if p5 > 0 then math.clamp(p4 / p5, 0, 1) else 1

    return SummonerKitBalance.CIRCLE_MIN_RADIUS + (p6 - SummonerKitBalance.CIRCLE_MIN_RADIUS) * v2
end

local function summoner_getPlayerSpellLevel(p7) -- line: 44
    return p7:GetAttribute("Summoner_SpellLevel")
end

local function summoner_getProgressToNextSpellLevel(p8) -- line: 47
    return p8:GetAttribute("Summoner_LevelUpProgress")
end

local function summoner_getPlayerSpellData(p9) -- line: 50
    -- upvalues: SummonerKitBalance (copy)
    local Summoner_SpellLevel = p9:GetAttribute("Summoner_SpellLevel")

    if Summoner_SpellLevel == nil then
        Summoner_SpellLevel = 1
    end

    if Summoner_SpellLevel ~= 1 then
        if Summoner_SpellLevel == 2 then
            return SummonerKitBalance.SPELL_TIER_2_DATA
        end

        if Summoner_SpellLevel == 3 then
            return SummonerKitBalance.SPELL_TIER_3_DATA
        end

        if Summoner_SpellLevel == 4 then
            return SummonerKitBalance.SPELL_TIER_4_DATA
        end
    end

    return SummonerKitBalance.SPELL_TIER_1_DATA
end

local function summoner_getClawData(p10) -- line: 72
    -- upvalues: ItemType (copy), SummonerKitBalance (copy)
    if p10 == ItemType.SUMMONER_CLAW_1 then
        return SummonerKitBalance.CLAW_TIER_1_DATA
    end

    if p10 == ItemType.SUMMONER_CLAW_2 then
        return SummonerKitBalance.CLAW_TIER_2_DATA
    end

    if p10 == ItemType.SUMMONER_CLAW_3 then
        return SummonerKitBalance.CLAW_TIER_3_DATA
    end

    if p10 == ItemType.SUMMONER_CLAW_4 then
        return SummonerKitBalance.CLAW_TIER_4_DATA
    end

    return SummonerKitBalance.CLAW_TIER_1_DATA
end

local function summoner_getPlayerClawLevel(p11) -- line: 89
    return p11:GetAttribute("Summoner_ClawLevel")
end

local function summoner_isItemClaw(p12) -- line: 92
    -- upvalues: ItemType (copy)
    if p12 == ItemType.SUMMONER_CLAW_1 or p12 == ItemType.SUMMONER_CLAW_2 or p12 == ItemType.SUMMONER_CLAW_3 then
        return true
    end

    return p12 == ItemType.SUMMONER_CLAW_4
end

local function summoner_getClawForLevel(p13) -- line: 107
    -- upvalues: ItemType (copy)
    if p13 == 1 then
        return ItemType.SUMMONER_CLAW_1
    end

    if p13 == 2 then
        return ItemType.SUMMONER_CLAW_2
    end

    if p13 == 3 then
        return ItemType.SUMMONER_CLAW_3
    end

    if p13 == 4 then
        return ItemType.SUMMONER_CLAW_4
    end

    return ItemType.SUMMONER_CLAW_1
end

return {
    summoner_getSpellTierFromCastTime = summoner_getSpellTierFromCastTime,
    summoner_getTotalCastTimeRequired = summoner_getTotalCastTimeRequired,
    summoner_getSpellRadius = summoner_getSpellRadius,
    summoner_getPlayerSpellLevel = summoner_getPlayerSpellLevel,
    summoner_getProgressToNextSpellLevel = summoner_getProgressToNextSpellLevel,
    summoner_getPlayerSpellData = summoner_getPlayerSpellData,
    summoner_getClawData = summoner_getClawData,
    summoner_getPlayerClawLevel = summoner_getPlayerClawLevel,
    summoner_isItemClaw = summoner_isItemClaw,
    summoner_getClawForLevel = summoner_getClawForLevel,
    SUMMONER_CLAWS = t1
}
