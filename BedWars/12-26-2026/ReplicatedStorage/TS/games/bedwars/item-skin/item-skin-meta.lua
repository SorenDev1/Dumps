-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BreakBlockDamageType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BreakBlockDamageType
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local StringUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").StringUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local TeamColorHex = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "team", "team-color-hex").TeamColorHex
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local CrateItemRarity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-item-rarity").CrateItemRarity
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local ItemSkinType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "item-skin-types").ItemSkinType

local function setAllBlockHitSounds(p1) -- line: 15
    -- upvalues: BreakBlockDamageType (copy), v1 (copy)
    local v2 = v1.values(BreakBlockDamageType)
    local t1 = {}

    for i = 1, #v2 do
        local v3 = v2[i]
        local v4 = i - 1

        t1[v3] = p1
    end

    return t1
end

local t2 = {
    [ItemSkinType.SNAP_TRAP_CHROMA] = {
        skinTag = "chroma",
        kitSkinOnly = true,
        itemType = ItemType.SNAP_TRAP
    },
    [ItemSkinType.SNAP_TRAP_PEARLESCENT] = {
        skinTag = "pearlescent",
        kitSkinOnly = true,
        itemType = ItemType.SNAP_TRAP
    },
    [ItemSkinType.VENOM_TRAP_CHROMA] = {
        skinTag = "chroma",
        kitSkinOnly = true,
        itemType = ItemType.VENOM_TRAP
    },
    [ItemSkinType.VENOM_TRAP_PEARLESCENT] = {
        skinTag = "pearlescent",
        kitSkinOnly = true,
        itemType = ItemType.VENOM_TRAP
    },
    [ItemSkinType.EXPLOSIVE_TRAP_CHROMA] = {
        skinTag = "chroma",
        kitSkinOnly = true,
        itemType = ItemType.EXPLOSIVE_TRAP
    },
    [ItemSkinType.EXPLOSIVE_TRAP_PEARLESCENT] = {
        skinTag = "pearlescent",
        kitSkinOnly = true,
        itemType = ItemType.EXPLOSIVE_TRAP
    },
    [ItemSkinType.MINER_PICKAXE_SPACE] = {
        skinTag = "space",
        itemType = ItemType.MINER_PICKAXE
    },
    [ItemSkinType.MINER_PICKAXE_WINTER] = {
        skinTag = "winter",
        itemType = ItemType.MINER_PICKAXE
    },
    [ItemSkinType.MINER_SHOVEL_SUMMER] = {
        skinTag = "summer",
        itemType = ItemType.MINER_PICKAXE
    },
    [ItemSkinType.CAMERA_TURRET_VAMPIRE] = {
        skinTag = "vampire",
        itemType = ItemType.CAMERA_TURRET,
        projectileSourceOverrides = {
            launchSound = { GameSound.TURRET_VAMPIE_SHOOT }
        }
    },
    [ItemSkinType.CAMERA_TURRET_LUNAR] = {
        skinTag = "lunar",
        itemType = ItemType.CAMERA_TURRET
    },
    [ItemSkinType.CAMERA_TURRET_CREAM_SODA] = {
        skinTag = "cream_soda",
        itemType = ItemType.CAMERA_TURRET,
        projectileSourceOverrides = {
            launchSound = {
                GameSound.TURRET_CREAM_SODA_SHOOT_1,
                GameSound.TURRET_CREAM_SODA_SHOOT_2,
                GameSound.TURRET_CREAM_SODA_SHOOT_3,
                GameSound.TURRET_CREAM_SODA_SHOOT_4
            }
        }
    },
    [ItemSkinType.CAMERA_TURRET_STARRYSOLDIER] = {
        skinTag = "starrysoldier",
        itemType = ItemType.CAMERA_TURRET,
        projectileSourceOverrides = {
            launchSound = { GameSound.TURRET_STARRYSOLDIER_SHOOT_1 }
        }
    },
    [ItemSkinType.TABLET_VAMPIRE] = {
        skinTag = "vampire",
        itemType = ItemType.TABLET
    },
    [ItemSkinType.TABLET_LUNAR] = {
        skinTag = "lunar",
        itemType = ItemType.TABLET
    },
    [ItemSkinType.TABLET_CREAM_SODA] = {
        skinTag = "cream_soda",
        itemType = ItemType.TABLET
    },
    [ItemSkinType.TABLET_STARRYSOLDIER] = {
        skinTag = "starrysoldier",
        itemType = ItemType.TABLET
    },
    [ItemSkinType.LASSO_GOLD_VICTORIOUS_COWGIRL] = {
        skinTag = "gold_victorious_cowgirl",
        kitSkinOnly = true,
        itemType = ItemType.LASSO
    },
    [ItemSkinType.LASSO_PLATINUM_VICTORIOUS_COWGIRL] = {
        skinTag = "platinum_victorious_cowgirl",
        kitSkinOnly = true,
        itemType = ItemType.LASSO
    },
    [ItemSkinType.LASSO_DIAMOND_VICTORIOUS_COWGIRL] = {
        skinTag = "diamond_victorious_cowgirl",
        kitSkinOnly = true,
        itemType = ItemType.LASSO
    },
    [ItemSkinType.LASSO_EMERALD_VICTORIOUS_COWGIRL] = {
        skinTag = "emerald_victorious_cowgirl",
        kitSkinOnly = true,
        itemType = ItemType.LASSO
    },
    [ItemSkinType.LASSO_NIGHTMARE_VICTORIOUS_COWGIRL] = {
        skinTag = "nightmare_victorious_cowgirl",
        kitSkinOnly = true,
        itemType = ItemType.LASSO
    },
    [ItemSkinType.LASSO_MUMMY] = {
        skinTag = "mummy",
        itemType = ItemType.LASSO
    },
    [ItemSkinType.CANNON_GHOST] = {
        skinTag = "ghost",
        itemType = ItemType.CANNON
    },
    [ItemSkinType.GUMDROP_CHROMA] = {
        skinTag = "chroma",
        itemType = ItemType.GUMDROP_BOUNCE_PAD
    },
    [ItemSkinType.CANNON_DEEPSEA] = {
        skinTag = "deepsea",
        itemType = ItemType.CANNON,
        davey = {
            cannonFireSound = GameSound.DEEPSEA_CANNON_LAUNCH
        }
    },
    [ItemSkinType.GUITAR_ROCKSTAR] = {
        skinTag = "rockstar",
        itemType = ItemType.GUITAR
    },
    [ItemSkinType.PIE_SPIRIT] = {
        skinTag = "spirit",
        itemType = ItemType.PIE
    },
    [ItemSkinType.APPLE_SPIRIT] = {
        skinTag = "spirit",
        itemType = ItemType.APPLE
    },
    [ItemSkinType.PIE_VALENTINE] = {
        skinTag = "valentine",
        itemType = ItemType.PIE
    },
    [ItemSkinType.APPLE_VALENTINE] = {
        skinTag = "valentine",
        itemType = ItemType.APPLE
    },
    [ItemSkinType.GOLDEN_APPLE_VALENTINE] = {
        skinTag = "valentine",
        itemType = ItemType.GOLDEN_APPLE
    },
    [ItemSkinType.FEATHER_BOW_DEMON_EMPRESS_VANESSA] = {
        skinTag = "demon_empress_vanessa",
        itemType = ItemType.FEATHER_BOW
    },
    [ItemSkinType.WOOD_CROSSBOW_DEMON_EMPRESS_VANESSA] = {
        skinTag = "demon_empress_vanessa",
        kitSkinOnly = true,
        itemType = ItemType.WOOD_CROSSBOW
    },
    [ItemSkinType.WOOD_BOW_DEMON_EMPRESS_VANESSA] = {
        skinTag = "demon_empress_vanessa",
        kitSkinOnly = true,
        itemType = ItemType.WOOD_BOW
    },
    [ItemSkinType.EMERALD_DAO_VICTORIOUS] = {
        skinTag = "victorious",
        itemType = ItemType.EMERALD_DAO
    },
    [ItemSkinType.DIAMOND_DAO_VICTORIOUS] = {
        skinTag = "victorious",
        itemType = ItemType.DIAMOND_DAO
    },
    [ItemSkinType.IRON_DAO_VICTORIOUS] = {
        skinTag = "victorious",
        itemType = ItemType.IRON_DAO
    },
    [ItemSkinType.STONE_DAO_VICTORIOUS] = {
        skinTag = "victorious",
        itemType = ItemType.STONE_DAO
    },
    [ItemSkinType.WOOD_DAO_VICTORIOUS] = {
        skinTag = "victorious",
        itemType = ItemType.WOOD_DAO
    },
    [ItemSkinType.WOOD_DAO_SNOW_RABBIT] = {
        skinTag = "snow_rabbit",
        itemType = ItemType.WOOD_DAO
    },
    [ItemSkinType.STONE_DAO_SNOW_RABBIT] = {
        skinTag = "snow_rabbit",
        itemType = ItemType.STONE_DAO
    },
    [ItemSkinType.IRON_DAO_SNOW_RABBIT] = {
        skinTag = "snow_rabbit",
        itemType = ItemType.IRON_DAO
    },
    [ItemSkinType.DIAMOND_DAO_SNOW_RABBIT] = {
        skinTag = "snow_rabbit",
        itemType = ItemType.DIAMOND_DAO
    },
    [ItemSkinType.EMERALD_DAO_SNOW_RABBIT] = {
        skinTag = "snow_rabbit",
        itemType = ItemType.EMERALD_DAO
    },
    [ItemSkinType.EMERALD_DAO_TIGER] = {
        skinTag = "tiger",
        itemType = ItemType.EMERALD_DAO
    },
    [ItemSkinType.DIAMOND_DAO_TIGER] = {
        skinTag = "tiger",
        itemType = ItemType.DIAMOND_DAO
    },
    [ItemSkinType.IRON_DAO_TIGER] = {
        skinTag = "tiger",
        itemType = ItemType.IRON_DAO
    },
    [ItemSkinType.STONE_DAO_TIGER] = {
        skinTag = "tiger",
        itemType = ItemType.STONE_DAO
    },
    [ItemSkinType.WOOD_DAO_TIGER] = {
        skinTag = "tiger",
        itemType = ItemType.WOOD_DAO
    },
    [ItemSkinType.RAGEBLADE_VICTORIOUS] = {
        skinTag = "victorious",
        itemType = ItemType.RAGEBLADE
    },
    [ItemSkinType.RAGEBLADE_DEEP_VOID] = {
        skinTag = "deep_void",
        itemType = ItemType.RAGEBLADE
    },
    [ItemSkinType.RAGEBLADE_CORRUPTED] = {
        skinTag = "corrupted",
        itemType = ItemType.RAGEBLADE
    },
    [ItemSkinType.RAGEBLADE_DYNASTY] = {
        skinTag = "dynasty",
        itemType = ItemType.RAGEBLADE
    },
    [ItemSkinType.ICE_SWORD_TIGER_BRAWLER] = {
        skinTag = "tiger_brawler",
        itemType = ItemType.ICE_SWORD
    },
    [ItemSkinType.NECROMANCER_STAFF_CHRISTMAS] = {
        skinTag = "christmas",
        itemType = ItemType.NECROMANCER_STAFF
    },
    [ItemSkinType.NECROMANCER_STAFF_WRECKED] = {
        skinTag = "cryptwrecked",
        itemType = ItemType.NECROMANCER_STAFF
    },
    [ItemSkinType.SILENTNIGHT_SPIRIT_DAGGER] = {
        skinTag = "silentnight",
        itemType = ItemType.SPIRIT_DAGGER
    },
    [ItemSkinType.SILENTNIGHT_SPIRIT_DAGGER_LEFT] = {
        skinTag = "silentnight",
        itemType = ItemType.SPIRIT_DAGGER_LEFT
    },
    [ItemSkinType.GOLD_VICTORIOUS_SPIRIT_DAGGER] = {
        skinTag = "gold_victorious",
        itemType = ItemType.SPIRIT_DAGGER
    },
    [ItemSkinType.GOLD_VICTORIOUS_SPIRIT_DAGGER_LEFT] = {
        skinTag = "gold_victorious",
        itemType = ItemType.SPIRIT_DAGGER_LEFT
    },
    [ItemSkinType.PLATINUM_VICTORIOUS_SPIRIT_DAGGER] = {
        skinTag = "platinum_victorious",
        itemType = ItemType.SPIRIT_DAGGER
    },
    [ItemSkinType.PLATINUM_VICTORIOUS_SPIRIT_DAGGER_LEFT] = {
        skinTag = "platinum_victorious",
        itemType = ItemType.SPIRIT_DAGGER_LEFT
    },
    [ItemSkinType.DIAMOND_VICTORIOUS_SPIRIT_DAGGER] = {
        skinTag = "diamond_victorious",
        itemType = ItemType.SPIRIT_DAGGER
    },
    [ItemSkinType.DIAMOND_VICTORIOUS_SPIRIT_DAGGER_LEFT] = {
        skinTag = "diamond_victorious",
        itemType = ItemType.SPIRIT_DAGGER_LEFT
    },
    [ItemSkinType.NIGHTMARE_VICTORIOUS_SPIRIT_DAGGER] = {
        skinTag = "nightmare_victorious",
        itemType = ItemType.SPIRIT_DAGGER
    },
    [ItemSkinType.NIGHTMARE_VICTORIOUS_SPIRIT_DAGGER_LEFT] = {
        skinTag = "nightmare_victorious",
        itemType = ItemType.SPIRIT_DAGGER_LEFT
    },
    [ItemSkinType.DODO_SPIRIT_DAGGER] = {
        skinTag = "dodo",
        itemType = ItemType.SPIRIT_DAGGER
    },
    [ItemSkinType.DODO_SPIRIT_DAGGER_LEFT] = {
        skinTag = "dodo",
        itemType = ItemType.SPIRIT_DAGGER_LEFT
    },
    [ItemSkinType.RAGEBLADE_BUNNY] = {
        skinTag = "bunny",
        itemType = ItemType.RAGEBLADE
    },
    [ItemSkinType.GOLD_VICTORIOUS_CANNON] = {
        skinTag = "gold_victorious",
        itemType = ItemType.CANNON,
        davey = {
            cannonFireSound = GameSound.CANNON_FIRE_VICTORIOUS_GOLD
        }
    },
    [ItemSkinType.PLATINUM_VICTORIOUS_CANNON] = {
        skinTag = "platinum_victorious",
        itemType = ItemType.CANNON,
        davey = {
            cannonFireSound = GameSound.CANNON_FIRE_VICTORIOUS_PLATINUM
        }
    },
    [ItemSkinType.DIAMOND_VICTORIOUS_CANNON] = {
        skinTag = "diamond_victorious",
        itemType = ItemType.CANNON,
        davey = {
            cannonFireSound = GameSound.CANNON_FIRE_VICTORIOUS_DIAMOND
        }
    },
    [ItemSkinType.EMERALD_VICTORIOUS_CANNON] = {
        skinTag = "emerald_victorious",
        itemType = ItemType.CANNON,
        davey = {
            cannonFireSound = GameSound.CANNON_FIRE_VICTORIOUS_EMERALD
        }
    },
    [ItemSkinType.NIGHTMARE_VICTORIOUS_CANNON] = {
        skinTag = "nightmare_victorious",
        itemType = ItemType.CANNON,
        davey = {
            cannonFireSound = GameSound.CANNON_FIRE_VICTORIOUS_NIGHTMARE
        }
    },
    [ItemSkinType.EMERALD_DAO_CURSED] = {
        skinTag = "cursed",
        itemType = ItemType.EMERALD_DAO
    },
    [ItemSkinType.DIAMOND_DAO_CURSED] = {
        skinTag = "cursed",
        itemType = ItemType.DIAMOND_DAO
    },
    [ItemSkinType.IRON_DAO_CURSED] = {
        skinTag = "cursed",
        itemType = ItemType.IRON_DAO
    },
    [ItemSkinType.STONE_DAO_CURSED] = {
        skinTag = "cursed",
        itemType = ItemType.STONE_DAO
    },
    [ItemSkinType.WOOD_DAO_CURSED] = {
        skinTag = "cursed",
        itemType = ItemType.WOOD_DAO
    },
    [ItemSkinType.WARLOCK_STAFF_CHRISTMAS_SPIRIT] = {
        skinTag = "christmas_spirit",
        itemType = ItemType.WARLOCK_STAFF
    },
    [ItemSkinType.GUITAR_HOLIDAY_COZY] = {
        skinTag = "holiday_cozy",
        itemType = ItemType.GUITAR
    },
    [ItemSkinType.FLOWER_BOW_FROST_QUEEN] = {
        skinTag = "frost_queen",
        itemType = ItemType.FLOWER_BOW
    },
    [ItemSkinType.FLOWER_CROSSBOW_FROST_QUEEN] = {
        skinTag = "frost_queen",
        itemType = ItemType.FLOWER_CROSSBOW
    },
    [ItemSkinType.FLOWER_HEADHUNTER_FROST_QUEEN] = {
        skinTag = "frost_queen",
        itemType = ItemType.FLOWER_HEADHUNTER
    },
    [ItemSkinType.INFERNAL_SABER_KRAMPUS] = {
        skinTag = "krampus",
        itemType = ItemType.INFERNAL_SABER
    },
    [ItemSkinType.WOOD_BOW_LUNAR_DRAGON] = {
        skinTag = "lunar_dragon",
        kitSkinOnly = true,
        itemType = ItemType.WOOD_BOW
    },
    [ItemSkinType.TACTICAL_CROSSBOW_LUNAR_DRAGON] = {
        skinTag = "lunar_dragon",
        itemType = ItemType.TACTICAL_CROSSBOW
    },
    [ItemSkinType.TACTICAL_HEADHUNTER_LUNAR_DRAGON] = {
        skinTag = "lunar_dragon",
        itemType = ItemType.TACTICAL_HEADHUNTER
    },
    [ItemSkinType.WOOD_BOW_VALENTINE_VANESSA] = {
        skinTag = "valentine",
        kitSkinOnly = true,
        itemType = ItemType.WOOD_BOW
    },
    [ItemSkinType.WOOD_CROSSBOW_VALENTINE_VANESSA] = {
        skinTag = "valentine",
        kitSkinOnly = true,
        itemType = ItemType.WOOD_CROSSBOW
    },
    [ItemSkinType.HEADHUNTER_VALENTINE_VANESSA] = {
        skinTag = "valentine",
        kitSkinOnly = true,
        itemType = ItemType.HEADHUNTER
    },
    [ItemSkinType.OWL_ORB_FIRE] = {
        skinTag = "owl_fire",
        itemType = ItemType.OWL_ORB
    },
    [ItemSkinType.ICE_SWORD_BUNNY] = {
        skinTag = "bunny",
        itemType = ItemType.ICE_SWORD
    },
    [ItemSkinType.GOLD_VICTORIOUS_FLOWER_BOW] = {
        skinTag = "gold_victorious",
        itemType = ItemType.FLOWER_BOW
    },
    [ItemSkinType.PLATINUM_VICTORIOUS_FLOWER_BOW] = {
        skinTag = "platinum_victorious",
        itemType = ItemType.FLOWER_BOW
    },
    [ItemSkinType.DIAMOND_VICTORIOUS_FLOWER_BOW] = {
        skinTag = "diamond_victorious",
        itemType = ItemType.FLOWER_BOW
    },
    [ItemSkinType.EMERALD_VICTORIOUS_FLOWER_BOW] = {
        skinTag = "emerald_victorious",
        itemType = ItemType.FLOWER_BOW
    },
    [ItemSkinType.NIGHTMARE_VICTORIOUS_FLOWER_BOW] = {
        skinTag = "nightmare_victorious",
        itemType = ItemType.FLOWER_BOW
    },
    [ItemSkinType.GOLD_VICTORIOUS_FLOWER_CROSSBOW] = {
        skinTag = "gold_victorious",
        itemType = ItemType.FLOWER_CROSSBOW
    },
    [ItemSkinType.PLATINUM_VICTORIOUS_FLOWER_CROSSBOW] = {
        skinTag = "platinum_victorious",
        itemType = ItemType.FLOWER_CROSSBOW
    },
    [ItemSkinType.DIAMOND_VICTORIOUS_FLOWER_CROSSBOW] = {
        skinTag = "diamond_victorious",
        itemType = ItemType.FLOWER_CROSSBOW
    },
    [ItemSkinType.EMERALD_VICTORIOUS_FLOWER_CROSSBOW] = {
        skinTag = "emerald_victorious",
        itemType = ItemType.FLOWER_CROSSBOW
    },
    [ItemSkinType.NIGHTMARE_VICTORIOUS_FLOWER_CROSSBOW] = {
        skinTag = "nightmare_victorious",
        itemType = ItemType.FLOWER_CROSSBOW
    },
    [ItemSkinType.GOLD_VICTORIOUS_FLOWER_HEADHUNTER] = {
        skinTag = "gold_victorious",
        itemType = ItemType.FLOWER_HEADHUNTER
    },
    [ItemSkinType.PLATINUM_VICTORIOUS_FLOWER_HEADHUNTER] = {
        skinTag = "platinum_victorious",
        itemType = ItemType.FLOWER_HEADHUNTER
    },
    [ItemSkinType.DIAMOND_VICTORIOUS_FLOWER_HEADHUNTER] = {
        skinTag = "diamond_victorious",
        itemType = ItemType.FLOWER_HEADHUNTER
    },
    [ItemSkinType.EMERALD_VICTORIOUS_FLOWER_HEADHUNTER] = {
        skinTag = "emerald_victorious",
        itemType = ItemType.FLOWER_HEADHUNTER
    },
    [ItemSkinType.NIGHTMARE_VICTORIOUS_FLOWER_HEADHUNTER] = {
        skinTag = "nightmare_victorious",
        itemType = ItemType.FLOWER_HEADHUNTER
    },
    [ItemSkinType.HEADHUNTER_DEMON_EMPRESS] = {
        skinTag = "demon_empress",
        kitSkinOnly = true,
        itemType = ItemType.HEADHUNTER
    },
    [ItemSkinType.HEADHUNTER_GOLD] = {
        name = "Gold Headhunter",
        skinTag = "gold",
        itemType = ItemType.HEADHUNTER,
        projectileSourceOverrides = {
            launchSound = {
                GameSound.HEADHUNTER_GOLD_SHOT_1,
                GameSound.HEADHUNTER_GOLD_SHOT_2,
                GameSound.HEADHUNTER_GOLD_SHOT_3,
                GameSound.HEADHUNTER_GOLD_SHOT_4
            }
        }
    },
    [ItemSkinType.BOW_GOLD] = {
        name = "Golden Bow",
        skinTag = "gold",
        itemType = ItemType.WOOD_BOW
    },
    [ItemSkinType.CROSSBOW_GOLD] = {
        name = "Golden Crossbow",
        skinTag = "gold",
        itemType = ItemType.WOOD_CROSSBOW,
        projectileSourceOverrides = {
            launchSound = {
                GameSound.CROSSBOW_GOLD_SHOT_1,
                GameSound.CROSSBOW_GOLD_SHOT_2,
                GameSound.CROSSBOW_GOLD_SHOT_3,
                GameSound.CROSSBOW_GOLD_SHOT_4
            }
        }
    },
    [ItemSkinType.WIZARD_STAFF_ANNIVERSARY] = {
        skinTag = "anniversary",
        itemType = ItemType.WIZARD_STAFF
    },
    [ItemSkinType.WIZARD_STAFF_2_ANNIVERSARY] = {
        skinTag = "anniversary",
        itemType = ItemType.WIZARD_STAFF_2
    },
    [ItemSkinType.WIZARD_STAFF_3_ANNIVERSARY] = {
        skinTag = "anniversary",
        itemType = ItemType.WIZARD_STAFF_3
    },
    [ItemSkinType.INFERNAL_SHIELD_SUMMER] = {
        skinTag = "anniversary",
        itemType = ItemType.INFERNAL_SHIELD
    },
    [ItemSkinType.FISHING_ROD_1_SPIRIT] = {
        skinTag = "spirit_fisher",
        itemType = ItemType.FISHING_ROD_1,
        projectileSourceOverrides = {
            launchSound = { GameSound.SPIRIT_FISHER_CAST_ROD }
        }
    },
    [ItemSkinType.FISHING_ROD_2_SPIRIT] = {
        skinTag = "spirit_fisher",
        itemType = ItemType.FISHING_ROD_2,
        projectileSourceOverrides = {
            launchSound = { GameSound.SPIRIT_FISHER_CAST_ROD }
        }
    },
    [ItemSkinType.FISHING_ROD_3_SPIRIT] = {
        skinTag = "spirit_fisher",
        itemType = ItemType.FISHING_ROD_3,
        projectileSourceOverrides = {
            launchSound = { GameSound.SPIRIT_FISHER_CAST_ROD }
        }
    },
    [ItemSkinType.FISHING_ROD_1_CHROMA] = {
        skinTag = "chroma_fisher",
        itemType = ItemType.FISHING_ROD_1
    },
    [ItemSkinType.FISHING_ROD_2_CHROMA] = {
        skinTag = "chroma_fisher",
        itemType = ItemType.FISHING_ROD_2
    },
    [ItemSkinType.FISHING_ROD_3_CHROMA] = {
        skinTag = "chroma_fisher",
        itemType = ItemType.FISHING_ROD_3
    },
    [ItemSkinType.GUITAR_SIREN] = {
        skinTag = "siren",
        itemType = ItemType.GUITAR
    },
    [ItemSkinType.FISH_TANK_WOOD_CHAINSAW] = {
        skinTag = "fish_tank",
        itemType = ItemType.TINKER_WOOD_CHAINSAW
    },
    [ItemSkinType.FISH_TANK_IRON_CHAINSAW] = {
        skinTag = "fish_tank",
        itemType = ItemType.TINKER_IRON_CHAINSAW
    },
    [ItemSkinType.FISH_TANK_DIAMOND_CHAINSAW] = {
        skinTag = "fish_tank",
        itemType = ItemType.TINKER_DIAMOND_CHAINSAW
    },
    [ItemSkinType.FISH_TANK_EMERALD_CHAINSAW] = {
        skinTag = "fish_tank",
        itemType = ItemType.TINKER_EMERALD_CHAINSAW
    },
    [ItemSkinType.FISH_TANK_VOID_CHAINSAW] = {
        skinTag = "fish_tank",
        itemType = ItemType.TINKER_VOID_CHAINSAW
    },
    [ItemSkinType.GOLD_VICTORIOUS_WIZARD_STAFF] = {
        skinTag = "gold_victorious",
        itemType = ItemType.WIZARD_STAFF
    },
    [ItemSkinType.GOLD_VICTORIOUS_WIZARD_STAFF_2] = {
        skinTag = "gold_victorious",
        itemType = ItemType.WIZARD_STAFF_2
    },
    [ItemSkinType.GOLD_VICTORIOUS_WIZARD_STAFF_3] = {
        skinTag = "gold_victorious",
        itemType = ItemType.WIZARD_STAFF_3
    },
    [ItemSkinType.PLATINUM_VICTORIOUS_WIZARD_STAFF] = {
        skinTag = "platinum_victorious",
        itemType = ItemType.WIZARD_STAFF
    },
    [ItemSkinType.PLATINUM_VICTORIOUS_WIZARD_STAFF_2] = {
        skinTag = "platinum_victorious",
        itemType = ItemType.WIZARD_STAFF_2
    },
    [ItemSkinType.PLATINUM_VICTORIOUS_WIZARD_STAFF_3] = {
        skinTag = "platinum_victorious",
        itemType = ItemType.WIZARD_STAFF_3
    },
    [ItemSkinType.DIAMOND_VICTORIOUS_WIZARD_STAFF] = {
        skinTag = "diamond_victorious",
        itemType = ItemType.WIZARD_STAFF
    },
    [ItemSkinType.DIAMOND_VICTORIOUS_WIZARD_STAFF_2] = {
        skinTag = "diamond_victorious",
        itemType = ItemType.WIZARD_STAFF_2
    },
    [ItemSkinType.DIAMOND_VICTORIOUS_WIZARD_STAFF_3] = {
        skinTag = "diamond_victorious",
        itemType = ItemType.WIZARD_STAFF_3
    },
    [ItemSkinType.EMERALD_VICTORIOUS_WIZARD_STAFF] = {
        skinTag = "emerald_victorious",
        itemType = ItemType.WIZARD_STAFF
    },
    [ItemSkinType.EMERALD_VICTORIOUS_WIZARD_STAFF_2] = {
        skinTag = "emerald_victorious",
        itemType = ItemType.WIZARD_STAFF_2
    },
    [ItemSkinType.EMERALD_VICTORIOUS_WIZARD_STAFF_3] = {
        skinTag = "emerald_victorious",
        itemType = ItemType.WIZARD_STAFF_3
    },
    [ItemSkinType.NIGHTMARE_VICTORIOUS_WIZARD_STAFF] = {
        skinTag = "nightmare_victorious",
        itemType = ItemType.WIZARD_STAFF
    },
    [ItemSkinType.NIGHTMARE_VICTORIOUS_WIZARD_STAFF_2] = {
        skinTag = "nightmare_victorious",
        itemType = ItemType.WIZARD_STAFF_2
    },
    [ItemSkinType.NIGHTMARE_VICTORIOUS_WIZARD_STAFF_3] = {
        skinTag = "nightmare_victorious",
        itemType = ItemType.WIZARD_STAFF_3
    },
    [ItemSkinType.LIFE_BOW_MUMMY] = {
        skinTag = "mummy",
        itemType = ItemType.LIFE_BOW,
        projectileSourceOverrides = {
            launchSound = { GameSound.MUMMY_LIFE_BOW_SHOT },
            hitSounds = {
                {
                    GameSound.MUMMY_LIFE_ARROW_HIT_1,
                    GameSound.MUMMY_LIFE_ARROW_HIT_2
                }
            }
        }
    },
    [ItemSkinType.LIFE_CROSSBOW_MUMMY] = {
        skinTag = "mummy",
        itemType = ItemType.LIFE_CROSSBOW,
        projectileSourceOverrides = {
            launchSound = { GameSound.MUMMY_LIFE_BOW_SHOT },
            hitSounds = {
                {
                    GameSound.MUMMY_LIFE_ARROW_HIT_1,
                    GameSound.MUMMY_LIFE_ARROW_HIT_2
                }
            }
        }
    },
    [ItemSkinType.LIFE_HEADHUNTER_MUMMY] = {
        skinTag = "mummy",
        itemType = ItemType.LIFE_HEADHUNTER,
        projectileSourceOverrides = {
            launchSound = { GameSound.MUMMY_LIFE_HEADHUNTER_SHOT },
            hitSounds = {
                {
                    GameSound.MUMMY_LIFE_ARROW_HIT_1,
                    GameSound.MUMMY_LIFE_ARROW_HIT_2
                }
            }
        }
    },
    [ItemSkinType.FALCONER_SAILOR_BOW] = {
        skinTag = "sailor",
        kitSkinOnly = true,
        itemType = ItemType.FALCONER_BOW
    },
    [ItemSkinType.FALCONER_SAILOR_CROSSBOW] = {
        skinTag = "sailor",
        kitSkinOnly = true,
        itemType = ItemType.FALCONER_CROSSBOW
    },
    [ItemSkinType.FALCONER_SAILOR_HEADHUNTER] = {
        skinTag = "sailor",
        kitSkinOnly = true,
        itemType = ItemType.FALCONER_HEADHUNTER
    },
    [ItemSkinType.HOLIDAY_BLACK_MARKET_SHOP] = {
        skinTag = "holiday",
        itemType = ItemType.BLACK_MARKET_SHOP
    },
    [ItemSkinType.HALLOWEEN_BLACK_MARKET_SHOP] = {
        skinTag = "halloween",
        itemType = ItemType.BLACK_MARKET_SHOP
    },
    [ItemSkinType.TIDAL_BLACK_MARKET_SHOP] = {
        skinTag = "tidal",
        itemType = ItemType.BLACK_MARKET_SHOP
    },
    [ItemSkinType.HEAVENLY_SWORD_FESTIVE_LUMEN] = {
        skinTag = "festive_lumen",
        itemType = ItemType.HEAVENLY_SWORD
    },
    [ItemSkinType.LASSO_WRANGLER_REINDEER_LASSY] = {
        skinTag = "wrangler_reindeer_lassy",
        itemType = ItemType.LASSO
    },
    [ItemSkinType.NUTCRACKER_HAMMER] = {
        skinTag = "nutcracker",
        itemType = ItemType.HAMMER
    },
    [ItemSkinType.CHRISTMAS_DRAWBRIDGE] = {
        skinTag = "nutcracker",
        itemType = ItemType.DRAWBRIDGE
    },
    [ItemSkinType.CHRISTMAS_SCAFFOLD] = {
        skinTag = "nutcracker",
        itemType = ItemType.SCAFFOLD
    },
    [ItemSkinType.GOLD_VICTORIOUS_TRITON] = {
        skinTag = "gold_victorious",
        itemType = ItemType.HARPOON
    },
    [ItemSkinType.PLATINUM_VICTORIOUS_TRITON] = {
        skinTag = "platinum_victorious",
        itemType = ItemType.HARPOON
    },
    [ItemSkinType.DIAMOND_VICTORIOUS_TRITON] = {
        skinTag = "diamond_victorious",
        itemType = ItemType.HARPOON
    },
    [ItemSkinType.EMERALD_VICTORIOUS_TRITON] = {
        skinTag = "emerald_victorious",
        itemType = ItemType.HARPOON
    },
    [ItemSkinType.NIGHTMARE_VICTORIOUS_TRITON] = {
        skinTag = "nightmare_victorious",
        itemType = ItemType.HARPOON
    },
    [ItemSkinType.DEMON_TRITON] = {
        skinTag = "demon_triton",
        itemType = ItemType.HARPOON
    },
    [ItemSkinType.NOCTIUM_BLADE_ICE] = {
        skinTag = "ice_emperor",
        itemType = ItemType.NOCTIUM_BLADE
    },
    [ItemSkinType.NOCTIUM_BLADE_2_ICE] = {
        skinTag = "ice_emperor",
        itemType = ItemType.NOCTIUM_BLADE_2
    },
    [ItemSkinType.NOCTIUM_BLADE_3_ICE] = {
        skinTag = "ice_emperor",
        itemType = ItemType.NOCTIUM_BLADE_3
    },
    [ItemSkinType.NOCTIUM_BLADE_4_ICE] = {
        skinTag = "ice_emperor",
        itemType = ItemType.NOCTIUM_BLADE_4
    },
    [ItemSkinType.NOCTIUM_BLADE_PUMPKIN] = {
        skinTag = "pumpkin_emperor",
        itemType = ItemType.NOCTIUM_BLADE
    },
    [ItemSkinType.NOCTIUM_BLADE_2_PUMPKIN] = {
        skinTag = "pumpkin_emperor",
        itemType = ItemType.NOCTIUM_BLADE_2
    },
    [ItemSkinType.NOCTIUM_BLADE_3_PUMPKIN] = {
        skinTag = "pumpkin_emperor",
        itemType = ItemType.NOCTIUM_BLADE_3
    },
    [ItemSkinType.NOCTIUM_BLADE_4_PUMPKIN] = {
        skinTag = "pumpkin_emperor",
        itemType = ItemType.NOCTIUM_BLADE_4
    },
    [ItemSkinType.SPIRIT_STAFF_EASTER] = {
        skinTag = "easter",
        itemType = ItemType.SPIRIT_STAFF
    },
    [ItemSkinType.TEARBLOOM_FLOWER_EASTER] = {
        skinTag = "easter",
        itemType = ItemType.TEARBLOOM_FLOWER
    },
    [ItemSkinType.CRYSTALHEART_FLOWER_EASTER] = {
        skinTag = "easter",
        itemType = ItemType.CRYSTALHEART_FLOWER
    },
    [ItemSkinType.SOULVINE_FLOWER_EASTER] = {
        skinTag = "easter",
        itemType = ItemType.SOULVINE_FLOWER
    },
    [ItemSkinType.SPIRIT_GRENADE] = {
        skinTag = "spirit",
        itemType = ItemType.CLUSTER_BOMB
    },
    [ItemSkinType.VOID_ADETUNDE_HAMMER] = {
        skinTag = "void",
        itemType = ItemType.FROSTY_HAMMER
    },
    [ItemSkinType.VOID_ADETUNDE_CRYSTAL] = {
        skinTag = "void",
        itemType = ItemType.FROST_CRYSTAL
    },
    [ItemSkinType.LASSO_LIFEGUARD] = {
        skinTag = "lifeguard",
        itemType = ItemType.LASSO
    },
    [ItemSkinType.WOOD_GUN_BLADE_SUMMMER] = {
        skinTag = "summer",
        itemType = ItemType.WOOD_GUN_BLADE
    },
    [ItemSkinType.STONE_GUN_BLADE_SUMMMER] = {
        skinTag = "summer",
        itemType = ItemType.STONE_GUN_BLADE
    },
    [ItemSkinType.IRON_GUN_BLADE_SUMMMER] = {
        skinTag = "summer",
        itemType = ItemType.IRON_GUN_BLADE
    },
    [ItemSkinType.DIAMOND_GUN_BLADE_SUMMMER] = {
        skinTag = "summer",
        itemType = ItemType.DIAMOND_GUN_BLADE
    },
    [ItemSkinType.EMERALD_GUN_BLADE_SUMMMER] = {
        skinTag = "summer",
        itemType = ItemType.EMERALD_GUN_BLADE
    },
    [ItemSkinType.WOOD_GUN_BLADE_HALLOWEEN] = {
        skinTag = "HALLOWEEN",
        itemType = ItemType.WOOD_GUN_BLADE
    },
    [ItemSkinType.STONE_GUN_BLADE_HALLOWEEN] = {
        skinTag = "HALLOWEEN",
        itemType = ItemType.STONE_GUN_BLADE
    },
    [ItemSkinType.IRON_GUN_BLADE_HALLOWEEN] = {
        skinTag = "HALLOWEEN",
        itemType = ItemType.IRON_GUN_BLADE
    },
    [ItemSkinType.DIAMOND_GUN_BLADE_HALLOWEEN] = {
        skinTag = "HALLOWEEN",
        itemType = ItemType.DIAMOND_GUN_BLADE
    },
    [ItemSkinType.EMERALD_GUN_BLADE_HALLOWEEN] = {
        skinTag = "HALLOWEEN",
        itemType = ItemType.EMERALD_GUN_BLADE
    },
    [ItemSkinType.WOOD_BOW_VICTORIOUS_GOLD] = {
        skinTag = "victorious",
        kitSkinOnly = true,
        itemType = ItemType.WOOD_BOW,
        projectileSourceOverrides = {
            launchOverlaySound = GameSound.VICTORIOUS_PROJECTILE_LAUNCHOVERLAY_GOLD,
            launchSoundConfig = {
                launchOverlayPitch = NumberRange.new(1, 1.1)
            }
        }
    },
    [ItemSkinType.TACTICAL_CROSSBOW_VICTORIOUS_GOLD] = {
        skinTag = "victorious",
        itemType = ItemType.TACTICAL_CROSSBOW,
        projectileSourceOverrides = {
            launchOverlaySound = GameSound.VICTORIOUS_PROJECTILE_LAUNCHOVERLAY_GOLD,
            launchSoundConfig = {
                launchOverlayPitch = NumberRange.new(1, 1.1)
            }
        }
    },
    [ItemSkinType.TACTICAL_HEADHUNTER_VICTORIOUS_GOLD] = {
        skinTag = "victorious",
        itemType = ItemType.TACTICAL_HEADHUNTER,
        projectileSourceOverrides = {
            launchOverlaySound = GameSound.VICTORIOUS_PROJECTILE_LAUNCHOVERLAY_GOLD,
            launchSoundConfig = {
                launchOverlayPitch = NumberRange.new(1, 1.1)
            }
        }
    },
    [ItemSkinType.WOOD_BOW_VICTORIOUS_PLATINUM] = {
        skinTag = "victorious",
        kitSkinOnly = true,
        itemType = ItemType.WOOD_BOW,
        projectileSourceOverrides = {
            launchOverlaySound = GameSound.VICTORIOUS_PROJECTILE_LAUNCHOVERLAY_PLATINUM,
            launchSoundConfig = {
                launchOverlayPitch = NumberRange.new(1, 1.1)
            }
        }
    },
    [ItemSkinType.TACTICAL_CROSSBOW_VICTORIOUS_PLATINUM] = {
        skinTag = "victorious",
        itemType = ItemType.TACTICAL_CROSSBOW,
        projectileSourceOverrides = {
            launchOverlaySound = GameSound.VICTORIOUS_PROJECTILE_LAUNCHOVERLAY_PLATINUM,
            launchSoundConfig = {
                launchOverlayPitch = NumberRange.new(1, 1.1)
            }
        }
    },
    [ItemSkinType.TACTICAL_HEADHUNTER_VICTORIOUS_PLATINUM] = {
        skinTag = "victorious",
        itemType = ItemType.TACTICAL_HEADHUNTER,
        projectileSourceOverrides = {
            launchOverlaySound = GameSound.VICTORIOUS_PROJECTILE_LAUNCHOVERLAY_PLATINUM,
            launchSoundConfig = {
                launchOverlayPitch = NumberRange.new(1, 1.1)
            }
        }
    },
    [ItemSkinType.WOOD_BOW_VICTORIOUS_DIAMOND] = {
        skinTag = "victorious",
        kitSkinOnly = true,
        itemType = ItemType.WOOD_BOW,
        projectileSourceOverrides = {
            launchOverlaySound = GameSound.VICTORIOUS_PROJECTILE_LAUNCHOVERLAY_DIAMOND,
            launchSoundConfig = {
                launchOverlayPitch = NumberRange.new(1, 1.1)
            }
        }
    },
    [ItemSkinType.TACTICAL_CROSSBOW_VICTORIOUS_DIAMOND] = {
        skinTag = "victorious",
        itemType = ItemType.TACTICAL_CROSSBOW,
        projectileSourceOverrides = {
            launchOverlaySound = GameSound.VICTORIOUS_PROJECTILE_LAUNCHOVERLAY_DIAMOND,
            launchSoundConfig = {
                launchOverlayPitch = NumberRange.new(1, 1.1)
            }
        }
    },
    [ItemSkinType.TACTICAL_HEADHUNTER_VICTORIOUS_DIAMOND] = {
        skinTag = "victorious",
        itemType = ItemType.TACTICAL_HEADHUNTER,
        projectileSourceOverrides = {
            launchOverlaySound = GameSound.VICTORIOUS_PROJECTILE_LAUNCHOVERLAY_DIAMOND,
            launchSoundConfig = {
                launchOverlayPitch = NumberRange.new(1, 1.1)
            }
        }
    },
    [ItemSkinType.WOOD_BOW_VICTORIOUS_EMERALD] = {
        skinTag = "victorious",
        kitSkinOnly = true,
        itemType = ItemType.WOOD_BOW,
        projectileSourceOverrides = {
            launchOverlaySound = GameSound.VICTORIOUS_PROJECTILE_LAUNCHOVERLAY_EMERALD,
            launchSoundConfig = {
                launchOverlayPitch = NumberRange.new(1, 1.1)
            }
        }
    },
    [ItemSkinType.TACTICAL_CROSSBOW_VICTORIOUS_EMERALD] = {
        skinTag = "victorious",
        itemType = ItemType.TACTICAL_CROSSBOW,
        projectileSourceOverrides = {
            launchOverlaySound = GameSound.VICTORIOUS_PROJECTILE_LAUNCHOVERLAY_EMERALD,
            launchSoundConfig = {
                launchOverlayPitch = NumberRange.new(1, 1.1)
            }
        }
    },
    [ItemSkinType.TACTICAL_HEADHUNTER_VICTORIOUS_EMERALD] = {
        skinTag = "victorious",
        itemType = ItemType.TACTICAL_HEADHUNTER,
        projectileSourceOverrides = {
            launchOverlaySound = GameSound.VICTORIOUS_PROJECTILE_LAUNCHOVERLAY_EMERALD,
            launchSoundConfig = {
                launchOverlayPitch = NumberRange.new(1, 1.1)
            }
        }
    },
    [ItemSkinType.WOOD_BOW_VICTORIOUS_NIGHTMARE] = {
        skinTag = "victorious",
        kitSkinOnly = true,
        itemType = ItemType.WOOD_BOW,
        projectileSourceOverrides = {
            launchOverlaySound = GameSound.VICTORIOUS_PROJECTILE_LAUNCHOVERLAY_NIGHTMARE,
            launchSoundConfig = {
                launchOverlayPitch = NumberRange.new(1, 1.1)
            }
        }
    },
    [ItemSkinType.TACTICAL_CROSSBOW_VICTORIOUS_NIGHTMARE] = {
        skinTag = "victorious",
        itemType = ItemType.TACTICAL_CROSSBOW,
        projectileSourceOverrides = {
            launchOverlaySound = GameSound.VICTORIOUS_PROJECTILE_LAUNCHOVERLAY_NIGHTMARE,
            launchSoundConfig = {
                launchOverlayPitch = NumberRange.new(1, 1.1)
            }
        }
    },
    [ItemSkinType.TACTICAL_HEADHUNTER_VICTORIOUS_NIGHTMARE] = {
        skinTag = "victorious",
        itemType = ItemType.TACTICAL_HEADHUNTER,
        projectileSourceOverrides = {
            launchOverlaySound = GameSound.VICTORIOUS_PROJECTILE_LAUNCHOVERLAY_NIGHTMARE,
            launchSoundConfig = {
                launchOverlayPitch = NumberRange.new(1, 1.1)
            }
        }
    },
    [ItemSkinType.BED_EASTER_RABBIT] = {
        name = "Easter Rabbit Bed",
        skinTag = "easter_rabbit",
        itemType = ItemType.BED,
        renderImage = images.locker.bed_skins.item_skin_bed_easter_rabbit_render
    },
    [ItemSkinType.BED_CRACKED_EGG] = {
        name = "Cracked Egg Bed",
        skinTag = "cracked_egg",
        itemType = ItemType.BED,
        renderImage = images.locker.bed_skins.item_skin_bed_cracked_egg_render
    },
    [ItemSkinType.BED_PIXEL] = {
        name = "Pixel Bed",
        skinTag = "pixel",
        itemType = ItemType.BED
    },
    [ItemSkinType.RACECAR_BED] = {
        name = "Racecar Bed",
        skinTag = "racecar",
        itemType = ItemType.BED,
        renderImage = images.locker.bed_skins.item_skin_racecar_bed_render
    },
    [ItemSkinType.BED_GOTHIC] = {
        name = "Gothic Bed",
        skinTag = "gothic",
        itemType = ItemType.BED,
        renderImage = images.locker.bed_skins.item_skin_bed_gothic_render
    },
    [ItemSkinType.BED_SKETCH] = {
        name = "Sketch Bed",
        skinTag = "sketch",
        itemType = ItemType.BED,
        renderImage = images.locker.bed_skins.item_skin_bed_sketch_render
    },
    [ItemSkinType.BED_CARDBOARD] = {
        name = "Cardboard Bed",
        skinTag = "cardboard",
        itemType = ItemType.BED,
        renderImage = images.locker.bed_skins.item_skin_bed_cardboard_render
    },
    [ItemSkinType.BED_COFFIN] = {
        name = "Coffin Bed",
        skinTag = "coffin",
        itemType = ItemType.BED,
        renderImage = images.locker.bed_skins.item_skin_bed_coffin_render
    },
    [ItemSkinType.BED_BALLOON] = {
        name = "Balloon Bed",
        skinTag = "balloon",
        itemType = ItemType.BED,
        renderImage = images.locker.bed_skins.item_skin_bed_balloon_render
    },
    [ItemSkinType.BED_OVERGROWN] = {
        name = "Overgrown Bed",
        skinTag = "overgrown",
        itemType = ItemType.BED,
        renderImage = images.locker.bed_skins.item_skin_bed_overgrown_render,
        defaultColor = TeamColorHex.lightBlue
    },
    [ItemSkinType.BED_PIRATE] = {
        name = "Pirate Bed",
        skinTag = "pirate",
        itemType = ItemType.BED,
        renderImage = images.locker.bed_skins.item_skin_bed_pirate_render
    },
    [ItemSkinType.BED_SPIRIT] = {
        name = "Spirit Bed",
        skinTag = "spirit",
        itemType = ItemType.BED,
        renderImage = images.locker.bed_skins.item_skin_bed_spirit_render
    },
    [ItemSkinType.BED_VOID] = {
        name = "Void Bed",
        skinTag = "void",
        itemType = ItemType.BED,
        renderImage = images.locker.bed_skins.item_skin_bed_void_render
    },
    [ItemSkinType.BED_WIZARD] = {
        name = "Wizard Bed",
        skinTag = "wizard",
        itemType = ItemType.BED,
        renderImage = images.locker.bed_skins.item_skin_bed_wizard_render,
        defaultColor = TeamColorHex.lightBlue
    },
    [ItemSkinType.SUBZERO_DEFENSE_SCANNER] = {
        skinTag = "subzero",
        itemType = ItemType.DEFENSE_SCANNER
    },
    [ItemSkinType.GRAVEGLOW_WOOD_SWORD] = {
        name = "Graveglow Wood Sword",
        skinTag = "graveglow",
        itemType = ItemType.WOOD_SWORD,
        sword = {
            hitSounds = {
                GameSound.GRAVEGLOW_BONEY_HIT_1,
                GameSound.GRAVEGLOW_BONEY_HIT_2,
                GameSound.GRAVEGLOW_BONEY_HIT_3,
                GameSound.GRAVEGLOW_BONEY_HIT_4
            }
        }
    },
    [ItemSkinType.GRAVEGLOW_STONE_SWORD] = {
        name = "Graveglow Stone Sword",
        skinTag = "graveglow",
        itemType = ItemType.STONE_SWORD,
        sword = {
            hitSounds = {
                GameSound.GRAVEGLOW_BONEY_HIT_1,
                GameSound.GRAVEGLOW_BONEY_HIT_2,
                GameSound.GRAVEGLOW_BONEY_HIT_3,
                GameSound.GRAVEGLOW_BONEY_HIT_4
            }
        }
    },
    [ItemSkinType.GRAVEGLOW_IRON_SWORD] = {
        name = "Graveglow Iron Sword",
        skinTag = "graveglow",
        itemType = ItemType.IRON_SWORD,
        sword = {
            hitSounds = {
                GameSound.GRAVEGLOW_BONEY_HIT_1,
                GameSound.GRAVEGLOW_BONEY_HIT_2,
                GameSound.GRAVEGLOW_BONEY_HIT_3,
                GameSound.GRAVEGLOW_BONEY_HIT_4
            }
        }
    },
    [ItemSkinType.GRAVEGLOW_DIAMOND_SWORD] = {
        name = "Graveglow Diamond Sword",
        skinTag = "graveglow",
        itemType = ItemType.DIAMOND_SWORD,
        sword = {
            hitSounds = {
                GameSound.GRAVEGLOW_BONEY_HIT_1,
                GameSound.GRAVEGLOW_BONEY_HIT_2,
                GameSound.GRAVEGLOW_BONEY_HIT_3,
                GameSound.GRAVEGLOW_BONEY_HIT_4
            }
        }
    },
    [ItemSkinType.GRAVEGLOW_EMERALD_SWORD] = {
        name = "Graveglow Emerald Sword",
        skinTag = "graveglow",
        itemType = ItemType.EMERALD_SWORD,
        sword = {
            hitSounds = {
                GameSound.GRAVEGLOW_BONEY_HIT_1,
                GameSound.GRAVEGLOW_BONEY_HIT_2,
                GameSound.GRAVEGLOW_BONEY_HIT_3,
                GameSound.GRAVEGLOW_BONEY_HIT_4
            }
        }
    },
    [ItemSkinType.GRAVEGLOW_WOOD_AXE] = {
        name = "Graveglow Wood Axe",
        skinTag = "graveglow",
        itemType = ItemType.WOOD_AXE,
        blockHitSoundOverride = setAllBlockHitSounds({
            GameSound.GRAVEGLOW_SPOOKY_HIT_1,
            GameSound.GRAVEGLOW_SPOOKY_HIT_2,
            GameSound.GRAVEGLOW_SPOOKY_HIT_3,
            GameSound.GRAVEGLOW_SPOOKY_HIT_4
        })
    },
    [ItemSkinType.GRAVEGLOW_STONE_AXE] = {
        name = "Graveglow Stone Axe",
        skinTag = "graveglow",
        itemType = ItemType.STONE_AXE,
        blockHitSoundOverride = setAllBlockHitSounds({
            GameSound.GRAVEGLOW_SPOOKY_HIT_1,
            GameSound.GRAVEGLOW_SPOOKY_HIT_2,
            GameSound.GRAVEGLOW_SPOOKY_HIT_3,
            GameSound.GRAVEGLOW_SPOOKY_HIT_4
        })
    },
    [ItemSkinType.GRAVEGLOW_IRON_AXE] = {
        name = "Graveglow Iron Axe",
        skinTag = "graveglow",
        itemType = ItemType.IRON_AXE,
        blockHitSoundOverride = setAllBlockHitSounds({
            GameSound.GRAVEGLOW_SPOOKY_HIT_1,
            GameSound.GRAVEGLOW_SPOOKY_HIT_2,
            GameSound.GRAVEGLOW_SPOOKY_HIT_3,
            GameSound.GRAVEGLOW_SPOOKY_HIT_4
        })
    },
    [ItemSkinType.GRAVEGLOW_DIAMOND_AXE] = {
        name = "Graveglow Diamond Axe",
        skinTag = "graveglow",
        itemType = ItemType.DIAMOND_AXE,
        blockHitSoundOverride = setAllBlockHitSounds({
            GameSound.GRAVEGLOW_SPOOKY_HIT_1,
            GameSound.GRAVEGLOW_SPOOKY_HIT_2,
            GameSound.GRAVEGLOW_SPOOKY_HIT_3,
            GameSound.GRAVEGLOW_SPOOKY_HIT_4
        })
    },
    [ItemSkinType.GRAVEGLOW_WOOD_PICKAXE] = {
        name = "Graveglow Wood Pickaxe",
        skinTag = "graveglow",
        itemType = ItemType.WOOD_PICKAXE,
        blockHitSoundOverride = setAllBlockHitSounds({
            GameSound.GRAVEGLOW_SPOOKY_HIT_1,
            GameSound.GRAVEGLOW_SPOOKY_HIT_2,
            GameSound.GRAVEGLOW_SPOOKY_HIT_3,
            GameSound.GRAVEGLOW_SPOOKY_HIT_4
        })
    },
    [ItemSkinType.GRAVEGLOW_STONE_PICKAXE] = {
        name = "Graveglow Stone Pickaxe",
        skinTag = "graveglow",
        itemType = ItemType.STONE_PICKAXE,
        blockHitSoundOverride = setAllBlockHitSounds({
            GameSound.GRAVEGLOW_SPOOKY_HIT_1,
            GameSound.GRAVEGLOW_SPOOKY_HIT_2,
            GameSound.GRAVEGLOW_SPOOKY_HIT_3,
            GameSound.GRAVEGLOW_SPOOKY_HIT_4
        })
    },
    [ItemSkinType.GRAVEGLOW_IRON_PICKAXE] = {
        name = "Graveglow Iron Pickaxe",
        skinTag = "graveglow",
        itemType = ItemType.IRON_PICKAXE,
        blockHitSoundOverride = setAllBlockHitSounds({
            GameSound.GRAVEGLOW_SPOOKY_HIT_1,
            GameSound.GRAVEGLOW_SPOOKY_HIT_2,
            GameSound.GRAVEGLOW_SPOOKY_HIT_3,
            GameSound.GRAVEGLOW_SPOOKY_HIT_4
        })
    },
    [ItemSkinType.GRAVEGLOW_DIAMOND_PICKAXE] = {
        name = "Graveglow Diamond Pickaxe",
        skinTag = "graveglow",
        itemType = ItemType.DIAMOND_PICKAXE,
        blockHitSoundOverride = setAllBlockHitSounds({
            GameSound.GRAVEGLOW_SPOOKY_HIT_1,
            GameSound.GRAVEGLOW_SPOOKY_HIT_2,
            GameSound.GRAVEGLOW_SPOOKY_HIT_3,
            GameSound.GRAVEGLOW_SPOOKY_HIT_4
        })
    },
    [ItemSkinType.BED_LANTERNS_LAST_REST] = {
        name = "Lantern's Last Rest",
        skinTag = "lanterns_last_rest",
        itemType = ItemType.BED
    },
    [ItemSkinType.BED_SNOWMAN] = {
        name = "Snowman Bed",
        skinTag = "snowman",
        itemType = ItemType.BED,
        renderImage = images.locker.bed_skins.item_skin_bed_snowman_render,
        defaultColor = TeamColorHex.white
    },
    [ItemSkinType.BED_PRESENT] = {
        name = "Festive Bed",
        skinTag = "present",
        itemType = ItemType.BED,
        renderImage = images.locker.bed_skins.item_skin_bed_present_render,
        defaultColor = TeamColorHex.green
    },
    [ItemSkinType.BED_SLEIGH] = {
        name = "Sleigh Bed",
        skinTag = "sleigh",
        itemType = ItemType.BED,
        renderImage = images.locker.bed_skins.item_skin_bed_sleigh_render
    },
    [ItemSkinType.SNOW_OWL_ADETUNDE_HAMMER] = {
        skinTag = "snow_owl",
        itemType = ItemType.FROSTY_HAMMER
    },
    [ItemSkinType.KURO_SPIRIT_DAGGER] = {
        skinTag = "kuro",
        itemType = ItemType.SPIRIT_DAGGER
    },
    [ItemSkinType.KURO_SPIRIT_DAGGER_LEFT] = {
        skinTag = "kuro",
        itemType = ItemType.SPIRIT_DAGGER_LEFT
    },
    [ItemSkinType.BALLOON_WOOD_SWORD] = {
        name = "Balloon Wood Sword",
        skinTag = "balloon",
        itemType = ItemType.WOOD_SWORD,
        sword = {
            swingSounds = {
                GameSound.BALLOON_SWORD_SWING_1,
                GameSound.BALLOON_SWORD_SWING_2,
                GameSound.BALLOON_SWORD_SWING_3,
                GameSound.BALLOON_SWORD_SWING_4
            },
            hitSounds = {
                GameSound.BALLOON_SWORD_DAMAGE_1,
                GameSound.BALLOON_SWORD_DAMAGE_2,
                GameSound.BALLOON_SWORD_DAMAGE_3,
                GameSound.BALLOON_SWORD_DAMAGE_4
            }
        },
        rarity = CrateItemRarity.THREE_STAR
    },
    [ItemSkinType.BALLOON_STONE_SWORD] = {
        name = "Balloon Stone Sword",
        skinTag = "balloon",
        itemType = ItemType.STONE_SWORD,
        sword = {
            swingSounds = {
                GameSound.BALLOON_SWORD_SWING_1,
                GameSound.BALLOON_SWORD_SWING_2,
                GameSound.BALLOON_SWORD_SWING_3,
                GameSound.BALLOON_SWORD_SWING_4
            },
            hitSounds = {
                GameSound.BALLOON_SWORD_DAMAGE_1,
                GameSound.BALLOON_SWORD_DAMAGE_2,
                GameSound.BALLOON_SWORD_DAMAGE_3,
                GameSound.BALLOON_SWORD_DAMAGE_4
            }
        },
        rarity = CrateItemRarity.THREE_STAR
    },
    [ItemSkinType.BALLOON_IRON_SWORD] = {
        name = "Balloon Iron Sword",
        skinTag = "balloon",
        itemType = ItemType.IRON_SWORD,
        sword = {
            swingSounds = {
                GameSound.BALLOON_SWORD_SWING_1,
                GameSound.BALLOON_SWORD_SWING_2,
                GameSound.BALLOON_SWORD_SWING_3,
                GameSound.BALLOON_SWORD_SWING_4
            },
            hitSounds = {
                GameSound.BALLOON_SWORD_DAMAGE_1,
                GameSound.BALLOON_SWORD_DAMAGE_2,
                GameSound.BALLOON_SWORD_DAMAGE_3,
                GameSound.BALLOON_SWORD_DAMAGE_4
            }
        },
        rarity = CrateItemRarity.THREE_STAR
    },
    [ItemSkinType.BALLOON_DIAMOND_SWORD] = {
        name = "Balloon Diamond Sword",
        skinTag = "balloon",
        itemType = ItemType.DIAMOND_SWORD,
        sword = {
            swingSounds = {
                GameSound.BALLOON_SWORD_SWING_1,
                GameSound.BALLOON_SWORD_SWING_2,
                GameSound.BALLOON_SWORD_SWING_3,
                GameSound.BALLOON_SWORD_SWING_4
            },
            hitSounds = {
                GameSound.BALLOON_SWORD_DAMAGE_1,
                GameSound.BALLOON_SWORD_DAMAGE_2,
                GameSound.BALLOON_SWORD_DAMAGE_3,
                GameSound.BALLOON_SWORD_DAMAGE_4
            }
        },
        rarity = CrateItemRarity.THREE_STAR
    },
    [ItemSkinType.BALLOON_EMERALD_SWORD] = {
        name = "Balloon Emerald Sword",
        skinTag = "balloon",
        itemType = ItemType.EMERALD_SWORD,
        sword = {
            swingSounds = {
                GameSound.BALLOON_SWORD_SWING_1,
                GameSound.BALLOON_SWORD_SWING_2,
                GameSound.BALLOON_SWORD_SWING_3,
                GameSound.BALLOON_SWORD_SWING_4
            },
            hitSounds = {
                GameSound.BALLOON_SWORD_DAMAGE_1,
                GameSound.BALLOON_SWORD_DAMAGE_2,
                GameSound.BALLOON_SWORD_DAMAGE_3,
                GameSound.BALLOON_SWORD_DAMAGE_4
            }
        },
        rarity = CrateItemRarity.THREE_STAR
    },
    [ItemSkinType.BANANA_WOOD_SWORD] = {
        name = "Banana Wood Sword",
        skinTag = "banana",
        itemType = ItemType.WOOD_SWORD,
        rarity = CrateItemRarity.TWO_STAR
    },
    [ItemSkinType.BANANA_STONE_SWORD] = {
        name = "Banana Stone Sword",
        skinTag = "banana",
        itemType = ItemType.STONE_SWORD,
        rarity = CrateItemRarity.TWO_STAR
    },
    [ItemSkinType.BANANA_IRON_SWORD] = {
        name = "Banana Iron Sword",
        skinTag = "banana",
        itemType = ItemType.IRON_SWORD,
        rarity = CrateItemRarity.TWO_STAR
    },
    [ItemSkinType.BANANA_DIAMOND_SWORD] = {
        name = "Banana Diamond Sword",
        skinTag = "banana",
        itemType = ItemType.DIAMOND_SWORD,
        rarity = CrateItemRarity.TWO_STAR
    },
    [ItemSkinType.BANANA_EMERALD_SWORD] = {
        name = "Banana Emerald Sword",
        skinTag = "banana",
        itemType = ItemType.EMERALD_SWORD,
        rarity = CrateItemRarity.TWO_STAR
    },
    [ItemSkinType.VALENTINE_WOOD_PICKAXE] = {
        name = "Heartseeker Wood Pickaxe",
        skinTag = "valentine",
        itemType = ItemType.WOOD_PICKAXE,
        rarity = CrateItemRarity.TWO_STAR
    },
    [ItemSkinType.VALENTINE_STONE_PICKAXE] = {
        name = "Heartseeker Stone Pickaxe",
        skinTag = "valentine",
        itemType = ItemType.STONE_PICKAXE,
        rarity = CrateItemRarity.TWO_STAR
    },
    [ItemSkinType.VALENTINE_IRON_PICKAXE] = {
        name = "Heartseeker Iron Pickaxe",
        skinTag = "valentine",
        itemType = ItemType.IRON_PICKAXE,
        rarity = CrateItemRarity.TWO_STAR
    },
    [ItemSkinType.VALENTINE_DIAMOND_PICKAXE] = {
        name = "Heartseeker Diamond Pickaxe",
        skinTag = "valentine",
        itemType = ItemType.DIAMOND_PICKAXE,
        rarity = CrateItemRarity.TWO_STAR
    },
    [ItemSkinType.VALENTINE_WOOD_AXE] = {
        name = "Heartseeker Wood Axe",
        skinTag = "valentine",
        itemType = ItemType.WOOD_AXE,
        rarity = CrateItemRarity.TWO_STAR
    },
    [ItemSkinType.VALENTINE_STONE_AXE] = {
        name = "Heartseeker Stone Axe",
        skinTag = "valentine",
        itemType = ItemType.STONE_AXE,
        rarity = CrateItemRarity.TWO_STAR
    },
    [ItemSkinType.VALENTINE_IRON_AXE] = {
        name = "Heartseeker Iron Axe",
        skinTag = "valentine",
        itemType = ItemType.IRON_AXE,
        rarity = CrateItemRarity.TWO_STAR
    },
    [ItemSkinType.VALENTINE_DIAMOND_AXE] = {
        name = "Heartseeker Diamond Axe",
        skinTag = "valentine",
        itemType = ItemType.DIAMOND_AXE,
        rarity = CrateItemRarity.TWO_STAR
    },
    [ItemSkinType.VALENTINE_WOOD_SWORD] = {
        name = "Heartseeker Wood Sword",
        skinTag = "valentine",
        itemType = ItemType.WOOD_SWORD,
        rarity = CrateItemRarity.TWO_STAR
    },
    [ItemSkinType.VALENTINE_STONE_SWORD] = {
        name = "Heartseeker Stone Sword",
        skinTag = "valentine",
        itemType = ItemType.STONE_SWORD,
        rarity = CrateItemRarity.TWO_STAR
    },
    [ItemSkinType.VALENTINE_IRON_SWORD] = {
        name = "Heartseeker Iron Sword",
        skinTag = "valentine",
        itemType = ItemType.IRON_SWORD,
        rarity = CrateItemRarity.TWO_STAR
    },
    [ItemSkinType.VALENTINE_DIAMOND_SWORD] = {
        name = "Heartseeker Diamond Sword",
        skinTag = "valentine",
        itemType = ItemType.DIAMOND_SWORD,
        rarity = CrateItemRarity.TWO_STAR
    },
    [ItemSkinType.VALENTINE_EMERALD_SWORD] = {
        name = "Heartseeker Emerald Sword",
        skinTag = "valentine",
        itemType = ItemType.EMERALD_SWORD,
        rarity = CrateItemRarity.TWO_STAR
    },
    [ItemSkinType.DARKVALENTINE_WOOD_PICKAXE] = {
        name = "Darkheart Wood Pickaxe",
        skinTag = "darkvalentine",
        itemType = ItemType.WOOD_PICKAXE,
        rarity = CrateItemRarity.THREE_STAR
    },
    [ItemSkinType.DARKVALENTINE_STONE_PICKAXE] = {
        name = "Darkheart Stone Pickaxe",
        skinTag = "darkvalentine",
        itemType = ItemType.STONE_PICKAXE,
        rarity = CrateItemRarity.THREE_STAR
    },
    [ItemSkinType.DARKVALENTINE_IRON_PICKAXE] = {
        name = "Darkheart Iron Pickaxe",
        skinTag = "darkvalentine",
        itemType = ItemType.IRON_PICKAXE,
        rarity = CrateItemRarity.THREE_STAR
    },
    [ItemSkinType.DARKVALENTINE_DIAMOND_PICKAXE] = {
        name = "Darkheart Diamond Pickaxe",
        skinTag = "darkvalentine",
        itemType = ItemType.DIAMOND_PICKAXE,
        rarity = CrateItemRarity.THREE_STAR
    },
    [ItemSkinType.DARKVALENTINE_WOOD_AXE] = {
        name = "Darkheart Wood Axe",
        skinTag = "darkvalentine",
        itemType = ItemType.WOOD_AXE,
        rarity = CrateItemRarity.THREE_STAR
    },
    [ItemSkinType.DARKVALENTINE_STONE_AXE] = {
        name = "Darkheart Stone Axe",
        skinTag = "darkvalentine",
        itemType = ItemType.STONE_AXE,
        rarity = CrateItemRarity.THREE_STAR
    },
    [ItemSkinType.DARKVALENTINE_IRON_AXE] = {
        name = "Darkheart Iron Axe",
        skinTag = "darkvalentine",
        itemType = ItemType.IRON_AXE,
        rarity = CrateItemRarity.THREE_STAR
    },
    [ItemSkinType.DARKVALENTINE_DIAMOND_AXE] = {
        name = "Darkheart Diamond Axe",
        skinTag = "darkvalentine",
        itemType = ItemType.DIAMOND_AXE,
        rarity = CrateItemRarity.THREE_STAR
    },
    [ItemSkinType.DARKVALENTINE_WOOD_SWORD] = {
        name = "Darkheart Wood Sword",
        skinTag = "darkvalentine",
        itemType = ItemType.WOOD_SWORD,
        rarity = CrateItemRarity.THREE_STAR
    },
    [ItemSkinType.DARKVALENTINE_STONE_SWORD] = {
        name = "Darkheart Stone Sword",
        skinTag = "darkvalentine",
        itemType = ItemType.STONE_SWORD,
        rarity = CrateItemRarity.THREE_STAR
    },
    [ItemSkinType.DARKVALENTINE_IRON_SWORD] = {
        name = "Darkheart Iron Sword",
        skinTag = "darkvalentine",
        itemType = ItemType.IRON_SWORD,
        rarity = CrateItemRarity.THREE_STAR
    },
    [ItemSkinType.DARKVALENTINE_DIAMOND_SWORD] = {
        name = "Darkheart Diamond Sword",
        skinTag = "darkvalentine",
        itemType = ItemType.DIAMOND_SWORD,
        rarity = CrateItemRarity.THREE_STAR
    },
    [ItemSkinType.DARKVALENTINE_EMERALD_SWORD] = {
        name = "Darkheart Emerald Sword",
        skinTag = "darkvalentine",
        itemType = ItemType.EMERALD_SWORD,
        rarity = CrateItemRarity.THREE_STAR
    },
    [ItemSkinType.HEARTBEAM_WOOD_SWORD] = {
        name = "Heartbeam Wood Sword",
        skinTag = "heartbeam",
        itemType = ItemType.WOOD_SWORD,
        rarity = CrateItemRarity.ONE_STAR
    },
    [ItemSkinType.HEARTBEAM_STONE_SWORD] = {
        name = "Heartbeam Stone Sword",
        skinTag = "heartbeam",
        itemType = ItemType.STONE_SWORD,
        rarity = CrateItemRarity.ONE_STAR
    },
    [ItemSkinType.HEARTBEAM_IRON_SWORD] = {
        name = "Heartbeam Iron Sword",
        skinTag = "heartbeam",
        itemType = ItemType.IRON_SWORD,
        rarity = CrateItemRarity.ONE_STAR
    },
    [ItemSkinType.HEARTBEAM_DIAMOND_SWORD] = {
        name = "Heartbeam Diamond Sword",
        skinTag = "heartbeam",
        itemType = ItemType.DIAMOND_SWORD,
        rarity = CrateItemRarity.ONE_STAR
    },
    [ItemSkinType.HEARTBEAM_EMERALD_SWORD] = {
        name = "Heartbeam Emerald Sword",
        skinTag = "heartbeam",
        itemType = ItemType.EMERALD_SWORD,
        rarity = CrateItemRarity.ONE_STAR
    },
    [ItemSkinType.RABBIT_BEAM_WOOD_SWORD] = {
        name = "Rabbit Beam Wood Sword",
        skinTag = "easter_rabbit",
        itemType = ItemType.WOOD_SWORD,
        rarity = CrateItemRarity.ONE_STAR
    },
    [ItemSkinType.RABBIT_BEAM_STONE_SWORD] = {
        name = "Rabbit Beam Stone Sword",
        skinTag = "easter_rabbit",
        itemType = ItemType.STONE_SWORD,
        rarity = CrateItemRarity.ONE_STAR
    },
    [ItemSkinType.RABBIT_BEAM_IRON_SWORD] = {
        name = "Rabbit Beam Iron Sword",
        skinTag = "easter_rabbit",
        itemType = ItemType.IRON_SWORD,
        rarity = CrateItemRarity.ONE_STAR
    },
    [ItemSkinType.RABBIT_BEAM_DIAMOND_SWORD] = {
        name = "Rabbit Beam Diamond Sword",
        skinTag = "easter_rabbit",
        itemType = ItemType.DIAMOND_SWORD,
        rarity = CrateItemRarity.ONE_STAR
    },
    [ItemSkinType.RABBIT_BEAM_EMERALD_SWORD] = {
        name = "Rabbit Beam Emerald Sword",
        skinTag = "easter_rabbit",
        itemType = ItemType.EMERALD_SWORD,
        rarity = CrateItemRarity.ONE_STAR
    },
    [ItemSkinType.BALLOON_WOOD_PICKAXE] = {
        name = "Balloon Wood Pickaxe",
        skinTag = "balloon",
        itemType = ItemType.WOOD_PICKAXE,
        rarity = CrateItemRarity.THREE_STAR,
        blockHitSoundOverride = setAllBlockHitSounds({
            GameSound.BALLOON_SWORD_DAMAGE_1,
            GameSound.BALLOON_SWORD_DAMAGE_2,
            GameSound.BALLOON_SWORD_DAMAGE_3,
            GameSound.BALLOON_SWORD_DAMAGE_4
        })
    },
    [ItemSkinType.BALLOON_STONE_PICKAXE] = {
        name = "Balloon Stone Pickaxe",
        skinTag = "balloon",
        itemType = ItemType.STONE_PICKAXE,
        rarity = CrateItemRarity.THREE_STAR,
        blockHitSoundOverride = setAllBlockHitSounds({
            GameSound.BALLOON_SWORD_DAMAGE_1,
            GameSound.BALLOON_SWORD_DAMAGE_2,
            GameSound.BALLOON_SWORD_DAMAGE_3,
            GameSound.BALLOON_SWORD_DAMAGE_4
        })
    },
    [ItemSkinType.BALLOON_IRON_PICKAXE] = {
        name = "Balloon Iron Pickaxe",
        skinTag = "balloon",
        itemType = ItemType.IRON_PICKAXE,
        rarity = CrateItemRarity.THREE_STAR,
        blockHitSoundOverride = setAllBlockHitSounds({
            GameSound.BALLOON_SWORD_DAMAGE_1,
            GameSound.BALLOON_SWORD_DAMAGE_2,
            GameSound.BALLOON_SWORD_DAMAGE_3,
            GameSound.BALLOON_SWORD_DAMAGE_4
        })
    },
    [ItemSkinType.BALLOON_DIAMOND_PICKAXE] = {
        name = "Balloon Diamond Pickaxe",
        skinTag = "balloon",
        itemType = ItemType.DIAMOND_PICKAXE,
        rarity = CrateItemRarity.THREE_STAR,
        blockHitSoundOverride = setAllBlockHitSounds({
            GameSound.BALLOON_SWORD_DAMAGE_1,
            GameSound.BALLOON_SWORD_DAMAGE_2,
            GameSound.BALLOON_SWORD_DAMAGE_3,
            GameSound.BALLOON_SWORD_DAMAGE_4
        })
    },
    [ItemSkinType.BALLOON_WOOD_AXE] = {
        name = "Balloon Wood Axe",
        skinTag = "balloon",
        itemType = ItemType.WOOD_AXE,
        rarity = CrateItemRarity.THREE_STAR,
        blockHitSoundOverride = setAllBlockHitSounds({
            GameSound.BALLOON_SWORD_DAMAGE_1,
            GameSound.BALLOON_SWORD_DAMAGE_2,
            GameSound.BALLOON_SWORD_DAMAGE_3,
            GameSound.BALLOON_SWORD_DAMAGE_4
        })
    },
    [ItemSkinType.BALLOON_STONE_AXE] = {
        name = "Balloon Stone Axe",
        skinTag = "balloon",
        itemType = ItemType.STONE_AXE,
        rarity = CrateItemRarity.THREE_STAR,
        blockHitSoundOverride = setAllBlockHitSounds({
            GameSound.BALLOON_SWORD_DAMAGE_1,
            GameSound.BALLOON_SWORD_DAMAGE_2,
            GameSound.BALLOON_SWORD_DAMAGE_3,
            GameSound.BALLOON_SWORD_DAMAGE_4
        })
    },
    [ItemSkinType.BALLOON_IRON_AXE] = {
        name = "Balloon Iron Axe",
        skinTag = "balloon",
        itemType = ItemType.IRON_AXE,
        rarity = CrateItemRarity.THREE_STAR,
        blockHitSoundOverride = setAllBlockHitSounds({
            GameSound.BALLOON_SWORD_DAMAGE_1,
            GameSound.BALLOON_SWORD_DAMAGE_2,
            GameSound.BALLOON_SWORD_DAMAGE_3,
            GameSound.BALLOON_SWORD_DAMAGE_4
        })
    },
    [ItemSkinType.BALLOON_DIAMOND_AXE] = {
        name = "Balloon Diamond Axe",
        skinTag = "balloon",
        itemType = ItemType.DIAMOND_AXE,
        rarity = CrateItemRarity.THREE_STAR,
        blockHitSoundOverride = setAllBlockHitSounds({
            GameSound.BALLOON_SWORD_DAMAGE_1,
            GameSound.BALLOON_SWORD_DAMAGE_2,
            GameSound.BALLOON_SWORD_DAMAGE_3,
            GameSound.BALLOON_SWORD_DAMAGE_4
        })
    },
    [ItemSkinType.CARDBOARD_WOOD_SWORD] = {
        name = "Cardboard Wood Sword",
        skinTag = "cardboard",
        itemType = ItemType.WOOD_SWORD,
        rarity = CrateItemRarity.TWO_STAR,
        sword = {
            hitSounds = {
                GameSound.CARDBOARD_SWORD_HIT_1,
                GameSound.CARDBOARD_SWORD_HIT_2,
                GameSound.CARDBOARD_SWORD_HIT_3,
                GameSound.CARDBOARD_SWORD_HIT_4
            }
        }
    },
    [ItemSkinType.CARDBOARD_STONE_SWORD] = {
        name = "Cardboard Stone Sword",
        skinTag = "cardboard",
        itemType = ItemType.STONE_SWORD,
        rarity = CrateItemRarity.TWO_STAR,
        sword = {
            hitSounds = {
                GameSound.CARDBOARD_SWORD_HIT_1,
                GameSound.CARDBOARD_SWORD_HIT_2,
                GameSound.CARDBOARD_SWORD_HIT_3,
                GameSound.CARDBOARD_SWORD_HIT_4
            }
        }
    },
    [ItemSkinType.CARDBOARD_IRON_SWORD] = {
        name = "Cardboard Iron Sword",
        skinTag = "cardboard",
        itemType = ItemType.IRON_SWORD,
        rarity = CrateItemRarity.TWO_STAR,
        sword = {
            hitSounds = {
                GameSound.CARDBOARD_SWORD_HIT_1,
                GameSound.CARDBOARD_SWORD_HIT_2,
                GameSound.CARDBOARD_SWORD_HIT_3,
                GameSound.CARDBOARD_SWORD_HIT_4
            }
        }
    },
    [ItemSkinType.CARDBOARD_DIAMOND_SWORD] = {
        name = "Cardboard Diamond Sword",
        skinTag = "cardboard",
        itemType = ItemType.DIAMOND_SWORD,
        rarity = CrateItemRarity.TWO_STAR,
        sword = {
            hitSounds = {
                GameSound.CARDBOARD_SWORD_HIT_1,
                GameSound.CARDBOARD_SWORD_HIT_2,
                GameSound.CARDBOARD_SWORD_HIT_3,
                GameSound.CARDBOARD_SWORD_HIT_4
            }
        }
    },
    [ItemSkinType.CARDBOARD_EMERALD_SWORD] = {
        name = "Cardboard Emerald Sword",
        skinTag = "cardboard",
        itemType = ItemType.EMERALD_SWORD,
        rarity = CrateItemRarity.TWO_STAR,
        sword = {
            hitSounds = {
                GameSound.CARDBOARD_SWORD_HIT_1,
                GameSound.CARDBOARD_SWORD_HIT_2,
                GameSound.CARDBOARD_SWORD_HIT_3,
                GameSound.CARDBOARD_SWORD_HIT_4
            }
        }
    },
    [ItemSkinType.CARDBOARD_WOOD_PICKAXE] = {
        name = "Cardboard Wood Pickaxe",
        skinTag = "cardboard",
        itemType = ItemType.WOOD_PICKAXE,
        rarity = CrateItemRarity.TWO_STAR,
        blockHitSoundOverride = setAllBlockHitSounds({
            GameSound.CARDBOARD_SWORD_HIT_1,
            GameSound.CARDBOARD_SWORD_HIT_2,
            GameSound.CARDBOARD_SWORD_HIT_3,
            GameSound.CARDBOARD_SWORD_HIT_4
        })
    },
    [ItemSkinType.CARDBOARD_STONE_PICKAXE] = {
        name = "Cardboard Stone Pickaxe",
        skinTag = "cardboard",
        itemType = ItemType.STONE_PICKAXE,
        rarity = CrateItemRarity.TWO_STAR,
        blockHitSoundOverride = setAllBlockHitSounds({
            GameSound.CARDBOARD_SWORD_HIT_1,
            GameSound.CARDBOARD_SWORD_HIT_2,
            GameSound.CARDBOARD_SWORD_HIT_3,
            GameSound.CARDBOARD_SWORD_HIT_4
        })
    },
    [ItemSkinType.CARDBOARD_IRON_PICKAXE] = {
        name = "Cardboard Iron Pickaxe",
        skinTag = "cardboard",
        itemType = ItemType.IRON_PICKAXE,
        rarity = CrateItemRarity.TWO_STAR,
        blockHitSoundOverride = setAllBlockHitSounds({
            GameSound.CARDBOARD_SWORD_HIT_1,
            GameSound.CARDBOARD_SWORD_HIT_2,
            GameSound.CARDBOARD_SWORD_HIT_3,
            GameSound.CARDBOARD_SWORD_HIT_4
        })
    },
    [ItemSkinType.CARDBOARD_DIAMOND_PICKAXE] = {
        name = "Cardboard Diamond Pickaxe",
        skinTag = "cardboard",
        itemType = ItemType.DIAMOND_PICKAXE,
        rarity = CrateItemRarity.TWO_STAR,
        blockHitSoundOverride = setAllBlockHitSounds({
            GameSound.CARDBOARD_SWORD_HIT_1,
            GameSound.CARDBOARD_SWORD_HIT_2,
            GameSound.CARDBOARD_SWORD_HIT_3,
            GameSound.CARDBOARD_SWORD_HIT_4
        })
    },
    [ItemSkinType.CARDBOARD_WOOD_AXE] = {
        name = "Cardboard Wood Axe",
        skinTag = "cardboard",
        itemType = ItemType.WOOD_AXE,
        rarity = CrateItemRarity.TWO_STAR,
        blockHitSoundOverride = setAllBlockHitSounds({
            GameSound.CARDBOARD_SWORD_HIT_1,
            GameSound.CARDBOARD_SWORD_HIT_2,
            GameSound.CARDBOARD_SWORD_HIT_3,
            GameSound.CARDBOARD_SWORD_HIT_4
        })
    },
    [ItemSkinType.CARDBOARD_STONE_AXE] = {
        name = "Cardboard Stone Axe",
        skinTag = "cardboard",
        itemType = ItemType.STONE_AXE,
        rarity = CrateItemRarity.TWO_STAR,
        blockHitSoundOverride = setAllBlockHitSounds({
            GameSound.CARDBOARD_SWORD_HIT_1,
            GameSound.CARDBOARD_SWORD_HIT_2,
            GameSound.CARDBOARD_SWORD_HIT_3,
            GameSound.CARDBOARD_SWORD_HIT_4
        })
    },
    [ItemSkinType.CARDBOARD_IRON_AXE] = {
        name = "Cardboard Iron Axe",
        skinTag = "cardboard",
        itemType = ItemType.IRON_AXE,
        rarity = CrateItemRarity.TWO_STAR,
        blockHitSoundOverride = setAllBlockHitSounds({
            GameSound.CARDBOARD_SWORD_HIT_1,
            GameSound.CARDBOARD_SWORD_HIT_2,
            GameSound.CARDBOARD_SWORD_HIT_3,
            GameSound.CARDBOARD_SWORD_HIT_4
        })
    },
    [ItemSkinType.CARDBOARD_DIAMOND_AXE] = {
        name = "Cardboard Diamond Axe",
        skinTag = "cardboard",
        itemType = ItemType.DIAMOND_AXE,
        rarity = CrateItemRarity.TWO_STAR,
        blockHitSoundOverride = setAllBlockHitSounds({
            GameSound.CARDBOARD_SWORD_HIT_1,
            GameSound.CARDBOARD_SWORD_HIT_2,
            GameSound.CARDBOARD_SWORD_HIT_3,
            GameSound.CARDBOARD_SWORD_HIT_4
        })
    },
    [ItemSkinType.SHORT_PIXEL_WOOD_SWORD] = {
        name = "Short Pixel Wood Sword",
        skinTag = "shortpixel",
        itemType = ItemType.WOOD_SWORD,
        rarity = CrateItemRarity.THREE_STAR,
        sword = {
            swingSounds = { GameSound.PIXEL_SWORD_SWING },
            hitSounds = { GameSound.PIXEL_SWORD_DAMAGE }
        }
    },
    [ItemSkinType.SHORT_PIXEL_STONE_SWORD] = {
        name = "Short Pixel Stone Sword",
        skinTag = "shortpixel",
        itemType = ItemType.STONE_SWORD,
        rarity = CrateItemRarity.THREE_STAR,
        sword = {
            swingSounds = { GameSound.PIXEL_SWORD_SWING },
            hitSounds = { GameSound.PIXEL_SWORD_DAMAGE }
        }
    },
    [ItemSkinType.SHORT_PIXEL_IRON_SWORD] = {
        name = "Short Pixel Iron Sword",
        skinTag = "shortpixel",
        itemType = ItemType.IRON_SWORD,
        rarity = CrateItemRarity.THREE_STAR,
        sword = {
            swingSounds = { GameSound.PIXEL_SWORD_SWING },
            hitSounds = { GameSound.PIXEL_SWORD_DAMAGE }
        }
    },
    [ItemSkinType.SHORT_PIXEL_DIAMOND_SWORD] = {
        name = "Short Pixel Diamond Sword",
        skinTag = "shortpixel",
        itemType = ItemType.DIAMOND_SWORD,
        rarity = CrateItemRarity.THREE_STAR,
        sword = {
            swingSounds = { GameSound.PIXEL_SWORD_SWING },
            hitSounds = { GameSound.PIXEL_SWORD_DAMAGE }
        }
    },
    [ItemSkinType.SHORT_PIXEL_EMERALD_SWORD] = {
        name = "Short Pixel Emerald Sword",
        skinTag = "shortpixel",
        itemType = ItemType.EMERALD_SWORD,
        rarity = CrateItemRarity.THREE_STAR,
        sword = {
            swingSounds = { GameSound.PIXEL_SWORD_SWING },
            hitSounds = { GameSound.PIXEL_SWORD_DAMAGE }
        }
    },
    [ItemSkinType.SHORT_PIXEL_WOOD_PICKAXE] = {
        name = "Short Pixel Wood Pickaxe",
        skinTag = "shortpixel",
        itemType = ItemType.WOOD_PICKAXE,
        rarity = CrateItemRarity.THREE_STAR
    },
    [ItemSkinType.SHORT_PIXEL_STONE_PICKAXE] = {
        name = "Short Pixel Stone Pickaxe",
        skinTag = "shortpixel",
        itemType = ItemType.STONE_PICKAXE,
        rarity = CrateItemRarity.THREE_STAR
    },
    [ItemSkinType.SHORT_PIXEL_IRON_PICKAXE] = {
        name = "Short Pixel Iron Pickaxe",
        skinTag = "shortpixel",
        itemType = ItemType.IRON_PICKAXE,
        rarity = CrateItemRarity.THREE_STAR
    },
    [ItemSkinType.SHORT_PIXEL_DIAMOND_PICKAXE] = {
        name = "Short Pixel Diamond Pickaxe",
        skinTag = "shortpixel",
        itemType = ItemType.DIAMOND_PICKAXE,
        rarity = CrateItemRarity.THREE_STAR
    },
    [ItemSkinType.SHORT_PIXEL_WOOD_AXE] = {
        name = "Short Pixel Wood Axe",
        skinTag = "shortpixel",
        itemType = ItemType.WOOD_AXE,
        rarity = CrateItemRarity.THREE_STAR
    },
    [ItemSkinType.SHORT_PIXEL_STONE_AXE] = {
        name = "Short Pixel Stone Axe",
        skinTag = "shortpixel",
        itemType = ItemType.STONE_AXE,
        rarity = CrateItemRarity.THREE_STAR
    },
    [ItemSkinType.SHORT_PIXEL_IRON_AXE] = {
        name = "Short Pixel Iron Axe",
        skinTag = "shortpixel",
        itemType = ItemType.IRON_AXE,
        rarity = CrateItemRarity.THREE_STAR
    },
    [ItemSkinType.SHORT_PIXEL_DIAMOND_AXE] = {
        name = "Short Pixel Diamond Axe",
        skinTag = "shortpixel",
        itemType = ItemType.DIAMOND_AXE,
        rarity = CrateItemRarity.THREE_STAR
    },
    [ItemSkinType.PIXEL_WOOD_SWORD] = {
        name = "Pixel Wood Sword",
        skinTag = "pixel",
        itemType = ItemType.WOOD_SWORD,
        rarity = CrateItemRarity.THREE_STAR,
        sword = {
            swingSounds = { GameSound.PIXEL_SWORD_SWING },
            hitSounds = { GameSound.PIXEL_SWORD_DAMAGE }
        }
    },
    [ItemSkinType.PIXEL_STONE_SWORD] = {
        name = "Pixel Stone Sword",
        skinTag = "pixel",
        itemType = ItemType.STONE_SWORD,
        rarity = CrateItemRarity.THREE_STAR,
        sword = {
            swingSounds = { GameSound.PIXEL_SWORD_SWING },
            hitSounds = { GameSound.PIXEL_SWORD_DAMAGE }
        }
    },
    [ItemSkinType.PIXEL_IRON_SWORD] = {
        name = "Pixel Iron Sword",
        skinTag = "pixel",
        itemType = ItemType.IRON_SWORD,
        rarity = CrateItemRarity.THREE_STAR,
        sword = {
            swingSounds = { GameSound.PIXEL_SWORD_SWING },
            hitSounds = { GameSound.PIXEL_SWORD_DAMAGE }
        }
    },
    [ItemSkinType.PIXEL_DIAMOND_SWORD] = {
        name = "Pixel Diamond Sword",
        skinTag = "pixel",
        itemType = ItemType.DIAMOND_SWORD,
        rarity = CrateItemRarity.THREE_STAR,
        sword = {
            swingSounds = { GameSound.PIXEL_SWORD_SWING },
            hitSounds = { GameSound.PIXEL_SWORD_DAMAGE }
        }
    },
    [ItemSkinType.PIXEL_EMERALD_SWORD] = {
        name = "Pixel Emerald Sword",
        skinTag = "pixel",
        itemType = ItemType.EMERALD_SWORD,
        rarity = CrateItemRarity.THREE_STAR,
        sword = {
            swingSounds = { GameSound.PIXEL_SWORD_SWING },
            hitSounds = { GameSound.PIXEL_SWORD_DAMAGE }
        }
    },
    [ItemSkinType.PILLOW_WOOD_SWORD] = {
        name = "Pillow Wood Sword",
        skinTag = "pillow",
        kitSkinOnly = true,
        itemType = ItemType.WOOD_SWORD,
        sword = {
            hitSounds = {
                GameSound.PILLOW_HIT_1,
                GameSound.PILLOW_HIT_2,
                GameSound.PILLOW_HIT_3
            }
        }
    },
    [ItemSkinType.PILLOW_STONE_SWORD] = {
        name = "Pillow Stone Sword",
        skinTag = "pillow",
        kitSkinOnly = true,
        itemType = ItemType.STONE_SWORD,
        sword = {
            hitSounds = {
                GameSound.PILLOW_HIT_1,
                GameSound.PILLOW_HIT_2,
                GameSound.PILLOW_HIT_3
            }
        }
    },
    [ItemSkinType.PILLOW_IRON_SWORD] = {
        name = "Pillow Iron Sword",
        skinTag = "pillow",
        kitSkinOnly = true,
        itemType = ItemType.IRON_SWORD,
        sword = {
            hitSounds = {
                GameSound.PILLOW_HIT_1,
                GameSound.PILLOW_HIT_2,
                GameSound.PILLOW_HIT_3
            }
        }
    },
    [ItemSkinType.PILLOW_DIAMOND_SWORD] = {
        name = "Pillow Diamond Sword",
        skinTag = "pillow",
        kitSkinOnly = true,
        itemType = ItemType.DIAMOND_SWORD,
        sword = {
            hitSounds = {
                GameSound.PILLOW_HIT_1,
                GameSound.PILLOW_HIT_2,
                GameSound.PILLOW_HIT_3
            }
        }
    },
    [ItemSkinType.PILLOW_EMERALD_SWORD] = {
        name = "Pillow Emerald Sword",
        skinTag = "pillow",
        kitSkinOnly = true,
        itemType = ItemType.EMERALD_SWORD,
        sword = {
            hitSounds = {
                GameSound.PILLOW_HIT_1,
                GameSound.PILLOW_HIT_2,
                GameSound.PILLOW_HIT_3
            }
        }
    },
    [ItemSkinType.GOLD_VICTORIOUS_ICE_SWORD] = {
        skinTag = "victorious",
        itemType = ItemType.ICE_SWORD
    },
    [ItemSkinType.PLATINUM_VICTORIOUS_ICE_SWORD] = {
        skinTag = "victorious",
        itemType = ItemType.ICE_SWORD
    },
    [ItemSkinType.DIAMOND_VICTORIOUS_ICE_SWORD] = {
        skinTag = "victorious",
        itemType = ItemType.ICE_SWORD
    },
    [ItemSkinType.EMERALD_VICTORIOUS_ICE_SWORD] = {
        skinTag = "victorious",
        itemType = ItemType.ICE_SWORD
    },
    [ItemSkinType.NIGHTMARE_VICTORIOUS_ICE_SWORD] = {
        skinTag = "victorious",
        itemType = ItemType.ICE_SWORD
    },
    [ItemSkinType.WARRIOR_CHROMA_HELMET] = {
        name = "Warrior Chroma Helmet",
        skinTag = "chroma",
        itemType = ItemType.WARRIOR_HELMET
    },
    [ItemSkinType.WARRIOR_CHROMA_CHESTPLATE] = {
        name = "Warrior Chroma Chestplate",
        skinTag = "chroma",
        itemType = ItemType.WARRIOR_CHESTPLATE
    },
    [ItemSkinType.WARRIOR_CHROMA_BOOTS] = {
        name = "Warrior Chroma Boots",
        skinTag = "chroma",
        itemType = ItemType.WARRIOR_BOOTS
    },
    [ItemSkinType.ICE_VIKING_WARRIOR_HELMET] = {
        name = "Ice Viking Warrior Helmet",
        skinTag = "ice viking",
        itemType = ItemType.WARRIOR_HELMET
    },
    [ItemSkinType.ICE_VIKING_WARRIOR_CHESTPLATE] = {
        name = "Ice Viking Warrior Chestplate",
        skinTag = "ice viking",
        itemType = ItemType.WARRIOR_CHESTPLATE
    },
    [ItemSkinType.ICE_VIKING_WARRIOR_BOOTS] = {
        name = "Ice Viking Warrior Boots",
        skinTag = "ice viking",
        itemType = ItemType.WARRIOR_BOOTS
    },
    [ItemSkinType.BEEKEEPER_CHROMA_BEE_NET] = {
        name = "Bee Net Chroma",
        skinTag = "chroma",
        itemType = ItemType.BEE_NET
    },
    [ItemSkinType.BEEKEEPER_MEADOW_BEE_NET] = {
        name = "Meadow Bee Net",
        skinTag = "meadow",
        itemType = ItemType.BEE_NET
    },
    [ItemSkinType.BEEKEEPER_MEADOW_BEE] = {
        name = "Meadow Bee",
        skinTag = "meadow",
        itemType = ItemType.BEE
    },
    [ItemSkinType.BEEKEEPER_CHROMA_BEEHIVE] = {
        name = "Chroma Beehive",
        skinTag = "chroma",
        itemType = ItemType.BEEHIVE
    },
    [ItemSkinType.BEEKEEPER_MEADOW_BEEHIVE] = {
        name = "Meadow Beehive",
        skinTag = "meadow",
        itemType = ItemType.BEEHIVE
    },
    [ItemSkinType.SIREN_SPIRIT] = {
        name = "Siren Spirit",
        skinTag = "siren spirit",
        itemType = ItemType.SPIRIT
    },
    [ItemSkinType.SPIRIT_LANTERN_CHROMA] = {
        name = "Chroma Spirit Jar",
        skinTag = "chroma",
        kitSkinOnly = true,
        itemType = ItemType.SPIRIT_LANTERN
    },
    [ItemSkinType.SPIRIT_LANTERN_FALLEN_ANGEL] = {
        name = "Fallen Angel Spirit Jar",
        skinTag = "fallen_angel",
        kitSkinOnly = true,
        itemType = ItemType.SPIRIT_LANTERN
    },
    [ItemSkinType.JACK_CHROMA_OIL_SPITTER] = {
        name = "Green Oil",
        skinTag = "green oil spitter",
        itemType = ItemType.OIL_SPITTER
    },
    [ItemSkinType.VOID_OIL_SPITTER] = {
        name = "Void Oil",
        skinTag = "void oil spitter",
        itemType = ItemType.OIL_SPITTER
    },
    [ItemSkinType.FIRE_MATCH_CHROMA] = {
        name = "Chroma Fire Match",
        skinTag = "chroma",
        kitSkinOnly = true,
        itemType = ItemType.FIRE_MATCH
    },
    [ItemSkinType.FIRE_MATCH_VOID] = {
        name = "Void Fire Match",
        skinTag = "void",
        kitSkinOnly = true,
        itemType = ItemType.FIRE_MATCH
    },
    [ItemSkinType.TEARBLOOM_FLOWER_ELYSIUM] = {
        skinTag = "elysium",
        itemType = ItemType.TEARBLOOM_FLOWER
    },
    [ItemSkinType.CRYSTALHEART_FLOWER_ELYSIUM] = {
        skinTag = "elysium",
        itemType = ItemType.CRYSTALHEART_FLOWER
    },
    [ItemSkinType.SOULVINE_FLOWER_ELYSIUM] = {
        skinTag = "elysium",
        itemType = ItemType.SOULVINE_FLOWER
    },
    [ItemSkinType.JADE_HAMMER_CHROMA_1] = {
        name = "Chroma Jade Hammer I",
        skinTag = "chroma",
        kitSkinOnly = true,
        itemType = ItemType.JADE_HAMMER
    },
    [ItemSkinType.JADE_HAMMER_CHROMA_2] = {
        name = "Chroma Jade Hammer II",
        skinTag = "chroma",
        kitSkinOnly = true,
        itemType = ItemType.JADE_HAMMER_2
    },
    [ItemSkinType.JADE_HAMMER_CHROMA_3] = {
        name = "Chroma Jade Hammer III",
        skinTag = "chroma",
        kitSkinOnly = true,
        itemType = ItemType.JADE_HAMMER_3
    },
    [ItemSkinType.JADE_HAMMER_FALLEN_1] = {
        name = "Fallen Jade Hammer I",
        skinTag = "fallen",
        kitSkinOnly = true,
        itemType = ItemType.JADE_HAMMER
    },
    [ItemSkinType.JADE_HAMMER_FALLEN_2] = {
        name = "Fallen Jade Hammer II",
        skinTag = "fallen",
        kitSkinOnly = true,
        itemType = ItemType.JADE_HAMMER_2
    },
    [ItemSkinType.JADE_HAMMER_FALLEN_3] = {
        name = "Fallen Jade Hammer III",
        skinTag = "fallen",
        kitSkinOnly = true,
        itemType = ItemType.JADE_HAMMER_3
    },
    [ItemSkinType.RECON_RAVEN] = {
        name = "Recon Raven",
        skinTag = "recon",
        kitSkinOnly = true,
        itemType = ItemType.RAVEN
    },
    [ItemSkinType.RAVEN_CHROMA] = {
        name = "Chroma Raven",
        skinTag = "chroma-raven",
        kitSkinOnly = true,
        itemType = ItemType.RAVEN
    },
    [ItemSkinType.SCARECROW_GUITAR] = {
        name = "Scarecrow Guitar",
        skinTag = "Scarecrow Melody",
        kitSkinOnly = true,
        itemType = ItemType.GUITAR
    },
    [ItemSkinType.FROSTED_SNOWBALL_CHROMA] = {
        name = "Chroma Frosted Snowball",
        skinTag = "chroma",
        kitSkinOnly = true,
        itemType = ItemType.FROSTED_SNOWBALL
    },
    [ItemSkinType.VACUUM_CHROMA] = {
        name = "Chroma Vacuum",
        skinTag = "chroma-ghost-catcher",
        kitSkinOnly = true,
        itemType = ItemType.VACUUM
    },
    [ItemSkinType.VACUUM_VOID] = {
        name = "Void Vacuum",
        skinTag = "void",
        kitSkinOnly = true,
        itemType = ItemType.VACUUM
    },
    [ItemSkinType.BEEHIVE_GRENADE_FROST_MOTH] = {
        name = "Frost Moth Egg",
        skinTag = "frost_moth",
        kitSkinOnly = true,
        itemType = ItemType.BEEHIVE_GRENADE
    },
    [ItemSkinType.TELEPORT_HAT_FESTIVE] = {
        name = "Festive Teleport Hat",
        skinTag = "festive_umbra",
        kitSkinOnly = true,
        itemType = ItemType.TELEPORT_HAT
    },
    [ItemSkinType.TABLET_CHRISMAS] = {
        name = "Chrismas Drone",
        skinTag = "sleigh_conductor_cyber",
        kitSkinOnly = true,
        itemType = ItemType.DRONE
    },
    [ItemSkinType.GATHER_BOT_BASIC_SNOWDUST] = {
        name = "Snowdust Dimmy-X1",
        skinTag = "snowdust",
        kitSkinOnly = true,
        itemType = ItemType.GATHER_BOT_BASIC
    },
    [ItemSkinType.GATHER_BOT_PRO_SNOWDUST] = {
        name = "Snowdust Emmy-Z2",
        skinTag = "snowdust",
        kitSkinOnly = true,
        itemType = ItemType.GATHER_BOT_PRO
    },
    [ItemSkinType.AURORA_CRIT_STAR] = {
        name = "Aurora Crit Star",
        skinTag = "aurora_stella",
        kitSkinOnly = true,
        itemType = ItemType.CRIT_STAR
    },
    [ItemSkinType.AURORA_VITALITY_STAR] = {
        name = "Aurora Vitality Star",
        skinTag = "aurora_stella",
        kitSkinOnly = true,
        itemType = ItemType.VITALITY_STAR
    },
    [ItemSkinType.GINGERBREAD_WOOD_SWORD] = {
        name = "Gingerbread Wood Sword",
        skinTag = "Gingerbread",
        itemType = ItemType.WOOD_SWORD,
        rarity = CrateItemRarity.TWO_STAR
    },
    [ItemSkinType.GINGERBREAD_STONE_SWORD] = {
        name = "Gingerbread Stone Sword",
        skinTag = "Gingerbread",
        itemType = ItemType.STONE_SWORD,
        rarity = CrateItemRarity.TWO_STAR
    },
    [ItemSkinType.GINGERBREAD_IRON_SWORD] = {
        name = "Gingerbread Iron Sword",
        skinTag = "Gingerbread",
        itemType = ItemType.IRON_SWORD,
        rarity = CrateItemRarity.TWO_STAR
    },
    [ItemSkinType.GINGERBREAD_DIAMOND_SWORD] = {
        name = "Gingerbread Diamond Sword",
        skinTag = "Gingerbread",
        itemType = ItemType.DIAMOND_SWORD,
        rarity = CrateItemRarity.TWO_STAR
    },
    [ItemSkinType.GINGERBREAD_EMERALD_SWORD] = {
        name = "Gingerbread Emerald Sword",
        skinTag = "Gingerbread",
        itemType = ItemType.EMERALD_SWORD,
        rarity = CrateItemRarity.TWO_STAR
    },
    [ItemSkinType.GINGERBREAD_WOOD_AXE] = {
        name = "Gingerbread Wood Axe",
        skinTag = "Gingerbread",
        itemType = ItemType.WOOD_AXE,
        rarity = CrateItemRarity.TWO_STAR
    },
    [ItemSkinType.GINGERBREAD_STONE_AXE] = {
        name = "Gingerbread Stone Axe",
        skinTag = "Gingerbread",
        itemType = ItemType.STONE_AXE,
        rarity = CrateItemRarity.TWO_STAR
    },
    [ItemSkinType.GINGERBREAD_IRON_AXE] = {
        name = "Gingerbread Iron Axe",
        skinTag = "Gingerbread",
        itemType = ItemType.IRON_AXE,
        rarity = CrateItemRarity.TWO_STAR
    },
    [ItemSkinType.GINGERBREAD_DIAMOND_AXE] = {
        name = "Gingerbread Diamond Axe",
        skinTag = "Gingerbread",
        itemType = ItemType.DIAMOND_AXE,
        rarity = CrateItemRarity.TWO_STAR
    },
    [ItemSkinType.GINGERBREAD_WOOD_PICKAXE] = {
        name = "Gingerbread Wood Pickaxe",
        skinTag = "Gingerbread",
        itemType = ItemType.WOOD_PICKAXE,
        rarity = CrateItemRarity.TWO_STAR
    },
    [ItemSkinType.GINGERBREAD_STONE_PICKAXE] = {
        name = "Gingerbread Stone Pickaxe",
        skinTag = "Gingerbread",
        itemType = ItemType.STONE_PICKAXE,
        rarity = CrateItemRarity.TWO_STAR
    },
    [ItemSkinType.GINGERBREAD_IRON_PICKAXE] = {
        name = "Gingerbread Iron Pickaxe",
        skinTag = "Gingerbread",
        itemType = ItemType.IRON_PICKAXE,
        rarity = CrateItemRarity.TWO_STAR
    },
    [ItemSkinType.GINGERBREAD_DIAMOND_PICKAXE] = {
        name = "Gingerbread Diamond Pickaxe",
        skinTag = "Gingerbread",
        itemType = ItemType.DIAMOND_PICKAXE,
        rarity = CrateItemRarity.TWO_STAR
    },
    [ItemSkinType.BED_GINGERBREAD] = {
        name = "Gingerbread Bed",
        skinTag = "Gingerbread",
        itemType = ItemType.BED,
        renderImage = images.items.gingerbread_bed
    },
    [ItemSkinType.SNOWFLAKE_WOOD_SWORD] = {
        name = "Snowflake Wood Sword",
        skinTag = "snowflake",
        itemType = ItemType.WOOD_SWORD,
        rarity = CrateItemRarity.TWO_STAR,
        sword = {
            hitSounds = {
                GameSound.SNOWFLAKE_SWORD_HIT_1,
                GameSound.SNOWFLAKE_SWORD_HIT_2,
                GameSound.SNOWFLAKE_SWORD_HIT_3,
                GameSound.SNOWFLAKE_SWORD_HIT_4
            }
        }
    },
    [ItemSkinType.SNOWFLAKE_STONE_SWORD] = {
        name = "Snowflake Stone Sword",
        skinTag = "snowflake",
        itemType = ItemType.STONE_SWORD,
        rarity = CrateItemRarity.TWO_STAR,
        sword = {
            hitSounds = {
                GameSound.SNOWFLAKE_SWORD_HIT_1,
                GameSound.SNOWFLAKE_SWORD_HIT_2,
                GameSound.SNOWFLAKE_SWORD_HIT_3,
                GameSound.SNOWFLAKE_SWORD_HIT_4
            }
        }
    },
    [ItemSkinType.SNOWFLAKE_IRON_SWORD] = {
        name = "Snowflake Iron Sword",
        skinTag = "snowflake",
        itemType = ItemType.IRON_SWORD,
        rarity = CrateItemRarity.TWO_STAR,
        sword = {
            hitSounds = {
                GameSound.SNOWFLAKE_SWORD_HIT_1,
                GameSound.SNOWFLAKE_SWORD_HIT_2,
                GameSound.SNOWFLAKE_SWORD_HIT_3,
                GameSound.SNOWFLAKE_SWORD_HIT_4
            }
        }
    },
    [ItemSkinType.SNOWFLAKE_DIAMOND_SWORD] = {
        name = "Snowflake Diamond Sword",
        skinTag = "snowflake",
        itemType = ItemType.DIAMOND_SWORD,
        rarity = CrateItemRarity.TWO_STAR,
        sword = {
            hitSounds = {
                GameSound.SNOWFLAKE_SWORD_HIT_1,
                GameSound.SNOWFLAKE_SWORD_HIT_2,
                GameSound.SNOWFLAKE_SWORD_HIT_3,
                GameSound.SNOWFLAKE_SWORD_HIT_4
            }
        }
    },
    [ItemSkinType.SNOWFLAKE_EMERALD_SWORD] = {
        name = "Snowflake Emerald Sword",
        skinTag = "snowflake",
        itemType = ItemType.EMERALD_SWORD,
        rarity = CrateItemRarity.TWO_STAR,
        sword = {
            hitSounds = {
                GameSound.SNOWFLAKE_SWORD_HIT_1,
                GameSound.SNOWFLAKE_SWORD_HIT_2,
                GameSound.SNOWFLAKE_SWORD_HIT_3,
                GameSound.SNOWFLAKE_SWORD_HIT_4
            }
        }
    },
    [ItemSkinType.CANDLE_WOOD_AXE] = {
        name = "Candle Wood Axe",
        skinTag = "candle",
        itemType = ItemType.WOOD_AXE,
        rarity = CrateItemRarity.TWO_STAR,
        blockHitSoundOverride = setAllBlockHitSounds({
            GameSound.CANDLE_AXE_HIT_1,
            GameSound.CANDLE_AXE_HIT_2,
            GameSound.CANDLE_AXE_HIT_3,
            GameSound.CANDLE_AXE_HIT_4
        })
    },
    [ItemSkinType.CANDLE_STONE_AXE] = {
        name = "Candle Stone Axe",
        skinTag = "candle",
        itemType = ItemType.STONE_AXE,
        rarity = CrateItemRarity.TWO_STAR,
        blockHitSoundOverride = setAllBlockHitSounds({
            GameSound.CANDLE_AXE_HIT_1,
            GameSound.CANDLE_AXE_HIT_2,
            GameSound.CANDLE_AXE_HIT_3,
            GameSound.CANDLE_AXE_HIT_4
        })
    },
    [ItemSkinType.CANDLE_IRON_AXE] = {
        name = "Candle Iron Axe",
        skinTag = "candle",
        itemType = ItemType.IRON_AXE,
        rarity = CrateItemRarity.TWO_STAR,
        blockHitSoundOverride = setAllBlockHitSounds({
            GameSound.CANDLE_AXE_HIT_1,
            GameSound.CANDLE_AXE_HIT_2,
            GameSound.CANDLE_AXE_HIT_3,
            GameSound.CANDLE_AXE_HIT_4
        })
    },
    [ItemSkinType.CANDLE_DIAMOND_AXE] = {
        name = "Candle Diamond Axe",
        skinTag = "candle",
        itemType = ItemType.DIAMOND_AXE,
        rarity = CrateItemRarity.TWO_STAR,
        blockHitSoundOverride = setAllBlockHitSounds({
            GameSound.CANDLE_AXE_HIT_1,
            GameSound.CANDLE_AXE_HIT_2,
            GameSound.CANDLE_AXE_HIT_3,
            GameSound.CANDLE_AXE_HIT_4
        })
    },
    [ItemSkinType.REINDEER_WOOD_PICKAXE] = {
        name = "Reindeer Wood Pickaxe",
        skinTag = "reindeer",
        itemType = ItemType.WOOD_PICKAXE,
        rarity = CrateItemRarity.TWO_STAR,
        blockHitSoundOverride = setAllBlockHitSounds({
            GameSound.CANDLE_AXE_HIT_1,
            GameSound.CANDLE_AXE_HIT_2,
            GameSound.CANDLE_AXE_HIT_3,
            GameSound.CANDLE_AXE_HIT_4
        })
    },
    [ItemSkinType.REINDEER_STONE_PICKAXE] = {
        name = "Reindeer Stone Pickaxe",
        skinTag = "reindeer",
        itemType = ItemType.STONE_PICKAXE,
        rarity = CrateItemRarity.TWO_STAR,
        blockHitSoundOverride = setAllBlockHitSounds({
            GameSound.CANDLE_AXE_HIT_1,
            GameSound.CANDLE_AXE_HIT_2,
            GameSound.CANDLE_AXE_HIT_3,
            GameSound.CANDLE_AXE_HIT_4
        })
    },
    [ItemSkinType.REINDEER_IRON_PICKAXE] = {
        name = "Reindeer Iron Pickaxe",
        skinTag = "reindeer",
        itemType = ItemType.IRON_PICKAXE,
        rarity = CrateItemRarity.TWO_STAR,
        blockHitSoundOverride = setAllBlockHitSounds({
            GameSound.CANDLE_AXE_HIT_1,
            GameSound.CANDLE_AXE_HIT_2,
            GameSound.CANDLE_AXE_HIT_3,
            GameSound.CANDLE_AXE_HIT_4
        })
    },
    [ItemSkinType.REINDEER_DIAMOND_PICKAXE] = {
        name = "Reindeer Diamond Pickaxe",
        skinTag = "reindeer",
        itemType = ItemType.DIAMOND_PICKAXE,
        rarity = CrateItemRarity.TWO_STAR,
        blockHitSoundOverride = setAllBlockHitSounds({
            GameSound.CANDLE_AXE_HIT_1,
            GameSound.CANDLE_AXE_HIT_2,
            GameSound.CANDLE_AXE_HIT_3,
            GameSound.CANDLE_AXE_HIT_4
        })
    },
    [ItemSkinType.BED_CHOCOLATE] = {
        name = "Chocolate Bed",
        skinTag = "chocolate",
        itemType = ItemType.BED,
        renderImage = images.locker.bed_skins.item_skin_bed_chocolate_render
    }
}

