-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local getBedTeamUpgradeDefinition = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bed-team-upgrade", "bed-team-upgrade-util").getBedTeamUpgradeDefinition
local getTeamUpgradeDefinition = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "team-upgrade", "team-upgrade-meta").getTeamUpgradeDefinition
local TeamUpgrade = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "team-upgrade", "team-upgrade-type").TeamUpgrade
local DIAMOND = ItemType.DIAMOND
local t1 = {
    TEAM_UPGRADE_RESOURCE = DIAMOND,
    MAX_UPGRADE_TIER = 3,
    ENCHANT_TABLE_COST = 8,
    TARGET_END_COOLDOWN = 0.3,
    BASE_COOLDOWN = 0.9,
    BASE_MAX_STACK_SIZE = 100
}

t1.IRON_DROPS_PER_EMERALD = 20 / t1.TARGET_END_COOLDOWN
t1.OutOfRangeSplitConfig = {
    RESOURCE_SPLIT_RATIOS = {
        [ItemType.IRON] = {
            splitRatio = 0.2
        },
        [ItemType.EMERALD] = {
            splitRatio = 0.25
        }
    }
}

local getPlayerResourceAmount, getTeamResourceAmount

function t1.hasEnoughForTeamUpgrade(p1, p2, p3, p4) -- line: 41
    -- upvalues: getTeamUpgradeDefinition (copy), getPlayerResourceAmount (ref), getTeamResourceAmount (ref)
    local v1 = getTeamUpgradeDefinition(p2)

    if v1 ~= nil then
        v1 = v1.tiers[p3].cost
    end

    if v1 == 0 or v1 ~= v1 or not v1 then
        return false
    end

    local v2 = getPlayerResourceAmount(p1)
    local v3 = getTeamResourceAmount(p1)

    if not p4 then
        return v1 <= v2
    end

    return v1 <= v2 + v3
end

function t1.hasEnoughForBedTeamUpgrade(p5, p6, p7) -- line: 59
    -- upvalues: getBedTeamUpgradeDefinition (copy), getPlayerResourceAmount (ref), getTeamResourceAmount (ref)
    local cost = getBedTeamUpgradeDefinition(p6).cost

    if cost == 0 or cost ~= cost or not cost then
        return false
    end

    local v4 = getPlayerResourceAmount(p5)
    local v5 = getTeamResourceAmount(p5)

    if not p7 then
        return cost <= v4
    end

    return cost <= v4 + v5
end

function getPlayerResourceAmount(p8) -- line: 74
    -- upvalues: DIAMOND (copy)
    local items = p8.inventory.items

    local function v6(p9) -- line: 76
        -- upvalues: DIAMOND (copy)
        return p9.itemType == DIAMOND
    end

    local v7

    for v8, v9 in items do
        local _ = v8 - 1

        if v9.itemType == DIAMOND == true then
            v7 = v9
            break
        end

        v7 = nil
    end

    if v7 ~= nil then
        v7 = v7.amount
    end

    if v7 == nil then
        v7 = 0
    end

    return v7
end

t1.getPlayerResourceAmount = getPlayerResourceAmount

function getTeamResourceAmount(p10) -- line: 100
    -- upvalues: DIAMOND (copy)
    local observedChest = p10.observedChest

    if observedChest ~= nil then
        observedChest = observedChest.items

        if observedChest ~= nil then
            local function v10(p11) -- line: 105
                -- upvalues: DIAMOND (copy)
                if p11 == "empty" then
                    return false
                end

                return p11.itemType == DIAMOND
            end

            local v11

            for v12, v13 in observedChest do
                local _ = v12 - 1

                if (v13 ~= "empty" and v13.itemType == DIAMOND) == true then
                    v11 = v13
                    break
                end

                v11 = nil
            end

            observedChest = v11
        end
    end

    if observedChest ~= nil then
        observedChest = observedChest.amount
    end

    if observedChest == nil then
        observedChest = 0
    end

    return observedChest
end

t1.getTeamResourceAmount = getTeamResourceAmount

function t1.getAdditionalMaxStackSizeFromLevel(p12, p13) -- line: 144
    return p12 * (if p13 == nil then 100 else p13)
end

local getTeamGenCDRPerTier

function t1.getTotalTeamGenCDRFromTier(p14) -- line: 158
    -- upvalues: getTeamGenCDRPerTier (ref)
    return p14 * getTeamGenCDRPerTier()
end

function getTeamGenCDRPerTier() -- line: 163
    return 0.20000000000000004
end

t1.getTeamGenCDRPerTier = getTeamGenCDRPerTier

function t1.getTeamGenTimer(p15, p16) -- line: 169
    -- upvalues: getTeamGenCDRPerTier (ref)
    local v14 = 0.9 - p15 * getTeamGenCDRPerTier()

    if not p16 then
        return v14
    end

    return math.round(v14 * 10) / 10
end

function t1.getTeamGenDiamondTimer(p17, p18, p19, p20) -- line: 176
    -- upvalues: getTeamUpgradeDefinition (copy), TeamUpgrade (copy), getTeamGenCDRPerTier (ref)
    if p18 == 0 then
        return 0
    end

    local v16 = getTeamUpgradeDefinition(TeamUpgrade.DIAMOND_GENERATOR)

    if v16 ~= nil then
        v16 = v16.tiers[p18].value
    end

    local v17, v18

    if v16 == 0 then
        v18 = true
    elseif v16 == v16 and v16 then
        v17 = if p20 ~= nil then v16 * p20 else v16
        v18 = false
    else
        v18 = true
    end

    if v18 then
        return 0
    end

    local v19 = (0.9 - p17 * getTeamGenCDRPerTier()) * v17

    if p19 then
        return (math.round(v19))
    end

    return v19
end

function t1.getTeamGenEmeraldTimer(p21, p22) -- line: 196
    -- upvalues: t1 (copy), getTeamGenCDRPerTier (ref)
    if p21 ~= 3 then
        return 0
    end

    local v20 = (0.9 - p21 * getTeamGenCDRPerTier()) * t1.IRON_DROPS_PER_EMERALD

    if p22 then
        return (math.round(v20))
    end

    return v20
end

return {
    TeamUpgradeUtil = t1
}
