-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local AchievementCategoryMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-category").AchievementCategoryMeta
local AchievementId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-id").AchievementId
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-meta")
local AchievementsMeta, AchievementTierGroups = v1.AchievementsMeta, v1.AchievementTierGroups
local AchievementRankMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-rank").AchievementRankMeta
local t1 = {
    DEFAULT_ICON = BedwarsImageId.ACHIEVEMENT_DEFAULT_ICON
}

function t1.makeStarterMap() -- line: 18
    -- upvalues: RunService (copy), AchievementId (copy)
    if RunService:IsStudio() then
        return {
            [AchievementId.GUNGAME_TOP_1] = {
                achieved = true
            },
            [AchievementId.GUNGAME_TOP_5] = {
                achieved = true
            }
        }
    end

    return {}
end

function t1.makeStarterData() -- line: 33
    return {
        achieved = false
    }
end

function t1.getMeta(p1) -- line: 40
    -- upvalues: AchievementsMeta (copy)
    return AchievementsMeta[p1]
end

function t1.getProgressString(p2, p3) -- line: 45
    -- upvalues: t1 (copy)
    local v2 = t1.getMeta(p2)

    if v2.progressString then
        return v2.progressString(p3)
    end

    return ""
end

function t1.getTrackedStatValue(p4, p5) -- line: 54
    -- upvalues: t1 (copy)
    local v3 = t1.getMeta(p4)

    if not v3.trackedStat then
        return nil
    end

    local v4 = p5[v3.trackedStat.key]
    local trackedStat = v3.trackedStat

    if trackedStat ~= nil then
        trackedStat = trackedStat.extra
    end

    local v5 = trackedStat == "gunGame"

    if v5 then
        local extra = p5.extra

        if extra ~= nil then
            extra = extra.gunGame
        end

        v5 = extra
    end

    if v5 then
        v4 = p5.extra.gunGame[v3.trackedStat.key]
    end

    local trackedStat2 = v3.trackedStat

    if trackedStat2 ~= nil then
        trackedStat2 = trackedStat2.extra
    end

    local v6 = trackedStat2 == "survival"

    if v6 then
        local extra = p5.extra

        if extra ~= nil then
            extra = extra.survival
        end

        v6 = extra
    end

    if v6 then
        v4 = p5.extra.survival[v3.trackedStat.key]
    end

    local trackedStat3 = v3.trackedStat

    if trackedStat3 ~= nil then
        trackedStat3 = trackedStat3.extra
    end

    local v7 = trackedStat3 == "halloween"

    if v7 then
        local extra = p5.extra

        if extra ~= nil then
            extra = extra.halloween
        end

        v7 = extra
    end

    if v7 then
        v4 = p5.extra.halloween[v3.trackedStat.key]
    end

    return v4
end

local function getTierGroup(p6) -- line: 112
    -- upvalues: AchievementTierGroups (copy)
    local v8

    for v9, v10 in AchievementTierGroups do
        local _ = v9 - 1

        if table.find(v10, p6) ~= nil then
            v8 = v10
        end
    end

    return v8
end

t1.getTierGroup = getTierGroup

function t1.getNextTier(p7) -- line: 129
    -- upvalues: getTierGroup (copy)
    local v11 = getTierGroup(p7)

    if not v11 then
        return nil
    end

    local v12

    if v11 ~= nil then
        v12 = -1

        for v13, v14 in v11 do
            local _ = v13 - 1

            if v14 == p7 == true then
                v12 = v13 - 1
                break
            end

            v12 = -1
        end
    else
        v12 = v11
    end

    return if not (#v11 <= v12 + 1) and v12 ~= -1 then v11[v12 + 1 + 1] else nil
end

function t1.getPrevTier(p8) -- line: 158
    -- upvalues: getTierGroup (copy)
    local v15 = getTierGroup(p8)

    if not v15 then
        return nil
    end

    local v16

    if v15 ~= nil then
        v16 = -1

        for v17, v18 in v15 do
            local _ = v17 - 1

            if v18 == p8 == true then
                v16 = v17 - 1
                break
            end

            v16 = -1
        end
    else
        v16 = v15
    end

    return if not (v16 <= 0) and v16 ~= -1 then v15[v16 - 1 + 1] else nil
end

function t1.hasUnclaimedRewards(p9, p10) -- line: 187
    -- upvalues: t1 (copy)
    local v19 = t1.getMeta(p9)

    if not p10.achieved or not v19.rewards or #v19.rewards == 0 then
        return false
    end

    return not p10.rewardsClaimed
end

function t1.countUnclaimedRewards(p11) -- line: 205
    -- upvalues: t1 (copy)
    local n1 = 0

    for v20, v21 in p11 do
        local v22 = t1.getMeta(v20)

        if v21.achieved and v22.rewards and #v22.rewards ~= 0 and not v21.rewardsClaimed then
            n1 += 1
        end
    end

    return n1
end

function t1.getCategoryMeta(p12) -- line: 220
    -- upvalues: AchievementCategoryMeta (copy)
    return AchievementCategoryMeta[p12]
end

function t1.getRankMeta(p13) -- line: 225
    -- upvalues: AchievementRankMeta (copy)
    return AchievementRankMeta[p13]
end

return {
    AchievementUtil = t1
}
