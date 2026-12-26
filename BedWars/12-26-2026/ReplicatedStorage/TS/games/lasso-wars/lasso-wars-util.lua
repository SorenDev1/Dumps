-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitServer = src.KnitClient, src.KnitServer
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local LassoWarsUpgrades = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "lasso-wars", "lasso-wars-upgrade-meta").LassoWarsUpgrades
local t1 = {
    LASSO_WARS_COIN_ITEM = ItemType.LASSO_COIN,
    WIN_AMOUNT = 50,
    ITEM_INTERVAL_MIN = 15,
    ITEM_INTERVAL_MAX = 30,
    ITEM_SPAWN_Z_RANGE = 150,
    isInLassoWarsMode = function() -- isInLassoWarsMode | line: 25
        -- upvalues: KnitClient (copy), KnitServer (copy), RunService (copy), GameType (copy), QueueType (copy), PlaceUtil (copy)
        if PlaceUtil.isLobbyServer() then
            return false
        end

        if not RunService:IsServer() then
            return KnitClient.Controllers.MatchController:getQueueType() == QueueType.LASSO_WARS
        end

        local v1 = KnitServer.Services.MatchService:getQueueMeta()

        if v1 ~= nil then
            v1 = v1.game
        end

        return v1 == GameType.LASSO_WARS
    end,
    getUpgradeMapForPlayer = function(p1) -- getUpgradeMapForPlayer | line: 40
        -- upvalues: KnitClient (copy), KnitServer (copy), RunService (copy)
        if RunService:IsServer() then
            return KnitServer.Services.LassoWarsService:getLassoModifierMapForPlayer(p1)
        end

        return KnitClient.Controllers.LassoWarsController:getLassoModifierMapForPlayer(p1)
    end,
    getSpecificUpgradeDataForPlayer = function(p2, p3) -- getSpecificUpgradeDataForPlayer | line: 48
        -- upvalues: KnitClient (copy), KnitServer (copy), RunService (copy)
        local v2 = if RunService:IsServer() then KnitServer.Services.LassoWarsService:getLassoModifierMapForPlayer(p2) else KnitClient.Controllers.LassoWarsController:getLassoModifierMapForPlayer(p2)

        return if v2 then v2[p3] else nil
    end
}

function t1.getCurrentUpgradeLevelForPlayer(p4, p5) -- line: 57
    -- upvalues: KnitClient (copy), KnitServer (copy), RunService (copy)
    local v3 = if RunService:IsServer() then KnitServer.Services.LassoWarsService:getLassoModifierMapForPlayer(p4) else KnitClient.Controllers.LassoWarsController:getLassoModifierMapForPlayer(p4)
    local v4 = if v3 then v3[p5] else nil

    if v4 ~= nil then
        v4 = v4.level
    end

    if v4 == nil then
        v4 = 0
    end

    return v4
end

function t1.setUpgradeLevelForPlayer(p6, p7, p8) -- line: 70
    -- upvalues: KnitClient (copy), KnitServer (copy), RunService (copy)
    local v5 = if RunService:IsServer() then KnitServer.Services.LassoWarsService:getLassoModifierMapForPlayer(p6) else KnitClient.Controllers.LassoWarsController:getLassoModifierMapForPlayer(p6)

    if not v5 then
        return nil
    end

    v5[p7] = {
        upgradeType = p7,
        level = p8
    }
end

function t1.getPriceForUpgradeLevel(p9, p10) -- line: 83
    -- upvalues: LassoWarsUpgrades (copy)
    local v6

    for v7, v8 in LassoWarsUpgrades[p9].upgrades do
        local _ = v7 - 1

        if v8.level == p10 == true then
            v6 = v8
            break
        end

        v6 = nil
    end

    if v6 ~= nil then
        v6 = v6.price
    end

    return v6
end

function t1.getModifiedSpeed(p11) -- line: 105
    if p11 == 1 then
        return 240
    end

    if p11 == 2 then
        return 265
    end

    if p11 == 3 then
        return 305
    end

    if p11 == 4 then
        return 365
    end

    return 220
end

function t1.getModifiedReturnDistance(p12) -- line: 127
    if p12 == 1 then
        return 80
    end

    if p12 == 2 then
        return 88
    end

    if p12 == 3 then
        return 100
    end

    if p12 == 4 then
        return 118
    end

    return 75
end

function t1.getModifiedLassoCooldown(p13) -- line: 149
    if p13 == 1 then
        return 5
    end

    if p13 == 2 then
        return 3.5
    end

    if p13 == 3 then
        return 2
    end

    return 6
end

function t1.getTeslaResistance(p14) -- line: 166
    if p14 == 1 then
        return 0.75
    end

    if p14 == 2 then
        return 0.5
    end

    if p14 == 3 then
        return 0.25
    end

    return 1
end

function t1.getHeavyResponsiveness(p15) -- line: 181
    if p15 == 1 then
        return 10
    end

    if p15 == 2 then
        return 1
    end

    return 20
end

function t1.getDamage(p16) -- line: 193
    if p16 ~= 1 then
        if p16 == 2 then
            return 18
        end

        if p16 == 3 then
            return 30
        end
    end

    return 8
end

return {
    LassoWarsUtil = t1
}
