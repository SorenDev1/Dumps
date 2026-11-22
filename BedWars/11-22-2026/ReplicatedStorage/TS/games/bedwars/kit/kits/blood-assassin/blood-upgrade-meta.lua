-- https://lua.expert

local BloodUpgrade = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "blood-assassin", "blood-upgrade").BloodUpgrade

return {
    BloodUpgradeMeta = {
        [BloodUpgrade.DAMAGE] = {
            display = "Damage",
            initialValue = 2,
            baseValue = 0.5,
            maxValue = 10,
            description = function(p1) -- description | line: 7
                return "+" .. tostring(p1) .. " decay damage"
            end,
            summarize = function(p2) -- summarize | line: 10
                return (tostring(p2))
            end
        },
        [BloodUpgrade.ARMOR_PEN] = {
            display = "Armor Penetration",
            initialValue = 0,
            baseValue = 4.5,
            maxValue = 75,
            description = function(p3) -- description | line: 19
                return "+" .. tostring(p3) .. "% decay armor penetration"
            end,
            summarize = function(p4) -- summarize | line: 22
                return tostring(p4) .. "%"
            end
        },
        [BloodUpgrade.DURATION] = {
            display = "Duration",
            initialValue = 2,
            baseValue = 0.5,
            maxValue = 5,
            description = function(p5) -- description | line: 31
                return "+" .. tostring(p5) .. "s decay duration"
            end,
            summarize = function(p6) -- summarize | line: 34
                return tostring(p6) .. "s"
            end
        },
        [BloodUpgrade.TARGET_DAMAGE] = {
            display = "Target Damage",
            initialValue = 0,
            baseValue = 5,
            maxValue = 25,
            description = function(p7) -- description | line: 43
                return "+" .. tostring(p7) .. "% damage toward your active target"
            end,
            summarize = function(p8) -- summarize | line: 46
                return tostring(p8) .. "%"
            end
        },
        [BloodUpgrade.ASSASSIN_INSTINCT] = {
            display = "Assassin's Instinct",
            perk = true,
            description = function() -- description | line: 55
                return "Decay deals double damage to your active target"
            end
        },
        [BloodUpgrade.DARK_INSIGHT] = {
            display = "Dark Insight",
            perk = true,
            description = function() -- description | line: 62
                return "Heal for 50% of decay damage dealt"
            end
        },
        [BloodUpgrade.SERRATED_BLADE] = {
            display = "Serrated Blade",
            perk = true,
            description = function() -- description | line: 69
                return "+1 decay stack per attack and +20% decay damage"
            end
        },
        [BloodUpgrade.SILENCE] = {
            display = "Silence",
            perk = true,
            description = function() -- description | line: 76
                return "Any healing on decaying enemies is reduced by 75%"
            end
        },
        [BloodUpgrade.BOUNTY] = {
            display = "Bounty",
            perk = true,
            description = function() -- description | line: 83
                return "Killing your target will give you 2 emeralds"
            end
        },
        [BloodUpgrade.VULNERABLE] = {
            display = "Vulnerable",
            perk = true,
            description = function() -- description | line: 90
                return "Decaying enemies take +12% damage from all sources"
            end
        },
        [BloodUpgrade.THRILL_OF_THE_HUNT] = {
            display = "Thrill of the Hunt",
            perk = true,
            description = function() -- description | line: 97
                return "+15% move speed when moving toward decaying enemies"
            end
        },
        [BloodUpgrade.ABSOLUTION] = {
            display = "Absolution",
            perk = true,
            description = function() -- description | line: 104
                return "Your contract menu closes"
            end
        }
    }
}
