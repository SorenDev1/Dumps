-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local HalloweenBalanceConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2024-event", "halloween-balance-config").HalloweenBalanceConfig
local HalloweenKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-2025-kits").HalloweenKit
local HalloweenUpgradeType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-upgrade-type").HalloweenUpgradeType

return {
    HalloweenUpgradeMeta = {
        [HalloweenUpgradeType.MAX_HEALTH_INCREASE] = {
            displayName = "Max Health Increase",
            upgradeTier = 1,
            description = "Increase your max health",
            halloweenKit = HalloweenKit.NONE,
            hudDescription = "+" .. tostring(HalloweenBalanceConfig.MAX_HEALTH_INCREASE_FLAT) .. " Max Health",
            stat = {
                name = "Max Health",
                amount = HalloweenBalanceConfig.MAX_HEALTH_INCREASE_FLAT,
                icon = BedwarsImageId.HEART
            }
        },
        [HalloweenUpgradeType.DAMAGE_INCREASE] = {
            displayName = "Damage Increase",
            upgradeTier = 2,
            description = "Increase your damage",
            halloweenKit = HalloweenKit.NONE,
            hudDescription = "+" .. tostring(HalloweenBalanceConfig.DAMAGE_INCREASE_PERCENT) .. "% Damage",
            stat = {
                name = "Damage",
                unit = "%",
                amount = HalloweenBalanceConfig.DAMAGE_INCREASE_PERCENT,
                icon = BedwarsImageId.STAT_UPGRADE_DAMAGE
            }
        },
        [HalloweenUpgradeType.SPEED_INCREASE] = {
            displayName = "Speed Increase",
            upgradeTier = 2,
            description = "Increase your speed",
            halloweenKit = HalloweenKit.NONE,
            hudDescription = "+" .. tostring(HalloweenBalanceConfig.SPEED_INCREASE_PERCENT) .. "% Speed",
            stat = {
                name = "Speed",
                unit = "%",
                amount = HalloweenBalanceConfig.SPEED_INCREASE_PERCENT,
                icon = BedwarsImageId.STAT_UPGRADE_MOVEMENT
            }
        },
        [HalloweenUpgradeType.CRIT_CHANCE_INCREASE] = {
            displayName = "Crit Chance Increase",
            upgradeTier = 2,
            description = "Increase your crit chance",
            halloweenKit = HalloweenKit.NONE,
            hudDescription = "+" .. tostring(HalloweenBalanceConfig.CRIT_CHANCE_INCREASE_PERCENT) .. "% Crit Chance",
            stat = {
                name = "Crit Chance",
                unit = "%",
                amount = HalloweenBalanceConfig.CRIT_CHANCE_INCREASE_PERCENT,
                icon = BedwarsImageId.CARD_CRITICAL_HIT
            }
        },
        [HalloweenUpgradeType.HEAL_INCREMENT] = {
            displayName = "Heal Increase I",
            upgradeTier = 1,
            description = "Slightly increase healing",
            hudDescription = "+1 healing per tick",
            halloweenKit = HalloweenKit.MELODY,
            stat = {
                name = "Healing per tick",
                amount = 1,
                icon = BedwarsImageId.HEART
            }
        },
        [HalloweenUpgradeType.HEAL_INCREMENT_2] = {
            displayName = "Heal Increase II",
            upgradeTier = 2,
            description = "Increase healing",
            hudDescription = "+2 healing per tick",
            halloweenKit = HalloweenKit.MELODY,
            stat = {
                name = "Healing per tick",
                amount = 2,
                icon = BedwarsImageId.HEART
            }
        },
        [HalloweenUpgradeType.AURA_DURATION] = {
            displayName = "Longer Aura",
            upgradeTier = 2,
            description = "Longer Aura",
            hudDescription = "+2 Music Aura duration",
            halloweenKit = HalloweenKit.MELODY,
            stat = {
                name = "Music Aura",
                amount = 2,
                unit = "s"
            }
        },
        [HalloweenUpgradeType.ULT_DURATION] = {
            displayName = "Dance enhance",
            upgradeTier = 2,
            description = "Longer Dance",
            hudDescription = "+1 seconds Dance duration",
            halloweenKit = HalloweenKit.MELODY,
            stat = {
                name = "Dance",
                amount = 1,
                unit = "s"
            }
        },
        [HalloweenUpgradeType.NAZAR_EMPOWERED] = {
            displayName = "Empowered Heal",
            upgradeTier = 1,
            disabled = true,
            halloweenKit = HalloweenKit.NAZAR,
            description = "+" .. tostring(HalloweenBalanceConfig.NAZAR_EMPOWERED_DAMAGE_PERCENT) .. "% empowered damage",
            hudDescription = "+" .. tostring(HalloweenBalanceConfig.NAZAR_EMPOWERED_DAMAGE_PERCENT) .. "% Empowered Damage",
            stat = {
                name = "Empowered Damage",
                unit = "%",
                amount = HalloweenBalanceConfig.NAZAR_EMPOWERED_DAMAGE_PERCENT
            }
        },
        [HalloweenUpgradeType.NAZAR_LIFEFORCE_ON_HIT] = {
            displayName = "Lifeforce on Hit",
            upgradeTier = 1,
            disabled = true,
            halloweenKit = HalloweenKit.NAZAR,
            description = "+" .. tostring(HalloweenBalanceConfig.NAZAR_LIFEFORCE_ON_HIT_PERCENT) .. "% life force from hits",
            hudDescription = "+" .. tostring(HalloweenBalanceConfig.NAZAR_LIFEFORCE_ON_HIT_PERCENT) .. "% Lifeforce on Hit",
            stat = {
                name = "Lifeforce on Hit",
                unit = "%",
                amount = HalloweenBalanceConfig.NAZAR_LIFEFORCE_ON_HIT_PERCENT
            }
        },
        [HalloweenUpgradeType.NAZAR_STACKING_EMPOWERED] = {
            displayName = "Stacking Empowered",
            upgradeTier = 2,
            hudDescription = "Stacking Empowered",
            unique = true,
            halloweenKit = HalloweenKit.NAZAR,
            description = "Empowered hits stack +" .. tostring(HalloweenBalanceConfig.NAZAR_STACKING_EMPOWERED_DAMAGE_PERCENT) .. "% damage"
        },
        [HalloweenUpgradeType.NAZAR_LIFE_FORCE_SHIELD] = {
            displayName = "Life Force Shield",
            upgradeTier = 2,
            hudDescription = "Life Force Shield",
            unique = true,
            halloweenKit = HalloweenKit.NAZAR,
            description = "Below " .. tostring(HalloweenBalanceConfig.NAZAR_LIFE_FORCE_SHIELD_THRESHOLD) .. "% health, life force takes the damage"
        },
        [HalloweenUpgradeType.KAIDA_COOLDOWN] = {
            displayName = "Summon Cooldown",
            disabled = true,
            upgradeTier = 1,
            description = "Summon cooldown -2s",
            maxStacks = 8,
            halloweenKit = HalloweenKit.SUMMONER,
            hudDescription = "-" .. tostring(HalloweenBalanceConfig.KAIDA_COOLDOWN_REDUCTION_SECONDS) .. " seconds Summon cooldown",
            stat = {
                name = "Summon Cooldown",
                unit = "s",
                amount = -HalloweenBalanceConfig.KAIDA_COOLDOWN_REDUCTION_SECONDS
            }
        },
        [HalloweenUpgradeType.KAIDA_RADIUS] = {
            displayName = "Summon Expansion",
            upgradeTier = 1,
            description = "Bigger Summon area",
            halloweenKit = HalloweenKit.SUMMONER,
            hudDescription = "+" .. tostring(HalloweenBalanceConfig.KAIDA_EXPANSION_PERCENT) .. "% Summon radius",
            stat = {
                name = "Summon Radius",
                unit = "%",
                amount = HalloweenBalanceConfig.KAIDA_EXPANSION_PERCENT
            }
        },
        [HalloweenUpgradeType.KAIDA_UNIQUE_FIRE] = {
            displayName = "Lingering Voidflame",
            upgradeTier = 1,
            description = "Summon leaves flames that burn enemies",
            hudDescription = "Lingering Voidflame",
            unique = true,
            halloweenKit = HalloweenKit.SUMMONER
        },
        [HalloweenUpgradeType.KAIDA_UNIQUE_LIFESTEAL] = {
            displayName = "Draconic Lifesteal",
            upgradeTier = 1,
            hudDescription = "Draconic Lifesteal",
            unique = true,
            halloweenKit = HalloweenKit.SUMMONER,
            description = "Heal " .. tostring(HalloweenBalanceConfig.KAIDA_UNIQUE_LIFESTEAL_HEAL_PER_HIT) .. " per enemy hit by Summon"
        },
        [HalloweenUpgradeType.KAIDA_UNIQUE_KNOCKBACK] = {
            displayName = "Summoning Force",
            upgradeTier = 1,
            hudDescription = "Summoning Force",
            unique = true,
            halloweenKit = HalloweenKit.SUMMONER,
            description = "Summon knocks enemies back and deals +" .. tostring(HalloweenBalanceConfig.KAIDA_UNIQUE_KNOCKBACK_DAMAGE_PERCENT) .. "% damage"
        },
        [HalloweenUpgradeType.SILAS_AURA_EFFECTIVENESS] = {
            displayName = "Aura Strength",
            upgradeTier = 1,
            halloweenKit = HalloweenKit.REBELLION_LEADER,
            description = "+" .. tostring(HalloweenBalanceConfig.SILAS_AURA_EFFECTIVENESS_PERCENT) .. "% aura strength per stack",
            hudDescription = "+" .. tostring(HalloweenBalanceConfig.SILAS_AURA_EFFECTIVENESS_PERCENT) .. "% Aura Strength",
            stat = {
                name = "Aura Strength",
                unit = "%",
                amount = HalloweenBalanceConfig.SILAS_AURA_EFFECTIVENESS_PERCENT
            }
        },
        [HalloweenUpgradeType.SILAS_AURA_RADIUS] = {
            displayName = "Aura Radius",
            upgradeTier = 1,
            halloweenKit = HalloweenKit.REBELLION_LEADER,
            description = "+" .. tostring(HalloweenBalanceConfig.SILAS_AURA_RADIUS_PERCENT) .. "% aura radius",
            hudDescription = "+" .. tostring(HalloweenBalanceConfig.SILAS_AURA_RADIUS_PERCENT) .. "% Aura Radius",
            stat = {
                name = "Aura Radius",
                unit = "%",
                amount = HalloweenBalanceConfig.SILAS_AURA_RADIUS_PERCENT
            }
        },
        [HalloweenUpgradeType.SILAS_AURA_DEBUFF] = {
            displayName = "Aura Debuff",
            upgradeTier = 2,
            description = "Spend Triumph stacks to weaken nearby enemies",
            hudDescription = "Aura Debuff",
            unique = true,
            disabled = true,
            halloweenKit = HalloweenKit.REBELLION_LEADER
        },
        [HalloweenUpgradeType.SILAS_AURA_BUFF] = {
            displayName = "Aura Buff",
            upgradeTier = 2,
            description = "Spend Triumph stacks to boost nearby allies",
            hudDescription = "Aura Buff",
            unique = true,
            halloweenKit = HalloweenKit.REBELLION_LEADER
        },
        [HalloweenUpgradeType.SILAS_DOUBLE_TRIUMPH] = {
            displayName = "Double Triumph",
            upgradeTier = 2,
            description = "2x Triumph stacks from kills and assists",
            hudDescription = "Double Triumph",
            unique = true,
            halloweenKit = HalloweenKit.REBELLION_LEADER
        },
        [HalloweenUpgradeType.DEATH_ADDER_COOLDOWN] = {
            displayName = "Sorceror Cooldown",
            disabled = true,
            upgradeTier = 1,
            halloweenKit = HalloweenKit.SORCERER,
            description = "Comet cooldown -" .. tostring(HalloweenBalanceConfig.DEATH_ADDER_COOLDOWN_REDUCTION_PERCENT) .. "%",
            hudDescription = "-" .. tostring(HalloweenBalanceConfig.DEATH_ADDER_COOLDOWN_REDUCTION_PERCENT) .. "% Comet Cooldown",
            stat = {
                name = "Comet Cooldown",
                unit = "%",
                amount = -HalloweenBalanceConfig.DEATH_ADDER_COOLDOWN_REDUCTION_PERCENT
            }
        },
        [HalloweenUpgradeType.DEATH_ADDER_DAMAGE] = {
            displayName = "Damage Increase",
            upgradeTier = 1,
            halloweenKit = HalloweenKit.SORCERER,
            description = "+" .. tostring(HalloweenBalanceConfig.DEATH_ADDER_DAMAGE_PERCENT) .. "% comet damage",
            hudDescription = "+" .. tostring(HalloweenBalanceConfig.DEATH_ADDER_DAMAGE_PERCENT) .. "% Comet Damage",
            stat = {
                name = "Comet Damage",
                unit = "%",
                amount = HalloweenBalanceConfig.DEATH_ADDER_DAMAGE_PERCENT
            }
        },
        [HalloweenUpgradeType.DEATH_ADDER_MULTI_SHOT] = {
            displayName = "Multi Shot",
            upgradeTier = 2,
            hudDescription = "Multi Shot",
            unique = true,
            halloweenKit = HalloweenKit.SORCERER,
            description = "Fire " .. tostring(HalloweenBalanceConfig.DEATH_ADDER_MULTI_SHOT_COUNT) .. " shots at once"
        },
        [HalloweenUpgradeType.DEATH_ADDER_BIG_SHOT] = {
            displayName = "Big Shot",
            upgradeTier = 2,
            description = "Fire one huge, high damage shot",
            hudDescription = "Big Shot",
            unique = true,
            halloweenKit = HalloweenKit.SORCERER
        },
        [HalloweenUpgradeType.DEATH_ADDER_FRAG_EXPLOSION] = {
            displayName = "Frag Explosion",
            upgradeTier = 2,
            hudDescription = "Frag Explosion",
            unique = true,
            halloweenKit = HalloweenKit.SORCERER,
            description = "Explosions split into " .. tostring(HalloweenBalanceConfig.DEATH_ADDER_FRAG_NUMBER) .. " smaller blasts"
        }
    }
}
