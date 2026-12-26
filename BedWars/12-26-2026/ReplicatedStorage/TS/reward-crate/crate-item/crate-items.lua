-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ArmorTrimEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-effect-type").ArmorTrimEffectType
local Consumable = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types").Consumable
local ItemSkinType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-types").ItemSkinType
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local LobbyGadgetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-type").LobbyGadgetType
local TitleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-type").TitleType
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.FLAT_BP_XP_1 = "flat_bp_xp_1"
t1.flat_bp_xp_1 = "FLAT_BP_XP_1"
self.FLAT_BP_XP_2 = "flat_bp_xp_2"
t1.flat_bp_xp_2 = "FLAT_BP_XP_2"
self.FLAT_BP_XP_3 = "flat_bp_xp_3"
t1.flat_bp_xp_3 = "FLAT_BP_XP_3"
self.RANDOM_KIT = "random_kit"
t1.random_kit = "RANDOM_KIT"
self.BED_COIN_100 = "BED_COIN_100"
t1.BED_COIN_100 = "BED_COIN_100"
self.BED_COIN_200 = "BED_COIN_200"
t1.BED_COIN_200 = "BED_COIN_200"
self.BED_COIN_350 = "BED_COIN_350"
t1.BED_COIN_350 = "BED_COIN_350"
self.BED_COIN_600 = "BED_COIN_600"
t1.BED_COIN_600 = "BED_COIN_600"

local t4 = {}

for v2, v3 in self do
    t4[v2] = v3
end

for v4, v5 in Consumable do
    t4[v4] = v5
end

for v6, v7 in ItemSkinType do
    t4[v6] = v7
end

for v8, v9 in BedwarsKit do
    t4[v8] = v9
end

for v10, v11 in BedwarsKitSkin do
    t4[v10] = v11
end

for v12, v13 in EmoteType do
    t4[v12] = v13
end

for v14, v15 in TitleType do
    t4[v14] = v15
end

for v16, v17 in LobbyGadgetType do
    t4[v16] = v17
end

for v18, v19 in ItemType do
    t4[v18] = v19
end

for v20, v21 in ArmorTrimEffectType do
    t4[v20] = v21
end

return {
    CrateItem = self,
    CrateItemType = t4
}
