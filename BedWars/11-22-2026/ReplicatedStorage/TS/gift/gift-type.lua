-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BundleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-type").BundleType
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.BattlePass = "BattlePass"
t1.BattlePass = "BattlePass"
self.VIP_RANK = "vip_rank"
t1.vip_rank = "VIP_RANK"
self.BED_COIN_1000 = "bed_coin_1000"
t1.bed_coin_1000 = "BED_COIN_1000"
self.BED_COIN_4500 = "bed_coin_4500"
t1.bed_coin_4500 = "BED_COIN_4500"
self.BED_COIN_12000 = "bed_coin_12000"
t1.bed_coin_12000 = "BED_COIN_12000"
self.BED_COIN_26000 = "bed_coin_26000"
t1.bed_coin_26000 = "BED_COIN_26000"

local t4 = {}

for v2, v3 in self do
    t4[v2] = v3
end

for v4, v5 in BedwarsKit do
    t4[v4] = v5
end

for v6, v7 in BedwarsKitSkin do
    t4[v6] = v7
end

for v8, v9 in BundleType do
    t4[v8] = v9
end

return {
    GiftT = self,
    GiftType = t4
}
