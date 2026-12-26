-- https://lua.expert

local ItemType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {
    FULL_RAGE = 1240
}
local t2 = {
    {
        rage = 0,
        item = ItemType.WOOD_SWORD
    },
    {
        rage = 80,
        item = ItemType.STONE_SWORD
    },
    {
        rage = 260,
        item = ItemType.IRON_SWORD
    },
    {
        rage = 660,
        item = ItemType.DIAMOND_SWORD
    },
    {
        rage = t1.FULL_RAGE,
        item = ItemType.RAGEBLADE
    }
}

t1.SwordProgression = t2

function t1.getSwordProgress(p1) -- line: 27
    -- upvalues: t2 (copy)
    if p1 == nil then
        return {
            prev = t2[1],
            next = t2[2]
        }
    end

    local BarbarianRageLevel = p1:GetAttribute("BarbarianRageLevel")

    if BarbarianRageLevel == nil then
        BarbarianRageLevel = 0
    end

    local v1 = t2[1]
    local n1 = 0
    local v2 = false
    local v3

    while true do
        if v2 then
            n1 += 1
        else
            v2 = true
        end

        if n1 < #t2 then
            if t2[n1 + 1].rage <= BarbarianRageLevel then
                v1 = t2[n1 + 1]
                continue
            end

            v3 = t2[n1 + 1]
        else
            v3 = nil
        end

        break
    end

    return {
        prev = v1,
        next = v3
    }
end

function t1.updateAppearance(p2, p3) -- line: 67
    -- upvalues: t1 (copy)
    local v4 = t1.FULL_RAGE <= p3

    for _, descendant in p2:GetDescendants() do
        if descendant.Name == "FullRageRed" and descendant:IsA("BasePart") then
            if v4 then
                descendant.Color = Color3.fromRGB(255, 73, 73)
            else
                descendant.Color = Color3.fromRGB(0, 0, 0)
            end
        elseif descendant.Name == "FullRageEnabled" and (descendant:IsA("ParticleEmitter") or descendant:IsA("Trail")) then
            descendant.Enabled = v4
        end
    end
end

function t1.getItemScore(p4) -- line: 78
    -- upvalues: ItemType (copy)
    if p4 == ItemType.STONE_SWORD or p4 == ItemType.STONE_GUN_BLADE or p4 == ItemType.STONE_DAO then
        return 30
    end

    if p4 == ItemType.IRON_SWORD or p4 == ItemType.IRON_GUN_BLADE or p4 == ItemType.IRON_DAO then
        return 100
    end

    if p4 == ItemType.DIAMOND_SWORD
        or p4 == ItemType.DIAMOND_GUN_BLADE
        or p4 == ItemType.DIAMOND_DAO
        or p4 == ItemType.INFERNAL_SABER
        or p4 == ItemType.HEAVENLY_SWORD
        or p4 == ItemType.ICE_SWORD then
        return 220
    end

    if p4 == ItemType.EMERALD_SWORD or p4 == ItemType.EMERALD_GUN_BLADE or p4 == ItemType.EMERALD_DAO then
        return 420
    end

    if p4 == ItemType.LEATHER_HELMET or p4 == ItemType.LEATHER_CHESTPLATE or p4 == ItemType.LEATHER_BOOTS then
        return 30
    end

    if p4 == ItemType.IRON_HELMET or p4 == ItemType.IRON_CHESTPLATE or p4 == ItemType.IRON_BOOTS then
        return 100
    end

    if p4 == ItemType.DIAMOND_HELMET or p4 == ItemType.DIAMOND_CHESTPLATE or p4 == ItemType.DIAMOND_BOOTS then
        return 220
    end

    if p4 == ItemType.EMERALD_HELMET or p4 == ItemType.EMERALD_CHESTPLATE or p4 == ItemType.EMERALD_BOOTS then
        return 400
    end

    return 1
end

return {
    BarbarianKit = t1
}
