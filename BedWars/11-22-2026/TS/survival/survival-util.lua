-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local CollectionService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").CollectionService
local SurvivalMonsterDefinitions = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "survival", "survival-monster-definitions").SurvivalMonsterDefinitions
local t1 = {}

function t1.isSurvivalMonster(p1) -- line: 8
    -- upvalues: SurvivalMonsterDefinitions (copy)
    return SurvivalMonsterDefinitions[p1:getInstance():GetAttribute("MonsterType")] ~= nil
end

function t1.getBed() -- line: 13
    -- upvalues: CollectionService (copy)
    return CollectionService:GetTagged("bed:1")[1]
end

return {
    SurvivalUtil = t1
}
