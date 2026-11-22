-- https://lua.expert

local t1 = {}

for _, v1 in require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Action.AbilityActions do
    t1[v1] = v1
end

return {
    SCRIPT_ABILITY_TYPES = t1
}
