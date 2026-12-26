-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local HalloweenAbilityType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2024-event", "halloween-ability-type").HalloweenAbilityType
local HalloweenBalanceConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2024-event", "halloween-balance-config").HalloweenBalanceConfig

return {
    HalloweenAbilityMeta = {
        [HalloweenAbilityType.MAX_HEALTH_INCREASE] = {
            displayName = "Max Health Increase",
            upgradeTier = 1,
            description = "Increase your max health",
            bedwarsKit = BedwarsKit.NONE,
            hudDescription = "+" .. tostring(HalloweenBalanceConfig.MAX_HEALTH_INCREASE_FLAT) .. " Max Health"
        },
        [HalloweenAbilityType.DAMAGE_INCREASE] = {
            displayName = "Damage Increase",
            upgradeTier = 1,
            description = "Increase your damage",
            bedwarsKit = BedwarsKit.NONE,
            hudDescription = "+" .. tostring(HalloweenBalanceConfig.DAMAGE_INCREASE_PERCENT) .. "% Damage"
        },
        [HalloweenAbilityType.SPEED_INCREASE] = {
            displayName = "Speed Increase",
            upgradeTier = 1,
            description = "Increase your speed",
            bedwarsKit = BedwarsKit.NONE,
            hudDescription = "+" .. tostring(HalloweenBalanceConfig.SPEED_INCREASE_PERCENT) .. "% Speed"
        },
        [HalloweenAbilityType.CRIT_CHANCE_INCREASE] = {
            displayName = "Crit Chance Increase",
            upgradeTier = 1,
            description = "Increase your crit chance",
            bedwarsKit = BedwarsKit.NONE,
            hudDescription = "+" .. tostring(HalloweenBalanceConfig.CRIT_CHANCE_INCREASE_PERCENT) .. "% Crit Chance"
        },
        [HalloweenAbilityType.DEATH_ADDER_STARTER] = {
            displayName = "Sorceror Projectile",
            upgradeTier = 0,
            description = "A projectile that deals damage to enemies.",
            unique = true,
            hudDescription = "Death Adder Projectile",
            bedwarsKit = BedwarsKit.SORCERER
        },
        [HalloweenAbilityType.DEATH_ADDER_COOLDOWN] = {
            displayName = "Sorceror Cooldown",
            upgradeTier = 1,
            bedwarsKit = BedwarsKit.SORCERER,
            description = "Reduces the cooldown of the explosive comet by " .. tostring(HalloweenBalanceConfig.DEATH_ADDER_COOLDOWN_REDUCTION_PERCENT) .. "%",
            hudDescription = "-" .. tostring(HalloweenBalanceConfig.DEATH_ADDER_COOLDOWN_REDUCTION_PERCENT) .. "% Comet Cooldown"
        },
        [HalloweenAbilityType.DEATH_ADDER_DAMAGE] = {
            displayName = "Damage Increase",
            upgradeTier = 1,
            bedwarsKit = BedwarsKit.SORCERER,
            description = "Increase the damage of the explosive comet by " .. tostring(HalloweenBalanceConfig.DEATH_ADDER_DAMAGE_PERCENT) .. "%",
            hudDescription = "+" .. tostring(HalloweenBalanceConfig.DEATH_ADDER_DAMAGE_PERCENT) .. "% Comet Damage"
        },
        [HalloweenAbilityType.DEATH_ADDER_MULTI_SHOT] = {
            displayName = "Multi Shot",
            upgradeTier = 2,
            hudDescription = "Multi Shot",
            unique = true,
            bedwarsKit = BedwarsKit.SORCERER,
            description = "Fires " .. tostring(HalloweenBalanceConfig.DEATH_ADDER_MULTI_SHOT_COUNT) .. " projectiles instead of one"
        },
        [HalloweenAbilityType.DEATH_ADDER_BIG_SHOT] = {
            displayName = "Big Shot",
            upgradeTier = 2,
            description = "Fires a large projectile that deals massive damage",
            hudDescription = "Big Shot",
            unique = true,
            bedwarsKit = BedwarsKit.SORCERER
        },
        [HalloweenAbilityType.DEATH_ADDER_FRAG_EXPLOSION] = {
            displayName = "Frag Explosion",
            upgradeTier = 2,
            hudDescription = "Frag Explosion",
            unique = true,
            bedwarsKit = BedwarsKit.SORCERER,
            description = "Each explosion triggers " .. tostring(HalloweenBalanceConfig.DEATH_ADDER_FRAG_NUMBER) .. " additional smaller explosions."
        },
        [HalloweenAbilityType.SILAS_STARTER] = {
            displayName = "Rebellion Aura",
            upgradeTier = 0,
            description = "A damaging aura that deals damage to enemies.",
            unique = true,
            hudDescription = "Silas Aura",
            bedwarsKit = BedwarsKit.REBELLION_LEADER
        },
        [HalloweenAbilityType.SILAS_AURA_EFFECTIVENESS] = {
            displayName = "Aura Effectiveness",
            upgradeTier = 1,
            bedwarsKit = BedwarsKit.REBELLION_LEADER,
            description = "Increase\n\t\tthe effectiveness of the aura by " .. tostring(HalloweenBalanceConfig.SILAS_AURA_EFFECTIVENESS_PERCENT) .. "% per stack.",
            hudDescription = "+" .. tostring(HalloweenBalanceConfig.SILAS_AURA_EFFECTIVENESS_PERCENT) .. "% Aura Effectiveness"
        },
        [HalloweenAbilityType.SILAS_AURA_RADIUS] = {
            displayName = "Aura Radius",
            upgradeTier = 1,
            bedwarsKit = BedwarsKit.REBELLION_LEADER,
            description = "Increase the radius of the aura by " .. tostring(HalloweenBalanceConfig.SILAS_AURA_RADIUS_PERCENT) .. "%",
            hudDescription = "+" .. tostring(HalloweenBalanceConfig.SILAS_AURA_RADIUS_PERCENT) .. "% Aura Radius"
        },
        [HalloweenAbilityType.SILAS_AURA_DEBUFF] = {
            displayName = "Aura Debuff",
            upgradeTier = 2,
            description = "Use Triumph stacks to apply a debuff to enemies in range",
            hudDescription = "Aura Debuff",
            unique = true,
            disabled = true,
            bedwarsKit = BedwarsKit.REBELLION_LEADER
        },
        [HalloweenAbilityType.SILAS_AURA_BUFF] = {
            displayName = "Aura Buff",
            upgradeTier = 2,
            description = "Use Triumph stacks to apply a buff to allies in range",
            hudDescription = "Aura Buff",
            unique = true,
            bedwarsKit = BedwarsKit.REBELLION_LEADER
        },
        [HalloweenAbilityType.SILAS_DOUBLE_TRIUMPH] = {
            displayName = "Double Triumph",
            upgradeTier = 2,
            description = "Gain double Triumph stacks from kills and assists",
            hudDescription = "Double Triumph",
            unique = true,
            bedwarsKit = BedwarsKit.REBELLION_LEADER
        },
        [HalloweenAbilityType.KAIDA_STARTER] = {
            displayName = "Summon Dragon",
            upgradeTier = 0,
            description = "Summons a dragon that deals damage to enemies.",
            unique = true,
            hudDescription = "Kaida Dragon",
            bedwarsKit = BedwarsKit.SUMMONER
        },
        [HalloweenAbilityType.KAIDA_COOLDOWN] = {
            displayName = "Summon Cooldown",
            upgradeTier = 1,
            description = "Reduces the cooldown of the Summon spell by 2 seconds",
            maxStacks = 8,
            bedwarsKit = BedwarsKit.SUMMONER,
            hudDescription = "-" .. tostring(HalloweenBalanceConfig.KAIDA_COOLDOWN_REDUCTION_SECONDS) .. " seconds Summon cooldown"
        },
        [HalloweenAbilityType.KAIDA_RADIUS] = {
            displayName = "Summon Expansion",
            upgradeTier = 1,
            description = "Increase radius of the Summon spell",
            bedwarsKit = BedwarsKit.SUMMONER,
            hudDescription = "+" .. tostring(HalloweenBalanceConfig.KAIDA_EXPANSION_PERCENT) .. "% Summon radius"
        },
        [HalloweenAbilityType.KAIDA_UNIQUE_FIRE] = {
            displayName = "Lingering Voidflame",
            upgradeTier = 1,
            description = "Casting the Summon spell leaves a lingering Voidflame that deals damage to enemies who enter",
            hudDescription = "Lingering Voidflame",
            unique = true,
            bedwarsKit = BedwarsKit.SUMMONER
        },
        [HalloweenAbilityType.KAIDA_UNIQUE_LIFESTEAL] = {
            displayName = "Draconic Lifesteal",
            upgradeTier = 1,
            hudDescription = "Draconic Lifesteal",
            unique = true,
            bedwarsKit = BedwarsKit.SUMMONER,
            description = "When casting the Summon spell you gain " .. tostring(HalloweenBalanceConfig.KAIDA_UNIQUE_LIFESTEAL_HEAL_PER_HIT) .. " health per enemy hit"
        },
        [HalloweenAbilityType.KAIDA_UNIQUE_KNOCKBACK] = {
            displayName = "Summoning Force",
            upgradeTier = 1,
            hudDescription = "Summoning Force",
            unique = true,
            bedwarsKit = BedwarsKit.SUMMONER,
            description = "Casting the Summon spell creates a force that knocks back enemies and deals " .. tostring(HalloweenBalanceConfig.KAIDA_UNIQUE_KNOCKBACK_DAMAGE_PERCENT) .. "% more damage"
        },
        [HalloweenAbilityType.NAZAR_STARTER] = {
            displayName = "Nazar Lifeforce",
            upgradeTier = 0,
            description = "Gain a lifeforce bar and unlock the empowered attack and knockback strike abilities.",
            unique = true,
            hudDescription = "Nazar Heal",
            disabled = true,
            bedwarsKit = BedwarsKit.NAZAR
        },
        [HalloweenAbilityType.NAZAR_EMPOWERED] = {
            displayName = "Empowered Heal",
            upgradeTier = 1,
            bedwarsKit = BedwarsKit.NAZAR,
            description = "Increase the damage of empowered attacks by " .. tostring(HalloweenBalanceConfig.NAZAR_EMPOWERED_DAMAGE_PERCENT) .. "%",
            hudDescription = "+" .. tostring(HalloweenBalanceConfig.NAZAR_EMPOWERED_DAMAGE_PERCENT) .. "% Empowered Damage"
        },
        [HalloweenAbilityType.NAZAR_LIFEFORCE_ON_HIT] = {
            displayName = "Lifeforce on Hit",
            upgradeTier = 1,
            bedwarsKit = BedwarsKit.NAZAR,
            description = "Gain increased lifeforce gain by " .. tostring(HalloweenBalanceConfig.NAZAR_LIFEFORCE_ON_HIT_PERCENT) .. "%",
            hudDescription = "+" .. tostring(HalloweenBalanceConfig.NAZAR_LIFEFORCE_ON_HIT_PERCENT) .. "% Lifeforce on Hit"
        },
        [HalloweenAbilityType.NAZAR_KNOCKBACK_STRIKE] = {
            displayName = "Knockback Strike",
            upgradeTier = 2,
            description = "Enemies that are knocked back deal damage to enemies they pass through",
            hudDescription = "Crashing Blow",
            unique = true,
            bedwarsKit = BedwarsKit.NAZAR
        },
        [HalloweenAbilityType.NAZAR_STACKING_EMPOWERED] = {
            displayName = "Stacking Empowered",
            upgradeTier = 2,
            hudDescription = "Stacking Empowered",
            unique = true,
            bedwarsKit = BedwarsKit.NAZAR,
            description = "Empowered attacks apply a stacking effect that increases damage by " .. tostring(HalloweenBalanceConfig.NAZAR_STACKING_EMPOWERED_DAMAGE_PERCENT) .. "% per stack"
        },
        [HalloweenAbilityType.NAZAR_LIFE_FORCE_SHIELD] = {
            displayName = "Life Force Shield",
            upgradeTier = 2,
            hudDescription = "Life Force Shield",
            unique = true,
            bedwarsKit = BedwarsKit.NAZAR,
            description = "When health falls below " .. tostring(HalloweenBalanceConfig.NAZAR_LIFE_FORCE_SHIELD_THRESHOLD) .. "%, lifeforce is consumed instead of health"
        }
    }
}
