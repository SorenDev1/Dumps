-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local BPRewardDisplayMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-reward", "battle-pass-reward-display-meta").BPRewardDisplayMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta
local RewardDisplayType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward", "reward-display-type").RewardDisplayType
local RewardUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward", "reward-utils").RewardUtils
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local getBattlePassMetadata = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-meta").getBattlePassMetadata
local BattlePassRewards = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-rewards").BattlePassRewards
local BattlePass = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-type").BattlePass
local t1 = {
    PAID_MULTIPLIER = 1.2,
    SOCIAL_CONNECTIONS_MULTIPLIER = 1.2,
    EXPERIENCE_BOOST_MULT = 2,
    XP_BOOST_END_TIME = 1794265200
}
local HALLOWEEN_2026 = BattlePass.HALLOWEEN_2026

t1.BATTLE_PASS_SEASON = HALLOWEEN_2026

local icon = getBattlePassMetadata(HALLOWEEN_2026).icon

t1.BATTLE_PASS_SEASON_ICON = if icon == nil then BedwarsImageId.BATTLE_ICON else icon

local paidTrackProduct = getBattlePassMetadata(HALLOWEEN_2026).paidTrackProduct

if paidTrackProduct ~= nil then
    paidTrackProduct = paidTrackProduct.productId
end

t1.BATTLE_PASS_SEASON_GAMEPASS = if paidTrackProduct == nil then 0 else paidTrackProduct
t1.BATTLE_PASS_SEASON_NUMBER = getBattlePassMetadata(HALLOWEEN_2026).seasonNumber
t1.MAX_LEVEL = getBattlePassMetadata(HALLOWEEN_2026).maxLevel

local epilogueLevels = getBattlePassMetadata(HALLOWEEN_2026).epilogueLevels

t1.EPILOGUE_LEVELS = if epilogueLevels == nil then 0 else epilogueLevels

function t1.getMetadata() -- line: 61
    -- upvalues: getBattlePassMetadata (copy), t1 (copy)
    return getBattlePassMetadata(t1.BATTLE_PASS_SEASON)
end

local getTotalExperienceForLevel

function t1.getLevelFromExperience(p1, p2) -- line: 70
    -- upvalues: getBattlePassMetadata (copy), HALLOWEEN_2026 (copy), getTotalExperienceForLevel (ref)
    local v2 = if p2 == nil then HALLOWEEN_2026 else p2
    local v3 = getBattlePassMetadata(v2)
    local n1 = 0
    local n2 = 1
    local v4 = false

    while true do
        if v4 then
            n2 += 1
        else
            v4 = true
        end

        local maxLevel, epilogueLevels = v3.maxLevel, v3.epilogueLevels

        if epilogueLevels == nil then
            epilogueLevels = 0
        end

        if not (n2 <= maxLevel + epilogueLevels) then
            return n1
        end

        if p1 < getTotalExperienceForLevel(n2, v2) then
            break
        end

        n1 += 1
    end

    return n1
end

function t1.getExperienceForLevel(p3, p4) -- line: 110
    -- upvalues: getBattlePassMetadata (copy), HALLOWEEN_2026 (copy)
    local v5 = if p4 == nil then HALLOWEEN_2026 else p4

    if p3 == 0 then
        return 0
    end

    local v6 = getBattlePassMetadata(v5)
    local experiencePerLevel = v6.experiencePerLevel

    if experiencePerLevel == nil then
        experiencePerLevel = 1300
    end

    local v7 = 2000 + p3 * experiencePerLevel
    local maxLevel = v6.maxLevel

    if maxLevel < p3 then
        local v8 = p3 - maxLevel
        local epilogueMultiplierOffset = v6.epilogueMultiplierOffset

        if epilogueMultiplierOffset == nil then
            epilogueMultiplierOffset = 0
        end

        v7 *= v8 + epilogueMultiplierOffset
    end

    return (math.ceil(v7))
end

function getTotalExperienceForLevel(p5, p6) -- line: 143
    -- upvalues: getBattlePassMetadata (copy), HALLOWEEN_2026 (copy)
    local v9 = if p6 == nil then HALLOWEEN_2026 else p6
    local n3 = 0
    local n4 = 0
    local v10 = false

    while true do
        if v10 then
            n4 += 1
        else
            v10 = true
        end

        if not (n4 <= p5) then
            break
        end

        local v11 = if v9 == nil then HALLOWEEN_2026 else v9
        local v12

        if n4 == 0 then
            v12 = 0
        else
            local v13 = getBattlePassMetadata(v11)
            local experiencePerLevel = v13.experiencePerLevel

            if experiencePerLevel == nil then
                experiencePerLevel = 1300
            end

            local v14 = 2000 + n4 * experiencePerLevel
            local maxLevel = v13.maxLevel

            if maxLevel < n4 then
                local v15 = n4 - maxLevel
                local epilogueMultiplierOffset = v13.epilogueMultiplierOffset

                if epilogueMultiplierOffset == nil then
                    epilogueMultiplierOffset = 0
                end

                v14 *= v15 + epilogueMultiplierOffset
            end

            v12 = math.ceil(v14)
        end

        n3 += v12
    end

    return n3
