-- https://lua.expert

local RankCategory = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-category").RankCategory
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.NORMALS = "NORMALS"
t1.NORMALS = "NORMALS"
self.LUCKY_BLOCK = "LUCKY_BLOCK"
t1.LUCKY_BLOCK = "LUCKY_BLOCK"
self.SKYWARS = "SKYWARS"
t1.SKYWARS = "SKYWARS"
self.DUELS = "DUELS"
t1.DUELS = "DUELS"
self.BETA_5v5 = "BETA_5v5"
t1.BETA_5v5 = "BETA_5v5"
self.BRIDGE_DUELS = "BRIDGE_DUELS"
t1.BRIDGE_DUELS = "BRIDGE_DUELS"
self.CLAN = "CLAN"
t1.CLAN = "CLAN"
self.PVP_ARENA = "PVP_ARENA"
t1.PVP_ARENA = "PVP_ARENA"

local t4 = {}

for v2, v3 in self do
    t4[v2] = v3
end

for v4, v5 in RankCategory do
    t4[v4] = v5
end

return {
    GlickoCategoryType = self,
    GlickoCategory = t4
}
