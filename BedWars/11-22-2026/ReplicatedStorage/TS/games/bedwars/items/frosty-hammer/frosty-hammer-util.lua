-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local FrostyHammerBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "frosty-hammer-balance").FrostyHammerBalance
local FrostyHammerUpgrade = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "frosty-hammer", "frosty-hammer-upgrades").FrostyHammerUpgrade
local t1 = {}

function t1.getUpgradesFromHammer(p1) -- line: 10
    -- upvalues: v1 (copy), FrostyHammerUpgrade (copy)
    local t2 = {}

    for _, v2 in v1.values(FrostyHammerUpgrade) do
        local Attribute = p1:GetAttribute(v2)

        if Attribute == nil then
            Attribute = 0
        end

        t2[v2] = Attribute
    end

    return t2
end

function t1.setUpgradesForHammer(p2, p3) -- line: 23
    -- upvalues: MapUtil (copy)
    for _, v3 in MapUtil.keys(p3) do
        p2:SetAttribute(v3, p3[v3])
    end
end

function t1.getAttackSpeed(p4) -- line: 29
    -- upvalues: FrostyHammerBalance (copy)
    if p4 == 1 then
        return FrostyHammerBalance.ATTACK_SPEED_LV1
    end

    if p4 == 2 then
        return FrostyHammerBalance.ATTACK_SPEED_LV2
    end

    if p4 == 3 then
        return FrostyHammerBalance.ATTACK_SPEED_LV3
    end

    return FrostyHammerBalance.DEFAULT_ATTACK_SPEED
end

function t1.getAttackDamage(p5) -- line: 44
    -- upvalues: FrostyHammerBalance (copy)
    if p5 == 1 then
        return FrostyHammerBalance.DAMAGE_LV1
    end

    if p5 == 2 then
        return FrostyHammerBalance.DAMAGE_LV2
    end

    if p5 == 3 then
        return FrostyHammerBalance.DAMAGE_LV3
    end

    return 23
end

function t1.getShield(p6) -- line: 59
    -- upvalues: FrostyHammerBalance (copy)
    if p6 == 1 then
        return FrostyHammerBalance.SHIELD_LV1
    end

    if p6 == 2 then
        return FrostyHammerBalance.SHIELD_LV2
    end

    if p6 == 3 then
        return FrostyHammerBalance.SHIELD_LV3
    end

    return 0
end

return {
    FrostyHammerUtil = t1
}
