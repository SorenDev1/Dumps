-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local t1 = {}

function t1.disableAllAbilities() -- line: 8
    -- upvalues: Flamework (copy), RunService (copy)
    if not RunService:IsClient() then
        return
    end

    local v1 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbilities()

    local function v2(p1) -- line: 11
        -- upvalues: Flamework (copy)
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):disableAbility(p1.abilityId)
    end

    for _, v3 in v1 do
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):disableAbility(v3.abilityId)
    end
end

return {
    AbilityUtil = t1
}
