-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitServer = src.KnitClient, src.KnitServer
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local TeamUpgrade = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "team-upgrade", "team-upgrade-type").TeamUpgrade
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {
    [TeamUpgrade.ARMOR] = {
        name = "Armor Protection",
        order = 2,
        icon = images.ui.hud.upgrades.legacy_armor_upgrade_icon,
        tiers = {
            {
                cost = 8,
                value = 0.2,
                description = "+20% Armor Bonus"
            },
            {
                cost = 16,
                value = 0.4,
                description = "+40% Armor Bonus"
            },
            {
                cost = 20,
                value = 0.6,
                description = "+60% Armor Bonus"
            }
        }
    },
    [TeamUpgrade.DAMAGE] = {
        name = "Sword Sharpness",
        order = 3,
        icon = images.ui.hud.upgrades.legacy_damage_upgrade_icon,
        tiers = {
            {
                cost = 10,
                value = 0.2,
                description = "+20% Damage"
            },
            {
                cost = 20,
                value = 0.35,
                description = "+35% Damage"
            }
        }
    },
    [TeamUpgrade.BREAK_SPEED] = {
        name = "Break Speed",
        order = 4,
        icon = images.ui.hud.break_speed_icon,
        tiers = {
            {
                cost = 10,
                value = 0.25,
                description = "+25% Break Damage"
            },
            {
                cost = 10,
                value = 0.5,
                description = "+50% Break Damage"
            },
            {
                cost = 20,
                value = 0.75,
                description = "+75% Break Damage"
            },
            {
                cost = 30,
                value = 1,
                description = "+100% Break Damage"
            }
        }
    }
}
local t2 = {
    [TeamUpgrade.TEAM_GENERATOR] = {
        name = "Team Generator",
        order = 1,
        icon = images.game_modes.survival.survival_plunder_upgrade_icon,
        tiers = {
            {
                cost = 4,
                value = 0.5,
                description = "+50% Speed"
            },
            {
                cost = 8,
                value = 1,
                description = "+100% Speed"
            },
            {
                cost = 12,
                value = 1.5,
                description = "Spawn Emeralds"
            }
        }
    },
    [TeamUpgrade.ARMOR] = {
        name = "Armor Protection",
        order = 2,
        icon = images.ui.hud.upgrades.legacy_armor_upgrade_icon,
        tiers = {
            {
                cost = 4,
                value = 0.2,
                description = "+20% Armor Bonus"
            },
            {
                cost = 8,
                value = 0.4,
                description = "+40% Armor Bonus"
            },
            {
                cost = 20,
                value = 0.6,
                description = "+60% Armor Bonus"
            }
        }
    },
    [TeamUpgrade.DAMAGE] = {
        name = "Sword Sharpness",
        order = 3,
        icon = images.ui.hud.upgrades.legacy_damage_upgrade_icon,
        tiers = {
            {
                cost = 6,
                value = 0.2,
                description = "+20% Damage"
            },
            {
                cost = 12,
                value = 0.35,
                description = "+35% Damage"
            }
        }
    },
    [TeamUpgrade.BREAK_SPEED] = {
        name = "Break Speed",
        order = 4,
        icon = images.ui.hud.break_speed_icon,
        tiers = {
            {
                cost = 3,
                value = 0.15,
                description = "+15% Break Damage"
            },
            {
                cost = 6,
                value = 0.4,
                description = "+40% Break Damage"
            }
        }
    }
}
local t3 = {
    [TeamUpgrade.TEAM_GENERATOR] = {
        name = "Team Gen",
        order = 1,
        icon = images.ui.hud.generators.team_generator_icon,
        tiers = {
            {
                cost = 4,
                value = 0.5,
                description = "+50% Speed"
            },
            {
                cost = 8,
                value = 1,
                description = "+100% Speed"
            },
            {
                cost = 16,
                value = 1.5,
                description = "Spawn Emeralds"
            }
        }
    },
    [TeamUpgrade.DIAMOND_GENERATOR] = {
        name = "Diamond Gen",
        order = 2,
        icon = images.ui.hud.generators.diamond_generator_icon,
        tiers = {
            {
                cost = 3,
                value = 50,
                description = "Spawn Diamonds"
            },
            {
                cost = 6,
                value = 38,
                description = "+25% Speed"
            },
            {
                cost = 10,
                value = 25,
                description = "+50% Speed"
            }
        }
    },
    [TeamUpgrade.DAMAGE] = {
        name = "Damage",
        order = 3,
        icon = images.ui.hud.upgrades.bedwars_damage_upgrade_icon,
        tiers = {
            {
                cost = 5,
                value = 0.05,
                description = "+5% Damage"
            },
            {
                cost = 10,
                value = 0.1,
                description = "+10% Damage"
            },
            {
                cost = 18,
                value = 0.2,
                description = "+20% Damage"
            }
        }
    },
    [TeamUpgrade.ARMOR] = {
        name = "Armor",
        order = 4,
        icon = images.ui.hud.upgrades.bedwars_armor_upgrade_icon,
        tiers = {
            {
                cost = 4,
                value = 0.1,
                description = "+10% Armor"
            },
            {
                cost = 8,
                value = 0.2,
                description = "+20% Armor"
            },
            {
                cost = 20,
                value = 0.3,
                description = "+30% Armor"
            }
        }
    },
    [TeamUpgrade.BREAK_SPEED] = {
        name = "Break Speed",
        order = 5,
        icon = images.ui.hud.break_speed_icon,
        tiers = {
            {
                cost = 3,
                value = 0.25,
                description = "+25% Break Damage"
            },
            {
                cost = 6,
                value = 0.5,
                description = "+50% Break Damage"
            },
            {
                cost = 15,
                value = 0.75,
                description = "+75% Break Damage"
            }
        }
    }
}
local t4 = {
    [TeamUpgrade.DIAMOND_GENERATOR] = {
        name = "Diamond Gen",
        order = 2,
        icon = images.ui.hud.generators.diamond_generator_icon,
        tiers = {
            {
                cost = 4,
                value = 66.66666666666667,
                description = "Spawn Diamonds"
            },
            {
                cost = 8,
                value = 53.33333333333333,
                description = "+25% Speed"
            },
            {
                cost = 12,
                value = 44.44444444444444,
                description = "+50% Speed"
            },
            {
                cost = 500,
                value = 0.6599999999999999,
                description = "+9999% Speed"
            }
        }
    },
    [TeamUpgrade.DAMAGE] = {
        name = "Damage",
        order = 3,
        icon = images.ui.hud.upgrades.bedwars_damage_upgrade_icon,
        tiers = {
            {
                cost = 5,
                value = 0.05,
                description = "+5% Damage"
            },
            {
                cost = 10,
                value = 0.1,
                description = "+10% Damage"
            },
            {
                cost = 18,
                value = 0.2,
                description = "+20% Damage"
            },
            {
                cost = 500,
                value = 99.99,
                description = "+9999% Damage"
            }
        }
    },
    [TeamUpgrade.ARMOR] = {
        name = "Armor",
        order = 4,
        icon = images.ui.hud.upgrades.bedwars_armor_upgrade_icon,
        tiers = {
            {
                cost = 4,
                value = 0.1,
                description = "+10% Armor"
            },
            {
                cost = 8,
                value = 0.2,
                description = "+20% Armor"
            },
            {
                cost = 20,
                value = 0.3,
                description = "+30% Armor"
            },
            {
                cost = 500,
                value = 0.99,
                description = "+99% Armor"
            }
        }
    },
    [TeamUpgrade.BREAK_SPEED] = {
        name = "Break Speed",
        order = 4,
        icon = images.ui.hud.break_speed_icon,
        tiers = {
            {
                cost = 3,
                value = 0.3,
                description = "+30% Break Damage"
            },
            {
                cost = 6,
                value = 0.6,
                description = "+60% Break Damage"
            },
            {
                cost = 12,
                value = 1.2,
                description = "+120% Break Damage"
            },
            {
                cost = 500,
                value = 99.99,
                description = "+9999% Break Damage"
            }
        }
    }
}
local t5 = {
    [TeamUpgrade.DAMAGE] = {
        name = "Damage",
        order = 1,
        icon = images.ui.hud.upgrades.bedwars_damage_upgrade_icon,
        tiers = {
            {
                cost = 5,
                value = 0.05,
                description = "+5% Damage"
            },
            {
                cost = 10,
                value = 0.1,
                description = "+10% Damage"
            },
            {
                cost = 18,
                value = 0.2,
                description = "+20% Damage"
            }
        }
    },
    [TeamUpgrade.ARMOR] = {
        name = "Armor",
        order = 2,
        icon = images.ui.hud.upgrades.bedwars_armor_upgrade_icon,
        tiers = {
            {
                cost = 4,
                value = 0.1,
                description = "+10% Armor"
            },
            {
                cost = 8,
                value = 0.2,
                description = "+20% Armor"
            },
            {
                cost = 20,
                value = 0.3,
                description = "+30% Armor"
            }
        }
    },
    [TeamUpgrade.SURVIVAL_BED_UPGRADE] = {
        name = "Bed Upgrade",
        order = 3,
        icon = images.ui.hud.upgrades.bedwars_armor_upgrade_icon,
        tiers = {
            {
                cost = 4,
                value = 0.1,
                description = "+100 Bed Health"
            },
            {
                cost = 8,
                value = 0.2,
                description = "+200 Bed Health"
            },
            {
                cost = 16,
                value = 0.3,
                description = "+400 Bed Health"
            }
        }
    },
    [TeamUpgrade.SURVIVAL_PLUNDER_UPGRADE] = {
        name = "Pillage",
        order = 4,
        icon = images.game_modes.survival.survival_plunder_upgrade_icon,
        tiers = {
            {
                cost = 4,
                value = 0.1,
                description = "Enemy drops Iron On death, increase luck"
            },
            {
                cost = 8,
                value = 0.2,
                description = "+100% loot, increase luck"
            },
            {
                cost = 16,
                value = 0.3,
                description = "Enemy has a chance to drop emerald, increase luck"
            }
        }
    }
}
local getTeamUpgradeMetaForQueue

