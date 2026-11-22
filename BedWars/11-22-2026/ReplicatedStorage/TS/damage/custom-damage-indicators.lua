-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.MagicalGirlRapierCrit = 0
t1[0] = "MagicalGirlRapierCrit"
self.EmeraldShield = 1
t1[1] = "EmeraldShield"
self.Nyx = 2
t1[2] = "Nyx"
self.EmpoweredDamage = 3
t1[3] = "EmpoweredDamage"
self.FrostArrow = 4
t1[4] = "FrostArrow"
self.FalconEye = 5
t1[5] = "FalconEye"
self.Crit = 6
t1[6] = "Crit"
self.HighCrit = 7
t1[7] = "HighCrit"
self.TrueDamage = 8
t1[8] = "TrueDamage"
self.FireSheep = 9
t1[9] = "FireSheep"
self.FrostBite = 10
t1[10] = "FrostBite"
self.WindWalkerDamage = 11
t1[11] = "WindWalkerDamage"
self.BlackholdBomb = 12
t1[12] = "BlackholdBomb"
self.MythicScythe = 13
t1[13] = "MythicScythe"
self.Rainbow1 = 14
t1[14] = "Rainbow1"
self.Rainbow2 = 15
t1[15] = "Rainbow2"
self.Rainbow3 = 16
t1[16] = "Rainbow3"
self.Rainbow4 = 17
t1[17] = "Rainbow4"
self.Rainbow5 = 18
t1[18] = "Rainbow5"
self.Rainbow6 = 19
t1[19] = "Rainbow6"
self.Rainbow7 = 20
t1[20] = "Rainbow7"
self.Rainbow8 = 21
t1[21] = "Rainbow8"
self.LightSwordSwing = 22
t1[22] = "LightSwordSwing"
self.MediumSwordSwing = 23
t1[23] = "MediumSwordSwing"
self.HeavySwordSwing = 24
t1[24] = "HeavySwordSwing"

return {
    CustomDamageIndicator = self,
    CustomDamageIndicators = {
        [self.MagicalGirlRapierCrit] = {
            gradientRotation = 45,
            image = BedwarsImageId.CARD_CRITICAL_HIT,
            color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 199, 48)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 140, 84))
            }),
            imageColor = Color3.fromRGB(255, 199, 48)
        },
        [self.EmeraldShield] = {
            color = Color3.fromRGB(255, 196, 46),
            image = images.match_mechanics.status_effects.crit_image,
            imageColor = Color3.fromRGB(255, 196, 46)
        },
        [self.Nyx] = {
            gradientRotation = 165,
            image = images.kits.midnight.mythic_scythe_image,
            color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, ColorUtil.hexColor(13558527)),
                ColorSequenceKeypoint.new(1, ColorUtil.hexColor(12904703))
            })
        },
        [self.EmpoweredDamage] = {
            color = Color3.fromRGB(73, 18, 132)
        },
        [self.FrostArrow] = {
            gradientRotation = 165,
            image = images.match_mechanics.status_effects.frost_status_icon,
            color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(135, 181, 255)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(85, 159, 255))
            })
        },
        [self.FalconEye] = {
            gradientRotation = 45,
            image = BedwarsImageId.CARD_CRITICAL_HIT,
            color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 199, 48)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 140, 84))
            }),
            imageColor = Color3.fromRGB(255, 199, 48)
        },
        [self.Crit] = {
            color = Color3.fromRGB(255, 196, 46),
            image = images.match_mechanics.status_effects.crit_image,
            imageColor = Color3.fromRGB(255, 196, 46)
        },
        [self.HighCrit] = {
            color = Color3.fromRGB(255, 196, 46),
            image = images.match_mechanics.status_effects.high_crit_image,
            imageColor = Color3.fromRGB(255, 196, 46)
        },
        [self.TrueDamage] = {
            color = ColorUtil.WHITE
        },
        [self.FireSheep] = {
            color = ColorSequence.new(Color3.fromRGB(240, 117, 18), Color3.fromRGB(199, 84, 235))
        },
        [self.FrostBite] = {
            gradientRotation = 165,
            image = images.match_mechanics.status_effects.frost_status_icon,
            color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(135, 181, 255)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(85, 159, 255))
            })
        },
        [self.WindWalkerDamage] = {
            color = Color3.fromRGB(255, 255, 255),
            image = images.kits.wind_walker.wind_walker_damage_image
        },
        [self.BlackholdBomb] = {
            color = Color3.fromRGB(55, 55, 55)
        },
        [self.MythicScythe] = {
            gradientRotation = 165,
            image = images.kits.midnight.mythic_scythe_image,
            color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, ColorUtil.hexColor(13558527)),
                ColorSequenceKeypoint.new(1, ColorUtil.hexColor(12904703))
            })
        },
        [self.Rainbow1] = {
            color = Color3.fromRGB(255, 115, 115)
        },
        [self.Rainbow2] = {
            color = Color3.fromRGB(255, 188, 105)
        },
        [self.Rainbow3] = {
            color = Color3.fromRGB(251, 255, 124)
        },
        [self.Rainbow4] = {
            color = Color3.fromRGB(150, 255, 129)
        },
        [self.Rainbow5] = {
            color = Color3.fromRGB(101, 201, 255)
        },
        [self.Rainbow6] = {
            color = Color3.fromRGB(140, 120, 255)
        },
        [self.Rainbow7] = {
            color = Color3.fromRGB(255, 139, 255)
        },
        [self.Rainbow8] = {
            color = Color3.fromRGB(255, 255, 255)
        },
        [self.LightSwordSwing] = {
            color = Color3.fromRGB(255, 64, 61)
        },
        [self.MediumSwordSwing] = {
            color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 64, 61)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(240, 207, 56))
            })
        },
        [self.HeavySwordSwing] = {
            color = Color3.fromRGB(255, 115, 54)
        }
    }
}
