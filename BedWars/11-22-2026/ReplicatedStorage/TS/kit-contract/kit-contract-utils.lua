-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local RankTier = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-tier").RankTier
local KitContractEmoteDefinitions = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit-contract", "kit-contract-emote-definitions").KitContractEmoteDefinitions
local KitContractRewards = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit-contract", "kit-contract-rewards").KitContractRewards
local t1 = {
    RankTier.BRONZE,
    RankTier.SILVER,
    RankTier.GOLD,
    RankTier.PLATINUM,
    RankTier.DIAMOND,
    RankTier.EMERALD,
    RankTier.NIGHTMARE
}
local t2 = {
    ProgressColor = Color3.fromRGB(255, 238, 152)
}

local function getTierFromStatProfile(p1, p2) -- line: 21
    -- upvalues: KitContractRewards (copy), t2 (copy)
    if not p2 then
        return 0
    end

    local v2 = KitContractRewards[p1]

    if not v2 then
        return 0
    end

    local n1 = 0

    for _, v3 in v2.rewards do
        if not t2.isTierUnlocked(v3.tier, p1, p2) then
            break
        end

        n1 = v3.tier
    end

    return n1
end

t2.getTierFromStatProfile = getTierFromStatProfile

function t2.getKitMasteryTierData(p3, p4) -- line: 49
    -- upvalues: t1 (copy), getTierFromStatProfile (copy)
    local t3 = {
        currentKitContractTier = 0
    }
    local v4 = getTierFromStatProfile(p3, p4)

    t3.currentKitContractTier = v4

    local v5, v6

    if v4 == 0 then
        v5 = 0
        v6 = 1
    elseif v4 <= 1 then
        v5 = 1
        v6 = 2
    elseif v4 <= 2 then
        v5 = 2
        v6 = 3
    elseif v4 <= 4 then
        v5 = 3
        v6 = 5
    elseif v4 <= 5 then
        v5 = 4
        v6 = 6
    elseif v4 <= 7 then
        v5 = 5
        v6 = 8
    elseif v4 <= 9 then
        v5 = 6
        v6 = 10
    else
        v5 = if v4 == 10 then 7 else 0
    end

    t3.selectedKitMasteryTier = v5

    local v7 = t1[v5 - 1 + 1]

    if v7 ~= nil then
        t3.currentTierRank = v7
    end

    t3.nextTierNumber = v6

    return t3
end

function t2.isTierUnlocked(p5, p6, p7) -- line: 90
    -- upvalues: v1 (copy), KitContractRewards (copy)
    local v8 = KitContractRewards[p6]

    if v8 ~= nil then
        v8 = v8.rewards[p5 - 1 + 1]
    end

    if not v8 then
        return false
    end

    local v9 = true

    for v10, v11 in (v1.entries(v8.task)) do
        local _ = v10 - 1
        local v12 = v11[1]
        local v13 = v11[2]
        local v14 = p7[v12]

        if v14 == nil then
            v14 = 0
        end

        if not (v13 <= v14) then
            v9 = false
            break
        end
    end

    return v9
end

function t2.getNumTasksInTier(p8, p9) -- line: 123
    -- upvalues: v1 (copy), KitContractRewards (copy)
    local v15 = KitContractRewards[p9]

    if v15 ~= nil then
        v15 = v15.rewards[p8 - 1 + 1]
    end

    if not v15 then
        return 0
    end

    local v16

    v16 = function(p10) -- line: 134
        -- upvalues: v16 (ref), v1 (copy)
        local v17 = v1.entries(p10)
        local n2 = 0

        for i = 1, #v17 do
            local v19 = v17[i]
            local _ = i - 1
            local _ = v19[1]
            local v20 = v19[2]

            if type(v20) == "number" then
                n2 += 1
            end

            if type(v20) == "table" then
                n2 += v16(v20)
            end
        end

        return n2
    end

    return v16(v15.task)
end

function t2.getProgressBarPercentage(p11, p12, p13) -- line: 159
    -- upvalues: v1 (copy), KitContractRewards (copy), t2 (copy)
    local v21 = KitContractRewards[p12]

    if v21 ~= nil then
        v21 = v21.rewards
    end

    if not v21 then
        return 0
    end

    local v22 = t2.getRewardFromTier(v21, p11)
    local v23 = (table.find(v21, v22) or 0) - 1

    if v23 ~= 0 and t2.getProgressBarPercentage(v21[v23 - 1 + 1].tier, p12, p13) < 1 then
        return 0
    end

    local v24 = t2.getNumTasksInTier(v22.tier, p12)
    local v25 = v1.entries(v22.task)
    local n3 = 0

    for i = 1, #v25 do
        local v27 = v25[i]
        local _ = i - 1
        local v28 = v27[1]
        local v29 = v27[2]

        if p13[v28] ~= nil then
            local v31 = math.clamp(p13[v28] / v29, 0, 1) / v24

            if v31 == nil then
                v31 = 0
            end

            n3 += v31
        end
    end

    return n3
end

function t2.getRewardFromTier(p14, p15) -- line: 198
    for v32, v33 in p14 do
        local _ = v32 - 1

        if v33.tier == p15 == true then
            return v33
        end
    end

    return nil
end

function t2.isKitContractAvailable(p16) -- line: 215
    -- upvalues: v1 (copy), KitContractRewards (copy)
    local v34 = v1.keys(KitContractRewards)

    return table.find(v34, p16) ~= nil
end

function t2.isKitContractEmoteAvailable(p17) -- line: 224
    -- upvalues: v1 (copy), KitContractEmoteDefinitions (copy)
    local v35 = v1.keys(KitContractEmoteDefinitions)

    return table.find(v35, p17) ~= nil
end

return {
    KitContractUtils = t2
}