local function getTeamUpgradeDefinition(p1) -- line: 474
    -- upvalues: getTeamUpgradeMetaForQueue (ref)
    return getTeamUpgradeMetaForQueue()[p1]
end

function getTeamUpgradeMetaForQueue() -- line: 478
    -- upvalues: DeviceUtil (copy), KnitClient (copy), KnitServer (copy), RunService (copy), getQueueMeta (copy), QueueType (copy), t1 (copy), t2 (copy), t3 (copy), t4 (copy), t5 (copy)
    if DeviceUtil.isHoarceKat() then
        return t3
    end

    local v2 = if RunService:IsClient() then KnitClient.Controllers.MatchController:getQueueType() else KnitServer.Services.MatchService:getQueueType()

    if v2 then
        if getQueueMeta(v2).ogTeamUpgradeOverride then
            return t2
        end

        if getQueueMeta(v2).hyperGenGamemode then
            return t4
        end

        if v2 == QueueType.SURVIVAL then
            return t5
        end

        if v2 == QueueType.MINE_WARS then
            return t1
        end
    end

    return t3
end

local function getTeamUpgradesForQueue() -- line: 502
    -- upvalues: v1 (copy), TeamUpgrade (copy), getTeamUpgradeMetaForQueue (ref)
    local t6 = {}
    local n1 = 0

    for v3, v4 in (v1.values(TeamUpgrade)) do
        local _ = v3 - 1

        if getTeamUpgradeMetaForQueue()[v4] ~= nil == true then
            n1 += 1
            t6[n1] = v4
        end
    end

    return t6
