-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop")
local customArmorKits, customMeleeKits = v1.customArmorKits, v1.customMeleeKits
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local AchievementId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-id").AchievementId
local t1 = {
    BEDWARS_NO_DEATH_ACHIEVEMENTS = {
        AchievementId.BEDWARS_TO4_NO_DEATHS,
        AchievementId.BEDWARS_TO2_NO_DEATHS,
        AchievementId.BEDWARS_TO1_NO_DEATHS,
        AchievementId.BEDWARS_5V5_NO_DEATHS,
        AchievementId.BEDWARS_DUELS_NO_DEATHS,
        AchievementId.BEDWARS_LB_NO_DEATHS
    },
    BEDWARS_NO_DAMAGE_ACHIEVEMENTS = {
        AchievementId.BEDWARS_TO4_NO_DAMAGE,
        AchievementId.BEDWARS_TO2_NO_DAMAGE,
        AchievementId.BEDWARS_TO1_NO_DAMAGE,
        AchievementId.BEDWARS_5V5_NO_DAMAGE,
        AchievementId.BEDWARS_DUELS_NO_DAMAGE,
        AchievementId.BEDWARS_LB_NO_DAMAGE
    },
    BEDWARS_NO_ARMOR_ACHIEVEMENTS = {
        AchievementId.BEDWARS_TO4_NO_ARMOR,
        AchievementId.BEDWARS_TO2_NO_ARMOR,
        AchievementId.BEDWARS_TO1_NO_ARMOR,
        AchievementId.BEDWARS_5V5_NO_ARMOR,
        AchievementId.BEDWARS_DUELS_NO_ARMOR,
        AchievementId.BEDWARS_LB_NO_ARMOR
    },
    BEDWARS_NO_SWORD_ACHIEVEMENTS = {
        AchievementId.BEDWARS_TO4_NO_SWORD,
        AchievementId.BEDWARS_TO2_NO_SWORD,
        AchievementId.BEDWARS_TO1_NO_SWORD,
        AchievementId.BEDWARS_5V5_NO_SWORD,
        AchievementId.BEDWARS_DUELS_NO_SWORD,
        AchievementId.BEDWARS_LB_NO_SWORD
    }
}

local function v2(p1) -- line: 20
    -- upvalues: getBedwarsKitMeta (copy)
    return getBedwarsKitMeta(p1).name
end

local v4 = table.create(#customMeleeKits)

for v5, v6 in customMeleeKits do
    local _ = v5 - 1

    v4[v5] = getBedwarsKitMeta(v6).name
end

t1.CUSTOM_MELEE_KITS_INVALID = "The following kits are not elligible for this achievement: <b>" .. table.concat(v4, ", ") .. "</b>."

local function v7(p2) -- line: 31
    -- upvalues: getBedwarsKitMeta (copy)
    return getBedwarsKitMeta(p2).name
end

local v9 = table.create(#customArmorKits)

for v10, v11 in customArmorKits do
    local _ = v10 - 1

    v9[v10] = getBedwarsKitMeta(v11).name
end

t1.CUSTOM_ARMOR_KITS_INVALID = "The following kits are not elligible for this achievement: <b>" .. table.concat(v9, ", ") .. "</b>."

return {
    AchievementConstants = t1,
    AchievementImageId = {
        DAMAGE_LEGEND = images.ui.achievements.ranked.damage_legend,
        MULTIKILLER = images.ui.achievements.ranked.multikiller,
        WELL_ROUNDED = images.ui.achievements.ranked.well_rounded,
        WRATH = images.ui.achievements.ranked.wrath,
        RANGED_LEGEND = images.ui.achievements.ranked.ranged_legend,
        IRON_SPENDER = images.ui.achievements.ranked.iron_spender,
        EXECUTIONER = images.ui.achievements.ranked.executioner,
        EMERALD_SPENDER = images.ui.achievements.ranked.emerald_spender
    }
}