local function getItemSkinMeta(p2) -- line: 2322
    -- upvalues: t2 (copy)
    return t2[p2]
end

local function getItemSkinDisplayName(p3) -- line: 2325
    -- upvalues: StringUtil (copy), getItemMeta (copy), t2 (copy)
    local v5 = t2[p3]

    if v5.name ~= nil then
        return v5.name
    end

    local _ = string.split(v5.skinTag, "_")

    local function v6(p4) -- line: 2331
        -- upvalues: StringUtil (copy)
        return StringUtil.capitalizeFirstLetter(p4)
    end

    local v8 = table.create(#_)

    for v9, v10 in _ do
        local v11 = v9 - 1

        v8[v9] = StringUtil.capitalizeFirstLetter(v10)
    end

    return table.concat(v8, " ") .. " " .. getItemMeta(v5.itemType).displayName
end

local v19 = (function() -- line: 2343
    -- upvalues: MapUtil (copy), v1 (copy), t2 (copy)
    local t3 = {}

    for v13, v14 in (v1.entries(t2)) do
        local v15 = v13 - 1
        local v16 = v14[1]
        local v17 = v14[2]

        table.insert(MapUtil.getOrCreate(t3, v17.itemType, {}), v16)
    end

    return t3
end)()

return {
    getItemSkinMeta = getItemSkinMeta,
    getItemSkinDisplayName = getItemSkinDisplayName,
    getItemSkins = function(p5) -- getItemSkins | line: 2357
        -- upvalues: v19 (copy)
        local v20 = v19[p5]

        if not v20 then
            return nil
        end

        local t4 = {}
        local v21 = #t4

        table.move(v20, 1, #v20, v21 + 1, t4)
        table.sort(t4)

        return t4
    end,
    ItemSkinMeta = t2
}
