-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local GargoyleBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "gargoyle-balance").GargoyleBalance
local BedwarsBows = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bedwars-bows").BedwarsBows
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GargoyleTypeUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "gargoyle", "gargoyle-type").GargoyleTypeUtil
local isStatueItem
local t1 = {}

function t1.canUseItem(p1, p2) -- line: 22
    -- upvalues: GargoyleBalance (copy), BedwarsBows (copy), getItemMeta (copy), ItemType (copy), isStatueItem (ref)
    if p2 == nil then
        return true
    end

    local v1 = GargoyleBalance.TYPE_STATS[p1]

    if isStatueItem(p2) then
        return false
    end

    if p2 == ItemType.TNT then
        return v1.canPlaceTnt
    end

    if table.find(BedwarsBows, p2) ~= nil then
        return v1.canUseProjectiles
    end

    local v2 = getItemMeta(p2)

    if v2 == nil then
        return false
    end

    if v2.sword == nil and v2.block == nil then
        return v2.breakBlock ~= nil
    end

    return true
end

function isStatueItem(p3) -- line: 46
    -- upvalues: ItemType (copy), GargoyleTypeUtil (copy)
    if GargoyleTypeUtil.getTypeFromStatue(p3) == nil then
        return p3 == ItemType.BIG_GARGOYLE_STATUE
    end

    return true
end

t1.isStatueItem = isStatueItem

return {
    GargoyleItemUtil = t1
}
