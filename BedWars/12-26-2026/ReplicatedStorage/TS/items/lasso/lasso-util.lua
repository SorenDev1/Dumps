-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitServer = src.KnitClient, src.KnitServer
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local LassoUpgradeType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "lasso-wars", "lasso-wars-types").LassoUpgradeType
local LassoWarsUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "lasso-wars", "lasso-wars-util").LassoWarsUtil
local t1 = {
    ACTIVE_LASSO_COUNT_ATTRIBUTE = "ActiveLassoCount"
}

function t1.getProjectileOverrides(p1) -- line: 15
    -- upvalues: KnitClient (copy), KnitServer (copy), RunService (copy), LassoUpgradeType (copy), LassoWarsUtil (copy)
    if not LassoWarsUtil.isInLassoWarsMode() then
        return nil
    end

    local v1 = if RunService:IsServer() then KnitServer.Services.LassoWarsService:getLassoModifierMapForPlayer(p1) else KnitClient.Controllers.LassoWarsController:getLassoModifierMapForPlayer(p1)
    local v2 = if v1 == nil then v1 else v1[LassoUpgradeType.SPEED]
    local v3 = if v1 == nil then v1 else v1[LassoUpgradeType.RANGE]

    if v1 ~= nil then
        v1 = v1[LassoUpgradeType.COOLDOWN]
    end

    local v4 = if v2 then LassoWarsUtil.getModifiedSpeed(v2.level) else nil
    local v5 = LassoWarsUtil.getModifiedLassoCooldown(0)

    if v1 then
        v5 = LassoWarsUtil.getModifiedLassoCooldown(v1.level)
    end

    local v6 = LassoWarsUtil.getModifiedReturnDistance(0)

    if v3 then
        v6 = LassoWarsUtil.getModifiedReturnDistance(v3.level)
    end

    return {
        canHitAlliesOverride = true,
        walkSpeedMultiplierOverride = 1,
        launchVelocityOverride = v4,
        cooldownOverride = v5,
        returnDistanceOverride = v6
    }
end

return {
    LassoUtil = t1
}
