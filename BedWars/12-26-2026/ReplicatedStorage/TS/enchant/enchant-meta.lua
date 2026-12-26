-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-type")
local ArmorEnchantType, ToolEnchantType, WeaponEnchantType = v1.ArmorEnchantType, v1.ToolEnchantType, v1.WeaponEnchantType
local EnchantBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-util").EnchantBalance
local t1 = {
    [WeaponEnchantType.FIRE] = {
        name = "Fire",
        description = "All attacks apply a burn status effect to enemies",
        image = BedwarsImageId.FIRE_ENCHANT,
        statusEffect = StatusEffectType.ENCHANT_FIRE
    },
    [WeaponEnchantType.STATIC] = {
        name = "Static",
        description = "Attacks deal extra static damage that chains to nearby enemies. Applies Zapped, reducing healing received. Melee attacks that trigger static give you 1 stack of Static Charge. Reaching 3 stacks deals extra lightning damage to enemies near you.",
        image = BedwarsImageId.STATIC_ENCHANT,
        statusEffect = StatusEffectType.ENCHANT_STATIC
    },
    [WeaponEnchantType.EXECUTE] = {
        name = "Execute",
        description = "Attacks on an enemy increases the threshold at which an enemy will instantly die",
        image = BedwarsImageId.EXECUTE_ENCHANT,
        statusEffect = StatusEffectType.ENCHANT_EXECUTE
    },
    [WeaponEnchantType.CRITICAL_STRIKE] = {
        name = "Critical Strike",
        description = "Your attacks now have a chance to critically strike an enemy for more damage",
        image = BedwarsImageId.CRITICAL_STRIKE_ENCHANT,
        statusEffect = StatusEffectType.ENCHANT_CRITICAL_STRIKE
    },
    [WeaponEnchantType.FOREST] = {
        name = "Forest",
        description = "Forest attacks deal extra damage and increase your max health from new enemies",
        image = BedwarsImageId.FOREST_ENCHANT,
        statusEffect = StatusEffectType.ENCHANT_FOREST
    },
    [WeaponEnchantType.SOUL_REAVER] = {
        name = "Soul Reaver",
        description = "Killing an enemy summons a damaging aura around you for 5 seconds and adds one stack. Stacks increase the size and damage of the aura.",
        image = BedwarsImageId.SOUL_REAVER_ENCHANT,
        statusEffect = StatusEffectType.ENCHANT_SOUL_REAVER
    },
    [WeaponEnchantType.BERSERKER] = {
        name = "Berserker",
        description = "The less health you have, the more damage you deal. At low health, attacks will heal you",
        image = BedwarsImageId.BERSERKER_ENCHANT,
        statusEffect = StatusEffectType.ENCHANT_BERSERKER
    },
    [WeaponEnchantType.CLEAVE] = {
        name = "Cleave",
        disabled = true,
        description = "Melee attacks hit multiple enemies in range. Secondary targets take " .. tostring(EnchantBalance.CLEAVE_DAMAGE_PERCENT) .. "% of the damage dealt to the main target",
        image = BedwarsImageId.CLEAVE_ENCHANT,
        statusEffect = StatusEffectType.ENCHANT_CLEAVE
    }
}

local function isWeaponEnchantEnabled(p1, p2) -- line: 64
    -- upvalues: GameType (copy), WeaponEnchantType (copy), t1 (copy)
    if p1 == WeaponEnchantType.CLEAVE then
        return p2 == GameType.SURVIVAL
    end

    if p2 ~= GameType.SURVIVAL or p1 ~= WeaponEnchantType.SOUL_REAVER then
        return not t1[p1].disabled
    end

    return false
end

