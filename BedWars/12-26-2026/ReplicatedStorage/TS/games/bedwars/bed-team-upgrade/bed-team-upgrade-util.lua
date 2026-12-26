-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local BedTeamUpgrade = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bed-team-upgrade", "bed-team-upgrade-type").BedTeamUpgrade
local t1 = {
    PlayerHighlightDuration = 10,
    BedAlarmRadius = 35,
    BedAlarmTriggeredDuration = 5
}
local t2 = {
    [BedTeamUpgrade.BED_ALARM] = {
        name = "Bed Alarm",
        description = "Alerts you when enemies are near your bed!",
        cost = 2,
        icon = BedwarsImageId.BED_ALARM_ICON
    },
    [BedTeamUpgrade.BED_SHIELD] = {
        name = "Bed Barrier",
        description = "Generates an energy barrier that protects your base from projectiles for 3 minutes.",
        cost = 5,
        duration = 3,
        icon = BedwarsImageId.BED_SHIELD_ICON
    }
}

return {
    getBedTeamUpgradeDefinition = function(p1) -- getBedTeamUpgradeDefinition | line: 30
        -- upvalues: t2 (copy)
        return t2[p1]
    end,
    BedTeamUpgradeUtil = t1,
    BedTeamUpgrades = t2
}
