-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local t1 = {}

function t1.isBetterArmor(p1, p2) -- line: 8
    -- upvalues: getItemMeta (copy)
    local armor = getItemMeta(p1).armor
    local armor2 = getItemMeta(p2).armor

    if armor ~= nil and armor2 ~= nil and armor.slot == armor2.slot then
        return armor.damageReductionMultiplier > armor2.damageReductionMultiplier
    end

    return false
end

local function getDamageReductionMultiplier(p3) -- line: 14
    -- upvalues: InventoryUtil (copy), getItemMeta (copy)
    local items = InventoryUtil.getInventory(p3).items

    local function v1(p4) -- line: 16
        -- upvalues: getItemMeta (copy)
        return getItemMeta(p4.itemType).armor
    end

    local t2 = {}
    local n1 = 0

    for v2, v3 in items do
        local _ = v2 - 1
        local armor = getItemMeta(v3.itemType).armor

        if armor ~= nil then
            n1 += 1
            t2[n1] = armor
        end
    end

    local function v4(p5, p6) -- line: 31
        return p5 + p6.damageReductionMultiplier
    end

    local n2 = 0

    for i = 1, #t2 do
        local v6 = t2[i]
        local _ = i - 1

        n2 += v6.damageReductionMultiplier
    end

    return n2
end

t1.getDamageReductionMultiplier = getDamageReductionMultiplier

function t1.calculateDamageAfterArmor(p7, p8, p9) -- line: 44
    -- upvalues: getDamageReductionMultiplier (copy)
    local v7 = getDamageReductionMultiplier(p7)

    if v7 == 0 then
        return p8
    end

    return (1 - 1 / (1 + (1 / v7 - 1) * (1 / (if p9 == nil then 1 else p9)))) * p8
end

return {
    ArmorUtil = t1
}
