-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local EasterEggRarity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "events", "egg-hunt-types", "egg-rarity-type").EasterEggRarity
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.TEAM_WORK_EGG = "team_work_egg"
t1.team_work_egg = "TEAM_WORK_EGG"
self.SWORD_EGG = "sword_egg"
t1.sword_egg = "SWORD_EGG"
self.DANCE_PARTY_EGG = "dance_party_egg"
t1.dance_party_egg = "DANCE_PARTY_EGG"
self.ENCHANT_EGG = "enchant_egg"
t1.enchant_egg = "ENCHANT_EGG"
self.FRIENDSHIP_EGG = "friendship_egg"
t1.friendship_egg = "FRIENDSHIP_EGG"
self.DEVIL_EGG = "devil_egg"
t1.devil_egg = "DEVIL_EGG"
self.CRACKED_EGG = "cracked_egg"
t1.cracked_egg = "CRACKED_EGG"
self.TITAN_EGG = "titan_egg"
t1.titan_egg = "TITAN_EGG"
self.SKY_EGG = "sky_egg"
t1.sky_egg = "SKY_EGG"
self.FALL_EGG = "fall_egg"
t1.fall_egg = "FALL_EGG"
self.BURNT_EGG = "burnt_egg"
t1.burnt_egg = "BURNT_EGG"
self.SHEER_EGG = "sheer_egg"
t1.sheer_egg = "SHEER_EGG"
self.LOBBY_EGG = "lobby_egg"
t1.lobby_egg = "LOBBY_EGG"
self.VOID_TRIBUTE_EGG = "void_tribute_egg"
t1.void_tribute_egg = "VOID_TRIBUTE_EGG"
self.VOID_EYE_EGG = "void_eye_egg"
t1.void_eye_egg = "VOID_EYE_EGG"
self.DOZEN_EGG = "dozen_egg"
t1.dozen_egg = "DOZEN_EGG"
self.TITAN_DANCE_EGG = "titan_dance_egg"
t1.titan_dance_egg = "TITAN_DANCE_EGG"
self.ROTTEN_EGG = "rotten_egg"
t1.rotten_egg = "ROTTEN_EGG"

return {
    EggHunt2026Egg = self,
    EggHunt2026EggMeta = {
        [self.TEAM_WORK_EGG] = {
            name = "Team Work Egg",
            order = 0,
            image = images.events.egg_hunt.team_work_egg_image,
            rarity = EasterEggRarity.EASY
        },
        [self.SWORD_EGG] = {
            name = "Sword Egg",
            image = "rbxassetid://13031413351",
            order = 1,
            rarity = EasterEggRarity.EASY
        },
        [self.DANCE_PARTY_EGG] = {
            name = "Dance Party Egg",
            order = 2,
            image = images.events.egg_hunt.dance_party_egg_image,
            rarity = EasterEggRarity.EASY
        },
        [self.ENCHANT_EGG] = {
            name = "Enchant Egg",
            order = 3,
            image = images.events.egg_hunt.enchant_egg_image,
            rarity = EasterEggRarity.EASY
        },
        [self.FRIENDSHIP_EGG] = {
            name = "Friendship Egg",
            order = 4,
            image = images.events.egg_hunt.friendship_egg_image,
            rarity = EasterEggRarity.MEDIUM
        },
        [self.DEVIL_EGG] = {
            name = "Deviled Egg",
            order = 5,
            image = images.events.egg_hunt.devil_egg_image,
            rarity = EasterEggRarity.MEDIUM
        },
        [self.CRACKED_EGG] = {
            name = "Cracked Egg",
            order = 6,
            image = images.events.egg_hunt.cracked_egg_image,
            rarity = EasterEggRarity.HARD
        },
        [self.LOBBY_EGG] = {
            name = "Lobby Egg",
            order = 7,
            image = images.events.egg_hunt.lobby_egg_image,
            rarity = EasterEggRarity.HARD
        },
        [self.TITAN_EGG] = {
            name = "Titan Egg",
            order = 8,
            image = images.events.egg_hunt.titan_egg_image,
            rarity = EasterEggRarity.HARD
        },
        [self.SKY_EGG] = {
            name = "Sky Egg",
            order = 9,
            image = images.items.easter_egg_projectile_image,
            rarity = EasterEggRarity.HARD
        },
        [self.FALL_EGG] = {
            name = "Fragile Egg",
            order = 10,
            image = images.events.egg_hunt.fall_egg_image,
            rarity = EasterEggRarity.EASY_MYSTERY
        },
        [self.BURNT_EGG] = {
            name = "Burnt Egg",
            order = 11,
            image = images.events.egg_hunt.burnt_egg_image,
            rarity = EasterEggRarity.EASY_MYSTERY
        },
        [self.ROTTEN_EGG] = {
            name = "Rotten Egg",
            order = 12,
            image = images.events.egg_hunt.rotten_egg_image,
            rarity = EasterEggRarity.EASY_MYSTERY
        },
        [self.SHEER_EGG] = {
            name = "Shear Egg",
            order = 13,
            image = images.events.egg_hunt.sheer_egg_image,
            rarity = EasterEggRarity.EASY_MYSTERY
        },
        [self.VOID_EYE_EGG] = {
            name = "Void's Eye Egg",
            order = 14,
            image = images.events.egg_hunt.void_eye_egg_image,
            rarity = EasterEggRarity.HARD_MYSTERY
        },
        [self.VOID_TRIBUTE_EGG] = {
            name = "Void's Reclaim Egg",
            order = 15,
            image = images.events.egg_hunt.void_tribute_egg_image,
            rarity = EasterEggRarity.HARD_MYSTERY
        },
        [self.DOZEN_EGG] = {
            name = "Dozen Egg",
            order = 16,
            image = images.events.egg_hunt.dozen_egg_image,
            rarity = EasterEggRarity.HARD_MYSTERY
        },
        [self.TITAN_DANCE_EGG] = {
            name = "Titan Disco Egg",
            order = 17,
            image = images.events.egg_hunt.titan_dance_egg_image,
            rarity = EasterEggRarity.HARD_MYSTERY
        }
    }
}
