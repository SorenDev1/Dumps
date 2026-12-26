-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {}

function t1.getTargetCharacter(p1) -- line: 9
    if p1:IsA("Player") then
        return p1.Character
    end

    return p1
end

t1.UPGRADE_REQUIREMENT = { 2, 2, 3, 4 }
t1.UPGRADE_REWARD = {
    {
        amount = 50,
        itemType = ItemType.IRON
    },
    {
        amount = 2,
        itemType = ItemType.EMERALD
    },
    {
        amount = 4,
        itemType = ItemType.EMERALD
    },
    {
        amount = 8,
        itemType = ItemType.EMERALD
    }
}
t1.baseDamageAmp = 0.1
t1.upgradedDamageAmp = 0.2
t1.damageReduction = 0.1
t1.speedBoost = 1.15

function t1.getBountyHunterLevel(p2) -- line: 37
    local BountyHunterLevel = p2:GetAttribute("BountyHunterLevel")

    if BountyHunterLevel == nil then
        BountyHunterLevel = 0
    end

    return BountyHunterLevel
end

function t1.getRequirementToNextLevel(p3) -- line: 45
    -- upvalues: t1 (copy)
    local BountyHunterLevel = p3:GetAttribute("BountyHunterLevel")

    if BountyHunterLevel == nil then
        BountyHunterLevel = 0
    end

    if #t1.UPGRADE_REQUIREMENT <= BountyHunterLevel then
        return -1
    end

    return t1.UPGRADE_REQUIREMENT[BountyHunterLevel + 1]
end

function t1.isBountyHunterAbility(p4) -- line: 53
    -- upvalues: AbilityId (copy)
    if p4 == AbilityId.BOUNTY_HUNTER_1 or p4 == AbilityId.BOUNTY_HUNTER_2 or p4 == AbilityId.BOUNTY_HUNTER_3 then
        return true
    end

    return p4 == AbilityId.BOUNTY_HUNTER_4
end

return {
    BountyHunterUtil = t1
}
