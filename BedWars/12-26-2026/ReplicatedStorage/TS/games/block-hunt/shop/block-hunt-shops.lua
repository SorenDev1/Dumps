-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockHuntTeamId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "block-hunt", "block-hunt-team-id").BlockHuntTeamId
local BlockHuntHidersShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "block-hunt", "shop", "block-hunt-hiders-shop").BlockHuntHidersShop
local BlockHuntHuntersShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "block-hunt", "shop", "block-hunt-hunters-shop").BlockHuntHuntersShop

local function v1(p1) -- line: 6
    local t1 = {}

    for _, v2 in p1 do
        t1[v2.itemType] = v2
    end

    return t1
end

local t2 = {}
local HUNTERS = BlockHuntTeamId.HUNTERS
local t3 = {}

for _, v3 in BlockHuntHuntersShop do
    t3[v3.itemType] = v3
end

t2[HUNTERS] = t3

local HIDERS = BlockHuntTeamId.HIDERS
local t4 = {}

for _, v4 in BlockHuntHidersShop do
    t4[v4.itemType] = v4
end

t2[HIDERS] = t4

return {
    getBlockHuntShop = function(p2) -- getBlockHuntShop | line: 18
        -- upvalues: t2 (copy)
        return t2[p2]
    end,
    getBlockHuntShopItemMeta = function(p3, p4) -- getBlockHuntShopItemMeta | line: 21
        -- upvalues: t2 (copy)
        local v5 = t2[p3]

        return if v5 then v5[p4] else nil
    end,
    BlockHuntShops = t2
}
