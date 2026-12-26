-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local ArmorTrimEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-effect-type").ArmorTrimEffectType
local getConsumableMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-type-meta").getConsumableMeta
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types")
local Consumable, ConsumableCategory, ConsumableType = v2.Consumable, v2.ConsumableCategory, v2.ConsumableType
local getItemSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-meta").getItemSkinMeta
local ItemSkinType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-types").ItemSkinType
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local LobbyGadgetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-type").LobbyGadgetType
local TitleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-type").TitleType
local CrateItem = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-items").CrateItem
local t1 = {}

for _, v3 in v1.values(Consumable) do
    t1[v3] = true
end

return {
    getCrateRewardCategory = function(p1) -- getCrateRewardCategory | line: 24
        -- upvalues: ArmorTrimEffectType (copy), getConsumableMeta (copy), ConsumableCategory (copy), ConsumableType (copy), getItemSkinMeta (copy), ItemSkinType (copy), BedwarsKitSkin (copy), BedwarsKit (copy), ItemType (copy), EmoteType (copy), LobbyGadgetType (copy), TitleType (copy), CrateItem (copy), t1 (copy)
        local v4 = p1 == CrateItem.BED_COIN_100

        if v4 or p1 == CrateItem.BED_COIN_200 then
            v4 = true
        end

        if v4 or p1 == CrateItem.BED_COIN_350 then
            v4 = true
        end

        if v4 or p1 == CrateItem.BED_COIN_600 then
            return "BedCoins"
        end

        local v5 = p1 == CrateItem.FLAT_BP_XP_1 or v4

        if v5 or p1 == CrateItem.FLAT_BP_XP_2 then
            v5 = true
        end

        if v5 or p1 == CrateItem.FLAT_BP_XP_3 then
            return "Battle Pass XP"
        end

        if p1 == CrateItem.RANDOM_KIT or BedwarsKit[p1] ~= nil then
            return "Kits"
        end

        if BedwarsKitSkin[p1] ~= nil then
            return "Kit Skins"
        end

        if EmoteType[p1] ~= nil then
            return "Emotes"
        end

        if TitleType[p1] ~= nil then
            return "Titles"
        end

        if LobbyGadgetType[p1] ~= nil then
            return "Lobby Gadgets"
        end

        if t1[p1] == nil then
            if ItemSkinType[p1] ~= nil then
                local v6 = getItemSkinMeta(p1)

                if not v6.kitSkinOnly and v6.itemType ~= ItemType.BED then
                    return "Item Skins"
                end
            end

            if ArmorTrimEffectType[p1] ~= nil then
                return "Trim Effects"
            end

            if ItemType[p1] == nil then
                return "Other"
            end

            return "Items"
        end

        if p1 == ConsumableType.KITSKIN_CRATE_FRAGMENT then
            return "Skin Shards"
        end

        local category = getConsumableMeta(p1).category

        if category == ConsumableCategory.KIT_RENTAL then
            return "Kit Rentals"
        end

        if category == ConsumableCategory.BATTLE_PASS_XP or category == ConsumableCategory.ARMOR_TRIM_XP then
            return "XP Boosts"
        end

        if category == ConsumableCategory.REWARD_CRATE then
            return "Crates"
        end

        if category == ConsumableCategory.MISSION_TICKET then
            return "Mission Tickets"
        end

        return "Consumables"
    end
}
