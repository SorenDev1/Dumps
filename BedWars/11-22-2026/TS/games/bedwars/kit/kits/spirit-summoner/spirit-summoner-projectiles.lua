-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local SummonedSpiritType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "spirit-summoner", "summoned-spirit-type").SummonedSpiritType

return {
    SpiritSummonerProjectile = {
        [SummonedSpiritType.ATTACK] = {
            fireDelaySec = 0.8,
            maxStrengthChargeSec = 0,
            projectileType = function() -- projectileType | line: 8
                return "attack_spirit"
            end,
            thirdPerson = {
                fireAnimation = AnimationType.WIZARD_BALL_CAST
            },
            launchSound = { GameSound.ATTACK_SPIRIT_THROW }
        },
        [SummonedSpiritType.HEAL] = {
            fireDelaySec = 0.8,
            maxStrengthChargeSec = 0,
            projectileType = function() -- projectileType | line: 19
                return "heal_spirit"
            end,
            thirdPerson = {
                fireAnimation = AnimationType.WIZARD_BALL_CAST
            },
            launchSound = { GameSound.HEAL_SPIRIT_THROW }
        }
    }
}
