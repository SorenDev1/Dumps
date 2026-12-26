-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsKitDifficulty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "difficulty", "bedwars-kit-difficulty").BedwarsKitDifficulty
local HalloweenKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-2025-kits").HalloweenKit
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {
    [HalloweenKit.WHISPER] = {
        name = "Whisper",
        description = "Are you sure?",
        kitClass = nil,
        hiddenInShop = true,
        disableInLobby = true,
        disableKitRenting = true,
        difficulty = BedwarsKitDifficulty.NONE,
        renderImage = BedwarsImageId.OWL_KIT_RENDER,
        modelName = BedwarsKit.OWL
    },
    [HalloweenKit.MELODY] = {
        name = "Melody",
        description = "Be nice and play as a support",
        kitClass = nil,
        hiddenInShop = true,
        disableInLobby = true,
        disableKitRenting = true,
        difficulty = BedwarsKitDifficulty.NONE,
        renderImage = images.kits.melody.kit_melody_render,
        modelName = BedwarsKit.MELODY
    },
    [HalloweenKit.SUMMONER] = {
        name = "Kaida",
        description = "Kaida",
        kitClass = nil,
        hiddenInShop = true,
        disableInLobby = true,
        disableKitRenting = true,
        difficulty = BedwarsKitDifficulty.NONE,
        renderImage = images.kits.summoner.kit_summoner_render,
        modelName = BedwarsKit.SUMMONER
    },
    [HalloweenKit.NAZAR] = {
        name = "Nazar",
        description = "Nazar",
        kitClass = nil,
        hiddenInShop = true,
        disableInLobby = true,
        disableKitRenting = true,
        difficulty = BedwarsKitDifficulty.NONE,
        renderImage = images.kits.nazar.kit_nazar_render,
        modelName = BedwarsKit.NAZAR
    },
    [HalloweenKit.REBELLION_LEADER] = {
        name = "Silas",
        description = "Silas",
        kitClass = nil,
        hiddenInShop = true,
        disableInLobby = true,
        disableKitRenting = true,
        difficulty = BedwarsKitDifficulty.NONE,
        renderImage = images.kits.rebellion_leader.kit_rebellion_leader_render,
        modelName = BedwarsKit.REBELLION_LEADER
    },
    [HalloweenKit.SORCERER] = {
        name = "Death Adder",
        description = "Death Adder",
        kitClass = nil,
        hiddenInShop = true,
        disableInLobby = true,
        disableKitRenting = true,
        difficulty = BedwarsKitDifficulty.NONE,
        renderImage = images.kits.sorcerer.kit_sorcerer_render,
        modelName = BedwarsKit.SORCERER
    },
    [HalloweenKit.NONE] = {
        name = "None",
        description = "Play with nothing",
        kitClass = nil,
        hiddenInShop = true,
        disableInLobby = true,
        disableKitRenting = true,
        difficulty = BedwarsKitDifficulty.NONE,
        renderImage = images.kits.melody.kit_melody_render
    }
}
local t2 = {
    [HalloweenKit.NONE] = ItemType.STONE_SWORD,
    [HalloweenKit.WHISPER] = ItemType.WHISPER_FEATHER,
    [HalloweenKit.MELODY] = ItemType.SUPER_GUITAR,
    [HalloweenKit.NAZAR] = ItemType.STONE_GAUNTLETS,
    [HalloweenKit.SUMMONER] = ItemType.SUMMONER_CLAW_1,
    [HalloweenKit.REBELLION_LEADER] = ItemType.STONE_SWORD,
    [HalloweenKit.SORCERER] = ItemType.STONE_SWORD
}

return {
    getHalloweenKitMeta = function(p1) -- getHalloweenKitMeta | line: 97
        -- upvalues: t1 (copy)
        return t1[p1]
    end,
    HalloweenKitMeta = t1,
    HalloweenKitWeapon = t2
}
