-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {
    [BedwarsKit.BARBARIAN] = true,
    [BedwarsKit.DASHER] = true,
    [BedwarsKit.FROSTY_HAMMER] = true,
    [BedwarsKit.TINKER] = true,
    [BedwarsKit.SUMMONER] = true,
    [BedwarsKit.VOID_KNIGHT] = true,
    [BedwarsKit.GUN_BLADE] = true,
    [BedwarsKit.ICE_QUEEN] = true,
    [BedwarsKit.EMBER] = true,
    [BedwarsKit.LUMEN] = true,
    [BedwarsKit.WIZARD] = true,
    [BedwarsKit.ICE_MAGE] = true,
    [BedwarsKit.MAGE] = true
}
local t2 = {}
local self = setmetatable({}, {
    __index = t2
})

self.SWORD = "SWORD"
t2.SWORD = "SWORD"
self.GREAT_HAMMER = "GREAT_HAMMER"
t2.GREAT_HAMMER = "GREAT_HAMMER"
self.SCYTHE = "SCYTHE"
t2.SCYTHE = "SCYTHE"
self.DAGGER = "DAGGER"
t2.DAGGER = "DAGGER"
self.GAUNTLETS = "GAUNTLETS"
t2.GAUNTLETS = "GAUNTLETS"

local t5 = {
    [self.SWORD] = {
        name = "Sword",
        description = "Ordinary, classic, traditional sword",
        image = images.weapons.sword.big_wood_sword_image
    },
    [self.GREAT_HAMMER] = {
        name = "Great Hammer",
        description = "Slower attack speed but more damage and knockback",
        image = images.weapons.great_hammer.great_hammer_image
    },
    [self.SCYTHE] = {
        name = "Scythe",
        description = "Attacks all targets in front",
        image = BedwarsImageId.WOOD_SCYTHE
    },
    [self.DAGGER] = {
        name = "Dagger",
        description = "Sharp and Small. Low damage but faster attack speed",
        image = BedwarsImageId.WOOD_DAGGER
    },
    [self.GAUNTLETS] = {
        name = "Gauntlets",
        description = "Consecutive attacks deals more damage",
        image = images.weapons.gauntlets.gauntlets_image
    }
}

return {
    getWeaponMeta = function(p1) -- getWeaponMeta | line: 66
        -- upvalues: t5 (copy)
        return t5[p1]
    end,
    KitWithCustomWeapon = t1,
    WeaponType = self,
    weapons = t5
}