end

t1.getTotalExperienceForLevel = getTotalExperienceForLevel

function t1.getCurrExperienceProgression(p7, p8) -- line: 172
    -- upvalues: getTotalExperienceForLevel (ref)
    return p7 - getTotalExperienceForLevel(p8)
end

function t1.getRequiredLevelForKit(p9, p10) -- line: 176
    -- upvalues: v1 (copy), BattlePassRewards (copy)
    local v16 = v1.values(BattlePassRewards)

    for _, v17 in v16[#v16 - p10 + 1] do
        if v17.kit == p9 then
            return v17.level
        end
    end
end

function t1.getRewardThemeColor(p11) -- line: 186
    -- upvalues: BPRewardDisplayMeta (copy), EmoteMeta (copy), RewardDisplayType (copy), RewardUtils (copy), Theme (copy)
    local v18 = p11.kit ~= nil

    if not v18 then
        local comingSoon = p11.comingSoon

        if comingSoon ~= nil then
            comingSoon = comingSoon.rewardDisplayType
        end

        v18 = comingSoon == RewardDisplayType.KIT
    end

    if v18 then
        return BPRewardDisplayMeta.kit.backgroundColor
    end

    local v19 = p11.kitSkin ~= nil

    if not v19 then
        local comingSoon = p11.comingSoon

        if comingSoon ~= nil then
            comingSoon = comingSoon.rewardDisplayType
        end

        v19 = comingSoon == RewardDisplayType.KIT_SKIN
    end

    if v19 then
        return BPRewardDisplayMeta.kitSkin.backgroundColor
    end

    local v20 = p11.killEffect ~= nil

    if not v20 then
        local comingSoon = p11.comingSoon

        if comingSoon ~= nil then
            comingSoon = comingSoon.rewardDisplayType
        end

        v20 = comingSoon == RewardDisplayType.KILL_EFFECT
    end

    if v20 then
        return BPRewardDisplayMeta.killEffect.backgroundColor
    end

    local v21 = p11.lobbyGadget ~= nil

    if not v21 then
        local comingSoon = p11.comingSoon

        if comingSoon ~= nil then
            comingSoon = comingSoon.rewardDisplayType
        end

        v21 = comingSoon == RewardDisplayType.LOBBY_GADGET
    end

    if v21 then
        return BPRewardDisplayMeta.lobbyGadget.backgroundColor
    end

    local v22 = p11.emote ~= nil

    if not v22 then
        local comingSoon = p11.comingSoon

        if comingSoon ~= nil then
            comingSoon = comingSoon.rewardDisplayType
        end

        v22 = comingSoon == RewardDisplayType.EMOTE
    end

    if not v22 then
        local v23 = p11.winEffect ~= nil

        if not v23 then
            local comingSoon = p11.comingSoon

            if comingSoon ~= nil then
                comingSoon = comingSoon.rewardDisplayType
            end

            v23 = comingSoon == RewardDisplayType.WIN_EFFECT
        end

        if v23 then
            return BPRewardDisplayMeta.winEffect.backgroundColor
        end

        local v24 = p11.bedBreakEffect ~= nil

        if not v24 then
            local comingSoon = p11.comingSoon

            if comingSoon ~= nil then
                comingSoon = comingSoon.rewardDisplayType
            end

            v24 = comingSoon == RewardDisplayType.BED_BREAK_EFFECT
        end

        if v24 then
            return BPRewardDisplayMeta.bedBreakEffect.backgroundColor
        end

        return RewardUtils.getRewardColors(p11).backgroundColor or Theme.backgroundTertiary
    end

    if p11.emote then
        if EmoteMeta[p11.emote].animation then
            return BPRewardDisplayMeta.emote.backgroundColor
        end

        return Theme.backgroundTertiary
    end
end

function t1.isActiveBattlePass() -- line: 281
    -- upvalues: getBattlePassMetadata (copy), t1 (copy)
    if os.time() >= getBattlePassMetadata(t1.BATTLE_PASS_SEASON).startDate then
        return os.time() <= getBattlePassMetadata(t1.BATTLE_PASS_SEASON).endDate
    end

    return false
end

function t1.isActiveBattlePassPaid() -- line: 285
    -- upvalues: getBattlePassMetadata (copy), t1 (copy)
    return os.time() >= getBattlePassMetadata(t1.BATTLE_PASS_SEASON).startDate and os.time() <= getBattlePassMetadata(t1.BATTLE_PASS_SEASON).endDate and getBattlePassMetadata(t1.BATTLE_PASS_SEASON).paidTrackProduct ~= nil
end

return {
    BattlePassUtils = t1
}
