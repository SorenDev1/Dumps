-- https://lua.expert

local PlaceUtil = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local t1 = {}

t1.ArmorTrimTierDevProducts = { 0, 0, 0, 0 }

if not PlaceUtil.isProduction() then
    t1.ArmorTrimTierDevProducts = { 2658016248, 2658018237, 2658018307, 2658288528 }
end

function t1.getArmorTrimTierDevProduct(p1) -- line: 11
    -- upvalues: t1 (copy)
    return t1.ArmorTrimTierDevProducts[p1 + 1]
end

return t1