return {
    isWeaponEnchantEnabled = isWeaponEnchantEnabled,
    EnchantMeta = t1,
    ArmorEnchantMeta = {
        [ArmorEnchantType.BLOCKING] = {
            name = "Blocking",
            description = "Block your enemy's first attack. The shield regenerates after " .. tostring(EnchantBalance.BLOCKING_OUT_OF_COMBAT_CD) .. "s out of combat.",
            image = BedwarsImageId.BLOCKING_ARMOR_ENCHANT,
            statusEffect = StatusEffectType.ARMOR_ENCHANT_BLOCKING
        },
        [ArmorEnchantType.ABSORPTION] = {
            name = "Absorption",
            description = "Absorb a portion of premitigation damage taken, up to " .. tostring(EnchantBalance.ABSORBING_AMOUNT_MAX) .. ". At max, this damage is reflected to all nearby enemies",
            image = BedwarsImageId.ABSORPTION_ARMOR_ENCHANT,
            statusEffect = StatusEffectType.ARMOR_ENCHANT_ABSORPTION
        },
        [ArmorEnchantType.FROST] = {
            name = "Frost",
            description = "When taken to " .. tostring((math.round(EnchantBalance.FROST_HP_PERCENT_TRIGGER * 100))) .. "% health, release an icy blast that slows and disables movement abilities for all nearby enemies.",
            image = BedwarsImageId.FROST_ARMOR_ENCHANT,
            statusEffect = StatusEffectType.ARMOR_ENCHANT_FROST
        },
        [ArmorEnchantType.SAFEGUARD] = {
            name = "Sound Barrier",
            description = "When taken to " .. tostring((math.round(EnchantBalance.SAFEGUARD_HP_PERCENT_TRIGGER * 100))) .. "% health, create a decaying shield for yourself and nearby allies.",
            image = BedwarsImageId.SOUND_BARRIER_ENCHANT,
            statusEffect = StatusEffectType.ARMOR_ENCHANT_SAFEGUARD
        },
        [ArmorEnchantType.CLOUD] = {
            name = "Cloud",
            description = "Float over the void on a cloud, recharging on land",
            image = BedwarsImageId.CLOUD_ENCHANT,
            statusEffect = StatusEffectType.ENCHANT_CLOUD
        },
        [ArmorEnchantType.SWIFT] = {
            name = "Swift",
            description = "When out of combat for " .. tostring(EnchantBalance.SWIFT_OUT_OF_COMBAT_TIME) .. " seconds, increase move speed by " .. tostring(EnchantBalance.SWIFT_SPEED_PERCENT) .. "%",
            image = BedwarsImageId.SWIFT_ARMOR_ENCHANT,
            statusEffect = StatusEffectType.ARMOR_ENCHANT_SWIFT
        },
        [ArmorEnchantType.ENDURANCE] = {
            name = "Stoneguard",
            description = "When dealing or receiving damage gain a stack that increases max health by " .. tostring(EnchantBalance.ENDURANCE_MAX_HP_PER_STACK) .. ", capped at " .. tostring(EnchantBalance.ENDURANCE_MAX_STACKS) .. " stacks. Stacks reset after leaving combat for " .. tostring(EnchantBalance.ENDURANCE_OUT_OF_COMBAT_TIME) .. " seconds",
            image = BedwarsImageId.ENDURANCE_ARMOR_ENCHANT,
            statusEffect = StatusEffectType.ARMOR_ENCHANT_ENDURANCE
        }
    },
    ToolEnchantMeta = {
        [ToolEnchantType.HEAVY_HITTER] = {
            name = "Heavy Hitter",
            description = "Block hits deal " .. tostring((math.round(EnchantBalance.HEAVY_HITTER_DAMAGE_MULTIPLIER * 100))) .. "% of the damage to adjacent blocks",
            image = BedwarsImageId.HEAVY_HITTER_TOOL_ENCHANT,
            statusEffect = StatusEffectType.TOOL_ENCHANT_HEAVY_HITTER
        },
        [ToolEnchantType.EXPLOSIVE] = {
            name = "Explosive",
            description = "Every " .. tostring(EnchantBalance.EXPLOSIVE_NUM_STACKS_FOR_EXPLOSION) .. "th hit spawns an explosion",
            image = BedwarsImageId.EXPLOSIVE_TOOL_ENCHANT,
            statusEffect = StatusEffectType.TOOL_ENCHANT_EXPLOSIVE
        },
        [ToolEnchantType.CRITICAL_STRIKE] = {
            name = "Shatter Strike",
            description = "Your block hits now have a " .. tostring((math.round(EnchantBalance.TOOL_CRIT_CHANCE * 100))) .. "% chance to instantly break blocks",
            image = BedwarsImageId.SHATTER_STRIKE_TOOL_ENCHANT,
            statusEffect = StatusEffectType.TOOL_ENCHANT_CRITICAL_STRIKE
        },
        [ToolEnchantType.EFFICIENCY] = {
            name = "Efficiency",
            description = "Your break tools become " .. tostring(EnchantBalance.EFFICIENCY_TOOL_PERCENT) .. "% faster",
            image = BedwarsImageId.EFFICIENCY_TOOL_ENCHANT,
            statusEffect = StatusEffectType.TOOL_ENCHANT_EFFICIENCY
        }
    },
    EnchantButton = {
        name = "ENCHANT WEAPON",
        price = 2,
        currency = ItemType.EMERALD,
        buttonColor = Color3.fromRGB(255, 151, 92),
        textColor = ColorUtil.hexColor(16750428)
    },
    ArmorEnchantButton = {
        name = "ENCHANT ARMOR",
        price = 5,
        currency = ItemType.VOID_CRYSTAL,
        buttonColor = Color3.fromRGB(255, 151, 92),
        textColor = ColorUtil.hexColor(16750428)
    },
    ToolEnchantButton = {
        name = "ENCHANT TOOLS",
        price = 1,
        currency = ItemType.EMERALD,
        buttonColor = Color3.fromRGB(255, 151, 92),
        textColor = ColorUtil.hexColor(16750428)
    }
}