end

local function getSortedTeamUpgrades() -- line: 520
    -- upvalues: getTeamUpgradeMetaForQueue (ref), getTeamUpgradesForQueue (copy)
    local v5 = getTeamUpgradesForQueue()

    local function v6(p2, p3) -- line: 522
        -- upvalues: getTeamUpgradeMetaForQueue (ref)
        return getTeamUpgradeMetaForQueue()[p2].order > getTeamUpgradeMetaForQueue()[p3].order
    end

    table.sort(v5, v6)

    return v5
end

local function isAtMaxTeamUpgradeTier(p4, p5) -- line: 530
    -- upvalues: v1 (copy), getTeamUpgradeMetaForQueue (ref)
    local v7 = getTeamUpgradeMetaForQueue()[p5]

    if v7 then
        return p4 + 1 > #v1.values(v7.tiers)
    end

    return false
end

return {
    getTeamUpgradeDefinition = getTeamUpgradeDefinition,
    getTeamUpgradeMetaForQueue = getTeamUpgradeMetaForQueue,
    getTeamUpgradesForQueue = getTeamUpgradesForQueue,
    getSortedTeamUpgrades = getSortedTeamUpgrades,
    isAtMaxTeamUpgradeTier = isAtMaxTeamUpgradeTier,
    MineWarTeamUpgrades = t1,
    OGTeamUpgrades = t2
}
